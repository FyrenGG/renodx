// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Imports the shared options and helpers used by this shader's RenoDX patches. This dependency-only prefix adds no native executable statement; removing it restores the native shader body byte-for-byte.
#include "../shared.h"
#include "diffuse_brdf.hlsli"
#include "foliage_common.hlsli"
#include "purkinje_common.hlsli"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

Texture2D<float4> __3__36__0__0__g_puddleMask : register(t140, space36);

Texture2D<float4> __3__36__0__0__g_climateSandTex : register(t141, space36);

Texture2D<uint16_t> __3__36__0__0__g_sceneDecalMask : register(t142, space36);

Texture2D<float2> __3__36__0__0__g_texNetDensity : register(t40, space36);

Texture3D<float> __3__36__0__0__g_texCloudVolumeShadow : register(t209, space36);

Texture2D<float4> __3__36__0__0__g_specularResult : register(t160, space36);

Texture2D<float2> __3__36__0__0__g_iblBrdfLookup : register(t155, space36);

Texture2D<uint2> __3__36__0__0__g_stencilPrev : register(t72, space36);

Texture2D<half4> __3__36__0__0__g_sceneDiffuse : register(t73, space36);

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

Texture2D<float> __3__36__0__0__g_depth : register(t62, space36);

Texture2D<uint> __3__36__0__0__g_depthOpaque : register(t84, space36);

Texture2D<uint> __3__36__0__0__g_depthOpaquePrev : register(t85, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t66, space36);

Texture2D<float4> __3__36__0__0__g_manyLightsMoments : register(t19, space36);

Texture2D<float> __3__36__0__0__g_specularRayHitDistance : register(t86, space36);

Texture2D<float> __3__36__0__0__g_caustic : register(t87, space36);

Texture2D<uint> __3__36__0__0__g_tiledManyLightsMasks : register(t21, space36);

ByteAddressBuffer __3__37__0__0__g_structureCounterBuffer : register(t25, space37);

Texture2D<half4> __3__36__0__0__g_sceneShadowColor : register(t68, space36);

Texture2D<float3> __3__36__0__0__g_glareSourceSpecularPrev : register(t93, space36);

RWTexture2D<float4> __3__38__0__1__g_diffuseHalfPrevUAV : register(u44, space38);

RWTexture2D<float4> __3__38__0__1__g_sceneColorUAV : register(u0, space38);

RWTexture2D<half4> __3__38__0__1__g_sceneSpecularUAV : register(u11, space38);

