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
  int _459;
  int _508;
  int _509;
  float _510;
  float _511;
  bool _621;
  bool _622;
  float _851;
  float _852;
  bool _1056;
  bool _1057;
  half _1065;
  float _1118;
  float _1129;
  float _1130;
  float _1138;
  float _1139;
  half _1140;
  half _1141;
  half _1142;
  half _1143;
  half _1144;
  bool _1174;
  float _1183;
  float _1224;
  float _1225;
  float _1313;
  float _1391;
  float _1568;
  float _1569;
  float _1570;
  float _1571;
  int _1572;
  float _1735;
  int _1736;
  float _1793;
  float _1804;
  float _1836;
  float _1921;
  float _1922;
  float _1923;
  float _1924;
  float _1929;
  float _1955;
  float _1983;
  bool _1997;
  half _2004;
  float _2022;
  float _2123;
  float _2140;
  float _2144;
  float _2165;
  float _2271;
  bool _2272;
  float _2273;
  float _2288;
  float _2297;
  float _2314;
  float _2426;
  int _2427;
  int _2428;
  float _2429;
  float _2430;
  float _2431;
  float _2432;
  float _2589;
  float _2590;
  float _2591;
  float _2592;
  float _2672;
  float _2682;
  float _2683;
  float _2684;
  bool _2759;
  bool _2760;
  float _2798;
  float _2799;
  float _2800;
  float _2801;
  float _2867;
  float _2870;
  float _2871;
  float _2872;
  float _2873;
  float _2908;
  float _2909;
  float _2910;
  float _2925;
  float _2926;
  float _2927;
  float _2928;
  float _2957;
  float _2958;
  float _2959;
  float _2960;
  float _2961;
  half _2968;
  half _2969;
  half _2970;
  half _2971;
  half _2972;
  float _2973;
  half _3012;
  half _3013;
  half _3014;
  float _3029;
  float _3030;
  float _3031;
  float _3055;
  float _3089;
  float _3113;
  float _3178;
  float _3275;
  float _3276;
  float _3277;
  bool _3334;
  bool _3343;
  bool _3346;
  bool _3347;
  int _3361;
  float _3406;
  float _3407;
  float _3408;
  bool _3490;
  float _3498;
  float _3510;
  float _3545;
  float _3552;
  float _3553;
  float _3554;
  float _3603;
  float _3604;
  float _3605;
  float _3614;
  float _3629;
  float _3630;
  float _3631;
  float _3672;
  float _3695;
  float _3751;
  bool _3846;
  half _3847;
  half _3848;
  half _3849;
  float _3894;
  float _3895;
  float _3896;
  float _3939;
  float _3940;
  float _3941;
  float _4098;
  float _4099;
  float _4100;
  bool _4112;
  float _4157;
  float _4158;
  float _4159;
  float _4174;
  float _4175;
  float _4176;
  float _4195;
  float _4196;
  float _4197;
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
  int _311;
  float _314;
  uint _326;
  uint _334;
  uint _342;
  uint _350;
  uint _358;
  uint _366;
  uint _374;
  uint _382;
  uint _390;
  uint _398;
  uint _406;
  uint _414;
  uint _422;
  uint _430;
  uint _438;
  uint _446;
  float _470;
  int _488;
  int _489;
  float _494;
  float _495;
  int4 _514;
  int _519;
  int _523;
  int _527;
  int _531;
  float _536;
  float _541;
  float _542;
  float _543;
  float _544;
  float _557;
  float _558;
  float _563;
  float _564;
  float _565;
  float _566;
  float _567;
  float _568;
  float _569;
  float _570;
  int _571;
  int _572;
  int _573;
  int _574;
  bool _610;
  float _624;
  float _629;
  float _631;
  bool _656;
  bool _657;
  bool _658;
  int4 _687;
  float _706;
  float _707;
  float _708;
  float _710;
  float _714;
  float _715;
  float _716;
  float _732;
  float _733;
  float _734;
  float _736;
  float _755;
  float _756;
  float _757;
  float _759;
  float _778;
  float _779;
  float _780;
  float _782;
  float _787;
  float _800;
  float _801;
  float _802;
  float _803;
  float _808;
  float _811;
  float _814;
  float _817;
  float _820;
  int _840;
  float _853;
  float _854;
  float _855;
  float _856;
  float _857;
  float _858;
  float _859;
  float _860;
  bool _869;
  float _886;
  float _887;
  float _888;
  float _889;
  float _890;
  float _891;
  float _896;
  float _897;
  float _898;
  float _899;
  float _903;
  float _912;
  float _913;
  float _914;
  float _915;
  half4 _917;
  uint _927;
  half4 _928;
  uint _941;
  half4 _942;
  half4 _955;
  float4 _969;
  float4 _976;
  float4 _986;
  float4 _996;
  float _1012;
  float _1013;
  float _1014;
  half2 _1016;
  half2 _1023;
  half2 _1031;
  half2 _1039;
  bool _1049;
  float _1067;
  float _1069;
  float _1071;
  float _1072;
  float _1073;
  float _1074;
  float _1076;
  float _1077;
  float _1078;
  float _1079;
  float _1081;
  float _1082;
  float _1083;
  float _1084;
  float _1086;
  float _1087;
  float _1088;
  float _1089;
  float _1105;
  float _1106;
  float _1107;
  float _1108;
  float _1110;
  bool _1112;
  uint _1120;
  half _1131;
  bool _1133;
  float _1145;
  float _1146;
  float _1147;
  float _1148;
  float _1149;
  float _1150;
  float _1152;
  int _1153;
  bool _1154;
  float _1185;
  float _1186;
  float _1187;
  float _1189;
  float _1190;
  float _1191;
  float _1193;
  float _1194;
  float _1195;
  float _1197;
  float _1198;
  float _1199;
  float _1211;
  float2 _1218;
  float _1227;
  float _1228;
  float _1229;
  float _1230;
  float _1231;
  float _1239;
  float _1241;
  float _1242;
  float _1245;
  float _1246;
  int _1249;
  int _1250;
  float _1251;
  float _1252;
  float _1255;
  float _1256;
  float _1257;
  float _1258;
  int4 _1260;
  int _1283;
  float _1304;
  float _1305;
  float _1306;
  float _1308;
  float _1309;
  float _1310;
  float _1319;
  float _1320;
  float _1321;
  float _1322;
  float _1323;
  float _1324;
  float _1328;
  float _1345;
  float _1346;
  float _1349;
  bool _1364;
  float _1366;
  float _1368;
  int _1371;
  bool _1372;
  float _1375;
  float _1376;
  float _1377;
  float _1397;
  float _1402;
  float _1403;
  float _1404;
  float _1405;
  float _1406;
  float _1407;
  float _1408;
  float _1409;
  float _1411;
  float _1424;
  float _1425;
  float _1426;
  float _1427;
  int _1429;
  int _1430;
  int _1431;
  int _1432;
  bool _1454;
  int _1456;
  bool _1458;
  int _1460;
  bool _1462;
  int _1464;
  bool _1466;
  bool _1479;
  bool _1488;
  bool _1510;
  int4 _1574;
  float _1593;
  float _1594;
  float _1595;
  float _1597;
  float _1602;
  float _1617;
  float _1618;
  float _1619;
  float _1621;
  float _1626;
  float _1641;
  float _1642;
  float _1643;
  float _1645;
  float _1650;
  float _1665;
  float _1666;
  float _1667;
  float _1669;
  float _1674;
  float _1677;
  float _1694;
  float _1695;
  float _1696;
  float _1697;
  float _1702;
  float _1704;
  float _1706;
  float _1708;
  float _1710;
  float _1711;
  float _1712;
  float _1713;
  int _1716;
  int _1717;
  int _1725;
  int _1727;
  float _1738;
  float _1740;
  float _1743;
  float _1746;
  uint _1747;
  half4 _1749;
  uint _1754;
  half4 _1755;
  half4 _1760;
  half4 _1765;
  float _1770;
  float _1779;
  float _1784;
  float _1795;
  float _1797;
  float _1800;
  float _1805;
  float4 _1808;
  float _1813;
  float _1816;
  float _1818;
  float _1819;
  float _1820;
  float _1821;
  float _1831;
  float _1877;
  float _1878;
  float _1879;
  float _1895;
  float _1896;
  float _1897;
  float _1900;
  float _1916;
  float _1936;
  float _1937;
  float _1938;
  float _1946;
  float _1947;
  float _1948;
  float _1956;
  float _1962;
  float _1972;
  float _1973;
  float _1974;
  float _1975;
  float _2005;
  float _2006;
  float _2010;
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
  float _2041;
  float _2042;
  float _2044;
  float _2048;
  float _2052;
  float _2054;
  float _2062;
  float _2063;
  float _2064;
  float _2065;
  float _2066;
  float _2067;
  float _2068;
  float _2075;
  float _2079;
  float _2080;
  float _2081;
  float _2082;
  float _2083;
  float _2085;
  float _2088;
  float _2114;
  float _2125;
  float _2131;
  bool _2132;
  float _2146;
  float _2150;
  float _2154;
  float _2166;
  float _2167;
  float _2180;
  float _2181;
  float _2182;
  float _2183;
  float _2200;
  float _2201;
  float _2202;
  float _2203;
  float _2223;
  float _2239;
  float _2241;
  float _2257;
  float _2274;
  float _2275;
  float _2293;
  float _2307;
  float _2315;
  float _2322;
  float _2323;
  float _2326;
  float _2327;
  int _2330;
  int _2331;
  float _2332;
  float _2333;
  float _2334;
  float _2335;
  float _2336;
  float _2337;
  float _2338;
  float _2339;
  float _2340;
  float _2341;
  float _2344;
  float _2347;
  int4 _2363;
  int _2370;
  float _2399;
  float _2400;
  float _2401;
  float _2402;
  uint _2433;
  half4 _2435;
  float _2448;
  uint _2454;
  half4 _2455;
  float _2468;
  half4 _2478;
  float _2491;
  half4 _2501;
  float _2514;
  float _2532;
  float _2533;
  float _2534;
  float _2543;
  float _2547;
  float _2548;
  float _2550;
  float _2557;
  float _2595;
  float _2597;
  float _2604;
  float _2608;
  float _2609;
  float _2616;
  float _2624;
  float _2634;
  float _2635;
  float _2636;
  float _2648;
  float _2653;
  bool _2654;
  int _2656;
  float _2662;
  float _2674;
  bool _2675;
  float _2676;
  float2 _2689;
  float _2700;
  float _2731;
  float _2733;
  float _2734;
  float _2735;
  float4 _2740;
  int _2764;
  bool _2770;
  int _2773;
  int _2774;
  float _2780;
  float _2781;
  float4 _2792;
  float _2803;
  float _2805;
  float _2808;
  float _2811;
  float _2824;
  float _2825;
  float _2826;
  float _2831;
  int _2833;
  float _2836;
  float _2847;
  float _2865;
  float _2877;
  bool _2878;
  float _2881;
  float _2929;
  float _2930;
  float _2931;
  float _2936;
  float _2939;
  float _2946;
  float _2947;
  half4 _2975;
  float _2979;
  float _2980;
  float _2981;
  uint _2984;
  float _3000;
  float _3001;
  float _3002;
  float _3004;
  float _3016;
  bool _3017;
  float _3020;
  float _3023;
  float _3024;
  float _3026;
  float _3027;
  float _3034;
  float _3038;
  float _3040;
  float _3044;
  float _3046;
  float _3047;
  float _3050;
  float _3057;
  float _3062;
  float _3064;
  float _3072;
  float _3074;
  float _3078;
  float _3080;
  float _3081;
  float _3084;
  float _3091;
  float _3096;
  float _3098;
  float _3104;
  float _3105;
  float _3106;
  float _3107;
  float _3115;
  float _3117;
  float _3118;
  float _3119;
  float _3120;
  float _3122;
  float _3123;
  float _3129;
  float _3134;
  float _3136;
  float _3140;
  float _3148;
  float _3155;
  float2 _3182;
  int _3186;
  float _3199;
  float _3200;
  float _3204;
  float _3206;
  float _3222;
  float _3223;
  float _3224;
  float _3240;
  float _3242;
  float _3248;
  float _3256;
  float _3260;
  float _3263;
  float _3269;
  float _3288;
  float _3289;
  float _3297;
  float _3299;
  float _3306;
  float _3307;
  float _3308;
  float _3309;
  float _3326;
  bool _3337;
  float _3348;
  float _3349;
  float _3350;
  bool _3364;
  float _3368;
  float _3369;
  float _3370;
  float _3371;
  float _3373;
  float _3374;
  float _3382;
  float _3387;
  float _3388;
  float _3389;
  float _3391;
  float _3392;
  float _3393;
  float _3394;
  float _3397;
  float _3400;
  float _3401;
  float _3403;
  float _3404;
  float _3409;
  float _3410;
  float _3411;
  float _3412;
  float _3413;
  float _3414;
  float _3415;
  float _3417;
  float _3418;
  float _3419;
  float _3420;
  float _3421;
  float _3422;
  float _3424;
  float _3426;
  float _3429;
  float _3431;
  float _3432;
  float _3433;
  float _3434;
  float _3435;
  float _3436;
  float _3437;
  float _3440;
  float _3441;
  float _3442;
  float _3447;
  float _3448;
  float _3476;
  bool _3477;
  int _3478;
  bool _3500;
  float _3501;
  float _3502;
  float _3503;
  float _3516;
  float _3526;
  float _3527;
  float _3528;
  float _3529;
  bool _3530;
  bool _3533;
  float _3535;
  float _3546;
  float _3557;
  float _3558;
  float _3560;
  float _3563;
  float _3564;
  float _3572;
  float _3573;
  float _3585;
  float _3589;
  float _3621;
  float _3635;
  float _3636;
  float _3637;
  int _3639;
  uint _3640;
  bool _3655;
  float _3662;
  float _3674;
  float _3679;
  float _3683;
  float _3685;
  float _3686;
  float _3689;
  float _3697;
  float _3701;
  float _3703;
  float _3707;
  float _3723;
  float _3727;
  float _3728;
  float _3729;
  float _3731;
  float _3732;
  float _3742;
  float _3743;
  float _3744;
  float _3752;
  float _3758;
  float _3765;
  float _3766;
  float _3767;
  float _3768;
  float _3769;
  float _3770;
  float _3774;
  float _3775;
  float _3776;
  float _3778;
  float _3785;
  float _3786;
  float _3787;
  float _3804;
  float _3805;
  float _3806;
  float _3807;
  float _3818;
  half _3828;
  half _3829;
  half _3830;
  float _3832;
  float _3850;
  float _3851;
  float _3852;
  float _3853;
  float _3854;
  float _3855;
  float _3865;
  float _3866;
  float _3867;
  float _3869;
  float _3870;
  float _3871;
  float _3872;
  float _3873;
  float _3874;
  float _3878;
  float _3879;
  float _3880;
  float _3884;
  float _3885;
  float _3886;
  bool _3899;
  float _3901;
  float _3914;
  float _3915;
  float _3916;
  float _3917;
  float _3918;
  float _3919;
  float _3923;
  float _3924;
  float _3925;
  float _3929;
  float _3930;
  float _3931;
  int _3956;
  float _3961;
  float _3964;
  float _3965;
  float _3972;
  float _3973;
  float _3974;
  float _3980;
  float _3984;
  float _3988;
  float _3989;
  float _3993;
  float _3994;
  int _3996;
  int _3997;
  float _3998;
  float _3999;
  float _4000;
  float _4002;
  int _4006;
  int _4007;
  float _4027;
  float _4028;
  float _4030;
  float _4040;
  float3 _4042;
  float _4052;
  float _4053;
  float _4054;
  float _4060;
  float _4064;
  float _4071;
  float _4072;
  float _4073;
  float3 _4078;
  float _4085;
  float _4086;
  float _4087;
  bool _4113;
  int _4141;
  float _4160;
  float _4161;
  float _4162;
  float _4167;
  float _4168;
  float _4169;
  float _4178;
  float _4182;
  float _4185;
  float _4186;
  float _4190;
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
    if (_306) {
      _311 = _frameNumber.x;
      _314 = _bufferSizeAndInvSize.x;
      _326 = (uint)((uint)((_314 * ((float)((int)(_96)))) + ((float)((int)(_94))))) + (uint)((uint)((((int)((uint)((uint)((uint)(_311)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_311)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_311)) >> 5) + (int)(-939442524))));
      _334 = (uint)((uint)((((int)((uint)((uint)((uint)(_326)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_326)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_326)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_311));
      _342 = (uint)((uint)((((int)((uint)((uint)((uint)(_334)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_334)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_334)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_326));
      _350 = (uint)((uint)((((int)((uint)((uint)((uint)(_342)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_342)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_342)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_334));
      _358 = (uint)((uint)((((int)((uint)((uint)((uint)(_350)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_350)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_350)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_342));
      _366 = (uint)((uint)((((int)((uint)((uint)((uint)(_358)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_358)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_358)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_350));
      _374 = (uint)((uint)((((int)((uint)((uint)((uint)(_366)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_366)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_366)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_358));
      _382 = (uint)((uint)((((int)((uint)((uint)((uint)(_374)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_374)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_374)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_366));
      _390 = (uint)((uint)((((int)((uint)((uint)((uint)(_382)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_382)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_382)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_374));
      _398 = (uint)((uint)((((int)((uint)((uint)((uint)(_390)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_390)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_390)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_382));
      _406 = (uint)((uint)((((int)((uint)((uint)((uint)(_398)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_398)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_398)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_390));
      _414 = (uint)((uint)((((int)((uint)((uint)((uint)(_406)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_406)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_406)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_398));
      _422 = (uint)((uint)((((int)((uint)((uint)((uint)(_414)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_414)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_414)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_406));
      _430 = (uint)((uint)((((int)((uint)((uint)((uint)(_422)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_422)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_422)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_414));
      _438 = (uint)((uint)((((int)((uint)((uint)((uint)(_430)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_430)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_430)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_422));
      _446 = (uint)((uint)((((int)((uint)((uint)((uint)(_438)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_438)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_438)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_430));
      if ((_438 & 16777215) == 0) {
        _459 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_446)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_446)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_446)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_438))));
      } else {
        _459 = _438;
      }
      _470 = _bufferSizeAndInvSize.y;
      _488 = (int)(min(max(((((saturate(1.0f - (_116 * 0.015625f)) * 4.0f) * ((((float)((uint)((uint)(((int)((uint)((uint)(_459)) * (uint)(48271))) & 16777215)))) * 1.1920929e-07f) + -1.0f)) + ((float)((int)((int)((uint)((uint)(max((int)(1), (int)(_94)))) + (uint)(-1)))))) * 0.5f), 0.0f), ((_314 * 0.5f) + -2.0f)));
      _489 = (int)(min(max((((float)((int)((int)((uint)((uint)(max((int)(1), (int)(_96)))) + (uint)(-1))))) * 0.5f), 0.0f), ((_470 * 0.5f) + -2.0f)));
      _494 = _bufferSizeAndInvSize.z;
      _495 = _bufferSizeAndInvSize.w;
      _508 = _488;
      _509 = _489;
      _510 = ((_494 * 2.0f) * (((float)((int)(_488))) + 0.5f));
      _511 = ((_495 * 2.0f) * (((float)((int)(_489))) + 0.5f));
    } else {
      _508 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_94)))) + (uint)(-1))) >> 1);
      _509 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_96)))) + (uint)(-1))) >> 1);
      _510 = _104;
      _511 = _105;
    }
    _514 = __3__36__0__0__g_normalDepthHalf.GatherGreen(__3__40__0__0__g_samplerPoint, float2(_510, _511));  // [sem: _3__36__0__0__g_normalDepthHalf_gather]
    _519 = (uint)((uint)(_514.w)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _523 = (uint)((uint)(_514.z)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _527 = (uint)((uint)(_514.x)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _531 = (uint)((uint)(_514.y)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _536 = _nearFarProj.x;
    _541 = _536 / max(1e-07f, (((float)((uint)((uint)(_514.w & 16777215)))) * 5.960465e-08f));
    _542 = _536 / max(1e-07f, (((float)((uint)((uint)(_514.z & 16777215)))) * 5.960465e-08f));
    _543 = _536 / max(1e-07f, (((float)((uint)((uint)(_514.x & 16777215)))) * 5.960465e-08f));
    _544 = _536 / max(1e-07f, (((float)((uint)((uint)(_514.y & 16777215)))) * 5.960465e-08f));
    _557 = _temporalReprojectionParams.y;
    _558 = (max(0.0f, (_116 + -1.0f)) * 0.05f) * _557;
    _563 = max(0.0f, (abs(_116 - _541) - _558));
    _564 = max(0.0f, (abs(_116 - _542) - _558));
    _565 = max(0.0f, (abs(_116 - _543) - _558));
    _566 = max(0.0f, (abs(_116 - _544) - _558));
    _567 = _563 * _563;
    _568 = _564 * _564;
    _569 = _565 * _565;
    _570 = _566 * _566;
    _571 = _519 & 127;
    _572 = _523 & 127;
    _573 = _527 & 127;
    _574 = _531 & 127;
    _610 = ((uint)_112 > (uint)11);
    if (_610) {
      if (!or((_112 == 40), or(((uint)_112 < (uint)21), (_112 == 107)))) {
        _621 = false;
        _622 = _306;
      } else {
        _621 = true;
        _622 = true;
      }
    } else {
      if (!(_202 == 6)) {
        _621 = false;
        _622 = _306;
      } else {
        _621 = true;
        _622 = true;
      }
    }
    _624 = _116 * _116;
    _629 = (_624 * 0.2f) + 1.0f;
    _631 = select(_622, -7.213475f, -72.13475f) * (1.0f / ((select(_622, 0.05f, 0.01f) * _624) + 1.0f));
    _656 = (_202 == 66);
    _657 = (_112 == 52);
    _658 = or(_656, _657);
    _687 = __3__36__0__0__g_normalDepthHalf.GatherRed(__3__40__0__0__g_samplerPoint, float2(_510, _511));  // [sem: _3__36__0__0__g_normalDepthHalf_gather]
    _706 = min(1.0f, ((((float)((uint)((uint)(_687.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _707 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_687.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _708 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_687.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _710 = rsqrt(dot(float3(_706, _707, _708), float3(_706, _707, _708)));  // [sem: invLength]
    _714 = float(_278);
    _715 = float(_279);
    _716 = float(_280);
    _732 = min(1.0f, ((((float)((uint)((uint)(_687.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _733 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_687.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _734 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_687.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _736 = rsqrt(dot(float3(_732, _733, _734), float3(_732, _733, _734)));  // [sem: invLength]
    _755 = min(1.0f, ((((float)((uint)((uint)(_687.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _756 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_687.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _757 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_687.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _759 = rsqrt(dot(float3(_755, _756, _757), float3(_755, _756, _757)));  // [sem: invLength]
    _778 = min(1.0f, ((((float)((uint)((uint)(_687.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _779 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_687.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _780 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_687.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _782 = rsqrt(dot(float3(_778, _779, _780), float3(_778, _779, _780)));  // [sem: invLength]
    _787 = select(_306, 8192.0f, 256.0f);
    _800 = exp2(log2(saturate(dot(float3(_714, _715, _716), float3((_710 * _706), (_710 * _707), (_710 * _708))))) * _787);
    _801 = exp2(log2(saturate(dot(float3(_714, _715, _716), float3((_736 * _732), (_736 * _733), (_736 * _734))))) * _787);
    _802 = exp2(log2(saturate(dot(float3(_714, _715, _716), float3((_759 * _755), (_759 * _756), (_759 * _757))))) * _787);
    _803 = exp2(log2(saturate(dot(float3(_714, _715, _716), float3((_782 * _778), (_782 * _779), (_782 * _780))))) * _787);
    _808 = 1.0f / max(1e-06f, (((_801 + _800) + _802) + _803));
    _811 = ((select(or((_541 > 1e+06f), (_567 > _629)), 0.0f, exp2(_631 * _567)) * ((float)((bool)(!(_658 ^ or(((_519 & 126) == 66), (_571 == 52))))))) * _800) * _808;
    _814 = ((select(or((_542 > 1e+06f), (_568 > _629)), 0.0f, exp2(_631 * _568)) * ((float)((bool)(!(_658 ^ or(((_523 & 126) == 66), (_572 == 52))))))) * _801) * _808;
    _817 = ((select(or((_543 > 1e+06f), (_569 > _629)), 0.0f, exp2(_631 * _569)) * ((float)((bool)(!(_658 ^ or(((_527 & 126) == 66), (_573 == 52))))))) * _802) * _808;
    _820 = ((select(or((_544 > 1e+06f), (_570 > _629)), 0.0f, exp2(_631 * _570)) * ((float)((bool)(!(_658 ^ or(((_531 & 126) == 66), (_574 == 52))))))) * _803) * _808;
    if (_306) {
      _851 = abs(((((float)((int)(_94))) * 0.5f) + -0.25f) - ((float)((int)(_508))));
      _852 = abs(((((float)((int)(_96))) * 0.5f) + -0.25f) - ((float)((int)(_509))));
    } else {
      _840 = _frameNumber.x;
      _851 = (((float)((uint)((uint)((uint)((uint)(_94)) - (uint)((uint)((uint)(_508)) << 1)) - (uint)((uint)(_840 & 1))))) * 0.5f);
      _852 = (((float)((uint)((uint)((uint)((uint)(_96)) - (uint)((uint)((uint)(_509)) << 1)) - (uint)((uint)(((uint)((uint)(_840)) >> 1) & 1))))) * 0.5f);
    }
    _853 = saturate(_851);  // [sem: _851_sat]
    _854 = saturate(_852);  // [sem: _852_sat]
    _855 = 1.0f - _853;
    _856 = 1.0f - _854;
    _857 = _856 * _855;
    _858 = _856 * _853;
    _859 = _855 * _854;
    _860 = _854 * _853;
    _869 = and((_112 != 29), and((_820 == 0.0f), and((_817 == 0.0f), and((_811 == 0.0f), (_814 == 0.0f)))));
    _886 = saturate(_857 * select(_869, ((float)((bool)(_541 < 1e+06f))), _811));  // [sem: expr_sat]
    _887 = saturate(_858 * select(_869, ((float)((bool)(_542 < 1e+06f))), _814));  // [sem: expr_sat]
    _888 = saturate(_859 * select(_869, ((float)((bool)(_543 < 1e+06f))), _817));  // [sem: expr_sat]
    _889 = saturate(_860 * select(_869, ((float)((bool)(_544 < 1e+06f))), _820));  // [sem: expr_sat]
    _890 = dot(float4(_886, _887, _888, _889), float4(1.0f, 1.0f, 1.0f, 1.0f));
    _891 = max(0.0f, _890);
    _896 = saturate(_886 / _891);  // [sem: expr_sat]
    _897 = saturate(_887 / _891);  // [sem: expr_sat]
    _898 = saturate(_888 / _891);  // [sem: expr_sat]
    _899 = saturate(_889 / _891);  // [sem: expr_sat]
    _903 = (float)((bool)(and(or(or(or((_574 == 40), or((_574 == 6), or((_574 == 107), ((uint)((int)(_574) + (int)(-12)) < (uint)9)))), or(or((_573 == 40), or((_573 == 6), or((_573 == 107), ((uint)((int)(_573) + (int)(-12)) < (uint)9)))), or(or((_571 == 40), or((_571 == 6), or((_571 == 107), ((uint)((int)(_571) + (int)(-12)) < (uint)9)))), or((_572 == 40), or((_572 == 6), or((_572 == 107), ((uint)((int)(_572) + (int)(-12)) < (uint)9))))))), _621), (_890 < 0.0001f))));
    _912 = ((_857 - _896) * _903) + _896;
    _913 = ((_858 - _897) * _903) + _897;
    _914 = ((_859 - _898) * _903) + _898;
    _915 = ((_860 - _899) * _903) + _899;
    _917 = __3__36__0__0__g_diffuseResult.Load(int3(_508, _509, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _927 = (uint)((uint)(_508)) + (uint)(1);
    _928 = __3__36__0__0__g_diffuseResult.Load(int3(_927, _509, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _941 = (uint)((uint)(_509)) + (uint)(1);
    _942 = __3__36__0__0__g_diffuseResult.Load(int3(_508, _941, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _955 = __3__36__0__0__g_diffuseResult.Load(int3(_927, _941, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _969 = __3__36__0__0__g_specularResult.Load(int3(_508, _509, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _976 = __3__36__0__0__g_specularResult.Load(int3(_927, _509, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _986 = __3__36__0__0__g_specularResult.Load(int3(_508, _941, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _996 = __3__36__0__0__g_specularResult.Load(int3(_927, _941, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _1012 = -0.0f - min(0.0f, (-0.0f - ((((float(_917.x) * _912) + (float(_928.x) * _913)) + (float(_942.x) * _914)) + (float(_955.x) * _915))));
    _1013 = -0.0f - min(0.0f, (-0.0f - ((((float(_917.y) * _912) + (float(_928.y) * _913)) + (float(_942.y) * _914)) + (float(_955.y) * _915))));
    _1014 = -0.0f - min(0.0f, (-0.0f - ((((float(_917.z) * _912) + (float(_928.z) * _913)) + (float(_942.z) * _914)) + (float(_955.z) * _915))));
    _1016 = __3__36__0__0__g_sceneAO.Load(int3(_508, _509, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1023 = __3__36__0__0__g_sceneAO.Load(int3(_927, _509, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1031 = __3__36__0__0__g_sceneAO.Load(int3(_508, _941, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1039 = __3__36__0__0__g_sceneAO.Load(int3(_927, _941, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    bool __defer_850_1055 = false;
    if (!(_112 == 96)) {
      _1049 = (_112 == 108);
      if (_610) {
        if ((uint)_112 < (uint)20) {
          _1065 = 0.0h;
        } else {
          _1056 = ((uint)_112 < (uint)19);
          _1057 = _1049;
          if (or((_112 == 65), or(_1056, or((_112 == 107), _1057)))) {
            _1065 = 0.0h;
          } else {
            _1065 = (half)(select(_307, 0.0f, (half)(half(((float)((uint)((uint)(_139.y & 255)))) * 0.003921569f))));
          }
        }
      } else {
        if ((uint)_112 > (uint)10) {
          _1065 = 0.0h;
        } else {
          _1056 = false;
          _1057 = _1049;
          if (or((_112 == 65), or(_1056, or((_112 == 107), _1057)))) {
            _1065 = 0.0h;
          } else {
            _1065 = (half)(select(_307, 0.0f, (half)(half(((float)((uint)((uint)(_139.y & 255)))) * 0.003921569f))));
          }
        }
      }
    } else {
      _1056 = false;
      _1057 = true;
      __defer_850_1055 = true;
    }
    if (__defer_850_1055) {
      if (or((_112 == 65), or(_1056, or((_112 == 107), _1057)))) {
        _1065 = 0.0h;
      } else {
        _1065 = (half)(select(_307, 0.0f, (half)(half(((float)((uint)((uint)(_139.y & 255)))) * 0.003921569f))));
      }
    }
    _1067 = (_104 * 2.0f) + -1.0f;
    _1069 = 1.0f - (_105 * 2.0f);
    _1071 = _invViewProjRelative[0].x;
    _1072 = _invViewProjRelative[1].x;
    _1073 = _invViewProjRelative[2].x;
    _1074 = _invViewProjRelative[3].x;
    _1076 = _invViewProjRelative[0].y;
    _1077 = _invViewProjRelative[1].y;
    _1078 = _invViewProjRelative[2].y;
    _1079 = _invViewProjRelative[3].y;
    _1081 = _invViewProjRelative[0].z;
    _1082 = _invViewProjRelative[1].z;
    _1083 = _invViewProjRelative[2].z;
    _1084 = _invViewProjRelative[3].z;
    _1086 = _invViewProjRelative[0].w;
    _1087 = _invViewProjRelative[1].w;
    _1088 = _invViewProjRelative[2].w;
    _1089 = _invViewProjRelative[3].w;
    _1105 = mad(_1084, _115, mad(_1079, _1069, (_1074 * _1067))) + _1089;
    _1106 = (mad(_1081, _115, mad(_1076, _1069, (_1071 * _1067))) + _1086) / _1105;
    _1107 = (mad(_1082, _115, mad(_1077, _1069, (_1072 * _1067))) + _1087) / _1105;
    _1108 = (mad(_1083, _115, mad(_1078, _1069, (_1073 * _1067))) + _1088) / _1105;
    _1110 = rsqrt(dot(float3(_1106, _1107, _1108), float3(_1106, _1107, _1108)));  // [sem: invLength]
    _1112 = ((uint)(_110.x & 24) > (uint)23);  // [sem: _3__36__0__0__g_stencil_load_derived]
    if (_1112) {
      if (_306) {
        _1118 = float(saturate(_272));
      } else {
        _1118 = 0.0f;
      }
      _1120 = (uint)((half)(_271 * 255.0h));
      if (_180) {
        _1129 = select(((_1120 & 128) != 0), 1.0f, 0.0f);
        _1130 = (((float)((uint)((uint)(_1120 & 127)))) * 0.007874016f);
      } else {
        _1129 = 0.0f;
        _1130 = 0.0f;
      }
      _1131 = half(_1130);
      _1133 = (_1131 > 0.99902344h);
      _1138 = _1129;
      _1139 = _1118;
      _1140 = _1131;
      _1141 = (half)(select(_307, 0.010002136f, _272));
      _1142 = (half)(select(_1133, 1.0f, _302));
      _1143 = (half)(select(_1133, 1.0f, _303));
      _1144 = (half)(select(_1133, 1.0f, _304));
    } else {
      _1138 = 0.0f;
      _1139 = 0.0f;
      _1140 = _1065;
      _1141 = _272;
      _1142 = _302;
      _1143 = _303;
      _1144 = _304;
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
    if (FOLIAGE_COLOR_CORRECT > 0.0f && ((uint)(_112 - 12) < 7u)) {
      float3 _rndx_fcBaseColor = float3(float(_1142), float(_1143), float(_1144));
      half4 _rndx_fcShadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_94, _96, 0));
      float _rndx_fcShadowVis = saturate(dot(float3(_rndx_fcShadow.xyz), float3(0.2126f, 0.7152f, 0.0722f)));
      float3 _rndx_fcCorrected = FoliageColorCorrect(_rndx_fcBaseColor, _sunDirection.xyz, _rndx_fcShadowVis, float3(1.0f, 1.0f, 1.0f));
      float3 _rndx_fscColor = FoliageSelectiveColor(_rndx_fcCorrected);
      _1142 = half(_rndx_fscColor.x);
      _1143 = half(_rndx_fscColor.y);
      _1144 = half(_rndx_fscColor.z);
    }
    // RenoDX: <<< [Patch: FoliageColorCorrect]
    _1145 = _1110 * _1106;
    _1146 = -0.0f - _1145;
    _1147 = _1110 * _1107;
    _1148 = -0.0f - _1147;
    _1149 = _1110 * _1108;
    _1150 = -0.0f - _1149;
    _1152 = saturate(dot(float3(_1146, _1148, _1150), float3(_714, _715, _716)));  // [sem: expr_sat]
    _1153 = _110.x & 128;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _1154 = (_1153 == 0);
    if (_1154) {
      bool __defer_1155_1171 = false;
      if ((uint)_112 > (uint)50) {
        if (!or(((_110.x & 125) == 105), ((uint)_112 < (uint)68))) {
          __defer_1155_1171 = true;
        } else {
          _1174 = true;
        }
      } else {
        if ((uint)_112 > (uint)10) {
          if ((uint)_112 < (uint)20) {
            if (_202 == 14) {
              __defer_1155_1171 = true;
            } else {
              _1174 = true;
            }
          } else {
            if (!((_110.x & 125) == 105)) {
              __defer_1155_1171 = true;
            } else {
              _1174 = true;
            }
          }
        } else {
          __defer_1155_1171 = true;
        }
      }
      if (__defer_1155_1171) {
        _1174 = (_112 == 98);
      }
    } else {
      _1174 = true;
    }
    [branch]
    if (_1112) {
      _1183 = (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(_94, _96, 0)))).x) & 16777215)))) * 5.960465e-08f);
    } else {
      _1183 = _107.x;
    }
    _1185 = _projToPrevProj[0].x;
    _1186 = _projToPrevProj[1].x;
    _1187 = _projToPrevProj[3].x;
    _1189 = _projToPrevProj[0].y;
    _1190 = _projToPrevProj[1].y;
    _1191 = _projToPrevProj[3].y;
    _1193 = _projToPrevProj[0].z;
    _1194 = _projToPrevProj[1].z;
    _1195 = _projToPrevProj[3].z;
    _1197 = _projToPrevProj[0].w;
    _1198 = _projToPrevProj[1].w;
    _1199 = _projToPrevProj[3].w;
    _1211 = mad(_1195, _1183, mad(_1191, _1069, (_1187 * _1067))) + _1199;
    if (_1174) {
      _1218 = __3__36__0__0__g_velocity.Load(int3(_94, _96, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1224 = (_1218.x * 2.0f);
      _1225 = (_1218.y * 2.0f);
    } else {
      _1224 = (((mad(_1193, _1183, mad(_1189, _1069, (_1185 * _1067))) + _1197) / _1211) - _1067);
      _1225 = (((mad(_1194, _1183, mad(_1190, _1069, (_1186 * _1067))) + _1198) / _1211) - _1069);
    }
    _1227 = _536 / max(1e-07f, _1183);
    _1228 = _1224 * 0.5f;
    _1229 = _1225 * 0.5f;
    _1230 = _1228 + _104;
    _1231 = _105 - _1229;
    _1239 = select(or(or((_1230 < 0.0f), (_1230 > 1.0f)), or((_1231 < 0.0f), (_1231 > 1.0f))), 1.0f, 0.0f);
    _1241 = _bufferSizeAndInvSize.x;
    _1242 = _bufferSizeAndInvSize.y;
    _1245 = (_1241 * _1230) + -0.5f;
    _1246 = (_1242 * _1231) + -0.5f;
    _1249 = (int)(floor(_1245));
    _1250 = (int)(floor(_1246));
    _1251 = (float)((int)(_1249));
    _1252 = (float)((int)(_1250));
    _1255 = _bufferSizeAndInvSize.z;
    _1256 = _bufferSizeAndInvSize.w;
    _1257 = (_1251 + 0.5f) * _1255;
    _1258 = (_1252 + 0.5f) * _1256;
    _1260 = __3__36__0__0__g_depthOpaquePrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1257, _1258));  // [sem: _3__36__0__0__g_depthOpaquePrev_gather]
    _1283 = mad(((uint)((uint)(_1260.w)) >> 24), 16777216, mad(((uint)((uint)(_1260.z)) >> 24), 65536, mad(((uint)((uint)(_1260.y)) >> 24), 256, ((uint)((uint)(_1260.x)) >> 24))));
    if (_1154) {
      bool __defer_1284_1302 = false;
      if ((uint)_112 > (uint)50) {
        if (!or((_112 == 98), or(((_110.x & 125) == 105), ((uint)_112 < (uint)68)))) {
          __defer_1284_1302 = true;
        } else {
          _1313 = 0.0f;
        }
      } else {
        if ((uint)_112 > (uint)10) {
          if ((uint)_112 < (uint)20) {
            if (_202 == 14) {
              __defer_1284_1302 = true;
            } else {
              _1313 = 0.0f;
            }
          } else {
            if (!((_110.x & 125) == 105)) {
              __defer_1284_1302 = true;
            } else {
              _1313 = 0.0f;
            }
          }
        } else {
          __defer_1284_1302 = true;
        }
      }
      if (__defer_1284_1302) {
        _1304 = _diffViewPosAccurate.x;
        _1305 = _diffViewPosAccurate.y;
        _1306 = _diffViewPosAccurate.z;
        _1308 = _viewDir.x;
        _1309 = _viewDir.y;
        _1310 = _viewDir.z;
        _1313 = dot(float3(_1308, _1309, _1310), float3(_1304, _1305, _1306));
      }
    } else {
      _1313 = 0.0f;
    }
    _1319 = _screenPercentage.x;
    _1320 = _screenPercentage.y;
    _1321 = _1319 * 2.0f;
    _1322 = _1321 * abs(_104 + -0.5f);
    _1323 = _1320 * 2.0f;
    _1324 = _1323 * abs(_105 + -0.5f);
    _1328 = sqrt(dot(float2(_1322, _1324), float2(_1322, _1324)) + 1.0f) * _1227;
    _1345 = _1321 * abs(_1230 + -0.5f);
    _1346 = _1323 * abs(_1231 + -0.5f);
    _1349 = sqrt(dot(float2(_1345, _1346), float2(_1345, _1346)) + 1.0f);
    _1364 = or(((uint)((int)(_112) + (int)(-97)) < (uint)2), _621);
    _1366 = _1227 * _1227;
    _1368 = (_1366 * select(_1364, 0.5f, 0.2f)) + 1.0f;
    _1371 = (int)(_112) + (int)(-51);
    _1372 = ((uint)_1371 < (uint)17);
    if (_1372) {
      _1375 = _diffViewPosAccurate.x;
      _1376 = _diffViewPosAccurate.y;
      _1377 = _diffViewPosAccurate.z;
      _1391 = (1000.0f - (saturate((float)((bool)((sqrt(((_1375 * _1375) + (_1376 * _1376)) + (_1377 * _1377)) * 50.0f) > 1.0f))) * 875.0f));
    } else {
      _1391 = 50.0f;
    }
    _1397 = select(_1372, 0.0f, ((_557 * 0.1f) * max(0.0f, (_1227 + -1.0f))));
    _1402 = max(0.0f, (abs(_1328 - (_1349 * ((_536 / max(1e-07f, (((float)((uint)((uint)(_1260.x & 16777215)))) * 5.960465e-08f))) - _1313))) - _1397));
    _1403 = max(0.0f, (abs(_1328 - (_1349 * ((_536 / max(1e-07f, (((float)((uint)((uint)(_1260.y & 16777215)))) * 5.960465e-08f))) - _1313))) - _1397));
    _1404 = max(0.0f, (abs(_1328 - (_1349 * ((_536 / max(1e-07f, (((float)((uint)((uint)(_1260.z & 16777215)))) * 5.960465e-08f))) - _1313))) - _1397));
    _1405 = max(0.0f, (abs(_1328 - (_1349 * ((_536 / max(1e-07f, (((float)((uint)((uint)(_1260.w & 16777215)))) * 5.960465e-08f))) - _1313))) - _1397));
    _1406 = _1402 * _1402;
    _1407 = _1403 * _1403;
    _1408 = _1404 * _1404;
    _1409 = _1405 * _1405;
    _1411 = (-1.442695f / ((_1366 * 0.1f) + 1.0f)) * select(_1364, 0.2f, _1391);
    _1424 = select((_1406 > _1368), 0.0f, exp2(_1411 * _1406));
    _1425 = select((_1407 > _1368), 0.0f, exp2(_1407 * _1411));
    _1426 = select((_1408 > _1368), 0.0f, exp2(_1408 * _1411));
    _1427 = select((_1409 > _1368), 0.0f, exp2(_1409 * _1411));
    if (!_1112) {
      _1429 = _1283 & 127;
      _1430 = _1283 & 32512;
      _1431 = _1283 & 8323072;
      _1432 = _1283 & 2130706432;
      _1454 = ((uint)((int)(_1429) + (int)(-51)) < (uint)17);
      _1456 = ((uint)((uint)(_1283)) >> 8) & 127;
      _1458 = ((uint)((int)(_1456) + (int)(-51)) < (uint)17);
      _1460 = ((uint)((uint)(_1283)) >> 16) & 127;
      _1462 = ((uint)((int)(_1460) + (int)(-51)) < (uint)17);
      _1464 = ((uint)((uint)(_1283)) >> 24) & 127;
      _1466 = ((uint)((int)(_1464) + (int)(-51)) < (uint)17);
      _1479 = or((_1153 != 0), _1372);
      _1488 = (_112 == 6);
      _1510 = ((uint)((int)(_112) + (int)(-105)) < (uint)3);
      _1568 = (_1424 * ((float)((bool)(and(or(_658, and((_1429 != 52), ((_1283 & 126) != 66))), (!or((_1479 ^ or(((_1283 & 128) != 0), _1454)), or((_1488 ^ (_1429 == 6)), or((_1372 ^ _1454), (_1510 ^ or((_1429 == 107), ((uint)((int)(_1429) + (int)(-105)) < (uint)2))))))))))));
      _1569 = (_1425 * ((float)((bool)(and(or(_658, and((_1430 != 13312), ((_1283 & 32256) != 16896))), (!or((_1479 ^ or(((_1283 & 32768) != 0), _1458)), or((_1488 ^ (_1430 == 1536)), or((_1372 ^ _1458), (_1510 ^ or(((_1283 & 32000) == 26880), (_1430 == 27136))))))))))));
      _1570 = (_1426 * ((float)((bool)(and(or(_658, and((_1431 != 3407872), ((_1283 & 8257536) != 4325376))), (!or((_1479 ^ or(((_1283 & 8388608) != 0), _1462)), or((_1488 ^ (_1431 == 393216)), or((_1372 ^ _1462), (_1510 ^ or(((_1283 & 8192000) == 6881280), (_1431 == 6946816))))))))))));
      _1571 = (_1427 * ((float)((bool)(and(or(_658, and((_1432 != 872415232), ((_1283 & 2113929216) != 1107296256))), (!or((_1479 ^ or(((int)_1283 < (int)0), _1466)), or((_1488 ^ (_1432 == 100663296)), or((_1372 ^ _1466), (_1510 ^ or(((_1283 & 2097152000) == 1761607680), (_1432 == 1778384896))))))))))));
      _1572 = ((int)(uint)((int)(or(or((_1432 == 671088640), ((uint)((int)(_1464) + (int)(-12)) < (uint)9)), or(or((_1431 == 2621440), ((uint)((int)(_1460) + (int)(-12)) < (uint)9)), or(or((_1429 == 40), ((uint)((int)(_1429) + (int)(-12)) < (uint)9)), or((_1430 == 10240), ((uint)((int)(_1456) + (int)(-12)) < (uint)9))))))));
    } else {
      _1568 = _1424;
      _1569 = _1425;
      _1570 = _1426;
      _1571 = _1427;
      _1572 = 0;
    }
    _1574 = __3__36__0__0__g_sceneNormalPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1257, _1258));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather]
    _1593 = min(1.0f, ((((float)((uint)((uint)(_1574.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1594 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1574.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1595 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1574.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1597 = rsqrt(dot(float3(_1593, _1594, _1595), float3(_1593, _1594, _1595)));  // [sem: invLength]
    _1602 = saturate(dot(float3(_714, _715, _716), float3((_1597 * _1593), (_1597 * _1594), (_1597 * _1595))));  // [sem: expr_sat]
    _1617 = min(1.0f, ((((float)((uint)((uint)(_1574.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1618 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1574.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1619 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1574.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1621 = rsqrt(dot(float3(_1617, _1618, _1619), float3(_1617, _1618, _1619)));  // [sem: invLength]
    _1626 = saturate(dot(float3(_714, _715, _716), float3((_1621 * _1617), (_1621 * _1618), (_1621 * _1619))));  // [sem: expr_sat]
    _1641 = min(1.0f, ((((float)((uint)((uint)(_1574.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1642 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1574.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1643 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1574.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1645 = rsqrt(dot(float3(_1641, _1642, _1643), float3(_1641, _1642, _1643)));  // [sem: invLength]
    _1650 = saturate(dot(float3(_714, _715, _716), float3((_1645 * _1641), (_1645 * _1642), (_1645 * _1643))));  // [sem: expr_sat]
    _1665 = min(1.0f, ((((float)((uint)((uint)(_1574.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1666 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1574.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1667 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1574.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1669 = rsqrt(dot(float3(_1665, _1666, _1667), float3(_1665, _1666, _1667)));  // [sem: invLength]
    _1674 = saturate(dot(float3(_714, _715, _716), float3((_1669 * _1665), (_1669 * _1666), (_1669 * _1667))));  // [sem: expr_sat]
    _1677 = select(or(_657, or(_656, _1364)), 0.01f, 1.0f);
    _1694 = _1245 - _1251;
    _1695 = _1246 - _1252;
    _1696 = 1.0f - _1694;
    _1697 = 1.0f - _1695;
    _1702 = (_1696 * _1695) * _1568;
    _1704 = (_1695 * _1694) * _1569;
    _1706 = (_1697 * _1694) * _1570;
    _1708 = (_1697 * _1696) * _1571;
    _1710 = saturate(select(_1112, 1.0f, (pow(_1650, _1677))) * _1702);  // [sem: expr_sat]
    _1711 = saturate(select(_1112, 1.0f, (pow(_1674, _1677))) * _1704);  // [sem: expr_sat]
    _1712 = saturate(select(_1112, 1.0f, (pow(_1626, _1677))) * _1706);  // [sem: expr_sat]
    _1713 = saturate(select(_1112, 1.0f, (pow(_1602, _1677))) * _1708);  // [sem: expr_sat]
    _1716 = asint(__3__37__0__0__g_structureCounterBuffer.Load(8));
    _1717 = WaveReadLaneFirst(_1716);
    [branch]
    if (!(_1717 == 0)) {
      _1725 = (((uint)(__3__36__0__0__g_tiledManyLightsMasks.Load(int3(((int)(_94) >> 5), ((int)(_96) >> 5), 0)))).x) & 4;
      _1727 = (uint)((uint)(_1725)) >> 2;
      if (!(_1725 == 0)) {
        _1735 = max((saturate(dot(float3(_1012, _1013, _1014), float3(0.212671f, 0.71516f, 0.072169f)) * 0.01f) * 0.875f), _1239);
        _1736 = _1727;
      } else {
        _1735 = _1239;
        _1736 = _1727;
      }
    } else {
      _1735 = _1239;
      _1736 = 0;
    }
    _1738 = _temporalReprojectionParams.w;
    _1740 = _environmentLightingHistory[1].w;
    _1743 = _renderParams.y;
    _1746 = saturate(max(_1735, ((_1740 + _1738) + _1743)));  // [sem: expr_sat]
    _1747 = (uint)((uint)(_1250)) + (uint)(1);
    _1749 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1249, _1747, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1754 = (uint)((uint)(_1249)) + (uint)(1);
    _1755 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1754, _1747, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1760 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1754, _1250, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1765 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1249, _1250, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1770 = dot(float4(_1710, _1711, _1712, _1713), float4(1.0f, 1.0f, 1.0f, 1.0f));
    _1779 = saturate(dot(float4(_1710, _1711, _1712, _1713), float4(float(_1749.w), float(_1755.w), float(_1760.w), float(_1765.w))) * (1.0f / max(1.0f, _1770)));
    _1784 = sqrt((_1225 * _1225) + (_1224 * _1224)) * 50.0f;
    if (_1372) {
      _1793 = saturate(1.0f - _1784);  // [sem: expr_sat]
    } else {
      _1793 = (1.0f - (saturate(_1784) * 0.5f));  // [sem: expr_sat]
    }
    _1795 = _bufferSizeAndInvSize.w;
    _1797 = max(1.0f, (_1795 * 2160.0f));
    _1800 = min(31.0f, ((_1793 * 15.0f) * _1797));
    if (_306) {
      _1804 = min(2.0f, _1800);
    } else {
      _1804 = _1800;
    }
    _1805 = select(_305, 1.0f, _1779);
    _1808 = __3__36__0__0__g_manyLightsMoments.SampleLevel(__3__40__0__0__g_sampler, float2(_104, _105), 0.0f);  // [sem: _3__36__0__0__g_manyLightsMoments_sampleLod]
    _1813 = saturate(_1808.w);  // [sem: expr_sat]
    _1816 = 1.0f / max(1e-06f, _1770);
    _1818 = _1816 * _1710;
    _1819 = _1816 * _1711;
    _1820 = _1816 * _1712;
    _1821 = _1816 * _1713;
    if (!((_1816 * _1770) == 0.0f)) {
      _1831 = _renderParams.z;
      _1836 = saturate(saturate(max(_1746, (1.0f / ((saturate((_1805 * _1805) * 4.0f) * _1804) + 1.0f))) + _1831));  // [sem: expr_sat]
    } else {
      _1836 = 1.0f;  // [sem: expr_sat]
    }
    _1877 = _exposure4.x;
    _1878 = 1.0f / _1877;
    _1879 = _exposure4.y;
    _1895 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1821 * float(_1765.x)) + ((_1820 * float(_1760.x)) + ((_1818 * float(_1749.x)) + (_1819 * float(_1755.x))))))) * _1879)))));
    _1896 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1821 * float(_1765.y)) + ((_1820 * float(_1760.y)) + ((_1818 * float(_1749.y)) + (_1819 * float(_1755.y))))))) * _1879)))));
    _1897 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1821 * float(_1765.z)) + ((_1820 * float(_1760.z)) + ((_1818 * float(_1749.z)) + (_1819 * float(_1755.z))))))) * _1879)))));
    if (_1743 == 0.0f) {
      _1900 = dot(float3(_1895, _1896, _1897), float3(0.212671f, 0.71516f, 0.072169f));
      _1916 = ((min(_1900, _1808.y) / max(1e-06f, _1900)) * _1813) + saturate(1.0f - _1813);
      _1921 = saturate(((_1813 * 0.5f) * saturate(((_1808.x - _1900) * 2.0f) / max(1e-06f, _1808.x))) + _1836);  // [sem: expr_sat]
      _1922 = (_1916 * _1895);
      _1923 = (_1916 * _1896);
      _1924 = (_1916 * _1897);
    } else {
      _1921 = _1836;  // [sem: expr_sat]
      _1922 = _1895;
      _1923 = _1896;
      _1924 = _1897;
    }
    if (!_305) {
      _1929 = saturate(_1779 + 0.0625f);  // [sem: expr_sat]
    } else {
      _1929 = 0.0f;  // [sem: expr_sat]
    }
    _1936 = ((_1012 - _1922) * _1921) + _1922;
    _1937 = ((_1013 - _1923) * _1921) + _1923;
    _1938 = ((_1014 - _1924) * _1921) + _1924;
    __3__38__0__1__g_diffuseResultUAV[int2(_94, _96)] = float4((half)(half(_1936)), (half)(half(_1937)), (half)(half(_1938)), (half)(half(_1929)));
    _1946 = float(_1142);
    _1947 = float(_1143);
    _1948 = float(_1144);
    if ((_110.x & 123) == 51) {
      _1955 = saturate(((_1947 + _1946) + _1948) * 1.2f);  // [sem: expr_sat]
    } else {
      _1955 = 1.0f;  // [sem: expr_sat]
    }
    _1956 = float(_1140);
    _1962 = (0.7f / min(max(max(max(_1946, _1947), _1948), 0.01f), 0.7f)) * _1955;
    _1972 = (((_1962 * _1946) + -0.04f) * _1956) + 0.04f;
    _1973 = (((_1962 * _1947) + -0.04f) * _1956) + 0.04f;
    _1974 = (((_1962 * _1948) + -0.04f) * _1956) + 0.04f;
    _1975 = select(_1112, 1.0f, ((((float(_1023.y) * _913) + (float(_1016.y) * _912)) + (float(_1031.y) * _914)) + (float(_1039.y) * _915)));
    if (!_1112) {
      _1983 = saturate((((1.0f - (float(_1016.x) * _912)) - (float(_1023.x) * _913)) - (float(_1031.x) * _914)) - (float(_1039.x) * _915));
    } else {
      _1983 = 1.0f;  // [sem: expr_sat]
    }
    if (!or((_112 == 98), or((_202 == 96), (_112 == 108)))) {
      if ((uint)((int)(_112) + (int)(-105)) < (uint)2) {
        _1997 = _180;
        _2004 = (half)(select(or((_112 == 65), or((_112 == 107), _1997)), 0.0f, _1140));
      } else {
        if (!((uint)((int)(_112) + (int)(-11)) < (uint)9)) {
          _1997 = false;
          _2004 = (half)(select(or((_112 == 65), or((_112 == 107), _1997)), 0.0f, _1140));
        } else {
          _2004 = 0.0h;
        }
      }
    } else {
      _2004 = 0.0h;
    }
    _2005 = float(_1141);
    _2006 = max(0.1f, _2005);
    _2010 = (_1108 * _1108) + (_1106 * _1106);
    [branch]
    if (_1141 < 0.099975586h) {
      _2022 = ((__3__36__0__0__g_specularRayHitDistance.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_104, _105), 0.0f)).x);
    } else {
      _2022 = min(1000.0f, (sqrt(_2010 + (_1107 * _1107)) * 2.0f));
    }
    _2025 = _nearFarProj.x;
    _2026 = _2025 / (_2022 + _116);
    _2028 = _projToPrevProj[0].x;
    _2029 = _projToPrevProj[1].x;
    _2030 = _projToPrevProj[3].x;
    _2032 = _projToPrevProj[0].y;
    _2033 = _projToPrevProj[1].y;
    _2034 = _projToPrevProj[3].y;
    _2036 = _projToPrevProj[0].z;
    _2037 = _projToPrevProj[1].z;
    _2038 = _projToPrevProj[3].z;
    _2040 = _projToPrevProj[0].w;
    _2041 = _projToPrevProj[1].w;
    _2042 = _projToPrevProj[3].w;
    _2044 = mad(_2032, _1069, (_2028 * _1067));
    _2048 = mad(_2033, _1069, (_2029 * _1067));
    _2052 = mad(_2034, _1069, (_2030 * _1067));
    _2054 = mad(_2038, _2026, _2052) + _2042;
    _2062 = mad(_2038, _107.x, _2052) + _2042;
    _2063 = (mad(_2036, _107.x, _2044) + _2040) / _2062;
    _2064 = (mad(_2037, _107.x, _2048) + _2041) / _2062;
    _2065 = _2063 - _1067;
    _2066 = _2064 - _1069;
    _2067 = ((mad(_2036, _2026, _2044) + _2040) / _2054) - _2063;
    _2068 = ((mad(_2037, _2026, _2048) + _2041) / _2054) - _2064;
    _2075 = _renderParams.y;
    _2079 = select(or(_306, or(_203, (_2075 > 0.0f))), 1.0f, _1975);
    _2080 = _2079 * ((((_976.x * _913) + (_969.x * _912)) + (_986.x * _914)) + (_996.x * _915));
    _2081 = _2079 * ((((_976.y * _913) + (_969.y * _912)) + (_986.y * _914)) + (_996.y * _915));
    _2082 = _2079 * ((((_976.z * _913) + (_969.z * _912)) + (_986.z * _914)) + (_996.z * _915));
    _2083 = float(_2004);
    _2085 = _cavityParams.y;
    _2088 = min(max((_2085 + -1.0f), 0.0f), 2.0f);
    _2114 = saturate(saturate(1.0f - (((_2083 * _116) / max(0.001f, _1152)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_2088 * 0.075f)) + max(0.02f, _2005)) + (saturate(_116 * 0.025f) * 0.1f)) * min(max((_116 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_2083) * 0.75f)));
    if (_112 == 64) {
      _2123 = ((saturate(_116 * 0.25f) * (_2114 + -0.39990234f)) + 0.39990234f);
    } else {
      _2123 = _2114;
    }
    _2125 = (_2088 * 16.0f) + 16.0f;
    _2131 = select((_2088 > 1.0f), 0.0f, saturate((1.0f / _2125) * (_116 - _2125)));
    _2132 = (_112 == 105);
    if (_2132) {
      _2140 = 1.0f;
      _2144 = select((_112 == 65), 0.0f, _2140);
    } else {
      if (!_1112) {
        _2140 = select((_112 == 107), 1.0f, ((_2131 + _2123) - (_2131 * _2123)));
        _2144 = select((_112 == 65), 0.0f, _2140);
      } else {
        _2144 = 0.0f;
      }
    }
    _2146 = _lightingParams.y;
    _2150 = saturate(_116 * 0.0625f);  // [sem: expr_sat]
    _2154 = saturate(1.0f - (select((_2146 == 0.0f), 0.0f, _2144) * _2150)) * saturate(sqrt((_2068 * _2068) + (_2067 * _2067)));
    bool __defer_2143_2162 = false;
    if ((uint)_112 > (uint)50) {
      if (!or(((uint)_112 > (uint)67), (!_658))) {
        __defer_2143_2162 = true;
      } else {
        _2165 = _2006;
      }
    } else {
      if (_656) {
        __defer_2143_2162 = true;
      } else {
        _2165 = _2006;
      }
    }
    if (__defer_2143_2162) {
      _2165 = max(0.9f, _2006);
    }
    _2166 = _2165 * _2165;
    _2167 = _2166 * _2166;
    _2180 = (((_2167 * _1650) - _1650) * _1650) + 1.0f;
    _2181 = (((_2167 * _1674) - _1674) * _1674) + 1.0f;
    _2182 = (((_2167 * _1626) - _1626) * _1626) + 1.0f;
    _2183 = (((_2167 * _1602) - _1602) * _1602) + 1.0f;
    _2200 = select(_306, 1.0f, saturate((_2167 / (_2180 * _2180)) * _1650));
    _2201 = select(_306, 1.0f, saturate((_2167 / (_2181 * _2181)) * _1674));
    _2202 = select(_306, 1.0f, saturate((_2167 / (_2182 * _2182)) * _1626));
    _2203 = select(_306, 1.0f, saturate((_2167 / (_2183 * _2183)) * _1602));
    _2223 = (((((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1754, _1747, 0))).x) * saturate(_1704)) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1249, _1747, 0))).x) * saturate(_1702))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1754, _1250, 0))).x) * saturate(_1706))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1249, _1250, 0))).x) * saturate(_1708));
    _2239 = exp2(log2(saturate(max(((1.0f - _2006) * 0.75f), (1.0f - _1152)))) * 0.1f);
    _2241 = (_2006 * _2006) + 1.001f;
    _2257 = select(_306, 1.0f, saturate((_1797 * _1797) * exp2(((((_2154 * 40.0f) * ((_2239 + _2241) / (_2241 - _2239))) + 1.0f) * 0.5f) * log2(saturate(_2006 * 1.5f)))));
    if (or(((uint)((int)(_112) + (int)(-12)) < (uint)9), or((_112 == 40), (_1572 != 0)))) {
      _2271 = ((saturate(_116 * 0.005f) * (_2257 + -1.0f)) + 1.0f);
      _2272 = false;
      _2273 = max(0.25f, _2223);
    } else {
      _2271 = _2257;
      _2272 = true;
      _2273 = _2223;
    }
    _2274 = _1224 - _2065;
    _2275 = _1225 - _2066;
    if (or(_1372, and(_1174, _2272))) {
      _2288 = (31.0f - (saturate(sqrt((_2275 * _2275) + (_2274 * _2274)) * 200.0f) * 24.0f));
    } else {
      _2288 = 63.0f;
    }
    _2293 = (_2006 * 3.0f) * saturate(1.0f - (_2154 * 20.0f));
    if (_1372) {
      _2297 = max(3.0f, _2293);
    } else {
      _2297 = _2293;
    }
    _2307 = _renderParams.z;
    if (_2307 > 0.0f) {
      _2314 = saturate((_2154 * 200.0f) + 0.125f);  // [sem: expr_sat]
    } else {
      _2314 = 0.0f;  // [sem: expr_sat]
    }
    _2315 = max(max(saturate(_1746), min(0.25f, saturate(max(0.0f, (1.0f / (max(_2297, ((_2273 * _2271) * _2288)) + 1.0f)))))), _2314);
    [branch]
    if (_1112) {
      _2322 = _bufferSizeAndInvSize.x;
      _2323 = _bufferSizeAndInvSize.y;
      _2326 = (_2322 * ((_2065 * 0.5f) + _104)) + -0.5f;
      _2327 = (_2323 * (_105 - (_2066 * 0.5f))) + -0.5f;
      _2330 = (int)(floor(_2326));
      _2331 = (int)(floor(_2327));
      _2332 = (float)((int)(_2330));
      _2333 = (float)((int)(_2331));
      _2334 = _2326 - _2332;
      _2335 = _2327 - _2333;
      _2336 = 1.0f - _2334;
      _2337 = 1.0f - _2335;
      _2338 = _2337 * _2336;
      _2339 = _2337 * _2334;
      _2340 = _2336 * _2335;
      _2341 = _2335 * _2334;
      [branch]
      if (_306) {
        _2344 = _bufferSizeAndInvSize.w;
        _2347 = _bufferSizeAndInvSize.z;
        _2363 = __3__36__0__0__g_stencilPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(((_2332 + 0.5f) * _2347), ((_2333 + 0.5f) * _2344)));
        _2370 = mad(_2363.w, 16777216, mad(_2363.z, 65536, mad(_2363.y, 256, _2363.x)));
        _2399 = saturate(((float)((bool)(and(((uint)(_2370 & 24) > (uint)23), ((_2370 & 127) != 24))))) * saturate((_2200 * _1568) * _2340));
        _2400 = saturate(((float)((bool)(and(((uint)(_2370 & 6144) > (uint)5888), ((_2370 & 32512) != 6144))))) * saturate((_2201 * _1569) * _2341));
        _2401 = saturate(((float)((bool)(and(((uint)(_2370 & 1572864) > (uint)1507328), ((_2370 & 8323072) != 1572864))))) * saturate((_2202 * _1570) * _2339));
        _2402 = saturate(((float)((bool)(and(((uint)(_2370 & 402653184) > (uint)385875968), ((_2370 & 2130706432) != 402653184))))) * saturate((_2203 * _1571) * _2338));
        _2426 = max(saturate(min(max(((_1139 / ((_624 * 0.005f) + 1.0f)) + (_2154 * 500.0f)), 0.03125f), 0.5f) + _2315), saturate(1.0f - dot(float4(_2399, _2400, _2401, _2402), float4(1.0f, 1.0f, 1.0f, 1.0f))));
        _2427 = _2330;
        _2428 = _2331;
        _2429 = _2399;  // [sem: expr_sat]
        _2430 = _2400;  // [sem: expr_sat]
        _2431 = _2401;  // [sem: expr_sat]
        _2432 = _2402;  // [sem: expr_sat]
      } else {
        _2426 = (saturate((sqrt((_2066 * _2066) + (_2065 * _2065)) * 50.0f) + 0.125f) * 0.875f);
        _2427 = _2330;
        _2428 = _2331;
        _2429 = _2340;  // [sem: expr_sat]
        _2430 = _2341;  // [sem: expr_sat]
        _2431 = _2339;  // [sem: expr_sat]
        _2432 = _2338;  // [sem: expr_sat]
      }
    } else {
      _2426 = _2315;
      _2427 = _1249;
      _2428 = _1250;
      _2429 = saturate(_2200 * _1702);  // [sem: expr_sat]
      _2430 = saturate(_2201 * _1704);  // [sem: expr_sat]
      _2431 = saturate(_2202 * _1706);  // [sem: expr_sat]
      _2432 = saturate(_2203 * _1708);  // [sem: expr_sat]
    }
    _2433 = (uint)((uint)(_2428)) + (uint)(1);
    _2435 = __3__36__0__0__g_specularResultPrev.Load(int3(_2427, _2433, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2448 = ((float)((bool)(!(_1112 ^ ((half)(_2435.w) < 0.0h))))) * _2429;
    _2454 = (uint)((uint)(_2427)) + (uint)(1);
    _2455 = __3__36__0__0__g_specularResultPrev.Load(int3(_2454, _2433, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2468 = ((float)((bool)(!(_1112 ^ ((half)(_2455.w) < 0.0h))))) * _2430;
    _2478 = __3__36__0__0__g_specularResultPrev.Load(int3(_2454, _2428, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2491 = ((float)((bool)(!(_1112 ^ ((half)(_2478.w) < 0.0h))))) * _2431;
    _2501 = __3__36__0__0__g_specularResultPrev.Load(int3(_2427, _2428, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2514 = ((float)((bool)(!(_1112 ^ ((half)(_2501.w) < 0.0h))))) * _2432;
    _2532 = -0.0f - min(0.0f, (-0.0f - ((((_2448 * float(_2435.x)) + (_2468 * float(_2455.x))) + (_2491 * float(_2478.x))) + (_2514 * float(_2501.x)))));
    _2533 = -0.0f - min(0.0f, (-0.0f - ((((_2448 * float(_2435.y)) + (_2468 * float(_2455.y))) + (_2491 * float(_2478.y))) + (_2514 * float(_2501.y)))));
    _2534 = -0.0f - min(0.0f, (-0.0f - ((((_2448 * float(_2435.z)) + (_2468 * float(_2455.z))) + (_2491 * float(_2478.z))) + (_2514 * float(_2501.z)))));
    _2543 = max(_2426, select(_1372, 0.0f, (saturate(max(0.0f, saturate(((1.0f - _1975) - _1983) * 2.0f))) * 0.25f)));
    if (!or(_1112, (!(_2075 == 0.0f)))) {
      _2547 = dot(float3(_2532, _2533, _2534), float3(0.212671f, 0.71516f, 0.072169f));
      _2548 = dot(float3(_2080, _2081, _2082), float3(0.212671f, 0.71516f, 0.072169f));
      _2550 = 1.0f / max(1e-06f, _2548);
      _2557 = ((min(_2547, _1808.z) / max(1e-09f, _2547)) * _1813) + saturate(1.0f - _1813);
      _2589 = max(max(max(_2543, ((_1813 * 0.5f) * saturate((((_2005 * 1000.0f) * _2154) * ((float(1.0h / ((half)(8.0h - ((half)(_1141 * 7.0h))))) * _1808.z) - _2547)) / max(1e-06f, _1808.z)))), (saturate(((_2547 - _2548) * _2154) * _2550) * 0.875f)), (saturate((_2547 - (_2548 * 4.0f)) * _2550) * 0.25f));
      _2590 = (_2557 * _2532);
      _2591 = (_2557 * _2533);
      _2592 = (_2557 * _2534);
    } else {
      _2589 = _2543;
      _2590 = _2532;
      _2591 = _2533;
      _2592 = _2534;
    }
    _2595 = _temporalReprojectionParams.w;
    _2597 = _environmentLightingHistory[1].w;
    _2604 = dot(float4(_2448, _2468, _2491, _2514), float4(1.0f, 1.0f, 1.0f, 1.0f));
    _2608 = (1.0f / max(((_2150 * 0.000999f) + 1e-06f), _2604)) * (1.0f - saturate(max(min(0.875f, _2589), (_2597 + _2595))));
    _2609 = _2608 * _1879;
    _2616 = saturate(1.0f - (_2608 * _2604));  // [sem: expr_sat]
    _2624 = (_2616 * max(0.001f, _1983)) - (_2608 * min(0.0f, (-0.0f - ((((_2448 * abs(float(_2435.w))) + (_2468 * abs(float(_2455.w)))) + (_2491 * abs(float(_2478.w)))) + (_2514 * abs(float(_2501.w)))))));
    _2634 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2609 * _2590) + (_2616 * _2080)))));
    _2635 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2609 * _2591) + (_2616 * _2081)))));
    _2636 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2609 * _2592) + (_2616 * _2082)))));
    __3__38__0__1__g_specularResultUAV[int2(_94, _96)] = float4((half)(half(_2634)), (half)(half(_2635)), (half)(half(_2636)), (half)(half(select(_1112, (-0.0f - _2624), _2624))));
    __3__38__0__1__g_specularSampleCountUAV[int2(_94, _96)] = saturate((_2273 * 0.984375f) + 0.015625f);
    _2648 = select(_1112, 0.0f, _2624);
    _2653 = float(half(lerp(_2648, 1.0f, _2005)));
    _2654 = (_202 == 64);
    _2656 = ((int)(uint)(_181)) ^ 1;
    if ((_2656 & ((int)(uint)(_2654))) == 0) {
      _2672 = saturate(exp2((_2653 * _2653) * (_116 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _2662 = _cavityParams.z;
      _2672 = select((_2662 > 0.0f), 0.0f, 1.0f);  // [sem: expr_sat]
    }
    _2674 = _cavityParams.x;
    _2675 = (_2674 == 0.0f);
    _2676 = select(_2675, 1.0f, _2672);
    if (_2654) {
      _2682 = (_2676 * _1972);
      _2683 = (_2676 * _1973);
      _2684 = (_2676 * _1974);
    } else {
      _2682 = _1972;
      _2683 = _1973;
      _2684 = _1974;
    }
    _2689 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1152), (1.0f - _2653)), 0.0f);
    _2700 = select(or(_2654, _1112), 1.0f, _2676) * _1878;
    if ((uint)_1371 > (uint)16) {
      if (and((_112 != 7), (!or((_112 == 6), or((_202 == 106), or(((uint)((int)(_112) + (int)(-27)) < (uint)2), or((_112 == 26), or(_1112, _2132)))))))) {
        _2731 = exp2(log2(_2648) * (saturate(_116 * 0.03125f) + 1.0f));
        _2733 = _viewPos.x;
        _2734 = _viewPos.y;
        _2735 = _viewPos.z;
        _2740 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_104, _105), 0.0f);  // [sem: _3__36__0__0__g_puddleMask_sampleLod]
        bool __branch_chain_2725;
        if (or((_112 == 15), or((_202 == 12), ((_110.x & 124) == 16)))) {
          _2759 = false;
          _2760 = true;
          __branch_chain_2725 = true;
        } else {
          if (!((uint)_112 > (uint)10)) {
            _2759 = true;
            _2760 = _2132;
            __branch_chain_2725 = true;
          } else {
            if ((uint)_112 < (uint)20) {
              _2759 = false;
              _2760 = _2132;
              __branch_chain_2725 = true;
            } else {
              if (!(_112 == 97)) {
                _2759 = (_112 != 107);
                _2760 = _2132;
                __branch_chain_2725 = true;
              } else {
                _2957 = _1956;
                _2958 = _2005;
                _2959 = _1946;
                _2960 = _1947;
                _2961 = _1948;
                __branch_chain_2725 = false;
              }
            }
          }
        }
        if (__branch_chain_2725) {
          if (_2740.w < 1.0f) {
            _2764 = _weatherCheckFlag;
            if ((_2764 & 5) == 5) {
              if (_2740.y < 1.0f) {
                _2770 = (_112 == 36);
                if (!_2770) {
                  _2773 = _climateTextureSize.x;
                  _2774 = _climateTextureSize.y;
                  _2780 = _climateTextureOnePixelMeter.x;
                  _2781 = _climateTextureOnePixelMeter.y;
                  _2792 = __3__36__0__0__g_climateSandTex.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_2773) >> 1))) + ((_2733 + _1106) / _2780)) / ((float)((int)(_2773)))), (1.0f - ((((float)((int)((int)(_2774) >> 1))) + ((_2735 + _1108) / _2781)) / ((float)((int)(_2774)))))), 0.0f);
                  _2798 = _2792.x;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2799 = _2792.y;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2800 = _2792.z;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2801 = _2792.w;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                } else {
                  _2798 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2799 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2800 = 0.1f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2801 = 0.5f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                }
                _2803 = _paramGlobalSand.x;
                _2805 = _paramGlobalSand.y;
                _2808 = 1.0f - saturate(((_2734 + _1107) - _2803) / _2805);
                if (!(_2808 <= 0.0f)) {
                  _2811 = saturate(_2731);  // [sem: _2731_sat]
                  _2824 = ((_2799 * 0.33951f) + (_2798 * 0.61312f)) + (_2800 * 0.04737f);
                  _2825 = ((_2799 * 0.91636f) + (_2798 * 0.0702f)) + (_2800 * 0.01345f);
                  _2826 = ((_2799 * 0.10958f) + (_2798 * 0.02062f)) + (_2800 * 0.8698f);
                  _2831 = select(_2760, 1.0f, ((float)((bool)(saturate(dot(float3(_714, _715, _716), float3(0.0f, 1.0f, 0.0f))) > 0.5f))));
                  _2833 = _enableSandAO;
                  bool __defer_2810_2866 = false;
                  if (_2833 == 1) {
                    _2836 = 1.0f - _2740.x;  // [sem: _3__36__0__0__g_puddleMask_sampleLod_derived]
                    if (_2770) {
                      _2867 = ((((_2836 * 10.0f) * _2801) * _2808) * _2811);
                      __defer_2810_2866 = true;
                    } else {
                      _2847 = saturate(_2801 + -0.5f);  // [sem: expr_sat]
                      _2870 = _2824;
                      _2871 = _2825;
                      _2872 = _2826;
                      _2873 = ((((_2847 * 2.0f) * max((_2831 * _2740.x), min((_2811 * ((_2740.x * 7.0f) + 3.0f)), (_2847 * 40.0f)))) + (((_2836 * 10.0f) * _2811) * saturate((0.5f - _2801) * 2.0f))) * _2808);
                    }
                  } else {
                    _2865 = ((_2808 * _2801) * _2740.x) * _2831;
                    if (_2770) {
                      _2867 = _2865;
                      __defer_2810_2866 = true;
                    } else {
                      _2870 = _2824;
                      _2871 = _2825;
                      _2872 = _2826;
                      _2873 = _2865;  // [sem: _2867_sat]
                    }
                  }
                  if (__defer_2810_2866) {
                    _2870 = _2824;
                    _2871 = _2825;
                    _2872 = _2826;
                    _2873 = saturate(_2867);  // [sem: _2867_sat]
                  }
                } else {
                  _2870 = 0.0f;
                  _2871 = 0.0f;
                  _2872 = 0.0f;
                  _2873 = 0.0f;  // [sem: _2867_sat]
                }
                _2877 = ((1.0f - _2740.w) * (1.0f - _2740.y)) * _2873;
                _2878 = (_2877 > 0.0001f);
                if (_2878) {
                  if (_2760) {
                    _2881 = saturate(_2877);  // [sem: _2877_sat]
                    _2908 = (((sqrt(_2870 * _1946) - _1946) * _2881) + _1946);
                    _2909 = (((sqrt(_2871 * _1947) - _1947) * _2881) + _1947);
                    _2910 = (((sqrt(_2872 * _1948) - _1948) * _2881) + _1948);
                  } else {
                    _2908 = ((_2877 * (_2870 - _1946)) + _1946);
                    _2909 = ((_2877 * (_2871 - _1947)) + _1947);
                    _2910 = ((_2877 * (_2872 - _1948)) + _1948);
                  }
                } else {
                  _2908 = _1946;
                  _2909 = _1947;
                  _2910 = _1948;
                }
                if (and(_2770, _2878)) {
                  if (_2760) {
                    _2925 = (((sqrt(_2005 * 0.25f) - _2005) * saturate(_2877)) + _2005);
                    _2926 = _2908;
                    _2927 = _2909;
                    _2928 = _2910;
                  } else {
                    _2925 = ((_2877 * (0.25f - _2005)) + _2005);
                    _2926 = _2908;
                    _2927 = _2909;
                    _2928 = _2910;
                  }
                } else {
                  _2925 = _2005;
                  _2926 = _2908;
                  _2927 = _2909;
                  _2928 = _2910;
                }
              } else {
                _2925 = _2005;
                _2926 = _1946;
                _2927 = _1947;
                _2928 = _1948;
              }
              _2929 = saturate(_2926);  // [sem: _2926_sat]
              _2930 = saturate(_2927);  // [sem: _2927_sat]
              _2931 = saturate(_2928);  // [sem: _2928_sat]
              _2936 = (_2925 * (1.0f - _2731)) + _2731;
              _2939 = ((_2925 - _2936) * _2740.y) + _2936;
              _2946 = (((_2731 * _2731) * _2740.z) * ((float)((bool)(_2759)))) * saturate(dot(float3(_714, _715, _716), float3(0.0f, 1.0f, 0.0f)));
              _2947 = _2946 * -0.5f;
              _2957 = (_1956 - (_2731 * _1956));
              _2958 = (_2939 - (_2946 * _2939));
              _2959 = ((_2947 * _2929) + _2929);
              _2960 = ((_2947 * _2930) + _2930);
              _2961 = ((_2947 * _2931) + _2931);
            } else {
              _2957 = _1956;
              _2958 = _2005;
              _2959 = _1946;
              _2960 = _1947;
              _2961 = _1948;
            }
          } else {
            _2957 = _1956;
            _2958 = _2005;
            _2959 = _1946;
            _2960 = _1947;
            _2961 = _1948;
          }
        }
        _2968 = (half)(half(_2957));
        _2969 = (half)(half(_2958));
        _2970 = (half)(half(_2959));
        _2971 = (half)(half(_2960));
        _2972 = (half)(half(_2961));
        _2973 = _2731;
      } else {
        _2968 = _1140;
        _2969 = _1141;
        _2970 = _1142;
        _2971 = _1143;
        _2972 = _1144;
        _2973 = _2648;
      }
    } else {
      _2968 = _1140;
      _2969 = _1141;
      _2970 = _1142;
      _2971 = _1143;
      _2972 = _1144;
      _2973 = _2648;
    }
    _2975 = __3__36__0__0__g_sceneShadowColor.Load(int3(_94, _96, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    _2979 = float(_2975.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _2980 = float(_2975.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _2981 = float(_2975.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    [branch]
    if (_1112) {
      _2984 = __3__36__0__0__g_sceneNormal.Load(int3(_94, _96, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      _3000 = min(1.0f, ((((float)((uint)((uint)(_2984.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3001 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2984.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3002 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2984.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3004 = rsqrt(dot(float3(_3000, _3001, _3002), float3(_3000, _3001, _3002)));  // [sem: invLength]
      _3012 = (half)(half(_3004 * _3000));
      _3013 = (half)(half(_3004 * _3001));
      _3014 = (half)(half(_3004 * _3002));
    } else {
      _3012 = _278;
      _3013 = _279;
      _3014 = _280;
    }
    _3016 = _sunDirection.y;
    _3017 = (_3016 > 0.0f);
    bool __branch_chain_3011;
    if (_3017) {
      __branch_chain_3011 = true;
    } else {
      _3020 = _moonDirection.y;
      if (_3016 > _3020) {
        __branch_chain_3011 = true;
      } else {
        __branch_chain_3011 = false;
      }
    }
    if (__branch_chain_3011) {
      _3023 = _sunDirection.x;
      _3024 = _sunDirection.z;
      _3029 = _3023;
      _3030 = _3016;
      _3031 = _3024;
    } else {
      _3026 = _moonDirection.x;
      _3027 = _moonDirection.z;
      _3029 = _3026;
      _3030 = _3020;
      _3031 = _3027;
    }
    bool __defer_3028_3036 = false;
    if (_3017) {
      __defer_3028_3036 = true;
    } else {
      _3034 = _moonDirection.y;
      if (_3016 > _3034) {
        __defer_3028_3036 = true;
      } else {
        _3072 = _precomputedAmbient7.w;
        _3074 = _underwaterLightExtinction;
        if (!(_3074 == 0.0f)) {
          _3078 = _atmosphereSeaBaseline;
          _3080 = _viewPos.y;
          _3081 = _underwaterExtinctionStartDepth;
          _3084 = _underwaterExtinctionEndDepth;
          _3089 = saturate(((_3078 - _3081) - _3080) / (_3084 - _3081));  // [sem: expr_sat]
        } else {
          _3089 = 0.0f;  // [sem: expr_sat]
        }
        _3091 = _underwatertExtinctionScale.x;
        _3096 = _exposure0.x;
        _3098 = _inverseExposureBoostMax;
        _3104 = _moonDirection.x;
        _3105 = _moonDirection.z;
        _3106 = _sunDirection.x;
        _3107 = _sunDirection.z;
        _3113 = ((exp2(((-0.0f - ((_3074 * _3089) * _3091)) / min(_3098, max(1.0f, _3096))) * 1.442695f) * _3072) * (0.5f - (dot(float3(_3106, _3016, _3107), float3(_3104, _3034, _3105)) * 0.5f)));
      }
    }
    if (__defer_3028_3036) {
      _3038 = _precomputedAmbient7.y;
      _3040 = _underwaterLightExtinction;
      if (!(_3040 == 0.0f)) {
        _3044 = _atmosphereSeaBaseline;
        _3046 = _viewPos.y;
        _3047 = _underwaterExtinctionStartDepth;
        _3050 = _underwaterExtinctionEndDepth;
        _3055 = saturate(((_3044 - _3047) - _3046) / (_3050 - _3047));  // [sem: expr_sat]
      } else {
        _3055 = 0.0f;  // [sem: expr_sat]
      }
      _3057 = _underwatertExtinctionScale.x;
      _3062 = _exposure0.x;
      _3064 = _inverseExposureBoostMax;
      _3113 = (exp2(((-0.0f - ((_3040 * _3055) * _3057)) / min(_3064, max(1.0f, _3062))) * 1.442695f) * _3038);
    }
    _3115 = _earthRadius;
    _3117 = _viewPos.x;
    _3118 = _viewPos.y;
    _3119 = _viewPos.z;
    _3120 = _3117 + _1106;
    _3122 = (_3115 + _1107) + _3118;
    _3123 = _3119 + _1108;
    _3129 = sqrt(((_3120 * _3120) + (_3122 * _3122)) + (_3123 * _3123));
    _3134 = dot(float3((_3120 / _3129), (_3122 / _3129), (_3123 / _3129)), float3(_3029, _3030, _3031));
    _3136 = _atmosphereThickness;
    _3140 = min(max(((_3129 - _3115) / _3136), 16.0f), (_3136 + -16.0f));
    _3148 = max(_3140, 0.0f);
    _3155 = (-0.0f - sqrt((_3148 + (_3115 * 2.0f)) * _3148)) / (_3148 + _3115);
    if (_3134 > _3155) {
      _3178 = ((exp2(log2(saturate((_3134 - _3155) / (1.0f - _3155))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _3178 = ((exp2(log2(saturate((_3155 - _3134) / (_3155 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    _3182 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_3140 + -16.0f) / (_3136 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _3178), 0.0f);
    _3186 = _rayleighScatteringColor;
    _3199 = _mieAerosolDensity;
    _3200 = _mieAerosolAbsorption;
    _3204 = ((_3182.y * 2e-05f) * _3199) * (_3200 + 1.0f);
    _3206 = _ozoneRatio;
    _3222 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_3186)) >> 16) & 255)))) * 1.9607843e-07f) + (_3206 * 2.0556001e-06f)) * _3182.x) + _3204) * -1.442695f);
    _3223 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_3186)) >> 8) & 255)))) * 1.9607843e-07f) + (_3206 * 4.9788005e-06f)) * _3182.x) + _3204) * -1.442695f);
    _3224 = exp2(((((_3206 * 2.1360002e-07f) + (((float)((uint)((uint)(_3186 & 255)))) * 1.9607843e-07f)) * _3182.x) + _3204) * -1.442695f);
    _3240 = sqrt(_2010);
    _3242 = _cloudAltitude;
    _3248 = (_3242 - (max(((_3240 * _3240) + -400000.0f), 0.0f) * 1e-06f)) - _3118;
    _3256 = _cloudThickness;
    _3260 = (_3256 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_3030 > 0.0f))) - (int)((int)(uint)((int)(_3030 < 0.0f)))))) * 0.5f))) + _3248;
    if (_1107 < _3248) {
      _3263 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3029, _3030, _3031));
      _3269 = select((abs(_3263) < 1e-08f), 1e+08f, ((_3260 - dot(float3(0.0f, 1.0f, 0.0f), float3(_1106, _1107, _1108))) / _3263));
      _3275 = ((_3269 * _3029) + _1106);
      _3276 = _3260;
      _3277 = ((_3269 * _3031) + _1108);
    } else {
      _3275 = _1106;
      _3276 = _1107;
      _3277 = _1108;
    }
    _3288 = _cloudScatteringCoefficient;
    _3289 = _distanceScale;
    _3297 = saturate(abs(_3030) * 4.0f);  // [sem: expr_sat]
    _3299 = (_3297 * _3297) * exp2(((_3289 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_3275 * 5e-05f) + 0.5f), ((_3276 - _3248) / _3256), ((_3277 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_3288 / _3289));
    _3306 = ((1.0f - _3299) * saturate(((_1107 - _3256) - _3248) * 0.1f)) + _3299;
    _3307 = _3306 * (((_3223 * 0.33951f) + (_3222 * 0.61312f)) + (_3224 * 0.04737f));
    _3308 = _3306 * (((_3223 * 0.91636f) + (_3222 * 0.0702f)) + (_3224 * 0.01345f));
    _3309 = _3306 * (((_3223 * 0.10958f) + (_3222 * 0.02062f)) + (_3224 * 0.8698f));
    _3326 = _lightingParams.x;
    if (!(_610) || !(or(((uint)_112 < (uint)20), (_112 == 107)))) {
      _3334 = (_112 == 20);
    } else {
      _3334 = true;
    }
    if (_112 == 19) {
      _3343 = true;
      _3346 = _3343;
      _3347 = (_112 == 106);
    } else {
      _3337 = (_112 == 107);
      if (!or((_202 == 26), or(_2132, (_112 == 28)))) {
        _3343 = _3337;
        _3346 = _3343;
        _3347 = (_112 == 106);
      } else {
        _3346 = _3337;
        _3347 = true;
      }
    }
    _3348 = float(_3012);
    _3349 = float(_3013);
    _3350 = float(_3014);
    if (_112 == 97) {
      _3361 = ((int)((uint)((uint)((int)(min16uint)((int)(((int)(((uint16_t)(__3__36__0__0__g_sceneDecalMask.Load(int3(_94, _96, 0)))).x)) & 2)))) >> 1) + (int)(97));
    } else {
      _3361 = _112;
    }
    _3364 = (_3361 == 40);
    _3368 = float(saturate(_200));
    _3369 = _3368 * _3368;
    _3370 = _3369 * _3369;
    _3371 = _3370 * _3370;
    _3373 = _bufferSizeAndInvSize.z;
    _3374 = _bufferSizeAndInvSize.w;
    _3382 = ((_3371 * _3371) * select(or(or(_306, or(_3346, _3347)), _3364), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_3373 * _99), (_3374 * _100)), 0.0f))).y);
    _3387 = _3348 - (_3382 * _3348);
    _3388 = (_3382 * (1.0f - _3349)) + _3349;
    _3389 = _3350 - (_3382 * _3350);
    _3391 = rsqrt(dot(float3(_3387, _3388, _3389), float3(_3387, _3388, _3389)));  // [sem: invLength]
    _3392 = _3387 * _3391;
    _3393 = _3388 * _3391;
    _3394 = _3389 * _3391;
    bool __branch_chain_3360;
    if (_3017) {
      __branch_chain_3360 = true;
    } else {
      _3397 = _moonDirection.y;
      if (_3016 > _3397) {
        __branch_chain_3360 = true;
      } else {
        __branch_chain_3360 = false;
      }
    }
    if (__branch_chain_3360) {
      _3400 = _sunDirection.x;
      _3401 = _sunDirection.z;
      _3406 = _3400;
      _3407 = _3016;
      _3408 = _3401;
    } else {
      _3403 = _moonDirection.x;
      _3404 = _moonDirection.z;
      _3406 = _3403;
      _3407 = _3397;
      _3408 = _3404;
    }
    _3409 = _3326 * _3113;
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The game converts the direct beam's transmittance to working space a second time
    //              here: _3307/_3308/_3309 are already the working-space result of that same matrix
    //              applied to the exp2 transmittance triple, scaled by the cloud blend. The matrix
    //              has unit row sums, so applying it twice preserves luminance and only desaturates,
    //              most visibly at low sun where the beam is strongly tinted. On uses the single
    //              conversion so low-sun light keeps the colour of the sky it arrives through.
    _3410 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_3307 * _3409) : ((((_3307 * 0.61312f) + (_3308 * 0.33951f)) + (_3309 * 0.04737f)) * _3409);
    _3411 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_3308 * _3409) : ((((_3307 * 0.0702f) + (_3308 * 0.91636f)) + (_3309 * 0.01345f)) * _3409);
    _3412 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_3309 * _3409) : ((((_3307 * 0.02062f) + (_3308 * 0.10958f)) + (_3309 * 0.8698f)) * _3409);
    // RenoDX: <<< [Patch: DirectLightMatrixFix]
    _3413 = _3406 - _1145;
    _3414 = _3407 - _1147;
    _3415 = _3408 - _1149;
    _3417 = rsqrt(dot(float3(_3413, _3414, _3415), float3(_3413, _3414, _3415)));  // [sem: invLength]
    _3418 = _3417 * _3413;
    _3419 = _3417 * _3414;
    _3420 = _3417 * _3415;
    _3421 = dot(float3(_3348, _3349, _3350), float3(_3406, _3407, _3408));
    _3422 = dot(float3(_3392, _3393, _3394), float3(_3406, _3407, _3408));
    _3424 = saturate(dot(float3(_3392, _3393, _3394), float3(_1146, _1148, _1150)));  // [sem: expr_sat]
    _3426 = saturate(dot(float3(_3392, _3393, _3394), float3(_3418, _3419, _3420)));  // [sem: expr_sat]
    _3429 = saturate(dot(float3(_3406, _3407, _3408), float3(_3418, _3419, _3420)));  // [sem: expr_sat]
    _3431 = float(max(0.010002136h, _2969));
    _3432 = saturate(_3421);  // [sem: _3421_sat]
    _3433 = _3431 * _3431;
    _3434 = _3433 * _3433;
    _3435 = 1.0f - _3434;
    _3436 = 1.0f - _3429;
    _3437 = _3436 * _3436;
    _3440 = ((_3437 * _3437) * _3436) + _3429;
    _3441 = 1.0f - _3432;
    _3442 = _3441 * _3441;
    _3447 = 1.0f - _3424;
    _3448 = _3447 * _3447;
    _3476 = saturate((_3432 * 0.31830987f) * ((((((1.0f - ((_3442 * _3442) * (_3441 * 0.75f))) * (1.0f - ((_3448 * _3448) * (_3447 * 0.75f)))) - _3440) * saturate((_3435 * 2.2f) + -0.5f)) + _3440) + ((exp2(-0.0f - (max(((_3435 * 73.2f) + -21.2f), 8.9f) * sqrt(_3426))) * _3429) * ((((_3435 * 34.5f) + -59.0f) * _3435) + 24.5f))));
    _3477 = (_3361 == 108);
    _3478 = _3361 & 126;
    bool __branch_chain_3405;
    if (or((_3361 == 98), or(_3477, (_3478 == 96)))) {
      _3490 = true;
      __branch_chain_3405 = true;
    } else {
      if ((uint)((int)(_3361) + (int)(-105)) < (uint)2) {
        _3490 = _180;
        __branch_chain_3405 = true;
      } else {
        if (!((uint)((int)(_3361) + (int)(-11)) < (uint)9)) {
          _3490 = false;
          __branch_chain_3405 = true;
        } else {
          __branch_chain_3405 = false;
        }
      }
    }
    if (__branch_chain_3405) {
      if (or((_3361 == 65), or((_3361 == 107), _3490))) {
        _3498 = 0.0f;
      } else {
        _3498 = float(_2968);
      }
    } else {
      _3498 = 0.0f;
    }
    _3500 = ((_3361 & 123) == 51);
    _3501 = float(_2970);
    _3502 = float(_2971);
    _3503 = float(_2972);
    if (_3500) {
      _3510 = saturate(((_3502 + _3501) + _3503) * 1.2f);  // [sem: expr_sat]
    } else {
      _3510 = 1.0f;  // [sem: expr_sat]
    }
    _3516 = (0.7f / min(max(max(max(_3501, _3502), _3503), 0.01f), 0.7f)) * _3510;
    _3526 = (((_3516 * _3501) + -0.04f) * _3498) + 0.04f;
    _3527 = (((_3516 * _3502) + -0.04f) * _3498) + 0.04f;
    _3528 = (((_3516 * _3503) + -0.04f) * _3498) + 0.04f;
    _3529 = float(_2969);
    _3530 = (_3478 == 64);
    _3533 = ((((int)(uint)(_3530)) & _2656) == 0);
    if (_3533) {
      _3545 = saturate(exp2((_3529 * _3529) * (_116 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3535 = _cavityParams.z;
      _3545 = select((_3535 > 0.0f), 0.0f, 1.0f);  // [sem: expr_sat]
    }
    _3546 = select(_2675, 1.0f, _3545);
    if (_3530) {
      _3552 = (_3546 * _3526);
      _3553 = (_3546 * _3527);
      _3554 = (_3546 * _3528);
    } else {
      _3552 = _3526;
      _3553 = _3527;
      _3554 = _3528;
    }
    _3557 = saturate(1.0f - saturate(dot(float3(_1146, _1148, _1150), float3(_3418, _3419, _3420))));  // [sem: expr_sat]
    _3558 = _3557 * _3557;
    _3560 = (_3558 * _3558) * _3557;
    _3563 = _3560 * saturate(_3553 * 50.0f);
    _3564 = 1.0f - _3560;
    if (!_306) {
      _3572 = saturate(_3422);  // [sem: _3422_sat]
      _3573 = 1.0f - _3433;
      _3585 = (((_3434 * _3426) - _3426) * _3426) + 1.0f;
      _3589 = (_3434 / ((_3585 * _3585) * 3.1415927f)) * (0.5f / ((((_3573 * _3424) + _3433) * _3422) + (((_3573 * _3422) + _3433) * _3424)));
      _3603 = ((_3572 * _2979) * max((_3589 * ((_3564 * _3552) + _3563)), 0.0f));
      _3604 = ((_3572 * _2980) * max((_3589 * ((_3564 * _3553) + _3563)), 0.0f));
      _3605 = ((_3572 * _2981) * max((_3589 * ((_3564 * _3554) + _3563)), 0.0f));
    } else {
      _3603 = 0.0f;
      _3604 = 0.0f;
      _3605 = 0.0f;
    }
    if (or(_3334, (_3478 == 6))) {
      _3614 = ((max(0.0f, (0.3f - _3421)) * 0.23190688f) + _3476);
    } else {
      _3614 = _3476;
    }
    if (_3364) {
      _3621 = max(0.0f, (0.3f - _3421)) * 0.23190688f;
      _3629 = ((_3621 + _3614) * _2979);
      _3630 = ((_3621 + _3614) * _2980);
      _3631 = ((_3621 + _3614) * _2981);
    } else {
      _3629 = (_2979 * _3614);
      _3630 = (_2980 * _3614);
      _3631 = (_2981 * _3614);
    }
    _3635 = (_3629 * _3410) + (_1936 * _1878);
    _3636 = (_3630 * _3411) + (_1937 * _1878);
    _3637 = (_3631 * _3412) + (_1938 * _1878);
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
          float3(_1146, _1148, _1150),
          float3(_3406, _3407, _3408),
          float3(_3348, _3349, _3350),
          _3421,
          float3(_2979, _2980, _2981),
          float3(_3410, _3411, _3412));
      _3635 += _rndx_ft.x;
      _3636 += _rndx_ft.y;
      _3637 += _rndx_ft.z;
    }
    // RenoDX: <<< [Patch: FoliageTransmission]
    _3639 = _frameNumber.x;
    _3640 = (uint)((uint)(_3639)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_3640)) + (uint)((uint)(_94)))) | (int)((int)((uint)((uint)(_3640)) + (uint)((uint)(_96))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_94) >> 5), ((int)(_96) >> 5))] = float4((half)(half(_3635)), (half)(half(_3636)), (half)(half(_3637)), 1.0f);
    }
    _3655 = ((uint)(_3361 & 24) > (uint)23);
    if (_3533) {
      _3672 = saturate(exp2((_3529 * _3529) * (_116 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3662 = _cavityParams.z;
      _3672 = select((_3662 > 0.0f), select(_181, 0.0f, _1138), 1.0f);  // [sem: expr_sat]
    }
    _3674 = _cavityParams.x;
    _3679 = _underwaterLightExtinction;
    if (!(_3679 == 0.0f)) {
      _3683 = _atmosphereSeaBaseline;
      _3685 = _viewPos.y;
      _3686 = _underwaterExtinctionStartDepth;
      _3689 = _underwaterExtinctionEndDepth;
      _3695 = (-0.0f - saturate(((_3683 - _3686) - _3685) / (_3689 - _3686)));
    } else {
      _3695 = -0.0f;
    }
    _3697 = _underwatertExtinctionScale.x;
    _3701 = _exposure0.x;
    _3703 = _inverseExposureBoostMax;
    _3707 = exp2((((_3695 * _3679) * _3697) / min(_3703, max(1.0f, _3701))) * 1.442695f);
    _3723 = select(_3530, 1.0f, (select((_3674 == 0.0f), 1.0f, _3672) * select(and(_180, _3655), (1.0f - _1138), 1.0f)));
    _3727 = min(60000.0f, ((((((_2689.x * _2682) + _2689.y) * _2634) * _2700) - min(0.0f, (-0.0f - ((_3410 * _3603) * _3707)))) * _3723));
    _3728 = min(60000.0f, ((((((_2689.x * _2683) + _2689.y) * _2635) * _2700) - min(0.0f, (-0.0f - ((_3411 * _3604) * _3707)))) * _3723));
    _3729 = min(60000.0f, ((((((_2689.x * _2684) + _2689.y) * _2636) * _2700) - min(0.0f, (-0.0f - ((_3412 * _3605) * _3707)))) * _3723));
    _3731 = _renderParams.x;
    _3732 = 1.0f - _3731;
    _3742 = float(half((_3731 * _3501) + _3732));
    _3743 = float(half((_3731 * _3502) + _3732));
    _3744 = float(half((_3731 * _3503) + _3732));
    if (_3500) {
      _3751 = saturate(((_3742 + _3743) + _3744) * 1.2f);  // [sem: expr_sat]
    } else {
      _3751 = 1.0f;  // [sem: expr_sat]
    }
    _3752 = float(_2968);
    _3758 = (0.7f / min(max(max(max(_3742, _3743), _3744), 0.01f), 0.7f)) * _3751;
    _3765 = ((_3758 * _3742) + -0.04f) * _3752;
    _3766 = ((_3758 * _3743) + -0.04f) * _3752;
    _3767 = ((_3758 * _3744) + -0.04f) * _3752;
    _3768 = _3765 + 0.04f;
    _3769 = _3766 + 0.04f;
    _3770 = _3767 + 0.04f;
    _3774 = (_3768 * _2689.x) + _2689.y;
    _3775 = (_3769 * _2689.x) + _2689.y;
    _3776 = (_3770 * _2689.x) + _2689.y;
    _3778 = (1.0f - _2689.y) - _2689.x;
    _3785 = ((0.96f - _3765) * 0.04761905f) + _3768;
    _3786 = ((0.96f - _3766) * 0.04761905f) + _3769;
    _3787 = ((0.96f - _3767) * 0.04761905f) + _3770;
    _3804 = saturate(1.0f - _2973);  // [sem: expr_sat]
    _3805 = (((_3774 * _3785) / (1.0f - (_3785 * _3778))) * _3778) * _3804;
    _3806 = (((_3775 * _3786) / (1.0f - (_3786 * _3778))) * _3778) * _3804;
    _3807 = (((_3776 * _3787) / (1.0f - (_3787 * _3778))) * _3778) * _3804;
    _3818 = float(1.0h - _2968);
    _3828 = half(((_3742 * _3818) * saturate((1.0f - _3805) - _3774)) + _3805);
    _3829 = half(((_3743 * _3818) * saturate((1.0f - _3806) - _3775)) + _3806);
    _3830 = half(((_3744 * _3818) * saturate((1.0f - _3807) - _3776)) + _3807);
    _3832 = _renderParams2.x;
    if (and(_3530, (_3832 == 0.0f))) {
      _3846 = true;
      _3847 = (half)(exp2((half)((half)(log2(_3828)) * 0.5h)));
      _3848 = (half)(exp2((half)((half)(log2(_3829)) * 0.5h)));
      _3849 = (half)(exp2((half)((half)(log2(_3830)) * 0.5h)));
    } else {
      _3846 = false;
      _3847 = _3828;
      _3848 = _3829;
      _3849 = _3830;
    }
    _3850 = float(_3847);
    _3851 = float(_3848);
    _3852 = float(_3849);
    _3853 = _3850 * _3635;
    _3854 = _3851 * _3636;
    _3855 = _3852 * _3637;
    _3865 = (_3853 * select(_3846, _3850, 1.0f)) + (_3727 * _3752);
    _3866 = (_3854 * select(_3846, _3851, 1.0f)) + (_3728 * _3752);
    _3867 = (_3855 * select(_3846, _3852, 1.0f)) + (_3729 * _3752);
    if (!_137) {
      _3869 = QuadReadLaneAt(_3865, 0);
      _3870 = QuadReadLaneAt(_3866, 0);
      _3871 = QuadReadLaneAt(_3867, 0);
      _3872 = QuadReadLaneAt(_3865, 1);
      _3873 = QuadReadLaneAt(_3866, 1);
      _3874 = QuadReadLaneAt(_3867, 1);
      _3878 = QuadReadLaneAt(_3865, 2);
      _3879 = QuadReadLaneAt(_3866, 2);
      _3880 = QuadReadLaneAt(_3867, 2);
      _3884 = QuadReadLaneAt(_3865, 3);
      _3885 = QuadReadLaneAt(_3866, 3);
      _3886 = QuadReadLaneAt(_3867, 3);
      _3894 = ((((_3872 + _3869) + _3878) + _3884) * 0.25f);
      _3895 = ((((_3873 + _3870) + _3879) + _3885) * 0.25f);
      _3896 = ((((_3874 + _3871) + _3880) + _3886) * 0.25f);
    } else {
      _3894 = _3865;
      _3895 = _3866;
      _3896 = _3867;
    }
    _3899 = ((((int)(_94) | (int)(_96)) & 1) == 0);
    [branch]
    if (_3899) {
      _3901 = dot(float3(_3894, _3895, _3896), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_94) >> 1), ((int)(_96) >> 1))] = float4(min(60000.0f, _3894), min(60000.0f, _3895), min(60000.0f, _3896), min(60000.0f, select((_1736 != 0), (-0.0f - _3901), _3901)));
    }
    if (!_137) {
      _3914 = QuadReadLaneAt(_3727, 0);
      _3915 = QuadReadLaneAt(_3728, 0);
      _3916 = QuadReadLaneAt(_3729, 0);
      _3917 = QuadReadLaneAt(_3727, 1);
      _3918 = QuadReadLaneAt(_3728, 1);
      _3919 = QuadReadLaneAt(_3729, 1);
      _3923 = QuadReadLaneAt(_3727, 2);
      _3924 = QuadReadLaneAt(_3728, 2);
      _3925 = QuadReadLaneAt(_3729, 2);
      _3929 = QuadReadLaneAt(_3727, 3);
      _3930 = QuadReadLaneAt(_3728, 3);
      _3931 = QuadReadLaneAt(_3729, 3);
      _3939 = ((((_3917 + _3914) + _3923) + _3929) * 0.25f);
      _3940 = ((((_3918 + _3915) + _3924) + _3930) * 0.25f);
      _3941 = ((((_3919 + _3916) + _3925) + _3931) * 0.25f);
    } else {
      _3939 = _3727;
      _3940 = _3728;
      _3941 = _3729;
    }
    _3956 = _isPhotosensitiveMode_isAllolwBlood;
    _3961 = _exposure0.y;
    _3964 = (min(_3961, 20.0f) * 0.04f) * select(((_3956 & 2) != 0), 0.02f, 1.0f);
    _3965 = _3964 * 0.25f;
    _3972 = max(min(60000.0f, (_3965 * (pow(_3939, 1.25f)))), 1e-05f);
    _3973 = max(min(60000.0f, (_3965 * (pow(_3940, 1.25f)))), 1e-05f);
    _3974 = max(min(60000.0f, (_3965 * (pow(_3941, 1.25f)))), 1e-05f);
    _3980 = (max(max(_3972, _3973), _3974) + min(min(_3972, _3973), _3974)) * 0.5f;
    _3984 = min(_3980, 100.0f);
    _3988 = (float)((int)(_94));
    _3989 = (float)((int)(_96));
    _3993 = _bufferSizeAndInvSize.z;
    _3994 = _bufferSizeAndInvSize.w;
    _3996 = _glareSourceSpecularSize.x;
    _3997 = _glareSourceSpecularSize.y;
    _3998 = (float)((uint)((uint)(_3996)));
    _3999 = (float)((uint)((uint)(_3997)));
    _4000 = _3998 * _3993;
    _4002 = _3999 * _3994;
    _4006 = (int)(floor(_4000 * (_3988 + 1.0f)));
    _4007 = (int)(floor(_4002 * (_3989 + 1.0f)));
    if (_3899) {
      [branch]
      if (and((_4007 != ((int)(floor(_4002 * (_3989 + -1.0f))))), (_4006 != ((int)(floor(_4000 * (_3988 + -1.0f))))))) {
        _4027 = ((((float)((int)(_4006))) + 0.5f) / _3998) + _1228;
        _4028 = ((((float)((int)(_4007))) + 0.5f) / _3999) - _1229;
        _4030 = _glareSourceSpecularHistoryWeight;
        _4040 = select(or(or((_4027 < 0.0f), (_4027 > 1.0f)), or((_4028 < 0.0f), (_4028 > 1.0f))), 1.0f, saturate(max(_4030, max(_1921, saturate(1.0f - (saturate(_1770) * 2.0f))))));
        _4042 = __3__36__0__0__g_glareManyLightsSpecular.Load(int3(_4006, _4007, 0));  // [sem: _3__36__0__0__g_glareManyLightsSpecular_load]
        _4052 = max(min(60000.0f, (_4042.x * _3964)), 1e-05f);
        _4053 = max(min(60000.0f, (_4042.y * _3964)), 1e-05f);
        _4054 = max(min(60000.0f, (_4042.z * _3964)), 1e-05f);
        _4060 = (max(max(_4052, _4053), _4054) + min(min(_4052, _4053), _4054)) * 0.5f;
        _4064 = min(_4060, 100.0f);
        _4071 = min(60000.0f, ((_4064 * (_4052 / _4060)) + (_3984 * (_3972 / _3980))));
        _4072 = min(60000.0f, ((_4064 * (_4053 / _4060)) + (_3984 * (_3973 / _3980))));
        _4073 = min(60000.0f, ((_4064 * (_4054 / _4060)) + (_3984 * (_3974 / _3980))));
        [branch]
        if (_4040 < 1.0f) {
          _4078 = __3__36__0__0__g_glareSourceSpecularPrev.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_4027, _4028), 0.0f);
          _4085 = min(0.0f, (-0.0f - _4078.x));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _4086 = min(0.0f, (-0.0f - _4078.y));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _4087 = min(0.0f, (-0.0f - _4078.z));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _4098 = (((_4085 + _4071) * _4040) - _4085);
          _4099 = (((_4086 + _4072) * _4040) - _4086);
          _4100 = (((_4087 + _4073) * _4040) - _4087);
        } else {
          _4098 = _4071;
          _4099 = _4072;
          _4100 = _4073;
        }
        __3__38__0__1__g_glareSourceSpecularUAV[int2(_4006, _4007)] = float3(_4098, _4099, _4100);
      }
    }
    if (_3655) {
      _4112 = and((_2968 == 0.0h), and(and((_3847 < 0.010002136h), (_3848 < 0.010002136h)), (_3849 < 0.010002136h)));
    } else {
      _4112 = false;
    }
    _4113 = (_3361 == 96);
    bool __defer_4111_4122 = false;
    if ((or(_3655, or(_3477, or(_4113, _3530)))) || ((!(or(_3655, or(_3477, or(_4113, _3530))))) && (and((_116 <= 10.0f), ((uint)((int)(_3361) + (int)(-97)) < (uint)2))))) {
      __defer_4111_4122 = true;
    } else {
      _4157 = (_3853 + _3727);
      _4158 = (_3854 + _3728);
      _4159 = (_3855 + _3729);
    }
    if (__defer_4111_4122) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_94, _96)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3727)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3728)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3729)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _2648)))))));
      _4141 = _enableSpecularBlur;
      bool __defer_4122_4148 = false;
      if (or(_3530, (_4141 != 0))) {
        if (!(_3361 == 65)) {
          __defer_4122_4148 = true;
        } else {
          _4157 = _3853;
          _4158 = _3854;
          _4159 = _3855;
        }
      } else {
        if (or(_4113, _3477)) {
          __defer_4122_4148 = true;
        } else {
          _4157 = _3853;
          _4158 = _3854;
          _4159 = _3855;
        }
      }
      if (__defer_4122_4148) {
        _4157 = (_3853 + _3727);
        _4158 = (_3854 + _3728);
        _4159 = (_3855 + _3729);
      }
    }
    _4160 = min(60000.0f, _4157);
    _4161 = min(60000.0f, _4158);
    _4162 = min(60000.0f, _4159);
    if (!_121) {
      [branch]
      if (_4112) {
        _4167 = __3__38__0__1__g_sceneColorUAV[int2(_94, _96)].x;
        _4168 = __3__38__0__1__g_sceneColorUAV[int2(_94, _96)].y;
        _4169 = __3__38__0__1__g_sceneColorUAV[int2(_94, _96)].z;
        _4174 = (_4167 + _4160);
        _4175 = (_4168 + _4161);
        _4176 = (_4169 + _4162);
      } else {
        _4174 = _4160;
        _4175 = _4161;
        _4176 = _4162;
      }
      _4178 = _renderParams.y;
      if (!(_4178 == 0.0f)) {
        _4182 = _exposure3.w;
        _4185 = dot(float3(_4174, _4175, _4176), float3(0.212671f, 0.71516f, 0.072169f));
        _4186 = min((max(0.01f, _4182) * 4096.0f), _4185);
        _4190 = max(1e-09f, _4185);
        _4195 = ((_4186 * _4174) / _4190);
        _4196 = ((_4186 * _4175) / _4190);
        _4197 = ((_4186 * _4176) / _4190);
      } else {
        _4195 = _4174;
        _4196 = _4175;
        _4197 = _4176;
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
      if (FOLIAGE_AO_STRENGTH > 0.0f && ((uint)(_112 - 12) < 7u)) {
        half4 _rndx_shadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_94, _96, 0));
        float _rndx_directRatio = saturate(dot(float3(_rndx_shadow.xyz), float3(0.333f, 0.333f, 0.333f)));
        float _rndx_sceneAO = saturate(1.0f - _1983);
        float _rndx_ao = lerp(1.0f, _rndx_sceneAO, _rndx_directRatio * FOLIAGE_AO_STRENGTH);
        _4195 *= _rndx_ao;
        _4196 *= _rndx_ao;
        _4197 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_94, _96)] = float4(_4195, _4196, _4197, 1.0f);
    }
  }
}
