// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Imports the shared options and helpers used by this shader's RenoDX patches. This dependency-only prefix adds no native executable statement; removing it restores the native shader body byte-for-byte.
#include "../shared.h"
#include "foliage_common.hlsli"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

Texture2D<float4> __3__36__0__0__g_puddleMask : register(t130, space36);

Texture2D<float4> __3__36__0__0__g_climateSandTex : register(t131, space36);

Texture2D<uint16_t> __3__36__0__0__g_sceneDecalMask : register(t132, space36);

Texture2D<float2> __3__36__0__0__g_texNetDensity : register(t183, space36);

Texture3D<float> __3__36__0__0__g_texCloudVolumeShadow : register(t201, space36);

Texture2D<float4> __3__36__0__0__g_specularResult : register(t149, space36);

Texture2D<float2> __3__36__0__0__g_iblBrdfLookup : register(t162, space36);

Texture2D<uint2> __3__36__0__0__g_stencilPrev : register(t134, space36);

Texture2D<half4> __3__36__0__0__g_diffuseResult : register(t189, space36);

Texture2D<half4> __3__36__0__0__g_diffuseResultPrev : register(t185, space36);

Texture2D<half4> __3__36__0__0__g_specularResultPrev : register(t58, space36);

Texture2D<half2> __3__36__0__0__g_sceneAO : register(t69, space36);

Texture2D<float> __3__36__0__0__g_specularSampleCountPrev : register(t70, space36);

Texture2D<uint4> __3__36__0__0__g_baseColor : register(t20, space36);

Texture2D<float4> __3__36__0__0__g_normal : register(t21, space36);

Texture2D<float2> __3__36__0__0__g_velocity : register(t22, space36);

Texture2D<uint> __3__36__0__0__g_sceneNormal : register(t23, space36);

Texture2D<uint> __3__36__0__0__g_sceneNormalPrev : register(t72, space36);

Texture2D<uint2> __3__36__0__0__g_normalDepthHalf : register(t51, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t49, space36);

Texture2D<uint> __3__36__0__0__g_depthOpaque : register(t75, space36);

Texture2D<uint> __3__36__0__0__g_depthOpaquePrev : register(t76, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t52, space36);

Texture2D<float4> __3__36__0__0__g_manyLightsMoments : register(t60, space36);

Texture2D<float> __3__36__0__0__g_specularRayHitDistance : register(t77, space36);

Texture2D<uint> __3__36__0__0__g_tiledManyLightsMasks : register(t16, space36);

ByteAddressBuffer __3__37__0__0__g_structureCounterBuffer : register(t26, space37);

Texture2D<half4> __3__36__0__0__g_sceneShadowColor : register(t54, space36);

RWTexture2D<float4> __3__38__0__1__g_diffuseHalfPrevUAV : register(u41, space38);

RWTexture2D<float4> __3__38__0__1__g_sceneColorUAV : register(u9, space38);

RWTexture2D<half4> __3__38__0__1__g_sceneSpecularUAV : register(u10, space38);

RWTexture2D<half4> __3__38__0__1__g_diffuseResultUAV : register(u11, space38);

RWTexture2D<half4> __3__38__0__1__g_specularResultUAV : register(u12, space38);

RWTexture2D<float> __3__38__0__1__g_specularSampleCountUAV : register(u13, space38);

RWTexture2D<half4> __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV : register(u18, space38);

cbuffer __3__35__0__0__SceneConstantBuffer : register(b18, space35) {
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
  float2 _sceneConstantDummy;
};

cbuffer __3__35__0__0__ExposureConstantBuffer : register(b35, space35) {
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
  float3 _weatherPadding : packoffset(c007.y);
};

cbuffer __3__35__0__0__AtmosphereConstantBuffer : register(b31, space35) {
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
};

