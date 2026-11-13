// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Imports the shared options and helpers used by this shader's RenoDX patches. This dependency-only prefix adds no native executable statement; removing it restores the native shader body byte-for-byte.
#include "../shared.h"
#include "diffuse_brdf.hlsli"
#include "foliage_common.hlsli"
#include "purkinje_common.hlsli"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

Texture2D<float4> __3__36__0__0__g_puddleMask : register(t144, space36);

Texture2D<float4> __3__36__0__0__g_climateSandTex : register(t153, space36);

Texture2D<uint16_t> __3__36__0__0__g_sceneDecalMask : register(t154, space36);

Texture2D<float2> __3__36__0__0__g_texNetDensity : register(t43, space36);

Texture3D<float> __3__36__0__0__g_texCloudVolumeShadow : register(t212, space36);

Texture2D<float4> __3__36__0__0__g_specularResult : register(t193, space36);

Texture2D<float2> __3__36__0__0__g_iblBrdfLookup : register(t175, space36);

Texture2D<uint2> __3__36__0__0__g_stencilPrev : register(t76, space36);

Texture2D<half4> __3__36__0__0__g_sceneDiffuse : register(t77, space36);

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

Texture2D<float> __3__36__0__0__g_depth : register(t65, space36);

Texture2D<uint> __3__36__0__0__g_depthOpaque : register(t85, space36);

Texture2D<uint> __3__36__0__0__g_depthOpaquePrev : register(t86, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t67, space36);

Texture2D<float4> __3__36__0__0__g_manyLightsMoments : register(t23, space36);

Texture2D<float> __3__36__0__0__g_specularRayHitDistance : register(t87, space36);

