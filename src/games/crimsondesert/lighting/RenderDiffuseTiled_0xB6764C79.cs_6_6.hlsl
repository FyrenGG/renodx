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
  int _468;
  half _510;
  half _511;
  half _512;
  half _513;
  half _521;
  half _522;
  half _523;
  half _524;
  int _525;
  int _526;
  float _527;
  float _528;
  bool _639;
  bool _640;
  float _870;
  float _871;
  float _1100;
  float _1101;
  float _1102;
  float _1103;
  float _1137;
  float _1138;
  float _1139;
  float _1140;
  int _1146;
  half _1147;
  float _1148;
  float _1149;
  float _1150;
  float _1151;
  float _1179;
  half _1180;
  float _1189;
  float _1208;
  float _1209;
  float _1216;
  half _1217;
  float _1218;
  float _1219;
  float _1220;
  float _1222;
  half _1223;
  float _1224;
  float _1225;
  float _1226;
  half _1238;
  float _1260;
  float _1579;
  float _1645;
  half _1646;
  float _1647;
  float _1648;
  float _1649;
  int _1650;
  float _1651;
  float _1652;
  float _1653;
  float _1654;
  float _1655;
  float _1656;
  bool _1709;
  bool _1712;
  bool _1713;
  float _1731;
  float _1742;
  float _1743;
  half _1753;
  half _1754;
  half _1755;
  half _1756;
  half _1757;
  float _1758;
  float _1759;
  float _1771;
  bool _1794;
  float _1803;
  float _1844;
  float _1845;
  float _1933;
  float _2011;
  float _2190;
  float _2191;
  float _2192;
  float _2193;
  int _2194;
  float _2357;
  int _2358;
  float _2415;
  float _2427;
  float _2459;
  float _2546;
  float _2547;
  float _2548;
  float _2549;
  float _2551;
  float _2552;
  float _2553;
  float _2554;
  float _2558;
  float _2559;
  float _2560;
  float _2561;
  float _2562;
  float _2588;
  float _2613;
  bool _2625;
  half _2668;
  int _2669;
  float _2670;
  float _2671;
  float _2672;
  float _2690;
  float _2794;
  float _2813;
  float _2817;
  float _2841;
  float _2947;
  bool _2948;
  float _2949;
  float _2966;
  float _2975;
  float _2992;
  float _3106;
  int _3107;
  int _3108;
  float _3109;
  float _3110;
  float _3111;
  float _3112;
  float _3277;
  float _3278;
  float _3279;
  float _3280;
  float _3353;
  float _3366;
  float _3367;
  float _3368;
  float _3422;
  float _3423;
  float _3487;
  float _3488;
  float _3489;
  float _3558;
  float _3559;
  float _3560;
  float _3575;
  float _3576;
  float _3577;
  float _3578;
  float _3579;
  bool _3641;
  bool _3642;
  float _3680;
  float _3681;
  float _3682;
  float _3683;
  float _3749;
  float _3752;
  float _3753;
  float _3754;
  float _3755;
  float _3790;
  float _3791;
  float _3792;
  float _3807;
  float _3808;
  float _3809;
  float _3810;
  float _3839;
  float _3840;
  float _3841;
  float _3842;
  float _3843;
  half _3850;
  half _3851;
  half _3852;
  half _3853;
  half _3854;
  float _3855;
  float _3861;
  half _3862;
  half _3863;
  half _3864;
  half _3865;
  half _3866;
  float _3867;
  float _3868;
  float _3869;
  float _3870;
  float _3871;
  float _3872;
  half _3913;
  half _3914;
  half _3915;
  float _3930;
  float _3931;
  float _3932;
  float _3956;
  float _3990;
  float _4014;
  float _4079;
  float _4177;
  float _4178;
  float _4179;
  bool _4242;
  bool _4262;
  bool _4264;
  bool _4265;
  float _4288;
  int _4289;
  float _4290;
  float _4291;
  float _4292;
  float _4293;
  float _4340;
  float _4341;
  float _4378;
  float _4385;
  float _4386;
  float _4387;
  bool _4411;
  bool _4414;
  bool _4415;
  float _4432;
  float _4433;
  float _4434;
  float _4474;
  float _4616;
  float _4782;
  float _4783;
  float _4784;
  float _4785;
  float _4786;
  float _4787;
  float _4788;
  float _4789;
  float _4790;
  float _4962;
  float _4963;
  float _4964;
  float _4965;
  float _4966;
  float _4967;
  float _4968;
  float _4969;
  float _4970;
  float _5060;
  float _5061;
  float _5062;
  float _5101;
  float _5102;
  float _5103;
  float _5106;
  float _5107;
  float _5108;
  float _5134;
  float _5135;
  float _5136;
  float _5137;
  float _5138;
  float _5139;
  float _5207;
  float _5208;
  float _5209;
  float _5210;
  float _5211;
  float _5212;
  float _5213;
  float _5214;
  float _5246;
  float _5247;
  float _5248;
  float _5249;
  float _5250;
  float _5251;
  float _5252;
  float _5253;
  float _5254;
  float _5255;
  float _5256;
  float _5268;
  float _5269;
  float _5270;
  float _5282;
  float _5283;
  float _5284;
  float _5598;
  float _5624;
  float _5625;
  float _5626;
  float _5627;
  float _5628;
  float _5629;
  float _5630;
  float _5631;
  float _5632;
  float _5643;
  float _5644;
  float _5645;
  float _5646;
  float _5647;
  float _5648;
  float _5649;
  float _5650;
  float _5651;
  float _5652;
  float _5653;
  float _5654;
  float _5668;
  float _5669;
  float _5784;
  float _5785;
  float _5786;
  float _5787;
  float _5788;
  float _5789;
  float _5790;
  float _5791;
  float _5792;
  float _5836;
  float _5873;
  float _5874;
  float _5875;
  float _6040;
  float _6041;
  float _6042;
  float _6043;
  float _6044;
  float _6045;
  float _6063;
  half _6123;
  float _6124;
  float _6162;
  float _6163;
  float _6258;
  float _6259;
  float _6260;
  bool _6276;
  half _6277;
  half _6278;
  half _6279;
  float _6341;
  float _6342;
  float _6343;
  float _6382;
  float _6383;
  float _6384;
  bool _6410;
  float _6449;
  float _6450;
  float _6451;
  float _6471;
  float _6472;
  float _6473;
  float _6488;
  float _6489;
  float _6490;
  float _6509;
  float _6510;
  float _6511;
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
  half _284;
  half _285;
  half _286;
  half _290;
  half _291;
  half _292;
  half _308;
  half _309;
  half _310;
  bool _315;
  half _317;
  int _320;
  float _323;
  uint _335;
  uint _343;
  uint _351;
  uint _359;
  uint _367;
  uint _375;
  uint _383;
  uint _391;
  uint _399;
  uint _407;
  uint _415;
  uint _423;
  uint _431;
  uint _439;
  uint _447;
  uint _455;
  float _479;
  int _497;
  int _498;
  float _503;
  float _504;
  int4 _531;
  int _536;
  int _540;
  int _544;
  int _548;
  float _553;
  float _558;
  float _559;
  float _560;
  float _561;
  float _574;
  float _575;
  float _580;
  float _581;
  float _582;
  float _583;
  float _584;
  float _585;
  float _586;
  float _587;
  int _588;
  int _589;
  int _590;
  int _591;
  float _642;
  float _647;
  float _649;
  bool _676;
  int4 _705;
  float _724;
  float _725;
  float _726;
  float _728;
  float _732;
  float _733;
  float _734;
  float _750;
  float _751;
  float _752;
  float _754;
  float _773;
  float _774;
  float _775;
  float _777;
  float _796;
  float _797;
  float _798;
  float _800;
  bool _805;
  float _806;
  float _819;
  float _820;
  float _821;
  float _822;
  float _827;
  float _830;
  float _833;
  float _836;
  float _839;
  int _859;
  float _872;
  float _873;
  float _874;
  float _875;
  float _876;
  float _877;
  float _878;
  float _879;
  bool _888;
  float _905;
  float _906;
  float _907;
  float _908;
  float _909;
  float _910;
  float _915;
  float _916;
  float _917;
  float _918;
  float _922;
  float _931;
  float _932;
  float _933;
  float _934;
  half4 _936;
  uint _946;
  half4 _947;
  uint _960;
  half4 _961;
  half4 _974;
  float _984;
  float _985;
  float _986;
  float4 _988;
  float4 _995;
  float4 _1005;
  float4 _1015;
  bool _1032;
  float _1034;
  float _1036;
  float _1038;
  float _1039;
  float _1040;
  float _1041;
  float _1043;
  float _1044;
  float _1045;
  float _1046;
  float _1048;
  float _1049;
  float _1050;
  float _1051;
  float _1053;
  float _1054;
  float _1055;
  float _1056;
  float _1072;
  float _1073;
  float _1074;
  float _1075;
  float _1077;
  float _1078;
  float _1079;
  float _1080;
  bool _1081;
  bool _1083;
  bool _1087;
  float4 _1094;
  uint _1122;
  int _1124;
  float4 _1131;
  float _1132;
  float _1133;
  float _1142;
  bool _1153;
  bool _1154;
  bool _1155;
  int _1158;
  float _1161;
  float _1164;
  float _1192;
  float _1193;
  float _1195;
  float _1196;
  float _1197;
  float _1211;
  float _1228;
  float _1232;
  float _1239;
  float _1240;
  float _1241;
  float _1242;
  float _1243;
  float _1244;
  float _1245;
  float _1247;
  int _1251;
  int _1255;
  float _1261;
  float _1265;
  float _1266;
  float _1267;
  float _1268;
  float _1272;
  float _1278;
  float _1280;
  float _1282;
  float _1284;
  float _1285;
  float _1287;
  float _1288;
  float _1289;
  float _1290;
  float _1294;
  float _1295;
  float _1306;
  float _1311;
  float _1312;
  float _1316;
  float _1317;
  float _1321;
  float _1333;
  float _1337;
  float _1359;
  float _1369;
  float _1370;
  float _1371;
  float _1380;
  float2 _1389;
  float2 _1392;
  float2 _1395;
  float _1400;
  float _1401;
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
  float _1427;
  float _1428;
  float _1429;
  float _1430;
  float _1431;
  float _1432;
  float _1440;
  float _1441;
  float _1442;
  float _1443;
  float _1445;
  float _1446;
  float _1447;
  float _1448;
  float _1449;
  float _1450;
  float _1451;
  float _1452;
  float _1462;
  float _1485;
  float _1489;
  float _1493;
  float _1511;
  float _1518;
  float _1519;
  float _1520;
  float _1529;
  float _1536;
  float _1543;
  float _1571;
  float _1572;
  float _1573;
  float _1574;
  float _1589;
  float _1590;
  float _1591;
  float4 _1593;
  float4 _1600;
  float4 _1610;
  float4 _1620;
  float _1634;
  float _1663;
  float _1664;
  float _1665;
  half2 _1667;
  half2 _1674;
  half2 _1683;
  half2 _1692;
  float _1699;
  bool _1706;
  bool _1718;
  bool _1719;
  float _1722;
  bool _1724;
  bool _1726;
  uint _1733;
  half _1744;
  bool _1748;
  int _1760;
  bool _1761;
  bool _1762;
  bool _1763;
  float _1764;
  float _1765;
  float _1766;
  float _1767;
  float _1772;
  int _1773;
  bool _1774;
  float _1805;
  float _1806;
  float _1807;
  float _1809;
  float _1810;
  float _1811;
  float _1813;
  float _1814;
  float _1815;
  float _1817;
  float _1818;
  float _1819;
  float _1831;
  float2 _1838;
  float _1847;
  float _1850;
  float _1851;
  float _1859;
  float _1861;
  float _1862;
  float _1865;
  float _1866;
  int _1869;
  int _1870;
  float _1871;
  float _1872;
  float _1875;
  float _1876;
  float _1877;
  float _1878;
  int4 _1880;
  int _1903;
  float _1924;
  float _1925;
  float _1926;
  float _1928;
  float _1929;
  float _1930;
  float _1939;
  float _1940;
  float _1941;
  float _1942;
  float _1943;
  float _1944;
  float _1948;
  float _1965;
  float _1966;
  float _1969;
  bool _1984;
  float _1986;
  float _1988;
  bool _1992;
  float _1995;
  float _1996;
  float _1997;
  float _2017;
  float _2022;
  float _2023;
  float _2024;
  float _2025;
  float _2026;
  float _2027;
  float _2028;
  float _2029;
  float _2031;
  float _2044;
  float _2045;
  float _2046;
  float _2047;
  int _2049;
  int _2050;
  int _2051;
  int _2052;
  bool _2074;
  int _2076;
  bool _2078;
  int _2080;
  bool _2082;
  int _2084;
  bool _2086;
  bool _2099;
  bool _2101;
  bool _2110;
  bool _2132;
  int4 _2196;
  float _2215;
  float _2216;
  float _2217;
  float _2219;
  float _2224;
  float _2239;
  float _2240;
  float _2241;
  float _2243;
  float _2248;
  float _2263;
  float _2264;
  float _2265;
  float _2267;
  float _2272;
  float _2287;
  float _2288;
  float _2289;
  float _2291;
  float _2296;
  float _2299;
  float _2316;
  float _2317;
  float _2318;
  float _2319;
  float _2324;
  float _2326;
  float _2328;
  float _2330;
  float _2332;
  float _2333;
  float _2334;
  float _2335;
  int _2338;
  int _2339;
  int _2347;
  int _2349;
  float _2360;
  float _2362;
  float _2365;
  float _2368;
  uint _2369;
  half4 _2371;
  uint _2376;
  half4 _2377;
  half4 _2382;
  half4 _2387;
  float _2392;
  float _2401;
  float _2406;
  float _2417;
  float _2419;
  float _2422;
  bool _2423;
  bool _2428;
  float _2429;
  float4 _2432;
  float _2437;
  float _2439;
  float _2441;
  float _2442;
  float _2443;
  float _2444;
  float _2454;
  float _2500;
  float _2501;
  float _2502;
  float _2518;
  float _2519;
  float _2520;
  float _2525;
  float _2541;
  float _2569;
  float _2570;
  float _2571;
  float _2579;
  float _2580;
  float _2581;
  float _2589;
  float _2595;
  float _2605;
  float _2606;
  float _2607;
  float _2608;
  bool _2617;
  bool _2627;
  half _2630;
  uint _2653;
  int _2655;
  float4 _2662;
  float _2663;
  float _2664;
  float _2673;
  float _2674;
  float _2678;
  float _2681;
  float _2693;
  float _2694;
  float _2696;
  float _2697;
  float _2698;
  float _2700;
  float _2701;
  float _2702;
  float _2704;
  float _2705;
  float _2706;
  float _2708;
  float _2709;
  float _2710;
  float _2712;
  float _2716;
  float _2720;
  float _2722;
  float _2730;
  float _2731;
  float _2732;
  float _2733;
  float _2734;
  float _2735;
  float _2736;
  float _2743;
  int _2745;
  bool _2748;
  float _2750;
  float _2751;
  float _2752;
  float _2753;
  float _2754;
  float _2756;
  float _2759;
  float _2785;
  float _2796;
  float _2802;
  float _2819;
  float _2823;
  float _2827;
  float _2842;
  float _2843;
  float _2856;
  float _2857;
  float _2858;
  float _2859;
  float _2876;
  float _2877;
  float _2878;
  float _2879;
  float _2899;
  float _2915;
  float _2917;
  float _2933;
  float _2950;
  float _2951;
  bool _2953;
  float _2971;
  float _2985;
  float _2993;
  bool _2995;
  float _3002;
  float _3003;
  float _3006;
  float _3007;
  int _3010;
  int _3011;
  float _3012;
  float _3013;
  float _3014;
  float _3015;
  float _3016;
  float _3017;
  float _3018;
  float _3019;
  float _3020;
  float _3021;
  float _3024;
  float _3027;
  int4 _3043;
  int _3050;
  float _3079;
  float _3080;
  float _3081;
  float _3082;
  uint _3113;
  half4 _3115;
  float _3121;
  uint _3122;
  half4 _3123;
  float _3129;
  half4 _3130;
  float _3136;
  half4 _3137;
  float _3143;
  float _3212;
  float _3214;
  float _3216;
  float _3218;
  float _3219;
  float _3228;
  float _3235;
  float _3236;
  float _3238;
  float _3245;
  float _3283;
  float _3285;
  float _3288;
  float _3289;
  float _3290;
  float _3291;
  float _3304;
  float _3314;
  float _3315;
  float _3316;
  float _3328;
  float _3333;
  bool _3334;
  int _3336;
  float _3343;
  float _3355;
  bool _3356;
  float _3357;
  float _3358;
  float _3359;
  float _3360;
  float _3370;
  float _3371;
  float _3372;
  bool _3374;
  float _3375;
  float _3376;
  float _3377;
  float2 _3392;
  float2 _3398;
  float _3405;
  float _3406;
  float _3408;
  float _3416;
  float _3418;
  float _3425;
  float _3428;
  float _3429;
  float _3431;
  float _3436;
  float _3437;
  float _3438;
  float _3439;
  float _3440;
  float _3441;
  float4 _3446;
  float _3450;
  float _3451;
  float _3452;
  float _3454;
  float _3458;
  float _3459;
  float _3460;
  float _3462;
  float2 _3475;
  float _3482;
  float _3495;
  float2 _3500;
  float2 _3505;
  float _3509;
  float _3511;
  float _3528;
  float _3532;
  float _3533;
  float _3534;
  float _3541;
  float2 _3565;
  float _3582;
  float _3584;
  float _3586;
  float _3588;
  float _3589;
  float _3590;
  float _3591;
  float _3612;
  float _3614;
  float _3615;
  float _3616;
  float4 _3622;
  int _3646;
  bool _3652;
  int _3655;
  int _3656;
  float _3662;
  float _3663;
  float4 _3674;
  float _3685;
  float _3687;
  float _3690;
  float _3693;
  float _3706;
  float _3707;
  float _3708;
  float _3713;
  int _3715;
  float _3718;
  float _3729;
  float _3747;
  float _3759;
  bool _3760;
  float _3763;
  float _3811;
  float _3812;
  float _3813;
  float _3818;
  float _3821;
  float _3828;
  float _3829;
  half4 _3874;
  float _3879;
  float _3880;
  float _3881;
  uint _3885;
  float _3901;
  float _3902;
  float _3903;
  float _3905;
  float _3917;
  bool _3918;
  float _3921;
  float _3924;
  float _3925;
  float _3927;
  float _3928;
  float _3935;
  float _3939;
  float _3941;
  float _3945;
  float _3947;
  float _3948;
  float _3951;
  float _3958;
  float _3963;
  float _3965;
  float _3973;
  float _3975;
  float _3979;
  float _3981;
  float _3982;
  float _3985;
  float _3992;
  float _3997;
  float _3999;
  float _4005;
  float _4006;
  float _4007;
  float _4008;
  float _4016;
  float _4018;
  float _4019;
  float _4020;
  float _4021;
  float _4022;
  float _4023;
  float _4024;
  float _4030;
  float _4035;
  float _4037;
  float _4041;
  float _4049;
  float _4056;
  float2 _4084;
  int _4088;
  float _4101;
  float _4102;
  float _4106;
  float _4108;
  float _4124;
  float _4125;
  float _4126;
  float _4142;
  float _4144;
  float _4150;
  float _4158;
  float _4162;
  float _4165;
  float _4171;
  float _4190;
  float _4191;
  float _4199;
  float _4201;
  float _4208;
  float _4209;
  float _4210;
  float _4211;
  float _4227;
  float _4228;
  float _4229;
  float _4231;
  float _4233;
  float _4234;
  float _4235;
  float _4236;
  float _4244;
  float _4245;
  bool _4248;
  bool _4251;
  bool _4259;
  float _4272;
  float _4273;
  float _4274;
  uint16_t _4276;
  bool _4296;
  float _4300;
  float _4301;
  float _4302;
  float _4303;
  float _4305;
  float _4306;
  float _4314;
  float _4319;
  float _4320;
  float _4321;
  float _4323;
  float _4324;
  float _4325;
  float _4326;
  bool _4327;
  float _4331;
  float _4347;
  float _4357;
  float _4358;
  float _4359;
  float _4360;
  int _4361;
  bool _4362;
  bool _4365;
  float _4368;
  float _4379;
  float _4388;
  float _4389;
  bool _4391;
  float _4393;
  float _4394;
  float _4395;
  float _4420;
  float _4423;
  float _4426;
  float _4427;
  float _4429;
  float _4430;
  float _4435;
  float _4436;
  float _4437;
  float _4438;
  float _4439;
  float _4440;
  float _4442;
  float _4443;
  float _4444;
  float _4445;
  float _4446;
  float _4447;
  float _4449;
  float _4451;
  float _4452;
  float _4454;
  bool _4455;
  bool _4456;
  bool _4457;
  float _4459;
  float _4461;
  int _4465;
  int _4469;
  float _4488;
  float _4492;
  float4 _4497;
  float _4504;
  float _4505;
  float _4506;
  float _4507;
  float _4518;
  float _4519;
  float _4525;
  float _4529;
  float _4530;
  float _4531;
  float _4535;
  float _4536;
  float _4537;
  float _4544;
  float _4548;
  float _4553;
  float _4555;
  float _4557;
  int _4559;
  float _4564;
  float _4566;
  float _4567;
  float _4569;
  float _4570;
  float _4571;
  float _4572;
  float _4573;
  float _4577;
  float _4578;
  float _4579;
  float _4580;
  float _4582;
  float _4588;
  float _4594;
  float _4595;
  float _4601;
  float _4604;
  float _4620;
  float _4629;
  float _4634;
  float _4640;
  float _4641;
  float _4645;
  float _4646;
  float _4651;
  float _4663;
  float _4667;
  float _4677;
  float _4678;
  float _4682;
  float _4684;
  float _4685;
  float _4701;
  float _4708;
  float _4718;
  float _4729;
  float _4734;
  float _4753;
  float _4755;
  float _4757;
  float _4759;
  float _4766;
  float _4767;
  float _4768;
  float _4778;
  float _4779;
  float _4780;
  bool _4792;
  bool _4793;
  bool _4794;
  float _4801;
  float _4809;
  float _4815;
  float _4816;
  float _4817;
  float _4818;
  float _4819;
  float _4820;
  float _4821;
  float _4828;
  float _4841;
  float _4844;
  float _4845;
  float _4847;
  float _4850;
  float _4851;
  float _4852;
  float _4856;
  float _4857;
  float _4858;
  float _4859;
  float _4860;
  float _4861;
  float _4873;
  float _4877;
  float _4881;
  float _4882;
  float _4883;
  float _4884;
  float _4896;
  float _4900;
  float _4916;
  float _4921;
  float _4922;
  float _4932;
  float _4957;
  float _4973;
  float _4974;
  float _4975;
  float _4976;
  float _4979;
  float _4980;
  float _4981;
  float _4986;
  float _4987;
  float _5014;
  float _5017;
  float _5018;
  float _5020;
  float _5023;
  float _5024;
  float _5028;
  float _5029;
  float _5030;
  float _5032;
  float _5033;
  float _5045;
  float _5049;
  float _5070;
  float _5082;
  float _5086;
  float _5093;
  float _5110;
  float _5111;
  float _5120;
  float _5144;
  float _5148;
  float _5149;
  float _5150;
  float _5151;
  float _5152;
  float _5153;
  float _5155;
  float _5156;
  float _5157;
  float _5158;
  float _5159;
  float _5160;
  float _5161;
  float _5163;
  float _5165;
  float _5167;
  float _5178;
  float _5181;
  float _5236;
  float _5237;
  float _5238;
  float _5260;
  float _5274;
  float _5286;
  float _5290;
  float _5291;
  float _5293;
  float _5298;
  float _5306;
  float _5312;
  float _5314;
  float _5319;
  float _5334;
  float _5344;
  float _5347;
  float _5349;
  float _5365;
  float _5366;
  float _5367;
  float _5373;
  float2 _5382;
  float2 _5385;
  float2 _5388;
  float _5397;
  float _5398;
  float _5399;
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
  float _5424;
  float _5425;
  float _5426;
  float _5427;
  float _5428;
  float _5429;
  float _5437;
  float _5438;
  float _5439;
  float _5440;
  float _5442;
  float _5443;
  float _5444;
  float _5445;
  float _5446;
  float _5447;
  float _5451;
  float _5452;
  float _5462;
  float _5485;
  float _5489;
  float _5493;
  float _5511;
  float _5518;
  float _5519;
  float _5520;
  float _5524;
  float _5531;
  float _5538;
  float _5546;
  float _5567;
  float _5599;
  float _5609;
  float _5633;
  float _5634;
  float _5635;
  float _5637;
  float _5639;
  float _5641;
  float _5662;
  float _5664;
  float _5671;
  float _5674;
  float _5675;
  float _5677;
  float4 _5685;
  float _5689;
  float _5690;
  float _5691;
  float _5693;
  float _5697;
  float _5698;
  float _5699;
  float _5701;
  float _5702;
  float _5703;
  float _5704;
  float _5716;
  float _5717;
  float _5720;
  float _5721;
  float _5735;
  float _5737;
  float _5739;
  float _5740;
  float _5742;
  float _5758;
  float _5765;
  float _5770;
  float _5799;
  float _5800;
  float _5801;
  int _5803;
  uint _5804;
  bool _5819;
  float _5826;
  float _5838;
  float _5858;
  float _5860;
  float _5864;
  float _5867;
  float _5868;
  float _5870;
  float _5871;
  float _5881;
  float _5884;
  float _5885;
  float _5889;
  float _5896;
  float _5897;
  float _5898;
  float _5899;
  float _5900;
  float _5917;
  float _5918;
  float _5919;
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
  float _5954;
  float _5955;
  float _5956;
  float _5957;
  float _5970;
  float _5971;
  float _5972;
  float _5973;
  float _5974;
  float _5975;
  float _5976;
  float _5978;
  float _5983;
  float _5985;
  float _5988;
  float _5991;
  float _6002;
  float _6003;
  float _6009;
  float _6020;
  float _6047;
  float _6051;
  float _6053;
  float _6054;
  float _6057;
  float _6065;
  float _6069;
  float _6071;
  float _6075;
  float _6088;
  float _6092;
  float _6093;
  float _6094;
  float _6096;
  float _6097;
  half _6104;
  half _6105;
  half _6106;
  int _6107;
  float _6125;
  float _6126;
  float _6127;
  float _6128;
  float _6134;
  float _6141;
  float _6142;
  float _6143;
  float _6144;
  float _6145;
  float _6146;
  float2 _6158;
  float _6167;
  float _6168;
  float _6169;
  float _6171;
  float _6178;
  float _6179;
  float _6180;
  float _6197;
  float _6198;
  float _6199;
  float _6200;
  float _6211;
  half _6221;
  half _6222;
  half _6223;
  float _6232;
  float _6233;
  float _6241;
  float _6262;
  float _6280;
  float _6281;
  float _6282;
  float _6286;
  float _6287;
  float _6288;
  float _6317;
  float _6318;
  float _6319;
  float _6320;
  float _6333;
  float _6334;
  float _6335;
  float _6353;
  float _6354;
  float _6355;
  float _6357;
  float _6358;
  float _6359;
  float _6360;
  float _6361;
  float _6362;
  float _6366;
  float _6367;
  float _6368;
  float _6372;
  float _6373;
  float _6374;
  float _6389;
  bool _6411;
  int _6436;
  float _6456;
  float _6460;
  float _6474;
  float _6475;
  float _6476;
  float _6481;
  float _6482;
  float _6483;
  float _6492;
  float _6496;
  float _6499;
  float _6500;
  float _6504;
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
    _284 = _283 * _279;
    _285 = _283 * _280;
    _286 = _283 * _281;
    _290 = saturate((half)(_160 * _160));  // [sem: expr_sat]
    _291 = saturate((half)(_164 * _164));  // [sem: expr_sat]
    _292 = saturate((half)(_169 * _169));  // [sem: expr_sat]
    // [sem: expr_sat]
    _308 = saturate((half)(((half)(((half)(_291 * 0.3395996h)) + ((half)(_290 * 0.61328125h)))) + ((half)(_292 * 0.04736328h))));
    // [sem: expr_sat]
    _309 = saturate((half)(((half)(((half)(_291 * 0.9165039h)) + ((half)(_290 * 0.07019043h)))) + ((half)(_292 * 0.013450623h))));
    // [sem: expr_sat]
    _310 = saturate((half)(((half)(((half)(_291 * 0.109558105h)) + ((half)(_290 * 0.020614624h)))) + ((half)(_292 * 0.8696289h))));
    bool __defer_276_509 = false;
    if ((uint)((int)(_118) + (int)(-65)) < (uint)2) {
      _510 = _173;
      _511 = _205;
      _512 = _206;
      _513 = _207;
      __defer_276_509 = true;
    } else {
      _315 = (_118 == 29);
      _317 = select(or((_118 == 24), _315), 0.0f, _173);
      if (_315) {
        _320 = _frameNumber.x;
        _323 = _bufferSizeAndInvSize.x;
        _335 = (uint)((uint)((_323 * ((float)((int)(_102)))) + ((float)((int)(_100))))) + (uint)((uint)((((int)((uint)((uint)((uint)(_320)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_320)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_320)) >> 5) + (int)(-939442524))));
        _343 = (uint)((uint)((((int)((uint)((uint)((uint)(_335)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_335)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_335)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_320));
        _351 = (uint)((uint)((((int)((uint)((uint)((uint)(_343)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_343)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_343)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_335));
        _359 = (uint)((uint)((((int)((uint)((uint)((uint)(_351)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_351)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_351)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_343));
        _367 = (uint)((uint)((((int)((uint)((uint)((uint)(_359)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_359)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_359)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_351));
        _375 = (uint)((uint)((((int)((uint)((uint)((uint)(_367)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_367)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_367)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_359));
        _383 = (uint)((uint)((((int)((uint)((uint)((uint)(_375)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_375)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_375)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_367));
        _391 = (uint)((uint)((((int)((uint)((uint)((uint)(_383)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_383)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_383)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_375));
        _399 = (uint)((uint)((((int)((uint)((uint)((uint)(_391)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_391)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_391)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_383));
        _407 = (uint)((uint)((((int)((uint)((uint)((uint)(_399)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_399)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_399)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_391));
        _415 = (uint)((uint)((((int)((uint)((uint)((uint)(_407)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_407)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_407)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_399));
        _423 = (uint)((uint)((((int)((uint)((uint)((uint)(_415)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_415)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_415)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_407));
        _431 = (uint)((uint)((((int)((uint)((uint)((uint)(_423)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_423)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_423)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_415));
        _439 = (uint)((uint)((((int)((uint)((uint)((uint)(_431)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_431)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_431)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_423));
        _447 = (uint)((uint)((((int)((uint)((uint)((uint)(_439)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_439)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_439)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_431));
        _455 = (uint)((uint)((((int)((uint)((uint)((uint)(_447)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_447)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_447)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_439));
        if ((_447 & 16777215) == 0) {
          _468 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_455)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_455)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_455)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_447))));
        } else {
          _468 = _447;
        }
        _479 = _bufferSizeAndInvSize.y;
        _497 = (int)(min(max(((((saturate(1.0f - (_122 * 0.015625f)) * 4.0f) * ((((float)((uint)((uint)(((int)((uint)((uint)(_468)) * (uint)(48271))) & 16777215)))) * 1.1920929e-07f) + -1.0f)) + ((float)((int)((int)((uint)((uint)(max((int)(1), (int)(_100)))) + (uint)(-1)))))) * 0.5f), 0.0f), ((_323 * 0.5f) + -2.0f)));
        _498 = (int)(min(max((((float)((int)((int)((uint)((uint)(max((int)(1), (int)(_102)))) + (uint)(-1))))) * 0.5f), 0.0f), ((_479 * 0.5f) + -2.0f)));
        _503 = _bufferSizeAndInvSize.z;
        _504 = _bufferSizeAndInvSize.w;
        _521 = _317;
        _522 = _284;
        _523 = _285;
        _524 = _286;
        _525 = _497;
        _526 = _498;
        _527 = ((_503 * 2.0f) * (((float)((int)(_497))) + 0.5f));
        _528 = ((_504 * 2.0f) * (((float)((int)(_498))) + 0.5f));
      } else {
        _510 = _317;
        _511 = _284;
        _512 = _285;
        _513 = _286;
        __defer_276_509 = true;
      }
    }
    if (__defer_276_509) {
      _521 = _510;
      _522 = _511;
      _523 = _512;
      _524 = _513;
      _525 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_100)))) + (uint)(-1))) >> 1);
      _526 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_102)))) + (uint)(-1))) >> 1);
      _527 = _110;
      _528 = _111;
    }
    _531 = __3__36__0__0__g_normalDepthHalf.GatherGreen(__3__40__0__0__g_samplerPoint, float2(_527, _528));  // [sem: _3__36__0__0__g_normalDepthHalf_gather]
    _536 = (uint)((uint)(_531.w)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _540 = (uint)((uint)(_531.z)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _544 = (uint)((uint)(_531.x)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _548 = (uint)((uint)(_531.y)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _553 = _nearFarProj.x;
    _558 = _553 / max(1e-07f, (((float)((uint)((uint)(_531.w & 16777215)))) * 5.960465e-08f));
    _559 = _553 / max(1e-07f, (((float)((uint)((uint)(_531.z & 16777215)))) * 5.960465e-08f));
    _560 = _553 / max(1e-07f, (((float)((uint)((uint)(_531.x & 16777215)))) * 5.960465e-08f));
    _561 = _553 / max(1e-07f, (((float)((uint)((uint)(_531.y & 16777215)))) * 5.960465e-08f));
    _574 = _temporalReprojectionParams.y;
    _575 = (max(0.0f, (_122 + -1.0f)) * 0.05f) * _574;
    _580 = max(0.0f, (abs(_122 - _558) - _575));
    _581 = max(0.0f, (abs(_122 - _559) - _575));
    _582 = max(0.0f, (abs(_122 - _560) - _575));
    _583 = max(0.0f, (abs(_122 - _561) - _575));
    _584 = _580 * _580;
    _585 = _581 * _581;
    _586 = _582 * _582;
    _587 = _583 * _583;
    _588 = _536 & 127;
    _589 = _540 & 127;
    _590 = _544 & 127;
    _591 = _548 & 127;
    bool __defer_520_636 = false;
    if ((uint)_118 > (uint)11) {
      if (!or((_118 == 40), or(((uint)_118 < (uint)21), (_118 == 107)))) {
        __defer_520_636 = true;
      } else {
        _639 = true;
        _640 = true;
      }
    } else {
      if (!(_208 == 6)) {
        __defer_520_636 = true;
      } else {
        _639 = true;
        _640 = true;
      }
    }
    if (__defer_520_636) {
      _639 = false;
      _640 = (_118 == 29);
    }
    _642 = _122 * _122;
    _647 = (_642 * 0.2f) + 1.0f;
    _649 = select(_640, -7.213475f, -72.13475f) * (1.0f / ((select(_640, 0.05f, 0.01f) * _642) + 1.0f));
    _676 = or((_208 == 66), (_118 == 52));
    _705 = __3__36__0__0__g_normalDepthHalf.GatherRed(__3__40__0__0__g_samplerPoint, float2(_527, _528));  // [sem: _3__36__0__0__g_normalDepthHalf_gather]
    _724 = min(1.0f, ((((float)((uint)((uint)(_705.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _725 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_705.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _726 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_705.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _728 = rsqrt(dot(float3(_724, _725, _726), float3(_724, _725, _726)));  // [sem: invLength]
    _732 = float(_522);
    _733 = float(_523);
    _734 = float(_524);
    _750 = min(1.0f, ((((float)((uint)((uint)(_705.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _751 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_705.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _752 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_705.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _754 = rsqrt(dot(float3(_750, _751, _752), float3(_750, _751, _752)));  // [sem: invLength]
    _773 = min(1.0f, ((((float)((uint)((uint)(_705.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _774 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_705.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _775 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_705.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _777 = rsqrt(dot(float3(_773, _774, _775), float3(_773, _774, _775)));  // [sem: invLength]
    _796 = min(1.0f, ((((float)((uint)((uint)(_705.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _797 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_705.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _798 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_705.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _800 = rsqrt(dot(float3(_796, _797, _798), float3(_796, _797, _798)));  // [sem: invLength]
    _805 = (_118 == 29);
    _806 = select(_805, 8192.0f, 256.0f);
    _819 = exp2(log2(saturate(dot(float3(_732, _733, _734), float3((_728 * _724), (_728 * _725), (_728 * _726))))) * _806);
    _820 = exp2(log2(saturate(dot(float3(_732, _733, _734), float3((_754 * _750), (_754 * _751), (_754 * _752))))) * _806);
    _821 = exp2(log2(saturate(dot(float3(_732, _733, _734), float3((_777 * _773), (_777 * _774), (_777 * _775))))) * _806);
    _822 = exp2(log2(saturate(dot(float3(_732, _733, _734), float3((_800 * _796), (_800 * _797), (_800 * _798))))) * _806);
    _827 = 1.0f / max(1e-06f, (((_820 + _819) + _821) + _822));
    _830 = ((select(or((_558 > 1e+06f), (_584 > _647)), 0.0f, exp2(_649 * _584)) * ((float)((bool)(!(_676 ^ or(((_536 & 126) == 66), (_588 == 52))))))) * _819) * _827;
    _833 = ((select(or((_559 > 1e+06f), (_585 > _647)), 0.0f, exp2(_649 * _585)) * ((float)((bool)(!(_676 ^ or(((_540 & 126) == 66), (_589 == 52))))))) * _820) * _827;
    _836 = ((select(or((_560 > 1e+06f), (_586 > _647)), 0.0f, exp2(_649 * _586)) * ((float)((bool)(!(_676 ^ or(((_544 & 126) == 66), (_590 == 52))))))) * _821) * _827;
    _839 = ((select(or((_561 > 1e+06f), (_587 > _647)), 0.0f, exp2(_649 * _587)) * ((float)((bool)(!(_676 ^ or(((_548 & 126) == 66), (_591 == 52))))))) * _822) * _827;
    if (_805) {
      _870 = abs(((((float)((int)(_100))) * 0.5f) + -0.25f) - ((float)((int)(_525))));
      _871 = abs(((((float)((int)(_102))) * 0.5f) + -0.25f) - ((float)((int)(_526))));
    } else {
      _859 = _frameNumber.x;
      _870 = (((float)((uint)((uint)((uint)((uint)(_100)) - (uint)((uint)((uint)(_525)) << 1)) - (uint)((uint)(_859 & 1))))) * 0.5f);
      _871 = (((float)((uint)((uint)((uint)((uint)(_102)) - (uint)((uint)((uint)(_526)) << 1)) - (uint)((uint)(((uint)((uint)(_859)) >> 1) & 1))))) * 0.5f);
    }
    _872 = saturate(_870);  // [sem: _870_sat]
    _873 = saturate(_871);  // [sem: _871_sat]
    _874 = 1.0f - _872;
    _875 = 1.0f - _873;
    _876 = _875 * _874;
    _877 = _875 * _872;
    _878 = _874 * _873;
    _879 = _873 * _872;
    _888 = and((_118 != 29), and((_839 == 0.0f), and((_836 == 0.0f), and((_830 == 0.0f), (_833 == 0.0f)))));
    _905 = saturate(_876 * select(_888, ((float)((bool)(_558 < 1e+06f))), _830));  // [sem: expr_sat]
    _906 = saturate(_877 * select(_888, ((float)((bool)(_559 < 1e+06f))), _833));  // [sem: expr_sat]
    _907 = saturate(_878 * select(_888, ((float)((bool)(_560 < 1e+06f))), _836));  // [sem: expr_sat]
    _908 = saturate(_879 * select(_888, ((float)((bool)(_561 < 1e+06f))), _839));  // [sem: expr_sat]
    _909 = dot(float4(_905, _906, _907, _908), float4(1.0f, 1.0f, 1.0f, 1.0f));
    _910 = max(0.0f, _909);
    _915 = saturate(_905 / _910);  // [sem: expr_sat]
    _916 = saturate(_906 / _910);  // [sem: expr_sat]
    _917 = saturate(_907 / _910);  // [sem: expr_sat]
    _918 = saturate(_908 / _910);  // [sem: expr_sat]
    _922 = (float)((bool)(and(or(or(or((_591 == 40), or((_591 == 6), or((_591 == 107), ((uint)((int)(_591) + (int)(-12)) < (uint)9)))), or(or((_590 == 40), or((_590 == 6), or((_590 == 107), ((uint)((int)(_590) + (int)(-12)) < (uint)9)))), or(or((_588 == 40), or((_588 == 6), or((_588 == 107), ((uint)((int)(_588) + (int)(-12)) < (uint)9)))), or((_589 == 40), or((_589 == 6), or((_589 == 107), ((uint)((int)(_589) + (int)(-12)) < (uint)9))))))), _639), (_909 < 0.0001f))));
    _931 = ((_876 - _915) * _922) + _915;
    _932 = ((_877 - _916) * _922) + _916;
    _933 = ((_878 - _917) * _922) + _917;
    _934 = ((_879 - _918) * _922) + _918;
    _936 = __3__36__0__0__g_diffuseResult.Load(int3(_525, _526, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _946 = (uint)((uint)(_525)) + (uint)(1);
    _947 = __3__36__0__0__g_diffuseResult.Load(int3(_946, _526, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _960 = (uint)((uint)(_526)) + (uint)(1);
    _961 = __3__36__0__0__g_diffuseResult.Load(int3(_525, _960, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _974 = __3__36__0__0__g_diffuseResult.Load(int3(_946, _960, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _984 = (((float(_947.x) * _932) + (float(_936.x) * _931)) + (float(_961.x) * _933)) + (float(_974.x) * _934);
    _985 = (((float(_947.y) * _932) + (float(_936.y) * _931)) + (float(_961.y) * _933)) + (float(_974.y) * _934);
    _986 = (((float(_947.z) * _932) + (float(_936.z) * _931)) + (float(_961.z) * _933)) + (float(_974.z) * _934);
    _988 = __3__36__0__0__g_specularResult.Load(int3(_525, _526, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _995 = __3__36__0__0__g_specularResult.Load(int3(_946, _526, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _1005 = __3__36__0__0__g_specularResult.Load(int3(_525, _960, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _1015 = __3__36__0__0__g_specularResult.Load(int3(_946, _960, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _1032 = or(((uint)((int)(_118) + (int)(-27)) < (uint)2), or((_118 == 26), or(((uint)((int)(_118) + (int)(-105)) < (uint)2), _187)));
    _1034 = (_110 * 2.0f) + -1.0f;
    _1036 = 1.0f - (_111 * 2.0f);
    _1038 = _invViewProjRelative[0].x;
    _1039 = _invViewProjRelative[1].x;
    _1040 = _invViewProjRelative[2].x;
    _1041 = _invViewProjRelative[3].x;
    _1043 = _invViewProjRelative[0].y;
    _1044 = _invViewProjRelative[1].y;
    _1045 = _invViewProjRelative[2].y;
    _1046 = _invViewProjRelative[3].y;
    _1048 = _invViewProjRelative[0].z;
    _1049 = _invViewProjRelative[1].z;
    _1050 = _invViewProjRelative[2].z;
    _1051 = _invViewProjRelative[3].z;
    _1053 = _invViewProjRelative[0].w;
    _1054 = _invViewProjRelative[1].w;
    _1055 = _invViewProjRelative[2].w;
    _1056 = _invViewProjRelative[3].w;
    _1072 = mad(_1051, _121, mad(_1046, _1036, (_1041 * _1034))) + _1056;
    _1073 = (mad(_1048, _121, mad(_1043, _1036, (_1038 * _1034))) + _1053) / _1072;
    _1074 = (mad(_1049, _121, mad(_1044, _1036, (_1039 * _1034))) + _1054) / _1072;
    _1075 = (mad(_1050, _121, mad(_1045, _1036, (_1040 * _1034))) + _1055) / _1072;
    _1077 = rsqrt(dot(float3(_1073, _1074, _1075), float3(_1073, _1074, _1075)));  // [sem: invLength]
    _1078 = _1077 * _1073;
    _1079 = _1077 * _1074;
    _1080 = _1077 * _1075;
    _1081 = (_118 == 33);
    _1083 = (_118 == 53);
    _1087 = (_118 == 54);
    if (or(or(_1087, or((_208 == 64), or(_1083, or(_1081, _676)))), or((_118 == 55), _1032))) {
      _1094 = __3__36__0__0__g_character.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_character_load]
      _1100 = _1094.x;  // [sem: _3__36__0__0__g_character_load_derived]
      _1101 = _1094.y;  // [sem: _3__36__0__0__g_character_load_derived]
      _1102 = _1094.z;  // [sem: _3__36__0__0__g_character_load_derived]
      _1103 = _1094.w;  // [sem: _3__36__0__0__g_character_load_derived]
    } else {
      _1100 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _1101 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _1102 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _1103 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
    }
    bool __defer_1099_1119 = false;
    if (!_1081) {
      if (_1083) {
        if ((((int)((uint)((_1102 * 255.0f) + 0.5f))) & 224) == 0) {
          _1146 = 51;
          _1147 = _521;
          _1148 = 0.0f;
          _1149 = 0.0f;
          _1150 = 0.0f;
          _1151 = 0.0f;
        } else {
          __defer_1099_1119 = true;
        }
      } else {
        if (_1087) {
          if ((((int)((uint)((_1102 * 255.0f) + 0.5f))) & 127) == 0) {
            _1146 = 51;
            _1147 = _521;
            _1148 = 0.0f;
            _1149 = 0.0f;
            _1150 = 0.0f;
            _1151 = 0.0f;
          } else {
            _1146 = 54;
            _1147 = _521;
            _1148 = 0.0f;
            _1149 = 0.0f;
            _1150 = 0.0f;
            _1151 = 0.0f;
          }
        } else {
          _1146 = _118;
          _1147 = _521;
          _1148 = 0.0f;
          _1149 = 0.0f;
          _1150 = 0.0f;
          _1151 = 0.0f;
        }
      }
    } else {
      __defer_1099_1119 = true;
    }
    if (__defer_1099_1119) {
      _1122 = (uint)((_1102 * 255.0f) + 0.5f);
      _1124 = ((uint)((uint)(_1122)) >> 5) & 7;
      if (!(_1124 == 0)) {
        _1131 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_1124) + (int)(1)))];
        _1132 = _1131.x;
        _1133 = _1131.y;
        _1137 = min((1.0f - _1133), _1132);
        _1138 = (((float)((uint)((uint)(_1122 & 31)))) * 0.032258064f);
        _1139 = _1133;
        _1140 = _1132;
      } else {
        _1137 = 0.0f;
        _1138 = 0.0f;
        _1139 = 0.0f;
        _1140 = 0.0f;
      }
      _1142 = _effectiveMetallicForVelvet;
      _1146 = _118;
      _1147 = (half)(half(_1142 * _1140));
      _1148 = _1137;
      _1149 = _1138;
      _1150 = _1139;
      _1151 = _1140;
    }
    _1153 = ((_1146 & 126) == 66);
    _1154 = (_1146 == 52);
    _1155 = or(_1154, _1153);
    bool __defer_1145_1221 = false;
    bool __defer_1145_1215 = false;
    bool __defer_1145_1188 = false;
    bool __defer_1145_1178 = false;
    if (_1155) {
      _1158 = _frameNumber.x;
      _1161 = (float)((uint)((uint)(((int)((uint)((uint)(_1158)) * (uint)(73))) & 127)));
      _1164 = float(_1147);
      bool __defer_1156_1177 = false;
      if (or(_1154, (_1146 == 67))) {
        if (!(_1164 > (frac(frac(dot(float2(((_1161 * 32.665f) + _103), ((_1161 * 11.815f) + _104)), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 0.2f))) {
          if (_1154) {
            _1189 = 1.0f;
            __defer_1145_1188 = true;
          } else {
            __defer_1156_1177 = true;
          }
        } else {
          _1645 = _1164;
          _1646 = 0.0h;
          _1647 = _732;
          _1648 = _733;
          _1649 = _734;
          _1650 = 51;
          _1651 = _984;
          _1652 = _985;
          _1653 = _986;
          _1654 = 0.0f;
          _1655 = 0.0f;
          _1656 = 0.0f;
        }
      } else {
        __defer_1156_1177 = true;
      }
      if (__defer_1156_1177) {
        if (_1153) {
          _1216 = _1164;
          _1217 = 0.0h;
          _1218 = ((_1100 * 2.0f) + -1.0f);
          _1219 = ((_1101 * 2.0f) + -1.0f);
          _1220 = ((_1102 * 2.0f) + -1.0f);
          __defer_1145_1215 = true;
        } else {
          _1179 = _1164;
          _1180 = 0.0h;
          __defer_1145_1178 = true;
        }
      }
    } else {
      _1179 = 0.0f;
      _1180 = _1147;
      __defer_1145_1178 = true;
    }
    if (__defer_1145_1178) {
      if (_1154) {
        _1189 = _1179;
        __defer_1145_1188 = true;
      } else {
        _1216 = _1179;
        _1217 = _1180;
        _1218 = _732;
        _1219 = _733;
        _1220 = _734;
        __defer_1145_1215 = true;
      }
    }
    if (__defer_1145_1188) {
      _1192 = (_1100 * 2.0f) + -1.0f;
      _1193 = (_1101 * 2.0f) + -1.0f;
      _1195 = 1.0f - abs(_1192);
      _1196 = abs(_1193);
      _1197 = _1195 - _1196;
      if (!(_1197 >= 0.0f)) {
        _1208 = ((1.0f - _1196) * select((_1192 >= 0.0f), 1.0f, -1.0f));
        _1209 = (_1195 * select((_1193 >= 0.0f), 1.0f, -1.0f));
      } else {
        _1208 = _1192;
        _1209 = _1193;
      }
      _1211 = rsqrt(dot(float3(_1208, _1209, _1197), float3(_1208, _1209, _1197)));  // [sem: invLength]
      _1222 = _1189;
      _1223 = 0.0h;
      _1224 = (_1211 * _1208);
      _1225 = (_1211 * _1209);
      _1226 = (_1211 * _1197);
      __defer_1145_1221 = true;
    }
    if (__defer_1145_1215) {
      if (_1155) {
        _1222 = _1216;
        _1223 = _1217;
        _1224 = _1218;
        _1225 = _1219;
        _1226 = _1220;
        __defer_1145_1221 = true;
      } else {
        _1645 = _1216;
        _1646 = _1217;
        _1647 = _1218;
        _1648 = _1219;
        _1649 = _1220;
        _1650 = _1146;
        _1651 = _984;
        _1652 = _985;
        _1653 = _986;
        _1654 = 0.0f;
        _1655 = 0.0f;
        _1656 = 0.0f;
      }
    }
    if (__defer_1145_1221) {
      _1228 = _renderParams.z;
      if (!(_1228 > 0.0f)) {
        _1232 = _renderParams2.y;
        if (!(_1232 > 0.0f)) {
          _1238 = (half)(saturate((half)(_278 + 0.15002441h)));
        } else {
          _1238 = _278;
        }
      } else {
        _1238 = _278;
      }
      _1239 = float(_1238);
      _1240 = float(_308);
      _1241 = float(_309);
      _1242 = float(_310);
      _1243 = -0.0f - _1078;
      _1244 = -0.0f - _1079;
      _1245 = -0.0f - _1080;
      _1247 = _bevelParams.y;
      if (_1154) {
        _1251 = _globalLightParams.z;
        _1255 = _globalLightParams.w;
        _1260 = (((asfloat(_1251) * _1239) + _1247) + (asfloat(_1255) * float(_277)));
      } else {
        _1260 = _1247;
      }
      _1261 = dot(float3(_1224, _1225, _1226), float3(_1243, _1244, _1245));
      _1265 = _1243 - (_1261 * _1224);
      _1266 = _1244 - (_1261 * _1225);
      _1267 = _1245 - (_1261 * _1226);
      _1268 = dot(float3(_1265, _1266, _1267), float3(_1265, _1266, _1267));
      _1272 = rsqrt((_1268 * _1268) + 0.0001f) * _1268;
      _1278 = _debugNormal.y;
      _1280 = _1239 * _1239;
      _1282 = _variableRateShadingParams.z;
      _1284 = saturate(_1282 * _1280);  // [sem: expr_sat]
      _1285 = _variableRateShadingParams.w;
      _1287 = saturate(_1285 * _1280);  // [sem: expr_sat]
      _1288 = log2(_1240);
      _1289 = log2(_1241);
      _1290 = log2(_1242);
      _1294 = _1261 * 2.0f;
      _1295 = _1294 - _1260;
      _1306 = (1.3870968f - (_1272 * 0.516129f)) * sqrt(saturate((_1272 * 0.5f) + 0.5f));
      _1311 = 1.0f - sqrt(saturate(1.0f - (_1306 * _1306)));
      _1312 = _1311 * _1311;
      _1316 = 0.9534794f - ((_1312 * _1312) * (_1311 * 0.9534794f));
      _1317 = _1306 * 0.6451613f;
      _1321 = sqrt(1.0f - (_1317 * _1317)) * 0.5f;
      _1333 = ((_1316 * _1316) * (exp2((((_1295 * _1295) * -0.5f) / (_1284 * _1284)) * 1.442695f) / (_1284 * 2.5066283f))) * exp2(-5.741926f - (_1272 * 5.265837f));
      _1337 = _1294 - (_1278 * _1260);
      _1359 = ((exp2((((_1337 * _1337) * -0.5f) / (_1287 * _1287)) * 1.442695f) / (_1287 * 2.5066283f)) * 0.06511277f) * exp2((_1272 * 24.525816f) + -24.208424f);
      _1369 = min(0.0f, (-0.0f - ((_1333 * exp2(_1321 * _1288)) + (_1359 * exp2(log2(exp2(_1288)) * 0.8f)))));
      _1370 = min(0.0f, (-0.0f - ((_1333 * exp2(_1321 * _1289)) + (_1359 * exp2(log2(exp2(_1289)) * 0.8f)))));
      _1371 = min(0.0f, (-0.0f - ((_1333 * exp2(_1321 * _1290)) + (_1359 * exp2(log2(exp2(_1290)) * 0.8f)))));
      _1380 = saturate(abs(dot(float3(_1243, _1244, _1245), float3(_1224, _1225, _1226))));  // [sem: expr_sat]
      // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
      _1389 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1380, _1239, saturate(sqrt(exp2(_1288 * 1.5f)))), 0.0f);
      // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
      _1392 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1380, _1239, saturate(sqrt(exp2(_1289 * 1.5f)))), 0.0f);
      // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
      _1395 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1380, _1239, saturate(sqrt(exp2(_1290 * 1.5f)))), 0.0f);
      _1400 = min(0.99f, _1389.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _1401 = min(0.99f, _1392.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _1402 = min(0.99f, _1395.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _1403 = min(0.99f, _1389.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _1404 = min(0.99f, _1392.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _1405 = min(0.99f, _1395.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _1406 = _1400 * _1400;
      _1407 = _1401 * _1401;
      _1408 = _1402 * _1402;
      _1409 = _1403 * _1403;
      _1410 = _1404 * _1404;
      _1411 = _1405 * _1405;
      _1412 = _1409 * _1403;
      _1413 = _1410 * _1404;
      _1414 = _1411 * _1405;
      _1415 = 1.0f - _1406;
      _1416 = 1.0f - _1407;
      _1417 = 1.0f - _1408;
      _1427 = _1415 * _1415;
      _1428 = _1416 * _1416;
      _1429 = _1417 * _1417;
      _1430 = _1427 * _1415;
      _1431 = _1428 * _1416;
      _1432 = _1429 * _1417;
      _1440 = min(max(_1239, 0.18f), 0.6f);
      _1441 = _1440 * _1440;
      _1442 = _1441 * 0.25f;
      _1443 = _1441 * 4.0f;
      _1445 = (_1401 + _1400) + _1402;
      _1446 = _1400 / _1445;
      _1447 = _1401 / _1445;
      _1448 = _1402 / _1445;
      _1449 = dot(float3(_1441, _1442, _1443), float3(_1446, _1447, _1448));
      _1450 = _1449 * _1449;
      _1451 = asin(min(max(_1261, -1.0f), 1.0f));
      _1452 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_1446, _1447, _1448));
      _1462 = _1452 * _1452;
      _1485 = (_1404 + _1403) + _1405;
      _1489 = dot(float3(_1441, _1442, _1443), float3((_1403 / _1485), (_1404 / _1485), (_1405 / _1485)));
      _1493 = sqrt((_1489 * _1489) + (_1450 * 2.0f));
      _1511 = (_1489 * 3.0f) + (_1449 * 2.0f);
      _1518 = (((_1412 + _1403) * ((_1406 * 0.7f) + 1.0f)) * _1493) / ((_1511 * _1412) + _1403);
      _1519 = (((_1413 + _1404) * ((_1407 * 0.7f) + 1.0f)) * _1493) / ((_1511 * _1413) + _1404);
      _1520 = (((_1414 + _1405) * ((_1408 * 0.7f) + 1.0f)) * _1493) / ((_1511 * _1414) + _1405);
      _1529 = _1451 - (((_1462 * (((_1406 * 4.0f) * _1409) + (_1427 * 2.0f))) * (1.0f - ((_1409 * 2.0f) / _1427))) / _1430);
      _1536 = _1451 - (((_1462 * (((_1407 * 4.0f) * _1410) + (_1428 * 2.0f))) * (1.0f - ((_1410 * 2.0f) / _1428))) / _1431);
      _1543 = _1451 - (((_1462 * (((_1408 * 4.0f) * _1411) + (_1429 * 2.0f))) * (1.0f - ((_1411 * 2.0f) / _1429))) / _1432);
      _1571 = exp2((((_1451 * _1451) * -0.5f) / _1450) * 1.442695f) * 0.7f;
      _1572 = ((((((_1412 * _1406) / _1430) + ((_1403 * _1406) / _1415)) * 4.3982296f) * exp2((((_1529 * _1529) * -0.5f) / ((_1518 * _1518) + _1450)) * 1.442695f)) + ((((_1389.x + _1369) * 0.25f) - _1369) * 6.2831855f)) * _1571;
      _1573 = ((((((_1413 * _1407) / _1431) + ((_1404 * _1407) / _1416)) * 4.3982296f) * exp2((((_1536 * _1536) * -0.5f) / ((_1519 * _1519) + _1450)) * 1.442695f)) + ((((_1392.x + _1370) * 0.25f) - _1370) * 6.2831855f)) * _1571;
      _1574 = ((((((_1414 * _1408) / _1432) + ((_1405 * _1408) / _1417)) * 4.3982296f) * exp2((((_1543 * _1543) * -0.5f) / ((_1520 * _1520) + _1450)) * 1.442695f)) + ((((_1395.x + _1371) * 0.25f) - _1371) * 6.2831855f)) * _1571;
      if (!(_1146 == 67)) {
        _1579 = max(0.1f, _1222);
      } else {
        _1579 = 1.0f;
      }
      _1589 = max(0.01f, ((_1579 * (_1240 - _1572)) + _1572));
      _1590 = max(0.01f, ((_1579 * (_1241 - _1573)) + _1573));
      _1591 = max(0.01f, ((_1579 * (_1242 - _1574)) + _1574));
      _1593 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_525, _526, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
      _1600 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_946, _526, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
      _1610 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_525, _960, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
      _1620 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_946, _960, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
      _1634 = _exposure4.x;
      _1645 = _1222;
      _1646 = _1223;
      _1647 = _1224;
      _1648 = _1225;
      _1649 = _1226;
      _1650 = _1146;
      _1651 = (min(30000.0f, (_1634 * (((((_1600.x * _932) + (_1593.x * _931)) + (_1610.x * _933)) + (_1620.x * _934)) / _1589))) + _984);
      _1652 = (min(30000.0f, (_1634 * (((((_1600.y * _932) + (_1593.y * _931)) + (_1610.y * _933)) + (_1620.y * _934)) / _1590))) + _985);
      _1653 = (min(30000.0f, (_1634 * (((((_1600.z * _932) + (_1593.z * _931)) + (_1610.z * _933)) + (_1620.z * _934)) / _1591))) + _986);
      _1654 = _1589;
      _1655 = _1590;
      _1656 = _1591;
    }
    _1663 = -0.0f - min(0.0f, (-0.0f - _1651));
    _1664 = -0.0f - min(0.0f, (-0.0f - _1652));
    _1665 = -0.0f - min(0.0f, (-0.0f - _1653));
    _1667 = __3__36__0__0__g_sceneAO.Load(int3(_525, _526, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1674 = __3__36__0__0__g_sceneAO.Load(int3(_946, _526, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1683 = __3__36__0__0__g_sceneAO.Load(int3(_525, _960, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1692 = __3__36__0__0__g_sceneAO.Load(int3(_946, _960, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1699 = (((float(_1674.x) * _932) + (float(_1667.x) * _931)) + (float(_1683.x) * _933)) + (float(_1692.x) * _934);
    bool __defer_1644_1708 = false;
    if ((uint)_1650 > (uint)11) {
      _1706 = ((uint)_1650 < (uint)19);
      if (!((uint)_1650 < (uint)20)) {
        _1709 = _1706;
        __defer_1644_1708 = true;
      } else {
        _1712 = _1706;
        _1713 = true;
      }
    } else {
      if (!((uint)_1650 > (uint)10)) {
        _1709 = false;
        __defer_1644_1708 = true;
      } else {
        _1712 = false;
        _1713 = true;
      }
    }
    if (__defer_1644_1708) {
      _1712 = _1709;
      _1713 = (_1650 == 107);
    }
    _1718 = (_1650 == 65);
    _1719 = or(_1718, or(_1712, or((_1650 == 96), _1713)));
    _1722 = select(_1719, float(_1646), 0.0f);
    _1724 = ((uint)(_1650 & 24) > (uint)23);
    if (_1724) {
      _1726 = (_1650 == 29);
      if (_1726) {
        _1731 = float(saturate(_278));
      } else {
        _1731 = 0.0f;
      }
      _1733 = (uint)((half)(_277 * 255.0h));
      if (_186) {
        _1742 = select(((_1733 & 128) != 0), 1.0f, 0.0f);
        _1743 = (((float)((uint)((uint)(_1733 & 127)))) * 0.007874016f);
      } else {
        _1742 = 0.0f;
        _1743 = 0.0f;
      }
      _1744 = half(_1743);
      _1748 = (_1744 > 0.99902344h);
      _1753 = _1744;
      _1754 = (half)(select(or((_1650 == 24), _1726), 0.010002136f, _278));
      _1755 = (half)(select(_1748, 1.0f, _308));
      _1756 = (half)(select(_1748, 1.0f, _309));
      _1757 = (half)(select(_1748, 1.0f, _310));
      _1758 = _1742;
      _1759 = _1731;
    } else {
      _1753 = (half)(select(_1719, 0.0f, _1646));
      _1754 = _278;
      _1755 = _308;
      _1756 = _309;
      _1757 = _310;
      _1758 = 0.0f;
      _1759 = 0.0f;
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
      float3 _rndx_fcBaseColor = float3(float(_1755), float(_1756), float(_1757));
      half4 _rndx_fcShadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_100, _102, 0));
      float _rndx_fcShadowVis = saturate(dot(float3(_rndx_fcShadow.xyz), float3(0.2126f, 0.7152f, 0.0722f)));
      float3 _rndx_fcCorrected = FoliageColorCorrect(_rndx_fcBaseColor, _sunDirection.xyz, _rndx_fcShadowVis, float3(1.0f, 1.0f, 1.0f));
      float3 _rndx_fscColor = FoliageSelectiveColor(_rndx_fcCorrected);
      _1755 = half(_rndx_fscColor.x);
      _1756 = half(_rndx_fscColor.y);
      _1757 = half(_rndx_fscColor.z);
    }
    // RenoDX: <<< [Patch: FoliageColorCorrect]
    _1760 = _1650 & -2;
    _1761 = (_1760 == 66);
    _1762 = (_1650 == 52);
    _1763 = or(_1762, _1761);
    _1764 = -0.0f - _1078;
    _1765 = -0.0f - _1079;
    _1766 = -0.0f - _1080;
    _1767 = dot(float3(_1764, _1765, _1766), float3(_732, _733, _734));
    if (_1763) {
      _1771 = abs(_1767);
    } else {
      _1771 = _1767;
    }
    _1772 = saturate(_1771);  // [sem: _1771_sat]
    _1773 = _116.x & 128;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _1774 = (_1773 == 0);
    if (_1774) {
      bool __defer_1775_1791 = false;
      if ((uint)_118 > (uint)50) {
        if (!or(((_116.x & 125) == 105), ((uint)_118 < (uint)68))) {
          __defer_1775_1791 = true;
        } else {
          _1794 = true;
        }
      } else {
        if ((uint)_118 > (uint)10) {
          if ((uint)_118 < (uint)20) {
            if (_208 == 14) {
              __defer_1775_1791 = true;
            } else {
              _1794 = true;
            }
          } else {
            if (!((_116.x & 125) == 105)) {
              __defer_1775_1791 = true;
            } else {
              _1794 = true;
            }
          }
        } else {
          __defer_1775_1791 = true;
        }
      }
      if (__defer_1775_1791) {
        _1794 = (_118 == 98);
      }
    } else {
      _1794 = true;
    }
    [branch]
    if (_1724) {
      _1803 = (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(_100, _102, 0)))).x) & 16777215)))) * 5.960465e-08f);
    } else {
      _1803 = _113.x;
    }
    _1805 = _projToPrevProj[0].x;
    _1806 = _projToPrevProj[1].x;
    _1807 = _projToPrevProj[3].x;
    _1809 = _projToPrevProj[0].y;
    _1810 = _projToPrevProj[1].y;
    _1811 = _projToPrevProj[3].y;
    _1813 = _projToPrevProj[0].z;
    _1814 = _projToPrevProj[1].z;
    _1815 = _projToPrevProj[3].z;
    _1817 = _projToPrevProj[0].w;
    _1818 = _projToPrevProj[1].w;
    _1819 = _projToPrevProj[3].w;
    _1831 = mad(_1815, _1803, mad(_1811, _1036, (_1807 * _1034))) + _1819;
    if (_1794) {
      _1838 = __3__36__0__0__g_velocity.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1844 = (_1838.x * 2.0f);
      _1845 = (_1838.y * 2.0f);
    } else {
      _1844 = (((mad(_1813, _1803, mad(_1809, _1036, (_1805 * _1034))) + _1817) / _1831) - _1034);
      _1845 = (((mad(_1814, _1803, mad(_1810, _1036, (_1806 * _1034))) + _1818) / _1831) - _1036);
    }
    _1847 = _553 / max(1e-07f, _1803);
    _1850 = (_1844 * 0.5f) + _110;
    _1851 = _111 - (_1845 * 0.5f);
    _1859 = select(or(or((_1850 < 0.0f), (_1850 > 1.0f)), or((_1851 < 0.0f), (_1851 > 1.0f))), 1.0f, 0.0f);
    _1861 = _bufferSizeAndInvSize.x;
    _1862 = _bufferSizeAndInvSize.y;
    _1865 = (_1861 * _1850) + -0.5f;
    _1866 = (_1862 * _1851) + -0.5f;
    _1869 = (int)(floor(_1865));
    _1870 = (int)(floor(_1866));
    _1871 = (float)((int)(_1869));
    _1872 = (float)((int)(_1870));
    _1875 = _bufferSizeAndInvSize.z;
    _1876 = _bufferSizeAndInvSize.w;
    _1877 = (_1871 + 0.5f) * _1875;
    _1878 = (_1872 + 0.5f) * _1876;
    _1880 = __3__36__0__0__g_depthOpaquePrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1877, _1878));  // [sem: _3__36__0__0__g_depthOpaquePrev_gather]
    _1903 = mad(((uint)((uint)(_1880.w)) >> 24), 16777216, mad(((uint)((uint)(_1880.z)) >> 24), 65536, mad(((uint)((uint)(_1880.y)) >> 24), 256, ((uint)((uint)(_1880.x)) >> 24))));
    if (_1774) {
      bool __defer_1904_1922 = false;
      if ((uint)_118 > (uint)50) {
        if (!or((_118 == 98), or(((_116.x & 125) == 105), ((uint)_118 < (uint)68)))) {
          __defer_1904_1922 = true;
        } else {
          _1933 = 0.0f;
        }
      } else {
        if ((uint)_118 > (uint)10) {
          if ((uint)_118 < (uint)20) {
            if (_208 == 14) {
              __defer_1904_1922 = true;
            } else {
              _1933 = 0.0f;
            }
          } else {
            if (!((_116.x & 125) == 105)) {
              __defer_1904_1922 = true;
            } else {
              _1933 = 0.0f;
            }
          }
        } else {
          __defer_1904_1922 = true;
        }
      }
      if (__defer_1904_1922) {
        _1924 = _diffViewPosAccurate.x;
        _1925 = _diffViewPosAccurate.y;
        _1926 = _diffViewPosAccurate.z;
        _1928 = _viewDir.x;
        _1929 = _viewDir.y;
        _1930 = _viewDir.z;
        _1933 = dot(float3(_1928, _1929, _1930), float3(_1924, _1925, _1926));
      }
    } else {
      _1933 = 0.0f;
    }
    _1939 = _screenPercentage.x;
    _1940 = _screenPercentage.y;
    _1941 = _1939 * 2.0f;
    _1942 = _1941 * abs(_110 + -0.5f);
    _1943 = _1940 * 2.0f;
    _1944 = _1943 * abs(_111 + -0.5f);
    _1948 = sqrt(dot(float2(_1942, _1944), float2(_1942, _1944)) + 1.0f) * _1847;
    _1965 = _1941 * abs(_1850 + -0.5f);
    _1966 = _1943 * abs(_1851 + -0.5f);
    _1969 = sqrt(dot(float2(_1965, _1966), float2(_1965, _1966)) + 1.0f);
    _1984 = or(_639, ((uint)((int)(_1650) + (int)(-97)) < (uint)2));
    _1986 = _1847 * _1847;
    _1988 = (_1986 * select(_1984, 0.5f, 0.2f)) + 1.0f;
    _1992 = ((uint)((int)(_1650) + (int)(-51)) < (uint)17);
    if (_1992) {
      _1995 = _diffViewPosAccurate.x;
      _1996 = _diffViewPosAccurate.y;
      _1997 = _diffViewPosAccurate.z;
      _2011 = (1000.0f - (saturate((float)((bool)((sqrt(((_1995 * _1995) + (_1996 * _1996)) + (_1997 * _1997)) * 50.0f) > 1.0f))) * 875.0f));
    } else {
      _2011 = 50.0f;
    }
    _2017 = select(_1992, 0.0f, ((_574 * 0.1f) * max(0.0f, (_1847 + -1.0f))));
    _2022 = max(0.0f, (abs(_1948 - (_1969 * ((_553 / max(1e-07f, (((float)((uint)((uint)(_1880.x & 16777215)))) * 5.960465e-08f))) - _1933))) - _2017));
    _2023 = max(0.0f, (abs(_1948 - (_1969 * ((_553 / max(1e-07f, (((float)((uint)((uint)(_1880.y & 16777215)))) * 5.960465e-08f))) - _1933))) - _2017));
    _2024 = max(0.0f, (abs(_1948 - (_1969 * ((_553 / max(1e-07f, (((float)((uint)((uint)(_1880.z & 16777215)))) * 5.960465e-08f))) - _1933))) - _2017));
    _2025 = max(0.0f, (abs(_1948 - (_1969 * ((_553 / max(1e-07f, (((float)((uint)((uint)(_1880.w & 16777215)))) * 5.960465e-08f))) - _1933))) - _2017));
    _2026 = _2022 * _2022;
    _2027 = _2023 * _2023;
    _2028 = _2024 * _2024;
    _2029 = _2025 * _2025;
    _2031 = (-1.442695f / ((_1986 * 0.1f) + 1.0f)) * select(_1984, 0.2f, _2011);
    _2044 = select((_2026 > _1988), 0.0f, exp2(_2031 * _2026));
    _2045 = select((_2027 > _1988), 0.0f, exp2(_2027 * _2031));
    _2046 = select((_2028 > _1988), 0.0f, exp2(_2028 * _2031));
    _2047 = select((_2029 > _1988), 0.0f, exp2(_2029 * _2031));
    if (!_1724) {
      _2049 = _1903 & 127;
      _2050 = _1903 & 32512;
      _2051 = _1903 & 8323072;
      _2052 = _1903 & 2130706432;
      _2074 = ((uint)((int)(_2049) + (int)(-51)) < (uint)17);
      _2076 = ((uint)((uint)(_1903)) >> 8) & 127;
      _2078 = ((uint)((int)(_2076) + (int)(-51)) < (uint)17);
      _2080 = ((uint)((uint)(_1903)) >> 16) & 127;
      _2082 = ((uint)((int)(_2080) + (int)(-51)) < (uint)17);
      _2084 = ((uint)((uint)(_1903)) >> 24) & 127;
      _2086 = ((uint)((int)(_2084) + (int)(-51)) < (uint)17);
      _2099 = ((uint)((int)(_118) + (int)(-51)) < (uint)17);
      _2101 = or((_1773 != 0), _2099);
      _2110 = (_1650 == 6);
      _2132 = ((uint)((int)(_1650) + (int)(-105)) < (uint)3);
      _2190 = (_2044 * ((float)((bool)(and(or(_676, and((_2049 != 52), ((_1903 & 126) != 66))), (!or((_2101 ^ or(((_1903 & 128) != 0), _2074)), or((_2110 ^ (_2049 == 6)), or((_2099 ^ _2074), (_2132 ^ or((_2049 == 107), ((uint)((int)(_2049) + (int)(-105)) < (uint)2))))))))))));
      _2191 = (_2045 * ((float)((bool)(and(or(_676, and((_2050 != 13312), ((_1903 & 32256) != 16896))), (!or((_2101 ^ or(((_1903 & 32768) != 0), _2078)), or((_2110 ^ (_2050 == 1536)), or((_2099 ^ _2078), (_2132 ^ or(((_1903 & 32000) == 26880), (_2050 == 27136))))))))))));
      _2192 = (_2046 * ((float)((bool)(and(or(_676, and((_2051 != 3407872), ((_1903 & 8257536) != 4325376))), (!or((_2101 ^ or(((_1903 & 8388608) != 0), _2082)), or((_2110 ^ (_2051 == 393216)), or((_2099 ^ _2082), (_2132 ^ or(((_1903 & 8192000) == 6881280), (_2051 == 6946816))))))))))));
      _2193 = (_2047 * ((float)((bool)(and(or(_676, and((_2052 != 872415232), ((_1903 & 2113929216) != 1107296256))), (!or((_2101 ^ or(((int)_1903 < (int)0), _2086)), or((_2110 ^ (_2052 == 100663296)), or((_2099 ^ _2086), (_2132 ^ or(((_1903 & 2097152000) == 1761607680), (_2052 == 1778384896))))))))))));
      _2194 = ((int)(uint)((int)(or(or((_2052 == 671088640), ((uint)((int)(_2084) + (int)(-12)) < (uint)9)), or(or((_2051 == 2621440), ((uint)((int)(_2080) + (int)(-12)) < (uint)9)), or(or((_2049 == 40), ((uint)((int)(_2049) + (int)(-12)) < (uint)9)), or((_2050 == 10240), ((uint)((int)(_2076) + (int)(-12)) < (uint)9))))))));
    } else {
      _2190 = _2044;
      _2191 = _2045;
      _2192 = _2046;
      _2193 = _2047;
      _2194 = 0;
    }
    _2196 = __3__36__0__0__g_sceneNormalPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1877, _1878));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather]
    _2215 = min(1.0f, ((((float)((uint)((uint)(_2196.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2216 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2196.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2217 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2196.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2219 = rsqrt(dot(float3(_2215, _2216, _2217), float3(_2215, _2216, _2217)));  // [sem: invLength]
    _2224 = saturate(dot(float3(_732, _733, _734), float3((_2219 * _2215), (_2219 * _2216), (_2219 * _2217))));  // [sem: expr_sat]
    _2239 = min(1.0f, ((((float)((uint)((uint)(_2196.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2240 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2196.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2241 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2196.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2243 = rsqrt(dot(float3(_2239, _2240, _2241), float3(_2239, _2240, _2241)));  // [sem: invLength]
    _2248 = saturate(dot(float3(_732, _733, _734), float3((_2243 * _2239), (_2243 * _2240), (_2243 * _2241))));  // [sem: expr_sat]
    _2263 = min(1.0f, ((((float)((uint)((uint)(_2196.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2264 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2196.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2265 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2196.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2267 = rsqrt(dot(float3(_2263, _2264, _2265), float3(_2263, _2264, _2265)));  // [sem: invLength]
    _2272 = saturate(dot(float3(_732, _733, _734), float3((_2267 * _2263), (_2267 * _2264), (_2267 * _2265))));  // [sem: expr_sat]
    _2287 = min(1.0f, ((((float)((uint)((uint)(_2196.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2288 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2196.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2289 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2196.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2291 = rsqrt(dot(float3(_2287, _2288, _2289), float3(_2287, _2288, _2289)));  // [sem: invLength]
    _2296 = saturate(dot(float3(_732, _733, _734), float3((_2291 * _2287), (_2291 * _2288), (_2291 * _2289))));  // [sem: expr_sat]
    _2299 = select(or(_1762, or(_1761, _1984)), 0.01f, 1.0f);
    _2316 = _1865 - _1871;
    _2317 = _1866 - _1872;
    _2318 = 1.0f - _2316;
    _2319 = 1.0f - _2317;
    _2324 = (_2318 * _2317) * _2190;
    _2326 = (_2317 * _2316) * _2191;
    _2328 = (_2319 * _2316) * _2192;
    _2330 = (_2319 * _2318) * _2193;
    _2332 = saturate(select(_1724, 1.0f, (pow(_2272, _2299))) * _2324);  // [sem: expr_sat]
    _2333 = saturate(select(_1724, 1.0f, (pow(_2296, _2299))) * _2326);  // [sem: expr_sat]
    _2334 = saturate(select(_1724, 1.0f, (pow(_2248, _2299))) * _2328);  // [sem: expr_sat]
    _2335 = saturate(select(_1724, 1.0f, (pow(_2224, _2299))) * _2330);  // [sem: expr_sat]
    _2338 = asint(__3__37__0__0__g_structureCounterBuffer.Load(8));
    _2339 = WaveReadLaneFirst(_2338);
    [branch]
    if (!(_2339 == 0)) {
      _2347 = (((uint)(__3__36__0__0__g_tiledManyLightsMasks.Load(int3(((int)(_100) >> 5), ((int)(_102) >> 5), 0)))).x) & 4;
      _2349 = (uint)((uint)(_2347)) >> 2;
      if (!(_2347 == 0)) {
        _2357 = max((saturate(dot(float3(_1663, _1664, _1665), float3(0.212671f, 0.71516f, 0.072169f)) * 0.01f) * 0.875f), _1859);
        _2358 = _2349;
      } else {
        _2357 = _1859;
        _2358 = _2349;
      }
    } else {
      _2357 = _1859;
      _2358 = 0;
    }
    _2360 = _temporalReprojectionParams.w;
    _2362 = _environmentLightingHistory[1].w;
    _2365 = _renderParams.y;
    _2368 = saturate(max(_2357, ((_2362 + _2360) + _2365)));  // [sem: expr_sat]
    _2369 = (uint)((uint)(_1870)) + (uint)(1);
    _2371 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1869, _2369, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2376 = (uint)((uint)(_1869)) + (uint)(1);
    _2377 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_2376, _2369, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2382 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_2376, _1870, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2387 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1869, _1870, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2392 = dot(float4(_2332, _2333, _2334, _2335), float4(1.0f, 1.0f, 1.0f, 1.0f));
    // [sem: expr_sat]
    _2401 = saturate(dot(float4(_2332, _2333, _2334, _2335), float4(float(_2371.w), float(_2377.w), float(_2382.w), float(_2387.w))) * (1.0f / max(1.0f, _2392)));
    _2406 = sqrt((_1845 * _1845) + (_1844 * _1844)) * 50.0f;
    if (_1992) {
      _2415 = saturate(1.0f - _2406);  // [sem: expr_sat]
    } else {
      _2415 = (1.0f - (saturate(_2406) * 0.5f));  // [sem: expr_sat]
    }
    _2417 = _bufferSizeAndInvSize.w;
    _2419 = max(1.0f, (_2417 * 2160.0f));
    _2422 = min(31.0f, ((_2415 * 15.0f) * _2419));
    _2423 = (_1650 == 29);
    if (_2423) {
      _2427 = min(2.0f, _2422);
    } else {
      _2427 = _2422;
    }
    _2428 = (_1650 == 24);
    _2429 = select(_2428, 1.0f, _2401);
    _2432 = __3__36__0__0__g_manyLightsMoments.SampleLevel(__3__40__0__0__g_sampler, float2(_110, _111), 0.0f);  // [sem: _3__36__0__0__g_manyLightsMoments_sampleLod]
    _2437 = saturate(_2432.w);  // [sem: expr_sat]
    _2439 = 1.0f / max(1e-06f, _2392);
    _2441 = _2439 * _2332;
    _2442 = _2439 * _2333;
    _2443 = _2439 * _2334;
    _2444 = _2439 * _2335;
    if (!((_2439 * _2392) == 0.0f)) {
      _2454 = _renderParams.z;
      _2459 = saturate(saturate(max(_2368, (1.0f / ((saturate((_2429 * _2429) * 4.0f) * _2427) + 1.0f))) + _2454));  // [sem: expr_sat]
    } else {
      _2459 = 1.0f;  // [sem: expr_sat]
    }
    _2500 = _exposure4.x;
    _2501 = 1.0f / _2500;
    _2502 = _exposure4.y;
    _2518 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2444 * float(_2387.x)) + ((_2443 * float(_2382.x)) + ((_2441 * float(_2371.x)) + (_2442 * float(_2377.x))))))) * _2502)))));
    _2519 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2444 * float(_2387.y)) + ((_2443 * float(_2382.y)) + ((_2441 * float(_2371.y)) + (_2442 * float(_2377.y))))))) * _2502)))));
    _2520 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2444 * float(_2387.z)) + ((_2443 * float(_2382.z)) + ((_2441 * float(_2371.z)) + (_2442 * float(_2377.z))))))) * _2502)))));
    bool __defer_2458_2550 = false;
    bool __defer_2458_2545 = false;
    if (_2365 == 0.0f) {
      if (_1761) {
        _2551 = _2518;
        _2552 = _2519;
        _2553 = _2520;
        _2554 = _2459;
        __defer_2458_2550 = true;
      } else {
        if (!_1762) {
          _2525 = dot(float3(_2518, _2519, _2520), float3(0.212671f, 0.71516f, 0.072169f));
          _2541 = ((min(_2525, _2432.y) / max(1e-06f, _2525)) * _2437) + saturate(1.0f - _2437);
          _2546 = saturate(((_2437 * 0.5f) * saturate(((_2432.x - _2525) * 2.0f) / max(1e-06f, _2432.x))) + _2459);  // [sem: expr_sat]
          _2547 = (_2541 * _2518);
          _2548 = (_2541 * _2519);
          _2549 = (_2541 * _2520);
        } else {
          _2546 = _2459;  // [sem: expr_sat]
          _2547 = _2518;
          _2548 = _2519;
          _2549 = _2520;
        }
        __defer_2458_2545 = true;
      }
    } else {
      _2546 = _2459;  // [sem: expr_sat]
      _2547 = _2518;
      _2548 = _2519;
      _2549 = _2520;
      __defer_2458_2545 = true;
    }
    if (__defer_2458_2545) {
      if (!_2428) {
        _2551 = _2547;
        _2552 = _2548;
        _2553 = _2549;
        _2554 = _2546;
        __defer_2458_2550 = true;
      } else {
        _2558 = _2547;
        _2559 = _2548;
        _2560 = _2549;
        _2561 = _2546;
        _2562 = 0.0f;  // [sem: expr_sat]
      }
    }
    if (__defer_2458_2550) {
      _2558 = _2551;
      _2559 = _2552;
      _2560 = _2553;
      _2561 = _2554;
      _2562 = saturate(_2401 + 0.0625f);  // [sem: expr_sat]
    }
    _2569 = (_2561 * (_1663 - _2558)) + _2558;
    _2570 = (_2561 * (_1664 - _2559)) + _2559;
    _2571 = (_2561 * (_1665 - _2560)) + _2560;
    __3__38__0__1__g_diffuseResultUAV[int2(_100, _102)] = float4((half)(half(_2569)), (half)(half(_2570)), (half)(half(_2571)), (half)(half(_2562)));
    _2579 = float(_1755);
    _2580 = float(_1756);
    _2581 = float(_1757);
    if ((_1650 & -5) == 51) {
      _2588 = saturate(((_2580 + _2579) + _2581) * 1.2f);  // [sem: expr_sat]
    } else {
      _2588 = 1.0f;  // [sem: expr_sat]
    }
    _2589 = float(_1753);
    _2595 = (0.7f / min(max(max(max(_2579, _2580), _2581), 0.01f), 0.7f)) * _2588;
    _2605 = (((_2595 * _2579) + -0.04f) * _2589) + 0.04f;
    _2606 = (((_2595 * _2580) + -0.04f) * _2589) + 0.04f;
    _2607 = (((_2595 * _2581) + -0.04f) * _2589) + 0.04f;
    _2608 = select(_1724, 1.0f, ((((float(_1674.y) * _932) + (float(_1667.y) * _931)) + (float(_1683.y) * _933)) + (float(_1692.y) * _934)));
    if (!_1724) {
      _2613 = saturate(1.0f - _1699);  // [sem: expr_sat]
    } else {
      _2613 = 1.0f;  // [sem: expr_sat]
    }
    _2617 = or((_1650 == 98), (_1760 == 96));
    if (!_2617) {
      bool __branch_chain_2618;
      if ((uint)((int)(_1650) + (int)(-105)) < (uint)2) {
        _2625 = _186;
        __branch_chain_2618 = true;
      } else {
        if (!((uint)((int)(_1650) + (int)(-11)) < (uint)9)) {
          _2625 = false;
          __branch_chain_2618 = true;
        } else {
          _2668 = 0.0h;
          _2669 = _1650;
          _2670 = 0.0f;
          _2671 = 0.0f;
          _2672 = 0.0f;
          __branch_chain_2618 = false;
        }
      }
      if (__branch_chain_2618) {
        _2627 = or((_1650 == 107), _2625);
        _2630 = select(_2627, 0.0f, _1753);
        if (or(_2627, (!_1718))) {
          bool __defer_2631_2650 = false;
          if (!(_1650 == 33)) {
            if (_1650 == 53) {
              if (!((((int)((uint)((_1102 * 255.0f) + 0.5f))) & 224) == 0)) {
                __defer_2631_2650 = true;
              } else {
                _2668 = _2630;
                _2669 = 51;
                _2670 = 0.0f;
                _2671 = 0.0f;
                _2672 = 0.0f;
              }
            } else {
              if (_1650 == 54) {
                _2668 = _2630;
                _2669 = select(((((int)((uint)((_1102 * 255.0f) + 0.5f))) & 127) == 0), 51, 54);
                _2670 = 0.0f;
                _2671 = 0.0f;
                _2672 = 0.0f;
              } else {
                _2668 = _2630;
                _2669 = _1650;
                _2670 = 0.0f;
                _2671 = 0.0f;
                _2672 = 0.0f;
              }
            }
          } else {
            __defer_2631_2650 = true;
          }
          if (__defer_2631_2650) {
            _2653 = (uint)((_1102 * 255.0f) + 0.5f);
            _2655 = ((uint)((uint)(_2653)) >> 5) & 7;
            if (!(_2655 == 0)) {
              _2662 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_2655) + (int)(1)))];
              _2663 = _2662.x;
              _2664 = _2662.y;
              _2668 = _2630;
              _2669 = _1650;
              _2670 = min((1.0f - _2664), _2663);
              _2671 = (((float)((uint)((uint)(_2653 & 31)))) * 0.032258064f);
              _2672 = _2663;
            } else {
              _2668 = _2630;
              _2669 = _1650;
              _2670 = 0.0f;
              _2671 = 0.0f;
              _2672 = 0.0f;
            }
          }
        } else {
          _2668 = 0.0h;
          _2669 = 65;
          _2670 = 0.0f;
          _2671 = 0.0f;
          _2672 = 0.0f;
        }
      }
    } else {
      _2668 = 0.0h;
      _2669 = _1650;
      _2670 = 0.0f;
      _2671 = 0.0f;
      _2672 = 0.0f;
    }
    _2673 = float(_1754);
    _2674 = max(0.1f, _2673);
    _2678 = (_1075 * _1075) + (_1073 * _1073);
    _2681 = sqrt(_2678 + (_1074 * _1074)) * 2.0f;
    [branch]
    if (_1754 < 0.099975586h) {
      _2690 = ((__3__36__0__0__g_specularRayHitDistance.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_110, _111), 0.0f)).x);
    } else {
      _2690 = min(1000.0f, _2681);
    }
    _2693 = _nearFarProj.x;
    _2694 = _2693 / (_2690 + _122);
    _2696 = _projToPrevProj[0].x;
    _2697 = _projToPrevProj[1].x;
    _2698 = _projToPrevProj[3].x;
    _2700 = _projToPrevProj[0].y;
    _2701 = _projToPrevProj[1].y;
    _2702 = _projToPrevProj[3].y;
    _2704 = _projToPrevProj[0].z;
    _2705 = _projToPrevProj[1].z;
    _2706 = _projToPrevProj[3].z;
    _2708 = _projToPrevProj[0].w;
    _2709 = _projToPrevProj[1].w;
    _2710 = _projToPrevProj[3].w;
    _2712 = mad(_2700, _1036, (_2696 * _1034));
    _2716 = mad(_2701, _1036, (_2697 * _1034));
    _2720 = mad(_2702, _1036, (_2698 * _1034));
    _2722 = mad(_2706, _2694, _2720) + _2710;
    _2730 = mad(_2706, _113.x, _2720) + _2710;
    _2731 = (mad(_2704, _113.x, _2712) + _2708) / _2730;
    _2732 = (mad(_2705, _113.x, _2716) + _2709) / _2730;
    _2733 = _2731 - _1034;
    _2734 = _2732 - _1036;
    _2735 = ((mad(_2704, _2694, _2712) + _2708) / _2722) - _2731;
    _2736 = ((mad(_2705, _2694, _2716) + _2709) / _2722) - _2732;
    _2743 = _renderParams.y;
    _2745 = _2669 & -2;
    _2748 = (_2669 == 29);
    _2750 = select(or(_2748, or((_2745 == 24), (_2743 > 0.0f))), 1.0f, _2608);
    _2751 = _2750 * ((((_995.x * _932) + (_988.x * _931)) + (_1005.x * _933)) + (_1015.x * _934));
    _2752 = _2750 * ((((_995.y * _932) + (_988.y * _931)) + (_1005.y * _933)) + (_1015.y * _934));
    _2753 = _2750 * ((((_995.z * _932) + (_988.z * _931)) + (_1005.z * _933)) + (_1015.z * _934));
    _2754 = float(_2668);
    _2756 = _cavityParams.y;
    _2759 = min(max((_2756 + -1.0f), 0.0f), 2.0f);
    // [sem: expr_sat]
    _2785 = saturate(saturate(1.0f - (((_2754 * _122) / max(0.001f, _1772)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_2759 * 0.075f)) + max(0.02f, _2673)) + (saturate(_122 * 0.025f) * 0.1f)) * min(max((_122 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_2754) * 0.75f)));
    if (_2669 == 64) {
      _2794 = ((saturate(_122 * 0.25f) * (_2785 + -0.39990234f)) + 0.39990234f);
    } else {
      _2794 = _2785;
    }
    _2796 = (_2759 * 16.0f) + 16.0f;
    _2802 = select((_2759 > 1.0f), 0.0f, saturate((1.0f / _2796) * (_122 - _2796)));
    if (_2669 == 105) {
      _2813 = 1.0f;
      _2817 = select((_2669 == 65), 0.0f, _2813);
    } else {
      if (!((uint)(_2669 & 24) > (uint)23)) {
        _2813 = select((_2669 == 107), 1.0f, ((_2802 + _2794) - (_2802 * _2794)));
        _2817 = select((_2669 == 65), 0.0f, _2813);
      } else {
        _2817 = 0.0f;
      }
    }
    _2819 = _lightingParams.y;
    _2823 = saturate(_122 * 0.0625f);  // [sem: expr_sat]
    // [sem: expr_sat]
    _2827 = saturate(1.0f - (select((_2819 == 0.0f), 0.0f, _2817) * _2823)) * saturate(sqrt((_2736 * _2736) + (_2735 * _2735)));
    bool __defer_2816_2838 = false;
    if ((uint)_2669 > (uint)50) {
      if ((uint)_2669 < (uint)68) {
        if (or((_2669 == 52), (_2745 == 66))) {
          __defer_2816_2838 = true;
        } else {
          _2841 = _2674;
        }
      } else {
        _2841 = _2674;
      }
    } else {
      if (_2745 == 66) {
        __defer_2816_2838 = true;
      } else {
        _2841 = _2674;
      }
    }
    if (__defer_2816_2838) {
      _2841 = max(0.9f, _2674);
    }
    _2842 = _2841 * _2841;
    _2843 = _2842 * _2842;
    _2856 = (((_2843 * _2272) - _2272) * _2272) + 1.0f;
    _2857 = (((_2843 * _2296) - _2296) * _2296) + 1.0f;
    _2858 = (((_2843 * _2248) - _2248) * _2248) + 1.0f;
    _2859 = (((_2843 * _2224) - _2224) * _2224) + 1.0f;
    _2876 = select(_2748, 1.0f, saturate((_2843 / (_2856 * _2856)) * _2272));
    _2877 = select(_2748, 1.0f, saturate((_2843 / (_2857 * _2857)) * _2296));
    _2878 = select(_2748, 1.0f, saturate((_2843 / (_2858 * _2858)) * _2248));
    _2879 = select(_2748, 1.0f, saturate((_2843 / (_2859 * _2859)) * _2224));
    _2899 = (((((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_2376, _2369, 0))).x) * saturate(_2326)) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1869, _2369, 0))).x) * saturate(_2324))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_2376, _1870, 0))).x) * saturate(_2328))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1869, _1870, 0))).x) * saturate(_2330));
    _2915 = exp2(log2(saturate(max(((1.0f - _2674) * 0.75f), (1.0f - _1772)))) * 0.1f);
    _2917 = (_2674 * _2674) + 1.001f;
    _2933 = select(_2748, 1.0f, saturate((_2419 * _2419) * exp2(((((_2827 * 40.0f) * ((_2915 + _2917) / (_2917 - _2915))) + 1.0f) * 0.5f) * log2(saturate(_2674 * 1.5f)))));
    if (or(((uint)((int)((uint)((uint)(_2669)) + (uint)(-12))) < (uint)9), or((_2194 != 0), (_2669 == 40)))) {
      _2947 = ((saturate(_122 * 0.005f) * (_2933 + -1.0f)) + 1.0f);
      _2948 = false;
      _2949 = max(0.25f, _2899);
    } else {
      _2947 = _2933;
      _2948 = true;
      _2949 = _2899;
    }
    _2950 = _1844 - _2733;
    _2951 = _1845 - _2734;
    _2953 = ((uint)((int)((uint)((uint)(_2669)) + (uint)(-51))) < (uint)17);
    if (or(_2953, and(_1794, _2948))) {
      _2966 = (31.0f - (saturate(sqrt((_2951 * _2951) + (_2950 * _2950)) * 200.0f) * 24.0f));
    } else {
      _2966 = 63.0f;
    }
    _2971 = (_2674 * 3.0f) * saturate(1.0f - (_2827 * 20.0f));
    if (_2953) {
      _2975 = max(3.0f, _2971);
    } else {
      _2975 = _2971;
    }
    _2985 = _renderParams.z;
    if (_2985 > 0.0f) {
      _2992 = saturate((_2827 * 200.0f) + 0.125f);  // [sem: expr_sat]
    } else {
      _2992 = 0.0f;  // [sem: expr_sat]
    }
    _2993 = max(max(saturate(_2368), min(0.25f, saturate(max(0.0f, (1.0f / (max(_2975, ((_2949 * _2947) * _2966)) + 1.0f)))))), _2992);
    _2995 = ((uint)(_2669 & 24) > (uint)23);
    [branch]
    if (_2995) {
      _3002 = _bufferSizeAndInvSize.x;
      _3003 = _bufferSizeAndInvSize.y;
      _3006 = (_3002 * ((_2733 * 0.5f) + _110)) + -0.5f;
      _3007 = (_3003 * (_111 - (_2734 * 0.5f))) + -0.5f;
      _3010 = (int)(floor(_3006));
      _3011 = (int)(floor(_3007));
      _3012 = (float)((int)(_3010));
      _3013 = (float)((int)(_3011));
      _3014 = _3006 - _3012;
      _3015 = _3007 - _3013;
      _3016 = 1.0f - _3014;
      _3017 = 1.0f - _3015;
      _3018 = _3017 * _3016;
      _3019 = _3017 * _3014;
      _3020 = _3016 * _3015;
      _3021 = _3015 * _3014;
      [branch]
      if (_2748) {
        _3024 = _bufferSizeAndInvSize.w;
        _3027 = _bufferSizeAndInvSize.z;
        // [sem: _3__36__0__0__g_stencilPrev_gather]
        _3043 = __3__36__0__0__g_stencilPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(((_3012 + 0.5f) * _3027), ((_3013 + 0.5f) * _3024)));
        _3050 = mad(_3043.w, 16777216, mad(_3043.z, 65536, mad(_3043.y, 256, _3043.x)));
        // [sem: expr_sat]
        _3079 = saturate(((float)((bool)(and(((uint)(_3050 & 24) > (uint)23), ((_3050 & 127) != 24))))) * saturate((_2876 * _2190) * _3020));
        // [sem: expr_sat]
        _3080 = saturate(((float)((bool)(and(((uint)(_3050 & 6144) > (uint)5888), ((_3050 & 32512) != 6144))))) * saturate((_2877 * _2191) * _3021));
        // [sem: expr_sat]
        _3081 = saturate(((float)((bool)(and(((uint)(_3050 & 1572864) > (uint)1507328), ((_3050 & 8323072) != 1572864))))) * saturate((_2878 * _2192) * _3019));
        // [sem: expr_sat]
        _3082 = saturate(((float)((bool)(and(((uint)(_3050 & 402653184) > (uint)385875968), ((_3050 & 2130706432) != 402653184))))) * saturate((_2879 * _2193) * _3018));
        _3106 = max(saturate(min(max(((_1759 / ((_642 * 0.005f) + 1.0f)) + (_2827 * 500.0f)), 0.03125f), 0.5f) + _2993), saturate(1.0f - dot(float4(_3079, _3080, _3081, _3082), float4(1.0f, 1.0f, 1.0f, 1.0f))));
        _3107 = _3010;
        _3108 = _3011;
        _3109 = _3079;  // [sem: expr_sat]
        _3110 = _3080;  // [sem: expr_sat]
        _3111 = _3081;  // [sem: expr_sat]
        _3112 = _3082;  // [sem: expr_sat]
      } else {
        _3106 = (saturate((sqrt((_2734 * _2734) + (_2733 * _2733)) * 50.0f) + 0.125f) * 0.875f);
        _3107 = _3010;
        _3108 = _3011;
        _3109 = _3020;  // [sem: expr_sat]
        _3110 = _3021;  // [sem: expr_sat]
        _3111 = _3019;  // [sem: expr_sat]
        _3112 = _3018;  // [sem: expr_sat]
      }
    } else {
      _3106 = _2993;
      _3107 = _1869;
      _3108 = _1870;
      _3109 = saturate(_2876 * _2324);  // [sem: expr_sat]
      _3110 = saturate(_2877 * _2326);  // [sem: expr_sat]
      _3111 = saturate(_2878 * _2328);  // [sem: expr_sat]
      _3112 = saturate(_2879 * _2330);  // [sem: expr_sat]
    }
    _3113 = (uint)((uint)(_3108)) + (uint)(1);
    _3115 = __3__36__0__0__g_specularResultPrev.Load(int3(_3107, _3113, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3121 = ((float)((bool)(!(_2995 ^ ((half)(_3115.w) < 0.0h))))) * _3109;
    _3122 = (uint)((uint)(_3107)) + (uint)(1);
    _3123 = __3__36__0__0__g_specularResultPrev.Load(int3(_3122, _3113, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3129 = ((float)((bool)(!(_2995 ^ ((half)(_3123.w) < 0.0h))))) * _3110;
    _3130 = __3__36__0__0__g_specularResultPrev.Load(int3(_3122, _3108, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3136 = ((float)((bool)(!(_2995 ^ ((half)(_3130.w) < 0.0h))))) * _3111;
    _3137 = __3__36__0__0__g_specularResultPrev.Load(int3(_3107, _3108, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3143 = ((float)((bool)(!(_2995 ^ ((half)(_3137.w) < 0.0h))))) * _3112;
    _3212 = 1.0f / max(((_2823 * 0.000999f) + 1e-06f), dot(float4(_3121, _3129, _3136, _3143), float4(1.0f, 1.0f, 1.0f, 1.0f)));
    _3214 = -0.0f - (min(0.0f, (-0.0f - ((((_3121 * float(_3115.x)) + (_3129 * float(_3123.x))) + (_3136 * float(_3130.x))) + (_3143 * float(_3137.x))))) * _3212);
    _3216 = -0.0f - (min(0.0f, (-0.0f - ((((_3121 * float(_3115.y)) + (_3129 * float(_3123.y))) + (_3136 * float(_3130.y))) + (_3143 * float(_3137.y))))) * _3212);
    _3218 = -0.0f - (min(0.0f, (-0.0f - ((((_3121 * float(_3115.z)) + (_3129 * float(_3123.z))) + (_3136 * float(_3130.z))) + (_3143 * float(_3137.z))))) * _3212);
    _3219 = _3212 * min(0.0f, (-0.0f - ((((_3121 * float(_3115.w)) + (_3129 * float(_3123.w))) + (_3136 * float(_3130.w))) + (_3143 * float(_3137.w)))));
    _3228 = max(_3106, select(_2953, 0.0f, (saturate(max(0.0f, saturate(((1.0f - _2608) - _2613) * 2.0f))) * 0.25f)));
    if (and((_2669 != 52), and((_2745 != 66), (_2743 == 0.0f)))) {
      _3235 = dot(float3(_3214, _3216, _3218), float3(0.212671f, 0.71516f, 0.072169f));
      _3236 = dot(float3(_2751, _2752, _2753), float3(0.212671f, 0.71516f, 0.072169f));
      _3238 = 1.0f / max(1e-06f, _3236);
      _3245 = ((min(_3235, _2432.z) / max(1e-09f, _3235)) * _2437) + saturate(1.0f - _2437);
      _3277 = max(max(max(_3228, ((_2437 * 0.5f) * saturate((((_2673 * 1000.0f) * _2827) * ((float(1.0h / ((half)(8.0h - ((half)(_1754 * 7.0h))))) * _2432.z) - _3235)) / max(1e-06f, _2432.z)))), (saturate(((_3235 - _3236) * _2827) * _3238) * 0.875f)), (saturate((_3235 - (_3236 * 4.0f)) * _3238) * 0.25f));
      _3278 = (_3245 * _3214);
      _3279 = (_3245 * _3216);
      _3280 = (_3245 * _3218);
    } else {
      _3277 = _3228;
      _3278 = _3214;
      _3279 = _3216;
      _3280 = _3218;
    }
    _3283 = _temporalReprojectionParams.w;
    _3285 = _environmentLightingHistory[1].w;
    _3288 = saturate(max(min(0.875f, _3277), (_3285 + _3283)));  // [sem: expr_sat]
    _3289 = _3278 * _2502;
    _3290 = _3279 * _2502;
    _3291 = _3280 * _2502;
    _3304 = ((max(0.001f, _2613) + _3219) * _3288) - _3219;
    _3314 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3288 * (_2751 - _3289)) + _3289))));
    _3315 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3288 * (_2752 - _3290)) + _3290))));
    _3316 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3288 * (_2753 - _3291)) + _3291))));
    __3__38__0__1__g_specularResultUAV[int2(_100, _102)] = float4((half)(half(_3314)), (half)(half(_3315)), (half)(half(_3316)), (half)(half(select(_2995, (-0.0f - _3304), _3304))));
    __3__38__0__1__g_specularSampleCountUAV[int2(_100, _102)] = saturate((_2949 * 0.984375f) + 0.015625f);
    _3328 = select(_2995, 0.0f, _3304);
    _3333 = float(half(lerp(_3328, 1.0f, _2673)));
    _3334 = (_2745 == 64);
    _3336 = ((int)(uint)(_187)) ^ 1;
    if ((((int)(uint)(_3334)) & _3336) == 0) {
      _3353 = saturate(exp2((_3333 * _3333) * (_122 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3343 = _cavityParams.z;
      _3353 = select((_3343 > 0.0f), select(_187, 0.0f, _1101), 1.0f);  // [sem: expr_sat]
    }
    _3355 = _cavityParams.x;
    _3356 = (_3355 == 0.0f);
    _3357 = select(_3356, 1.0f, _3353);
    _3358 = float(_205);
    _3359 = float(_206);
    _3360 = float(_207);
    if (_3334) {
      _3366 = (_3357 * _2605);
      _3367 = (_3357 * _2606);
      _3368 = (_3357 * _2607);
    } else {
      _3366 = _2605;
      _3367 = _2606;
      _3368 = _2607;
    }
    _3370 = _2579 * 0.875f;
    _3371 = _2580 * 0.875f;
    _3372 = _2581 * 0.875f;
    bool __defer_3365_3486 = false;
    if (!(_2669 == 37)) {
      _3374 = (_2669 == 54);
      _3375 = select(_3374, _3370, _3366);
      _3376 = select(_3374, _3371, _3367);
      _3377 = select(_3374, _3372, _3368);
      if (or((_2669 == 52), (_2745 == 66))) {
        // [sem: _3__36__0__0__g_hairBrdfLookup_sampleLod]
        _3392 = __3__36__0__0__g_hairBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, (1.0f - saturate(abs(dot(float3(_1647, _1648, _1649), float3(_1078, _1079, _1080)))))), (1.0f - max(0.75f, (_3333 * 2.0f)))), 0.0f);
        // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
        _3398 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1772), (1.0f - _3333)), 0.0f);
        _3405 = ((_3398.x - _3392.x) * _1645) + _3392.x;
        _3406 = ((_3398.y - _3392.y) * _1645) + _3392.y;
        _3408 = (_3405 * 0.01f) + _3406;
        _3575 = _3405;
        _3576 = _3406;
        _3577 = _3408;
        _3578 = _3408;
        _3579 = _3408;
      } else {
        if ((uint)((int)((uint)((uint)(_2669)) + (uint)(-97))) < (uint)2) {
          if (!(abs(_3359) > 0.99f)) {
            _3416 = -0.0f - _3360;
            _3418 = rsqrt(dot(float3(_3416, 0.0f, _3358), float3(_3416, 0.0f, _3358)));  // [sem: invLength]
            _3422 = (_3418 * _3416);
            _3423 = (_3418 * _3358);
          } else {
            _3422 = 1.0f;
            _3423 = 0.0f;
          }
          _3425 = -0.0f - (_3359 * _3423);
          _3428 = (_3423 * _3358) - (_3422 * _3360);
          _3429 = _3422 * _3359;
          _3431 = rsqrt(dot(float3(_3425, _3428, _3429), float3(_3425, _3428, _3429)));  // [sem: invLength]
          _3436 = _viewPos.x;
          _3437 = _viewPos.y;
          _3438 = _viewPos.z;
          _3439 = _3436 + _1073;
          _3440 = _3437 + _1074;
          _3441 = _3438 + _1075;
          // [sem: _3__36__0__0__g_blueNoise_sampleLod]
          _3446 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_3422, 0.0f, _3423), float3(_3439, _3440, _3441)), dot(float3((_3431 * _3425), (_3428 * _3431), (_3431 * _3429)), float3(_3439, _3440, _3441))), 0.0f);
          _3450 = _3446.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3451 = _3446.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3452 = _3446.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3454 = rsqrt(dot(float3(_3450, _3451, _3452), float3(_3450, _3451, _3452)));  // [sem: invLength]
          _3458 = (_3450 * _3454) + _732;
          _3459 = (_3451 * _3454) + _733;
          _3460 = (_3452 * _3454) + _734;
          _3462 = rsqrt(dot(float3(_3458, _3459, _3460), float3(_3458, _3459, _3460)));  // [sem: invLength]
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _3475 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1772), (1.0f - _3333)), 0.0f);
          _3482 = _3475.y + (exp2(log2(saturate(dot(float3(_1764, _1765, _1766), float3((_3458 * _3462), (_3459 * _3462), (_3460 * _3462))))) * 32.0f) * 2.5f);
          _3575 = _3475.x;
          _3576 = _3475.y;
          _3577 = (_3482 + (_3475.x * _3375));
          _3578 = (_3482 + (_3475.x * _3376));
          _3579 = (_3482 + (_3475.x * _3377));
        } else {
          _3487 = _3375;
          _3488 = _3376;
          _3489 = _3377;
          __defer_3365_3486 = true;
        }
      }
    } else {
      _3487 = _3370;
      _3488 = _3371;
      _3489 = _3372;
      __defer_3365_3486 = true;
    }
    if (__defer_3365_3486) {
      bool __defer_3486_3557 = false;
      if (_3334) {
        if (_2669 == 65) {
          _3558 = _3487;
          _3559 = _3488;
          _3560 = _3489;
          __defer_3486_3557 = true;
        } else {
          _3495 = min(0.99f, _1772);
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _3500 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3495, saturate(1.0f - (_3333 * 1.33f))), 0.0f);
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _3505 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3495, saturate(1.0f - (_3333 * 0.47998047f))), 0.0f);
          _3509 = (_3505.x + _3500.x) * 0.5f;
          _3511 = (_3505.y + _3500.y) * 0.5f;
          _3575 = _3509;
          _3576 = _3511;
          _3577 = ((_3509 * _3487) + _3511);
          _3578 = ((_3509 * _3488) + _3511);
          _3579 = ((_3509 * _3489) + _3511);
        }
      } else {
        if (or((_2669 == 33), (_2669 == 53))) {
          _3528 = max(dot(float3(_2579, _2580, _2581), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _3532 = sqrt(_2579) - _3528;
          _3533 = sqrt(_2580) - _3528;
          _3534 = sqrt(_2581) - _3528;
          _3541 = saturate(1.0f - (pow(_1772, 4.0f)));  // [sem: expr_sat]
          _3558 = ((((_3532 * _2670) + _3528) + (_3541 * (_3532 * (_2672 - _2670)))) * _2671);
          _3559 = ((((_3533 * _2670) + _3528) + ((_3533 * (_2672 - _2670)) * _3541)) * _2671);
          _3560 = ((((_3534 * _2670) + _3528) + ((_3534 * (_2672 - _2670)) * _3541)) * _2671);
        } else {
          _3558 = _3487;
          _3559 = _3488;
          _3560 = _3489;
        }
        __defer_3486_3557 = true;
      }
      if (__defer_3486_3557) {
        // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
        _3565 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1772), (1.0f - _3333)), 0.0f);
        _3575 = _3565.x;
        _3576 = _3565.y;
        _3577 = ((_3565.x * _3558) + _3565.y);
        _3578 = ((_3565.x * _3559) + _3565.y);
        _3579 = ((_3565.x * _3560) + _3565.y);
      }
    }
    _3582 = select(or(_3334, _2995), 1.0f, _3357) * _2501;
    _3584 = (_3577 * _3314) * _3582;
    _3586 = (_3578 * _3315) * _3582;
    _3588 = (_3579 * _3316) * _3582;
    _3589 = _2569 * _2501;
    _3590 = _2570 * _2501;
    _3591 = _2571 * _2501;
    bool __defer_3574_3849 = false;
    if (or(_1992, _1724)) {
      _3850 = _1753;
      _3851 = _1754;
      _3852 = _1755;
      _3853 = _1756;
      _3854 = _1757;
      _3855 = _3328;
      __defer_3574_3849 = true;
    } else {
      if (!or((_1650 == 6), or((_1760 == 106), or(((uint)((int)(_1650) + (int)(-27)) < (uint)2), or((_1650 == 105), (_1650 == 26)))))) {
        if (!(_1650 == 7)) {
          _3612 = exp2(log2(_3328) * (saturate(_122 * 0.03125f) + 1.0f));
          _3614 = _viewPos.x;
          _3615 = _viewPos.y;
          _3616 = _viewPos.z;
          // [sem: _3__36__0__0__g_puddleMask_sampleLod]
          _3622 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_110, _111), 0.0f);
          bool __branch_chain_3606;
          if (or((_1650 == 15), or((_1760 == 12), ((_1650 & -4) == 16)))) {
            _3641 = false;
            _3642 = true;
            __branch_chain_3606 = true;
          } else {
            if (!((uint)_1650 > (uint)10)) {
              _3641 = true;
              _3642 = false;
              __branch_chain_3606 = true;
            } else {
              if ((uint)_1650 < (uint)20) {
                _3641 = false;
                _3642 = false;
                __branch_chain_3606 = true;
              } else {
                if (!(_1650 == 97)) {
                  _3641 = (_1650 != 107);
                  _3642 = false;
                  __branch_chain_3606 = true;
                } else {
                  _3839 = _2589;
                  _3840 = _2673;
                  _3841 = _2579;
                  _3842 = _2580;
                  _3843 = _2581;
                  __branch_chain_3606 = false;
                }
              }
            }
          }
          if (__branch_chain_3606) {
            if (_3622.w < 1.0f) {
              _3646 = _weatherCheckFlag;
              if ((_3646 & 5) == 5) {
                if (_3622.y < 1.0f) {
                  _3652 = (_1650 == 36);
                  if (!_3652) {
                    _3655 = _climateTextureSize.x;
                    _3656 = _climateTextureSize.y;
                    _3662 = _climateTextureOnePixelMeter.x;
                    _3663 = _climateTextureOnePixelMeter.y;
                    // [sem: _3__36__0__0__g_climateSandTex_sampleLod]
                    _3674 = __3__36__0__0__g_climateSandTex.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_3655) >> 1))) + ((_3614 + _1073) / _3662)) / ((float)((int)(_3655)))), (1.0f - ((((float)((int)((int)(_3656) >> 1))) + ((_3616 + _1075) / _3663)) / ((float)((int)(_3656)))))), 0.0f);
                    _3680 = _3674.x;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3681 = _3674.y;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3682 = _3674.z;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3683 = _3674.w;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  } else {
                    _3680 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3681 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3682 = 0.1f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3683 = 0.5f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  }
                  _3685 = _paramGlobalSand.x;
                  _3687 = _paramGlobalSand.y;
                  _3690 = 1.0f - saturate(((_3615 + _1074) - _3685) / _3687);
                  if (!(_3690 <= 0.0f)) {
                    _3693 = saturate(_3612);  // [sem: _3612_sat]
                    _3706 = ((_3681 * 0.33951f) + (_3680 * 0.61312f)) + (_3682 * 0.04737f);
                    _3707 = ((_3681 * 0.91636f) + (_3680 * 0.0702f)) + (_3682 * 0.01345f);
                    _3708 = ((_3681 * 0.10958f) + (_3680 * 0.02062f)) + (_3682 * 0.8698f);
                    _3713 = select(_3642, 1.0f, ((float)((bool)(saturate(dot(float3(_732, _733, _734), float3(0.0f, 1.0f, 0.0f))) > 0.5f))));
                    _3715 = _enableSandAO;
                    bool __defer_3692_3748 = false;
                    if (_3715 == 1) {
                      _3718 = 1.0f - _3622.x;  // [sem: _3__36__0__0__g_puddleMask_sampleLod_derived]
                      if (_3652) {
                        _3749 = ((((_3718 * 10.0f) * _3683) * _3690) * _3693);
                        __defer_3692_3748 = true;
                      } else {
                        _3729 = saturate(_3683 + -0.5f);  // [sem: expr_sat]
                        _3752 = _3706;
                        _3753 = _3707;
                        _3754 = _3708;
                        // [sem: _3749_sat]
                        _3755 = ((((_3729 * 2.0f) * max((_3713 * _3622.x), min((_3693 * ((_3622.x * 7.0f) + 3.0f)), (_3729 * 40.0f)))) + (((_3718 * 10.0f) * _3693) * saturate((0.5f - _3683) * 2.0f))) * _3690);
                      }
                    } else {
                      _3747 = ((_3690 * _3683) * _3622.x) * _3713;
                      if (_3652) {
                        _3749 = _3747;
                        __defer_3692_3748 = true;
                      } else {
                        _3752 = _3706;
                        _3753 = _3707;
                        _3754 = _3708;
                        _3755 = _3747;  // [sem: _3749_sat]
                      }
                    }
                    if (__defer_3692_3748) {
                      _3752 = _3706;
                      _3753 = _3707;
                      _3754 = _3708;
                      _3755 = saturate(_3749);  // [sem: _3749_sat]
                    }
                  } else {
                    _3752 = 0.0f;
                    _3753 = 0.0f;
                    _3754 = 0.0f;
                    _3755 = 0.0f;  // [sem: _3749_sat]
                  }
                  _3759 = ((1.0f - _3622.w) * (1.0f - _3622.y)) * _3755;
                  _3760 = (_3759 > 0.0001f);
                  if (_3760) {
                    if (_3642) {
                      _3763 = saturate(_3759);  // [sem: _3759_sat]
                      _3790 = (((sqrt(_3752 * _2579) - _2579) * _3763) + _2579);
                      _3791 = (((sqrt(_3753 * _2580) - _2580) * _3763) + _2580);
                      _3792 = (((sqrt(_3754 * _2581) - _2581) * _3763) + _2581);
                    } else {
                      _3790 = ((_3759 * (_3752 - _2579)) + _2579);
                      _3791 = ((_3759 * (_3753 - _2580)) + _2580);
                      _3792 = ((_3759 * (_3754 - _2581)) + _2581);
                    }
                  } else {
                    _3790 = _2579;
                    _3791 = _2580;
                    _3792 = _2581;
                  }
                  if (and(_3652, _3760)) {
                    if (_3642) {
                      _3807 = (((sqrt(_2673 * 0.25f) - _2673) * saturate(_3759)) + _2673);
                      _3808 = _3790;
                      _3809 = _3791;
                      _3810 = _3792;
                    } else {
                      _3807 = ((_3759 * (0.25f - _2673)) + _2673);
                      _3808 = _3790;
                      _3809 = _3791;
                      _3810 = _3792;
                    }
                  } else {
                    _3807 = _2673;
                    _3808 = _3790;
                    _3809 = _3791;
                    _3810 = _3792;
                  }
                } else {
                  _3807 = _2673;
                  _3808 = _2579;
                  _3809 = _2580;
                  _3810 = _2581;
                }
                _3811 = saturate(_3808);  // [sem: _3808_sat]
                _3812 = saturate(_3809);  // [sem: _3809_sat]
                _3813 = saturate(_3810);  // [sem: _3810_sat]
                _3818 = (_3807 * (1.0f - _3612)) + _3612;
                _3821 = ((_3807 - _3818) * _3622.y) + _3818;
                _3828 = (((_3612 * _3612) * _3622.z) * ((float)((bool)(_3641)))) * saturate(dot(float3(_732, _733, _734), float3(0.0f, 1.0f, 0.0f)));
                _3829 = _3828 * -0.5f;
                _3839 = (_2589 - (_3612 * _2589));
                _3840 = (_3821 - (_3828 * _3821));
                _3841 = ((_3829 * _3811) + _3811);
                _3842 = ((_3829 * _3812) + _3812);
                _3843 = ((_3829 * _3813) + _3813);
              } else {
                _3839 = _2589;
                _3840 = _2673;
                _3841 = _2579;
                _3842 = _2580;
                _3843 = _2581;
              }
            } else {
              _3839 = _2589;
              _3840 = _2673;
              _3841 = _2579;
              _3842 = _2580;
              _3843 = _2581;
            }
          }
          _3850 = (half)(half(_3839));
          _3851 = (half)(half(_3840));
          _3852 = (half)(half(_3841));
          _3853 = (half)(half(_3842));
          _3854 = (half)(half(_3843));
          _3855 = _3612;
        } else {
          _3850 = _1753;
          _3851 = _1754;
          _3852 = _1755;
          _3853 = _1756;
          _3854 = _1757;
          _3855 = _3328;
        }
        __defer_3574_3849 = true;
      } else {
        _3861 = _3328;
        _3862 = _1755;
        _3863 = _1756;
        _3864 = _1757;
        _3865 = _1754;
        _3866 = _1753;
        _3867 = _3589;
        _3868 = _3590;
        _3869 = _3591;
        _3870 = 0.0f;
        _3871 = 0.0f;
        _3872 = 0.0f;
      }
    }
    if (__defer_3574_3849) {
      if (_1763) {
        _3861 = _3855;
        _3862 = _3852;
        _3863 = _3853;
        _3864 = _3854;
        _3865 = _3851;
        _3866 = _3850;
        _3867 = 0.0f;
        _3868 = 0.0f;
        _3869 = 0.0f;
        _3870 = (_3589 * _1654);
        _3871 = (_3590 * _1655);
        _3872 = (_3591 * _1656);
      } else {
        _3861 = _3855;
        _3862 = _3852;
        _3863 = _3853;
        _3864 = _3854;
        _3865 = _3851;
        _3866 = _3850;
        _3867 = _3589;
        _3868 = _3590;
        _3869 = _3591;
        _3870 = 0.0f;
        _3871 = 0.0f;
        _3872 = 0.0f;
      }
    }
    _3874 = __3__36__0__0__g_sceneShadowColor.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    _3879 = float(_3874.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3880 = float(_3874.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3881 = float(_3874.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    [branch]
    if (_1724) {
      _3885 = __3__36__0__0__g_sceneNormal.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      _3901 = min(1.0f, ((((float)((uint)((uint)(_3885.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3902 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3885.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3903 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3885.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3905 = rsqrt(dot(float3(_3901, _3902, _3903), float3(_3901, _3902, _3903)));  // [sem: invLength]
      _3913 = (half)(half(_3905 * _3901));
      _3914 = (half)(half(_3905 * _3902));
      _3915 = (half)(half(_3905 * _3903));
    } else {
      _3913 = _522;
      _3914 = _523;
      _3915 = _524;
    }
    _3917 = _sunDirection.y;
    _3918 = (_3917 > 0.0f);
    bool __branch_chain_3912;
    if (_3918) {
      __branch_chain_3912 = true;
    } else {
      _3921 = _moonDirection.y;
      if (_3917 > _3921) {
        __branch_chain_3912 = true;
      } else {
        __branch_chain_3912 = false;
      }
    }
    if (__branch_chain_3912) {
      _3924 = _sunDirection.x;
      _3925 = _sunDirection.z;
      _3930 = _3924;
      _3931 = _3917;
      _3932 = _3925;
    } else {
      _3927 = _moonDirection.x;
      _3928 = _moonDirection.z;
      _3930 = _3927;
      _3931 = _3921;
      _3932 = _3928;
    }
    bool __defer_3929_3937 = false;
    if (_3918) {
      __defer_3929_3937 = true;
    } else {
      _3935 = _moonDirection.y;
      if (_3917 > _3935) {
        __defer_3929_3937 = true;
      } else {
        _3973 = _precomputedAmbient7.w;
        _3975 = _underwaterLightExtinction;
        if (!(_3975 == 0.0f)) {
          _3979 = _atmosphereSeaBaseline;
          _3981 = _viewPos.y;
          _3982 = _underwaterExtinctionStartDepth;
          _3985 = _underwaterExtinctionEndDepth;
          _3990 = saturate(((_3979 - _3982) - _3981) / (_3985 - _3982));  // [sem: expr_sat]
        } else {
          _3990 = 0.0f;  // [sem: expr_sat]
        }
        _3992 = _underwatertExtinctionScale.x;
        _3997 = _exposure0.x;
        _3999 = _inverseExposureBoostMax;
        _4005 = _moonDirection.x;
        _4006 = _moonDirection.z;
        _4007 = _sunDirection.x;
        _4008 = _sunDirection.z;
        _4014 = ((exp2(((-0.0f - ((_3975 * _3990) * _3992)) / min(_3999, max(1.0f, _3997))) * 1.442695f) * _3973) * (0.5f - (dot(float3(_4007, _3917, _4008), float3(_4005, _3935, _4006)) * 0.5f)));
      }
    }
    if (__defer_3929_3937) {
      _3939 = _precomputedAmbient7.y;
      _3941 = _underwaterLightExtinction;
      if (!(_3941 == 0.0f)) {
        _3945 = _atmosphereSeaBaseline;
        _3947 = _viewPos.y;
        _3948 = _underwaterExtinctionStartDepth;
        _3951 = _underwaterExtinctionEndDepth;
        _3956 = saturate(((_3945 - _3948) - _3947) / (_3951 - _3948));  // [sem: expr_sat]
      } else {
        _3956 = 0.0f;  // [sem: expr_sat]
      }
      _3958 = _underwatertExtinctionScale.x;
      _3963 = _exposure0.x;
      _3965 = _inverseExposureBoostMax;
      _4014 = (exp2(((-0.0f - ((_3941 * _3956) * _3958)) / min(_3965, max(1.0f, _3963))) * 1.442695f) * _3939);
    }
    _4016 = _earthRadius;
    _4018 = _viewPos.x;
    _4019 = _viewPos.y;
    _4020 = _viewPos.z;
    _4021 = _4018 + _1073;
    _4022 = _4019 + _1074;
    _4023 = _4022 + _4016;
    _4024 = _4020 + _1075;
    _4030 = sqrt(((_4021 * _4021) + (_4023 * _4023)) + (_4024 * _4024));
    _4035 = dot(float3((_4021 / _4030), (_4023 / _4030), (_4024 / _4030)), float3(_3930, _3931, _3932));
    _4037 = _atmosphereThickness;
    _4041 = min(max(((_4030 - _4016) / _4037), 16.0f), (_4037 + -16.0f));
    _4049 = max(_4041, 0.0f);
    _4056 = (-0.0f - sqrt((_4049 + (_4016 * 2.0f)) * _4049)) / (_4049 + _4016);
    if (_4035 > _4056) {
      _4079 = ((exp2(log2(saturate((_4035 - _4056) / (1.0f - _4056))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _4079 = ((exp2(log2(saturate((_4056 - _4035) / (_4056 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
    _4084 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_4041 + -16.0f) / (_4037 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _4079), 0.0f);
    _4088 = _rayleighScatteringColor;
    _4101 = _mieAerosolDensity;
    _4102 = _mieAerosolAbsorption;
    _4106 = ((_4084.y * 2e-05f) * _4101) * (_4102 + 1.0f);
    _4108 = _ozoneRatio;
    _4124 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_4088)) >> 16) & 255)))) * 1.9607843e-07f) + (_4108 * 2.0556001e-06f)) * _4084.x) + _4106) * -1.442695f);
    _4125 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_4088)) >> 8) & 255)))) * 1.9607843e-07f) + (_4108 * 4.9788005e-06f)) * _4084.x) + _4106) * -1.442695f);
    _4126 = exp2(((((_4108 * 2.1360002e-07f) + (((float)((uint)((uint)(_4088 & 255)))) * 1.9607843e-07f)) * _4084.x) + _4106) * -1.442695f);
    _4142 = sqrt(_2678);
    _4144 = _cloudAltitude;
    _4150 = (_4144 - (max(((_4142 * _4142) + -400000.0f), 0.0f) * 1e-06f)) - _4019;
    _4158 = _cloudThickness;
    _4162 = (_4158 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_3931 > 0.0f))) - (int)((int)(uint)((int)(_3931 < 0.0f)))))) * 0.5f))) + _4150;
    if (_1074 < _4150) {
      _4165 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3930, _3931, _3932));
      _4171 = select((abs(_4165) < 1e-08f), 1e+08f, ((_4162 - dot(float3(0.0f, 1.0f, 0.0f), float3(_1073, _1074, _1075))) / _4165));
      _4177 = ((_4171 * _3930) + _1073);
      _4178 = _4162;
      _4179 = ((_4171 * _3932) + _1075);
    } else {
      _4177 = _1073;
      _4178 = _1074;
      _4179 = _1075;
    }
    _4190 = _cloudScatteringCoefficient;
    _4191 = _distanceScale;
    _4199 = saturate(abs(_3931) * 4.0f);  // [sem: expr_sat]
    _4201 = (_4199 * _4199) * exp2(((_4191 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_4177 * 5e-05f) + 0.5f), ((_4178 - _4150) / _4158), ((_4179 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_4190 / _4191));
    _4208 = ((1.0f - _4201) * saturate(((_1074 - _4158) - _4150) * 0.1f)) + _4201;
    _4209 = _4208 * (((_4125 * 0.33951f) + (_4124 * 0.61312f)) + (_4126 * 0.04737f));
    _4210 = _4208 * (((_4125 * 0.91636f) + (_4124 * 0.0702f)) + (_4126 * 0.01345f));
    _4211 = _4208 * (((_4125 * 0.10958f) + (_4124 * 0.02062f)) + (_4126 * 0.8698f));
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The game converts the direct beam's transmittance to working space a second time
    //              here: _4209/_4210/_4211 are already the working-space result of that same matrix
    //              applied to the exp2 transmittance triple, scaled by the cloud blend. The matrix
    //              has unit row sums, so applying it twice preserves luminance and only desaturates,
    //              most visibly at low sun where the beam is strongly tinted. On uses the single
    //              conversion so low-sun light keeps the colour of the sky it arrives through.
    _4227 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4209 * _4014) : ((((_4209 * 0.61312f) + (_4210 * 0.33951f)) + (_4211 * 0.04737f)) * _4014);
    _4228 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4210 * _4014) : ((((_4209 * 0.0702f) + (_4210 * 0.91636f)) + (_4211 * 0.01345f)) * _4014);
    _4229 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4211 * _4014) : ((((_4209 * 0.02062f) + (_4210 * 0.10958f)) + (_4211 * 0.8698f)) * _4014);
    // RenoDX: <<< [Patch: DirectLightMatrixFix]
    _4231 = _lightingParams.x;
    _4233 = _renderParams2.w;
    _4234 = float(_3862);
    _4235 = float(_3863);
    _4236 = float(_3864);
    if (!_2617) {
      _4242 = and(_186, ((uint)((int)(_1650) + (int)(-105)) < (uint)2));
    } else {
      _4242 = true;
    }
    _4244 = float(max(0.010002136h, _3865));
    _4245 = float(_3866);
    _4248 = (_1650 == 107);
    _4251 = or(_1718, or(((uint)((int)(_1650) + (int)(-11)) < (uint)9), or(_4248, _4242)));
    if (or((_1760 == 26), or((_1650 == 105), (_1650 == 28)))) {
      _4262 = true;
      _4264 = _4262;
      _4265 = _4248;
    } else {
      _4259 = (_1650 == 106);
      if (!(_1650 == 19)) {
        _4262 = _4259;
        _4264 = _4262;
        _4265 = _4248;
      } else {
        _4264 = _4259;
        _4265 = true;
      }
    }
    _4272 = float(_3913);
    _4273 = float(_3914);
    _4274 = float(_3915);
    _4276 = __3__36__0__0__g_sceneDecalMask.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_sceneDecalMask_load]
    if (_1650 == 97) {
      _4288 = (((float)((uint16_t)((int16_t)((uint16_t)((int16_t)(_4276.x)) >> 2)))) * 0.015873017f);
      _4289 = ((int)((uint)((uint)((int)(min16uint)((int)((int)(_4276.x) & 2)))) >> 1) + (int)(97));
      _4290 = 0.0f;
      _4291 = 0.0f;
      _4292 = 0.0f;
      _4293 = 0.0f;
    } else {
      _4288 = select(_4251, _4245, 0.0f);
      _4289 = _1650;
      _4290 = _1148;
      _4291 = _1149;
      _4292 = _1150;
      _4293 = _1151;
    }
    _4296 = (_4289 == 40);
    _4300 = float(saturate(_206));
    _4301 = _4300 * _4300;
    _4302 = _4301 * _4301;
    _4303 = _4302 * _4302;
    _4305 = _bufferSizeAndInvSize.z;
    _4306 = _bufferSizeAndInvSize.w;
    _4314 = ((_4303 * _4303) * select(or(or(_2423, or(_4264, _4265)), _4296), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_4305 * _105), (_4306 * _106)), 0.0f))).y);
    _4319 = _4272 - (_4314 * _4272);
    _4320 = (_4314 * (1.0f - _4273)) + _4273;
    _4321 = _4274 - (_4314 * _4274);
    _4323 = rsqrt(dot(float3(_4319, _4320, _4321), float3(_4319, _4320, _4321)));  // [sem: invLength]
    _4324 = _4319 * _4323;
    _4325 = _4320 * _4323;
    _4326 = _4321 * _4323;
    _4327 = (_4289 == 37);
    if (!_4327) {
      _4331 = select(or(_4251, (_4289 == 54)), 0.0f, _4245);
      if ((_4289 & -5) == 51) {
        _4340 = _4331;
        _4341 = saturate(((_4235 + _4234) + _4236) * 1.2f);  // [sem: expr_sat]
      } else {
        _4340 = _4331;
        _4341 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _4340 = 0.0f;
      _4341 = 1.0f;  // [sem: expr_sat]
    }
    _4347 = (0.7f / min(max(max(max(_4234, _4235), _4236), 0.01f), 0.7f)) * _4341;
    _4357 = (((_4347 * _4234) + -0.04f) * _4340) + 0.04f;
    _4358 = (((_4347 * _4235) + -0.04f) * _4340) + 0.04f;
    _4359 = (((_4347 * _4236) + -0.04f) * _4340) + 0.04f;
    _4360 = float(_3865);
    _4361 = _4289 & -2;
    _4362 = (_4361 == 64);
    _4365 = ((((int)(uint)(_4362)) & _3336) == 0);
    if (_4365) {
      _4378 = saturate(exp2((_4360 * _4360) * (_122 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _4368 = _cavityParams.z;
      _4378 = select((_4368 > 0.0f), select(_187, 0.0f, _1101), 1.0f);  // [sem: expr_sat]
    }
    _4379 = select(_3356, 1.0f, _4378);
    if (_4362) {
      _4385 = (_4379 * _4357);
      _4386 = (_4379 * _4358);
      _4387 = (_4379 * _4359);
    } else {
      _4385 = _4357;
      _4386 = _4358;
      _4387 = _4359;
    }
    _4388 = _4244 * _4244;
    _4389 = _4388 * _4388;
    _4391 = ((uint)((int)(_4289) + (int)(-97)) < (uint)2);
    _4393 = select(_4391, 0.5f, (_4244 * 0.60009766f));
    _4394 = _4393 * _4393;
    _4395 = _4394 * _4394;
    bool __defer_4384_4410 = false;
    if (!or((_4289 == 98), (_4361 == 96))) {
      if ((uint)((int)(_4289) + (int)(-105)) < (uint)2) {
        _4411 = _186;
        __defer_4384_4410 = true;
      } else {
        if ((uint)_4289 > (uint)11) {
          if (!or(((uint)_4289 < (uint)21), (_4289 == 107))) {
            _4411 = false;
            __defer_4384_4410 = true;
          } else {
            _4414 = false;
            _4415 = true;
          }
        } else {
          if (!(_4289 == 6)) {
            _4411 = false;
            __defer_4384_4410 = true;
          } else {
            _4414 = false;
            _4415 = true;
          }
        }
      }
    } else {
      _4411 = true;
      __defer_4384_4410 = true;
    }
    if (__defer_4384_4410) {
      _4414 = _4411;
      _4415 = (_4289 == 7);
    }
    _4420 = exp2(log2(float(_3874.w)) * 2.2f) * 1000.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    bool __branch_chain_4413;
    if (_3918) {
      __branch_chain_4413 = true;
    } else {
      _4423 = _moonDirection.y;
      if (_3917 > _4423) {
        __branch_chain_4413 = true;
      } else {
        __branch_chain_4413 = false;
      }
    }
    if (__branch_chain_4413) {
      _4426 = _sunDirection.x;
      _4427 = _sunDirection.z;
      _4432 = _4426;
      _4433 = _3917;
      _4434 = _4427;
    } else {
      _4429 = _moonDirection.x;
      _4430 = _moonDirection.z;
      _4432 = _4429;
      _4433 = _4423;
      _4434 = _4430;
    }
    _4435 = _4227 * _4231;
    _4436 = _4228 * _4231;
    _4437 = _4229 * _4231;
    _4438 = _4432 - _1078;
    _4439 = _4433 - _1079;
    _4440 = _4434 - _1080;
    _4442 = rsqrt(dot(float3(_4438, _4439, _4440), float3(_4438, _4439, _4440)));  // [sem: invLength]
    _4443 = _4442 * _4438;
    _4444 = _4442 * _4439;
    _4445 = _4442 * _4440;
    _4446 = dot(float3(float(select(_1718, _205, _3913)), float(select(_1718, _206, _3914)), float(select(_1718, _207, _3915))), float3(_4432, _4433, _4434));
    _4447 = dot(float3(_4324, _4325, _4326), float3(_4432, _4433, _4434));
    _4449 = saturate(dot(float3(_4324, _4325, _4326), float3(_1764, _1765, _1766)));  // [sem: expr_sat]
    _4451 = saturate(dot(float3(_4324, _4325, _4326), float3(_4443, _4444, _4445)));  // [sem: expr_sat]
    _4452 = dot(float3(_1764, _1765, _1766), float3(_4443, _4444, _4445));
    _4454 = saturate(dot(float3(_4432, _4433, _4434), float3(_4443, _4444, _4445)));  // [sem: expr_sat]
    _4455 = (_4361 == 66);
    _4456 = (_4289 == 52);
    _4457 = or(_4456, _4455);
    bool __defer_4431_4781 = false;
    if (_4457) {
      _4459 = max(0.05f, _4244);
      _4461 = _bevelParams.y;
      if (_4456) {
        _4465 = _globalLightParams.z;
        _4469 = _globalLightParams.w;
        _4474 = (((asfloat(_4465) * _4244) + _4461) + (asfloat(_4469) * float(_277)));
      } else {
        _4474 = _4461;
      }
      _4488 = _2681 + 1.0f;
      _4492 = (_1645 * 7.0f) + 1.0f;
      // [sem: _3__36__0__0__g_blueNoise_sampleLod]
      _4497 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((((dot(float3(_1073, _1074, _1075), float3(((_1649 * _3359) - (_1648 * _3360)), ((_1647 * _3360) - (_1649 * _3358)), ((_1648 * _3358) - (_1647 * _3359)))) * 2.0f) / _4488) * _4492), (((dot(float3(_1073, _1074, _1075), float3(_1647, _1648, _1649)) * 0.5f) / _4488) * _4492)), 0.0f);
      _4504 = saturate((_4244 * 2.0f) + (_1645 * 0.5f));  // [sem: expr_sat]
      _4505 = _4497.x * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4506 = _4497.y * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4507 = _4497.z * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4518 = dot(float3(_1647, _1648, _1649), float3(_4432, _4433, _4434));
      _4519 = dot(float3(_1647, _1648, _1649), float3(_1764, _1765, _1766));
      _4525 = cos(abs(asin(_4519) - asin(_4518)) * 0.5f);
      _4529 = _4432 - (_4518 * _1647);
      _4530 = _4433 - (_4518 * _1648);
      _4531 = _4434 - (_4518 * _1649);
      _4535 = _1764 - (_4519 * _1647);
      _4536 = _1765 - (_4519 * _1648);
      _4537 = _1766 - (_4519 * _1649);
      // [sem: invLength]
      _4544 = rsqrt((dot(float3(_4535, _4536, _4537), float3(_4535, _4536, _4537)) * dot(float3(_4529, _4530, _4531), float3(_4529, _4530, _4531))) + 0.0001f) * dot(float3(_4529, _4530, _4531), float3(_4535, _4536, _4537));
      _4548 = sqrt(saturate((_4544 * 0.5f) + 0.5f));
      _4553 = _debugNormal.x;
      _4555 = _debugNormal.y;
      _4557 = _4459 * _4459;
      _4559 = _globalLightParams.y;
      _4564 = _variableRateShadingParams.z;
      _4566 = saturate(_4564 * _4557);  // [sem: expr_sat]
      _4567 = _variableRateShadingParams.w;
      _4569 = saturate(_4567 * _4557);  // [sem: expr_sat]
      _4570 = _4459 * 0.4f;
      _4571 = log2(_4234);
      _4572 = log2(_4235);
      _4573 = log2(_4236);
      _4577 = _4519 + _4518;
      _4578 = _4577 - (_4553 * _4474);
      _4579 = _4548 * 1.4142135f;
      _4580 = saturate(asfloat(_4559) * _4557) * _4579;
      _4582 = (_4578 * _4578) * -0.5f;
      _4588 = exp2((_4582 / (_4580 * _4580)) * 1.442695f) / (_4580 * 2.5066283f);
      _4594 = 1.0f - sqrt(saturate((dot(float3(_1764, _1765, _1766), float3(_4432, _4433, _4434)) * 0.5f) + 0.5f));
      _4595 = _4594 * _4594;
      _4601 = (_4548 * 0.25f) * (((_4595 * _4595) * (_4594 * 0.9534794f)) + 0.046520565f);
      if (_4289 == 66) {
        _4604 = (_4570 * _4570) * _4579;
        _4616 = (((exp2((_4582 / (_4604 * _4604)) * 1.442695f) / (_4604 * 2.5066283f)) + _4588) * _4601);
      } else {
        _4616 = (_4601 * _4588);
      }
      _4620 = _4577 - _4474;
      _4629 = 1.0f / ((1.19f / _4525) + (_4525 * 0.36f));
      _4634 = ((_4629 * (0.6f - (_4544 * 0.8f))) + 1.0f) * _4548;
      _4640 = 1.0f - (sqrt(saturate(1.0f - (_4634 * _4634))) * _4525);
      _4641 = _4640 * _4640;
      _4645 = 0.9534794f - ((_4641 * _4641) * (_4640 * 0.9534794f));
      _4646 = _4629 * _4634;
      _4651 = (sqrt(1.0f - (_4646 * _4646)) * 0.5f) / _4525;
      _4663 = ((_4645 * _4645) * (exp2((((_4620 * _4620) * -0.5f) / (_4566 * _4566)) * 1.442695f) / (_4566 * 2.5066283f))) * exp2(-5.741926f - (_4544 * 5.265837f));
      _4667 = _4577 - (_4555 * _4474);
      _4677 = 1.0f - (_4525 * 0.5f);
      _4678 = _4677 * _4677;
      _4682 = (_4678 * _4678) * (0.9534794f - (_4525 * 0.4767397f));
      _4684 = 0.9534794f - _4682;
      _4685 = 0.8f / _4525;
      _4701 = (((_4684 * _4684) * (_4682 + 0.046520565f)) * (exp2((((_4667 * _4667) * -0.5f) / (_4569 * _4569)) * 1.442695f) / (_4569 * 2.5066283f))) * exp2((_4544 * 24.525816f) + -24.208424f);
      _4708 = saturate(_4447);  // [sem: _4447_sat]
      _4718 = -0.0f - _4708;
      _4729 = saturate((_4447 + 1.0f) * 0.25f);  // [sem: expr_sat]
      _4734 = max(0.001f, dot(float3(_4234, _4235, _4236), float3(0.3f, 0.59f, 0.11f)));
      _4753 = ((((1.0f - abs(_4447)) - _4729) * 0.33f) + _4729) * 0.07957747f;
      _4755 = (exp2(log2(_4234 / _4734) * (1.0f - _3879)) * _4753) * sqrt(_4234);
      _4757 = (exp2(log2(_4235 / _4734) * (1.0f - _3880)) * _4753) * sqrt(_4235);
      _4759 = (exp2(log2(_4236 / _4734) * (1.0f - _3881)) * _4753) * sqrt(_4236);
      _4766 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4701 * exp2(log2(exp2(_4571)) * _4685)) + (_4663 * exp2(_4651 * _4571))) * _4718)))));
      _4767 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4701 * exp2(log2(exp2(_4572)) * _4685)) + (_4663 * exp2(_4651 * _4572))) * _4718)))));
      _4768 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4701 * exp2(log2(exp2(_4573)) * _4685)) + (_4663 * exp2(_4651 * _4573))) * _4718)))));
      _4778 = -0.0f - min(0.0f, ((_3879 * 0.31830987f) * min(0.0f, (-0.0f - ((_4616 * (lerp(_4505, 1.0f, _4504))) * _4708)))));
      _4779 = -0.0f - min(0.0f, ((_3880 * 0.31830987f) * min(0.0f, (-0.0f - ((_4616 * (lerp(_4506, 1.0f, _4504))) * _4708)))));
      _4780 = -0.0f - min(0.0f, ((_3881 * 0.31830987f) * min(0.0f, (-0.0f - ((_4616 * (lerp(_4507, 1.0f, _4504))) * _4708)))));
      if (!_4455) {
        _4782 = _4766;
        _4783 = _4767;
        _4784 = _4768;
        _4785 = _4778;
        _4786 = _4779;
        _4787 = _4780;
        _4788 = _4755;
        _4789 = _4757;
        _4790 = _4759;
        __defer_4431_4781 = true;
      } else {
        _5246 = _4452;
        _5247 = _4451;
        _5248 = _4766;
        _5249 = _4767;
        _5250 = _4768;
        _5251 = _4778;
        _5252 = _4779;
        _5253 = _4780;
        _5254 = _4755;
        _5255 = _4757;
        _5256 = _4759;
      }
    } else {
      _4782 = 0.0f;
      _4783 = 0.0f;
      _4784 = 0.0f;
      _4785 = 0.0f;
      _4786 = 0.0f;
      _4787 = 0.0f;
      _4788 = 0.0f;
      _4789 = 0.0f;
      _4790 = 0.0f;
      __defer_4431_4781 = true;
    }
    if (__defer_4431_4781) {
      if (!_4456) {
        _4792 = (_4289 == 33);
        _4793 = (_4289 == 53);
        _4794 = or(_4792, _4793);
        bool __defer_4791_4961 = false;
        if (_4794) {
          _4801 = _effectiveMetallicForVelvet;
          _4809 = (saturate(_4446) * 0.31830987f) * (((saturate(1.0f - _4801) + -1.0f) * _4293) + 1.0f);
          _4815 = max(dot(float3(_4234, _4235, _4236), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _4816 = sqrt(_4234);
          _4817 = sqrt(_4235);
          _4818 = sqrt(_4236);
          _4819 = _4816 - _4815;
          _4820 = _4817 - _4815;
          _4821 = _4818 - _4815;
          _4828 = saturate(1.0f - (pow(_4449, 4.0f)));  // [sem: expr_sat]
          _4841 = (((_4820 * _4290) + _4815) + ((_4820 * (_4293 - _4290)) * _4828)) * _4291;
          _4844 = saturate(1.0f - saturate(_4452));  // [sem: expr_sat]
          _4845 = _4844 * _4844;
          _4847 = (_4845 * _4845) * _4844;
          _4850 = _4847 * saturate(_4841 * 50.0f);
          _4851 = 1.0f - _4847;
          _4852 = _4851 * _4291;
          _4856 = (_4852 * (((_4819 * _4290) + _4815) + (_4828 * (_4819 * (_4293 - _4290))))) + _4850;
          _4857 = (_4851 * _4841) + _4850;
          _4858 = (_4852 * (((_4821 * _4290) + _4815) + ((_4821 * (_4293 - _4290)) * _4828))) + _4850;
          _4859 = min(_4451, 0.9999f);
          _4860 = _4859 * _4859;
          _4861 = 1.0f - _4860;
          _4873 = (((exp2(((-0.0f - _4860) / (_4861 * _4389)) * 1.442695f) * 4.0f) / (_4861 * _4861)) + 1.0f) / ((_4389 * 12.566371f) + 3.1415927f);
          _4877 = ((_4449 + _4447) - (_4449 * _4447)) * 4.0f;
          _4881 = (_4856 * _4873) / _4877;
          _4882 = (_4857 * _4873) / _4877;
          _4883 = (_4858 * _4873) / _4877;
          _4884 = 1.0f - _4388;
          _4896 = (((_4451 * _4389) - _4451) * _4451) + 1.0f;
          _4900 = (_4389 / ((_4896 * _4896) * 3.1415927f)) * (0.5f / ((((_4449 * _4884) + _4388) * _4446) + (_4449 * ((_4446 * _4884) + _4388))));
          _4916 = saturate(_4447);  // [sem: _4447_sat]
          _4921 = (_4292 * 1.5f) + 2.5f;
          _4922 = _4921 * _4921;
          _4932 = (max(0.0f, (0.3f - _4446)) * 0.25f) * ((exp2(_4922 * -0.48089835f) * 3.0f) + exp2(_4922 * -1.442695f));
          _4957 = (((1.0f - _4293) * 0.4774648f) * saturate(_4292)) * saturate((pow(_4451, 4.0f)) * exp2(log2(saturate(1.0f - abs(_4446))) * 3.0f));
          _4962 = (_4957 * _4816);
          _4963 = (_4957 * _4817);
          _4964 = (_4957 * _4818);
          _4965 = ((((max((_4900 * _4856), 0.0f) - _4881) * _4290) + _4881) * _4916);
          _4966 = ((((max((_4900 * _4857), 0.0f) - _4882) * _4290) + _4882) * _4916);
          _4967 = ((((max((_4900 * _4858), 0.0f) - _4883) * _4290) + _4883) * _4916);
          _4968 = (((_4816 * _3879) * _4932) + _4809);
          _4969 = (((_4817 * _3880) * _4932) + _4809);
          _4970 = (((_4818 * _3881) * _4932) + _4809);
          __defer_4791_4961 = true;
        } else {
          if (or((_4446 > 0.0f), (_4447 > 0.0f))) {
            _4962 = 0.0f;
            _4963 = 0.0f;
            _4964 = 0.0f;
            _4965 = 0.0f;
            _4966 = 0.0f;
            _4967 = 0.0f;
            _4968 = 0.0f;
            _4969 = 0.0f;
            _4970 = 0.0f;
            __defer_4791_4961 = true;
          } else {
            _5246 = _4452;
            _5247 = _4451;
            _5248 = _4782;
            _5249 = _4783;
            _5250 = _4784;
            _5251 = _4785;
            _5252 = _4786;
            _5253 = _4787;
            _5254 = _4788;
            _5255 = _4789;
            _5256 = _4790;
          }
        }
        if (__defer_4791_4961) {
          if (!_4792) {
            bool __defer_4971_5133 = false;
            if (_4793) {
              _5134 = _4785;
              _5135 = _4786;
              _5136 = _4787;
              _5137 = _4788;
              _5138 = _4789;
              _5139 = _4790;
              __defer_4971_5133 = true;
            } else {
              _4973 = saturate(_4446);  // [sem: _4446_sat]
              _4974 = 1.0f - _4389;
              _4975 = 1.0f - _4454;
              _4976 = _4975 * _4975;
              _4979 = ((_4976 * _4976) * _4975) + _4454;
              _4980 = 1.0f - _4973;
              _4981 = _4980 * _4980;
              _4986 = 1.0f - _4449;
              _4987 = _4986 * _4986;
              _5014 = (_4973 * 0.31830987f) * ((((_4454 * ((((_4974 * 34.5f) + -59.0f) * _4974) + 24.5f)) * exp2(-0.0f - (max(((_4974 * 73.2f) + -21.2f), 8.9f) * sqrt(_4451)))) + _4979) + ((((1.0f - ((_4981 * _4981) * (_4980 * 0.75f))) * (1.0f - ((_4987 * _4987) * (_4986 * 0.75f)))) - _4979) * saturate((_4974 * 2.2f) + -0.5f)));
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
              //               never reaches; (_4457 && !_4794) is that clone's condition and keeps the hook off here
              //               as before.
              if (FOLIAGE_TRANSMISSION > 0.0f && (_4457 && !_4794) && (((uint)(_118 - 12) < 7u))) {
                // 2.04.00 port: the native no longer keeps the base (pre-puddle) normal in a named float3;
                //              it reads it inline in the raw N.L above. Rebuild it from the same select so the
                //              transmission term keeps the base normal that _4446 was derived from.
                float3 _rndx_ftBaseN = float3(float(select(_1718, _205, _3913)), float(select(_1718, _206, _3914)), float(select(_1718, _207, _3915)));
                FoliageTransmissionResult _rndx_ftResult = FoliageTransmission(
                    float3(_1764, _1765, _1766),
                    float3(_4432, _4433, _4434),
                    _rndx_ftBaseN,
                    _4446,
                    float3(_4234, _4235, _4236),
                    float3(_4209, _4210, _4211),
                    float3(_4435, _4436, _4437),
                    FOLIAGE_TRANSMISSION_THICKNESS);
                _rndx_foliageTransR = _rndx_ftResult.transmission.x;
                _rndx_foliageTransG = _rndx_ftResult.transmission.y;
                _rndx_foliageTransB = _rndx_ftResult.transmission.z;
                if (_rndx_ftResult.diffuseScale > 0.0f) {
                  _5014 *= _rndx_ftResult.diffuseScale;
                } else {
                  float _rndx_wrap = 0.25f * (1.0f - FOLIAGE_TRANSMISSION_THICKNESS);
                  _5014 = max(0.0f, (_4446 + _rndx_wrap) / (1.0f + _rndx_wrap)) * 0.31830987334251404f * 0.75f;
                }
              }
              // RenoDX: <<< [Patch: FoliageTransmission]
              _5017 = saturate(1.0f - saturate(_4452));  // [sem: expr_sat]
              _5018 = _5017 * _5017;
              _5020 = (_5018 * _5018) * _5017;
              _5023 = _5020 * saturate(_4386 * 50.0f);
              _5024 = 1.0f - _5020;
              _5028 = (_5024 * _4385) + _5023;
              _5029 = (_5024 * _4386) + _5023;
              _5030 = (_5024 * _4387) + _5023;
              if (!(_4289 == 29)) {
                _5032 = saturate(_4447);  // [sem: _4447_sat]
                _5033 = 1.0f - _4388;
                _5045 = (((_4451 * _4389) - _4451) * _4451) + 1.0f;
                _5049 = (_4389 / ((_5045 * _5045) * 3.1415927f)) * (0.5f / ((((_4449 * _5033) + _4388) * _4447) + (_4449 * ((_4447 * _5033) + _4388))));
                _5060 = (max((_5049 * _5028), 0.0f) * _5032);
                _5061 = (max((_5049 * _5029), 0.0f) * _5032);
                _5062 = (max((_5049 * _5030), 0.0f) * _5032);
              } else {
                _5060 = 0.0f;
                _5061 = 0.0f;
                _5062 = 0.0f;
              }
              bool __defer_5059_5105 = false;
              bool __defer_5059_5100 = false;
              if (_4362) {
                if (_4289 == 65) {
                  _5106 = _5060;
                  _5107 = _5061;
                  _5108 = _5062;
                  __defer_5059_5105 = true;
                } else {
                  _5070 = 1.0f - _4394;
                  _5082 = (((_4451 * _4395) - _4451) * _4451) + 1.0f;
                  _5086 = (_4395 / ((_5082 * _5082) * 3.1415927f)) * (0.5f / ((((_4449 * _5070) + _4394) * _4447) + (_4449 * ((_4447 * _5070) + _4394))));
                  _5093 = saturate(_4447) * 0.39990234f;
                  _5101 = ((max((_5086 * _5028), 0.0f) * _5093) + (_5060 * 0.60009766f));
                  _5102 = ((max((_5086 * _5029), 0.0f) * _5093) + (_5061 * 0.60009766f));
                  _5103 = ((max((_5086 * _5030), 0.0f) * _5093) + (_5062 * 0.60009766f));
                  __defer_5059_5100 = true;
                }
              } else {
                _5101 = _5060;
                _5102 = _5061;
                _5103 = _5062;
                __defer_5059_5100 = true;
              }
              if (__defer_5059_5100) {
                if (_4289 == 65) {
                  _5106 = _5101;
                  _5107 = _5102;
                  _5108 = _5103;
                  __defer_5059_5105 = true;
                } else {
                  _5134 = _5101;
                  _5135 = _5102;
                  _5136 = _5103;
                  _5137 = _5014;
                  _5138 = _5014;
                  _5139 = _5014;
                  __defer_4971_5133 = true;
                }
              }
              if (__defer_5059_5105) {
                _5110 = _exposure2.x;
                _5111 = max(1e-06f, _5110);
                _5120 = ((_4973 * 50.265484f) * (pow(_4449, 16.0f))) / (((_5111 * _5111) * 1e+06f) + 1.0f);
                _5207 = ((((_5120 * _4234) - _5014) * _4288) + _5014);
                _5208 = ((((_5120 * _4235) - _5014) * _4288) + _5014);
                _5209 = ((((_5120 * _4236) - _5014) * _4288) + _5014);
                _5210 = _4452;
                _5211 = _4451;
                _5212 = _5106;
                _5213 = _5107;
                _5214 = _5108;
              }
            }
            if (__defer_4971_5133) {
              if (or(_4327, (_4289 == 54))) {
                _5144 = dot(float3(_1764, _1765, _1766), float3(_4324, _4325, _4326)) * 2.0f;
                _5148 = _1764 - (_5144 * _4324);
                _5149 = _1765 - (_5144 * _4325);
                _5150 = _1766 - (_5144 * _4326);
                _5151 = _4432 - _5148;
                _5152 = _4433 - _5149;
                _5153 = _4434 - _5150;
                _5155 = rsqrt(dot(float3(_5151, _5152, _5153), float3(_5151, _5152, _5153)));  // [sem: invLength]
                _5156 = _5151 * _5155;
                _5157 = _5152 * _5155;
                _5158 = _5153 * _5155;
                _5159 = -0.0f - _5148;
                _5160 = -0.0f - _5149;
                _5161 = -0.0f - _5150;
                _5163 = saturate(dot(float3(_4324, _4325, _4326), float3(_5159, _5160, _5161)));  // [sem: expr_sat]
                _5165 = saturate(dot(float3(_4324, _4325, _4326), float3(_5156, _5157, _5158)));  // [sem: expr_sat]
                _5167 = saturate(_4447);  // [sem: _4447_sat]
                _5178 = 1.0f - ((_5165 * _5165) * 0.9f);
                _5181 = (0.03183099f / (_5178 * _5178)) * (0.5f / ((((_5163 * 0.9f) + 0.1f) * _4447) + (_5163 * ((_4447 * 0.9f) + 0.1f))));
                _5207 = _5137;
                _5208 = _5138;
                _5209 = _5139;
                _5210 = dot(float3(_5159, _5160, _5161), float3(_5156, _5157, _5158));
                _5211 = _5165;
                _5212 = (((float(half(max((_5181 * _4234), 0.0f) * _5167)) - _5134) * 0.875f) + _5134);
                _5213 = (((float(half(max((_5181 * _4235), 0.0f) * _5167)) - _5135) * 0.875f) + _5135);
                _5214 = (((float(half(max((_5181 * _4236), 0.0f) * _5167)) - _5136) * 0.875f) + _5136);
              } else {
                _5207 = _5137;
                _5208 = _5138;
                _5209 = _5139;
                _5210 = _4452;
                _5211 = _4451;
                _5212 = _5134;
                _5213 = _5135;
                _5214 = _5136;
              }
            }
          } else {
            _5207 = _4788;
            _5208 = _4789;
            _5209 = _4790;
            _5210 = _4452;
            _5211 = _4451;
            _5212 = _4785;
            _5213 = _4786;
            _5214 = _4787;
          }
          _5236 = select(_4794, _4965, _5212) * _3879;
          _5237 = select(_4794, _4966, _5213) * _3880;
          _5238 = select(_4794, _4967, _5214) * _3881;
          _5246 = _5210;
          _5247 = _5211;
          _5248 = select(_4794, 0.0f, _4782);
          _5249 = select(_4794, 0.0f, _4783);
          _5250 = select(_4794, 0.0f, _4784);
          _5251 = select(_4794, (_5236 + _4962), _5236);
          _5252 = select(_4794, (_5237 + _4963), _5237);
          _5253 = select(_4794, (_5238 + _4964), _5238);
          _5254 = (select(_4794, _4968, (-0.0f - min(-0.0f, (-0.0f - _5207)))) * _3879);
          _5255 = (select(_4794, _4969, (-0.0f - min(-0.0f, (-0.0f - _5208)))) * _3880);
          _5256 = (select(_4794, _4970, (-0.0f - min(-0.0f, (-0.0f - _5209)))) * _3881);
        }
      } else {
        _5246 = _4452;
        _5247 = _4451;
        _5248 = _4782;
        _5249 = _4783;
        _5250 = _4784;
        _5251 = _4785;
        _5252 = _4786;
        _5253 = _4787;
        _5254 = _4788;
        _5255 = _4789;
        _5256 = _4790;
      }
    }
    if (_4415) {
      _5260 = max(0.0f, (0.3f - _4446)) * 0.23190688f;
      _5268 = ((_5260 * _3879) + _5254);
      _5269 = ((_5260 * _3880) + _5255);
      _5270 = ((_5260 * _3881) + _5256);
    } else {
      _5268 = _5254;
      _5269 = _5255;
      _5270 = _5256;
    }
    if (_4296) {
      _5274 = max(0.0f, (0.3f - _4446)) * 0.23190688f;
      _5282 = ((_5274 * _3879) + _5268);
      _5283 = ((_5274 * _3880) + _5269);
      _5284 = ((_5274 * _3881) + _5270);
    } else {
      _5282 = _5268;
      _5283 = _5269;
      _5284 = _5270;
    }
    _5286 = 1.0f - (_5246 * 0.85f);
    bool __defer_5281_5642 = false;
    bool __defer_5281_5623 = false;
    if (_4362) {
      _5290 = max(4.0f, _4420);
      _5291 = _5290 * _5290;
      _5293 = exp2(_5291 * -225.4211f);
      _5298 = exp2(_5291 * -29.807749f);
      _5306 = exp2(_5291 * -7.7149463f);
      _5312 = exp2(_5291 * -2.5444357f);
      _5314 = _5312 * 0.007f;
      _5319 = exp2(_5291 * -0.72497237f);
      _5334 = saturate(dot(float3(_4432, _4433, _4434), float3((-0.0f - _3358), (-0.0f - _3359), (-0.0f - _3360))) + 0.3f) * 0.31830987f;
      _5624 = _3879;
      _5625 = _3880;
      _5626 = _3881;
      _5627 = _5248;
      _5628 = _5249;
      _5629 = _5250;
      _5630 = ((_5334 * ((((((_5298 * 0.1f) + (_5293 * 0.233f)) + (_5306 * 0.118f)) + (_5312 * 0.113f)) + (_5319 * 0.358f)) + (exp2(_5291 * -0.19469568f) * 0.078f))) + _5282);
      _5631 = ((_5334 * (((((_5298 * 0.336f) + (_5293 * 0.455f)) + (_5306 * 0.198f)) + _5314) + (_5319 * 0.004f))) + _5283);
      _5632 = ((_5334 * (((_5298 * 0.344f) + (_5293 * 0.649f)) + _5314)) + _5284);
      __defer_5281_5623 = true;
    } else {
      if (_4457) {
        _5344 = dot(float3(_4234, _4235, _4236), float3(0.212671f, 0.71516f, 0.072169f)) * _4233;
        _5347 = _5344 + (_1699 - (_5344 * _1699));
        _5349 = saturate(_122 + -7.0f);  // [sem: expr_sat]
        _5365 = (((pow(_3879, 1.2f)) - _3879) * _5349) + _3879;
        _5366 = (((pow(_3880, 1.2f)) - _3880) * _5349) + _3880;
        _5367 = (((pow(_3881, 1.2f)) - _3881) * _5349) + _3881;
        _5373 = saturate(abs(dot(float3(_4432, _4433, _4434), float3(_1647, _1648, _1649))));  // [sem: expr_sat]
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _5382 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5373, _4244, saturate(sqrt(sqrt(_4234)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _5385 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5373, _4244, saturate(sqrt(sqrt(_4235)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _5388 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5373, _4244, saturate(sqrt(sqrt(_4236)))), 0.0f);
        _5397 = min(0.99f, _5382.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5398 = min(0.99f, _5385.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5399 = min(0.99f, _5388.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5400 = min(0.99f, _5382.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5401 = min(0.99f, _5385.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5402 = min(0.99f, _5388.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5403 = _5397 * _5397;
        _5404 = _5398 * _5398;
        _5405 = _5399 * _5399;
        _5406 = _5400 * _5400;
        _5407 = _5401 * _5401;
        _5408 = _5402 * _5402;
        _5409 = _5406 * _5400;
        _5410 = _5407 * _5401;
        _5411 = _5408 * _5402;
        _5412 = 1.0f - _5403;
        _5413 = 1.0f - _5404;
        _5414 = 1.0f - _5405;
        _5424 = _5412 * _5412;
        _5425 = _5413 * _5413;
        _5426 = _5414 * _5414;
        _5427 = _5424 * _5412;
        _5428 = _5425 * _5413;
        _5429 = _5426 * _5414;
        _5437 = min(max(_4244, 0.18f), 0.6f);
        _5438 = _5437 * _5437;
        _5439 = _5438 * 0.25f;
        _5440 = _5438 * 4.0f;
        _5442 = (_5398 + _5397) + _5399;
        _5443 = _5397 / _5442;
        _5444 = _5398 / _5442;
        _5445 = _5399 / _5442;
        _5446 = dot(float3(_5438, _5439, _5440), float3(_5443, _5444, _5445));
        _5447 = _5446 * _5446;
        _5451 = (asin(min(max(dot(float3(_1647, _1648, _1649), float3(_1764, _1765, _1766)), -1.0f), 1.0f)) + asin(min(max(dot(float3(_1647, _1648, _1649), float3(_4432, _4433, _4434)), -1.0f), 1.0f))) * 0.5f;
        _5452 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_5443, _5444, _5445));
        _5462 = _5452 * _5452;
        _5485 = (_5401 + _5400) + _5402;
        _5489 = dot(float3(_5438, _5439, _5440), float3((_5400 / _5485), (_5401 / _5485), (_5402 / _5485)));
        _5493 = sqrt((_5489 * _5489) + (_5447 * 2.0f));
        _5511 = (_5489 * 3.0f) + (_5446 * 2.0f);
        _5518 = (((_5409 + _5400) * ((_5403 * 0.7f) + 1.0f)) * _5493) / ((_5511 * _5409) + _5400);
        _5519 = (((_5410 + _5401) * ((_5404 * 0.7f) + 1.0f)) * _5493) / ((_5511 * _5410) + _5401);
        _5520 = (((_5411 + _5402) * ((_5405 * 0.7f) + 1.0f)) * _5493) / ((_5511 * _5411) + _5402);
        _5524 = _5451 - (((_5462 * (((_5403 * 4.0f) * _5406) + (_5424 * 2.0f))) * (1.0f - ((_5406 * 2.0f) / _5424))) / _5427);
        _5531 = _5451 - (((_5462 * (((_5404 * 4.0f) * _5407) + (_5425 * 2.0f))) * (1.0f - ((_5407 * 2.0f) / _5425))) / _5428);
        _5538 = _5451 - (((_5462 * (((_5405 * 4.0f) * _5408) + (_5426 * 2.0f))) * (1.0f - ((_5408 * 2.0f) / _5426))) / _5429);
        _5546 = (1.0f - _1645) * 2.1f;
        _5567 = (_1645 * 0.31830987f) * saturate(_4446);
        _5624 = _5365;
        _5625 = _5366;
        _5626 = _5367;
        _5627 = (((_5347 * _4435) * _5365) * ((((((_5409 * _5403) / _5427) + ((_5400 * _5403) / _5412)) * _5546) * exp2((((_5524 * _5524) * -0.5f) / ((_5518 * _5518) + _5447)) * 1.442695f)) + _5248));
        _5628 = (((_5347 * _4436) * _5366) * ((((((_5410 * _5404) / _5428) + ((_5401 * _5404) / _5413)) * _5546) * exp2((((_5531 * _5531) * -0.5f) / ((_5519 * _5519) + _5447)) * 1.442695f)) + _5249));
        _5629 = (((_5347 * _4437) * _5367) * ((((((_5411 * _5405) / _5429) + ((_5402 * _5405) / _5414)) * _5546) * exp2((((_5538 * _5538) * -0.5f) / ((_5520 * _5520) + _5447)) * 1.442695f)) + _5250));
        _5630 = (_5567 * _5365);
        _5631 = (_5567 * _5366);
        _5632 = (_5567 * _5367);
        __defer_5281_5623 = true;
      } else {
        if (_4414) {
          if (_4289 == 97) {
            _5643 = ((_5251 * _4435) * _3879);
            _5644 = ((_5252 * _4436) * _3880);
            _5645 = ((_5253 * _4437) * _3881);
            _5646 = (_5282 * _4435);
            _5647 = (_5283 * _4436);
            _5648 = (_5284 * _4437);
            _5649 = _5248;
            _5650 = _5249;
            _5651 = _5250;
            _5652 = _3879;
            _5653 = _3880;
            _5654 = _3881;
            __defer_5281_5642 = true;
          } else {
            if ((uint)((int)(_4289) + (int)(-105)) < (uint)2) {
              _5784 = (_5282 * _4435);
              _5785 = (_5283 * _4436);
              _5786 = (_5284 * _4437);
              _5787 = _5248;
              _5788 = _5249;
              _5789 = _5250;
              _5790 = ((_5251 * _4435) * _3879);
              _5791 = ((_5252 * _4436) * _3880);
              _5792 = ((_5253 * _4437) * _3881);
            } else {
              if (!(_4420 >= 999.9f)) {
                _5598 = ((max(0.002f, _4420) * 0.4f) / ((_4288 * 100.0f) + 0.1f));
              } else {
                _5598 = 1000.0f;
              }
              _5599 = _5598 * _5598;
              _5609 = (((_4288 * 0.25f) * (0.022082746f / (_5286 * _5286))) * max(0.0f, (0.3f - _4446))) * ((exp2(_5599 * -0.48089835f) * 3.0f) + exp2(_5599 * -1.442695f));
              _5624 = _3879;
              _5625 = _3880;
              _5626 = _3881;
              _5627 = _5248;
              _5628 = _5249;
              _5629 = _5250;
              _5630 = (_5609 + _5282);
              _5631 = (_5609 + _5283);
              _5632 = (_5609 + _5284);
              __defer_5281_5623 = true;
            }
          }
        } else {
          _5624 = _3879;
          _5625 = _3880;
          _5626 = _3881;
          _5627 = _5248;
          _5628 = _5249;
          _5629 = _5250;
          _5630 = _5282;
          _5631 = _5283;
          _5632 = _5284;
          __defer_5281_5623 = true;
        }
      }
    }
    if (__defer_5281_5623) {
      _5633 = _5630 * _4435;
      _5634 = _5631 * _4436;
      _5635 = _5632 * _4437;
      _5637 = (_5251 * _4435) * _5624;
      _5639 = (_5252 * _4436) * _5625;
      _5641 = (_5253 * _4437) * _5626;
      if (_4391) {
        _5643 = _5637;
        _5644 = _5639;
        _5645 = _5641;
        _5646 = _5633;
        _5647 = _5634;
        _5648 = _5635;
        _5649 = _5627;
        _5650 = _5628;
        _5651 = _5629;
        _5652 = _5624;
        _5653 = _5625;
        _5654 = _5626;
        __defer_5281_5642 = true;
      } else {
        _5784 = _5633;
        _5785 = _5634;
        _5786 = _5635;
        _5787 = _5627;
        _5788 = _5628;
        _5789 = _5629;
        _5790 = _5637;
        _5791 = _5639;
        _5792 = _5641;
      }
    }
    if (__defer_5281_5642) {
      if (and((_122 < 1000.0f), (_3866 == 0.0h))) {
        if (!(abs(_3359) > 0.99f)) {
          _5662 = -0.0f - _3360;
          _5664 = rsqrt(dot(float3(_5662, 0.0f, _3358), float3(_5662, 0.0f, _3358)));  // [sem: invLength]
          _5668 = (_5664 * _5662);
          _5669 = (_5664 * _3358);
        } else {
          _5668 = 1.0f;
          _5669 = 0.0f;
        }
        _5671 = -0.0f - (_3359 * _5669);
        _5674 = (_5669 * _3358) - (_5668 * _3360);
        _5675 = _5668 * _3359;
        _5677 = rsqrt(dot(float3(_5671, _5674, _5675), float3(_5671, _5674, _5675)));  // [sem: invLength]
        // [sem: _3__36__0__0__g_blueNoise_sampleLod]
        _5685 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5668, 0.0f, _5669), float3(_4021, _4022, _4024)), dot(float3((_5677 * _5671), (_5674 * _5677), (_5677 * _5675)), float3(_4021, _4022, _4024))), 0.0f);
        _5689 = _5685.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5690 = _5685.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5691 = _5685.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5693 = rsqrt(dot(float3(_5689, _5690, _5691), float3(_5689, _5690, _5691)));  // [sem: invLength]
        _5697 = (_5689 * _5693) + _4324;
        _5698 = (_5690 * _5693) + _4325;
        _5699 = (_5691 * _5693) + _4326;
        _5701 = rsqrt(dot(float3(_5697, _5698, _5699), float3(_5697, _5698, _5699)));  // [sem: invLength]
        _5702 = _5697 * _5701;
        _5703 = _5698 * _5701;
        _5704 = _5699 * _5701;
        _5716 = abs(((_103 * 2.0f) * _4305) + -1.0f);
        _5717 = abs(1.0f - ((_104 * 2.0f) * _4306));
        _5720 = saturate(_5716 * _5716);  // [sem: expr_sat]
        _5721 = saturate(_5717 * _5717);  // [sem: expr_sat]
        _5735 = dot(float3((-0.0f - _5702), (-0.0f - _5703), (-0.0f - _5704)), float3(_4432, _4433, _4434));
        _5737 = saturate(dot(float3(_5702, _5703, _5704), float3(_1764, _1765, _1766)));  // [sem: expr_sat]
        _5739 = saturate(1.0f - _5246);  // [sem: expr_sat]
        _5740 = _5739 * _5739;
        _5742 = (_5740 * _5740) * _5739;
        _5758 = 1.0f - ((_5247 * _5247) * 0.9999f);
        _5765 = (max((((3.1830987e-05f / (_5758 * _5758)) * (0.5f / ((((_5737 * 0.9999f) + 0.0001f) * _5735) + (_5737 * ((_5735 * 0.9999f) + 0.0001f))))) * (lerp(_5742, 1.0f, 0.08f))), 0.0f) * saturate(_5735)) + (exp2(log2(saturate(dot(float3(_1764, _1765, _1766), float3(_5702, _5703, _5704)))) * 1024.0f) * 50.0f);
        // [sem: expr_sat]
        _5770 = saturate(1.0f - (_122 * 0.001f)) * ((1.0f - ((_5721 * _5721) * (3.0f - (_5721 * 2.0f)))) * (1.0f - ((_5720 * _5720) * (3.0f - (_5720 * 2.0f)))));
        _5784 = _5646;
        _5785 = _5647;
        _5786 = _5648;
        _5787 = _5649;
        _5788 = _5650;
        _5789 = _5651;
        _5790 = ((((_5770 * _4435) * _5652) * _5765) + _5643);
        _5791 = ((((_5770 * _4436) * _5653) * _5765) + _5644);
        _5792 = ((((_5770 * _4437) * _5654) * _5765) + _5645);
      } else {
        _5784 = _5646;
        _5785 = _5647;
        _5786 = _5648;
        _5787 = _5649;
        _5788 = _5650;
        _5789 = _5651;
        _5790 = _5643;
        _5791 = _5644;
        _5792 = _5645;
      }
    }
    _5799 = _5784 + _3867;
    _5800 = _5785 + _3868;
    _5801 = _5786 + _3869;
    // RenoDX: >>> [Patch: FoliageTransmission] [Version: 1.16.00]
    // Description: Adds the gated foliage transmission accumulated above to the three clean-decompile direct-diffuse outputs after all native component equations have completed. With the feature disabled the accumulators are zero, so this insertion is exactly neutral.
    _5799 += _rndx_foliageTransR;
    _5800 += _rndx_foliageTransG;
    _5801 += _rndx_foliageTransB;
    // RenoDX: <<< [Patch: FoliageTransmission]
    _5803 = _frameNumber.x;
    _5804 = (uint)((uint)(_5803)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_5804)) + (uint)((uint)(_100)))) | (int)((int)((uint)((uint)(_5804)) + (uint)((uint)(_102))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_100) >> 5), ((int)(_102) >> 5))] = float4((half)(half(_5799)), (half)(half(_5800)), (half)(half(_5801)), 1.0f);
    }
    _5819 = ((uint)(_4289 & 24) > (uint)23);
    if (_4365) {
      _5836 = saturate(exp2((_4360 * _4360) * (_122 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _5826 = _cavityParams.z;
      _5836 = select((_5826 > 0.0f), select(_187, 0.0f, _1758), 1.0f);  // [sem: expr_sat]
    }
    _5838 = _cavityParams.x;
    _5858 = _lightingParams.x;
    _5860 = _sunDirection.y;
    bool __branch_chain_5835;
    if (_5860 > 0.0f) {
      __branch_chain_5835 = true;
    } else {
      _5864 = _moonDirection.y;
      if (_5860 > _5864) {
        __branch_chain_5835 = true;
      } else {
        __branch_chain_5835 = false;
      }
    }
    if (__branch_chain_5835) {
      _5867 = _sunDirection.x;
      _5868 = _sunDirection.z;
      _5873 = _5867;
      _5874 = _5860;
      _5875 = _5868;
    } else {
      _5870 = _moonDirection.x;
      _5871 = _moonDirection.z;
      _5873 = _5870;
      _5874 = _5864;
      _5875 = _5871;
    }
    if (and((_1101 > 0.0f), (_4289 == 55))) {
      _5881 = saturate(dot(float3(_4272, _4273, _4274), float3(_1764, _1765, _1766)));  // [sem: expr_sat]
      _5884 = 1.0f - saturate(dot(float3(_3358, _3359, _3360), float3(_1764, _1765, _1766)));
      _5885 = _5884 * _5884;
      _5889 = (1.0f - ((_5885 * _5885) * _5884)) * 0.96f;
      _5896 = sqrt(((_5881 * _5881) * 0.354308f) + 0.645692f) * ((_1102 * 0.9071999f) + 0.898f);
      _5897 = _5896 * 2.2256844f;
      _5898 = _5896 * 1.9968051f;
      _5899 = _5896 * 1.805706f;
      _5900 = _5896 * 1.6498927f;
      _5917 = 8.570963f / _5896;
      _5918 = _5917 * 0.4493f;
      _5919 = _5917 * 0.5008f;
      _5920 = _5917 * 0.5538f;
      _5921 = _5917 * 0.6061f;
      _5922 = _5918 * abs(_5897 - floor(_5897 + 0.5f));
      _5923 = _5919 * abs(_5898 - floor(_5898 + 0.5f));
      _5924 = _5920 * abs(_5899 - floor(_5899 + 0.5f));
      _5925 = _5921 * abs(_5900 - floor(_5900 + 0.5f));
      _5926 = _5918 - _5922;
      _5927 = _5919 - _5923;
      _5928 = _5920 - _5924;
      _5929 = _5921 - _5925;
      _5954 = exp2((_5926 * _5926) * -1.442695f) + exp2((_5922 * _5922) * -1.442695f);
      _5955 = exp2((_5927 * _5927) * -1.442695f) + exp2((_5923 * _5923) * -1.442695f);
      _5956 = exp2((_5928 * _5928) * -1.442695f) + exp2((_5924 * _5924) * -1.442695f);
      _5957 = exp2((_5929 * _5929) * -1.442695f) + exp2((_5925 * _5925) * -1.442695f);
      _5970 = _5889 * _1101;
      _5971 = saturate((dot(float4(_5954, _5955, _5956, _5957), float4(0.0849f, -0.2691f, -0.1603f, 1.1939f)) * 0.5f) + 0.12f) * _5970;
      _5972 = saturate((dot(float4(_5954, _5955, _5956, _5957), float4(-0.1124f, 0.273f, 0.8151f, -0.1269f)) * 0.5f) + 0.12f) * _5970;
      _5973 = saturate((dot(float4(_5954, _5955, _5956, _5957), float4(0.8931f, 0.0966f, -0.1447f, 0.0074f)) * 0.5f) + 0.12f) * _5970;
      _5974 = _5873 - _1078;
      _5975 = _5874 - _1079;
      _5976 = _5875 - _1080;
      _5978 = rsqrt(dot(float3(_5974, _5975, _5976), float3(_5974, _5975, _5976)));  // [sem: invLength]
      _5983 = saturate(dot(float3(_4272, _4273, _4274), float3((_5978 * _5974), (_5978 * _5975), (_5978 * _5976))));  // [sem: expr_sat]
      _5985 = saturate(dot(float3(_4272, _4273, _4274), float3(_5873, _5874, _5875)));  // [sem: expr_sat]
      _5988 = 1.0f - ((_5983 * _5983) * 0.9919f);
      _5991 = (_5881 * 2.0f) * _5985;
      _6002 = 1.0f - saturate(dot(float3(_3358, _3359, _3360), float3(_5873, _5874, _5875)));
      _6003 = _6002 * _6002;
      _6009 = ((_5858 * 0.96f) * (((0.0012891551f / max(((((_5985 + _5881) - _5991) * 0.09f) + _5991), 1e-05f)) * _5985) / (_5988 * _5988))) * (1.0f - ((_6003 * _6003) * _6002));
      _6020 = saturate(0.9875406f - ((1.0f - _5881) * 0.00161676f)) * _5889;
      _6040 = ((1.0f - _5971) * _5799);
      _6041 = ((1.0f - _5972) * _5800);
      _6042 = ((1.0f - _5973) * _5801);
      _6043 = (((((_4227 * _3879) * _6009) + (_6020 * (max(_3584, 0.0f) / max(((_3575 * _2605) + _3576), 0.001f)))) * _5971) + _3584);
      _6044 = (((((_4228 * _3880) * _6009) + (_6020 * (max(_3586, 0.0f) / max(((_3575 * _2606) + _3576), 0.001f)))) * _5972) + _3586);
      _6045 = (((((_4229 * _3881) * _6009) + (_6020 * (max(_3588, 0.0f) / max(((_3575 * _2607) + _3576), 0.001f)))) * _5973) + _3588);
    } else {
      _6040 = _5799;
      _6041 = _5800;
      _6042 = _5801;
      _6043 = _3584;
      _6044 = _3586;
      _6045 = _3588;
    }
    _6047 = _underwaterLightExtinction;
    if (!(_6047 == 0.0f)) {
      _6051 = _atmosphereSeaBaseline;
      _6053 = _viewPos.y;
      _6054 = _underwaterExtinctionStartDepth;
      _6057 = _underwaterExtinctionEndDepth;
      _6063 = (-0.0f - saturate(((_6051 - _6054) - _6053) / (_6057 - _6054)));
    } else {
      _6063 = -0.0f;
    }
    _6065 = _underwatertExtinctionScale.x;
    _6069 = _exposure0.x;
    _6071 = _inverseExposureBoostMax;
    _6075 = exp2((((_6063 * _6047) * _6065) / min(_6071, max(1.0f, _6069))) * 1.442695f);
    _6088 = select(_4362, 1.0f, (select((_5838 == 0.0f), 1.0f, _5836) * select(and(_186, _5819), (1.0f - _1758), 1.0f)));
    _6092 = min(60000.0f, ((_6043 - min(0.0f, (-0.0f - (_5790 * _6075)))) * _6088));
    _6093 = min(60000.0f, ((_6044 - min(0.0f, (-0.0f - (_5791 * _6075)))) * _6088));
    _6094 = min(60000.0f, ((_6045 - min(0.0f, (-0.0f - (_5792 * _6075)))) * _6088));
    _6096 = _renderParams.x;
    _6097 = 1.0f - _6096;
    _6104 = half((_6096 * _4234) + _6097);
    _6105 = half((_6096 * _4235) + _6097);
    _6106 = half((_6096 * _4236) + _6097);
    _6107 = _4289 & -5;
    if (!or(((uint)((int)(_4289) + (int)(-53)) < (uint)2), (_6107 == 33))) {
      if (_6107 == 51) {
        _6123 = _3866;
        _6124 = saturate(((float(_6104) + float(_6105)) + float(_6106)) * 1.2f);  // [sem: expr_sat]
      } else {
        _6123 = _3866;
        _6124 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _6123 = 0.0h;
      _6124 = 1.0f;  // [sem: expr_sat]
    }
    _6125 = float(_6123);
    _6126 = float(_6104);
    _6127 = float(_6105);
    _6128 = float(_6106);
    _6134 = (0.7f / min(max(max(max(_6126, _6127), _6128), 0.01f), 0.7f)) * _6124;
    _6141 = ((_6134 * _6126) + -0.04f) * _6125;
    _6142 = ((_6134 * _6127) + -0.04f) * _6125;
    _6143 = ((_6134 * _6128) + -0.04f) * _6125;
    _6144 = _6141 + 0.04f;
    _6145 = _6142 + 0.04f;
    _6146 = _6143 + 0.04f;
    if (or(_4391, or(_4456, or(_4455, or((_4289 == 33), (_4289 == 53)))))) {
      // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
      _6158 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__3__40__0__0__g_samplerClamp, float2(min(0.99f, _1772), (1.0f - max(0.02f, float(_278)))), 0.0f);
      _6162 = _6158.x;
      _6163 = _6158.y;
    } else {
      _6162 = _3575;
      _6163 = _3576;
    }
    _6167 = (_6162 * _6144) + _6163;
    _6168 = (_6162 * _6145) + _6163;
    _6169 = (_6162 * _6146) + _6163;
    _6171 = (1.0f - _6162) - _6163;
    _6178 = ((0.96f - _6141) * 0.04761905f) + _6144;
    _6179 = ((0.96f - _6142) * 0.04761905f) + _6145;
    _6180 = ((0.96f - _6143) * 0.04761905f) + _6146;
    _6197 = saturate(1.0f - _3861);  // [sem: expr_sat]
    _6198 = (((_6167 * _6178) / (1.0f - (_6171 * _6178))) * _6171) * _6197;
    _6199 = (((_6168 * _6179) / (1.0f - (_6171 * _6179))) * _6171) * _6197;
    _6200 = (((_6169 * _6180) / (1.0f - (_6171 * _6180))) * _6171) * _6197;
    _6211 = float(1.0h - _6123);
    _6221 = half(((_6211 * _6126) * saturate((1.0f - _6167) - _6198)) + _6198);
    _6222 = half(((_6211 * _6127) * saturate((1.0f - _6168) - _6199)) + _6199);
    _6223 = half(((_6211 * _6128) * saturate((1.0f - _6169) - _6200)) + _6200);
    if (_4289 == 65) {
      _6232 = _exposure2.x;
      _6233 = max(1e-06f, _6232);
      _6241 = (exp2(log2(saturate(dot(float3(_4272, _4273, _4274), float3(_1764, _1765, _1766)))) * 16.0f) * 50.265484f) / (((_6233 * _6233) * 1e+06f) + 1.0f);
      _6258 = (((((float(_6221) * _6040) * _6241) - _6040) * _1722) + _6040);
      _6259 = (((((float(_6222) * _6041) * _6241) - _6041) * _1722) + _6041);
      _6260 = (((((float(_6223) * _6042) * _6241) - _6042) * _1722) + _6042);
    } else {
      _6258 = _6040;
      _6259 = _6041;
      _6260 = _6042;
    }
    _6262 = _renderParams2.x;
    if (and(_4362, (_6262 == 0.0f))) {
      _6276 = true;
      _6277 = (half)(exp2((half)((half)(log2(_6221)) * 0.5h)));
      _6278 = (half)(exp2((half)((half)(log2(_6222)) * 0.5h)));
      _6279 = (half)(exp2((half)((half)(log2(_6223)) * 0.5h)));
    } else {
      _6276 = false;
      _6277 = _6221;
      _6278 = _6222;
      _6279 = _6223;
    }
    _6280 = float(_6277);
    _6281 = float(_6278);
    _6282 = float(_6279);
    _6286 = (min(65535.0f, _5787) + _3870) + (_6280 * _6258);
    _6287 = (min(65535.0f, _5788) + _3871) + (_6281 * _6259);
    _6288 = (min(65535.0f, _5789) + _3872) + (_6282 * _6260);
    _6317 = exp2((saturate(_1103) * 20.0f) + -8.0f) + -0.00390625f;
    _6318 = _6317 * select((_1100 < 0.04045f), (_1100 * 0.07739938f), exp2(log2((_1100 + 0.055f) * 0.94786733f) * 2.4f));
    _6319 = _6317 * select((_1101 < 0.04045f), (_1101 * 0.07739938f), exp2(log2((_1101 + 0.055f) * 0.94786733f) * 2.4f));
    _6320 = _6317 * select((_1102 < 0.04045f), (_1102 * 0.07739938f), exp2(log2((_1102 + 0.055f) * 0.94786733f) * 2.4f));
    _6333 = ((_6318 * 0.61312f) + (_6319 * 0.33951f)) + (_6320 * 0.04737f);
    _6334 = ((_6318 * 0.0702f) + (_6319 * 0.91636f)) + (_6320 * 0.01345f);
    _6335 = ((_6318 * 0.02062f) + (_6319 * 0.10958f)) + (_6320 * 0.8698f);
    if (_1032) {
      _6341 = (_6333 + _6286);
      _6342 = (_6334 + _6287);
      _6343 = (_6335 + _6288);
    } else {
      _6341 = _6286;
      _6342 = _6287;
      _6343 = _6288;
    }
    _6353 = (_6341 * select(_6276, _6280, 1.0f)) + (_6125 * _6092);
    _6354 = (_6342 * select(_6276, _6281, 1.0f)) + (_6125 * _6093);
    _6355 = (_6343 * select(_6276, _6282, 1.0f)) + (_6125 * _6094);
    if (!or(or(or(_130, _132), _134), _136)) {
      _6357 = QuadReadLaneAt(_6353, 0);
      _6358 = QuadReadLaneAt(_6354, 0);
      _6359 = QuadReadLaneAt(_6355, 0);
      _6360 = QuadReadLaneAt(_6353, 1);
      _6361 = QuadReadLaneAt(_6354, 1);
      _6362 = QuadReadLaneAt(_6355, 1);
      _6366 = QuadReadLaneAt(_6353, 2);
      _6367 = QuadReadLaneAt(_6354, 2);
      _6368 = QuadReadLaneAt(_6355, 2);
      _6372 = QuadReadLaneAt(_6353, 3);
      _6373 = QuadReadLaneAt(_6354, 3);
      _6374 = QuadReadLaneAt(_6355, 3);
      _6382 = ((((_6360 + _6357) + _6366) + _6372) * 0.25f);
      _6383 = ((((_6361 + _6358) + _6367) + _6373) * 0.25f);
      _6384 = ((((_6362 + _6359) + _6368) + _6374) * 0.25f);
    } else {
      _6382 = _6353;
      _6383 = _6354;
      _6384 = _6355;
    }
    [branch]
    if ((((int)(_100) | (int)(_102)) & 1) == 0) {
      _6389 = dot(float3(_6382, _6383, _6384), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_100) >> 1), ((int)(_102) >> 1))] = float4(min(60000.0f, _6382), min(60000.0f, _6383), min(60000.0f, _6384), min(60000.0f, select((_2358 != 0), (-0.0f - _6389), _6389)));
    }
    if (_5819) {
      _6410 = and((_6123 == 0.0h), and(and((_6277 < 0.010002136h), (_6278 < 0.010002136h)), (_6279 < 0.010002136h)));
    } else {
      _6410 = false;
    }
    _6411 = (_4289 == 96);
    if (or(or(_5819, or(_6411, _4362)), and((_122 <= 10.0f), _4391))) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_100, _102)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _6092)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _6093)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _6094)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3328)))))));
      _6436 = _enableSpecularBlur;
      if (or(_6411, or(_4362, (_6436 != 0)))) {
        _6449 = (_6341 + _6092);
        _6450 = (_6342 + _6093);
        _6451 = (_6343 + _6094);
      } else {
        _6449 = _6341;
        _6450 = _6342;
        _6451 = _6343;
      }
    } else {
      _6449 = (_6341 + _6092);
      _6450 = (_6342 + _6093);
      _6451 = (_6343 + _6094);
    }
    if (and(_1032, ((uint)((int)(_4289) + (int)(-51)) > (uint)16))) {
      _6456 = dot(float3(_6333, _6334, _6335), float3(0.212671f, 0.71516f, 0.072169f));
      _6460 = max((max(_6456, 1.0f) / max(_6456, 0.1f)), 0.0f);
      _6471 = ((_6449 - _6333) + (_6460 * _6333));
      _6472 = ((_6450 - _6334) + (_6460 * _6334));
      _6473 = ((_6451 - _6335) + (_6460 * _6335));
    } else {
      _6471 = _6449;
      _6472 = _6450;
      _6473 = _6451;
    }
    _6474 = min(60000.0f, _6471);
    _6475 = min(60000.0f, _6472);
    _6476 = min(60000.0f, _6473);
    if (!_127) {
      [branch]
      if (_6410) {
        _6481 = __3__38__0__1__g_sceneColorUAV[int2(_100, _102)].x;
        _6482 = __3__38__0__1__g_sceneColorUAV[int2(_100, _102)].y;
        _6483 = __3__38__0__1__g_sceneColorUAV[int2(_100, _102)].z;
        _6488 = (_6481 + _6474);
        _6489 = (_6482 + _6475);
        _6490 = (_6483 + _6476);
      } else {
        _6488 = _6474;
        _6489 = _6475;
        _6490 = _6476;
      }
      _6492 = _renderParams.y;
      if (!(_6492 == 0.0f)) {
        _6496 = _exposure3.w;
        _6499 = dot(float3(_6488, _6489, _6490), float3(0.212671f, 0.71516f, 0.072169f));
        _6500 = min((max(0.01f, _6496) * 4096.0f), _6499);
        _6504 = max(1e-09f, _6499);
        _6509 = ((_6500 * _6488) / _6504);
        _6510 = ((_6500 * _6489) / _6504);
        _6511 = ((_6500 * _6490) / _6504);
      } else {
        _6509 = _6488;
        _6510 = _6489;
        _6511 = _6490;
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
      if (FOLIAGE_AO_STRENGTH > 0.0f && ((uint)(_118 - 12) < 7u)) {
        half4 _rndx_shadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_100, _102, 0));
        float _rndx_directRatio = saturate(dot(float3(_rndx_shadow.xyz), float3(0.333f, 0.333f, 0.333f)));
        float _rndx_ao = lerp(1.0f, saturate(_1699), _rndx_directRatio * FOLIAGE_AO_STRENGTH);
        _6509 *= _rndx_ao;
        _6510 *= _rndx_ao;
        _6511 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_100, _102)] = float4(_6509, _6510, _6511, 1.0f);
    }
  }
}
