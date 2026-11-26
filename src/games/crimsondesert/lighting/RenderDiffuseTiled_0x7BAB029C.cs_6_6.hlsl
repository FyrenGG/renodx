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
  float _1915;
  float _1916;
  float _1917;
  float _1918;
  float _1990;
  float _2000;
  float _2001;
  float _2002;
  bool _2077;
  bool _2078;
  float _2116;
  float _2117;
  float _2118;
  float _2119;
  float _2185;
  float _2188;
  float _2189;
  float _2190;
  float _2191;
  float _2226;
  float _2227;
  float _2228;
  float _2243;
  float _2244;
  float _2245;
  float _2246;
  float _2275;
  float _2276;
  float _2277;
  float _2278;
  float _2279;
  half _2286;
  half _2287;
  half _2288;
  half _2289;
  half _2290;
  float _2291;
  half _2327;
  half _2328;
  half _2329;
  float _2344;
  float _2345;
  float _2346;
  float _2370;
  float _2404;
  float _2428;
  float _2493;
  float _2590;
  float _2591;
  float _2592;
  bool _2655;
  bool _2664;
  bool _2667;
  bool _2668;
  int _2682;
  float _2727;
  float _2728;
  float _2729;
  bool _2808;
  float _2816;
  float _2828;
  float _2863;
  float _2870;
  float _2871;
  float _2872;
  float _2921;
  float _2922;
  float _2923;
  float _2932;
  float _2947;
  float _2948;
  float _2949;
  float _2990;
  float _3013;
  float _3069;
  bool _3175;
  half _3176;
  half _3177;
  half _3178;
  float _3223;
  float _3224;
  float _3225;
  float _3268;
  float _3269;
  float _3270;
  float _3393;
  float _3394;
  float _3395;
  bool _3407;
  float _3448;
  float _3449;
  float _3450;
  float _3465;
  float _3466;
  float _3467;
  float _3486;
  float _3487;
  float _3488;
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
  float _1763;
  uint _1764;
  half4 _1765;
  float _1771;
  half4 _1772;
  float _1778;
  half4 _1779;
  float _1785;
  float _1854;
  float _1856;
  float _1858;
  float _1860;
  float _1861;
  float _1870;
  float _1873;
  float _1874;
  float _1876;
  float _1883;
  float _1921;
  float _1923;
  float _1926;
  float _1927;
  float _1928;
  float _1929;
  float _1942;
  float _1952;
  float _1953;
  float _1954;
  float _1966;
  float _1971;
  bool _1972;
  int _1974;
  float _1980;
  float _1992;
  bool _1993;
  float _1994;
  float2 _2007;
  float _2018;
  float _2049;
  float _2051;
  float _2052;
  float _2053;
  float4 _2058;
  int _2082;
  bool _2088;
  int _2091;
  int _2092;
  float _2098;
  float _2099;
  float4 _2110;
  float _2121;
  float _2123;
  float _2126;
  float _2129;
  float _2142;
  float _2143;
  float _2144;
  float _2149;
  int _2151;
  float _2154;
  float _2165;
  float _2183;
  float _2195;
  bool _2196;
  float _2199;
  float _2247;
  float _2248;
  float _2249;
  float _2254;
  float _2257;
  float _2264;
  float _2265;
  half4 _2293;
  uint _2299;
  float _2315;
  float _2316;
  float _2317;
  float _2319;
  float _2331;
  bool _2332;
  float _2335;
  float _2338;
  float _2339;
  float _2341;
  float _2342;
  float _2349;
  float _2353;
  float _2355;
  float _2359;
  float _2361;
  float _2362;
  float _2365;
  float _2372;
  float _2377;
  float _2379;
  float _2387;
  float _2389;
  float _2393;
  float _2395;
  float _2396;
  float _2399;
  float _2406;
  float _2411;
  float _2413;
  float _2419;
  float _2420;
  float _2421;
  float _2422;
  float _2430;
  float _2432;
  float _2433;
  float _2434;
  float _2435;
  float _2437;
  float _2438;
  float _2444;
  float _2449;
  float _2451;
  float _2455;
  float _2463;
  float _2470;
  float2 _2497;
  int _2501;
  float _2514;
  float _2515;
  float _2519;
  float _2521;
  float _2537;
  float _2538;
  float _2539;
  float _2555;
  float _2557;
  float _2563;
  float _2571;
  float _2575;
  float _2578;
  float _2584;
  float _2603;
  float _2604;
  float _2612;
  float _2614;
  float _2621;
  float _2622;
  float _2623;
  float _2624;
  float _2640;
  float _2641;
  float _2642;
  float _2644;
  float _2645;
  float _2646;
  float _2647;
  bool _2658;
  float _2669;
  float _2670;
  float _2671;
  bool _2685;
  float _2689;
  float _2690;
  float _2691;
  float _2692;
  float _2694;
  float _2695;
  float _2703;
  float _2708;
  float _2709;
  float _2710;
  float _2712;
  float _2713;
  float _2714;
  float _2715;
  float _2718;
  float _2721;
  float _2722;
  float _2724;
  float _2725;
  float _2730;
  float _2731;
  float _2732;
  float _2733;
  float _2734;
  float _2735;
  float _2737;
  float _2738;
  float _2739;
  float _2740;
  float _2741;
  float _2742;
  float _2744;
  float _2746;
  float _2749;
  float _2751;
  float _2752;
  float _2753;
  float _2754;
  float _2755;
  float _2756;
  float _2757;
  float _2760;
  float _2761;
  float _2762;
  float _2767;
  float _2768;
  float _2796;
  int _2797;
  bool _2818;
  float _2819;
  float _2820;
  float _2821;
  float _2834;
  float _2844;
  float _2845;
  float _2846;
  float _2847;
  bool _2848;
  bool _2851;
  float _2853;
  float _2864;
  float _2875;
  float _2876;
  float _2878;
  float _2881;
  float _2882;
  float _2890;
  float _2891;
  float _2903;
  float _2907;
  float _2939;
  float _2953;
  float _2954;
  float _2955;
  int _2957;
  uint _2958;
  bool _2973;
  float _2980;
  float _2992;
  float _2997;
  float _3001;
  float _3003;
  float _3004;
  float _3007;
  float _3015;
  float _3019;
  float _3021;
  float _3025;
  float _3041;
  float _3045;
  float _3046;
  float _3047;
  float _3049;
  float _3050;
  float _3060;
  float _3061;
  float _3062;
  float _3070;
  float _3076;
  float _3083;
  float _3084;
  float _3085;
  float _3086;
  float _3087;
  float _3088;
  float _3092;
  float _3093;
  float _3094;
  float _3096;
  float _3103;
  float _3104;
  float _3105;
  float _3122;
  float _3123;
  float _3124;
  float _3125;
  float _3136;
  half _3146;
  half _3147;
  half _3148;
  float _3153;
  float _3161;
  float _3179;
  float _3180;
  float _3181;
  float _3182;
  float _3183;
  float _3184;
  float _3194;
  float _3195;
  float _3196;
  float _3198;
  float _3199;
  float _3200;
  float _3201;
  float _3202;
  float _3203;
  float _3207;
  float _3208;
  float _3209;
  float _3213;
  float _3214;
  float _3215;
  bool _3228;
  float _3230;
  float _3243;
  float _3244;
  float _3245;
  float _3246;
  float _3247;
  float _3248;
  float _3252;
  float _3253;
  float _3254;
  float _3258;
  float _3259;
  float _3260;
  int _3285;
  float _3290;
  float _3293;
  float _3300;
  float _3301;
  float _3302;
  float _3308;
  float _3312;
  float _3313;
  float _3314;
  float _3315;
  float _3316;
  float _3317;
  float _3321;
  float _3322;
  int _3324;
  int _3325;
  float _3326;
  float _3327;
  float _3328;
  float _3330;
  int _3334;
  int _3335;
  float _3355;
  float _3356;
  float _3358;
  float _3368;
  float3 _3373;
  float _3380;
  float _3381;
  float _3382;
  bool _3408;
  int _3435;
  float _3451;
  float _3452;
  float _3453;
  float _3458;
  float _3459;
  float _3460;
  float _3469;
  float _3473;
  float _3476;
  float _3477;
  float _3481;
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
    // [sem: expr_sat]
    _302 = saturate((half)(((half)(((half)(_285 * 0.3395996h)) + ((half)(_284 * 0.61328125h)))) + ((half)(_286 * 0.04736328h))));
    // [sem: expr_sat]
    _303 = saturate((half)(((half)(((half)(_285 * 0.9165039h)) + ((half)(_284 * 0.07019043h)))) + ((half)(_286 * 0.013450623h))));
    // [sem: expr_sat]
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
    bool __defer_350_371 = false;
    if (_341) {
      if ((uint)_112 < (uint)20) {
        _380 = 0.0h;
      } else {
        _372 = ((uint)_112 < (uint)19);
        if (or((_112 == 65), or(or((_112 == 107), (_112 == 96)), _372))) {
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
        if (or((_112 == 65), or(or((_112 == 107), (_112 == 96)), _372))) {
          _380 = 0.0h;
        } else {
          _380 = (half)(select(_307, 0.0f, (half)(half(((float)((uint)((uint)(_139.y & 255)))) * 0.003921569f))));
        }
      }
    }
    if (__defer_350_371) {
      if (or((_112 == 65), or(or((_112 == 107), (_112 == 96)), _372))) {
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
      if ((uint)_112 > (uint)50) {
        if (!or(((_110.x & 125) == 105), ((uint)_112 < (uint)68))) {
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
    _559 = select(or(or((_550 < 0.0f), (_550 > 1.0f)), or((_551 < 0.0f), (_551 > 1.0f))), 1.0f, 0.0f);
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
      if ((uint)_112 > (uint)50) {
        if (!or((_112 == 98), or(((_110.x & 125) == 105), ((uint)_112 < (uint)68)))) {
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
    _685 = or(((uint)((int)(_112) + (int)(-97)) < (uint)2), _351);
    _687 = _547 * _547;
    _689 = (_687 * select(_685, 0.5f, 0.2f)) + 1.0f;
    _692 = (int)(_112) + (int)(-51);
    _693 = ((uint)_692 < (uint)17);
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
      _754 = or((_202 == 66), (_112 == 52));
      _755 = _604 & 127;
      _756 = _604 & 32512;
      _757 = _604 & 8323072;
      _758 = _604 & 2130706432;
      _780 = ((uint)((int)(_755) + (int)(-51)) < (uint)17);
      _782 = ((uint)((uint)(_604)) >> 8) & 127;
      _784 = ((uint)((int)(_782) + (int)(-51)) < (uint)17);
      _786 = ((uint)((uint)(_604)) >> 16) & 127;
      _788 = ((uint)((int)(_786) + (int)(-51)) < (uint)17);
      _790 = ((uint)((uint)(_604)) >> 24) & 127;
      _792 = ((uint)((int)(_790) + (int)(-51)) < (uint)17);
      _805 = or((_471 != 0), _693);
      _814 = (_112 == 6);
      _836 = ((uint)((int)(_112) + (int)(-105)) < (uint)3);
      _894 = (_747 * ((float)((bool)(and(or(_754, and((_755 != 52), ((_604 & 126) != 66))), (!or((_805 ^ or(((_604 & 128) != 0), _780)), or((_814 ^ (_755 == 6)), or((_693 ^ _780), (_836 ^ or((_755 == 107), ((uint)((int)(_755) + (int)(-105)) < (uint)2))))))))))));
      _895 = (_748 * ((float)((bool)(and(or(_754, and((_756 != 13312), ((_604 & 32256) != 16896))), (!or((_805 ^ or(((_604 & 32768) != 0), _784)), or((_814 ^ (_756 == 1536)), or((_693 ^ _784), (_836 ^ or(((_604 & 32000) == 26880), (_756 == 27136))))))))))));
      _896 = (_749 * ((float)((bool)(and(or(_754, and((_757 != 3407872), ((_604 & 8257536) != 4325376))), (!or((_805 ^ or(((_604 & 8388608) != 0), _788)), or((_814 ^ (_757 == 393216)), or((_693 ^ _788), (_836 ^ or(((_604 & 8192000) == 6881280), (_757 == 6946816))))))))))));
      _897 = (_750 * ((float)((bool)(and(or(_754, and((_758 != 872415232), ((_604 & 2113929216) != 1107296256))), (!or((_805 ^ or(((int)_604 < (int)0), _792)), or((_814 ^ (_758 == 100663296)), or((_693 ^ _792), (_836 ^ or(((_604 & 2097152000) == 1761607680), (_758 == 1778384896))))))))))));
      _898 = ((int)(uint)((int)(or(or((_758 == 671088640), ((uint)((int)(_790) + (int)(-12)) < (uint)9)), or(or((_757 == 2621440), ((uint)((int)(_786) + (int)(-12)) < (uint)9)), or(or((_755 == 40), ((uint)((int)(_755) + (int)(-12)) < (uint)9)), or((_756 == 10240), ((uint)((int)(_782) + (int)(-12)) < (uint)9))))))));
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
    _1003 = (_112 == 52);
    _1005 = select(or(_1003, or(_1001, _685)), 0.01f, 1.0f);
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
    _1270 = float(_457);
    _1271 = float(_458);
    _1272 = float(_459);
    if ((_110.x & 123) == 51) {
      _1279 = saturate(((_1271 + _1270) + _1272) * 1.2f);  // [sem: expr_sat]
    } else {
      _1279 = 1.0f;  // [sem: expr_sat]
    }
    _1280 = float(_455);
    _1286 = (0.7f / min(max(max(max(_1270, _1271), _1272), 0.01f), 0.7f)) * _1279;
    _1296 = (((_1286 * _1270) + -0.04f) * _1280) + 0.04f;
    _1297 = (((_1286 * _1271) + -0.04f) * _1280) + 0.04f;
    _1298 = (((_1286 * _1272) + -0.04f) * _1280) + 0.04f;
    _1300 = select(_427, 1.0f, float(_362.y));
    if (!_427) {
      _1305 = (half)(saturate((half)(1.0h - (half)(_362.x))));  // [sem: _3__36__0__0__g_sceneAO_load_derived]
    } else {
      _1305 = 1.0h;  // [sem: _3__36__0__0__g_sceneAO_load_derived]
    }
    _1306 = float(_1305);
    if (!or((_202 == 96), (_112 == 98))) {
      if ((uint)((int)(_112) + (int)(-105)) < (uint)2) {
        _1318 = _180;
        _1325 = (half)(select(or((_112 == 65), or((_112 == 107), _1318)), 0.0f, _455));
      } else {
        if (!((uint)((int)(_112) + (int)(-11)) < (uint)9)) {
          _1318 = false;
          _1325 = (half)(select(or((_112 == 65), or((_112 == 107), _1318)), 0.0f, _455));
        } else {
          _1325 = 0.0h;
        }
      }
    } else {
      _1325 = 0.0h;
    }
    _1326 = float(_456);
    _1327 = max(0.1f, _1326);
    _1331 = (_423 * _423) + (_421 * _421);
    [branch]
    if (_456 < 0.099975586h) {
      _1343 = ((__3__36__0__0__g_specularRayHitDistance.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_104, _105), 0.0f)).x);
    } else {
      _1343 = min(1000.0f, (sqrt(_1331 + (_422 * _422)) * 2.0f));
    }
    _1346 = _nearFarProj.x;
    _1347 = _1346 / (_1343 + _116);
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
    _1365 = mad(_1353, _384, (_1349 * _382));
    _1369 = mad(_1354, _384, (_1350 * _382));
    _1373 = mad(_1355, _384, (_1351 * _382));
    _1375 = mad(_1359, _1347, _1373) + _1363;
    _1383 = mad(_1359, _107.x, _1373) + _1363;
    _1384 = (mad(_1357, _107.x, _1365) + _1361) / _1383;
    _1385 = (mad(_1358, _107.x, _1369) + _1362) / _1383;
    _1386 = _1384 - _382;
    _1387 = _1385 - _384;
    _1388 = ((mad(_1357, _1347, _1365) + _1361) / _1375) - _1384;
    _1389 = ((mad(_1358, _1347, _1369) + _1362) / _1375) - _1385;
    _1396 = _renderParams.y;
    _1400 = select(or(_306, or(_203, (_1396 > 0.0f))), 1.0f, _1300);
    _1401 = _1400 * _337.x;
    _1402 = _1400 * _337.y;
    _1403 = _1400 * _337.z;
    _1404 = float(_1325);
    _1406 = _cavityParams.y;
    _1409 = min(max((_1406 + -1.0f), 0.0f), 2.0f);
    // [sem: expr_sat]
    _1435 = saturate(saturate(1.0f - (((_1404 * _116) / max(0.001f, _470)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_1409 * 0.075f)) + max(0.02f, _1326)) + (saturate(_116 * 0.025f) * 0.1f)) * min(max((_116 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_1404) * 0.75f)));
    if (_112 == 64) {
      _1444 = ((saturate(_116 * 0.25f) * (_1435 + -0.39990234f)) + 0.39990234f);
    } else {
      _1444 = _1435;
    }
    _1446 = (_1409 * 16.0f) + 16.0f;
    _1452 = select((_1409 > 1.0f), 0.0f, saturate((1.0f / _1446) * (_116 - _1446)));
    _1453 = (_112 == 105);
    if (_1453) {
      _1461 = 1.0f;
      _1465 = select((_112 == 65), 0.0f, _1461);
    } else {
      if (!_427) {
        _1461 = select((_112 == 107), 1.0f, ((_1452 + _1444) - (_1452 * _1444)));
        _1465 = select((_112 == 65), 0.0f, _1461);
      } else {
        _1465 = 0.0f;
      }
    }
    _1467 = _lightingParams.y;
    _1471 = saturate(_116 * 0.0625f);  // [sem: expr_sat]
    // [sem: expr_sat]
    _1475 = saturate(1.0f - (select((_1467 == 0.0f), 0.0f, _1465) * _1471)) * saturate(sqrt((_1389 * _1389) + (_1388 * _1388)));
    bool __defer_1464_1483 = false;
    if ((uint)_112 > (uint)50) {
      if (and(((uint)_112 < (uint)68), or(_1001, _1003))) {
        __defer_1464_1483 = true;
      } else {
        _1486 = _1327;
      }
    } else {
      if (_1001) {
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
    _1501 = (((_1488 * _976) - _976) * _976) + 1.0f;
    _1502 = (((_1488 * _1000) - _1000) * _1000) + 1.0f;
    _1503 = (((_1488 * _952) - _952) * _952) + 1.0f;
    _1504 = (((_1488 * _928) - _928) * _928) + 1.0f;
    _1521 = select(_306, 1.0f, saturate((_1488 / (_1501 * _1501)) * _976));
    _1522 = select(_306, 1.0f, saturate((_1488 / (_1502 * _1502)) * _1000));
    _1523 = select(_306, 1.0f, saturate((_1488 / (_1503 * _1503)) * _952));
    _1524 = select(_306, 1.0f, saturate((_1488 / (_1504 * _1504)) * _928));
    _1544 = (((((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1082, _1075, 0))).x) * saturate(_1032)) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_569, _1075, 0))).x) * saturate(_1030))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1082, _570, 0))).x) * saturate(_1034))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_569, _570, 0))).x) * saturate(_1036));
    _1560 = exp2(log2(saturate(max(((1.0f - _1327) * 0.75f), (1.0f - _470)))) * 0.1f);
    _1562 = (_1327 * _1327) + 1.001f;
    _1578 = select(_306, 1.0f, saturate((_1125 * _1125) * exp2(((((_1475 * 40.0f) * ((_1560 + _1562) / (_1562 - _1560))) + 1.0f) * 0.5f) * log2(saturate(_1327 * 1.5f)))));
    if (or(((uint)((int)(_112) + (int)(-12)) < (uint)9), or((_112 == 40), (_898 != 0)))) {
      _1592 = ((saturate(_116 * 0.005f) * (_1578 + -1.0f)) + 1.0f);
      _1593 = false;
      _1594 = max(0.25f, _1544);
    } else {
      _1592 = _1578;
      _1593 = true;
      _1594 = _1544;
    }
    _1595 = _542 - _1386;
    _1596 = _543 - _1387;
    if (or(_693, and(_492, _1593))) {
      _1609 = (31.0f - (saturate(sqrt((_1596 * _1596) + (_1595 * _1595)) * 200.0f) * 24.0f));
    } else {
      _1609 = 63.0f;
    }
    _1614 = (_1327 * 3.0f) * saturate(1.0f - (_1475 * 20.0f));
    if (_693) {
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
    _1636 = max(max(saturate(_1074), min(0.25f, saturate(max(0.0f, (1.0f / (max(_1618, ((_1594 * _1592) * _1609)) + 1.0f)))))), _1635);
    [branch]
    if (_427) {
      _1643 = _bufferSizeAndInvSize.x;
      _1644 = _bufferSizeAndInvSize.y;
      _1647 = (_1643 * ((_1386 * 0.5f) + _104)) + -0.5f;
      _1648 = (_1644 * (_105 - (_1387 * 0.5f))) + -0.5f;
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
      if (_306) {
        _1665 = _bufferSizeAndInvSize.w;
        _1668 = _bufferSizeAndInvSize.z;
        // [sem: _3__36__0__0__g_stencilPrev_gather]
        _1684 = __3__36__0__0__g_stencilPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(((_1653 + 0.5f) * _1668), ((_1654 + 0.5f) * _1665)));
        _1691 = mad(_1684.w, 16777216, mad(_1684.z, 65536, mad(_1684.y, 256, _1684.x)));
        // [sem: expr_sat]
        _1720 = saturate(((float)((bool)(and(((uint)(_1691 & 24) > (uint)23), ((_1691 & 127) != 24))))) * saturate((_1521 * _894) * _1661));
        // [sem: expr_sat]
        _1721 = saturate(((float)((bool)(and(((uint)(_1691 & 6144) > (uint)5888), ((_1691 & 32512) != 6144))))) * saturate((_1522 * _895) * _1662));
        // [sem: expr_sat]
        _1722 = saturate(((float)((bool)(and(((uint)(_1691 & 1572864) > (uint)1507328), ((_1691 & 8323072) != 1572864))))) * saturate((_1523 * _896) * _1660));
        // [sem: expr_sat]
        _1723 = saturate(((float)((bool)(and(((uint)(_1691 & 402653184) > (uint)385875968), ((_1691 & 2130706432) != 402653184))))) * saturate((_1524 * _897) * _1659));
        _1748 = max(saturate(min(max(((_454 / (((_116 * _116) * 0.005f) + 1.0f)) + (_1475 * 500.0f)), 0.03125f), 0.5f) + _1636), saturate(1.0f - dot(float4(_1720, _1721, _1722, _1723), float4(1.0f, 1.0f, 1.0f, 1.0f))));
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
      _1749 = _569;
      _1750 = _570;
      _1751 = saturate(_1521 * _1030);  // [sem: expr_sat]
      _1752 = saturate(_1522 * _1032);  // [sem: expr_sat]
      _1753 = saturate(_1523 * _1034);  // [sem: expr_sat]
      _1754 = saturate(_1524 * _1036);  // [sem: expr_sat]
    }
    _1755 = (uint)((uint)(_1750)) + (uint)(1);
    _1757 = __3__36__0__0__g_specularResultPrev.Load(int3(_1749, _1755, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _1763 = ((float)((bool)(!(_427 ^ ((half)(_1757.w) < 0.0h))))) * _1751;
    _1764 = (uint)((uint)(_1749)) + (uint)(1);
    _1765 = __3__36__0__0__g_specularResultPrev.Load(int3(_1764, _1755, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _1771 = ((float)((bool)(!(_427 ^ ((half)(_1765.w) < 0.0h))))) * _1752;
    _1772 = __3__36__0__0__g_specularResultPrev.Load(int3(_1764, _1750, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _1778 = ((float)((bool)(!(_427 ^ ((half)(_1772.w) < 0.0h))))) * _1753;
    _1779 = __3__36__0__0__g_specularResultPrev.Load(int3(_1749, _1750, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _1785 = ((float)((bool)(!(_427 ^ ((half)(_1779.w) < 0.0h))))) * _1754;
    _1854 = 1.0f / max(((_1471 * 0.000999f) + 1e-06f), dot(float4(_1763, _1771, _1778, _1785), float4(1.0f, 1.0f, 1.0f, 1.0f)));
    _1856 = -0.0f - (min(0.0f, (-0.0f - ((((_1763 * float(_1757.x)) + (_1771 * float(_1765.x))) + (_1778 * float(_1772.x))) + (_1785 * float(_1779.x))))) * _1854);
    _1858 = -0.0f - (min(0.0f, (-0.0f - ((((_1763 * float(_1757.y)) + (_1771 * float(_1765.y))) + (_1778 * float(_1772.y))) + (_1785 * float(_1779.y))))) * _1854);
    _1860 = -0.0f - (min(0.0f, (-0.0f - ((((_1763 * float(_1757.z)) + (_1771 * float(_1765.z))) + (_1778 * float(_1772.z))) + (_1785 * float(_1779.z))))) * _1854);
    _1861 = _1854 * min(0.0f, (-0.0f - ((((_1763 * float(_1757.w)) + (_1771 * float(_1765.w))) + (_1778 * float(_1772.w))) + (_1785 * float(_1779.w)))));
    _1870 = max(_1748, select(_693, 0.0f, (saturate(max(0.0f, saturate(((1.0f - _1300) - _1306) * 2.0f))) * 0.25f)));
    if (_1396 == 0.0f) {
      _1873 = dot(float3(_1856, _1858, _1860), float3(0.212671f, 0.71516f, 0.072169f));
      _1874 = dot(float3(_1401, _1402, _1403), float3(0.212671f, 0.71516f, 0.072169f));
      _1876 = 1.0f / max(1e-06f, _1874);
      _1883 = ((min(_1873, _1129.z) / max(1e-09f, _1873)) * _1134) + saturate(1.0f - _1134);
      _1915 = max(max(max(_1870, ((_1134 * 0.5f) * saturate((((_1326 * 1000.0f) * _1475) * ((float(1.0h / ((half)(8.0h - ((half)(_456 * 7.0h))))) * _1129.z) - _1873)) / max(1e-06f, _1129.z)))), (saturate(((_1873 - _1874) * _1475) * _1876) * 0.875f)), (saturate((_1873 - (_1874 * 4.0f)) * _1876) * 0.25f));
      _1916 = (_1883 * _1856);
      _1917 = (_1883 * _1858);
      _1918 = (_1883 * _1860);
    } else {
      _1915 = _1870;
      _1916 = _1856;
      _1917 = _1858;
      _1918 = _1860;
    }
    _1921 = _temporalReprojectionParams.w;
    _1923 = _environmentLightingHistory[1].w;
    _1926 = saturate(max(min(0.875f, _1915), (_1923 + _1921)));  // [sem: expr_sat]
    _1927 = _1916 * _1203;
    _1928 = _1917 * _1203;
    _1929 = _1918 * _1203;
    _1942 = ((max(0.001f, _1306) + _1861) * _1926) - _1861;
    _1952 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_1926 * (_1401 - _1927)) + _1927))));
    _1953 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_1926 * (_1402 - _1928)) + _1928))));
    _1954 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_1926 * (_1403 - _1929)) + _1929))));
    __3__38__0__1__g_specularResultUAV[int2(_94, _96)] = float4((half)(half(_1952)), (half)(half(_1953)), (half)(half(_1954)), (half)(half(select(_427, (-0.0f - _1942), _1942))));
    __3__38__0__1__g_specularSampleCountUAV[int2(_94, _96)] = saturate((_1594 * 0.984375f) + 0.015625f);
    _1966 = select(_427, 0.0f, _1942);
    _1971 = float(half(lerp(_1966, 1.0f, _1326)));
    _1972 = (_202 == 64);
    _1974 = ((int)(uint)(_181)) ^ 1;
    if ((_1974 & ((int)(uint)(_1972))) == 0) {
      _1990 = saturate(exp2((_1971 * _1971) * (_116 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _1980 = _cavityParams.z;
      _1990 = select((_1980 > 0.0f), 0.0f, 1.0f);  // [sem: expr_sat]
    }
    _1992 = _cavityParams.x;
    _1993 = (_1992 == 0.0f);
    _1994 = select(_1993, 1.0f, _1990);
    if (_1972) {
      _2000 = (_1994 * _1296);
      _2001 = (_1994 * _1297);
      _2002 = (_1994 * _1298);
    } else {
      _2000 = _1296;
      _2001 = _1297;
      _2002 = _1298;
    }
    // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
    _2007 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _470), (1.0f - _1971)), 0.0f);
    _2018 = select(or(_1972, _427), 1.0f, _1994) * _1202;
    if ((uint)_692 > (uint)16) {
      if (and((_112 != 7), (!or((_112 == 6), or((_202 == 106), or(((uint)((int)(_112) + (int)(-27)) < (uint)2), or((_112 == 26), or(_427, _1453)))))))) {
        _2049 = exp2(log2(_1966) * (saturate(_116 * 0.03125f) + 1.0f));
        _2051 = _viewPos.x;
        _2052 = _viewPos.y;
        _2053 = _viewPos.z;
        _2058 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_104, _105), 0.0f);  // [sem: _3__36__0__0__g_puddleMask_sampleLod]
        bool __branch_chain_2043;
        if (or((_112 == 15), or((_202 == 12), ((_110.x & 124) == 16)))) {
          _2077 = false;
          _2078 = true;
          __branch_chain_2043 = true;
        } else {
          if (!((uint)_112 > (uint)10)) {
            _2077 = true;
            _2078 = _1453;
            __branch_chain_2043 = true;
          } else {
            if ((uint)_112 < (uint)20) {
              _2077 = false;
              _2078 = _1453;
              __branch_chain_2043 = true;
            } else {
              if (!(_112 == 97)) {
                _2077 = (_112 != 107);
                _2078 = _1453;
                __branch_chain_2043 = true;
              } else {
                _2275 = _1280;
                _2276 = _1326;
                _2277 = _1270;
                _2278 = _1271;
                _2279 = _1272;
                __branch_chain_2043 = false;
              }
            }
          }
        }
        if (__branch_chain_2043) {
          if (_2058.w < 1.0f) {
            _2082 = _weatherCheckFlag;
            if ((_2082 & 5) == 5) {
              if (_2058.y < 1.0f) {
                _2088 = (_112 == 36);
                if (!_2088) {
                  _2091 = _climateTextureSize.x;
                  _2092 = _climateTextureSize.y;
                  _2098 = _climateTextureOnePixelMeter.x;
                  _2099 = _climateTextureOnePixelMeter.y;
                  // [sem: _3__36__0__0__g_climateSandTex_sampleLod]
                  _2110 = __3__36__0__0__g_climateSandTex.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_2091) >> 1))) + ((_2051 + _421) / _2098)) / ((float)((int)(_2091)))), (1.0f - ((((float)((int)((int)(_2092) >> 1))) + ((_2053 + _423) / _2099)) / ((float)((int)(_2092)))))), 0.0f);
                  _2116 = _2110.x;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2117 = _2110.y;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2118 = _2110.z;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2119 = _2110.w;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                } else {
                  _2116 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2117 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2118 = 0.1f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2119 = 0.5f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                }
                _2121 = _paramGlobalSand.x;
                _2123 = _paramGlobalSand.y;
                _2126 = 1.0f - saturate(((_2052 + _422) - _2121) / _2123);
                if (!(_2126 <= 0.0f)) {
                  _2129 = saturate(_2049);  // [sem: _2049_sat]
                  _2142 = ((_2117 * 0.33951f) + (_2116 * 0.61312f)) + (_2118 * 0.04737f);
                  _2143 = ((_2117 * 0.91636f) + (_2116 * 0.0702f)) + (_2118 * 0.01345f);
                  _2144 = ((_2117 * 0.10958f) + (_2116 * 0.02062f)) + (_2118 * 0.8698f);
                  _2149 = select(_2078, 1.0f, ((float)((bool)(saturate(dot(float3(_460, _461, _462), float3(0.0f, 1.0f, 0.0f))) > 0.5f))));
                  _2151 = _enableSandAO;
                  bool __defer_2128_2184 = false;
                  if (_2151 == 1) {
                    _2154 = 1.0f - _2058.x;  // [sem: _3__36__0__0__g_puddleMask_sampleLod_derived]
                    if (_2088) {
                      _2185 = ((((_2154 * 10.0f) * _2119) * _2126) * _2129);
                      __defer_2128_2184 = true;
                    } else {
                      _2165 = saturate(_2119 + -0.5f);  // [sem: expr_sat]
                      _2188 = _2142;
                      _2189 = _2143;
                      _2190 = _2144;
                      // [sem: _2185_sat]
                      _2191 = ((((_2165 * 2.0f) * max((_2149 * _2058.x), min((_2129 * ((_2058.x * 7.0f) + 3.0f)), (_2165 * 40.0f)))) + (((_2154 * 10.0f) * _2129) * saturate((0.5f - _2119) * 2.0f))) * _2126);
                    }
                  } else {
                    _2183 = ((_2126 * _2119) * _2058.x) * _2149;
                    if (_2088) {
                      _2185 = _2183;
                      __defer_2128_2184 = true;
                    } else {
                      _2188 = _2142;
                      _2189 = _2143;
                      _2190 = _2144;
                      _2191 = _2183;  // [sem: _2185_sat]
                    }
                  }
                  if (__defer_2128_2184) {
                    _2188 = _2142;
                    _2189 = _2143;
                    _2190 = _2144;
                    _2191 = saturate(_2185);  // [sem: _2185_sat]
                  }
                } else {
                  _2188 = 0.0f;
                  _2189 = 0.0f;
                  _2190 = 0.0f;
                  _2191 = 0.0f;  // [sem: _2185_sat]
                }
                _2195 = ((1.0f - _2058.w) * (1.0f - _2058.y)) * _2191;
                _2196 = (_2195 > 0.0001f);
                if (_2196) {
                  if (_2078) {
                    _2199 = saturate(_2195);  // [sem: _2195_sat]
                    _2226 = (((sqrt(_2188 * _1270) - _1270) * _2199) + _1270);
                    _2227 = (((sqrt(_2189 * _1271) - _1271) * _2199) + _1271);
                    _2228 = (((sqrt(_2190 * _1272) - _1272) * _2199) + _1272);
                  } else {
                    _2226 = ((_2195 * (_2188 - _1270)) + _1270);
                    _2227 = ((_2195 * (_2189 - _1271)) + _1271);
                    _2228 = ((_2195 * (_2190 - _1272)) + _1272);
                  }
                } else {
                  _2226 = _1270;
                  _2227 = _1271;
                  _2228 = _1272;
                }
                if (and(_2088, _2196)) {
                  if (_2078) {
                    _2243 = (((sqrt(_1326 * 0.25f) - _1326) * saturate(_2195)) + _1326);
                    _2244 = _2226;
                    _2245 = _2227;
                    _2246 = _2228;
                  } else {
                    _2243 = ((_2195 * (0.25f - _1326)) + _1326);
                    _2244 = _2226;
                    _2245 = _2227;
                    _2246 = _2228;
                  }
                } else {
                  _2243 = _1326;
                  _2244 = _2226;
                  _2245 = _2227;
                  _2246 = _2228;
                }
              } else {
                _2243 = _1326;
                _2244 = _1270;
                _2245 = _1271;
                _2246 = _1272;
              }
              _2247 = saturate(_2244);  // [sem: _2244_sat]
              _2248 = saturate(_2245);  // [sem: _2245_sat]
              _2249 = saturate(_2246);  // [sem: _2246_sat]
              _2254 = (_2243 * (1.0f - _2049)) + _2049;
              _2257 = ((_2243 - _2254) * _2058.y) + _2254;
              _2264 = (((_2049 * _2049) * _2058.z) * ((float)((bool)(_2077)))) * saturate(dot(float3(_460, _461, _462), float3(0.0f, 1.0f, 0.0f)));
              _2265 = _2264 * -0.5f;
              _2275 = (_1280 - (_2049 * _1280));
              _2276 = (_2257 - (_2264 * _2257));
              _2277 = ((_2265 * _2247) + _2247);
              _2278 = ((_2265 * _2248) + _2248);
              _2279 = ((_2265 * _2249) + _2249);
            } else {
              _2275 = _1280;
              _2276 = _1326;
              _2277 = _1270;
              _2278 = _1271;
              _2279 = _1272;
            }
          } else {
            _2275 = _1280;
            _2276 = _1326;
            _2277 = _1270;
            _2278 = _1271;
            _2279 = _1272;
          }
        }
        _2286 = (half)(half(_2275));
        _2287 = (half)(half(_2276));
        _2288 = (half)(half(_2277));
        _2289 = (half)(half(_2278));
        _2290 = (half)(half(_2279));
        _2291 = _2049;
      } else {
        _2286 = _455;
        _2287 = _456;
        _2288 = _457;
        _2289 = _458;
        _2290 = _459;
        _2291 = _1966;
      }
    } else {
      _2286 = _455;
      _2287 = _456;
      _2288 = _457;
      _2289 = _458;
      _2290 = _459;
      _2291 = _1966;
    }
    _2293 = __3__36__0__0__g_sceneShadowColor.Load(int3(_94, _96, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    [branch]
    if (_427) {
      _2299 = __3__36__0__0__g_sceneNormal.Load(int3(_94, _96, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      _2315 = min(1.0f, ((((float)((uint)((uint)(_2299.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _2316 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2299.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _2317 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2299.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _2319 = rsqrt(dot(float3(_2315, _2316, _2317), float3(_2315, _2316, _2317)));  // [sem: invLength]
      _2327 = (half)(half(_2319 * _2315));
      _2328 = (half)(half(_2319 * _2316));
      _2329 = (half)(half(_2319 * _2317));
    } else {
      _2327 = _278;
      _2328 = _279;
      _2329 = _280;
    }
    _2331 = _sunDirection.y;
    _2332 = (_2331 > 0.0f);
    bool __branch_chain_2326;
    if (_2332) {
      __branch_chain_2326 = true;
    } else {
      _2335 = _moonDirection.y;
      if (_2331 > _2335) {
        __branch_chain_2326 = true;
      } else {
        __branch_chain_2326 = false;
      }
    }
    if (__branch_chain_2326) {
      _2338 = _sunDirection.x;
      _2339 = _sunDirection.z;
      _2344 = _2338;
      _2345 = _2331;
      _2346 = _2339;
    } else {
      _2341 = _moonDirection.x;
      _2342 = _moonDirection.z;
      _2344 = _2341;
      _2345 = _2335;
      _2346 = _2342;
    }
    bool __defer_2343_2351 = false;
    if (_2332) {
      __defer_2343_2351 = true;
    } else {
      _2349 = _moonDirection.y;
      if (_2331 > _2349) {
        __defer_2343_2351 = true;
      } else {
        _2387 = _precomputedAmbient7.w;
        _2389 = _underwaterLightExtinction;
        if (!(_2389 == 0.0f)) {
          _2393 = _atmosphereSeaBaseline;
          _2395 = _viewPos.y;
          _2396 = _underwaterExtinctionStartDepth;
          _2399 = _underwaterExtinctionEndDepth;
          _2404 = saturate(((_2393 - _2396) - _2395) / (_2399 - _2396));  // [sem: expr_sat]
        } else {
          _2404 = 0.0f;  // [sem: expr_sat]
        }
        _2406 = _underwatertExtinctionScale.x;
        _2411 = _exposure0.x;
        _2413 = _inverseExposureBoostMax;
        _2419 = _moonDirection.x;
        _2420 = _moonDirection.z;
        _2421 = _sunDirection.x;
        _2422 = _sunDirection.z;
        _2428 = ((exp2(((-0.0f - ((_2389 * _2404) * _2406)) / min(_2413, max(1.0f, _2411))) * 1.442695f) * _2387) * (0.5f - (dot(float3(_2421, _2331, _2422), float3(_2419, _2349, _2420)) * 0.5f)));
      }
    }
    if (__defer_2343_2351) {
      _2353 = _precomputedAmbient7.y;
      _2355 = _underwaterLightExtinction;
      if (!(_2355 == 0.0f)) {
        _2359 = _atmosphereSeaBaseline;
        _2361 = _viewPos.y;
        _2362 = _underwaterExtinctionStartDepth;
        _2365 = _underwaterExtinctionEndDepth;
        _2370 = saturate(((_2359 - _2362) - _2361) / (_2365 - _2362));  // [sem: expr_sat]
      } else {
        _2370 = 0.0f;  // [sem: expr_sat]
      }
      _2372 = _underwatertExtinctionScale.x;
      _2377 = _exposure0.x;
      _2379 = _inverseExposureBoostMax;
      _2428 = (exp2(((-0.0f - ((_2355 * _2370) * _2372)) / min(_2379, max(1.0f, _2377))) * 1.442695f) * _2353);
    }
    _2430 = _earthRadius;
    _2432 = _viewPos.x;
    _2433 = _viewPos.y;
    _2434 = _viewPos.z;
    _2435 = _2432 + _421;
    _2437 = (_2430 + _422) + _2433;
    _2438 = _2434 + _423;
    _2444 = sqrt(((_2435 * _2435) + (_2437 * _2437)) + (_2438 * _2438));
    _2449 = dot(float3((_2435 / _2444), (_2437 / _2444), (_2438 / _2444)), float3(_2344, _2345, _2346));
    _2451 = _atmosphereThickness;
    _2455 = min(max(((_2444 - _2430) / _2451), 16.0f), (_2451 + -16.0f));
    _2463 = max(_2455, 0.0f);
    _2470 = (-0.0f - sqrt((_2463 + (_2430 * 2.0f)) * _2463)) / (_2463 + _2430);
    if (_2449 > _2470) {
      _2493 = ((exp2(log2(saturate((_2449 - _2470) / (1.0f - _2470))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _2493 = ((exp2(log2(saturate((_2470 - _2449) / (_2470 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
    _2497 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_2455 + -16.0f) / (_2451 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _2493), 0.0f);
    _2501 = _rayleighScatteringColor;
    _2514 = _mieAerosolDensity;
    _2515 = _mieAerosolAbsorption;
    _2519 = ((_2497.y * 2e-05f) * _2514) * (_2515 + 1.0f);
    _2521 = _ozoneRatio;
    _2537 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_2501)) >> 16) & 255)))) * 1.9607843e-07f) + (_2521 * 2.0556001e-06f)) * _2497.x) + _2519) * -1.442695f);
    _2538 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_2501)) >> 8) & 255)))) * 1.9607843e-07f) + (_2521 * 4.9788005e-06f)) * _2497.x) + _2519) * -1.442695f);
    _2539 = exp2(((((_2521 * 2.1360002e-07f) + (((float)((uint)((uint)(_2501 & 255)))) * 1.9607843e-07f)) * _2497.x) + _2519) * -1.442695f);
    _2555 = sqrt(_1331);
    _2557 = _cloudAltitude;
    _2563 = (_2557 - (max(((_2555 * _2555) + -400000.0f), 0.0f) * 1e-06f)) - _2433;
    _2571 = _cloudThickness;
    _2575 = (_2571 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_2345 > 0.0f))) - (int)((int)(uint)((int)(_2345 < 0.0f)))))) * 0.5f))) + _2563;
    if (_422 < _2563) {
      _2578 = dot(float3(0.0f, 1.0f, 0.0f), float3(_2344, _2345, _2346));
      _2584 = select((abs(_2578) < 1e-08f), 1e+08f, ((_2575 - dot(float3(0.0f, 1.0f, 0.0f), float3(_421, _422, _423))) / _2578));
      _2590 = ((_2584 * _2344) + _421);
      _2591 = _2575;
      _2592 = ((_2584 * _2346) + _423);
    } else {
      _2590 = _421;
      _2591 = _422;
      _2592 = _423;
    }
    _2603 = _cloudScatteringCoefficient;
    _2604 = _distanceScale;
    _2612 = saturate(abs(_2345) * 4.0f);  // [sem: expr_sat]
    _2614 = (_2612 * _2612) * exp2(((_2604 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_2590 * 5e-05f) + 0.5f), ((_2591 - _2563) / _2571), ((_2592 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_2603 / _2604));
    _2621 = ((1.0f - _2614) * saturate(((_422 - _2571) - _2563) * 0.1f)) + _2614;
    _2622 = _2621 * (((_2538 * 0.33951f) + (_2537 * 0.61312f)) + (_2539 * 0.04737f));
    _2623 = _2621 * (((_2538 * 0.91636f) + (_2537 * 0.0702f)) + (_2539 * 0.01345f));
    _2624 = _2621 * (((_2538 * 0.10958f) + (_2537 * 0.02062f)) + (_2539 * 0.8698f));
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The direct beam's atmospheric transmittance is converted to working space on the three
    //              lines above, and the game converts the result a second time here. The conversion's rows
    //              sum to one, so applying it twice keeps the overall brightness and only pulls the colour
    //              toward grey, which strips the warmth the transmittance itself carries. On uses the single
    //              conversion and keeps every other factor, including the cloud blend already folded into
    //              the inputs and the trailing sun/moon scalar, so low-sun light keeps the colour of the sky
    //              it arrives through. Off is the exact vanilla expression.
    _2640 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_2622 * _2428)
                : ((((_2622 * 0.61312f) + (_2623 * 0.33951f)) + (_2624 * 0.04737f)) * _2428);
    _2641 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_2623 * _2428)
                : ((((_2622 * 0.0702f) + (_2623 * 0.91636f)) + (_2624 * 0.01345f)) * _2428);
    _2642 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_2624 * _2428)
                : ((((_2622 * 0.02062f) + (_2623 * 0.10958f)) + (_2624 * 0.8698f)) * _2428);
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
          float3(_2640, _2641, _2642), DawnDuskFactor(_sunDirection.y));
      _2640 = _rndx_dd_direct.x;
      _2641 = _rndx_dd_direct.y;
      _2642 = _rndx_dd_direct.z;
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
      bool _rndx_purkinje_is_moon = !_2332 && (_sunDirection.y <= _moonDirection.y);
      float3 _rndx_purkinje_light = ApplyPurkinjeShift(
          float3(_2640, _2641, _2642), _sunDirection.y, _rndx_purkinje_is_moon);
      _2640 = _rndx_purkinje_light.x;
      _2641 = _rndx_purkinje_light.y;
      _2642 = _rndx_purkinje_light.z;
    }
    // RenoDX: <<< [Patch: PurkinjeDirectLight]
    _2644 = _lightingParams.x;
    _2645 = float(_2293.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _2646 = float(_2293.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _2647 = float(_2293.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    if (!(_341) || !(or(((uint)_112 < (uint)20), (_112 == 107)))) {
      _2655 = (_112 == 20);
    } else {
      _2655 = true;
    }
    if (_112 == 19) {
      _2664 = true;
      _2667 = _2664;
      _2668 = (_112 == 106);
    } else {
      _2658 = (_112 == 107);
      if (!or((_202 == 26), or(_1453, (_112 == 28)))) {
        _2664 = _2658;
        _2667 = _2664;
        _2668 = (_112 == 106);
      } else {
        _2667 = _2658;
        _2668 = true;
      }
    }
    _2669 = float(_2327);
    _2670 = float(_2328);
    _2671 = float(_2329);
    if (_112 == 97) {
      _2682 = ((int)((uint)((uint)((int)(min16uint)((int)(((int)(((uint16_t)(__3__36__0__0__g_sceneDecalMask.Load(int3(_94, _96, 0)))).x)) & 2)))) >> 1) + (int)(97));
    } else {
      _2682 = _112;
    }
    _2685 = (_2682 == 40);
    _2689 = float(saturate(_200));
    _2690 = _2689 * _2689;
    _2691 = _2690 * _2690;
    _2692 = _2691 * _2691;
    _2694 = _bufferSizeAndInvSize.z;
    _2695 = _bufferSizeAndInvSize.w;
    _2703 = ((_2692 * _2692) * select(or(or(_306, or(_2667, _2668)), _2685), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_2694 * _99), (_2695 * _100)), 0.0f))).y);
    _2708 = _2669 - (_2703 * _2669);
    _2709 = (_2703 * (1.0f - _2670)) + _2670;
    _2710 = _2671 - (_2703 * _2671);
    _2712 = rsqrt(dot(float3(_2708, _2709, _2710), float3(_2708, _2709, _2710)));  // [sem: invLength]
    _2713 = _2708 * _2712;
    _2714 = _2709 * _2712;
    _2715 = _2710 * _2712;
    bool __branch_chain_2681;
    if (_2332) {
      __branch_chain_2681 = true;
    } else {
      _2718 = _moonDirection.y;
      if (_2331 > _2718) {
        __branch_chain_2681 = true;
      } else {
        __branch_chain_2681 = false;
      }
    }
    if (__branch_chain_2681) {
      _2721 = _sunDirection.x;
      _2722 = _sunDirection.z;
      _2727 = _2721;
      _2728 = _2331;
      _2729 = _2722;
    } else {
      _2724 = _moonDirection.x;
      _2725 = _moonDirection.z;
      _2727 = _2724;
      _2728 = _2718;
      _2729 = _2725;
    }
    _2730 = _2640 * _2644;
    _2731 = _2641 * _2644;
    _2732 = _2642 * _2644;
    _2733 = _2727 - _463;
    _2734 = _2728 - _465;
    _2735 = _2729 - _467;
    _2737 = rsqrt(dot(float3(_2733, _2734, _2735), float3(_2733, _2734, _2735)));  // [sem: invLength]
    _2738 = _2737 * _2733;
    _2739 = _2737 * _2734;
    _2740 = _2737 * _2735;
    _2741 = dot(float3(_2669, _2670, _2671), float3(_2727, _2728, _2729));
    _2742 = dot(float3(_2713, _2714, _2715), float3(_2727, _2728, _2729));
    _2744 = saturate(dot(float3(_2713, _2714, _2715), float3(_464, _466, _468)));  // [sem: expr_sat]
    _2746 = saturate(dot(float3(_2713, _2714, _2715), float3(_2738, _2739, _2740)));  // [sem: expr_sat]
    _2749 = saturate(dot(float3(_2727, _2728, _2729), float3(_2738, _2739, _2740)));  // [sem: expr_sat]
    _2751 = float(max(0.010002136h, _2287));
    _2752 = saturate(_2741);  // [sem: _2741_sat]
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
    float _rndx_spec_rough = _2751;
    if (SPECULAR_AA > 0.0f) {
      _rndx_spec_rough = NDFFilterRoughnessCS(float3(_2713, _2714, _2715), _2751, SPECULAR_AA);
    }
    _2753 = _rndx_spec_rough * _rndx_spec_rough;
    // RenoDX: <<< [Patch: MaterialSpecularAA]
    _2754 = _2753 * _2753;
    _2755 = 1.0f - _2754;
    _2756 = 1.0f - _2749;
    _2757 = _2756 * _2756;
    _2760 = ((_2757 * _2757) * _2756) + _2749;
    _2761 = 1.0f - _2752;
    _2762 = _2761 * _2761;
    _2767 = 1.0f - _2744;
    _2768 = _2767 * _2767;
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
      float _eon_LdotV = dot(float3(_2727, _2728, _2729), float3(_464, _466, _468));
      _2796 = _2752 * EON_DiffuseScalar(_2752, _2744, _eon_LdotV, _2751);
    } else {
      _2796 = saturate((_2752 * 0.31830987f) * ((((((1.0f - ((_2762 * _2762) * (_2761 * 0.75f))) * (1.0f - ((_2768 * _2768) * (_2767 * 0.75f)))) - _2760) * saturate((_2755 * 2.2f) + -0.5f)) + _2760) + ((exp2(-0.0f - (max(((_2755 * 73.2f) + -21.2f), 8.9f) * sqrt(_2746))) * _2749) * ((((_2755 * 34.5f) + -59.0f) * _2755) + 24.5f))));
    }
    // RenoDX: <<< [Patch: MaterialDiffuseBRDF]
    _2797 = _2682 & 126;
    bool __branch_chain_2726;
    if (or((_2682 == 98), (_2797 == 96))) {
      _2808 = true;
      __branch_chain_2726 = true;
    } else {
      if ((uint)((int)(_2682) + (int)(-105)) < (uint)2) {
        _2808 = _180;
        __branch_chain_2726 = true;
      } else {
        if (!((uint)((int)(_2682) + (int)(-11)) < (uint)9)) {
          _2808 = false;
          __branch_chain_2726 = true;
        } else {
          __branch_chain_2726 = false;
        }
      }
    }
    if (__branch_chain_2726) {
      if (or((_2682 == 65), or((_2682 == 107), _2808))) {
        _2816 = 0.0f;
      } else {
        _2816 = float(_2286);
      }
    } else {
      _2816 = 0.0f;
    }
    _2818 = ((_2682 & 123) == 51);
    _2819 = float(_2288);
    _2820 = float(_2289);
    _2821 = float(_2290);
    if (_2818) {
      _2828 = saturate(((_2820 + _2819) + _2821) * 1.2f);  // [sem: expr_sat]
    } else {
      _2828 = 1.0f;  // [sem: expr_sat]
    }
    _2834 = (0.7f / min(max(max(max(_2819, _2820), _2821), 0.01f), 0.7f)) * _2828;
    _2844 = (((_2834 * _2819) + -0.04f) * _2816) + 0.04f;
    _2845 = (((_2834 * _2820) + -0.04f) * _2816) + 0.04f;
    _2846 = (((_2834 * _2821) + -0.04f) * _2816) + 0.04f;
    _2847 = float(_2287);
    _2848 = (_2797 == 64);
    _2851 = ((((int)(uint)(_2848)) & _1974) == 0);
    if (_2851) {
      _2863 = saturate(exp2((_2847 * _2847) * (_116 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _2853 = _cavityParams.z;
      _2863 = select((_2853 > 0.0f), 0.0f, 1.0f);  // [sem: expr_sat]
    }
    _2864 = select(_1993, 1.0f, _2863);
    if (_2848) {
      _2870 = (_2864 * _2844);
      _2871 = (_2864 * _2845);
      _2872 = (_2864 * _2846);
    } else {
      _2870 = _2844;
      _2871 = _2845;
      _2872 = _2846;
    }
    _2875 = saturate(1.0f - saturate(dot(float3(_464, _466, _468), float3(_2738, _2739, _2740))));  // [sem: expr_sat]
    _2876 = _2875 * _2875;
    _2878 = (_2876 * _2876) * _2875;
    _2881 = _2878 * saturate(_2871 * 50.0f);
    _2882 = 1.0f - _2878;
    if (!_306) {
      _2890 = saturate(_2742);  // [sem: _2742_sat]
      _2891 = 1.0f - _2753;
      _2903 = (((_2754 * _2746) - _2746) * _2746) + 1.0f;
      _2907 = (_2754 / ((_2903 * _2903) * 3.1415927f)) * (0.5f / ((((_2891 * _2744) + _2753) * _2742) + (((_2891 * _2742) + _2753) * _2744)));
      _2921 = ((_2890 * _2645) * max((_2907 * ((_2882 * _2870) + _2881)), 0.0f));
      _2922 = ((_2890 * _2646) * max((_2907 * ((_2882 * _2871) + _2881)), 0.0f));
      _2923 = ((_2890 * _2647) * max((_2907 * ((_2882 * _2872) + _2881)), 0.0f));
    } else {
      _2921 = 0.0f;
      _2922 = 0.0f;
      _2923 = 0.0f;
    }
    // RenoDX: >>> [Patch: MaterialDiffraction] [Version: 1.16.00]
    // Description: Adds a wavelength-dependent tint and speckle to specular highlights on
    //              materials with a metal/specular weight, approximating the iridescence of
    //              finely structured surfaces that a single-lobe GGX cannot produce; the effect
    //              is blended by the material weight so dielectrics are unaffected. Gated by
    //              DIFFRACTION; at 0 the branch does not execute and the specular RGB is
    //              untouched.
    if (DIFFRACTION > 0.0f && _2816 > 0.0f) {
      float3 _rndx_dShift = DiffractionShiftAndSpeckleCS(
          _2746, _2744, _rndx_spec_rough,
          float2(_104, _105), _116,
          float3(_2738, _2739, _2740),
          float3(_2713, _2714, _2715),
          float3(_2819, _2820, _2821));
      float3 _rndx_dMod = lerp(1.0f, _rndx_dShift, DIFFRACTION * _2816);
      _2921 *= _rndx_dMod.x;
      _2922 *= _rndx_dMod.y;
      _2923 *= _rndx_dMod.z;
    }
    // RenoDX: <<< [Patch: MaterialDiffraction]
    // RenoDX: >>> [Patch: MaterialSmoothTerminator] [Version: 1.16.00]
    // Description: Softens the geometric shadow terminator after this branch has resolved its diffuse
    //              scalar and specular RGB. The factor is derived from the matched N.L, V.H, and N.H
    //              roles and multiplies all four resolved outputs at their shared post-branch boundary.
    //              The entire mutation is inside the SMOOTH_TERMINATOR gate; at 0 no output is written.
    if (SMOOTH_TERMINATOR > 0.0f) {
      float _rndx_c2 = CallistoSmoothTerminator(_2752, _2749, _2746, SMOOTH_TERMINATOR, 0.5f);
      _2796 *= _rndx_c2;
      _2921 *= _rndx_c2;
      _2922 *= _rndx_c2;
      _2923 *= _rndx_c2;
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
          float3(_2727, _2728, _2729),
          float3(_2669, _2670, _2671),
          _2741,
          float3(_2819, _2820, _2821),
          float3(_2645, _2646, _2647),
          float3(_2730, _2731, _2732),
          FOLIAGE_TRANSMISSION_THICKNESS);

      _rndx_foliageTransR = _rndx_ftResult.transmission.x;
      _rndx_foliageTransG = _rndx_ftResult.transmission.y;
      _rndx_foliageTransB = _rndx_ftResult.transmission.z;

      if (_rndx_ftResult.diffuseScale > 0.0f) {
        _2796 *= _rndx_ftResult.diffuseScale;
      } else {
        float _rndx_wrap = 0.25f * (1.0f - FOLIAGE_TRANSMISSION_THICKNESS);
        _2796 = max(0.0f, (_2741 + _rndx_wrap) / (1.0f + _rndx_wrap)) * 0.31830987334251404f * 0.75f;
      }
    }
    // RenoDX: <<< [Patch: FoliageTransmission]
    if (or(_2655, (_2797 == 6))) {
      _2932 = ((max(0.0f, (0.3f - _2741)) * 0.23190688f) + _2796);
    } else {
      _2932 = _2796;
    }
    if (_2685) {
      _2939 = max(0.0f, (0.3f - _2741)) * 0.23190688f;
      _2947 = ((_2939 + _2932) * _2645);
      _2948 = ((_2939 + _2932) * _2646);
      _2949 = ((_2939 + _2932) * _2647);
    } else {
      _2947 = (_2645 * _2932);
      _2948 = (_2646 * _2932);
      _2949 = (_2647 * _2932);
    }
    _2953 = (_2947 * _2730) + (_1260 * _1202);
    _2954 = (_2948 * _2731) + (_1261 * _1202);
    _2955 = (_2949 * _2732) + (_1262 * _1202);
    // RenoDX: >>> [Patch: FoliageTransmission] [Version: 1.16.00]
    // Description: Adds the gated foliage transmission accumulated above to the three clean-decompile direct-diffuse outputs after all native component equations have completed. With the feature disabled the accumulators are zero, so this insertion is exactly neutral.
    _2953 += _rndx_foliageTransR;
    _2954 += _rndx_foliageTransG;
    _2955 += _rndx_foliageTransB;
    // RenoDX: <<< [Patch: FoliageTransmission]
    _2957 = _frameNumber.x;
    _2958 = (uint)((uint)(_2957)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_2958)) + (uint)((uint)(_94)))) | (int)((int)((uint)((uint)(_2958)) + (uint)((uint)(_96))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_94) >> 5), ((int)(_96) >> 5))] = float4((half)(half(_2953)), (half)(half(_2954)), (half)(half(_2955)), 1.0f);
    }
    _2973 = ((uint)(_2682 & 24) > (uint)23);
    if (_2851) {
      _2990 = saturate(exp2((_2847 * _2847) * (_116 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _2980 = _cavityParams.z;
      _2990 = select((_2980 > 0.0f), select(_181, 0.0f, _453), 1.0f);  // [sem: expr_sat]
    }
    _2992 = _cavityParams.x;
    _2997 = _underwaterLightExtinction;
    if (!(_2997 == 0.0f)) {
      _3001 = _atmosphereSeaBaseline;
      _3003 = _viewPos.y;
      _3004 = _underwaterExtinctionStartDepth;
      _3007 = _underwaterExtinctionEndDepth;
      _3013 = (-0.0f - saturate(((_3001 - _3004) - _3003) / (_3007 - _3004)));
    } else {
      _3013 = -0.0f;
    }
    _3015 = _underwatertExtinctionScale.x;
    _3019 = _exposure0.x;
    _3021 = _inverseExposureBoostMax;
    _3025 = exp2((((_3013 * _2997) * _3015) / min(_3021, max(1.0f, _3019))) * 1.442695f);
    _3041 = select(_2848, 1.0f, (select((_2992 == 0.0f), 1.0f, _2990) * select(and(_180, _2973), (1.0f - _453), 1.0f)));
    _3045 = min(60000.0f, ((((((_2007.x * _2000) + _2007.y) * _1952) * _2018) - min(0.0f, (-0.0f - ((_2730 * _2921) * _3025)))) * _3041));
    _3046 = min(60000.0f, ((((((_2007.x * _2001) + _2007.y) * _1953) * _2018) - min(0.0f, (-0.0f - ((_2731 * _2922) * _3025)))) * _3041));
    _3047 = min(60000.0f, ((((((_2007.x * _2002) + _2007.y) * _1954) * _2018) - min(0.0f, (-0.0f - ((_2732 * _2923) * _3025)))) * _3041));
    _3049 = _renderParams.x;
    _3050 = 1.0f - _3049;
    _3060 = float(half((_3049 * _2819) + _3050));
    _3061 = float(half((_3049 * _2820) + _3050));
    _3062 = float(half((_3049 * _2821) + _3050));
    if (_2818) {
      _3069 = saturate(((_3060 + _3061) + _3062) * 1.2f);  // [sem: expr_sat]
    } else {
      _3069 = 1.0f;  // [sem: expr_sat]
    }
    _3070 = float(_2286);
    _3076 = (0.7f / min(max(max(max(_3060, _3061), _3062), 0.01f), 0.7f)) * _3069;
    _3083 = ((_3076 * _3060) + -0.04f) * _3070;
    _3084 = ((_3076 * _3061) + -0.04f) * _3070;
    _3085 = ((_3076 * _3062) + -0.04f) * _3070;
    _3086 = _3083 + 0.04f;
    _3087 = _3084 + 0.04f;
    _3088 = _3085 + 0.04f;
    _3092 = (_3086 * _2007.x) + _2007.y;
    _3093 = (_3087 * _2007.x) + _2007.y;
    _3094 = (_3088 * _2007.x) + _2007.y;
    _3096 = (1.0f - _2007.y) - _2007.x;
    _3103 = ((0.96f - _3083) * 0.04761905f) + _3086;
    _3104 = ((0.96f - _3084) * 0.04761905f) + _3087;
    _3105 = ((0.96f - _3085) * 0.04761905f) + _3088;
    _3122 = saturate(1.0f - _2291);  // [sem: expr_sat]
    _3123 = (((_3092 * _3103) / (1.0f - (_3103 * _3096))) * _3096) * _3122;
    _3124 = (((_3093 * _3104) / (1.0f - (_3104 * _3096))) * _3096) * _3122;
    _3125 = (((_3094 * _3105) / (1.0f - (_3105 * _3096))) * _3096) * _3122;
    _3136 = float(1.0h - _2286);
    _3146 = half(((_3060 * _3136) * saturate((1.0f - _3123) - _3092)) + _3123);
    _3147 = half(((_3061 * _3136) * saturate((1.0f - _3124) - _3093)) + _3124);
    _3148 = half(((_3062 * _3136) * saturate((1.0f - _3125) - _3094)) + _3125);
    _3153 = ((__3__36__0__0__g_caustic.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_104, _105), 0.0f)).x) * 0.31830987f;
    _3161 = _renderParams2.x;
    if (and(_2848, (_3161 == 0.0f))) {
      _3175 = true;
      _3176 = (half)(exp2((half)((half)(log2(_3146)) * 0.5h)));
      _3177 = (half)(exp2((half)((half)(log2(_3147)) * 0.5h)));
      _3178 = (half)(exp2((half)((half)(log2(_3148)) * 0.5h)));
    } else {
      _3175 = false;
      _3176 = _3146;
      _3177 = _3147;
      _3178 = _3148;
    }
    _3179 = float(_3176);
    _3180 = float(_3177);
    _3181 = float(_3178);
    _3182 = _3179 * ((_3153 * _2640) + _2953);
    _3183 = _3180 * ((_3153 * _2641) + _2954);
    _3184 = _3181 * ((_3153 * _2642) + _2955);
    _3194 = (_3182 * select(_3175, _3179, 1.0f)) + (_3045 * _3070);
    _3195 = (_3183 * select(_3175, _3180, 1.0f)) + (_3046 * _3070);
    _3196 = (_3184 * select(_3175, _3181, 1.0f)) + (_3047 * _3070);
    if (!_137) {
      _3198 = QuadReadLaneAt(_3194, 0);
      _3199 = QuadReadLaneAt(_3195, 0);
      _3200 = QuadReadLaneAt(_3196, 0);
      _3201 = QuadReadLaneAt(_3194, 1);
      _3202 = QuadReadLaneAt(_3195, 1);
      _3203 = QuadReadLaneAt(_3196, 1);
      _3207 = QuadReadLaneAt(_3194, 2);
      _3208 = QuadReadLaneAt(_3195, 2);
      _3209 = QuadReadLaneAt(_3196, 2);
      _3213 = QuadReadLaneAt(_3194, 3);
      _3214 = QuadReadLaneAt(_3195, 3);
      _3215 = QuadReadLaneAt(_3196, 3);
      _3223 = ((((_3201 + _3198) + _3207) + _3213) * 0.25f);
      _3224 = ((((_3202 + _3199) + _3208) + _3214) * 0.25f);
      _3225 = ((((_3203 + _3200) + _3209) + _3215) * 0.25f);
    } else {
      _3223 = _3194;
      _3224 = _3195;
      _3225 = _3196;
    }
    _3228 = ((((int)(_94) | (int)(_96)) & 1) == 0);
    [branch]
    if (_3228) {
      _3230 = dot(float3(_3223, _3224, _3225), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_94) >> 1), ((int)(_96) >> 1))] = float4(min(60000.0f, _3223), min(60000.0f, _3224), min(60000.0f, _3225), min(60000.0f, select((_1064 != 0), (-0.0f - _3230), _3230)));
    }
    if (!_137) {
      _3243 = QuadReadLaneAt(_3045, 0);
      _3244 = QuadReadLaneAt(_3046, 0);
      _3245 = QuadReadLaneAt(_3047, 0);
      _3246 = QuadReadLaneAt(_3045, 1);
      _3247 = QuadReadLaneAt(_3046, 1);
      _3248 = QuadReadLaneAt(_3047, 1);
      _3252 = QuadReadLaneAt(_3045, 2);
      _3253 = QuadReadLaneAt(_3046, 2);
      _3254 = QuadReadLaneAt(_3047, 2);
      _3258 = QuadReadLaneAt(_3045, 3);
      _3259 = QuadReadLaneAt(_3046, 3);
      _3260 = QuadReadLaneAt(_3047, 3);
      _3268 = ((((_3246 + _3243) + _3252) + _3258) * 0.25f);
      _3269 = ((((_3247 + _3244) + _3253) + _3259) * 0.25f);
      _3270 = ((((_3248 + _3245) + _3254) + _3260) * 0.25f);
    } else {
      _3268 = _3045;
      _3269 = _3046;
      _3270 = _3047;
    }
    _3285 = _isPhotosensitiveMode_isAllolwBlood;
    _3290 = _exposure0.y;
    _3293 = (min(_3290, 20.0f) * 0.01f) * select(((_3285 & 2) != 0), 0.02f, 1.0f);
    _3300 = max(min(60000.0f, (_3293 * (pow(_3268, 1.25f)))), 1e-05f);
    _3301 = max(min(60000.0f, (_3293 * (pow(_3269, 1.25f)))), 1e-05f);
    _3302 = max(min(60000.0f, (_3293 * (pow(_3270, 1.25f)))), 1e-05f);
    _3308 = (max(max(_3300, _3301), _3302) + min(min(_3300, _3301), _3302)) * 0.5f;
    _3312 = min(_3308, 100.0f);
    _3313 = _3312 * (_3300 / _3308);
    _3314 = _3312 * (_3301 / _3308);
    _3315 = _3312 * (_3302 / _3308);
    _3316 = (float)((int)(_94));
    _3317 = (float)((int)(_96));
    _3321 = _bufferSizeAndInvSize.z;
    _3322 = _bufferSizeAndInvSize.w;
    _3324 = _glareSourceSpecularSize.x;
    _3325 = _glareSourceSpecularSize.y;
    _3326 = (float)((uint)((uint)(_3324)));
    _3327 = (float)((uint)((uint)(_3325)));
    _3328 = _3326 * _3321;
    _3330 = _3327 * _3322;
    _3334 = (int)(floor(_3328 * (_3316 + 1.0f)));
    _3335 = (int)(floor(_3330 * (_3317 + 1.0f)));
    if (_3228) {
      [branch]
      if (and((_3335 != ((int)(floor(_3330 * (_3317 + -1.0f))))), (_3334 != ((int)(floor(_3328 * (_3316 + -1.0f))))))) {
        _3355 = ((((float)((int)(_3334))) + 0.5f) / _3326) + _548;
        _3356 = ((((float)((int)(_3335))) + 0.5f) / _3327) - _549;
        _3358 = _glareSourceSpecularHistoryWeight;
        _3368 = select(or(or((_3355 < 0.0f), (_3355 > 1.0f)), or((_3356 < 0.0f), (_3356 > 1.0f))), 1.0f, saturate(max(_3358, max(_1245, saturate(1.0f - (saturate(_1098) * 2.0f))))));
        [branch]
        if (_3368 < 1.0f) {
          // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod]
          _3373 = __3__36__0__0__g_glareSourceSpecularPrev.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3355, _3356), 0.0f);
          _3380 = min(0.0f, (-0.0f - _3373.x));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _3381 = min(0.0f, (-0.0f - _3373.y));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _3382 = min(0.0f, (-0.0f - _3373.z));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _3393 = (((_3380 + _3313) * _3368) - _3380);
          _3394 = (((_3381 + _3314) * _3368) - _3381);
          _3395 = (((_3382 + _3315) * _3368) - _3382);
        } else {
          _3393 = _3313;
          _3394 = _3314;
          _3395 = _3315;
        }
        __3__38__0__1__g_glareSourceSpecularUAV[int2(_3334, _3335)] = float3(_3393, _3394, _3395);
      }
    }
    if (_2973) {
      _3407 = and((_2286 == 0.0h), and(and((_3176 < 0.010002136h), (_3177 < 0.010002136h)), (_3178 < 0.010002136h)));
    } else {
      _3407 = false;
    }
    _3408 = (_2682 == 96);
    bool __defer_3406_3416 = false;
    if ((or(_2973, or(_3408, _2848))) || ((!(or(_2973, or(_3408, _2848)))) && (and((_116 <= 10.0f), ((uint)((int)(_2682) + (int)(-97)) < (uint)2))))) {
      __defer_3406_3416 = true;
    } else {
      _3448 = (_3182 + _3045);
      _3449 = (_3183 + _3046);
      _3450 = (_3184 + _3047);
    }
    if (__defer_3406_3416) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_94, _96)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3045)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3046)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3047)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _1966)))))));
      _3435 = _enableSpecularBlur;
      if (or(_3408, or(_2848, (_3435 != 0)))) {
        _3448 = (_3182 + _3045);
        _3449 = (_3183 + _3046);
        _3450 = (_3184 + _3047);
      } else {
        _3448 = _3182;
        _3449 = _3183;
        _3450 = _3184;
      }
    }
    _3451 = min(60000.0f, _3448);
    _3452 = min(60000.0f, _3449);
    _3453 = min(60000.0f, _3450);
    if (!_121) {
      [branch]
      if (_3407) {
        _3458 = __3__38__0__1__g_sceneColorUAV[int2(_94, _96)].x;
        _3459 = __3__38__0__1__g_sceneColorUAV[int2(_94, _96)].y;
        _3460 = __3__38__0__1__g_sceneColorUAV[int2(_94, _96)].z;
        _3465 = (_3458 + _3451);
        _3466 = (_3459 + _3452);
        _3467 = (_3460 + _3453);
      } else {
        _3465 = _3451;
        _3466 = _3452;
        _3467 = _3453;
      }
      _3469 = _renderParams.y;
      if (!(_3469 == 0.0f)) {
        _3473 = _exposure3.w;
        _3476 = dot(float3(_3465, _3466, _3467), float3(0.212671f, 0.71516f, 0.072169f));
        _3477 = min((max(0.01f, _3473) * 4096.0f), _3476);
        _3481 = max(1e-09f, _3476);
        _3486 = ((_3477 * _3465) / _3481);
        _3487 = ((_3477 * _3466) / _3481);
        _3488 = ((_3477 * _3467) / _3481);
      } else {
        _3486 = _3465;
        _3487 = _3466;
        _3488 = _3467;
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
        _3486 *= _rndx_ao;
        _3487 *= _rndx_ao;
        _3488 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_94, _96)] = float4(_3486, _3487, _3488, 1.0f);
    }
  }
}
