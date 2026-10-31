// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Imports the shared options and helpers used by this shader's RenoDX patches. This dependency-only prefix adds no native executable statement; removing it restores the native shader body byte-for-byte.
#include "../shared.h"
#include "foliage_common.hlsli"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

Texture2D<float4> __3__36__0__0__g_puddleMask : register(t136, space36);

Texture2D<float4> __3__36__0__0__g_climateSandTex : register(t137, space36);

Texture2D<uint16_t> __3__36__0__0__g_sceneDecalMask : register(t138, space36);

Texture2D<float2> __3__36__0__0__g_texNetDensity : register(t40, space36);

Texture3D<float> __3__36__0__0__g_texCloudVolumeShadow : register(t209, space36);

Texture3D<float2> __3__36__0__0__g_hairDualScatteringLUT : register(t228, space36);

Texture2D<float4> __3__36__0__0__g_blueNoise : register(t144, space36);

Texture2D<float4> __3__36__0__0__g_character : register(t60, space36);

Texture2D<float4> __3__36__0__0__g_specularResult : register(t153, space36);

Texture2D<float2> __3__36__0__0__g_iblBrdfLookup : register(t155, space36);

Texture2D<float2> __3__36__0__0__g_hairBrdfLookup : register(t156, space36);

Texture2D<uint2> __3__36__0__0__g_stencilPrev : register(t70, space36);

Texture2D<half4> __3__36__0__0__g_diffuseResult : register(t196, space36);

Texture2D<half4> __3__36__0__0__g_diffuseResultPrev : register(t71, space36);

Texture2D<half4> __3__36__0__0__g_specularResultPrev : register(t72, space36);

Texture2D<half2> __3__36__0__0__g_sceneAO : register(t73, space36);

Texture2D<float> __3__36__0__0__g_specularSampleCountPrev : register(t74, space36);

Texture2D<uint4> __3__36__0__0__g_baseColor : register(t23, space36);

Texture2D<float4> __3__36__0__0__g_normal : register(t24, space36);

Texture2D<float2> __3__36__0__0__g_velocity : register(t25, space36);

Texture2D<uint> __3__36__0__0__g_sceneNormal : register(t26, space36);

Texture2D<uint> __3__36__0__0__g_sceneNormalPrev : register(t76, space36);

Texture2D<uint2> __3__36__0__0__g_normalDepthHalf : register(t63, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t61, space36);

Texture2D<uint> __3__36__0__0__g_depthOpaque : register(t79, space36);

Texture2D<uint> __3__36__0__0__g_depthOpaquePrev : register(t80, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t64, space36);

Texture2D<float4> __3__36__0__0__g_manyLightsMoments : register(t81, space36);

Texture2D<float> __3__36__0__0__g_specularRayHitDistance : register(t82, space36);

Texture2D<uint> __3__36__0__0__g_tiledManyLightsMasks : register(t19, space36);

ByteAddressBuffer __3__37__0__0__g_structureCounterBuffer : register(t27, space37);

Texture2D<half4> __3__36__0__0__g_sceneShadowColor : register(t66, space36);

RWTexture2D<float4> __3__38__0__1__g_diffuseHalfPrevUAV : register(u44, space38);

RWTexture2D<float4> __3__38__0__1__g_sceneColorUAV : register(u10, space38);

RWTexture2D<half4> __3__38__0__1__g_sceneSpecularUAV : register(u11, space38);

RWTexture2D<half4> __3__38__0__1__g_diffuseResultUAV : register(u12, space38);

RWTexture2D<half4> __3__38__0__1__g_specularResultUAV : register(u13, space38);

RWTexture2D<float> __3__38__0__1__g_specularSampleCountUAV : register(u14, space38);

RWTexture2D<half4> __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV : register(u19, space38);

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
  uint _sceneVisibilityLayerMask;
  float _sceneConstantDummy;
};

cbuffer __3__35__0__0__ExposureConstantBuffer : register(b29, space35) {
  float4 _exposure0 : packoffset(c000.x);
  float4 _exposure1 : packoffset(c001.x);
  float4 _exposure2 : packoffset(c002.x);
  float4 _exposure3 : packoffset(c003.x);
  float4 _exposure4 : packoffset(c004.x);
};