cbuffer __3__35__0__0__PrecomputedAmbientConstantBuffer : register(b32, space35) {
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

cbuffer __3__35__0__0__TileConstantBuffer : register(b34, space35) {
  struct {
    uint4 g_tileIndex[4096];
  } __3__35__0__0__TileConstantBuffer_view : packoffset(c000.x);

  // Raw views preserve dynamic cbufferLoadLegacy.f32/i32 access.
  float4 __3__35__0__0__TileConstantBuffer_raw[4096] : packoffset(c0);
  uint4 __3__35__0__0__TileConstantBuffer_raw_uint[4096] : packoffset(c0);
};

cbuffer __3__35__0__0__EnvironmentLightingHistoryConstantBuffer : register(b27, space35) {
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
  int _62;
  int _63;
  int4 _71;
  int _81;
  int _85;
  uint _91;
  uint _93;
  float _96;
  float _97;
  float _101;
  float _102;
  float _104;
  uint2 _107;
  int _109;
  float _112;
  float _113;
  bool _118;
  float _119;
  float _120;
  bool _121;
  float _122;
  bool _123;
  float _124;
  bool _125;
  float _126;
  bool _127;
  half _268;
  half _269;
  half _270;
  half _271;
  half _272;
  int _456;
  int _505;
  int _506;
  float _507;
  float _508;
  bool _609;
  float _830;
  float _831;
  bool _1025;
  half _1033;
  float _1086;
  float _1097;
  float _1098;
  float _1106;
  float _1107;
  half _1108;
  half _1109;
  half _1110;
  half _1111;
  half _1112;
  bool _1142;
  float _1151;
  float _1192;
  float _1193;
  float _1281;
  float _1359;
  float _1528;
  float _1529;
  float _1530;
  float _1531;
  int _1532;
  float _1695;
  int _1696;
  float _1753;
  float _1764;
  float _1795;
  float _1880;
  float _1881;
  float _1882;
  float _1883;
  float _1888;
  float _1913;
  float _1941;
  bool _1953;
  half _1960;
  float _1986;
  float _2150;
  float _2167;
  float _2171;
  half _2195;
  half _2198;
  half _2199;
  float _2304;
  float _2305;
  float _2322;
  float _2340;
  float _2440;
  int _2441;
  int _2442;
  float _2443;
  float _2444;
  float _2445;
  float _2446;
  float _2597;
  float _2598;
  float _2599;
  float _2600;
  float _2664;
  float _2674;
  float _2675;
  float _2676;
  bool _2751;
  bool _2752;
  float _2790;
  float _2791;
  float _2792;
  float _2793;
  float _2859;
  float _2862;
  float _2863;
  float _2864;
  float _2865;
  float _2900;
  float _2901;
  float _2902;
  float _2917;
  float _2918;
  float _2919;
  float _2920;
  float _2949;
  float _2950;
  float _2951;
  float _2952;
  float _2953;
  half _2960;
  half _2961;
  half _2962;
  half _2963;
  half _2964;
  float _2965;
  half _3004;
  half _3005;
  half _3006;
  float _3021;
  float _3022;
  float _3023;
  float _3043;
  float _3108;
  float _3205;
  float _3206;
  float _3207;
  bool _3264;
  bool _3273;
  bool _3276;
  bool _3277;
  int _3291;
  float _3334;
  float _3335;
  float _3336;
  bool _3416;
  float _3424;
  float _3435;
  float _3470;
  float _3477;
  float _3478;
  float _3479;
  float _3528;
  float _3529;
  float _3530;
  float _3539;
  float _3583;
  half _3635;
  half _3636;
  half _3637;
  float _3647;
  float _3765;
  float _3766;
  float _3767;
  bool _3793;
  float _3829;
  float _3830;
  float _3831;
  float _3846;
  float _3847;
  float _3848;
  float _3867;
  float _3868;
  float _3869;
  uint4 _136;
  float4 _142;
  half _151;
  half _155;
  half _160;
  half _169;
  half _173;
  uint _176;
  bool _177;
  bool _178;
  float _188;
  float _189;
  float _190;
  float _192;
  half _196;
  half _197;
  half _198;
  int _199;
  bool _200;
  half _213;
  half _214;
  float _219;
  float _220;
  float _224;
  float _226;
  float _233;
  float _234;
  float _235;
  float _237;
  float _240;
  float _241;
  float _242;
  float _243;
  float _250;
  float _251;
  float _252;
  half _274;
  half _275;
  half _276;
  half _277;
  half _281;
  half _282;
  half _283;
  half _299;
  half _300;
  half _301;
  bool _302;
  bool _303;
  bool _304;
  uint _323;
  uint _331;
  uint _339;
  uint _347;
  uint _355;
  uint _363;
  uint _371;
  uint _379;
  uint _387;
  uint _395;
  uint _403;
  uint _411;
  uint _419;
  uint _427;
  uint _435;
  uint _443;
  int _485;
  int _486;
  int4 _511;
  int _516;
  int _520;
  int _524;
  int _528;
  float _555;
  float _560;
  float _561;
  float _562;
  float _563;
  float _564;
  float _565;
  float _566;
  float _567;
  int _568;
  int _569;
  int _570;
  int _571;
  bool _599;
  float _611;
  float _616;
  float _618;
  bool _635;
  bool _636;
  bool _637;
  int4 _666;
  float _685;
  float _686;
  float _687;
  float _689;
  float _693;
  float _694;
  float _695;
  float _711;
  float _712;
  float _713;
  float _715;
  float _734;
  float _735;
  float _736;
  float _738;
  float _757;
  float _758;
  float _759;
  float _761;
  float _766;
  float _779;
  float _780;
  float _781;
  float _782;
  float _787;
  float _790;
  float _793;
  float _796;
  float _799;
  float _832;
  float _833;
  float _834;
  float _835;
  float _836;
  float _837;
  float _838;
  float _839;
  bool _848;
  float _857;
  float _858;
  float _859;
  float _860;
  float _861;
  float _862;
  float _867;
  float _868;
  float _869;
  float _870;
  float _874;
  float _883;
  float _884;
  float _885;
  float _886;
  half4 _888;
  uint _898;
  half4 _899;
  uint _912;
  half4 _913;
  half4 _926;
  float4 _940;
  float4 _947;
  float4 _957;
  float4 _967;
  float _983;
  float _984;
  float _985;
  half2 _987;
  half2 _994;
  half2 _1002;
  half2 _1010;
  float _1035;
  float _1037;
  float _1073;
  float _1074;
  float _1075;
  float _1076;
  float _1078;
  bool _1080;
  uint _1088;
  half _1099;
  bool _1101;
  float _1113;
  float _1114;
  float _1115;
  float _1116;
  float _1117;
  float _1118;
  float _1120;
  int _1121;
  bool _1122;
  float _1179;
  float2 _1186;
  float _1195;
  float _1198;
  float _1199;
  float _1207;
  float _1213;
  float _1214;
  int _1217;
  int _1218;
  float _1219;
  float _1220;
  float _1225;
  float _1226;
  int4 _1228;
  int _1251;
  float _1289;
  float _1290;
  float _1291;
  float _1292;
  float _1296;
  float _1313;
  float _1314;
  float _1317;
  bool _1332;
  float _1334;
  float _1336;
  int _1339;
  bool _1340;
  float _1365;
  float _1370;
  float _1371;
  float _1372;
  float _1373;
  float _1374;
  float _1375;
  float _1376;
  float _1377;
  float _1379;
  float _1392;
  float _1393;
  float _1394;
  float _1395;
  int _1397;
  int _1398;
  int _1399;
  int _1400;
  bool _1422;
  int _1424;
  bool _1426;
  int _1428;
  bool _1430;
  int _1432;
  bool _1434;
  bool _1447;
  bool _1456;
  bool _1478;
  int4 _1534;
  float _1553;
  float _1554;
  float _1555;
  float _1557;
  float _1562;
  float _1577;
  float _1578;
  float _1579;
  float _1581;
  float _1586;
  float _1601;
  float _1602;
  float _1603;
  float _1605;
  float _1610;
  float _1625;
  float _1626;
  float _1627;
  float _1629;
  float _1634;
  float _1637;
  float _1654;
  float _1655;
  float _1656;
  float _1657;
  float _1662;
  float _1664;
  float _1666;
  float _1668;
  float _1670;
  float _1671;
  float _1672;
  float _1673;
  int _1676;
  int _1677;
  int _1685;
  int _1687;
  float _1706;
  uint _1707;
  half4 _1709;
  uint _1714;
  half4 _1715;
  half4 _1720;
  half4 _1725;
  float _1730;
  float _1739;
  float _1744;
  float _1757;
  float _1760;
  float _1765;
  float _1767;
  float4 _1770;
  float _1775;
  float _1777;
  float _1779;
  float _1780;
  float _1781;
  float _1782;
  float _1837;
  float _1854;
  float _1855;
  float _1856;
  float _1859;
  float _1875;
  float _1895;
  float _1896;
  float _1897;
  float _1904;
  float _1905;
  float _1906;
  float _1914;
  float _1920;
  float _1930;
  float _1931;
  float _1932;
  float _1933;
  bool _1942;
  float _1962;
  float _1966;
  float _1967;
  float _1968;
  float _1974;
  float _1987;
  float _1990;
  float _1991;
  float _1992;
  float _1993;
  float _1998;
  float _2003;
  float _2005;
  float _2007;
  float _2031;
  float _2035;
  float _2039;
  float _2043;
  float _2073;
  float _2089;
  float _2092;
  float _2093;
  float _2094;
  float _2095;
  float _2106;
  float _2110;
  float _2115;
  float _2141;
  float _2152;
  float _2158;
  bool _2159;
  float _2177;
  float _2181;
  half _2187;
  half _2193;
  float _2200;
  float _2201;
  float _2202;
  float _2215;
  float _2216;
  float _2217;
  float _2218;
  float _2258;
  float _2263;
  float _2264;
  float _2265;
  float _2266;
  float _2267;
  float _2275;
  float _2277;
  float _2292;
  bool _2294;
  float _2306;
  float _2307;
  float _2341;
  float _2352;
  float _2353;
  int _2356;
  int _2357;
  float _2358;
  float _2359;
  int4 _2369;
  int _2376;
  float _2405;
  float _2406;
  float _2407;
  float _2408;
  float _2423;
  float _2424;
  float _2425;
  float _2426;
  bool _2447;
  uint _2448;
  half4 _2450;
  float _2463;
  uint _2469;
  half4 _2470;
  float _2483;
  half4 _2493;
  float _2506;
  half4 _2516;
  float _2529;
  float _2551;
  float _2553;
  float _2555;
  float _2557;
  float _2558;
  float _2566;
  float _2569;
  float _2576;
  float _2601;
  float _2602;
  float _2603;
  float _2616;
  float _2626;
  float _2627;
  float _2628;
  float _2640;
  float _2645;
  bool _2646;
  int _2648;
  bool _2667;
  float _2668;
  float2 _2681;
  float _2692;
  float _2723;
  float4 _2732;
  bool _2762;
  float4 _2784;
  float _2800;
  float _2803;
  float _2816;
  float _2817;
  float _2818;
  float _2823;
  float _2828;
  float _2839;
  float _2857;
  float _2869;
  bool _2870;
  float _2873;
  float _2921;
  float _2922;
  float _2923;
  float _2928;
  float _2931;
  float _2938;
  float _2939;
  half4 _2967;
  float _2971;
  float _2972;
  float _2973;
  uint _2976;
  float _2992;
  float _2993;
  float _2994;
  float _2996;
  bool _3009;
  float _3050;
  float _3052;
  float _3053;
  float _3059;
  float _3064;
  float _3070;
  float _3078;
  float _3085;
  float2 _3112;
  float _3134;
  float _3152;
  float _3153;
  float _3154;
  float _3170;
  float _3178;
  float _3190;
  float _3193;
  float _3199;
  float _3227;
  float _3229;
  float _3236;
  float _3237;
  float _3238;
  float _3239;
  bool _3267;
  float _3278;
  float _3279;
  float _3280;
  float _3296;
  float _3297;
  float _3298;
  float _3299;
  float _3310;
  float _3315;
  float _3316;
  float _3317;
  float _3319;
  float _3320;
  float _3321;
  float _3322;
  float _3337;
  float _3338;
  float _3339;
  float _3340;
  float _3341;
  float _3342;
  float _3343;
  float _3345;
  float _3346;
  float _3347;
  float _3348;
  float _3349;
  float _3350;
  float _3352;
  float _3354;
  float _3357;
  float _3359;
  float _3360;
  float _3361;
  float _3362;
  float _3363;
  float _3364;
  float _3365;
  float _3368;
  float _3369;
  float _3370;
  float _3375;
  float _3376;
  float _3404;
  int _3405;
  bool _3425;
  float _3426;
  float _3427;
  float _3428;
  float _3441;
  float _3451;
  float _3452;
  float _3453;
  float _3454;
  bool _3455;
  bool _3458;
  float _3471;
  float _3482;
  float _3483;
  float _3485;
  float _3488;
  float _3489;
  float _3497;
  float _3498;
  float _3510;
  float _3514;
  float _3546;
  float _3547;
  float _3548;
  uint _3551;
  bool _3566;
  float _3601;
  float _3605;
  float _3606;
  float _3607;
  float _3610;
  half _3617;
  half _3618;
  half _3619;
  float _3638;
  float _3639;
  float _3640;
  float _3648;
  float _3654;
  float _3661;
  float _3662;
  float _3663;
  float _3664;
  float _3665;
  float _3666;
  float _3670;
  float _3671;
  float _3672;
  float _3674;
  float _3681;
  float _3682;
  float _3683;
  float _3700;
  float _3701;
  float _3702;
  float _3703;
  float _3714;
  half _3724;
  half _3725;
  half _3726;
  float _3730;
  float _3731;
  float _3732;
  float _3736;
  float _3737;
  float _3738;
  float _3740;
  float _3741;
  float _3742;
  float _3743;
  float _3744;
  float _3745;
  float _3749;
  float _3750;
  float _3751;
  float _3755;
  float _3756;
  float _3757;
  float _3772;
  float _3832;
  float _3833;
  float _3834;
  float _3839;
  float _3840;
  float _3841;
  float _3857;
  float _3858;
  float _3862;
  int _49[4];
  _62 = (int)(SV_GroupID.x) & 15;
  _63 = (uint)((uint)(_62)) >> 2;
  _71 = asint(__3__35__0__0__TileConstantBuffer_raw_uint[((int)((uint)(SV_GroupID.x) >> 7))]);
  _49[0] = _71.x;
  _49[1] = _71.y;
  _49[2] = _71.z;
  _49[3] = _71.w;
  _81 = _49[(((uint)(SV_GroupID.x) >> 5) & 3)];
  _85 = select((((int)(SV_GroupID.x) & 16) == 0), _81, ((uint)((uint)(_81)) >> 16));
  _91 = (uint)((uint)((uint)((int)((int)(_62) - (int)((int)(_63) << 2)) << 3)) + (uint)(SV_GroupThreadID.x)) + (uint)((uint)(((int)((uint)((uint)(_85)) << 5)) & 8160));
  _93 = (uint)((uint)((uint)((int)(_63) << 3)) + (uint)(SV_GroupThreadID.y)) + (uint)((uint)(((uint)((uint)(_85)) >> 3) & 8160));
  _96 = ((float)((uint)((uint)(_91)))) + 0.5f;
  _97 = ((float)((uint)((uint)(_93)))) + 0.5f;
  _101 = _bufferSizeAndInvSize.z * _96;
  _102 = _97 * _bufferSizeAndInvSize.w;
  _104 = __3__36__0__0__g_depth.Load(int3(_91, _93, 0));  // [sem: _3__36__0__0__g_depth_load]
  _107 = __3__36__0__0__g_stencil.Load(int3(_91, _93, 0));  // [sem: _3__36__0__0__g_stencil_load]
  _109 = _107.x & 127;  // [sem: _3__36__0__0__g_stencil_load_derived]
  _112 = max(1e-07f, _104.x);  // [sem: _3__36__0__0__g_depth_load_derived]
  _113 = _nearFarProj.x / _112;
  _118 = ((_104.x < 1e-07f) || (_104.x == 1.0f)) || (_109 == 10);
  _119 = (float)((bool)(_118));
  _120 = QuadReadLaneAt(_119, 0);
  _121 = !(_120 == 0.0f);
  _122 = QuadReadLaneAt(_119, 1);
  _123 = !(_122 == 0.0f);
  _124 = QuadReadLaneAt(_119, 2);
  _125 = !(_124 == 0.0f);
  _126 = QuadReadLaneAt(_119, 3);
  _127 = !(_126 == 0.0f);
  if (!(((_121 && _123) && _125) && _127)) {
    _136 = __3__36__0__0__g_baseColor.Load(int3(_91, _93, 0));  // [sem: _3__36__0__0__g_baseColor_load]
    _142 = __3__36__0__0__g_normal.Load(int3(_91, _93, 0));  // [sem: _3__36__0__0__g_normal_load]
    _151 = half(((float)((uint)((uint)(((uint)((uint)(_136.x)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _155 = half(((float)((uint)((uint)(_136.x & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _160 = half(((float)((uint)((uint)(((uint)((uint)(_136.y)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _169 = half(((float)((uint)((uint)(((uint)((uint)(_136.w)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _173 = half(((float)((uint)((uint)(_136.w & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _176 = (uint)((_142.w * 3.0f) + 0.5f);  // [sem: _3__36__0__0__g_normal_load_derived]
    _177 = (_176 == 1);
    _178 = (_176 == 3);
    _188 = (saturate(_142.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _189 = (saturate(_142.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _190 = (saturate(_142.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _192 = rsqrt(dot(float3(_188, _189, _190), float3(_188, _189, _190)));  // [sem: invLength]
    _196 = half(_192 * _188);
    _197 = half(_192 * _189);
    _198 = half(_190 * _192);
    _199 = _107.x & 126;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _200 = (_199 == 24);
    if (!_200) {
      _213 = ((half)(_169 * 2.0h)) + -1.0h;
      _214 = ((half)(_173 * 2.0h)) + -1.0h;
      _219 = float(_213 + _214) * 0.5f;
      _220 = float(_213 - _214) * 0.5f;
      _224 = (1.0f - abs(_219)) - abs(_220);
      _226 = rsqrt(dot(float3(_219, _220, _224), float3(_219, _220, _224)));  // [sem: invLength]
      _233 = float(_196);
      _234 = float(_197);
      _235 = float(_198);
      _237 = select((_198 >= 0.0h), 1.0f, -1.0f);
      _240 = -0.0f - (1.0f / (_237 + _235));
      _241 = _234 * _240;
      _242 = _241 * _233;
      _243 = _237 * _233;
      _250 = float(half(_226 * _219));
      _251 = float(half(_226 * _220));
      _252 = float(half(_226 * _224));
      _268 = (half)(half(((float)((uint)((uint)(_136.z & 255)))) * 0.003921569f));
      _269 = (half)(half(((float)((uint)((uint)(((uint)((uint)(_136.z)) >> 8) & 255)))) * 0.003921569f));
      _270 = (half)(half(mad(_252, _233, mad(_251, _242, (_250 * (((_243 * _233) * _240) + 1.0f))))));
      _271 = (half)(half(mad(_252, _234, mad(_251, ((_241 * _234) + _237), ((_250 * _237) * _242)))));
      _272 = (half)(half(mad(_252, _235, mad(_251, (-0.0f - _234), (-0.0f - (_243 * _250))))));
    } else {
      _268 = _173;
      _269 = _169;
      _270 = _196;
      _271 = _197;
      _272 = _198;
    }
    _274 = rsqrt((half)(dot(half3(_270, _271, _272), half3(_270, _271, _272))));  // [sem: invLength]
    _275 = _274 * _270;
    _276 = _274 * _271;
    _277 = _274 * _272;
    _281 = saturate((half)(_151 * _151));  // [sem: expr_sat]
    _282 = saturate((half)(_155 * _155));  // [sem: expr_sat]
    _283 = saturate((half)(_160 * _160));  // [sem: expr_sat]
    // [sem: expr_sat]
    _299 = saturate((half)(((half)(((half)(_282 * 0.3395996h)) + ((half)(_281 * 0.61328125h)))) + ((half)(_283 * 0.04736328h))));
    // [sem: expr_sat]
    _300 = saturate((half)(((half)(((half)(_282 * 0.9165039h)) + ((half)(_281 * 0.07019043h)))) + ((half)(_283 * 0.013450623h))));
    // [sem: expr_sat]
    _301 = saturate((half)(((half)(((half)(_282 * 0.109558105h)) + ((half)(_281 * 0.020614624h)))) + ((half)(_283 * 0.8696289h))));
    _302 = (_109 == 24);
    _303 = (_109 == 29);
    _304 = _302 || _303;
    if (_303) {
      _323 = (uint)((uint)((_bufferSizeAndInvSize.x * ((float)((int)(_93)))) + ((float)((int)(_91))))) + (uint)((uint)((((int)((uint)((uint)((uint)(_frameNumber.x)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_frameNumber.x)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_frameNumber.x)) >> 5) + (int)(-939442524))));
      _331 = (uint)((uint)((((int)((uint)((uint)((uint)(_323)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_323)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_323)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_frameNumber.x));
      _339 = (uint)((uint)((((int)((uint)((uint)((uint)(_331)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_331)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_331)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_323));
      _347 = (uint)((uint)((((int)((uint)((uint)((uint)(_339)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_339)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_339)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_331));
      _355 = (uint)((uint)((((int)((uint)((uint)((uint)(_347)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_347)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_347)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_339));
      _363 = (uint)((uint)((((int)((uint)((uint)((uint)(_355)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_355)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_355)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_347));
      _371 = (uint)((uint)((((int)((uint)((uint)((uint)(_363)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_363)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_363)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_355));
      _379 = (uint)((uint)((((int)((uint)((uint)((uint)(_371)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_371)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_371)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_363));
      _387 = (uint)((uint)((((int)((uint)((uint)((uint)(_379)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_379)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_379)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_371));
      _395 = (uint)((uint)((((int)((uint)((uint)((uint)(_387)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_387)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_387)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_379));
      _403 = (uint)((uint)((((int)((uint)((uint)((uint)(_395)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_395)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_395)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_387));
      _411 = (uint)((uint)((((int)((uint)((uint)((uint)(_403)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_403)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_403)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_395));
      _419 = (uint)((uint)((((int)((uint)((uint)((uint)(_411)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_411)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_411)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_403));
      _427 = (uint)((uint)((((int)((uint)((uint)((uint)(_419)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_419)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_419)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_411));
      _435 = (uint)((uint)((((int)((uint)((uint)((uint)(_427)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_427)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_427)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_419));
      _443 = (uint)((uint)((((int)((uint)((uint)((uint)(_435)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_435)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_435)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_427));
      if ((_435 & 16777215) == 0) {
        _456 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_443)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_443)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_443)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_435))));
      } else {
        _456 = _435;
      }
      _485 = (int)(min(max(((((saturate(1.0f - (_113 * 0.015625f)) * 4.0f) * ((((float)((uint)((uint)(((int)((uint)((uint)(_456)) * (uint)(48271))) & 16777215)))) * 1.1920929e-07f) + -1.0f)) + ((float)((int)((int)((uint)((uint)(max((int)(1), (int)(_91)))) + (uint)(-1)))))) * 0.5f), 0.0f), ((_bufferSizeAndInvSize.x * 0.5f) + -2.0f)));
      _486 = (int)(min(max((((float)((int)((int)((uint)((uint)(max((int)(1), (int)(_93)))) + (uint)(-1))))) * 0.5f), 0.0f), ((_bufferSizeAndInvSize.y * 0.5f) + -2.0f)));
      _505 = _485;
      _506 = _486;
      _507 = ((_bufferSizeAndInvSize.z * 2.0f) * (((float)((int)(_485))) + 0.5f));
      _508 = ((_bufferSizeAndInvSize.w * 2.0f) * (((float)((int)(_486))) + 0.5f));
    } else {
      _505 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_91)))) + (uint)(-1))) >> 1);
      _506 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_93)))) + (uint)(-1))) >> 1);
      _507 = _101;
      _508 = _102;
    }
    _511 = __3__36__0__0__g_normalDepthHalf.GatherGreen(__3__40__0__0__g_samplerPoint, float2(_507, _508));  // [sem: _3__36__0__0__g_normalDepthHalf_gather]
    _516 = (uint)((uint)(_511.w)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _520 = (uint)((uint)(_511.z)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _524 = (uint)((uint)(_511.x)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _528 = (uint)((uint)(_511.y)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _555 = (max(0.0f, (_113 + -1.0f)) * 0.05f) * _temporalReprojectionParams.y;
    _560 = max(0.0f, (abs(_113 - (_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_511.w & 16777215)))) * 5.960465e-08f)))) - _555));
    _561 = max(0.0f, (abs(_113 - (_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_511.z & 16777215)))) * 5.960465e-08f)))) - _555));
    _562 = max(0.0f, (abs(_113 - (_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_511.x & 16777215)))) * 5.960465e-08f)))) - _555));
    _563 = max(0.0f, (abs(_113 - (_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_511.y & 16777215)))) * 5.960465e-08f)))) - _555));
    _564 = _560 * _560;
    _565 = _561 * _561;
    _566 = _562 * _562;
    _567 = _563 * _563;
    _568 = _516 & 127;
    _569 = _520 & 127;
    _570 = _524 & 127;
    _571 = _528 & 127;
    _599 = ((uint)_109 > (uint)11);
    if (_599) {
      if (!(((uint)_109 < (uint)21) || (_109 == 107))) {
        _609 = (_109 == 7);
      } else {
        _609 = true;
      }
    } else {
      if (!(_109 == 6)) {
        _609 = (_109 == 7);
      } else {
        _609 = true;
      }
    }
    _611 = _113 * _113;
    _616 = (_611 * 0.2f) + 1.0f;
    _618 = select(_609, -7.213475f, -72.13475f) * (1.0f / ((select(_609, 0.05f, 0.01f) * _611) + 1.0f));
    _635 = (_199 == 66);
    _636 = (_109 == 53);
    _637 = _635 || _636;
    _666 = __3__36__0__0__g_normalDepthHalf.GatherRed(__3__40__0__0__g_samplerPoint, float2(_507, _508));  // [sem: _3__36__0__0__g_normalDepthHalf_gather]
    _685 = min(1.0f, ((((float)((uint)((uint)(_666.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _686 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_666.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _687 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_666.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _689 = rsqrt(dot(float3(_685, _686, _687), float3(_685, _686, _687)));  // [sem: invLength]
    _693 = float(_275);
    _694 = float(_276);
    _695 = float(_277);
    _711 = min(1.0f, ((((float)((uint)((uint)(_666.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _712 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_666.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _713 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_666.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _715 = rsqrt(dot(float3(_711, _712, _713), float3(_711, _712, _713)));  // [sem: invLength]
    _734 = min(1.0f, ((((float)((uint)((uint)(_666.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _735 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_666.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _736 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_666.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _738 = rsqrt(dot(float3(_734, _735, _736), float3(_734, _735, _736)));  // [sem: invLength]
    _757 = min(1.0f, ((((float)((uint)((uint)(_666.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _758 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_666.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _759 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_666.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _761 = rsqrt(dot(float3(_757, _758, _759), float3(_757, _758, _759)));  // [sem: invLength]
    _766 = select(_303, 8192.0f, 256.0f);
    _779 = exp2(log2(saturate(dot(float3(_693, _694, _695), float3((_689 * _685), (_689 * _686), (_689 * _687))))) * _766);
    _780 = exp2(log2(saturate(dot(float3(_693, _694, _695), float3((_715 * _711), (_715 * _712), (_715 * _713))))) * _766);
    _781 = exp2(log2(saturate(dot(float3(_693, _694, _695), float3((_738 * _734), (_738 * _735), (_738 * _736))))) * _766);
    _782 = exp2(log2(saturate(dot(float3(_693, _694, _695), float3((_761 * _757), (_761 * _758), (_761 * _759))))) * _766);
    _787 = 1.0f / max(1e-06f, (((_780 + _779) + _781) + _782));
    _790 = ((select((_564 > _616), 0.0f, exp2(_618 * _564)) * ((float)((bool)(!(_637 ^ (((_516 & 126) == 66) || (_568 == 53))))))) * _779) * _787;
    _793 = ((select((_565 > _616), 0.0f, exp2(_618 * _565)) * ((float)((bool)(!(_637 ^ (((_520 & 126) == 66) || (_569 == 53))))))) * _780) * _787;
    _796 = ((select((_566 > _616), 0.0f, exp2(_618 * _566)) * ((float)((bool)(!(_637 ^ (((_524 & 126) == 66) || (_570 == 53))))))) * _781) * _787;
    _799 = ((select((_567 > _616), 0.0f, exp2(_618 * _567)) * ((float)((bool)(!(_637 ^ (((_528 & 126) == 66) || (_571 == 53))))))) * _782) * _787;
    if (_303) {
      _830 = abs(((((float)((int)(_91))) * 0.5f) + -0.25f) - ((float)((int)(_505))));
      _831 = abs(((((float)((int)(_93))) * 0.5f) + -0.25f) - ((float)((int)(_506))));
    } else {
      _830 = (((float)((uint)((uint)((uint)((uint)(_91)) - (uint)((uint)((uint)(_505)) << 1)) - (uint)((uint)(_frameNumber.x & 1))))) * 0.5f);
      _831 = (((float)((uint)((uint)((uint)((uint)(_93)) - (uint)((uint)((uint)(_506)) << 1)) - (uint)((uint)(((uint)((uint)(_frameNumber.x)) >> 1) & 1))))) * 0.5f);
    }
    _832 = saturate(_830);  // [sem: _830_sat]
    _833 = saturate(_831);  // [sem: _831_sat]
    _834 = 1.0f - _832;
    _835 = 1.0f - _833;
    _836 = _835 * _834;
    _837 = _835 * _832;
    _838 = _834 * _833;
    _839 = _833 * _832;
    _848 = (_109 != 29) && ((_799 == 0.0f) && ((_796 == 0.0f) && ((_790 == 0.0f) && (_793 == 0.0f))));
    _857 = saturate(_836 * select(_848, 1.0f, _790));  // [sem: expr_sat]
    _858 = saturate(_837 * select(_848, 1.0f, _793));  // [sem: expr_sat]
    _859 = saturate(_838 * select(_848, 1.0f, _796));  // [sem: expr_sat]
    _860 = saturate(_839 * select(_848, 1.0f, _799));  // [sem: expr_sat]
    _861 = dot(float4(_857, _858, _859, _860), float4(1.0f, 1.0f, 1.0f, 1.0f));
    _862 = max(0.0f, _861);
    _867 = saturate(_857 / _862);  // [sem: expr_sat]
    _868 = saturate(_858 / _862);  // [sem: expr_sat]
    _869 = saturate(_859 / _862);  // [sem: expr_sat]
    _870 = saturate(_860 / _862);  // [sem: expr_sat]
    _874 = (float)((bool)(((((_571 == 6) || ((_571 == 107) || ((uint)((int)(_571) + (int)(-12)) < (uint)9))) || (((_570 == 6) || ((_570 == 107) || ((uint)((int)(_570) + (int)(-12)) < (uint)9))) || (((_568 == 6) || ((_568 == 107) || ((uint)((int)(_568) + (int)(-12)) < (uint)9))) || ((_569 == 6) || ((_569 == 107) || ((uint)((int)(_569) + (int)(-12)) < (uint)9)))))) || _609) && (_861 < 0.0001f)));
    _883 = ((_836 - _867) * _874) + _867;
    _884 = ((_837 - _868) * _874) + _868;
    _885 = ((_838 - _869) * _874) + _869;
    _886 = ((_839 - _870) * _874) + _870;
    half4 _888 = __3__36__0__0__g_diffuseResult.Load(int3(_505, _506, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _898 = (uint)((uint)(_505)) + (uint)(1);
    half4 _899 = __3__36__0__0__g_diffuseResult.Load(int3(_898, _506, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _912 = (uint)((uint)(_506)) + (uint)(1);
    half4 _913 = __3__36__0__0__g_diffuseResult.Load(int3(_505, _912, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    half4 _926 = __3__36__0__0__g_diffuseResult.Load(int3(_898, _912, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _940 = __3__36__0__0__g_specularResult.Load(int3(_505, _506, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _947 = __3__36__0__0__g_specularResult.Load(int3(_898, _506, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _957 = __3__36__0__0__g_specularResult.Load(int3(_505, _912, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _967 = __3__36__0__0__g_specularResult.Load(int3(_898, _912, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _983 = -0.0f - min(0.0f, (-0.0f - ((((float(_888.x) * _883) + (float(_899.x) * _884)) + (float(_913.x) * _885)) + (float(_926.x) * _886))));
    _984 = -0.0f - min(0.0f, (-0.0f - ((((float(_888.y) * _883) + (float(_899.y) * _884)) + (float(_913.y) * _885)) + (float(_926.y) * _886))));
    _985 = -0.0f - min(0.0f, (-0.0f - ((((float(_888.z) * _883) + (float(_899.z) * _884)) + (float(_913.z) * _885)) + (float(_926.z) * _886))));
    half2 _987 = __3__36__0__0__g_sceneAO.Load(int3(_505, _506, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    half2 _994 = __3__36__0__0__g_sceneAO.Load(int3(_898, _506, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    half2 _1002 = __3__36__0__0__g_sceneAO.Load(int3(_505, _912, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    half2 _1010 = __3__36__0__0__g_sceneAO.Load(int3(_898, _912, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    if (_599) {
      if ((uint)_109 < (uint)20) {
        _1033 = 0.0h;
      } else {
        _1025 = ((uint)_109 < (uint)19);
        if ((_109 == 65) || (((_109 == 107) || (_109 == 96)) || _1025)) {
          _1033 = 0.0h;
        } else {
          _1033 = (half)(select(_304, 0.0f, (half)(half(((float)((uint)((uint)(_136.y & 255)))) * 0.003921569f))));
        }
      }
    } else {
      if ((uint)_109 > (uint)10) {
        _1033 = 0.0h;
      } else {
        _1025 = false;
        if ((_109 == 65) || (((_109 == 107) || (_109 == 96)) || _1025)) {
          _1033 = 0.0h;
        } else {
          _1033 = (half)(select(_304, 0.0f, (half)(half(((float)((uint)((uint)(_136.y & 255)))) * 0.003921569f))));
        }
      }
    }
    _1035 = (_101 * 2.0f) + -1.0f;
    _1037 = 1.0f - (_102 * 2.0f);
    _1073 = mad((_invViewProjRelative[3].z), _112, mad((_invViewProjRelative[3].y), _1037, ((_invViewProjRelative[3].x) * _1035))) + (_invViewProjRelative[3].w);
    _1074 = (mad((_invViewProjRelative[0].z), _112, mad((_invViewProjRelative[0].y), _1037, ((_invViewProjRelative[0].x) * _1035))) + (_invViewProjRelative[0].w)) / _1073;
    _1075 = (mad((_invViewProjRelative[1].z), _112, mad((_invViewProjRelative[1].y), _1037, ((_invViewProjRelative[1].x) * _1035))) + (_invViewProjRelative[1].w)) / _1073;
    _1076 = (mad((_invViewProjRelative[2].z), _112, mad((_invViewProjRelative[2].y), _1037, ((_invViewProjRelative[2].x) * _1035))) + (_invViewProjRelative[2].w)) / _1073;
    _1078 = rsqrt(dot(float3(_1074, _1075, _1076), float3(_1074, _1075, _1076)));  // [sem: invLength]
    _1080 = ((uint)(_107.x & 24) > (uint)23);  // [sem: _3__36__0__0__g_stencil_load_derived]
    if (_1080) {
      if (_303) {
        _1086 = float(saturate(_269));
      } else {
        _1086 = 0.0f;
      }
      _1088 = (uint)((half)(_268 * 255.0h));
      if (_177) {
        _1097 = select(((_1088 & 128) != 0), 1.0f, 0.0f);
        _1098 = (((float)((uint)((uint)(_1088 & 127)))) * 0.007874016f);
      } else {
        _1097 = 0.0f;
        _1098 = 0.0f;
      }
      _1099 = half(_1098);
      _1101 = (_1099 > 0.99902344h);
      _1106 = _1097;
      _1107 = _1086;
      _1108 = _1099;
      _1109 = (half)(select(_304, 0.010002136f, _269));
      _1110 = (half)(select(_1101, 1.0f, _299));
      _1111 = (half)(select(_1101, 1.0f, _300));
      _1112 = (half)(select(_1101, 1.0f, _301));
    } else {
      _1106 = 0.0f;
      _1107 = 0.0f;
      _1108 = _1033;
      _1109 = _269;
      _1110 = _299;
      _1111 = _300;
      _1112 = _301;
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
    if (FOLIAGE_COLOR_CORRECT > 0.0f && ((uint)(_109 - 12) < 7u)) {
      float3 _rndx_fcBaseColor = float3(float(_1110), float(_1111), float(_1112));
      half4 _rndx_fcShadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_91, _93, 0));
      float _rndx_fcShadowVis = saturate(dot(float3(_rndx_fcShadow.xyz), float3(0.2126f, 0.7152f, 0.0722f)));
      float3 _rndx_fcCorrected = FoliageColorCorrect(_rndx_fcBaseColor, _sunDirection.xyz, _rndx_fcShadowVis, float3(1.0f, 1.0f, 1.0f));
      float3 _rndx_fscColor = FoliageSelectiveColor(_rndx_fcCorrected);
      _1110 = half(_rndx_fscColor.x);
      _1111 = half(_rndx_fscColor.y);
      _1112 = half(_rndx_fscColor.z);
    }
    // RenoDX: <<< [Patch: FoliageColorCorrect]
    _1113 = _1078 * _1074;
    _1114 = -0.0f - _1113;
    _1115 = _1078 * _1075;
    _1116 = -0.0f - _1115;
    _1117 = _1078 * _1076;
    _1118 = -0.0f - _1117;
    _1120 = saturate(dot(float3(_1114, _1116, _1118), float3(_693, _694, _695)));  // [sem: expr_sat]
    _1121 = _107.x & 128;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _1122 = (_1121 == 0);
    if (_1122) {
      if ((uint)_109 > (uint)51) {
        if (!(((_107.x & 125) == 105) || ((uint)_109 < (uint)68))) {
          _1142 = (_109 == 98);
        } else {
          _1142 = true;
        }
      } else {
        if ((uint)_109 > (uint)10) {
          if ((uint)_109 < (uint)20) {
            if (_199 == 14) {
              _1142 = (_109 == 98);
            } else {
              _1142 = true;
            }
          } else {
            if (!((_107.x & 125) == 105)) {
              _1142 = (_109 == 98);
            } else {
              _1142 = true;
            }
          }
        } else {
          _1142 = (_109 == 98);
        }
      }
    } else {
      _1142 = true;
    }
    [branch]
    if (_1080) {
      _1151 = (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(_91, _93, 0)))).x) & 16777215)))) * 5.960465e-08f);
    } else {
      _1151 = _104.x;
    }
    _1179 = mad((_projToPrevProj[3].z), _1151, mad((_projToPrevProj[3].y), _1037, ((_projToPrevProj[3].x) * _1035))) + (_projToPrevProj[3].w);
    if (_1142) {
      _1186 = __3__36__0__0__g_velocity.Load(int3(_91, _93, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1192 = (_1186.x * 2.0f);
      _1193 = (_1186.y * 2.0f);
    } else {
      _1192 = (((mad((_projToPrevProj[0].z), _1151, mad((_projToPrevProj[0].y), _1037, ((_projToPrevProj[0].x) * _1035))) + (_projToPrevProj[0].w)) / _1179) - _1035);
      _1193 = (((mad((_projToPrevProj[1].z), _1151, mad((_projToPrevProj[1].y), _1037, ((_projToPrevProj[1].x) * _1035))) + (_projToPrevProj[1].w)) / _1179) - _1037);
    }
    _1195 = _nearFarProj.x / max(1e-07f, _1151);
    _1198 = (_1192 * 0.5f) + _101;
    _1199 = _102 - (_1193 * 0.5f);
    _1207 = select((((_1198 < 0.0f) || (_1198 > 1.0f)) || ((_1199 < 0.0f) || (_1199 > 1.0f))), 1.0f, 0.0f);
    _1213 = (_bufferSizeAndInvSize.x * _1198) + -0.5f;
    _1214 = (_bufferSizeAndInvSize.y * _1199) + -0.5f;
    _1217 = (int)(floor(_1213));
    _1218 = (int)(floor(_1214));
    _1219 = (float)((int)(_1217));
    _1220 = (float)((int)(_1218));
    _1225 = (_1219 + 0.5f) * _bufferSizeAndInvSize.z;
    _1226 = (_1220 + 0.5f) * _bufferSizeAndInvSize.w;
    _1228 = __3__36__0__0__g_depthOpaquePrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1225, _1226));  // [sem: _3__36__0__0__g_depthOpaquePrev_gather]
    _1251 = mad(((uint)((uint)(_1228.w)) >> 24), 16777216, mad(((uint)((uint)(_1228.z)) >> 24), 65536, mad(((uint)((uint)(_1228.y)) >> 24), 256, ((uint)((uint)(_1228.x)) >> 24))));
    if (_1122) {
      if ((uint)_109 > (uint)51) {
        if (!((_109 == 98) || (((_107.x & 125) == 105) || ((uint)_109 < (uint)68)))) {
          _1281 = dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z));
        } else {
          _1281 = 0.0f;
        }
      } else {
        if ((uint)_109 > (uint)10) {
          if ((uint)_109 < (uint)20) {
            if (_199 == 14) {
              _1281 = dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z));
            } else {
              _1281 = 0.0f;
            }
          } else {
            if (!((_107.x & 125) == 105)) {
              _1281 = dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z));
            } else {
              _1281 = 0.0f;
            }
          }
        } else {
          _1281 = dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z));
        }
      }
    } else {
      _1281 = 0.0f;
    }
    _1289 = _screenPercentage.x * 2.0f;
    _1290 = _1289 * abs(_101 + -0.5f);
    _1291 = _screenPercentage.y * 2.0f;
    _1292 = _1291 * abs(_102 + -0.5f);
    _1296 = sqrt(dot(float2(_1290, _1292), float2(_1290, _1292)) + 1.0f) * _1195;
    _1313 = _1289 * abs(_1198 + -0.5f);
    _1314 = _1291 * abs(_1199 + -0.5f);
    _1317 = sqrt(dot(float2(_1313, _1314), float2(_1313, _1314)) + 1.0f);
    _1332 = ((uint)((int)(_109) + (int)(-97)) < (uint)2) || _609;
    _1334 = _1195 * _1195;
    _1336 = (_1334 * select(_1332, 0.5f, 0.2f)) + 1.0f;
    _1339 = (int)(_109) + (int)(-52);
    _1340 = ((uint)_1339 < (uint)16);
    if (_1340) {
      _1359 = (1000.0f - (saturate((float)((bool)((sqrt(((_diffViewPosAccurate.x * _diffViewPosAccurate.x) + (_diffViewPosAccurate.y * _diffViewPosAccurate.y)) + (_diffViewPosAccurate.z * _diffViewPosAccurate.z)) * 50.0f) > 1.0f))) * 875.0f));
    } else {
      _1359 = 50.0f;
    }
    _1365 = select(_1340, 0.0f, ((_temporalReprojectionParams.y * 0.1f) * max(0.0f, (_1195 + -1.0f))));
    _1370 = max(0.0f, (abs(_1296 - (_1317 * ((_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_1228.x & 16777215)))) * 5.960465e-08f))) - _1281))) - _1365));
    _1371 = max(0.0f, (abs(_1296 - (_1317 * ((_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_1228.y & 16777215)))) * 5.960465e-08f))) - _1281))) - _1365));
    _1372 = max(0.0f, (abs(_1296 - (_1317 * ((_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_1228.z & 16777215)))) * 5.960465e-08f))) - _1281))) - _1365));
    _1373 = max(0.0f, (abs(_1296 - (_1317 * ((_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_1228.w & 16777215)))) * 5.960465e-08f))) - _1281))) - _1365));
    _1374 = _1370 * _1370;
    _1375 = _1371 * _1371;
    _1376 = _1372 * _1372;
    _1377 = _1373 * _1373;
    _1379 = (-1.442695f / ((_1334 * 0.1f) + 1.0f)) * select(_1332, 0.2f, _1359);
    _1392 = select((_1374 > _1336), 0.0f, exp2(_1379 * _1374));
    _1393 = select((_1375 > _1336), 0.0f, exp2(_1375 * _1379));
    _1394 = select((_1376 > _1336), 0.0f, exp2(_1376 * _1379));
    _1395 = select((_1377 > _1336), 0.0f, exp2(_1377 * _1379));
    if (!_1080) {
      _1397 = _1251 & 127;
      _1398 = _1251 & 32512;
      _1399 = _1251 & 8323072;
      _1400 = _1251 & 2130706432;
      _1422 = ((uint)((int)(_1397) + (int)(-52)) < (uint)16);
      _1424 = ((uint)((uint)(_1251)) >> 8) & 127;
      _1426 = ((uint)((int)(_1424) + (int)(-52)) < (uint)16);
      _1428 = ((uint)((uint)(_1251)) >> 16) & 127;
      _1430 = ((uint)((int)(_1428) + (int)(-52)) < (uint)16);
      _1432 = ((uint)((uint)(_1251)) >> 24) & 127;
      _1434 = ((uint)((int)(_1432) + (int)(-52)) < (uint)16);
      _1447 = (_1121 != 0) || _1340;
      _1456 = (_109 == 6);
      _1478 = ((uint)((int)(_109) + (int)(-105)) < (uint)3);
      _1528 = (_1392 * ((float)((bool)((_637 || ((_1397 != 53) && ((_1251 & 126) != 66))) && (!((_1447 ^ (((_1251 & 128) != 0) || _1422)) || ((_1456 ^ (_1397 == 6)) || ((_1340 ^ _1422) || (_1478 ^ ((_1397 == 107) || ((uint)((int)(_1397) + (int)(-105)) < (uint)2)))))))))));
      _1529 = (_1393 * ((float)((bool)((_637 || ((_1398 != 13568) && ((_1251 & 32256) != 16896))) && (!((_1447 ^ (((_1251 & 32768) != 0) || _1426)) || ((_1456 ^ (_1398 == 1536)) || ((_1340 ^ _1426) || (_1478 ^ (((_1251 & 32000) == 26880) || (_1398 == 27136)))))))))));
      _1530 = (_1394 * ((float)((bool)((_637 || ((_1399 != 3473408) && ((_1251 & 8257536) != 4325376))) && (!((_1447 ^ (((_1251 & 8388608) != 0) || _1430)) || ((_1456 ^ (_1399 == 393216)) || ((_1340 ^ _1430) || (_1478 ^ (((_1251 & 8192000) == 6881280) || (_1399 == 6946816)))))))))));
      _1531 = (_1395 * ((float)((bool)((_637 || ((_1400 != 889192448) && ((_1251 & 2113929216) != 1107296256))) && (!((_1447 ^ (((int)_1251 < (int)0) || _1434)) || ((_1456 ^ (_1400 == 100663296)) || ((_1340 ^ _1434) || (_1478 ^ (((_1251 & 2097152000) == 1761607680) || (_1400 == 1778384896)))))))))));
      _1532 = ((int)(uint)((int)(((uint)((int)(_1432) + (int)(-12)) < (uint)9) || (((uint)((int)(_1428) + (int)(-12)) < (uint)9) || (((uint)((int)(_1397) + (int)(-12)) < (uint)9) || ((uint)((int)(_1424) + (int)(-12)) < (uint)9))))));
    } else {
      _1528 = _1392;
      _1529 = _1393;
      _1530 = _1394;
      _1531 = _1395;
      _1532 = 0;
    }
    _1534 = __3__36__0__0__g_sceneNormalPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1225, _1226));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather]
    _1553 = min(1.0f, ((((float)((uint)((uint)(_1534.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1554 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1534.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1555 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1534.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1557 = rsqrt(dot(float3(_1553, _1554, _1555), float3(_1553, _1554, _1555)));  // [sem: invLength]
    _1562 = saturate(dot(float3(_693, _694, _695), float3((_1557 * _1553), (_1557 * _1554), (_1557 * _1555))));  // [sem: expr_sat]
    _1577 = min(1.0f, ((((float)((uint)((uint)(_1534.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1578 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1534.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1579 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1534.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1581 = rsqrt(dot(float3(_1577, _1578, _1579), float3(_1577, _1578, _1579)));  // [sem: invLength]
    _1586 = saturate(dot(float3(_693, _694, _695), float3((_1581 * _1577), (_1581 * _1578), (_1581 * _1579))));  // [sem: expr_sat]
    _1601 = min(1.0f, ((((float)((uint)((uint)(_1534.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1602 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1534.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1603 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1534.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1605 = rsqrt(dot(float3(_1601, _1602, _1603), float3(_1601, _1602, _1603)));  // [sem: invLength]
    _1610 = saturate(dot(float3(_693, _694, _695), float3((_1605 * _1601), (_1605 * _1602), (_1605 * _1603))));  // [sem: expr_sat]
    _1625 = min(1.0f, ((((float)((uint)((uint)(_1534.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1626 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1534.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1627 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1534.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1629 = rsqrt(dot(float3(_1625, _1626, _1627), float3(_1625, _1626, _1627)));  // [sem: invLength]
    _1634 = saturate(dot(float3(_693, _694, _695), float3((_1629 * _1625), (_1629 * _1626), (_1629 * _1627))));  // [sem: expr_sat]
    _1637 = select((_636 || (_635 || _1332)), 0.01f, 1.0f);
    _1654 = _1213 - _1219;
    _1655 = _1214 - _1220;
    _1656 = 1.0f - _1654;
    _1657 = 1.0f - _1655;
    _1662 = (_1656 * _1655) * _1528;
    _1664 = (_1655 * _1654) * _1529;
    _1666 = (_1657 * _1654) * _1530;
    _1668 = (_1657 * _1656) * _1531;
    _1670 = saturate(select(_1080, 1.0f, (pow(_1610, _1637))) * _1662);  // [sem: expr_sat]
    _1671 = saturate(select(_1080, 1.0f, (pow(_1634, _1637))) * _1664);  // [sem: expr_sat]
    _1672 = saturate(select(_1080, 1.0f, (pow(_1586, _1637))) * _1666);  // [sem: expr_sat]
    _1673 = saturate(select(_1080, 1.0f, (pow(_1562, _1637))) * _1668);  // [sem: expr_sat]
    _1676 = asint(__3__37__0__0__g_structureCounterBuffer.Load(8));
    _1677 = WaveReadLaneFirst(_1676);
    [branch]
    if (!(_1677 == 0)) {
      _1685 = (((uint)(__3__36__0__0__g_tiledManyLightsMasks.Load(int3(((int)(_91) >> 5), ((int)(_93) >> 5), 0)))).x) & 4;
      _1687 = (uint)((uint)(_1685)) >> 2;
      if (!(_1685 == 0)) {
        _1695 = max((saturate(dot(float3(_983, _984, _985), float3(0.212671f, 0.71516f, 0.072169f)) * 0.01f) * 0.875f), _1207);
        _1696 = _1687;
      } else {
        _1695 = _1207;
        _1696 = _1687;
      }
    } else {
      _1695 = _1207;
      _1696 = 0;
    }
    // [sem: expr_sat]
    _1706 = saturate(max(_1695, (((_environmentLightingHistory[1].w) + _temporalReprojectionParams.w) + _renderParams.y)));
    _1707 = (uint)((uint)(_1218)) + (uint)(1);
    half4 _1709 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1217, _1707, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1714 = (uint)((uint)(_1217)) + (uint)(1);
    half4 _1715 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1714, _1707, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    half4 _1720 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1714, _1218, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    half4 _1725 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1217, _1218, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1730 = dot(float4(_1670, _1671, _1672, _1673), float4(1.0f, 1.0f, 1.0f, 1.0f));
    // [sem: expr_sat]
    _1739 = saturate(dot(float4(_1670, _1671, _1672, _1673), float4(float(_1709.w), float(_1715.w), float(_1720.w), float(_1725.w))) * (1.0f / max(1.0f, _1730)));
    _1744 = sqrt((_1193 * _1193) + (_1192 * _1192)) * 50.0f;
    if (_1340) {
      _1753 = saturate(1.0f - _1744);  // [sem: expr_sat]
    } else {
      _1753 = (1.0f - (saturate(_1744) * 0.5f));  // [sem: expr_sat]
    }
    _1757 = max(1.0f, (_bufferSizeAndInvSize.w * 2160.0f));
    _1760 = min(31.0f, ((_1753 * 15.0f) * _1757));
    if (_303) {
      _1764 = min(2.0f, _1760);
    } else {
      _1764 = _1760;
    }
    _1765 = select(_302, 1.0f, _1739);
    _1767 = (_1765 * _1765) * 4.0f;
    _1770 = __3__36__0__0__g_manyLightsMoments.SampleLevel(__3__40__0__0__g_sampler, float2(_101, _102), 0.0f);  // [sem: _3__36__0__0__g_manyLightsMoments_sampleLod]
    _1775 = saturate(_1770.w);  // [sem: expr_sat]
    _1777 = 1.0f / max(1e-06f, _1730);
    _1779 = _1777 * _1670;
    _1780 = _1777 * _1671;
    _1781 = _1777 * _1672;
    _1782 = _1777 * _1673;
    if (!((_1777 * _1730) == 0.0f)) {
      _1795 = saturate(saturate(max(_1706, (1.0f / ((saturate(_1767) * _1764) + 1.0f))) + _renderParams.z));  // [sem: expr_sat]
    } else {
      _1795 = 1.0f;  // [sem: expr_sat]
    }
    _1837 = 1.0f / _exposure4.x;
    _1854 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1782 * float(_1725.x)) + ((_1781 * float(_1720.x)) + ((_1779 * float(_1709.x)) + (_1780 * float(_1715.x))))))) * _exposure4.y)))));
    _1855 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1782 * float(_1725.y)) + ((_1781 * float(_1720.y)) + ((_1779 * float(_1709.y)) + (_1780 * float(_1715.y))))))) * _exposure4.y)))));
    _1856 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1782 * float(_1725.z)) + ((_1781 * float(_1720.z)) + ((_1779 * float(_1709.z)) + (_1780 * float(_1715.z))))))) * _exposure4.y)))));
    if (_renderParams.y == 0.0f) {
      _1859 = dot(float3(_1854, _1855, _1856), float3(0.212671f, 0.71516f, 0.072169f));
      _1875 = ((min(_1859, _1770.y) / max(1e-06f, _1859)) * _1775) + saturate(1.0f - _1775);
      _1880 = saturate(((_1775 * 0.5f) * saturate(((_1770.x - _1859) * 2.0f) / max(1e-06f, _1770.x))) + _1795);  // [sem: expr_sat]
      _1881 = (_1875 * _1854);
      _1882 = (_1875 * _1855);
      _1883 = (_1875 * _1856);
    } else {
      _1880 = _1795;  // [sem: expr_sat]
      _1881 = _1854;
      _1882 = _1855;
      _1883 = _1856;
    }
    if (!_302) {
      _1888 = saturate(_1739 + 0.0625f);  // [sem: expr_sat]
    } else {
      _1888 = 0.0f;  // [sem: expr_sat]
    }
    _1895 = ((_983 - _1881) * _1880) + _1881;
    _1896 = ((_984 - _1882) * _1880) + _1882;
    _1897 = ((_985 - _1883) * _1880) + _1883;
    __3__38__0__1__g_diffuseResultUAV[int2(_91, _93)] = float4((half)(half(_1895)), (half)(half(_1896)), (half)(half(_1897)), (half)(half(_1888)));
    _1904 = float(_1110);
    _1905 = float(_1111);
    _1906 = float(_1112);
    if (_109 == 52) {
      _1913 = saturate(((_1905 + _1904) + _1906) * 1.2f);  // [sem: expr_sat]
    } else {
      _1913 = 1.0f;  // [sem: expr_sat]
    }
    _1914 = float(_1108);
    _1920 = (0.7f / min(max(max(max(_1904, _1905), _1906), 0.01f), 0.7f)) * _1913;
    _1930 = (((_1920 * _1904) + -0.04f) * _1914) + 0.04f;
    _1931 = (((_1920 * _1905) + -0.04f) * _1914) + 0.04f;
    _1932 = (((_1920 * _1906) + -0.04f) * _1914) + 0.04f;
    _1933 = select(_1080, 1.0f, ((((float(_994.y) * _884) + (float(_987.y) * _883)) + (float(_1002.y) * _885)) + (float(_1010.y) * _886)));
    if (!_1080) {
      // [sem: expr_sat]
      _1941 = saturate((((1.0f - (float(_987.x) * _883)) - (float(_994.x) * _884)) - (float(_1002.x) * _885)) - (float(_1010.x) * _886));
    } else {
      _1941 = 1.0f;  // [sem: expr_sat]
    }
    _1942 = (_1532 != 0);
    if (!((_199 == 96) || (_109 == 98))) {
      if ((uint)((int)(_109) + (int)(-105)) < (uint)2) {
        _1953 = _177;
        _1960 = (half)(select(((_109 == 65) || ((_109 == 107) || _1953)), 0.0f, _1108));
      } else {
        if (!((uint)((int)(_109) + (int)(-11)) < (uint)9)) {
          _1953 = false;
          _1960 = (half)(select(((_109 == 65) || ((_109 == 107) || _1953)), 0.0f, _1108));
        } else {
          _1960 = 0.0h;
        }
      }
    } else {
      _1960 = 0.0h;
    }
    _1962 = dot(float3(_1113, _1115, _1117), float3(_693, _694, _695)) * 2.0f;
    _1966 = _1113 - (_1962 * _693);
    _1967 = _1115 - (_1962 * _694);
    _1968 = _1117 - (_1962 * _695);
    _1974 = (_1076 * _1076) + (_1074 * _1074);
    [branch]
    if (_1109 < 0.099975586h) {
      _1986 = ((__3__36__0__0__g_specularRayHitDistance.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_101, _102), 0.0f)).x);
    } else {
      _1986 = min(1000.0f, (sqrt(_1974 + (_1075 * _1075)) * 2.0f));
    }
    _1987 = float(_1109);
    _1990 = select((_1987 < 0.8f), _1986, 0.0f) * rsqrt(dot(float3(_1966, _1967, _1968), float3(_1966, _1967, _1968)));
    _1991 = _1990 * _1966;
    _1992 = _1990 * _1967;
    _1993 = _1990 * _1968;
    _1998 = dot(float3(_1991, _1992, _1993), float3((-0.0f - _693), (-0.0f - _694), (-0.0f - _695))) * 2.0f;
    _2003 = (_1991 + _1074) + (_1998 * _693);
    _2005 = (_1992 + _1075) + (_1998 * _694);
    _2007 = (_1993 + _1076) + (_1998 * _695);
    _2031 = mad((_viewProjRelative[0].z), _2007, mad((_viewProjRelative[0].y), _2005, (_2003 * (_viewProjRelative[0].x)))) + (_viewProjRelative[0].w);
    _2035 = mad((_viewProjRelative[1].z), _2007, mad((_viewProjRelative[1].y), _2005, (_2003 * (_viewProjRelative[1].x)))) + (_viewProjRelative[1].w);
    _2039 = mad((_viewProjRelative[2].z), _2007, mad((_viewProjRelative[2].y), _2005, (_2003 * (_viewProjRelative[2].x)))) + (_viewProjRelative[2].w);
    _2043 = mad((_viewProjRelative[3].z), _2007, mad((_viewProjRelative[3].y), _2005, (_2003 * (_viewProjRelative[3].x)))) + (_viewProjRelative[3].w);
    _2073 = mad((_projToPrevProj[3].w), _2043, mad((_projToPrevProj[3].z), _2039, mad((_projToPrevProj[3].y), _2035, ((_projToPrevProj[3].x) * _2031))));
    _2089 = mad((_projToPrevProj[3].z), _104.x, mad((_projToPrevProj[3].y), _1037, ((_projToPrevProj[3].x) * _1035))) + (_projToPrevProj[3].w);
    _2092 = ((mad((_projToPrevProj[0].z), _104.x, mad((_projToPrevProj[0].y), _1037, ((_projToPrevProj[0].x) * _1035))) + (_projToPrevProj[0].w)) / _2089) - _1035;
    _2093 = ((mad((_projToPrevProj[1].z), _104.x, mad((_projToPrevProj[1].y), _1037, ((_projToPrevProj[1].x) * _1035))) + (_projToPrevProj[1].w)) / _2089) - _1037;
    _2094 = ((mad((_projToPrevProj[0].w), _2043, mad((_projToPrevProj[0].z), _2039, mad((_projToPrevProj[0].y), _2035, ((_projToPrevProj[0].x) * _2031)))) / _2073) - (_2031 / _2043)) - _2092;
    _2095 = ((mad((_projToPrevProj[1].w), _2043, mad((_projToPrevProj[1].z), _2039, mad((_projToPrevProj[1].y), _2035, ((_projToPrevProj[1].x) * _2031)))) / _2073) - (_2035 / _2043)) - _2093;
    _2106 = select((_303 || (_200 || (_renderParams.y > 0.0f))), 1.0f, _1933);
    _2110 = float(_1960);
    _2115 = min(max((_cavityParams.y + -1.0f), 0.0f), 2.0f);
    // [sem: expr_sat]
    _2141 = saturate(saturate(1.0f - (((_2110 * _113) / max(0.001f, _1120)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_2115 * 0.075f)) + max(0.02f, _1987)) + (saturate(_113 * 0.025f) * 0.1f)) * min(max((_113 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_2110) * 0.75f)));
    if (_109 == 64) {
      _2150 = ((saturate(_113 * 0.25f) * (_2141 + -0.39990234f)) + 0.39990234f);
    } else {
      _2150 = _2141;
    }
    _2152 = (_2115 * 16.0f) + 16.0f;
    _2158 = select((_2115 > 1.0f), 0.0f, saturate((1.0f / _2152) * (_113 - _2152)));
    _2159 = (_109 == 105);
    if (_2159) {
      _2167 = 1.0f;
      _2171 = select((_109 == 65), 0.0f, _2167);
    } else {
      if (!_1080) {
        _2167 = select((_109 == 107), 1.0f, ((_2158 + _2150) - (_2158 * _2150)));
        _2171 = select((_109 == 65), 0.0f, _2167);
      } else {
        _2171 = 0.0f;
      }
    }
    _2177 = saturate(_113 * 0.0625f);  // [sem: expr_sat]
    // [sem: expr_sat]
    _2181 = saturate(1.0f - (select((_lightingParams.y == 0.0f), 0.0f, _2171) * _2177)) * saturate(sqrt((_2095 * _2095) + (_2094 * _2094)));
    if ((uint)_109 > (uint)51) {
      if ((uint)_109 < (uint)68) {
        if (_109 == 66) {
          _2195 = (half)(max(0.099975586h, _1109));
          _2198 = _2195;
          _2199 = (half)(max(0.89990234h, _1109));
        } else {
          _2193 = max(0.099975586h, _1109);
          if (_637) {
            _2195 = _2193;
            _2198 = _2195;
            _2199 = (half)(max(0.89990234h, _1109));
          } else {
            _2198 = _2193;
            _2199 = _2193;
          }
        }
      } else {
        _2187 = max(0.099975586h, _1109);
        _2198 = _2187;
        _2199 = _2187;
      }
    } else {
      _2193 = max(0.099975586h, _1109);
      if (_637) {
        _2195 = _2193;
        _2198 = _2195;
        _2199 = (half)(max(0.89990234h, _1109));
      } else {
        _2198 = _2193;
        _2199 = _2193;
      }
    }
    _2200 = float(_2199);
    _2201 = _2200 * _2200;
    _2202 = _2201 * _2201;
    _2215 = (((_2202 * _1610) - _1610) * _1610) + 1.0f;
    _2216 = (((_2202 * _1634) - _1634) * _1634) + 1.0f;
    _2217 = (((_2202 * _1586) - _1586) * _1586) + 1.0f;
    _2218 = (((_2202 * _1562) - _1562) * _1562) + 1.0f;
    _2258 = (((((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1714, _1707, 0))).x) * saturate(_1664)) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1217, _1707, 0))).x) * saturate(_1662))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1714, _1218, 0))).x) * saturate(_1666))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1217, _1218, 0))).x) * saturate(_1668));
    _2263 = saturate(select(_303, 1.0f, saturate((_2202 / (_2215 * _2215)) * _1610)) * _1662);  // [sem: expr_sat]
    _2264 = saturate(select(_303, 1.0f, saturate((_2202 / (_2216 * _2216)) * _1634)) * _1664);  // [sem: expr_sat]
    _2265 = saturate(select(_303, 1.0f, saturate((_2202 / (_2217 * _2217)) * _1586)) * _1666);  // [sem: expr_sat]
    _2266 = saturate(select(_303, 1.0f, saturate((_2202 / (_2218 * _2218)) * _1562)) * _1668);  // [sem: expr_sat]
    _2267 = float(_2198);
    _2275 = exp2(log2(saturate(max(((1.0f - _2267) * 0.75f), (1.0f - _1120)))) * 0.1f);
    _2277 = (_2267 * _2267) + 1.001f;
    _2292 = select(_303, 1.0f, saturate(((_1757 * _1757) * _1767) * exp2((log2(_2267) * 0.5f) * (((_2181 * 25.0f) * ((_2275 + _2277) / (_2277 - _2275))) + 1.0f))));
    _2294 = ((uint)((int)(_109) + (int)(-12)) < (uint)9);
    if (_2294 || _1942) {
      _2304 = ((saturate(_113 * 0.005f) * (_2292 + -1.0f)) + 1.0f);
      _2305 = max(0.25f, _2258);
    } else {
      _2304 = _2292;
      _2305 = _2258;
    }
    _2306 = _1192 - _2092;
    _2307 = _1193 - _2093;
    if (_1340 || (_1142 && (!(_2294 || _1942)))) {
      _2322 = (31.0f - (saturate(sqrt((_2307 * _2307) + (_2306 * _2306)) * 200.0f) * 24.0f));
    } else {
      _2322 = 63.0f;
    }
    if (_renderParams.z > 0.0f) {
      _2340 = saturate((_2181 * 200.0f) + 0.125f);  // [sem: expr_sat]
    } else {
      _2340 = 0.0f;  // [sem: expr_sat]
    }
    _2341 = max(max(saturate(_1706), min(0.75f, saturate(max(0.0f, (1.0f / (max(select(_1340, 3.0f, 0.0f), ((_2305 * _2304) * _2322)) + 1.0f)))))), _2340);
    [branch]
    if (_1080) {
      _2352 = (_bufferSizeAndInvSize.x * ((_2092 * 0.5f) + _101)) + -0.5f;
      _2353 = (_bufferSizeAndInvSize.y * (_102 - (_2093 * 0.5f))) + -0.5f;
      _2356 = (int)(floor(_2352));
      _2357 = (int)(floor(_2353));
      _2358 = (float)((int)(_2356));
      _2359 = (float)((int)(_2357));
      [branch]
      if (_303) {
        // [sem: _3__36__0__0__g_stencilPrev_gather]
        _2369 = __3__36__0__0__g_stencilPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(((_2358 + 0.5f) * _bufferSizeAndInvSize.z), ((_2359 + 0.5f) * _bufferSizeAndInvSize.w)));
        _2376 = mad(_2369.w, 16777216, mad(_2369.z, 65536, mad(_2369.y, 256, _2369.x)));
        _2405 = saturate(((float)((bool)(((uint)(_2376 & 24) > (uint)23) && ((_2376 & 127) != 24)))) * _2263);  // [sem: expr_sat]
        _2406 = saturate(((float)((bool)(((uint)(_2376 & 6144) > (uint)5888) && ((_2376 & 32512) != 6144)))) * _2264);  // [sem: expr_sat]
        // [sem: expr_sat]
        _2407 = saturate(((float)((bool)(((uint)(_2376 & 1572864) > (uint)1507328) && ((_2376 & 8323072) != 1572864)))) * _2265);
        // [sem: expr_sat]
        _2408 = saturate(((float)((bool)(((uint)(_2376 & 402653184) > (uint)385875968) && ((_2376 & 2130706432) != 402653184)))) * _2266);
        _2440 = max(saturate(min(max(((_1107 / ((_611 * 0.005f) + 1.0f)) + (_2181 * 500.0f)), 0.03125f), 0.5f) + _2341), saturate(1.0f - dot(float4(_2405, _2406, _2407, _2408), float4(1.0f, 1.0f, 1.0f, 1.0f))));
        _2441 = _2356;
        _2442 = _2357;
        _2443 = _2405;
        _2444 = _2406;
        _2445 = _2407;
        _2446 = _2408;
      } else {
        _2423 = _2352 - _2358;
        _2424 = _2353 - _2359;
        _2425 = 1.0f - _2423;
        _2426 = 1.0f - _2424;
        _2440 = (saturate((sqrt((_2093 * _2093) + (_2092 * _2092)) * 50.0f) + 0.125f) * 0.875f);
        _2441 = _2356;
        _2442 = _2357;
        _2443 = (_2425 * _2424);
        _2444 = (_2424 * _2423);
        _2445 = (_2426 * _2423);
        _2446 = (_2426 * _2425);
      }
    } else {
      _2440 = _2341;
      _2441 = _1217;
      _2442 = _1218;
      _2443 = _2263;
      _2444 = _2264;
      _2445 = _2265;
      _2446 = _2266;
    }
    _2447 = (_2110 > 0.2f);
    _2448 = (uint)((uint)(_2442)) + (uint)(1);
    half4 _2450 = __3__36__0__0__g_specularResultPrev.Load(int3(_2441, _2448, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2463 = ((float)((bool)(!(_2447 ^ ((half)(_2450.w) < 0.0h))))) * _2443;
    _2469 = (uint)((uint)(_2441)) + (uint)(1);
    half4 _2470 = __3__36__0__0__g_specularResultPrev.Load(int3(_2469, _2448, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2483 = ((float)((bool)(!(_2447 ^ ((half)(_2470.w) < 0.0h))))) * _2444;
    half4 _2493 = __3__36__0__0__g_specularResultPrev.Load(int3(_2469, _2442, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2506 = ((float)((bool)(!(_2447 ^ ((half)(_2493.w) < 0.0h))))) * _2445;
    half4 _2516 = __3__36__0__0__g_specularResultPrev.Load(int3(_2441, _2442, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2529 = ((float)((bool)(!(_2447 ^ ((half)(_2516.w) < 0.0h))))) * _2446;
    _2551 = 1.0f / max(((_2177 * 0.000999f) + 1e-06f), dot(float4(_2463, _2483, _2506, _2529), float4(1.0f, 1.0f, 1.0f, 1.0f)));
    _2553 = -0.0f - (min(0.0f, (-0.0f - ((((_2463 * float(_2450.x)) + (_2483 * float(_2470.x))) + (_2506 * float(_2493.x))) + (_2529 * float(_2516.x))))) * _2551);
    _2555 = -0.0f - (min(0.0f, (-0.0f - ((((_2463 * float(_2450.y)) + (_2483 * float(_2470.y))) + (_2506 * float(_2493.y))) + (_2529 * float(_2516.y))))) * _2551);
    _2557 = -0.0f - (min(0.0f, (-0.0f - ((((_2463 * float(_2450.z)) + (_2483 * float(_2470.z))) + (_2506 * float(_2493.z))) + (_2529 * float(_2516.z))))) * _2551);
    _2558 = _2551 * min(0.0f, (-0.0f - ((((_2463 * abs(float(_2450.w))) + (_2483 * abs(float(_2470.w)))) + (_2506 * abs(float(_2493.w)))) + (_2529 * abs(float(_2516.w))))));
    _2566 = max(_2440, select(_1340, 0.0f, saturate(max(0.0f, saturate(((1.0f - _1933) - _1941) * 2.0f)))));
    if (_renderParams.y == 0.0f) {
      _2569 = dot(float3(_2553, _2555, _2557), float3(0.212671f, 0.71516f, 0.072169f));
      _2576 = ((min(_2569, _1770.z) / max(1e-09f, _2569)) * _1775) + saturate(1.0f - _1775);
      // [sem: expr_sat]
      _2597 = saturate(((_1775 * 0.5f) * saturate((((_1987 * 1000.0f) * _2181) * ((float(1.0h / ((half)(8.0h - ((half)(_1109 * 7.0h))))) * _1770.z) - _2569)) / max(1e-06f, _1770.z))) + _2566);
      _2598 = (_2576 * _2553);
      _2599 = (_2576 * _2555);
      _2600 = (_2576 * _2557);
    } else {
      _2597 = _2566;  // [sem: expr_sat]
      _2598 = _2553;
      _2599 = _2555;
      _2600 = _2557;
    }
    _2601 = _2598 * _exposure4.y;
    _2602 = _2599 * _exposure4.y;
    _2603 = _2600 * _exposure4.y;
    _2616 = ((max(0.001f, _1941) + _2558) * _2597) - _2558;
    _2626 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((((_2106 * ((((_947.x * _884) + (_940.x * _883)) + (_957.x * _885)) + (_967.x * _886))) - _2601) * _2597) + _2601))));
    _2627 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((((_2106 * ((((_947.y * _884) + (_940.y * _883)) + (_957.y * _885)) + (_967.y * _886))) - _2602) * _2597) + _2602))));
    _2628 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((((_2106 * ((((_947.z * _884) + (_940.z * _883)) + (_957.z * _885)) + (_967.z * _886))) - _2603) * _2597) + _2603))));
    __3__38__0__1__g_specularResultUAV[int2(_91, _93)] = float4((half)(half(_2626)), (half)(half(_2627)), (half)(half(_2628)), (half)(half(select(_2447, (-0.0f - _2616), _2616))));
    __3__38__0__1__g_specularSampleCountUAV[int2(_91, _93)] = saturate((_2305 * 0.984375f) + 0.015625f);
    _2640 = select(_1080, 0.0f, _2616);
    _2645 = float(half(lerp(_2640, 1.0f, _1987)));
    _2646 = (_199 == 64);
    _2648 = ((int)(uint)(_178)) ^ 1;
    if ((_2648 & ((int)(uint)(_2646))) == 0) {
      _2664 = saturate(exp2((_2645 * _2645) * (_113 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _2664 = select((_cavityParams.z > 0.0f), 0.0f, 1.0f);  // [sem: expr_sat]
    }
    _2667 = (_cavityParams.x == 0.0f);
    _2668 = select(_2667, 1.0f, _2664);
    if (_2646) {
      _2674 = (_2668 * _1930);
      _2675 = (_2668 * _1931);
      _2676 = (_2668 * _1932);
    } else {
      _2674 = _1930;
      _2675 = _1931;
      _2676 = _1932;
    }
    // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
    _2681 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1120), (1.0f - _2645)), 0.0f);
    _2692 = select((_2646 || _1080), 1.0f, _2668) * _1837;
    if ((uint)_1339 > (uint)15) {
      if ((_109 != 7) && (!((_109 == 6) || ((_199 == 106) || (((uint)((int)(_109) + (int)(-27)) < (uint)2) || ((_109 == 26) || (_1080 || _2159))))))) {
        _2723 = exp2(log2(_2640) * (saturate(_113 * 0.03125f) + 1.0f));
        _2732 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_101, _102), 0.0f);  // [sem: _3__36__0__0__g_puddleMask_sampleLod]
        bool __branch_chain_2717;
        if ((_109 == 15) || ((_199 == 12) || ((_107.x & 124) == 16))) {
          _2751 = false;
          _2752 = true;
          __branch_chain_2717 = true;
        } else {
          if (!((uint)_109 > (uint)10)) {
            _2751 = true;
            _2752 = _2159;
            __branch_chain_2717 = true;
          } else {
            if ((uint)_109 < (uint)20) {
              _2751 = false;
              _2752 = _2159;
              __branch_chain_2717 = true;
            } else {
              if (!(_109 == 97)) {
                _2751 = (_109 != 107);
                _2752 = _2159;
                __branch_chain_2717 = true;
              } else {
                _2949 = _1914;
                _2950 = _1987;
                _2951 = _1904;
                _2952 = _1905;
                _2953 = _1906;
                __branch_chain_2717 = false;
              }
            }
          }
        }
        if (__branch_chain_2717) {
          if (_2732.w < 1.0f) {
            if ((_weatherCheckFlag & 5) == 5) {
              if (_2732.y < 1.0f) {
                _2762 = (_109 == 36);
                if (!_2762) {
                  // [sem: _3__36__0__0__g_climateSandTex_sampleLod]
                  _2784 = __3__36__0__0__g_climateSandTex.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_climateTextureSize.x) >> 1))) + ((_viewPos.x + _1074) / _climateTextureOnePixelMeter.x)) / ((float)((int)(_climateTextureSize.x)))), (1.0f - ((((float)((int)((int)(_climateTextureSize.y) >> 1))) + ((_viewPos.z + _1076) / _climateTextureOnePixelMeter.y)) / ((float)((int)(_climateTextureSize.y)))))), 0.0f);
                  _2790 = _2784.x;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2791 = _2784.y;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2792 = _2784.z;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2793 = _2784.w;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                } else {
                  _2790 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2791 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2792 = 0.1f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  _2793 = 0.5f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                }
                _2800 = 1.0f - saturate(((_viewPos.y + _1075) - _paramGlobalSand.x) / _paramGlobalSand.y);
                if (!(_2800 <= 0.0f)) {
                  _2803 = saturate(_2723);  // [sem: _2723_sat]
                  _2816 = ((_2791 * 0.33951f) + (_2790 * 0.61312f)) + (_2792 * 0.04737f);
                  _2817 = ((_2791 * 0.91636f) + (_2790 * 0.0702f)) + (_2792 * 0.01345f);
                  _2818 = ((_2791 * 0.10958f) + (_2790 * 0.02062f)) + (_2792 * 0.8698f);
                  _2823 = select(_2752, 1.0f, ((float)((bool)(saturate(dot(float3(_693, _694, _695), float3(0.0f, 1.0f, 0.0f))) > 0.5f))));
                  if (_enableSandAO == 1) {
                    _2828 = 1.0f - _2732.x;  // [sem: _3__36__0__0__g_puddleMask_sampleLod_derived]
                    if (_2762) {
                      _2859 = ((((_2828 * 10.0f) * _2793) * _2800) * _2803);
                      _2862 = _2816;
                      _2863 = _2817;
                      _2864 = _2818;
                      _2865 = saturate(_2859);  // [sem: _2859_sat]
                    } else {
                      _2839 = saturate(_2793 + -0.5f);  // [sem: expr_sat]
                      _2862 = _2816;
                      _2863 = _2817;
                      _2864 = _2818;
                      // [sem: _2859_sat]
                      _2865 = ((((_2839 * 2.0f) * max((_2823 * _2732.x), min((_2803 * ((_2732.x * 7.0f) + 3.0f)), (_2839 * 40.0f)))) + (((_2828 * 10.0f) * _2803) * saturate((0.5f - _2793) * 2.0f))) * _2800);
                    }
                  } else {
                    _2857 = ((_2800 * _2793) * _2732.x) * _2823;
                    if (_2762) {
                      _2859 = _2857;
                      _2862 = _2816;
                      _2863 = _2817;
                      _2864 = _2818;
                      _2865 = saturate(_2859);  // [sem: _2859_sat]
                    } else {
                      _2862 = _2816;
                      _2863 = _2817;
                      _2864 = _2818;
                      _2865 = _2857;  // [sem: _2859_sat]
                    }
                  }
                } else {
                  _2862 = 0.0f;
                  _2863 = 0.0f;
                  _2864 = 0.0f;
                  _2865 = 0.0f;  // [sem: _2859_sat]
                }
                _2869 = ((1.0f - _2732.w) * (1.0f - _2732.y)) * _2865;
                _2870 = (_2869 > 0.0001f);
                if (_2870) {
                  if (_2752) {
                    _2873 = saturate(_2869);  // [sem: _2869_sat]
                    _2900 = (((sqrt(_2862 * _1904) - _1904) * _2873) + _1904);
                    _2901 = (((sqrt(_2863 * _1905) - _1905) * _2873) + _1905);
                    _2902 = (((sqrt(_2864 * _1906) - _1906) * _2873) + _1906);
                  } else {
                    _2900 = ((_2869 * (_2862 - _1904)) + _1904);
                    _2901 = ((_2869 * (_2863 - _1905)) + _1905);
                    _2902 = ((_2869 * (_2864 - _1906)) + _1906);
                  }
                } else {
                  _2900 = _1904;
                  _2901 = _1905;
                  _2902 = _1906;
                }
                if (_2762 && _2870) {
                  if (_2752) {
                    _2917 = (((sqrt(_1987 * 0.25f) - _1987) * saturate(_2869)) + _1987);
                    _2918 = _2900;
                    _2919 = _2901;
                    _2920 = _2902;
                  } else {
                    _2917 = ((_2869 * (0.25f - _1987)) + _1987);
                    _2918 = _2900;
                    _2919 = _2901;
                    _2920 = _2902;
                  }
                } else {
                  _2917 = _1987;
                  _2918 = _2900;
                  _2919 = _2901;
                  _2920 = _2902;
                }
              } else {
                _2917 = _1987;
                _2918 = _1904;
                _2919 = _1905;
                _2920 = _1906;
              }
              _2921 = saturate(_2918);  // [sem: _2918_sat]
              _2922 = saturate(_2919);  // [sem: _2919_sat]
              _2923 = saturate(_2920);  // [sem: _2920_sat]
              _2928 = (_2917 * (1.0f - _2723)) + _2723;
              _2931 = ((_2917 - _2928) * _2732.y) + _2928;
              _2938 = (((_2723 * _2723) * _2732.z) * ((float)((bool)(_2751)))) * saturate(dot(float3(_693, _694, _695), float3(0.0f, 1.0f, 0.0f)));
              _2939 = _2938 * -0.5f;
              _2949 = (_1914 - (_2723 * _1914));
              _2950 = (_2931 - (_2938 * _2931));
              _2951 = ((_2939 * _2921) + _2921);
              _2952 = ((_2939 * _2922) + _2922);
              _2953 = ((_2939 * _2923) + _2923);
            } else {
              _2949 = _1914;
              _2950 = _1987;
              _2951 = _1904;
              _2952 = _1905;
              _2953 = _1906;
            }
          } else {
            _2949 = _1914;
            _2950 = _1987;
            _2951 = _1904;
            _2952 = _1905;
            _2953 = _1906;
          }
        }
        _2960 = (half)(half(_2949));
        _2961 = (half)(half(_2950));
        _2962 = (half)(half(_2951));
        _2963 = (half)(half(_2952));
        _2964 = (half)(half(_2953));
        _2965 = _2723;
      } else {
        _2960 = _1108;
        _2961 = _1109;
        _2962 = _1110;
        _2963 = _1111;
        _2964 = _1112;
        _2965 = _2640;
      }
    } else {
      _2960 = _1108;
      _2961 = _1109;
      _2962 = _1110;
      _2963 = _1111;
      _2964 = _1112;
      _2965 = _2640;
    }
    half4 _2967 = __3__36__0__0__g_sceneShadowColor.Load(int3(_91, _93, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    _2971 = float(_2967.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _2972 = float(_2967.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _2973 = float(_2967.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    [branch]
    if (_1080) {
      _2976 = __3__36__0__0__g_sceneNormal.Load(int3(_91, _93, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      _2992 = min(1.0f, ((((float)((uint)((uint)(_2976.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _2993 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2976.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _2994 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2976.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _2996 = rsqrt(dot(float3(_2992, _2993, _2994), float3(_2992, _2993, _2994)));  // [sem: invLength]
      _3004 = (half)(half(_2996 * _2992));
      _3005 = (half)(half(_2996 * _2993));
      _3006 = (half)(half(_2996 * _2994));
    } else {
      _3004 = _275;
      _3005 = _276;
      _3006 = _277;
    }
    _3009 = (_sunDirection.y > 0.0f);
    if ((_3009) || ((!(_3009)) && (_sunDirection.y > _moonDirection.y))) {
      _3021 = _sunDirection.x;
      _3022 = _sunDirection.y;
      _3023 = _sunDirection.z;
    } else {
      _3021 = _moonDirection.x;
      _3022 = _moonDirection.y;
      _3023 = _moonDirection.z;
    }
    if ((_3009) || ((!(_3009)) && (_sunDirection.y > _moonDirection.y))) {
      _3043 = _precomputedAmbient7.y;
    } else {
      _3043 = ((0.5f - (dot(float3(_sunDirection.x, _sunDirection.y, _sunDirection.z), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z)) * 0.5f)) * _precomputedAmbient7.w);
    }
    _3050 = _viewPos.x + _1074;
    _3052 = (_earthRadius + _1075) + _viewPos.y;
    _3053 = _viewPos.z + _1076;
    _3059 = sqrt(((_3050 * _3050) + (_3052 * _3052)) + (_3053 * _3053));
    _3064 = dot(float3((_3050 / _3059), (_3052 / _3059), (_3053 / _3059)), float3(_3021, _3022, _3023));
    _3070 = min(max(((_3059 - _earthRadius) / _atmosphereThickness), 16.0f), (_atmosphereThickness + -16.0f));
    _3078 = max(_3070, 0.0f);
    _3085 = (-0.0f - sqrt((_3078 + (_earthRadius * 2.0f)) * _3078)) / (_3078 + _earthRadius);
    if (_3064 > _3085) {
      _3108 = ((exp2(log2(saturate((_3064 - _3085) / (1.0f - _3085))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _3108 = ((exp2(log2(saturate((_3085 - _3064) / (_3085 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
    _3112 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_3070 + -16.0f) / (_atmosphereThickness + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _3108), 0.0f);
    _3134 = ((_3112.y * 2e-05f) * _mieAerosolDensity) * (_mieAerosolAbsorption + 1.0f);  // [sem: _3__36__0__0__g_texNetDensity_sampleLod_derived]
    _3152 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 16) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * 2.0556001e-06f)) * _3112.x) + _3134) * -1.442695f);
    _3153 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 8) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * 4.9788005e-06f)) * _3112.x) + _3134) * -1.442695f);
    _3154 = exp2(((((_ozoneRatio * 2.1360002e-07f) + (((float)((uint)((uint)(_rayleighScatteringColor & 255)))) * 1.9607843e-07f)) * _3112.x) + _3134) * -1.442695f);
    _3170 = sqrt(_1974);
    _3178 = (_cloudAltitude - (max(((_3170 * _3170) + -400000.0f), 0.0f) * 1e-06f)) - _viewPos.y;
    _3190 = (_cloudThickness * (0.5f - (((float)((int)((int)((int)(uint)((int)(_3022 > 0.0f))) - (int)((int)(uint)((int)(_3022 < 0.0f)))))) * 0.5f))) + _3178;
    if (_1075 < _3178) {
      _3193 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3021, _3022, _3023));
      _3199 = select((abs(_3193) < 1e-08f), 1e+08f, ((_3190 - dot(float3(0.0f, 1.0f, 0.0f), float3(_1074, _1075, _1076))) / _3193));
      _3205 = ((_3199 * _3021) + _1074);
      _3206 = _3190;
      _3207 = ((_3199 * _3023) + _1076);
    } else {
      _3205 = _1074;
      _3206 = _1075;
      _3207 = _1076;
    }
    _3227 = saturate(abs(_3022) * 4.0f);  // [sem: expr_sat]
    _3229 = (_3227 * _3227) * exp2(((_distanceScale * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_3205 * 5e-05f) + 0.5f), ((_3206 - _3178) / _cloudThickness), ((_3207 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_cloudScatteringCoefficient / _distanceScale));
    _3236 = ((1.0f - _3229) * saturate(((_1075 - _cloudThickness) - _3178) * 0.1f)) + _3229;
    _3237 = _3236 * (((_3153 * 0.33951f) + (_3152 * 0.61312f)) + (_3154 * 0.04737f));
    _3238 = _3236 * (((_3153 * 0.91636f) + (_3152 * 0.0702f)) + (_3154 * 0.01345f));
    _3239 = _3236 * (((_3153 * 0.10958f) + (_3152 * 0.02062f)) + (_3154 * 0.8698f));
    if (!(_599) || !(((uint)_109 < (uint)20) || (_109 == 107))) {
      _3264 = (_109 == 20);
    } else {
      _3264 = true;
    }
    if (_109 == 19) {
      _3273 = true;
      _3276 = _3273;
      _3277 = (_109 == 106);
    } else {
      _3267 = (_109 == 107);
      if (!((_199 == 26) || (_2159 || (_109 == 28)))) {
        _3273 = _3267;
        _3276 = _3273;
        _3277 = (_109 == 106);
      } else {
        _3276 = _3267;
        _3277 = true;
      }
    }
    _3278 = float(_3004);
    _3279 = float(_3005);
    _3280 = float(_3006);
    if (_109 == 97) {
      _3291 = ((int)((uint)((uint)((int)(min16uint)((int)(((int)(((uint16_t)(__3__36__0__0__g_sceneDecalMask.Load(int3(_91, _93, 0)))).x)) & 2)))) >> 1) + (int)(97));
    } else {
      _3291 = _109;
    }
    _3296 = float(saturate(_197));
    _3297 = _3296 * _3296;
    _3298 = _3297 * _3297;
    _3299 = _3298 * _3298;
    _3310 = ((_3299 * _3299) * select((_303 || (_3276 || _3277)), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_bufferSizeAndInvSize.z * _96), (_bufferSizeAndInvSize.w * _97)), 0.0f))).y);
    _3315 = _3278 - (_3310 * _3278);
    _3316 = (_3310 * (1.0f - _3279)) + _3279;
    _3317 = _3280 - (_3310 * _3280);
    _3319 = rsqrt(dot(float3(_3315, _3316, _3317), float3(_3315, _3316, _3317)));  // [sem: invLength]
    _3320 = _3315 * _3319;
    _3321 = _3316 * _3319;
    _3322 = _3317 * _3319;
    if ((_3009) || ((!(_3009)) && (_sunDirection.y > _moonDirection.y))) {
      _3334 = _sunDirection.x;
      _3335 = _sunDirection.y;
      _3336 = _sunDirection.z;
    } else {
      _3334 = _moonDirection.x;
      _3335 = _moonDirection.y;
      _3336 = _moonDirection.z;
    }
    _3337 = _lightingParams.x * _3043;
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The game converts the direct beam's transmittance to working space a second time
    //              here: _3237/_3238/_3239 are already the working-space result of that same matrix
    //              applied to the exp2 transmittance triple, scaled by the cloud blend. The matrix
    //              has unit row sums, so applying it twice preserves luminance and only desaturates,
    //              most visibly at low sun where the beam is strongly tinted. On uses the single
    //              conversion so low-sun light keeps the colour of the sky it arrives through.
    _3338 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_3237 * _3337) : ((((_3237 * 0.61312f) + (_3238 * 0.33951f)) + (_3239 * 0.04737f)) * _3337);
    _3339 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_3238 * _3337) : ((((_3237 * 0.0702f) + (_3238 * 0.91636f)) + (_3239 * 0.01345f)) * _3337);
    _3340 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_3239 * _3337) : ((((_3237 * 0.02062f) + (_3238 * 0.10958f)) + (_3239 * 0.8698f)) * _3337);
    // RenoDX: <<< [Patch: DirectLightMatrixFix]
    _3341 = _3334 - _1113;
    _3342 = _3335 - _1115;
    _3343 = _3336 - _1117;
    _3345 = rsqrt(dot(float3(_3341, _3342, _3343), float3(_3341, _3342, _3343)));  // [sem: invLength]
    _3346 = _3345 * _3341;
    _3347 = _3345 * _3342;
    _3348 = _3345 * _3343;
    _3349 = dot(float3(_3278, _3279, _3280), float3(_3334, _3335, _3336));
    _3350 = dot(float3(_3320, _3321, _3322), float3(_3334, _3335, _3336));
    _3352 = saturate(dot(float3(_3278, _3279, _3280), float3(_1114, _1116, _1118)));  // [sem: expr_sat]
    _3354 = saturate(dot(float3(_3320, _3321, _3322), float3(_3346, _3347, _3348)));  // [sem: expr_sat]
    _3357 = saturate(dot(float3(_3334, _3335, _3336), float3(_3346, _3347, _3348)));  // [sem: expr_sat]
    _3359 = float(max(0.010002136h, _2961));
    _3360 = saturate(_3349);  // [sem: _3349_sat]
    _3361 = _3359 * _3359;
    _3362 = _3361 * _3361;
    _3363 = 1.0f - _3362;
    _3364 = 1.0f - _3357;
    _3365 = _3364 * _3364;
    _3368 = ((_3365 * _3365) * _3364) + _3357;
    _3369 = 1.0f - _3360;
    _3370 = _3369 * _3369;
    _3375 = 1.0f - _3352;
    _3376 = _3375 * _3375;
    // [sem: expr_sat]
    _3404 = saturate((_3360 * 0.31830987f) * ((((((1.0f - ((_3370 * _3370) * (_3369 * 0.75f))) * (1.0f - ((_3376 * _3376) * (_3375 * 0.75f)))) - _3368) * saturate((_3363 * 2.2f) + -0.5f)) + _3368) + ((exp2(-0.0f - (max(((_3363 * 73.2f) + -21.2f), 8.9f) * sqrt(_3354))) * _3357) * ((((_3363 * 34.5f) + -59.0f) * _3363) + 24.5f))));
    _3405 = _3291 & 126;
    bool __branch_chain_3333;
    if ((_3291 == 98) || (_3405 == 96)) {
      _3416 = true;
      __branch_chain_3333 = true;
    } else {
      if ((uint)((int)(_3291) + (int)(-105)) < (uint)2) {
        _3416 = _177;
        __branch_chain_3333 = true;
      } else {
        if (!((uint)((int)(_3291) + (int)(-11)) < (uint)9)) {
          _3416 = false;
          __branch_chain_3333 = true;
        } else {
          __branch_chain_3333 = false;
        }
      }
    }
    if (__branch_chain_3333) {
      if ((_3291 == 65) || ((_3291 == 107) || _3416)) {
        _3424 = 0.0f;
      } else {
        _3424 = float(_2960);
      }
    } else {
      _3424 = 0.0f;
    }
    _3425 = (_3291 == 52);
    _3426 = float(_2962);
    _3427 = float(_2963);
    _3428 = float(_2964);
    if (_3425) {
      _3435 = saturate(((_3427 + _3426) + _3428) * 1.2f);  // [sem: expr_sat]
    } else {
      _3435 = 1.0f;  // [sem: expr_sat]
    }
    _3441 = (0.7f / min(max(max(max(_3426, _3427), _3428), 0.01f), 0.7f)) * _3435;
    _3451 = (((_3441 * _3426) + -0.04f) * _3424) + 0.04f;
    _3452 = (((_3441 * _3427) + -0.04f) * _3424) + 0.04f;
    _3453 = (((_3441 * _3428) + -0.04f) * _3424) + 0.04f;
    _3454 = float(_2961);
    _3455 = (_3405 == 64);
    _3458 = ((((int)(uint)(_3455)) & _2648) == 0);
    if (_3458) {
      _3470 = saturate(exp2((_3454 * _3454) * (_113 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3470 = select((_cavityParams.z > 0.0f), 0.0f, 1.0f);  // [sem: expr_sat]
    }
    _3471 = select(_2667, 1.0f, _3470);
    if (_3455) {
      _3477 = (_3471 * _3451);
      _3478 = (_3471 * _3452);
      _3479 = (_3471 * _3453);
    } else {
      _3477 = _3451;
      _3478 = _3452;
      _3479 = _3453;
    }
    _3482 = saturate(1.0f - saturate(dot(float3(_1114, _1116, _1118), float3(_3346, _3347, _3348))));  // [sem: expr_sat]
    _3483 = _3482 * _3482;
    _3485 = (_3483 * _3483) * _3482;
    _3488 = _3485 * saturate(_3478 * 50.0f);
    _3489 = 1.0f - _3485;
    if (!_303) {
      _3497 = saturate(_3350);  // [sem: _3350_sat]
      _3498 = 1.0f - _3361;
      _3510 = (((_3362 * _3354) - _3354) * _3354) + 1.0f;
      _3514 = (_3362 / ((_3510 * _3510) * 3.1415927f)) * (0.5f / ((((_3498 * _3352) + _3361) * _3350) + (((_3498 * _3350) + _3361) * _3352)));
      _3528 = ((_3497 * _2971) * max((_3514 * ((_3489 * _3477) + _3488)), 0.0f));
      _3529 = ((_3497 * _2972) * max((_3514 * ((_3489 * _3478) + _3488)), 0.0f));
      _3530 = ((_3497 * _2973) * max((_3514 * ((_3489 * _3479) + _3488)), 0.0f));
    } else {
      _3528 = 0.0f;
      _3529 = 0.0f;
      _3530 = 0.0f;
    }
    // RenoDX: >>> [Patch: FoliageTransmission] [Version: 1.16.00]
    // Description: Vanilla shades foliage stencil materials (stencil ids 12..18) with an opaque
    //              diffuse lobe, so leaves lit from behind go black instead of glowing. This block
    //              adds a back-lit transmission term for those materials on the direct-light path
    //              this shader takes when the material table is not consulted: the helper returns the
    //              light that passes through the leaf, which is accumulated into the resolved direct
    //              diffuse further down, plus a replacement scale for the front-facing diffuse lobe so
    //              total energy stays bounded. When the helper reports no scale, a wrapped-diffuse
    //              fallback derived from the raw N.L is used instead. Gated by FOLIAGE_TRANSMISSION;
    //              at 0 the transmission accumulators stay zero and the vanilla diffuse term is
    //              untouched.
    if (FOLIAGE_TRANSMISSION > 0.0f && ((uint)(_109 - 12) < 7u)) {
      FoliageTransmissionResult _rndx_ftResult = FoliageTransmission(
          float3(_1114, _1116, _1118),
          float3(_3334, _3335, _3336),
          float3(_3278, _3279, _3280),
          _3349,
          float3(_3426, _3427, _3428),
          float3(_2971, _2972, _2973),
          float3(_3338, _3339, _3340),
          FOLIAGE_TRANSMISSION_THICKNESS);
      _rndx_foliageTransR = _rndx_ftResult.transmission.x;
      _rndx_foliageTransG = _rndx_ftResult.transmission.y;
      _rndx_foliageTransB = _rndx_ftResult.transmission.z;
      if (_rndx_ftResult.diffuseScale > 0.0f) {
        _3404 *= _rndx_ftResult.diffuseScale;
      } else {
        float _rndx_wrap = 0.25f * (1.0f - FOLIAGE_TRANSMISSION_THICKNESS);
        _3404 = max(0.0f, (_3349 + _rndx_wrap) / (1.0f + _rndx_wrap)) * 0.31830987334251404f * 0.75f;
      }
    }
    // RenoDX: <<< [Patch: FoliageTransmission]
    if (_3264 || (_3405 == 6)) {
      _3539 = ((max(0.0f, (0.3f - _3349)) * 0.23190688f) + _3404);
    } else {
      _3539 = _3404;
    }
    _3546 = ((_2971 * _3539) * _3338) + (_1895 * _1837);
    _3547 = ((_2972 * _3539) * _3339) + (_1896 * _1837);
    _3548 = ((_2973 * _3539) * _3340) + (_1897 * _1837);
    // RenoDX: >>> [Patch: FoliageTransmission] [Version: 1.16.00]
    // Description: Adds the gated foliage transmission accumulated above to the three clean-decompile direct-diffuse outputs after all native component equations have completed. With the feature disabled the accumulators are zero, so this insertion is exactly neutral.
    _3546 += _rndx_foliageTransR;
    _3547 += _rndx_foliageTransG;
    _3548 += _rndx_foliageTransB;
    // RenoDX: <<< [Patch: FoliageTransmission]
    _3551 = (uint)((uint)(_frameNumber.x)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_3551)) + (uint)((uint)(_91)))) | (int)((int)((uint)((uint)(_3551)) + (uint)((uint)(_93))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_91) >> 5), ((int)(_93) >> 5))] = float4((half)(half(_3546)), (half)(half(_3547)), (half)(half(_3548)), 1.0f);
    }
    _3566 = ((uint)(_3291 & 24) > (uint)23);
    if (_3458) {
      _3583 = saturate(exp2((_3454 * _3454) * (_113 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3583 = select((_cavityParams.z > 0.0f), select(_178, 0.0f, _1106), 1.0f);  // [sem: expr_sat]
    }
    _3601 = select(_3455, 1.0f, (select((_cavityParams.x == 0.0f), 1.0f, _3583) * select((_177 && _3566), (1.0f - _1106), 1.0f)));
    _3605 = min(60000.0f, (_3601 * (((((_2681.x * _2674) + _2681.y) * _2626) * _2692) - min(0.0f, (-0.0f - (_3338 * _3528))))));
    _3606 = min(60000.0f, (_3601 * (((((_2681.x * _2675) + _2681.y) * _2627) * _2692) - min(0.0f, (-0.0f - (_3339 * _3529))))));
    _3607 = min(60000.0f, (_3601 * (((((_2681.x * _2676) + _2681.y) * _2628) * _2692) - min(0.0f, (-0.0f - (_3340 * _3530))))));
    _3610 = 1.0f - _renderParams.x;
    _3617 = half((_renderParams.x * _3426) + _3610);
    _3618 = half((_renderParams.x * _3427) + _3610);
    _3619 = half((_renderParams.x * _3428) + _3610);
    if (_3455 && (_renderParams2.x == 0.0f)) {
      _3635 = (half)(exp2((half)((half)(log2(_3617)) * 0.5h)));
      _3636 = (half)(exp2((half)((half)(log2(_3618)) * 0.5h)));
      _3637 = (half)(exp2((half)((half)(log2(_3619)) * 0.5h)));
    } else {
      _3635 = _3617;
      _3636 = _3618;
      _3637 = _3619;
    }
    _3638 = float(_3635);
    _3639 = float(_3636);
    _3640 = float(_3637);
    if (_3425) {
      _3647 = saturate(((_3639 + _3638) + _3640) * 1.2f);  // [sem: expr_sat]
    } else {
      _3647 = 1.0f;  // [sem: expr_sat]
    }
    _3648 = float(_2960);
    _3654 = (0.7f / min(max(max(max(_3638, _3639), _3640), 0.01f), 0.7f)) * _3647;
    _3661 = ((_3654 * _3638) + -0.04f) * _3648;
    _3662 = ((_3654 * _3639) + -0.04f) * _3648;
    _3663 = ((_3654 * _3640) + -0.04f) * _3648;
    _3664 = _3661 + 0.04f;
    _3665 = _3662 + 0.04f;
    _3666 = _3663 + 0.04f;
    _3670 = (_3664 * _2681.x) + _2681.y;
    _3671 = (_3665 * _2681.x) + _2681.y;
    _3672 = (_3666 * _2681.x) + _2681.y;
    _3674 = (1.0f - _2681.y) - _2681.x;
    _3681 = ((0.96f - _3661) * 0.04761905f) + _3664;
    _3682 = ((0.96f - _3662) * 0.04761905f) + _3665;
    _3683 = ((0.96f - _3663) * 0.04761905f) + _3666;
    _3700 = saturate(1.0f - _2965);  // [sem: expr_sat]
    _3701 = (((_3670 * _3681) / (1.0f - (_3681 * _3674))) * _3674) * _3700;
    _3702 = (((_3671 * _3682) / (1.0f - (_3682 * _3674))) * _3674) * _3700;
    _3703 = (((_3672 * _3683) / (1.0f - (_3683 * _3674))) * _3674) * _3700;
    _3714 = float(1.0h - _2960);
    _3724 = half(((_3638 * _3714) * saturate((1.0f - _3701) - _3670)) + _3701);
    _3725 = half(((_3639 * _3714) * saturate((1.0f - _3702) - _3671)) + _3702);
    _3726 = half(((_3640 * _3714) * saturate((1.0f - _3703) - _3672)) + _3703);
    _3730 = float(_3724) * _3546;
    _3731 = float(_3725) * _3547;
    _3732 = float(_3726) * _3548;
    _3736 = _3730 + (_3605 * _3648);
    _3737 = _3731 + (_3606 * _3648);
    _3738 = _3732 + (_3607 * _3648);
    if (!(((_121 || _123) || _125) || _127)) {
      _3740 = QuadReadLaneAt(_3736, 0);
      _3741 = QuadReadLaneAt(_3737, 0);
      _3742 = QuadReadLaneAt(_3738, 0);
      _3743 = QuadReadLaneAt(_3736, 1);
      _3744 = QuadReadLaneAt(_3737, 1);
      _3745 = QuadReadLaneAt(_3738, 1);
      _3749 = QuadReadLaneAt(_3736, 2);
      _3750 = QuadReadLaneAt(_3737, 2);
      _3751 = QuadReadLaneAt(_3738, 2);
      _3755 = QuadReadLaneAt(_3736, 3);
      _3756 = QuadReadLaneAt(_3737, 3);
      _3757 = QuadReadLaneAt(_3738, 3);
      _3765 = ((((_3743 + _3740) + _3749) + _3755) * 0.25f);
      _3766 = ((((_3744 + _3741) + _3750) + _3756) * 0.25f);
      _3767 = ((((_3745 + _3742) + _3751) + _3757) * 0.25f);
    } else {
      _3765 = _3736;
      _3766 = _3737;
      _3767 = _3738;
    }
    [branch]
    if ((((int)(_93) | (int)(_91)) & 1) == 0) {
      _3772 = dot(float3(_3765, _3766, _3767), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_91) >> 1), ((int)(_93) >> 1))] = float4(min(60000.0f, _3765), min(60000.0f, _3766), min(60000.0f, _3767), min(60000.0f, select((_1696 != 0), (-0.0f - _3772), _3772)));
    }
    if (_3566) {
      _3793 = ((_2960 == 0.0h) && (((_3724 < 0.010002136h) && (_3725 < 0.010002136h)) && (_3726 < 0.010002136h)));
    } else {
      _3793 = false;
    }
    if ((_3566 || ((_3291 == 96) || ((_3291 == 53) || ((_3291 & 124) == 64)))) || ((!(_3566 || ((_3291 == 96) || ((_3291 == 53) || ((_3291 & 124) == 64))))) && ((_113 <= 10.0f) && ((uint)((int)(_3291) + (int)(-97)) < (uint)2)))) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_91, _93)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3605)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3606)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3607)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _2640)))))));
      _3829 = _3730;
      _3830 = _3731;
      _3831 = _3732;
    } else {
      _3829 = (_3730 + _3605);
      _3830 = (_3731 + _3606);
      _3831 = (_3732 + _3607);
    }
    _3832 = min(60000.0f, _3829);
    _3833 = min(60000.0f, _3830);
    _3834 = min(60000.0f, _3831);
    if (!_118) {
      [branch]
      if (_3793) {
        _3839 = __3__38__0__1__g_sceneColorUAV[int2(_91, _93)].x;
        _3840 = __3__38__0__1__g_sceneColorUAV[int2(_91, _93)].y;
        _3841 = __3__38__0__1__g_sceneColorUAV[int2(_91, _93)].z;
        _3846 = (_3839 + _3832);
        _3847 = (_3840 + _3833);
        _3848 = (_3841 + _3834);
      } else {
        _3846 = _3832;
        _3847 = _3833;
        _3848 = _3834;
      }
      if (!(_renderParams.y == 0.0f)) {
        _3857 = dot(float3(_3846, _3847, _3848), float3(0.212671f, 0.71516f, 0.072169f));
        _3858 = min((max(0.01f, _exposure3.w) * 4096.0f), _3857);
        _3862 = max(1e-09f, _3857);
        _3867 = ((_3858 * _3846) / _3862);
        _3868 = ((_3858 * _3847) / _3862);
        _3869 = ((_3858 * _3848) / _3862);
      } else {
        _3867 = _3846;
        _3868 = _3847;
        _3869 = _3848;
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
      if (FOLIAGE_AO_STRENGTH > 0.0f && ((uint)(_109 - 12) < 7u)) {
        half4 _rndx_shadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_91, _93, 0));
        float _rndx_directRatio = saturate(dot(float3(_rndx_shadow.xyz), float3(0.333f, 0.333f, 0.333f)));
        float _rndx_sceneAO = saturate(1.0f - _1941);
        float _rndx_ao = lerp(1.0f, _rndx_sceneAO, _rndx_directRatio * FOLIAGE_AO_STRENGTH);
        _3867 *= _rndx_ao;
        _3868 *= _rndx_ao;
        _3869 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_91, _93)] = float4(_3867, _3868, _3869, 1.0f);
    }
  }
}
