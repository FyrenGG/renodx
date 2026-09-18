// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Imports the exact shared spectral and/or Dawn/Dusk helpers required by this shader's owned patch families.
#include "sky_spectral_common.hlsli"
#include "sky_dawn_dusk_common.hlsli"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]
struct CloudDensityVolume {
  column_major float4x4 _relativeWorldToLocal;
  float4 _shapeParameter;
  float4 _macroNoiseParameter;
  float4 _detailNoiseParameter;
  uint4 _modeParameter;
  float4 _vortexParameter;
  float4 _spiralParameter;
  float4 _animationParameter;
  float4 _flowParameter;
  float4 _tornadoParameter;
};


Texture2D<float> __3__36__0__0__g_waterDepthTop : register(t12, space36);

Texture2D<float> __3__36__0__0__g_waterDepthTopDetail : register(t13, space36);

Texture2D<float> __3__36__0__0__g_waterDepthBottom : register(t14, space36);

Texture2D<float> __3__36__0__0__g_airPocketDepthTop : register(t15, space36);

Texture2D<float> __3__36__0__0__g_airPocketDepthBottom : register(t16, space36);

Texture2D<float4> __3__36__0__0__g_climateTex2 : register(t1, space36);

Texture2D<float4> __3__36__0__0__g_terrainShadowDepth : register(t44, space36);

Texture2DArray<float4> __3__36__0__0__g_shadowDepthArray : register(t88, space36);

Texture2D<float2> __3__36__0__0__g_texNetDensity : register(t37, space36);

Texture3D<float> __3__36__0__0__g_texCloudVolumeShadow : register(t76, space36);

StructuredBuffer<CloudDensityVolume> __3__37__0__0__g_cloudDensityVolumes : register(t0, space37);

Texture3D<float> __3__36__0__0__g_texCloudBase : register(t61, space36);

Texture3D<float> __3__36__0__0__g_texCloudDetail : register(t62, space36);

Texture2D<float4> __3__36__0__0__g_texCirrus : register(t7, space36);

Texture3D<float4> __3__36__0__0__g_texPrecomputedLUTSingleRayleigh : register(t63, space36);

Texture3D<float4> __3__36__0__0__g_texPrecomputedLUTSingleMie : register(t64, space36);

Texture3D<float4> __3__36__0__0__g_texPrecomputedLUTMulti : register(t65, space36);

Texture3D<float4> __3__36__0__0__g_texPrecomputedLUTMultiGatherAccum : register(t68, space36);

Texture3D<float4> __3__36__0__0__g_texPrecomputedLUTMultiMie : register(t69, space36);

Texture2D<float> __3__36__0__0__g_depthHalf : register(t29, space36);

RWTexture2D<float4> __3__38__0__1__g_texSkyInscatterUAV : register(u2, space38);

RWTexture2D<float4> __3__38__0__1__g_texSkyExtinctionUAV : register(u3, space38);

cbuffer __3__35__0__0__SceneConstantBuffer : register(b3, space35) {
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

cbuffer __3__35__0__0__ShadowConstantBuffer : register(b4, space35) {
  float4 _shadowDepthRanges : packoffset(c000.x);
  float4 _massiveShadowSizeAndInvSize : packoffset(c001.x);
  uint4 _shadowParam : packoffset(c002.x);
  int4 _updateIndex : packoffset(c003.x);
  float4 _jitterOffset[8] : packoffset(c004.x);
  float4 _shadowRelativePosition : packoffset(c012.x);
  float4 _dynmaicShadowSizeAndInvSize : packoffset(c013.x);
  column_major float4x4 _dynamicShadowProjTexScale[2] : packoffset(c014.x);
  column_major float4x4 _dynamicShadowProjRelativeTexScale[2] : packoffset(c022.x);
  float4 _dynamicShadowFrustumPlanes0[6] : packoffset(c030.x);
  float4 _dynamicShadowFrustumPlanes1[6] : packoffset(c036.x);
  column_major float4x4 _dynamicShadowViewProj[2] : packoffset(c042.x);
  column_major float4x4 _dynamicShadowViewProjPrev[2] : packoffset(c050.x);
  column_major float4x4 _invDynamicShadowViewProj[2] : packoffset(c058.x);
  column_major float4x4 _invDynamicShadowViewProjPrev[2] : packoffset(c066.x);
  float4 _dynamicShadowPosition[2] : packoffset(c074.x);
  float4 _shadowSizeAndInvSize : packoffset(c076.x);
  column_major float4x4 _shadowProjTexScale[2] : packoffset(c077.x);
  column_major float4x4 _shadowProjRelativeTexScale[2] : packoffset(c085.x);
  float4 _staticShadowPosition[2] : packoffset(c093.x);
  column_major float4x4 _shadowViewProj[2] : packoffset(c095.x);
  column_major float4x4 _shadowViewProjRelative[2] : packoffset(c103.x);
  column_major float4x4 _invShadowViewProj[2] : packoffset(c111.x);
  float4 _currShadowFrustumPlanes[6] : packoffset(c119.x);
  column_major float4x4 _currShadowViewProjRelative : packoffset(c125.x);
  column_major float4x4 _currInvShadowViewProjRelative : packoffset(c129.x);
  float4 _currStaticShadowPosition : packoffset(c133.x);
  float4 _currTerrainShadowFrustumPlanes[6] : packoffset(c134.x);
  column_major float4x4 _terrainShadowProjTexScale : packoffset(c140.x);
  column_major float4x4 _terrainShadowProjRelativeTexScale : packoffset(c144.x);
  column_major float4x4 _terrainShadowViewProj : packoffset(c148.x);
  column_major float4x4 _nearFieldShadowViewProj : packoffset(c152.x);
  float4 _nearFieldShadowFlag : packoffset(c156.x);
  float4 _nearFieldShadowFrustumPlanes[6] : packoffset(c157.x);
};

cbuffer __3__35__0__0__WaterConstantBuffer : register(b1, space35) {
  float4 _waterDepthFieldSize : packoffset(c000.x);
  float4 _waterDepthFieldTextureSize : packoffset(c001.x);
  float4 _waterDepthMinMax : packoffset(c002.x);
  column_major float4x4 _waterDepthViewProjRelative : packoffset(c003.x);
  column_major float4x4 _waterDepthViewProjRelativeInv : packoffset(c007.x);
  float4 _waterDepthFrustumPlanes[6] : packoffset(c011.x);
  float4 _waterReadbackTextureSize : packoffset(c017.x);
  column_major float4x4 _waterReadbackViewProjRelative : packoffset(c018.x);
  column_major float4x4 _waterReadbackViewProjRelativeInv : packoffset(c022.x);
  float4 _waterDepthDetailFieldSize : packoffset(c026.x);
  float4 _waterDepthDetailFieldTextureSize : packoffset(c027.x);
  column_major float4x4 _waterDepthDetailViewProjRelative : packoffset(c028.x);
  column_major float4x4 _waterDepthDetailViewProjRelativeInv : packoffset(c032.x);
  float4 _waterDepthDetailFrustumPlanes[6] : packoffset(c036.x);
  float4 _ripplePivot : packoffset(c042.x);
  float4 _rippleFieldSize : packoffset(c043.x);
  float4 _rippleFieldTextureSize : packoffset(c044.x);
  float4 _shallowWaterPivot : packoffset(c045.x);
  float4 _shallowWaterFieldSize : packoffset(c046.x);
  float4 _shallowWaterFieldTextureSize : packoffset(c047.x);
};

cbuffer __3__35__0__0__WeatherConstantBuffer : register(b5, space35) {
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

cbuffer __3__35__0__0__AtmosphereConstantBuffer : register(b15, space35) {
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

cbuffer __3__35__0__0__PrecomputedAmbientConstantBuffer : register(b16, space35) {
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

cbuffer __3__35__0__0__CloudDensityVolumeConstantBuffer : register(b0, space35) {
  uint4 _cloudDensityVolumeInfo : packoffset(c000.x);
};

cbuffer __3__1__0__0__GlobalPushConstants : register(b0, space1) {
  float4 _renderFlags : packoffset(c000.x);
  float4 _skyColor : packoffset(c001.x);
  float4 _volumeSize : packoffset(c002.x);
};

SamplerState __0__95__0__0__g_samplerAnisotropicWrap : register(s8, space95);

SamplerState __0__4__0__0__g_staticBilinearWrap : register(s0, space4);

SamplerState __0__4__0__0__g_staticBilinearWrapUWClampV : register(s1, space4);

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

SamplerState __0__4__0__0__g_staticBilinearBlackBorder : register(s4, space4);

SamplerComparisonState __3__40__0__0__g_samplerShadow : register(s0, space40);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

static const int _global_0[4] = { 0, 1, 3, 2 };

[numthreads(8, 8, 1)]
void main(
  uint3 SV_DispatchThreadID : SV_DispatchThreadID,
  uint3 SV_GroupID : SV_GroupID,
  uint3 SV_GroupThreadID : SV_GroupThreadID,
  uint SV_GroupIndex : SV_GroupIndex
) {
  // RenoDX: >>> [Patch: DawnDuskImprovements] [Version: 1.13.00]
  // Description: Computes the gated Dawn/Dusk factor and its Mie-g companion at function scope so every structurally recovered branch and final output site has one initialized dominating definition.
  float _dawnDuskFactor = DawnDuskFactor(_sunDirection.y);
  float _boostedMieG = MiePhaseBoostedG(_miePhaseConst, _dawnDuskFactor);
  // RenoDX: <<< [Patch: DawnDuskImprovements]
  int _53;
  uint _58;
  uint _59;
  float _60;
  float _61;
  float _72;
  float _77;
  float _78;
  float _79;
  float _115;
  float _116;
  float _117;
  float _118;
  float _124;
  float _125;
  float _126;
  float _127;
  float _132;
  float _140;
  bool _141;
  float _155;
  float _156;
  float _157;
  float _159;
  float _160;
  float _163;
  float _164;
  float _166;
  float _174;
  int _240;
  float _241;
  float _242;
  int _243;
  float _344;
  float _345;
  int _346;
  float _353;
  float _354;
  int _355;
  int _366;
  float _367;
  float _368;
  float _369;
  float _370;
  float _371;
  float _372;
  float _373;
  float _374;
  float _375;
  float _376;
  float _377;
  int _378;
  int _379;
  float _380;
  float _591;
  float _603;
  float _614;
  int _615;
  float _828;
  float _829;
  float _830;
  float _831;
  float _832;
  float _833;
  float _834;
  float _839;
  float _840;
  float _841;
  float _842;
  float _854;
  float _855;
  float _856;
  float _857;
  float _858;
  float _859;
  float _860;
  float _885;
  float _918;
  float _926;
  float _974;
  float _979;
  float _985;
  bool _1011;
  float _1088;
  float _1102;
  float _1103;
  float _1104;
  float _1167;
  float _1168;
  float _1169;
  float _1170;
  int _1171;
  float _1225;
  float _1226;
  float _1227;
  float _1228;
  int _1229;
  int _1230;
  float _1242;
  float _1289;
  float _1295;
  float _1434;
  float _1444;
  float _1455;
  int _1456;
  float _1669;
  float _1670;
  float _1671;
  float _1672;
  float _1673;
  float _1674;
  float _1675;
  float _1680;
  float _1681;
  float _1682;
  float _1683;
  float _1695;
  float _1696;
  float _1697;
  float _1698;
  float _1699;
  float _1700;
  float _1701;
  float _1726;
  float _1759;
  float _1767;
  float _1815;
  float _1820;
  float _1826;
  float _1909;
  float _1910;
  float _1911;
  float _1936;
  float _1937;
  float _1938;
  float _2002;
  int _2014;
  float _2015;
  float _2016;
  int _2017;
  float _2118;
  float _2119;
  int _2120;
  float _2127;
  float _2128;
  int _2129;
  float _2142;
  float _2143;
  float _2144;
  float _2145;
  float _2146;
  float _2147;
  float _2148;
  float _2149;
  float _2150;
  int _2151;
  float _2329;
  float _2330;
  float _2340;
  int _2341;
  float _2554;
  float _2555;
  float _2556;
  float _2557;
  float _2558;
  float _2559;
  float _2560;
  float _2565;
  float _2566;
  float _2567;
  float _2568;
  float _2580;
  float _2581;
  float _2582;
  float _2583;
  float _2584;
  float _2585;
  float _2586;
  float _2611;
  float _2644;
  float _2652;
  float _2701;
  float _2706;
  float _2712;
  float _2898;
  float _2910;
  float _2918;
  int _2919;
  float _3130;
  float _3131;
  float _3132;
  float _3133;
  float _3134;
  float _3135;
  float _3136;
  float _3141;
  float _3142;
  float _3143;
  float _3144;
  float _3156;
  float _3157;
  float _3158;
  float _3159;
  float _3160;
  float _3161;
  float _3162;
  float _3187;
  float _3220;
  float _3228;
  float _3277;
  float _3282;
  float _3288;
  float _3417;
  float _3427;
  float _3436;
  int _3437;
  float _3648;
  float _3649;
  float _3650;
  float _3651;
  float _3652;
  float _3653;
  float _3654;
  float _3659;
  float _3660;
  float _3661;
  float _3662;
  float _3674;
  float _3675;
  float _3676;
  float _3677;
  float _3678;
  float _3679;
  float _3680;
  float _3705;
  float _3738;
  float _3746;
  float _3795;
  float _3800;
  float _3806;
  float _3813;
  float _3814;
  float _3859;
  float _4170;
  float _4171;
  float _4172;
  float _4186;
  int _4187;
  int _4188;
  float _4189;
  float _4190;
  float _4191;
  float _4192;
  float _4193;
  float _4194;
  float _4195;
  float _4196;
  float _4197;
  float _4198;
  float _4199;
  int _4200;
  int _4201;
  float _4228;
  float _4240;
  float _4289;
  float _4396;
  float _4411;
  float _4412;
  float _4413;
  float _4564;
  float _4576;
  float _4587;
  int _4588;
  float _4801;
  float _4802;
  float _4803;
  float _4804;
  float _4805;
  float _4806;
  float _4807;
  float _4812;
  float _4813;
  float _4814;
  float _4815;
  float _4827;
  float _4828;
  float _4829;
  float _4830;
  float _4831;
  float _4832;
  float _4833;
  float _4858;
  float _4891;
  float _4899;
  float _4947;
  float _4952;
  float _4958;
  float _5028;
  float _5029;
  float _5030;
  float _5055;
  float _5056;
  float _5057;
  float _5122;
  int _5134;
  float _5135;
  float _5136;
  int _5137;
  float _5238;
  float _5239;
  int _5240;
  float _5247;
  float _5248;
  int _5249;
  float _5262;
  float _5263;
  float _5264;
  float _5265;
  float _5266;
  float _5267;
  float _5268;
  float _5269;
  float _5270;
  int _5271;
  float _5449;
  float _5450;
  float _5460;
  int _5461;
  float _5674;
  float _5675;
  float _5676;
  float _5677;
  float _5678;
  float _5679;
  float _5680;
  float _5685;
  float _5686;
  float _5687;
  float _5688;
  float _5700;
  float _5701;
  float _5702;
  float _5703;
  float _5704;
  float _5705;
  float _5706;
  float _5731;
  float _5764;
  float _5772;
  float _5821;
  float _5826;
  float _5832;
  float _6018;
  float _6030;
  float _6038;
  int _6039;
  float _6250;
  float _6251;
  float _6252;
  float _6253;
  float _6254;
  float _6255;
  float _6256;
  float _6261;
  float _6262;
  float _6263;
  float _6264;
  float _6276;
  float _6277;
  float _6278;
  float _6279;
  float _6280;
  float _6281;
  float _6282;
  float _6307;
  float _6340;
  float _6348;
  float _6397;
  float _6402;
  float _6408;
  float _6537;
  float _6547;
  float _6556;
  int _6557;
  float _6768;
  float _6769;
  float _6770;
  float _6771;
  float _6772;
  float _6773;
  float _6774;
  float _6779;
  float _6780;
  float _6781;
  float _6782;
  float _6794;
  float _6795;
  float _6796;
  float _6797;
  float _6798;
  float _6799;
  float _6800;
  float _6825;
  float _6858;
  float _6866;
  float _6915;
  float _6920;
  float _6926;
  float _6933;
  float _6934;
  float _6979;
  float _7232;
  float _7233;
  float _7234;
  float _7235;
  float _7236;
  float _7237;
  float _7238;
  float _7239;
  float _7240;
  float _7241;
  float _7242;
  float _7244;
  float _7245;
  float _7246;
  float _7247;
  float _7248;
  float _7249;
  float _7250;
  float _7251;
  float _7252;
  float _7253;
  float _7254;
  float _7326;
  float _7433;
  float _7528;
  float _7534;
  float _7656;
  float _7657;
  float _7658;
  float _7659;
  float _7660;
  float _7661;
  float _7662;
  float _7663;
  float _7664;
  float _7665;
  float _7666;
  float _7667;
  float _7668;
  float _7669;
  float _7750;
  float _7857;
  float _7953;
  float _7959;
  float _8080;
  float _8081;
  float _8082;
  float _8083;
  float _8084;
  float _8085;
  float _8222;
  bool _8279;
  float _8280;
  float _8343;
  bool _8400;
  float _8401;
  float _8417;
  float _8422;
  float _8423;
  float _8424;
  float _8425;
  float _8426;
  float _8427;
  float _183;
  float _186;
  float _193;
  float _195;
  float _203;
  float _205;
  float _221;
  float _224;
  float _225;
  float _246;
  float _247;
  float _248;
  float _250;
  float _251;
  float _252;
  float _254;
  float _255;
  float _256;
  float _258;
  float _259;
  float _260;
  float _264;
  float _268;
  float _272;
  float _275;
  float _278;
  float _281;
  float _282;
  float _288;
  float _294;
  float _309;
  float _310;
  float _311;
  float _315;
  float _316;
  float _317;
  float _321;
  float _322;
  float _323;
  float _334;
  float _335;
  uint _347;
  float _361;
  float _382;
  float _392;
  float _393;
  float _395;
  float _397;
  float _400;
  float _404;
  float _405;
  float _406;
  float4 _428;
  int _435;
  int _439;
  float _443;
  float _444;
  float _445;
  float _449;
  float _450;
  float _454;
  float _461;
  float _464;
  float _467;
  float _472;
  float _481;
  float _505;
  float _506;
  float _522;
  float _523;
  float _525;
  float _537;
  float _541;
  float _545;
  float _562;
  float _584;
  bool _593;
  float _623;
  float _624;
  float _625;
  float _627;
  float _628;
  float _629;
  float _631;
  float _632;
  float _633;
  float _635;
  float _636;
  float _637;
  float _639;
  float _640;
  float _641;
  float _643;
  float _644;
  float _645;
  float _646;
  float _648;
  float _649;
  float _650;
  float _651;
  int _653;
  int _654;
  float _656;
  float _657;
  float _658;
  float _659;
  float _661;
  float _662;
  float _663;
  float _664;
  float _666;
  float _667;
  float _668;
  float _669;
  float _671;
  float _672;
  float _673;
  float _675;
  float _676;
  float _677;
  float _678;
  float _682;
  float _686;
  float _690;
  float _692;
  float _698;
  float _701;
  float _704;
  float _707;
  float _712;
  float _721;
  float _725;
  float _726;
  bool _727;
  bool _728;
  float _732;
  float _738;
  float _741;
  float _743;
  bool _746;
  bool _747;
  bool _748;
  bool _749;
  float _759;
  float _760;
  float _771;
  float _773;
  float _774;
  float _775;
  float _780;
  float _789;
  float _792;
  float _793;
  float _794;
  float _805;
  float _807;
  float _811;
  float _818;
  float _819;
  float _820;
  float _823;
  float _826;
  float _843;
  float _844;
  float _845;
  float _863;
  float _867;
  float _890;
  bool _893;
  bool _894;
  bool _895;
  bool _896;
  float _928;
  float _934;
  float _939;
  float _946;
  float _950;
  uint _980;
  bool _988;
  bool _994;
  int _996;
  uint _999;
  float _1001;
  float _1020;
  float _1027;
  float _1028;
  float _1030;
  float _1031;
  float _1033;
  float _1034;
  float _1035;
  float _1036;
  float _1037;
  float _1040;
  float _1050;
  float _1058;
  float _1065;
  float4 _1097;
  float _1106;
  float _1107;
  float _1110;
  float _1117;
  float _1118;
  float _1119;
  float _1139;
  float _1143;
  float _1147;
  float _1148;
  float _1149;
  bool _1160;
  float _1176;
  float _1177;
  float _1178;
  float _1198;
  float _1202;
  float _1206;
  bool _1217;
  float _1262;
  float _1266;
  float _1270;
  float _1290;
  float _1300;
  float _1301;
  float _1310;
  float _1311;
  float _1314;
  float _1315;
  float _1319;
  float _1320;
  float _1321;
  float _1327;
  float _1351;
  float _1352;
  float _1368;
  float _1369;
  float _1371;
  float _1387;
  float _1391;
  float _1408;
  float _1427;
  float _1464;
  float _1465;
  float _1466;
  float _1468;
  float _1469;
  float _1470;
  float _1472;
  float _1473;
  float _1474;
  float _1476;
  float _1477;
  float _1478;
  float _1480;
  float _1481;
  float _1482;
  float _1484;
  float _1485;
  float _1486;
  float _1487;
  float _1489;
  float _1490;
  float _1491;
  float _1492;
  int _1494;
  int _1495;
  float _1497;
  float _1498;
  float _1499;
  float _1500;
  float _1502;
  float _1503;
  float _1504;
  float _1505;
  float _1507;
  float _1508;
  float _1509;
  float _1510;
  float _1512;
  float _1513;
  float _1514;
  float _1516;
  float _1517;
  float _1518;
  float _1519;
  float _1523;
  float _1527;
  float _1531;
  float _1533;
  float _1539;
  float _1542;
  float _1545;
  float _1548;
  float _1553;
  float _1562;
  float _1566;
  float _1567;
  bool _1568;
  bool _1569;
  float _1573;
  float _1579;
  float _1582;
  float _1584;
  bool _1587;
  bool _1588;
  bool _1589;
  bool _1590;
  float _1600;
  float _1601;
  float _1612;
  float _1614;
  float _1615;
  float _1616;
  float _1621;
  float _1630;
  float _1633;
  float _1634;
  float _1635;
  float _1646;
  float _1648;
  float _1652;
  float _1659;
  float _1660;
  float _1661;
  float _1664;
  float _1667;
  float _1684;
  float _1685;
  float _1686;
  float _1704;
  float _1708;
  float _1731;
  bool _1734;
  bool _1735;
  bool _1736;
  bool _1737;
  float _1769;
  float _1775;
  float _1780;
  float _1787;
  float _1791;
  uint _1821;
  float _1828;
  float _1830;
  float _1833;
  float _1839;
  float _1842;
  float _1843;
  float _1844;
  float _1845;
  float _1846;
  float _1872;
  float _1881;
  float _1896;
  float _1897;
  float _1899;
  bool _1912;
  float _1921;
  float _1924;
  float _1930;
  float _1952;
  float _1957;
  float _1959;
  float _1961;
  float _1967;
  float _1970;
  float _1971;
  float _1985;
  float _2020;
  float _2021;
  float _2022;
  float _2024;
  float _2025;
  float _2026;
  float _2028;
  float _2029;
  float _2030;
  float _2032;
  float _2033;
  float _2034;
  float _2038;
  float _2042;
  float _2046;
  float _2049;
  float _2052;
  float _2055;
  float _2056;
  float _2062;
  float _2068;
  float _2083;
  float _2084;
  float _2085;
  float _2089;
  float _2090;
  float _2091;
  float _2095;
  float _2096;
  float _2097;
  float _2108;
  float _2109;
  uint _2121;
  float _2130;
  float _2134;
  int _2155;
  float _2161;
  float _2162;
  float _2166;
  float _2173;
  float _2178;
  float _2181;
  float _2186;
  float _2195;
  float _2238;
  float _2239;
  float _2255;
  float _2256;
  float _2258;
  float _2270;
  float _2274;
  float _2278;
  float _2297;
  float _2313;
  float _2316;
  float _2317;
  float _2349;
  float _2350;
  float _2351;
  float _2353;
  float _2354;
  float _2355;
  float _2357;
  float _2358;
  float _2359;
  float _2361;
  float _2362;
  float _2363;
  float _2365;
  float _2366;
  float _2367;
  float _2369;
  float _2370;
  float _2371;
  float _2372;
  float _2374;
  float _2375;
  float _2376;
  float _2377;
  int _2379;
  int _2380;
  float _2382;
  float _2383;
  float _2384;
  float _2385;
  float _2387;
  float _2388;
  float _2389;
  float _2390;
  float _2392;
  float _2393;
  float _2394;
  float _2395;
  float _2397;
  float _2398;
  float _2399;
  float _2401;
  float _2402;
  float _2403;
  float _2404;
  float _2408;
  float _2412;
  float _2416;
  float _2418;
  float _2424;
  float _2427;
  float _2430;
  float _2433;
  float _2438;
  float _2447;
  float _2451;
  float _2452;
  bool _2453;
  bool _2454;
  float _2458;
  float _2464;
  float _2467;
  float _2469;
  bool _2472;
  bool _2473;
  bool _2474;
  bool _2475;
  float _2485;
  float _2486;
  float _2497;
  float _2499;
  float _2500;
  float _2501;
  float _2506;
  float _2515;
  float _2518;
  float _2519;
  float _2520;
  float _2531;
  float _2533;
  float _2537;
  float _2544;
  float _2545;
  float _2546;
  float _2549;
  float _2552;
  float _2569;
  float _2570;
  float _2571;
  float _2589;
  float _2593;
  float _2616;
  bool _2619;
  bool _2620;
  bool _2621;
  bool _2622;
  float _2654;
  float _2660;
  float _2665;
  float _2673;
  float _2677;
  uint _2707;
  float _2714;
  float _2730;
  float _2731;
  float _2732;
  float _2733;
  float _2734;
  float _2735;
  float _2736;
  float _2737;
  float _2738;
  int _2739;
  bool _2747;
  float4 _2767;
  float _2769;
  float _2770;
  float _2771;
  float _2772;
  float _2776;
  float _2781;
  float _2782;
  float _2784;
  float _2790;
  float _2812;
  float _2813;
  float _2829;
  float _2830;
  float _2832;
  float _2844;
  float _2848;
  float _2852;
  float _2869;
  float _2891;
  bool _2900;
  float _2925;
  float _2926;
  float _2927;
  float _2929;
  float _2930;
  float _2931;
  float _2933;
  float _2934;
  float _2935;
  float _2937;
  float _2938;
  float _2939;
  float _2941;
  float _2942;
  float _2943;
  float _2945;
  float _2946;
  float _2947;
  float _2948;
  float _2950;
  float _2951;
  float _2952;
  float _2953;
  int _2955;
  int _2956;
  float _2958;
  float _2959;
  float _2960;
  float _2961;
  float _2963;
  float _2964;
  float _2965;
  float _2966;
  float _2968;
  float _2969;
  float _2970;
  float _2971;
  float _2973;
  float _2974;
  float _2975;
  float _2977;
  float _2978;
  float _2979;
  float _2980;
  float _2984;
  float _2988;
  float _2992;
  float _2994;
  float _3000;
  float _3003;
  float _3006;
  float _3009;
  float _3014;
  float _3023;
  float _3027;
  float _3028;
  bool _3029;
  bool _3030;
  float _3034;
  float _3040;
  float _3043;
  float _3045;
  bool _3048;
  bool _3049;
  bool _3050;
  bool _3051;
  float _3061;
  float _3062;
  float _3073;
  float _3075;
  float _3076;
  float _3077;
  float _3082;
  float _3091;
  float _3094;
  float _3095;
  float _3096;
  float _3107;
  float _3109;
  float _3113;
  float _3120;
  float _3121;
  float _3122;
  float _3125;
  float _3128;
  float _3145;
  float _3146;
  float _3147;
  float _3165;
  float _3169;
  float _3192;
  bool _3195;
  bool _3196;
  bool _3197;
  bool _3198;
  float _3230;
  float _3236;
  float _3241;
  float _3249;
  float _3253;
  uint _3283;
  float _3291;
  float _3292;
  float _3293;
  float _3297;
  float _3302;
  float _3309;
  float _3331;
  float _3332;
  float _3348;
  float _3349;
  float _3351;
  float _3363;
  float _3367;
  float _3371;
  float _3388;
  float _3410;
  float _3443;
  float _3444;
  float _3445;
  float _3447;
  float _3448;
  float _3449;
  float _3451;
  float _3452;
  float _3453;
  float _3455;
  float _3456;
  float _3457;
  float _3459;
  float _3460;
  float _3461;
  float _3463;
  float _3464;
  float _3465;
  float _3466;
  float _3468;
  float _3469;
  float _3470;
  float _3471;
  int _3473;
  int _3474;
  float _3476;
  float _3477;
  float _3478;
  float _3479;
  float _3481;
  float _3482;
  float _3483;
  float _3484;
  float _3486;
  float _3487;
  float _3488;
  float _3489;
  float _3491;
  float _3492;
  float _3493;
  float _3495;
  float _3496;
  float _3497;
  float _3498;
  float _3502;
  float _3506;
  float _3510;
  float _3512;
  float _3518;
  float _3521;
  float _3524;
  float _3527;
  float _3532;
  float _3541;
  float _3545;
  float _3546;
  bool _3547;
  bool _3548;
  float _3552;
  float _3558;
  float _3561;
  float _3563;
  bool _3566;
  bool _3567;
  bool _3568;
  bool _3569;
  float _3579;
  float _3580;
  float _3591;
  float _3593;
  float _3594;
  float _3595;
  float _3600;
  float _3609;
  float _3612;
  float _3613;
  float _3614;
  float _3625;
  float _3627;
  float _3631;
  float _3638;
  float _3639;
  float _3640;
  float _3643;
  float _3646;
  float _3663;
  float _3664;
  float _3665;
  float _3683;
  float _3687;
  float _3710;
  bool _3713;
  bool _3714;
  bool _3715;
  bool _3716;
  float _3748;
  float _3754;
  float _3759;
  float _3767;
  float _3771;
  uint _3801;
  float _3815;
  float _3819;
  float _3827;
  float _3836;
  float2 _3864;
  float _3867;
  float _3872;
  float _3877;
  float _3878;
  float _3879;
  float _3880;
  float _3881;
  float _3882;
  float _3889;
  float _3892;
  float _3894;
  float _3901;
  float _3902;
  float _3903;
  float _3912;
  float _3914;
  float _3915;
  float _3916;
  float _3918;
  float _3919;
  float _3921;
  float _3922;
  float _3927;
  float _3928;
  float _3929;
  float _3942;
  float _3943;
  float _3944;
  float _3945;
  float _3946;
  float _3947;
  float _3948;
  float _3949;
  float _3950;
  float _3951;
  float _3958;
  float _3962;
  float _3964;
  float _3966;
  float _3974;
  float _3993;
  float _4003;
  float _4012;
  float _4015;
  float _4018;
  float _4021;
  float _4051;
  float _4060;
  float _4061;
  float _4062;
  float _4082;
  float _4086;
  float _4094;
  float _4102;
  float _4110;
  float _4114;
  float _4115;
  float _4131;
  float _4138;
  float _4139;
  float _4140;
  float _4162;
  float _4173;
  uint _4202;
  float _4210;
  float _4216;
  float _4220;
  float _4232;
  float _4246;
  float _4247;
  float _4249;
  float _4250;
  float _4251;
  float _4252;
  float _4260;
  float _4261;
  float4 _4265;
  float _4277;
  float _4281;
  float _4290;
  float _4319;
  int _4322;
  float _4331;
  float _4334;
  float _4335;
  float _4336;
  float _4338;
  float _4339;
  float _4341;
  float _4342;
  float _4343;
  float _4344;
  float _4345;
  float _4348;
  float _4358;
  float _4366;
  float _4373;
  float4 _4406;
  float _4418;
  float _4419;
  float _4428;
  float _4429;
  float _4433;
  float _4434;
  float _4437;
  float _4438;
  float _4444;
  float _4445;
  float _4448;
  float _4451;
  float _4454;
  float _4461;
  float _4484;
  float _4485;
  float _4499;
  float _4500;
  float _4502;
  float _4518;
  float _4522;
  float _4539;
  float _4557;
  float _4596;
  float _4597;
  float _4598;
  float _4600;
  float _4601;
  float _4602;
  float _4604;
  float _4605;
  float _4606;
  float _4608;
  float _4609;
  float _4610;
  float _4612;
  float _4613;
  float _4614;
  float _4616;
  float _4617;
  float _4618;
  float _4619;
  float _4621;
  float _4622;
  float _4623;
  float _4624;
  int _4626;
  int _4627;
  float _4629;
  float _4630;
  float _4631;
  float _4632;
  float _4634;
  float _4635;
  float _4636;
  float _4637;
  float _4639;
  float _4640;
  float _4641;
  float _4642;
  float _4644;
  float _4645;
  float _4646;
  float _4648;
  float _4649;
  float _4650;
  float _4651;
  float _4655;
  float _4659;
  float _4663;
  float _4665;
  float _4671;
  float _4674;
  float _4677;
  float _4680;
  float _4685;
  float _4694;
  float _4698;
  float _4699;
  bool _4700;
  bool _4701;
  float _4705;
  float _4711;
  float _4714;
  float _4716;
  bool _4719;
  bool _4720;
  bool _4721;
  bool _4722;
  float _4732;
  float _4733;
  float _4744;
  float _4746;
  float _4747;
  float _4748;
  float _4753;
  float _4762;
  float _4765;
  float _4766;
  float _4767;
  float _4778;
  float _4780;
  float _4784;
  float _4791;
  float _4792;
  float _4793;
  float _4796;
  float _4799;
  float _4816;
  float _4817;
  float _4818;
  float _4836;
  float _4840;
  float _4863;
  bool _4866;
  bool _4867;
  bool _4868;
  bool _4869;
  float _4901;
  float _4907;
  float _4912;
  float _4919;
  float _4923;
  uint _4953;
  float _4962;
  float _4965;
  float _4971;
  float _4972;
  float _4973;
  float _4974;
  float _4975;
  float _4976;
  float _4997;
  float _5015;
  float _5016;
  float _5018;
  bool _5031;
  float _5040;
  float _5043;
  float _5049;
  float _5072;
  float _5077;
  float _5079;
  float _5081;
  float _5087;
  float _5090;
  float _5091;
  float _5105;
  float _5140;
  float _5141;
  float _5142;
  float _5144;
  float _5145;
  float _5146;
  float _5148;
  float _5149;
  float _5150;
  float _5152;
  float _5153;
  float _5154;
  float _5158;
  float _5162;
  float _5166;
  float _5169;
  float _5172;
  float _5175;
  float _5176;
  float _5182;
  float _5188;
  float _5203;
  float _5204;
  float _5205;
  float _5209;
  float _5210;
  float _5211;
  float _5215;
  float _5216;
  float _5217;
  float _5228;
  float _5229;
  uint _5241;
  float _5250;
  float _5254;
  int _5275;
  float _5281;
  float _5282;
  float _5286;
  float _5293;
  float _5298;
  float _5301;
  float _5306;
  float _5315;
  float _5358;
  float _5359;
  float _5375;
  float _5376;
  float _5378;
  float _5390;
  float _5394;
  float _5398;
  float _5417;
  float _5433;
  float _5436;
  float _5437;
  float _5469;
  float _5470;
  float _5471;
  float _5473;
  float _5474;
  float _5475;
  float _5477;
  float _5478;
  float _5479;
  float _5481;
  float _5482;
  float _5483;
  float _5485;
  float _5486;
  float _5487;
  float _5489;
  float _5490;
  float _5491;
  float _5492;
  float _5494;
  float _5495;
  float _5496;
  float _5497;
  int _5499;
  int _5500;
  float _5502;
  float _5503;
  float _5504;
  float _5505;
  float _5507;
  float _5508;
  float _5509;
  float _5510;
  float _5512;
  float _5513;
  float _5514;
  float _5515;
  float _5517;
  float _5518;
  float _5519;
  float _5521;
  float _5522;
  float _5523;
  float _5524;
  float _5528;
  float _5532;
  float _5536;
  float _5538;
  float _5544;
  float _5547;
  float _5550;
  float _5553;
  float _5558;
  float _5567;
  float _5571;
  float _5572;
  bool _5573;
  bool _5574;
  float _5578;
  float _5584;
  float _5587;
  float _5589;
  bool _5592;
  bool _5593;
  bool _5594;
  bool _5595;
  float _5605;
  float _5606;
  float _5617;
  float _5619;
  float _5620;
  float _5621;
  float _5626;
  float _5635;
  float _5638;
  float _5639;
  float _5640;
  float _5651;
  float _5653;
  float _5657;
  float _5664;
  float _5665;
  float _5666;
  float _5669;
  float _5672;
  float _5689;
  float _5690;
  float _5691;
  float _5709;
  float _5713;
  float _5736;
  bool _5739;
  bool _5740;
  bool _5741;
  bool _5742;
  float _5774;
  float _5780;
  float _5785;
  float _5793;
  float _5797;
  uint _5827;
  float _5834;
  float _5850;
  float _5851;
  float _5852;
  float _5853;
  float _5854;
  float _5855;
  float _5856;
  float _5857;
  float _5858;
  int _5859;
  bool _5867;
  float4 _5887;
  float _5889;
  float _5890;
  float _5891;
  float _5892;
  float _5896;
  float _5901;
  float _5902;
  float _5904;
  float _5910;
  float _5932;
  float _5933;
  float _5949;
  float _5950;
  float _5952;
  float _5964;
  float _5968;
  float _5972;
  float _5989;
  float _6011;
  bool _6020;
  float _6045;
  float _6046;
  float _6047;
  float _6049;
  float _6050;
  float _6051;
  float _6053;
  float _6054;
  float _6055;
  float _6057;
  float _6058;
  float _6059;
  float _6061;
  float _6062;
  float _6063;
  float _6065;
  float _6066;
  float _6067;
  float _6068;
  float _6070;
  float _6071;
  float _6072;
  float _6073;
  int _6075;
  int _6076;
  float _6078;
  float _6079;
  float _6080;
  float _6081;
  float _6083;
  float _6084;
  float _6085;
  float _6086;
  float _6088;
  float _6089;
  float _6090;
  float _6091;
  float _6093;
  float _6094;
  float _6095;
  float _6097;
  float _6098;
  float _6099;
  float _6100;
  float _6104;
  float _6108;
  float _6112;
  float _6114;
  float _6120;
  float _6123;
  float _6126;
  float _6129;
  float _6134;
  float _6143;
  float _6147;
  float _6148;
  bool _6149;
  bool _6150;
  float _6154;
  float _6160;
  float _6163;
  float _6165;
  bool _6168;
  bool _6169;
  bool _6170;
  bool _6171;
  float _6181;
  float _6182;
  float _6193;
  float _6195;
  float _6196;
  float _6197;
  float _6202;
  float _6211;
  float _6214;
  float _6215;
  float _6216;
  float _6227;
  float _6229;
  float _6233;
  float _6240;
  float _6241;
  float _6242;
  float _6245;
  float _6248;
  float _6265;
  float _6266;
  float _6267;
  float _6285;
  float _6289;
  float _6312;
  bool _6315;
  bool _6316;
  bool _6317;
  bool _6318;
  float _6350;
  float _6356;
  float _6361;
  float _6369;
  float _6373;
  uint _6403;
  float _6411;
  float _6412;
  float _6413;
  float _6417;
  float _6422;
  float _6429;
  float _6451;
  float _6452;
  float _6468;
  float _6469;
  float _6471;
  float _6483;
  float _6487;
  float _6491;
  float _6508;
  float _6530;
  float _6563;
  float _6564;
  float _6565;
  float _6567;
  float _6568;
  float _6569;
  float _6571;
  float _6572;
  float _6573;
  float _6575;
  float _6576;
  float _6577;
  float _6579;
  float _6580;
  float _6581;
  float _6583;
  float _6584;
  float _6585;
  float _6586;
  float _6588;
  float _6589;
  float _6590;
  float _6591;
  int _6593;
  int _6594;
  float _6596;
  float _6597;
  float _6598;
  float _6599;
  float _6601;
  float _6602;
  float _6603;
  float _6604;
  float _6606;
  float _6607;
  float _6608;
  float _6609;
  float _6611;
  float _6612;
  float _6613;
  float _6615;
  float _6616;
  float _6617;
  float _6618;
  float _6622;
  float _6626;
  float _6630;
  float _6632;
  float _6638;
  float _6641;
  float _6644;
  float _6647;
  float _6652;
  float _6661;
  float _6665;
  float _6666;
  bool _6667;
  bool _6668;
  float _6672;
  float _6678;
  float _6681;
  float _6683;
  bool _6686;
  bool _6687;
  bool _6688;
  bool _6689;
  float _6699;
  float _6700;
  float _6711;
  float _6713;
  float _6714;
  float _6715;
  float _6720;
  float _6729;
  float _6732;
  float _6733;
  float _6734;
  float _6745;
  float _6747;
  float _6751;
  float _6758;
  float _6759;
  float _6760;
  float _6763;
  float _6766;
  float _6783;
  float _6784;
  float _6785;
  float _6803;
  float _6807;
  float _6830;
  bool _6833;
  bool _6834;
  bool _6835;
  bool _6836;
  float _6868;
  float _6874;
  float _6879;
  float _6887;
  float _6891;
  uint _6921;
  float _6935;
  float _6939;
  float _6947;
  float _6956;
  float2 _6984;
  float _6995;
  float _6996;
  float _6997;
  float _6998;
  float _6999;
  float _7000;
  float _7007;
  float _7010;
  float _7012;
  float _7019;
  float _7020;
  float _7030;
  float _7032;
  float _7034;
  float _7036;
  float _7039;
  float _7045;
  float _7046;
  float _7047;
  float _7060;
  float _7061;
  float _7062;
  float _7063;
  float _7064;
  float _7065;
  float _7066;
  float _7078;
  float _7082;
  float _7087;
  float _7106;
  float _7115;
  float _7123;
  float _7124;
  float _7126;
  float _7128;
  float _7136;
  float _7140;
  float _7161;
  float _7170;
  float _7171;
  float _7172;
  float _7189;
  float _7190;
  float _7191;
  float _7192;
  float _7196;
  float _7203;
  float _7260;
  float _7261;
  float _7262;
  float _7269;
  float _7275;
  float _7276;
  float _7277;
  float _7278;
  float _7281;
  float _7283;
  float _7286;
  float _7288;
  float _7290;
  float _7296;
  float _7297;
  float _7303;
  float _7328;
  float _7333;
  float4 _7336;
  float4 _7341;
  float _7348;
  float _7349;
  float _7353;
  float _7368;
  float4 _7373;
  float4 _7378;
  float _7382;
  float _7388;
  float _7389;
  float _7390;
  float _7391;
  float _7394;
  float _7397;
  float _7404;
  float _7410;
  float _7435;
  float _7440;
  float4 _7441;
  float4 _7445;
  float4 _7455;
  float4 _7459;
  float _7472;
  float _7473;
  float _7474;
  float _7475;
  float _7476;
  float _7482;
  float _7489;
  float _7490;
  float _7492;
  float _7493;
  float _7494;
  float _7495;
  float _7496;
  float _7517;
  float _7518;
  float _7519;
  float _7520;
  float _7521;
  float _7522;
  float _7565;
  float _7571;
  float _7578;
  float _7583;
  float _7595;
  float _7616;
  float _7634;
  float _7635;
  float _7636;
  float _7675;
  float _7676;
  float _7680;
  float _7684;
  float _7685;
  float _7692;
  float _7693;
  float _7699;
  float _7700;
  float _7701;
  float _7702;
  float _7705;
  float _7707;
  float _7710;
  float _7712;
  float _7714;
  float _7720;
  float _7721;
  float _7727;
  float _7752;
  float _7757;
  float4 _7760;
  float4 _7765;
  float _7772;
  float _7773;
  float _7777;
  float _7792;
  float4 _7797;
  float4 _7802;
  float _7806;
  float _7812;
  float _7813;
  float _7814;
  float _7815;
  float _7818;
  float _7821;
  float _7828;
  float _7834;
  float _7859;
  float _7864;
  float4 _7865;
  float4 _7869;
  float4 _7879;
  float4 _7883;
  float _7896;
  float _7897;
  float _7898;
  float _7899;
  float _7900;
  float _7901;
  float _7907;
  float _7914;
  float _7915;
  float _7917;
  float _7918;
  float _7919;
  float _7920;
  float _7921;
  float _7942;
  float _7943;
  float _7944;
  float _7945;
  float _7946;
  float _7947;
  float _7990;
  float _7996;
  float _8003;
  float _8008;
  float _8020;
  float _8041;
  float _8058;
  float _8059;
  float _8060;
  float _8119;
  float _8130;
  float _8131;
  float _8132;
  float _8139;
  float _8140;
  float _8141;
  float _8142;
  float _8143;
  float _8144;
  float _8179;
  float _8188;
  float _8191;
  float _8198;
  float _8210;
  float _8212;
  float _8228;
  float _8230;
  float _8233;
  float _8236;
  float _8243;
  float _8245;
  float _8258;
  float _8271;
  float _8282;
  float _8284;
  float _8285;
  float _8287;
  float _8300;
  float _8301;
  float _8302;
  float _8311;
  float _8314;
  float _8326;
  float _8328;
  float _8349;
  float _8351;
  float _8354;
  float _8357;
  float _8364;
  float _8366;
  float _8379;
  float _8392;
  float _8408;
  int __loop_jump_target = -1;
  float _47[4];
  _53 = _global_0[(((int)((uint)((uint)(_frameNumber.x)) + (uint)(SV_DispatchThreadID.x))) & 3)];
  _58 = (uint)((uint)((int)(_53) % (int)(2))) + (uint)((uint)(SV_DispatchThreadID.x) << 1);
  _59 = (uint)((uint)((int)(_53) / (int)(2))) + (uint)((uint)(SV_DispatchThreadID.y) << 1);
  _60 = (float)((int)(_58));
  _61 = (float)((int)(_59));
  _72 = __3__36__0__0__g_depthHalf.Load(int3(_58, _59, 0));  // [sem: _3__36__0__0__g_depthHalf_load]
  _77 = (((_60 + 0.5f) / (_bufferSizeAndInvSize.x * 0.5f)) * 2.0f) + -1.0f;
  _78 = ((1.0f - ((_61 + 0.5f) / (_bufferSizeAndInvSize.y * 0.5f))) * 2.0f) + -1.0f;
  _79 = max(1e-07f, _72.x);  // [sem: _3__36__0__0__g_depthHalf_load_derived]
  _115 = mad((_invViewProjRelative[3].z), _79, mad((_invViewProjRelative[3].y), _78, ((_invViewProjRelative[3].x) * _77))) + (_invViewProjRelative[3].w);
  _116 = (mad((_invViewProjRelative[0].z), _79, mad((_invViewProjRelative[0].y), _78, ((_invViewProjRelative[0].x) * _77))) + (_invViewProjRelative[0].w)) / _115;
  _117 = (mad((_invViewProjRelative[1].z), _79, mad((_invViewProjRelative[1].y), _78, ((_invViewProjRelative[1].x) * _77))) + (_invViewProjRelative[1].w)) / _115;
  _118 = (mad((_invViewProjRelative[2].z), _79, mad((_invViewProjRelative[2].y), _78, ((_invViewProjRelative[2].x) * _77))) + (_invViewProjRelative[2].w)) / _115;
  _124 = sqrt(((_117 * _117) + (_116 * _116)) + (_118 * _118));
  _125 = _116 / _124;
  _126 = _117 / _124;
  _127 = _118 / _124;
  _132 = (float)((uint)((uint)(((uint)((uint)(_frameNumber.x)) >> 2) & 1023)));
  _140 = frac(frac(dot(float2(((_132 * 32.665f) + _60), ((_132 * 11.815f) + _61)), float2(0.06711056f, 0.00583715f))) * 52.982918f);
  _141 = (_72.x < 1e-07f);  // [sem: _3__36__0__0__g_depthHalf_load_derived]
  _155 = _atmosphereThickness + _earthRadius;
  _156 = _earthRadius + _viewPos.y;
  _157 = dot(float3(_125, _126, _127), float3(_125, _126, _127));
  _159 = dot(float3(_viewPos.x, _156, _viewPos.z), float3(_125, _126, _127)) * 2.0f;
  _160 = dot(float3(_viewPos.x, _156, _viewPos.z), float3(_viewPos.x, _156, _viewPos.z));
  _163 = _159 * _159;
  _164 = _157 * 4.0f;
  _166 = _163 - ((_160 - (_155 * _155)) * _164);
  if (!(_166 < 0.0f)) {
    _174 = ((sqrt(_166) - _159) / (_157 * 2.0f));
  } else {
    _174 = -1.0f;
  }
  if (!(_174 <= 0.0f)) {
    _183 = dot(float3(_125, _126, _127), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z));
    _186 = _cloudPhaseConstFront * _cloudPhaseConstFront;
    _193 = (_183 * _183) + 1.0f;
    _195 = _183 * 2.0f;
    _203 = ((((1.0f - _186) * 3.0f) / ((_186 + 2.0f) * 2.0f)) * 0.07957747f) * (_193 / exp2(log2((_186 + 1.0f) - (_cloudPhaseConstFront * _195)) * 1.5f));
    _205 = _cloudPhaseConstBack * _cloudPhaseConstBack;
    _221 = (((((1.0f - _205) * 3.0f) / ((_205 + 2.0f) * 2.0f)) * 0.039788734f) * (_193 / exp2(log2((_205 + 1.0f) - ((_183 * -2.0f) * _cloudPhaseConstBack)) * 1.5f))) + _203;
    _224 = min(_cloudVisibleRange, _cloudVisibleRange);
    _225 = select(_141, _174, _124);
    if (_renderFlags.x > 0.5f) {
      if ((_cloudDensityVolumeInfo.y & 1) == 0) {
        _353 = 0.0f;
        _354 = 3.4028235e+38f;
        _355 = ((int)((uint)((uint)(1) << (_cloudDensityVolumeInfo.x & 31)) + (uint)(-1)));
      } else {
        if (!(_cloudDensityVolumeInfo.x == 0)) {
          _240 = 0;
          _241 = 3.4028235e+38f;
          _242 = 0.0f;
          _243 = 0;
          while(true) {
            _246 = __3__37__0__0__g_cloudDensityVolumes[_240]._relativeWorldToLocal[0].x;
            _247 = __3__37__0__0__g_cloudDensityVolumes[_240]._relativeWorldToLocal[1].x;
            _248 = __3__37__0__0__g_cloudDensityVolumes[_240]._relativeWorldToLocal[2].x;
            _250 = __3__37__0__0__g_cloudDensityVolumes[_240]._relativeWorldToLocal[0].y;
            _251 = __3__37__0__0__g_cloudDensityVolumes[_240]._relativeWorldToLocal[1].y;
            _252 = __3__37__0__0__g_cloudDensityVolumes[_240]._relativeWorldToLocal[2].y;
            _254 = __3__37__0__0__g_cloudDensityVolumes[_240]._relativeWorldToLocal[0].z;
            _255 = __3__37__0__0__g_cloudDensityVolumes[_240]._relativeWorldToLocal[1].z;
            _256 = __3__37__0__0__g_cloudDensityVolumes[_240]._relativeWorldToLocal[2].z;
            _258 = __3__37__0__0__g_cloudDensityVolumes[_240]._relativeWorldToLocal[0].w;
            _259 = __3__37__0__0__g_cloudDensityVolumes[_240]._relativeWorldToLocal[1].w;
            _260 = __3__37__0__0__g_cloudDensityVolumes[_240]._relativeWorldToLocal[2].w;
            _264 = mad(_254, _viewPos.z, mad(_250, _viewPos.y, (_246 * _viewPos.x))) + _258;
            _268 = mad(_255, _viewPos.z, mad(_251, _viewPos.y, (_247 * _viewPos.x))) + _259;
            _272 = mad(_256, _viewPos.z, mad(_252, _viewPos.y, (_248 * _viewPos.x))) + _260;
            _275 = mad(_254, _127, mad(_250, _126, (_246 * _125)));
            _278 = mad(_255, _127, mad(_251, _126, (_247 * _125)));
            _281 = mad(_256, _127, mad(_252, _126, (_248 * _125)));
            _282 = abs(_275);
            if (!(_282 < 1e-06f) || !(abs(_264) > 0.5f)) {
              _288 = abs(_278);
              if (!(_288 < 1e-06f) || !(abs(_268) > 0.5f)) {
                _294 = abs(_281);
                if (!(_294 < 1e-06f) || !(abs(_272) > 0.5f)) {
                  _309 = max(_282, 1e-06f) * select((_275 < 0.0f), -1.0f, 1.0f);
                  _310 = max(_288, 1e-06f) * select((_278 < 0.0f), -1.0f, 1.0f);
                  _311 = max(_294, 1e-06f) * select((_281 < 0.0f), -1.0f, 1.0f);
                  _315 = (-0.5f - _264) / _309;
                  _316 = (-0.5f - _268) / _310;
                  _317 = (-0.5f - _272) / _311;
                  _321 = (0.5f - _264) / _309;
                  _322 = (0.5f - _268) / _310;
                  _323 = (0.5f - _272) / _311;
                  _334 = max(max(max(min(_315, _321), min(_316, _322)), min(_317, _323)), 0.0f);
                  _335 = min(min(min(max(_315, _321), max(_316, _322)), max(_317, _323)), _225);
                  if (!(_335 < _334)) {
                    _344 = min(_241, _334);
                    _345 = max(_242, _335);
                    _346 = ((int)(_243) | (int)((int)((uint)(1) << (_240 & 31))));
                  } else {
                    _344 = _241;
                    _345 = _242;
                    _346 = _243;
                  }
                } else {
                  _344 = _241;
                  _345 = _242;
                  _346 = _243;
                }
              } else {
                _344 = _241;
                _345 = _242;
                _346 = _243;
              }
            } else {
              _344 = _241;
              _345 = _242;
              _346 = _243;
            }
            _347 = (uint)((uint)(_240)) + (uint)(1);
            if ((uint)_347 < (uint)_cloudDensityVolumeInfo.x) {
              _240 = _347;
              _241 = _344;
              _242 = _345;
              _243 = _346;
              continue;
            }
            _353 = _344;
            _354 = _345;
            _355 = _346;
            break;
          }
        } else {
          _353 = 3.4028235e+38f;
          _354 = 0.0f;
          _355 = 0;
        }
      }
      _361 = log2(exp2(log2(max(1.0f, (_cloudVisibleRange * 0.00033333333f))) * 0.0033333334f));
      _366 = 1;
      _367 = 0.0f;
      _368 = 0.0f;
      _369 = 0.0f;
      _370 = 0.0f;
      _371 = 0.0f;
      _372 = 0.0f;
      _373 = 0.0f;
      _374 = 0.0f;
      _375 = 0.0f;
      _376 = 0.0f;
      _377 = 0.0f;
      _378 = 0;
      _379 = 0;
      _380 = 128.0f;
      while(true) {
        _382 = (float)((int)(_378));
        _392 = (((exp2(select(((uint)_378 < (uint)12), (_382 * 0.33f), (_382 + -8.039999f)) * _361) + -1.0f) * (_224 + -128.0f)) / (exp2(_361 * 300.0f) + -1.0f)) + 128.0f;
        _393 = min(_392, _225);
        _395 = max(0.0f, (_393 - _380));
        _397 = (_395 * _140) + _380;
        _400 = _distanceScale * _395;
        _404 = (_397 * _125) + _viewPos.x;
        _405 = (_397 * _126) + _viewPos.y;
        _406 = (_397 * _127) + _viewPos.z;
        // [sem: _3__36__0__0__g_climateTex2_sampleLod]
        _428 = __3__36__0__0__g_climateTex2.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_climateTextureSize.x) >> 1))) + (_404 / _climateTextureOnePixelMeter.x)) / ((float)((int)(_climateTextureSize.x)))), (1.0f - ((((float)((int)((int)(_climateTextureSize.y) >> 1))) + (_406 / _climateTextureOnePixelMeter.y)) / ((float)((int)(_climateTextureSize.y)))))), 0.0f);
        _435 = select(((_397 >= _353) && (_397 <= _354)), _355, 0);
        _439 = select(((_393 >= _353) && (_393 <= _354)), _355, 0);
        _443 = (_393 * _125) + _viewPos.x;
        _444 = (_393 * _126) + _viewPos.y;
        _445 = (_393 * _127) + _viewPos.z;
        _449 = _443 - _viewPos.x;
        _450 = _445 - _viewPos.z;
        _454 = sqrt((_449 * _449) + (_450 * _450));
        _461 = _cloudAltitude - (max(((_454 * _454) + -400000.0f), 0.0f) * 1e-06f);
        _464 = _cloudDetailScale * 0.004f;
        _467 = _cloudBaseScale * 0.0004f;
        _472 = _earthRadius + _444;
        _481 = ((sqrt(((_445 * _445) + (_443 * _443)) + (_472 * _472)) - _461) - _earthRadius) / _cloudThickness;
        if (!((_481 < 0.0f) || (_481 > 1.0f))) {
          _505 = (((_cloudScrollMultiplier * 0.001f) * _cloudFlow) * _time.x) + _cloudSeed;
          _506 = _444 - _461;
          _522 = _464 / _467;
          _523 = _522 * _467;
          _525 = _522 * _505;
          _537 = saturate(max((_454 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
          _541 = (4.0f - (_537 * 3.0f)) * (_cloudDetailScale * 0.001884f);
          _545 = _523 * 4.355f;
          _562 = 1.0f - sqrt(saturate((1.0f - _481) * 1.4285715f));
          _584 = ((((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_464 * _443) - (_523 * _cloudScroll.x)), ((_506 * _464) - _525), ((_464 * _445) - (_523 * _cloudScroll.y))), 0.0f)).x)) * _cloudDetailRatio) * ((_537 * 0.4f) + 0.1f)) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_541 * _443) - (_545 * _cloudScroll.x)), ((_541 * _506) - (_525 * 4.355f)), ((_541 * _445) - (_545 * _cloudScroll.y))), 0.0f)).x)) * ((saturate(_481 * 4.0f) * 0.8f) + 0.2f);
          _591 = (saturate(((saturate(saturate(((_428.x + -1.5f) + (saturate((_cloudBaseDensity * 0.5f) + 0.175f) * 3.0f)) + ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_467 * (_443 - _cloudScroll.x)), ((_467 * _506) - _505), (_467 * (_445 - _cloudScroll.y))), 0.0f)).x) + -0.5f) * ((_cloudBaseContrast * 10.0f) + 1.0f))) - max((_562 * 0.5f), ((_562 * _562) * _562))) * saturate(_481 * 10.0f)) - _584) / (1.0f - _584)) * _cloudAlpha);
        } else {
          _591 = 0.0f;
        }
        _593 = (_cloudFadeRange > 1e-05f);
        if (_593) {
          _603 = saturate((((1.0f - _cloudNear) * _454) / max(1e-05f, _cloudFadeRange)) + _cloudNear);  // [sem: expr_sat]
        } else {
          _603 = 1.0f;  // [sem: expr_sat]
        }
        if (!((_439 == 0) || (_cloudDensityVolumeInfo.x == 0))) {
          _614 = 0.0f;
          _615 = 0;
          while(true) {
            _979 = _614;
            if (!((((int)((uint)(1) << (_615 & 31))) & _439) == 0)) {
              _623 = __3__37__0__0__g_cloudDensityVolumes[_615]._relativeWorldToLocal[0].x;
              _624 = __3__37__0__0__g_cloudDensityVolumes[_615]._relativeWorldToLocal[1].x;
              _625 = __3__37__0__0__g_cloudDensityVolumes[_615]._relativeWorldToLocal[2].x;
              _627 = __3__37__0__0__g_cloudDensityVolumes[_615]._relativeWorldToLocal[0].y;
              _628 = __3__37__0__0__g_cloudDensityVolumes[_615]._relativeWorldToLocal[1].y;
              _629 = __3__37__0__0__g_cloudDensityVolumes[_615]._relativeWorldToLocal[2].y;
              _631 = __3__37__0__0__g_cloudDensityVolumes[_615]._relativeWorldToLocal[0].z;
              _632 = __3__37__0__0__g_cloudDensityVolumes[_615]._relativeWorldToLocal[1].z;
              _633 = __3__37__0__0__g_cloudDensityVolumes[_615]._relativeWorldToLocal[2].z;
              _635 = __3__37__0__0__g_cloudDensityVolumes[_615]._relativeWorldToLocal[0].w;
              _636 = __3__37__0__0__g_cloudDensityVolumes[_615]._relativeWorldToLocal[1].w;
              _637 = __3__37__0__0__g_cloudDensityVolumes[_615]._relativeWorldToLocal[2].w;
              _639 = __3__37__0__0__g_cloudDensityVolumes[_615]._shapeParameter.x;
              _640 = __3__37__0__0__g_cloudDensityVolumes[_615]._shapeParameter.z;
              _641 = __3__37__0__0__g_cloudDensityVolumes[_615]._shapeParameter.w;
              _643 = __3__37__0__0__g_cloudDensityVolumes[_615]._macroNoiseParameter.x;
              _644 = __3__37__0__0__g_cloudDensityVolumes[_615]._macroNoiseParameter.y;
              _645 = __3__37__0__0__g_cloudDensityVolumes[_615]._macroNoiseParameter.z;
              _646 = __3__37__0__0__g_cloudDensityVolumes[_615]._macroNoiseParameter.w;
              _648 = __3__37__0__0__g_cloudDensityVolumes[_615]._detailNoiseParameter.x;
              _649 = __3__37__0__0__g_cloudDensityVolumes[_615]._detailNoiseParameter.y;
              _650 = __3__37__0__0__g_cloudDensityVolumes[_615]._detailNoiseParameter.z;
              _651 = __3__37__0__0__g_cloudDensityVolumes[_615]._detailNoiseParameter.w;
              _653 = __3__37__0__0__g_cloudDensityVolumes[_615]._modeParameter.x;
              _654 = __3__37__0__0__g_cloudDensityVolumes[_615]._modeParameter.y;
              _656 = __3__37__0__0__g_cloudDensityVolumes[_615]._vortexParameter.x;
              _657 = __3__37__0__0__g_cloudDensityVolumes[_615]._vortexParameter.y;
              _658 = __3__37__0__0__g_cloudDensityVolumes[_615]._vortexParameter.z;
              _659 = __3__37__0__0__g_cloudDensityVolumes[_615]._vortexParameter.w;
              _661 = __3__37__0__0__g_cloudDensityVolumes[_615]._spiralParameter.x;
              _662 = __3__37__0__0__g_cloudDensityVolumes[_615]._spiralParameter.y;
              _663 = __3__37__0__0__g_cloudDensityVolumes[_615]._spiralParameter.z;
              _664 = __3__37__0__0__g_cloudDensityVolumes[_615]._spiralParameter.w;
              _666 = __3__37__0__0__g_cloudDensityVolumes[_615]._animationParameter.x;
              _667 = __3__37__0__0__g_cloudDensityVolumes[_615]._animationParameter.y;
              _668 = __3__37__0__0__g_cloudDensityVolumes[_615]._animationParameter.z;
              _669 = __3__37__0__0__g_cloudDensityVolumes[_615]._animationParameter.w;
              _671 = __3__37__0__0__g_cloudDensityVolumes[_615]._flowParameter.x;
              _672 = __3__37__0__0__g_cloudDensityVolumes[_615]._flowParameter.y;
              _673 = __3__37__0__0__g_cloudDensityVolumes[_615]._flowParameter.z;
              _675 = __3__37__0__0__g_cloudDensityVolumes[_615]._tornadoParameter.x;
              _676 = __3__37__0__0__g_cloudDensityVolumes[_615]._tornadoParameter.y;
              _677 = __3__37__0__0__g_cloudDensityVolumes[_615]._tornadoParameter.z;
              _678 = __3__37__0__0__g_cloudDensityVolumes[_615]._tornadoParameter.w;
              _682 = mad(_631, _445, mad(_627, _444, (_623 * _443))) + _635;
              _686 = mad(_632, _445, mad(_628, _444, (_624 * _443))) + _636;
              _690 = mad(_633, _445, mad(_629, _444, (_625 * _443))) + _637;
              _692 = abs(_686);
              _698 = max((abs(_682) + -0.5f), max((_692 + -0.5f), (abs(_690) + -0.5f)));
              if (!(_698 >= 0.0f)) {
                _701 = __3__37__0__0__g_cloudDensityVolumes[_615]._shapeParameter.y;
                _704 = max((saturate(_701) * 0.5f), 0.0001f);
                _707 = saturate((_704 + _698) / _704);  // [sem: expr_sat]
                _712 = 1.0f - ((_707 * _707) * (3.0f - (_707 * 2.0f)));
                if (!(_712 <= 0.0f)) {
                  _721 = sqrt((_690 * _690) + (_682 * _682)) * 2.0f;
                  _725 = saturate(1.0f - (_721 / max(_657, 0.0001f)));  // [sem: expr_sat]
                  _726 = _time.x * _669;
                  _727 = (_653 == 1);
                  _728 = (_653 == 2);
                  if (_727) {
                    _805 = exp2(log2(_725) * max(_664, 0.0001f));
                    _807 = max(_663, 0.0001f);
                    _811 = _686 / (((max(_662, 0.0001f) - _807) * _805) + _807);
                    _818 = (((_725 * _725) * _656) * ((_721 * _658) + _686)) - (_725 * _726);
                    _819 = sin(_818);
                    _820 = cos(_818);
                    _823 = (_820 * _682) - (_819 * _690);
                    _826 = (_820 * _690) + (_819 * _682);
                    if (_728) {
                      _828 = 0.0f;
                      _829 = 1.0f;
                      _830 = _805;
                      _831 = _725;
                      _832 = _823;
                      _833 = _811;
                      _834 = _826;
                      _854 = _829;
                      _855 = _830;
                      _856 = _831;
                      _857 = _832;
                      _858 = _833;
                      _859 = _834;
                      _860 = max(_828, ((_692 * 2.0f) + -1.0f));
                    } else {
                      _839 = _805;
                      _840 = _823;
                      _841 = _811;
                      _842 = _826;
                      _843 = _840 * 2.0f;
                      _844 = _841 * 2.0f;
                      _845 = _842 * 2.0f;
                      _854 = 1.0f;
                      _855 = _839;
                      _856 = _725;
                      _857 = _840;
                      _858 = _841;
                      _859 = _842;
                      _860 = (sqrt(((_844 * _844) + (_843 * _843)) + (_845 * _845)) + -1.0f);
                    }
                  } else {
                    if (_728) {
                      _732 = saturate(_686 + 0.5f);  // [sem: expr_sat]
                      _738 = max(_675, 0.0001f);
                      _741 = ((max(_676, 0.0001f) - _738) * exp2(log2(_732) * max(_677, 0.0001f))) + _738;
                      _743 = atan(_690 / _682);
                      _746 = (_682 < 0.0f);
                      _747 = (_682 == 0.0f);
                      _748 = (_690 >= 0.0f);
                      _749 = (_690 < 0.0f);
                      _759 = max(((float)((uint)((uint)(_654)))), 1.0f);
                      _760 = _732 * _658;
                      _771 = _741 * _651;
                      _773 = max((_741 - _771), 0.0f);
                      _774 = _721 - _773;
                      _775 = _773 * (acos(min(max(cos(((((_760 * -6.2831855f) - _726) + select((_747 && _748), 1.5707964f, select((_747 && _749), -1.5707964f, select((_746 && _749), (_743 + -3.1415927f), select((_746 && _748), (_743 + 3.1415927f), _743))))) * _759) + _661), -1.0f), 1.0f)) / _759);
                      _780 = _721 - _741;
                      _789 = saturate(1.0f - (_721 / _741));  // [sem: expr_sat]
                      _792 = ((_789 + _760) * _656) - _726;
                      _793 = sin(_792);
                      _794 = cos(_792);
                      _828 = ((saturate(_659) * (((-0.0f - _780) - _771) + sqrt((_774 * _774) + (_775 * _775)))) + _780);
                      _829 = _741;
                      _830 = 0.0f;
                      _831 = _789;
                      _832 = ((_794 * _682) - (_793 * _690));
                      _833 = _686;
                      _834 = ((_794 * _690) + (_793 * _682));
                      _854 = _829;
                      _855 = _830;
                      _856 = _831;
                      _857 = _832;
                      _858 = _833;
                      _859 = _834;
                      _860 = max(_828, ((_692 * 2.0f) + -1.0f));
                    } else {
                      _839 = 0.0f;
                      _840 = _682;
                      _841 = _686;
                      _842 = _690;
                      _843 = _840 * 2.0f;
                      _844 = _841 * 2.0f;
                      _845 = _842 * 2.0f;
                      _854 = 1.0f;
                      _855 = _839;
                      _856 = _725;
                      _857 = _840;
                      _858 = _841;
                      _859 = _842;
                      _860 = (sqrt(((_844 * _844) + (_843 * _843)) + (_845 * _845)) + -1.0f);
                    }
                  }
                  if (_644 > 0.0f) {
                    _863 = _time.x * _667;
                    _867 = max(_643, 0.0001f);
                    _885 = (_860 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_863 * _671) + _645) + (_867 * _857)), (((_863 * _672) + _646) + (_867 * _858)), (((_863 * _673) + _650) + (_867 * _859))), 0.0f)).x) + -0.5f) * _644));
                  } else {
                    _885 = _860;
                  }
                  if (_727 && (_659 > 0.0f)) {
                    _890 = atan(_690 / _682);
                    _893 = (_682 < 0.0f);
                    _894 = (_682 == 0.0f);
                    _895 = (_690 >= 0.0f);
                    _896 = (_690 < 0.0f);
                    _918 = (_885 - (((_659 * 0.5f) * _856) * cos(((((_721 * _658) - _726) + select((_894 && _895), 1.5707964f, select((_894 && _896), -1.5707964f, select((_893 && _896), (_890 + -3.1415927f), select((_893 && _895), (_890 + 3.1415927f), _890))))) * max(((float)((uint)((uint)(_654)))), 1.0f)) + _661)));
                  } else {
                    _918 = _885;
                  }
                  if (_728 && (_678 > 0.0f)) {
                    _926 = max(_918, ((_854 * _678) - _721));
                  } else {
                    _926 = _918;
                  }
                  _928 = max(_641, 0.0001f);
                  _934 = saturate((((_640 - (_855 * _666)) + _926) + _928) / (_928 * 2.0f));  // [sem: expr_sat]
                  _939 = 1.0f - ((_934 * _934) * (3.0f - (_934 * 2.0f)));
                  if (!((_939 >= 1.0f) || ((_649 <= 0.0f) || (_939 <= 0.0f)))) {
                    _946 = _time.x * _668;
                    _950 = max(_648, 0.0001f);
                    // [sem: expr_sat]
                    _974 = saturate(_939 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_946 * _671) + _645) + (_950 * _857)), (((_946 * _672) + _646) + (_950 * _858)), (((_946 * _673) + _650) + (_950 * _859))), 0.0f)).x) * _649) * saturate(1.0f - abs((_939 * 2.0f) + -1.0f))));
                  } else {
                    _974 = _939;  // [sem: expr_sat]
                  }
                  _979 = (((_712 * _639) * _974) + _614);
                } else {
                  _979 = _614;
                }
              } else {
                _979 = _614;
              }
            } else {
              _979 = _614;
            }
            _980 = (uint)((uint)(_615)) + (uint)(1);
            if ((uint)_980 < (uint)_cloudDensityVolumeInfo.x) {
              _614 = _979;
              _615 = _980;
              continue;
            }
            while(true) {
              _985 = saturate(_979);  // [sem: _979_sat]
              break;
            }
            break;
          }
        } else {
          _985 = 0.0f;  // [sem: _979_sat]
        }
        _988 = (saturate(_985 + (_603 * _591)) > 0.001f);
        if ((_379 != 0) && _988) {
          _4186 = _380;
          _4187 = 0;
          _4188 = ((int)((uint)((uint)(_378)) + (uint)(-2)));
          _4189 = _377;
          _4190 = _376;
          _4191 = _375;
          _4192 = _374;
          _4193 = _373;
          _4194 = _372;
          _4195 = _371;
          _4196 = _370;
          _4197 = _369;
          _4198 = _368;
          _4199 = _367;
          _4200 = _366;
          _4201 = 0;
        } else {
          _994 = ((uint)_378 < (uint)298);
          _996 = ((int)(uint)(_988)) ^ 1;
          _999 = (uint)((uint)(_378)) + (uint)((uint)(select(_994, _996, 0)));
          _1001 = _cloudThickness + _cloudAltitude;
          if (!(_392 < _225) || !(((_355 != 0) && (_392 < _354)) || (_405 < _1001))) {
            _1011 = (_viewPos.y > _1001);
          } else {
            _1011 = true;
          }
          _1020 = saturate((_397 + -4000.0f) * 0.001f);  // [sem: expr_sat]
          _1027 = _405 + _earthRadius;
          _1028 = _404 * _404;
          _1030 = _406 * _406;
          _1031 = _1030 + _1028;
          _1033 = sqrt(_1031 + (_1027 * _1027));
          _1034 = _404 / _1033;
          _1035 = _1027 / _1033;
          _1036 = _406 / _1033;
          _1037 = _1033 - _earthRadius;
          if (_1037 > 0.0f) {
            _1040 = dot(float3(_1034, _1035, _1036), float3(_125, _126, _127));
            _1050 = min(max(_1037, 16.0f), (_atmosphereThickness + -16.0f));
            _1058 = max(_1050, 0.0f);
            _1065 = (-0.0f - sqrt((_1058 + (_earthRadius * 2.0f)) * _1058)) / (_1058 + _earthRadius);
            if (_1040 > _1065) {
              _1088 = ((exp2(log2(saturate((_1040 - _1065) / (1.0f - _1065))) * 0.2f) * 0.4921875f) + 0.50390625f);
            } else {
              _1088 = ((exp2(log2(saturate((_1065 - _1040) / (_1065 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
            }
            // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod]
            _1097 = __3__36__0__0__g_texPrecomputedLUTMultiGatherAccum.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(((exp2(log2(saturate((_1050 + -16.0f) / (_atmosphereThickness + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _1088, ((1.0f - exp2(-1.1541561f - (dot(float3(_1034, _1035, _1036), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z)) * 4.039546f))) * 1.0280913f)), 0.0f);
            _1102 = _1097.x;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1103 = _1097.y;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1104 = _1097.z;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
          } else {
            _1102 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1103 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1104 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
          }
          _1106 = _404 - _viewPos.x;
          _1107 = _406 - _viewPos.z;
          if (_1020 < 0.9999f) {
            _1110 = _405 - _viewPos.y;
            _1117 = _404 - (_staticShadowPosition[1].x);
            _1118 = _405 - (_staticShadowPosition[1].y);
            _1119 = _406 - (_staticShadowPosition[1].z);
            _1139 = mad((_shadowProjRelativeTexScale[1][0].z), _1119, mad((_shadowProjRelativeTexScale[1][0].y), _1118, ((_shadowProjRelativeTexScale[1][0].x) * _1117))) + (_shadowProjRelativeTexScale[1][0].w);
            _1143 = mad((_shadowProjRelativeTexScale[1][1].z), _1119, mad((_shadowProjRelativeTexScale[1][1].y), _1118, ((_shadowProjRelativeTexScale[1][1].x) * _1117))) + (_shadowProjRelativeTexScale[1][1].w);
            _1147 = mad((_shadowProjRelativeTexScale[1][2].z), _1119, mad((_shadowProjRelativeTexScale[1][2].y), _1118, ((_shadowProjRelativeTexScale[1][2].x) * _1117))) + (_shadowProjRelativeTexScale[1][2].w);
            _1148 = 2.0f / _shadowSizeAndInvSize.y;
            _1149 = 1.0f - _1148;
            if (!(((!(_1139 <= _1149)) || (!(_1139 >= _1148))) || (!(_1143 <= _1149)))) {
              _1160 = (_1147 >= 0.0001f) && ((_1147 <= 1.0f) && (_1143 >= _1148));
              _1167 = select(_1160, _1139, 0.0f);
              _1168 = select(_1160, _1143, 0.0f);
              _1169 = select(_1160, _1147, 0.0f);
              _1170 = select(_1160, 0.0002f, 0.0f);
              _1171 = ((int)(uint)(_1160));
            } else {
              _1167 = 0.0f;
              _1168 = 0.0f;
              _1169 = 0.0f;
              _1170 = 0.0f;
              _1171 = 0;
            }
            _1176 = _404 - (_staticShadowPosition[0].x);
            _1177 = _405 - (_staticShadowPosition[0].y);
            _1178 = _406 - (_staticShadowPosition[0].z);
            _1198 = mad((_shadowProjRelativeTexScale[0][0].z), _1178, mad((_shadowProjRelativeTexScale[0][0].y), _1177, ((_shadowProjRelativeTexScale[0][0].x) * _1176))) + (_shadowProjRelativeTexScale[0][0].w);
            _1202 = mad((_shadowProjRelativeTexScale[0][1].z), _1178, mad((_shadowProjRelativeTexScale[0][1].y), _1177, ((_shadowProjRelativeTexScale[0][1].x) * _1176))) + (_shadowProjRelativeTexScale[0][1].w);
            _1206 = mad((_shadowProjRelativeTexScale[0][2].z), _1178, mad((_shadowProjRelativeTexScale[0][2].y), _1177, ((_shadowProjRelativeTexScale[0][2].x) * _1176))) + (_shadowProjRelativeTexScale[0][2].w);
            if (!(((!(_1198 >= _1148)) || (!(_1198 <= _1149))) || (!(_1202 <= _1149)))) {
              _1217 = (_1206 >= 0.0001f) && ((_1202 >= _1148) && (_1206 <= 1.0f));
              _1225 = select(_1217, _1198, _1167);
              _1226 = select(_1217, _1202, _1168);
              _1227 = select(_1217, _1206, _1169);
              _1228 = select(_1217, 0.0002f, _1170);
              _1229 = select(_1217, 1, _1171);
              _1230 = select(_1217, 0, _1171);
            } else {
              _1225 = _1167;
              _1226 = _1168;
              _1227 = _1169;
              _1228 = _1170;
              _1229 = _1171;
              _1230 = _1171;
            }
            [branch]
            if (!(_1229 == 0)) {
              // [sem: expr_sat]
              _1242 = saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1225, _1226, ((float)((uint)((uint)(_1230))))), (_1227 - _1228))).x));
            } else {
              _1242 = 1.0f;  // [sem: expr_sat]
            }
            _1262 = mad((_terrainShadowProjRelativeTexScale[0].z), _1107, mad((_terrainShadowProjRelativeTexScale[0].y), _1110, ((_terrainShadowProjRelativeTexScale[0].x) * _1106))) + (_terrainShadowProjRelativeTexScale[0].w);
            _1266 = mad((_terrainShadowProjRelativeTexScale[1].z), _1107, mad((_terrainShadowProjRelativeTexScale[1].y), _1110, ((_terrainShadowProjRelativeTexScale[1].x) * _1106))) + (_terrainShadowProjRelativeTexScale[1].w);
            _1270 = mad((_terrainShadowProjRelativeTexScale[2].z), _1107, mad((_terrainShadowProjRelativeTexScale[2].y), _1110, ((_terrainShadowProjRelativeTexScale[2].x) * _1106))) + (_terrainShadowProjRelativeTexScale[2].w);
            if (saturate(_1262) == _1262) {
              if ((_1270 >= 0.0001f) && ((_1270 <= 1.0f) && (saturate(_1266) == _1266))) {
                // [sem: expr_sat]
                _1289 = saturate(1.0f - ((__3__36__0__0__g_terrainShadowDepth.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float2(_1262, _1266), (_1270 + -0.005f))).x));
              } else {
                _1289 = 1.0f;  // [sem: expr_sat]
              }
            } else {
              _1289 = 1.0f;  // [sem: expr_sat]
            }
            _1290 = min(_1242, _1289);
            _1295 = (lerp(_1290, 1.0f, _1020));  // [sem: blended]
          } else {
            _1295 = 1.0f;  // [sem: blended]
          }
          _1300 = max(_1037, 0.01f);
          _1301 = -0.0f - _1300;
          _1310 = exp2((_1301 / _rayleighScaledHeight) * 1.442695f);
          _1311 = exp2((_1301 / _mieScaledHeight) * 1.442695f);
          _1314 = (_1106 * _1106) + (_1107 * _1107);
          _1315 = sqrt(_1314);
          _1319 = max(((_1315 * _1315) + -400000.0f), 0.0f) * 1e-06f;
          _1320 = _cloudAltitude - _1319;
          _1321 = _earthRadius + _405;
          _1327 = ((sqrt((_1321 * _1321) + _1031) - _earthRadius) - _1320) / _cloudThickness;
          if (!((_1327 < 0.0f) || (_1327 > 1.0f))) {
            _1351 = (((_cloudScrollMultiplier * 0.001f) * _cloudFlow) * _time.x) + _cloudSeed;
            _1352 = _405 - _1320;
            _1368 = _464 / _467;
            _1369 = _1368 * _467;
            _1371 = _1368 * _1351;
            _1387 = (4.0f - (saturate(max((_1315 + -2500.0f), 0.0f) * 0.05f) * 3.0f)) * (_cloudDetailScale * 0.001884f);
            _1391 = _1369 * 4.355f;
            _1408 = 1.0f - sqrt(saturate((1.0f - _1327) * 1.4285715f));
            _1427 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_464 * _404) - (_1369 * _cloudScroll.x)), ((_1352 * _464) - _1371), ((_464 * _406) - (_1369 * _cloudScroll.y))), 0.0f)).x)) * _cloudDetailRatio) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_1387 * _404) - (_1391 * _cloudScroll.x)), ((_1387 * _1352) - (_1371 * 4.355f)), ((_1387 * _406) - (_1391 * _cloudScroll.y))), 0.0f)).x)) * ((saturate(_1327 * 4.0f) * 0.8f) + 0.2f);
            _1434 = (saturate(((saturate(saturate(((_428.x + -1.5f) + (saturate((_cloudBaseDensity * 0.5f) + 0.175f) * 3.0f)) + ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_467 * (_404 - _cloudScroll.x)), ((_1352 * _467) - _1351), (_467 * (_406 - _cloudScroll.y))), 0.0f)).x) + -0.5f) * ((_cloudBaseContrast * 10.0f) + 1.0f))) - max((_1408 * 0.5f), ((_1408 * _1408) * _1408))) * saturate(_1327 * 10.0f)) - _1427) / (1.0f - _1427)) * _cloudAlpha);
          } else {
            _1434 = 0.0f;
          }
          if (_593) {
            _1444 = saturate(((_1315 * (1.0f - _cloudNear)) / max(1e-05f, _cloudFadeRange)) + _cloudNear);  // [sem: expr_sat]
          } else {
            _1444 = 1.0f;  // [sem: expr_sat]
          }
          if (!((_435 == 0) || (_cloudDensityVolumeInfo.x == 0))) {
            _1455 = 0.0f;
            _1456 = 0;
            while(true) {
              _1820 = _1455;
              if (!((((int)((uint)(1) << (_1456 & 31))) & _435) == 0)) {
                _1464 = __3__37__0__0__g_cloudDensityVolumes[_1456]._relativeWorldToLocal[0].x;
                _1465 = __3__37__0__0__g_cloudDensityVolumes[_1456]._relativeWorldToLocal[1].x;
                _1466 = __3__37__0__0__g_cloudDensityVolumes[_1456]._relativeWorldToLocal[2].x;
                _1468 = __3__37__0__0__g_cloudDensityVolumes[_1456]._relativeWorldToLocal[0].y;
                _1469 = __3__37__0__0__g_cloudDensityVolumes[_1456]._relativeWorldToLocal[1].y;
                _1470 = __3__37__0__0__g_cloudDensityVolumes[_1456]._relativeWorldToLocal[2].y;
                _1472 = __3__37__0__0__g_cloudDensityVolumes[_1456]._relativeWorldToLocal[0].z;
                _1473 = __3__37__0__0__g_cloudDensityVolumes[_1456]._relativeWorldToLocal[1].z;
                _1474 = __3__37__0__0__g_cloudDensityVolumes[_1456]._relativeWorldToLocal[2].z;
                _1476 = __3__37__0__0__g_cloudDensityVolumes[_1456]._relativeWorldToLocal[0].w;
                _1477 = __3__37__0__0__g_cloudDensityVolumes[_1456]._relativeWorldToLocal[1].w;
                _1478 = __3__37__0__0__g_cloudDensityVolumes[_1456]._relativeWorldToLocal[2].w;
                _1480 = __3__37__0__0__g_cloudDensityVolumes[_1456]._shapeParameter.x;
                _1481 = __3__37__0__0__g_cloudDensityVolumes[_1456]._shapeParameter.z;
                _1482 = __3__37__0__0__g_cloudDensityVolumes[_1456]._shapeParameter.w;
                _1484 = __3__37__0__0__g_cloudDensityVolumes[_1456]._macroNoiseParameter.x;
                _1485 = __3__37__0__0__g_cloudDensityVolumes[_1456]._macroNoiseParameter.y;
                _1486 = __3__37__0__0__g_cloudDensityVolumes[_1456]._macroNoiseParameter.z;
                _1487 = __3__37__0__0__g_cloudDensityVolumes[_1456]._macroNoiseParameter.w;
                _1489 = __3__37__0__0__g_cloudDensityVolumes[_1456]._detailNoiseParameter.x;
                _1490 = __3__37__0__0__g_cloudDensityVolumes[_1456]._detailNoiseParameter.y;
                _1491 = __3__37__0__0__g_cloudDensityVolumes[_1456]._detailNoiseParameter.z;
                _1492 = __3__37__0__0__g_cloudDensityVolumes[_1456]._detailNoiseParameter.w;
                _1494 = __3__37__0__0__g_cloudDensityVolumes[_1456]._modeParameter.x;
                _1495 = __3__37__0__0__g_cloudDensityVolumes[_1456]._modeParameter.y;
                _1497 = __3__37__0__0__g_cloudDensityVolumes[_1456]._vortexParameter.x;
                _1498 = __3__37__0__0__g_cloudDensityVolumes[_1456]._vortexParameter.y;
                _1499 = __3__37__0__0__g_cloudDensityVolumes[_1456]._vortexParameter.z;
                _1500 = __3__37__0__0__g_cloudDensityVolumes[_1456]._vortexParameter.w;
                _1502 = __3__37__0__0__g_cloudDensityVolumes[_1456]._spiralParameter.x;
                _1503 = __3__37__0__0__g_cloudDensityVolumes[_1456]._spiralParameter.y;
                _1504 = __3__37__0__0__g_cloudDensityVolumes[_1456]._spiralParameter.z;
                _1505 = __3__37__0__0__g_cloudDensityVolumes[_1456]._spiralParameter.w;
                _1507 = __3__37__0__0__g_cloudDensityVolumes[_1456]._animationParameter.x;
                _1508 = __3__37__0__0__g_cloudDensityVolumes[_1456]._animationParameter.y;
                _1509 = __3__37__0__0__g_cloudDensityVolumes[_1456]._animationParameter.z;
                _1510 = __3__37__0__0__g_cloudDensityVolumes[_1456]._animationParameter.w;
                _1512 = __3__37__0__0__g_cloudDensityVolumes[_1456]._flowParameter.x;
                _1513 = __3__37__0__0__g_cloudDensityVolumes[_1456]._flowParameter.y;
                _1514 = __3__37__0__0__g_cloudDensityVolumes[_1456]._flowParameter.z;
                _1516 = __3__37__0__0__g_cloudDensityVolumes[_1456]._tornadoParameter.x;
                _1517 = __3__37__0__0__g_cloudDensityVolumes[_1456]._tornadoParameter.y;
                _1518 = __3__37__0__0__g_cloudDensityVolumes[_1456]._tornadoParameter.z;
                _1519 = __3__37__0__0__g_cloudDensityVolumes[_1456]._tornadoParameter.w;
                _1523 = mad(_1472, _406, mad(_1468, _405, (_1464 * _404))) + _1476;
                _1527 = mad(_1473, _406, mad(_1469, _405, (_1465 * _404))) + _1477;
                _1531 = mad(_1474, _406, mad(_1470, _405, (_1466 * _404))) + _1478;
                _1533 = abs(_1527);
                _1539 = max((abs(_1523) + -0.5f), max((_1533 + -0.5f), (abs(_1531) + -0.5f)));
                if (!(_1539 >= 0.0f)) {
                  _1542 = __3__37__0__0__g_cloudDensityVolumes[_1456]._shapeParameter.y;
                  _1545 = max((saturate(_1542) * 0.5f), 0.0001f);
                  _1548 = saturate((_1545 + _1539) / _1545);  // [sem: expr_sat]
                  _1553 = 1.0f - ((_1548 * _1548) * (3.0f - (_1548 * 2.0f)));
                  if (!(_1553 <= 0.0f)) {
                    _1562 = sqrt((_1531 * _1531) + (_1523 * _1523)) * 2.0f;
                    _1566 = saturate(1.0f - (_1562 / max(_1498, 0.0001f)));  // [sem: expr_sat]
                    _1567 = _time.x * _1510;
                    _1568 = (_1494 == 1);
                    _1569 = (_1494 == 2);
                    if (_1568) {
                      _1646 = exp2(log2(_1566) * max(_1505, 0.0001f));
                      _1648 = max(_1504, 0.0001f);
                      _1652 = _1527 / (((max(_1503, 0.0001f) - _1648) * _1646) + _1648);
                      _1659 = (((_1566 * _1566) * _1497) * ((_1562 * _1499) + _1527)) - (_1566 * _1567);
                      _1660 = sin(_1659);
                      _1661 = cos(_1659);
                      _1664 = (_1661 * _1523) - (_1660 * _1531);
                      _1667 = (_1661 * _1531) + (_1660 * _1523);
                      if (_1569) {
                        _1669 = 0.0f;
                        _1670 = 1.0f;
                        _1671 = _1646;
                        _1672 = _1566;
                        _1673 = _1664;
                        _1674 = _1652;
                        _1675 = _1667;
                        _1695 = _1670;
                        _1696 = _1671;
                        _1697 = _1672;
                        _1698 = _1673;
                        _1699 = _1674;
                        _1700 = _1675;
                        _1701 = max(_1669, ((_1533 * 2.0f) + -1.0f));
                      } else {
                        _1680 = _1646;
                        _1681 = _1664;
                        _1682 = _1652;
                        _1683 = _1667;
                        _1684 = _1681 * 2.0f;
                        _1685 = _1682 * 2.0f;
                        _1686 = _1683 * 2.0f;
                        _1695 = 1.0f;
                        _1696 = _1680;
                        _1697 = _1566;
                        _1698 = _1681;
                        _1699 = _1682;
                        _1700 = _1683;
                        _1701 = (sqrt(((_1685 * _1685) + (_1684 * _1684)) + (_1686 * _1686)) + -1.0f);
                      }
                    } else {
                      if (_1569) {
                        _1573 = saturate(_1527 + 0.5f);  // [sem: expr_sat]
                        _1579 = max(_1516, 0.0001f);
                        _1582 = ((max(_1517, 0.0001f) - _1579) * exp2(log2(_1573) * max(_1518, 0.0001f))) + _1579;
                        _1584 = atan(_1531 / _1523);
                        _1587 = (_1523 < 0.0f);
                        _1588 = (_1523 == 0.0f);
                        _1589 = (_1531 >= 0.0f);
                        _1590 = (_1531 < 0.0f);
                        _1600 = max(((float)((uint)((uint)(_1495)))), 1.0f);
                        _1601 = _1573 * _1499;
                        _1612 = _1582 * _1492;
                        _1614 = max((_1582 - _1612), 0.0f);
                        _1615 = _1562 - _1614;
                        _1616 = _1614 * (acos(min(max(cos(((((_1601 * -6.2831855f) - _1567) + select((_1588 && _1589), 1.5707964f, select((_1588 && _1590), -1.5707964f, select((_1587 && _1590), (_1584 + -3.1415927f), select((_1587 && _1589), (_1584 + 3.1415927f), _1584))))) * _1600) + _1502), -1.0f), 1.0f)) / _1600);
                        _1621 = _1562 - _1582;
                        _1630 = saturate(1.0f - (_1562 / _1582));  // [sem: expr_sat]
                        _1633 = ((_1630 + _1601) * _1497) - _1567;
                        _1634 = sin(_1633);
                        _1635 = cos(_1633);
                        _1669 = ((saturate(_1500) * (((-0.0f - _1621) - _1612) + sqrt((_1615 * _1615) + (_1616 * _1616)))) + _1621);
                        _1670 = _1582;
                        _1671 = 0.0f;
                        _1672 = _1630;
                        _1673 = ((_1635 * _1523) - (_1634 * _1531));
                        _1674 = _1527;
                        _1675 = ((_1635 * _1531) + (_1634 * _1523));
                        _1695 = _1670;
                        _1696 = _1671;
                        _1697 = _1672;
                        _1698 = _1673;
                        _1699 = _1674;
                        _1700 = _1675;
                        _1701 = max(_1669, ((_1533 * 2.0f) + -1.0f));
                      } else {
                        _1680 = 0.0f;
                        _1681 = _1523;
                        _1682 = _1527;
                        _1683 = _1531;
                        _1684 = _1681 * 2.0f;
                        _1685 = _1682 * 2.0f;
                        _1686 = _1683 * 2.0f;
                        _1695 = 1.0f;
                        _1696 = _1680;
                        _1697 = _1566;
                        _1698 = _1681;
                        _1699 = _1682;
                        _1700 = _1683;
                        _1701 = (sqrt(((_1685 * _1685) + (_1684 * _1684)) + (_1686 * _1686)) + -1.0f);
                      }
                    }
                    if (_1485 > 0.0f) {
                      _1704 = _time.x * _1508;
                      _1708 = max(_1484, 0.0001f);
                      _1726 = (_1701 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_1704 * _1512) + _1486) + (_1708 * _1698)), (((_1704 * _1513) + _1487) + (_1708 * _1699)), (((_1704 * _1514) + _1491) + (_1708 * _1700))), 0.0f)).x) + -0.5f) * _1485));
                    } else {
                      _1726 = _1701;
                    }
                    if (_1568 && (_1500 > 0.0f)) {
                      _1731 = atan(_1531 / _1523);
                      _1734 = (_1523 < 0.0f);
                      _1735 = (_1523 == 0.0f);
                      _1736 = (_1531 >= 0.0f);
                      _1737 = (_1531 < 0.0f);
                      _1759 = (_1726 - (((_1500 * 0.5f) * _1697) * cos(((((_1562 * _1499) - _1567) + select((_1735 && _1736), 1.5707964f, select((_1735 && _1737), -1.5707964f, select((_1734 && _1737), (_1731 + -3.1415927f), select((_1734 && _1736), (_1731 + 3.1415927f), _1731))))) * max(((float)((uint)((uint)(_1495)))), 1.0f)) + _1502)));
                    } else {
                      _1759 = _1726;
                    }
                    if (_1569 && (_1519 > 0.0f)) {
                      _1767 = max(_1759, ((_1695 * _1519) - _1562));
                    } else {
                      _1767 = _1759;
                    }
                    _1769 = max(_1482, 0.0001f);
                    _1775 = saturate((((_1481 - (_1696 * _1507)) + _1767) + _1769) / (_1769 * 2.0f));  // [sem: expr_sat]
                    _1780 = 1.0f - ((_1775 * _1775) * (3.0f - (_1775 * 2.0f)));
                    if (!((_1780 >= 1.0f) || ((_1490 <= 0.0f) || (_1780 <= 0.0f)))) {
                      _1787 = _time.x * _1509;
                      _1791 = max(_1489, 0.0001f);
                      // [sem: expr_sat]
                      _1815 = saturate(_1780 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_1787 * _1512) + _1486) + (_1791 * _1698)), (((_1787 * _1513) + _1487) + (_1791 * _1699)), (((_1787 * _1514) + _1491) + (_1791 * _1700))), 0.0f)).x) * _1490) * saturate(1.0f - abs((_1780 * 2.0f) + -1.0f))));
                    } else {
                      _1815 = _1780;  // [sem: expr_sat]
                    }
                    _1820 = (((_1553 * _1480) * _1815) + _1455);
                  } else {
                    _1820 = _1455;
                  }
                } else {
                  _1820 = _1455;
                }
              } else {
                _1820 = _1455;
              }
              _1821 = (uint)((uint)(_1456)) + (uint)(1);
              if ((uint)_1821 < (uint)_cloudDensityVolumeInfo.x) {
                _1455 = _1820;
                _1456 = _1821;
                continue;
              }
              while(true) {
                _1826 = saturate(_1820);  // [sem: _1820_sat]
                break;
              }
              break;
            }
          } else {
            _1826 = 0.0f;  // [sem: _1820_sat]
          }
          _1828 = saturate(_1826 + (_1444 * _1434));  // [sem: expr_sat]
          _1830 = _405 - _viewPos.y;
          _1833 = sqrt(_1314 + (_1830 * _1830));
          _1839 = max(1e-06f, (_heightFogScale * 0.0025f));
          _1842 = _1839 * _cloudScroll.x;
          _1843 = _1839 * _cloudScroll.y;
          _1844 = _1839 * _404;
          _1845 = _1839 * _405;
          _1846 = _1839 * _406;
          // [sem: _3__36__0__0__g_texCloudDetail_sampleLod]
          _1872 = __3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_1844 * 6.393882f) - (_1842 * 1.871f)), (_1845 * 6.393882f), ((_1846 * 6.393882f) - (_1843 * 1.871f))), 0.0f);
          _1881 = _heightFogFalloff * -0.14426951f;
          _1896 = (((saturate(_1833 * 0.0078125f) * 2.0f) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_1844 * 0.5127f) - _1842), (_1845 * 0.5127f), ((_1846 * 0.5127f) - _1843)), 0.0f)).x))) * (((0.5f - _1872.x) * saturate((_1833 + -300.0f) * 0.0025f)) + _1872.x)) * ((exp2(_1881 * max(0.001f, (_1300 - _heightFogBaseline))) * _heightFogDensity) + (exp2(_1881 * max(0.001f, ((_1300 - _heightScaleMin) - ((_heightScaleMax - _heightScaleMin) * _428.z)))) * _428.y));
          _1897 = _405 - _cloudAltitude;
          _1899 = (_1319 + _1897) / _cloudThickness;
          if (!(_sunDirection.y > 0.0f)) {
            if (!(_sunDirection.y > _moonDirection.y)) {
              _1909 = _moonDirection.x;
              _1910 = _moonDirection.y;
              _1911 = _moonDirection.z;
            } else {
              _1909 = _sunDirection.x;
              _1910 = _sunDirection.y;
              _1911 = _sunDirection.z;
            }
          } else {
            _1909 = _sunDirection.x;
            _1910 = _sunDirection.y;
            _1911 = _sunDirection.z;
          }
          _1912 = (_1910 > 0.0f);
          _1921 = ((0.5f - (((float)((int)((int)((int)(uint)(_1912)) - (int)((int)(uint)((int)(_1910 < 0.0f)))))) * 0.5f)) * _cloudThickness) + _1320;
          if (_405 < _1320) {
            _1924 = dot(float3(0.0f, 1.0f, 0.0f), float3(_1909, _1910, _1911));
            _1930 = select((abs(_1924) < 1e-08f), 1e+08f, ((_1921 - dot(float3(0.0f, 1.0f, 0.0f), float3(_404, _405, _406))) / _1924));
            _1936 = ((_1930 * _1909) + _404);
            _1937 = _1921;
            _1938 = ((_1930 * _1911) + _406);
          } else {
            _1936 = _404;
            _1937 = _405;
            _1938 = _406;
          }
          _1952 = _cloudScatteringCoefficient / _distanceScale;
          _1957 = abs(_1910);
          _1959 = saturate(_1957 * 4.0f);  // [sem: expr_sat]
          _1961 = (_1959 * _1959) * exp2(((_distanceScale * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3((((_1936 - _viewPos.x) * 5e-05f) + 0.5f), ((_1937 - _cloudAltitude) / _cloudThickness), (((_1938 - _viewPos.z) * 5e-05f) + 0.5f)), 0.0f)).x)) * _1952);
          _1967 = ((1.0f - _1961) * saturate((_1897 - _cloudThickness) * 0.1f)) + _1961;
          _1970 = -0.0f - _1952;
          _1971 = (log2(_1967) * 0.6931472f) / _1970;
          if ((_1828 > 0.001f) && ((_1826 > 0.001f) || ((_1899 >= 0.0f) && (_1899 <= 1.0f)))) {
            _1985 = (_405 - _1320) / _cloudThickness;
            if (((_1985 >= 0.0f) && (_1985 <= 1.0f)) && (_1957 > 0.001f)) {
              _2002 = min(300.0f, (((_1320 - _405) + select(_1912, _cloudThickness, 0.0f)) / _1910));
            } else {
              _2002 = 300.0f;
            }
            if ((_cloudDensityVolumeInfo.y & 1) == 0) {
              _2127 = 0.0f;
              _2128 = 3.4028235e+38f;
              _2129 = ((int)((uint)((uint)(1) << (_cloudDensityVolumeInfo.x & 31)) + (uint)(-1)));
            } else {
              if (!(_cloudDensityVolumeInfo.x == 0)) {
                _2014 = 0;
                _2015 = 3.4028235e+38f;
                _2016 = 0.0f;
                _2017 = 0;
                while(true) {
                  _2020 = __3__37__0__0__g_cloudDensityVolumes[_2014]._relativeWorldToLocal[0].x;
                  _2021 = __3__37__0__0__g_cloudDensityVolumes[_2014]._relativeWorldToLocal[1].x;
                  _2022 = __3__37__0__0__g_cloudDensityVolumes[_2014]._relativeWorldToLocal[2].x;
                  _2024 = __3__37__0__0__g_cloudDensityVolumes[_2014]._relativeWorldToLocal[0].y;
                  _2025 = __3__37__0__0__g_cloudDensityVolumes[_2014]._relativeWorldToLocal[1].y;
                  _2026 = __3__37__0__0__g_cloudDensityVolumes[_2014]._relativeWorldToLocal[2].y;
                  _2028 = __3__37__0__0__g_cloudDensityVolumes[_2014]._relativeWorldToLocal[0].z;
                  _2029 = __3__37__0__0__g_cloudDensityVolumes[_2014]._relativeWorldToLocal[1].z;
                  _2030 = __3__37__0__0__g_cloudDensityVolumes[_2014]._relativeWorldToLocal[2].z;
                  _2032 = __3__37__0__0__g_cloudDensityVolumes[_2014]._relativeWorldToLocal[0].w;
                  _2033 = __3__37__0__0__g_cloudDensityVolumes[_2014]._relativeWorldToLocal[1].w;
                  _2034 = __3__37__0__0__g_cloudDensityVolumes[_2014]._relativeWorldToLocal[2].w;
                  _2038 = mad(_2028, _406, mad(_2024, _405, (_2020 * _404))) + _2032;
                  _2042 = mad(_2029, _406, mad(_2025, _405, (_2021 * _404))) + _2033;
                  _2046 = mad(_2030, _406, mad(_2026, _405, (_2022 * _404))) + _2034;
                  _2049 = mad(_2028, _1911, mad(_2024, _1910, (_2020 * _1909)));
                  _2052 = mad(_2029, _1911, mad(_2025, _1910, (_2021 * _1909)));
                  _2055 = mad(_2030, _1911, mad(_2026, _1910, (_2022 * _1909)));
                  _2056 = abs(_2049);
                  if (!(_2056 < 1e-06f) || !(abs(_2038) > 0.5f)) {
                    _2062 = abs(_2052);
                    if (!(_2062 < 1e-06f) || !(abs(_2042) > 0.5f)) {
                      _2068 = abs(_2055);
                      if (!(_2068 < 1e-06f) || !(abs(_2046) > 0.5f)) {
                        _2083 = max(_2056, 1e-06f) * select((_2049 < 0.0f), -1.0f, 1.0f);
                        _2084 = max(_2062, 1e-06f) * select((_2052 < 0.0f), -1.0f, 1.0f);
                        _2085 = max(_2068, 1e-06f) * select((_2055 < 0.0f), -1.0f, 1.0f);
                        _2089 = (-0.5f - _2038) / _2083;
                        _2090 = (-0.5f - _2042) / _2084;
                        _2091 = (-0.5f - _2046) / _2085;
                        _2095 = (0.5f - _2038) / _2083;
                        _2096 = (0.5f - _2042) / _2084;
                        _2097 = (0.5f - _2046) / _2085;
                        _2108 = max(max(max(min(_2089, _2095), min(_2090, _2096)), min(_2091, _2097)), 0.0f);
                        _2109 = min(min(min(max(_2089, _2095), max(_2090, _2096)), max(_2091, _2097)), 3.4028235e+38f);
                        if (!(_2109 < _2108)) {
                          _2118 = min(_2015, _2108);
                          _2119 = max(_2016, _2109);
                          _2120 = ((int)(_2017) | (int)((int)((uint)(1) << (_2014 & 31))));
                        } else {
                          _2118 = _2015;
                          _2119 = _2016;
                          _2120 = _2017;
                        }
                      } else {
                        _2118 = _2015;
                        _2119 = _2016;
                        _2120 = _2017;
                      }
                    } else {
                      _2118 = _2015;
                      _2119 = _2016;
                      _2120 = _2017;
                    }
                  } else {
                    _2118 = _2015;
                    _2119 = _2016;
                    _2120 = _2017;
                  }
                  _2121 = (uint)((uint)(_2014)) + (uint)(1);
                  if ((uint)_2121 < (uint)_cloudDensityVolumeInfo.x) {
                    _2014 = _2121;
                    _2015 = _2118;
                    _2016 = _2119;
                    _2017 = _2120;
                    continue;
                  }
                  _2127 = _2118;
                  _2128 = _2119;
                  _2129 = _2120;
                  break;
                }
              } else {
                _2127 = 3.4028235e+38f;
                _2128 = 0.0f;
                _2129 = 0;
              }
            }
            _2130 = _2002 * 0.2f;
            _2134 = _2002 * 0.1f;
            _2142 = 0.0f;
            _2143 = _2130;
            _2144 = (_2130 * _1909);
            _2145 = (_2130 * _1910);
            _2146 = (_2130 * _1911);
            _2147 = _2134;
            _2148 = ((_2134 * _1909) + _404);
            _2149 = ((_2134 * _1910) + _405);
            _2150 = ((_2134 * _1911) + _406);
            _2151 = 0;
            while(true) {
              _2155 = select(((_2147 >= _2127) && (_2147 <= _2128)), _2129, 0);
              _2161 = _2148 - _viewPos.x;
              _2162 = _2150 - _viewPos.z;
              _2166 = sqrt((_2161 * _2161) + (_2162 * _2162));
              _2173 = _cloudAltitude - (max(((_2166 * _2166) + -400000.0f), 0.0f) * 1e-06f);
              _2178 = _cloudDetailScale * 0.004f;
              _2181 = _cloudBaseScale * 0.0004f;
              _2186 = _earthRadius + _2149;
              _2195 = ((sqrt(((_2150 * _2150) + (_2148 * _2148)) + (_2186 * _2186)) - _2173) - _earthRadius) / _cloudThickness;
              if (!((_2195 < 0.0f) || (_2195 > 1.0f))) {
                _2238 = (((_cloudScrollMultiplier * 0.001f) * _cloudFlow) * _time.x) + _cloudSeed;
                _2239 = _2149 - _2173;
                _2255 = _2178 / _2181;
                _2256 = _2255 * _2181;
                _2258 = _2255 * _2238;
                _2270 = saturate(max((_2166 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                _2274 = (4.0f - (_2270 * 3.0f)) * (_cloudDetailScale * 0.001884f);
                _2278 = _2256 * 4.355f;
                _2297 = 1.0f - sqrt(saturate((1.0f - _2195) * 1.4285715f));
                // [sem: expr_sat]
                _2313 = saturate(saturate((((saturate((_cloudBaseDensity * 0.5f) + 0.175f) * 3.0f) + -1.5f) + (((float4)(__3__36__0__0__g_climateTex2.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((((_2148 / _climateTextureOnePixelMeter.x) + ((float)((int)((int)(_climateTextureSize.x) >> 1)))) / ((float)((int)(_climateTextureSize.x)))), (1.0f - (((_2150 / _climateTextureOnePixelMeter.y) + ((float)((int)((int)(_climateTextureSize.y) >> 1)))) / ((float)((int)(_climateTextureSize.y)))))), 0.0f))).x)) + ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_2181 * (_2148 - _cloudScroll.x)), ((_2181 * _2239) - _2238), (_2181 * (_2150 - _cloudScroll.y))), 0.0f)).x) + -0.5f) * ((_cloudBaseContrast * 10.0f) + 1.0f))) - max((_2297 * 0.5f), ((_2297 * _2297) * _2297))) * saturate(_2195 * 10.0f);
                _2316 = ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_2274 * _2148) - (_2278 * _cloudScroll.x)), ((_2274 * _2239) - (_2258 * 4.355f)), ((_2274 * _2150) - (_2278 * _cloudScroll.y))), 0.0f)).x) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_2178 * _2148) - (_2256 * _cloudScroll.x)), ((_2178 * _2239) - _2258), ((_2178 * _2150) - (_2256 * _cloudScroll.y))), 0.0f)).x))) * ((saturate(_2195 * 4.0f) * 0.8f) + 0.2f)) * _cloudDetailRatio;
                _2317 = _2316 * ((_2270 * 0.4f) + 0.1f);
                _2329 = (saturate((_2313 - _2316) / (1.0f - _2316)) * _cloudAlpha);
                _2330 = (saturate((_2313 - _2317) / (1.0f - _2317)) * _cloudAlpha);
              } else {
                _2329 = 0.0f;
                _2330 = 0.0f;
              }
              if (!((_2155 == 0) || (_cloudDensityVolumeInfo.x == 0))) {
                _2340 = 0.0f;
                _2341 = 0;
                while(true) {
                  _2706 = _2340;
                  if (!((((int)((uint)(1) << (_2341 & 31))) & _2155) == 0)) {
                    _2349 = __3__37__0__0__g_cloudDensityVolumes[_2341]._relativeWorldToLocal[0].x;
                    _2350 = __3__37__0__0__g_cloudDensityVolumes[_2341]._relativeWorldToLocal[1].x;
                    _2351 = __3__37__0__0__g_cloudDensityVolumes[_2341]._relativeWorldToLocal[2].x;
                    _2353 = __3__37__0__0__g_cloudDensityVolumes[_2341]._relativeWorldToLocal[0].y;
                    _2354 = __3__37__0__0__g_cloudDensityVolumes[_2341]._relativeWorldToLocal[1].y;
                    _2355 = __3__37__0__0__g_cloudDensityVolumes[_2341]._relativeWorldToLocal[2].y;
                    _2357 = __3__37__0__0__g_cloudDensityVolumes[_2341]._relativeWorldToLocal[0].z;
                    _2358 = __3__37__0__0__g_cloudDensityVolumes[_2341]._relativeWorldToLocal[1].z;
                    _2359 = __3__37__0__0__g_cloudDensityVolumes[_2341]._relativeWorldToLocal[2].z;
                    _2361 = __3__37__0__0__g_cloudDensityVolumes[_2341]._relativeWorldToLocal[0].w;
                    _2362 = __3__37__0__0__g_cloudDensityVolumes[_2341]._relativeWorldToLocal[1].w;
                    _2363 = __3__37__0__0__g_cloudDensityVolumes[_2341]._relativeWorldToLocal[2].w;
                    _2365 = __3__37__0__0__g_cloudDensityVolumes[_2341]._shapeParameter.x;
                    _2366 = __3__37__0__0__g_cloudDensityVolumes[_2341]._shapeParameter.z;
                    _2367 = __3__37__0__0__g_cloudDensityVolumes[_2341]._shapeParameter.w;
                    _2369 = __3__37__0__0__g_cloudDensityVolumes[_2341]._macroNoiseParameter.x;
                    _2370 = __3__37__0__0__g_cloudDensityVolumes[_2341]._macroNoiseParameter.y;
                    _2371 = __3__37__0__0__g_cloudDensityVolumes[_2341]._macroNoiseParameter.z;
                    _2372 = __3__37__0__0__g_cloudDensityVolumes[_2341]._macroNoiseParameter.w;
                    _2374 = __3__37__0__0__g_cloudDensityVolumes[_2341]._detailNoiseParameter.x;
                    _2375 = __3__37__0__0__g_cloudDensityVolumes[_2341]._detailNoiseParameter.y;
                    _2376 = __3__37__0__0__g_cloudDensityVolumes[_2341]._detailNoiseParameter.z;
                    _2377 = __3__37__0__0__g_cloudDensityVolumes[_2341]._detailNoiseParameter.w;
                    _2379 = __3__37__0__0__g_cloudDensityVolumes[_2341]._modeParameter.x;
                    _2380 = __3__37__0__0__g_cloudDensityVolumes[_2341]._modeParameter.y;
                    _2382 = __3__37__0__0__g_cloudDensityVolumes[_2341]._vortexParameter.x;
                    _2383 = __3__37__0__0__g_cloudDensityVolumes[_2341]._vortexParameter.y;
                    _2384 = __3__37__0__0__g_cloudDensityVolumes[_2341]._vortexParameter.z;
                    _2385 = __3__37__0__0__g_cloudDensityVolumes[_2341]._vortexParameter.w;
                    _2387 = __3__37__0__0__g_cloudDensityVolumes[_2341]._spiralParameter.x;
                    _2388 = __3__37__0__0__g_cloudDensityVolumes[_2341]._spiralParameter.y;
                    _2389 = __3__37__0__0__g_cloudDensityVolumes[_2341]._spiralParameter.z;
                    _2390 = __3__37__0__0__g_cloudDensityVolumes[_2341]._spiralParameter.w;
                    _2392 = __3__37__0__0__g_cloudDensityVolumes[_2341]._animationParameter.x;
                    _2393 = __3__37__0__0__g_cloudDensityVolumes[_2341]._animationParameter.y;
                    _2394 = __3__37__0__0__g_cloudDensityVolumes[_2341]._animationParameter.z;
                    _2395 = __3__37__0__0__g_cloudDensityVolumes[_2341]._animationParameter.w;
                    _2397 = __3__37__0__0__g_cloudDensityVolumes[_2341]._flowParameter.x;
                    _2398 = __3__37__0__0__g_cloudDensityVolumes[_2341]._flowParameter.y;
                    _2399 = __3__37__0__0__g_cloudDensityVolumes[_2341]._flowParameter.z;
                    _2401 = __3__37__0__0__g_cloudDensityVolumes[_2341]._tornadoParameter.x;
                    _2402 = __3__37__0__0__g_cloudDensityVolumes[_2341]._tornadoParameter.y;
                    _2403 = __3__37__0__0__g_cloudDensityVolumes[_2341]._tornadoParameter.z;
                    _2404 = __3__37__0__0__g_cloudDensityVolumes[_2341]._tornadoParameter.w;
                    _2408 = mad(_2357, _2150, mad(_2353, _2149, (_2349 * _2148))) + _2361;
                    _2412 = mad(_2358, _2150, mad(_2354, _2149, (_2350 * _2148))) + _2362;
                    _2416 = mad(_2359, _2150, mad(_2355, _2149, (_2351 * _2148))) + _2363;
                    _2418 = abs(_2412);
                    _2424 = max((abs(_2408) + -0.5f), max((_2418 + -0.5f), (abs(_2416) + -0.5f)));
                    if (!(_2424 >= 0.0f)) {
                      _2427 = __3__37__0__0__g_cloudDensityVolumes[_2341]._shapeParameter.y;
                      _2430 = max((saturate(_2427) * 0.5f), 0.0001f);
                      _2433 = saturate((_2430 + _2424) / _2430);  // [sem: expr_sat]
                      _2438 = 1.0f - ((_2433 * _2433) * (3.0f - (_2433 * 2.0f)));
                      if (!(_2438 <= 0.0f)) {
                        _2447 = sqrt((_2416 * _2416) + (_2408 * _2408)) * 2.0f;
                        _2451 = saturate(1.0f - (_2447 / max(_2383, 0.0001f)));  // [sem: expr_sat]
                        _2452 = _time.x * _2395;
                        _2453 = (_2379 == 1);
                        _2454 = (_2379 == 2);
                        if (_2453) {
                          _2531 = exp2(log2(_2451) * max(_2390, 0.0001f));
                          _2533 = max(_2389, 0.0001f);
                          _2537 = _2412 / (((max(_2388, 0.0001f) - _2533) * _2531) + _2533);
                          _2544 = (((_2451 * _2451) * _2382) * ((_2447 * _2384) + _2412)) - (_2451 * _2452);
                          _2545 = sin(_2544);
                          _2546 = cos(_2544);
                          _2549 = (_2546 * _2408) - (_2545 * _2416);
                          _2552 = (_2546 * _2416) + (_2545 * _2408);
                          if (_2454) {
                            _2554 = 0.0f;
                            _2555 = 1.0f;
                            _2556 = _2531;
                            _2557 = _2451;
                            _2558 = _2549;
                            _2559 = _2537;
                            _2560 = _2552;
                            _2580 = _2555;
                            _2581 = _2556;
                            _2582 = _2557;
                            _2583 = _2558;
                            _2584 = _2559;
                            _2585 = _2560;
                            _2586 = max(_2554, ((_2418 * 2.0f) + -1.0f));
                          } else {
                            _2565 = _2531;
                            _2566 = _2549;
                            _2567 = _2537;
                            _2568 = _2552;
                            _2569 = _2566 * 2.0f;
                            _2570 = _2567 * 2.0f;
                            _2571 = _2568 * 2.0f;
                            _2580 = 1.0f;
                            _2581 = _2565;
                            _2582 = _2451;
                            _2583 = _2566;
                            _2584 = _2567;
                            _2585 = _2568;
                            _2586 = (sqrt(((_2570 * _2570) + (_2569 * _2569)) + (_2571 * _2571)) + -1.0f);
                          }
                        } else {
                          if (_2454) {
                            _2458 = saturate(_2412 + 0.5f);  // [sem: expr_sat]
                            _2464 = max(_2401, 0.0001f);
                            _2467 = ((max(_2402, 0.0001f) - _2464) * exp2(log2(_2458) * max(_2403, 0.0001f))) + _2464;
                            _2469 = atan(_2416 / _2408);
                            _2472 = (_2408 < 0.0f);
                            _2473 = (_2408 == 0.0f);
                            _2474 = (_2416 >= 0.0f);
                            _2475 = (_2416 < 0.0f);
                            _2485 = max(((float)((uint)((uint)(_2380)))), 1.0f);
                            _2486 = _2458 * _2384;
                            _2497 = _2467 * _2377;
                            _2499 = max((_2467 - _2497), 0.0f);
                            _2500 = _2447 - _2499;
                            _2501 = _2499 * (acos(min(max(cos(((((_2486 * -6.2831855f) - _2452) + select((_2473 && _2474), 1.5707964f, select((_2473 && _2475), -1.5707964f, select((_2472 && _2475), (_2469 + -3.1415927f), select((_2472 && _2474), (_2469 + 3.1415927f), _2469))))) * _2485) + _2387), -1.0f), 1.0f)) / _2485);
                            _2506 = _2447 - _2467;
                            _2515 = saturate(1.0f - (_2447 / _2467));  // [sem: expr_sat]
                            _2518 = ((_2515 + _2486) * _2382) - _2452;
                            _2519 = sin(_2518);
                            _2520 = cos(_2518);
                            _2554 = ((saturate(_2385) * (((-0.0f - _2506) - _2497) + sqrt((_2500 * _2500) + (_2501 * _2501)))) + _2506);
                            _2555 = _2467;
                            _2556 = 0.0f;
                            _2557 = _2515;
                            _2558 = ((_2520 * _2408) - (_2519 * _2416));
                            _2559 = _2412;
                            _2560 = ((_2520 * _2416) + (_2519 * _2408));
                            _2580 = _2555;
                            _2581 = _2556;
                            _2582 = _2557;
                            _2583 = _2558;
                            _2584 = _2559;
                            _2585 = _2560;
                            _2586 = max(_2554, ((_2418 * 2.0f) + -1.0f));
                          } else {
                            _2565 = 0.0f;
                            _2566 = _2408;
                            _2567 = _2412;
                            _2568 = _2416;
                            _2569 = _2566 * 2.0f;
                            _2570 = _2567 * 2.0f;
                            _2571 = _2568 * 2.0f;
                            _2580 = 1.0f;
                            _2581 = _2565;
                            _2582 = _2451;
                            _2583 = _2566;
                            _2584 = _2567;
                            _2585 = _2568;
                            _2586 = (sqrt(((_2570 * _2570) + (_2569 * _2569)) + (_2571 * _2571)) + -1.0f);
                          }
                        }
                        if (_2370 > 0.0f) {
                          _2589 = _time.x * _2393;
                          _2593 = max(_2369, 0.0001f);
                          _2611 = (_2586 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_2589 * _2397) + _2371) + (_2593 * _2583)), (((_2589 * _2398) + _2372) + (_2593 * _2584)), (((_2589 * _2399) + _2376) + (_2593 * _2585))), 0.0f)).x) + -0.5f) * _2370));
                        } else {
                          _2611 = _2586;
                        }
                        if (_2453 && (_2385 > 0.0f)) {
                          _2616 = atan(_2416 / _2408);
                          _2619 = (_2408 < 0.0f);
                          _2620 = (_2408 == 0.0f);
                          _2621 = (_2416 >= 0.0f);
                          _2622 = (_2416 < 0.0f);
                          _2644 = (_2611 - (((_2385 * 0.5f) * _2582) * cos(((((_2447 * _2384) - _2452) + select((_2620 && _2621), 1.5707964f, select((_2620 && _2622), -1.5707964f, select((_2619 && _2622), (_2616 + -3.1415927f), select((_2619 && _2621), (_2616 + 3.1415927f), _2616))))) * max(((float)((uint)((uint)(_2380)))), 1.0f)) + _2387)));
                        } else {
                          _2644 = _2611;
                        }
                        if (_2454 && (_2404 > 0.0f)) {
                          _2652 = max(_2644, ((_2580 * _2404) - _2447));
                        } else {
                          _2652 = _2644;
                        }
                        _2654 = max(_2367, 0.0001f);
                        _2660 = saturate((((_2366 - (_2581 * _2392)) + _2652) + _2654) / (_2654 * 2.0f));  // [sem: expr_sat]
                        _2665 = 1.0f - ((_2660 * _2660) * (3.0f - (_2660 * 2.0f)));
                        if (!((_2665 >= 1.0f) || ((((_cloudDensityVolumeInfo.y & 2) != 0) || (_2375 <= 0.0f)) || (_2665 <= 0.0f)))) {
                          _2673 = _time.x * _2394;
                          _2677 = max(_2374, 0.0001f);
                          // [sem: expr_sat]
                          _2701 = saturate(_2665 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_2673 * _2397) + _2371) + (_2677 * _2583)), (((_2673 * _2398) + _2372) + (_2677 * _2584)), (((_2673 * _2399) + _2376) + (_2677 * _2585))), 0.0f)).x) * _2375) * saturate(1.0f - abs((_2665 * 2.0f) + -1.0f))));
                        } else {
                          _2701 = _2665;  // [sem: expr_sat]
                        }
                        _2706 = (((_2438 * _2365) * _2701) + _2340);
                      } else {
                        _2706 = _2340;
                      }
                    } else {
                      _2706 = _2340;
                    }
                  } else {
                    _2706 = _2340;
                  }
                  _2707 = (uint)((uint)(_2341)) + (uint)(1);
                  if ((uint)_2707 < (uint)_cloudDensityVolumeInfo.x) {
                    _2340 = _2706;
                    _2341 = _2707;
                    continue;
                  }
                  while(true) {
                    _2712 = saturate(_2706);  // [sem: _2706_sat]
                    break;
                  }
                  break;
                }
              } else {
                _2712 = 0.0f;  // [sem: _2706_sat]
              }
              _2714 = saturate(_2712 + _2330);  // [sem: expr_sat]
              _2730 = (((exp2((((_2142 * -0.0072134747f) * _2143) * _distanceScale) * (_cloudScatteringCoefficient / _distanceScale)) * (saturate(_2712 + _2329) - _2714)) + _2714) * _2143) + _2142;
              _2731 = _2147 + _2143;
              _2732 = _2148 + _2144;
              _2733 = _2149 + _2145;
              _2734 = _2150 + _2146;
              _2735 = _2143 * 1.3f;
              _2736 = _2144 * 1.3f;
              _2737 = _2145 * 1.3f;
              _2738 = _2146 * 1.3f;
              _2739 = (int)(_2151) + (int)(1);
              if (!(_2739 == 6)) {
                _2142 = _2730;
                _2143 = _2735;
                _2144 = _2736;
                _2145 = _2737;
                _2146 = _2738;
                _2147 = _2731;
                _2148 = _2732;
                _2149 = _2733;
                _2150 = _2734;
                _2151 = _2739;
                continue;
              }
              _2747 = ((_cloudDensityVolumeInfo.y & 2) != 0);
              // [sem: _3__36__0__0__g_climateTex2_sampleLod]
              _2767 = __3__36__0__0__g_climateTex2.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((((_404 / _climateTextureOnePixelMeter.x) + ((float)((int)((int)(_climateTextureSize.x) >> 1)))) / ((float)((int)(_climateTextureSize.x)))), (1.0f - (((_406 / _climateTextureOnePixelMeter.y) + ((float)((int)((int)(_climateTextureSize.y) >> 1)))) / ((float)((int)(_climateTextureSize.y)))))), 0.0f);
              _2769 = _404 + 50.0f;
              _2770 = _405 + 200.0f;
              _2771 = _2769 - _viewPos.x;
              _2772 = _406 - _viewPos.z;
              _2776 = sqrt((_2771 * _2771) + (_2772 * _2772));
              _2781 = _cloudAltitude - (max(((_2776 * _2776) + -400000.0f), 0.0f) * 1e-06f);
              _2782 = _earthRadius + _2770;
              _2784 = _2782 * _2782;
              _2790 = ((sqrt(((_2769 * _2769) + _1030) + _2784) - _earthRadius) - _2781) / _cloudThickness;
              if (!((_2790 < 0.0f) || (_2790 > 1.0f))) {
                _2812 = (((_cloudScrollMultiplier * 0.001f) * _cloudFlow) * _time.x) + _cloudSeed;
                _2813 = _2770 - _2781;
                _2829 = _2178 / _2181;
                _2830 = _2829 * _2181;
                _2832 = _2829 * _2812;
                _2844 = saturate(max((_2776 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                _2848 = (4.0f - (_2844 * 3.0f)) * (_cloudDetailScale * 0.001884f);
                _2852 = _2830 * 4.355f;
                _2869 = 1.0f - sqrt(saturate((1.0f - _2790) * 1.4285715f));
                _2891 = ((((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_2178 * _2769) - (_2830 * _cloudScroll.x)), ((_2813 * _2178) - _2832), ((_2178 * _406) - (_2830 * _cloudScroll.y))), 0.0f)).x)) * _cloudDetailRatio) * ((_2844 * 0.4f) + 0.1f)) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_2848 * _2769) - (_2852 * _cloudScroll.x)), ((_2848 * _2813) - (_2832 * 4.355f)), ((_2848 * _406) - (_2852 * _cloudScroll.y))), 0.0f)).x)) * ((saturate(_2790 * 4.0f) * 0.8f) + 0.2f);
                _2898 = (saturate(((saturate(saturate(((_2767.x + -1.5f) + (saturate((_cloudBaseDensity * 0.5f) + 0.175f) * 3.0f)) + ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_2181 * (_2769 - _cloudScroll.x)), ((_2813 * _2181) - _2812), (_2181 * (_406 - _cloudScroll.y))), 0.0f)).x) + -0.5f) * ((_cloudBaseContrast * 10.0f) + 1.0f))) - max((_2869 * 0.5f), ((_2869 * _2869) * _2869))) * saturate(_2790 * 10.0f)) - _2891) / (1.0f - _2891)) * _cloudAlpha);
              } else {
                _2898 = 0.0f;
              }
              _2900 = (_cloudFadeRange > 1e-05f);
              if (_2900) {
                _2910 = saturate(((_2776 * (1.0f - _cloudNear)) / max(1e-05f, _cloudFadeRange)) + _cloudNear);  // [sem: expr_sat]
              } else {
                _2910 = 1.0f;  // [sem: expr_sat]
              }
              if (!(_cloudDensityVolumeInfo.x == 0)) {
                _2918 = 0.0f;
                _2919 = 0;
                while(true) {
                  _3282 = _2918;
                  if (!((uint)(_2919 & 16) > (uint)15)) {
                    _2925 = __3__37__0__0__g_cloudDensityVolumes[_2919]._relativeWorldToLocal[0].x;
                    _2926 = __3__37__0__0__g_cloudDensityVolumes[_2919]._relativeWorldToLocal[1].x;
                    _2927 = __3__37__0__0__g_cloudDensityVolumes[_2919]._relativeWorldToLocal[2].x;
                    _2929 = __3__37__0__0__g_cloudDensityVolumes[_2919]._relativeWorldToLocal[0].y;
                    _2930 = __3__37__0__0__g_cloudDensityVolumes[_2919]._relativeWorldToLocal[1].y;
                    _2931 = __3__37__0__0__g_cloudDensityVolumes[_2919]._relativeWorldToLocal[2].y;
                    _2933 = __3__37__0__0__g_cloudDensityVolumes[_2919]._relativeWorldToLocal[0].z;
                    _2934 = __3__37__0__0__g_cloudDensityVolumes[_2919]._relativeWorldToLocal[1].z;
                    _2935 = __3__37__0__0__g_cloudDensityVolumes[_2919]._relativeWorldToLocal[2].z;
                    _2937 = __3__37__0__0__g_cloudDensityVolumes[_2919]._relativeWorldToLocal[0].w;
                    _2938 = __3__37__0__0__g_cloudDensityVolumes[_2919]._relativeWorldToLocal[1].w;
                    _2939 = __3__37__0__0__g_cloudDensityVolumes[_2919]._relativeWorldToLocal[2].w;
                    _2941 = __3__37__0__0__g_cloudDensityVolumes[_2919]._shapeParameter.x;
                    _2942 = __3__37__0__0__g_cloudDensityVolumes[_2919]._shapeParameter.z;
                    _2943 = __3__37__0__0__g_cloudDensityVolumes[_2919]._shapeParameter.w;
                    _2945 = __3__37__0__0__g_cloudDensityVolumes[_2919]._macroNoiseParameter.x;
                    _2946 = __3__37__0__0__g_cloudDensityVolumes[_2919]._macroNoiseParameter.y;
                    _2947 = __3__37__0__0__g_cloudDensityVolumes[_2919]._macroNoiseParameter.z;
                    _2948 = __3__37__0__0__g_cloudDensityVolumes[_2919]._macroNoiseParameter.w;
                    _2950 = __3__37__0__0__g_cloudDensityVolumes[_2919]._detailNoiseParameter.x;
                    _2951 = __3__37__0__0__g_cloudDensityVolumes[_2919]._detailNoiseParameter.y;
                    _2952 = __3__37__0__0__g_cloudDensityVolumes[_2919]._detailNoiseParameter.z;
                    _2953 = __3__37__0__0__g_cloudDensityVolumes[_2919]._detailNoiseParameter.w;
                    _2955 = __3__37__0__0__g_cloudDensityVolumes[_2919]._modeParameter.x;
                    _2956 = __3__37__0__0__g_cloudDensityVolumes[_2919]._modeParameter.y;
                    _2958 = __3__37__0__0__g_cloudDensityVolumes[_2919]._vortexParameter.x;
                    _2959 = __3__37__0__0__g_cloudDensityVolumes[_2919]._vortexParameter.y;
                    _2960 = __3__37__0__0__g_cloudDensityVolumes[_2919]._vortexParameter.z;
                    _2961 = __3__37__0__0__g_cloudDensityVolumes[_2919]._vortexParameter.w;
                    _2963 = __3__37__0__0__g_cloudDensityVolumes[_2919]._spiralParameter.x;
                    _2964 = __3__37__0__0__g_cloudDensityVolumes[_2919]._spiralParameter.y;
                    _2965 = __3__37__0__0__g_cloudDensityVolumes[_2919]._spiralParameter.z;
                    _2966 = __3__37__0__0__g_cloudDensityVolumes[_2919]._spiralParameter.w;
                    _2968 = __3__37__0__0__g_cloudDensityVolumes[_2919]._animationParameter.x;
                    _2969 = __3__37__0__0__g_cloudDensityVolumes[_2919]._animationParameter.y;
                    _2970 = __3__37__0__0__g_cloudDensityVolumes[_2919]._animationParameter.z;
                    _2971 = __3__37__0__0__g_cloudDensityVolumes[_2919]._animationParameter.w;
                    _2973 = __3__37__0__0__g_cloudDensityVolumes[_2919]._flowParameter.x;
                    _2974 = __3__37__0__0__g_cloudDensityVolumes[_2919]._flowParameter.y;
                    _2975 = __3__37__0__0__g_cloudDensityVolumes[_2919]._flowParameter.z;
                    _2977 = __3__37__0__0__g_cloudDensityVolumes[_2919]._tornadoParameter.x;
                    _2978 = __3__37__0__0__g_cloudDensityVolumes[_2919]._tornadoParameter.y;
                    _2979 = __3__37__0__0__g_cloudDensityVolumes[_2919]._tornadoParameter.z;
                    _2980 = __3__37__0__0__g_cloudDensityVolumes[_2919]._tornadoParameter.w;
                    _2984 = mad(_2933, _406, mad(_2929, _2770, (_2925 * _2769))) + _2937;
                    _2988 = mad(_2934, _406, mad(_2930, _2770, (_2926 * _2769))) + _2938;
                    _2992 = mad(_2935, _406, mad(_2931, _2770, (_2927 * _2769))) + _2939;
                    _2994 = abs(_2988);
                    _3000 = max((abs(_2984) + -0.5f), max((_2994 + -0.5f), (abs(_2992) + -0.5f)));
                    if (!(_3000 >= 0.0f)) {
                      _3003 = __3__37__0__0__g_cloudDensityVolumes[_2919]._shapeParameter.y;
                      _3006 = max((saturate(_3003) * 0.5f), 0.0001f);
                      _3009 = saturate((_3006 + _3000) / _3006);  // [sem: expr_sat]
                      _3014 = 1.0f - ((_3009 * _3009) * (3.0f - (_3009 * 2.0f)));
                      if (!(_3014 <= 0.0f)) {
                        _3023 = sqrt((_2992 * _2992) + (_2984 * _2984)) * 2.0f;
                        _3027 = saturate(1.0f - (_3023 / max(_2959, 0.0001f)));  // [sem: expr_sat]
                        _3028 = _time.x * _2971;
                        _3029 = (_2955 == 1);
                        _3030 = (_2955 == 2);
                        if (_3029) {
                          _3107 = exp2(log2(_3027) * max(_2966, 0.0001f));
                          _3109 = max(_2965, 0.0001f);
                          _3113 = _2988 / (((max(_2964, 0.0001f) - _3109) * _3107) + _3109);
                          _3120 = (((_3027 * _3027) * _2958) * ((_3023 * _2960) + _2988)) - (_3027 * _3028);
                          _3121 = sin(_3120);
                          _3122 = cos(_3120);
                          _3125 = (_3122 * _2984) - (_3121 * _2992);
                          _3128 = (_3122 * _2992) + (_3121 * _2984);
                          if (_3030) {
                            _3130 = 0.0f;
                            _3131 = 1.0f;
                            _3132 = _3107;
                            _3133 = _3027;
                            _3134 = _3125;
                            _3135 = _3113;
                            _3136 = _3128;
                            _3156 = _3131;
                            _3157 = _3132;
                            _3158 = _3133;
                            _3159 = _3134;
                            _3160 = _3135;
                            _3161 = _3136;
                            _3162 = max(_3130, ((_2994 * 2.0f) + -1.0f));
                          } else {
                            _3141 = _3107;
                            _3142 = _3125;
                            _3143 = _3113;
                            _3144 = _3128;
                            _3145 = _3142 * 2.0f;
                            _3146 = _3143 * 2.0f;
                            _3147 = _3144 * 2.0f;
                            _3156 = 1.0f;
                            _3157 = _3141;
                            _3158 = _3027;
                            _3159 = _3142;
                            _3160 = _3143;
                            _3161 = _3144;
                            _3162 = (sqrt(((_3146 * _3146) + (_3145 * _3145)) + (_3147 * _3147)) + -1.0f);
                          }
                        } else {
                          if (_3030) {
                            _3034 = saturate(_2988 + 0.5f);  // [sem: expr_sat]
                            _3040 = max(_2977, 0.0001f);
                            _3043 = ((max(_2978, 0.0001f) - _3040) * exp2(log2(_3034) * max(_2979, 0.0001f))) + _3040;
                            _3045 = atan(_2992 / _2984);
                            _3048 = (_2984 < 0.0f);
                            _3049 = (_2984 == 0.0f);
                            _3050 = (_2992 >= 0.0f);
                            _3051 = (_2992 < 0.0f);
                            _3061 = max(((float)((uint)((uint)(_2956)))), 1.0f);
                            _3062 = _3034 * _2960;
                            _3073 = _3043 * _2953;
                            _3075 = max((_3043 - _3073), 0.0f);
                            _3076 = _3023 - _3075;
                            _3077 = _3075 * (acos(min(max(cos(((((_3062 * -6.2831855f) - _3028) + select((_3049 && _3050), 1.5707964f, select((_3049 && _3051), -1.5707964f, select((_3048 && _3051), (_3045 + -3.1415927f), select((_3048 && _3050), (_3045 + 3.1415927f), _3045))))) * _3061) + _2963), -1.0f), 1.0f)) / _3061);
                            _3082 = _3023 - _3043;
                            _3091 = saturate(1.0f - (_3023 / _3043));  // [sem: expr_sat]
                            _3094 = ((_3091 + _3062) * _2958) - _3028;
                            _3095 = sin(_3094);
                            _3096 = cos(_3094);
                            _3130 = ((saturate(_2961) * (((-0.0f - _3082) - _3073) + sqrt((_3076 * _3076) + (_3077 * _3077)))) + _3082);
                            _3131 = _3043;
                            _3132 = 0.0f;
                            _3133 = _3091;
                            _3134 = ((_3096 * _2984) - (_3095 * _2992));
                            _3135 = _2988;
                            _3136 = ((_3096 * _2992) + (_3095 * _2984));
                            _3156 = _3131;
                            _3157 = _3132;
                            _3158 = _3133;
                            _3159 = _3134;
                            _3160 = _3135;
                            _3161 = _3136;
                            _3162 = max(_3130, ((_2994 * 2.0f) + -1.0f));
                          } else {
                            _3141 = 0.0f;
                            _3142 = _2984;
                            _3143 = _2988;
                            _3144 = _2992;
                            _3145 = _3142 * 2.0f;
                            _3146 = _3143 * 2.0f;
                            _3147 = _3144 * 2.0f;
                            _3156 = 1.0f;
                            _3157 = _3141;
                            _3158 = _3027;
                            _3159 = _3142;
                            _3160 = _3143;
                            _3161 = _3144;
                            _3162 = (sqrt(((_3146 * _3146) + (_3145 * _3145)) + (_3147 * _3147)) + -1.0f);
                          }
                        }
                        if (_2946 > 0.0f) {
                          _3165 = _time.x * _2969;
                          _3169 = max(_2945, 0.0001f);
                          _3187 = (_3162 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_3165 * _2973) + _2947) + (_3169 * _3159)), (((_3165 * _2974) + _2948) + (_3169 * _3160)), (((_3165 * _2975) + _2952) + (_3169 * _3161))), 0.0f)).x) + -0.5f) * _2946));
                        } else {
                          _3187 = _3162;
                        }
                        if (_3029 && (_2961 > 0.0f)) {
                          _3192 = atan(_2992 / _2984);
                          _3195 = (_2984 < 0.0f);
                          _3196 = (_2984 == 0.0f);
                          _3197 = (_2992 >= 0.0f);
                          _3198 = (_2992 < 0.0f);
                          _3220 = (_3187 - (((_2961 * 0.5f) * _3158) * cos(((((_3023 * _2960) - _3028) + select((_3196 && _3197), 1.5707964f, select((_3196 && _3198), -1.5707964f, select((_3195 && _3198), (_3192 + -3.1415927f), select((_3195 && _3197), (_3192 + 3.1415927f), _3192))))) * max(((float)((uint)((uint)(_2956)))), 1.0f)) + _2963)));
                        } else {
                          _3220 = _3187;
                        }
                        if (_3030 && (_2980 > 0.0f)) {
                          _3228 = max(_3220, ((_3156 * _2980) - _3023));
                        } else {
                          _3228 = _3220;
                        }
                        _3230 = max(_2943, 0.0001f);
                        _3236 = saturate((((_2942 - (_3157 * _2968)) + _3228) + _3230) / (_3230 * 2.0f));  // [sem: expr_sat]
                        _3241 = 1.0f - ((_3236 * _3236) * (3.0f - (_3236 * 2.0f)));
                        if (!((_3241 >= 1.0f) || ((_2747 || (_2951 <= 0.0f)) || (_3241 <= 0.0f)))) {
                          _3249 = _time.x * _2970;
                          _3253 = max(_2950, 0.0001f);
                          // [sem: expr_sat]
                          _3277 = saturate(_3241 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_3249 * _2973) + _2947) + (_3253 * _3159)), (((_3249 * _2974) + _2948) + (_3253 * _3160)), (((_3249 * _2975) + _2952) + (_3253 * _3161))), 0.0f)).x) * _2951) * saturate(1.0f - abs((_3241 * 2.0f) + -1.0f))));
                        } else {
                          _3277 = _3241;  // [sem: expr_sat]
                        }
                        _3282 = (((_3014 * _2941) * _3277) + _2918);
                      } else {
                        _3282 = _2918;
                      }
                    } else {
                      _3282 = _2918;
                    }
                  } else {
                    _3282 = _2918;
                  }
                  _3283 = (uint)((uint)(_2919)) + (uint)(1);
                  if ((uint)_3283 < (uint)_cloudDensityVolumeInfo.x) {
                    _2918 = _3282;
                    _2919 = _3283;
                    continue;
                  }
                  while(true) {
                    _3288 = saturate(_3282);  // [sem: _3282_sat]
                    break;
                  }
                  break;
                }
              } else {
                _3288 = 0.0f;  // [sem: _3282_sat]
              }
              _3291 = _406 + -50.0f;
              _3292 = _404 - _viewPos.x;
              _3293 = _3291 - _viewPos.z;
              _3297 = sqrt((_3292 * _3292) + (_3293 * _3293));
              _3302 = _cloudAltitude - (max(((_3297 * _3297) + -400000.0f), 0.0f) * 1e-06f);
              _3309 = ((sqrt(((_3291 * _3291) + _1028) + _2784) - _earthRadius) - _3302) / _cloudThickness;
              if (!((_3309 < 0.0f) || (_3309 > 1.0f))) {
                _3331 = (((_cloudScrollMultiplier * 0.001f) * _cloudFlow) * _time.x) + _cloudSeed;
                _3332 = _2770 - _3302;
                _3348 = _2178 / _2181;
                _3349 = _3348 * _2181;
                _3351 = _3348 * _3331;
                _3363 = saturate(max((_3297 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                _3367 = (4.0f - (_3363 * 3.0f)) * (_cloudDetailScale * 0.001884f);
                _3371 = _3349 * 4.355f;
                _3388 = 1.0f - sqrt(saturate((1.0f - _3309) * 1.4285715f));
                _3410 = ((((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_2178 * _404) - (_3349 * _cloudScroll.x)), ((_3332 * _2178) - _3351), ((_2178 * _3291) - (_3349 * _cloudScroll.y))), 0.0f)).x)) * _cloudDetailRatio) * ((_3363 * 0.4f) + 0.1f)) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_3367 * _404) - (_3371 * _cloudScroll.x)), ((_3367 * _3332) - (_3351 * 4.355f)), ((_3367 * _3291) - (_3371 * _cloudScroll.y))), 0.0f)).x)) * ((saturate(_3309 * 4.0f) * 0.8f) + 0.2f);
                _3417 = (saturate(((saturate(saturate(((_2767.x + -1.5f) + (saturate((_cloudBaseDensity * 0.5f) + 0.175f) * 3.0f)) + ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_2181 * (_404 - _cloudScroll.x)), ((_3332 * _2181) - _3331), (_2181 * (_3291 - _cloudScroll.y))), 0.0f)).x) + -0.5f) * ((_cloudBaseContrast * 10.0f) + 1.0f))) - max((_3388 * 0.5f), ((_3388 * _3388) * _3388))) * saturate(_3309 * 10.0f)) - _3410) / (1.0f - _3410)) * _cloudAlpha);
              } else {
                _3417 = 0.0f;
              }
              if (_2900) {
                _3427 = saturate(((_3297 * (1.0f - _cloudNear)) / max(1e-05f, _cloudFadeRange)) + _cloudNear);  // [sem: expr_sat]
              } else {
                _3427 = 1.0f;  // [sem: expr_sat]
              }
              if (!(_cloudDensityVolumeInfo.x == 0)) {
                _3436 = 0.0f;
                _3437 = 0;
                while(true) {
                  _3800 = _3436;
                  if (!((uint)(_3437 & 16) > (uint)15)) {
                    _3443 = __3__37__0__0__g_cloudDensityVolumes[_3437]._relativeWorldToLocal[0].x;
                    _3444 = __3__37__0__0__g_cloudDensityVolumes[_3437]._relativeWorldToLocal[1].x;
                    _3445 = __3__37__0__0__g_cloudDensityVolumes[_3437]._relativeWorldToLocal[2].x;
                    _3447 = __3__37__0__0__g_cloudDensityVolumes[_3437]._relativeWorldToLocal[0].y;
                    _3448 = __3__37__0__0__g_cloudDensityVolumes[_3437]._relativeWorldToLocal[1].y;
                    _3449 = __3__37__0__0__g_cloudDensityVolumes[_3437]._relativeWorldToLocal[2].y;
                    _3451 = __3__37__0__0__g_cloudDensityVolumes[_3437]._relativeWorldToLocal[0].z;
                    _3452 = __3__37__0__0__g_cloudDensityVolumes[_3437]._relativeWorldToLocal[1].z;
                    _3453 = __3__37__0__0__g_cloudDensityVolumes[_3437]._relativeWorldToLocal[2].z;
                    _3455 = __3__37__0__0__g_cloudDensityVolumes[_3437]._relativeWorldToLocal[0].w;
                    _3456 = __3__37__0__0__g_cloudDensityVolumes[_3437]._relativeWorldToLocal[1].w;
                    _3457 = __3__37__0__0__g_cloudDensityVolumes[_3437]._relativeWorldToLocal[2].w;
                    _3459 = __3__37__0__0__g_cloudDensityVolumes[_3437]._shapeParameter.x;
                    _3460 = __3__37__0__0__g_cloudDensityVolumes[_3437]._shapeParameter.z;
                    _3461 = __3__37__0__0__g_cloudDensityVolumes[_3437]._shapeParameter.w;
                    _3463 = __3__37__0__0__g_cloudDensityVolumes[_3437]._macroNoiseParameter.x;
                    _3464 = __3__37__0__0__g_cloudDensityVolumes[_3437]._macroNoiseParameter.y;
                    _3465 = __3__37__0__0__g_cloudDensityVolumes[_3437]._macroNoiseParameter.z;
                    _3466 = __3__37__0__0__g_cloudDensityVolumes[_3437]._macroNoiseParameter.w;
                    _3468 = __3__37__0__0__g_cloudDensityVolumes[_3437]._detailNoiseParameter.x;
                    _3469 = __3__37__0__0__g_cloudDensityVolumes[_3437]._detailNoiseParameter.y;
                    _3470 = __3__37__0__0__g_cloudDensityVolumes[_3437]._detailNoiseParameter.z;
                    _3471 = __3__37__0__0__g_cloudDensityVolumes[_3437]._detailNoiseParameter.w;
                    _3473 = __3__37__0__0__g_cloudDensityVolumes[_3437]._modeParameter.x;
                    _3474 = __3__37__0__0__g_cloudDensityVolumes[_3437]._modeParameter.y;
                    _3476 = __3__37__0__0__g_cloudDensityVolumes[_3437]._vortexParameter.x;
                    _3477 = __3__37__0__0__g_cloudDensityVolumes[_3437]._vortexParameter.y;
                    _3478 = __3__37__0__0__g_cloudDensityVolumes[_3437]._vortexParameter.z;
                    _3479 = __3__37__0__0__g_cloudDensityVolumes[_3437]._vortexParameter.w;
                    _3481 = __3__37__0__0__g_cloudDensityVolumes[_3437]._spiralParameter.x;
                    _3482 = __3__37__0__0__g_cloudDensityVolumes[_3437]._spiralParameter.y;
                    _3483 = __3__37__0__0__g_cloudDensityVolumes[_3437]._spiralParameter.z;
                    _3484 = __3__37__0__0__g_cloudDensityVolumes[_3437]._spiralParameter.w;
                    _3486 = __3__37__0__0__g_cloudDensityVolumes[_3437]._animationParameter.x;
                    _3487 = __3__37__0__0__g_cloudDensityVolumes[_3437]._animationParameter.y;
                    _3488 = __3__37__0__0__g_cloudDensityVolumes[_3437]._animationParameter.z;
                    _3489 = __3__37__0__0__g_cloudDensityVolumes[_3437]._animationParameter.w;
                    _3491 = __3__37__0__0__g_cloudDensityVolumes[_3437]._flowParameter.x;
                    _3492 = __3__37__0__0__g_cloudDensityVolumes[_3437]._flowParameter.y;
                    _3493 = __3__37__0__0__g_cloudDensityVolumes[_3437]._flowParameter.z;
                    _3495 = __3__37__0__0__g_cloudDensityVolumes[_3437]._tornadoParameter.x;
                    _3496 = __3__37__0__0__g_cloudDensityVolumes[_3437]._tornadoParameter.y;
                    _3497 = __3__37__0__0__g_cloudDensityVolumes[_3437]._tornadoParameter.z;
                    _3498 = __3__37__0__0__g_cloudDensityVolumes[_3437]._tornadoParameter.w;
                    _3502 = mad(_3451, _3291, mad(_3447, _2770, (_3443 * _404))) + _3455;
                    _3506 = mad(_3452, _3291, mad(_3448, _2770, (_3444 * _404))) + _3456;
                    _3510 = mad(_3453, _3291, mad(_3449, _2770, (_3445 * _404))) + _3457;
                    _3512 = abs(_3506);
                    _3518 = max((abs(_3502) + -0.5f), max((_3512 + -0.5f), (abs(_3510) + -0.5f)));
                    if (!(_3518 >= 0.0f)) {
                      _3521 = __3__37__0__0__g_cloudDensityVolumes[_3437]._shapeParameter.y;
                      _3524 = max((saturate(_3521) * 0.5f), 0.0001f);
                      _3527 = saturate((_3524 + _3518) / _3524);  // [sem: expr_sat]
                      _3532 = 1.0f - ((_3527 * _3527) * (3.0f - (_3527 * 2.0f)));
                      if (!(_3532 <= 0.0f)) {
                        _3541 = sqrt((_3510 * _3510) + (_3502 * _3502)) * 2.0f;
                        _3545 = saturate(1.0f - (_3541 / max(_3477, 0.0001f)));  // [sem: expr_sat]
                        _3546 = _time.x * _3489;
                        _3547 = (_3473 == 1);
                        _3548 = (_3473 == 2);
                        if (_3547) {
                          _3625 = exp2(log2(_3545) * max(_3484, 0.0001f));
                          _3627 = max(_3483, 0.0001f);
                          _3631 = _3506 / (((max(_3482, 0.0001f) - _3627) * _3625) + _3627);
                          _3638 = (((_3545 * _3545) * _3476) * ((_3541 * _3478) + _3506)) - (_3545 * _3546);
                          _3639 = sin(_3638);
                          _3640 = cos(_3638);
                          _3643 = (_3640 * _3502) - (_3639 * _3510);
                          _3646 = (_3640 * _3510) + (_3639 * _3502);
                          if (_3548) {
                            _3648 = 0.0f;
                            _3649 = 1.0f;
                            _3650 = _3625;
                            _3651 = _3545;
                            _3652 = _3643;
                            _3653 = _3631;
                            _3654 = _3646;
                            _3674 = _3649;
                            _3675 = _3650;
                            _3676 = _3651;
                            _3677 = _3652;
                            _3678 = _3653;
                            _3679 = _3654;
                            _3680 = max(_3648, ((_3512 * 2.0f) + -1.0f));
                          } else {
                            _3659 = _3625;
                            _3660 = _3643;
                            _3661 = _3631;
                            _3662 = _3646;
                            _3663 = _3660 * 2.0f;
                            _3664 = _3661 * 2.0f;
                            _3665 = _3662 * 2.0f;
                            _3674 = 1.0f;
                            _3675 = _3659;
                            _3676 = _3545;
                            _3677 = _3660;
                            _3678 = _3661;
                            _3679 = _3662;
                            _3680 = (sqrt(((_3664 * _3664) + (_3663 * _3663)) + (_3665 * _3665)) + -1.0f);
                          }
                        } else {
                          if (_3548) {
                            _3552 = saturate(_3506 + 0.5f);  // [sem: expr_sat]
                            _3558 = max(_3495, 0.0001f);
                            _3561 = ((max(_3496, 0.0001f) - _3558) * exp2(log2(_3552) * max(_3497, 0.0001f))) + _3558;
                            _3563 = atan(_3510 / _3502);
                            _3566 = (_3502 < 0.0f);
                            _3567 = (_3502 == 0.0f);
                            _3568 = (_3510 >= 0.0f);
                            _3569 = (_3510 < 0.0f);
                            _3579 = max(((float)((uint)((uint)(_3474)))), 1.0f);
                            _3580 = _3552 * _3478;
                            _3591 = _3561 * _3471;
                            _3593 = max((_3561 - _3591), 0.0f);
                            _3594 = _3541 - _3593;
                            _3595 = _3593 * (acos(min(max(cos(((((_3580 * -6.2831855f) - _3546) + select((_3567 && _3568), 1.5707964f, select((_3567 && _3569), -1.5707964f, select((_3566 && _3569), (_3563 + -3.1415927f), select((_3566 && _3568), (_3563 + 3.1415927f), _3563))))) * _3579) + _3481), -1.0f), 1.0f)) / _3579);
                            _3600 = _3541 - _3561;
                            _3609 = saturate(1.0f - (_3541 / _3561));  // [sem: expr_sat]
                            _3612 = ((_3609 + _3580) * _3476) - _3546;
                            _3613 = sin(_3612);
                            _3614 = cos(_3612);
                            _3648 = ((saturate(_3479) * (((-0.0f - _3600) - _3591) + sqrt((_3594 * _3594) + (_3595 * _3595)))) + _3600);
                            _3649 = _3561;
                            _3650 = 0.0f;
                            _3651 = _3609;
                            _3652 = ((_3614 * _3502) - (_3613 * _3510));
                            _3653 = _3506;
                            _3654 = ((_3614 * _3510) + (_3613 * _3502));
                            _3674 = _3649;
                            _3675 = _3650;
                            _3676 = _3651;
                            _3677 = _3652;
                            _3678 = _3653;
                            _3679 = _3654;
                            _3680 = max(_3648, ((_3512 * 2.0f) + -1.0f));
                          } else {
                            _3659 = 0.0f;
                            _3660 = _3502;
                            _3661 = _3506;
                            _3662 = _3510;
                            _3663 = _3660 * 2.0f;
                            _3664 = _3661 * 2.0f;
                            _3665 = _3662 * 2.0f;
                            _3674 = 1.0f;
                            _3675 = _3659;
                            _3676 = _3545;
                            _3677 = _3660;
                            _3678 = _3661;
                            _3679 = _3662;
                            _3680 = (sqrt(((_3664 * _3664) + (_3663 * _3663)) + (_3665 * _3665)) + -1.0f);
                          }
                        }
                        if (_3464 > 0.0f) {
                          _3683 = _time.x * _3487;
                          _3687 = max(_3463, 0.0001f);
                          _3705 = (_3680 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_3683 * _3491) + _3465) + (_3687 * _3677)), (((_3683 * _3492) + _3466) + (_3687 * _3678)), (((_3683 * _3493) + _3470) + (_3687 * _3679))), 0.0f)).x) + -0.5f) * _3464));
                        } else {
                          _3705 = _3680;
                        }
                        if (_3547 && (_3479 > 0.0f)) {
                          _3710 = atan(_3510 / _3502);
                          _3713 = (_3502 < 0.0f);
                          _3714 = (_3502 == 0.0f);
                          _3715 = (_3510 >= 0.0f);
                          _3716 = (_3510 < 0.0f);
                          _3738 = (_3705 - (((_3479 * 0.5f) * _3676) * cos(((((_3541 * _3478) - _3546) + select((_3714 && _3715), 1.5707964f, select((_3714 && _3716), -1.5707964f, select((_3713 && _3716), (_3710 + -3.1415927f), select((_3713 && _3715), (_3710 + 3.1415927f), _3710))))) * max(((float)((uint)((uint)(_3474)))), 1.0f)) + _3481)));
                        } else {
                          _3738 = _3705;
                        }
                        if (_3548 && (_3498 > 0.0f)) {
                          _3746 = max(_3738, ((_3674 * _3498) - _3541));
                        } else {
                          _3746 = _3738;
                        }
                        _3748 = max(_3461, 0.0001f);
                        _3754 = saturate((((_3460 - (_3675 * _3486)) + _3746) + _3748) / (_3748 * 2.0f));  // [sem: expr_sat]
                        _3759 = 1.0f - ((_3754 * _3754) * (3.0f - (_3754 * 2.0f)));
                        if (!((_3759 >= 1.0f) || ((_2747 || (_3469 <= 0.0f)) || (_3759 <= 0.0f)))) {
                          _3767 = _time.x * _3488;
                          _3771 = max(_3468, 0.0001f);
                          // [sem: expr_sat]
                          _3795 = saturate(_3759 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_3767 * _3491) + _3465) + (_3771 * _3677)), (((_3767 * _3492) + _3466) + (_3771 * _3678)), (((_3767 * _3493) + _3470) + (_3771 * _3679))), 0.0f)).x) * _3469) * saturate(1.0f - abs((_3759 * 2.0f) + -1.0f))));
                        } else {
                          _3795 = _3759;  // [sem: expr_sat]
                        }
                        _3800 = (((_3532 * _3459) * _3795) + _3436);
                      } else {
                        _3800 = _3436;
                      }
                    } else {
                      _3800 = _3436;
                    }
                  } else {
                    _3800 = _3436;
                  }
                  _3801 = (uint)((uint)(_3437)) + (uint)(1);
                  if ((uint)_3801 < (uint)_cloudDensityVolumeInfo.x) {
                    _3436 = _3800;
                    _3437 = _3801;
                    continue;
                  }
                  while(true) {
                    _3806 = saturate(_3800);  // [sem: _3800_sat]
                    break;
                  }
                  break;
                }
              } else {
                _3806 = 0.0f;  // [sem: _3800_sat]
              }
              _3813 = max(_1971, (_2730 * _distanceScale));
              _3814 = ((_distanceScale * 20.0f) * (saturate(_3806 + (_3427 * _3417)) + saturate(_3288 + (_2910 * _2898))));
              break;
            }
          } else {
            _3813 = _1971;
            _3814 = ((log2(max(_1967, 0.5f)) * 0.6931472f) / _1970);
          }
          _3815 = dot(float3(_1034, _1035, _1036), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z));
          _3819 = min(max(_1300, 16.0f), (_atmosphereThickness + -16.0f));
          _3827 = max(_3819, 0.0f);
          _3836 = (-0.0f - sqrt(((_earthRadius * 2.0f) + _3827) * _3827)) / (_earthRadius + _3827);
          if (_3815 > _3836) {
            _3859 = ((exp2(log2(saturate((_3815 - _3836) / (1.0f - _3836))) * 0.2f) * 0.4921875f) + 0.50390625f);
          } else {
            _3859 = ((exp2(log2(saturate((_3836 - _3815) / (_3836 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          }
          // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
          _3864 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_3819 + -16.0f) / (_atmosphereThickness + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _3859), 0.0f);
          _3867 = _1828 * saturate((1.0f - saturate(_397 / _224)) * 10.0f);
          _3872 = _400 * 0.5f;
          _3877 = ((_1310 + _370) * _3872) + _374;
          _3878 = ((_1311 + _369) * _3872) + _373;
          _3879 = ((_3867 + _368) * _3872) + _372;
          _3880 = ((_1896 + _367) * _3872) + _371;
          _3881 = _3880 + _3879;
          _3882 = _3864.x + _3877;
          _3889 = (float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 16) & 255)));
          _3892 = (float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 8) & 255)));
          _3894 = (float)((uint)((uint)(_rayleighScatteringColor & 255)));
          _3901 = _mieAerosolDensity * 2e-05f;
          _3902 = _3901 * (_mieAerosolAbsorption + 1.0f);
          _3903 = _3902 * (_3864.y + _3878);
          _3912 = _cloudScatteringCoefficient / _distanceScale;
          // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
          // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
          _3914 = (_3889 * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_1);
          _3915 = _3914 * _3882;
          _3916 = (_3912 * (_3813 + _3881)) + _3903;
          _3918 = (_3892 * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_2);
          _3919 = _3918 * _3882;
          _3921 = (_3894 * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_3);
          // RenoDX: <<< [Patch: SkySpectralOzone]
          _3922 = _3921 * _3882;
          _3927 = exp2((_3915 + _3916) * -1.442695f);
          _3928 = exp2((_3919 + _3916) * -1.442695f);
          _3929 = exp2((_3922 + _3916) * -1.442695f);
          // RenoDX: >>> [Patch: DawnDuskCloudReddening] [Version: 1.13.00]
          // Description: At cloud-dense ray-march steps during dawn/dusk, attenuates the green/blue
          //              transmittance channels (branchless *= below; red untouched) so sunrise and
          //              sunset clouds redden the way long-path Rayleigh-filtered sunlight should,
          //              vanilla computes extinction uniformly across cloud and clear air, so clouds
          //              never warm at the horizon. CloudReddeningFactor (sky_weather_common.hlsli)
          //              returns identity 1.0 unless ALL of the following hold (there is no dedicated
          //              cloud-reddening toggle): (1) CUSTOM_WEATHER_EDITING resolves to 1, defined
          //              in shared.h as runtime Ray Reconstruction detection (RR_ENABLED) AND the
          //              CustomWeatherEditing flag bit (UI "Dynamic Dawn/Dusk Hues", default On
          //              per the addon.cpp settings list, inert without RR); (2) the step's cloud
          //              optical depth argument is > 0; (3) _dawnDuskFactor > 0, requiring
          //              DAWN_DUSK_IMPROVEMENTS (UI "Dawn/Dusk Improvements", default On) and
          //              sun elevation inside the -0.17..0.26 rad window; (4) the rolled weather
          //              preset's cloudReddening column > 0 (strength comes from that column). The saturating
          //              curve plateaus at 0.65x G/B for thick clouds instead of going black. If any
          //              condition fails the factor is exactly 1.0 and the multiplies are bit-exact
          //              no-ops.
          // [CLOUD_REDDENING] boost G/B extinction at cloud-dense steps
          float _cloudRedFactor = CloudReddeningFactor((_3881 * (_3813 + _3912)), _dawnDuskFactor, false);
          _3927 *= 1.f;               // R unchanged
          _3928 *= _cloudRedFactor;   // G attenuated
          _3929 *= _cloudRedFactor;   // B attenuated
          // RenoDX: <<< [Patch: DawnDuskCloudReddening]
          _3942 = ((_3928 * 0.33951f) + (_3927 * 0.61312f)) + (_3929 * 0.04737f);
          _3943 = ((_3928 * 0.91636f) + (_3927 * 0.0702f)) + (_3929 * 0.01345f);
          _3944 = ((_3928 * 0.10958f) + (_3927 * 0.02062f)) + (_3929 * 0.8698f);
          _3945 = _3942 * _1295;
          _3946 = _3945 * _1311;
          _3947 = _3943 * _1295;
          _3948 = _3947 * _1311;
          _3949 = _3944 * _1295;
          _3950 = _3949 * _1311;
          _3951 = _3912 * _distanceScale;
          _3958 = exp2(log2(1.0f - exp2((_3951 * -14.42695f) * _3867)) * 1.25f);
          _3962 = 1.0f - exp2((_3951 * -288.539f) * _1896);
          _3964 = _1310 * 1.9607843e-07f;
          _3966 = ((_193 * 0.059683103f) * _1295) * _3964;
          _3974 = _miePhaseConst * _miePhaseConst;
          _3993 = ((_mieAerosolDensity * 1.5915493e-06f) * (((1.0f - _3974) * 3.0f) / ((_3974 + 2.0f) * 2.0f))) * (_193 / exp2(log2((_3974 + 1.0f) - (_miePhaseConst * _195)) * 1.5f));
          _4003 = _3958 * (((_203 * 64.0f) * _1295) * _3867);
          _4012 = (_221 * 2.0f) * _1896;
          _4015 = ((_4012 * _3945) * _3962) * _volumeFogScatterColor.x;
          _4018 = ((_4012 * _3947) * _3962) * _volumeFogScatterColor.y;
          _4021 = ((_4012 * _3949) * _3962) * _volumeFogScatterColor.z;
          _4051 = (_3912 * (_3814 + _3881)) + (_3902 * _3878);
          _4060 = exp2(((_3914 * _3877) + _4051) * -1.442695f);
          _4061 = exp2(((_3918 * _3877) + _4051) * -1.442695f);
          _4062 = exp2(((_3921 * _3877) + _4051) * -1.442695f);
          // RenoDX: >>> [Patch: DawnDuskCloudReddening] [Version: 1.13.00]
          // Description: Attenuates only the exact green and blue members of this native RGB transmittance triplet using the path-specific cloud optical depth; red is unchanged and the helper returns identity unless all feature gates are active.
          float _rndx_cloud_red_2_3873 = CloudReddeningFactor((_3881 * (_3814 + _3912)), _dawnDuskFactor, false);
          _4061 *= _rndx_cloud_red_2_3873;
          _4062 *= _rndx_cloud_red_2_3873;
          // RenoDX: <<< [Patch: DawnDuskCloudReddening]
          _4082 = _1311 * _3901;
          _4086 = _3912 * (_1896 + _3867);
          // RenoDX: >>> [Patch: SkySpectralRayleigh] [Version: 1.16.00]
          // Description: Selects which matrix converts Rayleigh in-scatter radiance into the working
          //              space. Beta stays native everywhere, so extinction and ozone are untouched;
          //              only the conversion changes. Each row carries two Rayleigh radiance terms,
          //              the view-path term against the cloud-attenuated transmittance triple
          //              (_3927/_3928/_3929) and the sun-path term against the sun transmittance
          //              triple (_4060/_4061/_4062), and both convert per wavelength through
          //              SKY_SPECTRAL_TO_WORKING when enabled. The cloud, volume-fog and Mie terms
          //              carry display-referred artist colour and keep the vanilla matrix, as does
          //              transmittance itself. Each Off arm is the complete native expression.
          _4094 = SKY_SCATTERING
            ? (((((_3993 * _3946) * _mieScatterColor.x) + SKY_RAY_INSCATTER(0, _3927, _3928, _3929, _3889, _3892, _3894, _3966)) + ((_4015 + (_4003 * _3942)) * _3912)) + (_1102 * SKY_RAY_INSCATTER(0, _4060, _4061, _4062, _3889, _3892, _3894, _3964) + _1102 * SKY_VAN_DOT(0, _4060, _4061, _4062) * (_4086 + (_mieScatterColor.x * _4082)))) * _400
            : (((((_3993 * _3946) * _mieScatterColor.x) + ((_3889 * _3966) * _3942)) + ((_4015 + (_4003 * _3942)) * _3912)) + (((((_3889 * _3964) + _4086) + (_mieScatterColor.x * _4082)) * _1102) * (((_4061 * 0.33951f) + (_4060 * 0.61312f)) + (_4062 * 0.04737f)))) * _400;
          _4102 = SKY_SCATTERING
            ? (((((_3993 * _3948) * _mieScatterColor.y) + SKY_RAY_INSCATTER(1, _3927, _3928, _3929, _3889, _3892, _3894, _3966)) + ((_4018 + (_4003 * _3943)) * _3912)) + (_1103 * SKY_RAY_INSCATTER(1, _4060, _4061, _4062, _3889, _3892, _3894, _3964) + _1103 * SKY_VAN_DOT(1, _4060, _4061, _4062) * (_4086 + (_mieScatterColor.y * _4082)))) * _400
            : (((((_3993 * _3948) * _mieScatterColor.y) + ((_3892 * _3966) * _3943)) + ((_4018 + (_4003 * _3943)) * _3912)) + (((((_3892 * _3964) + _4086) + (_mieScatterColor.y * _4082)) * _1103) * (((_4061 * 0.91636f) + (_4060 * 0.0702f)) + (_4062 * 0.01345f)))) * _400;
          _4110 = SKY_SCATTERING
            ? (((((_3993 * _3950) * _mieScatterColor.z) + SKY_RAY_INSCATTER(2, _3927, _3928, _3929, _3889, _3892, _3894, _3966)) + ((_4021 + (_4003 * _3944)) * _3912)) + (_1104 * SKY_RAY_INSCATTER(2, _4060, _4061, _4062, _3889, _3892, _3894, _3964) + _1104 * SKY_VAN_DOT(2, _4060, _4061, _4062) * (_4086 + (_mieScatterColor.z * _4082)))) * _400
            : (((((_3993 * _3950) * _mieScatterColor.z) + ((_3894 * _3966) * _3944)) + ((_4021 + (_4003 * _3944)) * _3912)) + ((((_4086 + (_3894 * _3964)) + (_mieScatterColor.z * _4082)) * _1104) * (((_4061 * 0.10958f) + (_4060 * 0.02062f)) + (_4062 * 0.8698f)))) * _400;
          // RenoDX: <<< [Patch: SkySpectralRayleigh]
          if (_3867 > 0.001f) {
            _4114 = _cloudPhaseConstFront * 0.5f;
            _4115 = _4114 * _4114;
            _4131 = (_3912 * ((_3813 * 0.2f) + _3881)) + _3903;
            _4138 = exp2((_3915 + _4131) * -1.442695f);
            _4139 = exp2((_3919 + _4131) * -1.442695f);
            _4140 = exp2((_3922 + _4131) * -1.442695f);
            // RenoDX: >>> [Patch: DawnDuskCloudReddening] [Version: 1.13.00]
            // Description: At cloud-dense ray-march steps during dawn/dusk, attenuates the green/blue
            //              transmittance channels (branchless *= below; red untouched) so sunrise and
            //              sunset clouds redden the way long-path Rayleigh-filtered sunlight should,
            //              vanilla computes extinction uniformly across cloud and clear air, so clouds
            //              never warm at the horizon. CloudReddeningFactor (sky_weather_common.hlsli)
            //              returns identity 1.0 unless ALL of the following hold (there is no dedicated
            //              cloud-reddening toggle): (1) CUSTOM_WEATHER_EDITING resolves to 1, defined
            //              in shared.h as runtime Ray Reconstruction detection (RR_ENABLED) AND the
            //              CustomWeatherEditing flag bit (UI "Dynamic Dawn/Dusk Hues", default On
            //              per the addon.cpp settings list, inert without RR); (2) the step's cloud
            //              optical depth argument is > 0; (3) _dawnDuskFactor > 0, requiring
            //              DAWN_DUSK_IMPROVEMENTS (UI "Dawn/Dusk Improvements", default On) and
            //              sun elevation inside the -0.17..0.26 rad window; (4) the rolled weather
            //              preset's cloudReddening column > 0 (strength comes from that column). The saturating
            //              curve plateaus at 0.65x G/B for thick clouds instead of going black. If any
            //              condition fails the factor is exactly 1.0 and the multiplies are bit-exact
            //              no-ops.
            // [CLOUD_REDDENING] boost G/B extinction at cloud-dense steps
            float _cloudRedFactor3 = CloudReddeningFactor((_3881 * ((_3813 * 0.20000000298023224f) + _3912)), _dawnDuskFactor, false);
            _4138 *= 1.f;                // R unchanged
            _4139 *= _cloudRedFactor3;   // G attenuated
            _4140 *= _cloudRedFactor3;   // B attenuated
            // RenoDX: <<< [Patch: DawnDuskCloudReddening]
            _4162 = (_3958 * _3912) * (((((_3867 * _1295) * 4.0743666f) * _400) * (((1.0f - _4115) * 3.0f) / ((_4115 + 2.0f) * 2.0f))) * (_193 / exp2(log2((1.0f - (_cloudPhaseConstFront * _183)) + _4115) * 1.5f)));
            _4170 = ((_4162 * (((_4139 * 0.33951f) + (_4138 * 0.61312f)) + (_4140 * 0.04737f))) + _4094);
            _4171 = ((_4162 * (((_4139 * 0.91636f) + (_4138 * 0.0702f)) + (_4140 * 0.01345f))) + _4102);
            _4172 = ((_4162 * (((_4139 * 0.10958f) + (_4138 * 0.02062f)) + (_4140 * 0.8698f))) + _4110);
          } else {
            _4170 = _4094;
            _4171 = _4102;
            _4172 = _4110;
          }
          _4173 = saturate(((float)((int)((int)(((float)((uint)((uint)(_999)))) * 0.33f)))) + _140) * _precomputedAmbient7.y;
          _4186 = _393;
          _4187 = select(_994, _996, 0);
          _4188 = _999;
          _4189 = (((((_precomputedAmbients[48].x) * _400) * (_4015 + (_3946 * _3901))) + _377) + (_4170 * _4173));
          _4190 = (((((_precomputedAmbients[48].y) * _400) * (_4018 + (_3948 * _3901))) + _376) + (_4171 * _4173));
          _4191 = (((((_precomputedAmbients[48].z) * _400) * (_4021 + (_3950 * _3901))) + _375) + (_4172 * _4173));
          _4192 = _3877;
          _4193 = _3878;
          _4194 = _3879;
          _4195 = _3880;
          _4196 = _1310;
          _4197 = _1311;
          _4198 = _3867;
          _4199 = _1896;
          _4200 = ((int)(uint)(_1011));
          _4201 = ((int)(uint)((int)(exp2((_3881 * -1.442695f) * _3912) < 0.001f)));
        }
        _4202 = (uint)((uint)(_4188)) + (uint)(1);
        if ((((uint)_4202 < (uint)300) && (_4200 != 0)) && (_4201 == 0)) {
          _366 = _4200;
          _367 = _4199;
          _368 = _4198;
          _369 = _4197;
          _370 = _4196;
          _371 = _4195;
          _372 = _4194;
          _373 = _4193;
          _374 = _4192;
          _375 = _4191;
          _376 = _4190;
          _377 = _4189;
          _378 = _4202;
          _379 = _4187;
          _380 = _4186;
          continue;
        }
        _4210 = select((_4201 != 0), 1e+06f, _4194);
        if (_141) {
          _4216 = _cloudCirrusAltitude + _earthRadius;
          _4220 = _163 - ((_160 - (_4216 * _4216)) * _164);
          if (!(_4220 < 0.0f)) {
            _4228 = ((sqrt(_4220) - _159) / (_157 * 2.0f));
          } else {
            _4228 = -1.0f;
          }
          _4232 = _163 - ((_160 - (_earthRadius * _earthRadius)) * _164);
          if (!(_4232 < 0.0f)) {
            _4240 = ((sqrt(_4232) - _159) / (_157 * 2.0f));
          } else {
            _4240 = -1.0f;
          }
          if ((_4228 >= 0.0f) && (_4240 <= 0.0f)) {
            _4246 = _cloudCirrusScale * 5e-05f;
            _4247 = _4228 * _125;
            _4249 = _4228 * _127;
            _4250 = _4247 + _viewPos.x;
            _4251 = (_4228 * _126) + _viewPos.y;
            _4252 = _4249 + _viewPos.z;
            _4260 = (_4250 * _4246) - (_cloudScroll.y * 0.0003f);
            _4261 = (_4252 * _4246) - (_cloudScroll.x * 0.0003f);
            // [sem: _3__36__0__0__g_texCirrus_SampleBias]
            _4265 = __3__36__0__0__g_texCirrus.SampleBias(__0__95__0__0__g_samplerAnisotropicWrap, float2(_4260, _4261), -1.0f, int2(0, 0));
            _47[0] = _4265.x;
            _47[1] = _4265.y;
            _47[2] = _4265.z;
            _47[3] = _4265.w;
            _4277 = max(0.01f, ((3.0f - _cloudCirrusDensity) * 20000.0f));
            _4281 = sqrt((_4247 * _4247) + (_4249 * _4249));
            if (!(_4281 > _4277)) {
              _4289 = (1.0f - cos((1.5707964f / _4277) * _4281));
            } else {
              _4289 = 1.0f;
            }
            _4290 = _4289 * _cloudCirrusDensity;
            _47[0] = ((_4265.x * _cloudCirrusWeightR) * _4290);
            _47[1] = ((_4290 * _4265.y) * _cloudCirrusWeightG);
            _47[2] = ((_4290 * _4265.z) * _cloudCirrusWeightB);
            _4319 = ((((sin(mad(_4261, -0.6f, (_4260 * 0.8f)) * 3.03f) * 0.25f) * sin(mad(_4261, 0.8f, (_4260 * 0.6f)) * 3.03f)) + ((sin(_4260 * 1.5f) * 0.5f) * sin(_4261 * 1.5f))) * 1.6000001f) + 1.5f;
            _4322 = (int)(min(max(_4319, 0.0f), 2.0f));
            _4331 = _47[min((uint)(_4322), 3u)];
            _4334 = (((_47[min((uint)(((int)((int)(_4322) + (int)(1)) % (int)(3))), 3u)]) - _4331) * saturate(_4319 - ((float)((int)(_4322))))) + _4331;
            _4335 = _4251 + _earthRadius;
            _4336 = _4250 * _4250;
            _4338 = _4252 * _4252;
            _4339 = _4338 + _4336;
            _4341 = sqrt(_4339 + (_4335 * _4335));
            _4342 = _4250 / _4341;
            _4343 = _4335 / _4341;
            _4344 = _4252 / _4341;
            _4345 = _4341 - _earthRadius;
            if (_4345 > 0.0f) {
              _4348 = dot(float3(_4342, _4343, _4344), float3(_125, _126, _127));
              _4358 = min(max(_4345, 16.0f), (_atmosphereThickness + -16.0f));
              _4366 = max(_4358, 0.0f);
              _4373 = (-0.0f - sqrt((_4366 + (_earthRadius * 2.0f)) * _4366)) / (_4366 + _earthRadius);
              if (_4348 > _4373) {
                _4396 = ((exp2(log2(saturate((_4348 - _4373) / (1.0f - _4373))) * 0.2f) * 0.4921875f) + 0.50390625f);
              } else {
                _4396 = ((exp2(log2(saturate((_4373 - _4348) / (_4373 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
              }
              // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod]
              _4406 = __3__36__0__0__g_texPrecomputedLUTMultiGatherAccum.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(((exp2(log2(saturate((_4358 + -16.0f) / (_atmosphereThickness + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _4396, ((1.0f - exp2(-1.1541561f - (dot(float3(_4342, _4343, _4344), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z)) * 4.039546f))) * 1.0280913f)), 0.0f);
              _4411 = _4406.x;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
              _4412 = _4406.y;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
              _4413 = _4406.z;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            } else {
              _4411 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
              _4412 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
              _4413 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            }
            _4418 = max(_4345, 0.01f);
            _4419 = -0.0f - _4418;
            _4428 = exp2((_4419 / _rayleighScaledHeight) * 1.442695f);
            _4429 = exp2((_4419 / _mieScaledHeight) * 1.442695f);
            _4433 = _4250 - _viewPos.x;
            _4434 = _4252 - _viewPos.z;
            _4437 = (_4433 * _4433) + (_4434 * _4434);
            _4438 = sqrt(_4437);
            _4444 = max(((_4438 * _4438) + -400000.0f), 0.0f) * 1e-06f;
            _4445 = _cloudAltitude - _4444;
            _4448 = _cloudDetailScale * 0.004f;
            _4451 = _cloudBaseScale * 0.0004f;
            _4454 = _4251 + _earthRadius;
            _4461 = (((-0.0f - _earthRadius) - _4445) + sqrt(_4339 + (_4454 * _4454))) / _cloudThickness;
            if (!((_4461 < 0.0f) || (_4461 > 1.0f))) {
              _4484 = (((_cloudFlow * 0.001f) * _cloudScrollMultiplier) * _time.x) + _cloudSeed;
              _4485 = _4251 - _4445;
              _4499 = _4448 / _4451;
              _4500 = _4499 * _4451;
              _4502 = _4499 * _4484;
              _4518 = (4.0f - (saturate(max((_4438 + -2500.0f), 0.0f) * 0.05f) * 3.0f)) * (_cloudDetailScale * 0.001884f);
              _4522 = _4500 * 4.355f;
              _4539 = 1.0f - sqrt(saturate((1.0f - _4461) * 1.4285715f));
              _4557 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_4448 * _4250) - (_4500 * _cloudScroll.x)), ((_4485 * _4448) - _4502), ((_4448 * _4252) - (_4500 * _cloudScroll.y))), 0.0f)).x)) * _cloudDetailRatio) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_4518 * _4250) - (_4522 * _cloudScroll.x)), ((_4518 * _4485) - (_4502 * 4.355f)), ((_4518 * _4252) - (_4522 * _cloudScroll.y))), 0.0f)).x)) * ((saturate(_4461 * 4.0f) * 0.8f) + 0.2f);
              _4564 = (saturate(((saturate(saturate(((saturate((_cloudBaseDensity * 0.5f) + 0.175f) * 3.0f) + -1.5f) + ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_4451 * (_4250 - _cloudScroll.x)), ((_4451 * _4485) - _4484), (_4451 * (_4252 - _cloudScroll.y))), 0.0f)).x) + -0.5f) * ((_cloudBaseContrast * 10.0f) + 1.0f))) - max((_4539 * 0.5f), ((_4539 * _4539) * _4539))) * saturate(_4461 * 10.0f)) - _4557) / (1.0f - _4557)) * _cloudAlpha);
            } else {
              _4564 = 0.0f;
            }
            if (_cloudFadeRange > 1e-05f) {
              _4576 = saturate((((1.0f - _cloudNear) * _4438) / max(1e-05f, _cloudFadeRange)) + _cloudNear);  // [sem: expr_sat]
            } else {
              _4576 = 1.0f;  // [sem: expr_sat]
            }
            if (!((_355 == 0) || (_cloudDensityVolumeInfo.x == 0))) {
              _4587 = 0.0f;
              _4588 = 0;
              while(true) {
                _4952 = _4587;
                if (!((((int)((uint)(1) << (_4588 & 31))) & _355) == 0)) {
                  _4596 = __3__37__0__0__g_cloudDensityVolumes[_4588]._relativeWorldToLocal[0].x;
                  _4597 = __3__37__0__0__g_cloudDensityVolumes[_4588]._relativeWorldToLocal[1].x;
                  _4598 = __3__37__0__0__g_cloudDensityVolumes[_4588]._relativeWorldToLocal[2].x;
                  _4600 = __3__37__0__0__g_cloudDensityVolumes[_4588]._relativeWorldToLocal[0].y;
                  _4601 = __3__37__0__0__g_cloudDensityVolumes[_4588]._relativeWorldToLocal[1].y;
                  _4602 = __3__37__0__0__g_cloudDensityVolumes[_4588]._relativeWorldToLocal[2].y;
                  _4604 = __3__37__0__0__g_cloudDensityVolumes[_4588]._relativeWorldToLocal[0].z;
                  _4605 = __3__37__0__0__g_cloudDensityVolumes[_4588]._relativeWorldToLocal[1].z;
                  _4606 = __3__37__0__0__g_cloudDensityVolumes[_4588]._relativeWorldToLocal[2].z;
                  _4608 = __3__37__0__0__g_cloudDensityVolumes[_4588]._relativeWorldToLocal[0].w;
                  _4609 = __3__37__0__0__g_cloudDensityVolumes[_4588]._relativeWorldToLocal[1].w;
                  _4610 = __3__37__0__0__g_cloudDensityVolumes[_4588]._relativeWorldToLocal[2].w;
                  _4612 = __3__37__0__0__g_cloudDensityVolumes[_4588]._shapeParameter.x;
                  _4613 = __3__37__0__0__g_cloudDensityVolumes[_4588]._shapeParameter.z;
                  _4614 = __3__37__0__0__g_cloudDensityVolumes[_4588]._shapeParameter.w;
                  _4616 = __3__37__0__0__g_cloudDensityVolumes[_4588]._macroNoiseParameter.x;
                  _4617 = __3__37__0__0__g_cloudDensityVolumes[_4588]._macroNoiseParameter.y;
                  _4618 = __3__37__0__0__g_cloudDensityVolumes[_4588]._macroNoiseParameter.z;
                  _4619 = __3__37__0__0__g_cloudDensityVolumes[_4588]._macroNoiseParameter.w;
                  _4621 = __3__37__0__0__g_cloudDensityVolumes[_4588]._detailNoiseParameter.x;
                  _4622 = __3__37__0__0__g_cloudDensityVolumes[_4588]._detailNoiseParameter.y;
                  _4623 = __3__37__0__0__g_cloudDensityVolumes[_4588]._detailNoiseParameter.z;
                  _4624 = __3__37__0__0__g_cloudDensityVolumes[_4588]._detailNoiseParameter.w;
                  _4626 = __3__37__0__0__g_cloudDensityVolumes[_4588]._modeParameter.x;
                  _4627 = __3__37__0__0__g_cloudDensityVolumes[_4588]._modeParameter.y;
                  _4629 = __3__37__0__0__g_cloudDensityVolumes[_4588]._vortexParameter.x;
                  _4630 = __3__37__0__0__g_cloudDensityVolumes[_4588]._vortexParameter.y;
                  _4631 = __3__37__0__0__g_cloudDensityVolumes[_4588]._vortexParameter.z;
                  _4632 = __3__37__0__0__g_cloudDensityVolumes[_4588]._vortexParameter.w;
                  _4634 = __3__37__0__0__g_cloudDensityVolumes[_4588]._spiralParameter.x;
                  _4635 = __3__37__0__0__g_cloudDensityVolumes[_4588]._spiralParameter.y;
                  _4636 = __3__37__0__0__g_cloudDensityVolumes[_4588]._spiralParameter.z;
                  _4637 = __3__37__0__0__g_cloudDensityVolumes[_4588]._spiralParameter.w;
                  _4639 = __3__37__0__0__g_cloudDensityVolumes[_4588]._animationParameter.x;
                  _4640 = __3__37__0__0__g_cloudDensityVolumes[_4588]._animationParameter.y;
                  _4641 = __3__37__0__0__g_cloudDensityVolumes[_4588]._animationParameter.z;
                  _4642 = __3__37__0__0__g_cloudDensityVolumes[_4588]._animationParameter.w;
                  _4644 = __3__37__0__0__g_cloudDensityVolumes[_4588]._flowParameter.x;
                  _4645 = __3__37__0__0__g_cloudDensityVolumes[_4588]._flowParameter.y;
                  _4646 = __3__37__0__0__g_cloudDensityVolumes[_4588]._flowParameter.z;
                  _4648 = __3__37__0__0__g_cloudDensityVolumes[_4588]._tornadoParameter.x;
                  _4649 = __3__37__0__0__g_cloudDensityVolumes[_4588]._tornadoParameter.y;
                  _4650 = __3__37__0__0__g_cloudDensityVolumes[_4588]._tornadoParameter.z;
                  _4651 = __3__37__0__0__g_cloudDensityVolumes[_4588]._tornadoParameter.w;
                  _4655 = mad(_4604, _4252, mad(_4600, _4251, (_4596 * _4250))) + _4608;
                  _4659 = mad(_4605, _4252, mad(_4601, _4251, (_4597 * _4250))) + _4609;
                  _4663 = mad(_4606, _4252, mad(_4602, _4251, (_4598 * _4250))) + _4610;
                  _4665 = abs(_4659);
                  _4671 = max((abs(_4655) + -0.5f), max((_4665 + -0.5f), (abs(_4663) + -0.5f)));
                  if (!(_4671 >= 0.0f)) {
                    _4674 = __3__37__0__0__g_cloudDensityVolumes[_4588]._shapeParameter.y;
                    _4677 = max((saturate(_4674) * 0.5f), 0.0001f);
                    _4680 = saturate((_4677 + _4671) / _4677);  // [sem: expr_sat]
                    _4685 = 1.0f - ((_4680 * _4680) * (3.0f - (_4680 * 2.0f)));
                    if (!(_4685 <= 0.0f)) {
                      _4694 = sqrt((_4663 * _4663) + (_4655 * _4655)) * 2.0f;
                      _4698 = saturate(1.0f - (_4694 / max(_4630, 0.0001f)));  // [sem: expr_sat]
                      _4699 = _time.x * _4642;
                      _4700 = (_4626 == 1);
                      _4701 = (_4626 == 2);
                      if (_4700) {
                        _4778 = exp2(log2(_4698) * max(_4637, 0.0001f));
                        _4780 = max(_4636, 0.0001f);
                        _4784 = _4659 / (((max(_4635, 0.0001f) - _4780) * _4778) + _4780);
                        _4791 = (((_4698 * _4698) * _4629) * ((_4694 * _4631) + _4659)) - (_4698 * _4699);
                        _4792 = sin(_4791);
                        _4793 = cos(_4791);
                        _4796 = (_4793 * _4655) - (_4792 * _4663);
                        _4799 = (_4793 * _4663) + (_4792 * _4655);
                        if (_4701) {
                          _4801 = 0.0f;
                          _4802 = 1.0f;
                          _4803 = _4778;
                          _4804 = _4698;
                          _4805 = _4796;
                          _4806 = _4784;
                          _4807 = _4799;
                          _4827 = _4802;
                          _4828 = _4803;
                          _4829 = _4804;
                          _4830 = _4805;
                          _4831 = _4806;
                          _4832 = _4807;
                          _4833 = max(_4801, ((_4665 * 2.0f) + -1.0f));
                        } else {
                          _4812 = _4778;
                          _4813 = _4796;
                          _4814 = _4784;
                          _4815 = _4799;
                          _4816 = _4813 * 2.0f;
                          _4817 = _4814 * 2.0f;
                          _4818 = _4815 * 2.0f;
                          _4827 = 1.0f;
                          _4828 = _4812;
                          _4829 = _4698;
                          _4830 = _4813;
                          _4831 = _4814;
                          _4832 = _4815;
                          _4833 = (sqrt(((_4817 * _4817) + (_4816 * _4816)) + (_4818 * _4818)) + -1.0f);
                        }
                      } else {
                        if (_4701) {
                          _4705 = saturate(_4659 + 0.5f);  // [sem: expr_sat]
                          _4711 = max(_4648, 0.0001f);
                          _4714 = ((max(_4649, 0.0001f) - _4711) * exp2(log2(_4705) * max(_4650, 0.0001f))) + _4711;
                          _4716 = atan(_4663 / _4655);
                          _4719 = (_4655 < 0.0f);
                          _4720 = (_4655 == 0.0f);
                          _4721 = (_4663 >= 0.0f);
                          _4722 = (_4663 < 0.0f);
                          _4732 = max(((float)((uint)((uint)(_4627)))), 1.0f);
                          _4733 = _4705 * _4631;
                          _4744 = _4714 * _4624;
                          _4746 = max((_4714 - _4744), 0.0f);
                          _4747 = _4694 - _4746;
                          _4748 = _4746 * (acos(min(max(cos(((((_4733 * -6.2831855f) - _4699) + select((_4720 && _4721), 1.5707964f, select((_4720 && _4722), -1.5707964f, select((_4719 && _4722), (_4716 + -3.1415927f), select((_4719 && _4721), (_4716 + 3.1415927f), _4716))))) * _4732) + _4634), -1.0f), 1.0f)) / _4732);
                          _4753 = _4694 - _4714;
                          _4762 = saturate(1.0f - (_4694 / _4714));  // [sem: expr_sat]
                          _4765 = ((_4762 + _4733) * _4629) - _4699;
                          _4766 = sin(_4765);
                          _4767 = cos(_4765);
                          _4801 = ((saturate(_4632) * (((-0.0f - _4753) - _4744) + sqrt((_4747 * _4747) + (_4748 * _4748)))) + _4753);
                          _4802 = _4714;
                          _4803 = 0.0f;
                          _4804 = _4762;
                          _4805 = ((_4767 * _4655) - (_4766 * _4663));
                          _4806 = _4659;
                          _4807 = ((_4767 * _4663) + (_4766 * _4655));
                          _4827 = _4802;
                          _4828 = _4803;
                          _4829 = _4804;
                          _4830 = _4805;
                          _4831 = _4806;
                          _4832 = _4807;
                          _4833 = max(_4801, ((_4665 * 2.0f) + -1.0f));
                        } else {
                          _4812 = 0.0f;
                          _4813 = _4655;
                          _4814 = _4659;
                          _4815 = _4663;
                          _4816 = _4813 * 2.0f;
                          _4817 = _4814 * 2.0f;
                          _4818 = _4815 * 2.0f;
                          _4827 = 1.0f;
                          _4828 = _4812;
                          _4829 = _4698;
                          _4830 = _4813;
                          _4831 = _4814;
                          _4832 = _4815;
                          _4833 = (sqrt(((_4817 * _4817) + (_4816 * _4816)) + (_4818 * _4818)) + -1.0f);
                        }
                      }
                      if (_4617 > 0.0f) {
                        _4836 = _time.x * _4640;
                        _4840 = max(_4616, 0.0001f);
                        _4858 = (_4833 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_4836 * _4644) + _4618) + (_4840 * _4830)), (((_4836 * _4645) + _4619) + (_4840 * _4831)), (((_4836 * _4646) + _4623) + (_4840 * _4832))), 0.0f)).x) + -0.5f) * _4617));
                      } else {
                        _4858 = _4833;
                      }
                      if (_4700 && (_4632 > 0.0f)) {
                        _4863 = atan(_4663 / _4655);
                        _4866 = (_4655 < 0.0f);
                        _4867 = (_4655 == 0.0f);
                        _4868 = (_4663 >= 0.0f);
                        _4869 = (_4663 < 0.0f);
                        _4891 = (_4858 - (((_4632 * 0.5f) * _4829) * cos(((((_4694 * _4631) - _4699) + select((_4867 && _4868), 1.5707964f, select((_4867 && _4869), -1.5707964f, select((_4866 && _4869), (_4863 + -3.1415927f), select((_4866 && _4868), (_4863 + 3.1415927f), _4863))))) * max(((float)((uint)((uint)(_4627)))), 1.0f)) + _4634)));
                      } else {
                        _4891 = _4858;
                      }
                      if (_4701 && (_4651 > 0.0f)) {
                        _4899 = max(_4891, ((_4827 * _4651) - _4694));
                      } else {
                        _4899 = _4891;
                      }
                      _4901 = max(_4614, 0.0001f);
                      _4907 = saturate((((_4613 - (_4828 * _4639)) + _4899) + _4901) / (_4901 * 2.0f));  // [sem: expr_sat]
                      _4912 = 1.0f - ((_4907 * _4907) * (3.0f - (_4907 * 2.0f)));
                      if (!((_4912 >= 1.0f) || ((_4622 <= 0.0f) || (_4912 <= 0.0f)))) {
                        _4919 = _time.x * _4641;
                        _4923 = max(_4621, 0.0001f);
                        // [sem: expr_sat]
                        _4947 = saturate(_4912 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_4919 * _4644) + _4618) + (_4923 * _4830)), (((_4919 * _4645) + _4619) + (_4923 * _4831)), (((_4919 * _4646) + _4623) + (_4923 * _4832))), 0.0f)).x) * _4622) * saturate(1.0f - abs((_4912 * 2.0f) + -1.0f))));
                      } else {
                        _4947 = _4912;  // [sem: expr_sat]
                      }
                      _4952 = (((_4685 * _4612) * _4947) + _4587);
                    } else {
                      _4952 = _4587;
                    }
                  } else {
                    _4952 = _4587;
                  }
                } else {
                  _4952 = _4587;
                }
                _4953 = (uint)((uint)(_4588)) + (uint)(1);
                if ((uint)_4953 < (uint)_cloudDensityVolumeInfo.x) {
                  _4587 = _4952;
                  _4588 = _4953;
                  continue;
                }
                while(true) {
                  _4958 = saturate(_4952);  // [sem: _4952_sat]
                  break;
                }
                break;
              }
            } else {
              _4958 = 0.0f;  // [sem: _4952_sat]
            }
            _4962 = _4251 - _viewPos.y;
            _4965 = sqrt(_4437 + (_4962 * _4962));
            _4971 = max(1e-06f, (_heightFogScale * 0.0025f));
            _4972 = _4971 * _cloudScroll.x;
            _4973 = _4971 * _cloudScroll.y;
            _4974 = _4971 * _4250;
            _4975 = _4971 * _4251;
            _4976 = _4971 * _4252;
            // [sem: _3__36__0__0__g_texCloudDetail_sampleLod]
            _4997 = __3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_4974 * 6.393882f) - (_4972 * 1.871f)), (_4975 * 6.393882f), ((_4976 * 6.393882f) - (_4973 * 1.871f))), 0.0f);
            _5015 = ((((saturate(_4965 * 0.0078125f) * 2.0f) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_4974 * 0.5127f) - _4972), (_4975 * 0.5127f), ((_4976 * 0.5127f) - _4973)), 0.0f)).x))) * exp2((_heightFogFalloff * -0.14426951f) * max(0.001f, (_4418 - _heightFogBaseline)))) * (((0.5f - _4997.x) * saturate((_4965 + -300.0f) * 0.0025f)) + _4997.x)) * _heightFogDensity;
            _5016 = _4251 - _cloudAltitude;
            _5018 = (_5016 + _4444) / _cloudThickness;
            if (!(_sunDirection.y > 0.0f)) {
              if (!(_sunDirection.y > _moonDirection.y)) {
                _5028 = _moonDirection.x;
                _5029 = _moonDirection.y;
                _5030 = _moonDirection.z;
              } else {
                _5028 = _sunDirection.x;
                _5029 = _sunDirection.y;
                _5030 = _sunDirection.z;
              }
            } else {
              _5028 = _sunDirection.x;
              _5029 = _sunDirection.y;
              _5030 = _sunDirection.z;
            }
            _5031 = (_5029 > 0.0f);
            _5040 = ((0.5f - (((float)((int)((int)((int)(uint)(_5031)) - (int)((int)(uint)((int)(_5029 < 0.0f)))))) * 0.5f)) * _cloudThickness) + _4445;
            if (_4251 < _4445) {
              _5043 = dot(float3(0.0f, 1.0f, 0.0f), float3(_5028, _5029, _5030));
              _5049 = select((abs(_5043) < 1e-08f), 1e+08f, ((_5040 - dot(float3(0.0f, 1.0f, 0.0f), float3(_4250, _4251, _4252))) / _5043));
              _5055 = ((_5049 * _5028) + _4250);
              _5056 = _5040;
              _5057 = ((_5049 * _5030) + _4252);
            } else {
              _5055 = _4250;
              _5056 = _4251;
              _5057 = _4252;
            }
            _5072 = _cloudScatteringCoefficient / _distanceScale;
            _5077 = abs(_5029);
            _5079 = saturate(_5077 * 4.0f);  // [sem: expr_sat]
            _5081 = (_5079 * _5079) * exp2(((_distanceScale * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3((((_5055 - _viewPos.x) * 5e-05f) + 0.5f), ((_5056 - _cloudAltitude) / _cloudThickness), (((_5057 - _viewPos.z) * 5e-05f) + 0.5f)), 0.0f)).x)) * _5072);
            _5087 = ((1.0f - _5081) * saturate((_5016 - _cloudThickness) * 0.1f)) + _5081;
            _5090 = -0.0f - _5072;
            _5091 = (log2(_5087) * 0.6931472f) / _5090;
            if ((saturate(_4958 + (_4576 * _4564)) > 0.001f) && ((_4958 > 0.001f) || ((_5018 >= 0.0f) && (_5018 <= 1.0f)))) {
              _5105 = (_4251 - _4445) / _cloudThickness;
              if (((_5105 >= 0.0f) && (_5105 <= 1.0f)) && (_5077 > 0.001f)) {
                _5122 = min(300.0f, (((_4445 - _4251) + select(_5031, _cloudThickness, 0.0f)) / _5029));
              } else {
                _5122 = 300.0f;
              }
              if ((_cloudDensityVolumeInfo.y & 1) == 0) {
                _5247 = 0.0f;
                _5248 = 3.4028235e+38f;
                _5249 = ((int)((uint)((uint)(1) << (_cloudDensityVolumeInfo.x & 31)) + (uint)(-1)));
              } else {
                if (!(_cloudDensityVolumeInfo.x == 0)) {
                  _5134 = 0;
                  _5135 = 3.4028235e+38f;
                  _5136 = 0.0f;
                  _5137 = 0;
                  while(true) {
                    _5140 = __3__37__0__0__g_cloudDensityVolumes[_5134]._relativeWorldToLocal[0].x;
                    _5141 = __3__37__0__0__g_cloudDensityVolumes[_5134]._relativeWorldToLocal[1].x;
                    _5142 = __3__37__0__0__g_cloudDensityVolumes[_5134]._relativeWorldToLocal[2].x;
                    _5144 = __3__37__0__0__g_cloudDensityVolumes[_5134]._relativeWorldToLocal[0].y;
                    _5145 = __3__37__0__0__g_cloudDensityVolumes[_5134]._relativeWorldToLocal[1].y;
                    _5146 = __3__37__0__0__g_cloudDensityVolumes[_5134]._relativeWorldToLocal[2].y;
                    _5148 = __3__37__0__0__g_cloudDensityVolumes[_5134]._relativeWorldToLocal[0].z;
                    _5149 = __3__37__0__0__g_cloudDensityVolumes[_5134]._relativeWorldToLocal[1].z;
                    _5150 = __3__37__0__0__g_cloudDensityVolumes[_5134]._relativeWorldToLocal[2].z;
                    _5152 = __3__37__0__0__g_cloudDensityVolumes[_5134]._relativeWorldToLocal[0].w;
                    _5153 = __3__37__0__0__g_cloudDensityVolumes[_5134]._relativeWorldToLocal[1].w;
                    _5154 = __3__37__0__0__g_cloudDensityVolumes[_5134]._relativeWorldToLocal[2].w;
                    _5158 = mad(_5148, _4252, mad(_5144, _4251, (_5140 * _4250))) + _5152;
                    _5162 = mad(_5149, _4252, mad(_5145, _4251, (_5141 * _4250))) + _5153;
                    _5166 = mad(_5150, _4252, mad(_5146, _4251, (_5142 * _4250))) + _5154;
                    _5169 = mad(_5148, _5030, mad(_5144, _5029, (_5140 * _5028)));
                    _5172 = mad(_5149, _5030, mad(_5145, _5029, (_5141 * _5028)));
                    _5175 = mad(_5150, _5030, mad(_5146, _5029, (_5142 * _5028)));
                    _5176 = abs(_5169);
                    if (!(_5176 < 1e-06f) || !(abs(_5158) > 0.5f)) {
                      _5182 = abs(_5172);
                      if (!(_5182 < 1e-06f) || !(abs(_5162) > 0.5f)) {
                        _5188 = abs(_5175);
                        if (!(_5188 < 1e-06f) || !(abs(_5166) > 0.5f)) {
                          _5203 = max(_5176, 1e-06f) * select((_5169 < 0.0f), -1.0f, 1.0f);
                          _5204 = max(_5182, 1e-06f) * select((_5172 < 0.0f), -1.0f, 1.0f);
                          _5205 = max(_5188, 1e-06f) * select((_5175 < 0.0f), -1.0f, 1.0f);
                          _5209 = (-0.5f - _5158) / _5203;
                          _5210 = (-0.5f - _5162) / _5204;
                          _5211 = (-0.5f - _5166) / _5205;
                          _5215 = (0.5f - _5158) / _5203;
                          _5216 = (0.5f - _5162) / _5204;
                          _5217 = (0.5f - _5166) / _5205;
                          _5228 = max(max(max(min(_5209, _5215), min(_5210, _5216)), min(_5211, _5217)), 0.0f);
                          _5229 = min(min(min(max(_5209, _5215), max(_5210, _5216)), max(_5211, _5217)), 3.4028235e+38f);
                          if (!(_5229 < _5228)) {
                            _5238 = min(_5135, _5228);
                            _5239 = max(_5136, _5229);
                            _5240 = ((int)(_5137) | (int)((int)((uint)(1) << (_5134 & 31))));
                          } else {
                            _5238 = _5135;
                            _5239 = _5136;
                            _5240 = _5137;
                          }
                        } else {
                          _5238 = _5135;
                          _5239 = _5136;
                          _5240 = _5137;
                        }
                      } else {
                        _5238 = _5135;
                        _5239 = _5136;
                        _5240 = _5137;
                      }
                    } else {
                      _5238 = _5135;
                      _5239 = _5136;
                      _5240 = _5137;
                    }
                    _5241 = (uint)((uint)(_5134)) + (uint)(1);
                    if ((uint)_5241 < (uint)_cloudDensityVolumeInfo.x) {
                      _5134 = _5241;
                      _5135 = _5238;
                      _5136 = _5239;
                      _5137 = _5240;
                      continue;
                    }
                    _5247 = _5238;
                    _5248 = _5239;
                    _5249 = _5240;
                    break;
                  }
                } else {
                  _5247 = 3.4028235e+38f;
                  _5248 = 0.0f;
                  _5249 = 0;
                }
              }
              _5250 = _5122 * 0.2f;
              _5254 = _5122 * 0.1f;
              _5262 = 0.0f;
              _5263 = _5250;
              _5264 = (_5250 * _5028);
              _5265 = (_5250 * _5029);
              _5266 = (_5250 * _5030);
              _5267 = _5254;
              _5268 = ((_5254 * _5028) + _4250);
              _5269 = ((_5254 * _5029) + _4251);
              _5270 = ((_5254 * _5030) + _4252);
              _5271 = 0;
              while(true) {
                _5275 = select(((_5267 >= _5247) && (_5267 <= _5248)), _5249, 0);
                _5281 = _5268 - _viewPos.x;
                _5282 = _5270 - _viewPos.z;
                _5286 = sqrt((_5281 * _5281) + (_5282 * _5282));
                _5293 = _cloudAltitude - (max(((_5286 * _5286) + -400000.0f), 0.0f) * 1e-06f);
                _5298 = _cloudDetailScale * 0.004f;
                _5301 = _cloudBaseScale * 0.0004f;
                _5306 = _earthRadius + _5269;
                _5315 = ((sqrt(((_5270 * _5270) + (_5268 * _5268)) + (_5306 * _5306)) - _5293) - _earthRadius) / _cloudThickness;
                if (!((_5315 < 0.0f) || (_5315 > 1.0f))) {
                  _5358 = (((_cloudScrollMultiplier * 0.001f) * _cloudFlow) * _time.x) + _cloudSeed;
                  _5359 = _5269 - _5293;
                  _5375 = _5298 / _5301;
                  _5376 = _5375 * _5301;
                  _5378 = _5375 * _5358;
                  _5390 = saturate(max((_5286 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                  _5394 = (4.0f - (_5390 * 3.0f)) * (_cloudDetailScale * 0.001884f);
                  _5398 = _5376 * 4.355f;
                  _5417 = 1.0f - sqrt(saturate((1.0f - _5315) * 1.4285715f));
                  // [sem: expr_sat]
                  _5433 = saturate(saturate((((saturate((_cloudBaseDensity * 0.5f) + 0.175f) * 3.0f) + -1.5f) + (((float4)(__3__36__0__0__g_climateTex2.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((((_5268 / _climateTextureOnePixelMeter.x) + ((float)((int)((int)(_climateTextureSize.x) >> 1)))) / ((float)((int)(_climateTextureSize.x)))), (1.0f - (((_5270 / _climateTextureOnePixelMeter.y) + ((float)((int)((int)(_climateTextureSize.y) >> 1)))) / ((float)((int)(_climateTextureSize.y)))))), 0.0f))).x)) + ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_5301 * (_5268 - _cloudScroll.x)), ((_5301 * _5359) - _5358), (_5301 * (_5270 - _cloudScroll.y))), 0.0f)).x) + -0.5f) * ((_cloudBaseContrast * 10.0f) + 1.0f))) - max((_5417 * 0.5f), ((_5417 * _5417) * _5417))) * saturate(_5315 * 10.0f);
                  _5436 = ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_5394 * _5268) - (_5398 * _cloudScroll.x)), ((_5394 * _5359) - (_5378 * 4.355f)), ((_5394 * _5270) - (_5398 * _cloudScroll.y))), 0.0f)).x) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_5298 * _5268) - (_5376 * _cloudScroll.x)), ((_5298 * _5359) - _5378), ((_5298 * _5270) - (_5376 * _cloudScroll.y))), 0.0f)).x))) * ((saturate(_5315 * 4.0f) * 0.8f) + 0.2f)) * _cloudDetailRatio;
                  _5437 = _5436 * ((_5390 * 0.4f) + 0.1f);
                  _5449 = (saturate((_5433 - _5436) / (1.0f - _5436)) * _cloudAlpha);
                  _5450 = (saturate((_5433 - _5437) / (1.0f - _5437)) * _cloudAlpha);
                } else {
                  _5449 = 0.0f;
                  _5450 = 0.0f;
                }
                if (!((_5275 == 0) || (_cloudDensityVolumeInfo.x == 0))) {
                  _5460 = 0.0f;
                  _5461 = 0;
                  while(true) {
                    _5826 = _5460;
                    if (!((((int)((uint)(1) << (_5461 & 31))) & _5275) == 0)) {
                      _5469 = __3__37__0__0__g_cloudDensityVolumes[_5461]._relativeWorldToLocal[0].x;
                      _5470 = __3__37__0__0__g_cloudDensityVolumes[_5461]._relativeWorldToLocal[1].x;
                      _5471 = __3__37__0__0__g_cloudDensityVolumes[_5461]._relativeWorldToLocal[2].x;
                      _5473 = __3__37__0__0__g_cloudDensityVolumes[_5461]._relativeWorldToLocal[0].y;
                      _5474 = __3__37__0__0__g_cloudDensityVolumes[_5461]._relativeWorldToLocal[1].y;
                      _5475 = __3__37__0__0__g_cloudDensityVolumes[_5461]._relativeWorldToLocal[2].y;
                      _5477 = __3__37__0__0__g_cloudDensityVolumes[_5461]._relativeWorldToLocal[0].z;
                      _5478 = __3__37__0__0__g_cloudDensityVolumes[_5461]._relativeWorldToLocal[1].z;
                      _5479 = __3__37__0__0__g_cloudDensityVolumes[_5461]._relativeWorldToLocal[2].z;
                      _5481 = __3__37__0__0__g_cloudDensityVolumes[_5461]._relativeWorldToLocal[0].w;
                      _5482 = __3__37__0__0__g_cloudDensityVolumes[_5461]._relativeWorldToLocal[1].w;
                      _5483 = __3__37__0__0__g_cloudDensityVolumes[_5461]._relativeWorldToLocal[2].w;
                      _5485 = __3__37__0__0__g_cloudDensityVolumes[_5461]._shapeParameter.x;
                      _5486 = __3__37__0__0__g_cloudDensityVolumes[_5461]._shapeParameter.z;
                      _5487 = __3__37__0__0__g_cloudDensityVolumes[_5461]._shapeParameter.w;
                      _5489 = __3__37__0__0__g_cloudDensityVolumes[_5461]._macroNoiseParameter.x;
                      _5490 = __3__37__0__0__g_cloudDensityVolumes[_5461]._macroNoiseParameter.y;
                      _5491 = __3__37__0__0__g_cloudDensityVolumes[_5461]._macroNoiseParameter.z;
                      _5492 = __3__37__0__0__g_cloudDensityVolumes[_5461]._macroNoiseParameter.w;
                      _5494 = __3__37__0__0__g_cloudDensityVolumes[_5461]._detailNoiseParameter.x;
                      _5495 = __3__37__0__0__g_cloudDensityVolumes[_5461]._detailNoiseParameter.y;
                      _5496 = __3__37__0__0__g_cloudDensityVolumes[_5461]._detailNoiseParameter.z;
                      _5497 = __3__37__0__0__g_cloudDensityVolumes[_5461]._detailNoiseParameter.w;
                      _5499 = __3__37__0__0__g_cloudDensityVolumes[_5461]._modeParameter.x;
                      _5500 = __3__37__0__0__g_cloudDensityVolumes[_5461]._modeParameter.y;
                      _5502 = __3__37__0__0__g_cloudDensityVolumes[_5461]._vortexParameter.x;
                      _5503 = __3__37__0__0__g_cloudDensityVolumes[_5461]._vortexParameter.y;
                      _5504 = __3__37__0__0__g_cloudDensityVolumes[_5461]._vortexParameter.z;
                      _5505 = __3__37__0__0__g_cloudDensityVolumes[_5461]._vortexParameter.w;
                      _5507 = __3__37__0__0__g_cloudDensityVolumes[_5461]._spiralParameter.x;
                      _5508 = __3__37__0__0__g_cloudDensityVolumes[_5461]._spiralParameter.y;
                      _5509 = __3__37__0__0__g_cloudDensityVolumes[_5461]._spiralParameter.z;
                      _5510 = __3__37__0__0__g_cloudDensityVolumes[_5461]._spiralParameter.w;
                      _5512 = __3__37__0__0__g_cloudDensityVolumes[_5461]._animationParameter.x;
                      _5513 = __3__37__0__0__g_cloudDensityVolumes[_5461]._animationParameter.y;
                      _5514 = __3__37__0__0__g_cloudDensityVolumes[_5461]._animationParameter.z;
                      _5515 = __3__37__0__0__g_cloudDensityVolumes[_5461]._animationParameter.w;
                      _5517 = __3__37__0__0__g_cloudDensityVolumes[_5461]._flowParameter.x;
                      _5518 = __3__37__0__0__g_cloudDensityVolumes[_5461]._flowParameter.y;
                      _5519 = __3__37__0__0__g_cloudDensityVolumes[_5461]._flowParameter.z;
                      _5521 = __3__37__0__0__g_cloudDensityVolumes[_5461]._tornadoParameter.x;
                      _5522 = __3__37__0__0__g_cloudDensityVolumes[_5461]._tornadoParameter.y;
                      _5523 = __3__37__0__0__g_cloudDensityVolumes[_5461]._tornadoParameter.z;
                      _5524 = __3__37__0__0__g_cloudDensityVolumes[_5461]._tornadoParameter.w;
                      _5528 = mad(_5477, _5270, mad(_5473, _5269, (_5469 * _5268))) + _5481;
                      _5532 = mad(_5478, _5270, mad(_5474, _5269, (_5470 * _5268))) + _5482;
                      _5536 = mad(_5479, _5270, mad(_5475, _5269, (_5471 * _5268))) + _5483;
                      _5538 = abs(_5532);
                      _5544 = max((abs(_5528) + -0.5f), max((_5538 + -0.5f), (abs(_5536) + -0.5f)));
                      if (!(_5544 >= 0.0f)) {
                        _5547 = __3__37__0__0__g_cloudDensityVolumes[_5461]._shapeParameter.y;
                        _5550 = max((saturate(_5547) * 0.5f), 0.0001f);
                        _5553 = saturate((_5550 + _5544) / _5550);  // [sem: expr_sat]
                        _5558 = 1.0f - ((_5553 * _5553) * (3.0f - (_5553 * 2.0f)));
                        if (!(_5558 <= 0.0f)) {
                          _5567 = sqrt((_5536 * _5536) + (_5528 * _5528)) * 2.0f;
                          _5571 = saturate(1.0f - (_5567 / max(_5503, 0.0001f)));  // [sem: expr_sat]
                          _5572 = _time.x * _5515;
                          _5573 = (_5499 == 1);
                          _5574 = (_5499 == 2);
                          if (_5573) {
                            _5651 = exp2(log2(_5571) * max(_5510, 0.0001f));
                            _5653 = max(_5509, 0.0001f);
                            _5657 = _5532 / (((max(_5508, 0.0001f) - _5653) * _5651) + _5653);
                            _5664 = (((_5571 * _5571) * _5502) * ((_5567 * _5504) + _5532)) - (_5571 * _5572);
                            _5665 = sin(_5664);
                            _5666 = cos(_5664);
                            _5669 = (_5666 * _5528) - (_5665 * _5536);
                            _5672 = (_5666 * _5536) + (_5665 * _5528);
                            if (_5574) {
                              _5674 = 0.0f;
                              _5675 = 1.0f;
                              _5676 = _5651;
                              _5677 = _5571;
                              _5678 = _5669;
                              _5679 = _5657;
                              _5680 = _5672;
                              _5700 = _5675;
                              _5701 = _5676;
                              _5702 = _5677;
                              _5703 = _5678;
                              _5704 = _5679;
                              _5705 = _5680;
                              _5706 = max(_5674, ((_5538 * 2.0f) + -1.0f));
                            } else {
                              _5685 = _5651;
                              _5686 = _5669;
                              _5687 = _5657;
                              _5688 = _5672;
                              _5689 = _5686 * 2.0f;
                              _5690 = _5687 * 2.0f;
                              _5691 = _5688 * 2.0f;
                              _5700 = 1.0f;
                              _5701 = _5685;
                              _5702 = _5571;
                              _5703 = _5686;
                              _5704 = _5687;
                              _5705 = _5688;
                              _5706 = (sqrt(((_5690 * _5690) + (_5689 * _5689)) + (_5691 * _5691)) + -1.0f);
                            }
                          } else {
                            if (_5574) {
                              _5578 = saturate(_5532 + 0.5f);  // [sem: expr_sat]
                              _5584 = max(_5521, 0.0001f);
                              _5587 = ((max(_5522, 0.0001f) - _5584) * exp2(log2(_5578) * max(_5523, 0.0001f))) + _5584;
                              _5589 = atan(_5536 / _5528);
                              _5592 = (_5528 < 0.0f);
                              _5593 = (_5528 == 0.0f);
                              _5594 = (_5536 >= 0.0f);
                              _5595 = (_5536 < 0.0f);
                              _5605 = max(((float)((uint)((uint)(_5500)))), 1.0f);
                              _5606 = _5578 * _5504;
                              _5617 = _5587 * _5497;
                              _5619 = max((_5587 - _5617), 0.0f);
                              _5620 = _5567 - _5619;
                              _5621 = _5619 * (acos(min(max(cos(((((_5606 * -6.2831855f) - _5572) + select((_5593 && _5594), 1.5707964f, select((_5593 && _5595), -1.5707964f, select((_5592 && _5595), (_5589 + -3.1415927f), select((_5592 && _5594), (_5589 + 3.1415927f), _5589))))) * _5605) + _5507), -1.0f), 1.0f)) / _5605);
                              _5626 = _5567 - _5587;
                              _5635 = saturate(1.0f - (_5567 / _5587));  // [sem: expr_sat]
                              _5638 = ((_5635 + _5606) * _5502) - _5572;
                              _5639 = sin(_5638);
                              _5640 = cos(_5638);
                              _5674 = ((saturate(_5505) * (((-0.0f - _5626) - _5617) + sqrt((_5620 * _5620) + (_5621 * _5621)))) + _5626);
                              _5675 = _5587;
                              _5676 = 0.0f;
                              _5677 = _5635;
                              _5678 = ((_5640 * _5528) - (_5639 * _5536));
                              _5679 = _5532;
                              _5680 = ((_5640 * _5536) + (_5639 * _5528));
                              _5700 = _5675;
                              _5701 = _5676;
                              _5702 = _5677;
                              _5703 = _5678;
                              _5704 = _5679;
                              _5705 = _5680;
                              _5706 = max(_5674, ((_5538 * 2.0f) + -1.0f));
                            } else {
                              _5685 = 0.0f;
                              _5686 = _5528;
                              _5687 = _5532;
                              _5688 = _5536;
                              _5689 = _5686 * 2.0f;
                              _5690 = _5687 * 2.0f;
                              _5691 = _5688 * 2.0f;
                              _5700 = 1.0f;
                              _5701 = _5685;
                              _5702 = _5571;
                              _5703 = _5686;
                              _5704 = _5687;
                              _5705 = _5688;
                              _5706 = (sqrt(((_5690 * _5690) + (_5689 * _5689)) + (_5691 * _5691)) + -1.0f);
                            }
                          }
                          if (_5490 > 0.0f) {
                            _5709 = _time.x * _5513;
                            _5713 = max(_5489, 0.0001f);
                            _5731 = (_5706 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_5709 * _5517) + _5491) + (_5713 * _5703)), (((_5709 * _5518) + _5492) + (_5713 * _5704)), (((_5709 * _5519) + _5496) + (_5713 * _5705))), 0.0f)).x) + -0.5f) * _5490));
                          } else {
                            _5731 = _5706;
                          }
                          if (_5573 && (_5505 > 0.0f)) {
                            _5736 = atan(_5536 / _5528);
                            _5739 = (_5528 < 0.0f);
                            _5740 = (_5528 == 0.0f);
                            _5741 = (_5536 >= 0.0f);
                            _5742 = (_5536 < 0.0f);
                            _5764 = (_5731 - (((_5505 * 0.5f) * _5702) * cos(((((_5567 * _5504) - _5572) + select((_5740 && _5741), 1.5707964f, select((_5740 && _5742), -1.5707964f, select((_5739 && _5742), (_5736 + -3.1415927f), select((_5739 && _5741), (_5736 + 3.1415927f), _5736))))) * max(((float)((uint)((uint)(_5500)))), 1.0f)) + _5507)));
                          } else {
                            _5764 = _5731;
                          }
                          if (_5574 && (_5524 > 0.0f)) {
                            _5772 = max(_5764, ((_5700 * _5524) - _5567));
                          } else {
                            _5772 = _5764;
                          }
                          _5774 = max(_5487, 0.0001f);
                          _5780 = saturate((((_5486 - (_5701 * _5512)) + _5772) + _5774) / (_5774 * 2.0f));  // [sem: expr_sat]
                          _5785 = 1.0f - ((_5780 * _5780) * (3.0f - (_5780 * 2.0f)));
                          if (!((_5785 >= 1.0f) || ((((_cloudDensityVolumeInfo.y & 2) != 0) || (_5495 <= 0.0f)) || (_5785 <= 0.0f)))) {
                            _5793 = _time.x * _5514;
                            _5797 = max(_5494, 0.0001f);
                            // [sem: expr_sat]
                            _5821 = saturate(_5785 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_5793 * _5517) + _5491) + (_5797 * _5703)), (((_5793 * _5518) + _5492) + (_5797 * _5704)), (((_5793 * _5519) + _5496) + (_5797 * _5705))), 0.0f)).x) * _5495) * saturate(1.0f - abs((_5785 * 2.0f) + -1.0f))));
                          } else {
                            _5821 = _5785;  // [sem: expr_sat]
                          }
                          _5826 = (((_5558 * _5485) * _5821) + _5460);
                        } else {
                          _5826 = _5460;
                        }
                      } else {
                        _5826 = _5460;
                      }
                    } else {
                      _5826 = _5460;
                    }
                    _5827 = (uint)((uint)(_5461)) + (uint)(1);
                    if ((uint)_5827 < (uint)_cloudDensityVolumeInfo.x) {
                      _5460 = _5826;
                      _5461 = _5827;
                      continue;
                    }
                    while(true) {
                      _5832 = saturate(_5826);  // [sem: _5826_sat]
                      break;
                    }
                    break;
                  }
                } else {
                  _5832 = 0.0f;  // [sem: _5826_sat]
                }
                _5834 = saturate(_5832 + _5450);  // [sem: expr_sat]
                _5850 = (((exp2((((_5262 * -0.0072134747f) * _5263) * _distanceScale) * (_cloudScatteringCoefficient / _distanceScale)) * (saturate(_5832 + _5449) - _5834)) + _5834) * _5263) + _5262;
                _5851 = _5267 + _5263;
                _5852 = _5268 + _5264;
                _5853 = _5269 + _5265;
                _5854 = _5270 + _5266;
                _5855 = _5263 * 1.3f;
                _5856 = _5264 * 1.3f;
                _5857 = _5265 * 1.3f;
                _5858 = _5266 * 1.3f;
                _5859 = (int)(_5271) + (int)(1);
                if (!(_5859 == 6)) {
                  _5262 = _5850;
                  _5263 = _5855;
                  _5264 = _5856;
                  _5265 = _5857;
                  _5266 = _5858;
                  _5267 = _5851;
                  _5268 = _5852;
                  _5269 = _5853;
                  _5270 = _5854;
                  _5271 = _5859;
                  continue;
                }
                _5867 = ((_cloudDensityVolumeInfo.y & 2) != 0);
                // [sem: _3__36__0__0__g_climateTex2_sampleLod]
                _5887 = __3__36__0__0__g_climateTex2.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((((_4250 / _climateTextureOnePixelMeter.x) + ((float)((int)((int)(_climateTextureSize.x) >> 1)))) / ((float)((int)(_climateTextureSize.x)))), (1.0f - (((_4252 / _climateTextureOnePixelMeter.y) + ((float)((int)((int)(_climateTextureSize.y) >> 1)))) / ((float)((int)(_climateTextureSize.y)))))), 0.0f);
                _5889 = _4250 + 50.0f;
                _5890 = _4251 + 200.0f;
                _5891 = _5889 - _viewPos.x;
                _5892 = _4252 - _viewPos.z;
                _5896 = sqrt((_5891 * _5891) + (_5892 * _5892));
                _5901 = _cloudAltitude - (max(((_5896 * _5896) + -400000.0f), 0.0f) * 1e-06f);
                _5902 = _earthRadius + _5890;
                _5904 = _5902 * _5902;
                _5910 = ((sqrt(((_5889 * _5889) + _4338) + _5904) - _earthRadius) - _5901) / _cloudThickness;
                if (!((_5910 < 0.0f) || (_5910 > 1.0f))) {
                  _5932 = (((_cloudScrollMultiplier * 0.001f) * _cloudFlow) * _time.x) + _cloudSeed;
                  _5933 = _5890 - _5901;
                  _5949 = _5298 / _5301;
                  _5950 = _5949 * _5301;
                  _5952 = _5949 * _5932;
                  _5964 = saturate(max((_5896 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                  _5968 = (4.0f - (_5964 * 3.0f)) * (_cloudDetailScale * 0.001884f);
                  _5972 = _5950 * 4.355f;
                  _5989 = 1.0f - sqrt(saturate((1.0f - _5910) * 1.4285715f));
                  _6011 = ((((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_5298 * _5889) - (_5950 * _cloudScroll.x)), ((_5933 * _5298) - _5952), ((_5298 * _4252) - (_5950 * _cloudScroll.y))), 0.0f)).x)) * _cloudDetailRatio) * ((_5964 * 0.4f) + 0.1f)) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_5968 * _5889) - (_5972 * _cloudScroll.x)), ((_5968 * _5933) - (_5952 * 4.355f)), ((_5968 * _4252) - (_5972 * _cloudScroll.y))), 0.0f)).x)) * ((saturate(_5910 * 4.0f) * 0.8f) + 0.2f);
                  _6018 = (saturate(((saturate(saturate(((_5887.x + -1.5f) + (saturate((_cloudBaseDensity * 0.5f) + 0.175f) * 3.0f)) + ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_5301 * (_5889 - _cloudScroll.x)), ((_5933 * _5301) - _5932), (_5301 * (_4252 - _cloudScroll.y))), 0.0f)).x) + -0.5f) * ((_cloudBaseContrast * 10.0f) + 1.0f))) - max((_5989 * 0.5f), ((_5989 * _5989) * _5989))) * saturate(_5910 * 10.0f)) - _6011) / (1.0f - _6011)) * _cloudAlpha);
                } else {
                  _6018 = 0.0f;
                }
                _6020 = (_cloudFadeRange > 1e-05f);
                if (_6020) {
                  _6030 = saturate(((_5896 * (1.0f - _cloudNear)) / max(1e-05f, _cloudFadeRange)) + _cloudNear);  // [sem: expr_sat]
                } else {
                  _6030 = 1.0f;  // [sem: expr_sat]
                }
                if (!(_cloudDensityVolumeInfo.x == 0)) {
                  _6038 = 0.0f;
                  _6039 = 0;
                  while(true) {
                    _6402 = _6038;
                    if (!((uint)(_6039 & 16) > (uint)15)) {
                      _6045 = __3__37__0__0__g_cloudDensityVolumes[_6039]._relativeWorldToLocal[0].x;
                      _6046 = __3__37__0__0__g_cloudDensityVolumes[_6039]._relativeWorldToLocal[1].x;
                      _6047 = __3__37__0__0__g_cloudDensityVolumes[_6039]._relativeWorldToLocal[2].x;
                      _6049 = __3__37__0__0__g_cloudDensityVolumes[_6039]._relativeWorldToLocal[0].y;
                      _6050 = __3__37__0__0__g_cloudDensityVolumes[_6039]._relativeWorldToLocal[1].y;
                      _6051 = __3__37__0__0__g_cloudDensityVolumes[_6039]._relativeWorldToLocal[2].y;
                      _6053 = __3__37__0__0__g_cloudDensityVolumes[_6039]._relativeWorldToLocal[0].z;
                      _6054 = __3__37__0__0__g_cloudDensityVolumes[_6039]._relativeWorldToLocal[1].z;
                      _6055 = __3__37__0__0__g_cloudDensityVolumes[_6039]._relativeWorldToLocal[2].z;
                      _6057 = __3__37__0__0__g_cloudDensityVolumes[_6039]._relativeWorldToLocal[0].w;
                      _6058 = __3__37__0__0__g_cloudDensityVolumes[_6039]._relativeWorldToLocal[1].w;
                      _6059 = __3__37__0__0__g_cloudDensityVolumes[_6039]._relativeWorldToLocal[2].w;
                      _6061 = __3__37__0__0__g_cloudDensityVolumes[_6039]._shapeParameter.x;
                      _6062 = __3__37__0__0__g_cloudDensityVolumes[_6039]._shapeParameter.z;
                      _6063 = __3__37__0__0__g_cloudDensityVolumes[_6039]._shapeParameter.w;
                      _6065 = __3__37__0__0__g_cloudDensityVolumes[_6039]._macroNoiseParameter.x;
                      _6066 = __3__37__0__0__g_cloudDensityVolumes[_6039]._macroNoiseParameter.y;
                      _6067 = __3__37__0__0__g_cloudDensityVolumes[_6039]._macroNoiseParameter.z;
                      _6068 = __3__37__0__0__g_cloudDensityVolumes[_6039]._macroNoiseParameter.w;
                      _6070 = __3__37__0__0__g_cloudDensityVolumes[_6039]._detailNoiseParameter.x;
                      _6071 = __3__37__0__0__g_cloudDensityVolumes[_6039]._detailNoiseParameter.y;
                      _6072 = __3__37__0__0__g_cloudDensityVolumes[_6039]._detailNoiseParameter.z;
                      _6073 = __3__37__0__0__g_cloudDensityVolumes[_6039]._detailNoiseParameter.w;
                      _6075 = __3__37__0__0__g_cloudDensityVolumes[_6039]._modeParameter.x;
                      _6076 = __3__37__0__0__g_cloudDensityVolumes[_6039]._modeParameter.y;
                      _6078 = __3__37__0__0__g_cloudDensityVolumes[_6039]._vortexParameter.x;
                      _6079 = __3__37__0__0__g_cloudDensityVolumes[_6039]._vortexParameter.y;
                      _6080 = __3__37__0__0__g_cloudDensityVolumes[_6039]._vortexParameter.z;
                      _6081 = __3__37__0__0__g_cloudDensityVolumes[_6039]._vortexParameter.w;
                      _6083 = __3__37__0__0__g_cloudDensityVolumes[_6039]._spiralParameter.x;
                      _6084 = __3__37__0__0__g_cloudDensityVolumes[_6039]._spiralParameter.y;
                      _6085 = __3__37__0__0__g_cloudDensityVolumes[_6039]._spiralParameter.z;
                      _6086 = __3__37__0__0__g_cloudDensityVolumes[_6039]._spiralParameter.w;
                      _6088 = __3__37__0__0__g_cloudDensityVolumes[_6039]._animationParameter.x;
                      _6089 = __3__37__0__0__g_cloudDensityVolumes[_6039]._animationParameter.y;
                      _6090 = __3__37__0__0__g_cloudDensityVolumes[_6039]._animationParameter.z;
                      _6091 = __3__37__0__0__g_cloudDensityVolumes[_6039]._animationParameter.w;
                      _6093 = __3__37__0__0__g_cloudDensityVolumes[_6039]._flowParameter.x;
                      _6094 = __3__37__0__0__g_cloudDensityVolumes[_6039]._flowParameter.y;
                      _6095 = __3__37__0__0__g_cloudDensityVolumes[_6039]._flowParameter.z;
                      _6097 = __3__37__0__0__g_cloudDensityVolumes[_6039]._tornadoParameter.x;
                      _6098 = __3__37__0__0__g_cloudDensityVolumes[_6039]._tornadoParameter.y;
                      _6099 = __3__37__0__0__g_cloudDensityVolumes[_6039]._tornadoParameter.z;
                      _6100 = __3__37__0__0__g_cloudDensityVolumes[_6039]._tornadoParameter.w;
                      _6104 = mad(_6053, _4252, mad(_6049, _5890, (_6045 * _5889))) + _6057;
                      _6108 = mad(_6054, _4252, mad(_6050, _5890, (_6046 * _5889))) + _6058;
                      _6112 = mad(_6055, _4252, mad(_6051, _5890, (_6047 * _5889))) + _6059;
                      _6114 = abs(_6108);
                      _6120 = max((abs(_6104) + -0.5f), max((_6114 + -0.5f), (abs(_6112) + -0.5f)));
                      if (!(_6120 >= 0.0f)) {
                        _6123 = __3__37__0__0__g_cloudDensityVolumes[_6039]._shapeParameter.y;
                        _6126 = max((saturate(_6123) * 0.5f), 0.0001f);
                        _6129 = saturate((_6126 + _6120) / _6126);  // [sem: expr_sat]
                        _6134 = 1.0f - ((_6129 * _6129) * (3.0f - (_6129 * 2.0f)));
                        if (!(_6134 <= 0.0f)) {
                          _6143 = sqrt((_6112 * _6112) + (_6104 * _6104)) * 2.0f;
                          _6147 = saturate(1.0f - (_6143 / max(_6079, 0.0001f)));  // [sem: expr_sat]
                          _6148 = _time.x * _6091;
                          _6149 = (_6075 == 1);
                          _6150 = (_6075 == 2);
                          if (_6149) {
                            _6227 = exp2(log2(_6147) * max(_6086, 0.0001f));
                            _6229 = max(_6085, 0.0001f);
                            _6233 = _6108 / (((max(_6084, 0.0001f) - _6229) * _6227) + _6229);
                            _6240 = (((_6147 * _6147) * _6078) * ((_6143 * _6080) + _6108)) - (_6147 * _6148);
                            _6241 = sin(_6240);
                            _6242 = cos(_6240);
                            _6245 = (_6242 * _6104) - (_6241 * _6112);
                            _6248 = (_6242 * _6112) + (_6241 * _6104);
                            if (_6150) {
                              _6250 = 0.0f;
                              _6251 = 1.0f;
                              _6252 = _6227;
                              _6253 = _6147;
                              _6254 = _6245;
                              _6255 = _6233;
                              _6256 = _6248;
                              _6276 = _6251;
                              _6277 = _6252;
                              _6278 = _6253;
                              _6279 = _6254;
                              _6280 = _6255;
                              _6281 = _6256;
                              _6282 = max(_6250, ((_6114 * 2.0f) + -1.0f));
                            } else {
                              _6261 = _6227;
                              _6262 = _6245;
                              _6263 = _6233;
                              _6264 = _6248;
                              _6265 = _6262 * 2.0f;
                              _6266 = _6263 * 2.0f;
                              _6267 = _6264 * 2.0f;
                              _6276 = 1.0f;
                              _6277 = _6261;
                              _6278 = _6147;
                              _6279 = _6262;
                              _6280 = _6263;
                              _6281 = _6264;
                              _6282 = (sqrt(((_6266 * _6266) + (_6265 * _6265)) + (_6267 * _6267)) + -1.0f);
                            }
                          } else {
                            if (_6150) {
                              _6154 = saturate(_6108 + 0.5f);  // [sem: expr_sat]
                              _6160 = max(_6097, 0.0001f);
                              _6163 = ((max(_6098, 0.0001f) - _6160) * exp2(log2(_6154) * max(_6099, 0.0001f))) + _6160;
                              _6165 = atan(_6112 / _6104);
                              _6168 = (_6104 < 0.0f);
                              _6169 = (_6104 == 0.0f);
                              _6170 = (_6112 >= 0.0f);
                              _6171 = (_6112 < 0.0f);
                              _6181 = max(((float)((uint)((uint)(_6076)))), 1.0f);
                              _6182 = _6154 * _6080;
                              _6193 = _6163 * _6073;
                              _6195 = max((_6163 - _6193), 0.0f);
                              _6196 = _6143 - _6195;
                              _6197 = _6195 * (acos(min(max(cos(((((_6182 * -6.2831855f) - _6148) + select((_6169 && _6170), 1.5707964f, select((_6169 && _6171), -1.5707964f, select((_6168 && _6171), (_6165 + -3.1415927f), select((_6168 && _6170), (_6165 + 3.1415927f), _6165))))) * _6181) + _6083), -1.0f), 1.0f)) / _6181);
                              _6202 = _6143 - _6163;
                              _6211 = saturate(1.0f - (_6143 / _6163));  // [sem: expr_sat]
                              _6214 = ((_6211 + _6182) * _6078) - _6148;
                              _6215 = sin(_6214);
                              _6216 = cos(_6214);
                              _6250 = ((saturate(_6081) * (((-0.0f - _6202) - _6193) + sqrt((_6196 * _6196) + (_6197 * _6197)))) + _6202);
                              _6251 = _6163;
                              _6252 = 0.0f;
                              _6253 = _6211;
                              _6254 = ((_6216 * _6104) - (_6215 * _6112));
                              _6255 = _6108;
                              _6256 = ((_6216 * _6112) + (_6215 * _6104));
                              _6276 = _6251;
                              _6277 = _6252;
                              _6278 = _6253;
                              _6279 = _6254;
                              _6280 = _6255;
                              _6281 = _6256;
                              _6282 = max(_6250, ((_6114 * 2.0f) + -1.0f));
                            } else {
                              _6261 = 0.0f;
                              _6262 = _6104;
                              _6263 = _6108;
                              _6264 = _6112;
                              _6265 = _6262 * 2.0f;
                              _6266 = _6263 * 2.0f;
                              _6267 = _6264 * 2.0f;
                              _6276 = 1.0f;
                              _6277 = _6261;
                              _6278 = _6147;
                              _6279 = _6262;
                              _6280 = _6263;
                              _6281 = _6264;
                              _6282 = (sqrt(((_6266 * _6266) + (_6265 * _6265)) + (_6267 * _6267)) + -1.0f);
                            }
                          }
                          if (_6066 > 0.0f) {
                            _6285 = _time.x * _6089;
                            _6289 = max(_6065, 0.0001f);
                            _6307 = (_6282 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_6285 * _6093) + _6067) + (_6289 * _6279)), (((_6285 * _6094) + _6068) + (_6289 * _6280)), (((_6285 * _6095) + _6072) + (_6289 * _6281))), 0.0f)).x) + -0.5f) * _6066));
                          } else {
                            _6307 = _6282;
                          }
                          if (_6149 && (_6081 > 0.0f)) {
                            _6312 = atan(_6112 / _6104);
                            _6315 = (_6104 < 0.0f);
                            _6316 = (_6104 == 0.0f);
                            _6317 = (_6112 >= 0.0f);
                            _6318 = (_6112 < 0.0f);
                            _6340 = (_6307 - (((_6081 * 0.5f) * _6278) * cos(((((_6143 * _6080) - _6148) + select((_6316 && _6317), 1.5707964f, select((_6316 && _6318), -1.5707964f, select((_6315 && _6318), (_6312 + -3.1415927f), select((_6315 && _6317), (_6312 + 3.1415927f), _6312))))) * max(((float)((uint)((uint)(_6076)))), 1.0f)) + _6083)));
                          } else {
                            _6340 = _6307;
                          }
                          if (_6150 && (_6100 > 0.0f)) {
                            _6348 = max(_6340, ((_6276 * _6100) - _6143));
                          } else {
                            _6348 = _6340;
                          }
                          _6350 = max(_6063, 0.0001f);
                          _6356 = saturate((((_6062 - (_6277 * _6088)) + _6348) + _6350) / (_6350 * 2.0f));  // [sem: expr_sat]
                          _6361 = 1.0f - ((_6356 * _6356) * (3.0f - (_6356 * 2.0f)));
                          if (!((_6361 >= 1.0f) || ((_5867 || (_6071 <= 0.0f)) || (_6361 <= 0.0f)))) {
                            _6369 = _time.x * _6090;
                            _6373 = max(_6070, 0.0001f);
                            // [sem: expr_sat]
                            _6397 = saturate(_6361 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_6369 * _6093) + _6067) + (_6373 * _6279)), (((_6369 * _6094) + _6068) + (_6373 * _6280)), (((_6369 * _6095) + _6072) + (_6373 * _6281))), 0.0f)).x) * _6071) * saturate(1.0f - abs((_6361 * 2.0f) + -1.0f))));
                          } else {
                            _6397 = _6361;  // [sem: expr_sat]
                          }
                          _6402 = (((_6134 * _6061) * _6397) + _6038);
                        } else {
                          _6402 = _6038;
                        }
                      } else {
                        _6402 = _6038;
                      }
                    } else {
                      _6402 = _6038;
                    }
                    _6403 = (uint)((uint)(_6039)) + (uint)(1);
                    if ((uint)_6403 < (uint)_cloudDensityVolumeInfo.x) {
                      _6038 = _6402;
                      _6039 = _6403;
                      continue;
                    }
                    while(true) {
                      _6408 = saturate(_6402);  // [sem: _6402_sat]
                      break;
                    }
                    break;
                  }
                } else {
                  _6408 = 0.0f;  // [sem: _6402_sat]
                }
                _6411 = _4252 + -50.0f;
                _6412 = _4250 - _viewPos.x;
                _6413 = _6411 - _viewPos.z;
                _6417 = sqrt((_6412 * _6412) + (_6413 * _6413));
                _6422 = _cloudAltitude - (max(((_6417 * _6417) + -400000.0f), 0.0f) * 1e-06f);
                _6429 = ((sqrt(((_6411 * _6411) + _4336) + _5904) - _earthRadius) - _6422) / _cloudThickness;
                if (!((_6429 < 0.0f) || (_6429 > 1.0f))) {
                  _6451 = (((_cloudScrollMultiplier * 0.001f) * _cloudFlow) * _time.x) + _cloudSeed;
                  _6452 = _5890 - _6422;
                  _6468 = _5298 / _5301;
                  _6469 = _6468 * _5301;
                  _6471 = _6468 * _6451;
                  _6483 = saturate(max((_6417 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                  _6487 = (4.0f - (_6483 * 3.0f)) * (_cloudDetailScale * 0.001884f);
                  _6491 = _6469 * 4.355f;
                  _6508 = 1.0f - sqrt(saturate((1.0f - _6429) * 1.4285715f));
                  _6530 = ((((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_5298 * _4250) - (_6469 * _cloudScroll.x)), ((_6452 * _5298) - _6471), ((_5298 * _6411) - (_6469 * _cloudScroll.y))), 0.0f)).x)) * _cloudDetailRatio) * ((_6483 * 0.4f) + 0.1f)) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_6487 * _4250) - (_6491 * _cloudScroll.x)), ((_6487 * _6452) - (_6471 * 4.355f)), ((_6487 * _6411) - (_6491 * _cloudScroll.y))), 0.0f)).x)) * ((saturate(_6429 * 4.0f) * 0.8f) + 0.2f);
                  _6537 = (saturate(((saturate(saturate(((_5887.x + -1.5f) + (saturate((_cloudBaseDensity * 0.5f) + 0.175f) * 3.0f)) + ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_5301 * (_4250 - _cloudScroll.x)), ((_6452 * _5301) - _6451), (_5301 * (_6411 - _cloudScroll.y))), 0.0f)).x) + -0.5f) * ((_cloudBaseContrast * 10.0f) + 1.0f))) - max((_6508 * 0.5f), ((_6508 * _6508) * _6508))) * saturate(_6429 * 10.0f)) - _6530) / (1.0f - _6530)) * _cloudAlpha);
                } else {
                  _6537 = 0.0f;
                }
                if (_6020) {
                  _6547 = saturate(((_6417 * (1.0f - _cloudNear)) / max(1e-05f, _cloudFadeRange)) + _cloudNear);  // [sem: expr_sat]
                } else {
                  _6547 = 1.0f;  // [sem: expr_sat]
                }
                if (!(_cloudDensityVolumeInfo.x == 0)) {
                  _6556 = 0.0f;
                  _6557 = 0;
                  while(true) {
                    _6920 = _6556;
                    if (!((uint)(_6557 & 16) > (uint)15)) {
                      _6563 = __3__37__0__0__g_cloudDensityVolumes[_6557]._relativeWorldToLocal[0].x;
                      _6564 = __3__37__0__0__g_cloudDensityVolumes[_6557]._relativeWorldToLocal[1].x;
                      _6565 = __3__37__0__0__g_cloudDensityVolumes[_6557]._relativeWorldToLocal[2].x;
                      _6567 = __3__37__0__0__g_cloudDensityVolumes[_6557]._relativeWorldToLocal[0].y;
                      _6568 = __3__37__0__0__g_cloudDensityVolumes[_6557]._relativeWorldToLocal[1].y;
                      _6569 = __3__37__0__0__g_cloudDensityVolumes[_6557]._relativeWorldToLocal[2].y;
                      _6571 = __3__37__0__0__g_cloudDensityVolumes[_6557]._relativeWorldToLocal[0].z;
                      _6572 = __3__37__0__0__g_cloudDensityVolumes[_6557]._relativeWorldToLocal[1].z;
                      _6573 = __3__37__0__0__g_cloudDensityVolumes[_6557]._relativeWorldToLocal[2].z;
                      _6575 = __3__37__0__0__g_cloudDensityVolumes[_6557]._relativeWorldToLocal[0].w;
                      _6576 = __3__37__0__0__g_cloudDensityVolumes[_6557]._relativeWorldToLocal[1].w;
                      _6577 = __3__37__0__0__g_cloudDensityVolumes[_6557]._relativeWorldToLocal[2].w;
                      _6579 = __3__37__0__0__g_cloudDensityVolumes[_6557]._shapeParameter.x;
                      _6580 = __3__37__0__0__g_cloudDensityVolumes[_6557]._shapeParameter.z;
                      _6581 = __3__37__0__0__g_cloudDensityVolumes[_6557]._shapeParameter.w;
                      _6583 = __3__37__0__0__g_cloudDensityVolumes[_6557]._macroNoiseParameter.x;
                      _6584 = __3__37__0__0__g_cloudDensityVolumes[_6557]._macroNoiseParameter.y;
                      _6585 = __3__37__0__0__g_cloudDensityVolumes[_6557]._macroNoiseParameter.z;
                      _6586 = __3__37__0__0__g_cloudDensityVolumes[_6557]._macroNoiseParameter.w;
                      _6588 = __3__37__0__0__g_cloudDensityVolumes[_6557]._detailNoiseParameter.x;
                      _6589 = __3__37__0__0__g_cloudDensityVolumes[_6557]._detailNoiseParameter.y;
                      _6590 = __3__37__0__0__g_cloudDensityVolumes[_6557]._detailNoiseParameter.z;
                      _6591 = __3__37__0__0__g_cloudDensityVolumes[_6557]._detailNoiseParameter.w;
                      _6593 = __3__37__0__0__g_cloudDensityVolumes[_6557]._modeParameter.x;
                      _6594 = __3__37__0__0__g_cloudDensityVolumes[_6557]._modeParameter.y;
                      _6596 = __3__37__0__0__g_cloudDensityVolumes[_6557]._vortexParameter.x;
                      _6597 = __3__37__0__0__g_cloudDensityVolumes[_6557]._vortexParameter.y;
                      _6598 = __3__37__0__0__g_cloudDensityVolumes[_6557]._vortexParameter.z;
                      _6599 = __3__37__0__0__g_cloudDensityVolumes[_6557]._vortexParameter.w;
                      _6601 = __3__37__0__0__g_cloudDensityVolumes[_6557]._spiralParameter.x;
                      _6602 = __3__37__0__0__g_cloudDensityVolumes[_6557]._spiralParameter.y;
                      _6603 = __3__37__0__0__g_cloudDensityVolumes[_6557]._spiralParameter.z;
                      _6604 = __3__37__0__0__g_cloudDensityVolumes[_6557]._spiralParameter.w;
                      _6606 = __3__37__0__0__g_cloudDensityVolumes[_6557]._animationParameter.x;
                      _6607 = __3__37__0__0__g_cloudDensityVolumes[_6557]._animationParameter.y;
                      _6608 = __3__37__0__0__g_cloudDensityVolumes[_6557]._animationParameter.z;
                      _6609 = __3__37__0__0__g_cloudDensityVolumes[_6557]._animationParameter.w;
                      _6611 = __3__37__0__0__g_cloudDensityVolumes[_6557]._flowParameter.x;
                      _6612 = __3__37__0__0__g_cloudDensityVolumes[_6557]._flowParameter.y;
                      _6613 = __3__37__0__0__g_cloudDensityVolumes[_6557]._flowParameter.z;
                      _6615 = __3__37__0__0__g_cloudDensityVolumes[_6557]._tornadoParameter.x;
                      _6616 = __3__37__0__0__g_cloudDensityVolumes[_6557]._tornadoParameter.y;
                      _6617 = __3__37__0__0__g_cloudDensityVolumes[_6557]._tornadoParameter.z;
                      _6618 = __3__37__0__0__g_cloudDensityVolumes[_6557]._tornadoParameter.w;
                      _6622 = mad(_6571, _6411, mad(_6567, _5890, (_6563 * _4250))) + _6575;
                      _6626 = mad(_6572, _6411, mad(_6568, _5890, (_6564 * _4250))) + _6576;
                      _6630 = mad(_6573, _6411, mad(_6569, _5890, (_6565 * _4250))) + _6577;
                      _6632 = abs(_6626);
                      _6638 = max((abs(_6622) + -0.5f), max((_6632 + -0.5f), (abs(_6630) + -0.5f)));
                      if (!(_6638 >= 0.0f)) {
                        _6641 = __3__37__0__0__g_cloudDensityVolumes[_6557]._shapeParameter.y;
                        _6644 = max((saturate(_6641) * 0.5f), 0.0001f);
                        _6647 = saturate((_6644 + _6638) / _6644);  // [sem: expr_sat]
                        _6652 = 1.0f - ((_6647 * _6647) * (3.0f - (_6647 * 2.0f)));
                        if (!(_6652 <= 0.0f)) {
                          _6661 = sqrt((_6630 * _6630) + (_6622 * _6622)) * 2.0f;
                          _6665 = saturate(1.0f - (_6661 / max(_6597, 0.0001f)));  // [sem: expr_sat]
                          _6666 = _time.x * _6609;
                          _6667 = (_6593 == 1);
                          _6668 = (_6593 == 2);
                          if (_6667) {
                            _6745 = exp2(log2(_6665) * max(_6604, 0.0001f));
                            _6747 = max(_6603, 0.0001f);
                            _6751 = _6626 / (((max(_6602, 0.0001f) - _6747) * _6745) + _6747);
                            _6758 = (((_6665 * _6665) * _6596) * ((_6661 * _6598) + _6626)) - (_6665 * _6666);
                            _6759 = sin(_6758);
                            _6760 = cos(_6758);
                            _6763 = (_6760 * _6622) - (_6759 * _6630);
                            _6766 = (_6760 * _6630) + (_6759 * _6622);
                            if (_6668) {
                              _6768 = 0.0f;
                              _6769 = 1.0f;
                              _6770 = _6745;
                              _6771 = _6665;
                              _6772 = _6763;
                              _6773 = _6751;
                              _6774 = _6766;
                              _6794 = _6769;
                              _6795 = _6770;
                              _6796 = _6771;
                              _6797 = _6772;
                              _6798 = _6773;
                              _6799 = _6774;
                              _6800 = max(_6768, ((_6632 * 2.0f) + -1.0f));
                            } else {
                              _6779 = _6745;
                              _6780 = _6763;
                              _6781 = _6751;
                              _6782 = _6766;
                              _6783 = _6780 * 2.0f;
                              _6784 = _6781 * 2.0f;
                              _6785 = _6782 * 2.0f;
                              _6794 = 1.0f;
                              _6795 = _6779;
                              _6796 = _6665;
                              _6797 = _6780;
                              _6798 = _6781;
                              _6799 = _6782;
                              _6800 = (sqrt(((_6784 * _6784) + (_6783 * _6783)) + (_6785 * _6785)) + -1.0f);
                            }
                          } else {
                            if (_6668) {
                              _6672 = saturate(_6626 + 0.5f);  // [sem: expr_sat]
                              _6678 = max(_6615, 0.0001f);
                              _6681 = ((max(_6616, 0.0001f) - _6678) * exp2(log2(_6672) * max(_6617, 0.0001f))) + _6678;
                              _6683 = atan(_6630 / _6622);
                              _6686 = (_6622 < 0.0f);
                              _6687 = (_6622 == 0.0f);
                              _6688 = (_6630 >= 0.0f);
                              _6689 = (_6630 < 0.0f);
                              _6699 = max(((float)((uint)((uint)(_6594)))), 1.0f);
                              _6700 = _6672 * _6598;
                              _6711 = _6681 * _6591;
                              _6713 = max((_6681 - _6711), 0.0f);
                              _6714 = _6661 - _6713;
                              _6715 = _6713 * (acos(min(max(cos(((((_6700 * -6.2831855f) - _6666) + select((_6687 && _6688), 1.5707964f, select((_6687 && _6689), -1.5707964f, select((_6686 && _6689), (_6683 + -3.1415927f), select((_6686 && _6688), (_6683 + 3.1415927f), _6683))))) * _6699) + _6601), -1.0f), 1.0f)) / _6699);
                              _6720 = _6661 - _6681;
                              _6729 = saturate(1.0f - (_6661 / _6681));  // [sem: expr_sat]
                              _6732 = ((_6729 + _6700) * _6596) - _6666;
                              _6733 = sin(_6732);
                              _6734 = cos(_6732);
                              _6768 = ((saturate(_6599) * (((-0.0f - _6720) - _6711) + sqrt((_6714 * _6714) + (_6715 * _6715)))) + _6720);
                              _6769 = _6681;
                              _6770 = 0.0f;
                              _6771 = _6729;
                              _6772 = ((_6734 * _6622) - (_6733 * _6630));
                              _6773 = _6626;
                              _6774 = ((_6734 * _6630) + (_6733 * _6622));
                              _6794 = _6769;
                              _6795 = _6770;
                              _6796 = _6771;
                              _6797 = _6772;
                              _6798 = _6773;
                              _6799 = _6774;
                              _6800 = max(_6768, ((_6632 * 2.0f) + -1.0f));
                            } else {
                              _6779 = 0.0f;
                              _6780 = _6622;
                              _6781 = _6626;
                              _6782 = _6630;
                              _6783 = _6780 * 2.0f;
                              _6784 = _6781 * 2.0f;
                              _6785 = _6782 * 2.0f;
                              _6794 = 1.0f;
                              _6795 = _6779;
                              _6796 = _6665;
                              _6797 = _6780;
                              _6798 = _6781;
                              _6799 = _6782;
                              _6800 = (sqrt(((_6784 * _6784) + (_6783 * _6783)) + (_6785 * _6785)) + -1.0f);
                            }
                          }
                          if (_6584 > 0.0f) {
                            _6803 = _time.x * _6607;
                            _6807 = max(_6583, 0.0001f);
                            _6825 = (_6800 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_6803 * _6611) + _6585) + (_6807 * _6797)), (((_6803 * _6612) + _6586) + (_6807 * _6798)), (((_6803 * _6613) + _6590) + (_6807 * _6799))), 0.0f)).x) + -0.5f) * _6584));
                          } else {
                            _6825 = _6800;
                          }
                          if (_6667 && (_6599 > 0.0f)) {
                            _6830 = atan(_6630 / _6622);
                            _6833 = (_6622 < 0.0f);
                            _6834 = (_6622 == 0.0f);
                            _6835 = (_6630 >= 0.0f);
                            _6836 = (_6630 < 0.0f);
                            _6858 = (_6825 - (((_6599 * 0.5f) * _6796) * cos(((((_6661 * _6598) - _6666) + select((_6834 && _6835), 1.5707964f, select((_6834 && _6836), -1.5707964f, select((_6833 && _6836), (_6830 + -3.1415927f), select((_6833 && _6835), (_6830 + 3.1415927f), _6830))))) * max(((float)((uint)((uint)(_6594)))), 1.0f)) + _6601)));
                          } else {
                            _6858 = _6825;
                          }
                          if (_6668 && (_6618 > 0.0f)) {
                            _6866 = max(_6858, ((_6794 * _6618) - _6661));
                          } else {
                            _6866 = _6858;
                          }
                          _6868 = max(_6581, 0.0001f);
                          _6874 = saturate((((_6580 - (_6795 * _6606)) + _6866) + _6868) / (_6868 * 2.0f));  // [sem: expr_sat]
                          _6879 = 1.0f - ((_6874 * _6874) * (3.0f - (_6874 * 2.0f)));
                          if (!((_6879 >= 1.0f) || ((_5867 || (_6589 <= 0.0f)) || (_6879 <= 0.0f)))) {
                            _6887 = _time.x * _6608;
                            _6891 = max(_6588, 0.0001f);
                            // [sem: expr_sat]
                            _6915 = saturate(_6879 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_6887 * _6611) + _6585) + (_6891 * _6797)), (((_6887 * _6612) + _6586) + (_6891 * _6798)), (((_6887 * _6613) + _6590) + (_6891 * _6799))), 0.0f)).x) * _6589) * saturate(1.0f - abs((_6879 * 2.0f) + -1.0f))));
                          } else {
                            _6915 = _6879;  // [sem: expr_sat]
                          }
                          _6920 = (((_6652 * _6579) * _6915) + _6556);
                        } else {
                          _6920 = _6556;
                        }
                      } else {
                        _6920 = _6556;
                      }
                    } else {
                      _6920 = _6556;
                    }
                    _6921 = (uint)((uint)(_6557)) + (uint)(1);
                    if ((uint)_6921 < (uint)_cloudDensityVolumeInfo.x) {
                      _6556 = _6920;
                      _6557 = _6921;
                      continue;
                    }
                    while(true) {
                      _6926 = saturate(_6920);  // [sem: _6920_sat]
                      break;
                    }
                    break;
                  }
                } else {
                  _6926 = 0.0f;  // [sem: _6920_sat]
                }
                _6933 = max(_5091, (_5850 * _distanceScale));
                _6934 = ((_distanceScale * 20.0f) * (saturate(_6926 + (_6547 * _6537)) + saturate(_6408 + (_6030 * _6018))));
                break;
              }
            } else {
              _6933 = _5091;
              _6934 = ((log2(max(_5087, 0.5f)) * 0.6931472f) / _5090);
            }
            _6935 = dot(float3(_4342, _4343, _4344), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z));
            _6939 = min(max(_4418, 16.0f), (_atmosphereThickness + -16.0f));
            _6947 = max(_6939, 0.0f);
            _6956 = (-0.0f - sqrt(((_earthRadius * 2.0f) + _6947) * _6947)) / (_earthRadius + _6947);
            if (_6935 > _6956) {
              _6979 = ((exp2(log2(saturate((_6935 - _6956) / (1.0f - _6956))) * 0.2f) * 0.4921875f) + 0.50390625f);
            } else {
              _6979 = ((exp2(log2(saturate((_6956 - _6935) / (_6956 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
            }
            // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
            _6984 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_6939 + -16.0f) / (_atmosphereThickness + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _6979), 0.0f);
            _6995 = ((_4428 + _4196) * 12.5f) + _4192;
            _6996 = ((_4429 + _4197) * 12.5f) + _4193;
            _6997 = ((_4334 + _4198) * 12.5f) + _4210;
            _6998 = ((_5015 + _4199) * 12.5f) + _4195;
            _6999 = _6998 + _6997;
            _7000 = _6984.x + _6995;
            _7007 = (float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 16) & 255)));
            _7010 = (float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 8) & 255)));
            _7012 = (float)((uint)((uint)(_rayleighScatteringColor & 255)));
            _7019 = _mieAerosolDensity * 2e-05f;
            _7020 = _7019 * (_mieAerosolAbsorption + 1.0f);
            _7030 = _cloudScatteringCoefficient / _distanceScale;
            // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
            // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
            _7032 = (_7007 * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_1);
            _7034 = (_7030 * (_6933 + _6999)) + (_7020 * (_6984.y + _6996));
            _7036 = (_7010 * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_2);
            _7039 = (_7012 * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_3);
            // RenoDX: <<< [Patch: SkySpectralOzone]
            _7045 = exp2(((_7032 * _7000) + _7034) * -1.442695f);
            _7046 = exp2(((_7036 * _7000) + _7034) * -1.442695f);
            _7047 = exp2(((_7039 * _7000) + _7034) * -1.442695f);
            // RenoDX: >>> [Patch: DawnDuskCloudReddening] [Version: 1.13.00]
            // Description: At cloud-dense ray-march steps during dawn/dusk, attenuates the green/blue
            //              transmittance channels (branchless *= below; red untouched) so sunrise and
            //              sunset clouds redden the way long-path Rayleigh-filtered sunlight should,
            //              vanilla computes extinction uniformly across cloud and clear air, so clouds
            //              never warm at the horizon. CloudReddeningFactor (sky_weather_common.hlsli)
            //              returns identity 1.0 unless ALL of the following hold (there is no dedicated
            //              cloud-reddening toggle): (1) CUSTOM_WEATHER_EDITING resolves to 1, defined
            //              in shared.h as runtime Ray Reconstruction detection (RR_ENABLED) AND the
            //              CustomWeatherEditing flag bit (UI "Dynamic Dawn/Dusk Hues", default On
            //              per the addon.cpp settings list, inert without RR); (2) the step's cloud
            //              optical depth argument is > 0; (3) _dawnDuskFactor > 0, requiring
            //              DAWN_DUSK_IMPROVEMENTS (UI "Dawn/Dusk Improvements", default On) and
            //              sun elevation inside the -0.17..0.26 rad window; (4) the rolled weather
            //              preset's cloudReddening column > 0 (strength comes from that column). The saturating
            //              curve plateaus at 0.65x G/B for thick clouds instead of going black. If any
            //              condition fails the factor is exactly 1.0 and the multiplies are bit-exact
            //              no-ops.
            // [CLOUD_REDDENING] boost G/B extinction at cloud-dense steps
            float _cloudRedFactor4 = CloudReddeningFactor((_7030 * (_6933 + _6999)), _dawnDuskFactor, false);
            _7045 *= 1.f;                // R unchanged
            _7046 *= _cloudRedFactor4;   // G attenuated
            _7047 *= _cloudRedFactor4;   // B attenuated
            // RenoDX: <<< [Patch: DawnDuskCloudReddening]
            _7060 = ((_7046 * 0.33951f) + (_7045 * 0.61312f)) + (_7047 * 0.04737f);
            _7061 = ((_7046 * 0.91636f) + (_7045 * 0.0702f)) + (_7047 * 0.01345f);
            _7062 = ((_7046 * 0.10958f) + (_7045 * 0.02062f)) + (_7047 * 0.8698f);
            _7063 = _7060 * _4429;
            _7064 = _7061 * _4429;
            _7065 = _7062 * _4429;
            _7066 = _7030 * _distanceScale;
            _7078 = (1.0f - exp2((_7066 * -288.539f) * _5015)) * _5015;
            _7082 = _193 * 0.059683103f;
            _7087 = _miePhaseConst * _miePhaseConst;
            _7106 = ((_mieAerosolDensity * 1.5915493e-06f) * (((1.0f - _7087) * 3.0f) / ((_7087 + 2.0f) * 2.0f))) * (_193 / exp2(log2((_7087 + 1.0f) - (_miePhaseConst * _195)) * 1.5f));
            _7115 = exp2(log2(1.0f - exp2((_7066 * -14.42695f) * _4334)) * 1.25f) * ((_203 * 64.0f) * _4334);
            // RenoDX: >>> [Patch: DawnDuskImprovements] [Version: 1.13.00]
            // Description: Companion copies of the sun Henyey-Greenstein phase terms computed with the
            //              dawn/dusk-boosted g (see the [Patch: DawnDuskImprovements] setup block near
            //              the top of main): the sun in-scatter path consumes the *b companions for a
            //              stronger forward-scatter lobe around the low sun, while the moon HG keeps
            //              the vanilla variables. When Dawn/Dusk Improvements is Off (or the sun is
            //              outside the dawn/dusk window) _boostedMieG equals the vanilla
            //              _miePhaseConst, so the companions are bit-identical to the vanilla terms
            //              they mirror.
            // [DAWN_DUSK] Sun HG uses boosted g - vanilla _7087/_7106 kept for reference
            float _7079b = _7087;
            float _7098b = _7106;
            [branch]
            if (DAWN_DUSK_IMPROVEMENTS == 1.f) {
              _7079b = _boostedMieG * _boostedMieG;
              _7098b = ((_mieAerosolDensity * 1.591549334989395e-06f) * (((1.0f - _7079b) * 3.0f) / ((_7079b + 2.0f) * 2.0f))) * (_193 / exp2(log2((_7079b + 1.0f) - (_boostedMieG * _195)) * 1.5f));
            }
            // RenoDX: <<< [Patch: DawnDuskImprovements]
            _7123 = _221 * 2.0f;
            _7124 = _volumeFogScatterColor.x * (_7078 * _7060);
            _7126 = _volumeFogScatterColor.y * (_7078 * _7061);
            _7128 = _volumeFogScatterColor.z * (_7078 * _7062);
            _7136 = _mieAerosolDensity * 0.00049999997f;
            _7140 = _221 * 50.0f;
            _7161 = (_7030 * (_6934 + _6999)) + (_7020 * _6996);
            _7170 = exp2(((_7032 * _6995) + _7161) * -1.442695f);
            _7171 = exp2(((_7036 * _6995) + _7161) * -1.442695f);
            _7172 = exp2(((_7039 * _6995) + _7161) * -1.442695f);
            // RenoDX: >>> [Patch: DawnDuskCloudReddening] [Version: 1.13.00]
            // Description: At cloud-dense ray-march steps during dawn/dusk, attenuates the green/blue
            //              transmittance channels (branchless *= below; red untouched) so sunrise and
            //              sunset clouds redden the way long-path Rayleigh-filtered sunlight should,
            //              vanilla computes extinction uniformly across cloud and clear air, so clouds
            //              never warm at the horizon. CloudReddeningFactor (sky_weather_common.hlsli)
            //              returns identity 1.0 unless ALL of the following hold (there is no dedicated
            //              cloud-reddening toggle): (1) CUSTOM_WEATHER_EDITING resolves to 1, defined
            //              in shared.h as runtime Ray Reconstruction detection (RR_ENABLED) AND the
            //              CustomWeatherEditing flag bit (UI "Dynamic Dawn/Dusk Hues", default On
            //              per the addon.cpp settings list, inert without RR); (2) the step's cloud
            //              optical depth argument is > 0; (3) _dawnDuskFactor > 0, requiring
            //              DAWN_DUSK_IMPROVEMENTS (UI "Dawn/Dusk Improvements", default On) and
            //              sun elevation inside the -0.17..0.26 rad window; (4) the rolled weather
            //              preset's cloudReddening column > 0 (strength comes from that column). The saturating
            //              curve plateaus at 0.65x G/B for thick clouds instead of going black. If any
            //              condition fails the factor is exactly 1.0 and the multiplies are bit-exact
            //              no-ops.
            // [CLOUD_REDDENING] boost G/B extinction at cloud-dense steps
            float _cloudRedFactor5 = CloudReddeningFactor((_7030 * (_6934 + _6999)), _dawnDuskFactor, false);
            _7170 *= 1.f;                // R unchanged
            _7171 *= _cloudRedFactor5;   // G attenuated
            _7172 *= _cloudRedFactor5;   // B attenuated
            // RenoDX: <<< [Patch: DawnDuskCloudReddening]
            _7189 = (((_7171 * 0.33951f) + (_7170 * 0.61312f)) + (_7172 * 0.04737f)) * _4411;
            _7190 = (((_7171 * 0.91636f) + (_7170 * 0.0702f)) + (_7172 * 0.01345f)) * _4412;
            _7191 = (((_7171 * 0.10958f) + (_7170 * 0.02062f)) + (_7172 * 0.8698f)) * _4413;
            _7192 = _4429 * _7019;
            _7196 = _7030 * (_5015 + _4334);
            _7203 = _4428 * 4.901961e-06f;
            // RenoDX: >>> [Patch: SkySpectralRayleigh] [Version: 1.16.00]
            // Description: Selects which matrix converts this region's sun Rayleigh in-scatter
            //              radiance into the working space. The row carries two Rayleigh terms:
            //              a gather term against the view-path transmittance triple
            //              (_7170/_7171/_7172), weighted by that row's multi-gather channel
            //              (_4411/_4412/_4413), and a single-scatter term against the step
            //              transmittance triple (_7045/_7046/_7047) carrying the sun Rayleigh
            //              phase _7082. Both convert per wavelength through
            //              SKY_SPECTRAL_TO_WORKING when enabled; the density carrier _7203 rides
            //              through as the macro's phase argument, which preserves this region's
            //              scale because its betas are the raw packed ints. Beta stays native, so
            //              extinction and ozone are untouched, and the Mie, cloud and volume-fog
            //              terms of the same accumulator keep the vanilla matrix. Each Off arm is
            //              the complete native expression.
            float _rndx_sky_ray_r2_x = SKY_SCATTERING
              ? ((_4411 * SKY_RAY_INSCATTER(0, _7170, _7171, _7172, _7007, _7010, _7012, _7203)) + SKY_RAY_INSCATTER(0, _7045, _7046, _7047, _7007, _7010, _7012, (_7203 * _7082)))
              : ((_7203 * _7007) * (_7189 + (_7060 * _7082)));
            float _rndx_sky_ray_r2_y = SKY_SCATTERING
              ? ((_4412 * SKY_RAY_INSCATTER(1, _7170, _7171, _7172, _7007, _7010, _7012, _7203)) + SKY_RAY_INSCATTER(1, _7045, _7046, _7047, _7007, _7010, _7012, (_7203 * _7082)))
              : ((_7203 * _7010) * (_7190 + (_7061 * _7082)));
            float _rndx_sky_ray_r2_z = SKY_SCATTERING
              ? ((_4413 * SKY_RAY_INSCATTER(2, _7170, _7171, _7172, _7007, _7010, _7012, _7203)) + SKY_RAY_INSCATTER(2, _7045, _7046, _7047, _7007, _7010, _7012, (_7203 * _7082)))
              : ((_7203 * _7012) * (_7191 + (_7062 * _7082)));
            // RenoDX: <<< [Patch: SkySpectralRayleigh]
            // RenoDX: >>> [Patch: DawnDuskImprovements] [Version: 1.13.00]
            // Description: Routes only the positive sun-Mie term in the recovered RGB accumulation cluster through the existing boosted phase companion; every other native term remains unchanged.
            _7232 = ((((_precomputedAmbients[48].x) * ((_7124 * _7140) + (_7063 * _7136))) + _4189) + ((_rndx_sky_ray_r2_x + (((((_7098b * _7063) * _mieScatterColor.x) + (((_7124 * _7123) + (_7115 * _7060)) * _7030)) + (_7189 * ((_mieScatterColor.x * _7192) + _7196))) * 25.0f)) * _precomputedAmbient7.y));
            _7233 = ((((_precomputedAmbients[48].y) * ((_7126 * _7140) + (_7064 * _7136))) + _4190) + ((_rndx_sky_ray_r2_y + (((((_7098b * _7064) * _mieScatterColor.y) + (((_7126 * _7123) + (_7115 * _7061)) * _7030)) + (_7190 * ((_mieScatterColor.y * _7192) + _7196))) * 25.0f)) * _precomputedAmbient7.y));
            _7234 = ((((_precomputedAmbients[48].z) * ((_7128 * _7140) + (_7065 * _7136))) + _4191) + ((_rndx_sky_ray_r2_z + (((((_7098b * _7065) * _mieScatterColor.z) + (((_7128 * _7123) + (_7115 * _7062)) * _7030)) + (_7191 * ((_mieScatterColor.z * _7192) + _7196))) * 25.0f)) * _precomputedAmbient7.y));
            // RenoDX: <<< [Patch: DawnDuskImprovements]
            _7235 = _6995;
            _7236 = _6996;
            _7237 = _6997;
            _7238 = _6998;
            _7239 = _404;
            _7240 = _405;
            _7241 = _406;
            _7242 = _392;
          } else {
            _7232 = _4189;
            _7233 = _4190;
            _7234 = _4191;
            _7235 = _4192;
            _7236 = _4193;
            _7237 = _4210;
            _7238 = _4195;
            _7239 = _404;
            _7240 = _405;
            _7241 = _406;
            _7242 = _392;
          }
          _7656 = _7242;
          _7657 = _7235;
          _7658 = _7236;
          _7659 = _7237;
          _7660 = _7238;
          _7661 = _7232;
          _7662 = _7233;
          _7663 = _7234;
          _7664 = 1.0f;
          _7665 = 1.0f;
          _7666 = 1.0f;
          _7667 = 0.0f;
          _7668 = 0.0f;
          _7669 = 0.0f;
        } else {
          _7244 = _392;
          _7245 = _404;
          _7246 = _405;
          _7247 = _406;
          _7248 = _4192;
          _7249 = _4193;
          _7250 = _4210;
          _7251 = _4195;
          _7252 = _4189;
          _7253 = _4190;
          _7254 = _4191;
          if (_224 < _124) {
            _7260 = _viewPos.x + (_125 * _124);
            _7261 = _viewPos.y + (_126 * _124);
            _7262 = _viewPos.z + (_127 * _124);
            _7269 = _earthRadius + _7246;
            _7275 = sqrt(((_7247 * _7247) + (_7245 * _7245)) + (_7269 * _7269));
            _7276 = _7245 / _7275;
            _7277 = _7269 / _7275;
            _7278 = _7247 / _7275;
            _7281 = dot(float3(_7276, _7277, _7278), float3(_125, _126, _127));
            _7283 = dot(float3(_125, _126, _127), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z));
            _7286 = _atmosphereThickness + -16.0f;
            _7288 = min(max(max((_7275 - _earthRadius), 0.01f), 16.0f), _7286);
            _7290 = _atmosphereThickness + -32.0f;
            _7296 = max(_7288, 0.0f);
            _7297 = _earthRadius * 2.0f;
            _7303 = (-0.0f - sqrt((_7296 + _7297) * _7296)) / (_7296 + _earthRadius);
            if (_7281 > _7303) {
              _7326 = ((exp2(log2(saturate((_7281 - _7303) / (1.0f - _7303))) * 0.2f) * 0.4921875f) + 0.50390625f);
            } else {
              _7326 = ((exp2(log2(saturate((_7303 - _7281) / (_7303 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
            }
            _7328 = (exp2(log2(saturate((_7288 + -16.0f) / _7290)) * 0.5f) * 0.96875f) + 0.015625f;
            _7333 = (1.0f - exp2(-1.1541561f - (dot(float3(_7276, _7277, _7278), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z)) * 4.039546f))) * 1.0280913f;
            // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
            _7336 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_7328, _7326, _7333), 0.0f);
            // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
            _7341 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_7328, _7326, _7333), 0.0f);
            _7348 = (_7283 * _7283) + 1.0f;
            _7349 = _7348 * 0.059683103f;
            _7353 = _miePhaseConst * _miePhaseConst;
            _7368 = ((((1.0f - _7353) * 3.0f) / ((_7353 + 2.0f) * 2.0f)) * 0.07957747f) * (_7348 / exp2(log2((_7353 + 1.0f) - ((_7283 * 2.0f) * _miePhaseConst)) * 1.5f));
            // RenoDX: >>> [Patch: DawnDuskImprovements] [Version: 1.13.00]
            // Description: Initializes the companion from the exact adjacent native phase and overwrites it with the boosted-g formula only when Dawn/Dusk Improvements is enabled.
            float _rndx_sky_mie_phase_b_1 = _7368;
            [branch]
            if (DAWN_DUSK_IMPROVEMENTS == 1.f) {
              _rndx_sky_mie_phase_b_1 = ((((1.0f - (_boostedMieG * _boostedMieG)) * 3.0f) / (((_boostedMieG * _boostedMieG) + 2.0f) * 2.0f)) * 0.07957747f) * (_7348 / exp2(log2(((_boostedMieG * _boostedMieG) + 1.0f) - ((_7283 * 2.0f) * _boostedMieG)) * 1.5f));
            }
            // RenoDX: <<< [Patch: DawnDuskImprovements]
            // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
            _7373 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_7328, _7326, _7333), 0.0f);
            // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
            _7378 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_7328, _7326, _7333), 0.0f);
            _7382 = _earthRadius + _7261;
            _7388 = sqrt(((_7262 * _7262) + (_7260 * _7260)) + (_7382 * _7382));
            _7389 = _7260 / _7388;
            _7390 = _7382 / _7388;
            _7391 = _7262 / _7388;
            _7394 = dot(float3(_7389, _7390, _7391), float3(_125, _126, _127));
            _7397 = min(max(max((_7388 - _earthRadius), 0.01f), 16.0f), _7286);
            _7404 = max(_7397, 0.0f);
            _7410 = (-0.0f - sqrt((_7404 + _7297) * _7404)) / (_7404 + _earthRadius);
            if (_7394 > _7410) {
              _7433 = ((exp2(log2(saturate((_7394 - _7410) / (1.0f - _7410))) * 0.2f) * 0.4921875f) + 0.50390625f);
            } else {
              _7433 = ((exp2(log2(saturate((_7410 - _7394) / (_7410 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
            }
            _7435 = (exp2(log2(saturate((_7397 + -16.0f) / _7290)) * 0.5f) * 0.96875f) + 0.015625f;
            _7440 = (1.0f - exp2(-1.1541561f - (dot(float3(_7389, _7390, _7391), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z)) * 4.039546f))) * 1.0280913f;
            // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
            _7441 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_7435, _7433, _7440), 0.0f);
            // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
            _7445 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_7435, _7433, _7440), 0.0f);
            // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
            _7455 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_7435, _7433, _7440), 0.0f);
            // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
            _7459 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_7435, _7433, _7440), 0.0f);
            _7472 = dot(float3(_7245, _7269, _7247), float3(_125, _126, _127));
            _7473 = _7472 / _7275;
            _7474 = _7245 - _7260;
            _7475 = _7246 - _7261;
            _7476 = _7247 - _7262;
            _7482 = sqrt(((_7475 * _7475) + (_7474 * _7474)) + (_7476 * _7476));
            _7489 = sqrt((0.5f / _rayleighScaledHeight) * _7275);
            _7490 = sqrt((0.5f / _mieScaledHeight) * _7275);
            _7492 = (_7482 + _7472) / _7275;
            _7493 = _7489 * _7473;
            _7494 = _7492 * _7489;
            _7495 = _7490 * _7473;
            _7496 = _7492 * _7490;
            _7517 = (float)((int)((int)((int)(uint)((int)(_7493 > 0.0f))) - (int)((int)(uint)((int)(_7493 < 0.0f)))));
            _7518 = (float)((int)((int)((int)(uint)((int)(_7494 > 0.0f))) - (int)((int)(uint)((int)(_7494 < 0.0f)))));
            _7519 = (float)((int)((int)((int)(uint)((int)(_7495 > 0.0f))) - (int)((int)(uint)((int)(_7495 < 0.0f)))));
            _7520 = (float)((int)((int)((int)(uint)((int)(_7496 > 0.0f))) - (int)((int)(uint)((int)(_7496 < 0.0f)))));
            _7521 = _7493 * _7493;
            _7522 = _7495 * _7495;
            if (_7518 > _7517) {
              _7528 = exp2(_7521 * 1.442695f);
            } else {
              _7528 = 0.0f;
            }
            if (_7520 > _7519) {
              _7534 = exp2(_7522 * 1.442695f);
            } else {
              _7534 = 0.0f;
            }
            _7565 = -0.0f - _7482;
            _7571 = ((_7482 / (_7275 * 2.0f)) + _7473) * 1.442695f;
            _7578 = _7275 * 6.2831f;
            _7583 = _earthRadius - _7275;
            _7595 = (exp2((_7583 / _rayleighScaledHeight) * 1.442695f) * sqrt(_rayleighScaledHeight * _7578)) * (dot(float2((_7517 / (sqrt((_7521 * 1.52f) + 4.0f) + (abs(_7493) * 2.3193f))), (exp2(_7571 * (_7565 / _rayleighScaledHeight)) * (_7518 / (sqrt(((_7494 * _7494) * 1.52f) + 4.0f) + (abs(_7494) * 2.3193f))))), float2(1.0f, -1.0f)) + _7528);
            _7616 = ((((_mieAerosolDensity * 2e-05f) * (_mieAerosolAbsorption + 1.0f)) * sqrt(_mieScaledHeight * _7578)) * exp2((_7583 / _mieScaledHeight) * 1.442695f)) * (dot(float2((_7519 / (sqrt((_7522 * 1.52f) + 4.0f) + (abs(_7495) * 2.3193f))), (exp2(_7571 * (_7565 / _mieScaledHeight)) * (_7520 / (sqrt(((_7496 * _7496) * 1.52f) + 4.0f) + (abs(_7496) * 2.3193f))))), float2(1.0f, -1.0f)) + _7534);
            // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
            // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
            _7634 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 16) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_1)) * _7595) + _7616) * -1.442695f);
            _7635 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 8) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_2)) * _7595) + _7616) * -1.442695f);
            _7636 = exp2(((((((float)((uint)((uint)(_rayleighScatteringColor & 255)))) * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_3)) * _7595) + _7616) * -1.442695f);
            // RenoDX: <<< [Patch: SkySpectralOzone]
            _7656 = _7244;
            _7657 = _7248;
            _7658 = _7249;
            _7659 = _7250;
            _7660 = _7251;
            _7661 = _7252;
            _7662 = _7253;
            _7663 = _7254;
            _7664 = _7634;
            _7665 = _7635;
            _7666 = _7636;
            // RenoDX: >>> [Patch: DawnDuskImprovements] [Version: 1.13.00]
            // Description: Substitutes the boosted phase companion only in each positive sun single-scatter term; the second native phase occurrence in the subtracted occlusion term is intentionally preserved.
            _7667 = max(0.0f, (((((_rndx_sky_mie_phase_b_1 * _7341.x) + (_7336.x * _7349)) + _7373.x) + _7378.x) - (_7634 * ((((_7445.x * _7368) + (_7441.x * _7349)) + _7455.x) + _7459.x))));
            _7668 = max(0.0f, (((((_rndx_sky_mie_phase_b_1 * _7341.y) + (_7336.y * _7349)) + _7373.y) + _7378.y) - (_7635 * ((((_7445.y * _7368) + (_7441.y * _7349)) + _7455.y) + _7459.y))));
            _7669 = max(0.0f, (((((_rndx_sky_mie_phase_b_1 * _7341.z) + (_7336.z * _7349)) + _7373.z) + _7378.z) - (_7636 * ((((_7445.z * _7368) + (_7441.z * _7349)) + _7455.z) + _7459.z))));
            // RenoDX: <<< [Patch: DawnDuskImprovements]
          } else {
            _7656 = _7244;
            _7657 = _7248;
            _7658 = _7249;
            _7659 = _7250;
            _7660 = _7251;
            _7661 = _7252;
            _7662 = _7253;
            _7663 = _7254;
            _7664 = 1.0f;
            _7665 = 1.0f;
            _7666 = 1.0f;
            _7667 = 0.0f;
            _7668 = 0.0f;
            _7669 = 0.0f;
          }
        }
        break;
      }
    } else {
      _7232 = 0.0f;
      _7233 = 0.0f;
      _7234 = 0.0f;
      _7235 = 0.0f;
      _7236 = 0.0f;
      _7237 = 0.0f;
      _7238 = 0.0f;
      _7239 = _viewPos.x;
      _7240 = _viewPos.y;
      _7241 = _viewPos.z;
      _7242 = 0.0f;
      if (!_141) {
        _7244 = _7242;
        _7245 = _7239;
        _7246 = _7240;
        _7247 = _7241;
        _7248 = _7235;
        _7249 = _7236;
        _7250 = _7237;
        _7251 = _7238;
        _7252 = _7232;
        _7253 = _7233;
        _7254 = _7234;
        if (_224 < _124) {
          _7260 = _viewPos.x + (_125 * _124);
          _7261 = _viewPos.y + (_126 * _124);
          _7262 = _viewPos.z + (_127 * _124);
          _7269 = _earthRadius + _7246;
          _7275 = sqrt(((_7247 * _7247) + (_7245 * _7245)) + (_7269 * _7269));
          _7276 = _7245 / _7275;
          _7277 = _7269 / _7275;
          _7278 = _7247 / _7275;
          _7281 = dot(float3(_7276, _7277, _7278), float3(_125, _126, _127));
          _7283 = dot(float3(_125, _126, _127), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z));
          _7286 = _atmosphereThickness + -16.0f;
          _7288 = min(max(max((_7275 - _earthRadius), 0.01f), 16.0f), _7286);
          _7290 = _atmosphereThickness + -32.0f;
          _7296 = max(_7288, 0.0f);
          _7297 = _earthRadius * 2.0f;
          _7303 = (-0.0f - sqrt((_7296 + _7297) * _7296)) / (_7296 + _earthRadius);
          if (_7281 > _7303) {
            _7326 = ((exp2(log2(saturate((_7281 - _7303) / (1.0f - _7303))) * 0.2f) * 0.4921875f) + 0.50390625f);
          } else {
            _7326 = ((exp2(log2(saturate((_7303 - _7281) / (_7303 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          }
          _7328 = (exp2(log2(saturate((_7288 + -16.0f) / _7290)) * 0.5f) * 0.96875f) + 0.015625f;
          _7333 = (1.0f - exp2(-1.1541561f - (dot(float3(_7276, _7277, _7278), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z)) * 4.039546f))) * 1.0280913f;
          // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
          _7336 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_7328, _7326, _7333), 0.0f);
          // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
          _7341 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_7328, _7326, _7333), 0.0f);
          _7348 = (_7283 * _7283) + 1.0f;
          _7349 = _7348 * 0.059683103f;
          _7353 = _miePhaseConst * _miePhaseConst;
          _7368 = ((((1.0f - _7353) * 3.0f) / ((_7353 + 2.0f) * 2.0f)) * 0.07957747f) * (_7348 / exp2(log2((_7353 + 1.0f) - ((_7283 * 2.0f) * _miePhaseConst)) * 1.5f));
          // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
          _7373 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_7328, _7326, _7333), 0.0f);
          // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
          _7378 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_7328, _7326, _7333), 0.0f);
          _7382 = _earthRadius + _7261;
          _7388 = sqrt(((_7262 * _7262) + (_7260 * _7260)) + (_7382 * _7382));
          _7389 = _7260 / _7388;
          _7390 = _7382 / _7388;
          _7391 = _7262 / _7388;
          _7394 = dot(float3(_7389, _7390, _7391), float3(_125, _126, _127));
          _7397 = min(max(max((_7388 - _earthRadius), 0.01f), 16.0f), _7286);
          _7404 = max(_7397, 0.0f);
          _7410 = (-0.0f - sqrt((_7404 + _7297) * _7404)) / (_7404 + _earthRadius);
          if (_7394 > _7410) {
            _7433 = ((exp2(log2(saturate((_7394 - _7410) / (1.0f - _7410))) * 0.2f) * 0.4921875f) + 0.50390625f);
          } else {
            _7433 = ((exp2(log2(saturate((_7410 - _7394) / (_7410 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          }
          _7435 = (exp2(log2(saturate((_7397 + -16.0f) / _7290)) * 0.5f) * 0.96875f) + 0.015625f;
          _7440 = (1.0f - exp2(-1.1541561f - (dot(float3(_7389, _7390, _7391), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z)) * 4.039546f))) * 1.0280913f;
          // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
          _7441 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_7435, _7433, _7440), 0.0f);
          // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
          _7445 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_7435, _7433, _7440), 0.0f);
          // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
          _7455 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_7435, _7433, _7440), 0.0f);
          // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
          _7459 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_7435, _7433, _7440), 0.0f);
          _7472 = dot(float3(_7245, _7269, _7247), float3(_125, _126, _127));
          _7473 = _7472 / _7275;
          _7474 = _7245 - _7260;
          _7475 = _7246 - _7261;
          _7476 = _7247 - _7262;
          _7482 = sqrt(((_7475 * _7475) + (_7474 * _7474)) + (_7476 * _7476));
          _7489 = sqrt((0.5f / _rayleighScaledHeight) * _7275);
          _7490 = sqrt((0.5f / _mieScaledHeight) * _7275);
          _7492 = (_7482 + _7472) / _7275;
          _7493 = _7489 * _7473;
          _7494 = _7492 * _7489;
          _7495 = _7490 * _7473;
          _7496 = _7492 * _7490;
          _7517 = (float)((int)((int)((int)(uint)((int)(_7493 > 0.0f))) - (int)((int)(uint)((int)(_7493 < 0.0f)))));
          _7518 = (float)((int)((int)((int)(uint)((int)(_7494 > 0.0f))) - (int)((int)(uint)((int)(_7494 < 0.0f)))));
          _7519 = (float)((int)((int)((int)(uint)((int)(_7495 > 0.0f))) - (int)((int)(uint)((int)(_7495 < 0.0f)))));
          _7520 = (float)((int)((int)((int)(uint)((int)(_7496 > 0.0f))) - (int)((int)(uint)((int)(_7496 < 0.0f)))));
          _7521 = _7493 * _7493;
          _7522 = _7495 * _7495;
          if (_7518 > _7517) {
            _7528 = exp2(_7521 * 1.442695f);
          } else {
            _7528 = 0.0f;
          }
          if (_7520 > _7519) {
            _7534 = exp2(_7522 * 1.442695f);
          } else {
            _7534 = 0.0f;
          }
          _7565 = -0.0f - _7482;
          _7571 = ((_7482 / (_7275 * 2.0f)) + _7473) * 1.442695f;
          _7578 = _7275 * 6.2831f;
          _7583 = _earthRadius - _7275;
          _7595 = (exp2((_7583 / _rayleighScaledHeight) * 1.442695f) * sqrt(_rayleighScaledHeight * _7578)) * (dot(float2((_7517 / (sqrt((_7521 * 1.52f) + 4.0f) + (abs(_7493) * 2.3193f))), (exp2(_7571 * (_7565 / _rayleighScaledHeight)) * (_7518 / (sqrt(((_7494 * _7494) * 1.52f) + 4.0f) + (abs(_7494) * 2.3193f))))), float2(1.0f, -1.0f)) + _7528);
          _7616 = ((((_mieAerosolDensity * 2e-05f) * (_mieAerosolAbsorption + 1.0f)) * sqrt(_mieScaledHeight * _7578)) * exp2((_7583 / _mieScaledHeight) * 1.442695f)) * (dot(float2((_7519 / (sqrt((_7522 * 1.52f) + 4.0f) + (abs(_7495) * 2.3193f))), (exp2(_7571 * (_7565 / _mieScaledHeight)) * (_7520 / (sqrt(((_7496 * _7496) * 1.52f) + 4.0f) + (abs(_7496) * 2.3193f))))), float2(1.0f, -1.0f)) + _7534);
          // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
          // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
          _7634 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 16) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_1)) * _7595) + _7616) * -1.442695f);
          _7635 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 8) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_2)) * _7595) + _7616) * -1.442695f);
          _7636 = exp2(((((((float)((uint)((uint)(_rayleighScatteringColor & 255)))) * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_3)) * _7595) + _7616) * -1.442695f);
          // RenoDX: <<< [Patch: SkySpectralOzone]
          _7656 = _7244;
          _7657 = _7248;
          _7658 = _7249;
          _7659 = _7250;
          _7660 = _7251;
          _7661 = _7252;
          _7662 = _7253;
          _7663 = _7254;
          _7664 = _7634;
          _7665 = _7635;
          _7666 = _7636;
          _7667 = max(0.0f, (((((_7368 * _7341.x) + (_7336.x * _7349)) + _7373.x) + _7378.x) - (_7634 * ((((_7445.x * _7368) + (_7441.x * _7349)) + _7455.x) + _7459.x))));
          _7668 = max(0.0f, (((((_7368 * _7341.y) + (_7336.y * _7349)) + _7373.y) + _7378.y) - (_7635 * ((((_7445.y * _7368) + (_7441.y * _7349)) + _7455.y) + _7459.y))));
          _7669 = max(0.0f, (((((_7368 * _7341.z) + (_7336.z * _7349)) + _7373.z) + _7378.z) - (_7636 * ((((_7445.z * _7368) + (_7441.z * _7349)) + _7455.z) + _7459.z))));
        } else {
          _7656 = _7244;
          _7657 = _7248;
          _7658 = _7249;
          _7659 = _7250;
          _7660 = _7251;
          _7661 = _7252;
          _7662 = _7253;
          _7663 = _7254;
          _7664 = 1.0f;
          _7665 = 1.0f;
          _7666 = 1.0f;
          _7667 = 0.0f;
          _7668 = 0.0f;
          _7669 = 0.0f;
        }
      } else {
        _7656 = _7242;
        _7657 = _7235;
        _7658 = _7236;
        _7659 = _7237;
        _7660 = _7238;
        _7661 = _7232;
        _7662 = _7233;
        _7663 = _7234;
        _7664 = 1.0f;
        _7665 = 1.0f;
        _7666 = 1.0f;
        _7667 = 0.0f;
        _7668 = 0.0f;
        _7669 = 0.0f;
      }
    }
    if (_7656 < _225) {
      _7675 = (_225 * _125) + _viewPos.x;
      _7676 = (_225 * _127) + _viewPos.z;
      _7680 = min((_distanceScale * _7656), _225);
      _7684 = (_7680 * _125) + _viewPos.x;
      _7685 = (_7680 * _127) + _viewPos.z;
      _7692 = _earthRadius + _viewPos.y;
      _7693 = _7692 + (_7680 * _126);
      _7699 = sqrt(((_7685 * _7685) + (_7684 * _7684)) + (_7693 * _7693));
      _7700 = _7684 / _7699;
      _7701 = _7693 / _7699;
      _7702 = _7685 / _7699;
      _7705 = dot(float3(_7700, _7701, _7702), float3(_125, _126, _127));
      _7707 = dot(float3(_125, _126, _127), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z));
      _7710 = _atmosphereThickness + -16.0f;
      _7712 = min(max(max((_7699 - _earthRadius), 0.01f), 16.0f), _7710);
      _7714 = _atmosphereThickness + -32.0f;
      _7720 = max(_7712, 0.0f);
      _7721 = _earthRadius * 2.0f;
      _7727 = (-0.0f - sqrt((_7720 + _7721) * _7720)) / (_7720 + _earthRadius);
      if (_7705 > _7727) {
        _7750 = ((exp2(log2(saturate((_7705 - _7727) / (1.0f - _7727))) * 0.2f) * 0.4921875f) + 0.50390625f);
      } else {
        _7750 = ((exp2(log2(saturate((_7727 - _7705) / (_7727 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
      }
      _7752 = (exp2(log2(saturate((_7712 + -16.0f) / _7714)) * 0.5f) * 0.96875f) + 0.015625f;
      _7757 = (1.0f - exp2(-1.1541561f - (dot(float3(_7700, _7701, _7702), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z)) * 4.039546f))) * 1.0280913f;
      // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
      _7760 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_7752, _7750, _7757), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
      _7765 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_7752, _7750, _7757), 0.0f);
      _7772 = (_7707 * _7707) + 1.0f;
      _7773 = _7772 * 0.059683103f;
      _7777 = _miePhaseConst * _miePhaseConst;
      _7792 = ((((1.0f - _7777) * 3.0f) / ((_7777 + 2.0f) * 2.0f)) * 0.07957747f) * (_7772 / exp2(log2((_7777 + 1.0f) - ((_7707 * 2.0f) * _miePhaseConst)) * 1.5f));
      // RenoDX: >>> [Patch: DawnDuskImprovements] [Version: 1.13.00]
      // Description: Initializes the companion from the exact adjacent native phase and overwrites it with the boosted-g formula only when Dawn/Dusk Improvements is enabled.
      float _rndx_sky_mie_phase_b_2 = _7792;
      [branch]
      if (DAWN_DUSK_IMPROVEMENTS == 1.f) {
        _rndx_sky_mie_phase_b_2 = ((((1.0f - (_boostedMieG * _boostedMieG)) * 3.0f) / (((_boostedMieG * _boostedMieG) + 2.0f) * 2.0f)) * 0.07957747f) * (_7772 / exp2(log2(((_boostedMieG * _boostedMieG) + 1.0f) - ((_7707 * 2.0f) * _boostedMieG)) * 1.5f));
      }
      // RenoDX: <<< [Patch: DawnDuskImprovements]
      // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
      _7797 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_7752, _7750, _7757), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
      _7802 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_7752, _7750, _7757), 0.0f);
      _7806 = _7692 + (_225 * _126);
      _7812 = sqrt(((_7676 * _7676) + (_7675 * _7675)) + (_7806 * _7806));
      _7813 = _7675 / _7812;
      _7814 = _7806 / _7812;
      _7815 = _7676 / _7812;
      _7818 = dot(float3(_7813, _7814, _7815), float3(_125, _126, _127));
      _7821 = min(max(max((_7812 - _earthRadius), 0.01f), 16.0f), _7710);
      _7828 = max(_7821, 0.0f);
      _7834 = (-0.0f - sqrt((_7828 + _7721) * _7828)) / (_7828 + _earthRadius);
      if (_7818 > _7834) {
        _7857 = ((exp2(log2(saturate((_7818 - _7834) / (1.0f - _7834))) * 0.2f) * 0.4921875f) + 0.50390625f);
      } else {
        _7857 = ((exp2(log2(saturate((_7834 - _7818) / (_7834 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
      }
      _7859 = (exp2(log2(saturate((_7821 + -16.0f) / _7714)) * 0.5f) * 0.96875f) + 0.015625f;
      _7864 = (1.0f - exp2(-1.1541561f - (dot(float3(_7813, _7814, _7815), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z)) * 4.039546f))) * 1.0280913f;
      // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
      _7865 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_7859, _7857, _7864), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
      _7869 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_7859, _7857, _7864), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
      _7879 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_7859, _7857, _7864), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
      _7883 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_7859, _7857, _7864), 0.0f);
      _7896 = dot(float3(_7684, _7693, _7685), float3(_125, _126, _127));
      _7897 = _7896 / _7699;
      _7898 = _7680 - _225;
      _7899 = _7898 * _125;
      _7900 = _7898 * _126;
      _7901 = _7898 * _127;
      _7907 = sqrt(((_7899 * _7899) + (_7900 * _7900)) + (_7901 * _7901));
      _7914 = sqrt((0.5f / _rayleighScaledHeight) * _7699);
      _7915 = sqrt((0.5f / _mieScaledHeight) * _7699);
      _7917 = (_7907 + _7896) / _7699;
      _7918 = _7914 * _7897;
      _7919 = _7917 * _7914;
      _7920 = _7915 * _7897;
      _7921 = _7917 * _7915;
      _7942 = (float)((int)((int)((int)(uint)((int)(_7918 > 0.0f))) - (int)((int)(uint)((int)(_7918 < 0.0f)))));
      _7943 = (float)((int)((int)((int)(uint)((int)(_7919 > 0.0f))) - (int)((int)(uint)((int)(_7919 < 0.0f)))));
      _7944 = (float)((int)((int)((int)(uint)((int)(_7920 > 0.0f))) - (int)((int)(uint)((int)(_7920 < 0.0f)))));
      _7945 = (float)((int)((int)((int)(uint)((int)(_7921 > 0.0f))) - (int)((int)(uint)((int)(_7921 < 0.0f)))));
      _7946 = _7918 * _7918;
      _7947 = _7920 * _7920;
      if (_7943 > _7942) {
        _7953 = exp2(_7946 * 1.442695f);
      } else {
        _7953 = 0.0f;
      }
      if (_7945 > _7944) {
        _7959 = exp2(_7947 * 1.442695f);
      } else {
        _7959 = 0.0f;
      }
      _7990 = -0.0f - _7907;
      _7996 = ((_7907 / (_7699 * 2.0f)) + _7897) * 1.442695f;
      _8003 = _7699 * 6.2831f;
      _8008 = _earthRadius - _7699;
      _8020 = (exp2((_8008 / _rayleighScaledHeight) * 1.442695f) * sqrt(_rayleighScaledHeight * _8003)) * (dot(float2((_7942 / (sqrt((_7946 * 1.52f) + 4.0f) + (abs(_7918) * 2.3193f))), (exp2(_7996 * (_7990 / _rayleighScaledHeight)) * (_7943 / (sqrt(((_7919 * _7919) * 1.52f) + 4.0f) + (abs(_7919) * 2.3193f))))), float2(1.0f, -1.0f)) + _7953);
      _8041 = ((((_mieAerosolDensity * 2e-05f) * (_mieAerosolAbsorption + 1.0f)) * sqrt(_mieScaledHeight * _8003)) * exp2((_8008 / _mieScaledHeight) * 1.442695f)) * (dot(float2((_7944 / (sqrt((_7947 * 1.52f) + 4.0f) + (abs(_7920) * 2.3193f))), (exp2(_7996 * (_7990 / _mieScaledHeight)) * (_7945 / (sqrt(((_7921 * _7921) * 1.52f) + 4.0f) + (abs(_7921) * 2.3193f))))), float2(1.0f, -1.0f)) + _7959);
      // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
      // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
      _8058 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 16) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_1)) * _8020) + _8041) * -1.442695f);
      _8059 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 8) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_2)) * _8020) + _8041) * -1.442695f);
      _8060 = exp2(((((((float)((uint)((uint)(_rayleighScatteringColor & 255)))) * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_3)) * _8020) + _8041) * -1.442695f);
      // RenoDX: <<< [Patch: SkySpectralOzone]
      _8080 = _8058;
      _8081 = _8059;
      _8082 = _8060;
      // RenoDX: >>> [Patch: DawnDuskImprovements] [Version: 1.13.00]
      // Description: Substitutes the boosted phase companion only in each positive sun single-scatter term; the second native phase occurrence in the subtracted occlusion term is intentionally preserved.
      _8083 = max(0.0f, (((((_rndx_sky_mie_phase_b_2 * _7765.x) + (_7760.x * _7773)) + _7797.x) + _7802.x) - (_8058 * ((((_7869.x * _7792) + (_7865.x * _7773)) + _7879.x) + _7883.x))));
      _8084 = max(0.0f, (((((_rndx_sky_mie_phase_b_2 * _7765.y) + (_7760.y * _7773)) + _7797.y) + _7802.y) - (_8059 * ((((_7869.y * _7792) + (_7865.y * _7773)) + _7879.y) + _7883.y))));
      _8085 = max(0.0f, (((((_rndx_sky_mie_phase_b_2 * _7765.z) + (_7760.z * _7773)) + _7797.z) + _7802.z) - (_8060 * ((((_7869.z * _7792) + (_7865.z * _7773)) + _7879.z) + _7883.z))));
      // RenoDX: <<< [Patch: DawnDuskImprovements]
    } else {
      _8080 = _7664;
      _8081 = _7665;
      _8082 = _7666;
      _8083 = _7667;
      _8084 = _7668;
      _8085 = _7669;
    }
    _8119 = ((_cloudScatteringCoefficient / _distanceScale) * (_7660 + _7659)) + (((_7658 * 2e-05f) * _mieAerosolDensity) * (_mieAerosolAbsorption + 1.0f));
    // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
    // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
    _8130 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 16) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_1)) * _7657) + _8119) * -1.442695f);
    _8131 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 8) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_2)) * _7657) + _8119) * -1.442695f);
    _8132 = exp2((_8119 + (((_ozoneRatio * SKY_OZONE_3) + (((float)((uint)((uint)(_rayleighScatteringColor & 255)))) * 1.9607843e-07f)) * _7657)) * -1.442695f);
    // RenoDX: <<< [Patch: SkySpectralOzone]
    _8139 = ((_8083 * _precomputedAmbient7.y) * _8130) + _7661;
    _8140 = ((_8084 * _precomputedAmbient7.y) * _8131) + _7662;
    _8141 = ((_8085 * _precomputedAmbient7.y) * _8132) + _7663;
    // RenoDX: >>> [Patch: SpectralAerialPerspective] [Version: 1.16.00]
    // Description: Carries the aerial LUT in-scatter term with the same per-wavelength segment
    //              transmittance and ambient weight the native combine applies above, identical to
    //              the aerial part of _8139/_8140/_8141, so the terminal write can select which
    //              matrix converts it.
    float _rndx_ap_lut_x = ((_8083 * _precomputedAmbient7.y) * _8130);
    float _rndx_ap_lut_y = ((_8084 * _precomputedAmbient7.y) * _8131);
    float _rndx_ap_lut_z = ((_8085 * _precomputedAmbient7.y) * _8132);
    // RenoDX: <<< [Patch: SpectralAerialPerspective]
    _8142 = _8130 * _8080;
    _8143 = _8131 * _8081;
    _8144 = _8132 * _8082;
    _8179 = _viewPos.y + (_126 * _124);
    _8188 = (_waterDepthFieldSize.x + -1.0f) * 0.5f;
    _8191 = 1.0f - _waterDepthMinMax.z;
    if ((_8188 > -0.0f) && (_8191 < 0.0f)) {
      // [sem: _3__36__0__0__g_waterDepthBottom_sampleLod]
      _8198 = __3__36__0__0__g_waterDepthBottom.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(0.5f, 0.5f), 0.0f);
      _8210 = _waterDepthMinMax.y - _waterDepthMinMax.x;
      _8212 = (_viewPos.y + _waterDepthMinMax.z) - _waterDepthMinMax.x;
      if (((_waterDepthDetailFieldSize.x * 0.5f) > 0.0f) && ((_waterDepthDetailFieldSize.z * 0.5f) > 0.0f)) {
        _8222 = ((__3__36__0__0__g_waterDepthTopDetail.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(0.5f, 0.5f), 0.0f)).x);
      } else {
        _8222 = ((__3__36__0__0__g_waterDepthTop.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(0.5f, 0.5f), 0.0f)).x);
      }
      _8228 = select((_8222 < 1.0f), (_8212 - (_8222 * _8210)), -10000.0f);
      _8230 = select((_8198.x < 1.0f), (_8212 - (_8210 * _8198.x)), -10000.0f);
      // [sem: _3__36__0__0__g_airPocketDepthTop_sampleLod]
      _8233 = __3__36__0__0__g_airPocketDepthTop.SampleLevel(__0__4__0__0__g_staticBilinearBlackBorder, float2(0.5f, 0.5f), 0.0f);
      // [sem: _3__36__0__0__g_airPocketDepthBottom_sampleLod]
      _8236 = __3__36__0__0__g_airPocketDepthBottom.SampleLevel(__0__4__0__0__g_staticBilinearBlackBorder, float2(0.5f, 0.5f), 0.0f);
      _8243 = select((_8233.x < 1.0f), (_8212 - (_8233.x * _8210)), -10000.0f);
      _8245 = select((_8236.x < 1.0f), (_8212 - (_8236.x * _8210)), -10000.0f);
      if (((_viewPos.y >= _8230) && (_viewPos.y < _8228)) && ((_viewPos.y > _8243) || (_viewPos.y < _8245))) {
        _8258 = select((_8245 < _8230), 0.0f, 1.0f) * select((_8228 < _8243), 0.0f, 1.0f);
        _8271 = (_8258 * ((_8245 - _8228) + ((_8228 - _8245) * select((_viewPos.y < _8243), 0.0f, 1.0f)))) + _8228;
        _8279 = true;
        _8280 = ((_viewPos.y - _8271) - (((select((_8228 < _8245), 0.0f, 1.0f) * select((_8243 < _8228), 0.0f, 1.0f)) * (1.0f - _8258)) * (_8245 - _8271)));
      } else {
        _8279 = false;
        _8280 = 0.0f;
      }
    } else {
      _8279 = false;
      _8280 = 0.0f;
    }
    if (_8279) {
      _8282 = (_viewPos.x + (_125 * _124)) - _viewPos.x;
      _8284 = (_viewPos.z + (_127 * _124)) - _viewPos.z;
      _8285 = abs(_8282);
      _8287 = abs(_8284);
      if ((((_8285 - _8188) < 0.0f) && ((abs(_8179 - _viewPos.y) + _8191) < 0.0f)) && ((_8287 - _8188) < 0.0f)) {
        _8300 = _waterDepthFieldSize.w * _8284;
        _8301 = (_waterDepthFieldSize.z * _8282) + 0.5f;
        _8302 = _8300 + 0.5f;
        if (!((_8302 >= 1.0f) || ((_8302 <= 0.0f) || ((_8301 <= 0.0f) || (_8301 >= 1.0f))))) {
          _8311 = 0.5f - _8300;
          // [sem: _3__36__0__0__g_waterDepthBottom_sampleLod]
          _8314 = __3__36__0__0__g_waterDepthBottom.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_8301, _8311), 0.0f);
          _8326 = _waterDepthMinMax.y - _waterDepthMinMax.x;
          _8328 = (_viewPos.y + _waterDepthMinMax.z) - _waterDepthMinMax.x;
          if ((_8285 < (_waterDepthDetailFieldSize.x * 0.5f)) && (_8287 < (_waterDepthDetailFieldSize.z * 0.5f))) {
            _8343 = ((__3__36__0__0__g_waterDepthTopDetail.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_waterDepthDetailFieldSize.z * _8282) + 0.5f), (0.5f - (_waterDepthDetailFieldSize.w * _8284))), 0.0f)).x);
          } else {
            _8343 = ((__3__36__0__0__g_waterDepthTop.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_8301, _8311), 0.0f)).x);
          }
          _8349 = select((_8343 < 1.0f), (_8328 - (_8343 * _8326)), -10000.0f);
          _8351 = select((_8314.x < 1.0f), (_8328 - (_8326 * _8314.x)), -10000.0f);
          // [sem: _3__36__0__0__g_airPocketDepthTop_sampleLod]
          _8354 = __3__36__0__0__g_airPocketDepthTop.SampleLevel(__0__4__0__0__g_staticBilinearBlackBorder, float2(_8301, _8311), 0.0f);
          // [sem: _3__36__0__0__g_airPocketDepthBottom_sampleLod]
          _8357 = __3__36__0__0__g_airPocketDepthBottom.SampleLevel(__0__4__0__0__g_staticBilinearBlackBorder, float2(_8301, _8311), 0.0f);
          _8364 = select((_8354.x < 1.0f), (_8328 - (_8354.x * _8326)), -10000.0f);
          _8366 = select((_8357.x < 1.0f), (_8328 - (_8357.x * _8326)), -10000.0f);
          if (((_8179 >= _8351) && (_8179 < _8349)) && ((_8179 > _8364) || (_8179 < _8366))) {
            _8379 = select((_8366 < _8351), 0.0f, 1.0f) * select((_8349 < _8364), 0.0f, 1.0f);
            _8392 = (_8379 * ((_8366 - _8349) + ((_8349 - _8366) * select((_8179 < _8364), 0.0f, 1.0f)))) + _8349;
            _8400 = true;
            _8401 = ((_8179 - _8392) - (((select((_8349 < _8366), 0.0f, 1.0f) * select((_8364 < _8349), 0.0f, 1.0f)) * (1.0f - _8379)) * (_8366 - _8392)));
          } else {
            _8400 = false;
            _8401 = 0.0f;
          }
        } else {
          _8400 = false;
          _8401 = 0.0f;
        }
      } else {
        _8400 = false;
        _8401 = 0.0f;
      }
      _8408 = saturate(max(0.0f, select(_8400, (-0.0f - _8401), ((_viewPos.y - _8179) - _8280))) * 2.0f);  // [sem: expr_sat]
      _8417 = (((1.0f - ((_8408 * _8408) * (3.0f - (_8408 * 2.0f)))) * 0.98f) + 0.02f);
    } else {
      _8417 = 1.0f;
    }
    _8422 = (((_8143 * 0.33951f) + (_8142 * 0.61312f)) + (_8144 * 0.04737f));
    _8423 = (((_8143 * 0.91636f) + (_8142 * 0.0702f)) + (_8144 * 0.01345f));
    _8424 = (((_8143 * 0.10958f) + (_8142 * 0.02062f)) + (_8144 * 0.8698f));
    // RenoDX: >>> [Patch: SpectralAerialPerspective] [Version: 1.16.00]
    // Description: Selects which matrix converts the aerial in-scatter written to the sky
    //              in-scatter target. The aerial LUT term is per-wavelength radiance at 680/550/440
    //              nm with no colour matrix applied yet, so it converts through
    //              SKY_SPECTRAL_TO_WORKING when enabled; its fused Mie share rides along, which the
    //              near-unit row sums keep within about one percent of the vanilla conversion. The
    //              ray-march accumulator (_7661/_7662/_7663) is already working-space colour and
    //              keeps the vanilla conversion the native code gives it. The adjacent extinction
    //              write below is a transmittance and stays vanilla in both states. Each Off arm is
    //              the complete native expression.
    _8425 = SPECTRAL_AERIAL_PERSPECTIVE
      ? (_8417 * (SKY_SPEC_DOT(0, _rndx_ap_lut_x, _rndx_ap_lut_y, _rndx_ap_lut_z) + SKY_VAN_DOT(0, _7661, _7662, _7663)))
      : (_8417 * (((_8140 * 0.33951f) + (_8139 * 0.61312f)) + (_8141 * 0.04737f)));
    _8426 = SPECTRAL_AERIAL_PERSPECTIVE
      ? (_8417 * (SKY_SPEC_DOT(1, _rndx_ap_lut_x, _rndx_ap_lut_y, _rndx_ap_lut_z) + SKY_VAN_DOT(1, _7661, _7662, _7663)))
      : (_8417 * (((_8140 * 0.91636f) + (_8139 * 0.0702f)) + (_8141 * 0.01345f)));
    _8427 = SPECTRAL_AERIAL_PERSPECTIVE
      ? (_8417 * (SKY_SPEC_DOT(2, _rndx_ap_lut_x, _rndx_ap_lut_y, _rndx_ap_lut_z) + SKY_VAN_DOT(2, _7661, _7662, _7663)))
      : (_8417 * (((_8140 * 0.10958f) + (_8139 * 0.02062f)) + (_8141 * 0.8698f)));
    // RenoDX: <<< [Patch: SpectralAerialPerspective]
  } else {
    _8422 = 1.0f;
    _8423 = 1.0f;
    _8424 = 1.0f;
    _8425 = 0.0f;
    _8426 = 0.0f;
    _8427 = 0.0f;
  }
  // RenoDX: >>> [Patch: DawnDuskImprovements] [Version: 1.13.00]
  // Description: Applies a directional warm/cool hue bias to the final inscatter during the
  //              dawn/dusk window: the sun-facing and away-from-sun hemispheres get distinct horizon
  //              hues (vanilla east and west horizons look nearly identical at sunrise and sunset).
  //              Bias colours come from WeatherInscatterBias via InscatterColorBias
  //              (sky_dawn_dusk_common.hlsli / sky_weather_common.hlsli); when Dynamic Dawn/Dusk
  //              Hues is additionally active the warm tint shifts per day cycle. Gated by
  //              DAWN_DUSK_IMPROVEMENTS (UI "Dawn/Dusk Improvements", default On per the
  //              addon.cpp settings list); when Off (or outside the window) the helper returns
  //              (1,1,1) and the multiplies are bit-exact no-ops.
  // [DAWN_DUSK] Inscatter colour bias
  float _viewSunDot = dot(float3(_125, _126, _127), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z));
  float3 _inscatterBias = InscatterColorBias(_viewSunDot, _dawnDuskFactor, float3(_8422, _8423, _8424));
  _8425 *= _inscatterBias.x;
  _8426 *= _inscatterBias.y;
  _8427 *= _inscatterBias.z;
  // RenoDX: <<< [Patch: DawnDuskImprovements]
  // RenoDX: >>> [Patch: SnowFogInscatterClamp] [Version: 1.13.00]
  // Description: Clamps the final inscatter luminance to (1 - extinction luminance) * K before the
  //              UAV write, so Mie forward scattering cannot drive massive sky brightness swings in
  //              dense fog and snow weather (vanilla lets inscatter grow unbounded relative to
  //              extinction, producing pulsing whiteouts as the camera or sun angle moves). K = 500
  //              in this visible-sky shader and K = 100 in the offscreen sky probe shader
  //              (RenderAtmosphericScatteringOffscreenSky, which feeds the GI cubemap and
  //              needs a tighter budget); the two coefficients are a matched pair and must be
  //              retuned together. Gated by SNOW_FOG_FIX (UI "Snow / Fog Lighting Fixes",
  //              default On per the addon.cpp settings list); when Off the branch is skipped
  //              entirely and the output is bit-exact vanilla.
  //              Native water and air-pocket depth queries suppress underwater inscatter down to
  //              0.02x while leaving extinction unchanged. The clamp therefore compares attenuated
  //              inscatter against an unattenuated threshold, with up to 50x more headroom.
  //              The ceiling is floored at zero. The extinction luminance can exceed 1.0 for
  //              near-unity transmittance, so an unfloored (1 - lum) would be negative and would flip
  //              positive inscatter to negative instead of capping it. The cause is not rounding: the
  //              vanilla RGB-to-working-space matrix applied just above has an un-normalized green row
  //              (its coefficients sum to 1.0000100135803223), so with all three transmittances at 1.0
  //              the luminance reaches about 1.0000072 - roughly 60 ULP past 1, a property of the
  //              constants rather than of float error. In every path traced so far the inscatter is
  //              simultaneously zero there, so the pre-existing (_sky_insc_lum > 0.0001f) test already
  //              suppressed the clamp and no artifact has been observed; this floor is defensive. It
  //              does change one case: if the luminance is NaN the comparison chain now drives the
  //              scale to zero rather than leaving inscatter untouched.
  // [SNOW_FOG_FIX]
  if (SNOW_FOG_FIX == 1.f) {
    float _sky_ext_lum = dot(float3(_8422, _8423, _8424), float3(0.2126f, 0.7152f, 0.0722f));
    float _sky_max_insc = max(0.0f, 1.0f - _sky_ext_lum) * 500.0f;
    float _sky_insc_lum = dot(float3(_8425, _8426, _8427), float3(0.2126f, 0.7152f, 0.0722f));
    if (_sky_insc_lum > _sky_max_insc && _sky_insc_lum > 0.0001f) {
      float _sky_clamp_scale = _sky_max_insc / _sky_insc_lum;
      _8425 *= _sky_clamp_scale;
      _8426 *= _sky_clamp_scale;
      _8427 *= _sky_clamp_scale;
    }
  }
  // RenoDX: <<< [Patch: SnowFogInscatterClamp]
  // RenoDX: >>> [Patch: NightSkyAttenuation] [Version: 1.13.00]
  // Description: Multiplies the final inscatter RGB by a sun-elevation brightness ramp as the last
  //              step before the UAV write (extinction untouched): 10% brightness while the sun is
  //              below ~+5 deg (0.087 rad), ramping to 100% by +10 deg (0.17 rad), unity above
  //              (NightSkyAttenuation, sky_dawn_dusk_common.hlsli). Vanilla scattering brightens the
  //              sky far too early (~3am-4:30am) and keeps it bright well after sunset; this keeps
  //              nights genuinely dark. Gated by NIGHT_SKY_ATTENUATION (UI "Darker Nights/Dawn/Dusk
  //             ", default On per the addon.cpp settings list); when Off the helper returns
  //              exactly 1.0 and the multiplies are bit-exact no-ops.
  // [NIGHT_SKY_ATTENUATION] Reduce sky brightness when sun is below horizon
  {
    float _nightSkyAtten = NightSkyAttenuation(_sunDirection.y);
    _8425 *= _nightSkyAtten;
    _8426 *= _nightSkyAtten;
    _8427 *= _nightSkyAtten;
  }
  // RenoDX: <<< [Patch: NightSkyAttenuation]
  __3__38__0__1__g_texSkyInscatterUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = float4(_8425, _8426, _8427, _72.x);
  __3__38__0__1__g_texSkyExtinctionUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = float4(_8422, _8423, _8424, 0.0f);
}