cbuffer __3__35__0__0__WeatherConstantBuffer : register(b43, space35) {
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

cbuffer __3__35__0__0__AtmosphereConstantBuffer : register(b47, space35) {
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

cbuffer __3__35__0__0__PrecomputedAmbientConstantBuffer : register(b48, space35) {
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

cbuffer __3__35__0__0__TileConstantBuffer : register(b28, space35) {
  struct {
    uint4 g_tileIndex[4096];
  } __3__35__0__0__TileConstantBuffer_view : packoffset(c000.x);

  // Raw views preserve dynamic cbufferLoadLegacy.f32/i32 access.
  float4 __3__35__0__0__TileConstantBuffer_raw[4096] : packoffset(c0);
  uint4 __3__35__0__0__TileConstantBuffer_raw_uint[4096] : packoffset(c0);
};

cbuffer __3__35__0__0__EnvironmentLightingHistoryConstantBuffer : register(b44, space35) {
  float4 _environmentLightingHistory[4] : packoffset(c000.x);
};

cbuffer __3__35__0__0__MaterialParameterPresetTableConstantBuffer : register(b35, space35) {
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
  int _89;
  int _93;
  uint _99;
  uint _101;
  float _102;
  float _103;
  float _104;
  float _105;
  float _109;
  float _110;
  float _112;
  uint2 _115;
  int _117;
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
  float _1097;
  float _1098;
  float _1099;
  float _1100;
  float _1134;
  float _1135;
  float _1136;
  float _1137;
  int _1143;
  half _1144;
  float _1145;
  float _1146;
  float _1147;
  float _1148;
  float _1176;
  half _1177;
  float _1186;
  float _1205;
  float _1206;
  float _1213;
  float _1214;
  float _1215;
  float _1216;
  half _1217;
  float _1219;
  float _1220;
  float _1221;
  float _1222;
  half _1223;
  half _1235;
  float _1257;
  float _1576;
  float _1590;
  half _1591;
  float _1592;
  float _1593;
  float _1594;
  int _1595;
  float _1596;
  float _1597;
  float _1598;
  bool _1651;
  bool _1654;
  bool _1655;
  float _1673;
  float _1684;
  float _1685;
  half _1695;
  half _1696;
  float _1697;
  half _1698;
  half _1699;
  half _1700;
  float _1701;
  float _1713;
  bool _1736;
  float _1745;
  float _1786;
  float _1787;
  float _1875;
  float _1953;
  float _2132;
  float _2133;
  float _2134;
  float _2135;
  int _2136;
  float _2299;
  int _2300;
  float _2357;
  float _2369;
  float _2401;
  float _2488;
  float _2489;
  float _2490;
  float _2491;
  float _2493;
  float _2494;
  float _2495;
  float _2496;
  float _2500;
  float _2501;
  float _2502;
  float _2503;
  float _2504;
  float _2529;
  float _2554;
  bool _2566;
  half _2609;
  int _2610;
  float _2611;
  float _2612;
  float _2613;
  float _2631;
  float _2735;
  float _2754;
  float _2758;
  float _2782;
  float _2888;
  bool _2889;
  float _2890;
  float _2907;
  float _2916;
  float _2933;
  float _3047;
  int _3048;
  int _3049;
  float _3050;
  float _3051;
  float _3052;
  float _3053;
  float _3198;
  float _3199;
  float _3200;
  float _3201;
  float _3272;
  float _3285;
  float _3286;
  float _3287;
  float _3341;
  float _3342;
  float _3406;
  float _3407;
  float _3408;
  float _3477;
  float _3478;
  float _3479;
  float _3494;
  float _3495;
  float _3496;
  float _3497;
  float _3498;
  bool _3560;
  bool _3561;
  float _3599;
  float _3600;
  float _3601;
  float _3602;
  float _3668;
  float _3671;
  float _3672;
  float _3673;
  float _3674;
  float _3709;
  float _3710;
  float _3711;
  float _3726;
  float _3727;
  float _3728;
  float _3729;
  float _3758;
  float _3759;
  float _3760;
  float _3761;
  float _3762;
  half _3769;
  half _3770;
  half _3771;
  half _3772;
  half _3773;
  float _3774;
  float _3780;
  half _3781;
  half _3782;
  half _3783;
  half _3784;
  half _3785;
  float _3786;
  float _3787;
  float _3788;
  float _3789;
  float _3790;
  float _3791;
  half _3832;
  half _3833;
  half _3834;
  float _3849;
  float _3850;
  float _3851;
  float _3875;
  float _3909;
  float _3933;
  float _3998;
  float _4096;
  float _4097;
  float _4098;
  bool _4158;
  bool _4178;
  bool _4180;
  bool _4181;
  float _4204;
  int _4205;
  float _4206;
  float _4207;
  float _4208;
  float _4209;
  float _4255;
  float _4292;
  float _4299;
  float _4300;
  float _4301;
  bool _4325;
  bool _4328;
  bool _4329;
  float _4346;
  float _4347;
  float _4348;
  float _4389;
  float _4531;
  float _4697;
  float _4698;
  float _4699;
  float _4700;
  float _4701;
  float _4702;
  float _4703;
  float _4704;
  float _4705;
  float _4877;
  float _4878;
  float _4879;
  float _4880;
  float _4881;
  float _4882;
  float _4883;
  float _4884;
  float _4885;
  float _4975;
  float _4976;
  float _4977;
  float _5016;
  float _5017;
  float _5018;
  float _5021;
  float _5022;
  float _5023;
  float _5049;
  float _5050;
  float _5051;
  float _5052;
  float _5053;
  float _5054;
  float _5120;
  float _5121;
  float _5122;
  float _5123;
  float _5124;
  float _5125;
  float _5126;
  float _5127;
  float _5159;
  float _5160;
  float _5161;
  float _5162;
  float _5163;
  float _5164;
  float _5165;
  float _5166;
  float _5167;
  float _5168;
  float _5169;
  float _5181;
  float _5182;
  float _5183;
  float _5195;
  float _5196;
  float _5197;
  float _5500;
  float _5516;
  float _5517;
  float _5518;
  float _5519;
  float _5520;
  float _5521;
  float _5522;
  float _5523;
  float _5524;
  float _5535;
  float _5536;
  float _5537;
  float _5549;
  float _5550;
  float _5551;
  float _5552;
  float _5553;
  float _5554;
  float _5555;
  float _5556;
  float _5557;
  float _5558;
  float _5559;
  float _5560;
  float _5562;
  float _5563;
  float _5564;
  float _5565;
  float _5566;
  float _5567;
  float _5568;
  float _5569;
  float _5570;
  float _5571;
  float _5572;
  float _5573;
  float _5587;
  float _5588;
  float _5703;
  float _5704;
  float _5705;
  float _5706;
  float _5707;
  float _5708;
  float _5709;
  float _5710;
  float _5711;
  float _5755;
  float _5778;
  float _5836;
  float _5871;
  float _5872;
  float _5967;
  float _5968;
  float _5969;
  bool _5985;
  half _5986;
  half _5987;
  half _5988;
  float _6050;
  float _6051;
  float _6052;
  float _6091;
  float _6092;
  float _6093;
  bool _6119;
  float _6149;
  float _6150;
  float _6151;
  float _6171;
  float _6172;
  float _6173;
  float _6188;
  float _6189;
  float _6190;
  float _6209;
  float _6210;
  float _6211;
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
  int _496;
  int _497;
  int4 _530;
  int _535;
  int _539;
  int _543;
  int _547;
  float _557;
  float _558;
  float _559;
  float _560;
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
  float4 _1091;
  uint _1119;
  int _1121;
  float4 _1128;
  bool _1150;
  bool _1151;
  bool _1152;
  float _1158;
  float _1161;
  float _1189;
  float _1190;
  float _1192;
  float _1193;
  float _1194;
  float _1208;
  float _1236;
  float _1237;
  float _1238;
  float _1239;
  float _1240;
  float _1241;
  float _1242;
  float _1258;
  float _1262;
  float _1263;
  float _1264;
  float _1265;
  float _1269;
  float _1277;
  float _1281;
  float _1284;
  float _1285;
  float _1286;
  float _1287;
  float _1291;
  float _1292;
  float _1303;
  float _1308;
  float _1309;
  float _1313;
  float _1314;
  float _1318;
  float _1330;
  float _1334;
  float _1356;
  float _1366;
  float _1367;
  float _1368;
  float _1377;
  float2 _1386;
  float2 _1389;
  float2 _1392;
  float _1397;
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
  float _1424;
  float _1425;
  float _1426;
  float _1427;
  float _1428;
  float _1429;
  float _1437;
  float _1438;
  float _1439;
  float _1440;
  float _1442;
  float _1443;
  float _1444;
  float _1445;
  float _1446;
  float _1447;
  float _1448;
  float _1449;
  float _1459;
  float _1482;
  float _1486;
  float _1490;
  float _1508;
  float _1515;
  float _1516;
  float _1517;
  float _1526;
  float _1533;
  float _1540;
  float _1568;
  float _1569;
  float _1570;
  float _1571;
  float _1605;
  float _1606;
  float _1607;
  half2 _1609;
  half2 _1616;
  half2 _1625;
  half2 _1634;
  float _1641;
  bool _1648;
  bool _1660;
  bool _1661;
  float _1663;
  bool _1666;
  bool _1668;
  uint _1675;
  half _1686;
  bool _1690;
  int _1702;
  bool _1703;
  bool _1704;
  bool _1705;
  float _1706;
  float _1707;
  float _1708;
  float _1709;
  float _1714;
  int _1715;
  bool _1716;
  float _1773;
  float2 _1780;
  float _1789;
  float _1792;
  float _1793;
  float _1801;
  float _1807;
  float _1808;
  int _1811;
  int _1812;
  float _1813;
  float _1814;
  float _1819;
  float _1820;
  int4 _1822;
  int _1845;
  float _1883;
  float _1884;
  float _1885;
  float _1886;
  float _1890;
  float _1907;
  float _1908;
  float _1911;
  bool _1926;
  float _1928;
  float _1930;
  bool _1934;
  float _1959;
  float _1964;
  float _1965;
  float _1966;
  float _1967;
  float _1968;
  float _1969;
  float _1970;
  float _1971;
  float _1973;
  float _1986;
  float _1987;
  float _1988;
  float _1989;
  int _1991;
  int _1992;
  int _1993;
  int _1994;
  bool _2016;
  int _2018;
  bool _2020;
  int _2022;
  bool _2024;
  int _2026;
  bool _2028;
  bool _2041;
  bool _2043;
  bool _2052;
  bool _2074;
  int4 _2138;
  float _2157;
  float _2158;
  float _2159;
  float _2161;
  float _2166;
  float _2181;
  float _2182;
  float _2183;
  float _2185;
  float _2190;
  float _2205;
  float _2206;
  float _2207;
  float _2209;
  float _2214;
  float _2229;
  float _2230;
  float _2231;
  float _2233;
  float _2238;
  float _2241;
  float _2258;
  float _2259;
  float _2260;
  float _2261;
  float _2266;
  float _2268;
  float _2270;
  float _2272;
  float _2274;
  float _2275;
  float _2276;
  float _2277;
  int _2280;
  int _2281;
  int _2289;
  int _2291;
  float _2310;
  uint _2311;
  half4 _2313;
  uint _2318;
  half4 _2319;
  half4 _2324;
  half4 _2329;
  float _2334;
  float _2343;
  float _2348;
  float _2361;
  float _2364;
  bool _2365;
  bool _2370;
  float _2371;
  float4 _2374;
  float _2379;
  float _2381;
  float _2383;
  float _2384;
  float _2385;
  float _2386;
  float _2443;
  float _2460;
  float _2461;
  float _2462;
  float _2467;
  float _2483;
  float _2511;
  float _2512;
  float _2513;
  float _2520;
  float _2521;
  float _2522;
  float _2530;
  float _2536;
  float _2546;
  float _2547;
  float _2548;
  float _2549;
  bool _2558;
  bool _2568;
  half _2571;
  uint _2594;
  int _2596;
  float4 _2603;
  float _2614;
  float _2615;
  float _2619;
  float _2622;
  float _2635;
  float _2653;
  float _2657;
  float _2661;
  float _2663;
  float _2671;
  float _2672;
  float _2673;
  float _2674;
  float _2675;
  float _2676;
  float _2677;
  int _2686;
  bool _2689;
  float _2691;
  float _2692;
  float _2693;
  float _2694;
  float _2695;
  float _2700;
  float _2726;
  float _2737;
  float _2743;
  float _2764;
  float _2768;
  float _2783;
  float _2784;
  float _2797;
  float _2798;
  float _2799;
  float _2800;
  float _2817;
  float _2818;
  float _2819;
  float _2820;
  float _2840;
  float _2856;
  float _2858;
  float _2874;
  float _2891;
  float _2892;
  bool _2894;
  float _2912;
  float _2934;
  bool _2936;
  float _2947;
  float _2948;
  int _2951;
  int _2952;
  float _2953;
  float _2954;
  float _2955;
  float _2956;
  float _2957;
  float _2958;
  float _2959;
  float _2960;
  float _2961;
  float _2962;
  int4 _2984;
  int _2991;
  float _3020;
  float _3021;
  float _3022;
  float _3023;
  uint _3054;
  half4 _3056;
  uint _3069;
  half4 _3070;
  half4 _3087;
  half4 _3104;
  float _3133;
  float _3135;
  float _3137;
  float _3139;
  float _3140;
  float _3149;
  float _3156;
  float _3157;
  float _3159;
  float _3166;
  float _3209;
  float _3210;
  float _3211;
  float _3212;
  float _3225;
  float _3235;
  float _3236;
  float _3237;
  float _3247;
  float _3252;
  bool _3253;
  int _3255;
  bool _3275;
  float _3276;
  float _3277;
  float _3278;
  float _3279;
  float _3289;
  float _3290;
  float _3291;
  bool _3293;
  float _3294;
  float _3295;
  float _3296;
  float2 _3311;
  float2 _3317;
  float _3324;
  float _3325;
  float _3327;
  float _3335;
  float _3337;
  float _3344;
  float _3347;
  float _3348;
  float _3350;
  float _3358;
  float _3359;
  float _3360;
  float4 _3365;
  float _3369;
  float _3370;
  float _3371;
  float _3373;
  float _3377;
  float _3378;
  float _3379;
  float _3381;
  float2 _3394;
  float _3401;
  float _3414;
  float2 _3419;
  float2 _3424;
  float _3428;
  float _3430;
  float _3447;
  float _3451;
  float _3452;
  float _3453;
  float _3460;
  float2 _3484;
  float _3501;
  float _3508;
  float _3509;
  float _3510;
  float _3531;
  float4 _3541;
  bool _3571;
  float4 _3593;
  float _3609;
  float _3612;
  float _3625;
  float _3626;
  float _3627;
  float _3632;
  float _3637;
  float _3648;
  float _3666;
  float _3678;
  bool _3679;
  float _3682;
  float _3730;
  float _3731;
  float _3732;
  float _3737;
  float _3740;
  float _3747;
  float _3748;
  half4 _3793;
  float _3798;
  float _3799;
  float _3800;
  uint _3804;
  float _3820;
  float _3821;
  float _3822;
  float _3824;
  bool _3837;
  float _3940;
  float _3941;
  float _3942;
  float _3943;
  float _3949;
  float _3954;
  float _3960;
  float _3968;
  float _3975;
  float2 _4003;
  float _4025;
  float _4043;
  float _4044;
  float _4045;
  float _4061;
  float _4069;
  float _4081;
  float _4084;
  float _4090;
  float _4118;
  float _4120;
  float _4127;
  float _4128;
  float _4129;
  float _4130;
  float _4150;
  float _4151;
  float _4152;
  float _4160;
  float _4161;
  bool _4164;
  bool _4167;
  bool _4175;
  float _4188;
  float _4189;
  float _4190;
  uint16_t _4192;
  bool _4212;
  float _4216;
  float _4217;
  float _4218;
  float _4219;
  float _4230;
  float _4235;
  float _4236;
  float _4237;
  float _4239;
  float _4240;
  float _4241;
  float _4242;
  bool _4245;
  float _4247;
  bool _4248;
  float _4261;
  float _4271;
  float _4272;
  float _4273;
  float _4274;
  int _4275;
  bool _4276;
  bool _4279;
  float _4293;
  float _4302;
  float _4303;
  bool _4305;
  float _4307;
  float _4308;
  float _4309;
  bool _4311;
  float _4334;
  float _4349;
  float _4350;
  float _4351;
  float _4352;
  float _4353;
  float _4354;
  float _4355;
  float _4357;
  float _4358;
  float _4359;
  float _4360;
  float _4361;
  float _4362;
  float _4364;
  float _4366;
  float _4367;
  float _4369;
  bool _4370;
  bool _4371;
  bool _4372;
  float _4374;
  float _4403;
  float _4407;
  float4 _4412;
  float _4419;
  float _4420;
  float _4421;
  float _4422;
  float _4433;
  float _4434;
  float _4440;
  float _4444;
  float _4445;
  float _4446;
  float _4450;
  float _4451;
  float _4452;
  float _4459;
  float _4463;
  float _4472;
  float _4481;
  float _4484;
  float _4485;
  float _4486;
  float _4487;
  float _4488;
  float _4492;
  float _4493;
  float _4494;
  float _4495;
  float _4497;
  float _4503;
  float _4509;
  float _4510;
  float _4516;
  float _4519;
  float _4535;
  float _4544;
  float _4549;
  float _4555;
  float _4556;
  float _4560;
  float _4561;
  float _4566;
  float _4578;
  float _4582;
  float _4592;
  float _4593;
  float _4597;
  float _4599;
  float _4600;
  float _4616;
  float _4623;
  float _4633;
  float _4644;
  float _4649;
  float _4668;
  float _4670;
  float _4672;
  float _4674;
  float _4681;
  float _4682;
  float _4683;
  float _4693;
  float _4694;
  float _4695;
  bool _4707;
  bool _4708;
  bool _4709;
  float _4724;
  float _4730;
  float _4731;
  float _4732;
  float _4733;
  float _4734;
  float _4735;
  float _4736;
  float _4743;
  float _4756;
  float _4759;
  float _4760;
  float _4762;
  float _4765;
  float _4766;
  float _4767;
  float _4771;
  float _4772;
  float _4773;
  float _4774;
  float _4775;
  float _4776;
  float _4788;
  float _4792;
  float _4796;
  float _4797;
  float _4798;
  float _4799;
  float _4811;
  float _4815;
  float _4831;
  float _4836;
  float _4837;
  float _4847;
  float _4872;
  float _4888;
  float _4889;
  float _4890;
  float _4891;
  float _4894;
  float _4895;
  float _4896;
  float _4901;
  float _4902;
  float _4929;
  float _4932;
  float _4933;
  float _4935;
  float _4938;
  float _4939;
  float _4943;
  float _4944;
  float _4945;
  float _4947;
  float _4948;
  float _4960;
  float _4964;
  float _4985;
  float _4997;
  float _5001;
  float _5008;
  float _5026;
  float _5035;
  float _5057;
  float _5061;
  float _5062;
  float _5063;
  float _5064;
  float _5065;
  float _5066;
  float _5068;
  float _5069;
  float _5070;
  float _5071;
  float _5072;
  float _5073;
  float _5074;
  float _5076;
  float _5078;
  float _5080;
  float _5091;
  float _5094;
  float _5149;
  float _5150;
  float _5151;
  float _5173;
  float _5187;
  float _5199;
  float _5203;
  float _5204;
  float _5206;
  float _5211;
  float _5219;
  float _5225;
  float _5227;
  float _5232;
  float _5247;
  float _5257;
  float _5260;
  float _5267;
  float _5268;
  float _5269;
  float _5275;
  float2 _5284;
  float2 _5287;
  float2 _5290;
  float _5299;
  float _5300;
  float _5301;
  float _5302;
  float _5303;
  float _5304;
  float _5305;
  float _5306;
  float _5307;
  float _5308;
  float _5309;
  float _5310;
  float _5311;
  float _5312;
  float _5313;
  float _5314;
  float _5315;
  float _5316;
  float _5326;
  float _5327;
  float _5328;
  float _5329;
  float _5330;
  float _5331;
  float _5339;
  float _5340;
  float _5341;
  float _5342;
  float _5344;
  float _5345;
  float _5346;
  float _5347;
  float _5348;
  float _5349;
  float _5353;
  float _5354;
  float _5364;
  float _5387;
  float _5391;
  float _5395;
  float _5413;
  float _5420;
  float _5421;
  float _5422;
  float _5426;
  float _5433;
  float _5440;
  float _5448;
  float _5469;
  float _5501;
  float _5511;
  float _5538;
  float _5539;
  float _5540;
  float _5542;
  float _5544;
  float _5546;
  float _5581;
  float _5583;
  float _5590;
  float _5593;
  float _5594;
  float _5596;
  float4 _5604;
  float _5608;
  float _5609;
  float _5610;
  float _5612;
  float _5616;
  float _5617;
  float _5618;
  float _5620;
  float _5621;
  float _5622;
  float _5623;
  float _5635;
  float _5636;
  float _5639;
  float _5640;
  float _5654;
  float _5656;
  float _5658;
  float _5659;
  float _5661;
  float _5677;
  float _5684;
  float _5689;
  float _5718;
  float _5719;
  float _5720;
  uint _5723;
  bool _5738;
  float _5790;
  float _5803;
  float _5807;
  float _5808;
  float _5809;
  float _5812;
  half _5826;
  float _5827;
  float _5828;
  float _5829;
  float _5837;
  float _5843;
  float _5850;
  float _5851;
  float _5852;
  float _5853;
  float _5854;
  float _5855;
  float2 _5867;
  float _5876;
  float _5877;
  float _5878;
  float _5880;
  float _5887;
  float _5888;
  float _5889;
  float _5906;
  float _5907;
  float _5908;
  float _5909;
  float _5920;
  half _5930;
  half _5931;
  half _5932;
  float _5942;
  float _5950;
  float _5989;
  float _5990;
  float _5991;
  float _5995;
  float _5996;
  float _5997;
  float _6026;
  float _6027;
  float _6028;
  float _6029;
  float _6042;
  float _6043;
  float _6044;
  float _6062;
  float _6063;
  float _6064;
  float _6066;
  float _6067;
  float _6068;
  float _6069;
  float _6070;
  float _6071;
  float _6075;
  float _6076;
  float _6077;
  float _6081;
  float _6082;
  float _6083;
  float _6098;
  float _6156;
  float _6160;
  float _6174;
  float _6175;
  float _6176;
  float _6181;
  float _6182;
  float _6183;
  float _6199;
  float _6200;
  float _6204;
  int _56[4];
  _70 = (int)(SV_GroupID.x) & 15;
  _71 = (uint)((uint)(_70)) >> 2;
  _79 = asint(__3__35__0__0__TileConstantBuffer_raw_uint[((int)((uint)(SV_GroupID.x) >> 7))]);
  _56[0] = _79.x;
  _56[1] = _79.y;
  _56[2] = _79.z;
  _56[3] = _79.w;
  _89 = _56[(((uint)(SV_GroupID.x) >> 5) & 3)];
  _93 = select((((int)(SV_GroupID.x) & 16) == 0), _89, ((uint)((uint)(_89)) >> 16));
  _99 = (uint)((uint)((uint)((int)((int)(_70) - (int)((int)(_71) << 2)) << 3)) + (uint)(SV_GroupThreadID.x)) + (uint)((uint)(((int)((uint)((uint)(_93)) << 5)) & 8160));
  _101 = (uint)((uint)((uint)((int)(_71) << 3)) + (uint)(SV_GroupThreadID.y)) + (uint)((uint)(((uint)((uint)(_93)) >> 3) & 8160));
  _102 = (float)((uint)((uint)(_99)));
  _103 = (float)((uint)((uint)(_101)));
  _104 = _102 + 0.5f;
  _105 = _103 + 0.5f;
  _109 = _104 * _bufferSizeAndInvSize.z;
  _110 = _105 * _bufferSizeAndInvSize.w;
  _112 = __3__36__0__0__g_depth.Load(int3(_99, _101, 0));  // [sem: _3__36__0__0__g_depth_load]
  _115 = __3__36__0__0__g_stencil.Load(int3(_99, _101, 0));  // [sem: _3__36__0__0__g_stencil_load]
  _117 = _115.x & 127;  // [sem: _3__36__0__0__g_stencil_load_derived]
  _120 = max(1e-07f, _112.x);  // [sem: _3__36__0__0__g_depth_load_derived]
  _121 = _nearFarProj.x / _120;
  _126 = ((_112.x < 1e-07f) || (_112.x == 1.0f)) || (_117 == 10);
  _127 = (float)((bool)(_126));
  _128 = QuadReadLaneAt(_127, 0);
  _129 = !(_128 == 0.0f);
  _130 = QuadReadLaneAt(_127, 1);
  _131 = !(_130 == 0.0f);
  _132 = QuadReadLaneAt(_127, 2);
  _133 = !(_132 == 0.0f);
  _134 = QuadReadLaneAt(_127, 3);
  _135 = !(_134 == 0.0f);
  if (!(((_129 && _131) && _133) && _135)) {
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
    if ((uint)((int)(_117) + (int)(-65)) < (uint)2) {
      _509 = _172;
      _510 = _204;
      _511 = _205;
      _512 = _206;
      _520 = _509;
      _521 = _510;
      _522 = _511;
      _523 = _512;
      _524 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_99)))) + (uint)(-1))) >> 1);
      _525 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_101)))) + (uint)(-1))) >> 1);
      _526 = _109;
      _527 = _110;
    } else {
      _314 = (_117 == 29);
      _316 = select(((_117 == 24) || _314), 0.0f, _172);
      if (_314) {
        _334 = (uint)((uint)((_bufferSizeAndInvSize.x * ((float)((int)(_101)))) + ((float)((int)(_99))))) + (uint)((uint)((((int)((uint)((uint)((uint)(_frameNumber.x)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_frameNumber.x)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_frameNumber.x)) >> 5) + (int)(-939442524))));
        _342 = (uint)((uint)((((int)((uint)((uint)((uint)(_334)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_334)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_334)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_frameNumber.x));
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
        _496 = (int)(min(max(((((saturate(1.0f - (_121 * 0.015625f)) * 4.0f) * ((((float)((uint)((uint)(((int)((uint)((uint)(_467)) * (uint)(48271))) & 16777215)))) * 1.1920929e-07f) + -1.0f)) + ((float)((int)((int)((uint)((uint)(max((int)(1), (int)(_99)))) + (uint)(-1)))))) * 0.5f), 0.0f), ((_bufferSizeAndInvSize.x * 0.5f) + -2.0f)));
        _497 = (int)(min(max((((float)((int)((int)((uint)((uint)(max((int)(1), (int)(_101)))) + (uint)(-1))))) * 0.5f), 0.0f), ((_bufferSizeAndInvSize.y * 0.5f) + -2.0f)));
        _520 = _316;
        _521 = _283;
        _522 = _284;
        _523 = _285;
        _524 = _496;
        _525 = _497;
        _526 = ((_bufferSizeAndInvSize.z * 2.0f) * (((float)((int)(_496))) + 0.5f));
        _527 = ((_bufferSizeAndInvSize.w * 2.0f) * (((float)((int)(_497))) + 0.5f));
      } else {
        _509 = _316;
        _510 = _283;
        _511 = _284;
        _512 = _285;
        _520 = _509;
        _521 = _510;
        _522 = _511;
        _523 = _512;
        _524 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_99)))) + (uint)(-1))) >> 1);
        _525 = ((int)((int)((uint)((uint)(max((int)(1), (int)(_101)))) + (uint)(-1))) >> 1);
        _526 = _109;
        _527 = _110;
      }
    }
    _530 = __3__36__0__0__g_normalDepthHalf.GatherGreen(__3__40__0__0__g_samplerPoint, float2(_526, _527));  // [sem: _3__36__0__0__g_normalDepthHalf_gather]
    _535 = (uint)((uint)(_530.w)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _539 = (uint)((uint)(_530.z)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _543 = (uint)((uint)(_530.x)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _547 = (uint)((uint)(_530.y)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _557 = _nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_530.w & 16777215)))) * 5.960465e-08f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _558 = _nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_530.z & 16777215)))) * 5.960465e-08f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _559 = _nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_530.x & 16777215)))) * 5.960465e-08f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _560 = _nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_530.y & 16777215)))) * 5.960465e-08f));  // [sem: _3__36__0__0__g_normalDepthHalf_gather_derived]
    _574 = (max(0.0f, (_121 + -1.0f)) * 0.05f) * _temporalReprojectionParams.y;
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
    if ((uint)_117 > (uint)11) {
      if (!((_117 == 40) || (((uint)_117 < (uint)21) || (_117 == 107)))) {
        _638 = false;
        _639 = (_117 == 29);
      } else {
        _638 = true;
        _639 = true;
      }
    } else {
      if (!(_207 == 6)) {
        _638 = false;
        _639 = (_117 == 29);
      } else {
        _638 = true;
        _639 = true;
      }
    }
    _641 = _121 * _121;
    _646 = (_641 * 0.2f) + 1.0f;
    _648 = select(_639, -7.213475f, -72.13475f) * (1.0f / ((select(_639, 0.05f, 0.01f) * _641) + 1.0f));
    _675 = (_207 == 66) || (_117 == 53);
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
    _829 = ((select(((_557 > 1e+06f) || (_583 > _646)), 0.0f, exp2(_648 * _583)) * ((float)((bool)(!(_675 ^ (((_535 & 126) == 66) || (_587 == 53))))))) * _818) * _826;
    _832 = ((select(((_558 > 1e+06f) || (_584 > _646)), 0.0f, exp2(_648 * _584)) * ((float)((bool)(!(_675 ^ (((_539 & 126) == 66) || (_588 == 53))))))) * _819) * _826;
    _835 = ((select(((_559 > 1e+06f) || (_585 > _646)), 0.0f, exp2(_648 * _585)) * ((float)((bool)(!(_675 ^ (((_543 & 126) == 66) || (_589 == 53))))))) * _820) * _826;
    _838 = ((select(((_560 > 1e+06f) || (_586 > _646)), 0.0f, exp2(_648 * _586)) * ((float)((bool)(!(_675 ^ (((_547 & 126) == 66) || (_590 == 53))))))) * _821) * _826;
    if (_804) {
      _869 = abs(((((float)((int)(_99))) * 0.5f) + -0.25f) - ((float)((int)(_524))));
      _870 = abs(((((float)((int)(_101))) * 0.5f) + -0.25f) - ((float)((int)(_525))));
    } else {
      _869 = (((float)((uint)((uint)((uint)((uint)(_99)) - (uint)((uint)((uint)(_524)) << 1)) - (uint)((uint)(_frameNumber.x & 1))))) * 0.5f);
      _870 = (((float)((uint)((uint)((uint)((uint)(_101)) - (uint)((uint)((uint)(_525)) << 1)) - (uint)((uint)(((uint)((uint)(_frameNumber.x)) >> 1) & 1))))) * 0.5f);
    }
    _871 = saturate(_869);  // [sem: _869_sat]
    _872 = saturate(_870);  // [sem: _870_sat]
    _873 = 1.0f - _871;
    _874 = 1.0f - _872;
    _875 = _874 * _873;
    _876 = _874 * _871;
    _877 = _873 * _872;
    _878 = _872 * _871;
    _887 = (_117 != 29) && ((_838 == 0.0f) && ((_835 == 0.0f) && ((_829 == 0.0f) && (_832 == 0.0f))));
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
    _921 = (float)((bool)(((((_590 == 40) || ((_590 == 6) || ((_590 == 107) || ((uint)((int)(_590) + (int)(-12)) < (uint)9)))) || (((_589 == 40) || ((_589 == 6) || ((_589 == 107) || ((uint)((int)(_589) + (int)(-12)) < (uint)9)))) || (((_587 == 40) || ((_587 == 6) || ((_587 == 107) || ((uint)((int)(_587) + (int)(-12)) < (uint)9)))) || ((_588 == 40) || ((_588 == 6) || ((_588 == 107) || ((uint)((int)(_588) + (int)(-12)) < (uint)9))))))) || _638) && (_908 < 0.0001f)));
    _930 = ((_875 - _914) * _921) + _914;
    _931 = ((_876 - _915) * _921) + _915;
    _932 = ((_877 - _916) * _921) + _916;
    _933 = ((_878 - _917) * _921) + _917;
    half4 _935 = __3__36__0__0__g_diffuseResult.Load(int3(_524, _525, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _945 = (uint)((uint)(_524)) + (uint)(1);
    half4 _946 = __3__36__0__0__g_diffuseResult.Load(int3(_945, _525, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _959 = (uint)((uint)(_525)) + (uint)(1);
    half4 _960 = __3__36__0__0__g_diffuseResult.Load(int3(_524, _959, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    half4 _973 = __3__36__0__0__g_diffuseResult.Load(int3(_945, _959, 0));  // [sem: _3__36__0__0__g_diffuseResult_load]
    _987 = __3__36__0__0__g_specularResult.Load(int3(_524, _525, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _994 = __3__36__0__0__g_specularResult.Load(int3(_945, _525, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _1004 = __3__36__0__0__g_specularResult.Load(int3(_524, _959, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _1014 = __3__36__0__0__g_specularResult.Load(int3(_945, _959, 0));  // [sem: _3__36__0__0__g_specularResult_load]
    _1031 = ((uint)((int)(_117) + (int)(-27)) < (uint)2) || ((_117 == 26) || (((uint)((int)(_117) + (int)(-105)) < (uint)2) || _186));
    _1033 = (_109 * 2.0f) + -1.0f;
    _1035 = 1.0f - (_110 * 2.0f);
    _1071 = mad((_invViewProjRelative[3].z), _120, mad((_invViewProjRelative[3].y), _1035, ((_invViewProjRelative[3].x) * _1033))) + (_invViewProjRelative[3].w);
    _1072 = (mad((_invViewProjRelative[0].z), _120, mad((_invViewProjRelative[0].y), _1035, ((_invViewProjRelative[0].x) * _1033))) + (_invViewProjRelative[0].w)) / _1071;
    _1073 = (mad((_invViewProjRelative[1].z), _120, mad((_invViewProjRelative[1].y), _1035, ((_invViewProjRelative[1].x) * _1033))) + (_invViewProjRelative[1].w)) / _1071;
    _1074 = (mad((_invViewProjRelative[2].z), _120, mad((_invViewProjRelative[2].y), _1035, ((_invViewProjRelative[2].x) * _1033))) + (_invViewProjRelative[2].w)) / _1071;
    _1076 = rsqrt(dot(float3(_1072, _1073, _1074), float3(_1072, _1073, _1074)));  // [sem: invLength]
    _1077 = _1076 * _1072;
    _1078 = _1076 * _1073;
    _1079 = _1076 * _1074;
    _1080 = (_117 == 33);
    _1082 = (_117 == 54);
    _1086 = (_117 == 55);
    if (((_207 == 64) || (_1082 || (_1080 || _675))) || (_1086 || _1031)) {
      _1091 = __3__36__0__0__g_character.Load(int3(_99, _101, 0));  // [sem: _3__36__0__0__g_character_load]
      _1097 = _1091.x;  // [sem: _3__36__0__0__g_character_load_derived]
      _1098 = _1091.y;  // [sem: _3__36__0__0__g_character_load_derived]
      _1099 = _1091.z;  // [sem: _3__36__0__0__g_character_load_derived]
      _1100 = _1091.w;  // [sem: _3__36__0__0__g_character_load_derived]
    } else {
      _1097 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _1098 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _1099 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _1100 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
    }
    if (!_1080) {
      if (_1082) {
        if ((((int)((uint)((_1099 * 255.0f) + 0.5f))) & 112) == 0) {
          _1143 = 52;
          _1144 = _520;
          _1145 = 0.0f;
          _1146 = 0.0f;
          _1147 = 0.0f;
          _1148 = 0.0f;
        } else {
          _1119 = (uint)((_1099 * 255.0f) + 0.5f);
          _1121 = ((uint)((uint)(_1119)) >> 4) & 7;
          if (!(_1121 == 0)) {
            _1128 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_1121) + (int)(1)))];
            _1134 = min((1.0f - _1128.y), _1128.x);
            _1135 = (((float)((uint)((uint)(_1119 & 15)))) * 0.06666667f);
            _1136 = _1128.y;
            _1137 = _1128.x;
          } else {
            _1134 = 0.0f;
            _1135 = 0.0f;
            _1136 = 0.0f;
            _1137 = 0.0f;
          }
          _1143 = _117;
          _1144 = (half)(half(_effectiveMetallicForVelvet * _1137));
          _1145 = _1134;
          _1146 = _1135;
          _1147 = _1136;
          _1148 = _1137;
        }
      } else {
        if (_1086) {
          if ((((int)((uint)((_1099 * 255.0f) + 0.5f))) & 127) == 0) {
            _1143 = 52;
            _1144 = _520;
            _1145 = 0.0f;
            _1146 = 0.0f;
            _1147 = 0.0f;
            _1148 = 0.0f;
          } else {
            _1143 = 55;
            _1144 = _520;
            _1145 = 0.0f;
            _1146 = 0.0f;
            _1147 = 0.0f;
            _1148 = 0.0f;
          }
        } else {
          _1143 = _117;
          _1144 = _520;
          _1145 = 0.0f;
          _1146 = 0.0f;
          _1147 = 0.0f;
          _1148 = 0.0f;
        }
      }
    } else {
      _1119 = (uint)((_1099 * 255.0f) + 0.5f);
      _1121 = ((uint)((uint)(_1119)) >> 4) & 7;
      if (!(_1121 == 0)) {
        _1128 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_1121) + (int)(1)))];
        _1134 = min((1.0f - _1128.y), _1128.x);
        _1135 = (((float)((uint)((uint)(_1119 & 15)))) * 0.06666667f);
        _1136 = _1128.y;
        _1137 = _1128.x;
      } else {
        _1134 = 0.0f;
        _1135 = 0.0f;
        _1136 = 0.0f;
        _1137 = 0.0f;
      }
      _1143 = _117;
      _1144 = (half)(half(_effectiveMetallicForVelvet * _1137));
      _1145 = _1134;
      _1146 = _1135;
      _1147 = _1136;
      _1148 = _1137;
    }
    _1150 = ((_1143 & 126) == 66);
    _1151 = (_1143 == 53);
    _1152 = _1151 || _1150;
    if (_1152) {
      _1158 = (float)((uint)((uint)(((int)((uint)((uint)(_frameNumber.x)) * (uint)(73))) & 127)));
      _1161 = float(_1144);
      if (_1151 || (_1143 == 67)) {
        if (!(_1161 > (frac(frac(dot(float2(((_1158 * 32.665f) + _102), ((_1158 * 11.815f) + _103)), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 0.2f))) {
          if (_1151) {
            _1186 = 1.0f;
            _1189 = (_1097 * 2.0f) + -1.0f;
            _1190 = (_1098 * 2.0f) + -1.0f;
            _1192 = 1.0f - abs(_1189);
            _1193 = abs(_1190);
            _1194 = _1192 - _1193;
            if (!(_1194 >= 0.0f)) {
              _1205 = ((1.0f - _1193) * select((_1189 >= 0.0f), 1.0f, -1.0f));
              _1206 = (_1192 * select((_1190 >= 0.0f), 1.0f, -1.0f));
            } else {
              _1205 = _1189;
              _1206 = _1190;
            }
            _1208 = rsqrt(dot(float3(_1205, _1206, _1194), float3(_1205, _1206, _1194)));  // [sem: invLength]
            _1219 = _1186;
            _1220 = (_1208 * _1205);
            _1221 = (_1208 * _1206);
            _1222 = (_1208 * _1194);
            _1223 = 0.0h;
            if (!(_renderParams.z > 0.0f)) {
              if (!(_renderParams2.y > 0.0f)) {
                _1235 = (half)(saturate((half)(_277 + 0.15002441h)));
              } else {
                _1235 = _277;
              }
            } else {
              _1235 = _277;
            }
            _1236 = float(_1235);
            _1237 = float(_307);
            _1238 = float(_308);
            _1239 = float(_309);
            _1240 = -0.0f - _1077;
            _1241 = -0.0f - _1078;
            _1242 = -0.0f - _1079;
            _1257 = (((asfloat(_globalLightParams.z) * _1236) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(_276)));
            _1258 = dot(float3(_1220, _1221, _1222), float3(_1240, _1241, _1242));
            _1262 = _1240 - (_1258 * _1220);
            _1263 = _1241 - (_1258 * _1221);
            _1264 = _1242 - (_1258 * _1222);
            _1265 = dot(float3(_1262, _1263, _1264), float3(_1262, _1263, _1264));
            _1269 = rsqrt((_1265 * _1265) + 0.0001f) * _1265;
            _1277 = _1236 * _1236;
            _1281 = saturate(_variableRateShadingParams.z * _1277);  // [sem: expr_sat]
            _1284 = saturate(_variableRateShadingParams.w * _1277);  // [sem: expr_sat]
            _1285 = log2(_1237);
            _1286 = log2(_1238);
            _1287 = log2(_1239);
            _1291 = _1258 * 2.0f;
            _1292 = _1291 - _1257;
            _1303 = (1.3870968f - (_1269 * 0.516129f)) * sqrt(saturate((_1269 * 0.5f) + 0.5f));
            _1308 = 1.0f - sqrt(saturate(1.0f - (_1303 * _1303)));
            _1309 = _1308 * _1308;
            _1313 = 0.9534794f - ((_1309 * _1309) * (_1308 * 0.9534794f));
            _1314 = _1303 * 0.6451613f;
            _1318 = sqrt(1.0f - (_1314 * _1314)) * 0.5f;
            _1330 = ((_1313 * _1313) * (exp2((((_1292 * _1292) * -0.5f) / (_1281 * _1281)) * 1.442695f) / (_1281 * 2.5066283f))) * exp2(-5.741926f - (_1269 * 5.265837f));
            _1334 = _1291 - (_debugNormal.y * _1257);
            _1356 = ((exp2((((_1334 * _1334) * -0.5f) / (_1284 * _1284)) * 1.442695f) / (_1284 * 2.5066283f)) * 0.06511277f) * exp2((_1269 * 24.525816f) + -24.208424f);
            _1366 = min(0.0f, (-0.0f - ((_1330 * exp2(_1318 * _1285)) + (_1356 * exp2(log2(exp2(_1285)) * 0.8f)))));
            _1367 = min(0.0f, (-0.0f - ((_1330 * exp2(_1318 * _1286)) + (_1356 * exp2(log2(exp2(_1286)) * 0.8f)))));
            _1368 = min(0.0f, (-0.0f - ((_1330 * exp2(_1318 * _1287)) + (_1356 * exp2(log2(exp2(_1287)) * 0.8f)))));
            _1377 = saturate(abs(dot(float3(_1240, _1241, _1242), float3(_1220, _1221, _1222))));  // [sem: expr_sat]
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _1386 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1377, _1236, saturate(sqrt(exp2(_1285 * 1.5f)))), 0.0f);
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _1389 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1377, _1236, saturate(sqrt(exp2(_1286 * 1.5f)))), 0.0f);
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _1392 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1377, _1236, saturate(sqrt(exp2(_1287 * 1.5f)))), 0.0f);
            _1397 = min(0.99f, _1386.x);
            _1398 = min(0.99f, _1389.x);
            _1399 = min(0.99f, _1392.x);
            _1400 = min(0.99f, _1386.y);
            _1401 = min(0.99f, _1389.y);
            _1402 = min(0.99f, _1392.y);
            _1403 = _1397 * _1397;
            _1404 = _1398 * _1398;
            _1405 = _1399 * _1399;
            _1406 = _1400 * _1400;
            _1407 = _1401 * _1401;
            _1408 = _1402 * _1402;
            _1409 = _1406 * _1400;
            _1410 = _1407 * _1401;
            _1411 = _1408 * _1402;
            _1412 = 1.0f - _1403;
            _1413 = 1.0f - _1404;
            _1414 = 1.0f - _1405;
            _1424 = _1412 * _1412;
            _1425 = _1413 * _1413;
            _1426 = _1414 * _1414;
            _1427 = _1424 * _1412;
            _1428 = _1425 * _1413;
            _1429 = _1426 * _1414;
            _1437 = min(max(_1236, 0.18f), 0.6f);
            _1438 = _1437 * _1437;
            _1439 = _1438 * 0.25f;
            _1440 = _1438 * 4.0f;
            _1442 = (_1398 + _1397) + _1399;
            _1443 = _1397 / _1442;
            _1444 = _1398 / _1442;
            _1445 = _1399 / _1442;
            _1446 = dot(float3(_1438, _1439, _1440), float3(_1443, _1444, _1445));
            _1447 = _1446 * _1446;
            _1448 = asin(min(max(_1258, -1.0f), 1.0f));
            _1449 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_1443, _1444, _1445));
            _1459 = _1449 * _1449;
            _1482 = (_1401 + _1400) + _1402;
            _1486 = dot(float3(_1438, _1439, _1440), float3((_1400 / _1482), (_1401 / _1482), (_1402 / _1482)));
            _1490 = sqrt((_1486 * _1486) + (_1447 * 2.0f));
            _1508 = (_1486 * 3.0f) + (_1446 * 2.0f);
            _1515 = (((_1409 + _1400) * ((_1403 * 0.7f) + 1.0f)) * _1490) / ((_1508 * _1409) + _1400);
            _1516 = (((_1410 + _1401) * ((_1404 * 0.7f) + 1.0f)) * _1490) / ((_1508 * _1410) + _1401);
            _1517 = (((_1411 + _1402) * ((_1405 * 0.7f) + 1.0f)) * _1490) / ((_1508 * _1411) + _1402);
            _1526 = _1448 - (((_1459 * (((_1403 * 4.0f) * _1406) + (_1424 * 2.0f))) * (1.0f - ((_1406 * 2.0f) / _1424))) / _1427);
            _1533 = _1448 - (((_1459 * (((_1404 * 4.0f) * _1407) + (_1425 * 2.0f))) * (1.0f - ((_1407 * 2.0f) / _1425))) / _1428);
            _1540 = _1448 - (((_1459 * (((_1405 * 4.0f) * _1408) + (_1426 * 2.0f))) * (1.0f - ((_1408 * 2.0f) / _1426))) / _1429);
            _1568 = exp2((((_1448 * _1448) * -0.5f) / _1447) * 1.442695f) * 0.7f;
            _1569 = ((((((_1409 * _1403) / _1427) + ((_1400 * _1403) / _1412)) * 4.3982296f) * exp2((((_1526 * _1526) * -0.5f) / ((_1515 * _1515) + _1447)) * 1.442695f)) + ((((_1386.x + _1366) * 0.25f) - _1366) * 6.2831855f)) * _1568;
            _1570 = ((((((_1410 * _1404) / _1428) + ((_1401 * _1404) / _1413)) * 4.3982296f) * exp2((((_1533 * _1533) * -0.5f) / ((_1516 * _1516) + _1447)) * 1.442695f)) + ((((_1389.x + _1367) * 0.25f) - _1367) * 6.2831855f)) * _1568;
            _1571 = ((((((_1411 * _1405) / _1429) + ((_1402 * _1405) / _1414)) * 4.3982296f) * exp2((((_1540 * _1540) * -0.5f) / ((_1517 * _1517) + _1447)) * 1.442695f)) + ((((_1392.x + _1368) * 0.25f) - _1368) * 6.2831855f)) * _1568;
            if (!(_1143 == 67)) {
              _1576 = max(0.1f, _1219);
            } else {
              _1576 = 1.0f;
            }
            _1590 = _1219;
            _1591 = _1223;
            _1592 = _1220;
            _1593 = _1221;
            _1594 = _1222;
            _1595 = _1143;
            _1596 = max(0.01f, ((_1576 * (_1237 - _1569)) + _1569));
            _1597 = max(0.01f, ((_1576 * (_1238 - _1570)) + _1570));
            _1598 = max(0.01f, ((_1576 * (_1239 - _1571)) + _1571));
          } else {
            if (_1150) {
              _1213 = _1161;
              _1214 = ((_1097 * 2.0f) + -1.0f);
              _1215 = ((_1098 * 2.0f) + -1.0f);
              _1216 = ((_1099 * 2.0f) + -1.0f);
              _1217 = 0.0h;
              _1219 = _1213;
              _1220 = _1214;
              _1221 = _1215;
              _1222 = _1216;
              _1223 = _1217;
              if (!(_renderParams.z > 0.0f)) {
                if (!(_renderParams2.y > 0.0f)) {
                  _1235 = (half)(saturate((half)(_277 + 0.15002441h)));
                } else {
                  _1235 = _277;
                }
              } else {
                _1235 = _277;
              }
              _1236 = float(_1235);
              _1237 = float(_307);
              _1238 = float(_308);
              _1239 = float(_309);
              _1240 = -0.0f - _1077;
              _1241 = -0.0f - _1078;
              _1242 = -0.0f - _1079;
              _1257 = _bevelParams.y;
              _1258 = dot(float3(_1220, _1221, _1222), float3(_1240, _1241, _1242));
              _1262 = _1240 - (_1258 * _1220);
              _1263 = _1241 - (_1258 * _1221);
              _1264 = _1242 - (_1258 * _1222);
              _1265 = dot(float3(_1262, _1263, _1264), float3(_1262, _1263, _1264));
              _1269 = rsqrt((_1265 * _1265) + 0.0001f) * _1265;
              _1277 = _1236 * _1236;
              _1281 = saturate(_variableRateShadingParams.z * _1277);  // [sem: expr_sat]
              _1284 = saturate(_variableRateShadingParams.w * _1277);  // [sem: expr_sat]
              _1285 = log2(_1237);
              _1286 = log2(_1238);
              _1287 = log2(_1239);
              _1291 = _1258 * 2.0f;
              _1292 = _1291 - _1257;
              _1303 = (1.3870968f - (_1269 * 0.516129f)) * sqrt(saturate((_1269 * 0.5f) + 0.5f));
              _1308 = 1.0f - sqrt(saturate(1.0f - (_1303 * _1303)));
              _1309 = _1308 * _1308;
              _1313 = 0.9534794f - ((_1309 * _1309) * (_1308 * 0.9534794f));
              _1314 = _1303 * 0.6451613f;
              _1318 = sqrt(1.0f - (_1314 * _1314)) * 0.5f;
              _1330 = ((_1313 * _1313) * (exp2((((_1292 * _1292) * -0.5f) / (_1281 * _1281)) * 1.442695f) / (_1281 * 2.5066283f))) * exp2(-5.741926f - (_1269 * 5.265837f));
              _1334 = _1291 - (_debugNormal.y * _1257);
              _1356 = ((exp2((((_1334 * _1334) * -0.5f) / (_1284 * _1284)) * 1.442695f) / (_1284 * 2.5066283f)) * 0.06511277f) * exp2((_1269 * 24.525816f) + -24.208424f);
              _1366 = min(0.0f, (-0.0f - ((_1330 * exp2(_1318 * _1285)) + (_1356 * exp2(log2(exp2(_1285)) * 0.8f)))));
              _1367 = min(0.0f, (-0.0f - ((_1330 * exp2(_1318 * _1286)) + (_1356 * exp2(log2(exp2(_1286)) * 0.8f)))));
              _1368 = min(0.0f, (-0.0f - ((_1330 * exp2(_1318 * _1287)) + (_1356 * exp2(log2(exp2(_1287)) * 0.8f)))));
              _1377 = saturate(abs(dot(float3(_1240, _1241, _1242), float3(_1220, _1221, _1222))));  // [sem: expr_sat]
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _1386 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1377, _1236, saturate(sqrt(exp2(_1285 * 1.5f)))), 0.0f);
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _1389 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1377, _1236, saturate(sqrt(exp2(_1286 * 1.5f)))), 0.0f);
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _1392 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1377, _1236, saturate(sqrt(exp2(_1287 * 1.5f)))), 0.0f);
              _1397 = min(0.99f, _1386.x);
              _1398 = min(0.99f, _1389.x);
              _1399 = min(0.99f, _1392.x);
              _1400 = min(0.99f, _1386.y);
              _1401 = min(0.99f, _1389.y);
              _1402 = min(0.99f, _1392.y);
              _1403 = _1397 * _1397;
              _1404 = _1398 * _1398;
              _1405 = _1399 * _1399;
              _1406 = _1400 * _1400;
              _1407 = _1401 * _1401;
              _1408 = _1402 * _1402;
              _1409 = _1406 * _1400;
              _1410 = _1407 * _1401;
              _1411 = _1408 * _1402;
              _1412 = 1.0f - _1403;
              _1413 = 1.0f - _1404;
              _1414 = 1.0f - _1405;
              _1424 = _1412 * _1412;
              _1425 = _1413 * _1413;
              _1426 = _1414 * _1414;
              _1427 = _1424 * _1412;
              _1428 = _1425 * _1413;
              _1429 = _1426 * _1414;
              _1437 = min(max(_1236, 0.18f), 0.6f);
              _1438 = _1437 * _1437;
              _1439 = _1438 * 0.25f;
              _1440 = _1438 * 4.0f;
              _1442 = (_1398 + _1397) + _1399;
              _1443 = _1397 / _1442;
              _1444 = _1398 / _1442;
              _1445 = _1399 / _1442;
              _1446 = dot(float3(_1438, _1439, _1440), float3(_1443, _1444, _1445));
              _1447 = _1446 * _1446;
              _1448 = asin(min(max(_1258, -1.0f), 1.0f));
              _1449 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_1443, _1444, _1445));
              _1459 = _1449 * _1449;
              _1482 = (_1401 + _1400) + _1402;
              _1486 = dot(float3(_1438, _1439, _1440), float3((_1400 / _1482), (_1401 / _1482), (_1402 / _1482)));
              _1490 = sqrt((_1486 * _1486) + (_1447 * 2.0f));
              _1508 = (_1486 * 3.0f) + (_1446 * 2.0f);
              _1515 = (((_1409 + _1400) * ((_1403 * 0.7f) + 1.0f)) * _1490) / ((_1508 * _1409) + _1400);
              _1516 = (((_1410 + _1401) * ((_1404 * 0.7f) + 1.0f)) * _1490) / ((_1508 * _1410) + _1401);
              _1517 = (((_1411 + _1402) * ((_1405 * 0.7f) + 1.0f)) * _1490) / ((_1508 * _1411) + _1402);
              _1526 = _1448 - (((_1459 * (((_1403 * 4.0f) * _1406) + (_1424 * 2.0f))) * (1.0f - ((_1406 * 2.0f) / _1424))) / _1427);
              _1533 = _1448 - (((_1459 * (((_1404 * 4.0f) * _1407) + (_1425 * 2.0f))) * (1.0f - ((_1407 * 2.0f) / _1425))) / _1428);
              _1540 = _1448 - (((_1459 * (((_1405 * 4.0f) * _1408) + (_1426 * 2.0f))) * (1.0f - ((_1408 * 2.0f) / _1426))) / _1429);
              _1568 = exp2((((_1448 * _1448) * -0.5f) / _1447) * 1.442695f) * 0.7f;
              _1569 = ((((((_1409 * _1403) / _1427) + ((_1400 * _1403) / _1412)) * 4.3982296f) * exp2((((_1526 * _1526) * -0.5f) / ((_1515 * _1515) + _1447)) * 1.442695f)) + ((((_1386.x + _1366) * 0.25f) - _1366) * 6.2831855f)) * _1568;
              _1570 = ((((((_1410 * _1404) / _1428) + ((_1401 * _1404) / _1413)) * 4.3982296f) * exp2((((_1533 * _1533) * -0.5f) / ((_1516 * _1516) + _1447)) * 1.442695f)) + ((((_1389.x + _1367) * 0.25f) - _1367) * 6.2831855f)) * _1568;
              _1571 = ((((((_1411 * _1405) / _1429) + ((_1402 * _1405) / _1414)) * 4.3982296f) * exp2((((_1540 * _1540) * -0.5f) / ((_1517 * _1517) + _1447)) * 1.442695f)) + ((((_1392.x + _1368) * 0.25f) - _1368) * 6.2831855f)) * _1568;
              if (!(_1143 == 67)) {
                _1576 = max(0.1f, _1219);
              } else {
                _1576 = 1.0f;
              }
              _1590 = _1219;
              _1591 = _1223;
              _1592 = _1220;
              _1593 = _1221;
              _1594 = _1222;
              _1595 = _1143;
              _1596 = max(0.01f, ((_1576 * (_1237 - _1569)) + _1569));
              _1597 = max(0.01f, ((_1576 * (_1238 - _1570)) + _1570));
              _1598 = max(0.01f, ((_1576 * (_1239 - _1571)) + _1571));
            } else {
              _1176 = _1161;
              _1177 = 0.0h;
              _1213 = _1176;
              _1214 = _731;
              _1215 = _732;
              _1216 = _733;
              _1217 = _1177;
              _1219 = _1213;
              _1220 = _1214;
              _1221 = _1215;
              _1222 = _1216;
              _1223 = _1217;
              if (!(_renderParams.z > 0.0f)) {
                if (!(_renderParams2.y > 0.0f)) {
                  _1235 = (half)(saturate((half)(_277 + 0.15002441h)));
                } else {
                  _1235 = _277;
                }
              } else {
                _1235 = _277;
              }
              _1236 = float(_1235);
              _1237 = float(_307);
              _1238 = float(_308);
              _1239 = float(_309);
              _1240 = -0.0f - _1077;
              _1241 = -0.0f - _1078;
              _1242 = -0.0f - _1079;
              _1257 = _bevelParams.y;
              _1258 = dot(float3(_1220, _1221, _1222), float3(_1240, _1241, _1242));
              _1262 = _1240 - (_1258 * _1220);
              _1263 = _1241 - (_1258 * _1221);
              _1264 = _1242 - (_1258 * _1222);
              _1265 = dot(float3(_1262, _1263, _1264), float3(_1262, _1263, _1264));
              _1269 = rsqrt((_1265 * _1265) + 0.0001f) * _1265;
              _1277 = _1236 * _1236;
              _1281 = saturate(_variableRateShadingParams.z * _1277);  // [sem: expr_sat]
              _1284 = saturate(_variableRateShadingParams.w * _1277);  // [sem: expr_sat]
              _1285 = log2(_1237);
              _1286 = log2(_1238);
              _1287 = log2(_1239);
              _1291 = _1258 * 2.0f;
              _1292 = _1291 - _1257;
              _1303 = (1.3870968f - (_1269 * 0.516129f)) * sqrt(saturate((_1269 * 0.5f) + 0.5f));
              _1308 = 1.0f - sqrt(saturate(1.0f - (_1303 * _1303)));
              _1309 = _1308 * _1308;
              _1313 = 0.9534794f - ((_1309 * _1309) * (_1308 * 0.9534794f));
              _1314 = _1303 * 0.6451613f;
              _1318 = sqrt(1.0f - (_1314 * _1314)) * 0.5f;
              _1330 = ((_1313 * _1313) * (exp2((((_1292 * _1292) * -0.5f) / (_1281 * _1281)) * 1.442695f) / (_1281 * 2.5066283f))) * exp2(-5.741926f - (_1269 * 5.265837f));
              _1334 = _1291 - (_debugNormal.y * _1257);
              _1356 = ((exp2((((_1334 * _1334) * -0.5f) / (_1284 * _1284)) * 1.442695f) / (_1284 * 2.5066283f)) * 0.06511277f) * exp2((_1269 * 24.525816f) + -24.208424f);
              _1366 = min(0.0f, (-0.0f - ((_1330 * exp2(_1318 * _1285)) + (_1356 * exp2(log2(exp2(_1285)) * 0.8f)))));
              _1367 = min(0.0f, (-0.0f - ((_1330 * exp2(_1318 * _1286)) + (_1356 * exp2(log2(exp2(_1286)) * 0.8f)))));
              _1368 = min(0.0f, (-0.0f - ((_1330 * exp2(_1318 * _1287)) + (_1356 * exp2(log2(exp2(_1287)) * 0.8f)))));
              _1377 = saturate(abs(dot(float3(_1240, _1241, _1242), float3(_1220, _1221, _1222))));  // [sem: expr_sat]
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _1386 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1377, _1236, saturate(sqrt(exp2(_1285 * 1.5f)))), 0.0f);
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _1389 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1377, _1236, saturate(sqrt(exp2(_1286 * 1.5f)))), 0.0f);
              // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
              _1392 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1377, _1236, saturate(sqrt(exp2(_1287 * 1.5f)))), 0.0f);
              _1397 = min(0.99f, _1386.x);
              _1398 = min(0.99f, _1389.x);
              _1399 = min(0.99f, _1392.x);
              _1400 = min(0.99f, _1386.y);
              _1401 = min(0.99f, _1389.y);
              _1402 = min(0.99f, _1392.y);
              _1403 = _1397 * _1397;
              _1404 = _1398 * _1398;
              _1405 = _1399 * _1399;
              _1406 = _1400 * _1400;
              _1407 = _1401 * _1401;
              _1408 = _1402 * _1402;
              _1409 = _1406 * _1400;
              _1410 = _1407 * _1401;
              _1411 = _1408 * _1402;
              _1412 = 1.0f - _1403;
              _1413 = 1.0f - _1404;
              _1414 = 1.0f - _1405;
              _1424 = _1412 * _1412;
              _1425 = _1413 * _1413;
              _1426 = _1414 * _1414;
              _1427 = _1424 * _1412;
              _1428 = _1425 * _1413;
              _1429 = _1426 * _1414;
              _1437 = min(max(_1236, 0.18f), 0.6f);
              _1438 = _1437 * _1437;
              _1439 = _1438 * 0.25f;
              _1440 = _1438 * 4.0f;
              _1442 = (_1398 + _1397) + _1399;
              _1443 = _1397 / _1442;
              _1444 = _1398 / _1442;
              _1445 = _1399 / _1442;
              _1446 = dot(float3(_1438, _1439, _1440), float3(_1443, _1444, _1445));
              _1447 = _1446 * _1446;
              _1448 = asin(min(max(_1258, -1.0f), 1.0f));
              _1449 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_1443, _1444, _1445));
              _1459 = _1449 * _1449;
              _1482 = (_1401 + _1400) + _1402;
              _1486 = dot(float3(_1438, _1439, _1440), float3((_1400 / _1482), (_1401 / _1482), (_1402 / _1482)));
              _1490 = sqrt((_1486 * _1486) + (_1447 * 2.0f));
              _1508 = (_1486 * 3.0f) + (_1446 * 2.0f);
              _1515 = (((_1409 + _1400) * ((_1403 * 0.7f) + 1.0f)) * _1490) / ((_1508 * _1409) + _1400);
              _1516 = (((_1410 + _1401) * ((_1404 * 0.7f) + 1.0f)) * _1490) / ((_1508 * _1410) + _1401);
              _1517 = (((_1411 + _1402) * ((_1405 * 0.7f) + 1.0f)) * _1490) / ((_1508 * _1411) + _1402);
              _1526 = _1448 - (((_1459 * (((_1403 * 4.0f) * _1406) + (_1424 * 2.0f))) * (1.0f - ((_1406 * 2.0f) / _1424))) / _1427);
              _1533 = _1448 - (((_1459 * (((_1404 * 4.0f) * _1407) + (_1425 * 2.0f))) * (1.0f - ((_1407 * 2.0f) / _1425))) / _1428);
              _1540 = _1448 - (((_1459 * (((_1405 * 4.0f) * _1408) + (_1426 * 2.0f))) * (1.0f - ((_1408 * 2.0f) / _1426))) / _1429);
              _1568 = exp2((((_1448 * _1448) * -0.5f) / _1447) * 1.442695f) * 0.7f;
              _1569 = ((((((_1409 * _1403) / _1427) + ((_1400 * _1403) / _1412)) * 4.3982296f) * exp2((((_1526 * _1526) * -0.5f) / ((_1515 * _1515) + _1447)) * 1.442695f)) + ((((_1386.x + _1366) * 0.25f) - _1366) * 6.2831855f)) * _1568;
              _1570 = ((((((_1410 * _1404) / _1428) + ((_1401 * _1404) / _1413)) * 4.3982296f) * exp2((((_1533 * _1533) * -0.5f) / ((_1516 * _1516) + _1447)) * 1.442695f)) + ((((_1389.x + _1367) * 0.25f) - _1367) * 6.2831855f)) * _1568;
              _1571 = ((((((_1411 * _1405) / _1429) + ((_1402 * _1405) / _1414)) * 4.3982296f) * exp2((((_1540 * _1540) * -0.5f) / ((_1517 * _1517) + _1447)) * 1.442695f)) + ((((_1392.x + _1368) * 0.25f) - _1368) * 6.2831855f)) * _1568;
              if (!(_1143 == 67)) {
                _1576 = max(0.1f, _1219);
              } else {
                _1576 = 1.0f;
              }
              _1590 = _1219;
              _1591 = _1223;
              _1592 = _1220;
              _1593 = _1221;
              _1594 = _1222;
              _1595 = _1143;
              _1596 = max(0.01f, ((_1576 * (_1237 - _1569)) + _1569));
              _1597 = max(0.01f, ((_1576 * (_1238 - _1570)) + _1570));
              _1598 = max(0.01f, ((_1576 * (_1239 - _1571)) + _1571));
            }
          }
        } else {
          _1590 = _1161;
          _1591 = 0.0h;
          _1592 = _731;
          _1593 = _732;
          _1594 = _733;
          _1595 = 52;
          _1596 = 0.0f;
          _1597 = 0.0f;
          _1598 = 0.0f;
        }
      } else {
        if (_1150) {
          _1213 = _1161;
          _1214 = ((_1097 * 2.0f) + -1.0f);
          _1215 = ((_1098 * 2.0f) + -1.0f);
          _1216 = ((_1099 * 2.0f) + -1.0f);
          _1217 = 0.0h;
          _1219 = _1213;
          _1220 = _1214;
          _1221 = _1215;
          _1222 = _1216;
          _1223 = _1217;
          if (!(_renderParams.z > 0.0f)) {
            if (!(_renderParams2.y > 0.0f)) {
              _1235 = (half)(saturate((half)(_277 + 0.15002441h)));
            } else {
              _1235 = _277;
            }
          } else {
            _1235 = _277;
          }
          _1236 = float(_1235);
          _1237 = float(_307);
          _1238 = float(_308);
          _1239 = float(_309);
          _1240 = -0.0f - _1077;
          _1241 = -0.0f - _1078;
          _1242 = -0.0f - _1079;
          if (_1151) {
            _1257 = (((asfloat(_globalLightParams.z) * _1236) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(_276)));
          } else {
            _1257 = _bevelParams.y;
          }
          _1258 = dot(float3(_1220, _1221, _1222), float3(_1240, _1241, _1242));
          _1262 = _1240 - (_1258 * _1220);
          _1263 = _1241 - (_1258 * _1221);
          _1264 = _1242 - (_1258 * _1222);
          _1265 = dot(float3(_1262, _1263, _1264), float3(_1262, _1263, _1264));
          _1269 = rsqrt((_1265 * _1265) + 0.0001f) * _1265;
          _1277 = _1236 * _1236;
          _1281 = saturate(_variableRateShadingParams.z * _1277);  // [sem: expr_sat]
          _1284 = saturate(_variableRateShadingParams.w * _1277);  // [sem: expr_sat]
          _1285 = log2(_1237);
          _1286 = log2(_1238);
          _1287 = log2(_1239);
          _1291 = _1258 * 2.0f;
          _1292 = _1291 - _1257;
          _1303 = (1.3870968f - (_1269 * 0.516129f)) * sqrt(saturate((_1269 * 0.5f) + 0.5f));
          _1308 = 1.0f - sqrt(saturate(1.0f - (_1303 * _1303)));
          _1309 = _1308 * _1308;
          _1313 = 0.9534794f - ((_1309 * _1309) * (_1308 * 0.9534794f));
          _1314 = _1303 * 0.6451613f;
          _1318 = sqrt(1.0f - (_1314 * _1314)) * 0.5f;
          _1330 = ((_1313 * _1313) * (exp2((((_1292 * _1292) * -0.5f) / (_1281 * _1281)) * 1.442695f) / (_1281 * 2.5066283f))) * exp2(-5.741926f - (_1269 * 5.265837f));
          _1334 = _1291 - (_debugNormal.y * _1257);
          _1356 = ((exp2((((_1334 * _1334) * -0.5f) / (_1284 * _1284)) * 1.442695f) / (_1284 * 2.5066283f)) * 0.06511277f) * exp2((_1269 * 24.525816f) + -24.208424f);
          _1366 = min(0.0f, (-0.0f - ((_1330 * exp2(_1318 * _1285)) + (_1356 * exp2(log2(exp2(_1285)) * 0.8f)))));
          _1367 = min(0.0f, (-0.0f - ((_1330 * exp2(_1318 * _1286)) + (_1356 * exp2(log2(exp2(_1286)) * 0.8f)))));
          _1368 = min(0.0f, (-0.0f - ((_1330 * exp2(_1318 * _1287)) + (_1356 * exp2(log2(exp2(_1287)) * 0.8f)))));
          _1377 = saturate(abs(dot(float3(_1240, _1241, _1242), float3(_1220, _1221, _1222))));  // [sem: expr_sat]
          // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
          _1386 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1377, _1236, saturate(sqrt(exp2(_1285 * 1.5f)))), 0.0f);
          // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
          _1389 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1377, _1236, saturate(sqrt(exp2(_1286 * 1.5f)))), 0.0f);
          // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
          _1392 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1377, _1236, saturate(sqrt(exp2(_1287 * 1.5f)))), 0.0f);
          _1397 = min(0.99f, _1386.x);
          _1398 = min(0.99f, _1389.x);
          _1399 = min(0.99f, _1392.x);
          _1400 = min(0.99f, _1386.y);
          _1401 = min(0.99f, _1389.y);
          _1402 = min(0.99f, _1392.y);
          _1403 = _1397 * _1397;
          _1404 = _1398 * _1398;
          _1405 = _1399 * _1399;
          _1406 = _1400 * _1400;
          _1407 = _1401 * _1401;
          _1408 = _1402 * _1402;
          _1409 = _1406 * _1400;
          _1410 = _1407 * _1401;
          _1411 = _1408 * _1402;
          _1412 = 1.0f - _1403;
          _1413 = 1.0f - _1404;
          _1414 = 1.0f - _1405;
          _1424 = _1412 * _1412;
          _1425 = _1413 * _1413;
          _1426 = _1414 * _1414;
          _1427 = _1424 * _1412;
          _1428 = _1425 * _1413;
          _1429 = _1426 * _1414;
          _1437 = min(max(_1236, 0.18f), 0.6f);
          _1438 = _1437 * _1437;
          _1439 = _1438 * 0.25f;
          _1440 = _1438 * 4.0f;
          _1442 = (_1398 + _1397) + _1399;
          _1443 = _1397 / _1442;
          _1444 = _1398 / _1442;
          _1445 = _1399 / _1442;
          _1446 = dot(float3(_1438, _1439, _1440), float3(_1443, _1444, _1445));
          _1447 = _1446 * _1446;
          _1448 = asin(min(max(_1258, -1.0f), 1.0f));
          _1449 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_1443, _1444, _1445));
          _1459 = _1449 * _1449;
          _1482 = (_1401 + _1400) + _1402;
          _1486 = dot(float3(_1438, _1439, _1440), float3((_1400 / _1482), (_1401 / _1482), (_1402 / _1482)));
          _1490 = sqrt((_1486 * _1486) + (_1447 * 2.0f));
          _1508 = (_1486 * 3.0f) + (_1446 * 2.0f);
          _1515 = (((_1409 + _1400) * ((_1403 * 0.7f) + 1.0f)) * _1490) / ((_1508 * _1409) + _1400);
          _1516 = (((_1410 + _1401) * ((_1404 * 0.7f) + 1.0f)) * _1490) / ((_1508 * _1410) + _1401);
          _1517 = (((_1411 + _1402) * ((_1405 * 0.7f) + 1.0f)) * _1490) / ((_1508 * _1411) + _1402);
          _1526 = _1448 - (((_1459 * (((_1403 * 4.0f) * _1406) + (_1424 * 2.0f))) * (1.0f - ((_1406 * 2.0f) / _1424))) / _1427);
          _1533 = _1448 - (((_1459 * (((_1404 * 4.0f) * _1407) + (_1425 * 2.0f))) * (1.0f - ((_1407 * 2.0f) / _1425))) / _1428);
          _1540 = _1448 - (((_1459 * (((_1405 * 4.0f) * _1408) + (_1426 * 2.0f))) * (1.0f - ((_1408 * 2.0f) / _1426))) / _1429);
          _1568 = exp2((((_1448 * _1448) * -0.5f) / _1447) * 1.442695f) * 0.7f;
          _1569 = ((((((_1409 * _1403) / _1427) + ((_1400 * _1403) / _1412)) * 4.3982296f) * exp2((((_1526 * _1526) * -0.5f) / ((_1515 * _1515) + _1447)) * 1.442695f)) + ((((_1386.x + _1366) * 0.25f) - _1366) * 6.2831855f)) * _1568;
          _1570 = ((((((_1410 * _1404) / _1428) + ((_1401 * _1404) / _1413)) * 4.3982296f) * exp2((((_1533 * _1533) * -0.5f) / ((_1516 * _1516) + _1447)) * 1.442695f)) + ((((_1389.x + _1367) * 0.25f) - _1367) * 6.2831855f)) * _1568;
          _1571 = ((((((_1411 * _1405) / _1429) + ((_1402 * _1405) / _1414)) * 4.3982296f) * exp2((((_1540 * _1540) * -0.5f) / ((_1517 * _1517) + _1447)) * 1.442695f)) + ((((_1392.x + _1368) * 0.25f) - _1368) * 6.2831855f)) * _1568;
          if (!(_1143 == 67)) {
            _1576 = max(0.1f, _1219);
          } else {
            _1576 = 1.0f;
          }
          _1590 = _1219;
          _1591 = _1223;
          _1592 = _1220;
          _1593 = _1221;
          _1594 = _1222;
          _1595 = _1143;
          _1596 = max(0.01f, ((_1576 * (_1237 - _1569)) + _1569));
          _1597 = max(0.01f, ((_1576 * (_1238 - _1570)) + _1570));
          _1598 = max(0.01f, ((_1576 * (_1239 - _1571)) + _1571));
        } else {
          _1176 = _1161;
          _1177 = 0.0h;
          if (_1151) {
            _1186 = _1176;
            _1189 = (_1097 * 2.0f) + -1.0f;
            _1190 = (_1098 * 2.0f) + -1.0f;
            _1192 = 1.0f - abs(_1189);
            _1193 = abs(_1190);
            _1194 = _1192 - _1193;
            if (!(_1194 >= 0.0f)) {
              _1205 = ((1.0f - _1193) * select((_1189 >= 0.0f), 1.0f, -1.0f));
              _1206 = (_1192 * select((_1190 >= 0.0f), 1.0f, -1.0f));
            } else {
              _1205 = _1189;
              _1206 = _1190;
            }
            _1208 = rsqrt(dot(float3(_1205, _1206, _1194), float3(_1205, _1206, _1194)));  // [sem: invLength]
            _1219 = _1186;
            _1220 = (_1208 * _1205);
            _1221 = (_1208 * _1206);
            _1222 = (_1208 * _1194);
            _1223 = 0.0h;
            if (!(_renderParams.z > 0.0f)) {
              if (!(_renderParams2.y > 0.0f)) {
                _1235 = (half)(saturate((half)(_277 + 0.15002441h)));
              } else {
                _1235 = _277;
              }
            } else {
              _1235 = _277;
            }
            _1236 = float(_1235);
            _1237 = float(_307);
            _1238 = float(_308);
            _1239 = float(_309);
            _1240 = -0.0f - _1077;
            _1241 = -0.0f - _1078;
            _1242 = -0.0f - _1079;
            _1257 = (((asfloat(_globalLightParams.z) * _1236) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(_276)));
            _1258 = dot(float3(_1220, _1221, _1222), float3(_1240, _1241, _1242));
            _1262 = _1240 - (_1258 * _1220);
            _1263 = _1241 - (_1258 * _1221);
            _1264 = _1242 - (_1258 * _1222);
            _1265 = dot(float3(_1262, _1263, _1264), float3(_1262, _1263, _1264));
            _1269 = rsqrt((_1265 * _1265) + 0.0001f) * _1265;
            _1277 = _1236 * _1236;
            _1281 = saturate(_variableRateShadingParams.z * _1277);  // [sem: expr_sat]
            _1284 = saturate(_variableRateShadingParams.w * _1277);  // [sem: expr_sat]
            _1285 = log2(_1237);
            _1286 = log2(_1238);
            _1287 = log2(_1239);
            _1291 = _1258 * 2.0f;
            _1292 = _1291 - _1257;
            _1303 = (1.3870968f - (_1269 * 0.516129f)) * sqrt(saturate((_1269 * 0.5f) + 0.5f));
            _1308 = 1.0f - sqrt(saturate(1.0f - (_1303 * _1303)));
            _1309 = _1308 * _1308;
            _1313 = 0.9534794f - ((_1309 * _1309) * (_1308 * 0.9534794f));
            _1314 = _1303 * 0.6451613f;
            _1318 = sqrt(1.0f - (_1314 * _1314)) * 0.5f;
            _1330 = ((_1313 * _1313) * (exp2((((_1292 * _1292) * -0.5f) / (_1281 * _1281)) * 1.442695f) / (_1281 * 2.5066283f))) * exp2(-5.741926f - (_1269 * 5.265837f));
            _1334 = _1291 - (_debugNormal.y * _1257);
            _1356 = ((exp2((((_1334 * _1334) * -0.5f) / (_1284 * _1284)) * 1.442695f) / (_1284 * 2.5066283f)) * 0.06511277f) * exp2((_1269 * 24.525816f) + -24.208424f);
            _1366 = min(0.0f, (-0.0f - ((_1330 * exp2(_1318 * _1285)) + (_1356 * exp2(log2(exp2(_1285)) * 0.8f)))));
            _1367 = min(0.0f, (-0.0f - ((_1330 * exp2(_1318 * _1286)) + (_1356 * exp2(log2(exp2(_1286)) * 0.8f)))));
            _1368 = min(0.0f, (-0.0f - ((_1330 * exp2(_1318 * _1287)) + (_1356 * exp2(log2(exp2(_1287)) * 0.8f)))));
            _1377 = saturate(abs(dot(float3(_1240, _1241, _1242), float3(_1220, _1221, _1222))));  // [sem: expr_sat]
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _1386 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1377, _1236, saturate(sqrt(exp2(_1285 * 1.5f)))), 0.0f);
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _1389 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1377, _1236, saturate(sqrt(exp2(_1286 * 1.5f)))), 0.0f);
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _1392 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1377, _1236, saturate(sqrt(exp2(_1287 * 1.5f)))), 0.0f);
            _1397 = min(0.99f, _1386.x);
            _1398 = min(0.99f, _1389.x);
            _1399 = min(0.99f, _1392.x);
            _1400 = min(0.99f, _1386.y);
            _1401 = min(0.99f, _1389.y);
            _1402 = min(0.99f, _1392.y);
            _1403 = _1397 * _1397;
            _1404 = _1398 * _1398;
            _1405 = _1399 * _1399;
            _1406 = _1400 * _1400;
            _1407 = _1401 * _1401;
            _1408 = _1402 * _1402;
            _1409 = _1406 * _1400;
            _1410 = _1407 * _1401;
            _1411 = _1408 * _1402;
            _1412 = 1.0f - _1403;
            _1413 = 1.0f - _1404;
            _1414 = 1.0f - _1405;
            _1424 = _1412 * _1412;
            _1425 = _1413 * _1413;
            _1426 = _1414 * _1414;
            _1427 = _1424 * _1412;
            _1428 = _1425 * _1413;
            _1429 = _1426 * _1414;
            _1437 = min(max(_1236, 0.18f), 0.6f);
            _1438 = _1437 * _1437;
            _1439 = _1438 * 0.25f;
            _1440 = _1438 * 4.0f;
            _1442 = (_1398 + _1397) + _1399;
            _1443 = _1397 / _1442;
            _1444 = _1398 / _1442;
            _1445 = _1399 / _1442;
            _1446 = dot(float3(_1438, _1439, _1440), float3(_1443, _1444, _1445));
            _1447 = _1446 * _1446;
            _1448 = asin(min(max(_1258, -1.0f), 1.0f));
            _1449 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_1443, _1444, _1445));
            _1459 = _1449 * _1449;
            _1482 = (_1401 + _1400) + _1402;
            _1486 = dot(float3(_1438, _1439, _1440), float3((_1400 / _1482), (_1401 / _1482), (_1402 / _1482)));
            _1490 = sqrt((_1486 * _1486) + (_1447 * 2.0f));
            _1508 = (_1486 * 3.0f) + (_1446 * 2.0f);
            _1515 = (((_1409 + _1400) * ((_1403 * 0.7f) + 1.0f)) * _1490) / ((_1508 * _1409) + _1400);
            _1516 = (((_1410 + _1401) * ((_1404 * 0.7f) + 1.0f)) * _1490) / ((_1508 * _1410) + _1401);
            _1517 = (((_1411 + _1402) * ((_1405 * 0.7f) + 1.0f)) * _1490) / ((_1508 * _1411) + _1402);
            _1526 = _1448 - (((_1459 * (((_1403 * 4.0f) * _1406) + (_1424 * 2.0f))) * (1.0f - ((_1406 * 2.0f) / _1424))) / _1427);
            _1533 = _1448 - (((_1459 * (((_1404 * 4.0f) * _1407) + (_1425 * 2.0f))) * (1.0f - ((_1407 * 2.0f) / _1425))) / _1428);
            _1540 = _1448 - (((_1459 * (((_1405 * 4.0f) * _1408) + (_1426 * 2.0f))) * (1.0f - ((_1408 * 2.0f) / _1426))) / _1429);
            _1568 = exp2((((_1448 * _1448) * -0.5f) / _1447) * 1.442695f) * 0.7f;
            _1569 = ((((((_1409 * _1403) / _1427) + ((_1400 * _1403) / _1412)) * 4.3982296f) * exp2((((_1526 * _1526) * -0.5f) / ((_1515 * _1515) + _1447)) * 1.442695f)) + ((((_1386.x + _1366) * 0.25f) - _1366) * 6.2831855f)) * _1568;
            _1570 = ((((((_1410 * _1404) / _1428) + ((_1401 * _1404) / _1413)) * 4.3982296f) * exp2((((_1533 * _1533) * -0.5f) / ((_1516 * _1516) + _1447)) * 1.442695f)) + ((((_1389.x + _1367) * 0.25f) - _1367) * 6.2831855f)) * _1568;
            _1571 = ((((((_1411 * _1405) / _1429) + ((_1402 * _1405) / _1414)) * 4.3982296f) * exp2((((_1540 * _1540) * -0.5f) / ((_1517 * _1517) + _1447)) * 1.442695f)) + ((((_1392.x + _1368) * 0.25f) - _1368) * 6.2831855f)) * _1568;
            if (!(_1143 == 67)) {
              _1576 = max(0.1f, _1219);
            } else {
              _1576 = 1.0f;
            }
            _1590 = _1219;
            _1591 = _1223;
            _1592 = _1220;
            _1593 = _1221;
            _1594 = _1222;
            _1595 = _1143;
            _1596 = max(0.01f, ((_1576 * (_1237 - _1569)) + _1569));
            _1597 = max(0.01f, ((_1576 * (_1238 - _1570)) + _1570));
            _1598 = max(0.01f, ((_1576 * (_1239 - _1571)) + _1571));
          } else {
            _1213 = _1176;
            _1214 = _731;
            _1215 = _732;
            _1216 = _733;
            _1217 = _1177;
            _1219 = _1213;
            _1220 = _1214;
            _1221 = _1215;
            _1222 = _1216;
            _1223 = _1217;
            if (!(_renderParams.z > 0.0f)) {
              if (!(_renderParams2.y > 0.0f)) {
                _1235 = (half)(saturate((half)(_277 + 0.15002441h)));
              } else {
                _1235 = _277;
              }
            } else {
              _1235 = _277;
            }
            _1236 = float(_1235);
            _1237 = float(_307);
            _1238 = float(_308);
            _1239 = float(_309);
            _1240 = -0.0f - _1077;
            _1241 = -0.0f - _1078;
            _1242 = -0.0f - _1079;
            _1257 = _bevelParams.y;
            _1258 = dot(float3(_1220, _1221, _1222), float3(_1240, _1241, _1242));
            _1262 = _1240 - (_1258 * _1220);
            _1263 = _1241 - (_1258 * _1221);
            _1264 = _1242 - (_1258 * _1222);
            _1265 = dot(float3(_1262, _1263, _1264), float3(_1262, _1263, _1264));
            _1269 = rsqrt((_1265 * _1265) + 0.0001f) * _1265;
            _1277 = _1236 * _1236;
            _1281 = saturate(_variableRateShadingParams.z * _1277);  // [sem: expr_sat]
            _1284 = saturate(_variableRateShadingParams.w * _1277);  // [sem: expr_sat]
            _1285 = log2(_1237);
            _1286 = log2(_1238);
            _1287 = log2(_1239);
            _1291 = _1258 * 2.0f;
            _1292 = _1291 - _1257;
            _1303 = (1.3870968f - (_1269 * 0.516129f)) * sqrt(saturate((_1269 * 0.5f) + 0.5f));
            _1308 = 1.0f - sqrt(saturate(1.0f - (_1303 * _1303)));
            _1309 = _1308 * _1308;
            _1313 = 0.9534794f - ((_1309 * _1309) * (_1308 * 0.9534794f));
            _1314 = _1303 * 0.6451613f;
            _1318 = sqrt(1.0f - (_1314 * _1314)) * 0.5f;
            _1330 = ((_1313 * _1313) * (exp2((((_1292 * _1292) * -0.5f) / (_1281 * _1281)) * 1.442695f) / (_1281 * 2.5066283f))) * exp2(-5.741926f - (_1269 * 5.265837f));
            _1334 = _1291 - (_debugNormal.y * _1257);
            _1356 = ((exp2((((_1334 * _1334) * -0.5f) / (_1284 * _1284)) * 1.442695f) / (_1284 * 2.5066283f)) * 0.06511277f) * exp2((_1269 * 24.525816f) + -24.208424f);
            _1366 = min(0.0f, (-0.0f - ((_1330 * exp2(_1318 * _1285)) + (_1356 * exp2(log2(exp2(_1285)) * 0.8f)))));
            _1367 = min(0.0f, (-0.0f - ((_1330 * exp2(_1318 * _1286)) + (_1356 * exp2(log2(exp2(_1286)) * 0.8f)))));
            _1368 = min(0.0f, (-0.0f - ((_1330 * exp2(_1318 * _1287)) + (_1356 * exp2(log2(exp2(_1287)) * 0.8f)))));
            _1377 = saturate(abs(dot(float3(_1240, _1241, _1242), float3(_1220, _1221, _1222))));  // [sem: expr_sat]
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _1386 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1377, _1236, saturate(sqrt(exp2(_1285 * 1.5f)))), 0.0f);
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _1389 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1377, _1236, saturate(sqrt(exp2(_1286 * 1.5f)))), 0.0f);
            // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
            _1392 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1377, _1236, saturate(sqrt(exp2(_1287 * 1.5f)))), 0.0f);
            _1397 = min(0.99f, _1386.x);
            _1398 = min(0.99f, _1389.x);
            _1399 = min(0.99f, _1392.x);
            _1400 = min(0.99f, _1386.y);
            _1401 = min(0.99f, _1389.y);
            _1402 = min(0.99f, _1392.y);
            _1403 = _1397 * _1397;
            _1404 = _1398 * _1398;
            _1405 = _1399 * _1399;
            _1406 = _1400 * _1400;
            _1407 = _1401 * _1401;
            _1408 = _1402 * _1402;
            _1409 = _1406 * _1400;
            _1410 = _1407 * _1401;
            _1411 = _1408 * _1402;
            _1412 = 1.0f - _1403;
            _1413 = 1.0f - _1404;
            _1414 = 1.0f - _1405;
            _1424 = _1412 * _1412;
            _1425 = _1413 * _1413;
            _1426 = _1414 * _1414;
            _1427 = _1424 * _1412;
            _1428 = _1425 * _1413;
            _1429 = _1426 * _1414;
            _1437 = min(max(_1236, 0.18f), 0.6f);
            _1438 = _1437 * _1437;
            _1439 = _1438 * 0.25f;
            _1440 = _1438 * 4.0f;
            _1442 = (_1398 + _1397) + _1399;
            _1443 = _1397 / _1442;
            _1444 = _1398 / _1442;
            _1445 = _1399 / _1442;
            _1446 = dot(float3(_1438, _1439, _1440), float3(_1443, _1444, _1445));
            _1447 = _1446 * _1446;
            _1448 = asin(min(max(_1258, -1.0f), 1.0f));
            _1449 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_1443, _1444, _1445));
            _1459 = _1449 * _1449;
            _1482 = (_1401 + _1400) + _1402;
            _1486 = dot(float3(_1438, _1439, _1440), float3((_1400 / _1482), (_1401 / _1482), (_1402 / _1482)));
            _1490 = sqrt((_1486 * _1486) + (_1447 * 2.0f));
            _1508 = (_1486 * 3.0f) + (_1446 * 2.0f);
            _1515 = (((_1409 + _1400) * ((_1403 * 0.7f) + 1.0f)) * _1490) / ((_1508 * _1409) + _1400);
            _1516 = (((_1410 + _1401) * ((_1404 * 0.7f) + 1.0f)) * _1490) / ((_1508 * _1410) + _1401);
            _1517 = (((_1411 + _1402) * ((_1405 * 0.7f) + 1.0f)) * _1490) / ((_1508 * _1411) + _1402);
            _1526 = _1448 - (((_1459 * (((_1403 * 4.0f) * _1406) + (_1424 * 2.0f))) * (1.0f - ((_1406 * 2.0f) / _1424))) / _1427);
            _1533 = _1448 - (((_1459 * (((_1404 * 4.0f) * _1407) + (_1425 * 2.0f))) * (1.0f - ((_1407 * 2.0f) / _1425))) / _1428);
            _1540 = _1448 - (((_1459 * (((_1405 * 4.0f) * _1408) + (_1426 * 2.0f))) * (1.0f - ((_1408 * 2.0f) / _1426))) / _1429);
            _1568 = exp2((((_1448 * _1448) * -0.5f) / _1447) * 1.442695f) * 0.7f;
            _1569 = ((((((_1409 * _1403) / _1427) + ((_1400 * _1403) / _1412)) * 4.3982296f) * exp2((((_1526 * _1526) * -0.5f) / ((_1515 * _1515) + _1447)) * 1.442695f)) + ((((_1386.x + _1366) * 0.25f) - _1366) * 6.2831855f)) * _1568;
            _1570 = ((((((_1410 * _1404) / _1428) + ((_1401 * _1404) / _1413)) * 4.3982296f) * exp2((((_1533 * _1533) * -0.5f) / ((_1516 * _1516) + _1447)) * 1.442695f)) + ((((_1389.x + _1367) * 0.25f) - _1367) * 6.2831855f)) * _1568;
            _1571 = ((((((_1411 * _1405) / _1429) + ((_1402 * _1405) / _1414)) * 4.3982296f) * exp2((((_1540 * _1540) * -0.5f) / ((_1517 * _1517) + _1447)) * 1.442695f)) + ((((_1392.x + _1368) * 0.25f) - _1368) * 6.2831855f)) * _1568;
            if (!(_1143 == 67)) {
              _1576 = max(0.1f, _1219);
            } else {
              _1576 = 1.0f;
            }
            _1590 = _1219;
            _1591 = _1223;
            _1592 = _1220;
            _1593 = _1221;
            _1594 = _1222;
            _1595 = _1143;
            _1596 = max(0.01f, ((_1576 * (_1237 - _1569)) + _1569));
            _1597 = max(0.01f, ((_1576 * (_1238 - _1570)) + _1570));
            _1598 = max(0.01f, ((_1576 * (_1239 - _1571)) + _1571));
          }
        }
      }
    } else {
      _1176 = 0.0f;
      _1177 = _1144;
      if (_1151) {
        _1186 = _1176;
        _1189 = (_1097 * 2.0f) + -1.0f;
        _1190 = (_1098 * 2.0f) + -1.0f;
        _1192 = 1.0f - abs(_1189);
        _1193 = abs(_1190);
        _1194 = _1192 - _1193;
        if (!(_1194 >= 0.0f)) {
          _1205 = ((1.0f - _1193) * select((_1189 >= 0.0f), 1.0f, -1.0f));
          _1206 = (_1192 * select((_1190 >= 0.0f), 1.0f, -1.0f));
        } else {
          _1205 = _1189;
          _1206 = _1190;
        }
        _1208 = rsqrt(dot(float3(_1205, _1206, _1194), float3(_1205, _1206, _1194)));  // [sem: invLength]
        _1219 = _1186;
        _1220 = (_1208 * _1205);
        _1221 = (_1208 * _1206);
        _1222 = (_1208 * _1194);
        _1223 = 0.0h;
        if (!(_renderParams.z > 0.0f)) {
          if (!(_renderParams2.y > 0.0f)) {
            _1235 = (half)(saturate((half)(_277 + 0.15002441h)));
          } else {
            _1235 = _277;
          }
        } else {
          _1235 = _277;
        }
        _1236 = float(_1235);
        _1237 = float(_307);
        _1238 = float(_308);
        _1239 = float(_309);
        _1240 = -0.0f - _1077;
        _1241 = -0.0f - _1078;
        _1242 = -0.0f - _1079;
        _1257 = (((asfloat(_globalLightParams.z) * _1236) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(_276)));
        _1258 = dot(float3(_1220, _1221, _1222), float3(_1240, _1241, _1242));
        _1262 = _1240 - (_1258 * _1220);
        _1263 = _1241 - (_1258 * _1221);
        _1264 = _1242 - (_1258 * _1222);
        _1265 = dot(float3(_1262, _1263, _1264), float3(_1262, _1263, _1264));
        _1269 = rsqrt((_1265 * _1265) + 0.0001f) * _1265;
        _1277 = _1236 * _1236;
        _1281 = saturate(_variableRateShadingParams.z * _1277);  // [sem: expr_sat]
        _1284 = saturate(_variableRateShadingParams.w * _1277);  // [sem: expr_sat]
        _1285 = log2(_1237);
        _1286 = log2(_1238);
        _1287 = log2(_1239);
        _1291 = _1258 * 2.0f;
        _1292 = _1291 - _1257;
        _1303 = (1.3870968f - (_1269 * 0.516129f)) * sqrt(saturate((_1269 * 0.5f) + 0.5f));
        _1308 = 1.0f - sqrt(saturate(1.0f - (_1303 * _1303)));
        _1309 = _1308 * _1308;
        _1313 = 0.9534794f - ((_1309 * _1309) * (_1308 * 0.9534794f));
        _1314 = _1303 * 0.6451613f;
        _1318 = sqrt(1.0f - (_1314 * _1314)) * 0.5f;
        _1330 = ((_1313 * _1313) * (exp2((((_1292 * _1292) * -0.5f) / (_1281 * _1281)) * 1.442695f) / (_1281 * 2.5066283f))) * exp2(-5.741926f - (_1269 * 5.265837f));
        _1334 = _1291 - (_debugNormal.y * _1257);
        _1356 = ((exp2((((_1334 * _1334) * -0.5f) / (_1284 * _1284)) * 1.442695f) / (_1284 * 2.5066283f)) * 0.06511277f) * exp2((_1269 * 24.525816f) + -24.208424f);
        _1366 = min(0.0f, (-0.0f - ((_1330 * exp2(_1318 * _1285)) + (_1356 * exp2(log2(exp2(_1285)) * 0.8f)))));
        _1367 = min(0.0f, (-0.0f - ((_1330 * exp2(_1318 * _1286)) + (_1356 * exp2(log2(exp2(_1286)) * 0.8f)))));
        _1368 = min(0.0f, (-0.0f - ((_1330 * exp2(_1318 * _1287)) + (_1356 * exp2(log2(exp2(_1287)) * 0.8f)))));
        _1377 = saturate(abs(dot(float3(_1240, _1241, _1242), float3(_1220, _1221, _1222))));  // [sem: expr_sat]
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _1386 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1377, _1236, saturate(sqrt(exp2(_1285 * 1.5f)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _1389 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1377, _1236, saturate(sqrt(exp2(_1286 * 1.5f)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _1392 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_1377, _1236, saturate(sqrt(exp2(_1287 * 1.5f)))), 0.0f);
        _1397 = min(0.99f, _1386.x);
        _1398 = min(0.99f, _1389.x);
        _1399 = min(0.99f, _1392.x);
        _1400 = min(0.99f, _1386.y);
        _1401 = min(0.99f, _1389.y);
        _1402 = min(0.99f, _1392.y);
        _1403 = _1397 * _1397;
        _1404 = _1398 * _1398;
        _1405 = _1399 * _1399;
        _1406 = _1400 * _1400;
        _1407 = _1401 * _1401;
        _1408 = _1402 * _1402;
        _1409 = _1406 * _1400;
        _1410 = _1407 * _1401;
        _1411 = _1408 * _1402;
        _1412 = 1.0f - _1403;
        _1413 = 1.0f - _1404;
        _1414 = 1.0f - _1405;
        _1424 = _1412 * _1412;
        _1425 = _1413 * _1413;
        _1426 = _1414 * _1414;
        _1427 = _1424 * _1412;
        _1428 = _1425 * _1413;
        _1429 = _1426 * _1414;
        _1437 = min(max(_1236, 0.18f), 0.6f);
        _1438 = _1437 * _1437;
        _1439 = _1438 * 0.25f;
        _1440 = _1438 * 4.0f;
        _1442 = (_1398 + _1397) + _1399;
        _1443 = _1397 / _1442;
        _1444 = _1398 / _1442;
        _1445 = _1399 / _1442;
        _1446 = dot(float3(_1438, _1439, _1440), float3(_1443, _1444, _1445));
        _1447 = _1446 * _1446;
        _1448 = asin(min(max(_1258, -1.0f), 1.0f));
        _1449 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_1443, _1444, _1445));
        _1459 = _1449 * _1449;
        _1482 = (_1401 + _1400) + _1402;
        _1486 = dot(float3(_1438, _1439, _1440), float3((_1400 / _1482), (_1401 / _1482), (_1402 / _1482)));
        _1490 = sqrt((_1486 * _1486) + (_1447 * 2.0f));
        _1508 = (_1486 * 3.0f) + (_1446 * 2.0f);
        _1515 = (((_1409 + _1400) * ((_1403 * 0.7f) + 1.0f)) * _1490) / ((_1508 * _1409) + _1400);
        _1516 = (((_1410 + _1401) * ((_1404 * 0.7f) + 1.0f)) * _1490) / ((_1508 * _1410) + _1401);
        _1517 = (((_1411 + _1402) * ((_1405 * 0.7f) + 1.0f)) * _1490) / ((_1508 * _1411) + _1402);
        _1526 = _1448 - (((_1459 * (((_1403 * 4.0f) * _1406) + (_1424 * 2.0f))) * (1.0f - ((_1406 * 2.0f) / _1424))) / _1427);
        _1533 = _1448 - (((_1459 * (((_1404 * 4.0f) * _1407) + (_1425 * 2.0f))) * (1.0f - ((_1407 * 2.0f) / _1425))) / _1428);
        _1540 = _1448 - (((_1459 * (((_1405 * 4.0f) * _1408) + (_1426 * 2.0f))) * (1.0f - ((_1408 * 2.0f) / _1426))) / _1429);
        _1568 = exp2((((_1448 * _1448) * -0.5f) / _1447) * 1.442695f) * 0.7f;
        _1569 = ((((((_1409 * _1403) / _1427) + ((_1400 * _1403) / _1412)) * 4.3982296f) * exp2((((_1526 * _1526) * -0.5f) / ((_1515 * _1515) + _1447)) * 1.442695f)) + ((((_1386.x + _1366) * 0.25f) - _1366) * 6.2831855f)) * _1568;
        _1570 = ((((((_1410 * _1404) / _1428) + ((_1401 * _1404) / _1413)) * 4.3982296f) * exp2((((_1533 * _1533) * -0.5f) / ((_1516 * _1516) + _1447)) * 1.442695f)) + ((((_1389.x + _1367) * 0.25f) - _1367) * 6.2831855f)) * _1568;
        _1571 = ((((((_1411 * _1405) / _1429) + ((_1402 * _1405) / _1414)) * 4.3982296f) * exp2((((_1540 * _1540) * -0.5f) / ((_1517 * _1517) + _1447)) * 1.442695f)) + ((((_1392.x + _1368) * 0.25f) - _1368) * 6.2831855f)) * _1568;
        if (!(_1143 == 67)) {
          _1576 = max(0.1f, _1219);
        } else {
          _1576 = 1.0f;
        }
        _1590 = _1219;
        _1591 = _1223;
        _1592 = _1220;
        _1593 = _1221;
        _1594 = _1222;
        _1595 = _1143;
        _1596 = max(0.01f, ((_1576 * (_1237 - _1569)) + _1569));
        _1597 = max(0.01f, ((_1576 * (_1238 - _1570)) + _1570));
        _1598 = max(0.01f, ((_1576 * (_1239 - _1571)) + _1571));
      } else {
        _1213 = _1176;
        _1214 = _731;
        _1215 = _732;
        _1216 = _733;
        _1217 = _1177;
        _1590 = _1213;
        _1591 = _1217;
        _1592 = _1214;
        _1593 = _1215;
        _1594 = _1216;
        _1595 = _1143;
        _1596 = 0.0f;
        _1597 = 0.0f;
        _1598 = 0.0f;
      }
    }
    _1605 = -0.0f - min(0.0f, (-0.0f - ((((float(_935.x) * _930) + (float(_946.x) * _931)) + (float(_960.x) * _932)) + (float(_973.x) * _933))));
    _1606 = -0.0f - min(0.0f, (-0.0f - ((((float(_935.y) * _930) + (float(_946.y) * _931)) + (float(_960.y) * _932)) + (float(_973.y) * _933))));
    _1607 = -0.0f - min(0.0f, (-0.0f - ((((float(_935.z) * _930) + (float(_946.z) * _931)) + (float(_960.z) * _932)) + (float(_973.z) * _933))));
    half2 _1609 = __3__36__0__0__g_sceneAO.Load(int3(_524, _525, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    half2 _1616 = __3__36__0__0__g_sceneAO.Load(int3(_945, _525, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    half2 _1625 = __3__36__0__0__g_sceneAO.Load(int3(_524, _959, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    half2 _1634 = __3__36__0__0__g_sceneAO.Load(int3(_945, _959, 0));  // [sem: _3__36__0__0__g_sceneAO_load]
    _1641 = (((float(_1616.x) * _931) + (float(_1609.x) * _930)) + (float(_1625.x) * _932)) + (float(_1634.x) * _933);
    if ((uint)_1595 > (uint)11) {
      _1648 = ((uint)_1595 < (uint)19);
      if (!((uint)_1595 < (uint)20)) {
        _1651 = _1648;
        _1654 = _1651;
        _1655 = (_1595 == 107);
      } else {
        _1654 = _1648;
        _1655 = true;
      }
    } else {
      if (!((uint)_1595 > (uint)10)) {
        _1651 = false;
        _1654 = _1651;
        _1655 = (_1595 == 107);
      } else {
        _1654 = false;
        _1655 = true;
      }
    }
    _1660 = (_1595 == 65);
    _1661 = _1660 || (_1654 || ((_1595 == 96) || _1655));
    _1663 = select(_1661, float(_1591), 0.0f);
    _1666 = ((uint)(_1595 & 24) > (uint)23);
    if (_1666) {
      _1668 = (_1595 == 29);
      if (_1668) {
        _1673 = float(saturate(_277));
      } else {
        _1673 = 0.0f;
      }
      _1675 = (uint)((half)(_276 * 255.0h));
      if (_185) {
        _1684 = select(((_1675 & 128) != 0), 1.0f, 0.0f);
        _1685 = (((float)((uint)((uint)(_1675 & 127)))) * 0.007874016f);
      } else {
        _1684 = 0.0f;
        _1685 = 0.0f;
      }
      _1686 = half(_1685);
      _1690 = (_1686 > 0.99902344h);
      _1695 = _1686;
      _1696 = (half)(select(((_1595 == 24) || _1668), 0.010002136f, _277));
      _1697 = _1684;
      _1698 = (half)(select(_1690, 1.0f, _307));
      _1699 = (half)(select(_1690, 1.0f, _308));
      _1700 = (half)(select(_1690, 1.0f, _309));
      _1701 = _1673;
    } else {
      _1695 = (half)(select(_1661, 0.0f, _1591));
      _1696 = _277;
      _1697 = 0.0f;
      _1698 = _307;
      _1699 = _308;
      _1700 = _309;
      _1701 = 0.0f;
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
      float3 _rndx_fcBaseColor = float3(float(_1698), float(_1699), float(_1700));
      half4 _rndx_fcShadow = __3__36__0__0__g_sceneShadowColor.Load(int3(_99, _101, 0));
      float _rndx_fcShadowVis = saturate(dot(float3(_rndx_fcShadow.xyz), float3(0.2126f, 0.7152f, 0.0722f)));
      float3 _rndx_fcCorrected = FoliageColorCorrect(_rndx_fcBaseColor, _sunDirection.xyz, _rndx_fcShadowVis, float3(1.0f, 1.0f, 1.0f));
      float3 _rndx_fscColor = FoliageSelectiveColor(_rndx_fcCorrected);
      _1698 = half(_rndx_fscColor.x);
      _1699 = half(_rndx_fscColor.y);
      _1700 = half(_rndx_fscColor.z);
    }
    // RenoDX: <<< [Patch: FoliageColorCorrect]
    _1702 = _1595 & -2;
    _1703 = (_1702 == 66);
    _1704 = (_1595 == 53);
    _1705 = _1704 || _1703;
    _1706 = -0.0f - _1077;
    _1707 = -0.0f - _1078;
    _1708 = -0.0f - _1079;
    _1709 = dot(float3(_1706, _1707, _1708), float3(_731, _732, _733));
    if (_1705) {
      _1713 = abs(_1709);
    } else {
      _1713 = _1709;
    }
    _1714 = saturate(_1713);  // [sem: _1713_sat]
    _1715 = _115.x & 128;  // [sem: _3__36__0__0__g_stencil_load_derived]
    _1716 = (_1715 == 0);
    if (_1716) {
      if ((uint)_117 > (uint)51) {
        if (!(((_115.x & 125) == 105) || ((uint)_117 < (uint)68))) {
          _1736 = (_117 == 98);
        } else {
          _1736 = true;
        }
      } else {
        if ((uint)_117 > (uint)10) {
          if ((uint)_117 < (uint)20) {
            if (_207 == 14) {
              _1736 = (_117 == 98);
            } else {
              _1736 = true;
            }
          } else {
            if (!((_115.x & 125) == 105)) {
              _1736 = (_117 == 98);
            } else {
              _1736 = true;
            }
          }
        } else {
          _1736 = (_117 == 98);
        }
      }
    } else {
      _1736 = true;
    }
    [branch]
    if (_1666) {
      _1745 = (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(_99, _101, 0)))).x) & 16777215)))) * 5.960465e-08f);
    } else {
      _1745 = _112.x;
    }
    _1773 = mad((_projToPrevProj[3].z), _1745, mad((_projToPrevProj[3].y), _1035, ((_projToPrevProj[3].x) * _1033))) + (_projToPrevProj[3].w);
    if (_1736) {
      _1780 = __3__36__0__0__g_velocity.Load(int3(_99, _101, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1786 = (_1780.x * 2.0f);
      _1787 = (_1780.y * 2.0f);
    } else {
      _1786 = (((mad((_projToPrevProj[0].z), _1745, mad((_projToPrevProj[0].y), _1035, ((_projToPrevProj[0].x) * _1033))) + (_projToPrevProj[0].w)) / _1773) - _1033);
      _1787 = (((mad((_projToPrevProj[1].z), _1745, mad((_projToPrevProj[1].y), _1035, ((_projToPrevProj[1].x) * _1033))) + (_projToPrevProj[1].w)) / _1773) - _1035);
    }
    _1789 = _nearFarProj.x / max(1e-07f, _1745);
    _1792 = (_1786 * 0.5f) + _109;
    _1793 = _110 - (_1787 * 0.5f);
    _1801 = select((((_1792 < 0.0f) || (_1792 > 1.0f)) || ((_1793 < 0.0f) || (_1793 > 1.0f))), 1.0f, 0.0f);
    _1807 = (_bufferSizeAndInvSize.x * _1792) + -0.5f;
    _1808 = (_bufferSizeAndInvSize.y * _1793) + -0.5f;
    _1811 = (int)(floor(_1807));
    _1812 = (int)(floor(_1808));
    _1813 = (float)((int)(_1811));
    _1814 = (float)((int)(_1812));
    _1819 = (_1813 + 0.5f) * _bufferSizeAndInvSize.z;
    _1820 = (_1814 + 0.5f) * _bufferSizeAndInvSize.w;
    _1822 = __3__36__0__0__g_depthOpaquePrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1819, _1820));  // [sem: _3__36__0__0__g_depthOpaquePrev_gather]
    _1845 = mad(((uint)((uint)(_1822.w)) >> 24), 16777216, mad(((uint)((uint)(_1822.z)) >> 24), 65536, mad(((uint)((uint)(_1822.y)) >> 24), 256, ((uint)((uint)(_1822.x)) >> 24))));
    if (_1716) {
      if ((uint)_117 > (uint)51) {
        if (!((_117 == 98) || (((_115.x & 125) == 105) || ((uint)_117 < (uint)68)))) {
          _1875 = dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z));
        } else {
          _1875 = 0.0f;
        }
      } else {
        if ((uint)_117 > (uint)10) {
          if ((uint)_117 < (uint)20) {
            if (_207 == 14) {
              _1875 = dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z));
            } else {
              _1875 = 0.0f;
            }
          } else {
            if (!((_115.x & 125) == 105)) {
              _1875 = dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z));
            } else {
              _1875 = 0.0f;
            }
          }
        } else {
          _1875 = dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z));
        }
      }
    } else {
      _1875 = 0.0f;
    }
    _1883 = _screenPercentage.x * 2.0f;
    _1884 = _1883 * abs(_109 + -0.5f);
    _1885 = _screenPercentage.y * 2.0f;
    _1886 = _1885 * abs(_110 + -0.5f);
    _1890 = sqrt(dot(float2(_1884, _1886), float2(_1884, _1886)) + 1.0f) * _1789;
    _1907 = _1883 * abs(_1792 + -0.5f);
    _1908 = _1885 * abs(_1793 + -0.5f);
    _1911 = sqrt(dot(float2(_1907, _1908), float2(_1907, _1908)) + 1.0f);
    _1926 = _638 || ((uint)((int)(_1595) + (int)(-97)) < (uint)2);
    _1928 = _1789 * _1789;
    _1930 = (_1928 * select(_1926, 0.5f, 0.2f)) + 1.0f;
    _1934 = ((uint)((int)(_1595) + (int)(-52)) < (uint)16);
    if (_1934) {
      _1953 = (1000.0f - (saturate((float)((bool)((sqrt(((_diffViewPosAccurate.x * _diffViewPosAccurate.x) + (_diffViewPosAccurate.y * _diffViewPosAccurate.y)) + (_diffViewPosAccurate.z * _diffViewPosAccurate.z)) * 50.0f) > 1.0f))) * 875.0f));
    } else {
      _1953 = 50.0f;
    }
    _1959 = select(_1934, 0.0f, ((_temporalReprojectionParams.y * 0.1f) * max(0.0f, (_1789 + -1.0f))));
    _1964 = max(0.0f, (abs(_1890 - (_1911 * ((_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_1822.x & 16777215)))) * 5.960465e-08f))) - _1875))) - _1959));
    _1965 = max(0.0f, (abs(_1890 - (_1911 * ((_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_1822.y & 16777215)))) * 5.960465e-08f))) - _1875))) - _1959));
    _1966 = max(0.0f, (abs(_1890 - (_1911 * ((_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_1822.z & 16777215)))) * 5.960465e-08f))) - _1875))) - _1959));
    _1967 = max(0.0f, (abs(_1890 - (_1911 * ((_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_1822.w & 16777215)))) * 5.960465e-08f))) - _1875))) - _1959));
    _1968 = _1964 * _1964;
    _1969 = _1965 * _1965;
    _1970 = _1966 * _1966;
    _1971 = _1967 * _1967;
    _1973 = (-1.442695f / ((_1928 * 0.1f) + 1.0f)) * select(_1926, 0.2f, _1953);
    _1986 = select((_1968 > _1930), 0.0f, exp2(_1973 * _1968));
    _1987 = select((_1969 > _1930), 0.0f, exp2(_1969 * _1973));
    _1988 = select((_1970 > _1930), 0.0f, exp2(_1970 * _1973));
    _1989 = select((_1971 > _1930), 0.0f, exp2(_1971 * _1973));
    if (!_1666) {
      _1991 = _1845 & 127;
      _1992 = _1845 & 32512;
      _1993 = _1845 & 8323072;
      _1994 = _1845 & 2130706432;
      _2016 = ((uint)((int)(_1991) + (int)(-52)) < (uint)16);
      _2018 = ((uint)((uint)(_1845)) >> 8) & 127;
      _2020 = ((uint)((int)(_2018) + (int)(-52)) < (uint)16);
      _2022 = ((uint)((uint)(_1845)) >> 16) & 127;
      _2024 = ((uint)((int)(_2022) + (int)(-52)) < (uint)16);
      _2026 = ((uint)((uint)(_1845)) >> 24) & 127;
      _2028 = ((uint)((int)(_2026) + (int)(-52)) < (uint)16);
      _2041 = ((uint)((int)(_117) + (int)(-52)) < (uint)16);
      _2043 = (_1715 != 0) || _2041;
      _2052 = (_1595 == 6);
      _2074 = ((uint)((int)(_1595) + (int)(-105)) < (uint)3);
      _2132 = (_1986 * ((float)((bool)((_675 || ((_1991 != 53) && ((_1845 & 126) != 66))) && (!((_2043 ^ (((_1845 & 128) != 0) || _2016)) || ((_2052 ^ (_1991 == 6)) || ((_2041 ^ _2016) || (_2074 ^ ((_1991 == 107) || ((uint)((int)(_1991) + (int)(-105)) < (uint)2)))))))))));
      _2133 = (_1987 * ((float)((bool)((_675 || ((_1992 != 13568) && ((_1845 & 32256) != 16896))) && (!((_2043 ^ (((_1845 & 32768) != 0) || _2020)) || ((_2052 ^ (_1992 == 1536)) || ((_2041 ^ _2020) || (_2074 ^ (((_1845 & 32000) == 26880) || (_1992 == 27136)))))))))));
      _2134 = (_1988 * ((float)((bool)((_675 || ((_1993 != 3473408) && ((_1845 & 8257536) != 4325376))) && (!((_2043 ^ (((_1845 & 8388608) != 0) || _2024)) || ((_2052 ^ (_1993 == 393216)) || ((_2041 ^ _2024) || (_2074 ^ (((_1845 & 8192000) == 6881280) || (_1993 == 6946816)))))))))));
      _2135 = (_1989 * ((float)((bool)((_675 || ((_1994 != 889192448) && ((_1845 & 2113929216) != 1107296256))) && (!((_2043 ^ (((int)_1845 < (int)0) || _2028)) || ((_2052 ^ (_1994 == 100663296)) || ((_2041 ^ _2028) || (_2074 ^ (((_1845 & 2097152000) == 1761607680) || (_1994 == 1778384896)))))))))));
      _2136 = ((int)(uint)((int)(((_1994 == 671088640) || ((uint)((int)(_2026) + (int)(-12)) < (uint)9)) || (((_1993 == 2621440) || ((uint)((int)(_2022) + (int)(-12)) < (uint)9)) || (((_1991 == 40) || ((uint)((int)(_1991) + (int)(-12)) < (uint)9)) || ((_1992 == 10240) || ((uint)((int)(_2018) + (int)(-12)) < (uint)9)))))));
    } else {
      _2132 = _1986;
      _2133 = _1987;
      _2134 = _1988;
      _2135 = _1989;
      _2136 = 0;
    }
    _2138 = __3__36__0__0__g_sceneNormalPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(_1819, _1820));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather]
    _2157 = min(1.0f, ((((float)((uint)((uint)(_2138.w & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2158 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2138.w)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2159 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2138.w)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2161 = rsqrt(dot(float3(_2157, _2158, _2159), float3(_2157, _2158, _2159)));  // [sem: invLength]
    _2166 = saturate(dot(float3(_731, _732, _733), float3((_2161 * _2157), (_2161 * _2158), (_2161 * _2159))));  // [sem: expr_sat]
    _2181 = min(1.0f, ((((float)((uint)((uint)(_2138.z & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2182 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2138.z)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2183 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2138.z)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2185 = rsqrt(dot(float3(_2181, _2182, _2183), float3(_2181, _2182, _2183)));  // [sem: invLength]
    _2190 = saturate(dot(float3(_731, _732, _733), float3((_2185 * _2181), (_2185 * _2182), (_2185 * _2183))));  // [sem: expr_sat]
    _2205 = min(1.0f, ((((float)((uint)((uint)(_2138.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2206 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2138.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2207 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2138.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2209 = rsqrt(dot(float3(_2205, _2206, _2207), float3(_2205, _2206, _2207)));  // [sem: invLength]
    _2214 = saturate(dot(float3(_731, _732, _733), float3((_2209 * _2205), (_2209 * _2206), (_2209 * _2207))));  // [sem: expr_sat]
    _2229 = min(1.0f, ((((float)((uint)((uint)(_2138.y & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2230 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2138.y)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2231 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_2138.y)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormalPrev_gather_derived]
    _2233 = rsqrt(dot(float3(_2229, _2230, _2231), float3(_2229, _2230, _2231)));  // [sem: invLength]
    _2238 = saturate(dot(float3(_731, _732, _733), float3((_2233 * _2229), (_2233 * _2230), (_2233 * _2231))));  // [sem: expr_sat]
    _2241 = select((_1704 || (_1703 || _1926)), 0.01f, 1.0f);
    _2258 = _1807 - _1813;
    _2259 = _1808 - _1814;
    _2260 = 1.0f - _2258;
    _2261 = 1.0f - _2259;
    _2266 = (_2260 * _2259) * _2132;
    _2268 = (_2259 * _2258) * _2133;
    _2270 = (_2261 * _2258) * _2134;
    _2272 = (_2261 * _2260) * _2135;
    _2274 = saturate(select(_1666, 1.0f, (pow(_2214, _2241))) * _2266);  // [sem: expr_sat]
    _2275 = saturate(select(_1666, 1.0f, (pow(_2238, _2241))) * _2268);  // [sem: expr_sat]
    _2276 = saturate(select(_1666, 1.0f, (pow(_2190, _2241))) * _2270);  // [sem: expr_sat]
    _2277 = saturate(select(_1666, 1.0f, (pow(_2166, _2241))) * _2272);  // [sem: expr_sat]
    _2280 = asint(__3__37__0__0__g_structureCounterBuffer.Load(8));
    _2281 = WaveReadLaneFirst(_2280);
    [branch]
    if (!(_2281 == 0)) {
      _2289 = (((uint)(__3__36__0__0__g_tiledManyLightsMasks.Load(int3(((int)(_99) >> 5), ((int)(_101) >> 5), 0)))).x) & 4;
      _2291 = (uint)((uint)(_2289)) >> 2;
      if (!(_2289 == 0)) {
        _2299 = max((saturate(dot(float3(_1605, _1606, _1607), float3(0.212671f, 0.71516f, 0.072169f)) * 0.01f) * 0.875f), _1801);
        _2300 = _2291;
      } else {
        _2299 = _1801;
        _2300 = _2291;
      }
    } else {
      _2299 = _1801;
      _2300 = 0;
    }
    // [sem: expr_sat]
    _2310 = saturate(max(_2299, (((_environmentLightingHistory[1].w) + _temporalReprojectionParams.w) + _renderParams.y)));
    _2311 = (uint)((uint)(_1812)) + (uint)(1);
    half4 _2313 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1811, _2311, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2318 = (uint)((uint)(_1811)) + (uint)(1);
    half4 _2319 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_2318, _2311, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    half4 _2324 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_2318, _1812, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    half4 _2329 = __3__36__0__0__g_diffuseResultPrev.Load(int3(_1811, _1812, 0));  // [sem: _3__36__0__0__g_diffuseResultPrev_load]
    _2334 = dot(float4(_2274, _2275, _2276, _2277), float4(1.0f, 1.0f, 1.0f, 1.0f));
    // [sem: expr_sat]
    _2343 = saturate(dot(float4(_2274, _2275, _2276, _2277), float4(float(_2313.w), float(_2319.w), float(_2324.w), float(_2329.w))) * (1.0f / max(1.0f, _2334)));
    _2348 = sqrt((_1787 * _1787) + (_1786 * _1786)) * 50.0f;
    if (_1934) {
      _2357 = saturate(1.0f - _2348);  // [sem: expr_sat]
    } else {
      _2357 = (1.0f - (saturate(_2348) * 0.5f));  // [sem: expr_sat]
    }
    _2361 = max(1.0f, (_bufferSizeAndInvSize.w * 2160.0f));
    _2364 = min(31.0f, ((_2357 * 15.0f) * _2361));
    _2365 = (_1595 == 29);
    if (_2365) {
      _2369 = min(2.0f, _2364);
    } else {
      _2369 = _2364;
    }
    _2370 = (_1595 == 24);
    _2371 = select(_2370, 1.0f, _2343);
    _2374 = __3__36__0__0__g_manyLightsMoments.SampleLevel(__3__40__0__0__g_sampler, float2(_109, _110), 0.0f);  // [sem: _3__36__0__0__g_manyLightsMoments_sampleLod]
    _2379 = saturate(_2374.w);  // [sem: expr_sat]
    _2381 = 1.0f / max(1e-06f, _2334);
    _2383 = _2381 * _2274;
    _2384 = _2381 * _2275;
    _2385 = _2381 * _2276;
    _2386 = _2381 * _2277;
    if (!((_2381 * _2334) == 0.0f)) {
      // [sem: expr_sat]
      _2401 = saturate(saturate(max(_2310, (1.0f / ((saturate((_2371 * _2371) * 4.0f) * _2369) + 1.0f))) + _renderParams.z));
    } else {
      _2401 = 1.0f;  // [sem: expr_sat]
    }
    _2443 = 1.0f / _exposure4.x;
    _2460 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2386 * float(_2329.x)) + ((_2385 * float(_2324.x)) + ((_2383 * float(_2313.x)) + (_2384 * float(_2319.x))))))) * _exposure4.y)))));
    _2461 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2386 * float(_2329.y)) + ((_2385 * float(_2324.y)) + ((_2383 * float(_2313.y)) + (_2384 * float(_2319.y))))))) * _exposure4.y)))));
    _2462 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, (-0.0f - (min(0.0f, (-0.0f - ((_2386 * float(_2329.z)) + ((_2385 * float(_2324.z)) + ((_2383 * float(_2313.z)) + (_2384 * float(_2319.z))))))) * _exposure4.y)))));
    if (_renderParams.y == 0.0f) {
      if (_1703) {
        _2493 = _2460;
        _2494 = _2461;
        _2495 = _2462;
        _2496 = _2401;
        _2500 = _2493;
        _2501 = _2494;
        _2502 = _2495;
        _2503 = _2496;
        _2504 = saturate(_2343 + 0.0625f);  // [sem: expr_sat]
      } else {
        if (!_1704) {
          _2467 = dot(float3(_2460, _2461, _2462), float3(0.212671f, 0.71516f, 0.072169f));
          _2483 = ((min(_2467, _2374.y) / max(1e-06f, _2467)) * _2379) + saturate(1.0f - _2379);
          _2488 = saturate(((_2379 * 0.5f) * saturate(((_2374.x - _2467) * 2.0f) / max(1e-06f, _2374.x))) + _2401);  // [sem: expr_sat]
          _2489 = (_2483 * _2460);
          _2490 = (_2483 * _2461);
          _2491 = (_2483 * _2462);
        } else {
          _2488 = _2401;  // [sem: expr_sat]
          _2489 = _2460;
          _2490 = _2461;
          _2491 = _2462;
        }
        if (!_2370) {
          _2493 = _2489;
          _2494 = _2490;
          _2495 = _2491;
          _2496 = _2488;
          _2500 = _2493;
          _2501 = _2494;
          _2502 = _2495;
          _2503 = _2496;
          _2504 = saturate(_2343 + 0.0625f);  // [sem: expr_sat]
        } else {
          _2500 = _2489;
          _2501 = _2490;
          _2502 = _2491;
          _2503 = _2488;
          _2504 = 0.0f;  // [sem: expr_sat]
        }
      }
    } else {
      _2488 = _2401;  // [sem: expr_sat]
      _2489 = _2460;
      _2490 = _2461;
      _2491 = _2462;
      if (!_2370) {
        _2493 = _2489;
        _2494 = _2490;
        _2495 = _2491;
        _2496 = _2488;
        _2500 = _2493;
        _2501 = _2494;
        _2502 = _2495;
        _2503 = _2496;
        _2504 = saturate(_2343 + 0.0625f);  // [sem: expr_sat]
      } else {
        _2500 = _2489;
        _2501 = _2490;
        _2502 = _2491;
        _2503 = _2488;
        _2504 = 0.0f;  // [sem: expr_sat]
      }
    }
    _2511 = (_2503 * (_1605 - _2500)) + _2500;
    _2512 = (_2503 * (_1606 - _2501)) + _2501;
    _2513 = (_2503 * (_1607 - _2502)) + _2502;
    __3__38__0__1__g_diffuseResultUAV[int2(_99, _101)] = float4((half)(half(_2511)), (half)(half(_2512)), (half)(half(_2513)), (half)(half(_2504)));
    _2520 = float(_1698);
    _2521 = float(_1699);
    _2522 = float(_1700);
    if (_1595 == 52) {
      _2529 = saturate(((_2521 + _2520) + _2522) * 1.2f);  // [sem: expr_sat]
    } else {
      _2529 = 1.0f;  // [sem: expr_sat]
    }
    _2530 = float(_1695);
    _2536 = (0.7f / min(max(max(max(_2520, _2521), _2522), 0.01f), 0.7f)) * _2529;
    _2546 = (((_2536 * _2520) + -0.04f) * _2530) + 0.04f;
    _2547 = (((_2536 * _2521) + -0.04f) * _2530) + 0.04f;
    _2548 = (((_2536 * _2522) + -0.04f) * _2530) + 0.04f;
    _2549 = select(_1666, 1.0f, ((((float(_1616.y) * _931) + (float(_1609.y) * _930)) + (float(_1625.y) * _932)) + (float(_1634.y) * _933)));
    if (!_1666) {
      _2554 = saturate(1.0f - _1641);  // [sem: expr_sat]
    } else {
      _2554 = 1.0f;  // [sem: expr_sat]
    }
    _2558 = (_1595 == 98) || (_1702 == 96);
    if (!_2558) {
      bool __branch_chain_2559;
      if ((uint)((int)(_1595) + (int)(-105)) < (uint)2) {
        _2566 = _185;
        __branch_chain_2559 = true;
      } else {
        if (!((uint)((int)(_1595) + (int)(-11)) < (uint)9)) {
          _2566 = false;
          __branch_chain_2559 = true;
        } else {
          _2609 = 0.0h;
          _2610 = _1595;
          _2611 = 0.0f;
          _2612 = 0.0f;
          _2613 = 0.0f;
          __branch_chain_2559 = false;
        }
      }
      if (__branch_chain_2559) {
        _2568 = (_1595 == 107) || _2566;
        _2571 = select(_2568, 0.0f, _1695);
        if (_2568 || (!_1660)) {
          if (!(_1595 == 33)) {
            if (_1595 == 54) {
              if (!((((int)((uint)((_1099 * 255.0f) + 0.5f))) & 112) == 0)) {
                _2594 = (uint)((_1099 * 255.0f) + 0.5f);
                _2596 = ((uint)((uint)(_2594)) >> 4) & 7;
                if (!(_2596 == 0)) {
                  _2603 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_2596) + (int)(1)))];
                  _2609 = _2571;
                  _2610 = _1595;
                  _2611 = min((1.0f - _2603.y), _2603.x);
                  _2612 = (((float)((uint)((uint)(_2594 & 15)))) * 0.06666667f);
                  _2613 = _2603.x;
                } else {
                  _2609 = _2571;
                  _2610 = _1595;
                  _2611 = 0.0f;
                  _2612 = 0.0f;
                  _2613 = 0.0f;
                }
              } else {
                _2609 = _2571;
                _2610 = 52;
                _2611 = 0.0f;
                _2612 = 0.0f;
                _2613 = 0.0f;
              }
            } else {
              if (_1595 == 55) {
                _2609 = _2571;
                _2610 = select(((((int)((uint)((_1099 * 255.0f) + 0.5f))) & 127) == 0), 52, 55);
                _2611 = 0.0f;
                _2612 = 0.0f;
                _2613 = 0.0f;
              } else {
                _2609 = _2571;
                _2610 = _1595;
                _2611 = 0.0f;
                _2612 = 0.0f;
                _2613 = 0.0f;
              }
            }
          } else {
            _2594 = (uint)((_1099 * 255.0f) + 0.5f);
            _2596 = ((uint)((uint)(_2594)) >> 4) & 7;
            if (!(_2596 == 0)) {
              _2603 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_2596) + (int)(1)))];
              _2609 = _2571;
              _2610 = _1595;
              _2611 = min((1.0f - _2603.y), _2603.x);
              _2612 = (((float)((uint)((uint)(_2594 & 15)))) * 0.06666667f);
              _2613 = _2603.x;
            } else {
              _2609 = _2571;
              _2610 = _1595;
              _2611 = 0.0f;
              _2612 = 0.0f;
              _2613 = 0.0f;
            }
          }
        } else {
          _2609 = 0.0h;
          _2610 = 65;
          _2611 = 0.0f;
          _2612 = 0.0f;
          _2613 = 0.0f;
        }
      }
    } else {
      _2609 = 0.0h;
      _2610 = _1595;
      _2611 = 0.0f;
      _2612 = 0.0f;
      _2613 = 0.0f;
    }
    _2614 = float(_1696);
    _2615 = max(0.1f, _2614);
    _2619 = (_1074 * _1074) + (_1072 * _1072);
    _2622 = sqrt(_2619 + (_1073 * _1073)) * 2.0f;
    [branch]
    if (_1696 < 0.099975586h) {
      _2631 = ((__3__36__0__0__g_specularRayHitDistance.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_109, _110), 0.0f)).x);
    } else {
      _2631 = min(1000.0f, _2622);
    }
    _2635 = _nearFarProj.x / (_2631 + _121);
    _2653 = mad((_projToPrevProj[0].y), _1035, ((_projToPrevProj[0].x) * _1033));
    _2657 = mad((_projToPrevProj[1].y), _1035, ((_projToPrevProj[1].x) * _1033));
    _2661 = mad((_projToPrevProj[3].y), _1035, ((_projToPrevProj[3].x) * _1033));
    _2663 = mad((_projToPrevProj[3].z), _2635, _2661) + (_projToPrevProj[3].w);
    _2671 = mad((_projToPrevProj[3].z), _112.x, _2661) + (_projToPrevProj[3].w);
    _2672 = (mad((_projToPrevProj[0].z), _112.x, _2653) + (_projToPrevProj[0].w)) / _2671;
    _2673 = (mad((_projToPrevProj[1].z), _112.x, _2657) + (_projToPrevProj[1].w)) / _2671;
    _2674 = _2672 - _1033;
    _2675 = _2673 - _1035;
    _2676 = ((mad((_projToPrevProj[0].z), _2635, _2653) + (_projToPrevProj[0].w)) / _2663) - _2672;
    _2677 = ((mad((_projToPrevProj[1].z), _2635, _2657) + (_projToPrevProj[1].w)) / _2663) - _2673;
    _2686 = _2610 & -2;
    _2689 = (_2610 == 29);
    _2691 = select((_2689 || ((_2686 == 24) || (_renderParams.y > 0.0f))), 1.0f, _2549);
    _2692 = _2691 * ((((_994.x * _931) + (_987.x * _930)) + (_1004.x * _932)) + (_1014.x * _933));
    _2693 = _2691 * ((((_994.y * _931) + (_987.y * _930)) + (_1004.y * _932)) + (_1014.y * _933));
    _2694 = _2691 * ((((_994.z * _931) + (_987.z * _930)) + (_1004.z * _932)) + (_1014.z * _933));
    _2695 = float(_2609);
    _2700 = min(max((_cavityParams.y + -1.0f), 0.0f), 2.0f);
    // [sem: expr_sat]
    _2726 = saturate(saturate(1.0f - (((_2695 * _121) / max(0.001f, _1714)) * 0.001f)) * 1.25f) * saturate(((((-0.05f - (_2700 * 0.075f)) + max(0.02f, _2614)) + (saturate(_121 * 0.025f) * 0.1f)) * min(max((_121 + 1.0f), 5.0f), 50.0f)) * (1.0f - (saturate(_2695) * 0.75f)));
    if (_2610 == 64) {
      _2735 = ((saturate(_121 * 0.25f) * (_2726 + -0.39990234f)) + 0.39990234f);
    } else {
      _2735 = _2726;
    }
    _2737 = (_2700 * 16.0f) + 16.0f;
    _2743 = select((_2700 > 1.0f), 0.0f, saturate((1.0f / _2737) * (_121 - _2737)));
    if (_2610 == 105) {
      _2754 = 1.0f;
      _2758 = select((_2610 == 65), 0.0f, _2754);
    } else {
      if (!((uint)(_2610 & 24) > (uint)23)) {
        _2754 = select((_2610 == 107), 1.0f, ((_2743 + _2735) - (_2743 * _2735)));
        _2758 = select((_2610 == 65), 0.0f, _2754);
      } else {
        _2758 = 0.0f;
      }
    }
    _2764 = saturate(_121 * 0.0625f);  // [sem: expr_sat]
    // [sem: expr_sat]
    _2768 = saturate(1.0f - (select((_lightingParams.y == 0.0f), 0.0f, _2758) * _2764)) * saturate(sqrt((_2677 * _2677) + (_2676 * _2676)));
    if ((uint)_2610 > (uint)51) {
      if ((uint)_2610 < (uint)68) {
        if ((_2610 == 53) || (_2686 == 66)) {
          _2782 = max(0.9f, _2615);
        } else {
          _2782 = _2615;
        }
      } else {
        _2782 = _2615;
      }
    } else {
      if (_2686 == 66) {
        _2782 = max(0.9f, _2615);
      } else {
        _2782 = _2615;
      }
    }
    _2783 = _2782 * _2782;
    _2784 = _2783 * _2783;
    _2797 = (((_2784 * _2214) - _2214) * _2214) + 1.0f;
    _2798 = (((_2784 * _2238) - _2238) * _2238) + 1.0f;
    _2799 = (((_2784 * _2190) - _2190) * _2190) + 1.0f;
    _2800 = (((_2784 * _2166) - _2166) * _2166) + 1.0f;
    _2817 = select(_2689, 1.0f, saturate((_2784 / (_2797 * _2797)) * _2214));
    _2818 = select(_2689, 1.0f, saturate((_2784 / (_2798 * _2798)) * _2238));
    _2819 = select(_2689, 1.0f, saturate((_2784 / (_2799 * _2799)) * _2190));
    _2820 = select(_2689, 1.0f, saturate((_2784 / (_2800 * _2800)) * _2166));
    _2840 = (((((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_2318, _2311, 0))).x) * saturate(_2268)) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1811, _2311, 0))).x) * saturate(_2266))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_2318, _1812, 0))).x) * saturate(_2270))) + (((__3__36__0__0__g_specularSampleCountPrev.Load(int3(_1811, _1812, 0))).x) * saturate(_2272));
    _2856 = exp2(log2(saturate(max(((1.0f - _2615) * 0.75f), (1.0f - _1714)))) * 0.1f);
    _2858 = (_2615 * _2615) + 1.001f;
    _2874 = select(_2689, 1.0f, saturate((_2361 * _2361) * exp2(((((_2768 * 40.0f) * ((_2856 + _2858) / (_2858 - _2856))) + 1.0f) * 0.5f) * log2(saturate(_2615 * 1.5f)))));
    if (((uint)((int)((uint)((uint)(_2610)) + (uint)(-12))) < (uint)9) || ((_2136 != 0) || (_2610 == 40))) {
      _2888 = ((saturate(_121 * 0.005f) * (_2874 + -1.0f)) + 1.0f);
      _2889 = false;
      _2890 = max(0.25f, _2840);
    } else {
      _2888 = _2874;
      _2889 = true;
      _2890 = _2840;
    }
    _2891 = _1786 - _2674;
    _2892 = _1787 - _2675;
    _2894 = ((uint)((int)((uint)((uint)(_2610)) + (uint)(-52))) < (uint)16);
    if (_2894 || (_1736 && _2889)) {
      _2907 = (31.0f - (saturate(sqrt((_2892 * _2892) + (_2891 * _2891)) * 200.0f) * 24.0f));
    } else {
      _2907 = 63.0f;
    }
    _2912 = (_2615 * 3.0f) * saturate(1.0f - (_2768 * 20.0f));
    if (_2894) {
      _2916 = max(3.0f, _2912);
    } else {
      _2916 = _2912;
    }
    if (_renderParams.z > 0.0f) {
      _2933 = saturate((_2768 * 200.0f) + 0.125f);  // [sem: expr_sat]
    } else {
      _2933 = 0.0f;  // [sem: expr_sat]
    }
    _2934 = max(max(saturate(_2310), min(0.25f, saturate(max(0.0f, (1.0f / (max(_2916, ((_2890 * _2888) * _2907)) + 1.0f)))))), _2933);
    _2936 = ((uint)(_2610 & 24) > (uint)23);
    [branch]
    if (_2936) {
      _2947 = (_bufferSizeAndInvSize.x * ((_2674 * 0.5f) + _109)) + -0.5f;
      _2948 = (_bufferSizeAndInvSize.y * (_110 - (_2675 * 0.5f))) + -0.5f;
      _2951 = (int)(floor(_2947));
      _2952 = (int)(floor(_2948));
      _2953 = (float)((int)(_2951));
      _2954 = (float)((int)(_2952));
      _2955 = _2947 - _2953;
      _2956 = _2948 - _2954;
      _2957 = 1.0f - _2955;
      _2958 = 1.0f - _2956;
      _2959 = _2958 * _2957;
      _2960 = _2958 * _2955;
      _2961 = _2957 * _2956;
      _2962 = _2956 * _2955;
      [branch]
      if (_2689) {
        // [sem: _3__36__0__0__g_stencilPrev_gather]
        _2984 = __3__36__0__0__g_stencilPrev.GatherRed(__3__40__0__0__g_samplerPoint, float2(((_2953 + 0.5f) * _bufferSizeAndInvSize.z), ((_2954 + 0.5f) * _bufferSizeAndInvSize.w)));
        _2991 = mad(_2984.w, 16777216, mad(_2984.z, 65536, mad(_2984.y, 256, _2984.x)));
        // [sem: expr_sat]
        _3020 = saturate(((float)((bool)(((uint)(_2991 & 24) > (uint)23) && ((_2991 & 127) != 24)))) * saturate((_2817 * _2132) * _2961));
        // [sem: expr_sat]
        _3021 = saturate(((float)((bool)(((uint)(_2991 & 6144) > (uint)5888) && ((_2991 & 32512) != 6144)))) * saturate((_2818 * _2133) * _2962));
        // [sem: expr_sat]
        _3022 = saturate(((float)((bool)(((uint)(_2991 & 1572864) > (uint)1507328) && ((_2991 & 8323072) != 1572864)))) * saturate((_2819 * _2134) * _2960));
        // [sem: expr_sat]
        _3023 = saturate(((float)((bool)(((uint)(_2991 & 402653184) > (uint)385875968) && ((_2991 & 2130706432) != 402653184)))) * saturate((_2820 * _2135) * _2959));
        _3047 = max(saturate(min(max(((_1701 / ((_641 * 0.005f) + 1.0f)) + (_2768 * 500.0f)), 0.03125f), 0.5f) + _2934), saturate(1.0f - dot(float4(_3020, _3021, _3022, _3023), float4(1.0f, 1.0f, 1.0f, 1.0f))));
        _3048 = _2951;
        _3049 = _2952;
        _3050 = _3020;  // [sem: expr_sat]
        _3051 = _3021;  // [sem: expr_sat]
        _3052 = _3022;  // [sem: expr_sat]
        _3053 = _3023;  // [sem: expr_sat]
      } else {
        _3047 = (saturate((sqrt((_2675 * _2675) + (_2674 * _2674)) * 50.0f) + 0.125f) * 0.875f);
        _3048 = _2951;
        _3049 = _2952;
        _3050 = _2961;  // [sem: expr_sat]
        _3051 = _2962;  // [sem: expr_sat]
        _3052 = _2960;  // [sem: expr_sat]
        _3053 = _2959;  // [sem: expr_sat]
      }
    } else {
      _3047 = _2934;
      _3048 = _1811;
      _3049 = _1812;
      _3050 = saturate(_2817 * _2266);  // [sem: expr_sat]
      _3051 = saturate(_2818 * _2268);  // [sem: expr_sat]
      _3052 = saturate(_2819 * _2270);  // [sem: expr_sat]
      _3053 = saturate(_2820 * _2272);  // [sem: expr_sat]
    }
    _3054 = (uint)((uint)(_3049)) + (uint)(1);
    half4 _3056 = __3__36__0__0__g_specularResultPrev.Load(int3(_3048, _3054, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3069 = (uint)((uint)(_3048)) + (uint)(1);
    half4 _3070 = __3__36__0__0__g_specularResultPrev.Load(int3(_3069, _3054, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    half4 _3087 = __3__36__0__0__g_specularResultPrev.Load(int3(_3069, _3049, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    half4 _3104 = __3__36__0__0__g_specularResultPrev.Load(int3(_3048, _3049, 0));  // [sem: _3__36__0__0__g_specularResultPrev_load]
    _3133 = 1.0f / max(((_2764 * 0.000999f) + 1e-06f), dot(float4(_3050, _3051, _3052, _3053), float4(1.0f, 1.0f, 1.0f, 1.0f)));
    _3135 = -0.0f - (min(0.0f, (-0.0f - ((((float(_3056.x) * _3050) + (float(_3070.x) * _3051)) + (float(_3087.x) * _3052)) + (float(_3104.x) * _3053)))) * _3133);
    _3137 = -0.0f - (min(0.0f, (-0.0f - ((((float(_3056.y) * _3050) + (float(_3070.y) * _3051)) + (float(_3087.y) * _3052)) + (float(_3104.y) * _3053)))) * _3133);
    _3139 = -0.0f - (min(0.0f, (-0.0f - ((((float(_3056.z) * _3050) + (float(_3070.z) * _3051)) + (float(_3087.z) * _3052)) + (float(_3104.z) * _3053)))) * _3133);
    _3140 = _3133 * min(0.0f, (-0.0f - ((((float(_3056.w) * _3050) + (float(_3070.w) * _3051)) + (float(_3087.w) * _3052)) + (float(_3104.w) * _3053))));
    _3149 = max(_3047, select(_2894, 0.0f, (saturate(max(0.0f, saturate(((1.0f - _2549) - _2554) * 2.0f))) * 0.25f)));
    if ((_2610 != 53) && ((_2686 != 66) && (_renderParams.y == 0.0f))) {
      _3156 = dot(float3(_3135, _3137, _3139), float3(0.212671f, 0.71516f, 0.072169f));
      _3157 = dot(float3(_2692, _2693, _2694), float3(0.212671f, 0.71516f, 0.072169f));
      _3159 = 1.0f / max(1e-06f, _3157);
      _3166 = ((min(_3156, _2374.z) / max(1e-09f, _3156)) * _2379) + saturate(1.0f - _2379);
      _3198 = max(max(max(_3149, ((_2379 * 0.5f) * saturate((((_2614 * 1000.0f) * _2768) * ((float(1.0h / ((half)(8.0h - ((half)(_1696 * 7.0h))))) * _2374.z) - _3156)) / max(1e-06f, _2374.z)))), (saturate(((_3156 - _3157) * _2768) * _3159) * 0.875f)), (saturate((_3156 - (_3157 * 4.0f)) * _3159) * 0.25f));
      _3199 = (_3166 * _3135);
      _3200 = (_3166 * _3137);
      _3201 = (_3166 * _3139);
    } else {
      _3198 = _3149;
      _3199 = _3135;
      _3200 = _3137;
      _3201 = _3139;
    }
    _3209 = saturate(max(min(0.875f, _3198), ((_environmentLightingHistory[1].w) + _temporalReprojectionParams.w)));  // [sem: expr_sat]
    _3210 = _3199 * _exposure4.y;
    _3211 = _3200 * _exposure4.y;
    _3212 = _3201 * _exposure4.y;
    _3225 = ((max(0.001f, _2554) + _3140) * _3209) - _3140;
    _3235 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3209 * (_2692 - _3210)) + _3210))));
    _3236 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3209 * (_2693 - _3211)) + _3211))));
    _3237 = -0.0f - min(0.0f, (-0.0f - min(30000.0f, ((_3209 * (_2694 - _3212)) + _3212))));
    __3__38__0__1__g_specularResultUAV[int2(_99, _101)] = float4((half)(half(_3235)), (half)(half(_3236)), (half)(half(_3237)), (half)(half(_3225)));
    __3__38__0__1__g_specularSampleCountUAV[int2(_99, _101)] = saturate((_2890 * 0.984375f) + 0.015625f);
    _3247 = select(_2936, 0.0f, _3225);
    _3252 = float(half(lerp(_3247, 1.0f, _2614)));
    _3253 = (_2686 == 64);
    _3255 = ((int)(uint)(_186)) ^ 1;
    if ((((int)(uint)(_3253)) & _3255) == 0) {
      _3272 = saturate(exp2((_3252 * _3252) * (_121 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _3272 = select((_cavityParams.z > 0.0f), select(_186, 0.0f, _1098), 1.0f);  // [sem: expr_sat]
    }
    _3275 = (_cavityParams.x == 0.0f);
    _3276 = select(_3275, 1.0f, _3272);
    _3277 = float(_204);
    _3278 = float(_205);
    _3279 = float(_206);
    if (_3253) {
      _3285 = (_3276 * _2546);
      _3286 = (_3276 * _2547);
      _3287 = (_3276 * _2548);
    } else {
      _3285 = _2546;
      _3286 = _2547;
      _3287 = _2548;
    }
    _3289 = _2520 * 0.875f;
    _3290 = _2521 * 0.875f;
    _3291 = _2522 * 0.875f;
    if (!(_2610 == 37)) {
      _3293 = (_2610 == 55);
      _3294 = select(_3293, _3289, _3285);
      _3295 = select(_3293, _3290, _3286);
      _3296 = select(_3293, _3291, _3287);
      if ((_2610 == 53) || (_2686 == 66)) {
        // [sem: _3__36__0__0__g_hairBrdfLookup_sampleLod]
        _3311 = __3__36__0__0__g_hairBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, (1.0f - saturate(abs(dot(float3(_1592, _1593, _1594), float3(_1077, _1078, _1079)))))), (1.0f - max(0.75f, (_3252 * 2.0f)))), 0.0f);
        // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
        _3317 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1714), (1.0f - _3252)), 0.0f);
        _3324 = ((_3317.x - _3311.x) * _1590) + _3311.x;
        _3325 = ((_3317.y - _3311.y) * _1590) + _3311.y;
        _3327 = (_3324 * 0.01f) + _3325;
        _3494 = _3324;
        _3495 = _3325;
        _3496 = _3327;
        _3497 = _3327;
        _3498 = _3327;
      } else {
        if ((uint)((int)((uint)((uint)(_2610)) + (uint)(-97))) < (uint)2) {
          if (!(abs(_3278) > 0.99f)) {
            _3335 = -0.0f - _3279;
            _3337 = rsqrt(dot(float3(_3335, 0.0f, _3277), float3(_3335, 0.0f, _3277)));  // [sem: invLength]
            _3341 = (_3337 * _3335);
            _3342 = (_3337 * _3277);
          } else {
            _3341 = 1.0f;
            _3342 = 0.0f;
          }
          _3344 = -0.0f - (_3278 * _3342);
          _3347 = (_3342 * _3277) - (_3341 * _3279);
          _3348 = _3341 * _3278;
          _3350 = rsqrt(dot(float3(_3344, _3347, _3348), float3(_3344, _3347, _3348)));  // [sem: invLength]
          _3358 = _viewPos.x + _1072;
          _3359 = _viewPos.y + _1073;
          _3360 = _viewPos.z + _1074;
          // [sem: _3__36__0__0__g_blueNoise_sampleLod]
          _3365 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_3341, 0.0f, _3342), float3(_3358, _3359, _3360)), dot(float3((_3350 * _3344), (_3347 * _3350), (_3350 * _3348)), float3(_3358, _3359, _3360))), 0.0f);
          _3369 = _3365.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3370 = _3365.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3371 = _3365.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _3373 = rsqrt(dot(float3(_3369, _3370, _3371), float3(_3369, _3370, _3371)));  // [sem: invLength]
          _3377 = (_3369 * _3373) + _731;
          _3378 = (_3370 * _3373) + _732;
          _3379 = (_3371 * _3373) + _733;
          _3381 = rsqrt(dot(float3(_3377, _3378, _3379), float3(_3377, _3378, _3379)));  // [sem: invLength]
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _3394 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1714), (1.0f - _3252)), 0.0f);
          _3401 = _3394.y + (exp2(log2(saturate(dot(float3(_1706, _1707, _1708), float3((_3377 * _3381), (_3378 * _3381), (_3379 * _3381))))) * 32.0f) * 2.5f);
          _3494 = _3394.x;
          _3495 = _3394.y;
          _3496 = (_3401 + (_3394.x * _3294));
          _3497 = (_3401 + (_3394.x * _3295));
          _3498 = (_3401 + (_3394.x * _3296));
        } else {
          _3406 = _3294;
          _3407 = _3295;
          _3408 = _3296;
          if (_3253) {
            if (_2610 == 65) {
              _3477 = _3406;
              _3478 = _3407;
              _3479 = _3408;
              // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
              _3484 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1714), (1.0f - _3252)), 0.0f);
              _3494 = _3484.x;
              _3495 = _3484.y;
              _3496 = ((_3484.x * _3477) + _3484.y);
              _3497 = ((_3484.x * _3478) + _3484.y);
              _3498 = ((_3484.x * _3479) + _3484.y);
            } else {
              _3414 = min(0.99f, _1714);
              // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
              _3419 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3414, saturate(1.0f - (_3252 * 1.33f))), 0.0f);
              // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
              _3424 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3414, saturate(1.0f - (_3252 * 0.47998047f))), 0.0f);
              _3428 = (_3424.x + _3419.x) * 0.5f;
              _3430 = (_3424.y + _3419.y) * 0.5f;
              _3494 = _3428;
              _3495 = _3430;
              _3496 = ((_3428 * _3406) + _3430);
              _3497 = ((_3428 * _3407) + _3430);
              _3498 = ((_3428 * _3408) + _3430);
            }
          } else {
            if ((_2610 == 33) || (_2610 == 54)) {
              _3447 = max(dot(float3(_2520, _2521, _2522), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
              _3451 = sqrt(_2520) - _3447;
              _3452 = sqrt(_2521) - _3447;
              _3453 = sqrt(_2522) - _3447;
              _3460 = saturate(1.0f - (pow(_1714, 4.0f)));  // [sem: expr_sat]
              _3477 = ((((_3451 * _2611) + _3447) + (_3460 * (_3451 * (_2613 - _2611)))) * _2612);
              _3478 = ((((_3452 * _2611) + _3447) + ((_3452 * (_2613 - _2611)) * _3460)) * _2612);
              _3479 = ((((_3453 * _2611) + _3447) + ((_3453 * (_2613 - _2611)) * _3460)) * _2612);
            } else {
              _3477 = _3406;
              _3478 = _3407;
              _3479 = _3408;
            }
            // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
            _3484 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1714), (1.0f - _3252)), 0.0f);
            _3494 = _3484.x;
            _3495 = _3484.y;
            _3496 = ((_3484.x * _3477) + _3484.y);
            _3497 = ((_3484.x * _3478) + _3484.y);
            _3498 = ((_3484.x * _3479) + _3484.y);
          }
        }
      }
    } else {
      _3406 = _3289;
      _3407 = _3290;
      _3408 = _3291;
      if (_3253) {
        if (_2610 == 65) {
          _3477 = _3406;
          _3478 = _3407;
          _3479 = _3408;
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _3484 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1714), (1.0f - _3252)), 0.0f);
          _3494 = _3484.x;
          _3495 = _3484.y;
          _3496 = ((_3484.x * _3477) + _3484.y);
          _3497 = ((_3484.x * _3478) + _3484.y);
          _3498 = ((_3484.x * _3479) + _3484.y);
        } else {
          _3414 = min(0.99f, _1714);
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _3419 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3414, saturate(1.0f - (_3252 * 1.33f))), 0.0f);
          // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
          _3424 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3414, saturate(1.0f - (_3252 * 0.47998047f))), 0.0f);
          _3428 = (_3424.x + _3419.x) * 0.5f;
          _3430 = (_3424.y + _3419.y) * 0.5f;
          _3494 = _3428;
          _3495 = _3430;
          _3496 = ((_3428 * _3406) + _3430);
          _3497 = ((_3428 * _3407) + _3430);
          _3498 = ((_3428 * _3408) + _3430);
        }
      } else {
        if ((_2610 == 33) || (_2610 == 54)) {
          _3447 = max(dot(float3(_2520, _2521, _2522), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _3451 = sqrt(_2520) - _3447;
          _3452 = sqrt(_2521) - _3447;
          _3453 = sqrt(_2522) - _3447;
          _3460 = saturate(1.0f - (pow(_1714, 4.0f)));  // [sem: expr_sat]
          _3477 = ((((_3451 * _2611) + _3447) + (_3460 * (_3451 * (_2613 - _2611)))) * _2612);
          _3478 = ((((_3452 * _2611) + _3447) + ((_3452 * (_2613 - _2611)) * _3460)) * _2612);
          _3479 = ((((_3453 * _2611) + _3447) + ((_3453 * (_2613 - _2611)) * _3460)) * _2612);
        } else {
          _3477 = _3406;
          _3478 = _3407;
          _3479 = _3408;
        }
        // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
        _3484 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1714), (1.0f - _3252)), 0.0f);
        _3494 = _3484.x;
        _3495 = _3484.y;
        _3496 = ((_3484.x * _3477) + _3484.y);
        _3497 = ((_3484.x * _3478) + _3484.y);
        _3498 = ((_3484.x * _3479) + _3484.y);
      }
    }
    _3501 = select((_3253 || _2936), 1.0f, _3276) * _2443;
    _3508 = _2511 * _2443;
    _3509 = _2512 * _2443;
    _3510 = _2513 * _2443;
    if (_1934 || _1666) {
      _3769 = _1695;
      _3770 = _1696;
      _3771 = _1698;
      _3772 = _1699;
      _3773 = _1700;
      _3774 = _3247;
      if (_1705) {
        _3780 = _3774;
        _3781 = _3771;
        _3782 = _3772;
        _3783 = _3773;
        _3784 = _3770;
        _3785 = _3769;
        _3786 = 0.0f;
        _3787 = 0.0f;
        _3788 = 0.0f;
        _3789 = (_3508 * _1596);
        _3790 = (_3509 * _1597);
        _3791 = (_3510 * _1598);
      } else {
        _3780 = _3774;
        _3781 = _3771;
        _3782 = _3772;
        _3783 = _3773;
        _3784 = _3770;
        _3785 = _3769;
        _3786 = _3508;
        _3787 = _3509;
        _3788 = _3510;
        _3789 = 0.0f;
        _3790 = 0.0f;
        _3791 = 0.0f;
      }
    } else {
      if (!((_1595 == 6) || ((_1702 == 106) || (((uint)((int)(_1595) + (int)(-27)) < (uint)2) || ((_1595 == 105) || (_1595 == 26)))))) {
        if (!(_1595 == 7)) {
          _3531 = exp2(log2(_3247) * (saturate(_121 * 0.03125f) + 1.0f));
          // [sem: _3__36__0__0__g_puddleMask_sampleLod]
          _3541 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_109, _110), 0.0f);
          bool __branch_chain_3525;
          if ((_1595 == 15) || ((_1702 == 12) || ((_1595 & -4) == 16))) {
            _3560 = false;
            _3561 = true;
            __branch_chain_3525 = true;
          } else {
            if (!((uint)_1595 > (uint)10)) {
              _3560 = true;
              _3561 = false;
              __branch_chain_3525 = true;
            } else {
              if ((uint)_1595 < (uint)20) {
                _3560 = false;
                _3561 = false;
                __branch_chain_3525 = true;
              } else {
                if (!(_1595 == 97)) {
                  _3560 = (_1595 != 107);
                  _3561 = false;
                  __branch_chain_3525 = true;
                } else {
                  _3758 = _2530;
                  _3759 = _2614;
                  _3760 = _2520;
                  _3761 = _2521;
                  _3762 = _2522;
                  __branch_chain_3525 = false;
                }
              }
            }
          }
          if (__branch_chain_3525) {
            if (_3541.w < 1.0f) {
              if ((_weatherCheckFlag & 5) == 5) {
                if (_3541.y < 1.0f) {
                  _3571 = (_1595 == 36);
                  if (!_3571) {
                    // [sem: _3__36__0__0__g_climateSandTex_sampleLod]
                    _3593 = __3__36__0__0__g_climateSandTex.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_climateTextureSize.x) >> 1))) + ((_viewPos.x + _1072) / _climateTextureOnePixelMeter.x)) / ((float)((int)(_climateTextureSize.x)))), (1.0f - ((((float)((int)((int)(_climateTextureSize.y) >> 1))) + ((_viewPos.z + _1074) / _climateTextureOnePixelMeter.y)) / ((float)((int)(_climateTextureSize.y)))))), 0.0f);
                    _3599 = _3593.x;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3600 = _3593.y;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3601 = _3593.z;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3602 = _3593.w;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  } else {
                    _3599 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3600 = 0.12f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3601 = 0.1f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                    _3602 = 0.5f;  // [sem: _3__36__0__0__g_climateSandTex_sampleLod_derived]
                  }
                  _3609 = 1.0f - saturate(((_viewPos.y + _1073) - _paramGlobalSand.x) / _paramGlobalSand.y);
                  if (!(_3609 <= 0.0f)) {
                    _3612 = saturate(_3531);  // [sem: _3531_sat]
                    _3625 = ((_3600 * 0.33951f) + (_3599 * 0.61312f)) + (_3601 * 0.04737f);
                    _3626 = ((_3600 * 0.91636f) + (_3599 * 0.0702f)) + (_3601 * 0.01345f);
                    _3627 = ((_3600 * 0.10958f) + (_3599 * 0.02062f)) + (_3601 * 0.8698f);
                    _3632 = select(_3561, 1.0f, ((float)((bool)(saturate(dot(float3(_731, _732, _733), float3(0.0f, 1.0f, 0.0f))) > 0.5f))));
                    if (_enableSandAO == 1) {
                      _3637 = 1.0f - _3541.x;  // [sem: _3__36__0__0__g_puddleMask_sampleLod_derived]
                      if (_3571) {
                        _3668 = ((((_3637 * 10.0f) * _3602) * _3609) * _3612);
                        _3671 = _3625;
                        _3672 = _3626;
                        _3673 = _3627;
                        _3674 = saturate(_3668);  // [sem: _3668_sat]
                      } else {
                        _3648 = saturate(_3602 + -0.5f);  // [sem: expr_sat]
                        _3671 = _3625;
                        _3672 = _3626;
                        _3673 = _3627;
                        // [sem: _3668_sat]
                        _3674 = ((((_3648 * 2.0f) * max((_3632 * _3541.x), min((_3612 * ((_3541.x * 7.0f) + 3.0f)), (_3648 * 40.0f)))) + (((_3637 * 10.0f) * _3612) * saturate((0.5f - _3602) * 2.0f))) * _3609);
                      }
                    } else {
                      _3666 = ((_3609 * _3602) * _3541.x) * _3632;
                      if (_3571) {
                        _3668 = _3666;
                        _3671 = _3625;
                        _3672 = _3626;
                        _3673 = _3627;
                        _3674 = saturate(_3668);  // [sem: _3668_sat]
                      } else {
                        _3671 = _3625;
                        _3672 = _3626;
                        _3673 = _3627;
                        _3674 = _3666;  // [sem: _3668_sat]
                      }
                    }
                  } else {
                    _3671 = 0.0f;
                    _3672 = 0.0f;
                    _3673 = 0.0f;
                    _3674 = 0.0f;  // [sem: _3668_sat]
                  }
                  _3678 = ((1.0f - _3541.w) * (1.0f - _3541.y)) * _3674;
                  _3679 = (_3678 > 0.0001f);
                  if (_3679) {
                    if (_3561) {
                      _3682 = saturate(_3678);  // [sem: _3678_sat]
                      _3709 = (((sqrt(_3671 * _2520) - _2520) * _3682) + _2520);
                      _3710 = (((sqrt(_3672 * _2521) - _2521) * _3682) + _2521);
                      _3711 = (((sqrt(_3673 * _2522) - _2522) * _3682) + _2522);
                    } else {
                      _3709 = ((_3678 * (_3671 - _2520)) + _2520);
                      _3710 = ((_3678 * (_3672 - _2521)) + _2521);
                      _3711 = ((_3678 * (_3673 - _2522)) + _2522);
                    }
                  } else {
                    _3709 = _2520;
                    _3710 = _2521;
                    _3711 = _2522;
                  }
                  if (_3571 && _3679) {
                    if (_3561) {
                      _3726 = (((sqrt(_2614 * 0.25f) - _2614) * saturate(_3678)) + _2614);
                      _3727 = _3709;
                      _3728 = _3710;
                      _3729 = _3711;
                    } else {
                      _3726 = ((_3678 * (0.25f - _2614)) + _2614);
                      _3727 = _3709;
                      _3728 = _3710;
                      _3729 = _3711;
                    }
                  } else {
                    _3726 = _2614;
                    _3727 = _3709;
                    _3728 = _3710;
                    _3729 = _3711;
                  }
                } else {
                  _3726 = _2614;
                  _3727 = _2520;
                  _3728 = _2521;
                  _3729 = _2522;
                }
                _3730 = saturate(_3727);  // [sem: _3727_sat]
                _3731 = saturate(_3728);  // [sem: _3728_sat]
                _3732 = saturate(_3729);  // [sem: _3729_sat]
                _3737 = (_3726 * (1.0f - _3531)) + _3531;
                _3740 = ((_3726 - _3737) * _3541.y) + _3737;
                _3747 = (((_3531 * _3531) * _3541.z) * ((float)((bool)(_3560)))) * saturate(dot(float3(_731, _732, _733), float3(0.0f, 1.0f, 0.0f)));
                _3748 = _3747 * -0.5f;
                _3758 = (_2530 - (_3531 * _2530));
                _3759 = (_3740 - (_3747 * _3740));
                _3760 = ((_3748 * _3730) + _3730);
                _3761 = ((_3748 * _3731) + _3731);
                _3762 = ((_3748 * _3732) + _3732);
              } else {
                _3758 = _2530;
                _3759 = _2614;
                _3760 = _2520;
                _3761 = _2521;
                _3762 = _2522;
              }
            } else {
              _3758 = _2530;
              _3759 = _2614;
              _3760 = _2520;
              _3761 = _2521;
              _3762 = _2522;
            }
          }
          _3769 = (half)(half(_3758));
          _3770 = (half)(half(_3759));
          _3771 = (half)(half(_3760));
          _3772 = (half)(half(_3761));
          _3773 = (half)(half(_3762));
          _3774 = _3531;
        } else {
          _3769 = _1695;
          _3770 = _1696;
          _3771 = _1698;
          _3772 = _1699;
          _3773 = _1700;
          _3774 = _3247;
        }
        if (_1705) {
          _3780 = _3774;
          _3781 = _3771;
          _3782 = _3772;
          _3783 = _3773;
          _3784 = _3770;
          _3785 = _3769;
          _3786 = 0.0f;
          _3787 = 0.0f;
          _3788 = 0.0f;
          _3789 = (_3508 * _1596);
          _3790 = (_3509 * _1597);
          _3791 = (_3510 * _1598);
        } else {
          _3780 = _3774;
          _3781 = _3771;
          _3782 = _3772;
          _3783 = _3773;
          _3784 = _3770;
          _3785 = _3769;
          _3786 = _3508;
          _3787 = _3509;
          _3788 = _3510;
          _3789 = 0.0f;
          _3790 = 0.0f;
          _3791 = 0.0f;
        }
      } else {
        _3780 = _3247;
        _3781 = _1698;
        _3782 = _1699;
        _3783 = _1700;
        _3784 = _1696;
        _3785 = _1695;
        _3786 = _3508;
        _3787 = _3509;
        _3788 = _3510;
        _3789 = 0.0f;
        _3790 = 0.0f;
        _3791 = 0.0f;
      }
    }
    half4 _3793 = __3__36__0__0__g_sceneShadowColor.Load(int3(_99, _101, 0));  // [sem: _3__36__0__0__g_sceneShadowColor_load]
    _3798 = float(_3793.x);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3799 = float(_3793.y);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    _3800 = float(_3793.z);  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    [branch]
    if (_1666) {
      _3804 = __3__36__0__0__g_sceneNormal.Load(int3(_99, _101, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      _3820 = min(1.0f, ((((float)((uint)((uint)(_3804.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3821 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3804.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3822 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3804.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
      _3824 = rsqrt(dot(float3(_3820, _3821, _3822), float3(_3820, _3821, _3822)));  // [sem: invLength]
      _3832 = (half)(half(_3824 * _3820));
      _3833 = (half)(half(_3824 * _3821));
      _3834 = (half)(half(_3824 * _3822));
    } else {
      _3832 = _521;
      _3833 = _522;
      _3834 = _523;
    }
    _3837 = (_sunDirection.y > 0.0f);
    if ((_3837) || ((!(_3837)) && (_sunDirection.y > _moonDirection.y))) {
      _3849 = _sunDirection.x;
      _3850 = _sunDirection.y;
      _3851 = _sunDirection.z;
    } else {
      _3849 = _moonDirection.x;
      _3850 = _moonDirection.y;
      _3851 = _moonDirection.z;
    }
    if ((_3837) || ((!(_3837)) && (_sunDirection.y > _moonDirection.y))) {
      if (!(_underwaterLightExtinction == 0.0f)) {
        // [sem: expr_sat]
        _3875 = saturate(((_atmosphereSeaBaseline - _underwaterExtinctionStartDepth) - _viewPos.y) / (_underwaterExtinctionEndDepth - _underwaterExtinctionStartDepth));
      } else {
        _3875 = 0.0f;  // [sem: expr_sat]
      }
      _3933 = (exp2(((-0.0f - ((_underwaterLightExtinction * _3875) * _underwatertExtinctionScale.x)) / min(_inverseExposureBoostMax, max(1.0f, _exposure0.x))) * 1.442695f) * _precomputedAmbient7.y);
    } else {
      if (!(_underwaterLightExtinction == 0.0f)) {
        // [sem: expr_sat]
        _3909 = saturate(((_atmosphereSeaBaseline - _underwaterExtinctionStartDepth) - _viewPos.y) / (_underwaterExtinctionEndDepth - _underwaterExtinctionStartDepth));
      } else {
        _3909 = 0.0f;  // [sem: expr_sat]
      }
      _3933 = ((exp2(((-0.0f - ((_underwaterLightExtinction * _3909) * _underwatertExtinctionScale.x)) / min(_inverseExposureBoostMax, max(1.0f, _exposure0.x))) * 1.442695f) * _precomputedAmbient7.w) * (0.5f - (dot(float3(_sunDirection.x, _sunDirection.y, _sunDirection.z), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z)) * 0.5f)));
    }
    _3940 = _viewPos.x + _1072;
    _3941 = _viewPos.y + _1073;
    _3942 = _3941 + _earthRadius;
    _3943 = _viewPos.z + _1074;
    _3949 = sqrt(((_3940 * _3940) + (_3942 * _3942)) + (_3943 * _3943));
    _3954 = dot(float3((_3940 / _3949), (_3942 / _3949), (_3943 / _3949)), float3(_3849, _3850, _3851));
    _3960 = min(max(((_3949 - _earthRadius) / _atmosphereThickness), 16.0f), (_atmosphereThickness + -16.0f));
    _3968 = max(_3960, 0.0f);
    _3975 = (-0.0f - sqrt((_3968 + (_earthRadius * 2.0f)) * _3968)) / (_3968 + _earthRadius);
    if (_3954 > _3975) {
      _3998 = ((exp2(log2(saturate((_3954 - _3975) / (1.0f - _3975))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _3998 = ((exp2(log2(saturate((_3975 - _3954) / (_3975 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
    _4003 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_3960 + -16.0f) / (_atmosphereThickness + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _3998), 0.0f);
    _4025 = ((_4003.y * 2e-05f) * _mieAerosolDensity) * (_mieAerosolAbsorption + 1.0f);  // [sem: _3__36__0__0__g_texNetDensity_sampleLod_derived]
    _4043 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 16) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * 2.0556001e-06f)) * _4003.x) + _4025) * -1.442695f);
    _4044 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 8) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * 4.9788005e-06f)) * _4003.x) + _4025) * -1.442695f);
    _4045 = exp2(((((_ozoneRatio * 2.1360002e-07f) + (((float)((uint)((uint)(_rayleighScatteringColor & 255)))) * 1.9607843e-07f)) * _4003.x) + _4025) * -1.442695f);
    _4061 = sqrt(_2619);
    _4069 = (_cloudAltitude - (max(((_4061 * _4061) + -400000.0f), 0.0f) * 1e-06f)) - _viewPos.y;
    _4081 = (_cloudThickness * (0.5f - (((float)((int)((int)((int)(uint)((int)(_3850 > 0.0f))) - (int)((int)(uint)((int)(_3850 < 0.0f)))))) * 0.5f))) + _4069;
    if (_1073 < _4069) {
      _4084 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3849, _3850, _3851));
      _4090 = select((abs(_4084) < 1e-08f), 1e+08f, ((_4081 - dot(float3(0.0f, 1.0f, 0.0f), float3(_1072, _1073, _1074))) / _4084));
      _4096 = ((_4090 * _3849) + _1072);
      _4097 = _4081;
      _4098 = ((_4090 * _3851) + _1074);
    } else {
      _4096 = _1072;
      _4097 = _1073;
      _4098 = _1074;
    }
    _4118 = saturate(abs(_3850) * 4.0f);  // [sem: expr_sat]
    _4120 = (_4118 * _4118) * exp2(((_distanceScale * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_4096 * 5e-05f) + 0.5f), ((_4097 - _4069) / _cloudThickness), ((_4098 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_cloudScatteringCoefficient / _distanceScale));
    _4127 = ((1.0f - _4120) * saturate(((_1073 - _cloudThickness) - _4069) * 0.1f)) + _4120;
    _4128 = _4127 * (((_4044 * 0.33951f) + (_4043 * 0.61312f)) + (_4045 * 0.04737f));
    _4129 = _4127 * (((_4044 * 0.91636f) + (_4043 * 0.0702f)) + (_4045 * 0.01345f));
    _4130 = _4127 * (((_4044 * 0.10958f) + (_4043 * 0.02062f)) + (_4045 * 0.8698f));
    _4150 = float(_3781);
    _4151 = float(_3782);
    _4152 = float(_3783);
    if (!_2558) {
      _4158 = (_185 && ((uint)((int)(_1595) + (int)(-105)) < (uint)2));
    } else {
      _4158 = true;
    }
    _4160 = float(max(0.010002136h, _3784));
    _4161 = float(_3785);
    _4164 = (_1595 == 107);
    _4167 = _1660 || (((uint)((int)(_1595) + (int)(-11)) < (uint)9) || (_4164 || _4158));
    if ((_1702 == 26) || ((_1595 == 105) || (_1595 == 28))) {
      _4178 = true;
      _4180 = _4178;
      _4181 = _4164;
    } else {
      _4175 = (_1595 == 106);
      if (!(_1595 == 19)) {
        _4178 = _4175;
        _4180 = _4178;
        _4181 = _4164;
      } else {
        _4180 = _4175;
        _4181 = true;
      }
    }
    _4188 = float(_3832);
    _4189 = float(_3833);
    _4190 = float(_3834);
    _4192 = __3__36__0__0__g_sceneDecalMask.Load(int3(_99, _101, 0));  // [sem: _3__36__0__0__g_sceneDecalMask_load]
    if (_1595 == 97) {
      _4204 = (((float)((uint16_t)((int16_t)((uint16_t)((int16_t)(_4192.x)) >> 2)))) * 0.015873017f);
      _4205 = ((int)((uint)((uint)((int)(min16uint)((int)((int)(_4192.x) & 2)))) >> 1) + (int)(97));
      _4206 = 0.0f;
      _4207 = 0.0f;
      _4208 = 0.0f;
      _4209 = 0.0f;
    } else {
      _4204 = select(_4167, _4161, 0.0f);
      _4205 = _1595;
      _4206 = _1145;
      _4207 = _1146;
      _4208 = _1147;
      _4209 = _1148;
    }
    _4212 = (_4205 == 40);
    _4216 = float(saturate(_205));
    _4217 = _4216 * _4216;
    _4218 = _4217 * _4217;
    _4219 = _4218 * _4218;
    _4230 = ((_4219 * _4219) * select(((_2365 || (_4180 || _4181)) || _4212), 0.0f, 1.0f)) * (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_bufferSizeAndInvSize.z * _104), (_bufferSizeAndInvSize.w * _105)), 0.0f))).y);
    _4235 = _4188 - (_4230 * _4188);
    _4236 = (_4230 * (1.0f - _4189)) + _4189;
    _4237 = _4190 - (_4230 * _4190);
    _4239 = rsqrt(dot(float3(_4235, _4236, _4237), float3(_4235, _4236, _4237)));  // [sem: invLength]
    _4240 = _4235 * _4239;
    _4241 = _4236 * _4239;
    _4242 = _4237 * _4239;
    _4245 = (_4205 == 37) || (_4205 == 55);
    _4247 = select((_4167 || _4245), 0.0f, _4161);
    _4248 = (_4205 == 52);
    if (_4248) {
      _4255 = saturate(((_4151 + _4150) + _4152) * 1.2f);  // [sem: expr_sat]
    } else {
      _4255 = 1.0f;  // [sem: expr_sat]
    }
    _4261 = (0.7f / min(max(max(max(_4150, _4151), _4152), 0.01f), 0.7f)) * _4255;
    _4271 = (((_4261 * _4150) + -0.04f) * _4247) + 0.04f;
    _4272 = (((_4261 * _4151) + -0.04f) * _4247) + 0.04f;
    _4273 = (((_4261 * _4152) + -0.04f) * _4247) + 0.04f;
    _4274 = float(_3784);
    _4275 = _4205 & -2;
    _4276 = (_4275 == 64);
    _4279 = ((((int)(uint)(_4276)) & _3255) == 0);
    if (_4279) {
      _4292 = saturate(exp2((_4274 * _4274) * (_121 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _4292 = select((_cavityParams.z > 0.0f), select(_186, 0.0f, _1098), 1.0f);  // [sem: expr_sat]
    }
    _4293 = select(_3275, 1.0f, _4292);
    if (_4276) {
      _4299 = (_4293 * _4271);
      _4300 = (_4293 * _4272);
      _4301 = (_4293 * _4273);
    } else {
      _4299 = _4271;
      _4300 = _4272;
      _4301 = _4273;
    }
    _4302 = _4160 * _4160;
    _4303 = _4302 * _4302;
    _4305 = ((uint)((int)(_4205) + (int)(-97)) < (uint)2);
    _4307 = select(_4305, 0.5f, (_4160 * 0.60009766f));
    _4308 = _4307 * _4307;
    _4309 = _4308 * _4308;
    _4311 = (_4205 == 98);
    if (!(_4311 || (_4275 == 96))) {
      if ((uint)((int)(_4205) + (int)(-105)) < (uint)2) {
        _4325 = _185;
        _4328 = _4325;
        _4329 = (_4205 == 7);
      } else {
        if ((uint)_4205 > (uint)11) {
          if (!(((uint)_4205 < (uint)21) || (_4205 == 107))) {
            _4325 = false;
            _4328 = _4325;
            _4329 = (_4205 == 7);
          } else {
            _4328 = false;
            _4329 = true;
          }
        } else {
          if (!(_4205 == 6)) {
            _4325 = false;
            _4328 = _4325;
            _4329 = (_4205 == 7);
          } else {
            _4328 = false;
            _4329 = true;
          }
        }
      }
    } else {
      _4325 = true;
      _4328 = _4325;
      _4329 = (_4205 == 7);
    }
    _4334 = exp2(log2(float(_3793.w)) * 2.2f) * 1000.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_load_derived]
    if ((_3837) || ((!(_3837)) && (_sunDirection.y > _moonDirection.y))) {
      _4346 = _sunDirection.x;
      _4347 = _sunDirection.y;
      _4348 = _sunDirection.z;
    } else {
      _4346 = _moonDirection.x;
      _4347 = _moonDirection.y;
      _4348 = _moonDirection.z;
    }
    _4349 = _lightingParams.x * _3933;
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The game converts the direct beam's transmittance to working space a second time
    //              here: _4128/_4129/_4130 are already the working-space result of that same matrix
    //              applied to the exp2 transmittance triple, scaled by the cloud blend. The matrix
    //              has unit row sums, so applying it twice preserves luminance and only desaturates,
    //              most visibly at low sun where the beam is strongly tinted. On uses the single
    //              conversion so low-sun light keeps the colour of the sky it arrives through.
    _4350 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4128 * _4349) : ((((_4128 * 0.61312f) + (_4129 * 0.33951f)) + (_4130 * 0.04737f)) * _4349);
    _4351 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4129 * _4349) : ((((_4128 * 0.0702f) + (_4129 * 0.91636f)) + (_4130 * 0.01345f)) * _4349);
    _4352 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_4130 * _4349) : ((((_4128 * 0.02062f) + (_4129 * 0.10958f)) + (_4130 * 0.8698f)) * _4349);
    // RenoDX: <<< [Patch: DirectLightMatrixFix]
    _4353 = _4346 - _1077;
    _4354 = _4347 - _1078;
    _4355 = _4348 - _1079;
    _4357 = rsqrt(dot(float3(_4353, _4354, _4355), float3(_4353, _4354, _4355)));  // [sem: invLength]
    _4358 = _4357 * _4353;
    _4359 = _4357 * _4354;
    _4360 = _4357 * _4355;
    _4361 = dot(float3(float(select(_1660, _204, _3832)), float(select(_1660, _205, _3833)), float(select(_1660, _206, _3834))), float3(_4346, _4347, _4348));
    _4362 = dot(float3(_4240, _4241, _4242), float3(_4346, _4347, _4348));
    _4364 = saturate(dot(float3(_4240, _4241, _4242), float3(_1706, _1707, _1708)));  // [sem: expr_sat]
    _4366 = saturate(dot(float3(_4240, _4241, _4242), float3(_4358, _4359, _4360)));  // [sem: expr_sat]
    _4367 = dot(float3(_1706, _1707, _1708), float3(_4358, _4359, _4360));
    _4369 = saturate(dot(float3(_4346, _4347, _4348), float3(_4358, _4359, _4360)));  // [sem: expr_sat]
    _4370 = (_4275 == 66);
    _4371 = (_4205 == 53);
    _4372 = _4371 || _4370;
    if (_4372) {
      _4374 = max(0.05f, _4160);
      if (_4371) {
        _4389 = (((asfloat(_globalLightParams.z) * _4160) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(_276)));
      } else {
        _4389 = _bevelParams.y;
      }
      _4403 = _2622 + 1.0f;
      _4407 = (_1590 * 7.0f) + 1.0f;
      // [sem: _3__36__0__0__g_blueNoise_sampleLod]
      _4412 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((((dot(float3(_1072, _1073, _1074), float3(((_1594 * _3278) - (_1593 * _3279)), ((_1592 * _3279) - (_1594 * _3277)), ((_1593 * _3277) - (_1592 * _3278)))) * 2.0f) / _4403) * _4407), (((dot(float3(_1072, _1073, _1074), float3(_1592, _1593, _1594)) * 0.5f) / _4403) * _4407)), 0.0f);
      _4419 = saturate((_4160 * 2.0f) + (_1590 * 0.5f));  // [sem: expr_sat]
      _4420 = _4412.x * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4421 = _4412.y * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4422 = _4412.z * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
      _4433 = dot(float3(_1592, _1593, _1594), float3(_4346, _4347, _4348));
      _4434 = dot(float3(_1592, _1593, _1594), float3(_1706, _1707, _1708));
      _4440 = cos(abs(asin(_4434) - asin(_4433)) * 0.5f);
      _4444 = _4346 - (_4433 * _1592);
      _4445 = _4347 - (_4433 * _1593);
      _4446 = _4348 - (_4433 * _1594);
      _4450 = _1706 - (_4434 * _1592);
      _4451 = _1707 - (_4434 * _1593);
      _4452 = _1708 - (_4434 * _1594);
      // [sem: invLength]
      _4459 = rsqrt((dot(float3(_4450, _4451, _4452), float3(_4450, _4451, _4452)) * dot(float3(_4444, _4445, _4446), float3(_4444, _4445, _4446))) + 0.0001f) * dot(float3(_4444, _4445, _4446), float3(_4450, _4451, _4452));
      _4463 = sqrt(saturate((_4459 * 0.5f) + 0.5f));
      _4472 = _4374 * _4374;
      _4481 = saturate(_variableRateShadingParams.z * _4472);  // [sem: expr_sat]
      _4484 = saturate(_variableRateShadingParams.w * _4472);  // [sem: expr_sat]
      _4485 = _4374 * 0.4f;
      _4486 = log2(_4150);
      _4487 = log2(_4151);
      _4488 = log2(_4152);
      _4492 = _4434 + _4433;
      _4493 = _4492 - (_debugNormal.x * _4389);
      _4494 = _4463 * 1.4142135f;
      _4495 = saturate(asfloat(_globalLightParams.y) * _4472) * _4494;
      _4497 = (_4493 * _4493) * -0.5f;
      _4503 = exp2((_4497 / (_4495 * _4495)) * 1.442695f) / (_4495 * 2.5066283f);
      _4509 = 1.0f - sqrt(saturate((dot(float3(_1706, _1707, _1708), float3(_4346, _4347, _4348)) * 0.5f) + 0.5f));
      _4510 = _4509 * _4509;
      _4516 = (_4463 * 0.25f) * (((_4510 * _4510) * (_4509 * 0.9534794f)) + 0.046520565f);
      if (_4205 == 66) {
        _4519 = (_4485 * _4485) * _4494;
        _4531 = (((exp2((_4497 / (_4519 * _4519)) * 1.442695f) / (_4519 * 2.5066283f)) + _4503) * _4516);
      } else {
        _4531 = (_4516 * _4503);
      }
      _4535 = _4492 - _4389;
      _4544 = 1.0f / ((1.19f / _4440) + (_4440 * 0.36f));
      _4549 = ((_4544 * (0.6f - (_4459 * 0.8f))) + 1.0f) * _4463;
      _4555 = 1.0f - (sqrt(saturate(1.0f - (_4549 * _4549))) * _4440);
      _4556 = _4555 * _4555;
      _4560 = 0.9534794f - ((_4556 * _4556) * (_4555 * 0.9534794f));
      _4561 = _4544 * _4549;
      _4566 = (sqrt(1.0f - (_4561 * _4561)) * 0.5f) / _4440;
      _4578 = ((_4560 * _4560) * (exp2((((_4535 * _4535) * -0.5f) / (_4481 * _4481)) * 1.442695f) / (_4481 * 2.5066283f))) * exp2(-5.741926f - (_4459 * 5.265837f));
      _4582 = _4492 - (_debugNormal.y * _4389);
      _4592 = 1.0f - (_4440 * 0.5f);
      _4593 = _4592 * _4592;
      _4597 = (_4593 * _4593) * (0.9534794f - (_4440 * 0.4767397f));
      _4599 = 0.9534794f - _4597;
      _4600 = 0.8f / _4440;
      _4616 = (((_4599 * _4599) * (_4597 + 0.046520565f)) * (exp2((((_4582 * _4582) * -0.5f) / (_4484 * _4484)) * 1.442695f) / (_4484 * 2.5066283f))) * exp2((_4459 * 24.525816f) + -24.208424f);
      _4623 = saturate(_4362);  // [sem: _4362_sat]
      _4633 = -0.0f - _4623;
      _4644 = saturate((_4362 + 1.0f) * 0.25f);  // [sem: expr_sat]
      _4649 = max(0.001f, dot(float3(_4150, _4151, _4152), float3(0.3f, 0.59f, 0.11f)));
      _4668 = ((((1.0f - abs(_4362)) - _4644) * 0.33f) + _4644) * 0.07957747f;
      _4670 = (exp2(log2(_4150 / _4649) * (1.0f - _3798)) * _4668) * sqrt(_4150);
      _4672 = (exp2(log2(_4151 / _4649) * (1.0f - _3799)) * _4668) * sqrt(_4151);
      _4674 = (exp2(log2(_4152 / _4649) * (1.0f - _3800)) * _4668) * sqrt(_4152);
      _4681 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4616 * exp2(log2(exp2(_4486)) * _4600)) + (_4578 * exp2(_4566 * _4486))) * _4633)))));
      _4682 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4616 * exp2(log2(exp2(_4487)) * _4600)) + (_4578 * exp2(_4566 * _4487))) * _4633)))));
      _4683 = min(2048.0f, (-0.0f - min(0.0f, min(0.0f, (((_4616 * exp2(log2(exp2(_4488)) * _4600)) + (_4578 * exp2(_4566 * _4488))) * _4633)))));
      _4693 = -0.0f - min(0.0f, ((_3798 * 0.31830987f) * min(0.0f, (-0.0f - ((_4531 * (lerp(_4420, 1.0f, _4419))) * _4623)))));
      _4694 = -0.0f - min(0.0f, ((_3799 * 0.31830987f) * min(0.0f, (-0.0f - ((_4531 * (lerp(_4421, 1.0f, _4419))) * _4623)))));
      _4695 = -0.0f - min(0.0f, ((_3800 * 0.31830987f) * min(0.0f, (-0.0f - ((_4531 * (lerp(_4422, 1.0f, _4419))) * _4623)))));
      if (!_4370) {
        _4697 = _4681;
        _4698 = _4682;
        _4699 = _4683;
        _4700 = _4693;
        _4701 = _4694;
        _4702 = _4695;
        _4703 = _4670;
        _4704 = _4672;
        _4705 = _4674;
        if (!_4371) {
          _4707 = (_4205 == 33);
          _4708 = (_4205 == 54);
          _4709 = _4707 || _4708;
          if (_4709) {
            _4724 = (saturate(_4361) * 0.31830987f) * (((saturate(1.0f - _effectiveMetallicForVelvet) + -1.0f) * _4209) + 1.0f);
            _4730 = max(dot(float3(_4150, _4151, _4152), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
            _4731 = sqrt(_4150);
            _4732 = sqrt(_4151);
            _4733 = sqrt(_4152);
            _4734 = _4731 - _4730;
            _4735 = _4732 - _4730;
            _4736 = _4733 - _4730;
            _4743 = saturate(1.0f - (pow(_4364, 4.0f)));  // [sem: expr_sat]
            _4756 = (((_4735 * _4206) + _4730) + ((_4735 * (_4209 - _4206)) * _4743)) * _4207;
            _4759 = saturate(1.0f - saturate(_4367));  // [sem: expr_sat]
            _4760 = _4759 * _4759;
            _4762 = (_4760 * _4760) * _4759;
            _4765 = _4762 * saturate(_4756 * 50.0f);
            _4766 = 1.0f - _4762;
            _4767 = _4766 * _4207;
            _4771 = (_4767 * (((_4734 * _4206) + _4730) + (_4743 * (_4734 * (_4209 - _4206))))) + _4765;
            _4772 = (_4766 * _4756) + _4765;
            _4773 = (_4767 * (((_4736 * _4206) + _4730) + ((_4736 * (_4209 - _4206)) * _4743))) + _4765;
            _4774 = min(_4366, 0.9999f);
            _4775 = _4774 * _4774;
            _4776 = 1.0f - _4775;
            _4788 = (((exp2(((-0.0f - _4775) / (_4776 * _4303)) * 1.442695f) * 4.0f) / (_4776 * _4776)) + 1.0f) / ((_4303 * 12.566371f) + 3.1415927f);
            _4792 = ((_4364 + _4362) - (_4364 * _4362)) * 4.0f;
            _4796 = (_4771 * _4788) / _4792;
            _4797 = (_4772 * _4788) / _4792;
            _4798 = (_4773 * _4788) / _4792;
            _4799 = 1.0f - _4302;
            _4811 = (((_4366 * _4303) - _4366) * _4366) + 1.0f;
            _4815 = (_4303 / ((_4811 * _4811) * 3.1415927f)) * (0.5f / ((((_4364 * _4799) + _4302) * _4361) + (_4364 * ((_4361 * _4799) + _4302))));
            _4831 = saturate(_4362);  // [sem: _4362_sat]
            _4836 = (_4208 * 1.5f) + 2.5f;
            _4837 = _4836 * _4836;
            _4847 = (max(0.0f, (0.3f - _4361)) * 0.25f) * ((exp2(_4837 * -0.48089835f) * 3.0f) + exp2(_4837 * -1.442695f));
            _4872 = (((1.0f - _4209) * 0.4774648f) * saturate(_4208)) * saturate((pow(_4366, 4.0f)) * exp2(log2(saturate(1.0f - abs(_4361))) * 3.0f));
            _4877 = (_4872 * _4731);
            _4878 = (_4872 * _4732);
            _4879 = (_4872 * _4733);
            _4880 = ((((max((_4815 * _4771), 0.0f) - _4796) * _4206) + _4796) * _4831);
            _4881 = ((((max((_4815 * _4772), 0.0f) - _4797) * _4206) + _4797) * _4831);
            _4882 = ((((max((_4815 * _4773), 0.0f) - _4798) * _4206) + _4798) * _4831);
            _4883 = (((_4731 * _3798) * _4847) + _4724);
            _4884 = (((_4732 * _3799) * _4847) + _4724);
            _4885 = (((_4733 * _3800) * _4847) + _4724);
            if (!_4707) {
              if (_4708) {
                _5049 = _4700;
                _5050 = _4701;
                _5051 = _4702;
                _5052 = _4703;
                _5053 = _4704;
                _5054 = _4705;
                if (_4245) {
                  _5057 = dot(float3(_1706, _1707, _1708), float3(_4240, _4241, _4242)) * 2.0f;
                  _5061 = _1706 - (_5057 * _4240);
                  _5062 = _1707 - (_5057 * _4241);
                  _5063 = _1708 - (_5057 * _4242);
                  _5064 = _4346 - _5061;
                  _5065 = _4347 - _5062;
                  _5066 = _4348 - _5063;
                  _5068 = rsqrt(dot(float3(_5064, _5065, _5066), float3(_5064, _5065, _5066)));  // [sem: invLength]
                  _5069 = _5064 * _5068;
                  _5070 = _5065 * _5068;
                  _5071 = _5066 * _5068;
                  _5072 = -0.0f - _5061;
                  _5073 = -0.0f - _5062;
                  _5074 = -0.0f - _5063;
                  _5076 = saturate(dot(float3(_4240, _4241, _4242), float3(_5072, _5073, _5074)));  // [sem: expr_sat]
                  _5078 = saturate(dot(float3(_4240, _4241, _4242), float3(_5069, _5070, _5071)));  // [sem: expr_sat]
                  _5080 = saturate(_4362);  // [sem: _4362_sat]
                  _5091 = 1.0f - ((_5078 * _5078) * 0.9f);
                  _5094 = (0.03183099f / (_5091 * _5091)) * (0.5f / ((((_5076 * 0.9f) + 0.1f) * _4362) + (_5076 * ((_4362 * 0.9f) + 0.1f))));
                  _5120 = _5052;
                  _5121 = _5053;
                  _5122 = _5054;
                  _5123 = dot(float3(_5072, _5073, _5074), float3(_5069, _5070, _5071));
                  _5124 = _5078;
                  _5125 = (((float(half(max((_5094 * _4150), 0.0f) * _5080)) - _5049) * 0.875f) + _5049);
                  _5126 = (((float(half(max((_5094 * _4151), 0.0f) * _5080)) - _5050) * 0.875f) + _5050);
                  _5127 = (((float(half(max((_5094 * _4152), 0.0f) * _5080)) - _5051) * 0.875f) + _5051);
                } else {
                  _5120 = _5052;
                  _5121 = _5053;
                  _5122 = _5054;
                  _5123 = _4367;
                  _5124 = _4366;
                  _5125 = _5049;
                  _5126 = _5050;
                  _5127 = _5051;
                }
              } else {
                _4888 = saturate(_4361);  // [sem: _4361_sat]
                _4889 = 1.0f - _4303;
                _4890 = 1.0f - _4369;
                _4891 = _4890 * _4890;
                _4894 = ((_4891 * _4891) * _4890) + _4369;
                _4895 = 1.0f - _4888;
                _4896 = _4895 * _4895;
                _4901 = 1.0f - _4364;
                _4902 = _4901 * _4901;
                _4929 = (_4888 * 0.31830987f) * ((((_4369 * ((((_4889 * 34.5f) + -59.0f) * _4889) + 24.5f)) * exp2(-0.0f - (max(((_4889 * 73.2f) + -21.2f), 8.9f) * sqrt(_4366)))) + _4894) + ((((1.0f - ((_4896 * _4896) * (_4895 * 0.75f))) * (1.0f - ((_4902 * _4902) * (_4901 * 0.75f)))) - _4894) * saturate((_4889 * 2.2f) + -0.5f)));
                _4932 = saturate(1.0f - saturate(_4367));  // [sem: expr_sat]
                _4933 = _4932 * _4932;
                _4935 = (_4933 * _4933) * _4932;
                _4938 = _4935 * saturate(_4300 * 50.0f);
                _4939 = 1.0f - _4935;
                _4943 = (_4939 * _4299) + _4938;
                _4944 = (_4939 * _4300) + _4938;
                _4945 = (_4939 * _4301) + _4938;
                if (!(_4205 == 29)) {
                  _4947 = saturate(_4362);  // [sem: _4362_sat]
                  _4948 = 1.0f - _4302;
                  _4960 = (((_4366 * _4303) - _4366) * _4366) + 1.0f;
                  _4964 = (_4303 / ((_4960 * _4960) * 3.1415927f)) * (0.5f / ((((_4364 * _4948) + _4302) * _4362) + (_4364 * ((_4362 * _4948) + _4302))));
                  _4975 = (max((_4964 * _4943), 0.0f) * _4947);
                  _4976 = (max((_4964 * _4944), 0.0f) * _4947);
                  _4977 = (max((_4964 * _4945), 0.0f) * _4947);
                } else {
                  _4975 = 0.0f;
                  _4976 = 0.0f;
                  _4977 = 0.0f;
                }
                if (_4276) {
                  if (_4205 == 65) {
                    _5021 = _4975;
                    _5022 = _4976;
                    _5023 = _4977;
                    _5026 = max(1e-06f, _exposure2.x);
                    _5035 = ((_4888 * 50.265484f) * (pow(_4364, 16.0f))) / (((_5026 * _5026) * 1e+06f) + 1.0f);
                    _5120 = ((((_5035 * _4150) - _4929) * _4204) + _4929);
                    _5121 = ((((_5035 * _4151) - _4929) * _4204) + _4929);
                    _5122 = ((((_5035 * _4152) - _4929) * _4204) + _4929);
                    _5123 = _4367;
                    _5124 = _4366;
                    _5125 = _5021;
                    _5126 = _5022;
                    _5127 = _5023;
                  } else {
                    _4985 = 1.0f - _4308;
                    _4997 = (((_4366 * _4309) - _4366) * _4366) + 1.0f;
                    _5001 = (_4309 / ((_4997 * _4997) * 3.1415927f)) * (0.5f / ((((_4364 * _4985) + _4308) * _4362) + (_4364 * ((_4362 * _4985) + _4308))));
                    _5008 = saturate(_4362) * 0.39990234f;
                    _5016 = ((max((_5001 * _4943), 0.0f) * _5008) + (_4975 * 0.60009766f));
                    _5017 = ((max((_5001 * _4944), 0.0f) * _5008) + (_4976 * 0.60009766f));
                    _5018 = ((max((_5001 * _4945), 0.0f) * _5008) + (_4977 * 0.60009766f));
                    if (_4205 == 65) {
                      _5021 = _5016;
                      _5022 = _5017;
                      _5023 = _5018;
                      _5026 = max(1e-06f, _exposure2.x);
                      _5035 = ((_4888 * 50.265484f) * (pow(_4364, 16.0f))) / (((_5026 * _5026) * 1e+06f) + 1.0f);
                      _5120 = ((((_5035 * _4150) - _4929) * _4204) + _4929);
                      _5121 = ((((_5035 * _4151) - _4929) * _4204) + _4929);
                      _5122 = ((((_5035 * _4152) - _4929) * _4204) + _4929);
                      _5123 = _4367;
                      _5124 = _4366;
                      _5125 = _5021;
                      _5126 = _5022;
                      _5127 = _5023;
                    } else {
                      _5049 = _5016;
                      _5050 = _5017;
                      _5051 = _5018;
                      _5052 = _4929;
                      _5053 = _4929;
                      _5054 = _4929;
                      if (_4245) {
                        _5057 = dot(float3(_1706, _1707, _1708), float3(_4240, _4241, _4242)) * 2.0f;
                        _5061 = _1706 - (_5057 * _4240);
                        _5062 = _1707 - (_5057 * _4241);
                        _5063 = _1708 - (_5057 * _4242);
                        _5064 = _4346 - _5061;
                        _5065 = _4347 - _5062;
                        _5066 = _4348 - _5063;
                        _5068 = rsqrt(dot(float3(_5064, _5065, _5066), float3(_5064, _5065, _5066)));  // [sem: invLength]
                        _5069 = _5064 * _5068;
                        _5070 = _5065 * _5068;
                        _5071 = _5066 * _5068;
                        _5072 = -0.0f - _5061;
                        _5073 = -0.0f - _5062;
                        _5074 = -0.0f - _5063;
                        _5076 = saturate(dot(float3(_4240, _4241, _4242), float3(_5072, _5073, _5074)));  // [sem: expr_sat]
                        _5078 = saturate(dot(float3(_4240, _4241, _4242), float3(_5069, _5070, _5071)));  // [sem: expr_sat]
                        _5080 = saturate(_4362);  // [sem: _4362_sat]
                        _5091 = 1.0f - ((_5078 * _5078) * 0.9f);
                        _5094 = (0.03183099f / (_5091 * _5091)) * (0.5f / ((((_5076 * 0.9f) + 0.1f) * _4362) + (_5076 * ((_4362 * 0.9f) + 0.1f))));
                        _5120 = _5052;
                        _5121 = _5053;
                        _5122 = _5054;
                        _5123 = dot(float3(_5072, _5073, _5074), float3(_5069, _5070, _5071));
                        _5124 = _5078;
                        _5125 = (((float(half(max((_5094 * _4150), 0.0f) * _5080)) - _5049) * 0.875f) + _5049);
                        _5126 = (((float(half(max((_5094 * _4151), 0.0f) * _5080)) - _5050) * 0.875f) + _5050);
                        _5127 = (((float(half(max((_5094 * _4152), 0.0f) * _5080)) - _5051) * 0.875f) + _5051);
                      } else {
                        _5120 = _5052;
                        _5121 = _5053;
                        _5122 = _5054;
                        _5123 = _4367;
                        _5124 = _4366;
                        _5125 = _5049;
                        _5126 = _5050;
                        _5127 = _5051;
                      }
                    }
                  }
                } else {
                  _5016 = _4975;
                  _5017 = _4976;
                  _5018 = _4977;
                  if (_4205 == 65) {
                    _5021 = _5016;
                    _5022 = _5017;
                    _5023 = _5018;
                    _5026 = max(1e-06f, _exposure2.x);
                    _5035 = ((_4888 * 50.265484f) * (pow(_4364, 16.0f))) / (((_5026 * _5026) * 1e+06f) + 1.0f);
                    _5120 = ((((_5035 * _4150) - _4929) * _4204) + _4929);
                    _5121 = ((((_5035 * _4151) - _4929) * _4204) + _4929);
                    _5122 = ((((_5035 * _4152) - _4929) * _4204) + _4929);
                    _5123 = _4367;
                    _5124 = _4366;
                    _5125 = _5021;
                    _5126 = _5022;
                    _5127 = _5023;
                  } else {
                    _5049 = _5016;
                    _5050 = _5017;
                    _5051 = _5018;
                    _5052 = _4929;
                    _5053 = _4929;
                    _5054 = _4929;
                    if (_4245) {
                      _5057 = dot(float3(_1706, _1707, _1708), float3(_4240, _4241, _4242)) * 2.0f;
                      _5061 = _1706 - (_5057 * _4240);
                      _5062 = _1707 - (_5057 * _4241);
                      _5063 = _1708 - (_5057 * _4242);
                      _5064 = _4346 - _5061;
                      _5065 = _4347 - _5062;
                      _5066 = _4348 - _5063;
                      _5068 = rsqrt(dot(float3(_5064, _5065, _5066), float3(_5064, _5065, _5066)));  // [sem: invLength]
                      _5069 = _5064 * _5068;
                      _5070 = _5065 * _5068;
                      _5071 = _5066 * _5068;
                      _5072 = -0.0f - _5061;
                      _5073 = -0.0f - _5062;
                      _5074 = -0.0f - _5063;
                      _5076 = saturate(dot(float3(_4240, _4241, _4242), float3(_5072, _5073, _5074)));  // [sem: expr_sat]
                      _5078 = saturate(dot(float3(_4240, _4241, _4242), float3(_5069, _5070, _5071)));  // [sem: expr_sat]
                      _5080 = saturate(_4362);  // [sem: _4362_sat]
                      _5091 = 1.0f - ((_5078 * _5078) * 0.9f);
                      _5094 = (0.03183099f / (_5091 * _5091)) * (0.5f / ((((_5076 * 0.9f) + 0.1f) * _4362) + (_5076 * ((_4362 * 0.9f) + 0.1f))));
                      _5120 = _5052;
                      _5121 = _5053;
                      _5122 = _5054;
                      _5123 = dot(float3(_5072, _5073, _5074), float3(_5069, _5070, _5071));
                      _5124 = _5078;
                      _5125 = (((float(half(max((_5094 * _4150), 0.0f) * _5080)) - _5049) * 0.875f) + _5049);
                      _5126 = (((float(half(max((_5094 * _4151), 0.0f) * _5080)) - _5050) * 0.875f) + _5050);
                      _5127 = (((float(half(max((_5094 * _4152), 0.0f) * _5080)) - _5051) * 0.875f) + _5051);
                    } else {
                      _5120 = _5052;
                      _5121 = _5053;
                      _5122 = _5054;
                      _5123 = _4367;
                      _5124 = _4366;
                      _5125 = _5049;
                      _5126 = _5050;
                      _5127 = _5051;
                    }
                  }
                }
              }
            } else {
              _5120 = _4703;
              _5121 = _4704;
              _5122 = _4705;
              _5123 = _4367;
              _5124 = _4366;
              _5125 = _4700;
              _5126 = _4701;
              _5127 = _4702;
            }
            _5149 = select(_4709, _4880, _5125) * _3798;
            _5150 = select(_4709, _4881, _5126) * _3799;
            _5151 = select(_4709, _4882, _5127) * _3800;
            _5159 = _5123;
            _5160 = _5124;
            _5161 = select(_4709, 0.0f, _4697);
            _5162 = select(_4709, 0.0f, _4698);
            _5163 = select(_4709, 0.0f, _4699);
            _5164 = select(_4709, (_5149 + _4877), _5149);
            _5165 = select(_4709, (_5150 + _4878), _5150);
            _5166 = select(_4709, (_5151 + _4879), _5151);
            _5167 = (select(_4709, _4883, (-0.0f - min(-0.0f, (-0.0f - _5120)))) * _3798);
            _5168 = (select(_4709, _4884, (-0.0f - min(-0.0f, (-0.0f - _5121)))) * _3799);
            _5169 = (select(_4709, _4885, (-0.0f - min(-0.0f, (-0.0f - _5122)))) * _3800);
          } else {
            if ((_4361 > 0.0f) || (_4362 > 0.0f)) {
              _4877 = 0.0f;
              _4878 = 0.0f;
              _4879 = 0.0f;
              _4880 = 0.0f;
              _4881 = 0.0f;
              _4882 = 0.0f;
              _4883 = 0.0f;
              _4884 = 0.0f;
              _4885 = 0.0f;
              if (!_4707) {
                if (_4708) {
                  _5049 = _4700;
                  _5050 = _4701;
                  _5051 = _4702;
                  _5052 = _4703;
                  _5053 = _4704;
                  _5054 = _4705;
                  if (_4245) {
                    _5057 = dot(float3(_1706, _1707, _1708), float3(_4240, _4241, _4242)) * 2.0f;
                    _5061 = _1706 - (_5057 * _4240);
                    _5062 = _1707 - (_5057 * _4241);
                    _5063 = _1708 - (_5057 * _4242);
                    _5064 = _4346 - _5061;
                    _5065 = _4347 - _5062;
                    _5066 = _4348 - _5063;
                    _5068 = rsqrt(dot(float3(_5064, _5065, _5066), float3(_5064, _5065, _5066)));  // [sem: invLength]
                    _5069 = _5064 * _5068;
                    _5070 = _5065 * _5068;
                    _5071 = _5066 * _5068;
                    _5072 = -0.0f - _5061;
                    _5073 = -0.0f - _5062;
                    _5074 = -0.0f - _5063;
                    _5076 = saturate(dot(float3(_4240, _4241, _4242), float3(_5072, _5073, _5074)));  // [sem: expr_sat]
                    _5078 = saturate(dot(float3(_4240, _4241, _4242), float3(_5069, _5070, _5071)));  // [sem: expr_sat]
                    _5080 = saturate(_4362);  // [sem: _4362_sat]
                    _5091 = 1.0f - ((_5078 * _5078) * 0.9f);
                    _5094 = (0.03183099f / (_5091 * _5091)) * (0.5f / ((((_5076 * 0.9f) + 0.1f) * _4362) + (_5076 * ((_4362 * 0.9f) + 0.1f))));
                    _5120 = _5052;
                    _5121 = _5053;
                    _5122 = _5054;
                    _5123 = dot(float3(_5072, _5073, _5074), float3(_5069, _5070, _5071));
                    _5124 = _5078;
                    _5125 = (((float(half(max((_5094 * _4150), 0.0f) * _5080)) - _5049) * 0.875f) + _5049);
                    _5126 = (((float(half(max((_5094 * _4151), 0.0f) * _5080)) - _5050) * 0.875f) + _5050);
                    _5127 = (((float(half(max((_5094 * _4152), 0.0f) * _5080)) - _5051) * 0.875f) + _5051);
                  } else {
                    _5120 = _5052;
                    _5121 = _5053;
                    _5122 = _5054;
                    _5123 = _4367;
                    _5124 = _4366;
                    _5125 = _5049;
                    _5126 = _5050;
                    _5127 = _5051;
                  }
                } else {
                  _4888 = saturate(_4361);  // [sem: _4361_sat]
                  _4889 = 1.0f - _4303;
                  _4890 = 1.0f - _4369;
                  _4891 = _4890 * _4890;
                  _4894 = ((_4891 * _4891) * _4890) + _4369;
                  _4895 = 1.0f - _4888;
                  _4896 = _4895 * _4895;
                  _4901 = 1.0f - _4364;
                  _4902 = _4901 * _4901;
                  _4929 = (_4888 * 0.31830987f) * ((((_4369 * ((((_4889 * 34.5f) + -59.0f) * _4889) + 24.5f)) * exp2(-0.0f - (max(((_4889 * 73.2f) + -21.2f), 8.9f) * sqrt(_4366)))) + _4894) + ((((1.0f - ((_4896 * _4896) * (_4895 * 0.75f))) * (1.0f - ((_4902 * _4902) * (_4901 * 0.75f)))) - _4894) * saturate((_4889 * 2.2f) + -0.5f)));
                  _4932 = saturate(1.0f - saturate(_4367));  // [sem: expr_sat]
                  _4933 = _4932 * _4932;
                  _4935 = (_4933 * _4933) * _4932;
                  _4938 = _4935 * saturate(_4300 * 50.0f);
                  _4939 = 1.0f - _4935;
                  _4943 = (_4939 * _4299) + _4938;
                  _4944 = (_4939 * _4300) + _4938;
                  _4945 = (_4939 * _4301) + _4938;
                  if (!(_4205 == 29)) {
                    _4947 = saturate(_4362);  // [sem: _4362_sat]
                    _4948 = 1.0f - _4302;
                    _4960 = (((_4366 * _4303) - _4366) * _4366) + 1.0f;
                    _4964 = (_4303 / ((_4960 * _4960) * 3.1415927f)) * (0.5f / ((((_4364 * _4948) + _4302) * _4362) + (_4364 * ((_4362 * _4948) + _4302))));
                    _4975 = (max((_4964 * _4943), 0.0f) * _4947);
                    _4976 = (max((_4964 * _4944), 0.0f) * _4947);
                    _4977 = (max((_4964 * _4945), 0.0f) * _4947);
                  } else {
                    _4975 = 0.0f;
                    _4976 = 0.0f;
                    _4977 = 0.0f;
                  }
                  if (_4276) {
                    if (_4205 == 65) {
                      _5021 = _4975;
                      _5022 = _4976;
                      _5023 = _4977;
                      _5026 = max(1e-06f, _exposure2.x);
                      _5035 = ((_4888 * 50.265484f) * (pow(_4364, 16.0f))) / (((_5026 * _5026) * 1e+06f) + 1.0f);
                      _5120 = ((((_5035 * _4150) - _4929) * _4204) + _4929);
                      _5121 = ((((_5035 * _4151) - _4929) * _4204) + _4929);
                      _5122 = ((((_5035 * _4152) - _4929) * _4204) + _4929);
                      _5123 = _4367;
                      _5124 = _4366;
                      _5125 = _5021;
                      _5126 = _5022;
                      _5127 = _5023;
                    } else {
                      _4985 = 1.0f - _4308;
                      _4997 = (((_4366 * _4309) - _4366) * _4366) + 1.0f;
                      _5001 = (_4309 / ((_4997 * _4997) * 3.1415927f)) * (0.5f / ((((_4364 * _4985) + _4308) * _4362) + (_4364 * ((_4362 * _4985) + _4308))));
                      _5008 = saturate(_4362) * 0.39990234f;
                      _5016 = ((max((_5001 * _4943), 0.0f) * _5008) + (_4975 * 0.60009766f));
                      _5017 = ((max((_5001 * _4944), 0.0f) * _5008) + (_4976 * 0.60009766f));
                      _5018 = ((max((_5001 * _4945), 0.0f) * _5008) + (_4977 * 0.60009766f));
                      if (_4205 == 65) {
                        _5021 = _5016;
                        _5022 = _5017;
                        _5023 = _5018;
                        _5026 = max(1e-06f, _exposure2.x);
                        _5035 = ((_4888 * 50.265484f) * (pow(_4364, 16.0f))) / (((_5026 * _5026) * 1e+06f) + 1.0f);
                        _5120 = ((((_5035 * _4150) - _4929) * _4204) + _4929);
                        _5121 = ((((_5035 * _4151) - _4929) * _4204) + _4929);
                        _5122 = ((((_5035 * _4152) - _4929) * _4204) + _4929);
                        _5123 = _4367;
                        _5124 = _4366;
                        _5125 = _5021;
                        _5126 = _5022;
                        _5127 = _5023;
                      } else {
                        _5049 = _5016;
                        _5050 = _5017;
                        _5051 = _5018;
                        _5052 = _4929;
                        _5053 = _4929;
                        _5054 = _4929;
                        if (_4245) {
                          _5057 = dot(float3(_1706, _1707, _1708), float3(_4240, _4241, _4242)) * 2.0f;
                          _5061 = _1706 - (_5057 * _4240);
                          _5062 = _1707 - (_5057 * _4241);
                          _5063 = _1708 - (_5057 * _4242);
                          _5064 = _4346 - _5061;
                          _5065 = _4347 - _5062;
                          _5066 = _4348 - _5063;
                          _5068 = rsqrt(dot(float3(_5064, _5065, _5066), float3(_5064, _5065, _5066)));  // [sem: invLength]
                          _5069 = _5064 * _5068;
                          _5070 = _5065 * _5068;
                          _5071 = _5066 * _5068;
                          _5072 = -0.0f - _5061;
                          _5073 = -0.0f - _5062;
                          _5074 = -0.0f - _5063;
                          _5076 = saturate(dot(float3(_4240, _4241, _4242), float3(_5072, _5073, _5074)));  // [sem: expr_sat]
                          _5078 = saturate(dot(float3(_4240, _4241, _4242), float3(_5069, _5070, _5071)));  // [sem: expr_sat]
                          _5080 = saturate(_4362);  // [sem: _4362_sat]
                          _5091 = 1.0f - ((_5078 * _5078) * 0.9f);
                          _5094 = (0.03183099f / (_5091 * _5091)) * (0.5f / ((((_5076 * 0.9f) + 0.1f) * _4362) + (_5076 * ((_4362 * 0.9f) + 0.1f))));
                          _5120 = _5052;
                          _5121 = _5053;
                          _5122 = _5054;
                          _5123 = dot(float3(_5072, _5073, _5074), float3(_5069, _5070, _5071));
                          _5124 = _5078;
                          _5125 = (((float(half(max((_5094 * _4150), 0.0f) * _5080)) - _5049) * 0.875f) + _5049);
                          _5126 = (((float(half(max((_5094 * _4151), 0.0f) * _5080)) - _5050) * 0.875f) + _5050);
                          _5127 = (((float(half(max((_5094 * _4152), 0.0f) * _5080)) - _5051) * 0.875f) + _5051);
                        } else {
                          _5120 = _5052;
                          _5121 = _5053;
                          _5122 = _5054;
                          _5123 = _4367;
                          _5124 = _4366;
                          _5125 = _5049;
                          _5126 = _5050;
                          _5127 = _5051;
                        }
                      }
                    }
                  } else {
                    _5016 = _4975;
                    _5017 = _4976;
                    _5018 = _4977;
                    if (_4205 == 65) {
                      _5021 = _5016;
                      _5022 = _5017;
                      _5023 = _5018;
                      _5026 = max(1e-06f, _exposure2.x);
                      _5035 = ((_4888 * 50.265484f) * (pow(_4364, 16.0f))) / (((_5026 * _5026) * 1e+06f) + 1.0f);
                      _5120 = ((((_5035 * _4150) - _4929) * _4204) + _4929);
                      _5121 = ((((_5035 * _4151) - _4929) * _4204) + _4929);
                      _5122 = ((((_5035 * _4152) - _4929) * _4204) + _4929);
                      _5123 = _4367;
                      _5124 = _4366;
                      _5125 = _5021;
                      _5126 = _5022;
                      _5127 = _5023;
                    } else {
                      _5049 = _5016;
                      _5050 = _5017;
                      _5051 = _5018;
                      _5052 = _4929;
                      _5053 = _4929;
                      _5054 = _4929;
                      if (_4245) {
                        _5057 = dot(float3(_1706, _1707, _1708), float3(_4240, _4241, _4242)) * 2.0f;
                        _5061 = _1706 - (_5057 * _4240);
                        _5062 = _1707 - (_5057 * _4241);
                        _5063 = _1708 - (_5057 * _4242);
                        _5064 = _4346 - _5061;
                        _5065 = _4347 - _5062;
                        _5066 = _4348 - _5063;
                        _5068 = rsqrt(dot(float3(_5064, _5065, _5066), float3(_5064, _5065, _5066)));  // [sem: invLength]
                        _5069 = _5064 * _5068;
                        _5070 = _5065 * _5068;
                        _5071 = _5066 * _5068;
                        _5072 = -0.0f - _5061;
                        _5073 = -0.0f - _5062;
                        _5074 = -0.0f - _5063;
                        _5076 = saturate(dot(float3(_4240, _4241, _4242), float3(_5072, _5073, _5074)));  // [sem: expr_sat]
                        _5078 = saturate(dot(float3(_4240, _4241, _4242), float3(_5069, _5070, _5071)));  // [sem: expr_sat]
                        _5080 = saturate(_4362);  // [sem: _4362_sat]
                        _5091 = 1.0f - ((_5078 * _5078) * 0.9f);
                        _5094 = (0.03183099f / (_5091 * _5091)) * (0.5f / ((((_5076 * 0.9f) + 0.1f) * _4362) + (_5076 * ((_4362 * 0.9f) + 0.1f))));
                        _5120 = _5052;
                        _5121 = _5053;
                        _5122 = _5054;
                        _5123 = dot(float3(_5072, _5073, _5074), float3(_5069, _5070, _5071));
                        _5124 = _5078;
                        _5125 = (((float(half(max((_5094 * _4150), 0.0f) * _5080)) - _5049) * 0.875f) + _5049);
                        _5126 = (((float(half(max((_5094 * _4151), 0.0f) * _5080)) - _5050) * 0.875f) + _5050);
                        _5127 = (((float(half(max((_5094 * _4152), 0.0f) * _5080)) - _5051) * 0.875f) + _5051);
                      } else {
                        _5120 = _5052;
                        _5121 = _5053;
                        _5122 = _5054;
                        _5123 = _4367;
                        _5124 = _4366;
                        _5125 = _5049;
                        _5126 = _5050;
                        _5127 = _5051;
                      }
                    }
                  }
                }
              } else {
                _5120 = _4703;
                _5121 = _4704;
                _5122 = _4705;
                _5123 = _4367;
                _5124 = _4366;
                _5125 = _4700;
                _5126 = _4701;
                _5127 = _4702;
              }
              _5149 = select(_4709, _4880, _5125) * _3798;
              _5150 = select(_4709, _4881, _5126) * _3799;
              _5151 = select(_4709, _4882, _5127) * _3800;
              _5159 = _5123;
              _5160 = _5124;
              _5161 = select(_4709, 0.0f, _4697);
              _5162 = select(_4709, 0.0f, _4698);
              _5163 = select(_4709, 0.0f, _4699);
              _5164 = select(_4709, (_5149 + _4877), _5149);
              _5165 = select(_4709, (_5150 + _4878), _5150);
              _5166 = select(_4709, (_5151 + _4879), _5151);
              _5167 = (select(_4709, _4883, (-0.0f - min(-0.0f, (-0.0f - _5120)))) * _3798);
              _5168 = (select(_4709, _4884, (-0.0f - min(-0.0f, (-0.0f - _5121)))) * _3799);
              _5169 = (select(_4709, _4885, (-0.0f - min(-0.0f, (-0.0f - _5122)))) * _3800);
            } else {
              _5159 = _4367;
              _5160 = _4366;
              _5161 = _4697;
              _5162 = _4698;
              _5163 = _4699;
              _5164 = _4700;
              _5165 = _4701;
              _5166 = _4702;
              _5167 = _4703;
              _5168 = _4704;
              _5169 = _4705;
            }
          }
        } else {
          _5159 = _4367;
          _5160 = _4366;
          _5161 = _4697;
          _5162 = _4698;
          _5163 = _4699;
          _5164 = _4700;
          _5165 = _4701;
          _5166 = _4702;
          _5167 = _4703;
          _5168 = _4704;
          _5169 = _4705;
        }
      } else {
        _5159 = _4367;
        _5160 = _4366;
        _5161 = _4681;
        _5162 = _4682;
        _5163 = _4683;
        _5164 = _4693;
        _5165 = _4694;
        _5166 = _4695;
        _5167 = _4670;
        _5168 = _4672;
        _5169 = _4674;
      }
    } else {
      _4697 = 0.0f;
      _4698 = 0.0f;
      _4699 = 0.0f;
      _4700 = 0.0f;
      _4701 = 0.0f;
      _4702 = 0.0f;
      _4703 = 0.0f;
      _4704 = 0.0f;
      _4705 = 0.0f;
      if (!_4371) {
        _4707 = (_4205 == 33);
        _4708 = (_4205 == 54);
        _4709 = _4707 || _4708;
        if (_4709) {
          _4724 = (saturate(_4361) * 0.31830987f) * (((saturate(1.0f - _effectiveMetallicForVelvet) + -1.0f) * _4209) + 1.0f);
          _4730 = max(dot(float3(_4150, _4151, _4152), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
          _4731 = sqrt(_4150);
          _4732 = sqrt(_4151);
          _4733 = sqrt(_4152);
          _4734 = _4731 - _4730;
          _4735 = _4732 - _4730;
          _4736 = _4733 - _4730;
          _4743 = saturate(1.0f - (pow(_4364, 4.0f)));  // [sem: expr_sat]
          _4756 = (((_4735 * _4206) + _4730) + ((_4735 * (_4209 - _4206)) * _4743)) * _4207;
          _4759 = saturate(1.0f - saturate(_4367));  // [sem: expr_sat]
          _4760 = _4759 * _4759;
          _4762 = (_4760 * _4760) * _4759;
          _4765 = _4762 * saturate(_4756 * 50.0f);
          _4766 = 1.0f - _4762;
          _4767 = _4766 * _4207;
          _4771 = (_4767 * (((_4734 * _4206) + _4730) + (_4743 * (_4734 * (_4209 - _4206))))) + _4765;
          _4772 = (_4766 * _4756) + _4765;
          _4773 = (_4767 * (((_4736 * _4206) + _4730) + ((_4736 * (_4209 - _4206)) * _4743))) + _4765;
          _4774 = min(_4366, 0.9999f);
          _4775 = _4774 * _4774;
          _4776 = 1.0f - _4775;
          _4788 = (((exp2(((-0.0f - _4775) / (_4776 * _4303)) * 1.442695f) * 4.0f) / (_4776 * _4776)) + 1.0f) / ((_4303 * 12.566371f) + 3.1415927f);
          _4792 = ((_4364 + _4362) - (_4364 * _4362)) * 4.0f;
          _4796 = (_4771 * _4788) / _4792;
          _4797 = (_4772 * _4788) / _4792;
          _4798 = (_4773 * _4788) / _4792;
          _4799 = 1.0f - _4302;
          _4811 = (((_4366 * _4303) - _4366) * _4366) + 1.0f;
          _4815 = (_4303 / ((_4811 * _4811) * 3.1415927f)) * (0.5f / ((((_4364 * _4799) + _4302) * _4361) + (_4364 * ((_4361 * _4799) + _4302))));
          _4831 = saturate(_4362);  // [sem: _4362_sat]
          _4836 = (_4208 * 1.5f) + 2.5f;
          _4837 = _4836 * _4836;
          _4847 = (max(0.0f, (0.3f - _4361)) * 0.25f) * ((exp2(_4837 * -0.48089835f) * 3.0f) + exp2(_4837 * -1.442695f));
          _4872 = (((1.0f - _4209) * 0.4774648f) * saturate(_4208)) * saturate((pow(_4366, 4.0f)) * exp2(log2(saturate(1.0f - abs(_4361))) * 3.0f));
          _4877 = (_4872 * _4731);
          _4878 = (_4872 * _4732);
          _4879 = (_4872 * _4733);
          _4880 = ((((max((_4815 * _4771), 0.0f) - _4796) * _4206) + _4796) * _4831);
          _4881 = ((((max((_4815 * _4772), 0.0f) - _4797) * _4206) + _4797) * _4831);
          _4882 = ((((max((_4815 * _4773), 0.0f) - _4798) * _4206) + _4798) * _4831);
          _4883 = (((_4731 * _3798) * _4847) + _4724);
          _4884 = (((_4732 * _3799) * _4847) + _4724);
          _4885 = (((_4733 * _3800) * _4847) + _4724);
          if (!_4707) {
            if (_4708) {
              _5049 = _4700;
              _5050 = _4701;
              _5051 = _4702;
              _5052 = _4703;
              _5053 = _4704;
              _5054 = _4705;
              if (_4245) {
                _5057 = dot(float3(_1706, _1707, _1708), float3(_4240, _4241, _4242)) * 2.0f;
                _5061 = _1706 - (_5057 * _4240);
                _5062 = _1707 - (_5057 * _4241);
                _5063 = _1708 - (_5057 * _4242);
                _5064 = _4346 - _5061;
                _5065 = _4347 - _5062;
                _5066 = _4348 - _5063;
                _5068 = rsqrt(dot(float3(_5064, _5065, _5066), float3(_5064, _5065, _5066)));  // [sem: invLength]
                _5069 = _5064 * _5068;
                _5070 = _5065 * _5068;
                _5071 = _5066 * _5068;
                _5072 = -0.0f - _5061;
                _5073 = -0.0f - _5062;
                _5074 = -0.0f - _5063;
                _5076 = saturate(dot(float3(_4240, _4241, _4242), float3(_5072, _5073, _5074)));  // [sem: expr_sat]
                _5078 = saturate(dot(float3(_4240, _4241, _4242), float3(_5069, _5070, _5071)));  // [sem: expr_sat]
                _5080 = saturate(_4362);  // [sem: _4362_sat]
                _5091 = 1.0f - ((_5078 * _5078) * 0.9f);
                _5094 = (0.03183099f / (_5091 * _5091)) * (0.5f / ((((_5076 * 0.9f) + 0.1f) * _4362) + (_5076 * ((_4362 * 0.9f) + 0.1f))));
                _5120 = _5052;
                _5121 = _5053;
                _5122 = _5054;
                _5123 = dot(float3(_5072, _5073, _5074), float3(_5069, _5070, _5071));
                _5124 = _5078;
                _5125 = (((float(half(max((_5094 * _4150), 0.0f) * _5080)) - _5049) * 0.875f) + _5049);
                _5126 = (((float(half(max((_5094 * _4151), 0.0f) * _5080)) - _5050) * 0.875f) + _5050);
                _5127 = (((float(half(max((_5094 * _4152), 0.0f) * _5080)) - _5051) * 0.875f) + _5051);
              } else {
                _5120 = _5052;
                _5121 = _5053;
                _5122 = _5054;
                _5123 = _4367;
                _5124 = _4366;
                _5125 = _5049;
                _5126 = _5050;
                _5127 = _5051;
              }
            } else {
              _4888 = saturate(_4361);  // [sem: _4361_sat]
              _4889 = 1.0f - _4303;
              _4890 = 1.0f - _4369;
              _4891 = _4890 * _4890;
              _4894 = ((_4891 * _4891) * _4890) + _4369;
              _4895 = 1.0f - _4888;
              _4896 = _4895 * _4895;
              _4901 = 1.0f - _4364;
              _4902 = _4901 * _4901;
              _4929 = (_4888 * 0.31830987f) * ((((_4369 * ((((_4889 * 34.5f) + -59.0f) * _4889) + 24.5f)) * exp2(-0.0f - (max(((_4889 * 73.2f) + -21.2f), 8.9f) * sqrt(_4366)))) + _4894) + ((((1.0f - ((_4896 * _4896) * (_4895 * 0.75f))) * (1.0f - ((_4902 * _4902) * (_4901 * 0.75f)))) - _4894) * saturate((_4889 * 2.2f) + -0.5f)));
              _4932 = saturate(1.0f - saturate(_4367));  // [sem: expr_sat]
              _4933 = _4932 * _4932;
              _4935 = (_4933 * _4933) * _4932;
              _4938 = _4935 * saturate(_4300 * 50.0f);
              _4939 = 1.0f - _4935;
              _4943 = (_4939 * _4299) + _4938;
              _4944 = (_4939 * _4300) + _4938;
              _4945 = (_4939 * _4301) + _4938;
              if (!(_4205 == 29)) {
                _4947 = saturate(_4362);  // [sem: _4362_sat]
                _4948 = 1.0f - _4302;
                _4960 = (((_4366 * _4303) - _4366) * _4366) + 1.0f;
                _4964 = (_4303 / ((_4960 * _4960) * 3.1415927f)) * (0.5f / ((((_4364 * _4948) + _4302) * _4362) + (_4364 * ((_4362 * _4948) + _4302))));
                _4975 = (max((_4964 * _4943), 0.0f) * _4947);
                _4976 = (max((_4964 * _4944), 0.0f) * _4947);
                _4977 = (max((_4964 * _4945), 0.0f) * _4947);
              } else {
                _4975 = 0.0f;
                _4976 = 0.0f;
                _4977 = 0.0f;
              }
              if (_4276) {
                if (_4205 == 65) {
                  _5021 = _4975;
                  _5022 = _4976;
                  _5023 = _4977;
                  _5026 = max(1e-06f, _exposure2.x);
                  _5035 = ((_4888 * 50.265484f) * (pow(_4364, 16.0f))) / (((_5026 * _5026) * 1e+06f) + 1.0f);
                  _5120 = ((((_5035 * _4150) - _4929) * _4204) + _4929);
                  _5121 = ((((_5035 * _4151) - _4929) * _4204) + _4929);
                  _5122 = ((((_5035 * _4152) - _4929) * _4204) + _4929);
                  _5123 = _4367;
                  _5124 = _4366;
                  _5125 = _5021;
                  _5126 = _5022;
                  _5127 = _5023;
                } else {
                  _4985 = 1.0f - _4308;
                  _4997 = (((_4366 * _4309) - _4366) * _4366) + 1.0f;
                  _5001 = (_4309 / ((_4997 * _4997) * 3.1415927f)) * (0.5f / ((((_4364 * _4985) + _4308) * _4362) + (_4364 * ((_4362 * _4985) + _4308))));
                  _5008 = saturate(_4362) * 0.39990234f;
                  _5016 = ((max((_5001 * _4943), 0.0f) * _5008) + (_4975 * 0.60009766f));
                  _5017 = ((max((_5001 * _4944), 0.0f) * _5008) + (_4976 * 0.60009766f));
                  _5018 = ((max((_5001 * _4945), 0.0f) * _5008) + (_4977 * 0.60009766f));
                  if (_4205 == 65) {
                    _5021 = _5016;
                    _5022 = _5017;
                    _5023 = _5018;
                    _5026 = max(1e-06f, _exposure2.x);
                    _5035 = ((_4888 * 50.265484f) * (pow(_4364, 16.0f))) / (((_5026 * _5026) * 1e+06f) + 1.0f);
                    _5120 = ((((_5035 * _4150) - _4929) * _4204) + _4929);
                    _5121 = ((((_5035 * _4151) - _4929) * _4204) + _4929);
                    _5122 = ((((_5035 * _4152) - _4929) * _4204) + _4929);
                    _5123 = _4367;
                    _5124 = _4366;
                    _5125 = _5021;
                    _5126 = _5022;
                    _5127 = _5023;
                  } else {
                    _5049 = _5016;
                    _5050 = _5017;
                    _5051 = _5018;
                    _5052 = _4929;
                    _5053 = _4929;
                    _5054 = _4929;
                    if (_4245) {
                      _5057 = dot(float3(_1706, _1707, _1708), float3(_4240, _4241, _4242)) * 2.0f;
                      _5061 = _1706 - (_5057 * _4240);
                      _5062 = _1707 - (_5057 * _4241);
                      _5063 = _1708 - (_5057 * _4242);
                      _5064 = _4346 - _5061;
                      _5065 = _4347 - _5062;
                      _5066 = _4348 - _5063;
                      _5068 = rsqrt(dot(float3(_5064, _5065, _5066), float3(_5064, _5065, _5066)));  // [sem: invLength]
                      _5069 = _5064 * _5068;
                      _5070 = _5065 * _5068;
                      _5071 = _5066 * _5068;
                      _5072 = -0.0f - _5061;
                      _5073 = -0.0f - _5062;
                      _5074 = -0.0f - _5063;
                      _5076 = saturate(dot(float3(_4240, _4241, _4242), float3(_5072, _5073, _5074)));  // [sem: expr_sat]
                      _5078 = saturate(dot(float3(_4240, _4241, _4242), float3(_5069, _5070, _5071)));  // [sem: expr_sat]
                      _5080 = saturate(_4362);  // [sem: _4362_sat]
                      _5091 = 1.0f - ((_5078 * _5078) * 0.9f);
                      _5094 = (0.03183099f / (_5091 * _5091)) * (0.5f / ((((_5076 * 0.9f) + 0.1f) * _4362) + (_5076 * ((_4362 * 0.9f) + 0.1f))));
                      _5120 = _5052;
                      _5121 = _5053;
                      _5122 = _5054;
                      _5123 = dot(float3(_5072, _5073, _5074), float3(_5069, _5070, _5071));
                      _5124 = _5078;
                      _5125 = (((float(half(max((_5094 * _4150), 0.0f) * _5080)) - _5049) * 0.875f) + _5049);
                      _5126 = (((float(half(max((_5094 * _4151), 0.0f) * _5080)) - _5050) * 0.875f) + _5050);
                      _5127 = (((float(half(max((_5094 * _4152), 0.0f) * _5080)) - _5051) * 0.875f) + _5051);
                    } else {
                      _5120 = _5052;
                      _5121 = _5053;
                      _5122 = _5054;
                      _5123 = _4367;
                      _5124 = _4366;
                      _5125 = _5049;
                      _5126 = _5050;
                      _5127 = _5051;
                    }
                  }
                }
              } else {
                _5016 = _4975;
                _5017 = _4976;
                _5018 = _4977;
                if (_4205 == 65) {
                  _5021 = _5016;
                  _5022 = _5017;
                  _5023 = _5018;
                  _5026 = max(1e-06f, _exposure2.x);
                  _5035 = ((_4888 * 50.265484f) * (pow(_4364, 16.0f))) / (((_5026 * _5026) * 1e+06f) + 1.0f);
                  _5120 = ((((_5035 * _4150) - _4929) * _4204) + _4929);
                  _5121 = ((((_5035 * _4151) - _4929) * _4204) + _4929);
                  _5122 = ((((_5035 * _4152) - _4929) * _4204) + _4929);
                  _5123 = _4367;
                  _5124 = _4366;
                  _5125 = _5021;
                  _5126 = _5022;
                  _5127 = _5023;
                } else {
                  _5049 = _5016;
                  _5050 = _5017;
                  _5051 = _5018;
                  _5052 = _4929;
                  _5053 = _4929;
                  _5054 = _4929;
                  if (_4245) {
                    _5057 = dot(float3(_1706, _1707, _1708), float3(_4240, _4241, _4242)) * 2.0f;
                    _5061 = _1706 - (_5057 * _4240);
                    _5062 = _1707 - (_5057 * _4241);
                    _5063 = _1708 - (_5057 * _4242);
                    _5064 = _4346 - _5061;
                    _5065 = _4347 - _5062;
                    _5066 = _4348 - _5063;
                    _5068 = rsqrt(dot(float3(_5064, _5065, _5066), float3(_5064, _5065, _5066)));  // [sem: invLength]
                    _5069 = _5064 * _5068;
                    _5070 = _5065 * _5068;
                    _5071 = _5066 * _5068;
                    _5072 = -0.0f - _5061;
                    _5073 = -0.0f - _5062;
                    _5074 = -0.0f - _5063;
                    _5076 = saturate(dot(float3(_4240, _4241, _4242), float3(_5072, _5073, _5074)));  // [sem: expr_sat]
                    _5078 = saturate(dot(float3(_4240, _4241, _4242), float3(_5069, _5070, _5071)));  // [sem: expr_sat]
                    _5080 = saturate(_4362);  // [sem: _4362_sat]
                    _5091 = 1.0f - ((_5078 * _5078) * 0.9f);
                    _5094 = (0.03183099f / (_5091 * _5091)) * (0.5f / ((((_5076 * 0.9f) + 0.1f) * _4362) + (_5076 * ((_4362 * 0.9f) + 0.1f))));
                    _5120 = _5052;
                    _5121 = _5053;
                    _5122 = _5054;
                    _5123 = dot(float3(_5072, _5073, _5074), float3(_5069, _5070, _5071));
                    _5124 = _5078;
                    _5125 = (((float(half(max((_5094 * _4150), 0.0f) * _5080)) - _5049) * 0.875f) + _5049);
                    _5126 = (((float(half(max((_5094 * _4151), 0.0f) * _5080)) - _5050) * 0.875f) + _5050);
                    _5127 = (((float(half(max((_5094 * _4152), 0.0f) * _5080)) - _5051) * 0.875f) + _5051);
                  } else {
                    _5120 = _5052;
                    _5121 = _5053;
                    _5122 = _5054;
                    _5123 = _4367;
                    _5124 = _4366;
                    _5125 = _5049;
                    _5126 = _5050;
                    _5127 = _5051;
                  }
                }
              }
            }
          } else {
            _5120 = _4703;
            _5121 = _4704;
            _5122 = _4705;
            _5123 = _4367;
            _5124 = _4366;
            _5125 = _4700;
            _5126 = _4701;
            _5127 = _4702;
          }
          _5149 = select(_4709, _4880, _5125) * _3798;
          _5150 = select(_4709, _4881, _5126) * _3799;
          _5151 = select(_4709, _4882, _5127) * _3800;
          _5159 = _5123;
          _5160 = _5124;
          _5161 = select(_4709, 0.0f, _4697);
          _5162 = select(_4709, 0.0f, _4698);
          _5163 = select(_4709, 0.0f, _4699);
          _5164 = select(_4709, (_5149 + _4877), _5149);
          _5165 = select(_4709, (_5150 + _4878), _5150);
          _5166 = select(_4709, (_5151 + _4879), _5151);
          _5167 = (select(_4709, _4883, (-0.0f - min(-0.0f, (-0.0f - _5120)))) * _3798);
          _5168 = (select(_4709, _4884, (-0.0f - min(-0.0f, (-0.0f - _5121)))) * _3799);
          _5169 = (select(_4709, _4885, (-0.0f - min(-0.0f, (-0.0f - _5122)))) * _3800);
        } else {
          if ((_4361 > 0.0f) || (_4362 > 0.0f)) {
            _4877 = 0.0f;
            _4878 = 0.0f;
            _4879 = 0.0f;
            _4880 = 0.0f;
            _4881 = 0.0f;
            _4882 = 0.0f;
            _4883 = 0.0f;
            _4884 = 0.0f;
            _4885 = 0.0f;
            if (!_4707) {
              if (_4708) {
                _5049 = _4700;
                _5050 = _4701;
                _5051 = _4702;
                _5052 = _4703;
                _5053 = _4704;
                _5054 = _4705;
                if (_4245) {
                  _5057 = dot(float3(_1706, _1707, _1708), float3(_4240, _4241, _4242)) * 2.0f;
                  _5061 = _1706 - (_5057 * _4240);
                  _5062 = _1707 - (_5057 * _4241);
                  _5063 = _1708 - (_5057 * _4242);
                  _5064 = _4346 - _5061;
                  _5065 = _4347 - _5062;
                  _5066 = _4348 - _5063;
                  _5068 = rsqrt(dot(float3(_5064, _5065, _5066), float3(_5064, _5065, _5066)));  // [sem: invLength]
                  _5069 = _5064 * _5068;
                  _5070 = _5065 * _5068;
                  _5071 = _5066 * _5068;
                  _5072 = -0.0f - _5061;
                  _5073 = -0.0f - _5062;
                  _5074 = -0.0f - _5063;
                  _5076 = saturate(dot(float3(_4240, _4241, _4242), float3(_5072, _5073, _5074)));  // [sem: expr_sat]
                  _5078 = saturate(dot(float3(_4240, _4241, _4242), float3(_5069, _5070, _5071)));  // [sem: expr_sat]
                  _5080 = saturate(_4362);  // [sem: _4362_sat]
                  _5091 = 1.0f - ((_5078 * _5078) * 0.9f);
                  _5094 = (0.03183099f / (_5091 * _5091)) * (0.5f / ((((_5076 * 0.9f) + 0.1f) * _4362) + (_5076 * ((_4362 * 0.9f) + 0.1f))));
                  _5120 = _5052;
                  _5121 = _5053;
                  _5122 = _5054;
                  _5123 = dot(float3(_5072, _5073, _5074), float3(_5069, _5070, _5071));
                  _5124 = _5078;
                  _5125 = (((float(half(max((_5094 * _4150), 0.0f) * _5080)) - _5049) * 0.875f) + _5049);
                  _5126 = (((float(half(max((_5094 * _4151), 0.0f) * _5080)) - _5050) * 0.875f) + _5050);
                  _5127 = (((float(half(max((_5094 * _4152), 0.0f) * _5080)) - _5051) * 0.875f) + _5051);
                } else {
                  _5120 = _5052;
                  _5121 = _5053;
                  _5122 = _5054;
                  _5123 = _4367;
                  _5124 = _4366;
                  _5125 = _5049;
                  _5126 = _5050;
                  _5127 = _5051;
                }
              } else {
                _4888 = saturate(_4361);  // [sem: _4361_sat]
                _4889 = 1.0f - _4303;
                _4890 = 1.0f - _4369;
                _4891 = _4890 * _4890;
                _4894 = ((_4891 * _4891) * _4890) + _4369;
                _4895 = 1.0f - _4888;
                _4896 = _4895 * _4895;
                _4901 = 1.0f - _4364;
                _4902 = _4901 * _4901;
                _4929 = (_4888 * 0.31830987f) * ((((_4369 * ((((_4889 * 34.5f) + -59.0f) * _4889) + 24.5f)) * exp2(-0.0f - (max(((_4889 * 73.2f) + -21.2f), 8.9f) * sqrt(_4366)))) + _4894) + ((((1.0f - ((_4896 * _4896) * (_4895 * 0.75f))) * (1.0f - ((_4902 * _4902) * (_4901 * 0.75f)))) - _4894) * saturate((_4889 * 2.2f) + -0.5f)));
                _4932 = saturate(1.0f - saturate(_4367));  // [sem: expr_sat]
                _4933 = _4932 * _4932;
                _4935 = (_4933 * _4933) * _4932;
                _4938 = _4935 * saturate(_4300 * 50.0f);
                _4939 = 1.0f - _4935;
                _4943 = (_4939 * _4299) + _4938;
                _4944 = (_4939 * _4300) + _4938;
                _4945 = (_4939 * _4301) + _4938;
                if (!(_4205 == 29)) {
                  _4947 = saturate(_4362);  // [sem: _4362_sat]
                  _4948 = 1.0f - _4302;
                  _4960 = (((_4366 * _4303) - _4366) * _4366) + 1.0f;
                  _4964 = (_4303 / ((_4960 * _4960) * 3.1415927f)) * (0.5f / ((((_4364 * _4948) + _4302) * _4362) + (_4364 * ((_4362 * _4948) + _4302))));
                  _4975 = (max((_4964 * _4943), 0.0f) * _4947);
                  _4976 = (max((_4964 * _4944), 0.0f) * _4947);
                  _4977 = (max((_4964 * _4945), 0.0f) * _4947);
                } else {
                  _4975 = 0.0f;
                  _4976 = 0.0f;
                  _4977 = 0.0f;
                }
                if (_4276) {
                  if (_4205 == 65) {
                    _5021 = _4975;
                    _5022 = _4976;
                    _5023 = _4977;
                    _5026 = max(1e-06f, _exposure2.x);
                    _5035 = ((_4888 * 50.265484f) * (pow(_4364, 16.0f))) / (((_5026 * _5026) * 1e+06f) + 1.0f);
                    _5120 = ((((_5035 * _4150) - _4929) * _4204) + _4929);
                    _5121 = ((((_5035 * _4151) - _4929) * _4204) + _4929);
                    _5122 = ((((_5035 * _4152) - _4929) * _4204) + _4929);
                    _5123 = _4367;
                    _5124 = _4366;
                    _5125 = _5021;
                    _5126 = _5022;
                    _5127 = _5023;
                  } else {
                    _4985 = 1.0f - _4308;
                    _4997 = (((_4366 * _4309) - _4366) * _4366) + 1.0f;
                    _5001 = (_4309 / ((_4997 * _4997) * 3.1415927f)) * (0.5f / ((((_4364 * _4985) + _4308) * _4362) + (_4364 * ((_4362 * _4985) + _4308))));
                    _5008 = saturate(_4362) * 0.39990234f;
                    _5016 = ((max((_5001 * _4943), 0.0f) * _5008) + (_4975 * 0.60009766f));
                    _5017 = ((max((_5001 * _4944), 0.0f) * _5008) + (_4976 * 0.60009766f));
                    _5018 = ((max((_5001 * _4945), 0.0f) * _5008) + (_4977 * 0.60009766f));
                    if (_4205 == 65) {
                      _5021 = _5016;
                      _5022 = _5017;
                      _5023 = _5018;
                      _5026 = max(1e-06f, _exposure2.x);
                      _5035 = ((_4888 * 50.265484f) * (pow(_4364, 16.0f))) / (((_5026 * _5026) * 1e+06f) + 1.0f);
                      _5120 = ((((_5035 * _4150) - _4929) * _4204) + _4929);
                      _5121 = ((((_5035 * _4151) - _4929) * _4204) + _4929);
                      _5122 = ((((_5035 * _4152) - _4929) * _4204) + _4929);
                      _5123 = _4367;
                      _5124 = _4366;
                      _5125 = _5021;
                      _5126 = _5022;
                      _5127 = _5023;
                    } else {
                      _5049 = _5016;
                      _5050 = _5017;
                      _5051 = _5018;
                      _5052 = _4929;
                      _5053 = _4929;
                      _5054 = _4929;
                      if (_4245) {
                        _5057 = dot(float3(_1706, _1707, _1708), float3(_4240, _4241, _4242)) * 2.0f;
                        _5061 = _1706 - (_5057 * _4240);
                        _5062 = _1707 - (_5057 * _4241);
                        _5063 = _1708 - (_5057 * _4242);
                        _5064 = _4346 - _5061;
                        _5065 = _4347 - _5062;
                        _5066 = _4348 - _5063;
                        _5068 = rsqrt(dot(float3(_5064, _5065, _5066), float3(_5064, _5065, _5066)));  // [sem: invLength]
                        _5069 = _5064 * _5068;
                        _5070 = _5065 * _5068;
                        _5071 = _5066 * _5068;
                        _5072 = -0.0f - _5061;
                        _5073 = -0.0f - _5062;
                        _5074 = -0.0f - _5063;
                        _5076 = saturate(dot(float3(_4240, _4241, _4242), float3(_5072, _5073, _5074)));  // [sem: expr_sat]
                        _5078 = saturate(dot(float3(_4240, _4241, _4242), float3(_5069, _5070, _5071)));  // [sem: expr_sat]
                        _5080 = saturate(_4362);  // [sem: _4362_sat]
                        _5091 = 1.0f - ((_5078 * _5078) * 0.9f);
                        _5094 = (0.03183099f / (_5091 * _5091)) * (0.5f / ((((_5076 * 0.9f) + 0.1f) * _4362) + (_5076 * ((_4362 * 0.9f) + 0.1f))));
                        _5120 = _5052;
                        _5121 = _5053;
                        _5122 = _5054;
                        _5123 = dot(float3(_5072, _5073, _5074), float3(_5069, _5070, _5071));
                        _5124 = _5078;
                        _5125 = (((float(half(max((_5094 * _4150), 0.0f) * _5080)) - _5049) * 0.875f) + _5049);
                        _5126 = (((float(half(max((_5094 * _4151), 0.0f) * _5080)) - _5050) * 0.875f) + _5050);
                        _5127 = (((float(half(max((_5094 * _4152), 0.0f) * _5080)) - _5051) * 0.875f) + _5051);
                      } else {
                        _5120 = _5052;
                        _5121 = _5053;
                        _5122 = _5054;
                        _5123 = _4367;
                        _5124 = _4366;
                        _5125 = _5049;
                        _5126 = _5050;
                        _5127 = _5051;
                      }
                    }
                  }
                } else {
                  _5016 = _4975;
                  _5017 = _4976;
                  _5018 = _4977;
                  if (_4205 == 65) {
                    _5021 = _5016;
                    _5022 = _5017;
                    _5023 = _5018;
                    _5026 = max(1e-06f, _exposure2.x);
                    _5035 = ((_4888 * 50.265484f) * (pow(_4364, 16.0f))) / (((_5026 * _5026) * 1e+06f) + 1.0f);
                    _5120 = ((((_5035 * _4150) - _4929) * _4204) + _4929);
                    _5121 = ((((_5035 * _4151) - _4929) * _4204) + _4929);
                    _5122 = ((((_5035 * _4152) - _4929) * _4204) + _4929);
                    _5123 = _4367;
                    _5124 = _4366;
                    _5125 = _5021;
                    _5126 = _5022;
                    _5127 = _5023;
                  } else {
                    _5049 = _5016;
                    _5050 = _5017;
                    _5051 = _5018;
                    _5052 = _4929;
                    _5053 = _4929;
                    _5054 = _4929;
                    if (_4245) {
                      _5057 = dot(float3(_1706, _1707, _1708), float3(_4240, _4241, _4242)) * 2.0f;
                      _5061 = _1706 - (_5057 * _4240);
                      _5062 = _1707 - (_5057 * _4241);
                      _5063 = _1708 - (_5057 * _4242);
                      _5064 = _4346 - _5061;
                      _5065 = _4347 - _5062;
                      _5066 = _4348 - _5063;
                      _5068 = rsqrt(dot(float3(_5064, _5065, _5066), float3(_5064, _5065, _5066)));  // [sem: invLength]
                      _5069 = _5064 * _5068;
                      _5070 = _5065 * _5068;
                      _5071 = _5066 * _5068;
                      _5072 = -0.0f - _5061;
                      _5073 = -0.0f - _5062;
                      _5074 = -0.0f - _5063;
                      _5076 = saturate(dot(float3(_4240, _4241, _4242), float3(_5072, _5073, _5074)));  // [sem: expr_sat]
                      _5078 = saturate(dot(float3(_4240, _4241, _4242), float3(_5069, _5070, _5071)));  // [sem: expr_sat]
                      _5080 = saturate(_4362);  // [sem: _4362_sat]
                      _5091 = 1.0f - ((_5078 * _5078) * 0.9f);
                      _5094 = (0.03183099f / (_5091 * _5091)) * (0.5f / ((((_5076 * 0.9f) + 0.1f) * _4362) + (_5076 * ((_4362 * 0.9f) + 0.1f))));
                      _5120 = _5052;
                      _5121 = _5053;
                      _5122 = _5054;
                      _5123 = dot(float3(_5072, _5073, _5074), float3(_5069, _5070, _5071));
                      _5124 = _5078;
                      _5125 = (((float(half(max((_5094 * _4150), 0.0f) * _5080)) - _5049) * 0.875f) + _5049);
                      _5126 = (((float(half(max((_5094 * _4151), 0.0f) * _5080)) - _5050) * 0.875f) + _5050);
                      _5127 = (((float(half(max((_5094 * _4152), 0.0f) * _5080)) - _5051) * 0.875f) + _5051);
                    } else {
                      _5120 = _5052;
                      _5121 = _5053;
                      _5122 = _5054;
                      _5123 = _4367;
                      _5124 = _4366;
                      _5125 = _5049;
                      _5126 = _5050;
                      _5127 = _5051;
                    }
                  }
                }
              }
            } else {
              _5120 = _4703;
              _5121 = _4704;
              _5122 = _4705;
              _5123 = _4367;
              _5124 = _4366;
              _5125 = _4700;
              _5126 = _4701;
              _5127 = _4702;
            }
            _5149 = select(_4709, _4880, _5125) * _3798;
            _5150 = select(_4709, _4881, _5126) * _3799;
            _5151 = select(_4709, _4882, _5127) * _3800;
            _5159 = _5123;
            _5160 = _5124;
            _5161 = select(_4709, 0.0f, _4697);
            _5162 = select(_4709, 0.0f, _4698);
            _5163 = select(_4709, 0.0f, _4699);
            _5164 = select(_4709, (_5149 + _4877), _5149);
            _5165 = select(_4709, (_5150 + _4878), _5150);
            _5166 = select(_4709, (_5151 + _4879), _5151);
            _5167 = (select(_4709, _4883, (-0.0f - min(-0.0f, (-0.0f - _5120)))) * _3798);
            _5168 = (select(_4709, _4884, (-0.0f - min(-0.0f, (-0.0f - _5121)))) * _3799);
            _5169 = (select(_4709, _4885, (-0.0f - min(-0.0f, (-0.0f - _5122)))) * _3800);
          } else {
            _5159 = _4367;
            _5160 = _4366;
            _5161 = _4697;
            _5162 = _4698;
            _5163 = _4699;
            _5164 = _4700;
            _5165 = _4701;
            _5166 = _4702;
            _5167 = _4703;
            _5168 = _4704;
            _5169 = _4705;
          }
        }
      } else {
        _5159 = _4367;
        _5160 = _4366;
        _5161 = _4697;
        _5162 = _4698;
        _5163 = _4699;
        _5164 = _4700;
        _5165 = _4701;
        _5166 = _4702;
        _5167 = _4703;
        _5168 = _4704;
        _5169 = _4705;
      }
    }
    if (_4329) {
      _5173 = max(0.0f, (0.3f - _4361)) * 0.23190688f;
      _5181 = ((_5173 * _3798) + _5167);
      _5182 = ((_5173 * _3799) + _5168);
      _5183 = ((_5173 * _3800) + _5169);
    } else {
      _5181 = _5167;
      _5182 = _5168;
      _5183 = _5169;
    }
    if (_4212) {
      _5187 = max(0.0f, (0.3f - _4361)) * 0.23190688f;
      _5195 = ((_5187 * _3798) + _5181);
      _5196 = ((_5187 * _3799) + _5182);
      _5197 = ((_5187 * _3800) + _5183);
    } else {
      _5195 = _5181;
      _5196 = _5182;
      _5197 = _5183;
    }
    _5199 = 1.0f - (_5159 * 0.85f);
    if (_4276) {
      _5203 = max(4.0f, _4334);
      _5204 = _5203 * _5203;
      _5206 = exp2(_5204 * -225.4211f);
      _5211 = exp2(_5204 * -29.807749f);
      _5219 = exp2(_5204 * -7.7149463f);
      _5225 = exp2(_5204 * -2.5444357f);
      _5227 = _5225 * 0.007f;
      _5232 = exp2(_5204 * -0.72497237f);
      _5247 = saturate(dot(float3(_4346, _4347, _4348), float3((-0.0f - _3277), (-0.0f - _3278), (-0.0f - _3279))) + 0.3f) * 0.31830987f;
      _5535 = ((_5247 * ((((((_5211 * 0.1f) + (_5206 * 0.233f)) + (_5219 * 0.118f)) + (_5225 * 0.113f)) + (_5232 * 0.358f)) + (exp2(_5204 * -0.19469568f) * 0.078f))) + _5195);
      _5536 = ((_5247 * (((((_5211 * 0.336f) + (_5206 * 0.455f)) + (_5219 * 0.198f)) + _5227) + (_5232 * 0.004f))) + _5196);
      _5537 = ((_5247 * (((_5211 * 0.344f) + (_5206 * 0.649f)) + _5227)) + _5197);
      _5538 = _5535 * _4350;
      _5539 = _5536 * _4351;
      _5540 = _5537 * _4352;
      _5542 = (_5164 * _4350) * _3798;
      _5544 = (_5165 * _4351) * _3799;
      _5546 = (_5166 * _4352) * _3800;
      bool __branch_chain_5534;
      if (_4205 == 97) {
        _5562 = _5542;
        _5563 = _5544;
        _5564 = _5546;
        _5565 = _5538;
        _5566 = _5539;
        _5567 = _5540;
        _5568 = _5161;
        _5569 = _5162;
        _5570 = _5163;
        _5571 = _3798;
        _5572 = _3799;
        _5573 = _3800;
        __branch_chain_5534 = true;
      } else {
        _5549 = _5542;
        _5550 = _5544;
        _5551 = _5546;
        _5552 = _5538;
        _5553 = _5539;
        _5554 = _5540;
        _5555 = _5161;
        _5556 = _5162;
        _5557 = _5163;
        _5558 = _3798;
        _5559 = _3799;
        _5560 = _3800;
        if (_4311) {
          _5562 = _5549;
          _5563 = _5550;
          _5564 = _5551;
          _5565 = _5552;
          _5566 = _5553;
          _5567 = _5554;
          _5568 = _5555;
          _5569 = _5556;
          _5570 = _5557;
          _5571 = _5558;
          _5572 = _5559;
          _5573 = _5560;
          __branch_chain_5534 = true;
        } else {
          _5703 = _5552;
          _5704 = _5553;
          _5705 = _5554;
          _5706 = _5555;
          _5707 = _5556;
          _5708 = _5557;
          _5709 = _5549;
          _5710 = _5550;
          _5711 = _5551;
          __branch_chain_5534 = false;
        }
      }
      if (__branch_chain_5534) {
        if ((_121 < 1000.0f) && (_3785 == 0.0h)) {
          if (!(abs(_3278) > 0.99f)) {
            _5581 = -0.0f - _3279;
            _5583 = rsqrt(dot(float3(_5581, 0.0f, _3277), float3(_5581, 0.0f, _3277)));  // [sem: invLength]
            _5587 = (_5583 * _5581);
            _5588 = (_5583 * _3277);
          } else {
            _5587 = 1.0f;
            _5588 = 0.0f;
          }
          _5590 = -0.0f - (_3278 * _5588);
          _5593 = (_5588 * _3277) - (_5587 * _3279);
          _5594 = _5587 * _3278;
          _5596 = rsqrt(dot(float3(_5590, _5593, _5594), float3(_5590, _5593, _5594)));  // [sem: invLength]
          // [sem: _3__36__0__0__g_blueNoise_sampleLod]
          _5604 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5587, 0.0f, _5588), float3(_3940, _3941, _3943)), dot(float3((_5596 * _5590), (_5593 * _5596), (_5596 * _5594)), float3(_3940, _3941, _3943))), 0.0f);
          _5608 = _5604.x + -0.5f;
          _5609 = _5604.y + -0.5f;
          _5610 = _5604.z + -0.5f;
          _5612 = rsqrt(dot(float3(_5608, _5609, _5610), float3(_5608, _5609, _5610)));  // [sem: invLength]
          _5616 = (_5608 * _5612) + _4240;
          _5617 = (_5609 * _5612) + _4241;
          _5618 = (_5610 * _5612) + _4242;
          _5620 = rsqrt(dot(float3(_5616, _5617, _5618), float3(_5616, _5617, _5618)));  // [sem: invLength]
          _5621 = _5616 * _5620;
          _5622 = _5617 * _5620;
          _5623 = _5618 * _5620;
          _5635 = abs(((_102 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
          _5636 = abs(1.0f - ((_103 * 2.0f) * _bufferSizeAndInvSize.w));
          _5639 = saturate(_5635 * _5635);  // [sem: expr_sat]
          _5640 = saturate(_5636 * _5636);  // [sem: expr_sat]
          _5654 = dot(float3((-0.0f - _5621), (-0.0f - _5622), (-0.0f - _5623)), float3(_4346, _4347, _4348));
          _5656 = saturate(dot(float3(_5621, _5622, _5623), float3(_1706, _1707, _1708)));  // [sem: expr_sat]
          _5658 = saturate(1.0f - _5159);  // [sem: expr_sat]
          _5659 = _5658 * _5658;
          _5661 = (_5659 * _5659) * _5658;
          _5677 = 1.0f - ((_5160 * _5160) * 0.9999f);
          _5684 = (max((((3.1830987e-05f / (_5677 * _5677)) * (0.5f / ((((_5656 * 0.9999f) + 0.0001f) * _5654) + (_5656 * ((_5654 * 0.9999f) + 0.0001f))))) * (lerp(_5661, 1.0f, 0.08f))), 0.0f) * saturate(_5654)) + (exp2(log2(saturate(dot(float3(_1706, _1707, _1708), float3(_5621, _5622, _5623)))) * 1024.0f) * 50.0f);
          // [sem: expr_sat]
          _5689 = saturate(1.0f - (_121 * 0.001f)) * ((1.0f - ((_5640 * _5640) * (3.0f - (_5640 * 2.0f)))) * (1.0f - ((_5639 * _5639) * (3.0f - (_5639 * 2.0f)))));
          _5703 = _5565;
          _5704 = _5566;
          _5705 = _5567;
          _5706 = _5568;
          _5707 = _5569;
          _5708 = _5570;
          _5709 = ((((_5689 * _4350) * _5571) * _5684) + _5562);
          _5710 = ((((_5689 * _4351) * _5572) * _5684) + _5563);
          _5711 = ((((_5689 * _4352) * _5573) * _5684) + _5564);
        } else {
          _5703 = _5565;
          _5704 = _5566;
          _5705 = _5567;
          _5706 = _5568;
          _5707 = _5569;
          _5708 = _5570;
          _5709 = _5562;
          _5710 = _5563;
          _5711 = _5564;
        }
      }
    } else {
      if (_4372) {
        _5257 = dot(float3(_4150, _4151, _4152), float3(0.212671f, 0.71516f, 0.072169f)) * _renderParams2.w;
        _5260 = _5257 + (_1641 - (_5257 * _1641));
        _5267 = (pow(_3798, 1.2f));
        _5268 = (pow(_3799, 1.2f));
        _5269 = (pow(_3800, 1.2f));
        _5275 = saturate(abs(dot(float3(_4346, _4347, _4348), float3(_1592, _1593, _1594))));  // [sem: expr_sat]
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _5284 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5275, _4160, saturate(sqrt(sqrt(_4150)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _5287 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5275, _4160, saturate(sqrt(sqrt(_4151)))), 0.0f);
        // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod]
        _5290 = __3__36__0__0__g_hairDualScatteringLUT.SampleLevel(__3__40__0__0__g_samplerClamp, float3(_5275, _4160, saturate(sqrt(sqrt(_4152)))), 0.0f);
        _5299 = min(0.99f, _5284.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5300 = min(0.99f, _5287.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5301 = min(0.99f, _5290.x);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5302 = min(0.99f, _5284.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5303 = min(0.99f, _5287.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5304 = min(0.99f, _5290.y);  // [sem: _3__36__0__0__g_hairDualScatteringLUT_sampleLod_derived]
        _5305 = _5299 * _5299;
        _5306 = _5300 * _5300;
        _5307 = _5301 * _5301;
        _5308 = _5302 * _5302;
        _5309 = _5303 * _5303;
        _5310 = _5304 * _5304;
        _5311 = _5308 * _5302;
        _5312 = _5309 * _5303;
        _5313 = _5310 * _5304;
        _5314 = 1.0f - _5305;
        _5315 = 1.0f - _5306;
        _5316 = 1.0f - _5307;
        _5326 = _5314 * _5314;
        _5327 = _5315 * _5315;
        _5328 = _5316 * _5316;
        _5329 = _5326 * _5314;
        _5330 = _5327 * _5315;
        _5331 = _5328 * _5316;
        _5339 = min(max(_4160, 0.18f), 0.6f);
        _5340 = _5339 * _5339;
        _5341 = _5340 * 0.25f;
        _5342 = _5340 * 4.0f;
        _5344 = (_5300 + _5299) + _5301;
        _5345 = _5299 / _5344;
        _5346 = _5300 / _5344;
        _5347 = _5301 / _5344;
        _5348 = dot(float3(_5340, _5341, _5342), float3(_5345, _5346, _5347));
        _5349 = _5348 * _5348;
        _5353 = (asin(min(max(dot(float3(_1592, _1593, _1594), float3(_1706, _1707, _1708)), -1.0f), 1.0f)) + asin(min(max(dot(float3(_1592, _1593, _1594), float3(_4346, _4347, _4348)), -1.0f), 1.0f))) * 0.5f;
        _5354 = dot(float3(-0.07f, 0.035f, 0.14f), float3(_5345, _5346, _5347));
        _5364 = _5354 * _5354;
        _5387 = (_5303 + _5302) + _5304;
        _5391 = dot(float3(_5340, _5341, _5342), float3((_5302 / _5387), (_5303 / _5387), (_5304 / _5387)));
        _5395 = sqrt((_5391 * _5391) + (_5349 * 2.0f));
        _5413 = (_5391 * 3.0f) + (_5348 * 2.0f);
        _5420 = (((_5311 + _5302) * ((_5305 * 0.7f) + 1.0f)) * _5395) / ((_5413 * _5311) + _5302);
        _5421 = (((_5312 + _5303) * ((_5306 * 0.7f) + 1.0f)) * _5395) / ((_5413 * _5312) + _5303);
        _5422 = (((_5313 + _5304) * ((_5307 * 0.7f) + 1.0f)) * _5395) / ((_5413 * _5313) + _5304);
        _5426 = _5353 - (((_5364 * (((_5305 * 4.0f) * _5308) + (_5326 * 2.0f))) * (1.0f - ((_5308 * 2.0f) / _5326))) / _5329);
        _5433 = _5353 - (((_5364 * (((_5306 * 4.0f) * _5309) + (_5327 * 2.0f))) * (1.0f - ((_5309 * 2.0f) / _5327))) / _5330);
        _5440 = _5353 - (((_5364 * (((_5307 * 4.0f) * _5310) + (_5328 * 2.0f))) * (1.0f - ((_5310 * 2.0f) / _5328))) / _5331);
        _5448 = (1.0f - _1590) * 2.1f;
        _5469 = (_1590 * 0.31830987f) * saturate(_4361);
        _5516 = _5267;
        _5517 = _5268;
        _5518 = _5269;
        _5519 = (((_5260 * _4350) * _5267) * ((((((_5311 * _5305) / _5329) + ((_5302 * _5305) / _5314)) * _5448) * exp2((((_5426 * _5426) * -0.5f) / ((_5420 * _5420) + _5349)) * 1.442695f)) + _5161));
        _5520 = (((_5260 * _4351) * _5268) * ((((((_5312 * _5306) / _5330) + ((_5303 * _5306) / _5315)) * _5448) * exp2((((_5433 * _5433) * -0.5f) / ((_5421 * _5421) + _5349)) * 1.442695f)) + _5162));
        _5521 = (((_5260 * _4352) * _5269) * ((((((_5313 * _5307) / _5331) + ((_5304 * _5307) / _5316)) * _5448) * exp2((((_5440 * _5440) * -0.5f) / ((_5422 * _5422) + _5349)) * 1.442695f)) + _5163));
        _5522 = (_5469 * _5267);
        _5523 = (_5469 * _5268);
        _5524 = (_5469 * _5269);
        _5549 = ((_5164 * _4350) * _5516);
        _5550 = ((_5165 * _4351) * _5517);
        _5551 = ((_5166 * _4352) * _5518);
        _5552 = (_5522 * _4350);
        _5553 = (_5523 * _4351);
        _5554 = (_5524 * _4352);
        _5555 = _5519;
        _5556 = _5520;
        _5557 = _5521;
        _5558 = _5516;
        _5559 = _5517;
        _5560 = _5518;
        if (_4311) {
          _5562 = _5549;
          _5563 = _5550;
          _5564 = _5551;
          _5565 = _5552;
          _5566 = _5553;
          _5567 = _5554;
          _5568 = _5555;
          _5569 = _5556;
          _5570 = _5557;
          _5571 = _5558;
          _5572 = _5559;
          _5573 = _5560;
          if ((_121 < 1000.0f) && (_3785 == 0.0h)) {
            if (!(abs(_3278) > 0.99f)) {
              _5581 = -0.0f - _3279;
              _5583 = rsqrt(dot(float3(_5581, 0.0f, _3277), float3(_5581, 0.0f, _3277)));  // [sem: invLength]
              _5587 = (_5583 * _5581);
              _5588 = (_5583 * _3277);
            } else {
              _5587 = 1.0f;
              _5588 = 0.0f;
            }
            _5590 = -0.0f - (_3278 * _5588);
            _5593 = (_5588 * _3277) - (_5587 * _3279);
            _5594 = _5587 * _3278;
            _5596 = rsqrt(dot(float3(_5590, _5593, _5594), float3(_5590, _5593, _5594)));  // [sem: invLength]
            // [sem: _3__36__0__0__g_blueNoise_sampleLod]
            _5604 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5587, 0.0f, _5588), float3(_3940, _3941, _3943)), dot(float3((_5596 * _5590), (_5593 * _5596), (_5596 * _5594)), float3(_3940, _3941, _3943))), 0.0f);
            _5608 = _5604.x + -0.5f;
            _5609 = _5604.y + -0.5f;
            _5610 = _5604.z + -0.5f;
            _5612 = rsqrt(dot(float3(_5608, _5609, _5610), float3(_5608, _5609, _5610)));  // [sem: invLength]
            _5616 = (_5608 * _5612) + _4240;
            _5617 = (_5609 * _5612) + _4241;
            _5618 = (_5610 * _5612) + _4242;
            _5620 = rsqrt(dot(float3(_5616, _5617, _5618), float3(_5616, _5617, _5618)));  // [sem: invLength]
            _5621 = _5616 * _5620;
            _5622 = _5617 * _5620;
            _5623 = _5618 * _5620;
            _5635 = abs(((_102 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
            _5636 = abs(1.0f - ((_103 * 2.0f) * _bufferSizeAndInvSize.w));
            _5639 = saturate(_5635 * _5635);  // [sem: expr_sat]
            _5640 = saturate(_5636 * _5636);  // [sem: expr_sat]
            _5654 = dot(float3((-0.0f - _5621), (-0.0f - _5622), (-0.0f - _5623)), float3(_4346, _4347, _4348));
            _5656 = saturate(dot(float3(_5621, _5622, _5623), float3(_1706, _1707, _1708)));  // [sem: expr_sat]
            _5658 = saturate(1.0f - _5159);  // [sem: expr_sat]
            _5659 = _5658 * _5658;
            _5661 = (_5659 * _5659) * _5658;
            _5677 = 1.0f - ((_5160 * _5160) * 0.9999f);
            _5684 = (max((((3.1830987e-05f / (_5677 * _5677)) * (0.5f / ((((_5656 * 0.9999f) + 0.0001f) * _5654) + (_5656 * ((_5654 * 0.9999f) + 0.0001f))))) * (lerp(_5661, 1.0f, 0.08f))), 0.0f) * saturate(_5654)) + (exp2(log2(saturate(dot(float3(_1706, _1707, _1708), float3(_5621, _5622, _5623)))) * 1024.0f) * 50.0f);
            // [sem: expr_sat]
            _5689 = saturate(1.0f - (_121 * 0.001f)) * ((1.0f - ((_5640 * _5640) * (3.0f - (_5640 * 2.0f)))) * (1.0f - ((_5639 * _5639) * (3.0f - (_5639 * 2.0f)))));
            _5703 = _5565;
            _5704 = _5566;
            _5705 = _5567;
            _5706 = _5568;
            _5707 = _5569;
            _5708 = _5570;
            _5709 = ((((_5689 * _4350) * _5571) * _5684) + _5562);
            _5710 = ((((_5689 * _4351) * _5572) * _5684) + _5563);
            _5711 = ((((_5689 * _4352) * _5573) * _5684) + _5564);
          } else {
            _5703 = _5565;
            _5704 = _5566;
            _5705 = _5567;
            _5706 = _5568;
            _5707 = _5569;
            _5708 = _5570;
            _5709 = _5562;
            _5710 = _5563;
            _5711 = _5564;
          }
        } else {
          _5703 = _5552;
          _5704 = _5553;
          _5705 = _5554;
          _5706 = _5555;
          _5707 = _5556;
          _5708 = _5557;
          _5709 = _5549;
          _5710 = _5550;
          _5711 = _5551;
        }
      } else {
        if (_4328) {
          if (_4205 == 97) {
            _5562 = ((_5164 * _4350) * _3798);
            _5563 = ((_5165 * _4351) * _3799);
            _5564 = ((_5166 * _4352) * _3800);
            _5565 = (_5195 * _4350);
            _5566 = (_5196 * _4351);
            _5567 = (_5197 * _4352);
            _5568 = _5161;
            _5569 = _5162;
            _5570 = _5163;
            _5571 = _3798;
            _5572 = _3799;
            _5573 = _3800;
            if ((_121 < 1000.0f) && (_3785 == 0.0h)) {
              if (!(abs(_3278) > 0.99f)) {
                _5581 = -0.0f - _3279;
                _5583 = rsqrt(dot(float3(_5581, 0.0f, _3277), float3(_5581, 0.0f, _3277)));  // [sem: invLength]
                _5587 = (_5583 * _5581);
                _5588 = (_5583 * _3277);
              } else {
                _5587 = 1.0f;
                _5588 = 0.0f;
              }
              _5590 = -0.0f - (_3278 * _5588);
              _5593 = (_5588 * _3277) - (_5587 * _3279);
              _5594 = _5587 * _3278;
              _5596 = rsqrt(dot(float3(_5590, _5593, _5594), float3(_5590, _5593, _5594)));  // [sem: invLength]
              // [sem: _3__36__0__0__g_blueNoise_sampleLod]
              _5604 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5587, 0.0f, _5588), float3(_3940, _3941, _3943)), dot(float3((_5596 * _5590), (_5593 * _5596), (_5596 * _5594)), float3(_3940, _3941, _3943))), 0.0f);
              _5608 = _5604.x + -0.5f;
              _5609 = _5604.y + -0.5f;
              _5610 = _5604.z + -0.5f;
              _5612 = rsqrt(dot(float3(_5608, _5609, _5610), float3(_5608, _5609, _5610)));  // [sem: invLength]
              _5616 = (_5608 * _5612) + _4240;
              _5617 = (_5609 * _5612) + _4241;
              _5618 = (_5610 * _5612) + _4242;
              _5620 = rsqrt(dot(float3(_5616, _5617, _5618), float3(_5616, _5617, _5618)));  // [sem: invLength]
              _5621 = _5616 * _5620;
              _5622 = _5617 * _5620;
              _5623 = _5618 * _5620;
              _5635 = abs(((_102 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
              _5636 = abs(1.0f - ((_103 * 2.0f) * _bufferSizeAndInvSize.w));
              _5639 = saturate(_5635 * _5635);  // [sem: expr_sat]
              _5640 = saturate(_5636 * _5636);  // [sem: expr_sat]
              _5654 = dot(float3((-0.0f - _5621), (-0.0f - _5622), (-0.0f - _5623)), float3(_4346, _4347, _4348));
              _5656 = saturate(dot(float3(_5621, _5622, _5623), float3(_1706, _1707, _1708)));  // [sem: expr_sat]
              _5658 = saturate(1.0f - _5159);  // [sem: expr_sat]
              _5659 = _5658 * _5658;
              _5661 = (_5659 * _5659) * _5658;
              _5677 = 1.0f - ((_5160 * _5160) * 0.9999f);
              _5684 = (max((((3.1830987e-05f / (_5677 * _5677)) * (0.5f / ((((_5656 * 0.9999f) + 0.0001f) * _5654) + (_5656 * ((_5654 * 0.9999f) + 0.0001f))))) * (lerp(_5661, 1.0f, 0.08f))), 0.0f) * saturate(_5654)) + (exp2(log2(saturate(dot(float3(_1706, _1707, _1708), float3(_5621, _5622, _5623)))) * 1024.0f) * 50.0f);
              // [sem: expr_sat]
              _5689 = saturate(1.0f - (_121 * 0.001f)) * ((1.0f - ((_5640 * _5640) * (3.0f - (_5640 * 2.0f)))) * (1.0f - ((_5639 * _5639) * (3.0f - (_5639 * 2.0f)))));
              _5703 = _5565;
              _5704 = _5566;
              _5705 = _5567;
              _5706 = _5568;
              _5707 = _5569;
              _5708 = _5570;
              _5709 = ((((_5689 * _4350) * _5571) * _5684) + _5562);
              _5710 = ((((_5689 * _4351) * _5572) * _5684) + _5563);
              _5711 = ((((_5689 * _4352) * _5573) * _5684) + _5564);
            } else {
              _5703 = _5565;
              _5704 = _5566;
              _5705 = _5567;
              _5706 = _5568;
              _5707 = _5569;
              _5708 = _5570;
              _5709 = _5562;
              _5710 = _5563;
              _5711 = _5564;
            }
          } else {
            if ((uint)((int)(_4205) + (int)(-105)) < (uint)2) {
              _5516 = _3798;
              _5517 = _3799;
              _5518 = _3800;
              _5519 = _5161;
              _5520 = _5162;
              _5521 = _5163;
              _5522 = _5195;
              _5523 = _5196;
              _5524 = _5197;
              _5549 = ((_5164 * _4350) * _5516);
              _5550 = ((_5165 * _4351) * _5517);
              _5551 = ((_5166 * _4352) * _5518);
              _5552 = (_5522 * _4350);
              _5553 = (_5523 * _4351);
              _5554 = (_5524 * _4352);
              _5555 = _5519;
              _5556 = _5520;
              _5557 = _5521;
              _5558 = _5516;
              _5559 = _5517;
              _5560 = _5518;
              if (_4311) {
                _5562 = _5549;
                _5563 = _5550;
                _5564 = _5551;
                _5565 = _5552;
                _5566 = _5553;
                _5567 = _5554;
                _5568 = _5555;
                _5569 = _5556;
                _5570 = _5557;
                _5571 = _5558;
                _5572 = _5559;
                _5573 = _5560;
                if ((_121 < 1000.0f) && (_3785 == 0.0h)) {
                  if (!(abs(_3278) > 0.99f)) {
                    _5581 = -0.0f - _3279;
                    _5583 = rsqrt(dot(float3(_5581, 0.0f, _3277), float3(_5581, 0.0f, _3277)));  // [sem: invLength]
                    _5587 = (_5583 * _5581);
                    _5588 = (_5583 * _3277);
                  } else {
                    _5587 = 1.0f;
                    _5588 = 0.0f;
                  }
                  _5590 = -0.0f - (_3278 * _5588);
                  _5593 = (_5588 * _3277) - (_5587 * _3279);
                  _5594 = _5587 * _3278;
                  _5596 = rsqrt(dot(float3(_5590, _5593, _5594), float3(_5590, _5593, _5594)));  // [sem: invLength]
                  // [sem: _3__36__0__0__g_blueNoise_sampleLod]
                  _5604 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5587, 0.0f, _5588), float3(_3940, _3941, _3943)), dot(float3((_5596 * _5590), (_5593 * _5596), (_5596 * _5594)), float3(_3940, _3941, _3943))), 0.0f);
                  _5608 = _5604.x + -0.5f;
                  _5609 = _5604.y + -0.5f;
                  _5610 = _5604.z + -0.5f;
                  _5612 = rsqrt(dot(float3(_5608, _5609, _5610), float3(_5608, _5609, _5610)));  // [sem: invLength]
                  _5616 = (_5608 * _5612) + _4240;
                  _5617 = (_5609 * _5612) + _4241;
                  _5618 = (_5610 * _5612) + _4242;
                  _5620 = rsqrt(dot(float3(_5616, _5617, _5618), float3(_5616, _5617, _5618)));  // [sem: invLength]
                  _5621 = _5616 * _5620;
                  _5622 = _5617 * _5620;
                  _5623 = _5618 * _5620;
                  _5635 = abs(((_102 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
                  _5636 = abs(1.0f - ((_103 * 2.0f) * _bufferSizeAndInvSize.w));
                  _5639 = saturate(_5635 * _5635);  // [sem: expr_sat]
                  _5640 = saturate(_5636 * _5636);  // [sem: expr_sat]
                  _5654 = dot(float3((-0.0f - _5621), (-0.0f - _5622), (-0.0f - _5623)), float3(_4346, _4347, _4348));
                  _5656 = saturate(dot(float3(_5621, _5622, _5623), float3(_1706, _1707, _1708)));  // [sem: expr_sat]
                  _5658 = saturate(1.0f - _5159);  // [sem: expr_sat]
                  _5659 = _5658 * _5658;
                  _5661 = (_5659 * _5659) * _5658;
                  _5677 = 1.0f - ((_5160 * _5160) * 0.9999f);
                  _5684 = (max((((3.1830987e-05f / (_5677 * _5677)) * (0.5f / ((((_5656 * 0.9999f) + 0.0001f) * _5654) + (_5656 * ((_5654 * 0.9999f) + 0.0001f))))) * (lerp(_5661, 1.0f, 0.08f))), 0.0f) * saturate(_5654)) + (exp2(log2(saturate(dot(float3(_1706, _1707, _1708), float3(_5621, _5622, _5623)))) * 1024.0f) * 50.0f);
                  // [sem: expr_sat]
                  _5689 = saturate(1.0f - (_121 * 0.001f)) * ((1.0f - ((_5640 * _5640) * (3.0f - (_5640 * 2.0f)))) * (1.0f - ((_5639 * _5639) * (3.0f - (_5639 * 2.0f)))));
                  _5703 = _5565;
                  _5704 = _5566;
                  _5705 = _5567;
                  _5706 = _5568;
                  _5707 = _5569;
                  _5708 = _5570;
                  _5709 = ((((_5689 * _4350) * _5571) * _5684) + _5562);
                  _5710 = ((((_5689 * _4351) * _5572) * _5684) + _5563);
                  _5711 = ((((_5689 * _4352) * _5573) * _5684) + _5564);
                } else {
                  _5703 = _5565;
                  _5704 = _5566;
                  _5705 = _5567;
                  _5706 = _5568;
                  _5707 = _5569;
                  _5708 = _5570;
                  _5709 = _5562;
                  _5710 = _5563;
                  _5711 = _5564;
                }
              } else {
                _5703 = _5552;
                _5704 = _5553;
                _5705 = _5554;
                _5706 = _5555;
                _5707 = _5556;
                _5708 = _5557;
                _5709 = _5549;
                _5710 = _5550;
                _5711 = _5551;
              }
            } else {
              if (!(_4334 >= 999.9f)) {
                _5500 = ((max(0.002f, _4334) * 0.4f) / ((_4204 * 100.0f) + 0.1f));
              } else {
                _5500 = 1000.0f;
              }
              _5501 = _5500 * _5500;
              _5511 = (((_4204 * 0.25f) * (0.022082746f / (_5199 * _5199))) * max(0.0f, (0.3f - _4361))) * ((exp2(_5501 * -0.48089835f) * 3.0f) + exp2(_5501 * -1.442695f));
              _5535 = (_5511 + _5195);
              _5536 = (_5511 + _5196);
              _5537 = (_5511 + _5197);
              _5538 = _5535 * _4350;
              _5539 = _5536 * _4351;
              _5540 = _5537 * _4352;
              _5542 = (_5164 * _4350) * _3798;
              _5544 = (_5165 * _4351) * _3799;
              _5546 = (_5166 * _4352) * _3800;
              bool __branch_chain_5534;
              if (_4205 == 97) {
                _5562 = _5542;
                _5563 = _5544;
                _5564 = _5546;
                _5565 = _5538;
                _5566 = _5539;
                _5567 = _5540;
                _5568 = _5161;
                _5569 = _5162;
                _5570 = _5163;
                _5571 = _3798;
                _5572 = _3799;
                _5573 = _3800;
                __branch_chain_5534 = true;
              } else {
                _5549 = _5542;
                _5550 = _5544;
                _5551 = _5546;
                _5552 = _5538;
                _5553 = _5539;
                _5554 = _5540;
                _5555 = _5161;
                _5556 = _5162;
                _5557 = _5163;
                _5558 = _3798;
                _5559 = _3799;
                _5560 = _3800;
                if (_4311) {
                  _5562 = _5549;
                  _5563 = _5550;
                  _5564 = _5551;
                  _5565 = _5552;
                  _5566 = _5553;
                  _5567 = _5554;
                  _5568 = _5555;
                  _5569 = _5556;
                  _5570 = _5557;
                  _5571 = _5558;
                  _5572 = _5559;
                  _5573 = _5560;
                  __branch_chain_5534 = true;
                } else {
                  _5703 = _5552;
                  _5704 = _5553;
                  _5705 = _5554;
                  _5706 = _5555;
                  _5707 = _5556;
                  _5708 = _5557;
                  _5709 = _5549;
                  _5710 = _5550;
                  _5711 = _5551;
                  __branch_chain_5534 = false;
                }
              }
              if (__branch_chain_5534) {
                if ((_121 < 1000.0f) && (_3785 == 0.0h)) {
                  if (!(abs(_3278) > 0.99f)) {
                    _5581 = -0.0f - _3279;
                    _5583 = rsqrt(dot(float3(_5581, 0.0f, _3277), float3(_5581, 0.0f, _3277)));  // [sem: invLength]
                    _5587 = (_5583 * _5581);
                    _5588 = (_5583 * _3277);
                  } else {
                    _5587 = 1.0f;
                    _5588 = 0.0f;
                  }
                  _5590 = -0.0f - (_3278 * _5588);
                  _5593 = (_5588 * _3277) - (_5587 * _3279);
                  _5594 = _5587 * _3278;
                  _5596 = rsqrt(dot(float3(_5590, _5593, _5594), float3(_5590, _5593, _5594)));  // [sem: invLength]
                  // [sem: _3__36__0__0__g_blueNoise_sampleLod]
                  _5604 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5587, 0.0f, _5588), float3(_3940, _3941, _3943)), dot(float3((_5596 * _5590), (_5593 * _5596), (_5596 * _5594)), float3(_3940, _3941, _3943))), 0.0f);
                  _5608 = _5604.x + -0.5f;
                  _5609 = _5604.y + -0.5f;
                  _5610 = _5604.z + -0.5f;
                  _5612 = rsqrt(dot(float3(_5608, _5609, _5610), float3(_5608, _5609, _5610)));  // [sem: invLength]
                  _5616 = (_5608 * _5612) + _4240;
                  _5617 = (_5609 * _5612) + _4241;
                  _5618 = (_5610 * _5612) + _4242;
                  _5620 = rsqrt(dot(float3(_5616, _5617, _5618), float3(_5616, _5617, _5618)));  // [sem: invLength]
                  _5621 = _5616 * _5620;
                  _5622 = _5617 * _5620;
                  _5623 = _5618 * _5620;
                  _5635 = abs(((_102 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
                  _5636 = abs(1.0f - ((_103 * 2.0f) * _bufferSizeAndInvSize.w));
                  _5639 = saturate(_5635 * _5635);  // [sem: expr_sat]
                  _5640 = saturate(_5636 * _5636);  // [sem: expr_sat]
                  _5654 = dot(float3((-0.0f - _5621), (-0.0f - _5622), (-0.0f - _5623)), float3(_4346, _4347, _4348));
                  _5656 = saturate(dot(float3(_5621, _5622, _5623), float3(_1706, _1707, _1708)));  // [sem: expr_sat]
                  _5658 = saturate(1.0f - _5159);  // [sem: expr_sat]
                  _5659 = _5658 * _5658;
                  _5661 = (_5659 * _5659) * _5658;
                  _5677 = 1.0f - ((_5160 * _5160) * 0.9999f);
                  _5684 = (max((((3.1830987e-05f / (_5677 * _5677)) * (0.5f / ((((_5656 * 0.9999f) + 0.0001f) * _5654) + (_5656 * ((_5654 * 0.9999f) + 0.0001f))))) * (lerp(_5661, 1.0f, 0.08f))), 0.0f) * saturate(_5654)) + (exp2(log2(saturate(dot(float3(_1706, _1707, _1708), float3(_5621, _5622, _5623)))) * 1024.0f) * 50.0f);
                  // [sem: expr_sat]
                  _5689 = saturate(1.0f - (_121 * 0.001f)) * ((1.0f - ((_5640 * _5640) * (3.0f - (_5640 * 2.0f)))) * (1.0f - ((_5639 * _5639) * (3.0f - (_5639 * 2.0f)))));
                  _5703 = _5565;
                  _5704 = _5566;
                  _5705 = _5567;
                  _5706 = _5568;
                  _5707 = _5569;
                  _5708 = _5570;
                  _5709 = ((((_5689 * _4350) * _5571) * _5684) + _5562);
                  _5710 = ((((_5689 * _4351) * _5572) * _5684) + _5563);
                  _5711 = ((((_5689 * _4352) * _5573) * _5684) + _5564);
                } else {
                  _5703 = _5565;
                  _5704 = _5566;
                  _5705 = _5567;
                  _5706 = _5568;
                  _5707 = _5569;
                  _5708 = _5570;
                  _5709 = _5562;
                  _5710 = _5563;
                  _5711 = _5564;
                }
              }
            }
          }
        } else {
          _5535 = _5195;
          _5536 = _5196;
          _5537 = _5197;
          _5538 = _5535 * _4350;
          _5539 = _5536 * _4351;
          _5540 = _5537 * _4352;
          _5542 = (_5164 * _4350) * _3798;
          _5544 = (_5165 * _4351) * _3799;
          _5546 = (_5166 * _4352) * _3800;
          bool __branch_chain_5534;
          if (_4205 == 97) {
            _5562 = _5542;
            _5563 = _5544;
            _5564 = _5546;
            _5565 = _5538;
            _5566 = _5539;
            _5567 = _5540;
            _5568 = _5161;
            _5569 = _5162;
            _5570 = _5163;
            _5571 = _3798;
            _5572 = _3799;
            _5573 = _3800;
            __branch_chain_5534 = true;
          } else {
            _5549 = _5542;
            _5550 = _5544;
            _5551 = _5546;
            _5552 = _5538;
            _5553 = _5539;
            _5554 = _5540;
            _5555 = _5161;
            _5556 = _5162;
            _5557 = _5163;
            _5558 = _3798;
            _5559 = _3799;
            _5560 = _3800;
            if (_4311) {
              _5562 = _5549;
              _5563 = _5550;
              _5564 = _5551;
              _5565 = _5552;
              _5566 = _5553;
              _5567 = _5554;
              _5568 = _5555;
              _5569 = _5556;
              _5570 = _5557;
              _5571 = _5558;
              _5572 = _5559;
              _5573 = _5560;
              __branch_chain_5534 = true;
            } else {
              _5703 = _5552;
              _5704 = _5553;
              _5705 = _5554;
              _5706 = _5555;
              _5707 = _5556;
              _5708 = _5557;
              _5709 = _5549;
              _5710 = _5550;
              _5711 = _5551;
              __branch_chain_5534 = false;
            }
          }
          if (__branch_chain_5534) {
            if ((_121 < 1000.0f) && (_3785 == 0.0h)) {
              if (!(abs(_3278) > 0.99f)) {
                _5581 = -0.0f - _3279;
                _5583 = rsqrt(dot(float3(_5581, 0.0f, _3277), float3(_5581, 0.0f, _3277)));  // [sem: invLength]
                _5587 = (_5583 * _5581);
                _5588 = (_5583 * _3277);
              } else {
                _5587 = 1.0f;
                _5588 = 0.0f;
              }
              _5590 = -0.0f - (_3278 * _5588);
              _5593 = (_5588 * _3277) - (_5587 * _3279);
              _5594 = _5587 * _3278;
              _5596 = rsqrt(dot(float3(_5590, _5593, _5594), float3(_5590, _5593, _5594)));  // [sem: invLength]
              // [sem: _3__36__0__0__g_blueNoise_sampleLod]
              _5604 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_5587, 0.0f, _5588), float3(_3940, _3941, _3943)), dot(float3((_5596 * _5590), (_5593 * _5596), (_5596 * _5594)), float3(_3940, _3941, _3943))), 0.0f);
              _5608 = _5604.x + -0.5f;
              _5609 = _5604.y + -0.5f;
              _5610 = _5604.z + -0.5f;
              _5612 = rsqrt(dot(float3(_5608, _5609, _5610), float3(_5608, _5609, _5610)));  // [sem: invLength]
              _5616 = (_5608 * _5612) + _4240;
              _5617 = (_5609 * _5612) + _4241;
              _5618 = (_5610 * _5612) + _4242;
              _5620 = rsqrt(dot(float3(_5616, _5617, _5618), float3(_5616, _5617, _5618)));  // [sem: invLength]
              _5621 = _5616 * _5620;
              _5622 = _5617 * _5620;
              _5623 = _5618 * _5620;
              _5635 = abs(((_102 * 2.0f) * _bufferSizeAndInvSize.z) + -1.0f);
              _5636 = abs(1.0f - ((_103 * 2.0f) * _bufferSizeAndInvSize.w));
              _5639 = saturate(_5635 * _5635);  // [sem: expr_sat]
              _5640 = saturate(_5636 * _5636);  // [sem: expr_sat]
              _5654 = dot(float3((-0.0f - _5621), (-0.0f - _5622), (-0.0f - _5623)), float3(_4346, _4347, _4348));
              _5656 = saturate(dot(float3(_5621, _5622, _5623), float3(_1706, _1707, _1708)));  // [sem: expr_sat]
              _5658 = saturate(1.0f - _5159);  // [sem: expr_sat]
              _5659 = _5658 * _5658;
              _5661 = (_5659 * _5659) * _5658;
              _5677 = 1.0f - ((_5160 * _5160) * 0.9999f);
              _5684 = (max((((3.1830987e-05f / (_5677 * _5677)) * (0.5f / ((((_5656 * 0.9999f) + 0.0001f) * _5654) + (_5656 * ((_5654 * 0.9999f) + 0.0001f))))) * (lerp(_5661, 1.0f, 0.08f))), 0.0f) * saturate(_5654)) + (exp2(log2(saturate(dot(float3(_1706, _1707, _1708), float3(_5621, _5622, _5623)))) * 1024.0f) * 50.0f);
              // [sem: expr_sat]
              _5689 = saturate(1.0f - (_121 * 0.001f)) * ((1.0f - ((_5640 * _5640) * (3.0f - (_5640 * 2.0f)))) * (1.0f - ((_5639 * _5639) * (3.0f - (_5639 * 2.0f)))));
              _5703 = _5565;
              _5704 = _5566;
              _5705 = _5567;
              _5706 = _5568;
              _5707 = _5569;
              _5708 = _5570;
              _5709 = ((((_5689 * _4350) * _5571) * _5684) + _5562);
              _5710 = ((((_5689 * _4351) * _5572) * _5684) + _5563);
              _5711 = ((((_5689 * _4352) * _5573) * _5684) + _5564);
            } else {
              _5703 = _5565;
              _5704 = _5566;
              _5705 = _5567;
              _5706 = _5568;
              _5707 = _5569;
              _5708 = _5570;
              _5709 = _5562;
              _5710 = _5563;
              _5711 = _5564;
            }
          }
        }
      }
    }
    _5718 = _5703 + _3786;
    _5719 = _5704 + _3787;
    _5720 = _5705 + _3788;
    _5723 = (uint)((uint)(_frameNumber.x)) * (uint)(13);
    [branch]
    if ((((int)((int)((uint)((uint)(_5723)) + (uint)((uint)(_99)))) | (int)((int)((uint)((uint)(_5723)) + (uint)((uint)(_101))))) & 31) == 0) {
      __3__38__0__1__g_sceneColorLightingOnlyForAwbUAV[int2(((int)(_99) >> 5), ((int)(_101) >> 5))] = float4((half)(half(_5718)), (half)(half(_5719)), (half)(half(_5720)), 1.0f);
    }
    _5738 = ((uint)(_4205 & 24) > (uint)23);
    if (_4279) {
      _5755 = saturate(exp2((_4274 * _4274) * (_121 * -0.00577078f)));  // [sem: expr_sat]
    } else {
      _5755 = select((_cavityParams.z > 0.0f), select(_186, 0.0f, _1697), 1.0f);  // [sem: expr_sat]
    }
    if (!(_underwaterLightExtinction == 0.0f)) {
      _5778 = (-0.0f - saturate(((_atmosphereSeaBaseline - _underwaterExtinctionStartDepth) - _viewPos.y) / (_underwaterExtinctionEndDepth - _underwaterExtinctionStartDepth)));
    } else {
      _5778 = -0.0f;
    }
    _5790 = exp2((((_5778 * _underwaterLightExtinction) * _underwatertExtinctionScale.x) / min(_inverseExposureBoostMax, max(1.0f, _exposure0.x))) * 1.442695f);
    _5803 = select(_4276, 1.0f, (select((_cavityParams.x == 0.0f), 1.0f, _5755) * select((_185 && _5738), (1.0f - _1697), 1.0f)));
    _5807 = min(60000.0f, ((((_3496 * _3235) * _3501) - min(0.0f, (-0.0f - (_5709 * _5790)))) * _5803));
    _5808 = min(60000.0f, ((((_3497 * _3236) * _3501) - min(0.0f, (-0.0f - (_5710 * _5790)))) * _5803));
    _5809 = min(60000.0f, ((((_3498 * _3237) * _3501) - min(0.0f, (-0.0f - (_5711 * _5790)))) * _5803));
    _5812 = 1.0f - _renderParams.x;
    _5826 = select(((_4275 == 54) || ((_4205 & -5) == 33)), 0.0f, _3785);
    _5827 = float(half((_renderParams.x * _4150) + _5812));
    _5828 = float(half((_renderParams.x * _4151) + _5812));
    _5829 = float(half((_renderParams.x * _4152) + _5812));
    if (_4248) {
      _5836 = saturate(((_5827 + _5828) + _5829) * 1.2f);  // [sem: expr_sat]
    } else {
      _5836 = 1.0f;  // [sem: expr_sat]
    }
    _5837 = float(_5826);
    _5843 = (0.7f / min(max(max(max(_5827, _5828), _5829), 0.01f), 0.7f)) * _5836;
    _5850 = ((_5843 * _5827) + -0.04f) * _5837;
    _5851 = ((_5843 * _5828) + -0.04f) * _5837;
    _5852 = ((_5843 * _5829) + -0.04f) * _5837;
    _5853 = _5850 + 0.04f;
    _5854 = _5851 + 0.04f;
    _5855 = _5852 + 0.04f;
    if (_4305 || (_4371 || (_4370 || ((_4205 == 33) || (_4205 == 54))))) {
      // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
      _5867 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__3__40__0__0__g_samplerClamp, float2(min(0.99f, _1714), (1.0f - max(0.02f, float(_277)))), 0.0f);
      _5871 = _5867.x;
      _5872 = _5867.y;
    } else {
      _5871 = _3494;
      _5872 = _3495;
    }
    _5876 = (_5871 * _5853) + _5872;
    _5877 = (_5871 * _5854) + _5872;
    _5878 = (_5871 * _5855) + _5872;
    _5880 = (1.0f - _5871) - _5872;
    _5887 = ((0.96f - _5850) * 0.04761905f) + _5853;
    _5888 = ((0.96f - _5851) * 0.04761905f) + _5854;
    _5889 = ((0.96f - _5852) * 0.04761905f) + _5855;
    _5906 = saturate(1.0f - _3780);  // [sem: expr_sat]
    _5907 = (((_5876 * _5887) / (1.0f - (_5880 * _5887))) * _5880) * _5906;
    _5908 = (((_5877 * _5888) / (1.0f - (_5880 * _5888))) * _5880) * _5906;
    _5909 = (((_5878 * _5889) / (1.0f - (_5880 * _5889))) * _5880) * _5906;
    _5920 = float(1.0h - _5826);
    _5930 = half(((_5827 * _5920) * saturate((1.0f - _5876) - _5907)) + _5907);
    _5931 = half(((_5828 * _5920) * saturate((1.0f - _5877) - _5908)) + _5908);
    _5932 = half(((_5829 * _5920) * saturate((1.0f - _5878) - _5909)) + _5909);
    if (_4205 == 65) {
      _5942 = max(1e-06f, _exposure2.x);
      _5950 = (exp2(log2(saturate(dot(float3(_4188, _4189, _4190), float3(_1706, _1707, _1708)))) * 16.0f) * 50.265484f) / (((_5942 * _5942) * 1e+06f) + 1.0f);
      _5967 = (((((float(_5930) * _5718) * _5950) - _5718) * _1663) + _5718);
      _5968 = (((((float(_5931) * _5719) * _5950) - _5719) * _1663) + _5719);
      _5969 = (((((float(_5932) * _5720) * _5950) - _5720) * _1663) + _5720);
    } else {
      _5967 = _5718;
      _5968 = _5719;
      _5969 = _5720;
    }
    if (_4276 && (_renderParams2.x == 0.0f)) {
      _5985 = true;
      _5986 = (half)(exp2((half)((half)(log2(_5930)) * 0.5h)));
      _5987 = (half)(exp2((half)((half)(log2(_5931)) * 0.5h)));
      _5988 = (half)(exp2((half)((half)(log2(_5932)) * 0.5h)));
    } else {
      _5985 = false;
      _5986 = _5930;
      _5987 = _5931;
      _5988 = _5932;
    }
    _5989 = float(_5986);
    _5990 = float(_5987);
    _5991 = float(_5988);
    _5995 = (min(65535.0f, _5706) + _3789) + (_5989 * _5967);
    _5996 = (min(65535.0f, _5707) + _3790) + (_5990 * _5968);
    _5997 = (min(65535.0f, _5708) + _3791) + (_5991 * _5969);
    _6026 = exp2((saturate(_1100) * 20.0f) + -8.0f) + -0.00390625f;
    _6027 = _6026 * select((_1097 < 0.04045f), (_1097 * 0.07739938f), exp2(log2((_1097 + 0.055f) * 0.94786733f) * 2.4f));
    _6028 = _6026 * select((_1098 < 0.04045f), (_1098 * 0.07739938f), exp2(log2((_1098 + 0.055f) * 0.94786733f) * 2.4f));
    _6029 = _6026 * select((_1099 < 0.04045f), (_1099 * 0.07739938f), exp2(log2((_1099 + 0.055f) * 0.94786733f) * 2.4f));
    _6042 = ((_6027 * 0.61312f) + (_6028 * 0.33951f)) + (_6029 * 0.04737f);
    _6043 = ((_6027 * 0.0702f) + (_6028 * 0.91636f)) + (_6029 * 0.01345f);
    _6044 = ((_6027 * 0.02062f) + (_6028 * 0.10958f)) + (_6029 * 0.8698f);
    if (_1031) {
      _6050 = (_6042 + _5995);
      _6051 = (_6043 + _5996);
      _6052 = (_6044 + _5997);
    } else {
      _6050 = _5995;
      _6051 = _5996;
      _6052 = _5997;
    }
    _6062 = (_6050 * select(_5985, _5989, 1.0f)) + (_5807 * _5837);
    _6063 = (_6051 * select(_5985, _5990, 1.0f)) + (_5808 * _5837);
    _6064 = (_6052 * select(_5985, _5991, 1.0f)) + (_5809 * _5837);
    if (!(((_129 || _131) || _133) || _135)) {
      _6066 = QuadReadLaneAt(_6062, 0);
      _6067 = QuadReadLaneAt(_6063, 0);
      _6068 = QuadReadLaneAt(_6064, 0);
      _6069 = QuadReadLaneAt(_6062, 1);
      _6070 = QuadReadLaneAt(_6063, 1);
      _6071 = QuadReadLaneAt(_6064, 1);
      _6075 = QuadReadLaneAt(_6062, 2);
      _6076 = QuadReadLaneAt(_6063, 2);
      _6077 = QuadReadLaneAt(_6064, 2);
      _6081 = QuadReadLaneAt(_6062, 3);
      _6082 = QuadReadLaneAt(_6063, 3);
      _6083 = QuadReadLaneAt(_6064, 3);
      _6091 = ((((_6069 + _6066) + _6075) + _6081) * 0.25f);
      _6092 = ((((_6070 + _6067) + _6076) + _6082) * 0.25f);
      _6093 = ((((_6071 + _6068) + _6077) + _6083) * 0.25f);
    } else {
      _6091 = _6062;
      _6092 = _6063;
      _6093 = _6064;
    }
    [branch]
    if ((((int)(_99) | (int)(_101)) & 1) == 0) {
      _6098 = dot(float3(_6091, _6092, _6093), float3(0.212671f, 0.71516f, 0.072169f));
      __3__38__0__1__g_diffuseHalfPrevUAV[int2(((int)(_99) >> 1), ((int)(_101) >> 1))] = float4(min(60000.0f, _6091), min(60000.0f, _6092), min(60000.0f, _6093), min(60000.0f, select((_2300 != 0), (-0.0f - _6098), _6098)));
    }
    if (_5738) {
      _6119 = ((_5826 == 0.0h) && (((_5986 < 0.010002136h) && (_5987 < 0.010002136h)) && (_5988 < 0.010002136h)));
    } else {
      _6119 = false;
    }
    if ((_5738 || ((_4205 == 96) || _4276)) || ((_121 <= 10.0f) && _4305)) {
      __3__38__0__1__g_sceneSpecularUAV[int2(_99, _101)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5807)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5808)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _5809)))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - _3247)))))));
      _6149 = _6050;
      _6150 = _6051;
      _6151 = _6052;
    } else {
      _6149 = (_6050 + _5807);
      _6150 = (_6051 + _5808);
      _6151 = (_6052 + _5809);
    }
    if (_1031 && ((uint)((int)(_4205) + (int)(-52)) > (uint)15)) {
      _6156 = dot(float3(_6042, _6043, _6044), float3(0.212671f, 0.71516f, 0.072169f));
      _6160 = max((max(_6156, 1.0f) / max(_6156, 0.1f)), 0.0f);
      _6171 = ((_6149 - _6042) + (_6160 * _6042));
      _6172 = ((_6150 - _6043) + (_6160 * _6043));
      _6173 = ((_6151 - _6044) + (_6160 * _6044));
    } else {
      _6171 = _6149;
      _6172 = _6150;
      _6173 = _6151;
    }
    _6174 = min(60000.0f, _6171);
    _6175 = min(60000.0f, _6172);
    _6176 = min(60000.0f, _6173);
    if (!_126) {
      [branch]
      if (_6119) {
        _6181 = __3__38__0__1__g_sceneColorUAV[int2(_99, _101)].x;
        _6182 = __3__38__0__1__g_sceneColorUAV[int2(_99, _101)].y;
        _6183 = __3__38__0__1__g_sceneColorUAV[int2(_99, _101)].z;
        _6188 = (_6181 + _6174);
        _6189 = (_6182 + _6175);
        _6190 = (_6183 + _6176);
      } else {
        _6188 = _6174;
        _6189 = _6175;
        _6190 = _6176;
      }
      if (!(_renderParams.y == 0.0f)) {
        _6199 = dot(float3(_6188, _6189, _6190), float3(0.212671f, 0.71516f, 0.072169f));
        _6200 = min((max(0.01f, _exposure3.w) * 4096.0f), _6199);
        _6204 = max(1e-09f, _6199);
        _6209 = ((_6200 * _6188) / _6204);
        _6210 = ((_6200 * _6189) / _6204);
        _6211 = ((_6200 * _6190) / _6204);
      } else {
        _6209 = _6188;
        _6210 = _6189;
        _6211 = _6190;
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
        float _rndx_ao = lerp(1.0f, saturate(_1641), _rndx_directRatio * FOLIAGE_AO_STRENGTH);
        _6209 *= _rndx_ao;
        _6210 *= _rndx_ao;
        _6211 *= _rndx_ao;
      }
      // RenoDX: <<< [Patch: FoliageFinalAO]
      __3__38__0__1__g_sceneColorUAV[int2(_99, _101)] = float4(_6209, _6210, _6211, 1.0f);
    }
  }
}