Texture2D<float> __3__36__0__0__g_caustic : register(t88, space36);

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
  float _1279;
  half _1305;
  bool _1318;
  half _1325;
  float _1343;
  float _1444;
  float _1461;
  float _1465;
  float _1486;
  float _1592;
  bool _1593;
  float _1594;
  float _1609;
  float _1618;
  float _1635;
  float _1748;
  int _1749;
  int _1750;
  float _1751;
  float _1752;
  float _1753;
  float _1754;
  float _1895;
  float _1896;
  float _1897;
  float _1898;
  float _1968;
  float _1978;
  float _1979;
  float _1980;
  bool _2055;
  bool _2056;
  float _2094;
  float _2095;
  float _2096;
  float _2097;
  float _2163;
  float _2166;
  float _2167;
  float _2168;
  float _2169;
  float _2204;
  float _2205;
  float _2206;
  float _2221;
  float _2222;
  float _2223;
  float _2224;
  float _2253;
  float _2254;
  float _2255;
  float _2256;
  float _2257;
  half _2264;
  half _2265;
  half _2266;
  half _2267;
  half _2268;
  float _2269;
  half _2305;
  half _2306;
  half _2307;
  float _2322;
  float _2323;
  float _2324;
  float _2348;
  float _2382;
  float _2406;
  float _2471;
  float _2568;
  float _2569;
  float _2570;
  bool _2633;
  bool _2642;
  bool _2645;
  bool _2646;
  int _2660;
  float _2705;
  float _2706;
  float _2707;
  bool _2786;
  float _2794;
  float _2805;
  float _2840;
  float _2847;
  float _2848;
  float _2849;
  float _2898;
  float _2899;
  float _2900;
  float _2909;
  float _2924;
  float _2925;
  float _2926;
  float _2967;
  float _2990;
  float _3046;
  bool _3152;
  half _3153;
  half _3154;
  half _3155;
  float _3200;
  float _3201;
  float _3202;
  float _3245;
  float _3246;
  float _3247;
  float _3404;
  float _3405;
  float _3406;
  bool _3418;
  float _3459;
  float _3460;
  float _3461;
  float _3476;
  float _3477;
  float _3478;
  float _3497;
  float _3498;
  float _3499;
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
  float _1270;
  float _1271;
  float _1272;
  float _1280;
  float _1286;
  float _1296;
  float _1297;
  float _1298;
  float _1300;
  float _1306;
  float _1326;
  float _1327;
  float _1331;
  float _1346;
  float _1347;
  float _1349;
  float _1350;
  float _1351;
  float _1353;
  float _1354;
  float _1355;
  float _1357;
  float _1358;
  float _1359;
  float _1361;
  float _1362;
  float _1363;
  float _1365;
  float _1369;
  float _1373;
  float _1375;
  float _1383;
  float _1384;
  float _1385;
  float _1386;
  float _1387;
  float _1388;
  float _1389;
  float _1396;
  float _1400;
  float _1401;
  float _1402;
  float _1403;
  float _1404;
  float _1406;
  float _1409;
  float _1435;
  float _1446;
  float _1452;
  bool _1453;
  float _1467;
  float _1471;
  float _1475;
  float _1487;
  float _1488;
  float _1501;
  float _1502;
  float _1503;
  float _1504;
  float _1521;
  float _1522;
  float _1523;
  float _1524;
  float _1544;
  float _1560;
  float _1562;
  float _1578;
  float _1595;
  float _1596;
  float _1614;
  float _1628;
  float _1636;
  float _1643;
  float _1644;
  float _1647;
  float _1648;
  int _1651;
  int _1652;
  float _1653;
  float _1654;
  float _1655;
  float _1656;
  float _1657;
  float _1658;
  float _1659;
  float _1660;
  float _1661;
  float _1662;
  float _1665;
  float _1668;
  int4 _1684;
  int _1691;
  float _1720;
  float _1721;
  float _1722;
  float _1723;
  uint _1755;
  half4 _1757;
  uint _1770;
  half4 _1771;
  half4 _1788;
  half4 _1805;
  float _1834;
  float _1836;
  float _1838;
  float _1840;
  float _1841;
  float _1850;
  float _1853;
  float _1854;
  float _1856;
  float _1863;
  float _1901;
  float _1903;
  float _1906;
  float _1907;
  float _1908;
  float _1909;
  float _1922;
  float _1932;
  float _1933;
  float _1934;
  float _1944;
  float _1949;
  bool _1950;
  int _1952;
  float _1958;
  float _1970;
  bool _1971;
  float _1972;
  float2 _1985;
  float _1996;
  float _2027;
  float _2029;
  float _2030;
  float _2031;
  float4 _2036;
  int _2060;
  bool _2066;
  int _2069;
  int _2070;
  float _2076;
  float _2077;
  float4 _2088;
  float _2099;
  float _2101;
  float _2104;
  float _2107;
  float _2120;
  float _2121;
  float _2122;
  float _2127;
  int _2129;
  float _2132;
  float _2143;
  float _2161;
  float _2173;
  bool _2174;
  float _2177;
  float _2225;
  float _2226;
  float _2227;
  float _2232;
  float _2235;
  float _2242;
  float _2243;
  half4 _2271;
  uint _2277;
  float _2293;
  float _2294;
  float _2295;
  float _2297;
  float _2309;
  bool _2310;
  float _2313;
  float _2316;
  float _2317;
  float _2319;
  float _2320;
  float _2327;
  float _2331;
  float _2333;
  float _2337;
  float _2339;
  float _2340;
  float _2343;
  float _2350;
  float _2355;
  float _2357;
  float _2365;
  float _2367;
  float _2371;
  float _2373;
  float _2374;
  float _2377;
  float _2384;
  float _2389;
  float _2391;
  float _2397;
  float _2398;
  float _2399;
  float _2400;
  float _2408;
  float _2410;
  float _2411;
  float _2412;
  float _2413;
  float _2415;
  float _2416;
  float _2422;
  float _2427;
  float _2429;
  float _2433;
  float _2441;
  float _2448;
  float2 _2475;
  int _2479;
  float _2492;
  float _2493;
  float _2497;
  float _2499;
  float _2515;
  float _2516;
  float _2517;
  float _2533;
  float _2535;
  float _2541;
  float _2549;
  float _2553;
  float _2556;
  float _2562;
  float _2581;
  float _2582;
  float _2590;
  float _2592;
  float _2599;
  float _2600;
  float _2601;
  float _2602;
  float _2618;
  float _2619;
  float _2620;
  float _2622;
  float _2623;
  float _2624;
  float _2625;
  bool _2636;
  float _2647;
  float _2648;
  float _2649;
  bool _2663;
  float _2667;
  float _2668;
  float _2669;
  float _2670;
  float _2672;
  float _2673;
  float _2681;
  float _2686;
  float _2687;
  float _2688;
  float _2690;
  float _2691;
  float _2692;
  float _2693;
  float _2696;
  float _2699;
  float _2700;
  float _2702;
  float _2703;
  float _2708;
  float _2709;
  float _2710;
  float _2711;
  float _2712;
  float _2713;
  float _2715;
  float _2716;
  float _2717;
  float _2718;
  float _2719;
  float _2720;
  float _2722;
  float _2724;
  float _2727;
  float _2729;
  float _2730;
  float _2731;
  float _2732;
  float _2733;
  float _2734;
  float _2735;
  float _2738;
  float _2739;
  float _2740;
  float _2745;
  float _2746;
  float _2774;
  int _2775;
  bool _2795;
  float _2796;
  float _2797;
  float _2798;
  float _2811;
  float _2821;
  float _2822;
  float _2823;
  float _2824;
  bool _2825;
  bool _2828;
  float _2830;
  float _2841;
  float _2852;
  float _2853;
  float _2855;
  float _2858;
  float _2859;
  float _2867;
  float _2868;
  float _2880;
  float _2884;
  float _2916;
  float _2930;
  float _2931;
  float _2932;
  int _2934;
  uint _2935;
  bool _2950;
  float _2957;
  float _2969;
  float _2974;
  float _2978;
  float _2980;
  float _2981;
  float _2984;
  float _2992;
  float _2996;
  float _2998;
  float _3002;
  float _3018;
  float _3022;
  float _3023;
  float _3024;
  float _3026;
  float _3027;
  float _3037;
  float _3038;
  float _3039;
  float _3047;
  float _3053;
  float _3060;
  float _3061;
  float _3062;
  float _3063;
  float _3064;
  float _3065;
  float _3069;
  float _3070;
  float _3071;
  float _3073;
  float _3080;
  float _3081;
  float _3082;
  float _3099;
  float _3100;
  float _3101;
  float _3102;
  float _3113;
  half _3123;
  half _3124;
  half _3125;
  float _3130;
  float _3138;
  float _3156;
  float _3157;
  float _3158;
  float _3159;
  float _3160;
  float _3161;
  float _3171;
  float _3172;
  float _3173;
  float _3175;
  float _3176;
  float _3177;
  float _3178;
  float _3179;
  float _3180;
  float _3184;
  float _3185;
  float _3186;
  float _3190;
  float _3191;
  float _3192;
  bool _3205;
  float _3207;
  float _3220;
  float _3221;
  float _3222;
  float _3223;
  float _3224;
  float _3225;
  float _3229;
  float _3230;
  float _3231;
  float _3235;
  float _3236;
  float _3237;
  int _3262;
  float _3267;
  float _3270;
  float _3271;
  float _3278;
  float _3279;
  float _3280;
  float _3286;
  float _3290;
  float _3294;
  float _3295;
  float _3299;
  float _3300;
  int _3302;
  int _3303;
  float _3304;
  float _3305;
  float _3306;
  float _3308;
  int _3312;
  int _3313;
  float _3333;
  float _3334;
  float _3336;
  float _3346;
  float3 _3348;
  float _3358;
  float _3359;
  float _3360;
  float _3366;
  float _3370;
  float _3377;
  float _3378;
  float _3379;
  float3 _3384;
  float _3391;
  float _3392;
  float _3393;
  bool _3419;
  int _3446;
  float _3462;
  float _3463;
  float _3464;
  float _3469;
  float _3470;
  float _3471;
  float _3480;
  float _3484;
  float _3487;
  float _3488;
  float _3492;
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
  _122 = ((_108.x < 1e-07f) || (_108.x == 1.0f)) || (_113 == 10);
  _123 = (float)((bool)(_122));
  _124 = QuadReadLaneAt(_123, 0);
  _125 = !(_124 == 0.0f);
  _126 = QuadReadLaneAt(_123, 1);
  _127 = !(_126 == 0.0f);
  _128 = QuadReadLaneAt(_123, 2);
  _129 = !(_128 == 0.0f);
  _130 = QuadReadLaneAt(_123, 3);
  _131 = !(_130 == 0.0f);
  if (!(((_125 && _127) && _129) && _131)) {
    _138 = ((_125 || _127) || _129) || _131;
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
    _308 = _306 || _307;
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
      if (!(((uint)_113 < (uint)21) || (_113 == 107))) {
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
        if ((_113 == 65) || (((_113 == 107) || (_113 == 96)) || _373)) {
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
        if ((_113 == 65) || (((_113 == 107) || (_113 == 96)) || _373)) {
          _381 = 0.0h;
        } else {
          _381 = (half)(select(_308, 0.0f, (half)(half(((float)((uint)((uint)(_140.y & 255)))) * 0.003921569f))));
        }
      }
    }
    if (__defer_351_372) {
      if ((_113 == 65) || (((_113 == 107) || (_113 == 96)) || _373)) {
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
      if ((uint)_113 > (uint)51) {
        if (!(((_111.x & 125) == 105) || ((uint)_113 < (uint)68))) {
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
    _560 = select((((_551 < 0.0f) || (_551 > 1.0f)) || ((_552 < 0.0f) || (_552 > 1.0f))), 1.0f, 0.0f);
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
      if ((uint)_113 > (uint)51) {
        if (!((_113 == 98) || (((_111.x & 125) == 105) || ((uint)_113 < (uint)68)))) {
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
    _686 = ((uint)((int)(_113) + (int)(-97)) < (uint)2) || _352;
    _688 = _548 * _548;
    _690 = (_688 * select(_686, 0.5f, 0.2f)) + 1.0f;
    _693 = (int)(_113) + (int)(-52);
    _694 = ((uint)_693 < (uint)16);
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
      _755 = (_203 == 66) || (_113 == 53);
      _756 = _605 & 127;
      _757 = _605 & 32512;
      _758 = _605 & 8323072;
      _759 = _605 & 2130706432;
      _781 = ((uint)((int)(_756) + (int)(-52)) < (uint)16);
      _783 = ((uint)((uint)(_605)) >> 8) & 127;
      _785 = ((uint)((int)(_783) + (int)(-52)) < (uint)16);
      _787 = ((uint)((uint)(_605)) >> 16) & 127;
      _789 = ((uint)((int)(_787) + (int)(-52)) < (uint)16);
      _791 = ((uint)((uint)(_605)) >> 24) & 127;
      _793 = ((uint)((int)(_791) + (int)(-52)) < (uint)16);
      _806 = (_472 != 0) || _694;
      _815 = (_113 == 6);
      _837 = ((uint)((int)(_113) + (int)(-105)) < (uint)3);
      _895 = (_748 * ((float)((bool)((_755 || ((_756 != 53) && ((_605 & 126) != 66))) && (!((_806 ^ (((_605 & 128) != 0) || _781)) || ((_815 ^ (_756 == 6)) || ((_694 ^ _781) || (_837 ^ ((_756 == 107) || ((uint)((int)(_756) + (int)(-105)) < (uint)2)))))))))));
      _896 = (_749 * ((float)((bool)((_755 || ((_757 != 13568) && ((_605 & 32256) != 16896))) && (!((_806 ^ (((_605 & 32768) != 0) || _785)) || ((_815 ^ (_757 == 1536)) || ((_694 ^ _785) || (_837 ^ (((_605 & 32000) == 26880) || (_757 == 27136)))))))))));
      _897 = (_750 * ((float)((bool)((_755 || ((_758 != 3473408) && ((_605 & 8257536) != 4325376))) && (!((_806 ^ (((_605 & 8388608) != 0) || _789)) || ((_815 ^ (_758 == 393216)) || ((_694 ^ _789) || (_837 ^ (((_605 & 8192000) == 6881280) || (_758 == 6946816)))))))))));
      _898 = (_751 * ((float)((bool)((_755 || ((_759 != 889192448) && ((_605 & 2113929216) != 1107296256))) && (!((_806 ^ (((int)_605 < (int)0) || _793)) || ((_815 ^ (_759 == 100663296)) || ((_694 ^ _793) || (_837 ^ (((_605 & 2097152000) == 1761607680) || (_759 == 1778384896)))))))))));
      _899 = ((int)(uint)((int)(((_759 == 671088640) || ((uint)((int)(_791) + (int)(-12)) < (uint)9)) || (((_758 == 2621440) || ((uint)((int)(_787) + (int)(-12)) < (uint)9)) || (((_756 == 40) || ((uint)((int)(_756) + (int)(-12)) < (uint)9)) || ((_757 == 10240) || ((uint)((int)(_783) + (int)(-12)) < (uint)9)))))));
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
    _1004 = (_113 == 53);
    _1006 = select((_1004 || (_1002 || _686)), 0.01f, 1.0f);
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
    _1270 = float(_458);
    _1271 = float(_459);
    _1272 = float(_460);
    if (_113 == 52) {
      _1279 = saturate(((_1271 + _1270) + _1272) * 1.2f);  // [sem: expr_sat]
    } else {
      _1279 = 1.0f;  // [sem: expr_sat]
    }
    _1280 = float(_456);
    _1286 = (0.7f / min(max(max(max(_1270, _1271), _1272), 0.01f), 0.7f)) * _1279;
    _1296 = (((_1286 * _1270) + -0.04f) * _1280) + 0.04f;
    _1297 = (((_1286 * _1271) + -0.04f) * _1280) + 0.04f;
    _1298 = (((_1286 * _1272) + -0.04f) * _1280) + 0.04f;
    _1300 = select(_428, 1.0f, float(_363.y));
    if (!_428) {
      _1305 = (half)(saturate((half)(1.0h - (half)(_363.x))));  // [sem: _3__36__0__0__g_sceneAO_load_derived]
    } else {
      _1305 = 1.0h;  // [sem: _3__36__0__0__g_sceneAO_load_derived]
    }
    _1306 = float(_1305);
    if (!((_203 == 96) || (_113 == 98))) {
      if ((uint)((int)(_113) + (int)(-105)) < (uint)2) {
        _1318 = _181;
        _1325 = (half)(select(((_113 == 65) || ((_113 == 107) || _1318)), 0.0f, _456));
      } else {
        if (!((uint)((int)(_113) + (int)(-11)) < (uint)9)) {
          _1318 = false;
          _1325 = (half)(select(((_113 == 65) || ((_113 == 107) || _1318)), 0.0f, _456));
        } else {
          _1325 = 0.0h;
        }
      }
    } else {
      _1325 = 0.0h;
    }
    _1326 = float(_457);
    _1327 = max(0.1f, _1326);
    _1331 = (_424 * _424) + (_422 * _422);
    [branch]
    if (_457 < 0.099975586h) {
      _1343 = ((__3__36__0__0__g_specularRayHitDistance.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_105, _106), 0.0f)).x);
    } else {
      _1343 = min(1000.0f, (sqrt(_1331 + (_423 * _423)) * 2.0f));
    }
    _1346 = _nearFarProj.x;
    _1347 = _1346 / (_1343 + _117);
    _1349 = _projToPrevProj[0].x;
    _1350 = _projToPrevProj[1].x;
    _1351 = _projToPrevProj[3].x;
    _1353 = _projToPrevProj[0].y;
    _1354 = _projToPrevProj[1].y;
    _1355 = _projToPrevProj[3].y;
    _1357 = _projToPrevProj[0].z;
    _1358 = _projToPrevProj[1].z;
    _1359 = _projToPrevProj[3].z;
    _1361 = _projToPrevProj[0].w;
    _1362 = _projToPrevProj[1].w;
    _1363 = _projToPrevProj[3].w;
    _1365 = mad(_1353, _385, (_1349 * _383));
    _1369 = mad(_1354, _385, (_1350 * _383));
    _1373 = mad(_1355, _385, (_1351 * _383));
    _1375 = mad(_1359, _1347, _1373) + _1363;
    _1383 = mad(_1359, _108.x, _1373) + _1363;
    _1384 = (mad(_1357, _108.x, _1365) + _1361) / _1383;
    _1385 = (mad(_1358, _108.x, _1369) + _1362) / _1383;
    _1386 = _1384 - _383;
    _1387 = _1385 - _385;
    _1388 = ((mad(_1357, _1347, _1365) + _1361) / _1375) - _1384;
    _1389 = ((mad(_1358, _1347, _1369) + _1362) / _1375) - _1385;
    _1396 = _renderParams.y;
    _1400 = select((_307 || (_204 || (_1396 > 0.0f))), 1.0f, _1300);
    _1401 = _1400 * _338.x;
    _1402 = _1400 * _338.y;
    _1403 = _1400 * _338.z;
    _1404 = float(_1325);
    _1406 = _cavityParams.y;
    _1409 = min(max((_1406 + -1.0f), 0.0f), 2.0f);
    // [sem: expr_sat]
    _1435 = saturate(saturate(1.0f - (((_1404 * _117) / max(0.001f, _471)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_1409 * 0.075f)) + max(0.02f, _1326)) + (saturate(_117 * 0.025f) * 0.1f)) * min(max((_117 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_1404) * 0.75f)));
    if (_113 == 64) {
      _1444 = ((saturate(_117 * 0.25f) * (_1435 + -0.39990234f)) + 0.39990234f);
    } else {
      _1444 = _1435;
    }
    _1446 = (_1409 * 16.0f) + 16.0f;
    _1452 = select((_1409 > 1.0f), 0.0f, saturate((1.0f / _1446) * (_117 - _1446)));
    _1453 = (_113 == 105);
    if (_1453) {
      _1461 = 1.0f;
      _1465 = select((_113 == 65), 0.0f, _1461);
    } else {
      if (!_428) {
        _1461 = select((_113 == 107), 1.0f, ((_1452 + _1444) - (_1452 * _1444)));
        _1465 = select((_113 == 65), 0.0f, _1461);
      } else {
        _1465 = 0.0f;
      }
    }
    _1467 = _lightingParams.y;
    _1471 = saturate(_117 * 0.0625f);  // [sem: expr_sat]
    // [sem: expr_sat]
    _1475 = saturate(1.0f - (select((_1467 == 0.0f), 0.0f, _1465) * _1471)) * saturate(sqrt((_1389 * _1389) + (_1388 * _1388)));
    bool __defer_1464_1483 = false;
    if ((uint)_113 > (uint)51) {
      if (((uint)_113 < (uint)68) && (_1002 || _1004)) {
        __defer_1464_1483 = true;
      } else {
        _1486 = _1327;
      }
    } else {
      if (_1002) {
        __defer_1464_1483 = true;
      } else {
        _1486 = _1327;
      }
    }
    if (__defer_1464_1483) {
      _1486 = max(0.9f, _1327);
    }
    _1487 = _1486 * _1486;
    _1488 = _1487 * _1487;
    _1501 = (((_1488 * _977) - _977) * _977) + 1.0f;
    _1502 = (((_1488 * _1001) - _1001) * _1001) + 1.0f;
    _1503 = (((_1488 * _953) - _953) * _953) + 1.0f;
    _1504 = (((_1488 * _929) - _929) * _929) + 1.0f;
    _1521 = select(_307, 1.0f, saturate((_1488 / (_1501 * _1501)) * _977));
    _1522 = select(_307, 1.0f, saturate((_1488 / (_1502 * _1502)) * _1001));
    _1523 = select(_307, 1.0f, saturate((_1488 / (_1503 * _1503)) * _953));
    _1524 = select(_307, 1.0f, saturate((_1488 / (_1504 * _1504)) * _929));
    _1544 = (((((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1083, _1076, 0))).x) * saturate(_1033)) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_570, _1076, 0))).x) * saturate(_1031))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1083, _571, 0))).x) * saturate(_1035))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_570, _571, 0))).x) * saturate(_1037));
    _1560 = exp2(log2(saturate(max(((1.0f - _1327) * 0.75f), (1.0f - _471)))) * 0.1f);
    _1562 = (_1327 * _1327) + 1.001f;
    _1578 = select(_307, 1.0f, saturate((_1126 * _1126) * exp2(((((_1475 * 40.0f) * ((_1560 + _1562) / (_1562 - _1560))) + 1.0f) * 0.5f) * log2(saturate(_1327 * 1.5f)))));
    if (((uint)((int)(_113) + (int)(-12)) < (uint)9) || ((_113 == 40) || (_899 != 0))) {
      _1592 = ((saturate(_117 * 0.005f) * (_1578 + -1.0f)) + 1.0f);
      _1593 = false;
      _1594 = max(0.25f, _1544);
    } else {
      _1592 = _1578;
      _1593 = true;
      _1594 = _1544;
    }
    _1595 = _543 - _1386;
    _1596 = _544 - _1387;
    if (_694 || (_493 && _1593)) {
      _1609 = (31.0f - (saturate(sqrt((_1596 * _1596) + (_1595 * _1595)) * 200.0f) * 24.0f));
    } else {
      _1609 = 63.0f;
    }
    _1614 = (_1327 * 3.0f) * saturate(1.0f - (_1475 * 20.0f));
    if (_694) {
      _1618 = max(3.0f, _1614);
    } else {
      _1618 = _1614;
    }
    _1628 = _renderParams.z;
    if (_1628 > 0.0f) {
      _1635 = saturate((_1475 * 200.0f) + 0.125f);  // [sem: expr_sat]
    } else {
      _1635 = 0.0f;  // [sem: expr_sat]
    }
    _1636 = max(max(saturate(_1075), min(0.25f, saturate(max(0.0f, (1.0f / (max(_1618, ((_1594 * _1592) * _1609)) + 1.0f)))))), _1635);
    [branch]
    if (_428) {
      _1643 = _bufferSizeAndInvSize.x;
      _1644 = _bufferSizeAndInvSize.y;
      _1647 = (_1643 * ((_1386 * 0.5f) + _105)) + -0.5f;
      _1648 = (_1644 * (_106 - (_1387 * 0.5f))) + -0.5f;
      _1651 = (int)(floor(_1647));
      _1652 = (int)(floor(_1648));
      _1653 = (float)((int)(_1651));
      _1654 = (float)((int)(_1652));
      _1655 = _1647 - _1653;
      _1656 = _1648 - _1654;
      _1657 = 1.0f - _1655;
      _1658 = 1.0f - _1656;
      _1659 = _1658 * _1657;
      _1660 = _1658 * _1655;
      _1661 = _1657 * _1656;
      _1662 = _1656 * _1655;
      [branch]
      if (_307) {
        _1665 = _bufferSizeAndInvSize.w;
        _1668 = _bufferSizeAndInvSize.z;
        // [sem: _3__36__0__0__g_stencilPrev_gather]
        _1684 = __3__36__0__0__g_stencilPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(((_1653 + 0.5f) * _1668), ((_1654 + 0.5f) * _1665)));
        _1691 = mad(_1684.w, 16777216, mad(_1684.z, 65536, mad(_1684.y, 256, _1684.x)));
        // [sem: expr_sat]
        _1720 = saturate(((float)((bool)(((uint)(_1691 & 24) > (uint)23) && ((_1691 & 127) != 24)))) * saturate((_1521 * _895) * _1661));
        // [sem: expr_sat]
        _1721 = saturate(((float)((bool)(((uint)(_1691 & 6144) > (uint)5888) && ((_1691 & 32512) != 6144)))) * saturate((_1522 * _896) * _1662));
        // [sem: expr_sat]
        _1722 = saturate(((float)((bool)(((uint)(_1691 & 1572864) > (uint)1507328) && ((_1691 & 8323072) != 1572864)))) * saturate((_1523 * _897) * _1660));
        // [sem: expr_sat]
        _1723 = saturate(((float)((bool)(((uint)(_1691 & 402653184) > (uint)385875968) && ((_1691 & 2130706432) != 402653184)))) * saturate((_1524 * _898) * _1659));
        _1748 = max(saturate(min(max(((_455 / (((_117 * _117) * 0.005f) + 1.0f)) + (_1475 * 500.0f)), 0.03125f), 0.5f) + _1636), saturate(1.0f - dot(float4(_1720, _1721, _1722, _1723), float4(1.0f, 1.0f, 1.0f, 1.0f))));
        _1749 = _1651;
        _1750 = _1652;
        _1751 = _1720;  // [sem: expr_sat]
        _1752 = _1721;  // [sem: expr_sat]
        _1753 = _1722;  // [sem: expr_sat]
        _1754 = _1723;  // [sem: expr_sat]
      } else {
        _1748 = (saturate((sqrt((_1387 * _1387) + (_1386 * _1386)) * 50.0f) + 0.125f) * 0.875f);
        _1749 = _1651;
        _1750 = _1652;
        _1751 = _1661;  // [sem: expr_sat]
        _1752 = _1662;  // [sem: expr_sat]
        _1753 = _1660;  // [sem: expr_sat]
        _1754 = _1659;  // [sem: expr_sat]
      }
    } else {
      _1748 = _1636;
      _1749 = _570;
      _1750 = _571;
      _1751 = saturate(_1521 * _1031);  // [sem: expr_sat]
      _1752 = saturate(_1522 * _1033);  // [sem: expr_sat]
      _1753 = saturate(_1523 * _1035);  // [sem: expr_sat]
      _1754 = saturate(_1524 * _1037);  // [sem: expr_sat]
    }
    _1755 = (uint)((uint)(_1750)) + (uint)(1);
    _1757 = __3__36__0__0__g_specularResultPrev.Load(int3(_1749, _1755, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _1770 = (uint)((uint)(_1749)) + (uint)(1);
    _1771 = __3__36__0__0__g_specularResultPrev.Load(int3(_1770, _1755, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _1788 = __3__36__0__0__g_specularResultPrev.Load(int3(_1770, _1750, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _1805 = __3__36__0__0__g_specularResultPrev.Load(int3(_1749, _1750, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _1834 = 1.0f / max(((_1471 * 0.000999f) + 1e-06f), dot(float4(_1751, _1752, _1753, _1754), float4(1.0f, 1.0f, 1.0f, 1.0f)));
    _1836 = -0.0f - (min(0.0f, (-0.0f - ((((float(_1757.x) * _1751) + (float(_1771.x) * _1752)) + (float(_1788.x) * _1753)) + (float(_1805.x) * _1754)))) * _1834);
    _1838 = -0.0f - (min(0.0f, (-0.0f - ((((float(_1757.y) * _1751) + (float(_1771.y) * _1752)) + (float(_1788.y) * _1753)) + (float(_1805.y) * _1754)))) * _1834);
    _1840 = -0.0f - (min(0.0f, (-0.0f - ((((float(_1757.z) * _1751) + (float(_1771.z) * _1752)) + (float(_1788.z) * _1753)) + (float(_1805.z) * _1754)))) * _1834);
    _1841 = _1834 * min(0.0f, (-0.0f - ((((float(_1757.w) * _1751) + (float(_1771.w) * _1752)) + (float(_1788.w) * _1753)) + (float(_1805.w) * _1754))));
    _1850 = max(_1748, select(_694, 0.0f, (saturate(max(0.0f, saturate(((1.0f - _1300) - _1306) * 2.0f))) * 0.25f)));
    if (_1396 == 0.0f) {
      _1853 = dot(float3(_1836, _1838, _1840), float3(0.212671f, 0.71516f, 0.072169f));
      _1854 = dot(float3(_1401, _1402, _1403), float3(0.212671f, 0.71516f, 0.072169f));
      _1856 = 1.0f / max(1e-06f, _1854);
      _1863 = ((min(_1853, _1130.z) / max(1e-09f, _1853)) * _1135) + saturate(1.0f - _1135);
      _1895 = max(max(max(_1850, ((_1135 * 0.5f) * saturate((((_1326 * 1000.0f) * _1475) * ((float(1.0h / ((half)(8.0h - ((half)(_457 * 7.0h))))) * _1130.z) - _1853)) / max(1e-06f, _1130.z)))), (saturate(((_1853 - _1854) * _1475) * _1856) * 0.875f)), (saturate((_1853 - (_1854 * 4.0f)) * _1856) * 0.25f));
      _1896 = (_1863 * _1836);
      _1897 = (_1863 * _1838);
      _1898 = (_1863 * _1840);
    } else {
      _1895 = _1850;
      _1896 = _1836;
      _1897 = _1838;
      _1898 = _1840;
    }
    _1901 = _temporalReprojectionParams.w;
    _1903 = _environmentLightingHistory[1].w;
    _1906 = saturate(max(min(0.875f, _1895), (_1903 + _1901)));  // [sem: expr_sat]
    _1907 = _1896 * _1204;
    _1908 = _1897 * _1204;
    _1909 = _1898 * _1204;
    _1922 = ((max(0.001f, _1306) + _1841) * _1906) - _1841;
    _1932 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_1906 * (_1401 - _1907)) + _1907))));
    _1933 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_1906 * (_1402 - _1908)) + _1908))));
    _1934 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_1906 * (_1403 - _1909)) + _1909))));
    __3__38__0__1__g_specularResultUAV[int2(_95, _97)] = float4((half)(half(_1932)), (half)(half(_1933)), (half)(half(_1934)), (half)(half(_1922)));
    __3__38__0__1__g_specularSampleCountUAV[int2(_95, _97)] = saturate((_1594 * 0.984375f) + 0.015625f);
    _1944 = select(_428, 0.0f, _1922);
    _1949 = float(half(lerp(_1944, 1.0f, _1326)));
    _1950 = (_203 == 64);
    _1952 = ((int)(uint)(_182)) ^ 1;
    if ((_1952 & ((int)(uint)(_1950))) == 0) {
      _1968 = saturate(exp2((_1949 * _1949) * (_117 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _1958 = _cavityParams.z;
      _1968 = select((_1958 > 0.0f), 0.0f, 1.0f);  // [sem: expr_sat]
    }
    _1970 = _cavityParams.x;
    _1971 = (_1970 == 0.0f);
    _1972 = select(_1971, 1.0f, _1968);
    if (_1950) {
      _1978 = (_1972 * _1296);
      _1979 = (_1972 * _1297);
      _1980 = (_1972 * _1298);
    } else {
      _1978 = _1296;
      _1979 = _1297;
      _1980 = _1298;
    }
    // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
    _1985 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _471), (1.0f - _1949)), 0.0f);
    _1996 = select((_1950 || _428), 1.0f, _1972) * _1203;
    if ((uint)_693 > (uint)15) {
      if ((_113 != 7) && (!((_113 == 6) || ((_203 == 106) || (((uint)((int)(_113) + (int)(-27)) < (uint)2) || ((_113 == 26) || (_428 || _1453))))))) {
        _2027 = exp2(log2(_1944) * (saturate(_117 * 0.03125f) + 1.0f));
        _2029 = _viewPos.x;
        _2030 = _viewPos.y;
        _2031 = _viewPos.z;
        _2036 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_105, _106), 0.0f);  // [sem: _3__36__0__0__g_puddleMask_sampleLod]
        bool __branch_chain_2021;
        if ((_113 == 15) || ((_203 == 12) || ((_111.x & 124) == 16))) {
          _2055 = false;
          _2056 = true;
          __branch_chain_2021 = true;
        } else {
          if (!((uint)_113 > (uint)10)) {
            _2055 = true;
            _2056 = _1453;
            __branch_chain_2021 = true;
          } else {
            if ((uint)_113 < (uint)20) {
              _2055 = false;
              _2056 = _1453;
              __branch_chain_2021 = true;
            } else {
              if (!(_113 == 97)) {
                _2055 = (_113 != 107);
                _2056 = _1453;
                __branch_chain_2021 = true;
              } else {
                _2253 = _1280;
                _2254 = _1326;
                _2255 = _1270;
                _2256 = _1271;
                _2257 = _1272;
                __branch_chain_2021 = false;
              }
            }
          }
        }
        if (__branch_chain_2021) {
          if (_2036.w < 1.0f) {
            _2060 = _weatherCheckFlag;
            if ((_2060 & 5) == 5) {
              if (_2036.y < 1.0f) {
                _2066 = (_113 == 36);
                if (!_2066) {
                  _2069 = _climateTextureSize.x;
                  _2070 = _climateTextureSize.y;
                  _2076 = _climateTextureOnePixelMeter.x;
                  _2077 = _climateTextureOnePixelMeter.y;
                  // [sem: _3__36__0__0__g_climateSandTex_sampleLod]
                  _2088 = __3__36__0__0__g_climateSandTex.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_2069) >> 1))) + ((_2029 + _422) / _2076)) / ((float)((int)(_2069)))), (1.0f - ((((float)((int)((int)(_2070) >> 1))) + ((_2031 + _424) / _2077)) / ((float)((int)(_2070)))))), 0.0f);
                  _2094 = _2088.x;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2095 = _2088.y;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2096 = _2088.z;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2097 = _2088.w;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                } else {
                  _2094 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2095 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2096 = 0.1f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2097 = 0.5f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                }
                _2099 = _paramGlobalSand.x;
                _2101 = _paramGlobalSand.y;
                _2104 = 1.0f - saturate(((_2030 + _423) - _2099) / _2101);
                if (!(_2104 <= 0.0f)) {
                  _2107 = saturate(_2027);  // [sem: _2027_sat]
                  _2120 = ((_2095 * 0.33951f) + (_2094 * 0.61312f)) + (_2096 * 0.04737f);
                  _2121 = ((_2095 * 0.91636f) + (_2094 * 0.0702f)) + (_2096 * 0.01345f);
                  _2122 = ((_2095 * 0.10958f) + (_2094 * 0.02062f)) + (_2096 * 0.8698f);
                  _2127 = select(_2056, 1.0f, ((float)((bool)(saturate(dot(float3(_461, _462, _463), float3(0.0f, 1.0f, 0.0f))) > 0.5f))));
                  _2129 = _enableSandAO;
                  bool __defer_2106_2162 = false;
                  if (_2129 == 1) {
                    _2132 = 1.0f - _2036.x;  // [sem: _3__36__0__0__g_puddleMask_sampleLod_derived]
                    if (_2066) {
                      _2163 = ((((_2132 * 10.0f) * _2097) * _2104) * _2107);
                      __defer_2106_2162 = true;
                    } else {
                      _2143 = saturate(_2097 + -0.5f);  // [sem: expr_sat]
                      _2166 = _2120;
                      _2167 = _2121;
                      _2168 = _2122;
                      // [sem: _2163_sat]
                      _2169 = ((((_2143 * 2.0f) * max((_2127 * _2036.x), min((_2107 * ((_2036.x * 7.0f) + 3.0f)), (_2143 * 40.0f)))) + (((_2132 * 10.0f) * _2107) * saturate((0.5f - _2097) * 2.0f))) * _2104);
                    }
                  } else {
                    _2161 = ((_2104 * _2097) * _2036.x) * _2127;
                    if (_2066) {
                      _2163 = _2161;
                      __defer_2106_2162 = true;
                    } else {
                      _2166 = _2120;
                      _2167 = _2121;
                      _2168 = _2122;
                      _2169 = _2161;  // [sem: _2163_sat]
                    }
                  }
                  if (__defer_2106_2162) {
                    _2166 = _2120;
                    _2167 = _2121;
                    _2168 = _2122;
                    _2169 = saturate(_2163);  // [sem: _2163_sat]
                  }
                } else {
                  _2166 = 0.0f;
                  _2167 = 0.0f;
                  _2168 = 0.0f;
                  _2169 = 0.0f;  // [sem: _2163_sat]
                }
                _2173 = ((1.0f - _2036.w) * (1.0f - _2036.y)) * _2169;
                _2174 = (_2173 > 0.0001f);
                if (_2174) {
                  if (_2056) {
                    _2177 = saturate(_2173);  // [sem: _2173_sat]
                    _2204 = (((sqrt(_2166 * _1270) - _1270) * _2177) + _1270);
                    _2205 = (((sqrt(_2167 * _1271) - _1271) * _2177) + _1271);
                    _2206 = (((sqrt(_2168 * _1272) - _1272) * _2177) + _1272);
                  } else {
                    _2204 = ((_2173 * (_2166 - _1270)) + _1270);
                    _2205 = ((_2173 * (_2167 - _1271)) + _1271);
                    _2206 = ((_2173 * (_2168 - _1272)) + _1272);
                  }
                } else {
                  _2204 = _1270;
                  _2205 = _1271;
                  _2206 = _1272;
                }
                if (_2066 && _2174) {
                  if (_2056) {
                    _2221 = (((sqrt(_1326 * 0.25f) - _1326) * saturate(_2173)) + _1326);
                    _2222 = _2204;
                    _2223 = _2205;
                    _2224 = _2206;
                  } else {
                    _2221 = ((_2173 * (0.25f - _1326)) + _1326);
                    _2222 = _2204;
                    _2223 = _2205;
                    _2224 = _2206;
                  }
                } else {
                  _2221 = _1326;
                  _2222 = _2204;
                  _2223 = _2205;
                  _2224 = _2206;
                }
              } else {
                _2221 = _1326;
                _2222 = _1270;
                _2223 = _1271;
                _2224 = _1272;
              }
              _2225 = saturate(_2222);  // [sem: _2222_sat]
              _2226 = saturate(_2223);  // [sem: _2223_sat]
              _2227 = saturate(_2224);  // [sem: _2224_sat]
              _2232 = (_2221 * (1.0f - _2027)) + _2027;
              _2235 = ((_2221 - _2232) * _2036.y) + _2232;
              _2242 = (((_2027 * _2027) * _2036.z) * ((float)((bool)(_2055)))) * saturate(dot(float3(_461, _462, _463), float3(0.0f, 1.0f, 0.0f)));
              _2243 = _2242 * -0.5f;
              _2253 = (_1280 - (_2027 * _1280));
              _2254 = (_2235 - (_2242 * _2235));
              _2255 = ((_2243 * _2225) + _2225);
              _2256 = ((_2243 * _2226) + _2226);
              _2257 = ((_2243 * _2227) + _2227);
            } else {
              _2253 = _1280;
              _2254 = _1326;
              _2255 = _1270;
              _2256 = _1271;
              _2257 = _1272;
            }
          } else {
            _2253 = _1280;
            _2254 = _1326;
            _2255 = _1270;
            _2256 = _1271;
            _2257 = _1272;
          }
        }
        _2264 = (half)(half(_2253));
        _2265 = (half)(half(_2254));
        _2266 = (half)(half(_2255));
        _2267 = (half)(half(_2256));
        _2268 = (half)(half(_2257));
        _2269 = _2027;
      } else {
        _2264 = _456;
        _2265 = _457;
        _2266 = _458;
        _2267 = _459;
        _2268 = _460;
        _2269 = _1944;
      }
    } else {
      _2264 = _456;
      _2265 = _457;
      _2266 = _458;
      _2267 = _459;
      _2268 = _460;
      _2269 = _1944;
    }
    _2271 = __3__36__0__0__g_sceneShadowColor.Load(int3(_95, _97, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    [branch]
    if (_428) {
      _2277 = __3__36__0__0__g_sceneNormal.Load(int3(_95, _97, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      _2293 = min(1.0f, ((((float)((uint)((uint)(_2277.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _2294 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2277.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _2295 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2277.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _2297 = rsqrt(dot(float3(_2293, _2294, _2295), float3(_2293, _2294, _2295)));  // [sem: invLength]
      _2305 = (half)(half(_2297 * _2293));
      _2306 = (half)(half(_2297 * _2294));
      _2307 = (half)(half(_2297 * _2295));
    } else {
      _2305 = _279;
      _2306 = _280;
      _2307 = _281;
    }
    _2309 = _sunDirection.y;
    _2310 = (_2309 > 0.0f);
    bool __branch_chain_2304;
    if (_2310) {
      __branch_chain_2304 = true;
    } else {
      _2313 = _moonDirection.y;
      if (_2309 > _2313) {
        __branch_chain_2304 = true;
      } else {
        __branch_chain_2304 = false;
      }
    }
    if (__branch_chain_2304) {
      _2316 = _sunDirection.x;
      _2317 = _sunDirection.z;
      _2322 = _2316;
      _2323 = _2309;
      _2324 = _2317;
    } else {
      _2319 = _moonDirection.x;
      _2320 = _moonDirection.z;
      _2322 = _2319;
      _2323 = _2313;
      _2324 = _2320;
    }
    bool __defer_2321_2329 = false;
    if (_2310) {
      __defer_2321_2329 = true;
    } else {
      _2327 = _moonDirection.y;
      if (_2309 > _2327) {
        __defer_2321_2329 = true;
      } else {
        _2365 = _precomputedAmbient7.w;
        _2367 = _underwaterLightExtinction;
        if (!(_2367 == 0.0f)) {
          _2371 = _atmosphereSeaBaseline;
          _2373 = _viewPos.y;
          _2374 = _underwaterExtinctionStartDepth;
          _2377 = _underwaterExtinctionEndDepth;
          _2382 = saturate(((_2371 - _2374) - _2373) / (_2377 - _2374));  // [sem: expr_sat]
        } else {
          _2382 = 0.0f;  // [sem: expr_sat]
        }
        _2384 = _underwatertExtinctionScale.x;
        _2389 = _exposure0.x;
        _2391 = _inverseExposureBoostMax;
        _2397 = _moonDirection.x;
        _2398 = _moonDirection.z;
        _2399 = _sunDirection.x;
        _2400 = _sunDirection.z;
        _2406 = ((exp2(((-0.0f - ((_2367 * _2382) * _2384)) / min(_2391, max(1.0f, _2389))) * 1.442695f) * _2365) * (0.5f - (dot(float3(_2399, _2309, _2400), float3(_2397, _2327, _2398)) * 0.5f)));
      }
    }
    if (__defer_2321_2329) {
      _2331 = _precomputedAmbient7.y;
      _2333 = _underwaterLightExtinction;
      if (!(_2333 == 0.0f)) {
        _2337 = _atmosphereSeaBaseline;
        _2339 = _viewPos.y;
        _2340 = _underwaterExtinctionStartDepth;
        _2343 = _underwaterExtinctionEndDepth;
        _2348 = saturate(((_2337 - _2340) - _2339) / (_2343 - _2340));  // [sem: expr_sat]
      } else {
        _2348 = 0.0f;  // [sem: expr_sat]
      }
      _2350 = _underwatertExtinctionScale.x;
      _2355 = _exposure0.x;
      _2357 = _inverseExposureBoostMax;
      _2406 = (exp2(((-0.0f - ((_2333 * _2348) * _2350)) / min(_2357, max(1.0f, _2355))) * 1.442695f) * _2331);
    }
    _2408 = _earthRadius;
    _2410 = _viewPos.x;
    _2411 = _viewPos.y;
    _2412 = _viewPos.z;
    _2413 = _2410 + _422;
    _2415 = (_2408 + _423) + _2411;
    _2416 = _2412 + _424;
    _2422 = sqrt(((_2413 * _2413) + (_2415 * _2415)) + (_2416 * _2416));
    _2427 = dot(float3((_2413 / _2422), (_2415 / _2422), (_2416 / _2422)), float3(_2322, _2323, _2324));
    _2429 = _atmosphereThickness;
    _2433 = min(max(((_2422 - _2408) / _2429), 16.0f), (_2429 + -16.0f));
    _2441 = max(_2433, 0.0f);
    _2448 = (-0.0f - sqrt((_2441 + (_2408 * 2.0f)) * _2441)) / (_2441 + _2408);
    if (_2427 > _2448) {
      _2471 = ((exp2(log2(saturate((_2427 - _2448) / (1.0f - _2448))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _2471 = ((exp2(log2(saturate((_2448 - _2427) / (_2448 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
    _2475 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_2433 + -16.0f) / (_2429 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _2471), 0.0f);
    _2479 = _rayleighScatteringColor;
    _2492 = _mieAerosolDensity;
    _2493 = _mieAerosolAbsorption;
    _2497 = ((_2475.y * 2e-05f) * _2492) * (_2493 + 1.0f);
    _2499 = _ozoneRatio;
    _2515 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_2479)) >> 16) & 255)))) * 1.9607843e-07f) + (_2499 * 2.0556001e-06f)) * _2475.x) + _2497) * -1.442695f);
    _2516 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_2479)) >> 8) & 255)))) * 1.9607843e-07f) + (_2499 * 4.9788005e-06f)) * _2475.x) + _2497) * -1.442695f);
    _2517 = exp2(((((_2499 * 2.1360002e-07f) + (((float)((uint)((uint)(_2479 & 255)))) * 1.9607843e-07f)) * _2475.x) + _2497) * -1.442695f);
    _2533 = sqrt(_1331);
    _2535 = _cloudAltitude;
    _2541 = (_2535 - (max(((_2533 * _2533) + -400000.0f), 0.0f) * 1e-06f)) - _2411;
    _2549 = _cloudThickness;
    _2553 = (_2549 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_2323 > 0.0f))) - (int)((int)(uint)((int)(_2323 < 0.0f)))))) * 0.5f))) + _2541;
    if (_423 < _2541) {
      _2556 = dot(float3(0.0f, 1.0f, 0.0f), float3(_2322, _2323, _2324));
      _2562 = select((abs(_2556) < 1e-08f), 1e+08f, ((_2553 - dot(float3(0.0f, 1.0f, 0.0f), float3(_422, _423, _424))) / _2556));
      _2568 = ((_2562 * _2322) + _422);
      _2569 = _2553;
      _2570 = ((_2562 * _2324) + _424);
    } else {
      _2568 = _422;
      _2569 = _423;
      _2570 = _424;
    }
    _2581 = _cloudScatteringCoefficient;
    _2582 = _distanceScale;
    _2590 = saturate(abs(_2323) * 4.0f);  // [sem: expr_sat]
    _2592 = (_2590 * _2590) * exp2(((_2582 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_2568 * 5e-05f) + 0.5f), ((_2569 - _2541) / _2549), ((_2570 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_2581 / _2582));
    _2599 = ((1.0f - _2592) * saturate(((_423 - _2549) - _2541) * 0.1f)) + _2592;
    _2600 = _2599 * (((_2516 * 0.33951f) + (_2515 * 0.61312f)) + (_2517 * 0.04737f));
    _2601 = _2599 * (((_2516 * 0.91636f) + (_2515 * 0.0702f)) + (_2517 * 0.01345f));
    _2602 = _2599 * (((_2516 * 0.10958f) + (_2515 * 0.02062f)) + (_2517 * 0.8698f));
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The direct beam's atmospheric transmittance is converted to working space on the three
    //              lines above, and the game converts the result a second time here. The conversion's rows
    //              sum to one, so applying it twice keeps the overall brightness and only pulls the colour
    //              toward grey, which strips the warmth the transmittance itself carries. On uses the single
    //              conversion and keeps every other factor, including the cloud blend already folded into
    //              the inputs and the trailing sun/moon scalar, so low-sun light keeps the colour of the sky
    //              it arrives through. Off is the exact vanilla expression.
    _2618 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_2600 * _2406)
                : ((((_2600 * 0.61312f) + (_2601 * 0.33951f)) + (_2602 * 0.04737f)) * _2406);
    _2619 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_2601 * _2406)
                : ((((_2600 * 0.0702f) + (_2601 * 0.91636f)) + (_2602 * 0.01345f)) * _2406);
    _2620 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_2602 * _2406)
                : ((((_2600 * 0.02062f) + (_2601 * 0.10958f)) + (_2602 * 0.8698f)) * _2406);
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
          float3(_2618, _2619, _2620), DawnDuskFactor(_sunDirection.y));
      _2618 = _rndx_dd_direct.x;
      _2619 = _rndx_dd_direct.y;
      _2620 = _rndx_dd_direct.z;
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
      bool _rndx_purkinje_is_moon = !_2310 && (_sunDirection.y <= _moonDirection.y);
      float3 _rndx_purkinje_light = ApplyPurkinjeShift(
          float3(_2618, _2619, _2620), _sunDirection.y, _rndx_purkinje_is_moon);
      _2618 = _rndx_purkinje_light.x;
      _2619 = _rndx_purkinje_light.y;
      _2620 = _rndx_purkinje_light.z;
    }
    // RenoDX: <<< [Patch: PurkinjeDirectLight]
    _2622 = _lightingParams.x;
    _2623 = float(_2271.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _2624 = float(_2271.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _2625 = float(_2271.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    if (!(_342) || !(((uint)_113 < (uint)20) || (_113 == 107))) {
      _2633 = (_113 == 20);
    } else {
      _2633 = true;
    }
    if (_113 == 19) {
      _2642 = true;
      _2645 = _2642;
      _2646 = (_113 == 106);
    } else {
      _2636 = (_113 == 107);
      if (!((_203 == 26) || (_1453 || (_113 == 28)))) {
        _2642 = _2636;
        _2645 = _2642;
        _2646 = (_113 == 106);
      } else {
        _2645 = _2636;
        _2646 = true;
      }
    }
    _2647 = float(_2305);
    _2648 = float(_2306);
    _2649 = float(_2307);
    if (_113 == 97) {
      _2660 = ((int)((uint)((uint)((int)(min16uint)((int)(((int)(((uint16_t)(__3__36__0__0__g_sceneDecalMask.Load(int3(_95, _97, 0)))).x)) & 2)))) >> 1) + (int)(97));
    } else {
      _2660 = _113;
    }
    _2663 = (_2660 == 40);
    _2667 = float(saturate(_201));
    _2668 = _2667 * _2667;
    _2669 = _2668 * _2668;
    _2670 = _2669 * _2669;
    _2672 = _bufferSizeAndInvSize.z;
    _2673 = _bufferSizeAndInvSize.w;
    _2681 = ((_2670 * _2670) * select(((_307 || (_2645 || _2646)) || _2663), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_2672 * _100), (_2673 * _101)), 0.0f))).y);
    _2686 = _2647 - (_2681 * _2647);
    _2687 = (_2681 * (1.0f - _2648)) + _2648;
    _2688 = _2649 - (_2681 * _2649);
    _2690 = rsqrt(dot(float3(_2686, _2687, _2688), float3(_2686, _2687, _2688)));  // [sem: invLength]
    _2691 = _2686 * _2690;
    _2692 = _2687 * _2690;
    _2693 = _2688 * _2690;
    bool __branch_chain_2659;
    if (_2310) {
      __branch_chain_2659 = true;
    } else {
      _2696 = _moonDirection.y;
      if (_2309 > _2696) {
        __branch_chain_2659 = true;
      } else {
        __branch_chain_2659 = false;
      }
    }
    if (__branch_chain_2659) {
      _2699 = _sunDirection.x;
      _2700 = _sunDirection.z;
      _2705 = _2699;
      _2706 = _2309;
      _2707 = _2700;
    } else {
      _2702 = _moonDirection.x;
      _2703 = _moonDirection.z;
      _2705 = _2702;
      _2706 = _2696;
      _2707 = _2703;
    }
    _2708 = _2618 * _2622;
    _2709 = _2619 * _2622;
    _2710 = _2620 * _2622;
    _2711 = _2705 - _464;
    _2712 = _2706 - _466;
    _2713 = _2707 - _468;
    _2715 = rsqrt(dot(float3(_2711, _2712, _2713), float3(_2711, _2712, _2713)));  // [sem: invLength]
    _2716 = _2715 * _2711;
    _2717 = _2715 * _2712;
    _2718 = _2715 * _2713;
    _2719 = dot(float3(_2647, _2648, _2649), float3(_2705, _2706, _2707));
    _2720 = dot(float3(_2691, _2692, _2693), float3(_2705, _2706, _2707));
    _2722 = saturate(dot(float3(_2691, _2692, _2693), float3(_465, _467, _469)));  // [sem: expr_sat]
    _2724 = saturate(dot(float3(_2691, _2692, _2693), float3(_2716, _2717, _2718)));  // [sem: expr_sat]
    _2727 = saturate(dot(float3(_2705, _2706, _2707), float3(_2716, _2717, _2718)));  // [sem: expr_sat]
    _2729 = float(max(0.010002136h, _2265));
    _2730 = saturate(_2719);  // [sem: _2719_sat]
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
    float _rndx_spec_rough = _2729;
    if (SPECULAR_AA > 0.0f) {
      _rndx_spec_rough = NDFFilterRoughnessCS(float3(_2691, _2692, _2693), _2729, SPECULAR_AA);
    }
    _2731 = _rndx_spec_rough * _rndx_spec_rough;
    // RenoDX: <<< [Patch: MaterialSpecularAA]
    _2732 = _2731 * _2731;
    _2733 = 1.0f - _2732;
    _2734 = 1.0f - _2727;
    _2735 = _2734 * _2734;
    _2738 = ((_2735 * _2735) * _2734) + _2727;
    _2739 = 1.0f - _2730;
    _2740 = _2739 * _2739;
    _2745 = 1.0f - _2722;
    _2746 = _2745 * _2745;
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
      float _eon_LdotV = dot(float3(_2705, _2706, _2707), float3(_465, _467, _469));
      _2774 = _2730 * EON_DiffuseScalar(_2730, _2722, _eon_LdotV, _2729);
    } else {
      _2774 = saturate((_2730 * 0.31830987f) * ((((((1.0f - ((_2740 * _2740) * (_2739 * 0.75f))) * (1.0f - ((_2746 * _2746) * (_2745 * 0.75f)))) - _2738) * saturate((_2733 * 2.2f) + -0.5f)) + _2738) + ((exp2(-0.0f - (max(((_2733 * 73.2f) + -21.2f), 8.9f) * sqrt(_2724))) * _2727) * ((((_2733 * 34.5f) + -59.0f) * _2733) + 24.5f))));
    }
    // RenoDX: <<< [Patch: MaterialDiffuseBRDF]
    _2775 = _2660 & 126;
    bool __branch_chain_2704;
    if ((_2660 == 98) || (_2775 == 96)) {
      _2786 = true;
      __branch_chain_2704 = true;
    } else {
      if ((uint)((int)(_2660) + (int)(-105)) < (uint)2) {
        _2786 = _181;
        __branch_chain_2704 = true;
      } else {
        if (!((uint)((int)(_2660) + (int)(-11)) < (uint)9)) {
          _2786 = false;
          __branch_chain_2704 = true;
        } else {
          __branch_chain_2704 = false;
        }
      }
    }
    if (__branch_chain_2704) {
      if ((_2660 == 65) || ((_2660 == 107) || _2786)) {
        _2794 = 0.0f;
      } else {
        _2794 = float(_2264);
      }
    } else {
      _2794 = 0.0f;
    }
    _2795 = (_2660 == 52);
    _2796 = float(_2266);
    _2797 = float(_2267);
    _2798 = float(_2268);
    if (_2795) {
      _2805 = saturate(((_2797 + _2796) + _2798) * 1.2f);  // [sem: expr_sat]
    } else {
      _2805 = 1.0f;  // [sem: expr_sat]
    }
    _2811 = (0.7f / min(max(max(max(_2796, _2797), _2798), 0.01f), 0.7f)) * _2805;
    _2821 = (((_2811 * _2796) + -0.04f) * _2794) + 0.04f;
    _2822 = (((_2811 * _2797) + -0.04f) * _2794) + 0.04f;
    _2823 = (((_2811 * _2798) + -0.04f) * _2794) + 0.04f;
    _2824 = float(_2265);
    _2825 = (_2775 == 64);
    _2828 = ((((int)(uint)(_2825)) & _1952) == 0);
    if (_2828) {
      _2840 = saturate(exp2((_2824 * _2824) * (_117 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _2830 = _cavityParams.z;
      _2840 = select((_2830 > 0.0f), 0.0f, 1.0f);  // [sem: expr_sat]
    }
    _2841 = select(_1971, 1.0f, _2840);
    if (_2825) {
      _2847 = (_2841 * _2821);
      _2848 = (_2841 * _2822);
      _2849 = (_2841 * _2823);
    } else {
      _2847 = _2821;
      _2848 = _2822;
      _2849 = _2823;
    }
    _2852 = saturate(1.0f - saturate(dot(float3(_465, _467, _469), float3(_2716, _2717, _2718))));  // [sem: expr_sat]
    _2853 = _2852 * _2852;
    _2855 = (_2853 * _2853) * _2852;
    _2858 = _2855 * saturate(_2848 * 50.0f);
    _2859 = 1.0f - _2855;
    if (!_307) {
      _2867 = saturate(_2720);  // [sem: _2720_sat]
      _2868 = 1.0f - _2731;
      _2880 = (((_2732 * _2724) - _2724) * _2724) + 1.0f;
      _2884 = (_2732 / ((_2880 * _2880) * 3.1415927f)) * (0.5f / ((((_2868 * _2722) + _2731) * _2720) + (((_2868 * _2720) + _2731) * _2722)));
      _2898 = ((_2867 * _2623) * max((_2884 * ((_2859 * _2847) + _2858)), 0.0f));
      _2899 = ((_2867 * _2624) * max((_2884 * ((_2859 * _2848) + _2858)), 0.0f));
      _2900 = ((_2867 * _2625) * max((_2884 * ((_2859 * _2849) + _2858)), 0.0f));
    } else {
      _2898 = 0.0f;
      _2899 = 0.0f;
      _2900 = 0.0f;
    }
    // RenoDX: >>> [Patch: MaterialDiffraction] [Version: 1.16.00]
    // Description: Adds a wavelength-dependent tint and speckle to specular highlights on
    //              materials with a metal/specular weight, approximating the iridescence of
    //              finely structured surfaces that a single-lobe GGX cannot produce; the effect
    //              is blended by the material weight so dielectrics are unaffected. Gated by
    //              DIFFRACTION; at 0 the branch does not execute and the specular RGB is
    //              untouched.
    if (DIFFRACTION > 0.0f && _2794 > 0.0f) {
      float3 _rndx_dShift = DiffractionShiftAndSpeckleCS(
          _2724, _2722, _rndx_spec_rough,
          float2(_105, _106), _117,
          float3(_2716, _2717, _2718),
          float3(_2691, _2692, _2693),
          float3(_2796, _2797, _2798));
      float3 _rndx_dMod = lerp(1.0f, _rndx_dShift, DIFFRACTION * _2794);
      _2898 *= _rndx_dMod.x;
      _2899 *= _rndx_dMod.y;
      _2900 *= _rndx_dMod.z;
    }
    // RenoDX: <<< [Patch: MaterialDiffraction]
    // RenoDX: >>> [Patch: MaterialSmoothTerminator] [Version: 1.16.00]
    // Description: Softens the geometric shadow terminator after this branch has resolved its diffuse
    //              scalar and specular RGB. The factor is derived from the matched N.L, V.H, and N.H
    //              roles and multiplies all four resolved outputs at their shared post-branch boundary.
    //              The entire mutation is inside the SMOOTH_TERMINATOR gate; at 0 no output is written.
    if (SMOOTH_TERMINATOR > 0.0f) {
      float _rndx_c2 = CallistoSmoothTerminator(_2730, _2727, _2724, SMOOTH_TERMINATOR, 0.5f);
      _2774 *= _rndx_c2;
      _2898 *= _rndx_c2;
      _2899 *= _rndx_c2;
      _2900 *= _rndx_c2;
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
          float3(_2705, _2706, _2707),
          float3(_2647, _2648, _2649),
          _2719,
          float3(_2796, _2797, _2798),
          float3(_2623, _2624, _2625),
          float3(_2708, _2709, _2710),
          FOLIAGE_TRANSMISSION_THICKNESS);

      _rndx_foliageTransR = _rndx_ftResult.transmission.x;
      _rndx_foliageTransG = _rndx_ftResult.transmission.y;
      _rndx_foliageTransB = _rndx_ftResult.transmission.z;

      if (_rndx_ftResult.diffuseScale > 0.0f) {
        _2774 *= _rndx_ftResult.diffuseScale;
      } else {
        float _rndx_wrap = 0.25f * (1.0f - FOLIAGE_TRANSMISSION_THICKNESS);
        _2774 = max(0.0f, (_2719 + _rndx_wrap) / (1.0f + _rndx_wrap)) * 0.31830987334251404f * 0.75f;
      }
    }
    // RenoDX: <<< [Patch: FoliageTransmission]
    if (_2633 || (_2775 == 6)) {
      _2909 = ((max(0.0f, (0.3f - _2719)) * 0.23190688f) + _2774);
    } else {
      _2909 = _2774;
    }
    if (_2663) {
      _2916 = max(0.0f, (0.3f - _2719)) * 0.23190688f;
      _2924 = ((_2916 + _2909) * _2623);
      _2925 = ((_2916 + _2909) * _2624);
      _2926 = ((_2916 + _2909) * _2625);
    } else {
      _2924 = (_2623 * _2909);
      _2925 = (_2624 * _2909);
      _2926 = (_2625 * _2909);
    }
    _2930 = (_2924 * _2708) + (_1261 * _1203);
    _2931 = (_2925 * _2709) + (_1262 * _1203);
    _2932 = (_2926 * _2710) + (_1263 * _1203);
    // RenoDX: >>> [Patch: FoliageTransmission] [Version: 1.16.00]
    // Description: Adds the gated foliage transmission accumulated above to the three clean-decompile direct-diffuse outputs after all native component equations have completed. With the feature disabled the accumulators are zero, so this insertion is exactly neutral.
    _2930 += _rndx_foliageTransR;
    _2931 += _rndx_foliageTransG;
    _2932 += _rndx_foliageTransB;
    // RenoDX: <<< [Patch: FoliageTransmission]
    _2934 = _frameNumber.x;
    _2935 = (uint)((uint)(_2934)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_2935)) + (uint)((uint)(_95)))) | (int)((int)((uint)((uint)(_2935)) + (uint)((uint)(_97))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_95) >> 5), ((int)(_97) >> 5))] = float4((half)(half(_2930)), (half)(half(_2931)), (half)(half(_2932)), 1.0f);
    }
    _2950 = ((uint)(_2660 & 24) > (uint)23);
    if (_2828) {
      _2967 = saturate(exp2((_2824 * _2824) * (_117 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _2957 = _cavityParams.z;
      _2967 = select((_2957 > 0.0f), select(_182, 0.0f, _454), 1.0f);  // [sem: expr_sat]
    }
    _2969 = _cavityParams.x;
    _2974 = _underwaterLightExtinction;
    if (!(_2974 == 0.0f)) {
      _2978 = _atmosphereSeaBaseline;
      _2980 = _viewPos.y;
      _2981 = _underwaterExtinctionStartDepth;
      _2984 = _underwaterExtinctionEndDepth;
      _2990 = (-0.0f - saturate(((_2978 - _2981) - _2980) / (_2984 - _2981)));
    } else {
      _2990 = -0.0f;
    }
    _2992 = _underwatertExtinctionScale.x;
    _2996 = _exposure0.x;
    _2998 = _inverseExposureBoostMax;
    _3002 = exp2((((_2990 * _2974) * _2992) / min(_2998, max(1.0f, _2996))) * 1.442695f);
    _3018 = select(_2825, 1.0f, (select((_2969 == 0.0f), 1.0f, _2967) * select((_181 && _2950), (1.0f - _454), 1.0f)));
    _3022 = min(60000.0f, ((((((_1985.x * _1978) + _1985.y) * _1932) * _1996) - min(0.0f, (-0.0f - ((_2708 * _2898) * _3002)))) * _3018));
    _3023 = min(60000.0f, ((((((_1985.x * _1979) + _1985.y) * _1933) * _1996) - min(0.0f, (-0.0f - ((_2709 * _2899) * _3002)))) * _3018));
    _3024 = min(60000.0f, ((((((_1985.x * _1980) + _1985.y) * _1934) * _1996) - min(0.0f, (-0.0f - ((_2710 * _2900) * _3002)))) * _3018));
    _3026 = _renderParams.x;
    _3027 = 1.0f - _3026;
    _3037 = float(half((_3026 * _2796) + _3027));
    _3038 = float(half((_3026 * _2797) + _3027));
    _3039 = float(half((_3026 * _2798) + _3027));
    if (_2795) {
      _3046 = saturate(((_3037 + _3038) + _3039) * 1.2f);  // [sem: expr_sat]
    } else {
      _3046 = 1.0f;  // [sem: expr_sat]
    }
    _3047 = float(_2264);
    _3053 = (0.7f / min(max(max(max(_3037, _3038), _3039), 0.01f), 0.7f)) * _3046;
    _3060 = ((_3053 * _3037) + -0.04f) * _3047;
    _3061 = ((_3053 * _3038) + -0.04f) * _3047;
    _3062 = ((_3053 * _3039) + -0.04f) * _3047;
    _3063 = _3060 + 0.04f;
    _3064 = _3061 + 0.04f;
    _3065 = _3062 + 0.04f;
    _3069 = (_3063 * _1985.x) + _1985.y;
    _3070 = (_3064 * _1985.x) + _1985.y;
    _3071 = (_3065 * _1985.x) + _1985.y;
    _3073 = (1.0f - _1985.y) - _1985.x;
    _3080 = ((0.96f - _3060) * 0.04761905f) + _3063;
    _3081 = ((0.96f - _3061) * 0.04761905f) + _3064;
    _3082 = ((0.96f - _3062) * 0.04761905f) + _3065;
    _3099 = saturate(1.0f - _2269);  // [sem: expr_sat]
    _3100 = (((_3069 * _3080) / (1.0f - (_3080 * _3073))) * _3073) * _3099;
    _3101 = (((_3070 * _3081) / (1.0f - (_3081 * _3073))) * _3073) * _3099;
    _3102 = (((_3071 * _3082) / (1.0f - (_3082 * _3073))) * _3073) * _3099;
    _3113 = float(1.0h - _2264);
    _3123 = half(((_3037 * _3113) * saturate((1.0f - _3100) - _3069)) + _3100);
    _3124 = half(((_3038 * _3113) * saturate((1.0f - _3101) - _3070)) + _3101);
    _3125 = half(((_3039 * _3113) * saturate((1.0f - _3102) - _3071)) + _3102);
    _3130 = ((__3__36__0__0__g_caustic.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_105, _106), 0.0f)).x) * 0.31830987f;
    _3138 = _renderParams2.x;
    if (_2825 && (_3138 == 0.0f)) {
      _3152 = true;
      _3153 = (half)(exp2((half)((half)(log2(_3123)) * 0.5h)));
      _3154 = (half)(exp2((half)((half)(log2(_3124)) * 0.5h)));
      _3155 = (half)(exp2((half)((half)(log2(_3125)) * 0.5h)));
    } else {
      _3152 = false;
      _3153 = _3123;
      _3154 = _3124;
      _3155 = _3125;
    }
    _3156 = float(_3153);
    _3157 = float(_3154);
    _3158 = float(_3155);
    _3159 = _3156 * ((_3130 * _2618) + _2930);
    _3160 = _3157 * ((_3130 * _2619) + _2931);
    _3161 = _3158 * ((_3130 * _2620) + _2932);
    _3171 = (_3159 * select(_3152, _3156, 1.0f)) + (_3022 * _3047);
    _3172 = (_3160 * select(_3152, _3157, 1.0f)) + (_3023 * _3047);
    _3173 = (_3161 * select(_3152, _3158, 1.0f)) + (_3024 * _3047);
    if (!_138) {
      _3175 = QuadReadLaneAt(_3171, 0);
      _3176 = QuadReadLaneAt(_3172, 0);
      _3177 = QuadReadLaneAt(_3173, 0);
      _3178 = QuadReadLaneAt(_3171, 1);
      _3179 = QuadReadLaneAt(_3172, 1);
      _3180 = QuadReadLaneAt(_3173, 1);
      _3184 = QuadReadLaneAt(_3171, 2);
      _3185 = QuadReadLaneAt(_3172, 2);
      _3186 = QuadReadLaneAt(_3173, 2);
      _3190 = QuadReadLaneAt(_3171, 3);
      _3191 = QuadReadLaneAt(_3172, 3);
      _3192 = QuadReadLaneAt(_3173, 3);
      _3200 = ((((_3178 + _3175) + _3184) + _3190) * 0.25f);
      _3201 = ((((_3179 + _3176) + _3185) + _3191) * 0.25f);
      _3202 = ((((_3180 + _3177) + _3186) + _3192) * 0.25f);
    } else {
      _3200 = _3171;
      _3201 = _3172;
      _3202 = _3173;
    }
    _3205 = ((((int)(_95) | (int)(_97)) & 1) == 0);
    [branch]
    if (_3205) {
      _3207 = dot(float3(_3200, _3201, _3202), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_95) >> 1), ((int)(_97) >> 1))] = float4(min(60000.0f, _3200), min(60000.0f, _3201), min(60000.0f, _3202), min(60000.0f, select((_1065 != 0), (-0.0f - _3207), _3207)));
    }
    if (!_138) {
      _3220 = QuadReadLaneAt(_3022, 0);
      _3221 = QuadReadLaneAt(_3023, 0);
      _3222 = QuadReadLaneAt(_3024, 0);
      _3223 = QuadReadLaneAt(_3022, 1);
      _3224 = QuadReadLaneAt(_3023, 1);
      _3225 = QuadReadLaneAt(_3024, 1);
      _3229 = QuadReadLaneAt(_3022, 2);
      _3230 = QuadReadLaneAt(_3023, 2);
      _3231 = QuadReadLaneAt(_3024, 2);
      _3235 = QuadReadLaneAt(_3022, 3);
      _3236 = QuadReadLaneAt(_3023, 3);
      _3237 = QuadReadLaneAt(_3024, 3);
      _3245 = ((((_3223 + _3220) + _3229) + _3235) * 0.25f);
      _3246 = ((((_3224 + _3221) + _3230) + _3236) * 0.25f);
      _3247 = ((((_3225 + _3222) + _3231) + _3237) * 0.25f);
    } else {
      _3245 = _3022;
      _3246 = _3023;
      _3247 = _3024;
    }
    _3262 = _isPhotosensitiveMode_isAllolwBlood;
    _3267 = _exposure0.y;
    _3270 = (min(_3267, 20.0f) * 0.04f) * select(((_3262 & 2) != 0), 0.02f, 1.0f);
    _3271 = _3270 * 0.25f;
    _3278 = max(min(60000.0f, (_3271 * (pow(_3245, 1.25f)))), 1e-05f);
    _3279 = max(min(60000.0f, (_3271 * (pow(_3246, 1.25f)))), 1e-05f);
    _3280 = max(min(60000.0f, (_3271 * (pow(_3247, 1.25f)))), 1e-05f);
    _3286 = (max(max(_3278, _3279), _3280) + min(min(_3278, _3279), _3280)) * 0.5f;
    _3290 = min(_3286, 100.0f);
    _3294 = (float)((int)(_95));
    _3295 = (float)((int)(_97));
    _3299 = _bufferSizeAndInvSize.z;
    _3300 = _bufferSizeAndInvSize.w;
    _3302 = _glareSourceSpecularSize.x;
    _3303 = _glareSourceSpecularSize.y;
    _3304 = (float)((uint)((uint)(_3302)));
    _3305 = (float)((uint)((uint)(_3303)));
    _3306 = _3304 * _3299;
    _3308 = _3305 * _3300;
    _3312 = (int)(floor(_3306 * (_3294 + 1.0f)));
    _3313 = (int)(floor(_3308 * (_3295 + 1.0f)));
    if (_3205) {
      [branch]
      if ((_3313 != ((int)(floor(_3308 * (_3295 + -1.0f))))) && (_3312 != ((int)(floor(_3306 * (_3294 + -1.0f)))))) {
        _3333 = ((((float)((int)(_3312))) + 0.5f) / _3304) + _549;
        _3334 = ((((float)((int)(_3313))) + 0.5f) / _3305) - _550;
        _3336 = _glareSourceSpecularHistoryWeight;
        _3346 = select((((_3333 < 0.0f) || (_3333 > 1.0f)) || ((_3334 < 0.0f) || (_3334 > 1.0f))), 1.0f, saturate(max(_3336, max(_1246, saturate(1.0f - (saturate(_1099) * 2.0f))))));
        _3348 = __3__36__0__0__g_glareManyLightsSpecular.Load(int3(_3312, _3313, 0));  // [sem: _3__36__0__0__g_glareManyLightsSpecular_load]
        _3358 = max(min(60000.0f, (_3348.x * _3270)), 1e-05f);
        _3359 = max(min(60000.0f, (_3348.y * _3270)), 1e-05f);
        _3360 = max(min(60000.0f, (_3348.z * _3270)), 1e-05f);
        _3366 = (max(max(_3358, _3359), _3360) + min(min(_3358, _3359), _3360)) * 0.5f;
        _3370 = min(_3366, 100.0f);
        _3377 = min(60000.0f, ((_3370 * (_3358 / _3366)) + (_3290 * (_3278 / _3286))));
        _3378 = min(60000.0f, ((_3370 * (_3359 / _3366)) + (_3290 * (_3279 / _3286))));
        _3379 = min(60000.0f, ((_3370 * (_3360 / _3366)) + (_3290 * (_3280 / _3286))));
        [branch]
        if (_3346 < 1.0f) {
          // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod]
          _3384 = __3__36__0__0__g_glareSourceSpecularPrev.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3333, _3334), 0.0f);
          _3391 = min(0.0f, (-0.0f - _3384.x));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _3392 = min(0.0f, (-0.0f - _3384.y));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _3393 = min(0.0f, (-0.0f - _3384.z));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _3404 = (((_3391 + _3377) * _3346) - _3391);
          _3405 = (((_3392 + _3378) * _3346) - _3392);
          _3406 = (((_3393 + _3379) * _3346) - _3393);
        } else {
          _3404 = _3377;
          _3405 = _3378;
          _3406 = _3379;
        }
        __3__38__0__1__g_glareSourceSpecularUAV[int2(_3312, _3313)] = float3(_3404, _3405, _3406);
      }
    }
    if (_2950) {
      _3418 = ((_2264 == 0.0h) && (((_3153 < 0.010002136h) && (_3154 < 0.010002136h)) && (_3155 < 0.010002136h)));
    } else {
      _3418 = false;
    }
    _3419 = (_2660 == 96);
    bool __defer_3417_3427 = false;
    if ((_2950 || (_3419 || _2825)) || ((!(_2950 || (_3419 || _2825))) && ((_117 <= 10.0f) && ((uint)((int)(_2660) + (int)(-97)) < (uint)2)))) {
      __defer_3417_3427 = true;
    } else {
      _3459 = (_3159 + _3022);
      _3460 = (_3160 + _3023);
      _3461 = (_3161 + _3024);
    }
    if (__defer_3417_3427) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_95, _97)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3022)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3023)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3024)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _1944)))))));
      _3446 = _enableSpecularBlur;
      if (_3419 || (_2825 || (_3446 != 0))) {
        _3459 = (_3159 + _3022);
        _3460 = (_3160 + _3023);
        _3461 = (_3161 + _3024);
      } else {
        _3459 = _3159;
        _3460 = _3160;
        _3461 = _3161;
      }
    }
    _3462 = min(60000.0f, _3459);
    _3463 = min(60000.0f, _3460);
    _3464 = min(60000.0f, _3461);
    if (!_122) {
      [branch]
      if (_3418) {
        _3469 = __3__38__0__1__g_sceneColorUAV[int2(_95, _97)].x;
        _3470 = __3__38__0__1__g_sceneColorUAV[int2(_95, _97)].y;
        _3471 = __3__38__0__1__g_sceneColorUAV[int2(_95, _97)].z;
        _3476 = (_3469 + _3462);
        _3477 = (_3470 + _3463);
        _3478 = (_3471 + _3464);
      } else {
        _3476 = _3462;
        _3477 = _3463;
        _3478 = _3464;
      }
      _3480 = _renderParams.y;
      if (!(_3480 == 0.0f)) {
        _3484 = _exposure3.w;
        _3487 = dot(float3(_3476, _3477, _3478), float3(0.212671f, 0.71516f, 0.072169f));
        _3488 = min((max(0.01f, _3484) * 4096.0f), _3487);
        _3492 = max(1e-09f, _3487);
        _3497 = ((_3488 * _3476) / _3492);
        _3498 = ((_3488 * _3477) / _3492);
        _3499 = ((_3488 * _3478) / _3492);
      } else {
        _3497 = _3476;
        _3498 = _3477;
        _3499 = _3478;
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
        _3497 *= _rndx_ao;
        _3498 *= _rndx_ao;
        _3499 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_95, _97)] = float4(_3497, _3498, _3499, 1.0f);
    }
  }
}
