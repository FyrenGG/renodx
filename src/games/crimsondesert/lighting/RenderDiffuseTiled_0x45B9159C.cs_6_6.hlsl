// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Imports the shared options and helpers used by this shader's RenoDX patches. This dependency-only prefix adds no native executable statement; removing it restores the native shader body byte-for-byte.
#include "../shared.h"
#include "diffuse_brdf.hlsli"
#include "foliage_common.hlsli"
#include "purkinje_common.hlsli"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

Texture2D<float4> __3__36__0__0__g_puddleMask : register(t136, space36);

Texture2D<float4> __3__36__0__0__g_climateSandTex : register(t137, space36);

Texture2D<uint16_t> __3__36__0__0__g_sceneDecalMask : register(t138, space36);

Texture2D<float2> __3__36__0__0__g_texNetDensity : register(t37, space36);

Texture3D<float> __3__36__0__0__g_texCloudVolumeShadow : register(t209, space36);

Texture2D<float4> __3__36__0__0__g_specularResult : register(t107, space36);

Texture2D<float2> __3__36__0__0__g_iblBrdfLookup : register(t151, space36);

Texture2D<uint2> __3__36__0__0__g_stencilPrev : register(t65, space36);

Texture2D<half4> __3__36__0__0__g_sceneDiffuse : register(t188, space36);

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

Texture2D<float> __3__36__0__0__g_depth : register(t57, space36);

Texture2D<uint> __3__36__0__0__g_depthOpaque : register(t74, space36);

Texture2D<uint> __3__36__0__0__g_depthOpaquePrev : register(t75, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t59, space36);

Texture2D<float4> __3__36__0__0__g_manyLightsMoments : register(t76, space36);

Texture2D<float> __3__36__0__0__g_specularRayHitDistance : register(t77, space36);

