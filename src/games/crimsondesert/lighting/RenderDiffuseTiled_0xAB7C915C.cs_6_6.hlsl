// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Imports the shared options and helpers used by this shader's RenoDX patches. This dependency-only prefix adds no native executable statement; removing it restores the native shader body byte-for-byte.
#include "../shared.h"
#include "foliage_common.hlsli"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

Texture2D<float4> __3__36__0__0__g_puddleMask : register(t144, space36);

Texture2D<float4> __3__36__0__0__g_climateSandTex : register(t153, space36);

Texture2D<uint16_t> __3__36__0__0__g_sceneDecalMask : register(t154, space36);

Texture2D<float2> __3__36__0__0__g_texNetDensity : register(t43, space36);

Texture3D<float> __3__36__0__0__g_texCloudVolumeShadow : register(t212, space36);

Texture3D<float2> __3__36__0__0__g_hairDualScatteringLUT : register(t231, space36);

Texture2D<float4> __3__36__0__0__g_blueNoise : register(t160, space36);

Texture2D<float4> __3__36__0__0__g_character : register(t64, space36);

Texture2D<float4> __3__36__0__0__g_specularResult : register(t193, space36);

Texture2D<float2> __3__36__0__0__g_iblBrdfLookup : register(t175, space36);

Texture2D<float2> __3__36__0__0__g_hairBrdfLookup : register(t177, space36);

Texture2D<uint2> __3__36__0__0__g_stencilPrev : register(t76, space36);

Texture2D<half4> __3__36__0__0__g_diffuseResult : register(t78, space36);

Texture2D<half4> __3__36__0__0__g_diffuseResultPrev : register(t79, space36);

Texture2D<half4> __3__36__0__0__g_specularResultPrev : register(t8, space36);

Texture2D<half2> __3__36__0__0__g_sceneAO : register(t69, space36);

Texture2D<float> __3__36__0__0__g_specularSampleCountPrev : register(t70, space36);

Texture2D<float4> __3__36__0__0__g_sceneSpecularHalf : register(t71, space36);

Texture2D<uint4> __3__36__0__0__g_baseColor : register(t27, space36);

Texture2D<float4> __3__36__0__0__g_normal : register(t62, space36);

Texture2D<float2> __3__36__0__0__g_velocity : register(t80, space36);

Texture2D<uint> __3__36__0__0__g_sceneNormal : register(t28, space36);

Texture2D<uint> __3__36__0__0__g_sceneNormalPrev : register(t81, space36);

Texture2D<uint2> __3__36__0__0__g_normalDepthHalf : register(t66, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t65, space36);

Texture2D<uint> __3__36__0__0__g_depthOpaque : register(t85, space36);

Texture2D<uint> __3__36__0__0__g_depthOpaquePrev : register(t86, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t67, space36);

Texture2D<float4> __3__36__0__0__g_manyLightsMoments : register(t23, space36);

Texture2D<float> __3__36__0__0__g_specularRayHitDistance : register(t87, space36);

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

