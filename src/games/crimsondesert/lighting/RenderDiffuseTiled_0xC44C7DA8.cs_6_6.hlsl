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
  int _63;
  int _64;
  int4 _72;
  int _73;
  int _74;
  int _75;
  int _76;
  int _82;
  int _86;
  uint _92;
  uint _94;
  float _97;
  float _98;
  float _100;
  float _101;
  float _102;
  float _103;
  float _105;
  uint2 _108;
  int _110;
  float _112;
  float _113;
  float _114;
  bool _119;
  float _120;
  float _121;
  bool _122;
  float _123;
  bool _124;
  float _125;
  bool _126;
  float _127;
  bool _128;
  half _269;
  half _270;
  half _271;
  half _272;
  half _273;
  float _331;
  float _332;
  float _333;
  bool _349;
  bool _370;
  half _378;
  float _431;
  float _442;
  float _443;
  half _451;
  half _452;
  float _453;
  half _454;
  half _455;
  half _456;
  float _457;
  bool _490;
  float _499;
  float _540;
  float _541;
  float _632;
  float _710;
  float _892;
  float _893;
  float _894;
  float _895;
  int _896;
  float _1061;
  int _1062;
  float _1119;
  float _1157;
  float _1242;
  float _1243;
  float _1244;
  float _1245;
  float _1250;
  float _1276;
  half _1302;
  bool _1315;
  half _1322;
  float _1340;
  float _1441;
  float _1458;
  float _1462;
  float _1483;
  float _1589;
  bool _1590;
  float _1591;
  float _1606;
  float _1615;
  float _1632;
  float _1745;
  int _1746;
  int _1747;
  float _1748;
  float _1749;
  float _1750;
  float _1751;
  float _1912;
  float _1913;
  float _1914;
  float _1915;
  float _1987;
  float _1997;
  float _1998;
  float _1999;
  bool _2074;
  bool _2075;
  float _2113;
  float _2114;
  float _2115;
  float _2116;
  float _2182;
  float _2185;
  float _2186;
  float _2187;
  float _2188;
  float _2223;
  float _2224;
  float _2225;
  float _2240;
  float _2241;
  float _2242;
  float _2243;
  float _2272;
  float _2273;
  float _2274;
  float _2275;
  float _2276;
  half _2283;
  half _2284;
  half _2285;
  half _2286;
  half _2287;
  float _2288;
  half _2324;
  half _2325;
  half _2326;
  float _2341;
  float _2342;
  float _2343;
  float _2367;
  float _2401;
  float _2425;
  float _2490;
  float _2587;
  float _2588;
  float _2589;
  bool _2652;
  bool _2661;
  bool _2664;
  bool _2665;
  int _2679;
  float _2724;
  float _2725;
  float _2726;
  bool _2805;
  float _2813;
  float _2825;
  float _2860;
  float _2867;
  float _2868;
  float _2869;
  float _2918;
  float _2919;
  float _2920;
  float _2929;
  float _2944;
  float _2945;
  float _2946;
  float _2987;
  float _3010;
  float _3066;
  bool _3172;
  half _3173;
  half _3174;
  half _3175;
  float _3220;
  float _3221;
  float _3222;
  bool _3248;
  float _3289;
  float _3290;
  float _3291;
  float _3306;
  float _3307;
  float _3308;
  float _3327;
  float _3328;
  float _3329;
  uint4 _137;
  float4 _143;
  half _152;
  half _156;
  half _161;
  half _170;
  half _174;
  uint _177;
  bool _178;
  bool _179;
  float _189;
  float _190;
  float _191;
  float _193;
  half _197;
  half _198;
  half _199;
  int _200;
  bool _201;
  half _214;
  half _215;
  float _220;
  float _221;
  float _225;
  float _227;
  float _234;
  float _235;
  float _236;
  float _238;
  float _241;
  float _242;
  float _243;
  float _244;
  float _251;
  float _252;
  float _253;
  half _275;
  half _276;
  half _277;
  half _278;
  half _282;
  half _283;
  half _284;
  half _300;
  half _301;
  half _302;
  bool _303;
  bool _304;
  bool _305;
  half4 _308;
  float _312;
  float _313;
  float _314;
  float _316;
  half4 _320;
  float4 _335;
  bool _339;
  float _356;
  float _357;
  float _358;
  half2 _360;
  float _380;
  float _382;
  float _384;
  float _385;
  float _386;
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
  float _418;
  float _419;
  float _420;
  float _421;
  float _423;
  bool _425;
  uint _433;
  half _444;
  bool _446;
  float _458;
  float _459;
  float _460;
  float _461;
  float _462;
  float _463;
  float _464;
  float _465;
  float _466;
  float _468;
  int _469;
  bool _470;
  float _501;
  float _502;
  float _503;
  float _505;
  float _506;
  float _507;
  float _509;
  float _510;
  float _511;
  float _513;
  float _514;
  float _515;
  float _527;
  float2 _534;
  float _543;
  float _545;
  float _548;
  float _549;
  float _557;
  float _559;
  float _560;
  float _563;
  float _564;
  int _567;
  int _568;
  float _569;
  float _570;
  float _573;
  float _574;
  float _575;
  float _576;
  int4 _579;
  int _602;
  float _623;
  float _624;
  float _625;
  float _627;
  float _628;
  float _629;
  float _638;
  float _639;
  float _640;
  float _641;
  float _642;
  float _643;
  float _647;
  float _664;
  float _665;
  float _668;
  bool _683;
  float _685;
  float _687;
  int _690;
  bool _691;
  float _694;
  float _695;
  float _696;
  float _716;
  float _718;
  float _723;
  float _724;
  float _725;
  float _726;
  float _727;
  float _728;
  float _729;
  float _730;
  float _732;
  float _745;
  float _746;
  float _747;
  float _748;
  bool _752;
  int _753;
  int _754;
  int _755;
  int _756;
  bool _778;
  int _780;
  bool _782;
  int _784;
  bool _786;
  int _788;
  bool _790;
  bool _803;
  bool _812;
  bool _834;
  int4 _898;
  float _917;
  float _918;
  float _919;
  float _921;
  float _926;
  float _941;
  float _942;
  float _943;
  float _945;
  float _950;
  float _965;
  float _966;
  float _967;
  float _969;
  float _974;
  float _989;
  float _990;
  float _991;
  float _993;
  float _998;
  bool _999;
  bool _1001;
  float _1003;
  float _1020;
  float _1021;
  float _1022;
  float _1023;
  float _1028;
  float _1030;
  float _1032;
  float _1034;
  float _1036;
  float _1037;
  float _1038;
  float _1039;
  int _1042;
  int _1043;
  int _1051;
  int _1053;
  float _1064;
  float _1066;
  float _1069;
  float _1072;
  uint _1073;
  half4 _1075;
  uint _1080;
  half4 _1081;
  half4 _1086;
  half4 _1091;
  float _1096;
  float _1105;
  float _1110;
  float _1121;
  float _1123;
  float _1124;
  float4 _1127;
  float _1132;
  float _1134;
  float _1136;
  float _1137;
  float _1138;
  float _1139;
  float _1152;
  float _1198;
  float _1199;
  float _1200;
  float _1216;
  float _1217;
  float _1218;
  float _1221;
  float _1237;
  float _1257;
  float _1258;
  float _1259;
  float _1267;
  float _1268;
  float _1269;
  float _1277;
  float _1283;
  float _1293;
  float _1294;
  float _1295;
  float _1297;
  float _1303;
  float _1323;
  float _1324;
  float _1328;
  float _1343;
  float _1344;
  float _1346;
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
  float _1366;
  float _1370;
  float _1372;
  float _1380;
  float _1381;
  float _1382;
  float _1383;
  float _1384;
  float _1385;
  float _1386;
  float _1393;
  float _1397;
  float _1398;
  float _1399;
  float _1400;
  float _1401;
  float _1403;
  float _1406;
  float _1432;
  float _1443;
  float _1449;
  bool _1450;
  float _1464;
  float _1468;
  float _1472;
  float _1484;
  float _1485;
  float _1498;
  float _1499;
  float _1500;
  float _1501;
  float _1518;
  float _1519;
  float _1520;
  float _1521;
  float _1541;
  float _1557;
  float _1559;
  float _1575;
  float _1592;
  float _1593;
  float _1611;
  float _1625;
  float _1633;
  float _1640;
  float _1641;
  float _1644;
  float _1645;
  int _1648;
  int _1649;
  float _1650;
  float _1651;
  float _1652;
  float _1653;
  float _1654;
  float _1655;
  float _1656;
  float _1657;
  float _1658;
  float _1659;
  float _1662;
  float _1665;
  int4 _1681;
  int _1688;
  float _1717;
  float _1718;
  float _1719;
  float _1720;
  uint _1752;
  half4 _1754;
  float _1760;
  uint _1761;
  half4 _1762;
  float _1768;
  half4 _1769;
  float _1775;
  half4 _1776;
  float _1782;
  float _1851;
  float _1853;
  float _1855;
  float _1857;
  float _1858;
  float _1867;
  float _1870;
  float _1871;
  float _1873;
  float _1880;
  float _1918;
  float _1920;
  float _1923;
  float _1924;
  float _1925;
  float _1926;
  float _1939;
  float _1949;
  float _1950;
  float _1951;
  float _1963;
  float _1968;
  bool _1969;
  int _1971;
  float _1977;
  float _1989;
  bool _1990;
  float _1991;
  float2 _2004;
  float _2015;
  float _2046;
  float _2048;
  float _2049;
  float _2050;
  float4 _2055;
  int _2079;
  bool _2085;
  int _2088;
  int _2089;
  float _2095;
  float _2096;
  float4 _2107;
  float _2118;
  float _2120;
  float _2123;
  float _2126;
  float _2139;
  float _2140;
  float _2141;
  float _2146;
  int _2148;
  float _2151;
  float _2162;
  float _2180;
  float _2192;
  bool _2193;
  float _2196;
  float _2244;
  float _2245;
  float _2246;
  float _2251;
  float _2254;
  float _2261;
  float _2262;
  half4 _2290;
  uint _2296;
  float _2312;
  float _2313;
  float _2314;
  float _2316;
  float _2328;
  bool _2329;
  float _2332;
  float _2335;
  float _2336;
  float _2338;
  float _2339;
  float _2346;
  float _2350;
  float _2352;
  float _2356;
  float _2358;
  float _2359;
  float _2362;
  float _2369;
  float _2374;
  float _2376;
  float _2384;
  float _2386;
  float _2390;
  float _2392;
  float _2393;
  float _2396;
  float _2403;
  float _2408;
  float _2410;
  float _2416;
  float _2417;
  float _2418;
  float _2419;
  float _2427;
  float _2429;
  float _2430;
  float _2431;
  float _2432;
  float _2434;
  float _2435;
  float _2441;
  float _2446;
  float _2448;
  float _2452;
  float _2460;
  float _2467;
  float2 _2494;
  int _2498;
  float _2511;
  float _2512;
  float _2516;
  float _2518;
  float _2534;
  float _2535;
  float _2536;
  float _2552;
  float _2554;
  float _2560;
  float _2568;
  float _2572;
  float _2575;
  float _2581;
  float _2600;
  float _2601;
  float _2609;
  float _2611;
  float _2618;
  float _2619;
  float _2620;
  float _2621;
  float _2637;
  float _2638;
  float _2639;
  float _2641;
  float _2642;
  float _2643;
  float _2644;
  bool _2655;
  float _2666;
  float _2667;
  float _2668;
  bool _2682;
  float _2686;
  float _2687;
  float _2688;
  float _2689;
  float _2691;
  float _2692;
  float _2700;
  float _2705;
  float _2706;
  float _2707;
  float _2709;
  float _2710;
  float _2711;
  float _2712;
  float _2715;
  float _2718;
  float _2719;
  float _2721;
  float _2722;
  float _2727;
  float _2728;
  float _2729;
  float _2730;
  float _2731;
  float _2732;
  float _2734;
  float _2735;
  float _2736;
  float _2737;
  float _2738;
  float _2739;
  float _2741;
  float _2743;
  float _2746;
  float _2748;
  float _2749;
  float _2750;
  float _2751;
  float _2752;
  float _2753;
  float _2754;
  float _2757;
  float _2758;
  float _2759;
  float _2764;
  float _2765;
  float _2793;
  int _2794;
  bool _2815;
  float _2816;
  float _2817;
  float _2818;
  float _2831;
  float _2841;
  float _2842;
  float _2843;
  float _2844;
  bool _2845;
  bool _2848;
  float _2850;
  float _2861;
  float _2872;
  float _2873;
  float _2875;
  float _2878;
  float _2879;
  float _2887;
  float _2888;
  float _2900;
  float _2904;
  float _2936;
  float _2950;
  float _2951;
  float _2952;
  int _2954;
  uint _2955;
  bool _2970;
  float _2977;
  float _2989;
  float _2994;
  float _2998;
  float _3000;
  float _3001;
  float _3004;
  float _3012;
  float _3016;
  float _3018;
  float _3022;
  float _3038;
  float _3042;
  float _3043;
  float _3044;
  float _3046;
  float _3047;
  float _3057;
  float _3058;
  float _3059;
  float _3067;
  float _3073;
  float _3080;
  float _3081;
  float _3082;
  float _3083;
  float _3084;
  float _3085;
  float _3089;
  float _3090;
  float _3091;
  float _3093;
  float _3100;
  float _3101;
  float _3102;
  float _3119;
  float _3120;
  float _3121;
  float _3122;
  float _3133;
  half _3143;
  half _3144;
  half _3145;
  float _3150;
  float _3158;
  float _3176;
  float _3177;
  float _3178;
  float _3179;
  float _3180;
  float _3181;
  float _3191;
  float _3192;
  float _3193;
  float _3195;
  float _3196;
  float _3197;
  float _3198;
  float _3199;
  float _3200;
  float _3204;
  float _3205;
  float _3206;
  float _3210;
  float _3211;
  float _3212;
  float _3227;
  bool _3249;
  int _3276;
  float _3292;
  float _3293;
  float _3294;
  float _3299;
  float _3300;
  float _3301;
  float _3310;
  float _3314;
  float _3317;
  float _3318;
  float _3322;
  int _50[4];
  _63 = (int)(SV_GroupID.x) & 15;
  _64 = (uint)((uint)(_63)) >> 2;
  _72 = asint(__3__35__0__0__TileConstantBuffer_raw_uint[((int)((uint)(SV_GroupID.x) >> 7))]);
  _73 = _72.x;
  _74 = _72.y;
  _75 = _72.z;
  _76 = _72.w;
  _50[0] = _73;
  _50[1] = _74;
  _50[2] = _75;
  _50[3] = _76;
  _82 = _50[(((uint)(SV_GroupID.x) >> 5) & 3)];
  _86 = select((((int)(SV_GroupID.x) & 16) == 0), _82, ((uint)((uint)(_82)) >> 16));
  _92 = (uint)((uint)((uint)((int)((int)(_63) - (int)((int)(_64) << 2)) << 3)) + (uint)(SV_GroupThreadID.x)) + (uint)((uint)(((int)((uint)((uint)(_86)) << 5)) & 8160));
  _94 = (uint)((uint)((uint)((int)(_64) << 3)) + (uint)(SV_GroupThreadID.y)) + (uint)((uint)(((uint)((uint)(_86)) >> 3) & 8160));
  _97 = ((float)((uint)((uint)(_92)))) + 0.5f;
  _98 = ((float)((uint)((uint)(_94)))) + 0.5f;
  _100 = _bufferSizeAndInvSize.z;
  _101 = _bufferSizeAndInvSize.w;
  _102 = _97 * _100;
  _103 = _98 * _101;
  _105 = __3__36__0__0__g_depth.Load(int3(_92, _94, 0));  // [sem: _3__36__0__0__g_depth_load]
  _108 = __3__36__0__0__g_stencil.Load(int3(_92, _94, 0));  // [sem: _3__36__0__0__g_stencil_load]
  _110 = _108.x & 127;  // [sem: _3__36__0__0__g_stencil_load_derived]
  _112 = _nearFarProj.x;
  _113 = max(1e-07f, _105.x);  // [sem: _3__36__0__0__g_depth_load_derived]
  _114 = _112 / _113;
  _119 = or(or((_105.x < 1e-07f), (_105.x == 1.0f)), (_110 == 10));
  _120 = (float)((bool)(_119));
  _121 = QuadReadLaneAt(_120, 0);
  _122 = !(_121 == 0.0f);
  _123 = QuadReadLaneAt(_120, 1);
  _124 = !(_123 == 0.0f);
  _125 = QuadReadLaneAt(_120, 2);
  _126 = !(_125 == 0.0f);
  _127 = QuadReadLaneAt(_120, 3);
  _128 = !(_127 == 0.0f);
  if (!and(and(and(_122, _124), _126), _128)) {
    _137 = __3__36__0__0__g_baseColor.Load(int3(_92, _94, 0));  // [sem: _3__36__0__0__g_baseColor_load]
    _143 = __3__36__0__0__g_normal.Load(int3(_92, _94, 0));  // [sem: _3__36__0__0__g_normal_load]
    _152 = half(((float)((uint)((uint)(((uint)((uint)(_137.x)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _156 = half(((float)((uint)((uint)(_137.x & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _161 = half(((float)((uint)((uint)(((uint)((uint)(_137.y)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _170 = half(((float)((uint)((uint)(((uint)((uint)(_137.w)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _174 = half(((float)((uint)((uint)(_137.w & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _177 = (uint)((_143.w * 3.0f) + 0.5f);  // [sem: _3__36__0__0__g_normal_load_derived]
    _178 = (_177 == 1);
    _179 = (_177 == 3);
    _189 = (saturate(_143.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _190 = (saturate(_143.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _191 = (saturate(_143.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _193 = rsqrt(dot(float3(_189, _190, _191), float3(_189, _190, _191)));  // [sem: invLength]
    _197 = half(_193 * _189);
    _198 = half(_193 * _190);
    _199 = half(_191 * _193);
    _200 = _108.x & 126;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _201 = (_200 == 24);
    if (!_201) {
      _214 = ((half)(_170 * 2.0h)) + -1.0h;
      _215 = ((half)(_174 * 2.0h)) + -1.0h;
      _220 = float(_214 + _215) * 0.5f;
      _221 = float(_214 - _215) * 0.5f;
      _225 = (1.0f - abs(_220)) - abs(_221);
      _227 = rsqrt(dot(float3(_220, _221, _225), float3(_220, _221, _225)));  // [sem: invLength]
      _234 = float(_197);
      _235 = float(_198);
      _236 = float(_199);
      _238 = select((_199 >= 0.0h), 1.0f, -1.0f);
      _241 = -0.0f - (1.0f / (_238 + _236));
      _242 = _235 * _241;
      _243 = _242 * _234;
      _244 = _238 * _234;
      _251 = float(half(_227 * _220));
      _252 = float(half(_227 * _221));
      _253 = float(half(_227 * _225));
      _269 = (half)(half(((float)((uint)((uint)(_137.z & 255)))) * 0.003921569f));
      _270 = (half)(half(((float)((uint)((uint)(((uint)((uint)(_137.z)) >> 8) & 255)))) * 0.003921569f));
      _271 = (half)(half(mad(_253, _234, mad(_252, _243, (_251 * (((_244 * _234) * _241) + 1.0f))))));
      _272 = (half)(half(mad(_253, _235, mad(_252, ((_242 * _235) + _238), ((_251 * _238) * _243)))));
      _273 = (half)(half(mad(_253, _236, mad(_252, (-0.0f - _235), (-0.0f - (_244 * _251))))));
    } else {
      _269 = _174;
      _270 = _170;
      _271 = _197;
      _272 = _198;
      _273 = _199;
    }
    _275 = rsqrt((half)(dot(half3(_271, _272, _273), half3(_271, _272, _273))));  // [sem: invLength]
    _276 = _275 * _271;
    _277 = _275 * _272;
    _278 = _275 * _273;
    _282 = saturate((half)(_152 * _152));  // [sem: expr_sat]
    _283 = saturate((half)(_156 * _156));  // [sem: expr_sat]
    _284 = saturate((half)(_161 * _161));  // [sem: expr_sat]
    // [sem: expr_sat]
    _300 = saturate((half)(((half)(((half)(_283 * 0.3395996h)) + ((half)(_282 * 0.61328125h)))) + ((half)(_284 * 0.04736328h))));
    // [sem: expr_sat]
    _301 = saturate((half)(((half)(((half)(_283 * 0.9165039h)) + ((half)(_282 * 0.07019043h)))) + ((half)(_284 * 0.013450623h))));
    // [sem: expr_sat]
    _302 = saturate((half)(((half)(((half)(_283 * 0.109558105h)) + ((half)(_282 * 0.020614624h)))) + ((half)(_284 * 0.8696289h))));
    _303 = (_110 == 24);
    _304 = (_110 == 29);
    _305 = or(_303, _304);
    _308 = __3__36__0__0__g_diffuseResult.Load(int3(_92, _94, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _312 = float(_308.x);  // [sem: _3__36__0__0__g_diffuseResult_load_derived]
    _313 = float(_308.y);  // [sem: _3__36__0__0__g_diffuseResult_load_derived]
    _314 = float(_308.z);  // [sem: _3__36__0__0__g_diffuseResult_load_derived]
    _316 = _renderParams2.y;
    [branch]
    if (_316 > 0.0f) {
      _320 = __3__36__0__0__g_sceneDiffuse.Load(int3(_92, _94, 0));  // [sem: _3__36__0__0__g_sceneDiffuse_load]
      _331 = (float(_320.x) + _312);
      _332 = (float(_320.y) + _313);
      _333 = (float(_320.z) + _314);
    } else {
      _331 = _312;
      _332 = _313;
      _333 = _314;
    }
    _335 = __3__36__0__0__g_specularResult.Load(int3(_92, _94, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _339 = ((uint)_110 > (uint)11);
    bool __defer_330_346 = false;
    if (_339) {
      if (!or(((uint)_110 < (uint)21), (_110 == 107))) {
        __defer_330_346 = true;
      } else {
        _349 = true;
      }
    } else {
      if (!(_200 == 6)) {
        __defer_330_346 = true;
      } else {
        _349 = true;
      }
    }
    if (__defer_330_346) {
      _349 = (_110 == 40);
    }
    _356 = -0.0f - min(0.0f, (-0.0f - _331));
    _357 = -0.0f - min(0.0f, (-0.0f - _332));
    _358 = -0.0f - min(0.0f, (-0.0f - _333));
    _360 = __3__36__0__0__g_sceneAO.Load(int3(_92, _94, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    bool __defer_348_369 = false;
    if (_339) {
      if ((uint)_110 < (uint)20) {
        _378 = 0.0h;
      } else {
        _370 = ((uint)_110 < (uint)19);
        if (or((_110 == 65), or(or((_110 == 107), (_110 == 96)), _370))) {
          _378 = 0.0h;
        } else {
          _378 = (half)(select(_305, 0.0f, (half)(half(((float)((uint)((uint)(_137.y & 255)))) * 0.003921569f))));
        }
      }
    } else {
      if ((uint)_110 > (uint)10) {
        _378 = 0.0h;
      } else {
        _370 = false;
        if (or((_110 == 65), or(or((_110 == 107), (_110 == 96)), _370))) {
          _378 = 0.0h;
        } else {
          _378 = (half)(select(_305, 0.0f, (half)(half(((float)((uint)((uint)(_137.y & 255)))) * 0.003921569f))));
        }
      }
    }
    if (__defer_348_369) {
      if (or((_110 == 65), or(or((_110 == 107), (_110 == 96)), _370))) {
        _378 = 0.0h;
      } else {
        _378 = (half)(select(_305, 0.0f, (half)(half(((float)((uint)((uint)(_137.y & 255)))) * 0.003921569f))));
      }
    }
    _380 = (_102 * 2.0f) + -1.0f;
    _382 = 1.0f - (_103 * 2.0f);
    _384 = _invViewProjRelative[0].x;
    _385 = _invViewProjRelative[1].x;
    _386 = _invViewProjRelative[2].x;
    _387 = _invViewProjRelative[3].x;
    _389 = _invViewProjRelative[0].y;
    _390 = _invViewProjRelative[1].y;
    _391 = _invViewProjRelative[2].y;
    _392 = _invViewProjRelative[3].y;
    _394 = _invViewProjRelative[0].z;
    _395 = _invViewProjRelative[1].z;
    _396 = _invViewProjRelative[2].z;
    _397 = _invViewProjRelative[3].z;
    _399 = _invViewProjRelative[0].w;
    _400 = _invViewProjRelative[1].w;
    _401 = _invViewProjRelative[2].w;
    _402 = _invViewProjRelative[3].w;
    _418 = mad(_397, _113, mad(_392, _382, (_387 * _380))) + _402;
    _419 = (mad(_394, _113, mad(_389, _382, (_384 * _380))) + _399) / _418;
    _420 = (mad(_395, _113, mad(_390, _382, (_385 * _380))) + _400) / _418;
    _421 = (mad(_396, _113, mad(_391, _382, (_386 * _380))) + _401) / _418;
    _423 = rsqrt(dot(float3(_419, _420, _421), float3(_419, _420, _421)));  // [sem: invLength]
    _425 = ((uint)(_108.x & 24) > (uint)23);  // [sem: _3__36__0__0__g_stencil_load_derived]
    if (_425) {
      if (_304) {
        _431 = float(saturate(_270));
      } else {
        _431 = 0.0f;
      }
      _433 = (uint)((half)(_269 * 255.0h));
      if (_178) {
        _442 = select(((_433 & 128) != 0), 1.0f, 0.0f);
        _443 = (((float)((uint)((uint)(_433 & 127)))) * 0.007874016f);
      } else {
        _442 = 0.0f;
        _443 = 0.0f;
      }
      _444 = half(_443);
      _446 = (_444 > 0.99902344h);
      _451 = _444;
      _452 = (half)(select(_305, 0.010002136f, _270));
      _453 = _442;
      _454 = (half)(select(_446, 1.0f, _300));
      _455 = (half)(select(_446, 1.0f, _301));
      _456 = (half)(select(_446, 1.0f, _302));
      _457 = _431;
    } else {
      _451 = _378;
      _452 = _270;
      _453 = 0.0f;
      _454 = _300;
      _455 = _301;
      _456 = _302;
      _457 = 0.0f;
    }
    // RenoDX: >>> [Patch: FoliageColorCorrect] [Version: 1.16.00]
    // Description: Applies RenoDX foliage color shaping to foliage stencil materials (stencil ids
    //              12..18) right after the shader has resolved the direct-diffuse base color for the
    //              pixel. Vanilla foliage albedo reads flat and yellow-green under strong sun, so the
    //              helper re-balances hue and saturation. The shadow-map visibility term from
    //              g_sceneShadowColor is passed in so foliage that is shadowed is not pushed through
    //              the fully sunlit shaping curve, which would otherwise make shaded leaves glow.
    //              Gated by FOLIAGE_COLOR_CORRECT; at 0 the block does not execute.
    if (FOLIAGE_COLOR_CORRECT > 0.0f && ((uint)(_110 - 12) < 7u)) {
      float3 _rndx_fcBaseColor = float3(float(_454), float(_455), float(_456));
      half4 _rndx_fcShadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_92, _94, 0));
      float _rndx_fcShadowVis = saturate(dot(float3(_rndx_fcShadow.xyz), float3(0.2126f, 0.7152f, 0.0722f)));
      float3 _rndx_fcCorrected = FoliageColorCorrect(_rndx_fcBaseColor, _sunDirection.xyz, _rndx_fcShadowVis, float3(1.0f, 1.0f, 1.0f));
      float3 _rndx_fscColor = FoliageSelectiveColor(_rndx_fcCorrected);
      _454 = half(_rndx_fscColor.x);
      _455 = half(_rndx_fscColor.y);
      _456 = half(_rndx_fscColor.z);
    }
    // RenoDX: <<< [Patch: FoliageColorCorrect]
    _458 = float(_276);
    _459 = float(_277);
    _460 = float(_278);
    _461 = _423 * _419;
    _462 = -0.0f - _461;
    _463 = _423 * _420;
    _464 = -0.0f - _463;
    _465 = _423 * _421;
    _466 = -0.0f - _465;
    _468 = saturate(dot(float3(_462, _464, _466), float3(_458, _459, _460)));  // [sem: expr_sat]
    _469 = _108.x & 128;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _470 = (_469 == 0);
    if (_470) {
      bool __defer_471_487 = false;
      if ((uint)_110 > (uint)50) {
        if (!or(((_108.x & 125) == 105), ((uint)_110 < (uint)68))) {
          __defer_471_487 = true;
        } else {
          _490 = true;
        }
      } else {
        if ((uint)_110 > (uint)10) {
          if ((uint)_110 < (uint)20) {
            if (_200 == 14) {
              __defer_471_487 = true;
            } else {
              _490 = true;
            }
          } else {
            if (!((_108.x & 125) == 105)) {
              __defer_471_487 = true;
            } else {
              _490 = true;
            }
          }
        } else {
          __defer_471_487 = true;
        }
      }
      if (__defer_471_487) {
        _490 = (_110 == 98);
      }
    } else {
      _490 = true;
    }
    [branch]
    if (_425) {
      _499 = (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(_92, _94, 0)))).x) & 16777215)))) * 5.960465e-08f);
    } else {
      _499 = _105.x;
    }
    _501 = _projToPrevProj[0].x;
    _502 = _projToPrevProj[1].x;
    _503 = _projToPrevProj[3].x;
    _505 = _projToPrevProj[0].y;
    _506 = _projToPrevProj[1].y;
    _507 = _projToPrevProj[3].y;
    _509 = _projToPrevProj[0].z;
    _510 = _projToPrevProj[1].z;
    _511 = _projToPrevProj[3].z;
    _513 = _projToPrevProj[0].w;
    _514 = _projToPrevProj[1].w;
    _515 = _projToPrevProj[3].w;
    _527 = mad(_511, _499, mad(_507, _382, (_503 * _380))) + _515;
    if (_490) {
      _534 = __3__36__0__0__g_velocity.Load(int3(_92, _94, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _540 = (_534.x * 2.0f);
      _541 = (_534.y * 2.0f);
    } else {
      _540 = (((mad(_509, _499, mad(_505, _382, (_501 * _380))) + _513) / _527) - _380);
      _541 = (((mad(_510, _499, mad(_506, _382, (_502 * _380))) + _514) / _527) - _382);
    }
    _543 = _nearFarProj.x;
    _545 = _543 / max(1e-07f, _499);
    _548 = (_540 * 0.5f) + _102;
    _549 = _103 - (_541 * 0.5f);
    _557 = select(or(or((_548 < 0.0f), (_548 > 1.0f)), or((_549 < 0.0f), (_549 > 1.0f))), 1.0f, 0.0f);
    _559 = _bufferSizeAndInvSize.x;
    _560 = _bufferSizeAndInvSize.y;
    _563 = (_559 * _548) + -0.5f;
    _564 = (_560 * _549) + -0.5f;
    _567 = (int)(floor(_563));
    _568 = (int)(floor(_564));
    _569 = (float)((int)(_567));
    _570 = (float)((int)(_568));
    _573 = _bufferSizeAndInvSize.z;
    _574 = _bufferSizeAndInvSize.w;
    _575 = (_569 + 0.5f) * _573;
    _576 = (_570 + 0.5f) * _574;
    _579 = __3__36__0__0__g_depthOpaquePrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_575, _576));  // [sem: _3__36__0__0__g_depthOpaquePrev_gather]
    _602 = mad(((uint)((uint)(_579.w)) >> 24), 16777216, mad(((uint)((uint)(_579.z)) >> 24), 65536, mad(((uint)((uint)(_579.y)) >> 24), 256, ((uint)((uint)(_579.x)) >> 24))));
    if (_470) {
      bool __defer_603_621 = false;
      if ((uint)_110 > (uint)50) {
        if (!or((_110 == 98), or(((_108.x & 125) == 105), ((uint)_110 < (uint)68)))) {
          __defer_603_621 = true;
        } else {
          _632 = 0.0f;
        }
      } else {
        if ((uint)_110 > (uint)10) {
          if ((uint)_110 < (uint)20) {
            if (_200 == 14) {
              __defer_603_621 = true;
            } else {
              _632 = 0.0f;
            }
          } else {
            if (!((_108.x & 125) == 105)) {
              __defer_603_621 = true;
            } else {
              _632 = 0.0f;
            }
          }
        } else {
          __defer_603_621 = true;
        }
      }
      if (__defer_603_621) {
        _623 = _diffViewPosAccurate.x;
        _624 = _diffViewPosAccurate.y;
        _625 = _diffViewPosAccurate.z;
        _627 = _viewDir.x;
        _628 = _viewDir.y;
        _629 = _viewDir.z;
        _632 = dot(float3(_627, _628, _629), float3(_623, _624, _625));
      }
    } else {
      _632 = 0.0f;
    }
    _638 = _screenPercentage.x;
    _639 = _screenPercentage.y;
    _640 = _638 * 2.0f;
    _641 = _640 * abs(_102 + -0.5f);
    _642 = _639 * 2.0f;
    _643 = _642 * abs(_103 + -0.5f);
    _647 = sqrt(dot(float2(_641, _643), float2(_641, _643)) + 1.0f) * _545;
    _664 = _640 * abs(_548 + -0.5f);
    _665 = _642 * abs(_549 + -0.5f);
    _668 = sqrt(dot(float2(_664, _665), float2(_664, _665)) + 1.0f);
    _683 = or(((uint)((int)(_110) + (int)(-97)) < (uint)2), _349);
    _685 = _545 * _545;
    _687 = (_685 * select(_683, 0.5f, 0.2f)) + 1.0f;
    _690 = (int)(_110) + (int)(-51);
    _691 = ((uint)_690 < (uint)17);
    if (_691) {
      _694 = _diffViewPosAccurate.x;
      _695 = _diffViewPosAccurate.y;
      _696 = _diffViewPosAccurate.z;
      _710 = (1000.0f - (saturate((float)((bool)((sqrt(((_694 * _694) + (_695 * _695)) + (_696 * _696)) * 50.0f) > 1.0f))) * 875.0f));
    } else {
      _710 = 50.0f;
    }
    _716 = _temporalReprojectionParams.y;
    _718 = select(_691, 0.0f, ((max(0.0f, (_545 + -1.0f)) * 0.1f) * _716));
    _723 = max(0.0f, (abs(_647 - (_668 * ((_543 / max(1e-07f, (((float)((uint)((uint)(_579.x & 16777215)))) * 5.960465e-08f))) - _632))) - _718));
    _724 = max(0.0f, (abs(_647 - (_668 * ((_543 / max(1e-07f, (((float)((uint)((uint)(_579.y & 16777215)))) * 5.960465e-08f))) - _632))) - _718));
    _725 = max(0.0f, (abs(_647 - (_668 * ((_543 / max(1e-07f, (((float)((uint)((uint)(_579.z & 16777215)))) * 5.960465e-08f))) - _632))) - _718));
    _726 = max(0.0f, (abs(_647 - (_668 * ((_543 / max(1e-07f, (((float)((uint)((uint)(_579.w & 16777215)))) * 5.960465e-08f))) - _632))) - _718));
    _727 = _723 * _723;
    _728 = _724 * _724;
    _729 = _725 * _725;
    _730 = _726 * _726;
    _732 = (-1.442695f / ((_685 * 0.1f) + 1.0f)) * select(_683, 0.2f, _710);
    _745 = select((_727 > _687), 0.0f, exp2(_727 * _732));
    _746 = select((_728 > _687), 0.0f, exp2(_728 * _732));
    _747 = select((_729 > _687), 0.0f, exp2(_729 * _732));
    _748 = select((_730 > _687), 0.0f, exp2(_730 * _732));
    if (!_425) {
      _752 = or((_200 == 66), (_110 == 52));
      _753 = _602 & 127;
      _754 = _602 & 32512;
      _755 = _602 & 8323072;
      _756 = _602 & 2130706432;
      _778 = ((uint)((int)(_753) + (int)(-51)) < (uint)17);
      _780 = ((uint)((uint)(_602)) >> 8) & 127;
      _782 = ((uint)((int)(_780) + (int)(-51)) < (uint)17);
      _784 = ((uint)((uint)(_602)) >> 16) & 127;
      _786 = ((uint)((int)(_784) + (int)(-51)) < (uint)17);
      _788 = ((uint)((uint)(_602)) >> 24) & 127;
      _790 = ((uint)((int)(_788) + (int)(-51)) < (uint)17);
      _803 = or((_469 != 0), _691);
      _812 = (_110 == 6);
      _834 = ((uint)((int)(_110) + (int)(-105)) < (uint)3);
      _892 = (_745 * ((float)((bool)(and(or(_752, and((_753 != 52), ((_602 & 126) != 66))), (!or((_803 ^ or(((_602 & 128) != 0), _778)), or((_812 ^ (_753 == 6)), or((_691 ^ _778), (_834 ^ or((_753 == 107), ((uint)((int)(_753) + (int)(-105)) < (uint)2))))))))))));
      _893 = (_746 * ((float)((bool)(and(or(_752, and((_754 != 13312), ((_602 & 32256) != 16896))), (!or((_803 ^ or(((_602 & 32768) != 0), _782)), or((_812 ^ (_754 == 1536)), or((_691 ^ _782), (_834 ^ or(((_602 & 32000) == 26880), (_754 == 27136))))))))))));
      _894 = (_747 * ((float)((bool)(and(or(_752, and((_755 != 3407872), ((_602 & 8257536) != 4325376))), (!or((_803 ^ or(((_602 & 8388608) != 0), _786)), or((_812 ^ (_755 == 393216)), or((_691 ^ _786), (_834 ^ or(((_602 & 8192000) == 6881280), (_755 == 6946816))))))))))));
      _895 = (_748 * ((float)((bool)(and(or(_752, and((_756 != 872415232), ((_602 & 2113929216) != 1107296256))), (!or((_803 ^ or(((int)_602 < (int)0), _790)), or((_812 ^ (_756 == 100663296)), or((_691 ^ _790), (_834 ^ or(((_602 & 2097152000) == 1761607680), (_756 == 1778384896))))))))))));
      _896 = ((int)(uint)((int)(or(or((_756 == 671088640), ((uint)((int)(_788) + (int)(-12)) < (uint)9)), or(or((_755 == 2621440), ((uint)((int)(_784) + (int)(-12)) < (uint)9)), or(or((_753 == 40), ((uint)((int)(_753) + (int)(-12)) < (uint)9)), or((_754 == 10240), ((uint)((int)(_780) + (int)(-12)) < (uint)9))))))));
    } else {
      _892 = _745;
      _893 = _746;
      _894 = _747;
      _895 = _748;
      _896 = 0;
    }
    _898 = __3__36__0__0__g_sceneNormalPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_575, _576));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather]
    _917 = min(1.0f, ((((float)((uint)((uint)(_898.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _918 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_898.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _919 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_898.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _921 = rsqrt(dot(float3(_917, _918, _919), float3(_917, _918, _919)));  // [sem: invLength]
    _926 = saturate(dot(float3(_458, _459, _460), float3((_921 * _917), (_921 * _918), (_921 * _919))));  // [sem: expr_sat]
    _941 = min(1.0f, ((((float)((uint)((uint)(_898.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _942 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_898.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _943 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_898.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _945 = rsqrt(dot(float3(_941, _942, _943), float3(_941, _942, _943)));  // [sem: invLength]
    _950 = saturate(dot(float3(_458, _459, _460), float3((_945 * _941), (_945 * _942), (_945 * _943))));  // [sem: expr_sat]
    _965 = min(1.0f, ((((float)((uint)((uint)(_898.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _966 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_898.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _967 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_898.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _969 = rsqrt(dot(float3(_965, _966, _967), float3(_965, _966, _967)));  // [sem: invLength]
    _974 = saturate(dot(float3(_458, _459, _460), float3((_969 * _965), (_969 * _966), (_969 * _967))));  // [sem: expr_sat]
    _989 = min(1.0f, ((((float)((uint)((uint)(_898.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _990 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_898.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _991 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_898.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _993 = rsqrt(dot(float3(_989, _990, _991), float3(_989, _990, _991)));  // [sem: invLength]
    _998 = saturate(dot(float3(_458, _459, _460), float3((_993 * _989), (_993 * _990), (_993 * _991))));  // [sem: expr_sat]
    _999 = (_200 == 66);
    _1001 = (_110 == 52);
    _1003 = select(or(_1001, or(_999, _683)), 0.01f, 1.0f);
    _1020 = _563 - _569;
    _1021 = _564 - _570;
    _1022 = 1.0f - _1020;
    _1023 = 1.0f - _1021;
    _1028 = (_1022 * _1021) * _892;
    _1030 = (_1021 * _1020) * _893;
    _1032 = (_1023 * _1020) * _894;
    _1034 = (_1023 * _1022) * _895;
    _1036 = saturate(select(_425, 1.0f, (pow(_974, _1003))) * _1028);  // [sem: expr_sat]
    _1037 = saturate(select(_425, 1.0f, (pow(_998, _1003))) * _1030);  // [sem: expr_sat]
    _1038 = saturate(select(_425, 1.0f, (pow(_950, _1003))) * _1032);  // [sem: expr_sat]
    _1039 = saturate(select(_425, 1.0f, (pow(_926, _1003))) * _1034);  // [sem: expr_sat]
    _1042 = asint(__3__37__0__0__g_structureCounterBuffer.Load(8));
    _1043 = WaveReadLaneFirst(_1042);
    [branch]
    if (!(_1043 == 0)) {
      _1051 = (((uint)(__3__36__0__0__g_tiledManyLightsMasks.Load(int3(((int)(_92) >> 5), ((int)(_94) >> 5), 0)))).x) & 4;
      _1053 = (uint)((uint)(_1051)) >> 2;
      if (!(_1051 == 0)) {
        _1061 = max((saturate(dot(float3(_356, _357, _358), float3(0.212671f, 0.71516f, 0.072169f)) * 0.01f) * 0.875f), _557);
        _1062 = _1053;
      } else {
        _1061 = _557;
        _1062 = _1053;
      }
    } else {
      _1061 = _557;
      _1062 = 0;
    }
    _1064 = _temporalReprojectionParams.w;
    _1066 = _environmentLightingHistory[1].w;
    _1069 = _renderParams.y;
    _1072 = saturate(max(_1061, ((_1066 + _1064) + _1069)));  // [sem: expr_sat]
    _1073 = (uint)((uint)(_568)) + (uint)(1);
    _1075 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_567, _1073, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1080 = (uint)((uint)(_567)) + (uint)(1);
    _1081 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1080, _1073, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1086 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1080, _568, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1091 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_567, _568, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1096 = dot(float4(_1036, _1037, _1038, _1039), float4(1.0f, 1.0f, 1.0f, 1.0f));
    // [sem: expr_sat]
    _1105 = saturate(dot(float4(_1036, _1037, _1038, _1039), float4(float(_1075.w), float(_1081.w), float(_1086.w), float(_1091.w))) * (1.0f / max(1.0f, _1096)));
    _1110 = sqrt((_541 * _541) + (_540 * _540)) * 50.0f;
    if (_691) {
      _1119 = saturate(1.0f - _1110);  // [sem: expr_sat]
    } else {
      _1119 = (1.0f - (saturate(_1110) * 0.5f));  // [sem: expr_sat]
    }
    _1121 = _bufferSizeAndInvSize.w;
    _1123 = max(1.0f, (_1121 * 2160.0f));
    _1124 = select(_303, 1.0f, _1105);
    _1127 = __3__36__0__0__g_manyLightsMoments.SampleLevel(__3__40__0__0__g_sampler, float2(_102, _103), 0.0f);  // [sem: _3__36__0__0__g_manyLightsMoments_sampleLod]
    _1132 = saturate(_1127.w);  // [sem: expr_sat]
    _1134 = 1.0f / max(1e-06f, _1096);
    _1136 = _1134 * _1036;
    _1137 = _1134 * _1037;
    _1138 = _1134 * _1038;
    _1139 = _1134 * _1039;
    if (!((_1134 * _1096) == 0.0f)) {
      _1152 = _renderParams.z;
      // [sem: expr_sat]
      _1157 = saturate(saturate(max(_1072, (1.0f / ((min(31.0f, ((_1119 * 15.0f) * _1123)) * saturate((_1124 * _1124) * 4.0f)) + 1.0f))) + _1152));
    } else {
      _1157 = 1.0f;  // [sem: expr_sat]
    }
    _1198 = _exposure4.x;
    _1199 = 1.0f / _1198;
    _1200 = _exposure4.y;
    _1216 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1139 * float(_1091.x)) + ((_1138 * float(_1086.x)) + ((_1136 * float(_1075.x)) + (_1137 * float(_1081.x))))))) * _1200)))));
    _1217 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1139 * float(_1091.y)) + ((_1138 * float(_1086.y)) + ((_1136 * float(_1075.y)) + (_1137 * float(_1081.y))))))) * _1200)))));
    _1218 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1139 * float(_1091.z)) + ((_1138 * float(_1086.z)) + ((_1136 * float(_1075.z)) + (_1137 * float(_1081.z))))))) * _1200)))));
    if (_1069 == 0.0f) {
      _1221 = dot(float3(_1216, _1217, _1218), float3(0.212671f, 0.71516f, 0.072169f));
      _1237 = ((min(_1221, _1127.y) / max(1e-06f, _1221)) * _1132) + saturate(1.0f - _1132);
      _1242 = saturate(((_1132 * 0.5f) * saturate(((_1127.x - _1221) * 2.0f) / max(1e-06f, _1127.x))) + _1157);  // [sem: expr_sat]
      _1243 = (_1237 * _1216);
      _1244 = (_1237 * _1217);
      _1245 = (_1237 * _1218);
    } else {
      _1242 = _1157;  // [sem: expr_sat]
      _1243 = _1216;
      _1244 = _1217;
      _1245 = _1218;
    }
    if (!_303) {
      _1250 = saturate(_1105 + 0.0625f);  // [sem: expr_sat]
    } else {
      _1250 = 0.0f;  // [sem: expr_sat]
    }
    _1257 = ((_356 - _1243) * _1242) + _1243;
    _1258 = ((_357 - _1244) * _1242) + _1244;
    _1259 = ((_358 - _1245) * _1242) + _1245;
    __3__38__0__1__g_diffuseResultUAV[int2(_92, _94)] = float4((half)(half(_1257)), (half)(half(_1258)), (half)(half(_1259)), (half)(half(_1250)));
    _1267 = float(_454);
    _1268 = float(_455);
    _1269 = float(_456);
    if ((_108.x & 123) == 51) {
      _1276 = saturate(((_1268 + _1267) + _1269) * 1.2f);  // [sem: expr_sat]
    } else {
      _1276 = 1.0f;  // [sem: expr_sat]
    }
    _1277 = float(_451);
    _1283 = (0.7f / min(max(max(max(_1267, _1268), _1269), 0.01f), 0.7f)) * _1276;
    _1293 = (((_1283 * _1267) + -0.04f) * _1277) + 0.04f;
    _1294 = (((_1283 * _1268) + -0.04f) * _1277) + 0.04f;
    _1295 = (((_1283 * _1269) + -0.04f) * _1277) + 0.04f;
    _1297 = select(_425, 1.0f, float(_360.y));
    if (!_425) {
      _1302 = (half)(saturate((half)(1.0h - (half)(_360.x))));  // [sem: _3__36__0__0__g_sceneAO_load_derived]
    } else {
      _1302 = 1.0h;  // [sem: _3__36__0__0__g_sceneAO_load_derived]
    }
    _1303 = float(_1302);
    if (!or((_200 == 96), (_110 == 98))) {
      if ((uint)((int)(_110) + (int)(-105)) < (uint)2) {
        _1315 = _178;
        _1322 = (half)(select(or((_110 == 65), or((_110 == 107), _1315)), 0.0f, _451));
      } else {
        if (!((uint)((int)(_110) + (int)(-11)) < (uint)9)) {
          _1315 = false;
          _1322 = (half)(select(or((_110 == 65), or((_110 == 107), _1315)), 0.0f, _451));
        } else {
          _1322 = 0.0h;
        }
      }
    } else {
      _1322 = 0.0h;
    }
    _1323 = float(_452);
    _1324 = max(0.1f, _1323);
    _1328 = (_421 * _421) + (_419 * _419);
    [branch]
    if (_452 < 0.099975586h) {
      _1340 = ((__3__36__0__0__g_specularRayHitDistance.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_102, _103), 0.0f)).x);
    } else {
      _1340 = min(1000.0f, (sqrt(_1328 + (_420 * _420)) * 2.0f));
    }
    _1343 = _nearFarProj.x;
    _1344 = _1343 / (_1340 + _114);
    _1346 = _projToPrevProj[0].x;
    _1347 = _projToPrevProj[1].x;
    _1348 = _projToPrevProj[3].x;
    _1350 = _projToPrevProj[0].y;
    _1351 = _projToPrevProj[1].y;
    _1352 = _projToPrevProj[3].y;
    _1354 = _projToPrevProj[0].z;
    _1355 = _projToPrevProj[1].z;
    _1356 = _projToPrevProj[3].z;
    _1358 = _projToPrevProj[0].w;
    _1359 = _projToPrevProj[1].w;
    _1360 = _projToPrevProj[3].w;
    _1362 = mad(_1350, _382, (_1346 * _380));
    _1366 = mad(_1351, _382, (_1347 * _380));
    _1370 = mad(_1352, _382, (_1348 * _380));
    _1372 = mad(_1356, _1344, _1370) + _1360;
    _1380 = mad(_1356, _105.x, _1370) + _1360;
    _1381 = (mad(_1354, _105.x, _1362) + _1358) / _1380;
    _1382 = (mad(_1355, _105.x, _1366) + _1359) / _1380;
    _1383 = _1381 - _380;
    _1384 = _1382 - _382;
    _1385 = ((mad(_1354, _1344, _1362) + _1358) / _1372) - _1381;
    _1386 = ((mad(_1355, _1344, _1366) + _1359) / _1372) - _1382;
    _1393 = _renderParams.y;
    _1397 = select(or(_304, or(_201, (_1393 > 0.0f))), 1.0f, _1297);
    _1398 = _1397 * _335.x;
    _1399 = _1397 * _335.y;
    _1400 = _1397 * _335.z;
    _1401 = float(_1322);
    _1403 = _cavityParams.y;
    _1406 = min(max((_1403 + -1.0f), 0.0f), 2.0f);
    // [sem: expr_sat]
    _1432 = saturate(saturate(1.0f - (((_1401 * _114) / max(0.001f, _468)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_1406 * 0.075f)) + max(0.02f, _1323)) + (saturate(_114 * 0.025f) * 0.1f)) * min(max((_114 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_1401) * 0.75f)));
    if (_110 == 64) {
      _1441 = ((saturate(_114 * 0.25f) * (_1432 + -0.39990234f)) + 0.39990234f);
    } else {
      _1441 = _1432;
    }
    _1443 = (_1406 * 16.0f) + 16.0f;
    _1449 = select((_1406 > 1.0f), 0.0f, saturate((1.0f / _1443) * (_114 - _1443)));
    _1450 = (_110 == 105);
    if (_1450) {
      _1458 = 1.0f;
      _1462 = select((_110 == 65), 0.0f, _1458);
    } else {
      if (!_425) {
        _1458 = select((_110 == 107), 1.0f, ((_1449 + _1441) - (_1449 * _1441)));
        _1462 = select((_110 == 65), 0.0f, _1458);
      } else {
        _1462 = 0.0f;
      }
    }
    _1464 = _lightingParams.y;
    _1468 = saturate(_114 * 0.0625f);  // [sem: expr_sat]
    // [sem: expr_sat]
    _1472 = saturate(1.0f - (select((_1464 == 0.0f), 0.0f, _1462) * _1468)) * saturate(sqrt((_1386 * _1386) + (_1385 * _1385)));
    bool __defer_1461_1480 = false;
    if ((uint)_110 > (uint)50) {
      if (and(((uint)_110 < (uint)68), or(_999, _1001))) {
        __defer_1461_1480 = true;
      } else {
        _1483 = _1324;
      }
    } else {
      if (_999) {
        __defer_1461_1480 = true;
      } else {
        _1483 = _1324;
      }
    }
    if (__defer_1461_1480) {
      _1483 = max(0.9f, _1324);
    }
    _1484 = _1483 * _1483;
    _1485 = _1484 * _1484;
    _1498 = (((_1485 * _974) - _974) * _974) + 1.0f;
    _1499 = (((_1485 * _998) - _998) * _998) + 1.0f;
    _1500 = (((_1485 * _950) - _950) * _950) + 1.0f;
    _1501 = (((_1485 * _926) - _926) * _926) + 1.0f;
    _1518 = select(_304, 1.0f, saturate((_1485 / (_1498 * _1498)) * _974));
    _1519 = select(_304, 1.0f, saturate((_1485 / (_1499 * _1499)) * _998));
    _1520 = select(_304, 1.0f, saturate((_1485 / (_1500 * _1500)) * _950));
    _1521 = select(_304, 1.0f, saturate((_1485 / (_1501 * _1501)) * _926));
    _1541 = (((((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1080, _1073, 0))).x) * saturate(_1030)) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_567, _1073, 0))).x) * saturate(_1028))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1080, _568, 0))).x) * saturate(_1032))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_567, _568, 0))).x) * saturate(_1034));
    _1557 = exp2(log2(saturate(max(((1.0f - _1324) * 0.75f), (1.0f - _468)))) * 0.1f);
    _1559 = (_1324 * _1324) + 1.001f;
    _1575 = select(_304, 1.0f, saturate((_1123 * _1123) * exp2(((((_1472 * 40.0f) * ((_1557 + _1559) / (_1559 - _1557))) + 1.0f) * 0.5f) * log2(saturate(_1324 * 1.5f)))));
    if (or(((uint)((int)(_110) + (int)(-12)) < (uint)9), or((_110 == 40), (_896 != 0)))) {
      _1589 = ((saturate(_114 * 0.005f) * (_1575 + -1.0f)) + 1.0f);
      _1590 = false;
      _1591 = max(0.25f, _1541);
    } else {
      _1589 = _1575;
      _1590 = true;
      _1591 = _1541;
    }
    _1592 = _540 - _1383;
    _1593 = _541 - _1384;
    if (or(_691, and(_490, _1590))) {
      _1606 = (31.0f - (saturate(sqrt((_1593 * _1593) + (_1592 * _1592)) * 200.0f) * 24.0f));
    } else {
      _1606 = 63.0f;
    }
    _1611 = (_1324 * 3.0f) * saturate(1.0f - (_1472 * 20.0f));
    if (_691) {
      _1615 = max(3.0f, _1611);
    } else {
      _1615 = _1611;
    }
    _1625 = _renderParams.z;
    if (_1625 > 0.0f) {
      _1632 = saturate((_1472 * 200.0f) + 0.125f);  // [sem: expr_sat]
    } else {
      _1632 = 0.0f;  // [sem: expr_sat]
    }
    _1633 = max(max(saturate(_1072), min(0.25f, saturate(max(0.0f, (1.0f / (max(_1615, ((_1591 * _1589) * _1606)) + 1.0f)))))), _1632);
    [branch]
    if (_425) {
      _1640 = _bufferSizeAndInvSize.x;
      _1641 = _bufferSizeAndInvSize.y;
      _1644 = (_1640 * ((_1383 * 0.5f) + _102)) + -0.5f;
      _1645 = (_1641 * (_103 - (_1384 * 0.5f))) + -0.5f;
      _1648 = (int)(floor(_1644));
      _1649 = (int)(floor(_1645));
      _1650 = (float)((int)(_1648));
      _1651 = (float)((int)(_1649));
      _1652 = _1644 - _1650;
      _1653 = _1645 - _1651;
      _1654 = 1.0f - _1652;
      _1655 = 1.0f - _1653;
      _1656 = _1655 * _1654;
      _1657 = _1655 * _1652;
      _1658 = _1654 * _1653;
      _1659 = _1653 * _1652;
      [branch]
      if (_304) {
        _1662 = _bufferSizeAndInvSize.w;
        _1665 = _bufferSizeAndInvSize.z;
        // [sem: _3__36__0__0__g_stencilPrev_gather]
        _1681 = __3__36__0__0__g_stencilPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(((_1650 + 0.5f) * _1665), ((_1651 + 0.5f) * _1662)));
        _1688 = mad(_1681.w, 16777216, mad(_1681.z, 65536, mad(_1681.y, 256, _1681.x)));
        // [sem: expr_sat]
        _1717 = saturate(((float)((bool)(and(((uint)(_1688 & 24) > (uint)23), ((_1688 & 127) != 24))))) * saturate((_1518 * _892) * _1658));
        // [sem: expr_sat]
        _1718 = saturate(((float)((bool)(and(((uint)(_1688 & 6144) > (uint)5888), ((_1688 & 32512) != 6144))))) * saturate((_1519 * _893) * _1659));
        // [sem: expr_sat]
        _1719 = saturate(((float)((bool)(and(((uint)(_1688 & 1572864) > (uint)1507328), ((_1688 & 8323072) != 1572864))))) * saturate((_1520 * _894) * _1657));
        // [sem: expr_sat]
        _1720 = saturate(((float)((bool)(and(((uint)(_1688 & 402653184) > (uint)385875968), ((_1688 & 2130706432) != 402653184))))) * saturate((_1521 * _895) * _1656));
        _1745 = max(saturate(min(max(((_457 / (((_114 * _114) * 0.005f) + 1.0f)) + (_1472 * 500.0f)), 0.03125f), 0.5f) + _1633), saturate(1.0f - dot(float4(_1717, _1718, _1719, _1720), float4(1.0f, 1.0f, 1.0f, 1.0f))));
        _1746 = _1648;
        _1747 = _1649;
        _1748 = _1717;  // [sem: expr_sat]
        _1749 = _1718;  // [sem: expr_sat]
        _1750 = _1719;  // [sem: expr_sat]
        _1751 = _1720;  // [sem: expr_sat]
      } else {
        _1745 = (saturate((sqrt((_1384 * _1384) + (_1383 * _1383)) * 50.0f) + 0.125f) * 0.875f);
        _1746 = _1648;
        _1747 = _1649;
        _1748 = _1658;  // [sem: expr_sat]
        _1749 = _1659;  // [sem: expr_sat]
        _1750 = _1657;  // [sem: expr_sat]
        _1751 = _1656;  // [sem: expr_sat]
      }
    } else {
      _1745 = _1633;
      _1746 = _567;
      _1747 = _568;
      _1748 = saturate(_1518 * _1028);  // [sem: expr_sat]
      _1749 = saturate(_1519 * _1030);  // [sem: expr_sat]
      _1750 = saturate(_1520 * _1032);  // [sem: expr_sat]
      _1751 = saturate(_1521 * _1034);  // [sem: expr_sat]
    }
    _1752 = (uint)((uint)(_1747)) + (uint)(1);
    _1754 = __3__36__0__0__g_specularResultPrev.Load(int3(_1746, _1752, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _1760 = ((float)((bool)(!(_425 ^ ((half)(_1754.w) < 0.0h))))) * _1748;
    _1761 = (uint)((uint)(_1746)) + (uint)(1);
    _1762 = __3__36__0__0__g_specularResultPrev.Load(int3(_1761, _1752, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _1768 = ((float)((bool)(!(_425 ^ ((half)(_1762.w) < 0.0h))))) * _1749;
    _1769 = __3__36__0__0__g_specularResultPrev.Load(int3(_1761, _1747, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _1775 = ((float)((bool)(!(_425 ^ ((half)(_1769.w) < 0.0h))))) * _1750;
    _1776 = __3__36__0__0__g_specularResultPrev.Load(int3(_1746, _1747, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _1782 = ((float)((bool)(!(_425 ^ ((half)(_1776.w) < 0.0h))))) * _1751;
    _1851 = 1.0f / max(((_1468 * 0.000999f) + 1e-06f), dot(float4(_1760, _1768, _1775, _1782), float4(1.0f, 1.0f, 1.0f, 1.0f)));
    _1853 = -0.0f - (min(0.0f, (-0.0f - ((((_1760 * float(_1754.x)) + (_1768 * float(_1762.x))) + (_1775 * float(_1769.x))) + (_1782 * float(_1776.x))))) * _1851);
    _1855 = -0.0f - (min(0.0f, (-0.0f - ((((_1760 * float(_1754.y)) + (_1768 * float(_1762.y))) + (_1775 * float(_1769.y))) + (_1782 * float(_1776.y))))) * _1851);
    _1857 = -0.0f - (min(0.0f, (-0.0f - ((((_1760 * float(_1754.z)) + (_1768 * float(_1762.z))) + (_1775 * float(_1769.z))) + (_1782 * float(_1776.z))))) * _1851);
    _1858 = _1851 * min(0.0f, (-0.0f - ((((_1760 * float(_1754.w)) + (_1768 * float(_1762.w))) + (_1775 * float(_1769.w))) + (_1782 * float(_1776.w)))));
    _1867 = max(_1745, select(_691, 0.0f, (saturate(max(0.0f, saturate(((1.0f - _1297) - _1303) * 2.0f))) * 0.25f)));
    if (_1393 == 0.0f) {
      _1870 = dot(float3(_1853, _1855, _1857), float3(0.212671f, 0.71516f, 0.072169f));
      _1871 = dot(float3(_1398, _1399, _1400), float3(0.212671f, 0.71516f, 0.072169f));
      _1873 = 1.0f / max(1e-06f, _1871);
      _1880 = ((min(_1870, _1127.z) / max(1e-09f, _1870)) * _1132) + saturate(1.0f - _1132);
      _1912 = max(max(max(_1867, ((_1132 * 0.5f) * saturate((((_1323 * 1000.0f) * _1472) * ((float(1.0h / ((half)(8.0h - ((half)(_452 * 7.0h))))) * _1127.z) - _1870)) / max(1e-06f, _1127.z)))), (saturate(((_1870 - _1871) * _1472) * _1873) * 0.875f)), (saturate((_1870 - (_1871 * 4.0f)) * _1873) * 0.25f));
      _1913 = (_1880 * _1853);
      _1914 = (_1880 * _1855);
      _1915 = (_1880 * _1857);
    } else {
      _1912 = _1867;
      _1913 = _1853;
      _1914 = _1855;
      _1915 = _1857;
    }
    _1918 = _temporalReprojectionParams.w;
    _1920 = _environmentLightingHistory[1].w;
    _1923 = saturate(max(min(0.875f, _1912), (_1920 + _1918)));  // [sem: expr_sat]
    _1924 = _1913 * _1200;
    _1925 = _1914 * _1200;
    _1926 = _1915 * _1200;
    _1939 = ((max(0.001f, _1303) + _1858) * _1923) - _1858;
    _1949 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_1923 * (_1398 - _1924)) + _1924))));
    _1950 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_1923 * (_1399 - _1925)) + _1925))));
    _1951 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_1923 * (_1400 - _1926)) + _1926))));
    __3__38__0__1__g_specularResultUAV[int2(_92, _94)] = float4((half)(half(_1949)), (half)(half(_1950)), (half)(half(_1951)), (half)(half(select(_425, (-0.0f - _1939), _1939))));
    __3__38__0__1__g_specularSampleCountUAV[int2(_92, _94)] = saturate((_1591 * 0.984375f) + 0.015625f);
    _1963 = select(_425, 0.0f, _1939);
    _1968 = float(half(lerp(_1963, 1.0f, _1323)));
    _1969 = (_200 == 64);
    _1971 = ((int)(uint)(_179)) ^ 1;
    if ((_1971 & ((int)(uint)(_1969))) == 0) {
      _1987 = saturate(exp2((_1968 * _1968) * (_114 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _1977 = _cavityParams.z;
      _1987 = select((_1977 > 0.0f), 0.0f, 1.0f);  // [sem: expr_sat]
    }
    _1989 = _cavityParams.x;
    _1990 = (_1989 == 0.0f);
    _1991 = select(_1990, 1.0f, _1987);
    if (_1969) {
      _1997 = (_1991 * _1293);
      _1998 = (_1991 * _1294);
      _1999 = (_1991 * _1295);
    } else {
      _1997 = _1293;
      _1998 = _1294;
      _1999 = _1295;
    }
    // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
    _2004 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _468), (1.0f - _1968)), 0.0f);
    _2015 = select(or(_1969, _425), 1.0f, _1991) * _1199;
    if ((uint)_690 > (uint)16) {
      if (and((_110 != 7), (!or((_110 == 6), or((_200 == 106), or(((uint)((int)(_110) + (int)(-27)) < (uint)2), or((_110 == 26), or(_425, _1450)))))))) {
        _2046 = exp2(log2(_1963) * (saturate(_114 * 0.03125f) + 1.0f));
        _2048 = _viewPos.x;
        _2049 = _viewPos.y;
        _2050 = _viewPos.z;
        _2055 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_102, _103), 0.0f);  // [sem: _3__36__0__0__g_puddleMask_sampleLod]
        bool __branch_chain_2040;
        if (or((_110 == 15), or((_200 == 12), ((_108.x & 124) == 16)))) {
          _2074 = false;
          _2075 = true;
          __branch_chain_2040 = true;
        } else {
          if (!((uint)_110 > (uint)10)) {
            _2074 = true;
            _2075 = _1450;
            __branch_chain_2040 = true;
          } else {
            if ((uint)_110 < (uint)20) {
              _2074 = false;
              _2075 = _1450;
              __branch_chain_2040 = true;
            } else {
              if (!(_110 == 97)) {
                _2074 = (_110 != 107);
                _2075 = _1450;
                __branch_chain_2040 = true;
              } else {
                _2272 = _1277;
                _2273 = _1323;
                _2274 = _1267;
                _2275 = _1268;
                _2276 = _1269;
                __branch_chain_2040 = false;
              }
            }
          }
        }
        if (__branch_chain_2040) {
          if (_2055.w < 1.0f) {
            _2079 = _weatherCheckFlag;
            if ((_2079 & 5) == 5) {
              if (_2055.y < 1.0f) {
                _2085 = (_110 == 36);
                if (!_2085) {
                  _2088 = _climateTextureSize.x;
                  _2089 = _climateTextureSize.y;
                  _2095 = _climateTextureOnePixelMeter.x;
                  _2096 = _climateTextureOnePixelMeter.y;
                  // [sem: _3__36__0__0__g_climateSandTex_sampleLod]
                  _2107 = __3__36__0__0__g_climateSandTex.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_2088) >> 1))) + ((_2048 + _419) / _2095)) / ((float)((int)(_2088)))), (1.0f - ((((float)((int)((int)(_2089) >> 1))) + ((_2050 + _421) / _2096)) / ((float)((int)(_2089)))))), 0.0f);
                  _2113 = _2107.x;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2114 = _2107.y;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2115 = _2107.z;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2116 = _2107.w;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                } else {
                  _2113 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2114 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2115 = 0.1f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2116 = 0.5f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                }
                _2118 = _paramGlobalSand.x;
                _2120 = _paramGlobalSand.y;
                _2123 = 1.0f - saturate(((_2049 + _420) - _2118) / _2120);
                if (!(_2123 <= 0.0f)) {
                  _2126 = saturate(_2046);  // [sem: _2046_sat]
                  _2139 = ((_2114 * 0.33951f) + (_2113 * 0.61312f)) + (_2115 * 0.04737f);
                  _2140 = ((_2114 * 0.91636f) + (_2113 * 0.0702f)) + (_2115 * 0.01345f);
                  _2141 = ((_2114 * 0.10958f) + (_2113 * 0.02062f)) + (_2115 * 0.8698f);
                  _2146 = select(_2075, 1.0f, ((float)((bool)(saturate(dot(float3(_458, _459, _460), float3(0.0f, 1.0f, 0.0f))) > 0.5f))));
                  _2148 = _enableSandAO;
                  bool __defer_2125_2181 = false;
                  if (_2148 == 1) {
                    _2151 = 1.0f - _2055.x;  // [sem: _3__36__0__0__g_puddleMask_sampleLod_derived]
                    if (_2085) {
                      _2182 = ((((_2151 * 10.0f) * _2116) * _2123) * _2126);
                      __defer_2125_2181 = true;
                    } else {
                      _2162 = saturate(_2116 + -0.5f);  // [sem: expr_sat]
                      _2185 = _2139;
                      _2186 = _2140;
                      _2187 = _2141;
                      // [sem: _2182_sat]
                      _2188 = ((((_2162 * 2.0f) * max((_2146 * _2055.x), min((_2126 * ((_2055.x * 7.0f) + 3.0f)), (_2162 * 40.0f)))) + (((_2151 * 10.0f) * _2126) * saturate((0.5f - _2116) * 2.0f))) * _2123);
                    }
                  } else {
                    _2180 = ((_2123 * _2116) * _2055.x) * _2146;
                    if (_2085) {
                      _2182 = _2180;
                      __defer_2125_2181 = true;
                    } else {
                      _2185 = _2139;
                      _2186 = _2140;
                      _2187 = _2141;
                      _2188 = _2180;  // [sem: _2182_sat]
                    }
                  }
                  if (__defer_2125_2181) {
                    _2185 = _2139;
                    _2186 = _2140;
                    _2187 = _2141;
                    _2188 = saturate(_2182);  // [sem: _2182_sat]
                  }
                } else {
                  _2185 = 0.0f;
                  _2186 = 0.0f;
                  _2187 = 0.0f;
                  _2188 = 0.0f;  // [sem: _2182_sat]
                }
                _2192 = ((1.0f - _2055.w) * (1.0f - _2055.y)) * _2188;
                _2193 = (_2192 > 0.0001f);
                if (_2193) {
                  if (_2075) {
                    _2196 = saturate(_2192);  // [sem: _2192_sat]
                    _2223 = (((sqrt(_2185 * _1267) - _1267) * _2196) + _1267);
                    _2224 = (((sqrt(_2186 * _1268) - _1268) * _2196) + _1268);
                    _2225 = (((sqrt(_2187 * _1269) - _1269) * _2196) + _1269);
                  } else {
                    _2223 = ((_2192 * (_2185 - _1267)) + _1267);
                    _2224 = ((_2192 * (_2186 - _1268)) + _1268);
                    _2225 = ((_2192 * (_2187 - _1269)) + _1269);
                  }
                } else {
                  _2223 = _1267;
                  _2224 = _1268;
                  _2225 = _1269;
                }
                if (and(_2085, _2193)) {
                  if (_2075) {
                    _2240 = (((sqrt(_1323 * 0.25f) - _1323) * saturate(_2192)) + _1323);
                    _2241 = _2223;
                    _2242 = _2224;
                    _2243 = _2225;
                  } else {
                    _2240 = ((_2192 * (0.25f - _1323)) + _1323);
                    _2241 = _2223;
                    _2242 = _2224;
                    _2243 = _2225;
                  }
                } else {
                  _2240 = _1323;
                  _2241 = _2223;
                  _2242 = _2224;
                  _2243 = _2225;
                }
              } else {
                _2240 = _1323;
                _2241 = _1267;
                _2242 = _1268;
                _2243 = _1269;
              }
              _2244 = saturate(_2241);  // [sem: _2241_sat]
              _2245 = saturate(_2242);  // [sem: _2242_sat]
              _2246 = saturate(_2243);  // [sem: _2243_sat]
              _2251 = (_2240 * (1.0f - _2046)) + _2046;
              _2254 = ((_2240 - _2251) * _2055.y) + _2251;
              _2261 = (((_2046 * _2046) * _2055.z) * ((float)((bool)(_2074)))) * saturate(dot(float3(_458, _459, _460), float3(0.0f, 1.0f, 0.0f)));
              _2262 = _2261 * -0.5f;
              _2272 = (_1277 - (_2046 * _1277));
              _2273 = (_2254 - (_2261 * _2254));
              _2274 = ((_2262 * _2244) + _2244);
              _2275 = ((_2262 * _2245) + _2245);
              _2276 = ((_2262 * _2246) + _2246);
            } else {
              _2272 = _1277;
              _2273 = _1323;
              _2274 = _1267;
              _2275 = _1268;
              _2276 = _1269;
            }
          } else {
            _2272 = _1277;
            _2273 = _1323;
            _2274 = _1267;
            _2275 = _1268;
            _2276 = _1269;
          }
        }
        _2283 = (half)(half(_2272));
        _2284 = (half)(half(_2273));
        _2285 = (half)(half(_2274));
        _2286 = (half)(half(_2275));
        _2287 = (half)(half(_2276));
        _2288 = _2046;
      } else {
        _2283 = _451;
        _2284 = _452;
        _2285 = _454;
        _2286 = _455;
        _2287 = _456;
        _2288 = _1963;
      }
    } else {
      _2283 = _451;
      _2284 = _452;
      _2285 = _454;
      _2286 = _455;
      _2287 = _456;
      _2288 = _1963;
    }
    _2290 = __3__36__0__0__g_sceneShadowColor.Load(int3(_92, _94, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    [branch]
    if (_425) {
      _2296 = __3__36__0__0__g_sceneNormal.Load(int3(_92, _94, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      _2312 = min(1.0f, ((((float)((uint)((uint)(_2296.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _2313 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2296.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _2314 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2296.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _2316 = rsqrt(dot(float3(_2312, _2313, _2314), float3(_2312, _2313, _2314)));  // [sem: invLength]
      _2324 = (half)(half(_2316 * _2312));
      _2325 = (half)(half(_2316 * _2313));
      _2326 = (half)(half(_2316 * _2314));
    } else {
      _2324 = _276;
      _2325 = _277;
      _2326 = _278;
    }
    _2328 = _sunDirection.y;
    _2329 = (_2328 > 0.0f);
    bool __branch_chain_2323;
    if (_2329) {
      __branch_chain_2323 = true;
    } else {
      _2332 = _moonDirection.y;
      if (_2328 > _2332) {
        __branch_chain_2323 = true;
      } else {
        __branch_chain_2323 = false;
      }
    }
    if (__branch_chain_2323) {
      _2335 = _sunDirection.x;
      _2336 = _sunDirection.z;
      _2341 = _2335;
      _2342 = _2328;
      _2343 = _2336;
    } else {
      _2338 = _moonDirection.x;
      _2339 = _moonDirection.z;
      _2341 = _2338;
      _2342 = _2332;
      _2343 = _2339;
    }
    bool __defer_2340_2348 = false;
    if (_2329) {
      __defer_2340_2348 = true;
    } else {
      _2346 = _moonDirection.y;
      if (_2328 > _2346) {
        __defer_2340_2348 = true;
      } else {
        _2384 = _precomputedAmbient7.w;
        _2386 = _underwaterLightExtinction;
        if (!(_2386 == 0.0f)) {
          _2390 = _atmosphereSeaBaseline;
          _2392 = _viewPos.y;
          _2393 = _underwaterExtinctionStartDepth;
          _2396 = _underwaterExtinctionEndDepth;
          _2401 = saturate(((_2390 - _2393) - _2392) / (_2396 - _2393));  // [sem: expr_sat]
        } else {
          _2401 = 0.0f;  // [sem: expr_sat]
        }
        _2403 = _underwatertExtinctionScale.x;
        _2408 = _exposure0.x;
        _2410 = _inverseExposureBoostMax;
        _2416 = _moonDirection.x;
        _2417 = _moonDirection.z;
        _2418 = _sunDirection.x;
        _2419 = _sunDirection.z;
        _2425 = ((exp2(((-0.0f - ((_2386 * _2401) * _2403)) / min(_2410, max(1.0f, _2408))) * 1.442695f) * _2384) * (0.5f - (dot(float3(_2418, _2328, _2419), float3(_2416, _2346, _2417)) * 0.5f)));
      }
    }
    if (__defer_2340_2348) {
      _2350 = _precomputedAmbient7.y;
      _2352 = _underwaterLightExtinction;
      if (!(_2352 == 0.0f)) {
        _2356 = _atmosphereSeaBaseline;
        _2358 = _viewPos.y;
        _2359 = _underwaterExtinctionStartDepth;
        _2362 = _underwaterExtinctionEndDepth;
        _2367 = saturate(((_2356 - _2359) - _2358) / (_2362 - _2359));  // [sem: expr_sat]
      } else {
        _2367 = 0.0f;  // [sem: expr_sat]
      }
      _2369 = _underwatertExtinctionScale.x;
      _2374 = _exposure0.x;
      _2376 = _inverseExposureBoostMax;
      _2425 = (exp2(((-0.0f - ((_2352 * _2367) * _2369)) / min(_2376, max(1.0f, _2374))) * 1.442695f) * _2350);
    }
    _2427 = _earthRadius;
    _2429 = _viewPos.x;
    _2430 = _viewPos.y;
    _2431 = _viewPos.z;
    _2432 = _2429 + _419;
    _2434 = (_2427 + _420) + _2430;
    _2435 = _2431 + _421;
    _2441 = sqrt(((_2432 * _2432) + (_2434 * _2434)) + (_2435 * _2435));
    _2446 = dot(float3((_2432 / _2441), (_2434 / _2441), (_2435 / _2441)), float3(_2341, _2342, _2343));
    _2448 = _atmosphereThickness;
    _2452 = min(max(((_2441 - _2427) / _2448), 16.0f), (_2448 + -16.0f));
    _2460 = max(_2452, 0.0f);
    _2467 = (-0.0f - sqrt((_2460 + (_2427 * 2.0f)) * _2460)) / (_2460 + _2427);
    if (_2446 > _2467) {
      _2490 = ((exp2(log2(saturate((_2446 - _2467) / (1.0f - _2467))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _2490 = ((exp2(log2(saturate((_2467 - _2446) / (_2467 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
    _2494 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_2452 + -16.0f) / (_2448 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _2490), 0.0f);
    _2498 = _rayleighScatteringColor;
    _2511 = _mieAerosolDensity;
    _2512 = _mieAerosolAbsorption;
    _2516 = ((_2494.y * 2e-05f) * _2511) * (_2512 + 1.0f);
    _2518 = _ozoneRatio;
    _2534 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_2498)) >> 16) & 255)))) * 1.9607843e-07f) + (_2518 * 2.0556001e-06f)) * _2494.x) + _2516) * -1.442695f);
    _2535 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_2498)) >> 8) & 255)))) * 1.9607843e-07f) + (_2518 * 4.9788005e-06f)) * _2494.x) + _2516) * -1.442695f);
    _2536 = exp2(((((_2518 * 2.1360002e-07f) + (((float)((uint)((uint)(_2498 & 255)))) * 1.9607843e-07f)) * _2494.x) + _2516) * -1.442695f);
    _2552 = sqrt(_1328);
    _2554 = _cloudAltitude;
    _2560 = (_2554 - (max(((_2552 * _2552) + -400000.0f), 0.0f) * 1e-06f)) - _2430;
    _2568 = _cloudThickness;
    _2572 = (_2568 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_2342 > 0.0f))) - (int)((int)(uint)((int)(_2342 < 0.0f)))))) * 0.5f))) + _2560;
    if (_420 < _2560) {
      _2575 = dot(float3(0.0f, 1.0f, 0.0f), float3(_2341, _2342, _2343));
      _2581 = select((abs(_2575) < 1e-08f), 1e+08f, ((_2572 - dot(float3(0.0f, 1.0f, 0.0f), float3(_419, _420, _421))) / _2575));
      _2587 = ((_2581 * _2341) + _419);
      _2588 = _2572;
      _2589 = ((_2581 * _2343) + _421);
    } else {
      _2587 = _419;
      _2588 = _420;
      _2589 = _421;
    }
    _2600 = _cloudScatteringCoefficient;
    _2601 = _distanceScale;
    _2609 = saturate(abs(_2342) * 4.0f);  // [sem: expr_sat]
    _2611 = (_2609 * _2609) * exp2(((_2601 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_2587 * 5e-05f) + 0.5f), ((_2588 - _2560) / _2568), ((_2589 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_2600 / _2601));
    _2618 = ((1.0f - _2611) * saturate(((_420 - _2568) - _2560) * 0.1f)) + _2611;
    _2619 = _2618 * (((_2535 * 0.33951f) + (_2534 * 0.61312f)) + (_2536 * 0.04737f));
    _2620 = _2618 * (((_2535 * 0.91636f) + (_2534 * 0.0702f)) + (_2536 * 0.01345f));
    _2621 = _2618 * (((_2535 * 0.10958f) + (_2534 * 0.02062f)) + (_2536 * 0.8698f));
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The direct beam's atmospheric transmittance is converted to working space on the three
    //              lines above, and the game converts the result a second time here. The conversion's rows
    //              sum to one, so applying it twice keeps the overall brightness and only pulls the colour
    //              toward grey, which strips the warmth the transmittance itself carries. On uses the single
    //              conversion and keeps every other factor, including the cloud blend already folded into
    //              the inputs and the trailing sun/moon scalar, so low-sun light keeps the colour of the sky
    //              it arrives through. Off is the exact vanilla expression.
    _2637 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_2619 * _2425)
                : ((((_2619 * 0.61312f) + (_2620 * 0.33951f)) + (_2621 * 0.04737f)) * _2425);
    _2638 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_2620 * _2425)
                : ((((_2619 * 0.0702f) + (_2620 * 0.91636f)) + (_2621 * 0.01345f)) * _2425);
    _2639 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_2621 * _2425)
                : ((((_2619 * 0.02062f) + (_2620 * 0.10958f)) + (_2621 * 0.8698f)) * _2425);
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
          float3(_2637, _2638, _2639), DawnDuskFactor(_sunDirection.y));
      _2637 = _rndx_dd_direct.x;
      _2638 = _rndx_dd_direct.y;
      _2639 = _rndx_dd_direct.z;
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
      bool _rndx_purkinje_is_moon = !_2329 && (_sunDirection.y <= _moonDirection.y);
      float3 _rndx_purkinje_light = ApplyPurkinjeShift(
          float3(_2637, _2638, _2639), _sunDirection.y, _rndx_purkinje_is_moon);
      _2637 = _rndx_purkinje_light.x;
      _2638 = _rndx_purkinje_light.y;
      _2639 = _rndx_purkinje_light.z;
    }
    // RenoDX: <<< [Patch: PurkinjeDirectLight]
    _2641 = _lightingParams.x;
    _2642 = float(_2290.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _2643 = float(_2290.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _2644 = float(_2290.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    if (!(_339) || !(or(((uint)_110 < (uint)20), (_110 == 107)))) {
      _2652 = (_110 == 20);
    } else {
      _2652 = true;
    }
    if (_110 == 19) {
      _2661 = true;
      _2664 = _2661;
      _2665 = (_110 == 106);
    } else {
      _2655 = (_110 == 107);
      if (!or((_200 == 26), or(_1450, (_110 == 28)))) {
        _2661 = _2655;
        _2664 = _2661;
        _2665 = (_110 == 106);
      } else {
        _2664 = _2655;
        _2665 = true;
      }
    }
    _2666 = float(_2324);
    _2667 = float(_2325);
    _2668 = float(_2326);
    if (_110 == 97) {
      _2679 = ((int)((uint)((uint)((int)(min16uint)((int)(((int)(((uint16_t)(__3__36__0__0__g_sceneDecalMask.Load(int3(_92, _94, 0)))).x)) & 2)))) >> 1) + (int)(97));
    } else {
      _2679 = _110;
    }
    _2682 = (_2679 == 40);
    _2686 = float(saturate(_198));
    _2687 = _2686 * _2686;
    _2688 = _2687 * _2687;
    _2689 = _2688 * _2688;
    _2691 = _bufferSizeAndInvSize.z;
    _2692 = _bufferSizeAndInvSize.w;
    _2700 = ((_2689 * _2689) * select(or(or(_304, or(_2664, _2665)), _2682), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_2691 * _97), (_2692 * _98)), 0.0f))).y);
    _2705 = _2666 - (_2700 * _2666);
    _2706 = (_2700 * (1.0f - _2667)) + _2667;
    _2707 = _2668 - (_2700 * _2668);
    _2709 = rsqrt(dot(float3(_2705, _2706, _2707), float3(_2705, _2706, _2707)));  // [sem: invLength]
    _2710 = _2705 * _2709;
    _2711 = _2706 * _2709;
    _2712 = _2707 * _2709;
    bool __branch_chain_2678;
    if (_2329) {
      __branch_chain_2678 = true;
    } else {
      _2715 = _moonDirection.y;
      if (_2328 > _2715) {
        __branch_chain_2678 = true;
      } else {
        __branch_chain_2678 = false;
      }
    }
    if (__branch_chain_2678) {
      _2718 = _sunDirection.x;
      _2719 = _sunDirection.z;
      _2724 = _2718;
      _2725 = _2328;
      _2726 = _2719;
    } else {
      _2721 = _moonDirection.x;
      _2722 = _moonDirection.z;
      _2724 = _2721;
      _2725 = _2715;
      _2726 = _2722;
    }
    _2727 = _2637 * _2641;
    _2728 = _2638 * _2641;
    _2729 = _2639 * _2641;
    _2730 = _2724 - _461;
    _2731 = _2725 - _463;
    _2732 = _2726 - _465;
    _2734 = rsqrt(dot(float3(_2730, _2731, _2732), float3(_2730, _2731, _2732)));  // [sem: invLength]
    _2735 = _2734 * _2730;
    _2736 = _2734 * _2731;
    _2737 = _2734 * _2732;
    _2738 = dot(float3(_2666, _2667, _2668), float3(_2724, _2725, _2726));
    _2739 = dot(float3(_2710, _2711, _2712), float3(_2724, _2725, _2726));
    _2741 = saturate(dot(float3(_2710, _2711, _2712), float3(_462, _464, _466)));  // [sem: expr_sat]
    _2743 = saturate(dot(float3(_2710, _2711, _2712), float3(_2735, _2736, _2737)));  // [sem: expr_sat]
    _2746 = saturate(dot(float3(_2724, _2725, _2726), float3(_2735, _2736, _2737)));  // [sem: expr_sat]
    _2748 = float(max(0.010002136h, _2284));
    _2749 = saturate(_2738);  // [sem: _2738_sat]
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
    float _rndx_spec_rough = _2748;
    if (SPECULAR_AA > 0.0f) {
      _rndx_spec_rough = NDFFilterRoughnessCS(float3(_2710, _2711, _2712), _2748, SPECULAR_AA);
    }
    _2750 = _rndx_spec_rough * _rndx_spec_rough;
    // RenoDX: <<< [Patch: MaterialSpecularAA]
    _2751 = _2750 * _2750;
    _2752 = 1.0f - _2751;
    _2753 = 1.0f - _2746;
    _2754 = _2753 * _2753;
    _2757 = ((_2754 * _2754) * _2753) + _2746;
    _2758 = 1.0f - _2749;
    _2759 = _2758 * _2758;
    _2764 = 1.0f - _2741;
    _2765 = _2764 * _2764;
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
      float _eon_LdotV = dot(float3(_2724, _2725, _2726), float3(_462, _464, _466));
      _2793 = _2749 * EON_DiffuseScalar(_2749, _2741, _eon_LdotV, _2748);
    } else {
      _2793 = saturate((_2749 * 0.31830987f) * ((((((1.0f - ((_2759 * _2759) * (_2758 * 0.75f))) * (1.0f - ((_2765 * _2765) * (_2764 * 0.75f)))) - _2757) * saturate((_2752 * 2.2f) + -0.5f)) + _2757) + ((exp2(-0.0f - (max(((_2752 * 73.2f) + -21.2f), 8.9f) * sqrt(_2743))) * _2746) * ((((_2752 * 34.5f) + -59.0f) * _2752) + 24.5f))));
    }
    // RenoDX: <<< [Patch: MaterialDiffuseBRDF]
    _2794 = _2679 & 126;
    bool __branch_chain_2723;
    if (or((_2679 == 98), (_2794 == 96))) {
      _2805 = true;
      __branch_chain_2723 = true;
    } else {
      if ((uint)((int)(_2679) + (int)(-105)) < (uint)2) {
        _2805 = _178;
        __branch_chain_2723 = true;
      } else {
        if (!((uint)((int)(_2679) + (int)(-11)) < (uint)9)) {
          _2805 = false;
          __branch_chain_2723 = true;
        } else {
          __branch_chain_2723 = false;
        }
      }
    }
    if (__branch_chain_2723) {
      if (or((_2679 == 65), or((_2679 == 107), _2805))) {
        _2813 = 0.0f;
      } else {
        _2813 = float(_2283);
      }
    } else {
      _2813 = 0.0f;
    }
    _2815 = ((_2679 & 123) == 51);
    _2816 = float(_2285);
    _2817 = float(_2286);
    _2818 = float(_2287);
    if (_2815) {
      _2825 = saturate(((_2817 + _2816) + _2818) * 1.2f);  // [sem: expr_sat]
    } else {
      _2825 = 1.0f;  // [sem: expr_sat]
    }
    _2831 = (0.7f / min(max(max(max(_2816, _2817), _2818), 0.01f), 0.7f)) * _2825;
    _2841 = (((_2831 * _2816) + -0.04f) * _2813) + 0.04f;
    _2842 = (((_2831 * _2817) + -0.04f) * _2813) + 0.04f;
    _2843 = (((_2831 * _2818) + -0.04f) * _2813) + 0.04f;
    _2844 = float(_2284);
    _2845 = (_2794 == 64);
    _2848 = ((((int)(uint)(_2845)) & _1971) == 0);
    if (_2848) {
      _2860 = saturate(exp2((_2844 * _2844) * (_114 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _2850 = _cavityParams.z;
      _2860 = select((_2850 > 0.0f), 0.0f, 1.0f);  // [sem: expr_sat]
    }
    _2861 = select(_1990, 1.0f, _2860);
    if (_2845) {
      _2867 = (_2861 * _2841);
      _2868 = (_2861 * _2842);
      _2869 = (_2861 * _2843);
    } else {
      _2867 = _2841;
      _2868 = _2842;
      _2869 = _2843;
    }
    _2872 = saturate(1.0f - saturate(dot(float3(_462, _464, _466), float3(_2735, _2736, _2737))));  // [sem: expr_sat]
    _2873 = _2872 * _2872;
    _2875 = (_2873 * _2873) * _2872;
    _2878 = _2875 * saturate(_2868 * 50.0f);
    _2879 = 1.0f - _2875;
    if (!_304) {
      _2887 = saturate(_2739);  // [sem: _2739_sat]
      _2888 = 1.0f - _2750;
      _2900 = (((_2751 * _2743) - _2743) * _2743) + 1.0f;
      _2904 = (_2751 / ((_2900 * _2900) * 3.1415927f)) * (0.5f / ((((_2888 * _2741) + _2750) * _2739) + (((_2888 * _2739) + _2750) * _2741)));
      _2918 = ((_2887 * _2642) * max((_2904 * ((_2879 * _2867) + _2878)), 0.0f));
      _2919 = ((_2887 * _2643) * max((_2904 * ((_2879 * _2868) + _2878)), 0.0f));
      _2920 = ((_2887 * _2644) * max((_2904 * ((_2879 * _2869) + _2878)), 0.0f));
    } else {
      _2918 = 0.0f;
      _2919 = 0.0f;
      _2920 = 0.0f;
    }
    // RenoDX: >>> [Patch: MaterialDiffraction] [Version: 1.16.00]
    // Description: Adds a wavelength-dependent tint and speckle to specular highlights on
    //              materials with a metal/specular weight, approximating the iridescence of
    //              finely structured surfaces that a single-lobe GGX cannot produce; the effect
    //              is blended by the material weight so dielectrics are unaffected. Gated by
    //              DIFFRACTION; at 0 the branch does not execute and the specular RGB is
    //              untouched.
    if (DIFFRACTION > 0.0f && _2813 > 0.0f) {
      float3 _rndx_dShift = DiffractionShiftAndSpeckleCS(
          _2743, _2741, _rndx_spec_rough,
          float2(_102, _103), _114,
          float3(_2735, _2736, _2737),
          float3(_2710, _2711, _2712),
          float3(_2816, _2817, _2818));
      float3 _rndx_dMod = lerp(1.0f, _rndx_dShift, DIFFRACTION * _2813);
      _2918 *= _rndx_dMod.x;
      _2919 *= _rndx_dMod.y;
      _2920 *= _rndx_dMod.z;
    }
    // RenoDX: <<< [Patch: MaterialDiffraction]
    // RenoDX: >>> [Patch: MaterialSmoothTerminator] [Version: 1.16.00]
    // Description: Softens the geometric shadow terminator after this branch has resolved its diffuse
    //              scalar and specular RGB. The factor is derived from the matched N.L, V.H, and N.H
    //              roles and multiplies all four resolved outputs at their shared post-branch boundary.
    //              The entire mutation is inside the SMOOTH_TERMINATOR gate; at 0 no output is written.
    if (SMOOTH_TERMINATOR > 0.0f) {
      float _rndx_c2 = CallistoSmoothTerminator(_2749, _2746, _2743, SMOOTH_TERMINATOR, 0.5f);
      _2793 *= _rndx_c2;
      _2918 *= _rndx_c2;
      _2919 *= _rndx_c2;
      _2920 *= _rndx_c2;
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
    if (FOLIAGE_TRANSMISSION > 0.0f && ((uint)(_110 - 12) < 7u)) {
      FoliageTransmissionResult _rndx_ftResult = FoliageTransmission(
          float3(_462, _464, _466),
          float3(_2724, _2725, _2726),
          float3(_2666, _2667, _2668),
          _2738,
          float3(_2816, _2817, _2818),
          float3(_2642, _2643, _2644),
          float3(_2727, _2728, _2729),
          FOLIAGE_TRANSMISSION_THICKNESS);

      _rndx_foliageTransR = _rndx_ftResult.transmission.x;
      _rndx_foliageTransG = _rndx_ftResult.transmission.y;
      _rndx_foliageTransB = _rndx_ftResult.transmission.z;

      if (_rndx_ftResult.diffuseScale > 0.0f) {
        _2793 *= _rndx_ftResult.diffuseScale;
      } else {
        float _rndx_wrap = 0.25f * (1.0f - FOLIAGE_TRANSMISSION_THICKNESS);
        _2793 = max(0.0f, (_2738 + _rndx_wrap) / (1.0f + _rndx_wrap)) * 0.31830987334251404f * 0.75f;
      }
    }
    // RenoDX: <<< [Patch: FoliageTransmission]
    if (or(_2652, (_2794 == 6))) {
      _2929 = ((max(0.0f, (0.3f - _2738)) * 0.23190688f) + _2793);
    } else {
      _2929 = _2793;
    }
    if (_2682) {
      _2936 = max(0.0f, (0.3f - _2738)) * 0.23190688f;
      _2944 = ((_2936 + _2929) * _2642);
      _2945 = ((_2936 + _2929) * _2643);
      _2946 = ((_2936 + _2929) * _2644);
    } else {
      _2944 = (_2642 * _2929);
      _2945 = (_2643 * _2929);
      _2946 = (_2644 * _2929);
    }
    _2950 = (_2944 * _2727) + (_1257 * _1199);
    _2951 = (_2945 * _2728) + (_1258 * _1199);
    _2952 = (_2946 * _2729) + (_1259 * _1199);
    // RenoDX: >>> [Patch: FoliageTransmission] [Version: 1.16.00]
    // Description: Adds the gated foliage transmission accumulated above to the three clean-decompile direct-diffuse outputs after all native component equations have completed. With the feature disabled the accumulators are zero, so this insertion is exactly neutral.
    _2950 += _rndx_foliageTransR;
    _2951 += _rndx_foliageTransG;
    _2952 += _rndx_foliageTransB;
    // RenoDX: <<< [Patch: FoliageTransmission]
    _2954 = _frameNumber.x;
    _2955 = (uint)((uint)(_2954)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_2955)) + (uint)((uint)(_92)))) | (int)((int)((uint)((uint)(_2955)) + (uint)((uint)(_94))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_92) >> 5), ((int)(_94) >> 5))] = float4((half)(half(_2950)), (half)(half(_2951)), (half)(half(_2952)), 1.0f);
    }
    _2970 = ((uint)(_2679 & 24) > (uint)23);
    if (_2848) {
      _2987 = saturate(exp2((_2844 * _2844) * (_114 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _2977 = _cavityParams.z;
      _2987 = select((_2977 > 0.0f), select(_179, 0.0f, _453), 1.0f);  // [sem: expr_sat]
    }
    _2989 = _cavityParams.x;
    _2994 = _underwaterLightExtinction;
    if (!(_2994 == 0.0f)) {
      _2998 = _atmosphereSeaBaseline;
      _3000 = _viewPos.y;
      _3001 = _underwaterExtinctionStartDepth;
      _3004 = _underwaterExtinctionEndDepth;
      _3010 = (-0.0f - saturate(((_2998 - _3001) - _3000) / (_3004 - _3001)));
    } else {
      _3010 = -0.0f;
    }
    _3012 = _underwatertExtinctionScale.x;
    _3016 = _exposure0.x;
    _3018 = _inverseExposureBoostMax;
    _3022 = exp2((((_3010 * _2994) * _3012) / min(_3018, max(1.0f, _3016))) * 1.442695f);
    _3038 = select(_2845, 1.0f, (select((_2989 == 0.0f), 1.0f, _2987) * select(and(_178, _2970), (1.0f - _453), 1.0f)));
    _3042 = min(60000.0f, ((((((_2004.x * _1997) + _2004.y) * _1949) * _2015) - min(0.0f, (-0.0f - ((_2727 * _2918) * _3022)))) * _3038));
    _3043 = min(60000.0f, ((((((_2004.x * _1998) + _2004.y) * _1950) * _2015) - min(0.0f, (-0.0f - ((_2728 * _2919) * _3022)))) * _3038));
    _3044 = min(60000.0f, ((((((_2004.x * _1999) + _2004.y) * _1951) * _2015) - min(0.0f, (-0.0f - ((_2729 * _2920) * _3022)))) * _3038));
    _3046 = _renderParams.x;
    _3047 = 1.0f - _3046;
    _3057 = float(half((_3046 * _2816) + _3047));
    _3058 = float(half((_3046 * _2817) + _3047));
    _3059 = float(half((_3046 * _2818) + _3047));
    if (_2815) {
      _3066 = saturate(((_3057 + _3058) + _3059) * 1.2f);  // [sem: expr_sat]
    } else {
      _3066 = 1.0f;  // [sem: expr_sat]
    }
    _3067 = float(_2283);
    _3073 = (0.7f / min(max(max(max(_3057, _3058), _3059), 0.01f), 0.7f)) * _3066;
    _3080 = ((_3073 * _3057) + -0.04f) * _3067;
    _3081 = ((_3073 * _3058) + -0.04f) * _3067;
    _3082 = ((_3073 * _3059) + -0.04f) * _3067;
    _3083 = _3080 + 0.04f;
    _3084 = _3081 + 0.04f;
    _3085 = _3082 + 0.04f;
    _3089 = (_3083 * _2004.x) + _2004.y;
    _3090 = (_3084 * _2004.x) + _2004.y;
    _3091 = (_3085 * _2004.x) + _2004.y;
    _3093 = (1.0f - _2004.y) - _2004.x;
    _3100 = ((0.96f - _3080) * 0.04761905f) + _3083;
    _3101 = ((0.96f - _3081) * 0.04761905f) + _3084;
    _3102 = ((0.96f - _3082) * 0.04761905f) + _3085;
    _3119 = saturate(1.0f - _2288);  // [sem: expr_sat]
    _3120 = (((_3089 * _3100) / (1.0f - (_3100 * _3093))) * _3093) * _3119;
    _3121 = (((_3090 * _3101) / (1.0f - (_3101 * _3093))) * _3093) * _3119;
    _3122 = (((_3091 * _3102) / (1.0f - (_3102 * _3093))) * _3093) * _3119;
    _3133 = float(1.0h - _2283);
    _3143 = half(((_3057 * _3133) * saturate((1.0f - _3120) - _3089)) + _3120);
    _3144 = half(((_3058 * _3133) * saturate((1.0f - _3121) - _3090)) + _3121);
    _3145 = half(((_3059 * _3133) * saturate((1.0f - _3122) - _3091)) + _3122);
    _3150 = ((__3__36__0__0__g_caustic.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_102, _103), 0.0f)).x) * 0.31830987f;
    _3158 = _renderParams2.x;
    if (and(_2845, (_3158 == 0.0f))) {
      _3172 = true;
      _3173 = (half)(exp2((half)((half)(log2(_3143)) * 0.5h)));
      _3174 = (half)(exp2((half)((half)(log2(_3144)) * 0.5h)));
      _3175 = (half)(exp2((half)((half)(log2(_3145)) * 0.5h)));
    } else {
      _3172 = false;
      _3173 = _3143;
      _3174 = _3144;
      _3175 = _3145;
    }
    _3176 = float(_3173);
    _3177 = float(_3174);
    _3178 = float(_3175);
    _3179 = _3176 * ((_3150 * _2637) + _2950);
    _3180 = _3177 * ((_3150 * _2638) + _2951);
    _3181 = _3178 * ((_3150 * _2639) + _2952);
    _3191 = (_3179 * select(_3172, _3176, 1.0f)) + (_3042 * _3067);
    _3192 = (_3180 * select(_3172, _3177, 1.0f)) + (_3043 * _3067);
    _3193 = (_3181 * select(_3172, _3178, 1.0f)) + (_3044 * _3067);
    if (!or(or(or(_122, _124), _126), _128)) {
      _3195 = QuadReadLaneAt(_3191, 0);
      _3196 = QuadReadLaneAt(_3192, 0);
      _3197 = QuadReadLaneAt(_3193, 0);
      _3198 = QuadReadLaneAt(_3191, 1);
      _3199 = QuadReadLaneAt(_3192, 1);
      _3200 = QuadReadLaneAt(_3193, 1);
      _3204 = QuadReadLaneAt(_3191, 2);
      _3205 = QuadReadLaneAt(_3192, 2);
      _3206 = QuadReadLaneAt(_3193, 2);
      _3210 = QuadReadLaneAt(_3191, 3);
      _3211 = QuadReadLaneAt(_3192, 3);
      _3212 = QuadReadLaneAt(_3193, 3);
      _3220 = ((((_3198 + _3195) + _3204) + _3210) * 0.25f);
      _3221 = ((((_3199 + _3196) + _3205) + _3211) * 0.25f);
      _3222 = ((((_3200 + _3197) + _3206) + _3212) * 0.25f);
    } else {
      _3220 = _3191;
      _3221 = _3192;
      _3222 = _3193;
    }
    [branch]
    if ((((int)(_92) | (int)(_94)) & 1) == 0) {
      _3227 = dot(float3(_3220, _3221, _3222), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_92) >> 1), ((int)(_94) >> 1))] = float4(min(60000.0f, _3220), min(60000.0f, _3221), min(60000.0f, _3222), min(60000.0f, select((_1062 != 0), (-0.0f - _3227), _3227)));
    }
    if (_2970) {
      _3248 = and((_2283 == 0.0h), and(and((_3173 < 0.010002136h), (_3174 < 0.010002136h)), (_3175 < 0.010002136h)));
    } else {
      _3248 = false;
    }
    _3249 = (_2679 == 96);
    bool __defer_3247_3257 = false;
    if ((or(_2970, or(_3249, _2845))) || ((!(or(_2970, or(_3249, _2845)))) && (and((_114 <= 10.0f), ((uint)((int)(_2679) + (int)(-97)) < (uint)2))))) {
      __defer_3247_3257 = true;
    } else {
      _3289 = (_3179 + _3042);
      _3290 = (_3180 + _3043);
      _3291 = (_3181 + _3044);
    }
    if (__defer_3247_3257) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_92, _94)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3042)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3043)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3044)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _1963)))))));
      _3276 = _enableSpecularBlur;
      if (or(_3249, or(_2845, (_3276 != 0)))) {
        _3289 = (_3179 + _3042);
        _3290 = (_3180 + _3043);
        _3291 = (_3181 + _3044);
      } else {
        _3289 = _3179;
        _3290 = _3180;
        _3291 = _3181;
      }
    }
    _3292 = min(60000.0f, _3289);
    _3293 = min(60000.0f, _3290);
    _3294 = min(60000.0f, _3291);
    if (!_119) {
      [branch]
      if (_3248) {
        _3299 = __3__38__0__1__g_sceneColorUAV[int2(_92, _94)].x;
        _3300 = __3__38__0__1__g_sceneColorUAV[int2(_92, _94)].y;
        _3301 = __3__38__0__1__g_sceneColorUAV[int2(_92, _94)].z;
        _3306 = (_3299 + _3292);
        _3307 = (_3300 + _3293);
        _3308 = (_3301 + _3294);
      } else {
        _3306 = _3292;
        _3307 = _3293;
        _3308 = _3294;
      }
      _3310 = _renderParams.y;
      if (!(_3310 == 0.0f)) {
        _3314 = _exposure3.w;
        _3317 = dot(float3(_3306, _3307, _3308), float3(0.212671f, 0.71516f, 0.072169f));
        _3318 = min((max(0.01f, _3314) * 4096.0f), _3317);
        _3322 = max(1e-09f, _3317);
        _3327 = ((_3318 * _3306) / _3322);
        _3328 = ((_3318 * _3307) / _3322);
        _3329 = ((_3318 * _3308) / _3322);
      } else {
        _3327 = _3306;
        _3328 = _3307;
        _3329 = _3308;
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
      if (FOLIAGE_AO_STRENGTH > 0.0f && ((uint)(_110 - 12) < 7u)) {
        half4 _rndx_shadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_92, _94, 0));
        float _rndx_directRatio = saturate(dot(float3(_rndx_shadow.xyz), float3(0.333f, 0.333f, 0.333f)));
        float _rndx_ao = lerp(1.0f, float(_360.x), _rndx_directRatio * FOLIAGE_AO_STRENGTH);
        _3327 *= _rndx_ao;
        _3328 *= _rndx_ao;
        _3329 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_92, _94)] = float4(_3327, _3328, _3329, 1.0f);
    }
  }
}
