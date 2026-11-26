// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Imports the shared options and helpers used by this shader's RenoDX patches. This dependency-only prefix adds no native executable statement; removing it restores the native shader body byte-for-byte.
#include "../shared.h"
#include "foliage_common.hlsli"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

Texture2D<float4> __3__36__0__0__g_puddleMask : register(t136, space36);

Texture2D<float4> __3__36__0__0__g_climateSandTex : register(t137, space36);

Texture2D<uint16_t> __3__36__0__0__g_sceneDecalMask : register(t138, space36);

Texture2D<float2> __3__36__0__0__g_texNetDensity : register(t37, space36);

Texture3D<float> __3__36__0__0__g_texCloudVolumeShadow : register(t209, space36);

Texture3D<float2> __3__36__0__0__g_hairDualScatteringLUT : register(t228, space36);

Texture2D<float4> __3__36__0__0__g_blueNoise : register(t154, space36);

Texture2D<float4> __3__36__0__0__g_character : register(t56, space36);

Texture2D<float4> __3__36__0__0__g_specularResult : register(t107, space36);

Texture2D<float2> __3__36__0__0__g_iblBrdfLookup : register(t151, space36);

Texture2D<float2> __3__36__0__0__g_hairBrdfLookup : register(t158, space36);

Texture2D<uint2> __3__36__0__0__g_stencilPrev : register(t65, space36);

Texture2D<half4> __3__36__0__0__g_diffuseResult : register(t189, space36);

Texture2D<half4> __3__36__0__0__g_diffuseResultPrev : register(t66, space36);

Texture2D<half4> __3__36__0__0__g_specularResultPrev : register(t190, space36);

Texture2D<half2> __3__36__0__0__g_sceneAO : register(t67, space36);

Texture2D<float> __3__36__0__0__g_specularSampleCountPrev : register(t68, space36);

Texture2D<float4> __3__36__0__0__g_sceneSpecularHalf : register(t69, space36);

Texture2D<uint4> __3__36__0__0__g_baseColor : register(t20, space36);

Texture2D<float4> __3__36__0__0__g_normal : register(t21, space36);

Texture2D<float2> __3__36__0__0__g_velocity : register(t22, space36);

Texture2D<uint> __3__36__0__0__g_sceneNormal : register(t23, space36);

Texture2D<uint> __3__36__0__0__g_sceneNormalPrev : register(t70, space36);

Texture2D<uint2> __3__36__0__0__g_normalDepthHalf : register(t58, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t57, space36);

Texture2D<uint> __3__36__0__0__g_depthOpaque : register(t74, space36);

Texture2D<uint> __3__36__0__0__g_depthOpaquePrev : register(t75, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t59, space36);

Texture2D<float4> __3__36__0__0__g_manyLightsMoments : register(t76, space36);

Texture2D<float> __3__36__0__0__g_specularRayHitDistance : register(t77, space36);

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

