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
  int _70;
  int _71;
  int4 _79;
  int _80;
  int _81;
  int _82;
  int _83;
  int _89;
  int _93;
  uint _99;
  uint _101;
  float _102;
  float _103;
  float _104;
  float _105;
  float _107;
  float _108;
  float _109;
  float _110;
  float _112;
  uint2 _115;
  int _117;
  float _119;
  float _120;
  float _121;
  bool _126;
  float _127;
  float _128;
  bool _129;
  float _130;
  bool _131;
  float _132;
  bool _133;
  float _134;
  bool _135;
  half _276;
  half _277;
  half _278;
  half _279;
  half _280;
  int _467;
  half _509;
  half _510;
  half _511;
  half _512;
  half _520;
  half _521;
  half _522;
  half _523;
  int _524;
  int _525;
  float _526;
  float _527;
  bool _638;
  bool _639;
  float _869;
  float _870;
  float _1099;
  float _1100;
  float _1101;
  float _1102;
  float _1136;
  float _1137;
  float _1138;
  float _1139;
  int _1145;
  half _1146;
  float _1147;
  float _1148;
  float _1149;
  float _1150;
  float _1178;
  half _1179;
  float _1188;
  float _1207;
  float _1208;
  float _1215;
  half _1216;
  float _1217;
  float _1218;
  float _1219;
  float _1221;
  half _1222;
  float _1223;
  float _1224;
  float _1225;
  half _1237;
  float _1259;
  float _1578;
  float _1592;
  half _1593;
  float _1594;
  float _1595;
  float _1596;
  int _1597;
  float _1598;
  float _1599;
  float _1600;
  bool _1653;
  bool _1656;
  bool _1657;
  float _1675;
  float _1686;
  float _1687;
  half _1697;
  half _1698;
  half _1699;
  half _1700;
  half _1701;
  float _1702;
  float _1703;
  float _1715;
  bool _1738;
  float _1747;
  float _1788;
  float _1789;
  float _1877;
  float _1955;
  float _2134;
  float _2135;
  float _2136;
  float _2137;
  int _2138;
  float _2301;
  int _2302;
  float _2359;
  float _2371;
  float _2403;
  float _2490;
  float _2491;
  float _2492;
  float _2493;
  float _2495;
  float _2496;
  float _2497;
  float _2498;
  float _2502;
  float _2503;
  float _2504;
  float _2505;
  float _2506;
  float _2532;
  float _2557;
  bool _2569;
  half _2612;
  int _2613;
  float _2614;
  float _2615;
  float _2616;
  float _2634;
  float _2738;
  float _2757;
  float _2761;
  float _2785;
  float _2891;
  bool _2892;
  float _2893;
  float _2910;
  float _2919;
  float _2936;
  float _3050;
  int _3051;
  int _3052;
  float _3053;
  float _3054;
  float _3055;
  float _3056;
  float _3221;
  float _3222;
  float _3223;
  float _3224;
  float _3297;
  float _3310;
  float _3311;
  float _3312;
  float _3366;
  float _3367;
  float _3431;
  float _3432;
  float _3433;
  float _3502;
  float _3503;
  float _3504;
  float _3519;
  float _3520;
  float _3521;
  float _3522;
  float _3523;
  bool _3585;
  bool _3586;
  float _3624;
  float _3625;
  float _3626;
  float _3627;
  float _3693;
  float _3696;
  float _3697;
  float _3698;
  float _3699;
  float _3734;
  float _3735;
  float _3736;
  float _3751;
  float _3752;
  float _3753;
  float _3754;
  float _3783;
  float _3784;
  float _3785;
  float _3786;
  float _3787;
  half _3794;
  half _3795;
  half _3796;
  half _3797;
  half _3798;
  float _3799;
  float _3805;
  half _3806;
  half _3807;
  half _3808;
  half _3809;
  half _3810;
  float _3811;
  float _3812;
  float _3813;
  float _3814;
  float _3815;
  float _3816;
  half _3857;
  half _3858;
  half _3859;
  float _3874;
  float _3875;
  float _3876;
  float _3900;
  float _3934;
  float _3958;
  float _4023;
  float _4121;
  float _4122;
  float _4123;
  bool _4186;
  bool _4206;
  bool _4208;
  bool _4209;
  float _4232;
  int _4233;
  float _4234;
  float _4235;
  float _4236;
  float _4237;
  float _4284;
  float _4285;
  float _4322;
  float _4329;
  float _4330;
  float _4331;
  bool _4355;
  bool _4358;
  bool _4359;
  float _4376;
  float _4377;
  float _4378;
  float _4418;
  float _4560;
  float _4726;
  float _4727;
  float _4728;
  float _4729;
  float _4730;
  float _4731;
  float _4732;
  float _4733;
  float _4734;
  float _4906;
  float _4907;
  float _4908;
  float _4909;
  float _4910;
  float _4911;
  float _4912;
  float _4913;
  float _4914;
  float _5004;
  float _5005;
  float _5006;
  float _5045;
  float _5046;
  float _5047;
  float _5050;
  float _5051;
  float _5052;
  float _5078;
  float _5079;
  float _5080;
  float _5081;
  float _5082;
  float _5083;
  float _5151;
  float _5152;
  float _5153;
  float _5154;
  float _5155;
  float _5156;
  float _5157;
  float _5158;
  float _5190;
  float _5191;
  float _5192;
  float _5193;
  float _5194;
  float _5195;
  float _5196;
  float _5197;
  float _5198;
  float _5199;
  float _5200;
  float _5212;
  float _5213;
  float _5214;
  float _5226;
  float _5227;
  float _5228;
  float _5531;
  float _5547;
  float _5548;
  float _5549;
  float _5550;
  float _5551;
  float _5552;
  float _5553;
  float _5554;
  float _5555;
  float _5566;
  float _5567;
  float _5568;
  float _5580;
  float _5581;
  float _5582;
  float _5583;
  float _5584;
  float _5585;
  float _5586;
  float _5587;
  float _5588;
  float _5589;
  float _5590;
  float _5591;
  float _5593;
  float _5594;
  float _5595;
  float _5596;
  float _5597;
  float _5598;
  float _5599;
  float _5600;
  float _5601;
  float _5602;
  float _5603;
  float _5604;
  float _5618;
  float _5619;
  float _5734;
  float _5735;
  float _5736;
  float _5737;
  float _5738;
  float _5739;
  float _5740;
  float _5741;
  float _5742;
  float _5786;
  float _5823;
  float _5824;
  float _5825;
  float _5990;
  float _5991;
  float _5992;
  float _5993;
  float _5994;
  float _5995;
  float _6012;
  half _6073;
  float _6074;
  float _6112;
  float _6113;
  float _6208;
  float _6209;
  float _6210;
  bool _6226;
  half _6227;
  half _6228;
  half _6229;
  float _6291;
  float _6292;
  float _6293;
  float _6332;
  float _6333;
  float _6334;
  bool _6360;
  float _6400;
  float _6401;
  float _6402;
  float _6422;
  float _6423;
  float _6424;
  float _6439;
  float _6440;
  float _6441;
  float _6460;
  float _6461;
  float _6462;
  uint4 _144;
  float4 _150;
  half _159;
  half _163;
  half _168;
  half _172;
  half _177;
  half _181;
  uint _184;
  bool _185;
  bool _186;
  float _196;
  float _197;
  float _198;
  float _200;
  half _204;
  half _205;
  half _206;
  int _207;
  half _221;
  half _222;
  float _227;
  float _228;
  float _232;
  float _234;
  float _241;
  float _242;
  float _243;
  float _245;
  float _248;
  float _249;
  float _250;
  float _251;
  float _258;
  float _259;
  float _260;
  half _282;
  half _283;
  half _284;
  half _285;
  half _289;
  half _290;
  half _291;
  half _307;
  half _308;
  half _309;
  bool _314;
  half _316;
  int _319;
  float _322;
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
  uint _454;
  float _478;
  int _496;
  int _497;
  float _502;
  float _503;
  int4 _530;
  int _535;
  int _539;
  int _543;
  int _547;
  float _552;
  float _557;
  float _558;
  float _559;
  float _560;
  float _573;
  float _574;
  float _579;
  float _580;
  float _581;
  float _582;
  float _583;
  float _584;
  float _585;
  float _586;
  int _587;
  int _588;
  int _589;
  int _590;
  float _641;
  float _646;
  float _648;
  bool _675;
  int4 _704;
  float _723;
  float _724;
  float _725;
  float _727;
  float _731;
  float _732;
  float _733;
  float _749;
  float _750;
  float _751;
  float _753;
  float _772;
  float _773;
  float _774;
  float _776;
  float _795;
  float _796;
  float _797;
  float _799;
  bool _804;
  float _805;
  float _818;
  float _819;
  float _820;
  float _821;
  float _826;
  float _829;
  float _832;
  float _835;
  float _838;
  int _858;
  float _871;
  float _872;
  float _873;
  float _874;
  float _875;
  float _876;
  float _877;
  float _878;
  bool _887;
  float _904;
  float _905;
  float _906;
  float _907;
  float _908;
  float _909;
  float _914;
  float _915;
  float _916;
  float _917;
  float _921;
  float _930;
  float _931;
  float _932;
  float _933;
  half4 _935;
  uint _945;
  half4 _946;
  uint _959;
  half4 _960;
  half4 _973;
  float4 _987;
  float4 _994;
  float4 _1004;
  float4 _1014;
  bool _1031;
  float _1033;
  float _1035;
  float _1037;
  float _1038;
  float _1039;
  float _1040;
  float _1042;
  float _1043;
  float _1044;
  float _1045;
  float _1047;
  float _1048;
  float _1049;
  float _1050;
  float _1052;
  float _1053;
  float _1054;
  float _1055;
  float _1071;
  float _1072;
  float _1073;
  float _1074;
  float _1076;
  float _1077;
  float _1078;
  float _1079;
  bool _1080;
  bool _1082;
  bool _1086;
  float4 _1093;
  uint _1121;
  int _1123;
  float4 _1130;
  float _1131;
  float _1132;
  float _1141;
  bool _1152;
  bool _1153;
  bool _1154;
  int _1157;
  float _1160;
  float _1163;
  float _1191;
  float _1192;
  float _1194;
  float _1195;
  float _1196;
  float _1210;
  float _1227;
  float _1231;
  float _1238;
  float _1239;
  float _1240;
  float _1241;
  float _1242;
  float _1243;
  float _1244;
  float _1246;
  int _1250;
  int _1254;
  float _1260;
  float _1264;
  float _1265;
  float _1266;
  float _1267;
  float _1271;
  float _1277;
  float _1279;
  float _1281;
  float _1283;
  float _1284;
  float _1286;
  float _1287;
  float _1288;
  float _1289;
  float _1293;
  float _1294;
  float _1305;
  float _1310;
  float _1311;
  float _1315;
  float _1316;
  float _1320;
  float _1332;
  float _1336;
  float _1358;
  float _1368;
  float _1369;
  float _1370;
  float _1379;
  float2 _1388;
  float2 _1391;
  float2 _1394;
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
  float _1416;
  float _1426;
  float _1427;
  float _1428;
  float _1429;
  float _1430;
  float _1431;
  float _1439;
  float _1440;
  float _1441;
  float _1442;
  float _1444;
  float _1445;
  float _1446;
  float _1447;
  float _1448;
  float _1449;
  float _1450;
  float _1451;
  float _1461;
  float _1484;
  float _1488;
  float _1492;
  float _1510;
  float _1517;
  float _1518;
  float _1519;
  float _1528;
  float _1535;
  float _1542;
  float _1570;
  float _1571;
  float _1572;
  float _1573;
  float _1607;
  float _1608;
  float _1609;
  half2 _1611;
  half2 _1618;
  half2 _1627;
  half2 _1636;
  float _1643;
  bool _1650;
  bool _1662;
  bool _1663;
  float _1666;
  bool _1668;
  bool _1670;
  uint _1677;
  half _1688;
  bool _1692;
  int _1704;
  bool _1705;
  bool _1706;
  bool _1707;
  float _1708;
  float _1709;
  float _1710;
  float _1711;
  float _1716;
  int _1717;
  bool _1718;
  float _1749;
  float _1750;
  float _1751;
  float _1753;
  float _1754;
  float _1755;
  float _1757;
  float _1758;
  float _1759;
  float _1761;
  float _1762;
  float _1763;
  float _1775;
  float2 _1782;
  float _1791;
  float _1794;
  float _1795;
  float _1803;
  float _1805;
  float _1806;
  float _1809;
  float _1810;
  int _1813;
  int _1814;
  float _1815;
  float _1816;
  float _1819;
  float _1820;
  float _1821;
  float _1822;
  int4 _1824;
  int _1847;
  float _1868;
  float _1869;
  float _1870;
  float _1872;
  float _1873;
  float _1874;
  float _1883;
  float _1884;
  float _1885;
  float _1886;
  float _1887;
  float _1888;
  float _1892;
  float _1909;
  float _1910;
  float _1913;
  bool _1928;
  float _1930;
  float _1932;
  bool _1936;
  float _1939;
  float _1940;
  float _1941;
  float _1961;
  float _1966;
  float _1967;
  float _1968;
  float _1969;
  float _1970;
  float _1971;
  float _1972;
  float _1973;
  float _1975;
  float _1988;
  float _1989;
  float _1990;
  float _1991;
  int _1993;
  int _1994;
  int _1995;
  int _1996;
  bool _2018;
  int _2020;
  bool _2022;
  int _2024;
  bool _2026;
  int _2028;
  bool _2030;
  bool _2043;
  bool _2045;
  bool _2054;
  bool _2076;
  int4 _2140;
  float _2159;
  float _2160;
  float _2161;
  float _2163;
  float _2168;
  float _2183;
  float _2184;
  float _2185;
  float _2187;
  float _2192;
  float _2207;
  float _2208;
  float _2209;
  float _2211;
  float _2216;
  float _2231;
  float _2232;
  float _2233;
  float _2235;
  float _2240;
  float _2243;
  float _2260;
  float _2261;
  float _2262;
  float _2263;
  float _2268;
  float _2270;
  float _2272;
  float _2274;
  float _2276;
  float _2277;
  float _2278;
  float _2279;
  int _2282;
  int _2283;
  int _2291;
  int _2293;
  float _2304;
  float _2306;
  float _2309;
  float _2312;
  uint _2313;
  half4 _2315;
  uint _2320;
  half4 _2321;
  half4 _2326;
  half4 _2331;
  float _2336;
  float _2345;
  float _2350;
  float _2361;
  float _2363;
  float _2366;
  bool _2367;
  bool _2372;
  float _2373;
  float4 _2376;
  float _2381;
  float _2383;
  float _2385;
  float _2386;
  float _2387;
  float _2388;
  float _2398;
  float _2444;
  float _2445;
  float _2446;
  float _2462;
  float _2463;
  float _2464;
  float _2469;
  float _2485;
  float _2513;
  float _2514;
  float _2515;
  float _2523;
  float _2524;
  float _2525;
  float _2533;
  float _2539;
  float _2549;
  float _2550;
  float _2551;
  float _2552;
  bool _2561;
  bool _2571;
  half _2574;
  uint _2597;
  int _2599;
  float4 _2606;
  float _2607;
  float _2608;
  float _2617;
  float _2618;
  float _2622;
  float _2625;
  float _2637;
  float _2638;
  float _2640;
  float _2641;
  float _2642;
  float _2644;
  float _2645;
  float _2646;
  float _2648;
  float _2649;
  float _2650;
  float _2652;
  float _2653;
  float _2654;
  float _2656;
  float _2660;
  float _2664;
  float _2666;
  float _2674;
  float _2675;
  float _2676;
  float _2677;
  float _2678;
  float _2679;
  float _2680;
  float _2687;
  int _2689;
  bool _2692;
  float _2694;
  float _2695;
  float _2696;
  float _2697;
  float _2698;
  float _2700;
  float _2703;
  float _2729;
  float _2740;
  float _2746;
  float _2763;
  float _2767;
  float _2771;
  float _2786;
  float _2787;
  float _2800;
  float _2801;
  float _2802;
  float _2803;
  float _2820;
  float _2821;
  float _2822;
  float _2823;
  float _2843;
  float _2859;
  float _2861;
  float _2877;
  float _2894;
  float _2895;
  bool _2897;
  float _2915;
  float _2929;
  float _2937;
  bool _2939;
  float _2946;
  float _2947;
  float _2950;
  float _2951;
  int _2954;
  int _2955;
  float _2956;
  float _2957;
  float _2958;
  float _2959;
  float _2960;
  float _2961;
  float _2962;
  float _2963;
  float _2964;
  float _2965;
  float _2968;
  float _2971;
  int4 _2987;
  int _2994;
  float _3023;
  float _3024;
  float _3025;
  float _3026;
  uint _3057;
  half4 _3059;
  float _3065;
  uint _3066;
  half4 _3067;
  float _3073;
  half4 _3074;
  float _3080;
  half4 _3081;
  float _3087;
  float _3156;
  float _3158;
  float _3160;
  float _3162;
  float _3163;
  float _3172;
  float _3179;
  float _3180;
  float _3182;
  float _3189;
  float _3227;
  float _3229;
  float _3232;
  float _3233;
  float _3234;
  float _3235;
  float _3248;
  float _3258;
  float _3259;
  float _3260;
  float _3272;
  float _3277;
  bool _3278;
  int _3280;
  float _3287;
  float _3299;
  bool _3300;
  float _3301;
  float _3302;
  float _3303;
  float _3304;
  float _3314;
  float _3315;
  float _3316;
  bool _3318;
  float _3319;
  float _3320;
  float _3321;
  float2 _3336;
  float2 _3342;
  float _3349;
  float _3350;
  float _3352;
  float _3360;
  float _3362;
  float _3369;
  float _3372;
  float _3373;
  float _3375;
  float _3380;
  float _3381;
  float _3382;
  float _3383;
  float _3384;
  float _3385;
  float4 _3390;
  float _3394;
  float _3395;
  float _3396;
  float _3398;
  float _3402;
  float _3403;
  float _3404;
  float _3406;
  float2 _3419;
  float _3426;
  float _3439;
  float2 _3444;
  float2 _3449;
  float _3453;
  float _3455;
  float _3472;
  float _3476;
  float _3477;
  float _3478;
  float _3485;
  float2 _3509;
  float _3526;
  float _3528;
  float _3530;
  float _3532;
  float _3533;
  float _3534;
  float _3535;
  float _3556;
  float _3558;
  float _3559;
  float _3560;
  float4 _3566;
  int _3590;
  bool _3596;
  int _3599;
  int _3600;
  float _3606;
  float _3607;
  float4 _3618;
  float _3629;
  float _3631;
  float _3634;
  float _3637;
  float _3650;
  float _3651;
  float _3652;
  float _3657;
  int _3659;
  float _3662;
  float _3673;
  float _3691;
  float _3703;
  bool _3704;
  float _3707;
  float _3755;
  float _3756;
  float _3757;
  float _3762;
  float _3765;
  float _3772;
  float _3773;
  half4 _3818;
  float _3823;
  float _3824;
  float _3825;
  uint _3829;
  float _3845;
  float _3846;
  float _3847;
  float _3849;
  float _3861;
  bool _3862;
  float _3865;
  float _3868;
  float _3869;
  float _3871;
  float _3872;
  float _3879;
  float _3883;
  float _3885;
  float _3889;
  float _3891;
  float _3892;
  float _3895;
  float _3902;
  float _3907;
  float _3909;
  float _3917;
  float _3919;
  float _3923;
  float _3925;
  float _3926;
  float _3929;
  float _3936;
  float _3941;
  float _3943;
  float _3949;
  float _3950;
  float _3951;
  float _3952;
  float _3960;
  float _3962;
  float _3963;
  float _3964;
  float _3965;
  float _3966;
  float _3967;
  float _3968;
  float _3974;
  float _3979;
  float _3981;
  float _3985;
  float _3993;
  float _4000;
  float2 _4028;
  int _4032;
  float _4045;
  float _4046;
  float _4050;
  float _4052;
  float _4068;
  float _4069;
  float _4070;
  float _4086;
  float _4088;
  float _4094;
  float _4102;
  float _4106;
  float _4109;
  float _4115;
  float _4134;
  float _4135;
  float _4143;
  float _4145;
  float _4152;
  float _4153;
  float _4154;
  float _4155;
  float _4171;
  float _4172;
  float _4173;
  float _4175;
  float _4177;
  float _4178;
  float _4179;
  float _4180;
  float _4188;
  float _4189;
  bool _4192;
  bool _4195;
  bool _4203;
  float _4216;
  float _4217;
  float _4218;
  uint16_t _4220;
  bool _4240;
  float _4244;
  float _4245;
  float _4246;
  float _4247;
  float _4249;
  float _4250;
  float _4258;
  float _4263;
  float _4264;
  float _4265;
  float _4267;
  float _4268;
  float _4269;
  float _4270;
  bool _4271;
  float _4275;
  float _4291;
  float _4301;
  float _4302;
  float _4303;
  float _4304;
  int _4305;
  bool _4306;
  bool _4309;
  float _4312;
  float _4323;
  float _4332;
  float _4333;
  bool _4335;
  float _4337;
  float _4338;
  float _4339;
  bool _4341;
  float _4364;
  float _4367;
  float _4370;
  float _4371;
  float _4373;
  float _4374;
  float _4379;
  float _4380;
  float _4381;
  float _4382;
  float _4383;
  float _4384;
  float _4386;
  float _4387;
  float _4388;
  float _4389;
  float _4390;
  float _4391;
  float _4393;
  float _4395;
  float _4396;
  float _4398;
  bool _4399;
  bool _4400;
  bool _4401;
  float _4403;
  float _4405;
  int _4409;
  int _4413;
  float _4432;
  float _4436;
  float4 _4441;
  float _4448;
  float _4449;
  float _4450;
  float _4451;
  float _4462;
  float _4463;
  float _4469;
  float _4473;
  float _4474;
  float _4475;
  float _4479;
  float _4480;
  float _4481;
  float _4488;
  float _4492;
  float _4497;
  float _4499;
  float _4501;
  int _4503;
  float _4508;
  float _4510;
  float _4511;
  float _4513;
  float _4514;
  float _4515;
  float _4516;
  float _4517;
  float _4521;
  float _4522;
  float _4523;
  float _4524;
  float _4526;
  float _4532;
  float _4538;
  float _4539;
  float _4545;
  float _4548;
  float _4564;
  float _4573;
  float _4578;
  float _4584;
  float _4585;
  float _4589;
  float _4590;
  float _4595;
  float _4607;
  float _4611;
  float _4621;
  float _4622;
  float _4626;
  float _4628;
  float _4629;
  float _4645;
  float _4652;
  float _4662;
  float _4673;
  float _4678;
  float _4697;
  float _4699;
  float _4701;
  float _4703;
  float _4710;
  float _4711;
  float _4712;
  float _4722;
  float _4723;
  float _4724;
  bool _4736;
  bool _4737;
  bool _4738;
  float _4745;
  float _4753;
  float _4759;
  float _4760;
  float _4761;
  float _4762;
  float _4763;
  float _4764;
  float _4765;
  float _4772;
  float _4785;
  float _4788;
  float _4789;
  float _4791;
  float _4794;
  float _4795;
  float _4796;
  float _4800;
  float _4801;
  float _4802;
  float _4803;
  float _4804;
  float _4805;
  float _4817;
  float _4821;
  float _4825;
  float _4826;
  float _4827;
  float _4828;
  float _4840;
  float _4844;
  float _4860;
  float _4865;
  float _4866;
  float _4876;
  float _4901;
  float _4917;
  float _4918;
  float _4919;
  float _4920;
  float _4923;
  float _4924;
  float _4925;
  float _4930;
  float _4931;
  float _4958;
  float _4961;
  float _4962;
  float _4964;
  float _4967;
  float _4968;
  float _4972;
  float _4973;
  float _4974;
  float _4976;
  float _4977;
  float _4989;
  float _4993;
  float _5014;
  float _5026;
  float _5030;
  float _5037;
  float _5054;
  float _5055;
  float _5064;
  float _5088;
  float _5092;
  float _5093;
  float _5094;
  float _5095;
  float _5096;
  float _5097;
  float _5099;
  float _5100;
  float _5101;
  float _5102;
  float _5103;
  float _5104;
  float _5105;
  float _5107;
  float _5109;
  float _5111;
  float _5122;
  float _5125;
  float _5180;
  float _5181;
  float _5182;
  float _5204;
  float _5218;
  float _5230;
  float _5234;
  float _5235;
  float _5237;
  float _5242;
  float _5250;
  float _5256;
  float _5258;
  float _5263;
  float _5278;
  float _5288;
  float _5291;
  float _5298;
  float _5299;
  float _5300;
  float _5306;
  float2 _5315;
  float2 _5318;
  float2 _5321;
  float _5330;
  float _5331;
  float _5332;
  float _5333;
  float _5334;
  float _5335;
  float _5336;
  float _5337;
  float _5338;
  float _5339;
  float _5340;
  float _5341;
  float _5342;
  float _5343;
  float _5344;
  float _5345;
  float _5346;
  float _5347;
  float _5357;
  float _5358;
  float _5359;
  float _5360;
  float _5361;
  float _5362;
  float _5370;
  float _5371;
  float _5372;
  float _5373;
  float _5375;
  float _5376;
  float _5377;
  float _5378;
  float _5379;
  float _5380;
  float _5384;
  float _5385;
  float _5395;
  float _5418;
  float _5422;
  float _5426;
  float _5444;
  float _5451;
  float _5452;
  float _5453;
  float _5457;
  float _5464;
  float _5471;
  float _5479;
  float _5500;
  float _5532;
  float _5542;
  float _5569;
  float _5570;
  float _5571;
  float _5573;
  float _5575;
  float _5577;
  float _5612;
  float _5614;
  float _5621;
  float _5624;
  float _5625;
  float _5627;
  float4 _5635;
  float _5639;
  float _5640;
  float _5641;
  float _5643;
  float _5647;
  float _5648;
  float _5649;
  float _5651;
  float _5652;
  float _5653;
  float _5654;
  float _5666;
  float _5667;
  float _5670;
  float _5671;
  float _5685;
  float _5687;
  float _5689;
  float _5690;
  float _5692;
  float _5708;
  float _5715;
  float _5720;
  float _5749;
  float _5750;
  float _5751;
  int _5753;
  uint _5754;
  bool _5769;
  float _5776;
  float _5788;
  float _5808;
  float _5810;
  float _5814;
  float _5817;
  float _5818;
  float _5820;
  float _5821;
  float _5831;
  float _5834;
  float _5835;
  float _5839;
  float _5846;
  float _5847;
  float _5848;
  float _5849;
  float _5850;
  float _5867;
  float _5868;
  float _5869;
  float _5870;
  float _5871;
  float _5872;
  float _5873;
  float _5874;
  float _5875;
  float _5876;
  float _5877;
  float _5878;
  float _5879;
  float _5904;
  float _5905;
  float _5906;
  float _5907;
  float _5920;
  float _5921;
  float _5922;
  float _5923;
  float _5924;
  float _5925;
  float _5926;
  float _5928;
  float _5933;
  float _5935;
  float _5938;
  float _5941;
  float _5952;
  float _5953;
  float _5959;
  float _5970;
  float _5997;
  float _6001;
  float _6003;
  float _6004;
  float _6007;
  float _6014;
  float _6019;
  float _6021;
  float _6025;
  float _6038;
  float _6042;
  float _6043;
  float _6044;
  float _6046;
  float _6047;
  half _6054;
  half _6055;
  half _6056;
  int _6057;
  float _6075;
  float _6076;
  float _6077;
  float _6078;
  float _6084;
  float _6091;
  float _6092;
  float _6093;
  float _6094;
  float _6095;
  float _6096;
  float2 _6108;
  float _6117;
  float _6118;
  float _6119;
  float _6121;
  float _6128;
  float _6129;
  float _6130;
  float _6147;
  float _6148;
  float _6149;
  float _6150;
  float _6161;
  half _6171;
  half _6172;
  half _6173;
  bool _6174;
  float _6182;
  float _6183;
  float _6191;
  float _6212;
  float _6230;
  float _6231;
  float _6232;
  float _6236;
  float _6237;
  float _6238;
  float _6267;
  float _6268;
  float _6269;
  float _6270;
  float _6283;
  float _6284;
  float _6285;
  float _6303;
  float _6304;
  float _6305;
  float _6307;
  float _6308;
  float _6309;
  float _6310;
  float _6311;
  float _6312;
  float _6316;
  float _6317;
  float _6318;
  float _6322;
  float _6323;
  float _6324;
  float _6339;
  bool _6361;
  int _6386;
  float _6407;
  float _6411;
  float _6425;
  float _6426;
  float _6427;
  float _6432;
  float _6433;
  float _6434;
  float _6443;
  float _6447;
  float _6450;
  float _6451;
  float _6455;
  int _56[4];
  _70 = (int)(SV_GroupID.x) & 15;
  _71 = (uint)((uint)(_70)) >> 2;
  _79 = asint(__3__35__0__0__TileConstantBuffer_raw_uint[((int)((uint)(SV_GroupID.x) >> 7))]);
  _80 = _79.x;
  _81 = _79.y;
  _82 = _79.z;
  _83 = _79.w;
  _56[0] = _80;
  _56[1] = _81;
  _56[2] = _82;
  _56[3] = _83;
  _89 = _56[(((uint)(SV_GroupID.x) >> 5) & 3)];
  _93 = select((((int)(SV_GroupID.x) & 16) == 0), _89, ((uint)((uint)(_89)) >> 16));
  _99 = (uint)((uint)((uint)((int)((int)(_70) - (int)((int)(_71) << 2)) << 3)) + (uint)(SV_GroupThreadID.x)) + (uint)((uint)(((int)((uint)((uint)(_93)) << 5)) & 8160));
  _101 = (uint)((uint)((uint)((int)(_71) << 3)) + (uint)(SV_GroupThreadID.y)) + (uint)((uint)(((uint)((uint)(_93)) >> 3) & 8160));
  _102 = (float)((uint)((uint)(_99)));
  _103 = (float)((uint)((uint)(_101)));
  _104 = _102 + 0.5f;
  _105 = _103 + 0.5f;
  _107 = _bufferSizeAndInvSize.z;
  _108 = _bufferSizeAndInvSize.w;
  _109 = _104 * _107;
  _110 = _105 * _108;
  _112 = __3__36__0__0__g_depth.Load(int3(_99, _101, 0));  // [sem: _3__36__0__0__g_depth_load]
  _115 = __3__36__0__0__g_stencil.Load(int3(_99, _101, 0));  // [sem: _3__36__0__0__g_stencil_load]
  _117 = _115.x & 127;  // [sem: _3__36__0__0__g_stencil_load_derived]
  _119 = _nearFarProj.x;
  _120 = max(1e-07f, _112.x);  // [sem: _3__36__0__0__g_depth_load_derived]
  _121 = _119 / _120;
  _126 = or(or((_112.x < 1e-07f), (_112.x == 1.0f)), (_117 == 10));
  _127 = (float)((bool)(_126));
  _128 = QuadReadLaneAt(_127, 0);
  _129 = !(_128 == 0.0f);
  _130 = QuadReadLaneAt(_127, 1);
  _131 = !(_130 == 0.0f);
  _132 = QuadReadLaneAt(_127, 2);
  _133 = !(_132 == 0.0f);
  _134 = QuadReadLaneAt(_127, 3);
  _135 = !(_134 == 0.0f);
  if (!and(and(and(_129, _131), _133), _135)) {
    _144 = __3__36__0__0__g_baseColor.Load(int3(_99, _101, 0));  // [sem: _3__36__0__0__g_baseColor_load]
    _150 = __3__36__0__0__g_normal.Load(int3(_99, _101, 0));  // [sem: _3__36__0__0__g_normal_load]
    _159 = half(((float)((uint)((uint)(((uint)((uint)(_144.x)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _163 = half(((float)((uint)((uint)(_144.x & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _168 = half(((float)((uint)((uint)(((uint)((uint)(_144.y)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _172 = half(((float)((uint)((uint)(_144.y & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _177 = half(((float)((uint)((uint)(((uint)((uint)(_144.w)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _181 = half(((float)((uint)((uint)(_144.w & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _184 = (uint)((_150.w * 3.0f) + 0.5f);  // [sem: _3__36__0__0__g_normal_load_derived]
    _185 = (_184 == 1);
    _186 = (_184 == 3);
    _196 = (saturate(_150.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _197 = (saturate(_150.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _198 = (saturate(_150.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _200 = rsqrt(dot(float3(_196, _197, _198), float3(_196, _197, _198)));  // [sem: invLength]
    _204 = half(_200 * _196);
    _205 = half(_200 * _197);
    _206 = half(_198 * _200);
    _207 = _115.x & 126;  // [sem: _3__36__0__0__g_stencil_load_derived]
    if (!(_207 == 24)) {
      _221 = ((half)(_177 * 2.0h)) + -1.0h;
      _222 = ((half)(_181 * 2.0h)) + -1.0h;
      _227 = float(_221 + _222) * 0.5f;
      _228 = float(_221 - _222) * 0.5f;
      _232 = (1.0f - abs(_227)) - abs(_228);
      _234 = rsqrt(dot(float3(_227, _228, _232), float3(_227, _228, _232)));  // [sem: invLength]
      _241 = float(_204);
      _242 = float(_205);
      _243 = float(_206);
      _245 = select((_206 >= 0.0h), 1.0f, -1.0f);
      _248 = -0.0f - (1.0f / (_245 + _243));
      _249 = _242 * _248;
      _250 = _249 * _241;
      _251 = _245 * _241;
      _258 = float(half(_234 * _227));
      _259 = float(half(_234 * _228));
      _260 = float(half(_234 * _232));
      _276 = (half)(half(((float)((uint)((uint)(_144.z & 255)))) * 0.003921569f));
      _277 = (half)(half(((float)((uint)((uint)(((uint)((uint)(_144.z)) >> 8) & 255)))) * 0.003921569f));
      _278 = (half)(half(mad(_260, _241, mad(_259, _250, (_258 * (((_251 * _241) * _248) + 1.0f))))));
      _279 = (half)(half(mad(_260, _242, mad(_259, ((_249 * _242) + _245), ((_258 * _245) * _250)))));
      _280 = (half)(half(mad(_260, _243, mad(_259, (-0.0f - _242), (-0.0f - (_251 * _258))))));
    } else {
      _276 = _181;
      _277 = _177;
      _278 = _204;
      _279 = _205;
      _280 = _206;
    }
    _282 = rsqrt((half)(dot(half3(_278, _279, _280), half3(_278, _279, _280))));  // [sem: invLength]
    _283 = _282 * _278;
    _284 = _282 * _279;
    _285 = _282 * _280;
    _289 = saturate((half)(_159 * _159));  // [sem: expr_sat]
    _290 = saturate((half)(_163 * _163));  // [sem: expr_sat]
    _291 = saturate((half)(_168 * _168));  // [sem: expr_sat]
    // [sem: expr_sat]
    _307 = saturate((half)(((half)(((half)(_290 * 0.3395996h)) + ((half)(_289 * 0.61328125h)))) + ((half)(_291 * 0.04736328h))));
    // [sem: expr_sat]
    _308 = saturate((half)(((half)(((half)(_290 * 0.9165039h)) + ((half)(_289 * 0.07019043h)))) + ((half)(_291 * 0.013450623h))));
    // [sem: expr_sat]
    _309 = saturate((half)(((half)(((half)(_290 * 0.109558105h)) + ((half)(_289 * 0.020614624h)))) + ((half)(_291 * 0.8696289h))));
    bool __defer_275_508 = false;
    if ((uint)((int)(_117) + (int)(-65)) < (uint)2) {
      _509 = _172;
      _510 = _204;
      _511 = _205;
      _512 = _206;
      __defer_275_508 = true;
    } else {
      _314 = (_117 == 29);
      _316 = select(or((_117 == 24), _314), 0.0f, _172);
      if (_314) {
        _319 = _frameNumber.x;
        _322 = _bufferSizeAndInvSize.x;
        _334 = (uint)((uint)((_322 * ((float)((int)(_101)))) + ((float)((int)(_99))))) + (uint)((uint)((((int)((uint)((uint)((uint)(_319)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_319)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_319)) >> 5) + (int)(-939442524))));
        _342 = (uint)((uint)((((int)((uint)((uint)((uint)(_334)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_334)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_334)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_319));
        _350 = (uint)((uint)((((int)((uint)((uint)((uint)(_342)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_342)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_342)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_334));
        _358 = (uint)((uint)((((int)((uint)((uint)((uint)(_350)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_350)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_350)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_342));
        _366 = (uint)((uint)((((int)((uint)((uint)((uint)(_358)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_358)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_358)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_350));
        _374 = (uint)((uint)((((int)((uint)((uint)((uint)(_366)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_366)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_366)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_358));
        _382 = (uint)((uint)((((int)((uint)((uint)((uint)(_374)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_374)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_374)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_366));
        _390 = (uint)((uint)((((int)((uint)((uint)((uint)(_382)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_382)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_382)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_374));
        _398 = (uint)((uint)((((int)((uint)((uint)((uint)(_390)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_390)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_390)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_382));
        _406 = (uint)((uint)((((int)((uint)((uint)((uint)(_398)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_398)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_398)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_390));
        _414 = (uint)((uint)((((int)((uint)((uint)((uint)(_406)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_406)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_406)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_398));
        _422 = (uint)((uint)((((int)((uint)((uint)((uint)(_414)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_414)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_414)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_406));
        _430 = (uint)((uint)((((int)((uint)((uint)((uint)(_422)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_422)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_422)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_414));
        _438 = (uint)((uint)((((int)((uint)((uint)((uint)(_430)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_430)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_430)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_422));
        _446 = (uint)((uint)((((int)((uint)((uint)((uint)(_438)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_438)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_438)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_430));
        _454 = (uint)((uint)((((int)((uint)((uint)((uint)(_446)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_446)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_446)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_438));
        if ((_446 & 16777215) == 0) {
          _467 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_454)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_454)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_454)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_446))));
        } else {
          _467 = _446;
        }
        _478 = _bufferSizeAndInvSize.y;
        _496 = (int)(min(max(((((saturate(1.0f - (_121 * 0.015625f)) * 4.0f) * ((((float)((uint)((uint)(((int)((uint)((uint)(_467)) * (uint)(48271))) & 16777215)))) * 1.1920929e-07f) + -1.0f)) + ((float)((int)((int)((uint)((uint)(max((int)(1), (int)(_99)))) + (uint)(-1)))))) * 0.5f), 0.0f), ((_322 * 0.5f) + -2.0f)));
        _497 = (int)(min(max((((float)((int)((int)((uint)((uint)(max((int)(1), (int)(_101)))) + (uint)(-1))))) * 0.5f), 0.0f), ((_478 * 0.5f) + -2.0f)));
        _502 = _bufferSizeAndInvSize.z;
        _503 = _bufferSizeAndInvSize.w;
        _520 = _316;
        _521 = _283;
        _522 = _284;
        _523 = _285;
        _524 = _496;
        _525 = _497;
        _526 = ((_502 * 2.0f) * (((float)((int)(_496))) + 0.5f));
        _527 = ((_503 * 2.0f) * (((float)((int)(_497))) + 0.5f));
      } else {
        _509 = _316;
        _510 = _283;
        _511 = _284;
        _512 = _285;
        __defer_275_508 = true;
      }
    }
    if (__defer_275_508) {
      _520 = _509;
      _521 = _510;
      _522 = _511;
      _523 = _512;
      _524 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_99)))) + (uint)(-1))) >> 1);
      _525 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_101)))) + (uint)(-1))) >> 1);
      _526 = _109;
      _527 = _110;
    }
    _530 = __3__36__0__0__g_normalDepthHalf.GatherGreen(__3__40__0__0__g_samplerPoint, float2(_526, _527));  // [sem: _3__36__0__0__g_normalDepthHalf_gather]
    _535 = (uint)((uint)(_530.w)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _539 = (uint)((uint)(_530.z)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _543 = (uint)((uint)(_530.x)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _547 = (uint)((uint)(_530.y)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _552 = _nearFarProj.x;
    _557 = _552 / max(1e-07f, (((float)((uint)((uint)(_530.w & 16777215)))) * 5.960465e-08f));
    _558 = _552 / max(1e-07f, (((float)((uint)((uint)(_530.z & 16777215)))) * 5.960465e-08f));
    _559 = _552 / max(1e-07f, (((float)((uint)((uint)(_530.x & 16777215)))) * 5.960465e-08f));
    _560 = _552 / max(1e-07f, (((float)((uint)((uint)(_530.y & 16777215)))) * 5.960465e-08f));
    _573 = _temporalReprojectionParams.y;
    _574 = (max(0.0f, (_121 + -1.0f)) * 0.05f) * _573;
    _579 = max(0.0f, (abs(_121 - _557) - _574));
    _580 = max(0.0f, (abs(_121 - _558) - _574));
    _581 = max(0.0f, (abs(_121 - _559) - _574));
    _582 = max(0.0f, (abs(_121 - _560) - _574));
    _583 = _579 * _579;
    _584 = _580 * _580;
    _585 = _581 * _581;
    _586 = _582 * _582;
    _587 = _535 & 127;
    _588 = _539 & 127;
    _589 = _543 & 127;
    _590 = _547 & 127;
    bool __defer_519_635 = false;
    if ((uint)_117 > (uint)11) {
      if (!or((_117 == 40), or(((uint)_117 < (uint)21), (_117 == 107)))) {
        __defer_519_635 = true;
      } else {
        _638 = true;
        _639 = true;
      }
    } else {
      if (!(_207 == 6)) {
        __defer_519_635 = true;
      } else {
        _638 = true;
        _639 = true;
      }
    }
    if (__defer_519_635) {
      _638 = false;
      _639 = (_117 == 29);
    }
    _641 = _121 * _121;
    _646 = (_641 * 0.2f) + 1.0f;
    _648 = select(_639, -7.213475f, -72.13475f) * (1.0f / ((select(_639, 0.05f, 0.01f) * _641) + 1.0f));
    _675 = or((_207 == 66), (_117 == 52));
    _704 = __3__36__0__0__g_normalDepthHalf.GatherRed(__3__40__0__0__g_samplerPoint, float2(_526, _527));  // [sem: _3__36__0__0__g_normalDepthHalf_gather]
    _723 = min(1.0f, ((((float)((uint)((uint)(_704.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _724 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_704.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _725 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_704.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _727 = rsqrt(dot(float3(_723, _724, _725), float3(_723, _724, _725)));  // [sem: invLength]
    _731 = float(_521);
    _732 = float(_522);
    _733 = float(_523);
    _749 = min(1.0f, ((((float)((uint)((uint)(_704.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _750 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_704.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _751 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_704.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _753 = rsqrt(dot(float3(_749, _750, _751), float3(_749, _750, _751)));  // [sem: invLength]
    _772 = min(1.0f, ((((float)((uint)((uint)(_704.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _773 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_704.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _774 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_704.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _776 = rsqrt(dot(float3(_772, _773, _774), float3(_772, _773, _774)));  // [sem: invLength]
    _795 = min(1.0f, ((((float)((uint)((uint)(_704.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _796 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_704.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _797 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_704.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _799 = rsqrt(dot(float3(_795, _796, _797), float3(_795, _796, _797)));  // [sem: invLength]
    _804 = (_117 == 29);
    _805 = select(_804, 8192.0f, 256.0f);
    _818 = exp2(log2(saturate(dot(float3(_731, _732, _733), float3((_727 * _723), (_727 * _724), (_727 * _725))))) * _805);
    _819 = exp2(log2(saturate(dot(float3(_731, _732, _733), float3((_753 * _749), (_753 * _750), (_753 * _751))))) * _805);
    _820 = exp2(log2(saturate(dot(float3(_731, _732, _733), float3((_776 * _772), (_776 * _773), (_776 * _774))))) * _805);
    _821 = exp2(log2(saturate(dot(float3(_731, _732, _733), float3((_799 * _795), (_799 * _796), (_799 * _797))))) * _805);
    _826 = 1.0f / max(1e-06f, (((_819 + _818) + _820) + _821));
    _829 = ((select(or((_557 > 1e+06f), (_583 > _646)), 0.0f, exp2(_648 * _583)) * ((float)((bool)(!(_675 ^ or(((_535 & 126) == 66), (_587 == 52))))))) * _818) * _826;
    _832 = ((select(or((_558 > 1e+06f), (_584 > _646)), 0.0f, exp2(_648 * _584)) * ((float)((bool)(!(_675 ^ or(((_539 & 126) == 66), (_588 == 52))))))) * _819) * _826;
    _835 = ((select(or((_559 > 1e+06f), (_585 > _646)), 0.0f, exp2(_648 * _585)) * ((float)((bool)(!(_675 ^ or(((_543 & 126) == 66), (_589 == 52))))))) * _820) * _826;
    _838 = ((select(or((_560 > 1e+06f), (_586 > _646)), 0.0f, exp2(_648 * _586)) * ((float)((bool)(!(_675 ^ or(((_547 & 126) == 66), (_590 == 52))))))) * _821) * _826;
    if (_804) {
      _869 = abs(((((float)((int)(_99))) * 0.5f) + -0.25f) - ((float)((int)(_524))));
      _870 = abs(((((float)((int)(_101))) * 0.5f) + -0.25f) - ((float)((int)(_525))));
    } else {
      _858 = _frameNumber.x;
      _869 = (((float)((uint)((uint)((uint)((uint)(_99)) - (uint)((uint)((uint)(_524)) << 1)) - (uint)((uint)(_858 & 1))))) * 0.5f);
      _870 = (((float)((uint)((uint)((uint)((uint)(_101)) - (uint)((uint)((uint)(_525)) << 1)) - (uint)((uint)(((uint)((uint)(_858)) >> 1) & 1))))) * 0.5f);
    }
    _871 = saturate(_869);  // [sem: _869_sat]
    _872 = saturate(_870);  // [sem: _870_sat]
    _873 = 1.0f - _871;
    _874 = 1.0f - _872;
    _875 = _874 * _873;
    _876 = _874 * _871;
    _877 = _873 * _872;
    _878 = _872 * _871;
    _887 = and((_117 != 29), and((_838 == 0.0f), and((_835 == 0.0f), and((_829 == 0.0f), (_832 == 0.0f)))));
    _904 = saturate(_875 * select(_887, ((float)((bool)(_557 < 1e+06f))), _829));  // [sem: expr_sat]
    _905 = saturate(_876 * select(_887, ((float)((bool)(_558 < 1e+06f))), _832));  // [sem: expr_sat]
    _906 = saturate(_877 * select(_887, ((float)((bool)(_559 < 1e+06f))), _835));  // [sem: expr_sat]
    _907 = saturate(_878 * select(_887, ((float)((bool)(_560 < 1e+06f))), _838));  // [sem: expr_sat]
    _908 = dot(float4(_904, _905, _906, _907), float4(1.0f, 1.0f, 1.0f, 1.0f));
    _909 = max(0.0f, _908);
    _914 = saturate(_904 / _909);  // [sem: expr_sat]
    _915 = saturate(_905 / _909);  // [sem: expr_sat]
    _916 = saturate(_906 / _909);  // [sem: expr_sat]
    _917 = saturate(_907 / _909);  // [sem: expr_sat]
    _921 = (float)((bool)(and(or(or(or((_590 == 40), or((_590 == 6), or((_590 == 107), ((uint)((int)(_590) + (int)(-12)) < (uint)9)))), or(or((_589 == 40), or((_589 == 6), or((_589 == 107), ((uint)((int)(_589) + (int)(-12)) < (uint)9)))), or(or((_587 == 40), or((_587 == 6), or((_587 == 107), ((uint)((int)(_587) + (int)(-12)) < (uint)9)))), or((_588 == 40), or((_588 == 6), or((_588 == 107), ((uint)((int)(_588) + (int)(-12)) < (uint)9))))))), _638), (_908 < 0.0001f))));
    _930 = ((_875 - _914) * _921) + _914;
    _931 = ((_876 - _915) * _921) + _915;
    _932 = ((_877 - _916) * _921) + _916;
    _933 = ((_878 - _917) * _921) + _917;
    _935 = __3__36__0__0__g_diffuseResult.Load(int3(_524, _525, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _945 = (uint)((uint)(_524)) + (uint)(1);
    _946 = __3__36__0__0__g_diffuseResult.Load(int3(_945, _525, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _959 = (uint)((uint)(_525)) + (uint)(1);
    _960 = __3__36__0__0__g_diffuseResult.Load(int3(_524, _959, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _973 = __3__36__0__0__g_diffuseResult.Load(int3(_945, _959, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _987 = __3__36__0__0__g_specularResult.Load(int3(_524, _525, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _994 = __3__36__0__0__g_specularResult.Load(int3(_945, _525, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _1004 = __3__36__0__0__g_specularResult.Load(int3(_524, _959, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _1014 = __3__36__0__0__g_specularResult.Load(int3(_945, _959, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _1031 = or(((uint)((int)(_117) + (int)(-27)) < (uint)2), or((_117 == 26), or(((uint)((int)(_117) + (int)(-105)) < (uint)2), _186)));
    _1033 = (_109 * 2.0f) + -1.0f;
    _1035 = 1.0f - (_110 * 2.0f);
    _1037 = _invViewProjRelative[0].x;
    _1038 = _invViewProjRelative[1].x;
    _1039 = _invViewProjRelative[2].x;
    _1040 = _invViewProjRelative[3].x;
    _1042 = _invViewProjRelative[0].y;
    _1043 = _invViewProjRelative[1].y;
    _1044 = _invViewProjRelative[2].y;
    _1045 = _invViewProjRelative[3].y;
    _1047 = _invViewProjRelative[0].z;
    _1048 = _invViewProjRelative[1].z;
    _1049 = _invViewProjRelative[2].z;
    _1050 = _invViewProjRelative[3].z;
    _1052 = _invViewProjRelative[0].w;
    _1053 = _invViewProjRelative[1].w;
    _1054 = _invViewProjRelative[2].w;
    _1055 = _invViewProjRelative[3].w;
    _1071 = mad(_1050, _120, mad(_1045, _1035, (_1040 * _1033))) + _1055;
    _1072 = (mad(_1047, _120, mad(_1042, _1035, (_1037 * _1033))) + _1052) / _1071;
    _1073 = (mad(_1048, _120, mad(_1043, _1035, (_1038 * _1033))) + _1053) / _1071;
    _1074 = (mad(_1049, _120, mad(_1044, _1035, (_1039 * _1033))) + _1054) / _1071;
    _1076 = rsqrt(dot(float3(_1072, _1073, _1074), float3(_1072, _1073, _1074)));  // [sem: invLength]
    _1077 = _1076 * _1072;
    _1078 = _1076 * _1073;
    _1079 = _1076 * _1074;
    _1080 = (_117 == 33);
    _1082 = (_117 == 53);
    _1086 = (_117 == 54);
    if (or(or(_1086, or((_207 == 64), or(_1082, or(_1080, _675)))), or((_117 == 55), _1031))) {
      _1093 = __3__36__0__0__g_character.Load(int3(_99, _101, 0));  // [sem: _3__36__0__0__g_character_load]
      _1099 = _1093.x;  // [sem: _3__36__0__0__g_character_load_derived]
      _1100 = _1093.y;  // [sem: _3__36__0__0__g_character_load_derived]
      _1101 = _1093.z;  // [sem: _3__36__0__0__g_character_load_derived]
      _1102 = _1093.w;  // [sem: _3__36__0__0__g_character_load_derived]
    } else {
      _1099 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _1100 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _1101 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _1102 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
    }
    bool __defer_1098_1118 = false;
    if (!_1080) {
      if (_1082) {
        if ((((int)((uint)((_1101 * 255.0f) + 0.5f))) & 224) == 0) {
          _1145 = 51;
          _1146 = _520;
          _1147 = 0.0f;
          _1148 = 0.0f;
          _1149 = 0.0f;
          _1150 = 0.0f;
        } else {
          __defer_1098_1118 = true;
        }
      } else {
        if (_1086) {
          if ((((int)((uint)((_1101 * 255.0f) + 0.5f))) & 127) == 0) {
            _1145 = 51;
            _1146 = _520;
            _1147 = 0.0f;
            _1148 = 0.0f;
            _1149 = 0.0f;
            _1150 = 0.0f;
          } else {
            _1145 = 54;
            _1146 = _520;
            _1147 = 0.0f;
            _1148 = 0.0f;
            _1149 = 0.0f;
            _1150 = 0.0f;
          }
        } else {
          _1145 = _117;
          _1146 = _520;
          _1147 = 0.0f;
          _1148 = 0.0f;
          _1149 = 0.0f;
          _1150 = 0.0f;
        }
      }
    } else {
      __defer_1098_1118 = true;
    }
    if (__defer_1098_1118) {
      _1121 = (uint)((_1101 * 255.0f) + 0.5f);
      _1123 = ((uint)((uint)(_1121)) >> 5) & 7;
      if (!(_1123 == 0)) {
        _1130 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_1123) + (int)(1)))];
        _1131 = _1130.x;
        _1132 = _1130.y;
        _1136 = min((1.0f - _1132), _1131);
        _1137 = (((float)((uint)((uint)(_1121 & 31)))) * 0.032258064f);
        _1138 = _1132;
        _1139 = _1131;
      } else {
        _1136 = 0.0f;
        _1137 = 0.0f;
        _1138 = 0.0f;
        _1139 = 0.0f;
      }
      _1141 = _effectiveMetallicForVelvet;
      _1145 = _117;
      _1146 = (half)(half(_1141 * _1139));
      _1147 = _1136;
      _1148 = _1137;
      _1149 = _1138;
      _1150 = _1139;
    }
    _1152 = ((_1145 & 126) == 66);
    _1153 = (_1145 == 52);
    _1154 = or(_1153, _1152);
    bool __defer_1144_1220 = false;
    bool __defer_1144_1214 = false;
    bool __defer_1144_1187 = false;
    bool __defer_1144_1177 = false;
    if (_1154) {
      _1157 = _frameNumber.x;
      _1160 = (float)((uint)((uint)(((int)((uint)((uint)(_1157)) * (uint)(73))) & 127)));
      _1163 = float(_1146);
      bool __defer_1155_1176 = false;
      if (or(_1153, (_1145 == 67))) {
        if (!(_1163 > (frac(frac(dot(float2(((_1160 * 32.665f) + _102), ((_1160 * 11.815f) + _103)), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 0.2f))) {
          if (_1153) {
            _1188 = 1.0f;
            __defer_1144_1187 = true;
          } else {
            __defer_1155_1176 = true;
          }
        } else {
          _1592 = _1163;
          _1593 = 0.0h;
          _1594 = _731;
          _1595 = _732;
          _1596 = _733;
          _1597 = 51;
          _1598 = 0.0f;
          _1599 = 0.0f;
          _1600 = 0.0f;
        }
      } else {
        __defer_1155_1176 = true;
      }
      if (__defer_1155_1176) {
        if (_1152) {
          _1215 = _1163;
          _1216 = 0.0h;
          _1217 = ((_1099 * 2.0f) + -1.0f);
          _1218 = ((_1100 * 2.0f) + -1.0f);
          _1219 = ((_1101 * 2.0f) + -1.0f);
          __defer_1144_1214 = true;
        } else {
          _1178 = _1163;
          _1179 = 0.0h;
          __defer_1144_1177 = true;
        }
      }
    } else {
      _1178 = 0.0f;
      _1179 = _1146;
      __defer_1144_1177 = true;
    }
    if (__defer_1144_1177) {
      if (_1153) {
        _1188 = _1178;
        __defer_1144_1187 = true;
      } else {
        _1215 = _1178;
        _1216 = _1179;
        _1217 = _731;
        _1218 = _732;
        _1219 = _733;
        __defer_1144_1214 = true;
      }
    }
    if (__defer_1144_1187) {
      _1191 = (_1099 * 2.0f) + -1.0f;
      _1192 = (_1100 * 2.0f) + -1.0f;
      _1194 = 1.0f - abs(_1191);
      _1195 = abs(_1192);
      _1196 = _1194 - _1195;
      if (!(_1196 >= 0.0f)) {
        _1207 = ((1.0f - _1195) * select((_1191 >= 0.0f), 1.0f, -1.0f));
        _1208 = (_1194 * select((_1192 >= 0.0f), 1.0f, -1.0f));
      } else {
        _1207 = _1191;
        _1208 = _1192;
      }
      _1210 = rsqrt(dot(float3(_1207, _1208, _1196), float3(_1207, _1208, _1196)));  // [sem: invLength]
      _1221 = _1188;
      _1222 = 0.0h;
      _1223 = (_1210 * _1207);
      _1224 = (_1210 * _1208);
      _1225 = (_1210 * _1196);
      __defer_1144_1220 = true;
    }
    if (__defer_1144_1214) {
      if (_1154) {
        _1221 = _1215;
        _1222 = _1216;
        _1223 = _1217;
        _1224 = _1218;
        _1225 = _1219;
        __defer_1144_1220 = true;
      } else {
        _1592 = _1215;
        _1593 = _1216;
        _1594 = _1217;
        _1595 = _1218;
        _1596 = _1219;
        _1597 = _1145;
        _1598 = 0.0f;
        _1599 = 0.0f;
        _1600 = 0.0f;
      }
    }
    if (__defer_1144_1220) {
      _1227 = _renderParams.z;
      if (!(_1227 > 0.0f)) {
        _1231 = _renderParams2.y;
        if (!(_1231 > 0.0f)) {
          _1237 = (half)(saturate((half)(_277 + 0.15002441h)));
        } else {
          _1237 = _277;
        }
      } else {
        _1237 = _277;
      }
      _1238 = float(_1237);
      _1239 = float(_307);
      _1240 = float(_308);
      _1241 = float(_309);
      _1242 = -0.0f - _1077;
      _1243 = -0.0f - _1078;
      _1244 = -0.0f - _1079;
      _1246 = _bevelParams.y;
      if (_1153) {
        _1250 = _globalLightParams.z;
        _1254 = _globalLightParams.w;
        _1259 = (((asfloat(_1250) * _1238) + _1246) + (asfloat(_1254) * float(_276)));
      } else {
        _1259 = _1246;
      }
      _1260 = dot(float3(_1223, _1224, _1225), float3(_1242, _1243, _1244));
      _1264 = _1242 - (_1260 * _1223);
      _1265 = _1243 - (_1260 * _1224);
      _1266 = _1244 - (_1260 * _1225);
      _1267 = dot(float3(_1264, _1265, _1266), float3(_1264, _1265, _1266));
      _1271 = rsqrt((_1267 * _1267) + 0.0001f) * _1267;
      _1277 = _debugNormal.y;
      _1279 = _1238 * _1238;
      _1281 = _variableRateShadingParams.z;
      _1283 = saturate(_1281 * _1279);  // [sem: expr_sat]
      _1284 = _variableRateShadingParams.w;
      _1286 = saturate(_1284 * _1279);  // [sem: expr_sat]
      _1287 = log2(_1239);
      _1288 = log2(_1240);
      _1289 = log2(_1241);
      _1293 = _1260 * 2.0f;
      _1294 = _1293 - _1259;
      _1305 = (1.3870968f - (_1271 * 0.516129f)) * sqrt(saturate((_1271 * 0.5f) + 0.5f));
      _1310 = 1.0f - sqrt(saturate(1.0f - (_1305 * _1305)));
      _1311 = _1310 * _1310;
      _1315 = 0.9534794f - ((_1311 * _1311) * (_1310 * 0.9534794f));
      _1316 = _1305 * 0.6451613f;
      _1320 = sqrt(1.0f - (_1316 * _1316)) * 0.5f;
      _1332 = ((_1315 * _1315) * (exp2((((_1294 * _1294) * -0.5f) / (_1283 * _1283)) * 1.442695f) / (_1283 * 2.5066283f))) * exp2(-5.741926f - (_1271 * 5.265837f));
      _1336 = _1293 - (_1277 * _1259);
      _1358 = ((exp2((((_1336 * _1336) * -0.5f) / (_1286 * _1286)) * 1.442695f) / (_1286 * 2.5066283f)) * 0.06511277f) * exp2((_1271 * 24.525816f) + -24.208424f);
      _1368 = min(0.0f, (-0.0f - ((_1332 * exp2(_1320 * _1287)) + (_1358 * exp2(log2(exp2(_1287)) * 0.8f)))));
      _1369 = min(0.0f, (-0.0f - ((_1332 * exp2(_1320 * _1288)) + (_1358 * exp2(log2(exp2(_1288)) * 0.8f)))));
      _1370 = min(0.0f, (-0.0f - ((_1332 * exp2(_1320 * _1289)) + (_1358 * exp2(log2(exp2(_1289)) * 0.8f)))));
      _1379 = saturate(abs(dot(float3(_1242, _1243, _1244), float3(_1223, _1224, _1225))));  // [sem: expr_sat]
      // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
      _1388 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1379, _1238, saturate(sqrt(exp2(_1287 * 1.5f)))), 0.0f);
      // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
      _1391 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1379, _1238, saturate(sqrt(exp2(_1288 * 1.5f)))), 0.0f);
      // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
      _1394 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1379, _1238, saturate(sqrt(exp2(_1289 * 1.5f)))), 0.0f);
      _1399 = min(0.99f, _1388.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _1400 = min(0.99f, _1391.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _1401 = min(0.99f, _1394.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _1402 = min(0.99f, _1388.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _1403 = min(0.99f, _1391.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _1404 = min(0.99f, _1394.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
      _1405 = _1399 * _1399;
      _1406 = _1400 * _1400;
      _1407 = _1401 * _1401;
      _1408 = _1402 * _1402;
      _1409 = _1403 * _1403;
      _1410 = _1404 * _1404;
      _1411 = _1408 * _1402;
      _1412 = _1409 * _1403;
      _1413 = _1410 * _1404;
      _1414 = 1.0f - _1405;
      _1415 = 1.0f - _1406;
      _1416 = 1.0f - _1407;
      _1426 = _1414 * _1414;
      _1427 = _1415 * _1415;
      _1428 = _1416 * _1416;
      _1429 = _1426 * _1414;
      _1430 = _1427 * _1415;
      _1431 = _1428 * _1416;
      _1439 = min(max(_1238, 0.18f), 0.6f);
      _1440 = _1439 * _1439;
      _1441 = _1440 * 0.25f;
      _1442 = _1440 * 4.0f;
      _1444 = (_1400 + _1399) + _1401;
      _1445 = _1399 / _1444;
      _1446 = _1400 / _1444;
      _1447 = _1401 / _1444;
      _1448 = dot(float3(_1440, _1441, _1442), float3(_1445, _1446, _1447));
      _1449 = _1448 * _1448;
      _1450 = asin(min(max(_1260, -1.0f), 1.0f));
      _1451 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_1445, _1446, _1447));
      _1461 = _1451 * _1451;
      _1484 = (_1403 + _1402) + _1404;
      _1488 = dot(float3(_1440, _1441, _1442), float3((_1402 / _1484), (_1403 / _1484), (_1404 / _1484)));
      _1492 = sqrt((_1488 * _1488) + (_1449 * 2.0f));
      _1510 = (_1488 * 3.0f) + (_1448 * 2.0f);
      _1517 = (((_1411 + _1402) * ((_1405 * 0.7f) + 1.0f)) * _1492) / ((_1510 * _1411) + _1402);
      _1518 = (((_1412 + _1403) * ((_1406 * 0.7f) + 1.0f)) * _1492) / ((_1510 * _1412) + _1403);
      _1519 = (((_1413 + _1404) * ((_1407 * 0.7f) + 1.0f)) * _1492) / ((_1510 * _1413) + _1404);
      _1528 = _1450 - (((_1461 * (((_1405 * 4.0f) * _1408) + (_1426 * 2.0f))) * (1.0f - ((_1408 * 2.0f) / _1426))) / _1429);
      _1535 = _1450 - (((_1461 * (((_1406 * 4.0f) * _1409) + (_1427 * 2.0f))) * (1.0f - ((_1409 * 2.0f) / _1427))) / _1430);
      _1542 = _1450 - (((_1461 * (((_1407 * 4.0f) * _1410) + (_1428 * 2.0f))) * (1.0f - ((_1410 * 2.0f) / _1428))) / _1431);
      _1570 = exp2((((_1450 * _1450) * -0.5f) / _1449) * 1.442695f) * 0.7f;
      _1571 = ((((((_1411 * _1405) / _1429) + ((_1402 * _1405) / _1414)) * 4.3982296f) * exp2((((_1528 * _1528) * -0.5f) / ((_1517 * _1517) + _1449)) * 1.442695f)) + ((((_1388.x + _1368) * 0.25f) - _1368) * 6.2831855f)) * _1570;
      _1572 = ((((((_1412 * _1406) / _1430) + ((_1403 * _1406) / _1415)) * 4.3982296f) * exp2((((_1535 * _1535) * -0.5f) / ((_1518 * _1518) + _1449)) * 1.442695f)) + ((((_1391.x + _1369) * 0.25f) - _1369) * 6.2831855f)) * _1570;
      _1573 = ((((((_1413 * _1407) / _1431) + ((_1404 * _1407) / _1416)) * 4.3982296f) * exp2((((_1542 * _1542) * -0.5f) / ((_1519 * _1519) + _1449)) * 1.442695f)) + ((((_1394.x + _1370) * 0.25f) - _1370) * 6.2831855f)) * _1570;
      if (!(_1145 == 67)) {
        _1578 = max(0.1f, _1221);
      } else {
        _1578 = 1.0f;
      }
      _1592 = _1221;
      _1593 = _1222;
      _1594 = _1223;
      _1595 = _1224;
      _1596 = _1225;
      _1597 = _1145;
      _1598 = max(0.01f, ((_1578 * (_1239 - _1571)) + _1571));
      _1599 = max(0.01f, ((_1578 * (_1240 - _1572)) + _1572));
      _1600 = max(0.01f, ((_1578 * (_1241 - _1573)) + _1573));
    }
    _1607 = -0.0f - min(0.0f, (-0.0f - ((((float(_935.x) * _930) + (float(_946.x) * _931)) + (float(_960.x) * _932)) + (float(_973.x) * _933))));
    _1608 = -0.0f - min(0.0f, (-0.0f - ((((float(_935.y) * _930) + (float(_946.y) * _931)) + (float(_960.y) * _932)) + (float(_973.y) * _933))));
    _1609 = -0.0f - min(0.0f, (-0.0f - ((((float(_935.z) * _930) + (float(_946.z) * _931)) + (float(_960.z) * _932)) + (float(_973.z) * _933))));
    _1611 = __3__36__0__0__g_sceneAO.Load(int3(_524, _525, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1618 = __3__36__0__0__g_sceneAO.Load(int3(_945, _525, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1627 = __3__36__0__0__g_sceneAO.Load(int3(_524, _959, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1636 = __3__36__0__0__g_sceneAO.Load(int3(_945, _959, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1643 = (((float(_1618.x) * _931) + (float(_1611.x) * _930)) + (float(_1627.x) * _932)) + (float(_1636.x) * _933);
    bool __defer_1591_1652 = false;
    if ((uint)_1597 > (uint)11) {
      _1650 = ((uint)_1597 < (uint)19);
      if (!((uint)_1597 < (uint)20)) {
        _1653 = _1650;
        __defer_1591_1652 = true;
      } else {
        _1656 = _1650;
        _1657 = true;
      }
    } else {
      if (!((uint)_1597 > (uint)10)) {
        _1653 = false;
        __defer_1591_1652 = true;
      } else {
        _1656 = false;
        _1657 = true;
      }
    }
    if (__defer_1591_1652) {
      _1656 = _1653;
      _1657 = (_1597 == 107);
    }
    _1662 = (_1597 == 65);
    _1663 = or(_1662, or(_1656, or((_1597 == 96), _1657)));
    _1666 = select(_1663, float(_1593), 0.0f);
    _1668 = ((uint)(_1597 & 24) > (uint)23);
    if (_1668) {
      _1670 = (_1597 == 29);
      if (_1670) {
        _1675 = float(saturate(_277));
      } else {
        _1675 = 0.0f;
      }
      _1677 = (uint)((half)(_276 * 255.0h));
      if (_185) {
        _1686 = select(((_1677 & 128) != 0), 1.0f, 0.0f);
        _1687 = (((float)((uint)((uint)(_1677 & 127)))) * 0.007874016f);
      } else {
        _1686 = 0.0f;
        _1687 = 0.0f;
      }
      _1688 = half(_1687);
      _1692 = (_1688 > 0.99902344h);
      _1697 = _1688;
      _1698 = (half)(select(or((_1597 == 24), _1670), 0.010002136f, _277));
      _1699 = (half)(select(_1692, 1.0f, _307));
      _1700 = (half)(select(_1692, 1.0f, _308));
      _1701 = (half)(select(_1692, 1.0f, _309));
      _1702 = _1686;
      _1703 = _1675;
    } else {
      _1697 = (half)(select(_1663, 0.0f, _1593));
      _1698 = _277;
      _1699 = _307;
      _1700 = _308;
      _1701 = _309;
      _1702 = 0.0f;
      _1703 = 0.0f;
    }
    // RenoDX: >>> [Patch: FoliageColorCorrect] [Version: 1.16.00]
    // Description: Applies RenoDX foliage color shaping to foliage stencil materials (stencil ids
    //              12..18) right after the shader has resolved the direct-diffuse base color for the
    //              pixel. Vanilla foliage albedo reads flat and yellow-green under strong sun, so the
    //              helper re-balances hue and saturation. The shadow-map visibility term from
    //              g_sceneShadowColor is passed in so foliage that is shadowed is not pushed through
    //              the fully sunlit shaping curve, which would otherwise make shaded leaves glow.
    //              Gated by FOLIAGE_COLOR_CORRECT; at 0 the block does not execute.
    if (FOLIAGE_COLOR_CORRECT > 0.0f && ((uint)(_117 - 12) < 7u)) {
      float3 _rndx_fcBaseColor = float3(float(_1699), float(_1700), float(_1701));
      half4 _rndx_fcShadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_99, _101, 0));
      float _rndx_fcShadowVis = saturate(dot(float3(_rndx_fcShadow.xyz), float3(0.2126f, 0.7152f, 0.0722f)));
      float3 _rndx_fcCorrected = FoliageColorCorrect(_rndx_fcBaseColor, _sunDirection.xyz, _rndx_fcShadowVis, float3(1.0f, 1.0f, 1.0f));
      float3 _rndx_fscColor = FoliageSelectiveColor(_rndx_fcCorrected);
      _1699 = half(_rndx_fscColor.x);
      _1700 = half(_rndx_fscColor.y);
      _1701 = half(_rndx_fscColor.z);
    }
    // RenoDX: <<< [Patch: FoliageColorCorrect]
    _1704 = _1597 & -2;
    _1705 = (_1704 == 66);
    _1706 = (_1597 == 52);
    _1707 = or(_1706, _1705);
    _1708 = -0.0f - _1077;
    _1709 = -0.0f - _1078;
    _1710 = -0.0f - _1079;
    _1711 = dot(float3(_1708, _1709, _1710), float3(_731, _732, _733));
    if (_1707) {
      _1715 = abs(_1711);
    } else {
      _1715 = _1711;
    }
    _1716 = saturate(_1715);  // [sem: _1715_sat]
    _1717 = _115.x & 128;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _1718 = (_1717 == 0);
    if (_1718) {
      bool __defer_1719_1735 = false;
      if ((uint)_117 > (uint)50) {
        if (!or(((_115.x & 125) == 105), ((uint)_117 < (uint)68))) {
          __defer_1719_1735 = true;
        } else {
          _1738 = true;
        }
      } else {
        if ((uint)_117 > (uint)10) {
          if ((uint)_117 < (uint)20) {
            if (_207 == 14) {
              __defer_1719_1735 = true;
            } else {
              _1738 = true;
            }
          } else {
            if (!((_115.x & 125) == 105)) {
              __defer_1719_1735 = true;
            } else {
              _1738 = true;
            }
          }
        } else {
          __defer_1719_1735 = true;
        }
      }
      if (__defer_1719_1735) {
        _1738 = (_117 == 98);
      }
    } else {
      _1738 = true;
    }
    [branch]
    if (_1668) {
      _1747 = (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(_99, _101, 0)))).x) & 16777215)))) * 5.960465e-08f);
    } else {
      _1747 = _112.x;
    }
    _1749 = _projToPrevProj[0].x;
    _1750 = _projToPrevProj[1].x;
    _1751 = _projToPrevProj[3].x;
    _1753 = _projToPrevProj[0].y;
    _1754 = _projToPrevProj[1].y;
    _1755 = _projToPrevProj[3].y;
    _1757 = _projToPrevProj[0].z;
    _1758 = _projToPrevProj[1].z;
    _1759 = _projToPrevProj[3].z;
    _1761 = _projToPrevProj[0].w;
    _1762 = _projToPrevProj[1].w;
    _1763 = _projToPrevProj[3].w;
    _1775 = mad(_1759, _1747, mad(_1755, _1035, (_1751 * _1033))) + _1763;
    if (_1738) {
      _1782 = __3__36__0__0__g_velocity.Load(int3(_99, _101, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1788 = (_1782.x * 2.0f);
      _1789 = (_1782.y * 2.0f);
    } else {
      _1788 = (((mad(_1757, _1747, mad(_1753, _1035, (_1749 * _1033))) + _1761) / _1775) - _1033);
      _1789 = (((mad(_1758, _1747, mad(_1754, _1035, (_1750 * _1033))) + _1762) / _1775) - _1035);
    }
    _1791 = _552 / max(1e-07f, _1747);
    _1794 = (_1788 * 0.5f) + _109;
    _1795 = _110 - (_1789 * 0.5f);
    _1803 = select(or(or((_1794 < 0.0f), (_1794 > 1.0f)), or((_1795 < 0.0f), (_1795 > 1.0f))), 1.0f, 0.0f);
    _1805 = _bufferSizeAndInvSize.x;
    _1806 = _bufferSizeAndInvSize.y;
    _1809 = (_1805 * _1794) + -0.5f;
    _1810 = (_1806 * _1795) + -0.5f;
    _1813 = (int)(floor(_1809));
    _1814 = (int)(floor(_1810));
    _1815 = (float)((int)(_1813));
    _1816 = (float)((int)(_1814));
    _1819 = _bufferSizeAndInvSize.z;
    _1820 = _bufferSizeAndInvSize.w;
    _1821 = (_1815 + 0.5f) * _1819;
    _1822 = (_1816 + 0.5f) * _1820;
    _1824 = __3__36__0__0__g_depthOpaquePrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1821, _1822));  // [sem: _3__36__0__0__g_depthOpaquePrev_gather]
    _1847 = mad(((uint)((uint)(_1824.w)) >> 24), 16777216, mad(((uint)((uint)(_1824.z)) >> 24), 65536, mad(((uint)((uint)(_1824.y)) >> 24), 256, ((uint)((uint)(_1824.x)) >> 24))));
    if (_1718) {
      bool __defer_1848_1866 = false;
      if ((uint)_117 > (uint)50) {
        if (!or((_117 == 98), or(((_115.x & 125) == 105), ((uint)_117 < (uint)68)))) {
          __defer_1848_1866 = true;
        } else {
          _1877 = 0.0f;
        }
      } else {
        if ((uint)_117 > (uint)10) {
          if ((uint)_117 < (uint)20) {
            if (_207 == 14) {
              __defer_1848_1866 = true;
            } else {
              _1877 = 0.0f;
            }
          } else {
            if (!((_115.x & 125) == 105)) {
              __defer_1848_1866 = true;
            } else {
              _1877 = 0.0f;
            }
          }
        } else {
          __defer_1848_1866 = true;
        }
      }
      if (__defer_1848_1866) {
        _1868 = _diffViewPosAccurate.x;
        _1869 = _diffViewPosAccurate.y;
        _1870 = _diffViewPosAccurate.z;
        _1872 = _viewDir.x;
        _1873 = _viewDir.y;
        _1874 = _viewDir.z;
        _1877 = dot(float3(_1872, _1873, _1874), float3(_1868, _1869, _1870));
      }
    } else {
      _1877 = 0.0f;
    }
    _1883 = _screenPercentage.x;
    _1884 = _screenPercentage.y;
    _1885 = _1883 * 2.0f;
    _1886 = _1885 * abs(_109 + -0.5f);
    _1887 = _1884 * 2.0f;
    _1888 = _1887 * abs(_110 + -0.5f);
    _1892 = sqrt(dot(float2(_1886, _1888), float2(_1886, _1888)) + 1.0f) * _1791;
    _1909 = _1885 * abs(_1794 + -0.5f);
    _1910 = _1887 * abs(_1795 + -0.5f);
    _1913 = sqrt(dot(float2(_1909, _1910), float2(_1909, _1910)) + 1.0f);
    _1928 = or(_638, ((uint)((int)(_1597) + (int)(-97)) < (uint)2));
    _1930 = _1791 * _1791;
    _1932 = (_1930 * select(_1928, 0.5f, 0.2f)) + 1.0f;
    _1936 = ((uint)((int)(_1597) + (int)(-51)) < (uint)17);
    if (_1936) {
      _1939 = _diffViewPosAccurate.x;
      _1940 = _diffViewPosAccurate.y;
      _1941 = _diffViewPosAccurate.z;
      _1955 = (1000.0f - (saturate((float)((bool)((sqrt(((_1939 * _1939) + (_1940 * _1940)) + (_1941 * _1941)) * 50.0f) > 1.0f))) * 875.0f));
    } else {
      _1955 = 50.0f;
    }
    _1961 = select(_1936, 0.0f, ((_573 * 0.1f) * max(0.0f, (_1791 + -1.0f))));
    _1966 = max(0.0f, (abs(_1892 - (_1913 * ((_552 / max(1e-07f, (((float)((uint)((uint)(_1824.x & 16777215)))) * 5.960465e-08f))) - _1877))) - _1961));
    _1967 = max(0.0f, (abs(_1892 - (_1913 * ((_552 / max(1e-07f, (((float)((uint)((uint)(_1824.y & 16777215)))) * 5.960465e-08f))) - _1877))) - _1961));
    _1968 = max(0.0f, (abs(_1892 - (_1913 * ((_552 / max(1e-07f, (((float)((uint)((uint)(_1824.z & 16777215)))) * 5.960465e-08f))) - _1877))) - _1961));
    _1969 = max(0.0f, (abs(_1892 - (_1913 * ((_552 / max(1e-07f, (((float)((uint)((uint)(_1824.w & 16777215)))) * 5.960465e-08f))) - _1877))) - _1961));
    _1970 = _1966 * _1966;
    _1971 = _1967 * _1967;
    _1972 = _1968 * _1968;
    _1973 = _1969 * _1969;
    _1975 = (-1.442695f / ((_1930 * 0.1f) + 1.0f)) * select(_1928, 0.2f, _1955);
    _1988 = select((_1970 > _1932), 0.0f, exp2(_1975 * _1970));
    _1989 = select((_1971 > _1932), 0.0f, exp2(_1971 * _1975));
    _1990 = select((_1972 > _1932), 0.0f, exp2(_1972 * _1975));
    _1991 = select((_1973 > _1932), 0.0f, exp2(_1973 * _1975));
    if (!_1668) {
      _1993 = _1847 & 127;
      _1994 = _1847 & 32512;
      _1995 = _1847 & 8323072;
      _1996 = _1847 & 2130706432;
      _2018 = ((uint)((int)(_1993) + (int)(-51)) < (uint)17);
      _2020 = ((uint)((uint)(_1847)) >> 8) & 127;
      _2022 = ((uint)((int)(_2020) + (int)(-51)) < (uint)17);
      _2024 = ((uint)((uint)(_1847)) >> 16) & 127;
      _2026 = ((uint)((int)(_2024) + (int)(-51)) < (uint)17);
      _2028 = ((uint)((uint)(_1847)) >> 24) & 127;
      _2030 = ((uint)((int)(_2028) + (int)(-51)) < (uint)17);
      _2043 = ((uint)((int)(_117) + (int)(-51)) < (uint)17);
      _2045 = or((_1717 != 0), _2043);
      _2054 = (_1597 == 6);
      _2076 = ((uint)((int)(_1597) + (int)(-105)) < (uint)3);
      _2134 = (_1988 * ((float)((bool)(and(or(_675, and((_1993 != 52), ((_1847 & 126) != 66))), (!or((_2045 ^ or(((_1847 & 128) != 0), _2018)), or((_2054 ^ (_1993 == 6)), or((_2043 ^ _2018), (_2076 ^ or((_1993 == 107), ((uint)((int)(_1993) + (int)(-105)) < (uint)2))))))))))));
      _2135 = (_1989 * ((float)((bool)(and(or(_675, and((_1994 != 13312), ((_1847 & 32256) != 16896))), (!or((_2045 ^ or(((_1847 & 32768) != 0), _2022)), or((_2054 ^ (_1994 == 1536)), or((_2043 ^ _2022), (_2076 ^ or(((_1847 & 32000) == 26880), (_1994 == 27136))))))))))));
      _2136 = (_1990 * ((float)((bool)(and(or(_675, and((_1995 != 3407872), ((_1847 & 8257536) != 4325376))), (!or((_2045 ^ or(((_1847 & 8388608) != 0), _2026)), or((_2054 ^ (_1995 == 393216)), or((_2043 ^ _2026), (_2076 ^ or(((_1847 & 8192000) == 6881280), (_1995 == 6946816))))))))))));
      _2137 = (_1991 * ((float)((bool)(and(or(_675, and((_1996 != 872415232), ((_1847 & 2113929216) != 1107296256))), (!or((_2045 ^ or(((int)_1847 < (int)0), _2030)), or((_2054 ^ (_1996 == 100663296)), or((_2043 ^ _2030), (_2076 ^ or(((_1847 & 2097152000) == 1761607680), (_1996 == 1778384896))))))))))));
      _2138 = ((int)(uint)((int)(or(or((_1996 == 671088640), ((uint)((int)(_2028) + (int)(-12)) < (uint)9)), or(or((_1995 == 2621440), ((uint)((int)(_2024) + (int)(-12)) < (uint)9)), or(or((_1993 == 40), ((uint)((int)(_1993) + (int)(-12)) < (uint)9)), or((_1994 == 10240), ((uint)((int)(_2020) + (int)(-12)) < (uint)9))))))));
    } else {
      _2134 = _1988;
      _2135 = _1989;
      _2136 = _1990;
      _2137 = _1991;
      _2138 = 0;
    }
    _2140 = __3__36__0__0__g_sceneNormalPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1821, _1822));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather]
    _2159 = min(1.0f, ((((float)((uint)((uint)(_2140.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2160 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2140.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2161 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2140.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2163 = rsqrt(dot(float3(_2159, _2160, _2161), float3(_2159, _2160, _2161)));  // [sem: invLength]
    _2168 = saturate(dot(float3(_731, _732, _733), float3((_2163 * _2159), (_2163 * _2160), (_2163 * _2161))));  // [sem: expr_sat]
    _2183 = min(1.0f, ((((float)((uint)((uint)(_2140.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2184 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2140.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2185 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2140.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2187 = rsqrt(dot(float3(_2183, _2184, _2185), float3(_2183, _2184, _2185)));  // [sem: invLength]
    _2192 = saturate(dot(float3(_731, _732, _733), float3((_2187 * _2183), (_2187 * _2184), (_2187 * _2185))));  // [sem: expr_sat]
    _2207 = min(1.0f, ((((float)((uint)((uint)(_2140.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2208 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2140.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2209 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2140.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2211 = rsqrt(dot(float3(_2207, _2208, _2209), float3(_2207, _2208, _2209)));  // [sem: invLength]
    _2216 = saturate(dot(float3(_731, _732, _733), float3((_2211 * _2207), (_2211 * _2208), (_2211 * _2209))));  // [sem: expr_sat]
    _2231 = min(1.0f, ((((float)((uint)((uint)(_2140.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2232 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2140.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2233 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2140.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2235 = rsqrt(dot(float3(_2231, _2232, _2233), float3(_2231, _2232, _2233)));  // [sem: invLength]
    _2240 = saturate(dot(float3(_731, _732, _733), float3((_2235 * _2231), (_2235 * _2232), (_2235 * _2233))));  // [sem: expr_sat]
    _2243 = select(or(_1706, or(_1705, _1928)), 0.01f, 1.0f);
    _2260 = _1809 - _1815;
    _2261 = _1810 - _1816;
    _2262 = 1.0f - _2260;
    _2263 = 1.0f - _2261;
    _2268 = (_2262 * _2261) * _2134;
    _2270 = (_2261 * _2260) * _2135;
    _2272 = (_2263 * _2260) * _2136;
    _2274 = (_2263 * _2262) * _2137;
    _2276 = saturate(select(_1668, 1.0f, (pow(_2216, _2243))) * _2268);  // [sem: expr_sat]
    _2277 = saturate(select(_1668, 1.0f, (pow(_2240, _2243))) * _2270);  // [sem: expr_sat]
    _2278 = saturate(select(_1668, 1.0f, (pow(_2192, _2243))) * _2272);  // [sem: expr_sat]
    _2279 = saturate(select(_1668, 1.0f, (pow(_2168, _2243))) * _2274);  // [sem: expr_sat]
    _2282 = asint(__3__37__0__0__g_structureCounterBuffer.Load(8));
    _2283 = WaveReadLaneFirst(_2282);
    [branch]
    if (!(_2283 == 0)) {
      _2291 = (((uint)(__3__36__0__0__g_tiledManyLightsMasks.Load(int3(((int)(_99) >> 5), ((int)(_101) >> 5), 0)))).x) & 4;
      _2293 = (uint)((uint)(_2291)) >> 2;
      if (!(_2291 == 0)) {
        _2301 = max((saturate(dot(float3(_1607, _1608, _1609), float3(0.212671f, 0.71516f, 0.072169f)) * 0.01f) * 0.875f), _1803);
        _2302 = _2293;
      } else {
        _2301 = _1803;
        _2302 = _2293;
      }
    } else {
      _2301 = _1803;
      _2302 = 0;
    }
    _2304 = _temporalReprojectionParams.w;
    _2306 = _environmentLightingHistory[1].w;
    _2309 = _renderParams.y;
    _2312 = saturate(max(_2301, ((_2306 + _2304) + _2309)));  // [sem: expr_sat]
    _2313 = (uint)((uint)(_1814)) + (uint)(1);
    _2315 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1813, _2313, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2320 = (uint)((uint)(_1813)) + (uint)(1);
    _2321 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_2320, _2313, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2326 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_2320, _1814, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2331 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1813, _1814, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2336 = dot(float4(_2276, _2277, _2278, _2279), float4(1.0f, 1.0f, 1.0f, 1.0f));
    // [sem: expr_sat]
    _2345 = saturate(dot(float4(_2276, _2277, _2278, _2279), float4(float(_2315.w), float(_2321.w), float(_2326.w), float(_2331.w))) * (1.0f / max(1.0f, _2336)));
    _2350 = sqrt((_1789 * _1789) + (_1788 * _1788)) * 50.0f;
    if (_1936) {
      _2359 = saturate(1.0f - _2350);  // [sem: expr_sat]
    } else {
      _2359 = (1.0f - (saturate(_2350) * 0.5f));  // [sem: expr_sat]
    }
    _2361 = _bufferSizeAndInvSize.w;
    _2363 = max(1.0f, (_2361 * 2160.0f));
    _2366 = min(31.0f, ((_2359 * 15.0f) * _2363));
    _2367 = (_1597 == 29);
    if (_2367) {
      _2371 = min(2.0f, _2366);
    } else {
      _2371 = _2366;
    }
    _2372 = (_1597 == 24);
    _2373 = select(_2372, 1.0f, _2345);
    _2376 = __3__36__0__0__g_manyLightsMoments.SampleLevel(__3__40__0__0__g_sampler, float2(_109, _110), 0.0f);  // [sem: _3__36__0__0__g_manyLightsMoments_sampleLod]
    _2381 = saturate(_2376.w);  // [sem: expr_sat]
    _2383 = 1.0f / max(1e-06f, _2336);
    _2385 = _2383 * _2276;
    _2386 = _2383 * _2277;
    _2387 = _2383 * _2278;
    _2388 = _2383 * _2279;
    if (!((_2383 * _2336) == 0.0f)) {
      _2398 = _renderParams.z;
      _2403 = saturate(saturate(max(_2312, (1.0f / ((saturate((_2373 * _2373) * 4.0f) * _2371) + 1.0f))) + _2398));  // [sem: expr_sat]
    } else {
      _2403 = 1.0f;  // [sem: expr_sat]
    }
    _2444 = _exposure4.x;
    _2445 = 1.0f / _2444;
    _2446 = _exposure4.y;
    _2462 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2388 * float(_2331.x)) + ((_2387 * float(_2326.x)) + ((_2385 * float(_2315.x)) + (_2386 * float(_2321.x))))))) * _2446)))));
    _2463 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2388 * float(_2331.y)) + ((_2387 * float(_2326.y)) + ((_2385 * float(_2315.y)) + (_2386 * float(_2321.y))))))) * _2446)))));
    _2464 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2388 * float(_2331.z)) + ((_2387 * float(_2326.z)) + ((_2385 * float(_2315.z)) + (_2386 * float(_2321.z))))))) * _2446)))));
    bool __defer_2402_2494 = false;
    bool __defer_2402_2489 = false;
    if (_2309 == 0.0f) {
      if (_1705) {
        _2495 = _2462;
        _2496 = _2463;
        _2497 = _2464;
        _2498 = _2403;
        __defer_2402_2494 = true;
      } else {
        if (!_1706) {
          _2469 = dot(float3(_2462, _2463, _2464), float3(0.212671f, 0.71516f, 0.072169f));
          _2485 = ((min(_2469, _2376.y) / max(1e-06f, _2469)) * _2381) + saturate(1.0f - _2381);
          _2490 = saturate(((_2381 * 0.5f) * saturate(((_2376.x - _2469) * 2.0f) / max(1e-06f, _2376.x))) + _2403);  // [sem: expr_sat]
          _2491 = (_2485 * _2462);
          _2492 = (_2485 * _2463);
          _2493 = (_2485 * _2464);
        } else {
          _2490 = _2403;  // [sem: expr_sat]
          _2491 = _2462;
          _2492 = _2463;
          _2493 = _2464;
        }
        __defer_2402_2489 = true;
      }
    } else {
      _2490 = _2403;  // [sem: expr_sat]
      _2491 = _2462;
      _2492 = _2463;
      _2493 = _2464;
      __defer_2402_2489 = true;
    }
    if (__defer_2402_2489) {
      if (!_2372) {
        _2495 = _2491;
        _2496 = _2492;
        _2497 = _2493;
        _2498 = _2490;
        __defer_2402_2494 = true;
      } else {
        _2502 = _2491;
        _2503 = _2492;
        _2504 = _2493;
        _2505 = _2490;
        _2506 = 0.0f;  // [sem: expr_sat]
      }
    }
    if (__defer_2402_2494) {
      _2502 = _2495;
      _2503 = _2496;
      _2504 = _2497;
      _2505 = _2498;
      _2506 = saturate(_2345 + 0.0625f);  // [sem: expr_sat]
    }
    _2513 = (_2505 * (_1607 - _2502)) + _2502;
    _2514 = (_2505 * (_1608 - _2503)) + _2503;
    _2515 = (_2505 * (_1609 - _2504)) + _2504;
    __3__38__0__1__g_diffuseResultUAV[int2(_99, _101)] = float4((half)(half(_2513)), (half)(half(_2514)), (half)(half(_2515)), (half)(half(_2506)));
    _2523 = float(_1699);
    _2524 = float(_1700);
    _2525 = float(_1701);
    if ((_1597 & -5) == 51) {
      _2532 = saturate(((_2524 + _2523) + _2525) * 1.2f);  // [sem: expr_sat]
    } else {
      _2532 = 1.0f;  // [sem: expr_sat]
    }
    _2533 = float(_1697);
    _2539 = (0.7f / min(max(max(max(_2523, _2524), _2525), 0.01f), 0.7f)) * _2532;
    _2549 = (((_2539 * _2523) + -0.04f) * _2533) + 0.04f;
    _2550 = (((_2539 * _2524) + -0.04f) * _2533) + 0.04f;
    _2551 = (((_2539 * _2525) + -0.04f) * _2533) + 0.04f;
    _2552 = select(_1668, 1.0f, ((((float(_1618.y) * _931) + (float(_1611.y) * _930)) + (float(_1627.y) * _932)) + (float(_1636.y) * _933)));
    if (!_1668) {
      _2557 = saturate(1.0f - _1643);  // [sem: expr_sat]
    } else {
      _2557 = 1.0f;  // [sem: expr_sat]
    }
    _2561 = or((_1597 == 98), (_1704 == 96));
    if (!_2561) {
      bool __branch_chain_2562;
      if ((uint)((int)(_1597) + (int)(-105)) < (uint)2) {
        _2569 = _185;
        __branch_chain_2562 = true;
      } else {
        if (!((uint)((int)(_1597) + (int)(-11)) < (uint)9)) {
          _2569 = false;
          __branch_chain_2562 = true;
        } else {
          _2612 = 0.0h;
          _2613 = _1597;
          _2614 = 0.0f;
          _2615 = 0.0f;
          _2616 = 0.0f;
          __branch_chain_2562 = false;
        }
      }
      if (__branch_chain_2562) {
        _2571 = or((_1597 == 107), _2569);
        _2574 = select(_2571, 0.0f, _1697);
        if (or(_2571, (!_1662))) {
          bool __defer_2575_2594 = false;
          if (!(_1597 == 33)) {
            if (_1597 == 53) {
              if (!((((int)((uint)((_1101 * 255.0f) + 0.5f))) & 224) == 0)) {
                __defer_2575_2594 = true;
              } else {
                _2612 = _2574;
                _2613 = 51;
                _2614 = 0.0f;
                _2615 = 0.0f;
                _2616 = 0.0f;
              }
            } else {
              if (_1597 == 54) {
                _2612 = _2574;
                _2613 = select(((((int)((uint)((_1101 * 255.0f) + 0.5f))) & 127) == 0), 51, 54);
                _2614 = 0.0f;
                _2615 = 0.0f;
                _2616 = 0.0f;
              } else {
                _2612 = _2574;
                _2613 = _1597;
                _2614 = 0.0f;
                _2615 = 0.0f;
                _2616 = 0.0f;
              }
            }
          } else {
            __defer_2575_2594 = true;
          }
          if (__defer_2575_2594) {
            _2597 = (uint)((_1101 * 255.0f) + 0.5f);
            _2599 = ((uint)((uint)(_2597)) >> 5) & 7;
            if (!(_2599 == 0)) {
              _2606 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_2599) + (int)(1)))];
              _2607 = _2606.x;
              _2608 = _2606.y;
              _2612 = _2574;
              _2613 = _1597;
              _2614 = min((1.0f - _2608), _2607);
              _2615 = (((float)((uint)((uint)(_2597 & 31)))) * 0.032258064f);
              _2616 = _2607;
            } else {
              _2612 = _2574;
              _2613 = _1597;
              _2614 = 0.0f;
              _2615 = 0.0f;
              _2616 = 0.0f;
            }
          }
        } else {
          _2612 = 0.0h;
          _2613 = 65;
          _2614 = 0.0f;
          _2615 = 0.0f;
          _2616 = 0.0f;
        }
      }
    } else {
      _2612 = 0.0h;
      _2613 = _1597;
      _2614 = 0.0f;
      _2615 = 0.0f;
      _2616 = 0.0f;
    }
    _2617 = float(_1698);
    _2618 = max(0.1f, _2617);
    _2622 = (_1074 * _1074) + (_1072 * _1072);
    _2625 = sqrt(_2622 + (_1073 * _1073)) * 2.0f;
    [branch]
    if (_1698 < 0.099975586h) {
      _2634 = ((__3__36__0__0__g_specularRayHitDistance.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_109, _110), 0.0f)).x);
    } else {
      _2634 = min(1000.0f, _2625);
    }
    _2637 = _nearFarProj.x;
    _2638 = _2637 / (_2634 + _121);
    _2640 = _projToPrevProj[0].x;
    _2641 = _projToPrevProj[1].x;
    _2642 = _projToPrevProj[3].x;
    _2644 = _projToPrevProj[0].y;
    _2645 = _projToPrevProj[1].y;
    _2646 = _projToPrevProj[3].y;
    _2648 = _projToPrevProj[0].z;
    _2649 = _projToPrevProj[1].z;
    _2650 = _projToPrevProj[3].z;
    _2652 = _projToPrevProj[0].w;
    _2653 = _projToPrevProj[1].w;
    _2654 = _projToPrevProj[3].w;
    _2656 = mad(_2644, _1035, (_2640 * _1033));
    _2660 = mad(_2645, _1035, (_2641 * _1033));
    _2664 = mad(_2646, _1035, (_2642 * _1033));
    _2666 = mad(_2650, _2638, _2664) + _2654;
    _2674 = mad(_2650, _112.x, _2664) + _2654;
    _2675 = (mad(_2648, _112.x, _2656) + _2652) / _2674;
    _2676 = (mad(_2649, _112.x, _2660) + _2653) / _2674;
    _2677 = _2675 - _1033;
    _2678 = _2676 - _1035;
    _2679 = ((mad(_2648, _2638, _2656) + _2652) / _2666) - _2675;
    _2680 = ((mad(_2649, _2638, _2660) + _2653) / _2666) - _2676;
    _2687 = _renderParams.y;
    _2689 = _2613 & -2;
    _2692 = (_2613 == 29);
    _2694 = select(or(_2692, or((_2689 == 24), (_2687 > 0.0f))), 1.0f, _2552);
    _2695 = _2694 * ((((_994.x * _931) + (_987.x * _930)) + (_1004.x * _932)) + (_1014.x * _933));
    _2696 = _2694 * ((((_994.y * _931) + (_987.y * _930)) + (_1004.y * _932)) + (_1014.y * _933));
    _2697 = _2694 * ((((_994.z * _931) + (_987.z * _930)) + (_1004.z * _932)) + (_1014.z * _933));
    _2698 = float(_2612);
    _2700 = _cavityParams.y;
    _2703 = min(max((_2700 + -1.0f), 0.0f), 2.0f);
    // [sem: expr_sat]
    _2729 = saturate(saturate(1.0f - (((_2698 * _121) / max(0.001f, _1716)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_2703 * 0.075f)) + max(0.02f, _2617)) + (saturate(_121 * 0.025f) * 0.1f)) * min(max((_121 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_2698) * 0.75f)));
    if (_2613 == 64) {
      _2738 = ((saturate(_121 * 0.25f) * (_2729 + -0.39990234f)) + 0.39990234f);
    } else {
      _2738 = _2729;
    }
    _2740 = (_2703 * 16.0f) + 16.0f;
    _2746 = select((_2703 > 1.0f), 0.0f, saturate((1.0f / _2740) * (_121 - _2740)));
    if (_2613 == 105) {
      _2757 = 1.0f;
      _2761 = select((_2613 == 65), 0.0f, _2757);
    } else {
      if (!((uint)(_2613 & 24) > (uint)23)) {
        _2757 = select((_2613 == 107), 1.0f, ((_2746 + _2738) - (_2746 * _2738)));
        _2761 = select((_2613 == 65), 0.0f, _2757);
      } else {
        _2761 = 0.0f;
      }
    }
    _2763 = _lightingParams.y;
    _2767 = saturate(_121 * 0.0625f);  // [sem: expr_sat]
    // [sem: expr_sat]
    _2771 = saturate(1.0f - (select((_2763 == 0.0f), 0.0f, _2761) * _2767)) * saturate(sqrt((_2680 * _2680) + (_2679 * _2679)));
    bool __defer_2760_2782 = false;
    if ((uint)_2613 > (uint)50) {
      if ((uint)_2613 < (uint)68) {
        if (or((_2613 == 52), (_2689 == 66))) {
          __defer_2760_2782 = true;
        } else {
          _2785 = _2618;
        }
      } else {
        _2785 = _2618;
      }
    } else {
      if (_2689 == 66) {
        __defer_2760_2782 = true;
      } else {
        _2785 = _2618;
      }
    }
    if (__defer_2760_2782) {
      _2785 = max(0.9f, _2618);
    }
    _2786 = _2785 * _2785;
    _2787 = _2786 * _2786;
    _2800 = (((_2787 * _2216) - _2216) * _2216) + 1.0f;
    _2801 = (((_2787 * _2240) - _2240) * _2240) + 1.0f;
    _2802 = (((_2787 * _2192) - _2192) * _2192) + 1.0f;
    _2803 = (((_2787 * _2168) - _2168) * _2168) + 1.0f;
    _2820 = select(_2692, 1.0f, saturate((_2787 / (_2800 * _2800)) * _2216));
    _2821 = select(_2692, 1.0f, saturate((_2787 / (_2801 * _2801)) * _2240));
    _2822 = select(_2692, 1.0f, saturate((_2787 / (_2802 * _2802)) * _2192));
    _2823 = select(_2692, 1.0f, saturate((_2787 / (_2803 * _2803)) * _2168));
    _2843 = (((((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_2320, _2313, 0))).x) * saturate(_2270)) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1813, _2313, 0))).x) * saturate(_2268))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_2320, _1814, 0))).x) * saturate(_2272))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1813, _1814, 0))).x) * saturate(_2274));
    _2859 = exp2(log2(saturate(max(((1.0f - _2618) * 0.75f), (1.0f - _1716)))) * 0.1f);
    _2861 = (_2618 * _2618) + 1.001f;
    _2877 = select(_2692, 1.0f, saturate((_2363 * _2363) * exp2(((((_2771 * 40.0f) * ((_2859 + _2861) / (_2861 - _2859))) + 1.0f) * 0.5f) * log2(saturate(_2618 * 1.5f)))));
    if (or(((uint)((int)((uint)((uint)(_2613)) + (uint)(-12))) < (uint)9), or((_2138 != 0), (_2613 == 40)))) {
      _2891 = ((saturate(_121 * 0.005f) * (_2877 + -1.0f)) + 1.0f);
      _2892 = false;
      _2893 = max(0.25f, _2843);
    } else {
      _2891 = _2877;
      _2892 = true;
      _2893 = _2843;
    }
    _2894 = _1788 - _2677;
    _2895 = _1789 - _2678;
    _2897 = ((uint)((int)((uint)((uint)(_2613)) + (uint)(-51))) < (uint)17);
    if (or(_2897, and(_1738, _2892))) {
      _2910 = (31.0f - (saturate(sqrt((_2895 * _2895) + (_2894 * _2894)) * 200.0f) * 24.0f));
    } else {
      _2910 = 63.0f;
    }
    _2915 = (_2618 * 3.0f) * saturate(1.0f - (_2771 * 20.0f));
    if (_2897) {
      _2919 = max(3.0f, _2915);
    } else {
      _2919 = _2915;
    }
    _2929 = _renderParams.z;
    if (_2929 > 0.0f) {
      _2936 = saturate((_2771 * 200.0f) + 0.125f);  // [sem: expr_sat]
    } else {
      _2936 = 0.0f;  // [sem: expr_sat]
    }
    _2937 = max(max(saturate(_2312), min(0.25f, saturate(max(0.0f, (1.0f / (max(_2919, ((_2893 * _2891) * _2910)) + 1.0f)))))), _2936);
    _2939 = ((uint)(_2613 & 24) > (uint)23);
    [branch]
    if (_2939) {
      _2946 = _bufferSizeAndInvSize.x;
      _2947 = _bufferSizeAndInvSize.y;
      _2950 = (_2946 * ((_2677 * 0.5f) + _109)) + -0.5f;
      _2951 = (_2947 * (_110 - (_2678 * 0.5f))) + -0.5f;
      _2954 = (int)(floor(_2950));
      _2955 = (int)(floor(_2951));
      _2956 = (float)((int)(_2954));
      _2957 = (float)((int)(_2955));
      _2958 = _2950 - _2956;
      _2959 = _2951 - _2957;
      _2960 = 1.0f - _2958;
      _2961 = 1.0f - _2959;
      _2962 = _2961 * _2960;
      _2963 = _2961 * _2958;
      _2964 = _2960 * _2959;
      _2965 = _2959 * _2958;
      [branch]
      if (_2692) {
        _2968 = _bufferSizeAndInvSize.w;
        _2971 = _bufferSizeAndInvSize.z;
        // [sem: _3__36__0__0__g_stencilPrev_gather]
        _2987 = __3__36__0__0__g_stencilPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(((_2956 + 0.5f) * _2971), ((_2957 + 0.5f) * _2968)));
        _2994 = mad(_2987.w, 16777216, mad(_2987.z, 65536, mad(_2987.y, 256, _2987.x)));
        // [sem: expr_sat]
        _3023 = saturate(((float)((bool)(and(((uint)(_2994 & 24) > (uint)23), ((_2994 & 127) != 24))))) * saturate((_2820 * _2134) * _2964));
        // [sem: expr_sat]
        _3024 = saturate(((float)((bool)(and(((uint)(_2994 & 6144) > (uint)5888), ((_2994 & 32512) != 6144))))) * saturate((_2821 * _2135) * _2965));
        // [sem: expr_sat]
        _3025 = saturate(((float)((bool)(and(((uint)(_2994 & 1572864) > (uint)1507328), ((_2994 & 8323072) != 1572864))))) * saturate((_2822 * _2136) * _2963));
        // [sem: expr_sat]
        _3026 = saturate(((float)((bool)(and(((uint)(_2994 & 402653184) > (uint)385875968), ((_2994 & 2130706432) != 402653184))))) * saturate((_2823 * _2137) * _2962));
        _3050 = max(saturate(min(max(((_1703 / ((_641 * 0.005f) + 1.0f)) + (_2771 * 500.0f)), 0.03125f), 0.5f) + _2937), saturate(1.0f - dot(float4(_3023, _3024, _3025, _3026), float4(1.0f, 1.0f, 1.0f, 1.0f))));
        _3051 = _2954;
        _3052 = _2955;
        _3053 = _3023;  // [sem: expr_sat]
        _3054 = _3024;  // [sem: expr_sat]
        _3055 = _3025;  // [sem: expr_sat]
        _3056 = _3026;  // [sem: expr_sat]
      } else {
        _3050 = (saturate((sqrt((_2678 * _2678) + (_2677 * _2677)) * 50.0f) + 0.125f) * 0.875f);
        _3051 = _2954;
        _3052 = _2955;
        _3053 = _2964;  // [sem: expr_sat]
        _3054 = _2965;  // [sem: expr_sat]
        _3055 = _2963;  // [sem: expr_sat]
        _3056 = _2962;  // [sem: expr_sat]
      }
    } else {
      _3050 = _2937;
      _3051 = _1813;
      _3052 = _1814;
      _3053 = saturate(_2820 * _2268);  // [sem: expr_sat]
      _3054 = saturate(_2821 * _2270);  // [sem: expr_sat]
      _3055 = saturate(_2822 * _2272);  // [sem: expr_sat]
      _3056 = saturate(_2823 * _2274);  // [sem: expr_sat]
    }
    _3057 = (uint)((uint)(_3052)) + (uint)(1);
    _3059 = __3__36__0__0__g_specularResultPrev.Load(int3(_3051, _3057, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3065 = ((float)((bool)(!(_2939 ^ ((half)(_3059.w) < 0.0h))))) * _3053;
    _3066 = (uint)((uint)(_3051)) + (uint)(1);
    _3067 = __3__36__0__0__g_specularResultPrev.Load(int3(_3066, _3057, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3073 = ((float)((bool)(!(_2939 ^ ((half)(_3067.w) < 0.0h))))) * _3054;
    _3074 = __3__36__0__0__g_specularResultPrev.Load(int3(_3066, _3052, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3080 = ((float)((bool)(!(_2939 ^ ((half)(_3074.w) < 0.0h))))) * _3055;
    _3081 = __3__36__0__0__g_specularResultPrev.Load(int3(_3051, _3052, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3087 = ((float)((bool)(!(_2939 ^ ((half)(_3081.w) < 0.0h))))) * _3056;
    _3156 = 1.0f / max(((_2767 * 0.000999f) + 1e-06f), dot(float4(_3065, _3073, _3080, _3087), float4(1.0f, 1.0f, 1.0f, 1.0f)));
    _3158 = -0.0f - (min(0.0f, (-0.0f - ((((_3065 * float(_3059.x)) + (_3073 * float(_3067.x))) + (_3080 * float(_3074.x))) + (_3087 * float(_3081.x))))) * _3156);
    _3160 = -0.0f - (min(0.0f, (-0.0f - ((((_3065 * float(_3059.y)) + (_3073 * float(_3067.y))) + (_3080 * float(_3074.y))) + (_3087 * float(_3081.y))))) * _3156);
    _3162 = -0.0f - (min(0.0f, (-0.0f - ((((_3065 * float(_3059.z)) + (_3073 * float(_3067.z))) + (_3080 * float(_3074.z))) + (_3087 * float(_3081.z))))) * _3156);
    _3163 = _3156 * min(0.0f, (-0.0f - ((((_3065 * float(_3059.w)) + (_3073 * float(_3067.w))) + (_3080 * float(_3074.w))) + (_3087 * float(_3081.w)))));
    _3172 = max(_3050, select(_2897, 0.0f, (saturate(max(0.0f, saturate(((1.0f - _2552) - _2557) * 2.0f))) * 0.25f)));
    if (and((_2613 != 52), and((_2689 != 66), (_2687 == 0.0f)))) {
      _3179 = dot(float3(_3158, _3160, _3162), float3(0.212671f, 0.71516f, 0.072169f));
      _3180 = dot(float3(_2695, _2696, _2697), float3(0.212671f, 0.71516f, 0.072169f));
      _3182 = 1.0f / max(1e-06f, _3180);
      _3189 = ((min(_3179, _2376.z) / max(1e-09f, _3179)) * _2381) + saturate(1.0f - _2381);
      _3221 = max(max(max(_3172, ((_2381 * 0.5f) * saturate((((_2617 * 1000.0f) * _2771) * ((float(1.0h / ((half)(8.0h - ((half)(_1698 * 7.0h))))) * _2376.z) - _3179)) / max(1e-06f, _2376.z)))), (saturate(((_3179 - _3180) * _2771) * _3182) * 0.875f)), (saturate((_3179 - (_3180 * 4.0f)) * _3182) * 0.25f));
      _3222 = (_3189 * _3158);
      _3223 = (_3189 * _3160);
      _3224 = (_3189 * _3162);
    } else {
      _3221 = _3172;
      _3222 = _3158;
      _3223 = _3160;
      _3224 = _3162;
    }
    _3227 = _temporalReprojectionParams.w;
    _3229 = _environmentLightingHistory[1].w;
    _3232 = saturate(max(min(0.875f, _3221), (_3229 + _3227)));  // [sem: expr_sat]
    _3233 = _3222 * _2446;
    _3234 = _3223 * _2446;
    _3235 = _3224 * _2446;
    _3248 = ((max(0.001f, _2557) + _3163) * _3232) - _3163;
    _3258 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3232 * (_2695 - _3233)) + _3233))));
    _3259 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3232 * (_2696 - _3234)) + _3234))));
    _3260 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3232 * (_2697 - _3235)) + _3235))));
    __3__38__0__1__g_specularResultUAV[int2(_99, _101)] = float4((half)(half(_3258)), (half)(half(_3259)), (half)(half(_3260)), (half)(half(select(_2939, (-0.0f - _3248), _3248))));
    __3__38__0__1__g_specularSampleCountUAV[int2(_99, _101)] = saturate((_2893 * 0.984375f) + 0.015625f);
    _3272 = select(_2939, 0.0f, _3248);
    _3277 = float(half(lerp(_3272, 1.0f, _2617)));
    _3278 = (_2689 == 64);
    _3280 = ((int)(uint)(_186)) ^ 1;
    if ((((int)(uint)(_3278)) & _3280) == 0) {
      _3297 = saturate(exp2((_3277 * _3277) * (_121 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3287 = _cavityParams.z;
      _3297 = select((_3287 > 0.0f), select(_186, 0.0f, _1100), 1.0f);  // [sem: expr_sat]
    }
    _3299 = _cavityParams.x;
    _3300 = (_3299 == 0.0f);
    _3301 = select(_3300, 1.0f, _3297);
    _3302 = float(_204);
    _3303 = float(_205);
    _3304 = float(_206);
    if (_3278) {
      _3310 = (_3301 * _2549);
      _3311 = (_3301 * _2550);
      _3312 = (_3301 * _2551);
    } else {
      _3310 = _2549;
      _3311 = _2550;
      _3312 = _2551;
    }
    _3314 = _2523 * 0.875f;
    _3315 = _2524 * 0.875f;
    _3316 = _2525 * 0.875f;
    bool __defer_3309_3430 = false;
    if (!(_2613 == 37)) {
      _3318 = (_2613 == 54);
      _3319 = select(_3318, _3314, _3310);
      _3320 = select(_3318, _3315, _3311);
      _3321 = select(_3318, _3316, _3312);
      if (or((_2613 == 52), (_2689 == 66))) {
        // [sem: _3__36__0__0__g_hairBrdfLookup_sampleLod]
        _3336 = __3__36__0__0__g_hairBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, (1.0f - saturate(abs(dot(float3(_1594, _1595, _1596), float3(_1077, _1078, _1079)))))), (1.0f - max(0.75f, (_3277 * 2.0f)))), 0.0f);
        // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
        _3342 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1716), (1.0f - _3277)), 0.0f);
        _3349 = ((_3342.x - _3336.x) * _1592) + _3336.x;
        _3350 = ((_3342.y - _3336.y) * _1592) + _3336.y;
        _3352 = (_3349 * 0.01f) + _3350;
        _3519 = _3349;
        _3520 = _3350;
        _3521 = _3352;
        _3522 = _3352;
        _3523 = _3352;
      } else {
        if ((uint)((int)((uint)((uint)(_2613)) + (uint)(-97))) < (uint)2) {
          if (!(abs(_3303) > 0.99f)) {
            _3360 = -0.0f - _3304;
            _3362 = rsqrt(dot(float3(_3360, 0.0f, _3302), float3(_3360, 0.0f, _3302)));  // [sem: invLength]
            _3366 = (_3362 * _3360);
            _3367 = (_3362 * _3302);
          } else {
            _3366 = 1.0f;
            _3367 = 0.0f;
          }
          _3369 = -0.0f - (_3303 * _3367);
          _3372 = (_3367 * _3302) - (_3366 * _3304);
          _3373 = _3366 * _3303;
          _3375 = rsqrt(dot(float3(_3369, _3372, _3373), float3(_3369, _3372, _3373)));  // [sem: invLength]
          _3380 = _viewPos.x;
          _3381 = _viewPos.y;
          _3382 = _viewPos.z;
          _3383 = _3380 + _1072;
          _3384 = _3381 + _1073;
          _3385 = _3382 + _1074;
          // [sem: _3__36__0__0__g_blueNoise_sampleLod]
          _3390 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_3366, 0.0f, _3367), float3(_3383, _3384, _3385)), dot(float3((_3375 * _3369), (_3372 * _3375), (_3375 * _3373)), float3(_3383, _3384, _3385))), 0.0f);
          _3394 = _3390.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3395 = _3390.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3396 = _3390.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3398 = rsqrt(dot(float3(_3394, _3395, _3396), float3(_3394, _3395, _3396)));  // [sem: invLength]
          _3402 = (_3394 * _3398) + _731;
          _3403 = (_3395 * _3398) + _732;
          _3404 = (_3396 * _3398) + _733;
          _3406 = rsqrt(dot(float3(_3402, _3403, _3404), float3(_3402, _3403, _3404)));  // [sem: invLength]
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _3419 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1716), (1.0f - _3277)), 0.0f);
          _3426 = _3419.y + (exp2(log2(saturate(dot(float3(_1708, _1709, _1710), float3((_3402 * _3406), (_3403 * _3406), (_3404 * _3406))))) * 32.0f) * 2.5f);
          _3519 = _3419.x;
          _3520 = _3419.y;
          _3521 = (_3426 + (_3419.x * _3319));
          _3522 = (_3426 + (_3419.x * _3320));
          _3523 = (_3426 + (_3419.x * _3321));
        } else {
          _3431 = _3319;
          _3432 = _3320;
          _3433 = _3321;
          __defer_3309_3430 = true;
        }
      }
    } else {
      _3431 = _3314;
      _3432 = _3315;
      _3433 = _3316;
      __defer_3309_3430 = true;
    }
    if (__defer_3309_3430) {
      bool __defer_3430_3501 = false;
      if (_3278) {
        if (_2613 == 65) {
          _3502 = _3431;
          _3503 = _3432;
          _3504 = _3433;
          __defer_3430_3501 = true;
        } else {
          _3439 = min(0.99f, _1716);
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _3444 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3439, saturate(1.0f - (_3277 * 1.33f))), 0.0f);
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _3449 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3439, saturate(1.0f - (_3277 * 0.47998047f))), 0.0f);
          _3453 = (_3449.x + _3444.x) * 0.5f;
          _3455 = (_3449.y + _3444.y) * 0.5f;
          _3519 = _3453;
          _3520 = _3455;
          _3521 = ((_3453 * _3431) + _3455);
          _3522 = ((_3453 * _3432) + _3455);
          _3523 = ((_3453 * _3433) + _3455);
        }
      } else {
        if (or((_2613 == 33), (_2613 == 53))) {
          _3472 = max(dot(float3(_2523, _2524, _2525), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _3476 = sqrt(_2523) - _3472;
          _3477 = sqrt(_2524) - _3472;
          _3478 = sqrt(_2525) - _3472;
          _3485 = saturate(1.0f - (pow(_1716, 4.0f)));  // [sem: expr_sat]
          _3502 = ((((_3476 * _2614) + _3472) + (_3485 * (_3476 * (_2616 - _2614)))) * _2615);
          _3503 = ((((_3477 * _2614) + _3472) + ((_3477 * (_2616 - _2614)) * _3485)) * _2615);
          _3504 = ((((_3478 * _2614) + _3472) + ((_3478 * (_2616 - _2614)) * _3485)) * _2615);
        } else {
          _3502 = _3431;
          _3503 = _3432;
          _3504 = _3433;
        }
        __defer_3430_3501 = true;
      }
      if (__defer_3430_3501) {
        // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
        _3509 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1716), (1.0f - _3277)), 0.0f);
        _3519 = _3509.x;
        _3520 = _3509.y;
        _3521 = ((_3509.x * _3502) + _3509.y);
        _3522 = ((_3509.x * _3503) + _3509.y);
        _3523 = ((_3509.x * _3504) + _3509.y);
      }
    }
    _3526 = select(or(_3278, _2939), 1.0f, _3301) * _2445;
    _3528 = (_3521 * _3258) * _3526;
    _3530 = (_3522 * _3259) * _3526;
    _3532 = (_3523 * _3260) * _3526;
    _3533 = _2513 * _2445;
    _3534 = _2514 * _2445;
    _3535 = _2515 * _2445;
    bool __defer_3518_3793 = false;
    if (or(_1936, _1668)) {
      _3794 = _1697;
      _3795 = _1698;
      _3796 = _1699;
      _3797 = _1700;
      _3798 = _1701;
      _3799 = _3272;
      __defer_3518_3793 = true;
    } else {
      if (!or((_1597 == 6), or((_1704 == 106), or(((uint)((int)(_1597) + (int)(-27)) < (uint)2), or((_1597 == 105), (_1597 == 26)))))) {
        if (!(_1597 == 7)) {
          _3556 = exp2(log2(_3272) * (saturate(_121 * 0.03125f) + 1.0f));
          _3558 = _viewPos.x;
          _3559 = _viewPos.y;
          _3560 = _viewPos.z;
          // [sem: _3__36__0__0__g_puddleMask_sampleLod]
          _3566 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_109, _110), 0.0f);
          bool __branch_chain_3550;
          if (or((_1597 == 15), or((_1704 == 12), ((_1597 & -4) == 16)))) {
            _3585 = false;
            _3586 = true;
            __branch_chain_3550 = true;
          } else {
            if (!((uint)_1597 > (uint)10)) {
              _3585 = true;
              _3586 = false;
              __branch_chain_3550 = true;
            } else {
              if ((uint)_1597 < (uint)20) {
                _3585 = false;
                _3586 = false;
                __branch_chain_3550 = true;
              } else {
                if (!(_1597 == 97)) {
                  _3585 = (_1597 != 107);
                  _3586 = false;
                  __branch_chain_3550 = true;
                } else {
                  _3783 = _2533;
                  _3784 = _2617;
                  _3785 = _2523;
                  _3786 = _2524;
                  _3787 = _2525;
                  __branch_chain_3550 = false;
                }
              }
            }
          }
          if (__branch_chain_3550) {
            if (_3566.w < 1.0f) {
              _3590 = _weatherCheckFlag;
              if ((_3590 & 5) == 5) {
                if (_3566.y < 1.0f) {
                  _3596 = (_1597 == 36);
                  if (!_3596) {
                    _3599 = _climateTextureSize.x;
                    _3600 = _climateTextureSize.y;
                    _3606 = _climateTextureOnePixelMeter.x;
                    _3607 = _climateTextureOnePixelMeter.y;
                    // [sem: _3__36__0__0__g_climateSandTex_sampleLod]
                    _3618 = __3__36__0__0__g_climateSandTex.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_3599) >> 1))) + ((_3558 + _1072) / _3606)) / ((float)((int)(_3599)))), (1.0f - ((((float)((int)((int)(_3600) >> 1))) + ((_3560 + _1074) / _3607)) / ((float)((int)(_3600)))))), 0.0f);
                    _3624 = _3618.x;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3625 = _3618.y;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3626 = _3618.z;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3627 = _3618.w;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  } else {
                    _3624 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3625 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3626 = 0.1f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3627 = 0.5f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  }
                  _3629 = _paramGlobalSand.x;
                  _3631 = _paramGlobalSand.y;
                  _3634 = 1.0f - saturate(((_3559 + _1073) - _3629) / _3631);
                  if (!(_3634 <= 0.0f)) {
                    _3637 = saturate(_3556);  // [sem: _3556_sat]
                    _3650 = ((_3625 * 0.33951f) + (_3624 * 0.61312f)) + (_3626 * 0.04737f);
                    _3651 = ((_3625 * 0.91636f) + (_3624 * 0.0702f)) + (_3626 * 0.01345f);
                    _3652 = ((_3625 * 0.10958f) + (_3624 * 0.02062f)) + (_3626 * 0.8698f);
                    _3657 = select(_3586, 1.0f, ((float)((bool)(saturate(dot(float3(_731, _732, _733), float3(0.0f, 1.0f, 0.0f))) > 0.5f))));
                    _3659 = _enableSandAO;
                    bool __defer_3636_3692 = false;
                    if (_3659 == 1) {
                      _3662 = 1.0f - _3566.x;  // [sem: _3__36__0__0__g_puddleMask_sampleLod_derived]
                      if (_3596) {
                        _3693 = ((((_3662 * 10.0f) * _3627) * _3634) * _3637);
                        __defer_3636_3692 = true;
                      } else {
                        _3673 = saturate(_3627 + -0.5f);  // [sem: expr_sat]
                        _3696 = _3650;
                        _3697 = _3651;
                        _3698 = _3652;
                        // [sem: _3693_sat]
                        _3699 = ((((_3673 * 2.0f) * max((_3657 * _3566.x), min((_3637 * ((_3566.x * 7.0f) + 3.0f)), (_3673 * 40.0f)))) + (((_3662 * 10.0f) * _3637) * saturate((0.5f - _3627) * 2.0f))) * _3634);
                      }
                    } else {
                      _3691 = ((_3634 * _3627) * _3566.x) * _3657;
                      if (_3596) {
                        _3693 = _3691;
                        __defer_3636_3692 = true;
                      } else {
                        _3696 = _3650;
                        _3697 = _3651;
                        _3698 = _3652;
                        _3699 = _3691;  // [sem: _3693_sat]
                      }
                    }
                    if (__defer_3636_3692) {
                      _3696 = _3650;
                      _3697 = _3651;
                      _3698 = _3652;
                      _3699 = saturate(_3693);  // [sem: _3693_sat]
                    }
                  } else {
                    _3696 = 0.0f;
                    _3697 = 0.0f;
                    _3698 = 0.0f;
                    _3699 = 0.0f;  // [sem: _3693_sat]
                  }
                  _3703 = ((1.0f - _3566.w) * (1.0f - _3566.y)) * _3699;
                  _3704 = (_3703 > 0.0001f);
                  if (_3704) {
                    if (_3586) {
                      _3707 = saturate(_3703);  // [sem: _3703_sat]
                      _3734 = (((sqrt(_3696 * _2523) - _2523) * _3707) + _2523);
                      _3735 = (((sqrt(_3697 * _2524) - _2524) * _3707) + _2524);
                      _3736 = (((sqrt(_3698 * _2525) - _2525) * _3707) + _2525);
                    } else {
                      _3734 = ((_3703 * (_3696 - _2523)) + _2523);
                      _3735 = ((_3703 * (_3697 - _2524)) + _2524);
                      _3736 = ((_3703 * (_3698 - _2525)) + _2525);
                    }
                  } else {
                    _3734 = _2523;
                    _3735 = _2524;
                    _3736 = _2525;
                  }
                  if (and(_3596, _3704)) {
                    if (_3586) {
                      _3751 = (((sqrt(_2617 * 0.25f) - _2617) * saturate(_3703)) + _2617);
                      _3752 = _3734;
                      _3753 = _3735;
                      _3754 = _3736;
                    } else {
                      _3751 = ((_3703 * (0.25f - _2617)) + _2617);
                      _3752 = _3734;
                      _3753 = _3735;
                      _3754 = _3736;
                    }
                  } else {
                    _3751 = _2617;
                    _3752 = _3734;
                    _3753 = _3735;
                    _3754 = _3736;
                  }
                } else {
                  _3751 = _2617;
                  _3752 = _2523;
                  _3753 = _2524;
                  _3754 = _2525;
                }
                _3755 = saturate(_3752);  // [sem: _3752_sat]
                _3756 = saturate(_3753);  // [sem: _3753_sat]
                _3757 = saturate(_3754);  // [sem: _3754_sat]
                _3762 = (_3751 * (1.0f - _3556)) + _3556;
                _3765 = ((_3751 - _3762) * _3566.y) + _3762;
                _3772 = (((_3556 * _3556) * _3566.z) * ((float)((bool)(_3585)))) * saturate(dot(float3(_731, _732, _733), float3(0.0f, 1.0f, 0.0f)));
                _3773 = _3772 * -0.5f;
                _3783 = (_2533 - (_3556 * _2533));
                _3784 = (_3765 - (_3772 * _3765));
                _3785 = ((_3773 * _3755) + _3755);
                _3786 = ((_3773 * _3756) + _3756);
                _3787 = ((_3773 * _3757) + _3757);
              } else {
                _3783 = _2533;
                _3784 = _2617;
                _3785 = _2523;
                _3786 = _2524;
                _3787 = _2525;
              }
            } else {
              _3783 = _2533;
              _3784 = _2617;
              _3785 = _2523;
              _3786 = _2524;
              _3787 = _2525;
            }
          }
          _3794 = (half)(half(_3783));
          _3795 = (half)(half(_3784));
          _3796 = (half)(half(_3785));
          _3797 = (half)(half(_3786));
          _3798 = (half)(half(_3787));
          _3799 = _3556;
        } else {
          _3794 = _1697;
          _3795 = _1698;
          _3796 = _1699;
          _3797 = _1700;
          _3798 = _1701;
          _3799 = _3272;
        }
        __defer_3518_3793 = true;
      } else {
        _3805 = _3272;
        _3806 = _1699;
        _3807 = _1700;
        _3808 = _1701;
        _3809 = _1698;
        _3810 = _1697;
        _3811 = _3533;
        _3812 = _3534;
        _3813 = _3535;
        _3814 = 0.0f;
        _3815 = 0.0f;
        _3816 = 0.0f;
      }
    }
    if (__defer_3518_3793) {
      if (_1707) {
        _3805 = _3799;
        _3806 = _3796;
        _3807 = _3797;
        _3808 = _3798;
        _3809 = _3795;
        _3810 = _3794;
        _3811 = 0.0f;
        _3812 = 0.0f;
        _3813 = 0.0f;
        _3814 = (_3533 * _1598);
        _3815 = (_3534 * _1599);
        _3816 = (_3535 * _1600);
      } else {
        _3805 = _3799;
        _3806 = _3796;
        _3807 = _3797;
        _3808 = _3798;
        _3809 = _3795;
        _3810 = _3794;
        _3811 = _3533;
        _3812 = _3534;
        _3813 = _3535;
        _3814 = 0.0f;
        _3815 = 0.0f;
        _3816 = 0.0f;
      }
    }
    _3818 = __3__36__0__0__g_sceneShadowColor.Load(int3(_99, _101, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    _3823 = float(_3818.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3824 = float(_3818.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3825 = float(_3818.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    [branch]
    if (_1668) {
      _3829 = __3__36__0__0__g_sceneNormal.Load(int3(_99, _101, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      _3845 = min(1.0f, ((((float)((uint)((uint)(_3829.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3846 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3829.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3847 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3829.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3849 = rsqrt(dot(float3(_3845, _3846, _3847), float3(_3845, _3846, _3847)));  // [sem: invLength]
      _3857 = (half)(half(_3849 * _3845));
      _3858 = (half)(half(_3849 * _3846));
      _3859 = (half)(half(_3849 * _3847));
    } else {
      _3857 = _521;
      _3858 = _522;
      _3859 = _523;
    }
    _3861 = _sunDirection.y;
    _3862 = (_3861 > 0.0f);
    bool __branch_chain_3856;
    if (_3862) {
      __branch_chain_3856 = true;
    } else {
      _3865 = _moonDirection.y;
      if (_3861 > _3865) {
        __branch_chain_3856 = true;
      } else {
        __branch_chain_3856 = false;
      }
    }
    if (__branch_chain_3856) {
      _3868 = _sunDirection.x;
      _3869 = _sunDirection.z;
      _3874 = _3868;
      _3875 = _3861;
      _3876 = _3869;
    } else {
      _3871 = _moonDirection.x;
      _3872 = _moonDirection.z;
      _3874 = _3871;
      _3875 = _3865;
      _3876 = _3872;
    }
    bool __defer_3873_3881 = false;
    if (_3862) {
      __defer_3873_3881 = true;
    } else {
      _3879 = _moonDirection.y;
      if (_3861 > _3879) {
        __defer_3873_3881 = true;
      } else {
        _3917 = _precomputedAmbient7.w;
        _3919 = _underwaterLightExtinction;
        if (!(_3919 == 0.0f)) {
          _3923 = _atmosphereSeaBaseline;
          _3925 = _viewPos.y;
          _3926 = _underwaterExtinctionStartDepth;
          _3929 = _underwaterExtinctionEndDepth;
          _3934 = saturate(((_3923 - _3926) - _3925) / (_3929 - _3926));  // [sem: expr_sat]
        } else {
          _3934 = 0.0f;  // [sem: expr_sat]
        }
        _3936 = _underwatertExtinctionScale.x;
        _3941 = _exposure0.x;
        _3943 = _inverseExposureBoostMax;
        _3949 = _moonDirection.x;
        _3950 = _moonDirection.z;
        _3951 = _sunDirection.x;
        _3952 = _sunDirection.z;
        _3958 = ((exp2(((-0.0f - ((_3919 * _3934) * _3936)) / min(_3943, max(1.0f, _3941))) * 1.442695f) * _3917) * (0.5f - (dot(float3(_3951, _3861, _3952), float3(_3949, _3879, _3950)) * 0.5f)));
      }
    }
    if (__defer_3873_3881) {
      _3883 = _precomputedAmbient7.y;
      _3885 = _underwaterLightExtinction;
      if (!(_3885 == 0.0f)) {
        _3889 = _atmosphereSeaBaseline;
        _3891 = _viewPos.y;
        _3892 = _underwaterExtinctionStartDepth;
        _3895 = _underwaterExtinctionEndDepth;
        _3900 = saturate(((_3889 - _3892) - _3891) / (_3895 - _3892));  // [sem: expr_sat]
      } else {
        _3900 = 0.0f;  // [sem: expr_sat]
      }
      _3902 = _underwatertExtinctionScale.x;
      _3907 = _exposure0.x;
      _3909 = _inverseExposureBoostMax;
      _3958 = (exp2(((-0.0f - ((_3885 * _3900) * _3902)) / min(_3909, max(1.0f, _3907))) * 1.442695f) * _3883);
    }
    _3960 = _earthRadius;
    _3962 = _viewPos.x;
    _3963 = _viewPos.y;
    _3964 = _viewPos.z;
    _3965 = _3962 + _1072;
    _3966 = _3963 + _1073;
    _3967 = _3966 + _3960;
    _3968 = _3964 + _1074;
    _3974 = sqrt(((_3965 * _3965) + (_3967 * _3967)) + (_3968 * _3968));
    _3979 = dot(float3((_3965 / _3974), (_3967 / _3974), (_3968 / _3974)), float3(_3874, _3875, _3876));
    _3981 = _atmosphereThickness;
    _3985 = min(max(((_3974 - _3960) / _3981), 16.0f), (_3981 + -16.0f));
    _3993 = max(_3985, 0.0f);
    _4000 = (-0.0f - sqrt((_3993 + (_3960 * 2.0f)) * _3993)) / (_3993 + _3960);
    if (_3979 > _4000) {
      _4023 = ((exp2(log2(saturate((_3979 - _4000) / (1.0f - _4000))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _4023 = ((exp2(log2(saturate((_4000 - _3979) / (_4000 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
    _4028 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_3985 + -16.0f) / (_3981 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _4023), 0.0f);
    _4032 = _rayleighScatteringColor;
    _4045 = _mieAerosolDensity;
    _4046 = _mieAerosolAbsorption;
    _4050 = ((_4028.y * 2e-05f) * _4045) * (_4046 + 1.0f);
    _4052 = _ozoneRatio;
    _4068 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_4032)) >> 16) & 255)))) * 1.9607843e-07f) + (_4052 * 2.0556001e-06f)) * _4028.x) + _4050) * -1.442695f);
    _4069 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_4032)) >> 8) & 255)))) * 1.9607843e-07f) + (_4052 * 4.9788005e-06f)) * _4028.x) + _4050) * -1.442695f);
    _4070 = exp2(((((_4052 * 2.1360002e-07f) + (((float)((uint)((uint)(_4032 & 255)))) * 1.9607843e-07f)) * _4028.x) + _4050) * -1.442695f);
    _4086 = sqrt(_2622);
    _4088 = _cloudAltitude;
    _4094 = (_4088 - (max(((_4086 * _4086) + -400000.0f), 0.0f) * 1e-06f)) - _3963;
    _4102 = _cloudThickness;
    _4106 = (_4102 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_3875 > 0.0f))) - (int)((int)(uint)((int)(_3875 < 0.0f)))))) * 0.5f))) + _4094;
    if (_1073 < _4094) {
      _4109 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3874, _3875, _3876));
      _4115 = select((abs(_4109) < 1e-08f), 1e+08f, ((_4106 - dot(float3(0.0f, 1.0f, 0.0f), float3(_1072, _1073, _1074))) / _4109));
      _4121 = ((_4115 * _3874) + _1072);
      _4122 = _4106;
      _4123 = ((_4115 * _3876) + _1074);
    } else {
      _4121 = _1072;
      _4122 = _1073;
      _4123 = _1074;
    }
    _4134 = _cloudScatteringCoefficient;
    _4135 = _distanceScale;
    _4143 = saturate(abs(_3875) * 4.0f);  // [sem: expr_sat]
    _4145 = (_4143 * _4143) * exp2(((_4135 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_4121 * 5e-05f) + 0.5f), ((_4122 - _4094) / _4102), ((_4123 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_4134 / _4135));
    _4152 = ((1.0f - _4145) * saturate(((_1073 - _4102) - _4094) * 0.1f)) + _4145;
    _4153 = _4152 * (((_4069 * 0.33951f) + (_4068 * 0.61312f)) + (_4070 * 0.04737f));
    _4154 = _4152 * (((_4069 * 0.91636f) + (_4068 * 0.0702f)) + (_4070 * 0.01345f));
    _4155 = _4152 * (((_4069 * 0.10958f) + (_4068 * 0.02062f)) + (_4070 * 0.8698f));
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The game converts the direct beam's transmittance to working space a second time
    //              here: _4153/_4154/_4155 are already the working-space result of that same matrix
    //              applied to the exp2 transmittance triple, scaled by the cloud blend. The matrix
    //              has unit row sums, so applying it twice preserves luminance and only desaturates,
    //              most visibly at low sun where the beam is strongly tinted. On uses the single
    //              conversion so low-sun light keeps the colour of the sky it arrives through.
    _4171 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4153 * _3958) : ((((_4153 * 0.61312f) + (_4154 * 0.33951f)) + (_4155 * 0.04737f)) * _3958);
    _4172 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4154 * _3958) : ((((_4153 * 0.0702f) + (_4154 * 0.91636f)) + (_4155 * 0.01345f)) * _3958);
    _4173 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4155 * _3958) : ((((_4153 * 0.02062f) + (_4154 * 0.10958f)) + (_4155 * 0.8698f)) * _3958);
    // RenoDX: <<< [Patch: DirectLightMatrixFix]
    _4175 = _lightingParams.x;
    _4177 = _renderParams2.w;
    _4178 = float(_3806);
    _4179 = float(_3807);
    _4180 = float(_3808);
    if (!_2561) {
      _4186 = and(_185, ((uint)((int)(_1597) + (int)(-105)) < (uint)2));
    } else {
      _4186 = true;
    }
    _4188 = float(max(0.010002136h, _3809));
    _4189 = float(_3810);
    _4192 = (_1597 == 107);
    _4195 = or(_1662, or(((uint)((int)(_1597) + (int)(-11)) < (uint)9), or(_4192, _4186)));
    if (or((_1704 == 26), or((_1597 == 105), (_1597 == 28)))) {
      _4206 = true;
      _4208 = _4206;
      _4209 = _4192;
    } else {
      _4203 = (_1597 == 106);
      if (!(_1597 == 19)) {
        _4206 = _4203;
        _4208 = _4206;
        _4209 = _4192;
      } else {
        _4208 = _4203;
        _4209 = true;
      }
    }
    _4216 = float(_3857);
    _4217 = float(_3858);
    _4218 = float(_3859);
    _4220 = __3__36__0__0__g_sceneDecalMask.Load(int3(_99, _101, 0));  // [sem: _3__36__0__0__g_sceneDecalMask_load]
    if (_1597 == 97) {
      _4232 = (((float)((uint16_t)((int16_t)((uint16_t)((int16_t)(_4220.x)) >> 2)))) * 0.015873017f);
      _4233 = ((int)((uint)((uint)((int)(min16uint)((int)((int)(_4220.x) & 2)))) >> 1) + (int)(97));
      _4234 = 0.0f;
      _4235 = 0.0f;
      _4236 = 0.0f;
      _4237 = 0.0f;
    } else {
      _4232 = select(_4195, _4189, 0.0f);
      _4233 = _1597;
      _4234 = _1147;
      _4235 = _1148;
      _4236 = _1149;
      _4237 = _1150;
    }
    _4240 = (_4233 == 40);
    _4244 = float(saturate(_205));
    _4245 = _4244 * _4244;
    _4246 = _4245 * _4245;
    _4247 = _4246 * _4246;
    _4249 = _bufferSizeAndInvSize.z;
    _4250 = _bufferSizeAndInvSize.w;
    _4258 = ((_4247 * _4247) * select(or(or(_2367, or(_4208, _4209)), _4240), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_4249 * _104), (_4250 * _105)), 0.0f))).y);
    _4263 = _4216 - (_4258 * _4216);
    _4264 = (_4258 * (1.0f - _4217)) + _4217;
    _4265 = _4218 - (_4258 * _4218);
    _4267 = rsqrt(dot(float3(_4263, _4264, _4265), float3(_4263, _4264, _4265)));  // [sem: invLength]
    _4268 = _4263 * _4267;
    _4269 = _4264 * _4267;
    _4270 = _4265 * _4267;
    _4271 = (_4233 == 37);
    if (!_4271) {
      _4275 = select(or(_4195, (_4233 == 54)), 0.0f, _4189);
      if ((_4233 & -5) == 51) {
        _4284 = _4275;
        _4285 = saturate(((_4179 + _4178) + _4180) * 1.2f);  // [sem: expr_sat]
      } else {
        _4284 = _4275;
        _4285 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _4284 = 0.0f;
      _4285 = 1.0f;  // [sem: expr_sat]
    }
    _4291 = (0.7f / min(max(max(max(_4178, _4179), _4180), 0.01f), 0.7f)) * _4285;
    _4301 = (((_4291 * _4178) + -0.04f) * _4284) + 0.04f;
    _4302 = (((_4291 * _4179) + -0.04f) * _4284) + 0.04f;
    _4303 = (((_4291 * _4180) + -0.04f) * _4284) + 0.04f;
    _4304 = float(_3809);
    _4305 = _4233 & -2;
    _4306 = (_4305 == 64);
    _4309 = ((((int)(uint)(_4306)) & _3280) == 0);
    if (_4309) {
      _4322 = saturate(exp2((_4304 * _4304) * (_121 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _4312 = _cavityParams.z;
      _4322 = select((_4312 > 0.0f), select(_186, 0.0f, _1100), 1.0f);  // [sem: expr_sat]
    }
    _4323 = select(_3300, 1.0f, _4322);
    if (_4306) {
      _4329 = (_4323 * _4301);
      _4330 = (_4323 * _4302);
      _4331 = (_4323 * _4303);
    } else {
      _4329 = _4301;
      _4330 = _4302;
      _4331 = _4303;
    }
    _4332 = _4188 * _4188;
    _4333 = _4332 * _4332;
    _4335 = ((uint)((int)(_4233) + (int)(-97)) < (uint)2);
    _4337 = select(_4335, 0.5f, (_4188 * 0.60009766f));
    _4338 = _4337 * _4337;
    _4339 = _4338 * _4338;
    _4341 = (_4233 == 98);
    bool __defer_4328_4354 = false;
    if (!or(_4341, (_4305 == 96))) {
      if ((uint)((int)(_4233) + (int)(-105)) < (uint)2) {
        _4355 = _185;
        __defer_4328_4354 = true;
      } else {
        if ((uint)_4233 > (uint)11) {
          if (!or(((uint)_4233 < (uint)21), (_4233 == 107))) {
            _4355 = false;
            __defer_4328_4354 = true;
          } else {
            _4358 = false;
            _4359 = true;
          }
        } else {
          if (!(_4233 == 6)) {
            _4355 = false;
            __defer_4328_4354 = true;
          } else {
            _4358 = false;
            _4359 = true;
          }
        }
      }
    } else {
      _4355 = true;
      __defer_4328_4354 = true;
    }
    if (__defer_4328_4354) {
      _4358 = _4355;
      _4359 = (_4233 == 7);
    }
    _4364 = exp2(log2(float(_3818.w)) * 2.2f) * 1000.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    bool __branch_chain_4357;
    if (_3862) {
      __branch_chain_4357 = true;
    } else {
      _4367 = _moonDirection.y;
      if (_3861 > _4367) {
        __branch_chain_4357 = true;
      } else {
        __branch_chain_4357 = false;
      }
    }
    if (__branch_chain_4357) {
      _4370 = _sunDirection.x;
      _4371 = _sunDirection.z;
      _4376 = _4370;
      _4377 = _3861;
      _4378 = _4371;
    } else {
      _4373 = _moonDirection.x;
      _4374 = _moonDirection.z;
      _4376 = _4373;
      _4377 = _4367;
      _4378 = _4374;
    }
    _4379 = _4171 * _4175;
    _4380 = _4172 * _4175;
    _4381 = _4173 * _4175;
    _4382 = _4376 - _1077;
    _4383 = _4377 - _1078;
    _4384 = _4378 - _1079;
    _4386 = rsqrt(dot(float3(_4382, _4383, _4384), float3(_4382, _4383, _4384)));  // [sem: invLength]
    _4387 = _4386 * _4382;
    _4388 = _4386 * _4383;
    _4389 = _4386 * _4384;
    _4390 = dot(float3(float(select(_1662, _204, _3857)), float(select(_1662, _205, _3858)), float(select(_1662, _206, _3859))), float3(_4376, _4377, _4378));
    _4391 = dot(float3(_4268, _4269, _4270), float3(_4376, _4377, _4378));
    _4393 = saturate(dot(float3(_4268, _4269, _4270), float3(_1708, _1709, _1710)));  // [sem: expr_sat]
    _4395 = saturate(dot(float3(_4268, _4269, _4270), float3(_4387, _4388, _4389)));  // [sem: expr_sat]
    _4396 = dot(float3(_1708, _1709, _1710), float3(_4387, _4388, _4389));
    _4398 = saturate(dot(float3(_4376, _4377, _4378), float3(_4387, _4388, _4389)));  // [sem: expr_sat]
    _4399 = (_4305 == 66);
    _4400 = (_4233 == 52);
    _4401 = or(_4400, _4399);
    bool __defer_4375_4725 = false;
    if (_4401) {
      _4403 = max(0.05f, _4188);
      _4405 = _bevelParams.y;
      if (_4400) {
        _4409 = _globalLightParams.z;
        _4413 = _globalLightParams.w;
        _4418 = (((asfloat(_4409) * _4188) + _4405) + (asfloat(_4413) * float(_276)));
      } else {
        _4418 = _4405;
      }
      _4432 = _2625 + 1.0f;
      _4436 = (_1592 * 7.0f) + 1.0f;
      // [sem: _3__36__0__0__g_blueNoise_sampleLod]
      _4441 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((((dot(float3(_1072, _1073, _1074), float3(((_1596 * _3303) - (_1595 * _3304)), ((_1594 * _3304) - (_1596 * _3302)), ((_1595 * _3302) - (_1594 * _3303)))) * 2.0f) / _4432) * _4436), (((dot(float3(_1072, _1073, _1074), float3(_1594, _1595, _1596)) * 0.5f) / _4432) * _4436)), 0.0f);
      _4448 = saturate((_4188 * 2.0f) + (_1592 * 0.5f));  // [sem: expr_sat]
      _4449 = _4441.x * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4450 = _4441.y * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4451 = _4441.z * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4462 = dot(float3(_1594, _1595, _1596), float3(_4376, _4377, _4378));
      _4463 = dot(float3(_1594, _1595, _1596), float3(_1708, _1709, _1710));
      _4469 = cos(abs(asin(_4463) - asin(_4462)) * 0.5f);
      _4473 = _4376 - (_4462 * _1594);
      _4474 = _4377 - (_4462 * _1595);
      _4475 = _4378 - (_4462 * _1596);
      _4479 = _1708 - (_4463 * _1594);
      _4480 = _1709 - (_4463 * _1595);
      _4481 = _1710 - (_4463 * _1596);
      // [sem: invLength]
      _4488 = rsqrt((dot(float3(_4479, _4480, _4481), float3(_4479, _4480, _4481)) * dot(float3(_4473, _4474, _4475), float3(_4473, _4474, _4475))) + 0.0001f) * dot(float3(_4473, _4474, _4475), float3(_4479, _4480, _4481));
      _4492 = sqrt(saturate((_4488 * 0.5f) + 0.5f));
      _4497 = _debugNormal.x;
      _4499 = _debugNormal.y;
      _4501 = _4403 * _4403;
      _4503 = _globalLightParams.y;
      _4508 = _variableRateShadingParams.z;
      _4510 = saturate(_4508 * _4501);  // [sem: expr_sat]
      _4511 = _variableRateShadingParams.w;
      _4513 = saturate(_4511 * _4501);  // [sem: expr_sat]
      _4514 = _4403 * 0.4f;
      _4515 = log2(_4178);
      _4516 = log2(_4179);
      _4517 = log2(_4180);
      _4521 = _4463 + _4462;
      _4522 = _4521 - (_4497 * _4418);
      _4523 = _4492 * 1.4142135f;
      _4524 = saturate(asfloat(_4503) * _4501) * _4523;
      _4526 = (_4522 * _4522) * -0.5f;
      _4532 = exp2((_4526 / (_4524 * _4524)) * 1.442695f) / (_4524 * 2.5066283f);
      _4538 = 1.0f - sqrt(saturate((dot(float3(_1708, _1709, _1710), float3(_4376, _4377, _4378)) * 0.5f) + 0.5f));
      _4539 = _4538 * _4538;
      _4545 = (_4492 * 0.25f) * (((_4539 * _4539) * (_4538 * 0.9534794f)) + 0.046520565f);
      if (_4233 == 66) {
        _4548 = (_4514 * _4514) * _4523;
        _4560 = (((exp2((_4526 / (_4548 * _4548)) * 1.442695f) / (_4548 * 2.5066283f)) + _4532) * _4545);
      } else {
        _4560 = (_4545 * _4532);
      }
      _4564 = _4521 - _4418;
      _4573 = 1.0f / ((1.19f / _4469) + (_4469 * 0.36f));
      _4578 = ((_4573 * (0.6f - (_4488 * 0.8f))) + 1.0f) * _4492;
      _4584 = 1.0f - (sqrt(saturate(1.0f - (_4578 * _4578))) * _4469);
      _4585 = _4584 * _4584;
      _4589 = 0.9534794f - ((_4585 * _4585) * (_4584 * 0.9534794f));
      _4590 = _4573 * _4578;
      _4595 = (sqrt(1.0f - (_4590 * _4590)) * 0.5f) / _4469;
      _4607 = ((_4589 * _4589) * (exp2((((_4564 * _4564) * -0.5f) / (_4510 * _4510)) * 1.442695f) / (_4510 * 2.5066283f))) * exp2(-5.741926f - (_4488 * 5.265837f));
      _4611 = _4521 - (_4499 * _4418);
      _4621 = 1.0f - (_4469 * 0.5f);
      _4622 = _4621 * _4621;
      _4626 = (_4622 * _4622) * (0.9534794f - (_4469 * 0.4767397f));
      _4628 = 0.9534794f - _4626;
      _4629 = 0.8f / _4469;
      _4645 = (((_4628 * _4628) * (_4626 + 0.046520565f)) * (exp2((((_4611 * _4611) * -0.5f) / (_4513 * _4513)) * 1.442695f) / (_4513 * 2.5066283f))) * exp2((_4488 * 24.525816f) + -24.208424f);
      _4652 = saturate(_4391);  // [sem: _4391_sat]
      _4662 = -0.0f - _4652;
      _4673 = saturate((_4391 + 1.0f) * 0.25f);  // [sem: expr_sat]
      _4678 = max(0.001f, dot(float3(_4178, _4179, _4180), float3(0.3f, 0.59f, 0.11f)));
      _4697 = ((((1.0f - abs(_4391)) - _4673) * 0.33f) + _4673) * 0.07957747f;
      _4699 = (exp2(log2(_4178 / _4678) * (1.0f - _3823)) * _4697) * sqrt(_4178);
      _4701 = (exp2(log2(_4179 / _4678) * (1.0f - _3824)) * _4697) * sqrt(_4179);
      _4703 = (exp2(log2(_4180 / _4678) * (1.0f - _3825)) * _4697) * sqrt(_4180);
      _4710 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4645 * exp2(log2(exp2(_4515)) * _4629)) + (_4607 * exp2(_4595 * _4515))) * _4662)))));
      _4711 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4645 * exp2(log2(exp2(_4516)) * _4629)) + (_4607 * exp2(_4595 * _4516))) * _4662)))));
      _4712 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4645 * exp2(log2(exp2(_4517)) * _4629)) + (_4607 * exp2(_4595 * _4517))) * _4662)))));
      _4722 = -0.0f - min(0.0f, ((_3823 * 0.31830987f) * min(0.0f, (-0.0f - ((_4560 * (lerp(_4449, 1.0f, _4448))) * _4652)))));
      _4723 = -0.0f - min(0.0f, ((_3824 * 0.31830987f) * min(0.0f, (-0.0f - ((_4560 * (lerp(_4450, 1.0f, _4448))) * _4652)))));
      _4724 = -0.0f - min(0.0f, ((_3825 * 0.31830987f) * min(0.0f, (-0.0f - ((_4560 * (lerp(_4451, 1.0f, _4448))) * _4652)))));
      if (!_4399) {
        _4726 = _4710;
        _4727 = _4711;
        _4728 = _4712;
        _4729 = _4722;
        _4730 = _4723;
        _4731 = _4724;
        _4732 = _4699;
        _4733 = _4701;
        _4734 = _4703;
        __defer_4375_4725 = true;
      } else {
        _5190 = _4396;
        _5191 = _4395;
        _5192 = _4710;
        _5193 = _4711;
        _5194 = _4712;
        _5195 = _4722;
        _5196 = _4723;
        _5197 = _4724;
        _5198 = _4699;
        _5199 = _4701;
        _5200 = _4703;
      }
    } else {
      _4726 = 0.0f;
      _4727 = 0.0f;
      _4728 = 0.0f;
      _4729 = 0.0f;
      _4730 = 0.0f;
      _4731 = 0.0f;
      _4732 = 0.0f;
      _4733 = 0.0f;
      _4734 = 0.0f;
      __defer_4375_4725 = true;
    }
    if (__defer_4375_4725) {
      if (!_4400) {
        _4736 = (_4233 == 33);
        _4737 = (_4233 == 53);
        _4738 = or(_4736, _4737);
        bool __defer_4735_4905 = false;
        if (_4738) {
          _4745 = _effectiveMetallicForVelvet;
          _4753 = (saturate(_4390) * 0.31830987f) * (((saturate(1.0f - _4745) + -1.0f) * _4237) + 1.0f);
          _4759 = max(dot(float3(_4178, _4179, _4180), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _4760 = sqrt(_4178);
          _4761 = sqrt(_4179);
          _4762 = sqrt(_4180);
          _4763 = _4760 - _4759;
          _4764 = _4761 - _4759;
          _4765 = _4762 - _4759;
          _4772 = saturate(1.0f - (pow(_4393, 4.0f)));  // [sem: expr_sat]
          _4785 = (((_4764 * _4234) + _4759) + ((_4764 * (_4237 - _4234)) * _4772)) * _4235;
          _4788 = saturate(1.0f - saturate(_4396));  // [sem: expr_sat]
          _4789 = _4788 * _4788;
          _4791 = (_4789 * _4789) * _4788;
          _4794 = _4791 * saturate(_4785 * 50.0f);
          _4795 = 1.0f - _4791;
          _4796 = _4795 * _4235;
          _4800 = (_4796 * (((_4763 * _4234) + _4759) + (_4772 * (_4763 * (_4237 - _4234))))) + _4794;
          _4801 = (_4795 * _4785) + _4794;
          _4802 = (_4796 * (((_4765 * _4234) + _4759) + ((_4765 * (_4237 - _4234)) * _4772))) + _4794;
          _4803 = min(_4395, 0.9999f);
          _4804 = _4803 * _4803;
          _4805 = 1.0f - _4804;
          _4817 = (((exp2(((-0.0f - _4804) / (_4805 * _4333)) * 1.442695f) * 4.0f) / (_4805 * _4805)) + 1.0f) / ((_4333 * 12.566371f) + 3.1415927f);
          _4821 = ((_4393 + _4391) - (_4393 * _4391)) * 4.0f;
          _4825 = (_4800 * _4817) / _4821;
          _4826 = (_4801 * _4817) / _4821;
          _4827 = (_4802 * _4817) / _4821;
          _4828 = 1.0f - _4332;
          _4840 = (((_4395 * _4333) - _4395) * _4395) + 1.0f;
          _4844 = (_4333 / ((_4840 * _4840) * 3.1415927f)) * (0.5f / ((((_4393 * _4828) + _4332) * _4390) + (_4393 * ((_4390 * _4828) + _4332))));
          _4860 = saturate(_4391);  // [sem: _4391_sat]
          _4865 = (_4236 * 1.5f) + 2.5f;
          _4866 = _4865 * _4865;
          _4876 = (max(0.0f, (0.3f - _4390)) * 0.25f) * ((exp2(_4866 * -0.48089835f) * 3.0f) + exp2(_4866 * -1.442695f));
          _4901 = (((1.0f - _4237) * 0.4774648f) * saturate(_4236)) * saturate((pow(_4395, 4.0f)) * exp2(log2(saturate(1.0f - abs(_4390))) * 3.0f));
          _4906 = (_4901 * _4760);
          _4907 = (_4901 * _4761);
          _4908 = (_4901 * _4762);
          _4909 = ((((max((_4844 * _4800), 0.0f) - _4825) * _4234) + _4825) * _4860);
          _4910 = ((((max((_4844 * _4801), 0.0f) - _4826) * _4234) + _4826) * _4860);
          _4911 = ((((max((_4844 * _4802), 0.0f) - _4827) * _4234) + _4827) * _4860);
          _4912 = (((_4760 * _3823) * _4876) + _4753);
          _4913 = (((_4761 * _3824) * _4876) + _4753);
          _4914 = (((_4762 * _3825) * _4876) + _4753);
          __defer_4735_4905 = true;
        } else {
          if (or((_4390 > 0.0f), (_4391 > 0.0f))) {
            _4906 = 0.0f;
            _4907 = 0.0f;
            _4908 = 0.0f;
            _4909 = 0.0f;
            _4910 = 0.0f;
            _4911 = 0.0f;
            _4912 = 0.0f;
            _4913 = 0.0f;
            _4914 = 0.0f;
            __defer_4735_4905 = true;
          } else {
            _5190 = _4396;
            _5191 = _4395;
            _5192 = _4726;
            _5193 = _4727;
            _5194 = _4728;
            _5195 = _4729;
            _5196 = _4730;
            _5197 = _4731;
            _5198 = _4732;
            _5199 = _4733;
            _5200 = _4734;
          }
        }
        if (__defer_4735_4905) {
          if (!_4736) {
            bool __defer_4915_5077 = false;
            if (_4737) {
              _5078 = _4729;
              _5079 = _4730;
              _5080 = _4731;
              _5081 = _4732;
              _5082 = _4733;
              _5083 = _4734;
              __defer_4915_5077 = true;
            } else {
              _4917 = saturate(_4390);  // [sem: _4390_sat]
              _4918 = 1.0f - _4333;
              _4919 = 1.0f - _4398;
              _4920 = _4919 * _4919;
              _4923 = ((_4920 * _4920) * _4919) + _4398;
              _4924 = 1.0f - _4917;
              _4925 = _4924 * _4924;
              _4930 = 1.0f - _4393;
              _4931 = _4930 * _4930;
              _4958 = (_4917 * 0.31830987f) * ((((_4398 * ((((_4918 * 34.5f) + -59.0f) * _4918) + 24.5f)) * exp2(-0.0f - (max(((_4918 * 73.2f) + -21.2f), 8.9f) * sqrt(_4395)))) + _4923) + ((((1.0f - ((_4925 * _4925) * (_4924 * 0.75f))) * (1.0f - ((_4931 * _4931) * (_4930 * 0.75f)))) - _4923) * saturate((_4918 * 2.2f) + -0.5f)));
              _4961 = saturate(1.0f - saturate(_4396));  // [sem: expr_sat]
              _4962 = _4961 * _4961;
              _4964 = (_4962 * _4962) * _4961;
              _4967 = _4964 * saturate(_4330 * 50.0f);
              _4968 = 1.0f - _4964;
              _4972 = (_4968 * _4329) + _4967;
              _4973 = (_4968 * _4330) + _4967;
              _4974 = (_4968 * _4331) + _4967;
              if (!(_4233 == 29)) {
                _4976 = saturate(_4391);  // [sem: _4391_sat]
                _4977 = 1.0f - _4332;
                _4989 = (((_4395 * _4333) - _4395) * _4395) + 1.0f;
                _4993 = (_4333 / ((_4989 * _4989) * 3.1415927f)) * (0.5f / ((((_4393 * _4977) + _4332) * _4391) + (_4393 * ((_4391 * _4977) + _4332))));
                _5004 = (max((_4993 * _4972), 0.0f) * _4976);
                _5005 = (max((_4993 * _4973), 0.0f) * _4976);
                _5006 = (max((_4993 * _4974), 0.0f) * _4976);
              } else {
                _5004 = 0.0f;
                _5005 = 0.0f;
                _5006 = 0.0f;
              }
              bool __defer_5003_5049 = false;
              bool __defer_5003_5044 = false;
              if (_4306) {
                if (_4233 == 65) {
                  _5050 = _5004;
                  _5051 = _5005;
                  _5052 = _5006;
                  __defer_5003_5049 = true;
                } else {
                  _5014 = 1.0f - _4338;
                  _5026 = (((_4395 * _4339) - _4395) * _4395) + 1.0f;
                  _5030 = (_4339 / ((_5026 * _5026) * 3.1415927f)) * (0.5f / ((((_4393 * _5014) + _4338) * _4391) + (_4393 * ((_4391 * _5014) + _4338))));
                  _5037 = saturate(_4391) * 0.39990234f;
                  _5045 = ((max((_5030 * _4972), 0.0f) * _5037) + (_5004 * 0.60009766f));
                  _5046 = ((max((_5030 * _4973), 0.0f) * _5037) + (_5005 * 0.60009766f));
                  _5047 = ((max((_5030 * _4974), 0.0f) * _5037) + (_5006 * 0.60009766f));
                  __defer_5003_5044 = true;
                }
              } else {
                _5045 = _5004;
                _5046 = _5005;
                _5047 = _5006;
                __defer_5003_5044 = true;
              }
              if (__defer_5003_5044) {
                if (_4233 == 65) {
                  _5050 = _5045;
                  _5051 = _5046;
                  _5052 = _5047;
                  __defer_5003_5049 = true;
                } else {
                  _5078 = _5045;
                  _5079 = _5046;
                  _5080 = _5047;
                  _5081 = _4958;
                  _5082 = _4958;
                  _5083 = _4958;
                  __defer_4915_5077 = true;
                }
              }
              if (__defer_5003_5049) {
                _5054 = _exposure2.x;
                _5055 = max(1e-06f, _5054);
                _5064 = ((_4917 * 50.265484f) * (pow(_4393, 16.0f))) / (((_5055 * _5055) * 1e+06f) + 1.0f);
                _5151 = ((((_5064 * _4178) - _4958) * _4232) + _4958);
                _5152 = ((((_5064 * _4179) - _4958) * _4232) + _4958);
                _5153 = ((((_5064 * _4180) - _4958) * _4232) + _4958);
                _5154 = _4396;
                _5155 = _4395;
                _5156 = _5050;
                _5157 = _5051;
                _5158 = _5052;
              }
            }
            if (__defer_4915_5077) {
              if (or(_4271, (_4233 == 54))) {
                _5088 = dot(float3(_1708, _1709, _1710), float3(_4268, _4269, _4270)) * 2.0f;
                _5092 = _1708 - (_5088 * _4268);
                _5093 = _1709 - (_5088 * _4269);
                _5094 = _1710 - (_5088 * _4270);
                _5095 = _4376 - _5092;
                _5096 = _4377 - _5093;
                _5097 = _4378 - _5094;
                _5099 = rsqrt(dot(float3(_5095, _5096, _5097), float3(_5095, _5096, _5097)));  // [sem: invLength]
                _5100 = _5095 * _5099;
                _5101 = _5096 * _5099;
                _5102 = _5097 * _5099;
                _5103 = -0.0f - _5092;
                _5104 = -0.0f - _5093;
                _5105 = -0.0f - _5094;
                _5107 = saturate(dot(float3(_4268, _4269, _4270), float3(_5103, _5104, _5105)));  // [sem: expr_sat]
                _5109 = saturate(dot(float3(_4268, _4269, _4270), float3(_5100, _5101, _5102)));  // [sem: expr_sat]
                _5111 = saturate(_4391);  // [sem: _4391_sat]
                _5122 = 1.0f - ((_5109 * _5109) * 0.9f);
                _5125 = (0.03183099f / (_5122 * _5122)) * (0.5f / ((((_5107 * 0.9f) + 0.1f) * _4391) + (_5107 * ((_4391 * 0.9f) + 0.1f))));
                _5151 = _5081;
                _5152 = _5082;
                _5153 = _5083;
                _5154 = dot(float3(_5103, _5104, _5105), float3(_5100, _5101, _5102));
                _5155 = _5109;
                _5156 = (((float(half(max((_5125 * _4178), 0.0f) * _5111)) - _5078) * 0.875f) + _5078);
                _5157 = (((float(half(max((_5125 * _4179), 0.0f) * _5111)) - _5079) * 0.875f) + _5079);
                _5158 = (((float(half(max((_5125 * _4180), 0.0f) * _5111)) - _5080) * 0.875f) + _5080);
              } else {
                _5151 = _5081;
                _5152 = _5082;
                _5153 = _5083;
                _5154 = _4396;
                _5155 = _4395;
                _5156 = _5078;
                _5157 = _5079;
                _5158 = _5080;
              }
            }
          } else {
            _5151 = _4732;
            _5152 = _4733;
            _5153 = _4734;
            _5154 = _4396;
            _5155 = _4395;
            _5156 = _4729;
            _5157 = _4730;
            _5158 = _4731;
          }
          _5180 = select(_4738, _4909, _5156) * _3823;
          _5181 = select(_4738, _4910, _5157) * _3824;
          _5182 = select(_4738, _4911, _5158) * _3825;
          _5190 = _5154;
          _5191 = _5155;
          _5192 = select(_4738, 0.0f, _4726);
          _5193 = select(_4738, 0.0f, _4727);
          _5194 = select(_4738, 0.0f, _4728);
          _5195 = select(_4738, (_5180 + _4906), _5180);
          _5196 = select(_4738, (_5181 + _4907), _5181);
          _5197 = select(_4738, (_5182 + _4908), _5182);
          _5198 = (select(_4738, _4912, (-0.0f - min(-0.0f, (-0.0f - _5151)))) * _3823);
          _5199 = (select(_4738, _4913, (-0.0f - min(-0.0f, (-0.0f - _5152)))) * _3824);
          _5200 = (select(_4738, _4914, (-0.0f - min(-0.0f, (-0.0f - _5153)))) * _3825);
        }
      } else {
        _5190 = _4396;
        _5191 = _4395;
        _5192 = _4726;
        _5193 = _4727;
        _5194 = _4728;
        _5195 = _4729;
        _5196 = _4730;
        _5197 = _4731;
        _5198 = _4732;
        _5199 = _4733;
        _5200 = _4734;
      }
    }
    if (_4359) {
      _5204 = max(0.0f, (0.3f - _4390)) * 0.23190688f;
      _5212 = ((_5204 * _3823) + _5198);
      _5213 = ((_5204 * _3824) + _5199);
      _5214 = ((_5204 * _3825) + _5200);
    } else {
      _5212 = _5198;
      _5213 = _5199;
      _5214 = _5200;
    }
    if (_4240) {
      _5218 = max(0.0f, (0.3f - _4390)) * 0.23190688f;
      _5226 = ((_5218 * _3823) + _5212);
      _5227 = ((_5218 * _3824) + _5213);
      _5228 = ((_5218 * _3825) + _5214);
    } else {
      _5226 = _5212;
      _5227 = _5213;
      _5228 = _5214;
    }
    _5230 = 1.0f - (_5190 * 0.85f);
    bool __defer_5225_5592 = false;
    bool __defer_5225_5579 = false;
    bool __defer_5225_5565 = false;
    if (_4306) {
      _5234 = max(4.0f, _4364);
      _5235 = _5234 * _5234;
      _5237 = exp2(_5235 * -225.4211f);
      _5242 = exp2(_5235 * -29.807749f);
      _5250 = exp2(_5235 * -7.7149463f);
      _5256 = exp2(_5235 * -2.5444357f);
      _5258 = _5256 * 0.007f;
      _5263 = exp2(_5235 * -0.72497237f);
      _5278 = saturate(dot(float3(_4376, _4377, _4378), float3((-0.0f - _3302), (-0.0f - _3303), (-0.0f - _3304))) + 0.3f) * 0.31830987f;
      _5566 = ((_5278 * ((((((_5242 * 0.1f) + (_5237 * 0.233f)) + (_5250 * 0.118f)) + (_5256 * 0.113f)) + (_5263 * 0.358f)) + (exp2(_5235 * -0.19469568f) * 0.078f))) + _5226);
      _5567 = ((_5278 * (((((_5242 * 0.336f) + (_5237 * 0.455f)) + (_5250 * 0.198f)) + _5258) + (_5263 * 0.004f))) + _5227);
      _5568 = ((_5278 * (((_5242 * 0.344f) + (_5237 * 0.649f)) + _5258)) + _5228);
      __defer_5225_5565 = true;
    } else {
      bool __defer_5285_5546 = false;
      if (_4401) {
        _5288 = dot(float3(_4178, _4179, _4180), float3(0.212671f, 0.71516f, 0.072169f)) * _4177;
        _5291 = _5288 + (_1643 - (_5288 * _1643));
        _5298 = (pow(_3823, 1.2f));
        _5299 = (pow(_3824, 1.2f));
        _5300 = (pow(_3825, 1.2f));
        _5306 = saturate(abs(dot(float3(_4376, _4377, _4378), float3(_1594, _1595, _1596))));  // [sem: expr_sat]
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _5315 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5306, _4188, saturate(sqrt(sqrt(_4178)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _5318 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5306, _4188, saturate(sqrt(sqrt(_4179)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _5321 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5306, _4188, saturate(sqrt(sqrt(_4180)))), 0.0f);
        _5330 = min(0.99f, _5315.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5331 = min(0.99f, _5318.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5332 = min(0.99f, _5321.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5333 = min(0.99f, _5315.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5334 = min(0.99f, _5318.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5335 = min(0.99f, _5321.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5336 = _5330 * _5330;
        _5337 = _5331 * _5331;
        _5338 = _5332 * _5332;
        _5339 = _5333 * _5333;
        _5340 = _5334 * _5334;
        _5341 = _5335 * _5335;
        _5342 = _5339 * _5333;
        _5343 = _5340 * _5334;
        _5344 = _5341 * _5335;
        _5345 = 1.0f - _5336;
        _5346 = 1.0f - _5337;
        _5347 = 1.0f - _5338;
        _5357 = _5345 * _5345;
        _5358 = _5346 * _5346;
        _5359 = _5347 * _5347;
        _5360 = _5357 * _5345;
        _5361 = _5358 * _5346;
        _5362 = _5359 * _5347;
        _5370 = min(max(_4188, 0.18f), 0.6f);
        _5371 = _5370 * _5370;
        _5372 = _5371 * 0.25f;
        _5373 = _5371 * 4.0f;
        _5375 = (_5331 + _5330) + _5332;
        _5376 = _5330 / _5375;
        _5377 = _5331 / _5375;
        _5378 = _5332 / _5375;
        _5379 = dot(float3(_5371, _5372, _5373), float3(_5376, _5377, _5378));
        _5380 = _5379 * _5379;
        _5384 = (asin(min(max(dot(float3(_1594, _1595, _1596), float3(_1708, _1709, _1710)), -1.0f), 1.0f)) + asin(min(max(dot(float3(_1594, _1595, _1596), float3(_4376, _4377, _4378)), -1.0f), 1.0f))) * 0.5f;
        _5385 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_5376, _5377, _5378));
        _5395 = _5385 * _5385;
        _5418 = (_5334 + _5333) + _5335;
        _5422 = dot(float3(_5371, _5372, _5373), float3((_5333 / _5418), (_5334 / _5418), (_5335 / _5418)));
        _5426 = sqrt((_5422 * _5422) + (_5380 * 2.0f));
        _5444 = (_5422 * 3.0f) + (_5379 * 2.0f);
        _5451 = (((_5342 + _5333) * ((_5336 * 0.7f) + 1.0f)) * _5426) / ((_5444 * _5342) + _5333);
        _5452 = (((_5343 + _5334) * ((_5337 * 0.7f) + 1.0f)) * _5426) / ((_5444 * _5343) + _5334);
        _5453 = (((_5344 + _5335) * ((_5338 * 0.7f) + 1.0f)) * _5426) / ((_5444 * _5344) + _5335);
        _5457 = _5384 - (((_5395 * (((_5336 * 4.0f) * _5339) + (_5357 * 2.0f))) * (1.0f - ((_5339 * 2.0f) / _5357))) / _5360);
        _5464 = _5384 - (((_5395 * (((_5337 * 4.0f) * _5340) + (_5358 * 2.0f))) * (1.0f - ((_5340 * 2.0f) / _5358))) / _5361);
        _5471 = _5384 - (((_5395 * (((_5338 * 4.0f) * _5341) + (_5359 * 2.0f))) * (1.0f - ((_5341 * 2.0f) / _5359))) / _5362);
        _5479 = (1.0f - _1592) * 2.1f;
        _5500 = (_1592 * 0.31830987f) * saturate(_4390);
        _5547 = _5298;
        _5548 = _5299;
        _5549 = _5300;
        _5550 = (((_5291 * _4379) * _5298) * ((((((_5342 * _5336) / _5360) + ((_5333 * _5336) / _5345)) * _5479) * exp2((((_5457 * _5457) * -0.5f) / ((_5451 * _5451) + _5380)) * 1.442695f)) + _5192));
        _5551 = (((_5291 * _4380) * _5299) * ((((((_5343 * _5337) / _5361) + ((_5334 * _5337) / _5346)) * _5479) * exp2((((_5464 * _5464) * -0.5f) / ((_5452 * _5452) + _5380)) * 1.442695f)) + _5193));
        _5552 = (((_5291 * _4381) * _5300) * ((((((_5344 * _5338) / _5362) + ((_5335 * _5338) / _5347)) * _5479) * exp2((((_5471 * _5471) * -0.5f) / ((_5453 * _5453) + _5380)) * 1.442695f)) + _5194));
        _5553 = (_5500 * _5298);
        _5554 = (_5500 * _5299);
        _5555 = (_5500 * _5300);
        __defer_5285_5546 = true;
      } else {
        if (_4358) {
          if (_4233 == 97) {
            _5593 = ((_5195 * _4379) * _3823);
            _5594 = ((_5196 * _4380) * _3824);
            _5595 = ((_5197 * _4381) * _3825);
            _5596 = (_5226 * _4379);
            _5597 = (_5227 * _4380);
            _5598 = (_5228 * _4381);
            _5599 = _5192;
            _5600 = _5193;
            _5601 = _5194;
            _5602 = _3823;
            _5603 = _3824;
            _5604 = _3825;
            __defer_5225_5592 = true;
          } else {
            if ((uint)((int)(_4233) + (int)(-105)) < (uint)2) {
              _5547 = _3823;
              _5548 = _3824;
              _5549 = _3825;
              _5550 = _5192;
              _5551 = _5193;
              _5552 = _5194;
              _5553 = _5226;
              _5554 = _5227;
              _5555 = _5228;
              __defer_5285_5546 = true;
            } else {
              if (!(_4364 >= 999.9f)) {
                _5531 = ((max(0.002f, _4364) * 0.4f) / ((_4232 * 100.0f) + 0.1f));
              } else {
                _5531 = 1000.0f;
              }
              _5532 = _5531 * _5531;
              _5542 = (((_4232 * 0.25f) * (0.022082746f / (_5230 * _5230))) * max(0.0f, (0.3f - _4390))) * ((exp2(_5532 * -0.48089835f) * 3.0f) + exp2(_5532 * -1.442695f));
              _5566 = (_5542 + _5226);
              _5567 = (_5542 + _5227);
              _5568 = (_5542 + _5228);
              __defer_5225_5565 = true;
            }
          }
        } else {
          _5566 = _5226;
          _5567 = _5227;
          _5568 = _5228;
          __defer_5225_5565 = true;
        }
      }
      if (__defer_5285_5546) {
        _5580 = ((_5195 * _4379) * _5547);
        _5581 = ((_5196 * _4380) * _5548);
        _5582 = ((_5197 * _4381) * _5549);
        _5583 = (_5553 * _4379);
        _5584 = (_5554 * _4380);
        _5585 = (_5555 * _4381);
        _5586 = _5550;
        _5587 = _5551;
        _5588 = _5552;
        _5589 = _5547;
        _5590 = _5548;
        _5591 = _5549;
        __defer_5225_5579 = true;
      }
    }
    if (__defer_5225_5565) {
      _5569 = _5566 * _4379;
      _5570 = _5567 * _4380;
      _5571 = _5568 * _4381;
      _5573 = (_5195 * _4379) * _3823;
      _5575 = (_5196 * _4380) * _3824;
      _5577 = (_5197 * _4381) * _3825;
      bool __branch_chain_5565;
      if (_4233 == 97) {
        _5593 = _5573;
        _5594 = _5575;
        _5595 = _5577;
        _5596 = _5569;
        _5597 = _5570;
        _5598 = _5571;
        _5599 = _5192;
        _5600 = _5193;
        _5601 = _5194;
        _5602 = _3823;
        _5603 = _3824;
        _5604 = _3825;
        __branch_chain_5565 = true;
      } else {
        _5580 = _5573;
        _5581 = _5575;
        _5582 = _5577;
        _5583 = _5569;
        _5584 = _5570;
        _5585 = _5571;
        _5586 = _5192;
        _5587 = _5193;
        _5588 = _5194;
        _5589 = _3823;
        _5590 = _3824;
        _5591 = _3825;
        if (_4341) {
          _5593 = _5580;
          _5594 = _5581;
          _5595 = _5582;
          _5596 = _5583;
          _5597 = _5584;
          _5598 = _5585;
          _5599 = _5586;
          _5600 = _5587;
          _5601 = _5588;
          _5602 = _5589;
          _5603 = _5590;
          _5604 = _5591;
          __branch_chain_5565 = true;
        } else {
          _5734 = _5583;
          _5735 = _5584;
          _5736 = _5585;
          _5737 = _5586;
          _5738 = _5587;
          _5739 = _5588;
          _5740 = _5580;
          _5741 = _5581;
          _5742 = _5582;
          __branch_chain_5565 = false;
        }
      }
      if (__branch_chain_5565) {
        __defer_5225_5592 = true;
      }
    }
    if (__defer_5225_5579) {
      if (_4341) {
        _5593 = _5580;
        _5594 = _5581;
        _5595 = _5582;
        _5596 = _5583;
        _5597 = _5584;
        _5598 = _5585;
        _5599 = _5586;
        _5600 = _5587;
        _5601 = _5588;
        _5602 = _5589;
        _5603 = _5590;
        _5604 = _5591;
        __defer_5225_5592 = true;
      } else {
        _5734 = _5583;
        _5735 = _5584;
        _5736 = _5585;
        _5737 = _5586;
        _5738 = _5587;
        _5739 = _5588;
        _5740 = _5580;
        _5741 = _5581;
        _5742 = _5582;
      }
    }
    if (__defer_5225_5592) {
      if (and((_121 < 1000.0f), (_3810 == 0.0h))) {
        if (!(abs(_3303) > 0.99f)) {
          _5612 = -0.0f - _3304;
          _5614 = rsqrt(dot(float3(_5612, 0.0f, _3302), float3(_5612, 0.0f, _3302)));  // [sem: invLength]
          _5618 = (_5614 * _5612);
          _5619 = (_5614 * _3302);
        } else {
          _5618 = 1.0f;
          _5619 = 0.0f;
        }
        _5621 = -0.0f - (_3303 * _5619);
        _5624 = (_5619 * _3302) - (_5618 * _3304);
        _5625 = _5618 * _3303;
        _5627 = rsqrt(dot(float3(_5621, _5624, _5625), float3(_5621, _5624, _5625)));  // [sem: invLength]
        // [sem: _3__36__0__0__g_blueNoise_sampleLod]
        _5635 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5618, 0.0f, _5619), float3(_3965, _3966, _3968)), dot(float3((_5627 * _5621), (_5624 * _5627), (_5627 * _5625)), float3(_3965, _3966, _3968))), 0.0f);
        _5639 = _5635.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5640 = _5635.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5641 = _5635.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
        _5643 = rsqrt(dot(float3(_5639, _5640, _5641), float3(_5639, _5640, _5641)));  // [sem: invLength]
        _5647 = (_5639 * _5643) + _4268;
        _5648 = (_5640 * _5643) + _4269;
        _5649 = (_5641 * _5643) + _4270;
        _5651 = rsqrt(dot(float3(_5647, _5648, _5649), float3(_5647, _5648, _5649)));  // [sem: invLength]
        _5652 = _5647 * _5651;
        _5653 = _5648 * _5651;
        _5654 = _5649 * _5651;
        _5666 = abs(((_102 * 2.0f) * _4249) + -1.0f);
        _5667 = abs(1.0f - ((_103 * 2.0f) * _4250));
        _5670 = saturate(_5666 * _5666);  // [sem: expr_sat]
        _5671 = saturate(_5667 * _5667);  // [sem: expr_sat]
        _5685 = dot(float3((-0.0f - _5652), (-0.0f - _5653), (-0.0f - _5654)), float3(_4376, _4377, _4378));
        _5687 = saturate(dot(float3(_5652, _5653, _5654), float3(_1708, _1709, _1710)));  // [sem: expr_sat]
        _5689 = saturate(1.0f - _5190);  // [sem: expr_sat]
        _5690 = _5689 * _5689;
        _5692 = (_5690 * _5690) * _5689;
        _5708 = 1.0f - ((_5191 * _5191) * 0.9999f);
        _5715 = (max((((3.1830987e-05f / (_5708 * _5708)) * (0.5f / ((((_5687 * 0.9999f) + 0.0001f) * _5685) + (_5687 * ((_5685 * 0.9999f) + 0.0001f))))) * (lerp(_5692, 1.0f, 0.08f))), 0.0f) * saturate(_5685)) + (exp2(log2(saturate(dot(float3(_1708, _1709, _1710), float3(_5652, _5653, _5654)))) * 1024.0f) * 50.0f);
        // [sem: expr_sat]
        _5720 = saturate(1.0f - (_121 * 0.001f)) * ((1.0f - ((_5671 * _5671) * (3.0f - (_5671 * 2.0f)))) * (1.0f - ((_5670 * _5670) * (3.0f - (_5670 * 2.0f)))));
        _5734 = _5596;
        _5735 = _5597;
        _5736 = _5598;
        _5737 = _5599;
        _5738 = _5600;
        _5739 = _5601;
        _5740 = ((((_5720 * _4379) * _5602) * _5715) + _5593);
        _5741 = ((((_5720 * _4380) * _5603) * _5715) + _5594);
        _5742 = ((((_5720 * _4381) * _5604) * _5715) + _5595);
      } else {
        _5734 = _5596;
        _5735 = _5597;
        _5736 = _5598;
        _5737 = _5599;
        _5738 = _5600;
        _5739 = _5601;
        _5740 = _5593;
        _5741 = _5594;
        _5742 = _5595;
      }
    }
    _5749 = _5734 + _3811;
    _5750 = _5735 + _3812;
    _5751 = _5736 + _3813;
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
    if (FOLIAGE_TRANSMISSION > 0.0f && ((uint)(_117 - 12) < 7u)) {
      float3 _rndx_ft = FoliageTransmission(
          float3(_1708, _1709, _1710),
          float3(_4376, _4377, _4378),
          float3(float(select(_1662, _204, _3857)), float(select(_1662, _205, _3858)), float(select(_1662, _206, _3859))),
          _4390,
          float3(_3823, _3824, _3825),
          float3(_4379, _4380, _4381));
      _5749 += _rndx_ft.x;
      _5750 += _rndx_ft.y;
      _5751 += _rndx_ft.z;
    }
    // RenoDX: <<< [Patch: FoliageTransmission]
    _5753 = _frameNumber.x;
    _5754 = (uint)((uint)(_5753)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_5754)) + (uint)((uint)(_99)))) | (int)((int)((uint)((uint)(_5754)) + (uint)((uint)(_101))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_99) >> 5), ((int)(_101) >> 5))] = float4((half)(half(_5749)), (half)(half(_5750)), (half)(half(_5751)), 1.0f);
    }
    _5769 = ((uint)(_4233 & 24) > (uint)23);
    if (_4309) {
      _5786 = saturate(exp2((_4304 * _4304) * (_121 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _5776 = _cavityParams.z;
      _5786 = select((_5776 > 0.0f), select(_186, 0.0f, _1702), 1.0f);  // [sem: expr_sat]
    }
    _5788 = _cavityParams.x;
    _5808 = _lightingParams.x;
    _5810 = _sunDirection.y;
    bool __branch_chain_5785;
    if (_5810 > 0.0f) {
      __branch_chain_5785 = true;
    } else {
      _5814 = _moonDirection.y;
      if (_5810 > _5814) {
        __branch_chain_5785 = true;
      } else {
        __branch_chain_5785 = false;
      }
    }
    if (__branch_chain_5785) {
      _5817 = _sunDirection.x;
      _5818 = _sunDirection.z;
      _5823 = _5817;
      _5824 = _5810;
      _5825 = _5818;
    } else {
      _5820 = _moonDirection.x;
      _5821 = _moonDirection.z;
      _5823 = _5820;
      _5824 = _5814;
      _5825 = _5821;
    }
    if (and((_1100 > 0.0f), (_4233 == 55))) {
      _5831 = saturate(dot(float3(_4216, _4217, _4218), float3(_1708, _1709, _1710)));  // [sem: expr_sat]
      _5834 = 1.0f - saturate(dot(float3(_3302, _3303, _3304), float3(_1708, _1709, _1710)));
      _5835 = _5834 * _5834;
      _5839 = (1.0f - ((_5835 * _5835) * _5834)) * 0.96f;
      _5846 = sqrt(((_5831 * _5831) * 0.354308f) + 0.645692f) * ((_1101 * 0.9071999f) + 0.898f);
      _5847 = _5846 * 2.2256844f;
      _5848 = _5846 * 1.9968051f;
      _5849 = _5846 * 1.805706f;
      _5850 = _5846 * 1.6498927f;
      _5867 = 8.570963f / _5846;
      _5868 = _5867 * 0.4493f;
      _5869 = _5867 * 0.5008f;
      _5870 = _5867 * 0.5538f;
      _5871 = _5867 * 0.6061f;
      _5872 = _5868 * abs(_5847 - floor(_5847 + 0.5f));
      _5873 = _5869 * abs(_5848 - floor(_5848 + 0.5f));
      _5874 = _5870 * abs(_5849 - floor(_5849 + 0.5f));
      _5875 = _5871 * abs(_5850 - floor(_5850 + 0.5f));
      _5876 = _5868 - _5872;
      _5877 = _5869 - _5873;
      _5878 = _5870 - _5874;
      _5879 = _5871 - _5875;
      _5904 = exp2((_5876 * _5876) * -1.442695f) + exp2((_5872 * _5872) * -1.442695f);
      _5905 = exp2((_5877 * _5877) * -1.442695f) + exp2((_5873 * _5873) * -1.442695f);
      _5906 = exp2((_5878 * _5878) * -1.442695f) + exp2((_5874 * _5874) * -1.442695f);
      _5907 = exp2((_5879 * _5879) * -1.442695f) + exp2((_5875 * _5875) * -1.442695f);
      _5920 = _5839 * _1100;
      _5921 = saturate((dot(float4(_5904, _5905, _5906, _5907), float4(0.0849f, -0.2691f, -0.1603f, 1.1939f)) * 0.5f) + 0.12f) * _5920;
      _5922 = saturate((dot(float4(_5904, _5905, _5906, _5907), float4(-0.1124f, 0.273f, 0.8151f, -0.1269f)) * 0.5f) + 0.12f) * _5920;
      _5923 = saturate((dot(float4(_5904, _5905, _5906, _5907), float4(0.8931f, 0.0966f, -0.1447f, 0.0074f)) * 0.5f) + 0.12f) * _5920;
      _5924 = _5823 - _1077;
      _5925 = _5824 - _1078;
      _5926 = _5825 - _1079;
      _5928 = rsqrt(dot(float3(_5924, _5925, _5926), float3(_5924, _5925, _5926)));  // [sem: invLength]
      _5933 = saturate(dot(float3(_4216, _4217, _4218), float3((_5928 * _5924), (_5928 * _5925), (_5928 * _5926))));  // [sem: expr_sat]
      _5935 = saturate(dot(float3(_4216, _4217, _4218), float3(_5823, _5824, _5825)));  // [sem: expr_sat]
      _5938 = 1.0f - ((_5933 * _5933) * 0.9919f);
      _5941 = (_5831 * 2.0f) * _5935;
      _5952 = 1.0f - saturate(dot(float3(_3302, _3303, _3304), float3(_5823, _5824, _5825)));
      _5953 = _5952 * _5952;
      _5959 = ((_5808 * 0.96f) * (((0.0012891551f / max(((((_5935 + _5831) - _5941) * 0.09f) + _5941), 1e-05f)) * _5935) / (_5938 * _5938))) * (1.0f - ((_5953 * _5953) * _5952));
      _5970 = saturate(0.9875406f - ((1.0f - _5831) * 0.00161676f)) * _5839;
      _5990 = ((1.0f - _5921) * _5749);
      _5991 = ((1.0f - _5922) * _5750);
      _5992 = ((1.0f - _5923) * _5751);
      _5993 = (((((_4171 * _3823) * _5959) + (_5970 * (max(_3528, 0.0f) / max(((_3519 * _2549) + _3520), 0.001f)))) * _5921) + _3528);
      _5994 = (((((_4172 * _3824) * _5959) + (_5970 * (max(_3530, 0.0f) / max(((_3519 * _2550) + _3520), 0.001f)))) * _5922) + _3530);
      _5995 = (((((_4173 * _3825) * _5959) + (_5970 * (max(_3532, 0.0f) / max(((_3519 * _2551) + _3520), 0.001f)))) * _5923) + _3532);
    } else {
      _5990 = _5749;
      _5991 = _5750;
      _5992 = _5751;
      _5993 = _3528;
      _5994 = _3530;
      _5995 = _3532;
    }
    _5997 = _underwaterLightExtinction;
    if (!(_5997 == 0.0f)) {
      _6001 = _atmosphereSeaBaseline;
      _6003 = _viewPos.y;
      _6004 = _underwaterExtinctionStartDepth;
      _6007 = _underwaterExtinctionEndDepth;
      _6012 = saturate(((_6001 - _6004) - _6003) / (_6007 - _6004));  // [sem: expr_sat]
    } else {
      _6012 = 0.0f;  // [sem: expr_sat]
    }
    _6014 = _underwatertExtinctionScale.x;
    _6019 = _exposure0.x;
    _6021 = _inverseExposureBoostMax;
    _6025 = exp2(((-0.0f - ((_5997 * _6012) * _6014)) / min(_6021, max(1.0f, _6019))) * 1.442695f);
    _6038 = select(_4306, 1.0f, (select((_5788 == 0.0f), 1.0f, _5786) * select(and(_185, _5769), (1.0f - _1702), 1.0f)));
    _6042 = min(60000.0f, ((_5993 - min(0.0f, (-0.0f - (_5740 * _6025)))) * _6038));
    _6043 = min(60000.0f, ((_5994 - min(0.0f, (-0.0f - (_5741 * _6025)))) * _6038));
    _6044 = min(60000.0f, ((_5995 - min(0.0f, (-0.0f - (_5742 * _6025)))) * _6038));
    _6046 = _renderParams.x;
    _6047 = 1.0f - _6046;
    _6054 = half((_6046 * _4178) + _6047);
    _6055 = half((_6046 * _4179) + _6047);
    _6056 = half((_6046 * _4180) + _6047);
    _6057 = _4233 & -5;
    if (!or(((uint)((int)(_4233) + (int)(-53)) < (uint)2), (_6057 == 33))) {
      if (_6057 == 51) {
        _6073 = _3810;
        _6074 = saturate(((float(_6054) + float(_6055)) + float(_6056)) * 1.2f);  // [sem: expr_sat]
      } else {
        _6073 = _3810;
        _6074 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _6073 = 0.0h;
      _6074 = 1.0f;  // [sem: expr_sat]
    }
    _6075 = float(_6073);
    _6076 = float(_6054);
    _6077 = float(_6055);
    _6078 = float(_6056);
    _6084 = (0.7f / min(max(max(max(_6076, _6077), _6078), 0.01f), 0.7f)) * _6074;
    _6091 = ((_6084 * _6076) + -0.04f) * _6075;
    _6092 = ((_6084 * _6077) + -0.04f) * _6075;
    _6093 = ((_6084 * _6078) + -0.04f) * _6075;
    _6094 = _6091 + 0.04f;
    _6095 = _6092 + 0.04f;
    _6096 = _6093 + 0.04f;
    if (or(_4335, or(_4400, or(_4399, or((_4233 == 33), (_4233 == 53)))))) {
      // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
      _6108 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__3__40__0__0__g_samplerClamp, float2(min(0.99f, _1716), (1.0f - max(0.02f, float(_277)))), 0.0f);
      _6112 = _6108.x;
      _6113 = _6108.y;
    } else {
      _6112 = _3519;
      _6113 = _3520;
    }
    _6117 = (_6112 * _6094) + _6113;
    _6118 = (_6112 * _6095) + _6113;
    _6119 = (_6112 * _6096) + _6113;
    _6121 = (1.0f - _6112) - _6113;
    _6128 = ((0.96f - _6091) * 0.04761905f) + _6094;
    _6129 = ((0.96f - _6092) * 0.04761905f) + _6095;
    _6130 = ((0.96f - _6093) * 0.04761905f) + _6096;
    _6147 = saturate(1.0f - _3805);  // [sem: expr_sat]
    _6148 = (((_6117 * _6128) / (1.0f - (_6121 * _6128))) * _6121) * _6147;
    _6149 = (((_6118 * _6129) / (1.0f - (_6121 * _6129))) * _6121) * _6147;
    _6150 = (((_6119 * _6130) / (1.0f - (_6121 * _6130))) * _6121) * _6147;
    _6161 = float(1.0h - _6073);
    _6171 = half(((_6161 * _6076) * saturate((1.0f - _6117) - _6148)) + _6148);
    _6172 = half(((_6161 * _6077) * saturate((1.0f - _6118) - _6149)) + _6149);
    _6173 = half(((_6161 * _6078) * saturate((1.0f - _6119) - _6150)) + _6150);
    _6174 = (_4233 == 65);
    if (_6174) {
      _6182 = _exposure2.x;
      _6183 = max(1e-06f, _6182);
      _6191 = (exp2(log2(saturate(dot(float3(_4216, _4217, _4218), float3(_1708, _1709, _1710)))) * 16.0f) * 50.265484f) / (((_6183 * _6183) * 1e+06f) + 1.0f);
      _6208 = (((((float(_6171) * _5990) * _6191) - _5990) * _1666) + _5990);
      _6209 = (((((float(_6172) * _5991) * _6191) - _5991) * _1666) + _5991);
      _6210 = (((((float(_6173) * _5992) * _6191) - _5992) * _1666) + _5992);
    } else {
      _6208 = _5990;
      _6209 = _5991;
      _6210 = _5992;
    }
    _6212 = _renderParams2.x;
    if (and(_4306, (_6212 == 0.0f))) {
      _6226 = true;
      _6227 = (half)(exp2((half)((half)(log2(_6171)) * 0.5h)));
      _6228 = (half)(exp2((half)((half)(log2(_6172)) * 0.5h)));
      _6229 = (half)(exp2((half)((half)(log2(_6173)) * 0.5h)));
    } else {
      _6226 = false;
      _6227 = _6171;
      _6228 = _6172;
      _6229 = _6173;
    }
    _6230 = float(_6227);
    _6231 = float(_6228);
    _6232 = float(_6229);
    _6236 = (min(65535.0f, _5737) + _3814) + (_6230 * _6208);
    _6237 = (min(65535.0f, _5738) + _3815) + (_6231 * _6209);
    _6238 = (min(65535.0f, _5739) + _3816) + (_6232 * _6210);
    _6267 = exp2((saturate(_1102) * 20.0f) + -8.0f) + -0.00390625f;
    _6268 = _6267 * select((_1099 < 0.04045f), (_1099 * 0.07739938f), exp2(log2((_1099 + 0.055f) * 0.94786733f) * 2.4f));
    _6269 = _6267 * select((_1100 < 0.04045f), (_1100 * 0.07739938f), exp2(log2((_1100 + 0.055f) * 0.94786733f) * 2.4f));
    _6270 = _6267 * select((_1101 < 0.04045f), (_1101 * 0.07739938f), exp2(log2((_1101 + 0.055f) * 0.94786733f) * 2.4f));
    _6283 = ((_6268 * 0.61312f) + (_6269 * 0.33951f)) + (_6270 * 0.04737f);
    _6284 = ((_6268 * 0.0702f) + (_6269 * 0.91636f)) + (_6270 * 0.01345f);
    _6285 = ((_6268 * 0.02062f) + (_6269 * 0.10958f)) + (_6270 * 0.8698f);
    if (_1031) {
      _6291 = (_6283 + _6236);
      _6292 = (_6284 + _6237);
      _6293 = (_6285 + _6238);
    } else {
      _6291 = _6236;
      _6292 = _6237;
      _6293 = _6238;
    }
    _6303 = (_6291 * select(_6226, _6230, 1.0f)) + (_6075 * _6042);
    _6304 = (_6292 * select(_6226, _6231, 1.0f)) + (_6075 * _6043);
    _6305 = (_6293 * select(_6226, _6232, 1.0f)) + (_6075 * _6044);
    if (!or(or(or(_129, _131), _133), _135)) {
      _6307 = QuadReadLaneAt(_6303, 0);
      _6308 = QuadReadLaneAt(_6304, 0);
      _6309 = QuadReadLaneAt(_6305, 0);
      _6310 = QuadReadLaneAt(_6303, 1);
      _6311 = QuadReadLaneAt(_6304, 1);
      _6312 = QuadReadLaneAt(_6305, 1);
      _6316 = QuadReadLaneAt(_6303, 2);
      _6317 = QuadReadLaneAt(_6304, 2);
      _6318 = QuadReadLaneAt(_6305, 2);
      _6322 = QuadReadLaneAt(_6303, 3);
      _6323 = QuadReadLaneAt(_6304, 3);
      _6324 = QuadReadLaneAt(_6305, 3);
      _6332 = ((((_6310 + _6307) + _6316) + _6322) * 0.25f);
      _6333 = ((((_6311 + _6308) + _6317) + _6323) * 0.25f);
      _6334 = ((((_6312 + _6309) + _6318) + _6324) * 0.25f);
    } else {
      _6332 = _6303;
      _6333 = _6304;
      _6334 = _6305;
    }
    [branch]
    if ((((int)(_99) | (int)(_101)) & 1) == 0) {
      _6339 = dot(float3(_6332, _6333, _6334), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_99) >> 1), ((int)(_101) >> 1))] = float4(min(60000.0f, _6332), min(60000.0f, _6333), min(60000.0f, _6334), min(60000.0f, select((_2302 != 0), (-0.0f - _6339), _6339)));
    }
    if (_5769) {
      _6360 = and((_6073 == 0.0h), and(and((_6227 < 0.010002136h), (_6228 < 0.010002136h)), (_6229 < 0.010002136h)));
    } else {
      _6360 = false;
    }
    _6361 = (_4233 == 96);
    if (or(or(_5769, or(_6361, _4306)), and((_121 <= 10.0f), _4335))) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_99, _101)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _6042)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _6043)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _6044)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3272)))))));
      _6386 = _enableSpecularBlur;
      bool __defer_6367_6391 = false;
      if (or(_4306, (_6386 != 0))) {
        if (!_6174) {
          __defer_6367_6391 = true;
        } else {
          _6400 = _6291;
          _6401 = _6292;
          _6402 = _6293;
        }
      } else {
        if (_6361) {
          __defer_6367_6391 = true;
        } else {
          _6400 = _6291;
          _6401 = _6292;
          _6402 = _6293;
        }
      }
      if (__defer_6367_6391) {
        _6400 = (_6291 + _6042);
        _6401 = (_6292 + _6043);
        _6402 = (_6293 + _6044);
      }
    } else {
      _6400 = (_6291 + _6042);
      _6401 = (_6292 + _6043);
      _6402 = (_6293 + _6044);
    }
    if (and(_1031, ((uint)((int)(_4233) + (int)(-51)) > (uint)16))) {
      _6407 = dot(float3(_6283, _6284, _6285), float3(0.212671f, 0.71516f, 0.072169f));
      _6411 = max((max(_6407, 1.0f) / max(_6407, 0.1f)), 0.0f);
      _6422 = ((_6400 - _6283) + (_6411 * _6283));
      _6423 = ((_6401 - _6284) + (_6411 * _6284));
      _6424 = ((_6402 - _6285) + (_6411 * _6285));
    } else {
      _6422 = _6400;
      _6423 = _6401;
      _6424 = _6402;
    }
    _6425 = min(60000.0f, _6422);
    _6426 = min(60000.0f, _6423);
    _6427 = min(60000.0f, _6424);
    if (!_126) {
      [branch]
      if (_6360) {
        _6432 = __3__38__0__1__g_sceneColorUAV[int2(_99, _101)].x;
        _6433 = __3__38__0__1__g_sceneColorUAV[int2(_99, _101)].y;
        _6434 = __3__38__0__1__g_sceneColorUAV[int2(_99, _101)].z;
        _6439 = (_6432 + _6425);
        _6440 = (_6433 + _6426);
        _6441 = (_6434 + _6427);
      } else {
        _6439 = _6425;
        _6440 = _6426;
        _6441 = _6427;
      }
      _6443 = _renderParams.y;
      if (!(_6443 == 0.0f)) {
        _6447 = _exposure3.w;
        _6450 = dot(float3(_6439, _6440, _6441), float3(0.212671f, 0.71516f, 0.072169f));
        _6451 = min((max(0.01f, _6447) * 4096.0f), _6450);
        _6455 = max(1e-09f, _6450);
        _6460 = ((_6451 * _6439) / _6455);
        _6461 = ((_6451 * _6440) / _6455);
        _6462 = ((_6451 * _6441) / _6455);
      } else {
        _6460 = _6439;
        _6461 = _6440;
        _6462 = _6441;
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
      if (FOLIAGE_AO_STRENGTH > 0.0f && ((uint)(_117 - 12) < 7u)) {
        half4 _rndx_shadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_99, _101, 0));
        float _rndx_directRatio = saturate(dot(float3(_rndx_shadow.xyz), float3(0.333f, 0.333f, 0.333f)));
        float _rndx_ao = lerp(1.0f, saturate(_1643), _rndx_directRatio * FOLIAGE_AO_STRENGTH);
        _6460 *= _rndx_ao;
        _6461 *= _rndx_ao;
        _6462 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_99, _101)] = float4(_6460, _6461, _6462, 1.0f);
    }
  }
}