Texture2D<float> __3__36__0__0__g_caustic : register(t78, space36);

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
  bool _373;
  half _381;
  float _434;
  float _445;
  float _446;
  float _454;
  float _455;
  half _456;
  half _457;
  half _458;
  half _459;
  half _460;
  bool _493;
  float _502;
  float _543;
  float _544;
  float _635;
  float _713;
  float _895;
  float _896;
  float _897;
  float _898;
  int _899;
  float _1064;
  int _1065;
  float _1122;
  float _1161;
  float _1246;
  float _1247;
  float _1248;
  float _1249;
  float _1254;
  float _1280;
  half _1306;
  bool _1319;
  half _1326;
  float _1344;
  float _1445;
  float _1462;
  float _1466;
  float _1487;
  float _1593;
  bool _1594;
  float _1595;
  float _1610;
  float _1619;
  float _1636;
  float _1749;
  int _1750;
  int _1751;
  float _1752;
  float _1753;
  float _1754;
  float _1755;
  float _1916;
  float _1917;
  float _1918;
  float _1919;
  float _1991;
  float _2001;
  float _2002;
  float _2003;
  bool _2078;
  bool _2079;
  float _2117;
  float _2118;
  float _2119;
  float _2120;
  float _2186;
  float _2189;
  float _2190;
  float _2191;
  float _2192;
  float _2227;
  float _2228;
  float _2229;
  float _2244;
  float _2245;
  float _2246;
  float _2247;
  float _2276;
  float _2277;
  float _2278;
  float _2279;
  float _2280;
  half _2287;
  half _2288;
  half _2289;
  half _2290;
  half _2291;
  float _2292;
  half _2328;
  half _2329;
  half _2330;
  float _2345;
  float _2346;
  float _2347;
  float _2371;
  float _2405;
  float _2429;
  float _2494;
  float _2591;
  float _2592;
  float _2593;
  bool _2656;
  bool _2665;
  bool _2668;
  bool _2669;
  int _2683;
  float _2728;
  float _2729;
  float _2730;
  bool _2809;
  float _2817;
  float _2829;
  float _2864;
  float _2871;
  float _2872;
  float _2873;
  float _2922;
  float _2923;
  float _2924;
  float _2933;
  float _2948;
  float _2949;
  float _2950;
  float _2991;
  float _3014;
  float _3070;
  bool _3176;
  half _3177;
  half _3178;
  half _3179;
  float _3224;
  float _3225;
  float _3226;
  float _3269;
  float _3270;
  float _3271;
  float _3428;
  float _3429;
  float _3430;
  bool _3442;
  float _3483;
  float _3484;
  float _3485;
  float _3500;
  float _3501;
  float _3502;
  float _3521;
  float _3522;
  float _3523;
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
  float _383;
  float _385;
  float _387;
  float _388;
  float _389;
  float _390;
  float _392;
  float _393;
  float _394;
  float _395;
  float _397;
  float _398;
  float _399;
  float _400;
  float _402;
  float _403;
  float _404;
  float _405;
  float _421;
  float _422;
  float _423;
  float _424;
  float _426;
  bool _428;
  uint _436;
  half _447;
  bool _449;
  float _461;
  float _462;
  float _463;
  float _464;
  float _465;
  float _466;
  float _467;
  float _468;
  float _469;
  float _471;
  int _472;
  bool _473;
  float _504;
  float _505;
  float _506;
  float _508;
  float _509;
  float _510;
  float _512;
  float _513;
  float _514;
  float _516;
  float _517;
  float _518;
  float _530;
  float2 _537;
  float _546;
  float _548;
  float _549;
  float _550;
  float _551;
  float _552;
  float _560;
  float _562;
  float _563;
  float _566;
  float _567;
  int _570;
  int _571;
  float _572;
  float _573;
  float _576;
  float _577;
  float _578;
  float _579;
  int4 _582;
  int _605;
  float _626;
  float _627;
  float _628;
  float _630;
  float _631;
  float _632;
  float _641;
  float _642;
  float _643;
  float _644;
  float _645;
  float _646;
  float _650;
  float _667;
  float _668;
  float _671;
  bool _686;
  float _688;
  float _690;
  int _693;
  bool _694;
  float _697;
  float _698;
  float _699;
  float _719;
  float _721;
  float _726;
  float _727;
  float _728;
  float _729;
  float _730;
  float _731;
  float _732;
  float _733;
  float _735;
  float _748;
  float _749;
  float _750;
  float _751;
  bool _755;
  int _756;
  int _757;
  int _758;
  int _759;
  bool _781;
  int _783;
  bool _785;
  int _787;
  bool _789;
  int _791;
  bool _793;
  bool _806;
  bool _815;
  bool _837;
  int4 _901;
  float _920;
  float _921;
  float _922;
  float _924;
  float _929;
  float _944;
  float _945;
  float _946;
  float _948;
  float _953;
  float _968;
  float _969;
  float _970;
  float _972;
  float _977;
  float _992;
  float _993;
  float _994;
  float _996;
  float _1001;
  bool _1002;
  bool _1004;
  float _1006;
  float _1023;
  float _1024;
  float _1025;
  float _1026;
  float _1031;
  float _1033;
  float _1035;
  float _1037;
  float _1039;
  float _1040;
  float _1041;
  float _1042;
  int _1045;
  int _1046;
  int _1054;
  int _1056;
  float _1067;
  float _1069;
  float _1072;
  float _1075;
  uint _1076;
  half4 _1078;
  uint _1083;
  half4 _1084;
  half4 _1089;
  half4 _1094;
  float _1099;
  float _1108;
  float _1113;
  float _1124;
  float _1126;
  float _1127;
  float4 _1130;
  float _1135;
  float _1138;
  float _1140;
  float _1141;
  float _1142;
  float _1143;
  float _1156;
  float _1202;
  float _1203;
  float _1204;
  float _1220;
  float _1221;
  float _1222;
  float _1225;
  float _1241;
  float _1261;
  float _1262;
  float _1263;
  float _1271;
  float _1272;
  float _1273;
  float _1281;
  float _1287;
  float _1297;
  float _1298;
  float _1299;
  float _1301;
  float _1307;
  float _1327;
  float _1328;
  float _1332;
  float _1347;
  float _1348;
  float _1350;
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
  float _1370;
  float _1374;
  float _1376;
  float _1384;
  float _1385;
  float _1386;
  float _1387;
  float _1388;
  float _1389;
  float _1390;
  float _1397;
  float _1401;
  float _1402;
  float _1403;
  float _1404;
  float _1405;
  float _1407;
  float _1410;
  float _1436;
  float _1447;
  float _1453;
  bool _1454;
  float _1468;
  float _1472;
  float _1476;
  float _1488;
  float _1489;
  float _1502;
  float _1503;
  float _1504;
  float _1505;
  float _1522;
  float _1523;
  float _1524;
  float _1525;
  float _1545;
  float _1561;
  float _1563;
  float _1579;
  float _1596;
  float _1597;
  float _1615;
  float _1629;
  float _1637;
  float _1644;
  float _1645;
  float _1648;
  float _1649;
  int _1652;
  int _1653;
  float _1654;
  float _1655;
  float _1656;
  float _1657;
  float _1658;
  float _1659;
  float _1660;
  float _1661;
  float _1662;
  float _1663;
  float _1666;
  float _1669;
  int4 _1685;
  int _1692;
  float _1721;
  float _1722;
  float _1723;
  float _1724;
  uint _1756;
  half4 _1758;
  float _1764;
  uint _1765;
  half4 _1766;
  float _1772;
  half4 _1773;
  float _1779;
  half4 _1780;
  float _1786;
  float _1855;
  float _1857;
  float _1859;
  float _1861;
  float _1862;
  float _1871;
  float _1874;
  float _1875;
  float _1877;
  float _1884;
  float _1922;
  float _1924;
  float _1927;
  float _1928;
  float _1929;
  float _1930;
  float _1943;
  float _1953;
  float _1954;
  float _1955;
  float _1967;
  float _1972;
  bool _1973;
  int _1975;
  float _1981;
  float _1993;
  bool _1994;
  float _1995;
  float2 _2008;
  float _2019;
  float _2050;
  float _2052;
  float _2053;
  float _2054;
  float4 _2059;
  int _2083;
  bool _2089;
  int _2092;
  int _2093;
  float _2099;
  float _2100;
  float4 _2111;
  float _2122;
  float _2124;
  float _2127;
  float _2130;
  float _2143;
  float _2144;
  float _2145;
  float _2150;
  int _2152;
  float _2155;
  float _2166;
  float _2184;
  float _2196;
  bool _2197;
  float _2200;
  float _2248;
  float _2249;
  float _2250;
  float _2255;
  float _2258;
  float _2265;
  float _2266;
  half4 _2294;
  uint _2300;
  float _2316;
  float _2317;
  float _2318;
  float _2320;
  float _2332;
  bool _2333;
  float _2336;
  float _2339;
  float _2340;
  float _2342;
  float _2343;
  float _2350;
  float _2354;
  float _2356;
  float _2360;
  float _2362;
  float _2363;
  float _2366;
  float _2373;
  float _2378;
  float _2380;
  float _2388;
  float _2390;
  float _2394;
  float _2396;
  float _2397;
  float _2400;
  float _2407;
  float _2412;
  float _2414;
  float _2420;
  float _2421;
  float _2422;
  float _2423;
  float _2431;
  float _2433;
  float _2434;
  float _2435;
  float _2436;
  float _2438;
  float _2439;
  float _2445;
  float _2450;
  float _2452;
  float _2456;
  float _2464;
  float _2471;
  float2 _2498;
  int _2502;
  float _2515;
  float _2516;
  float _2520;
  float _2522;
  float _2538;
  float _2539;
  float _2540;
  float _2556;
  float _2558;
  float _2564;
  float _2572;
  float _2576;
  float _2579;
  float _2585;
  float _2604;
  float _2605;
  float _2613;
  float _2615;
  float _2622;
  float _2623;
  float _2624;
  float _2625;
  float _2641;
  float _2642;
  float _2643;
  float _2645;
  float _2646;
  float _2647;
  float _2648;
  bool _2659;
  float _2670;
  float _2671;
  float _2672;
  bool _2686;
  float _2690;
  float _2691;
  float _2692;
  float _2693;
  float _2695;
  float _2696;
  float _2704;
  float _2709;
  float _2710;
  float _2711;
  float _2713;
  float _2714;
  float _2715;
  float _2716;
  float _2719;
  float _2722;
  float _2723;
  float _2725;
  float _2726;
  float _2731;
  float _2732;
  float _2733;
  float _2734;
  float _2735;
  float _2736;
  float _2738;
  float _2739;
  float _2740;
  float _2741;
  float _2742;
  float _2743;
  float _2745;
  float _2747;
  float _2750;
  float _2752;
  float _2753;
  float _2754;
  float _2755;
  float _2756;
  float _2757;
  float _2758;
  float _2761;
  float _2762;
  float _2763;
  float _2768;
  float _2769;
  float _2797;
  int _2798;
  bool _2819;
  float _2820;
  float _2821;
  float _2822;
  float _2835;
  float _2845;
  float _2846;
  float _2847;
  float _2848;
  bool _2849;
  bool _2852;
  float _2854;
  float _2865;
  float _2876;
  float _2877;
  float _2879;
  float _2882;
  float _2883;
  float _2891;
  float _2892;
  float _2904;
  float _2908;
  float _2940;
  float _2954;
  float _2955;
  float _2956;
  int _2958;
  uint _2959;
  bool _2974;
  float _2981;
  float _2993;
  float _2998;
  float _3002;
  float _3004;
  float _3005;
  float _3008;
  float _3016;
  float _3020;
  float _3022;
  float _3026;
  float _3042;
  float _3046;
  float _3047;
  float _3048;
  float _3050;
  float _3051;
  float _3061;
  float _3062;
  float _3063;
  float _3071;
  float _3077;
  float _3084;
  float _3085;
  float _3086;
  float _3087;
  float _3088;
  float _3089;
  float _3093;
  float _3094;
  float _3095;
  float _3097;
  float _3104;
  float _3105;
  float _3106;
  float _3123;
  float _3124;
  float _3125;
  float _3126;
  float _3137;
  half _3147;
  half _3148;
  half _3149;
  float _3154;
  float _3162;
  float _3180;
  float _3181;
  float _3182;
  float _3183;
  float _3184;
  float _3185;
  float _3195;
  float _3196;
  float _3197;
  float _3199;
  float _3200;
  float _3201;
  float _3202;
  float _3203;
  float _3204;
  float _3208;
  float _3209;
  float _3210;
  float _3214;
  float _3215;
  float _3216;
  bool _3229;
  float _3231;
  float _3244;
  float _3245;
  float _3246;
  float _3247;
  float _3248;
  float _3249;
  float _3253;
  float _3254;
  float _3255;
  float _3259;
  float _3260;
  float _3261;
  int _3286;
  float _3291;
  float _3294;
  float _3295;
  float _3302;
  float _3303;
  float _3304;
  float _3310;
  float _3314;
  float _3318;
  float _3319;
  float _3323;
  float _3324;
  int _3326;
  int _3327;
  float _3328;
  float _3329;
  float _3330;
  float _3332;
  int _3336;
  int _3337;
  float _3357;
  float _3358;
  float _3360;
  float _3370;
  float3 _3372;
  float _3382;
  float _3383;
  float _3384;
  float _3390;
  float _3394;
  float _3401;
  float _3402;
  float _3403;
  float3 _3408;
  float _3415;
  float _3416;
  float _3417;
  bool _3443;
  int _3470;
  float _3486;
  float _3487;
  float _3488;
  float _3493;
  float _3494;
  float _3495;
  float _3504;
  float _3508;
  float _3511;
  float _3512;
  float _3516;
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
    // [sem: expr_sat]
    _303 = saturate((half)(((half)(((half)(_286 * 0.3395996h)) + ((half)(_285 * 0.61328125h)))) + ((half)(_287 * 0.04736328h))));
    // [sem: expr_sat]
    _304 = saturate((half)(((half)(((half)(_286 * 0.9165039h)) + ((half)(_285 * 0.07019043h)))) + ((half)(_287 * 0.013450623h))));
    // [sem: expr_sat]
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
    bool __defer_351_372 = false;
    if (_342) {
      if ((uint)_113 < (uint)20) {
        _381 = 0.0h;
      } else {
        _373 = ((uint)_113 < (uint)19);
        if (or((_113 == 65), or(or((_113 == 107), (_113 == 96)), _373))) {
          _381 = 0.0h;
        } else {
          _381 = (half)(select(_308, 0.0f, (half)(half(((float)((uint)((uint)(_140.y & 255)))) * 0.003921569f))));
        }
      }
    } else {
      if ((uint)_113 > (uint)10) {
        _381 = 0.0h;
      } else {
        _373 = false;
        if (or((_113 == 65), or(or((_113 == 107), (_113 == 96)), _373))) {
          _381 = 0.0h;
        } else {
          _381 = (half)(select(_308, 0.0f, (half)(half(((float)((uint)((uint)(_140.y & 255)))) * 0.003921569f))));
        }
      }
    }
    if (__defer_351_372) {
      if (or((_113 == 65), or(or((_113 == 107), (_113 == 96)), _373))) {
        _381 = 0.0h;
      } else {
        _381 = (half)(select(_308, 0.0f, (half)(half(((float)((uint)((uint)(_140.y & 255)))) * 0.003921569f))));
      }
    }
    _383 = (_105 * 2.0f) + -1.0f;
    _385 = 1.0f - (_106 * 2.0f);
    _387 = _invViewProjRelative[0].x;
    _388 = _invViewProjRelative[1].x;
    _389 = _invViewProjRelative[2].x;
    _390 = _invViewProjRelative[3].x;
    _392 = _invViewProjRelative[0].y;
    _393 = _invViewProjRelative[1].y;
    _394 = _invViewProjRelative[2].y;
    _395 = _invViewProjRelative[3].y;
    _397 = _invViewProjRelative[0].z;
    _398 = _invViewProjRelative[1].z;
    _399 = _invViewProjRelative[2].z;
    _400 = _invViewProjRelative[3].z;
    _402 = _invViewProjRelative[0].w;
    _403 = _invViewProjRelative[1].w;
    _404 = _invViewProjRelative[2].w;
    _405 = _invViewProjRelative[3].w;
    _421 = mad(_400, _116, mad(_395, _385, (_390 * _383))) + _405;
    _422 = (mad(_397, _116, mad(_392, _385, (_387 * _383))) + _402) / _421;
    _423 = (mad(_398, _116, mad(_393, _385, (_388 * _383))) + _403) / _421;
    _424 = (mad(_399, _116, mad(_394, _385, (_389 * _383))) + _404) / _421;
    _426 = rsqrt(dot(float3(_422, _423, _424), float3(_422, _423, _424)));  // [sem: invLength]
    _428 = ((uint)(_111.x & 24) > (uint)23);  // [sem: _3__36__0__0__g_stencil_load_derived]
    if (_428) {
      if (_307) {
        _434 = float(saturate(_273));
      } else {
        _434 = 0.0f;
      }
      _436 = (uint)((half)(_272 * 255.0h));
      if (_181) {
        _445 = select(((_436 & 128) != 0), 1.0f, 0.0f);
        _446 = (((float)((uint)((uint)(_436 & 127)))) * 0.007874016f);
      } else {
        _445 = 0.0f;
        _446 = 0.0f;
      }
      _447 = half(_446);
      _449 = (_447 > 0.99902344h);
      _454 = _445;
      _455 = _434;
      _456 = _447;
      _457 = (half)(select(_308, 0.010002136f, _273));
      _458 = (half)(select(_449, 1.0f, _303));
      _459 = (half)(select(_449, 1.0f, _304));
      _460 = (half)(select(_449, 1.0f, _305));
    } else {
      _454 = 0.0f;
      _455 = 0.0f;
      _456 = _381;
      _457 = _273;
      _458 = _303;
      _459 = _304;
      _460 = _305;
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
      float3 _rndx_fcBaseColor = float3(float(_458), float(_459), float(_460));
      half4 _rndx_fcShadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_95, _97, 0));
      float _rndx_fcShadowVis = saturate(dot(float3(_rndx_fcShadow.xyz), float3(0.2126f, 0.7152f, 0.0722f)));
      float3 _rndx_fcCorrected = FoliageColorCorrect(_rndx_fcBaseColor, _sunDirection.xyz, _rndx_fcShadowVis, float3(1.0f, 1.0f, 1.0f));
      float3 _rndx_fscColor = FoliageSelectiveColor(_rndx_fcCorrected);
      _458 = half(_rndx_fscColor.x);
      _459 = half(_rndx_fscColor.y);
      _460 = half(_rndx_fscColor.z);
    }
    // RenoDX: <<< [Patch: FoliageColorCorrect]
    _461 = float(_279);
    _462 = float(_280);
    _463 = float(_281);
    _464 = _426 * _422;
    _465 = -0.0f - _464;
    _466 = _426 * _423;
    _467 = -0.0f - _466;
    _468 = _426 * _424;
    _469 = -0.0f - _468;
    _471 = saturate(dot(float3(_465, _467, _469), float3(_461, _462, _463)));  // [sem: expr_sat]
    _472 = _111.x & 128;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _473 = (_472 == 0);
    if (_473) {
      bool __defer_474_490 = false;
      if ((uint)_113 > (uint)50) {
        if (!or(((_111.x & 125) == 105), ((uint)_113 < (uint)68))) {
          __defer_474_490 = true;
        } else {
          _493 = true;
        }
      } else {
        if ((uint)_113 > (uint)10) {
          if ((uint)_113 < (uint)20) {
            if (_203 == 14) {
              __defer_474_490 = true;
            } else {
              _493 = true;
            }
          } else {
            if (!((_111.x & 125) == 105)) {
              __defer_474_490 = true;
            } else {
              _493 = true;
            }
          }
        } else {
          __defer_474_490 = true;
        }
      }
      if (__defer_474_490) {
        _493 = (_113 == 98);
      }
    } else {
      _493 = true;
    }
    [branch]
    if (_428) {
      _502 = (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(_95, _97, 0)))).x) & 16777215)))) * 5.960465e-08f);
    } else {
      _502 = _108.x;
    }
    _504 = _projToPrevProj[0].x;
    _505 = _projToPrevProj[1].x;
    _506 = _projToPrevProj[3].x;
    _508 = _projToPrevProj[0].y;
    _509 = _projToPrevProj[1].y;
    _510 = _projToPrevProj[3].y;
    _512 = _projToPrevProj[0].z;
    _513 = _projToPrevProj[1].z;
    _514 = _projToPrevProj[3].z;
    _516 = _projToPrevProj[0].w;
    _517 = _projToPrevProj[1].w;
    _518 = _projToPrevProj[3].w;
    _530 = mad(_514, _502, mad(_510, _385, (_506 * _383))) + _518;
    if (_493) {
      _537 = __3__36__0__0__g_velocity.Load(int3(_95, _97, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _543 = (_537.x * 2.0f);
      _544 = (_537.y * 2.0f);
    } else {
      _543 = (((mad(_512, _502, mad(_508, _385, (_504 * _383))) + _516) / _530) - _383);
      _544 = (((mad(_513, _502, mad(_509, _385, (_505 * _383))) + _517) / _530) - _385);
    }
    _546 = _nearFarProj.x;
    _548 = _546 / max(1e-07f, _502);
    _549 = _543 * 0.5f;
    _550 = _544 * 0.5f;
    _551 = _549 + _105;
    _552 = _106 - _550;
    _560 = select(or(or((_551 < 0.0f), (_551 > 1.0f)), or((_552 < 0.0f), (_552 > 1.0f))), 1.0f, 0.0f);
    _562 = _bufferSizeAndInvSize.x;
    _563 = _bufferSizeAndInvSize.y;
    _566 = (_562 * _551) + -0.5f;
    _567 = (_563 * _552) + -0.5f;
    _570 = (int)(floor(_566));
    _571 = (int)(floor(_567));
    _572 = (float)((int)(_570));
    _573 = (float)((int)(_571));
    _576 = _bufferSizeAndInvSize.z;
    _577 = _bufferSizeAndInvSize.w;
    _578 = (_572 + 0.5f) * _576;
    _579 = (_573 + 0.5f) * _577;
    _582 = __3__36__0__0__g_depthOpaquePrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_578, _579));  // [sem: _3__36__0__0__g_depthOpaquePrev_gather]
    _605 = mad(((uint)((uint)(_582.w)) >> 24), 16777216, mad(((uint)((uint)(_582.z)) >> 24), 65536, mad(((uint)((uint)(_582.y)) >> 24), 256, ((uint)((uint)(_582.x)) >> 24))));
    if (_473) {
      bool __defer_606_624 = false;
      if ((uint)_113 > (uint)50) {
        if (!or((_113 == 98), or(((_111.x & 125) == 105), ((uint)_113 < (uint)68)))) {
          __defer_606_624 = true;
        } else {
          _635 = 0.0f;
        }
      } else {
        if ((uint)_113 > (uint)10) {
          if ((uint)_113 < (uint)20) {
            if (_203 == 14) {
              __defer_606_624 = true;
            } else {
              _635 = 0.0f;
            }
          } else {
            if (!((_111.x & 125) == 105)) {
              __defer_606_624 = true;
            } else {
              _635 = 0.0f;
            }
          }
        } else {
          __defer_606_624 = true;
        }
      }
      if (__defer_606_624) {
        _626 = _diffViewPosAccurate.x;
        _627 = _diffViewPosAccurate.y;
        _628 = _diffViewPosAccurate.z;
        _630 = _viewDir.x;
        _631 = _viewDir.y;
        _632 = _viewDir.z;
        _635 = dot(float3(_630, _631, _632), float3(_626, _627, _628));
      }
    } else {
      _635 = 0.0f;
    }
    _641 = _screenPercentage.x;
    _642 = _screenPercentage.y;
    _643 = _641 * 2.0f;
    _644 = _643 * abs(_105 + -0.5f);
    _645 = _642 * 2.0f;
    _646 = _645 * abs(_106 + -0.5f);
    _650 = sqrt(dot(float2(_644, _646), float2(_644, _646)) + 1.0f) * _548;
    _667 = _643 * abs(_551 + -0.5f);
    _668 = _645 * abs(_552 + -0.5f);
    _671 = sqrt(dot(float2(_667, _668), float2(_667, _668)) + 1.0f);
    _686 = or(((uint)((int)(_113) + (int)(-97)) < (uint)2), _352);
    _688 = _548 * _548;
    _690 = (_688 * select(_686, 0.5f, 0.2f)) + 1.0f;
    _693 = (int)(_113) + (int)(-51);
    _694 = ((uint)_693 < (uint)17);
    if (_694) {
      _697 = _diffViewPosAccurate.x;
      _698 = _diffViewPosAccurate.y;
      _699 = _diffViewPosAccurate.z;
      _713 = (1000.0f - (saturate((float)((bool)((sqrt(((_697 * _697) + (_698 * _698)) + (_699 * _699)) * 50.0f) > 1.0f))) * 875.0f));
    } else {
      _713 = 50.0f;
    }
    _719 = _temporalReprojectionParams.y;
    _721 = select(_694, 0.0f, ((max(0.0f, (_548 + -1.0f)) * 0.1f) * _719));
    _726 = max(0.0f, (abs(_650 - (_671 * ((_546 / max(1e-07f, (((float)((uint)((uint)(_582.x & 16777215)))) * 5.960465e-08f))) - _635))) - _721));
    _727 = max(0.0f, (abs(_650 - (_671 * ((_546 / max(1e-07f, (((float)((uint)((uint)(_582.y & 16777215)))) * 5.960465e-08f))) - _635))) - _721));
    _728 = max(0.0f, (abs(_650 - (_671 * ((_546 / max(1e-07f, (((float)((uint)((uint)(_582.z & 16777215)))) * 5.960465e-08f))) - _635))) - _721));
    _729 = max(0.0f, (abs(_650 - (_671 * ((_546 / max(1e-07f, (((float)((uint)((uint)(_582.w & 16777215)))) * 5.960465e-08f))) - _635))) - _721));
    _730 = _726 * _726;
    _731 = _727 * _727;
    _732 = _728 * _728;
    _733 = _729 * _729;
    _735 = (-1.442695f / ((_688 * 0.1f) + 1.0f)) * select(_686, 0.2f, _713);
    _748 = select((_730 > _690), 0.0f, exp2(_730 * _735));
    _749 = select((_731 > _690), 0.0f, exp2(_731 * _735));
    _750 = select((_732 > _690), 0.0f, exp2(_732 * _735));
    _751 = select((_733 > _690), 0.0f, exp2(_733 * _735));
    if (!_428) {
      _755 = or((_203 == 66), (_113 == 52));
      _756 = _605 & 127;
      _757 = _605 & 32512;
      _758 = _605 & 8323072;
      _759 = _605 & 2130706432;
      _781 = ((uint)((int)(_756) + (int)(-51)) < (uint)17);
      _783 = ((uint)((uint)(_605)) >> 8) & 127;
      _785 = ((uint)((int)(_783) + (int)(-51)) < (uint)17);
      _787 = ((uint)((uint)(_605)) >> 16) & 127;
      _789 = ((uint)((int)(_787) + (int)(-51)) < (uint)17);
      _791 = ((uint)((uint)(_605)) >> 24) & 127;
      _793 = ((uint)((int)(_791) + (int)(-51)) < (uint)17);
      _806 = or((_472 != 0), _694);
      _815 = (_113 == 6);
      _837 = ((uint)((int)(_113) + (int)(-105)) < (uint)3);
      _895 = (_748 * ((float)((bool)(and(or(_755, and((_756 != 52), ((_605 & 126) != 66))), (!or((_806 ^ or(((_605 & 128) != 0), _781)), or((_815 ^ (_756 == 6)), or((_694 ^ _781), (_837 ^ or((_756 == 107), ((uint)((int)(_756) + (int)(-105)) < (uint)2))))))))))));
      _896 = (_749 * ((float)((bool)(and(or(_755, and((_757 != 13312), ((_605 & 32256) != 16896))), (!or((_806 ^ or(((_605 & 32768) != 0), _785)), or((_815 ^ (_757 == 1536)), or((_694 ^ _785), (_837 ^ or(((_605 & 32000) == 26880), (_757 == 27136))))))))))));
      _897 = (_750 * ((float)((bool)(and(or(_755, and((_758 != 3407872), ((_605 & 8257536) != 4325376))), (!or((_806 ^ or(((_605 & 8388608) != 0), _789)), or((_815 ^ (_758 == 393216)), or((_694 ^ _789), (_837 ^ or(((_605 & 8192000) == 6881280), (_758 == 6946816))))))))))));
      _898 = (_751 * ((float)((bool)(and(or(_755, and((_759 != 872415232), ((_605 & 2113929216) != 1107296256))), (!or((_806 ^ or(((int)_605 < (int)0), _793)), or((_815 ^ (_759 == 100663296)), or((_694 ^ _793), (_837 ^ or(((_605 & 2097152000) == 1761607680), (_759 == 1778384896))))))))))));
      _899 = ((int)(uint)((int)(or(or((_759 == 671088640), ((uint)((int)(_791) + (int)(-12)) < (uint)9)), or(or((_758 == 2621440), ((uint)((int)(_787) + (int)(-12)) < (uint)9)), or(or((_756 == 40), ((uint)((int)(_756) + (int)(-12)) < (uint)9)), or((_757 == 10240), ((uint)((int)(_783) + (int)(-12)) < (uint)9))))))));
    } else {
      _895 = _748;
      _896 = _749;
      _897 = _750;
      _898 = _751;
      _899 = 0;
    }
    _901 = __3__36__0__0__g_sceneNormalPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_578, _579));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather]
    _920 = min(1.0f, ((((float)((uint)((uint)(_901.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _921 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_901.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _922 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_901.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _924 = rsqrt(dot(float3(_920, _921, _922), float3(_920, _921, _922)));  // [sem: invLength]
    _929 = saturate(dot(float3(_461, _462, _463), float3((_924 * _920), (_924 * _921), (_924 * _922))));  // [sem: expr_sat]
    _944 = min(1.0f, ((((float)((uint)((uint)(_901.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _945 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_901.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _946 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_901.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _948 = rsqrt(dot(float3(_944, _945, _946), float3(_944, _945, _946)));  // [sem: invLength]
    _953 = saturate(dot(float3(_461, _462, _463), float3((_948 * _944), (_948 * _945), (_948 * _946))));  // [sem: expr_sat]
    _968 = min(1.0f, ((((float)((uint)((uint)(_901.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _969 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_901.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _970 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_901.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _972 = rsqrt(dot(float3(_968, _969, _970), float3(_968, _969, _970)));  // [sem: invLength]
    _977 = saturate(dot(float3(_461, _462, _463), float3((_972 * _968), (_972 * _969), (_972 * _970))));  // [sem: expr_sat]
    _992 = min(1.0f, ((((float)((uint)((uint)(_901.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _993 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_901.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _994 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_901.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _996 = rsqrt(dot(float3(_992, _993, _994), float3(_992, _993, _994)));  // [sem: invLength]
    _1001 = saturate(dot(float3(_461, _462, _463), float3((_996 * _992), (_996 * _993), (_996 * _994))));  // [sem: expr_sat]
    _1002 = (_203 == 66);
    _1004 = (_113 == 52);
    _1006 = select(or(_1004, or(_1002, _686)), 0.01f, 1.0f);
    _1023 = _566 - _572;
    _1024 = _567 - _573;
    _1025 = 1.0f - _1023;
    _1026 = 1.0f - _1024;
    _1031 = (_1025 * _1024) * _895;
    _1033 = (_1024 * _1023) * _896;
    _1035 = (_1026 * _1023) * _897;
    _1037 = (_1026 * _1025) * _898;
    _1039 = saturate(select(_428, 1.0f, (pow(_977, _1006))) * _1031);  // [sem: expr_sat]
    _1040 = saturate(select(_428, 1.0f, (pow(_1001, _1006))) * _1033);  // [sem: expr_sat]
    _1041 = saturate(select(_428, 1.0f, (pow(_953, _1006))) * _1035);  // [sem: expr_sat]
    _1042 = saturate(select(_428, 1.0f, (pow(_929, _1006))) * _1037);  // [sem: expr_sat]
    _1045 = asint(__3__37__0__0__g_structureCounterBuffer.Load(8));
    _1046 = WaveReadLaneFirst(_1045);
    [branch]
    if (!(_1046 == 0)) {
      _1054 = (((uint)(__3__36__0__0__g_tiledManyLightsMasks.Load(int3(((int)(_95) >> 5), ((int)(_97) >> 5), 0)))).x) & 4;
      _1056 = (uint)((uint)(_1054)) >> 2;
      if (!(_1054 == 0)) {
        _1064 = max((saturate(dot(float3(_359, _360, _361), float3(0.212671f, 0.71516f, 0.072169f)) * 0.01f) * 0.875f), _560);
        _1065 = _1056;
      } else {
        _1064 = _560;
        _1065 = _1056;
      }
    } else {
      _1064 = _560;
      _1065 = 0;
    }
    _1067 = _temporalReprojectionParams.w;
    _1069 = _environmentLightingHistory[1].w;
    _1072 = _renderParams.y;
    _1075 = saturate(max(_1064, ((_1069 + _1067) + _1072)));  // [sem: expr_sat]
    _1076 = (uint)((uint)(_571)) + (uint)(1);
    _1078 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_570, _1076, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1083 = (uint)((uint)(_570)) + (uint)(1);
    _1084 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1083, _1076, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1089 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1083, _571, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1094 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_570, _571, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1099 = dot(float4(_1039, _1040, _1041, _1042), float4(1.0f, 1.0f, 1.0f, 1.0f));
    // [sem: expr_sat]
    _1108 = saturate(dot(float4(_1039, _1040, _1041, _1042), float4(float(_1078.w), float(_1084.w), float(_1089.w), float(_1094.w))) * (1.0f / max(1.0f, _1099)));
    _1113 = sqrt((_544 * _544) + (_543 * _543)) * 50.0f;
    if (_694) {
      _1122 = saturate(1.0f - _1113);  // [sem: expr_sat]
    } else {
      _1122 = (1.0f - (saturate(_1113) * 0.5f));  // [sem: expr_sat]
    }
    _1124 = _bufferSizeAndInvSize.w;
    _1126 = max(1.0f, (_1124 * 2160.0f));
    _1127 = select(_306, 1.0f, _1108);
    _1130 = __3__36__0__0__g_manyLightsMoments.SampleLevel(__3__40__0__0__g_sampler, float2(_105, _106), 0.0f);  // [sem: _3__36__0__0__g_manyLightsMoments_sampleLod]
    _1135 = saturate(_1130.w);  // [sem: expr_sat]
    _1138 = 1.0f / max(1e-06f, _1099);
    _1140 = _1138 * _1039;
    _1141 = _1138 * _1040;
    _1142 = _1138 * _1041;
    _1143 = _1138 * _1042;
    if (!((_1138 * _1099) == 0.0f)) {
      _1156 = _renderParams.z;
      // [sem: expr_sat]
      _1161 = saturate(saturate(max(_1075, (1.0f / ((min(31.0f, ((_1122 * 15.0f) * _1126)) * saturate((_1127 * _1127) * 4.0f)) + 1.0f))) + _1156));
    } else {
      _1161 = 1.0f;  // [sem: expr_sat]
    }
    _1202 = _exposure4.x;
    _1203 = 1.0f / _1202;
    _1204 = _exposure4.y;
    _1220 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1143 * float(_1094.x)) + ((_1142 * float(_1089.x)) + ((_1140 * float(_1078.x)) + (_1141 * float(_1084.x))))))) * _1204)))));
    _1221 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1143 * float(_1094.y)) + ((_1142 * float(_1089.y)) + ((_1140 * float(_1078.y)) + (_1141 * float(_1084.y))))))) * _1204)))));
    _1222 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1143 * float(_1094.z)) + ((_1142 * float(_1089.z)) + ((_1140 * float(_1078.z)) + (_1141 * float(_1084.z))))))) * _1204)))));
    if (_1072 == 0.0f) {
      _1225 = dot(float3(_1220, _1221, _1222), float3(0.212671f, 0.71516f, 0.072169f));
      _1241 = ((min(_1225, _1130.y) / max(1e-06f, _1225)) * _1135) + saturate(1.0f - _1135);
      _1246 = saturate(((_1135 * 0.5f) * saturate(((_1130.x - _1225) * 2.0f) / max(1e-06f, _1130.x))) + _1161);  // [sem: expr_sat]
      _1247 = (_1241 * _1220);
      _1248 = (_1241 * _1221);
      _1249 = (_1241 * _1222);
    } else {
      _1246 = _1161;  // [sem: expr_sat]
      _1247 = _1220;
      _1248 = _1221;
      _1249 = _1222;
    }
    if (!_306) {
      _1254 = saturate(_1108 + 0.0625f);  // [sem: expr_sat]
    } else {
      _1254 = 0.0f;  // [sem: expr_sat]
    }
    _1261 = ((_359 - _1247) * _1246) + _1247;
    _1262 = ((_360 - _1248) * _1246) + _1248;
    _1263 = ((_361 - _1249) * _1246) + _1249;
    __3__38__0__1__g_diffuseResultUAV[int2(_95, _97)] = float4((half)(half(_1261)), (half)(half(_1262)), (half)(half(_1263)), (half)(half(_1254)));
    _1271 = float(_458);
    _1272 = float(_459);
    _1273 = float(_460);
    if ((_111.x & 123) == 51) {
      _1280 = saturate(((_1272 + _1271) + _1273) * 1.2f);  // [sem: expr_sat]
    } else {
      _1280 = 1.0f;  // [sem: expr_sat]
    }
    _1281 = float(_456);
    _1287 = (0.7f / min(max(max(max(_1271, _1272), _1273), 0.01f), 0.7f)) * _1280;
    _1297 = (((_1287 * _1271) + -0.04f) * _1281) + 0.04f;
    _1298 = (((_1287 * _1272) + -0.04f) * _1281) + 0.04f;
    _1299 = (((_1287 * _1273) + -0.04f) * _1281) + 0.04f;
    _1301 = select(_428, 1.0f, float(_363.y));
    if (!_428) {
      _1306 = (half)(saturate((half)(1.0h - (half)(_363.x))));  // [sem: _3__36__0__0__g_sceneAO_load_derived]
    } else {
      _1306 = 1.0h;  // [sem: _3__36__0__0__g_sceneAO_load_derived]
    }
    _1307 = float(_1306);
    if (!or((_203 == 96), (_113 == 98))) {
      if ((uint)((int)(_113) + (int)(-105)) < (uint)2) {
        _1319 = _181;
        _1326 = (half)(select(or((_113 == 65), or((_113 == 107), _1319)), 0.0f, _456));
      } else {
        if (!((uint)((int)(_113) + (int)(-11)) < (uint)9)) {
          _1319 = false;
          _1326 = (half)(select(or((_113 == 65), or((_113 == 107), _1319)), 0.0f, _456));
        } else {
          _1326 = 0.0h;
        }
      }
    } else {
      _1326 = 0.0h;
    }
    _1327 = float(_457);
    _1328 = max(0.1f, _1327);
    _1332 = (_424 * _424) + (_422 * _422);
    [branch]
    if (_457 < 0.099975586h) {
      _1344 = ((__3__36__0__0__g_specularRayHitDistance.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_105, _106), 0.0f)).x);
    } else {
      _1344 = min(1000.0f, (sqrt(_1332 + (_423 * _423)) * 2.0f));
    }
    _1347 = _nearFarProj.x;
    _1348 = _1347 / (_1344 + _117);
    _1350 = _projToPrevProj[0].x;
    _1351 = _projToPrevProj[1].x;
    _1352 = _projToPrevProj[3].x;
    _1354 = _projToPrevProj[0].y;
    _1355 = _projToPrevProj[1].y;
    _1356 = _projToPrevProj[3].y;
    _1358 = _projToPrevProj[0].z;
    _1359 = _projToPrevProj[1].z;
    _1360 = _projToPrevProj[3].z;
    _1362 = _projToPrevProj[0].w;
    _1363 = _projToPrevProj[1].w;
    _1364 = _projToPrevProj[3].w;
    _1366 = mad(_1354, _385, (_1350 * _383));
    _1370 = mad(_1355, _385, (_1351 * _383));
    _1374 = mad(_1356, _385, (_1352 * _383));
    _1376 = mad(_1360, _1348, _1374) + _1364;
    _1384 = mad(_1360, _108.x, _1374) + _1364;
    _1385 = (mad(_1358, _108.x, _1366) + _1362) / _1384;
    _1386 = (mad(_1359, _108.x, _1370) + _1363) / _1384;
    _1387 = _1385 - _383;
    _1388 = _1386 - _385;
    _1389 = ((mad(_1358, _1348, _1366) + _1362) / _1376) - _1385;
    _1390 = ((mad(_1359, _1348, _1370) + _1363) / _1376) - _1386;
    _1397 = _renderParams.y;
    _1401 = select(or(_307, or(_204, (_1397 > 0.0f))), 1.0f, _1301);
    _1402 = _1401 * _338.x;
    _1403 = _1401 * _338.y;
    _1404 = _1401 * _338.z;
    _1405 = float(_1326);
    _1407 = _cavityParams.y;
    _1410 = min(max((_1407 + -1.0f), 0.0f), 2.0f);
    // [sem: expr_sat]
    _1436 = saturate(saturate(1.0f - (((_1405 * _117) / max(0.001f, _471)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_1410 * 0.075f)) + max(0.02f, _1327)) + (saturate(_117 * 0.025f) * 0.1f)) * min(max((_117 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_1405) * 0.75f)));
    if (_113 == 64) {
      _1445 = ((saturate(_117 * 0.25f) * (_1436 + -0.39990234f)) + 0.39990234f);
    } else {
      _1445 = _1436;
    }
    _1447 = (_1410 * 16.0f) + 16.0f;
    _1453 = select((_1410 > 1.0f), 0.0f, saturate((1.0f / _1447) * (_117 - _1447)));
    _1454 = (_113 == 105);
    if (_1454) {
      _1462 = 1.0f;
      _1466 = select((_113 == 65), 0.0f, _1462);
    } else {
      if (!_428) {
        _1462 = select((_113 == 107), 1.0f, ((_1453 + _1445) - (_1453 * _1445)));
        _1466 = select((_113 == 65), 0.0f, _1462);
      } else {
        _1466 = 0.0f;
      }
    }
    _1468 = _lightingParams.y;
    _1472 = saturate(_117 * 0.0625f);  // [sem: expr_sat]
    // [sem: expr_sat]
    _1476 = saturate(1.0f - (select((_1468 == 0.0f), 0.0f, _1466) * _1472)) * saturate(sqrt((_1390 * _1390) + (_1389 * _1389)));
    bool __defer_1465_1484 = false;
    if ((uint)_113 > (uint)50) {
      if (and(((uint)_113 < (uint)68), or(_1002, _1004))) {
        __defer_1465_1484 = true;
      } else {
        _1487 = _1328;
      }
    } else {
      if (_1002) {
        __defer_1465_1484 = true;
      } else {
        _1487 = _1328;
      }
    }
    if (__defer_1465_1484) {
      _1487 = max(0.9f, _1328);
    }
    _1488 = _1487 * _1487;
    _1489 = _1488 * _1488;
    _1502 = (((_1489 * _977) - _977) * _977) + 1.0f;
    _1503 = (((_1489 * _1001) - _1001) * _1001) + 1.0f;
    _1504 = (((_1489 * _953) - _953) * _953) + 1.0f;
    _1505 = (((_1489 * _929) - _929) * _929) + 1.0f;
    _1522 = select(_307, 1.0f, saturate((_1489 / (_1502 * _1502)) * _977));
    _1523 = select(_307, 1.0f, saturate((_1489 / (_1503 * _1503)) * _1001));
    _1524 = select(_307, 1.0f, saturate((_1489 / (_1504 * _1504)) * _953));
    _1525 = select(_307, 1.0f, saturate((_1489 / (_1505 * _1505)) * _929));
    _1545 = (((((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1083, _1076, 0))).x) * saturate(_1033)) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_570, _1076, 0))).x) * saturate(_1031))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1083, _571, 0))).x) * saturate(_1035))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_570, _571, 0))).x) * saturate(_1037));
    _1561 = exp2(log2(saturate(max(((1.0f - _1328) * 0.75f), (1.0f - _471)))) * 0.1f);
    _1563 = (_1328 * _1328) + 1.001f;
    _1579 = select(_307, 1.0f, saturate((_1126 * _1126) * exp2(((((_1476 * 40.0f) * ((_1561 + _1563) / (_1563 - _1561))) + 1.0f) * 0.5f) * log2(saturate(_1328 * 1.5f)))));
    if (or(((uint)((int)(_113) + (int)(-12)) < (uint)9), or((_113 == 40), (_899 != 0)))) {
      _1593 = ((saturate(_117 * 0.005f) * (_1579 + -1.0f)) + 1.0f);
      _1594 = false;
      _1595 = max(0.25f, _1545);
    } else {
      _1593 = _1579;
      _1594 = true;
      _1595 = _1545;
    }
    _1596 = _543 - _1387;
    _1597 = _544 - _1388;
    if (or(_694, and(_493, _1594))) {
      _1610 = (31.0f - (saturate(sqrt((_1597 * _1597) + (_1596 * _1596)) * 200.0f) * 24.0f));
    } else {
      _1610 = 63.0f;
    }
    _1615 = (_1328 * 3.0f) * saturate(1.0f - (_1476 * 20.0f));
    if (_694) {
      _1619 = max(3.0f, _1615);
    } else {
      _1619 = _1615;
    }
    _1629 = _renderParams.z;
    if (_1629 > 0.0f) {
      _1636 = saturate((_1476 * 200.0f) + 0.125f);  // [sem: expr_sat]
    } else {
      _1636 = 0.0f;  // [sem: expr_sat]
    }
    _1637 = max(max(saturate(_1075), min(0.25f, saturate(max(0.0f, (1.0f / (max(_1619, ((_1595 * _1593) * _1610)) + 1.0f)))))), _1636);
    [branch]
    if (_428) {
      _1644 = _bufferSizeAndInvSize.x;
      _1645 = _bufferSizeAndInvSize.y;
      _1648 = (_1644 * ((_1387 * 0.5f) + _105)) + -0.5f;
      _1649 = (_1645 * (_106 - (_1388 * 0.5f))) + -0.5f;
      _1652 = (int)(floor(_1648));
      _1653 = (int)(floor(_1649));
      _1654 = (float)((int)(_1652));
      _1655 = (float)((int)(_1653));
      _1656 = _1648 - _1654;
      _1657 = _1649 - _1655;
      _1658 = 1.0f - _1656;
      _1659 = 1.0f - _1657;
      _1660 = _1659 * _1658;
      _1661 = _1659 * _1656;
      _1662 = _1658 * _1657;
      _1663 = _1657 * _1656;
      [branch]
      if (_307) {
        _1666 = _bufferSizeAndInvSize.w;
        _1669 = _bufferSizeAndInvSize.z;
        // [sem: _3__36__0__0__g_stencilPrev_gather]
        _1685 = __3__36__0__0__g_stencilPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(((_1654 + 0.5f) * _1669), ((_1655 + 0.5f) * _1666)));
        _1692 = mad(_1685.w, 16777216, mad(_1685.z, 65536, mad(_1685.y, 256, _1685.x)));
        // [sem: expr_sat]
        _1721 = saturate(((float)((bool)(and(((uint)(_1692 & 24) > (uint)23), ((_1692 & 127) != 24))))) * saturate((_1522 * _895) * _1662));
        // [sem: expr_sat]
        _1722 = saturate(((float)((bool)(and(((uint)(_1692 & 6144) > (uint)5888), ((_1692 & 32512) != 6144))))) * saturate((_1523 * _896) * _1663));
        // [sem: expr_sat]
        _1723 = saturate(((float)((bool)(and(((uint)(_1692 & 1572864) > (uint)1507328), ((_1692 & 8323072) != 1572864))))) * saturate((_1524 * _897) * _1661));
        // [sem: expr_sat]
        _1724 = saturate(((float)((bool)(and(((uint)(_1692 & 402653184) > (uint)385875968), ((_1692 & 2130706432) != 402653184))))) * saturate((_1525 * _898) * _1660));
        _1749 = max(saturate(min(max(((_455 / (((_117 * _117) * 0.005f) + 1.0f)) + (_1476 * 500.0f)), 0.03125f), 0.5f) + _1637), saturate(1.0f - dot(float4(_1721, _1722, _1723, _1724), float4(1.0f, 1.0f, 1.0f, 1.0f))));
        _1750 = _1652;
        _1751 = _1653;
        _1752 = _1721;  // [sem: expr_sat]
        _1753 = _1722;  // [sem: expr_sat]
        _1754 = _1723;  // [sem: expr_sat]
        _1755 = _1724;  // [sem: expr_sat]
      } else {
        _1749 = (saturate((sqrt((_1388 * _1388) + (_1387 * _1387)) * 50.0f) + 0.125f) * 0.875f);
        _1750 = _1652;
        _1751 = _1653;
        _1752 = _1662;  // [sem: expr_sat]
        _1753 = _1663;  // [sem: expr_sat]
        _1754 = _1661;  // [sem: expr_sat]
        _1755 = _1660;  // [sem: expr_sat]
      }
    } else {
      _1749 = _1637;
      _1750 = _570;
      _1751 = _571;
      _1752 = saturate(_1522 * _1031);  // [sem: expr_sat]
      _1753 = saturate(_1523 * _1033);  // [sem: expr_sat]
      _1754 = saturate(_1524 * _1035);  // [sem: expr_sat]
      _1755 = saturate(_1525 * _1037);  // [sem: expr_sat]
    }
    _1756 = (uint)((uint)(_1751)) + (uint)(1);
    _1758 = __3__36__0__0__g_specularResultPrev.Load(int3(_1750, _1756, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _1764 = ((float)((bool)(!(_428 ^ ((half)(_1758.w) < 0.0h))))) * _1752;
    _1765 = (uint)((uint)(_1750)) + (uint)(1);
    _1766 = __3__36__0__0__g_specularResultPrev.Load(int3(_1765, _1756, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _1772 = ((float)((bool)(!(_428 ^ ((half)(_1766.w) < 0.0h))))) * _1753;
    _1773 = __3__36__0__0__g_specularResultPrev.Load(int3(_1765, _1751, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _1779 = ((float)((bool)(!(_428 ^ ((half)(_1773.w) < 0.0h))))) * _1754;
    _1780 = __3__36__0__0__g_specularResultPrev.Load(int3(_1750, _1751, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _1786 = ((float)((bool)(!(_428 ^ ((half)(_1780.w) < 0.0h))))) * _1755;
    _1855 = 1.0f / max(((_1472 * 0.000999f) + 1e-06f), dot(float4(_1764, _1772, _1779, _1786), float4(1.0f, 1.0f, 1.0f, 1.0f)));
    _1857 = -0.0f - (min(0.0f, (-0.0f - ((((_1764 * float(_1758.x)) + (_1772 * float(_1766.x))) + (_1779 * float(_1773.x))) + (_1786 * float(_1780.x))))) * _1855);
    _1859 = -0.0f - (min(0.0f, (-0.0f - ((((_1764 * float(_1758.y)) + (_1772 * float(_1766.y))) + (_1779 * float(_1773.y))) + (_1786 * float(_1780.y))))) * _1855);
    _1861 = -0.0f - (min(0.0f, (-0.0f - ((((_1764 * float(_1758.z)) + (_1772 * float(_1766.z))) + (_1779 * float(_1773.z))) + (_1786 * float(_1780.z))))) * _1855);
    _1862 = _1855 * min(0.0f, (-0.0f - ((((_1764 * float(_1758.w)) + (_1772 * float(_1766.w))) + (_1779 * float(_1773.w))) + (_1786 * float(_1780.w)))));
    _1871 = max(_1749, select(_694, 0.0f, (saturate(max(0.0f, saturate(((1.0f - _1301) - _1307) * 2.0f))) * 0.25f)));
    if (_1397 == 0.0f) {
      _1874 = dot(float3(_1857, _1859, _1861), float3(0.212671f, 0.71516f, 0.072169f));
      _1875 = dot(float3(_1402, _1403, _1404), float3(0.212671f, 0.71516f, 0.072169f));
      _1877 = 1.0f / max(1e-06f, _1875);
      _1884 = ((min(_1874, _1130.z) / max(1e-09f, _1874)) * _1135) + saturate(1.0f - _1135);
      _1916 = max(max(max(_1871, ((_1135 * 0.5f) * saturate((((_1327 * 1000.0f) * _1476) * ((float(1.0h / ((half)(8.0h - ((half)(_457 * 7.0h))))) * _1130.z) - _1874)) / max(1e-06f, _1130.z)))), (saturate(((_1874 - _1875) * _1476) * _1877) * 0.875f)), (saturate((_1874 - (_1875 * 4.0f)) * _1877) * 0.25f));
      _1917 = (_1884 * _1857);
      _1918 = (_1884 * _1859);
      _1919 = (_1884 * _1861);
    } else {
      _1916 = _1871;
      _1917 = _1857;
      _1918 = _1859;
      _1919 = _1861;
    }
    _1922 = _temporalReprojectionParams.w;
    _1924 = _environmentLightingHistory[1].w;
    _1927 = saturate(max(min(0.875f, _1916), (_1924 + _1922)));  // [sem: expr_sat]
    _1928 = _1917 * _1204;
    _1929 = _1918 * _1204;
    _1930 = _1919 * _1204;
    _1943 = ((max(0.001f, _1307) + _1862) * _1927) - _1862;
    _1953 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_1927 * (_1402 - _1928)) + _1928))));
    _1954 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_1927 * (_1403 - _1929)) + _1929))));
    _1955 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_1927 * (_1404 - _1930)) + _1930))));
    __3__38__0__1__g_specularResultUAV[int2(_95, _97)] = float4((half)(half(_1953)), (half)(half(_1954)), (half)(half(_1955)), (half)(half(select(_428, (-0.0f - _1943), _1943))));
    __3__38__0__1__g_specularSampleCountUAV[int2(_95, _97)] = saturate((_1595 * 0.984375f) + 0.015625f);
    _1967 = select(_428, 0.0f, _1943);
    _1972 = float(half(lerp(_1967, 1.0f, _1327)));
    _1973 = (_203 == 64);
    _1975 = ((int)(uint)(_182)) ^ 1;
    if ((_1975 & ((int)(uint)(_1973))) == 0) {
      _1991 = saturate(exp2((_1972 * _1972) * (_117 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _1981 = _cavityParams.z;
      _1991 = select((_1981 > 0.0f), 0.0f, 1.0f);  // [sem: expr_sat]
    }
    _1993 = _cavityParams.x;
    _1994 = (_1993 == 0.0f);
    _1995 = select(_1994, 1.0f, _1991);
    if (_1973) {
      _2001 = (_1995 * _1297);
      _2002 = (_1995 * _1298);
      _2003 = (_1995 * _1299);
    } else {
      _2001 = _1297;
      _2002 = _1298;
      _2003 = _1299;
    }
    // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
    _2008 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _471), (1.0f - _1972)), 0.0f);
    _2019 = select(or(_1973, _428), 1.0f, _1995) * _1203;
    if ((uint)_693 > (uint)16) {
      if (and((_113 != 7), (!or((_113 == 6), or((_203 == 106), or(((uint)((int)(_113) + (int)(-27)) < (uint)2), or((_113 == 26), or(_428, _1454)))))))) {
        _2050 = exp2(log2(_1967) * (saturate(_117 * 0.03125f) + 1.0f));
        _2052 = _viewPos.x;
        _2053 = _viewPos.y;
        _2054 = _viewPos.z;
        _2059 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_105, _106), 0.0f);  // [sem: _3__36__0__0__g_puddleMask_sampleLod]
        bool __branch_chain_2044;
        if (or((_113 == 15), or((_203 == 12), ((_111.x & 124) == 16)))) {
          _2078 = false;
          _2079 = true;
          __branch_chain_2044 = true;
        } else {
          if (!((uint)_113 > (uint)10)) {
            _2078 = true;
            _2079 = _1454;
            __branch_chain_2044 = true;
          } else {
            if ((uint)_113 < (uint)20) {
              _2078 = false;
              _2079 = _1454;
              __branch_chain_2044 = true;
            } else {
              if (!(_113 == 97)) {
                _2078 = (_113 != 107);
                _2079 = _1454;
                __branch_chain_2044 = true;
              } else {
                _2276 = _1281;
                _2277 = _1327;
                _2278 = _1271;
                _2279 = _1272;
                _2280 = _1273;
                __branch_chain_2044 = false;
              }
            }
          }
        }
        if (__branch_chain_2044) {
          if (_2059.w < 1.0f) {
            _2083 = _weatherCheckFlag;
            if ((_2083 & 5) == 5) {
              if (_2059.y < 1.0f) {
                _2089 = (_113 == 36);
                if (!_2089) {
                  _2092 = _climateTextureSize.x;
                  _2093 = _climateTextureSize.y;
                  _2099 = _climateTextureOnePixelMeter.x;
                  _2100 = _climateTextureOnePixelMeter.y;
                  // [sem: _3__36__0__0__g_climateSandTex_sampleLod]
                  _2111 = __3__36__0__0__g_climateSandTex.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_2092) >> 1))) + ((_2052 + _422) / _2099)) / ((float)((int)(_2092)))), (1.0f - ((((float)((int)((int)(_2093) >> 1))) + ((_2054 + _424) / _2100)) / ((float)((int)(_2093)))))), 0.0f);
                  _2117 = _2111.x;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2118 = _2111.y;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2119 = _2111.z;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2120 = _2111.w;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                } else {
                  _2117 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2118 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2119 = 0.1f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2120 = 0.5f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                }
                _2122 = _paramGlobalSand.x;
                _2124 = _paramGlobalSand.y;
                _2127 = 1.0f - saturate(((_2053 + _423) - _2122) / _2124);
                if (!(_2127 <= 0.0f)) {
                  _2130 = saturate(_2050);  // [sem: _2050_sat]
                  _2143 = ((_2118 * 0.33951f) + (_2117 * 0.61312f)) + (_2119 * 0.04737f);
                  _2144 = ((_2118 * 0.91636f) + (_2117 * 0.0702f)) + (_2119 * 0.01345f);
                  _2145 = ((_2118 * 0.10958f) + (_2117 * 0.02062f)) + (_2119 * 0.8698f);
                  _2150 = select(_2079, 1.0f, ((float)((bool)(saturate(dot(float3(_461, _462, _463), float3(0.0f, 1.0f, 0.0f))) > 0.5f))));
                  _2152 = _enableSandAO;
                  bool __defer_2129_2185 = false;
                  if (_2152 == 1) {
                    _2155 = 1.0f - _2059.x;  // [sem: _3__36__0__0__g_puddleMask_sampleLod_derived]
                    if (_2089) {
                      _2186 = ((((_2155 * 10.0f) * _2120) * _2127) * _2130);
                      __defer_2129_2185 = true;
                    } else {
                      _2166 = saturate(_2120 + -0.5f);  // [sem: expr_sat]
                      _2189 = _2143;
                      _2190 = _2144;
                      _2191 = _2145;
                      // [sem: _2186_sat]
                      _2192 = ((((_2166 * 2.0f) * max((_2150 * _2059.x), min((_2130 * ((_2059.x * 7.0f) + 3.0f)), (_2166 * 40.0f)))) + (((_2155 * 10.0f) * _2130) * saturate((0.5f - _2120) * 2.0f))) * _2127);
                    }
                  } else {
                    _2184 = ((_2127 * _2120) * _2059.x) * _2150;
                    if (_2089) {
                      _2186 = _2184;
                      __defer_2129_2185 = true;
                    } else {
                      _2189 = _2143;
                      _2190 = _2144;
                      _2191 = _2145;
                      _2192 = _2184;  // [sem: _2186_sat]
                    }
                  }
                  if (__defer_2129_2185) {
                    _2189 = _2143;
                    _2190 = _2144;
                    _2191 = _2145;
                    _2192 = saturate(_2186);  // [sem: _2186_sat]
                  }
                } else {
                  _2189 = 0.0f;
                  _2190 = 0.0f;
                  _2191 = 0.0f;
                  _2192 = 0.0f;  // [sem: _2186_sat]
                }
                _2196 = ((1.0f - _2059.w) * (1.0f - _2059.y)) * _2192;
                _2197 = (_2196 > 0.0001f);
                if (_2197) {
                  if (_2079) {
                    _2200 = saturate(_2196);  // [sem: _2196_sat]
                    _2227 = (((sqrt(_2189 * _1271) - _1271) * _2200) + _1271);
                    _2228 = (((sqrt(_2190 * _1272) - _1272) * _2200) + _1272);
                    _2229 = (((sqrt(_2191 * _1273) - _1273) * _2200) + _1273);
                  } else {
                    _2227 = ((_2196 * (_2189 - _1271)) + _1271);
                    _2228 = ((_2196 * (_2190 - _1272)) + _1272);
                    _2229 = ((_2196 * (_2191 - _1273)) + _1273);
                  }
                } else {
                  _2227 = _1271;
                  _2228 = _1272;
                  _2229 = _1273;
                }
                if (and(_2089, _2197)) {
                  if (_2079) {
                    _2244 = (((sqrt(_1327 * 0.25f) - _1327) * saturate(_2196)) + _1327);
                    _2245 = _2227;
                    _2246 = _2228;
                    _2247 = _2229;
                  } else {
                    _2244 = ((_2196 * (0.25f - _1327)) + _1327);
                    _2245 = _2227;
                    _2246 = _2228;
                    _2247 = _2229;
                  }
                } else {
                  _2244 = _1327;
                  _2245 = _2227;
                  _2246 = _2228;
                  _2247 = _2229;
                }
              } else {
                _2244 = _1327;
                _2245 = _1271;
                _2246 = _1272;
                _2247 = _1273;
              }
              _2248 = saturate(_2245);  // [sem: _2245_sat]
              _2249 = saturate(_2246);  // [sem: _2246_sat]
              _2250 = saturate(_2247);  // [sem: _2247_sat]
              _2255 = (_2244 * (1.0f - _2050)) + _2050;
              _2258 = ((_2244 - _2255) * _2059.y) + _2255;
              _2265 = (((_2050 * _2050) * _2059.z) * ((float)((bool)(_2078)))) * saturate(dot(float3(_461, _462, _463), float3(0.0f, 1.0f, 0.0f)));
              _2266 = _2265 * -0.5f;
              _2276 = (_1281 - (_2050 * _1281));
              _2277 = (_2258 - (_2265 * _2258));
              _2278 = ((_2266 * _2248) + _2248);
              _2279 = ((_2266 * _2249) + _2249);
              _2280 = ((_2266 * _2250) + _2250);
            } else {
              _2276 = _1281;
              _2277 = _1327;
              _2278 = _1271;
              _2279 = _1272;
              _2280 = _1273;
            }
          } else {
            _2276 = _1281;
            _2277 = _1327;
            _2278 = _1271;
            _2279 = _1272;
            _2280 = _1273;
          }
        }
        _2287 = (half)(half(_2276));
        _2288 = (half)(half(_2277));
        _2289 = (half)(half(_2278));
        _2290 = (half)(half(_2279));
        _2291 = (half)(half(_2280));
        _2292 = _2050;
      } else {
        _2287 = _456;
        _2288 = _457;
        _2289 = _458;
        _2290 = _459;
        _2291 = _460;
        _2292 = _1967;
      }
    } else {
      _2287 = _456;
      _2288 = _457;
      _2289 = _458;
      _2290 = _459;
      _2291 = _460;
      _2292 = _1967;
    }
    _2294 = __3__36__0__0__g_sceneShadowColor.Load(int3(_95, _97, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    [branch]
    if (_428) {
      _2300 = __3__36__0__0__g_sceneNormal.Load(int3(_95, _97, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      _2316 = min(1.0f, ((((float)((uint)((uint)(_2300.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _2317 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2300.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _2318 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2300.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _2320 = rsqrt(dot(float3(_2316, _2317, _2318), float3(_2316, _2317, _2318)));  // [sem: invLength]
      _2328 = (half)(half(_2320 * _2316));
      _2329 = (half)(half(_2320 * _2317));
      _2330 = (half)(half(_2320 * _2318));
    } else {
      _2328 = _279;
      _2329 = _280;
      _2330 = _281;
    }
    _2332 = _sunDirection.y;
    _2333 = (_2332 > 0.0f);
    bool __branch_chain_2327;
    if (_2333) {
      __branch_chain_2327 = true;
    } else {
      _2336 = _moonDirection.y;
      if (_2332 > _2336) {
        __branch_chain_2327 = true;
      } else {
        __branch_chain_2327 = false;
      }
    }
    if (__branch_chain_2327) {
      _2339 = _sunDirection.x;
      _2340 = _sunDirection.z;
      _2345 = _2339;
      _2346 = _2332;
      _2347 = _2340;
    } else {
      _2342 = _moonDirection.x;
      _2343 = _moonDirection.z;
      _2345 = _2342;
      _2346 = _2336;
      _2347 = _2343;
    }
    bool __defer_2344_2352 = false;
    if (_2333) {
      __defer_2344_2352 = true;
    } else {
      _2350 = _moonDirection.y;
      if (_2332 > _2350) {
        __defer_2344_2352 = true;
      } else {
        _2388 = _precomputedAmbient7.w;
        _2390 = _underwaterLightExtinction;
        if (!(_2390 == 0.0f)) {
          _2394 = _atmosphereSeaBaseline;
          _2396 = _viewPos.y;
          _2397 = _underwaterExtinctionStartDepth;
          _2400 = _underwaterExtinctionEndDepth;
          _2405 = saturate(((_2394 - _2397) - _2396) / (_2400 - _2397));  // [sem: expr_sat]
        } else {
          _2405 = 0.0f;  // [sem: expr_sat]
        }
        _2407 = _underwatertExtinctionScale.x;
        _2412 = _exposure0.x;
        _2414 = _inverseExposureBoostMax;
        _2420 = _moonDirection.x;
        _2421 = _moonDirection.z;
        _2422 = _sunDirection.x;
        _2423 = _sunDirection.z;
        _2429 = ((exp2(((-0.0f - ((_2390 * _2405) * _2407)) / min(_2414, max(1.0f, _2412))) * 1.442695f) * _2388) * (0.5f - (dot(float3(_2422, _2332, _2423), float3(_2420, _2350, _2421)) * 0.5f)));
      }
    }
    if (__defer_2344_2352) {
      _2354 = _precomputedAmbient7.y;
      _2356 = _underwaterLightExtinction;
      if (!(_2356 == 0.0f)) {
        _2360 = _atmosphereSeaBaseline;
        _2362 = _viewPos.y;
        _2363 = _underwaterExtinctionStartDepth;
        _2366 = _underwaterExtinctionEndDepth;
        _2371 = saturate(((_2360 - _2363) - _2362) / (_2366 - _2363));  // [sem: expr_sat]
      } else {
        _2371 = 0.0f;  // [sem: expr_sat]
      }
      _2373 = _underwatertExtinctionScale.x;
      _2378 = _exposure0.x;
      _2380 = _inverseExposureBoostMax;
      _2429 = (exp2(((-0.0f - ((_2356 * _2371) * _2373)) / min(_2380, max(1.0f, _2378))) * 1.442695f) * _2354);
    }
    _2431 = _earthRadius;
    _2433 = _viewPos.x;
    _2434 = _viewPos.y;
    _2435 = _viewPos.z;
    _2436 = _2433 + _422;
    _2438 = (_2431 + _423) + _2434;
    _2439 = _2435 + _424;
    _2445 = sqrt(((_2436 * _2436) + (_2438 * _2438)) + (_2439 * _2439));
    _2450 = dot(float3((_2436 / _2445), (_2438 / _2445), (_2439 / _2445)), float3(_2345, _2346, _2347));
    _2452 = _atmosphereThickness;
    _2456 = min(max(((_2445 - _2431) / _2452), 16.0f), (_2452 + -16.0f));
    _2464 = max(_2456, 0.0f);
    _2471 = (-0.0f - sqrt((_2464 + (_2431 * 2.0f)) * _2464)) / (_2464 + _2431);
    if (_2450 > _2471) {
      _2494 = ((exp2(log2(saturate((_2450 - _2471) / (1.0f - _2471))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _2494 = ((exp2(log2(saturate((_2471 - _2450) / (_2471 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
    _2498 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_2456 + -16.0f) / (_2452 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _2494), 0.0f);
    _2502 = _rayleighScatteringColor;
    _2515 = _mieAerosolDensity;
    _2516 = _mieAerosolAbsorption;
    _2520 = ((_2498.y * 2e-05f) * _2515) * (_2516 + 1.0f);
    _2522 = _ozoneRatio;
    _2538 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_2502)) >> 16) & 255)))) * 1.9607843e-07f) + (_2522 * 2.0556001e-06f)) * _2498.x) + _2520) * -1.442695f);
    _2539 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_2502)) >> 8) & 255)))) * 1.9607843e-07f) + (_2522 * 4.9788005e-06f)) * _2498.x) + _2520) * -1.442695f);
    _2540 = exp2(((((_2522 * 2.1360002e-07f) + (((float)((uint)((uint)(_2502 & 255)))) * 1.9607843e-07f)) * _2498.x) + _2520) * -1.442695f);
    _2556 = sqrt(_1332);
    _2558 = _cloudAltitude;
    _2564 = (_2558 - (max(((_2556 * _2556) + -400000.0f), 0.0f) * 1e-06f)) - _2434;
    _2572 = _cloudThickness;
    _2576 = (_2572 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_2346 > 0.0f))) - (int)((int)(uint)((int)(_2346 < 0.0f)))))) * 0.5f))) + _2564;
    if (_423 < _2564) {
      _2579 = dot(float3(0.0f, 1.0f, 0.0f), float3(_2345, _2346, _2347));
      _2585 = select((abs(_2579) < 1e-08f), 1e+08f, ((_2576 - dot(float3(0.0f, 1.0f, 0.0f), float3(_422, _423, _424))) / _2579));
      _2591 = ((_2585 * _2345) + _422);
      _2592 = _2576;
      _2593 = ((_2585 * _2347) + _424);
    } else {
      _2591 = _422;
      _2592 = _423;
      _2593 = _424;
    }
    _2604 = _cloudScatteringCoefficient;
    _2605 = _distanceScale;
    _2613 = saturate(abs(_2346) * 4.0f);  // [sem: expr_sat]
    _2615 = (_2613 * _2613) * exp2(((_2605 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_2591 * 5e-05f) + 0.5f), ((_2592 - _2564) / _2572), ((_2593 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_2604 / _2605));
    _2622 = ((1.0f - _2615) * saturate(((_423 - _2572) - _2564) * 0.1f)) + _2615;
    _2623 = _2622 * (((_2539 * 0.33951f) + (_2538 * 0.61312f)) + (_2540 * 0.04737f));
    _2624 = _2622 * (((_2539 * 0.91636f) + (_2538 * 0.0702f)) + (_2540 * 0.01345f));
    _2625 = _2622 * (((_2539 * 0.10958f) + (_2538 * 0.02062f)) + (_2540 * 0.8698f));
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The direct beam's atmospheric transmittance is converted to working space on the three
    //              lines above, and the game converts the result a second time here. The conversion's rows
    //              sum to one, so applying it twice keeps the overall brightness and only pulls the colour
    //              toward grey, which strips the warmth the transmittance itself carries. On uses the single
    //              conversion and keeps every other factor, including the cloud blend already folded into
    //              the inputs and the trailing sun/moon scalar, so low-sun light keeps the colour of the sky
    //              it arrives through. Off is the exact vanilla expression.
    _2641 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_2623 * _2429)
                : ((((_2623 * 0.61312f) + (_2624 * 0.33951f)) + (_2625 * 0.04737f)) * _2429);
    _2642 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_2624 * _2429)
                : ((((_2623 * 0.0702f) + (_2624 * 0.91636f)) + (_2625 * 0.01345f)) * _2429);
    _2643 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_2625 * _2429)
                : ((((_2623 * 0.02062f) + (_2624 * 0.10958f)) + (_2625 * 0.8698f)) * _2429);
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
          float3(_2641, _2642, _2643), DawnDuskFactor(_sunDirection.y));
      _2641 = _rndx_dd_direct.x;
      _2642 = _rndx_dd_direct.y;
      _2643 = _rndx_dd_direct.z;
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
      bool _rndx_purkinje_is_moon = !_2333 && (_sunDirection.y <= _moonDirection.y);
      float3 _rndx_purkinje_light = ApplyPurkinjeShift(
          float3(_2641, _2642, _2643), _sunDirection.y, _rndx_purkinje_is_moon);
      _2641 = _rndx_purkinje_light.x;
      _2642 = _rndx_purkinje_light.y;
      _2643 = _rndx_purkinje_light.z;
    }
    // RenoDX: <<< [Patch: PurkinjeDirectLight]
    _2645 = _lightingParams.x;
    _2646 = float(_2294.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _2647 = float(_2294.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _2648 = float(_2294.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    if (!(_342) || !(or(((uint)_113 < (uint)20), (_113 == 107)))) {
      _2656 = (_113 == 20);
    } else {
      _2656 = true;
    }
    if (_113 == 19) {
      _2665 = true;
      _2668 = _2665;
      _2669 = (_113 == 106);
    } else {
      _2659 = (_113 == 107);
      if (!or((_203 == 26), or(_1454, (_113 == 28)))) {
        _2665 = _2659;
        _2668 = _2665;
        _2669 = (_113 == 106);
      } else {
        _2668 = _2659;
        _2669 = true;
      }
    }
    _2670 = float(_2328);
    _2671 = float(_2329);
    _2672 = float(_2330);
    if (_113 == 97) {
      _2683 = ((int)((uint)((uint)((int)(min16uint)((int)(((int)(((uint16_t)(__3__36__0__0__g_sceneDecalMask.Load(int3(_95, _97, 0)))).x)) & 2)))) >> 1) + (int)(97));
    } else {
      _2683 = _113;
    }
    _2686 = (_2683 == 40);
    _2690 = float(saturate(_201));
    _2691 = _2690 * _2690;
    _2692 = _2691 * _2691;
    _2693 = _2692 * _2692;
    _2695 = _bufferSizeAndInvSize.z;
    _2696 = _bufferSizeAndInvSize.w;
    _2704 = ((_2693 * _2693) * select(or(or(_307, or(_2668, _2669)), _2686), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_2695 * _100), (_2696 * _101)), 0.0f))).y);
    _2709 = _2670 - (_2704 * _2670);
    _2710 = (_2704 * (1.0f - _2671)) + _2671;
    _2711 = _2672 - (_2704 * _2672);
    _2713 = rsqrt(dot(float3(_2709, _2710, _2711), float3(_2709, _2710, _2711)));  // [sem: invLength]
    _2714 = _2709 * _2713;
    _2715 = _2710 * _2713;
    _2716 = _2711 * _2713;
    bool __branch_chain_2682;
    if (_2333) {
      __branch_chain_2682 = true;
    } else {
      _2719 = _moonDirection.y;
      if (_2332 > _2719) {
        __branch_chain_2682 = true;
      } else {
        __branch_chain_2682 = false;
      }
    }
    if (__branch_chain_2682) {
      _2722 = _sunDirection.x;
      _2723 = _sunDirection.z;
      _2728 = _2722;
      _2729 = _2332;
      _2730 = _2723;
    } else {
      _2725 = _moonDirection.x;
      _2726 = _moonDirection.z;
      _2728 = _2725;
      _2729 = _2719;
      _2730 = _2726;
    }
    _2731 = _2641 * _2645;
    _2732 = _2642 * _2645;
    _2733 = _2643 * _2645;
    _2734 = _2728 - _464;
    _2735 = _2729 - _466;
    _2736 = _2730 - _468;
    _2738 = rsqrt(dot(float3(_2734, _2735, _2736), float3(_2734, _2735, _2736)));  // [sem: invLength]
    _2739 = _2738 * _2734;
    _2740 = _2738 * _2735;
    _2741 = _2738 * _2736;
    _2742 = dot(float3(_2670, _2671, _2672), float3(_2728, _2729, _2730));
    _2743 = dot(float3(_2714, _2715, _2716), float3(_2728, _2729, _2730));
    _2745 = saturate(dot(float3(_2714, _2715, _2716), float3(_465, _467, _469)));  // [sem: expr_sat]
    _2747 = saturate(dot(float3(_2714, _2715, _2716), float3(_2739, _2740, _2741)));  // [sem: expr_sat]
    _2750 = saturate(dot(float3(_2728, _2729, _2730), float3(_2739, _2740, _2741)));  // [sem: expr_sat]
    _2752 = float(max(0.010002136h, _2288));
    _2753 = saturate(_2742);  // [sem: _2742_sat]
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
    float _rndx_spec_rough = _2752;
    if (SPECULAR_AA > 0.0f) {
      _rndx_spec_rough = NDFFilterRoughnessCS(float3(_2714, _2715, _2716), _2752, SPECULAR_AA);
    }
    _2754 = _rndx_spec_rough * _rndx_spec_rough;
    // RenoDX: <<< [Patch: MaterialSpecularAA]
    _2755 = _2754 * _2754;
    _2756 = 1.0f - _2755;
    _2757 = 1.0f - _2750;
    _2758 = _2757 * _2757;
    _2761 = ((_2758 * _2758) * _2757) + _2750;
    _2762 = 1.0f - _2753;
    _2763 = _2762 * _2762;
    _2768 = 1.0f - _2745;
    _2769 = _2768 * _2768;
    // [sem: expr_sat]
    // RenoDX: >>> [Patch: MaterialDiffuseBRDF] [Version: 1.16.00]
    // Description: Replaces the vanilla direct-light diffuse scalar with the RenoDX diffuse BRDF
    //              when a non-default diffuse model is selected. The vanilla expression is a
    //              Lambert term with a fitted multi-scatter/retro-reflection correction; the
    //              replacement is an energy-conserving rough-diffuse model that additionally
    //              depends on the light-view angle, which keeps rough dielectrics from losing
    //              energy at grazing angles. With DIFFUSE_BRDF_MODE below 1 the else branch runs
    //              the vanilla expression unchanged.
    if (DIFFUSE_BRDF_MODE >= 1.0f) {
      float _eon_LdotV = dot(float3(_2728, _2729, _2730), float3(_465, _467, _469));
      _2797 = _2753 * EON_DiffuseScalar(_2753, _2745, _eon_LdotV, _2752);
    } else {
      _2797 = saturate((_2753 * 0.31830987f) * ((((((1.0f - ((_2763 * _2763) * (_2762 * 0.75f))) * (1.0f - ((_2769 * _2769) * (_2768 * 0.75f)))) - _2761) * saturate((_2756 * 2.2f) + -0.5f)) + _2761) + ((exp2(-0.0f - (max(((_2756 * 73.2f) + -21.2f), 8.9f) * sqrt(_2747))) * _2750) * ((((_2756 * 34.5f) + -59.0f) * _2756) + 24.5f))));
    }
    // RenoDX: <<< [Patch: MaterialDiffuseBRDF]
    _2798 = _2683 & 126;
    bool __branch_chain_2727;
    if (or((_2683 == 98), (_2798 == 96))) {
      _2809 = true;
      __branch_chain_2727 = true;
    } else {
      if ((uint)((int)(_2683) + (int)(-105)) < (uint)2) {
        _2809 = _181;
        __branch_chain_2727 = true;
      } else {
        if (!((uint)((int)(_2683) + (int)(-11)) < (uint)9)) {
          _2809 = false;
          __branch_chain_2727 = true;
        } else {
          __branch_chain_2727 = false;
        }
      }
    }
    if (__branch_chain_2727) {
      if (or((_2683 == 65), or((_2683 == 107), _2809))) {
        _2817 = 0.0f;
      } else {
        _2817 = float(_2287);
      }
    } else {
      _2817 = 0.0f;
    }
    _2819 = ((_2683 & 123) == 51);
    _2820 = float(_2289);
    _2821 = float(_2290);
    _2822 = float(_2291);
    if (_2819) {
      _2829 = saturate(((_2821 + _2820) + _2822) * 1.2f);  // [sem: expr_sat]
    } else {
      _2829 = 1.0f;  // [sem: expr_sat]
    }
    _2835 = (0.7f / min(max(max(max(_2820, _2821), _2822), 0.01f), 0.7f)) * _2829;
    _2845 = (((_2835 * _2820) + -0.04f) * _2817) + 0.04f;
    _2846 = (((_2835 * _2821) + -0.04f) * _2817) + 0.04f;
    _2847 = (((_2835 * _2822) + -0.04f) * _2817) + 0.04f;
    _2848 = float(_2288);
    _2849 = (_2798 == 64);
    _2852 = ((((int)(uint)(_2849)) & _1975) == 0);
    if (_2852) {
      _2864 = saturate(exp2((_2848 * _2848) * (_117 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _2854 = _cavityParams.z;
      _2864 = select((_2854 > 0.0f), 0.0f, 1.0f);  // [sem: expr_sat]
    }
    _2865 = select(_1994, 1.0f, _2864);
    if (_2849) {
      _2871 = (_2865 * _2845);
      _2872 = (_2865 * _2846);
      _2873 = (_2865 * _2847);
    } else {
      _2871 = _2845;
      _2872 = _2846;
      _2873 = _2847;
    }
    _2876 = saturate(1.0f - saturate(dot(float3(_465, _467, _469), float3(_2739, _2740, _2741))));  // [sem: expr_sat]
    _2877 = _2876 * _2876;
    _2879 = (_2877 * _2877) * _2876;
    _2882 = _2879 * saturate(_2872 * 50.0f);
    _2883 = 1.0f - _2879;
    if (!_307) {
      _2891 = saturate(_2743);  // [sem: _2743_sat]
      _2892 = 1.0f - _2754;
      _2904 = (((_2755 * _2747) - _2747) * _2747) + 1.0f;
      _2908 = (_2755 / ((_2904 * _2904) * 3.1415927f)) * (0.5f / ((((_2892 * _2745) + _2754) * _2743) + (((_2892 * _2743) + _2754) * _2745)));
      _2922 = ((_2891 * _2646) * max((_2908 * ((_2883 * _2871) + _2882)), 0.0f));
      _2923 = ((_2891 * _2647) * max((_2908 * ((_2883 * _2872) + _2882)), 0.0f));
      _2924 = ((_2891 * _2648) * max((_2908 * ((_2883 * _2873) + _2882)), 0.0f));
    } else {
      _2922 = 0.0f;
      _2923 = 0.0f;
      _2924 = 0.0f;
    }
    // RenoDX: >>> [Patch: MaterialDiffraction] [Version: 1.16.00]
    // Description: Adds a wavelength-dependent tint and speckle to specular highlights on
    //              materials with a metal/specular weight, approximating the iridescence of
    //              finely structured surfaces that a single-lobe GGX cannot produce; the effect
    //              is blended by the material weight so dielectrics are unaffected. Gated by
    //              DIFFRACTION; at 0 the branch does not execute and the specular RGB is
    //              untouched.
    if (DIFFRACTION > 0.0f && _2817 > 0.0f) {
      float3 _rndx_dShift = DiffractionShiftAndSpeckleCS(
          _2747, _2745, _rndx_spec_rough,
          float2(_105, _106), _117,
          float3(_2739, _2740, _2741),
          float3(_2714, _2715, _2716),
          float3(_2820, _2821, _2822));
      float3 _rndx_dMod = lerp(1.0f, _rndx_dShift, DIFFRACTION * _2817);
      _2922 *= _rndx_dMod.x;
      _2923 *= _rndx_dMod.y;
      _2924 *= _rndx_dMod.z;
    }
    // RenoDX: <<< [Patch: MaterialDiffraction]
    // RenoDX: >>> [Patch: MaterialSmoothTerminator] [Version: 1.16.00]
    // Description: Softens the geometric shadow terminator after this branch has resolved its diffuse
    //              scalar and specular RGB. The factor is derived from the matched N.L, V.H, and N.H
    //              roles and multiplies all four resolved outputs at their shared post-branch boundary.
    //              The entire mutation is inside the SMOOTH_TERMINATOR gate; at 0 no output is written.
    if (SMOOTH_TERMINATOR > 0.0f) {
      float _rndx_c2 = CallistoSmoothTerminator(_2753, _2750, _2747, SMOOTH_TERMINATOR, 0.5f);
      _2797 *= _rndx_c2;
      _2922 *= _rndx_c2;
      _2923 *= _rndx_c2;
      _2924 *= _rndx_c2;
    }
    // RenoDX: <<< [Patch: MaterialSmoothTerminator]
    // RenoDX: >>> [Patch: FoliageTransmission] [Version: 1.16.00]
    // Description: Vanilla shades foliage stencil materials (stencil ids 12..18) with an opaque
    //              diffuse lobe, so leaves lit from behind go black instead of glowing. This block
    //              adds a back-lit transmission term for those materials during direct diffuse
    //              lighting: the _rndx_foliageTrans* accumulators declared here hold the light that
    //              the helper reports passing through the leaf, which is added into the direct
    //              diffuse output at the [Patch: FoliageTransmission] add-back block below, plus a
    //              replacement scale for the front-facing diffuse lobe so total energy stays
    //              bounded. When the helper reports no scale, a wrapped-diffuse fallback derived
    //              from the raw N.L is used instead. Gated by FOLIAGE_TRANSMISSION; at 0 the
    //              transmission accumulators stay zero and the vanilla diffuse term is untouched.
    if (FOLIAGE_TRANSMISSION > 0.0f && ((uint)(_113 - 12) < 7u)) {
      FoliageTransmissionResult _rndx_ftResult = FoliageTransmission(
          float3(_465, _467, _469),
          float3(_2728, _2729, _2730),
          float3(_2670, _2671, _2672),
          _2742,
          float3(_2820, _2821, _2822),
          float3(_2646, _2647, _2648),
          float3(_2731, _2732, _2733),
          FOLIAGE_TRANSMISSION_THICKNESS);

      _rndx_foliageTransR = _rndx_ftResult.transmission.x;
      _rndx_foliageTransG = _rndx_ftResult.transmission.y;
      _rndx_foliageTransB = _rndx_ftResult.transmission.z;

      if (_rndx_ftResult.diffuseScale > 0.0f) {
        _2797 *= _rndx_ftResult.diffuseScale;
      } else {
        float _rndx_wrap = 0.25f * (1.0f - FOLIAGE_TRANSMISSION_THICKNESS);
        _2797 = max(0.0f, (_2742 + _rndx_wrap) / (1.0f + _rndx_wrap)) * 0.31830987334251404f * 0.75f;
      }
    }
    // RenoDX: <<< [Patch: FoliageTransmission]
    if (or(_2656, (_2798 == 6))) {
      _2933 = ((max(0.0f, (0.3f - _2742)) * 0.23190688f) + _2797);
    } else {
      _2933 = _2797;
    }
    if (_2686) {
      _2940 = max(0.0f, (0.3f - _2742)) * 0.23190688f;
      _2948 = ((_2940 + _2933) * _2646);
      _2949 = ((_2940 + _2933) * _2647);
      _2950 = ((_2940 + _2933) * _2648);
    } else {
      _2948 = (_2646 * _2933);
      _2949 = (_2647 * _2933);
      _2950 = (_2648 * _2933);
    }
    _2954 = (_2948 * _2731) + (_1261 * _1203);
    _2955 = (_2949 * _2732) + (_1262 * _1203);
    _2956 = (_2950 * _2733) + (_1263 * _1203);
    // RenoDX: >>> [Patch: FoliageTransmission] [Version: 1.16.00]
    // Description: Adds the gated foliage transmission accumulated above to the three clean-decompile direct-diffuse outputs after all native component equations have completed. With the feature disabled the accumulators are zero, so this insertion is exactly neutral.
    _2954 += _rndx_foliageTransR;
    _2955 += _rndx_foliageTransG;
    _2956 += _rndx_foliageTransB;
    // RenoDX: <<< [Patch: FoliageTransmission]
    _2958 = _frameNumber.x;
    _2959 = (uint)((uint)(_2958)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_2959)) + (uint)((uint)(_95)))) | (int)((int)((uint)((uint)(_2959)) + (uint)((uint)(_97))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_95) >> 5), ((int)(_97) >> 5))] = float4((half)(half(_2954)), (half)(half(_2955)), (half)(half(_2956)), 1.0f);
    }
    _2974 = ((uint)(_2683 & 24) > (uint)23);
    if (_2852) {
      _2991 = saturate(exp2((_2848 * _2848) * (_117 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _2981 = _cavityParams.z;
      _2991 = select((_2981 > 0.0f), select(_182, 0.0f, _454), 1.0f);  // [sem: expr_sat]
    }
    _2993 = _cavityParams.x;
    _2998 = _underwaterLightExtinction;
    if (!(_2998 == 0.0f)) {
      _3002 = _atmosphereSeaBaseline;
      _3004 = _viewPos.y;
      _3005 = _underwaterExtinctionStartDepth;
      _3008 = _underwaterExtinctionEndDepth;
      _3014 = (-0.0f - saturate(((_3002 - _3005) - _3004) / (_3008 - _3005)));
    } else {
      _3014 = -0.0f;
    }
    _3016 = _underwatertExtinctionScale.x;
    _3020 = _exposure0.x;
    _3022 = _inverseExposureBoostMax;
    _3026 = exp2((((_3014 * _2998) * _3016) / min(_3022, max(1.0f, _3020))) * 1.442695f);
    _3042 = select(_2849, 1.0f, (select((_2993 == 0.0f), 1.0f, _2991) * select(and(_181, _2974), (1.0f - _454), 1.0f)));
    _3046 = min(60000.0f, ((((((_2008.x * _2001) + _2008.y) * _1953) * _2019) - min(0.0f, (-0.0f - ((_2731 * _2922) * _3026)))) * _3042));
    _3047 = min(60000.0f, ((((((_2008.x * _2002) + _2008.y) * _1954) * _2019) - min(0.0f, (-0.0f - ((_2732 * _2923) * _3026)))) * _3042));
    _3048 = min(60000.0f, ((((((_2008.x * _2003) + _2008.y) * _1955) * _2019) - min(0.0f, (-0.0f - ((_2733 * _2924) * _3026)))) * _3042));
    _3050 = _renderParams.x;
    _3051 = 1.0f - _3050;
    _3061 = float(half((_3050 * _2820) + _3051));
    _3062 = float(half((_3050 * _2821) + _3051));
    _3063 = float(half((_3050 * _2822) + _3051));
    if (_2819) {
      _3070 = saturate(((_3061 + _3062) + _3063) * 1.2f);  // [sem: expr_sat]
    } else {
      _3070 = 1.0f;  // [sem: expr_sat]
    }
    _3071 = float(_2287);
    _3077 = (0.7f / min(max(max(max(_3061, _3062), _3063), 0.01f), 0.7f)) * _3070;
    _3084 = ((_3077 * _3061) + -0.04f) * _3071;
    _3085 = ((_3077 * _3062) + -0.04f) * _3071;
    _3086 = ((_3077 * _3063) + -0.04f) * _3071;
    _3087 = _3084 + 0.04f;
    _3088 = _3085 + 0.04f;
    _3089 = _3086 + 0.04f;
    _3093 = (_3087 * _2008.x) + _2008.y;
    _3094 = (_3088 * _2008.x) + _2008.y;
    _3095 = (_3089 * _2008.x) + _2008.y;
    _3097 = (1.0f - _2008.y) - _2008.x;
    _3104 = ((0.96f - _3084) * 0.04761905f) + _3087;
    _3105 = ((0.96f - _3085) * 0.04761905f) + _3088;
    _3106 = ((0.96f - _3086) * 0.04761905f) + _3089;
    _3123 = saturate(1.0f - _2292);  // [sem: expr_sat]
    _3124 = (((_3093 * _3104) / (1.0f - (_3104 * _3097))) * _3097) * _3123;
    _3125 = (((_3094 * _3105) / (1.0f - (_3105 * _3097))) * _3097) * _3123;
    _3126 = (((_3095 * _3106) / (1.0f - (_3106 * _3097))) * _3097) * _3123;
    _3137 = float(1.0h - _2287);
    _3147 = half(((_3061 * _3137) * saturate((1.0f - _3124) - _3093)) + _3124);
    _3148 = half(((_3062 * _3137) * saturate((1.0f - _3125) - _3094)) + _3125);
    _3149 = half(((_3063 * _3137) * saturate((1.0f - _3126) - _3095)) + _3126);
    _3154 = ((__3__36__0__0__g_caustic.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_105, _106), 0.0f)).x) * 0.31830987f;
    _3162 = _renderParams2.x;
    if (and(_2849, (_3162 == 0.0f))) {
      _3176 = true;
      _3177 = (half)(exp2((half)((half)(log2(_3147)) * 0.5h)));
      _3178 = (half)(exp2((half)((half)(log2(_3148)) * 0.5h)));
      _3179 = (half)(exp2((half)((half)(log2(_3149)) * 0.5h)));
    } else {
      _3176 = false;
      _3177 = _3147;
      _3178 = _3148;
      _3179 = _3149;
    }
    _3180 = float(_3177);
    _3181 = float(_3178);
    _3182 = float(_3179);
    _3183 = _3180 * ((_3154 * _2641) + _2954);
    _3184 = _3181 * ((_3154 * _2642) + _2955);
    _3185 = _3182 * ((_3154 * _2643) + _2956);
    _3195 = (_3183 * select(_3176, _3180, 1.0f)) + (_3046 * _3071);
    _3196 = (_3184 * select(_3176, _3181, 1.0f)) + (_3047 * _3071);
    _3197 = (_3185 * select(_3176, _3182, 1.0f)) + (_3048 * _3071);
    if (!_138) {
      _3199 = QuadReadLaneAt(_3195, 0);
      _3200 = QuadReadLaneAt(_3196, 0);
      _3201 = QuadReadLaneAt(_3197, 0);
      _3202 = QuadReadLaneAt(_3195, 1);
      _3203 = QuadReadLaneAt(_3196, 1);
      _3204 = QuadReadLaneAt(_3197, 1);
      _3208 = QuadReadLaneAt(_3195, 2);
      _3209 = QuadReadLaneAt(_3196, 2);
      _3210 = QuadReadLaneAt(_3197, 2);
      _3214 = QuadReadLaneAt(_3195, 3);
      _3215 = QuadReadLaneAt(_3196, 3);
      _3216 = QuadReadLaneAt(_3197, 3);
      _3224 = ((((_3202 + _3199) + _3208) + _3214) * 0.25f);
      _3225 = ((((_3203 + _3200) + _3209) + _3215) * 0.25f);
      _3226 = ((((_3204 + _3201) + _3210) + _3216) * 0.25f);
    } else {
      _3224 = _3195;
      _3225 = _3196;
      _3226 = _3197;
    }
    _3229 = ((((int)(_95) | (int)(_97)) & 1) == 0);
    [branch]
    if (_3229) {
      _3231 = dot(float3(_3224, _3225, _3226), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_95) >> 1), ((int)(_97) >> 1))] = float4(min(60000.0f, _3224), min(60000.0f, _3225), min(60000.0f, _3226), min(60000.0f, select((_1065 != 0), (-0.0f - _3231), _3231)));
    }
    if (!_138) {
      _3244 = QuadReadLaneAt(_3046, 0);
      _3245 = QuadReadLaneAt(_3047, 0);
      _3246 = QuadReadLaneAt(_3048, 0);
      _3247 = QuadReadLaneAt(_3046, 1);
      _3248 = QuadReadLaneAt(_3047, 1);
      _3249 = QuadReadLaneAt(_3048, 1);
      _3253 = QuadReadLaneAt(_3046, 2);
      _3254 = QuadReadLaneAt(_3047, 2);
      _3255 = QuadReadLaneAt(_3048, 2);
      _3259 = QuadReadLaneAt(_3046, 3);
      _3260 = QuadReadLaneAt(_3047, 3);
      _3261 = QuadReadLaneAt(_3048, 3);
      _3269 = ((((_3247 + _3244) + _3253) + _3259) * 0.25f);
      _3270 = ((((_3248 + _3245) + _3254) + _3260) * 0.25f);
      _3271 = ((((_3249 + _3246) + _3255) + _3261) * 0.25f);
    } else {
      _3269 = _3046;
      _3270 = _3047;
      _3271 = _3048;
    }
    _3286 = _isPhotosensitiveMode_isAllolwBlood;
    _3291 = _exposure0.y;
    _3294 = (min(_3291, 20.0f) * 0.04f) * select(((_3286 & 2) != 0), 0.02f, 1.0f);
    _3295 = _3294 * 0.25f;
    _3302 = max(min(60000.0f, (_3295 * (pow(_3269, 1.25f)))), 1e-05f);
    _3303 = max(min(60000.0f, (_3295 * (pow(_3270, 1.25f)))), 1e-05f);
    _3304 = max(min(60000.0f, (_3295 * (pow(_3271, 1.25f)))), 1e-05f);
    _3310 = (max(max(_3302, _3303), _3304) + min(min(_3302, _3303), _3304)) * 0.5f;
    _3314 = min(_3310, 100.0f);
    _3318 = (float)((int)(_95));
    _3319 = (float)((int)(_97));
    _3323 = _bufferSizeAndInvSize.z;
    _3324 = _bufferSizeAndInvSize.w;
    _3326 = _glareSourceSpecularSize.x;
    _3327 = _glareSourceSpecularSize.y;
    _3328 = (float)((uint)((uint)(_3326)));
    _3329 = (float)((uint)((uint)(_3327)));
    _3330 = _3328 * _3323;
    _3332 = _3329 * _3324;
    _3336 = (int)(floor(_3330 * (_3318 + 1.0f)));
    _3337 = (int)(floor(_3332 * (_3319 + 1.0f)));
    if (_3229) {
      [branch]
      if (and((_3337 != ((int)(floor(_3332 * (_3319 + -1.0f))))), (_3336 != ((int)(floor(_3330 * (_3318 + -1.0f))))))) {
        _3357 = ((((float)((int)(_3336))) + 0.5f) / _3328) + _549;
        _3358 = ((((float)((int)(_3337))) + 0.5f) / _3329) - _550;
        _3360 = _glareSourceSpecularHistoryWeight;
        _3370 = select(or(or((_3357 < 0.0f), (_3357 > 1.0f)), or((_3358 < 0.0f), (_3358 > 1.0f))), 1.0f, saturate(max(_3360, max(_1246, saturate(1.0f - (saturate(_1099) * 2.0f))))));
        _3372 = __3__36__0__0__g_glareManyLightsSpecular.Load(int3(_3336, _3337, 0));  // [sem: _3__36__0__0__g_glareManyLightsSpecular_load]
        _3382 = max(min(60000.0f, (_3372.x * _3294)), 1e-05f);
        _3383 = max(min(60000.0f, (_3372.y * _3294)), 1e-05f);
        _3384 = max(min(60000.0f, (_3372.z * _3294)), 1e-05f);
        _3390 = (max(max(_3382, _3383), _3384) + min(min(_3382, _3383), _3384)) * 0.5f;
        _3394 = min(_3390, 100.0f);
        _3401 = min(60000.0f, ((_3394 * (_3382 / _3390)) + (_3314 * (_3302 / _3310))));
        _3402 = min(60000.0f, ((_3394 * (_3383 / _3390)) + (_3314 * (_3303 / _3310))));
        _3403 = min(60000.0f, ((_3394 * (_3384 / _3390)) + (_3314 * (_3304 / _3310))));
        [branch]
        if (_3370 < 1.0f) {
          // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod]
          _3408 = __3__36__0__0__g_glareSourceSpecularPrev.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3357, _3358), 0.0f);
          _3415 = min(0.0f, (-0.0f - _3408.x));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _3416 = min(0.0f, (-0.0f - _3408.y));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _3417 = min(0.0f, (-0.0f - _3408.z));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _3428 = (((_3415 + _3401) * _3370) - _3415);
          _3429 = (((_3416 + _3402) * _3370) - _3416);
          _3430 = (((_3417 + _3403) * _3370) - _3417);
        } else {
          _3428 = _3401;
          _3429 = _3402;
          _3430 = _3403;
        }
        __3__38__0__1__g_glareSourceSpecularUAV[int2(_3336, _3337)] = float3(_3428, _3429, _3430);
      }
    }
    if (_2974) {
      _3442 = and((_2287 == 0.0h), and(and((_3177 < 0.010002136h), (_3178 < 0.010002136h)), (_3179 < 0.010002136h)));
    } else {
      _3442 = false;
    }
    _3443 = (_2683 == 96);
    bool __defer_3441_3451 = false;
    if ((or(_2974, or(_3443, _2849))) || ((!(or(_2974, or(_3443, _2849)))) && (and((_117 <= 10.0f), ((uint)((int)(_2683) + (int)(-97)) < (uint)2))))) {
      __defer_3441_3451 = true;
    } else {
      _3483 = (_3183 + _3046);
      _3484 = (_3184 + _3047);
      _3485 = (_3185 + _3048);
    }
    if (__defer_3441_3451) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_95, _97)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3046)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3047)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3048)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _1967)))))));
      _3470 = _enableSpecularBlur;
      if (or(_3443, or(_2849, (_3470 != 0)))) {
        _3483 = (_3183 + _3046);
        _3484 = (_3184 + _3047);
        _3485 = (_3185 + _3048);
      } else {
        _3483 = _3183;
        _3484 = _3184;
        _3485 = _3185;
      }
    }
    _3486 = min(60000.0f, _3483);
    _3487 = min(60000.0f, _3484);
    _3488 = min(60000.0f, _3485);
    if (!_122) {
      [branch]
      if (_3442) {
        _3493 = __3__38__0__1__g_sceneColorUAV[int2(_95, _97)].x;
        _3494 = __3__38__0__1__g_sceneColorUAV[int2(_95, _97)].y;
        _3495 = __3__38__0__1__g_sceneColorUAV[int2(_95, _97)].z;
        _3500 = (_3493 + _3486);
        _3501 = (_3494 + _3487);
        _3502 = (_3495 + _3488);
      } else {
        _3500 = _3486;
        _3501 = _3487;
        _3502 = _3488;
      }
      _3504 = _renderParams.y;
      if (!(_3504 == 0.0f)) {
        _3508 = _exposure3.w;
        _3511 = dot(float3(_3500, _3501, _3502), float3(0.212671f, 0.71516f, 0.072169f));
        _3512 = min((max(0.01f, _3508) * 4096.0f), _3511);
        _3516 = max(1e-09f, _3511);
        _3521 = ((_3512 * _3500) / _3516);
        _3522 = ((_3512 * _3501) / _3516);
        _3523 = ((_3512 * _3502) / _3516);
      } else {
        _3521 = _3500;
        _3522 = _3501;
        _3523 = _3502;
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
        _3521 *= _rndx_ao;
        _3522 *= _rndx_ao;
        _3523 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_95, _97)] = float4(_3521, _3522, _3523, 1.0f);
    }
  }
}
