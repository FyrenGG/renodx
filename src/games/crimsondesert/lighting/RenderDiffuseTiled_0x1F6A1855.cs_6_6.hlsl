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

Texture2D<float4> __3__36__0__0__g_specularResult : register(t160, space36);

Texture2D<float2> __3__36__0__0__g_iblBrdfLookup : register(t155, space36);

Texture2D<uint2> __3__36__0__0__g_stencilPrev : register(t72, space36);

Texture2D<half4> __3__36__0__0__g_diffuseResult : register(t74, space36);

Texture2D<half4> __3__36__0__0__g_diffuseResultPrev : register(t178, space36);

Texture2D<half4> __3__36__0__0__g_specularResultPrev : register(t75, space36);

Texture2D<half2> __3__36__0__0__g_sceneAO : register(t76, space36);

Texture2D<float> __3__36__0__0__g_specularSampleCountPrev : register(t77, space36);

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
  bool _1053;
  bool _1054;
  half _1062;
  float _1115;
  float _1126;
  float _1127;
  float _1135;
  float _1136;
  half _1137;
  half _1138;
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
  float _1832;
  float _1917;
  float _1918;
  float _1919;
  float _1920;
  float _1925;
  float _1951;
  float _1979;
  bool _1993;
  half _2000;
  float _2018;
  float _2119;
  float _2136;
  float _2140;
  float _2161;
  float _2267;
  bool _2268;
  float _2269;
  float _2284;
  float _2293;
  float _2310;
  float _2422;
  int _2423;
  int _2424;
  float _2425;
  float _2426;
  float _2427;
  float _2428;
  float _2585;
  float _2586;
  float _2587;
  float _2588;
  float _2668;
  float _2678;
  float _2679;
  float _2680;
  bool _2755;
  bool _2756;
  float _2794;
  float _2795;
  float _2796;
  float _2797;
  float _2863;
  float _2866;
  float _2867;
  float _2868;
  float _2869;
  float _2904;
  float _2905;
  float _2906;
  float _2921;
  float _2922;
  float _2923;
  float _2924;
  float _2953;
  float _2954;
  float _2955;
  float _2956;
  float _2957;
  half _2964;
  half _2965;
  half _2966;
  half _2967;
  half _2968;
  float _2969;
  half _3008;
  half _3009;
  half _3010;
  float _3025;
  float _3026;
  float _3027;
  float _3051;
  float _3085;
  float _3109;
  float _3174;
  float _3271;
  float _3272;
  float _3273;
  bool _3330;
  bool _3339;
  bool _3342;
  bool _3343;
  int _3357;
  float _3402;
  float _3403;
  float _3404;
  bool _3486;
  float _3494;
  float _3506;
  float _3541;
  float _3548;
  float _3549;
  float _3550;
  float _3599;
  float _3600;
  float _3601;
  float _3610;
  float _3625;
  float _3626;
  float _3627;
  float _3668;
  float _3691;
  float _3747;
  bool _3842;
  half _3843;
  half _3844;
  half _3845;
  float _3890;
  float _3891;
  float _3892;
  bool _3918;
  float _3963;
  float _3964;
  float _3965;
  float _3980;
  float _3981;
  float _3982;
  float _4001;
  float _4002;
  float _4003;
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
  bool _1046;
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
  float _2001;
  float _2002;
  float _2006;
  float _2021;
  float _2022;
  float _2024;
  float _2025;
  float _2026;
  float _2028;
  float _2029;
  float _2030;
  float _2032;
  float _2033;
  float _2034;
  float _2036;
  float _2037;
  float _2038;
  float _2040;
  float _2044;
  float _2048;
  float _2050;
  float _2058;
  float _2059;
  float _2060;
  float _2061;
  float _2062;
  float _2063;
  float _2064;
  float _2071;
  float _2075;
  float _2076;
  float _2077;
  float _2078;
  float _2079;
  float _2081;
  float _2084;
  float _2110;
  float _2121;
  float _2127;
  bool _2128;
  float _2142;
  float _2146;
  float _2150;
  float _2162;
  float _2163;
  float _2176;
  float _2177;
  float _2178;
  float _2179;
  float _2196;
  float _2197;
  float _2198;
  float _2199;
  float _2219;
  float _2235;
  float _2237;
  float _2253;
  float _2270;
  float _2271;
  float _2289;
  float _2303;
  float _2311;
  float _2318;
  float _2319;
  float _2322;
  float _2323;
  int _2326;
  int _2327;
  float _2328;
  float _2329;
  float _2330;
  float _2331;
  float _2332;
  float _2333;
  float _2334;
  float _2335;
  float _2336;
  float _2337;
  float _2340;
  float _2343;
  int4 _2359;
  int _2366;
  float _2395;
  float _2396;
  float _2397;
  float _2398;
  uint _2429;
  half4 _2431;
  float _2444;
  uint _2450;
  half4 _2451;
  float _2464;
  half4 _2474;
  float _2487;
  half4 _2497;
  float _2510;
  float _2528;
  float _2529;
  float _2530;
  float _2539;
  float _2543;
  float _2544;
  float _2546;
  float _2553;
  float _2591;
  float _2593;
  float _2600;
  float _2604;
  float _2605;
  float _2612;
  float _2620;
  float _2630;
  float _2631;
  float _2632;
  float _2644;
  float _2649;
  bool _2650;
  int _2652;
  float _2658;
  float _2670;
  bool _2671;
  float _2672;
  float2 _2685;
  float _2696;
  float _2727;
  float _2729;
  float _2730;
  float _2731;
  float4 _2736;
  int _2760;
  bool _2766;
  int _2769;
  int _2770;
  float _2776;
  float _2777;
  float4 _2788;
  float _2799;
  float _2801;
  float _2804;
  float _2807;
  float _2820;
  float _2821;
  float _2822;
  float _2827;
  int _2829;
  float _2832;
  float _2843;
  float _2861;
  float _2873;
  bool _2874;
  float _2877;
  float _2925;
  float _2926;
  float _2927;
  float _2932;
  float _2935;
  float _2942;
  float _2943;
  half4 _2971;
  float _2975;
  float _2976;
  float _2977;
  uint _2980;
  float _2996;
  float _2997;
  float _2998;
  float _3000;
  float _3012;
  bool _3013;
  float _3016;
  float _3019;
  float _3020;
  float _3022;
  float _3023;
  float _3030;
  float _3034;
  float _3036;
  float _3040;
  float _3042;
  float _3043;
  float _3046;
  float _3053;
  float _3058;
  float _3060;
  float _3068;
  float _3070;
  float _3074;
  float _3076;
  float _3077;
  float _3080;
  float _3087;
  float _3092;
  float _3094;
  float _3100;
  float _3101;
  float _3102;
  float _3103;
  float _3111;
  float _3113;
  float _3114;
  float _3115;
  float _3116;
  float _3118;
  float _3119;
  float _3125;
  float _3130;
  float _3132;
  float _3136;
  float _3144;
  float _3151;
  float2 _3178;
  int _3182;
  float _3195;
  float _3196;
  float _3200;
  float _3202;
  float _3218;
  float _3219;
  float _3220;
  float _3236;
  float _3238;
  float _3244;
  float _3252;
  float _3256;
  float _3259;
  float _3265;
  float _3284;
  float _3285;
  float _3293;
  float _3295;
  float _3302;
  float _3303;
  float _3304;
  float _3305;
  float _3322;
  bool _3333;
  float _3344;
  float _3345;
  float _3346;
  bool _3360;
  float _3364;
  float _3365;
  float _3366;
  float _3367;
  float _3369;
  float _3370;
  float _3378;
  float _3383;
  float _3384;
  float _3385;
  float _3387;
  float _3388;
  float _3389;
  float _3390;
  float _3393;
  float _3396;
  float _3397;
  float _3399;
  float _3400;
  float _3405;
  float _3406;
  float _3407;
  float _3408;
  float _3409;
  float _3410;
  float _3411;
  float _3413;
  float _3414;
  float _3415;
  float _3416;
  float _3417;
  float _3418;
  float _3420;
  float _3422;
  float _3425;
  float _3427;
  float _3428;
  float _3429;
  float _3430;
  float _3431;
  float _3432;
  float _3433;
  float _3436;
  float _3437;
  float _3438;
  float _3443;
  float _3444;
  float _3472;
  bool _3473;
  int _3474;
  bool _3496;
  float _3497;
  float _3498;
  float _3499;
  float _3512;
  float _3522;
  float _3523;
  float _3524;
  float _3525;
  bool _3526;
  bool _3529;
  float _3531;
  float _3542;
  float _3553;
  float _3554;
  float _3556;
  float _3559;
  float _3560;
  float _3568;
  float _3569;
  float _3581;
  float _3585;
  float _3617;
  float _3631;
  float _3632;
  float _3633;
  int _3635;
  uint _3636;
  bool _3651;
  float _3658;
  float _3670;
  float _3675;
  float _3679;
  float _3681;
  float _3682;
  float _3685;
  float _3693;
  float _3697;
  float _3699;
  float _3703;
  float _3719;
  float _3723;
  float _3724;
  float _3725;
  float _3727;
  float _3728;
  float _3738;
  float _3739;
  float _3740;
  float _3748;
  float _3754;
  float _3761;
  float _3762;
  float _3763;
  float _3764;
  float _3765;
  float _3766;
  float _3770;
  float _3771;
  float _3772;
  float _3774;
  float _3781;
  float _3782;
  float _3783;
  float _3800;
  float _3801;
  float _3802;
  float _3803;
  float _3814;
  half _3824;
  half _3825;
  half _3826;
  float _3828;
  float _3846;
  float _3847;
  float _3848;
  float _3849;
  float _3850;
  float _3851;
  float _3861;
  float _3862;
  float _3863;
  float _3865;
  float _3866;
  float _3867;
  float _3868;
  float _3869;
  float _3870;
  float _3874;
  float _3875;
  float _3876;
  float _3880;
  float _3881;
  float _3882;
  float _3897;
  bool _3919;
  int _3947;
  float _3966;
  float _3967;
  float _3968;
  float _3973;
  float _3974;
  float _3975;
  float _3984;
  float _3988;
  float _3991;
  float _3992;
  float _3996;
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
    _299 = saturate((half)(((half)(((half)(_282 * 0.3395996h)) + ((half)(_281 * 0.61328125h)))) + ((half)(_283 * 0.04736328h))));
    _300 = saturate((half)(((half)(((half)(_282 * 0.9165039h)) + ((half)(_281 * 0.07019043h)))) + ((half)(_283 * 0.013450623h))));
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
    bool __defer_847_1052 = false;
    if (!(_109 == 96)) {
      _1046 = (_109 == 108);
      if (_607) {
        if ((uint)_109 < (uint)20) {
          _1062 = 0.0h;
        } else {
          _1053 = ((uint)_109 < (uint)19);
          _1054 = _1046;
          if (or((_109 == 65), or(_1053, or((_109 == 107), _1054)))) {
            _1062 = 0.0h;
          } else {
            _1062 = (half)(select(_304, 0.0f, (half)(half(((float)((uint)((uint)(_136.y & 255)))) * 0.003921569f))));
          }
        }
      } else {
        if ((uint)_109 > (uint)10) {
          _1062 = 0.0h;
        } else {
          _1053 = false;
          _1054 = _1046;
          if (or((_109 == 65), or(_1053, or((_109 == 107), _1054)))) {
            _1062 = 0.0h;
          } else {
            _1062 = (half)(select(_304, 0.0f, (half)(half(((float)((uint)((uint)(_136.y & 255)))) * 0.003921569f))));
          }
        }
      }
    } else {
      _1053 = false;
      _1054 = true;
      __defer_847_1052 = true;
    }
    if (__defer_847_1052) {
      if (or((_109 == 65), or(_1053, or((_109 == 107), _1054)))) {
        _1062 = 0.0h;
      } else {
        _1062 = (half)(select(_304, 0.0f, (half)(half(((float)((uint)((uint)(_136.y & 255)))) * 0.003921569f))));
      }
    }
    _1064 = (_101 * 2.0f) + -1.0f;
    _1066 = 1.0f - (_102 * 2.0f);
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
    _1102 = mad(_1081, _112, mad(_1076, _1066, (_1071 * _1064))) + _1086;
    _1103 = (mad(_1078, _112, mad(_1073, _1066, (_1068 * _1064))) + _1083) / _1102;
    _1104 = (mad(_1079, _112, mad(_1074, _1066, (_1069 * _1064))) + _1084) / _1102;
    _1105 = (mad(_1080, _112, mad(_1075, _1066, (_1070 * _1064))) + _1085) / _1102;
    _1107 = rsqrt(dot(float3(_1103, _1104, _1105), float3(_1103, _1104, _1105)));  // [sem: invLength]
    _1109 = ((uint)(_107.x & 24) > (uint)23);  // [sem: _3__36__0__0__g_stencil_load_derived]
    if (_1109) {
      if (_303) {
        _1115 = float(saturate(_269));
      } else {
        _1115 = 0.0f;
      }
      _1117 = (uint)((half)(_268 * 255.0h));
      if (_177) {
        _1126 = select(((_1117 & 128) != 0), 1.0f, 0.0f);
        _1127 = (((float)((uint)((uint)(_1117 & 127)))) * 0.007874016f);
      } else {
        _1126 = 0.0f;
        _1127 = 0.0f;
      }
      _1128 = half(_1127);
      _1130 = (_1128 > 0.99902344h);
      _1135 = _1126;
      _1136 = _1115;
      _1137 = _1128;
      _1138 = (half)(select(_304, 0.010002136f, _269));
      _1139 = (half)(select(_1130, 1.0f, _299));
      _1140 = (half)(select(_1130, 1.0f, _300));
      _1141 = (half)(select(_1130, 1.0f, _301));
    } else {
      _1135 = 0.0f;
      _1136 = 0.0f;
      _1137 = _1062;
      _1138 = _269;
      _1139 = _299;
      _1140 = _300;
      _1141 = _301;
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
      float3 _rndx_fcBaseColor = float3(float(_1139), float(_1140), float(_1141));
      half4 _rndx_fcShadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_91, _93, 0));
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
    _1149 = saturate(dot(float3(_1143, _1145, _1147), float3(_711, _712, _713)));  // [sem: expr_sat]
    _1150 = _107.x & 128;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _1151 = (_1150 == 0);
    if (_1151) {
      bool __defer_1152_1168 = false;
      if ((uint)_109 > (uint)50) {
        if (!or(((_107.x & 125) == 105), ((uint)_109 < (uint)68))) {
          __defer_1152_1168 = true;
        } else {
          _1171 = true;
        }
      } else {
        if ((uint)_109 > (uint)10) {
          if ((uint)_109 < (uint)20) {
            if (_199 == 14) {
              __defer_1152_1168 = true;
            } else {
              _1171 = true;
            }
          } else {
            if (!((_107.x & 125) == 105)) {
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
        _1171 = (_109 == 98);
      }
    } else {
      _1171 = true;
    }
    [branch]
    if (_1109) {
      _1180 = (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(_91, _93, 0)))).x) & 16777215)))) * 5.960465e-08f);
    } else {
      _1180 = _104.x;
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
      _1215 = __3__36__0__0__g_velocity.Load(int3(_91, _93, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1221 = (_1215.x * 2.0f);
      _1222 = (_1215.y * 2.0f);
    } else {
      _1221 = (((mad(_1190, _1180, mad(_1186, _1066, (_1182 * _1064))) + _1194) / _1208) - _1064);
      _1222 = (((mad(_1191, _1180, mad(_1187, _1066, (_1183 * _1064))) + _1195) / _1208) - _1066);
    }
    _1224 = _533 / max(1e-07f, _1180);
    _1227 = (_1221 * 0.5f) + _101;
    _1228 = _102 - (_1222 * 0.5f);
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
      if ((uint)_109 > (uint)50) {
        if (!or((_109 == 98), or(((_107.x & 125) == 105), ((uint)_109 < (uint)68)))) {
          __defer_1281_1299 = true;
        } else {
          _1310 = 0.0f;
        }
      } else {
        if ((uint)_109 > (uint)10) {
          if ((uint)_109 < (uint)20) {
            if (_199 == 14) {
              __defer_1281_1299 = true;
            } else {
              _1310 = 0.0f;
            }
          } else {
            if (!((_107.x & 125) == 105)) {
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
    _1319 = _1318 * abs(_101 + -0.5f);
    _1320 = _1317 * 2.0f;
    _1321 = _1320 * abs(_102 + -0.5f);
    _1325 = sqrt(dot(float2(_1319, _1321), float2(_1319, _1321)) + 1.0f) * _1224;
    _1342 = _1318 * abs(_1227 + -0.5f);
    _1343 = _1320 * abs(_1228 + -0.5f);
    _1346 = sqrt(dot(float2(_1342, _1343), float2(_1342, _1343)) + 1.0f);
    _1361 = or(((uint)((int)(_109) + (int)(-97)) < (uint)2), _618);
    _1363 = _1224 * _1224;
    _1365 = (_1363 * select(_1361, 0.5f, 0.2f)) + 1.0f;
    _1368 = (int)(_109) + (int)(-51);
    _1369 = ((uint)_1368 < (uint)17);
    if (_1369) {
      _1372 = _diffViewPosAccurate.x;
      _1373 = _diffViewPosAccurate.y;
      _1374 = _diffViewPosAccurate.z;
      _1388 = (1000.0f - (saturate((float)((bool)((sqrt(((_1372 * _1372) + (_1373 * _1373)) + (_1374 * _1374)) * 50.0f) > 1.0f))) * 875.0f));
    } else {
      _1388 = 50.0f;
    }
    _1394 = select(_1369, 0.0f, ((_554 * 0.1f) * max(0.0f, (_1224 + -1.0f))));
    _1399 = max(0.0f, (abs(_1325 - (_1346 * ((_533 / max(1e-07f, (((float)((uint)((uint)(_1257.x & 16777215)))) * 5.960465e-08f))) - _1310))) - _1394));
    _1400 = max(0.0f, (abs(_1325 - (_1346 * ((_533 / max(1e-07f, (((float)((uint)((uint)(_1257.y & 16777215)))) * 5.960465e-08f))) - _1310))) - _1394));
    _1401 = max(0.0f, (abs(_1325 - (_1346 * ((_533 / max(1e-07f, (((float)((uint)((uint)(_1257.z & 16777215)))) * 5.960465e-08f))) - _1310))) - _1394));
    _1402 = max(0.0f, (abs(_1325 - (_1346 * ((_533 / max(1e-07f, (((float)((uint)((uint)(_1257.w & 16777215)))) * 5.960465e-08f))) - _1310))) - _1394));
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
      _1485 = (_109 == 6);
      _1507 = ((uint)((int)(_109) + (int)(-105)) < (uint)3);
      _1565 = (_1421 * ((float)((bool)(and(or(_655, and((_1426 != 52), ((_1280 & 126) != 66))), (!or((_1476 ^ or(((_1280 & 128) != 0), _1451)), or((_1485 ^ (_1426 == 6)), or((_1369 ^ _1451), (_1507 ^ or((_1426 == 107), ((uint)((int)(_1426) + (int)(-105)) < (uint)2))))))))))));
      _1566 = (_1422 * ((float)((bool)(and(or(_655, and((_1427 != 13312), ((_1280 & 32256) != 16896))), (!or((_1476 ^ or(((_1280 & 32768) != 0), _1455)), or((_1485 ^ (_1427 == 1536)), or((_1369 ^ _1455), (_1507 ^ or(((_1280 & 32000) == 26880), (_1427 == 27136))))))))))));
      _1567 = (_1423 * ((float)((bool)(and(or(_655, and((_1428 != 3407872), ((_1280 & 8257536) != 4325376))), (!or((_1476 ^ or(((_1280 & 8388608) != 0), _1459)), or((_1485 ^ (_1428 == 393216)), or((_1369 ^ _1459), (_1507 ^ or(((_1280 & 8192000) == 6881280), (_1428 == 6946816))))))))))));
      _1568 = (_1424 * ((float)((bool)(and(or(_655, and((_1429 != 872415232), ((_1280 & 2113929216) != 1107296256))), (!or((_1476 ^ or(((int)_1280 < (int)0), _1463)), or((_1485 ^ (_1429 == 100663296)), or((_1369 ^ _1463), (_1507 ^ or(((_1280 & 2097152000) == 1761607680), (_1429 == 1778384896))))))))))));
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
    _1599 = saturate(dot(float3(_711, _712, _713), float3((_1594 * _1590), (_1594 * _1591), (_1594 * _1592))));  // [sem: expr_sat]
    _1614 = min(1.0f, ((((float)((uint)((uint)(_1571.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1615 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1571.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1616 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1571.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1618 = rsqrt(dot(float3(_1614, _1615, _1616), float3(_1614, _1615, _1616)));  // [sem: invLength]
    _1623 = saturate(dot(float3(_711, _712, _713), float3((_1618 * _1614), (_1618 * _1615), (_1618 * _1616))));  // [sem: expr_sat]
    _1638 = min(1.0f, ((((float)((uint)((uint)(_1571.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1639 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1571.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1640 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1571.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1642 = rsqrt(dot(float3(_1638, _1639, _1640), float3(_1638, _1639, _1640)));  // [sem: invLength]
    _1647 = saturate(dot(float3(_711, _712, _713), float3((_1642 * _1638), (_1642 * _1639), (_1642 * _1640))));  // [sem: expr_sat]
    _1662 = min(1.0f, ((((float)((uint)((uint)(_1571.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1663 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1571.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1664 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1571.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1666 = rsqrt(dot(float3(_1662, _1663, _1664), float3(_1662, _1663, _1664)));  // [sem: invLength]
    _1671 = saturate(dot(float3(_711, _712, _713), float3((_1666 * _1662), (_1666 * _1663), (_1666 * _1664))));  // [sem: expr_sat]
    _1674 = select(or(_654, or(_653, _1361)), 0.01f, 1.0f);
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
      _1722 = (((uint)(__3__36__0__0__g_tiledManyLightsMasks.Load(int3(((int)(_91) >> 5), ((int)(_93) >> 5), 0)))).x) & 4;
      _1724 = (uint)((uint)(_1722)) >> 2;
      if (!(_1722 == 0)) {
        _1732 = max((saturate(dot(float3(_1009, _1010, _1011), float3(0.212671f, 0.71516f, 0.072169f)) * 0.01f) * 0.875f), _1236);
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
    if (_303) {
      _1801 = min(2.0f, _1797);
    } else {
      _1801 = _1797;
    }
    _1802 = select(_302, 1.0f, _1776);
    _1805 = __3__36__0__0__g_manyLightsMoments.SampleLevel(__3__40__0__0__g_sampler, float2(_101, _102), 0.0f);  // [sem: _3__36__0__0__g_manyLightsMoments_sampleLod]
    _1810 = saturate(_1805.w);  // [sem: expr_sat]
    _1812 = 1.0f / max(1e-06f, _1767);
    _1814 = _1812 * _1707;
    _1815 = _1812 * _1708;
    _1816 = _1812 * _1709;
    _1817 = _1812 * _1710;
    if (!((_1812 * _1767) == 0.0f)) {
      _1827 = _renderParams.z;
      _1832 = saturate(saturate(max(_1743, (1.0f / ((saturate((_1802 * _1802) * 4.0f) * _1801) + 1.0f))) + _1827));  // [sem: expr_sat]
    } else {
      _1832 = 1.0f;  // [sem: expr_sat]
    }
    _1873 = _exposure4.x;
    _1874 = 1.0f / _1873;
    _1875 = _exposure4.y;
    _1891 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1817 * float(_1762.x)) + ((_1816 * float(_1757.x)) + ((_1814 * float(_1746.x)) + (_1815 * float(_1752.x))))))) * _1875)))));
    _1892 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1817 * float(_1762.y)) + ((_1816 * float(_1757.y)) + ((_1814 * float(_1746.y)) + (_1815 * float(_1752.y))))))) * _1875)))));
    _1893 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1817 * float(_1762.z)) + ((_1816 * float(_1757.z)) + ((_1814 * float(_1746.z)) + (_1815 * float(_1752.z))))))) * _1875)))));
    if (_1740 == 0.0f) {
      _1896 = dot(float3(_1891, _1892, _1893), float3(0.212671f, 0.71516f, 0.072169f));
      _1912 = ((min(_1896, _1805.y) / max(1e-06f, _1896)) * _1810) + saturate(1.0f - _1810);
      _1917 = saturate(((_1810 * 0.5f) * saturate(((_1805.x - _1896) * 2.0f) / max(1e-06f, _1805.x))) + _1832);  // [sem: expr_sat]
      _1918 = (_1912 * _1891);
      _1919 = (_1912 * _1892);
      _1920 = (_1912 * _1893);
    } else {
      _1917 = _1832;  // [sem: expr_sat]
      _1918 = _1891;
      _1919 = _1892;
      _1920 = _1893;
    }
    if (!_302) {
      _1925 = saturate(_1776 + 0.0625f);  // [sem: expr_sat]
    } else {
      _1925 = 0.0f;  // [sem: expr_sat]
    }
    _1932 = ((_1009 - _1918) * _1917) + _1918;
    _1933 = ((_1010 - _1919) * _1917) + _1919;
    _1934 = ((_1011 - _1920) * _1917) + _1920;
    __3__38__0__1__g_diffuseResultUAV[int2(_91, _93)] = float4((half)(half(_1932)), (half)(half(_1933)), (half)(half(_1934)), (half)(half(_1925)));
    _1942 = float(_1139);
    _1943 = float(_1140);
    _1944 = float(_1141);
    if ((_107.x & 123) == 51) {
      _1951 = saturate(((_1943 + _1942) + _1944) * 1.2f);  // [sem: expr_sat]
    } else {
      _1951 = 1.0f;  // [sem: expr_sat]
    }
    _1952 = float(_1137);
    _1958 = (0.7f / min(max(max(max(_1942, _1943), _1944), 0.01f), 0.7f)) * _1951;
    _1968 = (((_1958 * _1942) + -0.04f) * _1952) + 0.04f;
    _1969 = (((_1958 * _1943) + -0.04f) * _1952) + 0.04f;
    _1970 = (((_1958 * _1944) + -0.04f) * _1952) + 0.04f;
    _1971 = select(_1109, 1.0f, ((((float(_1020.y) * _910) + (float(_1013.y) * _909)) + (float(_1028.y) * _911)) + (float(_1036.y) * _912)));
    if (!_1109) {
      _1979 = saturate((((1.0f - (float(_1013.x) * _909)) - (float(_1020.x) * _910)) - (float(_1028.x) * _911)) - (float(_1036.x) * _912));
    } else {
      _1979 = 1.0f;  // [sem: expr_sat]
    }
    if (!or((_109 == 98), or((_199 == 96), (_109 == 108)))) {
      if ((uint)((int)(_109) + (int)(-105)) < (uint)2) {
        _1993 = _177;
        _2000 = (half)(select(or((_109 == 65), or((_109 == 107), _1993)), 0.0f, _1137));
      } else {
        if (!((uint)((int)(_109) + (int)(-11)) < (uint)9)) {
          _1993 = false;
          _2000 = (half)(select(or((_109 == 65), or((_109 == 107), _1993)), 0.0f, _1137));
        } else {
          _2000 = 0.0h;
        }
      }
    } else {
      _2000 = 0.0h;
    }
    _2001 = float(_1138);
    _2002 = max(0.1f, _2001);
    _2006 = (_1105 * _1105) + (_1103 * _1103);
    [branch]
    if (_1138 < 0.099975586h) {
      _2018 = ((__3__36__0__0__g_specularRayHitDistance.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_101, _102), 0.0f)).x);
    } else {
      _2018 = min(1000.0f, (sqrt(_2006 + (_1104 * _1104)) * 2.0f));
    }
    _2021 = _nearFarProj.x;
    _2022 = _2021 / (_2018 + _113);
    _2024 = _projToPrevProj[0].x;
    _2025 = _projToPrevProj[1].x;
    _2026 = _projToPrevProj[3].x;
    _2028 = _projToPrevProj[0].y;
    _2029 = _projToPrevProj[1].y;
    _2030 = _projToPrevProj[3].y;
    _2032 = _projToPrevProj[0].z;
    _2033 = _projToPrevProj[1].z;
    _2034 = _projToPrevProj[3].z;
    _2036 = _projToPrevProj[0].w;
    _2037 = _projToPrevProj[1].w;
    _2038 = _projToPrevProj[3].w;
    _2040 = mad(_2028, _1066, (_2024 * _1064));
    _2044 = mad(_2029, _1066, (_2025 * _1064));
    _2048 = mad(_2030, _1066, (_2026 * _1064));
    _2050 = mad(_2034, _2022, _2048) + _2038;
    _2058 = mad(_2034, _104.x, _2048) + _2038;
    _2059 = (mad(_2032, _104.x, _2040) + _2036) / _2058;
    _2060 = (mad(_2033, _104.x, _2044) + _2037) / _2058;
    _2061 = _2059 - _1064;
    _2062 = _2060 - _1066;
    _2063 = ((mad(_2032, _2022, _2040) + _2036) / _2050) - _2059;
    _2064 = ((mad(_2033, _2022, _2044) + _2037) / _2050) - _2060;
    _2071 = _renderParams.y;
    _2075 = select(or(_303, or(_200, (_2071 > 0.0f))), 1.0f, _1971);
    _2076 = _2075 * ((((_973.x * _910) + (_966.x * _909)) + (_983.x * _911)) + (_993.x * _912));
    _2077 = _2075 * ((((_973.y * _910) + (_966.y * _909)) + (_983.y * _911)) + (_993.y * _912));
    _2078 = _2075 * ((((_973.z * _910) + (_966.z * _909)) + (_983.z * _911)) + (_993.z * _912));
    _2079 = float(_2000);
    _2081 = _cavityParams.y;
    _2084 = min(max((_2081 + -1.0f), 0.0f), 2.0f);
    _2110 = saturate(saturate(1.0f - (((_2079 * _113) / max(0.001f, _1149)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_2084 * 0.075f)) + max(0.02f, _2001)) + (saturate(_113 * 0.025f) * 0.1f)) * min(max((_113 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_2079) * 0.75f)));
    if (_109 == 64) {
      _2119 = ((saturate(_113 * 0.25f) * (_2110 + -0.39990234f)) + 0.39990234f);
    } else {
      _2119 = _2110;
    }
    _2121 = (_2084 * 16.0f) + 16.0f;
    _2127 = select((_2084 > 1.0f), 0.0f, saturate((1.0f / _2121) * (_113 - _2121)));
    _2128 = (_109 == 105);
    if (_2128) {
      _2136 = 1.0f;
      _2140 = select((_109 == 65), 0.0f, _2136);
    } else {
      if (!_1109) {
        _2136 = select((_109 == 107), 1.0f, ((_2127 + _2119) - (_2127 * _2119)));
        _2140 = select((_109 == 65), 0.0f, _2136);
      } else {
        _2140 = 0.0f;
      }
    }
    _2142 = _lightingParams.y;
    _2146 = saturate(_113 * 0.0625f);  // [sem: expr_sat]
    _2150 = saturate(1.0f - (select((_2142 == 0.0f), 0.0f, _2140) * _2146)) * saturate(sqrt((_2064 * _2064) + (_2063 * _2063)));
    bool __defer_2139_2158 = false;
    if ((uint)_109 > (uint)50) {
      if (!or(((uint)_109 > (uint)67), (!_655))) {
        __defer_2139_2158 = true;
      } else {
        _2161 = _2002;
      }
    } else {
      if (_653) {
        __defer_2139_2158 = true;
      } else {
        _2161 = _2002;
      }
    }
    if (__defer_2139_2158) {
      _2161 = max(0.9f, _2002);
    }
    _2162 = _2161 * _2161;
    _2163 = _2162 * _2162;
    _2176 = (((_2163 * _1647) - _1647) * _1647) + 1.0f;
    _2177 = (((_2163 * _1671) - _1671) * _1671) + 1.0f;
    _2178 = (((_2163 * _1623) - _1623) * _1623) + 1.0f;
    _2179 = (((_2163 * _1599) - _1599) * _1599) + 1.0f;
    _2196 = select(_303, 1.0f, saturate((_2163 / (_2176 * _2176)) * _1647));
    _2197 = select(_303, 1.0f, saturate((_2163 / (_2177 * _2177)) * _1671));
    _2198 = select(_303, 1.0f, saturate((_2163 / (_2178 * _2178)) * _1623));
    _2199 = select(_303, 1.0f, saturate((_2163 / (_2179 * _2179)) * _1599));
    _2219 = (((((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1751, _1744, 0))).x) * saturate(_1701)) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1246, _1744, 0))).x) * saturate(_1699))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1751, _1247, 0))).x) * saturate(_1703))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1246, _1247, 0))).x) * saturate(_1705));
    _2235 = exp2(log2(saturate(max(((1.0f - _2002) * 0.75f), (1.0f - _1149)))) * 0.1f);
    _2237 = (_2002 * _2002) + 1.001f;
    _2253 = select(_303, 1.0f, saturate((_1794 * _1794) * exp2(((((_2150 * 40.0f) * ((_2235 + _2237) / (_2237 - _2235))) + 1.0f) * 0.5f) * log2(saturate(_2002 * 1.5f)))));
    if (or(((uint)((int)(_109) + (int)(-12)) < (uint)9), or((_109 == 40), (_1569 != 0)))) {
      _2267 = ((saturate(_113 * 0.005f) * (_2253 + -1.0f)) + 1.0f);
      _2268 = false;
      _2269 = max(0.25f, _2219);
    } else {
      _2267 = _2253;
      _2268 = true;
      _2269 = _2219;
    }
    _2270 = _1221 - _2061;
    _2271 = _1222 - _2062;
    if (or(_1369, and(_1171, _2268))) {
      _2284 = (31.0f - (saturate(sqrt((_2271 * _2271) + (_2270 * _2270)) * 200.0f) * 24.0f));
    } else {
      _2284 = 63.0f;
    }
    _2289 = (_2002 * 3.0f) * saturate(1.0f - (_2150 * 20.0f));
    if (_1369) {
      _2293 = max(3.0f, _2289);
    } else {
      _2293 = _2289;
    }
    _2303 = _renderParams.z;
    if (_2303 > 0.0f) {
      _2310 = saturate((_2150 * 200.0f) + 0.125f);  // [sem: expr_sat]
    } else {
      _2310 = 0.0f;  // [sem: expr_sat]
    }
    _2311 = max(max(saturate(_1743), min(0.25f, saturate(max(0.0f, (1.0f / (max(_2293, ((_2269 * _2267) * _2284)) + 1.0f)))))), _2310);
    [branch]
    if (_1109) {
      _2318 = _bufferSizeAndInvSize.x;
      _2319 = _bufferSizeAndInvSize.y;
      _2322 = (_2318 * ((_2061 * 0.5f) + _101)) + -0.5f;
      _2323 = (_2319 * (_102 - (_2062 * 0.5f))) + -0.5f;
      _2326 = (int)(floor(_2322));
      _2327 = (int)(floor(_2323));
      _2328 = (float)((int)(_2326));
      _2329 = (float)((int)(_2327));
      _2330 = _2322 - _2328;
      _2331 = _2323 - _2329;
      _2332 = 1.0f - _2330;
      _2333 = 1.0f - _2331;
      _2334 = _2333 * _2332;
      _2335 = _2333 * _2330;
      _2336 = _2332 * _2331;
      _2337 = _2331 * _2330;
      [branch]
      if (_303) {
        _2340 = _bufferSizeAndInvSize.w;
        _2343 = _bufferSizeAndInvSize.z;
        _2359 = __3__36__0__0__g_stencilPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(((_2328 + 0.5f) * _2343), ((_2329 + 0.5f) * _2340)));
        _2366 = mad(_2359.w, 16777216, mad(_2359.z, 65536, mad(_2359.y, 256, _2359.x)));
        _2395 = saturate(((float)((bool)(and(((uint)(_2366 & 24) > (uint)23), ((_2366 & 127) != 24))))) * saturate((_2196 * _1565) * _2336));
        _2396 = saturate(((float)((bool)(and(((uint)(_2366 & 6144) > (uint)5888), ((_2366 & 32512) != 6144))))) * saturate((_2197 * _1566) * _2337));
        _2397 = saturate(((float)((bool)(and(((uint)(_2366 & 1572864) > (uint)1507328), ((_2366 & 8323072) != 1572864))))) * saturate((_2198 * _1567) * _2335));
        _2398 = saturate(((float)((bool)(and(((uint)(_2366 & 402653184) > (uint)385875968), ((_2366 & 2130706432) != 402653184))))) * saturate((_2199 * _1568) * _2334));
        _2422 = max(saturate(min(max(((_1136 / ((_621 * 0.005f) + 1.0f)) + (_2150 * 500.0f)), 0.03125f), 0.5f) + _2311), saturate(1.0f - dot(float4(_2395, _2396, _2397, _2398), float4(1.0f, 1.0f, 1.0f, 1.0f))));
        _2423 = _2326;
        _2424 = _2327;
        _2425 = _2395;  // [sem: expr_sat]
        _2426 = _2396;  // [sem: expr_sat]
        _2427 = _2397;  // [sem: expr_sat]
        _2428 = _2398;  // [sem: expr_sat]
      } else {
        _2422 = (saturate((sqrt((_2062 * _2062) + (_2061 * _2061)) * 50.0f) + 0.125f) * 0.875f);
        _2423 = _2326;
        _2424 = _2327;
        _2425 = _2336;  // [sem: expr_sat]
        _2426 = _2337;  // [sem: expr_sat]
        _2427 = _2335;  // [sem: expr_sat]
        _2428 = _2334;  // [sem: expr_sat]
      }
    } else {
      _2422 = _2311;
      _2423 = _1246;
      _2424 = _1247;
      _2425 = saturate(_2196 * _1699);  // [sem: expr_sat]
      _2426 = saturate(_2197 * _1701);  // [sem: expr_sat]
      _2427 = saturate(_2198 * _1703);  // [sem: expr_sat]
      _2428 = saturate(_2199 * _1705);  // [sem: expr_sat]
    }
    _2429 = (uint)((uint)(_2424)) + (uint)(1);
    _2431 = __3__36__0__0__g_specularResultPrev.Load(int3(_2423, _2429, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2444 = ((float)((bool)(!(_1109 ^ ((half)(_2431.w) < 0.0h))))) * _2425;
    _2450 = (uint)((uint)(_2423)) + (uint)(1);
    _2451 = __3__36__0__0__g_specularResultPrev.Load(int3(_2450, _2429, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2464 = ((float)((bool)(!(_1109 ^ ((half)(_2451.w) < 0.0h))))) * _2426;
    _2474 = __3__36__0__0__g_specularResultPrev.Load(int3(_2450, _2424, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2487 = ((float)((bool)(!(_1109 ^ ((half)(_2474.w) < 0.0h))))) * _2427;
    _2497 = __3__36__0__0__g_specularResultPrev.Load(int3(_2423, _2424, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2510 = ((float)((bool)(!(_1109 ^ ((half)(_2497.w) < 0.0h))))) * _2428;
    _2528 = -0.0f - min(0.0f, (-0.0f - ((((_2444 * float(_2431.x)) + (_2464 * float(_2451.x))) + (_2487 * float(_2474.x))) + (_2510 * float(_2497.x)))));
    _2529 = -0.0f - min(0.0f, (-0.0f - ((((_2444 * float(_2431.y)) + (_2464 * float(_2451.y))) + (_2487 * float(_2474.y))) + (_2510 * float(_2497.y)))));
    _2530 = -0.0f - min(0.0f, (-0.0f - ((((_2444 * float(_2431.z)) + (_2464 * float(_2451.z))) + (_2487 * float(_2474.z))) + (_2510 * float(_2497.z)))));
    _2539 = max(_2422, select(_1369, 0.0f, (saturate(max(0.0f, saturate(((1.0f - _1971) - _1979) * 2.0f))) * 0.25f)));
    if (!or(_1109, (!(_2071 == 0.0f)))) {
      _2543 = dot(float3(_2528, _2529, _2530), float3(0.212671f, 0.71516f, 0.072169f));
      _2544 = dot(float3(_2076, _2077, _2078), float3(0.212671f, 0.71516f, 0.072169f));
      _2546 = 1.0f / max(1e-06f, _2544);
      _2553 = ((min(_2543, _1805.z) / max(1e-09f, _2543)) * _1810) + saturate(1.0f - _1810);
      _2585 = max(max(max(_2539, ((_1810 * 0.5f) * saturate((((_2001 * 1000.0f) * _2150) * ((float(1.0h / ((half)(8.0h - ((half)(_1138 * 7.0h))))) * _1805.z) - _2543)) / max(1e-06f, _1805.z)))), (saturate(((_2543 - _2544) * _2150) * _2546) * 0.875f)), (saturate((_2543 - (_2544 * 4.0f)) * _2546) * 0.25f));
      _2586 = (_2553 * _2528);
      _2587 = (_2553 * _2529);
      _2588 = (_2553 * _2530);
    } else {
      _2585 = _2539;
      _2586 = _2528;
      _2587 = _2529;
      _2588 = _2530;
    }
    _2591 = _temporalReprojectionParams.w;
    _2593 = _environmentLightingHistory[1].w;
    _2600 = dot(float4(_2444, _2464, _2487, _2510), float4(1.0f, 1.0f, 1.0f, 1.0f));
    _2604 = (1.0f / max(((_2146 * 0.000999f) + 1e-06f), _2600)) * (1.0f - saturate(max(min(0.875f, _2585), (_2593 + _2591))));
    _2605 = _2604 * _1875;
    _2612 = saturate(1.0f - (_2604 * _2600));  // [sem: expr_sat]
    _2620 = (_2612 * max(0.001f, _1979)) - (_2604 * min(0.0f, (-0.0f - ((((_2444 * abs(float(_2431.w))) + (_2464 * abs(float(_2451.w)))) + (_2487 * abs(float(_2474.w)))) + (_2510 * abs(float(_2497.w)))))));
    _2630 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2605 * _2586) + (_2612 * _2076)))));
    _2631 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2605 * _2587) + (_2612 * _2077)))));
    _2632 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2605 * _2588) + (_2612 * _2078)))));
    __3__38__0__1__g_specularResultUAV[int2(_91, _93)] = float4((half)(half(_2630)), (half)(half(_2631)), (half)(half(_2632)), (half)(half(select(_1109, (-0.0f - _2620), _2620))));
    __3__38__0__1__g_specularSampleCountUAV[int2(_91, _93)] = saturate((_2269 * 0.984375f) + 0.015625f);
    _2644 = select(_1109, 0.0f, _2620);
    _2649 = float(half(lerp(_2644, 1.0f, _2001)));
    _2650 = (_199 == 64);
    _2652 = ((int)(uint)(_178)) ^ 1;
    if ((_2652 & ((int)(uint)(_2650))) == 0) {
      _2668 = saturate(exp2((_2649 * _2649) * (_113 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _2658 = _cavityParams.z;
      _2668 = select((_2658 > 0.0f), 0.0f, 1.0f);  // [sem: expr_sat]
    }
    _2670 = _cavityParams.x;
    _2671 = (_2670 == 0.0f);
    _2672 = select(_2671, 1.0f, _2668);
    if (_2650) {
      _2678 = (_2672 * _1968);
      _2679 = (_2672 * _1969);
      _2680 = (_2672 * _1970);
    } else {
      _2678 = _1968;
      _2679 = _1969;
      _2680 = _1970;
    }
    _2685 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1149), (1.0f - _2649)), 0.0f);
    _2696 = select(or(_2650, _1109), 1.0f, _2672) * _1874;
    if ((uint)_1368 > (uint)16) {
      if (and((_109 != 7), (!or((_109 == 6), or((_199 == 106), or(((uint)((int)(_109) + (int)(-27)) < (uint)2), or((_109 == 26), or(_1109, _2128)))))))) {
        _2727 = exp2(log2(_2644) * (saturate(_113 * 0.03125f) + 1.0f));
        _2729 = _viewPos.x;
        _2730 = _viewPos.y;
        _2731 = _viewPos.z;
        _2736 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_101, _102), 0.0f);  // [sem: _3__36__0__0__g_puddleMask_sampleLod]
        bool __branch_chain_2721;
        if (or((_109 == 15), or((_199 == 12), ((_107.x & 124) == 16)))) {
          _2755 = false;
          _2756 = true;
          __branch_chain_2721 = true;
        } else {
          if (!((uint)_109 > (uint)10)) {
            _2755 = true;
            _2756 = _2128;
            __branch_chain_2721 = true;
          } else {
            if ((uint)_109 < (uint)20) {
              _2755 = false;
              _2756 = _2128;
              __branch_chain_2721 = true;
            } else {
              if (!(_109 == 97)) {
                _2755 = (_109 != 107);
                _2756 = _2128;
                __branch_chain_2721 = true;
              } else {
                _2953 = _1952;
                _2954 = _2001;
                _2955 = _1942;
                _2956 = _1943;
                _2957 = _1944;
                __branch_chain_2721 = false;
              }
            }
          }
        }
        if (__branch_chain_2721) {
          if (_2736.w < 1.0f) {
            _2760 = _weatherCheckFlag;
            if ((_2760 & 5) == 5) {
              if (_2736.y < 1.0f) {
                _2766 = (_109 == 36);
                if (!_2766) {
                  _2769 = _climateTextureSize.x;
                  _2770 = _climateTextureSize.y;
                  _2776 = _climateTextureOnePixelMeter.x;
                  _2777 = _climateTextureOnePixelMeter.y;
                  _2788 = __3__36__0__0__g_climateSandTex.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_2769) >> 1))) + ((_2729 + _1103) / _2776)) / ((float)((int)(_2769)))), (1.0f - ((((float)((int)((int)(_2770) >> 1))) + ((_2731 + _1105) / _2777)) / ((float)((int)(_2770)))))), 0.0f);
                  _2794 = _2788.x;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2795 = _2788.y;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2796 = _2788.z;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2797 = _2788.w;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                } else {
                  _2794 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2795 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2796 = 0.1f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2797 = 0.5f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                }
                _2799 = _paramGlobalSand.x;
                _2801 = _paramGlobalSand.y;
                _2804 = 1.0f - saturate(((_2730 + _1104) - _2799) / _2801);
                if (!(_2804 <= 0.0f)) {
                  _2807 = saturate(_2727);  // [sem: _2727_sat]
                  _2820 = ((_2795 * 0.33951f) + (_2794 * 0.61312f)) + (_2796 * 0.04737f);
                  _2821 = ((_2795 * 0.91636f) + (_2794 * 0.0702f)) + (_2796 * 0.01345f);
                  _2822 = ((_2795 * 0.10958f) + (_2794 * 0.02062f)) + (_2796 * 0.8698f);
                  _2827 = select(_2756, 1.0f, ((float)((bool)(saturate(dot(float3(_711, _712, _713), float3(0.0f, 1.0f, 0.0f))) > 0.5f))));
                  _2829 = _enableSandAO;
                  bool __defer_2806_2862 = false;
                  if (_2829 == 1) {
                    _2832 = 1.0f - _2736.x;  // [sem: _3__36__0__0__g_puddleMask_sampleLod_derived]
                    if (_2766) {
                      _2863 = ((((_2832 * 10.0f) * _2797) * _2804) * _2807);
                      __defer_2806_2862 = true;
                    } else {
                      _2843 = saturate(_2797 + -0.5f);  // [sem: expr_sat]
                      _2866 = _2820;
                      _2867 = _2821;
                      _2868 = _2822;
                      _2869 = ((((_2843 * 2.0f) * max((_2827 * _2736.x), min((_2807 * ((_2736.x * 7.0f) + 3.0f)), (_2843 * 40.0f)))) + (((_2832 * 10.0f) * _2807) * saturate((0.5f - _2797) * 2.0f))) * _2804);
                    }
                  } else {
                    _2861 = ((_2804 * _2797) * _2736.x) * _2827;
                    if (_2766) {
                      _2863 = _2861;
                      __defer_2806_2862 = true;
                    } else {
                      _2866 = _2820;
                      _2867 = _2821;
                      _2868 = _2822;
                      _2869 = _2861;  // [sem: _2863_sat]
                    }
                  }
                  if (__defer_2806_2862) {
                    _2866 = _2820;
                    _2867 = _2821;
                    _2868 = _2822;
                    _2869 = saturate(_2863);  // [sem: _2863_sat]
                  }
                } else {
                  _2866 = 0.0f;
                  _2867 = 0.0f;
                  _2868 = 0.0f;
                  _2869 = 0.0f;  // [sem: _2863_sat]
                }
                _2873 = ((1.0f - _2736.w) * (1.0f - _2736.y)) * _2869;
                _2874 = (_2873 > 0.0001f);
                if (_2874) {
                  if (_2756) {
                    _2877 = saturate(_2873);  // [sem: _2873_sat]
                    _2904 = (((sqrt(_2866 * _1942) - _1942) * _2877) + _1942);
                    _2905 = (((sqrt(_2867 * _1943) - _1943) * _2877) + _1943);
                    _2906 = (((sqrt(_2868 * _1944) - _1944) * _2877) + _1944);
                  } else {
                    _2904 = ((_2873 * (_2866 - _1942)) + _1942);
                    _2905 = ((_2873 * (_2867 - _1943)) + _1943);
                    _2906 = ((_2873 * (_2868 - _1944)) + _1944);
                  }
                } else {
                  _2904 = _1942;
                  _2905 = _1943;
                  _2906 = _1944;
                }
                if (and(_2766, _2874)) {
                  if (_2756) {
                    _2921 = (((sqrt(_2001 * 0.25f) - _2001) * saturate(_2873)) + _2001);
                    _2922 = _2904;
                    _2923 = _2905;
                    _2924 = _2906;
                  } else {
                    _2921 = ((_2873 * (0.25f - _2001)) + _2001);
                    _2922 = _2904;
                    _2923 = _2905;
                    _2924 = _2906;
                  }
                } else {
                  _2921 = _2001;
                  _2922 = _2904;
                  _2923 = _2905;
                  _2924 = _2906;
                }
              } else {
                _2921 = _2001;
                _2922 = _1942;
                _2923 = _1943;
                _2924 = _1944;
              }
              _2925 = saturate(_2922);  // [sem: _2922_sat]
              _2926 = saturate(_2923);  // [sem: _2923_sat]
              _2927 = saturate(_2924);  // [sem: _2924_sat]
              _2932 = (_2921 * (1.0f - _2727)) + _2727;
              _2935 = ((_2921 - _2932) * _2736.y) + _2932;
              _2942 = (((_2727 * _2727) * _2736.z) * ((float)((bool)(_2755)))) * saturate(dot(float3(_711, _712, _713), float3(0.0f, 1.0f, 0.0f)));
              _2943 = _2942 * -0.5f;
              _2953 = (_1952 - (_2727 * _1952));
              _2954 = (_2935 - (_2942 * _2935));
              _2955 = ((_2943 * _2925) + _2925);
              _2956 = ((_2943 * _2926) + _2926);
              _2957 = ((_2943 * _2927) + _2927);
            } else {
              _2953 = _1952;
              _2954 = _2001;
              _2955 = _1942;
              _2956 = _1943;
              _2957 = _1944;
            }
          } else {
            _2953 = _1952;
            _2954 = _2001;
            _2955 = _1942;
            _2956 = _1943;
            _2957 = _1944;
          }
        }
        _2964 = (half)(half(_2953));
        _2965 = (half)(half(_2954));
        _2966 = (half)(half(_2955));
        _2967 = (half)(half(_2956));
        _2968 = (half)(half(_2957));
        _2969 = _2727;
      } else {
        _2964 = _1137;
        _2965 = _1138;
        _2966 = _1139;
        _2967 = _1140;
        _2968 = _1141;
        _2969 = _2644;
      }
    } else {
      _2964 = _1137;
      _2965 = _1138;
      _2966 = _1139;
      _2967 = _1140;
      _2968 = _1141;
      _2969 = _2644;
    }
    _2971 = __3__36__0__0__g_sceneShadowColor.Load(int3(_91, _93, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    _2975 = float(_2971.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _2976 = float(_2971.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _2977 = float(_2971.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    [branch]
    if (_1109) {
      _2980 = __3__36__0__0__g_sceneNormal.Load(int3(_91, _93, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      _2996 = min(1.0f, ((((float)((uint)((uint)(_2980.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _2997 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2980.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _2998 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2980.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3000 = rsqrt(dot(float3(_2996, _2997, _2998), float3(_2996, _2997, _2998)));  // [sem: invLength]
      _3008 = (half)(half(_3000 * _2996));
      _3009 = (half)(half(_3000 * _2997));
      _3010 = (half)(half(_3000 * _2998));
    } else {
      _3008 = _275;
      _3009 = _276;
      _3010 = _277;
    }
    _3012 = _sunDirection.y;
    _3013 = (_3012 > 0.0f);
    bool __branch_chain_3007;
    if (_3013) {
      __branch_chain_3007 = true;
    } else {
      _3016 = _moonDirection.y;
      if (_3012 > _3016) {
        __branch_chain_3007 = true;
      } else {
        __branch_chain_3007 = false;
      }
    }
    if (__branch_chain_3007) {
      _3019 = _sunDirection.x;
      _3020 = _sunDirection.z;
      _3025 = _3019;
      _3026 = _3012;
      _3027 = _3020;
    } else {
      _3022 = _moonDirection.x;
      _3023 = _moonDirection.z;
      _3025 = _3022;
      _3026 = _3016;
      _3027 = _3023;
    }
    bool __defer_3024_3032 = false;
    if (_3013) {
      __defer_3024_3032 = true;
    } else {
      _3030 = _moonDirection.y;
      if (_3012 > _3030) {
        __defer_3024_3032 = true;
      } else {
        _3068 = _precomputedAmbient7.w;
        _3070 = _underwaterLightExtinction;
        if (!(_3070 == 0.0f)) {
          _3074 = _atmosphereSeaBaseline;
          _3076 = _viewPos.y;
          _3077 = _underwaterExtinctionStartDepth;
          _3080 = _underwaterExtinctionEndDepth;
          _3085 = saturate(((_3074 - _3077) - _3076) / (_3080 - _3077));  // [sem: expr_sat]
        } else {
          _3085 = 0.0f;  // [sem: expr_sat]
        }
        _3087 = _underwatertExtinctionScale.x;
        _3092 = _exposure0.x;
        _3094 = _inverseExposureBoostMax;
        _3100 = _moonDirection.x;
        _3101 = _moonDirection.z;
        _3102 = _sunDirection.x;
        _3103 = _sunDirection.z;
        _3109 = ((exp2(((-0.0f - ((_3070 * _3085) * _3087)) / min(_3094, max(1.0f, _3092))) * 1.442695f) * _3068) * (0.5f - (dot(float3(_3102, _3012, _3103), float3(_3100, _3030, _3101)) * 0.5f)));
      }
    }
    if (__defer_3024_3032) {
      _3034 = _precomputedAmbient7.y;
      _3036 = _underwaterLightExtinction;
      if (!(_3036 == 0.0f)) {
        _3040 = _atmosphereSeaBaseline;
        _3042 = _viewPos.y;
        _3043 = _underwaterExtinctionStartDepth;
        _3046 = _underwaterExtinctionEndDepth;
        _3051 = saturate(((_3040 - _3043) - _3042) / (_3046 - _3043));  // [sem: expr_sat]
      } else {
        _3051 = 0.0f;  // [sem: expr_sat]
      }
      _3053 = _underwatertExtinctionScale.x;
      _3058 = _exposure0.x;
      _3060 = _inverseExposureBoostMax;
      _3109 = (exp2(((-0.0f - ((_3036 * _3051) * _3053)) / min(_3060, max(1.0f, _3058))) * 1.442695f) * _3034);
    }
    _3111 = _earthRadius;
    _3113 = _viewPos.x;
    _3114 = _viewPos.y;
    _3115 = _viewPos.z;
    _3116 = _3113 + _1103;
    _3118 = (_3111 + _1104) + _3114;
    _3119 = _3115 + _1105;
    _3125 = sqrt(((_3116 * _3116) + (_3118 * _3118)) + (_3119 * _3119));
    _3130 = dot(float3((_3116 / _3125), (_3118 / _3125), (_3119 / _3125)), float3(_3025, _3026, _3027));
    _3132 = _atmosphereThickness;
    _3136 = min(max(((_3125 - _3111) / _3132), 16.0f), (_3132 + -16.0f));
    _3144 = max(_3136, 0.0f);
    _3151 = (-0.0f - sqrt((_3144 + (_3111 * 2.0f)) * _3144)) / (_3144 + _3111);
    if (_3130 > _3151) {
      _3174 = ((exp2(log2(saturate((_3130 - _3151) / (1.0f - _3151))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _3174 = ((exp2(log2(saturate((_3151 - _3130) / (_3151 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    _3178 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_3136 + -16.0f) / (_3132 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _3174), 0.0f);
    _3182 = _rayleighScatteringColor;
    _3195 = _mieAerosolDensity;
    _3196 = _mieAerosolAbsorption;
    _3200 = ((_3178.y * 2e-05f) * _3195) * (_3196 + 1.0f);
    _3202 = _ozoneRatio;
    _3218 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_3182)) >> 16) & 255)))) * 1.9607843e-07f) + (_3202 * 2.0556001e-06f)) * _3178.x) + _3200) * -1.442695f);
    _3219 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_3182)) >> 8) & 255)))) * 1.9607843e-07f) + (_3202 * 4.9788005e-06f)) * _3178.x) + _3200) * -1.442695f);
    _3220 = exp2(((((_3202 * 2.1360002e-07f) + (((float)((uint)((uint)(_3182 & 255)))) * 1.9607843e-07f)) * _3178.x) + _3200) * -1.442695f);
    _3236 = sqrt(_2006);
    _3238 = _cloudAltitude;
    _3244 = (_3238 - (max(((_3236 * _3236) + -400000.0f), 0.0f) * 1e-06f)) - _3114;
    _3252 = _cloudThickness;
    _3256 = (_3252 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_3026 > 0.0f))) - (int)((int)(uint)((int)(_3026 < 0.0f)))))) * 0.5f))) + _3244;
    if (_1104 < _3244) {
      _3259 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3025, _3026, _3027));
      _3265 = select((abs(_3259) < 1e-08f), 1e+08f, ((_3256 - dot(float3(0.0f, 1.0f, 0.0f), float3(_1103, _1104, _1105))) / _3259));
      _3271 = ((_3265 * _3025) + _1103);
      _3272 = _3256;
      _3273 = ((_3265 * _3027) + _1105);
    } else {
      _3271 = _1103;
      _3272 = _1104;
      _3273 = _1105;
    }
    _3284 = _cloudScatteringCoefficient;
    _3285 = _distanceScale;
    _3293 = saturate(abs(_3026) * 4.0f);  // [sem: expr_sat]
    _3295 = (_3293 * _3293) * exp2(((_3285 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_3271 * 5e-05f) + 0.5f), ((_3272 - _3244) / _3252), ((_3273 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_3284 / _3285));
    _3302 = ((1.0f - _3295) * saturate(((_1104 - _3252) - _3244) * 0.1f)) + _3295;
    _3303 = _3302 * (((_3219 * 0.33951f) + (_3218 * 0.61312f)) + (_3220 * 0.04737f));
    _3304 = _3302 * (((_3219 * 0.91636f) + (_3218 * 0.0702f)) + (_3220 * 0.01345f));
    _3305 = _3302 * (((_3219 * 0.10958f) + (_3218 * 0.02062f)) + (_3220 * 0.8698f));
    _3322 = _lightingParams.x;
    if (!(_607) || !(or(((uint)_109 < (uint)20), (_109 == 107)))) {
      _3330 = (_109 == 20);
    } else {
      _3330 = true;
    }
    if (_109 == 19) {
      _3339 = true;
      _3342 = _3339;
      _3343 = (_109 == 106);
    } else {
      _3333 = (_109 == 107);
      if (!or((_199 == 26), or(_2128, (_109 == 28)))) {
        _3339 = _3333;
        _3342 = _3339;
        _3343 = (_109 == 106);
      } else {
        _3342 = _3333;
        _3343 = true;
      }
    }
    _3344 = float(_3008);
    _3345 = float(_3009);
    _3346 = float(_3010);
    if (_109 == 97) {
      _3357 = ((int)((uint)((uint)((int)(min16uint)((int)(((int)(((uint16_t)(__3__36__0__0__g_sceneDecalMask.Load(int3(_91, _93, 0)))).x)) & 2)))) >> 1) + (int)(97));
    } else {
      _3357 = _109;
    }
    _3360 = (_3357 == 40);
    _3364 = float(saturate(_197));
    _3365 = _3364 * _3364;
    _3366 = _3365 * _3365;
    _3367 = _3366 * _3366;
    _3369 = _bufferSizeAndInvSize.z;
    _3370 = _bufferSizeAndInvSize.w;
    _3378 = ((_3367 * _3367) * select(or(or(_303, or(_3342, _3343)), _3360), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_3369 * _96), (_3370 * _97)), 0.0f))).y);
    _3383 = _3344 - (_3378 * _3344);
    _3384 = (_3378 * (1.0f - _3345)) + _3345;
    _3385 = _3346 - (_3378 * _3346);
    _3387 = rsqrt(dot(float3(_3383, _3384, _3385), float3(_3383, _3384, _3385)));  // [sem: invLength]
    _3388 = _3383 * _3387;
    _3389 = _3384 * _3387;
    _3390 = _3385 * _3387;
    bool __branch_chain_3356;
    if (_3013) {
      __branch_chain_3356 = true;
    } else {
      _3393 = _moonDirection.y;
      if (_3012 > _3393) {
        __branch_chain_3356 = true;
      } else {
        __branch_chain_3356 = false;
      }
    }
    if (__branch_chain_3356) {
      _3396 = _sunDirection.x;
      _3397 = _sunDirection.z;
      _3402 = _3396;
      _3403 = _3012;
      _3404 = _3397;
    } else {
      _3399 = _moonDirection.x;
      _3400 = _moonDirection.z;
      _3402 = _3399;
      _3403 = _3393;
      _3404 = _3400;
    }
    _3405 = _3322 * _3109;
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The game converts the direct beam's transmittance to working space a second time
    //              here: _3303/_3304/_3305 are already the working-space result of that same matrix
    //              applied to the exp2 transmittance triple, scaled by the cloud blend. The matrix
    //              has unit row sums, so applying it twice preserves luminance and only desaturates,
    //              most visibly at low sun where the beam is strongly tinted. On uses the single
    //              conversion so low-sun light keeps the colour of the sky it arrives through.
    _3406 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_3303 * _3405) : ((((_3303 * 0.61312f) + (_3304 * 0.33951f)) + (_3305 * 0.04737f)) * _3405);
    _3407 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_3304 * _3405) : ((((_3303 * 0.0702f) + (_3304 * 0.91636f)) + (_3305 * 0.01345f)) * _3405);
    _3408 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_3305 * _3405) : ((((_3303 * 0.02062f) + (_3304 * 0.10958f)) + (_3305 * 0.8698f)) * _3405);
    // RenoDX: <<< [Patch: DirectLightMatrixFix]
    _3409 = _3402 - _1142;
    _3410 = _3403 - _1144;
    _3411 = _3404 - _1146;
    _3413 = rsqrt(dot(float3(_3409, _3410, _3411), float3(_3409, _3410, _3411)));  // [sem: invLength]
    _3414 = _3413 * _3409;
    _3415 = _3413 * _3410;
    _3416 = _3413 * _3411;
    _3417 = dot(float3(_3344, _3345, _3346), float3(_3402, _3403, _3404));
    _3418 = dot(float3(_3388, _3389, _3390), float3(_3402, _3403, _3404));
    _3420 = saturate(dot(float3(_3388, _3389, _3390), float3(_1143, _1145, _1147)));  // [sem: expr_sat]
    _3422 = saturate(dot(float3(_3388, _3389, _3390), float3(_3414, _3415, _3416)));  // [sem: expr_sat]
    _3425 = saturate(dot(float3(_3402, _3403, _3404), float3(_3414, _3415, _3416)));  // [sem: expr_sat]
    _3427 = float(max(0.010002136h, _2965));
    _3428 = saturate(_3417);  // [sem: _3417_sat]
    _3429 = _3427 * _3427;
    _3430 = _3429 * _3429;
    _3431 = 1.0f - _3430;
    _3432 = 1.0f - _3425;
    _3433 = _3432 * _3432;
    _3436 = ((_3433 * _3433) * _3432) + _3425;
    _3437 = 1.0f - _3428;
    _3438 = _3437 * _3437;
    _3443 = 1.0f - _3420;
    _3444 = _3443 * _3443;
    _3472 = saturate((_3428 * 0.31830987f) * ((((((1.0f - ((_3438 * _3438) * (_3437 * 0.75f))) * (1.0f - ((_3444 * _3444) * (_3443 * 0.75f)))) - _3436) * saturate((_3431 * 2.2f) + -0.5f)) + _3436) + ((exp2(-0.0f - (max(((_3431 * 73.2f) + -21.2f), 8.9f) * sqrt(_3422))) * _3425) * ((((_3431 * 34.5f) + -59.0f) * _3431) + 24.5f))));
    _3473 = (_3357 == 108);
    _3474 = _3357 & 126;
    bool __branch_chain_3401;
    if (or((_3357 == 98), or(_3473, (_3474 == 96)))) {
      _3486 = true;
      __branch_chain_3401 = true;
    } else {
      if ((uint)((int)(_3357) + (int)(-105)) < (uint)2) {
        _3486 = _177;
        __branch_chain_3401 = true;
      } else {
        if (!((uint)((int)(_3357) + (int)(-11)) < (uint)9)) {
          _3486 = false;
          __branch_chain_3401 = true;
        } else {
          __branch_chain_3401 = false;
        }
      }
    }
    if (__branch_chain_3401) {
      if (or((_3357 == 65), or((_3357 == 107), _3486))) {
        _3494 = 0.0f;
      } else {
        _3494 = float(_2964);
      }
    } else {
      _3494 = 0.0f;
    }
    _3496 = ((_3357 & 123) == 51);
    _3497 = float(_2966);
    _3498 = float(_2967);
    _3499 = float(_2968);
    if (_3496) {
      _3506 = saturate(((_3498 + _3497) + _3499) * 1.2f);  // [sem: expr_sat]
    } else {
      _3506 = 1.0f;  // [sem: expr_sat]
    }
    _3512 = (0.7f / min(max(max(max(_3497, _3498), _3499), 0.01f), 0.7f)) * _3506;
    _3522 = (((_3512 * _3497) + -0.04f) * _3494) + 0.04f;
    _3523 = (((_3512 * _3498) + -0.04f) * _3494) + 0.04f;
    _3524 = (((_3512 * _3499) + -0.04f) * _3494) + 0.04f;
    _3525 = float(_2965);
    _3526 = (_3474 == 64);
    _3529 = ((((int)(uint)(_3526)) & _2652) == 0);
    if (_3529) {
      _3541 = saturate(exp2((_3525 * _3525) * (_113 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3531 = _cavityParams.z;
      _3541 = select((_3531 > 0.0f), 0.0f, 1.0f);  // [sem: expr_sat]
    }
    _3542 = select(_2671, 1.0f, _3541);
    if (_3526) {
      _3548 = (_3542 * _3522);
      _3549 = (_3542 * _3523);
      _3550 = (_3542 * _3524);
    } else {
      _3548 = _3522;
      _3549 = _3523;
      _3550 = _3524;
    }
    _3553 = saturate(1.0f - saturate(dot(float3(_1143, _1145, _1147), float3(_3414, _3415, _3416))));  // [sem: expr_sat]
    _3554 = _3553 * _3553;
    _3556 = (_3554 * _3554) * _3553;
    _3559 = _3556 * saturate(_3549 * 50.0f);
    _3560 = 1.0f - _3556;
    if (!_303) {
      _3568 = saturate(_3418);  // [sem: _3418_sat]
      _3569 = 1.0f - _3429;
      _3581 = (((_3430 * _3422) - _3422) * _3422) + 1.0f;
      _3585 = (_3430 / ((_3581 * _3581) * 3.1415927f)) * (0.5f / ((((_3569 * _3420) + _3429) * _3418) + (((_3569 * _3418) + _3429) * _3420)));
      _3599 = ((_3568 * _2975) * max((_3585 * ((_3560 * _3548) + _3559)), 0.0f));
      _3600 = ((_3568 * _2976) * max((_3585 * ((_3560 * _3549) + _3559)), 0.0f));
      _3601 = ((_3568 * _2977) * max((_3585 * ((_3560 * _3550) + _3559)), 0.0f));
    } else {
      _3599 = 0.0f;
      _3600 = 0.0f;
      _3601 = 0.0f;
    }
    if (or(_3330, (_3474 == 6))) {
      _3610 = ((max(0.0f, (0.3f - _3417)) * 0.23190688f) + _3472);
    } else {
      _3610 = _3472;
    }
    if (_3360) {
      _3617 = max(0.0f, (0.3f - _3417)) * 0.23190688f;
      _3625 = ((_3617 + _3610) * _2975);
      _3626 = ((_3617 + _3610) * _2976);
      _3627 = ((_3617 + _3610) * _2977);
    } else {
      _3625 = (_2975 * _3610);
      _3626 = (_2976 * _3610);
      _3627 = (_2977 * _3610);
    }
    _3631 = (_3625 * _3406) + (_1932 * _1874);
    _3632 = (_3626 * _3407) + (_1933 * _1874);
    _3633 = (_3627 * _3408) + (_1934 * _1874);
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
    if (FOLIAGE_TRANSMISSION > 0.0f && ((uint)(_109 - 12) < 7u)) {
      float3 _rndx_ft = FoliageTransmission(
          float3(_1143, _1145, _1147),
          float3(_3402, _3403, _3404),
          float3(_3344, _3345, _3346),
          _3417,
          float3(_2975, _2976, _2977),
          float3(_3406, _3407, _3408));
      _3631 += _rndx_ft.x;
      _3632 += _rndx_ft.y;
      _3633 += _rndx_ft.z;
    }
    // RenoDX: <<< [Patch: FoliageTransmission]
    _3635 = _frameNumber.x;
    _3636 = (uint)((uint)(_3635)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_3636)) + (uint)((uint)(_91)))) | (int)((int)((uint)((uint)(_3636)) + (uint)((uint)(_93))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_91) >> 5), ((int)(_93) >> 5))] = float4((half)(half(_3631)), (half)(half(_3632)), (half)(half(_3633)), 1.0f);
    }
    _3651 = ((uint)(_3357 & 24) > (uint)23);
    if (_3529) {
      _3668 = saturate(exp2((_3525 * _3525) * (_113 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3658 = _cavityParams.z;
      _3668 = select((_3658 > 0.0f), select(_178, 0.0f, _1135), 1.0f);  // [sem: expr_sat]
    }
    _3670 = _cavityParams.x;
    _3675 = _underwaterLightExtinction;
    if (!(_3675 == 0.0f)) {
      _3679 = _atmosphereSeaBaseline;
      _3681 = _viewPos.y;
      _3682 = _underwaterExtinctionStartDepth;
      _3685 = _underwaterExtinctionEndDepth;
      _3691 = (-0.0f - saturate(((_3679 - _3682) - _3681) / (_3685 - _3682)));
    } else {
      _3691 = -0.0f;
    }
    _3693 = _underwatertExtinctionScale.x;
    _3697 = _exposure0.x;
    _3699 = _inverseExposureBoostMax;
    _3703 = exp2((((_3691 * _3675) * _3693) / min(_3699, max(1.0f, _3697))) * 1.442695f);
    _3719 = select(_3526, 1.0f, (select((_3670 == 0.0f), 1.0f, _3668) * select(and(_177, _3651), (1.0f - _1135), 1.0f)));
    _3723 = min(60000.0f, ((((((_2685.x * _2678) + _2685.y) * _2630) * _2696) - min(0.0f, (-0.0f - ((_3406 * _3599) * _3703)))) * _3719));
    _3724 = min(60000.0f, ((((((_2685.x * _2679) + _2685.y) * _2631) * _2696) - min(0.0f, (-0.0f - ((_3407 * _3600) * _3703)))) * _3719));
    _3725 = min(60000.0f, ((((((_2685.x * _2680) + _2685.y) * _2632) * _2696) - min(0.0f, (-0.0f - ((_3408 * _3601) * _3703)))) * _3719));
    _3727 = _renderParams.x;
    _3728 = 1.0f - _3727;
    _3738 = float(half((_3727 * _3497) + _3728));
    _3739 = float(half((_3727 * _3498) + _3728));
    _3740 = float(half((_3727 * _3499) + _3728));
    if (_3496) {
      _3747 = saturate(((_3738 + _3739) + _3740) * 1.2f);  // [sem: expr_sat]
    } else {
      _3747 = 1.0f;  // [sem: expr_sat]
    }
    _3748 = float(_2964);
    _3754 = (0.7f / min(max(max(max(_3738, _3739), _3740), 0.01f), 0.7f)) * _3747;
    _3761 = ((_3754 * _3738) + -0.04f) * _3748;
    _3762 = ((_3754 * _3739) + -0.04f) * _3748;
    _3763 = ((_3754 * _3740) + -0.04f) * _3748;
    _3764 = _3761 + 0.04f;
    _3765 = _3762 + 0.04f;
    _3766 = _3763 + 0.04f;
    _3770 = (_3764 * _2685.x) + _2685.y;
    _3771 = (_3765 * _2685.x) + _2685.y;
    _3772 = (_3766 * _2685.x) + _2685.y;
    _3774 = (1.0f - _2685.y) - _2685.x;
    _3781 = ((0.96f - _3761) * 0.04761905f) + _3764;
    _3782 = ((0.96f - _3762) * 0.04761905f) + _3765;
    _3783 = ((0.96f - _3763) * 0.04761905f) + _3766;
    _3800 = saturate(1.0f - _2969);  // [sem: expr_sat]
    _3801 = (((_3770 * _3781) / (1.0f - (_3781 * _3774))) * _3774) * _3800;
    _3802 = (((_3771 * _3782) / (1.0f - (_3782 * _3774))) * _3774) * _3800;
    _3803 = (((_3772 * _3783) / (1.0f - (_3783 * _3774))) * _3774) * _3800;
    _3814 = float(1.0h - _2964);
    _3824 = half(((_3738 * _3814) * saturate((1.0f - _3801) - _3770)) + _3801);
    _3825 = half(((_3739 * _3814) * saturate((1.0f - _3802) - _3771)) + _3802);
    _3826 = half(((_3740 * _3814) * saturate((1.0f - _3803) - _3772)) + _3803);
    _3828 = _renderParams2.x;
    if (and(_3526, (_3828 == 0.0f))) {
      _3842 = true;
      _3843 = (half)(exp2((half)((half)(log2(_3824)) * 0.5h)));
      _3844 = (half)(exp2((half)((half)(log2(_3825)) * 0.5h)));
      _3845 = (half)(exp2((half)((half)(log2(_3826)) * 0.5h)));
    } else {
      _3842 = false;
      _3843 = _3824;
      _3844 = _3825;
      _3845 = _3826;
    }
    _3846 = float(_3843);
    _3847 = float(_3844);
    _3848 = float(_3845);
    _3849 = _3846 * _3631;
    _3850 = _3847 * _3632;
    _3851 = _3848 * _3633;
    _3861 = (_3849 * select(_3842, _3846, 1.0f)) + (_3723 * _3748);
    _3862 = (_3850 * select(_3842, _3847, 1.0f)) + (_3724 * _3748);
    _3863 = (_3851 * select(_3842, _3848, 1.0f)) + (_3725 * _3748);
    if (!or(or(or(_121, _123), _125), _127)) {
      _3865 = QuadReadLaneAt(_3861, 0);
      _3866 = QuadReadLaneAt(_3862, 0);
      _3867 = QuadReadLaneAt(_3863, 0);
      _3868 = QuadReadLaneAt(_3861, 1);
      _3869 = QuadReadLaneAt(_3862, 1);
      _3870 = QuadReadLaneAt(_3863, 1);
      _3874 = QuadReadLaneAt(_3861, 2);
      _3875 = QuadReadLaneAt(_3862, 2);
      _3876 = QuadReadLaneAt(_3863, 2);
      _3880 = QuadReadLaneAt(_3861, 3);
      _3881 = QuadReadLaneAt(_3862, 3);
      _3882 = QuadReadLaneAt(_3863, 3);
      _3890 = ((((_3868 + _3865) + _3874) + _3880) * 0.25f);
      _3891 = ((((_3869 + _3866) + _3875) + _3881) * 0.25f);
      _3892 = ((((_3870 + _3867) + _3876) + _3882) * 0.25f);
    } else {
      _3890 = _3861;
      _3891 = _3862;
      _3892 = _3863;
    }
    [branch]
    if ((((int)(_91) | (int)(_93)) & 1) == 0) {
      _3897 = dot(float3(_3890, _3891, _3892), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_91) >> 1), ((int)(_93) >> 1))] = float4(min(60000.0f, _3890), min(60000.0f, _3891), min(60000.0f, _3892), min(60000.0f, select((_1733 != 0), (-0.0f - _3897), _3897)));
    }
    if (_3651) {
      _3918 = and((_2964 == 0.0h), and(and((_3843 < 0.010002136h), (_3844 < 0.010002136h)), (_3845 < 0.010002136h)));
    } else {
      _3918 = false;
    }
    _3919 = (_3357 == 96);
    bool __defer_3917_3928 = false;
    if ((or(_3651, or(_3473, or(_3919, _3526)))) || ((!(or(_3651, or(_3473, or(_3919, _3526))))) && (and((_113 <= 10.0f), ((uint)((int)(_3357) + (int)(-97)) < (uint)2))))) {
      __defer_3917_3928 = true;
    } else {
      _3963 = (_3849 + _3723);
      _3964 = (_3850 + _3724);
      _3965 = (_3851 + _3725);
    }
    if (__defer_3917_3928) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_91, _93)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3723)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3724)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3725)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _2644)))))));
      _3947 = _enableSpecularBlur;
      bool __defer_3928_3954 = false;
      if (or(_3526, (_3947 != 0))) {
        if (!(_3357 == 65)) {
          __defer_3928_3954 = true;
        } else {
          _3963 = _3849;
          _3964 = _3850;
          _3965 = _3851;
        }
      } else {
        if (or(_3919, _3473)) {
          __defer_3928_3954 = true;
        } else {
          _3963 = _3849;
          _3964 = _3850;
          _3965 = _3851;
        }
      }
      if (__defer_3928_3954) {
        _3963 = (_3849 + _3723);
        _3964 = (_3850 + _3724);
        _3965 = (_3851 + _3725);
      }
    }
    _3966 = min(60000.0f, _3963);
    _3967 = min(60000.0f, _3964);
    _3968 = min(60000.0f, _3965);
    if (!_118) {
      [branch]
      if (_3918) {
        _3973 = __3__38__0__1__g_sceneColorUAV[int2(_91, _93)].x;
        _3974 = __3__38__0__1__g_sceneColorUAV[int2(_91, _93)].y;
        _3975 = __3__38__0__1__g_sceneColorUAV[int2(_91, _93)].z;
        _3980 = (_3973 + _3966);
        _3981 = (_3974 + _3967);
        _3982 = (_3975 + _3968);
      } else {
        _3980 = _3966;
        _3981 = _3967;
        _3982 = _3968;
      }
      _3984 = _renderParams.y;
      if (!(_3984 == 0.0f)) {
        _3988 = _exposure3.w;
        _3991 = dot(float3(_3980, _3981, _3982), float3(0.212671f, 0.71516f, 0.072169f));
        _3992 = min((max(0.01f, _3988) * 4096.0f), _3991);
        _3996 = max(1e-09f, _3991);
        _4001 = ((_3992 * _3980) / _3996);
        _4002 = ((_3992 * _3981) / _3996);
        _4003 = ((_3992 * _3982) / _3996);
      } else {
        _4001 = _3980;
        _4002 = _3981;
        _4003 = _3982;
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
        float _rndx_sceneAO = saturate(1.0f - _1979);
        float _rndx_ao = lerp(1.0f, _rndx_sceneAO, _rndx_directRatio * FOLIAGE_AO_STRENGTH);
        _4001 *= _rndx_ao;
        _4002 *= _rndx_ao;
        _4003 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_91, _93)] = float4(_4001, _4002, _4003, 1.0f);
    }
  }
}
