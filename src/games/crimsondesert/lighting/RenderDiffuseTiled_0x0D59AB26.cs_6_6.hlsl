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

RWTexture2D<float4> __3__38__0__1__g_diffuseHalfPrevUAV : register(u42, space38);

RWTexture2D<float4> __3__38__0__1__g_sceneColorUAV : register(u11, space38);

RWTexture2D<half4> __3__38__0__1__g_sceneSpecularUAV : register(u12, space38);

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
  int _62;
  int _63;
  int4 _71;
  int _72;
  int _73;
  int _74;
  int _75;
  int _81;
  int _85;
  uint _91;
  uint _93;
  float _96;
  float _97;
  float _99;
  float _100;
  float _101;
  float _102;
  float _104;
  uint2 _107;
  int _109;
  float _111;
  float _112;
  float _113;
  bool _118;
  float _119;
  float _120;
  bool _121;
  float _122;
  bool _123;
  float _124;
  bool _125;
  float _126;
  bool _127;
  half _268;
  half _269;
  half _270;
  half _271;
  half _272;
  int _456;
  int _505;
  int _506;
  float _507;
  float _508;
  bool _618;
  bool _619;
  float _848;
  float _849;
  bool _1051;
  half _1059;
  float _1112;
  float _1123;
  float _1124;
  float _1132;
  float _1133;
  half _1134;
  half _1135;
  half _1136;
  half _1137;
  half _1138;
  bool _1168;
  float _1177;
  float _1218;
  float _1219;
  float _1307;
  float _1385;
  float _1562;
  float _1563;
  float _1564;
  float _1565;
  int _1566;
  float _1729;
  int _1730;
  float _1787;
  float _1798;
  float _1829;
  float _1914;
  float _1915;
  float _1916;
  float _1917;
  float _1922;
  float _1947;
  float _1975;
  bool _1987;
  half _1994;
  float _2012;
  float _2113;
  float _2130;
  float _2134;
  float _2155;
  float _2261;
  bool _2262;
  float _2263;
  float _2278;
  float _2287;
  float _2304;
  float _2416;
  int _2417;
  int _2418;
  float _2419;
  float _2420;
  float _2421;
  float _2422;
  float _2563;
  float _2564;
  float _2565;
  float _2566;
  float _2636;
  float _2646;
  float _2647;
  float _2648;
  bool _2723;
  bool _2724;
  float _2762;
  float _2763;
  float _2764;
  float _2765;
  float _2831;
  float _2834;
  float _2835;
  float _2836;
  float _2837;
  float _2872;
  float _2873;
  float _2874;
  float _2889;
  float _2890;
  float _2891;
  float _2892;
  float _2921;
  float _2922;
  float _2923;
  float _2924;
  float _2925;
  half _2932;
  half _2933;
  half _2934;
  half _2935;
  half _2936;
  float _2937;
  half _2976;
  half _2977;
  half _2978;
  float _2993;
  float _2994;
  float _2995;
  float _3019;
  float _3053;
  float _3077;
  float _3142;
  float _3239;
  float _3240;
  float _3241;
  bool _3298;
  bool _3307;
  bool _3310;
  bool _3311;
  int _3325;
  float _3370;
  float _3371;
  float _3372;
  bool _3452;
  float _3460;
  float _3471;
  float _3506;
  float _3513;
  float _3514;
  float _3515;
  float _3564;
  float _3565;
  float _3566;
  float _3575;
  float _3590;
  float _3591;
  float _3592;
  float _3633;
  float _3656;
  float _3712;
  bool _3807;
  half _3808;
  half _3809;
  half _3810;
  float _3855;
  float _3856;
  float _3857;
  bool _3883;
  float _3924;
  float _3925;
  float _3926;
  float _3941;
  float _3942;
  float _3943;
  float _3962;
  float _3963;
  float _3964;
  uint4 _136;
  float4 _142;
  half _151;
  half _155;
  half _160;
  half _169;
  half _173;
  uint _176;
  bool _177;
  bool _178;
  float _188;
  float _189;
  float _190;
  float _192;
  half _196;
  half _197;
  half _198;
  int _199;
  bool _200;
  half _213;
  half _214;
  float _219;
  float _220;
  float _224;
  float _226;
  float _233;
  float _234;
  float _235;
  float _237;
  float _240;
  float _241;
  float _242;
  float _243;
  float _250;
  float _251;
  float _252;
  half _274;
  half _275;
  half _276;
  half _277;
  half _281;
  half _282;
  half _283;
  half _299;
  half _300;
  half _301;
  bool _302;
  bool _303;
  bool _304;
  int _308;
  float _311;
  uint _323;
  uint _331;
  uint _339;
  uint _347;
  uint _355;
  uint _363;
  uint _371;
  uint _379;
  uint _387;
  uint _395;
  uint _403;
  uint _411;
  uint _419;
  uint _427;
  uint _435;
  uint _443;
  float _467;
  int _485;
  int _486;
  float _491;
  float _492;
  int4 _511;
  int _516;
  int _520;
  int _524;
  int _528;
  float _533;
  float _538;
  float _539;
  float _540;
  float _541;
  float _554;
  float _555;
  float _560;
  float _561;
  float _562;
  float _563;
  float _564;
  float _565;
  float _566;
  float _567;
  int _568;
  int _569;
  int _570;
  int _571;
  bool _607;
  float _621;
  float _626;
  float _628;
  bool _653;
  bool _654;
  bool _655;
  int4 _684;
  float _703;
  float _704;
  float _705;
  float _707;
  float _711;
  float _712;
  float _713;
  float _729;
  float _730;
  float _731;
  float _733;
  float _752;
  float _753;
  float _754;
  float _756;
  float _775;
  float _776;
  float _777;
  float _779;
  float _784;
  float _797;
  float _798;
  float _799;
  float _800;
  float _805;
  float _808;
  float _811;
  float _814;
  float _817;
  int _837;
  float _850;
  float _851;
  float _852;
  float _853;
  float _854;
  float _855;
  float _856;
  float _857;
  bool _866;
  float _883;
  float _884;
  float _885;
  float _886;
  float _887;
  float _888;
  float _893;
  float _894;
  float _895;
  float _896;
  float _900;
  float _909;
  float _910;
  float _911;
  float _912;
  half4 _914;
  uint _924;
  half4 _925;
  uint _938;
  half4 _939;
  half4 _952;
  float4 _966;
  float4 _973;
  float4 _983;
  float4 _993;
  float _1009;
  float _1010;
  float _1011;
  half2 _1013;
  half2 _1020;
  half2 _1028;
  half2 _1036;
  float _1061;
  float _1063;
  float _1065;
  float _1066;
  float _1067;
  float _1068;
  float _1070;
  float _1071;
  float _1072;
  float _1073;
  float _1075;
  float _1076;
  float _1077;
  float _1078;
  float _1080;
  float _1081;
  float _1082;
  float _1083;
  float _1099;
  float _1100;
  float _1101;
  float _1102;
  float _1104;
  bool _1106;
  uint _1114;
  half _1125;
  bool _1127;
  float _1139;
  float _1140;
  float _1141;
  float _1142;
  float _1143;
  float _1144;
  float _1146;
  int _1147;
  bool _1148;
  float _1179;
  float _1180;
  float _1181;
  float _1183;
  float _1184;
  float _1185;
  float _1187;
  float _1188;
  float _1189;
  float _1191;
  float _1192;
  float _1193;
  float _1205;
  float2 _1212;
  float _1221;
  float _1224;
  float _1225;
  float _1233;
  float _1235;
  float _1236;
  float _1239;
  float _1240;
  int _1243;
  int _1244;
  float _1245;
  float _1246;
  float _1249;
  float _1250;
  float _1251;
  float _1252;
  int4 _1254;
  int _1277;
  float _1298;
  float _1299;
  float _1300;
  float _1302;
  float _1303;
  float _1304;
  float _1313;
  float _1314;
  float _1315;
  float _1316;
  float _1317;
  float _1318;
  float _1322;
  float _1339;
  float _1340;
  float _1343;
  bool _1358;
  float _1360;
  float _1362;
  int _1365;
  bool _1366;
  float _1369;
  float _1370;
  float _1371;
  float _1391;
  float _1396;
  float _1397;
  float _1398;
  float _1399;
  float _1400;
  float _1401;
  float _1402;
  float _1403;
  float _1405;
  float _1418;
  float _1419;
  float _1420;
  float _1421;
  int _1423;
  int _1424;
  int _1425;
  int _1426;
  bool _1448;
  int _1450;
  bool _1452;
  int _1454;
  bool _1456;
  int _1458;
  bool _1460;
  bool _1473;
  bool _1482;
  bool _1504;
  int4 _1568;
  float _1587;
  float _1588;
  float _1589;
  float _1591;
  float _1596;
  float _1611;
  float _1612;
  float _1613;
  float _1615;
  float _1620;
  float _1635;
  float _1636;
  float _1637;
  float _1639;
  float _1644;
  float _1659;
  float _1660;
  float _1661;
  float _1663;
  float _1668;
  float _1671;
  float _1688;
  float _1689;
  float _1690;
  float _1691;
  float _1696;
  float _1698;
  float _1700;
  float _1702;
  float _1704;
  float _1705;
  float _1706;
  float _1707;
  int _1710;
  int _1711;
  int _1719;
  int _1721;
  float _1732;
  float _1734;
  float _1737;
  float _1740;
  uint _1741;
  half4 _1743;
  uint _1748;
  half4 _1749;
  half4 _1754;
  half4 _1759;
  float _1764;
  float _1773;
  float _1778;
  float _1789;
  float _1791;
  float _1794;
  float _1799;
  float4 _1802;
  float _1807;
  float _1809;
  float _1811;
  float _1812;
  float _1813;
  float _1814;
  float _1824;
  float _1870;
  float _1871;
  float _1872;
  float _1888;
  float _1889;
  float _1890;
  float _1893;
  float _1909;
  float _1929;
  float _1930;
  float _1931;
  float _1938;
  float _1939;
  float _1940;
  float _1948;
  float _1954;
  float _1964;
  float _1965;
  float _1966;
  float _1967;
  float _1995;
  float _1996;
  float _2000;
  float _2015;
  float _2016;
  float _2018;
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
  float _2038;
  float _2042;
  float _2044;
  float _2052;
  float _2053;
  float _2054;
  float _2055;
  float _2056;
  float _2057;
  float _2058;
  float _2065;
  float _2069;
  float _2070;
  float _2071;
  float _2072;
  float _2073;
  float _2075;
  float _2078;
  float _2104;
  float _2115;
  float _2121;
  bool _2122;
  float _2136;
  float _2140;
  float _2144;
  float _2156;
  float _2157;
  float _2170;
  float _2171;
  float _2172;
  float _2173;
  float _2190;
  float _2191;
  float _2192;
  float _2193;
  float _2213;
  float _2229;
  float _2231;
  float _2247;
  float _2264;
  float _2265;
  float _2283;
  float _2297;
  float _2305;
  float _2312;
  float _2313;
  float _2316;
  float _2317;
  int _2320;
  int _2321;
  float _2322;
  float _2323;
  float _2324;
  float _2325;
  float _2326;
  float _2327;
  float _2328;
  float _2329;
  float _2330;
  float _2331;
  float _2334;
  float _2337;
  int4 _2353;
  int _2360;
  float _2389;
  float _2390;
  float _2391;
  float _2392;
  uint _2423;
  half4 _2425;
  uint _2438;
  half4 _2439;
  half4 _2456;
  half4 _2473;
  float _2502;
  float _2504;
  float _2506;
  float _2508;
  float _2509;
  float _2518;
  float _2521;
  float _2522;
  float _2524;
  float _2531;
  float _2569;
  float _2571;
  float _2574;
  float _2575;
  float _2576;
  float _2577;
  float _2590;
  float _2600;
  float _2601;
  float _2602;
  float _2612;
  float _2617;
  bool _2618;
  int _2620;
  float _2626;
  float _2638;
  bool _2639;
  float _2640;
  float2 _2653;
  float _2664;
  float _2695;
  float _2697;
  float _2698;
  float _2699;
  float4 _2704;
  int _2728;
  bool _2734;
  int _2737;
  int _2738;
  float _2744;
  float _2745;
  float4 _2756;
  float _2767;
  float _2769;
  float _2772;
  float _2775;
  float _2788;
  float _2789;
  float _2790;
  float _2795;
  int _2797;
  float _2800;
  float _2811;
  float _2829;
  float _2841;
  bool _2842;
  float _2845;
  float _2893;
  float _2894;
  float _2895;
  float _2900;
  float _2903;
  float _2910;
  float _2911;
  half4 _2939;
  float _2943;
  float _2944;
  float _2945;
  uint _2948;
  float _2964;
  float _2965;
  float _2966;
  float _2968;
  float _2980;
  bool _2981;
  float _2984;
  float _2987;
  float _2988;
  float _2990;
  float _2991;
  float _2998;
  float _3002;
  float _3004;
  float _3008;
  float _3010;
  float _3011;
  float _3014;
  float _3021;
  float _3026;
  float _3028;
  float _3036;
  float _3038;
  float _3042;
  float _3044;
  float _3045;
  float _3048;
  float _3055;
  float _3060;
  float _3062;
  float _3068;
  float _3069;
  float _3070;
  float _3071;
  float _3079;
  float _3081;
  float _3082;
  float _3083;
  float _3084;
  float _3086;
  float _3087;
  float _3093;
  float _3098;
  float _3100;
  float _3104;
  float _3112;
  float _3119;
  float2 _3146;
  int _3150;
  float _3163;
  float _3164;
  float _3168;
  float _3170;
  float _3186;
  float _3187;
  float _3188;
  float _3204;
  float _3206;
  float _3212;
  float _3220;
  float _3224;
  float _3227;
  float _3233;
  float _3252;
  float _3253;
  float _3261;
  float _3263;
  float _3270;
  float _3271;
  float _3272;
  float _3273;
  float _3290;
  bool _3301;
  float _3312;
  float _3313;
  float _3314;
  bool _3328;
  float _3332;
  float _3333;
  float _3334;
  float _3335;
  float _3337;
  float _3338;
  float _3346;
  float _3351;
  float _3352;
  float _3353;
  float _3355;
  float _3356;
  float _3357;
  float _3358;
  float _3361;
  float _3364;
  float _3365;
  float _3367;
  float _3368;
  float _3373;
  float _3374;
  float _3375;
  float _3376;
  float _3377;
  float _3378;
  float _3379;
  float _3381;
  float _3382;
  float _3383;
  float _3384;
  float _3385;
  float _3386;
  float _3388;
  float _3390;
  float _3393;
  float _3395;
  float _3396;
  float _3397;
  float _3398;
  float _3399;
  float _3400;
  float _3401;
  float _3404;
  float _3405;
  float _3406;
  float _3411;
  float _3412;
  float _3440;
  int _3441;
  bool _3461;
  float _3462;
  float _3463;
  float _3464;
  float _3477;
  float _3487;
  float _3488;
  float _3489;
  float _3490;
  bool _3491;
  bool _3494;
  float _3496;
  float _3507;
  float _3518;
  float _3519;
  float _3521;
  float _3524;
  float _3525;
  float _3533;
  float _3534;
  float _3546;
  float _3550;
  float _3582;
  float _3596;
  float _3597;
  float _3598;
  int _3600;
  uint _3601;
  bool _3616;
  float _3623;
  float _3635;
  float _3640;
  float _3644;
  float _3646;
  float _3647;
  float _3650;
  float _3658;
  float _3662;
  float _3664;
  float _3668;
  float _3684;
  float _3688;
  float _3689;
  float _3690;
  float _3692;
  float _3693;
  float _3703;
  float _3704;
  float _3705;
  float _3713;
  float _3719;
  float _3726;
  float _3727;
  float _3728;
  float _3729;
  float _3730;
  float _3731;
  float _3735;
  float _3736;
  float _3737;
  float _3739;
  float _3746;
  float _3747;
  float _3748;
  float _3765;
  float _3766;
  float _3767;
  float _3768;
  float _3779;
  half _3789;
  half _3790;
  half _3791;
  float _3793;
  float _3811;
  float _3812;
  float _3813;
  float _3814;
  float _3815;
  float _3816;
  float _3826;
  float _3827;
  float _3828;
  float _3830;
  float _3831;
  float _3832;
  float _3833;
  float _3834;
  float _3835;
  float _3839;
  float _3840;
  float _3841;
  float _3845;
  float _3846;
  float _3847;
  float _3862;
  bool _3884;
  int _3911;
  float _3927;
  float _3928;
  float _3929;
  float _3934;
  float _3935;
  float _3936;
  float _3945;
  float _3949;
  float _3952;
  float _3953;
  float _3957;
  int _49[4];
  _62 = (int)(SV_GroupID.x) & 15;
  _63 = (uint)((uint)(_62)) >> 2;
  _71 = asint(__3__35__0__0__TileConstantBuffer_raw_uint[((int)((uint)(SV_GroupID.x) >> 7))]);
  _72 = _71.x;
  _73 = _71.y;
  _74 = _71.z;
  _75 = _71.w;
  _49[0] = _72;
  _49[1] = _73;
  _49[2] = _74;
  _49[3] = _75;
  _81 = _49[(((uint)(SV_GroupID.x) >> 5) & 3)];
  _85 = select((((int)(SV_GroupID.x) & 16) == 0), _81, ((uint)((uint)(_81)) >> 16));
  _91 = (uint)((uint)((uint)((int)((int)(_62) - (int)((int)(_63) << 2)) << 3)) + (uint)(SV_GroupThreadID.x)) + (uint)((uint)(((int)((uint)((uint)(_85)) << 5)) & 8160));
  _93 = (uint)((uint)((uint)((int)(_63) << 3)) + (uint)(SV_GroupThreadID.y)) + (uint)((uint)(((uint)((uint)(_85)) >> 3) & 8160));
  _96 = ((float)((uint)((uint)(_91)))) + 0.5f;
  _97 = ((float)((uint)((uint)(_93)))) + 0.5f;
  _99 = _bufferSizeAndInvSize.z;
  _100 = _bufferSizeAndInvSize.w;
  _101 = _96 * _99;
  _102 = _97 * _100;
  _104 = __3__36__0__0__g_depth.Load(int3(_91, _93, 0));  // [sem: _3__36__0__0__g_depth_load]
  _107 = __3__36__0__0__g_stencil.Load(int3(_91, _93, 0));  // [sem: _3__36__0__0__g_stencil_load]
  _109 = _107.x & 127;  // [sem: _3__36__0__0__g_stencil_load_derived]
  _111 = _nearFarProj.x;
  _112 = max(1e-07f, _104.x);  // [sem: _3__36__0__0__g_depth_load_derived]
  _113 = _111 / _112;
  _118 = ((_104.x < 1e-07f) || (_104.x == 1.0f)) || (_109 == 10);
  _119 = (float)((bool)(_118));
  _120 = QuadReadLaneAt(_119, 0);
  _121 = !(_120 == 0.0f);
  _122 = QuadReadLaneAt(_119, 1);
  _123 = !(_122 == 0.0f);
  _124 = QuadReadLaneAt(_119, 2);
  _125 = !(_124 == 0.0f);
  _126 = QuadReadLaneAt(_119, 3);
  _127 = !(_126 == 0.0f);
  if (!(((_121 && _123) && _125) && _127)) {
    _136 = __3__36__0__0__g_baseColor.Load(int3(_91, _93, 0));  // [sem: _3__36__0__0__g_baseColor_load]
    _142 = __3__36__0__0__g_normal.Load(int3(_91, _93, 0));  // [sem: _3__36__0__0__g_normal_load]
    _151 = half(((float)((uint)((uint)(((uint)((uint)(_136.x)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _155 = half(((float)((uint)((uint)(_136.x & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _160 = half(((float)((uint)((uint)(((uint)((uint)(_136.y)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _169 = half(((float)((uint)((uint)(((uint)((uint)(_136.w)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _173 = half(((float)((uint)((uint)(_136.w & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _176 = (uint)((_142.w * 3.0f) + 0.5f);  // [sem: _3__36__0__0__g_normal_load_derived]
    _177 = (_176 == 1);
    _178 = (_176 == 3);
    _188 = (saturate(_142.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _189 = (saturate(_142.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _190 = (saturate(_142.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _192 = rsqrt(dot(float3(_188, _189, _190), float3(_188, _189, _190)));  // [sem: invLength]
    _196 = half(_192 * _188);
    _197 = half(_192 * _189);
    _198 = half(_190 * _192);
    _199 = _107.x & 126;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _200 = (_199 == 24);
    if (!_200) {
      _213 = ((half)(_169 * 2.0h)) + -1.0h;
      _214 = ((half)(_173 * 2.0h)) + -1.0h;
      _219 = float(_213 + _214) * 0.5f;
      _220 = float(_213 - _214) * 0.5f;
      _224 = (1.0f - abs(_219)) - abs(_220);
      _226 = rsqrt(dot(float3(_219, _220, _224), float3(_219, _220, _224)));  // [sem: invLength]
      _233 = float(_196);
      _234 = float(_197);
      _235 = float(_198);
      _237 = select((_198 >= 0.0h), 1.0f, -1.0f);
      _240 = -0.0f - (1.0f / (_237 + _235));
      _241 = _234 * _240;
      _242 = _241 * _233;
      _243 = _237 * _233;
      _250 = float(half(_226 * _219));
      _251 = float(half(_226 * _220));
      _252 = float(half(_226 * _224));
      _268 = (half)(half(((float)((uint)((uint)(_136.z & 255)))) * 0.003921569f));
      _269 = (half)(half(((float)((uint)((uint)(((uint)((uint)(_136.z)) >> 8) & 255)))) * 0.003921569f));
      _270 = (half)(half(mad(_252, _233, mad(_251, _242, (_250 * (((_243 * _233) * _240) + 1.0f))))));
      _271 = (half)(half(mad(_252, _234, mad(_251, ((_241 * _234) + _237), ((_250 * _237) * _242)))));
      _272 = (half)(half(mad(_252, _235, mad(_251, (-0.0f - _234), (-0.0f - (_243 * _250))))));
    } else {
      _268 = _173;
      _269 = _169;
      _270 = _196;
      _271 = _197;
      _272 = _198;
    }
    _274 = rsqrt((half)(dot(half3(_270, _271, _272), half3(_270, _271, _272))));  // [sem: invLength]
    _275 = _274 * _270;
    _276 = _274 * _271;
    _277 = _274 * _272;
    _281 = saturate((half)(_151 * _151));  // [sem: expr_sat]
    _282 = saturate((half)(_155 * _155));  // [sem: expr_sat]
    _283 = saturate((half)(_160 * _160));  // [sem: expr_sat]
    // [sem: expr_sat]
    _299 = saturate((half)(((half)(((half)(_282 * 0.3395996h)) + ((half)(_281 * 0.61328125h)))) + ((half)(_283 * 0.04736328h))));
    // [sem: expr_sat]
    _300 = saturate((half)(((half)(((half)(_282 * 0.9165039h)) + ((half)(_281 * 0.07019043h)))) + ((half)(_283 * 0.013450623h))));
    // [sem: expr_sat]
    _301 = saturate((half)(((half)(((half)(_282 * 0.109558105h)) + ((half)(_281 * 0.020614624h)))) + ((half)(_283 * 0.8696289h))));
    _302 = (_109 == 24);
    _303 = (_109 == 29);
    _304 = _302 || _303;
    if (_303) {
      _308 = _frameNumber.x;
      _311 = _bufferSizeAndInvSize.x;
      _323 = (uint)((uint)((_311 * ((float)((int)(_93)))) + ((float)((int)(_91))))) + (uint)((uint)((((int)((uint)((uint)((uint)(_308)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_308)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_308)) >> 5) + (int)(-939442524))));
      _331 = (uint)((uint)((((int)((uint)((uint)((uint)(_323)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_323)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_323)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_308));
      _339 = (uint)((uint)((((int)((uint)((uint)((uint)(_331)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_331)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_331)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_323));
      _347 = (uint)((uint)((((int)((uint)((uint)((uint)(_339)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_339)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_339)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_331));
      _355 = (uint)((uint)((((int)((uint)((uint)((uint)(_347)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_347)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_347)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_339));
      _363 = (uint)((uint)((((int)((uint)((uint)((uint)(_355)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_355)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_355)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_347));
      _371 = (uint)((uint)((((int)((uint)((uint)((uint)(_363)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_363)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_363)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_355));
      _379 = (uint)((uint)((((int)((uint)((uint)((uint)(_371)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_371)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_371)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_363));
      _387 = (uint)((uint)((((int)((uint)((uint)((uint)(_379)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_379)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_379)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_371));
      _395 = (uint)((uint)((((int)((uint)((uint)((uint)(_387)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_387)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_387)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_379));
      _403 = (uint)((uint)((((int)((uint)((uint)((uint)(_395)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_395)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_395)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_387));
      _411 = (uint)((uint)((((int)((uint)((uint)((uint)(_403)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_403)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_403)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_395));
      _419 = (uint)((uint)((((int)((uint)((uint)((uint)(_411)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_411)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_411)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_403));
      _427 = (uint)((uint)((((int)((uint)((uint)((uint)(_419)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_419)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_419)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_411));
      _435 = (uint)((uint)((((int)((uint)((uint)((uint)(_427)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_427)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_427)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_419));
      _443 = (uint)((uint)((((int)((uint)((uint)((uint)(_435)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_435)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_435)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_427));
      if ((_435 & 16777215) == 0) {
        _456 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_443)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_443)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_443)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_435))));
      } else {
        _456 = _435;
      }
      _467 = _bufferSizeAndInvSize.y;
      _485 = (int)(min(max(((((saturate(1.0f - (_113 * 0.015625f)) * 4.0f) * ((((float)((uint)((uint)(((int)((uint)((uint)(_456)) * (uint)(48271))) & 16777215)))) * 1.1920929e-07f) + -1.0f)) + ((float)((int)((int)((uint)((uint)(max((int)(1), (int)(_91)))) + (uint)(-1)))))) * 0.5f), 0.0f), ((_311 * 0.5f) + -2.0f)));
      _486 = (int)(min(max((((float)((int)((int)((uint)((uint)(max((int)(1), (int)(_93)))) + (uint)(-1))))) * 0.5f), 0.0f), ((_467 * 0.5f) + -2.0f)));
      _491 = _bufferSizeAndInvSize.z;
      _492 = _bufferSizeAndInvSize.w;
      _505 = _485;
      _506 = _486;
      _507 = ((_491 * 2.0f) * (((float)((int)(_485))) + 0.5f));
      _508 = ((_492 * 2.0f) * (((float)((int)(_486))) + 0.5f));
    } else {
      _505 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_91)))) + (uint)(-1))) >> 1);
      _506 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_93)))) + (uint)(-1))) >> 1);
      _507 = _101;
      _508 = _102;
    }
    _511 = __3__36__0__0__g_normalDepthHalf.GatherGreen(__3__40__0__0__g_samplerPoint, float2(_507, _508));  // [sem: _3__36__0__0__g_normalDepthHalf_gather]
    _516 = (uint)((uint)(_511.w)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _520 = (uint)((uint)(_511.z)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _524 = (uint)((uint)(_511.x)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _528 = (uint)((uint)(_511.y)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _533 = _nearFarProj.x;
    _538 = _533 / max(1e-07f, (((float)((uint)((uint)(_511.w & 16777215)))) * 5.960465e-08f));
    _539 = _533 / max(1e-07f, (((float)((uint)((uint)(_511.z & 16777215)))) * 5.960465e-08f));
    _540 = _533 / max(1e-07f, (((float)((uint)((uint)(_511.x & 16777215)))) * 5.960465e-08f));
    _541 = _533 / max(1e-07f, (((float)((uint)((uint)(_511.y & 16777215)))) * 5.960465e-08f));
    _554 = _temporalReprojectionParams.y;
    _555 = (max(0.0f, (_113 + -1.0f)) * 0.05f) * _554;
    _560 = max(0.0f, (abs(_113 - _538) - _555));
    _561 = max(0.0f, (abs(_113 - _539) - _555));
    _562 = max(0.0f, (abs(_113 - _540) - _555));
    _563 = max(0.0f, (abs(_113 - _541) - _555));
    _564 = _560 * _560;
    _565 = _561 * _561;
    _566 = _562 * _562;
    _567 = _563 * _563;
    _568 = _516 & 127;
    _569 = _520 & 127;
    _570 = _524 & 127;
    _571 = _528 & 127;
    _607 = ((uint)_109 > (uint)11);
    if (_607) {
      if (!((_109 == 40) || (((uint)_109 < (uint)21) || (_109 == 107)))) {
        _618 = false;
        _619 = _303;
      } else {
        _618 = true;
        _619 = true;
      }
    } else {
      if (!(_199 == 6)) {
        _618 = false;
        _619 = _303;
      } else {
        _618 = true;
        _619 = true;
      }
    }
    _621 = _113 * _113;
    _626 = (_621 * 0.2f) + 1.0f;
    _628 = select(_619, -7.213475f, -72.13475f) * (1.0f / ((select(_619, 0.05f, 0.01f) * _621) + 1.0f));
    _653 = (_199 == 66);
    _654 = (_109 == 53);
    _655 = _653 || _654;
    _684 = __3__36__0__0__g_normalDepthHalf.GatherRed(__3__40__0__0__g_samplerPoint, float2(_507, _508));  // [sem: _3__36__0__0__g_normalDepthHalf_gather]
    _703 = min(1.0f, ((((float)((uint)((uint)(_684.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _704 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_684.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _705 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_684.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _707 = rsqrt(dot(float3(_703, _704, _705), float3(_703, _704, _705)));  // [sem: invLength]
    _711 = float(_275);
    _712 = float(_276);
    _713 = float(_277);
    _729 = min(1.0f, ((((float)((uint)((uint)(_684.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _730 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_684.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _731 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_684.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _733 = rsqrt(dot(float3(_729, _730, _731), float3(_729, _730, _731)));  // [sem: invLength]
    _752 = min(1.0f, ((((float)((uint)((uint)(_684.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _753 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_684.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _754 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_684.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _756 = rsqrt(dot(float3(_752, _753, _754), float3(_752, _753, _754)));  // [sem: invLength]
    _775 = min(1.0f, ((((float)((uint)((uint)(_684.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _776 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_684.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _777 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_684.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _779 = rsqrt(dot(float3(_775, _776, _777), float3(_775, _776, _777)));  // [sem: invLength]
    _784 = select(_303, 8192.0f, 256.0f);
    _797 = exp2(log2(saturate(dot(float3(_711, _712, _713), float3((_707 * _703), (_707 * _704), (_707 * _705))))) * _784);
    _798 = exp2(log2(saturate(dot(float3(_711, _712, _713), float3((_733 * _729), (_733 * _730), (_733 * _731))))) * _784);
    _799 = exp2(log2(saturate(dot(float3(_711, _712, _713), float3((_756 * _752), (_756 * _753), (_756 * _754))))) * _784);
    _800 = exp2(log2(saturate(dot(float3(_711, _712, _713), float3((_779 * _775), (_779 * _776), (_779 * _777))))) * _784);
    _805 = 1.0f / max(1e-06f, (((_798 + _797) + _799) + _800));
    _808 = ((select(((_538 > 1e+06f) || (_564 > _626)), 0.0f, exp2(_628 * _564)) * ((float)((bool)(!(_655 ^ (((_516 & 126) == 66) || (_568 == 53))))))) * _797) * _805;
    _811 = ((select(((_539 > 1e+06f) || (_565 > _626)), 0.0f, exp2(_628 * _565)) * ((float)((bool)(!(_655 ^ (((_520 & 126) == 66) || (_569 == 53))))))) * _798) * _805;
    _814 = ((select(((_540 > 1e+06f) || (_566 > _626)), 0.0f, exp2(_628 * _566)) * ((float)((bool)(!(_655 ^ (((_524 & 126) == 66) || (_570 == 53))))))) * _799) * _805;
    _817 = ((select(((_541 > 1e+06f) || (_567 > _626)), 0.0f, exp2(_628 * _567)) * ((float)((bool)(!(_655 ^ (((_528 & 126) == 66) || (_571 == 53))))))) * _800) * _805;
    if (_303) {
      _848 = abs(((((float)((int)(_91))) * 0.5f) + -0.25f) - ((float)((int)(_505))));
      _849 = abs(((((float)((int)(_93))) * 0.5f) + -0.25f) - ((float)((int)(_506))));
    } else {
      _837 = _frameNumber.x;
      _848 = (((float)((uint)((uint)((uint)((uint)(_91)) - (uint)((uint)((uint)(_505)) << 1)) - (uint)((uint)(_837 & 1))))) * 0.5f);
      _849 = (((float)((uint)((uint)((uint)((uint)(_93)) - (uint)((uint)((uint)(_506)) << 1)) - (uint)((uint)(((uint)((uint)(_837)) >> 1) & 1))))) * 0.5f);
    }
    _850 = saturate(_848);  // [sem: _848_sat]
    _851 = saturate(_849);  // [sem: _849_sat]
    _852 = 1.0f - _850;
    _853 = 1.0f - _851;
    _854 = _853 * _852;
    _855 = _853 * _850;
    _856 = _852 * _851;
    _857 = _851 * _850;
    _866 = (_109 != 29) && ((_817 == 0.0f) && ((_814 == 0.0f) && ((_808 == 0.0f) && (_811 == 0.0f))));
    _883 = saturate(_854 * select(_866, ((float)((bool)(_538 < 1e+06f))), _808));  // [sem: expr_sat]
    _884 = saturate(_855 * select(_866, ((float)((bool)(_539 < 1e+06f))), _811));  // [sem: expr_sat]
    _885 = saturate(_856 * select(_866, ((float)((bool)(_540 < 1e+06f))), _814));  // [sem: expr_sat]
    _886 = saturate(_857 * select(_866, ((float)((bool)(_541 < 1e+06f))), _817));  // [sem: expr_sat]
    _887 = dot(float4(_883, _884, _885, _886), float4(1.0f, 1.0f, 1.0f, 1.0f));
    _888 = max(0.0f, _887);
    _893 = saturate(_883 / _888);  // [sem: expr_sat]
    _894 = saturate(_884 / _888);  // [sem: expr_sat]
    _895 = saturate(_885 / _888);  // [sem: expr_sat]
    _896 = saturate(_886 / _888);  // [sem: expr_sat]
    _900 = (float)((bool)(((((_571 == 40) || ((_571 == 6) || ((_571 == 107) || ((uint)((int)(_571) + (int)(-12)) < (uint)9)))) || (((_570 == 40) || ((_570 == 6) || ((_570 == 107) || ((uint)((int)(_570) + (int)(-12)) < (uint)9)))) || (((_568 == 40) || ((_568 == 6) || ((_568 == 107) || ((uint)((int)(_568) + (int)(-12)) < (uint)9)))) || ((_569 == 40) || ((_569 == 6) || ((_569 == 107) || ((uint)((int)(_569) + (int)(-12)) < (uint)9))))))) || _618) && (_887 < 0.0001f)));
    _909 = ((_854 - _893) * _900) + _893;
    _910 = ((_855 - _894) * _900) + _894;
    _911 = ((_856 - _895) * _900) + _895;
    _912 = ((_857 - _896) * _900) + _896;
    _914 = __3__36__0__0__g_diffuseResult.Load(int3(_505, _506, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _924 = (uint)((uint)(_505)) + (uint)(1);
    _925 = __3__36__0__0__g_diffuseResult.Load(int3(_924, _506, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _938 = (uint)((uint)(_506)) + (uint)(1);
    _939 = __3__36__0__0__g_diffuseResult.Load(int3(_505, _938, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _952 = __3__36__0__0__g_diffuseResult.Load(int3(_924, _938, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _966 = __3__36__0__0__g_specularResult.Load(int3(_505, _506, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _973 = __3__36__0__0__g_specularResult.Load(int3(_924, _506, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _983 = __3__36__0__0__g_specularResult.Load(int3(_505, _938, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _993 = __3__36__0__0__g_specularResult.Load(int3(_924, _938, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _1009 = -0.0f - min(0.0f, (-0.0f - ((((float(_914.x) * _909) + (float(_925.x) * _910)) + (float(_939.x) * _911)) + (float(_952.x) * _912))));
    _1010 = -0.0f - min(0.0f, (-0.0f - ((((float(_914.y) * _909) + (float(_925.y) * _910)) + (float(_939.y) * _911)) + (float(_952.y) * _912))));
    _1011 = -0.0f - min(0.0f, (-0.0f - ((((float(_914.z) * _909) + (float(_925.z) * _910)) + (float(_939.z) * _911)) + (float(_952.z) * _912))));
    _1013 = __3__36__0__0__g_sceneAO.Load(int3(_505, _506, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1020 = __3__36__0__0__g_sceneAO.Load(int3(_924, _506, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1028 = __3__36__0__0__g_sceneAO.Load(int3(_505, _938, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1036 = __3__36__0__0__g_sceneAO.Load(int3(_924, _938, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    bool __defer_847_1050 = false;
    if (_607) {
      if ((uint)_109 < (uint)20) {
        _1059 = 0.0h;
      } else {
        _1051 = ((uint)_109 < (uint)19);
        if ((_109 == 65) || (((_109 == 107) || (_109 == 96)) || _1051)) {
          _1059 = 0.0h;
        } else {
          _1059 = (half)(select(_304, 0.0f, (half)(half(((float)((uint)((uint)(_136.y & 255)))) * 0.003921569f))));
        }
      }
    } else {
      if ((uint)_109 > (uint)10) {
        _1059 = 0.0h;
      } else {
        _1051 = false;
        if ((_109 == 65) || (((_109 == 107) || (_109 == 96)) || _1051)) {
          _1059 = 0.0h;
        } else {
          _1059 = (half)(select(_304, 0.0f, (half)(half(((float)((uint)((uint)(_136.y & 255)))) * 0.003921569f))));
        }
      }
    }
    if (__defer_847_1050) {
      if ((_109 == 65) || (((_109 == 107) || (_109 == 96)) || _1051)) {
        _1059 = 0.0h;
      } else {
        _1059 = (half)(select(_304, 0.0f, (half)(half(((float)((uint)((uint)(_136.y & 255)))) * 0.003921569f))));
      }
    }
    _1061 = (_101 * 2.0f) + -1.0f;
    _1063 = 1.0f - (_102 * 2.0f);
    _1065 = _invViewProjRelative[0].x;
    _1066 = _invViewProjRelative[1].x;
    _1067 = _invViewProjRelative[2].x;
    _1068 = _invViewProjRelative[3].x;
    _1070 = _invViewProjRelative[0].y;
    _1071 = _invViewProjRelative[1].y;
    _1072 = _invViewProjRelative[2].y;
    _1073 = _invViewProjRelative[3].y;
    _1075 = _invViewProjRelative[0].z;
    _1076 = _invViewProjRelative[1].z;
    _1077 = _invViewProjRelative[2].z;
    _1078 = _invViewProjRelative[3].z;
    _1080 = _invViewProjRelative[0].w;
    _1081 = _invViewProjRelative[1].w;
    _1082 = _invViewProjRelative[2].w;
    _1083 = _invViewProjRelative[3].w;
    _1099 = mad(_1078, _112, mad(_1073, _1063, (_1068 * _1061))) + _1083;
    _1100 = (mad(_1075, _112, mad(_1070, _1063, (_1065 * _1061))) + _1080) / _1099;
    _1101 = (mad(_1076, _112, mad(_1071, _1063, (_1066 * _1061))) + _1081) / _1099;
    _1102 = (mad(_1077, _112, mad(_1072, _1063, (_1067 * _1061))) + _1082) / _1099;
    _1104 = rsqrt(dot(float3(_1100, _1101, _1102), float3(_1100, _1101, _1102)));  // [sem: invLength]
    _1106 = ((uint)(_107.x & 24) > (uint)23);  // [sem: _3__36__0__0__g_stencil_load_derived]
    if (_1106) {
      if (_303) {
        _1112 = float(saturate(_269));
      } else {
        _1112 = 0.0f;
      }
      _1114 = (uint)((half)(_268 * 255.0h));
      if (_177) {
        _1123 = select(((_1114 & 128) != 0), 1.0f, 0.0f);
        _1124 = (((float)((uint)((uint)(_1114 & 127)))) * 0.007874016f);
      } else {
        _1123 = 0.0f;
        _1124 = 0.0f;
      }
      _1125 = half(_1124);
      _1127 = (_1125 > 0.99902344h);
      _1132 = _1123;
      _1133 = _1112;
      _1134 = _1125;
      _1135 = (half)(select(_304, 0.010002136f, _269));
      _1136 = (half)(select(_1127, 1.0f, _299));
      _1137 = (half)(select(_1127, 1.0f, _300));
      _1138 = (half)(select(_1127, 1.0f, _301));
    } else {
      _1132 = 0.0f;
      _1133 = 0.0f;
      _1134 = _1059;
      _1135 = _269;
      _1136 = _299;
      _1137 = _300;
      _1138 = _301;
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
    if (FOLIAGE_COLOR_CORRECT > 0.0f && ((uint)(_109 - 12) < 7u)) {
      float3 _rndx_fcBaseColor = float3(float(_1136), float(_1137), float(_1138));
      half4 _rndx_fcShadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_91, _93, 0));
      float _rndx_fcShadowVis = saturate(dot(float3(_rndx_fcShadow.xyz), float3(0.2126f, 0.7152f, 0.0722f)));
      float3 _rndx_fcCorrected = FoliageColorCorrect(_rndx_fcBaseColor, _sunDirection.xyz, _rndx_fcShadowVis, float3(1.0f, 1.0f, 1.0f));
      float3 _rndx_fscColor = FoliageSelectiveColor(_rndx_fcCorrected);
      _1136 = half(_rndx_fscColor.x);
      _1137 = half(_rndx_fscColor.y);
      _1138 = half(_rndx_fscColor.z);
    }
    // RenoDX: <<< [Patch: FoliageColorCorrect]
    _1139 = _1104 * _1100;
    _1140 = -0.0f - _1139;
    _1141 = _1104 * _1101;
    _1142 = -0.0f - _1141;
    _1143 = _1104 * _1102;
    _1144 = -0.0f - _1143;
    _1146 = saturate(dot(float3(_1140, _1142, _1144), float3(_711, _712, _713)));  // [sem: expr_sat]
    _1147 = _107.x & 128;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _1148 = (_1147 == 0);
    if (_1148) {
      bool __defer_1149_1165 = false;
      if ((uint)_109 > (uint)51) {
        if (!(((_107.x & 125) == 105) || ((uint)_109 < (uint)68))) {
          __defer_1149_1165 = true;
        } else {
          _1168 = true;
        }
      } else {
        if ((uint)_109 > (uint)10) {
          if ((uint)_109 < (uint)20) {
            if (_199 == 14) {
              __defer_1149_1165 = true;
            } else {
              _1168 = true;
            }
          } else {
            if (!((_107.x & 125) == 105)) {
              __defer_1149_1165 = true;
            } else {
              _1168 = true;
            }
          }
        } else {
          __defer_1149_1165 = true;
        }
      }
      if (__defer_1149_1165) {
        _1168 = (_109 == 98);
      }
    } else {
      _1168 = true;
    }
    [branch]
    if (_1106) {
      _1177 = (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(_91, _93, 0)))).x) & 16777215)))) * 5.960465e-08f);
    } else {
      _1177 = _104.x;
    }
    _1179 = _projToPrevProj[0].x;
    _1180 = _projToPrevProj[1].x;
    _1181 = _projToPrevProj[3].x;
    _1183 = _projToPrevProj[0].y;
    _1184 = _projToPrevProj[1].y;
    _1185 = _projToPrevProj[3].y;
    _1187 = _projToPrevProj[0].z;
    _1188 = _projToPrevProj[1].z;
    _1189 = _projToPrevProj[3].z;
    _1191 = _projToPrevProj[0].w;
    _1192 = _projToPrevProj[1].w;
    _1193 = _projToPrevProj[3].w;
    _1205 = mad(_1189, _1177, mad(_1185, _1063, (_1181 * _1061))) + _1193;
    if (_1168) {
      _1212 = __3__36__0__0__g_velocity.Load(int3(_91, _93, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1218 = (_1212.x * 2.0f);
      _1219 = (_1212.y * 2.0f);
    } else {
      _1218 = (((mad(_1187, _1177, mad(_1183, _1063, (_1179 * _1061))) + _1191) / _1205) - _1061);
      _1219 = (((mad(_1188, _1177, mad(_1184, _1063, (_1180 * _1061))) + _1192) / _1205) - _1063);
    }
    _1221 = _533 / max(1e-07f, _1177);
    _1224 = (_1218 * 0.5f) + _101;
    _1225 = _102 - (_1219 * 0.5f);
    _1233 = select((((_1224 < 0.0f) || (_1224 > 1.0f)) || ((_1225 < 0.0f) || (_1225 > 1.0f))), 1.0f, 0.0f);
    _1235 = _bufferSizeAndInvSize.x;
    _1236 = _bufferSizeAndInvSize.y;
    _1239 = (_1235 * _1224) + -0.5f;
    _1240 = (_1236 * _1225) + -0.5f;
    _1243 = (int)(floor(_1239));
    _1244 = (int)(floor(_1240));
    _1245 = (float)((int)(_1243));
    _1246 = (float)((int)(_1244));
    _1249 = _bufferSizeAndInvSize.z;
    _1250 = _bufferSizeAndInvSize.w;
    _1251 = (_1245 + 0.5f) * _1249;
    _1252 = (_1246 + 0.5f) * _1250;
    _1254 = __3__36__0__0__g_depthOpaquePrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1251, _1252));  // [sem: _3__36__0__0__g_depthOpaquePrev_gather]
    _1277 = mad(((uint)((uint)(_1254.w)) >> 24), 16777216, mad(((uint)((uint)(_1254.z)) >> 24), 65536, mad(((uint)((uint)(_1254.y)) >> 24), 256, ((uint)((uint)(_1254.x)) >> 24))));
    if (_1148) {
      bool __defer_1278_1296 = false;
      if ((uint)_109 > (uint)51) {
        if (!((_109 == 98) || (((_107.x & 125) == 105) || ((uint)_109 < (uint)68)))) {
          __defer_1278_1296 = true;
        } else {
          _1307 = 0.0f;
        }
      } else {
        if ((uint)_109 > (uint)10) {
          if ((uint)_109 < (uint)20) {
            if (_199 == 14) {
              __defer_1278_1296 = true;
            } else {
              _1307 = 0.0f;
            }
          } else {
            if (!((_107.x & 125) == 105)) {
              __defer_1278_1296 = true;
            } else {
              _1307 = 0.0f;
            }
          }
        } else {
          __defer_1278_1296 = true;
        }
      }
      if (__defer_1278_1296) {
        _1298 = _diffViewPosAccurate.x;
        _1299 = _diffViewPosAccurate.y;
        _1300 = _diffViewPosAccurate.z;
        _1302 = _viewDir.x;
        _1303 = _viewDir.y;
        _1304 = _viewDir.z;
        _1307 = dot(float3(_1302, _1303, _1304), float3(_1298, _1299, _1300));
      }
    } else {
      _1307 = 0.0f;
    }
    _1313 = _screenPercentage.x;
    _1314 = _screenPercentage.y;
    _1315 = _1313 * 2.0f;
    _1316 = _1315 * abs(_101 + -0.5f);
    _1317 = _1314 * 2.0f;
    _1318 = _1317 * abs(_102 + -0.5f);
    _1322 = sqrt(dot(float2(_1316, _1318), float2(_1316, _1318)) + 1.0f) * _1221;
    _1339 = _1315 * abs(_1224 + -0.5f);
    _1340 = _1317 * abs(_1225 + -0.5f);
    _1343 = sqrt(dot(float2(_1339, _1340), float2(_1339, _1340)) + 1.0f);
    _1358 = ((uint)((int)(_109) + (int)(-97)) < (uint)2) || _618;
    _1360 = _1221 * _1221;
    _1362 = (_1360 * select(_1358, 0.5f, 0.2f)) + 1.0f;
    _1365 = (int)(_109) + (int)(-52);
    _1366 = ((uint)_1365 < (uint)16);
    if (_1366) {
      _1369 = _diffViewPosAccurate.x;
      _1370 = _diffViewPosAccurate.y;
      _1371 = _diffViewPosAccurate.z;
      _1385 = (1000.0f - (saturate((float)((bool)((sqrt(((_1369 * _1369) + (_1370 * _1370)) + (_1371 * _1371)) * 50.0f) > 1.0f))) * 875.0f));
    } else {
      _1385 = 50.0f;
    }
    _1391 = select(_1366, 0.0f, ((_554 * 0.1f) * max(0.0f, (_1221 + -1.0f))));
    _1396 = max(0.0f, (abs(_1322 - (_1343 * ((_533 / max(1e-07f, (((float)((uint)((uint)(_1254.x & 16777215)))) * 5.960465e-08f))) - _1307))) - _1391));
    _1397 = max(0.0f, (abs(_1322 - (_1343 * ((_533 / max(1e-07f, (((float)((uint)((uint)(_1254.y & 16777215)))) * 5.960465e-08f))) - _1307))) - _1391));
    _1398 = max(0.0f, (abs(_1322 - (_1343 * ((_533 / max(1e-07f, (((float)((uint)((uint)(_1254.z & 16777215)))) * 5.960465e-08f))) - _1307))) - _1391));
    _1399 = max(0.0f, (abs(_1322 - (_1343 * ((_533 / max(1e-07f, (((float)((uint)((uint)(_1254.w & 16777215)))) * 5.960465e-08f))) - _1307))) - _1391));
    _1400 = _1396 * _1396;
    _1401 = _1397 * _1397;
    _1402 = _1398 * _1398;
    _1403 = _1399 * _1399;
    _1405 = (-1.442695f / ((_1360 * 0.1f) + 1.0f)) * select(_1358, 0.2f, _1385);
    _1418 = select((_1400 > _1362), 0.0f, exp2(_1405 * _1400));
    _1419 = select((_1401 > _1362), 0.0f, exp2(_1401 * _1405));
    _1420 = select((_1402 > _1362), 0.0f, exp2(_1402 * _1405));
    _1421 = select((_1403 > _1362), 0.0f, exp2(_1403 * _1405));
    if (!_1106) {
      _1423 = _1277 & 127;
      _1424 = _1277 & 32512;
      _1425 = _1277 & 8323072;
      _1426 = _1277 & 2130706432;
      _1448 = ((uint)((int)(_1423) + (int)(-52)) < (uint)16);
      _1450 = ((uint)((uint)(_1277)) >> 8) & 127;
      _1452 = ((uint)((int)(_1450) + (int)(-52)) < (uint)16);
      _1454 = ((uint)((uint)(_1277)) >> 16) & 127;
      _1456 = ((uint)((int)(_1454) + (int)(-52)) < (uint)16);
      _1458 = ((uint)((uint)(_1277)) >> 24) & 127;
      _1460 = ((uint)((int)(_1458) + (int)(-52)) < (uint)16);
      _1473 = (_1147 != 0) || _1366;
      _1482 = (_109 == 6);
      _1504 = ((uint)((int)(_109) + (int)(-105)) < (uint)3);
      _1562 = (_1418 * ((float)((bool)((_655 || ((_1423 != 53) && ((_1277 & 126) != 66))) && (!((_1473 ^ (((_1277 & 128) != 0) || _1448)) || ((_1482 ^ (_1423 == 6)) || ((_1366 ^ _1448) || (_1504 ^ ((_1423 == 107) || ((uint)((int)(_1423) + (int)(-105)) < (uint)2)))))))))));
      _1563 = (_1419 * ((float)((bool)((_655 || ((_1424 != 13568) && ((_1277 & 32256) != 16896))) && (!((_1473 ^ (((_1277 & 32768) != 0) || _1452)) || ((_1482 ^ (_1424 == 1536)) || ((_1366 ^ _1452) || (_1504 ^ (((_1277 & 32000) == 26880) || (_1424 == 27136)))))))))));
      _1564 = (_1420 * ((float)((bool)((_655 || ((_1425 != 3473408) && ((_1277 & 8257536) != 4325376))) && (!((_1473 ^ (((_1277 & 8388608) != 0) || _1456)) || ((_1482 ^ (_1425 == 393216)) || ((_1366 ^ _1456) || (_1504 ^ (((_1277 & 8192000) == 6881280) || (_1425 == 6946816)))))))))));
      _1565 = (_1421 * ((float)((bool)((_655 || ((_1426 != 889192448) && ((_1277 & 2113929216) != 1107296256))) && (!((_1473 ^ (((int)_1277 < (int)0) || _1460)) || ((_1482 ^ (_1426 == 100663296)) || ((_1366 ^ _1460) || (_1504 ^ (((_1277 & 2097152000) == 1761607680) || (_1426 == 1778384896)))))))))));
      _1566 = ((int)(uint)((int)(((_1426 == 671088640) || ((uint)((int)(_1458) + (int)(-12)) < (uint)9)) || (((_1425 == 2621440) || ((uint)((int)(_1454) + (int)(-12)) < (uint)9)) || (((_1423 == 40) || ((uint)((int)(_1423) + (int)(-12)) < (uint)9)) || ((_1424 == 10240) || ((uint)((int)(_1450) + (int)(-12)) < (uint)9)))))));
    } else {
      _1562 = _1418;
      _1563 = _1419;
      _1564 = _1420;
      _1565 = _1421;
      _1566 = 0;
    }
    _1568 = __3__36__0__0__g_sceneNormalPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1251, _1252));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather]
    _1587 = min(1.0f, ((((float)((uint)((uint)(_1568.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1588 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1568.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1589 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1568.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1591 = rsqrt(dot(float3(_1587, _1588, _1589), float3(_1587, _1588, _1589)));  // [sem: invLength]
    _1596 = saturate(dot(float3(_711, _712, _713), float3((_1591 * _1587), (_1591 * _1588), (_1591 * _1589))));  // [sem: expr_sat]
    _1611 = min(1.0f, ((((float)((uint)((uint)(_1568.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1612 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1568.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1613 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1568.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1615 = rsqrt(dot(float3(_1611, _1612, _1613), float3(_1611, _1612, _1613)));  // [sem: invLength]
    _1620 = saturate(dot(float3(_711, _712, _713), float3((_1615 * _1611), (_1615 * _1612), (_1615 * _1613))));  // [sem: expr_sat]
    _1635 = min(1.0f, ((((float)((uint)((uint)(_1568.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1636 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1568.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1637 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1568.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1639 = rsqrt(dot(float3(_1635, _1636, _1637), float3(_1635, _1636, _1637)));  // [sem: invLength]
    _1644 = saturate(dot(float3(_711, _712, _713), float3((_1639 * _1635), (_1639 * _1636), (_1639 * _1637))));  // [sem: expr_sat]
    _1659 = min(1.0f, ((((float)((uint)((uint)(_1568.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1660 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1568.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1661 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1568.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1663 = rsqrt(dot(float3(_1659, _1660, _1661), float3(_1659, _1660, _1661)));  // [sem: invLength]
    _1668 = saturate(dot(float3(_711, _712, _713), float3((_1663 * _1659), (_1663 * _1660), (_1663 * _1661))));  // [sem: expr_sat]
    _1671 = select((_654 || (_653 || _1358)), 0.01f, 1.0f);
    _1688 = _1239 - _1245;
    _1689 = _1240 - _1246;
    _1690 = 1.0f - _1688;
    _1691 = 1.0f - _1689;
    _1696 = (_1690 * _1689) * _1562;
    _1698 = (_1689 * _1688) * _1563;
    _1700 = (_1691 * _1688) * _1564;
    _1702 = (_1691 * _1690) * _1565;
    _1704 = saturate(select(_1106, 1.0f, (pow(_1644, _1671))) * _1696);  // [sem: expr_sat]
    _1705 = saturate(select(_1106, 1.0f, (pow(_1668, _1671))) * _1698);  // [sem: expr_sat]
    _1706 = saturate(select(_1106, 1.0f, (pow(_1620, _1671))) * _1700);  // [sem: expr_sat]
    _1707 = saturate(select(_1106, 1.0f, (pow(_1596, _1671))) * _1702);  // [sem: expr_sat]
    _1710 = asint(__3__37__0__0__g_structureCounterBuffer.Load(8));
    _1711 = WaveReadLaneFirst(_1710);
    [branch]
    if (!(_1711 == 0)) {
      _1719 = (((uint)(__3__36__0__0__g_tiledManyLightsMasks.Load(int3(((int)(_91) >> 5), ((int)(_93) >> 5), 0)))).x) & 4;
      _1721 = (uint)((uint)(_1719)) >> 2;
      if (!(_1719 == 0)) {
        _1729 = max((saturate(dot(float3(_1009, _1010, _1011), float3(0.212671f, 0.71516f, 0.072169f)) * 0.01f) * 0.875f), _1233);
        _1730 = _1721;
      } else {
        _1729 = _1233;
        _1730 = _1721;
      }
    } else {
      _1729 = _1233;
      _1730 = 0;
    }
    _1732 = _temporalReprojectionParams.w;
    _1734 = _environmentLightingHistory[1].w;
    _1737 = _renderParams.y;
    _1740 = saturate(max(_1729, ((_1734 + _1732) + _1737)));  // [sem: expr_sat]
    _1741 = (uint)((uint)(_1244)) + (uint)(1);
    _1743 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1243, _1741, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1748 = (uint)((uint)(_1243)) + (uint)(1);
    _1749 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1748, _1741, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1754 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1748, _1244, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1759 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1243, _1244, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1764 = dot(float4(_1704, _1705, _1706, _1707), float4(1.0f, 1.0f, 1.0f, 1.0f));
    // [sem: expr_sat]
    _1773 = saturate(dot(float4(_1704, _1705, _1706, _1707), float4(float(_1743.w), float(_1749.w), float(_1754.w), float(_1759.w))) * (1.0f / max(1.0f, _1764)));
    _1778 = sqrt((_1219 * _1219) + (_1218 * _1218)) * 50.0f;
    if (_1366) {
      _1787 = saturate(1.0f - _1778);  // [sem: expr_sat]
    } else {
      _1787 = (1.0f - (saturate(_1778) * 0.5f));  // [sem: expr_sat]
    }
    _1789 = _bufferSizeAndInvSize.w;
    _1791 = max(1.0f, (_1789 * 2160.0f));
    _1794 = min(31.0f, ((_1787 * 15.0f) * _1791));
    if (_303) {
      _1798 = min(2.0f, _1794);
    } else {
      _1798 = _1794;
    }
    _1799 = select(_302, 1.0f, _1773);
    _1802 = __3__36__0__0__g_manyLightsMoments.SampleLevel(__3__40__0__0__g_sampler, float2(_101, _102), 0.0f);  // [sem: _3__36__0__0__g_manyLightsMoments_sampleLod]
    _1807 = saturate(_1802.w);  // [sem: expr_sat]
    _1809 = 1.0f / max(1e-06f, _1764);
    _1811 = _1809 * _1704;
    _1812 = _1809 * _1705;
    _1813 = _1809 * _1706;
    _1814 = _1809 * _1707;
    if (!((_1809 * _1764) == 0.0f)) {
      _1824 = _renderParams.z;
      _1829 = saturate(saturate(max(_1740, (1.0f / ((saturate((_1799 * _1799) * 4.0f) * _1798) + 1.0f))) + _1824));  // [sem: expr_sat]
    } else {
      _1829 = 1.0f;  // [sem: expr_sat]
    }
    _1870 = _exposure4.x;
    _1871 = 1.0f / _1870;
    _1872 = _exposure4.y;
    _1888 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1814 * float(_1759.x)) + ((_1813 * float(_1754.x)) + ((_1811 * float(_1743.x)) + (_1812 * float(_1749.x))))))) * _1872)))));
    _1889 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1814 * float(_1759.y)) + ((_1813 * float(_1754.y)) + ((_1811 * float(_1743.y)) + (_1812 * float(_1749.y))))))) * _1872)))));
    _1890 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1814 * float(_1759.z)) + ((_1813 * float(_1754.z)) + ((_1811 * float(_1743.z)) + (_1812 * float(_1749.z))))))) * _1872)))));
    if (_1737 == 0.0f) {
      _1893 = dot(float3(_1888, _1889, _1890), float3(0.212671f, 0.71516f, 0.072169f));
      _1909 = ((min(_1893, _1802.y) / max(1e-06f, _1893)) * _1807) + saturate(1.0f - _1807);
      _1914 = saturate(((_1807 * 0.5f) * saturate(((_1802.x - _1893) * 2.0f) / max(1e-06f, _1802.x))) + _1829);  // [sem: expr_sat]
      _1915 = (_1909 * _1888);
      _1916 = (_1909 * _1889);
      _1917 = (_1909 * _1890);
    } else {
      _1914 = _1829;  // [sem: expr_sat]
      _1915 = _1888;
      _1916 = _1889;
      _1917 = _1890;
    }
    if (!_302) {
      _1922 = saturate(_1773 + 0.0625f);  // [sem: expr_sat]
    } else {
      _1922 = 0.0f;  // [sem: expr_sat]
    }
    _1929 = ((_1009 - _1915) * _1914) + _1915;
    _1930 = ((_1010 - _1916) * _1914) + _1916;
    _1931 = ((_1011 - _1917) * _1914) + _1917;
    __3__38__0__1__g_diffuseResultUAV[int2(_91, _93)] = float4((half)(half(_1929)), (half)(half(_1930)), (half)(half(_1931)), (half)(half(_1922)));
    _1938 = float(_1136);
    _1939 = float(_1137);
    _1940 = float(_1138);
    if (_109 == 52) {
      _1947 = saturate(((_1939 + _1938) + _1940) * 1.2f);  // [sem: expr_sat]
    } else {
      _1947 = 1.0f;  // [sem: expr_sat]
    }
    _1948 = float(_1134);
    _1954 = (0.7f / min(max(max(max(_1938, _1939), _1940), 0.01f), 0.7f)) * _1947;
    _1964 = (((_1954 * _1938) + -0.04f) * _1948) + 0.04f;
    _1965 = (((_1954 * _1939) + -0.04f) * _1948) + 0.04f;
    _1966 = (((_1954 * _1940) + -0.04f) * _1948) + 0.04f;
    _1967 = select(_1106, 1.0f, ((((float(_1020.y) * _910) + (float(_1013.y) * _909)) + (float(_1028.y) * _911)) + (float(_1036.y) * _912)));
    if (!_1106) {
      // [sem: expr_sat]
      _1975 = saturate((((1.0f - (float(_1013.x) * _909)) - (float(_1020.x) * _910)) - (float(_1028.x) * _911)) - (float(_1036.x) * _912));
    } else {
      _1975 = 1.0f;  // [sem: expr_sat]
    }
    if (!((_199 == 96) || (_109 == 98))) {
      if ((uint)((int)(_109) + (int)(-105)) < (uint)2) {
        _1987 = _177;
        _1994 = (half)(select(((_109 == 65) || ((_109 == 107) || _1987)), 0.0f, _1134));
      } else {
        if (!((uint)((int)(_109) + (int)(-11)) < (uint)9)) {
          _1987 = false;
          _1994 = (half)(select(((_109 == 65) || ((_109 == 107) || _1987)), 0.0f, _1134));
        } else {
          _1994 = 0.0h;
        }
      }
    } else {
      _1994 = 0.0h;
    }
    _1995 = float(_1135);
    _1996 = max(0.1f, _1995);
    _2000 = (_1102 * _1102) + (_1100 * _1100);
    [branch]
    if (_1135 < 0.099975586h) {
      _2012 = ((__3__36__0__0__g_specularRayHitDistance.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_101, _102), 0.0f)).x);
    } else {
      _2012 = min(1000.0f, (sqrt(_2000 + (_1101 * _1101)) * 2.0f));
    }
    _2015 = _nearFarProj.x;
    _2016 = _2015 / (_2012 + _113);
    _2018 = _projToPrevProj[0].x;
    _2019 = _projToPrevProj[1].x;
    _2020 = _projToPrevProj[3].x;
    _2022 = _projToPrevProj[0].y;
    _2023 = _projToPrevProj[1].y;
    _2024 = _projToPrevProj[3].y;
    _2026 = _projToPrevProj[0].z;
    _2027 = _projToPrevProj[1].z;
    _2028 = _projToPrevProj[3].z;
    _2030 = _projToPrevProj[0].w;
    _2031 = _projToPrevProj[1].w;
    _2032 = _projToPrevProj[3].w;
    _2034 = mad(_2022, _1063, (_2018 * _1061));
    _2038 = mad(_2023, _1063, (_2019 * _1061));
    _2042 = mad(_2024, _1063, (_2020 * _1061));
    _2044 = mad(_2028, _2016, _2042) + _2032;
    _2052 = mad(_2028, _104.x, _2042) + _2032;
    _2053 = (mad(_2026, _104.x, _2034) + _2030) / _2052;
    _2054 = (mad(_2027, _104.x, _2038) + _2031) / _2052;
    _2055 = _2053 - _1061;
    _2056 = _2054 - _1063;
    _2057 = ((mad(_2026, _2016, _2034) + _2030) / _2044) - _2053;
    _2058 = ((mad(_2027, _2016, _2038) + _2031) / _2044) - _2054;
    _2065 = _renderParams.y;
    _2069 = select((_303 || (_200 || (_2065 > 0.0f))), 1.0f, _1967);
    _2070 = _2069 * ((((_973.x * _910) + (_966.x * _909)) + (_983.x * _911)) + (_993.x * _912));
    _2071 = _2069 * ((((_973.y * _910) + (_966.y * _909)) + (_983.y * _911)) + (_993.y * _912));
    _2072 = _2069 * ((((_973.z * _910) + (_966.z * _909)) + (_983.z * _911)) + (_993.z * _912));
    _2073 = float(_1994);
    _2075 = _cavityParams.y;
    _2078 = min(max((_2075 + -1.0f), 0.0f), 2.0f);
    // [sem: expr_sat]
    _2104 = saturate(saturate(1.0f - (((_2073 * _113) / max(0.001f, _1146)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_2078 * 0.075f)) + max(0.02f, _1995)) + (saturate(_113 * 0.025f) * 0.1f)) * min(max((_113 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_2073) * 0.75f)));
    if (_109 == 64) {
      _2113 = ((saturate(_113 * 0.25f) * (_2104 + -0.39990234f)) + 0.39990234f);
    } else {
      _2113 = _2104;
    }
    _2115 = (_2078 * 16.0f) + 16.0f;
    _2121 = select((_2078 > 1.0f), 0.0f, saturate((1.0f / _2115) * (_113 - _2115)));
    _2122 = (_109 == 105);
    if (_2122) {
      _2130 = 1.0f;
      _2134 = select((_109 == 65), 0.0f, _2130);
    } else {
      if (!_1106) {
        _2130 = select((_109 == 107), 1.0f, ((_2121 + _2113) - (_2121 * _2113)));
        _2134 = select((_109 == 65), 0.0f, _2130);
      } else {
        _2134 = 0.0f;
      }
    }
    _2136 = _lightingParams.y;
    _2140 = saturate(_113 * 0.0625f);  // [sem: expr_sat]
    // [sem: expr_sat]
    _2144 = saturate(1.0f - (select((_2136 == 0.0f), 0.0f, _2134) * _2140)) * saturate(sqrt((_2058 * _2058) + (_2057 * _2057)));
    bool __defer_2133_2152 = false;
    if ((uint)_109 > (uint)51) {
      if (!(((uint)_109 > (uint)67) || (!_655))) {
        __defer_2133_2152 = true;
      } else {
        _2155 = _1996;
      }
    } else {
      if (_653) {
        __defer_2133_2152 = true;
      } else {
        _2155 = _1996;
      }
    }
    if (__defer_2133_2152) {
      _2155 = max(0.9f, _1996);
    }
    _2156 = _2155 * _2155;
    _2157 = _2156 * _2156;
    _2170 = (((_2157 * _1644) - _1644) * _1644) + 1.0f;
    _2171 = (((_2157 * _1668) - _1668) * _1668) + 1.0f;
    _2172 = (((_2157 * _1620) - _1620) * _1620) + 1.0f;
    _2173 = (((_2157 * _1596) - _1596) * _1596) + 1.0f;
    _2190 = select(_303, 1.0f, saturate((_2157 / (_2170 * _2170)) * _1644));
    _2191 = select(_303, 1.0f, saturate((_2157 / (_2171 * _2171)) * _1668));
    _2192 = select(_303, 1.0f, saturate((_2157 / (_2172 * _2172)) * _1620));
    _2193 = select(_303, 1.0f, saturate((_2157 / (_2173 * _2173)) * _1596));
    _2213 = (((((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1748, _1741, 0))).x) * saturate(_1698)) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1243, _1741, 0))).x) * saturate(_1696))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1748, _1244, 0))).x) * saturate(_1700))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1243, _1244, 0))).x) * saturate(_1702));
    _2229 = exp2(log2(saturate(max(((1.0f - _1996) * 0.75f), (1.0f - _1146)))) * 0.1f);
    _2231 = (_1996 * _1996) + 1.001f;
    _2247 = select(_303, 1.0f, saturate((_1791 * _1791) * exp2(((((_2144 * 40.0f) * ((_2229 + _2231) / (_2231 - _2229))) + 1.0f) * 0.5f) * log2(saturate(_1996 * 1.5f)))));
    if (((uint)((int)(_109) + (int)(-12)) < (uint)9) || ((_109 == 40) || (_1566 != 0))) {
      _2261 = ((saturate(_113 * 0.005f) * (_2247 + -1.0f)) + 1.0f);
      _2262 = false;
      _2263 = max(0.25f, _2213);
    } else {
      _2261 = _2247;
      _2262 = true;
      _2263 = _2213;
    }
    _2264 = _1218 - _2055;
    _2265 = _1219 - _2056;
    if (_1366 || (_1168 && _2262)) {
      _2278 = (31.0f - (saturate(sqrt((_2265 * _2265) + (_2264 * _2264)) * 200.0f) * 24.0f));
    } else {
      _2278 = 63.0f;
    }
    _2283 = (_1996 * 3.0f) * saturate(1.0f - (_2144 * 20.0f));
    if (_1366) {
      _2287 = max(3.0f, _2283);
    } else {
      _2287 = _2283;
    }
    _2297 = _renderParams.z;
    if (_2297 > 0.0f) {
      _2304 = saturate((_2144 * 200.0f) + 0.125f);  // [sem: expr_sat]
    } else {
      _2304 = 0.0f;  // [sem: expr_sat]
    }
    _2305 = max(max(saturate(_1740), min(0.25f, saturate(max(0.0f, (1.0f / (max(_2287, ((_2263 * _2261) * _2278)) + 1.0f)))))), _2304);
    [branch]
    if (_1106) {
      _2312 = _bufferSizeAndInvSize.x;
      _2313 = _bufferSizeAndInvSize.y;
      _2316 = (_2312 * ((_2055 * 0.5f) + _101)) + -0.5f;
      _2317 = (_2313 * (_102 - (_2056 * 0.5f))) + -0.5f;
      _2320 = (int)(floor(_2316));
      _2321 = (int)(floor(_2317));
      _2322 = (float)((int)(_2320));
      _2323 = (float)((int)(_2321));
      _2324 = _2316 - _2322;
      _2325 = _2317 - _2323;
      _2326 = 1.0f - _2324;
      _2327 = 1.0f - _2325;
      _2328 = _2327 * _2326;
      _2329 = _2327 * _2324;
      _2330 = _2326 * _2325;
      _2331 = _2325 * _2324;
      [branch]
      if (_303) {
        _2334 = _bufferSizeAndInvSize.w;
        _2337 = _bufferSizeAndInvSize.z;
        // [sem: _3__36__0__0__g_stencilPrev_gather]
        _2353 = __3__36__0__0__g_stencilPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(((_2322 + 0.5f) * _2337), ((_2323 + 0.5f) * _2334)));
        _2360 = mad(_2353.w, 16777216, mad(_2353.z, 65536, mad(_2353.y, 256, _2353.x)));
        // [sem: expr_sat]
        _2389 = saturate(((float)((bool)(((uint)(_2360 & 24) > (uint)23) && ((_2360 & 127) != 24)))) * saturate((_2190 * _1562) * _2330));
        // [sem: expr_sat]
        _2390 = saturate(((float)((bool)(((uint)(_2360 & 6144) > (uint)5888) && ((_2360 & 32512) != 6144)))) * saturate((_2191 * _1563) * _2331));
        // [sem: expr_sat]
        _2391 = saturate(((float)((bool)(((uint)(_2360 & 1572864) > (uint)1507328) && ((_2360 & 8323072) != 1572864)))) * saturate((_2192 * _1564) * _2329));
        // [sem: expr_sat]
        _2392 = saturate(((float)((bool)(((uint)(_2360 & 402653184) > (uint)385875968) && ((_2360 & 2130706432) != 402653184)))) * saturate((_2193 * _1565) * _2328));
        _2416 = max(saturate(min(max(((_1133 / ((_621 * 0.005f) + 1.0f)) + (_2144 * 500.0f)), 0.03125f), 0.5f) + _2305), saturate(1.0f - dot(float4(_2389, _2390, _2391, _2392), float4(1.0f, 1.0f, 1.0f, 1.0f))));
        _2417 = _2320;
        _2418 = _2321;
        _2419 = _2389;  // [sem: expr_sat]
        _2420 = _2390;  // [sem: expr_sat]
        _2421 = _2391;  // [sem: expr_sat]
        _2422 = _2392;  // [sem: expr_sat]
      } else {
        _2416 = (saturate((sqrt((_2056 * _2056) + (_2055 * _2055)) * 50.0f) + 0.125f) * 0.875f);
        _2417 = _2320;
        _2418 = _2321;
        _2419 = _2330;  // [sem: expr_sat]
        _2420 = _2331;  // [sem: expr_sat]
        _2421 = _2329;  // [sem: expr_sat]
        _2422 = _2328;  // [sem: expr_sat]
      }
    } else {
      _2416 = _2305;
      _2417 = _1243;
      _2418 = _1244;
      _2419 = saturate(_2190 * _1696);  // [sem: expr_sat]
      _2420 = saturate(_2191 * _1698);  // [sem: expr_sat]
      _2421 = saturate(_2192 * _1700);  // [sem: expr_sat]
      _2422 = saturate(_2193 * _1702);  // [sem: expr_sat]
    }
    _2423 = (uint)((uint)(_2418)) + (uint)(1);
    _2425 = __3__36__0__0__g_specularResultPrev.Load(int3(_2417, _2423, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2438 = (uint)((uint)(_2417)) + (uint)(1);
    _2439 = __3__36__0__0__g_specularResultPrev.Load(int3(_2438, _2423, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2456 = __3__36__0__0__g_specularResultPrev.Load(int3(_2438, _2418, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2473 = __3__36__0__0__g_specularResultPrev.Load(int3(_2417, _2418, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2502 = 1.0f / max(((_2140 * 0.000999f) + 1e-06f), dot(float4(_2419, _2420, _2421, _2422), float4(1.0f, 1.0f, 1.0f, 1.0f)));
    _2504 = -0.0f - (min(0.0f, (-0.0f - ((((float(_2425.x) * _2419) + (float(_2439.x) * _2420)) + (float(_2456.x) * _2421)) + (float(_2473.x) * _2422)))) * _2502);
    _2506 = -0.0f - (min(0.0f, (-0.0f - ((((float(_2425.y) * _2419) + (float(_2439.y) * _2420)) + (float(_2456.y) * _2421)) + (float(_2473.y) * _2422)))) * _2502);
    _2508 = -0.0f - (min(0.0f, (-0.0f - ((((float(_2425.z) * _2419) + (float(_2439.z) * _2420)) + (float(_2456.z) * _2421)) + (float(_2473.z) * _2422)))) * _2502);
    _2509 = _2502 * min(0.0f, (-0.0f - ((((float(_2425.w) * _2419) + (float(_2439.w) * _2420)) + (float(_2456.w) * _2421)) + (float(_2473.w) * _2422))));
    _2518 = max(_2416, select(_1366, 0.0f, (saturate(max(0.0f, saturate(((1.0f - _1967) - _1975) * 2.0f))) * 0.25f)));
    if (_2065 == 0.0f) {
      _2521 = dot(float3(_2504, _2506, _2508), float3(0.212671f, 0.71516f, 0.072169f));
      _2522 = dot(float3(_2070, _2071, _2072), float3(0.212671f, 0.71516f, 0.072169f));
      _2524 = 1.0f / max(1e-06f, _2522);
      _2531 = ((min(_2521, _1802.z) / max(1e-09f, _2521)) * _1807) + saturate(1.0f - _1807);
      _2563 = max(max(max(_2518, ((_1807 * 0.5f) * saturate((((_1995 * 1000.0f) * _2144) * ((float(1.0h / ((half)(8.0h - ((half)(_1135 * 7.0h))))) * _1802.z) - _2521)) / max(1e-06f, _1802.z)))), (saturate(((_2521 - _2522) * _2144) * _2524) * 0.875f)), (saturate((_2521 - (_2522 * 4.0f)) * _2524) * 0.25f));
      _2564 = (_2531 * _2504);
      _2565 = (_2531 * _2506);
      _2566 = (_2531 * _2508);
    } else {
      _2563 = _2518;
      _2564 = _2504;
      _2565 = _2506;
      _2566 = _2508;
    }
    _2569 = _temporalReprojectionParams.w;
    _2571 = _environmentLightingHistory[1].w;
    _2574 = saturate(max(min(0.875f, _2563), (_2571 + _2569)));  // [sem: expr_sat]
    _2575 = _2564 * _1872;
    _2576 = _2565 * _1872;
    _2577 = _2566 * _1872;
    _2590 = ((max(0.001f, _1975) + _2509) * _2574) - _2509;
    _2600 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2574 * (_2070 - _2575)) + _2575))));
    _2601 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2574 * (_2071 - _2576)) + _2576))));
    _2602 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2574 * (_2072 - _2577)) + _2577))));
    __3__38__0__1__g_specularResultUAV[int2(_91, _93)] = float4((half)(half(_2600)), (half)(half(_2601)), (half)(half(_2602)), (half)(half(_2590)));
    __3__38__0__1__g_specularSampleCountUAV[int2(_91, _93)] = saturate((_2263 * 0.984375f) + 0.015625f);
    _2612 = select(_1106, 0.0f, _2590);
    _2617 = float(half(lerp(_2612, 1.0f, _1995)));
    _2618 = (_199 == 64);
    _2620 = ((int)(uint)(_178)) ^ 1;
    if ((_2620 & ((int)(uint)(_2618))) == 0) {
      _2636 = saturate(exp2((_2617 * _2617) * (_113 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _2626 = _cavityParams.z;
      _2636 = select((_2626 > 0.0f), 0.0f, 1.0f);  // [sem: expr_sat]
    }
    _2638 = _cavityParams.x;
    _2639 = (_2638 == 0.0f);
    _2640 = select(_2639, 1.0f, _2636);
    if (_2618) {
      _2646 = (_2640 * _1964);
      _2647 = (_2640 * _1965);
      _2648 = (_2640 * _1966);
    } else {
      _2646 = _1964;
      _2647 = _1965;
      _2648 = _1966;
    }
    // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
    _2653 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1146), (1.0f - _2617)), 0.0f);
    _2664 = select((_2618 || _1106), 1.0f, _2640) * _1871;
    if ((uint)_1365 > (uint)15) {
      if ((_109 != 7) && (!((_109 == 6) || ((_199 == 106) || (((uint)((int)(_109) + (int)(-27)) < (uint)2) || ((_109 == 26) || (_1106 || _2122))))))) {
        _2695 = exp2(log2(_2612) * (saturate(_113 * 0.03125f) + 1.0f));
        _2697 = _viewPos.x;
        _2698 = _viewPos.y;
        _2699 = _viewPos.z;
        _2704 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_101, _102), 0.0f);  // [sem: _3__36__0__0__g_puddleMask_sampleLod]
        bool __branch_chain_2689;
        if ((_109 == 15) || ((_199 == 12) || ((_107.x & 124) == 16))) {
          _2723 = false;
          _2724 = true;
          __branch_chain_2689 = true;
        } else {
          if (!((uint)_109 > (uint)10)) {
            _2723 = true;
            _2724 = _2122;
            __branch_chain_2689 = true;
          } else {
            if ((uint)_109 < (uint)20) {
              _2723 = false;
              _2724 = _2122;
              __branch_chain_2689 = true;
            } else {
              if (!(_109 == 97)) {
                _2723 = (_109 != 107);
                _2724 = _2122;
                __branch_chain_2689 = true;
              } else {
                _2921 = _1948;
                _2922 = _1995;
                _2923 = _1938;
                _2924 = _1939;
                _2925 = _1940;
                __branch_chain_2689 = false;
              }
            }
          }
        }
        if (__branch_chain_2689) {
          if (_2704.w < 1.0f) {
            _2728 = _weatherCheckFlag;
            if ((_2728 & 5) == 5) {
              if (_2704.y < 1.0f) {
                _2734 = (_109 == 36);
                if (!_2734) {
                  _2737 = _climateTextureSize.x;
                  _2738 = _climateTextureSize.y;
                  _2744 = _climateTextureOnePixelMeter.x;
                  _2745 = _climateTextureOnePixelMeter.y;
                  // [sem: _3__36__0__0__g_climateSandTex_sampleLod]
                  _2756 = __3__36__0__0__g_climateSandTex.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_2737) >> 1))) + ((_2697 + _1100) / _2744)) / ((float)((int)(_2737)))), (1.0f - ((((float)((int)((int)(_2738) >> 1))) + ((_2699 + _1102) / _2745)) / ((float)((int)(_2738)))))), 0.0f);
                  _2762 = _2756.x;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2763 = _2756.y;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2764 = _2756.z;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2765 = _2756.w;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                } else {
                  _2762 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2763 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2764 = 0.1f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2765 = 0.5f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                }
                _2767 = _paramGlobalSand.x;
                _2769 = _paramGlobalSand.y;
                _2772 = 1.0f - saturate(((_2698 + _1101) - _2767) / _2769);
                if (!(_2772 <= 0.0f)) {
                  _2775 = saturate(_2695);  // [sem: _2695_sat]
                  _2788 = ((_2763 * 0.33951f) + (_2762 * 0.61312f)) + (_2764 * 0.04737f);
                  _2789 = ((_2763 * 0.91636f) + (_2762 * 0.0702f)) + (_2764 * 0.01345f);
                  _2790 = ((_2763 * 0.10958f) + (_2762 * 0.02062f)) + (_2764 * 0.8698f);
                  _2795 = select(_2724, 1.0f, ((float)((bool)(saturate(dot(float3(_711, _712, _713), float3(0.0f, 1.0f, 0.0f))) > 0.5f))));
                  _2797 = _enableSandAO;
                  bool __defer_2774_2830 = false;
                  if (_2797 == 1) {
                    _2800 = 1.0f - _2704.x;  // [sem: _3__36__0__0__g_puddleMask_sampleLod_derived]
                    if (_2734) {
                      _2831 = ((((_2800 * 10.0f) * _2765) * _2772) * _2775);
                      __defer_2774_2830 = true;
                    } else {
                      _2811 = saturate(_2765 + -0.5f);  // [sem: expr_sat]
                      _2834 = _2788;
                      _2835 = _2789;
                      _2836 = _2790;
                      // [sem: _2831_sat]
                      _2837 = ((((_2811 * 2.0f) * max((_2795 * _2704.x), min((_2775 * ((_2704.x * 7.0f) + 3.0f)), (_2811 * 40.0f)))) + (((_2800 * 10.0f) * _2775) * saturate((0.5f - _2765) * 2.0f))) * _2772);
                    }
                  } else {
                    _2829 = ((_2772 * _2765) * _2704.x) * _2795;
                    if (_2734) {
                      _2831 = _2829;
                      __defer_2774_2830 = true;
                    } else {
                      _2834 = _2788;
                      _2835 = _2789;
                      _2836 = _2790;
                      _2837 = _2829;  // [sem: _2831_sat]
                    }
                  }
                  if (__defer_2774_2830) {
                    _2834 = _2788;
                    _2835 = _2789;
                    _2836 = _2790;
                    _2837 = saturate(_2831);  // [sem: _2831_sat]
                  }
                } else {
                  _2834 = 0.0f;
                  _2835 = 0.0f;
                  _2836 = 0.0f;
                  _2837 = 0.0f;  // [sem: _2831_sat]
                }
                _2841 = ((1.0f - _2704.w) * (1.0f - _2704.y)) * _2837;
                _2842 = (_2841 > 0.0001f);
                if (_2842) {
                  if (_2724) {
                    _2845 = saturate(_2841);  // [sem: _2841_sat]
                    _2872 = (((sqrt(_2834 * _1938) - _1938) * _2845) + _1938);
                    _2873 = (((sqrt(_2835 * _1939) - _1939) * _2845) + _1939);
                    _2874 = (((sqrt(_2836 * _1940) - _1940) * _2845) + _1940);
                  } else {
                    _2872 = ((_2841 * (_2834 - _1938)) + _1938);
                    _2873 = ((_2841 * (_2835 - _1939)) + _1939);
                    _2874 = ((_2841 * (_2836 - _1940)) + _1940);
                  }
                } else {
                  _2872 = _1938;
                  _2873 = _1939;
                  _2874 = _1940;
                }
                if (_2734 && _2842) {
                  if (_2724) {
                    _2889 = (((sqrt(_1995 * 0.25f) - _1995) * saturate(_2841)) + _1995);
                    _2890 = _2872;
                    _2891 = _2873;
                    _2892 = _2874;
                  } else {
                    _2889 = ((_2841 * (0.25f - _1995)) + _1995);
                    _2890 = _2872;
                    _2891 = _2873;
                    _2892 = _2874;
                  }
                } else {
                  _2889 = _1995;
                  _2890 = _2872;
                  _2891 = _2873;
                  _2892 = _2874;
                }
              } else {
                _2889 = _1995;
                _2890 = _1938;
                _2891 = _1939;
                _2892 = _1940;
              }
              _2893 = saturate(_2890);  // [sem: _2890_sat]
              _2894 = saturate(_2891);  // [sem: _2891_sat]
              _2895 = saturate(_2892);  // [sem: _2892_sat]
              _2900 = (_2889 * (1.0f - _2695)) + _2695;
              _2903 = ((_2889 - _2900) * _2704.y) + _2900;
              _2910 = (((_2695 * _2695) * _2704.z) * ((float)((bool)(_2723)))) * saturate(dot(float3(_711, _712, _713), float3(0.0f, 1.0f, 0.0f)));
              _2911 = _2910 * -0.5f;
              _2921 = (_1948 - (_2695 * _1948));
              _2922 = (_2903 - (_2910 * _2903));
              _2923 = ((_2911 * _2893) + _2893);
              _2924 = ((_2911 * _2894) + _2894);
              _2925 = ((_2911 * _2895) + _2895);
            } else {
              _2921 = _1948;
              _2922 = _1995;
              _2923 = _1938;
              _2924 = _1939;
              _2925 = _1940;
            }
          } else {
            _2921 = _1948;
            _2922 = _1995;
            _2923 = _1938;
            _2924 = _1939;
            _2925 = _1940;
          }
        }
        _2932 = (half)(half(_2921));
        _2933 = (half)(half(_2922));
        _2934 = (half)(half(_2923));
        _2935 = (half)(half(_2924));
        _2936 = (half)(half(_2925));
        _2937 = _2695;
      } else {
        _2932 = _1134;
        _2933 = _1135;
        _2934 = _1136;
        _2935 = _1137;
        _2936 = _1138;
        _2937 = _2612;
      }
    } else {
      _2932 = _1134;
      _2933 = _1135;
      _2934 = _1136;
      _2935 = _1137;
      _2936 = _1138;
      _2937 = _2612;
    }
    _2939 = __3__36__0__0__g_sceneShadowColor.Load(int3(_91, _93, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    _2943 = float(_2939.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _2944 = float(_2939.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _2945 = float(_2939.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    [branch]
    if (_1106) {
      _2948 = __3__36__0__0__g_sceneNormal.Load(int3(_91, _93, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      _2964 = min(1.0f, ((((float)((uint)((uint)(_2948.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _2965 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2948.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _2966 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2948.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _2968 = rsqrt(dot(float3(_2964, _2965, _2966), float3(_2964, _2965, _2966)));  // [sem: invLength]
      _2976 = (half)(half(_2968 * _2964));
      _2977 = (half)(half(_2968 * _2965));
      _2978 = (half)(half(_2968 * _2966));
    } else {
      _2976 = _275;
      _2977 = _276;
      _2978 = _277;
    }
    _2980 = _sunDirection.y;
    _2981 = (_2980 > 0.0f);
    bool __branch_chain_2975;
    if (_2981) {
      __branch_chain_2975 = true;
    } else {
      _2984 = _moonDirection.y;
      if (_2980 > _2984) {
        __branch_chain_2975 = true;
      } else {
        __branch_chain_2975 = false;
      }
    }
    if (__branch_chain_2975) {
      _2987 = _sunDirection.x;
      _2988 = _sunDirection.z;
      _2993 = _2987;
      _2994 = _2980;
      _2995 = _2988;
    } else {
      _2990 = _moonDirection.x;
      _2991 = _moonDirection.z;
      _2993 = _2990;
      _2994 = _2984;
      _2995 = _2991;
    }
    bool __defer_2992_3000 = false;
    if (_2981) {
      __defer_2992_3000 = true;
    } else {
      _2998 = _moonDirection.y;
      if (_2980 > _2998) {
        __defer_2992_3000 = true;
      } else {
        _3036 = _precomputedAmbient7.w;
        _3038 = _underwaterLightExtinction;
        if (!(_3038 == 0.0f)) {
          _3042 = _atmosphereSeaBaseline;
          _3044 = _viewPos.y;
          _3045 = _underwaterExtinctionStartDepth;
          _3048 = _underwaterExtinctionEndDepth;
          _3053 = saturate(((_3042 - _3045) - _3044) / (_3048 - _3045));  // [sem: expr_sat]
        } else {
          _3053 = 0.0f;  // [sem: expr_sat]
        }
        _3055 = _underwatertExtinctionScale.x;
        _3060 = _exposure0.x;
        _3062 = _inverseExposureBoostMax;
        _3068 = _moonDirection.x;
        _3069 = _moonDirection.z;
        _3070 = _sunDirection.x;
        _3071 = _sunDirection.z;
        _3077 = ((exp2(((-0.0f - ((_3038 * _3053) * _3055)) / min(_3062, max(1.0f, _3060))) * 1.442695f) * _3036) * (0.5f - (dot(float3(_3070, _2980, _3071), float3(_3068, _2998, _3069)) * 0.5f)));
      }
    }
    if (__defer_2992_3000) {
      _3002 = _precomputedAmbient7.y;
      _3004 = _underwaterLightExtinction;
      if (!(_3004 == 0.0f)) {
        _3008 = _atmosphereSeaBaseline;
        _3010 = _viewPos.y;
        _3011 = _underwaterExtinctionStartDepth;
        _3014 = _underwaterExtinctionEndDepth;
        _3019 = saturate(((_3008 - _3011) - _3010) / (_3014 - _3011));  // [sem: expr_sat]
      } else {
        _3019 = 0.0f;  // [sem: expr_sat]
      }
      _3021 = _underwatertExtinctionScale.x;
      _3026 = _exposure0.x;
      _3028 = _inverseExposureBoostMax;
      _3077 = (exp2(((-0.0f - ((_3004 * _3019) * _3021)) / min(_3028, max(1.0f, _3026))) * 1.442695f) * _3002);
    }
    _3079 = _earthRadius;
    _3081 = _viewPos.x;
    _3082 = _viewPos.y;
    _3083 = _viewPos.z;
    _3084 = _3081 + _1100;
    _3086 = (_3079 + _1101) + _3082;
    _3087 = _3083 + _1102;
    _3093 = sqrt(((_3084 * _3084) + (_3086 * _3086)) + (_3087 * _3087));
    _3098 = dot(float3((_3084 / _3093), (_3086 / _3093), (_3087 / _3093)), float3(_2993, _2994, _2995));
    _3100 = _atmosphereThickness;
    _3104 = min(max(((_3093 - _3079) / _3100), 16.0f), (_3100 + -16.0f));
    _3112 = max(_3104, 0.0f);
    _3119 = (-0.0f - sqrt((_3112 + (_3079 * 2.0f)) * _3112)) / (_3112 + _3079);
    if (_3098 > _3119) {
      _3142 = ((exp2(log2(saturate((_3098 - _3119) / (1.0f - _3119))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _3142 = ((exp2(log2(saturate((_3119 - _3098) / (_3119 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
    _3146 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_3104 + -16.0f) / (_3100 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _3142), 0.0f);
    _3150 = _rayleighScatteringColor;
    _3163 = _mieAerosolDensity;
    _3164 = _mieAerosolAbsorption;
    _3168 = ((_3146.y * 2e-05f) * _3163) * (_3164 + 1.0f);
    _3170 = _ozoneRatio;
    _3186 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_3150)) >> 16) & 255)))) * 1.9607843e-07f) + (_3170 * 2.0556001e-06f)) * _3146.x) + _3168) * -1.442695f);
    _3187 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_3150)) >> 8) & 255)))) * 1.9607843e-07f) + (_3170 * 4.9788005e-06f)) * _3146.x) + _3168) * -1.442695f);
    _3188 = exp2(((((_3170 * 2.1360002e-07f) + (((float)((uint)((uint)(_3150 & 255)))) * 1.9607843e-07f)) * _3146.x) + _3168) * -1.442695f);
    _3204 = sqrt(_2000);
    _3206 = _cloudAltitude;
    _3212 = (_3206 - (max(((_3204 * _3204) + -400000.0f), 0.0f) * 1e-06f)) - _3082;
    _3220 = _cloudThickness;
    _3224 = (_3220 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_2994 > 0.0f))) - (int)((int)(uint)((int)(_2994 < 0.0f)))))) * 0.5f))) + _3212;
    if (_1101 < _3212) {
      _3227 = dot(float3(0.0f, 1.0f, 0.0f), float3(_2993, _2994, _2995));
      _3233 = select((abs(_3227) < 1e-08f), 1e+08f, ((_3224 - dot(float3(0.0f, 1.0f, 0.0f), float3(_1100, _1101, _1102))) / _3227));
      _3239 = ((_3233 * _2993) + _1100);
      _3240 = _3224;
      _3241 = ((_3233 * _2995) + _1102);
    } else {
      _3239 = _1100;
      _3240 = _1101;
      _3241 = _1102;
    }
    _3252 = _cloudScatteringCoefficient;
    _3253 = _distanceScale;
    _3261 = saturate(abs(_2994) * 4.0f);  // [sem: expr_sat]
    _3263 = (_3261 * _3261) * exp2(((_3253 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_3239 * 5e-05f) + 0.5f), ((_3240 - _3212) / _3220), ((_3241 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_3252 / _3253));
    _3270 = ((1.0f - _3263) * saturate(((_1101 - _3220) - _3212) * 0.1f)) + _3263;
    _3271 = _3270 * (((_3187 * 0.33951f) + (_3186 * 0.61312f)) + (_3188 * 0.04737f));
    _3272 = _3270 * (((_3187 * 0.91636f) + (_3186 * 0.0702f)) + (_3188 * 0.01345f));
    _3273 = _3270 * (((_3187 * 0.10958f) + (_3186 * 0.02062f)) + (_3188 * 0.8698f));
    _3290 = _lightingParams.x;
    if (!(_607) || !(((uint)_109 < (uint)20) || (_109 == 107))) {
      _3298 = (_109 == 20);
    } else {
      _3298 = true;
    }
    if (_109 == 19) {
      _3307 = true;
      _3310 = _3307;
      _3311 = (_109 == 106);
    } else {
      _3301 = (_109 == 107);
      if (!((_199 == 26) || (_2122 || (_109 == 28)))) {
        _3307 = _3301;
        _3310 = _3307;
        _3311 = (_109 == 106);
      } else {
        _3310 = _3301;
        _3311 = true;
      }
    }
    _3312 = float(_2976);
    _3313 = float(_2977);
    _3314 = float(_2978);
    if (_109 == 97) {
      _3325 = ((int)((uint)((uint)((int)(min16uint)((int)(((int)(((uint16_t)(__3__36__0__0__g_sceneDecalMask.Load(int3(_91, _93, 0)))).x)) & 2)))) >> 1) + (int)(97));
    } else {
      _3325 = _109;
    }
    _3328 = (_3325 == 40);
    _3332 = float(saturate(_197));
    _3333 = _3332 * _3332;
    _3334 = _3333 * _3333;
    _3335 = _3334 * _3334;
    _3337 = _bufferSizeAndInvSize.z;
    _3338 = _bufferSizeAndInvSize.w;
    _3346 = ((_3335 * _3335) * select(((_303 || (_3310 || _3311)) || _3328), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_3337 * _96), (_3338 * _97)), 0.0f))).y);
    _3351 = _3312 - (_3346 * _3312);
    _3352 = (_3346 * (1.0f - _3313)) + _3313;
    _3353 = _3314 - (_3346 * _3314);
    _3355 = rsqrt(dot(float3(_3351, _3352, _3353), float3(_3351, _3352, _3353)));  // [sem: invLength]
    _3356 = _3351 * _3355;
    _3357 = _3352 * _3355;
    _3358 = _3353 * _3355;
    bool __branch_chain_3324;
    if (_2981) {
      __branch_chain_3324 = true;
    } else {
      _3361 = _moonDirection.y;
      if (_2980 > _3361) {
        __branch_chain_3324 = true;
      } else {
        __branch_chain_3324 = false;
      }
    }
    if (__branch_chain_3324) {
      _3364 = _sunDirection.x;
      _3365 = _sunDirection.z;
      _3370 = _3364;
      _3371 = _2980;
      _3372 = _3365;
    } else {
      _3367 = _moonDirection.x;
      _3368 = _moonDirection.z;
      _3370 = _3367;
      _3371 = _3361;
      _3372 = _3368;
    }
    _3373 = _3290 * _3077;
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The game converts the direct beam's transmittance to working space a second time
    //              here: _3271/_3272/_3273 are already the working-space result of that same matrix
    //              applied to the exp2 transmittance triple, scaled by the cloud blend. The matrix
    //              has unit row sums, so applying it twice preserves luminance and only desaturates,
    //              most visibly at low sun where the beam is strongly tinted. On uses the single
    //              conversion so low-sun light keeps the colour of the sky it arrives through.
    _3374 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_3271 * _3373) : ((((_3271 * 0.61312f) + (_3272 * 0.33951f)) + (_3273 * 0.04737f)) * _3373);
    _3375 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_3272 * _3373) : ((((_3271 * 0.0702f) + (_3272 * 0.91636f)) + (_3273 * 0.01345f)) * _3373);
    _3376 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_3273 * _3373) : ((((_3271 * 0.02062f) + (_3272 * 0.10958f)) + (_3273 * 0.8698f)) * _3373);
    // RenoDX: <<< [Patch: DirectLightMatrixFix]
    _3377 = _3370 - _1139;
    _3378 = _3371 - _1141;
    _3379 = _3372 - _1143;
    _3381 = rsqrt(dot(float3(_3377, _3378, _3379), float3(_3377, _3378, _3379)));  // [sem: invLength]
    _3382 = _3381 * _3377;
    _3383 = _3381 * _3378;
    _3384 = _3381 * _3379;
    _3385 = dot(float3(_3312, _3313, _3314), float3(_3370, _3371, _3372));
    _3386 = dot(float3(_3356, _3357, _3358), float3(_3370, _3371, _3372));
    _3388 = saturate(dot(float3(_3356, _3357, _3358), float3(_1140, _1142, _1144)));  // [sem: expr_sat]
    _3390 = saturate(dot(float3(_3356, _3357, _3358), float3(_3382, _3383, _3384)));  // [sem: expr_sat]
    _3393 = saturate(dot(float3(_3370, _3371, _3372), float3(_3382, _3383, _3384)));  // [sem: expr_sat]
    _3395 = float(max(0.010002136h, _2933));
    _3396 = saturate(_3385);  // [sem: _3385_sat]
    _3397 = _3395 * _3395;
    _3398 = _3397 * _3397;
    _3399 = 1.0f - _3398;
    _3400 = 1.0f - _3393;
    _3401 = _3400 * _3400;
    _3404 = ((_3401 * _3401) * _3400) + _3393;
    _3405 = 1.0f - _3396;
    _3406 = _3405 * _3405;
    _3411 = 1.0f - _3388;
    _3412 = _3411 * _3411;
    // [sem: expr_sat]
    _3440 = saturate((_3396 * 0.31830987f) * ((((((1.0f - ((_3406 * _3406) * (_3405 * 0.75f))) * (1.0f - ((_3412 * _3412) * (_3411 * 0.75f)))) - _3404) * saturate((_3399 * 2.2f) + -0.5f)) + _3404) + ((exp2(-0.0f - (max(((_3399 * 73.2f) + -21.2f), 8.9f) * sqrt(_3390))) * _3393) * ((((_3399 * 34.5f) + -59.0f) * _3399) + 24.5f))));
    _3441 = _3325 & 126;
    bool __branch_chain_3369;
    if ((_3325 == 98) || (_3441 == 96)) {
      _3452 = true;
      __branch_chain_3369 = true;
    } else {
      if ((uint)((int)(_3325) + (int)(-105)) < (uint)2) {
        _3452 = _177;
        __branch_chain_3369 = true;
      } else {
        if (!((uint)((int)(_3325) + (int)(-11)) < (uint)9)) {
          _3452 = false;
          __branch_chain_3369 = true;
        } else {
          __branch_chain_3369 = false;
        }
      }
    }
    if (__branch_chain_3369) {
      if ((_3325 == 65) || ((_3325 == 107) || _3452)) {
        _3460 = 0.0f;
      } else {
        _3460 = float(_2932);
      }
    } else {
      _3460 = 0.0f;
    }
    _3461 = (_3325 == 52);
    _3462 = float(_2934);
    _3463 = float(_2935);
    _3464 = float(_2936);
    if (_3461) {
      _3471 = saturate(((_3463 + _3462) + _3464) * 1.2f);  // [sem: expr_sat]
    } else {
      _3471 = 1.0f;  // [sem: expr_sat]
    }
    _3477 = (0.7f / min(max(max(max(_3462, _3463), _3464), 0.01f), 0.7f)) * _3471;
    _3487 = (((_3477 * _3462) + -0.04f) * _3460) + 0.04f;
    _3488 = (((_3477 * _3463) + -0.04f) * _3460) + 0.04f;
    _3489 = (((_3477 * _3464) + -0.04f) * _3460) + 0.04f;
    _3490 = float(_2933);
    _3491 = (_3441 == 64);
    _3494 = ((((int)(uint)(_3491)) & _2620) == 0);
    if (_3494) {
      _3506 = saturate(exp2((_3490 * _3490) * (_113 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3496 = _cavityParams.z;
      _3506 = select((_3496 > 0.0f), 0.0f, 1.0f);  // [sem: expr_sat]
    }
    _3507 = select(_2639, 1.0f, _3506);
    if (_3491) {
      _3513 = (_3507 * _3487);
      _3514 = (_3507 * _3488);
      _3515 = (_3507 * _3489);
    } else {
      _3513 = _3487;
      _3514 = _3488;
      _3515 = _3489;
    }
    _3518 = saturate(1.0f - saturate(dot(float3(_1140, _1142, _1144), float3(_3382, _3383, _3384))));  // [sem: expr_sat]
    _3519 = _3518 * _3518;
    _3521 = (_3519 * _3519) * _3518;
    _3524 = _3521 * saturate(_3514 * 50.0f);
    _3525 = 1.0f - _3521;
    if (!_303) {
      _3533 = saturate(_3386);  // [sem: _3386_sat]
      _3534 = 1.0f - _3397;
      _3546 = (((_3398 * _3390) - _3390) * _3390) + 1.0f;
      _3550 = (_3398 / ((_3546 * _3546) * 3.1415927f)) * (0.5f / ((((_3534 * _3388) + _3397) * _3386) + (((_3534 * _3386) + _3397) * _3388)));
      _3564 = ((_3533 * _2943) * max((_3550 * ((_3525 * _3513) + _3524)), 0.0f));
      _3565 = ((_3533 * _2944) * max((_3550 * ((_3525 * _3514) + _3524)), 0.0f));
      _3566 = ((_3533 * _2945) * max((_3550 * ((_3525 * _3515) + _3524)), 0.0f));
    } else {
      _3564 = 0.0f;
      _3565 = 0.0f;
      _3566 = 0.0f;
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
    if (FOLIAGE_TRANSMISSION > 0.0f && ((uint)(_109 - 12) < 7u)) {
      FoliageTransmissionResult _rndx_ftResult = FoliageTransmission(
          float3(_1140, _1142, _1144),
          float3(_3370, _3371, _3372),
          float3(_3312, _3313, _3314),
          _3385,
          float3(_3462, _3463, _3464),
          float3(_2943, _2944, _2945),
          float3(_3374, _3375, _3376),
          FOLIAGE_TRANSMISSION_THICKNESS);
      _rndx_foliageTransR = _rndx_ftResult.transmission.x;
      _rndx_foliageTransG = _rndx_ftResult.transmission.y;
      _rndx_foliageTransB = _rndx_ftResult.transmission.z;
      if (_rndx_ftResult.diffuseScale > 0.0f) {
        _3440 *= _rndx_ftResult.diffuseScale;
      } else {
        float _rndx_wrap = 0.25f * (1.0f - FOLIAGE_TRANSMISSION_THICKNESS);
        _3440 = max(0.0f, (_3385 + _rndx_wrap) / (1.0f + _rndx_wrap)) * 0.31830987334251404f * 0.75f;
      }
    }
    // RenoDX: <<< [Patch: FoliageTransmission]
    if (_3298 || (_3441 == 6)) {
      _3575 = ((max(0.0f, (0.3f - _3385)) * 0.23190688f) + _3440);
    } else {
      _3575 = _3440;
    }
    if (_3328) {
      _3582 = max(0.0f, (0.3f - _3385)) * 0.23190688f;
      _3590 = ((_3582 + _3575) * _2943);
      _3591 = ((_3582 + _3575) * _2944);
      _3592 = ((_3582 + _3575) * _2945);
    } else {
      _3590 = (_2943 * _3575);
      _3591 = (_2944 * _3575);
      _3592 = (_2945 * _3575);
    }
    _3596 = (_3590 * _3374) + (_1929 * _1871);
    _3597 = (_3591 * _3375) + (_1930 * _1871);
    _3598 = (_3592 * _3376) + (_1931 * _1871);
    // RenoDX: >>> [Patch: FoliageTransmission] [Version: 1.16.00]
    // Description: Adds the gated foliage transmission accumulated above to the three clean-decompile direct-diffuse outputs after all native component equations have completed. With the feature disabled the accumulators are zero, so this insertion is exactly neutral.
    _3596 += _rndx_foliageTransR;
    _3597 += _rndx_foliageTransG;
    _3598 += _rndx_foliageTransB;
    // RenoDX: <<< [Patch: FoliageTransmission]
    _3600 = _frameNumber.x;
    _3601 = (uint)((uint)(_3600)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_3601)) + (uint)((uint)(_91)))) | (int)((int)((uint)((uint)(_3601)) + (uint)((uint)(_93))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_91) >> 5), ((int)(_93) >> 5))] = float4((half)(half(_3596)), (half)(half(_3597)), (half)(half(_3598)), 1.0f);
    }
    _3616 = ((uint)(_3325 & 24) > (uint)23);
    if (_3494) {
      _3633 = saturate(exp2((_3490 * _3490) * (_113 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3623 = _cavityParams.z;
      _3633 = select((_3623 > 0.0f), select(_178, 0.0f, _1132), 1.0f);  // [sem: expr_sat]
    }
    _3635 = _cavityParams.x;
    _3640 = _underwaterLightExtinction;
    if (!(_3640 == 0.0f)) {
      _3644 = _atmosphereSeaBaseline;
      _3646 = _viewPos.y;
      _3647 = _underwaterExtinctionStartDepth;
      _3650 = _underwaterExtinctionEndDepth;
      _3656 = (-0.0f - saturate(((_3644 - _3647) - _3646) / (_3650 - _3647)));
    } else {
      _3656 = -0.0f;
    }
    _3658 = _underwatertExtinctionScale.x;
    _3662 = _exposure0.x;
    _3664 = _inverseExposureBoostMax;
    _3668 = exp2((((_3656 * _3640) * _3658) / min(_3664, max(1.0f, _3662))) * 1.442695f);
    _3684 = select(_3491, 1.0f, (select((_3635 == 0.0f), 1.0f, _3633) * select((_177 && _3616), (1.0f - _1132), 1.0f)));
    _3688 = min(60000.0f, ((((((_2653.x * _2646) + _2653.y) * _2600) * _2664) - min(0.0f, (-0.0f - ((_3374 * _3564) * _3668)))) * _3684));
    _3689 = min(60000.0f, ((((((_2653.x * _2647) + _2653.y) * _2601) * _2664) - min(0.0f, (-0.0f - ((_3375 * _3565) * _3668)))) * _3684));
    _3690 = min(60000.0f, ((((((_2653.x * _2648) + _2653.y) * _2602) * _2664) - min(0.0f, (-0.0f - ((_3376 * _3566) * _3668)))) * _3684));
    _3692 = _renderParams.x;
    _3693 = 1.0f - _3692;
    _3703 = float(half((_3692 * _3462) + _3693));
    _3704 = float(half((_3692 * _3463) + _3693));
    _3705 = float(half((_3692 * _3464) + _3693));
    if (_3461) {
      _3712 = saturate(((_3703 + _3704) + _3705) * 1.2f);  // [sem: expr_sat]
    } else {
      _3712 = 1.0f;  // [sem: expr_sat]
    }
    _3713 = float(_2932);
    _3719 = (0.7f / min(max(max(max(_3703, _3704), _3705), 0.01f), 0.7f)) * _3712;
    _3726 = ((_3719 * _3703) + -0.04f) * _3713;
    _3727 = ((_3719 * _3704) + -0.04f) * _3713;
    _3728 = ((_3719 * _3705) + -0.04f) * _3713;
    _3729 = _3726 + 0.04f;
    _3730 = _3727 + 0.04f;
    _3731 = _3728 + 0.04f;
    _3735 = (_3729 * _2653.x) + _2653.y;
    _3736 = (_3730 * _2653.x) + _2653.y;
    _3737 = (_3731 * _2653.x) + _2653.y;
    _3739 = (1.0f - _2653.y) - _2653.x;
    _3746 = ((0.96f - _3726) * 0.04761905f) + _3729;
    _3747 = ((0.96f - _3727) * 0.04761905f) + _3730;
    _3748 = ((0.96f - _3728) * 0.04761905f) + _3731;
    _3765 = saturate(1.0f - _2937);  // [sem: expr_sat]
    _3766 = (((_3735 * _3746) / (1.0f - (_3746 * _3739))) * _3739) * _3765;
    _3767 = (((_3736 * _3747) / (1.0f - (_3747 * _3739))) * _3739) * _3765;
    _3768 = (((_3737 * _3748) / (1.0f - (_3748 * _3739))) * _3739) * _3765;
    _3779 = float(1.0h - _2932);
    _3789 = half(((_3703 * _3779) * saturate((1.0f - _3766) - _3735)) + _3766);
    _3790 = half(((_3704 * _3779) * saturate((1.0f - _3767) - _3736)) + _3767);
    _3791 = half(((_3705 * _3779) * saturate((1.0f - _3768) - _3737)) + _3768);
    _3793 = _renderParams2.x;
    if (_3491 && (_3793 == 0.0f)) {
      _3807 = true;
      _3808 = (half)(exp2((half)((half)(log2(_3789)) * 0.5h)));
      _3809 = (half)(exp2((half)((half)(log2(_3790)) * 0.5h)));
      _3810 = (half)(exp2((half)((half)(log2(_3791)) * 0.5h)));
    } else {
      _3807 = false;
      _3808 = _3789;
      _3809 = _3790;
      _3810 = _3791;
    }
    _3811 = float(_3808);
    _3812 = float(_3809);
    _3813 = float(_3810);
    _3814 = _3811 * _3596;
    _3815 = _3812 * _3597;
    _3816 = _3813 * _3598;
    _3826 = (_3814 * select(_3807, _3811, 1.0f)) + (_3688 * _3713);
    _3827 = (_3815 * select(_3807, _3812, 1.0f)) + (_3689 * _3713);
    _3828 = (_3816 * select(_3807, _3813, 1.0f)) + (_3690 * _3713);
    if (!(((_121 || _123) || _125) || _127)) {
      _3830 = QuadReadLaneAt(_3826, 0);
      _3831 = QuadReadLaneAt(_3827, 0);
      _3832 = QuadReadLaneAt(_3828, 0);
      _3833 = QuadReadLaneAt(_3826, 1);
      _3834 = QuadReadLaneAt(_3827, 1);
      _3835 = QuadReadLaneAt(_3828, 1);
      _3839 = QuadReadLaneAt(_3826, 2);
      _3840 = QuadReadLaneAt(_3827, 2);
      _3841 = QuadReadLaneAt(_3828, 2);
      _3845 = QuadReadLaneAt(_3826, 3);
      _3846 = QuadReadLaneAt(_3827, 3);
      _3847 = QuadReadLaneAt(_3828, 3);
      _3855 = ((((_3833 + _3830) + _3839) + _3845) * 0.25f);
      _3856 = ((((_3834 + _3831) + _3840) + _3846) * 0.25f);
      _3857 = ((((_3835 + _3832) + _3841) + _3847) * 0.25f);
    } else {
      _3855 = _3826;
      _3856 = _3827;
      _3857 = _3828;
    }
    [branch]
    if ((((int)(_91) | (int)(_93)) & 1) == 0) {
      _3862 = dot(float3(_3855, _3856, _3857), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_91) >> 1), ((int)(_93) >> 1))] = float4(min(60000.0f, _3855), min(60000.0f, _3856), min(60000.0f, _3857), min(60000.0f, select((_1730 != 0), (-0.0f - _3862), _3862)));
    }
    if (_3616) {
      _3883 = ((_2932 == 0.0h) && (((_3808 < 0.010002136h) && (_3809 < 0.010002136h)) && (_3810 < 0.010002136h)));
    } else {
      _3883 = false;
    }
    _3884 = (_3325 == 96);
    bool __defer_3882_3892 = false;
    if ((_3616 || (_3884 || _3491)) || ((!(_3616 || (_3884 || _3491))) && ((_113 <= 10.0f) && ((uint)((int)(_3325) + (int)(-97)) < (uint)2)))) {
      __defer_3882_3892 = true;
    } else {
      _3924 = (_3814 + _3688);
      _3925 = (_3815 + _3689);
      _3926 = (_3816 + _3690);
    }
    if (__defer_3882_3892) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_91, _93)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3688)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3689)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3690)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _2612)))))));
      _3911 = _enableSpecularBlur;
      if (_3884 || (_3491 || (_3911 != 0))) {
        _3924 = (_3814 + _3688);
        _3925 = (_3815 + _3689);
        _3926 = (_3816 + _3690);
      } else {
        _3924 = _3814;
        _3925 = _3815;
        _3926 = _3816;
      }
    }
    _3927 = min(60000.0f, _3924);
    _3928 = min(60000.0f, _3925);
    _3929 = min(60000.0f, _3926);
    if (!_118) {
      [branch]
      if (_3883) {
        _3934 = __3__38__0__1__g_sceneColorUAV[int2(_91, _93)].x;
        _3935 = __3__38__0__1__g_sceneColorUAV[int2(_91, _93)].y;
        _3936 = __3__38__0__1__g_sceneColorUAV[int2(_91, _93)].z;
        _3941 = (_3934 + _3927);
        _3942 = (_3935 + _3928);
        _3943 = (_3936 + _3929);
      } else {
        _3941 = _3927;
        _3942 = _3928;
        _3943 = _3929;
      }
      _3945 = _renderParams.y;
      if (!(_3945 == 0.0f)) {
        _3949 = _exposure3.w;
        _3952 = dot(float3(_3941, _3942, _3943), float3(0.212671f, 0.71516f, 0.072169f));
        _3953 = min((max(0.01f, _3949) * 4096.0f), _3952);
        _3957 = max(1e-09f, _3952);
        _3962 = ((_3953 * _3941) / _3957);
        _3963 = ((_3953 * _3942) / _3957);
        _3964 = ((_3953 * _3943) / _3957);
      } else {
        _3962 = _3941;
        _3963 = _3942;
        _3964 = _3943;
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
      if (FOLIAGE_AO_STRENGTH > 0.0f && ((uint)(_109 - 12) < 7u)) {
        half4 _rndx_shadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_91, _93, 0));
        float _rndx_directRatio = saturate(dot(float3(_rndx_shadow.xyz), float3(0.333f, 0.333f, 0.333f)));
        float _rndx_sceneAO = saturate(1.0f - _1975);
        float _rndx_ao = lerp(1.0f, _rndx_sceneAO, _rndx_directRatio * FOLIAGE_AO_STRENGTH);
        _3962 *= _rndx_ao;
        _3963 *= _rndx_ao;
        _3964 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_91, _93)] = float4(_3962, _3963, _3964, 1.0f);
    }
  }
}
