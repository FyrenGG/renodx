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
  float _2587;
  float _2588;
  float _2589;
  float _2590;
  float _2662;
  float _2672;
  float _2673;
  float _2674;
  bool _2749;
  bool _2750;
  float _2788;
  float _2789;
  float _2790;
  float _2791;
  float _2857;
  float _2860;
  float _2861;
  float _2862;
  float _2863;
  float _2898;
  float _2899;
  float _2900;
  float _2915;
  float _2916;
  float _2917;
  float _2918;
  float _2947;
  float _2948;
  float _2949;
  float _2950;
  float _2951;
  half _2958;
  half _2959;
  half _2960;
  half _2961;
  half _2962;
  float _2963;
  half _3002;
  half _3003;
  half _3004;
  float _3019;
  float _3020;
  float _3021;
  float _3045;
  float _3079;
  float _3103;
  float _3168;
  float _3265;
  float _3266;
  float _3267;
  bool _3324;
  bool _3333;
  bool _3336;
  bool _3337;
  int _3351;
  float _3396;
  float _3397;
  float _3398;
  bool _3478;
  float _3486;
  float _3498;
  float _3533;
  float _3540;
  float _3541;
  float _3542;
  float _3591;
  float _3592;
  float _3593;
  float _3602;
  float _3617;
  float _3618;
  float _3619;
  float _3660;
  float _3683;
  float _3739;
  bool _3834;
  half _3835;
  half _3836;
  half _3837;
  float _3882;
  float _3883;
  float _3884;
  float _3927;
  float _3928;
  float _3929;
  float _4052;
  float _4053;
  float _4054;
  bool _4066;
  float _4107;
  float _4108;
  float _4109;
  float _4124;
  float _4125;
  float _4126;
  float _4145;
  float _4146;
  float _4147;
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
  float _2435;
  uint _2436;
  half4 _2437;
  float _2443;
  half4 _2444;
  float _2450;
  half4 _2451;
  float _2457;
  float _2526;
  float _2528;
  float _2530;
  float _2532;
  float _2533;
  float _2542;
  float _2545;
  float _2546;
  float _2548;
  float _2555;
  float _2593;
  float _2595;
  float _2598;
  float _2599;
  float _2600;
  float _2601;
  float _2614;
  float _2624;
  float _2625;
  float _2626;
  float _2638;
  float _2643;
  bool _2644;
  int _2646;
  float _2652;
  float _2664;
  bool _2665;
  float _2666;
  float2 _2679;
  float _2690;
  float _2721;
  float _2723;
  float _2724;
  float _2725;
  float4 _2730;
  int _2754;
  bool _2760;
  int _2763;
  int _2764;
  float _2770;
  float _2771;
  float4 _2782;
  float _2793;
  float _2795;
  float _2798;
  float _2801;
  float _2814;
  float _2815;
  float _2816;
  float _2821;
  int _2823;
  float _2826;
  float _2837;
  float _2855;
  float _2867;
  bool _2868;
  float _2871;
  float _2919;
  float _2920;
  float _2921;
  float _2926;
  float _2929;
  float _2936;
  float _2937;
  half4 _2965;
  float _2969;
  float _2970;
  float _2971;
  uint _2974;
  float _2990;
  float _2991;
  float _2992;
  float _2994;
  float _3006;
  bool _3007;
  float _3010;
  float _3013;
  float _3014;
  float _3016;
  float _3017;
  float _3024;
  float _3028;
  float _3030;
  float _3034;
  float _3036;
  float _3037;
  float _3040;
  float _3047;
  float _3052;
  float _3054;
  float _3062;
  float _3064;
  float _3068;
  float _3070;
  float _3071;
  float _3074;
  float _3081;
  float _3086;
  float _3088;
  float _3094;
  float _3095;
  float _3096;
  float _3097;
  float _3105;
  float _3107;
  float _3108;
  float _3109;
  float _3110;
  float _3112;
  float _3113;
  float _3119;
  float _3124;
  float _3126;
  float _3130;
  float _3138;
  float _3145;
  float2 _3172;
  int _3176;
  float _3189;
  float _3190;
  float _3194;
  float _3196;
  float _3212;
  float _3213;
  float _3214;
  float _3230;
  float _3232;
  float _3238;
  float _3246;
  float _3250;
  float _3253;
  float _3259;
  float _3278;
  float _3279;
  float _3287;
  float _3289;
  float _3296;
  float _3297;
  float _3298;
  float _3299;
  float _3316;
  bool _3327;
  float _3338;
  float _3339;
  float _3340;
  bool _3354;
  float _3358;
  float _3359;
  float _3360;
  float _3361;
  float _3363;
  float _3364;
  float _3372;
  float _3377;
  float _3378;
  float _3379;
  float _3381;
  float _3382;
  float _3383;
  float _3384;
  float _3387;
  float _3390;
  float _3391;
  float _3393;
  float _3394;
  float _3399;
  float _3400;
  float _3401;
  float _3402;
  float _3403;
  float _3404;
  float _3405;
  float _3407;
  float _3408;
  float _3409;
  float _3410;
  float _3411;
  float _3412;
  float _3414;
  float _3416;
  float _3419;
  float _3421;
  float _3422;
  float _3423;
  float _3424;
  float _3425;
  float _3426;
  float _3427;
  float _3430;
  float _3431;
  float _3432;
  float _3437;
  float _3438;
  float _3466;
  int _3467;
  bool _3488;
  float _3489;
  float _3490;
  float _3491;
  float _3504;
  float _3514;
  float _3515;
  float _3516;
  float _3517;
  bool _3518;
  bool _3521;
  float _3523;
  float _3534;
  float _3545;
  float _3546;
  float _3548;
  float _3551;
  float _3552;
  float _3560;
  float _3561;
  float _3573;
  float _3577;
  float _3609;
  float _3623;
  float _3624;
  float _3625;
  int _3627;
  uint _3628;
  bool _3643;
  float _3650;
  float _3662;
  float _3667;
  float _3671;
  float _3673;
  float _3674;
  float _3677;
  float _3685;
  float _3689;
  float _3691;
  float _3695;
  float _3711;
  float _3715;
  float _3716;
  float _3717;
  float _3719;
  float _3720;
  float _3730;
  float _3731;
  float _3732;
  float _3740;
  float _3746;
  float _3753;
  float _3754;
  float _3755;
  float _3756;
  float _3757;
  float _3758;
  float _3762;
  float _3763;
  float _3764;
  float _3766;
  float _3773;
  float _3774;
  float _3775;
  float _3792;
  float _3793;
  float _3794;
  float _3795;
  float _3806;
  half _3816;
  half _3817;
  half _3818;
  float _3820;
  float _3838;
  float _3839;
  float _3840;
  float _3841;
  float _3842;
  float _3843;
  float _3853;
  float _3854;
  float _3855;
  float _3857;
  float _3858;
  float _3859;
  float _3860;
  float _3861;
  float _3862;
  float _3866;
  float _3867;
  float _3868;
  float _3872;
  float _3873;
  float _3874;
  bool _3887;
  float _3889;
  float _3902;
  float _3903;
  float _3904;
  float _3905;
  float _3906;
  float _3907;
  float _3911;
  float _3912;
  float _3913;
  float _3917;
  float _3918;
  float _3919;
  int _3944;
  float _3949;
  float _3952;
  float _3959;
  float _3960;
  float _3961;
  float _3967;
  float _3971;
  float _3972;
  float _3973;
  float _3974;
  float _3975;
  float _3976;
  float _3980;
  float _3981;
  int _3983;
  int _3984;
  float _3985;
  float _3986;
  float _3987;
  float _3989;
  int _3993;
  int _3994;
  float _4014;
  float _4015;
  float _4017;
  float _4027;
  float3 _4032;
  float _4039;
  float _4040;
  float _4041;
  bool _4067;
  int _4094;
  float _4110;
  float _4111;
  float _4112;
  float _4117;
  float _4118;
  float _4119;
  float _4128;
  float _4132;
  float _4135;
  float _4136;
  float _4140;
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
  _120 = or(or((_106.x < 1e-07f), (_106.x == 1.0f)), (_111 == 10));
  _121 = (float)((bool)(_120));
  _122 = QuadReadLaneAt(_121, 0);
  _123 = !(_122 == 0.0f);
  _124 = QuadReadLaneAt(_121, 1);
  _125 = !(_124 == 0.0f);
  _126 = QuadReadLaneAt(_121, 2);
  _127 = !(_126 == 0.0f);
  _128 = QuadReadLaneAt(_121, 3);
  _129 = !(_128 == 0.0f);
  if (!and(and(and(_123, _125), _127), _129)) {
    _136 = or(or(or(_123, _125), _127), _129);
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
    _306 = or(_304, _305);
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
      if (!or((_111 == 40), or(((uint)_111 < (uint)21), (_111 == 107)))) {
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
    _656 = (_111 == 52);
    _657 = or(_655, _656);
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
    _810 = ((select(or((_540 > 1e+06f), (_566 > _628)), 0.0f, exp2(_630 * _566)) * ((float)((bool)(!(_657 ^ or(((_518 & 126) == 66), (_570 == 52))))))) * _799) * _807;
    _813 = ((select(or((_541 > 1e+06f), (_567 > _628)), 0.0f, exp2(_630 * _567)) * ((float)((bool)(!(_657 ^ or(((_522 & 126) == 66), (_571 == 52))))))) * _800) * _807;
    _816 = ((select(or((_542 > 1e+06f), (_568 > _628)), 0.0f, exp2(_630 * _568)) * ((float)((bool)(!(_657 ^ or(((_526 & 126) == 66), (_572 == 52))))))) * _801) * _807;
    _819 = ((select(or((_543 > 1e+06f), (_569 > _628)), 0.0f, exp2(_630 * _569)) * ((float)((bool)(!(_657 ^ or(((_530 & 126) == 66), (_573 == 52))))))) * _802) * _807;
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
    _868 = and((_111 != 29), and((_819 == 0.0f), and((_816 == 0.0f), and((_810 == 0.0f), (_813 == 0.0f)))));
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
    _902 = (float)((bool)(and(or(or(or((_573 == 40), or((_573 == 6), or((_573 == 107), ((uint)((int)(_573) + (int)(-12)) < (uint)9)))), or(or((_572 == 40), or((_572 == 6), or((_572 == 107), ((uint)((int)(_572) + (int)(-12)) < (uint)9)))), or(or((_570 == 40), or((_570 == 6), or((_570 == 107), ((uint)((int)(_570) + (int)(-12)) < (uint)9)))), or((_571 == 40), or((_571 == 6), or((_571 == 107), ((uint)((int)(_571) + (int)(-12)) < (uint)9))))))), _620), (_889 < 0.0001f))));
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
        if (or((_111 == 65), or(or((_111 == 107), (_111 == 96)), _1053))) {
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
        if (or((_111 == 65), or(or((_111 == 107), (_111 == 96)), _1053))) {
          _1061 = 0.0h;
        } else {
          _1061 = (half)(select(_306, 0.0f, (half)(half(((float)((uint)((uint)(_138.y & 255)))) * 0.003921569f))));
        }
      }
    }
    if (__defer_849_1052) {
      if (or((_111 == 65), or(or((_111 == 107), (_111 == 96)), _1053))) {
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
      if ((uint)_111 > (uint)50) {
        if (!or(((_109.x & 125) == 105), ((uint)_111 < (uint)68))) {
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
    _1235 = select(or(or((_1226 < 0.0f), (_1226 > 1.0f)), or((_1227 < 0.0f), (_1227 > 1.0f))), 1.0f, 0.0f);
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
      if ((uint)_111 > (uint)50) {
        if (!or((_111 == 98), or(((_109.x & 125) == 105), ((uint)_111 < (uint)68)))) {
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
    _1360 = or(((uint)((int)(_111) + (int)(-97)) < (uint)2), _620);
    _1362 = _1223 * _1223;
    _1364 = (_1362 * select(_1360, 0.5f, 0.2f)) + 1.0f;
    _1367 = (int)(_111) + (int)(-51);
    _1368 = ((uint)_1367 < (uint)17);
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
      _1450 = ((uint)((int)(_1425) + (int)(-51)) < (uint)17);
      _1452 = ((uint)((uint)(_1279)) >> 8) & 127;
      _1454 = ((uint)((int)(_1452) + (int)(-51)) < (uint)17);
      _1456 = ((uint)((uint)(_1279)) >> 16) & 127;
      _1458 = ((uint)((int)(_1456) + (int)(-51)) < (uint)17);
      _1460 = ((uint)((uint)(_1279)) >> 24) & 127;
      _1462 = ((uint)((int)(_1460) + (int)(-51)) < (uint)17);
      _1475 = or((_1149 != 0), _1368);
      _1484 = (_111 == 6);
      _1506 = ((uint)((int)(_111) + (int)(-105)) < (uint)3);
      _1564 = (_1420 * ((float)((bool)(and(or(_657, and((_1425 != 52), ((_1279 & 126) != 66))), (!or((_1475 ^ or(((_1279 & 128) != 0), _1450)), or((_1484 ^ (_1425 == 6)), or((_1368 ^ _1450), (_1506 ^ or((_1425 == 107), ((uint)((int)(_1425) + (int)(-105)) < (uint)2))))))))))));
      _1565 = (_1421 * ((float)((bool)(and(or(_657, and((_1426 != 13312), ((_1279 & 32256) != 16896))), (!or((_1475 ^ or(((_1279 & 32768) != 0), _1454)), or((_1484 ^ (_1426 == 1536)), or((_1368 ^ _1454), (_1506 ^ or(((_1279 & 32000) == 26880), (_1426 == 27136))))))))))));
      _1566 = (_1422 * ((float)((bool)(and(or(_657, and((_1427 != 3407872), ((_1279 & 8257536) != 4325376))), (!or((_1475 ^ or(((_1279 & 8388608) != 0), _1458)), or((_1484 ^ (_1427 == 393216)), or((_1368 ^ _1458), (_1506 ^ or(((_1279 & 8192000) == 6881280), (_1427 == 6946816))))))))))));
      _1567 = (_1423 * ((float)((bool)(and(or(_657, and((_1428 != 872415232), ((_1279 & 2113929216) != 1107296256))), (!or((_1475 ^ or(((int)_1279 < (int)0), _1462)), or((_1484 ^ (_1428 == 100663296)), or((_1368 ^ _1462), (_1506 ^ or(((_1279 & 2097152000) == 1761607680), (_1428 == 1778384896))))))))))));
      _1568 = ((int)(uint)((int)(or(or((_1428 == 671088640), ((uint)((int)(_1460) + (int)(-12)) < (uint)9)), or(or((_1427 == 2621440), ((uint)((int)(_1456) + (int)(-12)) < (uint)9)), or(or((_1425 == 40), ((uint)((int)(_1425) + (int)(-12)) < (uint)9)), or((_1426 == 10240), ((uint)((int)(_1452) + (int)(-12)) < (uint)9))))))));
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
    _1673 = select(or(_656, or(_655, _1360)), 0.01f, 1.0f);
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
    _1942 = float(_1138);
    _1943 = float(_1139);
    _1944 = float(_1140);
    if ((_109.x & 123) == 51) {
      _1951 = saturate(((_1943 + _1942) + _1944) * 1.2f);  // [sem: expr_sat]
    } else {
      _1951 = 1.0f;  // [sem: expr_sat]
    }
    _1952 = float(_1136);
    _1958 = (0.7f / min(max(max(max(_1942, _1943), _1944), 0.01f), 0.7f)) * _1951;
    _1968 = (((_1958 * _1942) + -0.04f) * _1952) + 0.04f;
    _1969 = (((_1958 * _1943) + -0.04f) * _1952) + 0.04f;
    _1970 = (((_1958 * _1944) + -0.04f) * _1952) + 0.04f;
    _1971 = select(_1108, 1.0f, ((((float(_1022.y) * _912) + (float(_1015.y) * _911)) + (float(_1030.y) * _913)) + (float(_1038.y) * _914)));
    if (!_1108) {
      // [sem: expr_sat]
      _1979 = saturate((((1.0f - (float(_1015.x) * _911)) - (float(_1022.x) * _912)) - (float(_1030.x) * _913)) - (float(_1038.x) * _914));
    } else {
      _1979 = 1.0f;  // [sem: expr_sat]
    }
    if (!or((_201 == 96), (_111 == 98))) {
      if ((uint)((int)(_111) + (int)(-105)) < (uint)2) {
        _1991 = _179;
        _1998 = (half)(select(or((_111 == 65), or((_111 == 107), _1991)), 0.0f, _1136));
      } else {
        if (!((uint)((int)(_111) + (int)(-11)) < (uint)9)) {
          _1991 = false;
          _1998 = (half)(select(or((_111 == 65), or((_111 == 107), _1991)), 0.0f, _1136));
        } else {
          _1998 = 0.0h;
        }
      }
    } else {
      _1998 = 0.0h;
    }
    _1999 = float(_1137);
    _2000 = max(0.1f, _1999);
    _2004 = (_1104 * _1104) + (_1102 * _1102);
    [branch]
    if (_1137 < 0.099975586h) {
      _2016 = ((__3__36__0__0__g_specularRayHitDistance.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_103, _104), 0.0f)).x);
    } else {
      _2016 = min(1000.0f, (sqrt(_2004 + (_1103 * _1103)) * 2.0f));
    }
    _2019 = _nearFarProj.x;
    _2020 = _2019 / (_2016 + _115);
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
    _2038 = mad(_2026, _1065, (_2022 * _1063));
    _2042 = mad(_2027, _1065, (_2023 * _1063));
    _2046 = mad(_2028, _1065, (_2024 * _1063));
    _2048 = mad(_2032, _2020, _2046) + _2036;
    _2056 = mad(_2032, _106.x, _2046) + _2036;
    _2057 = (mad(_2030, _106.x, _2038) + _2034) / _2056;
    _2058 = (mad(_2031, _106.x, _2042) + _2035) / _2056;
    _2059 = _2057 - _1063;
    _2060 = _2058 - _1065;
    _2061 = ((mad(_2030, _2020, _2038) + _2034) / _2048) - _2057;
    _2062 = ((mad(_2031, _2020, _2042) + _2035) / _2048) - _2058;
    _2069 = _renderParams.y;
    _2073 = select(or(_305, or(_202, (_2069 > 0.0f))), 1.0f, _1971);
    _2074 = _2073 * ((((_975.x * _912) + (_968.x * _911)) + (_985.x * _913)) + (_995.x * _914));
    _2075 = _2073 * ((((_975.y * _912) + (_968.y * _911)) + (_985.y * _913)) + (_995.y * _914));
    _2076 = _2073 * ((((_975.z * _912) + (_968.z * _911)) + (_985.z * _913)) + (_995.z * _914));
    _2077 = float(_1998);
    _2079 = _cavityParams.y;
    _2082 = min(max((_2079 + -1.0f), 0.0f), 2.0f);
    // [sem: expr_sat]
    _2108 = saturate(saturate(1.0f - (((_2077 * _115) / max(0.001f, _1148)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_2082 * 0.075f)) + max(0.02f, _1999)) + (saturate(_115 * 0.025f) * 0.1f)) * min(max((_115 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_2077) * 0.75f)));
    if (_111 == 64) {
      _2117 = ((saturate(_115 * 0.25f) * (_2108 + -0.39990234f)) + 0.39990234f);
    } else {
      _2117 = _2108;
    }
    _2119 = (_2082 * 16.0f) + 16.0f;
    _2125 = select((_2082 > 1.0f), 0.0f, saturate((1.0f / _2119) * (_115 - _2119)));
    _2126 = (_111 == 105);
    if (_2126) {
      _2134 = 1.0f;
      _2138 = select((_111 == 65), 0.0f, _2134);
    } else {
      if (!_1108) {
        _2134 = select((_111 == 107), 1.0f, ((_2125 + _2117) - (_2125 * _2117)));
        _2138 = select((_111 == 65), 0.0f, _2134);
      } else {
        _2138 = 0.0f;
      }
    }
    _2140 = _lightingParams.y;
    _2144 = saturate(_115 * 0.0625f);  // [sem: expr_sat]
    // [sem: expr_sat]
    _2148 = saturate(1.0f - (select((_2140 == 0.0f), 0.0f, _2138) * _2144)) * saturate(sqrt((_2062 * _2062) + (_2061 * _2061)));
    bool __defer_2137_2156 = false;
    if ((uint)_111 > (uint)50) {
      if (!or(((uint)_111 > (uint)67), (!_657))) {
        __defer_2137_2156 = true;
      } else {
        _2159 = _2000;
      }
    } else {
      if (_655) {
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
    _2174 = (((_2161 * _1646) - _1646) * _1646) + 1.0f;
    _2175 = (((_2161 * _1670) - _1670) * _1670) + 1.0f;
    _2176 = (((_2161 * _1622) - _1622) * _1622) + 1.0f;
    _2177 = (((_2161 * _1598) - _1598) * _1598) + 1.0f;
    _2194 = select(_305, 1.0f, saturate((_2161 / (_2174 * _2174)) * _1646));
    _2195 = select(_305, 1.0f, saturate((_2161 / (_2175 * _2175)) * _1670));
    _2196 = select(_305, 1.0f, saturate((_2161 / (_2176 * _2176)) * _1622));
    _2197 = select(_305, 1.0f, saturate((_2161 / (_2177 * _2177)) * _1598));
    _2217 = (((((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1750, _1743, 0))).x) * saturate(_1700)) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1245, _1743, 0))).x) * saturate(_1698))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1750, _1246, 0))).x) * saturate(_1702))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1245, _1246, 0))).x) * saturate(_1704));
    _2233 = exp2(log2(saturate(max(((1.0f - _2000) * 0.75f), (1.0f - _1148)))) * 0.1f);
    _2235 = (_2000 * _2000) + 1.001f;
    _2251 = select(_305, 1.0f, saturate((_1793 * _1793) * exp2(((((_2148 * 40.0f) * ((_2233 + _2235) / (_2235 - _2233))) + 1.0f) * 0.5f) * log2(saturate(_2000 * 1.5f)))));
    if (or(((uint)((int)(_111) + (int)(-12)) < (uint)9), or((_111 == 40), (_1568 != 0)))) {
      _2265 = ((saturate(_115 * 0.005f) * (_2251 + -1.0f)) + 1.0f);
      _2266 = false;
      _2267 = max(0.25f, _2217);
    } else {
      _2265 = _2251;
      _2266 = true;
      _2267 = _2217;
    }
    _2268 = _1220 - _2059;
    _2269 = _1221 - _2060;
    if (or(_1368, and(_1170, _2266))) {
      _2282 = (31.0f - (saturate(sqrt((_2269 * _2269) + (_2268 * _2268)) * 200.0f) * 24.0f));
    } else {
      _2282 = 63.0f;
    }
    _2287 = (_2000 * 3.0f) * saturate(1.0f - (_2148 * 20.0f));
    if (_1368) {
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
    _2309 = max(max(saturate(_1742), min(0.25f, saturate(max(0.0f, (1.0f / (max(_2291, ((_2267 * _2265) * _2282)) + 1.0f)))))), _2308);
    [branch]
    if (_1108) {
      _2316 = _bufferSizeAndInvSize.x;
      _2317 = _bufferSizeAndInvSize.y;
      _2320 = (_2316 * ((_2059 * 0.5f) + _103)) + -0.5f;
      _2321 = (_2317 * (_104 - (_2060 * 0.5f))) + -0.5f;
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
      if (_305) {
        _2338 = _bufferSizeAndInvSize.w;
        _2341 = _bufferSizeAndInvSize.z;
        // [sem: _3__36__0__0__g_stencilPrev_gather]
        _2357 = __3__36__0__0__g_stencilPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(((_2326 + 0.5f) * _2341), ((_2327 + 0.5f) * _2338)));
        _2364 = mad(_2357.w, 16777216, mad(_2357.z, 65536, mad(_2357.y, 256, _2357.x)));
        // [sem: expr_sat]
        _2393 = saturate(((float)((bool)(and(((uint)(_2364 & 24) > (uint)23), ((_2364 & 127) != 24))))) * saturate((_2194 * _1564) * _2334));
        // [sem: expr_sat]
        _2394 = saturate(((float)((bool)(and(((uint)(_2364 & 6144) > (uint)5888), ((_2364 & 32512) != 6144))))) * saturate((_2195 * _1565) * _2335));
        // [sem: expr_sat]
        _2395 = saturate(((float)((bool)(and(((uint)(_2364 & 1572864) > (uint)1507328), ((_2364 & 8323072) != 1572864))))) * saturate((_2196 * _1566) * _2333));
        // [sem: expr_sat]
        _2396 = saturate(((float)((bool)(and(((uint)(_2364 & 402653184) > (uint)385875968), ((_2364 & 2130706432) != 402653184))))) * saturate((_2197 * _1567) * _2332));
        _2420 = max(saturate(min(max(((_1135 / ((_623 * 0.005f) + 1.0f)) + (_2148 * 500.0f)), 0.03125f), 0.5f) + _2309), saturate(1.0f - dot(float4(_2393, _2394, _2395, _2396), float4(1.0f, 1.0f, 1.0f, 1.0f))));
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
      _2421 = _1245;
      _2422 = _1246;
      _2423 = saturate(_2194 * _1698);  // [sem: expr_sat]
      _2424 = saturate(_2195 * _1700);  // [sem: expr_sat]
      _2425 = saturate(_2196 * _1702);  // [sem: expr_sat]
      _2426 = saturate(_2197 * _1704);  // [sem: expr_sat]
    }
    _2427 = (uint)((uint)(_2422)) + (uint)(1);
    _2429 = __3__36__0__0__g_specularResultPrev.Load(int3(_2421, _2427, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2435 = ((float)((bool)(!(_1108 ^ ((half)(_2429.w) < 0.0h))))) * _2423;
    _2436 = (uint)((uint)(_2421)) + (uint)(1);
    _2437 = __3__36__0__0__g_specularResultPrev.Load(int3(_2436, _2427, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2443 = ((float)((bool)(!(_1108 ^ ((half)(_2437.w) < 0.0h))))) * _2424;
    _2444 = __3__36__0__0__g_specularResultPrev.Load(int3(_2436, _2422, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2450 = ((float)((bool)(!(_1108 ^ ((half)(_2444.w) < 0.0h))))) * _2425;
    _2451 = __3__36__0__0__g_specularResultPrev.Load(int3(_2421, _2422, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2457 = ((float)((bool)(!(_1108 ^ ((half)(_2451.w) < 0.0h))))) * _2426;
    _2526 = 1.0f / max(((_2144 * 0.000999f) + 1e-06f), dot(float4(_2435, _2443, _2450, _2457), float4(1.0f, 1.0f, 1.0f, 1.0f)));
    _2528 = -0.0f - (min(0.0f, (-0.0f - ((((_2435 * float(_2429.x)) + (_2443 * float(_2437.x))) + (_2450 * float(_2444.x))) + (_2457 * float(_2451.x))))) * _2526);
    _2530 = -0.0f - (min(0.0f, (-0.0f - ((((_2435 * float(_2429.y)) + (_2443 * float(_2437.y))) + (_2450 * float(_2444.y))) + (_2457 * float(_2451.y))))) * _2526);
    _2532 = -0.0f - (min(0.0f, (-0.0f - ((((_2435 * float(_2429.z)) + (_2443 * float(_2437.z))) + (_2450 * float(_2444.z))) + (_2457 * float(_2451.z))))) * _2526);
    _2533 = _2526 * min(0.0f, (-0.0f - ((((_2435 * float(_2429.w)) + (_2443 * float(_2437.w))) + (_2450 * float(_2444.w))) + (_2457 * float(_2451.w)))));
    _2542 = max(_2420, select(_1368, 0.0f, (saturate(max(0.0f, saturate(((1.0f - _1971) - _1979) * 2.0f))) * 0.25f)));
    if (_2069 == 0.0f) {
      _2545 = dot(float3(_2528, _2530, _2532), float3(0.212671f, 0.71516f, 0.072169f));
      _2546 = dot(float3(_2074, _2075, _2076), float3(0.212671f, 0.71516f, 0.072169f));
      _2548 = 1.0f / max(1e-06f, _2546);
      _2555 = ((min(_2545, _1804.z) / max(1e-09f, _2545)) * _1809) + saturate(1.0f - _1809);
      _2587 = max(max(max(_2542, ((_1809 * 0.5f) * saturate((((_1999 * 1000.0f) * _2148) * ((float(1.0h / ((half)(8.0h - ((half)(_1137 * 7.0h))))) * _1804.z) - _2545)) / max(1e-06f, _1804.z)))), (saturate(((_2545 - _2546) * _2148) * _2548) * 0.875f)), (saturate((_2545 - (_2546 * 4.0f)) * _2548) * 0.25f));
      _2588 = (_2555 * _2528);
      _2589 = (_2555 * _2530);
      _2590 = (_2555 * _2532);
    } else {
      _2587 = _2542;
      _2588 = _2528;
      _2589 = _2530;
      _2590 = _2532;
    }
    _2593 = _temporalReprojectionParams.w;
    _2595 = _environmentLightingHistory[1].w;
    _2598 = saturate(max(min(0.875f, _2587), (_2595 + _2593)));  // [sem: expr_sat]
    _2599 = _2588 * _1875;
    _2600 = _2589 * _1875;
    _2601 = _2590 * _1875;
    _2614 = ((max(0.001f, _1979) + _2533) * _2598) - _2533;
    _2624 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2598 * (_2074 - _2599)) + _2599))));
    _2625 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2598 * (_2075 - _2600)) + _2600))));
    _2626 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2598 * (_2076 - _2601)) + _2601))));
    __3__38__0__1__g_specularResultUAV[int2(_93, _95)] = float4((half)(half(_2624)), (half)(half(_2625)), (half)(half(_2626)), (half)(half(select(_1108, (-0.0f - _2614), _2614))));
    __3__38__0__1__g_specularSampleCountUAV[int2(_93, _95)] = saturate((_2267 * 0.984375f) + 0.015625f);
    _2638 = select(_1108, 0.0f, _2614);
    _2643 = float(half(lerp(_2638, 1.0f, _1999)));
    _2644 = (_201 == 64);
    _2646 = ((int)(uint)(_180)) ^ 1;
    if ((_2646 & ((int)(uint)(_2644))) == 0) {
      _2662 = saturate(exp2((_2643 * _2643) * (_115 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _2652 = _cavityParams.z;
      _2662 = select((_2652 > 0.0f), 0.0f, 1.0f);  // [sem: expr_sat]
    }
    _2664 = _cavityParams.x;
    _2665 = (_2664 == 0.0f);
    _2666 = select(_2665, 1.0f, _2662);
    if (_2644) {
      _2672 = (_2666 * _1968);
      _2673 = (_2666 * _1969);
      _2674 = (_2666 * _1970);
    } else {
      _2672 = _1968;
      _2673 = _1969;
      _2674 = _1970;
    }
    // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
    _2679 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1148), (1.0f - _2643)), 0.0f);
    _2690 = select(or(_2644, _1108), 1.0f, _2666) * _1874;
    if ((uint)_1367 > (uint)16) {
      if (and((_111 != 7), (!or((_111 == 6), or((_201 == 106), or(((uint)((int)(_111) + (int)(-27)) < (uint)2), or((_111 == 26), or(_1108, _2126)))))))) {
        _2721 = exp2(log2(_2638) * (saturate(_115 * 0.03125f) + 1.0f));
        _2723 = _viewPos.x;
        _2724 = _viewPos.y;
        _2725 = _viewPos.z;
        _2730 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_103, _104), 0.0f);  // [sem: _3__36__0__0__g_puddleMask_sampleLod]
        bool __branch_chain_2715;
        if (or((_111 == 15), or((_201 == 12), ((_109.x & 124) == 16)))) {
          _2749 = false;
          _2750 = true;
          __branch_chain_2715 = true;
        } else {
          if (!((uint)_111 > (uint)10)) {
            _2749 = true;
            _2750 = _2126;
            __branch_chain_2715 = true;
          } else {
            if ((uint)_111 < (uint)20) {
              _2749 = false;
              _2750 = _2126;
              __branch_chain_2715 = true;
            } else {
              if (!(_111 == 97)) {
                _2749 = (_111 != 107);
                _2750 = _2126;
                __branch_chain_2715 = true;
              } else {
                _2947 = _1952;
                _2948 = _1999;
                _2949 = _1942;
                _2950 = _1943;
                _2951 = _1944;
                __branch_chain_2715 = false;
              }
            }
          }
        }
        if (__branch_chain_2715) {
          if (_2730.w < 1.0f) {
            _2754 = _weatherCheckFlag;
            if ((_2754 & 5) == 5) {
              if (_2730.y < 1.0f) {
                _2760 = (_111 == 36);
                if (!_2760) {
                  _2763 = _climateTextureSize.x;
                  _2764 = _climateTextureSize.y;
                  _2770 = _climateTextureOnePixelMeter.x;
                  _2771 = _climateTextureOnePixelMeter.y;
                  // [sem: _3__36__0__0__g_climateSandTex_sampleLod]
                  _2782 = __3__36__0__0__g_climateSandTex.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_2763) >> 1))) + ((_2723 + _1102) / _2770)) / ((float)((int)(_2763)))), (1.0f - ((((float)((int)((int)(_2764) >> 1))) + ((_2725 + _1104) / _2771)) / ((float)((int)(_2764)))))), 0.0f);
                  _2788 = _2782.x;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2789 = _2782.y;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2790 = _2782.z;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2791 = _2782.w;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                } else {
                  _2788 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2789 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2790 = 0.1f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2791 = 0.5f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                }
                _2793 = _paramGlobalSand.x;
                _2795 = _paramGlobalSand.y;
                _2798 = 1.0f - saturate(((_2724 + _1103) - _2793) / _2795);
                if (!(_2798 <= 0.0f)) {
                  _2801 = saturate(_2721);  // [sem: _2721_sat]
                  _2814 = ((_2789 * 0.33951f) + (_2788 * 0.61312f)) + (_2790 * 0.04737f);
                  _2815 = ((_2789 * 0.91636f) + (_2788 * 0.0702f)) + (_2790 * 0.01345f);
                  _2816 = ((_2789 * 0.10958f) + (_2788 * 0.02062f)) + (_2790 * 0.8698f);
                  _2821 = select(_2750, 1.0f, ((float)((bool)(saturate(dot(float3(_713, _714, _715), float3(0.0f, 1.0f, 0.0f))) > 0.5f))));
                  _2823 = _enableSandAO;
                  bool __defer_2800_2856 = false;
                  if (_2823 == 1) {
                    _2826 = 1.0f - _2730.x;  // [sem: _3__36__0__0__g_puddleMask_sampleLod_derived]
                    if (_2760) {
                      _2857 = ((((_2826 * 10.0f) * _2791) * _2798) * _2801);
                      __defer_2800_2856 = true;
                    } else {
                      _2837 = saturate(_2791 + -0.5f);  // [sem: expr_sat]
                      _2860 = _2814;
                      _2861 = _2815;
                      _2862 = _2816;
                      // [sem: _2857_sat]
                      _2863 = ((((_2837 * 2.0f) * max((_2821 * _2730.x), min((_2801 * ((_2730.x * 7.0f) + 3.0f)), (_2837 * 40.0f)))) + (((_2826 * 10.0f) * _2801) * saturate((0.5f - _2791) * 2.0f))) * _2798);
                    }
                  } else {
                    _2855 = ((_2798 * _2791) * _2730.x) * _2821;
                    if (_2760) {
                      _2857 = _2855;
                      __defer_2800_2856 = true;
                    } else {
                      _2860 = _2814;
                      _2861 = _2815;
                      _2862 = _2816;
                      _2863 = _2855;  // [sem: _2857_sat]
                    }
                  }
                  if (__defer_2800_2856) {
                    _2860 = _2814;
                    _2861 = _2815;
                    _2862 = _2816;
                    _2863 = saturate(_2857);  // [sem: _2857_sat]
                  }
                } else {
                  _2860 = 0.0f;
                  _2861 = 0.0f;
                  _2862 = 0.0f;
                  _2863 = 0.0f;  // [sem: _2857_sat]
                }
                _2867 = ((1.0f - _2730.w) * (1.0f - _2730.y)) * _2863;
                _2868 = (_2867 > 0.0001f);
                if (_2868) {
                  if (_2750) {
                    _2871 = saturate(_2867);  // [sem: _2867_sat]
                    _2898 = (((sqrt(_2860 * _1942) - _1942) * _2871) + _1942);
                    _2899 = (((sqrt(_2861 * _1943) - _1943) * _2871) + _1943);
                    _2900 = (((sqrt(_2862 * _1944) - _1944) * _2871) + _1944);
                  } else {
                    _2898 = ((_2867 * (_2860 - _1942)) + _1942);
                    _2899 = ((_2867 * (_2861 - _1943)) + _1943);
                    _2900 = ((_2867 * (_2862 - _1944)) + _1944);
                  }
                } else {
                  _2898 = _1942;
                  _2899 = _1943;
                  _2900 = _1944;
                }
                if (and(_2760, _2868)) {
                  if (_2750) {
                    _2915 = (((sqrt(_1999 * 0.25f) - _1999) * saturate(_2867)) + _1999);
                    _2916 = _2898;
                    _2917 = _2899;
                    _2918 = _2900;
                  } else {
                    _2915 = ((_2867 * (0.25f - _1999)) + _1999);
                    _2916 = _2898;
                    _2917 = _2899;
                    _2918 = _2900;
                  }
                } else {
                  _2915 = _1999;
                  _2916 = _2898;
                  _2917 = _2899;
                  _2918 = _2900;
                }
              } else {
                _2915 = _1999;
                _2916 = _1942;
                _2917 = _1943;
                _2918 = _1944;
              }
              _2919 = saturate(_2916);  // [sem: _2916_sat]
              _2920 = saturate(_2917);  // [sem: _2917_sat]
              _2921 = saturate(_2918);  // [sem: _2918_sat]
              _2926 = (_2915 * (1.0f - _2721)) + _2721;
              _2929 = ((_2915 - _2926) * _2730.y) + _2926;
              _2936 = (((_2721 * _2721) * _2730.z) * ((float)((bool)(_2749)))) * saturate(dot(float3(_713, _714, _715), float3(0.0f, 1.0f, 0.0f)));
              _2937 = _2936 * -0.5f;
              _2947 = (_1952 - (_2721 * _1952));
              _2948 = (_2929 - (_2936 * _2929));
              _2949 = ((_2937 * _2919) + _2919);
              _2950 = ((_2937 * _2920) + _2920);
              _2951 = ((_2937 * _2921) + _2921);
            } else {
              _2947 = _1952;
              _2948 = _1999;
              _2949 = _1942;
              _2950 = _1943;
              _2951 = _1944;
            }
          } else {
            _2947 = _1952;
            _2948 = _1999;
            _2949 = _1942;
            _2950 = _1943;
            _2951 = _1944;
          }
        }
        _2958 = (half)(half(_2947));
        _2959 = (half)(half(_2948));
        _2960 = (half)(half(_2949));
        _2961 = (half)(half(_2950));
        _2962 = (half)(half(_2951));
        _2963 = _2721;
      } else {
        _2958 = _1136;
        _2959 = _1137;
        _2960 = _1138;
        _2961 = _1139;
        _2962 = _1140;
        _2963 = _2638;
      }
    } else {
      _2958 = _1136;
      _2959 = _1137;
      _2960 = _1138;
      _2961 = _1139;
      _2962 = _1140;
      _2963 = _2638;
    }
    _2965 = __3__36__0__0__g_sceneShadowColor.Load(int3(_93, _95, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    _2969 = float(_2965.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _2970 = float(_2965.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _2971 = float(_2965.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    [branch]
    if (_1108) {
      _2974 = __3__36__0__0__g_sceneNormal.Load(int3(_93, _95, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      _2990 = min(1.0f, ((((float)((uint)((uint)(_2974.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _2991 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2974.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _2992 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2974.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _2994 = rsqrt(dot(float3(_2990, _2991, _2992), float3(_2990, _2991, _2992)));  // [sem: invLength]
      _3002 = (half)(half(_2994 * _2990));
      _3003 = (half)(half(_2994 * _2991));
      _3004 = (half)(half(_2994 * _2992));
    } else {
      _3002 = _277;
      _3003 = _278;
      _3004 = _279;
    }
    _3006 = _sunDirection.y;
    _3007 = (_3006 > 0.0f);
    bool __branch_chain_3001;
    if (_3007) {
      __branch_chain_3001 = true;
    } else {
      _3010 = _moonDirection.y;
      if (_3006 > _3010) {
        __branch_chain_3001 = true;
      } else {
        __branch_chain_3001 = false;
      }
    }
    if (__branch_chain_3001) {
      _3013 = _sunDirection.x;
      _3014 = _sunDirection.z;
      _3019 = _3013;
      _3020 = _3006;
      _3021 = _3014;
    } else {
      _3016 = _moonDirection.x;
      _3017 = _moonDirection.z;
      _3019 = _3016;
      _3020 = _3010;
      _3021 = _3017;
    }
    bool __defer_3018_3026 = false;
    if (_3007) {
      __defer_3018_3026 = true;
    } else {
      _3024 = _moonDirection.y;
      if (_3006 > _3024) {
        __defer_3018_3026 = true;
      } else {
        _3062 = _precomputedAmbient7.w;
        _3064 = _underwaterLightExtinction;
        if (!(_3064 == 0.0f)) {
          _3068 = _atmosphereSeaBaseline;
          _3070 = _viewPos.y;
          _3071 = _underwaterExtinctionStartDepth;
          _3074 = _underwaterExtinctionEndDepth;
          _3079 = saturate(((_3068 - _3071) - _3070) / (_3074 - _3071));  // [sem: expr_sat]
        } else {
          _3079 = 0.0f;  // [sem: expr_sat]
        }
        _3081 = _underwatertExtinctionScale.x;
        _3086 = _exposure0.x;
        _3088 = _inverseExposureBoostMax;
        _3094 = _moonDirection.x;
        _3095 = _moonDirection.z;
        _3096 = _sunDirection.x;
        _3097 = _sunDirection.z;
        _3103 = ((exp2(((-0.0f - ((_3064 * _3079) * _3081)) / min(_3088, max(1.0f, _3086))) * 1.442695f) * _3062) * (0.5f - (dot(float3(_3096, _3006, _3097), float3(_3094, _3024, _3095)) * 0.5f)));
      }
    }
    if (__defer_3018_3026) {
      _3028 = _precomputedAmbient7.y;
      _3030 = _underwaterLightExtinction;
      if (!(_3030 == 0.0f)) {
        _3034 = _atmosphereSeaBaseline;
        _3036 = _viewPos.y;
        _3037 = _underwaterExtinctionStartDepth;
        _3040 = _underwaterExtinctionEndDepth;
        _3045 = saturate(((_3034 - _3037) - _3036) / (_3040 - _3037));  // [sem: expr_sat]
      } else {
        _3045 = 0.0f;  // [sem: expr_sat]
      }
      _3047 = _underwatertExtinctionScale.x;
      _3052 = _exposure0.x;
      _3054 = _inverseExposureBoostMax;
      _3103 = (exp2(((-0.0f - ((_3030 * _3045) * _3047)) / min(_3054, max(1.0f, _3052))) * 1.442695f) * _3028);
    }
    _3105 = _earthRadius;
    _3107 = _viewPos.x;
    _3108 = _viewPos.y;
    _3109 = _viewPos.z;
    _3110 = _3107 + _1102;
    _3112 = (_3105 + _1103) + _3108;
    _3113 = _3109 + _1104;
    _3119 = sqrt(((_3110 * _3110) + (_3112 * _3112)) + (_3113 * _3113));
    _3124 = dot(float3((_3110 / _3119), (_3112 / _3119), (_3113 / _3119)), float3(_3019, _3020, _3021));
    _3126 = _atmosphereThickness;
    _3130 = min(max(((_3119 - _3105) / _3126), 16.0f), (_3126 + -16.0f));
    _3138 = max(_3130, 0.0f);
    _3145 = (-0.0f - sqrt((_3138 + (_3105 * 2.0f)) * _3138)) / (_3138 + _3105);
    if (_3124 > _3145) {
      _3168 = ((exp2(log2(saturate((_3124 - _3145) / (1.0f - _3145))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _3168 = ((exp2(log2(saturate((_3145 - _3124) / (_3145 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
    _3172 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_3130 + -16.0f) / (_3126 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _3168), 0.0f);
    _3176 = _rayleighScatteringColor;
    _3189 = _mieAerosolDensity;
    _3190 = _mieAerosolAbsorption;
    _3194 = ((_3172.y * 2e-05f) * _3189) * (_3190 + 1.0f);
    _3196 = _ozoneRatio;
    _3212 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_3176)) >> 16) & 255)))) * 1.9607843e-07f) + (_3196 * 2.0556001e-06f)) * _3172.x) + _3194) * -1.442695f);
    _3213 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_3176)) >> 8) & 255)))) * 1.9607843e-07f) + (_3196 * 4.9788005e-06f)) * _3172.x) + _3194) * -1.442695f);
    _3214 = exp2(((((_3196 * 2.1360002e-07f) + (((float)((uint)((uint)(_3176 & 255)))) * 1.9607843e-07f)) * _3172.x) + _3194) * -1.442695f);
    _3230 = sqrt(_2004);
    _3232 = _cloudAltitude;
    _3238 = (_3232 - (max(((_3230 * _3230) + -400000.0f), 0.0f) * 1e-06f)) - _3108;
    _3246 = _cloudThickness;
    _3250 = (_3246 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_3020 > 0.0f))) - (int)((int)(uint)((int)(_3020 < 0.0f)))))) * 0.5f))) + _3238;
    if (_1103 < _3238) {
      _3253 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3019, _3020, _3021));
      _3259 = select((abs(_3253) < 1e-08f), 1e+08f, ((_3250 - dot(float3(0.0f, 1.0f, 0.0f), float3(_1102, _1103, _1104))) / _3253));
      _3265 = ((_3259 * _3019) + _1102);
      _3266 = _3250;
      _3267 = ((_3259 * _3021) + _1104);
    } else {
      _3265 = _1102;
      _3266 = _1103;
      _3267 = _1104;
    }
    _3278 = _cloudScatteringCoefficient;
    _3279 = _distanceScale;
    _3287 = saturate(abs(_3020) * 4.0f);  // [sem: expr_sat]
    _3289 = (_3287 * _3287) * exp2(((_3279 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_3265 * 5e-05f) + 0.5f), ((_3266 - _3238) / _3246), ((_3267 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_3278 / _3279));
    _3296 = ((1.0f - _3289) * saturate(((_1103 - _3246) - _3238) * 0.1f)) + _3289;
    _3297 = _3296 * (((_3213 * 0.33951f) + (_3212 * 0.61312f)) + (_3214 * 0.04737f));
    _3298 = _3296 * (((_3213 * 0.91636f) + (_3212 * 0.0702f)) + (_3214 * 0.01345f));
    _3299 = _3296 * (((_3213 * 0.10958f) + (_3212 * 0.02062f)) + (_3214 * 0.8698f));
    _3316 = _lightingParams.x;
    if (!(_609) || !(or(((uint)_111 < (uint)20), (_111 == 107)))) {
      _3324 = (_111 == 20);
    } else {
      _3324 = true;
    }
    if (_111 == 19) {
      _3333 = true;
      _3336 = _3333;
      _3337 = (_111 == 106);
    } else {
      _3327 = (_111 == 107);
      if (!or((_201 == 26), or(_2126, (_111 == 28)))) {
        _3333 = _3327;
        _3336 = _3333;
        _3337 = (_111 == 106);
      } else {
        _3336 = _3327;
        _3337 = true;
      }
    }
    _3338 = float(_3002);
    _3339 = float(_3003);
    _3340 = float(_3004);
    if (_111 == 97) {
      _3351 = ((int)((uint)((uint)((int)(min16uint)((int)(((int)(((uint16_t)(__3__36__0__0__g_sceneDecalMask.Load(int3(_93, _95, 0)))).x)) & 2)))) >> 1) + (int)(97));
    } else {
      _3351 = _111;
    }
    _3354 = (_3351 == 40);
    _3358 = float(saturate(_199));
    _3359 = _3358 * _3358;
    _3360 = _3359 * _3359;
    _3361 = _3360 * _3360;
    _3363 = _bufferSizeAndInvSize.z;
    _3364 = _bufferSizeAndInvSize.w;
    _3372 = ((_3361 * _3361) * select(or(or(_305, or(_3336, _3337)), _3354), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_3363 * _98), (_3364 * _99)), 0.0f))).y);
    _3377 = _3338 - (_3372 * _3338);
    _3378 = (_3372 * (1.0f - _3339)) + _3339;
    _3379 = _3340 - (_3372 * _3340);
    _3381 = rsqrt(dot(float3(_3377, _3378, _3379), float3(_3377, _3378, _3379)));  // [sem: invLength]
    _3382 = _3377 * _3381;
    _3383 = _3378 * _3381;
    _3384 = _3379 * _3381;
    bool __branch_chain_3350;
    if (_3007) {
      __branch_chain_3350 = true;
    } else {
      _3387 = _moonDirection.y;
      if (_3006 > _3387) {
        __branch_chain_3350 = true;
      } else {
        __branch_chain_3350 = false;
      }
    }
    if (__branch_chain_3350) {
      _3390 = _sunDirection.x;
      _3391 = _sunDirection.z;
      _3396 = _3390;
      _3397 = _3006;
      _3398 = _3391;
    } else {
      _3393 = _moonDirection.x;
      _3394 = _moonDirection.z;
      _3396 = _3393;
      _3397 = _3387;
      _3398 = _3394;
    }
    _3399 = _3316 * _3103;
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The game converts the direct beam's transmittance to working space a second time
    //              here: _3297/_3298/_3299 are already the working-space result of that same matrix
    //              applied to the exp2 transmittance triple, scaled by the cloud blend. The matrix
    //              has unit row sums, so applying it twice preserves luminance and only desaturates,
    //              most visibly at low sun where the beam is strongly tinted. On uses the single
    //              conversion so low-sun light keeps the colour of the sky it arrives through.
    _3400 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_3297 * _3399) : ((((_3297 * 0.61312f) + (_3298 * 0.33951f)) + (_3299 * 0.04737f)) * _3399);
    _3401 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_3298 * _3399) : ((((_3297 * 0.0702f) + (_3298 * 0.91636f)) + (_3299 * 0.01345f)) * _3399);
    _3402 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_3299 * _3399) : ((((_3297 * 0.02062f) + (_3298 * 0.10958f)) + (_3299 * 0.8698f)) * _3399);
    // RenoDX: <<< [Patch: DirectLightMatrixFix]
    _3403 = _3396 - _1141;
    _3404 = _3397 - _1143;
    _3405 = _3398 - _1145;
    _3407 = rsqrt(dot(float3(_3403, _3404, _3405), float3(_3403, _3404, _3405)));  // [sem: invLength]
    _3408 = _3407 * _3403;
    _3409 = _3407 * _3404;
    _3410 = _3407 * _3405;
    _3411 = dot(float3(_3338, _3339, _3340), float3(_3396, _3397, _3398));
    _3412 = dot(float3(_3382, _3383, _3384), float3(_3396, _3397, _3398));
    _3414 = saturate(dot(float3(_3382, _3383, _3384), float3(_1142, _1144, _1146)));  // [sem: expr_sat]
    _3416 = saturate(dot(float3(_3382, _3383, _3384), float3(_3408, _3409, _3410)));  // [sem: expr_sat]
    _3419 = saturate(dot(float3(_3396, _3397, _3398), float3(_3408, _3409, _3410)));  // [sem: expr_sat]
    _3421 = float(max(0.010002136h, _2959));
    _3422 = saturate(_3411);  // [sem: _3411_sat]
    _3423 = _3421 * _3421;
    _3424 = _3423 * _3423;
    _3425 = 1.0f - _3424;
    _3426 = 1.0f - _3419;
    _3427 = _3426 * _3426;
    _3430 = ((_3427 * _3427) * _3426) + _3419;
    _3431 = 1.0f - _3422;
    _3432 = _3431 * _3431;
    _3437 = 1.0f - _3414;
    _3438 = _3437 * _3437;
    // [sem: expr_sat]
    _3466 = saturate((_3422 * 0.31830987f) * ((((((1.0f - ((_3432 * _3432) * (_3431 * 0.75f))) * (1.0f - ((_3438 * _3438) * (_3437 * 0.75f)))) - _3430) * saturate((_3425 * 2.2f) + -0.5f)) + _3430) + ((exp2(-0.0f - (max(((_3425 * 73.2f) + -21.2f), 8.9f) * sqrt(_3416))) * _3419) * ((((_3425 * 34.5f) + -59.0f) * _3425) + 24.5f))));
    _3467 = _3351 & 126;
    bool __branch_chain_3395;
    if (or((_3351 == 98), (_3467 == 96))) {
      _3478 = true;
      __branch_chain_3395 = true;
    } else {
      if ((uint)((int)(_3351) + (int)(-105)) < (uint)2) {
        _3478 = _179;
        __branch_chain_3395 = true;
      } else {
        if (!((uint)((int)(_3351) + (int)(-11)) < (uint)9)) {
          _3478 = false;
          __branch_chain_3395 = true;
        } else {
          __branch_chain_3395 = false;
        }
      }
    }
    if (__branch_chain_3395) {
      if (or((_3351 == 65), or((_3351 == 107), _3478))) {
        _3486 = 0.0f;
      } else {
        _3486 = float(_2958);
      }
    } else {
      _3486 = 0.0f;
    }
    _3488 = ((_3351 & 123) == 51);
    _3489 = float(_2960);
    _3490 = float(_2961);
    _3491 = float(_2962);
    if (_3488) {
      _3498 = saturate(((_3490 + _3489) + _3491) * 1.2f);  // [sem: expr_sat]
    } else {
      _3498 = 1.0f;  // [sem: expr_sat]
    }
    _3504 = (0.7f / min(max(max(max(_3489, _3490), _3491), 0.01f), 0.7f)) * _3498;
    _3514 = (((_3504 * _3489) + -0.04f) * _3486) + 0.04f;
    _3515 = (((_3504 * _3490) + -0.04f) * _3486) + 0.04f;
    _3516 = (((_3504 * _3491) + -0.04f) * _3486) + 0.04f;
    _3517 = float(_2959);
    _3518 = (_3467 == 64);
    _3521 = ((((int)(uint)(_3518)) & _2646) == 0);
    if (_3521) {
      _3533 = saturate(exp2((_3517 * _3517) * (_115 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3523 = _cavityParams.z;
      _3533 = select((_3523 > 0.0f), 0.0f, 1.0f);  // [sem: expr_sat]
    }
    _3534 = select(_2665, 1.0f, _3533);
    if (_3518) {
      _3540 = (_3534 * _3514);
      _3541 = (_3534 * _3515);
      _3542 = (_3534 * _3516);
    } else {
      _3540 = _3514;
      _3541 = _3515;
      _3542 = _3516;
    }
    _3545 = saturate(1.0f - saturate(dot(float3(_1142, _1144, _1146), float3(_3408, _3409, _3410))));  // [sem: expr_sat]
    _3546 = _3545 * _3545;
    _3548 = (_3546 * _3546) * _3545;
    _3551 = _3548 * saturate(_3541 * 50.0f);
    _3552 = 1.0f - _3548;
    if (!_305) {
      _3560 = saturate(_3412);  // [sem: _3412_sat]
      _3561 = 1.0f - _3423;
      _3573 = (((_3424 * _3416) - _3416) * _3416) + 1.0f;
      _3577 = (_3424 / ((_3573 * _3573) * 3.1415927f)) * (0.5f / ((((_3561 * _3414) + _3423) * _3412) + (((_3561 * _3412) + _3423) * _3414)));
      _3591 = ((_3560 * _2969) * max((_3577 * ((_3552 * _3540) + _3551)), 0.0f));
      _3592 = ((_3560 * _2970) * max((_3577 * ((_3552 * _3541) + _3551)), 0.0f));
      _3593 = ((_3560 * _2971) * max((_3577 * ((_3552 * _3542) + _3551)), 0.0f));
    } else {
      _3591 = 0.0f;
      _3592 = 0.0f;
      _3593 = 0.0f;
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
          float3(_3396, _3397, _3398),
          float3(_3338, _3339, _3340),
          _3411,
          float3(_3489, _3490, _3491),
          float3(_2969, _2970, _2971),
          float3(_3400, _3401, _3402),
          FOLIAGE_TRANSMISSION_THICKNESS);
      _rndx_foliageTransR = _rndx_ftResult.transmission.x;
      _rndx_foliageTransG = _rndx_ftResult.transmission.y;
      _rndx_foliageTransB = _rndx_ftResult.transmission.z;
      if (_rndx_ftResult.diffuseScale > 0.0f) {
        _3466 *= _rndx_ftResult.diffuseScale;
      } else {
        float _rndx_wrap = 0.25f * (1.0f - FOLIAGE_TRANSMISSION_THICKNESS);
        _3466 = max(0.0f, (_3411 + _rndx_wrap) / (1.0f + _rndx_wrap)) * 0.31830987334251404f * 0.75f;
      }
    }
    // RenoDX: <<< [Patch: FoliageTransmission]
    if (or(_3324, (_3467 == 6))) {
      _3602 = ((max(0.0f, (0.3f - _3411)) * 0.23190688f) + _3466);
    } else {
      _3602 = _3466;
    }
    if (_3354) {
      _3609 = max(0.0f, (0.3f - _3411)) * 0.23190688f;
      _3617 = ((_3609 + _3602) * _2969);
      _3618 = ((_3609 + _3602) * _2970);
      _3619 = ((_3609 + _3602) * _2971);
    } else {
      _3617 = (_2969 * _3602);
      _3618 = (_2970 * _3602);
      _3619 = (_2971 * _3602);
    }
    _3623 = (_3617 * _3400) + (_1932 * _1874);
    _3624 = (_3618 * _3401) + (_1933 * _1874);
    _3625 = (_3619 * _3402) + (_1934 * _1874);
    // RenoDX: >>> [Patch: FoliageTransmission] [Version: 1.16.00]
    // Description: Adds the gated foliage transmission accumulated above to the three clean-decompile direct-diffuse outputs after all native component equations have completed. With the feature disabled the accumulators are zero, so this insertion is exactly neutral.
    _3623 += _rndx_foliageTransR;
    _3624 += _rndx_foliageTransG;
    _3625 += _rndx_foliageTransB;
    // RenoDX: <<< [Patch: FoliageTransmission]
    _3627 = _frameNumber.x;
    _3628 = (uint)((uint)(_3627)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_3628)) + (uint)((uint)(_93)))) | (int)((int)((uint)((uint)(_3628)) + (uint)((uint)(_95))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_93) >> 5), ((int)(_95) >> 5))] = float4((half)(half(_3623)), (half)(half(_3624)), (half)(half(_3625)), 1.0f);
    }
    _3643 = ((uint)(_3351 & 24) > (uint)23);
    if (_3521) {
      _3660 = saturate(exp2((_3517 * _3517) * (_115 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3650 = _cavityParams.z;
      _3660 = select((_3650 > 0.0f), select(_180, 0.0f, _1134), 1.0f);  // [sem: expr_sat]
    }
    _3662 = _cavityParams.x;
    _3667 = _underwaterLightExtinction;
    if (!(_3667 == 0.0f)) {
      _3671 = _atmosphereSeaBaseline;
      _3673 = _viewPos.y;
      _3674 = _underwaterExtinctionStartDepth;
      _3677 = _underwaterExtinctionEndDepth;
      _3683 = (-0.0f - saturate(((_3671 - _3674) - _3673) / (_3677 - _3674)));
    } else {
      _3683 = -0.0f;
    }
    _3685 = _underwatertExtinctionScale.x;
    _3689 = _exposure0.x;
    _3691 = _inverseExposureBoostMax;
    _3695 = exp2((((_3683 * _3667) * _3685) / min(_3691, max(1.0f, _3689))) * 1.442695f);
    _3711 = select(_3518, 1.0f, (select((_3662 == 0.0f), 1.0f, _3660) * select(and(_179, _3643), (1.0f - _1134), 1.0f)));
    _3715 = min(60000.0f, ((((((_2679.x * _2672) + _2679.y) * _2624) * _2690) - min(0.0f, (-0.0f - ((_3400 * _3591) * _3695)))) * _3711));
    _3716 = min(60000.0f, ((((((_2679.x * _2673) + _2679.y) * _2625) * _2690) - min(0.0f, (-0.0f - ((_3401 * _3592) * _3695)))) * _3711));
    _3717 = min(60000.0f, ((((((_2679.x * _2674) + _2679.y) * _2626) * _2690) - min(0.0f, (-0.0f - ((_3402 * _3593) * _3695)))) * _3711));
    _3719 = _renderParams.x;
    _3720 = 1.0f - _3719;
    _3730 = float(half((_3719 * _3489) + _3720));
    _3731 = float(half((_3719 * _3490) + _3720));
    _3732 = float(half((_3719 * _3491) + _3720));
    if (_3488) {
      _3739 = saturate(((_3730 + _3731) + _3732) * 1.2f);  // [sem: expr_sat]
    } else {
      _3739 = 1.0f;  // [sem: expr_sat]
    }
    _3740 = float(_2958);
    _3746 = (0.7f / min(max(max(max(_3730, _3731), _3732), 0.01f), 0.7f)) * _3739;
    _3753 = ((_3746 * _3730) + -0.04f) * _3740;
    _3754 = ((_3746 * _3731) + -0.04f) * _3740;
    _3755 = ((_3746 * _3732) + -0.04f) * _3740;
    _3756 = _3753 + 0.04f;
    _3757 = _3754 + 0.04f;
    _3758 = _3755 + 0.04f;
    _3762 = (_3756 * _2679.x) + _2679.y;
    _3763 = (_3757 * _2679.x) + _2679.y;
    _3764 = (_3758 * _2679.x) + _2679.y;
    _3766 = (1.0f - _2679.y) - _2679.x;
    _3773 = ((0.96f - _3753) * 0.04761905f) + _3756;
    _3774 = ((0.96f - _3754) * 0.04761905f) + _3757;
    _3775 = ((0.96f - _3755) * 0.04761905f) + _3758;
    _3792 = saturate(1.0f - _2963);  // [sem: expr_sat]
    _3793 = (((_3762 * _3773) / (1.0f - (_3773 * _3766))) * _3766) * _3792;
    _3794 = (((_3763 * _3774) / (1.0f - (_3774 * _3766))) * _3766) * _3792;
    _3795 = (((_3764 * _3775) / (1.0f - (_3775 * _3766))) * _3766) * _3792;
    _3806 = float(1.0h - _2958);
    _3816 = half(((_3730 * _3806) * saturate((1.0f - _3793) - _3762)) + _3793);
    _3817 = half(((_3731 * _3806) * saturate((1.0f - _3794) - _3763)) + _3794);
    _3818 = half(((_3732 * _3806) * saturate((1.0f - _3795) - _3764)) + _3795);
    _3820 = _renderParams2.x;
    if (and(_3518, (_3820 == 0.0f))) {
      _3834 = true;
      _3835 = (half)(exp2((half)((half)(log2(_3816)) * 0.5h)));
      _3836 = (half)(exp2((half)((half)(log2(_3817)) * 0.5h)));
      _3837 = (half)(exp2((half)((half)(log2(_3818)) * 0.5h)));
    } else {
      _3834 = false;
      _3835 = _3816;
      _3836 = _3817;
      _3837 = _3818;
    }
    _3838 = float(_3835);
    _3839 = float(_3836);
    _3840 = float(_3837);
    _3841 = _3838 * _3623;
    _3842 = _3839 * _3624;
    _3843 = _3840 * _3625;
    _3853 = (_3841 * select(_3834, _3838, 1.0f)) + (_3715 * _3740);
    _3854 = (_3842 * select(_3834, _3839, 1.0f)) + (_3716 * _3740);
    _3855 = (_3843 * select(_3834, _3840, 1.0f)) + (_3717 * _3740);
    if (!_136) {
      _3857 = QuadReadLaneAt(_3853, 0);
      _3858 = QuadReadLaneAt(_3854, 0);
      _3859 = QuadReadLaneAt(_3855, 0);
      _3860 = QuadReadLaneAt(_3853, 1);
      _3861 = QuadReadLaneAt(_3854, 1);
      _3862 = QuadReadLaneAt(_3855, 1);
      _3866 = QuadReadLaneAt(_3853, 2);
      _3867 = QuadReadLaneAt(_3854, 2);
      _3868 = QuadReadLaneAt(_3855, 2);
      _3872 = QuadReadLaneAt(_3853, 3);
      _3873 = QuadReadLaneAt(_3854, 3);
      _3874 = QuadReadLaneAt(_3855, 3);
      _3882 = ((((_3860 + _3857) + _3866) + _3872) * 0.25f);
      _3883 = ((((_3861 + _3858) + _3867) + _3873) * 0.25f);
      _3884 = ((((_3862 + _3859) + _3868) + _3874) * 0.25f);
    } else {
      _3882 = _3853;
      _3883 = _3854;
      _3884 = _3855;
    }
    _3887 = ((((int)(_93) | (int)(_95)) & 1) == 0);
    [branch]
    if (_3887) {
      _3889 = dot(float3(_3882, _3883, _3884), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_93) >> 1), ((int)(_95) >> 1))] = float4(min(60000.0f, _3882), min(60000.0f, _3883), min(60000.0f, _3884), min(60000.0f, select((_1732 != 0), (-0.0f - _3889), _3889)));
    }
    if (!_136) {
      _3902 = QuadReadLaneAt(_3715, 0);
      _3903 = QuadReadLaneAt(_3716, 0);
      _3904 = QuadReadLaneAt(_3717, 0);
      _3905 = QuadReadLaneAt(_3715, 1);
      _3906 = QuadReadLaneAt(_3716, 1);
      _3907 = QuadReadLaneAt(_3717, 1);
      _3911 = QuadReadLaneAt(_3715, 2);
      _3912 = QuadReadLaneAt(_3716, 2);
      _3913 = QuadReadLaneAt(_3717, 2);
      _3917 = QuadReadLaneAt(_3715, 3);
      _3918 = QuadReadLaneAt(_3716, 3);
      _3919 = QuadReadLaneAt(_3717, 3);
      _3927 = ((((_3905 + _3902) + _3911) + _3917) * 0.25f);
      _3928 = ((((_3906 + _3903) + _3912) + _3918) * 0.25f);
      _3929 = ((((_3907 + _3904) + _3913) + _3919) * 0.25f);
    } else {
      _3927 = _3715;
      _3928 = _3716;
      _3929 = _3717;
    }
    _3944 = _isPhotosensitiveMode_isAllolwBlood;
    _3949 = _exposure0.y;
    _3952 = (min(_3949, 20.0f) * 0.01f) * select(((_3944 & 2) != 0), 0.02f, 1.0f);
    _3959 = max(min(60000.0f, (_3952 * (pow(_3927, 1.25f)))), 1e-05f);
    _3960 = max(min(60000.0f, (_3952 * (pow(_3928, 1.25f)))), 1e-05f);
    _3961 = max(min(60000.0f, (_3952 * (pow(_3929, 1.25f)))), 1e-05f);
    _3967 = (max(max(_3959, _3960), _3961) + min(min(_3959, _3960), _3961)) * 0.5f;
    _3971 = min(_3967, 100.0f);
    _3972 = _3971 * (_3959 / _3967);
    _3973 = _3971 * (_3960 / _3967);
    _3974 = _3971 * (_3961 / _3967);
    _3975 = (float)((int)(_93));
    _3976 = (float)((int)(_95));
    _3980 = _bufferSizeAndInvSize.z;
    _3981 = _bufferSizeAndInvSize.w;
    _3983 = _glareSourceSpecularSize.x;
    _3984 = _glareSourceSpecularSize.y;
    _3985 = (float)((uint)((uint)(_3983)));
    _3986 = (float)((uint)((uint)(_3984)));
    _3987 = _3985 * _3980;
    _3989 = _3986 * _3981;
    _3993 = (int)(floor(_3987 * (_3975 + 1.0f)));
    _3994 = (int)(floor(_3989 * (_3976 + 1.0f)));
    if (_3887) {
      [branch]
      if (and((_3994 != ((int)(floor(_3989 * (_3976 + -1.0f))))), (_3993 != ((int)(floor(_3987 * (_3975 + -1.0f))))))) {
        _4014 = ((((float)((int)(_3993))) + 0.5f) / _3985) + _1224;
        _4015 = ((((float)((int)(_3994))) + 0.5f) / _3986) - _1225;
        _4017 = _glareSourceSpecularHistoryWeight;
        _4027 = select(or(or((_4014 < 0.0f), (_4014 > 1.0f)), or((_4015 < 0.0f), (_4015 > 1.0f))), 1.0f, saturate(max(_4017, max(_1917, saturate(1.0f - (saturate(_1766) * 2.0f))))));
        [branch]
        if (_4027 < 1.0f) {
          // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod]
          _4032 = __3__36__0__0__g_glareSourceSpecularPrev.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_4014, _4015), 0.0f);
          _4039 = min(0.0f, (-0.0f - _4032.x));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _4040 = min(0.0f, (-0.0f - _4032.y));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _4041 = min(0.0f, (-0.0f - _4032.z));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _4052 = (((_4039 + _3972) * _4027) - _4039);
          _4053 = (((_4040 + _3973) * _4027) - _4040);
          _4054 = (((_4041 + _3974) * _4027) - _4041);
        } else {
          _4052 = _3972;
          _4053 = _3973;
          _4054 = _3974;
        }
        __3__38__0__1__g_glareSourceSpecularUAV[int2(_3993, _3994)] = float3(_4052, _4053, _4054);
      }
    }
    if (_3643) {
      _4066 = and((_2958 == 0.0h), and(and((_3835 < 0.010002136h), (_3836 < 0.010002136h)), (_3837 < 0.010002136h)));
    } else {
      _4066 = false;
    }
    _4067 = (_3351 == 96);
    bool __defer_4065_4075 = false;
    if ((or(_3643, or(_4067, _3518))) || ((!(or(_3643, or(_4067, _3518)))) && (and((_115 <= 10.0f), ((uint)((int)(_3351) + (int)(-97)) < (uint)2))))) {
      __defer_4065_4075 = true;
    } else {
      _4107 = (_3841 + _3715);
      _4108 = (_3842 + _3716);
      _4109 = (_3843 + _3717);
    }
    if (__defer_4065_4075) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_93, _95)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3715)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3716)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3717)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _2638)))))));
      _4094 = _enableSpecularBlur;
      if (or(_4067, or(_3518, (_4094 != 0)))) {
        _4107 = (_3841 + _3715);
        _4108 = (_3842 + _3716);
        _4109 = (_3843 + _3717);
      } else {
        _4107 = _3841;
        _4108 = _3842;
        _4109 = _3843;
      }
    }
    _4110 = min(60000.0f, _4107);
    _4111 = min(60000.0f, _4108);
    _4112 = min(60000.0f, _4109);
    if (!_120) {
      [branch]
      if (_4066) {
        _4117 = __3__38__0__1__g_sceneColorUAV[int2(_93, _95)].x;
        _4118 = __3__38__0__1__g_sceneColorUAV[int2(_93, _95)].y;
        _4119 = __3__38__0__1__g_sceneColorUAV[int2(_93, _95)].z;
        _4124 = (_4117 + _4110);
        _4125 = (_4118 + _4111);
        _4126 = (_4119 + _4112);
      } else {
        _4124 = _4110;
        _4125 = _4111;
        _4126 = _4112;
      }
      _4128 = _renderParams.y;
      if (!(_4128 == 0.0f)) {
        _4132 = _exposure3.w;
        _4135 = dot(float3(_4124, _4125, _4126), float3(0.212671f, 0.71516f, 0.072169f));
        _4136 = min((max(0.01f, _4132) * 4096.0f), _4135);
        _4140 = max(1e-09f, _4135);
        _4145 = ((_4136 * _4124) / _4140);
        _4146 = ((_4136 * _4125) / _4140);
        _4147 = ((_4136 * _4126) / _4140);
      } else {
        _4145 = _4124;
        _4146 = _4125;
        _4147 = _4126;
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
        float _rndx_sceneAO = saturate(1.0f - _1979);
        float _rndx_ao = lerp(1.0f, _rndx_sceneAO, _rndx_directRatio * FOLIAGE_AO_STRENGTH);
        _4145 *= _rndx_ao;
        _4146 *= _rndx_ao;
        _4147 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_93, _95)] = float4(_4145, _4146, _4147, 1.0f);
    }
  }
}