RWTexture2D<float3> __3__38__0__1__g_glareSourceSpecularUAV : register(u12, space38);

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
  float _333;
  float _334;
  float _335;
  bool _351;
  bool _374;
  bool _375;
  half _383;
  float _436;
  float _447;
  float _448;
  float _456;
  half _457;
  half _458;
  float _459;
  half _460;
  half _461;
  half _462;
  bool _495;
  float _504;
  float _545;
  float _546;
  float _637;
  float _715;
  float _897;
  float _898;
  float _899;
  float _900;
  int _901;
  float _1066;
  int _1067;
  float _1124;
  float _1163;
  float _1248;
  float _1249;
  float _1250;
  float _1251;
  float _1256;
  float _1282;
  half _1308;
  bool _1323;
  half _1330;
  float _1348;
  float _1449;
  float _1466;
  float _1470;
  float _1491;
  float _1597;
  bool _1598;
  float _1599;
  float _1614;
  float _1623;
  float _1640;
  float _1753;
  int _1754;
  int _1755;
  float _1756;
  float _1757;
  float _1758;
  float _1759;
  float _1916;
  float _1917;
  float _1918;
  float _1919;
  float _1999;
  float _2009;
  float _2010;
  float _2011;
  bool _2086;
  bool _2087;
  float _2125;
  float _2126;
  float _2127;
  float _2128;
  float _2194;
  float _2197;
  float _2198;
  float _2199;
  float _2200;
  float _2235;
  float _2236;
  float _2237;
  float _2252;
  float _2253;
  float _2254;
  float _2255;
  float _2284;
  float _2285;
  float _2286;
  float _2287;
  float _2288;
  half _2295;
  half _2296;
  half _2297;
  half _2298;
  half _2299;
  float _2300;
  half _2336;
  half _2337;
  half _2338;
  float _2353;
  float _2354;
  float _2355;
  float _2379;
  float _2413;
  float _2437;
  float _2502;
  float _2599;
  float _2600;
  float _2601;
  bool _2664;
  bool _2673;
  bool _2676;
  bool _2677;
  int _2691;
  float _2736;
  float _2737;
  float _2738;
  bool _2819;
  float _2827;
  float _2839;
  float _2874;
  float _2881;
  float _2882;
  float _2883;
  float _2932;
  float _2933;
  float _2934;
  float _2943;
  float _2958;
  float _2959;
  float _2960;
  float _3001;
  float _3024;
  float _3080;
  bool _3186;
  half _3187;
  half _3188;
  half _3189;
  float _3234;
  float _3235;
  float _3236;
  float _3279;
  float _3280;
  float _3281;
  float _3404;
  float _3405;
  float _3406;
  bool _3418;
  float _3463;
  float _3464;
  float _3465;
  float _3480;
  float _3481;
  float _3482;
  float _3501;
  float _3502;
  float _3503;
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
  half4 _310;
  float _314;
  float _315;
  float _316;
  float _318;
  half4 _322;
  float4 _337;
  bool _341;
  float _358;
  float _359;
  float _360;
  half2 _362;
  bool _367;
  float _385;
  float _387;
  float _389;
  float _390;
  float _391;
  float _392;
  float _394;
  float _395;
  float _396;
  float _397;
  float _399;
  float _400;
  float _401;
  float _402;
  float _404;
  float _405;
  float _406;
  float _407;
  float _423;
  float _424;
  float _425;
  float _426;
  float _428;
  bool _430;
  uint _438;
  half _449;
  bool _451;
  float _463;
  float _464;
  float _465;
  float _466;
  float _467;
  float _468;
  float _469;
  float _470;
  float _471;
  float _473;
  int _474;
  bool _475;
  float _506;
  float _507;
  float _508;
  float _510;
  float _511;
  float _512;
  float _514;
  float _515;
  float _516;
  float _518;
  float _519;
  float _520;
  float _532;
  float2 _539;
  float _548;
  float _550;
  float _551;
  float _552;
  float _553;
  float _554;
  float _562;
  float _564;
  float _565;
  float _568;
  float _569;
  int _572;
  int _573;
  float _574;
  float _575;
  float _578;
  float _579;
  float _580;
  float _581;
  int4 _584;
  int _607;
  float _628;
  float _629;
  float _630;
  float _632;
  float _633;
  float _634;
  float _643;
  float _644;
  float _645;
  float _646;
  float _647;
  float _648;
  float _652;
  float _669;
  float _670;
  float _673;
  bool _688;
  float _690;
  float _692;
  int _695;
  bool _696;
  float _699;
  float _700;
  float _701;
  float _721;
  float _723;
  float _728;
  float _729;
  float _730;
  float _731;
  float _732;
  float _733;
  float _734;
  float _735;
  float _737;
  float _750;
  float _751;
  float _752;
  float _753;
  bool _757;
  int _758;
  int _759;
  int _760;
  int _761;
  bool _783;
  int _785;
  bool _787;
  int _789;
  bool _791;
  int _793;
  bool _795;
  bool _808;
  bool _817;
  bool _839;
  int4 _903;
  float _922;
  float _923;
  float _924;
  float _926;
  float _931;
  float _946;
  float _947;
  float _948;
  float _950;
  float _955;
  float _970;
  float _971;
  float _972;
  float _974;
  float _979;
  float _994;
  float _995;
  float _996;
  float _998;
  float _1003;
  bool _1004;
  bool _1006;
  float _1008;
  float _1025;
  float _1026;
  float _1027;
  float _1028;
  float _1033;
  float _1035;
  float _1037;
  float _1039;
  float _1041;
  float _1042;
  float _1043;
  float _1044;
  int _1047;
  int _1048;
  int _1056;
  int _1058;
  float _1069;
  float _1071;
  float _1074;
  float _1077;
  uint _1078;
  half4 _1080;
  uint _1085;
  half4 _1086;
  half4 _1091;
  half4 _1096;
  float _1101;
  float _1110;
  float _1115;
  float _1126;
  float _1128;
  float _1129;
  float4 _1132;
  float _1137;
  float _1140;
  float _1142;
  float _1143;
  float _1144;
  float _1145;
  float _1158;
  float _1204;
  float _1205;
  float _1206;
  float _1222;
  float _1223;
  float _1224;
  float _1227;
  float _1243;
  float _1263;
  float _1264;
  float _1265;
  float _1273;
  float _1274;
  float _1275;
  float _1283;
  float _1289;
  float _1299;
  float _1300;
  float _1301;
  float _1303;
  float _1309;
  float _1331;
  float _1332;
  float _1336;
  float _1351;
  float _1352;
  float _1354;
  float _1355;
  float _1356;
  float _1358;
  float _1359;
  float _1360;
  float _1362;
  float _1363;
  float _1364;
  float _1366;
  float _1367;
  float _1368;
  float _1370;
  float _1374;
  float _1378;
  float _1380;
  float _1388;
  float _1389;
  float _1390;
  float _1391;
  float _1392;
  float _1393;
  float _1394;
  float _1401;
  float _1405;
  float _1406;
  float _1407;
  float _1408;
  float _1409;
  float _1411;
  float _1414;
  float _1440;
  float _1451;
  float _1457;
  bool _1458;
  float _1472;
  float _1476;
  float _1480;
  float _1492;
  float _1493;
  float _1506;
  float _1507;
  float _1508;
  float _1509;
  float _1526;
  float _1527;
  float _1528;
  float _1529;
  float _1549;
  float _1565;
  float _1567;
  float _1583;
  float _1600;
  float _1601;
  float _1619;
  float _1633;
  float _1641;
  float _1648;
  float _1649;
  float _1652;
  float _1653;
  int _1656;
  int _1657;
  float _1658;
  float _1659;
  float _1660;
  float _1661;
  float _1662;
  float _1663;
  float _1664;
  float _1665;
  float _1666;
  float _1667;
  float _1670;
  float _1673;
  int4 _1689;
  int _1696;
  float _1725;
  float _1726;
  float _1727;
  float _1728;
  uint _1760;
  half4 _1762;
  float _1775;
  uint _1781;
  half4 _1782;
  float _1795;
  half4 _1805;
  float _1818;
  half4 _1828;
  float _1841;
  float _1859;
  float _1860;
  float _1861;
  float _1870;
  float _1874;
  float _1875;
  float _1877;
  float _1884;
  float _1922;
  float _1924;
  float _1931;
  float _1935;
  float _1936;
  float _1943;
  float _1951;
  float _1961;
  float _1962;
  float _1963;
  float _1975;
  float _1980;
  bool _1981;
  int _1983;
  float _1989;
  float _2001;
  bool _2002;
  float _2003;
  float2 _2016;
  float _2027;
  float _2058;
  float _2060;
  float _2061;
  float _2062;
  float4 _2067;
  int _2091;
  bool _2097;
  int _2100;
  int _2101;
  float _2107;
  float _2108;
  float4 _2119;
  float _2130;
  float _2132;
  float _2135;
  float _2138;
  float _2151;
  float _2152;
  float _2153;
  float _2158;
  int _2160;
  float _2163;
  float _2174;
  float _2192;
  float _2204;
  bool _2205;
  float _2208;
  float _2256;
  float _2257;
  float _2258;
  float _2263;
  float _2266;
  float _2273;
  float _2274;
  half4 _2302;
  uint _2308;
  float _2324;
  float _2325;
  float _2326;
  float _2328;
  float _2340;
  bool _2341;
  float _2344;
  float _2347;
  float _2348;
  float _2350;
  float _2351;
  float _2358;
  float _2362;
  float _2364;
  float _2368;
  float _2370;
  float _2371;
  float _2374;
  float _2381;
  float _2386;
  float _2388;
  float _2396;
  float _2398;
  float _2402;
  float _2404;
  float _2405;
  float _2408;
  float _2415;
  float _2420;
  float _2422;
  float _2428;
  float _2429;
  float _2430;
  float _2431;
  float _2439;
  float _2441;
  float _2442;
  float _2443;
  float _2444;
  float _2446;
  float _2447;
  float _2453;
  float _2458;
  float _2460;
  float _2464;
  float _2472;
  float _2479;
  float2 _2506;
  int _2510;
  float _2523;
  float _2524;
  float _2528;
  float _2530;
  float _2546;
  float _2547;
  float _2548;
  float _2564;
  float _2566;
  float _2572;
  float _2580;
  float _2584;
  float _2587;
  float _2593;
  float _2612;
  float _2613;
  float _2621;
  float _2623;
  float _2630;
  float _2631;
  float _2632;
  float _2633;
  float _2649;
  float _2650;
  float _2651;
  float _2653;
  float _2654;
  float _2655;
  float _2656;
  bool _2667;
  float _2678;
  float _2679;
  float _2680;
  bool _2694;
  float _2698;
  float _2699;
  float _2700;
  float _2701;
  float _2703;
  float _2704;
  float _2712;
  float _2717;
  float _2718;
  float _2719;
  float _2721;
  float _2722;
  float _2723;
  float _2724;
  float _2727;
  float _2730;
  float _2731;
  float _2733;
  float _2734;
  float _2739;
  float _2740;
  float _2741;
  float _2742;
  float _2743;
  float _2744;
  float _2746;
  float _2747;
  float _2748;
  float _2749;
  float _2750;
  float _2751;
  float _2753;
  float _2755;
  float _2758;
  float _2760;
  float _2761;
  float _2762;
  float _2763;
  float _2764;
  float _2765;
  float _2766;
  float _2769;
  float _2770;
  float _2771;
  float _2776;
  float _2777;
  float _2805;
  bool _2806;
  int _2807;
  bool _2829;
  float _2830;
  float _2831;
  float _2832;
  float _2845;
  float _2855;
  float _2856;
  float _2857;
  float _2858;
  bool _2859;
  bool _2862;
  float _2864;
  float _2875;
  float _2886;
  float _2887;
  float _2889;
  float _2892;
  float _2893;
  float _2901;
  float _2902;
  float _2914;
  float _2918;
  float _2950;
  float _2964;
  float _2965;
  float _2966;
  int _2968;
  uint _2969;
  bool _2984;
  float _2991;
  float _3003;
  float _3008;
  float _3012;
  float _3014;
  float _3015;
  float _3018;
  float _3026;
  float _3030;
  float _3032;
  float _3036;
  float _3052;
  float _3056;
  float _3057;
  float _3058;
  float _3060;
  float _3061;
  float _3071;
  float _3072;
  float _3073;
  float _3081;
  float _3087;
  float _3094;
  float _3095;
  float _3096;
  float _3097;
  float _3098;
  float _3099;
  float _3103;
  float _3104;
  float _3105;
  float _3107;
  float _3114;
  float _3115;
  float _3116;
  float _3133;
  float _3134;
  float _3135;
  float _3136;
  float _3147;
  half _3157;
  half _3158;
  half _3159;
  float _3164;
  float _3172;
  float _3190;
  float _3191;
  float _3192;
  float _3193;
  float _3194;
  float _3195;
  float _3205;
  float _3206;
  float _3207;
  float _3209;
  float _3210;
  float _3211;
  float _3212;
  float _3213;
  float _3214;
  float _3218;
  float _3219;
  float _3220;
  float _3224;
  float _3225;
  float _3226;
  bool _3239;
  float _3241;
  float _3254;
  float _3255;
  float _3256;
  float _3257;
  float _3258;
  float _3259;
  float _3263;
  float _3264;
  float _3265;
  float _3269;
  float _3270;
  float _3271;
  int _3296;
  float _3301;
  float _3304;
  float _3311;
  float _3312;
  float _3313;
  float _3319;
  float _3323;
  float _3324;
  float _3325;
  float _3326;
  float _3327;
  float _3328;
  float _3332;
  float _3333;
  int _3335;
  int _3336;
  float _3337;
  float _3338;
  float _3339;
  float _3341;
  int _3345;
  int _3346;
  float _3366;
  float _3367;
  float _3369;
  float _3379;
  float3 _3384;
  float _3391;
  float _3392;
  float _3393;
  bool _3419;
  int _3447;
  float _3466;
  float _3467;
  float _3468;
  float _3473;
  float _3474;
  float _3475;
  float _3484;
  float _3488;
  float _3491;
  float _3492;
  float _3496;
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
    _302 = saturate((half)(((half)(((half)(_285 * 0.3395996h)) + ((half)(_284 * 0.61328125h)))) + ((half)(_286 * 0.04736328h))));
    _303 = saturate((half)(((half)(((half)(_285 * 0.9165039h)) + ((half)(_284 * 0.07019043h)))) + ((half)(_286 * 0.013450623h))));
    _304 = saturate((half)(((half)(((half)(_285 * 0.109558105h)) + ((half)(_284 * 0.020614624h)))) + ((half)(_286 * 0.8696289h))));
    _305 = (_112 == 24);
    _306 = (_112 == 29);
    _307 = or(_305, _306);
    _310 = __3__36__0__0__g_diffuseResult.Load(int3(_94, _96, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _314 = float(_310.x);  // [sem: _3__36__0__0__g_diffuseResult_load_derived]
    _315 = float(_310.y);  // [sem: _3__36__0__0__g_diffuseResult_load_derived]
    _316 = float(_310.z);  // [sem: _3__36__0__0__g_diffuseResult_load_derived]
    _318 = _renderParams2.y;
    [branch]
    if (_318 > 0.0f) {
      _322 = __3__36__0__0__g_sceneDiffuse.Load(int3(_94, _96, 0));  // [sem: _3__36__0__0__g_sceneDiffuse_load]
      _333 = (float(_322.x) + _314);
      _334 = (float(_322.y) + _315);
      _335 = (float(_322.z) + _316);
    } else {
      _333 = _314;
      _334 = _315;
      _335 = _316;
    }
    _337 = __3__36__0__0__g_specularResult.Load(int3(_94, _96, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _341 = ((uint)_112 > (uint)11);
    bool __defer_332_348 = false;
    if (_341) {
      if (!or(((uint)_112 < (uint)21), (_112 == 107))) {
        __defer_332_348 = true;
      } else {
        _351 = true;
      }
    } else {
      if (!(_202 == 6)) {
        __defer_332_348 = true;
      } else {
        _351 = true;
      }
    }
    if (__defer_332_348) {
      _351 = (_112 == 40);
    }
    _358 = -0.0f - min(0.0f, (-0.0f - _333));
    _359 = -0.0f - min(0.0f, (-0.0f - _334));
    _360 = -0.0f - min(0.0f, (-0.0f - _335));
    _362 = __3__36__0__0__g_sceneAO.Load(int3(_94, _96, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    bool __defer_350_373 = false;
    if (!(_112 == 96)) {
      _367 = (_112 == 108);
      if (_341) {
        if ((uint)_112 < (uint)20) {
          _383 = 0.0h;
        } else {
          _374 = ((uint)_112 < (uint)19);
          _375 = _367;
          if (or((_112 == 65), or(_374, or((_112 == 107), _375)))) {
            _383 = 0.0h;
          } else {
            _383 = (half)(select(_307, 0.0f, (half)(half(((float)((uint)((uint)(_139.y & 255)))) * 0.003921569f))));
          }
        }
      } else {
        if ((uint)_112 > (uint)10) {
          _383 = 0.0h;
        } else {
          _374 = false;
          _375 = _367;
          if (or((_112 == 65), or(_374, or((_112 == 107), _375)))) {
            _383 = 0.0h;
          } else {
            _383 = (half)(select(_307, 0.0f, (half)(half(((float)((uint)((uint)(_139.y & 255)))) * 0.003921569f))));
          }
        }
      }
    } else {
      _374 = false;
      _375 = true;
      __defer_350_373 = true;
    }
    if (__defer_350_373) {
      if (or((_112 == 65), or(_374, or((_112 == 107), _375)))) {
        _383 = 0.0h;
      } else {
        _383 = (half)(select(_307, 0.0f, (half)(half(((float)((uint)((uint)(_139.y & 255)))) * 0.003921569f))));
      }
    }
    _385 = (_104 * 2.0f) + -1.0f;
    _387 = 1.0f - (_105 * 2.0f);
    _389 = _invViewProjRelative[0].x;
    _390 = _invViewProjRelative[1].x;
    _391 = _invViewProjRelative[2].x;
    _392 = _invViewProjRelative[3].x;
    _394 = _invViewProjRelative[0].y;
    _395 = _invViewProjRelative[1].y;
    _396 = _invViewProjRelative[2].y;
    _397 = _invViewProjRelative[3].y;
    _399 = _invViewProjRelative[0].z;
    _400 = _invViewProjRelative[1].z;
    _401 = _invViewProjRelative[2].z;
    _402 = _invViewProjRelative[3].z;
    _404 = _invViewProjRelative[0].w;
    _405 = _invViewProjRelative[1].w;
    _406 = _invViewProjRelative[2].w;
    _407 = _invViewProjRelative[3].w;
    _423 = mad(_402, _115, mad(_397, _387, (_392 * _385))) + _407;
    _424 = (mad(_399, _115, mad(_394, _387, (_389 * _385))) + _404) / _423;
    _425 = (mad(_400, _115, mad(_395, _387, (_390 * _385))) + _405) / _423;
    _426 = (mad(_401, _115, mad(_396, _387, (_391 * _385))) + _406) / _423;
    _428 = rsqrt(dot(float3(_424, _425, _426), float3(_424, _425, _426)));  // [sem: invLength]
    _430 = ((uint)(_110.x & 24) > (uint)23);  // [sem: _3__36__0__0__g_stencil_load_derived]
    if (_430) {
      if (_306) {
        _436 = float(saturate(_272));
      } else {
        _436 = 0.0f;
      }
      _438 = (uint)((half)(_271 * 255.0h));
      if (_180) {
        _447 = select(((_438 & 128) != 0), 1.0f, 0.0f);
        _448 = (((float)((uint)((uint)(_438 & 127)))) * 0.007874016f);
      } else {
        _447 = 0.0f;
        _448 = 0.0f;
      }
      _449 = half(_448);
      _451 = (_449 > 0.99902344h);
      _456 = _447;
      _457 = _449;
      _458 = (half)(select(_307, 0.010002136f, _272));
      _459 = _436;
      _460 = (half)(select(_451, 1.0f, _302));
      _461 = (half)(select(_451, 1.0f, _303));
      _462 = (half)(select(_451, 1.0f, _304));
    } else {
      _456 = 0.0f;
      _457 = _383;
      _458 = _272;
      _459 = 0.0f;
      _460 = _302;
      _461 = _303;
      _462 = _304;
    }
    // RenoDX: >>> [Patch: FoliageColorCorrect] [Version: 1.16.00]
    // Description: Applies RenoDX foliage color shaping to foliage stencil materials (stencil ids
    //              12..18) right after the shader has resolved the direct-diffuse base color for the
    //              pixel. Vanilla foliage albedo reads flat and yellow-green under strong sun, so the
    //              helper re-balances hue and saturation. The shadow-map visibility term from
    //              g_sceneShadowColor is passed in so foliage that is shadowed is not pushed through
    //              the fully sunlit shaping curve, which would otherwise make shaded leaves glow.
    //              Gated by FOLIAGE_COLOR_CORRECT; at 0 the block does not execute.
    if (FOLIAGE_COLOR_CORRECT > 0.0f && ((uint)(_112 - 12) < 7u)) {
      float3 _rndx_fcBaseColor = float3(float(_460), float(_461), float(_462));
      half4 _rndx_fcShadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_94, _96, 0));
      float _rndx_fcShadowVis = saturate(dot(float3(_rndx_fcShadow.xyz), float3(0.2126f, 0.7152f, 0.0722f)));
      float3 _rndx_fcCorrected = FoliageColorCorrect(_rndx_fcBaseColor, _sunDirection.xyz, _rndx_fcShadowVis, float3(1.0f, 1.0f, 1.0f));
      float3 _rndx_fscColor = FoliageSelectiveColor(_rndx_fcCorrected);
      _460 = half(_rndx_fscColor.x);
      _461 = half(_rndx_fscColor.y);
      _462 = half(_rndx_fscColor.z);
    }
    // RenoDX: <<< [Patch: FoliageColorCorrect]
    _463 = float(_278);
    _464 = float(_279);
    _465 = float(_280);
    _466 = _428 * _424;
    _467 = -0.0f - _466;
    _468 = _428 * _425;
    _469 = -0.0f - _468;
    _470 = _428 * _426;
    _471 = -0.0f - _470;
    _473 = saturate(dot(float3(_467, _469, _471), float3(_463, _464, _465)));  // [sem: expr_sat]
    _474 = _110.x & 128;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _475 = (_474 == 0);
    if (_475) {
      bool __defer_476_492 = false;
      if ((uint)_112 > (uint)50) {
        if (!or(((_110.x & 125) == 105), ((uint)_112 < (uint)68))) {
          __defer_476_492 = true;
        } else {
          _495 = true;
        }
      } else {
        if ((uint)_112 > (uint)10) {
          if ((uint)_112 < (uint)20) {
            if (_202 == 14) {
              __defer_476_492 = true;
            } else {
              _495 = true;
            }
          } else {
            if (!((_110.x & 125) == 105)) {
              __defer_476_492 = true;
            } else {
              _495 = true;
            }
          }
        } else {
          __defer_476_492 = true;
        }
      }
      if (__defer_476_492) {
        _495 = (_112 == 98);
      }
    } else {
      _495 = true;
    }
    [branch]
    if (_430) {
      _504 = (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(_94, _96, 0)))).x) & 16777215)))) * 5.960465e-08f);
    } else {
      _504 = _107.x;
    }
    _506 = _projToPrevProj[0].x;
    _507 = _projToPrevProj[1].x;
    _508 = _projToPrevProj[3].x;
    _510 = _projToPrevProj[0].y;
    _511 = _projToPrevProj[1].y;
    _512 = _projToPrevProj[3].y;
    _514 = _projToPrevProj[0].z;
    _515 = _projToPrevProj[1].z;
    _516 = _projToPrevProj[3].z;
    _518 = _projToPrevProj[0].w;
    _519 = _projToPrevProj[1].w;
    _520 = _projToPrevProj[3].w;
    _532 = mad(_516, _504, mad(_512, _387, (_508 * _385))) + _520;
    if (_495) {
      _539 = __3__36__0__0__g_velocity.Load(int3(_94, _96, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _545 = (_539.x * 2.0f);
      _546 = (_539.y * 2.0f);
    } else {
      _545 = (((mad(_514, _504, mad(_510, _387, (_506 * _385))) + _518) / _532) - _385);
      _546 = (((mad(_515, _504, mad(_511, _387, (_507 * _385))) + _519) / _532) - _387);
    }
    _548 = _nearFarProj.x;
    _550 = _548 / max(1e-07f, _504);
    _551 = _545 * 0.5f;
    _552 = _546 * 0.5f;
    _553 = _551 + _104;
    _554 = _105 - _552;
    _562 = select(or(or((_553 < 0.0f), (_553 > 1.0f)), or((_554 < 0.0f), (_554 > 1.0f))), 1.0f, 0.0f);
    _564 = _bufferSizeAndInvSize.x;
    _565 = _bufferSizeAndInvSize.y;
    _568 = (_564 * _553) + -0.5f;
    _569 = (_565 * _554) + -0.5f;
    _572 = (int)(floor(_568));
    _573 = (int)(floor(_569));
    _574 = (float)((int)(_572));
    _575 = (float)((int)(_573));
    _578 = _bufferSizeAndInvSize.z;
    _579 = _bufferSizeAndInvSize.w;
    _580 = (_574 + 0.5f) * _578;
    _581 = (_575 + 0.5f) * _579;
    _584 = __3__36__0__0__g_depthOpaquePrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_580, _581));  // [sem: _3__36__0__0__g_depthOpaquePrev_gather]
    _607 = mad(((uint)((uint)(_584.w)) >> 24), 16777216, mad(((uint)((uint)(_584.z)) >> 24), 65536, mad(((uint)((uint)(_584.y)) >> 24), 256, ((uint)((uint)(_584.x)) >> 24))));
    if (_475) {
      bool __defer_608_626 = false;
      if ((uint)_112 > (uint)50) {
        if (!or((_112 == 98), or(((_110.x & 125) == 105), ((uint)_112 < (uint)68)))) {
          __defer_608_626 = true;
        } else {
          _637 = 0.0f;
        }
      } else {
        if ((uint)_112 > (uint)10) {
          if ((uint)_112 < (uint)20) {
            if (_202 == 14) {
              __defer_608_626 = true;
            } else {
              _637 = 0.0f;
            }
          } else {
            if (!((_110.x & 125) == 105)) {
              __defer_608_626 = true;
            } else {
              _637 = 0.0f;
            }
          }
        } else {
          __defer_608_626 = true;
        }
      }
      if (__defer_608_626) {
        _628 = _diffViewPosAccurate.x;
        _629 = _diffViewPosAccurate.y;
        _630 = _diffViewPosAccurate.z;
        _632 = _viewDir.x;
        _633 = _viewDir.y;
        _634 = _viewDir.z;
        _637 = dot(float3(_632, _633, _634), float3(_628, _629, _630));
      }
    } else {
      _637 = 0.0f;
    }
    _643 = _screenPercentage.x;
    _644 = _screenPercentage.y;
    _645 = _643 * 2.0f;
    _646 = _645 * abs(_104 + -0.5f);
    _647 = _644 * 2.0f;
    _648 = _647 * abs(_105 + -0.5f);
    _652 = sqrt(dot(float2(_646, _648), float2(_646, _648)) + 1.0f) * _550;
    _669 = _645 * abs(_553 + -0.5f);
    _670 = _647 * abs(_554 + -0.5f);
    _673 = sqrt(dot(float2(_669, _670), float2(_669, _670)) + 1.0f);
    _688 = or(((uint)((int)(_112) + (int)(-97)) < (uint)2), _351);
    _690 = _550 * _550;
    _692 = (_690 * select(_688, 0.5f, 0.2f)) + 1.0f;
    _695 = (int)(_112) + (int)(-51);
    _696 = ((uint)_695 < (uint)17);
    if (_696) {
      _699 = _diffViewPosAccurate.x;
      _700 = _diffViewPosAccurate.y;
      _701 = _diffViewPosAccurate.z;
      _715 = (1000.0f - (saturate((float)((bool)((sqrt(((_699 * _699) + (_700 * _700)) + (_701 * _701)) * 50.0f) > 1.0f))) * 875.0f));
    } else {
      _715 = 50.0f;
    }
    _721 = _temporalReprojectionParams.y;
    _723 = select(_696, 0.0f, ((max(0.0f, (_550 + -1.0f)) * 0.1f) * _721));
    _728 = max(0.0f, (abs(_652 - (_673 * ((_548 / max(1e-07f, (((float)((uint)((uint)(_584.x & 16777215)))) * 5.960465e-08f))) - _637))) - _723));
    _729 = max(0.0f, (abs(_652 - (_673 * ((_548 / max(1e-07f, (((float)((uint)((uint)(_584.y & 16777215)))) * 5.960465e-08f))) - _637))) - _723));
    _730 = max(0.0f, (abs(_652 - (_673 * ((_548 / max(1e-07f, (((float)((uint)((uint)(_584.z & 16777215)))) * 5.960465e-08f))) - _637))) - _723));
    _731 = max(0.0f, (abs(_652 - (_673 * ((_548 / max(1e-07f, (((float)((uint)((uint)(_584.w & 16777215)))) * 5.960465e-08f))) - _637))) - _723));
    _732 = _728 * _728;
    _733 = _729 * _729;
    _734 = _730 * _730;
    _735 = _731 * _731;
    _737 = (-1.442695f / ((_690 * 0.1f) + 1.0f)) * select(_688, 0.2f, _715);
    _750 = select((_732 > _692), 0.0f, exp2(_732 * _737));
    _751 = select((_733 > _692), 0.0f, exp2(_733 * _737));
    _752 = select((_734 > _692), 0.0f, exp2(_734 * _737));
    _753 = select((_735 > _692), 0.0f, exp2(_735 * _737));
    if (!_430) {
      _757 = or((_202 == 66), (_112 == 52));
      _758 = _607 & 127;
      _759 = _607 & 32512;
      _760 = _607 & 8323072;
      _761 = _607 & 2130706432;
      _783 = ((uint)((int)(_758) + (int)(-51)) < (uint)17);
      _785 = ((uint)((uint)(_607)) >> 8) & 127;
      _787 = ((uint)((int)(_785) + (int)(-51)) < (uint)17);
      _789 = ((uint)((uint)(_607)) >> 16) & 127;
      _791 = ((uint)((int)(_789) + (int)(-51)) < (uint)17);
      _793 = ((uint)((uint)(_607)) >> 24) & 127;
      _795 = ((uint)((int)(_793) + (int)(-51)) < (uint)17);
      _808 = or((_474 != 0), _696);
      _817 = (_112 == 6);
      _839 = ((uint)((int)(_112) + (int)(-105)) < (uint)3);
      _897 = (_750 * ((float)((bool)(and(or(_757, and((_758 != 52), ((_607 & 126) != 66))), (!or((_808 ^ or(((_607 & 128) != 0), _783)), or((_817 ^ (_758 == 6)), or((_696 ^ _783), (_839 ^ or((_758 == 107), ((uint)((int)(_758) + (int)(-105)) < (uint)2))))))))))));
      _898 = (_751 * ((float)((bool)(and(or(_757, and((_759 != 13312), ((_607 & 32256) != 16896))), (!or((_808 ^ or(((_607 & 32768) != 0), _787)), or((_817 ^ (_759 == 1536)), or((_696 ^ _787), (_839 ^ or(((_607 & 32000) == 26880), (_759 == 27136))))))))))));
      _899 = (_752 * ((float)((bool)(and(or(_757, and((_760 != 3407872), ((_607 & 8257536) != 4325376))), (!or((_808 ^ or(((_607 & 8388608) != 0), _791)), or((_817 ^ (_760 == 393216)), or((_696 ^ _791), (_839 ^ or(((_607 & 8192000) == 6881280), (_760 == 6946816))))))))))));
      _900 = (_753 * ((float)((bool)(and(or(_757, and((_761 != 872415232), ((_607 & 2113929216) != 1107296256))), (!or((_808 ^ or(((int)_607 < (int)0), _795)), or((_817 ^ (_761 == 100663296)), or((_696 ^ _795), (_839 ^ or(((_607 & 2097152000) == 1761607680), (_761 == 1778384896))))))))))));
      _901 = ((int)(uint)((int)(or(or((_761 == 671088640), ((uint)((int)(_793) + (int)(-12)) < (uint)9)), or(or((_760 == 2621440), ((uint)((int)(_789) + (int)(-12)) < (uint)9)), or(or((_758 == 40), ((uint)((int)(_758) + (int)(-12)) < (uint)9)), or((_759 == 10240), ((uint)((int)(_785) + (int)(-12)) < (uint)9))))))));
    } else {
      _897 = _750;
      _898 = _751;
      _899 = _752;
      _900 = _753;
      _901 = 0;
    }
    _903 = __3__36__0__0__g_sceneNormalPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_580, _581));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather]
    _922 = min(1.0f, ((((float)((uint)((uint)(_903.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _923 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_903.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _924 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_903.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _926 = rsqrt(dot(float3(_922, _923, _924), float3(_922, _923, _924)));  // [sem: invLength]
    _931 = saturate(dot(float3(_463, _464, _465), float3((_926 * _922), (_926 * _923), (_926 * _924))));  // [sem: expr_sat]
    _946 = min(1.0f, ((((float)((uint)((uint)(_903.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _947 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_903.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _948 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_903.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _950 = rsqrt(dot(float3(_946, _947, _948), float3(_946, _947, _948)));  // [sem: invLength]
    _955 = saturate(dot(float3(_463, _464, _465), float3((_950 * _946), (_950 * _947), (_950 * _948))));  // [sem: expr_sat]
    _970 = min(1.0f, ((((float)((uint)((uint)(_903.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _971 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_903.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _972 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_903.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _974 = rsqrt(dot(float3(_970, _971, _972), float3(_970, _971, _972)));  // [sem: invLength]
    _979 = saturate(dot(float3(_463, _464, _465), float3((_974 * _970), (_974 * _971), (_974 * _972))));  // [sem: expr_sat]
    _994 = min(1.0f, ((((float)((uint)((uint)(_903.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _995 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_903.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _996 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_903.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _998 = rsqrt(dot(float3(_994, _995, _996), float3(_994, _995, _996)));  // [sem: invLength]
    _1003 = saturate(dot(float3(_463, _464, _465), float3((_998 * _994), (_998 * _995), (_998 * _996))));  // [sem: expr_sat]
    _1004 = (_202 == 66);
    _1006 = (_112 == 52);
    _1008 = select(or(_1006, or(_1004, _688)), 0.01f, 1.0f);
    _1025 = _568 - _574;
    _1026 = _569 - _575;
    _1027 = 1.0f - _1025;
    _1028 = 1.0f - _1026;
    _1033 = (_1027 * _1026) * _897;
    _1035 = (_1026 * _1025) * _898;
    _1037 = (_1028 * _1025) * _899;
    _1039 = (_1028 * _1027) * _900;
    _1041 = saturate(select(_430, 1.0f, (pow(_979, _1008))) * _1033);  // [sem: expr_sat]
    _1042 = saturate(select(_430, 1.0f, (pow(_1003, _1008))) * _1035);  // [sem: expr_sat]
    _1043 = saturate(select(_430, 1.0f, (pow(_955, _1008))) * _1037);  // [sem: expr_sat]
    _1044 = saturate(select(_430, 1.0f, (pow(_931, _1008))) * _1039);  // [sem: expr_sat]
    _1047 = asint(__3__37__0__0__g_structureCounterBuffer.Load(8));
    _1048 = WaveReadLaneFirst(_1047);
    [branch]
    if (!(_1048 == 0)) {
      _1056 = (((uint)(__3__36__0__0__g_tiledManyLightsMasks.Load(int3(((int)(_94) >> 5), ((int)(_96) >> 5), 0)))).x) & 4;
      _1058 = (uint)((uint)(_1056)) >> 2;
      if (!(_1056 == 0)) {
        _1066 = max((saturate(dot(float3(_358, _359, _360), float3(0.212671f, 0.71516f, 0.072169f)) * 0.01f) * 0.875f), _562);
        _1067 = _1058;
      } else {
        _1066 = _562;
        _1067 = _1058;
      }
    } else {
      _1066 = _562;
      _1067 = 0;
    }
    _1069 = _temporalReprojectionParams.w;
    _1071 = _environmentLightingHistory[1].w;
    _1074 = _renderParams.y;
    _1077 = saturate(max(_1066, ((_1071 + _1069) + _1074)));  // [sem: expr_sat]
    _1078 = (uint)((uint)(_573)) + (uint)(1);
    _1080 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_572, _1078, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1085 = (uint)((uint)(_572)) + (uint)(1);
    _1086 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1085, _1078, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1091 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1085, _573, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1096 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_572, _573, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1101 = dot(float4(_1041, _1042, _1043, _1044), float4(1.0f, 1.0f, 1.0f, 1.0f));
    _1110 = saturate(dot(float4(_1041, _1042, _1043, _1044), float4(float(_1080.w), float(_1086.w), float(_1091.w), float(_1096.w))) * (1.0f / max(1.0f, _1101)));
    _1115 = sqrt((_546 * _546) + (_545 * _545)) * 50.0f;
    if (_696) {
      _1124 = saturate(1.0f - _1115);  // [sem: expr_sat]
    } else {
      _1124 = (1.0f - (saturate(_1115) * 0.5f));  // [sem: expr_sat]
    }
    _1126 = _bufferSizeAndInvSize.w;
    _1128 = max(1.0f, (_1126 * 2160.0f));
    _1129 = select(_305, 1.0f, _1110);
    _1132 = __3__36__0__0__g_manyLightsMoments.SampleLevel(__3__40__0__0__g_sampler, float2(_104, _105), 0.0f);  // [sem: _3__36__0__0__g_manyLightsMoments_sampleLod]
    _1137 = saturate(_1132.w);  // [sem: expr_sat]
    _1140 = 1.0f / max(1e-06f, _1101);
    _1142 = _1140 * _1041;
    _1143 = _1140 * _1042;
    _1144 = _1140 * _1043;
    _1145 = _1140 * _1044;
    if (!((_1140 * _1101) == 0.0f)) {
      _1158 = _renderParams.z;
      _1163 = saturate(saturate(max(_1077, (1.0f / ((min(31.0f, ((_1124 * 15.0f) * _1128)) * saturate((_1129 * _1129) * 4.0f)) + 1.0f))) + _1158));
    } else {
      _1163 = 1.0f;  // [sem: expr_sat]
    }
    _1204 = _exposure4.x;
    _1205 = 1.0f / _1204;
    _1206 = _exposure4.y;
    _1222 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1145 * float(_1096.x)) + ((_1144 * float(_1091.x)) + ((_1142 * float(_1080.x)) + (_1143 * float(_1086.x))))))) * _1206)))));
    _1223 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1145 * float(_1096.y)) + ((_1144 * float(_1091.y)) + ((_1142 * float(_1080.y)) + (_1143 * float(_1086.y))))))) * _1206)))));
    _1224 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1145 * float(_1096.z)) + ((_1144 * float(_1091.z)) + ((_1142 * float(_1080.z)) + (_1143 * float(_1086.z))))))) * _1206)))));
    if (_1074 == 0.0f) {
      _1227 = dot(float3(_1222, _1223, _1224), float3(0.212671f, 0.71516f, 0.072169f));
      _1243 = ((min(_1227, _1132.y) / max(1e-06f, _1227)) * _1137) + saturate(1.0f - _1137);
      _1248 = saturate(((_1137 * 0.5f) * saturate(((_1132.x - _1227) * 2.0f) / max(1e-06f, _1132.x))) + _1163);  // [sem: expr_sat]
      _1249 = (_1243 * _1222);
      _1250 = (_1243 * _1223);
      _1251 = (_1243 * _1224);
    } else {
      _1248 = _1163;  // [sem: expr_sat]
      _1249 = _1222;
      _1250 = _1223;
      _1251 = _1224;
    }
    if (!_305) {
      _1256 = saturate(_1110 + 0.0625f);  // [sem: expr_sat]
    } else {
      _1256 = 0.0f;  // [sem: expr_sat]
    }
    _1263 = ((_358 - _1249) * _1248) + _1249;
    _1264 = ((_359 - _1250) * _1248) + _1250;
    _1265 = ((_360 - _1251) * _1248) + _1251;
    __3__38__0__1__g_diffuseResultUAV[int2(_94, _96)] = float4((half)(half(_1263)), (half)(half(_1264)), (half)(half(_1265)), (half)(half(_1256)));
    _1273 = float(_460);
    _1274 = float(_461);
    _1275 = float(_462);
    if ((_110.x & 123) == 51) {
      _1282 = saturate(((_1274 + _1273) + _1275) * 1.2f);  // [sem: expr_sat]
    } else {
      _1282 = 1.0f;  // [sem: expr_sat]
    }
    _1283 = float(_457);
    _1289 = (0.7f / min(max(max(max(_1273, _1274), _1275), 0.01f), 0.7f)) * _1282;
    _1299 = (((_1289 * _1273) + -0.04f) * _1283) + 0.04f;
    _1300 = (((_1289 * _1274) + -0.04f) * _1283) + 0.04f;
    _1301 = (((_1289 * _1275) + -0.04f) * _1283) + 0.04f;
    _1303 = select(_430, 1.0f, float(_362.y));
    if (!_430) {
      _1308 = (half)(saturate((half)(1.0h - (half)(_362.x))));  // [sem: _3__36__0__0__g_sceneAO_load_derived]
    } else {
      _1308 = 1.0h;  // [sem: _3__36__0__0__g_sceneAO_load_derived]
    }
    _1309 = float(_1308);
    if (!or((_112 == 98), or((_202 == 96), (_112 == 108)))) {
      if ((uint)((int)(_112) + (int)(-105)) < (uint)2) {
        _1323 = _180;
        _1330 = (half)(select(or((_112 == 65), or((_112 == 107), _1323)), 0.0f, _457));
      } else {
        if (!((uint)((int)(_112) + (int)(-11)) < (uint)9)) {
          _1323 = false;
          _1330 = (half)(select(or((_112 == 65), or((_112 == 107), _1323)), 0.0f, _457));
        } else {
          _1330 = 0.0h;
        }
      }
    } else {
      _1330 = 0.0h;
    }
    _1331 = float(_458);
    _1332 = max(0.1f, _1331);
    _1336 = (_426 * _426) + (_424 * _424);
    [branch]
    if (_458 < 0.099975586h) {
      _1348 = ((__3__36__0__0__g_specularRayHitDistance.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_104, _105), 0.0f)).x);
    } else {
      _1348 = min(1000.0f, (sqrt(_1336 + (_425 * _425)) * 2.0f));
    }
    _1351 = _nearFarProj.x;
    _1352 = _1351 / (_1348 + _116);
    _1354 = _projToPrevProj[0].x;
    _1355 = _projToPrevProj[1].x;
    _1356 = _projToPrevProj[3].x;
    _1358 = _projToPrevProj[0].y;
    _1359 = _projToPrevProj[1].y;
    _1360 = _projToPrevProj[3].y;
    _1362 = _projToPrevProj[0].z;
    _1363 = _projToPrevProj[1].z;
    _1364 = _projToPrevProj[3].z;
    _1366 = _projToPrevProj[0].w;
    _1367 = _projToPrevProj[1].w;
    _1368 = _projToPrevProj[3].w;
    _1370 = mad(_1358, _387, (_1354 * _385));
    _1374 = mad(_1359, _387, (_1355 * _385));
    _1378 = mad(_1360, _387, (_1356 * _385));
    _1380 = mad(_1364, _1352, _1378) + _1368;
    _1388 = mad(_1364, _107.x, _1378) + _1368;
    _1389 = (mad(_1362, _107.x, _1370) + _1366) / _1388;
    _1390 = (mad(_1363, _107.x, _1374) + _1367) / _1388;
    _1391 = _1389 - _385;
    _1392 = _1390 - _387;
    _1393 = ((mad(_1362, _1352, _1370) + _1366) / _1380) - _1389;
    _1394 = ((mad(_1363, _1352, _1374) + _1367) / _1380) - _1390;
    _1401 = _renderParams.y;
    _1405 = select(or(_306, or(_203, (_1401 > 0.0f))), 1.0f, _1303);
    _1406 = _1405 * _337.x;
    _1407 = _1405 * _337.y;
    _1408 = _1405 * _337.z;
    _1409 = float(_1330);
    _1411 = _cavityParams.y;
    _1414 = min(max((_1411 + -1.0f), 0.0f), 2.0f);
    _1440 = saturate(saturate(1.0f - (((_1409 * _116) / max(0.001f, _473)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_1414 * 0.075f)) + max(0.02f, _1331)) + (saturate(_116 * 0.025f) * 0.1f)) * min(max((_116 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_1409) * 0.75f)));
    if (_112 == 64) {
      _1449 = ((saturate(_116 * 0.25f) * (_1440 + -0.39990234f)) + 0.39990234f);
    } else {
      _1449 = _1440;
    }
    _1451 = (_1414 * 16.0f) + 16.0f;
    _1457 = select((_1414 > 1.0f), 0.0f, saturate((1.0f / _1451) * (_116 - _1451)));
    _1458 = (_112 == 105);
    if (_1458) {
      _1466 = 1.0f;
      _1470 = select((_112 == 65), 0.0f, _1466);
    } else {
      if (!_430) {
        _1466 = select((_112 == 107), 1.0f, ((_1457 + _1449) - (_1457 * _1449)));
        _1470 = select((_112 == 65), 0.0f, _1466);
      } else {
        _1470 = 0.0f;
      }
    }
    _1472 = _lightingParams.y;
    _1476 = saturate(_116 * 0.0625f);  // [sem: expr_sat]
    _1480 = saturate(1.0f - (select((_1472 == 0.0f), 0.0f, _1470) * _1476)) * saturate(sqrt((_1394 * _1394) + (_1393 * _1393)));
    bool __defer_1469_1488 = false;
    if ((uint)_112 > (uint)50) {
      if (and(((uint)_112 < (uint)68), or(_1004, _1006))) {
        __defer_1469_1488 = true;
      } else {
        _1491 = _1332;
      }
    } else {
      if (_1004) {
        __defer_1469_1488 = true;
      } else {
        _1491 = _1332;
      }
    }
    if (__defer_1469_1488) {
      _1491 = max(0.9f, _1332);
    }
    _1492 = _1491 * _1491;
    _1493 = _1492 * _1492;
    _1506 = (((_1493 * _979) - _979) * _979) + 1.0f;
    _1507 = (((_1493 * _1003) - _1003) * _1003) + 1.0f;
    _1508 = (((_1493 * _955) - _955) * _955) + 1.0f;
    _1509 = (((_1493 * _931) - _931) * _931) + 1.0f;
    _1526 = select(_306, 1.0f, saturate((_1493 / (_1506 * _1506)) * _979));
    _1527 = select(_306, 1.0f, saturate((_1493 / (_1507 * _1507)) * _1003));
    _1528 = select(_306, 1.0f, saturate((_1493 / (_1508 * _1508)) * _955));
    _1529 = select(_306, 1.0f, saturate((_1493 / (_1509 * _1509)) * _931));
    _1549 = (((((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1085, _1078, 0))).x) * saturate(_1035)) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_572, _1078, 0))).x) * saturate(_1033))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1085, _573, 0))).x) * saturate(_1037))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_572, _573, 0))).x) * saturate(_1039));
    _1565 = exp2(log2(saturate(max(((1.0f - _1332) * 0.75f), (1.0f - _473)))) * 0.1f);
    _1567 = (_1332 * _1332) + 1.001f;
    _1583 = select(_306, 1.0f, saturate((_1128 * _1128) * exp2(((((_1480 * 40.0f) * ((_1565 + _1567) / (_1567 - _1565))) + 1.0f) * 0.5f) * log2(saturate(_1332 * 1.5f)))));
    if (or(((uint)((int)(_112) + (int)(-12)) < (uint)9), or((_112 == 40), (_901 != 0)))) {
      _1597 = ((saturate(_116 * 0.005f) * (_1583 + -1.0f)) + 1.0f);
      _1598 = false;
      _1599 = max(0.25f, _1549);
    } else {
      _1597 = _1583;
      _1598 = true;
      _1599 = _1549;
    }
    _1600 = _545 - _1391;
    _1601 = _546 - _1392;
    if (or(_696, and(_495, _1598))) {
      _1614 = (31.0f - (saturate(sqrt((_1601 * _1601) + (_1600 * _1600)) * 200.0f) * 24.0f));
    } else {
      _1614 = 63.0f;
    }
    _1619 = (_1332 * 3.0f) * saturate(1.0f - (_1480 * 20.0f));
    if (_696) {
      _1623 = max(3.0f, _1619);
    } else {
      _1623 = _1619;
    }
    _1633 = _renderParams.z;
    if (_1633 > 0.0f) {
      _1640 = saturate((_1480 * 200.0f) + 0.125f);  // [sem: expr_sat]
    } else {
      _1640 = 0.0f;  // [sem: expr_sat]
    }
    _1641 = max(max(saturate(_1077), min(0.25f, saturate(max(0.0f, (1.0f / (max(_1623, ((_1599 * _1597) * _1614)) + 1.0f)))))), _1640);
    [branch]
    if (_430) {
      _1648 = _bufferSizeAndInvSize.x;
      _1649 = _bufferSizeAndInvSize.y;
      _1652 = (_1648 * ((_1391 * 0.5f) + _104)) + -0.5f;
      _1653 = (_1649 * (_105 - (_1392 * 0.5f))) + -0.5f;
      _1656 = (int)(floor(_1652));
      _1657 = (int)(floor(_1653));
      _1658 = (float)((int)(_1656));
      _1659 = (float)((int)(_1657));
      _1660 = _1652 - _1658;
      _1661 = _1653 - _1659;
      _1662 = 1.0f - _1660;
      _1663 = 1.0f - _1661;
      _1664 = _1663 * _1662;
      _1665 = _1663 * _1660;
      _1666 = _1662 * _1661;
      _1667 = _1661 * _1660;
      [branch]
      if (_306) {
        _1670 = _bufferSizeAndInvSize.w;
        _1673 = _bufferSizeAndInvSize.z;
        _1689 = __3__36__0__0__g_stencilPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(((_1658 + 0.5f) * _1673), ((_1659 + 0.5f) * _1670)));
        _1696 = mad(_1689.w, 16777216, mad(_1689.z, 65536, mad(_1689.y, 256, _1689.x)));
        _1725 = saturate(((float)((bool)(and(((uint)(_1696 & 24) > (uint)23), ((_1696 & 127) != 24))))) * saturate((_1526 * _897) * _1666));
        _1726 = saturate(((float)((bool)(and(((uint)(_1696 & 6144) > (uint)5888), ((_1696 & 32512) != 6144))))) * saturate((_1527 * _898) * _1667));
        _1727 = saturate(((float)((bool)(and(((uint)(_1696 & 1572864) > (uint)1507328), ((_1696 & 8323072) != 1572864))))) * saturate((_1528 * _899) * _1665));
        _1728 = saturate(((float)((bool)(and(((uint)(_1696 & 402653184) > (uint)385875968), ((_1696 & 2130706432) != 402653184))))) * saturate((_1529 * _900) * _1664));
        _1753 = max(saturate(min(max(((_459 / (((_116 * _116) * 0.005f) + 1.0f)) + (_1480 * 500.0f)), 0.03125f), 0.5f) + _1641), saturate(1.0f - dot(float4(_1725, _1726, _1727, _1728), float4(1.0f, 1.0f, 1.0f, 1.0f))));
        _1754 = _1656;
        _1755 = _1657;
        _1756 = _1725;  // [sem: expr_sat]
        _1757 = _1726;  // [sem: expr_sat]
        _1758 = _1727;  // [sem: expr_sat]
        _1759 = _1728;  // [sem: expr_sat]
      } else {
        _1753 = (saturate((sqrt((_1392 * _1392) + (_1391 * _1391)) * 50.0f) + 0.125f) * 0.875f);
        _1754 = _1656;
        _1755 = _1657;
        _1756 = _1666;  // [sem: expr_sat]
        _1757 = _1667;  // [sem: expr_sat]
        _1758 = _1665;  // [sem: expr_sat]
        _1759 = _1664;  // [sem: expr_sat]
      }
    } else {
      _1753 = _1641;
      _1754 = _572;
      _1755 = _573;
      _1756 = saturate(_1526 * _1033);  // [sem: expr_sat]
      _1757 = saturate(_1527 * _1035);  // [sem: expr_sat]
      _1758 = saturate(_1528 * _1037);  // [sem: expr_sat]
      _1759 = saturate(_1529 * _1039);  // [sem: expr_sat]
    }
    _1760 = (uint)((uint)(_1755)) + (uint)(1);
    _1762 = __3__36__0__0__g_specularResultPrev.Load(int3(_1754, _1760, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _1775 = ((float)((bool)(!(_430 ^ ((half)(_1762.w) < 0.0h))))) * _1756;
    _1781 = (uint)((uint)(_1754)) + (uint)(1);
    _1782 = __3__36__0__0__g_specularResultPrev.Load(int3(_1781, _1760, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _1795 = ((float)((bool)(!(_430 ^ ((half)(_1782.w) < 0.0h))))) * _1757;
    _1805 = __3__36__0__0__g_specularResultPrev.Load(int3(_1781, _1755, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _1818 = ((float)((bool)(!(_430 ^ ((half)(_1805.w) < 0.0h))))) * _1758;
    _1828 = __3__36__0__0__g_specularResultPrev.Load(int3(_1754, _1755, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _1841 = ((float)((bool)(!(_430 ^ ((half)(_1828.w) < 0.0h))))) * _1759;
    _1859 = -0.0f - min(0.0f, (-0.0f - ((((_1775 * float(_1762.x)) + (_1795 * float(_1782.x))) + (_1818 * float(_1805.x))) + (_1841 * float(_1828.x)))));
    _1860 = -0.0f - min(0.0f, (-0.0f - ((((_1775 * float(_1762.y)) + (_1795 * float(_1782.y))) + (_1818 * float(_1805.y))) + (_1841 * float(_1828.y)))));
    _1861 = -0.0f - min(0.0f, (-0.0f - ((((_1775 * float(_1762.z)) + (_1795 * float(_1782.z))) + (_1818 * float(_1805.z))) + (_1841 * float(_1828.z)))));
    _1870 = max(_1753, select(_696, 0.0f, (saturate(max(0.0f, saturate(((1.0f - _1303) - _1309) * 2.0f))) * 0.25f)));
    if (!or(_430, (!(_1401 == 0.0f)))) {
      _1874 = dot(float3(_1859, _1860, _1861), float3(0.212671f, 0.71516f, 0.072169f));
      _1875 = dot(float3(_1406, _1407, _1408), float3(0.212671f, 0.71516f, 0.072169f));
      _1877 = 1.0f / max(1e-06f, _1875);
      _1884 = ((min(_1874, _1132.z) / max(1e-09f, _1874)) * _1137) + saturate(1.0f - _1137);
      _1916 = max(max(max(_1870, ((_1137 * 0.5f) * saturate((((_1331 * 1000.0f) * _1480) * ((float(1.0h / ((half)(8.0h - ((half)(_458 * 7.0h))))) * _1132.z) - _1874)) / max(1e-06f, _1132.z)))), (saturate(((_1874 - _1875) * _1480) * _1877) * 0.875f)), (saturate((_1874 - (_1875 * 4.0f)) * _1877) * 0.25f));
      _1917 = (_1884 * _1859);
      _1918 = (_1884 * _1860);
      _1919 = (_1884 * _1861);
    } else {
      _1916 = _1870;
      _1917 = _1859;
      _1918 = _1860;
      _1919 = _1861;
    }
    _1922 = _temporalReprojectionParams.w;
    _1924 = _environmentLightingHistory[1].w;
    _1931 = dot(float4(_1775, _1795, _1818, _1841), float4(1.0f, 1.0f, 1.0f, 1.0f));
    _1935 = (1.0f / max(((_1476 * 0.000999f) + 1e-06f), _1931)) * (1.0f - saturate(max(min(0.875f, _1916), (_1924 + _1922))));
    _1936 = _1935 * _1206;
    _1943 = saturate(1.0f - (_1935 * _1931));  // [sem: expr_sat]
    _1951 = (_1943 * max(0.001f, _1309)) - (_1935 * min(0.0f, (-0.0f - ((((_1775 * abs(float(_1762.w))) + (_1795 * abs(float(_1782.w)))) + (_1818 * abs(float(_1805.w)))) + (_1841 * abs(float(_1828.w)))))));
    _1961 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_1936 * _1917) + (_1943 * _1406)))));
    _1962 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_1936 * _1918) + (_1943 * _1407)))));
    _1963 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_1936 * _1919) + (_1943 * _1408)))));
    __3__38__0__1__g_specularResultUAV[int2(_94, _96)] = float4((half)(half(_1961)), (half)(half(_1962)), (half)(half(_1963)), (half)(half(select(_430, (-0.0f - _1951), _1951))));
    __3__38__0__1__g_specularSampleCountUAV[int2(_94, _96)] = saturate((_1599 * 0.984375f) + 0.015625f);
    _1975 = select(_430, 0.0f, _1951);
    _1980 = float(half(lerp(_1975, 1.0f, _1331)));
    _1981 = (_202 == 64);
    _1983 = ((int)(uint)(_181)) ^ 1;
    if ((_1983 & ((int)(uint)(_1981))) == 0) {
      _1999 = saturate(exp2((_1980 * _1980) * (_116 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _1989 = _cavityParams.z;
      _1999 = select((_1989 > 0.0f), 0.0f, 1.0f);  // [sem: expr_sat]
    }
    _2001 = _cavityParams.x;
    _2002 = (_2001 == 0.0f);
    _2003 = select(_2002, 1.0f, _1999);
    if (_1981) {
      _2009 = (_2003 * _1299);
      _2010 = (_2003 * _1300);
      _2011 = (_2003 * _1301);
    } else {
      _2009 = _1299;
      _2010 = _1300;
      _2011 = _1301;
    }
    _2016 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _473), (1.0f - _1980)), 0.0f);
    _2027 = select(or(_1981, _430), 1.0f, _2003) * _1205;
    if ((uint)_695 > (uint)16) {
      if (and((_112 != 7), (!or((_112 == 6), or((_202 == 106), or(((uint)((int)(_112) + (int)(-27)) < (uint)2), or((_112 == 26), or(_430, _1458)))))))) {
        _2058 = exp2(log2(_1975) * (saturate(_116 * 0.03125f) + 1.0f));
        _2060 = _viewPos.x;
        _2061 = _viewPos.y;
        _2062 = _viewPos.z;
        _2067 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_104, _105), 0.0f);  // [sem: _3__36__0__0__g_puddleMask_sampleLod]
        bool __branch_chain_2052;
        if (or((_112 == 15), or((_202 == 12), ((_110.x & 124) == 16)))) {
          _2086 = false;
          _2087 = true;
          __branch_chain_2052 = true;
        } else {
          if (!((uint)_112 > (uint)10)) {
            _2086 = true;
            _2087 = _1458;
            __branch_chain_2052 = true;
          } else {
            if ((uint)_112 < (uint)20) {
              _2086 = false;
              _2087 = _1458;
              __branch_chain_2052 = true;
            } else {
              if (!(_112 == 97)) {
                _2086 = (_112 != 107);
                _2087 = _1458;
                __branch_chain_2052 = true;
              } else {
                _2284 = _1283;
                _2285 = _1331;
                _2286 = _1273;
                _2287 = _1274;
                _2288 = _1275;
                __branch_chain_2052 = false;
              }
            }
          }
        }
        if (__branch_chain_2052) {
          if (_2067.w < 1.0f) {
            _2091 = _weatherCheckFlag;
            if ((_2091 & 5) == 5) {
              if (_2067.y < 1.0f) {
                _2097 = (_112 == 36);
                if (!_2097) {
                  _2100 = _climateTextureSize.x;
                  _2101 = _climateTextureSize.y;
                  _2107 = _climateTextureOnePixelMeter.x;
                  _2108 = _climateTextureOnePixelMeter.y;
                  _2119 = __3__36__0__0__g_climateSandTex.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_2100) >> 1))) + ((_2060 + _424) / _2107)) / ((float)((int)(_2100)))), (1.0f - ((((float)((int)((int)(_2101) >> 1))) + ((_2062 + _426) / _2108)) / ((float)((int)(_2101)))))), 0.0f);
                  _2125 = _2119.x;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2126 = _2119.y;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2127 = _2119.z;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2128 = _2119.w;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                } else {
                  _2125 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2126 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2127 = 0.1f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2128 = 0.5f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                }
                _2130 = _paramGlobalSand.x;
                _2132 = _paramGlobalSand.y;
                _2135 = 1.0f - saturate(((_2061 + _425) - _2130) / _2132);
                if (!(_2135 <= 0.0f)) {
                  _2138 = saturate(_2058);  // [sem: _2058_sat]
                  _2151 = ((_2126 * 0.33951f) + (_2125 * 0.61312f)) + (_2127 * 0.04737f);
                  _2152 = ((_2126 * 0.91636f) + (_2125 * 0.0702f)) + (_2127 * 0.01345f);
                  _2153 = ((_2126 * 0.10958f) + (_2125 * 0.02062f)) + (_2127 * 0.8698f);
                  _2158 = select(_2087, 1.0f, ((float)((bool)(saturate(dot(float3(_463, _464, _465), float3(0.0f, 1.0f, 0.0f))) > 0.5f))));
                  _2160 = _enableSandAO;
                  bool __defer_2137_2193 = false;
                  if (_2160 == 1) {
                    _2163 = 1.0f - _2067.x;  // [sem: _3__36__0__0__g_puddleMask_sampleLod_derived]
                    if (_2097) {
                      _2194 = ((((_2163 * 10.0f) * _2128) * _2135) * _2138);
                      __defer_2137_2193 = true;
                    } else {
                      _2174 = saturate(_2128 + -0.5f);  // [sem: expr_sat]
                      _2197 = _2151;
                      _2198 = _2152;
                      _2199 = _2153;
                      _2200 = ((((_2174 * 2.0f) * max((_2158 * _2067.x), min((_2138 * ((_2067.x * 7.0f) + 3.0f)), (_2174 * 40.0f)))) + (((_2163 * 10.0f) * _2138) * saturate((0.5f - _2128) * 2.0f))) * _2135);
                    }
                  } else {
                    _2192 = ((_2135 * _2128) * _2067.x) * _2158;
                    if (_2097) {
                      _2194 = _2192;
                      __defer_2137_2193 = true;
                    } else {
                      _2197 = _2151;
                      _2198 = _2152;
                      _2199 = _2153;
                      _2200 = _2192;  // [sem: _2194_sat]
                    }
                  }
                  if (__defer_2137_2193) {
                    _2197 = _2151;
                    _2198 = _2152;
                    _2199 = _2153;
                    _2200 = saturate(_2194);  // [sem: _2194_sat]
                  }
                } else {
                  _2197 = 0.0f;
                  _2198 = 0.0f;
                  _2199 = 0.0f;
                  _2200 = 0.0f;  // [sem: _2194_sat]
                }
                _2204 = ((1.0f - _2067.w) * (1.0f - _2067.y)) * _2200;
                _2205 = (_2204 > 0.0001f);
                if (_2205) {
                  if (_2087) {
                    _2208 = saturate(_2204);  // [sem: _2204_sat]
                    _2235 = (((sqrt(_2197 * _1273) - _1273) * _2208) + _1273);
                    _2236 = (((sqrt(_2198 * _1274) - _1274) * _2208) + _1274);
                    _2237 = (((sqrt(_2199 * _1275) - _1275) * _2208) + _1275);
                  } else {
                    _2235 = ((_2204 * (_2197 - _1273)) + _1273);
                    _2236 = ((_2204 * (_2198 - _1274)) + _1274);
                    _2237 = ((_2204 * (_2199 - _1275)) + _1275);
                  }
                } else {
                  _2235 = _1273;
                  _2236 = _1274;
                  _2237 = _1275;
                }
                if (and(_2097, _2205)) {
                  if (_2087) {
                    _2252 = (((sqrt(_1331 * 0.25f) - _1331) * saturate(_2204)) + _1331);
                    _2253 = _2235;
                    _2254 = _2236;
                    _2255 = _2237;
                  } else {
                    _2252 = ((_2204 * (0.25f - _1331)) + _1331);
                    _2253 = _2235;
                    _2254 = _2236;
                    _2255 = _2237;
                  }
                } else {
                  _2252 = _1331;
                  _2253 = _2235;
                  _2254 = _2236;
                  _2255 = _2237;
                }
              } else {
                _2252 = _1331;
                _2253 = _1273;
                _2254 = _1274;
                _2255 = _1275;
              }
              _2256 = saturate(_2253);  // [sem: _2253_sat]
              _2257 = saturate(_2254);  // [sem: _2254_sat]
              _2258 = saturate(_2255);  // [sem: _2255_sat]
              _2263 = (_2252 * (1.0f - _2058)) + _2058;
              _2266 = ((_2252 - _2263) * _2067.y) + _2263;
              _2273 = (((_2058 * _2058) * _2067.z) * ((float)((bool)(_2086)))) * saturate(dot(float3(_463, _464, _465), float3(0.0f, 1.0f, 0.0f)));
              _2274 = _2273 * -0.5f;
              _2284 = (_1283 - (_2058 * _1283));
              _2285 = (_2266 - (_2273 * _2266));
              _2286 = ((_2274 * _2256) + _2256);
              _2287 = ((_2274 * _2257) + _2257);
              _2288 = ((_2274 * _2258) + _2258);
            } else {
              _2284 = _1283;
              _2285 = _1331;
              _2286 = _1273;
              _2287 = _1274;
              _2288 = _1275;
            }
          } else {
            _2284 = _1283;
            _2285 = _1331;
            _2286 = _1273;
            _2287 = _1274;
            _2288 = _1275;
          }
        }
        _2295 = (half)(half(_2284));
        _2296 = (half)(half(_2285));
        _2297 = (half)(half(_2286));
        _2298 = (half)(half(_2287));
        _2299 = (half)(half(_2288));
        _2300 = _2058;
      } else {
        _2295 = _457;
        _2296 = _458;
        _2297 = _460;
        _2298 = _461;
        _2299 = _462;
        _2300 = _1975;
      }
    } else {
      _2295 = _457;
      _2296 = _458;
      _2297 = _460;
      _2298 = _461;
      _2299 = _462;
      _2300 = _1975;
    }
    _2302 = __3__36__0__0__g_sceneShadowColor.Load(int3(_94, _96, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    [branch]
    if (_430) {
      _2308 = __3__36__0__0__g_sceneNormal.Load(int3(_94, _96, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      _2324 = min(1.0f, ((((float)((uint)((uint)(_2308.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _2325 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2308.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _2326 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2308.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _2328 = rsqrt(dot(float3(_2324, _2325, _2326), float3(_2324, _2325, _2326)));  // [sem: invLength]
      _2336 = (half)(half(_2328 * _2324));
      _2337 = (half)(half(_2328 * _2325));
      _2338 = (half)(half(_2328 * _2326));
    } else {
      _2336 = _278;
      _2337 = _279;
      _2338 = _280;
    }
    _2340 = _sunDirection.y;
    _2341 = (_2340 > 0.0f);
    bool __branch_chain_2335;
    if (_2341) {
      __branch_chain_2335 = true;
    } else {
      _2344 = _moonDirection.y;
      if (_2340 > _2344) {
        __branch_chain_2335 = true;
      } else {
        __branch_chain_2335 = false;
      }
    }
    if (__branch_chain_2335) {
      _2347 = _sunDirection.x;
      _2348 = _sunDirection.z;
      _2353 = _2347;
      _2354 = _2340;
      _2355 = _2348;
    } else {
      _2350 = _moonDirection.x;
      _2351 = _moonDirection.z;
      _2353 = _2350;
      _2354 = _2344;
      _2355 = _2351;
    }
    bool __defer_2352_2360 = false;
    if (_2341) {
      __defer_2352_2360 = true;
    } else {
      _2358 = _moonDirection.y;
      if (_2340 > _2358) {
        __defer_2352_2360 = true;
      } else {
        _2396 = _precomputedAmbient7.w;
        _2398 = _underwaterLightExtinction;
        if (!(_2398 == 0.0f)) {
          _2402 = _atmosphereSeaBaseline;
          _2404 = _viewPos.y;
          _2405 = _underwaterExtinctionStartDepth;
          _2408 = _underwaterExtinctionEndDepth;
          _2413 = saturate(((_2402 - _2405) - _2404) / (_2408 - _2405));  // [sem: expr_sat]
        } else {
          _2413 = 0.0f;  // [sem: expr_sat]
        }
        _2415 = _underwatertExtinctionScale.x;
        _2420 = _exposure0.x;
        _2422 = _inverseExposureBoostMax;
        _2428 = _moonDirection.x;
        _2429 = _moonDirection.z;
        _2430 = _sunDirection.x;
        _2431 = _sunDirection.z;
        _2437 = ((exp2(((-0.0f - ((_2398 * _2413) * _2415)) / min(_2422, max(1.0f, _2420))) * 1.442695f) * _2396) * (0.5f - (dot(float3(_2430, _2340, _2431), float3(_2428, _2358, _2429)) * 0.5f)));
      }
    }
    if (__defer_2352_2360) {
      _2362 = _precomputedAmbient7.y;
      _2364 = _underwaterLightExtinction;
      if (!(_2364 == 0.0f)) {
        _2368 = _atmosphereSeaBaseline;
        _2370 = _viewPos.y;
        _2371 = _underwaterExtinctionStartDepth;
        _2374 = _underwaterExtinctionEndDepth;
        _2379 = saturate(((_2368 - _2371) - _2370) / (_2374 - _2371));  // [sem: expr_sat]
      } else {
        _2379 = 0.0f;  // [sem: expr_sat]
      }
      _2381 = _underwatertExtinctionScale.x;
      _2386 = _exposure0.x;
      _2388 = _inverseExposureBoostMax;
      _2437 = (exp2(((-0.0f - ((_2364 * _2379) * _2381)) / min(_2388, max(1.0f, _2386))) * 1.442695f) * _2362);
    }
    _2439 = _earthRadius;
    _2441 = _viewPos.x;
    _2442 = _viewPos.y;
    _2443 = _viewPos.z;
    _2444 = _2441 + _424;
    _2446 = (_2439 + _425) + _2442;
    _2447 = _2443 + _426;
    _2453 = sqrt(((_2444 * _2444) + (_2446 * _2446)) + (_2447 * _2447));
    _2458 = dot(float3((_2444 / _2453), (_2446 / _2453), (_2447 / _2453)), float3(_2353, _2354, _2355));
    _2460 = _atmosphereThickness;
    _2464 = min(max(((_2453 - _2439) / _2460), 16.0f), (_2460 + -16.0f));
    _2472 = max(_2464, 0.0f);
    _2479 = (-0.0f - sqrt((_2472 + (_2439 * 2.0f)) * _2472)) / (_2472 + _2439);
    if (_2458 > _2479) {
      _2502 = ((exp2(log2(saturate((_2458 - _2479) / (1.0f - _2479))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _2502 = ((exp2(log2(saturate((_2479 - _2458) / (_2479 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    _2506 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_2464 + -16.0f) / (_2460 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _2502), 0.0f);
    _2510 = _rayleighScatteringColor;
    _2523 = _mieAerosolDensity;
    _2524 = _mieAerosolAbsorption;
    _2528 = ((_2506.y * 2e-05f) * _2523) * (_2524 + 1.0f);
    _2530 = _ozoneRatio;
    _2546 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_2510)) >> 16) & 255)))) * 1.9607843e-07f) + (_2530 * 2.0556001e-06f)) * _2506.x) + _2528) * -1.442695f);
    _2547 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_2510)) >> 8) & 255)))) * 1.9607843e-07f) + (_2530 * 4.9788005e-06f)) * _2506.x) + _2528) * -1.442695f);
    _2548 = exp2(((((_2530 * 2.1360002e-07f) + (((float)((uint)((uint)(_2510 & 255)))) * 1.9607843e-07f)) * _2506.x) + _2528) * -1.442695f);
    _2564 = sqrt(_1336);
    _2566 = _cloudAltitude;
    _2572 = (_2566 - (max(((_2564 * _2564) + -400000.0f), 0.0f) * 1e-06f)) - _2442;
    _2580 = _cloudThickness;
    _2584 = (_2580 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_2354 > 0.0f))) - (int)((int)(uint)((int)(_2354 < 0.0f)))))) * 0.5f))) + _2572;
    if (_425 < _2572) {
      _2587 = dot(float3(0.0f, 1.0f, 0.0f), float3(_2353, _2354, _2355));
      _2593 = select((abs(_2587) < 1e-08f), 1e+08f, ((_2584 - dot(float3(0.0f, 1.0f, 0.0f), float3(_424, _425, _426))) / _2587));
      _2599 = ((_2593 * _2353) + _424);
      _2600 = _2584;
      _2601 = ((_2593 * _2355) + _426);
    } else {
      _2599 = _424;
      _2600 = _425;
      _2601 = _426;
    }
    _2612 = _cloudScatteringCoefficient;
    _2613 = _distanceScale;
    _2621 = saturate(abs(_2354) * 4.0f);  // [sem: expr_sat]
    _2623 = (_2621 * _2621) * exp2(((_2613 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_2599 * 5e-05f) + 0.5f), ((_2600 - _2572) / _2580), ((_2601 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_2612 / _2613));
    _2630 = ((1.0f - _2623) * saturate(((_425 - _2580) - _2572) * 0.1f)) + _2623;
    _2631 = _2630 * (((_2547 * 0.33951f) + (_2546 * 0.61312f)) + (_2548 * 0.04737f));
    _2632 = _2630 * (((_2547 * 0.91636f) + (_2546 * 0.0702f)) + (_2548 * 0.01345f));
    _2633 = _2630 * (((_2547 * 0.10958f) + (_2546 * 0.02062f)) + (_2548 * 0.8698f));
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The direct beam's atmospheric transmittance is converted to working space on the three
    //              lines above, and the game converts the result a second time here. The conversion's rows
    //              sum to one, so applying it twice keeps the overall brightness and only pulls the colour
    //              toward grey, which strips the warmth the transmittance itself carries. On uses the single
    //              conversion and keeps every other factor, including the cloud blend already folded into
    //              the inputs and the trailing sun/moon scalar, so low-sun light keeps the colour of the sky
    //              it arrives through. Off is the exact vanilla expression.
    _2649 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_2631 * _2437)
                : ((((_2631 * 0.61312f) + (_2632 * 0.33951f)) + (_2633 * 0.04737f)) * _2437);
    _2650 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_2632 * _2437)
                : ((((_2631 * 0.0702f) + (_2632 * 0.91636f)) + (_2633 * 0.01345f)) * _2437);
    _2651 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_2633 * _2437)
                : ((((_2631 * 0.02062f) + (_2632 * 0.10958f)) + (_2633 * 0.8698f)) * _2437);
    // RenoDX: <<< [Patch: DirectLightMatrixFix]
    // RenoDX: >>> [Patch: DawnDuskDirectLightTint] [Version: 1.16.00]
    // Description: Applies the weather-driven dawn/dusk hue shift to the active sun or moon colour. Vanilla
    //              reddens direct light only through atmospheric transmittance, which leaves twilight
    //              sunlight closer to neutral than the sky it arrives through, so lit surfaces read cool
    //              against a warm horizon. This shifts the direct light in LMS toward the current dawn/dusk
    //              weather preset. The helper attenuates that shift to a tenth of the inscatter shift
    //              because direct light is high energy and feeds the BRDF on every surface, and it clamps
    //              the result to non-negative.
    //              Placed immediately before the Purkinje shift and after the native cloud and atmosphere
    //              transforms, so the ordering is physical: the atmosphere colours the light, then the
    //              scotopic response reacts to the light that actually arrives. It is also before the scene
    //              shadow and ambient-occlusion channels are consumed, matching the Purkinje placement.
    //              Triple-gated and inert by default: DAWN_DUSK_IMPROVEMENTS here, the helper returns its
    //              input unchanged when DawnDuskFactor is 0 (outside the twilight window) or when the
    //              weather preset is identity, and CUSTOM_WEATHER_EDITING additionally requires Ray
    //              Reconstruction (shared.h). Off is bit-exact vanilla.
    if (DAWN_DUSK_IMPROVEMENTS == 1.f) {
      float3 _rndx_dd_direct = WeatherDirectLightCorrection(
          float3(_2649, _2650, _2651), DawnDuskFactor(_sunDirection.y));
      _2649 = _rndx_dd_direct.x;
      _2650 = _rndx_dd_direct.y;
      _2651 = _rndx_dd_direct.z;
    }
    // RenoDX: <<< [Patch: DawnDuskDirectLightTint]
    // RenoDX: >>> [Patch: PurkinjeDirectLight] [Version: 1.16.00]
    // Description: Applies the scotopic direct-light shift only after the active sun or moon color has
    //              passed through the native cloud and atmosphere transforms and before scene shadow or
    //              ambient-occlusion channels are consumed. The moon predicate reuses the native
    //              sun-above-horizon selector and the shader's sun-versus-moon elevation rule.
    //              The explicit feature gate performs no RGB write when disabled; the helper repeats the
    //              same gate and returns its input for all inactive cases.
    if (PURKINJE_EFFECT == 1.f) {
      bool _rndx_purkinje_is_moon = !_2341 && (_sunDirection.y <= _moonDirection.y);
      float3 _rndx_purkinje_light = ApplyPurkinjeShift(
          float3(_2649, _2650, _2651), _sunDirection.y, _rndx_purkinje_is_moon);
      _2649 = _rndx_purkinje_light.x;
      _2650 = _rndx_purkinje_light.y;
      _2651 = _rndx_purkinje_light.z;
    }
    // RenoDX: <<< [Patch: PurkinjeDirectLight]
    _2653 = _lightingParams.x;
    _2654 = float(_2302.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _2655 = float(_2302.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _2656 = float(_2302.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    if (!(_341) || !(or(((uint)_112 < (uint)20), (_112 == 107)))) {
      _2664 = (_112 == 20);
    } else {
      _2664 = true;
    }
    if (_112 == 19) {
      _2673 = true;
      _2676 = _2673;
      _2677 = (_112 == 106);
    } else {
      _2667 = (_112 == 107);
      if (!or((_202 == 26), or(_1458, (_112 == 28)))) {
        _2673 = _2667;
        _2676 = _2673;
        _2677 = (_112 == 106);
      } else {
        _2676 = _2667;
        _2677 = true;
      }
    }
    _2678 = float(_2336);
    _2679 = float(_2337);
    _2680 = float(_2338);
    if (_112 == 97) {
      _2691 = ((int)((uint)((uint)((int)(min16uint)((int)(((int)(((uint16_t)(__3__36__0__0__g_sceneDecalMask.Load(int3(_94, _96, 0)))).x)) & 2)))) >> 1) + (int)(97));
    } else {
      _2691 = _112;
    }
    _2694 = (_2691 == 40);
    _2698 = float(saturate(_200));
    _2699 = _2698 * _2698;
    _2700 = _2699 * _2699;
    _2701 = _2700 * _2700;
    _2703 = _bufferSizeAndInvSize.z;
    _2704 = _bufferSizeAndInvSize.w;
    _2712 = ((_2701 * _2701) * select(or(or(_306, or(_2676, _2677)), _2694), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_2703 * _99), (_2704 * _100)), 0.0f))).y);
    _2717 = _2678 - (_2712 * _2678);
    _2718 = (_2712 * (1.0f - _2679)) + _2679;
    _2719 = _2680 - (_2712 * _2680);
    _2721 = rsqrt(dot(float3(_2717, _2718, _2719), float3(_2717, _2718, _2719)));  // [sem: invLength]
    _2722 = _2717 * _2721;
    _2723 = _2718 * _2721;
    _2724 = _2719 * _2721;
    bool __branch_chain_2690;
    if (_2341) {
      __branch_chain_2690 = true;
    } else {
      _2727 = _moonDirection.y;
      if (_2340 > _2727) {
        __branch_chain_2690 = true;
      } else {
        __branch_chain_2690 = false;
      }
    }
    if (__branch_chain_2690) {
      _2730 = _sunDirection.x;
      _2731 = _sunDirection.z;
      _2736 = _2730;
      _2737 = _2340;
      _2738 = _2731;
    } else {
      _2733 = _moonDirection.x;
      _2734 = _moonDirection.z;
      _2736 = _2733;
      _2737 = _2727;
      _2738 = _2734;
    }
    _2739 = _2649 * _2653;
    _2740 = _2650 * _2653;
    _2741 = _2651 * _2653;
    _2742 = _2736 - _466;
    _2743 = _2737 - _468;
    _2744 = _2738 - _470;
    _2746 = rsqrt(dot(float3(_2742, _2743, _2744), float3(_2742, _2743, _2744)));  // [sem: invLength]
    _2747 = _2746 * _2742;
    _2748 = _2746 * _2743;
    _2749 = _2746 * _2744;
    _2750 = dot(float3(_2678, _2679, _2680), float3(_2736, _2737, _2738));
    _2751 = dot(float3(_2722, _2723, _2724), float3(_2736, _2737, _2738));
    _2753 = saturate(dot(float3(_2722, _2723, _2724), float3(_467, _469, _471)));  // [sem: expr_sat]
    _2755 = saturate(dot(float3(_2722, _2723, _2724), float3(_2747, _2748, _2749)));  // [sem: expr_sat]
    _2758 = saturate(dot(float3(_2736, _2737, _2738), float3(_2747, _2748, _2749)));  // [sem: expr_sat]
    _2760 = float(max(0.010002136h, _2296));
    _2761 = saturate(_2750);  // [sem: _2750_sat]
    // RenoDX: >>> [Patch: MaterialSpecularAA] [Version: 1.16.00]
    // Description: Squaring the raw material roughness here produces the GGX alpha used by every
    //              direct-light specular branch below. On surfaces whose shading normal varies rapidly
    //              within a pixel, a low roughness leaves the specular lobe narrower than the pixel
    //              footprint, which shimmers and crawls under camera motion. This block widens the
    //              roughness first using a normal-derivative (NDF) filter driven by the current
    //              shading normal, so the lobe covers at least the pixel footprint. Gated by
    //              SPECULAR_AA; at 0 the filtered roughness is the unmodified material roughness and
    //              the squared value below is unchanged. `_rndx_spec_rough` is also reused by the
    //              diffraction hook further down.
    float _rndx_spec_rough = _2760;
    if (SPECULAR_AA > 0.0f) {
      _rndx_spec_rough = NDFFilterRoughnessCS(float3(_2722, _2723, _2724), _2760, SPECULAR_AA);
    }
    _2762 = _rndx_spec_rough * _rndx_spec_rough;
    // RenoDX: <<< [Patch: MaterialSpecularAA]
    _2763 = _2762 * _2762;
    _2764 = 1.0f - _2763;
    _2765 = 1.0f - _2758;
    _2766 = _2765 * _2765;
    _2769 = ((_2766 * _2766) * _2765) + _2758;
    _2770 = 1.0f - _2761;
    _2771 = _2770 * _2770;
    _2776 = 1.0f - _2753;
    _2777 = _2776 * _2776;
    // RenoDX: >>> [Patch: MaterialDiffuseBRDF] [Version: 1.16.00]
    // Description: Replaces the vanilla direct-light diffuse scalar with the RenoDX diffuse BRDF
    //              when a non-default diffuse model is selected. The vanilla expression is a
    //              Lambert term with a fitted multi-scatter/retro-reflection correction; the
    //              replacement is an energy-conserving rough-diffuse model that additionally
    //              depends on the light-view angle, which keeps rough dielectrics from losing
    //              energy at grazing angles. With DIFFUSE_BRDF_MODE below 1 the else branch runs
    //              the vanilla expression unchanged.
    if (DIFFUSE_BRDF_MODE >= 1.0f) {
      float _eon_LdotV = dot(float3(_2736, _2737, _2738), float3(_467, _469, _471));
      _2805 = _2761 * EON_DiffuseScalar(_2761, _2753, _eon_LdotV, _2760);
    } else {
      _2805 = saturate((_2761 * 0.31830987f) * ((((((1.0f - ((_2771 * _2771) * (_2770 * 0.75f))) * (1.0f - ((_2777 * _2777) * (_2776 * 0.75f)))) - _2769) * saturate((_2764 * 2.2f) + -0.5f)) + _2769) + ((exp2(-0.0f - (max(((_2764 * 73.2f) + -21.2f), 8.9f) * sqrt(_2755))) * _2758) * ((((_2764 * 34.5f) + -59.0f) * _2764) + 24.5f))));
    }
    // RenoDX: <<< [Patch: MaterialDiffuseBRDF]
    _2806 = (_2691 == 108);
    _2807 = _2691 & 126;
    bool __branch_chain_2735;
    if (or((_2691 == 98), or(_2806, (_2807 == 96)))) {
      _2819 = true;
      __branch_chain_2735 = true;
    } else {
      if ((uint)((int)(_2691) + (int)(-105)) < (uint)2) {
        _2819 = _180;
        __branch_chain_2735 = true;
      } else {
        if (!((uint)((int)(_2691) + (int)(-11)) < (uint)9)) {
          _2819 = false;
          __branch_chain_2735 = true;
        } else {
          __branch_chain_2735 = false;
        }
      }
    }
    if (__branch_chain_2735) {
      if (or((_2691 == 65), or((_2691 == 107), _2819))) {
        _2827 = 0.0f;
      } else {
        _2827 = float(_2295);
      }
    } else {
      _2827 = 0.0f;
    }
    _2829 = ((_2691 & 123) == 51);
    _2830 = float(_2297);
    _2831 = float(_2298);
    _2832 = float(_2299);
    if (_2829) {
      _2839 = saturate(((_2831 + _2830) + _2832) * 1.2f);  // [sem: expr_sat]
    } else {
      _2839 = 1.0f;  // [sem: expr_sat]
    }
    _2845 = (0.7f / min(max(max(max(_2830, _2831), _2832), 0.01f), 0.7f)) * _2839;
    _2855 = (((_2845 * _2830) + -0.04f) * _2827) + 0.04f;
    _2856 = (((_2845 * _2831) + -0.04f) * _2827) + 0.04f;
    _2857 = (((_2845 * _2832) + -0.04f) * _2827) + 0.04f;
    _2858 = float(_2296);
    _2859 = (_2807 == 64);
    _2862 = ((((int)(uint)(_2859)) & _1983) == 0);
    if (_2862) {
      _2874 = saturate(exp2((_2858 * _2858) * (_116 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _2864 = _cavityParams.z;
      _2874 = select((_2864 > 0.0f), 0.0f, 1.0f);  // [sem: expr_sat]
    }
    _2875 = select(_2002, 1.0f, _2874);
    if (_2859) {
      _2881 = (_2875 * _2855);
      _2882 = (_2875 * _2856);
      _2883 = (_2875 * _2857);
    } else {
      _2881 = _2855;
      _2882 = _2856;
      _2883 = _2857;
    }
    _2886 = saturate(1.0f - saturate(dot(float3(_467, _469, _471), float3(_2747, _2748, _2749))));  // [sem: expr_sat]
    _2887 = _2886 * _2886;
    _2889 = (_2887 * _2887) * _2886;
    _2892 = _2889 * saturate(_2882 * 50.0f);
    _2893 = 1.0f - _2889;
    if (!_306) {
      _2901 = saturate(_2751);  // [sem: _2751_sat]
      _2902 = 1.0f - _2762;
      _2914 = (((_2763 * _2755) - _2755) * _2755) + 1.0f;
      _2918 = (_2763 / ((_2914 * _2914) * 3.1415927f)) * (0.5f / ((((_2902 * _2753) + _2762) * _2751) + (((_2902 * _2751) + _2762) * _2753)));
      _2932 = ((_2901 * _2654) * max((_2918 * ((_2893 * _2881) + _2892)), 0.0f));
      _2933 = ((_2901 * _2655) * max((_2918 * ((_2893 * _2882) + _2892)), 0.0f));
      _2934 = ((_2901 * _2656) * max((_2918 * ((_2893 * _2883) + _2892)), 0.0f));
    } else {
      _2932 = 0.0f;
      _2933 = 0.0f;
      _2934 = 0.0f;
    }
    // RenoDX: >>> [Patch: MaterialDiffraction] [Version: 1.16.00]
    // Description: Adds a wavelength-dependent tint and speckle to specular highlights on
    //              materials with a metal/specular weight, approximating the iridescence of
    //              finely structured surfaces that a single-lobe GGX cannot produce; the effect
    //              is blended by the material weight so dielectrics are unaffected. Gated by
    //              DIFFRACTION; at 0 the branch does not execute and the specular RGB is
    //              untouched.
    if (DIFFRACTION > 0.0f && _2827 > 0.0f) {
      float3 _rndx_dShift = DiffractionShiftAndSpeckleCS(
          _2755, _2753, _rndx_spec_rough,
          float2(_104, _105), _116,
          float3(_2747, _2748, _2749),
          float3(_2722, _2723, _2724),
          float3(_2830, _2831, _2832));
      float3 _rndx_dMod = lerp(1.0f, _rndx_dShift, DIFFRACTION * _2827);
      _2932 *= _rndx_dMod.x;
      _2933 *= _rndx_dMod.y;
      _2934 *= _rndx_dMod.z;
    }
    // RenoDX: <<< [Patch: MaterialDiffraction]
    // RenoDX: >>> [Patch: MaterialSmoothTerminator] [Version: 1.16.00]
    // Description: Softens the geometric shadow terminator after this branch has resolved its diffuse
    //              scalar and specular RGB. The factor is derived from the matched N.L, V.H, and N.H
    //              roles and multiplies all four resolved outputs at their shared post-branch boundary.
    //              The entire mutation is inside the SMOOTH_TERMINATOR gate; at 0 no output is written.
    if (SMOOTH_TERMINATOR > 0.0f) {
      float _rndx_c2 = CallistoSmoothTerminator(_2761, _2758, _2755, SMOOTH_TERMINATOR, 0.5f);
      _2805 *= _rndx_c2;
      _2932 *= _rndx_c2;
      _2933 *= _rndx_c2;
      _2934 *= _rndx_c2;
    }
    // RenoDX: <<< [Patch: MaterialSmoothTerminator]
    if (or(_2664, (_2807 == 6))) {
      _2943 = ((max(0.0f, (0.3f - _2750)) * 0.23190688f) + _2805);
    } else {
      _2943 = _2805;
    }
    if (_2694) {
      _2950 = max(0.0f, (0.3f - _2750)) * 0.23190688f;
      _2958 = ((_2950 + _2943) * _2654);
      _2959 = ((_2950 + _2943) * _2655);
      _2960 = ((_2950 + _2943) * _2656);
    } else {
      _2958 = (_2654 * _2943);
      _2959 = (_2655 * _2943);
      _2960 = (_2656 * _2943);
    }
    _2964 = (_2958 * _2739) + (_1263 * _1205);
    _2965 = (_2959 * _2740) + (_1264 * _1205);
    _2966 = (_2960 * _2741) + (_1265 * _1205);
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
    if (FOLIAGE_TRANSMISSION > 0.0f && ((uint)(_112 - 12) < 7u)) {
      float3 _rndx_ft = FoliageTransmission(
          float3(_467, _469, _471),
          float3(_2736, _2737, _2738),
          float3(_2678, _2679, _2680),
          _2750,
          float3(_2654, _2655, _2656),
          float3(_2739, _2740, _2741));
      _2964 += _rndx_ft.x;
      _2965 += _rndx_ft.y;
      _2966 += _rndx_ft.z;
    }
    // RenoDX: <<< [Patch: FoliageTransmission]
    _2968 = _frameNumber.x;
    _2969 = (uint)((uint)(_2968)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_2969)) + (uint)((uint)(_94)))) | (int)((int)((uint)((uint)(_2969)) + (uint)((uint)(_96))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_94) >> 5), ((int)(_96) >> 5))] = float4((half)(half(_2964)), (half)(half(_2965)), (half)(half(_2966)), 1.0f);
    }
    _2984 = ((uint)(_2691 & 24) > (uint)23);
    if (_2862) {
      _3001 = saturate(exp2((_2858 * _2858) * (_116 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _2991 = _cavityParams.z;
      _3001 = select((_2991 > 0.0f), select(_181, 0.0f, _456), 1.0f);  // [sem: expr_sat]
    }
    _3003 = _cavityParams.x;
    _3008 = _underwaterLightExtinction;
    if (!(_3008 == 0.0f)) {
      _3012 = _atmosphereSeaBaseline;
      _3014 = _viewPos.y;
      _3015 = _underwaterExtinctionStartDepth;
      _3018 = _underwaterExtinctionEndDepth;
      _3024 = (-0.0f - saturate(((_3012 - _3015) - _3014) / (_3018 - _3015)));
    } else {
      _3024 = -0.0f;
    }
    _3026 = _underwatertExtinctionScale.x;
    _3030 = _exposure0.x;
    _3032 = _inverseExposureBoostMax;
    _3036 = exp2((((_3024 * _3008) * _3026) / min(_3032, max(1.0f, _3030))) * 1.442695f);
    _3052 = select(_2859, 1.0f, (select((_3003 == 0.0f), 1.0f, _3001) * select(and(_180, _2984), (1.0f - _456), 1.0f)));
    _3056 = min(60000.0f, ((((((_2016.x * _2009) + _2016.y) * _1961) * _2027) - min(0.0f, (-0.0f - ((_2739 * _2932) * _3036)))) * _3052));
    _3057 = min(60000.0f, ((((((_2016.x * _2010) + _2016.y) * _1962) * _2027) - min(0.0f, (-0.0f - ((_2740 * _2933) * _3036)))) * _3052));
    _3058 = min(60000.0f, ((((((_2016.x * _2011) + _2016.y) * _1963) * _2027) - min(0.0f, (-0.0f - ((_2741 * _2934) * _3036)))) * _3052));
    _3060 = _renderParams.x;
    _3061 = 1.0f - _3060;
    _3071 = float(half((_3060 * _2830) + _3061));
    _3072 = float(half((_3060 * _2831) + _3061));
    _3073 = float(half((_3060 * _2832) + _3061));
    if (_2829) {
      _3080 = saturate(((_3071 + _3072) + _3073) * 1.2f);  // [sem: expr_sat]
    } else {
      _3080 = 1.0f;  // [sem: expr_sat]
    }
    _3081 = float(_2295);
    _3087 = (0.7f / min(max(max(max(_3071, _3072), _3073), 0.01f), 0.7f)) * _3080;
    _3094 = ((_3087 * _3071) + -0.04f) * _3081;
    _3095 = ((_3087 * _3072) + -0.04f) * _3081;
    _3096 = ((_3087 * _3073) + -0.04f) * _3081;
    _3097 = _3094 + 0.04f;
    _3098 = _3095 + 0.04f;
    _3099 = _3096 + 0.04f;
    _3103 = (_3097 * _2016.x) + _2016.y;
    _3104 = (_3098 * _2016.x) + _2016.y;
    _3105 = (_3099 * _2016.x) + _2016.y;
    _3107 = (1.0f - _2016.y) - _2016.x;
    _3114 = ((0.96f - _3094) * 0.04761905f) + _3097;
    _3115 = ((0.96f - _3095) * 0.04761905f) + _3098;
    _3116 = ((0.96f - _3096) * 0.04761905f) + _3099;
    _3133 = saturate(1.0f - _2300);  // [sem: expr_sat]
    _3134 = (((_3103 * _3114) / (1.0f - (_3114 * _3107))) * _3107) * _3133;
    _3135 = (((_3104 * _3115) / (1.0f - (_3115 * _3107))) * _3107) * _3133;
    _3136 = (((_3105 * _3116) / (1.0f - (_3116 * _3107))) * _3107) * _3133;
    _3147 = float(1.0h - _2295);
    _3157 = half(((_3071 * _3147) * saturate((1.0f - _3134) - _3103)) + _3134);
    _3158 = half(((_3072 * _3147) * saturate((1.0f - _3135) - _3104)) + _3135);
    _3159 = half(((_3073 * _3147) * saturate((1.0f - _3136) - _3105)) + _3136);
    _3164 = ((__3__36__0__0__g_caustic.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_104, _105), 0.0f)).x) * 0.31830987f;
    _3172 = _renderParams2.x;
    if (and(_2859, (_3172 == 0.0f))) {
      _3186 = true;
      _3187 = (half)(exp2((half)((half)(log2(_3157)) * 0.5h)));
      _3188 = (half)(exp2((half)((half)(log2(_3158)) * 0.5h)));
      _3189 = (half)(exp2((half)((half)(log2(_3159)) * 0.5h)));
    } else {
      _3186 = false;
      _3187 = _3157;
      _3188 = _3158;
      _3189 = _3159;
    }
    _3190 = float(_3187);
    _3191 = float(_3188);
    _3192 = float(_3189);
    _3193 = _3190 * ((_3164 * _2649) + _2964);
    _3194 = _3191 * ((_3164 * _2650) + _2965);
    _3195 = _3192 * ((_3164 * _2651) + _2966);
    _3205 = (_3193 * select(_3186, _3190, 1.0f)) + (_3056 * _3081);
    _3206 = (_3194 * select(_3186, _3191, 1.0f)) + (_3057 * _3081);
    _3207 = (_3195 * select(_3186, _3192, 1.0f)) + (_3058 * _3081);
    if (!_137) {
      _3209 = QuadReadLaneAt(_3205, 0);
      _3210 = QuadReadLaneAt(_3206, 0);
      _3211 = QuadReadLaneAt(_3207, 0);
      _3212 = QuadReadLaneAt(_3205, 1);
      _3213 = QuadReadLaneAt(_3206, 1);
      _3214 = QuadReadLaneAt(_3207, 1);
      _3218 = QuadReadLaneAt(_3205, 2);
      _3219 = QuadReadLaneAt(_3206, 2);
      _3220 = QuadReadLaneAt(_3207, 2);
      _3224 = QuadReadLaneAt(_3205, 3);
      _3225 = QuadReadLaneAt(_3206, 3);
      _3226 = QuadReadLaneAt(_3207, 3);
      _3234 = ((((_3212 + _3209) + _3218) + _3224) * 0.25f);
      _3235 = ((((_3213 + _3210) + _3219) + _3225) * 0.25f);
      _3236 = ((((_3214 + _3211) + _3220) + _3226) * 0.25f);
    } else {
      _3234 = _3205;
      _3235 = _3206;
      _3236 = _3207;
    }
    _3239 = ((((int)(_94) | (int)(_96)) & 1) == 0);
    [branch]
    if (_3239) {
      _3241 = dot(float3(_3234, _3235, _3236), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_94) >> 1), ((int)(_96) >> 1))] = float4(min(60000.0f, _3234), min(60000.0f, _3235), min(60000.0f, _3236), min(60000.0f, select((_1067 != 0), (-0.0f - _3241), _3241)));
    }
    if (!_137) {
      _3254 = QuadReadLaneAt(_3056, 0);
      _3255 = QuadReadLaneAt(_3057, 0);
      _3256 = QuadReadLaneAt(_3058, 0);
      _3257 = QuadReadLaneAt(_3056, 1);
      _3258 = QuadReadLaneAt(_3057, 1);
      _3259 = QuadReadLaneAt(_3058, 1);
      _3263 = QuadReadLaneAt(_3056, 2);
      _3264 = QuadReadLaneAt(_3057, 2);
      _3265 = QuadReadLaneAt(_3058, 2);
      _3269 = QuadReadLaneAt(_3056, 3);
      _3270 = QuadReadLaneAt(_3057, 3);
      _3271 = QuadReadLaneAt(_3058, 3);
      _3279 = ((((_3257 + _3254) + _3263) + _3269) * 0.25f);
      _3280 = ((((_3258 + _3255) + _3264) + _3270) * 0.25f);
      _3281 = ((((_3259 + _3256) + _3265) + _3271) * 0.25f);
    } else {
      _3279 = _3056;
      _3280 = _3057;
      _3281 = _3058;
    }
    _3296 = _isPhotosensitiveMode_isAllolwBlood;
    _3301 = _exposure0.y;
    _3304 = (min(_3301, 20.0f) * 0.01f) * select(((_3296 & 2) != 0), 0.02f, 1.0f);
    _3311 = max(min(60000.0f, (_3304 * (pow(_3279, 1.25f)))), 1e-05f);
    _3312 = max(min(60000.0f, (_3304 * (pow(_3280, 1.25f)))), 1e-05f);
    _3313 = max(min(60000.0f, (_3304 * (pow(_3281, 1.25f)))), 1e-05f);
    _3319 = (max(max(_3311, _3312), _3313) + min(min(_3311, _3312), _3313)) * 0.5f;
    _3323 = min(_3319, 100.0f);
    _3324 = _3323 * (_3311 / _3319);
    _3325 = _3323 * (_3312 / _3319);
    _3326 = _3323 * (_3313 / _3319);
    _3327 = (float)((int)(_94));
    _3328 = (float)((int)(_96));
    _3332 = _bufferSizeAndInvSize.z;
    _3333 = _bufferSizeAndInvSize.w;
    _3335 = _glareSourceSpecularSize.x;
    _3336 = _glareSourceSpecularSize.y;
    _3337 = (float)((uint)((uint)(_3335)));
    _3338 = (float)((uint)((uint)(_3336)));
    _3339 = _3337 * _3332;
    _3341 = _3338 * _3333;
    _3345 = (int)(floor(_3339 * (_3327 + 1.0f)));
    _3346 = (int)(floor(_3341 * (_3328 + 1.0f)));
    if (_3239) {
      [branch]
      if (and((_3346 != ((int)(floor(_3341 * (_3328 + -1.0f))))), (_3345 != ((int)(floor(_3339 * (_3327 + -1.0f))))))) {
        _3366 = ((((float)((int)(_3345))) + 0.5f) / _3337) + _551;
        _3367 = ((((float)((int)(_3346))) + 0.5f) / _3338) - _552;
        _3369 = _glareSourceSpecularHistoryWeight;
        _3379 = select(or(or((_3366 < 0.0f), (_3366 > 1.0f)), or((_3367 < 0.0f), (_3367 > 1.0f))), 1.0f, saturate(max(_3369, max(_1248, saturate(1.0f - (saturate(_1101) * 2.0f))))));
        [branch]
        if (_3379 < 1.0f) {
          _3384 = __3__36__0__0__g_glareSourceSpecularPrev.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3366, _3367), 0.0f);
          _3391 = min(0.0f, (-0.0f - _3384.x));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _3392 = min(0.0f, (-0.0f - _3384.y));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _3393 = min(0.0f, (-0.0f - _3384.z));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _3404 = (((_3391 + _3324) * _3379) - _3391);
          _3405 = (((_3392 + _3325) * _3379) - _3392);
          _3406 = (((_3393 + _3326) * _3379) - _3393);
        } else {
          _3404 = _3324;
          _3405 = _3325;
          _3406 = _3326;
        }
        __3__38__0__1__g_glareSourceSpecularUAV[int2(_3345, _3346)] = float3(_3404, _3405, _3406);
      }
    }
    if (_2984) {
      _3418 = and((_2295 == 0.0h), and(and((_3187 < 0.010002136h), (_3188 < 0.010002136h)), (_3189 < 0.010002136h)));
    } else {
      _3418 = false;
    }
    _3419 = (_2691 == 96);
    bool __defer_3417_3428 = false;
    if ((or(_2984, or(_2806, or(_3419, _2859)))) || ((!(or(_2984, or(_2806, or(_3419, _2859))))) && (and((_116 <= 10.0f), ((uint)((int)(_2691) + (int)(-97)) < (uint)2))))) {
      __defer_3417_3428 = true;
    } else {
      _3463 = (_3193 + _3056);
      _3464 = (_3194 + _3057);
      _3465 = (_3195 + _3058);
    }
    if (__defer_3417_3428) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_94, _96)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3056)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3057)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3058)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _1975)))))));
      _3447 = _enableSpecularBlur;
      bool __defer_3428_3454 = false;
      if (or(_2859, (_3447 != 0))) {
        if (!(_2691 == 65)) {
          __defer_3428_3454 = true;
        } else {
          _3463 = _3193;
          _3464 = _3194;
          _3465 = _3195;
        }
      } else {
        if (or(_3419, _2806)) {
          __defer_3428_3454 = true;
        } else {
          _3463 = _3193;
          _3464 = _3194;
          _3465 = _3195;
        }
      }
      if (__defer_3428_3454) {
        _3463 = (_3193 + _3056);
        _3464 = (_3194 + _3057);
        _3465 = (_3195 + _3058);
      }
    }
    _3466 = min(60000.0f, _3463);
    _3467 = min(60000.0f, _3464);
    _3468 = min(60000.0f, _3465);
    if (!_121) {
      [branch]
      if (_3418) {
        _3473 = __3__38__0__1__g_sceneColorUAV[int2(_94, _96)].x;
        _3474 = __3__38__0__1__g_sceneColorUAV[int2(_94, _96)].y;
        _3475 = __3__38__0__1__g_sceneColorUAV[int2(_94, _96)].z;
        _3480 = (_3473 + _3466);
        _3481 = (_3474 + _3467);
        _3482 = (_3475 + _3468);
      } else {
        _3480 = _3466;
        _3481 = _3467;
        _3482 = _3468;
      }
      _3484 = _renderParams.y;
      if (!(_3484 == 0.0f)) {
        _3488 = _exposure3.w;
        _3491 = dot(float3(_3480, _3481, _3482), float3(0.212671f, 0.71516f, 0.072169f));
        _3492 = min((max(0.01f, _3488) * 4096.0f), _3491);
        _3496 = max(1e-09f, _3491);
        _3501 = ((_3492 * _3480) / _3496);
        _3502 = ((_3492 * _3481) / _3496);
        _3503 = ((_3492 * _3482) / _3496);
      } else {
        _3501 = _3480;
        _3502 = _3481;
        _3503 = _3482;
      }
      // RenoDX: >>> [Patch: FoliageFinalAO] [Version: 1.16.00]
      // Description: Applies RenoDX foliage ambient-occlusion darkening to the final direct-lit scene
      //              color for foliage stencil materials (stencil ids 12..18). Vanilla leaves the
      //              direct sun contribution on foliage almost entirely unoccluded, so dense canopies
      //              read flat and over-bright. The screen-space AO term is blended in proportionally
      //              to how directly lit the pixel is, taken from the shadow-map colour, so already
      //              shadowed foliage is not darkened twice. Gated by FOLIAGE_AO_STRENGTH; at 0 the
      //              block does not execute, and the lerp keeps the multiplier at exactly 1.0 for
      //              fully shadowed pixels.
      if (FOLIAGE_AO_STRENGTH > 0.0f && ((uint)(_112 - 12) < 7u)) {
        half4 _rndx_shadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_94, _96, 0));
        float _rndx_directRatio = saturate(dot(float3(_rndx_shadow.xyz), float3(0.333f, 0.333f, 0.333f)));
        float _rndx_ao = lerp(1.0f, float(_362.x), _rndx_directRatio * FOLIAGE_AO_STRENGTH);
        _3501 *= _rndx_ao;
        _3502 *= _rndx_ao;
        _3503 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_94, _96)] = float4(_3501, _3502, _3503, 1.0f);
    }
  }
}
