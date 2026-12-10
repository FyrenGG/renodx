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
  bool _372;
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
  float _1160;
  float _1245;
  float _1246;
  float _1247;
  float _1248;
  float _1253;
  float _1279;
  half _1305;
  bool _1320;
  half _1327;
  float _1345;
  float _1446;
  float _1463;
  float _1467;
  float _1488;
  float _1594;
  bool _1595;
  float _1596;
  float _1611;
  float _1620;
  float _1637;
  float _1750;
  int _1751;
  int _1752;
  float _1753;
  float _1754;
  float _1755;
  float _1756;
  float _1913;
  float _1914;
  float _1915;
  float _1916;
  float _1996;
  float _2006;
  float _2007;
  float _2008;
  bool _2083;
  bool _2084;
  float _2122;
  float _2123;
  float _2124;
  float _2125;
  float _2191;
  float _2194;
  float _2195;
  float _2196;
  float _2197;
  float _2232;
  float _2233;
  float _2234;
  float _2249;
  float _2250;
  float _2251;
  float _2252;
  float _2281;
  float _2282;
  float _2283;
  float _2284;
  float _2285;
  half _2292;
  half _2293;
  half _2294;
  half _2295;
  half _2296;
  float _2297;
  half _2333;
  half _2334;
  half _2335;
  float _2350;
  float _2351;
  float _2352;
  float _2376;
  float _2410;
  float _2434;
  float _2499;
  float _2596;
  float _2597;
  float _2598;
  bool _2661;
  bool _2670;
  bool _2673;
  bool _2674;
  int _2688;
  float _2733;
  float _2734;
  float _2735;
  bool _2816;
  float _2824;
  float _2836;
  float _2871;
  float _2878;
  float _2879;
  float _2880;
  float _2929;
  float _2930;
  float _2931;
  float _2940;
  float _2955;
  float _2956;
  float _2957;
  float _2998;
  float _3021;
  float _3077;
  bool _3183;
  half _3184;
  half _3185;
  half _3186;
  float _3231;
  float _3232;
  float _3233;
  bool _3259;
  float _3304;
  float _3305;
  float _3306;
  float _3321;
  float _3322;
  float _3323;
  float _3342;
  float _3343;
  float _3344;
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
  bool _365;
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
  float _1328;
  float _1329;
  float _1333;
  float _1348;
  float _1349;
  float _1351;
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
  float _1371;
  float _1375;
  float _1377;
  float _1385;
  float _1386;
  float _1387;
  float _1388;
  float _1389;
  float _1390;
  float _1391;
  float _1398;
  float _1402;
  float _1403;
  float _1404;
  float _1405;
  float _1406;
  float _1408;
  float _1411;
  float _1437;
  float _1448;
  float _1454;
  bool _1455;
  float _1469;
  float _1473;
  float _1477;
  float _1489;
  float _1490;
  float _1503;
  float _1504;
  float _1505;
  float _1506;
  float _1523;
  float _1524;
  float _1525;
  float _1526;
  float _1546;
  float _1562;
  float _1564;
  float _1580;
  float _1597;
  float _1598;
  float _1616;
  float _1630;
  float _1638;
  float _1645;
  float _1646;
  float _1649;
  float _1650;
  int _1653;
  int _1654;
  float _1655;
  float _1656;
  float _1657;
  float _1658;
  float _1659;
  float _1660;
  float _1661;
  float _1662;
  float _1663;
  float _1664;
  float _1667;
  float _1670;
  int4 _1686;
  int _1693;
  float _1722;
  float _1723;
  float _1724;
  float _1725;
  uint _1757;
  half4 _1759;
  float _1772;
  uint _1778;
  half4 _1779;
  float _1792;
  half4 _1802;
  float _1815;
  half4 _1825;
  float _1838;
  float _1856;
  float _1857;
  float _1858;
  float _1867;
  float _1871;
  float _1872;
  float _1874;
  float _1881;
  float _1919;
  float _1921;
  float _1928;
  float _1932;
  float _1933;
  float _1940;
  float _1948;
  float _1958;
  float _1959;
  float _1960;
  float _1972;
  float _1977;
  bool _1978;
  int _1980;
  float _1986;
  float _1998;
  bool _1999;
  float _2000;
  float2 _2013;
  float _2024;
  float _2055;
  float _2057;
  float _2058;
  float _2059;
  float4 _2064;
  int _2088;
  bool _2094;
  int _2097;
  int _2098;
  float _2104;
  float _2105;
  float4 _2116;
  float _2127;
  float _2129;
  float _2132;
  float _2135;
  float _2148;
  float _2149;
  float _2150;
  float _2155;
  int _2157;
  float _2160;
  float _2171;
  float _2189;
  float _2201;
  bool _2202;
  float _2205;
  float _2253;
  float _2254;
  float _2255;
  float _2260;
  float _2263;
  float _2270;
  float _2271;
  half4 _2299;
  uint _2305;
  float _2321;
  float _2322;
  float _2323;
  float _2325;
  float _2337;
  bool _2338;
  float _2341;
  float _2344;
  float _2345;
  float _2347;
  float _2348;
  float _2355;
  float _2359;
  float _2361;
  float _2365;
  float _2367;
  float _2368;
  float _2371;
  float _2378;
  float _2383;
  float _2385;
  float _2393;
  float _2395;
  float _2399;
  float _2401;
  float _2402;
  float _2405;
  float _2412;
  float _2417;
  float _2419;
  float _2425;
  float _2426;
  float _2427;
  float _2428;
  float _2436;
  float _2438;
  float _2439;
  float _2440;
  float _2441;
  float _2443;
  float _2444;
  float _2450;
  float _2455;
  float _2457;
  float _2461;
  float _2469;
  float _2476;
  float2 _2503;
  int _2507;
  float _2520;
  float _2521;
  float _2525;
  float _2527;
  float _2543;
  float _2544;
  float _2545;
  float _2561;
  float _2563;
  float _2569;
  float _2577;
  float _2581;
  float _2584;
  float _2590;
  float _2609;
  float _2610;
  float _2618;
  float _2620;
  float _2627;
  float _2628;
  float _2629;
  float _2630;
  float _2646;
  float _2647;
  float _2648;
  float _2650;
  float _2651;
  float _2652;
  float _2653;
  bool _2664;
  float _2675;
  float _2676;
  float _2677;
  bool _2691;
  float _2695;
  float _2696;
  float _2697;
  float _2698;
  float _2700;
  float _2701;
  float _2709;
  float _2714;
  float _2715;
  float _2716;
  float _2718;
  float _2719;
  float _2720;
  float _2721;
  float _2724;
  float _2727;
  float _2728;
  float _2730;
  float _2731;
  float _2736;
  float _2737;
  float _2738;
  float _2739;
  float _2740;
  float _2741;
  float _2743;
  float _2744;
  float _2745;
  float _2746;
  float _2747;
  float _2748;
  float _2750;
  float _2752;
  float _2755;
  float _2757;
  float _2758;
  float _2759;
  float _2760;
  float _2761;
  float _2762;
  float _2763;
  float _2766;
  float _2767;
  float _2768;
  float _2773;
  float _2774;
  float _2802;
  bool _2803;
  int _2804;
  bool _2826;
  float _2827;
  float _2828;
  float _2829;
  float _2842;
  float _2852;
  float _2853;
  float _2854;
  float _2855;
  bool _2856;
  bool _2859;
  float _2861;
  float _2872;
  float _2883;
  float _2884;
  float _2886;
  float _2889;
  float _2890;
  float _2898;
  float _2899;
  float _2911;
  float _2915;
  float _2947;
  float _2961;
  float _2962;
  float _2963;
  int _2965;
  uint _2966;
  bool _2981;
  float _2988;
  float _3000;
  float _3005;
  float _3009;
  float _3011;
  float _3012;
  float _3015;
  float _3023;
  float _3027;
  float _3029;
  float _3033;
  float _3049;
  float _3053;
  float _3054;
  float _3055;
  float _3057;
  float _3058;
  float _3068;
  float _3069;
  float _3070;
  float _3078;
  float _3084;
  float _3091;
  float _3092;
  float _3093;
  float _3094;
  float _3095;
  float _3096;
  float _3100;
  float _3101;
  float _3102;
  float _3104;
  float _3111;
  float _3112;
  float _3113;
  float _3130;
  float _3131;
  float _3132;
  float _3133;
  float _3144;
  half _3154;
  half _3155;
  half _3156;
  float _3161;
  float _3169;
  float _3187;
  float _3188;
  float _3189;
  float _3190;
  float _3191;
  float _3192;
  float _3202;
  float _3203;
  float _3204;
  float _3206;
  float _3207;
  float _3208;
  float _3209;
  float _3210;
  float _3211;
  float _3215;
  float _3216;
  float _3217;
  float _3221;
  float _3222;
  float _3223;
  float _3238;
  bool _3260;
  int _3288;
  float _3307;
  float _3308;
  float _3309;
  float _3314;
  float _3315;
  float _3316;
  float _3325;
  float _3329;
  float _3332;
  float _3333;
  float _3337;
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
    _300 = saturate((half)(((half)(((half)(_283 * 0.3395996h)) + ((half)(_282 * 0.61328125h)))) + ((half)(_284 * 0.04736328h))));
    _301 = saturate((half)(((half)(((half)(_283 * 0.9165039h)) + ((half)(_282 * 0.07019043h)))) + ((half)(_284 * 0.013450623h))));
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
    bool __defer_348_371 = false;
    if (!(_110 == 96)) {
      _365 = (_110 == 108);
      if (_339) {
        if ((uint)_110 < (uint)20) {
          _381 = 0.0h;
        } else {
          _372 = ((uint)_110 < (uint)19);
          _373 = _365;
          if (or((_110 == 65), or(_372, or((_110 == 107), _373)))) {
            _381 = 0.0h;
          } else {
            _381 = (half)(select(_305, 0.0f, (half)(half(((float)((uint)((uint)(_137.y & 255)))) * 0.003921569f))));
          }
        }
      } else {
        if ((uint)_110 > (uint)10) {
          _381 = 0.0h;
        } else {
          _372 = false;
          _373 = _365;
          if (or((_110 == 65), or(_372, or((_110 == 107), _373)))) {
            _381 = 0.0h;
          } else {
            _381 = (half)(select(_305, 0.0f, (half)(half(((float)((uint)((uint)(_137.y & 255)))) * 0.003921569f))));
          }
        }
      }
    } else {
      _372 = false;
      _373 = true;
      __defer_348_371 = true;
    }
    if (__defer_348_371) {
      if (or((_110 == 65), or(_372, or((_110 == 107), _373)))) {
        _381 = 0.0h;
      } else {
        _381 = (half)(select(_305, 0.0f, (half)(half(((float)((uint)((uint)(_137.y & 255)))) * 0.003921569f))));
      }
    }
    _383 = (_102 * 2.0f) + -1.0f;
    _385 = 1.0f - (_103 * 2.0f);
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
    _421 = mad(_400, _113, mad(_395, _385, (_390 * _383))) + _405;
    _422 = (mad(_397, _113, mad(_392, _385, (_387 * _383))) + _402) / _421;
    _423 = (mad(_398, _113, mad(_393, _385, (_388 * _383))) + _403) / _421;
    _424 = (mad(_399, _113, mad(_394, _385, (_389 * _383))) + _404) / _421;
    _426 = rsqrt(dot(float3(_422, _423, _424), float3(_422, _423, _424)));  // [sem: invLength]
    _428 = ((uint)(_108.x & 24) > (uint)23);  // [sem: _3__36__0__0__g_stencil_load_derived]
    if (_428) {
      if (_304) {
        _434 = float(saturate(_270));
      } else {
        _434 = 0.0f;
      }
      _436 = (uint)((half)(_269 * 255.0h));
      if (_178) {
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
      _457 = (half)(select(_305, 0.010002136f, _270));
      _458 = (half)(select(_449, 1.0f, _300));
      _459 = (half)(select(_449, 1.0f, _301));
      _460 = (half)(select(_449, 1.0f, _302));
    } else {
      _454 = 0.0f;
      _455 = 0.0f;
      _456 = _381;
      _457 = _270;
      _458 = _300;
      _459 = _301;
      _460 = _302;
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
      float3 _rndx_fcBaseColor = float3(float(_458), float(_459), float(_460));
      half4 _rndx_fcShadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_92, _94, 0));
      float _rndx_fcShadowVis = saturate(dot(float3(_rndx_fcShadow.xyz), float3(0.2126f, 0.7152f, 0.0722f)));
      float3 _rndx_fcCorrected = FoliageColorCorrect(_rndx_fcBaseColor, _sunDirection.xyz, _rndx_fcShadowVis, float3(1.0f, 1.0f, 1.0f));
      float3 _rndx_fscColor = FoliageSelectiveColor(_rndx_fcCorrected);
      _458 = half(_rndx_fscColor.x);
      _459 = half(_rndx_fscColor.y);
      _460 = half(_rndx_fscColor.z);
    }
    // RenoDX: <<< [Patch: FoliageColorCorrect]
    _461 = float(_276);
    _462 = float(_277);
    _463 = float(_278);
    _464 = _426 * _422;
    _465 = -0.0f - _464;
    _466 = _426 * _423;
    _467 = -0.0f - _466;
    _468 = _426 * _424;
    _469 = -0.0f - _468;
    _471 = saturate(dot(float3(_465, _467, _469), float3(_461, _462, _463)));  // [sem: expr_sat]
    _472 = _108.x & 128;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _473 = (_472 == 0);
    if (_473) {
      bool __defer_474_490 = false;
      if ((uint)_110 > (uint)50) {
        if (!or(((_108.x & 125) == 105), ((uint)_110 < (uint)68))) {
          __defer_474_490 = true;
        } else {
          _493 = true;
        }
      } else {
        if ((uint)_110 > (uint)10) {
          if ((uint)_110 < (uint)20) {
            if (_200 == 14) {
              __defer_474_490 = true;
            } else {
              _493 = true;
            }
          } else {
            if (!((_108.x & 125) == 105)) {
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
        _493 = (_110 == 98);
      }
    } else {
      _493 = true;
    }
    [branch]
    if (_428) {
      _502 = (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(_92, _94, 0)))).x) & 16777215)))) * 5.960465e-08f);
    } else {
      _502 = _105.x;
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
      _537 = __3__36__0__0__g_velocity.Load(int3(_92, _94, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _543 = (_537.x * 2.0f);
      _544 = (_537.y * 2.0f);
    } else {
      _543 = (((mad(_512, _502, mad(_508, _385, (_504 * _383))) + _516) / _530) - _383);
      _544 = (((mad(_513, _502, mad(_509, _385, (_505 * _383))) + _517) / _530) - _385);
    }
    _546 = _nearFarProj.x;
    _548 = _546 / max(1e-07f, _502);
    _551 = (_543 * 0.5f) + _102;
    _552 = _103 - (_544 * 0.5f);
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
      if ((uint)_110 > (uint)50) {
        if (!or((_110 == 98), or(((_108.x & 125) == 105), ((uint)_110 < (uint)68)))) {
          __defer_606_624 = true;
        } else {
          _635 = 0.0f;
        }
      } else {
        if ((uint)_110 > (uint)10) {
          if ((uint)_110 < (uint)20) {
            if (_200 == 14) {
              __defer_606_624 = true;
            } else {
              _635 = 0.0f;
            }
          } else {
            if (!((_108.x & 125) == 105)) {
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
    _644 = _643 * abs(_102 + -0.5f);
    _645 = _642 * 2.0f;
    _646 = _645 * abs(_103 + -0.5f);
    _650 = sqrt(dot(float2(_644, _646), float2(_644, _646)) + 1.0f) * _548;
    _667 = _643 * abs(_551 + -0.5f);
    _668 = _645 * abs(_552 + -0.5f);
    _671 = sqrt(dot(float2(_667, _668), float2(_667, _668)) + 1.0f);
    _686 = or(((uint)((int)(_110) + (int)(-97)) < (uint)2), _349);
    _688 = _548 * _548;
    _690 = (_688 * select(_686, 0.5f, 0.2f)) + 1.0f;
    _693 = (int)(_110) + (int)(-51);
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
      _755 = or((_200 == 66), (_110 == 52));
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
      _815 = (_110 == 6);
      _837 = ((uint)((int)(_110) + (int)(-105)) < (uint)3);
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
    _1002 = (_200 == 66);
    _1004 = (_110 == 52);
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
      _1054 = (((uint)(__3__36__0__0__g_tiledManyLightsMasks.Load(int3(((int)(_92) >> 5), ((int)(_94) >> 5), 0)))).x) & 4;
      _1056 = (uint)((uint)(_1054)) >> 2;
      if (!(_1054 == 0)) {
        _1064 = max((saturate(dot(float3(_356, _357, _358), float3(0.212671f, 0.71516f, 0.072169f)) * 0.01f) * 0.875f), _560);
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
    _1108 = saturate(dot(float4(_1039, _1040, _1041, _1042), float4(float(_1078.w), float(_1084.w), float(_1089.w), float(_1094.w))) * (1.0f / max(1.0f, _1099)));
    _1113 = sqrt((_544 * _544) + (_543 * _543)) * 50.0f;
    if (_694) {
      _1122 = saturate(1.0f - _1113);  // [sem: expr_sat]
    } else {
      _1122 = (1.0f - (saturate(_1113) * 0.5f));  // [sem: expr_sat]
    }
    _1124 = _bufferSizeAndInvSize.w;
    _1126 = max(1.0f, (_1124 * 2160.0f));
    _1127 = select(_303, 1.0f, _1108);
    _1130 = __3__36__0__0__g_manyLightsMoments.SampleLevel(__3__40__0__0__g_sampler, float2(_102, _103), 0.0f);  // [sem: _3__36__0__0__g_manyLightsMoments_sampleLod]
    _1135 = saturate(_1130.w);  // [sem: expr_sat]
    _1137 = 1.0f / max(1e-06f, _1099);
    _1139 = _1137 * _1039;
    _1140 = _1137 * _1040;
    _1141 = _1137 * _1041;
    _1142 = _1137 * _1042;
    if (!((_1137 * _1099) == 0.0f)) {
      _1155 = _renderParams.z;
      _1160 = saturate(saturate(max(_1075, (1.0f / ((min(31.0f, ((_1122 * 15.0f) * _1126)) * saturate((_1127 * _1127) * 4.0f)) + 1.0f))) + _1155));
    } else {
      _1160 = 1.0f;  // [sem: expr_sat]
    }
    _1201 = _exposure4.x;
    _1202 = 1.0f / _1201;
    _1203 = _exposure4.y;
    _1219 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1142 * float(_1094.x)) + ((_1141 * float(_1089.x)) + ((_1139 * float(_1078.x)) + (_1140 * float(_1084.x))))))) * _1203)))));
    _1220 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1142 * float(_1094.y)) + ((_1141 * float(_1089.y)) + ((_1139 * float(_1078.y)) + (_1140 * float(_1084.y))))))) * _1203)))));
    _1221 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1142 * float(_1094.z)) + ((_1141 * float(_1089.z)) + ((_1139 * float(_1078.z)) + (_1140 * float(_1084.z))))))) * _1203)))));
    if (_1072 == 0.0f) {
      _1224 = dot(float3(_1219, _1220, _1221), float3(0.212671f, 0.71516f, 0.072169f));
      _1240 = ((min(_1224, _1130.y) / max(1e-06f, _1224)) * _1135) + saturate(1.0f - _1135);
      _1245 = saturate(((_1135 * 0.5f) * saturate(((_1130.x - _1224) * 2.0f) / max(1e-06f, _1130.x))) + _1160);  // [sem: expr_sat]
      _1246 = (_1240 * _1219);
      _1247 = (_1240 * _1220);
      _1248 = (_1240 * _1221);
    } else {
      _1245 = _1160;  // [sem: expr_sat]
      _1246 = _1219;
      _1247 = _1220;
      _1248 = _1221;
    }
    if (!_303) {
      _1253 = saturate(_1108 + 0.0625f);  // [sem: expr_sat]
    } else {
      _1253 = 0.0f;  // [sem: expr_sat]
    }
    _1260 = ((_356 - _1246) * _1245) + _1246;
    _1261 = ((_357 - _1247) * _1245) + _1247;
    _1262 = ((_358 - _1248) * _1245) + _1248;
    __3__38__0__1__g_diffuseResultUAV[int2(_92, _94)] = float4((half)(half(_1260)), (half)(half(_1261)), (half)(half(_1262)), (half)(half(_1253)));
    _1270 = float(_458);
    _1271 = float(_459);
    _1272 = float(_460);
    if ((_108.x & 123) == 51) {
      _1279 = saturate(((_1271 + _1270) + _1272) * 1.2f);  // [sem: expr_sat]
    } else {
      _1279 = 1.0f;  // [sem: expr_sat]
    }
    _1280 = float(_456);
    _1286 = (0.7f / min(max(max(max(_1270, _1271), _1272), 0.01f), 0.7f)) * _1279;
    _1296 = (((_1286 * _1270) + -0.04f) * _1280) + 0.04f;
    _1297 = (((_1286 * _1271) + -0.04f) * _1280) + 0.04f;
    _1298 = (((_1286 * _1272) + -0.04f) * _1280) + 0.04f;
    _1300 = select(_428, 1.0f, float(_360.y));
    if (!_428) {
      _1305 = (half)(saturate((half)(1.0h - (half)(_360.x))));  // [sem: _3__36__0__0__g_sceneAO_load_derived]
    } else {
      _1305 = 1.0h;  // [sem: _3__36__0__0__g_sceneAO_load_derived]
    }
    _1306 = float(_1305);
    if (!or((_110 == 98), or((_200 == 96), (_110 == 108)))) {
      if ((uint)((int)(_110) + (int)(-105)) < (uint)2) {
        _1320 = _178;
        _1327 = (half)(select(or((_110 == 65), or((_110 == 107), _1320)), 0.0f, _456));
      } else {
        if (!((uint)((int)(_110) + (int)(-11)) < (uint)9)) {
          _1320 = false;
          _1327 = (half)(select(or((_110 == 65), or((_110 == 107), _1320)), 0.0f, _456));
        } else {
          _1327 = 0.0h;
        }
      }
    } else {
      _1327 = 0.0h;
    }
    _1328 = float(_457);
    _1329 = max(0.1f, _1328);
    _1333 = (_424 * _424) + (_422 * _422);
    [branch]
    if (_457 < 0.099975586h) {
      _1345 = ((__3__36__0__0__g_specularRayHitDistance.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_102, _103), 0.0f)).x);
    } else {
      _1345 = min(1000.0f, (sqrt(_1333 + (_423 * _423)) * 2.0f));
    }
    _1348 = _nearFarProj.x;
    _1349 = _1348 / (_1345 + _114);
    _1351 = _projToPrevProj[0].x;
    _1352 = _projToPrevProj[1].x;
    _1353 = _projToPrevProj[3].x;
    _1355 = _projToPrevProj[0].y;
    _1356 = _projToPrevProj[1].y;
    _1357 = _projToPrevProj[3].y;
    _1359 = _projToPrevProj[0].z;
    _1360 = _projToPrevProj[1].z;
    _1361 = _projToPrevProj[3].z;
    _1363 = _projToPrevProj[0].w;
    _1364 = _projToPrevProj[1].w;
    _1365 = _projToPrevProj[3].w;
    _1367 = mad(_1355, _385, (_1351 * _383));
    _1371 = mad(_1356, _385, (_1352 * _383));
    _1375 = mad(_1357, _385, (_1353 * _383));
    _1377 = mad(_1361, _1349, _1375) + _1365;
    _1385 = mad(_1361, _105.x, _1375) + _1365;
    _1386 = (mad(_1359, _105.x, _1367) + _1363) / _1385;
    _1387 = (mad(_1360, _105.x, _1371) + _1364) / _1385;
    _1388 = _1386 - _383;
    _1389 = _1387 - _385;
    _1390 = ((mad(_1359, _1349, _1367) + _1363) / _1377) - _1386;
    _1391 = ((mad(_1360, _1349, _1371) + _1364) / _1377) - _1387;
    _1398 = _renderParams.y;
    _1402 = select(or(_304, or(_201, (_1398 > 0.0f))), 1.0f, _1300);
    _1403 = _1402 * _335.x;
    _1404 = _1402 * _335.y;
    _1405 = _1402 * _335.z;
    _1406 = float(_1327);
    _1408 = _cavityParams.y;
    _1411 = min(max((_1408 + -1.0f), 0.0f), 2.0f);
    _1437 = saturate(saturate(1.0f - (((_1406 * _114) / max(0.001f, _471)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_1411 * 0.075f)) + max(0.02f, _1328)) + (saturate(_114 * 0.025f) * 0.1f)) * min(max((_114 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_1406) * 0.75f)));
    if (_110 == 64) {
      _1446 = ((saturate(_114 * 0.25f) * (_1437 + -0.39990234f)) + 0.39990234f);
    } else {
      _1446 = _1437;
    }
    _1448 = (_1411 * 16.0f) + 16.0f;
    _1454 = select((_1411 > 1.0f), 0.0f, saturate((1.0f / _1448) * (_114 - _1448)));
    _1455 = (_110 == 105);
    if (_1455) {
      _1463 = 1.0f;
      _1467 = select((_110 == 65), 0.0f, _1463);
    } else {
      if (!_428) {
        _1463 = select((_110 == 107), 1.0f, ((_1454 + _1446) - (_1454 * _1446)));
        _1467 = select((_110 == 65), 0.0f, _1463);
      } else {
        _1467 = 0.0f;
      }
    }
    _1469 = _lightingParams.y;
    _1473 = saturate(_114 * 0.0625f);  // [sem: expr_sat]
    _1477 = saturate(1.0f - (select((_1469 == 0.0f), 0.0f, _1467) * _1473)) * saturate(sqrt((_1391 * _1391) + (_1390 * _1390)));
    bool __defer_1466_1485 = false;
    if ((uint)_110 > (uint)50) {
      if (and(((uint)_110 < (uint)68), or(_1002, _1004))) {
        __defer_1466_1485 = true;
      } else {
        _1488 = _1329;
      }
    } else {
      if (_1002) {
        __defer_1466_1485 = true;
      } else {
        _1488 = _1329;
      }
    }
    if (__defer_1466_1485) {
      _1488 = max(0.9f, _1329);
    }
    _1489 = _1488 * _1488;
    _1490 = _1489 * _1489;
    _1503 = (((_1490 * _977) - _977) * _977) + 1.0f;
    _1504 = (((_1490 * _1001) - _1001) * _1001) + 1.0f;
    _1505 = (((_1490 * _953) - _953) * _953) + 1.0f;
    _1506 = (((_1490 * _929) - _929) * _929) + 1.0f;
    _1523 = select(_304, 1.0f, saturate((_1490 / (_1503 * _1503)) * _977));
    _1524 = select(_304, 1.0f, saturate((_1490 / (_1504 * _1504)) * _1001));
    _1525 = select(_304, 1.0f, saturate((_1490 / (_1505 * _1505)) * _953));
    _1526 = select(_304, 1.0f, saturate((_1490 / (_1506 * _1506)) * _929));
    _1546 = (((((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1083, _1076, 0))).x) * saturate(_1033)) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_570, _1076, 0))).x) * saturate(_1031))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1083, _571, 0))).x) * saturate(_1035))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_570, _571, 0))).x) * saturate(_1037));
    _1562 = exp2(log2(saturate(max(((1.0f - _1329) * 0.75f), (1.0f - _471)))) * 0.1f);
    _1564 = (_1329 * _1329) + 1.001f;
    _1580 = select(_304, 1.0f, saturate((_1126 * _1126) * exp2(((((_1477 * 40.0f) * ((_1562 + _1564) / (_1564 - _1562))) + 1.0f) * 0.5f) * log2(saturate(_1329 * 1.5f)))));
    if (or(((uint)((int)(_110) + (int)(-12)) < (uint)9), or((_110 == 40), (_899 != 0)))) {
      _1594 = ((saturate(_114 * 0.005f) * (_1580 + -1.0f)) + 1.0f);
      _1595 = false;
      _1596 = max(0.25f, _1546);
    } else {
      _1594 = _1580;
      _1595 = true;
      _1596 = _1546;
    }
    _1597 = _543 - _1388;
    _1598 = _544 - _1389;
    if (or(_694, and(_493, _1595))) {
      _1611 = (31.0f - (saturate(sqrt((_1598 * _1598) + (_1597 * _1597)) * 200.0f) * 24.0f));
    } else {
      _1611 = 63.0f;
    }
    _1616 = (_1329 * 3.0f) * saturate(1.0f - (_1477 * 20.0f));
    if (_694) {
      _1620 = max(3.0f, _1616);
    } else {
      _1620 = _1616;
    }
    _1630 = _renderParams.z;
    if (_1630 > 0.0f) {
      _1637 = saturate((_1477 * 200.0f) + 0.125f);  // [sem: expr_sat]
    } else {
      _1637 = 0.0f;  // [sem: expr_sat]
    }
    _1638 = max(max(saturate(_1075), min(0.25f, saturate(max(0.0f, (1.0f / (max(_1620, ((_1596 * _1594) * _1611)) + 1.0f)))))), _1637);
    [branch]
    if (_428) {
      _1645 = _bufferSizeAndInvSize.x;
      _1646 = _bufferSizeAndInvSize.y;
      _1649 = (_1645 * ((_1388 * 0.5f) + _102)) + -0.5f;
      _1650 = (_1646 * (_103 - (_1389 * 0.5f))) + -0.5f;
      _1653 = (int)(floor(_1649));
      _1654 = (int)(floor(_1650));
      _1655 = (float)((int)(_1653));
      _1656 = (float)((int)(_1654));
      _1657 = _1649 - _1655;
      _1658 = _1650 - _1656;
      _1659 = 1.0f - _1657;
      _1660 = 1.0f - _1658;
      _1661 = _1660 * _1659;
      _1662 = _1660 * _1657;
      _1663 = _1659 * _1658;
      _1664 = _1658 * _1657;
      [branch]
      if (_304) {
        _1667 = _bufferSizeAndInvSize.w;
        _1670 = _bufferSizeAndInvSize.z;
        _1686 = __3__36__0__0__g_stencilPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(((_1655 + 0.5f) * _1670), ((_1656 + 0.5f) * _1667)));
        _1693 = mad(_1686.w, 16777216, mad(_1686.z, 65536, mad(_1686.y, 256, _1686.x)));
        _1722 = saturate(((float)((bool)(and(((uint)(_1693 & 24) > (uint)23), ((_1693 & 127) != 24))))) * saturate((_1523 * _895) * _1663));
        _1723 = saturate(((float)((bool)(and(((uint)(_1693 & 6144) > (uint)5888), ((_1693 & 32512) != 6144))))) * saturate((_1524 * _896) * _1664));
        _1724 = saturate(((float)((bool)(and(((uint)(_1693 & 1572864) > (uint)1507328), ((_1693 & 8323072) != 1572864))))) * saturate((_1525 * _897) * _1662));
        _1725 = saturate(((float)((bool)(and(((uint)(_1693 & 402653184) > (uint)385875968), ((_1693 & 2130706432) != 402653184))))) * saturate((_1526 * _898) * _1661));
        _1750 = max(saturate(min(max(((_455 / (((_114 * _114) * 0.005f) + 1.0f)) + (_1477 * 500.0f)), 0.03125f), 0.5f) + _1638), saturate(1.0f - dot(float4(_1722, _1723, _1724, _1725), float4(1.0f, 1.0f, 1.0f, 1.0f))));
        _1751 = _1653;
        _1752 = _1654;
        _1753 = _1722;  // [sem: expr_sat]
        _1754 = _1723;  // [sem: expr_sat]
        _1755 = _1724;  // [sem: expr_sat]
        _1756 = _1725;  // [sem: expr_sat]
      } else {
        _1750 = (saturate((sqrt((_1389 * _1389) + (_1388 * _1388)) * 50.0f) + 0.125f) * 0.875f);
        _1751 = _1653;
        _1752 = _1654;
        _1753 = _1663;  // [sem: expr_sat]
        _1754 = _1664;  // [sem: expr_sat]
        _1755 = _1662;  // [sem: expr_sat]
        _1756 = _1661;  // [sem: expr_sat]
      }
    } else {
      _1750 = _1638;
      _1751 = _570;
      _1752 = _571;
      _1753 = saturate(_1523 * _1031);  // [sem: expr_sat]
      _1754 = saturate(_1524 * _1033);  // [sem: expr_sat]
      _1755 = saturate(_1525 * _1035);  // [sem: expr_sat]
      _1756 = saturate(_1526 * _1037);  // [sem: expr_sat]
    }
    _1757 = (uint)((uint)(_1752)) + (uint)(1);
    _1759 = __3__36__0__0__g_specularResultPrev.Load(int3(_1751, _1757, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _1772 = ((float)((bool)(!(_428 ^ ((half)(_1759.w) < 0.0h))))) * _1753;
    _1778 = (uint)((uint)(_1751)) + (uint)(1);
    _1779 = __3__36__0__0__g_specularResultPrev.Load(int3(_1778, _1757, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _1792 = ((float)((bool)(!(_428 ^ ((half)(_1779.w) < 0.0h))))) * _1754;
    _1802 = __3__36__0__0__g_specularResultPrev.Load(int3(_1778, _1752, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _1815 = ((float)((bool)(!(_428 ^ ((half)(_1802.w) < 0.0h))))) * _1755;
    _1825 = __3__36__0__0__g_specularResultPrev.Load(int3(_1751, _1752, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _1838 = ((float)((bool)(!(_428 ^ ((half)(_1825.w) < 0.0h))))) * _1756;
    _1856 = -0.0f - min(0.0f, (-0.0f - ((((_1772 * float(_1759.x)) + (_1792 * float(_1779.x))) + (_1815 * float(_1802.x))) + (_1838 * float(_1825.x)))));
    _1857 = -0.0f - min(0.0f, (-0.0f - ((((_1772 * float(_1759.y)) + (_1792 * float(_1779.y))) + (_1815 * float(_1802.y))) + (_1838 * float(_1825.y)))));
    _1858 = -0.0f - min(0.0f, (-0.0f - ((((_1772 * float(_1759.z)) + (_1792 * float(_1779.z))) + (_1815 * float(_1802.z))) + (_1838 * float(_1825.z)))));
    _1867 = max(_1750, select(_694, 0.0f, (saturate(max(0.0f, saturate(((1.0f - _1300) - _1306) * 2.0f))) * 0.25f)));
    if (!or(_428, (!(_1398 == 0.0f)))) {
      _1871 = dot(float3(_1856, _1857, _1858), float3(0.212671f, 0.71516f, 0.072169f));
      _1872 = dot(float3(_1403, _1404, _1405), float3(0.212671f, 0.71516f, 0.072169f));
      _1874 = 1.0f / max(1e-06f, _1872);
      _1881 = ((min(_1871, _1130.z) / max(1e-09f, _1871)) * _1135) + saturate(1.0f - _1135);
      _1913 = max(max(max(_1867, ((_1135 * 0.5f) * saturate((((_1328 * 1000.0f) * _1477) * ((float(1.0h / ((half)(8.0h - ((half)(_457 * 7.0h))))) * _1130.z) - _1871)) / max(1e-06f, _1130.z)))), (saturate(((_1871 - _1872) * _1477) * _1874) * 0.875f)), (saturate((_1871 - (_1872 * 4.0f)) * _1874) * 0.25f));
      _1914 = (_1881 * _1856);
      _1915 = (_1881 * _1857);
      _1916 = (_1881 * _1858);
    } else {
      _1913 = _1867;
      _1914 = _1856;
      _1915 = _1857;
      _1916 = _1858;
    }
    _1919 = _temporalReprojectionParams.w;
    _1921 = _environmentLightingHistory[1].w;
    _1928 = dot(float4(_1772, _1792, _1815, _1838), float4(1.0f, 1.0f, 1.0f, 1.0f));
    _1932 = (1.0f / max(((_1473 * 0.000999f) + 1e-06f), _1928)) * (1.0f - saturate(max(min(0.875f, _1913), (_1921 + _1919))));
    _1933 = _1932 * _1203;
    _1940 = saturate(1.0f - (_1932 * _1928));  // [sem: expr_sat]
    _1948 = (_1940 * max(0.001f, _1306)) - (_1932 * min(0.0f, (-0.0f - ((((_1772 * abs(float(_1759.w))) + (_1792 * abs(float(_1779.w)))) + (_1815 * abs(float(_1802.w)))) + (_1838 * abs(float(_1825.w)))))));
    _1958 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_1933 * _1914) + (_1940 * _1403)))));
    _1959 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_1933 * _1915) + (_1940 * _1404)))));
    _1960 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_1933 * _1916) + (_1940 * _1405)))));
    __3__38__0__1__g_specularResultUAV[int2(_92, _94)] = float4((half)(half(_1958)), (half)(half(_1959)), (half)(half(_1960)), (half)(half(select(_428, (-0.0f - _1948), _1948))));
    __3__38__0__1__g_specularSampleCountUAV[int2(_92, _94)] = saturate((_1596 * 0.984375f) + 0.015625f);
    _1972 = select(_428, 0.0f, _1948);
    _1977 = float(half(lerp(_1972, 1.0f, _1328)));
    _1978 = (_200 == 64);
    _1980 = ((int)(uint)(_179)) ^ 1;
    if ((_1980 & ((int)(uint)(_1978))) == 0) {
      _1996 = saturate(exp2((_1977 * _1977) * (_114 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _1986 = _cavityParams.z;
      _1996 = select((_1986 > 0.0f), 0.0f, 1.0f);  // [sem: expr_sat]
    }
    _1998 = _cavityParams.x;
    _1999 = (_1998 == 0.0f);
    _2000 = select(_1999, 1.0f, _1996);
    if (_1978) {
      _2006 = (_2000 * _1296);
      _2007 = (_2000 * _1297);
      _2008 = (_2000 * _1298);
    } else {
      _2006 = _1296;
      _2007 = _1297;
      _2008 = _1298;
    }
    _2013 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _471), (1.0f - _1977)), 0.0f);
    _2024 = select(or(_1978, _428), 1.0f, _2000) * _1202;
    if ((uint)_693 > (uint)16) {
      if (and((_110 != 7), (!or((_110 == 6), or((_200 == 106), or(((uint)((int)(_110) + (int)(-27)) < (uint)2), or((_110 == 26), or(_428, _1455)))))))) {
        _2055 = exp2(log2(_1972) * (saturate(_114 * 0.03125f) + 1.0f));
        _2057 = _viewPos.x;
        _2058 = _viewPos.y;
        _2059 = _viewPos.z;
        _2064 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_102, _103), 0.0f);  // [sem: _3__36__0__0__g_puddleMask_sampleLod]
        bool __branch_chain_2049;
        if (or((_110 == 15), or((_200 == 12), ((_108.x & 124) == 16)))) {
          _2083 = false;
          _2084 = true;
          __branch_chain_2049 = true;
        } else {
          if (!((uint)_110 > (uint)10)) {
            _2083 = true;
            _2084 = _1455;
            __branch_chain_2049 = true;
          } else {
            if ((uint)_110 < (uint)20) {
              _2083 = false;
              _2084 = _1455;
              __branch_chain_2049 = true;
            } else {
              if (!(_110 == 97)) {
                _2083 = (_110 != 107);
                _2084 = _1455;
                __branch_chain_2049 = true;
              } else {
                _2281 = _1280;
                _2282 = _1328;
                _2283 = _1270;
                _2284 = _1271;
                _2285 = _1272;
                __branch_chain_2049 = false;
              }
            }
          }
        }
        if (__branch_chain_2049) {
          if (_2064.w < 1.0f) {
            _2088 = _weatherCheckFlag;
            if ((_2088 & 5) == 5) {
              if (_2064.y < 1.0f) {
                _2094 = (_110 == 36);
                if (!_2094) {
                  _2097 = _climateTextureSize.x;
                  _2098 = _climateTextureSize.y;
                  _2104 = _climateTextureOnePixelMeter.x;
                  _2105 = _climateTextureOnePixelMeter.y;
                  _2116 = __3__36__0__0__g_climateSandTex.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_2097) >> 1))) + ((_2057 + _422) / _2104)) / ((float)((int)(_2097)))), (1.0f - ((((float)((int)((int)(_2098) >> 1))) + ((_2059 + _424) / _2105)) / ((float)((int)(_2098)))))), 0.0f);
                  _2122 = _2116.x;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2123 = _2116.y;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2124 = _2116.z;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2125 = _2116.w;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                } else {
                  _2122 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2123 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2124 = 0.1f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2125 = 0.5f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                }
                _2127 = _paramGlobalSand.x;
                _2129 = _paramGlobalSand.y;
                _2132 = 1.0f - saturate(((_2058 + _423) - _2127) / _2129);
                if (!(_2132 <= 0.0f)) {
                  _2135 = saturate(_2055);  // [sem: _2055_sat]
                  _2148 = ((_2123 * 0.33951f) + (_2122 * 0.61312f)) + (_2124 * 0.04737f);
                  _2149 = ((_2123 * 0.91636f) + (_2122 * 0.0702f)) + (_2124 * 0.01345f);
                  _2150 = ((_2123 * 0.10958f) + (_2122 * 0.02062f)) + (_2124 * 0.8698f);
                  _2155 = select(_2084, 1.0f, ((float)((bool)(saturate(dot(float3(_461, _462, _463), float3(0.0f, 1.0f, 0.0f))) > 0.5f))));
                  _2157 = _enableSandAO;
                  bool __defer_2134_2190 = false;
                  if (_2157 == 1) {
                    _2160 = 1.0f - _2064.x;  // [sem: _3__36__0__0__g_puddleMask_sampleLod_derived]
                    if (_2094) {
                      _2191 = ((((_2160 * 10.0f) * _2125) * _2132) * _2135);
                      __defer_2134_2190 = true;
                    } else {
                      _2171 = saturate(_2125 + -0.5f);  // [sem: expr_sat]
                      _2194 = _2148;
                      _2195 = _2149;
                      _2196 = _2150;
                      _2197 = ((((_2171 * 2.0f) * max((_2155 * _2064.x), min((_2135 * ((_2064.x * 7.0f) + 3.0f)), (_2171 * 40.0f)))) + (((_2160 * 10.0f) * _2135) * saturate((0.5f - _2125) * 2.0f))) * _2132);
                    }
                  } else {
                    _2189 = ((_2132 * _2125) * _2064.x) * _2155;
                    if (_2094) {
                      _2191 = _2189;
                      __defer_2134_2190 = true;
                    } else {
                      _2194 = _2148;
                      _2195 = _2149;
                      _2196 = _2150;
                      _2197 = _2189;  // [sem: _2191_sat]
                    }
                  }
                  if (__defer_2134_2190) {
                    _2194 = _2148;
                    _2195 = _2149;
                    _2196 = _2150;
                    _2197 = saturate(_2191);  // [sem: _2191_sat]
                  }
                } else {
                  _2194 = 0.0f;
                  _2195 = 0.0f;
                  _2196 = 0.0f;
                  _2197 = 0.0f;  // [sem: _2191_sat]
                }
                _2201 = ((1.0f - _2064.w) * (1.0f - _2064.y)) * _2197;
                _2202 = (_2201 > 0.0001f);
                if (_2202) {
                  if (_2084) {
                    _2205 = saturate(_2201);  // [sem: _2201_sat]
                    _2232 = (((sqrt(_2194 * _1270) - _1270) * _2205) + _1270);
                    _2233 = (((sqrt(_2195 * _1271) - _1271) * _2205) + _1271);
                    _2234 = (((sqrt(_2196 * _1272) - _1272) * _2205) + _1272);
                  } else {
                    _2232 = ((_2201 * (_2194 - _1270)) + _1270);
                    _2233 = ((_2201 * (_2195 - _1271)) + _1271);
                    _2234 = ((_2201 * (_2196 - _1272)) + _1272);
                  }
                } else {
                  _2232 = _1270;
                  _2233 = _1271;
                  _2234 = _1272;
                }
                if (and(_2094, _2202)) {
                  if (_2084) {
                    _2249 = (((sqrt(_1328 * 0.25f) - _1328) * saturate(_2201)) + _1328);
                    _2250 = _2232;
                    _2251 = _2233;
                    _2252 = _2234;
                  } else {
                    _2249 = ((_2201 * (0.25f - _1328)) + _1328);
                    _2250 = _2232;
                    _2251 = _2233;
                    _2252 = _2234;
                  }
                } else {
                  _2249 = _1328;
                  _2250 = _2232;
                  _2251 = _2233;
                  _2252 = _2234;
                }
              } else {
                _2249 = _1328;
                _2250 = _1270;
                _2251 = _1271;
                _2252 = _1272;
              }
              _2253 = saturate(_2250);  // [sem: _2250_sat]
              _2254 = saturate(_2251);  // [sem: _2251_sat]
              _2255 = saturate(_2252);  // [sem: _2252_sat]
              _2260 = (_2249 * (1.0f - _2055)) + _2055;
              _2263 = ((_2249 - _2260) * _2064.y) + _2260;
              _2270 = (((_2055 * _2055) * _2064.z) * ((float)((bool)(_2083)))) * saturate(dot(float3(_461, _462, _463), float3(0.0f, 1.0f, 0.0f)));
              _2271 = _2270 * -0.5f;
              _2281 = (_1280 - (_2055 * _1280));
              _2282 = (_2263 - (_2270 * _2263));
              _2283 = ((_2271 * _2253) + _2253);
              _2284 = ((_2271 * _2254) + _2254);
              _2285 = ((_2271 * _2255) + _2255);
            } else {
              _2281 = _1280;
              _2282 = _1328;
              _2283 = _1270;
              _2284 = _1271;
              _2285 = _1272;
            }
          } else {
            _2281 = _1280;
            _2282 = _1328;
            _2283 = _1270;
            _2284 = _1271;
            _2285 = _1272;
          }
        }
        _2292 = (half)(half(_2281));
        _2293 = (half)(half(_2282));
        _2294 = (half)(half(_2283));
        _2295 = (half)(half(_2284));
        _2296 = (half)(half(_2285));
        _2297 = _2055;
      } else {
        _2292 = _456;
        _2293 = _457;
        _2294 = _458;
        _2295 = _459;
        _2296 = _460;
        _2297 = _1972;
      }
    } else {
      _2292 = _456;
      _2293 = _457;
      _2294 = _458;
      _2295 = _459;
      _2296 = _460;
      _2297 = _1972;
    }
    _2299 = __3__36__0__0__g_sceneShadowColor.Load(int3(_92, _94, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    [branch]
    if (_428) {
      _2305 = __3__36__0__0__g_sceneNormal.Load(int3(_92, _94, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      _2321 = min(1.0f, ((((float)((uint)((uint)(_2305.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _2322 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2305.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _2323 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2305.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _2325 = rsqrt(dot(float3(_2321, _2322, _2323), float3(_2321, _2322, _2323)));  // [sem: invLength]
      _2333 = (half)(half(_2325 * _2321));
      _2334 = (half)(half(_2325 * _2322));
      _2335 = (half)(half(_2325 * _2323));
    } else {
      _2333 = _276;
      _2334 = _277;
      _2335 = _278;
    }
    _2337 = _sunDirection.y;
    _2338 = (_2337 > 0.0f);
    bool __branch_chain_2332;
    if (_2338) {
      __branch_chain_2332 = true;
    } else {
      _2341 = _moonDirection.y;
      if (_2337 > _2341) {
        __branch_chain_2332 = true;
      } else {
        __branch_chain_2332 = false;
      }
    }
    if (__branch_chain_2332) {
      _2344 = _sunDirection.x;
      _2345 = _sunDirection.z;
      _2350 = _2344;
      _2351 = _2337;
      _2352 = _2345;
    } else {
      _2347 = _moonDirection.x;
      _2348 = _moonDirection.z;
      _2350 = _2347;
      _2351 = _2341;
      _2352 = _2348;
    }
    bool __defer_2349_2357 = false;
    if (_2338) {
      __defer_2349_2357 = true;
    } else {
      _2355 = _moonDirection.y;
      if (_2337 > _2355) {
        __defer_2349_2357 = true;
      } else {
        _2393 = _precomputedAmbient7.w;
        _2395 = _underwaterLightExtinction;
        if (!(_2395 == 0.0f)) {
          _2399 = _atmosphereSeaBaseline;
          _2401 = _viewPos.y;
          _2402 = _underwaterExtinctionStartDepth;
          _2405 = _underwaterExtinctionEndDepth;
          _2410 = saturate(((_2399 - _2402) - _2401) / (_2405 - _2402));  // [sem: expr_sat]
        } else {
          _2410 = 0.0f;  // [sem: expr_sat]
        }
        _2412 = _underwatertExtinctionScale.x;
        _2417 = _exposure0.x;
        _2419 = _inverseExposureBoostMax;
        _2425 = _moonDirection.x;
        _2426 = _moonDirection.z;
        _2427 = _sunDirection.x;
        _2428 = _sunDirection.z;
        _2434 = ((exp2(((-0.0f - ((_2395 * _2410) * _2412)) / min(_2419, max(1.0f, _2417))) * 1.442695f) * _2393) * (0.5f - (dot(float3(_2427, _2337, _2428), float3(_2425, _2355, _2426)) * 0.5f)));
      }
    }
    if (__defer_2349_2357) {
      _2359 = _precomputedAmbient7.y;
      _2361 = _underwaterLightExtinction;
      if (!(_2361 == 0.0f)) {
        _2365 = _atmosphereSeaBaseline;
        _2367 = _viewPos.y;
        _2368 = _underwaterExtinctionStartDepth;
        _2371 = _underwaterExtinctionEndDepth;
        _2376 = saturate(((_2365 - _2368) - _2367) / (_2371 - _2368));  // [sem: expr_sat]
      } else {
        _2376 = 0.0f;  // [sem: expr_sat]
      }
      _2378 = _underwatertExtinctionScale.x;
      _2383 = _exposure0.x;
      _2385 = _inverseExposureBoostMax;
      _2434 = (exp2(((-0.0f - ((_2361 * _2376) * _2378)) / min(_2385, max(1.0f, _2383))) * 1.442695f) * _2359);
    }
    _2436 = _earthRadius;
    _2438 = _viewPos.x;
    _2439 = _viewPos.y;
    _2440 = _viewPos.z;
    _2441 = _2438 + _422;
    _2443 = (_2436 + _423) + _2439;
    _2444 = _2440 + _424;
    _2450 = sqrt(((_2441 * _2441) + (_2443 * _2443)) + (_2444 * _2444));
    _2455 = dot(float3((_2441 / _2450), (_2443 / _2450), (_2444 / _2450)), float3(_2350, _2351, _2352));
    _2457 = _atmosphereThickness;
    _2461 = min(max(((_2450 - _2436) / _2457), 16.0f), (_2457 + -16.0f));
    _2469 = max(_2461, 0.0f);
    _2476 = (-0.0f - sqrt((_2469 + (_2436 * 2.0f)) * _2469)) / (_2469 + _2436);
    if (_2455 > _2476) {
      _2499 = ((exp2(log2(saturate((_2455 - _2476) / (1.0f - _2476))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _2499 = ((exp2(log2(saturate((_2476 - _2455) / (_2476 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    _2503 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_2461 + -16.0f) / (_2457 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _2499), 0.0f);
    _2507 = _rayleighScatteringColor;
    _2520 = _mieAerosolDensity;
    _2521 = _mieAerosolAbsorption;
    _2525 = ((_2503.y * 2e-05f) * _2520) * (_2521 + 1.0f);
    _2527 = _ozoneRatio;
    _2543 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_2507)) >> 16) & 255)))) * 1.9607843e-07f) + (_2527 * 2.0556001e-06f)) * _2503.x) + _2525) * -1.442695f);
    _2544 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_2507)) >> 8) & 255)))) * 1.9607843e-07f) + (_2527 * 4.9788005e-06f)) * _2503.x) + _2525) * -1.442695f);
    _2545 = exp2(((((_2527 * 2.1360002e-07f) + (((float)((uint)((uint)(_2507 & 255)))) * 1.9607843e-07f)) * _2503.x) + _2525) * -1.442695f);
    _2561 = sqrt(_1333);
    _2563 = _cloudAltitude;
    _2569 = (_2563 - (max(((_2561 * _2561) + -400000.0f), 0.0f) * 1e-06f)) - _2439;
    _2577 = _cloudThickness;
    _2581 = (_2577 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_2351 > 0.0f))) - (int)((int)(uint)((int)(_2351 < 0.0f)))))) * 0.5f))) + _2569;
    if (_423 < _2569) {
      _2584 = dot(float3(0.0f, 1.0f, 0.0f), float3(_2350, _2351, _2352));
      _2590 = select((abs(_2584) < 1e-08f), 1e+08f, ((_2581 - dot(float3(0.0f, 1.0f, 0.0f), float3(_422, _423, _424))) / _2584));
      _2596 = ((_2590 * _2350) + _422);
      _2597 = _2581;
      _2598 = ((_2590 * _2352) + _424);
    } else {
      _2596 = _422;
      _2597 = _423;
      _2598 = _424;
    }
    _2609 = _cloudScatteringCoefficient;
    _2610 = _distanceScale;
    _2618 = saturate(abs(_2351) * 4.0f);  // [sem: expr_sat]
    _2620 = (_2618 * _2618) * exp2(((_2610 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_2596 * 5e-05f) + 0.5f), ((_2597 - _2569) / _2577), ((_2598 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_2609 / _2610));
    _2627 = ((1.0f - _2620) * saturate(((_423 - _2577) - _2569) * 0.1f)) + _2620;
    _2628 = _2627 * (((_2544 * 0.33951f) + (_2543 * 0.61312f)) + (_2545 * 0.04737f));
    _2629 = _2627 * (((_2544 * 0.91636f) + (_2543 * 0.0702f)) + (_2545 * 0.01345f));
    _2630 = _2627 * (((_2544 * 0.10958f) + (_2543 * 0.02062f)) + (_2545 * 0.8698f));
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The direct beam's atmospheric transmittance is converted to working space on the three
    //              lines above, and the game converts the result a second time here. The conversion's rows
    //              sum to one, so applying it twice keeps the overall brightness and only pulls the colour
    //              toward grey, which strips the warmth the transmittance itself carries. On uses the single
    //              conversion and keeps every other factor, including the cloud blend already folded into
    //              the inputs and the trailing sun/moon scalar, so low-sun light keeps the colour of the sky
    //              it arrives through. Off is the exact vanilla expression.
    _2646 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_2628 * _2434)
                : ((((_2628 * 0.61312f) + (_2629 * 0.33951f)) + (_2630 * 0.04737f)) * _2434);
    _2647 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_2629 * _2434)
                : ((((_2628 * 0.0702f) + (_2629 * 0.91636f)) + (_2630 * 0.01345f)) * _2434);
    _2648 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_2630 * _2434)
                : ((((_2628 * 0.02062f) + (_2629 * 0.10958f)) + (_2630 * 0.8698f)) * _2434);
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
          float3(_2646, _2647, _2648), DawnDuskFactor(_sunDirection.y));
      _2646 = _rndx_dd_direct.x;
      _2647 = _rndx_dd_direct.y;
      _2648 = _rndx_dd_direct.z;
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
      bool _rndx_purkinje_is_moon = !_2338 && (_sunDirection.y <= _moonDirection.y);
      float3 _rndx_purkinje_light = ApplyPurkinjeShift(
          float3(_2646, _2647, _2648), _sunDirection.y, _rndx_purkinje_is_moon);
      _2646 = _rndx_purkinje_light.x;
      _2647 = _rndx_purkinje_light.y;
      _2648 = _rndx_purkinje_light.z;
    }
    // RenoDX: <<< [Patch: PurkinjeDirectLight]
    _2650 = _lightingParams.x;
    _2651 = float(_2299.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _2652 = float(_2299.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _2653 = float(_2299.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    if (!(_339) || !(or(((uint)_110 < (uint)20), (_110 == 107)))) {
      _2661 = (_110 == 20);
    } else {
      _2661 = true;
    }
    if (_110 == 19) {
      _2670 = true;
      _2673 = _2670;
      _2674 = (_110 == 106);
    } else {
      _2664 = (_110 == 107);
      if (!or((_200 == 26), or(_1455, (_110 == 28)))) {
        _2670 = _2664;
        _2673 = _2670;
        _2674 = (_110 == 106);
      } else {
        _2673 = _2664;
        _2674 = true;
      }
    }
    _2675 = float(_2333);
    _2676 = float(_2334);
    _2677 = float(_2335);
    if (_110 == 97) {
      _2688 = ((int)((uint)((uint)((int)(min16uint)((int)(((int)(((uint16_t)(__3__36__0__0__g_sceneDecalMask.Load(int3(_92, _94, 0)))).x)) & 2)))) >> 1) + (int)(97));
    } else {
      _2688 = _110;
    }
    _2691 = (_2688 == 40);
    _2695 = float(saturate(_198));
    _2696 = _2695 * _2695;
    _2697 = _2696 * _2696;
    _2698 = _2697 * _2697;
    _2700 = _bufferSizeAndInvSize.z;
    _2701 = _bufferSizeAndInvSize.w;
    _2709 = ((_2698 * _2698) * select(or(or(_304, or(_2673, _2674)), _2691), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_2700 * _97), (_2701 * _98)), 0.0f))).y);
    _2714 = _2675 - (_2709 * _2675);
    _2715 = (_2709 * (1.0f - _2676)) + _2676;
    _2716 = _2677 - (_2709 * _2677);
    _2718 = rsqrt(dot(float3(_2714, _2715, _2716), float3(_2714, _2715, _2716)));  // [sem: invLength]
    _2719 = _2714 * _2718;
    _2720 = _2715 * _2718;
    _2721 = _2716 * _2718;
    bool __branch_chain_2687;
    if (_2338) {
      __branch_chain_2687 = true;
    } else {
      _2724 = _moonDirection.y;
      if (_2337 > _2724) {
        __branch_chain_2687 = true;
      } else {
        __branch_chain_2687 = false;
      }
    }
    if (__branch_chain_2687) {
      _2727 = _sunDirection.x;
      _2728 = _sunDirection.z;
      _2733 = _2727;
      _2734 = _2337;
      _2735 = _2728;
    } else {
      _2730 = _moonDirection.x;
      _2731 = _moonDirection.z;
      _2733 = _2730;
      _2734 = _2724;
      _2735 = _2731;
    }
    _2736 = _2646 * _2650;
    _2737 = _2647 * _2650;
    _2738 = _2648 * _2650;
    _2739 = _2733 - _464;
    _2740 = _2734 - _466;
    _2741 = _2735 - _468;
    _2743 = rsqrt(dot(float3(_2739, _2740, _2741), float3(_2739, _2740, _2741)));  // [sem: invLength]
    _2744 = _2743 * _2739;
    _2745 = _2743 * _2740;
    _2746 = _2743 * _2741;
    _2747 = dot(float3(_2675, _2676, _2677), float3(_2733, _2734, _2735));
    _2748 = dot(float3(_2719, _2720, _2721), float3(_2733, _2734, _2735));
    _2750 = saturate(dot(float3(_2719, _2720, _2721), float3(_465, _467, _469)));  // [sem: expr_sat]
    _2752 = saturate(dot(float3(_2719, _2720, _2721), float3(_2744, _2745, _2746)));  // [sem: expr_sat]
    _2755 = saturate(dot(float3(_2733, _2734, _2735), float3(_2744, _2745, _2746)));  // [sem: expr_sat]
    _2757 = float(max(0.010002136h, _2293));
    _2758 = saturate(_2747);  // [sem: _2747_sat]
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
    float _rndx_spec_rough = _2757;
    if (SPECULAR_AA > 0.0f) {
      _rndx_spec_rough = NDFFilterRoughnessCS(float3(_2719, _2720, _2721), _2757, SPECULAR_AA);
    }
    _2759 = _rndx_spec_rough * _rndx_spec_rough;
    // RenoDX: <<< [Patch: MaterialSpecularAA]
    _2760 = _2759 * _2759;
    _2761 = 1.0f - _2760;
    _2762 = 1.0f - _2755;
    _2763 = _2762 * _2762;
    _2766 = ((_2763 * _2763) * _2762) + _2755;
    _2767 = 1.0f - _2758;
    _2768 = _2767 * _2767;
    _2773 = 1.0f - _2750;
    _2774 = _2773 * _2773;
    // RenoDX: >>> [Patch: MaterialDiffuseBRDF] [Version: 1.16.00]
    // Description: Replaces the vanilla direct-light diffuse scalar with the RenoDX diffuse BRDF
    //              when a non-default diffuse model is selected. The vanilla expression is a
    //              Lambert term with a fitted multi-scatter/retro-reflection correction; the
    //              replacement is an energy-conserving rough-diffuse model that additionally
    //              depends on the light-view angle, which keeps rough dielectrics from losing
    //              energy at grazing angles. With DIFFUSE_BRDF_MODE below 1 the else branch runs
    //              the vanilla expression unchanged.
    if (DIFFUSE_BRDF_MODE >= 1.0f) {
      float _eon_LdotV = dot(float3(_2733, _2734, _2735), float3(_465, _467, _469));
      _2802 = _2758 * EON_DiffuseScalar(_2758, _2750, _eon_LdotV, _2757);
    } else {
      _2802 = saturate((_2758 * 0.31830987f) * ((((((1.0f - ((_2768 * _2768) * (_2767 * 0.75f))) * (1.0f - ((_2774 * _2774) * (_2773 * 0.75f)))) - _2766) * saturate((_2761 * 2.2f) + -0.5f)) + _2766) + ((exp2(-0.0f - (max(((_2761 * 73.2f) + -21.2f), 8.9f) * sqrt(_2752))) * _2755) * ((((_2761 * 34.5f) + -59.0f) * _2761) + 24.5f))));
    }
    // RenoDX: <<< [Patch: MaterialDiffuseBRDF]
    _2803 = (_2688 == 108);
    _2804 = _2688 & 126;
    bool __branch_chain_2732;
    if (or((_2688 == 98), or(_2803, (_2804 == 96)))) {
      _2816 = true;
      __branch_chain_2732 = true;
    } else {
      if ((uint)((int)(_2688) + (int)(-105)) < (uint)2) {
        _2816 = _178;
        __branch_chain_2732 = true;
      } else {
        if (!((uint)((int)(_2688) + (int)(-11)) < (uint)9)) {
          _2816 = false;
          __branch_chain_2732 = true;
        } else {
          __branch_chain_2732 = false;
        }
      }
    }
    if (__branch_chain_2732) {
      if (or((_2688 == 65), or((_2688 == 107), _2816))) {
        _2824 = 0.0f;
      } else {
        _2824 = float(_2292);
      }
    } else {
      _2824 = 0.0f;
    }
    _2826 = ((_2688 & 123) == 51);
    _2827 = float(_2294);
    _2828 = float(_2295);
    _2829 = float(_2296);
    if (_2826) {
      _2836 = saturate(((_2828 + _2827) + _2829) * 1.2f);  // [sem: expr_sat]
    } else {
      _2836 = 1.0f;  // [sem: expr_sat]
    }
    _2842 = (0.7f / min(max(max(max(_2827, _2828), _2829), 0.01f), 0.7f)) * _2836;
    _2852 = (((_2842 * _2827) + -0.04f) * _2824) + 0.04f;
    _2853 = (((_2842 * _2828) + -0.04f) * _2824) + 0.04f;
    _2854 = (((_2842 * _2829) + -0.04f) * _2824) + 0.04f;
    _2855 = float(_2293);
    _2856 = (_2804 == 64);
    _2859 = ((((int)(uint)(_2856)) & _1980) == 0);
    if (_2859) {
      _2871 = saturate(exp2((_2855 * _2855) * (_114 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _2861 = _cavityParams.z;
      _2871 = select((_2861 > 0.0f), 0.0f, 1.0f);  // [sem: expr_sat]
    }
    _2872 = select(_1999, 1.0f, _2871);
    if (_2856) {
      _2878 = (_2872 * _2852);
      _2879 = (_2872 * _2853);
      _2880 = (_2872 * _2854);
    } else {
      _2878 = _2852;
      _2879 = _2853;
      _2880 = _2854;
    }
    _2883 = saturate(1.0f - saturate(dot(float3(_465, _467, _469), float3(_2744, _2745, _2746))));  // [sem: expr_sat]
    _2884 = _2883 * _2883;
    _2886 = (_2884 * _2884) * _2883;
    _2889 = _2886 * saturate(_2879 * 50.0f);
    _2890 = 1.0f - _2886;
    if (!_304) {
      _2898 = saturate(_2748);  // [sem: _2748_sat]
      _2899 = 1.0f - _2759;
      _2911 = (((_2760 * _2752) - _2752) * _2752) + 1.0f;
      _2915 = (_2760 / ((_2911 * _2911) * 3.1415927f)) * (0.5f / ((((_2899 * _2750) + _2759) * _2748) + (((_2899 * _2748) + _2759) * _2750)));
      _2929 = ((_2898 * _2651) * max((_2915 * ((_2890 * _2878) + _2889)), 0.0f));
      _2930 = ((_2898 * _2652) * max((_2915 * ((_2890 * _2879) + _2889)), 0.0f));
      _2931 = ((_2898 * _2653) * max((_2915 * ((_2890 * _2880) + _2889)), 0.0f));
    } else {
      _2929 = 0.0f;
      _2930 = 0.0f;
      _2931 = 0.0f;
    }
    // RenoDX: >>> [Patch: MaterialDiffraction] [Version: 1.16.00]
    // Description: Adds a wavelength-dependent tint and speckle to specular highlights on
    //              materials with a metal/specular weight, approximating the iridescence of
    //              finely structured surfaces that a single-lobe GGX cannot produce; the effect
    //              is blended by the material weight so dielectrics are unaffected. Gated by
    //              DIFFRACTION; at 0 the branch does not execute and the specular RGB is
    //              untouched.
    if (DIFFRACTION > 0.0f && _2824 > 0.0f) {
      float3 _rndx_dShift = DiffractionShiftAndSpeckleCS(
          _2752, _2750, _rndx_spec_rough,
          float2(_102, _103), _114,
          float3(_2744, _2745, _2746),
          float3(_2719, _2720, _2721),
          float3(_2827, _2828, _2829));
      float3 _rndx_dMod = lerp(1.0f, _rndx_dShift, DIFFRACTION * _2824);
      _2929 *= _rndx_dMod.x;
      _2930 *= _rndx_dMod.y;
      _2931 *= _rndx_dMod.z;
    }
    // RenoDX: <<< [Patch: MaterialDiffraction]
    // RenoDX: >>> [Patch: MaterialSmoothTerminator] [Version: 1.16.00]
    // Description: Softens the geometric shadow terminator after this branch has resolved its diffuse
    //              scalar and specular RGB. The factor is derived from the matched N.L, V.H, and N.H
    //              roles and multiplies all four resolved outputs at their shared post-branch boundary.
    //              The entire mutation is inside the SMOOTH_TERMINATOR gate; at 0 no output is written.
    if (SMOOTH_TERMINATOR > 0.0f) {
      float _rndx_c2 = CallistoSmoothTerminator(_2758, _2755, _2752, SMOOTH_TERMINATOR, 0.5f);
      _2802 *= _rndx_c2;
      _2929 *= _rndx_c2;
      _2930 *= _rndx_c2;
      _2931 *= _rndx_c2;
    }
    // RenoDX: <<< [Patch: MaterialSmoothTerminator]
    if (or(_2661, (_2804 == 6))) {
      _2940 = ((max(0.0f, (0.3f - _2747)) * 0.23190688f) + _2802);
    } else {
      _2940 = _2802;
    }
    if (_2691) {
      _2947 = max(0.0f, (0.3f - _2747)) * 0.23190688f;
      _2955 = ((_2947 + _2940) * _2651);
      _2956 = ((_2947 + _2940) * _2652);
      _2957 = ((_2947 + _2940) * _2653);
    } else {
      _2955 = (_2651 * _2940);
      _2956 = (_2652 * _2940);
      _2957 = (_2653 * _2940);
    }
    _2961 = (_2955 * _2736) + (_1260 * _1202);
    _2962 = (_2956 * _2737) + (_1261 * _1202);
    _2963 = (_2957 * _2738) + (_1262 * _1202);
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
    if (FOLIAGE_TRANSMISSION > 0.0f && ((uint)(_110 - 12) < 7u)) {
      float3 _rndx_ft = FoliageTransmission(
          float3(_465, _467, _469),
          float3(_2733, _2734, _2735),
          float3(_2675, _2676, _2677),
          _2747,
          float3(_2651, _2652, _2653),
          float3(_2736, _2737, _2738));
      _2961 += _rndx_ft.x;
      _2962 += _rndx_ft.y;
      _2963 += _rndx_ft.z;
    }
    // RenoDX: <<< [Patch: FoliageTransmission]
    _2965 = _frameNumber.x;
    _2966 = (uint)((uint)(_2965)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_2966)) + (uint)((uint)(_92)))) | (int)((int)((uint)((uint)(_2966)) + (uint)((uint)(_94))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_92) >> 5), ((int)(_94) >> 5))] = float4((half)(half(_2961)), (half)(half(_2962)), (half)(half(_2963)), 1.0f);
    }
    _2981 = ((uint)(_2688 & 24) > (uint)23);
    if (_2859) {
      _2998 = saturate(exp2((_2855 * _2855) * (_114 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _2988 = _cavityParams.z;
      _2998 = select((_2988 > 0.0f), select(_179, 0.0f, _454), 1.0f);  // [sem: expr_sat]
    }
    _3000 = _cavityParams.x;
    _3005 = _underwaterLightExtinction;
    if (!(_3005 == 0.0f)) {
      _3009 = _atmosphereSeaBaseline;
      _3011 = _viewPos.y;
      _3012 = _underwaterExtinctionStartDepth;
      _3015 = _underwaterExtinctionEndDepth;
      _3021 = (-0.0f - saturate(((_3009 - _3012) - _3011) / (_3015 - _3012)));
    } else {
      _3021 = -0.0f;
    }
    _3023 = _underwatertExtinctionScale.x;
    _3027 = _exposure0.x;
    _3029 = _inverseExposureBoostMax;
    _3033 = exp2((((_3021 * _3005) * _3023) / min(_3029, max(1.0f, _3027))) * 1.442695f);
    _3049 = select(_2856, 1.0f, (select((_3000 == 0.0f), 1.0f, _2998) * select(and(_178, _2981), (1.0f - _454), 1.0f)));
    _3053 = min(60000.0f, ((((((_2013.x * _2006) + _2013.y) * _1958) * _2024) - min(0.0f, (-0.0f - ((_2736 * _2929) * _3033)))) * _3049));
    _3054 = min(60000.0f, ((((((_2013.x * _2007) + _2013.y) * _1959) * _2024) - min(0.0f, (-0.0f - ((_2737 * _2930) * _3033)))) * _3049));
    _3055 = min(60000.0f, ((((((_2013.x * _2008) + _2013.y) * _1960) * _2024) - min(0.0f, (-0.0f - ((_2738 * _2931) * _3033)))) * _3049));
    _3057 = _renderParams.x;
    _3058 = 1.0f - _3057;
    _3068 = float(half((_3057 * _2827) + _3058));
    _3069 = float(half((_3057 * _2828) + _3058));
    _3070 = float(half((_3057 * _2829) + _3058));
    if (_2826) {
      _3077 = saturate(((_3068 + _3069) + _3070) * 1.2f);  // [sem: expr_sat]
    } else {
      _3077 = 1.0f;  // [sem: expr_sat]
    }
    _3078 = float(_2292);
    _3084 = (0.7f / min(max(max(max(_3068, _3069), _3070), 0.01f), 0.7f)) * _3077;
    _3091 = ((_3084 * _3068) + -0.04f) * _3078;
    _3092 = ((_3084 * _3069) + -0.04f) * _3078;
    _3093 = ((_3084 * _3070) + -0.04f) * _3078;
    _3094 = _3091 + 0.04f;
    _3095 = _3092 + 0.04f;
    _3096 = _3093 + 0.04f;
    _3100 = (_3094 * _2013.x) + _2013.y;
    _3101 = (_3095 * _2013.x) + _2013.y;
    _3102 = (_3096 * _2013.x) + _2013.y;
    _3104 = (1.0f - _2013.y) - _2013.x;
    _3111 = ((0.96f - _3091) * 0.04761905f) + _3094;
    _3112 = ((0.96f - _3092) * 0.04761905f) + _3095;
    _3113 = ((0.96f - _3093) * 0.04761905f) + _3096;
    _3130 = saturate(1.0f - _2297);  // [sem: expr_sat]
    _3131 = (((_3100 * _3111) / (1.0f - (_3111 * _3104))) * _3104) * _3130;
    _3132 = (((_3101 * _3112) / (1.0f - (_3112 * _3104))) * _3104) * _3130;
    _3133 = (((_3102 * _3113) / (1.0f - (_3113 * _3104))) * _3104) * _3130;
    _3144 = float(1.0h - _2292);
    _3154 = half(((_3068 * _3144) * saturate((1.0f - _3131) - _3100)) + _3131);
    _3155 = half(((_3069 * _3144) * saturate((1.0f - _3132) - _3101)) + _3132);
    _3156 = half(((_3070 * _3144) * saturate((1.0f - _3133) - _3102)) + _3133);
    _3161 = ((__3__36__0__0__g_caustic.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_102, _103), 0.0f)).x) * 0.31830987f;
    _3169 = _renderParams2.x;
    if (and(_2856, (_3169 == 0.0f))) {
      _3183 = true;
      _3184 = (half)(exp2((half)((half)(log2(_3154)) * 0.5h)));
      _3185 = (half)(exp2((half)((half)(log2(_3155)) * 0.5h)));
      _3186 = (half)(exp2((half)((half)(log2(_3156)) * 0.5h)));
    } else {
      _3183 = false;
      _3184 = _3154;
      _3185 = _3155;
      _3186 = _3156;
    }
    _3187 = float(_3184);
    _3188 = float(_3185);
    _3189 = float(_3186);
    _3190 = _3187 * ((_3161 * _2646) + _2961);
    _3191 = _3188 * ((_3161 * _2647) + _2962);
    _3192 = _3189 * ((_3161 * _2648) + _2963);
    _3202 = (_3190 * select(_3183, _3187, 1.0f)) + (_3053 * _3078);
    _3203 = (_3191 * select(_3183, _3188, 1.0f)) + (_3054 * _3078);
    _3204 = (_3192 * select(_3183, _3189, 1.0f)) + (_3055 * _3078);
    if (!or(or(or(_122, _124), _126), _128)) {
      _3206 = QuadReadLaneAt(_3202, 0);
      _3207 = QuadReadLaneAt(_3203, 0);
      _3208 = QuadReadLaneAt(_3204, 0);
      _3209 = QuadReadLaneAt(_3202, 1);
      _3210 = QuadReadLaneAt(_3203, 1);
      _3211 = QuadReadLaneAt(_3204, 1);
      _3215 = QuadReadLaneAt(_3202, 2);
      _3216 = QuadReadLaneAt(_3203, 2);
      _3217 = QuadReadLaneAt(_3204, 2);
      _3221 = QuadReadLaneAt(_3202, 3);
      _3222 = QuadReadLaneAt(_3203, 3);
      _3223 = QuadReadLaneAt(_3204, 3);
      _3231 = ((((_3209 + _3206) + _3215) + _3221) * 0.25f);
      _3232 = ((((_3210 + _3207) + _3216) + _3222) * 0.25f);
      _3233 = ((((_3211 + _3208) + _3217) + _3223) * 0.25f);
    } else {
      _3231 = _3202;
      _3232 = _3203;
      _3233 = _3204;
    }
    [branch]
    if ((((int)(_92) | (int)(_94)) & 1) == 0) {
      _3238 = dot(float3(_3231, _3232, _3233), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_92) >> 1), ((int)(_94) >> 1))] = float4(min(60000.0f, _3231), min(60000.0f, _3232), min(60000.0f, _3233), min(60000.0f, select((_1065 != 0), (-0.0f - _3238), _3238)));
    }
    if (_2981) {
      _3259 = and((_2292 == 0.0h), and(and((_3184 < 0.010002136h), (_3185 < 0.010002136h)), (_3186 < 0.010002136h)));
    } else {
      _3259 = false;
    }
    _3260 = (_2688 == 96);
    bool __defer_3258_3269 = false;
    if ((or(_2981, or(_2803, or(_3260, _2856)))) || ((!(or(_2981, or(_2803, or(_3260, _2856))))) && (and((_114 <= 10.0f), ((uint)((int)(_2688) + (int)(-97)) < (uint)2))))) {
      __defer_3258_3269 = true;
    } else {
      _3304 = (_3190 + _3053);
      _3305 = (_3191 + _3054);
      _3306 = (_3192 + _3055);
    }
    if (__defer_3258_3269) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_92, _94)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3053)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3054)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3055)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _1972)))))));
      _3288 = _enableSpecularBlur;
      bool __defer_3269_3295 = false;
      if (or(_2856, (_3288 != 0))) {
        if (!(_2688 == 65)) {
          __defer_3269_3295 = true;
        } else {
          _3304 = _3190;
          _3305 = _3191;
          _3306 = _3192;
        }
      } else {
        if (or(_3260, _2803)) {
          __defer_3269_3295 = true;
        } else {
          _3304 = _3190;
          _3305 = _3191;
          _3306 = _3192;
        }
      }
      if (__defer_3269_3295) {
        _3304 = (_3190 + _3053);
        _3305 = (_3191 + _3054);
        _3306 = (_3192 + _3055);
      }
    }
    _3307 = min(60000.0f, _3304);
    _3308 = min(60000.0f, _3305);
    _3309 = min(60000.0f, _3306);
    if (!_119) {
      [branch]
      if (_3259) {
        _3314 = __3__38__0__1__g_sceneColorUAV[int2(_92, _94)].x;
        _3315 = __3__38__0__1__g_sceneColorUAV[int2(_92, _94)].y;
        _3316 = __3__38__0__1__g_sceneColorUAV[int2(_92, _94)].z;
        _3321 = (_3314 + _3307);
        _3322 = (_3315 + _3308);
        _3323 = (_3316 + _3309);
      } else {
        _3321 = _3307;
        _3322 = _3308;
        _3323 = _3309;
      }
      _3325 = _renderParams.y;
      if (!(_3325 == 0.0f)) {
        _3329 = _exposure3.w;
        _3332 = dot(float3(_3321, _3322, _3323), float3(0.212671f, 0.71516f, 0.072169f));
        _3333 = min((max(0.01f, _3329) * 4096.0f), _3332);
        _3337 = max(1e-09f, _3332);
        _3342 = ((_3333 * _3321) / _3337);
        _3343 = ((_3333 * _3322) / _3337);
        _3344 = ((_3333 * _3323) / _3337);
      } else {
        _3342 = _3321;
        _3343 = _3322;
        _3344 = _3323;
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
        _3342 *= _rndx_ao;
        _3343 *= _rndx_ao;
        _3344 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_92, _94)] = float4(_3342, _3343, _3344, 1.0f);
    }
  }
}
