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

Texture3D<float2> __3__36__0__0__g_hairDualScatteringLUT : register(t228, space36);

Texture2D<float4> __3__36__0__0__g_blueNoise : register(t197, space36);

Texture2D<float4> __3__36__0__0__g_character : register(t61, space36);

Texture2D<float4> __3__36__0__0__g_specularResult : register(t160, space36);

Texture2D<float2> __3__36__0__0__g_iblBrdfLookup : register(t155, space36);

Texture2D<float2> __3__36__0__0__g_hairBrdfLookup : register(t162, space36);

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

cbuffer __3__35__0__0__MaterialParameterPresetTableConstantBuffer : register(b32, space35) {
  struct {
    float4 _clothLightingCategory;
    float4 _clothLightingParameter[8];
    float4 _colorPresetInfo;
    uint4 _colorPresetParameter[16];
    float4 _debugOption;
  } __3__35__0__0__MaterialParameterPresetTableConstantBuffer_view : packoffset(c000.x);

  // Raw views preserve dynamic cbufferLoadLegacy.f32/i32 access.
  float4 __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[27] : packoffset(c0);
  uint4 __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw_uint[27] : packoffset(c0);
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

SamplerState __3__40__0__0__g_samplerClamp : register(s3, space40);

SamplerState __3__40__0__0__g_samplerPoint : register(s4, space40);

SamplerState __0__4__0__0__g_staticBilinearWrap : register(s0, space4);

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
  int _71;
  int _72;
  int4 _80;
  int _81;
  int _82;
  int _83;
  int _84;
  int _90;
  int _94;
  uint _100;
  uint _102;
  float _103;
  float _104;
  float _105;
  float _106;
  float _108;
  float _109;
  float _110;
  float _111;
  float _113;
  uint2 _116;
  int _118;
  float _120;
  float _121;
  float _122;
  bool _127;
  float _128;
  float _129;
  bool _130;
  float _131;
  bool _132;
  float _133;
  bool _134;
  float _135;
  bool _136;
  half _277;
  half _278;
  half _279;
  half _280;
  half _281;
  half _319;
  half _320;
  half _321;
  half _322;
  float _347;
  float _348;
  float _349;
  bool _365;
  float _447;
  float _448;
  float _449;
  float _450;
  float _484;
  float _485;
  float _486;
  float _487;
  int _493;
  half _494;
  float _495;
  float _496;
  float _497;
  float _498;
  half _526;
  float _527;
  float _536;
  float _555;
  float _556;
  float _563;
  half _564;
  float _565;
  float _566;
  float _567;
  float _569;
  half _570;
  float _571;
  float _572;
  float _573;
  half _582;
  float _604;
  float _923;
  float _937;
  half _938;
  float _939;
  float _940;
  float _941;
  int _942;
  float _943;
  float _944;
  float _945;
  bool _969;
  bool _970;
  bool _973;
  bool _974;
  bool _975;
  float _993;
  float _1004;
  float _1005;
  half _1015;
  half _1016;
  half _1017;
  half _1018;
  half _1019;
  float _1020;
  float _1021;
  float _1033;
  bool _1056;
  float _1065;
  float _1106;
  float _1107;
  float _1198;
  float _1276;
  float _1457;
  float _1458;
  float _1459;
  float _1460;
  int _1461;
  float _1624;
  int _1625;
  float _1682;
  float _1721;
  float _1808;
  float _1809;
  float _1810;
  float _1811;
  float _1813;
  float _1814;
  float _1815;
  float _1816;
  float _1820;
  float _1821;
  float _1822;
  float _1823;
  float _1824;
  float _1850;
  half _1876;
  bool _1891;
  half _1934;
  int _1935;
  float _1936;
  float _1937;
  float _1938;
  float _1956;
  float _2060;
  float _2079;
  float _2083;
  float _2107;
  float _2213;
  bool _2214;
  float _2215;
  float _2232;
  float _2241;
  float _2258;
  float _2373;
  int _2374;
  int _2375;
  float _2376;
  float _2377;
  float _2378;
  float _2379;
  float _2541;
  float _2542;
  float _2543;
  float _2544;
  float _2625;
  float _2638;
  float _2639;
  float _2640;
  float _2694;
  float _2695;
  float _2759;
  float _2760;
  float _2761;
  float _2830;
  float _2831;
  float _2832;
  float _2847;
  float _2848;
  float _2849;
  float _2850;
  float _2851;
  bool _2913;
  bool _2914;
  float _2952;
  float _2953;
  float _2954;
  float _2955;
  float _3021;
  float _3024;
  float _3025;
  float _3026;
  float _3027;
  float _3062;
  float _3063;
  float _3064;
  float _3079;
  float _3080;
  float _3081;
  float _3082;
  float _3111;
  float _3112;
  float _3113;
  float _3114;
  float _3115;
  half _3122;
  half _3123;
  half _3124;
  half _3125;
  half _3126;
  float _3127;
  float _3133;
  half _3134;
  half _3135;
  half _3136;
  half _3137;
  half _3138;
  float _3139;
  float _3140;
  float _3141;
  float _3142;
  float _3143;
  float _3144;
  half _3181;
  half _3182;
  half _3183;
  float _3198;
  float _3199;
  float _3200;
  float _3224;
  float _3258;
  float _3282;
  float _3347;
  float _3445;
  float _3446;
  float _3447;
  bool _3515;
  bool _3536;
  bool _3538;
  bool _3539;
  float _3562;
  int _3563;
  float _3564;
  float _3565;
  float _3566;
  float _3567;
  float _3614;
  float _3615;
  float _3652;
  float _3659;
  float _3660;
  float _3661;
  bool _3687;
  bool _3690;
  bool _3691;
  float _3708;
  float _3709;
  float _3710;
  float _3750;
  float _3892;
  float _4058;
  float _4059;
  float _4060;
  float _4061;
  float _4062;
  float _4063;
  float _4064;
  float _4065;
  float _4066;
  float _4238;
  float _4239;
  float _4240;
  float _4241;
  float _4242;
  float _4243;
  float _4244;
  float _4245;
  float _4246;
  float _4336;
  float _4337;
  float _4338;
  float _4377;
  float _4378;
  float _4379;
  float _4382;
  float _4383;
  float _4384;
  float _4410;
  float _4411;
  float _4412;
  float _4413;
  float _4414;
  float _4415;
  float _4483;
  float _4484;
  float _4485;
  float _4486;
  float _4487;
  float _4488;
  float _4489;
  float _4490;
  float _4522;
  float _4523;
  float _4524;
  float _4525;
  float _4526;
  float _4527;
  float _4528;
  float _4529;
  float _4530;
  float _4531;
  float _4532;
  float _4544;
  float _4545;
  float _4546;
  float _4558;
  float _4559;
  float _4560;
  float _4863;
  float _4879;
  float _4880;
  float _4881;
  float _4882;
  float _4883;
  float _4884;
  float _4885;
  float _4886;
  float _4887;
  float _4898;
  float _4899;
  float _4900;
  float _4912;
  float _4913;
  float _4914;
  float _4915;
  float _4916;
  float _4917;
  float _4918;
  float _4919;
  float _4920;
  float _4921;
  float _4922;
  float _4923;
  float _4925;
  float _4926;
  float _4927;
  float _4928;
  float _4929;
  float _4930;
  float _4931;
  float _4932;
  float _4933;
  float _4934;
  float _4935;
  float _4936;
  float _4950;
  float _4951;
  float _5066;
  float _5067;
  float _5068;
  float _5069;
  float _5070;
  float _5071;
  float _5072;
  float _5073;
  float _5074;
  float _5118;
  float _5140;
  half _5201;
  float _5202;
  float _5240;
  float _5241;
  float _5336;
  float _5337;
  float _5338;
  bool _5365;
  half _5366;
  half _5367;
  half _5368;
  float _5430;
  float _5431;
  float _5432;
  float _5471;
  float _5472;
  float _5473;
  bool _5499;
  float _5541;
  float _5542;
  float _5543;
  float _5563;
  float _5564;
  float _5565;
  float _5580;
  float _5581;
  float _5582;
  float _5601;
  float _5602;
  float _5603;
  uint4 _145;
  float4 _151;
  half _160;
  half _164;
  half _169;
  half _173;
  half _178;
  half _182;
  uint _185;
  bool _186;
  bool _187;
  float _197;
  float _198;
  float _199;
  float _201;
  half _205;
  half _206;
  half _207;
  int _208;
  half _222;
  half _223;
  float _228;
  float _229;
  float _233;
  float _235;
  float _242;
  float _243;
  float _244;
  float _246;
  float _249;
  float _250;
  float _251;
  float _252;
  float _259;
  float _260;
  float _261;
  half _283;
  half _287;
  half _288;
  half _289;
  half _305;
  half _306;
  half _307;
  half4 _324;
  float _328;
  float _329;
  float _330;
  float _332;
  bool _333;
  half4 _336;
  float4 _351;
  bool _373;
  float _374;
  float _375;
  float _376;
  float _378;
  float _380;
  float _382;
  float _383;
  float _384;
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
  float _416;
  float _417;
  float _418;
  float _419;
  float _421;
  float _422;
  float _423;
  float _424;
  bool _427;
  bool _428;
  bool _430;
  bool _434;
  float4 _441;
  uint _469;
  int _471;
  float4 _478;
  float _479;
  float _480;
  float _489;
  bool _500;
  bool _501;
  bool _502;
  int _505;
  float _508;
  float _511;
  float _539;
  float _540;
  float _542;
  float _543;
  float _544;
  float _558;
  float _575;
  float _583;
  float _584;
  float _585;
  float _586;
  float _587;
  float _588;
  float _589;
  float _591;
  int _595;
  int _599;
  float _605;
  float _609;
  float _610;
  float _611;
  float _612;
  float _616;
  float _622;
  float _624;
  float _626;
  float _628;
  float _629;
  float _631;
  float _632;
  float _633;
  float _634;
  float _638;
  float _639;
  float _650;
  float _655;
  float _656;
  float _660;
  float _661;
  float _665;
  float _677;
  float _681;
  float _703;
  float _713;
  float _714;
  float _715;
  float _724;
  float2 _733;
  float2 _736;
  float2 _739;
  float _744;
  float _745;
  float _746;
  float _747;
  float _748;
  float _749;
  float _750;
  float _751;
  float _752;
  float _753;
  float _754;
  float _755;
  float _756;
  float _757;
  float _758;
  float _759;
  float _760;
  float _761;
  float _771;
  float _772;
  float _773;
  float _774;
  float _775;
  float _776;
  float _784;
  float _785;
  float _786;
  float _787;
  float _789;
  float _790;
  float _791;
  float _792;
  float _793;
  float _794;
  float _795;
  float _796;
  float _806;
  float _829;
  float _833;
  float _837;
  float _855;
  float _862;
  float _863;
  float _864;
  float _873;
  float _880;
  float _887;
  float _915;
  float _916;
  float _917;
  float _918;
  float _952;
  float _953;
  float _954;
  half2 _956;
  bool _961;
  bool _966;
  bool _980;
  bool _981;
  float _984;
  bool _986;
  bool _988;
  uint _995;
  half _1006;
  bool _1010;
  int _1022;
  bool _1023;
  bool _1024;
  bool _1025;
  float _1026;
  float _1027;
  float _1028;
  float _1029;
  float _1034;
  int _1035;
  bool _1036;
  float _1067;
  float _1068;
  float _1069;
  float _1071;
  float _1072;
  float _1073;
  float _1075;
  float _1076;
  float _1077;
  float _1079;
  float _1080;
  float _1081;
  float _1093;
  float2 _1100;
  float _1109;
  float _1111;
  float _1114;
  float _1115;
  float _1123;
  float _1125;
  float _1126;
  float _1129;
  float _1130;
  int _1133;
  int _1134;
  float _1135;
  float _1136;
  float _1139;
  float _1140;
  float _1141;
  float _1142;
  int4 _1145;
  int _1168;
  float _1189;
  float _1190;
  float _1191;
  float _1193;
  float _1194;
  float _1195;
  float _1204;
  float _1205;
  float _1206;
  float _1207;
  float _1208;
  float _1209;
  float _1213;
  float _1230;
  float _1231;
  float _1234;
  bool _1249;
  float _1251;
  float _1253;
  bool _1257;
  float _1260;
  float _1261;
  float _1262;
  float _1282;
  float _1284;
  float _1289;
  float _1290;
  float _1291;
  float _1292;
  float _1293;
  float _1294;
  float _1295;
  float _1296;
  float _1298;
  float _1311;
  float _1312;
  float _1313;
  float _1314;
  int _1316;
  int _1317;
  int _1318;
  int _1319;
  bool _1341;
  int _1343;
  bool _1345;
  int _1347;
  bool _1349;
  int _1351;
  bool _1353;
  bool _1366;
  bool _1368;
  bool _1377;
  bool _1399;
  int4 _1463;
  float _1482;
  float _1483;
  float _1484;
  float _1486;
  float _1491;
  float _1506;
  float _1507;
  float _1508;
  float _1510;
  float _1515;
  float _1530;
  float _1531;
  float _1532;
  float _1534;
  float _1539;
  float _1554;
  float _1555;
  float _1556;
  float _1558;
  float _1563;
  float _1566;
  float _1583;
  float _1584;
  float _1585;
  float _1586;
  float _1591;
  float _1593;
  float _1595;
  float _1597;
  float _1599;
  float _1600;
  float _1601;
  float _1602;
  int _1605;
  int _1606;
  int _1614;
  int _1616;
  float _1627;
  float _1629;
  float _1632;
  float _1635;
  uint _1636;
  half4 _1638;
  uint _1643;
  half4 _1644;
  half4 _1649;
  half4 _1654;
  float _1659;
  float _1668;
  float _1673;
  float _1684;
  float _1686;
  bool _1687;
  float _1688;
  float4 _1691;
  float _1696;
  float _1698;
  float _1700;
  float _1701;
  float _1702;
  float _1703;
  float _1716;
  float _1762;
  float _1763;
  float _1764;
  float _1780;
  float _1781;
  float _1782;
  float _1787;
  float _1803;
  float _1831;
  float _1832;
  float _1833;
  float _1841;
  float _1842;
  float _1843;
  float _1851;
  float _1857;
  float _1867;
  float _1868;
  float _1869;
  float _1871;
  float _1877;
  bool _1883;
  bool _1893;
  half _1896;
  uint _1919;
  int _1921;
  float4 _1928;
  float _1929;
  float _1930;
  float _1939;
  float _1940;
  float _1944;
  float _1947;
  float _1959;
  float _1960;
  float _1962;
  float _1963;
  float _1964;
  float _1966;
  float _1967;
  float _1968;
  float _1970;
  float _1971;
  float _1972;
  float _1974;
  float _1975;
  float _1976;
  float _1978;
  float _1982;
  float _1986;
  float _1988;
  float _1996;
  float _1997;
  float _1998;
  float _1999;
  float _2000;
  float _2001;
  float _2002;
  float _2009;
  int _2011;
  bool _2014;
  float _2016;
  float _2017;
  float _2018;
  float _2019;
  float _2020;
  float _2022;
  float _2025;
  float _2051;
  float _2062;
  float _2068;
  float _2085;
  float _2089;
  float _2093;
  float _2108;
  float _2109;
  float _2122;
  float _2123;
  float _2124;
  float _2125;
  float _2142;
  float _2143;
  float _2144;
  float _2145;
  float _2165;
  float _2181;
  float _2183;
  float _2199;
  float _2216;
  float _2217;
  bool _2219;
  float _2237;
  float _2251;
  float _2259;
  int _2260;
  bool _2261;
  float _2268;
  float _2269;
  float _2272;
  float _2273;
  int _2276;
  int _2277;
  float _2278;
  float _2279;
  float _2280;
  float _2281;
  float _2282;
  float _2283;
  float _2284;
  float _2285;
  float _2286;
  float _2287;
  float _2290;
  float _2293;
  int4 _2309;
  int _2316;
  float _2345;
  float _2346;
  float _2347;
  float _2348;
  uint _2380;
  half4 _2382;
  float _2395;
  uint _2401;
  half4 _2402;
  float _2415;
  half4 _2425;
  float _2438;
  half4 _2448;
  float _2461;
  float _2479;
  float _2480;
  float _2481;
  float _2490;
  float _2499;
  float _2500;
  float _2502;
  float _2509;
  float _2547;
  float _2549;
  float _2556;
  float _2560;
  float _2561;
  float _2568;
  float _2576;
  float _2586;
  float _2587;
  float _2588;
  float _2600;
  float _2605;
  bool _2606;
  int _2608;
  float _2615;
  float _2627;
  bool _2628;
  float _2629;
  float _2630;
  float _2631;
  float _2632;
  float _2642;
  float _2643;
  float _2644;
  bool _2646;
  float _2647;
  float _2648;
  float _2649;
  float2 _2664;
  float2 _2670;
  float _2677;
  float _2678;
  float _2680;
  float _2688;
  float _2690;
  float _2697;
  float _2700;
  float _2701;
  float _2703;
  float _2708;
  float _2709;
  float _2710;
  float _2711;
  float _2712;
  float _2713;
  float4 _2718;
  float _2722;
  float _2723;
  float _2724;
  float _2726;
  float _2730;
  float _2731;
  float _2732;
  float _2734;
  float2 _2747;
  float _2754;
  float _2767;
  float2 _2772;
  float2 _2777;
  float _2781;
  float _2783;
  float _2800;
  float _2804;
  float _2805;
  float _2806;
  float _2813;
  float2 _2837;
  float _2854;
  float _2861;
  float _2862;
  float _2863;
  float _2884;
  float _2886;
  float _2887;
  float _2888;
  float4 _2894;
  int _2918;
  bool _2924;
  int _2927;
  int _2928;
  float _2934;
  float _2935;
  float4 _2946;
  float _2957;
  float _2959;
  float _2962;
  float _2965;
  float _2978;
  float _2979;
  float _2980;
  float _2985;
  int _2987;
  float _2990;
  float _3001;
  float _3019;
  float _3031;
  bool _3032;
  float _3035;
  float _3083;
  float _3084;
  float _3085;
  float _3090;
  float _3093;
  float _3100;
  float _3101;
  half4 _3146;
  uint _3153;
  float _3169;
  float _3170;
  float _3171;
  float _3173;
  float _3185;
  bool _3186;
  float _3189;
  float _3192;
  float _3193;
  float _3195;
  float _3196;
  float _3203;
  float _3207;
  float _3209;
  float _3213;
  float _3215;
  float _3216;
  float _3219;
  float _3226;
  float _3231;
  float _3233;
  float _3241;
  float _3243;
  float _3247;
  float _3249;
  float _3250;
  float _3253;
  float _3260;
  float _3265;
  float _3267;
  float _3273;
  float _3274;
  float _3275;
  float _3276;
  float _3284;
  float _3286;
  float _3287;
  float _3288;
  float _3289;
  float _3290;
  float _3291;
  float _3292;
  float _3298;
  float _3303;
  float _3305;
  float _3309;
  float _3317;
  float _3324;
  float2 _3352;
  int _3356;
  float _3369;
  float _3370;
  float _3374;
  float _3376;
  float _3392;
  float _3393;
  float _3394;
  float _3410;
  float _3412;
  float _3418;
  float _3426;
  float _3430;
  float _3433;
  float _3439;
  float _3458;
  float _3459;
  float _3467;
  float _3469;
  float _3476;
  float _3477;
  float _3478;
  float _3479;
  float _3495;
  float _3496;
  float _3497;
  float _3499;
  float _3501;
  float _3503;
  float _3504;
  float _3505;
  float _3506;
  float _3507;
  float _3508;
  float _3509;
  float _3517;
  float _3518;
  bool _3521;
  bool _3524;
  bool _3533;
  float _3546;
  float _3547;
  float _3548;
  uint16_t _3550;
  bool _3570;
  float _3574;
  float _3575;
  float _3576;
  float _3577;
  float _3579;
  float _3580;
  float _3588;
  float _3593;
  float _3594;
  float _3595;
  float _3597;
  float _3598;
  float _3599;
  float _3600;
  bool _3601;
  float _3605;
  float _3621;
  float _3631;
  float _3632;
  float _3633;
  float _3634;
  int _3635;
  bool _3636;
  bool _3639;
  float _3642;
  float _3653;
  float _3662;
  float _3663;
  bool _3665;
  float _3667;
  float _3668;
  float _3669;
  bool _3670;
  bool _3673;
  float _3696;
  float _3699;
  float _3702;
  float _3703;
  float _3705;
  float _3706;
  float _3711;
  float _3712;
  float _3713;
  float _3714;
  float _3715;
  float _3716;
  float _3718;
  float _3719;
  float _3720;
  float _3721;
  float _3722;
  float _3723;
  float _3725;
  float _3727;
  float _3728;
  float _3730;
  bool _3731;
  bool _3732;
  bool _3733;
  float _3735;
  float _3737;
  int _3741;
  int _3745;
  float _3764;
  float _3768;
  float4 _3773;
  float _3780;
  float _3781;
  float _3782;
  float _3783;
  float _3794;
  float _3795;
  float _3801;
  float _3805;
  float _3806;
  float _3807;
  float _3811;
  float _3812;
  float _3813;
  float _3820;
  float _3824;
  float _3829;
  float _3831;
  float _3833;
  int _3835;
  float _3840;
  float _3842;
  float _3843;
  float _3845;
  float _3846;
  float _3847;
  float _3848;
  float _3849;
  float _3853;
  float _3854;
  float _3855;
  float _3856;
  float _3858;
  float _3864;
  float _3870;
  float _3871;
  float _3877;
  float _3880;
  float _3896;
  float _3905;
  float _3910;
  float _3916;
  float _3917;
  float _3921;
  float _3922;
  float _3927;
  float _3939;
  float _3943;
  float _3953;
  float _3954;
  float _3958;
  float _3960;
  float _3961;
  float _3977;
  float _3984;
  float _3994;
  float _4005;
  float _4010;
  float _4029;
  float _4031;
  float _4033;
  float _4035;
  float _4042;
  float _4043;
  float _4044;
  float _4054;
  float _4055;
  float _4056;
  bool _4068;
  bool _4069;
  bool _4070;
  float _4077;
  float _4085;
  float _4091;
  float _4092;
  float _4093;
  float _4094;
  float _4095;
  float _4096;
  float _4097;
  float _4104;
  float _4117;
  float _4120;
  float _4121;
  float _4123;
  float _4126;
  float _4127;
  float _4128;
  float _4132;
  float _4133;
  float _4134;
  float _4135;
  float _4136;
  float _4137;
  float _4149;
  float _4153;
  float _4157;
  float _4158;
  float _4159;
  float _4160;
  float _4172;
  float _4176;
  float _4192;
  float _4197;
  float _4198;
  float _4208;
  float _4233;
  float _4249;
  float _4250;
  float _4251;
  float _4252;
  float _4255;
  float _4256;
  float _4257;
  float _4262;
  float _4263;
  float _4290;
  float _4293;
  float _4294;
  float _4296;
  float _4299;
  float _4300;
  float _4304;
  float _4305;
  float _4306;
  float _4308;
  float _4309;
  float _4321;
  float _4325;
  float _4346;
  float _4358;
  float _4362;
  float _4369;
  float _4386;
  float _4387;
  float _4396;
  float _4420;
  float _4424;
  float _4425;
  float _4426;
  float _4427;
  float _4428;
  float _4429;
  float _4431;
  float _4432;
  float _4433;
  float _4434;
  float _4435;
  float _4436;
  float _4437;
  float _4439;
  float _4441;
  float _4443;
  float _4454;
  float _4457;
  float _4512;
  float _4513;
  float _4514;
  float _4536;
  float _4550;
  float _4562;
  float _4566;
  float _4567;
  float _4569;
  float _4574;
  float _4582;
  float _4588;
  float _4590;
  float _4595;
  float _4610;
  float _4620;
  float _4623;
  float _4630;
  float _4631;
  float _4632;
  float _4638;
  float2 _4647;
  float2 _4650;
  float2 _4653;
  float _4662;
  float _4663;
  float _4664;
  float _4665;
  float _4666;
  float _4667;
  float _4668;
  float _4669;
  float _4670;
  float _4671;
  float _4672;
  float _4673;
  float _4674;
  float _4675;
  float _4676;
  float _4677;
  float _4678;
  float _4679;
  float _4689;
  float _4690;
  float _4691;
  float _4692;
  float _4693;
  float _4694;
  float _4702;
  float _4703;
  float _4704;
  float _4705;
  float _4707;
  float _4708;
  float _4709;
  float _4710;
  float _4711;
  float _4712;
  float _4716;
  float _4717;
  float _4727;
  float _4750;
  float _4754;
  float _4758;
  float _4776;
  float _4783;
  float _4784;
  float _4785;
  float _4789;
  float _4796;
  float _4803;
  float _4811;
  float _4832;
  float _4864;
  float _4874;
  float _4901;
  float _4902;
  float _4903;
  float _4905;
  float _4907;
  float _4909;
  float _4944;
  float _4946;
  float _4953;
  float _4956;
  float _4957;
  float _4959;
  float4 _4967;
  float _4971;
  float _4972;
  float _4973;
  float _4975;
  float _4979;
  float _4980;
  float _4981;
  float _4983;
  float _4984;
  float _4985;
  float _4986;
  float _4998;
  float _4999;
  float _5002;
  float _5003;
  float _5017;
  float _5019;
  float _5021;
  float _5022;
  float _5024;
  float _5040;
  float _5047;
  float _5052;
  float _5081;
  float _5082;
  float _5083;
  int _5085;
  uint _5086;
  bool _5101;
  float _5108;
  float _5120;
  float _5125;
  float _5129;
  float _5131;
  float _5132;
  float _5135;
  float _5142;
  float _5147;
  float _5149;
  float _5153;
  float _5166;
  float _5170;
  float _5171;
  float _5172;
  float _5174;
  float _5175;
  half _5182;
  half _5183;
  half _5184;
  int _5185;
  float _5203;
  float _5204;
  float _5205;
  float _5206;
  float _5212;
  float _5219;
  float _5220;
  float _5221;
  float _5222;
  float _5223;
  float _5224;
  float2 _5236;
  float _5245;
  float _5246;
  float _5247;
  float _5249;
  float _5256;
  float _5257;
  float _5258;
  float _5275;
  float _5276;
  float _5277;
  float _5278;
  float _5289;
  half _5299;
  half _5300;
  half _5301;
  bool _5302;
  float _5310;
  float _5311;
  float _5319;
  float _5343;
  float _5351;
  float _5369;
  float _5370;
  float _5371;
  float _5375;
  float _5376;
  float _5377;
  float _5406;
  float _5407;
  float _5408;
  float _5409;
  float _5422;
  float _5423;
  float _5424;
  float _5442;
  float _5443;
  float _5444;
  float _5446;
  float _5447;
  float _5448;
  float _5449;
  float _5450;
  float _5451;
  float _5455;
  float _5456;
  float _5457;
  float _5461;
  float _5462;
  float _5463;
  float _5478;
  bool _5500;
  int _5526;
  float _5548;
  float _5552;
  float _5566;
  float _5567;
  float _5568;
  float _5573;
  float _5574;
  float _5575;
  float _5584;
  float _5588;
  float _5591;
  float _5592;
  float _5596;
  int _57[4];
  _71 = (int)(SV_GroupID.x) & 15;
  _72 = (uint)((uint)(_71)) >> 2;
  _80 = asint(__3__35__0__0__TileConstantBuffer_raw_uint[((int)((uint)(SV_GroupID.x) >> 7))]);
  _81 = _80.x;
  _82 = _80.y;
  _83 = _80.z;
  _84 = _80.w;
  _57[0] = _81;
  _57[1] = _82;
  _57[2] = _83;
  _57[3] = _84;
  _90 = _57[(((uint)(SV_GroupID.x) >> 5) & 3)];
  _94 = select((((int)(SV_GroupID.x) & 16) == 0), _90, ((uint)((uint)(_90)) >> 16));
  _100 = (uint)((uint)((uint)((int)((int)(_71) - (int)((int)(_72) << 2)) << 3)) + (uint)(SV_GroupThreadID.x)) + (uint)((uint)(((int)((uint)((uint)(_94)) << 5)) & 8160));
  _102 = (uint)((uint)((uint)((int)(_72) << 3)) + (uint)(SV_GroupThreadID.y)) + (uint)((uint)(((uint)((uint)(_94)) >> 3) & 8160));
  _103 = (float)((uint)((uint)(_100)));
  _104 = (float)((uint)((uint)(_102)));
  _105 = _103 + 0.5f;
  _106 = _104 + 0.5f;
  _108 = _bufferSizeAndInvSize.z;
  _109 = _bufferSizeAndInvSize.w;
  _110 = _105 * _108;
  _111 = _106 * _109;
  _113 = __3__36__0__0__g_depth.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_depth_load]
  _116 = __3__36__0__0__g_stencil.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_stencil_load]
  _118 = _116.x & 127;  // [sem: _3__36__0__0__g_stencil_load_derived]
  _120 = _nearFarProj.x;
  _121 = max(1e-07f, _113.x);  // [sem: _3__36__0__0__g_depth_load_derived]
  _122 = _120 / _121;
  _127 = or(or((_113.x < 1e-07f), (_113.x == 1.0f)), (_118 == 10));
  _128 = (float)((bool)(_127));
  _129 = QuadReadLaneAt(_128, 0);
  _130 = !(_129 == 0.0f);
  _131 = QuadReadLaneAt(_128, 1);
  _132 = !(_131 == 0.0f);
  _133 = QuadReadLaneAt(_128, 2);
  _134 = !(_133 == 0.0f);
  _135 = QuadReadLaneAt(_128, 3);
  _136 = !(_135 == 0.0f);
  if (!and(and(and(_130, _132), _134), _136)) {
    _145 = __3__36__0__0__g_baseColor.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_baseColor_load]
    _151 = __3__36__0__0__g_normal.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_normal_load]
    _160 = half(((float)((uint)((uint)(((uint)((uint)(_145.x)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _164 = half(((float)((uint)((uint)(_145.x & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _169 = half(((float)((uint)((uint)(((uint)((uint)(_145.y)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _173 = half(((float)((uint)((uint)(_145.y & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _178 = half(((float)((uint)((uint)(((uint)((uint)(_145.w)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _182 = half(((float)((uint)((uint)(_145.w & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _185 = (uint)((_151.w * 3.0f) + 0.5f);  // [sem: _3__36__0__0__g_normal_load_derived]
    _186 = (_185 == 1);
    _187 = (_185 == 3);
    _197 = (saturate(_151.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _198 = (saturate(_151.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _199 = (saturate(_151.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _201 = rsqrt(dot(float3(_197, _198, _199), float3(_197, _198, _199)));  // [sem: invLength]
    _205 = half(_201 * _197);
    _206 = half(_201 * _198);
    _207 = half(_199 * _201);
    _208 = _116.x & 126;  // [sem: _3__36__0__0__g_stencil_load_derived]
    if (!(_208 == 24)) {
      _222 = ((half)(_178 * 2.0h)) + -1.0h;
      _223 = ((half)(_182 * 2.0h)) + -1.0h;
      _228 = float(_222 + _223) * 0.5f;
      _229 = float(_222 - _223) * 0.5f;
      _233 = (1.0f - abs(_228)) - abs(_229);
      _235 = rsqrt(dot(float3(_228, _229, _233), float3(_228, _229, _233)));  // [sem: invLength]
      _242 = float(_205);
      _243 = float(_206);
      _244 = float(_207);
      _246 = select((_207 >= 0.0h), 1.0f, -1.0f);
      _249 = -0.0f - (1.0f / (_246 + _244));
      _250 = _243 * _249;
      _251 = _250 * _242;
      _252 = _246 * _242;
      _259 = float(half(_235 * _228));
      _260 = float(half(_235 * _229));
      _261 = float(half(_235 * _233));
      _277 = (half)(half(((float)((uint)((uint)(_145.z & 255)))) * 0.003921569f));
      _278 = (half)(half(((float)((uint)((uint)(((uint)((uint)(_145.z)) >> 8) & 255)))) * 0.003921569f));
      _279 = (half)(half(mad(_261, _242, mad(_260, _251, (_259 * (((_252 * _242) * _249) + 1.0f))))));
      _280 = (half)(half(mad(_261, _243, mad(_260, ((_250 * _243) + _246), ((_259 * _246) * _251)))));
      _281 = (half)(half(mad(_261, _244, mad(_260, (-0.0f - _243), (-0.0f - (_252 * _259))))));
    } else {
      _277 = _182;
      _278 = _178;
      _279 = _205;
      _280 = _206;
      _281 = _207;
    }
    _283 = rsqrt((half)(dot(half3(_279, _280, _281), half3(_279, _280, _281))));  // [sem: invLength]
    _287 = saturate((half)(_160 * _160));  // [sem: expr_sat]
    _288 = saturate((half)(_164 * _164));  // [sem: expr_sat]
    _289 = saturate((half)(_169 * _169));  // [sem: expr_sat]
    _305 = saturate((half)(((half)(((half)(_288 * 0.3395996h)) + ((half)(_287 * 0.61328125h)))) + ((half)(_289 * 0.04736328h))));
    _306 = saturate((half)(((half)(((half)(_288 * 0.9165039h)) + ((half)(_287 * 0.07019043h)))) + ((half)(_289 * 0.013450623h))));
    _307 = saturate((half)(((half)(((half)(_288 * 0.109558105h)) + ((half)(_287 * 0.020614624h)))) + ((half)(_289 * 0.8696289h))));
    if (!((uint)((int)(_118) + (int)(-65)) < (uint)2)) {
      _319 = ((half)(_283 * _279));
      _320 = ((half)(_283 * _280));
      _321 = ((half)(_283 * _281));
      _322 = (half)(select(or((_118 == 24), (_118 == 29)), 0.0f, _173));
    } else {
      _319 = _205;
      _320 = _206;
      _321 = _207;
      _322 = _173;
    }
    _324 = __3__36__0__0__g_diffuseResult.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _328 = float(_324.x);  // [sem: _3__36__0__0__g_diffuseResult_load_derived]
    _329 = float(_324.y);  // [sem: _3__36__0__0__g_diffuseResult_load_derived]
    _330 = float(_324.z);  // [sem: _3__36__0__0__g_diffuseResult_load_derived]
    _332 = _renderParams2.y;
    _333 = (_332 > 0.0f);
    [branch]
    if (_333) {
      _336 = __3__36__0__0__g_sceneDiffuse.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_sceneDiffuse_load]
      _347 = (float(_336.x) + _328);
      _348 = (float(_336.y) + _329);
      _349 = (float(_336.z) + _330);
    } else {
      _347 = _328;
      _348 = _329;
      _349 = _330;
    }
    _351 = __3__36__0__0__g_specularResult.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    bool __defer_346_362 = false;
    if ((uint)_118 > (uint)11) {
      if (!or(((uint)_118 < (uint)21), (_118 == 107))) {
        __defer_346_362 = true;
      } else {
        _365 = true;
      }
    } else {
      if (!(_208 == 6)) {
        __defer_346_362 = true;
      } else {
        _365 = true;
      }
    }
    if (__defer_346_362) {
      _365 = (_118 == 40);
    }
    _373 = or(((uint)((int)(_118) + (int)(-27)) < (uint)2), or((_118 == 26), or(((uint)((int)(_118) + (int)(-105)) < (uint)2), _187)));
    _374 = float(_319);
    _375 = float(_320);
    _376 = float(_321);
    _378 = (_110 * 2.0f) + -1.0f;
    _380 = 1.0f - (_111 * 2.0f);
    _382 = _invViewProjRelative[0].x;
    _383 = _invViewProjRelative[1].x;
    _384 = _invViewProjRelative[2].x;
    _385 = _invViewProjRelative[3].x;
    _387 = _invViewProjRelative[0].y;
    _388 = _invViewProjRelative[1].y;
    _389 = _invViewProjRelative[2].y;
    _390 = _invViewProjRelative[3].y;
    _392 = _invViewProjRelative[0].z;
    _393 = _invViewProjRelative[1].z;
    _394 = _invViewProjRelative[2].z;
    _395 = _invViewProjRelative[3].z;
    _397 = _invViewProjRelative[0].w;
    _398 = _invViewProjRelative[1].w;
    _399 = _invViewProjRelative[2].w;
    _400 = _invViewProjRelative[3].w;
    _416 = mad(_395, _121, mad(_390, _380, (_385 * _378))) + _400;
    _417 = (mad(_392, _121, mad(_387, _380, (_382 * _378))) + _397) / _416;
    _418 = (mad(_393, _121, mad(_388, _380, (_383 * _378))) + _398) / _416;
    _419 = (mad(_394, _121, mad(_389, _380, (_384 * _378))) + _399) / _416;
    _421 = rsqrt(dot(float3(_417, _418, _419), float3(_417, _418, _419)));  // [sem: invLength]
    _422 = _421 * _417;
    _423 = _421 * _418;
    _424 = _421 * _419;
    _427 = or((_208 == 66), (_118 == 52));
    _428 = (_118 == 33);
    _430 = (_118 == 53);
    _434 = (_118 == 54);
    if (or(or(_434, or((_208 == 64), or(_430, or(_428, _427)))), or((_118 == 55), _373))) {
      _441 = __3__36__0__0__g_character.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_character_load]
      _447 = _441.x;  // [sem: _3__36__0__0__g_character_load_derived]
      _448 = _441.y;  // [sem: _3__36__0__0__g_character_load_derived]
      _449 = _441.z;  // [sem: _3__36__0__0__g_character_load_derived]
      _450 = _441.w;  // [sem: _3__36__0__0__g_character_load_derived]
    } else {
      _447 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _448 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _449 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _450 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
    }
    bool __defer_446_466 = false;
    if (!_428) {
      if (_430) {
        if ((((int)((uint)((_449 * 255.0f) + 0.5f))) & 224) == 0) {
          _493 = 51;
          _494 = _322;
          _495 = 0.0f;
          _496 = 0.0f;
          _497 = 0.0f;
          _498 = 0.0f;
        } else {
          __defer_446_466 = true;
        }
      } else {
        if (_434) {
          if ((((int)((uint)((_449 * 255.0f) + 0.5f))) & 127) == 0) {
            _493 = 51;
            _494 = _322;
            _495 = 0.0f;
            _496 = 0.0f;
            _497 = 0.0f;
            _498 = 0.0f;
          } else {
            _493 = 54;
            _494 = _322;
            _495 = 0.0f;
            _496 = 0.0f;
            _497 = 0.0f;
            _498 = 0.0f;
          }
        } else {
          _493 = _118;
          _494 = _322;
          _495 = 0.0f;
          _496 = 0.0f;
          _497 = 0.0f;
          _498 = 0.0f;
        }
      }
    } else {
      __defer_446_466 = true;
    }
    if (__defer_446_466) {
      _469 = (uint)((_449 * 255.0f) + 0.5f);
      _471 = ((uint)((uint)(_469)) >> 5) & 7;
      if (!(_471 == 0)) {
        _478 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_471) + (int)(1)))];
        _479 = _478.x;
        _480 = _478.y;
        _484 = min((1.0f - _480), _479);
        _485 = (((float)((uint)((uint)(_469 & 31)))) * 0.032258064f);
        _486 = _480;
        _487 = _479;
      } else {
        _484 = 0.0f;
        _485 = 0.0f;
        _486 = 0.0f;
        _487 = 0.0f;
      }
      _489 = _effectiveMetallicForVelvet;
      _493 = _118;
      _494 = (half)(half(_489 * _487));
      _495 = _484;
      _496 = _485;
      _497 = _486;
      _498 = _487;
    }
    _500 = ((_493 & 126) == 66);
    _501 = (_493 == 52);
    _502 = or(_501, _500);
    bool __defer_492_568 = false;
    bool __defer_492_562 = false;
    bool __defer_492_535 = false;
    bool __defer_492_525 = false;
    if (_502) {
      _505 = _frameNumber.x;
      _508 = (float)((uint)((uint)(((int)((uint)((uint)(_505)) * (uint)(73))) & 127)));
      _511 = float(_494);
      bool __defer_503_524 = false;
      if (or(_501, (_493 == 67))) {
        if (!(_511 > (frac(frac(dot(float2(((_508 * 32.665f) + _103), ((_508 * 11.815f) + _104)), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 0.2f))) {
          if (_501) {
            _536 = 1.0f;
            __defer_492_535 = true;
          } else {
            __defer_503_524 = true;
          }
        } else {
          _937 = _511;
          _938 = 0.0h;
          _939 = _374;
          _940 = _375;
          _941 = _376;
          _942 = 51;
          _943 = 0.0f;
          _944 = 0.0f;
          _945 = 0.0f;
        }
      } else {
        __defer_503_524 = true;
      }
      if (__defer_503_524) {
        if (_500) {
          _563 = _511;
          _564 = 0.0h;
          _565 = ((_447 * 2.0f) + -1.0f);
          _566 = ((_448 * 2.0f) + -1.0f);
          _567 = ((_449 * 2.0f) + -1.0f);
          __defer_492_562 = true;
        } else {
          _526 = 0.0h;
          _527 = _511;
          __defer_492_525 = true;
        }
      }
    } else {
      _526 = _494;
      _527 = 0.0f;
      __defer_492_525 = true;
    }
    if (__defer_492_525) {
      if (_501) {
        _536 = _527;
        __defer_492_535 = true;
      } else {
        _563 = _527;
        _564 = _526;
        _565 = _374;
        _566 = _375;
        _567 = _376;
        __defer_492_562 = true;
      }
    }
    if (__defer_492_535) {
      _539 = (_447 * 2.0f) + -1.0f;
      _540 = (_448 * 2.0f) + -1.0f;
      _542 = 1.0f - abs(_539);
      _543 = abs(_540);
      _544 = _542 - _543;
      if (!(_544 >= 0.0f)) {
        _555 = ((1.0f - _543) * select((_539 >= 0.0f), 1.0f, -1.0f));
        _556 = (_542 * select((_540 >= 0.0f), 1.0f, -1.0f));
      } else {
        _555 = _539;
        _556 = _540;
      }
      _558 = rsqrt(dot(float3(_555, _556, _544), float3(_555, _556, _544)));  // [sem: invLength]
      _569 = _536;
      _570 = 0.0h;
      _571 = (_558 * _555);
      _572 = (_558 * _556);
      _573 = (_558 * _544);
      __defer_492_568 = true;
    }
    if (__defer_492_562) {
      if (_502) {
        _569 = _563;
        _570 = _564;
        _571 = _565;
        _572 = _566;
        _573 = _567;
        __defer_492_568 = true;
      } else {
        _937 = _563;
        _938 = _564;
        _939 = _565;
        _940 = _566;
        _941 = _567;
        _942 = _493;
        _943 = 0.0f;
        _944 = 0.0f;
        _945 = 0.0f;
      }
    }
    if (__defer_492_568) {
      _575 = _renderParams.z;
      if (!or((_575 > 0.0f), _333)) {
        _582 = (half)(saturate((half)(_278 + 0.15002441h)));
      } else {
        _582 = _278;
      }
      _583 = float(_582);
      _584 = float(_305);
      _585 = float(_306);
      _586 = float(_307);
      _587 = -0.0f - _422;
      _588 = -0.0f - _423;
      _589 = -0.0f - _424;
      _591 = _bevelParams.y;
      if (_501) {
        _595 = _globalLightParams.z;
        _599 = _globalLightParams.w;
        _604 = (((asfloat(_595) * _583) + _591) + (asfloat(_599) * float(_277)));
      } else {
        _604 = _591;
      }
      _605 = dot(float3(_571, _572, _573), float3(_587, _588, _589));
      _609 = _587 - (_605 * _571);
      _610 = _588 - (_605 * _572);
      _611 = _589 - (_605 * _573);
      _612 = dot(float3(_609, _610, _611), float3(_609, _610, _611));
      _616 = rsqrt((_612 * _612) + 0.0001f) * _612;
      _622 = _debugNormal.y;
      _624 = _583 * _583;
      _626 = _variableRateShadingParams.z;
      _628 = saturate(_626 * _624);  // [sem: expr_sat]
      _629 = _variableRateShadingParams.w;
      _631 = saturate(_629 * _624);  // [sem: expr_sat]
      _632 = log2(_584);
      _633 = log2(_585);
      _634 = log2(_586);
      _638 = _605 * 2.0f;
      _639 = _638 - _604;
      _650 = (1.3870968f - (_616 * 0.516129f)) * sqrt(saturate((_616 * 0.5f) + 0.5f));
      _655 = 1.0f - sqrt(saturate(1.0f - (_650 * _650)));
      _656 = _655 * _655;
      _660 = 0.9534794f - ((_656 * _656) * (_655 * 0.9534794f));
      _661 = _650 * 0.6451613f;
      _665 = sqrt(1.0f - (_661 * _661)) * 0.5f;
      _677 = ((_660 * _660) * (exp2((((_639 * _639) * -0.5f) / (_628 * _628)) * 1.442695f) / (_628 * 2.5066283f))) * exp2(-5.741926f - (_616 * 5.265837f));
      _681 = _638 - (_622 * _604);
      _703 = ((exp2((((_681 * _681) * -0.5f) / (_631 * _631)) * 1.442695f) / (_631 * 2.5066283f)) * 0.06511277f) * exp2((_616 * 24.525816f) + -24.208424f);
      _713 = min(0.0f, (-0.0f - ((_677 * exp2(_665 * _632)) + (_703 * exp2(log2(exp2(_632)) * 0.8f)))));
      _714 = min(0.0f, (-0.0f - ((_677 * exp2(_665 * _633)) + (_703 * exp2(log2(exp2(_633)) * 0.8f)))));
      _715 = min(0.0f, (-0.0f - ((_677 * exp2(_665 * _634)) + (_703 * exp2(log2(exp2(_634)) * 0.8f)))));
      _724 = saturate(abs(dot(float3(_587, _588, _589), float3(_571, _572, _573))));  // [sem: expr_sat]
      _733 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_724, _583, saturate(sqrt(exp2(_632 * 1.5f)))), 0.0f);
      _736 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_724, _583, saturate(sqrt(exp2(_633 * 1.5f)))), 0.0f);
      _739 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_724, _583, saturate(sqrt(exp2(_634 * 1.5f)))), 0.0f);
      _744 = min(0.99f, _733.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _745 = min(0.99f, _736.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _746 = min(0.99f, _739.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _747 = min(0.99f, _733.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _748 = min(0.99f, _736.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _749 = min(0.99f, _739.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _750 = _744 * _744;
      _751 = _745 * _745;
      _752 = _746 * _746;
      _753 = _747 * _747;
      _754 = _748 * _748;
      _755 = _749 * _749;
      _756 = _753 * _747;
      _757 = _754 * _748;
      _758 = _755 * _749;
      _759 = 1.0f - _750;
      _760 = 1.0f - _751;
      _761 = 1.0f - _752;
      _771 = _759 * _759;
      _772 = _760 * _760;
      _773 = _761 * _761;
      _774 = _771 * _759;
      _775 = _772 * _760;
      _776 = _773 * _761;
      _784 = min(max(_583, 0.18f), 0.6f);
      _785 = _784 * _784;
      _786 = _785 * 0.25f;
      _787 = _785 * 4.0f;
      _789 = (_745 + _744) + _746;
      _790 = _744 / _789;
      _791 = _745 / _789;
      _792 = _746 / _789;
      _793 = dot(float3(_785, _786, _787), float3(_790, _791, _792));
      _794 = _793 * _793;
      _795 = asin(min(max(_605, -1.0f), 1.0f));
      _796 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_790, _791, _792));
      _806 = _796 * _796;
      _829 = (_748 + _747) + _749;
      _833 = dot(float3(_785, _786, _787), float3((_747 / _829), (_748 / _829), (_749 / _829)));
      _837 = sqrt((_833 * _833) + (_794 * 2.0f));
      _855 = (_833 * 3.0f) + (_793 * 2.0f);
      _862 = (((_756 + _747) * ((_750 * 0.7f) + 1.0f)) * _837) / ((_855 * _756) + _747);
      _863 = (((_757 + _748) * ((_751 * 0.7f) + 1.0f)) * _837) / ((_855 * _757) + _748);
      _864 = (((_758 + _749) * ((_752 * 0.7f) + 1.0f)) * _837) / ((_855 * _758) + _749);
      _873 = _795 - (((_806 * (((_750 * 4.0f) * _753) + (_771 * 2.0f))) * (1.0f - ((_753 * 2.0f) / _771))) / _774);
      _880 = _795 - (((_806 * (((_751 * 4.0f) * _754) + (_772 * 2.0f))) * (1.0f - ((_754 * 2.0f) / _772))) / _775);
      _887 = _795 - (((_806 * (((_752 * 4.0f) * _755) + (_773 * 2.0f))) * (1.0f - ((_755 * 2.0f) / _773))) / _776);
      _915 = exp2((((_795 * _795) * -0.5f) / _794) * 1.442695f) * 0.7f;
      _916 = ((((((_756 * _750) / _774) + ((_747 * _750) / _759)) * 4.3982296f) * exp2((((_873 * _873) * -0.5f) / ((_862 * _862) + _794)) * 1.442695f)) + ((((_733.x + _713) * 0.25f) - _713) * 6.2831855f)) * _915;
      _917 = ((((((_757 * _751) / _775) + ((_748 * _751) / _760)) * 4.3982296f) * exp2((((_880 * _880) * -0.5f) / ((_863 * _863) + _794)) * 1.442695f)) + ((((_736.x + _714) * 0.25f) - _714) * 6.2831855f)) * _915;
      _918 = ((((((_758 * _752) / _776) + ((_749 * _752) / _761)) * 4.3982296f) * exp2((((_887 * _887) * -0.5f) / ((_864 * _864) + _794)) * 1.442695f)) + ((((_739.x + _715) * 0.25f) - _715) * 6.2831855f)) * _915;
      if (!(_493 == 67)) {
        _923 = max(0.1f, _569);
      } else {
        _923 = 1.0f;
      }
      _937 = _569;
      _938 = _570;
      _939 = _571;
      _940 = _572;
      _941 = _573;
      _942 = _493;
      _943 = max(0.01f, ((_923 * (_584 - _916)) + _916));
      _944 = max(0.01f, ((_923 * (_585 - _917)) + _917));
      _945 = max(0.01f, ((_923 * (_586 - _918)) + _918));
    }
    _952 = -0.0f - min(0.0f, (-0.0f - _347));
    _953 = -0.0f - min(0.0f, (-0.0f - _348));
    _954 = -0.0f - min(0.0f, (-0.0f - _349));
    _956 = __3__36__0__0__g_sceneAO.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    bool __defer_936_968 = false;
    if (!(_942 == 96)) {
      _961 = (_942 == 108);
      if ((uint)_942 > (uint)11) {
        _966 = ((uint)_942 < (uint)19);
        if (!((uint)_942 < (uint)20)) {
          _969 = _966;
          _970 = _961;
          __defer_936_968 = true;
        } else {
          _973 = _966;
          _974 = _961;
          _975 = true;
        }
      } else {
        if (!((uint)_942 > (uint)10)) {
          _969 = false;
          _970 = _961;
          __defer_936_968 = true;
        } else {
          _973 = false;
          _974 = _961;
          _975 = true;
        }
      }
    } else {
      _969 = false;
      _970 = true;
      __defer_936_968 = true;
    }
    if (__defer_936_968) {
      _973 = _969;
      _974 = _970;
      _975 = (_942 == 107);
    }
    _980 = (_942 == 65);
    _981 = or(_980, or(_973, or(_974, _975)));
    _984 = select(_981, float(_938), 0.0f);
    _986 = ((uint)(_942 & 24) > (uint)23);
    if (_986) {
      _988 = (_942 == 29);
      if (_988) {
        _993 = float(saturate(_278));
      } else {
        _993 = 0.0f;
      }
      _995 = (uint)((half)(_277 * 255.0h));
      if (_186) {
        _1004 = select(((_995 & 128) != 0), 1.0f, 0.0f);
        _1005 = (((float)((uint)((uint)(_995 & 127)))) * 0.007874016f);
      } else {
        _1004 = 0.0f;
        _1005 = 0.0f;
      }
      _1006 = half(_1005);
      _1010 = (_1006 > 0.99902344h);
      _1015 = _1006;
      _1016 = (half)(select(or((_942 == 24), _988), 0.010002136f, _278));
      _1017 = (half)(select(_1010, 1.0f, _305));
      _1018 = (half)(select(_1010, 1.0f, _306));
      _1019 = (half)(select(_1010, 1.0f, _307));
      _1020 = _1004;
      _1021 = _993;
    } else {
      _1015 = (half)(select(_981, 0.0f, _938));
      _1016 = _278;
      _1017 = _305;
      _1018 = _306;
      _1019 = _307;
      _1020 = 0.0f;
      _1021 = 0.0f;
    }
    // RenoDX: >>> [Patch: FoliageColorCorrect] [Version: 1.16.00]
    // Description: Applies RenoDX foliage color shaping to foliage stencil materials (stencil ids
    //              12..18) right after the shader has resolved the direct-diffuse base color for the
    //              pixel. Vanilla foliage albedo reads flat and yellow-green under strong sun, so the
    //              helper re-balances hue and saturation. The shadow-map visibility term from
    //              g_sceneShadowColor is passed in so foliage that is shadowed is not pushed through
    //              the fully sunlit shaping curve, which would otherwise make shaded leaves glow.
    //              Gated by FOLIAGE_COLOR_CORRECT; at 0 the block does not execute.
    if (FOLIAGE_COLOR_CORRECT > 0.0f && ((uint)(_118 - 12) < 7u)) {
      float3 _rndx_fcBaseColor = float3(float(_1017), float(_1018), float(_1019));
      half4 _rndx_fcShadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_100, _102, 0));
      float _rndx_fcShadowVis = saturate(dot(float3(_rndx_fcShadow.xyz), float3(0.2126f, 0.7152f, 0.0722f)));
      float3 _rndx_fcCorrected = FoliageColorCorrect(_rndx_fcBaseColor, _sunDirection.xyz, _rndx_fcShadowVis, float3(1.0f, 1.0f, 1.0f));
      float3 _rndx_fscColor = FoliageSelectiveColor(_rndx_fcCorrected);
      _1017 = half(_rndx_fscColor.x);
      _1018 = half(_rndx_fscColor.y);
      _1019 = half(_rndx_fscColor.z);
    }
    // RenoDX: <<< [Patch: FoliageColorCorrect]
    _1022 = _942 & -2;
    _1023 = (_1022 == 66);
    _1024 = (_942 == 52);
    _1025 = or(_1024, _1023);
    _1026 = -0.0f - _422;
    _1027 = -0.0f - _423;
    _1028 = -0.0f - _424;
    _1029 = dot(float3(_1026, _1027, _1028), float3(_374, _375, _376));
    if (_1025) {
      _1033 = abs(_1029);
    } else {
      _1033 = _1029;
    }
    _1034 = saturate(_1033);  // [sem: _1033_sat]
    _1035 = _116.x & 128;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _1036 = (_1035 == 0);
    if (_1036) {
      bool __defer_1037_1053 = false;
      if ((uint)_118 > (uint)50) {
        if (!or(((_116.x & 125) == 105), ((uint)_118 < (uint)68))) {
          __defer_1037_1053 = true;
        } else {
          _1056 = true;
        }
      } else {
        if ((uint)_118 > (uint)10) {
          if ((uint)_118 < (uint)20) {
            if (_208 == 14) {
              __defer_1037_1053 = true;
            } else {
              _1056 = true;
            }
          } else {
            if (!((_116.x & 125) == 105)) {
              __defer_1037_1053 = true;
            } else {
              _1056 = true;
            }
          }
        } else {
          __defer_1037_1053 = true;
        }
      }
      if (__defer_1037_1053) {
        _1056 = (_118 == 98);
      }
    } else {
      _1056 = true;
    }
    [branch]
    if (_986) {
      _1065 = (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(_100, _102, 0)))).x) & 16777215)))) * 5.960465e-08f);
    } else {
      _1065 = _113.x;
    }
    _1067 = _projToPrevProj[0].x;
    _1068 = _projToPrevProj[1].x;
    _1069 = _projToPrevProj[3].x;
    _1071 = _projToPrevProj[0].y;
    _1072 = _projToPrevProj[1].y;
    _1073 = _projToPrevProj[3].y;
    _1075 = _projToPrevProj[0].z;
    _1076 = _projToPrevProj[1].z;
    _1077 = _projToPrevProj[3].z;
    _1079 = _projToPrevProj[0].w;
    _1080 = _projToPrevProj[1].w;
    _1081 = _projToPrevProj[3].w;
    _1093 = mad(_1077, _1065, mad(_1073, _380, (_1069 * _378))) + _1081;
    if (_1056) {
      _1100 = __3__36__0__0__g_velocity.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1106 = (_1100.x * 2.0f);
      _1107 = (_1100.y * 2.0f);
    } else {
      _1106 = (((mad(_1075, _1065, mad(_1071, _380, (_1067 * _378))) + _1079) / _1093) - _378);
      _1107 = (((mad(_1076, _1065, mad(_1072, _380, (_1068 * _378))) + _1080) / _1093) - _380);
    }
    _1109 = _nearFarProj.x;
    _1111 = _1109 / max(1e-07f, _1065);
    _1114 = (_1106 * 0.5f) + _110;
    _1115 = _111 - (_1107 * 0.5f);
    _1123 = select(or(or((_1114 < 0.0f), (_1114 > 1.0f)), or((_1115 < 0.0f), (_1115 > 1.0f))), 1.0f, 0.0f);
    _1125 = _bufferSizeAndInvSize.x;
    _1126 = _bufferSizeAndInvSize.y;
    _1129 = (_1125 * _1114) + -0.5f;
    _1130 = (_1126 * _1115) + -0.5f;
    _1133 = (int)(floor(_1129));
    _1134 = (int)(floor(_1130));
    _1135 = (float)((int)(_1133));
    _1136 = (float)((int)(_1134));
    _1139 = _bufferSizeAndInvSize.z;
    _1140 = _bufferSizeAndInvSize.w;
    _1141 = (_1135 + 0.5f) * _1139;
    _1142 = (_1136 + 0.5f) * _1140;
    _1145 = __3__36__0__0__g_depthOpaquePrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1141, _1142));  // [sem: _3__36__0__0__g_depthOpaquePrev_gather]
    _1168 = mad(((uint)((uint)(_1145.w)) >> 24), 16777216, mad(((uint)((uint)(_1145.z)) >> 24), 65536, mad(((uint)((uint)(_1145.y)) >> 24), 256, ((uint)((uint)(_1145.x)) >> 24))));
    if (_1036) {
      bool __defer_1169_1187 = false;
      if ((uint)_118 > (uint)50) {
        if (!or((_118 == 98), or(((_116.x & 125) == 105), ((uint)_118 < (uint)68)))) {
          __defer_1169_1187 = true;
        } else {
          _1198 = 0.0f;
        }
      } else {
        if ((uint)_118 > (uint)10) {
          if ((uint)_118 < (uint)20) {
            if (_208 == 14) {
              __defer_1169_1187 = true;
            } else {
              _1198 = 0.0f;
            }
          } else {
            if (!((_116.x & 125) == 105)) {
              __defer_1169_1187 = true;
            } else {
              _1198 = 0.0f;
            }
          }
        } else {
          __defer_1169_1187 = true;
        }
      }
      if (__defer_1169_1187) {
        _1189 = _diffViewPosAccurate.x;
        _1190 = _diffViewPosAccurate.y;
        _1191 = _diffViewPosAccurate.z;
        _1193 = _viewDir.x;
        _1194 = _viewDir.y;
        _1195 = _viewDir.z;
        _1198 = dot(float3(_1193, _1194, _1195), float3(_1189, _1190, _1191));
      }
    } else {
      _1198 = 0.0f;
    }
    _1204 = _screenPercentage.x;
    _1205 = _screenPercentage.y;
    _1206 = _1204 * 2.0f;
    _1207 = _1206 * abs(_110 + -0.5f);
    _1208 = _1205 * 2.0f;
    _1209 = _1208 * abs(_111 + -0.5f);
    _1213 = sqrt(dot(float2(_1207, _1209), float2(_1207, _1209)) + 1.0f) * _1111;
    _1230 = _1206 * abs(_1114 + -0.5f);
    _1231 = _1208 * abs(_1115 + -0.5f);
    _1234 = sqrt(dot(float2(_1230, _1231), float2(_1230, _1231)) + 1.0f);
    _1249 = or(_365, ((uint)((int)(_942) + (int)(-97)) < (uint)2));
    _1251 = _1111 * _1111;
    _1253 = (_1251 * select(_1249, 0.5f, 0.2f)) + 1.0f;
    _1257 = ((uint)((int)(_942) + (int)(-51)) < (uint)17);
    if (_1257) {
      _1260 = _diffViewPosAccurate.x;
      _1261 = _diffViewPosAccurate.y;
      _1262 = _diffViewPosAccurate.z;
      _1276 = (1000.0f - (saturate((float)((bool)((sqrt(((_1260 * _1260) + (_1261 * _1261)) + (_1262 * _1262)) * 50.0f) > 1.0f))) * 875.0f));
    } else {
      _1276 = 50.0f;
    }
    _1282 = _temporalReprojectionParams.y;
    _1284 = select(_1257, 0.0f, ((max(0.0f, (_1111 + -1.0f)) * 0.1f) * _1282));
    _1289 = max(0.0f, (abs(_1213 - (_1234 * ((_1109 / max(1e-07f, (((float)((uint)((uint)(_1145.x & 16777215)))) * 5.960465e-08f))) - _1198))) - _1284));
    _1290 = max(0.0f, (abs(_1213 - (_1234 * ((_1109 / max(1e-07f, (((float)((uint)((uint)(_1145.y & 16777215)))) * 5.960465e-08f))) - _1198))) - _1284));
    _1291 = max(0.0f, (abs(_1213 - (_1234 * ((_1109 / max(1e-07f, (((float)((uint)((uint)(_1145.z & 16777215)))) * 5.960465e-08f))) - _1198))) - _1284));
    _1292 = max(0.0f, (abs(_1213 - (_1234 * ((_1109 / max(1e-07f, (((float)((uint)((uint)(_1145.w & 16777215)))) * 5.960465e-08f))) - _1198))) - _1284));
    _1293 = _1289 * _1289;
    _1294 = _1290 * _1290;
    _1295 = _1291 * _1291;
    _1296 = _1292 * _1292;
    _1298 = (-1.442695f / ((_1251 * 0.1f) + 1.0f)) * select(_1249, 0.2f, _1276);
    _1311 = select((_1293 > _1253), 0.0f, exp2(_1293 * _1298));
    _1312 = select((_1294 > _1253), 0.0f, exp2(_1294 * _1298));
    _1313 = select((_1295 > _1253), 0.0f, exp2(_1295 * _1298));
    _1314 = select((_1296 > _1253), 0.0f, exp2(_1296 * _1298));
    if (!_986) {
      _1316 = _1168 & 127;
      _1317 = _1168 & 32512;
      _1318 = _1168 & 8323072;
      _1319 = _1168 & 2130706432;
      _1341 = ((uint)((int)(_1316) + (int)(-51)) < (uint)17);
      _1343 = ((uint)((uint)(_1168)) >> 8) & 127;
      _1345 = ((uint)((int)(_1343) + (int)(-51)) < (uint)17);
      _1347 = ((uint)((uint)(_1168)) >> 16) & 127;
      _1349 = ((uint)((int)(_1347) + (int)(-51)) < (uint)17);
      _1351 = ((uint)((uint)(_1168)) >> 24) & 127;
      _1353 = ((uint)((int)(_1351) + (int)(-51)) < (uint)17);
      _1366 = ((uint)((int)(_118) + (int)(-51)) < (uint)17);
      _1368 = or((_1035 != 0), _1366);
      _1377 = (_942 == 6);
      _1399 = ((uint)((int)(_942) + (int)(-105)) < (uint)3);
      _1457 = (_1311 * ((float)((bool)(and(or(_427, and((_1316 != 52), ((_1168 & 126) != 66))), (!or((_1368 ^ or(((_1168 & 128) != 0), _1341)), or((_1377 ^ (_1316 == 6)), or((_1366 ^ _1341), (_1399 ^ or((_1316 == 107), ((uint)((int)(_1316) + (int)(-105)) < (uint)2))))))))))));
      _1458 = (_1312 * ((float)((bool)(and(or(_427, and((_1317 != 13312), ((_1168 & 32256) != 16896))), (!or((_1368 ^ or(((_1168 & 32768) != 0), _1345)), or((_1377 ^ (_1317 == 1536)), or((_1366 ^ _1345), (_1399 ^ or(((_1168 & 32000) == 26880), (_1317 == 27136))))))))))));
      _1459 = (_1313 * ((float)((bool)(and(or(_427, and((_1318 != 3407872), ((_1168 & 8257536) != 4325376))), (!or((_1368 ^ or(((_1168 & 8388608) != 0), _1349)), or((_1377 ^ (_1318 == 393216)), or((_1366 ^ _1349), (_1399 ^ or(((_1168 & 8192000) == 6881280), (_1318 == 6946816))))))))))));
      _1460 = (_1314 * ((float)((bool)(and(or(_427, and((_1319 != 872415232), ((_1168 & 2113929216) != 1107296256))), (!or((_1368 ^ or(((int)_1168 < (int)0), _1353)), or((_1377 ^ (_1319 == 100663296)), or((_1366 ^ _1353), (_1399 ^ or(((_1168 & 2097152000) == 1761607680), (_1319 == 1778384896))))))))))));
      _1461 = ((int)(uint)((int)(or(or((_1319 == 671088640), ((uint)((int)(_1351) + (int)(-12)) < (uint)9)), or(or((_1318 == 2621440), ((uint)((int)(_1347) + (int)(-12)) < (uint)9)), or(or((_1316 == 40), ((uint)((int)(_1316) + (int)(-12)) < (uint)9)), or((_1317 == 10240), ((uint)((int)(_1343) + (int)(-12)) < (uint)9))))))));
    } else {
      _1457 = _1311;
      _1458 = _1312;
      _1459 = _1313;
      _1460 = _1314;
      _1461 = 0;
    }
    _1463 = __3__36__0__0__g_sceneNormalPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1141, _1142));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather]
    _1482 = min(1.0f, ((((float)((uint)((uint)(_1463.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1483 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1463.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1484 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1463.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1486 = rsqrt(dot(float3(_1482, _1483, _1484), float3(_1482, _1483, _1484)));  // [sem: invLength]
    _1491 = saturate(dot(float3(_374, _375, _376), float3((_1486 * _1482), (_1486 * _1483), (_1486 * _1484))));  // [sem: expr_sat]
    _1506 = min(1.0f, ((((float)((uint)((uint)(_1463.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1507 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1463.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1508 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1463.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1510 = rsqrt(dot(float3(_1506, _1507, _1508), float3(_1506, _1507, _1508)));  // [sem: invLength]
    _1515 = saturate(dot(float3(_374, _375, _376), float3((_1510 * _1506), (_1510 * _1507), (_1510 * _1508))));  // [sem: expr_sat]
    _1530 = min(1.0f, ((((float)((uint)((uint)(_1463.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1531 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1463.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1532 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1463.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1534 = rsqrt(dot(float3(_1530, _1531, _1532), float3(_1530, _1531, _1532)));  // [sem: invLength]
    _1539 = saturate(dot(float3(_374, _375, _376), float3((_1534 * _1530), (_1534 * _1531), (_1534 * _1532))));  // [sem: expr_sat]
    _1554 = min(1.0f, ((((float)((uint)((uint)(_1463.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1555 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1463.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1556 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1463.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _1558 = rsqrt(dot(float3(_1554, _1555, _1556), float3(_1554, _1555, _1556)));  // [sem: invLength]
    _1563 = saturate(dot(float3(_374, _375, _376), float3((_1558 * _1554), (_1558 * _1555), (_1558 * _1556))));  // [sem: expr_sat]
    _1566 = select(or(_1024, or(_1023, _1249)), 0.01f, 1.0f);
    _1583 = _1129 - _1135;
    _1584 = _1130 - _1136;
    _1585 = 1.0f - _1583;
    _1586 = 1.0f - _1584;
    _1591 = (_1585 * _1584) * _1457;
    _1593 = (_1584 * _1583) * _1458;
    _1595 = (_1586 * _1583) * _1459;
    _1597 = (_1586 * _1585) * _1460;
    _1599 = saturate(select(_986, 1.0f, (pow(_1539, _1566))) * _1591);  // [sem: expr_sat]
    _1600 = saturate(select(_986, 1.0f, (pow(_1563, _1566))) * _1593);  // [sem: expr_sat]
    _1601 = saturate(select(_986, 1.0f, (pow(_1515, _1566))) * _1595);  // [sem: expr_sat]
    _1602 = saturate(select(_986, 1.0f, (pow(_1491, _1566))) * _1597);  // [sem: expr_sat]
    _1605 = asint(__3__37__0__0__g_structureCounterBuffer.Load(8));
    _1606 = WaveReadLaneFirst(_1605);
    [branch]
    if (!(_1606 == 0)) {
      _1614 = (((uint)(__3__36__0__0__g_tiledManyLightsMasks.Load(int3(((int)(_100) >> 5), ((int)(_102) >> 5), 0)))).x) & 4;
      _1616 = (uint)((uint)(_1614)) >> 2;
      if (!(_1614 == 0)) {
        _1624 = max((saturate(dot(float3(_952, _953, _954), float3(0.212671f, 0.71516f, 0.072169f)) * 0.01f) * 0.875f), _1123);
        _1625 = _1616;
      } else {
        _1624 = _1123;
        _1625 = _1616;
      }
    } else {
      _1624 = _1123;
      _1625 = 0;
    }
    _1627 = _temporalReprojectionParams.w;
    _1629 = _environmentLightingHistory[1].w;
    _1632 = _renderParams.y;
    _1635 = saturate(max(_1624, ((_1629 + _1627) + _1632)));  // [sem: expr_sat]
    _1636 = (uint)((uint)(_1134)) + (uint)(1);
    _1638 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1133, _1636, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1643 = (uint)((uint)(_1133)) + (uint)(1);
    _1644 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1643, _1636, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1649 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1643, _1134, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1654 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1133, _1134, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _1659 = dot(float4(_1599, _1600, _1601, _1602), float4(1.0f, 1.0f, 1.0f, 1.0f));
    _1668 = saturate(dot(float4(_1599, _1600, _1601, _1602), float4(float(_1638.w), float(_1644.w), float(_1649.w), float(_1654.w))) * (1.0f / max(1.0f, _1659)));
    _1673 = sqrt((_1107 * _1107) + (_1106 * _1106)) * 50.0f;
    if (_1257) {
      _1682 = saturate(1.0f - _1673);  // [sem: expr_sat]
    } else {
      _1682 = (1.0f - (saturate(_1673) * 0.5f));  // [sem: expr_sat]
    }
    _1684 = _bufferSizeAndInvSize.w;
    _1686 = max(1.0f, (_1684 * 2160.0f));
    _1687 = (_942 == 24);
    _1688 = select(_1687, 1.0f, _1668);
    _1691 = __3__36__0__0__g_manyLightsMoments.SampleLevel(__3__40__0__0__g_sampler, float2(_110, _111), 0.0f);  // [sem: _3__36__0__0__g_manyLightsMoments_sampleLod]
    _1696 = saturate(_1691.w);  // [sem: expr_sat]
    _1698 = 1.0f / max(1e-06f, _1659);
    _1700 = _1698 * _1599;
    _1701 = _1698 * _1600;
    _1702 = _1698 * _1601;
    _1703 = _1698 * _1602;
    if (!((_1698 * _1659) == 0.0f)) {
      _1716 = _renderParams.z;
      _1721 = saturate(saturate(max(_1635, (1.0f / ((min(31.0f, ((_1682 * 15.0f) * _1686)) * saturate((_1688 * _1688) * 4.0f)) + 1.0f))) + _1716));
    } else {
      _1721 = 1.0f;  // [sem: expr_sat]
    }
    _1762 = _exposure4.x;
    _1763 = 1.0f / _1762;
    _1764 = _exposure4.y;
    _1780 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1703 * float(_1654.x)) + ((_1702 * float(_1649.x)) + ((_1700 * float(_1638.x)) + (_1701 * float(_1644.x))))))) * _1764)))));
    _1781 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1703 * float(_1654.y)) + ((_1702 * float(_1649.y)) + ((_1700 * float(_1638.y)) + (_1701 * float(_1644.y))))))) * _1764)))));
    _1782 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_1703 * float(_1654.z)) + ((_1702 * float(_1649.z)) + ((_1700 * float(_1638.z)) + (_1701 * float(_1644.z))))))) * _1764)))));
    bool __defer_1720_1812 = false;
    bool __defer_1720_1807 = false;
    if (_1632 == 0.0f) {
      if (_1023) {
        _1813 = _1780;
        _1814 = _1781;
        _1815 = _1782;
        _1816 = _1721;
        __defer_1720_1812 = true;
      } else {
        if (!_1024) {
          _1787 = dot(float3(_1780, _1781, _1782), float3(0.212671f, 0.71516f, 0.072169f));
          _1803 = ((min(_1787, _1691.y) / max(1e-06f, _1787)) * _1696) + saturate(1.0f - _1696);
          _1808 = saturate(((_1696 * 0.5f) * saturate(((_1691.x - _1787) * 2.0f) / max(1e-06f, _1691.x))) + _1721);  // [sem: expr_sat]
          _1809 = (_1803 * _1780);
          _1810 = (_1803 * _1781);
          _1811 = (_1803 * _1782);
        } else {
          _1808 = _1721;  // [sem: expr_sat]
          _1809 = _1780;
          _1810 = _1781;
          _1811 = _1782;
        }
        __defer_1720_1807 = true;
      }
    } else {
      _1808 = _1721;  // [sem: expr_sat]
      _1809 = _1780;
      _1810 = _1781;
      _1811 = _1782;
      __defer_1720_1807 = true;
    }
    if (__defer_1720_1807) {
      if (!_1687) {
        _1813 = _1809;
        _1814 = _1810;
        _1815 = _1811;
        _1816 = _1808;
        __defer_1720_1812 = true;
      } else {
        _1820 = _1809;
        _1821 = _1810;
        _1822 = _1811;
        _1823 = _1808;
        _1824 = 0.0f;  // [sem: expr_sat]
      }
    }
    if (__defer_1720_1812) {
      _1820 = _1813;
      _1821 = _1814;
      _1822 = _1815;
      _1823 = _1816;
      _1824 = saturate(_1668 + 0.0625f);  // [sem: expr_sat]
    }
    _1831 = (_1823 * (_952 - _1820)) + _1820;
    _1832 = (_1823 * (_953 - _1821)) + _1821;
    _1833 = (_1823 * (_954 - _1822)) + _1822;
    __3__38__0__1__g_diffuseResultUAV[int2(_100, _102)] = float4((half)(half(_1831)), (half)(half(_1832)), (half)(half(_1833)), (half)(half(_1824)));
    _1841 = float(_1017);
    _1842 = float(_1018);
    _1843 = float(_1019);
    if ((_942 & -5) == 51) {
      _1850 = saturate(((_1842 + _1841) + _1843) * 1.2f);  // [sem: expr_sat]
    } else {
      _1850 = 1.0f;  // [sem: expr_sat]
    }
    _1851 = float(_1015);
    _1857 = (0.7f / min(max(max(max(_1841, _1842), _1843), 0.01f), 0.7f)) * _1850;
    _1867 = (((_1857 * _1841) + -0.04f) * _1851) + 0.04f;
    _1868 = (((_1857 * _1842) + -0.04f) * _1851) + 0.04f;
    _1869 = (((_1857 * _1843) + -0.04f) * _1851) + 0.04f;
    _1871 = select(_986, 1.0f, float(_956.y));
    if (!_986) {
      _1876 = (half)(saturate((half)(1.0h - (half)(_956.x))));  // [sem: _3__36__0__0__g_sceneAO_load_derived]
    } else {
      _1876 = 1.0h;  // [sem: _3__36__0__0__g_sceneAO_load_derived]
    }
    _1877 = float(_1876);
    _1883 = or((_942 == 98), or((_942 == 108), (_1022 == 96)));
    if (!_1883) {
      bool __branch_chain_1884;
      if ((uint)((int)(_942) + (int)(-105)) < (uint)2) {
        _1891 = _186;
        __branch_chain_1884 = true;
      } else {
        if (!((uint)((int)(_942) + (int)(-11)) < (uint)9)) {
          _1891 = false;
          __branch_chain_1884 = true;
        } else {
          _1934 = 0.0h;
          _1935 = _942;
          _1936 = 0.0f;
          _1937 = 0.0f;
          _1938 = 0.0f;
          __branch_chain_1884 = false;
        }
      }
      if (__branch_chain_1884) {
        _1893 = or((_942 == 107), _1891);
        _1896 = select(_1893, 0.0f, _1015);
        if (or(_1893, (!_980))) {
          bool __defer_1897_1916 = false;
          if (!(_942 == 33)) {
            if (_942 == 53) {
              if (!((((int)((uint)((_449 * 255.0f) + 0.5f))) & 224) == 0)) {
                __defer_1897_1916 = true;
              } else {
                _1934 = _1896;
                _1935 = 51;
                _1936 = 0.0f;
                _1937 = 0.0f;
                _1938 = 0.0f;
              }
            } else {
              if (_942 == 54) {
                _1934 = _1896;
                _1935 = select(((((int)((uint)((_449 * 255.0f) + 0.5f))) & 127) == 0), 51, 54);
                _1936 = 0.0f;
                _1937 = 0.0f;
                _1938 = 0.0f;
              } else {
                _1934 = _1896;
                _1935 = _942;
                _1936 = 0.0f;
                _1937 = 0.0f;
                _1938 = 0.0f;
              }
            }
          } else {
            __defer_1897_1916 = true;
          }
          if (__defer_1897_1916) {
            _1919 = (uint)((_449 * 255.0f) + 0.5f);
            _1921 = ((uint)((uint)(_1919)) >> 5) & 7;
            if (!(_1921 == 0)) {
              _1928 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_1921) + (int)(1)))];
              _1929 = _1928.x;
              _1930 = _1928.y;
              _1934 = _1896;
              _1935 = _942;
              _1936 = min((1.0f - _1930), _1929);
              _1937 = (((float)((uint)((uint)(_1919 & 31)))) * 0.032258064f);
              _1938 = _1929;
            } else {
              _1934 = _1896;
              _1935 = _942;
              _1936 = 0.0f;
              _1937 = 0.0f;
              _1938 = 0.0f;
            }
          }
        } else {
          _1934 = 0.0h;
          _1935 = 65;
          _1936 = 0.0f;
          _1937 = 0.0f;
          _1938 = 0.0f;
        }
      }
    } else {
      _1934 = 0.0h;
      _1935 = _942;
      _1936 = 0.0f;
      _1937 = 0.0f;
      _1938 = 0.0f;
    }
    _1939 = float(_1016);
    _1940 = max(0.1f, _1939);
    _1944 = (_419 * _419) + (_417 * _417);
    _1947 = sqrt(_1944 + (_418 * _418)) * 2.0f;
    [branch]
    if (_1016 < 0.099975586h) {
      _1956 = ((__3__36__0__0__g_specularRayHitDistance.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_110, _111), 0.0f)).x);
    } else {
      _1956 = min(1000.0f, _1947);
    }
    _1959 = _nearFarProj.x;
    _1960 = _1959 / (_1956 + _122);
    _1962 = _projToPrevProj[0].x;
    _1963 = _projToPrevProj[1].x;
    _1964 = _projToPrevProj[3].x;
    _1966 = _projToPrevProj[0].y;
    _1967 = _projToPrevProj[1].y;
    _1968 = _projToPrevProj[3].y;
    _1970 = _projToPrevProj[0].z;
    _1971 = _projToPrevProj[1].z;
    _1972 = _projToPrevProj[3].z;
    _1974 = _projToPrevProj[0].w;
    _1975 = _projToPrevProj[1].w;
    _1976 = _projToPrevProj[3].w;
    _1978 = mad(_1966, _380, (_1962 * _378));
    _1982 = mad(_1967, _380, (_1963 * _378));
    _1986 = mad(_1968, _380, (_1964 * _378));
    _1988 = mad(_1972, _1960, _1986) + _1976;
    _1996 = mad(_1972, _113.x, _1986) + _1976;
    _1997 = (mad(_1970, _113.x, _1978) + _1974) / _1996;
    _1998 = (mad(_1971, _113.x, _1982) + _1975) / _1996;
    _1999 = _1997 - _378;
    _2000 = _1998 - _380;
    _2001 = ((mad(_1970, _1960, _1978) + _1974) / _1988) - _1997;
    _2002 = ((mad(_1971, _1960, _1982) + _1975) / _1988) - _1998;
    _2009 = _renderParams.y;
    _2011 = _1935 & -2;
    _2014 = (_1935 == 29);
    _2016 = select(or(_2014, or((_2011 == 24), (_2009 > 0.0f))), 1.0f, _1871);
    _2017 = _2016 * _351.x;
    _2018 = _2016 * _351.y;
    _2019 = _2016 * _351.z;
    _2020 = float(_1934);
    _2022 = _cavityParams.y;
    _2025 = min(max((_2022 + -1.0f), 0.0f), 2.0f);
    _2051 = saturate(saturate(1.0f - (((_2020 * _122) / max(0.001f, _1034)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_2025 * 0.075f)) + max(0.02f, _1939)) + (saturate(_122 * 0.025f) * 0.1f)) * min(max((_122 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_2020) * 0.75f)));
    if (_1935 == 64) {
      _2060 = ((saturate(_122 * 0.25f) * (_2051 + -0.39990234f)) + 0.39990234f);
    } else {
      _2060 = _2051;
    }
    _2062 = (_2025 * 16.0f) + 16.0f;
    _2068 = select((_2025 > 1.0f), 0.0f, saturate((1.0f / _2062) * (_122 - _2062)));
    if (_1935 == 105) {
      _2079 = 1.0f;
      _2083 = select((_1935 == 65), 0.0f, _2079);
    } else {
      if (!((uint)(_1935 & 24) > (uint)23)) {
        _2079 = select((_1935 == 107), 1.0f, ((_2068 + _2060) - (_2068 * _2060)));
        _2083 = select((_1935 == 65), 0.0f, _2079);
      } else {
        _2083 = 0.0f;
      }
    }
    _2085 = _lightingParams.y;
    _2089 = saturate(_122 * 0.0625f);  // [sem: expr_sat]
    _2093 = saturate(1.0f - (select((_2085 == 0.0f), 0.0f, _2083) * _2089)) * saturate(sqrt((_2002 * _2002) + (_2001 * _2001)));
    bool __defer_2082_2104 = false;
    if ((uint)_1935 > (uint)50) {
      if ((uint)_1935 < (uint)68) {
        if (or((_1935 == 52), (_2011 == 66))) {
          __defer_2082_2104 = true;
        } else {
          _2107 = _1940;
        }
      } else {
        _2107 = _1940;
      }
    } else {
      if (_2011 == 66) {
        __defer_2082_2104 = true;
      } else {
        _2107 = _1940;
      }
    }
    if (__defer_2082_2104) {
      _2107 = max(0.9f, _1940);
    }
    _2108 = _2107 * _2107;
    _2109 = _2108 * _2108;
    _2122 = (((_2109 * _1539) - _1539) * _1539) + 1.0f;
    _2123 = (((_2109 * _1563) - _1563) * _1563) + 1.0f;
    _2124 = (((_2109 * _1515) - _1515) * _1515) + 1.0f;
    _2125 = (((_2109 * _1491) - _1491) * _1491) + 1.0f;
    _2142 = select(_2014, 1.0f, saturate((_2109 / (_2122 * _2122)) * _1539));
    _2143 = select(_2014, 1.0f, saturate((_2109 / (_2123 * _2123)) * _1563));
    _2144 = select(_2014, 1.0f, saturate((_2109 / (_2124 * _2124)) * _1515));
    _2145 = select(_2014, 1.0f, saturate((_2109 / (_2125 * _2125)) * _1491));
    _2165 = (((((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1643, _1636, 0))).x) * saturate(_1593)) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1133, _1636, 0))).x) * saturate(_1591))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1643, _1134, 0))).x) * saturate(_1595))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1133, _1134, 0))).x) * saturate(_1597));
    _2181 = exp2(log2(saturate(max(((1.0f - _1940) * 0.75f), (1.0f - _1034)))) * 0.1f);
    _2183 = (_1940 * _1940) + 1.001f;
    _2199 = select(_2014, 1.0f, saturate((_1686 * _1686) * exp2(((((_2093 * 40.0f) * ((_2181 + _2183) / (_2183 - _2181))) + 1.0f) * 0.5f) * log2(saturate(_1940 * 1.5f)))));
    if (or(((uint)((int)((uint)((uint)(_1935)) + (uint)(-12))) < (uint)9), or((_1461 != 0), (_1935 == 40)))) {
      _2213 = ((saturate(_122 * 0.005f) * (_2199 + -1.0f)) + 1.0f);
      _2214 = false;
      _2215 = max(0.25f, _2165);
    } else {
      _2213 = _2199;
      _2214 = true;
      _2215 = _2165;
    }
    _2216 = _1106 - _1999;
    _2217 = _1107 - _2000;
    _2219 = ((uint)((int)((uint)((uint)(_1935)) + (uint)(-51))) < (uint)17);
    if (or(_2219, and(_1056, _2214))) {
      _2232 = (31.0f - (saturate(sqrt((_2217 * _2217) + (_2216 * _2216)) * 200.0f) * 24.0f));
    } else {
      _2232 = 63.0f;
    }
    _2237 = (_1940 * 3.0f) * saturate(1.0f - (_2093 * 20.0f));
    if (_2219) {
      _2241 = max(3.0f, _2237);
    } else {
      _2241 = _2237;
    }
    _2251 = _renderParams.z;
    if (_2251 > 0.0f) {
      _2258 = saturate((_2093 * 200.0f) + 0.125f);  // [sem: expr_sat]
    } else {
      _2258 = 0.0f;  // [sem: expr_sat]
    }
    _2259 = max(max(saturate(_1635), min(0.25f, saturate(max(0.0f, (1.0f / (max(_2241, ((_2215 * _2213) * _2232)) + 1.0f)))))), _2258);
    _2260 = _1935 & 24;
    _2261 = (_2260 == 24);
    [branch]
    if (_2261) {
      _2268 = _bufferSizeAndInvSize.x;
      _2269 = _bufferSizeAndInvSize.y;
      _2272 = (_2268 * ((_1999 * 0.5f) + _110)) + -0.5f;
      _2273 = (_2269 * (_111 - (_2000 * 0.5f))) + -0.5f;
      _2276 = (int)(floor(_2272));
      _2277 = (int)(floor(_2273));
      _2278 = (float)((int)(_2276));
      _2279 = (float)((int)(_2277));
      _2280 = _2272 - _2278;
      _2281 = _2273 - _2279;
      _2282 = 1.0f - _2280;
      _2283 = 1.0f - _2281;
      _2284 = _2283 * _2282;
      _2285 = _2283 * _2280;
      _2286 = _2282 * _2281;
      _2287 = _2281 * _2280;
      [branch]
      if (_2014) {
        _2290 = _bufferSizeAndInvSize.w;
        _2293 = _bufferSizeAndInvSize.z;
        _2309 = __3__36__0__0__g_stencilPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(((_2278 + 0.5f) * _2293), ((_2279 + 0.5f) * _2290)));
        _2316 = mad(_2309.w, 16777216, mad(_2309.z, 65536, mad(_2309.y, 256, _2309.x)));
        _2345 = saturate(((float)((bool)(and(((uint)(_2316 & 24) > (uint)23), ((_2316 & 127) != 24))))) * saturate((_2142 * _1457) * _2286));
        _2346 = saturate(((float)((bool)(and(((uint)(_2316 & 6144) > (uint)5888), ((_2316 & 32512) != 6144))))) * saturate((_2143 * _1458) * _2287));
        _2347 = saturate(((float)((bool)(and(((uint)(_2316 & 1572864) > (uint)1507328), ((_2316 & 8323072) != 1572864))))) * saturate((_2144 * _1459) * _2285));
        _2348 = saturate(((float)((bool)(and(((uint)(_2316 & 402653184) > (uint)385875968), ((_2316 & 2130706432) != 402653184))))) * saturate((_2145 * _1460) * _2284));
        _2373 = max(saturate(min(max(((_1021 / (((_122 * _122) * 0.005f) + 1.0f)) + (_2093 * 500.0f)), 0.03125f), 0.5f) + _2259), saturate(1.0f - dot(float4(_2345, _2346, _2347, _2348), float4(1.0f, 1.0f, 1.0f, 1.0f))));
        _2374 = _2276;
        _2375 = _2277;
        _2376 = _2345;  // [sem: expr_sat]
        _2377 = _2346;  // [sem: expr_sat]
        _2378 = _2347;  // [sem: expr_sat]
        _2379 = _2348;  // [sem: expr_sat]
      } else {
        _2373 = (saturate((sqrt((_2000 * _2000) + (_1999 * _1999)) * 50.0f) + 0.125f) * 0.875f);
        _2374 = _2276;
        _2375 = _2277;
        _2376 = _2286;  // [sem: expr_sat]
        _2377 = _2287;  // [sem: expr_sat]
        _2378 = _2285;  // [sem: expr_sat]
        _2379 = _2284;  // [sem: expr_sat]
      }
    } else {
      _2373 = _2259;
      _2374 = _1133;
      _2375 = _1134;
      _2376 = saturate(_2142 * _1591);  // [sem: expr_sat]
      _2377 = saturate(_2143 * _1593);  // [sem: expr_sat]
      _2378 = saturate(_2144 * _1595);  // [sem: expr_sat]
      _2379 = saturate(_2145 * _1597);  // [sem: expr_sat]
    }
    _2380 = (uint)((uint)(_2375)) + (uint)(1);
    _2382 = __3__36__0__0__g_specularResultPrev.Load(int3(_2374, _2380, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2395 = ((float)((bool)(!(_2261 ^ ((half)(_2382.w) < 0.0h))))) * _2376;
    _2401 = (uint)((uint)(_2374)) + (uint)(1);
    _2402 = __3__36__0__0__g_specularResultPrev.Load(int3(_2401, _2380, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2415 = ((float)((bool)(!(_2261 ^ ((half)(_2402.w) < 0.0h))))) * _2377;
    _2425 = __3__36__0__0__g_specularResultPrev.Load(int3(_2401, _2375, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2438 = ((float)((bool)(!(_2261 ^ ((half)(_2425.w) < 0.0h))))) * _2378;
    _2448 = __3__36__0__0__g_specularResultPrev.Load(int3(_2374, _2375, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _2461 = ((float)((bool)(!(_2261 ^ ((half)(_2448.w) < 0.0h))))) * _2379;
    _2479 = -0.0f - min(0.0f, (-0.0f - ((((_2395 * float(_2382.x)) + (_2415 * float(_2402.x))) + (_2438 * float(_2425.x))) + (_2461 * float(_2448.x)))));
    _2480 = -0.0f - min(0.0f, (-0.0f - ((((_2395 * float(_2382.y)) + (_2415 * float(_2402.y))) + (_2438 * float(_2425.y))) + (_2461 * float(_2448.y)))));
    _2481 = -0.0f - min(0.0f, (-0.0f - ((((_2395 * float(_2382.z)) + (_2415 * float(_2402.z))) + (_2438 * float(_2425.z))) + (_2461 * float(_2448.z)))));
    _2490 = max(_2373, select(_2219, 0.0f, (saturate(max(0.0f, saturate(((1.0f - _1871) - _1877) * 2.0f))) * 0.25f)));
    if (_2009 == 0.0f) {
      if (and((_1935 != 52), and((_2260 != 24), (_2011 != 66)))) {
        _2499 = dot(float3(_2479, _2480, _2481), float3(0.212671f, 0.71516f, 0.072169f));
        _2500 = dot(float3(_2017, _2018, _2019), float3(0.212671f, 0.71516f, 0.072169f));
        _2502 = 1.0f / max(1e-06f, _2500);
        _2509 = ((min(_2499, _1691.z) / max(1e-09f, _2499)) * _1696) + saturate(1.0f - _1696);
        _2541 = max(max(max(_2490, ((_1696 * 0.5f) * saturate((((_1939 * 1000.0f) * _2093) * ((float(1.0h / ((half)(8.0h - ((half)(_1016 * 7.0h))))) * _1691.z) - _2499)) / max(1e-06f, _1691.z)))), (saturate(((_2499 - _2500) * _2093) * _2502) * 0.875f)), (saturate((_2499 - (_2500 * 4.0f)) * _2502) * 0.25f));
        _2542 = (_2509 * _2479);
        _2543 = (_2509 * _2480);
        _2544 = (_2509 * _2481);
      } else {
        _2541 = _2490;
        _2542 = _2479;
        _2543 = _2480;
        _2544 = _2481;
      }
    } else {
      _2541 = _2490;
      _2542 = _2479;
      _2543 = _2480;
      _2544 = _2481;
    }
    _2547 = _temporalReprojectionParams.w;
    _2549 = _environmentLightingHistory[1].w;
    _2556 = dot(float4(_2395, _2415, _2438, _2461), float4(1.0f, 1.0f, 1.0f, 1.0f));
    _2560 = (1.0f / max(((_2089 * 0.000999f) + 1e-06f), _2556)) * (1.0f - saturate(max(min(0.875f, _2541), (_2549 + _2547))));
    _2561 = _2560 * _1764;
    _2568 = saturate(1.0f - (_2560 * _2556));  // [sem: expr_sat]
    _2576 = (_2568 * max(0.001f, _1877)) - (_2560 * min(0.0f, (-0.0f - ((((_2395 * abs(float(_2382.w))) + (_2415 * abs(float(_2402.w)))) + (_2438 * abs(float(_2425.w)))) + (_2461 * abs(float(_2448.w)))))));
    _2586 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2561 * _2542) + (_2568 * _2017)))));
    _2587 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2561 * _2543) + (_2568 * _2018)))));
    _2588 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_2561 * _2544) + (_2568 * _2019)))));
    __3__38__0__1__g_specularResultUAV[int2(_100, _102)] = float4((half)(half(_2586)), (half)(half(_2587)), (half)(half(_2588)), (half)(half(select(_2261, (-0.0f - _2576), _2576))));
    __3__38__0__1__g_specularSampleCountUAV[int2(_100, _102)] = saturate((_2215 * 0.984375f) + 0.015625f);
    _2600 = select(_2261, 0.0f, _2576);
    _2605 = float(half(lerp(_2600, 1.0f, _1939)));
    _2606 = (_2011 == 64);
    _2608 = ((int)(uint)(_187)) ^ 1;
    if ((((int)(uint)(_2606)) & _2608) == 0) {
      _2625 = saturate(exp2((_2605 * _2605) * (_122 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _2615 = _cavityParams.z;
      _2625 = select((_2615 > 0.0f), select(_187, 0.0f, _448), 1.0f);  // [sem: expr_sat]
    }
    _2627 = _cavityParams.x;
    _2628 = (_2627 == 0.0f);
    _2629 = select(_2628, 1.0f, _2625);
    _2630 = float(_205);
    _2631 = float(_206);
    _2632 = float(_207);
    if (_2606) {
      _2638 = (_2629 * _1867);
      _2639 = (_2629 * _1868);
      _2640 = (_2629 * _1869);
    } else {
      _2638 = _1867;
      _2639 = _1868;
      _2640 = _1869;
    }
    _2642 = _1841 * 0.875f;
    _2643 = _1842 * 0.875f;
    _2644 = _1843 * 0.875f;
    bool __defer_2637_2758 = false;
    if (!(_1935 == 37)) {
      _2646 = (_1935 == 54);
      _2647 = select(_2646, _2642, _2638);
      _2648 = select(_2646, _2643, _2639);
      _2649 = select(_2646, _2644, _2640);
      if (or((_1935 == 52), (_2011 == 66))) {
        _2664 = __3__36__0__0__g_hairBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, (1.0f - saturate(abs(dot(float3(_939, _940, _941), float3(_422, _423, _424)))))), (1.0f - max(0.75f, (_2605 * 2.0f)))), 0.0f);
        _2670 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1034), (1.0f - _2605)), 0.0f);
        _2677 = ((_2670.x - _2664.x) * _937) + _2664.x;
        _2678 = ((_2670.y - _2664.y) * _937) + _2664.y;
        _2680 = (_2677 * 0.01f) + _2678;
        _2847 = _2677;
        _2848 = _2678;
        _2849 = _2680;
        _2850 = _2680;
        _2851 = _2680;
      } else {
        if ((uint)((int)((uint)((uint)(_1935)) + (uint)(-97))) < (uint)2) {
          if (!(abs(_2631) > 0.99f)) {
            _2688 = -0.0f - _2632;
            _2690 = rsqrt(dot(float3(_2688, 0.0f, _2630), float3(_2688, 0.0f, _2630)));  // [sem: invLength]
            _2694 = (_2690 * _2688);
            _2695 = (_2690 * _2630);
          } else {
            _2694 = 1.0f;
            _2695 = 0.0f;
          }
          _2697 = -0.0f - (_2631 * _2695);
          _2700 = (_2695 * _2630) - (_2694 * _2632);
          _2701 = _2694 * _2631;
          _2703 = rsqrt(dot(float3(_2697, _2700, _2701), float3(_2697, _2700, _2701)));  // [sem: invLength]
          _2708 = _viewPos.x;
          _2709 = _viewPos.y;
          _2710 = _viewPos.z;
          _2711 = _2708 + _417;
          _2712 = _2709 + _418;
          _2713 = _2710 + _419;
          _2718 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_2694, 0.0f, _2695), float3(_2711, _2712, _2713)), dot(float3((_2703 * _2697), (_2700 * _2703), (_2703 * _2701)), float3(_2711, _2712, _2713))), 0.0f);
          _2722 = _2718.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _2723 = _2718.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _2724 = _2718.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _2726 = rsqrt(dot(float3(_2722, _2723, _2724), float3(_2722, _2723, _2724)));  // [sem: invLength]
          _2730 = (_2722 * _2726) + _374;
          _2731 = (_2723 * _2726) + _375;
          _2732 = (_2724 * _2726) + _376;
          _2734 = rsqrt(dot(float3(_2730, _2731, _2732), float3(_2730, _2731, _2732)));  // [sem: invLength]
          _2747 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1034), (1.0f - _2605)), 0.0f);
          _2754 = _2747.y + (exp2(log2(saturate(dot(float3(_1026, _1027, _1028), float3((_2730 * _2734), (_2731 * _2734), (_2732 * _2734))))) * 32.0f) * 2.5f);
          _2847 = _2747.x;
          _2848 = _2747.y;
          _2849 = (_2754 + (_2747.x * _2647));
          _2850 = (_2754 + (_2747.x * _2648));
          _2851 = (_2754 + (_2747.x * _2649));
        } else {
          _2759 = _2647;
          _2760 = _2648;
          _2761 = _2649;
          __defer_2637_2758 = true;
        }
      }
    } else {
      _2759 = _2642;
      _2760 = _2643;
      _2761 = _2644;
      __defer_2637_2758 = true;
    }
    if (__defer_2637_2758) {
      bool __defer_2758_2829 = false;
      if (_2606) {
        if (_1935 == 65) {
          _2830 = _2759;
          _2831 = _2760;
          _2832 = _2761;
          __defer_2758_2829 = true;
        } else {
          _2767 = min(0.99f, _1034);
          _2772 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_2767, saturate(1.0f - (_2605 * 1.33f))), 0.0f);
          _2777 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_2767, saturate(1.0f - (_2605 * 0.47998047f))), 0.0f);
          _2781 = (_2777.x + _2772.x) * 0.5f;
          _2783 = (_2777.y + _2772.y) * 0.5f;
          _2847 = _2781;
          _2848 = _2783;
          _2849 = ((_2781 * _2759) + _2783);
          _2850 = ((_2781 * _2760) + _2783);
          _2851 = ((_2781 * _2761) + _2783);
        }
      } else {
        if (or((_1935 == 33), (_1935 == 53))) {
          _2800 = max(dot(float3(_1841, _1842, _1843), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _2804 = sqrt(_1841) - _2800;
          _2805 = sqrt(_1842) - _2800;
          _2806 = sqrt(_1843) - _2800;
          _2813 = saturate(1.0f - (pow(_1034, 4.0f)));  // [sem: expr_sat]
          _2830 = ((((_2804 * _1936) + _2800) + (_2813 * (_2804 * (_1938 - _1936)))) * _1937);
          _2831 = ((((_2805 * _1936) + _2800) + ((_2805 * (_1938 - _1936)) * _2813)) * _1937);
          _2832 = ((((_2806 * _1936) + _2800) + ((_2806 * (_1938 - _1936)) * _2813)) * _1937);
        } else {
          _2830 = _2759;
          _2831 = _2760;
          _2832 = _2761;
        }
        __defer_2758_2829 = true;
      }
      if (__defer_2758_2829) {
        _2837 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1034), (1.0f - _2605)), 0.0f);
        _2847 = _2837.x;
        _2848 = _2837.y;
        _2849 = ((_2837.x * _2830) + _2837.y);
        _2850 = ((_2837.x * _2831) + _2837.y);
        _2851 = ((_2837.x * _2832) + _2837.y);
      }
    }
    _2854 = select(or(_2606, _2261), 1.0f, _2629) * _1763;
    _2861 = _1831 * _1763;
    _2862 = _1832 * _1763;
    _2863 = _1833 * _1763;
    bool __defer_2846_3121 = false;
    if (or(_1257, _986)) {
      _3122 = _1015;
      _3123 = _1016;
      _3124 = _1017;
      _3125 = _1018;
      _3126 = _1019;
      _3127 = _2600;
      __defer_2846_3121 = true;
    } else {
      if (!or((_942 == 6), or((_1022 == 106), or(((uint)((int)(_942) + (int)(-27)) < (uint)2), or((_942 == 105), (_942 == 26)))))) {
        if (!(_942 == 7)) {
          _2884 = exp2(log2(_2600) * (saturate(_122 * 0.03125f) + 1.0f));
          _2886 = _viewPos.x;
          _2887 = _viewPos.y;
          _2888 = _viewPos.z;
          _2894 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_110, _111), 0.0f);
          bool __branch_chain_2878;
          if (or((_942 == 15), or((_1022 == 12), ((_942 & -4) == 16)))) {
            _2913 = false;
            _2914 = true;
            __branch_chain_2878 = true;
          } else {
            if (!((uint)_942 > (uint)10)) {
              _2913 = true;
              _2914 = false;
              __branch_chain_2878 = true;
            } else {
              if ((uint)_942 < (uint)20) {
                _2913 = false;
                _2914 = false;
                __branch_chain_2878 = true;
              } else {
                if (!(_942 == 97)) {
                  _2913 = (_942 != 107);
                  _2914 = false;
                  __branch_chain_2878 = true;
                } else {
                  _3111 = _1851;
                  _3112 = _1939;
                  _3113 = _1841;
                  _3114 = _1842;
                  _3115 = _1843;
                  __branch_chain_2878 = false;
                }
              }
            }
          }
          if (__branch_chain_2878) {
            if (_2894.w < 1.0f) {
              _2918 = _weatherCheckFlag;
              if ((_2918 & 5) == 5) {
                if (_2894.y < 1.0f) {
                  _2924 = (_942 == 36);
                  if (!_2924) {
                    _2927 = _climateTextureSize.x;
                    _2928 = _climateTextureSize.y;
                    _2934 = _climateTextureOnePixelMeter.x;
                    _2935 = _climateTextureOnePixelMeter.y;
                    _2946 = __3__36__0__0__g_climateSandTex.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_2927) >> 1))) + ((_2886 + _417) / _2934)) / ((float)((int)(_2927)))), (1.0f - ((((float)((int)((int)(_2928) >> 1))) + ((_2888 + _419) / _2935)) / ((float)((int)(_2928)))))), 0.0f);
                    _2952 = _2946.x;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2953 = _2946.y;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2954 = _2946.z;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2955 = _2946.w;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  } else {
                    _2952 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2953 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2954 = 0.1f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _2955 = 0.5f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  }
                  _2957 = _paramGlobalSand.x;
                  _2959 = _paramGlobalSand.y;
                  _2962 = 1.0f - saturate(((_2887 + _418) - _2957) / _2959);
                  if (!(_2962 <= 0.0f)) {
                    _2965 = saturate(_2884);  // [sem: _2884_sat]
                    _2978 = ((_2953 * 0.33951f) + (_2952 * 0.61312f)) + (_2954 * 0.04737f);
                    _2979 = ((_2953 * 0.91636f) + (_2952 * 0.0702f)) + (_2954 * 0.01345f);
                    _2980 = ((_2953 * 0.10958f) + (_2952 * 0.02062f)) + (_2954 * 0.8698f);
                    _2985 = select(_2914, 1.0f, ((float)((bool)(saturate(dot(float3(_374, _375, _376), float3(0.0f, 1.0f, 0.0f))) > 0.5f))));
                    _2987 = _enableSandAO;
                    bool __defer_2964_3020 = false;
                    if (_2987 == 1) {
                      _2990 = 1.0f - _2894.x;  // [sem: _3__36__0__0__g_puddleMask_sampleLod_derived]
                      if (_2924) {
                        _3021 = ((((_2990 * 10.0f) * _2955) * _2962) * _2965);
                        __defer_2964_3020 = true;
                      } else {
                        _3001 = saturate(_2955 + -0.5f);  // [sem: expr_sat]
                        _3024 = _2978;
                        _3025 = _2979;
                        _3026 = _2980;
                        _3027 = ((((_3001 * 2.0f) * max((_2985 * _2894.x), min((_2965 * ((_2894.x * 7.0f) + 3.0f)), (_3001 * 40.0f)))) + (((_2990 * 10.0f) * _2965) * saturate((0.5f - _2955) * 2.0f))) * _2962);
                      }
                    } else {
                      _3019 = ((_2962 * _2955) * _2894.x) * _2985;
                      if (_2924) {
                        _3021 = _3019;
                        __defer_2964_3020 = true;
                      } else {
                        _3024 = _2978;
                        _3025 = _2979;
                        _3026 = _2980;
                        _3027 = _3019;  // [sem: _3021_sat]
                      }
                    }
                    if (__defer_2964_3020) {
                      _3024 = _2978;
                      _3025 = _2979;
                      _3026 = _2980;
                      _3027 = saturate(_3021);  // [sem: _3021_sat]
                    }
                  } else {
                    _3024 = 0.0f;
                    _3025 = 0.0f;
                    _3026 = 0.0f;
                    _3027 = 0.0f;  // [sem: _3021_sat]
                  }
                  _3031 = ((1.0f - _2894.w) * (1.0f - _2894.y)) * _3027;
                  _3032 = (_3031 > 0.0001f);
                  if (_3032) {
                    if (_2914) {
                      _3035 = saturate(_3031);  // [sem: _3031_sat]
                      _3062 = (((sqrt(_3024 * _1841) - _1841) * _3035) + _1841);
                      _3063 = (((sqrt(_3025 * _1842) - _1842) * _3035) + _1842);
                      _3064 = (((sqrt(_3026 * _1843) - _1843) * _3035) + _1843);
                    } else {
                      _3062 = ((_3031 * (_3024 - _1841)) + _1841);
                      _3063 = ((_3031 * (_3025 - _1842)) + _1842);
                      _3064 = ((_3031 * (_3026 - _1843)) + _1843);
                    }
                  } else {
                    _3062 = _1841;
                    _3063 = _1842;
                    _3064 = _1843;
                  }
                  if (and(_2924, _3032)) {
                    if (_2914) {
                      _3079 = (((sqrt(_1939 * 0.25f) - _1939) * saturate(_3031)) + _1939);
                      _3080 = _3062;
                      _3081 = _3063;
                      _3082 = _3064;
                    } else {
                      _3079 = ((_3031 * (0.25f - _1939)) + _1939);
                      _3080 = _3062;
                      _3081 = _3063;
                      _3082 = _3064;
                    }
                  } else {
                    _3079 = _1939;
                    _3080 = _3062;
                    _3081 = _3063;
                    _3082 = _3064;
                  }
                } else {
                  _3079 = _1939;
                  _3080 = _1841;
                  _3081 = _1842;
                  _3082 = _1843;
                }
                _3083 = saturate(_3080);  // [sem: _3080_sat]
                _3084 = saturate(_3081);  // [sem: _3081_sat]
                _3085 = saturate(_3082);  // [sem: _3082_sat]
                _3090 = (_3079 * (1.0f - _2884)) + _2884;
                _3093 = ((_3079 - _3090) * _2894.y) + _3090;
                _3100 = (((_2884 * _2884) * _2894.z) * ((float)((bool)(_2913)))) * saturate(dot(float3(_374, _375, _376), float3(0.0f, 1.0f, 0.0f)));
                _3101 = _3100 * -0.5f;
                _3111 = (_1851 - (_2884 * _1851));
                _3112 = (_3093 - (_3100 * _3093));
                _3113 = ((_3101 * _3083) + _3083);
                _3114 = ((_3101 * _3084) + _3084);
                _3115 = ((_3101 * _3085) + _3085);
              } else {
                _3111 = _1851;
                _3112 = _1939;
                _3113 = _1841;
                _3114 = _1842;
                _3115 = _1843;
              }
            } else {
              _3111 = _1851;
              _3112 = _1939;
              _3113 = _1841;
              _3114 = _1842;
              _3115 = _1843;
            }
          }
          _3122 = (half)(half(_3111));
          _3123 = (half)(half(_3112));
          _3124 = (half)(half(_3113));
          _3125 = (half)(half(_3114));
          _3126 = (half)(half(_3115));
          _3127 = _2884;
        } else {
          _3122 = _1015;
          _3123 = _1016;
          _3124 = _1017;
          _3125 = _1018;
          _3126 = _1019;
          _3127 = _2600;
        }
        __defer_2846_3121 = true;
      } else {
        _3133 = _2600;
        _3134 = _1017;
        _3135 = _1018;
        _3136 = _1019;
        _3137 = _1016;
        _3138 = _1015;
        _3139 = _2861;
        _3140 = _2862;
        _3141 = _2863;
        _3142 = 0.0f;
        _3143 = 0.0f;
        _3144 = 0.0f;
      }
    }
    if (__defer_2846_3121) {
      if (_1025) {
        _3133 = _3127;
        _3134 = _3124;
        _3135 = _3125;
        _3136 = _3126;
        _3137 = _3123;
        _3138 = _3122;
        _3139 = 0.0f;
        _3140 = 0.0f;
        _3141 = 0.0f;
        _3142 = (_2861 * _943);
        _3143 = (_2862 * _944);
        _3144 = (_2863 * _945);
      } else {
        _3133 = _3127;
        _3134 = _3124;
        _3135 = _3125;
        _3136 = _3126;
        _3137 = _3123;
        _3138 = _3122;
        _3139 = _2861;
        _3140 = _2862;
        _3141 = _2863;
        _3142 = 0.0f;
        _3143 = 0.0f;
        _3144 = 0.0f;
      }
    }
    _3146 = __3__36__0__0__g_sceneShadowColor.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    [branch]
    if (_986) {
      _3153 = __3__36__0__0__g_sceneNormal.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      _3169 = min(1.0f, ((((float)((uint)((uint)(_3153.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3170 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3153.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3171 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3153.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3173 = rsqrt(dot(float3(_3169, _3170, _3171), float3(_3169, _3170, _3171)));  // [sem: invLength]
      _3181 = (half)(half(_3173 * _3169));
      _3182 = (half)(half(_3173 * _3170));
      _3183 = (half)(half(_3173 * _3171));
    } else {
      _3181 = _319;
      _3182 = _320;
      _3183 = _321;
    }
    _3185 = _sunDirection.y;
    _3186 = (_3185 > 0.0f);
    bool __branch_chain_3180;
    if (_3186) {
      __branch_chain_3180 = true;
    } else {
      _3189 = _moonDirection.y;
      if (_3185 > _3189) {
        __branch_chain_3180 = true;
      } else {
        __branch_chain_3180 = false;
      }
    }
    if (__branch_chain_3180) {
      _3192 = _sunDirection.x;
      _3193 = _sunDirection.z;
      _3198 = _3192;
      _3199 = _3185;
      _3200 = _3193;
    } else {
      _3195 = _moonDirection.x;
      _3196 = _moonDirection.z;
      _3198 = _3195;
      _3199 = _3189;
      _3200 = _3196;
    }
    bool __defer_3197_3205 = false;
    if (_3186) {
      __defer_3197_3205 = true;
    } else {
      _3203 = _moonDirection.y;
      if (_3185 > _3203) {
        __defer_3197_3205 = true;
      } else {
        _3241 = _precomputedAmbient7.w;
        _3243 = _underwaterLightExtinction;
        if (!(_3243 == 0.0f)) {
          _3247 = _atmosphereSeaBaseline;
          _3249 = _viewPos.y;
          _3250 = _underwaterExtinctionStartDepth;
          _3253 = _underwaterExtinctionEndDepth;
          _3258 = saturate(((_3247 - _3250) - _3249) / (_3253 - _3250));  // [sem: expr_sat]
        } else {
          _3258 = 0.0f;  // [sem: expr_sat]
        }
        _3260 = _underwatertExtinctionScale.x;
        _3265 = _exposure0.x;
        _3267 = _inverseExposureBoostMax;
        _3273 = _moonDirection.x;
        _3274 = _moonDirection.z;
        _3275 = _sunDirection.x;
        _3276 = _sunDirection.z;
        _3282 = ((exp2(((-0.0f - ((_3243 * _3258) * _3260)) / min(_3267, max(1.0f, _3265))) * 1.442695f) * _3241) * (0.5f - (dot(float3(_3275, _3185, _3276), float3(_3273, _3203, _3274)) * 0.5f)));
      }
    }
    if (__defer_3197_3205) {
      _3207 = _precomputedAmbient7.y;
      _3209 = _underwaterLightExtinction;
      if (!(_3209 == 0.0f)) {
        _3213 = _atmosphereSeaBaseline;
        _3215 = _viewPos.y;
        _3216 = _underwaterExtinctionStartDepth;
        _3219 = _underwaterExtinctionEndDepth;
        _3224 = saturate(((_3213 - _3216) - _3215) / (_3219 - _3216));  // [sem: expr_sat]
      } else {
        _3224 = 0.0f;  // [sem: expr_sat]
      }
      _3226 = _underwatertExtinctionScale.x;
      _3231 = _exposure0.x;
      _3233 = _inverseExposureBoostMax;
      _3282 = (exp2(((-0.0f - ((_3209 * _3224) * _3226)) / min(_3233, max(1.0f, _3231))) * 1.442695f) * _3207);
    }
    _3284 = _earthRadius;
    _3286 = _viewPos.x;
    _3287 = _viewPos.y;
    _3288 = _viewPos.z;
    _3289 = _3286 + _417;
    _3290 = _3287 + _418;
    _3291 = _3290 + _3284;
    _3292 = _3288 + _419;
    _3298 = sqrt(((_3289 * _3289) + (_3291 * _3291)) + (_3292 * _3292));
    _3303 = dot(float3((_3289 / _3298), (_3291 / _3298), (_3292 / _3298)), float3(_3198, _3199, _3200));
    _3305 = _atmosphereThickness;
    _3309 = min(max(((_3298 - _3284) / _3305), 16.0f), (_3305 + -16.0f));
    _3317 = max(_3309, 0.0f);
    _3324 = (-0.0f - sqrt((_3317 + (_3284 * 2.0f)) * _3317)) / (_3317 + _3284);
    if (_3303 > _3324) {
      _3347 = ((exp2(log2(saturate((_3303 - _3324) / (1.0f - _3324))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _3347 = ((exp2(log2(saturate((_3324 - _3303) / (_3324 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    _3352 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_3309 + -16.0f) / (_3305 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _3347), 0.0f);
    _3356 = _rayleighScatteringColor;
    _3369 = _mieAerosolDensity;
    _3370 = _mieAerosolAbsorption;
    _3374 = ((_3352.y * 2e-05f) * _3369) * (_3370 + 1.0f);
    _3376 = _ozoneRatio;
    _3392 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_3356)) >> 16) & 255)))) * 1.9607843e-07f) + (_3376 * 2.0556001e-06f)) * _3352.x) + _3374) * -1.442695f);
    _3393 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_3356)) >> 8) & 255)))) * 1.9607843e-07f) + (_3376 * 4.9788005e-06f)) * _3352.x) + _3374) * -1.442695f);
    _3394 = exp2(((((_3376 * 2.1360002e-07f) + (((float)((uint)((uint)(_3356 & 255)))) * 1.9607843e-07f)) * _3352.x) + _3374) * -1.442695f);
    _3410 = sqrt(_1944);
    _3412 = _cloudAltitude;
    _3418 = (_3412 - (max(((_3410 * _3410) + -400000.0f), 0.0f) * 1e-06f)) - _3287;
    _3426 = _cloudThickness;
    _3430 = (_3426 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_3199 > 0.0f))) - (int)((int)(uint)((int)(_3199 < 0.0f)))))) * 0.5f))) + _3418;
    if (_418 < _3418) {
      _3433 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3198, _3199, _3200));
      _3439 = select((abs(_3433) < 1e-08f), 1e+08f, ((_3430 - dot(float3(0.0f, 1.0f, 0.0f), float3(_417, _418, _419))) / _3433));
      _3445 = ((_3439 * _3198) + _417);
      _3446 = _3430;
      _3447 = ((_3439 * _3200) + _419);
    } else {
      _3445 = _417;
      _3446 = _418;
      _3447 = _419;
    }
    _3458 = _cloudScatteringCoefficient;
    _3459 = _distanceScale;
    _3467 = saturate(abs(_3199) * 4.0f);  // [sem: expr_sat]
    _3469 = (_3467 * _3467) * exp2(((_3459 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_3445 * 5e-05f) + 0.5f), ((_3446 - _3418) / _3426), ((_3447 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_3458 / _3459));
    _3476 = ((1.0f - _3469) * saturate(((_418 - _3426) - _3418) * 0.1f)) + _3469;
    _3477 = _3476 * (((_3393 * 0.33951f) + (_3392 * 0.61312f)) + (_3394 * 0.04737f));
    _3478 = _3476 * (((_3393 * 0.91636f) + (_3392 * 0.0702f)) + (_3394 * 0.01345f));
    _3479 = _3476 * (((_3393 * 0.10958f) + (_3392 * 0.02062f)) + (_3394 * 0.8698f));
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The direct beam's atmospheric transmittance is converted to working space on the three
    //              lines above, and the game converts the result a second time here. The conversion's rows
    //              sum to one, so applying it twice keeps the overall brightness and only pulls the colour
    //              toward grey, which strips the warmth the transmittance itself carries. On uses the single
    //              conversion and keeps every other factor, including the cloud blend already folded into
    //              the inputs and the trailing sun/moon scalar, so low-sun light keeps the colour of the sky
    //              it arrives through. Off is the exact vanilla expression.
    _3495 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_3477 * _3282)
                : ((((_3477 * 0.61312f) + (_3478 * 0.33951f)) + (_3479 * 0.04737f)) * _3282);
    _3496 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_3478 * _3282)
                : ((((_3477 * 0.0702f) + (_3478 * 0.91636f)) + (_3479 * 0.01345f)) * _3282);
    _3497 = (DIRECT_LIGHT_MATRIX_FIX != 0.f)
                ? (_3479 * _3282)
                : ((((_3477 * 0.02062f) + (_3478 * 0.10958f)) + (_3479 * 0.8698f)) * _3282);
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
          float3(_3495, _3496, _3497), DawnDuskFactor(_sunDirection.y));
      _3495 = _rndx_dd_direct.x;
      _3496 = _rndx_dd_direct.y;
      _3497 = _rndx_dd_direct.z;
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
      bool _rndx_purkinje_is_moon = !_3186 && (_sunDirection.y <= _moonDirection.y);
      float3 _rndx_purkinje_light = ApplyPurkinjeShift(
          float3(_3495, _3496, _3497), _sunDirection.y, _rndx_purkinje_is_moon);
      _3495 = _rndx_purkinje_light.x;
      _3496 = _rndx_purkinje_light.y;
      _3497 = _rndx_purkinje_light.z;
    }
    // RenoDX: <<< [Patch: PurkinjeDirectLight]
    _3499 = _lightingParams.x;
    _3501 = _renderParams2.w;
    _3503 = float(_956.x);  // [sem: _3__36__0__0__g_sceneAO_load_derived]
    _3504 = float(_3146.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3505 = float(_3146.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3506 = float(_3146.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3507 = float(_3134);
    _3508 = float(_3135);
    _3509 = float(_3136);
    if (!_1883) {
      _3515 = and(_186, ((uint)((int)(_942) + (int)(-105)) < (uint)2));
    } else {
      _3515 = true;
    }
    _3517 = float(max(0.010002136h, _3137));
    _3518 = float(_3138);
    _3521 = (_942 == 107);
    _3524 = or(_980, or(((uint)((int)(_942) + (int)(-11)) < (uint)9), or(_3521, _3515)));
    if (or((_1022 == 26), or((_942 == 105), (_942 == 28)))) {
      _3536 = true;
      _3538 = _3536;
      _3539 = _3521;
    } else {
      _3533 = (_942 == 106);
      if (!(_942 == 19)) {
        _3536 = _3533;
        _3538 = _3536;
        _3539 = _3521;
      } else {
        _3538 = _3533;
        _3539 = true;
      }
    }
    _3546 = float(_3181);
    _3547 = float(_3182);
    _3548 = float(_3183);
    _3550 = __3__36__0__0__g_sceneDecalMask.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_sceneDecalMask_load]
    if (_942 == 97) {
      _3562 = (((float)((uint16_t)((int16_t)((uint16_t)((int16_t)(_3550.x)) >> 2)))) * 0.015873017f);
      _3563 = ((int)((uint)((uint)((int)(min16uint)((int)((int)(_3550.x) & 2)))) >> 1) + (int)(97));
      _3564 = 0.0f;
      _3565 = 0.0f;
      _3566 = 0.0f;
      _3567 = 0.0f;
    } else {
      _3562 = select(_3524, _3518, 0.0f);
      _3563 = _942;
      _3564 = _495;
      _3565 = _496;
      _3566 = _497;
      _3567 = _498;
    }
    _3570 = (_3563 == 40);
    _3574 = float(saturate(_206));
    _3575 = _3574 * _3574;
    _3576 = _3575 * _3575;
    _3577 = _3576 * _3576;
    _3579 = _bufferSizeAndInvSize.z;
    _3580 = _bufferSizeAndInvSize.w;
    _3588 = ((_3577 * _3577) * select(or(or((_942 == 29), or(_3538, _3539)), _3570), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_3579 * _105), (_3580 * _106)), 0.0f))).y);
    _3593 = _3546 - (_3588 * _3546);
    _3594 = (_3588 * (1.0f - _3547)) + _3547;
    _3595 = _3548 - (_3588 * _3548);
    _3597 = rsqrt(dot(float3(_3593, _3594, _3595), float3(_3593, _3594, _3595)));  // [sem: invLength]
    _3598 = _3593 * _3597;
    _3599 = _3594 * _3597;
    _3600 = _3595 * _3597;
    _3601 = (_3563 == 37);
    if (!_3601) {
      _3605 = select(or(_3524, (_3563 == 54)), 0.0f, _3518);
      if ((_3563 & -5) == 51) {
        _3614 = _3605;
        _3615 = saturate(((_3508 + _3507) + _3509) * 1.2f);  // [sem: expr_sat]
      } else {
        _3614 = _3605;
        _3615 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _3614 = 0.0f;
      _3615 = 1.0f;  // [sem: expr_sat]
    }
    _3621 = (0.7f / min(max(max(max(_3507, _3508), _3509), 0.01f), 0.7f)) * _3615;
    _3631 = (((_3621 * _3507) + -0.04f) * _3614) + 0.04f;
    _3632 = (((_3621 * _3508) + -0.04f) * _3614) + 0.04f;
    _3633 = (((_3621 * _3509) + -0.04f) * _3614) + 0.04f;
    _3634 = float(_3137);
    _3635 = _3563 & -2;
    _3636 = (_3635 == 64);
    _3639 = ((((int)(uint)(_3636)) & _2608) == 0);
    if (_3639) {
      _3652 = saturate(exp2((_3634 * _3634) * (_122 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3642 = _cavityParams.z;
      _3652 = select((_3642 > 0.0f), select(_187, 0.0f, _448), 1.0f);  // [sem: expr_sat]
    }
    _3653 = select(_2628, 1.0f, _3652);
    if (_3636) {
      _3659 = (_3653 * _3631);
      _3660 = (_3653 * _3632);
      _3661 = (_3653 * _3633);
    } else {
      _3659 = _3631;
      _3660 = _3632;
      _3661 = _3633;
    }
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
    float _rndx_spec_rough = _3517;
    if (SPECULAR_AA > 0.0f) {
      _rndx_spec_rough = NDFFilterRoughnessCS(float3(_3598, _3599, _3600), _3517, SPECULAR_AA);
    }
    _3662 = _rndx_spec_rough * _rndx_spec_rough;
    // RenoDX: <<< [Patch: MaterialSpecularAA]
    _3663 = _3662 * _3662;
    _3665 = ((uint)((int)(_3563) + (int)(-97)) < (uint)2);
    _3667 = select(_3665, 0.5f, (_3517 * 0.60009766f));
    _3668 = _3667 * _3667;
    _3669 = _3668 * _3668;
    _3670 = (_3563 == 108);
    _3673 = (_3563 == 98);
    bool __defer_3658_3686 = false;
    if (!or(_3673, or(_3670, (_3635 == 96)))) {
      if ((uint)((int)(_3563) + (int)(-105)) < (uint)2) {
        _3687 = _186;
        __defer_3658_3686 = true;
      } else {
        if ((uint)_3563 > (uint)11) {
          if (!or(((uint)_3563 < (uint)21), (_3563 == 107))) {
            _3687 = false;
            __defer_3658_3686 = true;
          } else {
            _3690 = false;
            _3691 = true;
          }
        } else {
          if (!(_3563 == 6)) {
            _3687 = false;
            __defer_3658_3686 = true;
          } else {
            _3690 = false;
            _3691 = true;
          }
        }
      }
    } else {
      _3687 = true;
      __defer_3658_3686 = true;
    }
    if (__defer_3658_3686) {
      _3690 = _3687;
      _3691 = (_3563 == 7);
    }
    _3696 = exp2(log2(float(_3146.w)) * 2.2f) * 1000.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    bool __branch_chain_3689;
    if (_3186) {
      __branch_chain_3689 = true;
    } else {
      _3699 = _moonDirection.y;
      if (_3185 > _3699) {
        __branch_chain_3689 = true;
      } else {
        __branch_chain_3689 = false;
      }
    }
    if (__branch_chain_3689) {
      _3702 = _sunDirection.x;
      _3703 = _sunDirection.z;
      _3708 = _3702;
      _3709 = _3185;
      _3710 = _3703;
    } else {
      _3705 = _moonDirection.x;
      _3706 = _moonDirection.z;
      _3708 = _3705;
      _3709 = _3699;
      _3710 = _3706;
    }
    _3711 = _3495 * _3499;
    _3712 = _3496 * _3499;
    _3713 = _3497 * _3499;
    _3714 = _3708 - _422;
    _3715 = _3709 - _423;
    _3716 = _3710 - _424;
    _3718 = rsqrt(dot(float3(_3714, _3715, _3716), float3(_3714, _3715, _3716)));  // [sem: invLength]
    _3719 = _3718 * _3714;
    _3720 = _3718 * _3715;
    _3721 = _3718 * _3716;
    _3722 = dot(float3(float(select(_980, _205, _3181)), float(select(_980, _206, _3182)), float(select(_980, _207, _3183))), float3(_3708, _3709, _3710));
    _3723 = dot(float3(_3598, _3599, _3600), float3(_3708, _3709, _3710));
    _3725 = saturate(dot(float3(_3598, _3599, _3600), float3(_1026, _1027, _1028)));  // [sem: expr_sat]
    _3727 = saturate(dot(float3(_3598, _3599, _3600), float3(_3719, _3720, _3721)));  // [sem: expr_sat]
    _3728 = dot(float3(_1026, _1027, _1028), float3(_3719, _3720, _3721));
    _3730 = saturate(dot(float3(_3708, _3709, _3710), float3(_3719, _3720, _3721)));  // [sem: expr_sat]
    _3731 = (_3635 == 66);
    _3732 = (_3563 == 52);
    _3733 = or(_3732, _3731);
    bool __defer_3707_4057 = false;
    if (_3733) {
      _3735 = max(0.05f, _3517);
      _3737 = _bevelParams.y;
      if (_3732) {
        _3741 = _globalLightParams.z;
        _3745 = _globalLightParams.w;
        _3750 = (((asfloat(_3741) * _3517) + _3737) + (asfloat(_3745) * float(_277)));
      } else {
        _3750 = _3737;
      }
      _3764 = _1947 + 1.0f;
      _3768 = (_937 * 7.0f) + 1.0f;
      _3773 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((((dot(float3(_417, _418, _419), float3(((_941 * _2631) - (_940 * _2632)), ((_939 * _2632) - (_941 * _2630)), ((_940 * _2630) - (_939 * _2631)))) * 2.0f) / _3764) * _3768), (((dot(float3(_417, _418, _419), float3(_939, _940, _941)) * 0.5f) / _3764) * _3768)), 0.0f);
      _3780 = saturate((_3517 * 2.0f) + (_937 * 0.5f));  // [sem: expr_sat]
      _3781 = _3773.x * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _3782 = _3773.y * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _3783 = _3773.z * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _3794 = dot(float3(_939, _940, _941), float3(_3708, _3709, _3710));
      _3795 = dot(float3(_939, _940, _941), float3(_1026, _1027, _1028));
      _3801 = cos(abs(asin(_3795) - asin(_3794)) * 0.5f);
      _3805 = _3708 - (_3794 * _939);
      _3806 = _3709 - (_3794 * _940);
      _3807 = _3710 - (_3794 * _941);
      _3811 = _1026 - (_3795 * _939);
      _3812 = _1027 - (_3795 * _940);
      _3813 = _1028 - (_3795 * _941);
      _3820 = rsqrt((dot(float3(_3811, _3812, _3813), float3(_3811, _3812, _3813)) * dot(float3(_3805, _3806, _3807), float3(_3805, _3806, _3807))) + 0.0001f) * dot(float3(_3805, _3806, _3807), float3(_3811, _3812, _3813));
      _3824 = sqrt(saturate((_3820 * 0.5f) + 0.5f));
      _3829 = _debugNormal.x;
      _3831 = _debugNormal.y;
      _3833 = _3735 * _3735;
      _3835 = _globalLightParams.y;
      _3840 = _variableRateShadingParams.z;
      _3842 = saturate(_3840 * _3833);  // [sem: expr_sat]
      _3843 = _variableRateShadingParams.w;
      _3845 = saturate(_3843 * _3833);  // [sem: expr_sat]
      _3846 = _3735 * 0.4f;
      _3847 = log2(_3507);
      _3848 = log2(_3508);
      _3849 = log2(_3509);
      _3853 = _3795 + _3794;
      _3854 = _3853 - (_3829 * _3750);
      _3855 = _3824 * 1.4142135f;
      _3856 = saturate(asfloat(_3835) * _3833) * _3855;
      _3858 = (_3854 * _3854) * -0.5f;
      _3864 = exp2((_3858 / (_3856 * _3856)) * 1.442695f) / (_3856 * 2.5066283f);
      _3870 = 1.0f - sqrt(saturate((dot(float3(_1026, _1027, _1028), float3(_3708, _3709, _3710)) * 0.5f) + 0.5f));
      _3871 = _3870 * _3870;
      _3877 = (_3824 * 0.25f) * (((_3871 * _3871) * (_3870 * 0.9534794f)) + 0.046520565f);
      if (_3563 == 66) {
        _3880 = (_3846 * _3846) * _3855;
        _3892 = (((exp2((_3858 / (_3880 * _3880)) * 1.442695f) / (_3880 * 2.5066283f)) + _3864) * _3877);
      } else {
        _3892 = (_3877 * _3864);
      }
      _3896 = _3853 - _3750;
      _3905 = 1.0f / ((1.19f / _3801) + (_3801 * 0.36f));
      _3910 = ((_3905 * (0.6f - (_3820 * 0.8f))) + 1.0f) * _3824;
      _3916 = 1.0f - (sqrt(saturate(1.0f - (_3910 * _3910))) * _3801);
      _3917 = _3916 * _3916;
      _3921 = 0.9534794f - ((_3917 * _3917) * (_3916 * 0.9534794f));
      _3922 = _3905 * _3910;
      _3927 = (sqrt(1.0f - (_3922 * _3922)) * 0.5f) / _3801;
      _3939 = ((_3921 * _3921) * (exp2((((_3896 * _3896) * -0.5f) / (_3842 * _3842)) * 1.442695f) / (_3842 * 2.5066283f))) * exp2(-5.741926f - (_3820 * 5.265837f));
      _3943 = _3853 - (_3831 * _3750);
      _3953 = 1.0f - (_3801 * 0.5f);
      _3954 = _3953 * _3953;
      _3958 = (_3954 * _3954) * (0.9534794f - (_3801 * 0.4767397f));
      _3960 = 0.9534794f - _3958;
      _3961 = 0.8f / _3801;
      _3977 = (((_3960 * _3960) * (_3958 + 0.046520565f)) * (exp2((((_3943 * _3943) * -0.5f) / (_3845 * _3845)) * 1.442695f) / (_3845 * 2.5066283f))) * exp2((_3820 * 24.525816f) + -24.208424f);
      _3984 = saturate(_3723);  // [sem: _3723_sat]
      _3994 = -0.0f - _3984;
      _4005 = saturate((_3723 + 1.0f) * 0.25f);  // [sem: expr_sat]
      _4010 = max(0.001f, dot(float3(_3507, _3508, _3509), float3(0.3f, 0.59f, 0.11f)));
      _4029 = ((((1.0f - abs(_3723)) - _4005) * 0.33f) + _4005) * 0.07957747f;
      _4031 = (exp2(log2(_3507 / _4010) * (1.0f - _3504)) * _4029) * sqrt(_3507);
      _4033 = (exp2(log2(_3508 / _4010) * (1.0f - _3505)) * _4029) * sqrt(_3508);
      _4035 = (exp2(log2(_3509 / _4010) * (1.0f - _3506)) * _4029) * sqrt(_3509);
      _4042 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_3977 * exp2(log2(exp2(_3847)) * _3961)) + (_3939 * exp2(_3927 * _3847))) * _3994)))));
      _4043 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_3977 * exp2(log2(exp2(_3848)) * _3961)) + (_3939 * exp2(_3927 * _3848))) * _3994)))));
      _4044 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_3977 * exp2(log2(exp2(_3849)) * _3961)) + (_3939 * exp2(_3927 * _3849))) * _3994)))));
      _4054 = -0.0f - min(0.0f, ((_3504 * 0.31830987f) * min(0.0f, (-0.0f - ((_3892 * (lerp(_3781, 1.0f, _3780))) * _3984)))));
      _4055 = -0.0f - min(0.0f, ((_3505 * 0.31830987f) * min(0.0f, (-0.0f - ((_3892 * (lerp(_3782, 1.0f, _3780))) * _3984)))));
      _4056 = -0.0f - min(0.0f, ((_3506 * 0.31830987f) * min(0.0f, (-0.0f - ((_3892 * (lerp(_3783, 1.0f, _3780))) * _3984)))));
      if (!_3731) {
        _4058 = _4042;
        _4059 = _4043;
        _4060 = _4044;
        _4061 = _4054;
        _4062 = _4055;
        _4063 = _4056;
        _4064 = _4031;
        _4065 = _4033;
        _4066 = _4035;
        __defer_3707_4057 = true;
      } else {
        _4522 = _3728;
        _4523 = _3727;
        _4524 = _4042;
        _4525 = _4043;
        _4526 = _4044;
        _4527 = _4054;
        _4528 = _4055;
        _4529 = _4056;
        _4530 = _4031;
        _4531 = _4033;
        _4532 = _4035;
      }
    } else {
      _4058 = 0.0f;
      _4059 = 0.0f;
      _4060 = 0.0f;
      _4061 = 0.0f;
      _4062 = 0.0f;
      _4063 = 0.0f;
      _4064 = 0.0f;
      _4065 = 0.0f;
      _4066 = 0.0f;
      __defer_3707_4057 = true;
    }
    if (__defer_3707_4057) {
      if (!_3732) {
        _4068 = (_3563 == 33);
        _4069 = (_3563 == 53);
        _4070 = or(_4068, _4069);
        bool __defer_4067_4237 = false;
        if (_4070) {
          _4077 = _effectiveMetallicForVelvet;
          _4085 = (saturate(_3722) * 0.31830987f) * (((saturate(1.0f - _4077) + -1.0f) * _3567) + 1.0f);
          _4091 = max(dot(float3(_3507, _3508, _3509), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _4092 = sqrt(_3507);
          _4093 = sqrt(_3508);
          _4094 = sqrt(_3509);
          _4095 = _4092 - _4091;
          _4096 = _4093 - _4091;
          _4097 = _4094 - _4091;
          _4104 = saturate(1.0f - (pow(_3725, 4.0f)));  // [sem: expr_sat]
          _4117 = (((_4096 * _3564) + _4091) + ((_4096 * (_3567 - _3564)) * _4104)) * _3565;
          _4120 = saturate(1.0f - saturate(_3728));  // [sem: expr_sat]
          _4121 = _4120 * _4120;
          _4123 = (_4121 * _4121) * _4120;
          _4126 = _4123 * saturate(_4117 * 50.0f);
          _4127 = 1.0f - _4123;
          _4128 = _4127 * _3565;
          _4132 = (_4128 * (((_4095 * _3564) + _4091) + (_4104 * (_4095 * (_3567 - _3564))))) + _4126;
          _4133 = (_4127 * _4117) + _4126;
          _4134 = (_4128 * (((_4097 * _3564) + _4091) + ((_4097 * (_3567 - _3564)) * _4104))) + _4126;
          _4135 = min(_3727, 0.9999f);
          _4136 = _4135 * _4135;
          _4137 = 1.0f - _4136;
          _4149 = (((exp2(((-0.0f - _4136) / (_4137 * _3663)) * 1.442695f) * 4.0f) / (_4137 * _4137)) + 1.0f) / ((_3663 * 12.566371f) + 3.1415927f);
          _4153 = ((_3725 + _3723) - (_3725 * _3723)) * 4.0f;
          _4157 = (_4132 * _4149) / _4153;
          _4158 = (_4133 * _4149) / _4153;
          _4159 = (_4134 * _4149) / _4153;
          _4160 = 1.0f - _3662;
          _4172 = (((_3727 * _3663) - _3727) * _3727) + 1.0f;
          _4176 = (_3663 / ((_4172 * _4172) * 3.1415927f)) * (0.5f / ((((_3725 * _4160) + _3662) * _3722) + (_3725 * ((_3722 * _4160) + _3662))));
          _4192 = saturate(_3723);  // [sem: _3723_sat]
          _4197 = (_3566 * 1.5f) + 2.5f;
          _4198 = _4197 * _4197;
          _4208 = (max(0.0f, (0.3f - _3722)) * 0.25f) * ((exp2(_4198 * -0.48089835f) * 3.0f) + exp2(_4198 * -1.442695f));
          _4233 = (((1.0f - _3567) * 0.4774648f) * saturate(_3566)) * saturate((pow(_3727, 4.0f)) * exp2(log2(saturate(1.0f - abs(_3722))) * 3.0f));
          _4238 = (_4233 * _4092);
          _4239 = (_4233 * _4093);
          _4240 = (_4233 * _4094);
          _4241 = ((((max((_4176 * _4132), 0.0f) - _4157) * _3564) + _4157) * _4192);
          _4242 = ((((max((_4176 * _4133), 0.0f) - _4158) * _3564) + _4158) * _4192);
          _4243 = ((((max((_4176 * _4134), 0.0f) - _4159) * _3564) + _4159) * _4192);
          _4244 = (((_4092 * _3504) * _4208) + _4085);
          _4245 = (((_4093 * _3505) * _4208) + _4085);
          _4246 = (((_4094 * _3506) * _4208) + _4085);
          __defer_4067_4237 = true;
        } else {
          if (or((_3722 > 0.0f), (_3723 > 0.0f))) {
            _4238 = 0.0f;
            _4239 = 0.0f;
            _4240 = 0.0f;
            _4241 = 0.0f;
            _4242 = 0.0f;
            _4243 = 0.0f;
            _4244 = 0.0f;
            _4245 = 0.0f;
            _4246 = 0.0f;
            __defer_4067_4237 = true;
          } else {
            _4522 = _3728;
            _4523 = _3727;
            _4524 = _4058;
            _4525 = _4059;
            _4526 = _4060;
            _4527 = _4061;
            _4528 = _4062;
            _4529 = _4063;
            _4530 = _4064;
            _4531 = _4065;
            _4532 = _4066;
          }
        }
        if (__defer_4067_4237) {
          if (!_4068) {
            bool __defer_4247_4409 = false;
            if (_4069) {
              _4410 = _4061;
              _4411 = _4062;
              _4412 = _4063;
              _4413 = _4064;
              _4414 = _4065;
              _4415 = _4066;
              __defer_4247_4409 = true;
            } else {
              _4249 = saturate(_3722);  // [sem: _3722_sat]
              _4250 = 1.0f - _3663;
              _4251 = 1.0f - _3730;
              _4252 = _4251 * _4251;
              _4255 = ((_4252 * _4252) * _4251) + _3730;
              _4256 = 1.0f - _4249;
              _4257 = _4256 * _4256;
              _4262 = 1.0f - _3725;
              _4263 = _4262 * _4262;
              // RenoDX: >>> [Patch: MaterialDiffuseBRDF] [Version: 1.16.00]
              // Description: Replaces the vanilla direct-light diffuse scalar with the RenoDX diffuse BRDF
              //              when a non-default diffuse model is selected. The vanilla expression is a
              //              Lambert term with a fitted multi-scatter/retro-reflection correction; the
              //              replacement is an energy-conserving rough-diffuse model that additionally depends
              //              on the light-view angle, which keeps rough dielectrics from losing energy at
              //              grazing angles. The shader clones this direct-lighting maths into several
              //              mutually exclusive material branches, so this block is repeated in each clone and
              //              at most one copy runs per pixel. With DIFFUSE_BRDF_MODE below 1 the else branch
              //              runs the vanilla expression unchanged.
              // 2.05.00 port: the native has this maths once now. Up to 2.04 this hook sat in a clone the game
              //               never reaches; (_3733 && !_4070) is that clone's condition and keeps the hook off here
              //               as before.
              if (DIFFUSE_BRDF_MODE >= 1.0f && (_3733 && !_4070)) {
                float _eon_LdotV = dot(float3(_3708, _3709, _3710), float3(_1026, _1027, _1028));
                _4290 = _4249 * EON_DiffuseScalar(_4249, _3725, _eon_LdotV, _3517);
              } else {
                _4290 = (_4249 * 0.31830987f) * ((((_3730 * ((((_4250 * 34.5f) + -59.0f) * _4250) + 24.5f)) * exp2(-0.0f - (max(((_4250 * 73.2f) + -21.2f), 8.9f) * sqrt(_3727)))) + _4255) + ((((1.0f - ((_4257 * _4257) * (_4256 * 0.75f))) * (1.0f - ((_4263 * _4263) * (_4262 * 0.75f)))) - _4255) * saturate((_4250 * 2.2f) + -0.5f)));
              }
              // RenoDX: <<< [Patch: MaterialDiffuseBRDF]
              _4293 = saturate(1.0f - saturate(_3728));  // [sem: expr_sat]
              _4294 = _4293 * _4293;
              _4296 = (_4294 * _4294) * _4293;
              _4299 = _4296 * saturate(_3660 * 50.0f);
              _4300 = 1.0f - _4296;
              _4304 = (_4300 * _3659) + _4299;
              _4305 = (_4300 * _3660) + _4299;
              _4306 = (_4300 * _3661) + _4299;
              if (!(_3563 == 29)) {
                _4308 = saturate(_3723);  // [sem: _3723_sat]
                _4309 = 1.0f - _3662;
                _4321 = (((_3727 * _3663) - _3727) * _3727) + 1.0f;
                _4325 = (_3663 / ((_4321 * _4321) * 3.1415927f)) * (0.5f / ((((_3725 * _4309) + _3662) * _3723) + (_3725 * ((_3723 * _4309) + _3662))));
                _4336 = (max((_4325 * _4304), 0.0f) * _4308);
                _4337 = (max((_4325 * _4305), 0.0f) * _4308);
                _4338 = (max((_4325 * _4306), 0.0f) * _4308);
              } else {
                _4336 = 0.0f;
                _4337 = 0.0f;
                _4338 = 0.0f;
              }
              // RenoDX: >>> [Patch: MaterialSmoothTerminator] [Version: 1.18.00]
              // Description: Softens the geometric shadow terminator after this direct-light clone has
              //              resolved its diffuse scalar and specular RGB. The shared factor multiplies
              //              all four outputs at the clone's common post-specular boundary so the direct
              //              lighting response remains consistent across material branches. The entire
              //              mutation is gated; at zero no output is written.
              // 2.05.00 port: up to 2.04 this copy sat in a clone the game never reaches. (_3733 && _4070) is that clone's
              //               condition and keeps the copy off as before. The copy that runs has no such
              //               condition, so removing this one would apply the factor twice.
              if (SMOOTH_TERMINATOR > 0.0f && (_3733 && _4070)) {
                float _rndx_c2 = CallistoSmoothTerminator(_4249, _3730, _3727, SMOOTH_TERMINATOR, 0.5f);
                _4290 *= _rndx_c2;
                _4336 *= _rndx_c2;
                _4337 *= _rndx_c2;
                _4338 *= _rndx_c2;
              }
              // RenoDX: <<< [Patch: MaterialSmoothTerminator]
              // RenoDX: >>> [Patch: MaterialDiffraction] [Version: 1.16.00]
              // Description: Two optional direct-light hooks share this branch's diffuse scalar and specular
              //              RGB, so they are kept adjacent in one block per branch clone.
              //              MaterialDiffraction adds a wavelength-dependent tint and speckle to specular
              //              highlights on materials with a metal/specular weight, approximating the
              //              iridescence of finely structured surfaces that a single-lobe GGX cannot produce;
              //              it is blended by the material weight so dielectrics are unaffected.
              //              MaterialSmoothTerminator scales both diffuse and specular near the shadow
              //              terminator to soften the hard band a pure N.L lobe leaves on curved geometry.
              //              The shader clones this direct-lighting maths into several mutually exclusive
              //              material branches, so this block is repeated in each clone and at most one copy
              //              runs per pixel. Each hook has its own gate (DIFFRACTION, SMOOTH_TERMINATOR); at 0
              //              neither executes.
              // 2.05.00 port: the native has this maths once now. Up to 2.04 this hook sat in a clone the game
              //               never reaches; (_3733 && !_4070) is that clone's condition and keeps the hook off here
              //               as before.
              if (DIFFRACTION > 0.0f && (_3733 && !_4070) && _3614 > 0.0f) {
                float3 _rndx_dShift = DiffractionShiftAndSpeckleCS(
                    _3727, _3725, _rndx_spec_rough,
                    float2(_100, _102), _122,
                    float3(_3719, _3720, _3721),
                    float3(_3598, _3599, _3600),
                    float3(_3507, _3508, _3509));
                float3 _rndx_dMod = lerp(1.0f, _rndx_dShift, DIFFRACTION * _3614);
                _4336 *= _rndx_dMod.x;
                _4337 *= _rndx_dMod.y;
                _4338 *= _rndx_dMod.z;
              }
              // 2.05.00 port: up to 2.04 this copy sat in a clone the game never reaches. (_3733 && !_4070) is that clone's
              //               condition and keeps the copy off as before. The copy that runs has no such
              //               condition, so removing this one would apply the factor twice.
              if (SMOOTH_TERMINATOR > 0.0f && (_3733 && !_4070)) {
                float _rndx_c2 = CallistoSmoothTerminator(_4249, _3730, _3727, SMOOTH_TERMINATOR, 0.5f);
                _4290 *= _rndx_c2;
                _4336 *= _rndx_c2;
                _4337 *= _rndx_c2;
                _4338 *= _rndx_c2;
              }
              // RenoDX: <<< [Patch: MaterialDiffraction]
              // RenoDX: >>> [Patch: MaterialSmoothTerminator] [Version: 1.18.00]
              // Description: Softens the geometric shadow terminator after this direct-light clone has
              //              resolved its diffuse scalar and specular RGB. The shared factor multiplies
              //              all four outputs at the clone's common post-specular boundary so the direct
              //              lighting response remains consistent across material branches. The entire
              //              mutation is gated; at zero no output is written.
              // 2.05.00 port: up to 2.04 this copy sat in a clone the game never reaches. (!_3733 && _4070) is that clone's
              //               condition and keeps the copy off as before. The copy that runs has no such
              //               condition, so removing this one would apply the factor twice.
              if (SMOOTH_TERMINATOR > 0.0f && (!_3733 && _4070)) {
                float _rndx_c2 = CallistoSmoothTerminator(_4249, _3730, _3727, SMOOTH_TERMINATOR, 0.5f);
                _4290 *= _rndx_c2;
                _4336 *= _rndx_c2;
                _4337 *= _rndx_c2;
                _4338 *= _rndx_c2;
              }
              // RenoDX: <<< [Patch: MaterialSmoothTerminator]
              // RenoDX: >>> [Patch: MaterialSmoothTerminator] [Version: 1.18.00]
              // Description: Softens the geometric shadow terminator after this direct-light clone has
              //              resolved its diffuse scalar and specular RGB. The shared factor multiplies
              //              all four outputs at the clone's common post-specular boundary so the direct
              //              lighting response remains consistent across material branches. The entire
              //              mutation is gated; at zero no output is written.
              if (SMOOTH_TERMINATOR > 0.0f) {
                float _rndx_c2 = CallistoSmoothTerminator(_4249, _3730, _3727, SMOOTH_TERMINATOR, 0.5f);
                _4290 *= _rndx_c2;
                _4336 *= _rndx_c2;
                _4337 *= _rndx_c2;
                _4338 *= _rndx_c2;
              }
              // RenoDX: <<< [Patch: MaterialSmoothTerminator]
              bool __defer_4335_4381 = false;
              bool __defer_4335_4376 = false;
              if (_3636) {
                if (_3563 == 65) {
                  _4382 = _4336;
                  _4383 = _4337;
                  _4384 = _4338;
                  __defer_4335_4381 = true;
                } else {
                  _4346 = 1.0f - _3668;
                  _4358 = (((_3727 * _3669) - _3727) * _3727) + 1.0f;
                  _4362 = (_3669 / ((_4358 * _4358) * 3.1415927f)) * (0.5f / ((((_3725 * _4346) + _3668) * _3723) + (_3725 * ((_3723 * _4346) + _3668))));
                  _4369 = saturate(_3723) * 0.39990234f;
                  _4377 = ((max((_4362 * _4304), 0.0f) * _4369) + (_4336 * 0.60009766f));
                  _4378 = ((max((_4362 * _4305), 0.0f) * _4369) + (_4337 * 0.60009766f));
                  _4379 = ((max((_4362 * _4306), 0.0f) * _4369) + (_4338 * 0.60009766f));
                  __defer_4335_4376 = true;
                }
              } else {
                _4377 = _4336;
                _4378 = _4337;
                _4379 = _4338;
                __defer_4335_4376 = true;
              }
              if (__defer_4335_4376) {
                if (_3563 == 65) {
                  _4382 = _4377;
                  _4383 = _4378;
                  _4384 = _4379;
                  __defer_4335_4381 = true;
                } else {
                  _4410 = _4377;
                  _4411 = _4378;
                  _4412 = _4379;
                  _4413 = _4290;
                  _4414 = _4290;
                  _4415 = _4290;
                  __defer_4247_4409 = true;
                }
              }
              if (__defer_4335_4381) {
                _4386 = _exposure2.x;
                _4387 = max(1e-06f, _4386);
                _4396 = ((_4249 * 50.265484f) * (pow(_3725, 16.0f))) / (((_4387 * _4387) * 1e+06f) + 1.0f);
                _4483 = ((((_4396 * _3507) - _4290) * _3562) + _4290);
                _4484 = ((((_4396 * _3508) - _4290) * _3562) + _4290);
                _4485 = ((((_4396 * _3509) - _4290) * _3562) + _4290);
                _4486 = _3728;
                _4487 = _3727;
                _4488 = _4382;
                _4489 = _4383;
                _4490 = _4384;
              }
            }
            if (__defer_4247_4409) {
              if (or(_3601, (_3563 == 54))) {
                _4420 = dot(float3(_1026, _1027, _1028), float3(_3598, _3599, _3600)) * 2.0f;
                _4424 = _1026 - (_4420 * _3598);
                _4425 = _1027 - (_4420 * _3599);
                _4426 = _1028 - (_4420 * _3600);
                _4427 = _3708 - _4424;
                _4428 = _3709 - _4425;
                _4429 = _3710 - _4426;
                _4431 = rsqrt(dot(float3(_4427, _4428, _4429), float3(_4427, _4428, _4429)));  // [sem: invLength]
                _4432 = _4427 * _4431;
                _4433 = _4428 * _4431;
                _4434 = _4429 * _4431;
                _4435 = -0.0f - _4424;
                _4436 = -0.0f - _4425;
                _4437 = -0.0f - _4426;
                _4439 = saturate(dot(float3(_3598, _3599, _3600), float3(_4435, _4436, _4437)));  // [sem: expr_sat]
                _4441 = saturate(dot(float3(_3598, _3599, _3600), float3(_4432, _4433, _4434)));  // [sem: expr_sat]
                _4443 = saturate(_3723);  // [sem: _3723_sat]
                _4454 = 1.0f - ((_4441 * _4441) * 0.9f);
                _4457 = (0.03183099f / (_4454 * _4454)) * (0.5f / ((((_4439 * 0.9f) + 0.1f) * _3723) + (_4439 * ((_3723 * 0.9f) + 0.1f))));
                _4483 = _4413;
                _4484 = _4414;
                _4485 = _4415;
                _4486 = dot(float3(_4435, _4436, _4437), float3(_4432, _4433, _4434));
                _4487 = _4441;
                _4488 = (((float(half(max((_4457 * _3507), 0.0f) * _4443)) - _4410) * 0.875f) + _4410);
                _4489 = (((float(half(max((_4457 * _3508), 0.0f) * _4443)) - _4411) * 0.875f) + _4411);
                _4490 = (((float(half(max((_4457 * _3509), 0.0f) * _4443)) - _4412) * 0.875f) + _4412);
              } else {
                _4483 = _4413;
                _4484 = _4414;
                _4485 = _4415;
                _4486 = _3728;
                _4487 = _3727;
                _4488 = _4410;
                _4489 = _4411;
                _4490 = _4412;
              }
            }
          } else {
            _4483 = _4064;
            _4484 = _4065;
            _4485 = _4066;
            _4486 = _3728;
            _4487 = _3727;
            _4488 = _4061;
            _4489 = _4062;
            _4490 = _4063;
          }
          _4512 = select(_4070, _4241, _4488) * _3504;
          _4513 = select(_4070, _4242, _4489) * _3505;
          _4514 = select(_4070, _4243, _4490) * _3506;
          _4522 = _4486;
          _4523 = _4487;
          _4524 = select(_4070, 0.0f, _4058);
          _4525 = select(_4070, 0.0f, _4059);
          _4526 = select(_4070, 0.0f, _4060);
          _4527 = select(_4070, (_4512 + _4238), _4512);
          _4528 = select(_4070, (_4513 + _4239), _4513);
          _4529 = select(_4070, (_4514 + _4240), _4514);
          _4530 = (select(_4070, _4244, (-0.0f - min(-0.0f, (-0.0f - _4483)))) * _3504);
          _4531 = (select(_4070, _4245, (-0.0f - min(-0.0f, (-0.0f - _4484)))) * _3505);
          _4532 = (select(_4070, _4246, (-0.0f - min(-0.0f, (-0.0f - _4485)))) * _3506);
        }
      } else {
        _4522 = _3728;
        _4523 = _3727;
        _4524 = _4058;
        _4525 = _4059;
        _4526 = _4060;
        _4527 = _4061;
        _4528 = _4062;
        _4529 = _4063;
        _4530 = _4064;
        _4531 = _4065;
        _4532 = _4066;
      }
    }
    if (_3691) {
      _4536 = max(0.0f, (0.3f - _3722)) * 0.23190688f;
      _4544 = ((_4536 * _3504) + _4530);
      _4545 = ((_4536 * _3505) + _4531);
      _4546 = ((_4536 * _3506) + _4532);
    } else {
      _4544 = _4530;
      _4545 = _4531;
      _4546 = _4532;
    }
    if (_3570) {
      _4550 = max(0.0f, (0.3f - _3722)) * 0.23190688f;
      _4558 = ((_4550 * _3504) + _4544);
      _4559 = ((_4550 * _3505) + _4545);
      _4560 = ((_4550 * _3506) + _4546);
    } else {
      _4558 = _4544;
      _4559 = _4545;
      _4560 = _4546;
    }
    _4562 = 1.0f - (_4522 * 0.85f);
    bool __defer_4557_4924 = false;
    bool __defer_4557_4911 = false;
    bool __defer_4557_4897 = false;
    if (_3636) {
      _4566 = max(4.0f, _3696);
      _4567 = _4566 * _4566;
      _4569 = exp2(_4567 * -225.4211f);
      _4574 = exp2(_4567 * -29.807749f);
      _4582 = exp2(_4567 * -7.7149463f);
      _4588 = exp2(_4567 * -2.5444357f);
      _4590 = _4588 * 0.007f;
      _4595 = exp2(_4567 * -0.72497237f);
      _4610 = saturate(dot(float3(_3708, _3709, _3710), float3((-0.0f - _2630), (-0.0f - _2631), (-0.0f - _2632))) + 0.3f) * 0.31830987f;
      _4898 = ((_4610 * ((((((_4574 * 0.1f) + (_4569 * 0.233f)) + (_4582 * 0.118f)) + (_4588 * 0.113f)) + (_4595 * 0.358f)) + (exp2(_4567 * -0.19469568f) * 0.078f))) + _4558);
      _4899 = ((_4610 * (((((_4574 * 0.336f) + (_4569 * 0.455f)) + (_4582 * 0.198f)) + _4590) + (_4595 * 0.004f))) + _4559);
      _4900 = ((_4610 * (((_4574 * 0.344f) + (_4569 * 0.649f)) + _4590)) + _4560);
      __defer_4557_4897 = true;
    } else {
      bool __defer_4617_4878 = false;
      if (_3733) {
        _4620 = dot(float3(_3507, _3508, _3509), float3(0.212671f, 0.71516f, 0.072169f)) * _3501;
        _4623 = _4620 + (_3503 - (_4620 * _3503));
        _4630 = (pow(_3504, 1.2f));
        _4631 = (pow(_3505, 1.2f));
        _4632 = (pow(_3506, 1.2f));
        _4638 = saturate(abs(dot(float3(_3708, _3709, _3710), float3(_939, _940, _941))));  // [sem: expr_sat]
        _4647 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_4638, _3517, saturate(sqrt(sqrt(_3507)))), 0.0f);
        _4650 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_4638, _3517, saturate(sqrt(sqrt(_3508)))), 0.0f);
        _4653 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_4638, _3517, saturate(sqrt(sqrt(_3509)))), 0.0f);
        _4662 = min(0.99f, _4647.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4663 = min(0.99f, _4650.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4664 = min(0.99f, _4653.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4665 = min(0.99f, _4647.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4666 = min(0.99f, _4650.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4667 = min(0.99f, _4653.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _4668 = _4662 * _4662;
        _4669 = _4663 * _4663;
        _4670 = _4664 * _4664;
        _4671 = _4665 * _4665;
        _4672 = _4666 * _4666;
        _4673 = _4667 * _4667;
        _4674 = _4671 * _4665;
        _4675 = _4672 * _4666;
        _4676 = _4673 * _4667;
        _4677 = 1.0f - _4668;
        _4678 = 1.0f - _4669;
        _4679 = 1.0f - _4670;
        _4689 = _4677 * _4677;
        _4690 = _4678 * _4678;
        _4691 = _4679 * _4679;
        _4692 = _4689 * _4677;
        _4693 = _4690 * _4678;
        _4694 = _4691 * _4679;
        _4702 = min(max(_3517, 0.18f), 0.6f);
        _4703 = _4702 * _4702;
        _4704 = _4703 * 0.25f;
        _4705 = _4703 * 4.0f;
        _4707 = (_4663 + _4662) + _4664;
        _4708 = _4662 / _4707;
        _4709 = _4663 / _4707;
        _4710 = _4664 / _4707;
        _4711 = dot(float3(_4703, _4704, _4705), float3(_4708, _4709, _4710));
        _4712 = _4711 * _4711;
        _4716 = (asin(min(max(dot(float3(_939, _940, _941), float3(_1026, _1027, _1028)), -1.0f), 1.0f)) + asin(min(max(dot(float3(_939, _940, _941), float3(_3708, _3709, _3710)), -1.0f), 1.0f))) * 0.5f;
        _4717 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_4708, _4709, _4710));
        _4727 = _4717 * _4717;
        _4750 = (_4666 + _4665) + _4667;
        _4754 = dot(float3(_4703, _4704, _4705), float3((_4665 / _4750), (_4666 / _4750), (_4667 / _4750)));
        _4758 = sqrt((_4754 * _4754) + (_4712 * 2.0f));
        _4776 = (_4754 * 3.0f) + (_4711 * 2.0f);
        _4783 = (((_4674 + _4665) * ((_4668 * 0.7f) + 1.0f)) * _4758) / ((_4776 * _4674) + _4665);
        _4784 = (((_4675 + _4666) * ((_4669 * 0.7f) + 1.0f)) * _4758) / ((_4776 * _4675) + _4666);
        _4785 = (((_4676 + _4667) * ((_4670 * 0.7f) + 1.0f)) * _4758) / ((_4776 * _4676) + _4667);
        _4789 = _4716 - (((_4727 * (((_4668 * 4.0f) * _4671) + (_4689 * 2.0f))) * (1.0f - ((_4671 * 2.0f) / _4689))) / _4692);
        _4796 = _4716 - (((_4727 * (((_4669 * 4.0f) * _4672) + (_4690 * 2.0f))) * (1.0f - ((_4672 * 2.0f) / _4690))) / _4693);
        _4803 = _4716 - (((_4727 * (((_4670 * 4.0f) * _4673) + (_4691 * 2.0f))) * (1.0f - ((_4673 * 2.0f) / _4691))) / _4694);
        _4811 = (1.0f - _937) * 2.1f;
        _4832 = (_937 * 0.31830987f) * saturate(_3722);
        _4879 = _4630;
        _4880 = _4631;
        _4881 = _4632;
        _4882 = (((_4623 * _3711) * _4630) * ((((((_4674 * _4668) / _4692) + ((_4665 * _4668) / _4677)) * _4811) * exp2((((_4789 * _4789) * -0.5f) / ((_4783 * _4783) + _4712)) * 1.442695f)) + _4524));
        _4883 = (((_4623 * _3712) * _4631) * ((((((_4675 * _4669) / _4693) + ((_4666 * _4669) / _4678)) * _4811) * exp2((((_4796 * _4796) * -0.5f) / ((_4784 * _4784) + _4712)) * 1.442695f)) + _4525));
        _4884 = (((_4623 * _3713) * _4632) * ((((((_4676 * _4670) / _4694) + ((_4667 * _4670) / _4679)) * _4811) * exp2((((_4803 * _4803) * -0.5f) / ((_4785 * _4785) + _4712)) * 1.442695f)) + _4526));
        _4885 = (_4832 * _4630);
        _4886 = (_4832 * _4631);
        _4887 = (_4832 * _4632);
        __defer_4617_4878 = true;
      } else {
        if (_3690) {
          if (_3563 == 97) {
            _4925 = ((_4527 * _3711) * _3504);
            _4926 = ((_4528 * _3712) * _3505);
            _4927 = ((_4529 * _3713) * _3506);
            _4928 = (_4558 * _3711);
            _4929 = (_4559 * _3712);
            _4930 = (_4560 * _3713);
            _4931 = _4524;
            _4932 = _4525;
            _4933 = _4526;
            _4934 = _3504;
            _4935 = _3505;
            _4936 = _3506;
            __defer_4557_4924 = true;
          } else {
            if ((uint)((int)(_3563) + (int)(-105)) < (uint)2) {
              _4879 = _3504;
              _4880 = _3505;
              _4881 = _3506;
              _4882 = _4524;
              _4883 = _4525;
              _4884 = _4526;
              _4885 = _4558;
              _4886 = _4559;
              _4887 = _4560;
              __defer_4617_4878 = true;
            } else {
              if (!(_3696 >= 999.9f)) {
                _4863 = ((max(0.002f, _3696) * 0.4f) / ((_3562 * 100.0f) + 0.1f));
              } else {
                _4863 = 1000.0f;
              }
              _4864 = _4863 * _4863;
              _4874 = (((_3562 * 0.25f) * (0.022082746f / (_4562 * _4562))) * max(0.0f, (0.3f - _3722))) * ((exp2(_4864 * -0.48089835f) * 3.0f) + exp2(_4864 * -1.442695f));
              _4898 = (_4874 + _4558);
              _4899 = (_4874 + _4559);
              _4900 = (_4874 + _4560);
              __defer_4557_4897 = true;
            }
          }
        } else {
          _4898 = _4558;
          _4899 = _4559;
          _4900 = _4560;
          __defer_4557_4897 = true;
        }
      }
      if (__defer_4617_4878) {
        _4912 = ((_4527 * _3711) * _4879);
        _4913 = ((_4528 * _3712) * _4880);
        _4914 = ((_4529 * _3713) * _4881);
        _4915 = (_4885 * _3711);
        _4916 = (_4886 * _3712);
        _4917 = (_4887 * _3713);
        _4918 = _4882;
        _4919 = _4883;
        _4920 = _4884;
        _4921 = _4879;
        _4922 = _4880;
        _4923 = _4881;
        __defer_4557_4911 = true;
      }
    }
    if (__defer_4557_4897) {
      _4901 = _4898 * _3711;
      _4902 = _4899 * _3712;
      _4903 = _4900 * _3713;
      _4905 = (_4527 * _3711) * _3504;
      _4907 = (_4528 * _3712) * _3505;
      _4909 = (_4529 * _3713) * _3506;
      bool __branch_chain_4897;
      if (_3563 == 97) {
        _4925 = _4905;
        _4926 = _4907;
        _4927 = _4909;
        _4928 = _4901;
        _4929 = _4902;
        _4930 = _4903;
        _4931 = _4524;
        _4932 = _4525;
        _4933 = _4526;
        _4934 = _3504;
        _4935 = _3505;
        _4936 = _3506;
        __branch_chain_4897 = true;
      } else {
        _4912 = _4905;
        _4913 = _4907;
        _4914 = _4909;
        _4915 = _4901;
        _4916 = _4902;
        _4917 = _4903;
        _4918 = _4524;
        _4919 = _4525;
        _4920 = _4526;
        _4921 = _3504;
        _4922 = _3505;
        _4923 = _3506;
        if (_3673) {
          _4925 = _4912;
          _4926 = _4913;
          _4927 = _4914;
          _4928 = _4915;
          _4929 = _4916;
          _4930 = _4917;
          _4931 = _4918;
          _4932 = _4919;
          _4933 = _4920;
          _4934 = _4921;
          _4935 = _4922;
          _4936 = _4923;
          __branch_chain_4897 = true;
        } else {
          _5066 = _4915;
          _5067 = _4916;
          _5068 = _4917;
          _5069 = _4918;
          _5070 = _4919;
          _5071 = _4920;
          _5072 = _4912;
          _5073 = _4913;
          _5074 = _4914;
          __branch_chain_4897 = false;
        }
      }
      if (__branch_chain_4897) {
        __defer_4557_4924 = true;
      }
    }
    if (__defer_4557_4911) {
      if (_3673) {
        _4925 = _4912;
        _4926 = _4913;
        _4927 = _4914;
        _4928 = _4915;
        _4929 = _4916;
        _4930 = _4917;
        _4931 = _4918;
        _4932 = _4919;
        _4933 = _4920;
        _4934 = _4921;
        _4935 = _4922;
        _4936 = _4923;
        __defer_4557_4924 = true;
      } else {
        _5066 = _4915;
        _5067 = _4916;
        _5068 = _4917;
        _5069 = _4918;
        _5070 = _4919;
        _5071 = _4920;
        _5072 = _4912;
        _5073 = _4913;
        _5074 = _4914;
      }
    }
    if (__defer_4557_4924) {
      if (and((_122 < 1000.0f), (_3138 == 0.0h))) {
        if (!(abs(_2631) > 0.99f)) {
          _4944 = -0.0f - _2632;
          _4946 = rsqrt(dot(float3(_4944, 0.0f, _2630), float3(_4944, 0.0f, _2630)));  // [sem: invLength]
          _4950 = (_4946 * _4944);
          _4951 = (_4946 * _2630);
        } else {
          _4950 = 1.0f;
          _4951 = 0.0f;
        }
        _4953 = -0.0f - (_2631 * _4951);
        _4956 = (_4951 * _2630) - (_4950 * _2632);
        _4957 = _4950 * _2631;
        _4959 = rsqrt(dot(float3(_4953, _4956, _4957), float3(_4953, _4956, _4957)));  // [sem: invLength]
        _4967 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_4950, 0.0f, _4951), float3(_3289, _3290, _3292)), dot(float3((_4959 * _4953), (_4956 * _4959), (_4959 * _4957)), float3(_3289, _3290, _3292))), 0.0f);
        _4971 = _4967.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _4972 = _4967.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _4973 = _4967.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _4975 = rsqrt(dot(float3(_4971, _4972, _4973), float3(_4971, _4972, _4973)));  // [sem: invLength]
        _4979 = (_4971 * _4975) + _3598;
        _4980 = (_4972 * _4975) + _3599;
        _4981 = (_4973 * _4975) + _3600;
        _4983 = rsqrt(dot(float3(_4979, _4980, _4981), float3(_4979, _4980, _4981)));  // [sem: invLength]
        _4984 = _4979 * _4983;
        _4985 = _4980 * _4983;
        _4986 = _4981 * _4983;
        _4998 = abs(((_103 * 2.0f) * _3579) + -1.0f);
        _4999 = abs(1.0f - ((_104 * 2.0f) * _3580));
        _5002 = saturate(_4998 * _4998);  // [sem: expr_sat]
        _5003 = saturate(_4999 * _4999);  // [sem: expr_sat]
        _5017 = dot(float3((-0.0f - _4984), (-0.0f - _4985), (-0.0f - _4986)), float3(_3708, _3709, _3710));
        _5019 = saturate(dot(float3(_4984, _4985, _4986), float3(_1026, _1027, _1028)));  // [sem: expr_sat]
        _5021 = saturate(1.0f - _4522);  // [sem: expr_sat]
        _5022 = _5021 * _5021;
        _5024 = (_5022 * _5022) * _5021;
        _5040 = 1.0f - ((_4523 * _4523) * 0.9999f);
        _5047 = (max((((3.1830987e-05f / (_5040 * _5040)) * (0.5f / ((((_5019 * 0.9999f) + 0.0001f) * _5017) + (_5019 * ((_5017 * 0.9999f) + 0.0001f))))) * (lerp(_5024, 1.0f, 0.08f))), 0.0f) * saturate(_5017)) + (exp2(log2(saturate(dot(float3(_1026, _1027, _1028), float3(_4984, _4985, _4986)))) * 1024.0f) * 50.0f);
        _5052 = saturate(1.0f - (_122 * 0.001f)) * ((1.0f - ((_5003 * _5003) * (3.0f - (_5003 * 2.0f)))) * (1.0f - ((_5002 * _5002) * (3.0f - (_5002 * 2.0f)))));
        _5066 = _4928;
        _5067 = _4929;
        _5068 = _4930;
        _5069 = _4931;
        _5070 = _4932;
        _5071 = _4933;
        _5072 = ((((_5052 * _3711) * _4934) * _5047) + _4925);
        _5073 = ((((_5052 * _3712) * _4935) * _5047) + _4926);
        _5074 = ((((_5052 * _3713) * _4936) * _5047) + _4927);
      } else {
        _5066 = _4928;
        _5067 = _4929;
        _5068 = _4930;
        _5069 = _4931;
        _5070 = _4932;
        _5071 = _4933;
        _5072 = _4925;
        _5073 = _4926;
        _5074 = _4927;
      }
    }
    _5081 = _5066 + _3139;
    _5082 = _5067 + _3140;
    _5083 = _5068 + _3141;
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
    if (FOLIAGE_TRANSMISSION > 0.0f && ((uint)(_118 - 12) < 7u)) {
      float3 _rndx_ft = FoliageTransmission(
          float3(_1026, _1027, _1028),
          float3(_3708, _3709, _3710),
          float3(float(select(_980, _205, _3181)), float(select(_980, _206, _3182)), float(select(_980, _207, _3183))),
          _3722,
          float3(_3504, _3505, _3506),
          float3(_3711, _3712, _3713));
      _5081 += _rndx_ft.x;
      _5082 += _rndx_ft.y;
      _5083 += _rndx_ft.z;
    }
    // RenoDX: <<< [Patch: FoliageTransmission]
    _5085 = _frameNumber.x;
    _5086 = (uint)((uint)(_5085)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_5086)) + (uint)((uint)(_100)))) | (int)((int)((uint)((uint)(_5086)) + (uint)((uint)(_102))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_100) >> 5), ((int)(_102) >> 5))] = float4((half)(half(_5081)), (half)(half(_5082)), (half)(half(_5083)), 1.0f);
    }
    _5101 = ((uint)(_3563 & 24) > (uint)23);
    if (_3639) {
      _5118 = saturate(exp2((_3634 * _3634) * (_122 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _5108 = _cavityParams.z;
      _5118 = select((_5108 > 0.0f), select(_187, 0.0f, _1020), 1.0f);  // [sem: expr_sat]
    }
    _5120 = _cavityParams.x;
    _5125 = _underwaterLightExtinction;
    if (!(_5125 == 0.0f)) {
      _5129 = _atmosphereSeaBaseline;
      _5131 = _viewPos.y;
      _5132 = _underwaterExtinctionStartDepth;
      _5135 = _underwaterExtinctionEndDepth;
      _5140 = saturate(((_5129 - _5132) - _5131) / (_5135 - _5132));  // [sem: expr_sat]
    } else {
      _5140 = 0.0f;  // [sem: expr_sat]
    }
    _5142 = _underwatertExtinctionScale.x;
    _5147 = _exposure0.x;
    _5149 = _inverseExposureBoostMax;
    _5153 = exp2(((-0.0f - ((_5125 * _5140) * _5142)) / min(_5149, max(1.0f, _5147))) * 1.442695f);
    _5166 = select(_3636, 1.0f, (select((_5120 == 0.0f), 1.0f, _5118) * select(and(_186, _5101), (1.0f - _1020), 1.0f)));
    _5170 = min(60000.0f, ((((_2849 * _2586) * _2854) - min(0.0f, (-0.0f - (_5072 * _5153)))) * _5166));
    _5171 = min(60000.0f, ((((_2850 * _2587) * _2854) - min(0.0f, (-0.0f - (_5073 * _5153)))) * _5166));
    _5172 = min(60000.0f, ((((_2851 * _2588) * _2854) - min(0.0f, (-0.0f - (_5074 * _5153)))) * _5166));
    _5174 = _renderParams.x;
    _5175 = 1.0f - _5174;
    _5182 = half((_5174 * _3507) + _5175);
    _5183 = half((_5174 * _3508) + _5175);
    _5184 = half((_5174 * _3509) + _5175);
    _5185 = _3563 & -5;
    if (!or(((uint)((int)(_3563) + (int)(-53)) < (uint)2), (_5185 == 33))) {
      if (_5185 == 51) {
        _5201 = _3138;
        _5202 = saturate(((float(_5182) + float(_5183)) + float(_5184)) * 1.2f);  // [sem: expr_sat]
      } else {
        _5201 = _3138;
        _5202 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _5201 = 0.0h;
      _5202 = 1.0f;  // [sem: expr_sat]
    }
    _5203 = float(_5201);
    _5204 = float(_5182);
    _5205 = float(_5183);
    _5206 = float(_5184);
    _5212 = (0.7f / min(max(max(max(_5204, _5205), _5206), 0.01f), 0.7f)) * _5202;
    _5219 = ((_5212 * _5204) + -0.04f) * _5203;
    _5220 = ((_5212 * _5205) + -0.04f) * _5203;
    _5221 = ((_5212 * _5206) + -0.04f) * _5203;
    _5222 = _5219 + 0.04f;
    _5223 = _5220 + 0.04f;
    _5224 = _5221 + 0.04f;
    if (or(_3665, or(_3732, or(_3731, or((_3563 == 33), (_3563 == 53)))))) {
      _5236 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__3__40__0__0__g_samplerClamp, float2(min(0.99f, _1034), (1.0f - max(0.02f, float(_278)))), 0.0f);
      _5240 = _5236.x;
      _5241 = _5236.y;
    } else {
      _5240 = _2847;
      _5241 = _2848;
    }
    _5245 = (_5240 * _5222) + _5241;
    _5246 = (_5240 * _5223) + _5241;
    _5247 = (_5240 * _5224) + _5241;
    _5249 = (1.0f - _5240) - _5241;
    _5256 = ((0.96f - _5219) * 0.04761905f) + _5222;
    _5257 = ((0.96f - _5220) * 0.04761905f) + _5223;
    _5258 = ((0.96f - _5221) * 0.04761905f) + _5224;
    _5275 = saturate(1.0f - _3133);  // [sem: expr_sat]
    _5276 = (((_5245 * _5256) / (1.0f - (_5249 * _5256))) * _5249) * _5275;
    _5277 = (((_5246 * _5257) / (1.0f - (_5249 * _5257))) * _5249) * _5275;
    _5278 = (((_5247 * _5258) / (1.0f - (_5249 * _5258))) * _5249) * _5275;
    _5289 = float(1.0h - _5201);
    _5299 = half(((_5289 * _5204) * saturate((1.0f - _5245) - _5276)) + _5276);
    _5300 = half(((_5289 * _5205) * saturate((1.0f - _5246) - _5277)) + _5277);
    _5301 = half(((_5289 * _5206) * saturate((1.0f - _5247) - _5278)) + _5278);
    _5302 = (_3563 == 65);
    if (_5302) {
      _5310 = _exposure2.x;
      _5311 = max(1e-06f, _5310);
      _5319 = (exp2(log2(saturate(dot(float3(_3546, _3547, _3548), float3(_1026, _1027, _1028)))) * 16.0f) * 50.265484f) / (((_5311 * _5311) * 1e+06f) + 1.0f);
      _5336 = (((((float(_5299) * _5081) * _5319) - _5081) * _984) + _5081);
      _5337 = (((((float(_5300) * _5082) * _5319) - _5082) * _984) + _5082);
      _5338 = (((((float(_5301) * _5083) * _5319) - _5083) * _984) + _5083);
    } else {
      _5336 = _5081;
      _5337 = _5082;
      _5338 = _5083;
    }
    _5343 = ((__3__36__0__0__g_caustic.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_110, _111), 0.0f)).x) * 0.31830987f;
    _5351 = _renderParams2.x;
    if (and(_3636, (_5351 == 0.0f))) {
      _5365 = true;
      _5366 = (half)(exp2((half)((half)(log2(_5299)) * 0.5h)));
      _5367 = (half)(exp2((half)((half)(log2(_5300)) * 0.5h)));
      _5368 = (half)(exp2((half)((half)(log2(_5301)) * 0.5h)));
    } else {
      _5365 = false;
      _5366 = _5299;
      _5367 = _5300;
      _5368 = _5301;
    }
    _5369 = float(_5366);
    _5370 = float(_5367);
    _5371 = float(_5368);
    _5375 = (min(65535.0f, _5069) + _3142) + (_5369 * ((_5343 * _3495) + _5336));
    _5376 = (min(65535.0f, _5070) + _3143) + (_5370 * ((_5343 * _3496) + _5337));
    _5377 = (min(65535.0f, _5071) + _3144) + (_5371 * ((_5343 * _3497) + _5338));
    _5406 = exp2((saturate(_450) * 20.0f) + -8.0f) + -0.00390625f;
    _5407 = _5406 * select((_447 < 0.04045f), (_447 * 0.07739938f), exp2(log2((_447 + 0.055f) * 0.94786733f) * 2.4f));
    _5408 = _5406 * select((_448 < 0.04045f), (_448 * 0.07739938f), exp2(log2((_448 + 0.055f) * 0.94786733f) * 2.4f));
    _5409 = _5406 * select((_449 < 0.04045f), (_449 * 0.07739938f), exp2(log2((_449 + 0.055f) * 0.94786733f) * 2.4f));
    _5422 = ((_5407 * 0.61312f) + (_5408 * 0.33951f)) + (_5409 * 0.04737f);
    _5423 = ((_5407 * 0.0702f) + (_5408 * 0.91636f)) + (_5409 * 0.01345f);
    _5424 = ((_5407 * 0.02062f) + (_5408 * 0.10958f)) + (_5409 * 0.8698f);
    if (_373) {
      _5430 = (_5422 + _5375);
      _5431 = (_5423 + _5376);
      _5432 = (_5424 + _5377);
    } else {
      _5430 = _5375;
      _5431 = _5376;
      _5432 = _5377;
    }
    _5442 = (_5430 * select(_5365, _5369, 1.0f)) + (_5203 * _5170);
    _5443 = (_5431 * select(_5365, _5370, 1.0f)) + (_5203 * _5171);
    _5444 = (_5432 * select(_5365, _5371, 1.0f)) + (_5203 * _5172);
    if (!or(or(or(_130, _132), _134), _136)) {
      _5446 = QuadReadLaneAt(_5442, 0);
      _5447 = QuadReadLaneAt(_5443, 0);
      _5448 = QuadReadLaneAt(_5444, 0);
      _5449 = QuadReadLaneAt(_5442, 1);
      _5450 = QuadReadLaneAt(_5443, 1);
      _5451 = QuadReadLaneAt(_5444, 1);
      _5455 = QuadReadLaneAt(_5442, 2);
      _5456 = QuadReadLaneAt(_5443, 2);
      _5457 = QuadReadLaneAt(_5444, 2);
      _5461 = QuadReadLaneAt(_5442, 3);
      _5462 = QuadReadLaneAt(_5443, 3);
      _5463 = QuadReadLaneAt(_5444, 3);
      _5471 = ((((_5449 + _5446) + _5455) + _5461) * 0.25f);
      _5472 = ((((_5450 + _5447) + _5456) + _5462) * 0.25f);
      _5473 = ((((_5451 + _5448) + _5457) + _5463) * 0.25f);
    } else {
      _5471 = _5442;
      _5472 = _5443;
      _5473 = _5444;
    }
    [branch]
    if ((((int)(_100) | (int)(_102)) & 1) == 0) {
      _5478 = dot(float3(_5471, _5472, _5473), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_100) >> 1), ((int)(_102) >> 1))] = float4(min(60000.0f, _5471), min(60000.0f, _5472), min(60000.0f, _5473), min(60000.0f, select((_1625 != 0), (-0.0f - _5478), _5478)));
    }
    if (_5101) {
      _5499 = and((_5201 == 0.0h), and(and((_5366 < 0.010002136h), (_5367 < 0.010002136h)), (_5368 < 0.010002136h)));
    } else {
      _5499 = false;
    }
    _5500 = (_3563 == 96);
    if (or(or(_5101, or(_3670, or(_5500, _3636))), and((_122 <= 10.0f), _3665))) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_100, _102)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5170)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5171)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5172)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _2600)))))));
      _5526 = _enableSpecularBlur;
      bool __defer_5507_5532 = false;
      if (or(_3636, (_5526 != 0))) {
        if (!_5302) {
          __defer_5507_5532 = true;
        } else {
          _5541 = _5430;
          _5542 = _5431;
          _5543 = _5432;
        }
      } else {
        if (or(_5500, _3670)) {
          __defer_5507_5532 = true;
        } else {
          _5541 = _5430;
          _5542 = _5431;
          _5543 = _5432;
        }
      }
      if (__defer_5507_5532) {
        _5541 = (_5430 + _5170);
        _5542 = (_5431 + _5171);
        _5543 = (_5432 + _5172);
      }
    } else {
      _5541 = (_5430 + _5170);
      _5542 = (_5431 + _5171);
      _5543 = (_5432 + _5172);
    }
    if (and(_373, ((uint)((int)(_3563) + (int)(-51)) > (uint)16))) {
      _5548 = dot(float3(_5422, _5423, _5424), float3(0.212671f, 0.71516f, 0.072169f));
      _5552 = max((max(_5548, 1.0f) / max(_5548, 0.1f)), 0.0f);
      _5563 = ((_5541 - _5422) + (_5552 * _5422));
      _5564 = ((_5542 - _5423) + (_5552 * _5423));
      _5565 = ((_5543 - _5424) + (_5552 * _5424));
    } else {
      _5563 = _5541;
      _5564 = _5542;
      _5565 = _5543;
    }
    _5566 = min(60000.0f, _5563);
    _5567 = min(60000.0f, _5564);
    _5568 = min(60000.0f, _5565);
    if (!_127) {
      [branch]
      if (_5499) {
        _5573 = __3__38__0__1__g_sceneColorUAV[int2(_100, _102)].x;
        _5574 = __3__38__0__1__g_sceneColorUAV[int2(_100, _102)].y;
        _5575 = __3__38__0__1__g_sceneColorUAV[int2(_100, _102)].z;
        _5580 = (_5573 + _5566);
        _5581 = (_5574 + _5567);
        _5582 = (_5575 + _5568);
      } else {
        _5580 = _5566;
        _5581 = _5567;
        _5582 = _5568;
      }
      _5584 = _renderParams.y;
      if (!(_5584 == 0.0f)) {
        _5588 = _exposure3.w;
        _5591 = dot(float3(_5580, _5581, _5582), float3(0.212671f, 0.71516f, 0.072169f));
        _5592 = min((max(0.01f, _5588) * 4096.0f), _5591);
        _5596 = max(1e-09f, _5591);
        _5601 = ((_5592 * _5580) / _5596);
        _5602 = ((_5592 * _5581) / _5596);
        _5603 = ((_5592 * _5582) / _5596);
      } else {
        _5601 = _5580;
        _5602 = _5581;
        _5603 = _5582;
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
      if (FOLIAGE_AO_STRENGTH > 0.0f && ((uint)(_118 - 12) < 7u)) {
        half4 _rndx_shadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_100, _102, 0));
        float _rndx_directRatio = saturate(dot(float3(_rndx_shadow.xyz), float3(0.333f, 0.333f, 0.333f)));
        float _rndx_ao = lerp(1.0f, float(_956.x), _rndx_directRatio * FOLIAGE_AO_STRENGTH);
        _5601 *= _rndx_ao;
        _5602 *= _rndx_ao;
        _5603 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_100, _102)] = float4(_5601, _5602, _5603, 1.0f);
    }
  }
}
