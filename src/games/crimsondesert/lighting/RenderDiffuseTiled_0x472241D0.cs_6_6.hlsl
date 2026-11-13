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
  bool _372;
  half _380;
  float _433;
  float _444;
  float _445;
  float _453;
  float _454;
  half _455;
  half _456;
  half _457;
  half _458;
  half _459;
  bool _492;
  float _501;
  float _542;
  float _543;
  float _634;
  float _712;
  float _894;
  float _895;
  float _896;
  float _897;
  int _898;
  float _1063;
  int _1064;
  float _1121;
  float _1160;
  float _1245;
  float _1246;
  float _1247;
  float _1248;
  float _1253;
  float _1278;
  half _1304;
  bool _1317;
  half _1324;
  float _1342;
  float _1443;
  float _1460;
  float _1464;
  float _1485;
  float _1591;
  bool _1592;
  float _1593;
  float _1608;
  float _1617;
  float _1634;
  float _1747;
  int _1748;
  int _1749;
  float _1750;
  float _1751;
  float _1752;
  float _1753;
  float _1894;
  float _1895;
  float _1896;
  float _1897;
  float _1967;
  float _1977;
  float _1978;
  float _1979;
  bool _2054;
  bool _2055;
  float _2093;
  float _2094;
  float _2095;
  float _2096;
  float _2162;
  float _2165;
  float _2166;
  float _2167;
  float _2168;
  float _2203;
  float _2204;
  float _2205;
  float _2220;
  float _2221;
  float _2222;
  float _2223;
  float _2252;
  float _2253;
  float _2254;
  float _2255;
  float _2256;
  half _2263;
  half _2264;
  half _2265;
  half _2266;
  half _2267;
  float _2268;
  half _2304;
  half _2305;
  half _2306;
  float _2321;
  float _2322;
  float _2323;
  float _2347;
  float _2381;
  float _2405;
  float _2470;
  float _2567;
  float _2568;
  float _2569;
  bool _2632;
  bool _2641;
  bool _2644;
  bool _2645;
  int _2659;
  float _2704;
  float _2705;
  float _2706;
  bool _2785;
  float _2793;
  float _2804;
  float _2839;
  float _2846;
  float _2847;
  float _2848;
  float _2897;
  float _2898;
  float _2899;
  float _2908;
  float _2923;
  float _2924;
  float _2925;
  float _2966;
  float _2989;
  float _3045;
  bool _3151;
  half _3152;
  half _3153;
  half _3154;
  float _3199;
  float _3200;
  float _3201;
  float _3244;
  float _3245;
  float _3246;
  float _3369;
  float _3370;
  float _3371;
  bool _3383;
  float _3424;
  float _3425;
  float _3426;
  float _3441;
  float _3442;
  float _3443;
  float _3462;
  float _3463;
  float _3464;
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
  float _382;
  float _384;
  float _386;
  float _387;
  float _388;
  float _389;
  float _391;
  float _392;
  float _393;
  float _394;
  float _396;
  float _397;
  float _398;
  float _399;
  float _401;
  float _402;
  float _403;
  float _404;
  float _420;
  float _421;
  float _422;
  float _423;
  float _425;
  bool _427;
  uint _435;
  half _446;
  bool _448;
  float _460;
  float _461;
  float _462;
  float _463;
  float _464;
  float _465;
  float _466;
  float _467;
  float _468;
  float _470;
  int _471;
  bool _472;
  float _503;
  float _504;
  float _505;
  float _507;
  float _508;
  float _509;
  float _511;
  float _512;
  float _513;
  float _515;
  float _516;
  float _517;
  float _529;
  float2 _536;
  float _545;
  float _547;
  float _548;
  float _549;
  float _550;
  float _551;
  float _559;
  float _561;
  float _562;
  float _565;
  float _566;
  int _569;
  int _570;
  float _571;
  float _572;
  float _575;
  float _576;
  float _577;
  float _578;
  int4 _581;
  int _604;
  float _625;
  float _626;
  float _627;
  float _629;
  float _630;
  float _631;
  float _640;
  float _641;
  float _642;
  float _643;
  float _644;
  float _645;
  float _649;
  float _666;
  float _667;
  float _670;
  bool _685;
  float _687;
  float _689;
  int _692;
  bool _693;
  float _696;
  float _697;
  float _698;
  float _718;
  float _720;
  float _725;
  float _726;
  float _727;
  float _728;
  float _729;
  float _730;
  float _731;
  float _732;
  float _734;
  float _747;
  float _748;
  float _749;
  float _750;
  bool _754;
  int _755;
  int _756;
  int _757;
  int _758;
  bool _780;
  int _782;
  bool _784;
  int _786;
  bool _788;
  int _790;
  bool _792;
  bool _805;
  bool _814;
  bool _836;
  int4 _900;
  float _919;
  float _920;
  float _921;
  float _923;
  float _928;
  float _943;
  float _944;
  float _945;
  float _947;
  float _952;
  float _967;
  float _968;
  float _969;
  float _971;
  float _976;
  float _991;
  float _992;
  float _993;
  float _995;
  float _1000;
  bool _1001;
  bool _1003;
  float _1005;
  float _1022;
  float _1023;
  float _1024;
  float _1025;
  float _1030;
  float _1032;
  float _1034;
  float _1036;
  float _1038;
  float _1039;
  float _1040;
  float _1041;
  int _1044;
  int _1045;
  int _1053;
  int _1055;
  float _1066;
  float _1068;
  float _1071;
  float _1074;
  uint _1075;
  half4 _1077;
  uint _1082;
  half4 _1083;
  half4 _1088;
  half4 _1093;
  float _1098;
  float _1107;
  float _1112;
  float _1123;
  float _1125;
  float _1126;
  float4 _1129;
  float _1134;
  float _1137;
  float _1139;
  float _1140;
  float _1141;
  float _1142;
  float _1155;
  float _1201;
  float _1202;
  float _1203;
  float _1219;
  float _1220;
  float _1221;
  float _1224;
  float _1240;
  float _1260;
  float _1261;
  float _1262;
  float _1269;
  float _1270;
  float _1271;
  float _1279;
  float _1285;
  float _1295;
  float _1296;
  float _1297;
  float _1299;
  float _1305;
  float _1325;
  float _1326;
  float _1330;
  float _1345;
  float _1346;
  float _1348;
  float _1349;
  float _1350;
  float _1352;
  float _1353;
  float _1354;
  float _1356;
  float _1357;
  float _1358;
  float _1360;
  float _1361;
  float _1362;
  float _1364;
  float _1368;
  float _1372;
  float _1374;
  float _1382;
  float _1383;
  float _1384;
  float _1385;
  float _1386;
  float _1387;
  float _1388;
  float _1395;
  float _1399;
  float _1400;
  float _1401;
  float _1402;
  float _1403;
  float _1405;
  float _1408;
  float _1434;
  float _1445;
  float _1451;
  bool _1452;
  float _1466;
  float _1470;
  float _1474;
  float _1486;
  float _1487;
  float _1500;
  float _1501;
  float _1502;
  float _1503;
  float _1520;
  float _1521;
  float _1522;
  float _1523;
  float _1543;
  float _1559;
  float _1561;
  float _1577;
  float _1594;
  float _1595;
  float _1613;
  float _1627;
  float _1635;
  float _1642;
  float _1643;
  float _1646;
  float _1647;
  int _1650;
  int _1651;
  float _1652;
  float _1653;
  float _1654;
  float _1655;
  float _1656;
  float _1657;
  float _1658;
  float _1659;
  float _1660;
  float _1661;
  float _1664;
  float _1667;
  int4 _1683;
  int _1690;
  float _1719;
  float _1720;
  float _1721;
  float _1722;
  uint _1754;
  half4 _1756;
  uint _1769;
  half4 _1770;
  half4 _1787;
  half4 _1804;
  float _1833;
  float _1835;
  float _1837;
  float _1839;
  float _1840;
  float _1849;
  float _1852;
  float _1853;
  float _1855;
  float _1862;
  float _1900;
  float _1902;
  float _1905;
  float _1906;
  float _1907;
  float _1908;
  float _1921;
  float _1931;
  float _1932;
  float _1933;
  float _1943;
  float _1948;
  bool _1949;
  int _1951;
  float _1957;
  float _1969;
  bool _1970;
  float _1971;
  float2 _1984;
  float _1995;
  float _2026;
  float _2028;
  float _2029;
  float _2030;
  float4 _2035;
  int _2059;
  bool _2065;
  int _2068;
  int _2069;
  float _2075;
  float _2076;
  float4 _2087;
  float _2098;
  float _2100;
  float _2103;
  float _2106;
  float _2119;
  float _2120;
  float _2121;
  float _2126;
  int _2128;
  float _2131;
  float _2142;
  float _2160;
  float _2172;
  bool _2173;
  float _2176;
  float _2224;
  float _2225;
  float _2226;
  float _2231;
  float _2234;
  float _2241;
  float _2242;
  half4 _2270;
  uint _2276;
  float _2292;
  float _2293;
  float _2294;
  float _2296;
  float _2308;
  bool _2309;
  float _2312;
  float _2315;
  float _2316;
  float _2318;
  float _2319;
  float _2326;
  float _2330;
  float _2332;
  float _2336;
  float _2338;
  float _2339;
  float _2342;
  float _2349;
  float _2354;
  float _2356;
  float _2364;
  float _2366;
  float _2370;
  float _2372;
  float _2373;
  float _2376;
  float _2383;
  float _2388;
  float _2390;
  float _2396;
  float _2397;
  float _2398;
  float _2399;
  float _2407;
  float _2409;
  float _2410;
  float _2411;
  float _2412;
  float _2414;
  float _2415;
  float _2421;
  float _2426;
  float _2428;
  float _2432;
  float _2440;
  float _2447;
  float2 _2474;
  int _2478;
  float _2491;
  float _2492;
  float _2496;
  float _2498;
  float _2514;
  float _2515;
  float _2516;
  float _2532;
  float _2534;
  float _2540;
  float _2548;
  float _2552;
  float _2555;
  float _2561;
  float _2580;
  float _2581;
  float _2589;
  float _2591;
  float _2598;
  float _2599;
  float _2600;
  float _2601;
  float _2617;
  float _2618;
  float _2619;
  float _2621;
  float _2622;
  float _2623;
  float _2624;
  bool _2635;
  float _2646;
  float _2647;
  float _2648;
  bool _2662;
  float _2666;
  float _2667;
  float _2668;
  float _2669;
  float _2671;
  float _2672;
  float _2680;
  float _2685;
  float _2686;
  float _2687;
  float _2689;
  float _2690;
  float _2691;
  float _2692;
  float _2695;
  float _2698;
  float _2699;
  float _2701;
  float _2702;
  float _2707;
  float _2708;
  float _2709;
  float _2710;
  float _2711;
  float _2712;
  float _2714;
  float _2715;
  float _2716;
  float _2717;
  float _2718;
  float _2719;
  float _2721;
  float _2723;
  float _2726;
  float _2728;
  float _2729;
  float _2730;
  float _2731;
  float _2732;
  float _2733;
  float _2734;
  float _2737;
  float _2738;
  float _2739;
  float _2744;
  float _2745;
  float _2773;
  int _2774;
  bool _2794;
  float _2795;
  float _2796;
  float _2797;
  float _2810;
  float _2820;
  float _2821;
  float _2822;
  float _2823;
  bool _2824;
  bool _2827;
  float _2829;
  float _2840;
  float _2851;
  float _2852;
  float _2854;
  float _2857;
  float _2858;
  float _2866;
  float _2867;
  float _2879;
  float _2883;
  float _2915;
  float _2929;
  float _2930;
  float _2931;
  int _2933;
  uint _2934;
  bool _2949;
  float _2956;
  float _2968;
  float _2973;
  float _2977;
  float _2979;
  float _2980;
  float _2983;
  float _2991;
  float _2995;
  float _2997;
  float _3001;
  float _3017;
  float _3021;
  float _3022;
  float _3023;
  float _3025;
  float _3026;
  float _3036;
  float _3037;
  float _3038;
  float _3046;
  float _3052;
  float _3059;
  float _3060;
  float _3061;
  float _3062;
  float _3063;
  float _3064;
  float _3068;
  float _3069;
  float _3070;
  float _3072;
  float _3079;
  float _3080;
  float _3081;
  float _3098;
  float _3099;
  float _3100;
  float _3101;
  float _3112;
  half _3122;
  half _3123;
  half _3124;
  float _3129;
  float _3137;
  float _3155;
  float _3156;
  float _3157;
  float _3158;
  float _3159;
  float _3160;
  float _3170;
  float _3171;
  float _3172;
  float _3174;
  float _3175;
  float _3176;
  float _3177;
  float _3178;
  float _3179;
  float _3183;
  float _3184;
  float _3185;
  float _3189;
  float _3190;
  float _3191;
  bool _3204;
  float _3206;
  float _3219;
  float _3220;
  float _3221;
  float _3222;
  float _3223;
  float _3224;
  float _3228;
  float _3229;
  float _3230;
  float _3234;
  float _3235;
  float _3236;
  int _3261;
  float _3266;
  float _3269;
  float _3276;
  float _3277;
  float _3278;
  float _3284;
  float _3288;
  float _3289;
  float _3290;
  float _3291;
  float _3292;
  float _3293;
  float _3297;
  float _3298;
  int _3300;
  int _3301;
  float _3302;
  float _3303;
  float _3304;
  float _3306;
  int _3310;
  int _3311;
  float _3331;
  float _3332;
  float _3334;
  float _3344;
  float3 _3349;
  float _3356;
  float _3357;
  float _3358;
  bool _3384;
  int _3411;
  float _3427;
  float _3428;
  float _3429;
  float _3434;
  float _3435;
  float _3436;
  float _3445;
  float _3449;
  float _3452;
  float _3453;
  float _3457;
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
  _121 = ((_107.x < 1e-07f) || (_107.x == 1.0f)) || (_112 == 10);
  _122 = (float)((bool)(_121));
  _123 = QuadReadLaneAt(_122, 0);
  _124 = !(_123 == 0.0f);
  _125 = QuadReadLaneAt(_122, 1);
  _126 = !(_125 == 0.0f);
  _127 = QuadReadLaneAt(_122, 2);
  _128 = !(_127 == 0.0f);
  _129 = QuadReadLaneAt(_122, 3);
  _130 = !(_129 == 0.0f);
  if (!(((_124 && _126) && _128) && _130)) {
    _137 = ((_124 || _126) || _128) || _130;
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
    _307 = _305 || _306;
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
      if (!(((uint)_112 < (uint)21) || (_112 == 107))) {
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
    bool __defer_350_371 = false;
    if (_341) {
      if ((uint)_112 < (uint)20) {
        _380 = 0.0h;
      } else {
        _372 = ((uint)_112 < (uint)19);
        if ((_112 == 65) || (((_112 == 107) || (_112 == 96)) || _372)) {
          _380 = 0.0h;
        } else {
          _380 = (half)(select(_307, 0.0f, (half)(half(((float)((uint)((uint)(_139.y & 255)))) * 0.003921569f))));
        }
      }
    } else {
      if ((uint)_112 > (uint)10) {
        _380 = 0.0h;
      } else {
        _372 = false;
        if ((_112 == 65) || (((_112 == 107) || (_112 == 96)) || _372)) {
          _380 = 0.0h;
        } else {
          _380 = (half)(select(_307, 0.0f, (half)(half(((float)((uint)((uint)(_139.y & 255)))) * 0.003921569f))));
        }
      }
    }
    if (__defer_350_371) {
      if ((_112 == 65) || (((_112 == 107) || (_112 == 96)) || _372)) {
        _380 = 0.0h;
      } else {
        _380 = (half)(select(_307, 0.0f, (half)(half(((float)((uint)((uint)(_139.y & 255)))) * 0.003921569f))));
      }
    }
    _382 = (_104 * 2.0f) + -1.0f;
    _384 = 1.0f - (_105 * 2.0f);
    _386 = _invViewProjRelative[0].x;
    _387 = _invViewProjRelative[1].x;
    _388 = _invViewProjRelative[2].x;
    _389 = _invViewProjRelative[3].x;
    _391 = _invViewProjRelative[0].y;
    _392 = _invViewProjRelative[1].y;
    _393 = _invViewProjRelative[2].y;
    _394 = _invViewProjRelative[3].y;
    _396 = _invViewProjRelative[0].z;
    _397 = _invViewProjRelative[1].z;
    _398 = _invViewProjRelative[2].z;
    _399 = _invViewProjRelative[3].z;
    _401 = _invViewProjRelative[0].w;
    _402 = _invViewProjRelative[1].w;
    _403 = _invViewProjRelative[2].w;
    _404 = _invViewProjRelative[3].w;
    _420 = mad(_399, _115, mad(_394, _384, (_389 * _382))) + _404;
    _421 = (mad(_396, _115, mad(_391, _384, (_386 * _382))) + _401) / _420;
    _422 = (mad(_397, _115, mad(_392, _384, (_387 * _382))) + _402) / _420;
    _423 = (mad(_398, _115, mad(_393, _384, (_388 * _382))) + _403) / _420;
    _425 = rsqrt(dot(float3(_421, _422, _423), float3(_421, _422, _423)));  // [sem: invLength]
    _427 = ((uint)(_110.x & 24) > (uint)23);  // [sem: _3__36__0__0__g_stencil_load_derived]
    if (_427) {
      if (_306) {
        _433 = float(saturate(_272));
      } else {
        _433 = 0.0f;
      }
      _435 = (uint)((half)(_271 * 255.0h));
      if (_180) {
        _444 = select(((_435 & 128) != 0), 1.0f, 0.0f);
        _445 = (((float)((uint)((uint)(_435 & 127)))) * 0.007874016f);
      } else {
        _444 = 0.0f;
        _445 = 0.0f;
      }
      _446 = half(_445);
      _448 = (_446 > 0.99902344h);
      _453 = _444;
      _454 = _433;
      _455 = _446;
      _456 = (half)(select(_307, 0.010002136f, _272));
      _457 = (half)(select(_448, 1.0f, _302));
      _458 = (half)(select(_448, 1.0f, _303));
      _459 = (half)(select(_448, 1.0f, _304));
    } else {
      _453 = 0.0f;
      _454 = 0.0f;
      _455 = _380;
      _456 = _272;
      _457 = _302;
      _458 = _303;
      _459 = _304;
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
      float3 _rndx_fcBaseColor = float3(float(_457), float(_458), float(_459));
      half4 _rndx_fcShadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_94, _96, 0));
      float _rndx_fcShadowVis = saturate(dot(float3(_rndx_fcShadow.xyz), float3(0.2126f, 0.7152f, 0.0722f)));
      float3 _rndx_fcCorrected = FoliageColorCorrect(_rndx_fcBaseColor, _sunDirection.xyz, _rndx_fcShadowVis, float3(1.0f, 1.0f, 1.0f));
      float3 _rndx_fscColor = FoliageSelectiveColor(_rndx_fcCorrected);
      _457 = half(_rndx_fscColor.x);
      _458 = half(_rndx_fscColor.y);
      _459 = half(_rndx_fscColor.z);
    }
    // RenoDX: <<< [Patch: FoliageColorCorrect]
    _460 = float(_278);
    _461 = float(_279);
    _462 = float(_280);
    _463 = _425 * _421;
    _464 = -0.0f - _463;
    _465 = _425 * _422;
    _466 = -0.0f - _465;
    _467 = _425 * _423;
    _468 = -0.0f - _467;
    _470 = saturate(dot(float3(_464, _466, _468), float3(_460, _461, _462)));  // [sem: expr_sat]
    _471 = _110.x & 128;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _472 = (_471 == 0);
    if (_472) {
      bool __defer_473_489 = false;
      if ((uint)_112 > (uint)51) {
        if (!(((_110.x & 125) == 105) || ((uint)_112 < (uint)68))) {
          __defer_473_489 = true;
        } else {
          _492 = true;
        }
      } else {
        if ((uint)_112 > (uint)10) {
          if ((uint)_112 < (uint)20) {
            if (_202 == 14) {
              __defer_473_489 = true;
            } else {
              _492 = true;
            }
          } else {
            if (!((_110.x & 125) == 105)) {
              __defer_473_489 = true;
            } else {
              _492 = true;
            }
          }
        } else {
          __defer_473_489 = true;
        }
      }
      if (__defer_473_489) {
        _492 = (_112 == 98);
      }
    } else {
      _492 = true;
    }
    [branch]
    if (_427) {
      _501 = (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(_94, _96, 0)))).x) & 16777215)))) * 5.960465e-08f);
    } else {
      _501 = _107.x;
    }
    _503 = _projToPrevProj[0].x;
    _504 = _projToPrevProj[1].x;
    _505 = _projToPrevProj[3].x;
    _507 = _projToPrevProj[0].y;
    _508 = _projToPrevProj[1].y;
    _509 = _projToPrevProj[3].y;
    _511 = _projToPrevProj[0].z;
    _512 = _projToPrevProj[1].z;
    _513 = _projToPrevProj[3].z;
    _515 = _projToPrevProj[0].w;
    _516 = _projToPrevProj[1].w;
    _517 = _projToPrevProj[3].w;
    _529 = mad(_513, _501, mad(_509, _384, (_505 * _382))) + _517;
    if (_492) {
      _536 = __3__36__0__0__g_velocity.Load(int3(_94, _96, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _542 = (_536.x * 2.0f);
      _543 = (_536.y * 2.0f);
    } else {
      _542 = (((mad(_511, _501, mad(_507, _384, (_503 * _382))) + _515) / _529) - _382);
      _543 = (((mad(_512, _501, mad(_508, _384, (_504 * _382))) + _516) / _529) - _384);
    }
    _545 = _nearFarProj.x;
    _547 = _545 / max(1e-07f, _501);
    _548 = _542 * 0.5f;
    _549 = _543 * 0.5f;
    _550 = _548 + _104;
    _551 = _105 - _549;
    _559 = select((((_550 < 0.0f) || (_550 > 1.0f)) || ((_551 < 0.0f) || (_551 > 1.0f))), 1.0f, 0.0f);
    _561 = _bufferSizeAndInvSize.x;
    _562 = _bufferSizeAndInvSize.y;
    _565 = (_561 * _550) + -0.5f;
    _566 = (_562 * _551) + -0.5f;
    _569 = (int)(floor(_565));
    _570 = (int)(floor(_566));
    _571 = (float)((int)(_569));
    _572 = (float)((int)(_570));
    _575 = _bufferSizeAndInvSize.z;
    _576 = _bufferSizeAndInvSize.w;
    _577 = (_571 + 0.5f) * _575;
    _578 = (_572 + 0.5f) * _576;
    _581 = __3__36__0__0__g_depthOpaquePrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_577, _578));  // [sem: _3__36__0__0__g_depthOpaquePrev_gather]
    _604 = mad(((uint)((uint)(_581.w)) >> 24), 16777216, mad(((uint)((uint)(_581.z)) >> 24), 65536, mad(((uint)((uint)(_581.y)) >> 24), 256, ((uint)((uint)(_581.x)) >> 24))));
    if (_472) {
      bool __defer_605_623 = false;
      if ((uint)_112 > (uint)51) {
        if (!((_112 == 98) || (((_110.x & 125) == 105) || ((uint)_112 < (uint)68)))) {
          __defer_605_623 = true;
        } else {
          _634 = 0.0f;
        }
      } else {
        if ((uint)_112 > (uint)10) {
          if ((uint)_112 < (uint)20) {
            if (_202 == 14) {
              __defer_605_623 = true;
            } else {
              _634 = 0.0f;
            }
          } else {
            if (!((_110.x & 125) == 105)) {
              __defer_605_623 = true;
            } else {
              _634 = 0.0f;
            }
          }
        } else {
          __defer_605_623 = true;
        }
      }
      if (__defer_605_623) {
        _625 = _diffViewPosAccurate.x;
        _626 = _diffViewPosAccurate.y;
        _627 = _diffViewPosAccurate.z;
        _629 = _viewDir.x;
        _630 = _viewDir.y;
        _631 = _viewDir.z;
        _634 = dot(float3(_629, _630, _631), float3(_625, _626, _627));
      }
    } else {
      _634 = 0.0f;
    }
    _640 = _screenPercentage.x;
    _641 = _screenPercentage.y;
    _642 = _640 * 2.0f;
    _643 = _642 * abs(_104 + -0.5f);
    _644 = _641 * 2.0f;
    _645 = _644 * abs(_105 + -0.5f);
    _649 = sqrt(dot(float2(_643, _645), float2(_643, _645)) + 1.0f) * _547;
    _666 = _642 * abs(_550 + -0.5f);
    _667 = _644 * abs(_551 + -0.5f);
    _670 = sqrt(dot(float2(_666, _667), float2(_666, _667)) + 1.0f);
    _685 = ((uint)((int)(_112) + (int)(-97)) < (uint)2) || _351;
    _687 = _547 * _547;
    _689 = (_687 * select(_685, 0.5f, 0.2f)) + 1.0f;
    _692 = (int)(_112) + (int)(-52);
    _693 = ((uint)_692 < (uint)16);
    if (_693) {
      _696 = _diffViewPosAccurate.x;
      _697 = _diffViewPosAccurate.y;
      _698 = _diffViewPosAccurate.z;
      _712 = (1000.0f - (saturate((float)((bool)((sqrt(((_696 * _696) + (_697 * _697)) + (_698 * _698)) * 50.0f) > 1.0f))) * 875.0f));
    } else {
      _712 = 50.0f;
    }
    _718 = _temporalReprojectionParams.y;
    _720 = select(_693, 0.0f, ((max(0.0f, (_547 + -1.0f)) * 0.1f) * _718));
    _725 = max(0.0f, (abs(_649 - (_670 * ((_545 / max(1e-07f, (((float)((uint)((uint)(_581.x & 16777215)))) * 5.960465e-08f))) - _634))) - _720));
    _726 = max(0.0f, (abs(_649 - (_670 * ((_545 / max(1e-07f, (((float)((uint)((uint)(_581.y & 16777215)))) * 5.960465e-08f))) - _634))) - _720));
    _727 = max(0.0f, (abs(_649 - (_670 * ((_545 / max(1e-07f, (((float)((uint)((uint)(_581.z & 16777215)))) * 5.960465e-08f))) - _634))) - _720));
    _728 = max(0.0f, (abs(_649 - (_670 * ((_545 / max(1e-07f, (((float)((uint)((uint)(_581.w & 16777215)))) * 5.960465e-08f))) - _634))) - _720));
    _729 = _725 * _725;
    _730 = _726 * _726;
    _731 = _727 * _727;
    _732 = _728 * _728;
    _734 = (-1.442695f / ((_687 * 0.1f) + 1.0f)) * select(_685, 0.2f, _712);
    _747 = select((_729 > _689), 0.0f, exp2(_729 * _734));
    _748 = select((_730 > _689), 0.0f, exp2(_730 * _734));
    _749 = select((_731 > _689), 0.0f, exp2(_731 * _734));
    _750 = select((_732 > _689), 0.0f, exp2(_732 * _734));
    if (!_427) {
      _754 = (_202 == 66) || (_112 == 53);
      _755 = _604 & 127;
      _756 = _604 & 32512;
      _757 = _604 & 8323072;
      _758 = _604 & 2130706432;
      _780 = ((uint)((int)(_755) + (int)(-52)) < (uint)16);
      _782 = ((uint)((uint)(_604)) >> 8) & 127;
      _784 = ((uint)((int)(_782) + (int)(-52)) < (uint)16);
      _786 = ((uint)((uint)(_604)) >> 16) & 127;
      _788 = ((uint)((int)(_786) + (int)(-52)) < (uint)16);
      _790 = ((uint)((uint)(_604)) >> 24) & 127;
      _792 = ((uint)((int)(_790) + (int)(-52)) < (uint)16);
      _805 = (_471 != 0) || _693;
      _814 = (_112 == 6);
      _836 = ((uint)((int)(_112) + (int)(-105)) < (uint)3);
      _894 = (_747 * ((float)((bool)((_754 || ((_755 != 53) && ((_604 & 126) != 66))) && (!((_805 ^ (((_604 & 128) != 0) || _780)) || ((_814 ^ (_755 == 6)) || ((_693 ^ _780) || (_836 ^ ((_755 == 107) || ((uint)((int)(_755) + (int)(-105)) < (uint)2)))))))))));
      _895 = (_748 * ((float)((bool)((_754 || ((_756 != 13568) && ((_604 & 32256) != 16896))) && (!((_805 ^ (((_604 & 32768) != 0) || _784)) || ((_814 ^ (_756 == 1536)) || ((_693 ^ _784) || (_836 ^ (((_604 & 32000) == 26880) || (_756 == 27136)))))))))));
      _896 = (_749 * ((float)((bool)((_754 || ((_757 != 3473408) && ((_604 & 8257536) != 4325376))) && (!((_805 ^ (((_604 & 8388608) != 0) || _788)) || ((_814 ^ (_757 == 393216)) || ((_693 ^ _788) || (_836 ^ (((_604 & 8192000) == 6881280) || (_757 == 6946816)))))))))));
      _897 = (_750 * ((float)((bool)((_754 || ((_758 != 889192448) && ((_604 & 2113929216) != 1107296256))) && (!((_805 ^ (((int)_604 < (int)0) || _792)) || ((_814 ^ (_758 == 100663296)) || ((_693 ^ _792) || (_836 ^ (((_604 & 2097152000) == 1761607680) || (_758 == 1778384896)))))))))));
      _898 = ((int)(uint)((int)(((_758 == 671088640) || ((uint)((int)(_790) + (int)(-12)) < (uint)9)) || (((_757 == 2621440) || ((uint)((int)(_786) + (int)(-12)) < (uint)9)) || (((_755 == 40) || ((uint)((int)(_755) + (int)(-12)) < (uint)9)) || ((_756 == 10240) || ((uint)((int)(_782) + (int)(-12)) < (uint)9)))))));
    } else {
      _894 = _747;
      _895 = _748;
      _896 = _749;
      _897 = _750;
      _898 = 0;
    }
    _900 = __3__36__0__0__g_sceneNormalPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_577, _578));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather]
    _919 = min(1.0f, ((((float)((uint)((uint)(_900.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _920 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_900.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _921 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_900.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _923 = rsqrt(dot(float3(_919, _920, _921), float3(_919, _920, _921)));  // [sem: invLength]
    _928 = saturate(dot(float3(_460, _461, _462), float3((_923 * _919), (_923 * _920), (_923 * _921))));  // [sem: expr_sat]
    _943 = min(1.0f, ((((float)((uint)((uint)(_900.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _944 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_900.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _945 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_900.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _947 = rsqrt(dot(float3(_943, _944, _945), float3(_943, _944, _945)));  // [sem: invLength]
    _952 = saturate(dot(float3(_460, _461, _462), float3((_947 * _943), (_947 * _944), (_947 * _945))));  // [sem: expr_sat]
    _967 = min(1.0f, ((((float)((uint)((uint)(_900.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _968 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_900.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _969 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_900.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _971 = rsqrt(dot(float3(_967, _968, _969), float3(_967, _968, _969)));  // [sem: invLength]
    _976 = saturate(dot(float3(_460, _461, _462), float3((_971 * _967), (_971 * _968), (_971 * _969))));  // [sem: expr_sat]
    _991 = min(1.0f, ((((float)((uint)((uint)(_900.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _992 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_900.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _993 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_900.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _995 = rsqrt(dot(float3(_991, _992, _993), float3(_991, _992, _993)));  // [sem: invLength]
    _1000 = saturate(dot(float3(_460, _461, _462), float3((_995 * _991), (_995 * _992), (_995 * _993))));  // [sem: expr_sat]
    _1001 = (_202 == 66);
    _1003 = (_112 == 53);
    _1005 = select((_1003 || (_1001 || _685)), 0.01f, 1.0f);
    _1022 = _565 - _571;
    _1023 = _566 - _572;
    _1024 = 1.0f - _1022;
    _1025 = 1.0f - _1023;
    _1030 = (_1024 * _1023) * _894;
    _1032 = (_1023 * _1022) * _895;
    _1034 = (_1025 * _1022) * _896;
    _1036 = (_1025 * _1024) * _897;
    _1038 = saturate(select(_427, 1.0f, (pow(_976, _1005))) * _1030);  // [sem: expr_sat]
    _1039 = saturate(select(_427, 1.0f, (pow(_1000, _1005))) * _1032);  // [sem: expr_sat]
    _1040 = saturate(select(_427, 1.0f, (pow(_952, _1005))) * _1034);  // [sem: expr_sat]
    _1041 = saturate(select(_427, 1.0f, (pow(_928, _1005))) * _1036);  // [sem: expr_sat]
    _1044 = asint(__3__37__0__0__g_structureCounterBuffer.Load(8));
    _1045 = WaveReadLaneFirst(_1044);
    [branch]
    if (!(_1045 == 0)) {
      _1053 = (((uint)(__3__36__0__0__g_tiledManyLightsMasks.Load(int3(((int)(_94) >> 5), ((int)(_96) >> 5), 0)))).x) & 4;
      _1055 = (uint)((uint)(_1053)) >> 2;
      if (!(_1053 == 0)) {
        _1063 = max((saturate(dot(float3(_358, _359, _360), float3(0.212671f, 0.71516f, 0.072169f)) * 0.01f) * 0.875f), _559);
        _1064 = _1055;
      } else {
        _1063 = _559;
        _1064 = _1055;
      }
    } else {
      _1063 = _559;
      _1064 = 0;
    }
    _1066 = _temporalReprojectionParams.w;
    _1068 = _environmentLightingHistory[1].w;
    _1071 = _renderParams.y;
    _1074 = saturate(max(_1063, ((_1068 + _1066) + _1071)));  // [sem: expr_sat]
    _1075 = (uint)((uint)(_570)) + (uint)(1);
    _1077 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_569, _1075, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1082 = (uint)((uint)(_569)) + (uint)(1);
    _1083 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1082, _1075, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1088 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1082, _570, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1093 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_569, _570, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1098 = dot(float4(_1038, _1039, _1040, _1041), float4(1.0f, 1.0f, 1.0f, 1.0f));
    // [sem: expr_sat]
    _1107 = saturate(dot(float4(_1038, _1039, _1040, _1041), float4(float(_1077.w), float(_1083.w), float(_1088.w), float(_1093.w))) * (1.0f / max(1.0f, _1098)));
    _1112 = sqrt((_543 * _543) + (_542 * _542)) * 50.0f;
    if (_693) {
      _1121 = saturate(1.0f - _1112);  // [sem: expr_sat]
    } else {
      _1121 = (1.0f - (saturate(_1112) * 0.5f));  // [sem: expr_sat]
    }
    _1123 = _bufferSizeAndInvSize.w;
    _1125 = max(1.0f, (_1123 * 2160.0f));
    _1126 = select(_305, 1.0f, _1107);
    _1129 = __3__36__0__0__g_manyLightsMoments.SampleLevel(__3__40__0__0__g_sampler, float2(_104, _105), 0.0f);  // [sem: _3__36__0__0__g_manyLightsMoments_sampleLod]
    _1134 = saturate(_1129.w);  // [sem: expr_sat]
    _1137 = 1.0f / max(1e-06f, _1098);
    _1139 = _1137 * _1038;
    _1140 = _1137 * _1039;
    _1141 = _1137 * _1040;
    _1142 = _1137 * _1041;
    if (!((_1137 * _1098) == 0.0f)) {
      _1155 = _renderParams.z;
      // [sem: expr_sat]
      _1160 = saturate(saturate(max(_1074, (1.0f / ((min(31.0f, ((_1121 * 15.0f) * _1125)) * saturate((_1126 * _1126) * 4.0f)) + 1.0f))) + _1155));
    } else {
      _1160 = 1.0f;  // [sem: expr_sat]
    }
    _1201 = _exposure4.x;
    _1202 = 1.0f / _1201;
    _1203 = _exposure4.y;
    _1219 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1142 * float(_1093.x)) + ((_1141 * float(_1088.x)) + ((_1139 * float(_1077.x)) + (_1140 * float(_1083.x))))))) * _1203)))));
    _1220 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1142 * float(_1093.y)) + ((_1141 * float(_1088.y)) + ((_1139 * float(_1077.y)) + (_1140 * float(_1083.y))))))) * _1203)))));
    _1221 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1142 * float(_1093.z)) + ((_1141 * float(_1088.z)) + ((_1139 * float(_1077.z)) + (_1140 * float(_1083.z))))))) * _1203)))));
    if (_1071 == 0.0f) {
      _1224 = dot(float3(_1219, _1220, _1221), float3(0.212671f, 0.71516f, 0.072169f));
      _1240 = ((min(_1224, _1129.y) / max(1e-06f, _1224)) * _1134) + saturate(1.0f - _1134);
      _1245 = saturate(((_1134 * 0.5f) * saturate(((_1129.x - _1224) * 2.0f) / max(1e-06f, _1129.x))) + _1160);  // [sem: expr_sat]
      _1246 = (_1240 * _1219);
      _1247 = (_1240 * _1220);
      _1248 = (_1240 * _1221);
    } else {
      _1245 = _1160;  // [sem: expr_sat]
      _1246 = _1219;
      _1247 = _1220;
      _1248 = _1221;
    }
    if (!_305) {
      _1253 = saturate(_1107 + 0.0625f);  // [sem: expr_sat]
    } else {
      _1253 = 0.0f;  // [sem: expr_sat]
    }
    _1260 = ((_358 - _1246) * _1245) + _1246;
    _1261 = ((_359 - _1247) * _1245) + _1247;
    _1262 = ((_360 - _1248) * _1245) + _1248;
    __3__38__0__1__g_diffuseResultUAV[int2(_94, _96)] = float4((half)(half(_1260)), (half)(half(_1261)), (half)(half(_1262)), (half)(half(_1253)));
    _1269 = float(_457);
    _1270 = float(_458);
    _1271 = float(_459);
    if (_112 == 52) {
      _1278 = saturate(((_1270 + _1269) + _1271) * 1.2f);  // [sem: expr_sat]
    } else {
      _1278 = 1.0f;  // [sem: expr_sat]
    }
    _1279 = float(_455);
    _1285 = (0.7f / min(max(max(max(_1269, _1270), _1271), 0.01f), 0.7f)) * _1278;
    _1295 = (((_1285 * _1269) + -0.04f) * _1279) + 0.04f;
    _1296 = (((_1285 * _1270) + -0.04f) * _1279) + 0.04f;
    _1297 = (((_1285 * _1271) + -0.04f) * _1279) + 0.04f;
    _1299 = select(_427, 1.0f, float(_362.y));
    if (!_427) {
      _1304 = (half)(saturate((half)(1.0h - (half)(_362.x))));  // [sem: _3__36__0__0__g_sceneAO_load_derived]
    } else {
      _1304 = 1.0h;  // [sem: _3__36__0__0__g_sceneAO_load_derived]
    }
    _1305 = float(_1304);
    if (!((_202 == 96) || (_112 == 98))) {
      if ((uint)((int)(_112) + (int)(-105)) < (uint)2) {
        _1317 = _180;
        _1324 = (half)(select(((_112 == 65) || ((_112 == 107) || _1317)), 0.0f, _455));
      } else {
        if (!((uint)((int)(_112) + (int)(-11)) < (uint)9)) {
          _1317 = false;
          _1324 = (half)(select(((_112 == 65) || ((_112 == 107) || _1317)), 0.0f, _455));
        } else {
          _1324 = 0.0h;
        }
      }
    } else {
      _1324 = 0.0h;
    }
    _1325 = float(_456);
    _1326 = max(0.1f, _1325);
    _1330 = (_423 * _423) + (_421 * _421);
    [branch]
    if (_456 < 0.099975586h) {
      _1342 = ((__3__36__0__0__g_specularRayHitDistance.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_104, _105), 0.0f)).x);
    } else {
      _1342 = min(1000.0f, (sqrt(_1330 + (_422 * _422)) * 2.0f));
    }
    _1345 = _nearFarProj.x;
    _1346 = _1345 / (_1342 + _116);
    _1348 = _projToPrevProj[0].x;
    _1349 = _projToPrevProj[1].x;
    _1350 = _projToPrevProj[3].x;
    _1352 = _projToPrevProj[0].y;
    _1353 = _projToPrevProj[1].y;
    _1354 = _projToPrevProj[3].y;
    _1356 = _projToPrevProj[0].z;
    _1357 = _projToPrevProj[1].z;
    _1358 = _projToPrevProj[3].z;
    _1360 = _projToPrevProj[0].w;
    _1361 = _projToPrevProj[1].w;
    _1362 = _projToPrevProj[3].w;
    _1364 = mad(_1352, _384, (_1348 * _382));
    _1368 = mad(_1353, _384, (_1349 * _382));
    _1372 = mad(_1354, _384, (_1350 * _382));
    _1374 = mad(_1358, _1346, _1372) + _1362;
    _1382 = mad(_1358, _107.x, _1372) + _1362;
    _1383 = (mad(_1356, _107.x, _1364) + _1360) / _1382;
    _1384 = (mad(_1357, _107.x, _1368) + _1361) / _1382;
    _1385 = _1383 - _382;
    _1386 = _1384 - _384;
    _1387 = ((mad(_1356, _1346, _1364) + _1360) / _1374) - _1383;
    _1388 = ((mad(_1357, _1346, _1368) + _1361) / _1374) - _1384;
    _1395 = _renderParams.y;
    _1399 = select((_306 || (_203 || (_1395 > 0.0f))), 1.0f, _1299);
    _1400 = _1399 * _337.x;
    _1401 = _1399 * _337.y;
    _1402 = _1399 * _337.z;
    _1403 = float(_1324);
    _1405 = _cavityParams.y;
    _1408 = min(max((_1405 + -1.0f), 0.0f), 2.0f);
    // [sem: expr_sat]
    _1434 = saturate(saturate(1.0f - (((_1403 * _116) / max(0.001f, _470)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_1408 * 0.075f)) + max(0.02f, _1325)) + (saturate(_116 * 0.025f) * 0.1f)) * min(max((_116 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_1403) * 0.75f)));
    if (_112 == 64) {
      _1443 = ((saturate(_116 * 0.25f) * (_1434 + -0.39990234f)) + 0.39990234f);
    } else {
      _1443 = _1434;
    }
    _1445 = (_1408 * 16.0f) + 16.0f;
    _1451 = select((_1408 > 1.0f), 0.0f, saturate((1.0f / _1445) * (_116 - _1445)));
    _1452 = (_112 == 105);
    if (_1452) {
      _1460 = 1.0f;
      _1464 = select((_112 == 65), 0.0f, _1460);
    } else {
      if (!_427) {
        _1460 = select((_112 == 107), 1.0f, ((_1451 + _1443) - (_1451 * _1443)));
        _1464 = select((_112 == 65), 0.0f, _1460);
      } else {
        _1464 = 0.0f;
      }
    }
    _1466 = _lightingParams.y;
    _1470 = saturate(_116 * 0.0625f);  // [sem: expr_sat]
    // [sem: expr_sat]
    _1474 = saturate(1.0f - (select((_1466 == 0.0f), 0.0f, _1464) * _1470)) * saturate(sqrt((_1388 * _1388) + (_1387 * _1387)));
    bool __defer_1463_1482 = false;
    if ((uint)_112 > (uint)51) {
      if (((uint)_112 < (uint)68) && (_1001 || _1003)) {
        __defer_1463_1482 = true;
      } else {
        _1485 = _1326;
      }
    } else {
      if (_1001) {
        __defer_1463_1482 = true;
      } else {
        _1485 = _1326;
      }
    }
    if (__defer_1463_1482) {
      _1485 = max(0.9f, _1326);
    }
    _1486 = _1485 * _1485;
    _1487 = _1486 * _1486;
    _1500 = (((_1487 * _976) - _976) * _976) + 1.0f;
    _1501 = (((_1487 * _1000) - _1000) * _1000) + 1.0f;
    _1502 = (((_1487 * _952) - _952) * _952) + 1.0f;
    _1503 = (((_1487 * _928) - _928) * _928) + 1.0f;
    _1520 = select(_306, 1.0f, saturate((_1487 / (_1500 * _1500)) * _976));
    _1521 = select(_306, 1.0f, saturate((_1487 / (_1501 * _1501)) * _1000));
    _1522 = select(_306, 1.0f, saturate((_1487 / (_1502 * _1502)) * _952));
    _1523 = select(_306, 1.0f, saturate((_1487 / (_1503 * _1503)) * _928));
    _1543 = (((((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1082, _1075, 0))).x) * saturate(_1032)) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_569, _1075, 0))).x) * saturate(_1030))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1082, _570, 0))).x) * saturate(_1034))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_569, _570, 0))).x) * saturate(_1036));
    _1559 = exp2(log2(saturate(max(((1.0f - _1326) * 0.75f), (1.0f - _470)))) * 0.1f);
    _1561 = (_1326 * _1326) + 1.001f;
    _1577 = select(_306, 1.0f, saturate((_1125 * _1125) * exp2(((((_1474 * 40.0f) * ((_1559 + _1561) / (_1561 - _1559))) + 1.0f) * 0.5f) * log2(saturate(_1326 * 1.5f)))));
    if (((uint)((int)(_112) + (int)(-12)) < (uint)9) || ((_112 == 40) || (_898 != 0))) {
      _1591 = ((saturate(_116 * 0.005f) * (_1577 + -1.0f)) + 1.0f);
      _1592 = false;
      _1593 = max(0.25f, _1543);
    } else {
      _1591 = _1577;
      _1592 = true;
      _1593 = _1543;
    }
    _1594 = _542 - _1385;
    _1595 = _543 - _1386;
    if (_693 || (_492 && _1592)) {
      _1608 = (31.0f - (saturate(sqrt((_1595 * _1595) + (_1594 * _1594)) * 200.0f) * 24.0f));
    } else {
      _1608 = 63.0f;
    }
    _1613 = (_1326 * 3.0f) * saturate(1.0f - (_1474 * 20.0f));
    if (_693) {
      _1617 = max(3.0f, _1613);
    } else {
      _1617 = _1613;
    }
    _1627 = _renderParams.z;
    if (_1627 > 0.0f) {
      _1634 = saturate((_1474 * 200.0f) + 0.125f);  // [sem: expr_sat]
    } else {
      _1634 = 0.0f;  // [sem: expr_sat]
    }
    _1635 = max(max(saturate(_1074), min(0.25f, saturate(max(0.0f, (1.0f / (max(_1617, ((_1593 * _1591) * _1608)) + 1.0f)))))), _1634);
    [branch]
    if (_427) {
      _1642 = _bufferSizeAndInvSize.x;
      _1643 = _bufferSizeAndInvSize.y;
      _1646 = (_1642 * ((_1385 * 0.5f) + _104)) + -0.5f;
      _1647 = (_1643 * (_105 - (_1386 * 0.5f))) + -0.5f;
      _1650 = (int)(floor(_1646));
      _1651 = (int)(floor(_1647));
      _1652 = (float)((int)(_1650));
      _1653 = (float)((int)(_1651));
      _1654 = _1646 - _1652;
      _1655 = _1647 - _1653;
      _1656 = 1.0f - _1654;
      _1657 = 1.0f - _1655;
      _1658 = _1657 * _1656;
      _1659 = _1657 * _1654;
      _1660 = _1656 * _1655;
      _1661 = _1655 * _1654;
      [branch]
      if (_306) {
        _1664 = _bufferSizeAndInvSize.w;
        _1667 = _bufferSizeAndInvSize.z;
        // [sem: _3__36__0__0__g_stencilPrev_gather]
        _1683 = __3__36__0__0__g_stencilPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(((_1652 + 0.5f) * _1667), ((_1653 + 0.5f) * _1664)));
        _1690 = mad(_1683.w, 16777216, mad(_1683.z, 65536, mad(_1683.y, 256, _1683.x)));
        // [sem: expr_sat]
        _1719 = saturate(((float)((bool)(((uint)(_1690 & 24) > (uint)23) && ((_1690 & 127) != 24)))) * saturate((_1520 * _894) * _1660));
        // [sem: expr_sat]
        _1720 = saturate(((float)((bool)(((uint)(_1690 & 6144) > (uint)5888) && ((_1690 & 32512) != 6144)))) * saturate((_1521 * _895) * _1661));
        // [sem: expr_sat]
        _1721 = saturate(((float)((bool)(((uint)(_1690 & 1572864) > (uint)1507328) && ((_1690 & 8323072) != 1572864)))) * saturate((_1522 * _896) * _1659));
        // [sem: expr_sat]
        _1722 = saturate(((float)((bool)(((uint)(_1690 & 402653184) > (uint)385875968) && ((_1690 & 2130706432) != 402653184)))) * saturate((_1523 * _897) * _1658));
        _1747 = max(saturate(min(max(((_454 / (((_116 * _116) * 0.005f) + 1.0f)) + (_1474 * 500.0f)), 0.03125f), 0.5f) + _1635), saturate(1.0f - dot(float4(_1719, _1720, _1721, _1722), float4(1.0f, 1.0f, 1.0f, 1.0f))));
        _1748 = _1650;
        _1749 = _1651;
        _1750 = _1719;  // [sem: expr_sat]
        _1751 = _1720;  // [sem: expr_sat]
        _1752 = _1721;  // [sem: expr_sat]
        _1753 = _1722;  // [sem: expr_sat]
      } else {
        _1747 = (saturate((sqrt((_1386 * _1386) + (_1385 * _1385)) * 50.0f) + 0.125f) * 0.875f);
        _1748 = _1650;
        _1749 = _1651;
        _1750 = _1660;  // [sem: expr_sat]
        _1751 = _1661;  // [sem: expr_sat]
        _1752 = _1659;  // [sem: expr_sat]
        _1753 = _1658;  // [sem: expr_sat]
      }
    } else {
      _1747 = _1635;
      _1748 = _569;
      _1749 = _570;
      _1750 = saturate(_1520 * _1030);  // [sem: expr_sat]
      _1751 = saturate(_1521 * _1032);  // [sem: expr_sat]
      _1752 = saturate(_1522 * _1034);  // [sem: expr_sat]
      _1753 = saturate(_1523 * _1036);  // [sem: expr_sat]
    }
    _1754 = (uint)((uint)(_1749)) + (uint)(1);
    _1756 = __3__36__0__0__g_specularResultPrev.Load(int3(_1748, _1754, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _1769 = (uint)((uint)(_1748)) + (uint)(1);
    _1770 = __3__36__0__0__g_specularResultPrev.Load(int3(_1769, _1754, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _1787 = __3__36__0__0__g_specularResultPrev.Load(int3(_1769, _1749, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _1804 = __3__36__0__0__g_specularResultPrev.Load(int3(_1748, _1749, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _1833 = 1.0f / max(((_1470 * 0.000999f) + 1e-06f), dot(float4(_1750, _1751, _1752, _1753), float4(1.0f, 1.0f, 1.0f, 1.0f)));
    _1835 = -0.0f - (min(0.0f, (-0.0f - ((((float(_1756.x) * _1750) + (float(_1770.x) * _1751)) + (float(_1787.x) * _1752)) + (float(_1804.x) * _1753)))) * _1833);
    _1837 = -0.0f - (min(0.0f, (-0.0f - ((((float(_1756.y) * _1750) + (float(_1770.y) * _1751)) + (float(_1787.y) * _1752)) + (float(_1804.y) * _1753)))) * _1833);
    _1839 = -0.0f - (min(0.0f, (-0.0f - ((((float(_1756.z) * _1750) + (float(_1770.z) * _1751)) + (float(_1787.z) * _1752)) + (float(_1804.z) * _1753)))) * _1833);
    _1840 = _1833 * min(0.0f, (-0.0f - ((((float(_1756.w) * _1750) + (float(_1770.w) * _1751)) + (float(_1787.w) * _1752)) + (float(_1804.w) * _1753))));
    _1849 = max(_1747, select(_693, 0.0f, (saturate(max(0.0f, saturate(((1.0f - _1299) - _1305) * 2.0f))) * 0.25f)));
    if (_1395 == 0.0f) {
      _1852 = dot(float3(_1835, _1837, _1839), float3(0.212671f, 0.71516f, 0.072169f));
      _1853 = dot(float3(_1400, _1401, _1402), float3(0.212671f, 0.71516f, 0.072169f));
      _1855 = 1.0f / max(1e-06f, _1853);
      _1862 = ((min(_1852, _1129.z) / max(1e-09f, _1852)) * _1134) + saturate(1.0f - _1134);
      _1894 = max(max(max(_1849, ((_1134 * 0.5f) * saturate((((_1325 * 1000.0f) * _1474) * ((float(1.0h / ((half)(8.0h - ((half)(_456 * 7.0h))))) * _1129.z) - _1852)) / max(1e-06f, _1129.z)))), (saturate(((_1852 - _1853) * _1474) * _1855) * 0.875f)), (saturate((_1852 - (_1853 * 4.0f)) * _1855) * 0.25f));
      _1895 = (_1862 * _1835);
      _1896 = (_1862 * _1837);
      _1897 = (_1862 * _1839);
    } else {
      _1894 = _1849;
      _1895 = _1835;
      _1896 = _1837;
      _1897 = _1839;
    }
    _1900 = _temporalReprojectionParams.w;
    _1902 = _environmentLightingHistory[1].w;
    _1905 = saturate(max(min(0.875f, _1894), (_1902 + _1900)));  // [sem: expr_sat]
    _1906 = _1895 * _1203;
    _1907 = _1896 * _1203;
    _1908 = _1897 * _1203;
    _1921 = ((max(0.001f, _1305) + _1840) * _1905) - _1840;
    _1931 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_1905 * (_1400 - _1906)) + _1906))));
    _1932 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_1905 * (_1401 - _1907)) + _1907))));
    _1933 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_1905 * (_1402 - _1908)) + _1908))));
    __3__38__0__1__g_specularResultUAV[int2(_94, _96)] = float4((half)(half(_1931)), (half)(half(_1932)), (half)(half(_1933)), (half)(half(_1921)));
    __3__38__0__1__g_specularSampleCountUAV[int2(_94, _96)] = saturate((_1593 * 0.984375f) + 0.015625f);
    _1943 = select(_427, 0.0f, _1921);
    _1948 = float(half(lerp(_1943, 1.0f, _1325)));
    _1949 = (_202 == 64);
    _1951 = ((int)(uint)(_181)) ^ 1;
    if ((_1951 & ((int)(uint)(_1949))) == 0) {
      _1967 = saturate(exp2((_1948 * _1948) * (_116 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _1957 = _cavityParams.z;
      _1967 = select((_1957 > 0.0f), 0.0f, 1.0f);  // [sem: expr_sat]
    }
    _1969 = _cavityParams.x;
    _1970 = (_1969 == 0.0f);
    _1971 = select(_1970, 1.0f, _1967);
    if (_1949) {
      _1977 = (_1971 * _1295);
      _1978 = (_1971 * _1296);
      _1979 = (_1971 * _1297);
    } else {
      _1977 = _1295;
      _1978 = _1296;
      _1979 = _1297;
    }
    // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
    _1984 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _470), (1.0f - _1948)), 0.0f);
    _1995 = select((_1949 || _427), 1.0f, _1971) * _1202;
    if ((uint)_692 > (uint)15) {
      if ((_112 != 7) && (!((_112 == 6) || ((_202 == 106) || (((uint)((int)(_112) + (int)(-27)) < (uint)2) || ((_112 == 26) || (_427 || _1452))))))) {
        _2026 = exp2(log2(_1943) * (saturate(_116 * 0.03125f) + 1.0f));
        _2028 = _viewPos.x;
        _2029 = _viewPos.y;
        _2030 = _viewPos.z;
        _2035 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_104, _105), 0.0f);  // [sem: _3__36__0__0__g_puddleMask_sampleLod]
        bool __branch_chain_2020;
        if ((_112 == 15) || ((_202 == 12) || ((_110.x & 124) == 16))) {
          _2054 = false;
          _2055 = true;
          __branch_chain_2020 = true;
        } else {
          if (!((uint)_112 > (uint)10)) {
            _2054 = true;
            _2055 = _1452;
            __branch_chain_2020 = true;
          } else {
            if ((uint)_112 < (uint)20) {
              _2054 = false;
              _2055 = _1452;
              __branch_chain_2020 = true;
            } else {
              if (!(_112 == 97)) {
                _2054 = (_112 != 107);
                _2055 = _1452;
                __branch_chain_2020 = true;
              } else {
                _2252 = _1279;
                _2253 = _1325;
                _2254 = _1269;
                _2255 = _1270;
                _2256 = _1271;
                __branch_chain_2020 = false;
              }
            }
          }
        }
        if (__branch_chain_2020) {
          if (_2035.w < 1.0f) {
            _2059 = _weatherCheckFlag;
            if ((_2059 & 5) == 5) {
              if (_2035.y < 1.0f) {
                _2065 = (_112 == 36);
                if (!_2065) {
                  _2068 = _climateTextureSize.x;
                  _2069 = _climateTextureSize.y;
                  _2075 = _climateTextureOnePixelMeter.x;
                  _2076 = _climateTextureOnePixelMeter.y;
                  // [sem: _3__36__0__0__g_climateSandTex_sampleLod]
                  _2087 = __3__36__0__0__g_climateSandTex.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_2068) >> 1))) + ((_2028 + _421) / _2075)) / ((float)((int)(_2068)))), (1.0f - ((((float)((int)((int)(_2069) >> 1))) + ((_2030 + _423) / _2076)) / ((float)((int)(_2069)))))), 0.0f);
                  _2093 = _2087.x;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2094 = _2087.y;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2095 = _2087.z;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2096 = _2087.w;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                } else {
                  _2093 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2094 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2095 = 0.1f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2096 = 0.5f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                }
                _2098 = _paramGlobalSand.x;
                _2100 = _paramGlobalSand.y;
                _2103 = 1.0f - saturate(((_2029 + _422) - _2098) / _2100);
                if (!(_2103 <= 0.0f)) {
                  _2106 = saturate(_2026);  // [sem: _2026_sat]
                  _2119 = ((_2094 * 0.33951f) + (_2093 * 0.61312f)) + (_2095 * 0.04737f);
                  _2120 = ((_2094 * 0.91636f) + (_2093 * 0.0702f)) + (_2095 * 0.01345f);
                  _2121 = ((_2094 * 0.10958f) + (_2093 * 0.02062f)) + (_2095 * 0.8698f);
                  _2126 = select(_2055, 1.0f, ((float)((bool)(saturate(dot(float3(_460, _461, _462), float3(0.0f, 1.0f, 0.0f))) > 0.5f))));
                  _2128 = _enableSandAO;
                  bool __defer_2105_2161 = false;
                  if (_2128 == 1) {
                    _2131 = 1.0f - _2035.x;  // [sem: _3__36__0__0__g_puddleMask_sampleLod_derived]
                    if (_2065) {
                      _2162 = ((((_2131 * 10.0f) * _2096) * _2103) * _2106);
                      __defer_2105_2161 = true;
                    } else {
                      _2142 = saturate(_2096 + -0.5f);  // [sem: expr_sat]
                      _2165 = _2119;
                      _2166 = _2120;
                      _2167 = _2121;
                      // [sem: _2162_sat]
                      _2168 = ((((_2142 * 2.0f) * max((_2126 * _2035.x), min((_2106 * ((_2035.x * 7.0f) + 3.0f)), (_2142 * 40.0f)))) + (((_2131 * 10.0f) * _2106) * saturate((0.5f - _2096) * 2.0f))) * _2103);
                    }
                  } else {
                    _2160 = ((_2103 * _2096) * _2035.x) * _2126;
                    if (_2065) {
                      _2162 = _2160;
                      __defer_2105_2161 = true;
                    } else {
                      _2165 = _2119;
                      _2166 = _2120;
                      _2167 = _2121;
                      _2168 = _2160;  // [sem: _2162_sat]
                    }
                  }
                  if (__defer_2105_2161) {
                    _2165 = _2119;
                    _2166 = _2120;
                    _2167 = _2121;
                    _2168 = saturate(_2162);  // [sem: _2162_sat]
                  }
                } else {
                  _2165 = 0.0f;
                  _2166 = 0.0f;
                  _2167 = 0.0f;
                  _2168 = 0.0f;  // [sem: _2162_sat]
                }
                _2172 = ((1.0f - _2035.w) * (1.0f - _2035.y)) * _2168;
                _2173 = (_2172 > 0.0001f);
                if (_2173) {
                  if (_2055) {
                    _2176 = saturate(_2172);  // [sem: _2172_sat]
                    _2203 = (((sqrt(_2165 * _1269) - _1269) * _2176) + _1269);
                    _2204 = (((sqrt(_2166 * _1270) - _1270) * _2176) + _1270);
                    _2205 = (((sqrt(_2167 * _1271) - _1271) * _2176) + _1271);
                  } else {
                    _2203 = ((_2172 * (_2165 - _1269)) + _1269);
                    _2204 = ((_2172 * (_2166 - _1270)) + _1270);
                    _2205 = ((_2172 * (_2167 - _1271)) + _1271);
                  }
                } else {
                  _2203 = _1269;
                  _2204 = _1270;
                  _2205 = _1271;
                }
                if (_2065 && _2173) {
                  if (_2055) {
                    _2220 = (((sqrt(_1325 * 0.25f) - _1325) * saturate(_2172)) + _1325);
                    _2221 = _2203;
                    _2222 = _2204;
                    _2223 = _2205;
                  } else {
                    _2220 = ((_2172 * (0.25f - _1325)) + _1325);
                    _2221 = _2203;
                    _2222 = _2204;
                    _2223 = _2205;
                  }
                } else {
                  _2220 = _1325;
                  _2221 = _2203;
                  _2222 = _2204;
                  _2223 = _2205;
                }
              } else {
                _2220 = _1325;
                _2221 = _1269;
                _2222 = _1270;
                _2223 = _1271;
              }
              _2224 = saturate(_2221);  // [sem: _2221_sat]
              _2225 = saturate(_2222);  // [sem: _2222_sat]
              _2226 = saturate(_2223);  // [sem: _2223_sat]
              _2231 = (_2220 * (1.0f - _2026)) + _2026;
              _2234 = ((_2220 - _2231) * _2035.y) + _2231;
              _2241 = (((_2026 * _2026) * _2035.z) * ((float)((bool)(_2054)))) * saturate(dot(float3(_460, _461, _462), float3(0.0f, 1.0f, 0.0f)));
              _2242 = _2241 * -0.5f;
              _2252 = (_1279 - (_2026 * _1279));
              _2253 = (_2234 - (_2241 * _2234));
              _2254 = ((_2242 * _2224) + _2224);
              _2255 = ((_2242 * _2225) + _2225);
              _2256 = ((_2242 * _2226) + _2226);
            } else {
              _2252 = _1279;
              _2253 = _1325;
              _2254 = _1269;
              _2255 = _1270;
              _2256 = _1271;
            }
          } else {
            _2252 = _1279;
            _2253 = _1325;
            _2254 = _1269;
            _2255 = _1270;
            _2256 = _1271;
          }
        }
        _2263 = (half)(half(_2252));
        _2264 = (half)(half(_2253));
        _2265 = (half)(half(_2254));
        _2266 = (half)(half(_2255));
        _2267 = (half)(half(_2256));
        _2268 = _2026;
      } else {
        _2263 = _455;
        _2264 = _456;
        _2265 = _457;
        _2266 = _458;
        _2267 = _459;
        _2268 = _1943;
      }
    } else {
      _2263 = _455;
      _2264 = _456;
      _2265 = _457;
      _2266 = _458;
      _2267 = _459;
      _2268 = _1943;
    }
    _2270 = __3__36__0__0__g_sceneShadowColor.Load(int3(_94, _96, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    [branch]
    if (_427) {
      _2276 = __3__36__0__0__g_sceneNormal.Load(int3(_94, _96, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      _2292 = min(1.0f, ((((float)((uint)((uint)(_2276.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _2293 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2276.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _2294 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2276.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _2296 = rsqrt(dot(float3(_2292, _2293, _2294), float3(_2292, _2293, _2294)));  // [sem: invLength]
      _2304 = (half)(half(_2296 * _2292));
      _2305 = (half)(half(_2296 * _2293));
      _2306 = (half)(half(_2296 * _2294));
    } else {
      _2304 = _278;
      _2305 = _279;
      _2306 = _280;
    }
    _2308 = _sunDirection.y;
    _2309 = (_2308 > 0.0f);
    bool __branch_chain_2303;
    if (_2309) {
      __branch_chain_2303 = true;
    } else {
      _2312 = _moonDirection.y;
      if (_2308 > _2312) {
        __branch_chain_2303 = true;
      } else {
        __branch_chain_2303 = false;
      }
    }
    if (__branch_chain_2303) {
      _2315 = _sunDirection.x;
      _2316 = _sunDirection.z;
      _2321 = _2315;
      _2322 = _2308;
      _2323 = _2316;
    } else {
      _2318 = _moonDirection.x;
      _2319 = _moonDirection.z;
      _2321 = _2318;
      _2322 = _2312;
      _2323 = _2319;
    }
    bool __defer_2320_2328 = false;
    if (_2309) {
      __defer_2320_2328 = true;
    } else {
      _2326 = _moonDirection.y;
      if (_2308 > _2326) {
        __defer_2320_2328 = true;
      } else {
        _2364 = _precomputedAmbient7.w;
        _2366 = _underwaterLightExtinction;
        if (!(_2366 == 0.0f)) {
          _2370 = _atmosphereSeaBaseline;
          _2372 = _viewPos.y;
          _2373 = _underwaterExtinctionStartDepth;
          _2376 = _underwaterExtinctionEndDepth;
          _2381 = saturate(((_2370 - _2373) - _2372) / (_2376 - _2373));  // [sem: expr_sat]
        } else {
          _2381 = 0.0f;  // [sem: expr_sat]
        }
        _2383 = _underwatertExtinctionScale.x;
        _2388 = _exposure0.x;
        _2390 = _inverseExposureBoostMax;
        _2396 = _moonDirection.x;
        _2397 = _moonDirection.z;
        _2398 = _sunDirection.x;
        _2399 = _sunDirection.z;
        _2405 = ((exp2(((-0.0f - ((_2366 * _2381) * _2383)) / min(_2390, max(1.0f, _2388))) * 1.442695f) * _2364) * (0.5f - (dot(float3(_2398, _2308, _2399), float3(_2396, _2326, _2397)) * 0.5f)));
      }
    }
    if (__defer_2320_2328) {
      _2330 = _precomputedAmbient7.y;
      _2332 = _underwaterLightExtinction;
      if (!(_2332 == 0.0f)) {
        _2336 = _atmosphereSeaBaseline;
        _2338 = _viewPos.y;
        _2339 = _underwaterExtinctionStartDepth;
        _2342 = _underwaterExtinctionEndDepth;
        _2347 = saturate(((_2336 - _2339) - _2338) / (_2342 - _2339));  // [sem: expr_sat]
      } else {
        _2347 = 0.0f;  // [sem: expr_sat]
      }
      _2349 = _underwatertExtinctionScale.x;
      _2354 = _exposure0.x;
      _2356 = _inverseExposureBoostMax;
      _2405 = (exp2(((-0.0f - ((_2332 * _2347) * _2349)) / min(_2356, max(1.0f, _2354))) * 1.442695f) * _2330);
    }
    _2407 = _earthRadius;
    _2409 = _viewPos.x;
    _2410 = _viewPos.y;
    _2411 = _viewPos.z;
    _2412 = _2409 + _421;
    _2414 = (_2407 + _422) + _2410;
    _2415 = _2411 + _423;
    _2421 = sqrt(((_2412 * _2412) + (_2414 * _2414)) + (_2415 * _2415));
    _2426 = dot(float3((_2412 / _2421), (_2414 / _2421), (_2415 / _2421)), float3(_2321, _2322, _2323));
    _2428 = _atmosphereThickness;
    _2432 = min(max(((_2421 - _2407) / _2428), 16.0f), (_2428 + -16.0f));
    _2440 = max(_2432, 0.0f);
    _2447 = (-0.0f - sqrt((_2440 + (_2407 * 2.0f)) * _2440)) / (_2440 + _2407);
    if (_2426 > _2447) {
      _2470 = ((exp2(log2(saturate((_2426 - _2447) / (1.0f - _2447))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _2470 = ((exp2(log2(saturate((_2447 - _2426) / (_2447 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
    _2474 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_2432 + -16.0f) / (_2428 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _2470), 0.0f);
    _2478 = _rayleighScatteringColor;
    _2491 = _mieAerosolDensity;
    _2492 = _mieAerosolAbsorption;
    _2496 = ((_2474.y * 2e-05f) * _2491) * (_2492 + 1.0f);
    _2498 = _ozoneRatio;
    _2514 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_2478)) >> 16) & 255)))) * 1.9607843e-07f) + (_2498 * 2.0556001e-06f)) * _2474.x) + _2496) * -1.442695f);
    _2515 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_2478)) >> 8) & 255)))) * 1.9607843e-07f) + (_2498 * 4.9788005e-06f)) * _2474.x) + _2496) * -1.442695f);
    _2516 = exp2(((((_2498 * 2.1360002e-07f) + (((float)((uint)((uint)(_2478 & 255)))) * 1.9607843e-07f)) * _2474.x) + _2496) * -1.442695f);
    _2532 = sqrt(_1330);
    _2534 = _cloudAltitude;
    _2540 = (_2534 - (max(((_2532 * _2532) + -400000.0f), 0.0f) * 1e-06f)) - _2410;
    _2548 = _cloudThickness;
    _2552 = (_2548 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_2322 > 0.0f))) - (int)((int)(uint)((int)(_2322 < 0.0f)))))) * 0.5f))) + _2540;
    if (_422 < _2540) {
      _2555 = dot(float3(0.0f, 1.0f, 0.0f), float3(_2321, _2322, _2323));
      _2561 = select((abs(_2555) < 1e-08f), 1e+08f, ((_2552 - dot(float3(0.0f, 1.0f, 0.0f), float3(_421, _422, _423))) / _2555));
      _2567 = ((_2561 * _2321) + _421);
      _2568 = _2552;
      _2569 = ((_2561 * _2323) + _423);
    } else {
      _2567 = _421;
      _2568 = _422;
      _2569 = _423;
    }
    _2580 = _cloudScatteringCoefficient;
    _2581 = _distanceScale;
    _2589 = saturate(abs(_2322) * 4.0f);  // [sem: expr_sat]
    _2591 = (_2589 * _2589) * exp2(((_2581 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_2567 * 5e-05f) + 0.5f), ((_2568 - _2540) / _2548), ((_2569 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_2580 / _2581));
    _2598 = ((1.0f - _2591) * saturate(((_422 - _2548) - _2540) * 0.1f)) + _2591;
    _2599 = _2598 * (((_2515 * 0.33951f) + (_2514 * 0.61312f)) + (_2516 * 0.04737f));
    _2600 = _2598 * (((_2515 * 0.91636f) + (_2514 * 0.0702f)) + (_2516 * 0.01345f));
    _2601 = _2598 * (((_2515 * 0.10958f) + (_2514 * 0.02062f)) + (_2516 * 0.8698f));
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The direct beam's atmospheric transmittance is converted to working space on the three
    //              lines above, and the game converts the result a second time here. The conversion's rows
    //              sum to one, so applying it twice keeps the overall brightness and only pulls the colour
    //              toward grey, which strips the warmth the transmittance itself carries. On uses the single
    //              conversion and keeps every other factor, including the cloud blend already folded into
    //              the inputs and the trailing sun/moon scalar, so low-sun light keeps the colour of the sky
    //              it arrives through. Off is the exact vanilla expression.
    _2617 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_2599 * _2405)
                : ((((_2599 * 0.61312f) + (_2600 * 0.33951f)) + (_2601 * 0.04737f)) * _2405);
    _2618 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_2600 * _2405)
                : ((((_2599 * 0.0702f) + (_2600 * 0.91636f)) + (_2601 * 0.01345f)) * _2405);
    _2619 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_2601 * _2405)
                : ((((_2599 * 0.02062f) + (_2600 * 0.10958f)) + (_2601 * 0.8698f)) * _2405);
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
          float3(_2617, _2618, _2619), DawnDuskFactor(_sunDirection.y));
      _2617 = _rndx_dd_direct.x;
      _2618 = _rndx_dd_direct.y;
      _2619 = _rndx_dd_direct.z;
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
      bool _rndx_purkinje_is_moon = !_2309 && (_sunDirection.y <= _moonDirection.y);
      float3 _rndx_purkinje_light = ApplyPurkinjeShift(
          float3(_2617, _2618, _2619), _sunDirection.y, _rndx_purkinje_is_moon);
      _2617 = _rndx_purkinje_light.x;
      _2618 = _rndx_purkinje_light.y;
      _2619 = _rndx_purkinje_light.z;
    }
    // RenoDX: <<< [Patch: PurkinjeDirectLight]
    _2621 = _lightingParams.x;
    _2622 = float(_2270.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _2623 = float(_2270.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _2624 = float(_2270.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    if (!(_341) || !(((uint)_112 < (uint)20) || (_112 == 107))) {
      _2632 = (_112 == 20);
    } else {
      _2632 = true;
    }
    if (_112 == 19) {
      _2641 = true;
      _2644 = _2641;
      _2645 = (_112 == 106);
    } else {
      _2635 = (_112 == 107);
      if (!((_202 == 26) || (_1452 || (_112 == 28)))) {
        _2641 = _2635;
        _2644 = _2641;
        _2645 = (_112 == 106);
      } else {
        _2644 = _2635;
        _2645 = true;
      }
    }
    _2646 = float(_2304);
    _2647 = float(_2305);
    _2648 = float(_2306);
    if (_112 == 97) {
      _2659 = ((int)((uint)((uint)((int)(min16uint)((int)(((int)(((uint16_t)(__3__36__0__0__g_sceneDecalMask.Load(int3(_94, _96, 0)))).x)) & 2)))) >> 1) + (int)(97));
    } else {
      _2659 = _112;
    }
    _2662 = (_2659 == 40);
    _2666 = float(saturate(_200));
    _2667 = _2666 * _2666;
    _2668 = _2667 * _2667;
    _2669 = _2668 * _2668;
    _2671 = _bufferSizeAndInvSize.z;
    _2672 = _bufferSizeAndInvSize.w;
    _2680 = ((_2669 * _2669) * select(((_306 || (_2644 || _2645)) || _2662), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_2671 * _99), (_2672 * _100)), 0.0f))).y);
    _2685 = _2646 - (_2680 * _2646);
    _2686 = (_2680 * (1.0f - _2647)) + _2647;
    _2687 = _2648 - (_2680 * _2648);
    _2689 = rsqrt(dot(float3(_2685, _2686, _2687), float3(_2685, _2686, _2687)));  // [sem: invLength]
    _2690 = _2685 * _2689;
    _2691 = _2686 * _2689;
    _2692 = _2687 * _2689;
    bool __branch_chain_2658;
    if (_2309) {
      __branch_chain_2658 = true;
    } else {
      _2695 = _moonDirection.y;
      if (_2308 > _2695) {
        __branch_chain_2658 = true;
      } else {
        __branch_chain_2658 = false;
      }
    }
    if (__branch_chain_2658) {
      _2698 = _sunDirection.x;
      _2699 = _sunDirection.z;
      _2704 = _2698;
      _2705 = _2308;
      _2706 = _2699;
    } else {
      _2701 = _moonDirection.x;
      _2702 = _moonDirection.z;
      _2704 = _2701;
      _2705 = _2695;
      _2706 = _2702;
    }
    _2707 = _2617 * _2621;
    _2708 = _2618 * _2621;
    _2709 = _2619 * _2621;
    _2710 = _2704 - _463;
    _2711 = _2705 - _465;
    _2712 = _2706 - _467;
    _2714 = rsqrt(dot(float3(_2710, _2711, _2712), float3(_2710, _2711, _2712)));  // [sem: invLength]
    _2715 = _2714 * _2710;
    _2716 = _2714 * _2711;
    _2717 = _2714 * _2712;
    _2718 = dot(float3(_2646, _2647, _2648), float3(_2704, _2705, _2706));
    _2719 = dot(float3(_2690, _2691, _2692), float3(_2704, _2705, _2706));
    _2721 = saturate(dot(float3(_2690, _2691, _2692), float3(_464, _466, _468)));  // [sem: expr_sat]
    _2723 = saturate(dot(float3(_2690, _2691, _2692), float3(_2715, _2716, _2717)));  // [sem: expr_sat]
    _2726 = saturate(dot(float3(_2704, _2705, _2706), float3(_2715, _2716, _2717)));  // [sem: expr_sat]
    _2728 = float(max(0.010002136h, _2264));
    _2729 = saturate(_2718);  // [sem: _2718_sat]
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
    float _rndx_spec_rough = _2728;
    if (SPECULAR_AA > 0.0f) {
      _rndx_spec_rough = NDFFilterRoughnessCS(float3(_2690, _2691, _2692), _2728, SPECULAR_AA);
    }
    _2730 = _rndx_spec_rough * _rndx_spec_rough;
    // RenoDX: <<< [Patch: MaterialSpecularAA]
    _2731 = _2730 * _2730;
    _2732 = 1.0f - _2731;
    _2733 = 1.0f - _2726;
    _2734 = _2733 * _2733;
    _2737 = ((_2734 * _2734) * _2733) + _2726;
    _2738 = 1.0f - _2729;
    _2739 = _2738 * _2738;
    _2744 = 1.0f - _2721;
    _2745 = _2744 * _2744;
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
      float _eon_LdotV = dot(float3(_2704, _2705, _2706), float3(_464, _466, _468));
      _2773 = _2729 * EON_DiffuseScalar(_2729, _2721, _eon_LdotV, _2728);
    } else {
      _2773 = saturate((_2729 * 0.31830987f) * ((((((1.0f - ((_2739 * _2739) * (_2738 * 0.75f))) * (1.0f - ((_2745 * _2745) * (_2744 * 0.75f)))) - _2737) * saturate((_2732 * 2.2f) + -0.5f)) + _2737) + ((exp2(-0.0f - (max(((_2732 * 73.2f) + -21.2f), 8.9f) * sqrt(_2723))) * _2726) * ((((_2732 * 34.5f) + -59.0f) * _2732) + 24.5f))));
    }
    // RenoDX: <<< [Patch: MaterialDiffuseBRDF]
    _2774 = _2659 & 126;
    bool __branch_chain_2703;
    if ((_2659 == 98) || (_2774 == 96)) {
      _2785 = true;
      __branch_chain_2703 = true;
    } else {
      if ((uint)((int)(_2659) + (int)(-105)) < (uint)2) {
        _2785 = _180;
        __branch_chain_2703 = true;
      } else {
        if (!((uint)((int)(_2659) + (int)(-11)) < (uint)9)) {
          _2785 = false;
          __branch_chain_2703 = true;
        } else {
          __branch_chain_2703 = false;
        }
      }
    }
    if (__branch_chain_2703) {
      if ((_2659 == 65) || ((_2659 == 107) || _2785)) {
        _2793 = 0.0f;
      } else {
        _2793 = float(_2263);
      }
    } else {
      _2793 = 0.0f;
    }
    _2794 = (_2659 == 52);
    _2795 = float(_2265);
    _2796 = float(_2266);
    _2797 = float(_2267);
    if (_2794) {
      _2804 = saturate(((_2796 + _2795) + _2797) * 1.2f);  // [sem: expr_sat]
    } else {
      _2804 = 1.0f;  // [sem: expr_sat]
    }
    _2810 = (0.7f / min(max(max(max(_2795, _2796), _2797), 0.01f), 0.7f)) * _2804;
    _2820 = (((_2810 * _2795) + -0.04f) * _2793) + 0.04f;
    _2821 = (((_2810 * _2796) + -0.04f) * _2793) + 0.04f;
    _2822 = (((_2810 * _2797) + -0.04f) * _2793) + 0.04f;
    _2823 = float(_2264);
    _2824 = (_2774 == 64);
    _2827 = ((((int)(uint)(_2824)) & _1951) == 0);
    if (_2827) {
      _2839 = saturate(exp2((_2823 * _2823) * (_116 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _2829 = _cavityParams.z;
      _2839 = select((_2829 > 0.0f), 0.0f, 1.0f);  // [sem: expr_sat]
    }
    _2840 = select(_1970, 1.0f, _2839);
    if (_2824) {
      _2846 = (_2840 * _2820);
      _2847 = (_2840 * _2821);
      _2848 = (_2840 * _2822);
    } else {
      _2846 = _2820;
      _2847 = _2821;
      _2848 = _2822;
    }
    _2851 = saturate(1.0f - saturate(dot(float3(_464, _466, _468), float3(_2715, _2716, _2717))));  // [sem: expr_sat]
    _2852 = _2851 * _2851;
    _2854 = (_2852 * _2852) * _2851;
    _2857 = _2854 * saturate(_2847 * 50.0f);
    _2858 = 1.0f - _2854;
    if (!_306) {
      _2866 = saturate(_2719);  // [sem: _2719_sat]
      _2867 = 1.0f - _2730;
      _2879 = (((_2731 * _2723) - _2723) * _2723) + 1.0f;
      _2883 = (_2731 / ((_2879 * _2879) * 3.1415927f)) * (0.5f / ((((_2867 * _2721) + _2730) * _2719) + (((_2867 * _2719) + _2730) * _2721)));
      _2897 = ((_2866 * _2622) * max((_2883 * ((_2858 * _2846) + _2857)), 0.0f));
      _2898 = ((_2866 * _2623) * max((_2883 * ((_2858 * _2847) + _2857)), 0.0f));
      _2899 = ((_2866 * _2624) * max((_2883 * ((_2858 * _2848) + _2857)), 0.0f));
    } else {
      _2897 = 0.0f;
      _2898 = 0.0f;
      _2899 = 0.0f;
    }
    // RenoDX: >>> [Patch: MaterialDiffraction] [Version: 1.16.00]
    // Description: Adds a wavelength-dependent tint and speckle to specular highlights on
    //              materials with a metal/specular weight, approximating the iridescence of
    //              finely structured surfaces that a single-lobe GGX cannot produce; the effect
    //              is blended by the material weight so dielectrics are unaffected. Gated by
    //              DIFFRACTION; at 0 the branch does not execute and the specular RGB is
    //              untouched.
    if (DIFFRACTION > 0.0f && _2793 > 0.0f) {
      float3 _rndx_dShift = DiffractionShiftAndSpeckleCS(
          _2723, _2721, _rndx_spec_rough,
          float2(_104, _105), _116,
          float3(_2715, _2716, _2717),
          float3(_2690, _2691, _2692),
          float3(_2795, _2796, _2797));
      float3 _rndx_dMod = lerp(1.0f, _rndx_dShift, DIFFRACTION * _2793);
      _2897 *= _rndx_dMod.x;
      _2898 *= _rndx_dMod.y;
      _2899 *= _rndx_dMod.z;
    }
    // RenoDX: <<< [Patch: MaterialDiffraction]
    // RenoDX: >>> [Patch: MaterialSmoothTerminator] [Version: 1.16.00]
    // Description: Softens the geometric shadow terminator after this branch has resolved its diffuse
    //              scalar and specular RGB. The factor is derived from the matched N.L, V.H, and N.H
    //              roles and multiplies all four resolved outputs at their shared post-branch boundary.
    //              The entire mutation is inside the SMOOTH_TERMINATOR gate; at 0 no output is written.
    if (SMOOTH_TERMINATOR > 0.0f) {
      float _rndx_c2 = CallistoSmoothTerminator(_2729, _2726, _2723, SMOOTH_TERMINATOR, 0.5f);
      _2773 *= _rndx_c2;
      _2897 *= _rndx_c2;
      _2898 *= _rndx_c2;
      _2899 *= _rndx_c2;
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
    if (FOLIAGE_TRANSMISSION > 0.0f && ((uint)(_112 - 12) < 7u)) {
      FoliageTransmissionResult _rndx_ftResult = FoliageTransmission(
          float3(_464, _466, _468),
          float3(_2704, _2705, _2706),
          float3(_2646, _2647, _2648),
          _2718,
          float3(_2795, _2796, _2797),
          float3(_2622, _2623, _2624),
          float3(_2707, _2708, _2709),
          FOLIAGE_TRANSMISSION_THICKNESS);

      _rndx_foliageTransR = _rndx_ftResult.transmission.x;
      _rndx_foliageTransG = _rndx_ftResult.transmission.y;
      _rndx_foliageTransB = _rndx_ftResult.transmission.z;

      if (_rndx_ftResult.diffuseScale > 0.0f) {
        _2773 *= _rndx_ftResult.diffuseScale;
      } else {
        float _rndx_wrap = 0.25f * (1.0f - FOLIAGE_TRANSMISSION_THICKNESS);
        _2773 = max(0.0f, (_2718 + _rndx_wrap) / (1.0f + _rndx_wrap)) * 0.31830987334251404f * 0.75f;
      }
    }
    // RenoDX: <<< [Patch: FoliageTransmission]
    if (_2632 || (_2774 == 6)) {
      _2908 = ((max(0.0f, (0.3f - _2718)) * 0.23190688f) + _2773);
    } else {
      _2908 = _2773;
    }
    if (_2662) {
      _2915 = max(0.0f, (0.3f - _2718)) * 0.23190688f;
      _2923 = ((_2915 + _2908) * _2622);
      _2924 = ((_2915 + _2908) * _2623);
      _2925 = ((_2915 + _2908) * _2624);
    } else {
      _2923 = (_2622 * _2908);
      _2924 = (_2623 * _2908);
      _2925 = (_2624 * _2908);
    }
    _2929 = (_2923 * _2707) + (_1260 * _1202);
    _2930 = (_2924 * _2708) + (_1261 * _1202);
    _2931 = (_2925 * _2709) + (_1262 * _1202);
    // RenoDX: >>> [Patch: FoliageTransmission] [Version: 1.16.00]
    // Description: Adds the gated foliage transmission accumulated above to the three clean-decompile direct-diffuse outputs after all native component equations have completed. With the feature disabled the accumulators are zero, so this insertion is exactly neutral.
    _2929 += _rndx_foliageTransR;
    _2930 += _rndx_foliageTransG;
    _2931 += _rndx_foliageTransB;
    // RenoDX: <<< [Patch: FoliageTransmission]
    _2933 = _frameNumber.x;
    _2934 = (uint)((uint)(_2933)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_2934)) + (uint)((uint)(_94)))) | (int)((int)((uint)((uint)(_2934)) + (uint)((uint)(_96))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_94) >> 5), ((int)(_96) >> 5))] = float4((half)(half(_2929)), (half)(half(_2930)), (half)(half(_2931)), 1.0f);
    }
    _2949 = ((uint)(_2659 & 24) > (uint)23);
    if (_2827) {
      _2966 = saturate(exp2((_2823 * _2823) * (_116 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _2956 = _cavityParams.z;
      _2966 = select((_2956 > 0.0f), select(_181, 0.0f, _453), 1.0f);  // [sem: expr_sat]
    }
    _2968 = _cavityParams.x;
    _2973 = _underwaterLightExtinction;
    if (!(_2973 == 0.0f)) {
      _2977 = _atmosphereSeaBaseline;
      _2979 = _viewPos.y;
      _2980 = _underwaterExtinctionStartDepth;
      _2983 = _underwaterExtinctionEndDepth;
      _2989 = (-0.0f - saturate(((_2977 - _2980) - _2979) / (_2983 - _2980)));
    } else {
      _2989 = -0.0f;
    }
    _2991 = _underwatertExtinctionScale.x;
    _2995 = _exposure0.x;
    _2997 = _inverseExposureBoostMax;
    _3001 = exp2((((_2989 * _2973) * _2991) / min(_2997, max(1.0f, _2995))) * 1.442695f);
    _3017 = select(_2824, 1.0f, (select((_2968 == 0.0f), 1.0f, _2966) * select((_180 && _2949), (1.0f - _453), 1.0f)));
    _3021 = min(60000.0f, ((((((_1984.x * _1977) + _1984.y) * _1931) * _1995) - min(0.0f, (-0.0f - ((_2707 * _2897) * _3001)))) * _3017));
    _3022 = min(60000.0f, ((((((_1984.x * _1978) + _1984.y) * _1932) * _1995) - min(0.0f, (-0.0f - ((_2708 * _2898) * _3001)))) * _3017));
    _3023 = min(60000.0f, ((((((_1984.x * _1979) + _1984.y) * _1933) * _1995) - min(0.0f, (-0.0f - ((_2709 * _2899) * _3001)))) * _3017));
    _3025 = _renderParams.x;
    _3026 = 1.0f - _3025;
    _3036 = float(half((_3025 * _2795) + _3026));
    _3037 = float(half((_3025 * _2796) + _3026));
    _3038 = float(half((_3025 * _2797) + _3026));
    if (_2794) {
      _3045 = saturate(((_3036 + _3037) + _3038) * 1.2f);  // [sem: expr_sat]
    } else {
      _3045 = 1.0f;  // [sem: expr_sat]
    }
    _3046 = float(_2263);
    _3052 = (0.7f / min(max(max(max(_3036, _3037), _3038), 0.01f), 0.7f)) * _3045;
    _3059 = ((_3052 * _3036) + -0.04f) * _3046;
    _3060 = ((_3052 * _3037) + -0.04f) * _3046;
    _3061 = ((_3052 * _3038) + -0.04f) * _3046;
    _3062 = _3059 + 0.04f;
    _3063 = _3060 + 0.04f;
    _3064 = _3061 + 0.04f;
    _3068 = (_3062 * _1984.x) + _1984.y;
    _3069 = (_3063 * _1984.x) + _1984.y;
    _3070 = (_3064 * _1984.x) + _1984.y;
    _3072 = (1.0f - _1984.y) - _1984.x;
    _3079 = ((0.96f - _3059) * 0.04761905f) + _3062;
    _3080 = ((0.96f - _3060) * 0.04761905f) + _3063;
    _3081 = ((0.96f - _3061) * 0.04761905f) + _3064;
    _3098 = saturate(1.0f - _2268);  // [sem: expr_sat]
    _3099 = (((_3068 * _3079) / (1.0f - (_3079 * _3072))) * _3072) * _3098;
    _3100 = (((_3069 * _3080) / (1.0f - (_3080 * _3072))) * _3072) * _3098;
    _3101 = (((_3070 * _3081) / (1.0f - (_3081 * _3072))) * _3072) * _3098;
    _3112 = float(1.0h - _2263);
    _3122 = half(((_3036 * _3112) * saturate((1.0f - _3099) - _3068)) + _3099);
    _3123 = half(((_3037 * _3112) * saturate((1.0f - _3100) - _3069)) + _3100);
    _3124 = half(((_3038 * _3112) * saturate((1.0f - _3101) - _3070)) + _3101);
    _3129 = ((__3__36__0__0__g_caustic.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_104, _105), 0.0f)).x) * 0.31830987f;
    _3137 = _renderParams2.x;
    if (_2824 && (_3137 == 0.0f)) {
      _3151 = true;
      _3152 = (half)(exp2((half)((half)(log2(_3122)) * 0.5h)));
      _3153 = (half)(exp2((half)((half)(log2(_3123)) * 0.5h)));
      _3154 = (half)(exp2((half)((half)(log2(_3124)) * 0.5h)));
    } else {
      _3151 = false;
      _3152 = _3122;
      _3153 = _3123;
      _3154 = _3124;
    }
    _3155 = float(_3152);
    _3156 = float(_3153);
    _3157 = float(_3154);
    _3158 = _3155 * ((_3129 * _2617) + _2929);
    _3159 = _3156 * ((_3129 * _2618) + _2930);
    _3160 = _3157 * ((_3129 * _2619) + _2931);
    _3170 = (_3158 * select(_3151, _3155, 1.0f)) + (_3021 * _3046);
    _3171 = (_3159 * select(_3151, _3156, 1.0f)) + (_3022 * _3046);
    _3172 = (_3160 * select(_3151, _3157, 1.0f)) + (_3023 * _3046);
    if (!_137) {
      _3174 = QuadReadLaneAt(_3170, 0);
      _3175 = QuadReadLaneAt(_3171, 0);
      _3176 = QuadReadLaneAt(_3172, 0);
      _3177 = QuadReadLaneAt(_3170, 1);
      _3178 = QuadReadLaneAt(_3171, 1);
      _3179 = QuadReadLaneAt(_3172, 1);
      _3183 = QuadReadLaneAt(_3170, 2);
      _3184 = QuadReadLaneAt(_3171, 2);
      _3185 = QuadReadLaneAt(_3172, 2);
      _3189 = QuadReadLaneAt(_3170, 3);
      _3190 = QuadReadLaneAt(_3171, 3);
      _3191 = QuadReadLaneAt(_3172, 3);
      _3199 = ((((_3177 + _3174) + _3183) + _3189) * 0.25f);
      _3200 = ((((_3178 + _3175) + _3184) + _3190) * 0.25f);
      _3201 = ((((_3179 + _3176) + _3185) + _3191) * 0.25f);
    } else {
      _3199 = _3170;
      _3200 = _3171;
      _3201 = _3172;
    }
    _3204 = ((((int)(_94) | (int)(_96)) & 1) == 0);
    [branch]
    if (_3204) {
      _3206 = dot(float3(_3199, _3200, _3201), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_94) >> 1), ((int)(_96) >> 1))] = float4(min(60000.0f, _3199), min(60000.0f, _3200), min(60000.0f, _3201), min(60000.0f, select((_1064 != 0), (-0.0f - _3206), _3206)));
    }
    if (!_137) {
      _3219 = QuadReadLaneAt(_3021, 0);
      _3220 = QuadReadLaneAt(_3022, 0);
      _3221 = QuadReadLaneAt(_3023, 0);
      _3222 = QuadReadLaneAt(_3021, 1);
      _3223 = QuadReadLaneAt(_3022, 1);
      _3224 = QuadReadLaneAt(_3023, 1);
      _3228 = QuadReadLaneAt(_3021, 2);
      _3229 = QuadReadLaneAt(_3022, 2);
      _3230 = QuadReadLaneAt(_3023, 2);
      _3234 = QuadReadLaneAt(_3021, 3);
      _3235 = QuadReadLaneAt(_3022, 3);
      _3236 = QuadReadLaneAt(_3023, 3);
      _3244 = ((((_3222 + _3219) + _3228) + _3234) * 0.25f);
      _3245 = ((((_3223 + _3220) + _3229) + _3235) * 0.25f);
      _3246 = ((((_3224 + _3221) + _3230) + _3236) * 0.25f);
    } else {
      _3244 = _3021;
      _3245 = _3022;
      _3246 = _3023;
    }
    _3261 = _isPhotosensitiveMode_isAllolwBlood;
    _3266 = _exposure0.y;
    _3269 = (min(_3266, 20.0f) * 0.01f) * select(((_3261 & 2) != 0), 0.02f, 1.0f);
    _3276 = max(min(60000.0f, (_3269 * (pow(_3244, 1.25f)))), 1e-05f);
    _3277 = max(min(60000.0f, (_3269 * (pow(_3245, 1.25f)))), 1e-05f);
    _3278 = max(min(60000.0f, (_3269 * (pow(_3246, 1.25f)))), 1e-05f);
    _3284 = (max(max(_3276, _3277), _3278) + min(min(_3276, _3277), _3278)) * 0.5f;
    _3288 = min(_3284, 100.0f);
    _3289 = _3288 * (_3276 / _3284);
    _3290 = _3288 * (_3277 / _3284);
    _3291 = _3288 * (_3278 / _3284);
    _3292 = (float)((int)(_94));
    _3293 = (float)((int)(_96));
    _3297 = _bufferSizeAndInvSize.z;
    _3298 = _bufferSizeAndInvSize.w;
    _3300 = _glareSourceSpecularSize.x;
    _3301 = _glareSourceSpecularSize.y;
    _3302 = (float)((uint)((uint)(_3300)));
    _3303 = (float)((uint)((uint)(_3301)));
    _3304 = _3302 * _3297;
    _3306 = _3303 * _3298;
    _3310 = (int)(floor(_3304 * (_3292 + 1.0f)));
    _3311 = (int)(floor(_3306 * (_3293 + 1.0f)));
    if (_3204) {
      [branch]
      if ((_3311 != ((int)(floor(_3306 * (_3293 + -1.0f))))) && (_3310 != ((int)(floor(_3304 * (_3292 + -1.0f)))))) {
        _3331 = ((((float)((int)(_3310))) + 0.5f) / _3302) + _548;
        _3332 = ((((float)((int)(_3311))) + 0.5f) / _3303) - _549;
        _3334 = _glareSourceSpecularHistoryWeight;
        _3344 = select((((_3331 < 0.0f) || (_3331 > 1.0f)) || ((_3332 < 0.0f) || (_3332 > 1.0f))), 1.0f, saturate(max(_3334, max(_1245, saturate(1.0f - (saturate(_1098) * 2.0f))))));
        [branch]
        if (_3344 < 1.0f) {
          // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod]
          _3349 = __3__36__0__0__g_glareSourceSpecularPrev.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3331, _3332), 0.0f);
          _3356 = min(0.0f, (-0.0f - _3349.x));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _3357 = min(0.0f, (-0.0f - _3349.y));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _3358 = min(0.0f, (-0.0f - _3349.z));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _3369 = (((_3356 + _3289) * _3344) - _3356);
          _3370 = (((_3357 + _3290) * _3344) - _3357);
          _3371 = (((_3358 + _3291) * _3344) - _3358);
        } else {
          _3369 = _3289;
          _3370 = _3290;
          _3371 = _3291;
        }
        __3__38__0__1__g_glareSourceSpecularUAV[int2(_3310, _3311)] = float3(_3369, _3370, _3371);
      }
    }
    if (_2949) {
      _3383 = ((_2263 == 0.0h) && (((_3152 < 0.010002136h) && (_3153 < 0.010002136h)) && (_3154 < 0.010002136h)));
    } else {
      _3383 = false;
    }
    _3384 = (_2659 == 96);
    bool __defer_3382_3392 = false;
    if ((_2949 || (_3384 || _2824)) || ((!(_2949 || (_3384 || _2824))) && ((_116 <= 10.0f) && ((uint)((int)(_2659) + (int)(-97)) < (uint)2)))) {
      __defer_3382_3392 = true;
    } else {
      _3424 = (_3158 + _3021);
      _3425 = (_3159 + _3022);
      _3426 = (_3160 + _3023);
    }
    if (__defer_3382_3392) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_94, _96)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3021)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3022)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3023)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _1943)))))));
      _3411 = _enableSpecularBlur;
      if (_3384 || (_2824 || (_3411 != 0))) {
        _3424 = (_3158 + _3021);
        _3425 = (_3159 + _3022);
        _3426 = (_3160 + _3023);
      } else {
        _3424 = _3158;
        _3425 = _3159;
        _3426 = _3160;
      }
    }
    _3427 = min(60000.0f, _3424);
    _3428 = min(60000.0f, _3425);
    _3429 = min(60000.0f, _3426);
    if (!_121) {
      [branch]
      if (_3383) {
        _3434 = __3__38__0__1__g_sceneColorUAV[int2(_94, _96)].x;
        _3435 = __3__38__0__1__g_sceneColorUAV[int2(_94, _96)].y;
        _3436 = __3__38__0__1__g_sceneColorUAV[int2(_94, _96)].z;
        _3441 = (_3434 + _3427);
        _3442 = (_3435 + _3428);
        _3443 = (_3436 + _3429);
      } else {
        _3441 = _3427;
        _3442 = _3428;
        _3443 = _3429;
      }
      _3445 = _renderParams.y;
      if (!(_3445 == 0.0f)) {
        _3449 = _exposure3.w;
        _3452 = dot(float3(_3441, _3442, _3443), float3(0.212671f, 0.71516f, 0.072169f));
        _3453 = min((max(0.01f, _3449) * 4096.0f), _3452);
        _3457 = max(1e-09f, _3452);
        _3462 = ((_3453 * _3441) / _3457);
        _3463 = ((_3453 * _3442) / _3457);
        _3464 = ((_3453 * _3443) / _3457);
      } else {
        _3462 = _3441;
        _3463 = _3442;
        _3464 = _3443;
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
        _3462 *= _rndx_ao;
        _3463 *= _rndx_ao;
        _3464 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_94, _96)] = float4(_3462, _3463, _3464, 1.0f);
    }
  }
}
