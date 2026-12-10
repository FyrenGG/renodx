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

Texture3D<float2> __3__36__0__0__g_hairDualScatteringLUT : register(t228, space36);

Texture2D<float4> __3__36__0__0__g_blueNoise : register(t197, space36);

Texture2D<float4> __3__36__0__0__g_character : register(t61, space36);

Texture2D<float4> __3__36__0__0__g_specularResult : register(t160, space36);

Texture2D<float2> __3__36__0__0__g_iblBrdfLookup : register(t155, space36);

Texture2D<float2> __3__36__0__0__g_hairBrdfLookup : register(t162, space36);

Texture2D<uint2> __3__36__0__0__g_stencilPrev : register(t72, space36);

Texture2D<half4> __3__36__0__0__g_diffuseResult : register(t74, space36);

Texture2D<half4> __3__36__0__0__g_diffuseResultPrev : register(t178, space36);

Texture2D<half4> __3__36__0__0__g_specularResultPrev : register(t75, space36);

Texture2D<half2> __3__36__0__0__g_sceneAO : register(t76, space36);

Texture2D<float> __3__36__0__0__g_specularSampleCountPrev : register(t77, space36);

Texture2D<float4> __3__36__0__0__g_sceneSpecularHalf : register(t78, space36);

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
  bool _1711;
  bool _1712;
  bool _1715;
  bool _1716;
  bool _1717;
  float _1735;
  float _1746;
  float _1747;
  half _1757;
  half _1758;
  half _1759;
  half _1760;
  half _1761;
  float _1762;
  float _1763;
  float _1775;
  bool _1798;
  float _1807;
  float _1848;
  float _1849;
  float _1937;
  float _2015;
  float _2194;
  float _2195;
  float _2196;
  float _2197;
  int _2198;
  float _2361;
  int _2362;
  float _2419;
  float _2431;
  float _2463;
  float _2550;
  float _2551;
  float _2552;
  float _2553;
  float _2555;
  float _2556;
  float _2557;
  float _2558;
  float _2562;
  float _2563;
  float _2564;
  float _2565;
  float _2566;
  float _2592;
  float _2617;
  bool _2631;
  half _2674;
  int _2675;
  float _2676;
  float _2677;
  float _2678;
  float _2696;
  float _2800;
  float _2819;
  float _2823;
  float _2847;
  float _2953;
  bool _2954;
  float _2955;
  float _2972;
  float _2981;
  float _2998;
  float _3112;
  int _3113;
  int _3114;
  float _3115;
  float _3116;
  float _3117;
  float _3118;
  float _3280;
  float _3281;
  float _3282;
  float _3283;
  float _3364;
  float _3377;
  float _3378;
  float _3379;
  float _3433;
  float _3434;
  float _3498;
  float _3499;
  float _3500;
  float _3569;
  float _3570;
  float _3571;
  float _3586;
  float _3587;
  float _3588;
  float _3589;
  float _3590;
  bool _3652;
  bool _3653;
  float _3691;
  float _3692;
  float _3693;
  float _3694;
  float _3760;
  float _3763;
  float _3764;
  float _3765;
  float _3766;
  float _3801;
  float _3802;
  float _3803;
  float _3818;
  float _3819;
  float _3820;
  float _3821;
  float _3850;
  float _3851;
  float _3852;
  float _3853;
  float _3854;
  half _3861;
  half _3862;
  half _3863;
  half _3864;
  half _3865;
  float _3866;
  float _3872;
  half _3873;
  half _3874;
  half _3875;
  half _3876;
  half _3877;
  float _3878;
  float _3879;
  float _3880;
  float _3881;
  float _3882;
  float _3883;
  half _3924;
  half _3925;
  half _3926;
  float _3941;
  float _3942;
  float _3943;
  float _3967;
  float _4001;
  float _4025;
  float _4090;
  float _4188;
  float _4189;
  float _4190;
  bool _4250;
  bool _4270;
  bool _4272;
  bool _4273;
  float _4296;
  int _4297;
  float _4298;
  float _4299;
  float _4300;
  float _4301;
  float _4348;
  float _4349;
  float _4386;
  float _4393;
  float _4394;
  float _4395;
  bool _4421;
  bool _4424;
  bool _4425;
  float _4442;
  float _4443;
  float _4444;
  float _4485;
  float _4627;
  float _4793;
  float _4794;
  float _4795;
  float _4796;
  float _4797;
  float _4798;
  float _4799;
  float _4800;
  float _4801;
  float _4973;
  float _4974;
  float _4975;
  float _4976;
  float _4977;
  float _4978;
  float _4979;
  float _4980;
  float _4981;
  float _5071;
  float _5072;
  float _5073;
  float _5112;
  float _5113;
  float _5114;
  float _5117;
  float _5118;
  float _5119;
  float _5145;
  float _5146;
  float _5147;
  float _5148;
  float _5149;
  float _5150;
  float _5218;
  float _5219;
  float _5220;
  float _5221;
  float _5222;
  float _5223;
  float _5224;
  float _5225;
  float _5257;
  float _5258;
  float _5259;
  float _5260;
  float _5261;
  float _5262;
  float _5263;
  float _5264;
  float _5265;
  float _5266;
  float _5267;
  float _5279;
  float _5280;
  float _5281;
  float _5293;
  float _5294;
  float _5295;
  float _5609;
  float _5635;
  float _5636;
  float _5637;
  float _5638;
  float _5639;
  float _5640;
  float _5641;
  float _5642;
  float _5643;
  float _5654;
  float _5655;
  float _5656;
  float _5657;
  float _5658;
  float _5659;
  float _5660;
  float _5661;
  float _5662;
  float _5663;
  float _5664;
  float _5665;
  float _5679;
  float _5680;
  float _5795;
  float _5796;
  float _5797;
  float _5798;
  float _5799;
  float _5800;
  float _5801;
  float _5802;
  float _5803;
  float _5847;
  float _5869;
  half _5930;
  float _5931;
  float _5969;
  float _5970;
  float _6065;
  float _6066;
  float _6067;
  bool _6083;
  half _6084;
  half _6085;
  half _6086;
  float _6148;
  float _6149;
  float _6150;
  float _6189;
  float _6190;
  float _6191;
  bool _6217;
  float _6259;
  float _6260;
  float _6261;
  float _6281;
  float _6282;
  float _6283;
  float _6298;
  float _6299;
  float _6300;
  float _6319;
  float _6320;
  float _6321;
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
  bool _1703;
  bool _1708;
  bool _1722;
  bool _1723;
  float _1726;
  bool _1728;
  bool _1730;
  uint _1737;
  half _1748;
  bool _1752;
  int _1764;
  bool _1765;
  bool _1766;
  bool _1767;
  float _1768;
  float _1769;
  float _1770;
  float _1771;
  float _1776;
  int _1777;
  bool _1778;
  float _1809;
  float _1810;
  float _1811;
  float _1813;
  float _1814;
  float _1815;
  float _1817;
  float _1818;
  float _1819;
  float _1821;
  float _1822;
  float _1823;
  float _1835;
  float2 _1842;
  float _1851;
  float _1854;
  float _1855;
  float _1863;
  float _1865;
  float _1866;
  float _1869;
  float _1870;
  int _1873;
  int _1874;
  float _1875;
  float _1876;
  float _1879;
  float _1880;
  float _1881;
  float _1882;
  int4 _1884;
  int _1907;
  float _1928;
  float _1929;
  float _1930;
  float _1932;
  float _1933;
  float _1934;
  float _1943;
  float _1944;
  float _1945;
  float _1946;
  float _1947;
  float _1948;
  float _1952;
  float _1969;
  float _1970;
  float _1973;
  bool _1988;
  float _1990;
  float _1992;
  bool _1996;
  float _1999;
  float _2000;
  float _2001;
  float _2021;
  float _2026;
  float _2027;
  float _2028;
  float _2029;
  float _2030;
  float _2031;
  float _2032;
  float _2033;
  float _2035;
  float _2048;
  float _2049;
  float _2050;
  float _2051;
  int _2053;
  int _2054;
  int _2055;
  int _2056;
  bool _2078;
  int _2080;
  bool _2082;
  int _2084;
  bool _2086;
  int _2088;
  bool _2090;
  bool _2103;
  bool _2105;
  bool _2114;
  bool _2136;
  int4 _2200;
  float _2219;
  float _2220;
  float _2221;
  float _2223;
  float _2228;
  float _2243;
  float _2244;
  float _2245;
  float _2247;
  float _2252;
  float _2267;
  float _2268;
  float _2269;
  float _2271;
  float _2276;
  float _2291;
  float _2292;
  float _2293;
  float _2295;
  float _2300;
  float _2303;
  float _2320;
  float _2321;
  float _2322;
  float _2323;
  float _2328;
  float _2330;
  float _2332;
  float _2334;
  float _2336;
  float _2337;
  float _2338;
  float _2339;
  int _2342;
  int _2343;
  int _2351;
  int _2353;
  float _2364;
  float _2366;
  float _2369;
  float _2372;
  uint _2373;
  half4 _2375;
  uint _2380;
  half4 _2381;
  half4 _2386;
  half4 _2391;
  float _2396;
  float _2405;
  float _2410;
  float _2421;
  float _2423;
  float _2426;
  bool _2427;
  bool _2432;
  float _2433;
  float4 _2436;
  float _2441;
  float _2443;
  float _2445;
  float _2446;
  float _2447;
  float _2448;
  float _2458;
  float _2504;
  float _2505;
  float _2506;
  float _2522;
  float _2523;
  float _2524;
  float _2529;
  float _2545;
  float _2573;
  float _2574;
  float _2575;
  float _2583;
  float _2584;
  float _2585;
  float _2593;
  float _2599;
  float _2609;
  float _2610;
  float _2611;
  float _2612;
  bool _2623;
  bool _2633;
  half _2636;
  uint _2659;
  int _2661;
  float4 _2668;
  float _2669;
  float _2670;
  float _2679;
  float _2680;
  float _2684;
  float _2687;
  float _2699;
  float _2700;
  float _2702;
  float _2703;
  float _2704;
  float _2706;
  float _2707;
  float _2708;
  float _2710;
  float _2711;
  float _2712;
  float _2714;
  float _2715;
  float _2716;
  float _2718;
  float _2722;
  float _2726;
  float _2728;
  float _2736;
  float _2737;
  float _2738;
  float _2739;
  float _2740;
  float _2741;
  float _2742;
  float _2749;
  int _2751;
  bool _2754;
  float _2756;
  float _2757;
  float _2758;
  float _2759;
  float _2760;
  float _2762;
  float _2765;
  float _2791;
  float _2802;
  float _2808;
  float _2825;
  float _2829;
  float _2833;
  float _2848;
  float _2849;
  float _2862;
  float _2863;
  float _2864;
  float _2865;
  float _2882;
  float _2883;
  float _2884;
  float _2885;
  float _2905;
  float _2921;
  float _2923;
  float _2939;
  float _2956;
  float _2957;
  bool _2959;
  float _2977;
  float _2991;
  float _2999;
  int _3000;
  bool _3001;
  float _3008;
  float _3009;
  float _3012;
  float _3013;
  int _3016;
  int _3017;
  float _3018;
  float _3019;
  float _3020;
  float _3021;
  float _3022;
  float _3023;
  float _3024;
  float _3025;
  float _3026;
  float _3027;
  float _3030;
  float _3033;
  int4 _3049;
  int _3056;
  float _3085;
  float _3086;
  float _3087;
  float _3088;
  uint _3119;
  half4 _3121;
  float _3134;
  uint _3140;
  half4 _3141;
  float _3154;
  half4 _3164;
  float _3177;
  half4 _3187;
  float _3200;
  float _3218;
  float _3219;
  float _3220;
  float _3229;
  float _3238;
  float _3239;
  float _3241;
  float _3248;
  float _3286;
  float _3288;
  float _3295;
  float _3299;
  float _3300;
  float _3307;
  float _3315;
  float _3325;
  float _3326;
  float _3327;
  float _3339;
  float _3344;
  bool _3345;
  int _3347;
  float _3354;
  float _3366;
  bool _3367;
  float _3368;
  float _3369;
  float _3370;
  float _3371;
  float _3381;
  float _3382;
  float _3383;
  bool _3385;
  float _3386;
  float _3387;
  float _3388;
  float2 _3403;
  float2 _3409;
  float _3416;
  float _3417;
  float _3419;
  float _3427;
  float _3429;
  float _3436;
  float _3439;
  float _3440;
  float _3442;
  float _3447;
  float _3448;
  float _3449;
  float _3450;
  float _3451;
  float _3452;
  float4 _3457;
  float _3461;
  float _3462;
  float _3463;
  float _3465;
  float _3469;
  float _3470;
  float _3471;
  float _3473;
  float2 _3486;
  float _3493;
  float _3506;
  float2 _3511;
  float2 _3516;
  float _3520;
  float _3522;
  float _3539;
  float _3543;
  float _3544;
  float _3545;
  float _3552;
  float2 _3576;
  float _3593;
  float _3600;
  float _3601;
  float _3602;
  float _3623;
  float _3625;
  float _3626;
  float _3627;
  float4 _3633;
  int _3657;
  bool _3663;
  int _3666;
  int _3667;
  float _3673;
  float _3674;
  float4 _3685;
  float _3696;
  float _3698;
  float _3701;
  float _3704;
  float _3717;
  float _3718;
  float _3719;
  float _3724;
  int _3726;
  float _3729;
  float _3740;
  float _3758;
  float _3770;
  bool _3771;
  float _3774;
  float _3822;
  float _3823;
  float _3824;
  float _3829;
  float _3832;
  float _3839;
  float _3840;
  half4 _3885;
  float _3890;
  float _3891;
  float _3892;
  uint _3896;
  float _3912;
  float _3913;
  float _3914;
  float _3916;
  float _3928;
  bool _3929;
  float _3932;
  float _3935;
  float _3936;
  float _3938;
  float _3939;
  float _3946;
  float _3950;
  float _3952;
  float _3956;
  float _3958;
  float _3959;
  float _3962;
  float _3969;
  float _3974;
  float _3976;
  float _3984;
  float _3986;
  float _3990;
  float _3992;
  float _3993;
  float _3996;
  float _4003;
  float _4008;
  float _4010;
  float _4016;
  float _4017;
  float _4018;
  float _4019;
  float _4027;
  float _4029;
  float _4030;
  float _4031;
  float _4032;
  float _4033;
  float _4034;
  float _4035;
  float _4041;
  float _4046;
  float _4048;
  float _4052;
  float _4060;
  float _4067;
  float2 _4095;
  int _4099;
  float _4112;
  float _4113;
  float _4117;
  float _4119;
  float _4135;
  float _4136;
  float _4137;
  float _4153;
  float _4155;
  float _4161;
  float _4169;
  float _4173;
  float _4176;
  float _4182;
  float _4201;
  float _4202;
  float _4210;
  float _4212;
  float _4219;
  float _4220;
  float _4221;
  float _4222;
  float _4239;
  float _4241;
  float _4242;
  float _4243;
  float _4244;
  float _4252;
  float _4253;
  bool _4256;
  bool _4259;
  bool _4267;
  float _4280;
  float _4281;
  float _4282;
  uint16_t _4284;
  bool _4304;
  float _4308;
  float _4309;
  float _4310;
  float _4311;
  float _4313;
  float _4314;
  float _4322;
  float _4327;
  float _4328;
  float _4329;
  float _4331;
  float _4332;
  float _4333;
  float _4334;
  bool _4335;
  float _4339;
  float _4355;
  float _4365;
  float _4366;
  float _4367;
  float _4368;
  int _4369;
  bool _4370;
  bool _4373;
  float _4376;
  float _4387;
  float _4396;
  float _4397;
  bool _4399;
  float _4401;
  float _4402;
  float _4403;
  bool _4404;
  float _4430;
  float _4433;
  float _4436;
  float _4437;
  float _4439;
  float _4440;
  float _4445;
  float _4446;
  float _4447;
  float _4448;
  float _4449;
  float _4450;
  float _4451;
  float _4453;
  float _4454;
  float _4455;
  float _4456;
  float _4457;
  float _4458;
  float _4460;
  float _4462;
  float _4463;
  float _4465;
  bool _4466;
  bool _4467;
  bool _4468;
  float _4470;
  float _4472;
  int _4476;
  int _4480;
  float _4499;
  float _4503;
  float4 _4508;
  float _4515;
  float _4516;
  float _4517;
  float _4518;
  float _4529;
  float _4530;
  float _4536;
  float _4540;
  float _4541;
  float _4542;
  float _4546;
  float _4547;
  float _4548;
  float _4555;
  float _4559;
  float _4564;
  float _4566;
  float _4568;
  int _4570;
  float _4575;
  float _4577;
  float _4578;
  float _4580;
  float _4581;
  float _4582;
  float _4583;
  float _4584;
  float _4588;
  float _4589;
  float _4590;
  float _4591;
  float _4593;
  float _4599;
  float _4605;
  float _4606;
  float _4612;
  float _4615;
  float _4631;
  float _4640;
  float _4645;
  float _4651;
  float _4652;
  float _4656;
  float _4657;
  float _4662;
  float _4674;
  float _4678;
  float _4688;
  float _4689;
  float _4693;
  float _4695;
  float _4696;
  float _4712;
  float _4719;
  float _4729;
  float _4740;
  float _4745;
  float _4764;
  float _4766;
  float _4768;
  float _4770;
  float _4777;
  float _4778;
  float _4779;
  float _4789;
  float _4790;
  float _4791;
  bool _4803;
  bool _4804;
  bool _4805;
  float _4812;
  float _4820;
  float _4826;
  float _4827;
  float _4828;
  float _4829;
  float _4830;
  float _4831;
  float _4832;
  float _4839;
  float _4852;
  float _4855;
  float _4856;
  float _4858;
  float _4861;
  float _4862;
  float _4863;
  float _4867;
  float _4868;
  float _4869;
  float _4870;
  float _4871;
  float _4872;
  float _4884;
  float _4888;
  float _4892;
  float _4893;
  float _4894;
  float _4895;
  float _4907;
  float _4911;
  float _4927;
  float _4932;
  float _4933;
  float _4943;
  float _4968;
  float _4984;
  float _4985;
  float _4986;
  float _4987;
  float _4990;
  float _4991;
  float _4992;
  float _4997;
  float _4998;
  float _5025;
  float _5028;
  float _5029;
  float _5031;
  float _5034;
  float _5035;
  float _5039;
  float _5040;
  float _5041;
  float _5043;
  float _5044;
  float _5056;
  float _5060;
  float _5081;
  float _5093;
  float _5097;
  float _5104;
  float _5121;
  float _5122;
  float _5131;
  float _5155;
  float _5159;
  float _5160;
  float _5161;
  float _5162;
  float _5163;
  float _5164;
  float _5166;
  float _5167;
  float _5168;
  float _5169;
  float _5170;
  float _5171;
  float _5172;
  float _5174;
  float _5176;
  float _5178;
  float _5189;
  float _5192;
  float _5247;
  float _5248;
  float _5249;
  float _5271;
  float _5285;
  float _5297;
  float _5301;
  float _5302;
  float _5304;
  float _5309;
  float _5317;
  float _5323;
  float _5325;
  float _5330;
  float _5345;
  float _5355;
  float _5358;
  float _5360;
  float _5376;
  float _5377;
  float _5378;
  float _5384;
  float2 _5393;
  float2 _5396;
  float2 _5399;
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
  float _5418;
  float _5419;
  float _5420;
  float _5421;
  float _5422;
  float _5423;
  float _5424;
  float _5425;
  float _5435;
  float _5436;
  float _5437;
  float _5438;
  float _5439;
  float _5440;
  float _5448;
  float _5449;
  float _5450;
  float _5451;
  float _5453;
  float _5454;
  float _5455;
  float _5456;
  float _5457;
  float _5458;
  float _5462;
  float _5463;
  float _5473;
  float _5496;
  float _5500;
  float _5504;
  float _5522;
  float _5529;
  float _5530;
  float _5531;
  float _5535;
  float _5542;
  float _5549;
  float _5557;
  float _5578;
  float _5610;
  float _5620;
  float _5644;
  float _5645;
  float _5646;
  float _5648;
  float _5650;
  float _5652;
  float _5673;
  float _5675;
  float _5682;
  float _5685;
  float _5686;
  float _5688;
  float4 _5696;
  float _5700;
  float _5701;
  float _5702;
  float _5704;
  float _5708;
  float _5709;
  float _5710;
  float _5712;
  float _5713;
  float _5714;
  float _5715;
  float _5727;
  float _5728;
  float _5731;
  float _5732;
  float _5746;
  float _5748;
  float _5750;
  float _5751;
  float _5753;
  float _5769;
  float _5776;
  float _5781;
  float _5810;
  float _5811;
  float _5812;
  int _5814;
  uint _5815;
  bool _5830;
  float _5837;
  float _5849;
  float _5854;
  float _5858;
  float _5860;
  float _5861;
  float _5864;
  float _5871;
  float _5876;
  float _5878;
  float _5882;
  float _5895;
  float _5899;
  float _5900;
  float _5901;
  float _5903;
  float _5904;
  half _5911;
  half _5912;
  half _5913;
  int _5914;
  float _5932;
  float _5933;
  float _5934;
  float _5935;
  float _5941;
  float _5948;
  float _5949;
  float _5950;
  float _5951;
  float _5952;
  float _5953;
  float2 _5965;
  float _5974;
  float _5975;
  float _5976;
  float _5978;
  float _5985;
  float _5986;
  float _5987;
  float _6004;
  float _6005;
  float _6006;
  float _6007;
  float _6018;
  half _6028;
  half _6029;
  half _6030;
  bool _6031;
  float _6039;
  float _6040;
  float _6048;
  float _6069;
  float _6087;
  float _6088;
  float _6089;
  float _6093;
  float _6094;
  float _6095;
  float _6124;
  float _6125;
  float _6126;
  float _6127;
  float _6140;
  float _6141;
  float _6142;
  float _6160;
  float _6161;
  float _6162;
  float _6164;
  float _6165;
  float _6166;
  float _6167;
  float _6168;
  float _6169;
  float _6173;
  float _6174;
  float _6175;
  float _6179;
  float _6180;
  float _6181;
  float _6196;
  bool _6218;
  int _6244;
  float _6266;
  float _6270;
  float _6284;
  float _6285;
  float _6286;
  float _6291;
  float _6292;
  float _6293;
  float _6302;
  float _6306;
  float _6309;
  float _6310;
  float _6314;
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
    _308 = saturate((half)(((half)(((half)(_291 * 0.3395996h)) + ((half)(_290 * 0.61328125h)))) + ((half)(_292 * 0.04736328h))));
    _309 = saturate((half)(((half)(((half)(_291 * 0.9165039h)) + ((half)(_290 * 0.07019043h)))) + ((half)(_292 * 0.013450623h))));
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
      _1389 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1380, _1239, saturate(sqrt(exp2(_1288 * 1.5f)))), 0.0f);
      _1392 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1380, _1239, saturate(sqrt(exp2(_1289 * 1.5f)))), 0.0f);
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
    bool __defer_1644_1710 = false;
    if (!(_1650 == 96)) {
      _1703 = (_1650 == 108);
      if ((uint)_1650 > (uint)11) {
        _1708 = ((uint)_1650 < (uint)19);
        if (!((uint)_1650 < (uint)20)) {
          _1711 = _1708;
          _1712 = _1703;
          __defer_1644_1710 = true;
        } else {
          _1715 = _1708;
          _1716 = _1703;
          _1717 = true;
        }
      } else {
        if (!((uint)_1650 > (uint)10)) {
          _1711 = false;
          _1712 = _1703;
          __defer_1644_1710 = true;
        } else {
          _1715 = false;
          _1716 = _1703;
          _1717 = true;
        }
      }
    } else {
      _1711 = false;
      _1712 = true;
      __defer_1644_1710 = true;
    }
    if (__defer_1644_1710) {
      _1715 = _1711;
      _1716 = _1712;
      _1717 = (_1650 == 107);
    }
    _1722 = (_1650 == 65);
    _1723 = or(_1722, or(_1715, or(_1716, _1717)));
    _1726 = select(_1723, float(_1646), 0.0f);
    _1728 = ((uint)(_1650 & 24) > (uint)23);
    if (_1728) {
      _1730 = (_1650 == 29);
      if (_1730) {
        _1735 = float(saturate(_278));
      } else {
        _1735 = 0.0f;
      }
      _1737 = (uint)((half)(_277 * 255.0h));
      if (_186) {
        _1746 = select(((_1737 & 128) != 0), 1.0f, 0.0f);
        _1747 = (((float)((uint)((uint)(_1737 & 127)))) * 0.007874016f);
      } else {
        _1746 = 0.0f;
        _1747 = 0.0f;
      }
      _1748 = half(_1747);
      _1752 = (_1748 > 0.99902344h);
      _1757 = _1748;
      _1758 = (half)(select(or((_1650 == 24), _1730), 0.010002136f, _278));
      _1759 = (half)(select(_1752, 1.0f, _308));
      _1760 = (half)(select(_1752, 1.0f, _309));
      _1761 = (half)(select(_1752, 1.0f, _310));
      _1762 = _1746;
      _1763 = _1735;
    } else {
      _1757 = (half)(select(_1723, 0.0f, _1646));
      _1758 = _278;
      _1759 = _308;
      _1760 = _309;
      _1761 = _310;
      _1762 = 0.0f;
      _1763 = 0.0f;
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
      float3 _rndx_fcBaseColor = float3(float(_1759), float(_1760), float(_1761));
      half4 _rndx_fcShadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_100, _102, 0));
      float _rndx_fcShadowVis = saturate(dot(float3(_rndx_fcShadow.xyz), float3(0.2126f, 0.7152f, 0.0722f)));
      float3 _rndx_fcCorrected = FoliageColorCorrect(_rndx_fcBaseColor, _sunDirection.xyz, _rndx_fcShadowVis, float3(1.0f, 1.0f, 1.0f));
      float3 _rndx_fscColor = FoliageSelectiveColor(_rndx_fcCorrected);
      _1759 = half(_rndx_fscColor.x);
      _1760 = half(_rndx_fscColor.y);
      _1761 = half(_rndx_fscColor.z);
    }
    // RenoDX: <<< [Patch: FoliageColorCorrect]
    _1764 = _1650 & -2;
    _1765 = (_1764 == 66);
    _1766 = (_1650 == 52);
    _1767 = or(_1766, _1765);
    _1768 = -0.0f - _1078;
    _1769 = -0.0f - _1079;
    _1770 = -0.0f - _1080;
    _1771 = dot(float3(_1768, _1769, _1770), float3(_732, _733, _734));
    if (_1767) {
      _1775 = abs(_1771);
    } else {
      _1775 = _1771;
    }
    _1776 = saturate(_1775);  // [sem: _1775_sat]
    _1777 = _116.x & 128;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _1778 = (_1777 == 0);
    if (_1778) {
      bool __defer_1779_1795 = false;
      if ((uint)_118 > (uint)50) {
        if (!or(((_116.x & 125) == 105), ((uint)_118 < (uint)68))) {
          __defer_1779_1795 = true;
        } else {
          _1798 = true;
        }
      } else {
        if ((uint)_118 > (uint)10) {
          if ((uint)_118 < (uint)20) {
            if (_208 == 14) {
              __defer_1779_1795 = true;
            } else {
              _1798 = true;
            }
          } else {
            if (!((_116.x & 125) == 105)) {
              __defer_1779_1795 = true;
            } else {
              _1798 = true;
            }
          }
        } else {
          __defer_1779_1795 = true;
        }
      }
      if (__defer_1779_1795) {
        _1798 = (_118 == 98);
      }
    } else {
      _1798 = true;
    }
    [branch]
    if (_1728) {
      _1807 = (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(_100, _102, 0)))).x) & 16777215)))) * 5.960465e-08f);
    } else {
      _1807 = _113.x;
    }
    _1809 = _projToPrevProj[0].x;
    _1810 = _projToPrevProj[1].x;
    _1811 = _projToPrevProj[3].x;
    _1813 = _projToPrevProj[0].y;
    _1814 = _projToPrevProj[1].y;
    _1815 = _projToPrevProj[3].y;
    _1817 = _projToPrevProj[0].z;
    _1818 = _projToPrevProj[1].z;
    _1819 = _projToPrevProj[3].z;
    _1821 = _projToPrevProj[0].w;
    _1822 = _projToPrevProj[1].w;
    _1823 = _projToPrevProj[3].w;
    _1835 = mad(_1819, _1807, mad(_1815, _1036, (_1811 * _1034))) + _1823;
    if (_1798) {
      _1842 = __3__36__0__0__g_velocity.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1848 = (_1842.x * 2.0f);
      _1849 = (_1842.y * 2.0f);
    } else {
      _1848 = (((mad(_1817, _1807, mad(_1813, _1036, (_1809 * _1034))) + _1821) / _1835) - _1034);
      _1849 = (((mad(_1818, _1807, mad(_1814, _1036, (_1810 * _1034))) + _1822) / _1835) - _1036);
    }
    _1851 = _553 / max(1e-07f, _1807);
    _1854 = (_1848 * 0.5f) + _110;
    _1855 = _111 - (_1849 * 0.5f);
    _1863 = select(or(or((_1854 < 0.0f), (_1854 > 1.0f)), or((_1855 < 0.0f), (_1855 > 1.0f))), 1.0f, 0.0f);
    _1865 = _bufferSizeAndInvSize.x;
    _1866 = _bufferSizeAndInvSize.y;
    _1869 = (_1865 * _1854) + -0.5f;
    _1870 = (_1866 * _1855) + -0.5f;
    _1873 = (int)(floor(_1869));
    _1874 = (int)(floor(_1870));
    _1875 = (float)((int)(_1873));
    _1876 = (float)((int)(_1874));
    _1879 = _bufferSizeAndInvSize.z;
    _1880 = _bufferSizeAndInvSize.w;
    _1881 = (_1875 + 0.5f) * _1879;
    _1882 = (_1876 + 0.5f) * _1880;
    _1884 = __3__36__0__0__g_depthOpaquePrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1881, _1882));  // [sem: _3__36__0__0__g_depthOpaquePrev_gather]
    _1907 = mad(((uint)((uint)(_1884.w)) >> 24), 16777216, mad(((uint)((uint)(_1884.z)) >> 24), 65536, mad(((uint)((uint)(_1884.y)) >> 24), 256, ((uint)((uint)(_1884.x)) >> 24))));
    if (_1778) {
      bool __defer_1908_1926 = false;
      if ((uint)_118 > (uint)50) {
        if (!or((_118 == 98), or(((_116.x & 125) == 105), ((uint)_118 < (uint)68)))) {
          __defer_1908_1926 = true;
        } else {
          _1937 = 0.0f;
        }
      } else {
        if ((uint)_118 > (uint)10) {
          if ((uint)_118 < (uint)20) {
            if (_208 == 14) {
              __defer_1908_1926 = true;
            } else {
              _1937 = 0.0f;
            }
          } else {
            if (!((_116.x & 125) == 105)) {
              __defer_1908_1926 = true;
            } else {
              _1937 = 0.0f;
            }
          }
        } else {
          __defer_1908_1926 = true;
        }
      }
      if (__defer_1908_1926) {
        _1928 = _diffViewPosAccurate.x;
        _1929 = _diffViewPosAccurate.y;
        _1930 = _diffViewPosAccurate.z;
        _1932 = _viewDir.x;
        _1933 = _viewDir.y;
        _1934 = _viewDir.z;
        _1937 = dot(float3(_1932, _1933, _1934), float3(_1928, _1929, _1930));
      }
    } else {
      _1937 = 0.0f;
    }
    _1943 = _screenPercentage.x;
    _1944 = _screenPercentage.y;
    _1945 = _1943 * 2.0f;
    _1946 = _1945 * abs(_110 + -0.5f);
    _1947 = _1944 * 2.0f;
    _1948 = _1947 * abs(_111 + -0.5f);
    _1952 = sqrt(dot(float2(_1946, _1948), float2(_1946, _1948)) + 1.0f) * _1851;
    _1969 = _1945 * abs(_1854 + -0.5f);
    _1970 = _1947 * abs(_1855 + -0.5f);
    _1973 = sqrt(dot(float2(_1969, _1970), float2(_1969, _1970)) + 1.0f);
    _1988 = or(_639, ((uint)((int)(_1650) + (int)(-97)) < (uint)2));
    _1990 = _1851 * _1851;
    _1992 = (_1990 * select(_1988, 0.5f, 0.2f)) + 1.0f;
    _1996 = ((uint)((int)(_1650) + (int)(-51)) < (uint)17);
    if (_1996) {
      _1999 = _diffViewPosAccurate.x;
      _2000 = _diffViewPosAccurate.y;
      _2001 = _diffViewPosAccurate.z;
      _2015 = (1000.0f - (saturate((float)((bool)((sqrt(((_1999 * _1999) + (_2000 * _2000)) + (_2001 * _2001)) * 50.0f) > 1.0f))) * 875.0f));
    } else {
      _2015 = 50.0f;
    }
    _2021 = select(_1996, 0.0f, ((_574 * 0.1f) * max(0.0f, (_1851 + -1.0f))));
    _2026 = max(0.0f, (abs(_1952 - (_1973 * ((_553 / max(1e-07f, (((float)((uint)((uint)(_1884.x & 16777215)))) * 5.960465e-08f))) - _1937))) - _2021));
    _2027 = max(0.0f, (abs(_1952 - (_1973 * ((_553 / max(1e-07f, (((float)((uint)((uint)(_1884.y & 16777215)))) * 5.960465e-08f))) - _1937))) - _2021));
    _2028 = max(0.0f, (abs(_1952 - (_1973 * ((_553 / max(1e-07f, (((float)((uint)((uint)(_1884.z & 16777215)))) * 5.960465e-08f))) - _1937))) - _2021));
    _2029 = max(0.0f, (abs(_1952 - (_1973 * ((_553 / max(1e-07f, (((float)((uint)((uint)(_1884.w & 16777215)))) * 5.960465e-08f))) - _1937))) - _2021));
    _2030 = _2026 * _2026;
    _2031 = _2027 * _2027;
    _2032 = _2028 * _2028;
    _2033 = _2029 * _2029;
    _2035 = (-1.442695f / ((_1990 * 0.1f) + 1.0f)) * select(_1988, 0.2f, _2015);
    _2048 = select((_2030 > _1992), 0.0f, exp2(_2035 * _2030));
    _2049 = select((_2031 > _1992), 0.0f, exp2(_2031 * _2035));
    _2050 = select((_2032 > _1992), 0.0f, exp2(_2032 * _2035));
    _2051 = select((_2033 > _1992), 0.0f, exp2(_2033 * _2035));
    if (!_1728) {
      _2053 = _1907 & 127;
      _2054 = _1907 & 32512;
      _2055 = _1907 & 8323072;
      _2056 = _1907 & 2130706432;
      _2078 = ((uint)((int)(_2053) + (int)(-51)) < (uint)17);
      _2080 = ((uint)((uint)(_1907)) >> 8) & 127;
      _2082 = ((uint)((int)(_2080) + (int)(-51)) < (uint)17);
      _2084 = ((uint)((uint)(_1907)) >> 16) & 127;
      _2086 = ((uint)((int)(_2084) + (int)(-51)) < (uint)17);
      _2088 = ((uint)((uint)(_1907)) >> 24) & 127;
      _2090 = ((uint)((int)(_2088) + (int)(-51)) < (uint)17);
      _2103 = ((uint)((int)(_118) + (int)(-51)) < (uint)17);
      _2105 = or((_1777 != 0), _2103);
      _2114 = (_1650 == 6);
      _2136 = ((uint)((int)(_1650) + (int)(-105)) < (uint)3);
      _2194 = (_2048 * ((float)((bool)(and(or(_676, and((_2053 != 52), ((_1907 & 126) != 66))), (!or((_2105 ^ or(((_1907 & 128) != 0), _2078)), or((_2114 ^ (_2053 == 6)), or((_2103 ^ _2078), (_2136 ^ or((_2053 == 107), ((uint)((int)(_2053) + (int)(-105)) < (uint)2))))))))))));
      _2195 = (_2049 * ((float)((bool)(and(or(_676, and((_2054 != 13312), ((_1907 & 32256) != 16896))), (!or((_2105 ^ or(((_1907 & 32768) != 0), _2082)), or((_2114 ^ (_2054 == 1536)), or((_2103 ^ _2082), (_2136 ^ or(((_1907 & 32000) == 26880), (_2054 == 27136))))))))))));
      _2196 = (_2050 * ((float)((bool)(and(or(_676, and((_2055 != 3407872), ((_1907 & 8257536) != 4325376))), (!or((_2105 ^ or(((_1907 & 8388608) != 0), _2086)), or((_2114 ^ (_2055 == 393216)), or((_2103 ^ _2086), (_2136 ^ or(((_1907 & 8192000) == 6881280), (_2055 == 6946816))))))))))));
      _2197 = (_2051 * ((float)((bool)(and(or(_676, and((_2056 != 872415232), ((_1907 & 2113929216) != 1107296256))), (!or((_2105 ^ or(((int)_1907 < (int)0), _2090)), or((_2114 ^ (_2056 == 100663296)), or((_2103 ^ _2090), (_2136 ^ or(((_1907 & 2097152000) == 1761607680), (_2056 == 1778384896))))))))))));
      _2198 = ((int)(uint)((int)(or(or((_2056 == 671088640), ((uint)((int)(_2088) + (int)(-12)) < (uint)9)), or(or((_2055 == 2621440), ((uint)((int)(_2084) + (int)(-12)) < (uint)9)), or(or((_2053 == 40), ((uint)((int)(_2053) + (int)(-12)) < (uint)9)), or((_2054 == 10240), ((uint)((int)(_2080) + (int)(-12)) < (uint)9))))))));
    } else {
      _2194 = _2048;
      _2195 = _2049;
      _2196 = _2050;
      _2197 = _2051;
      _2198 = 0;
    }
    _2200 = __3__36__0__0__g_sceneNormalPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1881, _1882));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather]
    _2219 = min(1.0f, ((((float)((uint)((uint)(_2200.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2220 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2200.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2221 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2200.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2223 = rsqrt(dot(float3(_2219, _2220, _2221), float3(_2219, _2220, _2221)));  // [sem: invLength]
    _2228 = saturate(dot(float3(_732, _733, _734), float3((_2223 * _2219), (_2223 * _2220), (_2223 * _2221))));  // [sem: expr_sat]
    _2243 = min(1.0f, ((((float)((uint)((uint)(_2200.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2244 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2200.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2245 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2200.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2247 = rsqrt(dot(float3(_2243, _2244, _2245), float3(_2243, _2244, _2245)));  // [sem: invLength]
    _2252 = saturate(dot(float3(_732, _733, _734), float3((_2247 * _2243), (_2247 * _2244), (_2247 * _2245))));  // [sem: expr_sat]
    _2267 = min(1.0f, ((((float)((uint)((uint)(_2200.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2268 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2200.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2269 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2200.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2271 = rsqrt(dot(float3(_2267, _2268, _2269), float3(_2267, _2268, _2269)));  // [sem: invLength]
    _2276 = saturate(dot(float3(_732, _733, _734), float3((_2271 * _2267), (_2271 * _2268), (_2271 * _2269))));  // [sem: expr_sat]
    _2291 = min(1.0f, ((((float)((uint)((uint)(_2200.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2292 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2200.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2293 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2200.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2295 = rsqrt(dot(float3(_2291, _2292, _2293), float3(_2291, _2292, _2293)));  // [sem: invLength]
    _2300 = saturate(dot(float3(_732, _733, _734), float3((_2295 * _2291), (_2295 * _2292), (_2295 * _2293))));  // [sem: expr_sat]
    _2303 = select(or(_1766, or(_1765, _1988)), 0.01f, 1.0f);
    _2320 = _1869 - _1875;
    _2321 = _1870 - _1876;
    _2322 = 1.0f - _2320;
    _2323 = 1.0f - _2321;
    _2328 = (_2322 * _2321) * _2194;
    _2330 = (_2321 * _2320) * _2195;
    _2332 = (_2323 * _2320) * _2196;
    _2334 = (_2323 * _2322) * _2197;
    _2336 = saturate(select(_1728, 1.0f, (pow(_2276, _2303))) * _2328);  // [sem: expr_sat]
    _2337 = saturate(select(_1728, 1.0f, (pow(_2300, _2303))) * _2330);  // [sem: expr_sat]
    _2338 = saturate(select(_1728, 1.0f, (pow(_2252, _2303))) * _2332);  // [sem: expr_sat]
    _2339 = saturate(select(_1728, 1.0f, (pow(_2228, _2303))) * _2334);  // [sem: expr_sat]
    _2342 = asint(__3__37__0__0__g_structureCounterBuffer.Load(8));
    _2343 = WaveReadLaneFirst(_2342);
    [branch]
    if (!(_2343 == 0)) {
      _2351 = (((uint)(__3__36__0__0__g_tiledManyLightsMasks.Load(int3(((int)(_100) >> 5), ((int)(_102) >> 5), 0)))).x) & 4;
      _2353 = (uint)((uint)(_2351)) >> 2;
      if (!(_2351 == 0)) {
        _2361 = max((saturate(dot(float3(_1663, _1664, _1665), float3(0.212671f, 0.71516f, 0.072169f)) * 0.01f) * 0.875f), _1863);
        _2362 = _2353;
      } else {
        _2361 = _1863;
        _2362 = _2353;
      }
    } else {
      _2361 = _1863;
      _2362 = 0;
    }
    _2364 = _temporalReprojectionParams.w;
    _2366 = _environmentLightingHistory[1].w;
    _2369 = _renderParams.y;
    _2372 = saturate(max(_2361, ((_2366 + _2364) + _2369)));  // [sem: expr_sat]
    _2373 = (uint)((uint)(_1874)) + (uint)(1);
    _2375 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1873, _2373, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2380 = (uint)((uint)(_1873)) + (uint)(1);
    _2381 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_2380, _2373, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2386 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_2380, _1874, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2391 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1873, _1874, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2396 = dot(float4(_2336, _2337, _2338, _2339), float4(1.0f, 1.0f, 1.0f, 1.0f));
    _2405 = saturate(dot(float4(_2336, _2337, _2338, _2339), float4(float(_2375.w), float(_2381.w), float(_2386.w), float(_2391.w))) * (1.0f / max(1.0f, _2396)));
    _2410 = sqrt((_1849 * _1849) + (_1848 * _1848)) * 50.0f;
    if (_1996) {
      _2419 = saturate(1.0f - _2410);  // [sem: expr_sat]
    } else {
      _2419 = (1.0f - (saturate(_2410) * 0.5f));  // [sem: expr_sat]
    }
    _2421 = _bufferSizeAndInvSize.w;
    _2423 = max(1.0f, (_2421 * 2160.0f));
    _2426 = min(31.0f, ((_2419 * 15.0f) * _2423));
    _2427 = (_1650 == 29);
    if (_2427) {
      _2431 = min(2.0f, _2426);
    } else {
      _2431 = _2426;
    }
    _2432 = (_1650 == 24);
    _2433 = select(_2432, 1.0f, _2405);
    _2436 = __3__36__0__0__g_manyLightsMoments.SampleLevel(__3__40__0__0__g_sampler, float2(_110, _111), 0.0f);  // [sem: _3__36__0__0__g_manyLightsMoments_sampleLod]
    _2441 = saturate(_2436.w);  // [sem: expr_sat]
    _2443 = 1.0f / max(1e-06f, _2396);
    _2445 = _2443 * _2336;
    _2446 = _2443 * _2337;
    _2447 = _2443 * _2338;
    _2448 = _2443 * _2339;
    if (!((_2443 * _2396) == 0.0f)) {
      _2458 = _renderParams.z;
      _2463 = saturate(saturate(max(_2372, (1.0f / ((saturate((_2433 * _2433) * 4.0f) * _2431) + 1.0f))) + _2458));  // [sem: expr_sat]
    } else {
      _2463 = 1.0f;  // [sem: expr_sat]
    }
    _2504 = _exposure4.x;
    _2505 = 1.0f / _2504;
    _2506 = _exposure4.y;
    _2522 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2448 * float(_2391.x)) + ((_2447 * float(_2386.x)) + ((_2445 * float(_2375.x)) + (_2446 * float(_2381.x))))))) * _2506)))));
    _2523 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2448 * float(_2391.y)) + ((_2447 * float(_2386.y)) + ((_2445 * float(_2375.y)) + (_2446 * float(_2381.y))))))) * _2506)))));
    _2524 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2448 * float(_2391.z)) + ((_2447 * float(_2386.z)) + ((_2445 * float(_2375.z)) + (_2446 * float(_2381.z))))))) * _2506)))));
    bool __defer_2462_2554 = false;
    bool __defer_2462_2549 = false;
    if (_2369 == 0.0f) {
      if (_1765) {
        _2555 = _2522;
        _2556 = _2523;
        _2557 = _2524;
        _2558 = _2463;
        __defer_2462_2554 = true;
      } else {
        if (!_1766) {
          _2529 = dot(float3(_2522, _2523, _2524), float3(0.212671f, 0.71516f, 0.072169f));
          _2545 = ((min(_2529, _2436.y) / max(1e-06f, _2529)) * _2441) + saturate(1.0f - _2441);
          _2550 = saturate(((_2441 * 0.5f) * saturate(((_2436.x - _2529) * 2.0f) / max(1e-06f, _2436.x))) + _2463);  // [sem: expr_sat]
          _2551 = (_2545 * _2522);
          _2552 = (_2545 * _2523);
          _2553 = (_2545 * _2524);
        } else {
          _2550 = _2463;  // [sem: expr_sat]
          _2551 = _2522;
          _2552 = _2523;
          _2553 = _2524;
        }
        __defer_2462_2549 = true;
      }
    } else {
      _2550 = _2463;  // [sem: expr_sat]
      _2551 = _2522;
      _2552 = _2523;
      _2553 = _2524;
      __defer_2462_2549 = true;
    }
    if (__defer_2462_2549) {
      if (!_2432) {
        _2555 = _2551;
        _2556 = _2552;
        _2557 = _2553;
        _2558 = _2550;
        __defer_2462_2554 = true;
      } else {
        _2562 = _2551;
        _2563 = _2552;
        _2564 = _2553;
        _2565 = _2550;
        _2566 = 0.0f;  // [sem: expr_sat]
      }
    }
    if (__defer_2462_2554) {
      _2562 = _2555;
      _2563 = _2556;
      _2564 = _2557;
      _2565 = _2558;
      _2566 = saturate(_2405 + 0.0625f);  // [sem: expr_sat]
    }
    _2573 = (_2565 * (_1663 - _2562)) + _2562;
    _2574 = (_2565 * (_1664 - _2563)) + _2563;
    _2575 = (_2565 * (_1665 - _2564)) + _2564;
    __3__38__0__1__g_diffuseResultUAV[int2(_100, _102)] = float4((half)(half(_2573)), (half)(half(_2574)), (half)(half(_2575)), (half)(half(_2566)));
    _2583 = float(_1759);
    _2584 = float(_1760);
    _2585 = float(_1761);
    if ((_1650 & -5) == 51) {
      _2592 = saturate(((_2584 + _2583) + _2585) * 1.2f);  // [sem: expr_sat]
    } else {
      _2592 = 1.0f;  // [sem: expr_sat]
    }
    _2593 = float(_1757);
    _2599 = (0.7f / min(max(max(max(_2583, _2584), _2585), 0.01f), 0.7f)) * _2592;
    _2609 = (((_2599 * _2583) + -0.04f) * _2593) + 0.04f;
    _2610 = (((_2599 * _2584) + -0.04f) * _2593) + 0.04f;
    _2611 = (((_2599 * _2585) + -0.04f) * _2593) + 0.04f;
    _2612 = select(_1728, 1.0f, ((((float(_1674.y) * _932) + (float(_1667.y) * _931)) + (float(_1683.y) * _933)) + (float(_1692.y) * _934)));
    if (!_1728) {
      _2617 = saturate(1.0f - _1699);  // [sem: expr_sat]
    } else {
      _2617 = 1.0f;  // [sem: expr_sat]
    }
    _2623 = or((_1650 == 98), or((_1650 == 108), (_1764 == 96)));
    if (!_2623) {
      bool __branch_chain_2624;
      if ((uint)((int)(_1650) + (int)(-105)) < (uint)2) {
        _2631 = _186;
        __branch_chain_2624 = true;
      } else {
        if (!((uint)((int)(_1650) + (int)(-11)) < (uint)9)) {
          _2631 = false;
          __branch_chain_2624 = true;
        } else {
          _2674 = 0.0h;
          _2675 = _1650;
          _2676 = 0.0f;
          _2677 = 0.0f;
          _2678 = 0.0f;
          __branch_chain_2624 = false;
        }
      }
      if (__branch_chain_2624) {
        _2633 = or((_1650 == 107), _2631);
        _2636 = select(_2633, 0.0f, _1757);
        if (or(_2633, (!_1722))) {
          bool __defer_2637_2656 = false;
          if (!(_1650 == 33)) {
            if (_1650 == 53) {
              if (!((((int)((uint)((_1102 * 255.0f) + 0.5f))) & 224) == 0)) {
                __defer_2637_2656 = true;
              } else {
                _2674 = _2636;
                _2675 = 51;
                _2676 = 0.0f;
                _2677 = 0.0f;
                _2678 = 0.0f;
              }
            } else {
              if (_1650 == 54) {
                _2674 = _2636;
                _2675 = select(((((int)((uint)((_1102 * 255.0f) + 0.5f))) & 127) == 0), 51, 54);
                _2676 = 0.0f;
                _2677 = 0.0f;
                _2678 = 0.0f;
              } else {
                _2674 = _2636;
                _2675 = _1650;
                _2676 = 0.0f;
                _2677 = 0.0f;
                _2678 = 0.0f;
              }
            }
          } else {
            __defer_2637_2656 = true;
          }
          if (__defer_2637_2656) {
            _2659 = (uint)((_1102 * 255.0f) + 0.5f);
            _2661 = ((uint)((uint)(_2659)) >> 5) & 7;
            if (!(_2661 == 0)) {
              _2668 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_2661) + (int)(1)))];
              _2669 = _2668.x;
              _2670 = _2668.y;
              _2674 = _2636;
              _2675 = _1650;
              _2676 = min((1.0f - _2670), _2669);
              _2677 = (((float)((uint)((uint)(_2659 & 31)))) * 0.032258064f);
              _2678 = _2669;
            } else {
              _2674 = _2636;
              _2675 = _1650;
              _2676 = 0.0f;
              _2677 = 0.0f;
              _2678 = 0.0f;
            }
          }
        } else {
          _2674 = 0.0h;
          _2675 = 65;
          _2676 = 0.0f;
          _2677 = 0.0f;
          _2678 = 0.0f;
        }
      }
    } else {
      _2674 = 0.0h;
      _2675 = _1650;
      _2676 = 0.0f;
      _2677 = 0.0f;
      _2678 = 0.0f;
    }
    _2679 = float(_1758);
    _2680 = max(0.1f, _2679);
    _2684 = (_1075 * _1075) + (_1073 * _1073);
    _2687 = sqrt(_2684 + (_1074 * _1074)) * 2.0f;
    [branch]
    if (_1758 < 0.099975586h) {
      _2696 = ((__3__36__0__0__g_specularRayHitDistance.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_110, _111), 0.0f)).x);
    } else {
      _2696 = min(1000.0f, _2687);
    }
    _2699 = _nearFarProj.x;
    _2700 = _2699 / (_2696 + _122);
    _2702 = _projToPrevProj[0].x;
    _2703 = _projToPrevProj[1].x;
    _2704 = _projToPrevProj[3].x;
    _2706 = _projToPrevProj[0].y;
    _2707 = _projToPrevProj[1].y;
    _2708 = _projToPrevProj[3].y;
    _2710 = _projToPrevProj[0].z;
    _2711 = _projToPrevProj[1].z;
    _2712 = _projToPrevProj[3].z;
    _2714 = _projToPrevProj[0].w;
    _2715 = _projToPrevProj[1].w;
    _2716 = _projToPrevProj[3].w;
    _2718 = mad(_2706, _1036, (_2702 * _1034));
    _2722 = mad(_2707, _1036, (_2703 * _1034));
    _2726 = mad(_2708, _1036, (_2704 * _1034));
    _2728 = mad(_2712, _2700, _2726) + _2716;
    _2736 = mad(_2712, _113.x, _2726) + _2716;
    _2737 = (mad(_2710, _113.x, _2718) + _2714) / _2736;
    _2738 = (mad(_2711, _113.x, _2722) + _2715) / _2736;
    _2739 = _2737 - _1034;
    _2740 = _2738 - _1036;
    _2741 = ((mad(_2710, _2700, _2718) + _2714) / _2728) - _2737;
    _2742 = ((mad(_2711, _2700, _2722) + _2715) / _2728) - _2738;
    _2749 = _renderParams.y;
    _2751 = _2675 & -2;
    _2754 = (_2675 == 29);
    _2756 = select(or(_2754, or((_2751 == 24), (_2749 > 0.0f))), 1.0f, _2612);
    _2757 = _2756 * ((((_995.x * _932) + (_988.x * _931)) + (_1005.x * _933)) + (_1015.x * _934));
    _2758 = _2756 * ((((_995.y * _932) + (_988.y * _931)) + (_1005.y * _933)) + (_1015.y * _934));
    _2759 = _2756 * ((((_995.z * _932) + (_988.z * _931)) + (_1005.z * _933)) + (_1015.z * _934));
    _2760 = float(_2674);
    _2762 = _cavityParams.y;
    _2765 = min(max((_2762 + -1.0f), 0.0f), 2.0f);
    _2791 = saturate(saturate(1.0f - (((_2760 * _122) / max(0.001f, _1776)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_2765 * 0.075f)) + max(0.02f, _2679)) + (saturate(_122 * 0.025f) * 0.1f)) * min(max((_122 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_2760) * 0.75f)));
    if (_2675 == 64) {
      _2800 = ((saturate(_122 * 0.25f) * (_2791 + -0.39990234f)) + 0.39990234f);
    } else {
      _2800 = _2791;
    }
    _2802 = (_2765 * 16.0f) + 16.0f;
    _2808 = select((_2765 > 1.0f), 0.0f, saturate((1.0f / _2802) * (_122 - _2802)));
    if (_2675 == 105) {
      _2819 = 1.0f;
      _2823 = select((_2675 == 65), 0.0f, _2819);
    } else {
      if (!((uint)(_2675 & 24) > (uint)23)) {
        _2819 = select((_2675 == 107), 1.0f, ((_2808 + _2800) - (_2808 * _2800)));
        _2823 = select((_2675 == 65), 0.0f, _2819);
      } else {
        _2823 = 0.0f;
      }
    }
    _2825 = _lightingParams.y;
    _2829 = saturate(_122 * 0.0625f);  // [sem: expr_sat]
    _2833 = saturate(1.0f - (select((_2825 == 0.0f), 0.0f, _2823) * _2829)) * saturate(sqrt((_2742 * _2742) + (_2741 * _2741)));
    bool __defer_2822_2844 = false;
    if ((uint)_2675 > (uint)50) {
      if ((uint)_2675 < (uint)68) {
        if (or((_2675 == 52), (_2751 == 66))) {
          __defer_2822_2844 = true;
        } else {
          _2847 = _2680;
        }
      } else {
        _2847 = _2680;
      }
    } else {
      if (_2751 == 66) {
        __defer_2822_2844 = true;
      } else {
        _2847 = _2680;
      }
    }
    if (__defer_2822_2844) {
      _2847 = max(0.9f, _2680);
    }
    _2848 = _2847 * _2847;
    _2849 = _2848 * _2848;
    _2862 = (((_2849 * _2276) - _2276) * _2276) + 1.0f;
    _2863 = (((_2849 * _2300) - _2300) * _2300) + 1.0f;
    _2864 = (((_2849 * _2252) - _2252) * _2252) + 1.0f;
    _2865 = (((_2849 * _2228) - _2228) * _2228) + 1.0f;
    _2882 = select(_2754, 1.0f, saturate((_2849 / (_2862 * _2862)) * _2276));
    _2883 = select(_2754, 1.0f, saturate((_2849 / (_2863 * _2863)) * _2300));
    _2884 = select(_2754, 1.0f, saturate((_2849 / (_2864 * _2864)) * _2252));
    _2885 = select(_2754, 1.0f, saturate((_2849 / (_2865 * _2865)) * _2228));
    _2905 = (((((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_2380, _2373, 0))).x) * saturate(_2330)) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1873, _2373, 0))).x) * saturate(_2328))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_2380, _1874, 0))).x) * saturate(_2332))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1873, _1874, 0))).x) * saturate(_2334));
    _2921 = exp2(log2(saturate(max(((1.0f - _2680) * 0.75f), (1.0f - _1776)))) * 0.1f);
    _2923 = (_2680 * _2680) + 1.001f;
    _2939 = select(_2754, 1.0f, saturate((_2423 * _2423) * exp2(((((_2833 * 40.0f) * ((_2921 + _2923) / (_2923 - _2921))) + 1.0f) * 0.5f) * log2(saturate(_2680 * 1.5f)))));
    if (or(((uint)((int)((uint)((uint)(_2675)) + (uint)(-12))) < (uint)9), or((_2198 != 0), (_2675 == 40)))) {
      _2953 = ((saturate(_122 * 0.005f) * (_2939 + -1.0f)) + 1.0f);
      _2954 = false;
      _2955 = max(0.25f, _2905);
    } else {
      _2953 = _2939;
      _2954 = true;
      _2955 = _2905;
    }
    _2956 = _1848 - _2739;
    _2957 = _1849 - _2740;
    _2959 = ((uint)((int)((uint)((uint)(_2675)) + (uint)(-51))) < (uint)17);
    if (or(_2959, and(_1798, _2954))) {
      _2972 = (31.0f - (saturate(sqrt((_2957 * _2957) + (_2956 * _2956)) * 200.0f) * 24.0f));
    } else {
      _2972 = 63.0f;
    }
    _2977 = (_2680 * 3.0f) * saturate(1.0f - (_2833 * 20.0f));
    if (_2959) {
      _2981 = max(3.0f, _2977);
    } else {
      _2981 = _2977;
    }
    _2991 = _renderParams.z;
    if (_2991 > 0.0f) {
      _2998 = saturate((_2833 * 200.0f) + 0.125f);  // [sem: expr_sat]
    } else {
      _2998 = 0.0f;  // [sem: expr_sat]
    }
    _2999 = max(max(saturate(_2372), min(0.25f, saturate(max(0.0f, (1.0f / (max(_2981, ((_2955 * _2953) * _2972)) + 1.0f)))))), _2998);
    _3000 = _2675 & 24;
    _3001 = (_3000 == 24);
    [branch]
    if (_3001) {
      _3008 = _bufferSizeAndInvSize.x;
      _3009 = _bufferSizeAndInvSize.y;
      _3012 = (_3008 * ((_2739 * 0.5f) + _110)) + -0.5f;
      _3013 = (_3009 * (_111 - (_2740 * 0.5f))) + -0.5f;
      _3016 = (int)(floor(_3012));
      _3017 = (int)(floor(_3013));
      _3018 = (float)((int)(_3016));
      _3019 = (float)((int)(_3017));
      _3020 = _3012 - _3018;
      _3021 = _3013 - _3019;
      _3022 = 1.0f - _3020;
      _3023 = 1.0f - _3021;
      _3024 = _3023 * _3022;
      _3025 = _3023 * _3020;
      _3026 = _3022 * _3021;
      _3027 = _3021 * _3020;
      [branch]
      if (_2754) {
        _3030 = _bufferSizeAndInvSize.w;
        _3033 = _bufferSizeAndInvSize.z;
        _3049 = __3__36__0__0__g_stencilPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(((_3018 + 0.5f) * _3033), ((_3019 + 0.5f) * _3030)));
        _3056 = mad(_3049.w, 16777216, mad(_3049.z, 65536, mad(_3049.y, 256, _3049.x)));
        _3085 = saturate(((float)((bool)(and(((uint)(_3056 & 24) > (uint)23), ((_3056 & 127) != 24))))) * saturate((_2882 * _2194) * _3026));
        _3086 = saturate(((float)((bool)(and(((uint)(_3056 & 6144) > (uint)5888), ((_3056 & 32512) != 6144))))) * saturate((_2883 * _2195) * _3027));
        _3087 = saturate(((float)((bool)(and(((uint)(_3056 & 1572864) > (uint)1507328), ((_3056 & 8323072) != 1572864))))) * saturate((_2884 * _2196) * _3025));
        _3088 = saturate(((float)((bool)(and(((uint)(_3056 & 402653184) > (uint)385875968), ((_3056 & 2130706432) != 402653184))))) * saturate((_2885 * _2197) * _3024));
        _3112 = max(saturate(min(max(((_1763 / ((_642 * 0.005f) + 1.0f)) + (_2833 * 500.0f)), 0.03125f), 0.5f) + _2999), saturate(1.0f - dot(float4(_3085, _3086, _3087, _3088), float4(1.0f, 1.0f, 1.0f, 1.0f))));
        _3113 = _3016;
        _3114 = _3017;
        _3115 = _3085;  // [sem: expr_sat]
        _3116 = _3086;  // [sem: expr_sat]
        _3117 = _3087;  // [sem: expr_sat]
        _3118 = _3088;  // [sem: expr_sat]
      } else {
        _3112 = (saturate((sqrt((_2740 * _2740) + (_2739 * _2739)) * 50.0f) + 0.125f) * 0.875f);
        _3113 = _3016;
        _3114 = _3017;
        _3115 = _3026;  // [sem: expr_sat]
        _3116 = _3027;  // [sem: expr_sat]
        _3117 = _3025;  // [sem: expr_sat]
        _3118 = _3024;  // [sem: expr_sat]
      }
    } else {
      _3112 = _2999;
      _3113 = _1873;
      _3114 = _1874;
      _3115 = saturate(_2882 * _2328);  // [sem: expr_sat]
      _3116 = saturate(_2883 * _2330);  // [sem: expr_sat]
      _3117 = saturate(_2884 * _2332);  // [sem: expr_sat]
      _3118 = saturate(_2885 * _2334);  // [sem: expr_sat]
    }
    _3119 = (uint)((uint)(_3114)) + (uint)(1);
    _3121 = __3__36__0__0__g_specularResultPrev.Load(int3(_3113, _3119, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3134 = ((float)((bool)(!(_3001 ^ ((half)(_3121.w) < 0.0h))))) * _3115;
    _3140 = (uint)((uint)(_3113)) + (uint)(1);
    _3141 = __3__36__0__0__g_specularResultPrev.Load(int3(_3140, _3119, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3154 = ((float)((bool)(!(_3001 ^ ((half)(_3141.w) < 0.0h))))) * _3116;
    _3164 = __3__36__0__0__g_specularResultPrev.Load(int3(_3140, _3114, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3177 = ((float)((bool)(!(_3001 ^ ((half)(_3164.w) < 0.0h))))) * _3117;
    _3187 = __3__36__0__0__g_specularResultPrev.Load(int3(_3113, _3114, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3200 = ((float)((bool)(!(_3001 ^ ((half)(_3187.w) < 0.0h))))) * _3118;
    _3218 = -0.0f - min(0.0f, (-0.0f - ((((_3134 * float(_3121.x)) + (_3154 * float(_3141.x))) + (_3177 * float(_3164.x))) + (_3200 * float(_3187.x)))));
    _3219 = -0.0f - min(0.0f, (-0.0f - ((((_3134 * float(_3121.y)) + (_3154 * float(_3141.y))) + (_3177 * float(_3164.y))) + (_3200 * float(_3187.y)))));
    _3220 = -0.0f - min(0.0f, (-0.0f - ((((_3134 * float(_3121.z)) + (_3154 * float(_3141.z))) + (_3177 * float(_3164.z))) + (_3200 * float(_3187.z)))));
    _3229 = max(_3112, select(_2959, 0.0f, (saturate(max(0.0f, saturate(((1.0f - _2612) - _2617) * 2.0f))) * 0.25f)));
    if (_2749 == 0.0f) {
      if (and((_2675 != 52), and((_3000 != 24), (_2751 != 66)))) {
        _3238 = dot(float3(_3218, _3219, _3220), float3(0.212671f, 0.71516f, 0.072169f));
        _3239 = dot(float3(_2757, _2758, _2759), float3(0.212671f, 0.71516f, 0.072169f));
        _3241 = 1.0f / max(1e-06f, _3239);
        _3248 = ((min(_3238, _2436.z) / max(1e-09f, _3238)) * _2441) + saturate(1.0f - _2441);
        _3280 = max(max(max(_3229, ((_2441 * 0.5f) * saturate((((_2679 * 1000.0f) * _2833) * ((float(1.0h / ((half)(8.0h - ((half)(_1758 * 7.0h))))) * _2436.z) - _3238)) / max(1e-06f, _2436.z)))), (saturate(((_3238 - _3239) * _2833) * _3241) * 0.875f)), (saturate((_3238 - (_3239 * 4.0f)) * _3241) * 0.25f));
        _3281 = (_3248 * _3218);
        _3282 = (_3248 * _3219);
        _3283 = (_3248 * _3220);
      } else {
        _3280 = _3229;
        _3281 = _3218;
        _3282 = _3219;
        _3283 = _3220;
      }
    } else {
      _3280 = _3229;
      _3281 = _3218;
      _3282 = _3219;
      _3283 = _3220;
    }
    _3286 = _temporalReprojectionParams.w;
    _3288 = _environmentLightingHistory[1].w;
    _3295 = dot(float4(_3134, _3154, _3177, _3200), float4(1.0f, 1.0f, 1.0f, 1.0f));
    _3299 = (1.0f / max(((_2829 * 0.000999f) + 1e-06f), _3295)) * (1.0f - saturate(max(min(0.875f, _3280), (_3288 + _3286))));
    _3300 = _3299 * _2506;
    _3307 = saturate(1.0f - (_3299 * _3295));  // [sem: expr_sat]
    _3315 = (_3307 * max(0.001f, _2617)) - (_3299 * min(0.0f, (-0.0f - ((((_3134 * abs(float(_3121.w))) + (_3154 * abs(float(_3141.w)))) + (_3177 * abs(float(_3164.w)))) + (_3200 * abs(float(_3187.w)))))));
    _3325 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3300 * _3281) + (_3307 * _2757)))));
    _3326 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3300 * _3282) + (_3307 * _2758)))));
    _3327 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3300 * _3283) + (_3307 * _2759)))));
    __3__38__0__1__g_specularResultUAV[int2(_100, _102)] = float4((half)(half(_3325)), (half)(half(_3326)), (half)(half(_3327)), (half)(half(select(_3001, (-0.0f - _3315), _3315))));
    __3__38__0__1__g_specularSampleCountUAV[int2(_100, _102)] = saturate((_2955 * 0.984375f) + 0.015625f);
    _3339 = select(_3001, 0.0f, _3315);
    _3344 = float(half(lerp(_3339, 1.0f, _2679)));
    _3345 = (_2751 == 64);
    _3347 = ((int)(uint)(_187)) ^ 1;
    if ((((int)(uint)(_3345)) & _3347) == 0) {
      _3364 = saturate(exp2((_3344 * _3344) * (_122 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3354 = _cavityParams.z;
      _3364 = select((_3354 > 0.0f), select(_187, 0.0f, _1101), 1.0f);  // [sem: expr_sat]
    }
    _3366 = _cavityParams.x;
    _3367 = (_3366 == 0.0f);
    _3368 = select(_3367, 1.0f, _3364);
    _3369 = float(_205);
    _3370 = float(_206);
    _3371 = float(_207);
    if (_3345) {
      _3377 = (_3368 * _2609);
      _3378 = (_3368 * _2610);
      _3379 = (_3368 * _2611);
    } else {
      _3377 = _2609;
      _3378 = _2610;
      _3379 = _2611;
    }
    _3381 = _2583 * 0.875f;
    _3382 = _2584 * 0.875f;
    _3383 = _2585 * 0.875f;
    bool __defer_3376_3497 = false;
    if (!(_2675 == 37)) {
      _3385 = (_2675 == 54);
      _3386 = select(_3385, _3381, _3377);
      _3387 = select(_3385, _3382, _3378);
      _3388 = select(_3385, _3383, _3379);
      if (or((_2675 == 52), (_2751 == 66))) {
        _3403 = __3__36__0__0__g_hairBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, (1.0f - saturate(abs(dot(float3(_1647, _1648, _1649), float3(_1078, _1079, _1080)))))), (1.0f - max(0.75f, (_3344 * 2.0f)))), 0.0f);
        _3409 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1776), (1.0f - _3344)), 0.0f);
        _3416 = ((_3409.x - _3403.x) * _1645) + _3403.x;
        _3417 = ((_3409.y - _3403.y) * _1645) + _3403.y;
        _3419 = (_3416 * 0.01f) + _3417;
        _3586 = _3416;
        _3587 = _3417;
        _3588 = _3419;
        _3589 = _3419;
        _3590 = _3419;
      } else {
        if ((uint)((int)((uint)((uint)(_2675)) + (uint)(-97))) < (uint)2) {
          if (!(abs(_3370) > 0.99f)) {
            _3427 = -0.0f - _3371;
            _3429 = rsqrt(dot(float3(_3427, 0.0f, _3369), float3(_3427, 0.0f, _3369)));  // [sem: invLength]
            _3433 = (_3429 * _3427);
            _3434 = (_3429 * _3369);
          } else {
            _3433 = 1.0f;
            _3434 = 0.0f;
          }
          _3436 = -0.0f - (_3370 * _3434);
          _3439 = (_3434 * _3369) - (_3433 * _3371);
          _3440 = _3433 * _3370;
          _3442 = rsqrt(dot(float3(_3436, _3439, _3440), float3(_3436, _3439, _3440)));  // [sem: invLength]
          _3447 = _viewPos.x;
          _3448 = _viewPos.y;
          _3449 = _viewPos.z;
          _3450 = _3447 + _1073;
          _3451 = _3448 + _1074;
          _3452 = _3449 + _1075;
          _3457 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_3433, 0.0f, _3434), float3(_3450, _3451, _3452)), dot(float3((_3442 * _3436), (_3439 * _3442), (_3442 * _3440)), float3(_3450, _3451, _3452))), 0.0f);
          _3461 = _3457.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3462 = _3457.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3463 = _3457.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3465 = rsqrt(dot(float3(_3461, _3462, _3463), float3(_3461, _3462, _3463)));  // [sem: invLength]
          _3469 = (_3461 * _3465) + _732;
          _3470 = (_3462 * _3465) + _733;
          _3471 = (_3463 * _3465) + _734;
          _3473 = rsqrt(dot(float3(_3469, _3470, _3471), float3(_3469, _3470, _3471)));  // [sem: invLength]
          _3486 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1776), (1.0f - _3344)), 0.0f);
          _3493 = _3486.y + (exp2(log2(saturate(dot(float3(_1768, _1769, _1770), float3((_3469 * _3473), (_3470 * _3473), (_3471 * _3473))))) * 32.0f) * 2.5f);
          _3586 = _3486.x;
          _3587 = _3486.y;
          _3588 = (_3493 + (_3486.x * _3386));
          _3589 = (_3493 + (_3486.x * _3387));
          _3590 = (_3493 + (_3486.x * _3388));
        } else {
          _3498 = _3386;
          _3499 = _3387;
          _3500 = _3388;
          __defer_3376_3497 = true;
        }
      }
    } else {
      _3498 = _3381;
      _3499 = _3382;
      _3500 = _3383;
      __defer_3376_3497 = true;
    }
    if (__defer_3376_3497) {
      bool __defer_3497_3568 = false;
      if (_3345) {
        if (_2675 == 65) {
          _3569 = _3498;
          _3570 = _3499;
          _3571 = _3500;
          __defer_3497_3568 = true;
        } else {
          _3506 = min(0.99f, _1776);
          _3511 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3506, saturate(1.0f - (_3344 * 1.33f))), 0.0f);
          _3516 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3506, saturate(1.0f - (_3344 * 0.47998047f))), 0.0f);
          _3520 = (_3516.x + _3511.x) * 0.5f;
          _3522 = (_3516.y + _3511.y) * 0.5f;
          _3586 = _3520;
          _3587 = _3522;
          _3588 = ((_3520 * _3498) + _3522);
          _3589 = ((_3520 * _3499) + _3522);
          _3590 = ((_3520 * _3500) + _3522);
        }
      } else {
        if (or((_2675 == 33), (_2675 == 53))) {
          _3539 = max(dot(float3(_2583, _2584, _2585), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _3543 = sqrt(_2583) - _3539;
          _3544 = sqrt(_2584) - _3539;
          _3545 = sqrt(_2585) - _3539;
          _3552 = saturate(1.0f - (pow(_1776, 4.0f)));  // [sem: expr_sat]
          _3569 = ((((_3543 * _2676) + _3539) + (_3552 * (_3543 * (_2678 - _2676)))) * _2677);
          _3570 = ((((_3544 * _2676) + _3539) + ((_3544 * (_2678 - _2676)) * _3552)) * _2677);
          _3571 = ((((_3545 * _2676) + _3539) + ((_3545 * (_2678 - _2676)) * _3552)) * _2677);
        } else {
          _3569 = _3498;
          _3570 = _3499;
          _3571 = _3500;
        }
        __defer_3497_3568 = true;
      }
      if (__defer_3497_3568) {
        _3576 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1776), (1.0f - _3344)), 0.0f);
        _3586 = _3576.x;
        _3587 = _3576.y;
        _3588 = ((_3576.x * _3569) + _3576.y);
        _3589 = ((_3576.x * _3570) + _3576.y);
        _3590 = ((_3576.x * _3571) + _3576.y);
      }
    }
    _3593 = select(or(_3345, _3001), 1.0f, _3368) * _2505;
    _3600 = _2573 * _2505;
    _3601 = _2574 * _2505;
    _3602 = _2575 * _2505;
    bool __defer_3585_3860 = false;
    if (or(_1996, _1728)) {
      _3861 = _1757;
      _3862 = _1758;
      _3863 = _1759;
      _3864 = _1760;
      _3865 = _1761;
      _3866 = _3339;
      __defer_3585_3860 = true;
    } else {
      if (!or((_1650 == 6), or((_1764 == 106), or(((uint)((int)(_1650) + (int)(-27)) < (uint)2), or((_1650 == 105), (_1650 == 26)))))) {
        if (!(_1650 == 7)) {
          _3623 = exp2(log2(_3339) * (saturate(_122 * 0.03125f) + 1.0f));
          _3625 = _viewPos.x;
          _3626 = _viewPos.y;
          _3627 = _viewPos.z;
          _3633 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_110, _111), 0.0f);
          bool __branch_chain_3617;
          if (or((_1650 == 15), or((_1764 == 12), ((_1650 & -4) == 16)))) {
            _3652 = false;
            _3653 = true;
            __branch_chain_3617 = true;
          } else {
            if (!((uint)_1650 > (uint)10)) {
              _3652 = true;
              _3653 = false;
              __branch_chain_3617 = true;
            } else {
              if ((uint)_1650 < (uint)20) {
                _3652 = false;
                _3653 = false;
                __branch_chain_3617 = true;
              } else {
                if (!(_1650 == 97)) {
                  _3652 = (_1650 != 107);
                  _3653 = false;
                  __branch_chain_3617 = true;
                } else {
                  _3850 = _2593;
                  _3851 = _2679;
                  _3852 = _2583;
                  _3853 = _2584;
                  _3854 = _2585;
                  __branch_chain_3617 = false;
                }
              }
            }
          }
          if (__branch_chain_3617) {
            if (_3633.w < 1.0f) {
              _3657 = _weatherCheckFlag;
              if ((_3657 & 5) == 5) {
                if (_3633.y < 1.0f) {
                  _3663 = (_1650 == 36);
                  if (!_3663) {
                    _3666 = _climateTextureSize.x;
                    _3667 = _climateTextureSize.y;
                    _3673 = _climateTextureOnePixelMeter.x;
                    _3674 = _climateTextureOnePixelMeter.y;
                    _3685 = __3__36__0__0__g_climateSandTex.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_3666) >> 1))) + ((_3625 + _1073) / _3673)) / ((float)((int)(_3666)))), (1.0f - ((((float)((int)((int)(_3667) >> 1))) + ((_3627 + _1075) / _3674)) / ((float)((int)(_3667)))))), 0.0f);
                    _3691 = _3685.x;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3692 = _3685.y;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3693 = _3685.z;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3694 = _3685.w;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  } else {
                    _3691 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3692 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3693 = 0.1f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3694 = 0.5f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  }
                  _3696 = _paramGlobalSand.x;
                  _3698 = _paramGlobalSand.y;
                  _3701 = 1.0f - saturate(((_3626 + _1074) - _3696) / _3698);
                  if (!(_3701 <= 0.0f)) {
                    _3704 = saturate(_3623);  // [sem: _3623_sat]
                    _3717 = ((_3692 * 0.33951f) + (_3691 * 0.61312f)) + (_3693 * 0.04737f);
                    _3718 = ((_3692 * 0.91636f) + (_3691 * 0.0702f)) + (_3693 * 0.01345f);
                    _3719 = ((_3692 * 0.10958f) + (_3691 * 0.02062f)) + (_3693 * 0.8698f);
                    _3724 = select(_3653, 1.0f, ((float)((bool)(saturate(dot(float3(_732, _733, _734), float3(0.0f, 1.0f, 0.0f))) > 0.5f))));
                    _3726 = _enableSandAO;
                    bool __defer_3703_3759 = false;
                    if (_3726 == 1) {
                      _3729 = 1.0f - _3633.x;  // [sem: _3__36__0__0__g_puddleMask_sampleLod_derived]
                      if (_3663) {
                        _3760 = ((((_3729 * 10.0f) * _3694) * _3701) * _3704);
                        __defer_3703_3759 = true;
                      } else {
                        _3740 = saturate(_3694 + -0.5f);  // [sem: expr_sat]
                        _3763 = _3717;
                        _3764 = _3718;
                        _3765 = _3719;
                        _3766 = ((((_3740 * 2.0f) * max((_3724 * _3633.x), min((_3704 * ((_3633.x * 7.0f) + 3.0f)), (_3740 * 40.0f)))) + (((_3729 * 10.0f) * _3704) * saturate((0.5f - _3694) * 2.0f))) * _3701);
                      }
                    } else {
                      _3758 = ((_3701 * _3694) * _3633.x) * _3724;
                      if (_3663) {
                        _3760 = _3758;
                        __defer_3703_3759 = true;
                      } else {
                        _3763 = _3717;
                        _3764 = _3718;
                        _3765 = _3719;
                        _3766 = _3758;  // [sem: _3760_sat]
                      }
                    }
                    if (__defer_3703_3759) {
                      _3763 = _3717;
                      _3764 = _3718;
                      _3765 = _3719;
                      _3766 = saturate(_3760);  // [sem: _3760_sat]
                    }
                  } else {
                    _3763 = 0.0f;
                    _3764 = 0.0f;
                    _3765 = 0.0f;
                    _3766 = 0.0f;  // [sem: _3760_sat]
                  }
                  _3770 = ((1.0f - _3633.w) * (1.0f - _3633.y)) * _3766;
                  _3771 = (_3770 > 0.0001f);
                  if (_3771) {
                    if (_3653) {
                      _3774 = saturate(_3770);  // [sem: _3770_sat]
                      _3801 = (((sqrt(_3763 * _2583) - _2583) * _3774) + _2583);
                      _3802 = (((sqrt(_3764 * _2584) - _2584) * _3774) + _2584);
                      _3803 = (((sqrt(_3765 * _2585) - _2585) * _3774) + _2585);
                    } else {
                      _3801 = ((_3770 * (_3763 - _2583)) + _2583);
                      _3802 = ((_3770 * (_3764 - _2584)) + _2584);
                      _3803 = ((_3770 * (_3765 - _2585)) + _2585);
                    }
                  } else {
                    _3801 = _2583;
                    _3802 = _2584;
                    _3803 = _2585;
                  }
                  if (and(_3663, _3771)) {
                    if (_3653) {
                      _3818 = (((sqrt(_2679 * 0.25f) - _2679) * saturate(_3770)) + _2679);
                      _3819 = _3801;
                      _3820 = _3802;
                      _3821 = _3803;
                    } else {
                      _3818 = ((_3770 * (0.25f - _2679)) + _2679);
                      _3819 = _3801;
                      _3820 = _3802;
                      _3821 = _3803;
                    }
                  } else {
                    _3818 = _2679;
                    _3819 = _3801;
                    _3820 = _3802;
                    _3821 = _3803;
                  }
                } else {
                  _3818 = _2679;
                  _3819 = _2583;
                  _3820 = _2584;
                  _3821 = _2585;
                }
                _3822 = saturate(_3819);  // [sem: _3819_sat]
                _3823 = saturate(_3820);  // [sem: _3820_sat]
                _3824 = saturate(_3821);  // [sem: _3821_sat]
                _3829 = (_3818 * (1.0f - _3623)) + _3623;
                _3832 = ((_3818 - _3829) * _3633.y) + _3829;
                _3839 = (((_3623 * _3623) * _3633.z) * ((float)((bool)(_3652)))) * saturate(dot(float3(_732, _733, _734), float3(0.0f, 1.0f, 0.0f)));
                _3840 = _3839 * -0.5f;
                _3850 = (_2593 - (_3623 * _2593));
                _3851 = (_3832 - (_3839 * _3832));
                _3852 = ((_3840 * _3822) + _3822);
                _3853 = ((_3840 * _3823) + _3823);
                _3854 = ((_3840 * _3824) + _3824);
              } else {
                _3850 = _2593;
                _3851 = _2679;
                _3852 = _2583;
                _3853 = _2584;
                _3854 = _2585;
              }
            } else {
              _3850 = _2593;
              _3851 = _2679;
              _3852 = _2583;
              _3853 = _2584;
              _3854 = _2585;
            }
          }
          _3861 = (half)(half(_3850));
          _3862 = (half)(half(_3851));
          _3863 = (half)(half(_3852));
          _3864 = (half)(half(_3853));
          _3865 = (half)(half(_3854));
          _3866 = _3623;
        } else {
          _3861 = _1757;
          _3862 = _1758;
          _3863 = _1759;
          _3864 = _1760;
          _3865 = _1761;
          _3866 = _3339;
        }
        __defer_3585_3860 = true;
      } else {
        _3872 = _3339;
        _3873 = _1759;
        _3874 = _1760;
        _3875 = _1761;
        _3876 = _1758;
        _3877 = _1757;
        _3878 = _3600;
        _3879 = _3601;
        _3880 = _3602;
        _3881 = 0.0f;
        _3882 = 0.0f;
        _3883 = 0.0f;
      }
    }
    if (__defer_3585_3860) {
      if (_1767) {
        _3872 = _3866;
        _3873 = _3863;
        _3874 = _3864;
        _3875 = _3865;
        _3876 = _3862;
        _3877 = _3861;
        _3878 = 0.0f;
        _3879 = 0.0f;
        _3880 = 0.0f;
        _3881 = (_3600 * _1654);
        _3882 = (_3601 * _1655);
        _3883 = (_3602 * _1656);
      } else {
        _3872 = _3866;
        _3873 = _3863;
        _3874 = _3864;
        _3875 = _3865;
        _3876 = _3862;
        _3877 = _3861;
        _3878 = _3600;
        _3879 = _3601;
        _3880 = _3602;
        _3881 = 0.0f;
        _3882 = 0.0f;
        _3883 = 0.0f;
      }
    }
    _3885 = __3__36__0__0__g_sceneShadowColor.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    _3890 = float(_3885.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3891 = float(_3885.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3892 = float(_3885.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    [branch]
    if (_1728) {
      _3896 = __3__36__0__0__g_sceneNormal.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      _3912 = min(1.0f, ((((float)((uint)((uint)(_3896.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3913 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3896.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3914 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3896.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3916 = rsqrt(dot(float3(_3912, _3913, _3914), float3(_3912, _3913, _3914)));  // [sem: invLength]
      _3924 = (half)(half(_3916 * _3912));
      _3925 = (half)(half(_3916 * _3913));
      _3926 = (half)(half(_3916 * _3914));
    } else {
      _3924 = _522;
      _3925 = _523;
      _3926 = _524;
    }
    _3928 = _sunDirection.y;
    _3929 = (_3928 > 0.0f);
    bool __branch_chain_3923;
    if (_3929) {
      __branch_chain_3923 = true;
    } else {
      _3932 = _moonDirection.y;
      if (_3928 > _3932) {
        __branch_chain_3923 = true;
      } else {
        __branch_chain_3923 = false;
      }
    }
    if (__branch_chain_3923) {
      _3935 = _sunDirection.x;
      _3936 = _sunDirection.z;
      _3941 = _3935;
      _3942 = _3928;
      _3943 = _3936;
    } else {
      _3938 = _moonDirection.x;
      _3939 = _moonDirection.z;
      _3941 = _3938;
      _3942 = _3932;
      _3943 = _3939;
    }
    bool __defer_3940_3948 = false;
    if (_3929) {
      __defer_3940_3948 = true;
    } else {
      _3946 = _moonDirection.y;
      if (_3928 > _3946) {
        __defer_3940_3948 = true;
      } else {
        _3984 = _precomputedAmbient7.w;
        _3986 = _underwaterLightExtinction;
        if (!(_3986 == 0.0f)) {
          _3990 = _atmosphereSeaBaseline;
          _3992 = _viewPos.y;
          _3993 = _underwaterExtinctionStartDepth;
          _3996 = _underwaterExtinctionEndDepth;
          _4001 = saturate(((_3990 - _3993) - _3992) / (_3996 - _3993));  // [sem: expr_sat]
        } else {
          _4001 = 0.0f;  // [sem: expr_sat]
        }
        _4003 = _underwatertExtinctionScale.x;
        _4008 = _exposure0.x;
        _4010 = _inverseExposureBoostMax;
        _4016 = _moonDirection.x;
        _4017 = _moonDirection.z;
        _4018 = _sunDirection.x;
        _4019 = _sunDirection.z;
        _4025 = ((exp2(((-0.0f - ((_3986 * _4001) * _4003)) / min(_4010, max(1.0f, _4008))) * 1.442695f) * _3984) * (0.5f - (dot(float3(_4018, _3928, _4019), float3(_4016, _3946, _4017)) * 0.5f)));
      }
    }
    if (__defer_3940_3948) {
      _3950 = _precomputedAmbient7.y;
      _3952 = _underwaterLightExtinction;
      if (!(_3952 == 0.0f)) {
        _3956 = _atmosphereSeaBaseline;
        _3958 = _viewPos.y;
        _3959 = _underwaterExtinctionStartDepth;
        _3962 = _underwaterExtinctionEndDepth;
        _3967 = saturate(((_3956 - _3959) - _3958) / (_3962 - _3959));  // [sem: expr_sat]
      } else {
        _3967 = 0.0f;  // [sem: expr_sat]
      }
      _3969 = _underwatertExtinctionScale.x;
      _3974 = _exposure0.x;
      _3976 = _inverseExposureBoostMax;
      _4025 = (exp2(((-0.0f - ((_3952 * _3967) * _3969)) / min(_3976, max(1.0f, _3974))) * 1.442695f) * _3950);
    }
    _4027 = _earthRadius;
    _4029 = _viewPos.x;
    _4030 = _viewPos.y;
    _4031 = _viewPos.z;
    _4032 = _4029 + _1073;
    _4033 = _4030 + _1074;
    _4034 = _4033 + _4027;
    _4035 = _4031 + _1075;
    _4041 = sqrt(((_4032 * _4032) + (_4034 * _4034)) + (_4035 * _4035));
    _4046 = dot(float3((_4032 / _4041), (_4034 / _4041), (_4035 / _4041)), float3(_3941, _3942, _3943));
    _4048 = _atmosphereThickness;
    _4052 = min(max(((_4041 - _4027) / _4048), 16.0f), (_4048 + -16.0f));
    _4060 = max(_4052, 0.0f);
    _4067 = (-0.0f - sqrt((_4060 + (_4027 * 2.0f)) * _4060)) / (_4060 + _4027);
    if (_4046 > _4067) {
      _4090 = ((exp2(log2(saturate((_4046 - _4067) / (1.0f - _4067))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _4090 = ((exp2(log2(saturate((_4067 - _4046) / (_4067 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    _4095 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_4052 + -16.0f) / (_4048 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _4090), 0.0f);
    _4099 = _rayleighScatteringColor;
    _4112 = _mieAerosolDensity;
    _4113 = _mieAerosolAbsorption;
    _4117 = ((_4095.y * 2e-05f) * _4112) * (_4113 + 1.0f);
    _4119 = _ozoneRatio;
    _4135 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_4099)) >> 16) & 255)))) * 1.9607843e-07f) + (_4119 * 2.0556001e-06f)) * _4095.x) + _4117) * -1.442695f);
    _4136 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_4099)) >> 8) & 255)))) * 1.9607843e-07f) + (_4119 * 4.9788005e-06f)) * _4095.x) + _4117) * -1.442695f);
    _4137 = exp2(((((_4119 * 2.1360002e-07f) + (((float)((uint)((uint)(_4099 & 255)))) * 1.9607843e-07f)) * _4095.x) + _4117) * -1.442695f);
    _4153 = sqrt(_2684);
    _4155 = _cloudAltitude;
    _4161 = (_4155 - (max(((_4153 * _4153) + -400000.0f), 0.0f) * 1e-06f)) - _4030;
    _4169 = _cloudThickness;
    _4173 = (_4169 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_3942 > 0.0f))) - (int)((int)(uint)((int)(_3942 < 0.0f)))))) * 0.5f))) + _4161;
    if (_1074 < _4161) {
      _4176 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3941, _3942, _3943));
      _4182 = select((abs(_4176) < 1e-08f), 1e+08f, ((_4173 - dot(float3(0.0f, 1.0f, 0.0f), float3(_1073, _1074, _1075))) / _4176));
      _4188 = ((_4182 * _3941) + _1073);
      _4189 = _4173;
      _4190 = ((_4182 * _3943) + _1075);
    } else {
      _4188 = _1073;
      _4189 = _1074;
      _4190 = _1075;
    }
    _4201 = _cloudScatteringCoefficient;
    _4202 = _distanceScale;
    _4210 = saturate(abs(_3942) * 4.0f);  // [sem: expr_sat]
    _4212 = (_4210 * _4210) * exp2(((_4202 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_4188 * 5e-05f) + 0.5f), ((_4189 - _4161) / _4169), ((_4190 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_4201 / _4202));
    _4219 = ((1.0f - _4212) * saturate(((_1074 - _4169) - _4161) * 0.1f)) + _4212;
    _4220 = _4219 * (((_4136 * 0.33951f) + (_4135 * 0.61312f)) + (_4137 * 0.04737f));
    _4221 = _4219 * (((_4136 * 0.91636f) + (_4135 * 0.0702f)) + (_4137 * 0.01345f));
    _4222 = _4219 * (((_4136 * 0.10958f) + (_4135 * 0.02062f)) + (_4137 * 0.8698f));
    _4239 = _lightingParams.x;
    _4241 = _renderParams2.w;
    _4242 = float(_3873);
    _4243 = float(_3874);
    _4244 = float(_3875);
    if (!_2623) {
      _4250 = and(_186, ((uint)((int)(_1650) + (int)(-105)) < (uint)2));
    } else {
      _4250 = true;
    }
    _4252 = float(max(0.010002136h, _3876));
    _4253 = float(_3877);
    _4256 = (_1650 == 107);
    _4259 = or(_1722, or(((uint)((int)(_1650) + (int)(-11)) < (uint)9), or(_4256, _4250)));
    if (or((_1764 == 26), or((_1650 == 105), (_1650 == 28)))) {
      _4270 = true;
      _4272 = _4270;
      _4273 = _4256;
    } else {
      _4267 = (_1650 == 106);
      if (!(_1650 == 19)) {
        _4270 = _4267;
        _4272 = _4270;
        _4273 = _4256;
      } else {
        _4272 = _4267;
        _4273 = true;
      }
    }
    _4280 = float(_3924);
    _4281 = float(_3925);
    _4282 = float(_3926);
    _4284 = __3__36__0__0__g_sceneDecalMask.Load(int3(_100, _102, 0));  // [sem: _3__36__0__0__g_sceneDecalMask_load]
    if (_1650 == 97) {
      _4296 = (((float)((uint16_t)((int16_t)((uint16_t)((int16_t)(_4284.x)) >> 2)))) * 0.015873017f);
      _4297 = ((int)((uint)((uint)((int)(min16uint)((int)((int)(_4284.x) & 2)))) >> 1) + (int)(97));
      _4298 = 0.0f;
      _4299 = 0.0f;
      _4300 = 0.0f;
      _4301 = 0.0f;
    } else {
      _4296 = select(_4259, _4253, 0.0f);
      _4297 = _1650;
      _4298 = _1148;
      _4299 = _1149;
      _4300 = _1150;
      _4301 = _1151;
    }
    _4304 = (_4297 == 40);
    _4308 = float(saturate(_206));
    _4309 = _4308 * _4308;
    _4310 = _4309 * _4309;
    _4311 = _4310 * _4310;
    _4313 = _bufferSizeAndInvSize.z;
    _4314 = _bufferSizeAndInvSize.w;
    _4322 = ((_4311 * _4311) * select(or(or(_2427, or(_4272, _4273)), _4304), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_4313 * _105), (_4314 * _106)), 0.0f))).y);
    _4327 = _4280 - (_4322 * _4280);
    _4328 = (_4322 * (1.0f - _4281)) + _4281;
    _4329 = _4282 - (_4322 * _4282);
    _4331 = rsqrt(dot(float3(_4327, _4328, _4329), float3(_4327, _4328, _4329)));  // [sem: invLength]
    _4332 = _4327 * _4331;
    _4333 = _4328 * _4331;
    _4334 = _4329 * _4331;
    _4335 = (_4297 == 37);
    if (!_4335) {
      _4339 = select(or(_4259, (_4297 == 54)), 0.0f, _4253);
      if ((_4297 & -5) == 51) {
        _4348 = _4339;
        _4349 = saturate(((_4243 + _4242) + _4244) * 1.2f);  // [sem: expr_sat]
      } else {
        _4348 = _4339;
        _4349 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _4348 = 0.0f;
      _4349 = 1.0f;  // [sem: expr_sat]
    }
    _4355 = (0.7f / min(max(max(max(_4242, _4243), _4244), 0.01f), 0.7f)) * _4349;
    _4365 = (((_4355 * _4242) + -0.04f) * _4348) + 0.04f;
    _4366 = (((_4355 * _4243) + -0.04f) * _4348) + 0.04f;
    _4367 = (((_4355 * _4244) + -0.04f) * _4348) + 0.04f;
    _4368 = float(_3876);
    _4369 = _4297 & -2;
    _4370 = (_4369 == 64);
    _4373 = ((((int)(uint)(_4370)) & _3347) == 0);
    if (_4373) {
      _4386 = saturate(exp2((_4368 * _4368) * (_122 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _4376 = _cavityParams.z;
      _4386 = select((_4376 > 0.0f), select(_187, 0.0f, _1101), 1.0f);  // [sem: expr_sat]
    }
    _4387 = select(_3367, 1.0f, _4386);
    if (_4370) {
      _4393 = (_4387 * _4365);
      _4394 = (_4387 * _4366);
      _4395 = (_4387 * _4367);
    } else {
      _4393 = _4365;
      _4394 = _4366;
      _4395 = _4367;
    }
    _4396 = _4252 * _4252;
    _4397 = _4396 * _4396;
    _4399 = ((uint)((int)(_4297) + (int)(-97)) < (uint)2);
    _4401 = select(_4399, 0.5f, (_4252 * 0.60009766f));
    _4402 = _4401 * _4401;
    _4403 = _4402 * _4402;
    _4404 = (_4297 == 108);
    bool __defer_4392_4420 = false;
    if (!or((_4297 == 98), or(_4404, (_4369 == 96)))) {
      if ((uint)((int)(_4297) + (int)(-105)) < (uint)2) {
        _4421 = _186;
        __defer_4392_4420 = true;
      } else {
        if ((uint)_4297 > (uint)11) {
          if (!or(((uint)_4297 < (uint)21), (_4297 == 107))) {
            _4421 = false;
            __defer_4392_4420 = true;
          } else {
            _4424 = false;
            _4425 = true;
          }
        } else {
          if (!(_4297 == 6)) {
            _4421 = false;
            __defer_4392_4420 = true;
          } else {
            _4424 = false;
            _4425 = true;
          }
        }
      }
    } else {
      _4421 = true;
      __defer_4392_4420 = true;
    }
    if (__defer_4392_4420) {
      _4424 = _4421;
      _4425 = (_4297 == 7);
    }
    _4430 = exp2(log2(float(_3885.w)) * 2.2f) * 1000.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    bool __branch_chain_4423;
    if (_3929) {
      __branch_chain_4423 = true;
    } else {
      _4433 = _moonDirection.y;
      if (_3928 > _4433) {
        __branch_chain_4423 = true;
      } else {
        __branch_chain_4423 = false;
      }
    }
    if (__branch_chain_4423) {
      _4436 = _sunDirection.x;
      _4437 = _sunDirection.z;
      _4442 = _4436;
      _4443 = _3928;
      _4444 = _4437;
    } else {
      _4439 = _moonDirection.x;
      _4440 = _moonDirection.z;
      _4442 = _4439;
      _4443 = _4433;
      _4444 = _4440;
    }
    _4445 = _4239 * _4025;
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The game converts the direct beam's transmittance to working space a second time
    //              here: _4220/_4221/_4222 are already the working-space result of that same matrix
    //              applied to the exp2 transmittance triple, scaled by the cloud blend. The matrix
    //              has unit row sums, so applying it twice preserves luminance and only desaturates,
    //              most visibly at low sun where the beam is strongly tinted. On uses the single
    //              conversion so low-sun light keeps the colour of the sky it arrives through.
    _4446 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4220 * _4445) : ((((_4220 * 0.61312f) + (_4221 * 0.33951f)) + (_4222 * 0.04737f)) * _4445);
    _4447 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4221 * _4445) : ((((_4220 * 0.0702f) + (_4221 * 0.91636f)) + (_4222 * 0.01345f)) * _4445);
    _4448 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4222 * _4445) : ((((_4220 * 0.02062f) + (_4221 * 0.10958f)) + (_4222 * 0.8698f)) * _4445);
    // RenoDX: <<< [Patch: DirectLightMatrixFix]
    _4449 = _4442 - _1078;
    _4450 = _4443 - _1079;
    _4451 = _4444 - _1080;
    _4453 = rsqrt(dot(float3(_4449, _4450, _4451), float3(_4449, _4450, _4451)));  // [sem: invLength]
    _4454 = _4453 * _4449;
    _4455 = _4453 * _4450;
    _4456 = _4453 * _4451;
    _4457 = dot(float3(float(select(_1722, _205, _3924)), float(select(_1722, _206, _3925)), float(select(_1722, _207, _3926))), float3(_4442, _4443, _4444));
    _4458 = dot(float3(_4332, _4333, _4334), float3(_4442, _4443, _4444));
    _4460 = saturate(dot(float3(_4332, _4333, _4334), float3(_1768, _1769, _1770)));  // [sem: expr_sat]
    _4462 = saturate(dot(float3(_4332, _4333, _4334), float3(_4454, _4455, _4456)));  // [sem: expr_sat]
    _4463 = dot(float3(_1768, _1769, _1770), float3(_4454, _4455, _4456));
    _4465 = saturate(dot(float3(_4442, _4443, _4444), float3(_4454, _4455, _4456)));  // [sem: expr_sat]
    _4466 = (_4369 == 66);
    _4467 = (_4297 == 52);
    _4468 = or(_4467, _4466);
    bool __defer_4441_4792 = false;
    if (_4468) {
      _4470 = max(0.05f, _4252);
      _4472 = _bevelParams.y;
      if (_4467) {
        _4476 = _globalLightParams.z;
        _4480 = _globalLightParams.w;
        _4485 = (((asfloat(_4476) * _4252) + _4472) + (asfloat(_4480) * float(_277)));
      } else {
        _4485 = _4472;
      }
      _4499 = _2687 + 1.0f;
      _4503 = (_1645 * 7.0f) + 1.0f;
      _4508 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((((dot(float3(_1073, _1074, _1075), float3(((_1649 * _3370) - (_1648 * _3371)), ((_1647 * _3371) - (_1649 * _3369)), ((_1648 * _3369) - (_1647 * _3370)))) * 2.0f) / _4499) * _4503), (((dot(float3(_1073, _1074, _1075), float3(_1647, _1648, _1649)) * 0.5f) / _4499) * _4503)), 0.0f);
      _4515 = saturate((_4252 * 2.0f) + (_1645 * 0.5f));  // [sem: expr_sat]
      _4516 = _4508.x * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4517 = _4508.y * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4518 = _4508.z * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4529 = dot(float3(_1647, _1648, _1649), float3(_4442, _4443, _4444));
      _4530 = dot(float3(_1647, _1648, _1649), float3(_1768, _1769, _1770));
      _4536 = cos(abs(asin(_4530) - asin(_4529)) * 0.5f);
      _4540 = _4442 - (_4529 * _1647);
      _4541 = _4443 - (_4529 * _1648);
      _4542 = _4444 - (_4529 * _1649);
      _4546 = _1768 - (_4530 * _1647);
      _4547 = _1769 - (_4530 * _1648);
      _4548 = _1770 - (_4530 * _1649);
      _4555 = rsqrt((dot(float3(_4546, _4547, _4548), float3(_4546, _4547, _4548)) * dot(float3(_4540, _4541, _4542), float3(_4540, _4541, _4542))) + 0.0001f) * dot(float3(_4540, _4541, _4542), float3(_4546, _4547, _4548));
      _4559 = sqrt(saturate((_4555 * 0.5f) + 0.5f));
      _4564 = _debugNormal.x;
      _4566 = _debugNormal.y;
      _4568 = _4470 * _4470;
      _4570 = _globalLightParams.y;
      _4575 = _variableRateShadingParams.z;
      _4577 = saturate(_4575 * _4568);  // [sem: expr_sat]
      _4578 = _variableRateShadingParams.w;
      _4580 = saturate(_4578 * _4568);  // [sem: expr_sat]
      _4581 = _4470 * 0.4f;
      _4582 = log2(_4242);
      _4583 = log2(_4243);
      _4584 = log2(_4244);
      _4588 = _4530 + _4529;
      _4589 = _4588 - (_4564 * _4485);
      _4590 = _4559 * 1.4142135f;
      _4591 = saturate(asfloat(_4570) * _4568) * _4590;
      _4593 = (_4589 * _4589) * -0.5f;
      _4599 = exp2((_4593 / (_4591 * _4591)) * 1.442695f) / (_4591 * 2.5066283f);
      _4605 = 1.0f - sqrt(saturate((dot(float3(_1768, _1769, _1770), float3(_4442, _4443, _4444)) * 0.5f) + 0.5f));
      _4606 = _4605 * _4605;
      _4612 = (_4559 * 0.25f) * (((_4606 * _4606) * (_4605 * 0.9534794f)) + 0.046520565f);
      if (_4297 == 66) {
        _4615 = (_4581 * _4581) * _4590;
        _4627 = (((exp2((_4593 / (_4615 * _4615)) * 1.442695f) / (_4615 * 2.5066283f)) + _4599) * _4612);
      } else {
        _4627 = (_4612 * _4599);
      }
      _4631 = _4588 - _4485;
      _4640 = 1.0f / ((1.19f / _4536) + (_4536 * 0.36f));
      _4645 = ((_4640 * (0.6f - (_4555 * 0.8f))) + 1.0f) * _4559;
      _4651 = 1.0f - (sqrt(saturate(1.0f - (_4645 * _4645))) * _4536);
      _4652 = _4651 * _4651;
      _4656 = 0.9534794f - ((_4652 * _4652) * (_4651 * 0.9534794f));
      _4657 = _4640 * _4645;
      _4662 = (sqrt(1.0f - (_4657 * _4657)) * 0.5f) / _4536;
      _4674 = ((_4656 * _4656) * (exp2((((_4631 * _4631) * -0.5f) / (_4577 * _4577)) * 1.442695f) / (_4577 * 2.5066283f))) * exp2(-5.741926f - (_4555 * 5.265837f));
      _4678 = _4588 - (_4566 * _4485);
      _4688 = 1.0f - (_4536 * 0.5f);
      _4689 = _4688 * _4688;
      _4693 = (_4689 * _4689) * (0.9534794f - (_4536 * 0.4767397f));
      _4695 = 0.9534794f - _4693;
      _4696 = 0.8f / _4536;
      _4712 = (((_4695 * _4695) * (_4693 + 0.046520565f)) * (exp2((((_4678 * _4678) * -0.5f) / (_4580 * _4580)) * 1.442695f) / (_4580 * 2.5066283f))) * exp2((_4555 * 24.525816f) + -24.208424f);
      _4719 = saturate(_4458);  // [sem: _4458_sat]
      _4729 = -0.0f - _4719;
      _4740 = saturate((_4458 + 1.0f) * 0.25f);  // [sem: expr_sat]
      _4745 = max(0.001f, dot(float3(_4242, _4243, _4244), float3(0.3f, 0.59f, 0.11f)));
      _4764 = ((((1.0f - abs(_4458)) - _4740) * 0.33f) + _4740) * 0.07957747f;
      _4766 = (exp2(log2(_4242 / _4745) * (1.0f - _3890)) * _4764) * sqrt(_4242);
      _4768 = (exp2(log2(_4243 / _4745) * (1.0f - _3891)) * _4764) * sqrt(_4243);
      _4770 = (exp2(log2(_4244 / _4745) * (1.0f - _3892)) * _4764) * sqrt(_4244);
      _4777 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4712 * exp2(log2(exp2(_4582)) * _4696)) + (_4674 * exp2(_4662 * _4582))) * _4729)))));
      _4778 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4712 * exp2(log2(exp2(_4583)) * _4696)) + (_4674 * exp2(_4662 * _4583))) * _4729)))));
      _4779 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4712 * exp2(log2(exp2(_4584)) * _4696)) + (_4674 * exp2(_4662 * _4584))) * _4729)))));
      _4789 = -0.0f - min(0.0f, ((_3890 * 0.31830987f) * min(0.0f, (-0.0f - ((_4627 * (lerp(_4516, 1.0f, _4515))) * _4719)))));
      _4790 = -0.0f - min(0.0f, ((_3891 * 0.31830987f) * min(0.0f, (-0.0f - ((_4627 * (lerp(_4517, 1.0f, _4515))) * _4719)))));
      _4791 = -0.0f - min(0.0f, ((_3892 * 0.31830987f) * min(0.0f, (-0.0f - ((_4627 * (lerp(_4518, 1.0f, _4515))) * _4719)))));
      if (!_4466) {
        _4793 = _4777;
        _4794 = _4778;
        _4795 = _4779;
        _4796 = _4789;
        _4797 = _4790;
        _4798 = _4791;
        _4799 = _4766;
        _4800 = _4768;
        _4801 = _4770;
        __defer_4441_4792 = true;
      } else {
        _5257 = _4463;
        _5258 = _4462;
        _5259 = _4777;
        _5260 = _4778;
        _5261 = _4779;
        _5262 = _4789;
        _5263 = _4790;
        _5264 = _4791;
        _5265 = _4766;
        _5266 = _4768;
        _5267 = _4770;
      }
    } else {
      _4793 = 0.0f;
      _4794 = 0.0f;
      _4795 = 0.0f;
      _4796 = 0.0f;
      _4797 = 0.0f;
      _4798 = 0.0f;
      _4799 = 0.0f;
      _4800 = 0.0f;
      _4801 = 0.0f;
      __defer_4441_4792 = true;
    }
    if (__defer_4441_4792) {
      if (!_4467) {
        _4803 = (_4297 == 33);
        _4804 = (_4297 == 53);
        _4805 = or(_4803, _4804);
        bool __defer_4802_4972 = false;
        if (_4805) {
          _4812 = _effectiveMetallicForVelvet;
          _4820 = (saturate(_4457) * 0.31830987f) * (((saturate(1.0f - _4812) + -1.0f) * _4301) + 1.0f);
          _4826 = max(dot(float3(_4242, _4243, _4244), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _4827 = sqrt(_4242);
          _4828 = sqrt(_4243);
          _4829 = sqrt(_4244);
          _4830 = _4827 - _4826;
          _4831 = _4828 - _4826;
          _4832 = _4829 - _4826;
          _4839 = saturate(1.0f - (pow(_4460, 4.0f)));  // [sem: expr_sat]
          _4852 = (((_4831 * _4298) + _4826) + ((_4831 * (_4301 - _4298)) * _4839)) * _4299;
          _4855 = saturate(1.0f - saturate(_4463));  // [sem: expr_sat]
          _4856 = _4855 * _4855;
          _4858 = (_4856 * _4856) * _4855;
          _4861 = _4858 * saturate(_4852 * 50.0f);
          _4862 = 1.0f - _4858;
          _4863 = _4862 * _4299;
          _4867 = (_4863 * (((_4830 * _4298) + _4826) + (_4839 * (_4830 * (_4301 - _4298))))) + _4861;
          _4868 = (_4862 * _4852) + _4861;
          _4869 = (_4863 * (((_4832 * _4298) + _4826) + ((_4832 * (_4301 - _4298)) * _4839))) + _4861;
          _4870 = min(_4462, 0.9999f);
          _4871 = _4870 * _4870;
          _4872 = 1.0f - _4871;
          _4884 = (((exp2(((-0.0f - _4871) / (_4872 * _4397)) * 1.442695f) * 4.0f) / (_4872 * _4872)) + 1.0f) / ((_4397 * 12.566371f) + 3.1415927f);
          _4888 = ((_4460 + _4458) - (_4460 * _4458)) * 4.0f;
          _4892 = (_4867 * _4884) / _4888;
          _4893 = (_4868 * _4884) / _4888;
          _4894 = (_4869 * _4884) / _4888;
          _4895 = 1.0f - _4396;
          _4907 = (((_4462 * _4397) - _4462) * _4462) + 1.0f;
          _4911 = (_4397 / ((_4907 * _4907) * 3.1415927f)) * (0.5f / ((((_4460 * _4895) + _4396) * _4457) + (_4460 * ((_4457 * _4895) + _4396))));
          _4927 = saturate(_4458);  // [sem: _4458_sat]
          _4932 = (_4300 * 1.5f) + 2.5f;
          _4933 = _4932 * _4932;
          _4943 = (max(0.0f, (0.3f - _4457)) * 0.25f) * ((exp2(_4933 * -0.48089835f) * 3.0f) + exp2(_4933 * -1.442695f));
          _4968 = (((1.0f - _4301) * 0.4774648f) * saturate(_4300)) * saturate((pow(_4462, 4.0f)) * exp2(log2(saturate(1.0f - abs(_4457))) * 3.0f));
          _4973 = (_4968 * _4827);
          _4974 = (_4968 * _4828);
          _4975 = (_4968 * _4829);
          _4976 = ((((max((_4911 * _4867), 0.0f) - _4892) * _4298) + _4892) * _4927);
          _4977 = ((((max((_4911 * _4868), 0.0f) - _4893) * _4298) + _4893) * _4927);
          _4978 = ((((max((_4911 * _4869), 0.0f) - _4894) * _4298) + _4894) * _4927);
          _4979 = (((_4827 * _3890) * _4943) + _4820);
          _4980 = (((_4828 * _3891) * _4943) + _4820);
          _4981 = (((_4829 * _3892) * _4943) + _4820);
          __defer_4802_4972 = true;
        } else {
          if (or((_4457 > 0.0f), (_4458 > 0.0f))) {
            _4973 = 0.0f;
            _4974 = 0.0f;
            _4975 = 0.0f;
            _4976 = 0.0f;
            _4977 = 0.0f;
            _4978 = 0.0f;
            _4979 = 0.0f;
            _4980 = 0.0f;
            _4981 = 0.0f;
            __defer_4802_4972 = true;
          } else {
            _5257 = _4463;
            _5258 = _4462;
            _5259 = _4793;
            _5260 = _4794;
            _5261 = _4795;
            _5262 = _4796;
            _5263 = _4797;
            _5264 = _4798;
            _5265 = _4799;
            _5266 = _4800;
            _5267 = _4801;
          }
        }
        if (__defer_4802_4972) {
          if (!_4803) {
            bool __defer_4982_5144 = false;
            if (_4804) {
              _5145 = _4796;
              _5146 = _4797;
              _5147 = _4798;
              _5148 = _4799;
              _5149 = _4800;
              _5150 = _4801;
              __defer_4982_5144 = true;
            } else {
              _4984 = saturate(_4457);  // [sem: _4457_sat]
              _4985 = 1.0f - _4397;
              _4986 = 1.0f - _4465;
              _4987 = _4986 * _4986;
              _4990 = ((_4987 * _4987) * _4986) + _4465;
              _4991 = 1.0f - _4984;
              _4992 = _4991 * _4991;
              _4997 = 1.0f - _4460;
              _4998 = _4997 * _4997;
              _5025 = (_4984 * 0.31830987f) * ((((_4465 * ((((_4985 * 34.5f) + -59.0f) * _4985) + 24.5f)) * exp2(-0.0f - (max(((_4985 * 73.2f) + -21.2f), 8.9f) * sqrt(_4462)))) + _4990) + ((((1.0f - ((_4992 * _4992) * (_4991 * 0.75f))) * (1.0f - ((_4998 * _4998) * (_4997 * 0.75f)))) - _4990) * saturate((_4985 * 2.2f) + -0.5f)));
              _5028 = saturate(1.0f - saturate(_4463));  // [sem: expr_sat]
              _5029 = _5028 * _5028;
              _5031 = (_5029 * _5029) * _5028;
              _5034 = _5031 * saturate(_4394 * 50.0f);
              _5035 = 1.0f - _5031;
              _5039 = (_5035 * _4393) + _5034;
              _5040 = (_5035 * _4394) + _5034;
              _5041 = (_5035 * _4395) + _5034;
              if (!(_4297 == 29)) {
                _5043 = saturate(_4458);  // [sem: _4458_sat]
                _5044 = 1.0f - _4396;
                _5056 = (((_4462 * _4397) - _4462) * _4462) + 1.0f;
                _5060 = (_4397 / ((_5056 * _5056) * 3.1415927f)) * (0.5f / ((((_4460 * _5044) + _4396) * _4458) + (_4460 * ((_4458 * _5044) + _4396))));
                _5071 = (max((_5060 * _5039), 0.0f) * _5043);
                _5072 = (max((_5060 * _5040), 0.0f) * _5043);
                _5073 = (max((_5060 * _5041), 0.0f) * _5043);
              } else {
                _5071 = 0.0f;
                _5072 = 0.0f;
                _5073 = 0.0f;
              }
              bool __defer_5070_5116 = false;
              bool __defer_5070_5111 = false;
              if (_4370) {
                if (_4297 == 65) {
                  _5117 = _5071;
                  _5118 = _5072;
                  _5119 = _5073;
                  __defer_5070_5116 = true;
                } else {
                  _5081 = 1.0f - _4402;
                  _5093 = (((_4462 * _4403) - _4462) * _4462) + 1.0f;
                  _5097 = (_4403 / ((_5093 * _5093) * 3.1415927f)) * (0.5f / ((((_4460 * _5081) + _4402) * _4458) + (_4460 * ((_4458 * _5081) + _4402))));
                  _5104 = saturate(_4458) * 0.39990234f;
                  _5112 = ((max((_5097 * _5039), 0.0f) * _5104) + (_5071 * 0.60009766f));
                  _5113 = ((max((_5097 * _5040), 0.0f) * _5104) + (_5072 * 0.60009766f));
                  _5114 = ((max((_5097 * _5041), 0.0f) * _5104) + (_5073 * 0.60009766f));
                  __defer_5070_5111 = true;
                }
              } else {
                _5112 = _5071;
                _5113 = _5072;
                _5114 = _5073;
                __defer_5070_5111 = true;
              }
              if (__defer_5070_5111) {
                if (_4297 == 65) {
                  _5117 = _5112;
                  _5118 = _5113;
                  _5119 = _5114;
                  __defer_5070_5116 = true;
                } else {
                  _5145 = _5112;
                  _5146 = _5113;
                  _5147 = _5114;
                  _5148 = _5025;
                  _5149 = _5025;
                  _5150 = _5025;
                  __defer_4982_5144 = true;
                }
              }
              if (__defer_5070_5116) {
                _5121 = _exposure2.x;
                _5122 = max(1e-06f, _5121);
                _5131 = ((_4984 * 50.265484f) * (pow(_4460, 16.0f))) / (((_5122 * _5122) * 1e+06f) + 1.0f);
                _5218 = ((((_5131 * _4242) - _5025) * _4296) + _5025);
                _5219 = ((((_5131 * _4243) - _5025) * _4296) + _5025);
                _5220 = ((((_5131 * _4244) - _5025) * _4296) + _5025);
                _5221 = _4463;
                _5222 = _4462;
                _5223 = _5117;
                _5224 = _5118;
                _5225 = _5119;
              }
            }
            if (__defer_4982_5144) {
              if (or(_4335, (_4297 == 54))) {
                _5155 = dot(float3(_1768, _1769, _1770), float3(_4332, _4333, _4334)) * 2.0f;
                _5159 = _1768 - (_5155 * _4332);
                _5160 = _1769 - (_5155 * _4333);
                _5161 = _1770 - (_5155 * _4334);
                _5162 = _4442 - _5159;
                _5163 = _4443 - _5160;
                _5164 = _4444 - _5161;
                _5166 = rsqrt(dot(float3(_5162, _5163, _5164), float3(_5162, _5163, _5164)));  // [sem: invLength]
                _5167 = _5162 * _5166;
                _5168 = _5163 * _5166;
                _5169 = _5164 * _5166;
                _5170 = -0.0f - _5159;
                _5171 = -0.0f - _5160;
                _5172 = -0.0f - _5161;
                _5174 = saturate(dot(float3(_4332, _4333, _4334), float3(_5170, _5171, _5172)));  // [sem: expr_sat]
                _5176 = saturate(dot(float3(_4332, _4333, _4334), float3(_5167, _5168, _5169)));  // [sem: expr_sat]
                _5178 = saturate(_4458);  // [sem: _4458_sat]
                _5189 = 1.0f - ((_5176 * _5176) * 0.9f);
                _5192 = (0.03183099f / (_5189 * _5189)) * (0.5f / ((((_5174 * 0.9f) + 0.1f) * _4458) + (_5174 * ((_4458 * 0.9f) + 0.1f))));
                _5218 = _5148;
                _5219 = _5149;
                _5220 = _5150;
                _5221 = dot(float3(_5170, _5171, _5172), float3(_5167, _5168, _5169));
                _5222 = _5176;
                _5223 = (((float(half(max((_5192 * _4242), 0.0f) * _5178)) - _5145) * 0.875f) + _5145);
                _5224 = (((float(half(max((_5192 * _4243), 0.0f) * _5178)) - _5146) * 0.875f) + _5146);
                _5225 = (((float(half(max((_5192 * _4244), 0.0f) * _5178)) - _5147) * 0.875f) + _5147);
              } else {
                _5218 = _5148;
                _5219 = _5149;
                _5220 = _5150;
                _5221 = _4463;
                _5222 = _4462;
                _5223 = _5145;
                _5224 = _5146;
                _5225 = _5147;
              }
            }
          } else {
            _5218 = _4799;
            _5219 = _4800;
            _5220 = _4801;
            _5221 = _4463;
            _5222 = _4462;
            _5223 = _4796;
            _5224 = _4797;
            _5225 = _4798;
          }
          _5247 = select(_4805, _4976, _5223) * _3890;
          _5248 = select(_4805, _4977, _5224) * _3891;
          _5249 = select(_4805, _4978, _5225) * _3892;
          _5257 = _5221;
          _5258 = _5222;
          _5259 = select(_4805, 0.0f, _4793);
          _5260 = select(_4805, 0.0f, _4794);
          _5261 = select(_4805, 0.0f, _4795);
          _5262 = select(_4805, (_5247 + _4973), _5247);
          _5263 = select(_4805, (_5248 + _4974), _5248);
          _5264 = select(_4805, (_5249 + _4975), _5249);
          _5265 = (select(_4805, _4979, (-0.0f - min(-0.0f, (-0.0f - _5218)))) * _3890);
          _5266 = (select(_4805, _4980, (-0.0f - min(-0.0f, (-0.0f - _5219)))) * _3891);
          _5267 = (select(_4805, _4981, (-0.0f - min(-0.0f, (-0.0f - _5220)))) * _3892);
        }
      } else {
        _5257 = _4463;
        _5258 = _4462;
        _5259 = _4793;
        _5260 = _4794;
        _5261 = _4795;
        _5262 = _4796;
        _5263 = _4797;
        _5264 = _4798;
        _5265 = _4799;
        _5266 = _4800;
        _5267 = _4801;
      }
    }
    if (_4425) {
      _5271 = max(0.0f, (0.3f - _4457)) * 0.23190688f;
      _5279 = ((_5271 * _3890) + _5265);
      _5280 = ((_5271 * _3891) + _5266);
      _5281 = ((_5271 * _3892) + _5267);
    } else {
      _5279 = _5265;
      _5280 = _5266;
      _5281 = _5267;
    }
    if (_4304) {
      _5285 = max(0.0f, (0.3f - _4457)) * 0.23190688f;
      _5293 = ((_5285 * _3890) + _5279);
      _5294 = ((_5285 * _3891) + _5280);
      _5295 = ((_5285 * _3892) + _5281);
    } else {
      _5293 = _5279;
      _5294 = _5280;
      _5295 = _5281;
    }
    _5297 = 1.0f - (_5257 * 0.85f);
    bool __defer_5292_5653 = false;
    bool __defer_5292_5634 = false;
    if (_4370) {
      _5301 = max(4.0f, _4430);
      _5302 = _5301 * _5301;
      _5304 = exp2(_5302 * -225.4211f);
      _5309 = exp2(_5302 * -29.807749f);
      _5317 = exp2(_5302 * -7.7149463f);
      _5323 = exp2(_5302 * -2.5444357f);
      _5325 = _5323 * 0.007f;
      _5330 = exp2(_5302 * -0.72497237f);
      _5345 = saturate(dot(float3(_4442, _4443, _4444), float3((-0.0f - _3369), (-0.0f - _3370), (-0.0f - _3371))) + 0.3f) * 0.31830987f;
      _5635 = _3890;
      _5636 = _3891;
      _5637 = _3892;
      _5638 = _5259;
      _5639 = _5260;
      _5640 = _5261;
      _5641 = ((_5345 * ((((((_5309 * 0.1f) + (_5304 * 0.233f)) + (_5317 * 0.118f)) + (_5323 * 0.113f)) + (_5330 * 0.358f)) + (exp2(_5302 * -0.19469568f) * 0.078f))) + _5293);
      _5642 = ((_5345 * (((((_5309 * 0.336f) + (_5304 * 0.455f)) + (_5317 * 0.198f)) + _5325) + (_5330 * 0.004f))) + _5294);
      _5643 = ((_5345 * (((_5309 * 0.344f) + (_5304 * 0.649f)) + _5325)) + _5295);
      __defer_5292_5634 = true;
    } else {
      if (_4468) {
        _5355 = dot(float3(_4242, _4243, _4244), float3(0.212671f, 0.71516f, 0.072169f)) * _4241;
        _5358 = _5355 + (_1699 - (_5355 * _1699));
        _5360 = saturate(_122 + -7.0f);  // [sem: expr_sat]
        _5376 = (((pow(_3890, 1.2f)) - _3890) * _5360) + _3890;
        _5377 = (((pow(_3891, 1.2f)) - _3891) * _5360) + _3891;
        _5378 = (((pow(_3892, 1.2f)) - _3892) * _5360) + _3892;
        _5384 = saturate(abs(dot(float3(_4442, _4443, _4444), float3(_1647, _1648, _1649))));  // [sem: expr_sat]
        _5393 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5384, _4252, saturate(sqrt(sqrt(_4242)))), 0.0f);
        _5396 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5384, _4252, saturate(sqrt(sqrt(_4243)))), 0.0f);
        _5399 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5384, _4252, saturate(sqrt(sqrt(_4244)))), 0.0f);
        _5408 = min(0.99f, _5393.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5409 = min(0.99f, _5396.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5410 = min(0.99f, _5399.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5411 = min(0.99f, _5393.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5412 = min(0.99f, _5396.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5413 = min(0.99f, _5399.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5414 = _5408 * _5408;
        _5415 = _5409 * _5409;
        _5416 = _5410 * _5410;
        _5417 = _5411 * _5411;
        _5418 = _5412 * _5412;
        _5419 = _5413 * _5413;
        _5420 = _5417 * _5411;
        _5421 = _5418 * _5412;
        _5422 = _5419 * _5413;
        _5423 = 1.0f - _5414;
        _5424 = 1.0f - _5415;
        _5425 = 1.0f - _5416;
        _5435 = _5423 * _5423;
        _5436 = _5424 * _5424;
        _5437 = _5425 * _5425;
        _5438 = _5435 * _5423;
        _5439 = _5436 * _5424;
        _5440 = _5437 * _5425;
        _5448 = min(max(_4252, 0.18f), 0.6f);
        _5449 = _5448 * _5448;
        _5450 = _5449 * 0.25f;
        _5451 = _5449 * 4.0f;
        _5453 = (_5409 + _5408) + _5410;
        _5454 = _5408 / _5453;
        _5455 = _5409 / _5453;
        _5456 = _5410 / _5453;
        _5457 = dot(float3(_5449, _5450, _5451), float3(_5454, _5455, _5456));
        _5458 = _5457 * _5457;
        _5462 = (asin(min(max(dot(float3(_1647, _1648, _1649), float3(_1768, _1769, _1770)), -1.0f), 1.0f)) + asin(min(max(dot(float3(_1647, _1648, _1649), float3(_4442, _4443, _4444)), -1.0f), 1.0f))) * 0.5f;
        _5463 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_5454, _5455, _5456));
        _5473 = _5463 * _5463;
        _5496 = (_5412 + _5411) + _5413;
        _5500 = dot(float3(_5449, _5450, _5451), float3((_5411 / _5496), (_5412 / _5496), (_5413 / _5496)));
        _5504 = sqrt((_5500 * _5500) + (_5458 * 2.0f));
        _5522 = (_5500 * 3.0f) + (_5457 * 2.0f);
        _5529 = (((_5420 + _5411) * ((_5414 * 0.7f) + 1.0f)) * _5504) / ((_5522 * _5420) + _5411);
        _5530 = (((_5421 + _5412) * ((_5415 * 0.7f) + 1.0f)) * _5504) / ((_5522 * _5421) + _5412);
        _5531 = (((_5422 + _5413) * ((_5416 * 0.7f) + 1.0f)) * _5504) / ((_5522 * _5422) + _5413);
        _5535 = _5462 - (((_5473 * (((_5414 * 4.0f) * _5417) + (_5435 * 2.0f))) * (1.0f - ((_5417 * 2.0f) / _5435))) / _5438);
        _5542 = _5462 - (((_5473 * (((_5415 * 4.0f) * _5418) + (_5436 * 2.0f))) * (1.0f - ((_5418 * 2.0f) / _5436))) / _5439);
        _5549 = _5462 - (((_5473 * (((_5416 * 4.0f) * _5419) + (_5437 * 2.0f))) * (1.0f - ((_5419 * 2.0f) / _5437))) / _5440);
        _5557 = (1.0f - _1645) * 2.1f;
        _5578 = (_1645 * 0.31830987f) * saturate(_4457);
        _5635 = _5376;
        _5636 = _5377;
        _5637 = _5378;
        _5638 = (((_5358 * _4446) * _5376) * ((((((_5420 * _5414) / _5438) + ((_5411 * _5414) / _5423)) * _5557) * exp2((((_5535 * _5535) * -0.5f) / ((_5529 * _5529) + _5458)) * 1.442695f)) + _5259));
        _5639 = (((_5358 * _4447) * _5377) * ((((((_5421 * _5415) / _5439) + ((_5412 * _5415) / _5424)) * _5557) * exp2((((_5542 * _5542) * -0.5f) / ((_5530 * _5530) + _5458)) * 1.442695f)) + _5260));
        _5640 = (((_5358 * _4448) * _5378) * ((((((_5422 * _5416) / _5440) + ((_5413 * _5416) / _5425)) * _5557) * exp2((((_5549 * _5549) * -0.5f) / ((_5531 * _5531) + _5458)) * 1.442695f)) + _5261));
        _5641 = (_5578 * _5376);
        _5642 = (_5578 * _5377);
        _5643 = (_5578 * _5378);
        __defer_5292_5634 = true;
      } else {
        if (_4424) {
          if (_4297 == 97) {
            _5654 = ((_5262 * _4446) * _3890);
            _5655 = ((_5263 * _4447) * _3891);
            _5656 = ((_5264 * _4448) * _3892);
            _5657 = (_5293 * _4446);
            _5658 = (_5294 * _4447);
            _5659 = (_5295 * _4448);
            _5660 = _5259;
            _5661 = _5260;
            _5662 = _5261;
            _5663 = _3890;
            _5664 = _3891;
            _5665 = _3892;
            __defer_5292_5653 = true;
          } else {
            if ((uint)((int)(_4297) + (int)(-105)) < (uint)2) {
              _5795 = (_5293 * _4446);
              _5796 = (_5294 * _4447);
              _5797 = (_5295 * _4448);
              _5798 = _5259;
              _5799 = _5260;
              _5800 = _5261;
              _5801 = ((_5262 * _4446) * _3890);
              _5802 = ((_5263 * _4447) * _3891);
              _5803 = ((_5264 * _4448) * _3892);
            } else {
              if (!(_4430 >= 999.9f)) {
                _5609 = ((max(0.002f, _4430) * 0.4f) / ((_4296 * 100.0f) + 0.1f));
              } else {
                _5609 = 1000.0f;
              }
              _5610 = _5609 * _5609;
              _5620 = (((_4296 * 0.25f) * (0.022082746f / (_5297 * _5297))) * max(0.0f, (0.3f - _4457))) * ((exp2(_5610 * -0.48089835f) * 3.0f) + exp2(_5610 * -1.442695f));
              _5635 = _3890;
              _5636 = _3891;
              _5637 = _3892;
              _5638 = _5259;
              _5639 = _5260;
              _5640 = _5261;
              _5641 = (_5620 + _5293);
              _5642 = (_5620 + _5294);
              _5643 = (_5620 + _5295);
              __defer_5292_5634 = true;
            }
          }
        } else {
          _5635 = _3890;
          _5636 = _3891;
          _5637 = _3892;
          _5638 = _5259;
          _5639 = _5260;
          _5640 = _5261;
          _5641 = _5293;
          _5642 = _5294;
          _5643 = _5295;
          __defer_5292_5634 = true;
        }
      }
    }
    if (__defer_5292_5634) {
      _5644 = _5641 * _4446;
      _5645 = _5642 * _4447;
      _5646 = _5643 * _4448;
      _5648 = (_5262 * _4446) * _5635;
      _5650 = (_5263 * _4447) * _5636;
      _5652 = (_5264 * _4448) * _5637;
      if (_4399) {
        _5654 = _5648;
        _5655 = _5650;
        _5656 = _5652;
        _5657 = _5644;
        _5658 = _5645;
        _5659 = _5646;
        _5660 = _5638;
        _5661 = _5639;
        _5662 = _5640;
        _5663 = _5635;
        _5664 = _5636;
        _5665 = _5637;
        __defer_5292_5653 = true;
      } else {
        _5795 = _5644;
        _5796 = _5645;
        _5797 = _5646;
        _5798 = _5638;
        _5799 = _5639;
        _5800 = _5640;
        _5801 = _5648;
        _5802 = _5650;
        _5803 = _5652;
      }
    }
    if (__defer_5292_5653) {
      if (and((_122 < 1000.0f), (_3877 == 0.0h))) {
        if (!(abs(_3370) > 0.99f)) {
          _5673 = -0.0f - _3371;
          _5675 = rsqrt(dot(float3(_5673, 0.0f, _3369), float3(_5673, 0.0f, _3369)));  // [sem: invLength]
          _5679 = (_5675 * _5673);
          _5680 = (_5675 * _3369);
        } else {
          _5679 = 1.0f;
          _5680 = 0.0f;
        }
        _5682 = -0.0f - (_3370 * _5680);
        _5685 = (_5680 * _3369) - (_5679 * _3371);
        _5686 = _5679 * _3370;
        _5688 = rsqrt(dot(float3(_5682, _5685, _5686), float3(_5682, _5685, _5686)));  // [sem: invLength]
        _5696 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5679, 0.0f, _5680), float3(_4032, _4033, _4035)), dot(float3((_5688 * _5682), (_5685 * _5688), (_5688 * _5686)), float3(_4032, _4033, _4035))), 0.0f);
        _5700 = _5696.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5701 = _5696.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5702 = _5696.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5704 = rsqrt(dot(float3(_5700, _5701, _5702), float3(_5700, _5701, _5702)));  // [sem: invLength]
        _5708 = (_5700 * _5704) + _4332;
        _5709 = (_5701 * _5704) + _4333;
        _5710 = (_5702 * _5704) + _4334;
        _5712 = rsqrt(dot(float3(_5708, _5709, _5710), float3(_5708, _5709, _5710)));  // [sem: invLength]
        _5713 = _5708 * _5712;
        _5714 = _5709 * _5712;
        _5715 = _5710 * _5712;
        _5727 = abs(((_103 * 2.0f) * _4313) + -1.0f);
        _5728 = abs(1.0f - ((_104 * 2.0f) * _4314));
        _5731 = saturate(_5727 * _5727);  // [sem: expr_sat]
        _5732 = saturate(_5728 * _5728);  // [sem: expr_sat]
        _5746 = dot(float3((-0.0f - _5713), (-0.0f - _5714), (-0.0f - _5715)), float3(_4442, _4443, _4444));
        _5748 = saturate(dot(float3(_5713, _5714, _5715), float3(_1768, _1769, _1770)));  // [sem: expr_sat]
        _5750 = saturate(1.0f - _5257);  // [sem: expr_sat]
        _5751 = _5750 * _5750;
        _5753 = (_5751 * _5751) * _5750;
        _5769 = 1.0f - ((_5258 * _5258) * 0.9999f);
        _5776 = (max((((3.1830987e-05f / (_5769 * _5769)) * (0.5f / ((((_5748 * 0.9999f) + 0.0001f) * _5746) + (_5748 * ((_5746 * 0.9999f) + 0.0001f))))) * (lerp(_5753, 1.0f, 0.08f))), 0.0f) * saturate(_5746)) + (exp2(log2(saturate(dot(float3(_1768, _1769, _1770), float3(_5713, _5714, _5715)))) * 1024.0f) * 50.0f);
        _5781 = saturate(1.0f - (_122 * 0.001f)) * ((1.0f - ((_5732 * _5732) * (3.0f - (_5732 * 2.0f)))) * (1.0f - ((_5731 * _5731) * (3.0f - (_5731 * 2.0f)))));
        _5795 = _5657;
        _5796 = _5658;
        _5797 = _5659;
        _5798 = _5660;
        _5799 = _5661;
        _5800 = _5662;
        _5801 = ((((_5781 * _4446) * _5663) * _5776) + _5654);
        _5802 = ((((_5781 * _4447) * _5664) * _5776) + _5655);
        _5803 = ((((_5781 * _4448) * _5665) * _5776) + _5656);
      } else {
        _5795 = _5657;
        _5796 = _5658;
        _5797 = _5659;
        _5798 = _5660;
        _5799 = _5661;
        _5800 = _5662;
        _5801 = _5654;
        _5802 = _5655;
        _5803 = _5656;
      }
    }
    _5810 = _5795 + _3878;
    _5811 = _5796 + _3879;
    _5812 = _5797 + _3880;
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
          float3(_1768, _1769, _1770),
          float3(_4442, _4443, _4444),
          float3(float(select(_1722, _205, _3924)), float(select(_1722, _206, _3925)), float(select(_1722, _207, _3926))),
          _4457,
          float3(_3890, _3891, _3892),
          float3(_4446, _4447, _4448));
      _5810 += _rndx_ft.x;
      _5811 += _rndx_ft.y;
      _5812 += _rndx_ft.z;
    }
    // RenoDX: <<< [Patch: FoliageTransmission]
    _5814 = _frameNumber.x;
    _5815 = (uint)((uint)(_5814)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_5815)) + (uint)((uint)(_100)))) | (int)((int)((uint)((uint)(_5815)) + (uint)((uint)(_102))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_100) >> 5), ((int)(_102) >> 5))] = float4((half)(half(_5810)), (half)(half(_5811)), (half)(half(_5812)), 1.0f);
    }
    _5830 = ((uint)(_4297 & 24) > (uint)23);
    if (_4373) {
      _5847 = saturate(exp2((_4368 * _4368) * (_122 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _5837 = _cavityParams.z;
      _5847 = select((_5837 > 0.0f), select(_187, 0.0f, _1762), 1.0f);  // [sem: expr_sat]
    }
    _5849 = _cavityParams.x;
    _5854 = _underwaterLightExtinction;
    if (!(_5854 == 0.0f)) {
      _5858 = _atmosphereSeaBaseline;
      _5860 = _viewPos.y;
      _5861 = _underwaterExtinctionStartDepth;
      _5864 = _underwaterExtinctionEndDepth;
      _5869 = saturate(((_5858 - _5861) - _5860) / (_5864 - _5861));  // [sem: expr_sat]
    } else {
      _5869 = 0.0f;  // [sem: expr_sat]
    }
    _5871 = _underwatertExtinctionScale.x;
    _5876 = _exposure0.x;
    _5878 = _inverseExposureBoostMax;
    _5882 = exp2(((-0.0f - ((_5854 * _5869) * _5871)) / min(_5878, max(1.0f, _5876))) * 1.442695f);
    _5895 = select(_4370, 1.0f, (select((_5849 == 0.0f), 1.0f, _5847) * select(and(_186, _5830), (1.0f - _1762), 1.0f)));
    _5899 = min(60000.0f, ((((_3588 * _3325) * _3593) - min(0.0f, (-0.0f - (_5801 * _5882)))) * _5895));
    _5900 = min(60000.0f, ((((_3589 * _3326) * _3593) - min(0.0f, (-0.0f - (_5802 * _5882)))) * _5895));
    _5901 = min(60000.0f, ((((_3590 * _3327) * _3593) - min(0.0f, (-0.0f - (_5803 * _5882)))) * _5895));
    _5903 = _renderParams.x;
    _5904 = 1.0f - _5903;
    _5911 = half((_5903 * _4242) + _5904);
    _5912 = half((_5903 * _4243) + _5904);
    _5913 = half((_5903 * _4244) + _5904);
    _5914 = _4297 & -5;
    if (!or(((uint)((int)(_4297) + (int)(-53)) < (uint)2), (_5914 == 33))) {
      if (_5914 == 51) {
        _5930 = _3877;
        _5931 = saturate(((float(_5911) + float(_5912)) + float(_5913)) * 1.2f);  // [sem: expr_sat]
      } else {
        _5930 = _3877;
        _5931 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _5930 = 0.0h;
      _5931 = 1.0f;  // [sem: expr_sat]
    }
    _5932 = float(_5930);
    _5933 = float(_5911);
    _5934 = float(_5912);
    _5935 = float(_5913);
    _5941 = (0.7f / min(max(max(max(_5933, _5934), _5935), 0.01f), 0.7f)) * _5931;
    _5948 = ((_5941 * _5933) + -0.04f) * _5932;
    _5949 = ((_5941 * _5934) + -0.04f) * _5932;
    _5950 = ((_5941 * _5935) + -0.04f) * _5932;
    _5951 = _5948 + 0.04f;
    _5952 = _5949 + 0.04f;
    _5953 = _5950 + 0.04f;
    if (or(_4399, or(_4467, or(_4466, or((_4297 == 33), (_4297 == 53)))))) {
      _5965 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__3__40__0__0__g_samplerClamp, float2(min(0.99f, _1776), (1.0f - max(0.02f, float(_278)))), 0.0f);
      _5969 = _5965.x;
      _5970 = _5965.y;
    } else {
      _5969 = _3586;
      _5970 = _3587;
    }
    _5974 = (_5969 * _5951) + _5970;
    _5975 = (_5969 * _5952) + _5970;
    _5976 = (_5969 * _5953) + _5970;
    _5978 = (1.0f - _5969) - _5970;
    _5985 = ((0.96f - _5948) * 0.04761905f) + _5951;
    _5986 = ((0.96f - _5949) * 0.04761905f) + _5952;
    _5987 = ((0.96f - _5950) * 0.04761905f) + _5953;
    _6004 = saturate(1.0f - _3872);  // [sem: expr_sat]
    _6005 = (((_5974 * _5985) / (1.0f - (_5978 * _5985))) * _5978) * _6004;
    _6006 = (((_5975 * _5986) / (1.0f - (_5978 * _5986))) * _5978) * _6004;
    _6007 = (((_5976 * _5987) / (1.0f - (_5978 * _5987))) * _5978) * _6004;
    _6018 = float(1.0h - _5930);
    _6028 = half(((_6018 * _5933) * saturate((1.0f - _5974) - _6005)) + _6005);
    _6029 = half(((_6018 * _5934) * saturate((1.0f - _5975) - _6006)) + _6006);
    _6030 = half(((_6018 * _5935) * saturate((1.0f - _5976) - _6007)) + _6007);
    _6031 = (_4297 == 65);
    if (_6031) {
      _6039 = _exposure2.x;
      _6040 = max(1e-06f, _6039);
      _6048 = (exp2(log2(saturate(dot(float3(_4280, _4281, _4282), float3(_1768, _1769, _1770)))) * 16.0f) * 50.265484f) / (((_6040 * _6040) * 1e+06f) + 1.0f);
      _6065 = (((((float(_6028) * _5810) * _6048) - _5810) * _1726) + _5810);
      _6066 = (((((float(_6029) * _5811) * _6048) - _5811) * _1726) + _5811);
      _6067 = (((((float(_6030) * _5812) * _6048) - _5812) * _1726) + _5812);
    } else {
      _6065 = _5810;
      _6066 = _5811;
      _6067 = _5812;
    }
    _6069 = _renderParams2.x;
    if (and(_4370, (_6069 == 0.0f))) {
      _6083 = true;
      _6084 = (half)(exp2((half)((half)(log2(_6028)) * 0.5h)));
      _6085 = (half)(exp2((half)((half)(log2(_6029)) * 0.5h)));
      _6086 = (half)(exp2((half)((half)(log2(_6030)) * 0.5h)));
    } else {
      _6083 = false;
      _6084 = _6028;
      _6085 = _6029;
      _6086 = _6030;
    }
    _6087 = float(_6084);
    _6088 = float(_6085);
    _6089 = float(_6086);
    _6093 = (min(65535.0f, _5798) + _3881) + (_6087 * _6065);
    _6094 = (min(65535.0f, _5799) + _3882) + (_6088 * _6066);
    _6095 = (min(65535.0f, _5800) + _3883) + (_6089 * _6067);
    _6124 = exp2((saturate(_1103) * 20.0f) + -8.0f) + -0.00390625f;
    _6125 = _6124 * select((_1100 < 0.04045f), (_1100 * 0.07739938f), exp2(log2((_1100 + 0.055f) * 0.94786733f) * 2.4f));
    _6126 = _6124 * select((_1101 < 0.04045f), (_1101 * 0.07739938f), exp2(log2((_1101 + 0.055f) * 0.94786733f) * 2.4f));
    _6127 = _6124 * select((_1102 < 0.04045f), (_1102 * 0.07739938f), exp2(log2((_1102 + 0.055f) * 0.94786733f) * 2.4f));
    _6140 = ((_6125 * 0.61312f) + (_6126 * 0.33951f)) + (_6127 * 0.04737f);
    _6141 = ((_6125 * 0.0702f) + (_6126 * 0.91636f)) + (_6127 * 0.01345f);
    _6142 = ((_6125 * 0.02062f) + (_6126 * 0.10958f)) + (_6127 * 0.8698f);
    if (_1032) {
      _6148 = (_6140 + _6093);
      _6149 = (_6141 + _6094);
      _6150 = (_6142 + _6095);
    } else {
      _6148 = _6093;
      _6149 = _6094;
      _6150 = _6095;
    }
    _6160 = (_6148 * select(_6083, _6087, 1.0f)) + (_5932 * _5899);
    _6161 = (_6149 * select(_6083, _6088, 1.0f)) + (_5932 * _5900);
    _6162 = (_6150 * select(_6083, _6089, 1.0f)) + (_5932 * _5901);
    if (!or(or(or(_130, _132), _134), _136)) {
      _6164 = QuadReadLaneAt(_6160, 0);
      _6165 = QuadReadLaneAt(_6161, 0);
      _6166 = QuadReadLaneAt(_6162, 0);
      _6167 = QuadReadLaneAt(_6160, 1);
      _6168 = QuadReadLaneAt(_6161, 1);
      _6169 = QuadReadLaneAt(_6162, 1);
      _6173 = QuadReadLaneAt(_6160, 2);
      _6174 = QuadReadLaneAt(_6161, 2);
      _6175 = QuadReadLaneAt(_6162, 2);
      _6179 = QuadReadLaneAt(_6160, 3);
      _6180 = QuadReadLaneAt(_6161, 3);
      _6181 = QuadReadLaneAt(_6162, 3);
      _6189 = ((((_6167 + _6164) + _6173) + _6179) * 0.25f);
      _6190 = ((((_6168 + _6165) + _6174) + _6180) * 0.25f);
      _6191 = ((((_6169 + _6166) + _6175) + _6181) * 0.25f);
    } else {
      _6189 = _6160;
      _6190 = _6161;
      _6191 = _6162;
    }
    [branch]
    if ((((int)(_100) | (int)(_102)) & 1) == 0) {
      _6196 = dot(float3(_6189, _6190, _6191), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_100) >> 1), ((int)(_102) >> 1))] = float4(min(60000.0f, _6189), min(60000.0f, _6190), min(60000.0f, _6191), min(60000.0f, select((_2362 != 0), (-0.0f - _6196), _6196)));
    }
    if (_5830) {
      _6217 = and((_5930 == 0.0h), and(and((_6084 < 0.010002136h), (_6085 < 0.010002136h)), (_6086 < 0.010002136h)));
    } else {
      _6217 = false;
    }
    _6218 = (_4297 == 96);
    if (or(or(_5830, or(_4404, or(_6218, _4370))), and((_122 <= 10.0f), _4399))) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_100, _102)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5899)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5900)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5901)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3339)))))));
      _6244 = _enableSpecularBlur;
      bool __defer_6225_6250 = false;
      if (or(_4370, (_6244 != 0))) {
        if (!_6031) {
          __defer_6225_6250 = true;
        } else {
          _6259 = _6148;
          _6260 = _6149;
          _6261 = _6150;
        }
      } else {
        if (or(_6218, _4404)) {
          __defer_6225_6250 = true;
        } else {
          _6259 = _6148;
          _6260 = _6149;
          _6261 = _6150;
        }
      }
      if (__defer_6225_6250) {
        _6259 = (_6148 + _5899);
        _6260 = (_6149 + _5900);
        _6261 = (_6150 + _5901);
      }
    } else {
      _6259 = (_6148 + _5899);
      _6260 = (_6149 + _5900);
      _6261 = (_6150 + _5901);
    }
    if (and(_1032, ((uint)((int)(_4297) + (int)(-51)) > (uint)16))) {
      _6266 = dot(float3(_6140, _6141, _6142), float3(0.212671f, 0.71516f, 0.072169f));
      _6270 = max((max(_6266, 1.0f) / max(_6266, 0.1f)), 0.0f);
      _6281 = ((_6259 - _6140) + (_6270 * _6140));
      _6282 = ((_6260 - _6141) + (_6270 * _6141));
      _6283 = ((_6261 - _6142) + (_6270 * _6142));
    } else {
      _6281 = _6259;
      _6282 = _6260;
      _6283 = _6261;
    }
    _6284 = min(60000.0f, _6281);
    _6285 = min(60000.0f, _6282);
    _6286 = min(60000.0f, _6283);
    if (!_127) {
      [branch]
      if (_6217) {
        _6291 = __3__38__0__1__g_sceneColorUAV[int2(_100, _102)].x;
        _6292 = __3__38__0__1__g_sceneColorUAV[int2(_100, _102)].y;
        _6293 = __3__38__0__1__g_sceneColorUAV[int2(_100, _102)].z;
        _6298 = (_6291 + _6284);
        _6299 = (_6292 + _6285);
        _6300 = (_6293 + _6286);
      } else {
        _6298 = _6284;
        _6299 = _6285;
        _6300 = _6286;
      }
      _6302 = _renderParams.y;
      if (!(_6302 == 0.0f)) {
        _6306 = _exposure3.w;
        _6309 = dot(float3(_6298, _6299, _6300), float3(0.212671f, 0.71516f, 0.072169f));
        _6310 = min((max(0.01f, _6306) * 4096.0f), _6309);
        _6314 = max(1e-09f, _6309);
        _6319 = ((_6310 * _6298) / _6314);
        _6320 = ((_6310 * _6299) / _6314);
        _6321 = ((_6310 * _6300) / _6314);
      } else {
        _6319 = _6298;
        _6320 = _6299;
        _6321 = _6300;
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
        _6319 *= _rndx_ao;
        _6320 *= _rndx_ao;
        _6321 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_100, _102)] = float4(_6319, _6320, _6321, 1.0f);
    }
  }
}
