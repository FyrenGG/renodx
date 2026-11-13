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
  float _1275;
  half _1301;
  bool _1314;
  half _1321;
  float _1339;
  float _1440;
  float _1457;
  float _1461;
  float _1482;
  float _1588;
  bool _1589;
  float _1590;
  float _1605;
  float _1614;
  float _1631;
  float _1744;
  int _1745;
  int _1746;
  float _1747;
  float _1748;
  float _1749;
  float _1750;
  float _1891;
  float _1892;
  float _1893;
  float _1894;
  float _1964;
  float _1974;
  float _1975;
  float _1976;
  bool _2051;
  bool _2052;
  float _2090;
  float _2091;
  float _2092;
  float _2093;
  float _2159;
  float _2162;
  float _2163;
  float _2164;
  float _2165;
  float _2200;
  float _2201;
  float _2202;
  float _2217;
  float _2218;
  float _2219;
  float _2220;
  float _2249;
  float _2250;
  float _2251;
  float _2252;
  float _2253;
  half _2260;
  half _2261;
  half _2262;
  half _2263;
  half _2264;
  float _2265;
  half _2301;
  half _2302;
  half _2303;
  float _2318;
  float _2319;
  float _2320;
  float _2344;
  float _2378;
  float _2402;
  float _2467;
  float _2564;
  float _2565;
  float _2566;
  bool _2629;
  bool _2638;
  bool _2641;
  bool _2642;
  int _2656;
  float _2701;
  float _2702;
  float _2703;
  bool _2782;
  float _2790;
  float _2801;
  float _2836;
  float _2843;
  float _2844;
  float _2845;
  float _2894;
  float _2895;
  float _2896;
  float _2905;
  float _2920;
  float _2921;
  float _2922;
  float _2963;
  float _2986;
  float _3042;
  bool _3148;
  half _3149;
  half _3150;
  half _3151;
  float _3196;
  float _3197;
  float _3198;
  bool _3224;
  float _3265;
  float _3266;
  float _3267;
  float _3282;
  float _3283;
  float _3284;
  float _3303;
  float _3304;
  float _3305;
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
  float _1266;
  float _1267;
  float _1268;
  float _1276;
  float _1282;
  float _1292;
  float _1293;
  float _1294;
  float _1296;
  float _1302;
  float _1322;
  float _1323;
  float _1327;
  float _1342;
  float _1343;
  float _1345;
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
  float _1365;
  float _1369;
  float _1371;
  float _1379;
  float _1380;
  float _1381;
  float _1382;
  float _1383;
  float _1384;
  float _1385;
  float _1392;
  float _1396;
  float _1397;
  float _1398;
  float _1399;
  float _1400;
  float _1402;
  float _1405;
  float _1431;
  float _1442;
  float _1448;
  bool _1449;
  float _1463;
  float _1467;
  float _1471;
  float _1483;
  float _1484;
  float _1497;
  float _1498;
  float _1499;
  float _1500;
  float _1517;
  float _1518;
  float _1519;
  float _1520;
  float _1540;
  float _1556;
  float _1558;
  float _1574;
  float _1591;
  float _1592;
  float _1610;
  float _1624;
  float _1632;
  float _1639;
  float _1640;
  float _1643;
  float _1644;
  int _1647;
  int _1648;
  float _1649;
  float _1650;
  float _1651;
  float _1652;
  float _1653;
  float _1654;
  float _1655;
  float _1656;
  float _1657;
  float _1658;
  float _1661;
  float _1664;
  int4 _1680;
  int _1687;
  float _1716;
  float _1717;
  float _1718;
  float _1719;
  uint _1751;
  half4 _1753;
  uint _1766;
  half4 _1767;
  half4 _1784;
  half4 _1801;
  float _1830;
  float _1832;
  float _1834;
  float _1836;
  float _1837;
  float _1846;
  float _1849;
  float _1850;
  float _1852;
  float _1859;
  float _1897;
  float _1899;
  float _1902;
  float _1903;
  float _1904;
  float _1905;
  float _1918;
  float _1928;
  float _1929;
  float _1930;
  float _1940;
  float _1945;
  bool _1946;
  int _1948;
  float _1954;
  float _1966;
  bool _1967;
  float _1968;
  float2 _1981;
  float _1992;
  float _2023;
  float _2025;
  float _2026;
  float _2027;
  float4 _2032;
  int _2056;
  bool _2062;
  int _2065;
  int _2066;
  float _2072;
  float _2073;
  float4 _2084;
  float _2095;
  float _2097;
  float _2100;
  float _2103;
  float _2116;
  float _2117;
  float _2118;
  float _2123;
  int _2125;
  float _2128;
  float _2139;
  float _2157;
  float _2169;
  bool _2170;
  float _2173;
  float _2221;
  float _2222;
  float _2223;
  float _2228;
  float _2231;
  float _2238;
  float _2239;
  half4 _2267;
  uint _2273;
  float _2289;
  float _2290;
  float _2291;
  float _2293;
  float _2305;
  bool _2306;
  float _2309;
  float _2312;
  float _2313;
  float _2315;
  float _2316;
  float _2323;
  float _2327;
  float _2329;
  float _2333;
  float _2335;
  float _2336;
  float _2339;
  float _2346;
  float _2351;
  float _2353;
  float _2361;
  float _2363;
  float _2367;
  float _2369;
  float _2370;
  float _2373;
  float _2380;
  float _2385;
  float _2387;
  float _2393;
  float _2394;
  float _2395;
  float _2396;
  float _2404;
  float _2406;
  float _2407;
  float _2408;
  float _2409;
  float _2411;
  float _2412;
  float _2418;
  float _2423;
  float _2425;
  float _2429;
  float _2437;
  float _2444;
  float2 _2471;
  int _2475;
  float _2488;
  float _2489;
  float _2493;
  float _2495;
  float _2511;
  float _2512;
  float _2513;
  float _2529;
  float _2531;
  float _2537;
  float _2545;
  float _2549;
  float _2552;
  float _2558;
  float _2577;
  float _2578;
  float _2586;
  float _2588;
  float _2595;
  float _2596;
  float _2597;
  float _2598;
  float _2614;
  float _2615;
  float _2616;
  float _2618;
  float _2619;
  float _2620;
  float _2621;
  bool _2632;
  float _2643;
  float _2644;
  float _2645;
  bool _2659;
  float _2663;
  float _2664;
  float _2665;
  float _2666;
  float _2668;
  float _2669;
  float _2677;
  float _2682;
  float _2683;
  float _2684;
  float _2686;
  float _2687;
  float _2688;
  float _2689;
  float _2692;
  float _2695;
  float _2696;
  float _2698;
  float _2699;
  float _2704;
  float _2705;
  float _2706;
  float _2707;
  float _2708;
  float _2709;
  float _2711;
  float _2712;
  float _2713;
  float _2714;
  float _2715;
  float _2716;
  float _2718;
  float _2720;
  float _2723;
  float _2725;
  float _2726;
  float _2727;
  float _2728;
  float _2729;
  float _2730;
  float _2731;
  float _2734;
  float _2735;
  float _2736;
  float _2741;
  float _2742;
  float _2770;
  int _2771;
  bool _2791;
  float _2792;
  float _2793;
  float _2794;
  float _2807;
  float _2817;
  float _2818;
  float _2819;
  float _2820;
  bool _2821;
  bool _2824;
  float _2826;
  float _2837;
  float _2848;
  float _2849;
  float _2851;
  float _2854;
  float _2855;
  float _2863;
  float _2864;
  float _2876;
  float _2880;
  float _2912;
  float _2926;
  float _2927;
  float _2928;
  int _2930;
  uint _2931;
  bool _2946;
  float _2953;
  float _2965;
  float _2970;
  float _2974;
  float _2976;
  float _2977;
  float _2980;
  float _2988;
  float _2992;
  float _2994;
  float _2998;
  float _3014;
  float _3018;
  float _3019;
  float _3020;
  float _3022;
  float _3023;
  float _3033;
  float _3034;
  float _3035;
  float _3043;
  float _3049;
  float _3056;
  float _3057;
  float _3058;
  float _3059;
  float _3060;
  float _3061;
  float _3065;
  float _3066;
  float _3067;
  float _3069;
  float _3076;
  float _3077;
  float _3078;
  float _3095;
  float _3096;
  float _3097;
  float _3098;
  float _3109;
  half _3119;
  half _3120;
  half _3121;
  float _3126;
  float _3134;
  float _3152;
  float _3153;
  float _3154;
  float _3155;
  float _3156;
  float _3157;
  float _3167;
  float _3168;
  float _3169;
  float _3171;
  float _3172;
  float _3173;
  float _3174;
  float _3175;
  float _3176;
  float _3180;
  float _3181;
  float _3182;
  float _3186;
  float _3187;
  float _3188;
  float _3203;
  bool _3225;
  int _3252;
  float _3268;
  float _3269;
  float _3270;
  float _3275;
  float _3276;
  float _3277;
  float _3286;
  float _3290;
  float _3293;
  float _3294;
  float _3298;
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
  _119 = ((_105.x < 1e-07f) || (_105.x == 1.0f)) || (_110 == 10);
  _120 = (float)((bool)(_119));
  _121 = QuadReadLaneAt(_120, 0);
  _122 = !(_121 == 0.0f);
  _123 = QuadReadLaneAt(_120, 1);
  _124 = !(_123 == 0.0f);
  _125 = QuadReadLaneAt(_120, 2);
  _126 = !(_125 == 0.0f);
  _127 = QuadReadLaneAt(_120, 3);
  _128 = !(_127 == 0.0f);
  if (!(((_122 && _124) && _126) && _128)) {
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
    _305 = _303 || _304;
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
      if (!(((uint)_110 < (uint)21) || (_110 == 107))) {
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
        if ((_110 == 65) || (((_110 == 107) || (_110 == 96)) || _370)) {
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
        if ((_110 == 65) || (((_110 == 107) || (_110 == 96)) || _370)) {
          _378 = 0.0h;
        } else {
          _378 = (half)(select(_305, 0.0f, (half)(half(((float)((uint)((uint)(_137.y & 255)))) * 0.003921569f))));
        }
      }
    }
    if (__defer_348_369) {
      if ((_110 == 65) || (((_110 == 107) || (_110 == 96)) || _370)) {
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
      if ((uint)_110 > (uint)51) {
        if (!(((_108.x & 125) == 105) || ((uint)_110 < (uint)68))) {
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
    _557 = select((((_548 < 0.0f) || (_548 > 1.0f)) || ((_549 < 0.0f) || (_549 > 1.0f))), 1.0f, 0.0f);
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
      if ((uint)_110 > (uint)51) {
        if (!((_110 == 98) || (((_108.x & 125) == 105) || ((uint)_110 < (uint)68)))) {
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
    _683 = ((uint)((int)(_110) + (int)(-97)) < (uint)2) || _349;
    _685 = _545 * _545;
    _687 = (_685 * select(_683, 0.5f, 0.2f)) + 1.0f;
    _690 = (int)(_110) + (int)(-52);
    _691 = ((uint)_690 < (uint)16);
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
      _752 = (_200 == 66) || (_110 == 53);
      _753 = _602 & 127;
      _754 = _602 & 32512;
      _755 = _602 & 8323072;
      _756 = _602 & 2130706432;
      _778 = ((uint)((int)(_753) + (int)(-52)) < (uint)16);
      _780 = ((uint)((uint)(_602)) >> 8) & 127;
      _782 = ((uint)((int)(_780) + (int)(-52)) < (uint)16);
      _784 = ((uint)((uint)(_602)) >> 16) & 127;
      _786 = ((uint)((int)(_784) + (int)(-52)) < (uint)16);
      _788 = ((uint)((uint)(_602)) >> 24) & 127;
      _790 = ((uint)((int)(_788) + (int)(-52)) < (uint)16);
      _803 = (_469 != 0) || _691;
      _812 = (_110 == 6);
      _834 = ((uint)((int)(_110) + (int)(-105)) < (uint)3);
      _892 = (_745 * ((float)((bool)((_752 || ((_753 != 53) && ((_602 & 126) != 66))) && (!((_803 ^ (((_602 & 128) != 0) || _778)) || ((_812 ^ (_753 == 6)) || ((_691 ^ _778) || (_834 ^ ((_753 == 107) || ((uint)((int)(_753) + (int)(-105)) < (uint)2)))))))))));
      _893 = (_746 * ((float)((bool)((_752 || ((_754 != 13568) && ((_602 & 32256) != 16896))) && (!((_803 ^ (((_602 & 32768) != 0) || _782)) || ((_812 ^ (_754 == 1536)) || ((_691 ^ _782) || (_834 ^ (((_602 & 32000) == 26880) || (_754 == 27136)))))))))));
      _894 = (_747 * ((float)((bool)((_752 || ((_755 != 3473408) && ((_602 & 8257536) != 4325376))) && (!((_803 ^ (((_602 & 8388608) != 0) || _786)) || ((_812 ^ (_755 == 393216)) || ((_691 ^ _786) || (_834 ^ (((_602 & 8192000) == 6881280) || (_755 == 6946816)))))))))));
      _895 = (_748 * ((float)((bool)((_752 || ((_756 != 889192448) && ((_602 & 2113929216) != 1107296256))) && (!((_803 ^ (((int)_602 < (int)0) || _790)) || ((_812 ^ (_756 == 100663296)) || ((_691 ^ _790) || (_834 ^ (((_602 & 2097152000) == 1761607680) || (_756 == 1778384896)))))))))));
      _896 = ((int)(uint)((int)(((_756 == 671088640) || ((uint)((int)(_788) + (int)(-12)) < (uint)9)) || (((_755 == 2621440) || ((uint)((int)(_784) + (int)(-12)) < (uint)9)) || (((_753 == 40) || ((uint)((int)(_753) + (int)(-12)) < (uint)9)) || ((_754 == 10240) || ((uint)((int)(_780) + (int)(-12)) < (uint)9)))))));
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
    _1001 = (_110 == 53);
    _1003 = select((_1001 || (_999 || _683)), 0.01f, 1.0f);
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
    _1266 = float(_454);
    _1267 = float(_455);
    _1268 = float(_456);
    if (_110 == 52) {
      _1275 = saturate(((_1267 + _1266) + _1268) * 1.2f);  // [sem: expr_sat]
    } else {
      _1275 = 1.0f;  // [sem: expr_sat]
    }
    _1276 = float(_451);
    _1282 = (0.7f / min(max(max(max(_1266, _1267), _1268), 0.01f), 0.7f)) * _1275;
    _1292 = (((_1282 * _1266) + -0.04f) * _1276) + 0.04f;
    _1293 = (((_1282 * _1267) + -0.04f) * _1276) + 0.04f;
    _1294 = (((_1282 * _1268) + -0.04f) * _1276) + 0.04f;
    _1296 = select(_425, 1.0f, float(_360.y));
    if (!_425) {
      _1301 = (half)(saturate((half)(1.0h - (half)(_360.x))));  // [sem: _3__36__0__0__g_sceneAO_load_derived]
    } else {
      _1301 = 1.0h;  // [sem: _3__36__0__0__g_sceneAO_load_derived]
    }
    _1302 = float(_1301);
    if (!((_200 == 96) || (_110 == 98))) {
      if ((uint)((int)(_110) + (int)(-105)) < (uint)2) {
        _1314 = _178;
        _1321 = (half)(select(((_110 == 65) || ((_110 == 107) || _1314)), 0.0f, _451));
      } else {
        if (!((uint)((int)(_110) + (int)(-11)) < (uint)9)) {
          _1314 = false;
          _1321 = (half)(select(((_110 == 65) || ((_110 == 107) || _1314)), 0.0f, _451));
        } else {
          _1321 = 0.0h;
        }
      }
    } else {
      _1321 = 0.0h;
    }
    _1322 = float(_452);
    _1323 = max(0.1f, _1322);
    _1327 = (_421 * _421) + (_419 * _419);
    [branch]
    if (_452 < 0.099975586h) {
      _1339 = ((__3__36__0__0__g_specularRayHitDistance.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_102, _103), 0.0f)).x);
    } else {
      _1339 = min(1000.0f, (sqrt(_1327 + (_420 * _420)) * 2.0f));
    }
    _1342 = _nearFarProj.x;
    _1343 = _1342 / (_1339 + _114);
    _1345 = _projToPrevProj[0].x;
    _1346 = _projToPrevProj[1].x;
    _1347 = _projToPrevProj[3].x;
    _1349 = _projToPrevProj[0].y;
    _1350 = _projToPrevProj[1].y;
    _1351 = _projToPrevProj[3].y;
    _1353 = _projToPrevProj[0].z;
    _1354 = _projToPrevProj[1].z;
    _1355 = _projToPrevProj[3].z;
    _1357 = _projToPrevProj[0].w;
    _1358 = _projToPrevProj[1].w;
    _1359 = _projToPrevProj[3].w;
    _1361 = mad(_1349, _382, (_1345 * _380));
    _1365 = mad(_1350, _382, (_1346 * _380));
    _1369 = mad(_1351, _382, (_1347 * _380));
    _1371 = mad(_1355, _1343, _1369) + _1359;
    _1379 = mad(_1355, _105.x, _1369) + _1359;
    _1380 = (mad(_1353, _105.x, _1361) + _1357) / _1379;
    _1381 = (mad(_1354, _105.x, _1365) + _1358) / _1379;
    _1382 = _1380 - _380;
    _1383 = _1381 - _382;
    _1384 = ((mad(_1353, _1343, _1361) + _1357) / _1371) - _1380;
    _1385 = ((mad(_1354, _1343, _1365) + _1358) / _1371) - _1381;
    _1392 = _renderParams.y;
    _1396 = select((_304 || (_201 || (_1392 > 0.0f))), 1.0f, _1296);
    _1397 = _1396 * _335.x;
    _1398 = _1396 * _335.y;
    _1399 = _1396 * _335.z;
    _1400 = float(_1321);
    _1402 = _cavityParams.y;
    _1405 = min(max((_1402 + -1.0f), 0.0f), 2.0f);
    // [sem: expr_sat]
    _1431 = saturate(saturate(1.0f - (((_1400 * _114) / max(0.001f, _468)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_1405 * 0.075f)) + max(0.02f, _1322)) + (saturate(_114 * 0.025f) * 0.1f)) * min(max((_114 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_1400) * 0.75f)));
    if (_110 == 64) {
      _1440 = ((saturate(_114 * 0.25f) * (_1431 + -0.39990234f)) + 0.39990234f);
    } else {
      _1440 = _1431;
    }
    _1442 = (_1405 * 16.0f) + 16.0f;
    _1448 = select((_1405 > 1.0f), 0.0f, saturate((1.0f / _1442) * (_114 - _1442)));
    _1449 = (_110 == 105);
    if (_1449) {
      _1457 = 1.0f;
      _1461 = select((_110 == 65), 0.0f, _1457);
    } else {
      if (!_425) {
        _1457 = select((_110 == 107), 1.0f, ((_1448 + _1440) - (_1448 * _1440)));
        _1461 = select((_110 == 65), 0.0f, _1457);
      } else {
        _1461 = 0.0f;
      }
    }
    _1463 = _lightingParams.y;
    _1467 = saturate(_114 * 0.0625f);  // [sem: expr_sat]
    // [sem: expr_sat]
    _1471 = saturate(1.0f - (select((_1463 == 0.0f), 0.0f, _1461) * _1467)) * saturate(sqrt((_1385 * _1385) + (_1384 * _1384)));
    bool __defer_1460_1479 = false;
    if ((uint)_110 > (uint)51) {
      if (((uint)_110 < (uint)68) && (_999 || _1001)) {
        __defer_1460_1479 = true;
      } else {
        _1482 = _1323;
      }
    } else {
      if (_999) {
        __defer_1460_1479 = true;
      } else {
        _1482 = _1323;
      }
    }
    if (__defer_1460_1479) {
      _1482 = max(0.9f, _1323);
    }
    _1483 = _1482 * _1482;
    _1484 = _1483 * _1483;
    _1497 = (((_1484 * _974) - _974) * _974) + 1.0f;
    _1498 = (((_1484 * _998) - _998) * _998) + 1.0f;
    _1499 = (((_1484 * _950) - _950) * _950) + 1.0f;
    _1500 = (((_1484 * _926) - _926) * _926) + 1.0f;
    _1517 = select(_304, 1.0f, saturate((_1484 / (_1497 * _1497)) * _974));
    _1518 = select(_304, 1.0f, saturate((_1484 / (_1498 * _1498)) * _998));
    _1519 = select(_304, 1.0f, saturate((_1484 / (_1499 * _1499)) * _950));
    _1520 = select(_304, 1.0f, saturate((_1484 / (_1500 * _1500)) * _926));
    _1540 = (((((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1080, _1073, 0))).x) * saturate(_1030)) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_567, _1073, 0))).x) * saturate(_1028))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1080, _568, 0))).x) * saturate(_1032))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_567, _568, 0))).x) * saturate(_1034));
    _1556 = exp2(log2(saturate(max(((1.0f - _1323) * 0.75f), (1.0f - _468)))) * 0.1f);
    _1558 = (_1323 * _1323) + 1.001f;
    _1574 = select(_304, 1.0f, saturate((_1123 * _1123) * exp2(((((_1471 * 40.0f) * ((_1556 + _1558) / (_1558 - _1556))) + 1.0f) * 0.5f) * log2(saturate(_1323 * 1.5f)))));
    if (((uint)((int)(_110) + (int)(-12)) < (uint)9) || ((_110 == 40) || (_896 != 0))) {
      _1588 = ((saturate(_114 * 0.005f) * (_1574 + -1.0f)) + 1.0f);
      _1589 = false;
      _1590 = max(0.25f, _1540);
    } else {
      _1588 = _1574;
      _1589 = true;
      _1590 = _1540;
    }
    _1591 = _540 - _1382;
    _1592 = _541 - _1383;
    if (_691 || (_490 && _1589)) {
      _1605 = (31.0f - (saturate(sqrt((_1592 * _1592) + (_1591 * _1591)) * 200.0f) * 24.0f));
    } else {
      _1605 = 63.0f;
    }
    _1610 = (_1323 * 3.0f) * saturate(1.0f - (_1471 * 20.0f));
    if (_691) {
      _1614 = max(3.0f, _1610);
    } else {
      _1614 = _1610;
    }
    _1624 = _renderParams.z;
    if (_1624 > 0.0f) {
      _1631 = saturate((_1471 * 200.0f) + 0.125f);  // [sem: expr_sat]
    } else {
      _1631 = 0.0f;  // [sem: expr_sat]
    }
    _1632 = max(max(saturate(_1072), min(0.25f, saturate(max(0.0f, (1.0f / (max(_1614, ((_1590 * _1588) * _1605)) + 1.0f)))))), _1631);
    [branch]
    if (_425) {
      _1639 = _bufferSizeAndInvSize.x;
      _1640 = _bufferSizeAndInvSize.y;
      _1643 = (_1639 * ((_1382 * 0.5f) + _102)) + -0.5f;
      _1644 = (_1640 * (_103 - (_1383 * 0.5f))) + -0.5f;
      _1647 = (int)(floor(_1643));
      _1648 = (int)(floor(_1644));
      _1649 = (float)((int)(_1647));
      _1650 = (float)((int)(_1648));
      _1651 = _1643 - _1649;
      _1652 = _1644 - _1650;
      _1653 = 1.0f - _1651;
      _1654 = 1.0f - _1652;
      _1655 = _1654 * _1653;
      _1656 = _1654 * _1651;
      _1657 = _1653 * _1652;
      _1658 = _1652 * _1651;
      [branch]
      if (_304) {
        _1661 = _bufferSizeAndInvSize.w;
        _1664 = _bufferSizeAndInvSize.z;
        // [sem: _3__36__0__0__g_stencilPrev_gather]
        _1680 = __3__36__0__0__g_stencilPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(((_1649 + 0.5f) * _1664), ((_1650 + 0.5f) * _1661)));
        _1687 = mad(_1680.w, 16777216, mad(_1680.z, 65536, mad(_1680.y, 256, _1680.x)));
        // [sem: expr_sat]
        _1716 = saturate(((float)((bool)(((uint)(_1687 & 24) > (uint)23) && ((_1687 & 127) != 24)))) * saturate((_1517 * _892) * _1657));
        // [sem: expr_sat]
        _1717 = saturate(((float)((bool)(((uint)(_1687 & 6144) > (uint)5888) && ((_1687 & 32512) != 6144)))) * saturate((_1518 * _893) * _1658));
        // [sem: expr_sat]
        _1718 = saturate(((float)((bool)(((uint)(_1687 & 1572864) > (uint)1507328) && ((_1687 & 8323072) != 1572864)))) * saturate((_1519 * _894) * _1656));
        // [sem: expr_sat]
        _1719 = saturate(((float)((bool)(((uint)(_1687 & 402653184) > (uint)385875968) && ((_1687 & 2130706432) != 402653184)))) * saturate((_1520 * _895) * _1655));
        _1744 = max(saturate(min(max(((_457 / (((_114 * _114) * 0.005f) + 1.0f)) + (_1471 * 500.0f)), 0.03125f), 0.5f) + _1632), saturate(1.0f - dot(float4(_1716, _1717, _1718, _1719), float4(1.0f, 1.0f, 1.0f, 1.0f))));
        _1745 = _1647;
        _1746 = _1648;
        _1747 = _1716;  // [sem: expr_sat]
        _1748 = _1717;  // [sem: expr_sat]
        _1749 = _1718;  // [sem: expr_sat]
        _1750 = _1719;  // [sem: expr_sat]
      } else {
        _1744 = (saturate((sqrt((_1383 * _1383) + (_1382 * _1382)) * 50.0f) + 0.125f) * 0.875f);
        _1745 = _1647;
        _1746 = _1648;
        _1747 = _1657;  // [sem: expr_sat]
        _1748 = _1658;  // [sem: expr_sat]
        _1749 = _1656;  // [sem: expr_sat]
        _1750 = _1655;  // [sem: expr_sat]
      }
    } else {
      _1744 = _1632;
      _1745 = _567;
      _1746 = _568;
      _1747 = saturate(_1517 * _1028);  // [sem: expr_sat]
      _1748 = saturate(_1518 * _1030);  // [sem: expr_sat]
      _1749 = saturate(_1519 * _1032);  // [sem: expr_sat]
      _1750 = saturate(_1520 * _1034);  // [sem: expr_sat]
    }
    _1751 = (uint)((uint)(_1746)) + (uint)(1);
    _1753 = __3__36__0__0__g_specularResultPrev.Load(int3(_1745, _1751, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _1766 = (uint)((uint)(_1745)) + (uint)(1);
    _1767 = __3__36__0__0__g_specularResultPrev.Load(int3(_1766, _1751, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _1784 = __3__36__0__0__g_specularResultPrev.Load(int3(_1766, _1746, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _1801 = __3__36__0__0__g_specularResultPrev.Load(int3(_1745, _1746, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _1830 = 1.0f / max(((_1467 * 0.000999f) + 1e-06f), dot(float4(_1747, _1748, _1749, _1750), float4(1.0f, 1.0f, 1.0f, 1.0f)));
    _1832 = -0.0f - (min(0.0f, (-0.0f - ((((float(_1753.x) * _1747) + (float(_1767.x) * _1748)) + (float(_1784.x) * _1749)) + (float(_1801.x) * _1750)))) * _1830);
    _1834 = -0.0f - (min(0.0f, (-0.0f - ((((float(_1753.y) * _1747) + (float(_1767.y) * _1748)) + (float(_1784.y) * _1749)) + (float(_1801.y) * _1750)))) * _1830);
    _1836 = -0.0f - (min(0.0f, (-0.0f - ((((float(_1753.z) * _1747) + (float(_1767.z) * _1748)) + (float(_1784.z) * _1749)) + (float(_1801.z) * _1750)))) * _1830);
    _1837 = _1830 * min(0.0f, (-0.0f - ((((float(_1753.w) * _1747) + (float(_1767.w) * _1748)) + (float(_1784.w) * _1749)) + (float(_1801.w) * _1750))));
    _1846 = max(_1744, select(_691, 0.0f, (saturate(max(0.0f, saturate(((1.0f - _1296) - _1302) * 2.0f))) * 0.25f)));
    if (_1392 == 0.0f) {
      _1849 = dot(float3(_1832, _1834, _1836), float3(0.212671f, 0.71516f, 0.072169f));
      _1850 = dot(float3(_1397, _1398, _1399), float3(0.212671f, 0.71516f, 0.072169f));
      _1852 = 1.0f / max(1e-06f, _1850);
      _1859 = ((min(_1849, _1127.z) / max(1e-09f, _1849)) * _1132) + saturate(1.0f - _1132);
      _1891 = max(max(max(_1846, ((_1132 * 0.5f) * saturate((((_1322 * 1000.0f) * _1471) * ((float(1.0h / ((half)(8.0h - ((half)(_452 * 7.0h))))) * _1127.z) - _1849)) / max(1e-06f, _1127.z)))), (saturate(((_1849 - _1850) * _1471) * _1852) * 0.875f)), (saturate((_1849 - (_1850 * 4.0f)) * _1852) * 0.25f));
      _1892 = (_1859 * _1832);
      _1893 = (_1859 * _1834);
      _1894 = (_1859 * _1836);
    } else {
      _1891 = _1846;
      _1892 = _1832;
      _1893 = _1834;
      _1894 = _1836;
    }
    _1897 = _temporalReprojectionParams.w;
    _1899 = _environmentLightingHistory[1].w;
    _1902 = saturate(max(min(0.875f, _1891), (_1899 + _1897)));  // [sem: expr_sat]
    _1903 = _1892 * _1200;
    _1904 = _1893 * _1200;
    _1905 = _1894 * _1200;
    _1918 = ((max(0.001f, _1302) + _1837) * _1902) - _1837;
    _1928 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_1902 * (_1397 - _1903)) + _1903))));
    _1929 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_1902 * (_1398 - _1904)) + _1904))));
    _1930 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_1902 * (_1399 - _1905)) + _1905))));
    __3__38__0__1__g_specularResultUAV[int2(_92, _94)] = float4((half)(half(_1928)), (half)(half(_1929)), (half)(half(_1930)), (half)(half(_1918)));
    __3__38__0__1__g_specularSampleCountUAV[int2(_92, _94)] = saturate((_1590 * 0.984375f) + 0.015625f);
    _1940 = select(_425, 0.0f, _1918);
    _1945 = float(half(lerp(_1940, 1.0f, _1322)));
    _1946 = (_200 == 64);
    _1948 = ((int)(uint)(_179)) ^ 1;
    if ((_1948 & ((int)(uint)(_1946))) == 0) {
      _1964 = saturate(exp2((_1945 * _1945) * (_114 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _1954 = _cavityParams.z;
      _1964 = select((_1954 > 0.0f), 0.0f, 1.0f);  // [sem: expr_sat]
    }
    _1966 = _cavityParams.x;
    _1967 = (_1966 == 0.0f);
    _1968 = select(_1967, 1.0f, _1964);
    if (_1946) {
      _1974 = (_1968 * _1292);
      _1975 = (_1968 * _1293);
      _1976 = (_1968 * _1294);
    } else {
      _1974 = _1292;
      _1975 = _1293;
      _1976 = _1294;
    }
    // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
    _1981 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _468), (1.0f - _1945)), 0.0f);
    _1992 = select((_1946 || _425), 1.0f, _1968) * _1199;
    if ((uint)_690 > (uint)15) {
      if ((_110 != 7) && (!((_110 == 6) || ((_200 == 106) || (((uint)((int)(_110) + (int)(-27)) < (uint)2) || ((_110 == 26) || (_425 || _1449))))))) {
        _2023 = exp2(log2(_1940) * (saturate(_114 * 0.03125f) + 1.0f));
        _2025 = _viewPos.x;
        _2026 = _viewPos.y;
        _2027 = _viewPos.z;
        _2032 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_102, _103), 0.0f);  // [sem: _3__36__0__0__g_puddleMask_sampleLod]
        bool __branch_chain_2017;
        if ((_110 == 15) || ((_200 == 12) || ((_108.x & 124) == 16))) {
          _2051 = false;
          _2052 = true;
          __branch_chain_2017 = true;
        } else {
          if (!((uint)_110 > (uint)10)) {
            _2051 = true;
            _2052 = _1449;
            __branch_chain_2017 = true;
          } else {
            if ((uint)_110 < (uint)20) {
              _2051 = false;
              _2052 = _1449;
              __branch_chain_2017 = true;
            } else {
              if (!(_110 == 97)) {
                _2051 = (_110 != 107);
                _2052 = _1449;
                __branch_chain_2017 = true;
              } else {
                _2249 = _1276;
                _2250 = _1322;
                _2251 = _1266;
                _2252 = _1267;
                _2253 = _1268;
                __branch_chain_2017 = false;
              }
            }
          }
        }
        if (__branch_chain_2017) {
          if (_2032.w < 1.0f) {
            _2056 = _weatherCheckFlag;
            if ((_2056 & 5) == 5) {
              if (_2032.y < 1.0f) {
                _2062 = (_110 == 36);
                if (!_2062) {
                  _2065 = _climateTextureSize.x;
                  _2066 = _climateTextureSize.y;
                  _2072 = _climateTextureOnePixelMeter.x;
                  _2073 = _climateTextureOnePixelMeter.y;
                  // [sem: _3__36__0__0__g_climateSandTex_sampleLod]
                  _2084 = __3__36__0__0__g_climateSandTex.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_2065) >> 1))) + ((_2025 + _419) / _2072)) / ((float)((int)(_2065)))), (1.0f - ((((float)((int)((int)(_2066) >> 1))) + ((_2027 + _421) / _2073)) / ((float)((int)(_2066)))))), 0.0f);
                  _2090 = _2084.x;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2091 = _2084.y;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2092 = _2084.z;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2093 = _2084.w;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                } else {
                  _2090 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2091 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2092 = 0.1f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2093 = 0.5f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                }
                _2095 = _paramGlobalSand.x;
                _2097 = _paramGlobalSand.y;
                _2100 = 1.0f - saturate(((_2026 + _420) - _2095) / _2097);
                if (!(_2100 <= 0.0f)) {
                  _2103 = saturate(_2023);  // [sem: _2023_sat]
                  _2116 = ((_2091 * 0.33951f) + (_2090 * 0.61312f)) + (_2092 * 0.04737f);
                  _2117 = ((_2091 * 0.91636f) + (_2090 * 0.0702f)) + (_2092 * 0.01345f);
                  _2118 = ((_2091 * 0.10958f) + (_2090 * 0.02062f)) + (_2092 * 0.8698f);
                  _2123 = select(_2052, 1.0f, ((float)((bool)(saturate(dot(float3(_458, _459, _460), float3(0.0f, 1.0f, 0.0f))) > 0.5f))));
                  _2125 = _enableSandAO;
                  bool __defer_2102_2158 = false;
                  if (_2125 == 1) {
                    _2128 = 1.0f - _2032.x;  // [sem: _3__36__0__0__g_puddleMask_sampleLod_derived]
                    if (_2062) {
                      _2159 = ((((_2128 * 10.0f) * _2093) * _2100) * _2103);
                      __defer_2102_2158 = true;
                    } else {
                      _2139 = saturate(_2093 + -0.5f);  // [sem: expr_sat]
                      _2162 = _2116;
                      _2163 = _2117;
                      _2164 = _2118;
                      // [sem: _2159_sat]
                      _2165 = ((((_2139 * 2.0f) * max((_2123 * _2032.x), min((_2103 * ((_2032.x * 7.0f) + 3.0f)), (_2139 * 40.0f)))) + (((_2128 * 10.0f) * _2103) * saturate((0.5f - _2093) * 2.0f))) * _2100);
                    }
                  } else {
                    _2157 = ((_2100 * _2093) * _2032.x) * _2123;
                    if (_2062) {
                      _2159 = _2157;
                      __defer_2102_2158 = true;
                    } else {
                      _2162 = _2116;
                      _2163 = _2117;
                      _2164 = _2118;
                      _2165 = _2157;  // [sem: _2159_sat]
                    }
                  }
                  if (__defer_2102_2158) {
                    _2162 = _2116;
                    _2163 = _2117;
                    _2164 = _2118;
                    _2165 = saturate(_2159);  // [sem: _2159_sat]
                  }
                } else {
                  _2162 = 0.0f;
                  _2163 = 0.0f;
                  _2164 = 0.0f;
                  _2165 = 0.0f;  // [sem: _2159_sat]
                }
                _2169 = ((1.0f - _2032.w) * (1.0f - _2032.y)) * _2165;
                _2170 = (_2169 > 0.0001f);
                if (_2170) {
                  if (_2052) {
                    _2173 = saturate(_2169);  // [sem: _2169_sat]
                    _2200 = (((sqrt(_2162 * _1266) - _1266) * _2173) + _1266);
                    _2201 = (((sqrt(_2163 * _1267) - _1267) * _2173) + _1267);
                    _2202 = (((sqrt(_2164 * _1268) - _1268) * _2173) + _1268);
                  } else {
                    _2200 = ((_2169 * (_2162 - _1266)) + _1266);
                    _2201 = ((_2169 * (_2163 - _1267)) + _1267);
                    _2202 = ((_2169 * (_2164 - _1268)) + _1268);
                  }
                } else {
                  _2200 = _1266;
                  _2201 = _1267;
                  _2202 = _1268;
                }
                if (_2062 && _2170) {
                  if (_2052) {
                    _2217 = (((sqrt(_1322 * 0.25f) - _1322) * saturate(_2169)) + _1322);
                    _2218 = _2200;
                    _2219 = _2201;
                    _2220 = _2202;
                  } else {
                    _2217 = ((_2169 * (0.25f - _1322)) + _1322);
                    _2218 = _2200;
                    _2219 = _2201;
                    _2220 = _2202;
                  }
                } else {
                  _2217 = _1322;
                  _2218 = _2200;
                  _2219 = _2201;
                  _2220 = _2202;
                }
              } else {
                _2217 = _1322;
                _2218 = _1266;
                _2219 = _1267;
                _2220 = _1268;
              }
              _2221 = saturate(_2218);  // [sem: _2218_sat]
              _2222 = saturate(_2219);  // [sem: _2219_sat]
              _2223 = saturate(_2220);  // [sem: _2220_sat]
              _2228 = (_2217 * (1.0f - _2023)) + _2023;
              _2231 = ((_2217 - _2228) * _2032.y) + _2228;
              _2238 = (((_2023 * _2023) * _2032.z) * ((float)((bool)(_2051)))) * saturate(dot(float3(_458, _459, _460), float3(0.0f, 1.0f, 0.0f)));
              _2239 = _2238 * -0.5f;
              _2249 = (_1276 - (_2023 * _1276));
              _2250 = (_2231 - (_2238 * _2231));
              _2251 = ((_2239 * _2221) + _2221);
              _2252 = ((_2239 * _2222) + _2222);
              _2253 = ((_2239 * _2223) + _2223);
            } else {
              _2249 = _1276;
              _2250 = _1322;
              _2251 = _1266;
              _2252 = _1267;
              _2253 = _1268;
            }
          } else {
            _2249 = _1276;
            _2250 = _1322;
            _2251 = _1266;
            _2252 = _1267;
            _2253 = _1268;
          }
        }
        _2260 = (half)(half(_2249));
        _2261 = (half)(half(_2250));
        _2262 = (half)(half(_2251));
        _2263 = (half)(half(_2252));
        _2264 = (half)(half(_2253));
        _2265 = _2023;
      } else {
        _2260 = _451;
        _2261 = _452;
        _2262 = _454;
        _2263 = _455;
        _2264 = _456;
        _2265 = _1940;
      }
    } else {
      _2260 = _451;
      _2261 = _452;
      _2262 = _454;
      _2263 = _455;
      _2264 = _456;
      _2265 = _1940;
    }
    _2267 = __3__36__0__0__g_sceneShadowColor.Load(int3(_92, _94, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    [branch]
    if (_425) {
      _2273 = __3__36__0__0__g_sceneNormal.Load(int3(_92, _94, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      _2289 = min(1.0f, ((((float)((uint)((uint)(_2273.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _2290 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2273.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _2291 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2273.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _2293 = rsqrt(dot(float3(_2289, _2290, _2291), float3(_2289, _2290, _2291)));  // [sem: invLength]
      _2301 = (half)(half(_2293 * _2289));
      _2302 = (half)(half(_2293 * _2290));
      _2303 = (half)(half(_2293 * _2291));
    } else {
      _2301 = _276;
      _2302 = _277;
      _2303 = _278;
    }
    _2305 = _sunDirection.y;
    _2306 = (_2305 > 0.0f);
    bool __branch_chain_2300;
    if (_2306) {
      __branch_chain_2300 = true;
    } else {
      _2309 = _moonDirection.y;
      if (_2305 > _2309) {
        __branch_chain_2300 = true;
      } else {
        __branch_chain_2300 = false;
      }
    }
    if (__branch_chain_2300) {
      _2312 = _sunDirection.x;
      _2313 = _sunDirection.z;
      _2318 = _2312;
      _2319 = _2305;
      _2320 = _2313;
    } else {
      _2315 = _moonDirection.x;
      _2316 = _moonDirection.z;
      _2318 = _2315;
      _2319 = _2309;
      _2320 = _2316;
    }
    bool __defer_2317_2325 = false;
    if (_2306) {
      __defer_2317_2325 = true;
    } else {
      _2323 = _moonDirection.y;
      if (_2305 > _2323) {
        __defer_2317_2325 = true;
      } else {
        _2361 = _precomputedAmbient7.w;
        _2363 = _underwaterLightExtinction;
        if (!(_2363 == 0.0f)) {
          _2367 = _atmosphereSeaBaseline;
          _2369 = _viewPos.y;
          _2370 = _underwaterExtinctionStartDepth;
          _2373 = _underwaterExtinctionEndDepth;
          _2378 = saturate(((_2367 - _2370) - _2369) / (_2373 - _2370));  // [sem: expr_sat]
        } else {
          _2378 = 0.0f;  // [sem: expr_sat]
        }
        _2380 = _underwatertExtinctionScale.x;
        _2385 = _exposure0.x;
        _2387 = _inverseExposureBoostMax;
        _2393 = _moonDirection.x;
        _2394 = _moonDirection.z;
        _2395 = _sunDirection.x;
        _2396 = _sunDirection.z;
        _2402 = ((exp2(((-0.0f - ((_2363 * _2378) * _2380)) / min(_2387, max(1.0f, _2385))) * 1.442695f) * _2361) * (0.5f - (dot(float3(_2395, _2305, _2396), float3(_2393, _2323, _2394)) * 0.5f)));
      }
    }
    if (__defer_2317_2325) {
      _2327 = _precomputedAmbient7.y;
      _2329 = _underwaterLightExtinction;
      if (!(_2329 == 0.0f)) {
        _2333 = _atmosphereSeaBaseline;
        _2335 = _viewPos.y;
        _2336 = _underwaterExtinctionStartDepth;
        _2339 = _underwaterExtinctionEndDepth;
        _2344 = saturate(((_2333 - _2336) - _2335) / (_2339 - _2336));  // [sem: expr_sat]
      } else {
        _2344 = 0.0f;  // [sem: expr_sat]
      }
      _2346 = _underwatertExtinctionScale.x;
      _2351 = _exposure0.x;
      _2353 = _inverseExposureBoostMax;
      _2402 = (exp2(((-0.0f - ((_2329 * _2344) * _2346)) / min(_2353, max(1.0f, _2351))) * 1.442695f) * _2327);
    }
    _2404 = _earthRadius;
    _2406 = _viewPos.x;
    _2407 = _viewPos.y;
    _2408 = _viewPos.z;
    _2409 = _2406 + _419;
    _2411 = (_2404 + _420) + _2407;
    _2412 = _2408 + _421;
    _2418 = sqrt(((_2409 * _2409) + (_2411 * _2411)) + (_2412 * _2412));
    _2423 = dot(float3((_2409 / _2418), (_2411 / _2418), (_2412 / _2418)), float3(_2318, _2319, _2320));
    _2425 = _atmosphereThickness;
    _2429 = min(max(((_2418 - _2404) / _2425), 16.0f), (_2425 + -16.0f));
    _2437 = max(_2429, 0.0f);
    _2444 = (-0.0f - sqrt((_2437 + (_2404 * 2.0f)) * _2437)) / (_2437 + _2404);
    if (_2423 > _2444) {
      _2467 = ((exp2(log2(saturate((_2423 - _2444) / (1.0f - _2444))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _2467 = ((exp2(log2(saturate((_2444 - _2423) / (_2444 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
    _2471 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_2429 + -16.0f) / (_2425 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _2467), 0.0f);
    _2475 = _rayleighScatteringColor;
    _2488 = _mieAerosolDensity;
    _2489 = _mieAerosolAbsorption;
    _2493 = ((_2471.y * 2e-05f) * _2488) * (_2489 + 1.0f);
    _2495 = _ozoneRatio;
    _2511 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_2475)) >> 16) & 255)))) * 1.9607843e-07f) + (_2495 * 2.0556001e-06f)) * _2471.x) + _2493) * -1.442695f);
    _2512 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_2475)) >> 8) & 255)))) * 1.9607843e-07f) + (_2495 * 4.9788005e-06f)) * _2471.x) + _2493) * -1.442695f);
    _2513 = exp2(((((_2495 * 2.1360002e-07f) + (((float)((uint)((uint)(_2475 & 255)))) * 1.9607843e-07f)) * _2471.x) + _2493) * -1.442695f);
    _2529 = sqrt(_1327);
    _2531 = _cloudAltitude;
    _2537 = (_2531 - (max(((_2529 * _2529) + -400000.0f), 0.0f) * 1e-06f)) - _2407;
    _2545 = _cloudThickness;
    _2549 = (_2545 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_2319 > 0.0f))) - (int)((int)(uint)((int)(_2319 < 0.0f)))))) * 0.5f))) + _2537;
    if (_420 < _2537) {
      _2552 = dot(float3(0.0f, 1.0f, 0.0f), float3(_2318, _2319, _2320));
      _2558 = select((abs(_2552) < 1e-08f), 1e+08f, ((_2549 - dot(float3(0.0f, 1.0f, 0.0f), float3(_419, _420, _421))) / _2552));
      _2564 = ((_2558 * _2318) + _419);
      _2565 = _2549;
      _2566 = ((_2558 * _2320) + _421);
    } else {
      _2564 = _419;
      _2565 = _420;
      _2566 = _421;
    }
    _2577 = _cloudScatteringCoefficient;
    _2578 = _distanceScale;
    _2586 = saturate(abs(_2319) * 4.0f);  // [sem: expr_sat]
    _2588 = (_2586 * _2586) * exp2(((_2578 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_2564 * 5e-05f) + 0.5f), ((_2565 - _2537) / _2545), ((_2566 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_2577 / _2578));
    _2595 = ((1.0f - _2588) * saturate(((_420 - _2545) - _2537) * 0.1f)) + _2588;
    _2596 = _2595 * (((_2512 * 0.33951f) + (_2511 * 0.61312f)) + (_2513 * 0.04737f));
    _2597 = _2595 * (((_2512 * 0.91636f) + (_2511 * 0.0702f)) + (_2513 * 0.01345f));
    _2598 = _2595 * (((_2512 * 0.10958f) + (_2511 * 0.02062f)) + (_2513 * 0.8698f));
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The direct beam's atmospheric transmittance is converted to working space on the three
    //              lines above, and the game converts the result a second time here. The conversion's rows
    //              sum to one, so applying it twice keeps the overall brightness and only pulls the colour
    //              toward grey, which strips the warmth the transmittance itself carries. On uses the single
    //              conversion and keeps every other factor, including the cloud blend already folded into
    //              the inputs and the trailing sun/moon scalar, so low-sun light keeps the colour of the sky
    //              it arrives through. Off is the exact vanilla expression.
    _2614 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_2596 * _2402)
                : ((((_2596 * 0.61312f) + (_2597 * 0.33951f)) + (_2598 * 0.04737f)) * _2402);
    _2615 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_2597 * _2402)
                : ((((_2596 * 0.0702f) + (_2597 * 0.91636f)) + (_2598 * 0.01345f)) * _2402);
    _2616 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_2598 * _2402)
                : ((((_2596 * 0.02062f) + (_2597 * 0.10958f)) + (_2598 * 0.8698f)) * _2402);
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
          float3(_2614, _2615, _2616), DawnDuskFactor(_sunDirection.y));
      _2614 = _rndx_dd_direct.x;
      _2615 = _rndx_dd_direct.y;
      _2616 = _rndx_dd_direct.z;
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
      bool _rndx_purkinje_is_moon = !_2306 && (_sunDirection.y <= _moonDirection.y);
      float3 _rndx_purkinje_light = ApplyPurkinjeShift(
          float3(_2614, _2615, _2616), _sunDirection.y, _rndx_purkinje_is_moon);
      _2614 = _rndx_purkinje_light.x;
      _2615 = _rndx_purkinje_light.y;
      _2616 = _rndx_purkinje_light.z;
    }
    // RenoDX: <<< [Patch: PurkinjeDirectLight]
    _2618 = _lightingParams.x;
    _2619 = float(_2267.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _2620 = float(_2267.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _2621 = float(_2267.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    if (!(_339) || !(((uint)_110 < (uint)20) || (_110 == 107))) {
      _2629 = (_110 == 20);
    } else {
      _2629 = true;
    }
    if (_110 == 19) {
      _2638 = true;
      _2641 = _2638;
      _2642 = (_110 == 106);
    } else {
      _2632 = (_110 == 107);
      if (!((_200 == 26) || (_1449 || (_110 == 28)))) {
        _2638 = _2632;
        _2641 = _2638;
        _2642 = (_110 == 106);
      } else {
        _2641 = _2632;
        _2642 = true;
      }
    }
    _2643 = float(_2301);
    _2644 = float(_2302);
    _2645 = float(_2303);
    if (_110 == 97) {
      _2656 = ((int)((uint)((uint)((int)(min16uint)((int)(((int)(((uint16_t)(__3__36__0__0__g_sceneDecalMask.Load(int3(_92, _94, 0)))).x)) & 2)))) >> 1) + (int)(97));
    } else {
      _2656 = _110;
    }
    _2659 = (_2656 == 40);
    _2663 = float(saturate(_198));
    _2664 = _2663 * _2663;
    _2665 = _2664 * _2664;
    _2666 = _2665 * _2665;
    _2668 = _bufferSizeAndInvSize.z;
    _2669 = _bufferSizeAndInvSize.w;
    _2677 = ((_2666 * _2666) * select(((_304 || (_2641 || _2642)) || _2659), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_2668 * _97), (_2669 * _98)), 0.0f))).y);
    _2682 = _2643 - (_2677 * _2643);
    _2683 = (_2677 * (1.0f - _2644)) + _2644;
    _2684 = _2645 - (_2677 * _2645);
    _2686 = rsqrt(dot(float3(_2682, _2683, _2684), float3(_2682, _2683, _2684)));  // [sem: invLength]
    _2687 = _2682 * _2686;
    _2688 = _2683 * _2686;
    _2689 = _2684 * _2686;
    bool __branch_chain_2655;
    if (_2306) {
      __branch_chain_2655 = true;
    } else {
      _2692 = _moonDirection.y;
      if (_2305 > _2692) {
        __branch_chain_2655 = true;
      } else {
        __branch_chain_2655 = false;
      }
    }
    if (__branch_chain_2655) {
      _2695 = _sunDirection.x;
      _2696 = _sunDirection.z;
      _2701 = _2695;
      _2702 = _2305;
      _2703 = _2696;
    } else {
      _2698 = _moonDirection.x;
      _2699 = _moonDirection.z;
      _2701 = _2698;
      _2702 = _2692;
      _2703 = _2699;
    }
    _2704 = _2614 * _2618;
    _2705 = _2615 * _2618;
    _2706 = _2616 * _2618;
    _2707 = _2701 - _461;
    _2708 = _2702 - _463;
    _2709 = _2703 - _465;
    _2711 = rsqrt(dot(float3(_2707, _2708, _2709), float3(_2707, _2708, _2709)));  // [sem: invLength]
    _2712 = _2711 * _2707;
    _2713 = _2711 * _2708;
    _2714 = _2711 * _2709;
    _2715 = dot(float3(_2643, _2644, _2645), float3(_2701, _2702, _2703));
    _2716 = dot(float3(_2687, _2688, _2689), float3(_2701, _2702, _2703));
    _2718 = saturate(dot(float3(_2687, _2688, _2689), float3(_462, _464, _466)));  // [sem: expr_sat]
    _2720 = saturate(dot(float3(_2687, _2688, _2689), float3(_2712, _2713, _2714)));  // [sem: expr_sat]
    _2723 = saturate(dot(float3(_2701, _2702, _2703), float3(_2712, _2713, _2714)));  // [sem: expr_sat]
    _2725 = float(max(0.010002136h, _2261));
    _2726 = saturate(_2715);  // [sem: _2715_sat]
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
    float _rndx_spec_rough = _2725;
    if (SPECULAR_AA > 0.0f) {
      _rndx_spec_rough = NDFFilterRoughnessCS(float3(_2687, _2688, _2689), _2725, SPECULAR_AA);
    }
    _2727 = _rndx_spec_rough * _rndx_spec_rough;
    // RenoDX: <<< [Patch: MaterialSpecularAA]
    _2728 = _2727 * _2727;
    _2729 = 1.0f - _2728;
    _2730 = 1.0f - _2723;
    _2731 = _2730 * _2730;
    _2734 = ((_2731 * _2731) * _2730) + _2723;
    _2735 = 1.0f - _2726;
    _2736 = _2735 * _2735;
    _2741 = 1.0f - _2718;
    _2742 = _2741 * _2741;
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
      float _eon_LdotV = dot(float3(_2701, _2702, _2703), float3(_462, _464, _466));
      _2770 = _2726 * EON_DiffuseScalar(_2726, _2718, _eon_LdotV, _2725);
    } else {
      _2770 = saturate((_2726 * 0.31830987f) * ((((((1.0f - ((_2736 * _2736) * (_2735 * 0.75f))) * (1.0f - ((_2742 * _2742) * (_2741 * 0.75f)))) - _2734) * saturate((_2729 * 2.2f) + -0.5f)) + _2734) + ((exp2(-0.0f - (max(((_2729 * 73.2f) + -21.2f), 8.9f) * sqrt(_2720))) * _2723) * ((((_2729 * 34.5f) + -59.0f) * _2729) + 24.5f))));
    }
    // RenoDX: <<< [Patch: MaterialDiffuseBRDF]
    _2771 = _2656 & 126;
    bool __branch_chain_2700;
    if ((_2656 == 98) || (_2771 == 96)) {
      _2782 = true;
      __branch_chain_2700 = true;
    } else {
      if ((uint)((int)(_2656) + (int)(-105)) < (uint)2) {
        _2782 = _178;
        __branch_chain_2700 = true;
      } else {
        if (!((uint)((int)(_2656) + (int)(-11)) < (uint)9)) {
          _2782 = false;
          __branch_chain_2700 = true;
        } else {
          __branch_chain_2700 = false;
        }
      }
    }
    if (__branch_chain_2700) {
      if ((_2656 == 65) || ((_2656 == 107) || _2782)) {
        _2790 = 0.0f;
      } else {
        _2790 = float(_2260);
      }
    } else {
      _2790 = 0.0f;
    }
    _2791 = (_2656 == 52);
    _2792 = float(_2262);
    _2793 = float(_2263);
    _2794 = float(_2264);
    if (_2791) {
      _2801 = saturate(((_2793 + _2792) + _2794) * 1.2f);  // [sem: expr_sat]
    } else {
      _2801 = 1.0f;  // [sem: expr_sat]
    }
    _2807 = (0.7f / min(max(max(max(_2792, _2793), _2794), 0.01f), 0.7f)) * _2801;
    _2817 = (((_2807 * _2792) + -0.04f) * _2790) + 0.04f;
    _2818 = (((_2807 * _2793) + -0.04f) * _2790) + 0.04f;
    _2819 = (((_2807 * _2794) + -0.04f) * _2790) + 0.04f;
    _2820 = float(_2261);
    _2821 = (_2771 == 64);
    _2824 = ((((int)(uint)(_2821)) & _1948) == 0);
    if (_2824) {
      _2836 = saturate(exp2((_2820 * _2820) * (_114 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _2826 = _cavityParams.z;
      _2836 = select((_2826 > 0.0f), 0.0f, 1.0f);  // [sem: expr_sat]
    }
    _2837 = select(_1967, 1.0f, _2836);
    if (_2821) {
      _2843 = (_2837 * _2817);
      _2844 = (_2837 * _2818);
      _2845 = (_2837 * _2819);
    } else {
      _2843 = _2817;
      _2844 = _2818;
      _2845 = _2819;
    }
    _2848 = saturate(1.0f - saturate(dot(float3(_462, _464, _466), float3(_2712, _2713, _2714))));  // [sem: expr_sat]
    _2849 = _2848 * _2848;
    _2851 = (_2849 * _2849) * _2848;
    _2854 = _2851 * saturate(_2844 * 50.0f);
    _2855 = 1.0f - _2851;
    if (!_304) {
      _2863 = saturate(_2716);  // [sem: _2716_sat]
      _2864 = 1.0f - _2727;
      _2876 = (((_2728 * _2720) - _2720) * _2720) + 1.0f;
      _2880 = (_2728 / ((_2876 * _2876) * 3.1415927f)) * (0.5f / ((((_2864 * _2718) + _2727) * _2716) + (((_2864 * _2716) + _2727) * _2718)));
      _2894 = ((_2863 * _2619) * max((_2880 * ((_2855 * _2843) + _2854)), 0.0f));
      _2895 = ((_2863 * _2620) * max((_2880 * ((_2855 * _2844) + _2854)), 0.0f));
      _2896 = ((_2863 * _2621) * max((_2880 * ((_2855 * _2845) + _2854)), 0.0f));
    } else {
      _2894 = 0.0f;
      _2895 = 0.0f;
      _2896 = 0.0f;
    }
    // RenoDX: >>> [Patch: MaterialDiffraction] [Version: 1.16.00]
    // Description: Adds a wavelength-dependent tint and speckle to specular highlights on
    //              materials with a metal/specular weight, approximating the iridescence of
    //              finely structured surfaces that a single-lobe GGX cannot produce; the effect
    //              is blended by the material weight so dielectrics are unaffected. Gated by
    //              DIFFRACTION; at 0 the branch does not execute and the specular RGB is
    //              untouched.
    if (DIFFRACTION > 0.0f && _2790 > 0.0f) {
      float3 _rndx_dShift = DiffractionShiftAndSpeckleCS(
          _2720, _2718, _rndx_spec_rough,
          float2(_102, _103), _114,
          float3(_2712, _2713, _2714),
          float3(_2687, _2688, _2689),
          float3(_2792, _2793, _2794));
      float3 _rndx_dMod = lerp(1.0f, _rndx_dShift, DIFFRACTION * _2790);
      _2894 *= _rndx_dMod.x;
      _2895 *= _rndx_dMod.y;
      _2896 *= _rndx_dMod.z;
    }
    // RenoDX: <<< [Patch: MaterialDiffraction]
    // RenoDX: >>> [Patch: MaterialSmoothTerminator] [Version: 1.16.00]
    // Description: Softens the geometric shadow terminator after this branch has resolved its diffuse
    //              scalar and specular RGB. The factor is derived from the matched N.L, V.H, and N.H
    //              roles and multiplies all four resolved outputs at their shared post-branch boundary.
    //              The entire mutation is inside the SMOOTH_TERMINATOR gate; at 0 no output is written.
    if (SMOOTH_TERMINATOR > 0.0f) {
      float _rndx_c2 = CallistoSmoothTerminator(_2726, _2723, _2720, SMOOTH_TERMINATOR, 0.5f);
      _2770 *= _rndx_c2;
      _2894 *= _rndx_c2;
      _2895 *= _rndx_c2;
      _2896 *= _rndx_c2;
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
          float3(_2701, _2702, _2703),
          float3(_2643, _2644, _2645),
          _2715,
          float3(_2792, _2793, _2794),
          float3(_2619, _2620, _2621),
          float3(_2704, _2705, _2706),
          FOLIAGE_TRANSMISSION_THICKNESS);

      _rndx_foliageTransR = _rndx_ftResult.transmission.x;
      _rndx_foliageTransG = _rndx_ftResult.transmission.y;
      _rndx_foliageTransB = _rndx_ftResult.transmission.z;

      if (_rndx_ftResult.diffuseScale > 0.0f) {
        _2770 *= _rndx_ftResult.diffuseScale;
      } else {
        float _rndx_wrap = 0.25f * (1.0f - FOLIAGE_TRANSMISSION_THICKNESS);
        _2770 = max(0.0f, (_2715 + _rndx_wrap) / (1.0f + _rndx_wrap)) * 0.31830987334251404f * 0.75f;
      }
    }
    // RenoDX: <<< [Patch: FoliageTransmission]
    if (_2629 || (_2771 == 6)) {
      _2905 = ((max(0.0f, (0.3f - _2715)) * 0.23190688f) + _2770);
    } else {
      _2905 = _2770;
    }
    if (_2659) {
      _2912 = max(0.0f, (0.3f - _2715)) * 0.23190688f;
      _2920 = ((_2912 + _2905) * _2619);
      _2921 = ((_2912 + _2905) * _2620);
      _2922 = ((_2912 + _2905) * _2621);
    } else {
      _2920 = (_2619 * _2905);
      _2921 = (_2620 * _2905);
      _2922 = (_2621 * _2905);
    }
    _2926 = (_2920 * _2704) + (_1257 * _1199);
    _2927 = (_2921 * _2705) + (_1258 * _1199);
    _2928 = (_2922 * _2706) + (_1259 * _1199);
    // RenoDX: >>> [Patch: FoliageTransmission] [Version: 1.16.00]
    // Description: Adds the gated foliage transmission accumulated above to the three clean-decompile direct-diffuse outputs after all native component equations have completed. With the feature disabled the accumulators are zero, so this insertion is exactly neutral.
    _2926 += _rndx_foliageTransR;
    _2927 += _rndx_foliageTransG;
    _2928 += _rndx_foliageTransB;
    // RenoDX: <<< [Patch: FoliageTransmission]
    _2930 = _frameNumber.x;
    _2931 = (uint)((uint)(_2930)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_2931)) + (uint)((uint)(_92)))) | (int)((int)((uint)((uint)(_2931)) + (uint)((uint)(_94))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_92) >> 5), ((int)(_94) >> 5))] = float4((half)(half(_2926)), (half)(half(_2927)), (half)(half(_2928)), 1.0f);
    }
    _2946 = ((uint)(_2656 & 24) > (uint)23);
    if (_2824) {
      _2963 = saturate(exp2((_2820 * _2820) * (_114 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _2953 = _cavityParams.z;
      _2963 = select((_2953 > 0.0f), select(_179, 0.0f, _453), 1.0f);  // [sem: expr_sat]
    }
    _2965 = _cavityParams.x;
    _2970 = _underwaterLightExtinction;
    if (!(_2970 == 0.0f)) {
      _2974 = _atmosphereSeaBaseline;
      _2976 = _viewPos.y;
      _2977 = _underwaterExtinctionStartDepth;
      _2980 = _underwaterExtinctionEndDepth;
      _2986 = (-0.0f - saturate(((_2974 - _2977) - _2976) / (_2980 - _2977)));
    } else {
      _2986 = -0.0f;
    }
    _2988 = _underwatertExtinctionScale.x;
    _2992 = _exposure0.x;
    _2994 = _inverseExposureBoostMax;
    _2998 = exp2((((_2986 * _2970) * _2988) / min(_2994, max(1.0f, _2992))) * 1.442695f);
    _3014 = select(_2821, 1.0f, (select((_2965 == 0.0f), 1.0f, _2963) * select((_178 && _2946), (1.0f - _453), 1.0f)));
    _3018 = min(60000.0f, ((((((_1981.x * _1974) + _1981.y) * _1928) * _1992) - min(0.0f, (-0.0f - ((_2704 * _2894) * _2998)))) * _3014));
    _3019 = min(60000.0f, ((((((_1981.x * _1975) + _1981.y) * _1929) * _1992) - min(0.0f, (-0.0f - ((_2705 * _2895) * _2998)))) * _3014));
    _3020 = min(60000.0f, ((((((_1981.x * _1976) + _1981.y) * _1930) * _1992) - min(0.0f, (-0.0f - ((_2706 * _2896) * _2998)))) * _3014));
    _3022 = _renderParams.x;
    _3023 = 1.0f - _3022;
    _3033 = float(half((_3022 * _2792) + _3023));
    _3034 = float(half((_3022 * _2793) + _3023));
    _3035 = float(half((_3022 * _2794) + _3023));
    if (_2791) {
      _3042 = saturate(((_3033 + _3034) + _3035) * 1.2f);  // [sem: expr_sat]
    } else {
      _3042 = 1.0f;  // [sem: expr_sat]
    }
    _3043 = float(_2260);
    _3049 = (0.7f / min(max(max(max(_3033, _3034), _3035), 0.01f), 0.7f)) * _3042;
    _3056 = ((_3049 * _3033) + -0.04f) * _3043;
    _3057 = ((_3049 * _3034) + -0.04f) * _3043;
    _3058 = ((_3049 * _3035) + -0.04f) * _3043;
    _3059 = _3056 + 0.04f;
    _3060 = _3057 + 0.04f;
    _3061 = _3058 + 0.04f;
    _3065 = (_3059 * _1981.x) + _1981.y;
    _3066 = (_3060 * _1981.x) + _1981.y;
    _3067 = (_3061 * _1981.x) + _1981.y;
    _3069 = (1.0f - _1981.y) - _1981.x;
    _3076 = ((0.96f - _3056) * 0.04761905f) + _3059;
    _3077 = ((0.96f - _3057) * 0.04761905f) + _3060;
    _3078 = ((0.96f - _3058) * 0.04761905f) + _3061;
    _3095 = saturate(1.0f - _2265);  // [sem: expr_sat]
    _3096 = (((_3065 * _3076) / (1.0f - (_3076 * _3069))) * _3069) * _3095;
    _3097 = (((_3066 * _3077) / (1.0f - (_3077 * _3069))) * _3069) * _3095;
    _3098 = (((_3067 * _3078) / (1.0f - (_3078 * _3069))) * _3069) * _3095;
    _3109 = float(1.0h - _2260);
    _3119 = half(((_3033 * _3109) * saturate((1.0f - _3096) - _3065)) + _3096);
    _3120 = half(((_3034 * _3109) * saturate((1.0f - _3097) - _3066)) + _3097);
    _3121 = half(((_3035 * _3109) * saturate((1.0f - _3098) - _3067)) + _3098);
    _3126 = ((__3__36__0__0__g_caustic.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_102, _103), 0.0f)).x) * 0.31830987f;
    _3134 = _renderParams2.x;
    if (_2821 && (_3134 == 0.0f)) {
      _3148 = true;
      _3149 = (half)(exp2((half)((half)(log2(_3119)) * 0.5h)));
      _3150 = (half)(exp2((half)((half)(log2(_3120)) * 0.5h)));
      _3151 = (half)(exp2((half)((half)(log2(_3121)) * 0.5h)));
    } else {
      _3148 = false;
      _3149 = _3119;
      _3150 = _3120;
      _3151 = _3121;
    }
    _3152 = float(_3149);
    _3153 = float(_3150);
    _3154 = float(_3151);
    _3155 = _3152 * ((_3126 * _2614) + _2926);
    _3156 = _3153 * ((_3126 * _2615) + _2927);
    _3157 = _3154 * ((_3126 * _2616) + _2928);
    _3167 = (_3155 * select(_3148, _3152, 1.0f)) + (_3018 * _3043);
    _3168 = (_3156 * select(_3148, _3153, 1.0f)) + (_3019 * _3043);
    _3169 = (_3157 * select(_3148, _3154, 1.0f)) + (_3020 * _3043);
    if (!(((_122 || _124) || _126) || _128)) {
      _3171 = QuadReadLaneAt(_3167, 0);
      _3172 = QuadReadLaneAt(_3168, 0);
      _3173 = QuadReadLaneAt(_3169, 0);
      _3174 = QuadReadLaneAt(_3167, 1);
      _3175 = QuadReadLaneAt(_3168, 1);
      _3176 = QuadReadLaneAt(_3169, 1);
      _3180 = QuadReadLaneAt(_3167, 2);
      _3181 = QuadReadLaneAt(_3168, 2);
      _3182 = QuadReadLaneAt(_3169, 2);
      _3186 = QuadReadLaneAt(_3167, 3);
      _3187 = QuadReadLaneAt(_3168, 3);
      _3188 = QuadReadLaneAt(_3169, 3);
      _3196 = ((((_3174 + _3171) + _3180) + _3186) * 0.25f);
      _3197 = ((((_3175 + _3172) + _3181) + _3187) * 0.25f);
      _3198 = ((((_3176 + _3173) + _3182) + _3188) * 0.25f);
    } else {
      _3196 = _3167;
      _3197 = _3168;
      _3198 = _3169;
    }
    [branch]
    if ((((int)(_92) | (int)(_94)) & 1) == 0) {
      _3203 = dot(float3(_3196, _3197, _3198), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_92) >> 1), ((int)(_94) >> 1))] = float4(min(60000.0f, _3196), min(60000.0f, _3197), min(60000.0f, _3198), min(60000.0f, select((_1062 != 0), (-0.0f - _3203), _3203)));
    }
    if (_2946) {
      _3224 = ((_2260 == 0.0h) && (((_3149 < 0.010002136h) && (_3150 < 0.010002136h)) && (_3151 < 0.010002136h)));
    } else {
      _3224 = false;
    }
    _3225 = (_2656 == 96);
    bool __defer_3223_3233 = false;
    if ((_2946 || (_3225 || _2821)) || ((!(_2946 || (_3225 || _2821))) && ((_114 <= 10.0f) && ((uint)((int)(_2656) + (int)(-97)) < (uint)2)))) {
      __defer_3223_3233 = true;
    } else {
      _3265 = (_3155 + _3018);
      _3266 = (_3156 + _3019);
      _3267 = (_3157 + _3020);
    }
    if (__defer_3223_3233) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_92, _94)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3018)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3019)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3020)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _1940)))))));
      _3252 = _enableSpecularBlur;
      if (_3225 || (_2821 || (_3252 != 0))) {
        _3265 = (_3155 + _3018);
        _3266 = (_3156 + _3019);
        _3267 = (_3157 + _3020);
      } else {
        _3265 = _3155;
        _3266 = _3156;
        _3267 = _3157;
      }
    }
    _3268 = min(60000.0f, _3265);
    _3269 = min(60000.0f, _3266);
    _3270 = min(60000.0f, _3267);
    if (!_119) {
      [branch]
      if (_3224) {
        _3275 = __3__38__0__1__g_sceneColorUAV[int2(_92, _94)].x;
        _3276 = __3__38__0__1__g_sceneColorUAV[int2(_92, _94)].y;
        _3277 = __3__38__0__1__g_sceneColorUAV[int2(_92, _94)].z;
        _3282 = (_3275 + _3268);
        _3283 = (_3276 + _3269);
        _3284 = (_3277 + _3270);
      } else {
        _3282 = _3268;
        _3283 = _3269;
        _3284 = _3270;
      }
      _3286 = _renderParams.y;
      if (!(_3286 == 0.0f)) {
        _3290 = _exposure3.w;
        _3293 = dot(float3(_3282, _3283, _3284), float3(0.212671f, 0.71516f, 0.072169f));
        _3294 = min((max(0.01f, _3290) * 4096.0f), _3293);
        _3298 = max(1e-09f, _3293);
        _3303 = ((_3294 * _3282) / _3298);
        _3304 = ((_3294 * _3283) / _3298);
        _3305 = ((_3294 * _3284) / _3298);
      } else {
        _3303 = _3282;
        _3304 = _3283;
        _3305 = _3284;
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
        _3303 *= _rndx_ao;
        _3304 *= _rndx_ao;
        _3305 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_92, _94)] = float4(_3303, _3304, _3305, 1.0f);
    }
  }
}