cbuffer __3__35__0__0__MaterialParameterPresetTableConstantBuffer : register(b29, space35) {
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
  uint2 _glareSourceSpecularSize : packoffset(c005.z);
  float _glareSourceSpecularHistoryWeight : packoffset(c006.x);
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
  // RenoDX: >>> [Patch: FoliageTransmission] [Version: 1.16.00]
  // Description: Declares per-invocation foliage transmission accumulators at main-function scope before the structurally consolidated lighting branches. The hook leaves them at zero when disabled, making the later add-back exactly neutral.
  float _rndx_foliageTransR = 0.0f;
  float _rndx_foliageTransG = 0.0f;
  float _rndx_foliageTransB = 0.0f;
  // RenoDX: <<< [Patch: FoliageTransmission]
  int _73;
  int _74;
  int4 _82;
  int _83;
  int _84;
  int _85;
  int _86;
  int _92;
  int _96;
  uint _102;
  uint _104;
  float _105;
  float _106;
  float _107;
  float _108;
  float _110;
  float _111;
  float _112;
  float _113;
  float _115;
  uint2 _118;
  int _120;
  float _122;
  float _123;
  float _124;
  bool _129;
  float _130;
  float _131;
  bool _132;
  float _133;
  bool _134;
  float _135;
  bool _136;
  float _137;
  bool _138;
  half _279;
  half _280;
  half _281;
  half _282;
  half _283;
  int _470;
  half _512;
  half _513;
  half _514;
  half _515;
  half _523;
  half _524;
  half _525;
  half _526;
  int _527;
  int _528;
  float _529;
  float _530;
  bool _641;
  bool _642;
  float _872;
  float _873;
  float _1102;
  float _1103;
  float _1104;
  float _1105;
  float _1139;
  float _1140;
  float _1141;
  float _1142;
  int _1148;
  half _1149;
  float _1150;
  float _1151;
  float _1152;
  float _1153;
  float _1181;
  half _1182;
  float _1191;
  float _1210;
  float _1211;
  float _1218;
  half _1219;
  float _1220;
  float _1221;
  float _1222;
  float _1224;
  half _1225;
  float _1226;
  float _1227;
  float _1228;
  half _1240;
  float _1262;
  float _1581;
  float _1647;
  half _1648;
  float _1649;
  float _1650;
  float _1651;
  int _1652;
  float _1653;
  float _1654;
  float _1655;
  float _1656;
  float _1657;
  float _1658;
  bool _1711;
  bool _1714;
  bool _1715;
  float _1733;
  float _1744;
  float _1745;
  half _1755;
  half _1756;
  half _1757;
  half _1758;
  half _1759;
  float _1760;
  float _1761;
  float _1773;
  bool _1796;
  float _1805;
  float _1846;
  float _1847;
  float _1935;
  float _2013;
  float _2192;
  float _2193;
  float _2194;
  float _2195;
  int _2196;
  float _2359;
  int _2360;
  float _2417;
  float _2429;
  float _2462;
  float _2549;
  float _2550;
  float _2551;
  float _2552;
  float _2554;
  float _2555;
  float _2556;
  float _2557;
  float _2561;
  float _2562;
  float _2563;
  float _2564;
  float _2565;
  float _2591;
  float _2616;
  bool _2628;
  half _2671;
  int _2672;
  float _2673;
  float _2674;
  float _2675;
  float _2693;
  float _2797;
  float _2816;
  float _2820;
  float _2844;
  float _2950;
  bool _2951;
  float _2952;
  float _2969;
  float _2978;
  float _2995;
  float _3109;
  int _3110;
  int _3111;
  float _3112;
  float _3113;
  float _3114;
  float _3115;
  float _3280;
  float _3281;
  float _3282;
  float _3283;
  float _3356;
  float _3369;
  float _3370;
  float _3371;
  float _3425;
  float _3426;
  float _3490;
  float _3491;
  float _3492;
  float _3561;
  float _3562;
  float _3563;
  float _3578;
  float _3579;
  float _3580;
  float _3581;
  float _3582;
  bool _3644;
  bool _3645;
  float _3683;
  float _3684;
  float _3685;
  float _3686;
  float _3752;
  float _3755;
  float _3756;
  float _3757;
  float _3758;
  float _3793;
  float _3794;
  float _3795;
  float _3810;
  float _3811;
  float _3812;
  float _3813;
  float _3842;
  float _3843;
  float _3844;
  float _3845;
  float _3846;
  half _3853;
  half _3854;
  half _3855;
  half _3856;
  half _3857;
  float _3858;
  float _3864;
  half _3865;
  half _3866;
  half _3867;
  half _3868;
  half _3869;
  float _3870;
  float _3871;
  float _3872;
  float _3873;
  float _3874;
  float _3875;
  half _3916;
  half _3917;
  half _3918;
  float _3933;
  float _3934;
  float _3935;
  float _3959;
  float _3993;
  float _4017;
  float _4082;
  float _4180;
  float _4181;
  float _4182;
  bool _4245;
  bool _4265;
  bool _4267;
  bool _4268;
  float _4291;
  int _4292;
  float _4293;
  float _4294;
  float _4295;
  float _4296;
  float _4343;
  float _4344;
  float _4381;
  float _4388;
  float _4389;
  float _4390;
  bool _4414;
  bool _4417;
  bool _4418;
  float _4435;
  float _4436;
  float _4437;
  float _4477;
  float _4619;
  float _4785;
  float _4786;
  float _4787;
  float _4788;
  float _4789;
  float _4790;
  float _4791;
  float _4792;
  float _4793;
  float _4965;
  float _4966;
  float _4967;
  float _4968;
  float _4969;
  float _4970;
  float _4971;
  float _4972;
  float _4973;
  float _5063;
  float _5064;
  float _5065;
  float _5104;
  float _5105;
  float _5106;
  float _5109;
  float _5110;
  float _5111;
  float _5137;
  float _5138;
  float _5139;
  float _5140;
  float _5141;
  float _5142;
  float _5210;
  float _5211;
  float _5212;
  float _5213;
  float _5214;
  float _5215;
  float _5216;
  float _5217;
  float _5249;
  float _5250;
  float _5251;
  float _5252;
  float _5253;
  float _5254;
  float _5255;
  float _5256;
  float _5257;
  float _5258;
  float _5259;
  float _5271;
  float _5272;
  float _5273;
  float _5285;
  float _5286;
  float _5287;
  float _5601;
  float _5627;
  float _5628;
  float _5629;
  float _5630;
  float _5631;
  float _5632;
  float _5633;
  float _5634;
  float _5635;
  float _5646;
  float _5647;
  float _5648;
  float _5649;
  float _5650;
  float _5651;
  float _5652;
  float _5653;
  float _5654;
  float _5655;
  float _5656;
  float _5657;
  float _5671;
  float _5672;
  float _5787;
  float _5788;
  float _5789;
  float _5790;
  float _5791;
  float _5792;
  float _5793;
  float _5794;
  float _5795;
  float _5839;
  float _5876;
  float _5877;
  float _5878;
  float _6043;
  float _6044;
  float _6045;
  float _6046;
  float _6047;
  float _6048;
  float _6065;
  half _6126;
  float _6127;
  float _6165;
  float _6166;
  float _6261;
  float _6262;
  float _6263;
  bool _6279;
  half _6280;
  half _6281;
  half _6282;
  float _6344;
  float _6345;
  float _6346;
  float _6385;
  float _6386;
  float _6387;
  float _6430;
  float _6431;
  float _6432;
  float _6555;
  float _6556;
  float _6557;
  bool _6569;
  float _6608;
  float _6609;
  float _6610;
  float _6630;
  float _6631;
  float _6632;
  float _6647;
  float _6648;
  float _6649;
  float _6668;
  float _6669;
  float _6670;
  bool _145;
  uint4 _147;
  float4 _153;
  half _162;
  half _166;
  half _171;
  half _175;
  half _180;
  half _184;
  uint _187;
  bool _188;
  bool _189;
  float _199;
  float _200;
  float _201;
  float _203;
  half _207;
  half _208;
  half _209;
  int _210;
  half _224;
  half _225;
  float _230;
  float _231;
  float _235;
  float _237;
  float _244;
  float _245;
  float _246;
  float _248;
  float _251;
  float _252;
  float _253;
  float _254;
  float _261;
  float _262;
  float _263;
  half _285;
  half _286;
  half _287;
  half _288;
  half _292;
  half _293;
  half _294;
  half _310;
  half _311;
  half _312;
  bool _317;
  half _319;
  int _322;
  float _325;
  uint _337;
  uint _345;
  uint _353;
  uint _361;
  uint _369;
  uint _377;
  uint _385;
  uint _393;
  uint _401;
  uint _409;
  uint _417;
  uint _425;
  uint _433;
  uint _441;
  uint _449;
  uint _457;
  float _481;
  int _499;
  int _500;
  float _505;
  float _506;
  int4 _533;
  int _538;
  int _542;
  int _546;
  int _550;
  float _555;
  float _560;
  float _561;
  float _562;
  float _563;
  float _576;
  float _577;
  float _582;
  float _583;
  float _584;
  float _585;
  float _586;
  float _587;
  float _588;
  float _589;
  int _590;
  int _591;
  int _592;
  int _593;
  float _644;
  float _649;
  float _651;
  bool _678;
  int4 _707;
  float _726;
  float _727;
  float _728;
  float _730;
  float _734;
  float _735;
  float _736;
  float _752;
  float _753;
  float _754;
  float _756;
  float _775;
  float _776;
  float _777;
  float _779;
  float _798;
  float _799;
  float _800;
  float _802;
  bool _807;
  float _808;
  float _821;
  float _822;
  float _823;
  float _824;
  float _829;
  float _832;
  float _835;
  float _838;
  float _841;
  int _861;
  float _874;
  float _875;
  float _876;
  float _877;
  float _878;
  float _879;
  float _880;
  float _881;
  bool _890;
  float _907;
  float _908;
  float _909;
  float _910;
  float _911;
  float _912;
  float _917;
  float _918;
  float _919;
  float _920;
  float _924;
  float _933;
  float _934;
  float _935;
  float _936;
  half4 _938;
  uint _948;
  half4 _949;
  uint _962;
  half4 _963;
  half4 _976;
  float _986;
  float _987;
  float _988;
  float4 _990;
  float4 _997;
  float4 _1007;
  float4 _1017;
  bool _1034;
  float _1036;
  float _1038;
  float _1040;
  float _1041;
  float _1042;
  float _1043;
  float _1045;
  float _1046;
  float _1047;
  float _1048;
  float _1050;
  float _1051;
  float _1052;
  float _1053;
  float _1055;
  float _1056;
  float _1057;
  float _1058;
  float _1074;
  float _1075;
  float _1076;
  float _1077;
  float _1079;
  float _1080;
  float _1081;
  float _1082;
  bool _1083;
  bool _1085;
  bool _1089;
  float4 _1096;
  uint _1124;
  int _1126;
  float4 _1133;
  float _1134;
  float _1135;
  float _1144;
  bool _1155;
  bool _1156;
  bool _1157;
  int _1160;
  float _1163;
  float _1166;
  float _1194;
  float _1195;
  float _1197;
  float _1198;
  float _1199;
  float _1213;
  float _1230;
  float _1234;
  float _1241;
  float _1242;
  float _1243;
  float _1244;
  float _1245;
  float _1246;
  float _1247;
  float _1249;
  int _1253;
  int _1257;
  float _1263;
  float _1267;
  float _1268;
  float _1269;
  float _1270;
  float _1274;
  float _1280;
  float _1282;
  float _1284;
  float _1286;
  float _1287;
  float _1289;
  float _1290;
  float _1291;
  float _1292;
  float _1296;
  float _1297;
  float _1308;
  float _1313;
  float _1314;
  float _1318;
  float _1319;
  float _1323;
  float _1335;
  float _1339;
  float _1361;
  float _1371;
  float _1372;
  float _1373;
  float _1382;
  float2 _1391;
  float2 _1394;
  float2 _1397;
  float _1402;
  float _1403;
  float _1404;
  float _1405;
  float _1406;
  float _1407;
  float _1408;
  float _1409;
  float _1410;
  float _1411;
  float _1412;
  float _1413;
  float _1414;
  float _1415;
  float _1416;
  float _1417;
  float _1418;
  float _1419;
  float _1429;
  float _1430;
  float _1431;
  float _1432;
  float _1433;
  float _1434;
  float _1442;
  float _1443;
  float _1444;
  float _1445;
  float _1447;
  float _1448;
  float _1449;
  float _1450;
  float _1451;
  float _1452;
  float _1453;
  float _1454;
  float _1464;
  float _1487;
  float _1491;
  float _1495;
  float _1513;
  float _1520;
  float _1521;
  float _1522;
  float _1531;
  float _1538;
  float _1545;
  float _1573;
  float _1574;
  float _1575;
  float _1576;
  float _1591;
  float _1592;
  float _1593;
  float4 _1595;
  float4 _1602;
  float4 _1612;
  float4 _1622;
  float _1636;
  float _1665;
  float _1666;
  float _1667;
  half2 _1669;
  half2 _1676;
  half2 _1685;
  half2 _1694;
  float _1701;
  bool _1708;
  bool _1720;
  bool _1721;
  float _1724;
  bool _1726;
  bool _1728;
  uint _1735;
  half _1746;
  bool _1750;
  int _1762;
  bool _1763;
  bool _1764;
  bool _1765;
  float _1766;
  float _1767;
  float _1768;
  float _1769;
  float _1774;
  int _1775;
  bool _1776;
  float _1807;
  float _1808;
  float _1809;
  float _1811;
  float _1812;
  float _1813;
  float _1815;
  float _1816;
  float _1817;
  float _1819;
  float _1820;
  float _1821;
  float _1833;
  float2 _1840;
  float _1849;
  float _1850;
  float _1851;
  float _1852;
  float _1853;
  float _1861;
  float _1863;
  float _1864;
  float _1867;
  float _1868;
  int _1871;
  int _1872;
  float _1873;
  float _1874;
  float _1877;
  float _1878;
  float _1879;
  float _1880;
  int4 _1882;
  int _1905;
  float _1926;
  float _1927;
  float _1928;
  float _1930;
  float _1931;
  float _1932;
  float _1941;
  float _1942;
  float _1943;
  float _1944;
  float _1945;
  float _1946;
  float _1950;
  float _1967;
  float _1968;
  float _1971;
  bool _1986;
  float _1988;
  float _1990;
  bool _1994;
  float _1997;
  float _1998;
  float _1999;
  float _2019;
  float _2024;
  float _2025;
  float _2026;
  float _2027;
  float _2028;
  float _2029;
  float _2030;
  float _2031;
  float _2033;
  float _2046;
  float _2047;
  float _2048;
  float _2049;
  int _2051;
  int _2052;
  int _2053;
  int _2054;
  bool _2076;
  int _2078;
  bool _2080;
  int _2082;
  bool _2084;
  int _2086;
  bool _2088;
  bool _2101;
  bool _2103;
  bool _2112;
  bool _2134;
  int4 _2198;
  float _2217;
  float _2218;
  float _2219;
  float _2221;
  float _2226;
  float _2241;
  float _2242;
  float _2243;
  float _2245;
  float _2250;
  float _2265;
  float _2266;
  float _2267;
  float _2269;
  float _2274;
  float _2289;
  float _2290;
  float _2291;
  float _2293;
  float _2298;
  float _2301;
  float _2318;
  float _2319;
  float _2320;
  float _2321;
  float _2326;
  float _2328;
  float _2330;
  float _2332;
  float _2334;
  float _2335;
  float _2336;
  float _2337;
  int _2340;
  int _2341;
  int _2349;
  int _2351;
  float _2362;
  float _2364;
  float _2367;
  float _2370;
  uint _2371;
  half4 _2373;
  uint _2378;
  half4 _2379;
  half4 _2384;
  half4 _2389;
  float _2394;
  float _2403;
  float _2408;
  float _2419;
  float _2421;
  float _2424;
  bool _2425;
  bool _2430;
  float _2431;
  float4 _2434;
  float _2439;
  float _2442;
  float _2444;
  float _2445;
  float _2446;
  float _2447;
  float _2457;
  float _2503;
  float _2504;
  float _2505;
  float _2521;
  float _2522;
  float _2523;
  float _2528;
  float _2544;
  float _2572;
  float _2573;
  float _2574;
  float _2582;
  float _2583;
  float _2584;
  float _2592;
  float _2598;
  float _2608;
  float _2609;
  float _2610;
  float _2611;
  bool _2620;
  bool _2630;
  half _2633;
  uint _2656;
  int _2658;
  float4 _2665;
  float _2666;
  float _2667;
  float _2676;
  float _2677;
  float _2681;
  float _2684;
  float _2696;
  float _2697;
  float _2699;
  float _2700;
  float _2701;
  float _2703;
  float _2704;
  float _2705;
  float _2707;
  float _2708;
  float _2709;
  float _2711;
  float _2712;
  float _2713;
  float _2715;
  float _2719;
  float _2723;
  float _2725;
  float _2733;
  float _2734;
  float _2735;
  float _2736;
  float _2737;
  float _2738;
  float _2739;
  float _2746;
  int _2748;
  bool _2751;
  float _2753;
  float _2754;
  float _2755;
  float _2756;
  float _2757;
  float _2759;
  float _2762;
  float _2788;
  float _2799;
  float _2805;
  float _2822;
  float _2826;
  float _2830;
  float _2845;
  float _2846;
  float _2859;
  float _2860;
  float _2861;
  float _2862;
  float _2879;
  float _2880;
  float _2881;
  float _2882;
  float _2902;
  float _2918;
  float _2920;
  float _2936;
  float _2953;
  float _2954;
  bool _2956;
  float _2974;
  float _2988;
  float _2996;
  bool _2998;
  float _3005;
  float _3006;
  float _3009;
  float _3010;
  int _3013;
  int _3014;
  float _3015;
  float _3016;
  float _3017;
  float _3018;
  float _3019;
  float _3020;
  float _3021;
  float _3022;
  float _3023;
  float _3024;
  float _3027;
  float _3030;
  int4 _3046;
  int _3053;
  float _3082;
  float _3083;
  float _3084;
  float _3085;
  uint _3116;
  half4 _3118;
  float _3124;
  uint _3125;
  half4 _3126;
  float _3132;
  half4 _3133;
  float _3139;
  half4 _3140;
  float _3146;
  float _3215;
  float _3217;
  float _3219;
  float _3221;
  float _3222;
  float _3231;
  float _3238;
  float _3239;
  float _3241;
  float _3248;
  float _3286;
  float _3288;
  float _3291;
  float _3292;
  float _3293;
  float _3294;
  float _3307;
  float _3317;
  float _3318;
  float _3319;
  float _3331;
  float _3336;
  bool _3337;
  int _3339;
  float _3346;
  float _3358;
  bool _3359;
  float _3360;
  float _3361;
  float _3362;
  float _3363;
  float _3373;
  float _3374;
  float _3375;
  bool _3377;
  float _3378;
  float _3379;
  float _3380;
  float2 _3395;
  float2 _3401;
  float _3408;
  float _3409;
  float _3411;
  float _3419;
  float _3421;
  float _3428;
  float _3431;
  float _3432;
  float _3434;
  float _3439;
  float _3440;
  float _3441;
  float _3442;
  float _3443;
  float _3444;
  float4 _3449;
  float _3453;
  float _3454;
  float _3455;
  float _3457;
  float _3461;
  float _3462;
  float _3463;
  float _3465;
  float2 _3478;
  float _3485;
  float _3498;
  float2 _3503;
  float2 _3508;
  float _3512;
  float _3514;
  float _3531;
  float _3535;
  float _3536;
  float _3537;
  float _3544;
  float2 _3568;
  float _3585;
  float _3587;
  float _3589;
  float _3591;
  float _3592;
  float _3593;
  float _3594;
  float _3615;
  float _3617;
  float _3618;
  float _3619;
  float4 _3625;
  int _3649;
  bool _3655;
  int _3658;
  int _3659;
  float _3665;
  float _3666;
  float4 _3677;
  float _3688;
  float _3690;
  float _3693;
  float _3696;
  float _3709;
  float _3710;
  float _3711;
  float _3716;
  int _3718;
  float _3721;
  float _3732;
  float _3750;
  float _3762;
  bool _3763;
  float _3766;
  float _3814;
  float _3815;
  float _3816;
  float _3821;
  float _3824;
  float _3831;
  float _3832;
  half4 _3877;
  float _3882;
  float _3883;
  float _3884;
  uint _3888;
  float _3904;
  float _3905;
  float _3906;
  float _3908;
  float _3920;
  bool _3921;
  float _3924;
  float _3927;
  float _3928;
  float _3930;
  float _3931;
  float _3938;
  float _3942;
  float _3944;
  float _3948;
  float _3950;
  float _3951;
  float _3954;
  float _3961;
  float _3966;
  float _3968;
  float _3976;
  float _3978;
  float _3982;
  float _3984;
  float _3985;
  float _3988;
  float _3995;
  float _4000;
  float _4002;
  float _4008;
  float _4009;
  float _4010;
  float _4011;
  float _4019;
  float _4021;
  float _4022;
  float _4023;
  float _4024;
  float _4025;
  float _4026;
  float _4027;
  float _4033;
  float _4038;
  float _4040;
  float _4044;
  float _4052;
  float _4059;
  float2 _4087;
  int _4091;
  float _4104;
  float _4105;
  float _4109;
  float _4111;
  float _4127;
  float _4128;
  float _4129;
  float _4145;
  float _4147;
  float _4153;
  float _4161;
  float _4165;
  float _4168;
  float _4174;
  float _4193;
  float _4194;
  float _4202;
  float _4204;
  float _4211;
  float _4212;
  float _4213;
  float _4214;
  float _4230;
  float _4231;
  float _4232;
  float _4234;
  float _4236;
  float _4237;
  float _4238;
  float _4239;
  float _4247;
  float _4248;
  bool _4251;
  bool _4254;
  bool _4262;
  float _4275;
  float _4276;
  float _4277;
  uint16_t _4279;
  bool _4299;
  float _4303;
  float _4304;
  float _4305;
  float _4306;
  float _4308;
  float _4309;
  float _4317;
  float _4322;
  float _4323;
  float _4324;
  float _4326;
  float _4327;
  float _4328;
  float _4329;
  bool _4330;
  float _4334;
  float _4350;
  float _4360;
  float _4361;
  float _4362;
  float _4363;
  int _4364;
  bool _4365;
  bool _4368;
  float _4371;
  float _4382;
  float _4391;
  float _4392;
  bool _4394;
  float _4396;
  float _4397;
  float _4398;
  float _4423;
  float _4426;
  float _4429;
  float _4430;
  float _4432;
  float _4433;
  float _4438;
  float _4439;
  float _4440;
  float _4441;
  float _4442;
  float _4443;
  float _4445;
  float _4446;
  float _4447;
  float _4448;
  float _4449;
  float _4450;
  float _4452;
  float _4454;
  float _4455;
  float _4457;
  bool _4458;
  bool _4459;
  bool _4460;
  float _4462;
  float _4464;
  int _4468;
  int _4472;
  float _4491;
  float _4495;
  float4 _4500;
  float _4507;
  float _4508;
  float _4509;
  float _4510;
  float _4521;
  float _4522;
  float _4528;
  float _4532;
  float _4533;
  float _4534;
  float _4538;
  float _4539;
  float _4540;
  float _4547;
  float _4551;
  float _4556;
  float _4558;
  float _4560;
  int _4562;
  float _4567;
  float _4569;
  float _4570;
  float _4572;
  float _4573;
  float _4574;
  float _4575;
  float _4576;
  float _4580;
  float _4581;
  float _4582;
  float _4583;
  float _4585;
  float _4591;
  float _4597;
  float _4598;
  float _4604;
  float _4607;
  float _4623;
  float _4632;
  float _4637;
  float _4643;
  float _4644;
  float _4648;
  float _4649;
  float _4654;
  float _4666;
  float _4670;
  float _4680;
  float _4681;
  float _4685;
  float _4687;
  float _4688;
  float _4704;
  float _4711;
  float _4721;
  float _4732;
  float _4737;
  float _4756;
  float _4758;
  float _4760;
  float _4762;
  float _4769;
  float _4770;
  float _4771;
  float _4781;
  float _4782;
  float _4783;
  bool _4795;
  bool _4796;
  bool _4797;
  float _4804;
  float _4812;
  float _4818;
  float _4819;
  float _4820;
  float _4821;
  float _4822;
  float _4823;
  float _4824;
  float _4831;
  float _4844;
  float _4847;
  float _4848;
  float _4850;
  float _4853;
  float _4854;
  float _4855;
  float _4859;
  float _4860;
  float _4861;
  float _4862;
  float _4863;
  float _4864;
  float _4876;
  float _4880;
  float _4884;
  float _4885;
  float _4886;
  float _4887;
  float _4899;
  float _4903;
  float _4919;
  float _4924;
  float _4925;
  float _4935;
  float _4960;
  float _4976;
  float _4977;
  float _4978;
  float _4979;
  float _4982;
  float _4983;
  float _4984;
  float _4989;
  float _4990;
  float _5017;
  float _5020;
  float _5021;
  float _5023;
  float _5026;
  float _5027;
  float _5031;
  float _5032;
  float _5033;
  float _5035;
  float _5036;
  float _5048;
  float _5052;
  float _5073;
  float _5085;
  float _5089;
  float _5096;
  float _5113;
  float _5114;
  float _5123;
  float _5147;
  float _5151;
  float _5152;
  float _5153;
  float _5154;
  float _5155;
  float _5156;
  float _5158;
  float _5159;
  float _5160;
  float _5161;
  float _5162;
  float _5163;
  float _5164;
  float _5166;
  float _5168;
  float _5170;
  float _5181;
  float _5184;
  float _5239;
  float _5240;
  float _5241;
  float _5263;
  float _5277;
  float _5289;
  float _5293;
  float _5294;
  float _5296;
  float _5301;
  float _5309;
  float _5315;
  float _5317;
  float _5322;
  float _5337;
  float _5347;
  float _5350;
  float _5352;
  float _5368;
  float _5369;
  float _5370;
  float _5376;
  float2 _5385;
  float2 _5388;
  float2 _5391;
  float _5400;
  float _5401;
  float _5402;
  float _5403;
  float _5404;
  float _5405;
  float _5406;
  float _5407;
  float _5408;
  float _5409;
  float _5410;
  float _5411;
  float _5412;
  float _5413;
  float _5414;
  float _5415;
  float _5416;
  float _5417;
  float _5427;
  float _5428;
  float _5429;
  float _5430;
  float _5431;
  float _5432;
  float _5440;
  float _5441;
  float _5442;
  float _5443;
  float _5445;
  float _5446;
  float _5447;
  float _5448;
  float _5449;
  float _5450;
  float _5454;
  float _5455;
  float _5465;
  float _5488;
  float _5492;
  float _5496;
  float _5514;
  float _5521;
  float _5522;
  float _5523;
  float _5527;
  float _5534;
  float _5541;
  float _5549;
  float _5570;
  float _5602;
  float _5612;
  float _5636;
  float _5637;
  float _5638;
  float _5640;
  float _5642;
  float _5644;
  float _5665;
  float _5667;
  float _5674;
  float _5677;
  float _5678;
  float _5680;
  float4 _5688;
  float _5692;
  float _5693;
  float _5694;
  float _5696;
  float _5700;
  float _5701;
  float _5702;
  float _5704;
  float _5705;
  float _5706;
  float _5707;
  float _5719;
  float _5720;
  float _5723;
  float _5724;
  float _5738;
  float _5740;
  float _5742;
  float _5743;
  float _5745;
  float _5761;
  float _5768;
  float _5773;
  float _5802;
  float _5803;
  float _5804;
  int _5806;
  uint _5807;
  bool _5822;
  float _5829;
  float _5841;
  float _5861;
  float _5863;
  float _5867;
  float _5870;
  float _5871;
  float _5873;
  float _5874;
  float _5884;
  float _5887;
  float _5888;
  float _5892;
  float _5899;
  float _5900;
  float _5901;
  float _5902;
  float _5903;
  float _5920;
  float _5921;
  float _5922;
  float _5923;
  float _5924;
  float _5925;
  float _5926;
  float _5927;
  float _5928;
  float _5929;
  float _5930;
  float _5931;
  float _5932;
  float _5957;
  float _5958;
  float _5959;
  float _5960;
  float _5973;
  float _5974;
  float _5975;
  float _5976;
  float _5977;
  float _5978;
  float _5979;
  float _5981;
  float _5986;
  float _5988;
  float _5991;
  float _5994;
  float _6005;
  float _6006;
  float _6012;
  float _6023;
  float _6050;
  float _6054;
  float _6056;
  float _6057;
  float _6060;
  float _6067;
  float _6072;
  float _6074;
  float _6078;
  float _6091;
  float _6095;
  float _6096;
  float _6097;
  float _6099;
  float _6100;
  half _6107;
  half _6108;
  half _6109;
  int _6110;
  float _6128;
  float _6129;
  float _6130;
  float _6131;
  float _6137;
  float _6144;
  float _6145;
  float _6146;
  float _6147;
  float _6148;
  float _6149;
  float2 _6161;
  float _6170;
  float _6171;
  float _6172;
  float _6174;
  float _6181;
  float _6182;
  float _6183;
  float _6200;
  float _6201;
  float _6202;
  float _6203;
  float _6214;
  half _6224;
  half _6225;
  half _6226;
  float _6235;
  float _6236;
  float _6244;
  float _6265;
  float _6283;
  float _6284;
  float _6285;
  float _6289;
  float _6290;
  float _6291;
  float _6320;
  float _6321;
  float _6322;
  float _6323;
  float _6336;
  float _6337;
  float _6338;
  float _6356;
  float _6357;
  float _6358;
  float _6360;
  float _6361;
  float _6362;
  float _6363;
  float _6364;
  float _6365;
  float _6369;
  float _6370;
  float _6371;
  float _6375;
  float _6376;
  float _6377;
  bool _6390;
  float _6392;
  float _6405;
  float _6406;
  float _6407;
  float _6408;
  float _6409;
  float _6410;
  float _6414;
  float _6415;
  float _6416;
  float _6420;
  float _6421;
  float _6422;
  int _6447;
  float _6452;
  float _6455;
  float _6462;
  float _6463;
  float _6464;
  float _6470;
  float _6474;
  float _6475;
  float _6476;
  float _6477;
  float _6478;
  float _6479;
  float _6483;
  float _6484;
  int _6486;
  int _6487;
  float _6488;
  float _6489;
  float _6490;
  float _6492;
  int _6496;
  int _6497;
  float _6517;
  float _6518;
  float _6520;
  float _6530;
  float3 _6535;
  float _6542;
  float _6543;
  float _6544;
  bool _6570;
  int _6595;
  float _6615;
  float _6619;
  float _6633;
  float _6634;
  float _6635;
  float _6640;
  float _6641;
  float _6642;
  float _6651;
  float _6655;
  float _6658;
  float _6659;
  float _6663;
  int _59[4];
  _73 = (int)(SV_GroupID.x) & 15;
  _74 = (uint)((uint)(_73)) >> 2;
  _82 = asint(__3__35__0__0__TileConstantBuffer_raw_uint[((int)((uint)(SV_GroupID.x) >> 7))]);
  _83 = _82.x;
  _84 = _82.y;
  _85 = _82.z;
  _86 = _82.w;
  _59[0] = _83;
  _59[1] = _84;
  _59[2] = _85;
  _59[3] = _86;
  _92 = _59[(((uint)(SV_GroupID.x) >> 5) & 3)];
  _96 = select((((int)(SV_GroupID.x) & 16) == 0), _92, ((uint)((uint)(_92)) >> 16));
  _102 = (uint)((uint)((uint)((int)((int)(_73) - (int)((int)(_74) << 2)) << 3)) + (uint)(SV_GroupThreadID.x)) + (uint)((uint)(((int)((uint)((uint)(_96)) << 5)) & 8160));
  _104 = (uint)((uint)((uint)((int)(_74) << 3)) + (uint)(SV_GroupThreadID.y)) + (uint)((uint)(((uint)((uint)(_96)) >> 3) & 8160));
  _105 = (float)((uint)((uint)(_102)));
  _106 = (float)((uint)((uint)(_104)));
  _107 = _105 + 0.5f;
  _108 = _106 + 0.5f;
  _110 = _bufferSizeAndInvSize.z;
  _111 = _bufferSizeAndInvSize.w;
  _112 = _107 * _110;
  _113 = _108 * _111;
  _115 = __3__36__0__0__g_depth.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_depth_load]
  _118 = __3__36__0__0__g_stencil.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_stencil_load]
  _120 = _118.x & 127;  // [sem: _3__36__0__0__g_stencil_load_derived]
  _122 = _nearFarProj.x;
  _123 = max(1e-07f, _115.x);  // [sem: _3__36__0__0__g_depth_load_derived]
  _124 = _122 / _123;
  _129 = or(or((_115.x < 1e-07f), (_115.x == 1.0f)), (_120 == 10));
  _130 = (float)((bool)(_129));
  _131 = QuadReadLaneAt(_130, 0);
  _132 = !(_131 == 0.0f);
  _133 = QuadReadLaneAt(_130, 1);
  _134 = !(_133 == 0.0f);
  _135 = QuadReadLaneAt(_130, 2);
  _136 = !(_135 == 0.0f);
  _137 = QuadReadLaneAt(_130, 3);
  _138 = !(_137 == 0.0f);
  if (!and(and(and(_132, _134), _136), _138)) {
    _145 = or(or(or(_132, _134), _136), _138);
    _147 = __3__36__0__0__g_baseColor.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_baseColor_load]
    _153 = __3__36__0__0__g_normal.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_normal_load]
    _162 = half(((float)((uint)((uint)(((uint)((uint)(_147.x)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _166 = half(((float)((uint)((uint)(_147.x & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _171 = half(((float)((uint)((uint)(((uint)((uint)(_147.y)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _175 = half(((float)((uint)((uint)(_147.y & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _180 = half(((float)((uint)((uint)(((uint)((uint)(_147.w)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _184 = half(((float)((uint)((uint)(_147.w & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _187 = (uint)((_153.w * 3.0f) + 0.5f);  // [sem: _3__36__0__0__g_normal_load_derived]
    _188 = (_187 == 1);
    _189 = (_187 == 3);
    _199 = (saturate(_153.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _200 = (saturate(_153.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _201 = (saturate(_153.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _203 = rsqrt(dot(float3(_199, _200, _201), float3(_199, _200, _201)));  // [sem: invLength]
    _207 = half(_203 * _199);
    _208 = half(_203 * _200);
    _209 = half(_201 * _203);
    _210 = _118.x & 126;  // [sem: _3__36__0__0__g_stencil_load_derived]
    if (!(_210 == 24)) {
      _224 = ((half)(_180 * 2.0h)) + -1.0h;
      _225 = ((half)(_184 * 2.0h)) + -1.0h;
      _230 = float(_224 + _225) * 0.5f;
      _231 = float(_224 - _225) * 0.5f;
      _235 = (1.0f - abs(_230)) - abs(_231);
      _237 = rsqrt(dot(float3(_230, _231, _235), float3(_230, _231, _235)));  // [sem: invLength]
      _244 = float(_207);
      _245 = float(_208);
      _246 = float(_209);
      _248 = select((_209 >= 0.0h), 1.0f, -1.0f);
      _251 = -0.0f - (1.0f / (_248 + _246));
      _252 = _245 * _251;
      _253 = _252 * _244;
      _254 = _248 * _244;
      _261 = float(half(_237 * _230));
      _262 = float(half(_237 * _231));
      _263 = float(half(_237 * _235));
      _279 = (half)(half(((float)((uint)((uint)(_147.z & 255)))) * 0.003921569f));
      _280 = (half)(half(((float)((uint)((uint)(((uint)((uint)(_147.z)) >> 8) & 255)))) * 0.003921569f));
      _281 = (half)(half(mad(_263, _244, mad(_262, _253, (_261 * (((_254 * _244) * _251) + 1.0f))))));
      _282 = (half)(half(mad(_263, _245, mad(_262, ((_252 * _245) + _248), ((_261 * _248) * _253)))));
      _283 = (half)(half(mad(_263, _246, mad(_262, (-0.0f - _245), (-0.0f - (_254 * _261))))));
    } else {
      _279 = _184;
      _280 = _180;
      _281 = _207;
      _282 = _208;
      _283 = _209;
    }
    _285 = rsqrt((half)(dot(half3(_281, _282, _283), half3(_281, _282, _283))));  // [sem: invLength]
    _286 = _285 * _281;
    _287 = _285 * _282;
    _288 = _285 * _283;
    _292 = saturate((half)(_162 * _162));  // [sem: expr_sat]
    _293 = saturate((half)(_166 * _166));  // [sem: expr_sat]
    _294 = saturate((half)(_171 * _171));  // [sem: expr_sat]
    // [sem: expr_sat]
    _310 = saturate((half)(((half)(((half)(_293 * 0.3395996h)) + ((half)(_292 * 0.61328125h)))) + ((half)(_294 * 0.04736328h))));
    // [sem: expr_sat]
    _311 = saturate((half)(((half)(((half)(_293 * 0.9165039h)) + ((half)(_292 * 0.07019043h)))) + ((half)(_294 * 0.013450623h))));
    // [sem: expr_sat]
    _312 = saturate((half)(((half)(((half)(_293 * 0.109558105h)) + ((half)(_292 * 0.020614624h)))) + ((half)(_294 * 0.8696289h))));
    bool __defer_278_511 = false;
    if ((uint)((int)(_120) + (int)(-65)) < (uint)2) {
      _512 = _175;
      _513 = _207;
      _514 = _208;
      _515 = _209;
      __defer_278_511 = true;
    } else {
      _317 = (_120 == 29);
      _319 = select(or((_120 == 24), _317), 0.0f, _175);
      if (_317) {
        _322 = _frameNumber.x;
        _325 = _bufferSizeAndInvSize.x;
        _337 = (uint)((uint)((_325 * ((float)((int)(_104)))) + ((float)((int)(_102))))) + (uint)((uint)((((int)((uint)((uint)((uint)(_322)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_322)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_322)) >> 5) + (int)(-939442524))));
        _345 = (uint)((uint)((((int)((uint)((uint)((uint)(_337)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_337)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_337)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_322));
        _353 = (uint)((uint)((((int)((uint)((uint)((uint)(_345)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_345)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_345)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_337));
        _361 = (uint)((uint)((((int)((uint)((uint)((uint)(_353)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_353)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_353)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_345));
        _369 = (uint)((uint)((((int)((uint)((uint)((uint)(_361)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_361)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_361)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_353));
        _377 = (uint)((uint)((((int)((uint)((uint)((uint)(_369)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_369)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_369)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_361));
        _385 = (uint)((uint)((((int)((uint)((uint)((uint)(_377)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_377)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_377)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_369));
        _393 = (uint)((uint)((((int)((uint)((uint)((uint)(_385)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_385)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_385)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_377));
        _401 = (uint)((uint)((((int)((uint)((uint)((uint)(_393)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_393)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_393)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_385));
        _409 = (uint)((uint)((((int)((uint)((uint)((uint)(_401)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_401)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_401)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_393));
        _417 = (uint)((uint)((((int)((uint)((uint)((uint)(_409)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_409)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_409)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_401));
        _425 = (uint)((uint)((((int)((uint)((uint)((uint)(_417)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_417)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_417)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_409));
        _433 = (uint)((uint)((((int)((uint)((uint)((uint)(_425)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_425)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_425)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_417));
        _441 = (uint)((uint)((((int)((uint)((uint)((uint)(_433)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_433)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_433)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_425));
        _449 = (uint)((uint)((((int)((uint)((uint)((uint)(_441)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_441)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_441)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_433));
        _457 = (uint)((uint)((((int)((uint)((uint)((uint)(_449)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_449)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_449)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_441));
        if ((_449 & 16777215) == 0) {
          _470 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_457)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_457)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_457)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_449))));
        } else {
          _470 = _449;
        }
        _481 = _bufferSizeAndInvSize.y;
        _499 = (int)(min(max(((((saturate(1.0f - (_124 * 0.015625f)) * 4.0f) * ((((float)((uint)((uint)(((int)((uint)((uint)(_470)) * (uint)(48271))) & 16777215)))) * 1.1920929e-07f) + -1.0f)) + ((float)((int)((int)((uint)((uint)(max((int)(1), (int)(_102)))) + (uint)(-1)))))) * 0.5f), 0.0f), ((_325 * 0.5f) + -2.0f)));
        _500 = (int)(min(max((((float)((int)((int)((uint)((uint)(max((int)(1), (int)(_104)))) + (uint)(-1))))) * 0.5f), 0.0f), ((_481 * 0.5f) + -2.0f)));
        _505 = _bufferSizeAndInvSize.z;
        _506 = _bufferSizeAndInvSize.w;
        _523 = _319;
        _524 = _286;
        _525 = _287;
        _526 = _288;
        _527 = _499;
        _528 = _500;
        _529 = ((_505 * 2.0f) * (((float)((int)(_499))) + 0.5f));
        _530 = ((_506 * 2.0f) * (((float)((int)(_500))) + 0.5f));
      } else {
        _512 = _319;
        _513 = _286;
        _514 = _287;
        _515 = _288;
        __defer_278_511 = true;
      }
    }
    if (__defer_278_511) {
      _523 = _512;
      _524 = _513;
      _525 = _514;
      _526 = _515;
      _527 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_102)))) + (uint)(-1))) >> 1);
      _528 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_104)))) + (uint)(-1))) >> 1);
      _529 = _112;
      _530 = _113;
    }
    _533 = __3__36__0__0__g_normalDepthHalf.GatherGreen(__3__40__0__0__g_samplerPoint, float2(_529, _530));  // [sem: _3__36__0__0__g_normalDepthHalf_gather]
    _538 = (uint)((uint)(_533.w)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _542 = (uint)((uint)(_533.z)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _546 = (uint)((uint)(_533.x)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _550 = (uint)((uint)(_533.y)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _555 = _nearFarProj.x;
    _560 = _555 / max(1e-07f, (((float)((uint)((uint)(_533.w & 16777215)))) * 5.960465e-08f));
    _561 = _555 / max(1e-07f, (((float)((uint)((uint)(_533.z & 16777215)))) * 5.960465e-08f));
    _562 = _555 / max(1e-07f, (((float)((uint)((uint)(_533.x & 16777215)))) * 5.960465e-08f));
    _563 = _555 / max(1e-07f, (((float)((uint)((uint)(_533.y & 16777215)))) * 5.960465e-08f));
    _576 = _temporalReprojectionParams.y;
    _577 = (max(0.0f, (_124 + -1.0f)) * 0.05f) * _576;
    _582 = max(0.0f, (abs(_124 - _560) - _577));
    _583 = max(0.0f, (abs(_124 - _561) - _577));
    _584 = max(0.0f, (abs(_124 - _562) - _577));
    _585 = max(0.0f, (abs(_124 - _563) - _577));
    _586 = _582 * _582;
    _587 = _583 * _583;
    _588 = _584 * _584;
    _589 = _585 * _585;
    _590 = _538 & 127;
    _591 = _542 & 127;
    _592 = _546 & 127;
    _593 = _550 & 127;
    bool __defer_522_638 = false;
    if ((uint)_120 > (uint)11) {
      if (!or((_120 == 40), or(((uint)_120 < (uint)21), (_120 == 107)))) {
        __defer_522_638 = true;
      } else {
        _641 = true;
        _642 = true;
      }
    } else {
      if (!(_210 == 6)) {
        __defer_522_638 = true;
      } else {
        _641 = true;
        _642 = true;
      }
    }
    if (__defer_522_638) {
      _641 = false;
      _642 = (_120 == 29);
    }
    _644 = _124 * _124;
    _649 = (_644 * 0.2f) + 1.0f;
    _651 = select(_642, -7.213475f, -72.13475f) * (1.0f / ((select(_642, 0.05f, 0.01f) * _644) + 1.0f));
    _678 = or((_210 == 66), (_120 == 52));
    _707 = __3__36__0__0__g_normalDepthHalf.GatherRed(__3__40__0__0__g_samplerPoint, float2(_529, _530));  // [sem: _3__36__0__0__g_normalDepthHalf_gather]
    _726 = min(1.0f, ((((float)((uint)((uint)(_707.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _727 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_707.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _728 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_707.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _730 = rsqrt(dot(float3(_726, _727, _728), float3(_726, _727, _728)));  // [sem: invLength]
    _734 = float(_524);
    _735 = float(_525);
    _736 = float(_526);
    _752 = min(1.0f, ((((float)((uint)((uint)(_707.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _753 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_707.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _754 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_707.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _756 = rsqrt(dot(float3(_752, _753, _754), float3(_752, _753, _754)));  // [sem: invLength]
    _775 = min(1.0f, ((((float)((uint)((uint)(_707.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _776 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_707.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _777 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_707.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _779 = rsqrt(dot(float3(_775, _776, _777), float3(_775, _776, _777)));  // [sem: invLength]
    _798 = min(1.0f, ((((float)((uint)((uint)(_707.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _799 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_707.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _800 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_707.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _802 = rsqrt(dot(float3(_798, _799, _800), float3(_798, _799, _800)));  // [sem: invLength]
    _807 = (_120 == 29);
    _808 = select(_807, 8192.0f, 256.0f);
    _821 = exp2(log2(saturate(dot(float3(_734, _735, _736), float3((_730 * _726), (_730 * _727), (_730 * _728))))) * _808);
    _822 = exp2(log2(saturate(dot(float3(_734, _735, _736), float3((_756 * _752), (_756 * _753), (_756 * _754))))) * _808);
    _823 = exp2(log2(saturate(dot(float3(_734, _735, _736), float3((_779 * _775), (_779 * _776), (_779 * _777))))) * _808);
    _824 = exp2(log2(saturate(dot(float3(_734, _735, _736), float3((_802 * _798), (_802 * _799), (_802 * _800))))) * _808);
    _829 = 1.0f / max(1e-06f, (((_822 + _821) + _823) + _824));
    _832 = ((select(or((_560 > 1e+06f), (_586 > _649)), 0.0f, exp2(_651 * _586)) * ((float)((bool)(!(_678 ^ or(((_538 & 126) == 66), (_590 == 52))))))) * _821) * _829;
    _835 = ((select(or((_561 > 1e+06f), (_587 > _649)), 0.0f, exp2(_651 * _587)) * ((float)((bool)(!(_678 ^ or(((_542 & 126) == 66), (_591 == 52))))))) * _822) * _829;
    _838 = ((select(or((_562 > 1e+06f), (_588 > _649)), 0.0f, exp2(_651 * _588)) * ((float)((bool)(!(_678 ^ or(((_546 & 126) == 66), (_592 == 52))))))) * _823) * _829;
    _841 = ((select(or((_563 > 1e+06f), (_589 > _649)), 0.0f, exp2(_651 * _589)) * ((float)((bool)(!(_678 ^ or(((_550 & 126) == 66), (_593 == 52))))))) * _824) * _829;
    if (_807) {
      _872 = abs(((((float)((int)(_102))) * 0.5f) + -0.25f) - ((float)((int)(_527))));
      _873 = abs(((((float)((int)(_104))) * 0.5f) + -0.25f) - ((float)((int)(_528))));
    } else {
      _861 = _frameNumber.x;
      _872 = (((float)((uint)((uint)((uint)((uint)(_102)) - (uint)((uint)((uint)(_527)) << 1)) - (uint)((uint)(_861 & 1))))) * 0.5f);
      _873 = (((float)((uint)((uint)((uint)((uint)(_104)) - (uint)((uint)((uint)(_528)) << 1)) - (uint)((uint)(((uint)((uint)(_861)) >> 1) & 1))))) * 0.5f);
    }
    _874 = saturate(_872);  // [sem: _872_sat]
    _875 = saturate(_873);  // [sem: _873_sat]
    _876 = 1.0f - _874;
    _877 = 1.0f - _875;
    _878 = _877 * _876;
    _879 = _877 * _874;
    _880 = _876 * _875;
    _881 = _875 * _874;
    _890 = and((_120 != 29), and((_841 == 0.0f), and((_838 == 0.0f), and((_832 == 0.0f), (_835 == 0.0f)))));
    _907 = saturate(_878 * select(_890, ((float)((bool)(_560 < 1e+06f))), _832));  // [sem: expr_sat]
    _908 = saturate(_879 * select(_890, ((float)((bool)(_561 < 1e+06f))), _835));  // [sem: expr_sat]
    _909 = saturate(_880 * select(_890, ((float)((bool)(_562 < 1e+06f))), _838));  // [sem: expr_sat]
    _910 = saturate(_881 * select(_890, ((float)((bool)(_563 < 1e+06f))), _841));  // [sem: expr_sat]
    _911 = dot(float4(_907, _908, _909, _910), float4(1.0f, 1.0f, 1.0f, 1.0f));
    _912 = max(0.0f, _911);
    _917 = saturate(_907 / _912);  // [sem: expr_sat]
    _918 = saturate(_908 / _912);  // [sem: expr_sat]
    _919 = saturate(_909 / _912);  // [sem: expr_sat]
    _920 = saturate(_910 / _912);  // [sem: expr_sat]
    _924 = (float)((bool)(and(or(or(or((_593 == 40), or((_593 == 6), or((_593 == 107), ((uint)((int)(_593) + (int)(-12)) < (uint)9)))), or(or((_592 == 40), or((_592 == 6), or((_592 == 107), ((uint)((int)(_592) + (int)(-12)) < (uint)9)))), or(or((_590 == 40), or((_590 == 6), or((_590 == 107), ((uint)((int)(_590) + (int)(-12)) < (uint)9)))), or((_591 == 40), or((_591 == 6), or((_591 == 107), ((uint)((int)(_591) + (int)(-12)) < (uint)9))))))), _641), (_911 < 0.0001f))));
    _933 = ((_878 - _917) * _924) + _917;
    _934 = ((_879 - _918) * _924) + _918;
    _935 = ((_880 - _919) * _924) + _919;
    _936 = ((_881 - _920) * _924) + _920;
    _938 = __3__36__0__0__g_diffuseResult.Load(int3(_527, _528, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _948 = (uint)((uint)(_527)) + (uint)(1);
    _949 = __3__36__0__0__g_diffuseResult.Load(int3(_948, _528, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _962 = (uint)((uint)(_528)) + (uint)(1);
    _963 = __3__36__0__0__g_diffuseResult.Load(int3(_527, _962, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _976 = __3__36__0__0__g_diffuseResult.Load(int3(_948, _962, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _986 = (((float(_949.x) * _934) + (float(_938.x) * _933)) + (float(_963.x) * _935)) + (float(_976.x) * _936);
    _987 = (((float(_949.y) * _934) + (float(_938.y) * _933)) + (float(_963.y) * _935)) + (float(_976.y) * _936);
    _988 = (((float(_949.z) * _934) + (float(_938.z) * _933)) + (float(_963.z) * _935)) + (float(_976.z) * _936);
    _990 = __3__36__0__0__g_specularResult.Load(int3(_527, _528, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _997 = __3__36__0__0__g_specularResult.Load(int3(_948, _528, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _1007 = __3__36__0__0__g_specularResult.Load(int3(_527, _962, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _1017 = __3__36__0__0__g_specularResult.Load(int3(_948, _962, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _1034 = or(((uint)((int)(_120) + (int)(-27)) < (uint)2), or((_120 == 26), or(((uint)((int)(_120) + (int)(-105)) < (uint)2), _189)));
    _1036 = (_112 * 2.0f) + -1.0f;
    _1038 = 1.0f - (_113 * 2.0f);
    _1040 = _invViewProjRelative[0].x;
    _1041 = _invViewProjRelative[1].x;
    _1042 = _invViewProjRelative[2].x;
    _1043 = _invViewProjRelative[3].x;
    _1045 = _invViewProjRelative[0].y;
    _1046 = _invViewProjRelative[1].y;
    _1047 = _invViewProjRelative[2].y;
    _1048 = _invViewProjRelative[3].y;
    _1050 = _invViewProjRelative[0].z;
    _1051 = _invViewProjRelative[1].z;
    _1052 = _invViewProjRelative[2].z;
    _1053 = _invViewProjRelative[3].z;
    _1055 = _invViewProjRelative[0].w;
    _1056 = _invViewProjRelative[1].w;
    _1057 = _invViewProjRelative[2].w;
    _1058 = _invViewProjRelative[3].w;
    _1074 = mad(_1053, _123, mad(_1048, _1038, (_1043 * _1036))) + _1058;
    _1075 = (mad(_1050, _123, mad(_1045, _1038, (_1040 * _1036))) + _1055) / _1074;
    _1076 = (mad(_1051, _123, mad(_1046, _1038, (_1041 * _1036))) + _1056) / _1074;
    _1077 = (mad(_1052, _123, mad(_1047, _1038, (_1042 * _1036))) + _1057) / _1074;
    _1079 = rsqrt(dot(float3(_1075, _1076, _1077), float3(_1075, _1076, _1077)));  // [sem: invLength]
    _1080 = _1079 * _1075;
    _1081 = _1079 * _1076;
    _1082 = _1079 * _1077;
    _1083 = (_120 == 33);
    _1085 = (_120 == 53);
    _1089 = (_120 == 54);
    if (or(or(_1089, or((_210 == 64), or(_1085, or(_1083, _678)))), or((_120 == 55), _1034))) {
      _1096 = __3__36__0__0__g_character.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_character_load]
      _1102 = _1096.x;  // [sem: _3__36__0__0__g_character_load_derived]
      _1103 = _1096.y;  // [sem: _3__36__0__0__g_character_load_derived]
      _1104 = _1096.z;  // [sem: _3__36__0__0__g_character_load_derived]
      _1105 = _1096.w;  // [sem: _3__36__0__0__g_character_load_derived]
    } else {
      _1102 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _1103 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _1104 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _1105 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
    }
    bool __defer_1101_1121 = false;
    if (!_1083) {
      if (_1085) {
        if ((((int)((uint)((_1104 * 255.0f) + 0.5f))) & 224) == 0) {
          _1148 = 51;
          _1149 = _523;
          _1150 = 0.0f;
          _1151 = 0.0f;
          _1152 = 0.0f;
          _1153 = 0.0f;
        } else {
          __defer_1101_1121 = true;
        }
      } else {
        if (_1089) {
          if ((((int)((uint)((_1104 * 255.0f) + 0.5f))) & 127) == 0) {
            _1148 = 51;
            _1149 = _523;
            _1150 = 0.0f;
            _1151 = 0.0f;
            _1152 = 0.0f;
            _1153 = 0.0f;
          } else {
            _1148 = 54;
            _1149 = _523;
            _1150 = 0.0f;
            _1151 = 0.0f;
            _1152 = 0.0f;
            _1153 = 0.0f;
          }
        } else {
          _1148 = _120;
          _1149 = _523;
          _1150 = 0.0f;
          _1151 = 0.0f;
          _1152 = 0.0f;
          _1153 = 0.0f;
        }
      }
    } else {
      __defer_1101_1121 = true;
    }
    if (__defer_1101_1121) {
      _1124 = (uint)((_1104 * 255.0f) + 0.5f);
      _1126 = ((uint)((uint)(_1124)) >> 5) & 7;
      if (!(_1126 == 0)) {
        _1133 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_1126) + (int)(1)))];
        _1134 = _1133.x;
        _1135 = _1133.y;
        _1139 = min((1.0f - _1135), _1134);
        _1140 = (((float)((uint)((uint)(_1124 & 31)))) * 0.032258064f);
        _1141 = _1135;
        _1142 = _1134;
      } else {
        _1139 = 0.0f;
        _1140 = 0.0f;
        _1141 = 0.0f;
        _1142 = 0.0f;
      }
      _1144 = _effectiveMetallicForVelvet;
      _1148 = _120;
      _1149 = (half)(half(_1144 * _1142));
      _1150 = _1139;
      _1151 = _1140;
      _1152 = _1141;
      _1153 = _1142;
    }
    _1155 = ((_1148 & 126) == 66);
    _1156 = (_1148 == 52);
    _1157 = or(_1156, _1155);
    bool __defer_1147_1223 = false;
    bool __defer_1147_1217 = false;
    bool __defer_1147_1190 = false;
    bool __defer_1147_1180 = false;
    if (_1157) {
      _1160 = _frameNumber.x;
      _1163 = (float)((uint)((uint)(((int)((uint)((uint)(_1160)) * (uint)(73))) & 127)));
      _1166 = float(_1149);
      bool __defer_1158_1179 = false;
      if (or(_1156, (_1148 == 67))) {
        if (!(_1166 > (frac(frac(dot(float2(((_1163 * 32.665f) + _105), ((_1163 * 11.815f) + _106)), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 0.2f))) {
          if (_1156) {
            _1191 = 1.0f;
            __defer_1147_1190 = true;
          } else {
            __defer_1158_1179 = true;
          }
        } else {
          _1647 = _1166;
          _1648 = 0.0h;
          _1649 = _734;
          _1650 = _735;
          _1651 = _736;
          _1652 = 51;
          _1653 = _986;
          _1654 = _987;
          _1655 = _988;
          _1656 = 0.0f;
          _1657 = 0.0f;
          _1658 = 0.0f;
        }
      } else {
        __defer_1158_1179 = true;
      }
      if (__defer_1158_1179) {
        if (_1155) {
          _1218 = _1166;
          _1219 = 0.0h;
          _1220 = ((_1102 * 2.0f) + -1.0f);
          _1221 = ((_1103 * 2.0f) + -1.0f);
          _1222 = ((_1104 * 2.0f) + -1.0f);
          __defer_1147_1217 = true;
        } else {
          _1181 = _1166;
          _1182 = 0.0h;
          __defer_1147_1180 = true;
        }
      }
    } else {
      _1181 = 0.0f;
      _1182 = _1149;
      __defer_1147_1180 = true;
    }
    if (__defer_1147_1180) {
      if (_1156) {
        _1191 = _1181;
        __defer_1147_1190 = true;
      } else {
        _1218 = _1181;
        _1219 = _1182;
        _1220 = _734;
        _1221 = _735;
        _1222 = _736;
        __defer_1147_1217 = true;
      }
    }
    if (__defer_1147_1190) {
      _1194 = (_1102 * 2.0f) + -1.0f;
      _1195 = (_1103 * 2.0f) + -1.0f;
      _1197 = 1.0f - abs(_1194);
      _1198 = abs(_1195);
      _1199 = _1197 - _1198;
      if (!(_1199 >= 0.0f)) {
        _1210 = ((1.0f - _1198) * select((_1194 >= 0.0f), 1.0f, -1.0f));
        _1211 = (_1197 * select((_1195 >= 0.0f), 1.0f, -1.0f));
      } else {
        _1210 = _1194;
        _1211 = _1195;
      }
      _1213 = rsqrt(dot(float3(_1210, _1211, _1199), float3(_1210, _1211, _1199)));  // [sem: invLength]
      _1224 = _1191;
      _1225 = 0.0h;
      _1226 = (_1213 * _1210);
      _1227 = (_1213 * _1211);
      _1228 = (_1213 * _1199);
      __defer_1147_1223 = true;
    }
    if (__defer_1147_1217) {
      if (_1157) {
        _1224 = _1218;
        _1225 = _1219;
        _1226 = _1220;
        _1227 = _1221;
        _1228 = _1222;
        __defer_1147_1223 = true;
      } else {
        _1647 = _1218;
        _1648 = _1219;
        _1649 = _1220;
        _1650 = _1221;
        _1651 = _1222;
        _1652 = _1148;
        _1653 = _986;
        _1654 = _987;
        _1655 = _988;
        _1656 = 0.0f;
        _1657 = 0.0f;
        _1658 = 0.0f;
      }
    }
    if (__defer_1147_1223) {
      _1230 = _renderParams.z;
      if (!(_1230 > 0.0f)) {
        _1234 = _renderParams2.y;
        if (!(_1234 > 0.0f)) {
          _1240 = (half)(saturate((half)(_280 + 0.15002441h)));
        } else {
          _1240 = _280;
        }
      } else {
        _1240 = _280;
      }
      _1241 = float(_1240);
      _1242 = float(_310);
      _1243 = float(_311);
      _1244 = float(_312);
      _1245 = -0.0f - _1080;
      _1246 = -0.0f - _1081;
      _1247 = -0.0f - _1082;
      _1249 = _bevelParams.y;
      if (_1156) {
        _1253 = _globalLightParams.z;
        _1257 = _globalLightParams.w;
        _1262 = (((asfloat(_1253) * _1241) + _1249) + (asfloat(_1257) * float(_279)));
      } else {
        _1262 = _1249;
      }
      _1263 = dot(float3(_1226, _1227, _1228), float3(_1245, _1246, _1247));
      _1267 = _1245 - (_1263 * _1226);
      _1268 = _1246 - (_1263 * _1227);
      _1269 = _1247 - (_1263 * _1228);
      _1270 = dot(float3(_1267, _1268, _1269), float3(_1267, _1268, _1269));
      _1274 = rsqrt((_1270 * _1270) + 0.0001f) * _1270;
      _1280 = _debugNormal.y;
      _1282 = _1241 * _1241;
      _1284 = _variableRateShadingParams.z;
      _1286 = saturate(_1284 * _1282);  // [sem: expr_sat]
      _1287 = _variableRateShadingParams.w;
      _1289 = saturate(_1287 * _1282);  // [sem: expr_sat]
      _1290 = log2(_1242);
      _1291 = log2(_1243);
      _1292 = log2(_1244);
      _1296 = _1263 * 2.0f;
      _1297 = _1296 - _1262;
      _1308 = (1.3870968f - (_1274 * 0.516129f)) * sqrt(saturate((_1274 * 0.5f) + 0.5f));
      _1313 = 1.0f - sqrt(saturate(1.0f - (_1308 * _1308)));
      _1314 = _1313 * _1313;
      _1318 = 0.9534794f - ((_1314 * _1314) * (_1313 * 0.9534794f));
      _1319 = _1308 * 0.6451613f;
      _1323 = sqrt(1.0f - (_1319 * _1319)) * 0.5f;
      _1335 = ((_1318 * _1318) * (exp2((((_1297 * _1297) * -0.5f) / (_1286 * _1286)) * 1.442695f) / (_1286 * 2.5066283f))) * exp2(-5.741926f - (_1274 * 5.265837f));
      _1339 = _1296 - (_1280 * _1262);
      _1361 = ((exp2((((_1339 * _1339) * -0.5f) / (_1289 * _1289)) * 1.442695f) / (_1289 * 2.5066283f)) * 0.06511277f) * exp2((_1274 * 24.525816f) + -24.208424f);
      _1371 = min(0.0f, (-0.0f - ((_1335 * exp2(_1323 * _1290)) + (_1361 * exp2(log2(exp2(_1290)) * 0.8f)))));
      _1372 = min(0.0f, (-0.0f - ((_1335 * exp2(_1323 * _1291)) + (_1361 * exp2(log2(exp2(_1291)) * 0.8f)))));
      _1373 = min(0.0f, (-0.0f - ((_1335 * exp2(_1323 * _1292)) + (_1361 * exp2(log2(exp2(_1292)) * 0.8f)))));
      _1382 = saturate(abs(dot(float3(_1245, _1246, _1247), float3(_1226, _1227, _1228))));  // [sem: expr_sat]
      // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
      _1391 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1382, _1241, saturate(sqrt(exp2(_1290 * 1.5f)))), 0.0f);
      // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
      _1394 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1382, _1241, saturate(sqrt(exp2(_1291 * 1.5f)))), 0.0f);
      // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
      _1397 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1382, _1241, saturate(sqrt(exp2(_1292 * 1.5f)))), 0.0f);
      _1402 = min(0.99f, _1391.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _1403 = min(0.99f, _1394.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _1404 = min(0.99f, _1397.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _1405 = min(0.99f, _1391.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _1406 = min(0.99f, _1394.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _1407 = min(0.99f, _1397.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _1408 = _1402 * _1402;
      _1409 = _1403 * _1403;
      _1410 = _1404 * _1404;
      _1411 = _1405 * _1405;
      _1412 = _1406 * _1406;
      _1413 = _1407 * _1407;
      _1414 = _1411 * _1405;
      _1415 = _1412 * _1406;
      _1416 = _1413 * _1407;
      _1417 = 1.0f - _1408;
      _1418 = 1.0f - _1409;
      _1419 = 1.0f - _1410;
      _1429 = _1417 * _1417;
      _1430 = _1418 * _1418;
      _1431 = _1419 * _1419;
      _1432 = _1429 * _1417;
      _1433 = _1430 * _1418;
      _1434 = _1431 * _1419;
      _1442 = min(max(_1241, 0.18f), 0.6f);
      _1443 = _1442 * _1442;
      _1444 = _1443 * 0.25f;
      _1445 = _1443 * 4.0f;
      _1447 = (_1403 + _1402) + _1404;
      _1448 = _1402 / _1447;
      _1449 = _1403 / _1447;
      _1450 = _1404 / _1447;
      _1451 = dot(float3(_1443, _1444, _1445), float3(_1448, _1449, _1450));
      _1452 = _1451 * _1451;
      _1453 = asin(min(max(_1263, -1.0f), 1.0f));
      _1454 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_1448, _1449, _1450));
      _1464 = _1454 * _1454;
      _1487 = (_1406 + _1405) + _1407;
      _1491 = dot(float3(_1443, _1444, _1445), float3((_1405 / _1487), (_1406 / _1487), (_1407 / _1487)));
      _1495 = sqrt((_1491 * _1491) + (_1452 * 2.0f));
      _1513 = (_1491 * 3.0f) + (_1451 * 2.0f);
      _1520 = (((_1414 + _1405) * ((_1408 * 0.7f) + 1.0f)) * _1495) / ((_1513 * _1414) + _1405);
      _1521 = (((_1415 + _1406) * ((_1409 * 0.7f) + 1.0f)) * _1495) / ((_1513 * _1415) + _1406);
      _1522 = (((_1416 + _1407) * ((_1410 * 0.7f) + 1.0f)) * _1495) / ((_1513 * _1416) + _1407);
      _1531 = _1453 - (((_1464 * (((_1408 * 4.0f) * _1411) + (_1429 * 2.0f))) * (1.0f - ((_1411 * 2.0f) / _1429))) / _1432);
      _1538 = _1453 - (((_1464 * (((_1409 * 4.0f) * _1412) + (_1430 * 2.0f))) * (1.0f - ((_1412 * 2.0f) / _1430))) / _1433);
      _1545 = _1453 - (((_1464 * (((_1410 * 4.0f) * _1413) + (_1431 * 2.0f))) * (1.0f - ((_1413 * 2.0f) / _1431))) / _1434);
      _1573 = exp2((((_1453 * _1453) * -0.5f) / _1452) * 1.442695f) * 0.7f;
      _1574 = ((((((_1414 * _1408) / _1432) + ((_1405 * _1408) / _1417)) * 4.3982296f) * exp2((((_1531 * _1531) * -0.5f) / ((_1520 * _1520) + _1452)) * 1.442695f)) + ((((_1391.x + _1371) * 0.25f) - _1371) * 6.2831855f)) * _1573;
      _1575 = ((((((_1415 * _1409) / _1433) + ((_1406 * _1409) / _1418)) * 4.3982296f) * exp2((((_1538 * _1538) * -0.5f) / ((_1521 * _1521) + _1452)) * 1.442695f)) + ((((_1394.x + _1372) * 0.25f) - _1372) * 6.2831855f)) * _1573;
      _1576 = ((((((_1416 * _1410) / _1434) + ((_1407 * _1410) / _1419)) * 4.3982296f) * exp2((((_1545 * _1545) * -0.5f) / ((_1522 * _1522) + _1452)) * 1.442695f)) + ((((_1397.x + _1373) * 0.25f) - _1373) * 6.2831855f)) * _1573;
      if (!(_1148 == 67)) {
        _1581 = max(0.1f, _1224);
      } else {
        _1581 = 1.0f;
      }
      _1591 = max(0.01f, ((_1581 * (_1242 - _1574)) + _1574));
      _1592 = max(0.01f, ((_1581 * (_1243 - _1575)) + _1575));
      _1593 = max(0.01f, ((_1581 * (_1244 - _1576)) + _1576));
      _1595 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_527, _528, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
      _1602 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_948, _528, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
      _1612 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_527, _962, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
      _1622 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_948, _962, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
      _1636 = _exposure4.x;
      _1647 = _1224;
      _1648 = _1225;
      _1649 = _1226;
      _1650 = _1227;
      _1651 = _1228;
      _1652 = _1148;
      _1653 = (min(30000.0f, (_1636 * (((((_1602.x * _934) + (_1595.x * _933)) + (_1612.x * _935)) + (_1622.x * _936)) / _1591))) + _986);
      _1654 = (min(30000.0f, (_1636 * (((((_1602.y * _934) + (_1595.y * _933)) + (_1612.y * _935)) + (_1622.y * _936)) / _1592))) + _987);
      _1655 = (min(30000.0f, (_1636 * (((((_1602.z * _934) + (_1595.z * _933)) + (_1612.z * _935)) + (_1622.z * _936)) / _1593))) + _988);
      _1656 = _1591;
      _1657 = _1592;
      _1658 = _1593;
    }
    _1665 = -0.0f - min(0.0f, (-0.0f - _1653));
    _1666 = -0.0f - min(0.0f, (-0.0f - _1654));
    _1667 = -0.0f - min(0.0f, (-0.0f - _1655));
    _1669 = __3__36__0__0__g_sceneAO.Load(int3(_527, _528, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1676 = __3__36__0__0__g_sceneAO.Load(int3(_948, _528, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1685 = __3__36__0__0__g_sceneAO.Load(int3(_527, _962, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1694 = __3__36__0__0__g_sceneAO.Load(int3(_948, _962, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1701 = (((float(_1676.x) * _934) + (float(_1669.x) * _933)) + (float(_1685.x) * _935)) + (float(_1694.x) * _936);
    bool __defer_1646_1710 = false;
    if ((uint)_1652 > (uint)11) {
      _1708 = ((uint)_1652 < (uint)19);
      if (!((uint)_1652 < (uint)20)) {
        _1711 = _1708;
        __defer_1646_1710 = true;
      } else {
        _1714 = _1708;
        _1715 = true;
      }
    } else {
      if (!((uint)_1652 > (uint)10)) {
        _1711 = false;
        __defer_1646_1710 = true;
      } else {
        _1714 = false;
        _1715 = true;
      }
    }
    if (__defer_1646_1710) {
      _1714 = _1711;
      _1715 = (_1652 == 107);
    }
    _1720 = (_1652 == 65);
    _1721 = or(_1720, or(_1714, or((_1652 == 96), _1715)));
    _1724 = select(_1721, float(_1648), 0.0f);
    _1726 = ((uint)(_1652 & 24) > (uint)23);
    if (_1726) {
      _1728 = (_1652 == 29);
      if (_1728) {
        _1733 = float(saturate(_280));
      } else {
        _1733 = 0.0f;
      }
      _1735 = (uint)((half)(_279 * 255.0h));
      if (_188) {
        _1744 = select(((_1735 & 128) != 0), 1.0f, 0.0f);
        _1745 = (((float)((uint)((uint)(_1735 & 127)))) * 0.007874016f);
      } else {
        _1744 = 0.0f;
        _1745 = 0.0f;
      }
      _1746 = half(_1745);
      _1750 = (_1746 > 0.99902344h);
      _1755 = _1746;
      _1756 = (half)(select(or((_1652 == 24), _1728), 0.010002136f, _280));
      _1757 = (half)(select(_1750, 1.0f, _310));
      _1758 = (half)(select(_1750, 1.0f, _311));
      _1759 = (half)(select(_1750, 1.0f, _312));
      _1760 = _1744;
      _1761 = _1733;
    } else {
      _1755 = (half)(select(_1721, 0.0f, _1648));
      _1756 = _280;
      _1757 = _310;
      _1758 = _311;
      _1759 = _312;
      _1760 = 0.0f;
      _1761 = 0.0f;
    }
    // RenoDX: >>> [Patch: FoliageColorCorrect] [Version: 1.16.00]
    // Description: Applies RenoDX foliage color shaping to foliage stencil materials (stencil ids
    //              12..18) right after the shader has resolved the direct-diffuse base color for the
    //              pixel. Vanilla foliage albedo reads flat and yellow-green under strong sun, so the
    //              helper re-balances hue and saturation. The shadow-map visibility term from
    //              g_sceneShadowColor is passed in so foliage that is shadowed is not pushed through
    //              the fully sunlit shaping curve, which would otherwise make shaded leaves glow.
    //              Gated by FOLIAGE_COLOR_CORRECT; at 0 the block does not execute.
    if (FOLIAGE_COLOR_CORRECT > 0.0f && ((uint)(_120 - 12) < 7u)) {
      float3 _rndx_fcBaseColor = float3(float(_1757), float(_1758), float(_1759));
      half4 _rndx_fcShadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_102, _104, 0));
      float _rndx_fcShadowVis = saturate(dot(float3(_rndx_fcShadow.xyz), float3(0.2126f, 0.7152f, 0.0722f)));
      float3 _rndx_fcCorrected = FoliageColorCorrect(_rndx_fcBaseColor, _sunDirection.xyz, _rndx_fcShadowVis, float3(1.0f, 1.0f, 1.0f));
      float3 _rndx_fscColor = FoliageSelectiveColor(_rndx_fcCorrected);
      _1757 = half(_rndx_fscColor.x);
      _1758 = half(_rndx_fscColor.y);
      _1759 = half(_rndx_fscColor.z);
    }
    // RenoDX: <<< [Patch: FoliageColorCorrect]
    _1762 = _1652 & -2;
    _1763 = (_1762 == 66);
    _1764 = (_1652 == 52);
    _1765 = or(_1764, _1763);
    _1766 = -0.0f - _1080;
    _1767 = -0.0f - _1081;
    _1768 = -0.0f - _1082;
    _1769 = dot(float3(_1766, _1767, _1768), float3(_734, _735, _736));
    if (_1765) {
      _1773 = abs(_1769);
    } else {
      _1773 = _1769;
    }
    _1774 = saturate(_1773);  // [sem: _1773_sat]
    _1775 = _118.x & 128;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _1776 = (_1775 == 0);
    if (_1776) {
      bool __defer_1777_1793 = false;
      if ((uint)_120 > (uint)50) {
        if (!or(((_118.x & 125) == 105), ((uint)_120 < (uint)68))) {
          __defer_1777_1793 = true;
        } else {
          _1796 = true;
        }
      } else {
        if ((uint)_120 > (uint)10) {
          if ((uint)_120 < (uint)20) {
            if (_210 == 14) {
              __defer_1777_1793 = true;
            } else {
              _1796 = true;
            }
          } else {
            if (!((_118.x & 125) == 105)) {
              __defer_1777_1793 = true;
            } else {
              _1796 = true;
            }
          }
        } else {
          __defer_1777_1793 = true;
        }
      }
      if (__defer_1777_1793) {
        _1796 = (_120 == 98);
      }
    } else {
      _1796 = true;
    }
    [branch]
    if (_1726) {
      _1805 = (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(_102, _104, 0)))).x) & 16777215)))) * 5.960465e-08f);
    } else {
      _1805 = _115.x;
    }
    _1807 = _projToPrevProj[0].x;
    _1808 = _projToPrevProj[1].x;
    _1809 = _projToPrevProj[3].x;
    _1811 = _projToPrevProj[0].y;
    _1812 = _projToPrevProj[1].y;
    _1813 = _projToPrevProj[3].y;
    _1815 = _projToPrevProj[0].z;
    _1816 = _projToPrevProj[1].z;
    _1817 = _projToPrevProj[3].z;
    _1819 = _projToPrevProj[0].w;
    _1820 = _projToPrevProj[1].w;
    _1821 = _projToPrevProj[3].w;
    _1833 = mad(_1817, _1805, mad(_1813, _1038, (_1809 * _1036))) + _1821;
    if (_1796) {
      _1840 = __3__36__0__0__g_velocity.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1846 = (_1840.x * 2.0f);
      _1847 = (_1840.y * 2.0f);
    } else {
      _1846 = (((mad(_1815, _1805, mad(_1811, _1038, (_1807 * _1036))) + _1819) / _1833) - _1036);
      _1847 = (((mad(_1816, _1805, mad(_1812, _1038, (_1808 * _1036))) + _1820) / _1833) - _1038);
    }
    _1849 = _555 / max(1e-07f, _1805);
    _1850 = _1846 * 0.5f;
    _1851 = _1847 * 0.5f;
    _1852 = _1850 + _112;
    _1853 = _113 - _1851;
    _1861 = select(or(or((_1852 < 0.0f), (_1852 > 1.0f)), or((_1853 < 0.0f), (_1853 > 1.0f))), 1.0f, 0.0f);
    _1863 = _bufferSizeAndInvSize.x;
    _1864 = _bufferSizeAndInvSize.y;
    _1867 = (_1863 * _1852) + -0.5f;
    _1868 = (_1864 * _1853) + -0.5f;
    _1871 = (int)(floor(_1867));
    _1872 = (int)(floor(_1868));
    _1873 = (float)((int)(_1871));
    _1874 = (float)((int)(_1872));
    _1877 = _bufferSizeAndInvSize.z;
    _1878 = _bufferSizeAndInvSize.w;
    _1879 = (_1873 + 0.5f) * _1877;
    _1880 = (_1874 + 0.5f) * _1878;
    _1882 = __3__36__0__0__g_depthOpaquePrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1879, _1880));  // [sem: _3__36__0__0__g_depthOpaquePrev_gather]
    _1905 = mad(((uint)((uint)(_1882.w)) >> 24), 16777216, mad(((uint)((uint)(_1882.z)) >> 24), 65536, mad(((uint)((uint)(_1882.y)) >> 24), 256, ((uint)((uint)(_1882.x)) >> 24))));
    if (_1776) {
      bool __defer_1906_1924 = false;
      if ((uint)_120 > (uint)50) {
        if (!or((_120 == 98), or(((_118.x & 125) == 105), ((uint)_120 < (uint)68)))) {
          __defer_1906_1924 = true;
        } else {
          _1935 = 0.0f;
        }
      } else {
        if ((uint)_120 > (uint)10) {
          if ((uint)_120 < (uint)20) {
            if (_210 == 14) {
              __defer_1906_1924 = true;
            } else {
              _1935 = 0.0f;
            }
          } else {
            if (!((_118.x & 125) == 105)) {
              __defer_1906_1924 = true;
            } else {
              _1935 = 0.0f;
            }
          }
        } else {
          __defer_1906_1924 = true;
        }
      }
      if (__defer_1906_1924) {
        _1926 = _diffViewPosAccurate.x;
        _1927 = _diffViewPosAccurate.y;
        _1928 = _diffViewPosAccurate.z;
        _1930 = _viewDir.x;
        _1931 = _viewDir.y;
        _1932 = _viewDir.z;
        _1935 = dot(float3(_1930, _1931, _1932), float3(_1926, _1927, _1928));
      }
    } else {
      _1935 = 0.0f;
    }
    _1941 = _screenPercentage.x;
    _1942 = _screenPercentage.y;
    _1943 = _1941 * 2.0f;
    _1944 = _1943 * abs(_112 + -0.5f);
    _1945 = _1942 * 2.0f;
    _1946 = _1945 * abs(_113 + -0.5f);
    _1950 = sqrt(dot(float2(_1944, _1946), float2(_1944, _1946)) + 1.0f) * _1849;
    _1967 = _1943 * abs(_1852 + -0.5f);
    _1968 = _1945 * abs(_1853 + -0.5f);
    _1971 = sqrt(dot(float2(_1967, _1968), float2(_1967, _1968)) + 1.0f);
    _1986 = or(_641, ((uint)((int)(_1652) + (int)(-97)) < (uint)2));
    _1988 = _1849 * _1849;
    _1990 = (_1988 * select(_1986, 0.5f, 0.2f)) + 1.0f;
    _1994 = ((uint)((int)(_1652) + (int)(-51)) < (uint)17);
    if (_1994) {
      _1997 = _diffViewPosAccurate.x;
      _1998 = _diffViewPosAccurate.y;
      _1999 = _diffViewPosAccurate.z;
      _2013 = (1000.0f - (saturate((float)((bool)((sqrt(((_1997 * _1997) + (_1998 * _1998)) + (_1999 * _1999)) * 50.0f) > 1.0f))) * 875.0f));
    } else {
      _2013 = 50.0f;
    }
    _2019 = select(_1994, 0.0f, ((_576 * 0.1f) * max(0.0f, (_1849 + -1.0f))));
    _2024 = max(0.0f, (abs(_1950 - (_1971 * ((_555 / max(1e-07f, (((float)((uint)((uint)(_1882.x & 16777215)))) * 5.960465e-08f))) - _1935))) - _2019));
    _2025 = max(0.0f, (abs(_1950 - (_1971 * ((_555 / max(1e-07f, (((float)((uint)((uint)(_1882.y & 16777215)))) * 5.960465e-08f))) - _1935))) - _2019));
    _2026 = max(0.0f, (abs(_1950 - (_1971 * ((_555 / max(1e-07f, (((float)((uint)((uint)(_1882.z & 16777215)))) * 5.960465e-08f))) - _1935))) - _2019));
    _2027 = max(0.0f, (abs(_1950 - (_1971 * ((_555 / max(1e-07f, (((float)((uint)((uint)(_1882.w & 16777215)))) * 5.960465e-08f))) - _1935))) - _2019));
    _2028 = _2024 * _2024;
    _2029 = _2025 * _2025;
    _2030 = _2026 * _2026;
    _2031 = _2027 * _2027;
    _2033 = (-1.442695f / ((_1988 * 0.1f) + 1.0f)) * select(_1986, 0.2f, _2013);
    _2046 = select((_2028 > _1990), 0.0f, exp2(_2033 * _2028));
    _2047 = select((_2029 > _1990), 0.0f, exp2(_2029 * _2033));
    _2048 = select((_2030 > _1990), 0.0f, exp2(_2030 * _2033));
    _2049 = select((_2031 > _1990), 0.0f, exp2(_2031 * _2033));
    if (!_1726) {
      _2051 = _1905 & 127;
      _2052 = _1905 & 32512;
      _2053 = _1905 & 8323072;
      _2054 = _1905 & 2130706432;
      _2076 = ((uint)((int)(_2051) + (int)(-51)) < (uint)17);
      _2078 = ((uint)((uint)(_1905)) >> 8) & 127;
      _2080 = ((uint)((int)(_2078) + (int)(-51)) < (uint)17);
      _2082 = ((uint)((uint)(_1905)) >> 16) & 127;
      _2084 = ((uint)((int)(_2082) + (int)(-51)) < (uint)17);
      _2086 = ((uint)((uint)(_1905)) >> 24) & 127;
      _2088 = ((uint)((int)(_2086) + (int)(-51)) < (uint)17);
      _2101 = ((uint)((int)(_120) + (int)(-51)) < (uint)17);
      _2103 = or((_1775 != 0), _2101);
      _2112 = (_1652 == 6);
      _2134 = ((uint)((int)(_1652) + (int)(-105)) < (uint)3);
      _2192 = (_2046 * ((float)((bool)(and(or(_678, and((_2051 != 52), ((_1905 & 126) != 66))), (!or((_2103 ^ or(((_1905 & 128) != 0), _2076)), or((_2112 ^ (_2051 == 6)), or((_2101 ^ _2076), (_2134 ^ or((_2051 == 107), ((uint)((int)(_2051) + (int)(-105)) < (uint)2))))))))))));
      _2193 = (_2047 * ((float)((bool)(and(or(_678, and((_2052 != 13312), ((_1905 & 32256) != 16896))), (!or((_2103 ^ or(((_1905 & 32768) != 0), _2080)), or((_2112 ^ (_2052 == 1536)), or((_2101 ^ _2080), (_2134 ^ or(((_1905 & 32000) == 26880), (_2052 == 27136))))))))))));
      _2194 = (_2048 * ((float)((bool)(and(or(_678, and((_2053 != 3407872), ((_1905 & 8257536) != 4325376))), (!or((_2103 ^ or(((_1905 & 8388608) != 0), _2084)), or((_2112 ^ (_2053 == 393216)), or((_2101 ^ _2084), (_2134 ^ or(((_1905 & 8192000) == 6881280), (_2053 == 6946816))))))))))));
      _2195 = (_2049 * ((float)((bool)(and(or(_678, and((_2054 != 872415232), ((_1905 & 2113929216) != 1107296256))), (!or((_2103 ^ or(((int)_1905 < (int)0), _2088)), or((_2112 ^ (_2054 == 100663296)), or((_2101 ^ _2088), (_2134 ^ or(((_1905 & 2097152000) == 1761607680), (_2054 == 1778384896))))))))))));
      _2196 = ((int)(uint)((int)(or(or((_2054 == 671088640), ((uint)((int)(_2086) + (int)(-12)) < (uint)9)), or(or((_2053 == 2621440), ((uint)((int)(_2082) + (int)(-12)) < (uint)9)), or(or((_2051 == 40), ((uint)((int)(_2051) + (int)(-12)) < (uint)9)), or((_2052 == 10240), ((uint)((int)(_2078) + (int)(-12)) < (uint)9))))))));
    } else {
      _2192 = _2046;
      _2193 = _2047;
      _2194 = _2048;
      _2195 = _2049;
      _2196 = 0;
    }
    _2198 = __3__36__0__0__g_sceneNormalPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1879, _1880));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather]
    _2217 = min(1.0f, ((((float)((uint)((uint)(_2198.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2218 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2198.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2219 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2198.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2221 = rsqrt(dot(float3(_2217, _2218, _2219), float3(_2217, _2218, _2219)));  // [sem: invLength]
    _2226 = saturate(dot(float3(_734, _735, _736), float3((_2221 * _2217), (_2221 * _2218), (_2221 * _2219))));  // [sem: expr_sat]
    _2241 = min(1.0f, ((((float)((uint)((uint)(_2198.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2242 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2198.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2243 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2198.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2245 = rsqrt(dot(float3(_2241, _2242, _2243), float3(_2241, _2242, _2243)));  // [sem: invLength]
    _2250 = saturate(dot(float3(_734, _735, _736), float3((_2245 * _2241), (_2245 * _2242), (_2245 * _2243))));  // [sem: expr_sat]
    _2265 = min(1.0f, ((((float)((uint)((uint)(_2198.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2266 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2198.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2267 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2198.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2269 = rsqrt(dot(float3(_2265, _2266, _2267), float3(_2265, _2266, _2267)));  // [sem: invLength]
    _2274 = saturate(dot(float3(_734, _735, _736), float3((_2269 * _2265), (_2269 * _2266), (_2269 * _2267))));  // [sem: expr_sat]
    _2289 = min(1.0f, ((((float)((uint)((uint)(_2198.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2290 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2198.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2291 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2198.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2293 = rsqrt(dot(float3(_2289, _2290, _2291), float3(_2289, _2290, _2291)));  // [sem: invLength]
    _2298 = saturate(dot(float3(_734, _735, _736), float3((_2293 * _2289), (_2293 * _2290), (_2293 * _2291))));  // [sem: expr_sat]
    _2301 = select(or(_1764, or(_1763, _1986)), 0.01f, 1.0f);
    _2318 = _1867 - _1873;
    _2319 = _1868 - _1874;
    _2320 = 1.0f - _2318;
    _2321 = 1.0f - _2319;
    _2326 = (_2320 * _2319) * _2192;
    _2328 = (_2319 * _2318) * _2193;
    _2330 = (_2321 * _2318) * _2194;
    _2332 = (_2321 * _2320) * _2195;
    _2334 = saturate(select(_1726, 1.0f, (pow(_2274, _2301))) * _2326);  // [sem: expr_sat]
    _2335 = saturate(select(_1726, 1.0f, (pow(_2298, _2301))) * _2328);  // [sem: expr_sat]
    _2336 = saturate(select(_1726, 1.0f, (pow(_2250, _2301))) * _2330);  // [sem: expr_sat]
    _2337 = saturate(select(_1726, 1.0f, (pow(_2226, _2301))) * _2332);  // [sem: expr_sat]
    _2340 = asint(__3__37__0__0__g_structureCounterBuffer.Load(8));
    _2341 = WaveReadLaneFirst(_2340);
    [branch]
    if (!(_2341 == 0)) {
      _2349 = (((uint)(__3__36__0__0__g_tiledManyLightsMasks.Load(int3(((int)(_102) >> 5), ((int)(_104) >> 5), 0)))).x) & 4;
      _2351 = (uint)((uint)(_2349)) >> 2;
      if (!(_2349 == 0)) {
        _2359 = max((saturate(dot(float3(_1665, _1666, _1667), float3(0.212671f, 0.71516f, 0.072169f)) * 0.01f) * 0.875f), _1861);
        _2360 = _2351;
      } else {
        _2359 = _1861;
        _2360 = _2351;
      }
    } else {
      _2359 = _1861;
      _2360 = 0;
    }
    _2362 = _temporalReprojectionParams.w;
    _2364 = _environmentLightingHistory[1].w;
    _2367 = _renderParams.y;
    _2370 = saturate(max(_2359, ((_2364 + _2362) + _2367)));  // [sem: expr_sat]
    _2371 = (uint)((uint)(_1872)) + (uint)(1);
    _2373 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1871, _2371, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2378 = (uint)((uint)(_1871)) + (uint)(1);
    _2379 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_2378, _2371, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2384 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_2378, _1872, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2389 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1871, _1872, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2394 = dot(float4(_2334, _2335, _2336, _2337), float4(1.0f, 1.0f, 1.0f, 1.0f));
    // [sem: expr_sat]
    _2403 = saturate(dot(float4(_2334, _2335, _2336, _2337), float4(float(_2373.w), float(_2379.w), float(_2384.w), float(_2389.w))) * (1.0f / max(1.0f, _2394)));
    _2408 = sqrt((_1847 * _1847) + (_1846 * _1846)) * 50.0f;
    if (_1994) {
      _2417 = saturate(1.0f - _2408);  // [sem: expr_sat]
    } else {
      _2417 = (1.0f - (saturate(_2408) * 0.5f));  // [sem: expr_sat]
    }
    _2419 = _bufferSizeAndInvSize.w;
    _2421 = max(1.0f, (_2419 * 2160.0f));
    _2424 = min(31.0f, ((_2417 * 15.0f) * _2421));
    _2425 = (_1652 == 29);
    if (_2425) {
      _2429 = min(2.0f, _2424);
    } else {
      _2429 = _2424;
    }
    _2430 = (_1652 == 24);
    _2431 = select(_2430, 1.0f, _2403);
    _2434 = __3__36__0__0__g_manyLightsMoments.SampleLevel(__3__40__0__0__g_sampler, float2(_112, _113), 0.0f);  // [sem: _3__36__0__0__g_manyLightsMoments_sampleLod]
    _2439 = saturate(_2434.w);  // [sem: expr_sat]
    _2442 = 1.0f / max(1e-06f, _2394);
    _2444 = _2442 * _2334;
    _2445 = _2442 * _2335;
    _2446 = _2442 * _2336;
    _2447 = _2442 * _2337;
    if (!((_2442 * _2394) == 0.0f)) {
      _2457 = _renderParams.z;
      _2462 = saturate(saturate(max(_2370, (1.0f / ((saturate((_2431 * _2431) * 4.0f) * _2429) + 1.0f))) + _2457));  // [sem: expr_sat]
    } else {
      _2462 = 1.0f;  // [sem: expr_sat]
    }
    _2503 = _exposure4.x;
    _2504 = 1.0f / _2503;
    _2505 = _exposure4.y;
    _2521 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2447 * float(_2389.x)) + ((_2446 * float(_2384.x)) + ((_2444 * float(_2373.x)) + (_2445 * float(_2379.x))))))) * _2505)))));
    _2522 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2447 * float(_2389.y)) + ((_2446 * float(_2384.y)) + ((_2444 * float(_2373.y)) + (_2445 * float(_2379.y))))))) * _2505)))));
    _2523 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2447 * float(_2389.z)) + ((_2446 * float(_2384.z)) + ((_2444 * float(_2373.z)) + (_2445 * float(_2379.z))))))) * _2505)))));
    bool __defer_2461_2553 = false;
    bool __defer_2461_2548 = false;
    if (_2367 == 0.0f) {
      if (_1763) {
        _2554 = _2521;
        _2555 = _2522;
        _2556 = _2523;
        _2557 = _2462;
        __defer_2461_2553 = true;
      } else {
        if (!_1764) {
          _2528 = dot(float3(_2521, _2522, _2523), float3(0.212671f, 0.71516f, 0.072169f));
          _2544 = ((min(_2528, _2434.y) / max(1e-06f, _2528)) * _2439) + saturate(1.0f - _2439);
          _2549 = saturate(((_2439 * 0.5f) * saturate(((_2434.x - _2528) * 2.0f) / max(1e-06f, _2434.x))) + _2462);  // [sem: expr_sat]
          _2550 = (_2544 * _2521);
          _2551 = (_2544 * _2522);
          _2552 = (_2544 * _2523);
        } else {
          _2549 = _2462;  // [sem: expr_sat]
          _2550 = _2521;
          _2551 = _2522;
          _2552 = _2523;
        }
        __defer_2461_2548 = true;
      }
    } else {
      _2549 = _2462;  // [sem: expr_sat]
      _2550 = _2521;
      _2551 = _2522;
      _2552 = _2523;
      __defer_2461_2548 = true;
    }
    if (__defer_2461_2548) {
      if (!_2430) {
        _2554 = _2550;
        _2555 = _2551;
        _2556 = _2552;
        _2557 = _2549;
        __defer_2461_2553 = true;
      } else {
        _2561 = _2550;
        _2562 = _2551;
        _2563 = _2552;
        _2564 = _2549;
        _2565 = 0.0f;  // [sem: expr_sat]
      }
    }
    if (__defer_2461_2553) {
      _2561 = _2554;
      _2562 = _2555;
      _2563 = _2556;
      _2564 = _2557;
      _2565 = saturate(_2403 + 0.0625f);  // [sem: expr_sat]
    }
    _2572 = (_2564 * (_1665 - _2561)) + _2561;
    _2573 = (_2564 * (_1666 - _2562)) + _2562;
    _2574 = (_2564 * (_1667 - _2563)) + _2563;
    __3__38__0__1__g_diffuseResultUAV[int2(_102, _104)] = float4((half)(half(_2572)), (half)(half(_2573)), (half)(half(_2574)), (half)(half(_2565)));
    _2582 = float(_1757);
    _2583 = float(_1758);
    _2584 = float(_1759);
    if ((_1652 & -5) == 51) {
      _2591 = saturate(((_2583 + _2582) + _2584) * 1.2f);  // [sem: expr_sat]
    } else {
      _2591 = 1.0f;  // [sem: expr_sat]
    }
    _2592 = float(_1755);
    _2598 = (0.7f / min(max(max(max(_2582, _2583), _2584), 0.01f), 0.7f)) * _2591;
    _2608 = (((_2598 * _2582) + -0.04f) * _2592) + 0.04f;
    _2609 = (((_2598 * _2583) + -0.04f) * _2592) + 0.04f;
    _2610 = (((_2598 * _2584) + -0.04f) * _2592) + 0.04f;
    _2611 = select(_1726, 1.0f, ((((float(_1676.y) * _934) + (float(_1669.y) * _933)) + (float(_1685.y) * _935)) + (float(_1694.y) * _936)));
    if (!_1726) {
      _2616 = saturate(1.0f - _1701);  // [sem: expr_sat]
    } else {
      _2616 = 1.0f;  // [sem: expr_sat]
    }
    _2620 = or((_1652 == 98), (_1762 == 96));
    if (!_2620) {
      bool __branch_chain_2621;
      if ((uint)((int)(_1652) + (int)(-105)) < (uint)2) {
        _2628 = _188;
        __branch_chain_2621 = true;
      } else {
        if (!((uint)((int)(_1652) + (int)(-11)) < (uint)9)) {
          _2628 = false;
          __branch_chain_2621 = true;
        } else {
          _2671 = 0.0h;
          _2672 = _1652;
          _2673 = 0.0f;
          _2674 = 0.0f;
          _2675 = 0.0f;
          __branch_chain_2621 = false;
        }
      }
      if (__branch_chain_2621) {
        _2630 = or((_1652 == 107), _2628);
        _2633 = select(_2630, 0.0f, _1755);
        if (or(_2630, (!_1720))) {
          bool __defer_2634_2653 = false;
          if (!(_1652 == 33)) {
            if (_1652 == 53) {
              if (!((((int)((uint)((_1104 * 255.0f) + 0.5f))) & 224) == 0)) {
                __defer_2634_2653 = true;
              } else {
                _2671 = _2633;
                _2672 = 51;
                _2673 = 0.0f;
                _2674 = 0.0f;
                _2675 = 0.0f;
              }
            } else {
              if (_1652 == 54) {
                _2671 = _2633;
                _2672 = select(((((int)((uint)((_1104 * 255.0f) + 0.5f))) & 127) == 0), 51, 54);
                _2673 = 0.0f;
                _2674 = 0.0f;
                _2675 = 0.0f;
              } else {
                _2671 = _2633;
                _2672 = _1652;
                _2673 = 0.0f;
                _2674 = 0.0f;
                _2675 = 0.0f;
              }
            }
          } else {
            __defer_2634_2653 = true;
          }
          if (__defer_2634_2653) {
            _2656 = (uint)((_1104 * 255.0f) + 0.5f);
            _2658 = ((uint)((uint)(_2656)) >> 5) & 7;
            if (!(_2658 == 0)) {
              _2665 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_2658) + (int)(1)))];
              _2666 = _2665.x;
              _2667 = _2665.y;
              _2671 = _2633;
              _2672 = _1652;
              _2673 = min((1.0f - _2667), _2666);
              _2674 = (((float)((uint)((uint)(_2656 & 31)))) * 0.032258064f);
              _2675 = _2666;
            } else {
              _2671 = _2633;
              _2672 = _1652;
              _2673 = 0.0f;
              _2674 = 0.0f;
              _2675 = 0.0f;
            }
          }
        } else {
          _2671 = 0.0h;
          _2672 = 65;
          _2673 = 0.0f;
          _2674 = 0.0f;
          _2675 = 0.0f;
        }
      }
    } else {
      _2671 = 0.0h;
      _2672 = _1652;
      _2673 = 0.0f;
      _2674 = 0.0f;
      _2675 = 0.0f;
    }
    _2676 = float(_1756);
    _2677 = max(0.1f, _2676);
    _2681 = (_1077 * _1077) + (_1075 * _1075);
    _2684 = sqrt(_2681 + (_1076 * _1076)) * 2.0f;
    [branch]
    if (_1756 < 0.099975586h) {
      _2693 = ((__3__36__0__0__g_specularRayHitDistance.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_112, _113), 0.0f)).x);
    } else {
      _2693 = min(1000.0f, _2684);
    }
    _2696 = _nearFarProj.x;
    _2697 = _2696 / (_2693 + _124);
    _2699 = _projToPrevProj[0].x;
    _2700 = _projToPrevProj[1].x;
    _2701 = _projToPrevProj[3].x;
    _2703 = _projToPrevProj[0].y;
    _2704 = _projToPrevProj[1].y;
    _2705 = _projToPrevProj[3].y;
    _2707 = _projToPrevProj[0].z;
    _2708 = _projToPrevProj[1].z;
    _2709 = _projToPrevProj[3].z;
    _2711 = _projToPrevProj[0].w;
    _2712 = _projToPrevProj[1].w;
    _2713 = _projToPrevProj[3].w;
    _2715 = mad(_2703, _1038, (_2699 * _1036));
    _2719 = mad(_2704, _1038, (_2700 * _1036));
    _2723 = mad(_2705, _1038, (_2701 * _1036));
    _2725 = mad(_2709, _2697, _2723) + _2713;
    _2733 = mad(_2709, _115.x, _2723) + _2713;
    _2734 = (mad(_2707, _115.x, _2715) + _2711) / _2733;
    _2735 = (mad(_2708, _115.x, _2719) + _2712) / _2733;
    _2736 = _2734 - _1036;
    _2737 = _2735 - _1038;
    _2738 = ((mad(_2707, _2697, _2715) + _2711) / _2725) - _2734;
    _2739 = ((mad(_2708, _2697, _2719) + _2712) / _2725) - _2735;
    _2746 = _renderParams.y;
    _2748 = _2672 & -2;
    _2751 = (_2672 == 29);
    _2753 = select(or(_2751, or((_2748 == 24), (_2746 > 0.0f))), 1.0f, _2611);
    _2754 = _2753 * ((((_997.x * _934) + (_990.x * _933)) + (_1007.x * _935)) + (_1017.x * _936));
    _2755 = _2753 * ((((_997.y * _934) + (_990.y * _933)) + (_1007.y * _935)) + (_1017.y * _936));
    _2756 = _2753 * ((((_997.z * _934) + (_990.z * _933)) + (_1007.z * _935)) + (_1017.z * _936));
    _2757 = float(_2671);
    _2759 = _cavityParams.y;
    _2762 = min(max((_2759 + -1.0f), 0.0f), 2.0f);
    // [sem: expr_sat]
    _2788 = saturate(saturate(1.0f - (((_2757 * _124) / max(0.001f, _1774)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_2762 * 0.075f)) + max(0.02f, _2676)) + (saturate(_124 * 0.025f) * 0.1f)) * min(max((_124 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_2757) * 0.75f)));
    if (_2672 == 64) {
      _2797 = ((saturate(_124 * 0.25f) * (_2788 + -0.39990234f)) + 0.39990234f);
    } else {
      _2797 = _2788;
    }
    _2799 = (_2762 * 16.0f) + 16.0f;
    _2805 = select((_2762 > 1.0f), 0.0f, saturate((1.0f / _2799) * (_124 - _2799)));
    if (_2672 == 105) {
      _2816 = 1.0f;
      _2820 = select((_2672 == 65), 0.0f, _2816);
    } else {
      if (!((uint)(_2672 & 24) > (uint)23)) {
        _2816 = select((_2672 == 107), 1.0f, ((_2805 + _2797) - (_2805 * _2797)));
        _2820 = select((_2672 == 65), 0.0f, _2816);
      } else {
        _2820 = 0.0f;
      }
    }
    _2822 = _lightingParams.y;
    _2826 = saturate(_124 * 0.0625f);  // [sem: expr_sat]
    // [sem: expr_sat]
    _2830 = saturate(1.0f - (select((_2822 == 0.0f), 0.0f, _2820) * _2826)) * saturate(sqrt((_2739 * _2739) + (_2738 * _2738)));
    bool __defer_2819_2841 = false;
    if ((uint)_2672 > (uint)50) {
      if ((uint)_2672 < (uint)68) {
        if (or((_2672 == 52), (_2748 == 66))) {
          __defer_2819_2841 = true;
        } else {
          _2844 = _2677;
        }
      } else {
        _2844 = _2677;
      }
    } else {
      if (_2748 == 66) {
        __defer_2819_2841 = true;
      } else {
        _2844 = _2677;
      }
    }
    if (__defer_2819_2841) {
      _2844 = max(0.9f, _2677);
    }
    _2845 = _2844 * _2844;
    _2846 = _2845 * _2845;
    _2859 = (((_2846 * _2274) - _2274) * _2274) + 1.0f;
    _2860 = (((_2846 * _2298) - _2298) * _2298) + 1.0f;
    _2861 = (((_2846 * _2250) - _2250) * _2250) + 1.0f;
    _2862 = (((_2846 * _2226) - _2226) * _2226) + 1.0f;
    _2879 = select(_2751, 1.0f, saturate((_2846 / (_2859 * _2859)) * _2274));
    _2880 = select(_2751, 1.0f, saturate((_2846 / (_2860 * _2860)) * _2298));
    _2881 = select(_2751, 1.0f, saturate((_2846 / (_2861 * _2861)) * _2250));
    _2882 = select(_2751, 1.0f, saturate((_2846 / (_2862 * _2862)) * _2226));
    _2902 = (((((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_2378, _2371, 0))).x) * saturate(_2328)) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1871, _2371, 0))).x) * saturate(_2326))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_2378, _1872, 0))).x) * saturate(_2330))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1871, _1872, 0))).x) * saturate(_2332));
    _2918 = exp2(log2(saturate(max(((1.0f - _2677) * 0.75f), (1.0f - _1774)))) * 0.1f);
    _2920 = (_2677 * _2677) + 1.001f;
    _2936 = select(_2751, 1.0f, saturate((_2421 * _2421) * exp2(((((_2830 * 40.0f) * ((_2918 + _2920) / (_2920 - _2918))) + 1.0f) * 0.5f) * log2(saturate(_2677 * 1.5f)))));
    if (or(((uint)((int)((uint)((uint)(_2672)) + (uint)(-12))) < (uint)9), or((_2196 != 0), (_2672 == 40)))) {
      _2950 = ((saturate(_124 * 0.005f) * (_2936 + -1.0f)) + 1.0f);
      _2951 = false;
      _2952 = max(0.25f, _2902);
    } else {
      _2950 = _2936;
      _2951 = true;
      _2952 = _2902;
    }
    _2953 = _1846 - _2736;
    _2954 = _1847 - _2737;
    _2956 = ((uint)((int)((uint)((uint)(_2672)) + (uint)(-51))) < (uint)17);
    if (or(_2956, and(_1796, _2951))) {
      _2969 = (31.0f - (saturate(sqrt((_2954 * _2954) + (_2953 * _2953)) * 200.0f) * 24.0f));
    } else {
      _2969 = 63.0f;
    }
    _2974 = (_2677 * 3.0f) * saturate(1.0f - (_2830 * 20.0f));
    if (_2956) {
      _2978 = max(3.0f, _2974);
    } else {
      _2978 = _2974;
    }
    _2988 = _renderParams.z;
    if (_2988 > 0.0f) {
      _2995 = saturate((_2830 * 200.0f) + 0.125f);  // [sem: expr_sat]
    } else {
      _2995 = 0.0f;  // [sem: expr_sat]
    }
    _2996 = max(max(saturate(_2370), min(0.25f, saturate(max(0.0f, (1.0f / (max(_2978, ((_2952 * _2950) * _2969)) + 1.0f)))))), _2995);
    _2998 = ((uint)(_2672 & 24) > (uint)23);
    [branch]
    if (_2998) {
      _3005 = _bufferSizeAndInvSize.x;
      _3006 = _bufferSizeAndInvSize.y;
      _3009 = (_3005 * ((_2736 * 0.5f) + _112)) + -0.5f;
      _3010 = (_3006 * (_113 - (_2737 * 0.5f))) + -0.5f;
      _3013 = (int)(floor(_3009));
      _3014 = (int)(floor(_3010));
      _3015 = (float)((int)(_3013));
      _3016 = (float)((int)(_3014));
      _3017 = _3009 - _3015;
      _3018 = _3010 - _3016;
      _3019 = 1.0f - _3017;
      _3020 = 1.0f - _3018;
      _3021 = _3020 * _3019;
      _3022 = _3020 * _3017;
      _3023 = _3019 * _3018;
      _3024 = _3018 * _3017;
      [branch]
      if (_2751) {
        _3027 = _bufferSizeAndInvSize.w;
        _3030 = _bufferSizeAndInvSize.z;
        // [sem: _3__36__0__0__g_stencilPrev_gather]
        _3046 = __3__36__0__0__g_stencilPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(((_3015 + 0.5f) * _3030), ((_3016 + 0.5f) * _3027)));
        _3053 = mad(_3046.w, 16777216, mad(_3046.z, 65536, mad(_3046.y, 256, _3046.x)));
        // [sem: expr_sat]
        _3082 = saturate(((float)((bool)(and(((uint)(_3053 & 24) > (uint)23), ((_3053 & 127) != 24))))) * saturate((_2879 * _2192) * _3023));
        // [sem: expr_sat]
        _3083 = saturate(((float)((bool)(and(((uint)(_3053 & 6144) > (uint)5888), ((_3053 & 32512) != 6144))))) * saturate((_2880 * _2193) * _3024));
        // [sem: expr_sat]
        _3084 = saturate(((float)((bool)(and(((uint)(_3053 & 1572864) > (uint)1507328), ((_3053 & 8323072) != 1572864))))) * saturate((_2881 * _2194) * _3022));
        // [sem: expr_sat]
        _3085 = saturate(((float)((bool)(and(((uint)(_3053 & 402653184) > (uint)385875968), ((_3053 & 2130706432) != 402653184))))) * saturate((_2882 * _2195) * _3021));
        _3109 = max(saturate(min(max(((_1761 / ((_644 * 0.005f) + 1.0f)) + (_2830 * 500.0f)), 0.03125f), 0.5f) + _2996), saturate(1.0f - dot(float4(_3082, _3083, _3084, _3085), float4(1.0f, 1.0f, 1.0f, 1.0f))));
        _3110 = _3013;
        _3111 = _3014;
        _3112 = _3082;  // [sem: expr_sat]
        _3113 = _3083;  // [sem: expr_sat]
        _3114 = _3084;  // [sem: expr_sat]
        _3115 = _3085;  // [sem: expr_sat]
      } else {
        _3109 = (saturate((sqrt((_2737 * _2737) + (_2736 * _2736)) * 50.0f) + 0.125f) * 0.875f);
        _3110 = _3013;
        _3111 = _3014;
        _3112 = _3023;  // [sem: expr_sat]
        _3113 = _3024;  // [sem: expr_sat]
        _3114 = _3022;  // [sem: expr_sat]
        _3115 = _3021;  // [sem: expr_sat]
      }
    } else {
      _3109 = _2996;
      _3110 = _1871;
      _3111 = _1872;
      _3112 = saturate(_2879 * _2326);  // [sem: expr_sat]
      _3113 = saturate(_2880 * _2328);  // [sem: expr_sat]
      _3114 = saturate(_2881 * _2330);  // [sem: expr_sat]
      _3115 = saturate(_2882 * _2332);  // [sem: expr_sat]
    }
    _3116 = (uint)((uint)(_3111)) + (uint)(1);
    _3118 = __3__36__0__0__g_specularResultPrev.Load(int3(_3110, _3116, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3124 = ((float)((bool)(!(_2998 ^ ((half)(_3118.w) < 0.0h))))) * _3112;
    _3125 = (uint)((uint)(_3110)) + (uint)(1);
    _3126 = __3__36__0__0__g_specularResultPrev.Load(int3(_3125, _3116, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3132 = ((float)((bool)(!(_2998 ^ ((half)(_3126.w) < 0.0h))))) * _3113;
    _3133 = __3__36__0__0__g_specularResultPrev.Load(int3(_3125, _3111, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3139 = ((float)((bool)(!(_2998 ^ ((half)(_3133.w) < 0.0h))))) * _3114;
    _3140 = __3__36__0__0__g_specularResultPrev.Load(int3(_3110, _3111, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3146 = ((float)((bool)(!(_2998 ^ ((half)(_3140.w) < 0.0h))))) * _3115;
    _3215 = 1.0f / max(((_2826 * 0.000999f) + 1e-06f), dot(float4(_3124, _3132, _3139, _3146), float4(1.0f, 1.0f, 1.0f, 1.0f)));
    _3217 = -0.0f - (min(0.0f, (-0.0f - ((((_3124 * float(_3118.x)) + (_3132 * float(_3126.x))) + (_3139 * float(_3133.x))) + (_3146 * float(_3140.x))))) * _3215);
    _3219 = -0.0f - (min(0.0f, (-0.0f - ((((_3124 * float(_3118.y)) + (_3132 * float(_3126.y))) + (_3139 * float(_3133.y))) + (_3146 * float(_3140.y))))) * _3215);
    _3221 = -0.0f - (min(0.0f, (-0.0f - ((((_3124 * float(_3118.z)) + (_3132 * float(_3126.z))) + (_3139 * float(_3133.z))) + (_3146 * float(_3140.z))))) * _3215);
    _3222 = _3215 * min(0.0f, (-0.0f - ((((_3124 * float(_3118.w)) + (_3132 * float(_3126.w))) + (_3139 * float(_3133.w))) + (_3146 * float(_3140.w)))));
    _3231 = max(_3109, select(_2956, 0.0f, (saturate(max(0.0f, saturate(((1.0f - _2611) - _2616) * 2.0f))) * 0.25f)));
    if (and((_2672 != 52), and((_2748 != 66), (_2746 == 0.0f)))) {
      _3238 = dot(float3(_3217, _3219, _3221), float3(0.212671f, 0.71516f, 0.072169f));
      _3239 = dot(float3(_2754, _2755, _2756), float3(0.212671f, 0.71516f, 0.072169f));
      _3241 = 1.0f / max(1e-06f, _3239);
      _3248 = ((min(_3238, _2434.z) / max(1e-09f, _3238)) * _2439) + saturate(1.0f - _2439);
      _3280 = max(max(max(_3231, ((_2439 * 0.5f) * saturate((((_2676 * 1000.0f) * _2830) * ((float(1.0h / ((half)(8.0h - ((half)(_1756 * 7.0h))))) * _2434.z) - _3238)) / max(1e-06f, _2434.z)))), (saturate(((_3238 - _3239) * _2830) * _3241) * 0.875f)), (saturate((_3238 - (_3239 * 4.0f)) * _3241) * 0.25f));
      _3281 = (_3248 * _3217);
      _3282 = (_3248 * _3219);
      _3283 = (_3248 * _3221);
    } else {
      _3280 = _3231;
      _3281 = _3217;
      _3282 = _3219;
      _3283 = _3221;
    }
    _3286 = _temporalReprojectionParams.w;
    _3288 = _environmentLightingHistory[1].w;
    _3291 = saturate(max(min(0.875f, _3280), (_3288 + _3286)));  // [sem: expr_sat]
    _3292 = _3281 * _2505;
    _3293 = _3282 * _2505;
    _3294 = _3283 * _2505;
    _3307 = ((max(0.001f, _2616) + _3222) * _3291) - _3222;
    _3317 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3291 * (_2754 - _3292)) + _3292))));
    _3318 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3291 * (_2755 - _3293)) + _3293))));
    _3319 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3291 * (_2756 - _3294)) + _3294))));
    __3__38__0__1__g_specularResultUAV[int2(_102, _104)] = float4((half)(half(_3317)), (half)(half(_3318)), (half)(half(_3319)), (half)(half(select(_2998, (-0.0f - _3307), _3307))));
    __3__38__0__1__g_specularSampleCountUAV[int2(_102, _104)] = saturate((_2952 * 0.984375f) + 0.015625f);
    _3331 = select(_2998, 0.0f, _3307);
    _3336 = float(half(lerp(_3331, 1.0f, _2676)));
    _3337 = (_2748 == 64);
    _3339 = ((int)(uint)(_189)) ^ 1;
    if ((((int)(uint)(_3337)) & _3339) == 0) {
      _3356 = saturate(exp2((_3336 * _3336) * (_124 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3346 = _cavityParams.z;
      _3356 = select((_3346 > 0.0f), select(_189, 0.0f, _1103), 1.0f);  // [sem: expr_sat]
    }
    _3358 = _cavityParams.x;
    _3359 = (_3358 == 0.0f);
    _3360 = select(_3359, 1.0f, _3356);
    _3361 = float(_207);
    _3362 = float(_208);
    _3363 = float(_209);
    if (_3337) {
      _3369 = (_3360 * _2608);
      _3370 = (_3360 * _2609);
      _3371 = (_3360 * _2610);
    } else {
      _3369 = _2608;
      _3370 = _2609;
      _3371 = _2610;
    }
    _3373 = _2582 * 0.875f;
    _3374 = _2583 * 0.875f;
    _3375 = _2584 * 0.875f;
    bool __defer_3368_3489 = false;
    if (!(_2672 == 37)) {
      _3377 = (_2672 == 54);
      _3378 = select(_3377, _3373, _3369);
      _3379 = select(_3377, _3374, _3370);
      _3380 = select(_3377, _3375, _3371);
      if (or((_2672 == 52), (_2748 == 66))) {
        // [sem: _3__36__0__0__g_hairBrdfLookup_sampleLod]
        _3395 = __3__36__0__0__g_hairBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, (1.0f - saturate(abs(dot(float3(_1649, _1650, _1651), float3(_1080, _1081, _1082)))))), (1.0f - max(0.75f, (_3336 * 2.0f)))), 0.0f);
        // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
        _3401 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1774), (1.0f - _3336)), 0.0f);
        _3408 = ((_3401.x - _3395.x) * _1647) + _3395.x;
        _3409 = ((_3401.y - _3395.y) * _1647) + _3395.y;
        _3411 = (_3408 * 0.01f) + _3409;
        _3578 = _3408;
        _3579 = _3409;
        _3580 = _3411;
        _3581 = _3411;
        _3582 = _3411;
      } else {
        if ((uint)((int)((uint)((uint)(_2672)) + (uint)(-97))) < (uint)2) {
          if (!(abs(_3362) > 0.99f)) {
            _3419 = -0.0f - _3363;
            _3421 = rsqrt(dot(float3(_3419, 0.0f, _3361), float3(_3419, 0.0f, _3361)));  // [sem: invLength]
            _3425 = (_3421 * _3419);
            _3426 = (_3421 * _3361);
          } else {
            _3425 = 1.0f;
            _3426 = 0.0f;
          }
          _3428 = -0.0f - (_3362 * _3426);
          _3431 = (_3426 * _3361) - (_3425 * _3363);
          _3432 = _3425 * _3362;
          _3434 = rsqrt(dot(float3(_3428, _3431, _3432), float3(_3428, _3431, _3432)));  // [sem: invLength]
          _3439 = _viewPos.x;
          _3440 = _viewPos.y;
          _3441 = _viewPos.z;
          _3442 = _3439 + _1075;
          _3443 = _3440 + _1076;
          _3444 = _3441 + _1077;
          // [sem: _3__36__0__0__g_blueNoise_sampleLod]
          _3449 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_3425, 0.0f, _3426), float3(_3442, _3443, _3444)), dot(float3((_3434 * _3428), (_3431 * _3434), (_3434 * _3432)), float3(_3442, _3443, _3444))), 0.0f);
          _3453 = _3449.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3454 = _3449.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3455 = _3449.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3457 = rsqrt(dot(float3(_3453, _3454, _3455), float3(_3453, _3454, _3455)));  // [sem: invLength]
          _3461 = (_3453 * _3457) + _734;
          _3462 = (_3454 * _3457) + _735;
          _3463 = (_3455 * _3457) + _736;
          _3465 = rsqrt(dot(float3(_3461, _3462, _3463), float3(_3461, _3462, _3463)));  // [sem: invLength]
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _3478 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1774), (1.0f - _3336)), 0.0f);
          _3485 = _3478.y + (exp2(log2(saturate(dot(float3(_1766, _1767, _1768), float3((_3461 * _3465), (_3462 * _3465), (_3463 * _3465))))) * 32.0f) * 2.5f);
          _3578 = _3478.x;
          _3579 = _3478.y;
          _3580 = (_3485 + (_3478.x * _3378));
          _3581 = (_3485 + (_3478.x * _3379));
          _3582 = (_3485 + (_3478.x * _3380));
        } else {
          _3490 = _3378;
          _3491 = _3379;
          _3492 = _3380;
          __defer_3368_3489 = true;
        }
      }
    } else {
      _3490 = _3373;
      _3491 = _3374;
      _3492 = _3375;
      __defer_3368_3489 = true;
    }
    if (__defer_3368_3489) {
      bool __defer_3489_3560 = false;
      if (_3337) {
        if (_2672 == 65) {
          _3561 = _3490;
          _3562 = _3491;
          _3563 = _3492;
          __defer_3489_3560 = true;
        } else {
          _3498 = min(0.99f, _1774);
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _3503 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3498, saturate(1.0f - (_3336 * 1.33f))), 0.0f);
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _3508 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3498, saturate(1.0f - (_3336 * 0.47998047f))), 0.0f);
          _3512 = (_3508.x + _3503.x) * 0.5f;
          _3514 = (_3508.y + _3503.y) * 0.5f;
          _3578 = _3512;
          _3579 = _3514;
          _3580 = ((_3512 * _3490) + _3514);
          _3581 = ((_3512 * _3491) + _3514);
          _3582 = ((_3512 * _3492) + _3514);
        }
      } else {
        if (or((_2672 == 33), (_2672 == 53))) {
          _3531 = max(dot(float3(_2582, _2583, _2584), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _3535 = sqrt(_2582) - _3531;
          _3536 = sqrt(_2583) - _3531;
          _3537 = sqrt(_2584) - _3531;
          _3544 = saturate(1.0f - (pow(_1774, 4.0f)));  // [sem: expr_sat]
          _3561 = ((((_3535 * _2673) + _3531) + (_3544 * (_3535 * (_2675 - _2673)))) * _2674);
          _3562 = ((((_3536 * _2673) + _3531) + ((_3536 * (_2675 - _2673)) * _3544)) * _2674);
          _3563 = ((((_3537 * _2673) + _3531) + ((_3537 * (_2675 - _2673)) * _3544)) * _2674);
        } else {
          _3561 = _3490;
          _3562 = _3491;
          _3563 = _3492;
        }
        __defer_3489_3560 = true;
      }
      if (__defer_3489_3560) {
        // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
        _3568 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1774), (1.0f - _3336)), 0.0f);
        _3578 = _3568.x;
        _3579 = _3568.y;
        _3580 = ((_3568.x * _3561) + _3568.y);
        _3581 = ((_3568.x * _3562) + _3568.y);
        _3582 = ((_3568.x * _3563) + _3568.y);
      }
    }
    _3585 = select(or(_3337, _2998), 1.0f, _3360) * _2504;
    _3587 = (_3580 * _3317) * _3585;
    _3589 = (_3581 * _3318) * _3585;
    _3591 = (_3582 * _3319) * _3585;
    _3592 = _2572 * _2504;
    _3593 = _2573 * _2504;
    _3594 = _2574 * _2504;
    bool __defer_3577_3852 = false;
    if (or(_1994, _1726)) {
      _3853 = _1755;
      _3854 = _1756;
      _3855 = _1757;
      _3856 = _1758;
      _3857 = _1759;
      _3858 = _3331;
      __defer_3577_3852 = true;
    } else {
      if (!or((_1652 == 6), or((_1762 == 106), or(((uint)((int)(_1652) + (int)(-27)) < (uint)2), or((_1652 == 105), (_1652 == 26)))))) {
        if (!(_1652 == 7)) {
          _3615 = exp2(log2(_3331) * (saturate(_124 * 0.03125f) + 1.0f));
          _3617 = _viewPos.x;
          _3618 = _viewPos.y;
          _3619 = _viewPos.z;
          // [sem: _3__36__0__0__g_puddleMask_sampleLod]
          _3625 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_112, _113), 0.0f);
          bool __branch_chain_3609;
          if (or((_1652 == 15), or((_1762 == 12), ((_1652 & -4) == 16)))) {
            _3644 = false;
            _3645 = true;
            __branch_chain_3609 = true;
          } else {
            if (!((uint)_1652 > (uint)10)) {
              _3644 = true;
              _3645 = false;
              __branch_chain_3609 = true;
            } else {
              if ((uint)_1652 < (uint)20) {
                _3644 = false;
                _3645 = false;
                __branch_chain_3609 = true;
              } else {
                if (!(_1652 == 97)) {
                  _3644 = (_1652 != 107);
                  _3645 = false;
                  __branch_chain_3609 = true;
                } else {
                  _3842 = _2592;
                  _3843 = _2676;
                  _3844 = _2582;
                  _3845 = _2583;
                  _3846 = _2584;
                  __branch_chain_3609 = false;
                }
              }
            }
          }
          if (__branch_chain_3609) {
            if (_3625.w < 1.0f) {
              _3649 = _weatherCheckFlag;
              if ((_3649 & 5) == 5) {
                if (_3625.y < 1.0f) {
                  _3655 = (_1652 == 36);
                  if (!_3655) {
                    _3658 = _climateTextureSize.x;
                    _3659 = _climateTextureSize.y;
                    _3665 = _climateTextureOnePixelMeter.x;
                    _3666 = _climateTextureOnePixelMeter.y;
                    // [sem: _3__36__0__0__g_climateSandTex_sampleLod]
                    _3677 = __3__36__0__0__g_climateSandTex.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_3658) >> 1))) + ((_3617 + _1075) / _3665)) / ((float)((int)(_3658)))), (1.0f - ((((float)((int)((int)(_3659) >> 1))) + ((_3619 + _1077) / _3666)) / ((float)((int)(_3659)))))), 0.0f);
                    _3683 = _3677.x;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3684 = _3677.y;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3685 = _3677.z;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3686 = _3677.w;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  } else {
                    _3683 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3684 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3685 = 0.1f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3686 = 0.5f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  }
                  _3688 = _paramGlobalSand.x;
                  _3690 = _paramGlobalSand.y;
                  _3693 = 1.0f - saturate(((_3618 + _1076) - _3688) / _3690);
                  if (!(_3693 <= 0.0f)) {
                    _3696 = saturate(_3615);  // [sem: _3615_sat]
                    _3709 = ((_3684 * 0.33951f) + (_3683 * 0.61312f)) + (_3685 * 0.04737f);
                    _3710 = ((_3684 * 0.91636f) + (_3683 * 0.0702f)) + (_3685 * 0.01345f);
                    _3711 = ((_3684 * 0.10958f) + (_3683 * 0.02062f)) + (_3685 * 0.8698f);
                    _3716 = select(_3645, 1.0f, ((float)((bool)(saturate(dot(float3(_734, _735, _736), float3(0.0f, 1.0f, 0.0f))) > 0.5f))));
                    _3718 = _enableSandAO;
                    bool __defer_3695_3751 = false;
                    if (_3718 == 1) {
                      _3721 = 1.0f - _3625.x;  // [sem: _3__36__0__0__g_puddleMask_sampleLod_derived]
                      if (_3655) {
                        _3752 = ((((_3721 * 10.0f) * _3686) * _3693) * _3696);
                        __defer_3695_3751 = true;
                      } else {
                        _3732 = saturate(_3686 + -0.5f);  // [sem: expr_sat]
                        _3755 = _3709;
                        _3756 = _3710;
                        _3757 = _3711;
                        // [sem: _3752_sat]
                        _3758 = ((((_3732 * 2.0f) * max((_3716 * _3625.x), min((_3696 * ((_3625.x * 7.0f) + 3.0f)), (_3732 * 40.0f)))) + (((_3721 * 10.0f) * _3696) * saturate((0.5f - _3686) * 2.0f))) * _3693);
                      }
                    } else {
                      _3750 = ((_3693 * _3686) * _3625.x) * _3716;
                      if (_3655) {
                        _3752 = _3750;
                        __defer_3695_3751 = true;
                      } else {
                        _3755 = _3709;
                        _3756 = _3710;
                        _3757 = _3711;
                        _3758 = _3750;  // [sem: _3752_sat]
                      }
                    }
                    if (__defer_3695_3751) {
                      _3755 = _3709;
                      _3756 = _3710;
                      _3757 = _3711;
                      _3758 = saturate(_3752);  // [sem: _3752_sat]
                    }
                  } else {
                    _3755 = 0.0f;
                    _3756 = 0.0f;
                    _3757 = 0.0f;
                    _3758 = 0.0f;  // [sem: _3752_sat]
                  }
                  _3762 = ((1.0f - _3625.w) * (1.0f - _3625.y)) * _3758;
                  _3763 = (_3762 > 0.0001f);
                  if (_3763) {
                    if (_3645) {
                      _3766 = saturate(_3762);  // [sem: _3762_sat]
                      _3793 = (((sqrt(_3755 * _2582) - _2582) * _3766) + _2582);
                      _3794 = (((sqrt(_3756 * _2583) - _2583) * _3766) + _2583);
                      _3795 = (((sqrt(_3757 * _2584) - _2584) * _3766) + _2584);
                    } else {
                      _3793 = ((_3762 * (_3755 - _2582)) + _2582);
                      _3794 = ((_3762 * (_3756 - _2583)) + _2583);
                      _3795 = ((_3762 * (_3757 - _2584)) + _2584);
                    }
                  } else {
                    _3793 = _2582;
                    _3794 = _2583;
                    _3795 = _2584;
                  }
                  if (and(_3655, _3763)) {
                    if (_3645) {
                      _3810 = (((sqrt(_2676 * 0.25f) - _2676) * saturate(_3762)) + _2676);
                      _3811 = _3793;
                      _3812 = _3794;
                      _3813 = _3795;
                    } else {
                      _3810 = ((_3762 * (0.25f - _2676)) + _2676);
                      _3811 = _3793;
                      _3812 = _3794;
                      _3813 = _3795;
                    }
                  } else {
                    _3810 = _2676;
                    _3811 = _3793;
                    _3812 = _3794;
                    _3813 = _3795;
                  }
                } else {
                  _3810 = _2676;
                  _3811 = _2582;
                  _3812 = _2583;
                  _3813 = _2584;
                }
                _3814 = saturate(_3811);  // [sem: _3811_sat]
                _3815 = saturate(_3812);  // [sem: _3812_sat]
                _3816 = saturate(_3813);  // [sem: _3813_sat]
                _3821 = (_3810 * (1.0f - _3615)) + _3615;
                _3824 = ((_3810 - _3821) * _3625.y) + _3821;
                _3831 = (((_3615 * _3615) * _3625.z) * ((float)((bool)(_3644)))) * saturate(dot(float3(_734, _735, _736), float3(0.0f, 1.0f, 0.0f)));
                _3832 = _3831 * -0.5f;
                _3842 = (_2592 - (_3615 * _2592));
                _3843 = (_3824 - (_3831 * _3824));
                _3844 = ((_3832 * _3814) + _3814);
                _3845 = ((_3832 * _3815) + _3815);
                _3846 = ((_3832 * _3816) + _3816);
              } else {
                _3842 = _2592;
                _3843 = _2676;
                _3844 = _2582;
                _3845 = _2583;
                _3846 = _2584;
              }
            } else {
              _3842 = _2592;
              _3843 = _2676;
              _3844 = _2582;
              _3845 = _2583;
              _3846 = _2584;
            }
          }
          _3853 = (half)(half(_3842));
          _3854 = (half)(half(_3843));
          _3855 = (half)(half(_3844));
          _3856 = (half)(half(_3845));
          _3857 = (half)(half(_3846));
          _3858 = _3615;
        } else {
          _3853 = _1755;
          _3854 = _1756;
          _3855 = _1757;
          _3856 = _1758;
          _3857 = _1759;
          _3858 = _3331;
        }
        __defer_3577_3852 = true;
      } else {
        _3864 = _3331;
        _3865 = _1757;
        _3866 = _1758;
        _3867 = _1759;
        _3868 = _1756;
        _3869 = _1755;
        _3870 = _3592;
        _3871 = _3593;
        _3872 = _3594;
        _3873 = 0.0f;
        _3874 = 0.0f;
        _3875 = 0.0f;
      }
    }
    if (__defer_3577_3852) {
      if (_1765) {
        _3864 = _3858;
        _3865 = _3855;
        _3866 = _3856;
        _3867 = _3857;
        _3868 = _3854;
        _3869 = _3853;
        _3870 = 0.0f;
        _3871 = 0.0f;
        _3872 = 0.0f;
        _3873 = (_3592 * _1656);
        _3874 = (_3593 * _1657);
        _3875 = (_3594 * _1658);
      } else {
        _3864 = _3858;
        _3865 = _3855;
        _3866 = _3856;
        _3867 = _3857;
        _3868 = _3854;
        _3869 = _3853;
        _3870 = _3592;
        _3871 = _3593;
        _3872 = _3594;
        _3873 = 0.0f;
        _3874 = 0.0f;
        _3875 = 0.0f;
      }
    }
    _3877 = __3__36__0__0__g_sceneShadowColor.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    _3882 = float(_3877.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3883 = float(_3877.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3884 = float(_3877.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    [branch]
    if (_1726) {
      _3888 = __3__36__0__0__g_sceneNormal.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      _3904 = min(1.0f, ((((float)((uint)((uint)(_3888.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3905 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3888.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3906 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3888.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3908 = rsqrt(dot(float3(_3904, _3905, _3906), float3(_3904, _3905, _3906)));  // [sem: invLength]
      _3916 = (half)(half(_3908 * _3904));
      _3917 = (half)(half(_3908 * _3905));
      _3918 = (half)(half(_3908 * _3906));
    } else {
      _3916 = _524;
      _3917 = _525;
      _3918 = _526;
    }
    _3920 = _sunDirection.y;
    _3921 = (_3920 > 0.0f);
    bool __branch_chain_3915;
    if (_3921) {
      __branch_chain_3915 = true;
    } else {
      _3924 = _moonDirection.y;
      if (_3920 > _3924) {
        __branch_chain_3915 = true;
      } else {
        __branch_chain_3915 = false;
      }
    }
    if (__branch_chain_3915) {
      _3927 = _sunDirection.x;
      _3928 = _sunDirection.z;
      _3933 = _3927;
      _3934 = _3920;
      _3935 = _3928;
    } else {
      _3930 = _moonDirection.x;
      _3931 = _moonDirection.z;
      _3933 = _3930;
      _3934 = _3924;
      _3935 = _3931;
    }
    bool __defer_3932_3940 = false;
    if (_3921) {
      __defer_3932_3940 = true;
    } else {
      _3938 = _moonDirection.y;
      if (_3920 > _3938) {
        __defer_3932_3940 = true;
      } else {
        _3976 = _precomputedAmbient7.w;
        _3978 = _underwaterLightExtinction;
        if (!(_3978 == 0.0f)) {
          _3982 = _atmosphereSeaBaseline;
          _3984 = _viewPos.y;
          _3985 = _underwaterExtinctionStartDepth;
          _3988 = _underwaterExtinctionEndDepth;
          _3993 = saturate(((_3982 - _3985) - _3984) / (_3988 - _3985));  // [sem: expr_sat]
        } else {
          _3993 = 0.0f;  // [sem: expr_sat]
        }
        _3995 = _underwatertExtinctionScale.x;
        _4000 = _exposure0.x;
        _4002 = _inverseExposureBoostMax;
        _4008 = _moonDirection.x;
        _4009 = _moonDirection.z;
        _4010 = _sunDirection.x;
        _4011 = _sunDirection.z;
        _4017 = ((exp2(((-0.0f - ((_3978 * _3993) * _3995)) / min(_4002, max(1.0f, _4000))) * 1.442695f) * _3976) * (0.5f - (dot(float3(_4010, _3920, _4011), float3(_4008, _3938, _4009)) * 0.5f)));
      }
    }
    if (__defer_3932_3940) {
      _3942 = _precomputedAmbient7.y;
      _3944 = _underwaterLightExtinction;
      if (!(_3944 == 0.0f)) {
        _3948 = _atmosphereSeaBaseline;
        _3950 = _viewPos.y;
        _3951 = _underwaterExtinctionStartDepth;
        _3954 = _underwaterExtinctionEndDepth;
        _3959 = saturate(((_3948 - _3951) - _3950) / (_3954 - _3951));  // [sem: expr_sat]
      } else {
        _3959 = 0.0f;  // [sem: expr_sat]
      }
      _3961 = _underwatertExtinctionScale.x;
      _3966 = _exposure0.x;
      _3968 = _inverseExposureBoostMax;
      _4017 = (exp2(((-0.0f - ((_3944 * _3959) * _3961)) / min(_3968, max(1.0f, _3966))) * 1.442695f) * _3942);
    }
    _4019 = _earthRadius;
    _4021 = _viewPos.x;
    _4022 = _viewPos.y;
    _4023 = _viewPos.z;
    _4024 = _4021 + _1075;
    _4025 = _4022 + _1076;
    _4026 = _4025 + _4019;
    _4027 = _4023 + _1077;
    _4033 = sqrt(((_4024 * _4024) + (_4026 * _4026)) + (_4027 * _4027));
    _4038 = dot(float3((_4024 / _4033), (_4026 / _4033), (_4027 / _4033)), float3(_3933, _3934, _3935));
    _4040 = _atmosphereThickness;
    _4044 = min(max(((_4033 - _4019) / _4040), 16.0f), (_4040 + -16.0f));
    _4052 = max(_4044, 0.0f);
    _4059 = (-0.0f - sqrt((_4052 + (_4019 * 2.0f)) * _4052)) / (_4052 + _4019);
    if (_4038 > _4059) {
      _4082 = ((exp2(log2(saturate((_4038 - _4059) / (1.0f - _4059))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _4082 = ((exp2(log2(saturate((_4059 - _4038) / (_4059 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
    _4087 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_4044 + -16.0f) / (_4040 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _4082), 0.0f);
    _4091 = _rayleighScatteringColor;
    _4104 = _mieAerosolDensity;
    _4105 = _mieAerosolAbsorption;
    _4109 = ((_4087.y * 2e-05f) * _4104) * (_4105 + 1.0f);
    _4111 = _ozoneRatio;
    _4127 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_4091)) >> 16) & 255)))) * 1.9607843e-07f) + (_4111 * 2.0556001e-06f)) * _4087.x) + _4109) * -1.442695f);
    _4128 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_4091)) >> 8) & 255)))) * 1.9607843e-07f) + (_4111 * 4.9788005e-06f)) * _4087.x) + _4109) * -1.442695f);
    _4129 = exp2(((((_4111 * 2.1360002e-07f) + (((float)((uint)((uint)(_4091 & 255)))) * 1.9607843e-07f)) * _4087.x) + _4109) * -1.442695f);
    _4145 = sqrt(_2681);
    _4147 = _cloudAltitude;
    _4153 = (_4147 - (max(((_4145 * _4145) + -400000.0f), 0.0f) * 1e-06f)) - _4022;
    _4161 = _cloudThickness;
    _4165 = (_4161 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_3934 > 0.0f))) - (int)((int)(uint)((int)(_3934 < 0.0f)))))) * 0.5f))) + _4153;
    if (_1076 < _4153) {
      _4168 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3933, _3934, _3935));
      _4174 = select((abs(_4168) < 1e-08f), 1e+08f, ((_4165 - dot(float3(0.0f, 1.0f, 0.0f), float3(_1075, _1076, _1077))) / _4168));
      _4180 = ((_4174 * _3933) + _1075);
      _4181 = _4165;
      _4182 = ((_4174 * _3935) + _1077);
    } else {
      _4180 = _1075;
      _4181 = _1076;
      _4182 = _1077;
    }
    _4193 = _cloudScatteringCoefficient;
    _4194 = _distanceScale;
    _4202 = saturate(abs(_3934) * 4.0f);  // [sem: expr_sat]
    _4204 = (_4202 * _4202) * exp2(((_4194 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_4180 * 5e-05f) + 0.5f), ((_4181 - _4153) / _4161), ((_4182 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_4193 / _4194));
    _4211 = ((1.0f - _4204) * saturate(((_1076 - _4161) - _4153) * 0.1f)) + _4204;
    _4212 = _4211 * (((_4128 * 0.33951f) + (_4127 * 0.61312f)) + (_4129 * 0.04737f));
    _4213 = _4211 * (((_4128 * 0.91636f) + (_4127 * 0.0702f)) + (_4129 * 0.01345f));
    _4214 = _4211 * (((_4128 * 0.10958f) + (_4127 * 0.02062f)) + (_4129 * 0.8698f));
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The game converts the direct beam's transmittance to working space a second time
    //              here: _4212/_4213/_4214 are already the working-space result of that same matrix
    //              applied to the exp2 transmittance triple, scaled by the cloud blend. The matrix
    //              has unit row sums, so applying it twice preserves luminance and only desaturates,
    //              most visibly at low sun where the beam is strongly tinted. On uses the single
    //              conversion so low-sun light keeps the colour of the sky it arrives through.
    _4230 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4212 * _4017) : ((((_4212 * 0.61312f) + (_4213 * 0.33951f)) + (_4214 * 0.04737f)) * _4017);
    _4231 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4213 * _4017) : ((((_4212 * 0.0702f) + (_4213 * 0.91636f)) + (_4214 * 0.01345f)) * _4017);
    _4232 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4214 * _4017) : ((((_4212 * 0.02062f) + (_4213 * 0.10958f)) + (_4214 * 0.8698f)) * _4017);
    // RenoDX: <<< [Patch: DirectLightMatrixFix]
    _4234 = _lightingParams.x;
    _4236 = _renderParams2.w;
    _4237 = float(_3865);
    _4238 = float(_3866);
    _4239 = float(_3867);
    if (!_2620) {
      _4245 = and(_188, ((uint)((int)(_1652) + (int)(-105)) < (uint)2));
    } else {
      _4245 = true;
    }
    _4247 = float(max(0.010002136h, _3868));
    _4248 = float(_3869);
    _4251 = (_1652 == 107);
    _4254 = or(_1720, or(((uint)((int)(_1652) + (int)(-11)) < (uint)9), or(_4251, _4245)));
    if (or((_1762 == 26), or((_1652 == 105), (_1652 == 28)))) {
      _4265 = true;
      _4267 = _4265;
      _4268 = _4251;
    } else {
      _4262 = (_1652 == 106);
      if (!(_1652 == 19)) {
        _4265 = _4262;
        _4267 = _4265;
        _4268 = _4251;
      } else {
        _4267 = _4262;
        _4268 = true;
      }
    }
    _4275 = float(_3916);
    _4276 = float(_3917);
    _4277 = float(_3918);
    _4279 = __3__36__0__0__g_sceneDecalMask.Load(int3(_102, _104, 0));  // [sem: _3__36__0__0__g_sceneDecalMask_load]
    if (_1652 == 97) {
      _4291 = (((float)((uint16_t)((int16_t)((uint16_t)((int16_t)(_4279.x)) >> 2)))) * 0.015873017f);
      _4292 = ((int)((uint)((uint)((int)(min16uint)((int)((int)(_4279.x) & 2)))) >> 1) + (int)(97));
      _4293 = 0.0f;
      _4294 = 0.0f;
      _4295 = 0.0f;
      _4296 = 0.0f;
    } else {
      _4291 = select(_4254, _4248, 0.0f);
      _4292 = _1652;
      _4293 = _1150;
      _4294 = _1151;
      _4295 = _1152;
      _4296 = _1153;
    }
    _4299 = (_4292 == 40);
    _4303 = float(saturate(_208));
    _4304 = _4303 * _4303;
    _4305 = _4304 * _4304;
    _4306 = _4305 * _4305;
    _4308 = _bufferSizeAndInvSize.z;
    _4309 = _bufferSizeAndInvSize.w;
    _4317 = ((_4306 * _4306) * select(or(or(_2425, or(_4267, _4268)), _4299), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_4308 * _107), (_4309 * _108)), 0.0f))).y);
    _4322 = _4275 - (_4317 * _4275);
    _4323 = (_4317 * (1.0f - _4276)) + _4276;
    _4324 = _4277 - (_4317 * _4277);
    _4326 = rsqrt(dot(float3(_4322, _4323, _4324), float3(_4322, _4323, _4324)));  // [sem: invLength]
    _4327 = _4322 * _4326;
    _4328 = _4323 * _4326;
    _4329 = _4324 * _4326;
    _4330 = (_4292 == 37);
    if (!_4330) {
      _4334 = select(or(_4254, (_4292 == 54)), 0.0f, _4248);
      if ((_4292 & -5) == 51) {
        _4343 = _4334;
        _4344 = saturate(((_4238 + _4237) + _4239) * 1.2f);  // [sem: expr_sat]
      } else {
        _4343 = _4334;
        _4344 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _4343 = 0.0f;
      _4344 = 1.0f;  // [sem: expr_sat]
    }
    _4350 = (0.7f / min(max(max(max(_4237, _4238), _4239), 0.01f), 0.7f)) * _4344;
    _4360 = (((_4350 * _4237) + -0.04f) * _4343) + 0.04f;
    _4361 = (((_4350 * _4238) + -0.04f) * _4343) + 0.04f;
    _4362 = (((_4350 * _4239) + -0.04f) * _4343) + 0.04f;
    _4363 = float(_3868);
    _4364 = _4292 & -2;
    _4365 = (_4364 == 64);
    _4368 = ((((int)(uint)(_4365)) & _3339) == 0);
    if (_4368) {
      _4381 = saturate(exp2((_4363 * _4363) * (_124 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _4371 = _cavityParams.z;
      _4381 = select((_4371 > 0.0f), select(_189, 0.0f, _1103), 1.0f);  // [sem: expr_sat]
    }
    _4382 = select(_3359, 1.0f, _4381);
    if (_4365) {
      _4388 = (_4382 * _4360);
      _4389 = (_4382 * _4361);
      _4390 = (_4382 * _4362);
    } else {
      _4388 = _4360;
      _4389 = _4361;
      _4390 = _4362;
    }
    _4391 = _4247 * _4247;
    _4392 = _4391 * _4391;
    _4394 = ((uint)((int)(_4292) + (int)(-97)) < (uint)2);
    _4396 = select(_4394, 0.5f, (_4247 * 0.60009766f));
    _4397 = _4396 * _4396;
    _4398 = _4397 * _4397;
    bool __defer_4387_4413 = false;
    if (!or((_4292 == 98), (_4364 == 96))) {
      if ((uint)((int)(_4292) + (int)(-105)) < (uint)2) {
        _4414 = _188;
        __defer_4387_4413 = true;
      } else {
        if ((uint)_4292 > (uint)11) {
          if (!or(((uint)_4292 < (uint)21), (_4292 == 107))) {
            _4414 = false;
            __defer_4387_4413 = true;
          } else {
            _4417 = false;
            _4418 = true;
          }
        } else {
          if (!(_4292 == 6)) {
            _4414 = false;
            __defer_4387_4413 = true;
          } else {
            _4417 = false;
            _4418 = true;
          }
        }
      }
    } else {
      _4414 = true;
      __defer_4387_4413 = true;
    }
    if (__defer_4387_4413) {
      _4417 = _4414;
      _4418 = (_4292 == 7);
    }
    _4423 = exp2(log2(float(_3877.w)) * 2.2f) * 1000.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    bool __branch_chain_4416;
    if (_3921) {
      __branch_chain_4416 = true;
    } else {
      _4426 = _moonDirection.y;
      if (_3920 > _4426) {
        __branch_chain_4416 = true;
      } else {
        __branch_chain_4416 = false;
      }
    }
    if (__branch_chain_4416) {
      _4429 = _sunDirection.x;
      _4430 = _sunDirection.z;
      _4435 = _4429;
      _4436 = _3920;
      _4437 = _4430;
    } else {
      _4432 = _moonDirection.x;
      _4433 = _moonDirection.z;
      _4435 = _4432;
      _4436 = _4426;
      _4437 = _4433;
    }
    _4438 = _4230 * _4234;
    _4439 = _4231 * _4234;
    _4440 = _4232 * _4234;
    _4441 = _4435 - _1080;
    _4442 = _4436 - _1081;
    _4443 = _4437 - _1082;
    _4445 = rsqrt(dot(float3(_4441, _4442, _4443), float3(_4441, _4442, _4443)));  // [sem: invLength]
    _4446 = _4445 * _4441;
    _4447 = _4445 * _4442;
    _4448 = _4445 * _4443;
    _4449 = dot(float3(float(select(_1720, _207, _3916)), float(select(_1720, _208, _3917)), float(select(_1720, _209, _3918))), float3(_4435, _4436, _4437));
    _4450 = dot(float3(_4327, _4328, _4329), float3(_4435, _4436, _4437));
    _4452 = saturate(dot(float3(_4327, _4328, _4329), float3(_1766, _1767, _1768)));  // [sem: expr_sat]
    _4454 = saturate(dot(float3(_4327, _4328, _4329), float3(_4446, _4447, _4448)));  // [sem: expr_sat]
    _4455 = dot(float3(_1766, _1767, _1768), float3(_4446, _4447, _4448));
    _4457 = saturate(dot(float3(_4435, _4436, _4437), float3(_4446, _4447, _4448)));  // [sem: expr_sat]
    _4458 = (_4364 == 66);
    _4459 = (_4292 == 52);
    _4460 = or(_4459, _4458);
    bool __defer_4434_4784 = false;
    if (_4460) {
      _4462 = max(0.05f, _4247);
      _4464 = _bevelParams.y;
      if (_4459) {
        _4468 = _globalLightParams.z;
        _4472 = _globalLightParams.w;
        _4477 = (((asfloat(_4468) * _4247) + _4464) + (asfloat(_4472) * float(_279)));
      } else {
        _4477 = _4464;
      }
      _4491 = _2684 + 1.0f;
      _4495 = (_1647 * 7.0f) + 1.0f;
      // [sem: _3__36__0__0__g_blueNoise_sampleLod]
      _4500 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((((dot(float3(_1075, _1076, _1077), float3(((_1651 * _3362) - (_1650 * _3363)), ((_1649 * _3363) - (_1651 * _3361)), ((_1650 * _3361) - (_1649 * _3362)))) * 2.0f) / _4491) * _4495), (((dot(float3(_1075, _1076, _1077), float3(_1649, _1650, _1651)) * 0.5f) / _4491) * _4495)), 0.0f);
      _4507 = saturate((_4247 * 2.0f) + (_1647 * 0.5f));  // [sem: expr_sat]
      _4508 = _4500.x * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4509 = _4500.y * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4510 = _4500.z * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4521 = dot(float3(_1649, _1650, _1651), float3(_4435, _4436, _4437));
      _4522 = dot(float3(_1649, _1650, _1651), float3(_1766, _1767, _1768));
      _4528 = cos(abs(asin(_4522) - asin(_4521)) * 0.5f);
      _4532 = _4435 - (_4521 * _1649);
      _4533 = _4436 - (_4521 * _1650);
      _4534 = _4437 - (_4521 * _1651);
      _4538 = _1766 - (_4522 * _1649);
      _4539 = _1767 - (_4522 * _1650);
      _4540 = _1768 - (_4522 * _1651);
      // [sem: invLength]
      _4547 = rsqrt((dot(float3(_4538, _4539, _4540), float3(_4538, _4539, _4540)) * dot(float3(_4532, _4533, _4534), float3(_4532, _4533, _4534))) + 0.0001f) * dot(float3(_4532, _4533, _4534), float3(_4538, _4539, _4540));
      _4551 = sqrt(saturate((_4547 * 0.5f) + 0.5f));
      _4556 = _debugNormal.x;
      _4558 = _debugNormal.y;
      _4560 = _4462 * _4462;
      _4562 = _globalLightParams.y;
      _4567 = _variableRateShadingParams.z;
      _4569 = saturate(_4567 * _4560);  // [sem: expr_sat]
      _4570 = _variableRateShadingParams.w;
      _4572 = saturate(_4570 * _4560);  // [sem: expr_sat]
      _4573 = _4462 * 0.4f;
      _4574 = log2(_4237);
      _4575 = log2(_4238);
      _4576 = log2(_4239);
      _4580 = _4522 + _4521;
      _4581 = _4580 - (_4556 * _4477);
      _4582 = _4551 * 1.4142135f;
      _4583 = saturate(asfloat(_4562) * _4560) * _4582;
      _4585 = (_4581 * _4581) * -0.5f;
      _4591 = exp2((_4585 / (_4583 * _4583)) * 1.442695f) / (_4583 * 2.5066283f);
      _4597 = 1.0f - sqrt(saturate((dot(float3(_1766, _1767, _1768), float3(_4435, _4436, _4437)) * 0.5f) + 0.5f));
      _4598 = _4597 * _4597;
      _4604 = (_4551 * 0.25f) * (((_4598 * _4598) * (_4597 * 0.9534794f)) + 0.046520565f);
      if (_4292 == 66) {
        _4607 = (_4573 * _4573) * _4582;
        _4619 = (((exp2((_4585 / (_4607 * _4607)) * 1.442695f) / (_4607 * 2.5066283f)) + _4591) * _4604);
      } else {
        _4619 = (_4604 * _4591);
      }
      _4623 = _4580 - _4477;
      _4632 = 1.0f / ((1.19f / _4528) + (_4528 * 0.36f));
      _4637 = ((_4632 * (0.6f - (_4547 * 0.8f))) + 1.0f) * _4551;
      _4643 = 1.0f - (sqrt(saturate(1.0f - (_4637 * _4637))) * _4528);
      _4644 = _4643 * _4643;
      _4648 = 0.9534794f - ((_4644 * _4644) * (_4643 * 0.9534794f));
      _4649 = _4632 * _4637;
      _4654 = (sqrt(1.0f - (_4649 * _4649)) * 0.5f) / _4528;
      _4666 = ((_4648 * _4648) * (exp2((((_4623 * _4623) * -0.5f) / (_4569 * _4569)) * 1.442695f) / (_4569 * 2.5066283f))) * exp2(-5.741926f - (_4547 * 5.265837f));
      _4670 = _4580 - (_4558 * _4477);
      _4680 = 1.0f - (_4528 * 0.5f);
      _4681 = _4680 * _4680;
      _4685 = (_4681 * _4681) * (0.9534794f - (_4528 * 0.4767397f));
      _4687 = 0.9534794f - _4685;
      _4688 = 0.8f / _4528;
      _4704 = (((_4687 * _4687) * (_4685 + 0.046520565f)) * (exp2((((_4670 * _4670) * -0.5f) / (_4572 * _4572)) * 1.442695f) / (_4572 * 2.5066283f))) * exp2((_4547 * 24.525816f) + -24.208424f);
      _4711 = saturate(_4450);  // [sem: _4450_sat]
      _4721 = -0.0f - _4711;
      _4732 = saturate((_4450 + 1.0f) * 0.25f);  // [sem: expr_sat]
      _4737 = max(0.001f, dot(float3(_4237, _4238, _4239), float3(0.3f, 0.59f, 0.11f)));
      _4756 = ((((1.0f - abs(_4450)) - _4732) * 0.33f) + _4732) * 0.07957747f;
      _4758 = (exp2(log2(_4237 / _4737) * (1.0f - _3882)) * _4756) * sqrt(_4237);
      _4760 = (exp2(log2(_4238 / _4737) * (1.0f - _3883)) * _4756) * sqrt(_4238);
      _4762 = (exp2(log2(_4239 / _4737) * (1.0f - _3884)) * _4756) * sqrt(_4239);
      _4769 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4704 * exp2(log2(exp2(_4574)) * _4688)) + (_4666 * exp2(_4654 * _4574))) * _4721)))));
      _4770 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4704 * exp2(log2(exp2(_4575)) * _4688)) + (_4666 * exp2(_4654 * _4575))) * _4721)))));
      _4771 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4704 * exp2(log2(exp2(_4576)) * _4688)) + (_4666 * exp2(_4654 * _4576))) * _4721)))));
      _4781 = -0.0f - min(0.0f, ((_3882 * 0.31830987f) * min(0.0f, (-0.0f - ((_4619 * (lerp(_4508, 1.0f, _4507))) * _4711)))));
      _4782 = -0.0f - min(0.0f, ((_3883 * 0.31830987f) * min(0.0f, (-0.0f - ((_4619 * (lerp(_4509, 1.0f, _4507))) * _4711)))));
      _4783 = -0.0f - min(0.0f, ((_3884 * 0.31830987f) * min(0.0f, (-0.0f - ((_4619 * (lerp(_4510, 1.0f, _4507))) * _4711)))));
      if (!_4458) {
        _4785 = _4769;
        _4786 = _4770;
        _4787 = _4771;
        _4788 = _4781;
        _4789 = _4782;
        _4790 = _4783;
        _4791 = _4758;
        _4792 = _4760;
        _4793 = _4762;
        __defer_4434_4784 = true;
      } else {
        _5249 = _4455;
        _5250 = _4454;
        _5251 = _4769;
        _5252 = _4770;
        _5253 = _4771;
        _5254 = _4781;
        _5255 = _4782;
        _5256 = _4783;
        _5257 = _4758;
        _5258 = _4760;
        _5259 = _4762;
      }
    } else {
      _4785 = 0.0f;
      _4786 = 0.0f;
      _4787 = 0.0f;
      _4788 = 0.0f;
      _4789 = 0.0f;
      _4790 = 0.0f;
      _4791 = 0.0f;
      _4792 = 0.0f;
      _4793 = 0.0f;
      __defer_4434_4784 = true;
    }
    if (__defer_4434_4784) {
      if (!_4459) {
        _4795 = (_4292 == 33);
        _4796 = (_4292 == 53);
        _4797 = or(_4795, _4796);
        bool __defer_4794_4964 = false;
        if (_4797) {
          _4804 = _effectiveMetallicForVelvet;
          _4812 = (saturate(_4449) * 0.31830987f) * (((saturate(1.0f - _4804) + -1.0f) * _4296) + 1.0f);
          _4818 = max(dot(float3(_4237, _4238, _4239), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _4819 = sqrt(_4237);
          _4820 = sqrt(_4238);
          _4821 = sqrt(_4239);
          _4822 = _4819 - _4818;
          _4823 = _4820 - _4818;
          _4824 = _4821 - _4818;
          _4831 = saturate(1.0f - (pow(_4452, 4.0f)));  // [sem: expr_sat]
          _4844 = (((_4823 * _4293) + _4818) + ((_4823 * (_4296 - _4293)) * _4831)) * _4294;
          _4847 = saturate(1.0f - saturate(_4455));  // [sem: expr_sat]
          _4848 = _4847 * _4847;
          _4850 = (_4848 * _4848) * _4847;
          _4853 = _4850 * saturate(_4844 * 50.0f);
          _4854 = 1.0f - _4850;
          _4855 = _4854 * _4294;
          _4859 = (_4855 * (((_4822 * _4293) + _4818) + (_4831 * (_4822 * (_4296 - _4293))))) + _4853;
          _4860 = (_4854 * _4844) + _4853;
          _4861 = (_4855 * (((_4824 * _4293) + _4818) + ((_4824 * (_4296 - _4293)) * _4831))) + _4853;
          _4862 = min(_4454, 0.9999f);
          _4863 = _4862 * _4862;
          _4864 = 1.0f - _4863;
          _4876 = (((exp2(((-0.0f - _4863) / (_4864 * _4392)) * 1.442695f) * 4.0f) / (_4864 * _4864)) + 1.0f) / ((_4392 * 12.566371f) + 3.1415927f);
          _4880 = ((_4452 + _4450) - (_4452 * _4450)) * 4.0f;
          _4884 = (_4859 * _4876) / _4880;
          _4885 = (_4860 * _4876) / _4880;
          _4886 = (_4861 * _4876) / _4880;
          _4887 = 1.0f - _4391;
          _4899 = (((_4454 * _4392) - _4454) * _4454) + 1.0f;
          _4903 = (_4392 / ((_4899 * _4899) * 3.1415927f)) * (0.5f / ((((_4452 * _4887) + _4391) * _4449) + (_4452 * ((_4449 * _4887) + _4391))));
          _4919 = saturate(_4450);  // [sem: _4450_sat]
          _4924 = (_4295 * 1.5f) + 2.5f;
          _4925 = _4924 * _4924;
          _4935 = (max(0.0f, (0.3f - _4449)) * 0.25f) * ((exp2(_4925 * -0.48089835f) * 3.0f) + exp2(_4925 * -1.442695f));
          _4960 = (((1.0f - _4296) * 0.4774648f) * saturate(_4295)) * saturate((pow(_4454, 4.0f)) * exp2(log2(saturate(1.0f - abs(_4449))) * 3.0f));
          _4965 = (_4960 * _4819);
          _4966 = (_4960 * _4820);
          _4967 = (_4960 * _4821);
          _4968 = ((((max((_4903 * _4859), 0.0f) - _4884) * _4293) + _4884) * _4919);
          _4969 = ((((max((_4903 * _4860), 0.0f) - _4885) * _4293) + _4885) * _4919);
          _4970 = ((((max((_4903 * _4861), 0.0f) - _4886) * _4293) + _4886) * _4919);
          _4971 = (((_4819 * _3882) * _4935) + _4812);
          _4972 = (((_4820 * _3883) * _4935) + _4812);
          _4973 = (((_4821 * _3884) * _4935) + _4812);
          __defer_4794_4964 = true;
        } else {
          if (or((_4449 > 0.0f), (_4450 > 0.0f))) {
            _4965 = 0.0f;
            _4966 = 0.0f;
            _4967 = 0.0f;
            _4968 = 0.0f;
            _4969 = 0.0f;
            _4970 = 0.0f;
            _4971 = 0.0f;
            _4972 = 0.0f;
            _4973 = 0.0f;
            __defer_4794_4964 = true;
          } else {
            _5249 = _4455;
            _5250 = _4454;
            _5251 = _4785;
            _5252 = _4786;
            _5253 = _4787;
            _5254 = _4788;
            _5255 = _4789;
            _5256 = _4790;
            _5257 = _4791;
            _5258 = _4792;
            _5259 = _4793;
          }
        }
        if (__defer_4794_4964) {
          if (!_4795) {
            bool __defer_4974_5136 = false;
            if (_4796) {
              _5137 = _4788;
              _5138 = _4789;
              _5139 = _4790;
              _5140 = _4791;
              _5141 = _4792;
              _5142 = _4793;
              __defer_4974_5136 = true;
            } else {
              _4976 = saturate(_4449);  // [sem: _4449_sat]
              _4977 = 1.0f - _4392;
              _4978 = 1.0f - _4457;
              _4979 = _4978 * _4978;
              _4982 = ((_4979 * _4979) * _4978) + _4457;
              _4983 = 1.0f - _4976;
              _4984 = _4983 * _4983;
              _4989 = 1.0f - _4452;
              _4990 = _4989 * _4989;
              _5017 = (_4976 * 0.31830987f) * ((((_4457 * ((((_4977 * 34.5f) + -59.0f) * _4977) + 24.5f)) * exp2(-0.0f - (max(((_4977 * 73.2f) + -21.2f), 8.9f) * sqrt(_4454)))) + _4982) + ((((1.0f - ((_4984 * _4984) * (_4983 * 0.75f))) * (1.0f - ((_4990 * _4990) * (_4989 * 0.75f)))) - _4982) * saturate((_4977 * 2.2f) + -0.5f)));
              // RenoDX: >>> [Patch: FoliageTransmission] [Version: 1.16.00]
              // Description: Vanilla shades foliage stencil materials (stencil ids 12..18) with an opaque
              //              diffuse lobe, so leaves lit from behind go black instead of glowing. This adds a
              //              back-lit transmission term on this direct-light branch: the helper returns the
              //              light that passes through the leaf, stored in the accumulators declared before
              //              the branch fan-out, plus a replacement scale for the front-facing diffuse lobe so
              //              total energy stays bounded. When the helper reports no scale, a wrapped-diffuse
              //              fallback derived from the raw N.L is used instead. The shader clones this
              //              direct-lighting maths into several mutually exclusive material branches, so this
              //              block is repeated in each clone and at most one copy runs per pixel. Gated by
              //              FOLIAGE_TRANSMISSION; at 0 nothing here executes.
              // 2.05.00 port: the native has this maths once now. Up to 2.04 this hook sat in a clone the game
              //               never reaches; (_4460 && !_4797) is that clone's condition and keeps the hook off here
              //               as before.
              if (FOLIAGE_TRANSMISSION > 0.0f && (_4460 && !_4797) && (((uint)(_120 - 12) < 7u))) {
                // 2.04.00 port: the native no longer keeps the base (pre-puddle) normal in a named float3;
                //              it reads it inline in the raw N.L above. Rebuild it from the same select so the
                //              transmission term keeps the base normal that _4449 was derived from.
                float3 _rndx_ftBaseN = float3(float(select(_1720, _207, _3916)), float(select(_1720, _208, _3917)), float(select(_1720, _209, _3918)));
                FoliageTransmissionResult _rndx_ftResult = FoliageTransmission(
                    float3(_1766, _1767, _1768),
                    float3(_4435, _4436, _4437),
                    _rndx_ftBaseN,
                    _4449,
                    float3(_4237, _4238, _4239),
                    float3(_4212, _4213, _4214),
                    float3(_4438, _4439, _4440),
                    FOLIAGE_TRANSMISSION_THICKNESS);
                _rndx_foliageTransR = _rndx_ftResult.transmission.x;
                _rndx_foliageTransG = _rndx_ftResult.transmission.y;
                _rndx_foliageTransB = _rndx_ftResult.transmission.z;
                if (_rndx_ftResult.diffuseScale > 0.0f) {
                  _5017 *= _rndx_ftResult.diffuseScale;
                } else {
                  float _rndx_wrap = 0.25f * (1.0f - FOLIAGE_TRANSMISSION_THICKNESS);
                  _5017 = max(0.0f, (_4449 + _rndx_wrap) / (1.0f + _rndx_wrap)) * 0.31830987334251404f * 0.75f;
                }
              }
              // RenoDX: <<< [Patch: FoliageTransmission]
              _5020 = saturate(1.0f - saturate(_4455));  // [sem: expr_sat]
              _5021 = _5020 * _5020;
              _5023 = (_5021 * _5021) * _5020;
              _5026 = _5023 * saturate(_4389 * 50.0f);
              _5027 = 1.0f - _5023;
              _5031 = (_5027 * _4388) + _5026;
              _5032 = (_5027 * _4389) + _5026;
              _5033 = (_5027 * _4390) + _5026;
              if (!(_4292 == 29)) {
                _5035 = saturate(_4450);  // [sem: _4450_sat]
                _5036 = 1.0f - _4391;
                _5048 = (((_4454 * _4392) - _4454) * _4454) + 1.0f;
                _5052 = (_4392 / ((_5048 * _5048) * 3.1415927f)) * (0.5f / ((((_4452 * _5036) + _4391) * _4450) + (_4452 * ((_4450 * _5036) + _4391))));
                _5063 = (max((_5052 * _5031), 0.0f) * _5035);
                _5064 = (max((_5052 * _5032), 0.0f) * _5035);
                _5065 = (max((_5052 * _5033), 0.0f) * _5035);
              } else {
                _5063 = 0.0f;
                _5064 = 0.0f;
                _5065 = 0.0f;
              }
              bool __defer_5062_5108 = false;
              bool __defer_5062_5103 = false;
              if (_4365) {
                if (_4292 == 65) {
                  _5109 = _5063;
                  _5110 = _5064;
                  _5111 = _5065;
                  __defer_5062_5108 = true;
                } else {
                  _5073 = 1.0f - _4397;
                  _5085 = (((_4454 * _4398) - _4454) * _4454) + 1.0f;
                  _5089 = (_4398 / ((_5085 * _5085) * 3.1415927f)) * (0.5f / ((((_4452 * _5073) + _4397) * _4450) + (_4452 * ((_4450 * _5073) + _4397))));
                  _5096 = saturate(_4450) * 0.39990234f;
                  _5104 = ((max((_5089 * _5031), 0.0f) * _5096) + (_5063 * 0.60009766f));
                  _5105 = ((max((_5089 * _5032), 0.0f) * _5096) + (_5064 * 0.60009766f));
                  _5106 = ((max((_5089 * _5033), 0.0f) * _5096) + (_5065 * 0.60009766f));
                  __defer_5062_5103 = true;
                }
              } else {
                _5104 = _5063;
                _5105 = _5064;
                _5106 = _5065;
                __defer_5062_5103 = true;
              }
              if (__defer_5062_5103) {
                if (_4292 == 65) {
                  _5109 = _5104;
                  _5110 = _5105;
                  _5111 = _5106;
                  __defer_5062_5108 = true;
                } else {
                  _5137 = _5104;
                  _5138 = _5105;
                  _5139 = _5106;
                  _5140 = _5017;
                  _5141 = _5017;
                  _5142 = _5017;
                  __defer_4974_5136 = true;
                }
              }
              if (__defer_5062_5108) {
                _5113 = _exposure2.x;
                _5114 = max(1e-06f, _5113);
                _5123 = ((_4976 * 50.265484f) * (pow(_4452, 16.0f))) / (((_5114 * _5114) * 1e+06f) + 1.0f);
                _5210 = ((((_5123 * _4237) - _5017) * _4291) + _5017);
                _5211 = ((((_5123 * _4238) - _5017) * _4291) + _5017);
                _5212 = ((((_5123 * _4239) - _5017) * _4291) + _5017);
                _5213 = _4455;
                _5214 = _4454;
                _5215 = _5109;
                _5216 = _5110;
                _5217 = _5111;
              }
            }
            if (__defer_4974_5136) {
              if (or(_4330, (_4292 == 54))) {
                _5147 = dot(float3(_1766, _1767, _1768), float3(_4327, _4328, _4329)) * 2.0f;
                _5151 = _1766 - (_5147 * _4327);
                _5152 = _1767 - (_5147 * _4328);
                _5153 = _1768 - (_5147 * _4329);
                _5154 = _4435 - _5151;
                _5155 = _4436 - _5152;
                _5156 = _4437 - _5153;
                _5158 = rsqrt(dot(float3(_5154, _5155, _5156), float3(_5154, _5155, _5156)));  // [sem: invLength]
                _5159 = _5154 * _5158;
                _5160 = _5155 * _5158;
                _5161 = _5156 * _5158;
                _5162 = -0.0f - _5151;
                _5163 = -0.0f - _5152;
                _5164 = -0.0f - _5153;
                _5166 = saturate(dot(float3(_4327, _4328, _4329), float3(_5162, _5163, _5164)));  // [sem: expr_sat]
                _5168 = saturate(dot(float3(_4327, _4328, _4329), float3(_5159, _5160, _5161)));  // [sem: expr_sat]
                _5170 = saturate(_4450);  // [sem: _4450_sat]
                _5181 = 1.0f - ((_5168 * _5168) * 0.9f);
                _5184 = (0.03183099f / (_5181 * _5181)) * (0.5f / ((((_5166 * 0.9f) + 0.1f) * _4450) + (_5166 * ((_4450 * 0.9f) + 0.1f))));
                _5210 = _5140;
                _5211 = _5141;
                _5212 = _5142;
                _5213 = dot(float3(_5162, _5163, _5164), float3(_5159, _5160, _5161));
                _5214 = _5168;
                _5215 = (((float(half(max((_5184 * _4237), 0.0f) * _5170)) - _5137) * 0.875f) + _5137);
                _5216 = (((float(half(max((_5184 * _4238), 0.0f) * _5170)) - _5138) * 0.875f) + _5138);
                _5217 = (((float(half(max((_5184 * _4239), 0.0f) * _5170)) - _5139) * 0.875f) + _5139);
              } else {
                _5210 = _5140;
                _5211 = _5141;
                _5212 = _5142;
                _5213 = _4455;
                _5214 = _4454;
                _5215 = _5137;
                _5216 = _5138;
                _5217 = _5139;
              }
            }
          } else {
            _5210 = _4791;
            _5211 = _4792;
            _5212 = _4793;
            _5213 = _4455;
            _5214 = _4454;
            _5215 = _4788;
            _5216 = _4789;
            _5217 = _4790;
          }
          _5239 = select(_4797, _4968, _5215) * _3882;
          _5240 = select(_4797, _4969, _5216) * _3883;
          _5241 = select(_4797, _4970, _5217) * _3884;
          _5249 = _5213;
          _5250 = _5214;
          _5251 = select(_4797, 0.0f, _4785);
          _5252 = select(_4797, 0.0f, _4786);
          _5253 = select(_4797, 0.0f, _4787);
          _5254 = select(_4797, (_5239 + _4965), _5239);
          _5255 = select(_4797, (_5240 + _4966), _5240);
          _5256 = select(_4797, (_5241 + _4967), _5241);
          _5257 = (select(_4797, _4971, (-0.0f - min(-0.0f, (-0.0f - _5210)))) * _3882);
          _5258 = (select(_4797, _4972, (-0.0f - min(-0.0f, (-0.0f - _5211)))) * _3883);
          _5259 = (select(_4797, _4973, (-0.0f - min(-0.0f, (-0.0f - _5212)))) * _3884);
        }
      } else {
        _5249 = _4455;
        _5250 = _4454;
        _5251 = _4785;
        _5252 = _4786;
        _5253 = _4787;
        _5254 = _4788;
        _5255 = _4789;
        _5256 = _4790;
        _5257 = _4791;
        _5258 = _4792;
        _5259 = _4793;
      }
    }
    if (_4418) {
      _5263 = max(0.0f, (0.3f - _4449)) * 0.23190688f;
      _5271 = ((_5263 * _3882) + _5257);
      _5272 = ((_5263 * _3883) + _5258);
      _5273 = ((_5263 * _3884) + _5259);
    } else {
      _5271 = _5257;
      _5272 = _5258;
      _5273 = _5259;
    }
    if (_4299) {
      _5277 = max(0.0f, (0.3f - _4449)) * 0.23190688f;
      _5285 = ((_5277 * _3882) + _5271);
      _5286 = ((_5277 * _3883) + _5272);
      _5287 = ((_5277 * _3884) + _5273);
    } else {
      _5285 = _5271;
      _5286 = _5272;
      _5287 = _5273;
    }
    _5289 = 1.0f - (_5249 * 0.85f);
    bool __defer_5284_5645 = false;
    bool __defer_5284_5626 = false;
    if (_4365) {
      _5293 = max(4.0f, _4423);
      _5294 = _5293 * _5293;
      _5296 = exp2(_5294 * -225.4211f);
      _5301 = exp2(_5294 * -29.807749f);
      _5309 = exp2(_5294 * -7.7149463f);
      _5315 = exp2(_5294 * -2.5444357f);
      _5317 = _5315 * 0.007f;
      _5322 = exp2(_5294 * -0.72497237f);
      _5337 = saturate(dot(float3(_4435, _4436, _4437), float3((-0.0f - _3361), (-0.0f - _3362), (-0.0f - _3363))) + 0.3f) * 0.31830987f;
      _5627 = _3882;
      _5628 = _3883;
      _5629 = _3884;
      _5630 = _5251;
      _5631 = _5252;
      _5632 = _5253;
      _5633 = ((_5337 * ((((((_5301 * 0.1f) + (_5296 * 0.233f)) + (_5309 * 0.118f)) + (_5315 * 0.113f)) + (_5322 * 0.358f)) + (exp2(_5294 * -0.19469568f) * 0.078f))) + _5285);
      _5634 = ((_5337 * (((((_5301 * 0.336f) + (_5296 * 0.455f)) + (_5309 * 0.198f)) + _5317) + (_5322 * 0.004f))) + _5286);
      _5635 = ((_5337 * (((_5301 * 0.344f) + (_5296 * 0.649f)) + _5317)) + _5287);
      __defer_5284_5626 = true;
    } else {
      if (_4460) {
        _5347 = dot(float3(_4237, _4238, _4239), float3(0.212671f, 0.71516f, 0.072169f)) * _4236;
        _5350 = _5347 + (_1701 - (_5347 * _1701));
        _5352 = saturate(_124 + -7.0f);  // [sem: expr_sat]
        _5368 = (((pow(_3882, 1.2f)) - _3882) * _5352) + _3882;
        _5369 = (((pow(_3883, 1.2f)) - _3883) * _5352) + _3883;
        _5370 = (((pow(_3884, 1.2f)) - _3884) * _5352) + _3884;
        _5376 = saturate(abs(dot(float3(_4435, _4436, _4437), float3(_1649, _1650, _1651))));  // [sem: expr_sat]
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _5385 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5376, _4247, saturate(sqrt(sqrt(_4237)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _5388 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5376, _4247, saturate(sqrt(sqrt(_4238)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _5391 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5376, _4247, saturate(sqrt(sqrt(_4239)))), 0.0f);
        _5400 = min(0.99f, _5385.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5401 = min(0.99f, _5388.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5402 = min(0.99f, _5391.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5403 = min(0.99f, _5385.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5404 = min(0.99f, _5388.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5405 = min(0.99f, _5391.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5406 = _5400 * _5400;
        _5407 = _5401 * _5401;
        _5408 = _5402 * _5402;
        _5409 = _5403 * _5403;
        _5410 = _5404 * _5404;
        _5411 = _5405 * _5405;
        _5412 = _5409 * _5403;
        _5413 = _5410 * _5404;
        _5414 = _5411 * _5405;
        _5415 = 1.0f - _5406;
        _5416 = 1.0f - _5407;
        _5417 = 1.0f - _5408;
        _5427 = _5415 * _5415;
        _5428 = _5416 * _5416;
        _5429 = _5417 * _5417;
        _5430 = _5427 * _5415;
        _5431 = _5428 * _5416;
        _5432 = _5429 * _5417;
        _5440 = min(max(_4247, 0.18f), 0.6f);
        _5441 = _5440 * _5440;
        _5442 = _5441 * 0.25f;
        _5443 = _5441 * 4.0f;
        _5445 = (_5401 + _5400) + _5402;
        _5446 = _5400 / _5445;
        _5447 = _5401 / _5445;
        _5448 = _5402 / _5445;
        _5449 = dot(float3(_5441, _5442, _5443), float3(_5446, _5447, _5448));
        _5450 = _5449 * _5449;
        _5454 = (asin(min(max(dot(float3(_1649, _1650, _1651), float3(_1766, _1767, _1768)), -1.0f), 1.0f)) + asin(min(max(dot(float3(_1649, _1650, _1651), float3(_4435, _4436, _4437)), -1.0f), 1.0f))) * 0.5f;
        _5455 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_5446, _5447, _5448));
        _5465 = _5455 * _5455;
        _5488 = (_5404 + _5403) + _5405;
        _5492 = dot(float3(_5441, _5442, _5443), float3((_5403 / _5488), (_5404 / _5488), (_5405 / _5488)));
        _5496 = sqrt((_5492 * _5492) + (_5450 * 2.0f));
        _5514 = (_5492 * 3.0f) + (_5449 * 2.0f);
        _5521 = (((_5412 + _5403) * ((_5406 * 0.7f) + 1.0f)) * _5496) / ((_5514 * _5412) + _5403);
        _5522 = (((_5413 + _5404) * ((_5407 * 0.7f) + 1.0f)) * _5496) / ((_5514 * _5413) + _5404);
        _5523 = (((_5414 + _5405) * ((_5408 * 0.7f) + 1.0f)) * _5496) / ((_5514 * _5414) + _5405);
        _5527 = _5454 - (((_5465 * (((_5406 * 4.0f) * _5409) + (_5427 * 2.0f))) * (1.0f - ((_5409 * 2.0f) / _5427))) / _5430);
        _5534 = _5454 - (((_5465 * (((_5407 * 4.0f) * _5410) + (_5428 * 2.0f))) * (1.0f - ((_5410 * 2.0f) / _5428))) / _5431);
        _5541 = _5454 - (((_5465 * (((_5408 * 4.0f) * _5411) + (_5429 * 2.0f))) * (1.0f - ((_5411 * 2.0f) / _5429))) / _5432);
        _5549 = (1.0f - _1647) * 2.1f;
        _5570 = (_1647 * 0.31830987f) * saturate(_4449);
        _5627 = _5368;
        _5628 = _5369;
        _5629 = _5370;
        _5630 = (((_5350 * _4438) * _5368) * ((((((_5412 * _5406) / _5430) + ((_5403 * _5406) / _5415)) * _5549) * exp2((((_5527 * _5527) * -0.5f) / ((_5521 * _5521) + _5450)) * 1.442695f)) + _5251));
        _5631 = (((_5350 * _4439) * _5369) * ((((((_5413 * _5407) / _5431) + ((_5404 * _5407) / _5416)) * _5549) * exp2((((_5534 * _5534) * -0.5f) / ((_5522 * _5522) + _5450)) * 1.442695f)) + _5252));
        _5632 = (((_5350 * _4440) * _5370) * ((((((_5414 * _5408) / _5432) + ((_5405 * _5408) / _5417)) * _5549) * exp2((((_5541 * _5541) * -0.5f) / ((_5523 * _5523) + _5450)) * 1.442695f)) + _5253));
        _5633 = (_5570 * _5368);
        _5634 = (_5570 * _5369);
        _5635 = (_5570 * _5370);
        __defer_5284_5626 = true;
      } else {
        if (_4417) {
          if (_4292 == 97) {
            _5646 = ((_5254 * _4438) * _3882);
            _5647 = ((_5255 * _4439) * _3883);
            _5648 = ((_5256 * _4440) * _3884);
            _5649 = (_5285 * _4438);
            _5650 = (_5286 * _4439);
            _5651 = (_5287 * _4440);
            _5652 = _5251;
            _5653 = _5252;
            _5654 = _5253;
            _5655 = _3882;
            _5656 = _3883;
            _5657 = _3884;
            __defer_5284_5645 = true;
          } else {
            if ((uint)((int)(_4292) + (int)(-105)) < (uint)2) {
              _5787 = (_5285 * _4438);
              _5788 = (_5286 * _4439);
              _5789 = (_5287 * _4440);
              _5790 = _5251;
              _5791 = _5252;
              _5792 = _5253;
              _5793 = ((_5254 * _4438) * _3882);
              _5794 = ((_5255 * _4439) * _3883);
              _5795 = ((_5256 * _4440) * _3884);
            } else {
              if (!(_4423 >= 999.9f)) {
                _5601 = ((max(0.002f, _4423) * 0.4f) / ((_4291 * 100.0f) + 0.1f));
              } else {
                _5601 = 1000.0f;
              }
              _5602 = _5601 * _5601;
              _5612 = (((_4291 * 0.25f) * (0.022082746f / (_5289 * _5289))) * max(0.0f, (0.3f - _4449))) * ((exp2(_5602 * -0.48089835f) * 3.0f) + exp2(_5602 * -1.442695f));
              _5627 = _3882;
              _5628 = _3883;
              _5629 = _3884;
              _5630 = _5251;
              _5631 = _5252;
              _5632 = _5253;
              _5633 = (_5612 + _5285);
              _5634 = (_5612 + _5286);
              _5635 = (_5612 + _5287);
              __defer_5284_5626 = true;
            }
          }
        } else {
          _5627 = _3882;
          _5628 = _3883;
          _5629 = _3884;
          _5630 = _5251;
          _5631 = _5252;
          _5632 = _5253;
          _5633 = _5285;
          _5634 = _5286;
          _5635 = _5287;
          __defer_5284_5626 = true;
        }
      }
    }
    if (__defer_5284_5626) {
      _5636 = _5633 * _4438;
      _5637 = _5634 * _4439;
      _5638 = _5635 * _4440;
      _5640 = (_5254 * _4438) * _5627;
      _5642 = (_5255 * _4439) * _5628;
      _5644 = (_5256 * _4440) * _5629;
      if (_4394) {
        _5646 = _5640;
        _5647 = _5642;
        _5648 = _5644;
        _5649 = _5636;
        _5650 = _5637;
        _5651 = _5638;
        _5652 = _5630;
        _5653 = _5631;
        _5654 = _5632;
        _5655 = _5627;
        _5656 = _5628;
        _5657 = _5629;
        __defer_5284_5645 = true;
      } else {
        _5787 = _5636;
        _5788 = _5637;
        _5789 = _5638;
        _5790 = _5630;
        _5791 = _5631;
        _5792 = _5632;
        _5793 = _5640;
        _5794 = _5642;
        _5795 = _5644;
      }
    }
    if (__defer_5284_5645) {
      if (and((_124 < 1000.0f), (_3869 == 0.0h))) {
        if (!(abs(_3362) > 0.99f)) {
          _5665 = -0.0f - _3363;
          _5667 = rsqrt(dot(float3(_5665, 0.0f, _3361), float3(_5665, 0.0f, _3361)));  // [sem: invLength]
          _5671 = (_5667 * _5665);
          _5672 = (_5667 * _3361);
        } else {
          _5671 = 1.0f;
          _5672 = 0.0f;
        }
        _5674 = -0.0f - (_3362 * _5672);
        _5677 = (_5672 * _3361) - (_5671 * _3363);
        _5678 = _5671 * _3362;
        _5680 = rsqrt(dot(float3(_5674, _5677, _5678), float3(_5674, _5677, _5678)));  // [sem: invLength]
        // [sem: _3__36__0__0__g_blueNoise_sampleLod]
        _5688 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5671, 0.0f, _5672), float3(_4024, _4025, _4027)), dot(float3((_5680 * _5674), (_5677 * _5680), (_5680 * _5678)), float3(_4024, _4025, _4027))), 0.0f);
        _5692 = _5688.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5693 = _5688.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5694 = _5688.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5696 = rsqrt(dot(float3(_5692, _5693, _5694), float3(_5692, _5693, _5694)));  // [sem: invLength]
        _5700 = (_5692 * _5696) + _4327;
        _5701 = (_5693 * _5696) + _4328;
        _5702 = (_5694 * _5696) + _4329;
        _5704 = rsqrt(dot(float3(_5700, _5701, _5702), float3(_5700, _5701, _5702)));  // [sem: invLength]
        _5705 = _5700 * _5704;
        _5706 = _5701 * _5704;
        _5707 = _5702 * _5704;
        _5719 = abs(((_105 * 2.0f) * _4308) + -1.0f);
        _5720 = abs(1.0f - ((_106 * 2.0f) * _4309));
        _5723 = saturate(_5719 * _5719);  // [sem: expr_sat]
        _5724 = saturate(_5720 * _5720);  // [sem: expr_sat]
        _5738 = dot(float3((-0.0f - _5705), (-0.0f - _5706), (-0.0f - _5707)), float3(_4435, _4436, _4437));
        _5740 = saturate(dot(float3(_5705, _5706, _5707), float3(_1766, _1767, _1768)));  // [sem: expr_sat]
        _5742 = saturate(1.0f - _5249);  // [sem: expr_sat]
        _5743 = _5742 * _5742;
        _5745 = (_5743 * _5743) * _5742;
        _5761 = 1.0f - ((_5250 * _5250) * 0.9999f);
        _5768 = (max((((3.1830987e-05f / (_5761 * _5761)) * (0.5f / ((((_5740 * 0.9999f) + 0.0001f) * _5738) + (_5740 * ((_5738 * 0.9999f) + 0.0001f))))) * (lerp(_5745, 1.0f, 0.08f))), 0.0f) * saturate(_5738)) + (exp2(log2(saturate(dot(float3(_1766, _1767, _1768), float3(_5705, _5706, _5707)))) * 1024.0f) * 50.0f);
        // [sem: expr_sat]
        _5773 = saturate(1.0f - (_124 * 0.001f)) * ((1.0f - ((_5724 * _5724) * (3.0f - (_5724 * 2.0f)))) * (1.0f - ((_5723 * _5723) * (3.0f - (_5723 * 2.0f)))));
        _5787 = _5649;
        _5788 = _5650;
        _5789 = _5651;
        _5790 = _5652;
        _5791 = _5653;
        _5792 = _5654;
        _5793 = ((((_5773 * _4438) * _5655) * _5768) + _5646);
        _5794 = ((((_5773 * _4439) * _5656) * _5768) + _5647);
        _5795 = ((((_5773 * _4440) * _5657) * _5768) + _5648);
      } else {
        _5787 = _5649;
        _5788 = _5650;
        _5789 = _5651;
        _5790 = _5652;
        _5791 = _5653;
        _5792 = _5654;
        _5793 = _5646;
        _5794 = _5647;
        _5795 = _5648;
      }
    }
    _5802 = _5787 + _3870;
    _5803 = _5788 + _3871;
    _5804 = _5789 + _3872;
    // RenoDX: >>> [Patch: FoliageTransmission] [Version: 1.16.00]
    // Description: Adds the gated foliage transmission accumulated above to the three clean-decompile direct-diffuse outputs after all native component equations have completed. With the feature disabled the accumulators are zero, so this insertion is exactly neutral.
    _5802 += _rndx_foliageTransR;
    _5803 += _rndx_foliageTransG;
    _5804 += _rndx_foliageTransB;
    // RenoDX: <<< [Patch: FoliageTransmission]
    _5806 = _frameNumber.x;
    _5807 = (uint)((uint)(_5806)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_5807)) + (uint)((uint)(_102)))) | (int)((int)((uint)((uint)(_5807)) + (uint)((uint)(_104))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_102) >> 5), ((int)(_104) >> 5))] = float4((half)(half(_5802)), (half)(half(_5803)), (half)(half(_5804)), 1.0f);
    }
    _5822 = ((uint)(_4292 & 24) > (uint)23);
    if (_4368) {
      _5839 = saturate(exp2((_4363 * _4363) * (_124 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _5829 = _cavityParams.z;
      _5839 = select((_5829 > 0.0f), select(_189, 0.0f, _1760), 1.0f);  // [sem: expr_sat]
    }
    _5841 = _cavityParams.x;
    _5861 = _lightingParams.x;
    _5863 = _sunDirection.y;
    bool __branch_chain_5838;
    if (_5863 > 0.0f) {
      __branch_chain_5838 = true;
    } else {
      _5867 = _moonDirection.y;
      if (_5863 > _5867) {
        __branch_chain_5838 = true;
      } else {
        __branch_chain_5838 = false;
      }
    }
    if (__branch_chain_5838) {
      _5870 = _sunDirection.x;
      _5871 = _sunDirection.z;
      _5876 = _5870;
      _5877 = _5863;
      _5878 = _5871;
    } else {
      _5873 = _moonDirection.x;
      _5874 = _moonDirection.z;
      _5876 = _5873;
      _5877 = _5867;
      _5878 = _5874;
    }
    if (and((_1103 > 0.0f), (_4292 == 55))) {
      _5884 = saturate(dot(float3(_4275, _4276, _4277), float3(_1766, _1767, _1768)));  // [sem: expr_sat]
      _5887 = 1.0f - saturate(dot(float3(_3361, _3362, _3363), float3(_1766, _1767, _1768)));
      _5888 = _5887 * _5887;
      _5892 = (1.0f - ((_5888 * _5888) * _5887)) * 0.96f;
      _5899 = sqrt(((_5884 * _5884) * 0.354308f) + 0.645692f) * ((_1104 * 0.9071999f) + 0.898f);
      _5900 = _5899 * 2.2256844f;
      _5901 = _5899 * 1.9968051f;
      _5902 = _5899 * 1.805706f;
      _5903 = _5899 * 1.6498927f;
      _5920 = 8.570963f / _5899;
      _5921 = _5920 * 0.4493f;
      _5922 = _5920 * 0.5008f;
      _5923 = _5920 * 0.5538f;
      _5924 = _5920 * 0.6061f;
      _5925 = _5921 * abs(_5900 - floor(_5900 + 0.5f));
      _5926 = _5922 * abs(_5901 - floor(_5901 + 0.5f));
      _5927 = _5923 * abs(_5902 - floor(_5902 + 0.5f));
      _5928 = _5924 * abs(_5903 - floor(_5903 + 0.5f));
      _5929 = _5921 - _5925;
      _5930 = _5922 - _5926;
      _5931 = _5923 - _5927;
      _5932 = _5924 - _5928;
      _5957 = exp2((_5929 * _5929) * -1.442695f) + exp2((_5925 * _5925) * -1.442695f);
      _5958 = exp2((_5930 * _5930) * -1.442695f) + exp2((_5926 * _5926) * -1.442695f);
      _5959 = exp2((_5931 * _5931) * -1.442695f) + exp2((_5927 * _5927) * -1.442695f);
      _5960 = exp2((_5932 * _5932) * -1.442695f) + exp2((_5928 * _5928) * -1.442695f);
      _5973 = _5892 * _1103;
      _5974 = saturate((dot(float4(_5957, _5958, _5959, _5960), float4(0.0849f, -0.2691f, -0.1603f, 1.1939f)) * 0.5f) + 0.12f) * _5973;
      _5975 = saturate((dot(float4(_5957, _5958, _5959, _5960), float4(-0.1124f, 0.273f, 0.8151f, -0.1269f)) * 0.5f) + 0.12f) * _5973;
      _5976 = saturate((dot(float4(_5957, _5958, _5959, _5960), float4(0.8931f, 0.0966f, -0.1447f, 0.0074f)) * 0.5f) + 0.12f) * _5973;
      _5977 = _5876 - _1080;
      _5978 = _5877 - _1081;
      _5979 = _5878 - _1082;
      _5981 = rsqrt(dot(float3(_5977, _5978, _5979), float3(_5977, _5978, _5979)));  // [sem: invLength]
      _5986 = saturate(dot(float3(_4275, _4276, _4277), float3((_5981 * _5977), (_5981 * _5978), (_5981 * _5979))));  // [sem: expr_sat]
      _5988 = saturate(dot(float3(_4275, _4276, _4277), float3(_5876, _5877, _5878)));  // [sem: expr_sat]
      _5991 = 1.0f - ((_5986 * _5986) * 0.9919f);
      _5994 = (_5884 * 2.0f) * _5988;
      _6005 = 1.0f - saturate(dot(float3(_3361, _3362, _3363), float3(_5876, _5877, _5878)));
      _6006 = _6005 * _6005;
      _6012 = ((_5861 * 0.96f) * (((0.0012891551f / max(((((_5988 + _5884) - _5994) * 0.09f) + _5994), 1e-05f)) * _5988) / (_5991 * _5991))) * (1.0f - ((_6006 * _6006) * _6005));
      _6023 = saturate(0.9875406f - ((1.0f - _5884) * 0.00161676f)) * _5892;
      _6043 = ((1.0f - _5974) * _5802);
      _6044 = ((1.0f - _5975) * _5803);
      _6045 = ((1.0f - _5976) * _5804);
      _6046 = (((((_4230 * _3882) * _6012) + (_6023 * (max(_3587, 0.0f) / max(((_3578 * _2608) + _3579), 0.001f)))) * _5974) + _3587);
      _6047 = (((((_4231 * _3883) * _6012) + (_6023 * (max(_3589, 0.0f) / max(((_3578 * _2609) + _3579), 0.001f)))) * _5975) + _3589);
      _6048 = (((((_4232 * _3884) * _6012) + (_6023 * (max(_3591, 0.0f) / max(((_3578 * _2610) + _3579), 0.001f)))) * _5976) + _3591);
    } else {
      _6043 = _5802;
      _6044 = _5803;
      _6045 = _5804;
      _6046 = _3587;
      _6047 = _3589;
      _6048 = _3591;
    }
    _6050 = _underwaterLightExtinction;
    if (!(_6050 == 0.0f)) {
      _6054 = _atmosphereSeaBaseline;
      _6056 = _viewPos.y;
      _6057 = _underwaterExtinctionStartDepth;
      _6060 = _underwaterExtinctionEndDepth;
      _6065 = saturate(((_6054 - _6057) - _6056) / (_6060 - _6057));  // [sem: expr_sat]
    } else {
      _6065 = 0.0f;  // [sem: expr_sat]
    }
    _6067 = _underwatertExtinctionScale.x;
    _6072 = _exposure0.x;
    _6074 = _inverseExposureBoostMax;
    _6078 = exp2(((-0.0f - ((_6050 * _6065) * _6067)) / min(_6074, max(1.0f, _6072))) * 1.442695f);
    _6091 = select(_4365, 1.0f, (select((_5841 == 0.0f), 1.0f, _5839) * select(and(_188, _5822), (1.0f - _1760), 1.0f)));
    _6095 = min(60000.0f, ((_6046 - min(0.0f, (-0.0f - (_5793 * _6078)))) * _6091));
    _6096 = min(60000.0f, ((_6047 - min(0.0f, (-0.0f - (_5794 * _6078)))) * _6091));
    _6097 = min(60000.0f, ((_6048 - min(0.0f, (-0.0f - (_5795 * _6078)))) * _6091));
    _6099 = _renderParams.x;
    _6100 = 1.0f - _6099;
    _6107 = half((_6099 * _4237) + _6100);
    _6108 = half((_6099 * _4238) + _6100);
    _6109 = half((_6099 * _4239) + _6100);
    _6110 = _4292 & -5;
    if (!or(((uint)((int)(_4292) + (int)(-53)) < (uint)2), (_6110 == 33))) {
      if (_6110 == 51) {
        _6126 = _3869;
        _6127 = saturate(((float(_6107) + float(_6108)) + float(_6109)) * 1.2f);  // [sem: expr_sat]
      } else {
        _6126 = _3869;
        _6127 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _6126 = 0.0h;
      _6127 = 1.0f;  // [sem: expr_sat]
    }
    _6128 = float(_6126);
    _6129 = float(_6107);
    _6130 = float(_6108);
    _6131 = float(_6109);
    _6137 = (0.7f / min(max(max(max(_6129, _6130), _6131), 0.01f), 0.7f)) * _6127;
    _6144 = ((_6137 * _6129) + -0.04f) * _6128;
    _6145 = ((_6137 * _6130) + -0.04f) * _6128;
    _6146 = ((_6137 * _6131) + -0.04f) * _6128;
    _6147 = _6144 + 0.04f;
    _6148 = _6145 + 0.04f;
    _6149 = _6146 + 0.04f;
    if (or(_4394, or(_4459, or(_4458, or((_4292 == 33), (_4292 == 53)))))) {
      // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
      _6161 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__3__40__0__0__g_samplerClamp, float2(min(0.99f, _1774), (1.0f - max(0.02f, float(_280)))), 0.0f);
      _6165 = _6161.x;
      _6166 = _6161.y;
    } else {
      _6165 = _3578;
      _6166 = _3579;
    }
    _6170 = (_6165 * _6147) + _6166;
    _6171 = (_6165 * _6148) + _6166;
    _6172 = (_6165 * _6149) + _6166;
    _6174 = (1.0f - _6165) - _6166;
    _6181 = ((0.96f - _6144) * 0.04761905f) + _6147;
    _6182 = ((0.96f - _6145) * 0.04761905f) + _6148;
    _6183 = ((0.96f - _6146) * 0.04761905f) + _6149;
    _6200 = saturate(1.0f - _3864);  // [sem: expr_sat]
    _6201 = (((_6170 * _6181) / (1.0f - (_6174 * _6181))) * _6174) * _6200;
    _6202 = (((_6171 * _6182) / (1.0f - (_6174 * _6182))) * _6174) * _6200;
    _6203 = (((_6172 * _6183) / (1.0f - (_6174 * _6183))) * _6174) * _6200;
    _6214 = float(1.0h - _6126);
    _6224 = half(((_6214 * _6129) * saturate((1.0f - _6170) - _6201)) + _6201);
    _6225 = half(((_6214 * _6130) * saturate((1.0f - _6171) - _6202)) + _6202);
    _6226 = half(((_6214 * _6131) * saturate((1.0f - _6172) - _6203)) + _6203);
    if (_4292 == 65) {
      _6235 = _exposure2.x;
      _6236 = max(1e-06f, _6235);
      _6244 = (exp2(log2(saturate(dot(float3(_4275, _4276, _4277), float3(_1766, _1767, _1768)))) * 16.0f) * 50.265484f) / (((_6236 * _6236) * 1e+06f) + 1.0f);
      _6261 = (((((float(_6224) * _6043) * _6244) - _6043) * _1724) + _6043);
      _6262 = (((((float(_6225) * _6044) * _6244) - _6044) * _1724) + _6044);
      _6263 = (((((float(_6226) * _6045) * _6244) - _6045) * _1724) + _6045);
    } else {
      _6261 = _6043;
      _6262 = _6044;
      _6263 = _6045;
    }
    _6265 = _renderParams2.x;
    if (and(_4365, (_6265 == 0.0f))) {
      _6279 = true;
      _6280 = (half)(exp2((half)((half)(log2(_6224)) * 0.5h)));
      _6281 = (half)(exp2((half)((half)(log2(_6225)) * 0.5h)));
      _6282 = (half)(exp2((half)((half)(log2(_6226)) * 0.5h)));
    } else {
      _6279 = false;
      _6280 = _6224;
      _6281 = _6225;
      _6282 = _6226;
    }
    _6283 = float(_6280);
    _6284 = float(_6281);
    _6285 = float(_6282);
    _6289 = (min(65535.0f, _5790) + _3873) + (_6283 * _6261);
    _6290 = (min(65535.0f, _5791) + _3874) + (_6284 * _6262);
    _6291 = (min(65535.0f, _5792) + _3875) + (_6285 * _6263);
    _6320 = exp2((saturate(_1105) * 20.0f) + -8.0f) + -0.00390625f;
    _6321 = _6320 * select((_1102 < 0.04045f), (_1102 * 0.07739938f), exp2(log2((_1102 + 0.055f) * 0.94786733f) * 2.4f));
    _6322 = _6320 * select((_1103 < 0.04045f), (_1103 * 0.07739938f), exp2(log2((_1103 + 0.055f) * 0.94786733f) * 2.4f));
    _6323 = _6320 * select((_1104 < 0.04045f), (_1104 * 0.07739938f), exp2(log2((_1104 + 0.055f) * 0.94786733f) * 2.4f));
    _6336 = ((_6321 * 0.61312f) + (_6322 * 0.33951f)) + (_6323 * 0.04737f);
    _6337 = ((_6321 * 0.0702f) + (_6322 * 0.91636f)) + (_6323 * 0.01345f);
    _6338 = ((_6321 * 0.02062f) + (_6322 * 0.10958f)) + (_6323 * 0.8698f);
    if (_1034) {
      _6344 = (_6336 + _6289);
      _6345 = (_6337 + _6290);
      _6346 = (_6338 + _6291);
    } else {
      _6344 = _6289;
      _6345 = _6290;
      _6346 = _6291;
    }
    _6356 = (_6344 * select(_6279, _6283, 1.0f)) + (_6128 * _6095);
    _6357 = (_6345 * select(_6279, _6284, 1.0f)) + (_6128 * _6096);
    _6358 = (_6346 * select(_6279, _6285, 1.0f)) + (_6128 * _6097);
    if (!_145) {
      _6360 = QuadReadLaneAt(_6356, 0);
      _6361 = QuadReadLaneAt(_6357, 0);
      _6362 = QuadReadLaneAt(_6358, 0);
      _6363 = QuadReadLaneAt(_6356, 1);
      _6364 = QuadReadLaneAt(_6357, 1);
      _6365 = QuadReadLaneAt(_6358, 1);
      _6369 = QuadReadLaneAt(_6356, 2);
      _6370 = QuadReadLaneAt(_6357, 2);
      _6371 = QuadReadLaneAt(_6358, 2);
      _6375 = QuadReadLaneAt(_6356, 3);
      _6376 = QuadReadLaneAt(_6357, 3);
      _6377 = QuadReadLaneAt(_6358, 3);
      _6385 = ((((_6363 + _6360) + _6369) + _6375) * 0.25f);
      _6386 = ((((_6364 + _6361) + _6370) + _6376) * 0.25f);
      _6387 = ((((_6365 + _6362) + _6371) + _6377) * 0.25f);
    } else {
      _6385 = _6356;
      _6386 = _6357;
      _6387 = _6358;
    }
    _6390 = ((((int)(_102) | (int)(_104)) & 1) == 0);
    [branch]
    if (_6390) {
      _6392 = dot(float3(_6385, _6386, _6387), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_102) >> 1), ((int)(_104) >> 1))] = float4(min(60000.0f, _6385), min(60000.0f, _6386), min(60000.0f, _6387), min(60000.0f, select((_2360 != 0), (-0.0f - _6392), _6392)));
    }
    if (!_145) {
      _6405 = QuadReadLaneAt(_6095, 0);
      _6406 = QuadReadLaneAt(_6096, 0);
      _6407 = QuadReadLaneAt(_6097, 0);
      _6408 = QuadReadLaneAt(_6095, 1);
      _6409 = QuadReadLaneAt(_6096, 1);
      _6410 = QuadReadLaneAt(_6097, 1);
      _6414 = QuadReadLaneAt(_6095, 2);
      _6415 = QuadReadLaneAt(_6096, 2);
      _6416 = QuadReadLaneAt(_6097, 2);
      _6420 = QuadReadLaneAt(_6095, 3);
      _6421 = QuadReadLaneAt(_6096, 3);
      _6422 = QuadReadLaneAt(_6097, 3);
      _6430 = ((((_6408 + _6405) + _6414) + _6420) * 0.25f);
      _6431 = ((((_6409 + _6406) + _6415) + _6421) * 0.25f);
      _6432 = ((((_6410 + _6407) + _6416) + _6422) * 0.25f);
    } else {
      _6430 = _6095;
      _6431 = _6096;
      _6432 = _6097;
    }
    _6447 = _isPhotosensitiveMode_isAllolwBlood;
    _6452 = _exposure0.y;
    _6455 = (min(_6452, 20.0f) * 0.01f) * select(((_6447 & 2) != 0), 0.02f, 1.0f);
    _6462 = max(min(60000.0f, (_6455 * (pow(_6430, 1.25f)))), 1e-05f);
    _6463 = max(min(60000.0f, (_6455 * (pow(_6431, 1.25f)))), 1e-05f);
    _6464 = max(min(60000.0f, (_6455 * (pow(_6432, 1.25f)))), 1e-05f);
    _6470 = (max(max(_6462, _6463), _6464) + min(min(_6462, _6463), _6464)) * 0.5f;
    _6474 = min(_6470, 100.0f);
    _6475 = _6474 * (_6462 / _6470);
    _6476 = _6474 * (_6463 / _6470);
    _6477 = _6474 * (_6464 / _6470);
    _6478 = (float)((int)(_102));
    _6479 = (float)((int)(_104));
    _6483 = _bufferSizeAndInvSize.z;
    _6484 = _bufferSizeAndInvSize.w;
    _6486 = _glareSourceSpecularSize.x;
    _6487 = _glareSourceSpecularSize.y;
    _6488 = (float)((uint)((uint)(_6486)));
    _6489 = (float)((uint)((uint)(_6487)));
    _6490 = _6488 * _6483;
    _6492 = _6489 * _6484;
    _6496 = (int)(floor(_6490 * (_6478 + 1.0f)));
    _6497 = (int)(floor(_6492 * (_6479 + 1.0f)));
    if (_6390) {
      [branch]
      if (and((_6497 != ((int)(floor(_6492 * (_6479 + -1.0f))))), (_6496 != ((int)(floor(_6490 * (_6478 + -1.0f))))))) {
        _6517 = ((((float)((int)(_6496))) + 0.5f) / _6488) + _1850;
        _6518 = ((((float)((int)(_6497))) + 0.5f) / _6489) - _1851;
        _6520 = _glareSourceSpecularHistoryWeight;
        _6530 = select(or(or((_6517 < 0.0f), (_6517 > 1.0f)), or((_6518 < 0.0f), (_6518 > 1.0f))), 1.0f, saturate(max(_6520, max(_2564, saturate(1.0f - (saturate(_2394) * 2.0f))))));
        [branch]
        if (_6530 < 1.0f) {
          // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod]
          _6535 = __3__36__0__0__g_glareSourceSpecularPrev.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_6517, _6518), 0.0f);
          _6542 = min(0.0f, (-0.0f - _6535.x));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6543 = min(0.0f, (-0.0f - _6535.y));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6544 = min(0.0f, (-0.0f - _6535.z));  // [sem: _3__36__0__0__g_glareSourceSpecularPrev_sampleLod_derived]
          _6555 = (((_6542 + _6475) * _6530) - _6542);
          _6556 = (((_6543 + _6476) * _6530) - _6543);
          _6557 = (((_6544 + _6477) * _6530) - _6544);
        } else {
          _6555 = _6475;
          _6556 = _6476;
          _6557 = _6477;
        }
        __3__38__0__1__g_glareSourceSpecularUAV[int2(_6496, _6497)] = float3(_6555, _6556, _6557);
      }
    }
    if (_5822) {
      _6569 = and((_6126 == 0.0h), and(and((_6280 < 0.010002136h), (_6281 < 0.010002136h)), (_6282 < 0.010002136h)));
    } else {
      _6569 = false;
    }
    _6570 = (_4292 == 96);
    if (or(or(_5822, or(_6570, _4365)), and((_124 <= 10.0f), _4394))) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_102, _104)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _6095)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _6096)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _6097)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3331)))))));
      _6595 = _enableSpecularBlur;
      if (or(_6570, or(_4365, (_6595 != 0)))) {
        _6608 = (_6344 + _6095);
        _6609 = (_6345 + _6096);
        _6610 = (_6346 + _6097);
      } else {
        _6608 = _6344;
        _6609 = _6345;
        _6610 = _6346;
      }
    } else {
      _6608 = (_6344 + _6095);
      _6609 = (_6345 + _6096);
      _6610 = (_6346 + _6097);
    }
    if (and(_1034, ((uint)((int)(_4292) + (int)(-51)) > (uint)16))) {
      _6615 = dot(float3(_6336, _6337, _6338), float3(0.212671f, 0.71516f, 0.072169f));
      _6619 = max((max(_6615, 1.0f) / max(_6615, 0.1f)), 0.0f);
      _6630 = ((_6608 - _6336) + (_6619 * _6336));
      _6631 = ((_6609 - _6337) + (_6619 * _6337));
      _6632 = ((_6610 - _6338) + (_6619 * _6338));
    } else {
      _6630 = _6608;
      _6631 = _6609;
      _6632 = _6610;
    }
    _6633 = min(60000.0f, _6630);
    _6634 = min(60000.0f, _6631);
    _6635 = min(60000.0f, _6632);
    if (!_129) {
      [branch]
      if (_6569) {
        _6640 = __3__38__0__1__g_sceneColorUAV[int2(_102, _104)].x;
        _6641 = __3__38__0__1__g_sceneColorUAV[int2(_102, _104)].y;
        _6642 = __3__38__0__1__g_sceneColorUAV[int2(_102, _104)].z;
        _6647 = (_6640 + _6633);
        _6648 = (_6641 + _6634);
        _6649 = (_6642 + _6635);
      } else {
        _6647 = _6633;
        _6648 = _6634;
        _6649 = _6635;
      }
      _6651 = _renderParams.y;
      if (!(_6651 == 0.0f)) {
        _6655 = _exposure3.w;
        _6658 = dot(float3(_6647, _6648, _6649), float3(0.212671f, 0.71516f, 0.072169f));
        _6659 = min((max(0.01f, _6655) * 4096.0f), _6658);
        _6663 = max(1e-09f, _6658);
        _6668 = ((_6659 * _6647) / _6663);
        _6669 = ((_6659 * _6648) / _6663);
        _6670 = ((_6659 * _6649) / _6663);
      } else {
        _6668 = _6647;
        _6669 = _6648;
        _6670 = _6649;
      }
      // RenoDX: >>> [Patch: FoliageFinalAO] [Version: 1.16.00]
      // Description: Applies RenoDX foliage ambient-occlusion darkening to the final direct-lit scene
      //              color for foliage stencil materials (stencil ids 12..18). Vanilla leaves the
      //              direct sun contribution on foliage almost entirely unoccluded, so dense canopies
      //              read flat and over-bright. The occlusion factor is the shader's own blended
      //              multi-tap scene-AO accumulator, and it is mixed in proportionally to how directly
      //              lit the pixel is, taken from the shadow-map colour, so already shadowed foliage is
      //              not darkened twice. Gated by FOLIAGE_AO_STRENGTH; at 0 the block does not
      //              execute, and the lerp keeps the multiplier at exactly 1.0 for fully shadowed
      //              pixels.
      if (FOLIAGE_AO_STRENGTH > 0.0f && ((uint)(_120 - 12) < 7u)) {
        half4 _rndx_shadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_102, _104, 0));
        float _rndx_directRatio = saturate(dot(float3(_rndx_shadow.xyz), float3(0.333f, 0.333f, 0.333f)));
        float _rndx_ao = lerp(1.0f, saturate(_1701), _rndx_directRatio * FOLIAGE_AO_STRENGTH);
        _6668 *= _rndx_ao;
        _6669 *= _rndx_ao;
        _6670 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_102, _104)] = float4(_6668, _6669, _6670, 1.0f);
    }
  }
}
