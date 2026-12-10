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
  int _64;
  int _65;
  int4 _73;
  int _74;
  int _75;
  int _76;
  int _77;
  int _83;
  int _87;
  uint _93;
  uint _95;
  float _98;
  float _99;
  float _101;
  float _102;
  float _103;
  float _104;
  float _106;
  uint2 _109;
  int _111;
  float _113;
  float _114;
  float _115;
  bool _120;
  float _121;
  float _122;
  bool _123;
  float _124;
  bool _125;
  float _126;
  bool _127;
  float _128;
  bool _129;
  half _270;
  half _271;
  half _272;
  half _273;
  half _274;
  int _458;
  int _507;
  int _508;
  float _509;
  float _510;
  bool _620;
  bool _621;
  float _850;
  float _851;
  bool _1055;
  bool _1056;
  half _1064;
  float _1117;
  float _1128;
  float _1129;
  float _1137;
  float _1138;
  half _1139;
  half _1140;
  half _1141;
  half _1142;
  half _1143;
  bool _1173;
  float _1182;
  float _1223;
  float _1224;
  float _1312;
  float _1390;
  float _1567;
  float _1568;
  float _1569;
  float _1570;
  int _1571;
  float _1734;
  int _1735;
  float _1792;
  float _1803;
  float _1835;
  float _1920;
  float _1921;
  float _1922;
  float _1923;
  float _1928;
  float _1954;
  float _1982;
  bool _1996;
  half _2003;
  float _2021;
  float _2122;
  float _2139;
  float _2143;
  float _2164;
  float _2270;
  bool _2271;
  float _2272;
  float _2287;
  float _2296;
  float _2313;
  float _2425;
  int _2426;
  int _2427;
  float _2428;
  float _2429;
  float _2430;
  float _2431;
  float _2588;
  float _2589;
  float _2590;
  float _2591;
  float _2671;
  float _2681;
  float _2682;
  float _2683;
  bool _2758;
  bool _2759;
  float _2797;
  float _2798;
  float _2799;
  float _2800;
  float _2866;
  float _2869;
  float _2870;
  float _2871;
  float _2872;
  float _2907;
  float _2908;
  float _2909;
  float _2924;
  float _2925;
  float _2926;
  float _2927;
  float _2956;
  float _2957;
  float _2958;
  float _2959;
  float _2960;
  half _2967;
  half _2968;
  half _2969;
  half _2970;
  half _2971;
  float _2972;
  half _3011;
  half _3012;
  half _3013;
  float _3028;
  float _3029;
  float _3030;
  float _3054;
  float _3088;
  float _3112;
  float _3177;
  float _3274;
  float _3275;
  float _3276;
  bool _3333;
  bool _3342;
  bool _3345;
  bool _3346;
  int _3360;
  float _3405;
  float _3406;
  float _3407;
  bool _3489;
  float _3497;
  float _3509;
  float _3544;
  float _3551;
  float _3552;
  float _3553;
  float _3602;
  float _3603;
  float _3604;
  float _3613;
  float _3628;
  float _3629;
  float _3630;
  float _3671;
  float _3694;
  float _3750;
  bool _3845;
  half _3846;
  half _3847;
  half _3848;
  float _3893;
  float _3894;
  float _3895;
  float _3938;
  float _3939;
  float _3940;
  float _4063;
  float _4064;
  float _4065;
  bool _4077;
  float _4122;
  float _4123;
  float _4124;
  float _4139;
  float _4140;
  float _4141;
  float _4160;
  float _4161;
  float _4162;
  bool _136;
  uint4 _138;
  float4 _144;
  half _153;
  half _157;
  half _162;
  half _171;
  half _175;
  uint _178;
  bool _179;
  bool _180;
  float _190;
  float _191;
  float _192;
  float _194;
  half _198;
  half _199;
  half _200;
  int _201;
  bool _202;
  half _215;
  half _216;
  float _221;
  float _222;
  float _226;
  float _228;
  float _235;
  float _236;
  float _237;
  float _239;
  float _242;
  float _243;
  float _244;
  float _245;
  float _252;
  float _253;
  float _254;
  half _276;
  half _277;
  half _278;
  half _279;
  half _283;
  half _284;
  half _285;
  half _301;
  half _302;
  half _303;
  bool _304;
  bool _305;
  bool _306;
  int _310;
  float _313;
  uint _325;
  uint _333;
  uint _341;
  uint _349;
  uint _357;
  uint _365;
  uint _373;
  uint _381;
  uint _389;
  uint _397;
  uint _405;
  uint _413;
  uint _421;
  uint _429;
  uint _437;
  uint _445;
  float _469;
  int _487;
  int _488;
  float _493;
  float _494;
  int4 _513;
  int _518;
  int _522;
  int _526;
  int _530;
  float _535;
  float _540;
  float _541;
  float _542;
  float _543;
  float _556;
  float _557;
  float _562;
  float _563;
  float _564;
  float _565;
  float _566;
  float _567;
  float _568;
  float _569;
  int _570;
  int _571;
  int _572;
  int _573;
  bool _609;
  float _623;
  float _628;
  float _630;
  bool _655;
  bool _656;
  bool _657;
  int4 _686;
  float _705;
  float _706;
  float _707;
  float _709;
  float _713;
  float _714;
  float _715;
  float _731;
  float _732;
  float _733;
  float _735;
  float _754;
  float _755;
  float _756;
  float _758;
  float _777;
  float _778;
  float _779;
  float _781;
  float _786;
  float _799;
  float _800;
  float _801;
  float _802;
  float _807;
  float _810;
  float _813;
  float _816;
  float _819;
  int _839;
  float _852;
  float _853;
  float _854;
  float _855;
  float _856;
  float _857;
  float _858;
  float _859;
  bool _868;
  float _885;
  float _886;
  float _887;
  float _888;
  float _889;
  float _890;
  float _895;
  float _896;
  float _897;
  float _898;
  float _902;
  float _911;
  float _912;
  float _913;
  float _914;
  half4 _916;
  uint _926;
  half4 _927;
  uint _940;
  half4 _941;
  half4 _954;
  float4 _968;
  float4 _975;
  float4 _985;
  float4 _995;
  float _1011;
  float _1012;
  float _1013;
  half2 _1015;
  half2 _1022;
  half2 _1030;
  half2 _1038;
  bool _1048;
  float _1066;
  float _1068;
  float _1070;
  float _1071;
  float _1072;
  float _1073;
  float _1075;
  float _1076;
  float _1077;
  float _1078;
  float _1080;
  float _1081;
  float _1082;
  float _1083;
  float _1085;
  float _1086;
  float _1087;
  float _1088;
  float _1104;
  float _1105;
  float _1106;
  float _1107;
  float _1109;
  bool _1111;
  uint _1119;
  half _1130;
  bool _1132;
  float _1144;
  float _1145;
  float _1146;
  float _1147;
  float _1148;
  float _1149;
  float _1151;
  int _1152;
  bool _1153;
  float _1184;
  float _1185;
  float _1186;
  float _1188;
  float _1189;
  float _1190;
  float _1192;
  float _1193;
  float _1194;
  float _1196;
  float _1197;
  float _1198;
  float _1210;
  float2 _1217;
  float _1226;
  float _1227;
  float _1228;
  float _1229;
  float _1230;
  float _1238;
  float _1240;
  float _1241;
  float _1244;
  float _1245;
  int _1248;
  int _1249;
  float _1250;
  float _1251;
  float _1254;
  float _1255;
  float _1256;
  float _1257;
  int4 _1259;
  int _1282;
  float _1303;
  float _1304;
  float _1305;
  float _1307;
  float _1308;
  float _1309;
  float _1318;
  float _1319;
  float _1320;
  float _1321;
  float _1322;
  float _1323;
  float _1327;
  float _1344;
  float _1345;
  float _1348;
  bool _1363;
  float _1365;
  float _1367;
  int _1370;
  bool _1371;
  float _1374;
  float _1375;
  float _1376;
  float _1396;
  float _1401;
  float _1402;
  float _1403;
  float _1404;
  float _1405;
  float _1406;
  float _1407;
  float _1408;
  float _1410;
  float _1423;
  float _1424;
  float _1425;
  float _1426;
  int _1428;
  int _1429;
  int _1430;
  int _1431;
  bool _1453;
  int _1455;
  bool _1457;
  int _1459;
  bool _1461;
  int _1463;
  bool _1465;
  bool _1478;
  bool _1487;
  bool _1509;
  int4 _1573;
  float _1592;
  float _1593;
  float _1594;
  float _1596;
  float _1601;
  float _1616;
  float _1617;
  float _1618;
  float _1620;
  float _1625;
  float _1640;
  float _1641;
  float _1642;
  float _1644;
  float _1649;
  float _1664;
  float _1665;
  float _1666;
  float _1668;
  float _1673;
  float _1676;
  float _1693;
  float _1694;
  float _1695;
  float _1696;
  float _1701;
  float _1703;
  float _1705;
  float _1707;
  float _1709;
  float _1710;
  float _1711;
  float _1712;
  int _1715;
  int _1716;
  int _1724;
  int _1726;
  float _1737;
  float _1739;
  float _1742;
  float _1745;
  uint _1746;
  half4 _1748;
  uint _1753;
  half4 _1754;
  half4 _1759;
  half4 _1764;
  float _1769;
  float _1778;
  float _1783;
  float _1794;
  float _1796;
  float _1799;
  float _1804;
  float4 _1807;
  float _1812;
  float _1815;
  float _1817;
  float _1818;
  float _1819;
  float _1820;
  float _1830;
  float _1876;
  float _1877;
  float _1878;
  float _1894;
  float _1895;
  float _1896;
  float _1899;
  float _1915;
  float _1935;
  float _1936;
  float _1937;
  float _1945;
  float _1946;
  float _1947;
  float _1955;
  float _1961;
  float _1971;
  float _1972;
  float _1973;
  float _1974;
  float _2004;
  float _2005;
  float _2009;
  float _2024;
  float _2025;
  float _2027;
  float _2028;
  float _2029;
  float _2031;
  float _2032;
  float _2033;
  float _2035;
  float _2036;
  float _2037;
  float _2039;
  float _2040;
  float _2041;
  float _2043;
  float _2047;
  float _2051;
  float _2053;
  float _2061;
  float _2062;
  float _2063;
  float _2064;
  float _2065;
  float _2066;
  float _2067;
  float _2074;
  float _2078;
  float _2079;
  float _2080;
  float _2081;
  float _2082;
  float _2084;
  float _2087;
  float _2113;
  float _2124;
  float _2130;
  bool _2131;
  float _2145;
  float _2149;
  float _2153;
  float _2165;
  float _2166;
  float _2179;
  float _2180;
  float _2181;
  float _2182;
  float _2199;
  float _2200;
  float _2201;
  float _2202;
  float _2222;
  float _2238;
  float _2240;
  float _2256;
  float _2273;
  float _2274;
  float _2292;
  float _2306;
  float _2314;
  float _2321;
  float _2322;
  float _2325;
  float _2326;
  int _2329;
  int _2330;
  float _2331;
  float _2332;
  float _2333;
  float _2334;
  float _2335;
  float _2336;
  float _2337;
  float _2338;
  float _2339;
  float _2340;
  float _2343;
  float _2346;
  int4 _2362;
  int _2369;
  float _2398;
  float _2399;
  float _2400;
  float _2401;
  uint _2432;
  half4 _2434;
  float _2447;
  uint _2453;
  half4 _2454;
  float _2467;
  half4 _2477;
  float _2490;
  half4 _2500;
  float _2513;
  float _2531;
  float _2532;
  float _2533;
  float _2542;
  float _2546;
  float _2547;
  float _2549;
  float _2556;
  float _2594;
  float _2596;
  float _2603;
  float _2607;
  float _2608;
  float _2615;
  float _2623;
  float _2633;
  float _2634;
  float _2635;
  float _2647;
  float _2652;
  bool _2653;
  int _2655;
  float _2661;
  float _2673;
  bool _2674;
  float _2675;
  float2 _2688;
  float _2699;
  float _2730;
  float _2732;
  float _2733;
  float _2734;
  float4 _2739;
  int _2763;
  bool _2769;
  int _2772;
  int _2773;
  float _2779;
  float _2780;
  float4 _2791;
  float _2802;
  float _2804;
  float _2807;
  float _2810;
  float _2823;
  float _2824;
  float _2825;
  float _2830;
  int _2832;
  float _2835;
  float _2846;
  float _2864;
  float _2876;
  bool _2877;
  float _2880;
  float _2928;
  float _2929;
  float _2930;
  float _2935;
  float _2938;
  float _2945;
  float _2946;
  half4 _2974;
  float _2978;
  float _2979;
  float _2980;
  uint _2983;
  float _2999;
  float _3000;
  float _3001;
  float _3003;
  float _3015;
  bool _3016;
  float _3019;
  float _3022;
  float _3023;
  float _3025;
  float _3026;
  float _3033;
  float _3037;
  float _3039;
  float _3043;
  float _3045;
  float _3046;
  float _3049;
  float _3056;
  float _3061;
  float _3063;
  float _3071;
  float _3073;
  float _3077;
  float _3079;
  float _3080;
  float _3083;
  float _3090;
  float _3095;
  float _3097;
  float _3103;
  float _3104;
  float _3105;
  float _3106;
  float _3114;
  float _3116;
  float _3117;
  float _3118;
  float _3119;
  float _3121;
  float _3122;
  float _3128;
  float _3133;
  float _3135;
  float _3139;
  float _3147;
  float _3154;
  float2 _3181;
  int _3185;
  float _3198;
  float _3199;
  float _3203;
  float _3205;
  float _3221;
  float _3222;
  float _3223;
  float _3239;
  float _3241;
  float _3247;
  float _3255;
  float _3259;
  float _3262;
  float _3268;
  float _3287;
  float _3288;
  float _3296;
  float _3298;
  float _3305;
  float _3306;
  float _3307;
  float _3308;
  float _3325;
  bool _3336;
  float _3347;
  float _3348;
  float _3349;
  bool _3363;
  float _3367;
  float _3368;
  float _3369;
  float _3370;
  float _3372;
  float _3373;
  float _3381;
  float _3386;
  float _3387;
  float _3388;
  float _3390;
  float _3391;
  float _3392;
  float _3393;
  float _3396;
  float _3399;
  float _3400;
  float _3402;
  float _3403;
  float _3408;
  float _3409;
  float _3410;
  float _3411;
  float _3412;
  float _3413;
  float _3414;
  float _3416;
  float _3417;
  float _3418;
  float _3419;
  float _3420;
  float _3421;
  float _3423;
  float _3425;
  float _3428;
  float _3430;
  float _3431;
  float _3432;
  float _3433;
  float _3434;
  float _3435;
  float _3436;
  float _3439;
  float _3440;
  float _3441;
  float _3446;
  float _3447;
  float _3475;
  bool _3476;
  int _3477;
  bool _3499;
  float _3500;
  float _3501;
  float _3502;
  float _3515;
  float _3525;
  float _3526;
  float _3527;
  float _3528;
  bool _3529;
  bool _3532;
  float _3534;
  float _3545;
  float _3556;
  float _3557;
  float _3559;
  float _3562;
  float _3563;
  float _3571;
  float _3572;
  float _3584;
  float _3588;
  float _3620;
  float _3634;
  float _3635;
  float _3636;
  int _3638;
  uint _3639;
  bool _3654;
  float _3661;
  float _3673;
  float _3678;
  float _3682;
  float _3684;
  float _3685;
  float _3688;
  float _3696;
  float _3700;
  float _3702;
  float _3706;
  float _3722;
  float _3726;
  float _3727;
  float _3728;
  float _3730;
  float _3731;
  float _3741;
  float _3742;
  float _3743;
  float _3751;
  float _3757;
  float _3764;
  float _3765;
  float _3766;
  float _3767;
  float _3768;
  float _3769;
  float _3773;
  float _3774;
  float _3775;
  float _3777;
  float _3784;
  float _3785;
  float _3786;
  float _3803;
  float _3804;
  float _3805;
  float _3806;
  float _3817;
  half _3827;
  half _3828;
  half _3829;
  float _3831;
  float _3849;
  float _3850;
  float _3851;
  float _3852;
  float _3853;
  float _3854;
  float _3864;
  float _3865;
  float _3866;
  float _3868;
  float _3869;
  float _3870;
  float _3871;
  float _3872;
  float _3873;
  float _3877;
  float _3878;
  float _3879;
  float _3883;
  float _3884;
  float _3885;
  bool _3898;
  float _3900;
  float _3913;
  float _3914;
  float _3915;
  float _3916;
  float _3917;
  float _3918;
  float _3922;
  float _3923;
  float _3924;
  float _3928;
  float _3929;
  float _3930;
  int _3955;
  float _3960;
  float _3963;
  float _3970;
  float _3971;
  float _3972;
  float _3978;
  float _3982;
  float _3983;
  float _3984;
  float _3985;
  float _3986;
  float _3987;
  float _3991;
  float _3992;
  int _3994;
  int _3995;
  float _3996;
  float _3997;
  float _3998;
  float _4000;
  int _4004;
  int _4005;
  float _4025;
  float _4026;
  float _4028;
  float _4038;
  float3 _4043;
  float _4050;
  float _4051;
  float _4052;
  bool _4078;
  int _4106;
  float _4125;
  float _4126;
  float _4127;
  float _4132;
  float _4133;
  float _4134;
  float _4143;
  float _4147;
  float _4150;
  float _4151;
  float _4155;
  int _51[4];
  _64 = (int)(SV_GroupID.x) & 15;
  _65 = (uint)((uint)(_64)) >> 2;
  _73 = asint(__3__35__0__0__TileConstantBuffer_raw_uint[((int)((uint)(SV_GroupID.x) >> 7))]);
  _74 = _73.x;
  _75 = _73.y;
  _76 = _73.z;
  _77 = _73.w;
  _51[0] = _74;
  _51[1] = _75;
  _51[2] = _76;
  _51[3] = _77;
  _83 = _51[(((uint)(SV_GroupID.x) >> 5) & 3)];
  _87 = select((((int)(SV_GroupID.x) & 16) == 0), _83, ((uint)((uint)(_83)) >> 16));
  _93 = (uint)((uint)((uint)((int)((int)(_64) - (int)((int)(_65) << 2)) << 3)) + (uint)(SV_GroupThreadID.x)) + (uint)((uint)(((int)((uint)((uint)(_87)) << 5)) & 8160));
  _95 = (uint)((uint)((uint)((int)(_65) << 3)) + (uint)(SV_GroupThreadID.y)) + (uint)((uint)(((uint)((uint)(_87)) >> 3) & 8160));
  _98 = ((float)((uint)((uint)(_93)))) + 0.5f;
  _99 = ((float)((uint)((uint)(_95)))) + 0.5f;
  _101 = _bufferSizeAndInvSize.z;
  _102 = _bufferSizeAndInvSize.w;
  _103 = _98 * _101;
  _104 = _99 * _102;
  _106 = __3__36__0__0__g_depth.Load(int3(_93, _95, 0));  // [sem: _3__36__0__0__g_depth_load]
  _109 = __3__36__0__0__g_stencil.Load(int3(_93, _95, 0));  // [sem: _3__36__0__0__g_stencil_load]
  _111 = _109.x & 127;  // [sem: _3__36__0__0__g_stencil_load_derived]
  _113 = _nearFarProj.x;
  _114 = max(1e-07f, _106.x);  // [sem: _3__36__0__0__g_depth_load_derived]
  _115 = _113 / _114;
  _120 = or(or((_106.x < 1e-07f), (_106.x == 1.0f)), (_111 == 10));
  _121 = (float)((bool)(_120));
  _122 = QuadReadLaneAt(_121, 0);
  _123 = !(_122 == 0.0f);
  _124 = QuadReadLaneAt(_121, 1);
  _125 = !(_124 == 0.0f);
  _126 = QuadReadLaneAt(_121, 2);
  _127 = !(_126 == 0.0f);
  _128 = QuadReadLaneAt(_121, 3);
  _129 = !(_128 == 0.0f);
  if (!and(and(and(_123, _125), _127), _129)) {
    _136 = or(or(or(_123, _125), _127), _129);
    _138 = __3__36__0__0__g_baseColor.Load(int3(_93, _95, 0));  // [sem: _3__36__0__0__g_baseColor_load]
    _144 = __3__36__0__0__g_normal.Load(int3(_93, _95, 0));  // [sem: _3__36__0__0__g_normal_load]
    _153 = half(((float)((uint)((uint)(((uint)((uint)(_138.x)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _157 = half(((float)((uint)((uint)(_138.x & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _162 = half(((float)((uint)((uint)(((uint)((uint)(_138.y)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _171 = half(((float)((uint)((uint)(((uint)((uint)(_138.w)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _175 = half(((float)((uint)((uint)(_138.w & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _178 = (uint)((_144.w * 3.0f) + 0.5f);  // [sem: _3__36__0__0__g_normal_load_derived]
    _179 = (_178 == 1);
    _180 = (_178 == 3);
    _190 = (saturate(_144.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _191 = (saturate(_144.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _192 = (saturate(_144.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _194 = rsqrt(dot(float3(_190, _191, _192), float3(_190, _191, _192)));  // [sem: invLength]
    _198 = half(_194 * _190);
    _199 = half(_194 * _191);
    _200 = half(_192 * _194);
    _201 = _109.x & 126;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _202 = (_201 == 24);
    if (!_202) {
      _215 = ((half)(_171 * 2.0h)) + -1.0h;
      _216 = ((half)(_175 * 2.0h)) + -1.0h;
      _221 = float(_215 + _216) * 0.5f;
      _222 = float(_215 - _216) * 0.5f;
      _226 = (1.0f - abs(_221)) - abs(_222);
      _228 = rsqrt(dot(float3(_221, _222, _226), float3(_221, _222, _226)));  // [sem: invLength]
      _235 = float(_198);
      _236 = float(_199);
      _237 = float(_200);
      _239 = select((_200 >= 0.0h), 1.0f, -1.0f);
      _242 = -0.0f - (1.0f / (_239 + _237));
      _243 = _236 * _242;
      _244 = _243 * _235;
      _245 = _239 * _235;
      _252 = float(half(_228 * _221));
      _253 = float(half(_228 * _222));
      _254 = float(half(_228 * _226));
      _270 = (half)(half(((float)((uint)((uint)(_138.z & 255)))) * 0.003921569f));
      _271 = (half)(half(((float)((uint)((uint)(((uint)((uint)(_138.z)) >> 8) & 255)))) * 0.003921569f));
      _272 = (half)(half(mad(_254, _235, mad(_253, _244, (_252 * (((_245 * _235) * _242) + 1.0f))))));
      _273 = (half)(half(mad(_254, _236, mad(_253, ((_243 * _236) + _239), ((_252 * _239) * _244)))));
      _274 = (half)(half(mad(_254, _237, mad(_253, (-0.0f - _236), (-0.0f - (_245 * _252))))));
    } else {
      _270 = _175;
      _271 = _171;
      _272 = _198;
      _273 = _199;
      _274 = _200;
    }
    _276 = rsqrt((half)(dot(half3(_272, _273, _274), half3(_272, _273, _274))));  // [sem: invLength]
    _277 = _276 * _272;
    _278 = _276 * _273;
    _279 = _276 * _274;
    _283 = saturate((half)(_153 * _153));  // [sem: expr_sat]
    _284 = saturate((half)(_157 * _157));  // [sem: expr_sat]
    _285 = saturate((half)(_162 * _162));  // [sem: expr_sat]
    _301 = saturate((half)(((half)(((half)(_284 * 0.3395996h)) + ((half)(_283 * 0.61328125h)))) + ((half)(_285 * 0.04736328h))));
    _302 = saturate((half)(((half)(((half)(_284 * 0.9165039h)) + ((half)(_283 * 0.07019043h)))) + ((half)(_285 * 0.013450623h))));
    _303 = saturate((half)(((half)(((half)(_284 * 0.109558105h)) + ((half)(_283 * 0.020614624h)))) + ((half)(_285 * 0.8696289h))));
    _304 = (_111 == 24);
    _305 = (_111 == 29);
    _306 = or(_304, _305);
    if (_305) {
      _310 = _frameNumber.x;
      _313 = _bufferSizeAndInvSize.x;
      _325 = (uint)((uint)((_313 * ((float)((int)(_95)))) + ((float)((int)(_93))))) + (uint)((uint)((((int)((uint)((uint)((uint)(_310)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_310)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_310)) >> 5) + (int)(-939442524))));
      _333 = (uint)((uint)((((int)((uint)((uint)((uint)(_325)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_325)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_325)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_310));
      _341 = (uint)((uint)((((int)((uint)((uint)((uint)(_333)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_333)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_333)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_325));
      _349 = (uint)((uint)((((int)((uint)((uint)((uint)(_341)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_341)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_341)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_333));
      _357 = (uint)((uint)((((int)((uint)((uint)((uint)(_349)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_349)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_349)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_341));
      _365 = (uint)((uint)((((int)((uint)((uint)((uint)(_357)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_357)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_357)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_349));
      _373 = (uint)((uint)((((int)((uint)((uint)((uint)(_365)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_365)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_365)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_357));
      _381 = (uint)((uint)((((int)((uint)((uint)((uint)(_373)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_373)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_373)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_365));
      _389 = (uint)((uint)((((int)((uint)((uint)((uint)(_381)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_381)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_381)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_373));
      _397 = (uint)((uint)((((int)((uint)((uint)((uint)(_389)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_389)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_389)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_381));
      _405 = (uint)((uint)((((int)((uint)((uint)((uint)(_397)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_397)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_397)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_389));
      _413 = (uint)((uint)((((int)((uint)((uint)((uint)(_405)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_405)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_405)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_397));
      _421 = (uint)((uint)((((int)((uint)((uint)((uint)(_413)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_413)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_413)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_405));
      _429 = (uint)((uint)((((int)((uint)((uint)((uint)(_421)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_421)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_421)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_413));
      _437 = (uint)((uint)((((int)((uint)((uint)((uint)(_429)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_429)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_429)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_421));
      _445 = (uint)((uint)((((int)((uint)((uint)((uint)(_437)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_437)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_437)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_429));
      if ((_437 & 16777215) == 0) {
        _458 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_445)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_445)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_445)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_437))));
      } else {
        _458 = _437;
      }
      _469 = _bufferSizeAndInvSize.y;
      _487 = (int)(min(max(((((saturate(1.0f - (_115 * 0.015625f)) * 4.0f) * ((((float)((uint)((uint)(((int)((uint)((uint)(_458)) * (uint)(48271))) & 16777215)))) * 1.1920929e-07f) + -1.0f)) + ((float)((int)((int)((uint)((uint)(max((int)(1), (int)(_93)))) + (uint)(-1)))))) * 0.5f), 0.0f), ((_313 * 0.5f) + -2.0f)));
      _488 = (int)(min(max((((float)((int)((int)((uint)((uint)(max((int)(1), (int)(_95)))) + (uint)(-1))))) * 0.5f), 0.0f), ((_469 * 0.5f) + -2.0f)));
      _493 = _bufferSizeAndInvSize.z;
      _494 = _bufferSizeAndInvSize.w;
      _507 = _487;
      _508 = _488;
      _509 = ((_493 * 2.0f) * (((float)((int)(_487))) + 0.5f));
      _510 = ((_494 * 2.0f) * (((float)((int)(_488))) + 0.5f));
    } else {
      _507 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_93)))) + (uint)(-1))) >> 1);
      _508 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_95)))) + (uint)(-1))) >> 1);
      _509 = _103;
      _510 = _104;
    }
    _513 = __3__36__0__0__g_normalDepthHalf.GatherGreen(__3__40__0__0__g_samplerPoint, float2(_509, _510));  // [sem: _3__36__0__0__g_normalDepthHalf_gather]
    _518 = (uint)((uint)(_513.w)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _522 = (uint)((uint)(_513.z)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _526 = (uint)((uint)(_513.x)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _530 = (uint)((uint)(_513.y)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _535 = _nearFarProj.x;
    _540 = _535 / max(1e-07f, (((float)((uint)((uint)(_513.w & 16777215)))) * 5.960465e-08f));
    _541 = _535 / max(1e-07f, (((float)((uint)((uint)(_513.z & 16777215)))) * 5.960465e-08f));
    _542 = _535 / max(1e-07f, (((float)((uint)((uint)(_513.x & 16777215)))) * 5.960465e-08f));
    _543 = _535 / max(1e-07f, (((float)((uint)((uint)(_513.y & 16777215)))) * 5.960465e-08f));
    _556 = _temporalReprojectionParams.y;
    _557 = (max(0.0f, (_115 + -1.0f)) * 0.05f) * _556;
    _562 = max(0.0f, (abs(_115 - _540) - _557));
    _563 = max(0.0f, (abs(_115 - _541) - _557));
    _564 = max(0.0f, (abs(_115 - _542) - _557));
    _565 = max(0.0f, (abs(_115 - _543) - _557));
    _566 = _562 * _562;
    _567 = _563 * _563;
    _568 = _564 * _564;
    _569 = _565 * _565;
    _570 = _518 & 127;
    _571 = _522 & 127;
    _572 = _526 & 127;
    _573 = _530 & 127;
    _609 = ((uint)_111 > (uint)11);
    if (_609) {
      if (!or((_111 == 40), or(((uint)_111 < (uint)21), (_111 == 107)))) {
        _620 = false;
        _621 = _305;
      } else {
        _620 = true;
        _621 = true;
      }
    } else {
      if (!(_201 == 6)) {
        _620 = false;
        _621 = _305;
      } else {
        _620 = true;
        _621 = true;
      }
    }
    _623 = _115 * _115;
    _628 = (_623 * 0.2f) + 1.0f;
    _630 = select(_621, -7.213475f, -72.13475f) * (1.0f / ((select(_621, 0.05f, 0.01f) * _623) + 1.0f));
    _655 = (_201 == 66);
    _656 = (_111 == 52);
    _657 = or(_655, _656);
    _686 = __3__36__0__0__g_normalDepthHalf.GatherRed(__3__40__0__0__g_samplerPoint, float2(_509, _510));  // [sem: _3__36__0__0__g_normalDepthHalf_gather]
    _705 = min(1.0f, ((((float)((uint)((uint)(_686.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _706 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_686.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _707 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_686.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _709 = rsqrt(dot(float3(_705, _706, _707), float3(_705, _706, _707)));  // [sem: invLength]
    _713 = float(_277);
    _714 = float(_278);
    _715 = float(_279);
    _731 = min(1.0f, ((((float)((uint)((uint)(_686.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _732 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_686.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _733 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_686.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _735 = rsqrt(dot(float3(_731, _732, _733), float3(_731, _732, _733)));  // [sem: invLength]
    _754 = min(1.0f, ((((float)((uint)((uint)(_686.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _755 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_686.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _756 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_686.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _758 = rsqrt(dot(float3(_754, _755, _756), float3(_754, _755, _756)));  // [sem: invLength]
    _777 = min(1.0f, ((((float)((uint)((uint)(_686.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _778 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_686.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _779 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_686.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _781 = rsqrt(dot(float3(_777, _778, _779), float3(_777, _778, _779)));  // [sem: invLength]
    _786 = select(_305, 8192.0f, 256.0f);
    _799 = exp2(log2(saturate(dot(float3(_713, _714, _715), float3((_709 * _705), (_709 * _706), (_709 * _707))))) * _786);
    _800 = exp2(log2(saturate(dot(float3(_713, _714, _715), float3((_735 * _731), (_735 * _732), (_735 * _733))))) * _786);
    _801 = exp2(log2(saturate(dot(float3(_713, _714, _715), float3((_758 * _754), (_758 * _755), (_758 * _756))))) * _786);
    _802 = exp2(log2(saturate(dot(float3(_713, _714, _715), float3((_781 * _777), (_781 * _778), (_781 * _779))))) * _786);
    _807 = 1.0f / max(1e-06f, (((_800 + _799) + _801) + _802));
    _810 = ((select(or((_540 > 1e+06f), (_566 > _628)), 0.0f, exp2(_630 * _566)) * ((float)((bool)(!(_657 ^ or(((_518 & 126) == 66), (_570 == 52))))))) * _799) * _807;
    _813 = ((select(or((_541 > 1e+06f), (_567 > _628)), 0.0f, exp2(_630 * _567)) * ((float)((bool)(!(_657 ^ or(((_522 & 126) == 66), (_571 == 52))))))) * _800) * _807;
    _816 = ((select(or((_542 > 1e+06f), (_568 > _628)), 0.0f, exp2(_630 * _568)) * ((float)((bool)(!(_657 ^ or(((_526 & 126) == 66), (_572 == 52))))))) * _801) * _807;
    _819 = ((select(or((_543 > 1e+06f), (_569 > _628)), 0.0f, exp2(_630 * _569)) * ((float)((bool)(!(_657 ^ or(((_530 & 126) == 66), (_573 == 52))))))) * _802) * _807;
    if (_305) {
      _850 = abs(((((float)((int)(_93))) * 0.5f) + -0.25f) - ((float)((int)(_507))));
      _851 = abs(((((float)((int)(_95))) * 0.5f) + -0.25f) - ((float)((int)(_508))));
    } else {
      _839 = _frameNumber.x;
      _850 = (((float)((uint)((uint)((uint)((uint)(_93)) - (uint)((uint)((uint)(_507)) << 1)) - (uint)((uint)(_839 & 1))))) * 0.5f);
      _851 = (((float)((uint)((uint)((uint)((uint)(_95)) - (uint)((uint)((uint)(_508)) << 1)) - (uint)((uint)(((uint)((uint)(_839)) >> 1) & 1))))) * 0.5f);
    }
    _852 = saturate(_850);  // [sem: _850_sat]
    _853 = saturate(_851);  // [sem: _851_sat]
    _854 = 1.0f - _852;
    _855 = 1.0f - _853;
    _856 = _855 * _854;
    _857 = _855 * _852;
    _858 = _854 * _853;
    _859 = _853 * _852;
    _868 = and((_111 != 29), and((_819 == 0.0f), and((_816 == 0.0f), and((_810 == 0.0f), (_813 == 0.0f)))));
    _885 = saturate(_856 * select(_868, ((float)((bool)(_540 < 1e+06f))), _810));  // [sem: expr_sat]
    _886 = saturate(_857 * select(_868, ((float)((bool)(_541 < 1e+06f))), _813));  // [sem: expr_sat]
    _887 = saturate(_858 * select(_868, ((float)((bool)(_542 < 1e+06f))), _816));  // [sem: expr_sat]
    _888 = saturate(_859 * select(_868, ((float)((bool)(_543 < 1e+06f))), _819));  // [sem: expr_sat]
    _889 = dot(float4(_885, _886, _887, _888), float4(1.0f, 1.0f, 1.0f, 1.0f));
    _890 = max(0.0f, _889);
    _895 = saturate(_885 / _890);  // [sem: expr_sat]
    _896 = saturate(_886 / _890);  // [sem: expr_sat]
    _897 = saturate(_887 / _890);  // [sem: expr_sat]
    _898 = saturate(_888 / _890);  // [sem: expr_sat]
    _902 = (float)((bool)(and(or(or(or((_573 == 40), or((_573 == 6), or((_573 == 107), ((uint)((int)(_573) + (int)(-12)) < (uint)9)))), or(or((_572 == 40), or((_572 == 6), or((_572 == 107), ((uint)((int)(_572) + (int)(-12)) < (uint)9)))), or(or((_570 == 40), or((_570 == 6), or((_570 == 107), ((uint)((int)(_570) + (int)(-12)) < (uint)9)))), or((_571 == 40), or((_571 == 6), or((_571 == 107), ((uint)((int)(_571) + (int)(-12)) < (uint)9))))))), _620), (_889 < 0.0001f))));
    _911 = ((_856 - _895) * _902) + _895;
    _912 = ((_857 - _896) * _902) + _896;
    _913 = ((_858 - _897) * _902) + _897;
    _914 = ((_859 - _898) * _902) + _898;
    _916 = __3__36__0__0__g_diffuseResult.Load(int3(_507, _508, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _926 = (uint)((uint)(_507)) + (uint)(1);
    _927 = __3__36__0__0__g_diffuseResult.Load(int3(_926, _508, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _940 = (uint)((uint)(_508)) + (uint)(1);
    _941 = __3__36__0__0__g_diffuseResult.Load(int3(_507, _940, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _954 = __3__36__0__0__g_diffuseResult.Load(int3(_926, _940, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _968 = __3__36__0__0__g_specularResult.Load(int3(_507, _508, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _975 = __3__36__0__0__g_specularResult.Load(int3(_926, _508, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _985 = __3__36__0__0__g_specularResult.Load(int3(_507, _940, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _995 = __3__36__0__0__g_specularResult.Load(int3(_926, _940, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _1011 = -0.0f - min(0.0f, (-0.0f - ((((float(_916.x) * _911) + (float(_927.x) * _912)) + (float(_941.x) * _913)) + (float(_954.x) * _914))));
    _1012 = -0.0f - min(0.0f, (-0.0f - ((((float(_916.y) * _911) + (float(_927.y) * _912)) + (float(_941.y) * _913)) + (float(_954.y) * _914))));
    _1013 = -0.0f - min(0.0f, (-0.0f - ((((float(_916.z) * _911) + (float(_927.z) * _912)) + (float(_941.z) * _913)) + (float(_954.z) * _914))));
    _1015 = __3__36__0__0__g_sceneAO.Load(int3(_507, _508, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1022 = __3__36__0__0__g_sceneAO.Load(int3(_926, _508, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1030 = __3__36__0__0__g_sceneAO.Load(int3(_507, _940, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1038 = __3__36__0__0__g_sceneAO.Load(int3(_926, _940, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    bool __defer_849_1054 = false;
    if (!(_111 == 96)) {
      _1048 = (_111 == 108);
      if (_609) {
        if ((uint)_111 < (uint)20) {
          _1064 = 0.0h;
        } else {
          _1055 = ((uint)_111 < (uint)19);
          _1056 = _1048;
          if (or((_111 == 65), or(_1055, or((_111 == 107), _1056)))) {
            _1064 = 0.0h;
          } else {
            _1064 = (half)(select(_306, 0.0f, (half)(half(((float)((uint)((uint)(_138.y & 255)))) * 0.003921569f))));
          }
        }
      } else {
        if ((uint)_111 > (uint)10) {
          _1064 = 0.0h;
        } else {
          _1055 = false;
          _1056 = _1048;
          if (or((_111 == 65), or(_1055, or((_111 == 107), _1056)))) {
            _1064 = 0.0h;
          } else {
            _1064 = (half)(select(_306, 0.0f, (half)(half(((float)((uint)((uint)(_138.y & 255)))) * 0.003921569f))));
          }
        }
      }
    } else {
      _1055 = false;
      _1056 = true;
      __defer_849_1054 = true;
    }
    if (__defer_849_1054) {
      if (or((_111 == 65), or(_1055, or((_111 == 107), _1056)))) {
        _1064 = 0.0h;
      } else {
        _1064 = (half)(select(_306, 0.0f, (half)(half(((float)((uint)((uint)(_138.y & 255)))) * 0.003921569f))));
      }
    }
    _1066 = (_103 * 2.0f) + -1.0f;
    _1068 = 1.0f - (_104 * 2.0f);
    _1070 = _invViewProjRelative[0].x;
    _1071 = _invViewProjRelative[1].x;
    _1072 = _invViewProjRelative[2].x;
    _1073 = _invViewProjRelative[3].x;
    _1075 = _invViewProjRelative[0].y;
    _1076 = _invViewProjRelative[1].y;
    _1077 = _invViewProjRelative[2].y;
    _1078 = _invViewProjRelative[3].y;
    _1080 = _invViewProjRelative[0].z;
    _1081 = _invViewProjRelative[1].z;
    _1082 = _invViewProjRelative[2].z;
    _1083 = _invViewProjRelative[3].z;
    _1085 = _invViewProjRelative[0].w;
    _1086 = _invViewProjRelative[1].w;
    _1087 = _invViewProjRelative[2].w;
    _1088 = _invViewProjRelative[3].w;
    _1104 = mad(_1083, _114, mad(_1078, _1068, (_1073 * _1066))) + _1088;
    _1105 = (mad(_1080, _114, mad(_1075, _1068, (_1070 * _1066))) + _1085) / _1104;
    _1106 = (mad(_1081, _114, mad(_1076, _1068, (_1071 * _1066))) + _1086) / _1104;
    _1107 = (mad(_1082, _114, mad(_1077, _1068, (_1072 * _1066))) + _1087) / _1104;
    _1109 = rsqrt(dot(float3(_1105, _1106, _1107), float3(_1105, _1106, _1107)));  // [sem: invLength]
    _1111 = ((uint)(_109.x & 24) > (uint)23);  // [sem: _3__36__0__0__g_stencil_load_derived]
    if (_1111) {
      if (_305) {
        _1117 = float(saturate(_271));
      } else {
        _1117 = 0.0f;
      }
      _1119 = (uint)((half)(_270 * 255.0h));
      if (_179) {
        _1128 = select(((_1119 & 128) != 0), 1.0f, 0.0f);
        _1129 = (((float)((uint)((uint)(_1119 & 127)))) * 0.007874016f);
      } else {
        _1128 = 0.0f;
        _1129 = 0.0f;
      }
      _1130 = half(_1129);
      _1132 = (_1130 > 0.99902344h);
      _1137 = _1128;
      _1138 = _1117;
      _1139 = _1130;
      _1140 = (half)(select(_306, 0.010002136f, _271));
      _1141 = (half)(select(_1132, 1.0f, _301));
      _1142 = (half)(select(_1132, 1.0f, _302));
      _1143 = (half)(select(_1132, 1.0f, _303));
    } else {
      _1137 = 0.0f;
      _1138 = 0.0f;
      _1139 = _1064;
      _1140 = _271;
      _1141 = _301;
      _1142 = _302;
      _1143 = _303;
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
    if (FOLIAGE_COLOR_CORRECT > 0.0f && ((uint)(_111 - 12) < 7u)) {
      float3 _rndx_fcBaseColor = float3(float(_1141), float(_1142), float(_1143));
      half4 _rndx_fcShadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_93, _95, 0));
      float _rndx_fcShadowVis = saturate(dot(float3(_rndx_fcShadow.xyz), float3(0.2126f, 0.7152f, 0.0722f)));
      float3 _rndx_fcCorrected = FoliageColorCorrect(_rndx_fcBaseColor, _sunDirection.xyz, _rndx_fcShadowVis, float3(1.0f, 1.0f, 1.0f));
      float3 _rndx_fscColor = FoliageSelectiveColor(_rndx_fcCorrected);
      _1141 = half(_rndx_fscColor.x);
      _1142 = half(_rndx_fscColor.y);
      _1143 = half(_rndx_fscColor.z);
    }
    // RenoDX: <<< [Patch: FoliageColorCorrect]
    _1144 = _1109 * _1105;
    _1145 = -0.0f - _1144;
    _1146 = _1109 * _1106;
    _1147 = -0.0f - _1146;
    _1148 = _1109 * _1107;
    _1149 = -0.0f - _1148;
    _1151 = saturate(dot(float3(_1145, _1147, _1149), float3(_713, _714, _715)));  // [sem: expr_sat]
    _1152 = _109.x & 128;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _1153 = (_1152 == 0);
    if (_1153) {
      bool __defer_1154_1170 = false;
      if ((uint)_111 > (uint)50) {
        if (!or(((_109.x & 125) == 105), ((uint)_111 < (uint)68))) {
          __defer_1154_1170 = true;
        } else {
          _1173 = true;
        }
      } else {
        if ((uint)_111 > (uint)10) {
          if ((uint)_111 < (uint)20) {
            if (_201 == 14) {
              __defer_1154_1170 = true;
            } else {
              _1173 = true;
            }
          } else {
            if (!((_109.x & 125) == 105)) {
              __defer_1154_1170 = true;
            } else {
              _1173 = true;
            }
          }
        } else {
          __defer_1154_1170 = true;
        }
      }
      if (__defer_1154_1170) {
        _1173 = (_111 == 98);
      }
    } else {
      _1173 = true;
    }
    [branch]
    if (_1111) {
      _1182 = (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(_93, _95, 0)))).x) & 16777215)))) * 5.960465e-08f);
    } else {
      _1182 = _106.x;
    }
    _1184 = _projToPrevProj[0].x;
    _1185 = _projToPrevProj[1].x;
    _1186 = _projToPrevProj[3].x;
    _1188 = _projToPrevProj[0].y;
    _1189 = _projToPrevProj[1].y;
    _1190 = _projToPrevProj[3].y;
    _1192 = _projToPrevProj[0].z;
    _1193 = _projToPrevProj[1].z;
    _1194 = _projToPrevProj[3].z;
    _1196 = _projToPrevProj[0].w;
    _1197 = _projToPrevProj[1].w;
    _1198 = _projToPrevProj[3].w;
    _1210 = mad(_1194, _1182, mad(_1190, _1068, (_1186 * _1066))) + _1198;
    if (_1173) {
      _1217 = __3__36__0__0__g_velocity.Load(int3(_93, _95, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1223 = (_1217.x * 2.0f);
      _1224 = (_1217.y * 2.0f);
    } else {
      _1223 = (((mad(_1192, _1182, mad(_1188, _1068, (_1184 * _1066))) + _1196) / _1210) - _1066);
      _1224 = (((mad(_1193, _1182, mad(_1189, _1068, (_1185 * _1066))) + _1197) / _1210) - _1068);
    }
    _1226 = _535 / max(1e-07f, _1182);
    _1227 = _1223 * 0.5f;
    _1228 = _1224 * 0.5f;
    _1229 = _1227 + _103;
    _1230 = _104 - _1228;
    _1238 = select(or(or((_1229 < 0.0f), (_1229 > 1.0f)), or((_1230 < 0.0f), (_1230 > 1.0f))), 1.0f, 0.0f);
    _1240 = _bufferSizeAndInvSize.x;
    _1241 = _bufferSizeAndInvSize.y;
    _1244 = (_1240 * _1229) + -0.5f;
    _1245 = (_1241 * _1230) + -0.5f;
    _1248 = (int)(floor(_1244));
    _1249 = (int)(floor(_1245));
    _1250 = (float)((int)(_1248));
    _1251 = (float)((int)(_1249));
    _1254 = _bufferSizeAndInvSize.z;
    _1255 = _bufferSizeAndInvSize.w;
    _1256 = (_1250 + 0.5f) * _1254;
    _1257 = (_1251 + 0.5f) * _1255;
    _1259 = __3__36__0__0__g_depthOpaquePrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1256, _1257));  // [sem: _3__36__0__0__g_depthOpaquePrev_gather]
    _1282 = mad(((uint)((uint)(_1259.w)) >> 24), 16777216, mad(((uint)((uint)(_1259.z)) >> 24), 65536, mad(((uint)((uint)(_1259.y)) >> 24), 256, ((uint)((uint)(_1259.x)) >> 24))));
    if (_1153) {
      bool __defer_1283_1301 = false;
      if ((uint)_111 > (uint)50) {
        if (!or((_111 == 98), or(((_109.x & 125) == 105), ((uint)_111 < (uint)68)))) {
          __defer_1283_1301 = true;
        } else {
          _1312 = 0.0f;
        }
      } else {
        if ((uint)_111 > (uint)10) {
          if ((uint)_111 < (uint)20) {
            if (_201 == 14) {
              __defer_1283_1301 = true;
            } else {
              _1312 = 0.0f;
            }
          } else {
            if (!((_109.x & 125) == 105)) {
              __defer_1283_1301 = true;
            } else {
              _1312 = 0.0f;
            }
          }
        } else {
          __defer_1283_1301 = true;
        }
      }
      if (__defer_1283_1301) {
        _1303 = _diffViewPosAccurate.x;
        _1304 = _diffViewPosAccurate.y;
        _1305 = _diffViewPosAccurate.z;
        _1307 = _viewDir.x;
        _1308 = _viewDir.y;
        _1309 = _viewDir.z;
        _1312 = dot(float3(_1307, _1308, _1309), float3(_1303, _1304, _1305));
      }
    } else {
      _1312 = 0.0f;
    }
    _1318 = _screenPercentage.x;
    _1319 = _screenPercentage.y;
    _1320 = _1318 * 2.0f;
    _1321 = _1320 * abs(_103 + -0.5f);
    _1322 = _1319 * 2.0f;
    _1323 = _1322 * abs(_104 + -0.5f);
    _1327 = sqrt(dot(float2(_1321, _1323), float2(_1321, _1323)) + 1.0f) * _1226;
    _1344 = _1320 * abs(_1229 + -0.5f);
    _1345 = _1322 * abs(_1230 + -0.5f);
    _1348 = sqrt(dot(float2(_1344, _1345), float2(_1344, _1345)) + 1.0f);
    _1363 = or(((uint)((int)(_111) + (int)(-97)) < (uint)2), _620);
    _1365 = _1226 * _1226;
    _1367 = (_1365 * select(_1363, 0.5f, 0.2f)) + 1.0f;
    _1370 = (int)(_111) + (int)(-51);
    _1371 = ((uint)_1370 < (uint)17);
    if (_1371) {
      _1374 = _diffViewPosAccurate.x;
      _1375 = _diffViewPosAccurate.y;
      _1376 = _diffViewPosAccurate.z;
      _1390 = (1000.0f - (saturate((float)((bool)((sqrt(((_1374 * _1374) + (_1375 * _1375)) + (_1376 * _1376)) * 50.0f) > 1.0f))) * 875.0f));
    } else {
      _1390 = 50.0f;
    }
    _1396 = select(_1371, 0.0f, ((_556 * 0.1f) * max(0.0f, (_1226 + -1.0f))));
    _1401 = max(0.0f, (abs(_1327 - (_1348 * ((_535 / max(1e-07f, (((float)((uint)((uint)(_1259.x & 16777215)))) * 5.960465e-08f))) - _1312))) - _1396));
    _1402 = max(0.0f, (abs(_1327 - (_1348 * ((_535 / max(1e-07f, (((float)((uint)((uint)(_1259.y & 16777215)))) * 5.960465e-08f))) - _1312))) - _1396));
    _1403 = max(0.0f, (abs(_1327 - (_1348 * ((_535 / max(1e-07f, (((float)((uint)((uint)(_1259.z & 16777215)))) * 5.960465e-08f))) - _1312))) - _1396));
    _1404 = max(0.0f, (abs(_1327 - (_1348 * ((_535 / max(1e-07f, (((float)((uint)((uint)(_1259.w & 16777215)))) * 5.960465e-08f))) - _1312))) - _1396));
    _1405 = _1401 * _1401;
    _1406 = _1402 * _1402;
    _1407 = _1403 * _1403;
    _1408 = _1404 * _1404;
    _1410 = (-1.442695f / ((_1365 * 0.1f) + 1.0f)) * select(_1363, 0.2f, _1390);
    _1423 = select((_1405 > _1367), 0.0f, exp2(_1410 * _1405));
    _1424 = select((_1406 > _1367), 0.0f, exp2(_1406 * _1410));
    _1425 = select((_1407 > _1367), 0.0f, exp2(_1407 * _1410));
    _1426 = select((_1408 > _1367), 0.0f, exp2(_1408 * _1410));
    if (!_1111) {
      _1428 = _1282 & 127;
      _1429 = _1282 & 32512;
      _1430 = _1282 & 8323072;
      _1431 = _1282 & 2130706432;
      _1453 = ((uint)((int)(_1428) + (int)(-51)) < (uint)17);
      _1455 = ((uint)((uint)(_1282)) >> 8) & 127;
      _1457 = ((uint)((int)(_1455) + (int)(-51)) < (uint)17);
      _1459 = ((uint)((uint)(_1282)) >> 16) & 127;
      _1461 = ((uint)((int)(_1459) + (int)(-51)) < (uint)17);
      _1463 = ((uint)((uint)(_1282)) >> 24) & 127;
      _1465 = ((uint)((int)(_1463) + (int)(-51)) < (uint)17);
      _1478 = or((_1152 != 0), _1371);
      _1487 = (_111 == 6);
      _1509 = ((uint)((int)(_111) + (int)(-105)) < (uint)3);
      _1567 = (_1423 * ((float)((bool)(and(or(_657, and((_1428 != 52), ((_1282 & 126) != 66))), (!or((_1478 ^ or(((_1282 & 128) != 0), _1453)), or((_1487 ^ (_1428 == 6)), or((_1371 ^ _1453), (_1509 ^ or((_1428 == 107), ((uint)((int)(_1428) + (int)(-105)) < (uint)2))))))))))));
      _1568 = (_1424 * ((float)((bool)(and(or(_657, and((_1429 != 13312), ((_1282 & 32256) != 16896))), (!or((_1478 ^ or(((_1282 & 32768) != 0), _1457)), or((_1487 ^ (_1429 == 1536)), or((_1371 ^ _1457), (_1509 ^ or(((_1282 & 32000) == 26880), (_1429 == 27136))))))))))));
      _1569 = (_1425 * ((float)((bool)(and(or(_657, and((_1430 != 3407872), ((_1282 & 8257536) != 4325376))), (!or((_1478 ^ or(((_1282 & 8388608) != 0), _1461)), or((_1487 ^ (_1430 == 393216)), or((_1371 ^ _1461), (_1509 ^ or(((_1282 & 8192000) == 6881280), (_1430 == 6946816))))))))))));
      _1570 = (_1426 * ((float)((bool)(and(or(_657, and((_1431 != 872415232), ((_1282 & 2113929216) != 1107296256))), (!or((_1478 ^ or(((int)_1282 < (int)0), _1465)), or((_1487 ^ (_1431 == 100663296)), or((_1371 ^ _1465), (_1509 ^ or(((_1282 & 2097152000) == 1761607680), (_1431 == 1778384896))))))))))));
      _1571 = ((int)(uint)((int)(or(or((_1431 == 671088640), ((uint)((int)(_1463) + (int)(-12)) < (uint)9)), or(or((_1430 == 2621440), ((uint)((int)(_1459) + (int)(-12)) < (uint)9)), or(or((_1428 == 40), ((uint)((int)(_1428) + (int)(-12)) < (uint)9)), or((_1429 == 10240), ((uint)((int)(_1455) + (int)(-12)) < (uint)9))))))));
    } else {
      _1567 = _1423;
      _1568 = _1424;
      _1569 = _1425;
      _1570 = _1426;
      _1571 = 0;
    }
    _1573 = __3__36__0__0__g_sceneNormalPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1256, _1257));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather]
    _1592 = min(1.0f, ((((float)((uint)((uint)(_1573.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1593 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1573.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1594 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1573.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1596 = rsqrt(dot(float3(_1592, _1593, _1594), float3(_1592, _1593, _1594)));  // [sem: invLength]
    _1601 = saturate(dot(float3(_713, _714, _715), float3((_1596 * _1592), (_1596 * _1593), (_1596 * _1594))));  // [sem: expr_sat]
    _1616 = min(1.0f, ((((float)((uint)((uint)(_1573.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1617 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1573.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1618 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1573.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1620 = rsqrt(dot(float3(_1616, _1617, _1618), float3(_1616, _1617, _1618)));  // [sem: invLength]
    _1625 = saturate(dot(float3(_713, _714, _715), float3((_1620 * _1616), (_1620 * _1617), (_1620 * _1618))));  // [sem: expr_sat]
    _1640 = min(1.0f, ((((float)((uint)((uint)(_1573.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1641 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1573.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1642 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1573.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1644 = rsqrt(dot(float3(_1640, _1641, _1642), float3(_1640, _1641, _1642)));  // [sem: invLength]
    _1649 = saturate(dot(float3(_713, _714, _715), float3((_1644 * _1640), (_1644 * _1641), (_1644 * _1642))));  // [sem: expr_sat]
    _1664 = min(1.0f, ((((float)((uint)((uint)(_1573.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1665 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1573.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1666 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1573.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1668 = rsqrt(dot(float3(_1664, _1665, _1666), float3(_1664, _1665, _1666)));  // [sem: invLength]
    _1673 = saturate(dot(float3(_713, _714, _715), float3((_1668 * _1664), (_1668 * _1665), (_1668 * _1666))));  // [sem: expr_sat]
    _1676 = select(or(_656, or(_655, _1363)), 0.01f, 1.0f);
    _1693 = _1244 - _1250;
    _1694 = _1245 - _1251;
    _1695 = 1.0f - _1693;
    _1696 = 1.0f - _1694;
    _1701 = (_1695 * _1694) * _1567;
    _1703 = (_1694 * _1693) * _1568;
    _1705 = (_1696 * _1693) * _1569;
    _1707 = (_1696 * _1695) * _1570;
    _1709 = saturate(select(_1111, 1.0f, (pow(_1649, _1676))) * _1701);  // [sem: expr_sat]
    _1710 = saturate(select(_1111, 1.0f, (pow(_1673, _1676))) * _1703);  // [sem: expr_sat]
    _1711 = saturate(select(_1111, 1.0f, (pow(_1625, _1676))) * _1705);  // [sem: expr_sat]
    _1712 = saturate(select(_1111, 1.0f, (pow(_1601, _1676))) * _1707);  // [sem: expr_sat]
    _1715 = asint(__3__37__0__0__g_structureCounterBuffer.Load(8));
    _1716 = WaveReadLaneFirst(_1715);
    [branch]
    if (!(_1716 == 0)) {
      _1724 = (((uint)(__3__36__0__0__g_tiledManyLightsMasks.Load(int3(((int)(_93) >> 5), ((int)(_95) >> 5), 0)))).x) & 4;
      _1726 = (uint)((uint)(_1724)) >> 2;
      if (!(_1724 == 0)) {
        _1734 = max((saturate(dot(float3(_1011, _1012, _1013), float3(0.212671f, 0.71516f, 0.072169f)) * 0.01f) * 0.875f), _1238);
        _1735 = _1726;
      } else {
        _1734 = _1238;
        _1735 = _1726;
      }
    } else {
      _1734 = _1238;
      _1735 = 0;
    }
    _1737 = _temporalReprojectionParams.w;
    _1739 = _environmentLightingHistory[1].w;
    _1742 = _renderParams.y;
    _1745 = saturate(max(_1734, ((_1739 + _1737) + _1742)));  // [sem: expr_sat]
    _1746 = (uint)((uint)(_1249)) + (uint)(1);
    _1748 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1248, _1746, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1753 = (uint)((uint)(_1248)) + (uint)(1);
    _1754 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1753, _1746, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1759 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1753, _1249, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1764 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1248, _1249, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1769 = dot(float4(_1709, _1710, _1711, _1712), float4(1.0f, 1.0f, 1.0f, 1.0f));
    _1778 = saturate(dot(float4(_1709, _1710, _1711, _1712), float4(float(_1748.w), float(_1754.w), float(_1759.w), float(_1764.w))) * (1.0f / max(1.0f, _1769)));
    _1783 = sqrt((_1224 * _1224) + (_1223 * _1223)) * 50.0f;
    if (_1371) {
      _1792 = saturate(1.0f - _1783);  // [sem: expr_sat]
    } else {
      _1792 = (1.0f - (saturate(_1783) * 0.5f));  // [sem: expr_sat]
    }
    _1794 = _bufferSizeAndInvSize.w;
    _1796 = max(1.0f, (_1794 * 2160.0f));
    _1799 = min(31.0f, ((_1792 * 15.0f) * _1796));
    if (_305) {
      _1803 = min(2.0f, _1799);
    } else {
      _1803 = _1799;
    }
    _1804 = select(_304, 1.0f, _1778);
    _1807 = __3__36__0__0__g_manyLightsMoments.SampleLevel(__3__40__0__0__g_sampler, float2(_103, _104), 0.0f);  // [sem: _3__36__0__0__g_manyLightsMoments_sampleLod]
    _1812 = saturate(_1807.w);  // [sem: expr_sat]
    _1815 = 1.0f / max(1e-06f, _1769);
    _1817 = _1815 * _1709;
    _1818 = _1815 * _1710;
    _1819 = _1815 * _1711;
    _1820 = _1815 * _1712;
    if (!((_1815 * _1769) == 0.0f)) {
      _1830 = _renderParams.z;
      _1835 = saturate(saturate(max(_1745, (1.0f / ((saturate((_1804 * _1804) * 4.0f) * _1803) + 1.0f))) + _1830));  // [sem: expr_sat]
    } else {
      _1835 = 1.0f;  // [sem: expr_sat]
    }
    _1876 = _exposure4.x;
    _1877 = 1.0f / _1876;
    _1878 = _exposure4.y;
    _1894 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1820 * float(_1764.x)) + ((_1819 * float(_1759.x)) + ((_1817 * float(_1748.x)) + (_1818 * float(_1754.x))))))) * _1878)))));
    _1895 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1820 * float(_1764.y)) + ((_1819 * float(_1759.y)) + ((_1817 * float(_1748.y)) + (_1818 * float(_1754.y))))))) * _1878)))));
    _1896 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1820 * float(_1764.z)) + ((_1819 * float(_1759.z)) + ((_1817 * float(_1748.z)) + (_1818 * float(_1754.z))))))) * _1878)))));
    if (_1742 == 0.0f) {
      _1899 = dot(float3(_1894, _1895, _1896), float3(0.212671f, 0.71516f, 0.072169f));
      _1915 = ((min(_1899, _1807.y) / max(1e-06f, _1899)) * _1812) + saturate(1.0f - _1812);
      _1920 = saturate(((_1812 * 0.5f) * saturate(((_1807.x - _1899) * 2.0f) / max(1e-06f, _1807.x))) + _1835);  // [sem: expr_sat]
      _1921 = (_1915 * _1894);
      _1922 = (_1915 * _1895);
      _1923 = (_1915 * _1896);
    } else {
      _1920 = _1835;  // [sem: expr_sat]
      _1921 = _1894;
      _1922 = _1895;
      _1923 = _1896;
    }
    if (!_304) {
      _1928 = saturate(_1778 + 0.0625f);  // [sem: expr_sat]
    } else {
      _1928 = 0.0f;  // [sem: expr_sat]
    }
    _1935 = ((_1011 - _1921) * _1920) + _1921;
    _1936 = ((_1012 - _1922) * _1920) + _1922;
    _1937 = ((_1013 - _1923) * _1920) + _1923;
    __3__38__0__1__g_diffuseResultUAV[int2(_93, _95)] = float4((half)(half(_1935)), (half)(half(_1936)), (half)(half(_1937)), (half)(half(_1928)));
    _1945 = float(_1141);
    _1946 = float(_1142);
    _1947 = float(_1143);
    if ((_109.x & 123) == 51) {
      _1954 = saturate(((_1946 + _1945) + _1947) * 1.2f);  // [sem: expr_sat]
    } else {
      _1954 = 1.0f;  // [sem: expr_sat]
    }
    _1955 = float(_1139);
    _1961 = (0.7f / min(max(max(max(_1945, _1946), _1947), 0.01f), 0.7f)) * _1954;
    _1971 = (((_1961 * _1945) + -0.04f) * _1955) + 0.04f;
    _1972 = (((_1961 * _1946) + -0.04f) * _1955) + 0.04f;
    _1973 = (((_1961 * _1947) + -0.04f) * _1955) + 0.04f;
    _1974 = select(_1111, 1.0f, ((((float(_1022.y) * _912) + (float(_1015.y) * _911)) + (float(_1030.y) * _913)) + (float(_1038.y) * _914)));
    if (!_1111) {
      _1982 = saturate((((1.0f - (float(_1015.x) * _911)) - (float(_1022.x) * _912)) - (float(_1030.x) * _913)) - (float(_1038.x) * _914));
    } else {
      _1982 = 1.0f;  // [sem: expr_sat]
    }
    if (!or((_111 == 98), or((_201 == 96), (_111 == 108)))) {
      if ((uint)((int)(_111) + (int)(-105)) < (uint)2) {
        _1996 = _179;
        _2003 = (half)(select(or((_111 == 65), or((_111 == 107), _1996)), 0.0f, _1139));
      } else {
        if (!((uint)((int)(_111) + (int)(-11)) < (uint)9)) {
          _1996 = false;
          _2003 = (half)(select(or((_111 == 65), or((_111 == 107), _1996)), 0.0f, _1139));
        } else {
          _2003 = 0.0h;
        }
      }
    } else {
      _2003 = 0.0h;
    }
    _2004 = float(_1140);
    _2005 = max(0.1f, _2004);
    _2009 = (_1107 * _1107) + (_1105 * _1105);
    [branch]
    if (_1140 < 0.099975586h) {
      _2021 = ((__3__36__0__0__g_specularRayHitDistance.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_103, _104), 0.0f)).x);
    } else {
      _2021 = min(1000.0f, (sqrt(_2009 + (_1106 * _1106)) * 2.0f));
    }
    _2024 = _nearFarProj.x;
    _2025 = _2024 / (_2021 + _115);
    _2027 = _projToPrevProj[0].x;
    _2028 = _projToPrevProj[1].x;
    _2029 = _projToPrevProj[3].x;
    _2031 = _projToPrevProj[0].y;
    _2032 = _projToPrevProj[1].y;
    _2033 = _projToPrevProj[3].y;
    _2035 = _projToPrevProj[0].z;
    _2036 = _projToPrevProj[1].z;
    _2037 = _projToPrevProj[3].z;
    _2039 = _projToPrevProj[0].w;
    _2040 = _projToPrevProj[1].w;
    _2041 = _projToPrevProj[3].w;
    _2043 = mad(_2031, _1068, (_2027 * _1066));
    _2047 = mad(_2032, _1068, (_2028 * _1066));
    _2051 = mad(_2033, _1068, (_2029 * _1066));
    _2053 = mad(_2037, _2025, _2051) + _2041;
    _2061 = mad(_2037, _106.x, _2051) + _2041;
    _2062 = (mad(_2035, _106.x, _2043) + _2039) / _2061;
    _2063 = (mad(_2036, _106.x, _2047) + _2040) / _2061;
    _2064 = _2062 - _1066;
    _2065 = _2063 - _1068;
    _2066 = ((mad(_2035, _2025, _2043) + _2039) / _2053) - _2062;
    _2067 = ((mad(_2036, _2025, _2047) + _2040) / _2053) - _2063;
    _2074 = _renderParams.y;
    _2078 = select(or(_305, or(_202, (_2074 > 0.0f))), 1.0f, _1974);
    _2079 = _2078 * ((((_975.x * _912) + (_968.x * _911)) + (_985.x * _913)) + (_995.x * _914));
    _2080 = _2078 * ((((_975.y * _912) + (_968.y * _911)) + (_985.y * _913)) + (_995.y * _914));
    _2081 = _2078 * ((((_975.z * _912) + (_968.z * _911)) + (_985.z * _913)) + (_995.z * _914));
    _2082 = float(_2003);
    _2084 = _cavityParams.y;
    _2087 = min(max((_2084 + -1.0f), 0.0f), 2.0f);
    _2113 = saturate(saturate(1.0f - (((_2082 * _115) / max(0.001f, _1151)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_2087 * 0.075f)) + max(0.02f, _2004)) + (saturate(_115 * 0.025f) * 0.1f)) * min(max((_115 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_2082) * 0.75f)));
    if (_111 == 64) {
      _2122 = ((saturate(_115 * 0.25f) * (_2113 + -0.39990234f)) + 0.39990234f);
    } else {
      _2122 = _2113;
    }
    _2124 = (_2087 * 16.0f) + 16.0f;
    _2130 = select((_2087 > 1.0f), 0.0f, saturate((1.0f / _2124) * (_115 - _2124)));
    _2131 = (_111 == 105);
    if (_2131) {
      _2139 = 1.0f;
      _2143 = select((_111 == 65), 0.0f, _2139);
    } else {
      if (!_1111) {
        _2139 = select((_111 == 107), 1.0f, ((_2130 + _2122) - (_2130 * _2122)));
        _2143 = select((_111 == 65), 0.0f, _2139);
      } else {
        _2143 = 0.0f;
      }
    }
    _2145 = _lightingParams.y;
    _2149 = saturate(_115 * 0.0625f);  // [sem: expr_sat]
    _2153 = saturate(1.0f - (select((_2145 == 0.0f), 0.0f, _2143) * _2149)) * saturate(sqrt((_2067 * _2067) + (_2066 * _2066)));
    bool __defer_2142_2161 = false;
    if ((uint)_111 > (uint)50) {
      if (!or(((uint)_111 > (uint)67), (!_657))) {
        __defer_2142_2161 = true;
      } else {
        _2164 = _2005;
      }
    } else {
      if (_655) {
        __defer_2142_2161 = true;
      } else {
        _2164 = _2005;
      }
    }
    if (__defer_2142_2161) {
      _2164 = max(0.9f, _2005);
    }
    _2165 = _2164 * _2164;
    _2166 = _2165 * _2165;
    _2179 = (((_2166 * _1649) - _1649) * _1649) + 1.0f;
    _2180 = (((_2166 * _1673) - _1673) * _1673) + 1.0f;
    _2181 = (((_2166 * _1625) - _1625) * _1625) + 1.0f;
    _2182 = (((_2166 * _1601) - _1601) * _1601) + 1.0f;
    _2199 = select(_305, 1.0f, saturate((_2166 / (_2179 * _2179)) * _1649));
    _2200 = select(_305, 1.0f, saturate((_2166 / (_2180 * _2180)) * _1673));
    _2201 = select(_305, 1.0f, saturate((_2166 / (_2181 * _2181)) * _1625));
    _2202 = select(_305, 1.0f, saturate((_2166 / (_2182 * _2182)) * _1601));
    _2222 = (((((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1753, _1746, 0))).x) * saturate(_1703)) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1248, _1746, 0))).x) * saturate(_1701))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1753, _1249, 0))).x) * saturate(_1705))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1248, _1249, 0))).x) * saturate(_1707));
    _2238 = exp2(log2(saturate(max(((1.0f - _2005) * 0.75f), (1.0f - _1151)))) * 0.1f);
    _2240 = (_2005 * _2005) + 1.001f;
    _2256 = select(_305, 1.0f, saturate((_1796 * _1796) * exp2(((((_2153 * 40.0f) * ((_2238 + _2240) / (_2240 - _2238))) + 1.0f) * 0.5f) * log2(saturate(_2005 * 1.5f)))));
    if (or(((uint)((int)(_111) + (int)(-12)) < (uint)9), or((_111 == 40), (_1571 != 0)))) {
      _2270 = ((saturate(_115 * 0.005f) * (_2256 + -1.0f)) + 1.0f);
      _2271 = false;
      _2272 = max(0.25f, _2222);
    } else {
      _2270 = _2256;
      _2271 = true;
      _2272 = _2222;
    }
    _2273 = _1223 - _2064;
    _2274 = _1224 - _2065;
    if (or(_1371, and(_1173, _2271))) {
      _2287 = (31.0f - (saturate(sqrt((_2274 * _2274) + (_2273 * _2273)) * 200.0f) * 24.0f));
    } else {
      _2287 = 63.0f;
    }
    _2292 = (_2005 * 3.0f) * saturate(1.0f - (_2153 * 20.0f));
    if (_1371) {
      _2296 = max(3.0f, _2292);
    } else {
      _2296 = _2292;
    }
    _2306 = _renderParams.z;
    if (_2306 > 0.0f) {
      _2313 = saturate((_2153 * 200.0f) + 0.125f);  // [sem: expr_sat]
    } else {
      _2313 = 0.0f;  // [sem: expr_sat]
    }
    _2314 = max(max(saturate(_1745), min(0.25f, saturate(max(0.0f, (1.0f / (max(_2296, ((_2272 * _2270) * _2287)) + 1.0f)))))), _2313);
    [branch]
    if (_1111) {
      _2321 = _bufferSizeAndInvSize.x;
      _2322 = _bufferSizeAndInvSize.y;
      _2325 = (_2321 * ((_2064 * 0.5f) + _103)) + -0.5f;
      _2326 = (_2322 * (_104 - (_2065 * 0.5f))) + -0.5f;
      _2329 = (int)(floor(_2325));
      _2330 = (int)(floor(_2326));
      _2331 = (float)((int)(_2329));
      _2332 = (float)((int)(_2330));
      _2333 = _2325 - _2331;
      _2334 = _2326 - _2332;
      _2335 = 1.0f - _2333;
      _2336 = 1.0f - _2334;
      _2337 = _2336 * _2335;
      _2338 = _2336 * _2333;
      _2339 = _2335 * _2334;
      _2340 = _2334 * _2333;
      [branch]
      if (_305) {
        _2343 = _bufferSizeAndInvSize.w;
        _2346 = _bufferSizeAndInvSize.z;
        _2362 = __3__36__0__0__g_stencilPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(((_2331 + 0.5f) * _2346), ((_2332 + 0.5f) * _2343)));
        _2369 = mad(_2362.w, 16777216, mad(_2362.z, 65536, mad(_2362.y, 256, _2362.x)));
        _2398 = saturate(((float)((bool)(and(((uint)(_2369 & 24) > (uint)23), ((_2369 & 127) != 24))))) * saturate((_2199 * _1567) * _2339));
        _2399 = saturate(((float)((bool)(and(((uint)(_2369 & 6144) > (uint)5888), ((_2369 & 32512) != 6144))))) * saturate((_2200 * _1568) * _2340));
        _2400 = saturate(((float)((bool)(and(((uint)(_2369 & 1572864) > (uint)1507328), ((_2369 & 8323072) != 1572864))))) * saturate((_2201 * _1569) * _2338));
        _2401 = saturate(((float)((bool)(and(((uint)(_2369 & 402653184) > (uint)385875968), ((_2369 & 2130706432) != 402653184))))) * saturate((_2202 * _1570) * _2337));
        _2425 = max(saturate(min(max(((_1138 / ((_623 * 0.005f) + 1.0f)) + (_2153 * 500.0f)), 0.03125f), 0.5f) + _2314), saturate(1.0f - dot(float4(_2398, _2399, _2400, _2401), float4(1.0f, 1.0f, 1.0f, 1.0f))));
        _2426 = _2329;
        _2427 = _2330;
        _2428 = _2398;  // [sem: expr_sat]
        _2429 = _2399;  // [sem: expr_sat]
        _2430 = _2400;  // [sem: expr_sat]
        _2431 = _2401;  // [sem: expr_sat]
      } else {
        _2425 = (saturate((sqrt((_2065 * _2065) + (_2064 * _2064)) * 50.0f) + 0.125f) * 0.875f);
        _2426 = _2329;
        _2427 = _2330;
        _2428 = _2339;  // [sem: expr_sat]
        _2429 = _2340;  // [sem: expr_sat]
        _2430 = _2338;  // [sem: expr_sat]
        _2431 = _2337;  // [sem: expr_sat]
      }
    } else {
      _2425 = _2314;
      _2426 = _1248;
      _2427 = _1249;
      _2428 = saturate(_2199 * _1701);  // [sem: expr_sat]
      _2429 = saturate(_2200 * _1703);  // [sem: expr_sat]
      _2430 = saturate(_2201 * _1705);  // [sem: expr_sat]
      _2431 = saturate(_2202 * _1707);  // [sem: expr_sat]
    }
    _2432 = (uint)((uint)(_2427)) + (uint)(1);
    _2434 = __3__36__0__0__g_specularResultPrev.Load(int3(_2426, _2432, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2447 = ((float)((bool)(!(_1111 ^ ((half)(_2434.w) < 0.0h))))) * _2428;
    _2453 = (uint)((uint)(_2426)) + (uint)(1);
    _2454 = __3__36__0__0__g_specularResultPrev.Load(int3(_2453, _2432, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2467 = ((float)((bool)(!(_1111 ^ ((half)(_2454.w) < 0.0h))))) * _2429;
    _2477 = __3__36__0__0__g_specularResultPrev.Load(int3(_2453, _2427, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2490 = ((float)((bool)(!(_1111 ^ ((half)(_2477.w) < 0.0h))))) * _2430;
    _2500 = __3__36__0__0__g_specularResultPrev.Load(int3(_2426, _2427, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2513 = ((float)((bool)(!(_1111 ^ ((half)(_2500.w) < 0.0h))))) * _2431;
    _2531 = -0.0f - min(0.0f, (-0.0f - ((((_2447 * float(_2434.x)) + (_2467 * float(_2454.x))) + (_2490 * float(_2477.x))) + (_2513 * float(_2500.x)))));
    _2532 = -0.0f - min(0.0f, (-0.0f - ((((_2447 * float(_2434.y)) + (_2467 * float(_2454.y))) + (_2490 * float(_2477.y))) + (_2513 * float(_2500.y)))));
    _2533 = -0.0f - min(0.0f, (-0.0f - ((((_2447 * float(_2434.z)) + (_2467 * float(_2454.z))) + (_2490 * float(_2477.z))) + (_2513 * float(_2500.z)))));
    _2542 = max(_2425, select(_1371, 0.0f, (saturate(max(0.0f, saturate(((1.0f - _1974) - _1982) * 2.0f))) * 0.25f)));
    if (!or(_1111, (!(_2074 == 0.0f)))) {
      _2546 = dot(float3(_2531, _2532, _2533), float3(0.212671f, 0.71516f, 0.072169f));
      _2547 = dot(float3(_2079, _2080, _2081), float3(0.212671f, 0.71516f, 0.072169f));
      _2549 = 1.0f / max(1e-06f, _2547);
      _2556 = ((min(_2546, _1807.z) / max(1e-09f, _2546)) * _1812) + saturate(1.0f - _1812);
      _2588 = max(max(max(_2542, ((_1812 * 0.5f) * saturate((((_2004 * 1000.0f) * _2153) * ((float(1.0h / ((half)(8.0h - ((half)(_1140 * 7.0h))))) * _1807.z) - _2546)) / max(1e-06f, _1807.z)))), (saturate(((_2546 - _2547) * _2153) * _2549) * 0.875f)), (saturate((_2546 - (_2547 * 4.0f)) * _2549) * 0.25f));
      _2589 = (_2556 * _2531);
      _2590 = (_2556 * _2532);
      _2591 = (_2556 * _2533);
    } else {
      _2588 = _2542;
      _2589 = _2531;
      _2590 = _2532;
      _2591 = _2533;
    }
    _2594 = _temporalReprojectionParams.w;
    _2596 = _environmentLightingHistory[1].w;
    _2603 = dot(float4(_2447, _2467, _2490, _2513), float4(1.0f, 1.0f, 1.0f, 1.0f));
    _2607 = (1.0f / max(((_2149 * 0.000999f) + 1e-06f), _2603)) * (1.0f - saturate(max(min(0.875f, _2588), (_2596 + _2594))));
    _2608 = _2607 * _1878;
    _2615 = saturate(1.0f - (_2607 * _2603));  // [sem: expr_sat]
    _2623 = (_2615 * max(0.001f, _1982)) - (_2607 * min(0.0f, (-0.0f - ((((_2447 * abs(float(_2434.w))) + (_2467 * abs(float(_2454.w)))) + (_2490 * abs(float(_2477.w)))) + (_2513 * abs(float(_2500.w)))))));
    _2633 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2608 * _2589) + (_2615 * _2079)))));
    _2634 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2608 * _2590) + (_2615 * _2080)))));
    _2635 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2608 * _2591) + (_2615 * _2081)))));
    __3__38__0__1__g_specularResultUAV[int2(_93, _95)] = float4((half)(half(_2633)), (half)(half(_2634)), (half)(half(_2635)), (half)(half(select(_1111, (-0.0f - _2623), _2623))));
    __3__38__0__1__g_specularSampleCountUAV[int2(_93, _95)] = saturate((_2272 * 0.984375f) + 0.015625f);
    _2647 = select(_1111, 0.0f, _2623);
    _2652 = float(half(lerp(_2647, 1.0f, _2004)));
    _2653 = (_201 == 64);
    _2655 = ((int)(uint)(_180)) ^ 1;
    if ((_2655 & ((int)(uint)(_2653))) == 0) {
      _2671 = saturate(exp2((_2652 * _2652) * (_115 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _2661 = _cavityParams.z;
      _2671 = select((_2661 > 0.0f), 0.0f, 1.0f);  // [sem: expr_sat]
    }
    _2673 = _cavityParams.x;
    _2674 = (_2673 == 0.0f);
    _2675 = select(_2674, 1.0f, _2671);
    if (_2653) {
      _2681 = (_2675 * _1971);
      _2682 = (_2675 * _1972);
      _2683 = (_2675 * _1973);
    } else {
      _2681 = _1971;
      _2682 = _1972;
      _2683 = _1973;
    }
    _2688 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1151), (1.0f - _2652)), 0.0f);
    _2699 = select(or(_2653, _1111), 1.0f, _2675) * _1877;
    if ((uint)_1370 > (uint)16) {
      if (and((_111 != 7), (!or((_111 == 6), or((_201 == 106), or(((uint)((int)(_111) + (int)(-27)) < (uint)2), or((_111 == 26), or(_1111, _2131)))))))) {
        _2730 = exp2(log2(_2647) * (saturate(_115 * 0.03125f) + 1.0f));
        _2732 = _viewPos.x;
        _2733 = _viewPos.y;
        _2734 = _viewPos.z;
        _2739 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_103, _104), 0.0f);  // [sem: _3__36__0__0__g_puddleMask_sampleLod]
        bool __branch_chain_2724;
        if (or((_111 == 15), or((_201 == 12), ((_109.x & 124) == 16)))) {
          _2758 = false;
          _2759 = true;
          __branch_chain_2724 = true;
        } else {
          if (!((uint)_111 > (uint)10)) {
            _2758 = true;
            _2759 = _2131;
            __branch_chain_2724 = true;
          } else {
            if ((uint)_111 < (uint)20) {
              _2758 = false;
              _2759 = _2131;
              __branch_chain_2724 = true;
            } else {
              if (!(_111 == 97)) {
                _2758 = (_111 != 107);
                _2759 = _2131;
                __branch_chain_2724 = true;
              } else {
                _2956 = _1955;
                _2957 = _2004;
                _2958 = _1945;
                _2959 = _1946;
                _2960 = _1947;
                __branch_chain_2724 = false;
              }
            }
          }
        }
        if (__branch_chain_2724) {
          if (_2739.w < 1.0f) {
            _2763 = _weatherCheckFlag;
            if ((_2763 & 5) == 5) {
              if (_2739.y < 1.0f) {
                _2769 = (_111 == 36);
                if (!_2769) {
                  _2772 = _climateTextureSize.x;
                  _2773 = _climateTextureSize.y;
                  _2779 = _climateTextureOnePixelMeter.x;
                  _2780 = _climateTextureOnePixelMeter.y;
                  _2791 = __3__36__0__0__g_climateSandTex.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_2772) >> 1))) + ((_2732 + _1105) / _2779)) / ((float)((int)(_2772)))), (1.0f - ((((float)((int)((int)(_2773) >> 1))) + ((_2734 + _1107) / _2780)) / ((float)((int)(_2773)))))), 0.0f);
                  _2797 = _2791.x;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2798 = _2791.y;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2799 = _2791.z;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2800 = _2791.w;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                } else {
                  _2797 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2798 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2799 = 0.1f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2800 = 0.5f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                }
                _2802 = _paramGlobalSand.x;
                _2804 = _paramGlobalSand.y;
                _2807 = 1.0f - saturate(((_2733 + _1106) - _2802) / _2804);
                if (!(_2807 <= 0.0f)) {
                  _2810 = saturate(_2730);  // [sem: _2730_sat]
                  _2823 = ((_2798 * 0.33951f) + (_2797 * 0.61312f)) + (_2799 * 0.04737f);
                  _2824 = ((_2798 * 0.91636f) + (_2797 * 0.0702f)) + (_2799 * 0.01345f);
                  _2825 = ((_2798 * 0.10958f) + (_2797 * 0.02062f)) + (_2799 * 0.8698f);
                  _2830 = select(_2759, 1.0f, ((float)((bool)(saturate(dot(float3(_713, _714, _715), float3(0.0f, 1.0f, 0.0f))) > 0.5f))));
                  _2832 = _enableSandAO;
                  bool __defer_2809_2865 = false;
                  if (_2832 == 1) {
                    _2835 = 1.0f - _2739.x;  // [sem: _3__36__0__0__g_puddleMask_sampleLod_derived]
                    if (_2769) {
                      _2866 = ((((_2835 * 10.0f) * _2800) * _2807) * _2810);
                      __defer_2809_2865 = true;
                    } else {
                      _2846 = saturate(_2800 + -0.5f);  // [sem: expr_sat]
                      _2869 = _2823;
                      _2870 = _2824;
                      _2871 = _2825;
                      _2872 = ((((_2846 * 2.0f) * max((_2830 * _2739.x), min((_2810 * ((_2739.x * 7.0f) + 3.0f)), (_2846 * 40.0f)))) + (((_2835 * 10.0f) * _2810) * saturate((0.5f - _2800) * 2.0f))) * _2807);
                    }
                  } else {
                    _2864 = ((_2807 * _2800) * _2739.x) * _2830;
                    if (_2769) {
                      _2866 = _2864;
                      __defer_2809_2865 = true;
                    } else {
                      _2869 = _2823;
                      _2870 = _2824;
                      _2871 = _2825;
                      _2872 = _2864;  // [sem: _2866_sat]
                    }
                  }
                  if (__defer_2809_2865) {
                    _2869 = _2823;
                    _2870 = _2824;
                    _2871 = _2825;
                    _2872 = saturate(_2866);  // [sem: _2866_sat]
                  }
                } else {
                  _2869 = 0.0f;
                  _2870 = 0.0f;
                  _2871 = 0.0f;
                  _2872 = 0.0f;  // [sem: _2866_sat]
                }
                _2876 = ((1.0f - _2739.w) * (1.0f - _2739.y)) * _2872;
                _2877 = (_2876 > 0.0001f);
                if (_2877) {
                  if (_2759) {
                    _2880 = saturate(_2876);  // [sem: _2876_sat]
                    _2907 = (((sqrt(_2869 * _1945) - _1945) * _2880) + _1945);
                    _2908 = (((sqrt(_2870 * _1946) - _1946) * _2880) + _1946);
                    _2909 = (((sqrt(_2871 * _1947) - _1947) * _2880) + _1947);
                  } else {
                    _2907 = ((_2876 * (_2869 - _1945)) + _1945);
                    _2908 = ((_2876 * (_2870 - _1946)) + _1946);
                    _2909 = ((_2876 * (_2871 - _1947)) + _1947);
                  }
                } else {
                  _2907 = _1945;
                  _2908 = _1946;
                  _2909 = _1947;
                }
                if (and(_2769, _2877)) {
                  if (_2759) {
                    _2924 = (((sqrt(_2004 * 0.25f) - _2004) * saturate(_2876)) + _2004);
                    _2925 = _2907;
                    _2926 = _2908;
                    _2927 = _2909;
                  } else {
                    _2924 = ((_2876 * (0.25f - _2004)) + _2004);
                    _2925 = _2907;
                    _2926 = _2908;
                    _2927 = _2909;
                  }
                } else {
                  _2924 = _2004;
                  _2925 = _2907;
                  _2926 = _2908;
                  _2927 = _2909;
                }
              } else {
                _2924 = _2004;
                _2925 = _1945;
                _2926 = _1946;
                _2927 = _1947;
              }
              _2928 = saturate(_2925);  // [sem: _2925_sat]
              _2929 = saturate(_2926);  // [sem: _2926_sat]
              _2930 = saturate(_2927);  // [sem: _2927_sat]
              _2935 = (_2924 * (1.0f - _2730)) + _2730;
              _2938 = ((_2924 - _2935) * _2739.y) + _2935;
              _2945 = (((_2730 * _2730) * _2739.z) * ((float)((bool)(_2758)))) * saturate(dot(float3(_713, _714, _715), float3(0.0f, 1.0f, 0.0f)));
              _2946 = _2945 * -0.5f;
              _2956 = (_1955 - (_2730 * _1955));
              _2957 = (_2938 - (_2945 * _2938));
              _2958 = ((_2946 * _2928) + _2928);
              _2959 = ((_2946 * _2929) + _2929);
              _2960 = ((_2946 * _2930) + _2930);
            } else {
              _2956 = _1955;
              _2957 = _2004;
              _2958 = _1945;
              _2959 = _1946;
              _2960 = _1947;
            }
          } else {
            _2956 = _1955;
            _2957 = _2004;
            _2958 = _1945;
            _2959 = _1946;
            _2960 = _1947;
          }
        }
        _2967 = (half)(half(_2956));
        _2968 = (half)(half(_2957));
        _2969 = (half)(half(_2958));
        _2970 = (half)(half(_2959));
        _2971 = (half)(half(_2960));
        _2972 = _2730;
      } else {
        _2967 = _1139;
        _2968 = _1140;
        _2969 = _1141;
        _2970 = _1142;
        _2971 = _1143;
        _2972 = _2647;
      }
    } else {
      _2967 = _1139;
      _2968 = _1140;
      _2969 = _1141;
      _2970 = _1142;
      _2971 = _1143;
      _2972 = _2647;
    }
    _2974 = __3__36__0__0__g_sceneShadowColor.Load(int3(_93, _95, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    _2978 = float(_2974.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _2979 = float(_2974.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _2980 = float(_2974.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    [branch]
    if (_1111) {
      _2983 = __3__36__0__0__g_sceneNormal.Load(int3(_93, _95, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      _2999 = min(1.0f, ((((float)((uint)((uint)(_2983.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3000 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2983.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3001 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2983.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3003 = rsqrt(dot(float3(_2999, _3000, _3001), float3(_2999, _3000, _3001)));  // [sem: invLength]
      _3011 = (half)(half(_3003 * _2999));
      _3012 = (half)(half(_3003 * _3000));
      _3013 = (half)(half(_3003 * _3001));
    } else {
      _3011 = _277;
      _3012 = _278;
      _3013 = _279;
    }
    _3015 = _sunDirection.y;
    _3016 = (_3015 > 0.0f);
    bool __branch_chain_3010;
    if (_3016) {
      __branch_chain_3010 = true;
    } else {
      _3019 = _moonDirection.y;
      if (_3015 > _3019) {
        __branch_chain_3010 = true;
      } else {
        __branch_chain_3010 = false;
      }
    }
    if (__branch_chain_3010) {
      _3022 = _sunDirection.x;
      _3023 = _sunDirection.z;
      _3028 = _3022;
      _3029 = _3015;
      _3030 = _3023;
    } else {
      _3025 = _moonDirection.x;
      _3026 = _moonDirection.z;
      _3028 = _3025;
      _3029 = _3019;
      _3030 = _3026;
    }
    bool __defer_3027_3035 = false;
    if (_3016) {
      __defer_3027_3035 = true;
    } else {
      _3033 = _moonDirection.y;
      if (_3015 > _3033) {
        __defer_3027_3035 = true;
      } else {
        _3071 = _precomputedAmbient7.w;
        _3073 = _underwaterLightExtinction;
        if (!(_3073 == 0.0f)) {
          _3077 = _atmosphereSeaBaseline;
          _3079 = _viewPos.y;
          _3080 = _underwaterExtinctionStartDepth;
          _3083 = _underwaterExtinctionEndDepth;
          _3088 = saturate(((_3077 - _3080) - _3079) / (_3083 - _3080));  // [sem: expr_sat]
        } else {
          _3088 = 0.0f;  // [sem: expr_sat]
        }
        _3090 = _underwatertExtinctionScale.x;
        _3095 = _exposure0.x;
        _3097 = _inverseExposureBoostMax;
        _3103 = _moonDirection.x;
        _3104 = _moonDirection.z;
        _3105 = _sunDirection.x;
        _3106 = _sunDirection.z;
        _3112 = ((exp2(((-0.0f - ((_3073 * _3088) * _3090)) / min(_3097, max(1.0f, _3095))) * 1.442695f) * _3071) * (0.5f - (dot(float3(_3105, _3015, _3106), float3(_3103, _3033, _3104)) * 0.5f)));
      }
    }
    if (__defer_3027_3035) {
      _3037 = _precomputedAmbient7.y;
      _3039 = _underwaterLightExtinction;
      if (!(_3039 == 0.0f)) {
        _3043 = _atmosphereSeaBaseline;
        _3045 = _viewPos.y;
        _3046 = _underwaterExtinctionStartDepth;
        _3049 = _underwaterExtinctionEndDepth;
        _3054 = saturate(((_3043 - _3046) - _3045) / (_3049 - _3046));  // [sem: expr_sat]
      } else {
        _3054 = 0.0f;  // [sem: expr_sat]
      }
      _3056 = _underwatertExtinctionScale.x;
      _3061 = _exposure0.x;
      _3063 = _inverseExposureBoostMax;
      _3112 = (exp2(((-0.0f - ((_3039 * _3054) * _3056)) / min(_3063, max(1.0f, _3061))) * 1.442695f) * _3037);
    }
    _3114 = _earthRadius;
    _3116 = _viewPos.x;
    _3117 = _viewPos.y;
    _3118 = _viewPos.z;
    _3119 = _3116 + _1105;
    _3121 = (_3114 + _1106) + _3117;
    _3122 = _3118 + _1107;
    _3128 = sqrt(((_3119 * _3119) + (_3121 * _3121)) + (_3122 * _3122));
    _3133 = dot(float3((_3119 / _3128), (_3121 / _3128), (_3122 / _3128)), float3(_3028, _3029, _3030));
    _3135 = _atmosphereThickness;
    _3139 = min(max(((_3128 - _3114) / _3135), 16.0f), (_3135 + -16.0f));
    _3147 = max(_3139, 0.0f);
    _3154 = (-0.0f - sqrt((_3147 + (_3114 * 2.0f)) * _3147)) / (_3147 + _3114);
    if (_3133 > _3154) {
      _3177 = ((exp2(log2(saturate((_3133 - _3154) / (1.0f - _3154))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _3177 = ((exp2(log2(saturate((_3154 - _3133) / (_3154 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    _3181 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_3139 + -16.0f) / (_3135 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _3177), 0.0f);
    _3185 = _rayleighScatteringColor;
    _3198 = _mieAerosolDensity;
    _3199 = _mieAerosolAbsorption;
    _3203 = ((_3181.y * 2e-05f) * _3198) * (_3199 + 1.0f);
    _3205 = _ozoneRatio;
    _3221 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_3185)) >> 16) & 255)))) * 1.9607843e-07f) + (_3205 * 2.0556001e-06f)) * _3181.x) + _3203) * -1.442695f);
    _3222 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_3185)) >> 8) & 255)))) * 1.9607843e-07f) + (_3205 * 4.9788005e-06f)) * _3181.x) + _3203) * -1.442695f);
    _3223 = exp2(((((_3205 * 2.1360002e-07f) + (((float)((uint)((uint)(_3185 & 255)))) * 1.9607843e-07f)) * _3181.x) + _3203) * -1.442695f);
    _3239 = sqrt(_2009);
    _3241 = _cloudAltitude;
    _3247 = (_3241 - (max(((_3239 * _3239) + -400000.0f), 0.0f) * 1e-06f)) - _3117;
    _3255 = _cloudThickness;
    _3259 = (_3255 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_3029 > 0.0f))) - (int)((int)(uint)((int)(_3029 < 0.0f)))))) * 0.5f))) + _3247;
    if (_1106 < _3247) {
      _3262 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3028, _3029, _3030));
      _3268 = select((abs(_3262) < 1e-08f), 1e+08f, ((_3259 - dot(float3(0.0f, 1.0f, 0.0f), float3(_1105, _1106, _1107))) / _3262));
      _3274 = ((_3268 * _3028) + _1105);
      _3275 = _3259;
      _3276 = ((_3268 * _3030) + _1107);
    } else {
      _3274 = _1105;
      _3275 = _1106;
      _3276 = _1107;
    }
    _3287 = _cloudScatteringCoefficient;
    _3288 = _distanceScale;
    _3296 = saturate(abs(_3029) * 4.0f);  // [sem: expr_sat]
    _3298 = (_3296 * _3296) * exp2(((_3288 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_3274 * 5e-05f) + 0.5f), ((_3275 - _3247) / _3255), ((_3276 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_3287 / _3288));
    _3305 = ((1.0f - _3298) * saturate(((_1106 - _3255) - _3247) * 0.1f)) + _3298;
    _3306 = _3305 * (((_3222 * 0.33951f) + (_3221 * 0.61312f)) + (_3223 * 0.04737f));
    _3307 = _3305 * (((_3222 * 0.91636f) + (_3221 * 0.0702f)) + (_3223 * 0.01345f));
    _3308 = _3305 * (((_3222 * 0.10958f) + (_3221 * 0.02062f)) + (_3223 * 0.8698f));
    _3325 = _lightingParams.x;
    if (!(_609) || !(or(((uint)_111 < (uint)20), (_111 == 107)))) {
      _3333 = (_111 == 20);
    } else {
      _3333 = true;
    }
    if (_111 == 19) {
      _3342 = true;
      _3345 = _3342;
      _3346 = (_111 == 106);
    } else {
      _3336 = (_111 == 107);
      if (!or((_201 == 26), or(_2131, (_111 == 28)))) {
        _3342 = _3336;
        _3345 = _3342;
        _3346 = (_111 == 106);
      } else {
        _3345 = _3336;
        _3346 = true;
      }
    }
    _3347 = float(_3011);
    _3348 = float(_3012);
    _3349 = float(_3013);
    if (_111 == 97) {
      _3360 = ((int)((uint)((uint)((int)(min16uint)((int)(((int)(((uint16_t)(__3__36__0__0__g_sceneDecalMask.Load(int3(_93, _95, 0)))).x)) & 2)))) >> 1) + (int)(97));
    } else {
      _3360 = _111;
    }
    _3363 = (_3360 == 40);
    _3367 = float(saturate(_199));
    _3368 = _3367 * _3367;
    _3369 = _3368 * _3368;
    _3370 = _3369 * _3369;
    _3372 = _bufferSizeAndInvSize.z;
    _3373 = _bufferSizeAndInvSize.w;
    _3381 = ((_3370 * _3370) * select(or(or(_305, or(_3345, _3346)), _3363), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_3372 * _98), (_3373 * _99)), 0.0f))).y);
    _3386 = _3347 - (_3381 * _3347);
    _3387 = (_3381 * (1.0f - _3348)) + _3348;
    _3388 = _3349 - (_3381 * _3349);
    _3390 = rsqrt(dot(float3(_3386, _3387, _3388), float3(_3386, _3387, _3388)));  // [sem: invLength]
    _3391 = _3386 * _3390;
    _3392 = _3387 * _3390;
    _3393 = _3388 * _3390;
    bool __branch_chain_3359;
    if (_3016) {
      __branch_chain_3359 = true;
    } else {
      _3396 = _moonDirection.y;
      if (_3015 > _3396) {
        __branch_chain_3359 = true;
      } else {
        __branch_chain_3359 = false;
      }
    }
    if (__branch_chain_3359) {
      _3399 = _sunDirection.x;
      _3400 = _sunDirection.z;
      _3405 = _3399;
      _3406 = _3015;
      _3407 = _3400;
    } else {
      _3402 = _moonDirection.x;
      _3403 = _moonDirection.z;
      _3405 = _3402;
      _3406 = _3396;
      _3407 = _3403;
    }
    _3408 = _3325 * _3112;
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The game converts the direct beam's transmittance to working space a second time
    //              here: _3306/_3307/_3308 are already the working-space result of that same matrix
    //              applied to the exp2 transmittance triple, scaled by the cloud blend. The matrix
    //              has unit row sums, so applying it twice preserves luminance and only desaturates,
    //              most visibly at low sun where the beam is strongly tinted. On uses the single
    //              conversion so low-sun light keeps the colour of the sky it arrives through.
    _3409 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_3306 * _3408) : ((((_3306 * 0.61312f) + (_3307 * 0.33951f)) + (_3308 * 0.04737f)) * _3408);
    _3410 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_3307 * _3408) : ((((_3306 * 0.0702f) + (_3307 * 0.91636f)) + (_3308 * 0.01345f)) * _3408);
    _3411 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_3308 * _3408) : ((((_3306 * 0.02062f) + (_3307 * 0.10958f)) + (_3308 * 0.8698f)) * _3408);
    // RenoDX: <<< [Patch: DirectLightMatrixFix]
    _3412 = _3405 - _1144;
    _3413 = _3406 - _1146;
    _3414 = _3407 - _1148;
    _3416 = rsqrt(dot(float3(_3412, _3413, _3414), float3(_3412, _3413, _3414)));  // [sem: invLength]
    _3417 = _3416 * _3412;
    _3418 = _3416 * _3413;
    _3419 = _3416 * _3414;
    _3420 = dot(float3(_3347, _3348, _3349), float3(_3405, _3406, _3407));
    _3421 = dot(float3(_3391, _3392, _3393), float3(_3405, _3406, _3407));
    _3423 = saturate(dot(float3(_3391, _3392, _3393), float3(_1145, _1147, _1149)));  // [sem: expr_sat]
    _3425 = saturate(dot(float3(_3391, _3392, _3393), float3(_3417, _3418, _3419)));  // [sem: expr_sat]
    _3428 = saturate(dot(float3(_3405, _3406, _3407), float3(_3417, _3418, _3419)));  // [sem: expr_sat]
    _3430 = float(max(0.010002136h, _2968));
    _3431 = saturate(_3420);  // [sem: _3420_sat]
    _3432 = _3430 * _3430;
    _3433 = _3432 * _3432;
    _3434 = 1.0f - _3433;
    _3435 = 1.0f - _3428;
    _3436 = _3435 * _3435;
    _3439 = ((_3436 * _3436) * _3435) + _3428;
    _3440 = 1.0f - _3431;
    _3441 = _3440 * _3440;
    _3446 = 1.0f - _3423;
    _3447 = _3446 * _3446;
    _3475 = saturate((_3431 * 0.31830987f) * ((((((1.0f - ((_3441 * _3441) * (_3440 * 0.75f))) * (1.0f - ((_3447 * _3447) * (_3446 * 0.75f)))) - _3439) * saturate((_3434 * 2.2f) + -0.5f)) + _3439) + ((exp2(-0.0f - (max(((_3434 * 73.2f) + -21.2f), 8.9f) * sqrt(_3425))) * _3428) * ((((_3434 * 34.5f) + -59.0f) * _3434) + 24.5f))));
    _3476 = (_3360 == 108);
    _3477 = _3360 & 126;
    bool __branch_chain_3404;
    if (or((_3360 == 98), or(_3476, (_3477 == 96)))) {
      _3489 = true;
      __branch_chain_3404 = true;
    } else {
      if ((uint)((int)(_3360) + (int)(-105)) < (uint)2) {
        _3489 = _179;
        __branch_chain_3404 = true;
      } else {
        if (!((uint)((int)(_3360) + (int)(-11)) < (uint)9)) {
          _3489 = false;
          __branch_chain_3404 = true;
        } else {
          __branch_chain_3404 = false;
        }
      }
    }
    if (__branch_chain_3404) {
      if (or((_3360 == 65), or((_3360 == 107), _3489))) {
        _3497 = 0.0f;
      } else {
        _3497 = float(_2967);
      }
    } else {
      _3497 = 0.0f;
    }
    _3499 = ((_3360 & 123) == 51);
    _3500 = float(_2969);
    _3501 = float(_2970);
    _3502 = float(_2971);
    if (_3499) {
      _3509 = saturate(((_3501 + _3500) + _3502) * 1.2f);  // [sem: expr_sat]
    } else {
      _3509 = 1.0f;  // [sem: expr_sat]
    }
    _3515 = (0.7f / min(max(max(max(_3500, _3501), _3502), 0.01f), 0.7f)) * _3509;
    _3525 = (((_3515 * _3500) + -0.04f) * _3497) + 0.04f;
    _3526 = (((_3515 * _3501) + -0.04f) * _3497) + 0.04f;
    _3527 = (((_3515 * _3502) + -0.04f) * _3497) + 0.04f;
    _3528 = float(_2968);
    _3529 = (_3477 == 64);
    _3532 = ((((int)(uint)(_3529)) & _2655) == 0);
    if (_3532) {
      _3544 = saturate(exp2((_3528 * _3528) * (_115 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3534 = _cavityParams.z;
      _3544 = select((_3534 > 0.0f), 0.0f, 1.0f);  // [sem: expr_sat]
    }
    _3545 = select(_2674, 1.0f, _3544);
    if (_3529) {
      _3551 = (_3545 * _3525);
      _3552 = (_3545 * _3526);
      _3553 = (_3545 * _3527);
    } else {
      _3551 = _3525;
      _3552 = _3526;
      _3553 = _3527;
    }
    _3556 = saturate(1.0f - saturate(dot(float3(_1145, _1147, _1149), float3(_3417, _3418, _3419))));  // [sem: expr_sat]
    _3557 = _3556 * _3556;
    _3559 = (_3557 * _3557) * _3556;
    _3562 = _3559 * saturate(_3552 * 50.0f);
    _3563 = 1.0f - _3559;
    if (!_305) {
      _3571 = saturate(_3421);  // [sem: _3421_sat]
      _3572 = 1.0f - _3432;
      _3584 = (((_3433 * _3425) - _3425) * _3425) + 1.0f;
      _3588 = (_3433 / ((_3584 * _3584) * 3.1415927f)) * (0.5f / ((((_3572 * _3423) + _3432) * _3421) + (((_3572 * _3421) + _3432) * _3423)));
      _3602 = ((_3571 * _2978) * max((_3588 * ((_3563 * _3551) + _3562)), 0.0f));
      _3603 = ((_3571 * _2979) * max((_3588 * ((_3563 * _3552) + _3562)), 0.0f));
      _3604 = ((_3571 * _2980) * max((_3588 * ((_3563 * _3553) + _3562)), 0.0f));
    } else {
      _3602 = 0.0f;
      _3603 = 0.0f;
      _3604 = 0.0f;
    }
    if (or(_3333, (_3477 == 6))) {
      _3613 = ((max(0.0f, (0.3f - _3420)) * 0.23190688f) + _3475);
    } else {
      _3613 = _3475;
    }
    if (_3363) {
      _3620 = max(0.0f, (0.3f - _3420)) * 0.23190688f;
      _3628 = ((_3620 + _3613) * _2978);
      _3629 = ((_3620 + _3613) * _2979);
      _3630 = ((_3620 + _3613) * _2980);
    } else {
      _3628 = (_2978 * _3613);
      _3629 = (_2979 * _3613);
      _3630 = (_2980 * _3613);
    }
    _3634 = (_3628 * _3409) + (_1935 * _1877);
    _3635 = (_3629 * _3410) + (_1936 * _1877);
    _3636 = (_3630 * _3411) + (_1937 * _1877);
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
    if (FOLIAGE_TRANSMISSION > 0.0f && ((uint)(_111 - 12) < 7u)) {
      float3 _rndx_ft = FoliageTransmission(
          float3(_1145, _1147, _1149),
          float3(_3405, _3406, _3407),
          float3(_3347, _3348, _3349),
          _3420,
          float3(_2978, _2979, _2980),
          float3(_3409, _3410, _3411));
      _3634 += _rndx_ft.x;
      _3635 += _rndx_ft.y;
      _3636 += _rndx_ft.z;
    }
    // RenoDX: <<< [Patch: FoliageTransmission]
    _3638 = _frameNumber.x;
    _3639 = (uint)((uint)(_3638)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_3639)) + (uint)((uint)(_93)))) | (int)((int)((uint)((uint)(_3639)) + (uint)((uint)(_95))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_93) >> 5), ((int)(_95) >> 5))] = float4((half)(half(_3634)), (half)(half(_3635)), (half)(half(_3636)), 1.0f);
    }
    _3654 = ((uint)(_3360 & 24) > (uint)23);
    if (_3532) {
      _3671 = saturate(exp2((_3528 * _3528) * (_115 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3661 = _cavityParams.z;
      _3671 = select((_3661 > 0.0f), select(_180, 0.0f, _1137), 1.0f);  // [sem: expr_sat]
    }
    _3673 = _cavityParams.x;
    _3678 = _underwaterLightExtinction;
    if (!(_3678 == 0.0f)) {
      _3682 = _atmosphereSeaBaseline;
      _3684 = _viewPos.y;
      _3685 = _underwaterExtinctionStartDepth;
      _3688 = _underwaterExtinctionEndDepth;
      _3694 = (-0.0f - saturate(((_3682 - _3685) - _3684) / (_3688 - _3685)));
    } else {
      _3694 = -0.0f;
    }
    _3696 = _underwatertExtinctionScale.x;
    _3700 = _exposure0.x;
    _3702 = _inverseExposureBoostMax;
    _3706 = exp2((((_3694 * _3678) * _3696) / min(_3702, max(1.0f, _3700))) * 1.442695f);
    _3722 = select(_3529, 1.0f, (select((_3673 == 0.0f), 1.0f, _3671) * select(and(_179, _3654), (1.0f - _1137), 1.0f)));
    _3726 = min(60000.0f, ((((((_2688.x * _2681) + _2688.y) * _2633) * _2699) - min(0.0f, (-0.0f - ((_3409 * _3602) * _3706)))) * _3722));
    _3727 = min(60000.0f, ((((((_2688.x * _2682) + _2688.y) * _2634) * _2699) - min(0.0f, (-0.0f - ((_3410 * _3603) * _3706)))) * _3722));
    _3728 = min(60000.0f, ((((((_2688.x * _2683) + _2688.y) * _2635) * _2699) - min(0.0f, (-0.0f - ((_3411 * _3604) * _3706)))) * _3722));
    _3730 = _renderParams.x;
    _3731 = 1.0f - _3730;
    _3741 = float(half((_3730 * _3500) + _3731));
    _3742 = float(half((_3730 * _3501) + _3731));
    _3743 = float(half((_3730 * _3502) + _3731));
    if (_3499) {
      _3750 = saturate(((_3741 + _3742) + _3743) * 1.2f);  // [sem: expr_sat]
    } else {
      _3750 = 1.0f;  // [sem: expr_sat]
    }
    _3751 = float(_2967);
    _3757 = (0.7f / min(max(max(max(_3741, _3742), _3743), 0.01f), 0.7f)) * _3750;
    _3764 = ((_3757 * _3741) + -0.04f) * _3751;
    _3765 = ((_3757 * _3742) + -0.04f) * _3751;
    _3766 = ((_3757 * _3743) + -0.04f) * _3751;
    _3767 = _3764 + 0.04f;
    _3768 = _3765 + 0.04f;
    _3769 = _3766 + 0.04f;
    _3773 = (_3767 * _2688.x) + _2688.y;
    _3774 = (_3768 * _2688.x) + _2688.y;
    _3775 = (_3769 * _2688.x) + _2688.y;
    _3777 = (1.0f - _2688.y) - _2688.x;
    _3784 = ((0.96f - _3764) * 0.04761905f) + _3767;
    _3785 = ((0.96f - _3765) * 0.04761905f) + _3768;
    _3786 = ((0.96f - _3766) * 0.04761905f) + _3769;
    _3803 = saturate(1.0f - _2972);  // [sem: expr_sat]
    _3804 = (((_3773 * _3784) / (1.0f - (_3784 * _3777))) * _3777) * _3803;
    _3805 = (((_3774 * _3785) / (1.0f - (_3785 * _3777))) * _3777) * _3803;
    _3806 = (((_3775 * _3786) / (1.0f - (_3786 * _3777))) * _3777) * _3803;
    _3817 = float(1.0h - _2967);
    _3827 = half(((_3741 * _3817) * saturate((1.0f - _3804) - _3773)) + _3804);
    _3828 = half(((_3742 * _3817) * saturate((1.0f - _3805) - _3774)) + _3805);
    _3829 = half(((_3743 * _3817) * saturate((1.0f - _3806) - _3775)) + _3806);
    _3831 = _renderParams2.x;
    if (and(_3529, (_3831 == 0.0f))) {
      _3845 = true;
      _3846 = (half)(exp2((half)((half)(log2(_3827)) * 0.5h)));
      _3847 = (half)(exp2((half)((half)(log2(_3828)) * 0.5h)));
      _3848 = (half)(exp2((half)((half)(log2(_3829)) * 0.5h)));
    } else {
      _3845 = false;
      _3846 = _3827;
      _3847 = _3828;
      _3848 = _3829;
    }
    _3849 = float(_3846);
    _3850 = float(_3847);
    _3851 = float(_3848);
    _3852 = _3849 * _3634;
    _3853 = _3850 * _3635;
    _3854 = _3851 * _3636;
    _3864 = (_3852 * select(_3845, _3849, 1.0f)) + (_3726 * _3751);
    _3865 = (_3853 * select(_3845, _3850, 1.0f)) + (_3727 * _3751);
    _3866 = (_3854 * select(_3845, _3851, 1.0f)) + (_3728 * _3751);
    if (!_136) {
      _3868 = QuadReadLaneAt(_3864, 0);
      _3869 = QuadReadLaneAt(_3865, 0);
      _3870 = QuadReadLaneAt(_3866, 0);
      _3871 = QuadReadLaneAt(_3864, 1);
      _3872 = QuadReadLaneAt(_3865, 1);
      _3873 = QuadReadLaneAt(_3866, 1);
      _3877 = QuadReadLaneAt(_3864, 2);
      _3878 = QuadReadLaneAt(_3865, 2);
      _3879 = QuadReadLaneAt(_3866, 2);
      _3883 = QuadReadLaneAt(_3864, 3);
      _3884 = QuadReadLaneAt(_3865, 3);
      _3885 = QuadReadLaneAt(_3866, 3);
      _3893 = ((((_3871 + _3868) + _3877) + _3883) * 0.25f);
      _3894 = ((((_3872 + _3869) + _3878) + _3884) * 0.25f);
      _3895 = ((((_3873 + _3870) + _3879) + _3885) * 0.25f);
    } else {
      _3893 = _3864;
      _3894 = _3865;
      _3895 = _3866;
    }
    _3898 = ((((int)(_93) | (int)(_95)) & 1) == 0);
    [branch]
    if (_3898) {
      _3900 = dot(float3(_3893, _3894, _3895), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_93) >> 1), ((int)(_95) >> 1))] = float4(min(60000.0f, _3893), min(60000.0f, _3894), min(60000.0f, _3895), min(60000.0f, select((_1735 != 0), (-0.0f - _3900), _3900)));
    }
    if (!_136) {
      _3913 = QuadReadLaneAt(_3726, 0);
      _3914 = QuadReadLaneAt(_3727, 0);
      _3915 = QuadReadLaneAt(_3728, 0);
      _3916 = QuadReadLaneAt(_3726, 1);
      _3917 = QuadReadLaneAt(_3727, 1);
      _3918 = QuadReadLaneAt(_3728, 1);
      _3922 = QuadReadLaneAt(_3726, 2);
      _3923 = QuadReadLaneAt(_3727, 2);
      _3924 = QuadReadLaneAt(_3728, 2);
      _3928 = QuadReadLaneAt(_3726, 3);
      _3929 = QuadReadLaneAt(_3727, 3);
      _3930 = QuadReadLaneAt(_3728, 3);
      _3938 = ((((_3916 + _3913) + _3922) + _3928) * 0.25f);
      _3939 = ((((_3917 + _3914) + _3923) + _3929) * 0.25f);
      _3940 = ((((_3918 + _3915) + _3924) + _3930) * 0.25f);
    } else {
      _3938 = _3726;
      _3939 = _3727;
      _3940 = _3728;
    }
    _3955 = _isPhotosensitiveMode_isAllolwBlood;
    _3960 = _exposure0.y;
    _3963 = (min(_3960, 20.0f) * 0.01f) * select(((_3955 & 2) != 0), 0.02f, 1.0f);
    _3970 = max(min(60000.0f, (_3963 * (pow(_3938, 1.25f)))), 1e-05f);
    _3971 = max(min(60000.0f, (_3963 * (pow(_3939, 1.25f)))), 1e-05f);
    _3972 = max(min(60000.0f, (_3963 * (pow(_3940, 1.25f)))), 1e-05f);
    _3978 = (max(max(_3970, _3971), _3972) + min(min(_3970, _3971), _3972)) * 0.5f;
    _3982 = min(_3978, 100.0f);
    _3983 = _3982 * (_3970 / _3978);
    _3984 = _3982 * (_3971 / _3978);
    _3985 = _3982 * (_3972 / _3978);
    _3986 = (float)((int)(_93));
    _3987 = (float)((int)(_95));
    _3991 = _bufferSizeAndInvSize.z;
    _3992 = _bufferSizeAndInvSize.w;
    _3994 = _glareSourceSpecularSize.x;
    _3995 = _glareSourceSpecularSize.y;
    _3996 = (float)((uint)((uint)(_3994)));
    _3997 = (float)((uint)((uint)(_3995)));
    _3998 = _3996 * _3991;
    _4000 = _3997 * _3992;
    _4004 = (int)(floor(_3998 * (_3986 + 1.0f)));
    _4005 = (int)(floor(_4000 * (_3987 + 1.0f)));
    if (_3898) {
      [branch]
      if (and((_4005 != ((int)(floor(_4000 * (_3987 + -1.0f))))), (_4004 != ((int)(floor(_3998 * (_3986 + -1.0f))))))) {
        _4025 = ((((float)((int)(_4004))) + 0.5f) / _3996) + _1227;
        _4026 = ((((float)((int)(_4005))) + 0.5f) / _3997) - _1228;
        _4028 = _glareSourceSpecularHistoryWeight;
        _4038 = select(or(or((_4025 < 0.0f), (_4025 > 1.0f)), or((_4026 < 0.0f), (_4026 > 1.0f))), 1.0f, saturate(max(_4028, max(_1920, saturate(1.0f - (saturate(_1769) * 2.0f))))));
        [branch]
        if (_4038 < 1.0f) {
          _4043 = __3__36__0__0__g_glareSourceSpecularPrev.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_4025, _4026), 0.0f);
          _4050 = min(0.0f, (-0.0f - _4043.x));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _4051 = min(0.0f, (-0.0f - _4043.y));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _4052 = min(0.0f, (-0.0f - _4043.z));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _4063 = (((_4050 + _3983) * _4038) - _4050);
          _4064 = (((_4051 + _3984) * _4038) - _4051);
          _4065 = (((_4052 + _3985) * _4038) - _4052);
        } else {
          _4063 = _3983;
          _4064 = _3984;
          _4065 = _3985;
        }
        __3__38__0__1__g_glareSourceSpecularUAV[int2(_4004, _4005)] = float3(_4063, _4064, _4065);
      }
    }
    if (_3654) {
      _4077 = and((_2967 == 0.0h), and(and((_3846 < 0.010002136h), (_3847 < 0.010002136h)), (_3848 < 0.010002136h)));
    } else {
      _4077 = false;
    }
    _4078 = (_3360 == 96);
    bool __defer_4076_4087 = false;
    if ((or(_3654, or(_3476, or(_4078, _3529)))) || ((!(or(_3654, or(_3476, or(_4078, _3529))))) && (and((_115 <= 10.0f), ((uint)((int)(_3360) + (int)(-97)) < (uint)2))))) {
      __defer_4076_4087 = true;
    } else {
      _4122 = (_3852 + _3726);
      _4123 = (_3853 + _3727);
      _4124 = (_3854 + _3728);
    }
    if (__defer_4076_4087) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_93, _95)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3726)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3727)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3728)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _2647)))))));
      _4106 = _enableSpecularBlur;
      bool __defer_4087_4113 = false;
      if (or(_3529, (_4106 != 0))) {
        if (!(_3360 == 65)) {
          __defer_4087_4113 = true;
        } else {
          _4122 = _3852;
          _4123 = _3853;
          _4124 = _3854;
        }
      } else {
        if (or(_4078, _3476)) {
          __defer_4087_4113 = true;
        } else {
          _4122 = _3852;
          _4123 = _3853;
          _4124 = _3854;
        }
      }
      if (__defer_4087_4113) {
        _4122 = (_3852 + _3726);
        _4123 = (_3853 + _3727);
        _4124 = (_3854 + _3728);
      }
    }
    _4125 = min(60000.0f, _4122);
    _4126 = min(60000.0f, _4123);
    _4127 = min(60000.0f, _4124);
    if (!_120) {
      [branch]
      if (_4077) {
        _4132 = __3__38__0__1__g_sceneColorUAV[int2(_93, _95)].x;
        _4133 = __3__38__0__1__g_sceneColorUAV[int2(_93, _95)].y;
        _4134 = __3__38__0__1__g_sceneColorUAV[int2(_93, _95)].z;
        _4139 = (_4132 + _4125);
        _4140 = (_4133 + _4126);
        _4141 = (_4134 + _4127);
      } else {
        _4139 = _4125;
        _4140 = _4126;
        _4141 = _4127;
      }
      _4143 = _renderParams.y;
      if (!(_4143 == 0.0f)) {
        _4147 = _exposure3.w;
        _4150 = dot(float3(_4139, _4140, _4141), float3(0.212671f, 0.71516f, 0.072169f));
        _4151 = min((max(0.01f, _4147) * 4096.0f), _4150);
        _4155 = max(1e-09f, _4150);
        _4160 = ((_4151 * _4139) / _4155);
        _4161 = ((_4151 * _4140) / _4155);
        _4162 = ((_4151 * _4141) / _4155);
      } else {
        _4160 = _4139;
        _4161 = _4140;
        _4162 = _4141;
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
      if (FOLIAGE_AO_STRENGTH > 0.0f && ((uint)(_111 - 12) < 7u)) {
        half4 _rndx_shadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_93, _95, 0));
        float _rndx_directRatio = saturate(dot(float3(_rndx_shadow.xyz), float3(0.333f, 0.333f, 0.333f)));
        float _rndx_sceneAO = saturate(1.0f - _1982);
        float _rndx_ao = lerp(1.0f, _rndx_sceneAO, _rndx_directRatio * FOLIAGE_AO_STRENGTH);
        _4160 *= _rndx_ao;
        _4161 *= _rndx_ao;
        _4162 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_93, _95)] = float4(_4160, _4161, _4162, 1.0f);
    }
  }
}
