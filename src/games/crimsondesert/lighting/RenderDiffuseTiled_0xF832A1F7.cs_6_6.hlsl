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

Texture2D<float3> __3__36__0__0__g_glareManyLightsSpecular : register(t94, space36);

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
  int _66;
  int _67;
  int4 _75;
  int _76;
  int _77;
  int _78;
  int _79;
  int _85;
  int _89;
  uint _95;
  uint _97;
  float _100;
  float _101;
  float _103;
  float _104;
  float _105;
  float _106;
  float _108;
  uint2 _111;
  int _113;
  float _115;
  float _116;
  float _117;
  bool _122;
  float _123;
  float _124;
  bool _125;
  float _126;
  bool _127;
  float _128;
  bool _129;
  float _130;
  bool _131;
  half _272;
  half _273;
  half _274;
  half _275;
  half _276;
  float _334;
  float _335;
  float _336;
  bool _352;
  bool _375;
  bool _376;
  half _384;
  float _437;
  float _448;
  float _449;
  float _457;
  float _458;
  half _459;
  half _460;
  half _461;
  half _462;
  half _463;
  bool _496;
  float _505;
  float _546;
  float _547;
  float _638;
  float _716;
  float _898;
  float _899;
  float _900;
  float _901;
  int _902;
  float _1067;
  int _1068;
  float _1125;
  float _1164;
  float _1249;
  float _1250;
  float _1251;
  float _1252;
  float _1257;
  float _1283;
  half _1309;
  bool _1324;
  half _1331;
  float _1349;
  float _1450;
  float _1467;
  float _1471;
  float _1492;
  float _1598;
  bool _1599;
  float _1600;
  float _1615;
  float _1624;
  float _1641;
  float _1754;
  int _1755;
  int _1756;
  float _1757;
  float _1758;
  float _1759;
  float _1760;
  float _1917;
  float _1918;
  float _1919;
  float _1920;
  float _2000;
  float _2010;
  float _2011;
  float _2012;
  bool _2087;
  bool _2088;
  float _2126;
  float _2127;
  float _2128;
  float _2129;
  float _2195;
  float _2198;
  float _2199;
  float _2200;
  float _2201;
  float _2236;
  float _2237;
  float _2238;
  float _2253;
  float _2254;
  float _2255;
  float _2256;
  float _2285;
  float _2286;
  float _2287;
  float _2288;
  float _2289;
  half _2296;
  half _2297;
  half _2298;
  half _2299;
  half _2300;
  float _2301;
  half _2337;
  half _2338;
  half _2339;
  float _2354;
  float _2355;
  float _2356;
  float _2380;
  float _2414;
  float _2438;
  float _2503;
  float _2600;
  float _2601;
  float _2602;
  bool _2665;
  bool _2674;
  bool _2677;
  bool _2678;
  int _2692;
  float _2737;
  float _2738;
  float _2739;
  bool _2820;
  float _2828;
  float _2840;
  float _2875;
  float _2882;
  float _2883;
  float _2884;
  float _2933;
  float _2934;
  float _2935;
  float _2944;
  float _2959;
  float _2960;
  float _2961;
  float _3002;
  float _3025;
  float _3081;
  bool _3187;
  half _3188;
  half _3189;
  half _3190;
  float _3235;
  float _3236;
  float _3237;
  float _3280;
  float _3281;
  float _3282;
  float _3439;
  float _3440;
  float _3441;
  bool _3453;
  float _3498;
  float _3499;
  float _3500;
  float _3515;
  float _3516;
  float _3517;
  float _3536;
  float _3537;
  float _3538;
  bool _138;
  uint4 _140;
  float4 _146;
  half _155;
  half _159;
  half _164;
  half _173;
  half _177;
  uint _180;
  bool _181;
  bool _182;
  float _192;
  float _193;
  float _194;
  float _196;
  half _200;
  half _201;
  half _202;
  int _203;
  bool _204;
  half _217;
  half _218;
  float _223;
  float _224;
  float _228;
  float _230;
  float _237;
  float _238;
  float _239;
  float _241;
  float _244;
  float _245;
  float _246;
  float _247;
  float _254;
  float _255;
  float _256;
  half _278;
  half _279;
  half _280;
  half _281;
  half _285;
  half _286;
  half _287;
  half _303;
  half _304;
  half _305;
  bool _306;
  bool _307;
  bool _308;
  half4 _311;
  float _315;
  float _316;
  float _317;
  float _319;
  half4 _323;
  float4 _338;
  bool _342;
  float _359;
  float _360;
  float _361;
  half2 _363;
  bool _368;
  float _386;
  float _388;
  float _390;
  float _391;
  float _392;
  float _393;
  float _395;
  float _396;
  float _397;
  float _398;
  float _400;
  float _401;
  float _402;
  float _403;
  float _405;
  float _406;
  float _407;
  float _408;
  float _424;
  float _425;
  float _426;
  float _427;
  float _429;
  bool _431;
  uint _439;
  half _450;
  bool _452;
  float _464;
  float _465;
  float _466;
  float _467;
  float _468;
  float _469;
  float _470;
  float _471;
  float _472;
  float _474;
  int _475;
  bool _476;
  float _507;
  float _508;
  float _509;
  float _511;
  float _512;
  float _513;
  float _515;
  float _516;
  float _517;
  float _519;
  float _520;
  float _521;
  float _533;
  float2 _540;
  float _549;
  float _551;
  float _552;
  float _553;
  float _554;
  float _555;
  float _563;
  float _565;
  float _566;
  float _569;
  float _570;
  int _573;
  int _574;
  float _575;
  float _576;
  float _579;
  float _580;
  float _581;
  float _582;
  int4 _585;
  int _608;
  float _629;
  float _630;
  float _631;
  float _633;
  float _634;
  float _635;
  float _644;
  float _645;
  float _646;
  float _647;
  float _648;
  float _649;
  float _653;
  float _670;
  float _671;
  float _674;
  bool _689;
  float _691;
  float _693;
  int _696;
  bool _697;
  float _700;
  float _701;
  float _702;
  float _722;
  float _724;
  float _729;
  float _730;
  float _731;
  float _732;
  float _733;
  float _734;
  float _735;
  float _736;
  float _738;
  float _751;
  float _752;
  float _753;
  float _754;
  bool _758;
  int _759;
  int _760;
  int _761;
  int _762;
  bool _784;
  int _786;
  bool _788;
  int _790;
  bool _792;
  int _794;
  bool _796;
  bool _809;
  bool _818;
  bool _840;
  int4 _904;
  float _923;
  float _924;
  float _925;
  float _927;
  float _932;
  float _947;
  float _948;
  float _949;
  float _951;
  float _956;
  float _971;
  float _972;
  float _973;
  float _975;
  float _980;
  float _995;
  float _996;
  float _997;
  float _999;
  float _1004;
  bool _1005;
  bool _1007;
  float _1009;
  float _1026;
  float _1027;
  float _1028;
  float _1029;
  float _1034;
  float _1036;
  float _1038;
  float _1040;
  float _1042;
  float _1043;
  float _1044;
  float _1045;
  int _1048;
  int _1049;
  int _1057;
  int _1059;
  float _1070;
  float _1072;
  float _1075;
  float _1078;
  uint _1079;
  half4 _1081;
  uint _1086;
  half4 _1087;
  half4 _1092;
  half4 _1097;
  float _1102;
  float _1111;
  float _1116;
  float _1127;
  float _1129;
  float _1130;
  float4 _1133;
  float _1138;
  float _1141;
  float _1143;
  float _1144;
  float _1145;
  float _1146;
  float _1159;
  float _1205;
  float _1206;
  float _1207;
  float _1223;
  float _1224;
  float _1225;
  float _1228;
  float _1244;
  float _1264;
  float _1265;
  float _1266;
  float _1274;
  float _1275;
  float _1276;
  float _1284;
  float _1290;
  float _1300;
  float _1301;
  float _1302;
  float _1304;
  float _1310;
  float _1332;
  float _1333;
  float _1337;
  float _1352;
  float _1353;
  float _1355;
  float _1356;
  float _1357;
  float _1359;
  float _1360;
  float _1361;
  float _1363;
  float _1364;
  float _1365;
  float _1367;
  float _1368;
  float _1369;
  float _1371;
  float _1375;
  float _1379;
  float _1381;
  float _1389;
  float _1390;
  float _1391;
  float _1392;
  float _1393;
  float _1394;
  float _1395;
  float _1402;
  float _1406;
  float _1407;
  float _1408;
  float _1409;
  float _1410;
  float _1412;
  float _1415;
  float _1441;
  float _1452;
  float _1458;
  bool _1459;
  float _1473;
  float _1477;
  float _1481;
  float _1493;
  float _1494;
  float _1507;
  float _1508;
  float _1509;
  float _1510;
  float _1527;
  float _1528;
  float _1529;
  float _1530;
  float _1550;
  float _1566;
  float _1568;
  float _1584;
  float _1601;
  float _1602;
  float _1620;
  float _1634;
  float _1642;
  float _1649;
  float _1650;
  float _1653;
  float _1654;
  int _1657;
  int _1658;
  float _1659;
  float _1660;
  float _1661;
  float _1662;
  float _1663;
  float _1664;
  float _1665;
  float _1666;
  float _1667;
  float _1668;
  float _1671;
  float _1674;
  int4 _1690;
  int _1697;
  float _1726;
  float _1727;
  float _1728;
  float _1729;
  uint _1761;
  half4 _1763;
  float _1776;
  uint _1782;
  half4 _1783;
  float _1796;
  half4 _1806;
  float _1819;
  half4 _1829;
  float _1842;
  float _1860;
  float _1861;
  float _1862;
  float _1871;
  float _1875;
  float _1876;
  float _1878;
  float _1885;
  float _1923;
  float _1925;
  float _1932;
  float _1936;
  float _1937;
  float _1944;
  float _1952;
  float _1962;
  float _1963;
  float _1964;
  float _1976;
  float _1981;
  bool _1982;
  int _1984;
  float _1990;
  float _2002;
  bool _2003;
  float _2004;
  float2 _2017;
  float _2028;
  float _2059;
  float _2061;
  float _2062;
  float _2063;
  float4 _2068;
  int _2092;
  bool _2098;
  int _2101;
  int _2102;
  float _2108;
  float _2109;
  float4 _2120;
  float _2131;
  float _2133;
  float _2136;
  float _2139;
  float _2152;
  float _2153;
  float _2154;
  float _2159;
  int _2161;
  float _2164;
  float _2175;
  float _2193;
  float _2205;
  bool _2206;
  float _2209;
  float _2257;
  float _2258;
  float _2259;
  float _2264;
  float _2267;
  float _2274;
  float _2275;
  half4 _2303;
  uint _2309;
  float _2325;
  float _2326;
  float _2327;
  float _2329;
  float _2341;
  bool _2342;
  float _2345;
  float _2348;
  float _2349;
  float _2351;
  float _2352;
  float _2359;
  float _2363;
  float _2365;
  float _2369;
  float _2371;
  float _2372;
  float _2375;
  float _2382;
  float _2387;
  float _2389;
  float _2397;
  float _2399;
  float _2403;
  float _2405;
  float _2406;
  float _2409;
  float _2416;
  float _2421;
  float _2423;
  float _2429;
  float _2430;
  float _2431;
  float _2432;
  float _2440;
  float _2442;
  float _2443;
  float _2444;
  float _2445;
  float _2447;
  float _2448;
  float _2454;
  float _2459;
  float _2461;
  float _2465;
  float _2473;
  float _2480;
  float2 _2507;
  int _2511;
  float _2524;
  float _2525;
  float _2529;
  float _2531;
  float _2547;
  float _2548;
  float _2549;
  float _2565;
  float _2567;
  float _2573;
  float _2581;
  float _2585;
  float _2588;
  float _2594;
  float _2613;
  float _2614;
  float _2622;
  float _2624;
  float _2631;
  float _2632;
  float _2633;
  float _2634;
  float _2650;
  float _2651;
  float _2652;
  float _2654;
  float _2655;
  float _2656;
  float _2657;
  bool _2668;
  float _2679;
  float _2680;
  float _2681;
  bool _2695;
  float _2699;
  float _2700;
  float _2701;
  float _2702;
  float _2704;
  float _2705;
  float _2713;
  float _2718;
  float _2719;
  float _2720;
  float _2722;
  float _2723;
  float _2724;
  float _2725;
  float _2728;
  float _2731;
  float _2732;
  float _2734;
  float _2735;
  float _2740;
  float _2741;
  float _2742;
  float _2743;
  float _2744;
  float _2745;
  float _2747;
  float _2748;
  float _2749;
  float _2750;
  float _2751;
  float _2752;
  float _2754;
  float _2756;
  float _2759;
  float _2761;
  float _2762;
  float _2763;
  float _2764;
  float _2765;
  float _2766;
  float _2767;
  float _2770;
  float _2771;
  float _2772;
  float _2777;
  float _2778;
  float _2806;
  bool _2807;
  int _2808;
  bool _2830;
  float _2831;
  float _2832;
  float _2833;
  float _2846;
  float _2856;
  float _2857;
  float _2858;
  float _2859;
  bool _2860;
  bool _2863;
  float _2865;
  float _2876;
  float _2887;
  float _2888;
  float _2890;
  float _2893;
  float _2894;
  float _2902;
  float _2903;
  float _2915;
  float _2919;
  float _2951;
  float _2965;
  float _2966;
  float _2967;
  int _2969;
  uint _2970;
  bool _2985;
  float _2992;
  float _3004;
  float _3009;
  float _3013;
  float _3015;
  float _3016;
  float _3019;
  float _3027;
  float _3031;
  float _3033;
  float _3037;
  float _3053;
  float _3057;
  float _3058;
  float _3059;
  float _3061;
  float _3062;
  float _3072;
  float _3073;
  float _3074;
  float _3082;
  float _3088;
  float _3095;
  float _3096;
  float _3097;
  float _3098;
  float _3099;
  float _3100;
  float _3104;
  float _3105;
  float _3106;
  float _3108;
  float _3115;
  float _3116;
  float _3117;
  float _3134;
  float _3135;
  float _3136;
  float _3137;
  float _3148;
  half _3158;
  half _3159;
  half _3160;
  float _3165;
  float _3173;
  float _3191;
  float _3192;
  float _3193;
  float _3194;
  float _3195;
  float _3196;
  float _3206;
  float _3207;
  float _3208;
  float _3210;
  float _3211;
  float _3212;
  float _3213;
  float _3214;
  float _3215;
  float _3219;
  float _3220;
  float _3221;
  float _3225;
  float _3226;
  float _3227;
  bool _3240;
  float _3242;
  float _3255;
  float _3256;
  float _3257;
  float _3258;
  float _3259;
  float _3260;
  float _3264;
  float _3265;
  float _3266;
  float _3270;
  float _3271;
  float _3272;
  int _3297;
  float _3302;
  float _3305;
  float _3306;
  float _3313;
  float _3314;
  float _3315;
  float _3321;
  float _3325;
  float _3329;
  float _3330;
  float _3334;
  float _3335;
  int _3337;
  int _3338;
  float _3339;
  float _3340;
  float _3341;
  float _3343;
  int _3347;
  int _3348;
  float _3368;
  float _3369;
  float _3371;
  float _3381;
  float3 _3383;
  float _3393;
  float _3394;
  float _3395;
  float _3401;
  float _3405;
  float _3412;
  float _3413;
  float _3414;
  float3 _3419;
  float _3426;
  float _3427;
  float _3428;
  bool _3454;
  int _3482;
  float _3501;
  float _3502;
  float _3503;
  float _3508;
  float _3509;
  float _3510;
  float _3519;
  float _3523;
  float _3526;
  float _3527;
  float _3531;
  int _53[4];
  _66 = (int)(SV_GroupID.x) & 15;
  _67 = (uint)((uint)(_66)) >> 2;
  _75 = asint(__3__35__0__0__TileConstantBuffer_raw_uint[((int)((uint)(SV_GroupID.x) >> 7))]);
  _76 = _75.x;
  _77 = _75.y;
  _78 = _75.z;
  _79 = _75.w;
  _53[0] = _76;
  _53[1] = _77;
  _53[2] = _78;
  _53[3] = _79;
  _85 = _53[(((uint)(SV_GroupID.x) >> 5) & 3)];
  _89 = select((((int)(SV_GroupID.x) & 16) == 0), _85, ((uint)((uint)(_85)) >> 16));
  _95 = (uint)((uint)((uint)((int)((int)(_66) - (int)((int)(_67) << 2)) << 3)) + (uint)(SV_GroupThreadID.x)) + (uint)((uint)(((int)((uint)((uint)(_89)) << 5)) & 8160));
  _97 = (uint)((uint)((uint)((int)(_67) << 3)) + (uint)(SV_GroupThreadID.y)) + (uint)((uint)(((uint)((uint)(_89)) >> 3) & 8160));
  _100 = ((float)((uint)((uint)(_95)))) + 0.5f;
  _101 = ((float)((uint)((uint)(_97)))) + 0.5f;
  _103 = _bufferSizeAndInvSize.z;
  _104 = _bufferSizeAndInvSize.w;
  _105 = _100 * _103;
  _106 = _101 * _104;
  _108 = __3__36__0__0__g_depth.Load(int3(_95, _97, 0));  // [sem: _3__36__0__0__g_depth_load]
  _111 = __3__36__0__0__g_stencil.Load(int3(_95, _97, 0));  // [sem: _3__36__0__0__g_stencil_load]
  _113 = _111.x & 127;  // [sem: _3__36__0__0__g_stencil_load_derived]
  _115 = _nearFarProj.x;
  _116 = max(1e-07f, _108.x);  // [sem: _3__36__0__0__g_depth_load_derived]
  _117 = _115 / _116;
  _122 = or(or((_108.x < 1e-07f), (_108.x == 1.0f)), (_113 == 10));
  _123 = (float)((bool)(_122));
  _124 = QuadReadLaneAt(_123, 0);
  _125 = !(_124 == 0.0f);
  _126 = QuadReadLaneAt(_123, 1);
  _127 = !(_126 == 0.0f);
  _128 = QuadReadLaneAt(_123, 2);
  _129 = !(_128 == 0.0f);
  _130 = QuadReadLaneAt(_123, 3);
  _131 = !(_130 == 0.0f);
  if (!and(and(and(_125, _127), _129), _131)) {
    _138 = or(or(or(_125, _127), _129), _131);
    _140 = __3__36__0__0__g_baseColor.Load(int3(_95, _97, 0));  // [sem: _3__36__0__0__g_baseColor_load]
    _146 = __3__36__0__0__g_normal.Load(int3(_95, _97, 0));  // [sem: _3__36__0__0__g_normal_load]
    _155 = half(((float)((uint)((uint)(((uint)((uint)(_140.x)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _159 = half(((float)((uint)((uint)(_140.x & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _164 = half(((float)((uint)((uint)(((uint)((uint)(_140.y)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _173 = half(((float)((uint)((uint)(((uint)((uint)(_140.w)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _177 = half(((float)((uint)((uint)(_140.w & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _180 = (uint)((_146.w * 3.0f) + 0.5f);  // [sem: _3__36__0__0__g_normal_load_derived]
    _181 = (_180 == 1);
    _182 = (_180 == 3);
    _192 = (saturate(_146.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _193 = (saturate(_146.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _194 = (saturate(_146.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _196 = rsqrt(dot(float3(_192, _193, _194), float3(_192, _193, _194)));  // [sem: invLength]
    _200 = half(_196 * _192);
    _201 = half(_196 * _193);
    _202 = half(_194 * _196);
    _203 = _111.x & 126;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _204 = (_203 == 24);
    if (!_204) {
      _217 = ((half)(_173 * 2.0h)) + -1.0h;
      _218 = ((half)(_177 * 2.0h)) + -1.0h;
      _223 = float(_217 + _218) * 0.5f;
      _224 = float(_217 - _218) * 0.5f;
      _228 = (1.0f - abs(_223)) - abs(_224);
      _230 = rsqrt(dot(float3(_223, _224, _228), float3(_223, _224, _228)));  // [sem: invLength]
      _237 = float(_200);
      _238 = float(_201);
      _239 = float(_202);
      _241 = select((_202 >= 0.0h), 1.0f, -1.0f);
      _244 = -0.0f - (1.0f / (_241 + _239));
      _245 = _238 * _244;
      _246 = _245 * _237;
      _247 = _241 * _237;
      _254 = float(half(_230 * _223));
      _255 = float(half(_230 * _224));
      _256 = float(half(_230 * _228));
      _272 = (half)(half(((float)((uint)((uint)(_140.z & 255)))) * 0.003921569f));
      _273 = (half)(half(((float)((uint)((uint)(((uint)((uint)(_140.z)) >> 8) & 255)))) * 0.003921569f));
      _274 = (half)(half(mad(_256, _237, mad(_255, _246, (_254 * (((_247 * _237) * _244) + 1.0f))))));
      _275 = (half)(half(mad(_256, _238, mad(_255, ((_245 * _238) + _241), ((_254 * _241) * _246)))));
      _276 = (half)(half(mad(_256, _239, mad(_255, (-0.0f - _238), (-0.0f - (_247 * _254))))));
    } else {
      _272 = _177;
      _273 = _173;
      _274 = _200;
      _275 = _201;
      _276 = _202;
    }
    _278 = rsqrt((half)(dot(half3(_274, _275, _276), half3(_274, _275, _276))));  // [sem: invLength]
    _279 = _278 * _274;
    _280 = _278 * _275;
    _281 = _278 * _276;
    _285 = saturate((half)(_155 * _155));  // [sem: expr_sat]
    _286 = saturate((half)(_159 * _159));  // [sem: expr_sat]
    _287 = saturate((half)(_164 * _164));  // [sem: expr_sat]
    _303 = saturate((half)(((half)(((half)(_286 * 0.3395996h)) + ((half)(_285 * 0.61328125h)))) + ((half)(_287 * 0.04736328h))));
    _304 = saturate((half)(((half)(((half)(_286 * 0.9165039h)) + ((half)(_285 * 0.07019043h)))) + ((half)(_287 * 0.013450623h))));
    _305 = saturate((half)(((half)(((half)(_286 * 0.109558105h)) + ((half)(_285 * 0.020614624h)))) + ((half)(_287 * 0.8696289h))));
    _306 = (_113 == 24);
    _307 = (_113 == 29);
    _308 = or(_306, _307);
    _311 = __3__36__0__0__g_diffuseResult.Load(int3(_95, _97, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _315 = float(_311.x);  // [sem: _3__36__0__0__g_diffuseResult_load_derived]
    _316 = float(_311.y);  // [sem: _3__36__0__0__g_diffuseResult_load_derived]
    _317 = float(_311.z);  // [sem: _3__36__0__0__g_diffuseResult_load_derived]
    _319 = _renderParams2.y;
    [branch]
    if (_319 > 0.0f) {
      _323 = __3__36__0__0__g_sceneDiffuse.Load(int3(_95, _97, 0));  // [sem: _3__36__0__0__g_sceneDiffuse_load]
      _334 = (float(_323.x) + _315);
      _335 = (float(_323.y) + _316);
      _336 = (float(_323.z) + _317);
    } else {
      _334 = _315;
      _335 = _316;
      _336 = _317;
    }
    _338 = __3__36__0__0__g_specularResult.Load(int3(_95, _97, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _342 = ((uint)_113 > (uint)11);
    bool __defer_333_349 = false;
    if (_342) {
      if (!or(((uint)_113 < (uint)21), (_113 == 107))) {
        __defer_333_349 = true;
      } else {
        _352 = true;
      }
    } else {
      if (!(_203 == 6)) {
        __defer_333_349 = true;
      } else {
        _352 = true;
      }
    }
    if (__defer_333_349) {
      _352 = (_113 == 40);
    }
    _359 = -0.0f - min(0.0f, (-0.0f - _334));
    _360 = -0.0f - min(0.0f, (-0.0f - _335));
    _361 = -0.0f - min(0.0f, (-0.0f - _336));
    _363 = __3__36__0__0__g_sceneAO.Load(int3(_95, _97, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    bool __defer_351_374 = false;
    if (!(_113 == 96)) {
      _368 = (_113 == 108);
      if (_342) {
        if ((uint)_113 < (uint)20) {
          _384 = 0.0h;
        } else {
          _375 = ((uint)_113 < (uint)19);
          _376 = _368;
          if (or((_113 == 65), or(_375, or((_113 == 107), _376)))) {
            _384 = 0.0h;
          } else {
            _384 = (half)(select(_308, 0.0f, (half)(half(((float)((uint)((uint)(_140.y & 255)))) * 0.003921569f))));
          }
        }
      } else {
        if ((uint)_113 > (uint)10) {
          _384 = 0.0h;
        } else {
          _375 = false;
          _376 = _368;
          if (or((_113 == 65), or(_375, or((_113 == 107), _376)))) {
            _384 = 0.0h;
          } else {
            _384 = (half)(select(_308, 0.0f, (half)(half(((float)((uint)((uint)(_140.y & 255)))) * 0.003921569f))));
          }
        }
      }
    } else {
      _375 = false;
      _376 = true;
      __defer_351_374 = true;
    }
    if (__defer_351_374) {
      if (or((_113 == 65), or(_375, or((_113 == 107), _376)))) {
        _384 = 0.0h;
      } else {
        _384 = (half)(select(_308, 0.0f, (half)(half(((float)((uint)((uint)(_140.y & 255)))) * 0.003921569f))));
      }
    }
    _386 = (_105 * 2.0f) + -1.0f;
    _388 = 1.0f - (_106 * 2.0f);
    _390 = _invViewProjRelative[0].x;
    _391 = _invViewProjRelative[1].x;
    _392 = _invViewProjRelative[2].x;
    _393 = _invViewProjRelative[3].x;
    _395 = _invViewProjRelative[0].y;
    _396 = _invViewProjRelative[1].y;
    _397 = _invViewProjRelative[2].y;
    _398 = _invViewProjRelative[3].y;
    _400 = _invViewProjRelative[0].z;
    _401 = _invViewProjRelative[1].z;
    _402 = _invViewProjRelative[2].z;
    _403 = _invViewProjRelative[3].z;
    _405 = _invViewProjRelative[0].w;
    _406 = _invViewProjRelative[1].w;
    _407 = _invViewProjRelative[2].w;
    _408 = _invViewProjRelative[3].w;
    _424 = mad(_403, _116, mad(_398, _388, (_393 * _386))) + _408;
    _425 = (mad(_400, _116, mad(_395, _388, (_390 * _386))) + _405) / _424;
    _426 = (mad(_401, _116, mad(_396, _388, (_391 * _386))) + _406) / _424;
    _427 = (mad(_402, _116, mad(_397, _388, (_392 * _386))) + _407) / _424;
    _429 = rsqrt(dot(float3(_425, _426, _427), float3(_425, _426, _427)));  // [sem: invLength]
    _431 = ((uint)(_111.x & 24) > (uint)23);  // [sem: _3__36__0__0__g_stencil_load_derived]
    if (_431) {
      if (_307) {
        _437 = float(saturate(_273));
      } else {
        _437 = 0.0f;
      }
      _439 = (uint)((half)(_272 * 255.0h));
      if (_181) {
        _448 = select(((_439 & 128) != 0), 1.0f, 0.0f);
        _449 = (((float)((uint)((uint)(_439 & 127)))) * 0.007874016f);
      } else {
        _448 = 0.0f;
        _449 = 0.0f;
      }
      _450 = half(_449);
      _452 = (_450 > 0.99902344h);
      _457 = _448;
      _458 = _437;
      _459 = _450;
      _460 = (half)(select(_308, 0.010002136f, _273));
      _461 = (half)(select(_452, 1.0f, _303));
      _462 = (half)(select(_452, 1.0f, _304));
      _463 = (half)(select(_452, 1.0f, _305));
    } else {
      _457 = 0.0f;
      _458 = 0.0f;
      _459 = _384;
      _460 = _273;
      _461 = _303;
      _462 = _304;
      _463 = _305;
    }
    // RenoDX: >>> [Patch: FoliageColorCorrect] [Version: 1.16.00]
    // Description: Applies RenoDX foliage color shaping to foliage stencil materials (stencil ids
    //              12..18) right after the shader has resolved the direct-diffuse base color for the
    //              pixel. Vanilla foliage albedo reads flat and yellow-green under strong sun, so the
    //              helper re-balances hue and saturation. The shadow-map visibility term from
    //              g_sceneShadowColor is passed in so foliage that is shadowed is not pushed through
    //              the fully sunlit shaping curve, which would otherwise make shaded leaves glow.
    //              Gated by FOLIAGE_COLOR_CORRECT; at 0 the block does not execute.
    if (FOLIAGE_COLOR_CORRECT > 0.0f && ((uint)(_113 - 12) < 7u)) {
      float3 _rndx_fcBaseColor = float3(float(_461), float(_462), float(_463));
      half4 _rndx_fcShadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_95, _97, 0));
      float _rndx_fcShadowVis = saturate(dot(float3(_rndx_fcShadow.xyz), float3(0.2126f, 0.7152f, 0.0722f)));
      float3 _rndx_fcCorrected = FoliageColorCorrect(_rndx_fcBaseColor, _sunDirection.xyz, _rndx_fcShadowVis, float3(1.0f, 1.0f, 1.0f));
      float3 _rndx_fscColor = FoliageSelectiveColor(_rndx_fcCorrected);
      _461 = half(_rndx_fscColor.x);
      _462 = half(_rndx_fscColor.y);
      _463 = half(_rndx_fscColor.z);
    }
    // RenoDX: <<< [Patch: FoliageColorCorrect]
    _464 = float(_279);
    _465 = float(_280);
    _466 = float(_281);
    _467 = _429 * _425;
    _468 = -0.0f - _467;
    _469 = _429 * _426;
    _470 = -0.0f - _469;
    _471 = _429 * _427;
    _472 = -0.0f - _471;
    _474 = saturate(dot(float3(_468, _470, _472), float3(_464, _465, _466)));  // [sem: expr_sat]
    _475 = _111.x & 128;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _476 = (_475 == 0);
    if (_476) {
      bool __defer_477_493 = false;
      if ((uint)_113 > (uint)50) {
        if (!or(((_111.x & 125) == 105), ((uint)_113 < (uint)68))) {
          __defer_477_493 = true;
        } else {
          _496 = true;
        }
      } else {
        if ((uint)_113 > (uint)10) {
          if ((uint)_113 < (uint)20) {
            if (_203 == 14) {
              __defer_477_493 = true;
            } else {
              _496 = true;
            }
          } else {
            if (!((_111.x & 125) == 105)) {
              __defer_477_493 = true;
            } else {
              _496 = true;
            }
          }
        } else {
          __defer_477_493 = true;
        }
      }
      if (__defer_477_493) {
        _496 = (_113 == 98);
      }
    } else {
      _496 = true;
    }
    [branch]
    if (_431) {
      _505 = (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(_95, _97, 0)))).x) & 16777215)))) * 5.960465e-08f);
    } else {
      _505 = _108.x;
    }
    _507 = _projToPrevProj[0].x;
    _508 = _projToPrevProj[1].x;
    _509 = _projToPrevProj[3].x;
    _511 = _projToPrevProj[0].y;
    _512 = _projToPrevProj[1].y;
    _513 = _projToPrevProj[3].y;
    _515 = _projToPrevProj[0].z;
    _516 = _projToPrevProj[1].z;
    _517 = _projToPrevProj[3].z;
    _519 = _projToPrevProj[0].w;
    _520 = _projToPrevProj[1].w;
    _521 = _projToPrevProj[3].w;
    _533 = mad(_517, _505, mad(_513, _388, (_509 * _386))) + _521;
    if (_496) {
      _540 = __3__36__0__0__g_velocity.Load(int3(_95, _97, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _546 = (_540.x * 2.0f);
      _547 = (_540.y * 2.0f);
    } else {
      _546 = (((mad(_515, _505, mad(_511, _388, (_507 * _386))) + _519) / _533) - _386);
      _547 = (((mad(_516, _505, mad(_512, _388, (_508 * _386))) + _520) / _533) - _388);
    }
    _549 = _nearFarProj.x;
    _551 = _549 / max(1e-07f, _505);
    _552 = _546 * 0.5f;
    _553 = _547 * 0.5f;
    _554 = _552 + _105;
    _555 = _106 - _553;
    _563 = select(or(or((_554 < 0.0f), (_554 > 1.0f)), or((_555 < 0.0f), (_555 > 1.0f))), 1.0f, 0.0f);
    _565 = _bufferSizeAndInvSize.x;
    _566 = _bufferSizeAndInvSize.y;
    _569 = (_565 * _554) + -0.5f;
    _570 = (_566 * _555) + -0.5f;
    _573 = (int)(floor(_569));
    _574 = (int)(floor(_570));
    _575 = (float)((int)(_573));
    _576 = (float)((int)(_574));
    _579 = _bufferSizeAndInvSize.z;
    _580 = _bufferSizeAndInvSize.w;
    _581 = (_575 + 0.5f) * _579;
    _582 = (_576 + 0.5f) * _580;
    _585 = __3__36__0__0__g_depthOpaquePrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_581, _582));  // [sem: _3__36__0__0__g_depthOpaquePrev_gather]
    _608 = mad(((uint)((uint)(_585.w)) >> 24), 16777216, mad(((uint)((uint)(_585.z)) >> 24), 65536, mad(((uint)((uint)(_585.y)) >> 24), 256, ((uint)((uint)(_585.x)) >> 24))));
    if (_476) {
      bool __defer_609_627 = false;
      if ((uint)_113 > (uint)50) {
        if (!or((_113 == 98), or(((_111.x & 125) == 105), ((uint)_113 < (uint)68)))) {
          __defer_609_627 = true;
        } else {
          _638 = 0.0f;
        }
      } else {
        if ((uint)_113 > (uint)10) {
          if ((uint)_113 < (uint)20) {
            if (_203 == 14) {
              __defer_609_627 = true;
            } else {
              _638 = 0.0f;
            }
          } else {
            if (!((_111.x & 125) == 105)) {
              __defer_609_627 = true;
            } else {
              _638 = 0.0f;
            }
          }
        } else {
          __defer_609_627 = true;
        }
      }
      if (__defer_609_627) {
        _629 = _diffViewPosAccurate.x;
        _630 = _diffViewPosAccurate.y;
        _631 = _diffViewPosAccurate.z;
        _633 = _viewDir.x;
        _634 = _viewDir.y;
        _635 = _viewDir.z;
        _638 = dot(float3(_633, _634, _635), float3(_629, _630, _631));
      }
    } else {
      _638 = 0.0f;
    }
    _644 = _screenPercentage.x;
    _645 = _screenPercentage.y;
    _646 = _644 * 2.0f;
    _647 = _646 * abs(_105 + -0.5f);
    _648 = _645 * 2.0f;
    _649 = _648 * abs(_106 + -0.5f);
    _653 = sqrt(dot(float2(_647, _649), float2(_647, _649)) + 1.0f) * _551;
    _670 = _646 * abs(_554 + -0.5f);
    _671 = _648 * abs(_555 + -0.5f);
    _674 = sqrt(dot(float2(_670, _671), float2(_670, _671)) + 1.0f);
    _689 = or(((uint)((int)(_113) + (int)(-97)) < (uint)2), _352);
    _691 = _551 * _551;
    _693 = (_691 * select(_689, 0.5f, 0.2f)) + 1.0f;
    _696 = (int)(_113) + (int)(-51);
    _697 = ((uint)_696 < (uint)17);
    if (_697) {
      _700 = _diffViewPosAccurate.x;
      _701 = _diffViewPosAccurate.y;
      _702 = _diffViewPosAccurate.z;
      _716 = (1000.0f - (saturate((float)((bool)((sqrt(((_700 * _700) + (_701 * _701)) + (_702 * _702)) * 50.0f) > 1.0f))) * 875.0f));
    } else {
      _716 = 50.0f;
    }
    _722 = _temporalReprojectionParams.y;
    _724 = select(_697, 0.0f, ((max(0.0f, (_551 + -1.0f)) * 0.1f) * _722));
    _729 = max(0.0f, (abs(_653 - (_674 * ((_549 / max(1e-07f, (((float)((uint)((uint)(_585.x & 16777215)))) * 5.960465e-08f))) - _638))) - _724));
    _730 = max(0.0f, (abs(_653 - (_674 * ((_549 / max(1e-07f, (((float)((uint)((uint)(_585.y & 16777215)))) * 5.960465e-08f))) - _638))) - _724));
    _731 = max(0.0f, (abs(_653 - (_674 * ((_549 / max(1e-07f, (((float)((uint)((uint)(_585.z & 16777215)))) * 5.960465e-08f))) - _638))) - _724));
    _732 = max(0.0f, (abs(_653 - (_674 * ((_549 / max(1e-07f, (((float)((uint)((uint)(_585.w & 16777215)))) * 5.960465e-08f))) - _638))) - _724));
    _733 = _729 * _729;
    _734 = _730 * _730;
    _735 = _731 * _731;
    _736 = _732 * _732;
    _738 = (-1.442695f / ((_691 * 0.1f) + 1.0f)) * select(_689, 0.2f, _716);
    _751 = select((_733 > _693), 0.0f, exp2(_733 * _738));
    _752 = select((_734 > _693), 0.0f, exp2(_734 * _738));
    _753 = select((_735 > _693), 0.0f, exp2(_735 * _738));
    _754 = select((_736 > _693), 0.0f, exp2(_736 * _738));
    if (!_431) {
      _758 = or((_203 == 66), (_113 == 52));
      _759 = _608 & 127;
      _760 = _608 & 32512;
      _761 = _608 & 8323072;
      _762 = _608 & 2130706432;
      _784 = ((uint)((int)(_759) + (int)(-51)) < (uint)17);
      _786 = ((uint)((uint)(_608)) >> 8) & 127;
      _788 = ((uint)((int)(_786) + (int)(-51)) < (uint)17);
      _790 = ((uint)((uint)(_608)) >> 16) & 127;
      _792 = ((uint)((int)(_790) + (int)(-51)) < (uint)17);
      _794 = ((uint)((uint)(_608)) >> 24) & 127;
      _796 = ((uint)((int)(_794) + (int)(-51)) < (uint)17);
      _809 = or((_475 != 0), _697);
      _818 = (_113 == 6);
      _840 = ((uint)((int)(_113) + (int)(-105)) < (uint)3);
      _898 = (_751 * ((float)((bool)(and(or(_758, and((_759 != 52), ((_608 & 126) != 66))), (!or((_809 ^ or(((_608 & 128) != 0), _784)), or((_818 ^ (_759 == 6)), or((_697 ^ _784), (_840 ^ or((_759 == 107), ((uint)((int)(_759) + (int)(-105)) < (uint)2))))))))))));
      _899 = (_752 * ((float)((bool)(and(or(_758, and((_760 != 13312), ((_608 & 32256) != 16896))), (!or((_809 ^ or(((_608 & 32768) != 0), _788)), or((_818 ^ (_760 == 1536)), or((_697 ^ _788), (_840 ^ or(((_608 & 32000) == 26880), (_760 == 27136))))))))))));
      _900 = (_753 * ((float)((bool)(and(or(_758, and((_761 != 3407872), ((_608 & 8257536) != 4325376))), (!or((_809 ^ or(((_608 & 8388608) != 0), _792)), or((_818 ^ (_761 == 393216)), or((_697 ^ _792), (_840 ^ or(((_608 & 8192000) == 6881280), (_761 == 6946816))))))))))));
      _901 = (_754 * ((float)((bool)(and(or(_758, and((_762 != 872415232), ((_608 & 2113929216) != 1107296256))), (!or((_809 ^ or(((int)_608 < (int)0), _796)), or((_818 ^ (_762 == 100663296)), or((_697 ^ _796), (_840 ^ or(((_608 & 2097152000) == 1761607680), (_762 == 1778384896))))))))))));
      _902 = ((int)(uint)((int)(or(or((_762 == 671088640), ((uint)((int)(_794) + (int)(-12)) < (uint)9)), or(or((_761 == 2621440), ((uint)((int)(_790) + (int)(-12)) < (uint)9)), or(or((_759 == 40), ((uint)((int)(_759) + (int)(-12)) < (uint)9)), or((_760 == 10240), ((uint)((int)(_786) + (int)(-12)) < (uint)9))))))));
    } else {
      _898 = _751;
      _899 = _752;
      _900 = _753;
      _901 = _754;
      _902 = 0;
    }
    _904 = __3__36__0__0__g_sceneNormalPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_581, _582));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather]
    _923 = min(1.0f, ((((float)((uint)((uint)(_904.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _924 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_904.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _925 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_904.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _927 = rsqrt(dot(float3(_923, _924, _925), float3(_923, _924, _925)));  // [sem: invLength]
    _932 = saturate(dot(float3(_464, _465, _466), float3((_927 * _923), (_927 * _924), (_927 * _925))));  // [sem: expr_sat]
    _947 = min(1.0f, ((((float)((uint)((uint)(_904.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _948 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_904.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _949 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_904.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _951 = rsqrt(dot(float3(_947, _948, _949), float3(_947, _948, _949)));  // [sem: invLength]
    _956 = saturate(dot(float3(_464, _465, _466), float3((_951 * _947), (_951 * _948), (_951 * _949))));  // [sem: expr_sat]
    _971 = min(1.0f, ((((float)((uint)((uint)(_904.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _972 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_904.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _973 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_904.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _975 = rsqrt(dot(float3(_971, _972, _973), float3(_971, _972, _973)));  // [sem: invLength]
    _980 = saturate(dot(float3(_464, _465, _466), float3((_975 * _971), (_975 * _972), (_975 * _973))));  // [sem: expr_sat]
    _995 = min(1.0f, ((((float)((uint)((uint)(_904.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _996 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_904.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _997 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_904.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _999 = rsqrt(dot(float3(_995, _996, _997), float3(_995, _996, _997)));  // [sem: invLength]
    _1004 = saturate(dot(float3(_464, _465, _466), float3((_999 * _995), (_999 * _996), (_999 * _997))));  // [sem: expr_sat]
    _1005 = (_203 == 66);
    _1007 = (_113 == 52);
    _1009 = select(or(_1007, or(_1005, _689)), 0.01f, 1.0f);
    _1026 = _569 - _575;
    _1027 = _570 - _576;
    _1028 = 1.0f - _1026;
    _1029 = 1.0f - _1027;
    _1034 = (_1028 * _1027) * _898;
    _1036 = (_1027 * _1026) * _899;
    _1038 = (_1029 * _1026) * _900;
    _1040 = (_1029 * _1028) * _901;
    _1042 = saturate(select(_431, 1.0f, (pow(_980, _1009))) * _1034);  // [sem: expr_sat]
    _1043 = saturate(select(_431, 1.0f, (pow(_1004, _1009))) * _1036);  // [sem: expr_sat]
    _1044 = saturate(select(_431, 1.0f, (pow(_956, _1009))) * _1038);  // [sem: expr_sat]
    _1045 = saturate(select(_431, 1.0f, (pow(_932, _1009))) * _1040);  // [sem: expr_sat]
    _1048 = asint(__3__37__0__0__g_structureCounterBuffer.Load(8));
    _1049 = WaveReadLaneFirst(_1048);
    [branch]
    if (!(_1049 == 0)) {
      _1057 = (((uint)(__3__36__0__0__g_tiledManyLightsMasks.Load(int3(((int)(_95) >> 5), ((int)(_97) >> 5), 0)))).x) & 4;
      _1059 = (uint)((uint)(_1057)) >> 2;
      if (!(_1057 == 0)) {
        _1067 = max((saturate(dot(float3(_359, _360, _361), float3(0.212671f, 0.71516f, 0.072169f)) * 0.01f) * 0.875f), _563);
        _1068 = _1059;
      } else {
        _1067 = _563;
        _1068 = _1059;
      }
    } else {
      _1067 = _563;
      _1068 = 0;
    }
    _1070 = _temporalReprojectionParams.w;
    _1072 = _environmentLightingHistory[1].w;
    _1075 = _renderParams.y;
    _1078 = saturate(max(_1067, ((_1072 + _1070) + _1075)));  // [sem: expr_sat]
    _1079 = (uint)((uint)(_574)) + (uint)(1);
    _1081 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_573, _1079, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1086 = (uint)((uint)(_573)) + (uint)(1);
    _1087 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1086, _1079, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1092 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1086, _574, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1097 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_573, _574, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1102 = dot(float4(_1042, _1043, _1044, _1045), float4(1.0f, 1.0f, 1.0f, 1.0f));
    _1111 = saturate(dot(float4(_1042, _1043, _1044, _1045), float4(float(_1081.w), float(_1087.w), float(_1092.w), float(_1097.w))) * (1.0f / max(1.0f, _1102)));
    _1116 = sqrt((_547 * _547) + (_546 * _546)) * 50.0f;
    if (_697) {
      _1125 = saturate(1.0f - _1116);  // [sem: expr_sat]
    } else {
      _1125 = (1.0f - (saturate(_1116) * 0.5f));  // [sem: expr_sat]
    }
    _1127 = _bufferSizeAndInvSize.w;
    _1129 = max(1.0f, (_1127 * 2160.0f));
    _1130 = select(_306, 1.0f, _1111);
    _1133 = __3__36__0__0__g_manyLightsMoments.SampleLevel(__3__40__0__0__g_sampler, float2(_105, _106), 0.0f);  // [sem: _3__36__0__0__g_manyLightsMoments_sampleLod]
    _1138 = saturate(_1133.w);  // [sem: expr_sat]
    _1141 = 1.0f / max(1e-06f, _1102);
    _1143 = _1141 * _1042;
    _1144 = _1141 * _1043;
    _1145 = _1141 * _1044;
    _1146 = _1141 * _1045;
    if (!((_1141 * _1102) == 0.0f)) {
      _1159 = _renderParams.z;
      _1164 = saturate(saturate(max(_1078, (1.0f / ((min(31.0f, ((_1125 * 15.0f) * _1129)) * saturate((_1130 * _1130) * 4.0f)) + 1.0f))) + _1159));
    } else {
      _1164 = 1.0f;  // [sem: expr_sat]
    }
    _1205 = _exposure4.x;
    _1206 = 1.0f / _1205;
    _1207 = _exposure4.y;
    _1223 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1146 * float(_1097.x)) + ((_1145 * float(_1092.x)) + ((_1143 * float(_1081.x)) + (_1144 * float(_1087.x))))))) * _1207)))));
    _1224 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1146 * float(_1097.y)) + ((_1145 * float(_1092.y)) + ((_1143 * float(_1081.y)) + (_1144 * float(_1087.y))))))) * _1207)))));
    _1225 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1146 * float(_1097.z)) + ((_1145 * float(_1092.z)) + ((_1143 * float(_1081.z)) + (_1144 * float(_1087.z))))))) * _1207)))));
    if (_1075 == 0.0f) {
      _1228 = dot(float3(_1223, _1224, _1225), float3(0.212671f, 0.71516f, 0.072169f));
      _1244 = ((min(_1228, _1133.y) / max(1e-06f, _1228)) * _1138) + saturate(1.0f - _1138);
      _1249 = saturate(((_1138 * 0.5f) * saturate(((_1133.x - _1228) * 2.0f) / max(1e-06f, _1133.x))) + _1164);  // [sem: expr_sat]
      _1250 = (_1244 * _1223);
      _1251 = (_1244 * _1224);
      _1252 = (_1244 * _1225);
    } else {
      _1249 = _1164;  // [sem: expr_sat]
      _1250 = _1223;
      _1251 = _1224;
      _1252 = _1225;
    }
    if (!_306) {
      _1257 = saturate(_1111 + 0.0625f);  // [sem: expr_sat]
    } else {
      _1257 = 0.0f;  // [sem: expr_sat]
    }
    _1264 = ((_359 - _1250) * _1249) + _1250;
    _1265 = ((_360 - _1251) * _1249) + _1251;
    _1266 = ((_361 - _1252) * _1249) + _1252;
    __3__38__0__1__g_diffuseResultUAV[int2(_95, _97)] = float4((half)(half(_1264)), (half)(half(_1265)), (half)(half(_1266)), (half)(half(_1257)));
    _1274 = float(_461);
    _1275 = float(_462);
    _1276 = float(_463);
    if ((_111.x & 123) == 51) {
      _1283 = saturate(((_1275 + _1274) + _1276) * 1.2f);  // [sem: expr_sat]
    } else {
      _1283 = 1.0f;  // [sem: expr_sat]
    }
    _1284 = float(_459);
    _1290 = (0.7f / min(max(max(max(_1274, _1275), _1276), 0.01f), 0.7f)) * _1283;
    _1300 = (((_1290 * _1274) + -0.04f) * _1284) + 0.04f;
    _1301 = (((_1290 * _1275) + -0.04f) * _1284) + 0.04f;
    _1302 = (((_1290 * _1276) + -0.04f) * _1284) + 0.04f;
    _1304 = select(_431, 1.0f, float(_363.y));
    if (!_431) {
      _1309 = (half)(saturate((half)(1.0h - (half)(_363.x))));  // [sem: _3__36__0__0__g_sceneAO_load_derived]
    } else {
      _1309 = 1.0h;  // [sem: _3__36__0__0__g_sceneAO_load_derived]
    }
    _1310 = float(_1309);
    if (!or((_113 == 98), or((_203 == 96), (_113 == 108)))) {
      if ((uint)((int)(_113) + (int)(-105)) < (uint)2) {
        _1324 = _181;
        _1331 = (half)(select(or((_113 == 65), or((_113 == 107), _1324)), 0.0f, _459));
      } else {
        if (!((uint)((int)(_113) + (int)(-11)) < (uint)9)) {
          _1324 = false;
          _1331 = (half)(select(or((_113 == 65), or((_113 == 107), _1324)), 0.0f, _459));
        } else {
          _1331 = 0.0h;
        }
      }
    } else {
      _1331 = 0.0h;
    }
    _1332 = float(_460);
    _1333 = max(0.1f, _1332);
    _1337 = (_427 * _427) + (_425 * _425);
    [branch]
    if (_460 < 0.099975586h) {
      _1349 = ((__3__36__0__0__g_specularRayHitDistance.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_105, _106), 0.0f)).x);
    } else {
      _1349 = min(1000.0f, (sqrt(_1337 + (_426 * _426)) * 2.0f));
    }
    _1352 = _nearFarProj.x;
    _1353 = _1352 / (_1349 + _117);
    _1355 = _projToPrevProj[0].x;
    _1356 = _projToPrevProj[1].x;
    _1357 = _projToPrevProj[3].x;
    _1359 = _projToPrevProj[0].y;
    _1360 = _projToPrevProj[1].y;
    _1361 = _projToPrevProj[3].y;
    _1363 = _projToPrevProj[0].z;
    _1364 = _projToPrevProj[1].z;
    _1365 = _projToPrevProj[3].z;
    _1367 = _projToPrevProj[0].w;
    _1368 = _projToPrevProj[1].w;
    _1369 = _projToPrevProj[3].w;
    _1371 = mad(_1359, _388, (_1355 * _386));
    _1375 = mad(_1360, _388, (_1356 * _386));
    _1379 = mad(_1361, _388, (_1357 * _386));
    _1381 = mad(_1365, _1353, _1379) + _1369;
    _1389 = mad(_1365, _108.x, _1379) + _1369;
    _1390 = (mad(_1363, _108.x, _1371) + _1367) / _1389;
    _1391 = (mad(_1364, _108.x, _1375) + _1368) / _1389;
    _1392 = _1390 - _386;
    _1393 = _1391 - _388;
    _1394 = ((mad(_1363, _1353, _1371) + _1367) / _1381) - _1390;
    _1395 = ((mad(_1364, _1353, _1375) + _1368) / _1381) - _1391;
    _1402 = _renderParams.y;
    _1406 = select(or(_307, or(_204, (_1402 > 0.0f))), 1.0f, _1304);
    _1407 = _1406 * _338.x;
    _1408 = _1406 * _338.y;
    _1409 = _1406 * _338.z;
    _1410 = float(_1331);
    _1412 = _cavityParams.y;
    _1415 = min(max((_1412 + -1.0f), 0.0f), 2.0f);
    _1441 = saturate(saturate(1.0f - (((_1410 * _117) / max(0.001f, _474)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_1415 * 0.075f)) + max(0.02f, _1332)) + (saturate(_117 * 0.025f) * 0.1f)) * min(max((_117 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_1410) * 0.75f)));
    if (_113 == 64) {
      _1450 = ((saturate(_117 * 0.25f) * (_1441 + -0.39990234f)) + 0.39990234f);
    } else {
      _1450 = _1441;
    }
    _1452 = (_1415 * 16.0f) + 16.0f;
    _1458 = select((_1415 > 1.0f), 0.0f, saturate((1.0f / _1452) * (_117 - _1452)));
    _1459 = (_113 == 105);
    if (_1459) {
      _1467 = 1.0f;
      _1471 = select((_113 == 65), 0.0f, _1467);
    } else {
      if (!_431) {
        _1467 = select((_113 == 107), 1.0f, ((_1458 + _1450) - (_1458 * _1450)));
        _1471 = select((_113 == 65), 0.0f, _1467);
      } else {
        _1471 = 0.0f;
      }
    }
    _1473 = _lightingParams.y;
    _1477 = saturate(_117 * 0.0625f);  // [sem: expr_sat]
    _1481 = saturate(1.0f - (select((_1473 == 0.0f), 0.0f, _1471) * _1477)) * saturate(sqrt((_1395 * _1395) + (_1394 * _1394)));
    bool __defer_1470_1489 = false;
    if ((uint)_113 > (uint)50) {
      if (and(((uint)_113 < (uint)68), or(_1005, _1007))) {
        __defer_1470_1489 = true;
      } else {
        _1492 = _1333;
      }
    } else {
      if (_1005) {
        __defer_1470_1489 = true;
      } else {
        _1492 = _1333;
      }
    }
    if (__defer_1470_1489) {
      _1492 = max(0.9f, _1333);
    }
    _1493 = _1492 * _1492;
    _1494 = _1493 * _1493;
    _1507 = (((_1494 * _980) - _980) * _980) + 1.0f;
    _1508 = (((_1494 * _1004) - _1004) * _1004) + 1.0f;
    _1509 = (((_1494 * _956) - _956) * _956) + 1.0f;
    _1510 = (((_1494 * _932) - _932) * _932) + 1.0f;
    _1527 = select(_307, 1.0f, saturate((_1494 / (_1507 * _1507)) * _980));
    _1528 = select(_307, 1.0f, saturate((_1494 / (_1508 * _1508)) * _1004));
    _1529 = select(_307, 1.0f, saturate((_1494 / (_1509 * _1509)) * _956));
    _1530 = select(_307, 1.0f, saturate((_1494 / (_1510 * _1510)) * _932));
    _1550 = (((((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1086, _1079, 0))).x) * saturate(_1036)) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_573, _1079, 0))).x) * saturate(_1034))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1086, _574, 0))).x) * saturate(_1038))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_573, _574, 0))).x) * saturate(_1040));
    _1566 = exp2(log2(saturate(max(((1.0f - _1333) * 0.75f), (1.0f - _474)))) * 0.1f);
    _1568 = (_1333 * _1333) + 1.001f;
    _1584 = select(_307, 1.0f, saturate((_1129 * _1129) * exp2(((((_1481 * 40.0f) * ((_1566 + _1568) / (_1568 - _1566))) + 1.0f) * 0.5f) * log2(saturate(_1333 * 1.5f)))));
    if (or(((uint)((int)(_113) + (int)(-12)) < (uint)9), or((_113 == 40), (_902 != 0)))) {
      _1598 = ((saturate(_117 * 0.005f) * (_1584 + -1.0f)) + 1.0f);
      _1599 = false;
      _1600 = max(0.25f, _1550);
    } else {
      _1598 = _1584;
      _1599 = true;
      _1600 = _1550;
    }
    _1601 = _546 - _1392;
    _1602 = _547 - _1393;
    if (or(_697, and(_496, _1599))) {
      _1615 = (31.0f - (saturate(sqrt((_1602 * _1602) + (_1601 * _1601)) * 200.0f) * 24.0f));
    } else {
      _1615 = 63.0f;
    }
    _1620 = (_1333 * 3.0f) * saturate(1.0f - (_1481 * 20.0f));
    if (_697) {
      _1624 = max(3.0f, _1620);
    } else {
      _1624 = _1620;
    }
    _1634 = _renderParams.z;
    if (_1634 > 0.0f) {
      _1641 = saturate((_1481 * 200.0f) + 0.125f);  // [sem: expr_sat]
    } else {
      _1641 = 0.0f;  // [sem: expr_sat]
    }
    _1642 = max(max(saturate(_1078), min(0.25f, saturate(max(0.0f, (1.0f / (max(_1624, ((_1600 * _1598) * _1615)) + 1.0f)))))), _1641);
    [branch]
    if (_431) {
      _1649 = _bufferSizeAndInvSize.x;
      _1650 = _bufferSizeAndInvSize.y;
      _1653 = (_1649 * ((_1392 * 0.5f) + _105)) + -0.5f;
      _1654 = (_1650 * (_106 - (_1393 * 0.5f))) + -0.5f;
      _1657 = (int)(floor(_1653));
      _1658 = (int)(floor(_1654));
      _1659 = (float)((int)(_1657));
      _1660 = (float)((int)(_1658));
      _1661 = _1653 - _1659;
      _1662 = _1654 - _1660;
      _1663 = 1.0f - _1661;
      _1664 = 1.0f - _1662;
      _1665 = _1664 * _1663;
      _1666 = _1664 * _1661;
      _1667 = _1663 * _1662;
      _1668 = _1662 * _1661;
      [branch]
      if (_307) {
        _1671 = _bufferSizeAndInvSize.w;
        _1674 = _bufferSizeAndInvSize.z;
        _1690 = __3__36__0__0__g_stencilPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(((_1659 + 0.5f) * _1674), ((_1660 + 0.5f) * _1671)));
        _1697 = mad(_1690.w, 16777216, mad(_1690.z, 65536, mad(_1690.y, 256, _1690.x)));
        _1726 = saturate(((float)((bool)(and(((uint)(_1697 & 24) > (uint)23), ((_1697 & 127) != 24))))) * saturate((_1527 * _898) * _1667));
        _1727 = saturate(((float)((bool)(and(((uint)(_1697 & 6144) > (uint)5888), ((_1697 & 32512) != 6144))))) * saturate((_1528 * _899) * _1668));
        _1728 = saturate(((float)((bool)(and(((uint)(_1697 & 1572864) > (uint)1507328), ((_1697 & 8323072) != 1572864))))) * saturate((_1529 * _900) * _1666));
        _1729 = saturate(((float)((bool)(and(((uint)(_1697 & 402653184) > (uint)385875968), ((_1697 & 2130706432) != 402653184))))) * saturate((_1530 * _901) * _1665));
        _1754 = max(saturate(min(max(((_458 / (((_117 * _117) * 0.005f) + 1.0f)) + (_1481 * 500.0f)), 0.03125f), 0.5f) + _1642), saturate(1.0f - dot(float4(_1726, _1727, _1728, _1729), float4(1.0f, 1.0f, 1.0f, 1.0f))));
        _1755 = _1657;
        _1756 = _1658;
        _1757 = _1726;  // [sem: expr_sat]
        _1758 = _1727;  // [sem: expr_sat]
        _1759 = _1728;  // [sem: expr_sat]
        _1760 = _1729;  // [sem: expr_sat]
      } else {
        _1754 = (saturate((sqrt((_1393 * _1393) + (_1392 * _1392)) * 50.0f) + 0.125f) * 0.875f);
        _1755 = _1657;
        _1756 = _1658;
        _1757 = _1667;  // [sem: expr_sat]
        _1758 = _1668;  // [sem: expr_sat]
        _1759 = _1666;  // [sem: expr_sat]
        _1760 = _1665;  // [sem: expr_sat]
      }
    } else {
      _1754 = _1642;
      _1755 = _573;
      _1756 = _574;
      _1757 = saturate(_1527 * _1034);  // [sem: expr_sat]
      _1758 = saturate(_1528 * _1036);  // [sem: expr_sat]
      _1759 = saturate(_1529 * _1038);  // [sem: expr_sat]
      _1760 = saturate(_1530 * _1040);  // [sem: expr_sat]
    }
    _1761 = (uint)((uint)(_1756)) + (uint)(1);
    _1763 = __3__36__0__0__g_specularResultPrev.Load(int3(_1755, _1761, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _1776 = ((float)((bool)(!(_431 ^ ((half)(_1763.w) < 0.0h))))) * _1757;
    _1782 = (uint)((uint)(_1755)) + (uint)(1);
    _1783 = __3__36__0__0__g_specularResultPrev.Load(int3(_1782, _1761, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _1796 = ((float)((bool)(!(_431 ^ ((half)(_1783.w) < 0.0h))))) * _1758;
    _1806 = __3__36__0__0__g_specularResultPrev.Load(int3(_1782, _1756, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _1819 = ((float)((bool)(!(_431 ^ ((half)(_1806.w) < 0.0h))))) * _1759;
    _1829 = __3__36__0__0__g_specularResultPrev.Load(int3(_1755, _1756, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _1842 = ((float)((bool)(!(_431 ^ ((half)(_1829.w) < 0.0h))))) * _1760;
    _1860 = -0.0f - min(0.0f, (-0.0f - ((((_1776 * float(_1763.x)) + (_1796 * float(_1783.x))) + (_1819 * float(_1806.x))) + (_1842 * float(_1829.x)))));
    _1861 = -0.0f - min(0.0f, (-0.0f - ((((_1776 * float(_1763.y)) + (_1796 * float(_1783.y))) + (_1819 * float(_1806.y))) + (_1842 * float(_1829.y)))));
    _1862 = -0.0f - min(0.0f, (-0.0f - ((((_1776 * float(_1763.z)) + (_1796 * float(_1783.z))) + (_1819 * float(_1806.z))) + (_1842 * float(_1829.z)))));
    _1871 = max(_1754, select(_697, 0.0f, (saturate(max(0.0f, saturate(((1.0f - _1304) - _1310) * 2.0f))) * 0.25f)));
    if (!or(_431, (!(_1402 == 0.0f)))) {
      _1875 = dot(float3(_1860, _1861, _1862), float3(0.212671f, 0.71516f, 0.072169f));
      _1876 = dot(float3(_1407, _1408, _1409), float3(0.212671f, 0.71516f, 0.072169f));
      _1878 = 1.0f / max(1e-06f, _1876);
      _1885 = ((min(_1875, _1133.z) / max(1e-09f, _1875)) * _1138) + saturate(1.0f - _1138);
      _1917 = max(max(max(_1871, ((_1138 * 0.5f) * saturate((((_1332 * 1000.0f) * _1481) * ((float(1.0h / ((half)(8.0h - ((half)(_460 * 7.0h))))) * _1133.z) - _1875)) / max(1e-06f, _1133.z)))), (saturate(((_1875 - _1876) * _1481) * _1878) * 0.875f)), (saturate((_1875 - (_1876 * 4.0f)) * _1878) * 0.25f));
      _1918 = (_1885 * _1860);
      _1919 = (_1885 * _1861);
      _1920 = (_1885 * _1862);
    } else {
      _1917 = _1871;
      _1918 = _1860;
      _1919 = _1861;
      _1920 = _1862;
    }
    _1923 = _temporalReprojectionParams.w;
    _1925 = _environmentLightingHistory[1].w;
    _1932 = dot(float4(_1776, _1796, _1819, _1842), float4(1.0f, 1.0f, 1.0f, 1.0f));
    _1936 = (1.0f / max(((_1477 * 0.000999f) + 1e-06f), _1932)) * (1.0f - saturate(max(min(0.875f, _1917), (_1925 + _1923))));
    _1937 = _1936 * _1207;
    _1944 = saturate(1.0f - (_1936 * _1932));  // [sem: expr_sat]
    _1952 = (_1944 * max(0.001f, _1310)) - (_1936 * min(0.0f, (-0.0f - ((((_1776 * abs(float(_1763.w))) + (_1796 * abs(float(_1783.w)))) + (_1819 * abs(float(_1806.w)))) + (_1842 * abs(float(_1829.w)))))));
    _1962 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_1937 * _1918) + (_1944 * _1407)))));
    _1963 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_1937 * _1919) + (_1944 * _1408)))));
    _1964 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_1937 * _1920) + (_1944 * _1409)))));
    __3__38__0__1__g_specularResultUAV[int2(_95, _97)] = float4((half)(half(_1962)), (half)(half(_1963)), (half)(half(_1964)), (half)(half(select(_431, (-0.0f - _1952), _1952))));
    __3__38__0__1__g_specularSampleCountUAV[int2(_95, _97)] = saturate((_1600 * 0.984375f) + 0.015625f);
    _1976 = select(_431, 0.0f, _1952);
    _1981 = float(half(lerp(_1976, 1.0f, _1332)));
    _1982 = (_203 == 64);
    _1984 = ((int)(uint)(_182)) ^ 1;
    if ((_1984 & ((int)(uint)(_1982))) == 0) {
      _2000 = saturate(exp2((_1981 * _1981) * (_117 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _1990 = _cavityParams.z;
      _2000 = select((_1990 > 0.0f), 0.0f, 1.0f);  // [sem: expr_sat]
    }
    _2002 = _cavityParams.x;
    _2003 = (_2002 == 0.0f);
    _2004 = select(_2003, 1.0f, _2000);
    if (_1982) {
      _2010 = (_2004 * _1300);
      _2011 = (_2004 * _1301);
      _2012 = (_2004 * _1302);
    } else {
      _2010 = _1300;
      _2011 = _1301;
      _2012 = _1302;
    }
    _2017 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _474), (1.0f - _1981)), 0.0f);
    _2028 = select(or(_1982, _431), 1.0f, _2004) * _1206;
    if ((uint)_696 > (uint)16) {
      if (and((_113 != 7), (!or((_113 == 6), or((_203 == 106), or(((uint)((int)(_113) + (int)(-27)) < (uint)2), or((_113 == 26), or(_431, _1459)))))))) {
        _2059 = exp2(log2(_1976) * (saturate(_117 * 0.03125f) + 1.0f));
        _2061 = _viewPos.x;
        _2062 = _viewPos.y;
        _2063 = _viewPos.z;
        _2068 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_105, _106), 0.0f);  // [sem: _3__36__0__0__g_puddleMask_sampleLod]
        bool __branch_chain_2053;
        if (or((_113 == 15), or((_203 == 12), ((_111.x & 124) == 16)))) {
          _2087 = false;
          _2088 = true;
          __branch_chain_2053 = true;
        } else {
          if (!((uint)_113 > (uint)10)) {
            _2087 = true;
            _2088 = _1459;
            __branch_chain_2053 = true;
          } else {
            if ((uint)_113 < (uint)20) {
              _2087 = false;
              _2088 = _1459;
              __branch_chain_2053 = true;
            } else {
              if (!(_113 == 97)) {
                _2087 = (_113 != 107);
                _2088 = _1459;
                __branch_chain_2053 = true;
              } else {
                _2285 = _1284;
                _2286 = _1332;
                _2287 = _1274;
                _2288 = _1275;
                _2289 = _1276;
                __branch_chain_2053 = false;
              }
            }
          }
        }
        if (__branch_chain_2053) {
          if (_2068.w < 1.0f) {
            _2092 = _weatherCheckFlag;
            if ((_2092 & 5) == 5) {
              if (_2068.y < 1.0f) {
                _2098 = (_113 == 36);
                if (!_2098) {
                  _2101 = _climateTextureSize.x;
                  _2102 = _climateTextureSize.y;
                  _2108 = _climateTextureOnePixelMeter.x;
                  _2109 = _climateTextureOnePixelMeter.y;
                  _2120 = __3__36__0__0__g_climateSandTex.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_2101) >> 1))) + ((_2061 + _425) / _2108)) / ((float)((int)(_2101)))), (1.0f - ((((float)((int)((int)(_2102) >> 1))) + ((_2063 + _427) / _2109)) / ((float)((int)(_2102)))))), 0.0f);
                  _2126 = _2120.x;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2127 = _2120.y;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2128 = _2120.z;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2129 = _2120.w;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                } else {
                  _2126 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2127 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2128 = 0.1f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2129 = 0.5f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                }
                _2131 = _paramGlobalSand.x;
                _2133 = _paramGlobalSand.y;
                _2136 = 1.0f - saturate(((_2062 + _426) - _2131) / _2133);
                if (!(_2136 <= 0.0f)) {
                  _2139 = saturate(_2059);  // [sem: _2059_sat]
                  _2152 = ((_2127 * 0.33951f) + (_2126 * 0.61312f)) + (_2128 * 0.04737f);
                  _2153 = ((_2127 * 0.91636f) + (_2126 * 0.0702f)) + (_2128 * 0.01345f);
                  _2154 = ((_2127 * 0.10958f) + (_2126 * 0.02062f)) + (_2128 * 0.8698f);
                  _2159 = select(_2088, 1.0f, ((float)((bool)(saturate(dot(float3(_464, _465, _466), float3(0.0f, 1.0f, 0.0f))) > 0.5f))));
                  _2161 = _enableSandAO;
                  bool __defer_2138_2194 = false;
                  if (_2161 == 1) {
                    _2164 = 1.0f - _2068.x;  // [sem: _3__36__0__0__g_puddleMask_sampleLod_derived]
                    if (_2098) {
                      _2195 = ((((_2164 * 10.0f) * _2129) * _2136) * _2139);
                      __defer_2138_2194 = true;
                    } else {
                      _2175 = saturate(_2129 + -0.5f);  // [sem: expr_sat]
                      _2198 = _2152;
                      _2199 = _2153;
                      _2200 = _2154;
                      _2201 = ((((_2175 * 2.0f) * max((_2159 * _2068.x), min((_2139 * ((_2068.x * 7.0f) + 3.0f)), (_2175 * 40.0f)))) + (((_2164 * 10.0f) * _2139) * saturate((0.5f - _2129) * 2.0f))) * _2136);
                    }
                  } else {
                    _2193 = ((_2136 * _2129) * _2068.x) * _2159;
                    if (_2098) {
                      _2195 = _2193;
                      __defer_2138_2194 = true;
                    } else {
                      _2198 = _2152;
                      _2199 = _2153;
                      _2200 = _2154;
                      _2201 = _2193;  // [sem: _2195_sat]
                    }
                  }
                  if (__defer_2138_2194) {
                    _2198 = _2152;
                    _2199 = _2153;
                    _2200 = _2154;
                    _2201 = saturate(_2195);  // [sem: _2195_sat]
                  }
                } else {
                  _2198 = 0.0f;
                  _2199 = 0.0f;
                  _2200 = 0.0f;
                  _2201 = 0.0f;  // [sem: _2195_sat]
                }
                _2205 = ((1.0f - _2068.w) * (1.0f - _2068.y)) * _2201;
                _2206 = (_2205 > 0.0001f);
                if (_2206) {
                  if (_2088) {
                    _2209 = saturate(_2205);  // [sem: _2205_sat]
                    _2236 = (((sqrt(_2198 * _1274) - _1274) * _2209) + _1274);
                    _2237 = (((sqrt(_2199 * _1275) - _1275) * _2209) + _1275);
                    _2238 = (((sqrt(_2200 * _1276) - _1276) * _2209) + _1276);
                  } else {
                    _2236 = ((_2205 * (_2198 - _1274)) + _1274);
                    _2237 = ((_2205 * (_2199 - _1275)) + _1275);
                    _2238 = ((_2205 * (_2200 - _1276)) + _1276);
                  }
                } else {
                  _2236 = _1274;
                  _2237 = _1275;
                  _2238 = _1276;
                }
                if (and(_2098, _2206)) {
                  if (_2088) {
                    _2253 = (((sqrt(_1332 * 0.25f) - _1332) * saturate(_2205)) + _1332);
                    _2254 = _2236;
                    _2255 = _2237;
                    _2256 = _2238;
                  } else {
                    _2253 = ((_2205 * (0.25f - _1332)) + _1332);
                    _2254 = _2236;
                    _2255 = _2237;
                    _2256 = _2238;
                  }
                } else {
                  _2253 = _1332;
                  _2254 = _2236;
                  _2255 = _2237;
                  _2256 = _2238;
                }
              } else {
                _2253 = _1332;
                _2254 = _1274;
                _2255 = _1275;
                _2256 = _1276;
              }
              _2257 = saturate(_2254);  // [sem: _2254_sat]
              _2258 = saturate(_2255);  // [sem: _2255_sat]
              _2259 = saturate(_2256);  // [sem: _2256_sat]
              _2264 = (_2253 * (1.0f - _2059)) + _2059;
              _2267 = ((_2253 - _2264) * _2068.y) + _2264;
              _2274 = (((_2059 * _2059) * _2068.z) * ((float)((bool)(_2087)))) * saturate(dot(float3(_464, _465, _466), float3(0.0f, 1.0f, 0.0f)));
              _2275 = _2274 * -0.5f;
              _2285 = (_1284 - (_2059 * _1284));
              _2286 = (_2267 - (_2274 * _2267));
              _2287 = ((_2275 * _2257) + _2257);
              _2288 = ((_2275 * _2258) + _2258);
              _2289 = ((_2275 * _2259) + _2259);
            } else {
              _2285 = _1284;
              _2286 = _1332;
              _2287 = _1274;
              _2288 = _1275;
              _2289 = _1276;
            }
          } else {
            _2285 = _1284;
            _2286 = _1332;
            _2287 = _1274;
            _2288 = _1275;
            _2289 = _1276;
          }
        }
        _2296 = (half)(half(_2285));
        _2297 = (half)(half(_2286));
        _2298 = (half)(half(_2287));
        _2299 = (half)(half(_2288));
        _2300 = (half)(half(_2289));
        _2301 = _2059;
      } else {
        _2296 = _459;
        _2297 = _460;
        _2298 = _461;
        _2299 = _462;
        _2300 = _463;
        _2301 = _1976;
      }
    } else {
      _2296 = _459;
      _2297 = _460;
      _2298 = _461;
      _2299 = _462;
      _2300 = _463;
      _2301 = _1976;
    }
    _2303 = __3__36__0__0__g_sceneShadowColor.Load(int3(_95, _97, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    [branch]
    if (_431) {
      _2309 = __3__36__0__0__g_sceneNormal.Load(int3(_95, _97, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      _2325 = min(1.0f, ((((float)((uint)((uint)(_2309.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _2326 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2309.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _2327 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2309.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _2329 = rsqrt(dot(float3(_2325, _2326, _2327), float3(_2325, _2326, _2327)));  // [sem: invLength]
      _2337 = (half)(half(_2329 * _2325));
      _2338 = (half)(half(_2329 * _2326));
      _2339 = (half)(half(_2329 * _2327));
    } else {
      _2337 = _279;
      _2338 = _280;
      _2339 = _281;
    }
    _2341 = _sunDirection.y;
    _2342 = (_2341 > 0.0f);
    bool __branch_chain_2336;
    if (_2342) {
      __branch_chain_2336 = true;
    } else {
      _2345 = _moonDirection.y;
      if (_2341 > _2345) {
        __branch_chain_2336 = true;
      } else {
        __branch_chain_2336 = false;
      }
    }
    if (__branch_chain_2336) {
      _2348 = _sunDirection.x;
      _2349 = _sunDirection.z;
      _2354 = _2348;
      _2355 = _2341;
      _2356 = _2349;
    } else {
      _2351 = _moonDirection.x;
      _2352 = _moonDirection.z;
      _2354 = _2351;
      _2355 = _2345;
      _2356 = _2352;
    }
    bool __defer_2353_2361 = false;
    if (_2342) {
      __defer_2353_2361 = true;
    } else {
      _2359 = _moonDirection.y;
      if (_2341 > _2359) {
        __defer_2353_2361 = true;
      } else {
        _2397 = _precomputedAmbient7.w;
        _2399 = _underwaterLightExtinction;
        if (!(_2399 == 0.0f)) {
          _2403 = _atmosphereSeaBaseline;
          _2405 = _viewPos.y;
          _2406 = _underwaterExtinctionStartDepth;
          _2409 = _underwaterExtinctionEndDepth;
          _2414 = saturate(((_2403 - _2406) - _2405) / (_2409 - _2406));  // [sem: expr_sat]
        } else {
          _2414 = 0.0f;  // [sem: expr_sat]
        }
        _2416 = _underwatertExtinctionScale.x;
        _2421 = _exposure0.x;
        _2423 = _inverseExposureBoostMax;
        _2429 = _moonDirection.x;
        _2430 = _moonDirection.z;
        _2431 = _sunDirection.x;
        _2432 = _sunDirection.z;
        _2438 = ((exp2(((-0.0f - ((_2399 * _2414) * _2416)) / min(_2423, max(1.0f, _2421))) * 1.442695f) * _2397) * (0.5f - (dot(float3(_2431, _2341, _2432), float3(_2429, _2359, _2430)) * 0.5f)));
      }
    }
    if (__defer_2353_2361) {
      _2363 = _precomputedAmbient7.y;
      _2365 = _underwaterLightExtinction;
      if (!(_2365 == 0.0f)) {
        _2369 = _atmosphereSeaBaseline;
        _2371 = _viewPos.y;
        _2372 = _underwaterExtinctionStartDepth;
        _2375 = _underwaterExtinctionEndDepth;
        _2380 = saturate(((_2369 - _2372) - _2371) / (_2375 - _2372));  // [sem: expr_sat]
      } else {
        _2380 = 0.0f;  // [sem: expr_sat]
      }
      _2382 = _underwatertExtinctionScale.x;
      _2387 = _exposure0.x;
      _2389 = _inverseExposureBoostMax;
      _2438 = (exp2(((-0.0f - ((_2365 * _2380) * _2382)) / min(_2389, max(1.0f, _2387))) * 1.442695f) * _2363);
    }
    _2440 = _earthRadius;
    _2442 = _viewPos.x;
    _2443 = _viewPos.y;
    _2444 = _viewPos.z;
    _2445 = _2442 + _425;
    _2447 = (_2440 + _426) + _2443;
    _2448 = _2444 + _427;
    _2454 = sqrt(((_2445 * _2445) + (_2447 * _2447)) + (_2448 * _2448));
    _2459 = dot(float3((_2445 / _2454), (_2447 / _2454), (_2448 / _2454)), float3(_2354, _2355, _2356));
    _2461 = _atmosphereThickness;
    _2465 = min(max(((_2454 - _2440) / _2461), 16.0f), (_2461 + -16.0f));
    _2473 = max(_2465, 0.0f);
    _2480 = (-0.0f - sqrt((_2473 + (_2440 * 2.0f)) * _2473)) / (_2473 + _2440);
    if (_2459 > _2480) {
      _2503 = ((exp2(log2(saturate((_2459 - _2480) / (1.0f - _2480))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _2503 = ((exp2(log2(saturate((_2480 - _2459) / (_2480 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    _2507 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_2465 + -16.0f) / (_2461 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _2503), 0.0f);
    _2511 = _rayleighScatteringColor;
    _2524 = _mieAerosolDensity;
    _2525 = _mieAerosolAbsorption;
    _2529 = ((_2507.y * 2e-05f) * _2524) * (_2525 + 1.0f);
    _2531 = _ozoneRatio;
    _2547 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_2511)) >> 16) & 255)))) * 1.9607843e-07f) + (_2531 * 2.0556001e-06f)) * _2507.x) + _2529) * -1.442695f);
    _2548 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_2511)) >> 8) & 255)))) * 1.9607843e-07f) + (_2531 * 4.9788005e-06f)) * _2507.x) + _2529) * -1.442695f);
    _2549 = exp2(((((_2531 * 2.1360002e-07f) + (((float)((uint)((uint)(_2511 & 255)))) * 1.9607843e-07f)) * _2507.x) + _2529) * -1.442695f);
    _2565 = sqrt(_1337);
    _2567 = _cloudAltitude;
    _2573 = (_2567 - (max(((_2565 * _2565) + -400000.0f), 0.0f) * 1e-06f)) - _2443;
    _2581 = _cloudThickness;
    _2585 = (_2581 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_2355 > 0.0f))) - (int)((int)(uint)((int)(_2355 < 0.0f)))))) * 0.5f))) + _2573;
    if (_426 < _2573) {
      _2588 = dot(float3(0.0f, 1.0f, 0.0f), float3(_2354, _2355, _2356));
      _2594 = select((abs(_2588) < 1e-08f), 1e+08f, ((_2585 - dot(float3(0.0f, 1.0f, 0.0f), float3(_425, _426, _427))) / _2588));
      _2600 = ((_2594 * _2354) + _425);
      _2601 = _2585;
      _2602 = ((_2594 * _2356) + _427);
    } else {
      _2600 = _425;
      _2601 = _426;
      _2602 = _427;
    }
    _2613 = _cloudScatteringCoefficient;
    _2614 = _distanceScale;
    _2622 = saturate(abs(_2355) * 4.0f);  // [sem: expr_sat]
    _2624 = (_2622 * _2622) * exp2(((_2614 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_2600 * 5e-05f) + 0.5f), ((_2601 - _2573) / _2581), ((_2602 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_2613 / _2614));
    _2631 = ((1.0f - _2624) * saturate(((_426 - _2581) - _2573) * 0.1f)) + _2624;
    _2632 = _2631 * (((_2548 * 0.33951f) + (_2547 * 0.61312f)) + (_2549 * 0.04737f));
    _2633 = _2631 * (((_2548 * 0.91636f) + (_2547 * 0.0702f)) + (_2549 * 0.01345f));
    _2634 = _2631 * (((_2548 * 0.10958f) + (_2547 * 0.02062f)) + (_2549 * 0.8698f));
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The direct beam's atmospheric transmittance is converted to working space on the three
    //              lines above, and the game converts the result a second time here. The conversion's rows
    //              sum to one, so applying it twice keeps the overall brightness and only pulls the colour
    //              toward grey, which strips the warmth the transmittance itself carries. On uses the single
    //              conversion and keeps every other factor, including the cloud blend already folded into
    //              the inputs and the trailing sun/moon scalar, so low-sun light keeps the colour of the sky
    //              it arrives through. Off is the exact vanilla expression.
    _2650 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_2632 * _2438)
                : ((((_2632 * 0.61312f) + (_2633 * 0.33951f)) + (_2634 * 0.04737f)) * _2438);
    _2651 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_2633 * _2438)
                : ((((_2632 * 0.0702f) + (_2633 * 0.91636f)) + (_2634 * 0.01345f)) * _2438);
    _2652 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_2634 * _2438)
                : ((((_2632 * 0.02062f) + (_2633 * 0.10958f)) + (_2634 * 0.8698f)) * _2438);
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
          float3(_2650, _2651, _2652), DawnDuskFactor(_sunDirection.y));
      _2650 = _rndx_dd_direct.x;
      _2651 = _rndx_dd_direct.y;
      _2652 = _rndx_dd_direct.z;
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
      bool _rndx_purkinje_is_moon = !_2342 && (_sunDirection.y <= _moonDirection.y);
      float3 _rndx_purkinje_light = ApplyPurkinjeShift(
          float3(_2650, _2651, _2652), _sunDirection.y, _rndx_purkinje_is_moon);
      _2650 = _rndx_purkinje_light.x;
      _2651 = _rndx_purkinje_light.y;
      _2652 = _rndx_purkinje_light.z;
    }
    // RenoDX: <<< [Patch: PurkinjeDirectLight]
    _2654 = _lightingParams.x;
    _2655 = float(_2303.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _2656 = float(_2303.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _2657 = float(_2303.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    if (!(_342) || !(or(((uint)_113 < (uint)20), (_113 == 107)))) {
      _2665 = (_113 == 20);
    } else {
      _2665 = true;
    }
    if (_113 == 19) {
      _2674 = true;
      _2677 = _2674;
      _2678 = (_113 == 106);
    } else {
      _2668 = (_113 == 107);
      if (!or((_203 == 26), or(_1459, (_113 == 28)))) {
        _2674 = _2668;
        _2677 = _2674;
        _2678 = (_113 == 106);
      } else {
        _2677 = _2668;
        _2678 = true;
      }
    }
    _2679 = float(_2337);
    _2680 = float(_2338);
    _2681 = float(_2339);
    if (_113 == 97) {
      _2692 = ((int)((uint)((uint)((int)(min16uint)((int)(((int)(((uint16_t)(__3__36__0__0__g_sceneDecalMask.Load(int3(_95, _97, 0)))).x)) & 2)))) >> 1) + (int)(97));
    } else {
      _2692 = _113;
    }
    _2695 = (_2692 == 40);
    _2699 = float(saturate(_201));
    _2700 = _2699 * _2699;
    _2701 = _2700 * _2700;
    _2702 = _2701 * _2701;
    _2704 = _bufferSizeAndInvSize.z;
    _2705 = _bufferSizeAndInvSize.w;
    _2713 = ((_2702 * _2702) * select(or(or(_307, or(_2677, _2678)), _2695), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_2704 * _100), (_2705 * _101)), 0.0f))).y);
    _2718 = _2679 - (_2713 * _2679);
    _2719 = (_2713 * (1.0f - _2680)) + _2680;
    _2720 = _2681 - (_2713 * _2681);
    _2722 = rsqrt(dot(float3(_2718, _2719, _2720), float3(_2718, _2719, _2720)));  // [sem: invLength]
    _2723 = _2718 * _2722;
    _2724 = _2719 * _2722;
    _2725 = _2720 * _2722;
    bool __branch_chain_2691;
    if (_2342) {
      __branch_chain_2691 = true;
    } else {
      _2728 = _moonDirection.y;
      if (_2341 > _2728) {
        __branch_chain_2691 = true;
      } else {
        __branch_chain_2691 = false;
      }
    }
    if (__branch_chain_2691) {
      _2731 = _sunDirection.x;
      _2732 = _sunDirection.z;
      _2737 = _2731;
      _2738 = _2341;
      _2739 = _2732;
    } else {
      _2734 = _moonDirection.x;
      _2735 = _moonDirection.z;
      _2737 = _2734;
      _2738 = _2728;
      _2739 = _2735;
    }
    _2740 = _2650 * _2654;
    _2741 = _2651 * _2654;
    _2742 = _2652 * _2654;
    _2743 = _2737 - _467;
    _2744 = _2738 - _469;
    _2745 = _2739 - _471;
    _2747 = rsqrt(dot(float3(_2743, _2744, _2745), float3(_2743, _2744, _2745)));  // [sem: invLength]
    _2748 = _2747 * _2743;
    _2749 = _2747 * _2744;
    _2750 = _2747 * _2745;
    _2751 = dot(float3(_2679, _2680, _2681), float3(_2737, _2738, _2739));
    _2752 = dot(float3(_2723, _2724, _2725), float3(_2737, _2738, _2739));
    _2754 = saturate(dot(float3(_2723, _2724, _2725), float3(_468, _470, _472)));  // [sem: expr_sat]
    _2756 = saturate(dot(float3(_2723, _2724, _2725), float3(_2748, _2749, _2750)));  // [sem: expr_sat]
    _2759 = saturate(dot(float3(_2737, _2738, _2739), float3(_2748, _2749, _2750)));  // [sem: expr_sat]
    _2761 = float(max(0.010002136h, _2297));
    _2762 = saturate(_2751);  // [sem: _2751_sat]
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
    float _rndx_spec_rough = _2761;
    if (SPECULAR_AA > 0.0f) {
      _rndx_spec_rough = NDFFilterRoughnessCS(float3(_2723, _2724, _2725), _2761, SPECULAR_AA);
    }
    _2763 = _rndx_spec_rough * _rndx_spec_rough;
    // RenoDX: <<< [Patch: MaterialSpecularAA]
    _2764 = _2763 * _2763;
    _2765 = 1.0f - _2764;
    _2766 = 1.0f - _2759;
    _2767 = _2766 * _2766;
    _2770 = ((_2767 * _2767) * _2766) + _2759;
    _2771 = 1.0f - _2762;
    _2772 = _2771 * _2771;
    _2777 = 1.0f - _2754;
    _2778 = _2777 * _2777;
    // RenoDX: >>> [Patch: MaterialDiffuseBRDF] [Version: 1.16.00]
    // Description: Replaces the vanilla direct-light diffuse scalar with the RenoDX diffuse BRDF
    //              when a non-default diffuse model is selected. The vanilla expression is a
    //              Lambert term with a fitted multi-scatter/retro-reflection correction; the
    //              replacement is an energy-conserving rough-diffuse model that additionally
    //              depends on the light-view angle, which keeps rough dielectrics from losing
    //              energy at grazing angles. With DIFFUSE_BRDF_MODE below 1 the else branch runs
    //              the vanilla expression unchanged.
    if (DIFFUSE_BRDF_MODE >= 1.0f) {
      float _eon_LdotV = dot(float3(_2737, _2738, _2739), float3(_468, _470, _472));
      _2806 = _2762 * EON_DiffuseScalar(_2762, _2754, _eon_LdotV, _2761);
    } else {
      _2806 = saturate((_2762 * 0.31830987f) * ((((((1.0f - ((_2772 * _2772) * (_2771 * 0.75f))) * (1.0f - ((_2778 * _2778) * (_2777 * 0.75f)))) - _2770) * saturate((_2765 * 2.2f) + -0.5f)) + _2770) + ((exp2(-0.0f - (max(((_2765 * 73.2f) + -21.2f), 8.9f) * sqrt(_2756))) * _2759) * ((((_2765 * 34.5f) + -59.0f) * _2765) + 24.5f))));
    }
    // RenoDX: <<< [Patch: MaterialDiffuseBRDF]
    _2807 = (_2692 == 108);
    _2808 = _2692 & 126;
    bool __branch_chain_2736;
    if (or((_2692 == 98), or(_2807, (_2808 == 96)))) {
      _2820 = true;
      __branch_chain_2736 = true;
    } else {
      if ((uint)((int)(_2692) + (int)(-105)) < (uint)2) {
        _2820 = _181;
        __branch_chain_2736 = true;
      } else {
        if (!((uint)((int)(_2692) + (int)(-11)) < (uint)9)) {
          _2820 = false;
          __branch_chain_2736 = true;
        } else {
          __branch_chain_2736 = false;
        }
      }
    }
    if (__branch_chain_2736) {
      if (or((_2692 == 65), or((_2692 == 107), _2820))) {
        _2828 = 0.0f;
      } else {
        _2828 = float(_2296);
      }
    } else {
      _2828 = 0.0f;
    }
    _2830 = ((_2692 & 123) == 51);
    _2831 = float(_2298);
    _2832 = float(_2299);
    _2833 = float(_2300);
    if (_2830) {
      _2840 = saturate(((_2832 + _2831) + _2833) * 1.2f);  // [sem: expr_sat]
    } else {
      _2840 = 1.0f;  // [sem: expr_sat]
    }
    _2846 = (0.7f / min(max(max(max(_2831, _2832), _2833), 0.01f), 0.7f)) * _2840;
    _2856 = (((_2846 * _2831) + -0.04f) * _2828) + 0.04f;
    _2857 = (((_2846 * _2832) + -0.04f) * _2828) + 0.04f;
    _2858 = (((_2846 * _2833) + -0.04f) * _2828) + 0.04f;
    _2859 = float(_2297);
    _2860 = (_2808 == 64);
    _2863 = ((((int)(uint)(_2860)) & _1984) == 0);
    if (_2863) {
      _2875 = saturate(exp2((_2859 * _2859) * (_117 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _2865 = _cavityParams.z;
      _2875 = select((_2865 > 0.0f), 0.0f, 1.0f);  // [sem: expr_sat]
    }
    _2876 = select(_2003, 1.0f, _2875);
    if (_2860) {
      _2882 = (_2876 * _2856);
      _2883 = (_2876 * _2857);
      _2884 = (_2876 * _2858);
    } else {
      _2882 = _2856;
      _2883 = _2857;
      _2884 = _2858;
    }
    _2887 = saturate(1.0f - saturate(dot(float3(_468, _470, _472), float3(_2748, _2749, _2750))));  // [sem: expr_sat]
    _2888 = _2887 * _2887;
    _2890 = (_2888 * _2888) * _2887;
    _2893 = _2890 * saturate(_2883 * 50.0f);
    _2894 = 1.0f - _2890;
    if (!_307) {
      _2902 = saturate(_2752);  // [sem: _2752_sat]
      _2903 = 1.0f - _2763;
      _2915 = (((_2764 * _2756) - _2756) * _2756) + 1.0f;
      _2919 = (_2764 / ((_2915 * _2915) * 3.1415927f)) * (0.5f / ((((_2903 * _2754) + _2763) * _2752) + (((_2903 * _2752) + _2763) * _2754)));
      _2933 = ((_2902 * _2655) * max((_2919 * ((_2894 * _2882) + _2893)), 0.0f));
      _2934 = ((_2902 * _2656) * max((_2919 * ((_2894 * _2883) + _2893)), 0.0f));
      _2935 = ((_2902 * _2657) * max((_2919 * ((_2894 * _2884) + _2893)), 0.0f));
    } else {
      _2933 = 0.0f;
      _2934 = 0.0f;
      _2935 = 0.0f;
    }
    // RenoDX: >>> [Patch: MaterialDiffraction] [Version: 1.16.00]
    // Description: Adds a wavelength-dependent tint and speckle to specular highlights on
    //              materials with a metal/specular weight, approximating the iridescence of
    //              finely structured surfaces that a single-lobe GGX cannot produce; the effect
    //              is blended by the material weight so dielectrics are unaffected. Gated by
    //              DIFFRACTION; at 0 the branch does not execute and the specular RGB is
    //              untouched.
    if (DIFFRACTION > 0.0f && _2828 > 0.0f) {
      float3 _rndx_dShift = DiffractionShiftAndSpeckleCS(
          _2756, _2754, _rndx_spec_rough,
          float2(_105, _106), _117,
          float3(_2748, _2749, _2750),
          float3(_2723, _2724, _2725),
          float3(_2831, _2832, _2833));
      float3 _rndx_dMod = lerp(1.0f, _rndx_dShift, DIFFRACTION * _2828);
      _2933 *= _rndx_dMod.x;
      _2934 *= _rndx_dMod.y;
      _2935 *= _rndx_dMod.z;
    }
    // RenoDX: <<< [Patch: MaterialDiffraction]
    // RenoDX: >>> [Patch: MaterialSmoothTerminator] [Version: 1.16.00]
    // Description: Softens the geometric shadow terminator after this branch has resolved its diffuse
    //              scalar and specular RGB. The factor is derived from the matched N.L, V.H, and N.H
    //              roles and multiplies all four resolved outputs at their shared post-branch boundary.
    //              The entire mutation is inside the SMOOTH_TERMINATOR gate; at 0 no output is written.
    if (SMOOTH_TERMINATOR > 0.0f) {
      float _rndx_c2 = CallistoSmoothTerminator(_2762, _2759, _2756, SMOOTH_TERMINATOR, 0.5f);
      _2806 *= _rndx_c2;
      _2933 *= _rndx_c2;
      _2934 *= _rndx_c2;
      _2935 *= _rndx_c2;
    }
    // RenoDX: <<< [Patch: MaterialSmoothTerminator]
    if (or(_2665, (_2808 == 6))) {
      _2944 = ((max(0.0f, (0.3f - _2751)) * 0.23190688f) + _2806);
    } else {
      _2944 = _2806;
    }
    if (_2695) {
      _2951 = max(0.0f, (0.3f - _2751)) * 0.23190688f;
      _2959 = ((_2951 + _2944) * _2655);
      _2960 = ((_2951 + _2944) * _2656);
      _2961 = ((_2951 + _2944) * _2657);
    } else {
      _2959 = (_2655 * _2944);
      _2960 = (_2656 * _2944);
      _2961 = (_2657 * _2944);
    }
    _2965 = (_2959 * _2740) + (_1264 * _1206);
    _2966 = (_2960 * _2741) + (_1265 * _1206);
    _2967 = (_2961 * _2742) + (_1266 * _1206);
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
    if (FOLIAGE_TRANSMISSION > 0.0f && ((uint)(_113 - 12) < 7u)) {
      float3 _rndx_ft = FoliageTransmission(
          float3(_468, _470, _472),
          float3(_2737, _2738, _2739),
          float3(_2679, _2680, _2681),
          _2751,
          float3(_2655, _2656, _2657),
          float3(_2740, _2741, _2742));
      _2965 += _rndx_ft.x;
      _2966 += _rndx_ft.y;
      _2967 += _rndx_ft.z;
    }
    // RenoDX: <<< [Patch: FoliageTransmission]
    _2969 = _frameNumber.x;
    _2970 = (uint)((uint)(_2969)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_2970)) + (uint)((uint)(_95)))) | (int)((int)((uint)((uint)(_2970)) + (uint)((uint)(_97))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_95) >> 5), ((int)(_97) >> 5))] = float4((half)(half(_2965)), (half)(half(_2966)), (half)(half(_2967)), 1.0f);
    }
    _2985 = ((uint)(_2692 & 24) > (uint)23);
    if (_2863) {
      _3002 = saturate(exp2((_2859 * _2859) * (_117 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _2992 = _cavityParams.z;
      _3002 = select((_2992 > 0.0f), select(_182, 0.0f, _457), 1.0f);  // [sem: expr_sat]
    }
    _3004 = _cavityParams.x;
    _3009 = _underwaterLightExtinction;
    if (!(_3009 == 0.0f)) {
      _3013 = _atmosphereSeaBaseline;
      _3015 = _viewPos.y;
      _3016 = _underwaterExtinctionStartDepth;
      _3019 = _underwaterExtinctionEndDepth;
      _3025 = (-0.0f - saturate(((_3013 - _3016) - _3015) / (_3019 - _3016)));
    } else {
      _3025 = -0.0f;
    }
    _3027 = _underwatertExtinctionScale.x;
    _3031 = _exposure0.x;
    _3033 = _inverseExposureBoostMax;
    _3037 = exp2((((_3025 * _3009) * _3027) / min(_3033, max(1.0f, _3031))) * 1.442695f);
    _3053 = select(_2860, 1.0f, (select((_3004 == 0.0f), 1.0f, _3002) * select(and(_181, _2985), (1.0f - _457), 1.0f)));
    _3057 = min(60000.0f, ((((((_2017.x * _2010) + _2017.y) * _1962) * _2028) - min(0.0f, (-0.0f - ((_2740 * _2933) * _3037)))) * _3053));
    _3058 = min(60000.0f, ((((((_2017.x * _2011) + _2017.y) * _1963) * _2028) - min(0.0f, (-0.0f - ((_2741 * _2934) * _3037)))) * _3053));
    _3059 = min(60000.0f, ((((((_2017.x * _2012) + _2017.y) * _1964) * _2028) - min(0.0f, (-0.0f - ((_2742 * _2935) * _3037)))) * _3053));
    _3061 = _renderParams.x;
    _3062 = 1.0f - _3061;
    _3072 = float(half((_3061 * _2831) + _3062));
    _3073 = float(half((_3061 * _2832) + _3062));
    _3074 = float(half((_3061 * _2833) + _3062));
    if (_2830) {
      _3081 = saturate(((_3072 + _3073) + _3074) * 1.2f);  // [sem: expr_sat]
    } else {
      _3081 = 1.0f;  // [sem: expr_sat]
    }
    _3082 = float(_2296);
    _3088 = (0.7f / min(max(max(max(_3072, _3073), _3074), 0.01f), 0.7f)) * _3081;
    _3095 = ((_3088 * _3072) + -0.04f) * _3082;
    _3096 = ((_3088 * _3073) + -0.04f) * _3082;
    _3097 = ((_3088 * _3074) + -0.04f) * _3082;
    _3098 = _3095 + 0.04f;
    _3099 = _3096 + 0.04f;
    _3100 = _3097 + 0.04f;
    _3104 = (_3098 * _2017.x) + _2017.y;
    _3105 = (_3099 * _2017.x) + _2017.y;
    _3106 = (_3100 * _2017.x) + _2017.y;
    _3108 = (1.0f - _2017.y) - _2017.x;
    _3115 = ((0.96f - _3095) * 0.04761905f) + _3098;
    _3116 = ((0.96f - _3096) * 0.04761905f) + _3099;
    _3117 = ((0.96f - _3097) * 0.04761905f) + _3100;
    _3134 = saturate(1.0f - _2301);  // [sem: expr_sat]
    _3135 = (((_3104 * _3115) / (1.0f - (_3115 * _3108))) * _3108) * _3134;
    _3136 = (((_3105 * _3116) / (1.0f - (_3116 * _3108))) * _3108) * _3134;
    _3137 = (((_3106 * _3117) / (1.0f - (_3117 * _3108))) * _3108) * _3134;
    _3148 = float(1.0h - _2296);
    _3158 = half(((_3072 * _3148) * saturate((1.0f - _3135) - _3104)) + _3135);
    _3159 = half(((_3073 * _3148) * saturate((1.0f - _3136) - _3105)) + _3136);
    _3160 = half(((_3074 * _3148) * saturate((1.0f - _3137) - _3106)) + _3137);
    _3165 = ((__3__36__0__0__g_caustic.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_105, _106), 0.0f)).x) * 0.31830987f;
    _3173 = _renderParams2.x;
    if (and(_2860, (_3173 == 0.0f))) {
      _3187 = true;
      _3188 = (half)(exp2((half)((half)(log2(_3158)) * 0.5h)));
      _3189 = (half)(exp2((half)((half)(log2(_3159)) * 0.5h)));
      _3190 = (half)(exp2((half)((half)(log2(_3160)) * 0.5h)));
    } else {
      _3187 = false;
      _3188 = _3158;
      _3189 = _3159;
      _3190 = _3160;
    }
    _3191 = float(_3188);
    _3192 = float(_3189);
    _3193 = float(_3190);
    _3194 = _3191 * ((_3165 * _2650) + _2965);
    _3195 = _3192 * ((_3165 * _2651) + _2966);
    _3196 = _3193 * ((_3165 * _2652) + _2967);
    _3206 = (_3194 * select(_3187, _3191, 1.0f)) + (_3057 * _3082);
    _3207 = (_3195 * select(_3187, _3192, 1.0f)) + (_3058 * _3082);
    _3208 = (_3196 * select(_3187, _3193, 1.0f)) + (_3059 * _3082);
    if (!_138) {
      _3210 = QuadReadLaneAt(_3206, 0);
      _3211 = QuadReadLaneAt(_3207, 0);
      _3212 = QuadReadLaneAt(_3208, 0);
      _3213 = QuadReadLaneAt(_3206, 1);
      _3214 = QuadReadLaneAt(_3207, 1);
      _3215 = QuadReadLaneAt(_3208, 1);
      _3219 = QuadReadLaneAt(_3206, 2);
      _3220 = QuadReadLaneAt(_3207, 2);
      _3221 = QuadReadLaneAt(_3208, 2);
      _3225 = QuadReadLaneAt(_3206, 3);
      _3226 = QuadReadLaneAt(_3207, 3);
      _3227 = QuadReadLaneAt(_3208, 3);
      _3235 = ((((_3213 + _3210) + _3219) + _3225) * 0.25f);
      _3236 = ((((_3214 + _3211) + _3220) + _3226) * 0.25f);
      _3237 = ((((_3215 + _3212) + _3221) + _3227) * 0.25f);
    } else {
      _3235 = _3206;
      _3236 = _3207;
      _3237 = _3208;
    }
    _3240 = ((((int)(_95) | (int)(_97)) & 1) == 0);
    [branch]
    if (_3240) {
      _3242 = dot(float3(_3235, _3236, _3237), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_95) >> 1), ((int)(_97) >> 1))] = float4(min(60000.0f, _3235), min(60000.0f, _3236), min(60000.0f, _3237), min(60000.0f, select((_1068 != 0), (-0.0f - _3242), _3242)));
    }
    if (!_138) {
      _3255 = QuadReadLaneAt(_3057, 0);
      _3256 = QuadReadLaneAt(_3058, 0);
      _3257 = QuadReadLaneAt(_3059, 0);
      _3258 = QuadReadLaneAt(_3057, 1);
      _3259 = QuadReadLaneAt(_3058, 1);
      _3260 = QuadReadLaneAt(_3059, 1);
      _3264 = QuadReadLaneAt(_3057, 2);
      _3265 = QuadReadLaneAt(_3058, 2);
      _3266 = QuadReadLaneAt(_3059, 2);
      _3270 = QuadReadLaneAt(_3057, 3);
      _3271 = QuadReadLaneAt(_3058, 3);
      _3272 = QuadReadLaneAt(_3059, 3);
      _3280 = ((((_3258 + _3255) + _3264) + _3270) * 0.25f);
      _3281 = ((((_3259 + _3256) + _3265) + _3271) * 0.25f);
      _3282 = ((((_3260 + _3257) + _3266) + _3272) * 0.25f);
    } else {
      _3280 = _3057;
      _3281 = _3058;
      _3282 = _3059;
    }
    _3297 = _isPhotosensitiveMode_isAllolwBlood;
    _3302 = _exposure0.y;
    _3305 = (min(_3302, 20.0f) * 0.04f) * select(((_3297 & 2) != 0), 0.02f, 1.0f);
    _3306 = _3305 * 0.25f;
    _3313 = max(min(60000.0f, (_3306 * (pow(_3280, 1.25f)))), 1e-05f);
    _3314 = max(min(60000.0f, (_3306 * (pow(_3281, 1.25f)))), 1e-05f);
    _3315 = max(min(60000.0f, (_3306 * (pow(_3282, 1.25f)))), 1e-05f);
    _3321 = (max(max(_3313, _3314), _3315) + min(min(_3313, _3314), _3315)) * 0.5f;
    _3325 = min(_3321, 100.0f);
    _3329 = (float)((int)(_95));
    _3330 = (float)((int)(_97));
    _3334 = _bufferSizeAndInvSize.z;
    _3335 = _bufferSizeAndInvSize.w;
    _3337 = _glareSourceSpecularSize.x;
    _3338 = _glareSourceSpecularSize.y;
    _3339 = (float)((uint)((uint)(_3337)));
    _3340 = (float)((uint)((uint)(_3338)));
    _3341 = _3339 * _3334;
    _3343 = _3340 * _3335;
    _3347 = (int)(floor(_3341 * (_3329 + 1.0f)));
    _3348 = (int)(floor(_3343 * (_3330 + 1.0f)));
    if (_3240) {
      [branch]
      if (and((_3348 != ((int)(floor(_3343 * (_3330 + -1.0f))))), (_3347 != ((int)(floor(_3341 * (_3329 + -1.0f))))))) {
        _3368 = ((((float)((int)(_3347))) + 0.5f) / _3339) + _552;
        _3369 = ((((float)((int)(_3348))) + 0.5f) / _3340) - _553;
        _3371 = _glareSourceSpecularHistoryWeight;
        _3381 = select(or(or((_3368 < 0.0f), (_3368 > 1.0f)), or((_3369 < 0.0f), (_3369 > 1.0f))), 1.0f, saturate(max(_3371, max(_1249, saturate(1.0f - (saturate(_1102) * 2.0f))))));
        _3383 = __3__36__0__0__g_glareManyLightsSpecular.Load(int3(_3347, _3348, 0));  // [sem: _3__36__0__0__g_glareManyLightsSpecular_load]
        _3393 = max(min(60000.0f, (_3383.x * _3305)), 1e-05f);
        _3394 = max(min(60000.0f, (_3383.y * _3305)), 1e-05f);
        _3395 = max(min(60000.0f, (_3383.z * _3305)), 1e-05f);
        _3401 = (max(max(_3393, _3394), _3395) + min(min(_3393, _3394), _3395)) * 0.5f;
        _3405 = min(_3401, 100.0f);
        _3412 = min(60000.0f, ((_3405 * (_3393 / _3401)) + (_3325 * (_3313 / _3321))));
        _3413 = min(60000.0f, ((_3405 * (_3394 / _3401)) + (_3325 * (_3314 / _3321))));
        _3414 = min(60000.0f, ((_3405 * (_3395 / _3401)) + (_3325 * (_3315 / _3321))));
        [branch]
        if (_3381 < 1.0f) {
          _3419 = __3__36__0__0__g_glareSourceSpecularPrev.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3368, _3369), 0.0f);
          _3426 = min(0.0f, (-0.0f - _3419.x));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _3427 = min(0.0f, (-0.0f - _3419.y));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _3428 = min(0.0f, (-0.0f - _3419.z));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _3439 = (((_3426 + _3412) * _3381) - _3426);
          _3440 = (((_3427 + _3413) * _3381) - _3427);
          _3441 = (((_3428 + _3414) * _3381) - _3428);
        } else {
          _3439 = _3412;
          _3440 = _3413;
          _3441 = _3414;
        }
        __3__38__0__1__g_glareSourceSpecularUAV[int2(_3347, _3348)] = float3(_3439, _3440, _3441);
      }
    }
    if (_2985) {
      _3453 = and((_2296 == 0.0h), and(and((_3188 < 0.010002136h), (_3189 < 0.010002136h)), (_3190 < 0.010002136h)));
    } else {
      _3453 = false;
    }
    _3454 = (_2692 == 96);
    bool __defer_3452_3463 = false;
    if ((or(_2985, or(_2807, or(_3454, _2860)))) || ((!(or(_2985, or(_2807, or(_3454, _2860))))) && (and((_117 <= 10.0f), ((uint)((int)(_2692) + (int)(-97)) < (uint)2))))) {
      __defer_3452_3463 = true;
    } else {
      _3498 = (_3194 + _3057);
      _3499 = (_3195 + _3058);
      _3500 = (_3196 + _3059);
    }
    if (__defer_3452_3463) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_95, _97)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3057)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3058)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3059)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _1976)))))));
      _3482 = _enableSpecularBlur;
      bool __defer_3463_3489 = false;
      if (or(_2860, (_3482 != 0))) {
        if (!(_2692 == 65)) {
          __defer_3463_3489 = true;
        } else {
          _3498 = _3194;
          _3499 = _3195;
          _3500 = _3196;
        }
      } else {
        if (or(_3454, _2807)) {
          __defer_3463_3489 = true;
        } else {
          _3498 = _3194;
          _3499 = _3195;
          _3500 = _3196;
        }
      }
      if (__defer_3463_3489) {
        _3498 = (_3194 + _3057);
        _3499 = (_3195 + _3058);
        _3500 = (_3196 + _3059);
      }
    }
    _3501 = min(60000.0f, _3498);
    _3502 = min(60000.0f, _3499);
    _3503 = min(60000.0f, _3500);
    if (!_122) {
      [branch]
      if (_3453) {
        _3508 = __3__38__0__1__g_sceneColorUAV[int2(_95, _97)].x;
        _3509 = __3__38__0__1__g_sceneColorUAV[int2(_95, _97)].y;
        _3510 = __3__38__0__1__g_sceneColorUAV[int2(_95, _97)].z;
        _3515 = (_3508 + _3501);
        _3516 = (_3509 + _3502);
        _3517 = (_3510 + _3503);
      } else {
        _3515 = _3501;
        _3516 = _3502;
        _3517 = _3503;
      }
      _3519 = _renderParams.y;
      if (!(_3519 == 0.0f)) {
        _3523 = _exposure3.w;
        _3526 = dot(float3(_3515, _3516, _3517), float3(0.212671f, 0.71516f, 0.072169f));
        _3527 = min((max(0.01f, _3523) * 4096.0f), _3526);
        _3531 = max(1e-09f, _3526);
        _3536 = ((_3527 * _3515) / _3531);
        _3537 = ((_3527 * _3516) / _3531);
        _3538 = ((_3527 * _3517) / _3531);
      } else {
        _3536 = _3515;
        _3537 = _3516;
        _3538 = _3517;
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
      if (FOLIAGE_AO_STRENGTH > 0.0f && ((uint)(_113 - 12) < 7u)) {
        half4 _rndx_shadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_95, _97, 0));
        float _rndx_directRatio = saturate(dot(float3(_rndx_shadow.xyz), float3(0.333f, 0.333f, 0.333f)));
        float _rndx_ao = lerp(1.0f, float(_363.x), _rndx_directRatio * FOLIAGE_AO_STRENGTH);
        _3536 *= _rndx_ao;
        _3537 *= _rndx_ao;
        _3538 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_95, _97)] = float4(_3536, _3537, _3538, 1.0f);
    }
  }
}