cbuffer __3__35__0__0__MaterialParameterPresetTableConstantBuffer : register(b10, space35) {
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
  float _1098;
  float _1099;
  float _1100;
  float _1101;
  float _1135;
  float _1136;
  float _1137;
  float _1138;
  int _1144;
  half _1145;
  float _1146;
  float _1147;
  float _1148;
  float _1149;
  float _1177;
  half _1178;
  float _1187;
  float _1206;
  float _1207;
  float _1214;
  float _1215;
  float _1216;
  float _1217;
  half _1218;
  float _1220;
  float _1221;
  float _1222;
  float _1223;
  half _1224;
  half _1236;
  float _1258;
  float _1577;
  float _1643;
  half _1644;
  float _1645;
  float _1646;
  float _1647;
  int _1648;
  float _1649;
  float _1650;
  float _1651;
  float _1652;
  float _1653;
  float _1654;
  bool _1707;
  bool _1710;
  bool _1711;
  float _1729;
  float _1740;
  float _1741;
  half _1751;
  half _1752;
  half _1753;
  half _1754;
  half _1755;
  float _1756;
  float _1757;
  float _1769;
  bool _1792;
  float _1801;
  float _1842;
  float _1843;
  float _1931;
  float _2009;
  float _2188;
  float _2189;
  float _2190;
  float _2191;
  int _2192;
  float _2355;
  int _2356;
  float _2413;
  float _2425;
  float _2457;
  float _2544;
  float _2545;
  float _2546;
  float _2547;
  float _2549;
  float _2550;
  float _2551;
  float _2552;
  float _2556;
  float _2557;
  float _2558;
  float _2559;
  float _2560;
  float _2585;
  float _2610;
  bool _2622;
  half _2665;
  int _2666;
  float _2667;
  float _2668;
  float _2669;
  float _2687;
  float _2791;
  float _2810;
  float _2814;
  float _2838;
  float _2944;
  bool _2945;
  float _2946;
  float _2963;
  float _2972;
  float _2989;
  float _3103;
  int _3104;
  int _3105;
  float _3106;
  float _3107;
  float _3108;
  float _3109;
  float _3254;
  float _3255;
  float _3256;
  float _3257;
  float _3328;
  float _3341;
  float _3342;
  float _3343;
  float _3397;
  float _3398;
  float _3462;
  float _3463;
  float _3464;
  float _3533;
  float _3534;
  float _3535;
  float _3550;
  float _3551;
  float _3552;
  float _3553;
  float _3554;
  bool _3616;
  bool _3617;
  float _3655;
  float _3656;
  float _3657;
  float _3658;
  float _3724;
  float _3727;
  float _3728;
  float _3729;
  float _3730;
  float _3765;
  float _3766;
  float _3767;
  float _3782;
  float _3783;
  float _3784;
  float _3785;
  float _3814;
  float _3815;
  float _3816;
  float _3817;
  float _3818;
  half _3825;
  half _3826;
  half _3827;
  half _3828;
  half _3829;
  float _3830;
  float _3836;
  half _3837;
  half _3838;
  half _3839;
  half _3840;
  half _3841;
  float _3842;
  float _3843;
  float _3844;
  float _3845;
  float _3846;
  float _3847;
  half _3888;
  half _3889;
  half _3890;
  float _3905;
  float _3906;
  float _3907;
  float _3931;
  float _3965;
  float _3989;
  float _4054;
  float _4152;
  float _4153;
  float _4154;
  bool _4214;
  bool _4234;
  bool _4236;
  bool _4237;
  float _4260;
  int _4261;
  float _4262;
  float _4263;
  float _4264;
  float _4265;
  float _4311;
  float _4348;
  float _4355;
  float _4356;
  float _4357;
  bool _4381;
  bool _4384;
  bool _4385;
  float _4402;
  float _4403;
  float _4404;
  float _4445;
  float _4587;
  float _4753;
  float _4754;
  float _4755;
  float _4756;
  float _4757;
  float _4758;
  float _4759;
  float _4760;
  float _4761;
  float _4933;
  float _4934;
  float _4935;
  float _4936;
  float _4937;
  float _4938;
  float _4939;
  float _4940;
  float _4941;
  float _5031;
  float _5032;
  float _5033;
  float _5072;
  float _5073;
  float _5074;
  float _5077;
  float _5078;
  float _5079;
  float _5105;
  float _5106;
  float _5107;
  float _5108;
  float _5109;
  float _5110;
  float _5176;
  float _5177;
  float _5178;
  float _5179;
  float _5180;
  float _5181;
  float _5182;
  float _5183;
  float _5215;
  float _5216;
  float _5217;
  float _5218;
  float _5219;
  float _5220;
  float _5221;
  float _5222;
  float _5223;
  float _5224;
  float _5225;
  float _5237;
  float _5238;
  float _5239;
  float _5251;
  float _5252;
  float _5253;
  float _5567;
  float _5593;
  float _5594;
  float _5595;
  float _5596;
  float _5597;
  float _5598;
  float _5599;
  float _5600;
  float _5601;
  float _5612;
  float _5613;
  float _5614;
  float _5615;
  float _5616;
  float _5617;
  float _5618;
  float _5619;
  float _5620;
  float _5621;
  float _5622;
  float _5623;
  float _5637;
  float _5638;
  float _5753;
  float _5754;
  float _5755;
  float _5756;
  float _5757;
  float _5758;
  float _5759;
  float _5760;
  float _5761;
  float _5805;
  float _5828;
  float _5886;
  float _5921;
  float _5922;
  float _6017;
  float _6018;
  float _6019;
  bool _6035;
  half _6036;
  half _6037;
  half _6038;
  float _6100;
  float _6101;
  float _6102;
  float _6141;
  float _6142;
  float _6143;
  bool _6169;
  float _6208;
  float _6209;
  float _6210;
  float _6230;
  float _6231;
  float _6232;
  float _6247;
  float _6248;
  float _6249;
  float _6268;
  float _6269;
  float _6270;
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
  float4 _1092;
  uint _1120;
  int _1122;
  float4 _1129;
  float _1130;
  float _1131;
  float _1140;
  bool _1151;
  bool _1152;
  bool _1153;
  int _1156;
  float _1159;
  float _1162;
  float _1190;
  float _1191;
  float _1193;
  float _1194;
  float _1195;
  float _1209;
  float _1226;
  float _1230;
  float _1237;
  float _1238;
  float _1239;
  float _1240;
  float _1241;
  float _1242;
  float _1243;
  float _1245;
  int _1249;
  int _1253;
  float _1259;
  float _1263;
  float _1264;
  float _1265;
  float _1266;
  float _1270;
  float _1276;
  float _1278;
  float _1280;
  float _1282;
  float _1283;
  float _1285;
  float _1286;
  float _1287;
  float _1288;
  float _1292;
  float _1293;
  float _1304;
  float _1309;
  float _1310;
  float _1314;
  float _1315;
  float _1319;
  float _1331;
  float _1335;
  float _1357;
  float _1367;
  float _1368;
  float _1369;
  float _1378;
  float2 _1387;
  float2 _1390;
  float2 _1393;
  float _1398;
  float _1399;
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
  float _1425;
  float _1426;
  float _1427;
  float _1428;
  float _1429;
  float _1430;
  float _1438;
  float _1439;
  float _1440;
  float _1441;
  float _1443;
  float _1444;
  float _1445;
  float _1446;
  float _1447;
  float _1448;
  float _1449;
  float _1450;
  float _1460;
  float _1483;
  float _1487;
  float _1491;
  float _1509;
  float _1516;
  float _1517;
  float _1518;
  float _1527;
  float _1534;
  float _1541;
  float _1569;
  float _1570;
  float _1571;
  float _1572;
  float _1587;
  float _1588;
  float _1589;
  float4 _1591;
  float4 _1598;
  float4 _1608;
  float4 _1618;
  float _1632;
  float _1661;
  float _1662;
  float _1663;
  half2 _1665;
  half2 _1672;
  half2 _1681;
  half2 _1690;
  float _1697;
  bool _1704;
  bool _1716;
  bool _1717;
  float _1720;
  bool _1722;
  bool _1724;
  uint _1731;
  half _1742;
  bool _1746;
  int _1758;
  bool _1759;
  bool _1760;
  bool _1761;
  float _1762;
  float _1763;
  float _1764;
  float _1765;
  float _1770;
  int _1771;
  bool _1772;
  float _1803;
  float _1804;
  float _1805;
  float _1807;
  float _1808;
  float _1809;
  float _1811;
  float _1812;
  float _1813;
  float _1815;
  float _1816;
  float _1817;
  float _1829;
  float2 _1836;
  float _1845;
  float _1848;
  float _1849;
  float _1857;
  float _1859;
  float _1860;
  float _1863;
  float _1864;
  int _1867;
  int _1868;
  float _1869;
  float _1870;
  float _1873;
  float _1874;
  float _1875;
  float _1876;
  int4 _1878;
  int _1901;
  float _1922;
  float _1923;
  float _1924;
  float _1926;
  float _1927;
  float _1928;
  float _1937;
  float _1938;
  float _1939;
  float _1940;
  float _1941;
  float _1942;
  float _1946;
  float _1963;
  float _1964;
  float _1967;
  bool _1982;
  float _1984;
  float _1986;
  bool _1990;
  float _1993;
  float _1994;
  float _1995;
  float _2015;
  float _2020;
  float _2021;
  float _2022;
  float _2023;
  float _2024;
  float _2025;
  float _2026;
  float _2027;
  float _2029;
  float _2042;
  float _2043;
  float _2044;
  float _2045;
  int _2047;
  int _2048;
  int _2049;
  int _2050;
  bool _2072;
  int _2074;
  bool _2076;
  int _2078;
  bool _2080;
  int _2082;
  bool _2084;
  bool _2097;
  bool _2099;
  bool _2108;
  bool _2130;
  int4 _2194;
  float _2213;
  float _2214;
  float _2215;
  float _2217;
  float _2222;
  float _2237;
  float _2238;
  float _2239;
  float _2241;
  float _2246;
  float _2261;
  float _2262;
  float _2263;
  float _2265;
  float _2270;
  float _2285;
  float _2286;
  float _2287;
  float _2289;
  float _2294;
  float _2297;
  float _2314;
  float _2315;
  float _2316;
  float _2317;
  float _2322;
  float _2324;
  float _2326;
  float _2328;
  float _2330;
  float _2331;
  float _2332;
  float _2333;
  int _2336;
  int _2337;
  int _2345;
  int _2347;
  float _2358;
  float _2360;
  float _2363;
  float _2366;
  uint _2367;
  half4 _2369;
  uint _2374;
  half4 _2375;
  half4 _2380;
  half4 _2385;
  float _2390;
  float _2399;
  float _2404;
  float _2415;
  float _2417;
  float _2420;
  bool _2421;
  bool _2426;
  float _2427;
  float4 _2430;
  float _2435;
  float _2437;
  float _2439;
  float _2440;
  float _2441;
  float _2442;
  float _2452;
  float _2498;
  float _2499;
  float _2500;
  float _2516;
  float _2517;
  float _2518;
  float _2523;
  float _2539;
  float _2567;
  float _2568;
  float _2569;
  float _2576;
  float _2577;
  float _2578;
  float _2586;
  float _2592;
  float _2602;
  float _2603;
  float _2604;
  float _2605;
  bool _2614;
  bool _2624;
  half _2627;
  uint _2650;
  int _2652;
  float4 _2659;
  float _2660;
  float _2661;
  float _2670;
  float _2671;
  float _2675;
  float _2678;
  float _2690;
  float _2691;
  float _2693;
  float _2694;
  float _2695;
  float _2697;
  float _2698;
  float _2699;
  float _2701;
  float _2702;
  float _2703;
  float _2705;
  float _2706;
  float _2707;
  float _2709;
  float _2713;
  float _2717;
  float _2719;
  float _2727;
  float _2728;
  float _2729;
  float _2730;
  float _2731;
  float _2732;
  float _2733;
  float _2740;
  int _2742;
  bool _2745;
  float _2747;
  float _2748;
  float _2749;
  float _2750;
  float _2751;
  float _2753;
  float _2756;
  float _2782;
  float _2793;
  float _2799;
  float _2816;
  float _2820;
  float _2824;
  float _2839;
  float _2840;
  float _2853;
  float _2854;
  float _2855;
  float _2856;
  float _2873;
  float _2874;
  float _2875;
  float _2876;
  float _2896;
  float _2912;
  float _2914;
  float _2930;
  float _2947;
  float _2948;
  bool _2950;
  float _2968;
  float _2982;
  float _2990;
  bool _2992;
  float _2999;
  float _3000;
  float _3003;
  float _3004;
  int _3007;
  int _3008;
  float _3009;
  float _3010;
  float _3011;
  float _3012;
  float _3013;
  float _3014;
  float _3015;
  float _3016;
  float _3017;
  float _3018;
  float _3021;
  float _3024;
  int4 _3040;
  int _3047;
  float _3076;
  float _3077;
  float _3078;
  float _3079;
  uint _3110;
  half4 _3112;
  uint _3125;
  half4 _3126;
  half4 _3143;
  half4 _3160;
  float _3189;
  float _3191;
  float _3193;
  float _3195;
  float _3196;
  float _3205;
  float _3212;
  float _3213;
  float _3215;
  float _3222;
  float _3260;
  float _3262;
  float _3265;
  float _3266;
  float _3267;
  float _3268;
  float _3281;
  float _3291;
  float _3292;
  float _3293;
  float _3303;
  float _3308;
  bool _3309;
  int _3311;
  float _3318;
  float _3330;
  bool _3331;
  float _3332;
  float _3333;
  float _3334;
  float _3335;
  float _3345;
  float _3346;
  float _3347;
  bool _3349;
  float _3350;
  float _3351;
  float _3352;
  float2 _3367;
  float2 _3373;
  float _3380;
  float _3381;
  float _3383;
  float _3391;
  float _3393;
  float _3400;
  float _3403;
  float _3404;
  float _3406;
  float _3411;
  float _3412;
  float _3413;
  float _3414;
  float _3415;
  float _3416;
  float4 _3421;
  float _3425;
  float _3426;
  float _3427;
  float _3429;
  float _3433;
  float _3434;
  float _3435;
  float _3437;
  float2 _3450;
  float _3457;
  float _3470;
  float2 _3475;
  float2 _3480;
  float _3484;
  float _3486;
  float _3503;
  float _3507;
  float _3508;
  float _3509;
  float _3516;
  float2 _3540;
  float _3557;
  float _3564;
  float _3565;
  float _3566;
  float _3587;
  float _3589;
  float _3590;
  float _3591;
  float4 _3597;
  int _3621;
  bool _3627;
  int _3630;
  int _3631;
  float _3637;
  float _3638;
  float4 _3649;
  float _3660;
  float _3662;
  float _3665;
  float _3668;
  float _3681;
  float _3682;
  float _3683;
  float _3688;
  int _3690;
  float _3693;
  float _3704;
  float _3722;
  float _3734;
  bool _3735;
  float _3738;
  float _3786;
  float _3787;
  float _3788;
  float _3793;
  float _3796;
  float _3803;
  float _3804;
  half4 _3849;
  float _3854;
  float _3855;
  float _3856;
  uint _3860;
  float _3876;
  float _3877;
  float _3878;
  float _3880;
  float _3892;
  bool _3893;
  float _3896;
  float _3899;
  float _3900;
  float _3902;
  float _3903;
  float _3910;
  float _3914;
  float _3916;
  float _3920;
  float _3922;
  float _3923;
  float _3926;
  float _3933;
  float _3938;
  float _3940;
  float _3948;
  float _3950;
  float _3954;
  float _3956;
  float _3957;
  float _3960;
  float _3967;
  float _3972;
  float _3974;
  float _3980;
  float _3981;
  float _3982;
  float _3983;
  float _3991;
  float _3993;
  float _3994;
  float _3995;
  float _3996;
  float _3997;
  float _3998;
  float _3999;
  float _4005;
  float _4010;
  float _4012;
  float _4016;
  float _4024;
  float _4031;
  float2 _4059;
  int _4063;
  float _4076;
  float _4077;
  float _4081;
  float _4083;
  float _4099;
  float _4100;
  float _4101;
  float _4117;
  float _4119;
  float _4125;
  float _4133;
  float _4137;
  float _4140;
  float _4146;
  float _4165;
  float _4166;
  float _4174;
  float _4176;
  float _4183;
  float _4184;
  float _4185;
  float _4186;
  float _4203;
  float _4205;
  float _4206;
  float _4207;
  float _4208;
  float _4216;
  float _4217;
  bool _4220;
  bool _4223;
  bool _4231;
  float _4244;
  float _4245;
  float _4246;
  uint16_t _4248;
  bool _4268;
  float _4272;
  float _4273;
  float _4274;
  float _4275;
  float _4277;
  float _4278;
  float _4286;
  float _4291;
  float _4292;
  float _4293;
  float _4295;
  float _4296;
  float _4297;
  float _4298;
  bool _4301;
  float _4303;
  bool _4304;
  float _4317;
  float _4327;
  float _4328;
  float _4329;
  float _4330;
  int _4331;
  bool _4332;
  bool _4335;
  float _4338;
  float _4349;
  float _4358;
  float _4359;
  bool _4361;
  float _4363;
  float _4364;
  float _4365;
  float _4390;
  float _4393;
  float _4396;
  float _4397;
  float _4399;
  float _4400;
  float _4405;
  float _4406;
  float _4407;
  float _4408;
  float _4409;
  float _4410;
  float _4411;
  float _4413;
  float _4414;
  float _4415;
  float _4416;
  float _4417;
  float _4418;
  float _4420;
  float _4422;
  float _4423;
  float _4425;
  bool _4426;
  bool _4427;
  bool _4428;
  float _4430;
  float _4432;
  int _4436;
  int _4440;
  float _4459;
  float _4463;
  float4 _4468;
  float _4475;
  float _4476;
  float _4477;
  float _4478;
  float _4489;
  float _4490;
  float _4496;
  float _4500;
  float _4501;
  float _4502;
  float _4506;
  float _4507;
  float _4508;
  float _4515;
  float _4519;
  float _4524;
  float _4526;
  float _4528;
  int _4530;
  float _4535;
  float _4537;
  float _4538;
  float _4540;
  float _4541;
  float _4542;
  float _4543;
  float _4544;
  float _4548;
  float _4549;
  float _4550;
  float _4551;
  float _4553;
  float _4559;
  float _4565;
  float _4566;
  float _4572;
  float _4575;
  float _4591;
  float _4600;
  float _4605;
  float _4611;
  float _4612;
  float _4616;
  float _4617;
  float _4622;
  float _4634;
  float _4638;
  float _4648;
  float _4649;
  float _4653;
  float _4655;
  float _4656;
  float _4672;
  float _4679;
  float _4689;
  float _4700;
  float _4705;
  float _4724;
  float _4726;
  float _4728;
  float _4730;
  float _4737;
  float _4738;
  float _4739;
  float _4749;
  float _4750;
  float _4751;
  bool _4763;
  bool _4764;
  bool _4765;
  float _4772;
  float _4780;
  float _4786;
  float _4787;
  float _4788;
  float _4789;
  float _4790;
  float _4791;
  float _4792;
  float _4799;
  float _4812;
  float _4815;
  float _4816;
  float _4818;
  float _4821;
  float _4822;
  float _4823;
  float _4827;
  float _4828;
  float _4829;
  float _4830;
  float _4831;
  float _4832;
  float _4844;
  float _4848;
  float _4852;
  float _4853;
  float _4854;
  float _4855;
  float _4867;
  float _4871;
  float _4887;
  float _4892;
  float _4893;
  float _4903;
  float _4928;
  float _4944;
  float _4945;
  float _4946;
  float _4947;
  float _4950;
  float _4951;
  float _4952;
  float _4957;
  float _4958;
  float _4985;
  float _4988;
  float _4989;
  float _4991;
  float _4994;
  float _4995;
  float _4999;
  float _5000;
  float _5001;
  float _5003;
  float _5004;
  float _5016;
  float _5020;
  float _5041;
  float _5053;
  float _5057;
  float _5064;
  float _5081;
  float _5082;
  float _5091;
  float _5113;
  float _5117;
  float _5118;
  float _5119;
  float _5120;
  float _5121;
  float _5122;
  float _5124;
  float _5125;
  float _5126;
  float _5127;
  float _5128;
  float _5129;
  float _5130;
  float _5132;
  float _5134;
  float _5136;
  float _5147;
  float _5150;
  float _5205;
  float _5206;
  float _5207;
  float _5229;
  float _5243;
  float _5255;
  float _5259;
  float _5260;
  float _5262;
  float _5267;
  float _5275;
  float _5281;
  float _5283;
  float _5288;
  float _5303;
  float _5313;
  float _5316;
  float _5318;
  float _5334;
  float _5335;
  float _5336;
  float _5342;
  float2 _5351;
  float2 _5354;
  float2 _5357;
  float _5366;
  float _5367;
  float _5368;
  float _5369;
  float _5370;
  float _5371;
  float _5372;
  float _5373;
  float _5374;
  float _5375;
  float _5376;
  float _5377;
  float _5378;
  float _5379;
  float _5380;
  float _5381;
  float _5382;
  float _5383;
  float _5393;
  float _5394;
  float _5395;
  float _5396;
  float _5397;
  float _5398;
  float _5406;
  float _5407;
  float _5408;
  float _5409;
  float _5411;
  float _5412;
  float _5413;
  float _5414;
  float _5415;
  float _5416;
  float _5420;
  float _5421;
  float _5431;
  float _5454;
  float _5458;
  float _5462;
  float _5480;
  float _5487;
  float _5488;
  float _5489;
  float _5493;
  float _5500;
  float _5507;
  float _5515;
  float _5536;
  float _5568;
  float _5578;
  float _5602;
  float _5603;
  float _5604;
  float _5606;
  float _5608;
  float _5610;
  float _5631;
  float _5633;
  float _5640;
  float _5643;
  float _5644;
  float _5646;
  float4 _5654;
  float _5658;
  float _5659;
  float _5660;
  float _5662;
  float _5666;
  float _5667;
  float _5668;
  float _5670;
  float _5671;
  float _5672;
  float _5673;
  float _5685;
  float _5686;
  float _5689;
  float _5690;
  float _5704;
  float _5706;
  float _5708;
  float _5709;
  float _5711;
  float _5727;
  float _5734;
  float _5739;
  float _5768;
  float _5769;
  float _5770;
  int _5772;
  uint _5773;
  bool _5788;
  float _5795;
  float _5807;
  float _5812;
  float _5816;
  float _5818;
  float _5819;
  float _5822;
  float _5830;
  float _5834;
  float _5836;
  float _5840;
  float _5853;
  float _5857;
  float _5858;
  float _5859;
  float _5861;
  float _5862;
  half _5876;
  float _5877;
  float _5878;
  float _5879;
  float _5887;
  float _5893;
  float _5900;
  float _5901;
  float _5902;
  float _5903;
  float _5904;
  float _5905;
  float2 _5917;
  float _5926;
  float _5927;
  float _5928;
  float _5930;
  float _5937;
  float _5938;
  float _5939;
  float _5956;
  float _5957;
  float _5958;
  float _5959;
  float _5970;
  half _5980;
  half _5981;
  half _5982;
  float _5991;
  float _5992;
  float _6000;
  float _6021;
  float _6039;
  float _6040;
  float _6041;
  float _6045;
  float _6046;
  float _6047;
  float _6076;
  float _6077;
  float _6078;
  float _6079;
  float _6092;
  float _6093;
  float _6094;
  float _6112;
  float _6113;
  float _6114;
  float _6116;
  float _6117;
  float _6118;
  float _6119;
  float _6120;
  float _6121;
  float _6125;
  float _6126;
  float _6127;
  float _6131;
  float _6132;
  float _6133;
  float _6148;
  bool _6170;
  int _6195;
  float _6215;
  float _6219;
  float _6233;
  float _6234;
  float _6235;
  float _6240;
  float _6241;
  float _6242;
  float _6251;
  float _6255;
  float _6258;
  float _6259;
  float _6263;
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
  _127 = ((_113.x < 1e-07f) || (_113.x == 1.0f)) || (_118 == 10);
  _128 = (float)((bool)(_127));
  _129 = QuadReadLaneAt(_128, 0);
  _130 = !(_129 == 0.0f);
  _131 = QuadReadLaneAt(_128, 1);
  _132 = !(_131 == 0.0f);
  _133 = QuadReadLaneAt(_128, 2);
  _134 = !(_133 == 0.0f);
  _135 = QuadReadLaneAt(_128, 3);
  _136 = !(_135 == 0.0f);
  if (!(((_130 && _132) && _134) && _136)) {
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
      _317 = select(((_118 == 24) || _315), 0.0f, _173);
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
      if (!((_118 == 40) || (((uint)_118 < (uint)21) || (_118 == 107)))) {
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
    _676 = (_208 == 66) || (_118 == 53);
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
    _830 = ((select(((_558 > 1e+06f) || (_584 > _647)), 0.0f, exp2(_649 * _584)) * ((float)((bool)(!(_676 ^ (((_536 & 126) == 66) || (_588 == 53))))))) * _819) * _827;
    _833 = ((select(((_559 > 1e+06f) || (_585 > _647)), 0.0f, exp2(_649 * _585)) * ((float)((bool)(!(_676 ^ (((_540 & 126) == 66) || (_589 == 53))))))) * _820) * _827;
    _836 = ((select(((_560 > 1e+06f) || (_586 > _647)), 0.0f, exp2(_649 * _586)) * ((float)((bool)(!(_676 ^ (((_544 & 126) == 66) || (_590 == 53))))))) * _821) * _827;
    _839 = ((select(((_561 > 1e+06f) || (_587 > _647)), 0.0f, exp2(_649 * _587)) * ((float)((bool)(!(_676 ^ (((_548 & 126) == 66) || (_591 == 53))))))) * _822) * _827;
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
    _888 = (_118 != 29) && ((_839 == 0.0f) && ((_836 == 0.0f) && ((_830 == 0.0f) && (_833 == 0.0f))));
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
    _922 = (float)((bool)(((((_591 == 40) || ((_591 == 6) || ((_591 == 107) || ((uint)((int)(_591) + (int)(-12)) < (uint)9)))) || (((_590 == 40) || ((_590 == 6) || ((_590 == 107) || ((uint)((int)(_590) + (int)(-12)) < (uint)9)))) || (((_588 == 40) || ((_588 == 6) || ((_588 == 107) || ((uint)((int)(_588) + (int)(-12)) < (uint)9)))) || ((_589 == 40) || ((_589 == 6) || ((_589 == 107) || ((uint)((int)(_589) + (int)(-12)) < (uint)9))))))) || _639) && (_909 < 0.0001f)));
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
    _1032 = ((uint)((int)(_118) + (int)(-27)) < (uint)2) || ((_118 == 26) || (((uint)((int)(_118) + (int)(-105)) < (uint)2) || _187));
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
    _1083 = (_118 == 54);
    _1087 = (_118 == 55);
    if (((_208 == 64) || (_1083 || (_1081 || _676))) || (_1087 || _1032)) {
      _1092 = __3__36__0__0__g_character.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_character_load]
      _1098 = _1092.x;  // [sem: _3__36__0__0__g_character_load_derived]
      _1099 = _1092.y;  // [sem: _3__36__0__0__g_character_load_derived]
      _1100 = _1092.z;  // [sem: _3__36__0__0__g_character_load_derived]
      _1101 = _1092.w;  // [sem: _3__36__0__0__g_character_load_derived]
    } else {
      _1098 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _1099 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _1100 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _1101 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
    }
    bool __defer_1097_1117 = false;
    if (!_1081) {
      if (_1083) {
        if ((((int)((uint)((_1100 * 255.0f) + 0.5f))) & 112) == 0) {
          _1144 = 52;
          _1145 = _521;
          _1146 = 0.0f;
          _1147 = 0.0f;
          _1148 = 0.0f;
          _1149 = 0.0f;
        } else {
          __defer_1097_1117 = true;
        }
      } else {
        if (_1087) {
          if ((((int)((uint)((_1100 * 255.0f) + 0.5f))) & 127) == 0) {
            _1144 = 52;
            _1145 = _521;
            _1146 = 0.0f;
            _1147 = 0.0f;
            _1148 = 0.0f;
            _1149 = 0.0f;
          } else {
            _1144 = 55;
            _1145 = _521;
            _1146 = 0.0f;
            _1147 = 0.0f;
            _1148 = 0.0f;
            _1149 = 0.0f;
          }
        } else {
          _1144 = _118;
          _1145 = _521;
          _1146 = 0.0f;
          _1147 = 0.0f;
          _1148 = 0.0f;
          _1149 = 0.0f;
        }
      }
    } else {
      __defer_1097_1117 = true;
    }
    if (__defer_1097_1117) {
      _1120 = (uint)((_1100 * 255.0f) + 0.5f);
      _1122 = ((uint)((uint)(_1120)) >> 4) & 7;
      if (!(_1122 == 0)) {
        _1129 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_1122) + (int)(1)))];
        _1130 = _1129.x;
        _1131 = _1129.y;
        _1135 = min((1.0f - _1131), _1130);
        _1136 = (((float)((uint)((uint)(_1120 & 15)))) * 0.06666667f);
        _1137 = _1131;
        _1138 = _1130;
      } else {
        _1135 = 0.0f;
        _1136 = 0.0f;
        _1137 = 0.0f;
        _1138 = 0.0f;
      }
      _1140 = _effectiveMetallicForVelvet;
      _1144 = _118;
      _1145 = (half)(half(_1140 * _1138));
      _1146 = _1135;
      _1147 = _1136;
      _1148 = _1137;
      _1149 = _1138;
    }
    _1151 = ((_1144 & 126) == 66);
    _1152 = (_1144 == 53);
    _1153 = _1152 || _1151;
    bool __defer_1143_1219 = false;
    bool __defer_1143_1213 = false;
    bool __defer_1143_1186 = false;
    bool __defer_1143_1176 = false;
    if (_1153) {
      _1156 = _frameNumber.x;
      _1159 = (float)((uint)((uint)(((int)((uint)((uint)(_1156)) * (uint)(73))) & 127)));
      _1162 = float(_1145);
      bool __defer_1154_1175 = false;
      if (_1152 || (_1144 == 67)) {
        if (!(_1162 > (frac(frac(dot(float2(((_1159 * 32.665f) + _103), ((_1159 * 11.815f) + _104)), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 0.2f))) {
          if (_1152) {
            _1187 = 1.0f;
            __defer_1143_1186 = true;
          } else {
            __defer_1154_1175 = true;
          }
        } else {
          _1643 = _1162;
          _1644 = 0.0h;
          _1645 = _732;
          _1646 = _733;
          _1647 = _734;
          _1648 = 52;
          _1649 = _984;
          _1650 = _985;
          _1651 = _986;
          _1652 = 0.0f;
          _1653 = 0.0f;
          _1654 = 0.0f;
        }
      } else {
        __defer_1154_1175 = true;
      }
      if (__defer_1154_1175) {
        if (_1151) {
          _1214 = _1162;
          _1215 = ((_1098 * 2.0f) + -1.0f);
          _1216 = ((_1099 * 2.0f) + -1.0f);
          _1217 = ((_1100 * 2.0f) + -1.0f);
          _1218 = 0.0h;
          __defer_1143_1213 = true;
        } else {
          _1177 = _1162;
          _1178 = 0.0h;
          __defer_1143_1176 = true;
        }
      }
    } else {
      _1177 = 0.0f;
      _1178 = _1145;
      __defer_1143_1176 = true;
    }
    if (__defer_1143_1176) {
      if (_1152) {
        _1187 = _1177;
        __defer_1143_1186 = true;
      } else {
        _1214 = _1177;
        _1215 = _732;
        _1216 = _733;
        _1217 = _734;
        _1218 = _1178;
        __defer_1143_1213 = true;
      }
    }
    if (__defer_1143_1186) {
      _1190 = (_1098 * 2.0f) + -1.0f;
      _1191 = (_1099 * 2.0f) + -1.0f;
      _1193 = 1.0f - abs(_1190);
      _1194 = abs(_1191);
      _1195 = _1193 - _1194;
      if (!(_1195 >= 0.0f)) {
        _1206 = ((1.0f - _1194) * select((_1190 >= 0.0f), 1.0f, -1.0f));
        _1207 = (_1193 * select((_1191 >= 0.0f), 1.0f, -1.0f));
      } else {
        _1206 = _1190;
        _1207 = _1191;
      }
      _1209 = rsqrt(dot(float3(_1206, _1207, _1195), float3(_1206, _1207, _1195)));  // [sem: invLength]
      _1220 = _1187;
      _1221 = (_1209 * _1206);
      _1222 = (_1209 * _1207);
      _1223 = (_1209 * _1195);
      _1224 = 0.0h;
      __defer_1143_1219 = true;
    }
    if (__defer_1143_1213) {
      if (_1153) {
        _1220 = _1214;
        _1221 = _1215;
        _1222 = _1216;
        _1223 = _1217;
        _1224 = _1218;
        __defer_1143_1219 = true;
      } else {
        _1643 = _1214;
        _1644 = _1218;
        _1645 = _1215;
        _1646 = _1216;
        _1647 = _1217;
        _1648 = _1144;
        _1649 = _984;
        _1650 = _985;
        _1651 = _986;
        _1652 = 0.0f;
        _1653 = 0.0f;
        _1654 = 0.0f;
      }
    }
    if (__defer_1143_1219) {
      _1226 = _renderParams.z;
      if (!(_1226 > 0.0f)) {
        _1230 = _renderParams2.y;
        if (!(_1230 > 0.0f)) {
          _1236 = (half)(saturate((half)(_278 + 0.15002441h)));
        } else {
          _1236 = _278;
        }
      } else {
        _1236 = _278;
      }
      _1237 = float(_1236);
      _1238 = float(_308);
      _1239 = float(_309);
      _1240 = float(_310);
      _1241 = -0.0f - _1078;
      _1242 = -0.0f - _1079;
      _1243 = -0.0f - _1080;
      _1245 = _bevelParams.y;
      if (_1152) {
        _1249 = _globalLightParams.z;
        _1253 = _globalLightParams.w;
        _1258 = (((asfloat(_1249) * _1237) + _1245) + (asfloat(_1253) * float(_277)));
      } else {
        _1258 = _1245;
      }
      _1259 = dot(float3(_1221, _1222, _1223), float3(_1241, _1242, _1243));
      _1263 = _1241 - (_1259 * _1221);
      _1264 = _1242 - (_1259 * _1222);
      _1265 = _1243 - (_1259 * _1223);
      _1266 = dot(float3(_1263, _1264, _1265), float3(_1263, _1264, _1265));
      _1270 = rsqrt((_1266 * _1266) + 0.0001f) * _1266;
      _1276 = _debugNormal.y;
      _1278 = _1237 * _1237;
      _1280 = _variableRateShadingParams.z;
      _1282 = saturate(_1280 * _1278);  // [sem: expr_sat]
      _1283 = _variableRateShadingParams.w;
      _1285 = saturate(_1283 * _1278);  // [sem: expr_sat]
      _1286 = log2(_1238);
      _1287 = log2(_1239);
      _1288 = log2(_1240);
      _1292 = _1259 * 2.0f;
      _1293 = _1292 - _1258;
      _1304 = (1.3870968f - (_1270 * 0.516129f)) * sqrt(saturate((_1270 * 0.5f) + 0.5f));
      _1309 = 1.0f - sqrt(saturate(1.0f - (_1304 * _1304)));
      _1310 = _1309 * _1309;
      _1314 = 0.9534794f - ((_1310 * _1310) * (_1309 * 0.9534794f));
      _1315 = _1304 * 0.6451613f;
      _1319 = sqrt(1.0f - (_1315 * _1315)) * 0.5f;
      _1331 = ((_1314 * _1314) * (exp2((((_1293 * _1293) * -0.5f) / (_1282 * _1282)) * 1.442695f) / (_1282 * 2.5066283f))) * exp2(-5.741926f - (_1270 * 5.265837f));
      _1335 = _1292 - (_1276 * _1258);
      _1357 = ((exp2((((_1335 * _1335) * -0.5f) / (_1285 * _1285)) * 1.442695f) / (_1285 * 2.5066283f)) * 0.06511277f) * exp2((_1270 * 24.525816f) + -24.208424f);
      _1367 = min(0.0f, (-0.0f - ((_1331 * exp2(_1319 * _1286)) + (_1357 * exp2(log2(exp2(_1286)) * 0.8f)))));
      _1368 = min(0.0f, (-0.0f - ((_1331 * exp2(_1319 * _1287)) + (_1357 * exp2(log2(exp2(_1287)) * 0.8f)))));
      _1369 = min(0.0f, (-0.0f - ((_1331 * exp2(_1319 * _1288)) + (_1357 * exp2(log2(exp2(_1288)) * 0.8f)))));
      _1378 = saturate(abs(dot(float3(_1241, _1242, _1243), float3(_1221, _1222, _1223))));  // [sem: expr_sat]
      // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
      _1387 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1378, _1237, saturate(sqrt(exp2(_1286 * 1.5f)))), 0.0f);
      // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
      _1390 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1378, _1237, saturate(sqrt(exp2(_1287 * 1.5f)))), 0.0f);
      // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
      _1393 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1378, _1237, saturate(sqrt(exp2(_1288 * 1.5f)))), 0.0f);
      _1398 = min(0.99f, _1387.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _1399 = min(0.99f, _1390.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _1400 = min(0.99f, _1393.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _1401 = min(0.99f, _1387.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _1402 = min(0.99f, _1390.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _1403 = min(0.99f, _1393.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _1404 = _1398 * _1398;
      _1405 = _1399 * _1399;
      _1406 = _1400 * _1400;
      _1407 = _1401 * _1401;
      _1408 = _1402 * _1402;
      _1409 = _1403 * _1403;
      _1410 = _1407 * _1401;
      _1411 = _1408 * _1402;
      _1412 = _1409 * _1403;
      _1413 = 1.0f - _1404;
      _1414 = 1.0f - _1405;
      _1415 = 1.0f - _1406;
      _1425 = _1413 * _1413;
      _1426 = _1414 * _1414;
      _1427 = _1415 * _1415;
      _1428 = _1425 * _1413;
      _1429 = _1426 * _1414;
      _1430 = _1427 * _1415;
      _1438 = min(max(_1237, 0.18f), 0.6f);
      _1439 = _1438 * _1438;
      _1440 = _1439 * 0.25f;
      _1441 = _1439 * 4.0f;
      _1443 = (_1399 + _1398) + _1400;
      _1444 = _1398 / _1443;
      _1445 = _1399 / _1443;
      _1446 = _1400 / _1443;
      _1447 = dot(float3(_1439, _1440, _1441), float3(_1444, _1445, _1446));
      _1448 = _1447 * _1447;
      _1449 = asin(min(max(_1259, -1.0f), 1.0f));
      _1450 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_1444, _1445, _1446));
      _1460 = _1450 * _1450;
      _1483 = (_1402 + _1401) + _1403;
      _1487 = dot(float3(_1439, _1440, _1441), float3((_1401 / _1483), (_1402 / _1483), (_1403 / _1483)));
      _1491 = sqrt((_1487 * _1487) + (_1448 * 2.0f));
      _1509 = (_1487 * 3.0f) + (_1447 * 2.0f);
      _1516 = (((_1410 + _1401) * ((_1404 * 0.7f) + 1.0f)) * _1491) / ((_1509 * _1410) + _1401);
      _1517 = (((_1411 + _1402) * ((_1405 * 0.7f) + 1.0f)) * _1491) / ((_1509 * _1411) + _1402);
      _1518 = (((_1412 + _1403) * ((_1406 * 0.7f) + 1.0f)) * _1491) / ((_1509 * _1412) + _1403);
      _1527 = _1449 - (((_1460 * (((_1404 * 4.0f) * _1407) + (_1425 * 2.0f))) * (1.0f - ((_1407 * 2.0f) / _1425))) / _1428);
      _1534 = _1449 - (((_1460 * (((_1405 * 4.0f) * _1408) + (_1426 * 2.0f))) * (1.0f - ((_1408 * 2.0f) / _1426))) / _1429);
      _1541 = _1449 - (((_1460 * (((_1406 * 4.0f) * _1409) + (_1427 * 2.0f))) * (1.0f - ((_1409 * 2.0f) / _1427))) / _1430);
      _1569 = exp2((((_1449 * _1449) * -0.5f) / _1448) * 1.442695f) * 0.7f;
      _1570 = ((((((_1410 * _1404) / _1428) + ((_1401 * _1404) / _1413)) * 4.3982296f) * exp2((((_1527 * _1527) * -0.5f) / ((_1516 * _1516) + _1448)) * 1.442695f)) + ((((_1387.x + _1367) * 0.25f) - _1367) * 6.2831855f)) * _1569;
      _1571 = ((((((_1411 * _1405) / _1429) + ((_1402 * _1405) / _1414)) * 4.3982296f) * exp2((((_1534 * _1534) * -0.5f) / ((_1517 * _1517) + _1448)) * 1.442695f)) + ((((_1390.x + _1368) * 0.25f) - _1368) * 6.2831855f)) * _1569;
      _1572 = ((((((_1412 * _1406) / _1430) + ((_1403 * _1406) / _1415)) * 4.3982296f) * exp2((((_1541 * _1541) * -0.5f) / ((_1518 * _1518) + _1448)) * 1.442695f)) + ((((_1393.x + _1369) * 0.25f) - _1369) * 6.2831855f)) * _1569;
      if (!(_1144 == 67)) {
        _1577 = max(0.1f, _1220);
      } else {
        _1577 = 1.0f;
      }
      _1587 = max(0.01f, ((_1577 * (_1238 - _1570)) + _1570));
      _1588 = max(0.01f, ((_1577 * (_1239 - _1571)) + _1571));
      _1589 = max(0.01f, ((_1577 * (_1240 - _1572)) + _1572));
      _1591 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_525, _526, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
      _1598 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_946, _526, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
      _1608 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_525, _960, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
      _1618 = __3__36__0__0__g_sceneSpecularHalf.Load(int3(_946, _960, 0));  // [sem: _3__36__0__0__g_sceneSpecularHalf_load]
      _1632 = _exposure4.x;
      _1643 = _1220;
      _1644 = _1224;
      _1645 = _1221;
      _1646 = _1222;
      _1647 = _1223;
      _1648 = _1144;
      _1649 = (min(30000.0f, (_1632 * (((((_1598.x * _932) + (_1591.x * _931)) + (_1608.x * _933)) + (_1618.x * _934)) / _1587))) + _984);
      _1650 = (min(30000.0f, (_1632 * (((((_1598.y * _932) + (_1591.y * _931)) + (_1608.y * _933)) + (_1618.y * _934)) / _1588))) + _985);
      _1651 = (min(30000.0f, (_1632 * (((((_1598.z * _932) + (_1591.z * _931)) + (_1608.z * _933)) + (_1618.z * _934)) / _1589))) + _986);
      _1652 = _1587;
      _1653 = _1588;
      _1654 = _1589;
    }
    _1661 = -0.0f - min(0.0f, (-0.0f - _1649));
    _1662 = -0.0f - min(0.0f, (-0.0f - _1650));
    _1663 = -0.0f - min(0.0f, (-0.0f - _1651));
    _1665 = __3__36__0__0__g_sceneAO.Load(int3(_525, _526, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1672 = __3__36__0__0__g_sceneAO.Load(int3(_946, _526, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1681 = __3__36__0__0__g_sceneAO.Load(int3(_525, _960, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1690 = __3__36__0__0__g_sceneAO.Load(int3(_946, _960, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1697 = (((float(_1672.x) * _932) + (float(_1665.x) * _931)) + (float(_1681.x) * _933)) + (float(_1690.x) * _934);
    bool __defer_1642_1706 = false;
    if ((uint)_1648 > (uint)11) {
      _1704 = ((uint)_1648 < (uint)19);
      if (!((uint)_1648 < (uint)20)) {
        _1707 = _1704;
        __defer_1642_1706 = true;
      } else {
        _1710 = _1704;
        _1711 = true;
      }
    } else {
      if (!((uint)_1648 > (uint)10)) {
        _1707 = false;
        __defer_1642_1706 = true;
      } else {
        _1710 = false;
        _1711 = true;
      }
    }
    if (__defer_1642_1706) {
      _1710 = _1707;
      _1711 = (_1648 == 107);
    }
    _1716 = (_1648 == 65);
    _1717 = _1716 || (_1710 || ((_1648 == 96) || _1711));
    _1720 = select(_1717, float(_1644), 0.0f);
    _1722 = ((uint)(_1648 & 24) > (uint)23);
    if (_1722) {
      _1724 = (_1648 == 29);
      if (_1724) {
        _1729 = float(saturate(_278));
      } else {
        _1729 = 0.0f;
      }
      _1731 = (uint)((half)(_277 * 255.0h));
      if (_186) {
        _1740 = select(((_1731 & 128) != 0), 1.0f, 0.0f);
        _1741 = (((float)((uint)((uint)(_1731 & 127)))) * 0.007874016f);
      } else {
        _1740 = 0.0f;
        _1741 = 0.0f;
      }
      _1742 = half(_1741);
      _1746 = (_1742 > 0.99902344h);
      _1751 = _1742;
      _1752 = (half)(select(((_1648 == 24) || _1724), 0.010002136f, _278));
      _1753 = (half)(select(_1746, 1.0f, _308));
      _1754 = (half)(select(_1746, 1.0f, _309));
      _1755 = (half)(select(_1746, 1.0f, _310));
      _1756 = _1740;
      _1757 = _1729;
    } else {
      _1751 = (half)(select(_1717, 0.0f, _1644));
      _1752 = _278;
      _1753 = _308;
      _1754 = _309;
      _1755 = _310;
      _1756 = 0.0f;
      _1757 = 0.0f;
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
      float3 _rndx_fcBaseColor = float3(float(_1753), float(_1754), float(_1755));
      half4 _rndx_fcShadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_100, _102, 0));
      float _rndx_fcShadowVis = saturate(dot(float3(_rndx_fcShadow.xyz), float3(0.2126f, 0.7152f, 0.0722f)));
      float3 _rndx_fcCorrected = FoliageColorCorrect(_rndx_fcBaseColor, _sunDirection.xyz, _rndx_fcShadowVis, float3(1.0f, 1.0f, 1.0f));
      float3 _rndx_fscColor = FoliageSelectiveColor(_rndx_fcCorrected);
      _1753 = half(_rndx_fscColor.x);
      _1754 = half(_rndx_fscColor.y);
      _1755 = half(_rndx_fscColor.z);
    }
    // RenoDX: <<< [Patch: FoliageColorCorrect]
    _1758 = _1648 & -2;
    _1759 = (_1758 == 66);
    _1760 = (_1648 == 53);
    _1761 = _1760 || _1759;
    _1762 = -0.0f - _1078;
    _1763 = -0.0f - _1079;
    _1764 = -0.0f - _1080;
    _1765 = dot(float3(_1762, _1763, _1764), float3(_732, _733, _734));
    if (_1761) {
      _1769 = abs(_1765);
    } else {
      _1769 = _1765;
    }
    _1770 = saturate(_1769);  // [sem: _1769_sat]
    _1771 = _116.x & 128;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _1772 = (_1771 == 0);
    if (_1772) {
      bool __defer_1773_1789 = false;
      if ((uint)_118 > (uint)51) {
        if (!(((_116.x & 125) == 105) || ((uint)_118 < (uint)68))) {
          __defer_1773_1789 = true;
        } else {
          _1792 = true;
        }
      } else {
        if ((uint)_118 > (uint)10) {
          if ((uint)_118 < (uint)20) {
            if (_208 == 14) {
              __defer_1773_1789 = true;
            } else {
              _1792 = true;
            }
          } else {
            if (!((_116.x & 125) == 105)) {
              __defer_1773_1789 = true;
            } else {
              _1792 = true;
            }
          }
        } else {
          __defer_1773_1789 = true;
        }
      }
      if (__defer_1773_1789) {
        _1792 = (_118 == 98);
      }
    } else {
      _1792 = true;
    }
    [branch]
    if (_1722) {
      _1801 = (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(_100, _102, 0)))).x) & 16777215)))) * 5.960465e-08f);
    } else {
      _1801 = _113.x;
    }
    _1803 = _projToPrevProj[0].x;
    _1804 = _projToPrevProj[1].x;
    _1805 = _projToPrevProj[3].x;
    _1807 = _projToPrevProj[0].y;
    _1808 = _projToPrevProj[1].y;
    _1809 = _projToPrevProj[3].y;
    _1811 = _projToPrevProj[0].z;
    _1812 = _projToPrevProj[1].z;
    _1813 = _projToPrevProj[3].z;
    _1815 = _projToPrevProj[0].w;
    _1816 = _projToPrevProj[1].w;
    _1817 = _projToPrevProj[3].w;
    _1829 = mad(_1813, _1801, mad(_1809, _1036, (_1805 * _1034))) + _1817;
    if (_1792) {
      _1836 = __3__36__0__0__g_velocity.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1842 = (_1836.x * 2.0f);
      _1843 = (_1836.y * 2.0f);
    } else {
      _1842 = (((mad(_1811, _1801, mad(_1807, _1036, (_1803 * _1034))) + _1815) / _1829) - _1034);
      _1843 = (((mad(_1812, _1801, mad(_1808, _1036, (_1804 * _1034))) + _1816) / _1829) - _1036);
    }
    _1845 = _553 / max(1e-07f, _1801);
    _1848 = (_1842 * 0.5f) + _110;
    _1849 = _111 - (_1843 * 0.5f);
    _1857 = select((((_1848 < 0.0f) || (_1848 > 1.0f)) || ((_1849 < 0.0f) || (_1849 > 1.0f))), 1.0f, 0.0f);
    _1859 = _bufferSizeAndInvSize.x;
    _1860 = _bufferSizeAndInvSize.y;
    _1863 = (_1859 * _1848) + -0.5f;
    _1864 = (_1860 * _1849) + -0.5f;
    _1867 = (int)(floor(_1863));
    _1868 = (int)(floor(_1864));
    _1869 = (float)((int)(_1867));
    _1870 = (float)((int)(_1868));
    _1873 = _bufferSizeAndInvSize.z;
    _1874 = _bufferSizeAndInvSize.w;
    _1875 = (_1869 + 0.5f) * _1873;
    _1876 = (_1870 + 0.5f) * _1874;
    _1878 = __3__36__0__0__g_depthOpaquePrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1875, _1876));  // [sem: _3__36__0__0__g_depthOpaquePrev_gather]
    _1901 = mad(((uint)((uint)(_1878.w)) >> 24), 16777216, mad(((uint)((uint)(_1878.z)) >> 24), 65536, mad(((uint)((uint)(_1878.y)) >> 24), 256, ((uint)((uint)(_1878.x)) >> 24))));
    if (_1772) {
      bool __defer_1902_1920 = false;
      if ((uint)_118 > (uint)51) {
        if (!((_118 == 98) || (((_116.x & 125) == 105) || ((uint)_118 < (uint)68)))) {
          __defer_1902_1920 = true;
        } else {
          _1931 = 0.0f;
        }
      } else {
        if ((uint)_118 > (uint)10) {
          if ((uint)_118 < (uint)20) {
            if (_208 == 14) {
              __defer_1902_1920 = true;
            } else {
              _1931 = 0.0f;
            }
          } else {
            if (!((_116.x & 125) == 105)) {
              __defer_1902_1920 = true;
            } else {
              _1931 = 0.0f;
            }
          }
        } else {
          __defer_1902_1920 = true;
        }
      }
      if (__defer_1902_1920) {
        _1922 = _diffViewPosAccurate.x;
        _1923 = _diffViewPosAccurate.y;
        _1924 = _diffViewPosAccurate.z;
        _1926 = _viewDir.x;
        _1927 = _viewDir.y;
        _1928 = _viewDir.z;
        _1931 = dot(float3(_1926, _1927, _1928), float3(_1922, _1923, _1924));
      }
    } else {
      _1931 = 0.0f;
    }
    _1937 = _screenPercentage.x;
    _1938 = _screenPercentage.y;
    _1939 = _1937 * 2.0f;
    _1940 = _1939 * abs(_110 + -0.5f);
    _1941 = _1938 * 2.0f;
    _1942 = _1941 * abs(_111 + -0.5f);
    _1946 = sqrt(dot(float2(_1940, _1942), float2(_1940, _1942)) + 1.0f) * _1845;
    _1963 = _1939 * abs(_1848 + -0.5f);
    _1964 = _1941 * abs(_1849 + -0.5f);
    _1967 = sqrt(dot(float2(_1963, _1964), float2(_1963, _1964)) + 1.0f);
    _1982 = _639 || ((uint)((int)(_1648) + (int)(-97)) < (uint)2);
    _1984 = _1845 * _1845;
    _1986 = (_1984 * select(_1982, 0.5f, 0.2f)) + 1.0f;
    _1990 = ((uint)((int)(_1648) + (int)(-52)) < (uint)16);
    if (_1990) {
      _1993 = _diffViewPosAccurate.x;
      _1994 = _diffViewPosAccurate.y;
      _1995 = _diffViewPosAccurate.z;
      _2009 = (1000.0f - (saturate((float)((bool)((sqrt(((_1993 * _1993) + (_1994 * _1994)) + (_1995 * _1995)) * 50.0f) > 1.0f))) * 875.0f));
    } else {
      _2009 = 50.0f;
    }
    _2015 = select(_1990, 0.0f, ((_574 * 0.1f) * max(0.0f, (_1845 + -1.0f))));
    _2020 = max(0.0f, (abs(_1946 - (_1967 * ((_553 / max(1e-07f, (((float)((uint)((uint)(_1878.x & 16777215)))) * 5.960465e-08f))) - _1931))) - _2015));
    _2021 = max(0.0f, (abs(_1946 - (_1967 * ((_553 / max(1e-07f, (((float)((uint)((uint)(_1878.y & 16777215)))) * 5.960465e-08f))) - _1931))) - _2015));
    _2022 = max(0.0f, (abs(_1946 - (_1967 * ((_553 / max(1e-07f, (((float)((uint)((uint)(_1878.z & 16777215)))) * 5.960465e-08f))) - _1931))) - _2015));
    _2023 = max(0.0f, (abs(_1946 - (_1967 * ((_553 / max(1e-07f, (((float)((uint)((uint)(_1878.w & 16777215)))) * 5.960465e-08f))) - _1931))) - _2015));
    _2024 = _2020 * _2020;
    _2025 = _2021 * _2021;
    _2026 = _2022 * _2022;
    _2027 = _2023 * _2023;
    _2029 = (-1.442695f / ((_1984 * 0.1f) + 1.0f)) * select(_1982, 0.2f, _2009);
    _2042 = select((_2024 > _1986), 0.0f, exp2(_2029 * _2024));
    _2043 = select((_2025 > _1986), 0.0f, exp2(_2025 * _2029));
    _2044 = select((_2026 > _1986), 0.0f, exp2(_2026 * _2029));
    _2045 = select((_2027 > _1986), 0.0f, exp2(_2027 * _2029));
    if (!_1722) {
      _2047 = _1901 & 127;
      _2048 = _1901 & 32512;
      _2049 = _1901 & 8323072;
      _2050 = _1901 & 2130706432;
      _2072 = ((uint)((int)(_2047) + (int)(-52)) < (uint)16);
      _2074 = ((uint)((uint)(_1901)) >> 8) & 127;
      _2076 = ((uint)((int)(_2074) + (int)(-52)) < (uint)16);
      _2078 = ((uint)((uint)(_1901)) >> 16) & 127;
      _2080 = ((uint)((int)(_2078) + (int)(-52)) < (uint)16);
      _2082 = ((uint)((uint)(_1901)) >> 24) & 127;
      _2084 = ((uint)((int)(_2082) + (int)(-52)) < (uint)16);
      _2097 = ((uint)((int)(_118) + (int)(-52)) < (uint)16);
      _2099 = (_1771 != 0) || _2097;
      _2108 = (_1648 == 6);
      _2130 = ((uint)((int)(_1648) + (int)(-105)) < (uint)3);
      _2188 = (_2042 * ((float)((bool)((_676 || ((_2047 != 53) && ((_1901 & 126) != 66))) && (!((_2099 ^ (((_1901 & 128) != 0) || _2072)) || ((_2108 ^ (_2047 == 6)) || ((_2097 ^ _2072) || (_2130 ^ ((_2047 == 107) || ((uint)((int)(_2047) + (int)(-105)) < (uint)2)))))))))));
      _2189 = (_2043 * ((float)((bool)((_676 || ((_2048 != 13568) && ((_1901 & 32256) != 16896))) && (!((_2099 ^ (((_1901 & 32768) != 0) || _2076)) || ((_2108 ^ (_2048 == 1536)) || ((_2097 ^ _2076) || (_2130 ^ (((_1901 & 32000) == 26880) || (_2048 == 27136)))))))))));
      _2190 = (_2044 * ((float)((bool)((_676 || ((_2049 != 3473408) && ((_1901 & 8257536) != 4325376))) && (!((_2099 ^ (((_1901 & 8388608) != 0) || _2080)) || ((_2108 ^ (_2049 == 393216)) || ((_2097 ^ _2080) || (_2130 ^ (((_1901 & 8192000) == 6881280) || (_2049 == 6946816)))))))))));
      _2191 = (_2045 * ((float)((bool)((_676 || ((_2050 != 889192448) && ((_1901 & 2113929216) != 1107296256))) && (!((_2099 ^ (((int)_1901 < (int)0) || _2084)) || ((_2108 ^ (_2050 == 100663296)) || ((_2097 ^ _2084) || (_2130 ^ (((_1901 & 2097152000) == 1761607680) || (_2050 == 1778384896)))))))))));
      _2192 = ((int)(uint)((int)(((_2050 == 671088640) || ((uint)((int)(_2082) + (int)(-12)) < (uint)9)) || (((_2049 == 2621440) || ((uint)((int)(_2078) + (int)(-12)) < (uint)9)) || (((_2047 == 40) || ((uint)((int)(_2047) + (int)(-12)) < (uint)9)) || ((_2048 == 10240) || ((uint)((int)(_2074) + (int)(-12)) < (uint)9)))))));
    } else {
      _2188 = _2042;
      _2189 = _2043;
      _2190 = _2044;
      _2191 = _2045;
      _2192 = 0;
    }
    _2194 = __3__36__0__0__g_sceneNormalPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1875, _1876));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather]
    _2213 = min(1.0f, ((((float)((uint)((uint)(_2194.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2214 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2194.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2215 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2194.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2217 = rsqrt(dot(float3(_2213, _2214, _2215), float3(_2213, _2214, _2215)));  // [sem: invLength]
    _2222 = saturate(dot(float3(_732, _733, _734), float3((_2217 * _2213), (_2217 * _2214), (_2217 * _2215))));  // [sem: expr_sat]
    _2237 = min(1.0f, ((((float)((uint)((uint)(_2194.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2238 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2194.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2239 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2194.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2241 = rsqrt(dot(float3(_2237, _2238, _2239), float3(_2237, _2238, _2239)));  // [sem: invLength]
    _2246 = saturate(dot(float3(_732, _733, _734), float3((_2241 * _2237), (_2241 * _2238), (_2241 * _2239))));  // [sem: expr_sat]
    _2261 = min(1.0f, ((((float)((uint)((uint)(_2194.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2262 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2194.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2263 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2194.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2265 = rsqrt(dot(float3(_2261, _2262, _2263), float3(_2261, _2262, _2263)));  // [sem: invLength]
    _2270 = saturate(dot(float3(_732, _733, _734), float3((_2265 * _2261), (_2265 * _2262), (_2265 * _2263))));  // [sem: expr_sat]
    _2285 = min(1.0f, ((((float)((uint)((uint)(_2194.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2286 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2194.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2287 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2194.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2289 = rsqrt(dot(float3(_2285, _2286, _2287), float3(_2285, _2286, _2287)));  // [sem: invLength]
    _2294 = saturate(dot(float3(_732, _733, _734), float3((_2289 * _2285), (_2289 * _2286), (_2289 * _2287))));  // [sem: expr_sat]
    _2297 = select((_1760 || (_1759 || _1982)), 0.01f, 1.0f);
    _2314 = _1863 - _1869;
    _2315 = _1864 - _1870;
    _2316 = 1.0f - _2314;
    _2317 = 1.0f - _2315;
    _2322 = (_2316 * _2315) * _2188;
    _2324 = (_2315 * _2314) * _2189;
    _2326 = (_2317 * _2314) * _2190;
    _2328 = (_2317 * _2316) * _2191;
    _2330 = saturate(select(_1722, 1.0f, (pow(_2270, _2297))) * _2322);  // [sem: expr_sat]
    _2331 = saturate(select(_1722, 1.0f, (pow(_2294, _2297))) * _2324);  // [sem: expr_sat]
    _2332 = saturate(select(_1722, 1.0f, (pow(_2246, _2297))) * _2326);  // [sem: expr_sat]
    _2333 = saturate(select(_1722, 1.0f, (pow(_2222, _2297))) * _2328);  // [sem: expr_sat]
    _2336 = asint(__3__37__0__0__g_structureCounterBuffer.Load(8));
    _2337 = WaveReadLaneFirst(_2336);
    [branch]
    if (!(_2337 == 0)) {
      _2345 = (((uint)(__3__36__0__0__g_tiledManyLightsMasks.Load(int3(((int)(_100) >> 5), ((int)(_102) >> 5), 0)))).x) & 4;
      _2347 = (uint)((uint)(_2345)) >> 2;
      if (!(_2345 == 0)) {
        _2355 = max((saturate(dot(float3(_1661, _1662, _1663), float3(0.212671f, 0.71516f, 0.072169f)) * 0.01f) * 0.875f), _1857);
        _2356 = _2347;
      } else {
        _2355 = _1857;
        _2356 = _2347;
      }
    } else {
      _2355 = _1857;
      _2356 = 0;
    }
    _2358 = _temporalReprojectionParams.w;
    _2360 = _environmentLightingHistory[1].w;
    _2363 = _renderParams.y;
    _2366 = saturate(max(_2355, ((_2360 + _2358) + _2363)));  // [sem: expr_sat]
    _2367 = (uint)((uint)(_1868)) + (uint)(1);
    _2369 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1867, _2367, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2374 = (uint)((uint)(_1867)) + (uint)(1);
    _2375 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_2374, _2367, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2380 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_2374, _1868, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2385 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1867, _1868, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2390 = dot(float4(_2330, _2331, _2332, _2333), float4(1.0f, 1.0f, 1.0f, 1.0f));
    // [sem: expr_sat]
    _2399 = saturate(dot(float4(_2330, _2331, _2332, _2333), float4(float(_2369.w), float(_2375.w), float(_2380.w), float(_2385.w))) * (1.0f / max(1.0f, _2390)));
    _2404 = sqrt((_1843 * _1843) + (_1842 * _1842)) * 50.0f;
    if (_1990) {
      _2413 = saturate(1.0f - _2404);  // [sem: expr_sat]
    } else {
      _2413 = (1.0f - (saturate(_2404) * 0.5f));  // [sem: expr_sat]
    }
    _2415 = _bufferSizeAndInvSize.w;
    _2417 = max(1.0f, (_2415 * 2160.0f));
    _2420 = min(31.0f, ((_2413 * 15.0f) * _2417));
    _2421 = (_1648 == 29);
    if (_2421) {
      _2425 = min(2.0f, _2420);
    } else {
      _2425 = _2420;
    }
    _2426 = (_1648 == 24);
    _2427 = select(_2426, 1.0f, _2399);
    _2430 = __3__36__0__0__g_manyLightsMoments.SampleLevel(__3__40__0__0__g_sampler, float2(_110, _111), 0.0f);  // [sem: _3__36__0__0__g_manyLightsMoments_sampleLod]
    _2435 = saturate(_2430.w);  // [sem: expr_sat]
    _2437 = 1.0f / max(1e-06f, _2390);
    _2439 = _2437 * _2330;
    _2440 = _2437 * _2331;
    _2441 = _2437 * _2332;
    _2442 = _2437 * _2333;
    if (!((_2437 * _2390) == 0.0f)) {
      _2452 = _renderParams.z;
      _2457 = saturate(saturate(max(_2366, (1.0f / ((saturate((_2427 * _2427) * 4.0f) * _2425) + 1.0f))) + _2452));  // [sem: expr_sat]
    } else {
      _2457 = 1.0f;  // [sem: expr_sat]
    }
    _2498 = _exposure4.x;
    _2499 = 1.0f / _2498;
    _2500 = _exposure4.y;
    _2516 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2442 * float(_2385.x)) + ((_2441 * float(_2380.x)) + ((_2439 * float(_2369.x)) + (_2440 * float(_2375.x))))))) * _2500)))));
    _2517 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2442 * float(_2385.y)) + ((_2441 * float(_2380.y)) + ((_2439 * float(_2369.y)) + (_2440 * float(_2375.y))))))) * _2500)))));
    _2518 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2442 * float(_2385.z)) + ((_2441 * float(_2380.z)) + ((_2439 * float(_2369.z)) + (_2440 * float(_2375.z))))))) * _2500)))));
    bool __defer_2456_2548 = false;
    bool __defer_2456_2543 = false;
    if (_2363 == 0.0f) {
      if (_1759) {
        _2549 = _2516;
        _2550 = _2517;
        _2551 = _2518;
        _2552 = _2457;
        __defer_2456_2548 = true;
      } else {
        if (!_1760) {
          _2523 = dot(float3(_2516, _2517, _2518), float3(0.212671f, 0.71516f, 0.072169f));
          _2539 = ((min(_2523, _2430.y) / max(1e-06f, _2523)) * _2435) + saturate(1.0f - _2435);
          _2544 = saturate(((_2435 * 0.5f) * saturate(((_2430.x - _2523) * 2.0f) / max(1e-06f, _2430.x))) + _2457);  // [sem: expr_sat]
          _2545 = (_2539 * _2516);
          _2546 = (_2539 * _2517);
          _2547 = (_2539 * _2518);
        } else {
          _2544 = _2457;  // [sem: expr_sat]
          _2545 = _2516;
          _2546 = _2517;
          _2547 = _2518;
        }
        __defer_2456_2543 = true;
      }
    } else {
      _2544 = _2457;  // [sem: expr_sat]
      _2545 = _2516;
      _2546 = _2517;
      _2547 = _2518;
      __defer_2456_2543 = true;
    }
    if (__defer_2456_2543) {
      if (!_2426) {
        _2549 = _2545;
        _2550 = _2546;
        _2551 = _2547;
        _2552 = _2544;
        __defer_2456_2548 = true;
      } else {
        _2556 = _2545;
        _2557 = _2546;
        _2558 = _2547;
        _2559 = _2544;
        _2560 = 0.0f;  // [sem: expr_sat]
      }
    }
    if (__defer_2456_2548) {
      _2556 = _2549;
      _2557 = _2550;
      _2558 = _2551;
      _2559 = _2552;
      _2560 = saturate(_2399 + 0.0625f);  // [sem: expr_sat]
    }
    _2567 = (_2559 * (_1661 - _2556)) + _2556;
    _2568 = (_2559 * (_1662 - _2557)) + _2557;
    _2569 = (_2559 * (_1663 - _2558)) + _2558;
    __3__38__0__1__g_diffuseResultUAV[int2(_100, _102)] = float4((half)(half(_2567)), (half)(half(_2568)), (half)(half(_2569)), (half)(half(_2560)));
    _2576 = float(_1753);
    _2577 = float(_1754);
    _2578 = float(_1755);
    if (_1648 == 52) {
      _2585 = saturate(((_2577 + _2576) + _2578) * 1.2f);  // [sem: expr_sat]
    } else {
      _2585 = 1.0f;  // [sem: expr_sat]
    }
    _2586 = float(_1751);
    _2592 = (0.7f / min(max(max(max(_2576, _2577), _2578), 0.01f), 0.7f)) * _2585;
    _2602 = (((_2592 * _2576) + -0.04f) * _2586) + 0.04f;
    _2603 = (((_2592 * _2577) + -0.04f) * _2586) + 0.04f;
    _2604 = (((_2592 * _2578) + -0.04f) * _2586) + 0.04f;
    _2605 = select(_1722, 1.0f, ((((float(_1672.y) * _932) + (float(_1665.y) * _931)) + (float(_1681.y) * _933)) + (float(_1690.y) * _934)));
    if (!_1722) {
      _2610 = saturate(1.0f - _1697);  // [sem: expr_sat]
    } else {
      _2610 = 1.0f;  // [sem: expr_sat]
    }
    _2614 = (_1648 == 98) || (_1758 == 96);
    if (!_2614) {
      bool __branch_chain_2615;
      if ((uint)((int)(_1648) + (int)(-105)) < (uint)2) {
        _2622 = _186;
        __branch_chain_2615 = true;
      } else {
        if (!((uint)((int)(_1648) + (int)(-11)) < (uint)9)) {
          _2622 = false;
          __branch_chain_2615 = true;
        } else {
          _2665 = 0.0h;
          _2666 = _1648;
          _2667 = 0.0f;
          _2668 = 0.0f;
          _2669 = 0.0f;
          __branch_chain_2615 = false;
        }
      }
      if (__branch_chain_2615) {
        _2624 = (_1648 == 107) || _2622;
        _2627 = select(_2624, 0.0f, _1751);
        if (_2624 || (!_1716)) {
          bool __defer_2628_2647 = false;
          if (!(_1648 == 33)) {
            if (_1648 == 54) {
              if (!((((int)((uint)((_1100 * 255.0f) + 0.5f))) & 112) == 0)) {
                __defer_2628_2647 = true;
              } else {
                _2665 = _2627;
                _2666 = 52;
                _2667 = 0.0f;
                _2668 = 0.0f;
                _2669 = 0.0f;
              }
            } else {
              if (_1648 == 55) {
                _2665 = _2627;
                _2666 = select(((((int)((uint)((_1100 * 255.0f) + 0.5f))) & 127) == 0), 52, 55);
                _2667 = 0.0f;
                _2668 = 0.0f;
                _2669 = 0.0f;
              } else {
                _2665 = _2627;
                _2666 = _1648;
                _2667 = 0.0f;
                _2668 = 0.0f;
                _2669 = 0.0f;
              }
            }
          } else {
            __defer_2628_2647 = true;
          }
          if (__defer_2628_2647) {
            _2650 = (uint)((_1100 * 255.0f) + 0.5f);
            _2652 = ((uint)((uint)(_2650)) >> 4) & 7;
            if (!(_2652 == 0)) {
              _2659 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_2652) + (int)(1)))];
              _2660 = _2659.x;
              _2661 = _2659.y;
              _2665 = _2627;
              _2666 = _1648;
              _2667 = min((1.0f - _2661), _2660);
              _2668 = (((float)((uint)((uint)(_2650 & 15)))) * 0.06666667f);
              _2669 = _2660;
            } else {
              _2665 = _2627;
              _2666 = _1648;
              _2667 = 0.0f;
              _2668 = 0.0f;
              _2669 = 0.0f;
            }
          }
        } else {
          _2665 = 0.0h;
          _2666 = 65;
          _2667 = 0.0f;
          _2668 = 0.0f;
          _2669 = 0.0f;
        }
      }
    } else {
      _2665 = 0.0h;
      _2666 = _1648;
      _2667 = 0.0f;
      _2668 = 0.0f;
      _2669 = 0.0f;
    }
    _2670 = float(_1752);
    _2671 = max(0.1f, _2670);
    _2675 = (_1075 * _1075) + (_1073 * _1073);
    _2678 = sqrt(_2675 + (_1074 * _1074)) * 2.0f;
    [branch]
    if (_1752 < 0.099975586h) {
      _2687 = ((__3__36__0__0__g_specularRayHitDistance.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_110, _111), 0.0f)).x);
    } else {
      _2687 = min(1000.0f, _2678);
    }
    _2690 = _nearFarProj.x;
    _2691 = _2690 / (_2687 + _122);
    _2693 = _projToPrevProj[0].x;
    _2694 = _projToPrevProj[1].x;
    _2695 = _projToPrevProj[3].x;
    _2697 = _projToPrevProj[0].y;
    _2698 = _projToPrevProj[1].y;
    _2699 = _projToPrevProj[3].y;
    _2701 = _projToPrevProj[0].z;
    _2702 = _projToPrevProj[1].z;
    _2703 = _projToPrevProj[3].z;
    _2705 = _projToPrevProj[0].w;
    _2706 = _projToPrevProj[1].w;
    _2707 = _projToPrevProj[3].w;
    _2709 = mad(_2697, _1036, (_2693 * _1034));
    _2713 = mad(_2698, _1036, (_2694 * _1034));
    _2717 = mad(_2699, _1036, (_2695 * _1034));
    _2719 = mad(_2703, _2691, _2717) + _2707;
    _2727 = mad(_2703, _113.x, _2717) + _2707;
    _2728 = (mad(_2701, _113.x, _2709) + _2705) / _2727;
    _2729 = (mad(_2702, _113.x, _2713) + _2706) / _2727;
    _2730 = _2728 - _1034;
    _2731 = _2729 - _1036;
    _2732 = ((mad(_2701, _2691, _2709) + _2705) / _2719) - _2728;
    _2733 = ((mad(_2702, _2691, _2713) + _2706) / _2719) - _2729;
    _2740 = _renderParams.y;
    _2742 = _2666 & -2;
    _2745 = (_2666 == 29);
    _2747 = select((_2745 || ((_2742 == 24) || (_2740 > 0.0f))), 1.0f, _2605);
    _2748 = _2747 * ((((_995.x * _932) + (_988.x * _931)) + (_1005.x * _933)) + (_1015.x * _934));
    _2749 = _2747 * ((((_995.y * _932) + (_988.y * _931)) + (_1005.y * _933)) + (_1015.y * _934));
    _2750 = _2747 * ((((_995.z * _932) + (_988.z * _931)) + (_1005.z * _933)) + (_1015.z * _934));
    _2751 = float(_2665);
    _2753 = _cavityParams.y;
    _2756 = min(max((_2753 + -1.0f), 0.0f), 2.0f);
    // [sem: expr_sat]
    _2782 = saturate(saturate(1.0f - (((_2751 * _122) / max(0.001f, _1770)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_2756 * 0.075f)) + max(0.02f, _2670)) + (saturate(_122 * 0.025f) * 0.1f)) * min(max((_122 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_2751) * 0.75f)));
    if (_2666 == 64) {
      _2791 = ((saturate(_122 * 0.25f) * (_2782 + -0.39990234f)) + 0.39990234f);
    } else {
      _2791 = _2782;
    }
    _2793 = (_2756 * 16.0f) + 16.0f;
    _2799 = select((_2756 > 1.0f), 0.0f, saturate((1.0f / _2793) * (_122 - _2793)));
    if (_2666 == 105) {
      _2810 = 1.0f;
      _2814 = select((_2666 == 65), 0.0f, _2810);
    } else {
      if (!((uint)(_2666 & 24) > (uint)23)) {
        _2810 = select((_2666 == 107), 1.0f, ((_2799 + _2791) - (_2799 * _2791)));
        _2814 = select((_2666 == 65), 0.0f, _2810);
      } else {
        _2814 = 0.0f;
      }
    }
    _2816 = _lightingParams.y;
    _2820 = saturate(_122 * 0.0625f);  // [sem: expr_sat]
    // [sem: expr_sat]
    _2824 = saturate(1.0f - (select((_2816 == 0.0f), 0.0f, _2814) * _2820)) * saturate(sqrt((_2733 * _2733) + (_2732 * _2732)));
    bool __defer_2813_2835 = false;
    if ((uint)_2666 > (uint)51) {
      if ((uint)_2666 < (uint)68) {
        if ((_2666 == 53) || (_2742 == 66)) {
          __defer_2813_2835 = true;
        } else {
          _2838 = _2671;
        }
      } else {
        _2838 = _2671;
      }
    } else {
      if (_2742 == 66) {
        __defer_2813_2835 = true;
      } else {
        _2838 = _2671;
      }
    }
    if (__defer_2813_2835) {
      _2838 = max(0.9f, _2671);
    }
    _2839 = _2838 * _2838;
    _2840 = _2839 * _2839;
    _2853 = (((_2840 * _2270) - _2270) * _2270) + 1.0f;
    _2854 = (((_2840 * _2294) - _2294) * _2294) + 1.0f;
    _2855 = (((_2840 * _2246) - _2246) * _2246) + 1.0f;
    _2856 = (((_2840 * _2222) - _2222) * _2222) + 1.0f;
    _2873 = select(_2745, 1.0f, saturate((_2840 / (_2853 * _2853)) * _2270));
    _2874 = select(_2745, 1.0f, saturate((_2840 / (_2854 * _2854)) * _2294));
    _2875 = select(_2745, 1.0f, saturate((_2840 / (_2855 * _2855)) * _2246));
    _2876 = select(_2745, 1.0f, saturate((_2840 / (_2856 * _2856)) * _2222));
    _2896 = (((((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_2374, _2367, 0))).x) * saturate(_2324)) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1867, _2367, 0))).x) * saturate(_2322))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_2374, _1868, 0))).x) * saturate(_2326))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1867, _1868, 0))).x) * saturate(_2328));
    _2912 = exp2(log2(saturate(max(((1.0f - _2671) * 0.75f), (1.0f - _1770)))) * 0.1f);
    _2914 = (_2671 * _2671) + 1.001f;
    _2930 = select(_2745, 1.0f, saturate((_2417 * _2417) * exp2(((((_2824 * 40.0f) * ((_2912 + _2914) / (_2914 - _2912))) + 1.0f) * 0.5f) * log2(saturate(_2671 * 1.5f)))));
    if (((uint)((int)((uint)((uint)(_2666)) + (uint)(-12))) < (uint)9) || ((_2192 != 0) || (_2666 == 40))) {
      _2944 = ((saturate(_122 * 0.005f) * (_2930 + -1.0f)) + 1.0f);
      _2945 = false;
      _2946 = max(0.25f, _2896);
    } else {
      _2944 = _2930;
      _2945 = true;
      _2946 = _2896;
    }
    _2947 = _1842 - _2730;
    _2948 = _1843 - _2731;
    _2950 = ((uint)((int)((uint)((uint)(_2666)) + (uint)(-52))) < (uint)16);
    if (_2950 || (_1792 && _2945)) {
      _2963 = (31.0f - (saturate(sqrt((_2948 * _2948) + (_2947 * _2947)) * 200.0f) * 24.0f));
    } else {
      _2963 = 63.0f;
    }
    _2968 = (_2671 * 3.0f) * saturate(1.0f - (_2824 * 20.0f));
    if (_2950) {
      _2972 = max(3.0f, _2968);
    } else {
      _2972 = _2968;
    }
    _2982 = _renderParams.z;
    if (_2982 > 0.0f) {
      _2989 = saturate((_2824 * 200.0f) + 0.125f);  // [sem: expr_sat]
    } else {
      _2989 = 0.0f;  // [sem: expr_sat]
    }
    _2990 = max(max(saturate(_2366), min(0.25f, saturate(max(0.0f, (1.0f / (max(_2972, ((_2946 * _2944) * _2963)) + 1.0f)))))), _2989);
    _2992 = ((uint)(_2666 & 24) > (uint)23);
    [branch]
    if (_2992) {
      _2999 = _bufferSizeAndInvSize.x;
      _3000 = _bufferSizeAndInvSize.y;
      _3003 = (_2999 * ((_2730 * 0.5f) + _110)) + -0.5f;
      _3004 = (_3000 * (_111 - (_2731 * 0.5f))) + -0.5f;
      _3007 = (int)(floor(_3003));
      _3008 = (int)(floor(_3004));
      _3009 = (float)((int)(_3007));
      _3010 = (float)((int)(_3008));
      _3011 = _3003 - _3009;
      _3012 = _3004 - _3010;
      _3013 = 1.0f - _3011;
      _3014 = 1.0f - _3012;
      _3015 = _3014 * _3013;
      _3016 = _3014 * _3011;
      _3017 = _3013 * _3012;
      _3018 = _3012 * _3011;
      [branch]
      if (_2745) {
        _3021 = _bufferSizeAndInvSize.w;
        _3024 = _bufferSizeAndInvSize.z;
        // [sem: _3__36__0__0__g_stencilPrev_gather]
        _3040 = __3__36__0__0__g_stencilPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(((_3009 + 0.5f) * _3024), ((_3010 + 0.5f) * _3021)));
        _3047 = mad(_3040.w, 16777216, mad(_3040.z, 65536, mad(_3040.y, 256, _3040.x)));
        // [sem: expr_sat]
        _3076 = saturate(((float)((bool)(((uint)(_3047 & 24) > (uint)23) && ((_3047 & 127) != 24)))) * saturate((_2873 * _2188) * _3017));
        // [sem: expr_sat]
        _3077 = saturate(((float)((bool)(((uint)(_3047 & 6144) > (uint)5888) && ((_3047 & 32512) != 6144)))) * saturate((_2874 * _2189) * _3018));
        // [sem: expr_sat]
        _3078 = saturate(((float)((bool)(((uint)(_3047 & 1572864) > (uint)1507328) && ((_3047 & 8323072) != 1572864)))) * saturate((_2875 * _2190) * _3016));
        // [sem: expr_sat]
        _3079 = saturate(((float)((bool)(((uint)(_3047 & 402653184) > (uint)385875968) && ((_3047 & 2130706432) != 402653184)))) * saturate((_2876 * _2191) * _3015));
        _3103 = max(saturate(min(max(((_1757 / ((_642 * 0.005f) + 1.0f)) + (_2824 * 500.0f)), 0.03125f), 0.5f) + _2990), saturate(1.0f - dot(float4(_3076, _3077, _3078, _3079), float4(1.0f, 1.0f, 1.0f, 1.0f))));
        _3104 = _3007;
        _3105 = _3008;
        _3106 = _3076;  // [sem: expr_sat]
        _3107 = _3077;  // [sem: expr_sat]
        _3108 = _3078;  // [sem: expr_sat]
        _3109 = _3079;  // [sem: expr_sat]
      } else {
        _3103 = (saturate((sqrt((_2731 * _2731) + (_2730 * _2730)) * 50.0f) + 0.125f) * 0.875f);
        _3104 = _3007;
        _3105 = _3008;
        _3106 = _3017;  // [sem: expr_sat]
        _3107 = _3018;  // [sem: expr_sat]
        _3108 = _3016;  // [sem: expr_sat]
        _3109 = _3015;  // [sem: expr_sat]
      }
    } else {
      _3103 = _2990;
      _3104 = _1867;
      _3105 = _1868;
      _3106 = saturate(_2873 * _2322);  // [sem: expr_sat]
      _3107 = saturate(_2874 * _2324);  // [sem: expr_sat]
      _3108 = saturate(_2875 * _2326);  // [sem: expr_sat]
      _3109 = saturate(_2876 * _2328);  // [sem: expr_sat]
    }
    _3110 = (uint)((uint)(_3105)) + (uint)(1);
    _3112 = __3__36__0__0__g_specularResultPrev.Load(int3(_3104, _3110, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3125 = (uint)((uint)(_3104)) + (uint)(1);
    _3126 = __3__36__0__0__g_specularResultPrev.Load(int3(_3125, _3110, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3143 = __3__36__0__0__g_specularResultPrev.Load(int3(_3125, _3105, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3160 = __3__36__0__0__g_specularResultPrev.Load(int3(_3104, _3105, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3189 = 1.0f / max(((_2820 * 0.000999f) + 1e-06f), dot(float4(_3106, _3107, _3108, _3109), float4(1.0f, 1.0f, 1.0f, 1.0f)));
    _3191 = -0.0f - (min(0.0f, (-0.0f - ((((float(_3112.x) * _3106) + (float(_3126.x) * _3107)) + (float(_3143.x) * _3108)) + (float(_3160.x) * _3109)))) * _3189);
    _3193 = -0.0f - (min(0.0f, (-0.0f - ((((float(_3112.y) * _3106) + (float(_3126.y) * _3107)) + (float(_3143.y) * _3108)) + (float(_3160.y) * _3109)))) * _3189);
    _3195 = -0.0f - (min(0.0f, (-0.0f - ((((float(_3112.z) * _3106) + (float(_3126.z) * _3107)) + (float(_3143.z) * _3108)) + (float(_3160.z) * _3109)))) * _3189);
    _3196 = _3189 * min(0.0f, (-0.0f - ((((float(_3112.w) * _3106) + (float(_3126.w) * _3107)) + (float(_3143.w) * _3108)) + (float(_3160.w) * _3109))));
    _3205 = max(_3103, select(_2950, 0.0f, (saturate(max(0.0f, saturate(((1.0f - _2605) - _2610) * 2.0f))) * 0.25f)));
    if ((_2666 != 53) && ((_2742 != 66) && (_2740 == 0.0f))) {
      _3212 = dot(float3(_3191, _3193, _3195), float3(0.212671f, 0.71516f, 0.072169f));
      _3213 = dot(float3(_2748, _2749, _2750), float3(0.212671f, 0.71516f, 0.072169f));
      _3215 = 1.0f / max(1e-06f, _3213);
      _3222 = ((min(_3212, _2430.z) / max(1e-09f, _3212)) * _2435) + saturate(1.0f - _2435);
      _3254 = max(max(max(_3205, ((_2435 * 0.5f) * saturate((((_2670 * 1000.0f) * _2824) * ((float(1.0h / ((half)(8.0h - ((half)(_1752 * 7.0h))))) * _2430.z) - _3212)) / max(1e-06f, _2430.z)))), (saturate(((_3212 - _3213) * _2824) * _3215) * 0.875f)), (saturate((_3212 - (_3213 * 4.0f)) * _3215) * 0.25f));
      _3255 = (_3222 * _3191);
      _3256 = (_3222 * _3193);
      _3257 = (_3222 * _3195);
    } else {
      _3254 = _3205;
      _3255 = _3191;
      _3256 = _3193;
      _3257 = _3195;
    }
    _3260 = _temporalReprojectionParams.w;
    _3262 = _environmentLightingHistory[1].w;
    _3265 = saturate(max(min(0.875f, _3254), (_3262 + _3260)));  // [sem: expr_sat]
    _3266 = _3255 * _2500;
    _3267 = _3256 * _2500;
    _3268 = _3257 * _2500;
    _3281 = ((max(0.001f, _2610) + _3196) * _3265) - _3196;
    _3291 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3265 * (_2748 - _3266)) + _3266))));
    _3292 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3265 * (_2749 - _3267)) + _3267))));
    _3293 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3265 * (_2750 - _3268)) + _3268))));
    __3__38__0__1__g_specularResultUAV[int2(_100, _102)] = float4((half)(half(_3291)), (half)(half(_3292)), (half)(half(_3293)), (half)(half(_3281)));
    __3__38__0__1__g_specularSampleCountUAV[int2(_100, _102)] = saturate((_2946 * 0.984375f) + 0.015625f);
    _3303 = select(_2992, 0.0f, _3281);
    _3308 = float(half(lerp(_3303, 1.0f, _2670)));
    _3309 = (_2742 == 64);
    _3311 = ((int)(uint)(_187)) ^ 1;
    if ((((int)(uint)(_3309)) & _3311) == 0) {
      _3328 = saturate(exp2((_3308 * _3308) * (_122 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3318 = _cavityParams.z;
      _3328 = select((_3318 > 0.0f), select(_187, 0.0f, _1099), 1.0f);  // [sem: expr_sat]
    }
    _3330 = _cavityParams.x;
    _3331 = (_3330 == 0.0f);
    _3332 = select(_3331, 1.0f, _3328);
    _3333 = float(_205);
    _3334 = float(_206);
    _3335 = float(_207);
    if (_3309) {
      _3341 = (_3332 * _2602);
      _3342 = (_3332 * _2603);
      _3343 = (_3332 * _2604);
    } else {
      _3341 = _2602;
      _3342 = _2603;
      _3343 = _2604;
    }
    _3345 = _2576 * 0.875f;
    _3346 = _2577 * 0.875f;
    _3347 = _2578 * 0.875f;
    bool __defer_3340_3461 = false;
    if (!(_2666 == 37)) {
      _3349 = (_2666 == 55);
      _3350 = select(_3349, _3345, _3341);
      _3351 = select(_3349, _3346, _3342);
      _3352 = select(_3349, _3347, _3343);
      if ((_2666 == 53) || (_2742 == 66)) {
        // [sem: _3__36__0__0__g_hairBrdfLookup_sampleLod]
        _3367 = __3__36__0__0__g_hairBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, (1.0f - saturate(abs(dot(float3(_1645, _1646, _1647), float3(_1078, _1079, _1080)))))), (1.0f - max(0.75f, (_3308 * 2.0f)))), 0.0f);
        // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
        _3373 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1770), (1.0f - _3308)), 0.0f);
        _3380 = ((_3373.x - _3367.x) * _1643) + _3367.x;
        _3381 = ((_3373.y - _3367.y) * _1643) + _3367.y;
        _3383 = (_3380 * 0.01f) + _3381;
        _3550 = _3380;
        _3551 = _3381;
        _3552 = _3383;
        _3553 = _3383;
        _3554 = _3383;
      } else {
        if ((uint)((int)((uint)((uint)(_2666)) + (uint)(-97))) < (uint)2) {
          if (!(abs(_3334) > 0.99f)) {
            _3391 = -0.0f - _3335;
            _3393 = rsqrt(dot(float3(_3391, 0.0f, _3333), float3(_3391, 0.0f, _3333)));  // [sem: invLength]
            _3397 = (_3393 * _3391);
            _3398 = (_3393 * _3333);
          } else {
            _3397 = 1.0f;
            _3398 = 0.0f;
          }
          _3400 = -0.0f - (_3334 * _3398);
          _3403 = (_3398 * _3333) - (_3397 * _3335);
          _3404 = _3397 * _3334;
          _3406 = rsqrt(dot(float3(_3400, _3403, _3404), float3(_3400, _3403, _3404)));  // [sem: invLength]
          _3411 = _viewPos.x;
          _3412 = _viewPos.y;
          _3413 = _viewPos.z;
          _3414 = _3411 + _1073;
          _3415 = _3412 + _1074;
          _3416 = _3413 + _1075;
          // [sem: _3__36__0__0__g_blueNoise_sampleLod]
          _3421 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_3397, 0.0f, _3398), float3(_3414, _3415, _3416)), dot(float3((_3406 * _3400), (_3403 * _3406), (_3406 * _3404)), float3(_3414, _3415, _3416))), 0.0f);
          _3425 = _3421.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3426 = _3421.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3427 = _3421.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3429 = rsqrt(dot(float3(_3425, _3426, _3427), float3(_3425, _3426, _3427)));  // [sem: invLength]
          _3433 = (_3425 * _3429) + _732;
          _3434 = (_3426 * _3429) + _733;
          _3435 = (_3427 * _3429) + _734;
          _3437 = rsqrt(dot(float3(_3433, _3434, _3435), float3(_3433, _3434, _3435)));  // [sem: invLength]
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _3450 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1770), (1.0f - _3308)), 0.0f);
          _3457 = _3450.y + (exp2(log2(saturate(dot(float3(_1762, _1763, _1764), float3((_3433 * _3437), (_3434 * _3437), (_3435 * _3437))))) * 32.0f) * 2.5f);
          _3550 = _3450.x;
          _3551 = _3450.y;
          _3552 = (_3457 + (_3450.x * _3350));
          _3553 = (_3457 + (_3450.x * _3351));
          _3554 = (_3457 + (_3450.x * _3352));
        } else {
          _3462 = _3350;
          _3463 = _3351;
          _3464 = _3352;
          __defer_3340_3461 = true;
        }
      }
    } else {
      _3462 = _3345;
      _3463 = _3346;
      _3464 = _3347;
      __defer_3340_3461 = true;
    }
    if (__defer_3340_3461) {
      bool __defer_3461_3532 = false;
      if (_3309) {
        if (_2666 == 65) {
          _3533 = _3462;
          _3534 = _3463;
          _3535 = _3464;
          __defer_3461_3532 = true;
        } else {
          _3470 = min(0.99f, _1770);
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _3475 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3470, saturate(1.0f - (_3308 * 1.33f))), 0.0f);
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _3480 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3470, saturate(1.0f - (_3308 * 0.47998047f))), 0.0f);
          _3484 = (_3480.x + _3475.x) * 0.5f;
          _3486 = (_3480.y + _3475.y) * 0.5f;
          _3550 = _3484;
          _3551 = _3486;
          _3552 = ((_3484 * _3462) + _3486);
          _3553 = ((_3484 * _3463) + _3486);
          _3554 = ((_3484 * _3464) + _3486);
        }
      } else {
        if ((_2666 == 33) || (_2666 == 54)) {
          _3503 = max(dot(float3(_2576, _2577, _2578), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _3507 = sqrt(_2576) - _3503;
          _3508 = sqrt(_2577) - _3503;
          _3509 = sqrt(_2578) - _3503;
          _3516 = saturate(1.0f - (pow(_1770, 4.0f)));  // [sem: expr_sat]
          _3533 = ((((_3507 * _2667) + _3503) + (_3516 * (_3507 * (_2669 - _2667)))) * _2668);
          _3534 = ((((_3508 * _2667) + _3503) + ((_3508 * (_2669 - _2667)) * _3516)) * _2668);
          _3535 = ((((_3509 * _2667) + _3503) + ((_3509 * (_2669 - _2667)) * _3516)) * _2668);
        } else {
          _3533 = _3462;
          _3534 = _3463;
          _3535 = _3464;
        }
        __defer_3461_3532 = true;
      }
      if (__defer_3461_3532) {
        // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
        _3540 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1770), (1.0f - _3308)), 0.0f);
        _3550 = _3540.x;
        _3551 = _3540.y;
        _3552 = ((_3540.x * _3533) + _3540.y);
        _3553 = ((_3540.x * _3534) + _3540.y);
        _3554 = ((_3540.x * _3535) + _3540.y);
      }
    }
    _3557 = select((_3309 || _2992), 1.0f, _3332) * _2499;
    _3564 = _2567 * _2499;
    _3565 = _2568 * _2499;
    _3566 = _2569 * _2499;
    bool __defer_3549_3824 = false;
    if (_1990 || _1722) {
      _3825 = _1751;
      _3826 = _1752;
      _3827 = _1753;
      _3828 = _1754;
      _3829 = _1755;
      _3830 = _3303;
      __defer_3549_3824 = true;
    } else {
      if (!((_1648 == 6) || ((_1758 == 106) || (((uint)((int)(_1648) + (int)(-27)) < (uint)2) || ((_1648 == 105) || (_1648 == 26)))))) {
        if (!(_1648 == 7)) {
          _3587 = exp2(log2(_3303) * (saturate(_122 * 0.03125f) + 1.0f));
          _3589 = _viewPos.x;
          _3590 = _viewPos.y;
          _3591 = _viewPos.z;
          // [sem: _3__36__0__0__g_puddleMask_sampleLod]
          _3597 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_110, _111), 0.0f);
          bool __branch_chain_3581;
          if ((_1648 == 15) || ((_1758 == 12) || ((_1648 & -4) == 16))) {
            _3616 = false;
            _3617 = true;
            __branch_chain_3581 = true;
          } else {
            if (!((uint)_1648 > (uint)10)) {
              _3616 = true;
              _3617 = false;
              __branch_chain_3581 = true;
            } else {
              if ((uint)_1648 < (uint)20) {
                _3616 = false;
                _3617 = false;
                __branch_chain_3581 = true;
              } else {
                if (!(_1648 == 97)) {
                  _3616 = (_1648 != 107);
                  _3617 = false;
                  __branch_chain_3581 = true;
                } else {
                  _3814 = _2586;
                  _3815 = _2670;
                  _3816 = _2576;
                  _3817 = _2577;
                  _3818 = _2578;
                  __branch_chain_3581 = false;
                }
              }
            }
          }
          if (__branch_chain_3581) {
            if (_3597.w < 1.0f) {
              _3621 = _weatherCheckFlag;
              if ((_3621 & 5) == 5) {
                if (_3597.y < 1.0f) {
                  _3627 = (_1648 == 36);
                  if (!_3627) {
                    _3630 = _climateTextureSize.x;
                    _3631 = _climateTextureSize.y;
                    _3637 = _climateTextureOnePixelMeter.x;
                    _3638 = _climateTextureOnePixelMeter.y;
                    // [sem: _3__36__0__0__g_climateSandTex_sampleLod]
                    _3649 = __3__36__0__0__g_climateSandTex.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_3630) >> 1))) + ((_3589 + _1073) / _3637)) / ((float)((int)(_3630)))), (1.0f - ((((float)((int)((int)(_3631) >> 1))) + ((_3591 + _1075) / _3638)) / ((float)((int)(_3631)))))), 0.0f);
                    _3655 = _3649.x;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3656 = _3649.y;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3657 = _3649.z;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3658 = _3649.w;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  } else {
                    _3655 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3656 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3657 = 0.1f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3658 = 0.5f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  }
                  _3660 = _paramGlobalSand.x;
                  _3662 = _paramGlobalSand.y;
                  _3665 = 1.0f - saturate(((_3590 + _1074) - _3660) / _3662);
                  if (!(_3665 <= 0.0f)) {
                    _3668 = saturate(_3587);  // [sem: _3587_sat]
                    _3681 = ((_3656 * 0.33951f) + (_3655 * 0.61312f)) + (_3657 * 0.04737f);
                    _3682 = ((_3656 * 0.91636f) + (_3655 * 0.0702f)) + (_3657 * 0.01345f);
                    _3683 = ((_3656 * 0.10958f) + (_3655 * 0.02062f)) + (_3657 * 0.8698f);
                    _3688 = select(_3617, 1.0f, ((float)((bool)(saturate(dot(float3(_732, _733, _734), float3(0.0f, 1.0f, 0.0f))) > 0.5f))));
                    _3690 = _enableSandAO;
                    bool __defer_3667_3723 = false;
                    if (_3690 == 1) {
                      _3693 = 1.0f - _3597.x;  // [sem: _3__36__0__0__g_puddleMask_sampleLod_derived]
                      if (_3627) {
                        _3724 = ((((_3693 * 10.0f) * _3658) * _3665) * _3668);
                        __defer_3667_3723 = true;
                      } else {
                        _3704 = saturate(_3658 + -0.5f);  // [sem: expr_sat]
                        _3727 = _3681;
                        _3728 = _3682;
                        _3729 = _3683;
                        // [sem: _3724_sat]
                        _3730 = ((((_3704 * 2.0f) * max((_3688 * _3597.x), min((_3668 * ((_3597.x * 7.0f) + 3.0f)), (_3704 * 40.0f)))) + (((_3693 * 10.0f) * _3668) * saturate((0.5f - _3658) * 2.0f))) * _3665);
                      }
                    } else {
                      _3722 = ((_3665 * _3658) * _3597.x) * _3688;
                      if (_3627) {
                        _3724 = _3722;
                        __defer_3667_3723 = true;
                      } else {
                        _3727 = _3681;
                        _3728 = _3682;
                        _3729 = _3683;
                        _3730 = _3722;  // [sem: _3724_sat]
                      }
                    }
                    if (__defer_3667_3723) {
                      _3727 = _3681;
                      _3728 = _3682;
                      _3729 = _3683;
                      _3730 = saturate(_3724);  // [sem: _3724_sat]
                    }
                  } else {
                    _3727 = 0.0f;
                    _3728 = 0.0f;
                    _3729 = 0.0f;
                    _3730 = 0.0f;  // [sem: _3724_sat]
                  }
                  _3734 = ((1.0f - _3597.w) * (1.0f - _3597.y)) * _3730;
                  _3735 = (_3734 > 0.0001f);
                  if (_3735) {
                    if (_3617) {
                      _3738 = saturate(_3734);  // [sem: _3734_sat]
                      _3765 = (((sqrt(_3727 * _2576) - _2576) * _3738) + _2576);
                      _3766 = (((sqrt(_3728 * _2577) - _2577) * _3738) + _2577);
                      _3767 = (((sqrt(_3729 * _2578) - _2578) * _3738) + _2578);
                    } else {
                      _3765 = ((_3734 * (_3727 - _2576)) + _2576);
                      _3766 = ((_3734 * (_3728 - _2577)) + _2577);
                      _3767 = ((_3734 * (_3729 - _2578)) + _2578);
                    }
                  } else {
                    _3765 = _2576;
                    _3766 = _2577;
                    _3767 = _2578;
                  }
                  if (_3627 && _3735) {
                    if (_3617) {
                      _3782 = (((sqrt(_2670 * 0.25f) - _2670) * saturate(_3734)) + _2670);
                      _3783 = _3765;
                      _3784 = _3766;
                      _3785 = _3767;
                    } else {
                      _3782 = ((_3734 * (0.25f - _2670)) + _2670);
                      _3783 = _3765;
                      _3784 = _3766;
                      _3785 = _3767;
                    }
                  } else {
                    _3782 = _2670;
                    _3783 = _3765;
                    _3784 = _3766;
                    _3785 = _3767;
                  }
                } else {
                  _3782 = _2670;
                  _3783 = _2576;
                  _3784 = _2577;
                  _3785 = _2578;
                }
                _3786 = saturate(_3783);  // [sem: _3783_sat]
                _3787 = saturate(_3784);  // [sem: _3784_sat]
                _3788 = saturate(_3785);  // [sem: _3785_sat]
                _3793 = (_3782 * (1.0f - _3587)) + _3587;
                _3796 = ((_3782 - _3793) * _3597.y) + _3793;
                _3803 = (((_3587 * _3587) * _3597.z) * ((float)((bool)(_3616)))) * saturate(dot(float3(_732, _733, _734), float3(0.0f, 1.0f, 0.0f)));
                _3804 = _3803 * -0.5f;
                _3814 = (_2586 - (_3587 * _2586));
                _3815 = (_3796 - (_3803 * _3796));
                _3816 = ((_3804 * _3786) + _3786);
                _3817 = ((_3804 * _3787) + _3787);
                _3818 = ((_3804 * _3788) + _3788);
              } else {
                _3814 = _2586;
                _3815 = _2670;
                _3816 = _2576;
                _3817 = _2577;
                _3818 = _2578;
              }
            } else {
              _3814 = _2586;
              _3815 = _2670;
              _3816 = _2576;
              _3817 = _2577;
              _3818 = _2578;
            }
          }
          _3825 = (half)(half(_3814));
          _3826 = (half)(half(_3815));
          _3827 = (half)(half(_3816));
          _3828 = (half)(half(_3817));
          _3829 = (half)(half(_3818));
          _3830 = _3587;
        } else {
          _3825 = _1751;
          _3826 = _1752;
          _3827 = _1753;
          _3828 = _1754;
          _3829 = _1755;
          _3830 = _3303;
        }
        __defer_3549_3824 = true;
      } else {
        _3836 = _3303;
        _3837 = _1753;
        _3838 = _1754;
        _3839 = _1755;
        _3840 = _1752;
        _3841 = _1751;
        _3842 = _3564;
        _3843 = _3565;
        _3844 = _3566;
        _3845 = 0.0f;
        _3846 = 0.0f;
        _3847 = 0.0f;
      }
    }
    if (__defer_3549_3824) {
      if (_1761) {
        _3836 = _3830;
        _3837 = _3827;
        _3838 = _3828;
        _3839 = _3829;
        _3840 = _3826;
        _3841 = _3825;
        _3842 = 0.0f;
        _3843 = 0.0f;
        _3844 = 0.0f;
        _3845 = (_3564 * _1652);
        _3846 = (_3565 * _1653);
        _3847 = (_3566 * _1654);
      } else {
        _3836 = _3830;
        _3837 = _3827;
        _3838 = _3828;
        _3839 = _3829;
        _3840 = _3826;
        _3841 = _3825;
        _3842 = _3564;
        _3843 = _3565;
        _3844 = _3566;
        _3845 = 0.0f;
        _3846 = 0.0f;
        _3847 = 0.0f;
      }
    }
    _3849 = __3__36__0__0__g_sceneShadowColor.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    _3854 = float(_3849.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3855 = float(_3849.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3856 = float(_3849.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    [branch]
    if (_1722) {
      _3860 = __3__36__0__0__g_sceneNormal.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      _3876 = min(1.0f, ((((float)((uint)((uint)(_3860.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3877 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3860.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3878 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3860.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3880 = rsqrt(dot(float3(_3876, _3877, _3878), float3(_3876, _3877, _3878)));  // [sem: invLength]
      _3888 = (half)(half(_3880 * _3876));
      _3889 = (half)(half(_3880 * _3877));
      _3890 = (half)(half(_3880 * _3878));
    } else {
      _3888 = _522;
      _3889 = _523;
      _3890 = _524;
    }
    _3892 = _sunDirection.y;
    _3893 = (_3892 > 0.0f);
    bool __branch_chain_3887;
    if (_3893) {
      __branch_chain_3887 = true;
    } else {
      _3896 = _moonDirection.y;
      if (_3892 > _3896) {
        __branch_chain_3887 = true;
      } else {
        __branch_chain_3887 = false;
      }
    }
    if (__branch_chain_3887) {
      _3899 = _sunDirection.x;
      _3900 = _sunDirection.z;
      _3905 = _3899;
      _3906 = _3892;
      _3907 = _3900;
    } else {
      _3902 = _moonDirection.x;
      _3903 = _moonDirection.z;
      _3905 = _3902;
      _3906 = _3896;
      _3907 = _3903;
    }
    bool __defer_3904_3912 = false;
    if (_3893) {
      __defer_3904_3912 = true;
    } else {
      _3910 = _moonDirection.y;
      if (_3892 > _3910) {
        __defer_3904_3912 = true;
      } else {
        _3948 = _precomputedAmbient7.w;
        _3950 = _underwaterLightExtinction;
        if (!(_3950 == 0.0f)) {
          _3954 = _atmosphereSeaBaseline;
          _3956 = _viewPos.y;
          _3957 = _underwaterExtinctionStartDepth;
          _3960 = _underwaterExtinctionEndDepth;
          _3965 = saturate(((_3954 - _3957) - _3956) / (_3960 - _3957));  // [sem: expr_sat]
        } else {
          _3965 = 0.0f;  // [sem: expr_sat]
        }
        _3967 = _underwatertExtinctionScale.x;
        _3972 = _exposure0.x;
        _3974 = _inverseExposureBoostMax;
        _3980 = _moonDirection.x;
        _3981 = _moonDirection.z;
        _3982 = _sunDirection.x;
        _3983 = _sunDirection.z;
        _3989 = ((exp2(((-0.0f - ((_3950 * _3965) * _3967)) / min(_3974, max(1.0f, _3972))) * 1.442695f) * _3948) * (0.5f - (dot(float3(_3982, _3892, _3983), float3(_3980, _3910, _3981)) * 0.5f)));
      }
    }
    if (__defer_3904_3912) {
      _3914 = _precomputedAmbient7.y;
      _3916 = _underwaterLightExtinction;
      if (!(_3916 == 0.0f)) {
        _3920 = _atmosphereSeaBaseline;
        _3922 = _viewPos.y;
        _3923 = _underwaterExtinctionStartDepth;
        _3926 = _underwaterExtinctionEndDepth;
        _3931 = saturate(((_3920 - _3923) - _3922) / (_3926 - _3923));  // [sem: expr_sat]
      } else {
        _3931 = 0.0f;  // [sem: expr_sat]
      }
      _3933 = _underwatertExtinctionScale.x;
      _3938 = _exposure0.x;
      _3940 = _inverseExposureBoostMax;
      _3989 = (exp2(((-0.0f - ((_3916 * _3931) * _3933)) / min(_3940, max(1.0f, _3938))) * 1.442695f) * _3914);
    }
    _3991 = _earthRadius;
    _3993 = _viewPos.x;
    _3994 = _viewPos.y;
    _3995 = _viewPos.z;
    _3996 = _3993 + _1073;
    _3997 = _3994 + _1074;
    _3998 = _3997 + _3991;
    _3999 = _3995 + _1075;
    _4005 = sqrt(((_3996 * _3996) + (_3998 * _3998)) + (_3999 * _3999));
    _4010 = dot(float3((_3996 / _4005), (_3998 / _4005), (_3999 / _4005)), float3(_3905, _3906, _3907));
    _4012 = _atmosphereThickness;
    _4016 = min(max(((_4005 - _3991) / _4012), 16.0f), (_4012 + -16.0f));
    _4024 = max(_4016, 0.0f);
    _4031 = (-0.0f - sqrt((_4024 + (_3991 * 2.0f)) * _4024)) / (_4024 + _3991);
    if (_4010 > _4031) {
      _4054 = ((exp2(log2(saturate((_4010 - _4031) / (1.0f - _4031))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _4054 = ((exp2(log2(saturate((_4031 - _4010) / (_4031 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
    _4059 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_4016 + -16.0f) / (_4012 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _4054), 0.0f);
    _4063 = _rayleighScatteringColor;
    _4076 = _mieAerosolDensity;
    _4077 = _mieAerosolAbsorption;
    _4081 = ((_4059.y * 2e-05f) * _4076) * (_4077 + 1.0f);
    _4083 = _ozoneRatio;
    _4099 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_4063)) >> 16) & 255)))) * 1.9607843e-07f) + (_4083 * 2.0556001e-06f)) * _4059.x) + _4081) * -1.442695f);
    _4100 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_4063)) >> 8) & 255)))) * 1.9607843e-07f) + (_4083 * 4.9788005e-06f)) * _4059.x) + _4081) * -1.442695f);
    _4101 = exp2(((((_4083 * 2.1360002e-07f) + (((float)((uint)((uint)(_4063 & 255)))) * 1.9607843e-07f)) * _4059.x) + _4081) * -1.442695f);
    _4117 = sqrt(_2675);
    _4119 = _cloudAltitude;
    _4125 = (_4119 - (max(((_4117 * _4117) + -400000.0f), 0.0f) * 1e-06f)) - _3994;
    _4133 = _cloudThickness;
    _4137 = (_4133 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_3906 > 0.0f))) - (int)((int)(uint)((int)(_3906 < 0.0f)))))) * 0.5f))) + _4125;
    if (_1074 < _4125) {
      _4140 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3905, _3906, _3907));
      _4146 = select((abs(_4140) < 1e-08f), 1e+08f, ((_4137 - dot(float3(0.0f, 1.0f, 0.0f), float3(_1073, _1074, _1075))) / _4140));
      _4152 = ((_4146 * _3905) + _1073);
      _4153 = _4137;
      _4154 = ((_4146 * _3907) + _1075);
    } else {
      _4152 = _1073;
      _4153 = _1074;
      _4154 = _1075;
    }
    _4165 = _cloudScatteringCoefficient;
    _4166 = _distanceScale;
    _4174 = saturate(abs(_3906) * 4.0f);  // [sem: expr_sat]
    _4176 = (_4174 * _4174) * exp2(((_4166 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_4152 * 5e-05f) + 0.5f), ((_4153 - _4125) / _4133), ((_4154 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_4165 / _4166));
    _4183 = ((1.0f - _4176) * saturate(((_1074 - _4133) - _4125) * 0.1f)) + _4176;
    _4184 = _4183 * (((_4100 * 0.33951f) + (_4099 * 0.61312f)) + (_4101 * 0.04737f));
    _4185 = _4183 * (((_4100 * 0.91636f) + (_4099 * 0.0702f)) + (_4101 * 0.01345f));
    _4186 = _4183 * (((_4100 * 0.10958f) + (_4099 * 0.02062f)) + (_4101 * 0.8698f));
    _4203 = _lightingParams.x;
    _4205 = _renderParams2.w;
    _4206 = float(_3837);
    _4207 = float(_3838);
    _4208 = float(_3839);
    if (!_2614) {
      _4214 = (_186 && ((uint)((int)(_1648) + (int)(-105)) < (uint)2));
    } else {
      _4214 = true;
    }
    _4216 = float(max(0.010002136h, _3840));
    _4217 = float(_3841);
    _4220 = (_1648 == 107);
    _4223 = _1716 || (((uint)((int)(_1648) + (int)(-11)) < (uint)9) || (_4220 || _4214));
    if ((_1758 == 26) || ((_1648 == 105) || (_1648 == 28))) {
      _4234 = true;
      _4236 = _4234;
      _4237 = _4220;
    } else {
      _4231 = (_1648 == 106);
      if (!(_1648 == 19)) {
        _4234 = _4231;
        _4236 = _4234;
        _4237 = _4220;
      } else {
        _4236 = _4231;
        _4237 = true;
      }
    }
    _4244 = float(_3888);
    _4245 = float(_3889);
    _4246 = float(_3890);
    _4248 = __3__36__0__0__g_sceneDecalMask.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_sceneDecalMask_load]
    if (_1648 == 97) {
      _4260 = (((float)((uint16_t)((int16_t)((uint16_t)((int16_t)(_4248.x)) >> 2)))) * 0.015873017f);
      _4261 = ((int)((uint)((uint)((int)(min16uint)((int)((int)(_4248.x) & 2)))) >> 1) + (int)(97));
      _4262 = 0.0f;
      _4263 = 0.0f;
      _4264 = 0.0f;
      _4265 = 0.0f;
    } else {
      _4260 = select(_4223, _4217, 0.0f);
      _4261 = _1648;
      _4262 = _1146;
      _4263 = _1147;
      _4264 = _1148;
      _4265 = _1149;
    }
    _4268 = (_4261 == 40);
    _4272 = float(saturate(_206));
    _4273 = _4272 * _4272;
    _4274 = _4273 * _4273;
    _4275 = _4274 * _4274;
    _4277 = _bufferSizeAndInvSize.z;
    _4278 = _bufferSizeAndInvSize.w;
    _4286 = ((_4275 * _4275) * select(((_2421 || (_4236 || _4237)) || _4268), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_4277 * _105), (_4278 * _106)), 0.0f))).y);
    _4291 = _4244 - (_4286 * _4244);
    _4292 = (_4286 * (1.0f - _4245)) + _4245;
    _4293 = _4246 - (_4286 * _4246);
    _4295 = rsqrt(dot(float3(_4291, _4292, _4293), float3(_4291, _4292, _4293)));  // [sem: invLength]
    _4296 = _4291 * _4295;
    _4297 = _4292 * _4295;
    _4298 = _4293 * _4295;
    _4301 = (_4261 == 37) || (_4261 == 55);
    _4303 = select((_4223 || _4301), 0.0f, _4217);
    _4304 = (_4261 == 52);
    if (_4304) {
      _4311 = saturate(((_4207 + _4206) + _4208) * 1.2f);  // [sem: expr_sat]
    } else {
      _4311 = 1.0f;  // [sem: expr_sat]
    }
    _4317 = (0.7f / min(max(max(max(_4206, _4207), _4208), 0.01f), 0.7f)) * _4311;
    _4327 = (((_4317 * _4206) + -0.04f) * _4303) + 0.04f;
    _4328 = (((_4317 * _4207) + -0.04f) * _4303) + 0.04f;
    _4329 = (((_4317 * _4208) + -0.04f) * _4303) + 0.04f;
    _4330 = float(_3840);
    _4331 = _4261 & -2;
    _4332 = (_4331 == 64);
    _4335 = ((((int)(uint)(_4332)) & _3311) == 0);
    if (_4335) {
      _4348 = saturate(exp2((_4330 * _4330) * (_122 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _4338 = _cavityParams.z;
      _4348 = select((_4338 > 0.0f), select(_187, 0.0f, _1099), 1.0f);  // [sem: expr_sat]
    }
    _4349 = select(_3331, 1.0f, _4348);
    if (_4332) {
      _4355 = (_4349 * _4327);
      _4356 = (_4349 * _4328);
      _4357 = (_4349 * _4329);
    } else {
      _4355 = _4327;
      _4356 = _4328;
      _4357 = _4329;
    }
    _4358 = _4216 * _4216;
    _4359 = _4358 * _4358;
    _4361 = ((uint)((int)(_4261) + (int)(-97)) < (uint)2);
    _4363 = select(_4361, 0.5f, (_4216 * 0.60009766f));
    _4364 = _4363 * _4363;
    _4365 = _4364 * _4364;
    bool __defer_4354_4380 = false;
    if (!((_4261 == 98) || (_4331 == 96))) {
      if ((uint)((int)(_4261) + (int)(-105)) < (uint)2) {
        _4381 = _186;
        __defer_4354_4380 = true;
      } else {
        if ((uint)_4261 > (uint)11) {
          if (!(((uint)_4261 < (uint)21) || (_4261 == 107))) {
            _4381 = false;
            __defer_4354_4380 = true;
          } else {
            _4384 = false;
            _4385 = true;
          }
        } else {
          if (!(_4261 == 6)) {
            _4381 = false;
            __defer_4354_4380 = true;
          } else {
            _4384 = false;
            _4385 = true;
          }
        }
      }
    } else {
      _4381 = true;
      __defer_4354_4380 = true;
    }
    if (__defer_4354_4380) {
      _4384 = _4381;
      _4385 = (_4261 == 7);
    }
    _4390 = exp2(log2(float(_3849.w)) * 2.2f) * 1000.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    bool __branch_chain_4383;
    if (_3893) {
      __branch_chain_4383 = true;
    } else {
      _4393 = _moonDirection.y;
      if (_3892 > _4393) {
        __branch_chain_4383 = true;
      } else {
        __branch_chain_4383 = false;
      }
    }
    if (__branch_chain_4383) {
      _4396 = _sunDirection.x;
      _4397 = _sunDirection.z;
      _4402 = _4396;
      _4403 = _3892;
      _4404 = _4397;
    } else {
      _4399 = _moonDirection.x;
      _4400 = _moonDirection.z;
      _4402 = _4399;
      _4403 = _4393;
      _4404 = _4400;
    }
    _4405 = _4203 * _3989;
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The game converts the direct beam's transmittance to working space a second time
    //              here: _4184/_4185/_4186 are already the working-space result of that same matrix
    //              applied to the exp2 transmittance triple, scaled by the cloud blend. The matrix
    //              has unit row sums, so applying it twice preserves luminance and only desaturates,
    //              most visibly at low sun where the beam is strongly tinted. On uses the single
    //              conversion so low-sun light keeps the colour of the sky it arrives through.
    _4406 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4184 * _4405) : ((((_4184 * 0.61312f) + (_4185 * 0.33951f)) + (_4186 * 0.04737f)) * _4405);
    _4407 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4185 * _4405) : ((((_4184 * 0.0702f) + (_4185 * 0.91636f)) + (_4186 * 0.01345f)) * _4405);
    _4408 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4186 * _4405) : ((((_4184 * 0.02062f) + (_4185 * 0.10958f)) + (_4186 * 0.8698f)) * _4405);
    // RenoDX: <<< [Patch: DirectLightMatrixFix]
    _4409 = _4402 - _1078;
    _4410 = _4403 - _1079;
    _4411 = _4404 - _1080;
    _4413 = rsqrt(dot(float3(_4409, _4410, _4411), float3(_4409, _4410, _4411)));  // [sem: invLength]
    _4414 = _4413 * _4409;
    _4415 = _4413 * _4410;
    _4416 = _4413 * _4411;
    _4417 = dot(float3(float(select(_1716, _205, _3888)), float(select(_1716, _206, _3889)), float(select(_1716, _207, _3890))), float3(_4402, _4403, _4404));
    _4418 = dot(float3(_4296, _4297, _4298), float3(_4402, _4403, _4404));
    _4420 = saturate(dot(float3(_4296, _4297, _4298), float3(_1762, _1763, _1764)));  // [sem: expr_sat]
    _4422 = saturate(dot(float3(_4296, _4297, _4298), float3(_4414, _4415, _4416)));  // [sem: expr_sat]
    _4423 = dot(float3(_1762, _1763, _1764), float3(_4414, _4415, _4416));
    _4425 = saturate(dot(float3(_4402, _4403, _4404), float3(_4414, _4415, _4416)));  // [sem: expr_sat]
    _4426 = (_4331 == 66);
    _4427 = (_4261 == 53);
    _4428 = _4427 || _4426;
    bool __defer_4401_4752 = false;
    if (_4428) {
      _4430 = max(0.05f, _4216);
      _4432 = _bevelParams.y;
      if (_4427) {
        _4436 = _globalLightParams.z;
        _4440 = _globalLightParams.w;
        _4445 = (((asfloat(_4436) * _4216) + _4432) + (asfloat(_4440) * float(_277)));
      } else {
        _4445 = _4432;
      }
      _4459 = _2678 + 1.0f;
      _4463 = (_1643 * 7.0f) + 1.0f;
      // [sem: _3__36__0__0__g_blueNoise_sampleLod]
      _4468 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((((dot(float3(_1073, _1074, _1075), float3(((_1647 * _3334) - (_1646 * _3335)), ((_1645 * _3335) - (_1647 * _3333)), ((_1646 * _3333) - (_1645 * _3334)))) * 2.0f) / _4459) * _4463), (((dot(float3(_1073, _1074, _1075), float3(_1645, _1646, _1647)) * 0.5f) / _4459) * _4463)), 0.0f);
      _4475 = saturate((_4216 * 2.0f) + (_1643 * 0.5f));  // [sem: expr_sat]
      _4476 = _4468.x * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4477 = _4468.y * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4478 = _4468.z * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4489 = dot(float3(_1645, _1646, _1647), float3(_4402, _4403, _4404));
      _4490 = dot(float3(_1645, _1646, _1647), float3(_1762, _1763, _1764));
      _4496 = cos(abs(asin(_4490) - asin(_4489)) * 0.5f);
      _4500 = _4402 - (_4489 * _1645);
      _4501 = _4403 - (_4489 * _1646);
      _4502 = _4404 - (_4489 * _1647);
      _4506 = _1762 - (_4490 * _1645);
      _4507 = _1763 - (_4490 * _1646);
      _4508 = _1764 - (_4490 * _1647);
      // [sem: invLength]
      _4515 = rsqrt((dot(float3(_4506, _4507, _4508), float3(_4506, _4507, _4508)) * dot(float3(_4500, _4501, _4502), float3(_4500, _4501, _4502))) + 0.0001f) * dot(float3(_4500, _4501, _4502), float3(_4506, _4507, _4508));
      _4519 = sqrt(saturate((_4515 * 0.5f) + 0.5f));
      _4524 = _debugNormal.x;
      _4526 = _debugNormal.y;
      _4528 = _4430 * _4430;
      _4530 = _globalLightParams.y;
      _4535 = _variableRateShadingParams.z;
      _4537 = saturate(_4535 * _4528);  // [sem: expr_sat]
      _4538 = _variableRateShadingParams.w;
      _4540 = saturate(_4538 * _4528);  // [sem: expr_sat]
      _4541 = _4430 * 0.4f;
      _4542 = log2(_4206);
      _4543 = log2(_4207);
      _4544 = log2(_4208);
      _4548 = _4490 + _4489;
      _4549 = _4548 - (_4524 * _4445);
      _4550 = _4519 * 1.4142135f;
      _4551 = saturate(asfloat(_4530) * _4528) * _4550;
      _4553 = (_4549 * _4549) * -0.5f;
      _4559 = exp2((_4553 / (_4551 * _4551)) * 1.442695f) / (_4551 * 2.5066283f);
      _4565 = 1.0f - sqrt(saturate((dot(float3(_1762, _1763, _1764), float3(_4402, _4403, _4404)) * 0.5f) + 0.5f));
      _4566 = _4565 * _4565;
      _4572 = (_4519 * 0.25f) * (((_4566 * _4566) * (_4565 * 0.9534794f)) + 0.046520565f);
      if (_4261 == 66) {
        _4575 = (_4541 * _4541) * _4550;
        _4587 = (((exp2((_4553 / (_4575 * _4575)) * 1.442695f) / (_4575 * 2.5066283f)) + _4559) * _4572);
      } else {
        _4587 = (_4572 * _4559);
      }
      _4591 = _4548 - _4445;
      _4600 = 1.0f / ((1.19f / _4496) + (_4496 * 0.36f));
      _4605 = ((_4600 * (0.6f - (_4515 * 0.8f))) + 1.0f) * _4519;
      _4611 = 1.0f - (sqrt(saturate(1.0f - (_4605 * _4605))) * _4496);
      _4612 = _4611 * _4611;
      _4616 = 0.9534794f - ((_4612 * _4612) * (_4611 * 0.9534794f));
      _4617 = _4600 * _4605;
      _4622 = (sqrt(1.0f - (_4617 * _4617)) * 0.5f) / _4496;
      _4634 = ((_4616 * _4616) * (exp2((((_4591 * _4591) * -0.5f) / (_4537 * _4537)) * 1.442695f) / (_4537 * 2.5066283f))) * exp2(-5.741926f - (_4515 * 5.265837f));
      _4638 = _4548 - (_4526 * _4445);
      _4648 = 1.0f - (_4496 * 0.5f);
      _4649 = _4648 * _4648;
      _4653 = (_4649 * _4649) * (0.9534794f - (_4496 * 0.4767397f));
      _4655 = 0.9534794f - _4653;
      _4656 = 0.8f / _4496;
      _4672 = (((_4655 * _4655) * (_4653 + 0.046520565f)) * (exp2((((_4638 * _4638) * -0.5f) / (_4540 * _4540)) * 1.442695f) / (_4540 * 2.5066283f))) * exp2((_4515 * 24.525816f) + -24.208424f);
      _4679 = saturate(_4418);  // [sem: _4418_sat]
      _4689 = -0.0f - _4679;
      _4700 = saturate((_4418 + 1.0f) * 0.25f);  // [sem: expr_sat]
      _4705 = max(0.001f, dot(float3(_4206, _4207, _4208), float3(0.3f, 0.59f, 0.11f)));
      _4724 = ((((1.0f - abs(_4418)) - _4700) * 0.33f) + _4700) * 0.07957747f;
      _4726 = (exp2(log2(_4206 / _4705) * (1.0f - _3854)) * _4724) * sqrt(_4206);
      _4728 = (exp2(log2(_4207 / _4705) * (1.0f - _3855)) * _4724) * sqrt(_4207);
      _4730 = (exp2(log2(_4208 / _4705) * (1.0f - _3856)) * _4724) * sqrt(_4208);
      _4737 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4672 * exp2(log2(exp2(_4542)) * _4656)) + (_4634 * exp2(_4622 * _4542))) * _4689)))));
      _4738 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4672 * exp2(log2(exp2(_4543)) * _4656)) + (_4634 * exp2(_4622 * _4543))) * _4689)))));
      _4739 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4672 * exp2(log2(exp2(_4544)) * _4656)) + (_4634 * exp2(_4622 * _4544))) * _4689)))));
      _4749 = -0.0f - min(0.0f, ((_3854 * 0.31830987f) * min(0.0f, (-0.0f - ((_4587 * (lerp(_4476, 1.0f, _4475))) * _4679)))));
      _4750 = -0.0f - min(0.0f, ((_3855 * 0.31830987f) * min(0.0f, (-0.0f - ((_4587 * (lerp(_4477, 1.0f, _4475))) * _4679)))));
      _4751 = -0.0f - min(0.0f, ((_3856 * 0.31830987f) * min(0.0f, (-0.0f - ((_4587 * (lerp(_4478, 1.0f, _4475))) * _4679)))));
      if (!_4426) {
        _4753 = _4737;
        _4754 = _4738;
        _4755 = _4739;
        _4756 = _4749;
        _4757 = _4750;
        _4758 = _4751;
        _4759 = _4726;
        _4760 = _4728;
        _4761 = _4730;
        __defer_4401_4752 = true;
      } else {
        _5215 = _4423;
        _5216 = _4422;
        _5217 = _4737;
        _5218 = _4738;
        _5219 = _4739;
        _5220 = _4749;
        _5221 = _4750;
        _5222 = _4751;
        _5223 = _4726;
        _5224 = _4728;
        _5225 = _4730;
      }
    } else {
      _4753 = 0.0f;
      _4754 = 0.0f;
      _4755 = 0.0f;
      _4756 = 0.0f;
      _4757 = 0.0f;
      _4758 = 0.0f;
      _4759 = 0.0f;
      _4760 = 0.0f;
      _4761 = 0.0f;
      __defer_4401_4752 = true;
    }
    if (__defer_4401_4752) {
      if (!_4427) {
        _4763 = (_4261 == 33);
        _4764 = (_4261 == 54);
        _4765 = _4763 || _4764;
        bool __defer_4762_4932 = false;
        if (_4765) {
          _4772 = _effectiveMetallicForVelvet;
          _4780 = (saturate(_4417) * 0.31830987f) * (((saturate(1.0f - _4772) + -1.0f) * _4265) + 1.0f);
          _4786 = max(dot(float3(_4206, _4207, _4208), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _4787 = sqrt(_4206);
          _4788 = sqrt(_4207);
          _4789 = sqrt(_4208);
          _4790 = _4787 - _4786;
          _4791 = _4788 - _4786;
          _4792 = _4789 - _4786;
          _4799 = saturate(1.0f - (pow(_4420, 4.0f)));  // [sem: expr_sat]
          _4812 = (((_4791 * _4262) + _4786) + ((_4791 * (_4265 - _4262)) * _4799)) * _4263;
          _4815 = saturate(1.0f - saturate(_4423));  // [sem: expr_sat]
          _4816 = _4815 * _4815;
          _4818 = (_4816 * _4816) * _4815;
          _4821 = _4818 * saturate(_4812 * 50.0f);
          _4822 = 1.0f - _4818;
          _4823 = _4822 * _4263;
          _4827 = (_4823 * (((_4790 * _4262) + _4786) + (_4799 * (_4790 * (_4265 - _4262))))) + _4821;
          _4828 = (_4822 * _4812) + _4821;
          _4829 = (_4823 * (((_4792 * _4262) + _4786) + ((_4792 * (_4265 - _4262)) * _4799))) + _4821;
          _4830 = min(_4422, 0.9999f);
          _4831 = _4830 * _4830;
          _4832 = 1.0f - _4831;
          _4844 = (((exp2(((-0.0f - _4831) / (_4832 * _4359)) * 1.442695f) * 4.0f) / (_4832 * _4832)) + 1.0f) / ((_4359 * 12.566371f) + 3.1415927f);
          _4848 = ((_4420 + _4418) - (_4420 * _4418)) * 4.0f;
          _4852 = (_4827 * _4844) / _4848;
          _4853 = (_4828 * _4844) / _4848;
          _4854 = (_4829 * _4844) / _4848;
          _4855 = 1.0f - _4358;
          _4867 = (((_4422 * _4359) - _4422) * _4422) + 1.0f;
          _4871 = (_4359 / ((_4867 * _4867) * 3.1415927f)) * (0.5f / ((((_4420 * _4855) + _4358) * _4417) + (_4420 * ((_4417 * _4855) + _4358))));
          _4887 = saturate(_4418);  // [sem: _4418_sat]
          _4892 = (_4264 * 1.5f) + 2.5f;
          _4893 = _4892 * _4892;
          _4903 = (max(0.0f, (0.3f - _4417)) * 0.25f) * ((exp2(_4893 * -0.48089835f) * 3.0f) + exp2(_4893 * -1.442695f));
          _4928 = (((1.0f - _4265) * 0.4774648f) * saturate(_4264)) * saturate((pow(_4422, 4.0f)) * exp2(log2(saturate(1.0f - abs(_4417))) * 3.0f));
          _4933 = (_4928 * _4787);
          _4934 = (_4928 * _4788);
          _4935 = (_4928 * _4789);
          _4936 = ((((max((_4871 * _4827), 0.0f) - _4852) * _4262) + _4852) * _4887);
          _4937 = ((((max((_4871 * _4828), 0.0f) - _4853) * _4262) + _4853) * _4887);
          _4938 = ((((max((_4871 * _4829), 0.0f) - _4854) * _4262) + _4854) * _4887);
          _4939 = (((_4787 * _3854) * _4903) + _4780);
          _4940 = (((_4788 * _3855) * _4903) + _4780);
          _4941 = (((_4789 * _3856) * _4903) + _4780);
          __defer_4762_4932 = true;
        } else {
          if ((_4417 > 0.0f) || (_4418 > 0.0f)) {
            _4933 = 0.0f;
            _4934 = 0.0f;
            _4935 = 0.0f;
            _4936 = 0.0f;
            _4937 = 0.0f;
            _4938 = 0.0f;
            _4939 = 0.0f;
            _4940 = 0.0f;
            _4941 = 0.0f;
            __defer_4762_4932 = true;
          } else {
            _5215 = _4423;
            _5216 = _4422;
            _5217 = _4753;
            _5218 = _4754;
            _5219 = _4755;
            _5220 = _4756;
            _5221 = _4757;
            _5222 = _4758;
            _5223 = _4759;
            _5224 = _4760;
            _5225 = _4761;
          }
        }
        if (__defer_4762_4932) {
          if (!_4763) {
            bool __defer_4942_5104 = false;
            if (_4764) {
              _5105 = _4756;
              _5106 = _4757;
              _5107 = _4758;
              _5108 = _4759;
              _5109 = _4760;
              _5110 = _4761;
              __defer_4942_5104 = true;
            } else {
              _4944 = saturate(_4417);  // [sem: _4417_sat]
              _4945 = 1.0f - _4359;
              _4946 = 1.0f - _4425;
              _4947 = _4946 * _4946;
              _4950 = ((_4947 * _4947) * _4946) + _4425;
              _4951 = 1.0f - _4944;
              _4952 = _4951 * _4951;
              _4957 = 1.0f - _4420;
              _4958 = _4957 * _4957;
              _4985 = (_4944 * 0.31830987f) * ((((_4425 * ((((_4945 * 34.5f) + -59.0f) * _4945) + 24.5f)) * exp2(-0.0f - (max(((_4945 * 73.2f) + -21.2f), 8.9f) * sqrt(_4422)))) + _4950) + ((((1.0f - ((_4952 * _4952) * (_4951 * 0.75f))) * (1.0f - ((_4958 * _4958) * (_4957 * 0.75f)))) - _4950) * saturate((_4945 * 2.2f) + -0.5f)));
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
              //               never reaches; (_4428 && !_4765) is that clone's condition and keeps the hook off here
              //               as before.
              if (FOLIAGE_TRANSMISSION > 0.0f && (_4428 && !_4765) && (((uint)(_118 - 12) < 7u))) {
                // 2.04.00 port: the native no longer keeps the base (pre-puddle) normal in a named float3;
                //              it reads it inline in the raw N.L above. Rebuild it from the same select so the
                //              transmission term keeps the base normal that _4417 was derived from.
                float3 _rndx_ftBaseN = float3(float(select(_1716, _205, _3888)), float(select(_1716, _206, _3889)), float(select(_1716, _207, _3890)));
                FoliageTransmissionResult _rndx_ftResult = FoliageTransmission(
                    float3(_1762, _1763, _1764),
                    float3(_4402, _4403, _4404),
                    _rndx_ftBaseN,
                    _4417,
                    float3(_4206, _4207, _4208),
                    float3(_4184, _4185, _4186),
                    float3(_4406, _4407, _4408),
                    FOLIAGE_TRANSMISSION_THICKNESS);
                _rndx_foliageTransR = _rndx_ftResult.transmission.x;
                _rndx_foliageTransG = _rndx_ftResult.transmission.y;
                _rndx_foliageTransB = _rndx_ftResult.transmission.z;
                if (_rndx_ftResult.diffuseScale > 0.0f) {
                  _4985 *= _rndx_ftResult.diffuseScale;
                } else {
                  float _rndx_wrap = 0.25f * (1.0f - FOLIAGE_TRANSMISSION_THICKNESS);
                  _4985 = max(0.0f, (_4417 + _rndx_wrap) / (1.0f + _rndx_wrap)) * 0.31830987334251404f * 0.75f;
                }
              }
              // RenoDX: <<< [Patch: FoliageTransmission]
              _4988 = saturate(1.0f - saturate(_4423));  // [sem: expr_sat]
              _4989 = _4988 * _4988;
              _4991 = (_4989 * _4989) * _4988;
              _4994 = _4991 * saturate(_4356 * 50.0f);
              _4995 = 1.0f - _4991;
              _4999 = (_4995 * _4355) + _4994;
              _5000 = (_4995 * _4356) + _4994;
              _5001 = (_4995 * _4357) + _4994;
              if (!(_4261 == 29)) {
                _5003 = saturate(_4418);  // [sem: _4418_sat]
                _5004 = 1.0f - _4358;
                _5016 = (((_4422 * _4359) - _4422) * _4422) + 1.0f;
                _5020 = (_4359 / ((_5016 * _5016) * 3.1415927f)) * (0.5f / ((((_4420 * _5004) + _4358) * _4418) + (_4420 * ((_4418 * _5004) + _4358))));
                _5031 = (max((_5020 * _4999), 0.0f) * _5003);
                _5032 = (max((_5020 * _5000), 0.0f) * _5003);
                _5033 = (max((_5020 * _5001), 0.0f) * _5003);
              } else {
                _5031 = 0.0f;
                _5032 = 0.0f;
                _5033 = 0.0f;
              }
              bool __defer_5030_5076 = false;
              bool __defer_5030_5071 = false;
              if (_4332) {
                if (_4261 == 65) {
                  _5077 = _5031;
                  _5078 = _5032;
                  _5079 = _5033;
                  __defer_5030_5076 = true;
                } else {
                  _5041 = 1.0f - _4364;
                  _5053 = (((_4422 * _4365) - _4422) * _4422) + 1.0f;
                  _5057 = (_4365 / ((_5053 * _5053) * 3.1415927f)) * (0.5f / ((((_4420 * _5041) + _4364) * _4418) + (_4420 * ((_4418 * _5041) + _4364))));
                  _5064 = saturate(_4418) * 0.39990234f;
                  _5072 = ((max((_5057 * _4999), 0.0f) * _5064) + (_5031 * 0.60009766f));
                  _5073 = ((max((_5057 * _5000), 0.0f) * _5064) + (_5032 * 0.60009766f));
                  _5074 = ((max((_5057 * _5001), 0.0f) * _5064) + (_5033 * 0.60009766f));
                  __defer_5030_5071 = true;
                }
              } else {
                _5072 = _5031;
                _5073 = _5032;
                _5074 = _5033;
                __defer_5030_5071 = true;
              }
              if (__defer_5030_5071) {
                if (_4261 == 65) {
                  _5077 = _5072;
                  _5078 = _5073;
                  _5079 = _5074;
                  __defer_5030_5076 = true;
                } else {
                  _5105 = _5072;
                  _5106 = _5073;
                  _5107 = _5074;
                  _5108 = _4985;
                  _5109 = _4985;
                  _5110 = _4985;
                  __defer_4942_5104 = true;
                }
              }
              if (__defer_5030_5076) {
                _5081 = _exposure2.x;
                _5082 = max(1e-06f, _5081);
                _5091 = ((_4944 * 50.265484f) * (pow(_4420, 16.0f))) / (((_5082 * _5082) * 1e+06f) + 1.0f);
                _5176 = ((((_5091 * _4206) - _4985) * _4260) + _4985);
                _5177 = ((((_5091 * _4207) - _4985) * _4260) + _4985);
                _5178 = ((((_5091 * _4208) - _4985) * _4260) + _4985);
                _5179 = _4423;
                _5180 = _4422;
                _5181 = _5077;
                _5182 = _5078;
                _5183 = _5079;
              }
            }
            if (__defer_4942_5104) {
              if (_4301) {
                _5113 = dot(float3(_1762, _1763, _1764), float3(_4296, _4297, _4298)) * 2.0f;
                _5117 = _1762 - (_5113 * _4296);
                _5118 = _1763 - (_5113 * _4297);
                _5119 = _1764 - (_5113 * _4298);
                _5120 = _4402 - _5117;
                _5121 = _4403 - _5118;
                _5122 = _4404 - _5119;
                _5124 = rsqrt(dot(float3(_5120, _5121, _5122), float3(_5120, _5121, _5122)));  // [sem: invLength]
                _5125 = _5120 * _5124;
                _5126 = _5121 * _5124;
                _5127 = _5122 * _5124;
                _5128 = -0.0f - _5117;
                _5129 = -0.0f - _5118;
                _5130 = -0.0f - _5119;
                _5132 = saturate(dot(float3(_4296, _4297, _4298), float3(_5128, _5129, _5130)));  // [sem: expr_sat]
                _5134 = saturate(dot(float3(_4296, _4297, _4298), float3(_5125, _5126, _5127)));  // [sem: expr_sat]
                _5136 = saturate(_4418);  // [sem: _4418_sat]
                _5147 = 1.0f - ((_5134 * _5134) * 0.9f);
                _5150 = (0.03183099f / (_5147 * _5147)) * (0.5f / ((((_5132 * 0.9f) + 0.1f) * _4418) + (_5132 * ((_4418 * 0.9f) + 0.1f))));
                _5176 = _5108;
                _5177 = _5109;
                _5178 = _5110;
                _5179 = dot(float3(_5128, _5129, _5130), float3(_5125, _5126, _5127));
                _5180 = _5134;
                _5181 = (((float(half(max((_5150 * _4206), 0.0f) * _5136)) - _5105) * 0.875f) + _5105);
                _5182 = (((float(half(max((_5150 * _4207), 0.0f) * _5136)) - _5106) * 0.875f) + _5106);
                _5183 = (((float(half(max((_5150 * _4208), 0.0f) * _5136)) - _5107) * 0.875f) + _5107);
              } else {
                _5176 = _5108;
                _5177 = _5109;
                _5178 = _5110;
                _5179 = _4423;
                _5180 = _4422;
                _5181 = _5105;
                _5182 = _5106;
                _5183 = _5107;
              }
            }
          } else {
            _5176 = _4759;
            _5177 = _4760;
            _5178 = _4761;
            _5179 = _4423;
            _5180 = _4422;
            _5181 = _4756;
            _5182 = _4757;
            _5183 = _4758;
          }
          _5205 = select(_4765, _4936, _5181) * _3854;
          _5206 = select(_4765, _4937, _5182) * _3855;
          _5207 = select(_4765, _4938, _5183) * _3856;
          _5215 = _5179;
          _5216 = _5180;
          _5217 = select(_4765, 0.0f, _4753);
          _5218 = select(_4765, 0.0f, _4754);
          _5219 = select(_4765, 0.0f, _4755);
          _5220 = select(_4765, (_5205 + _4933), _5205);
          _5221 = select(_4765, (_5206 + _4934), _5206);
          _5222 = select(_4765, (_5207 + _4935), _5207);
          _5223 = (select(_4765, _4939, (-0.0f - min(-0.0f, (-0.0f - _5176)))) * _3854);
          _5224 = (select(_4765, _4940, (-0.0f - min(-0.0f, (-0.0f - _5177)))) * _3855);
          _5225 = (select(_4765, _4941, (-0.0f - min(-0.0f, (-0.0f - _5178)))) * _3856);
        }
      } else {
        _5215 = _4423;
        _5216 = _4422;
        _5217 = _4753;
        _5218 = _4754;
        _5219 = _4755;
        _5220 = _4756;
        _5221 = _4757;
        _5222 = _4758;
        _5223 = _4759;
        _5224 = _4760;
        _5225 = _4761;
      }
    }
    if (_4385) {
      _5229 = max(0.0f, (0.3f - _4417)) * 0.23190688f;
      _5237 = ((_5229 * _3854) + _5223);
      _5238 = ((_5229 * _3855) + _5224);
      _5239 = ((_5229 * _3856) + _5225);
    } else {
      _5237 = _5223;
      _5238 = _5224;
      _5239 = _5225;
    }
    if (_4268) {
      _5243 = max(0.0f, (0.3f - _4417)) * 0.23190688f;
      _5251 = ((_5243 * _3854) + _5237);
      _5252 = ((_5243 * _3855) + _5238);
      _5253 = ((_5243 * _3856) + _5239);
    } else {
      _5251 = _5237;
      _5252 = _5238;
      _5253 = _5239;
    }
    _5255 = 1.0f - (_5215 * 0.85f);
    bool __defer_5250_5611 = false;
    bool __defer_5250_5592 = false;
    if (_4332) {
      _5259 = max(4.0f, _4390);
      _5260 = _5259 * _5259;
      _5262 = exp2(_5260 * -225.4211f);
      _5267 = exp2(_5260 * -29.807749f);
      _5275 = exp2(_5260 * -7.7149463f);
      _5281 = exp2(_5260 * -2.5444357f);
      _5283 = _5281 * 0.007f;
      _5288 = exp2(_5260 * -0.72497237f);
      _5303 = saturate(dot(float3(_4402, _4403, _4404), float3((-0.0f - _3333), (-0.0f - _3334), (-0.0f - _3335))) + 0.3f) * 0.31830987f;
      _5593 = _3854;
      _5594 = _3855;
      _5595 = _3856;
      _5596 = _5217;
      _5597 = _5218;
      _5598 = _5219;
      _5599 = ((_5303 * ((((((_5267 * 0.1f) + (_5262 * 0.233f)) + (_5275 * 0.118f)) + (_5281 * 0.113f)) + (_5288 * 0.358f)) + (exp2(_5260 * -0.19469568f) * 0.078f))) + _5251);
      _5600 = ((_5303 * (((((_5267 * 0.336f) + (_5262 * 0.455f)) + (_5275 * 0.198f)) + _5283) + (_5288 * 0.004f))) + _5252);
      _5601 = ((_5303 * (((_5267 * 0.344f) + (_5262 * 0.649f)) + _5283)) + _5253);
      __defer_5250_5592 = true;
    } else {
      if (_4428) {
        _5313 = dot(float3(_4206, _4207, _4208), float3(0.212671f, 0.71516f, 0.072169f)) * _4205;
        _5316 = _5313 + (_1697 - (_5313 * _1697));
        _5318 = saturate(_122 + -7.0f);  // [sem: expr_sat]
        _5334 = (((pow(_3854, 1.2f)) - _3854) * _5318) + _3854;
        _5335 = (((pow(_3855, 1.2f)) - _3855) * _5318) + _3855;
        _5336 = (((pow(_3856, 1.2f)) - _3856) * _5318) + _3856;
        _5342 = saturate(abs(dot(float3(_4402, _4403, _4404), float3(_1645, _1646, _1647))));  // [sem: expr_sat]
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _5351 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5342, _4216, saturate(sqrt(sqrt(_4206)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _5354 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5342, _4216, saturate(sqrt(sqrt(_4207)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _5357 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5342, _4216, saturate(sqrt(sqrt(_4208)))), 0.0f);
        _5366 = min(0.99f, _5351.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5367 = min(0.99f, _5354.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5368 = min(0.99f, _5357.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5369 = min(0.99f, _5351.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5370 = min(0.99f, _5354.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5371 = min(0.99f, _5357.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5372 = _5366 * _5366;
        _5373 = _5367 * _5367;
        _5374 = _5368 * _5368;
        _5375 = _5369 * _5369;
        _5376 = _5370 * _5370;
        _5377 = _5371 * _5371;
        _5378 = _5375 * _5369;
        _5379 = _5376 * _5370;
        _5380 = _5377 * _5371;
        _5381 = 1.0f - _5372;
        _5382 = 1.0f - _5373;
        _5383 = 1.0f - _5374;
        _5393 = _5381 * _5381;
        _5394 = _5382 * _5382;
        _5395 = _5383 * _5383;
        _5396 = _5393 * _5381;
        _5397 = _5394 * _5382;
        _5398 = _5395 * _5383;
        _5406 = min(max(_4216, 0.18f), 0.6f);
        _5407 = _5406 * _5406;
        _5408 = _5407 * 0.25f;
        _5409 = _5407 * 4.0f;
        _5411 = (_5367 + _5366) + _5368;
        _5412 = _5366 / _5411;
        _5413 = _5367 / _5411;
        _5414 = _5368 / _5411;
        _5415 = dot(float3(_5407, _5408, _5409), float3(_5412, _5413, _5414));
        _5416 = _5415 * _5415;
        _5420 = (asin(min(max(dot(float3(_1645, _1646, _1647), float3(_1762, _1763, _1764)), -1.0f), 1.0f)) + asin(min(max(dot(float3(_1645, _1646, _1647), float3(_4402, _4403, _4404)), -1.0f), 1.0f))) * 0.5f;
        _5421 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_5412, _5413, _5414));
        _5431 = _5421 * _5421;
        _5454 = (_5370 + _5369) + _5371;
        _5458 = dot(float3(_5407, _5408, _5409), float3((_5369 / _5454), (_5370 / _5454), (_5371 / _5454)));
        _5462 = sqrt((_5458 * _5458) + (_5416 * 2.0f));
        _5480 = (_5458 * 3.0f) + (_5415 * 2.0f);
        _5487 = (((_5378 + _5369) * ((_5372 * 0.7f) + 1.0f)) * _5462) / ((_5480 * _5378) + _5369);
        _5488 = (((_5379 + _5370) * ((_5373 * 0.7f) + 1.0f)) * _5462) / ((_5480 * _5379) + _5370);
        _5489 = (((_5380 + _5371) * ((_5374 * 0.7f) + 1.0f)) * _5462) / ((_5480 * _5380) + _5371);
        _5493 = _5420 - (((_5431 * (((_5372 * 4.0f) * _5375) + (_5393 * 2.0f))) * (1.0f - ((_5375 * 2.0f) / _5393))) / _5396);
        _5500 = _5420 - (((_5431 * (((_5373 * 4.0f) * _5376) + (_5394 * 2.0f))) * (1.0f - ((_5376 * 2.0f) / _5394))) / _5397);
        _5507 = _5420 - (((_5431 * (((_5374 * 4.0f) * _5377) + (_5395 * 2.0f))) * (1.0f - ((_5377 * 2.0f) / _5395))) / _5398);
        _5515 = (1.0f - _1643) * 2.1f;
        _5536 = (_1643 * 0.31830987f) * saturate(_4417);
        _5593 = _5334;
        _5594 = _5335;
        _5595 = _5336;
        _5596 = (((_5316 * _4406) * _5334) * ((((((_5378 * _5372) / _5396) + ((_5369 * _5372) / _5381)) * _5515) * exp2((((_5493 * _5493) * -0.5f) / ((_5487 * _5487) + _5416)) * 1.442695f)) + _5217));
        _5597 = (((_5316 * _4407) * _5335) * ((((((_5379 * _5373) / _5397) + ((_5370 * _5373) / _5382)) * _5515) * exp2((((_5500 * _5500) * -0.5f) / ((_5488 * _5488) + _5416)) * 1.442695f)) + _5218));
        _5598 = (((_5316 * _4408) * _5336) * ((((((_5380 * _5374) / _5398) + ((_5371 * _5374) / _5383)) * _5515) * exp2((((_5507 * _5507) * -0.5f) / ((_5489 * _5489) + _5416)) * 1.442695f)) + _5219));
        _5599 = (_5536 * _5334);
        _5600 = (_5536 * _5335);
        _5601 = (_5536 * _5336);
        __defer_5250_5592 = true;
      } else {
        if (_4384) {
          if (_4261 == 97) {
            _5612 = ((_5220 * _4406) * _3854);
            _5613 = ((_5221 * _4407) * _3855);
            _5614 = ((_5222 * _4408) * _3856);
            _5615 = (_5251 * _4406);
            _5616 = (_5252 * _4407);
            _5617 = (_5253 * _4408);
            _5618 = _5217;
            _5619 = _5218;
            _5620 = _5219;
            _5621 = _3854;
            _5622 = _3855;
            _5623 = _3856;
            __defer_5250_5611 = true;
          } else {
            if ((uint)((int)(_4261) + (int)(-105)) < (uint)2) {
              _5753 = (_5251 * _4406);
              _5754 = (_5252 * _4407);
              _5755 = (_5253 * _4408);
              _5756 = _5217;
              _5757 = _5218;
              _5758 = _5219;
              _5759 = ((_5220 * _4406) * _3854);
              _5760 = ((_5221 * _4407) * _3855);
              _5761 = ((_5222 * _4408) * _3856);
            } else {
              if (!(_4390 >= 999.9f)) {
                _5567 = ((max(0.002f, _4390) * 0.4f) / ((_4260 * 100.0f) + 0.1f));
              } else {
                _5567 = 1000.0f;
              }
              _5568 = _5567 * _5567;
              _5578 = (((_4260 * 0.25f) * (0.022082746f / (_5255 * _5255))) * max(0.0f, (0.3f - _4417))) * ((exp2(_5568 * -0.48089835f) * 3.0f) + exp2(_5568 * -1.442695f));
              _5593 = _3854;
              _5594 = _3855;
              _5595 = _3856;
              _5596 = _5217;
              _5597 = _5218;
              _5598 = _5219;
              _5599 = (_5578 + _5251);
              _5600 = (_5578 + _5252);
              _5601 = (_5578 + _5253);
              __defer_5250_5592 = true;
            }
          }
        } else {
          _5593 = _3854;
          _5594 = _3855;
          _5595 = _3856;
          _5596 = _5217;
          _5597 = _5218;
          _5598 = _5219;
          _5599 = _5251;
          _5600 = _5252;
          _5601 = _5253;
          __defer_5250_5592 = true;
        }
      }
    }
    if (__defer_5250_5592) {
      _5602 = _5599 * _4406;
      _5603 = _5600 * _4407;
      _5604 = _5601 * _4408;
      _5606 = (_5220 * _4406) * _5593;
      _5608 = (_5221 * _4407) * _5594;
      _5610 = (_5222 * _4408) * _5595;
      if (_4361) {
        _5612 = _5606;
        _5613 = _5608;
        _5614 = _5610;
        _5615 = _5602;
        _5616 = _5603;
        _5617 = _5604;
        _5618 = _5596;
        _5619 = _5597;
        _5620 = _5598;
        _5621 = _5593;
        _5622 = _5594;
        _5623 = _5595;
        __defer_5250_5611 = true;
      } else {
        _5753 = _5602;
        _5754 = _5603;
        _5755 = _5604;
        _5756 = _5596;
        _5757 = _5597;
        _5758 = _5598;
        _5759 = _5606;
        _5760 = _5608;
        _5761 = _5610;
      }
    }
    if (__defer_5250_5611) {
      if ((_122 < 1000.0f) && (_3841 == 0.0h)) {
        if (!(abs(_3334) > 0.99f)) {
          _5631 = -0.0f - _3335;
          _5633 = rsqrt(dot(float3(_5631, 0.0f, _3333), float3(_5631, 0.0f, _3333)));  // [sem: invLength]
          _5637 = (_5633 * _5631);
          _5638 = (_5633 * _3333);
        } else {
          _5637 = 1.0f;
          _5638 = 0.0f;
        }
        _5640 = -0.0f - (_3334 * _5638);
        _5643 = (_5638 * _3333) - (_5637 * _3335);
        _5644 = _5637 * _3334;
        _5646 = rsqrt(dot(float3(_5640, _5643, _5644), float3(_5640, _5643, _5644)));  // [sem: invLength]
        // [sem: _3__36__0__0__g_blueNoise_sampleLod]
        _5654 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5637, 0.0f, _5638), float3(_3996, _3997, _3999)), dot(float3((_5646 * _5640), (_5643 * _5646), (_5646 * _5644)), float3(_3996, _3997, _3999))), 0.0f);
        _5658 = _5654.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5659 = _5654.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5660 = _5654.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5662 = rsqrt(dot(float3(_5658, _5659, _5660), float3(_5658, _5659, _5660)));  // [sem: invLength]
        _5666 = (_5658 * _5662) + _4296;
        _5667 = (_5659 * _5662) + _4297;
        _5668 = (_5660 * _5662) + _4298;
        _5670 = rsqrt(dot(float3(_5666, _5667, _5668), float3(_5666, _5667, _5668)));  // [sem: invLength]
        _5671 = _5666 * _5670;
        _5672 = _5667 * _5670;
        _5673 = _5668 * _5670;
        _5685 = abs(((_103 * 2.0f) * _4277) + -1.0f);
        _5686 = abs(1.0f - ((_104 * 2.0f) * _4278));
        _5689 = saturate(_5685 * _5685);  // [sem: expr_sat]
        _5690 = saturate(_5686 * _5686);  // [sem: expr_sat]
        _5704 = dot(float3((-0.0f - _5671), (-0.0f - _5672), (-0.0f - _5673)), float3(_4402, _4403, _4404));
        _5706 = saturate(dot(float3(_5671, _5672, _5673), float3(_1762, _1763, _1764)));  // [sem: expr_sat]
        _5708 = saturate(1.0f - _5215);  // [sem: expr_sat]
        _5709 = _5708 * _5708;
        _5711 = (_5709 * _5709) * _5708;
        _5727 = 1.0f - ((_5216 * _5216) * 0.9999f);
        _5734 = (max((((3.1830987e-05f / (_5727 * _5727)) * (0.5f / ((((_5706 * 0.9999f) + 0.0001f) * _5704) + (_5706 * ((_5704 * 0.9999f) + 0.0001f))))) * (lerp(_5711, 1.0f, 0.08f))), 0.0f) * saturate(_5704)) + (exp2(log2(saturate(dot(float3(_1762, _1763, _1764), float3(_5671, _5672, _5673)))) * 1024.0f) * 50.0f);
        // [sem: expr_sat]
        _5739 = saturate(1.0f - (_122 * 0.001f)) * ((1.0f - ((_5690 * _5690) * (3.0f - (_5690 * 2.0f)))) * (1.0f - ((_5689 * _5689) * (3.0f - (_5689 * 2.0f)))));
        _5753 = _5615;
        _5754 = _5616;
        _5755 = _5617;
        _5756 = _5618;
        _5757 = _5619;
        _5758 = _5620;
        _5759 = ((((_5739 * _4406) * _5621) * _5734) + _5612);
        _5760 = ((((_5739 * _4407) * _5622) * _5734) + _5613);
        _5761 = ((((_5739 * _4408) * _5623) * _5734) + _5614);
      } else {
        _5753 = _5615;
        _5754 = _5616;
        _5755 = _5617;
        _5756 = _5618;
        _5757 = _5619;
        _5758 = _5620;
        _5759 = _5612;
        _5760 = _5613;
        _5761 = _5614;
      }
    }
    _5768 = _5753 + _3842;
    _5769 = _5754 + _3843;
    _5770 = _5755 + _3844;
    // RenoDX: >>> [Patch: FoliageTransmission] [Version: 1.16.00]
    // Description: Adds the gated foliage transmission accumulated above to the three clean-decompile direct-diffuse outputs after all native component equations have completed. With the feature disabled the accumulators are zero, so this insertion is exactly neutral.
    _5768 += _rndx_foliageTransR;
    _5769 += _rndx_foliageTransG;
    _5770 += _rndx_foliageTransB;
    // RenoDX: <<< [Patch: FoliageTransmission]
    _5772 = _frameNumber.x;
    _5773 = (uint)((uint)(_5772)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_5773)) + (uint)((uint)(_100)))) | (int)((int)((uint)((uint)(_5773)) + (uint)((uint)(_102))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_100) >> 5), ((int)(_102) >> 5))] = float4((half)(half(_5768)), (half)(half(_5769)), (half)(half(_5770)), 1.0f);
    }
    _5788 = ((uint)(_4261 & 24) > (uint)23);
    if (_4335) {
      _5805 = saturate(exp2((_4330 * _4330) * (_122 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _5795 = _cavityParams.z;
      _5805 = select((_5795 > 0.0f), select(_187, 0.0f, _1756), 1.0f);  // [sem: expr_sat]
    }
    _5807 = _cavityParams.x;
    _5812 = _underwaterLightExtinction;
    if (!(_5812 == 0.0f)) {
      _5816 = _atmosphereSeaBaseline;
      _5818 = _viewPos.y;
      _5819 = _underwaterExtinctionStartDepth;
      _5822 = _underwaterExtinctionEndDepth;
      _5828 = (-0.0f - saturate(((_5816 - _5819) - _5818) / (_5822 - _5819)));
    } else {
      _5828 = -0.0f;
    }
    _5830 = _underwatertExtinctionScale.x;
    _5834 = _exposure0.x;
    _5836 = _inverseExposureBoostMax;
    _5840 = exp2((((_5828 * _5812) * _5830) / min(_5836, max(1.0f, _5834))) * 1.442695f);
    _5853 = select(_4332, 1.0f, (select((_5807 == 0.0f), 1.0f, _5805) * select((_186 && _5788), (1.0f - _1756), 1.0f)));
    _5857 = min(60000.0f, ((((_3552 * _3291) * _3557) - min(0.0f, (-0.0f - (_5759 * _5840)))) * _5853));
    _5858 = min(60000.0f, ((((_3553 * _3292) * _3557) - min(0.0f, (-0.0f - (_5760 * _5840)))) * _5853));
    _5859 = min(60000.0f, ((((_3554 * _3293) * _3557) - min(0.0f, (-0.0f - (_5761 * _5840)))) * _5853));
    _5861 = _renderParams.x;
    _5862 = 1.0f - _5861;
    _5876 = select(((_4331 == 54) || ((_4261 & -5) == 33)), 0.0f, _3841);
    _5877 = float(half((_5861 * _4206) + _5862));
    _5878 = float(half((_5861 * _4207) + _5862));
    _5879 = float(half((_5861 * _4208) + _5862));
    if (_4304) {
      _5886 = saturate(((_5877 + _5878) + _5879) * 1.2f);  // [sem: expr_sat]
    } else {
      _5886 = 1.0f;  // [sem: expr_sat]
    }
    _5887 = float(_5876);
    _5893 = (0.7f / min(max(max(max(_5877, _5878), _5879), 0.01f), 0.7f)) * _5886;
    _5900 = ((_5893 * _5877) + -0.04f) * _5887;
    _5901 = ((_5893 * _5878) + -0.04f) * _5887;
    _5902 = ((_5893 * _5879) + -0.04f) * _5887;
    _5903 = _5900 + 0.04f;
    _5904 = _5901 + 0.04f;
    _5905 = _5902 + 0.04f;
    if (_4361 || (_4427 || (_4426 || ((_4261 == 33) || (_4261 == 54))))) {
      // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
      _5917 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__3__40__0__0__g_samplerClamp, float2(min(0.99f, _1770), (1.0f - max(0.02f, float(_278)))), 0.0f);
      _5921 = _5917.x;
      _5922 = _5917.y;
    } else {
      _5921 = _3550;
      _5922 = _3551;
    }
    _5926 = (_5921 * _5903) + _5922;
    _5927 = (_5921 * _5904) + _5922;
    _5928 = (_5921 * _5905) + _5922;
    _5930 = (1.0f - _5921) - _5922;
    _5937 = ((0.96f - _5900) * 0.04761905f) + _5903;
    _5938 = ((0.96f - _5901) * 0.04761905f) + _5904;
    _5939 = ((0.96f - _5902) * 0.04761905f) + _5905;
    _5956 = saturate(1.0f - _3836);  // [sem: expr_sat]
    _5957 = (((_5926 * _5937) / (1.0f - (_5930 * _5937))) * _5930) * _5956;
    _5958 = (((_5927 * _5938) / (1.0f - (_5930 * _5938))) * _5930) * _5956;
    _5959 = (((_5928 * _5939) / (1.0f - (_5930 * _5939))) * _5930) * _5956;
    _5970 = float(1.0h - _5876);
    _5980 = half(((_5877 * _5970) * saturate((1.0f - _5926) - _5957)) + _5957);
    _5981 = half(((_5878 * _5970) * saturate((1.0f - _5927) - _5958)) + _5958);
    _5982 = half(((_5879 * _5970) * saturate((1.0f - _5928) - _5959)) + _5959);
    if (_4261 == 65) {
      _5991 = _exposure2.x;
      _5992 = max(1e-06f, _5991);
      _6000 = (exp2(log2(saturate(dot(float3(_4244, _4245, _4246), float3(_1762, _1763, _1764)))) * 16.0f) * 50.265484f) / (((_5992 * _5992) * 1e+06f) + 1.0f);
      _6017 = (((((float(_5980) * _5768) * _6000) - _5768) * _1720) + _5768);
      _6018 = (((((float(_5981) * _5769) * _6000) - _5769) * _1720) + _5769);
      _6019 = (((((float(_5982) * _5770) * _6000) - _5770) * _1720) + _5770);
    } else {
      _6017 = _5768;
      _6018 = _5769;
      _6019 = _5770;
    }
    _6021 = _renderParams2.x;
    if (_4332 && (_6021 == 0.0f)) {
      _6035 = true;
      _6036 = (half)(exp2((half)((half)(log2(_5980)) * 0.5h)));
      _6037 = (half)(exp2((half)((half)(log2(_5981)) * 0.5h)));
      _6038 = (half)(exp2((half)((half)(log2(_5982)) * 0.5h)));
    } else {
      _6035 = false;
      _6036 = _5980;
      _6037 = _5981;
      _6038 = _5982;
    }
    _6039 = float(_6036);
    _6040 = float(_6037);
    _6041 = float(_6038);
    _6045 = (min(65535.0f, _5756) + _3845) + (_6039 * _6017);
    _6046 = (min(65535.0f, _5757) + _3846) + (_6040 * _6018);
    _6047 = (min(65535.0f, _5758) + _3847) + (_6041 * _6019);
    _6076 = exp2((saturate(_1101) * 20.0f) + -8.0f) + -0.00390625f;
    _6077 = _6076 * select((_1098 < 0.04045f), (_1098 * 0.07739938f), exp2(log2((_1098 + 0.055f) * 0.94786733f) * 2.4f));
    _6078 = _6076 * select((_1099 < 0.04045f), (_1099 * 0.07739938f), exp2(log2((_1099 + 0.055f) * 0.94786733f) * 2.4f));
    _6079 = _6076 * select((_1100 < 0.04045f), (_1100 * 0.07739938f), exp2(log2((_1100 + 0.055f) * 0.94786733f) * 2.4f));
    _6092 = ((_6077 * 0.61312f) + (_6078 * 0.33951f)) + (_6079 * 0.04737f);
    _6093 = ((_6077 * 0.0702f) + (_6078 * 0.91636f)) + (_6079 * 0.01345f);
    _6094 = ((_6077 * 0.02062f) + (_6078 * 0.10958f)) + (_6079 * 0.8698f);
    if (_1032) {
      _6100 = (_6092 + _6045);
      _6101 = (_6093 + _6046);
      _6102 = (_6094 + _6047);
    } else {
      _6100 = _6045;
      _6101 = _6046;
      _6102 = _6047;
    }
    _6112 = (_6100 * select(_6035, _6039, 1.0f)) + (_5857 * _5887);
    _6113 = (_6101 * select(_6035, _6040, 1.0f)) + (_5858 * _5887);
    _6114 = (_6102 * select(_6035, _6041, 1.0f)) + (_5859 * _5887);
    if (!(((_130 || _132) || _134) || _136)) {
      _6116 = QuadReadLaneAt(_6112, 0);
      _6117 = QuadReadLaneAt(_6113, 0);
      _6118 = QuadReadLaneAt(_6114, 0);
      _6119 = QuadReadLaneAt(_6112, 1);
      _6120 = QuadReadLaneAt(_6113, 1);
      _6121 = QuadReadLaneAt(_6114, 1);
      _6125 = QuadReadLaneAt(_6112, 2);
      _6126 = QuadReadLaneAt(_6113, 2);
      _6127 = QuadReadLaneAt(_6114, 2);
      _6131 = QuadReadLaneAt(_6112, 3);
      _6132 = QuadReadLaneAt(_6113, 3);
      _6133 = QuadReadLaneAt(_6114, 3);
      _6141 = ((((_6119 + _6116) + _6125) + _6131) * 0.25f);
      _6142 = ((((_6120 + _6117) + _6126) + _6132) * 0.25f);
      _6143 = ((((_6121 + _6118) + _6127) + _6133) * 0.25f);
    } else {
      _6141 = _6112;
      _6142 = _6113;
      _6143 = _6114;
    }
    [branch]
    if ((((int)(_100) | (int)(_102)) & 1) == 0) {
      _6148 = dot(float3(_6141, _6142, _6143), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_100) >> 1), ((int)(_102) >> 1))] = float4(min(60000.0f, _6141), min(60000.0f, _6142), min(60000.0f, _6143), min(60000.0f, select((_2356 != 0), (-0.0f - _6148), _6148)));
    }
    if (_5788) {
      _6169 = ((_5876 == 0.0h) && (((_6036 < 0.010002136h) && (_6037 < 0.010002136h)) && (_6038 < 0.010002136h)));
    } else {
      _6169 = false;
    }
    _6170 = (_4261 == 96);
    if ((_5788 || (_6170 || _4332)) || ((_122 <= 10.0f) && _4361)) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_100, _102)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5857)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5858)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5859)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3303)))))));
      _6195 = _enableSpecularBlur;
      if (_6170 || (_4332 || (_6195 != 0))) {
        _6208 = (_6100 + _5857);
        _6209 = (_6101 + _5858);
        _6210 = (_6102 + _5859);
      } else {
        _6208 = _6100;
        _6209 = _6101;
        _6210 = _6102;
      }
    } else {
      _6208 = (_6100 + _5857);
      _6209 = (_6101 + _5858);
      _6210 = (_6102 + _5859);
    }
    if (_1032 && ((uint)((int)(_4261) + (int)(-52)) > (uint)15)) {
      _6215 = dot(float3(_6092, _6093, _6094), float3(0.212671f, 0.71516f, 0.072169f));
      _6219 = max((max(_6215, 1.0f) / max(_6215, 0.1f)), 0.0f);
      _6230 = ((_6208 - _6092) + (_6219 * _6092));
      _6231 = ((_6209 - _6093) + (_6219 * _6093));
      _6232 = ((_6210 - _6094) + (_6219 * _6094));
    } else {
      _6230 = _6208;
      _6231 = _6209;
      _6232 = _6210;
    }
    _6233 = min(60000.0f, _6230);
    _6234 = min(60000.0f, _6231);
    _6235 = min(60000.0f, _6232);
    if (!_127) {
      [branch]
      if (_6169) {
        _6240 = __3__38__0__1__g_sceneColorUAV[int2(_100, _102)].x;
        _6241 = __3__38__0__1__g_sceneColorUAV[int2(_100, _102)].y;
        _6242 = __3__38__0__1__g_sceneColorUAV[int2(_100, _102)].z;
        _6247 = (_6240 + _6233);
        _6248 = (_6241 + _6234);
        _6249 = (_6242 + _6235);
      } else {
        _6247 = _6233;
        _6248 = _6234;
        _6249 = _6235;
      }
      _6251 = _renderParams.y;
      if (!(_6251 == 0.0f)) {
        _6255 = _exposure3.w;
        _6258 = dot(float3(_6247, _6248, _6249), float3(0.212671f, 0.71516f, 0.072169f));
        _6259 = min((max(0.01f, _6255) * 4096.0f), _6258);
        _6263 = max(1e-09f, _6258);
        _6268 = ((_6259 * _6247) / _6263);
        _6269 = ((_6259 * _6248) / _6263);
        _6270 = ((_6259 * _6249) / _6263);
      } else {
        _6268 = _6247;
        _6269 = _6248;
        _6270 = _6249;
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
        float _rndx_ao = lerp(1.0f, saturate(_1697), _rndx_directRatio * FOLIAGE_AO_STRENGTH);
        _6268 *= _rndx_ao;
        _6269 *= _rndx_ao;
        _6270 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_100, _102)] = float4(_6268, _6269, _6270, 1.0f);
    }
  }
}
