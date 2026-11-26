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

RWTexture2D<float4> __3__38__0__1__g_diffuseHalfPrevUAV : register(u17, space38);

RWTexture2D<float4> __3__38__0__1__g_sceneColorUAV : register(u9, space38);

RWTexture2D<half4> __3__38__0__1__g_sceneSpecularUAV : register(u10, space38);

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
  half _1133;
  half _1134;
  float _1135;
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
  float _1948;
  float _1976;
  bool _1988;
  half _1995;
  float _2013;
  float _2114;
  float _2131;
  float _2135;
  float _2156;
  float _2262;
  bool _2263;
  float _2264;
  float _2279;
  float _2288;
  float _2305;
  float _2417;
  int _2418;
  int _2419;
  float _2420;
  float _2421;
  float _2422;
  float _2423;
  float _2584;
  float _2585;
  float _2586;
  float _2587;
  float _2659;
  float _2669;
  float _2670;
  float _2671;
  bool _2746;
  bool _2747;
  float _2785;
  float _2786;
  float _2787;
  float _2788;
  float _2854;
  float _2857;
  float _2858;
  float _2859;
  float _2860;
  float _2895;
  float _2896;
  float _2897;
  float _2912;
  float _2913;
  float _2914;
  float _2915;
  float _2944;
  float _2945;
  float _2946;
  float _2947;
  float _2948;
  half _2955;
  half _2956;
  half _2957;
  half _2958;
  half _2959;
  float _2960;
  half _2999;
  half _3000;
  half _3001;
  float _3016;
  float _3017;
  float _3018;
  float _3042;
  float _3076;
  float _3100;
  float _3165;
  float _3262;
  float _3263;
  float _3264;
  bool _3321;
  bool _3330;
  bool _3333;
  bool _3334;
  int _3348;
  float _3393;
  float _3394;
  float _3395;
  bool _3475;
  float _3483;
  float _3495;
  float _3530;
  float _3537;
  float _3538;
  float _3539;
  float _3588;
  float _3589;
  float _3590;
  float _3599;
  float _3614;
  float _3615;
  float _3616;
  float _3657;
  float _3680;
  float _3736;
  bool _3831;
  half _3832;
  half _3833;
  half _3834;
  float _3879;
  float _3880;
  float _3881;
  bool _3907;
  float _3948;
  float _3949;
  float _3950;
  float _3965;
  float _3966;
  float _3967;
  float _3986;
  float _3987;
  float _3988;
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
  float _1939;
  float _1940;
  float _1941;
  float _1949;
  float _1955;
  float _1965;
  float _1966;
  float _1967;
  float _1968;
  float _1996;
  float _1997;
  float _2001;
  float _2016;
  float _2017;
  float _2019;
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
  float _2039;
  float _2043;
  float _2045;
  float _2053;
  float _2054;
  float _2055;
  float _2056;
  float _2057;
  float _2058;
  float _2059;
  float _2066;
  float _2070;
  float _2071;
  float _2072;
  float _2073;
  float _2074;
  float _2076;
  float _2079;
  float _2105;
  float _2116;
  float _2122;
  bool _2123;
  float _2137;
  float _2141;
  float _2145;
  float _2157;
  float _2158;
  float _2171;
  float _2172;
  float _2173;
  float _2174;
  float _2191;
  float _2192;
  float _2193;
  float _2194;
  float _2214;
  float _2230;
  float _2232;
  float _2248;
  float _2265;
  float _2266;
  float _2284;
  float _2298;
  float _2306;
  float _2313;
  float _2314;
  float _2317;
  float _2318;
  int _2321;
  int _2322;
  float _2323;
  float _2324;
  float _2325;
  float _2326;
  float _2327;
  float _2328;
  float _2329;
  float _2330;
  float _2331;
  float _2332;
  float _2335;
  float _2338;
  int4 _2354;
  int _2361;
  float _2390;
  float _2391;
  float _2392;
  float _2393;
  uint _2424;
  half4 _2426;
  float _2432;
  uint _2433;
  half4 _2434;
  float _2440;
  half4 _2441;
  float _2447;
  half4 _2448;
  float _2454;
  float _2523;
  float _2525;
  float _2527;
  float _2529;
  float _2530;
  float _2539;
  float _2542;
  float _2543;
  float _2545;
  float _2552;
  float _2590;
  float _2592;
  float _2595;
  float _2596;
  float _2597;
  float _2598;
  float _2611;
  float _2621;
  float _2622;
  float _2623;
  float _2635;
  float _2640;
  bool _2641;
  int _2643;
  float _2649;
  float _2661;
  bool _2662;
  float _2663;
  float2 _2676;
  float _2687;
  float _2718;
  float _2720;
  float _2721;
  float _2722;
  float4 _2727;
  int _2751;
  bool _2757;
  int _2760;
  int _2761;
  float _2767;
  float _2768;
  float4 _2779;
  float _2790;
  float _2792;
  float _2795;
  float _2798;
  float _2811;
  float _2812;
  float _2813;
  float _2818;
  int _2820;
  float _2823;
  float _2834;
  float _2852;
  float _2864;
  bool _2865;
  float _2868;
  float _2916;
  float _2917;
  float _2918;
  float _2923;
  float _2926;
  float _2933;
  float _2934;
  half4 _2962;
  float _2966;
  float _2967;
  float _2968;
  uint _2971;
  float _2987;
  float _2988;
  float _2989;
  float _2991;
  float _3003;
  bool _3004;
  float _3007;
  float _3010;
  float _3011;
  float _3013;
  float _3014;
  float _3021;
  float _3025;
  float _3027;
  float _3031;
  float _3033;
  float _3034;
  float _3037;
  float _3044;
  float _3049;
  float _3051;
  float _3059;
  float _3061;
  float _3065;
  float _3067;
  float _3068;
  float _3071;
  float _3078;
  float _3083;
  float _3085;
  float _3091;
  float _3092;
  float _3093;
  float _3094;
  float _3102;
  float _3104;
  float _3105;
  float _3106;
  float _3107;
  float _3109;
  float _3110;
  float _3116;
  float _3121;
  float _3123;
  float _3127;
  float _3135;
  float _3142;
  float2 _3169;
  int _3173;
  float _3186;
  float _3187;
  float _3191;
  float _3193;
  float _3209;
  float _3210;
  float _3211;
  float _3227;
  float _3229;
  float _3235;
  float _3243;
  float _3247;
  float _3250;
  float _3256;
  float _3275;
  float _3276;
  float _3284;
  float _3286;
  float _3293;
  float _3294;
  float _3295;
  float _3296;
  float _3313;
  bool _3324;
  float _3335;
  float _3336;
  float _3337;
  bool _3351;
  float _3355;
  float _3356;
  float _3357;
  float _3358;
  float _3360;
  float _3361;
  float _3369;
  float _3374;
  float _3375;
  float _3376;
  float _3378;
  float _3379;
  float _3380;
  float _3381;
  float _3384;
  float _3387;
  float _3388;
  float _3390;
  float _3391;
  float _3396;
  float _3397;
  float _3398;
  float _3399;
  float _3400;
  float _3401;
  float _3402;
  float _3404;
  float _3405;
  float _3406;
  float _3407;
  float _3408;
  float _3409;
  float _3411;
  float _3413;
  float _3416;
  float _3418;
  float _3419;
  float _3420;
  float _3421;
  float _3422;
  float _3423;
  float _3424;
  float _3427;
  float _3428;
  float _3429;
  float _3434;
  float _3435;
  float _3463;
  int _3464;
  bool _3485;
  float _3486;
  float _3487;
  float _3488;
  float _3501;
  float _3511;
  float _3512;
  float _3513;
  float _3514;
  bool _3515;
  bool _3518;
  float _3520;
  float _3531;
  float _3542;
  float _3543;
  float _3545;
  float _3548;
  float _3549;
  float _3557;
  float _3558;
  float _3570;
  float _3574;
  float _3606;
  float _3620;
  float _3621;
  float _3622;
  int _3624;
  uint _3625;
  bool _3640;
  float _3647;
  float _3659;
  float _3664;
  float _3668;
  float _3670;
  float _3671;
  float _3674;
  float _3682;
  float _3686;
  float _3688;
  float _3692;
  float _3708;
  float _3712;
  float _3713;
  float _3714;
  float _3716;
  float _3717;
  float _3727;
  float _3728;
  float _3729;
  float _3737;
  float _3743;
  float _3750;
  float _3751;
  float _3752;
  float _3753;
  float _3754;
  float _3755;
  float _3759;
  float _3760;
  float _3761;
  float _3763;
  float _3770;
  float _3771;
  float _3772;
  float _3789;
  float _3790;
  float _3791;
  float _3792;
  float _3803;
  half _3813;
  half _3814;
  half _3815;
  float _3817;
  float _3835;
  float _3836;
  float _3837;
  float _3838;
  float _3839;
  float _3840;
  float _3850;
  float _3851;
  float _3852;
  float _3854;
  float _3855;
  float _3856;
  float _3857;
  float _3858;
  float _3859;
  float _3863;
  float _3864;
  float _3865;
  float _3869;
  float _3870;
  float _3871;
  float _3886;
  bool _3908;
  int _3935;
  float _3951;
  float _3952;
  float _3953;
  float _3958;
  float _3959;
  float _3960;
  float _3969;
  float _3973;
  float _3976;
  float _3977;
  float _3981;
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
  _118 = or(or((_104.x < 1e-07f), (_104.x == 1.0f)), (_109 == 10));
  _119 = (float)((bool)(_118));
  _120 = QuadReadLaneAt(_119, 0);
  _121 = !(_120 == 0.0f);
  _122 = QuadReadLaneAt(_119, 1);
  _123 = !(_122 == 0.0f);
  _124 = QuadReadLaneAt(_119, 2);
  _125 = !(_124 == 0.0f);
  _126 = QuadReadLaneAt(_119, 3);
  _127 = !(_126 == 0.0f);
  if (!and(and(and(_121, _123), _125), _127)) {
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
    _304 = or(_302, _303);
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
      if (!or((_109 == 40), or(((uint)_109 < (uint)21), (_109 == 107)))) {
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
    _654 = (_109 == 52);
    _655 = or(_653, _654);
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
    _808 = ((select(or((_538 > 1e+06f), (_564 > _626)), 0.0f, exp2(_628 * _564)) * ((float)((bool)(!(_655 ^ or(((_516 & 126) == 66), (_568 == 52))))))) * _797) * _805;
    _811 = ((select(or((_539 > 1e+06f), (_565 > _626)), 0.0f, exp2(_628 * _565)) * ((float)((bool)(!(_655 ^ or(((_520 & 126) == 66), (_569 == 52))))))) * _798) * _805;
    _814 = ((select(or((_540 > 1e+06f), (_566 > _626)), 0.0f, exp2(_628 * _566)) * ((float)((bool)(!(_655 ^ or(((_524 & 126) == 66), (_570 == 52))))))) * _799) * _805;
    _817 = ((select(or((_541 > 1e+06f), (_567 > _626)), 0.0f, exp2(_628 * _567)) * ((float)((bool)(!(_655 ^ or(((_528 & 126) == 66), (_571 == 52))))))) * _800) * _805;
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
    _866 = and((_109 != 29), and((_817 == 0.0f), and((_814 == 0.0f), and((_808 == 0.0f), (_811 == 0.0f)))));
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
    _900 = (float)((bool)(and(or(or(or((_571 == 40), or((_571 == 6), or((_571 == 107), ((uint)((int)(_571) + (int)(-12)) < (uint)9)))), or(or((_570 == 40), or((_570 == 6), or((_570 == 107), ((uint)((int)(_570) + (int)(-12)) < (uint)9)))), or(or((_568 == 40), or((_568 == 6), or((_568 == 107), ((uint)((int)(_568) + (int)(-12)) < (uint)9)))), or((_569 == 40), or((_569 == 6), or((_569 == 107), ((uint)((int)(_569) + (int)(-12)) < (uint)9))))))), _618), (_887 < 0.0001f))));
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
        if (or((_109 == 65), or(or((_109 == 107), (_109 == 96)), _1051))) {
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
        if (or((_109 == 65), or(or((_109 == 107), (_109 == 96)), _1051))) {
          _1059 = 0.0h;
        } else {
          _1059 = (half)(select(_304, 0.0f, (half)(half(((float)((uint)((uint)(_136.y & 255)))) * 0.003921569f))));
        }
      }
    }
    if (__defer_847_1050) {
      if (or((_109 == 65), or(or((_109 == 107), (_109 == 96)), _1051))) {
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
      _1133 = _1125;
      _1134 = (half)(select(_304, 0.010002136f, _269));
      _1135 = _1112;
      _1136 = (half)(select(_1127, 1.0f, _299));
      _1137 = (half)(select(_1127, 1.0f, _300));
      _1138 = (half)(select(_1127, 1.0f, _301));
    } else {
      _1132 = 0.0f;
      _1133 = _1059;
      _1134 = _269;
      _1135 = 0.0f;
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
      if ((uint)_109 > (uint)50) {
        if (!or(((_107.x & 125) == 105), ((uint)_109 < (uint)68))) {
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
    _1233 = select(or(or((_1224 < 0.0f), (_1224 > 1.0f)), or((_1225 < 0.0f), (_1225 > 1.0f))), 1.0f, 0.0f);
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
      if ((uint)_109 > (uint)50) {
        if (!or((_109 == 98), or(((_107.x & 125) == 105), ((uint)_109 < (uint)68)))) {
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
    _1358 = or(((uint)((int)(_109) + (int)(-97)) < (uint)2), _618);
    _1360 = _1221 * _1221;
    _1362 = (_1360 * select(_1358, 0.5f, 0.2f)) + 1.0f;
    _1365 = (int)(_109) + (int)(-51);
    _1366 = ((uint)_1365 < (uint)17);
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
      _1448 = ((uint)((int)(_1423) + (int)(-51)) < (uint)17);
      _1450 = ((uint)((uint)(_1277)) >> 8) & 127;
      _1452 = ((uint)((int)(_1450) + (int)(-51)) < (uint)17);
      _1454 = ((uint)((uint)(_1277)) >> 16) & 127;
      _1456 = ((uint)((int)(_1454) + (int)(-51)) < (uint)17);
      _1458 = ((uint)((uint)(_1277)) >> 24) & 127;
      _1460 = ((uint)((int)(_1458) + (int)(-51)) < (uint)17);
      _1473 = or((_1147 != 0), _1366);
      _1482 = (_109 == 6);
      _1504 = ((uint)((int)(_109) + (int)(-105)) < (uint)3);
      _1562 = (_1418 * ((float)((bool)(and(or(_655, and((_1423 != 52), ((_1277 & 126) != 66))), (!or((_1473 ^ or(((_1277 & 128) != 0), _1448)), or((_1482 ^ (_1423 == 6)), or((_1366 ^ _1448), (_1504 ^ or((_1423 == 107), ((uint)((int)(_1423) + (int)(-105)) < (uint)2))))))))))));
      _1563 = (_1419 * ((float)((bool)(and(or(_655, and((_1424 != 13312), ((_1277 & 32256) != 16896))), (!or((_1473 ^ or(((_1277 & 32768) != 0), _1452)), or((_1482 ^ (_1424 == 1536)), or((_1366 ^ _1452), (_1504 ^ or(((_1277 & 32000) == 26880), (_1424 == 27136))))))))))));
      _1564 = (_1420 * ((float)((bool)(and(or(_655, and((_1425 != 3407872), ((_1277 & 8257536) != 4325376))), (!or((_1473 ^ or(((_1277 & 8388608) != 0), _1456)), or((_1482 ^ (_1425 == 393216)), or((_1366 ^ _1456), (_1504 ^ or(((_1277 & 8192000) == 6881280), (_1425 == 6946816))))))))))));
      _1565 = (_1421 * ((float)((bool)(and(or(_655, and((_1426 != 872415232), ((_1277 & 2113929216) != 1107296256))), (!or((_1473 ^ or(((int)_1277 < (int)0), _1460)), or((_1482 ^ (_1426 == 100663296)), or((_1366 ^ _1460), (_1504 ^ or(((_1277 & 2097152000) == 1761607680), (_1426 == 1778384896))))))))))));
      _1566 = ((int)(uint)((int)(or(or((_1426 == 671088640), ((uint)((int)(_1458) + (int)(-12)) < (uint)9)), or(or((_1425 == 2621440), ((uint)((int)(_1454) + (int)(-12)) < (uint)9)), or(or((_1423 == 40), ((uint)((int)(_1423) + (int)(-12)) < (uint)9)), or((_1424 == 10240), ((uint)((int)(_1450) + (int)(-12)) < (uint)9))))))));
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
    _1671 = select(or(_654, or(_653, _1358)), 0.01f, 1.0f);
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
    _1939 = float(_1136);
    _1940 = float(_1137);
    _1941 = float(_1138);
    if ((_107.x & 123) == 51) {
      _1948 = saturate(((_1940 + _1939) + _1941) * 1.2f);  // [sem: expr_sat]
    } else {
      _1948 = 1.0f;  // [sem: expr_sat]
    }
    _1949 = float(_1133);
    _1955 = (0.7f / min(max(max(max(_1939, _1940), _1941), 0.01f), 0.7f)) * _1948;
    _1965 = (((_1955 * _1939) + -0.04f) * _1949) + 0.04f;
    _1966 = (((_1955 * _1940) + -0.04f) * _1949) + 0.04f;
    _1967 = (((_1955 * _1941) + -0.04f) * _1949) + 0.04f;
    _1968 = select(_1106, 1.0f, ((((float(_1020.y) * _910) + (float(_1013.y) * _909)) + (float(_1028.y) * _911)) + (float(_1036.y) * _912)));
    if (!_1106) {
      // [sem: expr_sat]
      _1976 = saturate((((1.0f - (float(_1013.x) * _909)) - (float(_1020.x) * _910)) - (float(_1028.x) * _911)) - (float(_1036.x) * _912));
    } else {
      _1976 = 1.0f;  // [sem: expr_sat]
    }
    if (!or((_199 == 96), (_109 == 98))) {
      if ((uint)((int)(_109) + (int)(-105)) < (uint)2) {
        _1988 = _177;
        _1995 = (half)(select(or((_109 == 65), or((_109 == 107), _1988)), 0.0f, _1133));
      } else {
        if (!((uint)((int)(_109) + (int)(-11)) < (uint)9)) {
          _1988 = false;
          _1995 = (half)(select(or((_109 == 65), or((_109 == 107), _1988)), 0.0f, _1133));
        } else {
          _1995 = 0.0h;
        }
      }
    } else {
      _1995 = 0.0h;
    }
    _1996 = float(_1134);
    _1997 = max(0.1f, _1996);
    _2001 = (_1102 * _1102) + (_1100 * _1100);
    [branch]
    if (_1134 < 0.099975586h) {
      _2013 = ((__3__36__0__0__g_specularRayHitDistance.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_101, _102), 0.0f)).x);
    } else {
      _2013 = min(1000.0f, (sqrt(_2001 + (_1101 * _1101)) * 2.0f));
    }
    _2016 = _nearFarProj.x;
    _2017 = _2016 / (_2013 + _113);
    _2019 = _projToPrevProj[0].x;
    _2020 = _projToPrevProj[1].x;
    _2021 = _projToPrevProj[3].x;
    _2023 = _projToPrevProj[0].y;
    _2024 = _projToPrevProj[1].y;
    _2025 = _projToPrevProj[3].y;
    _2027 = _projToPrevProj[0].z;
    _2028 = _projToPrevProj[1].z;
    _2029 = _projToPrevProj[3].z;
    _2031 = _projToPrevProj[0].w;
    _2032 = _projToPrevProj[1].w;
    _2033 = _projToPrevProj[3].w;
    _2035 = mad(_2023, _1063, (_2019 * _1061));
    _2039 = mad(_2024, _1063, (_2020 * _1061));
    _2043 = mad(_2025, _1063, (_2021 * _1061));
    _2045 = mad(_2029, _2017, _2043) + _2033;
    _2053 = mad(_2029, _104.x, _2043) + _2033;
    _2054 = (mad(_2027, _104.x, _2035) + _2031) / _2053;
    _2055 = (mad(_2028, _104.x, _2039) + _2032) / _2053;
    _2056 = _2054 - _1061;
    _2057 = _2055 - _1063;
    _2058 = ((mad(_2027, _2017, _2035) + _2031) / _2045) - _2054;
    _2059 = ((mad(_2028, _2017, _2039) + _2032) / _2045) - _2055;
    _2066 = _renderParams.y;
    _2070 = select(or(_303, or(_200, (_2066 > 0.0f))), 1.0f, _1968);
    _2071 = _2070 * ((((_973.x * _910) + (_966.x * _909)) + (_983.x * _911)) + (_993.x * _912));
    _2072 = _2070 * ((((_973.y * _910) + (_966.y * _909)) + (_983.y * _911)) + (_993.y * _912));
    _2073 = _2070 * ((((_973.z * _910) + (_966.z * _909)) + (_983.z * _911)) + (_993.z * _912));
    _2074 = float(_1995);
    _2076 = _cavityParams.y;
    _2079 = min(max((_2076 + -1.0f), 0.0f), 2.0f);
    // [sem: expr_sat]
    _2105 = saturate(saturate(1.0f - (((_2074 * _113) / max(0.001f, _1146)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_2079 * 0.075f)) + max(0.02f, _1996)) + (saturate(_113 * 0.025f) * 0.1f)) * min(max((_113 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_2074) * 0.75f)));
    if (_109 == 64) {
      _2114 = ((saturate(_113 * 0.25f) * (_2105 + -0.39990234f)) + 0.39990234f);
    } else {
      _2114 = _2105;
    }
    _2116 = (_2079 * 16.0f) + 16.0f;
    _2122 = select((_2079 > 1.0f), 0.0f, saturate((1.0f / _2116) * (_113 - _2116)));
    _2123 = (_109 == 105);
    if (_2123) {
      _2131 = 1.0f;
      _2135 = select((_109 == 65), 0.0f, _2131);
    } else {
      if (!_1106) {
        _2131 = select((_109 == 107), 1.0f, ((_2122 + _2114) - (_2122 * _2114)));
        _2135 = select((_109 == 65), 0.0f, _2131);
      } else {
        _2135 = 0.0f;
      }
    }
    _2137 = _lightingParams.y;
    _2141 = saturate(_113 * 0.0625f);  // [sem: expr_sat]
    // [sem: expr_sat]
    _2145 = saturate(1.0f - (select((_2137 == 0.0f), 0.0f, _2135) * _2141)) * saturate(sqrt((_2059 * _2059) + (_2058 * _2058)));
    bool __defer_2134_2153 = false;
    if ((uint)_109 > (uint)50) {
      if (!or(((uint)_109 > (uint)67), (!_655))) {
        __defer_2134_2153 = true;
      } else {
        _2156 = _1997;
      }
    } else {
      if (_653) {
        __defer_2134_2153 = true;
      } else {
        _2156 = _1997;
      }
    }
    if (__defer_2134_2153) {
      _2156 = max(0.9f, _1997);
    }
    _2157 = _2156 * _2156;
    _2158 = _2157 * _2157;
    _2171 = (((_2158 * _1644) - _1644) * _1644) + 1.0f;
    _2172 = (((_2158 * _1668) - _1668) * _1668) + 1.0f;
    _2173 = (((_2158 * _1620) - _1620) * _1620) + 1.0f;
    _2174 = (((_2158 * _1596) - _1596) * _1596) + 1.0f;
    _2191 = select(_303, 1.0f, saturate((_2158 / (_2171 * _2171)) * _1644));
    _2192 = select(_303, 1.0f, saturate((_2158 / (_2172 * _2172)) * _1668));
    _2193 = select(_303, 1.0f, saturate((_2158 / (_2173 * _2173)) * _1620));
    _2194 = select(_303, 1.0f, saturate((_2158 / (_2174 * _2174)) * _1596));
    _2214 = (((((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1748, _1741, 0))).x) * saturate(_1698)) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1243, _1741, 0))).x) * saturate(_1696))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1748, _1244, 0))).x) * saturate(_1700))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1243, _1244, 0))).x) * saturate(_1702));
    _2230 = exp2(log2(saturate(max(((1.0f - _1997) * 0.75f), (1.0f - _1146)))) * 0.1f);
    _2232 = (_1997 * _1997) + 1.001f;
    _2248 = select(_303, 1.0f, saturate((_1791 * _1791) * exp2(((((_2145 * 40.0f) * ((_2230 + _2232) / (_2232 - _2230))) + 1.0f) * 0.5f) * log2(saturate(_1997 * 1.5f)))));
    if (or(((uint)((int)(_109) + (int)(-12)) < (uint)9), or((_109 == 40), (_1566 != 0)))) {
      _2262 = ((saturate(_113 * 0.005f) * (_2248 + -1.0f)) + 1.0f);
      _2263 = false;
      _2264 = max(0.25f, _2214);
    } else {
      _2262 = _2248;
      _2263 = true;
      _2264 = _2214;
    }
    _2265 = _1218 - _2056;
    _2266 = _1219 - _2057;
    if (or(_1366, and(_1168, _2263))) {
      _2279 = (31.0f - (saturate(sqrt((_2266 * _2266) + (_2265 * _2265)) * 200.0f) * 24.0f));
    } else {
      _2279 = 63.0f;
    }
    _2284 = (_1997 * 3.0f) * saturate(1.0f - (_2145 * 20.0f));
    if (_1366) {
      _2288 = max(3.0f, _2284);
    } else {
      _2288 = _2284;
    }
    _2298 = _renderParams.z;
    if (_2298 > 0.0f) {
      _2305 = saturate((_2145 * 200.0f) + 0.125f);  // [sem: expr_sat]
    } else {
      _2305 = 0.0f;  // [sem: expr_sat]
    }
    _2306 = max(max(saturate(_1740), min(0.25f, saturate(max(0.0f, (1.0f / (max(_2288, ((_2264 * _2262) * _2279)) + 1.0f)))))), _2305);
    [branch]
    if (_1106) {
      _2313 = _bufferSizeAndInvSize.x;
      _2314 = _bufferSizeAndInvSize.y;
      _2317 = (_2313 * ((_2056 * 0.5f) + _101)) + -0.5f;
      _2318 = (_2314 * (_102 - (_2057 * 0.5f))) + -0.5f;
      _2321 = (int)(floor(_2317));
      _2322 = (int)(floor(_2318));
      _2323 = (float)((int)(_2321));
      _2324 = (float)((int)(_2322));
      _2325 = _2317 - _2323;
      _2326 = _2318 - _2324;
      _2327 = 1.0f - _2325;
      _2328 = 1.0f - _2326;
      _2329 = _2328 * _2327;
      _2330 = _2328 * _2325;
      _2331 = _2327 * _2326;
      _2332 = _2326 * _2325;
      [branch]
      if (_303) {
        _2335 = _bufferSizeAndInvSize.w;
        _2338 = _bufferSizeAndInvSize.z;
        // [sem: _3__36__0__0__g_stencilPrev_gather]
        _2354 = __3__36__0__0__g_stencilPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(((_2323 + 0.5f) * _2338), ((_2324 + 0.5f) * _2335)));
        _2361 = mad(_2354.w, 16777216, mad(_2354.z, 65536, mad(_2354.y, 256, _2354.x)));
        // [sem: expr_sat]
        _2390 = saturate(((float)((bool)(and(((uint)(_2361 & 24) > (uint)23), ((_2361 & 127) != 24))))) * saturate((_2191 * _1562) * _2331));
        // [sem: expr_sat]
        _2391 = saturate(((float)((bool)(and(((uint)(_2361 & 6144) > (uint)5888), ((_2361 & 32512) != 6144))))) * saturate((_2192 * _1563) * _2332));
        // [sem: expr_sat]
        _2392 = saturate(((float)((bool)(and(((uint)(_2361 & 1572864) > (uint)1507328), ((_2361 & 8323072) != 1572864))))) * saturate((_2193 * _1564) * _2330));
        // [sem: expr_sat]
        _2393 = saturate(((float)((bool)(and(((uint)(_2361 & 402653184) > (uint)385875968), ((_2361 & 2130706432) != 402653184))))) * saturate((_2194 * _1565) * _2329));
        _2417 = max(saturate(min(max(((_1135 / ((_621 * 0.005f) + 1.0f)) + (_2145 * 500.0f)), 0.03125f), 0.5f) + _2306), saturate(1.0f - dot(float4(_2390, _2391, _2392, _2393), float4(1.0f, 1.0f, 1.0f, 1.0f))));
        _2418 = _2321;
        _2419 = _2322;
        _2420 = _2390;  // [sem: expr_sat]
        _2421 = _2391;  // [sem: expr_sat]
        _2422 = _2392;  // [sem: expr_sat]
        _2423 = _2393;  // [sem: expr_sat]
      } else {
        _2417 = (saturate((sqrt((_2057 * _2057) + (_2056 * _2056)) * 50.0f) + 0.125f) * 0.875f);
        _2418 = _2321;
        _2419 = _2322;
        _2420 = _2331;  // [sem: expr_sat]
        _2421 = _2332;  // [sem: expr_sat]
        _2422 = _2330;  // [sem: expr_sat]
        _2423 = _2329;  // [sem: expr_sat]
      }
    } else {
      _2417 = _2306;
      _2418 = _1243;
      _2419 = _1244;
      _2420 = saturate(_2191 * _1696);  // [sem: expr_sat]
      _2421 = saturate(_2192 * _1698);  // [sem: expr_sat]
      _2422 = saturate(_2193 * _1700);  // [sem: expr_sat]
      _2423 = saturate(_2194 * _1702);  // [sem: expr_sat]
    }
    _2424 = (uint)((uint)(_2419)) + (uint)(1);
    _2426 = __3__36__0__0__g_specularResultPrev.Load(int3(_2418, _2424, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2432 = ((float)((bool)(!(_1106 ^ ((half)(_2426.w) < 0.0h))))) * _2420;
    _2433 = (uint)((uint)(_2418)) + (uint)(1);
    _2434 = __3__36__0__0__g_specularResultPrev.Load(int3(_2433, _2424, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2440 = ((float)((bool)(!(_1106 ^ ((half)(_2434.w) < 0.0h))))) * _2421;
    _2441 = __3__36__0__0__g_specularResultPrev.Load(int3(_2433, _2419, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2447 = ((float)((bool)(!(_1106 ^ ((half)(_2441.w) < 0.0h))))) * _2422;
    _2448 = __3__36__0__0__g_specularResultPrev.Load(int3(_2418, _2419, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2454 = ((float)((bool)(!(_1106 ^ ((half)(_2448.w) < 0.0h))))) * _2423;
    _2523 = 1.0f / max(((_2141 * 0.000999f) + 1e-06f), dot(float4(_2432, _2440, _2447, _2454), float4(1.0f, 1.0f, 1.0f, 1.0f)));
    _2525 = -0.0f - (min(0.0f, (-0.0f - ((((_2432 * float(_2426.x)) + (_2440 * float(_2434.x))) + (_2447 * float(_2441.x))) + (_2454 * float(_2448.x))))) * _2523);
    _2527 = -0.0f - (min(0.0f, (-0.0f - ((((_2432 * float(_2426.y)) + (_2440 * float(_2434.y))) + (_2447 * float(_2441.y))) + (_2454 * float(_2448.y))))) * _2523);
    _2529 = -0.0f - (min(0.0f, (-0.0f - ((((_2432 * float(_2426.z)) + (_2440 * float(_2434.z))) + (_2447 * float(_2441.z))) + (_2454 * float(_2448.z))))) * _2523);
    _2530 = _2523 * min(0.0f, (-0.0f - ((((_2432 * float(_2426.w)) + (_2440 * float(_2434.w))) + (_2447 * float(_2441.w))) + (_2454 * float(_2448.w)))));
    _2539 = max(_2417, select(_1366, 0.0f, (saturate(max(0.0f, saturate(((1.0f - _1968) - _1976) * 2.0f))) * 0.25f)));
    if (_2066 == 0.0f) {
      _2542 = dot(float3(_2525, _2527, _2529), float3(0.212671f, 0.71516f, 0.072169f));
      _2543 = dot(float3(_2071, _2072, _2073), float3(0.212671f, 0.71516f, 0.072169f));
      _2545 = 1.0f / max(1e-06f, _2543);
      _2552 = ((min(_2542, _1802.z) / max(1e-09f, _2542)) * _1807) + saturate(1.0f - _1807);
      _2584 = max(max(max(_2539, ((_1807 * 0.5f) * saturate((((_1996 * 1000.0f) * _2145) * ((float(1.0h / ((half)(8.0h - ((half)(_1134 * 7.0h))))) * _1802.z) - _2542)) / max(1e-06f, _1802.z)))), (saturate(((_2542 - _2543) * _2145) * _2545) * 0.875f)), (saturate((_2542 - (_2543 * 4.0f)) * _2545) * 0.25f));
      _2585 = (_2552 * _2525);
      _2586 = (_2552 * _2527);
      _2587 = (_2552 * _2529);
    } else {
      _2584 = _2539;
      _2585 = _2525;
      _2586 = _2527;
      _2587 = _2529;
    }
    _2590 = _temporalReprojectionParams.w;
    _2592 = _environmentLightingHistory[1].w;
    _2595 = saturate(max(min(0.875f, _2584), (_2592 + _2590)));  // [sem: expr_sat]
    _2596 = _2585 * _1872;
    _2597 = _2586 * _1872;
    _2598 = _2587 * _1872;
    _2611 = ((max(0.001f, _1976) + _2530) * _2595) - _2530;
    _2621 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2595 * (_2071 - _2596)) + _2596))));
    _2622 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2595 * (_2072 - _2597)) + _2597))));
    _2623 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2595 * (_2073 - _2598)) + _2598))));
    __3__38__0__1__g_specularResultUAV[int2(_91, _93)] = float4((half)(half(_2621)), (half)(half(_2622)), (half)(half(_2623)), (half)(half(select(_1106, (-0.0f - _2611), _2611))));
    __3__38__0__1__g_specularSampleCountUAV[int2(_91, _93)] = saturate((_2264 * 0.984375f) + 0.015625f);
    _2635 = select(_1106, 0.0f, _2611);
    _2640 = float(half(lerp(_2635, 1.0f, _1996)));
    _2641 = (_199 == 64);
    _2643 = ((int)(uint)(_178)) ^ 1;
    if ((_2643 & ((int)(uint)(_2641))) == 0) {
      _2659 = saturate(exp2((_2640 * _2640) * (_113 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _2649 = _cavityParams.z;
      _2659 = select((_2649 > 0.0f), 0.0f, 1.0f);  // [sem: expr_sat]
    }
    _2661 = _cavityParams.x;
    _2662 = (_2661 == 0.0f);
    _2663 = select(_2662, 1.0f, _2659);
    if (_2641) {
      _2669 = (_2663 * _1965);
      _2670 = (_2663 * _1966);
      _2671 = (_2663 * _1967);
    } else {
      _2669 = _1965;
      _2670 = _1966;
      _2671 = _1967;
    }
    // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
    _2676 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1146), (1.0f - _2640)), 0.0f);
    _2687 = select(or(_2641, _1106), 1.0f, _2663) * _1871;
    if ((uint)_1365 > (uint)16) {
      if (and((_109 != 7), (!or((_109 == 6), or((_199 == 106), or(((uint)((int)(_109) + (int)(-27)) < (uint)2), or((_109 == 26), or(_1106, _2123)))))))) {
        _2718 = exp2(log2(_2635) * (saturate(_113 * 0.03125f) + 1.0f));
        _2720 = _viewPos.x;
        _2721 = _viewPos.y;
        _2722 = _viewPos.z;
        _2727 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_101, _102), 0.0f);  // [sem: _3__36__0__0__g_puddleMask_sampleLod]
        bool __branch_chain_2712;
        if (or((_109 == 15), or((_199 == 12), ((_107.x & 124) == 16)))) {
          _2746 = false;
          _2747 = true;
          __branch_chain_2712 = true;
        } else {
          if (!((uint)_109 > (uint)10)) {
            _2746 = true;
            _2747 = _2123;
            __branch_chain_2712 = true;
          } else {
            if ((uint)_109 < (uint)20) {
              _2746 = false;
              _2747 = _2123;
              __branch_chain_2712 = true;
            } else {
              if (!(_109 == 97)) {
                _2746 = (_109 != 107);
                _2747 = _2123;
                __branch_chain_2712 = true;
              } else {
                _2944 = _1949;
                _2945 = _1996;
                _2946 = _1939;
                _2947 = _1940;
                _2948 = _1941;
                __branch_chain_2712 = false;
              }
            }
          }
        }
        if (__branch_chain_2712) {
          if (_2727.w < 1.0f) {
            _2751 = _weatherCheckFlag;
            if ((_2751 & 5) == 5) {
              if (_2727.y < 1.0f) {
                _2757 = (_109 == 36);
                if (!_2757) {
                  _2760 = _climateTextureSize.x;
                  _2761 = _climateTextureSize.y;
                  _2767 = _climateTextureOnePixelMeter.x;
                  _2768 = _climateTextureOnePixelMeter.y;
                  // [sem: _3__36__0__0__g_climateSandTex_sampleLod]
                  _2779 = __3__36__0__0__g_climateSandTex.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_2760) >> 1))) + ((_2720 + _1100) / _2767)) / ((float)((int)(_2760)))), (1.0f - ((((float)((int)((int)(_2761) >> 1))) + ((_2722 + _1102) / _2768)) / ((float)((int)(_2761)))))), 0.0f);
                  _2785 = _2779.x;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2786 = _2779.y;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2787 = _2779.z;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2788 = _2779.w;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                } else {
                  _2785 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2786 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2787 = 0.1f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2788 = 0.5f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                }
                _2790 = _paramGlobalSand.x;
                _2792 = _paramGlobalSand.y;
                _2795 = 1.0f - saturate(((_2721 + _1101) - _2790) / _2792);
                if (!(_2795 <= 0.0f)) {
                  _2798 = saturate(_2718);  // [sem: _2718_sat]
                  _2811 = ((_2786 * 0.33951f) + (_2785 * 0.61312f)) + (_2787 * 0.04737f);
                  _2812 = ((_2786 * 0.91636f) + (_2785 * 0.0702f)) + (_2787 * 0.01345f);
                  _2813 = ((_2786 * 0.10958f) + (_2785 * 0.02062f)) + (_2787 * 0.8698f);
                  _2818 = select(_2747, 1.0f, ((float)((bool)(saturate(dot(float3(_711, _712, _713), float3(0.0f, 1.0f, 0.0f))) > 0.5f))));
                  _2820 = _enableSandAO;
                  bool __defer_2797_2853 = false;
                  if (_2820 == 1) {
                    _2823 = 1.0f - _2727.x;  // [sem: _3__36__0__0__g_puddleMask_sampleLod_derived]
                    if (_2757) {
                      _2854 = ((((_2823 * 10.0f) * _2788) * _2795) * _2798);
                      __defer_2797_2853 = true;
                    } else {
                      _2834 = saturate(_2788 + -0.5f);  // [sem: expr_sat]
                      _2857 = _2811;
                      _2858 = _2812;
                      _2859 = _2813;
                      // [sem: _2854_sat]
                      _2860 = ((((_2834 * 2.0f) * max((_2818 * _2727.x), min((_2798 * ((_2727.x * 7.0f) + 3.0f)), (_2834 * 40.0f)))) + (((_2823 * 10.0f) * _2798) * saturate((0.5f - _2788) * 2.0f))) * _2795);
                    }
                  } else {
                    _2852 = ((_2795 * _2788) * _2727.x) * _2818;
                    if (_2757) {
                      _2854 = _2852;
                      __defer_2797_2853 = true;
                    } else {
                      _2857 = _2811;
                      _2858 = _2812;
                      _2859 = _2813;
                      _2860 = _2852;  // [sem: _2854_sat]
                    }
                  }
                  if (__defer_2797_2853) {
                    _2857 = _2811;
                    _2858 = _2812;
                    _2859 = _2813;
                    _2860 = saturate(_2854);  // [sem: _2854_sat]
                  }
                } else {
                  _2857 = 0.0f;
                  _2858 = 0.0f;
                  _2859 = 0.0f;
                  _2860 = 0.0f;  // [sem: _2854_sat]
                }
                _2864 = ((1.0f - _2727.w) * (1.0f - _2727.y)) * _2860;
                _2865 = (_2864 > 0.0001f);
                if (_2865) {
                  if (_2747) {
                    _2868 = saturate(_2864);  // [sem: _2864_sat]
                    _2895 = (((sqrt(_2857 * _1939) - _1939) * _2868) + _1939);
                    _2896 = (((sqrt(_2858 * _1940) - _1940) * _2868) + _1940);
                    _2897 = (((sqrt(_2859 * _1941) - _1941) * _2868) + _1941);
                  } else {
                    _2895 = ((_2864 * (_2857 - _1939)) + _1939);
                    _2896 = ((_2864 * (_2858 - _1940)) + _1940);
                    _2897 = ((_2864 * (_2859 - _1941)) + _1941);
                  }
                } else {
                  _2895 = _1939;
                  _2896 = _1940;
                  _2897 = _1941;
                }
                if (and(_2757, _2865)) {
                  if (_2747) {
                    _2912 = (((sqrt(_1996 * 0.25f) - _1996) * saturate(_2864)) + _1996);
                    _2913 = _2895;
                    _2914 = _2896;
                    _2915 = _2897;
                  } else {
                    _2912 = ((_2864 * (0.25f - _1996)) + _1996);
                    _2913 = _2895;
                    _2914 = _2896;
                    _2915 = _2897;
                  }
                } else {
                  _2912 = _1996;
                  _2913 = _2895;
                  _2914 = _2896;
                  _2915 = _2897;
                }
              } else {
                _2912 = _1996;
                _2913 = _1939;
                _2914 = _1940;
                _2915 = _1941;
              }
              _2916 = saturate(_2913);  // [sem: _2913_sat]
              _2917 = saturate(_2914);  // [sem: _2914_sat]
              _2918 = saturate(_2915);  // [sem: _2915_sat]
              _2923 = (_2912 * (1.0f - _2718)) + _2718;
              _2926 = ((_2912 - _2923) * _2727.y) + _2923;
              _2933 = (((_2718 * _2718) * _2727.z) * ((float)((bool)(_2746)))) * saturate(dot(float3(_711, _712, _713), float3(0.0f, 1.0f, 0.0f)));
              _2934 = _2933 * -0.5f;
              _2944 = (_1949 - (_2718 * _1949));
              _2945 = (_2926 - (_2933 * _2926));
              _2946 = ((_2934 * _2916) + _2916);
              _2947 = ((_2934 * _2917) + _2917);
              _2948 = ((_2934 * _2918) + _2918);
            } else {
              _2944 = _1949;
              _2945 = _1996;
              _2946 = _1939;
              _2947 = _1940;
              _2948 = _1941;
            }
          } else {
            _2944 = _1949;
            _2945 = _1996;
            _2946 = _1939;
            _2947 = _1940;
            _2948 = _1941;
          }
        }
        _2955 = (half)(half(_2944));
        _2956 = (half)(half(_2945));
        _2957 = (half)(half(_2946));
        _2958 = (half)(half(_2947));
        _2959 = (half)(half(_2948));
        _2960 = _2718;
      } else {
        _2955 = _1133;
        _2956 = _1134;
        _2957 = _1136;
        _2958 = _1137;
        _2959 = _1138;
        _2960 = _2635;
      }
    } else {
      _2955 = _1133;
      _2956 = _1134;
      _2957 = _1136;
      _2958 = _1137;
      _2959 = _1138;
      _2960 = _2635;
    }
    _2962 = __3__36__0__0__g_sceneShadowColor.Load(int3(_91, _93, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    _2966 = float(_2962.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _2967 = float(_2962.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _2968 = float(_2962.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    [branch]
    if (_1106) {
      _2971 = __3__36__0__0__g_sceneNormal.Load(int3(_91, _93, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      _2987 = min(1.0f, ((((float)((uint)((uint)(_2971.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _2988 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2971.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _2989 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2971.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _2991 = rsqrt(dot(float3(_2987, _2988, _2989), float3(_2987, _2988, _2989)));  // [sem: invLength]
      _2999 = (half)(half(_2991 * _2987));
      _3000 = (half)(half(_2991 * _2988));
      _3001 = (half)(half(_2991 * _2989));
    } else {
      _2999 = _275;
      _3000 = _276;
      _3001 = _277;
    }
    _3003 = _sunDirection.y;
    _3004 = (_3003 > 0.0f);
    bool __branch_chain_2998;
    if (_3004) {
      __branch_chain_2998 = true;
    } else {
      _3007 = _moonDirection.y;
      if (_3003 > _3007) {
        __branch_chain_2998 = true;
      } else {
        __branch_chain_2998 = false;
      }
    }
    if (__branch_chain_2998) {
      _3010 = _sunDirection.x;
      _3011 = _sunDirection.z;
      _3016 = _3010;
      _3017 = _3003;
      _3018 = _3011;
    } else {
      _3013 = _moonDirection.x;
      _3014 = _moonDirection.z;
      _3016 = _3013;
      _3017 = _3007;
      _3018 = _3014;
    }
    bool __defer_3015_3023 = false;
    if (_3004) {
      __defer_3015_3023 = true;
    } else {
      _3021 = _moonDirection.y;
      if (_3003 > _3021) {
        __defer_3015_3023 = true;
      } else {
        _3059 = _precomputedAmbient7.w;
        _3061 = _underwaterLightExtinction;
        if (!(_3061 == 0.0f)) {
          _3065 = _atmosphereSeaBaseline;
          _3067 = _viewPos.y;
          _3068 = _underwaterExtinctionStartDepth;
          _3071 = _underwaterExtinctionEndDepth;
          _3076 = saturate(((_3065 - _3068) - _3067) / (_3071 - _3068));  // [sem: expr_sat]
        } else {
          _3076 = 0.0f;  // [sem: expr_sat]
        }
        _3078 = _underwatertExtinctionScale.x;
        _3083 = _exposure0.x;
        _3085 = _inverseExposureBoostMax;
        _3091 = _moonDirection.x;
        _3092 = _moonDirection.z;
        _3093 = _sunDirection.x;
        _3094 = _sunDirection.z;
        _3100 = ((exp2(((-0.0f - ((_3061 * _3076) * _3078)) / min(_3085, max(1.0f, _3083))) * 1.442695f) * _3059) * (0.5f - (dot(float3(_3093, _3003, _3094), float3(_3091, _3021, _3092)) * 0.5f)));
      }
    }
    if (__defer_3015_3023) {
      _3025 = _precomputedAmbient7.y;
      _3027 = _underwaterLightExtinction;
      if (!(_3027 == 0.0f)) {
        _3031 = _atmosphereSeaBaseline;
        _3033 = _viewPos.y;
        _3034 = _underwaterExtinctionStartDepth;
        _3037 = _underwaterExtinctionEndDepth;
        _3042 = saturate(((_3031 - _3034) - _3033) / (_3037 - _3034));  // [sem: expr_sat]
      } else {
        _3042 = 0.0f;  // [sem: expr_sat]
      }
      _3044 = _underwatertExtinctionScale.x;
      _3049 = _exposure0.x;
      _3051 = _inverseExposureBoostMax;
      _3100 = (exp2(((-0.0f - ((_3027 * _3042) * _3044)) / min(_3051, max(1.0f, _3049))) * 1.442695f) * _3025);
    }
    _3102 = _earthRadius;
    _3104 = _viewPos.x;
    _3105 = _viewPos.y;
    _3106 = _viewPos.z;
    _3107 = _3104 + _1100;
    _3109 = (_3102 + _1101) + _3105;
    _3110 = _3106 + _1102;
    _3116 = sqrt(((_3107 * _3107) + (_3109 * _3109)) + (_3110 * _3110));
    _3121 = dot(float3((_3107 / _3116), (_3109 / _3116), (_3110 / _3116)), float3(_3016, _3017, _3018));
    _3123 = _atmosphereThickness;
    _3127 = min(max(((_3116 - _3102) / _3123), 16.0f), (_3123 + -16.0f));
    _3135 = max(_3127, 0.0f);
    _3142 = (-0.0f - sqrt((_3135 + (_3102 * 2.0f)) * _3135)) / (_3135 + _3102);
    if (_3121 > _3142) {
      _3165 = ((exp2(log2(saturate((_3121 - _3142) / (1.0f - _3142))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _3165 = ((exp2(log2(saturate((_3142 - _3121) / (_3142 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
    _3169 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_3127 + -16.0f) / (_3123 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _3165), 0.0f);
    _3173 = _rayleighScatteringColor;
    _3186 = _mieAerosolDensity;
    _3187 = _mieAerosolAbsorption;
    _3191 = ((_3169.y * 2e-05f) * _3186) * (_3187 + 1.0f);
    _3193 = _ozoneRatio;
    _3209 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_3173)) >> 16) & 255)))) * 1.9607843e-07f) + (_3193 * 2.0556001e-06f)) * _3169.x) + _3191) * -1.442695f);
    _3210 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_3173)) >> 8) & 255)))) * 1.9607843e-07f) + (_3193 * 4.9788005e-06f)) * _3169.x) + _3191) * -1.442695f);
    _3211 = exp2(((((_3193 * 2.1360002e-07f) + (((float)((uint)((uint)(_3173 & 255)))) * 1.9607843e-07f)) * _3169.x) + _3191) * -1.442695f);
    _3227 = sqrt(_2001);
    _3229 = _cloudAltitude;
    _3235 = (_3229 - (max(((_3227 * _3227) + -400000.0f), 0.0f) * 1e-06f)) - _3105;
    _3243 = _cloudThickness;
    _3247 = (_3243 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_3017 > 0.0f))) - (int)((int)(uint)((int)(_3017 < 0.0f)))))) * 0.5f))) + _3235;
    if (_1101 < _3235) {
      _3250 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3016, _3017, _3018));
      _3256 = select((abs(_3250) < 1e-08f), 1e+08f, ((_3247 - dot(float3(0.0f, 1.0f, 0.0f), float3(_1100, _1101, _1102))) / _3250));
      _3262 = ((_3256 * _3016) + _1100);
      _3263 = _3247;
      _3264 = ((_3256 * _3018) + _1102);
    } else {
      _3262 = _1100;
      _3263 = _1101;
      _3264 = _1102;
    }
    _3275 = _cloudScatteringCoefficient;
    _3276 = _distanceScale;
    _3284 = saturate(abs(_3017) * 4.0f);  // [sem: expr_sat]
    _3286 = (_3284 * _3284) * exp2(((_3276 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_3262 * 5e-05f) + 0.5f), ((_3263 - _3235) / _3243), ((_3264 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_3275 / _3276));
    _3293 = ((1.0f - _3286) * saturate(((_1101 - _3243) - _3235) * 0.1f)) + _3286;
    _3294 = _3293 * (((_3210 * 0.33951f) + (_3209 * 0.61312f)) + (_3211 * 0.04737f));
    _3295 = _3293 * (((_3210 * 0.91636f) + (_3209 * 0.0702f)) + (_3211 * 0.01345f));
    _3296 = _3293 * (((_3210 * 0.10958f) + (_3209 * 0.02062f)) + (_3211 * 0.8698f));
    _3313 = _lightingParams.x;
    if (!(_607) || !(or(((uint)_109 < (uint)20), (_109 == 107)))) {
      _3321 = (_109 == 20);
    } else {
      _3321 = true;
    }
    if (_109 == 19) {
      _3330 = true;
      _3333 = _3330;
      _3334 = (_109 == 106);
    } else {
      _3324 = (_109 == 107);
      if (!or((_199 == 26), or(_2123, (_109 == 28)))) {
        _3330 = _3324;
        _3333 = _3330;
        _3334 = (_109 == 106);
      } else {
        _3333 = _3324;
        _3334 = true;
      }
    }
    _3335 = float(_2999);
    _3336 = float(_3000);
    _3337 = float(_3001);
    if (_109 == 97) {
      _3348 = ((int)((uint)((uint)((int)(min16uint)((int)(((int)(((uint16_t)(__3__36__0__0__g_sceneDecalMask.Load(int3(_91, _93, 0)))).x)) & 2)))) >> 1) + (int)(97));
    } else {
      _3348 = _109;
    }
    _3351 = (_3348 == 40);
    _3355 = float(saturate(_197));
    _3356 = _3355 * _3355;
    _3357 = _3356 * _3356;
    _3358 = _3357 * _3357;
    _3360 = _bufferSizeAndInvSize.z;
    _3361 = _bufferSizeAndInvSize.w;
    _3369 = ((_3358 * _3358) * select(or(or(_303, or(_3333, _3334)), _3351), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_3360 * _96), (_3361 * _97)), 0.0f))).y);
    _3374 = _3335 - (_3369 * _3335);
    _3375 = (_3369 * (1.0f - _3336)) + _3336;
    _3376 = _3337 - (_3369 * _3337);
    _3378 = rsqrt(dot(float3(_3374, _3375, _3376), float3(_3374, _3375, _3376)));  // [sem: invLength]
    _3379 = _3374 * _3378;
    _3380 = _3375 * _3378;
    _3381 = _3376 * _3378;
    bool __branch_chain_3347;
    if (_3004) {
      __branch_chain_3347 = true;
    } else {
      _3384 = _moonDirection.y;
      if (_3003 > _3384) {
        __branch_chain_3347 = true;
      } else {
        __branch_chain_3347 = false;
      }
    }
    if (__branch_chain_3347) {
      _3387 = _sunDirection.x;
      _3388 = _sunDirection.z;
      _3393 = _3387;
      _3394 = _3003;
      _3395 = _3388;
    } else {
      _3390 = _moonDirection.x;
      _3391 = _moonDirection.z;
      _3393 = _3390;
      _3394 = _3384;
      _3395 = _3391;
    }
    _3396 = _3313 * _3100;
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The game converts the direct beam's transmittance to working space a second time
    //              here: _3294/_3295/_3296 are already the working-space result of that same matrix
    //              applied to the exp2 transmittance triple, scaled by the cloud blend. The matrix
    //              has unit row sums, so applying it twice preserves luminance and only desaturates,
    //              most visibly at low sun where the beam is strongly tinted. On uses the single
    //              conversion so low-sun light keeps the colour of the sky it arrives through.
    _3397 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_3294 * _3396) : ((((_3294 * 0.61312f) + (_3295 * 0.33951f)) + (_3296 * 0.04737f)) * _3396);
    _3398 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_3295 * _3396) : ((((_3294 * 0.0702f) + (_3295 * 0.91636f)) + (_3296 * 0.01345f)) * _3396);
    _3399 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_3296 * _3396) : ((((_3294 * 0.02062f) + (_3295 * 0.10958f)) + (_3296 * 0.8698f)) * _3396);
    // RenoDX: <<< [Patch: DirectLightMatrixFix]
    _3400 = _3393 - _1139;
    _3401 = _3394 - _1141;
    _3402 = _3395 - _1143;
    _3404 = rsqrt(dot(float3(_3400, _3401, _3402), float3(_3400, _3401, _3402)));  // [sem: invLength]
    _3405 = _3404 * _3400;
    _3406 = _3404 * _3401;
    _3407 = _3404 * _3402;
    _3408 = dot(float3(_3335, _3336, _3337), float3(_3393, _3394, _3395));
    _3409 = dot(float3(_3379, _3380, _3381), float3(_3393, _3394, _3395));
    _3411 = saturate(dot(float3(_3379, _3380, _3381), float3(_1140, _1142, _1144)));  // [sem: expr_sat]
    _3413 = saturate(dot(float3(_3379, _3380, _3381), float3(_3405, _3406, _3407)));  // [sem: expr_sat]
    _3416 = saturate(dot(float3(_3393, _3394, _3395), float3(_3405, _3406, _3407)));  // [sem: expr_sat]
    _3418 = float(max(0.010002136h, _2956));
    _3419 = saturate(_3408);  // [sem: _3408_sat]
    _3420 = _3418 * _3418;
    _3421 = _3420 * _3420;
    _3422 = 1.0f - _3421;
    _3423 = 1.0f - _3416;
    _3424 = _3423 * _3423;
    _3427 = ((_3424 * _3424) * _3423) + _3416;
    _3428 = 1.0f - _3419;
    _3429 = _3428 * _3428;
    _3434 = 1.0f - _3411;
    _3435 = _3434 * _3434;
    // [sem: expr_sat]
    _3463 = saturate((_3419 * 0.31830987f) * ((((((1.0f - ((_3429 * _3429) * (_3428 * 0.75f))) * (1.0f - ((_3435 * _3435) * (_3434 * 0.75f)))) - _3427) * saturate((_3422 * 2.2f) + -0.5f)) + _3427) + ((exp2(-0.0f - (max(((_3422 * 73.2f) + -21.2f), 8.9f) * sqrt(_3413))) * _3416) * ((((_3422 * 34.5f) + -59.0f) * _3422) + 24.5f))));
    _3464 = _3348 & 126;
    bool __branch_chain_3392;
    if (or((_3348 == 98), (_3464 == 96))) {
      _3475 = true;
      __branch_chain_3392 = true;
    } else {
      if ((uint)((int)(_3348) + (int)(-105)) < (uint)2) {
        _3475 = _177;
        __branch_chain_3392 = true;
      } else {
        if (!((uint)((int)(_3348) + (int)(-11)) < (uint)9)) {
          _3475 = false;
          __branch_chain_3392 = true;
        } else {
          __branch_chain_3392 = false;
        }
      }
    }
    if (__branch_chain_3392) {
      if (or((_3348 == 65), or((_3348 == 107), _3475))) {
        _3483 = 0.0f;
      } else {
        _3483 = float(_2955);
      }
    } else {
      _3483 = 0.0f;
    }
    _3485 = ((_3348 & 123) == 51);
    _3486 = float(_2957);
    _3487 = float(_2958);
    _3488 = float(_2959);
    if (_3485) {
      _3495 = saturate(((_3487 + _3486) + _3488) * 1.2f);  // [sem: expr_sat]
    } else {
      _3495 = 1.0f;  // [sem: expr_sat]
    }
    _3501 = (0.7f / min(max(max(max(_3486, _3487), _3488), 0.01f), 0.7f)) * _3495;
    _3511 = (((_3501 * _3486) + -0.04f) * _3483) + 0.04f;
    _3512 = (((_3501 * _3487) + -0.04f) * _3483) + 0.04f;
    _3513 = (((_3501 * _3488) + -0.04f) * _3483) + 0.04f;
    _3514 = float(_2956);
    _3515 = (_3464 == 64);
    _3518 = ((((int)(uint)(_3515)) & _2643) == 0);
    if (_3518) {
      _3530 = saturate(exp2((_3514 * _3514) * (_113 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3520 = _cavityParams.z;
      _3530 = select((_3520 > 0.0f), 0.0f, 1.0f);  // [sem: expr_sat]
    }
    _3531 = select(_2662, 1.0f, _3530);
    if (_3515) {
      _3537 = (_3531 * _3511);
      _3538 = (_3531 * _3512);
      _3539 = (_3531 * _3513);
    } else {
      _3537 = _3511;
      _3538 = _3512;
      _3539 = _3513;
    }
    _3542 = saturate(1.0f - saturate(dot(float3(_1140, _1142, _1144), float3(_3405, _3406, _3407))));  // [sem: expr_sat]
    _3543 = _3542 * _3542;
    _3545 = (_3543 * _3543) * _3542;
    _3548 = _3545 * saturate(_3538 * 50.0f);
    _3549 = 1.0f - _3545;
    if (!_303) {
      _3557 = saturate(_3409);  // [sem: _3409_sat]
      _3558 = 1.0f - _3420;
      _3570 = (((_3421 * _3413) - _3413) * _3413) + 1.0f;
      _3574 = (_3421 / ((_3570 * _3570) * 3.1415927f)) * (0.5f / ((((_3558 * _3411) + _3420) * _3409) + (((_3558 * _3409) + _3420) * _3411)));
      _3588 = ((_3557 * _2966) * max((_3574 * ((_3549 * _3537) + _3548)), 0.0f));
      _3589 = ((_3557 * _2967) * max((_3574 * ((_3549 * _3538) + _3548)), 0.0f));
      _3590 = ((_3557 * _2968) * max((_3574 * ((_3549 * _3539) + _3548)), 0.0f));
    } else {
      _3588 = 0.0f;
      _3589 = 0.0f;
      _3590 = 0.0f;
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
          float3(_3393, _3394, _3395),
          float3(_3335, _3336, _3337),
          _3408,
          float3(_3486, _3487, _3488),
          float3(_2966, _2967, _2968),
          float3(_3397, _3398, _3399),
          FOLIAGE_TRANSMISSION_THICKNESS);
      _rndx_foliageTransR = _rndx_ftResult.transmission.x;
      _rndx_foliageTransG = _rndx_ftResult.transmission.y;
      _rndx_foliageTransB = _rndx_ftResult.transmission.z;
      if (_rndx_ftResult.diffuseScale > 0.0f) {
        _3463 *= _rndx_ftResult.diffuseScale;
      } else {
        float _rndx_wrap = 0.25f * (1.0f - FOLIAGE_TRANSMISSION_THICKNESS);
        _3463 = max(0.0f, (_3408 + _rndx_wrap) / (1.0f + _rndx_wrap)) * 0.31830987334251404f * 0.75f;
      }
    }
    // RenoDX: <<< [Patch: FoliageTransmission]
    if (or(_3321, (_3464 == 6))) {
      _3599 = ((max(0.0f, (0.3f - _3408)) * 0.23190688f) + _3463);
    } else {
      _3599 = _3463;
    }
    if (_3351) {
      _3606 = max(0.0f, (0.3f - _3408)) * 0.23190688f;
      _3614 = ((_3606 + _3599) * _2966);
      _3615 = ((_3606 + _3599) * _2967);
      _3616 = ((_3606 + _3599) * _2968);
    } else {
      _3614 = (_2966 * _3599);
      _3615 = (_2967 * _3599);
      _3616 = (_2968 * _3599);
    }
    _3620 = (_3614 * _3397) + (_1929 * _1871);
    _3621 = (_3615 * _3398) + (_1930 * _1871);
    _3622 = (_3616 * _3399) + (_1931 * _1871);
    // RenoDX: >>> [Patch: FoliageTransmission] [Version: 1.16.00]
    // Description: Adds the gated foliage transmission accumulated above to the three clean-decompile direct-diffuse outputs after all native component equations have completed. With the feature disabled the accumulators are zero, so this insertion is exactly neutral.
    _3620 += _rndx_foliageTransR;
    _3621 += _rndx_foliageTransG;
    _3622 += _rndx_foliageTransB;
    // RenoDX: <<< [Patch: FoliageTransmission]
    _3624 = _frameNumber.x;
    _3625 = (uint)((uint)(_3624)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_3625)) + (uint)((uint)(_91)))) | (int)((int)((uint)((uint)(_3625)) + (uint)((uint)(_93))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_91) >> 5), ((int)(_93) >> 5))] = float4((half)(half(_3620)), (half)(half(_3621)), (half)(half(_3622)), 1.0f);
    }
    _3640 = ((uint)(_3348 & 24) > (uint)23);
    if (_3518) {
      _3657 = saturate(exp2((_3514 * _3514) * (_113 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3647 = _cavityParams.z;
      _3657 = select((_3647 > 0.0f), select(_178, 0.0f, _1132), 1.0f);  // [sem: expr_sat]
    }
    _3659 = _cavityParams.x;
    _3664 = _underwaterLightExtinction;
    if (!(_3664 == 0.0f)) {
      _3668 = _atmosphereSeaBaseline;
      _3670 = _viewPos.y;
      _3671 = _underwaterExtinctionStartDepth;
      _3674 = _underwaterExtinctionEndDepth;
      _3680 = (-0.0f - saturate(((_3668 - _3671) - _3670) / (_3674 - _3671)));
    } else {
      _3680 = -0.0f;
    }
    _3682 = _underwatertExtinctionScale.x;
    _3686 = _exposure0.x;
    _3688 = _inverseExposureBoostMax;
    _3692 = exp2((((_3680 * _3664) * _3682) / min(_3688, max(1.0f, _3686))) * 1.442695f);
    _3708 = select(_3515, 1.0f, (select((_3659 == 0.0f), 1.0f, _3657) * select(and(_177, _3640), (1.0f - _1132), 1.0f)));
    _3712 = min(60000.0f, ((((((_2676.x * _2669) + _2676.y) * _2621) * _2687) - min(0.0f, (-0.0f - ((_3397 * _3588) * _3692)))) * _3708));
    _3713 = min(60000.0f, ((((((_2676.x * _2670) + _2676.y) * _2622) * _2687) - min(0.0f, (-0.0f - ((_3398 * _3589) * _3692)))) * _3708));
    _3714 = min(60000.0f, ((((((_2676.x * _2671) + _2676.y) * _2623) * _2687) - min(0.0f, (-0.0f - ((_3399 * _3590) * _3692)))) * _3708));
    _3716 = _renderParams.x;
    _3717 = 1.0f - _3716;
    _3727 = float(half((_3716 * _3486) + _3717));
    _3728 = float(half((_3716 * _3487) + _3717));
    _3729 = float(half((_3716 * _3488) + _3717));
    if (_3485) {
      _3736 = saturate(((_3727 + _3728) + _3729) * 1.2f);  // [sem: expr_sat]
    } else {
      _3736 = 1.0f;  // [sem: expr_sat]
    }
    _3737 = float(_2955);
    _3743 = (0.7f / min(max(max(max(_3727, _3728), _3729), 0.01f), 0.7f)) * _3736;
    _3750 = ((_3743 * _3727) + -0.04f) * _3737;
    _3751 = ((_3743 * _3728) + -0.04f) * _3737;
    _3752 = ((_3743 * _3729) + -0.04f) * _3737;
    _3753 = _3750 + 0.04f;
    _3754 = _3751 + 0.04f;
    _3755 = _3752 + 0.04f;
    _3759 = (_3753 * _2676.x) + _2676.y;
    _3760 = (_3754 * _2676.x) + _2676.y;
    _3761 = (_3755 * _2676.x) + _2676.y;
    _3763 = (1.0f - _2676.y) - _2676.x;
    _3770 = ((0.96f - _3750) * 0.04761905f) + _3753;
    _3771 = ((0.96f - _3751) * 0.04761905f) + _3754;
    _3772 = ((0.96f - _3752) * 0.04761905f) + _3755;
    _3789 = saturate(1.0f - _2960);  // [sem: expr_sat]
    _3790 = (((_3759 * _3770) / (1.0f - (_3770 * _3763))) * _3763) * _3789;
    _3791 = (((_3760 * _3771) / (1.0f - (_3771 * _3763))) * _3763) * _3789;
    _3792 = (((_3761 * _3772) / (1.0f - (_3772 * _3763))) * _3763) * _3789;
    _3803 = float(1.0h - _2955);
    _3813 = half(((_3727 * _3803) * saturate((1.0f - _3790) - _3759)) + _3790);
    _3814 = half(((_3728 * _3803) * saturate((1.0f - _3791) - _3760)) + _3791);
    _3815 = half(((_3729 * _3803) * saturate((1.0f - _3792) - _3761)) + _3792);
    _3817 = _renderParams2.x;
    if (and(_3515, (_3817 == 0.0f))) {
      _3831 = true;
      _3832 = (half)(exp2((half)((half)(log2(_3813)) * 0.5h)));
      _3833 = (half)(exp2((half)((half)(log2(_3814)) * 0.5h)));
      _3834 = (half)(exp2((half)((half)(log2(_3815)) * 0.5h)));
    } else {
      _3831 = false;
      _3832 = _3813;
      _3833 = _3814;
      _3834 = _3815;
    }
    _3835 = float(_3832);
    _3836 = float(_3833);
    _3837 = float(_3834);
    _3838 = _3835 * _3620;
    _3839 = _3836 * _3621;
    _3840 = _3837 * _3622;
    _3850 = (_3838 * select(_3831, _3835, 1.0f)) + (_3712 * _3737);
    _3851 = (_3839 * select(_3831, _3836, 1.0f)) + (_3713 * _3737);
    _3852 = (_3840 * select(_3831, _3837, 1.0f)) + (_3714 * _3737);
    if (!or(or(or(_121, _123), _125), _127)) {
      _3854 = QuadReadLaneAt(_3850, 0);
      _3855 = QuadReadLaneAt(_3851, 0);
      _3856 = QuadReadLaneAt(_3852, 0);
      _3857 = QuadReadLaneAt(_3850, 1);
      _3858 = QuadReadLaneAt(_3851, 1);
      _3859 = QuadReadLaneAt(_3852, 1);
      _3863 = QuadReadLaneAt(_3850, 2);
      _3864 = QuadReadLaneAt(_3851, 2);
      _3865 = QuadReadLaneAt(_3852, 2);
      _3869 = QuadReadLaneAt(_3850, 3);
      _3870 = QuadReadLaneAt(_3851, 3);
      _3871 = QuadReadLaneAt(_3852, 3);
      _3879 = ((((_3857 + _3854) + _3863) + _3869) * 0.25f);
      _3880 = ((((_3858 + _3855) + _3864) + _3870) * 0.25f);
      _3881 = ((((_3859 + _3856) + _3865) + _3871) * 0.25f);
    } else {
      _3879 = _3850;
      _3880 = _3851;
      _3881 = _3852;
    }
    [branch]
    if ((((int)(_91) | (int)(_93)) & 1) == 0) {
      _3886 = dot(float3(_3879, _3880, _3881), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_91) >> 1), ((int)(_93) >> 1))] = float4(min(60000.0f, _3879), min(60000.0f, _3880), min(60000.0f, _3881), min(60000.0f, select((_1730 != 0), (-0.0f - _3886), _3886)));
    }
    if (_3640) {
      _3907 = and((_2955 == 0.0h), and(and((_3832 < 0.010002136h), (_3833 < 0.010002136h)), (_3834 < 0.010002136h)));
    } else {
      _3907 = false;
    }
    _3908 = (_3348 == 96);
    bool __defer_3906_3916 = false;
    if ((or(_3640, or(_3908, _3515))) || ((!(or(_3640, or(_3908, _3515)))) && (and((_113 <= 10.0f), ((uint)((int)(_3348) + (int)(-97)) < (uint)2))))) {
      __defer_3906_3916 = true;
    } else {
      _3948 = (_3838 + _3712);
      _3949 = (_3839 + _3713);
      _3950 = (_3840 + _3714);
    }
    if (__defer_3906_3916) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_91, _93)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3712)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3713)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3714)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _2635)))))));
      _3935 = _enableSpecularBlur;
      if (or(_3908, or(_3515, (_3935 != 0)))) {
        _3948 = (_3838 + _3712);
        _3949 = (_3839 + _3713);
        _3950 = (_3840 + _3714);
      } else {
        _3948 = _3838;
        _3949 = _3839;
        _3950 = _3840;
      }
    }
    _3951 = min(60000.0f, _3948);
    _3952 = min(60000.0f, _3949);
    _3953 = min(60000.0f, _3950);
    if (!_118) {
      [branch]
      if (_3907) {
        _3958 = __3__38__0__1__g_sceneColorUAV[int2(_91, _93)].x;
        _3959 = __3__38__0__1__g_sceneColorUAV[int2(_91, _93)].y;
        _3960 = __3__38__0__1__g_sceneColorUAV[int2(_91, _93)].z;
        _3965 = (_3958 + _3951);
        _3966 = (_3959 + _3952);
        _3967 = (_3960 + _3953);
      } else {
        _3965 = _3951;
        _3966 = _3952;
        _3967 = _3953;
      }
      _3969 = _renderParams.y;
      if (!(_3969 == 0.0f)) {
        _3973 = _exposure3.w;
        _3976 = dot(float3(_3965, _3966, _3967), float3(0.212671f, 0.71516f, 0.072169f));
        _3977 = min((max(0.01f, _3973) * 4096.0f), _3976);
        _3981 = max(1e-09f, _3976);
        _3986 = ((_3977 * _3965) / _3981);
        _3987 = ((_3977 * _3966) / _3981);
        _3988 = ((_3977 * _3967) / _3981);
      } else {
        _3986 = _3965;
        _3987 = _3966;
        _3988 = _3967;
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
        float _rndx_sceneAO = saturate(1.0f - _1976);
        float _rndx_ao = lerp(1.0f, _rndx_sceneAO, _rndx_directRatio * FOLIAGE_AO_STRENGTH);
        _3986 *= _rndx_ao;
        _3987 *= _rndx_ao;
        _3988 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_91, _93)] = float4(_3986, _3987, _3988, 1.0f);
    }
  }
}
