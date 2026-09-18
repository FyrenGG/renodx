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
  int _264;
  float _265;
  float _266;
  int _267;
  float _368;
  float _369;
  int _370;
  float _377;
  float _378;
  int _379;
  int _390;
  float _391;
  float _392;
  float _393;
  float _394;
  float _395;
  float _396;
  float _397;
  float _398;
  float _399;
  float _400;
  float _401;
  float _402;
  float _403;
  float _404;
  int _405;
  int _406;
  float _407;
  float _618;
  float _630;
  float _641;
  int _642;
  float _855;
  float _856;
  float _857;
  float _858;
  float _859;
  float _860;
  float _861;
  float _866;
  float _867;
  float _868;
  float _869;
  float _881;
  float _882;
  float _883;
  float _884;
  float _885;
  float _886;
  float _887;
  float _912;
  float _945;
  float _953;
  float _1001;
  float _1006;
  float _1012;
  bool _1038;
  float _1115;
  float _1154;
  float _1168;
  float _1169;
  float _1170;
  float _1171;
  float _1172;
  float _1173;
  float _1236;
  float _1237;
  float _1238;
  float _1239;
  int _1240;
  float _1294;
  float _1295;
  float _1296;
  float _1297;
  int _1298;
  int _1299;
  float _1311;
  float _1358;
  float _1364;
  float _1507;
  float _1517;
  float _1528;
  int _1529;
  float _1742;
  float _1743;
  float _1744;
  float _1745;
  float _1746;
  float _1747;
  float _1748;
  float _1753;
  float _1754;
  float _1755;
  float _1756;
  float _1768;
  float _1769;
  float _1770;
  float _1771;
  float _1772;
  float _1773;
  float _1774;
  float _1799;
  float _1832;
  float _1840;
  float _1888;
  float _1893;
  float _1899;
  float _2003;
  float _2004;
  float _2005;
  float _2069;
  int _2081;
  float _2082;
  float _2083;
  int _2084;
  float _2185;
  float _2186;
  int _2187;
  float _2194;
  float _2195;
  int _2196;
  float _2209;
  float _2210;
  float _2211;
  float _2212;
  float _2213;
  float _2214;
  float _2215;
  float _2216;
  float _2217;
  int _2218;
  float _2396;
  float _2397;
  float _2407;
  int _2408;
  float _2621;
  float _2622;
  float _2623;
  float _2624;
  float _2625;
  float _2626;
  float _2627;
  float _2632;
  float _2633;
  float _2634;
  float _2635;
  float _2647;
  float _2648;
  float _2649;
  float _2650;
  float _2651;
  float _2652;
  float _2653;
  float _2678;
  float _2711;
  float _2719;
  float _2768;
  float _2773;
  float _2779;
  float _2965;
  float _2977;
  float _2985;
  int _2986;
  float _3197;
  float _3198;
  float _3199;
  float _3200;
  float _3201;
  float _3202;
  float _3203;
  float _3208;
  float _3209;
  float _3210;
  float _3211;
  float _3223;
  float _3224;
  float _3225;
  float _3226;
  float _3227;
  float _3228;
  float _3229;
  float _3254;
  float _3287;
  float _3295;
  float _3344;
  float _3349;
  float _3355;
  float _3484;
  float _3494;
  float _3503;
  int _3504;
  float _3715;
  float _3716;
  float _3717;
  float _3718;
  float _3719;
  float _3720;
  float _3721;
  float _3726;
  float _3727;
  float _3728;
  float _3729;
  float _3741;
  float _3742;
  float _3743;
  float _3744;
  float _3745;
  float _3746;
  float _3747;
  float _3772;
  float _3805;
  float _3813;
  float _3862;
  float _3867;
  float _3873;
  float _3880;
  float _3881;
  float _3926;
  float _3957;
  float _4384;
  float _4385;
  float _4386;
  float _4387;
  float _4388;
  float _4389;
  float _4403;
  int _4404;
  int _4405;
  float _4406;
  float _4407;
  float _4408;
  float _4409;
  float _4410;
  float _4411;
  float _4412;
  float _4413;
  float _4414;
  float _4415;
  float _4416;
  float _4417;
  float _4418;
  float _4419;
  int _4420;
  int _4421;
  float _4448;
  float _4460;
  float _4509;
  float _4616;
  float _4656;
  float _4670;
  float _4671;
  float _4672;
  float _4673;
  float _4674;
  float _4675;
  float _4830;
  float _4842;
  float _4853;
  int _4854;
  float _5067;
  float _5068;
  float _5069;
  float _5070;
  float _5071;
  float _5072;
  float _5073;
  float _5078;
  float _5079;
  float _5080;
  float _5081;
  float _5093;
  float _5094;
  float _5095;
  float _5096;
  float _5097;
  float _5098;
  float _5099;
  float _5124;
  float _5157;
  float _5165;
  float _5213;
  float _5218;
  float _5224;
  float _5315;
  float _5316;
  float _5317;
  float _5382;
  int _5394;
  float _5395;
  float _5396;
  int _5397;
  float _5498;
  float _5499;
  int _5500;
  float _5507;
  float _5508;
  int _5509;
  float _5522;
  float _5523;
  float _5524;
  float _5525;
  float _5526;
  float _5527;
  float _5528;
  float _5529;
  float _5530;
  int _5531;
  float _5709;
  float _5710;
  float _5720;
  int _5721;
  float _5934;
  float _5935;
  float _5936;
  float _5937;
  float _5938;
  float _5939;
  float _5940;
  float _5945;
  float _5946;
  float _5947;
  float _5948;
  float _5960;
  float _5961;
  float _5962;
  float _5963;
  float _5964;
  float _5965;
  float _5966;
  float _5991;
  float _6024;
  float _6032;
  float _6081;
  float _6086;
  float _6092;
  float _6278;
  float _6290;
  float _6298;
  int _6299;
  float _6510;
  float _6511;
  float _6512;
  float _6513;
  float _6514;
  float _6515;
  float _6516;
  float _6521;
  float _6522;
  float _6523;
  float _6524;
  float _6536;
  float _6537;
  float _6538;
  float _6539;
  float _6540;
  float _6541;
  float _6542;
  float _6567;
  float _6600;
  float _6608;
  float _6657;
  float _6662;
  float _6668;
  float _6797;
  float _6807;
  float _6816;
  int _6817;
  float _7028;
  float _7029;
  float _7030;
  float _7031;
  float _7032;
  float _7033;
  float _7034;
  float _7039;
  float _7040;
  float _7041;
  float _7042;
  float _7054;
  float _7055;
  float _7056;
  float _7057;
  float _7058;
  float _7059;
  float _7060;
  float _7085;
  float _7118;
  float _7126;
  float _7175;
  float _7180;
  float _7186;
  float _7193;
  float _7194;
  float _7239;
  float _7270;
  float _7606;
  float _7607;
  float _7608;
  float _7609;
  float _7610;
  float _7611;
  float _7612;
  float _7613;
  float _7614;
  float _7615;
  float _7616;
  float _7617;
  float _7618;
  float _7619;
  float _7621;
  float _7622;
  float _7623;
  float _7624;
  float _7625;
  float _7626;
  float _7627;
  float _7628;
  float _7629;
  float _7630;
  float _7631;
  float _7632;
  float _7633;
  float _7634;
  float _7706;
  float _7813;
  float _7908;
  float _7914;
  float _8062;
  float _8122;
  float _8163;
  float _8168;
  float _8204;
  float _8205;
  float _8206;
  float _8207;
  float _8208;
  float _8209;
  float _8210;
  float _8211;
  float _8212;
  float _8213;
  float _8214;
  float _8215;
  float _8216;
  float _8217;
  float _8218;
  float _8219;
  float _8220;
  float _8221;
  float _8222;
  float _8223;
  float _8304;
  float _8411;
  float _8507;
  float _8513;
  float _8660;
  float _8720;
  float _8761;
  float _8766;
  float _8802;
  float _8803;
  float _8804;
  float _8805;
  float _8806;
  float _8807;
  float _8808;
  float _8809;
  float _8810;
  float _8959;
  bool _9016;
  float _9017;
  float _9080;
  bool _9137;
  float _9138;
  float _9154;
  float _9159;
  float _9160;
  float _9161;
  float _9162;
  float _9163;
  float _9164;
  float _183;
  float _186;
  float _193;
  float _194;
  float _195;
  float _202;
  float _203;
  float _205;
  float _211;
  float _212;
  float _219;
  float _221;
  float _227;
  float _229;
  float _230;
  float _237;
  float _245;
  float _248;
  float _249;
  float _270;
  float _271;
  float _272;
  float _274;
  float _275;
  float _276;
  float _278;
  float _279;
  float _280;
  float _282;
  float _283;
  float _284;
  float _288;
  float _292;
  float _296;
  float _299;
  float _302;
  float _305;
  float _306;
  float _312;
  float _318;
  float _333;
  float _334;
  float _335;
  float _339;
  float _340;
  float _341;
  float _345;
  float _346;
  float _347;
  float _358;
  float _359;
  uint _371;
  float _385;
  float _409;
  float _419;
  float _420;
  float _422;
  float _424;
  float _427;
  float _431;
  float _432;
  float _433;
  float4 _455;
  int _462;
  int _466;
  float _470;
  float _471;
  float _472;
  float _476;
  float _477;
  float _481;
  float _488;
  float _491;
  float _494;
  float _499;
  float _508;
  float _532;
  float _533;
  float _549;
  float _550;
  float _552;
  float _564;
  float _568;
  float _572;
  float _589;
  float _611;
  bool _620;
  float _650;
  float _651;
  float _652;
  float _654;
  float _655;
  float _656;
  float _658;
  float _659;
  float _660;
  float _662;
  float _663;
  float _664;
  float _666;
  float _667;
  float _668;
  float _670;
  float _671;
  float _672;
  float _673;
  float _675;
  float _676;
  float _677;
  float _678;
  int _680;
  int _681;
  float _683;
  float _684;
  float _685;
  float _686;
  float _688;
  float _689;
  float _690;
  float _691;
  float _693;
  float _694;
  float _695;
  float _696;
  float _698;
  float _699;
  float _700;
  float _702;
  float _703;
  float _704;
  float _705;
  float _709;
  float _713;
  float _717;
  float _719;
  float _725;
  float _728;
  float _731;
  float _734;
  float _739;
  float _748;
  float _752;
  float _753;
  bool _754;
  bool _755;
  float _759;
  float _765;
  float _768;
  float _770;
  bool _773;
  bool _774;
  bool _775;
  bool _776;
  float _786;
  float _787;
  float _798;
  float _800;
  float _801;
  float _802;
  float _807;
  float _816;
  float _819;
  float _820;
  float _821;
  float _832;
  float _834;
  float _838;
  float _845;
  float _846;
  float _847;
  float _850;
  float _853;
  float _870;
  float _871;
  float _872;
  float _890;
  float _894;
  float _917;
  bool _920;
  bool _921;
  bool _922;
  bool _923;
  float _955;
  float _961;
  float _966;
  float _973;
  float _977;
  uint _1007;
  bool _1015;
  bool _1021;
  int _1023;
  uint _1026;
  float _1028;
  float _1047;
  float _1054;
  float _1055;
  float _1057;
  float _1058;
  float _1060;
  float _1061;
  float _1062;
  float _1063;
  float _1064;
  float _1067;
  float _1077;
  float _1085;
  float _1092;
  bool _1093;
  float _1117;
  float4 _1124;
  float4 _1160;
  float _1175;
  float _1176;
  float _1179;
  float _1186;
  float _1187;
  float _1188;
  float _1208;
  float _1212;
  float _1216;
  float _1217;
  float _1218;
  bool _1229;
  float _1245;
  float _1246;
  float _1247;
  float _1267;
  float _1271;
  float _1275;
  bool _1286;
  float _1331;
  float _1335;
  float _1339;
  float _1359;
  float _1373;
  float _1374;
  float _1383;
  float _1384;
  float _1387;
  float _1388;
  float _1392;
  float _1393;
  float _1394;
  float _1400;
  float _1424;
  float _1425;
  float _1441;
  float _1442;
  float _1444;
  float _1460;
  float _1464;
  float _1481;
  float _1500;
  float _1537;
  float _1538;
  float _1539;
  float _1541;
  float _1542;
  float _1543;
  float _1545;
  float _1546;
  float _1547;
  float _1549;
  float _1550;
  float _1551;
  float _1553;
  float _1554;
  float _1555;
  float _1557;
  float _1558;
  float _1559;
  float _1560;
  float _1562;
  float _1563;
  float _1564;
  float _1565;
  int _1567;
  int _1568;
  float _1570;
  float _1571;
  float _1572;
  float _1573;
  float _1575;
  float _1576;
  float _1577;
  float _1578;
  float _1580;
  float _1581;
  float _1582;
  float _1583;
  float _1585;
  float _1586;
  float _1587;
  float _1589;
  float _1590;
  float _1591;
  float _1592;
  float _1596;
  float _1600;
  float _1604;
  float _1606;
  float _1612;
  float _1615;
  float _1618;
  float _1621;
  float _1626;
  float _1635;
  float _1639;
  float _1640;
  bool _1641;
  bool _1642;
  float _1646;
  float _1652;
  float _1655;
  float _1657;
  bool _1660;
  bool _1661;
  bool _1662;
  bool _1663;
  float _1673;
  float _1674;
  float _1685;
  float _1687;
  float _1688;
  float _1689;
  float _1694;
  float _1703;
  float _1706;
  float _1707;
  float _1708;
  float _1719;
  float _1721;
  float _1725;
  float _1732;
  float _1733;
  float _1734;
  float _1737;
  float _1740;
  float _1757;
  float _1758;
  float _1759;
  float _1777;
  float _1781;
  float _1804;
  bool _1807;
  bool _1808;
  bool _1809;
  bool _1810;
  float _1842;
  float _1848;
  float _1853;
  float _1860;
  float _1864;
  uint _1894;
  float _1901;
  float _1903;
  float _1906;
  float _1912;
  float _1915;
  float _1916;
  float _1917;
  float _1918;
  float _1919;
  float _1945;
  float _1954;
  float _1969;
  float _1970;
  float _1972;
  bool _1975;
  float _1976;
  float _1977;
  float _1978;
  bool _1979;
  float _1988;
  float _1991;
  float _1997;
  float _2019;
  float _2024;
  float _2026;
  float _2028;
  float _2034;
  float _2037;
  float _2038;
  float _2052;
  float _2087;
  float _2088;
  float _2089;
  float _2091;
  float _2092;
  float _2093;
  float _2095;
  float _2096;
  float _2097;
  float _2099;
  float _2100;
  float _2101;
  float _2105;
  float _2109;
  float _2113;
  float _2116;
  float _2119;
  float _2122;
  float _2123;
  float _2129;
  float _2135;
  float _2150;
  float _2151;
  float _2152;
  float _2156;
  float _2157;
  float _2158;
  float _2162;
  float _2163;
  float _2164;
  float _2175;
  float _2176;
  uint _2188;
  float _2197;
  float _2201;
  int _2222;
  float _2228;
  float _2229;
  float _2233;
  float _2240;
  float _2245;
  float _2248;
  float _2253;
  float _2262;
  float _2305;
  float _2306;
  float _2322;
  float _2323;
  float _2325;
  float _2337;
  float _2341;
  float _2345;
  float _2364;
  float _2380;
  float _2383;
  float _2384;
  float _2416;
  float _2417;
  float _2418;
  float _2420;
  float _2421;
  float _2422;
  float _2424;
  float _2425;
  float _2426;
  float _2428;
  float _2429;
  float _2430;
  float _2432;
  float _2433;
  float _2434;
  float _2436;
  float _2437;
  float _2438;
  float _2439;
  float _2441;
  float _2442;
  float _2443;
  float _2444;
  int _2446;
  int _2447;
  float _2449;
  float _2450;
  float _2451;
  float _2452;
  float _2454;
  float _2455;
  float _2456;
  float _2457;
  float _2459;
  float _2460;
  float _2461;
  float _2462;
  float _2464;
  float _2465;
  float _2466;
  float _2468;
  float _2469;
  float _2470;
  float _2471;
  float _2475;
  float _2479;
  float _2483;
  float _2485;
  float _2491;
  float _2494;
  float _2497;
  float _2500;
  float _2505;
  float _2514;
  float _2518;
  float _2519;
  bool _2520;
  bool _2521;
  float _2525;
  float _2531;
  float _2534;
  float _2536;
  bool _2539;
  bool _2540;
  bool _2541;
  bool _2542;
  float _2552;
  float _2553;
  float _2564;
  float _2566;
  float _2567;
  float _2568;
  float _2573;
  float _2582;
  float _2585;
  float _2586;
  float _2587;
  float _2598;
  float _2600;
  float _2604;
  float _2611;
  float _2612;
  float _2613;
  float _2616;
  float _2619;
  float _2636;
  float _2637;
  float _2638;
  float _2656;
  float _2660;
  float _2683;
  bool _2686;
  bool _2687;
  bool _2688;
  bool _2689;
  float _2721;
  float _2727;
  float _2732;
  float _2740;
  float _2744;
  uint _2774;
  float _2781;
  float _2797;
  float _2798;
  float _2799;
  float _2800;
  float _2801;
  float _2802;
  float _2803;
  float _2804;
  float _2805;
  int _2806;
  bool _2814;
  float4 _2834;
  float _2836;
  float _2837;
  float _2838;
  float _2839;
  float _2843;
  float _2848;
  float _2849;
  float _2851;
  float _2857;
  float _2879;
  float _2880;
  float _2896;
  float _2897;
  float _2899;
  float _2911;
  float _2915;
  float _2919;
  float _2936;
  float _2958;
  bool _2967;
  float _2992;
  float _2993;
  float _2994;
  float _2996;
  float _2997;
  float _2998;
  float _3000;
  float _3001;
  float _3002;
  float _3004;
  float _3005;
  float _3006;
  float _3008;
  float _3009;
  float _3010;
  float _3012;
  float _3013;
  float _3014;
  float _3015;
  float _3017;
  float _3018;
  float _3019;
  float _3020;
  int _3022;
  int _3023;
  float _3025;
  float _3026;
  float _3027;
  float _3028;
  float _3030;
  float _3031;
  float _3032;
  float _3033;
  float _3035;
  float _3036;
  float _3037;
  float _3038;
  float _3040;
  float _3041;
  float _3042;
  float _3044;
  float _3045;
  float _3046;
  float _3047;
  float _3051;
  float _3055;
  float _3059;
  float _3061;
  float _3067;
  float _3070;
  float _3073;
  float _3076;
  float _3081;
  float _3090;
  float _3094;
  float _3095;
  bool _3096;
  bool _3097;
  float _3101;
  float _3107;
  float _3110;
  float _3112;
  bool _3115;
  bool _3116;
  bool _3117;
  bool _3118;
  float _3128;
  float _3129;
  float _3140;
  float _3142;
  float _3143;
  float _3144;
  float _3149;
  float _3158;
  float _3161;
  float _3162;
  float _3163;
  float _3174;
  float _3176;
  float _3180;
  float _3187;
  float _3188;
  float _3189;
  float _3192;
  float _3195;
  float _3212;
  float _3213;
  float _3214;
  float _3232;
  float _3236;
  float _3259;
  bool _3262;
  bool _3263;
  bool _3264;
  bool _3265;
  float _3297;
  float _3303;
  float _3308;
  float _3316;
  float _3320;
  uint _3350;
  float _3358;
  float _3359;
  float _3360;
  float _3364;
  float _3369;
  float _3376;
  float _3398;
  float _3399;
  float _3415;
  float _3416;
  float _3418;
  float _3430;
  float _3434;
  float _3438;
  float _3455;
  float _3477;
  float _3510;
  float _3511;
  float _3512;
  float _3514;
  float _3515;
  float _3516;
  float _3518;
  float _3519;
  float _3520;
  float _3522;
  float _3523;
  float _3524;
  float _3526;
  float _3527;
  float _3528;
  float _3530;
  float _3531;
  float _3532;
  float _3533;
  float _3535;
  float _3536;
  float _3537;
  float _3538;
  int _3540;
  int _3541;
  float _3543;
  float _3544;
  float _3545;
  float _3546;
  float _3548;
  float _3549;
  float _3550;
  float _3551;
  float _3553;
  float _3554;
  float _3555;
  float _3556;
  float _3558;
  float _3559;
  float _3560;
  float _3562;
  float _3563;
  float _3564;
  float _3565;
  float _3569;
  float _3573;
  float _3577;
  float _3579;
  float _3585;
  float _3588;
  float _3591;
  float _3594;
  float _3599;
  float _3608;
  float _3612;
  float _3613;
  bool _3614;
  bool _3615;
  float _3619;
  float _3625;
  float _3628;
  float _3630;
  bool _3633;
  bool _3634;
  bool _3635;
  bool _3636;
  float _3646;
  float _3647;
  float _3658;
  float _3660;
  float _3661;
  float _3662;
  float _3667;
  float _3676;
  float _3679;
  float _3680;
  float _3681;
  float _3692;
  float _3694;
  float _3698;
  float _3705;
  float _3706;
  float _3707;
  float _3710;
  float _3713;
  float _3730;
  float _3731;
  float _3732;
  float _3750;
  float _3754;
  float _3777;
  bool _3780;
  bool _3781;
  bool _3782;
  bool _3783;
  float _3815;
  float _3821;
  float _3826;
  float _3834;
  float _3838;
  uint _3868;
  float _3882;
  float _3886;
  float _3894;
  float _3903;
  float _3928;
  float2 _3931;
  float _3934;
  float2 _3958;
  float _3961;
  float _3966;
  float _3971;
  float _3972;
  float _3973;
  float _3974;
  float _3975;
  float _3976;
  float _3983;
  float _3986;
  float _3988;
  float _3995;
  float _3996;
  float _3997;
  float _4006;
  float _4007;
  float _4008;
  float _4009;
  float _4010;
  float _4012;
  float _4013;
  float _4015;
  float _4016;
  float _4021;
  float _4022;
  float _4023;
  float _4036;
  float _4037;
  float _4038;
  float _4039;
  float _4040;
  float _4041;
  float _4042;
  float _4043;
  float _4050;
  float _4054;
  float _4058;
  float _4060;
  float _4068;
  float _4074;
  float _4081;
  float _4087;
  float _4097;
  float _4105;
  float _4108;
  float _4111;
  float _4114;
  float _4144;
  float _4153;
  float _4154;
  float _4155;
  float _4175;
  float _4179;
  float _4182;
  float _4187;
  float _4190;
  float _4195;
  float _4198;
  float _4203;
  float _4204;
  float _4206;
  float _4207;
  float _4208;
  float _4210;
  float _4212;
  float _4217;
  float _4218;
  float _4219;
  float _4236;
  float _4247;
  float _4259;
  float _4267;
  float _4275;
  float _4283;
  float _4287;
  float _4288;
  float _4304;
  float _4305;
  float _4312;
  float _4313;
  float _4314;
  float _4333;
  float _4335;
  float _4336;
  float _4350;
  float _4357;
  float _4358;
  float _4359;
  float _4376;
  float _4390;
  uint _4422;
  float _4430;
  float _4436;
  float _4440;
  float _4452;
  float _4466;
  float _4467;
  float _4469;
  float _4470;
  float _4471;
  float _4472;
  float _4480;
  float _4481;
  float4 _4485;
  float _4497;
  float _4501;
  float _4510;
  float _4539;
  int _4542;
  float _4551;
  float _4554;
  float _4555;
  float _4556;
  float _4558;
  float _4559;
  float _4561;
  float _4562;
  float _4563;
  float _4564;
  float _4565;
  float _4568;
  float _4578;
  float _4586;
  float _4593;
  bool _4594;
  float _4618;
  float4 _4626;
  float4 _4662;
  float _4684;
  float _4685;
  float _4694;
  float _4695;
  float _4699;
  float _4700;
  float _4703;
  float _4704;
  float _4710;
  float _4711;
  float _4714;
  float _4717;
  float _4720;
  float _4727;
  float _4750;
  float _4751;
  float _4765;
  float _4766;
  float _4768;
  float _4784;
  float _4788;
  float _4805;
  float _4823;
  float _4862;
  float _4863;
  float _4864;
  float _4866;
  float _4867;
  float _4868;
  float _4870;
  float _4871;
  float _4872;
  float _4874;
  float _4875;
  float _4876;
  float _4878;
  float _4879;
  float _4880;
  float _4882;
  float _4883;
  float _4884;
  float _4885;
  float _4887;
  float _4888;
  float _4889;
  float _4890;
  int _4892;
  int _4893;
  float _4895;
  float _4896;
  float _4897;
  float _4898;
  float _4900;
  float _4901;
  float _4902;
  float _4903;
  float _4905;
  float _4906;
  float _4907;
  float _4908;
  float _4910;
  float _4911;
  float _4912;
  float _4914;
  float _4915;
  float _4916;
  float _4917;
  float _4921;
  float _4925;
  float _4929;
  float _4931;
  float _4937;
  float _4940;
  float _4943;
  float _4946;
  float _4951;
  float _4960;
  float _4964;
  float _4965;
  bool _4966;
  bool _4967;
  float _4971;
  float _4977;
  float _4980;
  float _4982;
  bool _4985;
  bool _4986;
  bool _4987;
  bool _4988;
  float _4998;
  float _4999;
  float _5010;
  float _5012;
  float _5013;
  float _5014;
  float _5019;
  float _5028;
  float _5031;
  float _5032;
  float _5033;
  float _5044;
  float _5046;
  float _5050;
  float _5057;
  float _5058;
  float _5059;
  float _5062;
  float _5065;
  float _5082;
  float _5083;
  float _5084;
  float _5102;
  float _5106;
  float _5129;
  bool _5132;
  bool _5133;
  bool _5134;
  bool _5135;
  float _5167;
  float _5173;
  float _5178;
  float _5185;
  float _5189;
  uint _5219;
  float _5228;
  float _5231;
  float _5237;
  float _5238;
  float _5239;
  float _5240;
  float _5241;
  float _5242;
  float _5263;
  float _5281;
  float _5282;
  float _5284;
  bool _5287;
  float _5288;
  float _5289;
  float _5290;
  bool _5291;
  float _5300;
  float _5303;
  float _5309;
  float _5332;
  float _5337;
  float _5339;
  float _5341;
  float _5347;
  float _5350;
  float _5351;
  float _5365;
  float _5400;
  float _5401;
  float _5402;
  float _5404;
  float _5405;
  float _5406;
  float _5408;
  float _5409;
  float _5410;
  float _5412;
  float _5413;
  float _5414;
  float _5418;
  float _5422;
  float _5426;
  float _5429;
  float _5432;
  float _5435;
  float _5436;
  float _5442;
  float _5448;
  float _5463;
  float _5464;
  float _5465;
  float _5469;
  float _5470;
  float _5471;
  float _5475;
  float _5476;
  float _5477;
  float _5488;
  float _5489;
  uint _5501;
  float _5510;
  float _5514;
  int _5535;
  float _5541;
  float _5542;
  float _5546;
  float _5553;
  float _5558;
  float _5561;
  float _5566;
  float _5575;
  float _5618;
  float _5619;
  float _5635;
  float _5636;
  float _5638;
  float _5650;
  float _5654;
  float _5658;
  float _5677;
  float _5693;
  float _5696;
  float _5697;
  float _5729;
  float _5730;
  float _5731;
  float _5733;
  float _5734;
  float _5735;
  float _5737;
  float _5738;
  float _5739;
  float _5741;
  float _5742;
  float _5743;
  float _5745;
  float _5746;
  float _5747;
  float _5749;
  float _5750;
  float _5751;
  float _5752;
  float _5754;
  float _5755;
  float _5756;
  float _5757;
  int _5759;
  int _5760;
  float _5762;
  float _5763;
  float _5764;
  float _5765;
  float _5767;
  float _5768;
  float _5769;
  float _5770;
  float _5772;
  float _5773;
  float _5774;
  float _5775;
  float _5777;
  float _5778;
  float _5779;
  float _5781;
  float _5782;
  float _5783;
  float _5784;
  float _5788;
  float _5792;
  float _5796;
  float _5798;
  float _5804;
  float _5807;
  float _5810;
  float _5813;
  float _5818;
  float _5827;
  float _5831;
  float _5832;
  bool _5833;
  bool _5834;
  float _5838;
  float _5844;
  float _5847;
  float _5849;
  bool _5852;
  bool _5853;
  bool _5854;
  bool _5855;
  float _5865;
  float _5866;
  float _5877;
  float _5879;
  float _5880;
  float _5881;
  float _5886;
  float _5895;
  float _5898;
  float _5899;
  float _5900;
  float _5911;
  float _5913;
  float _5917;
  float _5924;
  float _5925;
  float _5926;
  float _5929;
  float _5932;
  float _5949;
  float _5950;
  float _5951;
  float _5969;
  float _5973;
  float _5996;
  bool _5999;
  bool _6000;
  bool _6001;
  bool _6002;
  float _6034;
  float _6040;
  float _6045;
  float _6053;
  float _6057;
  uint _6087;
  float _6094;
  float _6110;
  float _6111;
  float _6112;
  float _6113;
  float _6114;
  float _6115;
  float _6116;
  float _6117;
  float _6118;
  int _6119;
  bool _6127;
  float4 _6147;
  float _6149;
  float _6150;
  float _6151;
  float _6152;
  float _6156;
  float _6161;
  float _6162;
  float _6164;
  float _6170;
  float _6192;
  float _6193;
  float _6209;
  float _6210;
  float _6212;
  float _6224;
  float _6228;
  float _6232;
  float _6249;
  float _6271;
  bool _6280;
  float _6305;
  float _6306;
  float _6307;
  float _6309;
  float _6310;
  float _6311;
  float _6313;
  float _6314;
  float _6315;
  float _6317;
  float _6318;
  float _6319;
  float _6321;
  float _6322;
  float _6323;
  float _6325;
  float _6326;
  float _6327;
  float _6328;
  float _6330;
  float _6331;
  float _6332;
  float _6333;
  int _6335;
  int _6336;
  float _6338;
  float _6339;
  float _6340;
  float _6341;
  float _6343;
  float _6344;
  float _6345;
  float _6346;
  float _6348;
  float _6349;
  float _6350;
  float _6351;
  float _6353;
  float _6354;
  float _6355;
  float _6357;
  float _6358;
  float _6359;
  float _6360;
  float _6364;
  float _6368;
  float _6372;
  float _6374;
  float _6380;
  float _6383;
  float _6386;
  float _6389;
  float _6394;
  float _6403;
  float _6407;
  float _6408;
  bool _6409;
  bool _6410;
  float _6414;
  float _6420;
  float _6423;
  float _6425;
  bool _6428;
  bool _6429;
  bool _6430;
  bool _6431;
  float _6441;
  float _6442;
  float _6453;
  float _6455;
  float _6456;
  float _6457;
  float _6462;
  float _6471;
  float _6474;
  float _6475;
  float _6476;
  float _6487;
  float _6489;
  float _6493;
  float _6500;
  float _6501;
  float _6502;
  float _6505;
  float _6508;
  float _6525;
  float _6526;
  float _6527;
  float _6545;
  float _6549;
  float _6572;
  bool _6575;
  bool _6576;
  bool _6577;
  bool _6578;
  float _6610;
  float _6616;
  float _6621;
  float _6629;
  float _6633;
  uint _6663;
  float _6671;
  float _6672;
  float _6673;
  float _6677;
  float _6682;
  float _6689;
  float _6711;
  float _6712;
  float _6728;
  float _6729;
  float _6731;
  float _6743;
  float _6747;
  float _6751;
  float _6768;
  float _6790;
  float _6823;
  float _6824;
  float _6825;
  float _6827;
  float _6828;
  float _6829;
  float _6831;
  float _6832;
  float _6833;
  float _6835;
  float _6836;
  float _6837;
  float _6839;
  float _6840;
  float _6841;
  float _6843;
  float _6844;
  float _6845;
  float _6846;
  float _6848;
  float _6849;
  float _6850;
  float _6851;
  int _6853;
  int _6854;
  float _6856;
  float _6857;
  float _6858;
  float _6859;
  float _6861;
  float _6862;
  float _6863;
  float _6864;
  float _6866;
  float _6867;
  float _6868;
  float _6869;
  float _6871;
  float _6872;
  float _6873;
  float _6875;
  float _6876;
  float _6877;
  float _6878;
  float _6882;
  float _6886;
  float _6890;
  float _6892;
  float _6898;
  float _6901;
  float _6904;
  float _6907;
  float _6912;
  float _6921;
  float _6925;
  float _6926;
  bool _6927;
  bool _6928;
  float _6932;
  float _6938;
  float _6941;
  float _6943;
  bool _6946;
  bool _6947;
  bool _6948;
  bool _6949;
  float _6959;
  float _6960;
  float _6971;
  float _6973;
  float _6974;
  float _6975;
  float _6980;
  float _6989;
  float _6992;
  float _6993;
  float _6994;
  float _7005;
  float _7007;
  float _7011;
  float _7018;
  float _7019;
  float _7020;
  float _7023;
  float _7026;
  float _7043;
  float _7044;
  float _7045;
  float _7063;
  float _7067;
  float _7090;
  bool _7093;
  bool _7094;
  bool _7095;
  bool _7096;
  float _7128;
  float _7134;
  float _7139;
  float _7147;
  float _7151;
  uint _7181;
  float _7195;
  float _7199;
  float _7207;
  float _7216;
  float _7241;
  float2 _7244;
  float _7247;
  float2 _7271;
  float _7282;
  float _7283;
  float _7284;
  float _7285;
  float _7286;
  float _7287;
  float _7294;
  float _7297;
  float _7299;
  float _7306;
  float _7307;
  float _7317;
  float _7318;
  float _7319;
  float _7321;
  float _7323;
  float _7326;
  float _7332;
  float _7333;
  float _7334;
  float _7347;
  float _7348;
  float _7349;
  float _7350;
  float _7351;
  float _7352;
  float _7353;
  float _7360;
  float _7364;
  float _7365;
  float _7369;
  float _7374;
  float _7380;
  float _7387;
  float _7393;
  float _7402;
  float _7410;
  float _7411;
  float _7413;
  float _7415;
  float _7423;
  float _7427;
  float _7448;
  float _7457;
  float _7458;
  float _7459;
  float _7472;
  float _7473;
  float _7474;
  float _7479;
  float _7483;
  float _7485;
  float _7491;
  float _7492;
  float _7496;
  float _7502;
  float _7506;
  float _7512;
  float _7515;
  float _7519;
  float _7528;
  float _7529;
  float _7530;
  float _7543;
  float _7544;
  float _7545;
  float _7546;
  float _7557;
  float _7568;
  float _7640;
  float _7641;
  float _7642;
  float _7649;
  float _7655;
  float _7656;
  float _7657;
  float _7658;
  float _7661;
  float _7663;
  float _7666;
  float _7668;
  float _7670;
  float _7676;
  float _7677;
  float _7683;
  bool _7684;
  float _7708;
  float _7713;
  float4 _7716;
  float4 _7721;
  float _7728;
  float _7729;
  float _7733;
  float _7739;
  float _7740;
  float _7747;
  float _7748;
  float4 _7753;
  float4 _7758;
  float _7762;
  float _7768;
  float _7769;
  float _7770;
  float _7771;
  float _7774;
  float _7777;
  float _7784;
  float _7790;
  bool _7791;
  float _7815;
  float _7820;
  float4 _7821;
  float4 _7825;
  float4 _7835;
  float4 _7839;
  float _7852;
  float _7853;
  float _7854;
  float _7855;
  float _7856;
  float _7862;
  float _7869;
  float _7870;
  float _7872;
  float _7873;
  float _7874;
  float _7875;
  float _7876;
  float _7897;
  float _7898;
  float _7899;
  float _7900;
  float _7901;
  float _7902;
  bool _7903;
  bool _7909;
  float _7945;
  float _7951;
  float _7958;
  float _7963;
  float _7970;
  float _7971;
  float _7972;
  float _7975;
  float _7995;
  float _7996;
  float _8002;
  float _8005;
  float _8008;
  float _8014;
  float _8015;
  float _8016;
  float _8040;
  float _8067;
  float4 _8068;
  float4 _8072;
  float _8077;
  float _8078;
  float _8088;
  float4 _8092;
  float4 _8096;
  float _8127;
  float4 _8128;
  float4 _8132;
  float4 _8142;
  float4 _8146;
  float _8171;
  float _8172;
  float _8229;
  float _8230;
  float _8234;
  float _8238;
  float _8239;
  float _8246;
  float _8247;
  float _8253;
  float _8254;
  float _8255;
  float _8256;
  float _8259;
  float _8261;
  float _8264;
  float _8266;
  float _8268;
  float _8274;
  float _8275;
  float _8281;
  bool _8282;
  float _8306;
  float _8311;
  float4 _8314;
  float4 _8319;
  float _8326;
  float _8327;
  float _8331;
  float _8337;
  float _8338;
  float _8345;
  float _8346;
  float4 _8351;
  float4 _8356;
  float _8360;
  float _8366;
  float _8367;
  float _8368;
  float _8369;
  float _8372;
  float _8375;
  float _8382;
  float _8388;
  bool _8389;
  float _8413;
  float _8418;
  float4 _8419;
  float4 _8423;
  float4 _8433;
  float4 _8437;
  float _8450;
  float _8451;
  float _8452;
  float _8453;
  float _8454;
  float _8455;
  float _8461;
  float _8468;
  float _8469;
  float _8471;
  float _8472;
  float _8473;
  float _8474;
  float _8475;
  float _8496;
  float _8497;
  float _8498;
  float _8499;
  float _8500;
  float _8501;
  bool _8502;
  bool _8508;
  float _8544;
  float _8550;
  float _8557;
  float _8562;
  float _8569;
  float _8570;
  float _8571;
  float _8574;
  float _8594;
  float _8595;
  float _8600;
  float _8603;
  float _8606;
  float _8612;
  float _8613;
  float _8614;
  float _8638;
  float _8665;
  float4 _8666;
  float4 _8670;
  float _8675;
  float _8676;
  float _8686;
  float4 _8690;
  float4 _8694;
  float _8725;
  float4 _8726;
  float4 _8730;
  float4 _8740;
  float4 _8744;
  float _8769;
  float _8770;
  float _8844;
  float _8855;
  float _8856;
  float _8857;
  float _8876;
  float _8877;
  float _8878;
  float _8879;
  float _8880;
  float _8881;
  float _8916;
  float _8925;
  float _8928;
  float _8935;
  float _8947;
  float _8949;
  float _8965;
  float _8967;
  float _8970;
  float _8973;
  float _8980;
  float _8982;
  float _8995;
  float _9008;
  float _9019;
  float _9021;
  float _9022;
  float _9024;
  float _9037;
  float _9038;
  float _9039;
  float _9048;
  float _9051;
  float _9063;
  float _9065;
  float _9086;
  float _9088;
  float _9091;
  float _9094;
  float _9101;
  float _9103;
  float _9116;
  float _9129;
  float _9145;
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
    _194 = _186 + 1.0f;
    _195 = _183 * 2.0f;
    _202 = (((1.0f - _186) * 3.0f) / ((_186 + 2.0f) * 2.0f)) * 0.07957747f;
    _203 = (_193 / exp2(log2(_194 - (_cloudPhaseConstFront * _195)) * 1.5f)) * _202;
    _205 = _cloudPhaseConstBack * _cloudPhaseConstBack;
    _211 = _205 + 1.0f;
    _212 = _cloudPhaseConstBack * -2.0f;
    _219 = (((1.0f - _205) * 3.0f) / ((_205 + 2.0f) * 2.0f)) * 0.039788734f;
    _221 = ((_193 / exp2(log2(_211 - (_212 * _183)) * 1.5f)) * _219) + _203;
    _227 = dot(float3(_125, _126, _127), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z));
    _229 = (_227 * _227) + 1.0f;
    _230 = _227 * 2.0f;
    _237 = (_229 / exp2(log2(_194 - (_230 * _cloudPhaseConstFront)) * 1.5f)) * _202;
    _245 = ((_229 / exp2(log2(_211 - (_212 * _227)) * 1.5f)) * _219) + _237;
    _248 = min(_cloudVisibleRange, _cloudVisibleRange);
    _249 = select(_141, _174, _124);
    if (_renderFlags.x > 0.5f) {
      if ((_cloudDensityVolumeInfo.y & 1) == 0) {
        _377 = 0.0f;
        _378 = 3.4028235e+38f;
        _379 = ((int)((uint)((uint)(1) << (_cloudDensityVolumeInfo.x & 31)) + (uint)(-1)));
      } else {
        if (!(_cloudDensityVolumeInfo.x == 0)) {
          _264 = 0;
          _265 = 3.4028235e+38f;
          _266 = 0.0f;
          _267 = 0;
          while(true) {
            _270 = __3__37__0__0__g_cloudDensityVolumes[_264]._relativeWorldToLocal[0].x;
            _271 = __3__37__0__0__g_cloudDensityVolumes[_264]._relativeWorldToLocal[1].x;
            _272 = __3__37__0__0__g_cloudDensityVolumes[_264]._relativeWorldToLocal[2].x;
            _274 = __3__37__0__0__g_cloudDensityVolumes[_264]._relativeWorldToLocal[0].y;
            _275 = __3__37__0__0__g_cloudDensityVolumes[_264]._relativeWorldToLocal[1].y;
            _276 = __3__37__0__0__g_cloudDensityVolumes[_264]._relativeWorldToLocal[2].y;
            _278 = __3__37__0__0__g_cloudDensityVolumes[_264]._relativeWorldToLocal[0].z;
            _279 = __3__37__0__0__g_cloudDensityVolumes[_264]._relativeWorldToLocal[1].z;
            _280 = __3__37__0__0__g_cloudDensityVolumes[_264]._relativeWorldToLocal[2].z;
            _282 = __3__37__0__0__g_cloudDensityVolumes[_264]._relativeWorldToLocal[0].w;
            _283 = __3__37__0__0__g_cloudDensityVolumes[_264]._relativeWorldToLocal[1].w;
            _284 = __3__37__0__0__g_cloudDensityVolumes[_264]._relativeWorldToLocal[2].w;
            _288 = mad(_278, _viewPos.z, mad(_274, _viewPos.y, (_270 * _viewPos.x))) + _282;
            _292 = mad(_279, _viewPos.z, mad(_275, _viewPos.y, (_271 * _viewPos.x))) + _283;
            _296 = mad(_280, _viewPos.z, mad(_276, _viewPos.y, (_272 * _viewPos.x))) + _284;
            _299 = mad(_278, _127, mad(_274, _126, (_270 * _125)));
            _302 = mad(_279, _127, mad(_275, _126, (_271 * _125)));
            _305 = mad(_280, _127, mad(_276, _126, (_272 * _125)));
            _306 = abs(_299);
            if (!(_306 < 1e-06f) || !(abs(_288) > 0.5f)) {
              _312 = abs(_302);
              if (!(_312 < 1e-06f) || !(abs(_292) > 0.5f)) {
                _318 = abs(_305);
                if (!(_318 < 1e-06f) || !(abs(_296) > 0.5f)) {
                  _333 = max(_306, 1e-06f) * select((_299 < 0.0f), -1.0f, 1.0f);
                  _334 = max(_312, 1e-06f) * select((_302 < 0.0f), -1.0f, 1.0f);
                  _335 = max(_318, 1e-06f) * select((_305 < 0.0f), -1.0f, 1.0f);
                  _339 = (-0.5f - _288) / _333;
                  _340 = (-0.5f - _292) / _334;
                  _341 = (-0.5f - _296) / _335;
                  _345 = (0.5f - _288) / _333;
                  _346 = (0.5f - _292) / _334;
                  _347 = (0.5f - _296) / _335;
                  _358 = max(max(max(min(_339, _345), min(_340, _346)), min(_341, _347)), 0.0f);
                  _359 = min(min(min(max(_339, _345), max(_340, _346)), max(_341, _347)), _249);
                  if (!(_359 < _358)) {
                    _368 = min(_265, _358);
                    _369 = max(_266, _359);
                    _370 = ((int)(_267) | (int)((int)((uint)(1) << (_264 & 31))));
                  } else {
                    _368 = _265;
                    _369 = _266;
                    _370 = _267;
                  }
                } else {
                  _368 = _265;
                  _369 = _266;
                  _370 = _267;
                }
              } else {
                _368 = _265;
                _369 = _266;
                _370 = _267;
              }
            } else {
              _368 = _265;
              _369 = _266;
              _370 = _267;
            }
            _371 = (uint)((uint)(_264)) + (uint)(1);
            if ((uint)_371 < (uint)_cloudDensityVolumeInfo.x) {
              _264 = _371;
              _265 = _368;
              _266 = _369;
              _267 = _370;
              continue;
            }
            _377 = _368;
            _378 = _369;
            _379 = _370;
            break;
          }
        } else {
          _377 = 3.4028235e+38f;
          _378 = 0.0f;
          _379 = 0;
        }
      }
      _385 = log2(exp2(log2(max(1.0f, (_cloudVisibleRange * 0.00033333333f))) * 0.0033333334f));
      _390 = 1;
      _391 = 0.0f;
      _392 = 0.0f;
      _393 = 0.0f;
      _394 = 0.0f;
      _395 = 0.0f;
      _396 = 0.0f;
      _397 = 0.0f;
      _398 = 0.0f;
      _399 = 0.0f;
      _400 = 0.0f;
      _401 = 0.0f;
      _402 = 0.0f;
      _403 = 0.0f;
      _404 = 0.0f;
      _405 = 0;
      _406 = 0;
      _407 = 128.0f;
      while(true) {
        _409 = (float)((int)(_405));
        _419 = (((exp2(select(((uint)_405 < (uint)12), (_409 * 0.33f), (_409 + -8.039999f)) * _385) + -1.0f) * (_248 + -128.0f)) / (exp2(_385 * 300.0f) + -1.0f)) + 128.0f;
        _420 = min(_419, _249);
        _422 = max(0.0f, (_420 - _407));
        _424 = (_422 * _140) + _407;
        _427 = _distanceScale * _422;
        _431 = (_424 * _125) + _viewPos.x;
        _432 = (_424 * _126) + _viewPos.y;
        _433 = (_424 * _127) + _viewPos.z;
        // [sem: _3__36__0__0__g_climateTex2_sampleLod]
        _455 = __3__36__0__0__g_climateTex2.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_climateTextureSize.x) >> 1))) + (_431 / _climateTextureOnePixelMeter.x)) / ((float)((int)(_climateTextureSize.x)))), (1.0f - ((((float)((int)((int)(_climateTextureSize.y) >> 1))) + (_433 / _climateTextureOnePixelMeter.y)) / ((float)((int)(_climateTextureSize.y)))))), 0.0f);
        _462 = select(((_424 >= _377) && (_424 <= _378)), _379, 0);
        _466 = select(((_420 >= _377) && (_420 <= _378)), _379, 0);
        _470 = (_420 * _125) + _viewPos.x;
        _471 = (_420 * _126) + _viewPos.y;
        _472 = (_420 * _127) + _viewPos.z;
        _476 = _470 - _viewPos.x;
        _477 = _472 - _viewPos.z;
        _481 = sqrt((_476 * _476) + (_477 * _477));
        _488 = _cloudAltitude - (max(((_481 * _481) + -400000.0f), 0.0f) * 1e-06f);
        _491 = _cloudDetailScale * 0.004f;
        _494 = _cloudBaseScale * 0.0004f;
        _499 = _earthRadius + _471;
        _508 = ((sqrt(((_472 * _472) + (_470 * _470)) + (_499 * _499)) - _488) - _earthRadius) / _cloudThickness;
        if (!((_508 < 0.0f) || (_508 > 1.0f))) {
          _532 = (((_cloudScrollMultiplier * 0.001f) * _cloudFlow) * _time.x) + _cloudSeed;
          _533 = _471 - _488;
          _549 = _491 / _494;
          _550 = _549 * _494;
          _552 = _549 * _532;
          _564 = saturate(max((_481 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
          _568 = (4.0f - (_564 * 3.0f)) * (_cloudDetailScale * 0.001884f);
          _572 = _550 * 4.355f;
          _589 = 1.0f - sqrt(saturate((1.0f - _508) * 1.4285715f));
          _611 = ((((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_491 * _470) - (_550 * _cloudScroll.x)), ((_533 * _491) - _552), ((_491 * _472) - (_550 * _cloudScroll.y))), 0.0f)).x)) * _cloudDetailRatio) * ((_564 * 0.4f) + 0.1f)) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_568 * _470) - (_572 * _cloudScroll.x)), ((_568 * _533) - (_552 * 4.355f)), ((_568 * _472) - (_572 * _cloudScroll.y))), 0.0f)).x)) * ((saturate(_508 * 4.0f) * 0.8f) + 0.2f);
          _618 = (saturate(((saturate(saturate(((_455.x + -1.5f) + (saturate((_cloudBaseDensity * 0.5f) + 0.175f) * 3.0f)) + ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_494 * (_470 - _cloudScroll.x)), ((_494 * _533) - _532), (_494 * (_472 - _cloudScroll.y))), 0.0f)).x) + -0.5f) * ((_cloudBaseContrast * 10.0f) + 1.0f))) - max((_589 * 0.5f), ((_589 * _589) * _589))) * saturate(_508 * 10.0f)) - _611) / (1.0f - _611)) * _cloudAlpha);
        } else {
          _618 = 0.0f;
        }
        _620 = (_cloudFadeRange > 1e-05f);
        if (_620) {
          _630 = saturate((((1.0f - _cloudNear) * _481) / max(1e-05f, _cloudFadeRange)) + _cloudNear);  // [sem: expr_sat]
        } else {
          _630 = 1.0f;  // [sem: expr_sat]
        }
        if (!((_466 == 0) || (_cloudDensityVolumeInfo.x == 0))) {
          _641 = 0.0f;
          _642 = 0;
          while(true) {
            _1006 = _641;
            if (!((((int)((uint)(1) << (_642 & 31))) & _466) == 0)) {
              _650 = __3__37__0__0__g_cloudDensityVolumes[_642]._relativeWorldToLocal[0].x;
              _651 = __3__37__0__0__g_cloudDensityVolumes[_642]._relativeWorldToLocal[1].x;
              _652 = __3__37__0__0__g_cloudDensityVolumes[_642]._relativeWorldToLocal[2].x;
              _654 = __3__37__0__0__g_cloudDensityVolumes[_642]._relativeWorldToLocal[0].y;
              _655 = __3__37__0__0__g_cloudDensityVolumes[_642]._relativeWorldToLocal[1].y;
              _656 = __3__37__0__0__g_cloudDensityVolumes[_642]._relativeWorldToLocal[2].y;
              _658 = __3__37__0__0__g_cloudDensityVolumes[_642]._relativeWorldToLocal[0].z;
              _659 = __3__37__0__0__g_cloudDensityVolumes[_642]._relativeWorldToLocal[1].z;
              _660 = __3__37__0__0__g_cloudDensityVolumes[_642]._relativeWorldToLocal[2].z;
              _662 = __3__37__0__0__g_cloudDensityVolumes[_642]._relativeWorldToLocal[0].w;
              _663 = __3__37__0__0__g_cloudDensityVolumes[_642]._relativeWorldToLocal[1].w;
              _664 = __3__37__0__0__g_cloudDensityVolumes[_642]._relativeWorldToLocal[2].w;
              _666 = __3__37__0__0__g_cloudDensityVolumes[_642]._shapeParameter.x;
              _667 = __3__37__0__0__g_cloudDensityVolumes[_642]._shapeParameter.z;
              _668 = __3__37__0__0__g_cloudDensityVolumes[_642]._shapeParameter.w;
              _670 = __3__37__0__0__g_cloudDensityVolumes[_642]._macroNoiseParameter.x;
              _671 = __3__37__0__0__g_cloudDensityVolumes[_642]._macroNoiseParameter.y;
              _672 = __3__37__0__0__g_cloudDensityVolumes[_642]._macroNoiseParameter.z;
              _673 = __3__37__0__0__g_cloudDensityVolumes[_642]._macroNoiseParameter.w;
              _675 = __3__37__0__0__g_cloudDensityVolumes[_642]._detailNoiseParameter.x;
              _676 = __3__37__0__0__g_cloudDensityVolumes[_642]._detailNoiseParameter.y;
              _677 = __3__37__0__0__g_cloudDensityVolumes[_642]._detailNoiseParameter.z;
              _678 = __3__37__0__0__g_cloudDensityVolumes[_642]._detailNoiseParameter.w;
              _680 = __3__37__0__0__g_cloudDensityVolumes[_642]._modeParameter.x;
              _681 = __3__37__0__0__g_cloudDensityVolumes[_642]._modeParameter.y;
              _683 = __3__37__0__0__g_cloudDensityVolumes[_642]._vortexParameter.x;
              _684 = __3__37__0__0__g_cloudDensityVolumes[_642]._vortexParameter.y;
              _685 = __3__37__0__0__g_cloudDensityVolumes[_642]._vortexParameter.z;
              _686 = __3__37__0__0__g_cloudDensityVolumes[_642]._vortexParameter.w;
              _688 = __3__37__0__0__g_cloudDensityVolumes[_642]._spiralParameter.x;
              _689 = __3__37__0__0__g_cloudDensityVolumes[_642]._spiralParameter.y;
              _690 = __3__37__0__0__g_cloudDensityVolumes[_642]._spiralParameter.z;
              _691 = __3__37__0__0__g_cloudDensityVolumes[_642]._spiralParameter.w;
              _693 = __3__37__0__0__g_cloudDensityVolumes[_642]._animationParameter.x;
              _694 = __3__37__0__0__g_cloudDensityVolumes[_642]._animationParameter.y;
              _695 = __3__37__0__0__g_cloudDensityVolumes[_642]._animationParameter.z;
              _696 = __3__37__0__0__g_cloudDensityVolumes[_642]._animationParameter.w;
              _698 = __3__37__0__0__g_cloudDensityVolumes[_642]._flowParameter.x;
              _699 = __3__37__0__0__g_cloudDensityVolumes[_642]._flowParameter.y;
              _700 = __3__37__0__0__g_cloudDensityVolumes[_642]._flowParameter.z;
              _702 = __3__37__0__0__g_cloudDensityVolumes[_642]._tornadoParameter.x;
              _703 = __3__37__0__0__g_cloudDensityVolumes[_642]._tornadoParameter.y;
              _704 = __3__37__0__0__g_cloudDensityVolumes[_642]._tornadoParameter.z;
              _705 = __3__37__0__0__g_cloudDensityVolumes[_642]._tornadoParameter.w;
              _709 = mad(_658, _472, mad(_654, _471, (_650 * _470))) + _662;
              _713 = mad(_659, _472, mad(_655, _471, (_651 * _470))) + _663;
              _717 = mad(_660, _472, mad(_656, _471, (_652 * _470))) + _664;
              _719 = abs(_713);
              _725 = max((abs(_709) + -0.5f), max((_719 + -0.5f), (abs(_717) + -0.5f)));
              if (!(_725 >= 0.0f)) {
                _728 = __3__37__0__0__g_cloudDensityVolumes[_642]._shapeParameter.y;
                _731 = max((saturate(_728) * 0.5f), 0.0001f);
                _734 = saturate((_731 + _725) / _731);  // [sem: expr_sat]
                _739 = 1.0f - ((_734 * _734) * (3.0f - (_734 * 2.0f)));
                if (!(_739 <= 0.0f)) {
                  _748 = sqrt((_717 * _717) + (_709 * _709)) * 2.0f;
                  _752 = saturate(1.0f - (_748 / max(_684, 0.0001f)));  // [sem: expr_sat]
                  _753 = _time.x * _696;
                  _754 = (_680 == 1);
                  _755 = (_680 == 2);
                  if (_754) {
                    _832 = exp2(log2(_752) * max(_691, 0.0001f));
                    _834 = max(_690, 0.0001f);
                    _838 = _713 / (((max(_689, 0.0001f) - _834) * _832) + _834);
                    _845 = (((_752 * _752) * _683) * ((_748 * _685) + _713)) - (_752 * _753);
                    _846 = sin(_845);
                    _847 = cos(_845);
                    _850 = (_847 * _709) - (_846 * _717);
                    _853 = (_847 * _717) + (_846 * _709);
                    if (_755) {
                      _855 = 0.0f;
                      _856 = 1.0f;
                      _857 = _832;
                      _858 = _752;
                      _859 = _850;
                      _860 = _838;
                      _861 = _853;
                      _881 = _856;
                      _882 = _857;
                      _883 = _858;
                      _884 = _859;
                      _885 = _860;
                      _886 = _861;
                      _887 = max(_855, ((_719 * 2.0f) + -1.0f));
                    } else {
                      _866 = _832;
                      _867 = _850;
                      _868 = _838;
                      _869 = _853;
                      _870 = _867 * 2.0f;
                      _871 = _868 * 2.0f;
                      _872 = _869 * 2.0f;
                      _881 = 1.0f;
                      _882 = _866;
                      _883 = _752;
                      _884 = _867;
                      _885 = _868;
                      _886 = _869;
                      _887 = (sqrt(((_871 * _871) + (_870 * _870)) + (_872 * _872)) + -1.0f);
                    }
                  } else {
                    if (_755) {
                      _759 = saturate(_713 + 0.5f);  // [sem: expr_sat]
                      _765 = max(_702, 0.0001f);
                      _768 = ((max(_703, 0.0001f) - _765) * exp2(log2(_759) * max(_704, 0.0001f))) + _765;
                      _770 = atan(_717 / _709);
                      _773 = (_709 < 0.0f);
                      _774 = (_709 == 0.0f);
                      _775 = (_717 >= 0.0f);
                      _776 = (_717 < 0.0f);
                      _786 = max(((float)((uint)((uint)(_681)))), 1.0f);
                      _787 = _759 * _685;
                      _798 = _768 * _678;
                      _800 = max((_768 - _798), 0.0f);
                      _801 = _748 - _800;
                      _802 = _800 * (acos(min(max(cos(((((_787 * -6.2831855f) - _753) + select((_774 && _775), 1.5707964f, select((_774 && _776), -1.5707964f, select((_773 && _776), (_770 + -3.1415927f), select((_773 && _775), (_770 + 3.1415927f), _770))))) * _786) + _688), -1.0f), 1.0f)) / _786);
                      _807 = _748 - _768;
                      _816 = saturate(1.0f - (_748 / _768));  // [sem: expr_sat]
                      _819 = ((_816 + _787) * _683) - _753;
                      _820 = sin(_819);
                      _821 = cos(_819);
                      _855 = ((saturate(_686) * (((-0.0f - _807) - _798) + sqrt((_801 * _801) + (_802 * _802)))) + _807);
                      _856 = _768;
                      _857 = 0.0f;
                      _858 = _816;
                      _859 = ((_821 * _709) - (_820 * _717));
                      _860 = _713;
                      _861 = ((_821 * _717) + (_820 * _709));
                      _881 = _856;
                      _882 = _857;
                      _883 = _858;
                      _884 = _859;
                      _885 = _860;
                      _886 = _861;
                      _887 = max(_855, ((_719 * 2.0f) + -1.0f));
                    } else {
                      _866 = 0.0f;
                      _867 = _709;
                      _868 = _713;
                      _869 = _717;
                      _870 = _867 * 2.0f;
                      _871 = _868 * 2.0f;
                      _872 = _869 * 2.0f;
                      _881 = 1.0f;
                      _882 = _866;
                      _883 = _752;
                      _884 = _867;
                      _885 = _868;
                      _886 = _869;
                      _887 = (sqrt(((_871 * _871) + (_870 * _870)) + (_872 * _872)) + -1.0f);
                    }
                  }
                  if (_671 > 0.0f) {
                    _890 = _time.x * _694;
                    _894 = max(_670, 0.0001f);
                    _912 = (_887 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_890 * _698) + _672) + (_894 * _884)), (((_890 * _699) + _673) + (_894 * _885)), (((_890 * _700) + _677) + (_894 * _886))), 0.0f)).x) + -0.5f) * _671));
                  } else {
                    _912 = _887;
                  }
                  if (_754 && (_686 > 0.0f)) {
                    _917 = atan(_717 / _709);
                    _920 = (_709 < 0.0f);
                    _921 = (_709 == 0.0f);
                    _922 = (_717 >= 0.0f);
                    _923 = (_717 < 0.0f);
                    _945 = (_912 - (((_686 * 0.5f) * _883) * cos(((((_748 * _685) - _753) + select((_921 && _922), 1.5707964f, select((_921 && _923), -1.5707964f, select((_920 && _923), (_917 + -3.1415927f), select((_920 && _922), (_917 + 3.1415927f), _917))))) * max(((float)((uint)((uint)(_681)))), 1.0f)) + _688)));
                  } else {
                    _945 = _912;
                  }
                  if (_755 && (_705 > 0.0f)) {
                    _953 = max(_945, ((_881 * _705) - _748));
                  } else {
                    _953 = _945;
                  }
                  _955 = max(_668, 0.0001f);
                  _961 = saturate((((_667 - (_882 * _693)) + _953) + _955) / (_955 * 2.0f));  // [sem: expr_sat]
                  _966 = 1.0f - ((_961 * _961) * (3.0f - (_961 * 2.0f)));
                  if (!((_966 >= 1.0f) || ((_676 <= 0.0f) || (_966 <= 0.0f)))) {
                    _973 = _time.x * _695;
                    _977 = max(_675, 0.0001f);
                    // [sem: expr_sat]
                    _1001 = saturate(_966 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_973 * _698) + _672) + (_977 * _884)), (((_973 * _699) + _673) + (_977 * _885)), (((_973 * _700) + _677) + (_977 * _886))), 0.0f)).x) * _676) * saturate(1.0f - abs((_966 * 2.0f) + -1.0f))));
                  } else {
                    _1001 = _966;  // [sem: expr_sat]
                  }
                  _1006 = (((_739 * _666) * _1001) + _641);
                } else {
                  _1006 = _641;
                }
              } else {
                _1006 = _641;
              }
            } else {
              _1006 = _641;
            }
            _1007 = (uint)((uint)(_642)) + (uint)(1);
            if ((uint)_1007 < (uint)_cloudDensityVolumeInfo.x) {
              _641 = _1006;
              _642 = _1007;
              continue;
            }
            while(true) {
              _1012 = saturate(_1006);  // [sem: _1006_sat]
              break;
            }
            break;
          }
        } else {
          _1012 = 0.0f;  // [sem: _1006_sat]
        }
        _1015 = (saturate(_1012 + (_630 * _618)) > 0.001f);
        if ((_406 != 0) && _1015) {
          _4403 = _407;
          _4404 = 0;
          _4405 = ((int)((uint)((uint)(_405)) + (uint)(-2)));
          _4406 = _404;
          _4407 = _403;
          _4408 = _402;
          _4409 = _401;
          _4410 = _400;
          _4411 = _399;
          _4412 = _398;
          _4413 = _397;
          _4414 = _396;
          _4415 = _395;
          _4416 = _394;
          _4417 = _393;
          _4418 = _392;
          _4419 = _391;
          _4420 = _390;
          _4421 = 0;
        } else {
          _1021 = ((uint)_405 < (uint)298);
          _1023 = ((int)(uint)(_1015)) ^ 1;
          _1026 = (uint)((uint)(_405)) + (uint)((uint)(select(_1021, _1023, 0)));
          _1028 = _cloudThickness + _cloudAltitude;
          if (!(_419 < _249) || !(((_379 != 0) && (_419 < _378)) || (_432 < _1028))) {
            _1038 = (_viewPos.y > _1028);
          } else {
            _1038 = true;
          }
          _1047 = saturate((_424 + -4000.0f) * 0.001f);  // [sem: expr_sat]
          _1054 = _432 + _earthRadius;
          _1055 = _431 * _431;
          _1057 = _433 * _433;
          _1058 = _1057 + _1055;
          _1060 = sqrt(_1058 + (_1054 * _1054));
          _1061 = _431 / _1060;
          _1062 = _1054 / _1060;
          _1063 = _433 / _1060;
          _1064 = _1060 - _earthRadius;
          if (_1064 > 0.0f) {
            _1067 = dot(float3(_1061, _1062, _1063), float3(_125, _126, _127));
            _1077 = min(max(_1064, 16.0f), (_atmosphereThickness + -16.0f));
            _1085 = max(_1077, 0.0f);
            _1092 = (-0.0f - sqrt((_1085 + (_earthRadius * 2.0f)) * _1085)) / (_1085 + _earthRadius);
            _1093 = (_1067 > _1092);
            if (_1093) {
              _1115 = ((exp2(log2(saturate((_1067 - _1092) / (1.0f - _1092))) * 0.2f) * 0.4921875f) + 0.50390625f);
            } else {
              _1115 = ((exp2(log2(saturate((_1092 - _1067) / (_1092 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
            }
            _1117 = (exp2(log2(saturate((_1077 + -16.0f) / (_atmosphereThickness + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f;
            // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod]
            _1124 = __3__36__0__0__g_texPrecomputedLUTMultiGatherAccum.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1117, _1115, ((1.0f - exp2(-1.1541561f - (dot(float3(_1061, _1062, _1063), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z)) * 4.039546f))) * 1.0280913f)), 0.0f);
            if (_1093) {
              _1154 = ((exp2(log2(saturate((_1067 - _1092) / (1.0f - _1092))) * 0.2f) * 0.4921875f) + 0.50390625f);
            } else {
              _1154 = ((exp2(log2(saturate((_1092 - _1067) / (_1092 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
            }
            // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod]
            _1160 = __3__36__0__0__g_texPrecomputedLUTMultiGatherAccum.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1117, _1154, ((1.0f - exp2(-1.1541561f - (dot(float3(_1061, _1062, _1063), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z)) * 4.039546f))) * 1.0280913f)), 0.0f);
            _1168 = _1124.x;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1169 = _1124.y;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1170 = _1124.z;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1171 = (_1160.x * 0.25f);  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1172 = (_1160.y * 0.25f);  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1173 = (_1160.z * 0.25f);  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
          } else {
            _1168 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1169 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1170 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1171 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1172 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1173 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
          }
          _1175 = _431 - _viewPos.x;
          _1176 = _433 - _viewPos.z;
          if (_1047 < 0.9999f) {
            _1179 = _432 - _viewPos.y;
            _1186 = _431 - (_staticShadowPosition[1].x);
            _1187 = _432 - (_staticShadowPosition[1].y);
            _1188 = _433 - (_staticShadowPosition[1].z);
            _1208 = mad((_shadowProjRelativeTexScale[1][0].z), _1188, mad((_shadowProjRelativeTexScale[1][0].y), _1187, ((_shadowProjRelativeTexScale[1][0].x) * _1186))) + (_shadowProjRelativeTexScale[1][0].w);
            _1212 = mad((_shadowProjRelativeTexScale[1][1].z), _1188, mad((_shadowProjRelativeTexScale[1][1].y), _1187, ((_shadowProjRelativeTexScale[1][1].x) * _1186))) + (_shadowProjRelativeTexScale[1][1].w);
            _1216 = mad((_shadowProjRelativeTexScale[1][2].z), _1188, mad((_shadowProjRelativeTexScale[1][2].y), _1187, ((_shadowProjRelativeTexScale[1][2].x) * _1186))) + (_shadowProjRelativeTexScale[1][2].w);
            _1217 = 2.0f / _shadowSizeAndInvSize.y;
            _1218 = 1.0f - _1217;
            if (!(((!(_1208 <= _1218)) || (!(_1208 >= _1217))) || (!(_1212 <= _1218)))) {
              _1229 = (_1216 >= 0.0001f) && ((_1216 <= 1.0f) && (_1212 >= _1217));
              _1236 = select(_1229, _1208, 0.0f);
              _1237 = select(_1229, _1212, 0.0f);
              _1238 = select(_1229, _1216, 0.0f);
              _1239 = select(_1229, 0.0002f, 0.0f);
              _1240 = ((int)(uint)(_1229));
            } else {
              _1236 = 0.0f;
              _1237 = 0.0f;
              _1238 = 0.0f;
              _1239 = 0.0f;
              _1240 = 0;
            }
            _1245 = _431 - (_staticShadowPosition[0].x);
            _1246 = _432 - (_staticShadowPosition[0].y);
            _1247 = _433 - (_staticShadowPosition[0].z);
            _1267 = mad((_shadowProjRelativeTexScale[0][0].z), _1247, mad((_shadowProjRelativeTexScale[0][0].y), _1246, ((_shadowProjRelativeTexScale[0][0].x) * _1245))) + (_shadowProjRelativeTexScale[0][0].w);
            _1271 = mad((_shadowProjRelativeTexScale[0][1].z), _1247, mad((_shadowProjRelativeTexScale[0][1].y), _1246, ((_shadowProjRelativeTexScale[0][1].x) * _1245))) + (_shadowProjRelativeTexScale[0][1].w);
            _1275 = mad((_shadowProjRelativeTexScale[0][2].z), _1247, mad((_shadowProjRelativeTexScale[0][2].y), _1246, ((_shadowProjRelativeTexScale[0][2].x) * _1245))) + (_shadowProjRelativeTexScale[0][2].w);
            if (!(((!(_1267 >= _1217)) || (!(_1267 <= _1218))) || (!(_1271 <= _1218)))) {
              _1286 = (_1275 >= 0.0001f) && ((_1271 >= _1217) && (_1275 <= 1.0f));
              _1294 = select(_1286, _1267, _1236);
              _1295 = select(_1286, _1271, _1237);
              _1296 = select(_1286, _1275, _1238);
              _1297 = select(_1286, 0.0002f, _1239);
              _1298 = select(_1286, 1, _1240);
              _1299 = select(_1286, 0, _1240);
            } else {
              _1294 = _1236;
              _1295 = _1237;
              _1296 = _1238;
              _1297 = _1239;
              _1298 = _1240;
              _1299 = _1240;
            }
            [branch]
            if (!(_1298 == 0)) {
              // [sem: expr_sat]
              _1311 = saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1294, _1295, ((float)((uint)((uint)(_1299))))), (_1296 - _1297))).x));
            } else {
              _1311 = 1.0f;  // [sem: expr_sat]
            }
            _1331 = mad((_terrainShadowProjRelativeTexScale[0].z), _1176, mad((_terrainShadowProjRelativeTexScale[0].y), _1179, ((_terrainShadowProjRelativeTexScale[0].x) * _1175))) + (_terrainShadowProjRelativeTexScale[0].w);
            _1335 = mad((_terrainShadowProjRelativeTexScale[1].z), _1176, mad((_terrainShadowProjRelativeTexScale[1].y), _1179, ((_terrainShadowProjRelativeTexScale[1].x) * _1175))) + (_terrainShadowProjRelativeTexScale[1].w);
            _1339 = mad((_terrainShadowProjRelativeTexScale[2].z), _1176, mad((_terrainShadowProjRelativeTexScale[2].y), _1179, ((_terrainShadowProjRelativeTexScale[2].x) * _1175))) + (_terrainShadowProjRelativeTexScale[2].w);
            if (saturate(_1331) == _1331) {
              if ((_1339 >= 0.0001f) && ((_1339 <= 1.0f) && (saturate(_1335) == _1335))) {
                // [sem: expr_sat]
                _1358 = saturate(1.0f - ((__3__36__0__0__g_terrainShadowDepth.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float2(_1331, _1335), (_1339 + -0.005f))).x));
              } else {
                _1358 = 1.0f;  // [sem: expr_sat]
              }
            } else {
              _1358 = 1.0f;  // [sem: expr_sat]
            }
            _1359 = min(_1311, _1358);
            _1364 = (lerp(_1359, 1.0f, _1047));  // [sem: blended]
          } else {
            _1364 = 1.0f;  // [sem: blended]
          }
          _1373 = max(_1064, 0.01f);
          _1374 = -0.0f - _1373;
          _1383 = exp2((_1374 / _rayleighScaledHeight) * 1.442695f);
          _1384 = exp2((_1374 / _mieScaledHeight) * 1.442695f);
          _1387 = (_1175 * _1175) + (_1176 * _1176);
          _1388 = sqrt(_1387);
          _1392 = max(((_1388 * _1388) + -400000.0f), 0.0f) * 1e-06f;
          _1393 = _cloudAltitude - _1392;
          _1394 = _earthRadius + _432;
          _1400 = ((sqrt((_1394 * _1394) + _1058) - _earthRadius) - _1393) / _cloudThickness;
          if (!((_1400 < 0.0f) || (_1400 > 1.0f))) {
            _1424 = (((_cloudScrollMultiplier * 0.001f) * _cloudFlow) * _time.x) + _cloudSeed;
            _1425 = _432 - _1393;
            _1441 = _491 / _494;
            _1442 = _1441 * _494;
            _1444 = _1441 * _1424;
            _1460 = (4.0f - (saturate(max((_1388 + -2500.0f), 0.0f) * 0.05f) * 3.0f)) * (_cloudDetailScale * 0.001884f);
            _1464 = _1442 * 4.355f;
            _1481 = 1.0f - sqrt(saturate((1.0f - _1400) * 1.4285715f));
            _1500 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_491 * _431) - (_1442 * _cloudScroll.x)), ((_1425 * _491) - _1444), ((_491 * _433) - (_1442 * _cloudScroll.y))), 0.0f)).x)) * _cloudDetailRatio) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_1460 * _431) - (_1464 * _cloudScroll.x)), ((_1460 * _1425) - (_1444 * 4.355f)), ((_1460 * _433) - (_1464 * _cloudScroll.y))), 0.0f)).x)) * ((saturate(_1400 * 4.0f) * 0.8f) + 0.2f);
            _1507 = (saturate(((saturate(saturate(((_455.x + -1.5f) + (saturate((_cloudBaseDensity * 0.5f) + 0.175f) * 3.0f)) + ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_494 * (_431 - _cloudScroll.x)), ((_1425 * _494) - _1424), (_494 * (_433 - _cloudScroll.y))), 0.0f)).x) + -0.5f) * ((_cloudBaseContrast * 10.0f) + 1.0f))) - max((_1481 * 0.5f), ((_1481 * _1481) * _1481))) * saturate(_1400 * 10.0f)) - _1500) / (1.0f - _1500)) * _cloudAlpha);
          } else {
            _1507 = 0.0f;
          }
          if (_620) {
            _1517 = saturate(((_1388 * (1.0f - _cloudNear)) / max(1e-05f, _cloudFadeRange)) + _cloudNear);  // [sem: expr_sat]
          } else {
            _1517 = 1.0f;  // [sem: expr_sat]
          }
          if (!((_462 == 0) || (_cloudDensityVolumeInfo.x == 0))) {
            _1528 = 0.0f;
            _1529 = 0;
            while(true) {
              _1893 = _1528;
              if (!((((int)((uint)(1) << (_1529 & 31))) & _462) == 0)) {
                _1537 = __3__37__0__0__g_cloudDensityVolumes[_1529]._relativeWorldToLocal[0].x;
                _1538 = __3__37__0__0__g_cloudDensityVolumes[_1529]._relativeWorldToLocal[1].x;
                _1539 = __3__37__0__0__g_cloudDensityVolumes[_1529]._relativeWorldToLocal[2].x;
                _1541 = __3__37__0__0__g_cloudDensityVolumes[_1529]._relativeWorldToLocal[0].y;
                _1542 = __3__37__0__0__g_cloudDensityVolumes[_1529]._relativeWorldToLocal[1].y;
                _1543 = __3__37__0__0__g_cloudDensityVolumes[_1529]._relativeWorldToLocal[2].y;
                _1545 = __3__37__0__0__g_cloudDensityVolumes[_1529]._relativeWorldToLocal[0].z;
                _1546 = __3__37__0__0__g_cloudDensityVolumes[_1529]._relativeWorldToLocal[1].z;
                _1547 = __3__37__0__0__g_cloudDensityVolumes[_1529]._relativeWorldToLocal[2].z;
                _1549 = __3__37__0__0__g_cloudDensityVolumes[_1529]._relativeWorldToLocal[0].w;
                _1550 = __3__37__0__0__g_cloudDensityVolumes[_1529]._relativeWorldToLocal[1].w;
                _1551 = __3__37__0__0__g_cloudDensityVolumes[_1529]._relativeWorldToLocal[2].w;
                _1553 = __3__37__0__0__g_cloudDensityVolumes[_1529]._shapeParameter.x;
                _1554 = __3__37__0__0__g_cloudDensityVolumes[_1529]._shapeParameter.z;
                _1555 = __3__37__0__0__g_cloudDensityVolumes[_1529]._shapeParameter.w;
                _1557 = __3__37__0__0__g_cloudDensityVolumes[_1529]._macroNoiseParameter.x;
                _1558 = __3__37__0__0__g_cloudDensityVolumes[_1529]._macroNoiseParameter.y;
                _1559 = __3__37__0__0__g_cloudDensityVolumes[_1529]._macroNoiseParameter.z;
                _1560 = __3__37__0__0__g_cloudDensityVolumes[_1529]._macroNoiseParameter.w;
                _1562 = __3__37__0__0__g_cloudDensityVolumes[_1529]._detailNoiseParameter.x;
                _1563 = __3__37__0__0__g_cloudDensityVolumes[_1529]._detailNoiseParameter.y;
                _1564 = __3__37__0__0__g_cloudDensityVolumes[_1529]._detailNoiseParameter.z;
                _1565 = __3__37__0__0__g_cloudDensityVolumes[_1529]._detailNoiseParameter.w;
                _1567 = __3__37__0__0__g_cloudDensityVolumes[_1529]._modeParameter.x;
                _1568 = __3__37__0__0__g_cloudDensityVolumes[_1529]._modeParameter.y;
                _1570 = __3__37__0__0__g_cloudDensityVolumes[_1529]._vortexParameter.x;
                _1571 = __3__37__0__0__g_cloudDensityVolumes[_1529]._vortexParameter.y;
                _1572 = __3__37__0__0__g_cloudDensityVolumes[_1529]._vortexParameter.z;
                _1573 = __3__37__0__0__g_cloudDensityVolumes[_1529]._vortexParameter.w;
                _1575 = __3__37__0__0__g_cloudDensityVolumes[_1529]._spiralParameter.x;
                _1576 = __3__37__0__0__g_cloudDensityVolumes[_1529]._spiralParameter.y;
                _1577 = __3__37__0__0__g_cloudDensityVolumes[_1529]._spiralParameter.z;
                _1578 = __3__37__0__0__g_cloudDensityVolumes[_1529]._spiralParameter.w;
                _1580 = __3__37__0__0__g_cloudDensityVolumes[_1529]._animationParameter.x;
                _1581 = __3__37__0__0__g_cloudDensityVolumes[_1529]._animationParameter.y;
                _1582 = __3__37__0__0__g_cloudDensityVolumes[_1529]._animationParameter.z;
                _1583 = __3__37__0__0__g_cloudDensityVolumes[_1529]._animationParameter.w;
                _1585 = __3__37__0__0__g_cloudDensityVolumes[_1529]._flowParameter.x;
                _1586 = __3__37__0__0__g_cloudDensityVolumes[_1529]._flowParameter.y;
                _1587 = __3__37__0__0__g_cloudDensityVolumes[_1529]._flowParameter.z;
                _1589 = __3__37__0__0__g_cloudDensityVolumes[_1529]._tornadoParameter.x;
                _1590 = __3__37__0__0__g_cloudDensityVolumes[_1529]._tornadoParameter.y;
                _1591 = __3__37__0__0__g_cloudDensityVolumes[_1529]._tornadoParameter.z;
                _1592 = __3__37__0__0__g_cloudDensityVolumes[_1529]._tornadoParameter.w;
                _1596 = mad(_1545, _433, mad(_1541, _432, (_1537 * _431))) + _1549;
                _1600 = mad(_1546, _433, mad(_1542, _432, (_1538 * _431))) + _1550;
                _1604 = mad(_1547, _433, mad(_1543, _432, (_1539 * _431))) + _1551;
                _1606 = abs(_1600);
                _1612 = max((abs(_1596) + -0.5f), max((_1606 + -0.5f), (abs(_1604) + -0.5f)));
                if (!(_1612 >= 0.0f)) {
                  _1615 = __3__37__0__0__g_cloudDensityVolumes[_1529]._shapeParameter.y;
                  _1618 = max((saturate(_1615) * 0.5f), 0.0001f);
                  _1621 = saturate((_1618 + _1612) / _1618);  // [sem: expr_sat]
                  _1626 = 1.0f - ((_1621 * _1621) * (3.0f - (_1621 * 2.0f)));
                  if (!(_1626 <= 0.0f)) {
                    _1635 = sqrt((_1604 * _1604) + (_1596 * _1596)) * 2.0f;
                    _1639 = saturate(1.0f - (_1635 / max(_1571, 0.0001f)));  // [sem: expr_sat]
                    _1640 = _time.x * _1583;
                    _1641 = (_1567 == 1);
                    _1642 = (_1567 == 2);
                    if (_1641) {
                      _1719 = exp2(log2(_1639) * max(_1578, 0.0001f));
                      _1721 = max(_1577, 0.0001f);
                      _1725 = _1600 / (((max(_1576, 0.0001f) - _1721) * _1719) + _1721);
                      _1732 = (((_1639 * _1639) * _1570) * ((_1635 * _1572) + _1600)) - (_1639 * _1640);
                      _1733 = sin(_1732);
                      _1734 = cos(_1732);
                      _1737 = (_1734 * _1596) - (_1733 * _1604);
                      _1740 = (_1734 * _1604) + (_1733 * _1596);
                      if (_1642) {
                        _1742 = 0.0f;
                        _1743 = 1.0f;
                        _1744 = _1719;
                        _1745 = _1639;
                        _1746 = _1737;
                        _1747 = _1725;
                        _1748 = _1740;
                        _1768 = _1743;
                        _1769 = _1744;
                        _1770 = _1745;
                        _1771 = _1746;
                        _1772 = _1747;
                        _1773 = _1748;
                        _1774 = max(_1742, ((_1606 * 2.0f) + -1.0f));
                      } else {
                        _1753 = _1719;
                        _1754 = _1737;
                        _1755 = _1725;
                        _1756 = _1740;
                        _1757 = _1754 * 2.0f;
                        _1758 = _1755 * 2.0f;
                        _1759 = _1756 * 2.0f;
                        _1768 = 1.0f;
                        _1769 = _1753;
                        _1770 = _1639;
                        _1771 = _1754;
                        _1772 = _1755;
                        _1773 = _1756;
                        _1774 = (sqrt(((_1758 * _1758) + (_1757 * _1757)) + (_1759 * _1759)) + -1.0f);
                      }
                    } else {
                      if (_1642) {
                        _1646 = saturate(_1600 + 0.5f);  // [sem: expr_sat]
                        _1652 = max(_1589, 0.0001f);
                        _1655 = ((max(_1590, 0.0001f) - _1652) * exp2(log2(_1646) * max(_1591, 0.0001f))) + _1652;
                        _1657 = atan(_1604 / _1596);
                        _1660 = (_1596 < 0.0f);
                        _1661 = (_1596 == 0.0f);
                        _1662 = (_1604 >= 0.0f);
                        _1663 = (_1604 < 0.0f);
                        _1673 = max(((float)((uint)((uint)(_1568)))), 1.0f);
                        _1674 = _1646 * _1572;
                        _1685 = _1655 * _1565;
                        _1687 = max((_1655 - _1685), 0.0f);
                        _1688 = _1635 - _1687;
                        _1689 = _1687 * (acos(min(max(cos(((((_1674 * -6.2831855f) - _1640) + select((_1661 && _1662), 1.5707964f, select((_1661 && _1663), -1.5707964f, select((_1660 && _1663), (_1657 + -3.1415927f), select((_1660 && _1662), (_1657 + 3.1415927f), _1657))))) * _1673) + _1575), -1.0f), 1.0f)) / _1673);
                        _1694 = _1635 - _1655;
                        _1703 = saturate(1.0f - (_1635 / _1655));  // [sem: expr_sat]
                        _1706 = ((_1703 + _1674) * _1570) - _1640;
                        _1707 = sin(_1706);
                        _1708 = cos(_1706);
                        _1742 = ((saturate(_1573) * (((-0.0f - _1694) - _1685) + sqrt((_1688 * _1688) + (_1689 * _1689)))) + _1694);
                        _1743 = _1655;
                        _1744 = 0.0f;
                        _1745 = _1703;
                        _1746 = ((_1708 * _1596) - (_1707 * _1604));
                        _1747 = _1600;
                        _1748 = ((_1708 * _1604) + (_1707 * _1596));
                        _1768 = _1743;
                        _1769 = _1744;
                        _1770 = _1745;
                        _1771 = _1746;
                        _1772 = _1747;
                        _1773 = _1748;
                        _1774 = max(_1742, ((_1606 * 2.0f) + -1.0f));
                      } else {
                        _1753 = 0.0f;
                        _1754 = _1596;
                        _1755 = _1600;
                        _1756 = _1604;
                        _1757 = _1754 * 2.0f;
                        _1758 = _1755 * 2.0f;
                        _1759 = _1756 * 2.0f;
                        _1768 = 1.0f;
                        _1769 = _1753;
                        _1770 = _1639;
                        _1771 = _1754;
                        _1772 = _1755;
                        _1773 = _1756;
                        _1774 = (sqrt(((_1758 * _1758) + (_1757 * _1757)) + (_1759 * _1759)) + -1.0f);
                      }
                    }
                    if (_1558 > 0.0f) {
                      _1777 = _time.x * _1581;
                      _1781 = max(_1557, 0.0001f);
                      _1799 = (_1774 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_1777 * _1585) + _1559) + (_1781 * _1771)), (((_1777 * _1586) + _1560) + (_1781 * _1772)), (((_1777 * _1587) + _1564) + (_1781 * _1773))), 0.0f)).x) + -0.5f) * _1558));
                    } else {
                      _1799 = _1774;
                    }
                    if (_1641 && (_1573 > 0.0f)) {
                      _1804 = atan(_1604 / _1596);
                      _1807 = (_1596 < 0.0f);
                      _1808 = (_1596 == 0.0f);
                      _1809 = (_1604 >= 0.0f);
                      _1810 = (_1604 < 0.0f);
                      _1832 = (_1799 - (((_1573 * 0.5f) * _1770) * cos(((((_1635 * _1572) - _1640) + select((_1808 && _1809), 1.5707964f, select((_1808 && _1810), -1.5707964f, select((_1807 && _1810), (_1804 + -3.1415927f), select((_1807 && _1809), (_1804 + 3.1415927f), _1804))))) * max(((float)((uint)((uint)(_1568)))), 1.0f)) + _1575)));
                    } else {
                      _1832 = _1799;
                    }
                    if (_1642 && (_1592 > 0.0f)) {
                      _1840 = max(_1832, ((_1768 * _1592) - _1635));
                    } else {
                      _1840 = _1832;
                    }
                    _1842 = max(_1555, 0.0001f);
                    _1848 = saturate((((_1554 - (_1769 * _1580)) + _1840) + _1842) / (_1842 * 2.0f));  // [sem: expr_sat]
                    _1853 = 1.0f - ((_1848 * _1848) * (3.0f - (_1848 * 2.0f)));
                    if (!((_1853 >= 1.0f) || ((_1563 <= 0.0f) || (_1853 <= 0.0f)))) {
                      _1860 = _time.x * _1582;
                      _1864 = max(_1562, 0.0001f);
                      // [sem: expr_sat]
                      _1888 = saturate(_1853 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_1860 * _1585) + _1559) + (_1864 * _1771)), (((_1860 * _1586) + _1560) + (_1864 * _1772)), (((_1860 * _1587) + _1564) + (_1864 * _1773))), 0.0f)).x) * _1563) * saturate(1.0f - abs((_1853 * 2.0f) + -1.0f))));
                    } else {
                      _1888 = _1853;  // [sem: expr_sat]
                    }
                    _1893 = (((_1626 * _1553) * _1888) + _1528);
                  } else {
                    _1893 = _1528;
                  }
                } else {
                  _1893 = _1528;
                }
              } else {
                _1893 = _1528;
              }
              _1894 = (uint)((uint)(_1529)) + (uint)(1);
              if ((uint)_1894 < (uint)_cloudDensityVolumeInfo.x) {
                _1528 = _1893;
                _1529 = _1894;
                continue;
              }
              while(true) {
                _1899 = saturate(_1893);  // [sem: _1893_sat]
                break;
              }
              break;
            }
          } else {
            _1899 = 0.0f;  // [sem: _1893_sat]
          }
          _1901 = saturate(_1899 + (_1517 * _1507));  // [sem: expr_sat]
          _1903 = _432 - _viewPos.y;
          _1906 = sqrt(_1387 + (_1903 * _1903));
          _1912 = max(1e-06f, (_heightFogScale * 0.0025f));
          _1915 = _1912 * _cloudScroll.x;
          _1916 = _1912 * _cloudScroll.y;
          _1917 = _1912 * _431;
          _1918 = _1912 * _432;
          _1919 = _1912 * _433;
          // [sem: _3__36__0__0__g_texCloudDetail_sampleLod]
          _1945 = __3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_1917 * 6.393882f) - (_1915 * 1.871f)), (_1918 * 6.393882f), ((_1919 * 6.393882f) - (_1916 * 1.871f))), 0.0f);
          _1954 = _heightFogFalloff * -0.14426951f;
          _1969 = (((saturate(_1906 * 0.0078125f) * 2.0f) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_1917 * 0.5127f) - _1915), (_1918 * 0.5127f), ((_1919 * 0.5127f) - _1916)), 0.0f)).x))) * (((0.5f - _1945.x) * saturate((_1906 + -300.0f) * 0.0025f)) + _1945.x)) * ((exp2(_1954 * max(0.001f, (_1373 - _heightFogBaseline))) * _heightFogDensity) + (exp2(_1954 * max(0.001f, ((_1373 - _heightScaleMin) - ((_heightScaleMax - _heightScaleMin) * _455.z)))) * _455.y));
          _1970 = _432 - _cloudAltitude;
          _1972 = (_1392 + _1970) / _cloudThickness;
          _1975 = (_sunDirection.y > 0.0f) || (_sunDirection.y > _moonDirection.y);
          _1976 = select(_1975, _sunDirection.x, _moonDirection.x);
          _1977 = select(_1975, _sunDirection.y, _moonDirection.y);
          _1978 = select(_1975, _sunDirection.z, _moonDirection.z);
          _1979 = (_1977 > 0.0f);
          _1988 = ((0.5f - (((float)((int)((int)((int)(uint)(_1979)) - (int)((int)(uint)((int)(_1977 < 0.0f)))))) * 0.5f)) * _cloudThickness) + _1393;
          if (_432 < _1393) {
            _1991 = dot(float3(0.0f, 1.0f, 0.0f), float3(_1976, _1977, _1978));
            _1997 = select((abs(_1991) < 1e-08f), 1e+08f, ((_1988 - dot(float3(0.0f, 1.0f, 0.0f), float3(_431, _432, _433))) / _1991));
            _2003 = ((_1997 * _1976) + _431);
            _2004 = _1988;
            _2005 = ((_1997 * _1978) + _433);
          } else {
            _2003 = _431;
            _2004 = _432;
            _2005 = _433;
          }
          _2019 = _cloudScatteringCoefficient / _distanceScale;
          _2024 = abs(_1977);
          _2026 = saturate(_2024 * 4.0f);  // [sem: expr_sat]
          _2028 = (_2026 * _2026) * exp2(((_distanceScale * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3((((_2003 - _viewPos.x) * 5e-05f) + 0.5f), ((_2004 - _cloudAltitude) / _cloudThickness), (((_2005 - _viewPos.z) * 5e-05f) + 0.5f)), 0.0f)).x)) * _2019);
          _2034 = ((1.0f - _2028) * saturate((_1970 - _cloudThickness) * 0.1f)) + _2028;
          _2037 = -0.0f - _2019;
          _2038 = (log2(_2034) * 0.6931472f) / _2037;
          if ((_1901 > 0.001f) && ((_1899 > 0.001f) || ((_1972 >= 0.0f) && (_1972 <= 1.0f)))) {
            _2052 = (_432 - _1393) / _cloudThickness;
            if (((_2052 >= 0.0f) && (_2052 <= 1.0f)) && (_2024 > 0.001f)) {
              _2069 = min(300.0f, (((_1393 - _432) + select(_1979, _cloudThickness, 0.0f)) / _1977));
            } else {
              _2069 = 300.0f;
            }
            if ((_cloudDensityVolumeInfo.y & 1) == 0) {
              _2194 = 0.0f;
              _2195 = 3.4028235e+38f;
              _2196 = ((int)((uint)((uint)(1) << (_cloudDensityVolumeInfo.x & 31)) + (uint)(-1)));
            } else {
              if (!(_cloudDensityVolumeInfo.x == 0)) {
                _2081 = 0;
                _2082 = 3.4028235e+38f;
                _2083 = 0.0f;
                _2084 = 0;
                while(true) {
                  _2087 = __3__37__0__0__g_cloudDensityVolumes[_2081]._relativeWorldToLocal[0].x;
                  _2088 = __3__37__0__0__g_cloudDensityVolumes[_2081]._relativeWorldToLocal[1].x;
                  _2089 = __3__37__0__0__g_cloudDensityVolumes[_2081]._relativeWorldToLocal[2].x;
                  _2091 = __3__37__0__0__g_cloudDensityVolumes[_2081]._relativeWorldToLocal[0].y;
                  _2092 = __3__37__0__0__g_cloudDensityVolumes[_2081]._relativeWorldToLocal[1].y;
                  _2093 = __3__37__0__0__g_cloudDensityVolumes[_2081]._relativeWorldToLocal[2].y;
                  _2095 = __3__37__0__0__g_cloudDensityVolumes[_2081]._relativeWorldToLocal[0].z;
                  _2096 = __3__37__0__0__g_cloudDensityVolumes[_2081]._relativeWorldToLocal[1].z;
                  _2097 = __3__37__0__0__g_cloudDensityVolumes[_2081]._relativeWorldToLocal[2].z;
                  _2099 = __3__37__0__0__g_cloudDensityVolumes[_2081]._relativeWorldToLocal[0].w;
                  _2100 = __3__37__0__0__g_cloudDensityVolumes[_2081]._relativeWorldToLocal[1].w;
                  _2101 = __3__37__0__0__g_cloudDensityVolumes[_2081]._relativeWorldToLocal[2].w;
                  _2105 = mad(_2095, _433, mad(_2091, _432, (_2087 * _431))) + _2099;
                  _2109 = mad(_2096, _433, mad(_2092, _432, (_2088 * _431))) + _2100;
                  _2113 = mad(_2097, _433, mad(_2093, _432, (_2089 * _431))) + _2101;
                  _2116 = mad(_2095, _1978, mad(_2091, _1977, (_2087 * _1976)));
                  _2119 = mad(_2096, _1978, mad(_2092, _1977, (_2088 * _1976)));
                  _2122 = mad(_2097, _1978, mad(_2093, _1977, (_2089 * _1976)));
                  _2123 = abs(_2116);
                  if (!(_2123 < 1e-06f) || !(abs(_2105) > 0.5f)) {
                    _2129 = abs(_2119);
                    if (!(_2129 < 1e-06f) || !(abs(_2109) > 0.5f)) {
                      _2135 = abs(_2122);
                      if (!(_2135 < 1e-06f) || !(abs(_2113) > 0.5f)) {
                        _2150 = max(_2123, 1e-06f) * select((_2116 < 0.0f), -1.0f, 1.0f);
                        _2151 = max(_2129, 1e-06f) * select((_2119 < 0.0f), -1.0f, 1.0f);
                        _2152 = max(_2135, 1e-06f) * select((_2122 < 0.0f), -1.0f, 1.0f);
                        _2156 = (-0.5f - _2105) / _2150;
                        _2157 = (-0.5f - _2109) / _2151;
                        _2158 = (-0.5f - _2113) / _2152;
                        _2162 = (0.5f - _2105) / _2150;
                        _2163 = (0.5f - _2109) / _2151;
                        _2164 = (0.5f - _2113) / _2152;
                        _2175 = max(max(max(min(_2156, _2162), min(_2157, _2163)), min(_2158, _2164)), 0.0f);
                        _2176 = min(min(min(max(_2156, _2162), max(_2157, _2163)), max(_2158, _2164)), 3.4028235e+38f);
                        if (!(_2176 < _2175)) {
                          _2185 = min(_2082, _2175);
                          _2186 = max(_2083, _2176);
                          _2187 = ((int)(_2084) | (int)((int)((uint)(1) << (_2081 & 31))));
                        } else {
                          _2185 = _2082;
                          _2186 = _2083;
                          _2187 = _2084;
                        }
                      } else {
                        _2185 = _2082;
                        _2186 = _2083;
                        _2187 = _2084;
                      }
                    } else {
                      _2185 = _2082;
                      _2186 = _2083;
                      _2187 = _2084;
                    }
                  } else {
                    _2185 = _2082;
                    _2186 = _2083;
                    _2187 = _2084;
                  }
                  _2188 = (uint)((uint)(_2081)) + (uint)(1);
                  if ((uint)_2188 < (uint)_cloudDensityVolumeInfo.x) {
                    _2081 = _2188;
                    _2082 = _2185;
                    _2083 = _2186;
                    _2084 = _2187;
                    continue;
                  }
                  _2194 = _2185;
                  _2195 = _2186;
                  _2196 = _2187;
                  break;
                }
              } else {
                _2194 = 3.4028235e+38f;
                _2195 = 0.0f;
                _2196 = 0;
              }
            }
            _2197 = _2069 * 0.2f;
            _2201 = _2069 * 0.1f;
            _2209 = 0.0f;
            _2210 = _2197;
            _2211 = (_2197 * _1976);
            _2212 = (_2197 * _1977);
            _2213 = (_2197 * _1978);
            _2214 = _2201;
            _2215 = ((_2201 * _1976) + _431);
            _2216 = ((_2201 * _1977) + _432);
            _2217 = ((_2201 * _1978) + _433);
            _2218 = 0;
            while(true) {
              _2222 = select(((_2214 >= _2194) && (_2214 <= _2195)), _2196, 0);
              _2228 = _2215 - _viewPos.x;
              _2229 = _2217 - _viewPos.z;
              _2233 = sqrt((_2228 * _2228) + (_2229 * _2229));
              _2240 = _cloudAltitude - (max(((_2233 * _2233) + -400000.0f), 0.0f) * 1e-06f);
              _2245 = _cloudDetailScale * 0.004f;
              _2248 = _cloudBaseScale * 0.0004f;
              _2253 = _earthRadius + _2216;
              _2262 = ((sqrt(((_2217 * _2217) + (_2215 * _2215)) + (_2253 * _2253)) - _2240) - _earthRadius) / _cloudThickness;
              if (!((_2262 < 0.0f) || (_2262 > 1.0f))) {
                _2305 = (((_cloudScrollMultiplier * 0.001f) * _cloudFlow) * _time.x) + _cloudSeed;
                _2306 = _2216 - _2240;
                _2322 = _2245 / _2248;
                _2323 = _2322 * _2248;
                _2325 = _2322 * _2305;
                _2337 = saturate(max((_2233 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                _2341 = (4.0f - (_2337 * 3.0f)) * (_cloudDetailScale * 0.001884f);
                _2345 = _2323 * 4.355f;
                _2364 = 1.0f - sqrt(saturate((1.0f - _2262) * 1.4285715f));
                // [sem: expr_sat]
                _2380 = saturate(saturate((((saturate((_cloudBaseDensity * 0.5f) + 0.175f) * 3.0f) + -1.5f) + (((float4)(__3__36__0__0__g_climateTex2.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((((_2215 / _climateTextureOnePixelMeter.x) + ((float)((int)((int)(_climateTextureSize.x) >> 1)))) / ((float)((int)(_climateTextureSize.x)))), (1.0f - (((_2217 / _climateTextureOnePixelMeter.y) + ((float)((int)((int)(_climateTextureSize.y) >> 1)))) / ((float)((int)(_climateTextureSize.y)))))), 0.0f))).x)) + ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_2248 * (_2215 - _cloudScroll.x)), ((_2248 * _2306) - _2305), (_2248 * (_2217 - _cloudScroll.y))), 0.0f)).x) + -0.5f) * ((_cloudBaseContrast * 10.0f) + 1.0f))) - max((_2364 * 0.5f), ((_2364 * _2364) * _2364))) * saturate(_2262 * 10.0f);
                _2383 = ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_2341 * _2215) - (_2345 * _cloudScroll.x)), ((_2341 * _2306) - (_2325 * 4.355f)), ((_2341 * _2217) - (_2345 * _cloudScroll.y))), 0.0f)).x) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_2245 * _2215) - (_2323 * _cloudScroll.x)), ((_2245 * _2306) - _2325), ((_2245 * _2217) - (_2323 * _cloudScroll.y))), 0.0f)).x))) * ((saturate(_2262 * 4.0f) * 0.8f) + 0.2f)) * _cloudDetailRatio;
                _2384 = _2383 * ((_2337 * 0.4f) + 0.1f);
                _2396 = (saturate((_2380 - _2383) / (1.0f - _2383)) * _cloudAlpha);
                _2397 = (saturate((_2380 - _2384) / (1.0f - _2384)) * _cloudAlpha);
              } else {
                _2396 = 0.0f;
                _2397 = 0.0f;
              }
              if (!((_2222 == 0) || (_cloudDensityVolumeInfo.x == 0))) {
                _2407 = 0.0f;
                _2408 = 0;
                while(true) {
                  _2773 = _2407;
                  if (!((((int)((uint)(1) << (_2408 & 31))) & _2222) == 0)) {
                    _2416 = __3__37__0__0__g_cloudDensityVolumes[_2408]._relativeWorldToLocal[0].x;
                    _2417 = __3__37__0__0__g_cloudDensityVolumes[_2408]._relativeWorldToLocal[1].x;
                    _2418 = __3__37__0__0__g_cloudDensityVolumes[_2408]._relativeWorldToLocal[2].x;
                    _2420 = __3__37__0__0__g_cloudDensityVolumes[_2408]._relativeWorldToLocal[0].y;
                    _2421 = __3__37__0__0__g_cloudDensityVolumes[_2408]._relativeWorldToLocal[1].y;
                    _2422 = __3__37__0__0__g_cloudDensityVolumes[_2408]._relativeWorldToLocal[2].y;
                    _2424 = __3__37__0__0__g_cloudDensityVolumes[_2408]._relativeWorldToLocal[0].z;
                    _2425 = __3__37__0__0__g_cloudDensityVolumes[_2408]._relativeWorldToLocal[1].z;
                    _2426 = __3__37__0__0__g_cloudDensityVolumes[_2408]._relativeWorldToLocal[2].z;
                    _2428 = __3__37__0__0__g_cloudDensityVolumes[_2408]._relativeWorldToLocal[0].w;
                    _2429 = __3__37__0__0__g_cloudDensityVolumes[_2408]._relativeWorldToLocal[1].w;
                    _2430 = __3__37__0__0__g_cloudDensityVolumes[_2408]._relativeWorldToLocal[2].w;
                    _2432 = __3__37__0__0__g_cloudDensityVolumes[_2408]._shapeParameter.x;
                    _2433 = __3__37__0__0__g_cloudDensityVolumes[_2408]._shapeParameter.z;
                    _2434 = __3__37__0__0__g_cloudDensityVolumes[_2408]._shapeParameter.w;
                    _2436 = __3__37__0__0__g_cloudDensityVolumes[_2408]._macroNoiseParameter.x;
                    _2437 = __3__37__0__0__g_cloudDensityVolumes[_2408]._macroNoiseParameter.y;
                    _2438 = __3__37__0__0__g_cloudDensityVolumes[_2408]._macroNoiseParameter.z;
                    _2439 = __3__37__0__0__g_cloudDensityVolumes[_2408]._macroNoiseParameter.w;
                    _2441 = __3__37__0__0__g_cloudDensityVolumes[_2408]._detailNoiseParameter.x;
                    _2442 = __3__37__0__0__g_cloudDensityVolumes[_2408]._detailNoiseParameter.y;
                    _2443 = __3__37__0__0__g_cloudDensityVolumes[_2408]._detailNoiseParameter.z;
                    _2444 = __3__37__0__0__g_cloudDensityVolumes[_2408]._detailNoiseParameter.w;
                    _2446 = __3__37__0__0__g_cloudDensityVolumes[_2408]._modeParameter.x;
                    _2447 = __3__37__0__0__g_cloudDensityVolumes[_2408]._modeParameter.y;
                    _2449 = __3__37__0__0__g_cloudDensityVolumes[_2408]._vortexParameter.x;
                    _2450 = __3__37__0__0__g_cloudDensityVolumes[_2408]._vortexParameter.y;
                    _2451 = __3__37__0__0__g_cloudDensityVolumes[_2408]._vortexParameter.z;
                    _2452 = __3__37__0__0__g_cloudDensityVolumes[_2408]._vortexParameter.w;
                    _2454 = __3__37__0__0__g_cloudDensityVolumes[_2408]._spiralParameter.x;
                    _2455 = __3__37__0__0__g_cloudDensityVolumes[_2408]._spiralParameter.y;
                    _2456 = __3__37__0__0__g_cloudDensityVolumes[_2408]._spiralParameter.z;
                    _2457 = __3__37__0__0__g_cloudDensityVolumes[_2408]._spiralParameter.w;
                    _2459 = __3__37__0__0__g_cloudDensityVolumes[_2408]._animationParameter.x;
                    _2460 = __3__37__0__0__g_cloudDensityVolumes[_2408]._animationParameter.y;
                    _2461 = __3__37__0__0__g_cloudDensityVolumes[_2408]._animationParameter.z;
                    _2462 = __3__37__0__0__g_cloudDensityVolumes[_2408]._animationParameter.w;
                    _2464 = __3__37__0__0__g_cloudDensityVolumes[_2408]._flowParameter.x;
                    _2465 = __3__37__0__0__g_cloudDensityVolumes[_2408]._flowParameter.y;
                    _2466 = __3__37__0__0__g_cloudDensityVolumes[_2408]._flowParameter.z;
                    _2468 = __3__37__0__0__g_cloudDensityVolumes[_2408]._tornadoParameter.x;
                    _2469 = __3__37__0__0__g_cloudDensityVolumes[_2408]._tornadoParameter.y;
                    _2470 = __3__37__0__0__g_cloudDensityVolumes[_2408]._tornadoParameter.z;
                    _2471 = __3__37__0__0__g_cloudDensityVolumes[_2408]._tornadoParameter.w;
                    _2475 = mad(_2424, _2217, mad(_2420, _2216, (_2416 * _2215))) + _2428;
                    _2479 = mad(_2425, _2217, mad(_2421, _2216, (_2417 * _2215))) + _2429;
                    _2483 = mad(_2426, _2217, mad(_2422, _2216, (_2418 * _2215))) + _2430;
                    _2485 = abs(_2479);
                    _2491 = max((abs(_2475) + -0.5f), max((_2485 + -0.5f), (abs(_2483) + -0.5f)));
                    if (!(_2491 >= 0.0f)) {
                      _2494 = __3__37__0__0__g_cloudDensityVolumes[_2408]._shapeParameter.y;
                      _2497 = max((saturate(_2494) * 0.5f), 0.0001f);
                      _2500 = saturate((_2497 + _2491) / _2497);  // [sem: expr_sat]
                      _2505 = 1.0f - ((_2500 * _2500) * (3.0f - (_2500 * 2.0f)));
                      if (!(_2505 <= 0.0f)) {
                        _2514 = sqrt((_2483 * _2483) + (_2475 * _2475)) * 2.0f;
                        _2518 = saturate(1.0f - (_2514 / max(_2450, 0.0001f)));  // [sem: expr_sat]
                        _2519 = _time.x * _2462;
                        _2520 = (_2446 == 1);
                        _2521 = (_2446 == 2);
                        if (_2520) {
                          _2598 = exp2(log2(_2518) * max(_2457, 0.0001f));
                          _2600 = max(_2456, 0.0001f);
                          _2604 = _2479 / (((max(_2455, 0.0001f) - _2600) * _2598) + _2600);
                          _2611 = (((_2518 * _2518) * _2449) * ((_2514 * _2451) + _2479)) - (_2518 * _2519);
                          _2612 = sin(_2611);
                          _2613 = cos(_2611);
                          _2616 = (_2613 * _2475) - (_2612 * _2483);
                          _2619 = (_2613 * _2483) + (_2612 * _2475);
                          if (_2521) {
                            _2621 = 0.0f;
                            _2622 = 1.0f;
                            _2623 = _2598;
                            _2624 = _2518;
                            _2625 = _2616;
                            _2626 = _2604;
                            _2627 = _2619;
                            _2647 = _2622;
                            _2648 = _2623;
                            _2649 = _2624;
                            _2650 = _2625;
                            _2651 = _2626;
                            _2652 = _2627;
                            _2653 = max(_2621, ((_2485 * 2.0f) + -1.0f));
                          } else {
                            _2632 = _2598;
                            _2633 = _2616;
                            _2634 = _2604;
                            _2635 = _2619;
                            _2636 = _2633 * 2.0f;
                            _2637 = _2634 * 2.0f;
                            _2638 = _2635 * 2.0f;
                            _2647 = 1.0f;
                            _2648 = _2632;
                            _2649 = _2518;
                            _2650 = _2633;
                            _2651 = _2634;
                            _2652 = _2635;
                            _2653 = (sqrt(((_2637 * _2637) + (_2636 * _2636)) + (_2638 * _2638)) + -1.0f);
                          }
                        } else {
                          if (_2521) {
                            _2525 = saturate(_2479 + 0.5f);  // [sem: expr_sat]
                            _2531 = max(_2468, 0.0001f);
                            _2534 = ((max(_2469, 0.0001f) - _2531) * exp2(log2(_2525) * max(_2470, 0.0001f))) + _2531;
                            _2536 = atan(_2483 / _2475);
                            _2539 = (_2475 < 0.0f);
                            _2540 = (_2475 == 0.0f);
                            _2541 = (_2483 >= 0.0f);
                            _2542 = (_2483 < 0.0f);
                            _2552 = max(((float)((uint)((uint)(_2447)))), 1.0f);
                            _2553 = _2525 * _2451;
                            _2564 = _2534 * _2444;
                            _2566 = max((_2534 - _2564), 0.0f);
                            _2567 = _2514 - _2566;
                            _2568 = _2566 * (acos(min(max(cos(((((_2553 * -6.2831855f) - _2519) + select((_2540 && _2541), 1.5707964f, select((_2540 && _2542), -1.5707964f, select((_2539 && _2542), (_2536 + -3.1415927f), select((_2539 && _2541), (_2536 + 3.1415927f), _2536))))) * _2552) + _2454), -1.0f), 1.0f)) / _2552);
                            _2573 = _2514 - _2534;
                            _2582 = saturate(1.0f - (_2514 / _2534));  // [sem: expr_sat]
                            _2585 = ((_2582 + _2553) * _2449) - _2519;
                            _2586 = sin(_2585);
                            _2587 = cos(_2585);
                            _2621 = ((saturate(_2452) * (((-0.0f - _2573) - _2564) + sqrt((_2567 * _2567) + (_2568 * _2568)))) + _2573);
                            _2622 = _2534;
                            _2623 = 0.0f;
                            _2624 = _2582;
                            _2625 = ((_2587 * _2475) - (_2586 * _2483));
                            _2626 = _2479;
                            _2627 = ((_2587 * _2483) + (_2586 * _2475));
                            _2647 = _2622;
                            _2648 = _2623;
                            _2649 = _2624;
                            _2650 = _2625;
                            _2651 = _2626;
                            _2652 = _2627;
                            _2653 = max(_2621, ((_2485 * 2.0f) + -1.0f));
                          } else {
                            _2632 = 0.0f;
                            _2633 = _2475;
                            _2634 = _2479;
                            _2635 = _2483;
                            _2636 = _2633 * 2.0f;
                            _2637 = _2634 * 2.0f;
                            _2638 = _2635 * 2.0f;
                            _2647 = 1.0f;
                            _2648 = _2632;
                            _2649 = _2518;
                            _2650 = _2633;
                            _2651 = _2634;
                            _2652 = _2635;
                            _2653 = (sqrt(((_2637 * _2637) + (_2636 * _2636)) + (_2638 * _2638)) + -1.0f);
                          }
                        }
                        if (_2437 > 0.0f) {
                          _2656 = _time.x * _2460;
                          _2660 = max(_2436, 0.0001f);
                          _2678 = (_2653 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_2656 * _2464) + _2438) + (_2660 * _2650)), (((_2656 * _2465) + _2439) + (_2660 * _2651)), (((_2656 * _2466) + _2443) + (_2660 * _2652))), 0.0f)).x) + -0.5f) * _2437));
                        } else {
                          _2678 = _2653;
                        }
                        if (_2520 && (_2452 > 0.0f)) {
                          _2683 = atan(_2483 / _2475);
                          _2686 = (_2475 < 0.0f);
                          _2687 = (_2475 == 0.0f);
                          _2688 = (_2483 >= 0.0f);
                          _2689 = (_2483 < 0.0f);
                          _2711 = (_2678 - (((_2452 * 0.5f) * _2649) * cos(((((_2514 * _2451) - _2519) + select((_2687 && _2688), 1.5707964f, select((_2687 && _2689), -1.5707964f, select((_2686 && _2689), (_2683 + -3.1415927f), select((_2686 && _2688), (_2683 + 3.1415927f), _2683))))) * max(((float)((uint)((uint)(_2447)))), 1.0f)) + _2454)));
                        } else {
                          _2711 = _2678;
                        }
                        if (_2521 && (_2471 > 0.0f)) {
                          _2719 = max(_2711, ((_2647 * _2471) - _2514));
                        } else {
                          _2719 = _2711;
                        }
                        _2721 = max(_2434, 0.0001f);
                        _2727 = saturate((((_2433 - (_2648 * _2459)) + _2719) + _2721) / (_2721 * 2.0f));  // [sem: expr_sat]
                        _2732 = 1.0f - ((_2727 * _2727) * (3.0f - (_2727 * 2.0f)));
                        if (!((_2732 >= 1.0f) || ((((_cloudDensityVolumeInfo.y & 2) != 0) || (_2442 <= 0.0f)) || (_2732 <= 0.0f)))) {
                          _2740 = _time.x * _2461;
                          _2744 = max(_2441, 0.0001f);
                          // [sem: expr_sat]
                          _2768 = saturate(_2732 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_2740 * _2464) + _2438) + (_2744 * _2650)), (((_2740 * _2465) + _2439) + (_2744 * _2651)), (((_2740 * _2466) + _2443) + (_2744 * _2652))), 0.0f)).x) * _2442) * saturate(1.0f - abs((_2732 * 2.0f) + -1.0f))));
                        } else {
                          _2768 = _2732;  // [sem: expr_sat]
                        }
                        _2773 = (((_2505 * _2432) * _2768) + _2407);
                      } else {
                        _2773 = _2407;
                      }
                    } else {
                      _2773 = _2407;
                    }
                  } else {
                    _2773 = _2407;
                  }
                  _2774 = (uint)((uint)(_2408)) + (uint)(1);
                  if ((uint)_2774 < (uint)_cloudDensityVolumeInfo.x) {
                    _2407 = _2773;
                    _2408 = _2774;
                    continue;
                  }
                  while(true) {
                    _2779 = saturate(_2773);  // [sem: _2773_sat]
                    break;
                  }
                  break;
                }
              } else {
                _2779 = 0.0f;  // [sem: _2773_sat]
              }
              _2781 = saturate(_2779 + _2397);  // [sem: expr_sat]
              _2797 = (((exp2((((_2209 * -0.0072134747f) * _2210) * _distanceScale) * (_cloudScatteringCoefficient / _distanceScale)) * (saturate(_2779 + _2396) - _2781)) + _2781) * _2210) + _2209;
              _2798 = _2214 + _2210;
              _2799 = _2215 + _2211;
              _2800 = _2216 + _2212;
              _2801 = _2217 + _2213;
              _2802 = _2210 * 1.3f;
              _2803 = _2211 * 1.3f;
              _2804 = _2212 * 1.3f;
              _2805 = _2213 * 1.3f;
              _2806 = (int)(_2218) + (int)(1);
              if (!(_2806 == 6)) {
                _2209 = _2797;
                _2210 = _2802;
                _2211 = _2803;
                _2212 = _2804;
                _2213 = _2805;
                _2214 = _2798;
                _2215 = _2799;
                _2216 = _2800;
                _2217 = _2801;
                _2218 = _2806;
                continue;
              }
              _2814 = ((_cloudDensityVolumeInfo.y & 2) != 0);
              // [sem: _3__36__0__0__g_climateTex2_sampleLod]
              _2834 = __3__36__0__0__g_climateTex2.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((((_431 / _climateTextureOnePixelMeter.x) + ((float)((int)((int)(_climateTextureSize.x) >> 1)))) / ((float)((int)(_climateTextureSize.x)))), (1.0f - (((_433 / _climateTextureOnePixelMeter.y) + ((float)((int)((int)(_climateTextureSize.y) >> 1)))) / ((float)((int)(_climateTextureSize.y)))))), 0.0f);
              _2836 = _431 + 50.0f;
              _2837 = _432 + 200.0f;
              _2838 = _2836 - _viewPos.x;
              _2839 = _433 - _viewPos.z;
              _2843 = sqrt((_2838 * _2838) + (_2839 * _2839));
              _2848 = _cloudAltitude - (max(((_2843 * _2843) + -400000.0f), 0.0f) * 1e-06f);
              _2849 = _earthRadius + _2837;
              _2851 = _2849 * _2849;
              _2857 = ((sqrt(((_2836 * _2836) + _1057) + _2851) - _earthRadius) - _2848) / _cloudThickness;
              if (!((_2857 < 0.0f) || (_2857 > 1.0f))) {
                _2879 = (((_cloudScrollMultiplier * 0.001f) * _cloudFlow) * _time.x) + _cloudSeed;
                _2880 = _2837 - _2848;
                _2896 = _2245 / _2248;
                _2897 = _2896 * _2248;
                _2899 = _2896 * _2879;
                _2911 = saturate(max((_2843 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                _2915 = (4.0f - (_2911 * 3.0f)) * (_cloudDetailScale * 0.001884f);
                _2919 = _2897 * 4.355f;
                _2936 = 1.0f - sqrt(saturate((1.0f - _2857) * 1.4285715f));
                _2958 = ((((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_2245 * _2836) - (_2897 * _cloudScroll.x)), ((_2880 * _2245) - _2899), ((_2245 * _433) - (_2897 * _cloudScroll.y))), 0.0f)).x)) * _cloudDetailRatio) * ((_2911 * 0.4f) + 0.1f)) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_2915 * _2836) - (_2919 * _cloudScroll.x)), ((_2915 * _2880) - (_2899 * 4.355f)), ((_2915 * _433) - (_2919 * _cloudScroll.y))), 0.0f)).x)) * ((saturate(_2857 * 4.0f) * 0.8f) + 0.2f);
                _2965 = (saturate(((saturate(saturate(((_2834.x + -1.5f) + (saturate((_cloudBaseDensity * 0.5f) + 0.175f) * 3.0f)) + ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_2248 * (_2836 - _cloudScroll.x)), ((_2880 * _2248) - _2879), (_2248 * (_433 - _cloudScroll.y))), 0.0f)).x) + -0.5f) * ((_cloudBaseContrast * 10.0f) + 1.0f))) - max((_2936 * 0.5f), ((_2936 * _2936) * _2936))) * saturate(_2857 * 10.0f)) - _2958) / (1.0f - _2958)) * _cloudAlpha);
              } else {
                _2965 = 0.0f;
              }
              _2967 = (_cloudFadeRange > 1e-05f);
              if (_2967) {
                _2977 = saturate(((_2843 * (1.0f - _cloudNear)) / max(1e-05f, _cloudFadeRange)) + _cloudNear);  // [sem: expr_sat]
              } else {
                _2977 = 1.0f;  // [sem: expr_sat]
              }
              if (!(_cloudDensityVolumeInfo.x == 0)) {
                _2985 = 0.0f;
                _2986 = 0;
                while(true) {
                  _3349 = _2985;
                  if (!((uint)(_2986 & 16) > (uint)15)) {
                    _2992 = __3__37__0__0__g_cloudDensityVolumes[_2986]._relativeWorldToLocal[0].x;
                    _2993 = __3__37__0__0__g_cloudDensityVolumes[_2986]._relativeWorldToLocal[1].x;
                    _2994 = __3__37__0__0__g_cloudDensityVolumes[_2986]._relativeWorldToLocal[2].x;
                    _2996 = __3__37__0__0__g_cloudDensityVolumes[_2986]._relativeWorldToLocal[0].y;
                    _2997 = __3__37__0__0__g_cloudDensityVolumes[_2986]._relativeWorldToLocal[1].y;
                    _2998 = __3__37__0__0__g_cloudDensityVolumes[_2986]._relativeWorldToLocal[2].y;
                    _3000 = __3__37__0__0__g_cloudDensityVolumes[_2986]._relativeWorldToLocal[0].z;
                    _3001 = __3__37__0__0__g_cloudDensityVolumes[_2986]._relativeWorldToLocal[1].z;
                    _3002 = __3__37__0__0__g_cloudDensityVolumes[_2986]._relativeWorldToLocal[2].z;
                    _3004 = __3__37__0__0__g_cloudDensityVolumes[_2986]._relativeWorldToLocal[0].w;
                    _3005 = __3__37__0__0__g_cloudDensityVolumes[_2986]._relativeWorldToLocal[1].w;
                    _3006 = __3__37__0__0__g_cloudDensityVolumes[_2986]._relativeWorldToLocal[2].w;
                    _3008 = __3__37__0__0__g_cloudDensityVolumes[_2986]._shapeParameter.x;
                    _3009 = __3__37__0__0__g_cloudDensityVolumes[_2986]._shapeParameter.z;
                    _3010 = __3__37__0__0__g_cloudDensityVolumes[_2986]._shapeParameter.w;
                    _3012 = __3__37__0__0__g_cloudDensityVolumes[_2986]._macroNoiseParameter.x;
                    _3013 = __3__37__0__0__g_cloudDensityVolumes[_2986]._macroNoiseParameter.y;
                    _3014 = __3__37__0__0__g_cloudDensityVolumes[_2986]._macroNoiseParameter.z;
                    _3015 = __3__37__0__0__g_cloudDensityVolumes[_2986]._macroNoiseParameter.w;
                    _3017 = __3__37__0__0__g_cloudDensityVolumes[_2986]._detailNoiseParameter.x;
                    _3018 = __3__37__0__0__g_cloudDensityVolumes[_2986]._detailNoiseParameter.y;
                    _3019 = __3__37__0__0__g_cloudDensityVolumes[_2986]._detailNoiseParameter.z;
                    _3020 = __3__37__0__0__g_cloudDensityVolumes[_2986]._detailNoiseParameter.w;
                    _3022 = __3__37__0__0__g_cloudDensityVolumes[_2986]._modeParameter.x;
                    _3023 = __3__37__0__0__g_cloudDensityVolumes[_2986]._modeParameter.y;
                    _3025 = __3__37__0__0__g_cloudDensityVolumes[_2986]._vortexParameter.x;
                    _3026 = __3__37__0__0__g_cloudDensityVolumes[_2986]._vortexParameter.y;
                    _3027 = __3__37__0__0__g_cloudDensityVolumes[_2986]._vortexParameter.z;
                    _3028 = __3__37__0__0__g_cloudDensityVolumes[_2986]._vortexParameter.w;
                    _3030 = __3__37__0__0__g_cloudDensityVolumes[_2986]._spiralParameter.x;
                    _3031 = __3__37__0__0__g_cloudDensityVolumes[_2986]._spiralParameter.y;
                    _3032 = __3__37__0__0__g_cloudDensityVolumes[_2986]._spiralParameter.z;
                    _3033 = __3__37__0__0__g_cloudDensityVolumes[_2986]._spiralParameter.w;
                    _3035 = __3__37__0__0__g_cloudDensityVolumes[_2986]._animationParameter.x;
                    _3036 = __3__37__0__0__g_cloudDensityVolumes[_2986]._animationParameter.y;
                    _3037 = __3__37__0__0__g_cloudDensityVolumes[_2986]._animationParameter.z;
                    _3038 = __3__37__0__0__g_cloudDensityVolumes[_2986]._animationParameter.w;
                    _3040 = __3__37__0__0__g_cloudDensityVolumes[_2986]._flowParameter.x;
                    _3041 = __3__37__0__0__g_cloudDensityVolumes[_2986]._flowParameter.y;
                    _3042 = __3__37__0__0__g_cloudDensityVolumes[_2986]._flowParameter.z;
                    _3044 = __3__37__0__0__g_cloudDensityVolumes[_2986]._tornadoParameter.x;
                    _3045 = __3__37__0__0__g_cloudDensityVolumes[_2986]._tornadoParameter.y;
                    _3046 = __3__37__0__0__g_cloudDensityVolumes[_2986]._tornadoParameter.z;
                    _3047 = __3__37__0__0__g_cloudDensityVolumes[_2986]._tornadoParameter.w;
                    _3051 = mad(_3000, _433, mad(_2996, _2837, (_2992 * _2836))) + _3004;
                    _3055 = mad(_3001, _433, mad(_2997, _2837, (_2993 * _2836))) + _3005;
                    _3059 = mad(_3002, _433, mad(_2998, _2837, (_2994 * _2836))) + _3006;
                    _3061 = abs(_3055);
                    _3067 = max((abs(_3051) + -0.5f), max((_3061 + -0.5f), (abs(_3059) + -0.5f)));
                    if (!(_3067 >= 0.0f)) {
                      _3070 = __3__37__0__0__g_cloudDensityVolumes[_2986]._shapeParameter.y;
                      _3073 = max((saturate(_3070) * 0.5f), 0.0001f);
                      _3076 = saturate((_3073 + _3067) / _3073);  // [sem: expr_sat]
                      _3081 = 1.0f - ((_3076 * _3076) * (3.0f - (_3076 * 2.0f)));
                      if (!(_3081 <= 0.0f)) {
                        _3090 = sqrt((_3059 * _3059) + (_3051 * _3051)) * 2.0f;
                        _3094 = saturate(1.0f - (_3090 / max(_3026, 0.0001f)));  // [sem: expr_sat]
                        _3095 = _time.x * _3038;
                        _3096 = (_3022 == 1);
                        _3097 = (_3022 == 2);
                        if (_3096) {
                          _3174 = exp2(log2(_3094) * max(_3033, 0.0001f));
                          _3176 = max(_3032, 0.0001f);
                          _3180 = _3055 / (((max(_3031, 0.0001f) - _3176) * _3174) + _3176);
                          _3187 = (((_3094 * _3094) * _3025) * ((_3090 * _3027) + _3055)) - (_3094 * _3095);
                          _3188 = sin(_3187);
                          _3189 = cos(_3187);
                          _3192 = (_3189 * _3051) - (_3188 * _3059);
                          _3195 = (_3189 * _3059) + (_3188 * _3051);
                          if (_3097) {
                            _3197 = 0.0f;
                            _3198 = 1.0f;
                            _3199 = _3174;
                            _3200 = _3094;
                            _3201 = _3192;
                            _3202 = _3180;
                            _3203 = _3195;
                            _3223 = _3198;
                            _3224 = _3199;
                            _3225 = _3200;
                            _3226 = _3201;
                            _3227 = _3202;
                            _3228 = _3203;
                            _3229 = max(_3197, ((_3061 * 2.0f) + -1.0f));
                          } else {
                            _3208 = _3174;
                            _3209 = _3192;
                            _3210 = _3180;
                            _3211 = _3195;
                            _3212 = _3209 * 2.0f;
                            _3213 = _3210 * 2.0f;
                            _3214 = _3211 * 2.0f;
                            _3223 = 1.0f;
                            _3224 = _3208;
                            _3225 = _3094;
                            _3226 = _3209;
                            _3227 = _3210;
                            _3228 = _3211;
                            _3229 = (sqrt(((_3213 * _3213) + (_3212 * _3212)) + (_3214 * _3214)) + -1.0f);
                          }
                        } else {
                          if (_3097) {
                            _3101 = saturate(_3055 + 0.5f);  // [sem: expr_sat]
                            _3107 = max(_3044, 0.0001f);
                            _3110 = ((max(_3045, 0.0001f) - _3107) * exp2(log2(_3101) * max(_3046, 0.0001f))) + _3107;
                            _3112 = atan(_3059 / _3051);
                            _3115 = (_3051 < 0.0f);
                            _3116 = (_3051 == 0.0f);
                            _3117 = (_3059 >= 0.0f);
                            _3118 = (_3059 < 0.0f);
                            _3128 = max(((float)((uint)((uint)(_3023)))), 1.0f);
                            _3129 = _3101 * _3027;
                            _3140 = _3110 * _3020;
                            _3142 = max((_3110 - _3140), 0.0f);
                            _3143 = _3090 - _3142;
                            _3144 = _3142 * (acos(min(max(cos(((((_3129 * -6.2831855f) - _3095) + select((_3116 && _3117), 1.5707964f, select((_3116 && _3118), -1.5707964f, select((_3115 && _3118), (_3112 + -3.1415927f), select((_3115 && _3117), (_3112 + 3.1415927f), _3112))))) * _3128) + _3030), -1.0f), 1.0f)) / _3128);
                            _3149 = _3090 - _3110;
                            _3158 = saturate(1.0f - (_3090 / _3110));  // [sem: expr_sat]
                            _3161 = ((_3158 + _3129) * _3025) - _3095;
                            _3162 = sin(_3161);
                            _3163 = cos(_3161);
                            _3197 = ((saturate(_3028) * (((-0.0f - _3149) - _3140) + sqrt((_3143 * _3143) + (_3144 * _3144)))) + _3149);
                            _3198 = _3110;
                            _3199 = 0.0f;
                            _3200 = _3158;
                            _3201 = ((_3163 * _3051) - (_3162 * _3059));
                            _3202 = _3055;
                            _3203 = ((_3163 * _3059) + (_3162 * _3051));
                            _3223 = _3198;
                            _3224 = _3199;
                            _3225 = _3200;
                            _3226 = _3201;
                            _3227 = _3202;
                            _3228 = _3203;
                            _3229 = max(_3197, ((_3061 * 2.0f) + -1.0f));
                          } else {
                            _3208 = 0.0f;
                            _3209 = _3051;
                            _3210 = _3055;
                            _3211 = _3059;
                            _3212 = _3209 * 2.0f;
                            _3213 = _3210 * 2.0f;
                            _3214 = _3211 * 2.0f;
                            _3223 = 1.0f;
                            _3224 = _3208;
                            _3225 = _3094;
                            _3226 = _3209;
                            _3227 = _3210;
                            _3228 = _3211;
                            _3229 = (sqrt(((_3213 * _3213) + (_3212 * _3212)) + (_3214 * _3214)) + -1.0f);
                          }
                        }
                        if (_3013 > 0.0f) {
                          _3232 = _time.x * _3036;
                          _3236 = max(_3012, 0.0001f);
                          _3254 = (_3229 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_3232 * _3040) + _3014) + (_3236 * _3226)), (((_3232 * _3041) + _3015) + (_3236 * _3227)), (((_3232 * _3042) + _3019) + (_3236 * _3228))), 0.0f)).x) + -0.5f) * _3013));
                        } else {
                          _3254 = _3229;
                        }
                        if (_3096 && (_3028 > 0.0f)) {
                          _3259 = atan(_3059 / _3051);
                          _3262 = (_3051 < 0.0f);
                          _3263 = (_3051 == 0.0f);
                          _3264 = (_3059 >= 0.0f);
                          _3265 = (_3059 < 0.0f);
                          _3287 = (_3254 - (((_3028 * 0.5f) * _3225) * cos(((((_3090 * _3027) - _3095) + select((_3263 && _3264), 1.5707964f, select((_3263 && _3265), -1.5707964f, select((_3262 && _3265), (_3259 + -3.1415927f), select((_3262 && _3264), (_3259 + 3.1415927f), _3259))))) * max(((float)((uint)((uint)(_3023)))), 1.0f)) + _3030)));
                        } else {
                          _3287 = _3254;
                        }
                        if (_3097 && (_3047 > 0.0f)) {
                          _3295 = max(_3287, ((_3223 * _3047) - _3090));
                        } else {
                          _3295 = _3287;
                        }
                        _3297 = max(_3010, 0.0001f);
                        _3303 = saturate((((_3009 - (_3224 * _3035)) + _3295) + _3297) / (_3297 * 2.0f));  // [sem: expr_sat]
                        _3308 = 1.0f - ((_3303 * _3303) * (3.0f - (_3303 * 2.0f)));
                        if (!((_3308 >= 1.0f) || ((_2814 || (_3018 <= 0.0f)) || (_3308 <= 0.0f)))) {
                          _3316 = _time.x * _3037;
                          _3320 = max(_3017, 0.0001f);
                          // [sem: expr_sat]
                          _3344 = saturate(_3308 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_3316 * _3040) + _3014) + (_3320 * _3226)), (((_3316 * _3041) + _3015) + (_3320 * _3227)), (((_3316 * _3042) + _3019) + (_3320 * _3228))), 0.0f)).x) * _3018) * saturate(1.0f - abs((_3308 * 2.0f) + -1.0f))));
                        } else {
                          _3344 = _3308;  // [sem: expr_sat]
                        }
                        _3349 = (((_3081 * _3008) * _3344) + _2985);
                      } else {
                        _3349 = _2985;
                      }
                    } else {
                      _3349 = _2985;
                    }
                  } else {
                    _3349 = _2985;
                  }
                  _3350 = (uint)((uint)(_2986)) + (uint)(1);
                  if ((uint)_3350 < (uint)_cloudDensityVolumeInfo.x) {
                    _2985 = _3349;
                    _2986 = _3350;
                    continue;
                  }
                  while(true) {
                    _3355 = saturate(_3349);  // [sem: _3349_sat]
                    break;
                  }
                  break;
                }
              } else {
                _3355 = 0.0f;  // [sem: _3349_sat]
              }
              _3358 = _433 + -50.0f;
              _3359 = _431 - _viewPos.x;
              _3360 = _3358 - _viewPos.z;
              _3364 = sqrt((_3359 * _3359) + (_3360 * _3360));
              _3369 = _cloudAltitude - (max(((_3364 * _3364) + -400000.0f), 0.0f) * 1e-06f);
              _3376 = ((sqrt(((_3358 * _3358) + _1055) + _2851) - _earthRadius) - _3369) / _cloudThickness;
              if (!((_3376 < 0.0f) || (_3376 > 1.0f))) {
                _3398 = (((_cloudScrollMultiplier * 0.001f) * _cloudFlow) * _time.x) + _cloudSeed;
                _3399 = _2837 - _3369;
                _3415 = _2245 / _2248;
                _3416 = _3415 * _2248;
                _3418 = _3415 * _3398;
                _3430 = saturate(max((_3364 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                _3434 = (4.0f - (_3430 * 3.0f)) * (_cloudDetailScale * 0.001884f);
                _3438 = _3416 * 4.355f;
                _3455 = 1.0f - sqrt(saturate((1.0f - _3376) * 1.4285715f));
                _3477 = ((((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_2245 * _431) - (_3416 * _cloudScroll.x)), ((_3399 * _2245) - _3418), ((_2245 * _3358) - (_3416 * _cloudScroll.y))), 0.0f)).x)) * _cloudDetailRatio) * ((_3430 * 0.4f) + 0.1f)) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_3434 * _431) - (_3438 * _cloudScroll.x)), ((_3434 * _3399) - (_3418 * 4.355f)), ((_3434 * _3358) - (_3438 * _cloudScroll.y))), 0.0f)).x)) * ((saturate(_3376 * 4.0f) * 0.8f) + 0.2f);
                _3484 = (saturate(((saturate(saturate(((_2834.x + -1.5f) + (saturate((_cloudBaseDensity * 0.5f) + 0.175f) * 3.0f)) + ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_2248 * (_431 - _cloudScroll.x)), ((_3399 * _2248) - _3398), (_2248 * (_3358 - _cloudScroll.y))), 0.0f)).x) + -0.5f) * ((_cloudBaseContrast * 10.0f) + 1.0f))) - max((_3455 * 0.5f), ((_3455 * _3455) * _3455))) * saturate(_3376 * 10.0f)) - _3477) / (1.0f - _3477)) * _cloudAlpha);
              } else {
                _3484 = 0.0f;
              }
              if (_2967) {
                _3494 = saturate(((_3364 * (1.0f - _cloudNear)) / max(1e-05f, _cloudFadeRange)) + _cloudNear);  // [sem: expr_sat]
              } else {
                _3494 = 1.0f;  // [sem: expr_sat]
              }
              if (!(_cloudDensityVolumeInfo.x == 0)) {
                _3503 = 0.0f;
                _3504 = 0;
                while(true) {
                  _3867 = _3503;
                  if (!((uint)(_3504 & 16) > (uint)15)) {
                    _3510 = __3__37__0__0__g_cloudDensityVolumes[_3504]._relativeWorldToLocal[0].x;
                    _3511 = __3__37__0__0__g_cloudDensityVolumes[_3504]._relativeWorldToLocal[1].x;
                    _3512 = __3__37__0__0__g_cloudDensityVolumes[_3504]._relativeWorldToLocal[2].x;
                    _3514 = __3__37__0__0__g_cloudDensityVolumes[_3504]._relativeWorldToLocal[0].y;
                    _3515 = __3__37__0__0__g_cloudDensityVolumes[_3504]._relativeWorldToLocal[1].y;
                    _3516 = __3__37__0__0__g_cloudDensityVolumes[_3504]._relativeWorldToLocal[2].y;
                    _3518 = __3__37__0__0__g_cloudDensityVolumes[_3504]._relativeWorldToLocal[0].z;
                    _3519 = __3__37__0__0__g_cloudDensityVolumes[_3504]._relativeWorldToLocal[1].z;
                    _3520 = __3__37__0__0__g_cloudDensityVolumes[_3504]._relativeWorldToLocal[2].z;
                    _3522 = __3__37__0__0__g_cloudDensityVolumes[_3504]._relativeWorldToLocal[0].w;
                    _3523 = __3__37__0__0__g_cloudDensityVolumes[_3504]._relativeWorldToLocal[1].w;
                    _3524 = __3__37__0__0__g_cloudDensityVolumes[_3504]._relativeWorldToLocal[2].w;
                    _3526 = __3__37__0__0__g_cloudDensityVolumes[_3504]._shapeParameter.x;
                    _3527 = __3__37__0__0__g_cloudDensityVolumes[_3504]._shapeParameter.z;
                    _3528 = __3__37__0__0__g_cloudDensityVolumes[_3504]._shapeParameter.w;
                    _3530 = __3__37__0__0__g_cloudDensityVolumes[_3504]._macroNoiseParameter.x;
                    _3531 = __3__37__0__0__g_cloudDensityVolumes[_3504]._macroNoiseParameter.y;
                    _3532 = __3__37__0__0__g_cloudDensityVolumes[_3504]._macroNoiseParameter.z;
                    _3533 = __3__37__0__0__g_cloudDensityVolumes[_3504]._macroNoiseParameter.w;
                    _3535 = __3__37__0__0__g_cloudDensityVolumes[_3504]._detailNoiseParameter.x;
                    _3536 = __3__37__0__0__g_cloudDensityVolumes[_3504]._detailNoiseParameter.y;
                    _3537 = __3__37__0__0__g_cloudDensityVolumes[_3504]._detailNoiseParameter.z;
                    _3538 = __3__37__0__0__g_cloudDensityVolumes[_3504]._detailNoiseParameter.w;
                    _3540 = __3__37__0__0__g_cloudDensityVolumes[_3504]._modeParameter.x;
                    _3541 = __3__37__0__0__g_cloudDensityVolumes[_3504]._modeParameter.y;
                    _3543 = __3__37__0__0__g_cloudDensityVolumes[_3504]._vortexParameter.x;
                    _3544 = __3__37__0__0__g_cloudDensityVolumes[_3504]._vortexParameter.y;
                    _3545 = __3__37__0__0__g_cloudDensityVolumes[_3504]._vortexParameter.z;
                    _3546 = __3__37__0__0__g_cloudDensityVolumes[_3504]._vortexParameter.w;
                    _3548 = __3__37__0__0__g_cloudDensityVolumes[_3504]._spiralParameter.x;
                    _3549 = __3__37__0__0__g_cloudDensityVolumes[_3504]._spiralParameter.y;
                    _3550 = __3__37__0__0__g_cloudDensityVolumes[_3504]._spiralParameter.z;
                    _3551 = __3__37__0__0__g_cloudDensityVolumes[_3504]._spiralParameter.w;
                    _3553 = __3__37__0__0__g_cloudDensityVolumes[_3504]._animationParameter.x;
                    _3554 = __3__37__0__0__g_cloudDensityVolumes[_3504]._animationParameter.y;
                    _3555 = __3__37__0__0__g_cloudDensityVolumes[_3504]._animationParameter.z;
                    _3556 = __3__37__0__0__g_cloudDensityVolumes[_3504]._animationParameter.w;
                    _3558 = __3__37__0__0__g_cloudDensityVolumes[_3504]._flowParameter.x;
                    _3559 = __3__37__0__0__g_cloudDensityVolumes[_3504]._flowParameter.y;
                    _3560 = __3__37__0__0__g_cloudDensityVolumes[_3504]._flowParameter.z;
                    _3562 = __3__37__0__0__g_cloudDensityVolumes[_3504]._tornadoParameter.x;
                    _3563 = __3__37__0__0__g_cloudDensityVolumes[_3504]._tornadoParameter.y;
                    _3564 = __3__37__0__0__g_cloudDensityVolumes[_3504]._tornadoParameter.z;
                    _3565 = __3__37__0__0__g_cloudDensityVolumes[_3504]._tornadoParameter.w;
                    _3569 = mad(_3518, _3358, mad(_3514, _2837, (_3510 * _431))) + _3522;
                    _3573 = mad(_3519, _3358, mad(_3515, _2837, (_3511 * _431))) + _3523;
                    _3577 = mad(_3520, _3358, mad(_3516, _2837, (_3512 * _431))) + _3524;
                    _3579 = abs(_3573);
                    _3585 = max((abs(_3569) + -0.5f), max((_3579 + -0.5f), (abs(_3577) + -0.5f)));
                    if (!(_3585 >= 0.0f)) {
                      _3588 = __3__37__0__0__g_cloudDensityVolumes[_3504]._shapeParameter.y;
                      _3591 = max((saturate(_3588) * 0.5f), 0.0001f);
                      _3594 = saturate((_3591 + _3585) / _3591);  // [sem: expr_sat]
                      _3599 = 1.0f - ((_3594 * _3594) * (3.0f - (_3594 * 2.0f)));
                      if (!(_3599 <= 0.0f)) {
                        _3608 = sqrt((_3577 * _3577) + (_3569 * _3569)) * 2.0f;
                        _3612 = saturate(1.0f - (_3608 / max(_3544, 0.0001f)));  // [sem: expr_sat]
                        _3613 = _time.x * _3556;
                        _3614 = (_3540 == 1);
                        _3615 = (_3540 == 2);
                        if (_3614) {
                          _3692 = exp2(log2(_3612) * max(_3551, 0.0001f));
                          _3694 = max(_3550, 0.0001f);
                          _3698 = _3573 / (((max(_3549, 0.0001f) - _3694) * _3692) + _3694);
                          _3705 = (((_3612 * _3612) * _3543) * ((_3608 * _3545) + _3573)) - (_3612 * _3613);
                          _3706 = sin(_3705);
                          _3707 = cos(_3705);
                          _3710 = (_3707 * _3569) - (_3706 * _3577);
                          _3713 = (_3707 * _3577) + (_3706 * _3569);
                          if (_3615) {
                            _3715 = 0.0f;
                            _3716 = 1.0f;
                            _3717 = _3692;
                            _3718 = _3612;
                            _3719 = _3710;
                            _3720 = _3698;
                            _3721 = _3713;
                            _3741 = _3716;
                            _3742 = _3717;
                            _3743 = _3718;
                            _3744 = _3719;
                            _3745 = _3720;
                            _3746 = _3721;
                            _3747 = max(_3715, ((_3579 * 2.0f) + -1.0f));
                          } else {
                            _3726 = _3692;
                            _3727 = _3710;
                            _3728 = _3698;
                            _3729 = _3713;
                            _3730 = _3727 * 2.0f;
                            _3731 = _3728 * 2.0f;
                            _3732 = _3729 * 2.0f;
                            _3741 = 1.0f;
                            _3742 = _3726;
                            _3743 = _3612;
                            _3744 = _3727;
                            _3745 = _3728;
                            _3746 = _3729;
                            _3747 = (sqrt(((_3731 * _3731) + (_3730 * _3730)) + (_3732 * _3732)) + -1.0f);
                          }
                        } else {
                          if (_3615) {
                            _3619 = saturate(_3573 + 0.5f);  // [sem: expr_sat]
                            _3625 = max(_3562, 0.0001f);
                            _3628 = ((max(_3563, 0.0001f) - _3625) * exp2(log2(_3619) * max(_3564, 0.0001f))) + _3625;
                            _3630 = atan(_3577 / _3569);
                            _3633 = (_3569 < 0.0f);
                            _3634 = (_3569 == 0.0f);
                            _3635 = (_3577 >= 0.0f);
                            _3636 = (_3577 < 0.0f);
                            _3646 = max(((float)((uint)((uint)(_3541)))), 1.0f);
                            _3647 = _3619 * _3545;
                            _3658 = _3628 * _3538;
                            _3660 = max((_3628 - _3658), 0.0f);
                            _3661 = _3608 - _3660;
                            _3662 = _3660 * (acos(min(max(cos(((((_3647 * -6.2831855f) - _3613) + select((_3634 && _3635), 1.5707964f, select((_3634 && _3636), -1.5707964f, select((_3633 && _3636), (_3630 + -3.1415927f), select((_3633 && _3635), (_3630 + 3.1415927f), _3630))))) * _3646) + _3548), -1.0f), 1.0f)) / _3646);
                            _3667 = _3608 - _3628;
                            _3676 = saturate(1.0f - (_3608 / _3628));  // [sem: expr_sat]
                            _3679 = ((_3676 + _3647) * _3543) - _3613;
                            _3680 = sin(_3679);
                            _3681 = cos(_3679);
                            _3715 = ((saturate(_3546) * (((-0.0f - _3667) - _3658) + sqrt((_3661 * _3661) + (_3662 * _3662)))) + _3667);
                            _3716 = _3628;
                            _3717 = 0.0f;
                            _3718 = _3676;
                            _3719 = ((_3681 * _3569) - (_3680 * _3577));
                            _3720 = _3573;
                            _3721 = ((_3681 * _3577) + (_3680 * _3569));
                            _3741 = _3716;
                            _3742 = _3717;
                            _3743 = _3718;
                            _3744 = _3719;
                            _3745 = _3720;
                            _3746 = _3721;
                            _3747 = max(_3715, ((_3579 * 2.0f) + -1.0f));
                          } else {
                            _3726 = 0.0f;
                            _3727 = _3569;
                            _3728 = _3573;
                            _3729 = _3577;
                            _3730 = _3727 * 2.0f;
                            _3731 = _3728 * 2.0f;
                            _3732 = _3729 * 2.0f;
                            _3741 = 1.0f;
                            _3742 = _3726;
                            _3743 = _3612;
                            _3744 = _3727;
                            _3745 = _3728;
                            _3746 = _3729;
                            _3747 = (sqrt(((_3731 * _3731) + (_3730 * _3730)) + (_3732 * _3732)) + -1.0f);
                          }
                        }
                        if (_3531 > 0.0f) {
                          _3750 = _time.x * _3554;
                          _3754 = max(_3530, 0.0001f);
                          _3772 = (_3747 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_3750 * _3558) + _3532) + (_3754 * _3744)), (((_3750 * _3559) + _3533) + (_3754 * _3745)), (((_3750 * _3560) + _3537) + (_3754 * _3746))), 0.0f)).x) + -0.5f) * _3531));
                        } else {
                          _3772 = _3747;
                        }
                        if (_3614 && (_3546 > 0.0f)) {
                          _3777 = atan(_3577 / _3569);
                          _3780 = (_3569 < 0.0f);
                          _3781 = (_3569 == 0.0f);
                          _3782 = (_3577 >= 0.0f);
                          _3783 = (_3577 < 0.0f);
                          _3805 = (_3772 - (((_3546 * 0.5f) * _3743) * cos(((((_3608 * _3545) - _3613) + select((_3781 && _3782), 1.5707964f, select((_3781 && _3783), -1.5707964f, select((_3780 && _3783), (_3777 + -3.1415927f), select((_3780 && _3782), (_3777 + 3.1415927f), _3777))))) * max(((float)((uint)((uint)(_3541)))), 1.0f)) + _3548)));
                        } else {
                          _3805 = _3772;
                        }
                        if (_3615 && (_3565 > 0.0f)) {
                          _3813 = max(_3805, ((_3741 * _3565) - _3608));
                        } else {
                          _3813 = _3805;
                        }
                        _3815 = max(_3528, 0.0001f);
                        _3821 = saturate((((_3527 - (_3742 * _3553)) + _3813) + _3815) / (_3815 * 2.0f));  // [sem: expr_sat]
                        _3826 = 1.0f - ((_3821 * _3821) * (3.0f - (_3821 * 2.0f)));
                        if (!((_3826 >= 1.0f) || ((_2814 || (_3536 <= 0.0f)) || (_3826 <= 0.0f)))) {
                          _3834 = _time.x * _3555;
                          _3838 = max(_3535, 0.0001f);
                          // [sem: expr_sat]
                          _3862 = saturate(_3826 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_3834 * _3558) + _3532) + (_3838 * _3744)), (((_3834 * _3559) + _3533) + (_3838 * _3745)), (((_3834 * _3560) + _3537) + (_3838 * _3746))), 0.0f)).x) * _3536) * saturate(1.0f - abs((_3826 * 2.0f) + -1.0f))));
                        } else {
                          _3862 = _3826;  // [sem: expr_sat]
                        }
                        _3867 = (((_3599 * _3526) * _3862) + _3503);
                      } else {
                        _3867 = _3503;
                      }
                    } else {
                      _3867 = _3503;
                    }
                  } else {
                    _3867 = _3503;
                  }
                  _3868 = (uint)((uint)(_3504)) + (uint)(1);
                  if ((uint)_3868 < (uint)_cloudDensityVolumeInfo.x) {
                    _3503 = _3867;
                    _3504 = _3868;
                    continue;
                  }
                  while(true) {
                    _3873 = saturate(_3867);  // [sem: _3867_sat]
                    break;
                  }
                  break;
                }
              } else {
                _3873 = 0.0f;  // [sem: _3867_sat]
              }
              _3880 = max(_2038, (_2797 * _distanceScale));
              _3881 = ((_distanceScale * 20.0f) * (saturate(_3873 + (_3494 * _3484)) + saturate(_3355 + (_2977 * _2965))));
              break;
            }
          } else {
            _3880 = _2038;
            _3881 = ((log2(max(_2034, 0.5f)) * 0.6931472f) / _2037);
          }
          _3882 = dot(float3(_1061, _1062, _1063), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z));
          _3886 = min(max(_1373, 16.0f), (_atmosphereThickness + -16.0f));
          _3894 = max(_3886, 0.0f);
          _3903 = (-0.0f - sqrt(((_earthRadius * 2.0f) + _3894) * _3894)) / (_earthRadius + _3894);
          if (_3882 > _3903) {
            _3926 = ((exp2(log2(saturate((_3882 - _3903) / (1.0f - _3903))) * 0.2f) * 0.4921875f) + 0.50390625f);
          } else {
            _3926 = ((exp2(log2(saturate((_3903 - _3882) / (_3903 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          }
          _3928 = (exp2(log2(saturate((_3886 + -16.0f) / (_atmosphereThickness + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f;
          // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
          _3931 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3928, _3926), 0.0f);
          _3934 = dot(float3(_1061, _1062, _1063), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z));
          if (_3934 > _3903) {
            _3957 = ((exp2(log2(saturate((_3934 - _3903) / (1.0f - _3903))) * 0.2f) * 0.4921875f) + 0.50390625f);
          } else {
            _3957 = ((exp2(log2(saturate((_3903 - _3934) / (_3903 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          }
          // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
          _3958 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3928, _3957), 0.0f);
          _3961 = _1901 * saturate((1.0f - saturate(_424 / _248)) * 10.0f);
          _3966 = _427 * 0.5f;
          _3971 = ((_1383 + _394) * _3966) + _398;
          _3972 = ((_1384 + _393) * _3966) + _397;
          _3973 = ((_3961 + _392) * _3966) + _396;
          _3974 = ((_1969 + _391) * _3966) + _395;
          _3975 = _3974 + _3973;
          _3976 = _3931.x + _3971;
          _3983 = (float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 16) & 255)));
          _3986 = (float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 8) & 255)));
          _3988 = (float)((uint)((uint)(_rayleighScatteringColor & 255)));
          _3995 = _mieAerosolDensity * 2e-05f;
          _3996 = _3995 * (_mieAerosolAbsorption + 1.0f);
          _3997 = _3996 * (_3931.y + _3972);
          _4006 = _cloudScatteringCoefficient / _distanceScale;
          _4007 = _4006 * (_3880 + _3975);
          // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
          // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
          _4008 = (_3983 * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_1);
          _4009 = _4008 * _3976;
          _4010 = _4007 + _3997;
          _4012 = (_3986 * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_2);
          _4013 = _4012 * _3976;
          _4015 = (_3988 * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_3);
          // RenoDX: <<< [Patch: SkySpectralOzone]
          _4016 = _4015 * _3976;
          _4021 = exp2((_4009 + _4010) * -1.442695f);
          _4022 = exp2((_4013 + _4010) * -1.442695f);
          _4023 = exp2((_4016 + _4010) * -1.442695f);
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
          float _cloudRedFactor = CloudReddeningFactor((_3880 + _4006), _dawnDuskFactor, false);
          _4021 *= 1.f;               // R unchanged
          _4022 *= _cloudRedFactor;   // G attenuated
          _4023 *= _cloudRedFactor;   // B attenuated
          // RenoDX: <<< [Patch: DawnDuskCloudReddening]
          _4036 = ((_4022 * 0.33951f) + (_4021 * 0.61312f)) + (_4023 * 0.04737f);
          _4037 = ((_4022 * 0.91636f) + (_4021 * 0.0702f)) + (_4023 * 0.01345f);
          _4038 = ((_4022 * 0.10958f) + (_4021 * 0.02062f)) + (_4023 * 0.8698f);
          _4039 = _1384 * _1364;
          _4040 = _4036 * _4039;
          _4041 = _4037 * _4039;
          _4042 = _4038 * _4039;
          _4043 = _4006 * _distanceScale;
          _4050 = exp2(log2(1.0f - exp2((_4043 * -14.42695f) * _3961)) * 1.25f);
          _4054 = 1.0f - exp2((_4043 * -288.539f) * _1969);
          _4058 = _1383 * 1.9607843e-07f;
          _4060 = ((_193 * 0.059683103f) * _1364) * _4058;
          _4068 = _miePhaseConst * _miePhaseConst;
          _4074 = _4068 + 1.0f;
          _4081 = (((1.0f - _4068) * 3.0f) / ((_4068 + 2.0f) * 2.0f)) * 0.07957747f;
          // RenoDX: >>> [Patch: DawnDuskImprovements] [Version: 1.13.00]
          // Description: Uses the boosted Mie-g formula only inside the explicit Dawn/Dusk gate and executes the exact clean native assignment in the Off branch.
          [branch]
          if (DAWN_DUSK_IMPROVEMENTS == 1.f) {
            float _rndx_mie_g2_4079 = _boostedMieG * _boostedMieG;
            float _rndx_mie_g2p1_4079 = _rndx_mie_g2_4079 + 1.0f;
            float _rndx_mie_norm_4079 = (((1.0f - _rndx_mie_g2_4079) * 3.0f) / ((_rndx_mie_g2_4079 + 2.0f) * 2.0f)) * 0.07957747f;
            _4087 = (_rndx_mie_norm_4079 * _3995) * (_193 / exp2(log2(_rndx_mie_g2p1_4079 - (_boostedMieG * _195)) * 1.5f));
          } else {
            _4087 = (_4081 * _3995) * (_193 / exp2(log2(_4074 - (_miePhaseConst * _195)) * 1.5f));
          }
          // RenoDX: <<< [Patch: DawnDuskImprovements]
          _4097 = _4050 * (((_203 * 64.0f) * _1364) * _3961);
          _4105 = ((_1969 * 2.0f) * _1364) * _221;
          _4108 = ((_4105 * _4036) * _4054) * _volumeFogScatterColor.x;
          _4111 = ((_4105 * _4037) * _4054) * _volumeFogScatterColor.y;
          _4114 = ((_4105 * _4038) * _4054) * _volumeFogScatterColor.z;
          _4144 = (_4006 * (_3881 + _3975)) + (_3996 * _3972);
          _4153 = exp2(((_4008 * _3971) + _4144) * -1.442695f);
          _4154 = exp2(((_4012 * _3971) + _4144) * -1.442695f);
          _4155 = exp2(((_4015 * _3971) + _4144) * -1.442695f);
          // RenoDX: >>> [Patch: DawnDuskCloudReddening] [Version: 1.13.00]
          // Description: Attenuates only the exact green and blue members of this native RGB transmittance triplet using the path-specific cloud optical depth; red is unchanged and the helper returns identity unless all feature gates are active.
          float _rndx_cloud_red_2_4145 = CloudReddeningFactor((_3881 + _4006), _dawnDuskFactor, false);
          _4154 *= _rndx_cloud_red_2_4145;
          _4155 *= _rndx_cloud_red_2_4145;
          // RenoDX: <<< [Patch: DawnDuskCloudReddening]
          _4175 = _1384 * _3995;
          _4179 = _4006 * (_1969 + _3961);
          // RenoDX: >>> [Patch: SkySpectralRayleigh] [Version: 1.16.00]
          // Description: Converts this ray-march step's Rayleigh in-scatter radiance with the
          //              spectral matrix instead of the vanilla RGB matrix. The Rayleigh term
          //              (transmittance x beta x phase) is per-wavelength radiance and needs the
          //              spectral-to-working conversion; the Mie term is artist colour already in
          //              display space, so SKY_VAN_DOT keeps it on the vanilla matrix. Beta stays
          //              the native packed value in both branches, only the matrix differs, and each
          //              Off arm is the complete native RGB expression. The same conversion applies
          //              to the sun's direct single-scatter sub-term inside _4187/_4195/_4203, so it
          //              matches the moon counterpart in _4267/_4275/_4283 and both bodies use one
          //              matrix within a pixel; the volume-fog, cloud and Mie sub-terms sharing those
          //              statements carry no Rayleigh beta and keep the vanilla matrix.
          _4182 = SKY_SCATTERING
            ? (SKY_RAY_INSCATTER(0, _4153, _4154, _4155, _3983, _3986, _3988, _4058) + SKY_VAN_DOT(0, _4153, _4154, _4155) * (_4179 + _mieScatterColor.x * _4175))
            : (((_4154 * 0.33951f) + (_4153 * 0.61312f)) + (_4155 * 0.04737f)) * (((_3983 * _4058) + _4179) + (_mieScatterColor.x * _4175));
          _4187 = (((((_4087 * _4040) * _mieScatterColor.x) + (SKY_SCATTERING ? SKY_RAY_INSCATTER(0, _4021, _4022, _4023, _3983, _3986, _3988, _4060) : ((_3983 * _4060) * _4036))) + ((_4108 + (_4097 * _4036)) * _4006)) + (_4182 * _1168)) * _427;
          _4190 = SKY_SCATTERING
            ? (SKY_RAY_INSCATTER(1, _4153, _4154, _4155, _3983, _3986, _3988, _4058) + SKY_VAN_DOT(1, _4153, _4154, _4155) * (_4179 + _mieScatterColor.y * _4175))
            : (((_4154 * 0.91636f) + (_4153 * 0.0702f)) + (_4155 * 0.01345f)) * (((_3986 * _4058) + _4179) + (_mieScatterColor.y * _4175));
          _4195 = (((((_4087 * _4041) * _mieScatterColor.y) + (SKY_SCATTERING ? SKY_RAY_INSCATTER(1, _4021, _4022, _4023, _3983, _3986, _3988, _4060) : ((_3986 * _4060) * _4037))) + ((_4111 + (_4097 * _4037)) * _4006)) + (_4190 * _1169)) * _427;
          _4198 = SKY_SCATTERING
            ? (SKY_RAY_INSCATTER(2, _4153, _4154, _4155, _3983, _3986, _3988, _4058) + SKY_VAN_DOT(2, _4153, _4154, _4155) * (_4179 + _mieScatterColor.z * _4175))
            : (((_4154 * 0.10958f) + (_4153 * 0.02062f)) + (_4155 * 0.8698f)) * ((_4179 + (_3988 * _4058)) + (_mieScatterColor.z * _4175));
          _4203 = (((((_4087 * _4042) * _mieScatterColor.z) + (SKY_SCATTERING ? SKY_RAY_INSCATTER(2, _4021, _4022, _4023, _3983, _3986, _3988, _4060) : ((_3988 * _4060) * _4038))) + ((_4114 + (_4097 * _4038)) * _4006)) + (_4198 * _1170)) * _427;
          // RenoDX: <<< [Patch: SkySpectralRayleigh]
          _4204 = _3958.x + _3971;
          _4206 = _3996 * (_3958.y + _3972);
          _4207 = _4008 * _4204;
          _4208 = _4007 + _4206;
          _4210 = _4012 * _4204;
          _4212 = _4015 * _4204;
          _4217 = exp2((_4207 + _4208) * -1.442695f);
          _4218 = exp2((_4210 + _4208) * -1.442695f);
          _4219 = exp2((_4212 + _4208) * -1.442695f);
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
          float _cloudRedFactor3 = CloudReddeningFactor((_3880 + _4006), _dawnDuskFactor, false);
          _4217 *= 1.f;                // R unchanged
          _4218 *= _cloudRedFactor3;   // G attenuated
          _4219 *= _cloudRedFactor3;   // B attenuated
          // RenoDX: <<< [Patch: DawnDuskCloudReddening]
          _4236 = (_229 * 0.059683103f) * _4058;
          _4247 = (_4175 * _4081) * (_229 / exp2(log2(_4074 - (_miePhaseConst * _230)) * 1.5f));
          _4259 = (_4006 * _1364) * ((((_245 * 2.0f) * _1969) * _4054) + (((_237 * 64.0f) * _3961) * _4050));
          // RenoDX: >>> [Patch: SkySpectralRayleigh] [Version: 1.16.00]
          // Description: Converts the second in-scatter cluster's Rayleigh radiance with the
          //              spectral matrix instead of the vanilla RGB matrix, leaving the Mie term on
          //              the vanilla matrix because it is artist colour already in display space.
          //              Here the Rayleigh phase carrier is the product _4236 * _1364, so the whole
          //              product is the phase argument and the sun-blend factor _1364 stays applied
          //              to the Mie term separately. Beta stays the native packed value on both
          //              arms, only the matrix differs, and each disabled branch is the complete native
          //              RGB expression.
          _4267 = SKY_SCATTERING
            ? ((((SKY_RAY_INSCATTER(0, _4217, _4218, _4219, _3983, _3986, _3988, _4236 * _1364) + SKY_VAN_DOT(0, _4217, _4218, _4219) * (((_4247 * _mieScatterColor.x) * _1364) + _4259)) + (_4182 * _1171)) * _427) + _404)
            : (((((((_4247 * _mieScatterColor.x) + (_3983 * _4236)) * _1364) + _4259) * (((_4218 * 0.33951f) + (_4217 * 0.61312f)) + (_4219 * 0.04737f))) + (_4182 * _1171)) * _427) + _404;
          _4275 = SKY_SCATTERING
            ? ((((SKY_RAY_INSCATTER(1, _4217, _4218, _4219, _3983, _3986, _3988, _4236 * _1364) + SKY_VAN_DOT(1, _4217, _4218, _4219) * (((_4247 * _mieScatterColor.y) * _1364) + _4259)) + (_4190 * _1172)) * _427) + _403)
            : (((((((_4247 * _mieScatterColor.y) + (_3986 * _4236)) * _1364) + _4259) * (((_4218 * 0.91636f) + (_4217 * 0.0702f)) + (_4219 * 0.01345f))) + (_4190 * _1172)) * _427) + _403;
          _4283 = SKY_SCATTERING
            ? ((((SKY_RAY_INSCATTER(2, _4217, _4218, _4219, _3983, _3986, _3988, _4236 * _1364) + SKY_VAN_DOT(2, _4217, _4218, _4219) * (((_4247 * _mieScatterColor.z) * _1364) + _4259)) + (_4198 * _1173)) * _427) + _402)
            : (((((((_4247 * _mieScatterColor.z) + (_3988 * _4236)) * _1364) + _4259) * (((_4218 * 0.10958f) + (_4217 * 0.02062f)) + (_4219 * 0.8698f))) + (_4198 * _1173)) * _427) + _402;
          // RenoDX: <<< [Patch: SkySpectralRayleigh]
          if (_3961 > 0.001f) {
            _4287 = _cloudPhaseConstFront * 0.5f;
            _4288 = _4287 * _4287;
            _4304 = _4006 * ((_3880 * 0.2f) + _3975);
            _4305 = _4304 + _3997;
            _4312 = exp2((_4009 + _4305) * -1.442695f);
            _4313 = exp2((_4013 + _4305) * -1.442695f);
            _4314 = exp2((_4016 + _4305) * -1.442695f);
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
            float _cloudRedFactor4 = CloudReddeningFactor(((_3880 * 0.20000000298023224f) + _4006), _dawnDuskFactor, false);
            _4312 *= 1.f;                // R unchanged
            _4313 *= _cloudRedFactor4;   // G attenuated
            _4314 *= _cloudRedFactor4;   // B attenuated
            // RenoDX: <<< [Patch: DawnDuskCloudReddening]
            _4333 = ((((1.0f - _4288) * 3.0f) / ((_4288 + 2.0f) * 2.0f)) * 0.07957747f) * (((_3961 * _1364) * 51.2f) * _427);
            _4335 = _4050 * _4006;
            _4336 = _4335 * (_4333 * (_193 / exp2(log2((1.0f - (_cloudPhaseConstFront * _183)) + _4288) * 1.5f)));
            _4350 = _4304 + _4206;
            _4357 = exp2((_4207 + _4350) * -1.442695f);
            _4358 = exp2((_4210 + _4350) * -1.442695f);
            _4359 = exp2((_4212 + _4350) * -1.442695f);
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
            float _cloudRedFactor5 = CloudReddeningFactor(((_3880 * 0.20000000298023224f) + _4006), _dawnDuskFactor, false);
            _4357 *= 1.f;                // R unchanged
            _4358 *= _cloudRedFactor5;   // G attenuated
            _4359 *= _cloudRedFactor5;   // B attenuated
            // RenoDX: <<< [Patch: DawnDuskCloudReddening]
            _4376 = _4335 * (_4333 * (_229 / exp2(log2((1.0f - (_cloudPhaseConstFront * _227)) + _4288) * 1.5f)));
            _4384 = ((_4336 * (((_4313 * 0.33951f) + (_4312 * 0.61312f)) + (_4314 * 0.04737f))) + _4187);
            _4385 = ((_4336 * (((_4313 * 0.91636f) + (_4312 * 0.0702f)) + (_4314 * 0.01345f))) + _4195);
            _4386 = ((_4336 * (((_4313 * 0.10958f) + (_4312 * 0.02062f)) + (_4314 * 0.8698f))) + _4203);
            _4387 = ((_4376 * (((_4358 * 0.33951f) + (_4357 * 0.61312f)) + (_4359 * 0.04737f))) + _4267);
            _4388 = ((_4376 * (((_4358 * 0.91636f) + (_4357 * 0.0702f)) + (_4359 * 0.01345f))) + _4275);
            _4389 = ((_4376 * (((_4358 * 0.10958f) + (_4357 * 0.02062f)) + (_4359 * 0.8698f))) + _4283);
          } else {
            _4384 = _4187;
            _4385 = _4195;
            _4386 = _4203;
            _4387 = _4267;
            _4388 = _4275;
            _4389 = _4283;
          }
          _4390 = saturate(((float)((int)((int)(((float)((uint)((uint)(_1026)))) * 0.33f)))) + _140) * _precomputedAmbient7.y;
          _4403 = _420;
          _4404 = select(_1021, _1023, 0);
          _4405 = _1026;
          _4406 = _4387;
          _4407 = _4388;
          _4408 = _4389;
          _4409 = (((((_precomputedAmbients[48].x) * _427) * (_4108 + (_4040 * _3995))) + _401) + (_4384 * _4390));
          _4410 = (((((_precomputedAmbients[48].y) * _427) * (_4111 + (_4041 * _3995))) + _400) + (_4385 * _4390));
          _4411 = (((((_precomputedAmbients[48].z) * _427) * (_4114 + (_4042 * _3995))) + _399) + (_4386 * _4390));
          _4412 = _3971;
          _4413 = _3972;
          _4414 = _3973;
          _4415 = _3974;
          _4416 = _1383;
          _4417 = _1384;
          _4418 = _3961;
          _4419 = _1969;
          _4420 = ((int)(uint)(_1038));
          _4421 = ((int)(uint)((int)(exp2((_3975 * -1.442695f) * _4006) < 0.001f)));
        }
        _4422 = (uint)((uint)(_4405)) + (uint)(1);
        if ((((uint)_4422 < (uint)300) && (_4420 != 0)) && (_4421 == 0)) {
          _390 = _4420;
          _391 = _4419;
          _392 = _4418;
          _393 = _4417;
          _394 = _4416;
          _395 = _4415;
          _396 = _4414;
          _397 = _4413;
          _398 = _4412;
          _399 = _4411;
          _400 = _4410;
          _401 = _4409;
          _402 = _4408;
          _403 = _4407;
          _404 = _4406;
          _405 = _4422;
          _406 = _4404;
          _407 = _4403;
          continue;
        }
        _4430 = select((_4421 != 0), 1e+06f, _4414);
        if (_141) {
          _4436 = _cloudCirrusAltitude + _earthRadius;
          _4440 = _163 - ((_160 - (_4436 * _4436)) * _164);
          if (!(_4440 < 0.0f)) {
            _4448 = ((sqrt(_4440) - _159) / (_157 * 2.0f));
          } else {
            _4448 = -1.0f;
          }
          _4452 = _163 - ((_160 - (_earthRadius * _earthRadius)) * _164);
          if (!(_4452 < 0.0f)) {
            _4460 = ((sqrt(_4452) - _159) / (_157 * 2.0f));
          } else {
            _4460 = -1.0f;
          }
          if ((_4448 >= 0.0f) && (_4460 <= 0.0f)) {
            _4466 = _cloudCirrusScale * 5e-05f;
            _4467 = _4448 * _125;
            _4469 = _4448 * _127;
            _4470 = _4467 + _viewPos.x;
            _4471 = (_4448 * _126) + _viewPos.y;
            _4472 = _4469 + _viewPos.z;
            _4480 = (_4470 * _4466) - (_cloudScroll.y * 0.0003f);
            _4481 = (_4472 * _4466) - (_cloudScroll.x * 0.0003f);
            // [sem: _3__36__0__0__g_texCirrus_SampleBias]
            _4485 = __3__36__0__0__g_texCirrus.SampleBias(__0__95__0__0__g_samplerAnisotropicWrap, float2(_4480, _4481), -1.0f, int2(0, 0));
            _47[0] = _4485.x;
            _47[1] = _4485.y;
            _47[2] = _4485.z;
            _47[3] = _4485.w;
            _4497 = max(0.01f, ((3.0f - _cloudCirrusDensity) * 20000.0f));
            _4501 = sqrt((_4467 * _4467) + (_4469 * _4469));
            if (!(_4501 > _4497)) {
              _4509 = (1.0f - cos((1.5707964f / _4497) * _4501));
            } else {
              _4509 = 1.0f;
            }
            _4510 = _4509 * _cloudCirrusDensity;
            _47[0] = ((_4485.x * _cloudCirrusWeightR) * _4510);
            _47[1] = ((_4510 * _4485.y) * _cloudCirrusWeightG);
            _47[2] = ((_4510 * _4485.z) * _cloudCirrusWeightB);
            _4539 = ((((sin(mad(_4481, -0.6f, (_4480 * 0.8f)) * 3.03f) * 0.25f) * sin(mad(_4481, 0.8f, (_4480 * 0.6f)) * 3.03f)) + ((sin(_4480 * 1.5f) * 0.5f) * sin(_4481 * 1.5f))) * 1.6000001f) + 1.5f;
            _4542 = (int)(min(max(_4539, 0.0f), 2.0f));
            _4551 = _47[min((uint)(_4542), 3u)];
            _4554 = (((_47[min((uint)(((int)((int)(_4542) + (int)(1)) % (int)(3))), 3u)]) - _4551) * saturate(_4539 - ((float)((int)(_4542))))) + _4551;
            _4555 = _4471 + _earthRadius;
            _4556 = _4470 * _4470;
            _4558 = _4472 * _4472;
            _4559 = _4558 + _4556;
            _4561 = sqrt(_4559 + (_4555 * _4555));
            _4562 = _4470 / _4561;
            _4563 = _4555 / _4561;
            _4564 = _4472 / _4561;
            _4565 = _4561 - _earthRadius;
            if (_4565 > 0.0f) {
              _4568 = dot(float3(_4562, _4563, _4564), float3(_125, _126, _127));
              _4578 = min(max(_4565, 16.0f), (_atmosphereThickness + -16.0f));
              _4586 = max(_4578, 0.0f);
              _4593 = (-0.0f - sqrt((_4586 + (_earthRadius * 2.0f)) * _4586)) / (_4586 + _earthRadius);
              _4594 = (_4568 > _4593);
              if (_4594) {
                _4616 = ((exp2(log2(saturate((_4568 - _4593) / (1.0f - _4593))) * 0.2f) * 0.4921875f) + 0.50390625f);
              } else {
                _4616 = ((exp2(log2(saturate((_4593 - _4568) / (_4593 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
              }
              _4618 = (exp2(log2(saturate((_4578 + -16.0f) / (_atmosphereThickness + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f;
              // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod]
              _4626 = __3__36__0__0__g_texPrecomputedLUTMultiGatherAccum.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_4618, _4616, ((1.0f - exp2(-1.1541561f - (dot(float3(_4562, _4563, _4564), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z)) * 4.039546f))) * 1.0280913f)), 0.0f);
              if (_4594) {
                _4656 = ((exp2(log2(saturate((_4568 - _4593) / (1.0f - _4593))) * 0.2f) * 0.4921875f) + 0.50390625f);
              } else {
                _4656 = ((exp2(log2(saturate((_4593 - _4568) / (_4593 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
              }
              // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod]
              _4662 = __3__36__0__0__g_texPrecomputedLUTMultiGatherAccum.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_4618, _4656, ((1.0f - exp2(-1.1541561f - (dot(float3(_4562, _4563, _4564), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z)) * 4.039546f))) * 1.0280913f)), 0.0f);
              _4670 = _4626.x;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
              _4671 = _4626.y;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
              _4672 = _4626.z;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
              _4673 = (_4662.x * 0.25f);  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
              _4674 = (_4662.y * 0.25f);  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
              _4675 = (_4662.z * 0.25f);  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            } else {
              _4670 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
              _4671 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
              _4672 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
              _4673 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
              _4674 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
              _4675 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            }
            _4684 = max(_4565, 0.01f);
            _4685 = -0.0f - _4684;
            _4694 = exp2((_4685 / _rayleighScaledHeight) * 1.442695f);
            _4695 = exp2((_4685 / _mieScaledHeight) * 1.442695f);
            _4699 = _4470 - _viewPos.x;
            _4700 = _4472 - _viewPos.z;
            _4703 = (_4699 * _4699) + (_4700 * _4700);
            _4704 = sqrt(_4703);
            _4710 = max(((_4704 * _4704) + -400000.0f), 0.0f) * 1e-06f;
            _4711 = _cloudAltitude - _4710;
            _4714 = _cloudDetailScale * 0.004f;
            _4717 = _cloudBaseScale * 0.0004f;
            _4720 = _4471 + _earthRadius;
            _4727 = (((-0.0f - _earthRadius) - _4711) + sqrt(_4559 + (_4720 * _4720))) / _cloudThickness;
            if (!((_4727 < 0.0f) || (_4727 > 1.0f))) {
              _4750 = (((_cloudFlow * 0.001f) * _cloudScrollMultiplier) * _time.x) + _cloudSeed;
              _4751 = _4471 - _4711;
              _4765 = _4714 / _4717;
              _4766 = _4765 * _4717;
              _4768 = _4765 * _4750;
              _4784 = (4.0f - (saturate(max((_4704 + -2500.0f), 0.0f) * 0.05f) * 3.0f)) * (_cloudDetailScale * 0.001884f);
              _4788 = _4766 * 4.355f;
              _4805 = 1.0f - sqrt(saturate((1.0f - _4727) * 1.4285715f));
              _4823 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_4714 * _4470) - (_4766 * _cloudScroll.x)), ((_4751 * _4714) - _4768), ((_4714 * _4472) - (_4766 * _cloudScroll.y))), 0.0f)).x)) * _cloudDetailRatio) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_4784 * _4470) - (_4788 * _cloudScroll.x)), ((_4784 * _4751) - (_4768 * 4.355f)), ((_4784 * _4472) - (_4788 * _cloudScroll.y))), 0.0f)).x)) * ((saturate(_4727 * 4.0f) * 0.8f) + 0.2f);
              _4830 = (saturate(((saturate(saturate(((saturate((_cloudBaseDensity * 0.5f) + 0.175f) * 3.0f) + -1.5f) + ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_4717 * (_4470 - _cloudScroll.x)), ((_4717 * _4751) - _4750), (_4717 * (_4472 - _cloudScroll.y))), 0.0f)).x) + -0.5f) * ((_cloudBaseContrast * 10.0f) + 1.0f))) - max((_4805 * 0.5f), ((_4805 * _4805) * _4805))) * saturate(_4727 * 10.0f)) - _4823) / (1.0f - _4823)) * _cloudAlpha);
            } else {
              _4830 = 0.0f;
            }
            if (_cloudFadeRange > 1e-05f) {
              _4842 = saturate((((1.0f - _cloudNear) * _4704) / max(1e-05f, _cloudFadeRange)) + _cloudNear);  // [sem: expr_sat]
            } else {
              _4842 = 1.0f;  // [sem: expr_sat]
            }
            if (!((_379 == 0) || (_cloudDensityVolumeInfo.x == 0))) {
              _4853 = 0.0f;
              _4854 = 0;
              while(true) {
                _5218 = _4853;
                if (!((((int)((uint)(1) << (_4854 & 31))) & _379) == 0)) {
                  _4862 = __3__37__0__0__g_cloudDensityVolumes[_4854]._relativeWorldToLocal[0].x;
                  _4863 = __3__37__0__0__g_cloudDensityVolumes[_4854]._relativeWorldToLocal[1].x;
                  _4864 = __3__37__0__0__g_cloudDensityVolumes[_4854]._relativeWorldToLocal[2].x;
                  _4866 = __3__37__0__0__g_cloudDensityVolumes[_4854]._relativeWorldToLocal[0].y;
                  _4867 = __3__37__0__0__g_cloudDensityVolumes[_4854]._relativeWorldToLocal[1].y;
                  _4868 = __3__37__0__0__g_cloudDensityVolumes[_4854]._relativeWorldToLocal[2].y;
                  _4870 = __3__37__0__0__g_cloudDensityVolumes[_4854]._relativeWorldToLocal[0].z;
                  _4871 = __3__37__0__0__g_cloudDensityVolumes[_4854]._relativeWorldToLocal[1].z;
                  _4872 = __3__37__0__0__g_cloudDensityVolumes[_4854]._relativeWorldToLocal[2].z;
                  _4874 = __3__37__0__0__g_cloudDensityVolumes[_4854]._relativeWorldToLocal[0].w;
                  _4875 = __3__37__0__0__g_cloudDensityVolumes[_4854]._relativeWorldToLocal[1].w;
                  _4876 = __3__37__0__0__g_cloudDensityVolumes[_4854]._relativeWorldToLocal[2].w;
                  _4878 = __3__37__0__0__g_cloudDensityVolumes[_4854]._shapeParameter.x;
                  _4879 = __3__37__0__0__g_cloudDensityVolumes[_4854]._shapeParameter.z;
                  _4880 = __3__37__0__0__g_cloudDensityVolumes[_4854]._shapeParameter.w;
                  _4882 = __3__37__0__0__g_cloudDensityVolumes[_4854]._macroNoiseParameter.x;
                  _4883 = __3__37__0__0__g_cloudDensityVolumes[_4854]._macroNoiseParameter.y;
                  _4884 = __3__37__0__0__g_cloudDensityVolumes[_4854]._macroNoiseParameter.z;
                  _4885 = __3__37__0__0__g_cloudDensityVolumes[_4854]._macroNoiseParameter.w;
                  _4887 = __3__37__0__0__g_cloudDensityVolumes[_4854]._detailNoiseParameter.x;
                  _4888 = __3__37__0__0__g_cloudDensityVolumes[_4854]._detailNoiseParameter.y;
                  _4889 = __3__37__0__0__g_cloudDensityVolumes[_4854]._detailNoiseParameter.z;
                  _4890 = __3__37__0__0__g_cloudDensityVolumes[_4854]._detailNoiseParameter.w;
                  _4892 = __3__37__0__0__g_cloudDensityVolumes[_4854]._modeParameter.x;
                  _4893 = __3__37__0__0__g_cloudDensityVolumes[_4854]._modeParameter.y;
                  _4895 = __3__37__0__0__g_cloudDensityVolumes[_4854]._vortexParameter.x;
                  _4896 = __3__37__0__0__g_cloudDensityVolumes[_4854]._vortexParameter.y;
                  _4897 = __3__37__0__0__g_cloudDensityVolumes[_4854]._vortexParameter.z;
                  _4898 = __3__37__0__0__g_cloudDensityVolumes[_4854]._vortexParameter.w;
                  _4900 = __3__37__0__0__g_cloudDensityVolumes[_4854]._spiralParameter.x;
                  _4901 = __3__37__0__0__g_cloudDensityVolumes[_4854]._spiralParameter.y;
                  _4902 = __3__37__0__0__g_cloudDensityVolumes[_4854]._spiralParameter.z;
                  _4903 = __3__37__0__0__g_cloudDensityVolumes[_4854]._spiralParameter.w;
                  _4905 = __3__37__0__0__g_cloudDensityVolumes[_4854]._animationParameter.x;
                  _4906 = __3__37__0__0__g_cloudDensityVolumes[_4854]._animationParameter.y;
                  _4907 = __3__37__0__0__g_cloudDensityVolumes[_4854]._animationParameter.z;
                  _4908 = __3__37__0__0__g_cloudDensityVolumes[_4854]._animationParameter.w;
                  _4910 = __3__37__0__0__g_cloudDensityVolumes[_4854]._flowParameter.x;
                  _4911 = __3__37__0__0__g_cloudDensityVolumes[_4854]._flowParameter.y;
                  _4912 = __3__37__0__0__g_cloudDensityVolumes[_4854]._flowParameter.z;
                  _4914 = __3__37__0__0__g_cloudDensityVolumes[_4854]._tornadoParameter.x;
                  _4915 = __3__37__0__0__g_cloudDensityVolumes[_4854]._tornadoParameter.y;
                  _4916 = __3__37__0__0__g_cloudDensityVolumes[_4854]._tornadoParameter.z;
                  _4917 = __3__37__0__0__g_cloudDensityVolumes[_4854]._tornadoParameter.w;
                  _4921 = mad(_4870, _4472, mad(_4866, _4471, (_4862 * _4470))) + _4874;
                  _4925 = mad(_4871, _4472, mad(_4867, _4471, (_4863 * _4470))) + _4875;
                  _4929 = mad(_4872, _4472, mad(_4868, _4471, (_4864 * _4470))) + _4876;
                  _4931 = abs(_4925);
                  _4937 = max((abs(_4921) + -0.5f), max((_4931 + -0.5f), (abs(_4929) + -0.5f)));
                  if (!(_4937 >= 0.0f)) {
                    _4940 = __3__37__0__0__g_cloudDensityVolumes[_4854]._shapeParameter.y;
                    _4943 = max((saturate(_4940) * 0.5f), 0.0001f);
                    _4946 = saturate((_4943 + _4937) / _4943);  // [sem: expr_sat]
                    _4951 = 1.0f - ((_4946 * _4946) * (3.0f - (_4946 * 2.0f)));
                    if (!(_4951 <= 0.0f)) {
                      _4960 = sqrt((_4929 * _4929) + (_4921 * _4921)) * 2.0f;
                      _4964 = saturate(1.0f - (_4960 / max(_4896, 0.0001f)));  // [sem: expr_sat]
                      _4965 = _time.x * _4908;
                      _4966 = (_4892 == 1);
                      _4967 = (_4892 == 2);
                      if (_4966) {
                        _5044 = exp2(log2(_4964) * max(_4903, 0.0001f));
                        _5046 = max(_4902, 0.0001f);
                        _5050 = _4925 / (((max(_4901, 0.0001f) - _5046) * _5044) + _5046);
                        _5057 = (((_4964 * _4964) * _4895) * ((_4960 * _4897) + _4925)) - (_4964 * _4965);
                        _5058 = sin(_5057);
                        _5059 = cos(_5057);
                        _5062 = (_5059 * _4921) - (_5058 * _4929);
                        _5065 = (_5059 * _4929) + (_5058 * _4921);
                        if (_4967) {
                          _5067 = 0.0f;
                          _5068 = 1.0f;
                          _5069 = _5044;
                          _5070 = _4964;
                          _5071 = _5062;
                          _5072 = _5050;
                          _5073 = _5065;
                          _5093 = _5068;
                          _5094 = _5069;
                          _5095 = _5070;
                          _5096 = _5071;
                          _5097 = _5072;
                          _5098 = _5073;
                          _5099 = max(_5067, ((_4931 * 2.0f) + -1.0f));
                        } else {
                          _5078 = _5044;
                          _5079 = _5062;
                          _5080 = _5050;
                          _5081 = _5065;
                          _5082 = _5079 * 2.0f;
                          _5083 = _5080 * 2.0f;
                          _5084 = _5081 * 2.0f;
                          _5093 = 1.0f;
                          _5094 = _5078;
                          _5095 = _4964;
                          _5096 = _5079;
                          _5097 = _5080;
                          _5098 = _5081;
                          _5099 = (sqrt(((_5083 * _5083) + (_5082 * _5082)) + (_5084 * _5084)) + -1.0f);
                        }
                      } else {
                        if (_4967) {
                          _4971 = saturate(_4925 + 0.5f);  // [sem: expr_sat]
                          _4977 = max(_4914, 0.0001f);
                          _4980 = ((max(_4915, 0.0001f) - _4977) * exp2(log2(_4971) * max(_4916, 0.0001f))) + _4977;
                          _4982 = atan(_4929 / _4921);
                          _4985 = (_4921 < 0.0f);
                          _4986 = (_4921 == 0.0f);
                          _4987 = (_4929 >= 0.0f);
                          _4988 = (_4929 < 0.0f);
                          _4998 = max(((float)((uint)((uint)(_4893)))), 1.0f);
                          _4999 = _4971 * _4897;
                          _5010 = _4980 * _4890;
                          _5012 = max((_4980 - _5010), 0.0f);
                          _5013 = _4960 - _5012;
                          _5014 = _5012 * (acos(min(max(cos(((((_4999 * -6.2831855f) - _4965) + select((_4986 && _4987), 1.5707964f, select((_4986 && _4988), -1.5707964f, select((_4985 && _4988), (_4982 + -3.1415927f), select((_4985 && _4987), (_4982 + 3.1415927f), _4982))))) * _4998) + _4900), -1.0f), 1.0f)) / _4998);
                          _5019 = _4960 - _4980;
                          _5028 = saturate(1.0f - (_4960 / _4980));  // [sem: expr_sat]
                          _5031 = ((_5028 + _4999) * _4895) - _4965;
                          _5032 = sin(_5031);
                          _5033 = cos(_5031);
                          _5067 = ((saturate(_4898) * (((-0.0f - _5019) - _5010) + sqrt((_5013 * _5013) + (_5014 * _5014)))) + _5019);
                          _5068 = _4980;
                          _5069 = 0.0f;
                          _5070 = _5028;
                          _5071 = ((_5033 * _4921) - (_5032 * _4929));
                          _5072 = _4925;
                          _5073 = ((_5033 * _4929) + (_5032 * _4921));
                          _5093 = _5068;
                          _5094 = _5069;
                          _5095 = _5070;
                          _5096 = _5071;
                          _5097 = _5072;
                          _5098 = _5073;
                          _5099 = max(_5067, ((_4931 * 2.0f) + -1.0f));
                        } else {
                          _5078 = 0.0f;
                          _5079 = _4921;
                          _5080 = _4925;
                          _5081 = _4929;
                          _5082 = _5079 * 2.0f;
                          _5083 = _5080 * 2.0f;
                          _5084 = _5081 * 2.0f;
                          _5093 = 1.0f;
                          _5094 = _5078;
                          _5095 = _4964;
                          _5096 = _5079;
                          _5097 = _5080;
                          _5098 = _5081;
                          _5099 = (sqrt(((_5083 * _5083) + (_5082 * _5082)) + (_5084 * _5084)) + -1.0f);
                        }
                      }
                      if (_4883 > 0.0f) {
                        _5102 = _time.x * _4906;
                        _5106 = max(_4882, 0.0001f);
                        _5124 = (_5099 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_5102 * _4910) + _4884) + (_5106 * _5096)), (((_5102 * _4911) + _4885) + (_5106 * _5097)), (((_5102 * _4912) + _4889) + (_5106 * _5098))), 0.0f)).x) + -0.5f) * _4883));
                      } else {
                        _5124 = _5099;
                      }
                      if (_4966 && (_4898 > 0.0f)) {
                        _5129 = atan(_4929 / _4921);
                        _5132 = (_4921 < 0.0f);
                        _5133 = (_4921 == 0.0f);
                        _5134 = (_4929 >= 0.0f);
                        _5135 = (_4929 < 0.0f);
                        _5157 = (_5124 - (((_4898 * 0.5f) * _5095) * cos(((((_4960 * _4897) - _4965) + select((_5133 && _5134), 1.5707964f, select((_5133 && _5135), -1.5707964f, select((_5132 && _5135), (_5129 + -3.1415927f), select((_5132 && _5134), (_5129 + 3.1415927f), _5129))))) * max(((float)((uint)((uint)(_4893)))), 1.0f)) + _4900)));
                      } else {
                        _5157 = _5124;
                      }
                      if (_4967 && (_4917 > 0.0f)) {
                        _5165 = max(_5157, ((_5093 * _4917) - _4960));
                      } else {
                        _5165 = _5157;
                      }
                      _5167 = max(_4880, 0.0001f);
                      _5173 = saturate((((_4879 - (_5094 * _4905)) + _5165) + _5167) / (_5167 * 2.0f));  // [sem: expr_sat]
                      _5178 = 1.0f - ((_5173 * _5173) * (3.0f - (_5173 * 2.0f)));
                      if (!((_5178 >= 1.0f) || ((_4888 <= 0.0f) || (_5178 <= 0.0f)))) {
                        _5185 = _time.x * _4907;
                        _5189 = max(_4887, 0.0001f);
                        // [sem: expr_sat]
                        _5213 = saturate(_5178 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_5185 * _4910) + _4884) + (_5189 * _5096)), (((_5185 * _4911) + _4885) + (_5189 * _5097)), (((_5185 * _4912) + _4889) + (_5189 * _5098))), 0.0f)).x) * _4888) * saturate(1.0f - abs((_5178 * 2.0f) + -1.0f))));
                      } else {
                        _5213 = _5178;  // [sem: expr_sat]
                      }
                      _5218 = (((_4951 * _4878) * _5213) + _4853);
                    } else {
                      _5218 = _4853;
                    }
                  } else {
                    _5218 = _4853;
                  }
                } else {
                  _5218 = _4853;
                }
                _5219 = (uint)((uint)(_4854)) + (uint)(1);
                if ((uint)_5219 < (uint)_cloudDensityVolumeInfo.x) {
                  _4853 = _5218;
                  _4854 = _5219;
                  continue;
                }
                while(true) {
                  _5224 = saturate(_5218);  // [sem: _5218_sat]
                  break;
                }
                break;
              }
            } else {
              _5224 = 0.0f;  // [sem: _5218_sat]
            }
            _5228 = _4471 - _viewPos.y;
            _5231 = sqrt(_4703 + (_5228 * _5228));
            _5237 = max(1e-06f, (_heightFogScale * 0.0025f));
            _5238 = _5237 * _cloudScroll.x;
            _5239 = _5237 * _cloudScroll.y;
            _5240 = _5237 * _4470;
            _5241 = _5237 * _4471;
            _5242 = _5237 * _4472;
            // [sem: _3__36__0__0__g_texCloudDetail_sampleLod]
            _5263 = __3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_5240 * 6.393882f) - (_5238 * 1.871f)), (_5241 * 6.393882f), ((_5242 * 6.393882f) - (_5239 * 1.871f))), 0.0f);
            _5281 = ((((saturate(_5231 * 0.0078125f) * 2.0f) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_5240 * 0.5127f) - _5238), (_5241 * 0.5127f), ((_5242 * 0.5127f) - _5239)), 0.0f)).x))) * exp2((_heightFogFalloff * -0.14426951f) * max(0.001f, (_4684 - _heightFogBaseline)))) * (((0.5f - _5263.x) * saturate((_5231 + -300.0f) * 0.0025f)) + _5263.x)) * _heightFogDensity;
            _5282 = _4471 - _cloudAltitude;
            _5284 = (_5282 + _4710) / _cloudThickness;
            _5287 = (_sunDirection.y > 0.0f) || (_sunDirection.y > _moonDirection.y);
            _5288 = select(_5287, _sunDirection.x, _moonDirection.x);
            _5289 = select(_5287, _sunDirection.y, _moonDirection.y);
            _5290 = select(_5287, _sunDirection.z, _moonDirection.z);
            _5291 = (_5289 > 0.0f);
            _5300 = ((0.5f - (((float)((int)((int)((int)(uint)(_5291)) - (int)((int)(uint)((int)(_5289 < 0.0f)))))) * 0.5f)) * _cloudThickness) + _4711;
            if (_4471 < _4711) {
              _5303 = dot(float3(0.0f, 1.0f, 0.0f), float3(_5288, _5289, _5290));
              _5309 = select((abs(_5303) < 1e-08f), 1e+08f, ((_5300 - dot(float3(0.0f, 1.0f, 0.0f), float3(_4470, _4471, _4472))) / _5303));
              _5315 = ((_5309 * _5288) + _4470);
              _5316 = _5300;
              _5317 = ((_5309 * _5290) + _4472);
            } else {
              _5315 = _4470;
              _5316 = _4471;
              _5317 = _4472;
            }
            _5332 = _cloudScatteringCoefficient / _distanceScale;
            _5337 = abs(_5289);
            _5339 = saturate(_5337 * 4.0f);  // [sem: expr_sat]
            _5341 = (_5339 * _5339) * exp2(((_distanceScale * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3((((_5315 - _viewPos.x) * 5e-05f) + 0.5f), ((_5316 - _cloudAltitude) / _cloudThickness), (((_5317 - _viewPos.z) * 5e-05f) + 0.5f)), 0.0f)).x)) * _5332);
            _5347 = ((1.0f - _5341) * saturate((_5282 - _cloudThickness) * 0.1f)) + _5341;
            _5350 = -0.0f - _5332;
            _5351 = (log2(_5347) * 0.6931472f) / _5350;
            if ((saturate(_5224 + (_4842 * _4830)) > 0.001f) && ((_5224 > 0.001f) || ((_5284 >= 0.0f) && (_5284 <= 1.0f)))) {
              _5365 = (_4471 - _4711) / _cloudThickness;
              if (((_5365 >= 0.0f) && (_5365 <= 1.0f)) && (_5337 > 0.001f)) {
                _5382 = min(300.0f, (((_4711 - _4471) + select(_5291, _cloudThickness, 0.0f)) / _5289));
              } else {
                _5382 = 300.0f;
              }
              if ((_cloudDensityVolumeInfo.y & 1) == 0) {
                _5507 = 0.0f;
                _5508 = 3.4028235e+38f;
                _5509 = ((int)((uint)((uint)(1) << (_cloudDensityVolumeInfo.x & 31)) + (uint)(-1)));
              } else {
                if (!(_cloudDensityVolumeInfo.x == 0)) {
                  _5394 = 0;
                  _5395 = 3.4028235e+38f;
                  _5396 = 0.0f;
                  _5397 = 0;
                  while(true) {
                    _5400 = __3__37__0__0__g_cloudDensityVolumes[_5394]._relativeWorldToLocal[0].x;
                    _5401 = __3__37__0__0__g_cloudDensityVolumes[_5394]._relativeWorldToLocal[1].x;
                    _5402 = __3__37__0__0__g_cloudDensityVolumes[_5394]._relativeWorldToLocal[2].x;
                    _5404 = __3__37__0__0__g_cloudDensityVolumes[_5394]._relativeWorldToLocal[0].y;
                    _5405 = __3__37__0__0__g_cloudDensityVolumes[_5394]._relativeWorldToLocal[1].y;
                    _5406 = __3__37__0__0__g_cloudDensityVolumes[_5394]._relativeWorldToLocal[2].y;
                    _5408 = __3__37__0__0__g_cloudDensityVolumes[_5394]._relativeWorldToLocal[0].z;
                    _5409 = __3__37__0__0__g_cloudDensityVolumes[_5394]._relativeWorldToLocal[1].z;
                    _5410 = __3__37__0__0__g_cloudDensityVolumes[_5394]._relativeWorldToLocal[2].z;
                    _5412 = __3__37__0__0__g_cloudDensityVolumes[_5394]._relativeWorldToLocal[0].w;
                    _5413 = __3__37__0__0__g_cloudDensityVolumes[_5394]._relativeWorldToLocal[1].w;
                    _5414 = __3__37__0__0__g_cloudDensityVolumes[_5394]._relativeWorldToLocal[2].w;
                    _5418 = mad(_5408, _4472, mad(_5404, _4471, (_5400 * _4470))) + _5412;
                    _5422 = mad(_5409, _4472, mad(_5405, _4471, (_5401 * _4470))) + _5413;
                    _5426 = mad(_5410, _4472, mad(_5406, _4471, (_5402 * _4470))) + _5414;
                    _5429 = mad(_5408, _5290, mad(_5404, _5289, (_5400 * _5288)));
                    _5432 = mad(_5409, _5290, mad(_5405, _5289, (_5401 * _5288)));
                    _5435 = mad(_5410, _5290, mad(_5406, _5289, (_5402 * _5288)));
                    _5436 = abs(_5429);
                    if (!(_5436 < 1e-06f) || !(abs(_5418) > 0.5f)) {
                      _5442 = abs(_5432);
                      if (!(_5442 < 1e-06f) || !(abs(_5422) > 0.5f)) {
                        _5448 = abs(_5435);
                        if (!(_5448 < 1e-06f) || !(abs(_5426) > 0.5f)) {
                          _5463 = max(_5436, 1e-06f) * select((_5429 < 0.0f), -1.0f, 1.0f);
                          _5464 = max(_5442, 1e-06f) * select((_5432 < 0.0f), -1.0f, 1.0f);
                          _5465 = max(_5448, 1e-06f) * select((_5435 < 0.0f), -1.0f, 1.0f);
                          _5469 = (-0.5f - _5418) / _5463;
                          _5470 = (-0.5f - _5422) / _5464;
                          _5471 = (-0.5f - _5426) / _5465;
                          _5475 = (0.5f - _5418) / _5463;
                          _5476 = (0.5f - _5422) / _5464;
                          _5477 = (0.5f - _5426) / _5465;
                          _5488 = max(max(max(min(_5469, _5475), min(_5470, _5476)), min(_5471, _5477)), 0.0f);
                          _5489 = min(min(min(max(_5469, _5475), max(_5470, _5476)), max(_5471, _5477)), 3.4028235e+38f);
                          if (!(_5489 < _5488)) {
                            _5498 = min(_5395, _5488);
                            _5499 = max(_5396, _5489);
                            _5500 = ((int)(_5397) | (int)((int)((uint)(1) << (_5394 & 31))));
                          } else {
                            _5498 = _5395;
                            _5499 = _5396;
                            _5500 = _5397;
                          }
                        } else {
                          _5498 = _5395;
                          _5499 = _5396;
                          _5500 = _5397;
                        }
                      } else {
                        _5498 = _5395;
                        _5499 = _5396;
                        _5500 = _5397;
                      }
                    } else {
                      _5498 = _5395;
                      _5499 = _5396;
                      _5500 = _5397;
                    }
                    _5501 = (uint)((uint)(_5394)) + (uint)(1);
                    if ((uint)_5501 < (uint)_cloudDensityVolumeInfo.x) {
                      _5394 = _5501;
                      _5395 = _5498;
                      _5396 = _5499;
                      _5397 = _5500;
                      continue;
                    }
                    _5507 = _5498;
                    _5508 = _5499;
                    _5509 = _5500;
                    break;
                  }
                } else {
                  _5507 = 3.4028235e+38f;
                  _5508 = 0.0f;
                  _5509 = 0;
                }
              }
              _5510 = _5382 * 0.2f;
              _5514 = _5382 * 0.1f;
              _5522 = 0.0f;
              _5523 = _5510;
              _5524 = (_5510 * _5288);
              _5525 = (_5510 * _5289);
              _5526 = (_5510 * _5290);
              _5527 = _5514;
              _5528 = ((_5514 * _5288) + _4470);
              _5529 = ((_5514 * _5289) + _4471);
              _5530 = ((_5514 * _5290) + _4472);
              _5531 = 0;
              while(true) {
                _5535 = select(((_5527 >= _5507) && (_5527 <= _5508)), _5509, 0);
                _5541 = _5528 - _viewPos.x;
                _5542 = _5530 - _viewPos.z;
                _5546 = sqrt((_5541 * _5541) + (_5542 * _5542));
                _5553 = _cloudAltitude - (max(((_5546 * _5546) + -400000.0f), 0.0f) * 1e-06f);
                _5558 = _cloudDetailScale * 0.004f;
                _5561 = _cloudBaseScale * 0.0004f;
                _5566 = _earthRadius + _5529;
                _5575 = ((sqrt(((_5530 * _5530) + (_5528 * _5528)) + (_5566 * _5566)) - _5553) - _earthRadius) / _cloudThickness;
                if (!((_5575 < 0.0f) || (_5575 > 1.0f))) {
                  _5618 = (((_cloudScrollMultiplier * 0.001f) * _cloudFlow) * _time.x) + _cloudSeed;
                  _5619 = _5529 - _5553;
                  _5635 = _5558 / _5561;
                  _5636 = _5635 * _5561;
                  _5638 = _5635 * _5618;
                  _5650 = saturate(max((_5546 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                  _5654 = (4.0f - (_5650 * 3.0f)) * (_cloudDetailScale * 0.001884f);
                  _5658 = _5636 * 4.355f;
                  _5677 = 1.0f - sqrt(saturate((1.0f - _5575) * 1.4285715f));
                  // [sem: expr_sat]
                  _5693 = saturate(saturate((((saturate((_cloudBaseDensity * 0.5f) + 0.175f) * 3.0f) + -1.5f) + (((float4)(__3__36__0__0__g_climateTex2.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((((_5528 / _climateTextureOnePixelMeter.x) + ((float)((int)((int)(_climateTextureSize.x) >> 1)))) / ((float)((int)(_climateTextureSize.x)))), (1.0f - (((_5530 / _climateTextureOnePixelMeter.y) + ((float)((int)((int)(_climateTextureSize.y) >> 1)))) / ((float)((int)(_climateTextureSize.y)))))), 0.0f))).x)) + ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_5561 * (_5528 - _cloudScroll.x)), ((_5561 * _5619) - _5618), (_5561 * (_5530 - _cloudScroll.y))), 0.0f)).x) + -0.5f) * ((_cloudBaseContrast * 10.0f) + 1.0f))) - max((_5677 * 0.5f), ((_5677 * _5677) * _5677))) * saturate(_5575 * 10.0f);
                  _5696 = ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_5654 * _5528) - (_5658 * _cloudScroll.x)), ((_5654 * _5619) - (_5638 * 4.355f)), ((_5654 * _5530) - (_5658 * _cloudScroll.y))), 0.0f)).x) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_5558 * _5528) - (_5636 * _cloudScroll.x)), ((_5558 * _5619) - _5638), ((_5558 * _5530) - (_5636 * _cloudScroll.y))), 0.0f)).x))) * ((saturate(_5575 * 4.0f) * 0.8f) + 0.2f)) * _cloudDetailRatio;
                  _5697 = _5696 * ((_5650 * 0.4f) + 0.1f);
                  _5709 = (saturate((_5693 - _5696) / (1.0f - _5696)) * _cloudAlpha);
                  _5710 = (saturate((_5693 - _5697) / (1.0f - _5697)) * _cloudAlpha);
                } else {
                  _5709 = 0.0f;
                  _5710 = 0.0f;
                }
                if (!((_5535 == 0) || (_cloudDensityVolumeInfo.x == 0))) {
                  _5720 = 0.0f;
                  _5721 = 0;
                  while(true) {
                    _6086 = _5720;
                    if (!((((int)((uint)(1) << (_5721 & 31))) & _5535) == 0)) {
                      _5729 = __3__37__0__0__g_cloudDensityVolumes[_5721]._relativeWorldToLocal[0].x;
                      _5730 = __3__37__0__0__g_cloudDensityVolumes[_5721]._relativeWorldToLocal[1].x;
                      _5731 = __3__37__0__0__g_cloudDensityVolumes[_5721]._relativeWorldToLocal[2].x;
                      _5733 = __3__37__0__0__g_cloudDensityVolumes[_5721]._relativeWorldToLocal[0].y;
                      _5734 = __3__37__0__0__g_cloudDensityVolumes[_5721]._relativeWorldToLocal[1].y;
                      _5735 = __3__37__0__0__g_cloudDensityVolumes[_5721]._relativeWorldToLocal[2].y;
                      _5737 = __3__37__0__0__g_cloudDensityVolumes[_5721]._relativeWorldToLocal[0].z;
                      _5738 = __3__37__0__0__g_cloudDensityVolumes[_5721]._relativeWorldToLocal[1].z;
                      _5739 = __3__37__0__0__g_cloudDensityVolumes[_5721]._relativeWorldToLocal[2].z;
                      _5741 = __3__37__0__0__g_cloudDensityVolumes[_5721]._relativeWorldToLocal[0].w;
                      _5742 = __3__37__0__0__g_cloudDensityVolumes[_5721]._relativeWorldToLocal[1].w;
                      _5743 = __3__37__0__0__g_cloudDensityVolumes[_5721]._relativeWorldToLocal[2].w;
                      _5745 = __3__37__0__0__g_cloudDensityVolumes[_5721]._shapeParameter.x;
                      _5746 = __3__37__0__0__g_cloudDensityVolumes[_5721]._shapeParameter.z;
                      _5747 = __3__37__0__0__g_cloudDensityVolumes[_5721]._shapeParameter.w;
                      _5749 = __3__37__0__0__g_cloudDensityVolumes[_5721]._macroNoiseParameter.x;
                      _5750 = __3__37__0__0__g_cloudDensityVolumes[_5721]._macroNoiseParameter.y;
                      _5751 = __3__37__0__0__g_cloudDensityVolumes[_5721]._macroNoiseParameter.z;
                      _5752 = __3__37__0__0__g_cloudDensityVolumes[_5721]._macroNoiseParameter.w;
                      _5754 = __3__37__0__0__g_cloudDensityVolumes[_5721]._detailNoiseParameter.x;
                      _5755 = __3__37__0__0__g_cloudDensityVolumes[_5721]._detailNoiseParameter.y;
                      _5756 = __3__37__0__0__g_cloudDensityVolumes[_5721]._detailNoiseParameter.z;
                      _5757 = __3__37__0__0__g_cloudDensityVolumes[_5721]._detailNoiseParameter.w;
                      _5759 = __3__37__0__0__g_cloudDensityVolumes[_5721]._modeParameter.x;
                      _5760 = __3__37__0__0__g_cloudDensityVolumes[_5721]._modeParameter.y;
                      _5762 = __3__37__0__0__g_cloudDensityVolumes[_5721]._vortexParameter.x;
                      _5763 = __3__37__0__0__g_cloudDensityVolumes[_5721]._vortexParameter.y;
                      _5764 = __3__37__0__0__g_cloudDensityVolumes[_5721]._vortexParameter.z;
                      _5765 = __3__37__0__0__g_cloudDensityVolumes[_5721]._vortexParameter.w;
                      _5767 = __3__37__0__0__g_cloudDensityVolumes[_5721]._spiralParameter.x;
                      _5768 = __3__37__0__0__g_cloudDensityVolumes[_5721]._spiralParameter.y;
                      _5769 = __3__37__0__0__g_cloudDensityVolumes[_5721]._spiralParameter.z;
                      _5770 = __3__37__0__0__g_cloudDensityVolumes[_5721]._spiralParameter.w;
                      _5772 = __3__37__0__0__g_cloudDensityVolumes[_5721]._animationParameter.x;
                      _5773 = __3__37__0__0__g_cloudDensityVolumes[_5721]._animationParameter.y;
                      _5774 = __3__37__0__0__g_cloudDensityVolumes[_5721]._animationParameter.z;
                      _5775 = __3__37__0__0__g_cloudDensityVolumes[_5721]._animationParameter.w;
                      _5777 = __3__37__0__0__g_cloudDensityVolumes[_5721]._flowParameter.x;
                      _5778 = __3__37__0__0__g_cloudDensityVolumes[_5721]._flowParameter.y;
                      _5779 = __3__37__0__0__g_cloudDensityVolumes[_5721]._flowParameter.z;
                      _5781 = __3__37__0__0__g_cloudDensityVolumes[_5721]._tornadoParameter.x;
                      _5782 = __3__37__0__0__g_cloudDensityVolumes[_5721]._tornadoParameter.y;
                      _5783 = __3__37__0__0__g_cloudDensityVolumes[_5721]._tornadoParameter.z;
                      _5784 = __3__37__0__0__g_cloudDensityVolumes[_5721]._tornadoParameter.w;
                      _5788 = mad(_5737, _5530, mad(_5733, _5529, (_5729 * _5528))) + _5741;
                      _5792 = mad(_5738, _5530, mad(_5734, _5529, (_5730 * _5528))) + _5742;
                      _5796 = mad(_5739, _5530, mad(_5735, _5529, (_5731 * _5528))) + _5743;
                      _5798 = abs(_5792);
                      _5804 = max((abs(_5788) + -0.5f), max((_5798 + -0.5f), (abs(_5796) + -0.5f)));
                      if (!(_5804 >= 0.0f)) {
                        _5807 = __3__37__0__0__g_cloudDensityVolumes[_5721]._shapeParameter.y;
                        _5810 = max((saturate(_5807) * 0.5f), 0.0001f);
                        _5813 = saturate((_5810 + _5804) / _5810);  // [sem: expr_sat]
                        _5818 = 1.0f - ((_5813 * _5813) * (3.0f - (_5813 * 2.0f)));
                        if (!(_5818 <= 0.0f)) {
                          _5827 = sqrt((_5796 * _5796) + (_5788 * _5788)) * 2.0f;
                          _5831 = saturate(1.0f - (_5827 / max(_5763, 0.0001f)));  // [sem: expr_sat]
                          _5832 = _time.x * _5775;
                          _5833 = (_5759 == 1);
                          _5834 = (_5759 == 2);
                          if (_5833) {
                            _5911 = exp2(log2(_5831) * max(_5770, 0.0001f));
                            _5913 = max(_5769, 0.0001f);
                            _5917 = _5792 / (((max(_5768, 0.0001f) - _5913) * _5911) + _5913);
                            _5924 = (((_5831 * _5831) * _5762) * ((_5827 * _5764) + _5792)) - (_5831 * _5832);
                            _5925 = sin(_5924);
                            _5926 = cos(_5924);
                            _5929 = (_5926 * _5788) - (_5925 * _5796);
                            _5932 = (_5926 * _5796) + (_5925 * _5788);
                            if (_5834) {
                              _5934 = 0.0f;
                              _5935 = 1.0f;
                              _5936 = _5911;
                              _5937 = _5831;
                              _5938 = _5929;
                              _5939 = _5917;
                              _5940 = _5932;
                              _5960 = _5935;
                              _5961 = _5936;
                              _5962 = _5937;
                              _5963 = _5938;
                              _5964 = _5939;
                              _5965 = _5940;
                              _5966 = max(_5934, ((_5798 * 2.0f) + -1.0f));
                            } else {
                              _5945 = _5911;
                              _5946 = _5929;
                              _5947 = _5917;
                              _5948 = _5932;
                              _5949 = _5946 * 2.0f;
                              _5950 = _5947 * 2.0f;
                              _5951 = _5948 * 2.0f;
                              _5960 = 1.0f;
                              _5961 = _5945;
                              _5962 = _5831;
                              _5963 = _5946;
                              _5964 = _5947;
                              _5965 = _5948;
                              _5966 = (sqrt(((_5950 * _5950) + (_5949 * _5949)) + (_5951 * _5951)) + -1.0f);
                            }
                          } else {
                            if (_5834) {
                              _5838 = saturate(_5792 + 0.5f);  // [sem: expr_sat]
                              _5844 = max(_5781, 0.0001f);
                              _5847 = ((max(_5782, 0.0001f) - _5844) * exp2(log2(_5838) * max(_5783, 0.0001f))) + _5844;
                              _5849 = atan(_5796 / _5788);
                              _5852 = (_5788 < 0.0f);
                              _5853 = (_5788 == 0.0f);
                              _5854 = (_5796 >= 0.0f);
                              _5855 = (_5796 < 0.0f);
                              _5865 = max(((float)((uint)((uint)(_5760)))), 1.0f);
                              _5866 = _5838 * _5764;
                              _5877 = _5847 * _5757;
                              _5879 = max((_5847 - _5877), 0.0f);
                              _5880 = _5827 - _5879;
                              _5881 = _5879 * (acos(min(max(cos(((((_5866 * -6.2831855f) - _5832) + select((_5853 && _5854), 1.5707964f, select((_5853 && _5855), -1.5707964f, select((_5852 && _5855), (_5849 + -3.1415927f), select((_5852 && _5854), (_5849 + 3.1415927f), _5849))))) * _5865) + _5767), -1.0f), 1.0f)) / _5865);
                              _5886 = _5827 - _5847;
                              _5895 = saturate(1.0f - (_5827 / _5847));  // [sem: expr_sat]
                              _5898 = ((_5895 + _5866) * _5762) - _5832;
                              _5899 = sin(_5898);
                              _5900 = cos(_5898);
                              _5934 = ((saturate(_5765) * (((-0.0f - _5886) - _5877) + sqrt((_5880 * _5880) + (_5881 * _5881)))) + _5886);
                              _5935 = _5847;
                              _5936 = 0.0f;
                              _5937 = _5895;
                              _5938 = ((_5900 * _5788) - (_5899 * _5796));
                              _5939 = _5792;
                              _5940 = ((_5900 * _5796) + (_5899 * _5788));
                              _5960 = _5935;
                              _5961 = _5936;
                              _5962 = _5937;
                              _5963 = _5938;
                              _5964 = _5939;
                              _5965 = _5940;
                              _5966 = max(_5934, ((_5798 * 2.0f) + -1.0f));
                            } else {
                              _5945 = 0.0f;
                              _5946 = _5788;
                              _5947 = _5792;
                              _5948 = _5796;
                              _5949 = _5946 * 2.0f;
                              _5950 = _5947 * 2.0f;
                              _5951 = _5948 * 2.0f;
                              _5960 = 1.0f;
                              _5961 = _5945;
                              _5962 = _5831;
                              _5963 = _5946;
                              _5964 = _5947;
                              _5965 = _5948;
                              _5966 = (sqrt(((_5950 * _5950) + (_5949 * _5949)) + (_5951 * _5951)) + -1.0f);
                            }
                          }
                          if (_5750 > 0.0f) {
                            _5969 = _time.x * _5773;
                            _5973 = max(_5749, 0.0001f);
                            _5991 = (_5966 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_5969 * _5777) + _5751) + (_5973 * _5963)), (((_5969 * _5778) + _5752) + (_5973 * _5964)), (((_5969 * _5779) + _5756) + (_5973 * _5965))), 0.0f)).x) + -0.5f) * _5750));
                          } else {
                            _5991 = _5966;
                          }
                          if (_5833 && (_5765 > 0.0f)) {
                            _5996 = atan(_5796 / _5788);
                            _5999 = (_5788 < 0.0f);
                            _6000 = (_5788 == 0.0f);
                            _6001 = (_5796 >= 0.0f);
                            _6002 = (_5796 < 0.0f);
                            _6024 = (_5991 - (((_5765 * 0.5f) * _5962) * cos(((((_5827 * _5764) - _5832) + select((_6000 && _6001), 1.5707964f, select((_6000 && _6002), -1.5707964f, select((_5999 && _6002), (_5996 + -3.1415927f), select((_5999 && _6001), (_5996 + 3.1415927f), _5996))))) * max(((float)((uint)((uint)(_5760)))), 1.0f)) + _5767)));
                          } else {
                            _6024 = _5991;
                          }
                          if (_5834 && (_5784 > 0.0f)) {
                            _6032 = max(_6024, ((_5960 * _5784) - _5827));
                          } else {
                            _6032 = _6024;
                          }
                          _6034 = max(_5747, 0.0001f);
                          _6040 = saturate((((_5746 - (_5961 * _5772)) + _6032) + _6034) / (_6034 * 2.0f));  // [sem: expr_sat]
                          _6045 = 1.0f - ((_6040 * _6040) * (3.0f - (_6040 * 2.0f)));
                          if (!((_6045 >= 1.0f) || ((((_cloudDensityVolumeInfo.y & 2) != 0) || (_5755 <= 0.0f)) || (_6045 <= 0.0f)))) {
                            _6053 = _time.x * _5774;
                            _6057 = max(_5754, 0.0001f);
                            // [sem: expr_sat]
                            _6081 = saturate(_6045 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_6053 * _5777) + _5751) + (_6057 * _5963)), (((_6053 * _5778) + _5752) + (_6057 * _5964)), (((_6053 * _5779) + _5756) + (_6057 * _5965))), 0.0f)).x) * _5755) * saturate(1.0f - abs((_6045 * 2.0f) + -1.0f))));
                          } else {
                            _6081 = _6045;  // [sem: expr_sat]
                          }
                          _6086 = (((_5818 * _5745) * _6081) + _5720);
                        } else {
                          _6086 = _5720;
                        }
                      } else {
                        _6086 = _5720;
                      }
                    } else {
                      _6086 = _5720;
                    }
                    _6087 = (uint)((uint)(_5721)) + (uint)(1);
                    if ((uint)_6087 < (uint)_cloudDensityVolumeInfo.x) {
                      _5720 = _6086;
                      _5721 = _6087;
                      continue;
                    }
                    while(true) {
                      _6092 = saturate(_6086);  // [sem: _6086_sat]
                      break;
                    }
                    break;
                  }
                } else {
                  _6092 = 0.0f;  // [sem: _6086_sat]
                }
                _6094 = saturate(_6092 + _5710);  // [sem: expr_sat]
                _6110 = (((exp2((((_5522 * -0.0072134747f) * _5523) * _distanceScale) * (_cloudScatteringCoefficient / _distanceScale)) * (saturate(_6092 + _5709) - _6094)) + _6094) * _5523) + _5522;
                _6111 = _5527 + _5523;
                _6112 = _5528 + _5524;
                _6113 = _5529 + _5525;
                _6114 = _5530 + _5526;
                _6115 = _5523 * 1.3f;
                _6116 = _5524 * 1.3f;
                _6117 = _5525 * 1.3f;
                _6118 = _5526 * 1.3f;
                _6119 = (int)(_5531) + (int)(1);
                if (!(_6119 == 6)) {
                  _5522 = _6110;
                  _5523 = _6115;
                  _5524 = _6116;
                  _5525 = _6117;
                  _5526 = _6118;
                  _5527 = _6111;
                  _5528 = _6112;
                  _5529 = _6113;
                  _5530 = _6114;
                  _5531 = _6119;
                  continue;
                }
                _6127 = ((_cloudDensityVolumeInfo.y & 2) != 0);
                // [sem: _3__36__0__0__g_climateTex2_sampleLod]
                _6147 = __3__36__0__0__g_climateTex2.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((((_4470 / _climateTextureOnePixelMeter.x) + ((float)((int)((int)(_climateTextureSize.x) >> 1)))) / ((float)((int)(_climateTextureSize.x)))), (1.0f - (((_4472 / _climateTextureOnePixelMeter.y) + ((float)((int)((int)(_climateTextureSize.y) >> 1)))) / ((float)((int)(_climateTextureSize.y)))))), 0.0f);
                _6149 = _4470 + 50.0f;
                _6150 = _4471 + 200.0f;
                _6151 = _6149 - _viewPos.x;
                _6152 = _4472 - _viewPos.z;
                _6156 = sqrt((_6151 * _6151) + (_6152 * _6152));
                _6161 = _cloudAltitude - (max(((_6156 * _6156) + -400000.0f), 0.0f) * 1e-06f);
                _6162 = _earthRadius + _6150;
                _6164 = _6162 * _6162;
                _6170 = ((sqrt(((_6149 * _6149) + _4558) + _6164) - _earthRadius) - _6161) / _cloudThickness;
                if (!((_6170 < 0.0f) || (_6170 > 1.0f))) {
                  _6192 = (((_cloudScrollMultiplier * 0.001f) * _cloudFlow) * _time.x) + _cloudSeed;
                  _6193 = _6150 - _6161;
                  _6209 = _5558 / _5561;
                  _6210 = _6209 * _5561;
                  _6212 = _6209 * _6192;
                  _6224 = saturate(max((_6156 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                  _6228 = (4.0f - (_6224 * 3.0f)) * (_cloudDetailScale * 0.001884f);
                  _6232 = _6210 * 4.355f;
                  _6249 = 1.0f - sqrt(saturate((1.0f - _6170) * 1.4285715f));
                  _6271 = ((((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_5558 * _6149) - (_6210 * _cloudScroll.x)), ((_6193 * _5558) - _6212), ((_5558 * _4472) - (_6210 * _cloudScroll.y))), 0.0f)).x)) * _cloudDetailRatio) * ((_6224 * 0.4f) + 0.1f)) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_6228 * _6149) - (_6232 * _cloudScroll.x)), ((_6228 * _6193) - (_6212 * 4.355f)), ((_6228 * _4472) - (_6232 * _cloudScroll.y))), 0.0f)).x)) * ((saturate(_6170 * 4.0f) * 0.8f) + 0.2f);
                  _6278 = (saturate(((saturate(saturate(((_6147.x + -1.5f) + (saturate((_cloudBaseDensity * 0.5f) + 0.175f) * 3.0f)) + ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_5561 * (_6149 - _cloudScroll.x)), ((_6193 * _5561) - _6192), (_5561 * (_4472 - _cloudScroll.y))), 0.0f)).x) + -0.5f) * ((_cloudBaseContrast * 10.0f) + 1.0f))) - max((_6249 * 0.5f), ((_6249 * _6249) * _6249))) * saturate(_6170 * 10.0f)) - _6271) / (1.0f - _6271)) * _cloudAlpha);
                } else {
                  _6278 = 0.0f;
                }
                _6280 = (_cloudFadeRange > 1e-05f);
                if (_6280) {
                  _6290 = saturate(((_6156 * (1.0f - _cloudNear)) / max(1e-05f, _cloudFadeRange)) + _cloudNear);  // [sem: expr_sat]
                } else {
                  _6290 = 1.0f;  // [sem: expr_sat]
                }
                if (!(_cloudDensityVolumeInfo.x == 0)) {
                  _6298 = 0.0f;
                  _6299 = 0;
                  while(true) {
                    _6662 = _6298;
                    if (!((uint)(_6299 & 16) > (uint)15)) {
                      _6305 = __3__37__0__0__g_cloudDensityVolumes[_6299]._relativeWorldToLocal[0].x;
                      _6306 = __3__37__0__0__g_cloudDensityVolumes[_6299]._relativeWorldToLocal[1].x;
                      _6307 = __3__37__0__0__g_cloudDensityVolumes[_6299]._relativeWorldToLocal[2].x;
                      _6309 = __3__37__0__0__g_cloudDensityVolumes[_6299]._relativeWorldToLocal[0].y;
                      _6310 = __3__37__0__0__g_cloudDensityVolumes[_6299]._relativeWorldToLocal[1].y;
                      _6311 = __3__37__0__0__g_cloudDensityVolumes[_6299]._relativeWorldToLocal[2].y;
                      _6313 = __3__37__0__0__g_cloudDensityVolumes[_6299]._relativeWorldToLocal[0].z;
                      _6314 = __3__37__0__0__g_cloudDensityVolumes[_6299]._relativeWorldToLocal[1].z;
                      _6315 = __3__37__0__0__g_cloudDensityVolumes[_6299]._relativeWorldToLocal[2].z;
                      _6317 = __3__37__0__0__g_cloudDensityVolumes[_6299]._relativeWorldToLocal[0].w;
                      _6318 = __3__37__0__0__g_cloudDensityVolumes[_6299]._relativeWorldToLocal[1].w;
                      _6319 = __3__37__0__0__g_cloudDensityVolumes[_6299]._relativeWorldToLocal[2].w;
                      _6321 = __3__37__0__0__g_cloudDensityVolumes[_6299]._shapeParameter.x;
                      _6322 = __3__37__0__0__g_cloudDensityVolumes[_6299]._shapeParameter.z;
                      _6323 = __3__37__0__0__g_cloudDensityVolumes[_6299]._shapeParameter.w;
                      _6325 = __3__37__0__0__g_cloudDensityVolumes[_6299]._macroNoiseParameter.x;
                      _6326 = __3__37__0__0__g_cloudDensityVolumes[_6299]._macroNoiseParameter.y;
                      _6327 = __3__37__0__0__g_cloudDensityVolumes[_6299]._macroNoiseParameter.z;
                      _6328 = __3__37__0__0__g_cloudDensityVolumes[_6299]._macroNoiseParameter.w;
                      _6330 = __3__37__0__0__g_cloudDensityVolumes[_6299]._detailNoiseParameter.x;
                      _6331 = __3__37__0__0__g_cloudDensityVolumes[_6299]._detailNoiseParameter.y;
                      _6332 = __3__37__0__0__g_cloudDensityVolumes[_6299]._detailNoiseParameter.z;
                      _6333 = __3__37__0__0__g_cloudDensityVolumes[_6299]._detailNoiseParameter.w;
                      _6335 = __3__37__0__0__g_cloudDensityVolumes[_6299]._modeParameter.x;
                      _6336 = __3__37__0__0__g_cloudDensityVolumes[_6299]._modeParameter.y;
                      _6338 = __3__37__0__0__g_cloudDensityVolumes[_6299]._vortexParameter.x;
                      _6339 = __3__37__0__0__g_cloudDensityVolumes[_6299]._vortexParameter.y;
                      _6340 = __3__37__0__0__g_cloudDensityVolumes[_6299]._vortexParameter.z;
                      _6341 = __3__37__0__0__g_cloudDensityVolumes[_6299]._vortexParameter.w;
                      _6343 = __3__37__0__0__g_cloudDensityVolumes[_6299]._spiralParameter.x;
                      _6344 = __3__37__0__0__g_cloudDensityVolumes[_6299]._spiralParameter.y;
                      _6345 = __3__37__0__0__g_cloudDensityVolumes[_6299]._spiralParameter.z;
                      _6346 = __3__37__0__0__g_cloudDensityVolumes[_6299]._spiralParameter.w;
                      _6348 = __3__37__0__0__g_cloudDensityVolumes[_6299]._animationParameter.x;
                      _6349 = __3__37__0__0__g_cloudDensityVolumes[_6299]._animationParameter.y;
                      _6350 = __3__37__0__0__g_cloudDensityVolumes[_6299]._animationParameter.z;
                      _6351 = __3__37__0__0__g_cloudDensityVolumes[_6299]._animationParameter.w;
                      _6353 = __3__37__0__0__g_cloudDensityVolumes[_6299]._flowParameter.x;
                      _6354 = __3__37__0__0__g_cloudDensityVolumes[_6299]._flowParameter.y;
                      _6355 = __3__37__0__0__g_cloudDensityVolumes[_6299]._flowParameter.z;
                      _6357 = __3__37__0__0__g_cloudDensityVolumes[_6299]._tornadoParameter.x;
                      _6358 = __3__37__0__0__g_cloudDensityVolumes[_6299]._tornadoParameter.y;
                      _6359 = __3__37__0__0__g_cloudDensityVolumes[_6299]._tornadoParameter.z;
                      _6360 = __3__37__0__0__g_cloudDensityVolumes[_6299]._tornadoParameter.w;
                      _6364 = mad(_6313, _4472, mad(_6309, _6150, (_6305 * _6149))) + _6317;
                      _6368 = mad(_6314, _4472, mad(_6310, _6150, (_6306 * _6149))) + _6318;
                      _6372 = mad(_6315, _4472, mad(_6311, _6150, (_6307 * _6149))) + _6319;
                      _6374 = abs(_6368);
                      _6380 = max((abs(_6364) + -0.5f), max((_6374 + -0.5f), (abs(_6372) + -0.5f)));
                      if (!(_6380 >= 0.0f)) {
                        _6383 = __3__37__0__0__g_cloudDensityVolumes[_6299]._shapeParameter.y;
                        _6386 = max((saturate(_6383) * 0.5f), 0.0001f);
                        _6389 = saturate((_6386 + _6380) / _6386);  // [sem: expr_sat]
                        _6394 = 1.0f - ((_6389 * _6389) * (3.0f - (_6389 * 2.0f)));
                        if (!(_6394 <= 0.0f)) {
                          _6403 = sqrt((_6372 * _6372) + (_6364 * _6364)) * 2.0f;
                          _6407 = saturate(1.0f - (_6403 / max(_6339, 0.0001f)));  // [sem: expr_sat]
                          _6408 = _time.x * _6351;
                          _6409 = (_6335 == 1);
                          _6410 = (_6335 == 2);
                          if (_6409) {
                            _6487 = exp2(log2(_6407) * max(_6346, 0.0001f));
                            _6489 = max(_6345, 0.0001f);
                            _6493 = _6368 / (((max(_6344, 0.0001f) - _6489) * _6487) + _6489);
                            _6500 = (((_6407 * _6407) * _6338) * ((_6403 * _6340) + _6368)) - (_6407 * _6408);
                            _6501 = sin(_6500);
                            _6502 = cos(_6500);
                            _6505 = (_6502 * _6364) - (_6501 * _6372);
                            _6508 = (_6502 * _6372) + (_6501 * _6364);
                            if (_6410) {
                              _6510 = 0.0f;
                              _6511 = 1.0f;
                              _6512 = _6487;
                              _6513 = _6407;
                              _6514 = _6505;
                              _6515 = _6493;
                              _6516 = _6508;
                              _6536 = _6511;
                              _6537 = _6512;
                              _6538 = _6513;
                              _6539 = _6514;
                              _6540 = _6515;
                              _6541 = _6516;
                              _6542 = max(_6510, ((_6374 * 2.0f) + -1.0f));
                            } else {
                              _6521 = _6487;
                              _6522 = _6505;
                              _6523 = _6493;
                              _6524 = _6508;
                              _6525 = _6522 * 2.0f;
                              _6526 = _6523 * 2.0f;
                              _6527 = _6524 * 2.0f;
                              _6536 = 1.0f;
                              _6537 = _6521;
                              _6538 = _6407;
                              _6539 = _6522;
                              _6540 = _6523;
                              _6541 = _6524;
                              _6542 = (sqrt(((_6526 * _6526) + (_6525 * _6525)) + (_6527 * _6527)) + -1.0f);
                            }
                          } else {
                            if (_6410) {
                              _6414 = saturate(_6368 + 0.5f);  // [sem: expr_sat]
                              _6420 = max(_6357, 0.0001f);
                              _6423 = ((max(_6358, 0.0001f) - _6420) * exp2(log2(_6414) * max(_6359, 0.0001f))) + _6420;
                              _6425 = atan(_6372 / _6364);
                              _6428 = (_6364 < 0.0f);
                              _6429 = (_6364 == 0.0f);
                              _6430 = (_6372 >= 0.0f);
                              _6431 = (_6372 < 0.0f);
                              _6441 = max(((float)((uint)((uint)(_6336)))), 1.0f);
                              _6442 = _6414 * _6340;
                              _6453 = _6423 * _6333;
                              _6455 = max((_6423 - _6453), 0.0f);
                              _6456 = _6403 - _6455;
                              _6457 = _6455 * (acos(min(max(cos(((((_6442 * -6.2831855f) - _6408) + select((_6429 && _6430), 1.5707964f, select((_6429 && _6431), -1.5707964f, select((_6428 && _6431), (_6425 + -3.1415927f), select((_6428 && _6430), (_6425 + 3.1415927f), _6425))))) * _6441) + _6343), -1.0f), 1.0f)) / _6441);
                              _6462 = _6403 - _6423;
                              _6471 = saturate(1.0f - (_6403 / _6423));  // [sem: expr_sat]
                              _6474 = ((_6471 + _6442) * _6338) - _6408;
                              _6475 = sin(_6474);
                              _6476 = cos(_6474);
                              _6510 = ((saturate(_6341) * (((-0.0f - _6462) - _6453) + sqrt((_6456 * _6456) + (_6457 * _6457)))) + _6462);
                              _6511 = _6423;
                              _6512 = 0.0f;
                              _6513 = _6471;
                              _6514 = ((_6476 * _6364) - (_6475 * _6372));
                              _6515 = _6368;
                              _6516 = ((_6476 * _6372) + (_6475 * _6364));
                              _6536 = _6511;
                              _6537 = _6512;
                              _6538 = _6513;
                              _6539 = _6514;
                              _6540 = _6515;
                              _6541 = _6516;
                              _6542 = max(_6510, ((_6374 * 2.0f) + -1.0f));
                            } else {
                              _6521 = 0.0f;
                              _6522 = _6364;
                              _6523 = _6368;
                              _6524 = _6372;
                              _6525 = _6522 * 2.0f;
                              _6526 = _6523 * 2.0f;
                              _6527 = _6524 * 2.0f;
                              _6536 = 1.0f;
                              _6537 = _6521;
                              _6538 = _6407;
                              _6539 = _6522;
                              _6540 = _6523;
                              _6541 = _6524;
                              _6542 = (sqrt(((_6526 * _6526) + (_6525 * _6525)) + (_6527 * _6527)) + -1.0f);
                            }
                          }
                          if (_6326 > 0.0f) {
                            _6545 = _time.x * _6349;
                            _6549 = max(_6325, 0.0001f);
                            _6567 = (_6542 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_6545 * _6353) + _6327) + (_6549 * _6539)), (((_6545 * _6354) + _6328) + (_6549 * _6540)), (((_6545 * _6355) + _6332) + (_6549 * _6541))), 0.0f)).x) + -0.5f) * _6326));
                          } else {
                            _6567 = _6542;
                          }
                          if (_6409 && (_6341 > 0.0f)) {
                            _6572 = atan(_6372 / _6364);
                            _6575 = (_6364 < 0.0f);
                            _6576 = (_6364 == 0.0f);
                            _6577 = (_6372 >= 0.0f);
                            _6578 = (_6372 < 0.0f);
                            _6600 = (_6567 - (((_6341 * 0.5f) * _6538) * cos(((((_6403 * _6340) - _6408) + select((_6576 && _6577), 1.5707964f, select((_6576 && _6578), -1.5707964f, select((_6575 && _6578), (_6572 + -3.1415927f), select((_6575 && _6577), (_6572 + 3.1415927f), _6572))))) * max(((float)((uint)((uint)(_6336)))), 1.0f)) + _6343)));
                          } else {
                            _6600 = _6567;
                          }
                          if (_6410 && (_6360 > 0.0f)) {
                            _6608 = max(_6600, ((_6536 * _6360) - _6403));
                          } else {
                            _6608 = _6600;
                          }
                          _6610 = max(_6323, 0.0001f);
                          _6616 = saturate((((_6322 - (_6537 * _6348)) + _6608) + _6610) / (_6610 * 2.0f));  // [sem: expr_sat]
                          _6621 = 1.0f - ((_6616 * _6616) * (3.0f - (_6616 * 2.0f)));
                          if (!((_6621 >= 1.0f) || ((_6127 || (_6331 <= 0.0f)) || (_6621 <= 0.0f)))) {
                            _6629 = _time.x * _6350;
                            _6633 = max(_6330, 0.0001f);
                            // [sem: expr_sat]
                            _6657 = saturate(_6621 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_6629 * _6353) + _6327) + (_6633 * _6539)), (((_6629 * _6354) + _6328) + (_6633 * _6540)), (((_6629 * _6355) + _6332) + (_6633 * _6541))), 0.0f)).x) * _6331) * saturate(1.0f - abs((_6621 * 2.0f) + -1.0f))));
                          } else {
                            _6657 = _6621;  // [sem: expr_sat]
                          }
                          _6662 = (((_6394 * _6321) * _6657) + _6298);
                        } else {
                          _6662 = _6298;
                        }
                      } else {
                        _6662 = _6298;
                      }
                    } else {
                      _6662 = _6298;
                    }
                    _6663 = (uint)((uint)(_6299)) + (uint)(1);
                    if ((uint)_6663 < (uint)_cloudDensityVolumeInfo.x) {
                      _6298 = _6662;
                      _6299 = _6663;
                      continue;
                    }
                    while(true) {
                      _6668 = saturate(_6662);  // [sem: _6662_sat]
                      break;
                    }
                    break;
                  }
                } else {
                  _6668 = 0.0f;  // [sem: _6662_sat]
                }
                _6671 = _4472 + -50.0f;
                _6672 = _4470 - _viewPos.x;
                _6673 = _6671 - _viewPos.z;
                _6677 = sqrt((_6672 * _6672) + (_6673 * _6673));
                _6682 = _cloudAltitude - (max(((_6677 * _6677) + -400000.0f), 0.0f) * 1e-06f);
                _6689 = ((sqrt(((_6671 * _6671) + _4556) + _6164) - _earthRadius) - _6682) / _cloudThickness;
                if (!((_6689 < 0.0f) || (_6689 > 1.0f))) {
                  _6711 = (((_cloudScrollMultiplier * 0.001f) * _cloudFlow) * _time.x) + _cloudSeed;
                  _6712 = _6150 - _6682;
                  _6728 = _5558 / _5561;
                  _6729 = _6728 * _5561;
                  _6731 = _6728 * _6711;
                  _6743 = saturate(max((_6677 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                  _6747 = (4.0f - (_6743 * 3.0f)) * (_cloudDetailScale * 0.001884f);
                  _6751 = _6729 * 4.355f;
                  _6768 = 1.0f - sqrt(saturate((1.0f - _6689) * 1.4285715f));
                  _6790 = ((((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_5558 * _4470) - (_6729 * _cloudScroll.x)), ((_6712 * _5558) - _6731), ((_5558 * _6671) - (_6729 * _cloudScroll.y))), 0.0f)).x)) * _cloudDetailRatio) * ((_6743 * 0.4f) + 0.1f)) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_6747 * _4470) - (_6751 * _cloudScroll.x)), ((_6747 * _6712) - (_6731 * 4.355f)), ((_6747 * _6671) - (_6751 * _cloudScroll.y))), 0.0f)).x)) * ((saturate(_6689 * 4.0f) * 0.8f) + 0.2f);
                  _6797 = (saturate(((saturate(saturate(((_6147.x + -1.5f) + (saturate((_cloudBaseDensity * 0.5f) + 0.175f) * 3.0f)) + ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_5561 * (_4470 - _cloudScroll.x)), ((_6712 * _5561) - _6711), (_5561 * (_6671 - _cloudScroll.y))), 0.0f)).x) + -0.5f) * ((_cloudBaseContrast * 10.0f) + 1.0f))) - max((_6768 * 0.5f), ((_6768 * _6768) * _6768))) * saturate(_6689 * 10.0f)) - _6790) / (1.0f - _6790)) * _cloudAlpha);
                } else {
                  _6797 = 0.0f;
                }
                if (_6280) {
                  _6807 = saturate(((_6677 * (1.0f - _cloudNear)) / max(1e-05f, _cloudFadeRange)) + _cloudNear);  // [sem: expr_sat]
                } else {
                  _6807 = 1.0f;  // [sem: expr_sat]
                }
                if (!(_cloudDensityVolumeInfo.x == 0)) {
                  _6816 = 0.0f;
                  _6817 = 0;
                  while(true) {
                    _7180 = _6816;
                    if (!((uint)(_6817 & 16) > (uint)15)) {
                      _6823 = __3__37__0__0__g_cloudDensityVolumes[_6817]._relativeWorldToLocal[0].x;
                      _6824 = __3__37__0__0__g_cloudDensityVolumes[_6817]._relativeWorldToLocal[1].x;
                      _6825 = __3__37__0__0__g_cloudDensityVolumes[_6817]._relativeWorldToLocal[2].x;
                      _6827 = __3__37__0__0__g_cloudDensityVolumes[_6817]._relativeWorldToLocal[0].y;
                      _6828 = __3__37__0__0__g_cloudDensityVolumes[_6817]._relativeWorldToLocal[1].y;
                      _6829 = __3__37__0__0__g_cloudDensityVolumes[_6817]._relativeWorldToLocal[2].y;
                      _6831 = __3__37__0__0__g_cloudDensityVolumes[_6817]._relativeWorldToLocal[0].z;
                      _6832 = __3__37__0__0__g_cloudDensityVolumes[_6817]._relativeWorldToLocal[1].z;
                      _6833 = __3__37__0__0__g_cloudDensityVolumes[_6817]._relativeWorldToLocal[2].z;
                      _6835 = __3__37__0__0__g_cloudDensityVolumes[_6817]._relativeWorldToLocal[0].w;
                      _6836 = __3__37__0__0__g_cloudDensityVolumes[_6817]._relativeWorldToLocal[1].w;
                      _6837 = __3__37__0__0__g_cloudDensityVolumes[_6817]._relativeWorldToLocal[2].w;
                      _6839 = __3__37__0__0__g_cloudDensityVolumes[_6817]._shapeParameter.x;
                      _6840 = __3__37__0__0__g_cloudDensityVolumes[_6817]._shapeParameter.z;
                      _6841 = __3__37__0__0__g_cloudDensityVolumes[_6817]._shapeParameter.w;
                      _6843 = __3__37__0__0__g_cloudDensityVolumes[_6817]._macroNoiseParameter.x;
                      _6844 = __3__37__0__0__g_cloudDensityVolumes[_6817]._macroNoiseParameter.y;
                      _6845 = __3__37__0__0__g_cloudDensityVolumes[_6817]._macroNoiseParameter.z;
                      _6846 = __3__37__0__0__g_cloudDensityVolumes[_6817]._macroNoiseParameter.w;
                      _6848 = __3__37__0__0__g_cloudDensityVolumes[_6817]._detailNoiseParameter.x;
                      _6849 = __3__37__0__0__g_cloudDensityVolumes[_6817]._detailNoiseParameter.y;
                      _6850 = __3__37__0__0__g_cloudDensityVolumes[_6817]._detailNoiseParameter.z;
                      _6851 = __3__37__0__0__g_cloudDensityVolumes[_6817]._detailNoiseParameter.w;
                      _6853 = __3__37__0__0__g_cloudDensityVolumes[_6817]._modeParameter.x;
                      _6854 = __3__37__0__0__g_cloudDensityVolumes[_6817]._modeParameter.y;
                      _6856 = __3__37__0__0__g_cloudDensityVolumes[_6817]._vortexParameter.x;
                      _6857 = __3__37__0__0__g_cloudDensityVolumes[_6817]._vortexParameter.y;
                      _6858 = __3__37__0__0__g_cloudDensityVolumes[_6817]._vortexParameter.z;
                      _6859 = __3__37__0__0__g_cloudDensityVolumes[_6817]._vortexParameter.w;
                      _6861 = __3__37__0__0__g_cloudDensityVolumes[_6817]._spiralParameter.x;
                      _6862 = __3__37__0__0__g_cloudDensityVolumes[_6817]._spiralParameter.y;
                      _6863 = __3__37__0__0__g_cloudDensityVolumes[_6817]._spiralParameter.z;
                      _6864 = __3__37__0__0__g_cloudDensityVolumes[_6817]._spiralParameter.w;
                      _6866 = __3__37__0__0__g_cloudDensityVolumes[_6817]._animationParameter.x;
                      _6867 = __3__37__0__0__g_cloudDensityVolumes[_6817]._animationParameter.y;
                      _6868 = __3__37__0__0__g_cloudDensityVolumes[_6817]._animationParameter.z;
                      _6869 = __3__37__0__0__g_cloudDensityVolumes[_6817]._animationParameter.w;
                      _6871 = __3__37__0__0__g_cloudDensityVolumes[_6817]._flowParameter.x;
                      _6872 = __3__37__0__0__g_cloudDensityVolumes[_6817]._flowParameter.y;
                      _6873 = __3__37__0__0__g_cloudDensityVolumes[_6817]._flowParameter.z;
                      _6875 = __3__37__0__0__g_cloudDensityVolumes[_6817]._tornadoParameter.x;
                      _6876 = __3__37__0__0__g_cloudDensityVolumes[_6817]._tornadoParameter.y;
                      _6877 = __3__37__0__0__g_cloudDensityVolumes[_6817]._tornadoParameter.z;
                      _6878 = __3__37__0__0__g_cloudDensityVolumes[_6817]._tornadoParameter.w;
                      _6882 = mad(_6831, _6671, mad(_6827, _6150, (_6823 * _4470))) + _6835;
                      _6886 = mad(_6832, _6671, mad(_6828, _6150, (_6824 * _4470))) + _6836;
                      _6890 = mad(_6833, _6671, mad(_6829, _6150, (_6825 * _4470))) + _6837;
                      _6892 = abs(_6886);
                      _6898 = max((abs(_6882) + -0.5f), max((_6892 + -0.5f), (abs(_6890) + -0.5f)));
                      if (!(_6898 >= 0.0f)) {
                        _6901 = __3__37__0__0__g_cloudDensityVolumes[_6817]._shapeParameter.y;
                        _6904 = max((saturate(_6901) * 0.5f), 0.0001f);
                        _6907 = saturate((_6904 + _6898) / _6904);  // [sem: expr_sat]
                        _6912 = 1.0f - ((_6907 * _6907) * (3.0f - (_6907 * 2.0f)));
                        if (!(_6912 <= 0.0f)) {
                          _6921 = sqrt((_6890 * _6890) + (_6882 * _6882)) * 2.0f;
                          _6925 = saturate(1.0f - (_6921 / max(_6857, 0.0001f)));  // [sem: expr_sat]
                          _6926 = _time.x * _6869;
                          _6927 = (_6853 == 1);
                          _6928 = (_6853 == 2);
                          if (_6927) {
                            _7005 = exp2(log2(_6925) * max(_6864, 0.0001f));
                            _7007 = max(_6863, 0.0001f);
                            _7011 = _6886 / (((max(_6862, 0.0001f) - _7007) * _7005) + _7007);
                            _7018 = (((_6925 * _6925) * _6856) * ((_6921 * _6858) + _6886)) - (_6925 * _6926);
                            _7019 = sin(_7018);
                            _7020 = cos(_7018);
                            _7023 = (_7020 * _6882) - (_7019 * _6890);
                            _7026 = (_7020 * _6890) + (_7019 * _6882);
                            if (_6928) {
                              _7028 = 0.0f;
                              _7029 = 1.0f;
                              _7030 = _7005;
                              _7031 = _6925;
                              _7032 = _7023;
                              _7033 = _7011;
                              _7034 = _7026;
                              _7054 = _7029;
                              _7055 = _7030;
                              _7056 = _7031;
                              _7057 = _7032;
                              _7058 = _7033;
                              _7059 = _7034;
                              _7060 = max(_7028, ((_6892 * 2.0f) + -1.0f));
                            } else {
                              _7039 = _7005;
                              _7040 = _7023;
                              _7041 = _7011;
                              _7042 = _7026;
                              _7043 = _7040 * 2.0f;
                              _7044 = _7041 * 2.0f;
                              _7045 = _7042 * 2.0f;
                              _7054 = 1.0f;
                              _7055 = _7039;
                              _7056 = _6925;
                              _7057 = _7040;
                              _7058 = _7041;
                              _7059 = _7042;
                              _7060 = (sqrt(((_7044 * _7044) + (_7043 * _7043)) + (_7045 * _7045)) + -1.0f);
                            }
                          } else {
                            if (_6928) {
                              _6932 = saturate(_6886 + 0.5f);  // [sem: expr_sat]
                              _6938 = max(_6875, 0.0001f);
                              _6941 = ((max(_6876, 0.0001f) - _6938) * exp2(log2(_6932) * max(_6877, 0.0001f))) + _6938;
                              _6943 = atan(_6890 / _6882);
                              _6946 = (_6882 < 0.0f);
                              _6947 = (_6882 == 0.0f);
                              _6948 = (_6890 >= 0.0f);
                              _6949 = (_6890 < 0.0f);
                              _6959 = max(((float)((uint)((uint)(_6854)))), 1.0f);
                              _6960 = _6932 * _6858;
                              _6971 = _6941 * _6851;
                              _6973 = max((_6941 - _6971), 0.0f);
                              _6974 = _6921 - _6973;
                              _6975 = _6973 * (acos(min(max(cos(((((_6960 * -6.2831855f) - _6926) + select((_6947 && _6948), 1.5707964f, select((_6947 && _6949), -1.5707964f, select((_6946 && _6949), (_6943 + -3.1415927f), select((_6946 && _6948), (_6943 + 3.1415927f), _6943))))) * _6959) + _6861), -1.0f), 1.0f)) / _6959);
                              _6980 = _6921 - _6941;
                              _6989 = saturate(1.0f - (_6921 / _6941));  // [sem: expr_sat]
                              _6992 = ((_6989 + _6960) * _6856) - _6926;
                              _6993 = sin(_6992);
                              _6994 = cos(_6992);
                              _7028 = ((saturate(_6859) * (((-0.0f - _6980) - _6971) + sqrt((_6974 * _6974) + (_6975 * _6975)))) + _6980);
                              _7029 = _6941;
                              _7030 = 0.0f;
                              _7031 = _6989;
                              _7032 = ((_6994 * _6882) - (_6993 * _6890));
                              _7033 = _6886;
                              _7034 = ((_6994 * _6890) + (_6993 * _6882));
                              _7054 = _7029;
                              _7055 = _7030;
                              _7056 = _7031;
                              _7057 = _7032;
                              _7058 = _7033;
                              _7059 = _7034;
                              _7060 = max(_7028, ((_6892 * 2.0f) + -1.0f));
                            } else {
                              _7039 = 0.0f;
                              _7040 = _6882;
                              _7041 = _6886;
                              _7042 = _6890;
                              _7043 = _7040 * 2.0f;
                              _7044 = _7041 * 2.0f;
                              _7045 = _7042 * 2.0f;
                              _7054 = 1.0f;
                              _7055 = _7039;
                              _7056 = _6925;
                              _7057 = _7040;
                              _7058 = _7041;
                              _7059 = _7042;
                              _7060 = (sqrt(((_7044 * _7044) + (_7043 * _7043)) + (_7045 * _7045)) + -1.0f);
                            }
                          }
                          if (_6844 > 0.0f) {
                            _7063 = _time.x * _6867;
                            _7067 = max(_6843, 0.0001f);
                            _7085 = (_7060 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7063 * _6871) + _6845) + (_7067 * _7057)), (((_7063 * _6872) + _6846) + (_7067 * _7058)), (((_7063 * _6873) + _6850) + (_7067 * _7059))), 0.0f)).x) + -0.5f) * _6844));
                          } else {
                            _7085 = _7060;
                          }
                          if (_6927 && (_6859 > 0.0f)) {
                            _7090 = atan(_6890 / _6882);
                            _7093 = (_6882 < 0.0f);
                            _7094 = (_6882 == 0.0f);
                            _7095 = (_6890 >= 0.0f);
                            _7096 = (_6890 < 0.0f);
                            _7118 = (_7085 - (((_6859 * 0.5f) * _7056) * cos(((((_6921 * _6858) - _6926) + select((_7094 && _7095), 1.5707964f, select((_7094 && _7096), -1.5707964f, select((_7093 && _7096), (_7090 + -3.1415927f), select((_7093 && _7095), (_7090 + 3.1415927f), _7090))))) * max(((float)((uint)((uint)(_6854)))), 1.0f)) + _6861)));
                          } else {
                            _7118 = _7085;
                          }
                          if (_6928 && (_6878 > 0.0f)) {
                            _7126 = max(_7118, ((_7054 * _6878) - _6921));
                          } else {
                            _7126 = _7118;
                          }
                          _7128 = max(_6841, 0.0001f);
                          _7134 = saturate((((_6840 - (_7055 * _6866)) + _7126) + _7128) / (_7128 * 2.0f));  // [sem: expr_sat]
                          _7139 = 1.0f - ((_7134 * _7134) * (3.0f - (_7134 * 2.0f)));
                          if (!((_7139 >= 1.0f) || ((_6127 || (_6849 <= 0.0f)) || (_7139 <= 0.0f)))) {
                            _7147 = _time.x * _6868;
                            _7151 = max(_6848, 0.0001f);
                            // [sem: expr_sat]
                            _7175 = saturate(_7139 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7147 * _6871) + _6845) + (_7151 * _7057)), (((_7147 * _6872) + _6846) + (_7151 * _7058)), (((_7147 * _6873) + _6850) + (_7151 * _7059))), 0.0f)).x) * _6849) * saturate(1.0f - abs((_7139 * 2.0f) + -1.0f))));
                          } else {
                            _7175 = _7139;  // [sem: expr_sat]
                          }
                          _7180 = (((_6912 * _6839) * _7175) + _6816);
                        } else {
                          _7180 = _6816;
                        }
                      } else {
                        _7180 = _6816;
                      }
                    } else {
                      _7180 = _6816;
                    }
                    _7181 = (uint)((uint)(_6817)) + (uint)(1);
                    if ((uint)_7181 < (uint)_cloudDensityVolumeInfo.x) {
                      _6816 = _7180;
                      _6817 = _7181;
                      continue;
                    }
                    while(true) {
                      _7186 = saturate(_7180);  // [sem: _7180_sat]
                      break;
                    }
                    break;
                  }
                } else {
                  _7186 = 0.0f;  // [sem: _7180_sat]
                }
                _7193 = max(_5351, (_6110 * _distanceScale));
                _7194 = ((_distanceScale * 20.0f) * (saturate(_7186 + (_6807 * _6797)) + saturate(_6668 + (_6290 * _6278))));
                break;
              }
            } else {
              _7193 = _5351;
              _7194 = ((log2(max(_5347, 0.5f)) * 0.6931472f) / _5350);
            }
            _7195 = dot(float3(_4562, _4563, _4564), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z));
            _7199 = min(max(_4684, 16.0f), (_atmosphereThickness + -16.0f));
            _7207 = max(_7199, 0.0f);
            _7216 = (-0.0f - sqrt(((_earthRadius * 2.0f) + _7207) * _7207)) / (_earthRadius + _7207);
            if (_7195 > _7216) {
              _7239 = ((exp2(log2(saturate((_7195 - _7216) / (1.0f - _7216))) * 0.2f) * 0.4921875f) + 0.50390625f);
            } else {
              _7239 = ((exp2(log2(saturate((_7216 - _7195) / (_7216 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
            }
            _7241 = (exp2(log2(saturate((_7199 + -16.0f) / (_atmosphereThickness + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f;
            // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
            _7244 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_7241, _7239), 0.0f);
            _7247 = dot(float3(_4562, _4563, _4564), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z));
            if (_7247 > _7216) {
              _7270 = ((exp2(log2(saturate((_7247 - _7216) / (1.0f - _7216))) * 0.2f) * 0.4921875f) + 0.50390625f);
            } else {
              _7270 = ((exp2(log2(saturate((_7216 - _7247) / (_7216 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
            }
            // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
            _7271 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_7241, _7270), 0.0f);
            _7282 = ((_4694 + _4416) * 12.5f) + _4412;
            _7283 = ((_4695 + _4417) * 12.5f) + _4413;
            _7284 = ((_4554 + _4418) * 12.5f) + _4430;
            _7285 = ((_5281 + _4419) * 12.5f) + _4415;
            _7286 = _7285 + _7284;
            _7287 = _7244.x + _7282;
            _7294 = (float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 16) & 255)));
            _7297 = (float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 8) & 255)));
            _7299 = (float)((uint)((uint)(_rayleighScatteringColor & 255)));
            _7306 = _mieAerosolDensity * 2e-05f;
            _7307 = _7306 * (_mieAerosolAbsorption + 1.0f);
            _7317 = _cloudScatteringCoefficient / _distanceScale;
            _7318 = _7317 * (_7193 + _7286);
            // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
            // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
            _7319 = (_7294 * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_1);
            _7321 = _7318 + (_7307 * (_7244.y + _7283));
            _7323 = (_7297 * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_2);
            _7326 = (_7299 * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_3);
            // RenoDX: <<< [Patch: SkySpectralOzone]
            _7332 = exp2(((_7319 * _7287) + _7321) * -1.442695f);
            _7333 = exp2(((_7323 * _7287) + _7321) * -1.442695f);
            _7334 = exp2(((_7326 * _7287) + _7321) * -1.442695f);
            // RenoDX: >>> [Patch: DawnDuskCloudReddening] [Version: 1.13.00]
            // Description: Attenuates only the exact green and blue members of this native RGB transmittance triplet using the path-specific cloud optical depth; red is unchanged and the helper returns identity unless all feature gates are active.
            float _rndx_cloud_red_6_7324 = CloudReddeningFactor((_7193 + _7286), _dawnDuskFactor, false);
            _7333 *= _rndx_cloud_red_6_7324;
            _7334 *= _rndx_cloud_red_6_7324;
            // RenoDX: <<< [Patch: DawnDuskCloudReddening]
            _7347 = ((_7333 * 0.33951f) + (_7332 * 0.61312f)) + (_7334 * 0.04737f);
            _7348 = ((_7333 * 0.91636f) + (_7332 * 0.0702f)) + (_7334 * 0.01345f);
            _7349 = ((_7333 * 0.10958f) + (_7332 * 0.02062f)) + (_7334 * 0.8698f);
            _7350 = _7347 * _4695;
            _7351 = _7348 * _4695;
            _7352 = _7349 * _4695;
            _7353 = _7317 * _distanceScale;
            _7360 = exp2(log2(1.0f - exp2((_7353 * -14.42695f) * _4554)) * 1.25f);
            _7364 = 1.0f - exp2((_7353 * -288.539f) * _5281);
            _7365 = _7364 * _5281;
            _7369 = _193 * 0.059683103f;
            _7374 = _miePhaseConst * _miePhaseConst;
            _7380 = _7374 + 1.0f;
            _7387 = (((1.0f - _7374) * 3.0f) / ((_7374 + 2.0f) * 2.0f)) * 0.07957747f;
            // RenoDX: >>> [Patch: DawnDuskImprovements] [Version: 1.13.00]
            // Description: Companion copies of the sun Henyey-Greenstein phase terms computed with the
            //              dawn/dusk-boosted g (see the [Patch: DawnDuskImprovements] setup block near
            //              the top of main): the sun in-scatter path consumes the boosted phase for a
            //              stronger forward-scatter lobe around the low sun, while the moon HG (_7557)
            //              keeps the vanilla _7380/_7387. When Dawn/Dusk Improvements is Off (or the
            //              sun is outside the dawn/dusk window) _boostedMieG equals the vanilla
            //              _miePhaseConst, so the boosted result is bit-identical to the vanilla term
            //              it mirrors.
            // [DAWN_DUSK] Sun HG uses boosted g - moon HG (_7557) still uses vanilla _7380/_7387
            [branch]
            if (DAWN_DUSK_IMPROVEMENTS == 1.f) {
              float _7366b = _boostedMieG * _boostedMieG;
              float _7372b = _7366b + 1.0f;
              float _7379b = (((1.0f - _7366b) * 3.0f) / ((_7366b + 2.0f) * 2.0f)) * 0.07957746833562851f;
              _7393 = (_7379b * _7306) * (_193 / exp2(log2(_7372b - (_boostedMieG * _195)) * 1.5f));
            } else {
              _7393 = (_7387 * _7306) * (_193 / exp2(log2(_7380 - (_miePhaseConst * _195)) * 1.5f));
            }
            // RenoDX: <<< [Patch: DawnDuskImprovements]
            _7402 = _7360 * ((_203 * 64.0f) * _4554);
            _7410 = _221 * 2.0f;
            _7411 = _volumeFogScatterColor.x * (_7365 * _7347);
            _7413 = _volumeFogScatterColor.y * (_7365 * _7348);
            _7415 = _volumeFogScatterColor.z * (_7365 * _7349);
            _7423 = _mieAerosolDensity * 0.00049999997f;
            _7427 = _221 * 50.0f;
            _7448 = (_7317 * (_7194 + _7286)) + (_7307 * _7283);
            _7457 = exp2(((_7319 * _7282) + _7448) * -1.442695f);
            _7458 = exp2(((_7323 * _7282) + _7448) * -1.442695f);
            _7459 = exp2(((_7326 * _7282) + _7448) * -1.442695f);
            // RenoDX: >>> [Patch: DawnDuskCloudReddening] [Version: 1.13.00]
            // Description: Attenuates only the exact green and blue members of this native RGB transmittance triplet using the path-specific cloud optical depth; red is unchanged and the helper returns identity unless all feature gates are active.
            float _rndx_cloud_red_7_7449 = CloudReddeningFactor((_7194 + _7286), _dawnDuskFactor, false);
            _7458 *= _rndx_cloud_red_7_7449;
            _7459 *= _rndx_cloud_red_7_7449;
            // RenoDX: <<< [Patch: DawnDuskCloudReddening]
            _7472 = ((_7458 * 0.33951f) + (_7457 * 0.61312f)) + (_7459 * 0.04737f);
            _7473 = ((_7458 * 0.91636f) + (_7457 * 0.0702f)) + (_7459 * 0.01345f);
            _7474 = ((_7458 * 0.10958f) + (_7457 * 0.02062f)) + (_7459 * 0.8698f);
            _7479 = _4695 * _7306;
            _7483 = _7317 * (_5281 + _4554);
            _7485 = _7472 * ((_mieScatterColor.x * _7479) + _7483);
            _7491 = _4694 * 4.901961e-06f;
            _7492 = _7491 * _7294;
            _7496 = _7473 * ((_mieScatterColor.y * _7479) + _7483);
            _7502 = _7491 * _7297;
            _7506 = _7474 * ((_mieScatterColor.z * _7479) + _7483);
            _7512 = _7491 * _7299;
            _7515 = _7271.x + _7282;
            _7519 = _7318 + (_7307 * (_7271.y + _7283));
            _7528 = exp2(((_7319 * _7515) + _7519) * -1.442695f);
            _7529 = exp2(((_7323 * _7515) + _7519) * -1.442695f);
            _7530 = exp2(((_7326 * _7515) + _7519) * -1.442695f);
            // RenoDX: >>> [Patch: DawnDuskCloudReddening] [Version: 1.13.00]
            // Description: Attenuates only the exact green and blue members of this native RGB transmittance triplet using the path-specific cloud optical depth; red is unchanged and the helper returns identity unless all feature gates are active.
            float _rndx_cloud_red_8_7520 = CloudReddeningFactor((_7193 + _7286), _dawnDuskFactor, false);
            _7529 *= _rndx_cloud_red_8_7520;
            _7530 *= _rndx_cloud_red_8_7520;
            // RenoDX: <<< [Patch: DawnDuskCloudReddening]
            _7543 = ((_7529 * 0.33951f) + (_7528 * 0.61312f)) + (_7530 * 0.04737f);
            _7544 = ((_7529 * 0.91636f) + (_7528 * 0.0702f)) + (_7530 * 0.01345f);
            _7545 = ((_7529 * 0.10958f) + (_7528 * 0.02062f)) + (_7530 * 0.8698f);
            _7546 = _229 * 0.059683103f;
            _7557 = (_7479 * _7387) * (_229 / exp2(log2(_7380 - (_miePhaseConst * _230)) * 1.5f));
            _7568 = ((((_245 * 2.0f) * _5281) * _7364) + (((_237 * 64.0f) * _4554) * _7360)) * _7317;
            // RenoDX: >>> [Patch: SkySpectralRayleigh] [Version: 1.16.00]
            // Description: Converts the Rayleigh in-scatter of this region's ray-march step with the
            //              spectral matrix instead of the vanilla RGB matrix, for the moon cluster
            //              (_7606/_7607/_7608) and the sun cluster (_7609/_7610/_7611) alike. In each
            //              cluster the Rayleigh sub-term is the one carrying a beta channel: the
            //              density carrier _7491 times the packed beta _7294/_7297/_7299, applied to
            //              a body+view transmittance times the body's Rayleigh phase (_7546 moon,
            //              _7369 sun) plus a view-only transmittance times that body's multi-scatter
            //              gather (_4673..4667 moon, _4670..4664 sun). Both halves are per-wavelength
            //              radiance, so each becomes a SKY_RAY_INSCATTER over the raw transmittance
            //              triple with the carrier passed through as the phase argument, which keeps
            //              the native scale exactly. The gather scalar stays factored onto the output
            //              row, matching the shipped pattern. Every other sub-term here is volume
            //              fog, cloud or Mie and carries no beta, so it keeps the vanilla matrix, and
            //              each disabled branch is the complete native expression.
            _7606 = (((SKY_SCATTERING ? (SKY_RAY_INSCATTER(0, _7528, _7529, _7530, _7294, _7297, _7299, _7546 * _7491) + (_4673 * SKY_RAY_INSCATTER(0, _7457, _7458, _7459, _7294, _7297, _7299, _7491))) : (_7492 * ((_7543 * _7546) + (_7472 * _4673)))) + _4406) + (((((_7557 * _mieScatterColor.x) + _7568) * _7543) + (_7485 * _4673)) * 25.0f));
            _7607 = (((SKY_SCATTERING ? (SKY_RAY_INSCATTER(1, _7528, _7529, _7530, _7294, _7297, _7299, _7546 * _7491) + (_4674 * SKY_RAY_INSCATTER(1, _7457, _7458, _7459, _7294, _7297, _7299, _7491))) : (_7502 * ((_7544 * _7546) + (_7473 * _4674)))) + _4407) + (((((_7557 * _mieScatterColor.y) + _7568) * _7544) + (_7496 * _4674)) * 25.0f));
            _7608 = (((SKY_SCATTERING ? (SKY_RAY_INSCATTER(2, _7528, _7529, _7530, _7294, _7297, _7299, _7546 * _7491) + (_4675 * SKY_RAY_INSCATTER(2, _7457, _7458, _7459, _7294, _7297, _7299, _7491))) : (_7512 * ((_7545 * _7546) + (_7474 * _4675)))) + _4408) + (((((_7557 * _mieScatterColor.z) + _7568) * _7545) + (_7506 * _4675)) * 25.0f));
            _7609 = ((((_precomputedAmbients[48].x) * ((_7411 * _7427) + (_7350 * _7423))) + _4409) + (((SKY_SCATTERING ? ((_4670 * SKY_RAY_INSCATTER(0, _7457, _7458, _7459, _7294, _7297, _7299, _7491)) + SKY_RAY_INSCATTER(0, _7332, _7333, _7334, _7294, _7297, _7299, _7369 * _7491)) : (_7492 * ((_7472 * _4670) + (_7347 * _7369)))) + (((((_7393 * _7350) * _mieScatterColor.x) + (((_7411 * _7410) + (_7402 * _7347)) * _7317)) + (_7485 * _4670)) * 25.0f)) * _precomputedAmbient7.y));
            _7610 = ((((_precomputedAmbients[48].y) * ((_7413 * _7427) + (_7351 * _7423))) + _4410) + (((SKY_SCATTERING ? ((_4671 * SKY_RAY_INSCATTER(1, _7457, _7458, _7459, _7294, _7297, _7299, _7491)) + SKY_RAY_INSCATTER(1, _7332, _7333, _7334, _7294, _7297, _7299, _7369 * _7491)) : (_7502 * ((_7473 * _4671) + (_7348 * _7369)))) + (((((_7393 * _7351) * _mieScatterColor.y) + (((_7413 * _7410) + (_7402 * _7348)) * _7317)) + (_7496 * _4671)) * 25.0f)) * _precomputedAmbient7.y));
            _7611 = ((((_precomputedAmbients[48].z) * ((_7415 * _7427) + (_7352 * _7423))) + _4411) + (((SKY_SCATTERING ? ((_4672 * SKY_RAY_INSCATTER(2, _7457, _7458, _7459, _7294, _7297, _7299, _7491)) + SKY_RAY_INSCATTER(2, _7332, _7333, _7334, _7294, _7297, _7299, _7369 * _7491)) : (_7512 * ((_7474 * _4672) + (_7349 * _7369)))) + (((((_7393 * _7352) * _mieScatterColor.z) + (((_7415 * _7410) + (_7402 * _7349)) * _7317)) + (_7506 * _4672)) * 25.0f)) * _precomputedAmbient7.y));
            // RenoDX: <<< [Patch: SkySpectralRayleigh]
            _7612 = _7282;
            _7613 = _7283;
            _7614 = _7284;
            _7615 = _7285;
            _7616 = _431;
            _7617 = _432;
            _7618 = _433;
            _7619 = _419;
          } else {
            _7606 = _4406;
            _7607 = _4407;
            _7608 = _4408;
            _7609 = _4409;
            _7610 = _4410;
            _7611 = _4411;
            _7612 = _4412;
            _7613 = _4413;
            _7614 = _4430;
            _7615 = _4415;
            _7616 = _431;
            _7617 = _432;
            _7618 = _433;
            _7619 = _419;
          }
          _8204 = _7619;
          _8205 = _7612;
          _8206 = _7613;
          _8207 = _7614;
          _8208 = _7615;
          _8209 = _7609;
          _8210 = _7610;
          _8211 = _7611;
          _8212 = _7606;
          _8213 = _7607;
          _8214 = _7608;
          _8215 = 1.0f;
          _8216 = 1.0f;
          _8217 = 1.0f;
          _8218 = 0.0f;
          _8219 = 0.0f;
          _8220 = 0.0f;
          _8221 = 0.0f;
          _8222 = 0.0f;
          _8223 = 0.0f;
        } else {
          _7621 = _419;
          _7622 = _431;
          _7623 = _432;
          _7624 = _433;
          _7625 = _4412;
          _7626 = _4413;
          _7627 = _4430;
          _7628 = _4415;
          _7629 = _4409;
          _7630 = _4410;
          _7631 = _4411;
          _7632 = _4406;
          _7633 = _4407;
          _7634 = _4408;
          if (_248 < _124) {
            _7640 = _viewPos.x + (_125 * _124);
            _7641 = _viewPos.y + (_126 * _124);
            _7642 = _viewPos.z + (_127 * _124);
            _7649 = _earthRadius + _7623;
            _7655 = sqrt(((_7624 * _7624) + (_7622 * _7622)) + (_7649 * _7649));
            _7656 = _7622 / _7655;
            _7657 = _7649 / _7655;
            _7658 = _7624 / _7655;
            _7661 = dot(float3(_7656, _7657, _7658), float3(_125, _126, _127));
            _7663 = dot(float3(_125, _126, _127), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z));
            _7666 = _atmosphereThickness + -16.0f;
            _7668 = min(max(max((_7655 - _earthRadius), 0.01f), 16.0f), _7666);
            _7670 = _atmosphereThickness + -32.0f;
            _7676 = max(_7668, 0.0f);
            _7677 = _earthRadius * 2.0f;
            _7683 = (-0.0f - sqrt((_7676 + _7677) * _7676)) / (_7676 + _earthRadius);
            _7684 = (_7661 > _7683);
            if (_7684) {
              _7706 = ((exp2(log2(saturate((_7661 - _7683) / (1.0f - _7683))) * 0.2f) * 0.4921875f) + 0.50390625f);
            } else {
              _7706 = ((exp2(log2(saturate((_7683 - _7661) / (_7683 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
            }
            _7708 = (exp2(log2(saturate((_7668 + -16.0f) / _7670)) * 0.5f) * 0.96875f) + 0.015625f;
            _7713 = (1.0f - exp2(-1.1541561f - (dot(float3(_7656, _7657, _7658), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z)) * 4.039546f))) * 1.0280913f;
            // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
            _7716 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_7708, _7706, _7713), 0.0f);
            // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
            _7721 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_7708, _7706, _7713), 0.0f);
            _7728 = (_7663 * _7663) + 1.0f;
            _7729 = _7728 * 0.059683103f;
            _7733 = _miePhaseConst * _miePhaseConst;
            _7739 = _7733 + 1.0f;
            _7740 = _miePhaseConst * 2.0f;
            _7747 = (((1.0f - _7733) * 3.0f) / ((_7733 + 2.0f) * 2.0f)) * 0.07957747f;
            // RenoDX: >>> [Patch: DawnDuskImprovements] [Version: 1.13.00]
            // Description: Uses the boosted Mie-g formula only inside the explicit Dawn/Dusk gate and executes the exact clean native assignment in the Off branch.
            [branch]
            if (DAWN_DUSK_IMPROVEMENTS == 1.f) {
              float _rndx_mie_g2_7740 = _boostedMieG * _boostedMieG;
              float _rndx_mie_g2p1_7740 = _rndx_mie_g2_7740 + 1.0f;
              float _rndx_mie_g2x_7740 = _boostedMieG * 2.0f;
              float _rndx_mie_norm_7740 = (((1.0f - _rndx_mie_g2_7740) * 3.0f) / ((_rndx_mie_g2_7740 + 2.0f) * 2.0f)) * 0.07957747f;
              _7748 = (_7728 / exp2(log2(_rndx_mie_g2p1_7740 - (_rndx_mie_g2x_7740 * _7663)) * 1.5f)) * _rndx_mie_norm_7740;
            } else {
              _7748 = (_7728 / exp2(log2(_7739 - (_7740 * _7663)) * 1.5f)) * _7747;
            }
            // RenoDX: <<< [Patch: DawnDuskImprovements]
            // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
            _7753 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_7708, _7706, _7713), 0.0f);
            // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
            _7758 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_7708, _7706, _7713), 0.0f);
            _7762 = _earthRadius + _7641;
            _7768 = sqrt(((_7642 * _7642) + (_7640 * _7640)) + (_7762 * _7762));
            _7769 = _7640 / _7768;
            _7770 = _7762 / _7768;
            _7771 = _7642 / _7768;
            _7774 = dot(float3(_7769, _7770, _7771), float3(_125, _126, _127));
            _7777 = min(max(max((_7768 - _earthRadius), 0.01f), 16.0f), _7666);
            _7784 = max(_7777, 0.0f);
            _7790 = (-0.0f - sqrt((_7784 + _7677) * _7784)) / (_7784 + _earthRadius);
            _7791 = (_7774 > _7790);
            if (_7791) {
              _7813 = ((exp2(log2(saturate((_7774 - _7790) / (1.0f - _7790))) * 0.2f) * 0.4921875f) + 0.50390625f);
            } else {
              _7813 = ((exp2(log2(saturate((_7790 - _7774) / (_7790 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
            }
            _7815 = (exp2(log2(saturate((_7777 + -16.0f) / _7670)) * 0.5f) * 0.96875f) + 0.015625f;
            _7820 = (1.0f - exp2(-1.1541561f - (dot(float3(_7769, _7770, _7771), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z)) * 4.039546f))) * 1.0280913f;
            // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
            _7821 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_7815, _7813, _7820), 0.0f);
            // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
            _7825 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_7815, _7813, _7820), 0.0f);
            // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
            _7835 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_7815, _7813, _7820), 0.0f);
            // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
            _7839 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_7815, _7813, _7820), 0.0f);
            _7852 = dot(float3(_7622, _7649, _7624), float3(_125, _126, _127));
            _7853 = _7852 / _7655;
            _7854 = _7622 - _7640;
            _7855 = _7623 - _7641;
            _7856 = _7624 - _7642;
            _7862 = sqrt(((_7855 * _7855) + (_7854 * _7854)) + (_7856 * _7856));
            _7869 = sqrt((0.5f / _rayleighScaledHeight) * _7655);
            _7870 = sqrt((0.5f / _mieScaledHeight) * _7655);
            _7872 = (_7862 + _7852) / _7655;
            _7873 = _7869 * _7853;
            _7874 = _7872 * _7869;
            _7875 = _7870 * _7853;
            _7876 = _7872 * _7870;
            _7897 = (float)((int)((int)((int)(uint)((int)(_7873 > 0.0f))) - (int)((int)(uint)((int)(_7873 < 0.0f)))));
            _7898 = (float)((int)((int)((int)(uint)((int)(_7874 > 0.0f))) - (int)((int)(uint)((int)(_7874 < 0.0f)))));
            _7899 = (float)((int)((int)((int)(uint)((int)(_7875 > 0.0f))) - (int)((int)(uint)((int)(_7875 < 0.0f)))));
            _7900 = (float)((int)((int)((int)(uint)((int)(_7876 > 0.0f))) - (int)((int)(uint)((int)(_7876 < 0.0f)))));
            _7901 = _7873 * _7873;
            _7902 = _7875 * _7875;
            _7903 = (_7898 > _7897);
            if (_7903) {
              _7908 = exp2(_7901 * 1.442695f);
            } else {
              _7908 = 0.0f;
            }
            _7909 = (_7900 > _7899);
            if (_7909) {
              _7914 = exp2(_7902 * 1.442695f);
            } else {
              _7914 = 0.0f;
            }
            _7945 = -0.0f - _7862;
            _7951 = ((_7862 / (_7655 * 2.0f)) + _7853) * 1.442695f;
            _7958 = _7655 * 6.2831f;
            _7963 = _earthRadius - _7655;
            _7970 = exp2((_7963 / _rayleighScaledHeight) * 1.442695f) * sqrt(_rayleighScaledHeight * _7958);
            _7971 = dot(float2((_7897 / (sqrt((_7901 * 1.52f) + 4.0f) + (abs(_7873) * 2.3193f))), (exp2(_7951 * (_7945 / _rayleighScaledHeight)) * (_7898 / (sqrt(((_7874 * _7874) * 1.52f) + 4.0f) + (abs(_7874) * 2.3193f))))), float2(1.0f, -1.0f));
            _7972 = dot(float2((_7899 / (sqrt((_7902 * 1.52f) + 4.0f) + (abs(_7875) * 2.3193f))), (exp2(_7951 * (_7945 / _mieScaledHeight)) * (_7900 / (sqrt(((_7876 * _7876) * 1.52f) + 4.0f) + (abs(_7876) * 2.3193f))))), float2(1.0f, -1.0f));
            _7975 = (_7971 + _7908) * _7970;
            _7995 = ((_mieAerosolAbsorption + 1.0f) * _mieAerosolDensity) * ((sqrt(_mieScaledHeight * _7958) * 2e-05f) * exp2((_7963 / _mieScaledHeight) * 1.442695f));
            _7996 = _7995 * (_7972 + _7914);
            // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
            // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
            _8002 = (((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 16) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_1);
            _8005 = (((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 8) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_2);
            _8008 = (((float)((uint)((uint)(_rayleighScatteringColor & 255)))) * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_3);
            // RenoDX: <<< [Patch: SkySpectralOzone]
            _8014 = exp2(((_8002 * _7975) + _7996) * -1.442695f);
            _8015 = exp2(((_8005 * _7975) + _7996) * -1.442695f);
            _8016 = exp2(((_8008 * _7975) + _7996) * -1.442695f);
            _8040 = dot(float3(_125, _126, _127), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z));
            if (_7684) {
              _8062 = ((exp2(log2(saturate((_7661 - _7683) / (1.0f - _7683))) * 0.2f) * 0.4921875f) + 0.50390625f);
            } else {
              _8062 = ((exp2(log2(saturate((_7683 - _7661) / (_7683 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
            }
            _8067 = (1.0f - exp2(-1.1541561f - (dot(float3(_7656, _7657, _7658), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z)) * 4.039546f))) * 1.0280913f;
            // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
            _8068 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_7708, _8062, _8067), 0.0f);
            // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
            _8072 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_7708, _8062, _8067), 0.0f);
            _8077 = (_8040 * _8040) + 1.0f;
            _8078 = _8077 * 0.059683103f;
            _8088 = (_8077 / exp2(log2(_7739 - (_7740 * _8040)) * 1.5f)) * _7747;
            // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
            _8092 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_7708, _8062, _8067), 0.0f);
            // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
            _8096 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_7708, _8062, _8067), 0.0f);
            if (_7791) {
              _8122 = ((exp2(log2(saturate((_7774 - _7790) / (1.0f - _7790))) * 0.2f) * 0.4921875f) + 0.50390625f);
            } else {
              _8122 = ((exp2(log2(saturate((_7790 - _7774) / (_7790 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
            }
            _8127 = (1.0f - exp2(-1.1541561f - (dot(float3(_7769, _7770, _7771), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z)) * 4.039546f))) * 1.0280913f;
            // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
            _8128 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_7815, _8122, _8127), 0.0f);
            // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
            _8132 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_7815, _8122, _8127), 0.0f);
            // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
            _8142 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_7815, _8122, _8127), 0.0f);
            // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
            _8146 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_7815, _8122, _8127), 0.0f);
            if (_7903) {
              _8163 = exp2(_7901 * 1.442695f);
            } else {
              _8163 = 0.0f;
            }
            if (_7909) {
              _8168 = exp2(_7902 * 1.442695f);
            } else {
              _8168 = 0.0f;
            }
            _8171 = (_8163 + _7971) * _7970;
            _8172 = _7995 * (_8168 + _7972);
            _8204 = _7621;
            _8205 = _7625;
            _8206 = _7626;
            _8207 = _7627;
            _8208 = _7628;
            _8209 = _7629;
            _8210 = _7630;
            _8211 = _7631;
            _8212 = _7632;
            _8213 = _7633;
            _8214 = _7634;
            _8215 = _8014;
            _8216 = _8015;
            _8217 = _8016;
            _8218 = max(0.0f, (((((_7748 * _7721.x) + (_7716.x * _7729)) + _7753.x) + _7758.x) - (_8014 * ((((_7825.x * _7748) + (_7821.x * _7729)) + _7835.x) + _7839.x))));
            _8219 = max(0.0f, (((((_7748 * _7721.y) + (_7716.y * _7729)) + _7753.y) + _7758.y) - (_8015 * ((((_7825.y * _7748) + (_7821.y * _7729)) + _7835.y) + _7839.y))));
            _8220 = max(0.0f, (((((_7748 * _7721.z) + (_7716.z * _7729)) + _7753.z) + _7758.z) - (_8016 * ((((_7825.z * _7748) + (_7821.z * _7729)) + _7835.z) + _7839.z))));
            _8221 = max(0.0f, (((((_8088 * _8072.x) + (_8068.x * _8078)) + _8092.x) + _8096.x) - (exp2((_8172 + (_8171 * _8002)) * -1.442695f) * ((((_8132.x * _8088) + (_8128.x * _8078)) + _8142.x) + _8146.x))));
            _8222 = max(0.0f, (((((_8088 * _8072.y) + (_8068.y * _8078)) + _8092.y) + _8096.y) - (exp2((_8172 + (_8171 * _8005)) * -1.442695f) * ((((_8132.y * _8088) + (_8128.y * _8078)) + _8142.y) + _8146.y))));
            _8223 = max(0.0f, (((((_8088 * _8072.z) + (_8068.z * _8078)) + _8092.z) + _8096.z) - (exp2((_8172 + (_8171 * _8008)) * -1.442695f) * ((((_8132.z * _8088) + (_8128.z * _8078)) + _8142.z) + _8146.z))));
          } else {
            _8204 = _7621;
            _8205 = _7625;
            _8206 = _7626;
            _8207 = _7627;
            _8208 = _7628;
            _8209 = _7629;
            _8210 = _7630;
            _8211 = _7631;
            _8212 = _7632;
            _8213 = _7633;
            _8214 = _7634;
            _8215 = 1.0f;
            _8216 = 1.0f;
            _8217 = 1.0f;
            _8218 = 0.0f;
            _8219 = 0.0f;
            _8220 = 0.0f;
            _8221 = 0.0f;
            _8222 = 0.0f;
            _8223 = 0.0f;
          }
        }
        break;
      }
    } else {
      _7606 = 0.0f;
      _7607 = 0.0f;
      _7608 = 0.0f;
      _7609 = 0.0f;
      _7610 = 0.0f;
      _7611 = 0.0f;
      _7612 = 0.0f;
      _7613 = 0.0f;
      _7614 = 0.0f;
      _7615 = 0.0f;
      _7616 = _viewPos.x;
      _7617 = _viewPos.y;
      _7618 = _viewPos.z;
      _7619 = 0.0f;
      if (!_141) {
        _7621 = _7619;
        _7622 = _7616;
        _7623 = _7617;
        _7624 = _7618;
        _7625 = _7612;
        _7626 = _7613;
        _7627 = _7614;
        _7628 = _7615;
        _7629 = _7609;
        _7630 = _7610;
        _7631 = _7611;
        _7632 = _7606;
        _7633 = _7607;
        _7634 = _7608;
        if (_248 < _124) {
          _7640 = _viewPos.x + (_125 * _124);
          _7641 = _viewPos.y + (_126 * _124);
          _7642 = _viewPos.z + (_127 * _124);
          _7649 = _earthRadius + _7623;
          _7655 = sqrt(((_7624 * _7624) + (_7622 * _7622)) + (_7649 * _7649));
          _7656 = _7622 / _7655;
          _7657 = _7649 / _7655;
          _7658 = _7624 / _7655;
          _7661 = dot(float3(_7656, _7657, _7658), float3(_125, _126, _127));
          _7663 = dot(float3(_125, _126, _127), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z));
          _7666 = _atmosphereThickness + -16.0f;
          _7668 = min(max(max((_7655 - _earthRadius), 0.01f), 16.0f), _7666);
          _7670 = _atmosphereThickness + -32.0f;
          _7676 = max(_7668, 0.0f);
          _7677 = _earthRadius * 2.0f;
          _7683 = (-0.0f - sqrt((_7676 + _7677) * _7676)) / (_7676 + _earthRadius);
          _7684 = (_7661 > _7683);
          if (_7684) {
            _7706 = ((exp2(log2(saturate((_7661 - _7683) / (1.0f - _7683))) * 0.2f) * 0.4921875f) + 0.50390625f);
          } else {
            _7706 = ((exp2(log2(saturate((_7683 - _7661) / (_7683 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          }
          _7708 = (exp2(log2(saturate((_7668 + -16.0f) / _7670)) * 0.5f) * 0.96875f) + 0.015625f;
          _7713 = (1.0f - exp2(-1.1541561f - (dot(float3(_7656, _7657, _7658), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z)) * 4.039546f))) * 1.0280913f;
          // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
          _7716 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_7708, _7706, _7713), 0.0f);
          // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
          _7721 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_7708, _7706, _7713), 0.0f);
          _7728 = (_7663 * _7663) + 1.0f;
          _7729 = _7728 * 0.059683103f;
          _7733 = _miePhaseConst * _miePhaseConst;
          _7739 = _7733 + 1.0f;
          _7740 = _miePhaseConst * 2.0f;
          _7747 = (((1.0f - _7733) * 3.0f) / ((_7733 + 2.0f) * 2.0f)) * 0.07957747f;
          _7748 = (_7728 / exp2(log2(_7739 - (_7740 * _7663)) * 1.5f)) * _7747;
          // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
          _7753 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_7708, _7706, _7713), 0.0f);
          // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
          _7758 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_7708, _7706, _7713), 0.0f);
          _7762 = _earthRadius + _7641;
          _7768 = sqrt(((_7642 * _7642) + (_7640 * _7640)) + (_7762 * _7762));
          _7769 = _7640 / _7768;
          _7770 = _7762 / _7768;
          _7771 = _7642 / _7768;
          _7774 = dot(float3(_7769, _7770, _7771), float3(_125, _126, _127));
          _7777 = min(max(max((_7768 - _earthRadius), 0.01f), 16.0f), _7666);
          _7784 = max(_7777, 0.0f);
          _7790 = (-0.0f - sqrt((_7784 + _7677) * _7784)) / (_7784 + _earthRadius);
          _7791 = (_7774 > _7790);
          if (_7791) {
            _7813 = ((exp2(log2(saturate((_7774 - _7790) / (1.0f - _7790))) * 0.2f) * 0.4921875f) + 0.50390625f);
          } else {
            _7813 = ((exp2(log2(saturate((_7790 - _7774) / (_7790 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          }
          _7815 = (exp2(log2(saturate((_7777 + -16.0f) / _7670)) * 0.5f) * 0.96875f) + 0.015625f;
          _7820 = (1.0f - exp2(-1.1541561f - (dot(float3(_7769, _7770, _7771), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z)) * 4.039546f))) * 1.0280913f;
          // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
          _7821 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_7815, _7813, _7820), 0.0f);
          // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
          _7825 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_7815, _7813, _7820), 0.0f);
          // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
          _7835 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_7815, _7813, _7820), 0.0f);
          // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
          _7839 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_7815, _7813, _7820), 0.0f);
          _7852 = dot(float3(_7622, _7649, _7624), float3(_125, _126, _127));
          _7853 = _7852 / _7655;
          _7854 = _7622 - _7640;
          _7855 = _7623 - _7641;
          _7856 = _7624 - _7642;
          _7862 = sqrt(((_7855 * _7855) + (_7854 * _7854)) + (_7856 * _7856));
          _7869 = sqrt((0.5f / _rayleighScaledHeight) * _7655);
          _7870 = sqrt((0.5f / _mieScaledHeight) * _7655);
          _7872 = (_7862 + _7852) / _7655;
          _7873 = _7869 * _7853;
          _7874 = _7872 * _7869;
          _7875 = _7870 * _7853;
          _7876 = _7872 * _7870;
          _7897 = (float)((int)((int)((int)(uint)((int)(_7873 > 0.0f))) - (int)((int)(uint)((int)(_7873 < 0.0f)))));
          _7898 = (float)((int)((int)((int)(uint)((int)(_7874 > 0.0f))) - (int)((int)(uint)((int)(_7874 < 0.0f)))));
          _7899 = (float)((int)((int)((int)(uint)((int)(_7875 > 0.0f))) - (int)((int)(uint)((int)(_7875 < 0.0f)))));
          _7900 = (float)((int)((int)((int)(uint)((int)(_7876 > 0.0f))) - (int)((int)(uint)((int)(_7876 < 0.0f)))));
          _7901 = _7873 * _7873;
          _7902 = _7875 * _7875;
          _7903 = (_7898 > _7897);
          if (_7903) {
            _7908 = exp2(_7901 * 1.442695f);
          } else {
            _7908 = 0.0f;
          }
          _7909 = (_7900 > _7899);
          if (_7909) {
            _7914 = exp2(_7902 * 1.442695f);
          } else {
            _7914 = 0.0f;
          }
          _7945 = -0.0f - _7862;
          _7951 = ((_7862 / (_7655 * 2.0f)) + _7853) * 1.442695f;
          _7958 = _7655 * 6.2831f;
          _7963 = _earthRadius - _7655;
          _7970 = exp2((_7963 / _rayleighScaledHeight) * 1.442695f) * sqrt(_rayleighScaledHeight * _7958);
          _7971 = dot(float2((_7897 / (sqrt((_7901 * 1.52f) + 4.0f) + (abs(_7873) * 2.3193f))), (exp2(_7951 * (_7945 / _rayleighScaledHeight)) * (_7898 / (sqrt(((_7874 * _7874) * 1.52f) + 4.0f) + (abs(_7874) * 2.3193f))))), float2(1.0f, -1.0f));
          _7972 = dot(float2((_7899 / (sqrt((_7902 * 1.52f) + 4.0f) + (abs(_7875) * 2.3193f))), (exp2(_7951 * (_7945 / _mieScaledHeight)) * (_7900 / (sqrt(((_7876 * _7876) * 1.52f) + 4.0f) + (abs(_7876) * 2.3193f))))), float2(1.0f, -1.0f));
          _7975 = (_7971 + _7908) * _7970;
          _7995 = ((_mieAerosolAbsorption + 1.0f) * _mieAerosolDensity) * ((sqrt(_mieScaledHeight * _7958) * 2e-05f) * exp2((_7963 / _mieScaledHeight) * 1.442695f));
          _7996 = _7995 * (_7972 + _7914);
          // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
          // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
          _8002 = (((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 16) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_1);
          _8005 = (((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 8) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_2);
          _8008 = (((float)((uint)((uint)(_rayleighScatteringColor & 255)))) * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_3);
          // RenoDX: <<< [Patch: SkySpectralOzone]
          _8014 = exp2(((_8002 * _7975) + _7996) * -1.442695f);
          _8015 = exp2(((_8005 * _7975) + _7996) * -1.442695f);
          _8016 = exp2(((_8008 * _7975) + _7996) * -1.442695f);
          _8040 = dot(float3(_125, _126, _127), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z));
          if (_7684) {
            _8062 = ((exp2(log2(saturate((_7661 - _7683) / (1.0f - _7683))) * 0.2f) * 0.4921875f) + 0.50390625f);
          } else {
            _8062 = ((exp2(log2(saturate((_7683 - _7661) / (_7683 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          }
          _8067 = (1.0f - exp2(-1.1541561f - (dot(float3(_7656, _7657, _7658), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z)) * 4.039546f))) * 1.0280913f;
          // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
          _8068 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_7708, _8062, _8067), 0.0f);
          // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
          _8072 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_7708, _8062, _8067), 0.0f);
          _8077 = (_8040 * _8040) + 1.0f;
          _8078 = _8077 * 0.059683103f;
          _8088 = (_8077 / exp2(log2(_7739 - (_7740 * _8040)) * 1.5f)) * _7747;
          // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
          _8092 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_7708, _8062, _8067), 0.0f);
          // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
          _8096 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_7708, _8062, _8067), 0.0f);
          if (_7791) {
            _8122 = ((exp2(log2(saturate((_7774 - _7790) / (1.0f - _7790))) * 0.2f) * 0.4921875f) + 0.50390625f);
          } else {
            _8122 = ((exp2(log2(saturate((_7790 - _7774) / (_7790 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          }
          _8127 = (1.0f - exp2(-1.1541561f - (dot(float3(_7769, _7770, _7771), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z)) * 4.039546f))) * 1.0280913f;
          // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
          _8128 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_7815, _8122, _8127), 0.0f);
          // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
          _8132 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_7815, _8122, _8127), 0.0f);
          // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
          _8142 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_7815, _8122, _8127), 0.0f);
          // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
          _8146 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_7815, _8122, _8127), 0.0f);
          if (_7903) {
            _8163 = exp2(_7901 * 1.442695f);
          } else {
            _8163 = 0.0f;
          }
          if (_7909) {
            _8168 = exp2(_7902 * 1.442695f);
          } else {
            _8168 = 0.0f;
          }
          _8171 = (_8163 + _7971) * _7970;
          _8172 = _7995 * (_8168 + _7972);
          _8204 = _7621;
          _8205 = _7625;
          _8206 = _7626;
          _8207 = _7627;
          _8208 = _7628;
          _8209 = _7629;
          _8210 = _7630;
          _8211 = _7631;
          _8212 = _7632;
          _8213 = _7633;
          _8214 = _7634;
          _8215 = _8014;
          _8216 = _8015;
          _8217 = _8016;
          _8218 = max(0.0f, (((((_7748 * _7721.x) + (_7716.x * _7729)) + _7753.x) + _7758.x) - (_8014 * ((((_7825.x * _7748) + (_7821.x * _7729)) + _7835.x) + _7839.x))));
          _8219 = max(0.0f, (((((_7748 * _7721.y) + (_7716.y * _7729)) + _7753.y) + _7758.y) - (_8015 * ((((_7825.y * _7748) + (_7821.y * _7729)) + _7835.y) + _7839.y))));
          _8220 = max(0.0f, (((((_7748 * _7721.z) + (_7716.z * _7729)) + _7753.z) + _7758.z) - (_8016 * ((((_7825.z * _7748) + (_7821.z * _7729)) + _7835.z) + _7839.z))));
          _8221 = max(0.0f, (((((_8088 * _8072.x) + (_8068.x * _8078)) + _8092.x) + _8096.x) - (exp2((_8172 + (_8171 * _8002)) * -1.442695f) * ((((_8132.x * _8088) + (_8128.x * _8078)) + _8142.x) + _8146.x))));
          _8222 = max(0.0f, (((((_8088 * _8072.y) + (_8068.y * _8078)) + _8092.y) + _8096.y) - (exp2((_8172 + (_8171 * _8005)) * -1.442695f) * ((((_8132.y * _8088) + (_8128.y * _8078)) + _8142.y) + _8146.y))));
          _8223 = max(0.0f, (((((_8088 * _8072.z) + (_8068.z * _8078)) + _8092.z) + _8096.z) - (exp2((_8172 + (_8171 * _8008)) * -1.442695f) * ((((_8132.z * _8088) + (_8128.z * _8078)) + _8142.z) + _8146.z))));
        } else {
          _8204 = _7621;
          _8205 = _7625;
          _8206 = _7626;
          _8207 = _7627;
          _8208 = _7628;
          _8209 = _7629;
          _8210 = _7630;
          _8211 = _7631;
          _8212 = _7632;
          _8213 = _7633;
          _8214 = _7634;
          _8215 = 1.0f;
          _8216 = 1.0f;
          _8217 = 1.0f;
          _8218 = 0.0f;
          _8219 = 0.0f;
          _8220 = 0.0f;
          _8221 = 0.0f;
          _8222 = 0.0f;
          _8223 = 0.0f;
        }
      } else {
        _8204 = _7619;
        _8205 = _7612;
        _8206 = _7613;
        _8207 = _7614;
        _8208 = _7615;
        _8209 = _7609;
        _8210 = _7610;
        _8211 = _7611;
        _8212 = _7606;
        _8213 = _7607;
        _8214 = _7608;
        _8215 = 1.0f;
        _8216 = 1.0f;
        _8217 = 1.0f;
        _8218 = 0.0f;
        _8219 = 0.0f;
        _8220 = 0.0f;
        _8221 = 0.0f;
        _8222 = 0.0f;
        _8223 = 0.0f;
      }
    }
    if (_8204 < _249) {
      _8229 = (_249 * _125) + _viewPos.x;
      _8230 = (_249 * _127) + _viewPos.z;
      _8234 = min((_distanceScale * _8204), _249);
      _8238 = (_8234 * _125) + _viewPos.x;
      _8239 = (_8234 * _127) + _viewPos.z;
      _8246 = _earthRadius + _viewPos.y;
      _8247 = _8246 + (_8234 * _126);
      _8253 = sqrt(((_8239 * _8239) + (_8238 * _8238)) + (_8247 * _8247));
      _8254 = _8238 / _8253;
      _8255 = _8247 / _8253;
      _8256 = _8239 / _8253;
      _8259 = dot(float3(_8254, _8255, _8256), float3(_125, _126, _127));
      _8261 = dot(float3(_125, _126, _127), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z));
      _8264 = _atmosphereThickness + -16.0f;
      _8266 = min(max(max((_8253 - _earthRadius), 0.01f), 16.0f), _8264);
      _8268 = _atmosphereThickness + -32.0f;
      _8274 = max(_8266, 0.0f);
      _8275 = _earthRadius * 2.0f;
      _8281 = (-0.0f - sqrt((_8274 + _8275) * _8274)) / (_8274 + _earthRadius);
      _8282 = (_8259 > _8281);
      if (_8282) {
        _8304 = ((exp2(log2(saturate((_8259 - _8281) / (1.0f - _8281))) * 0.2f) * 0.4921875f) + 0.50390625f);
      } else {
        _8304 = ((exp2(log2(saturate((_8281 - _8259) / (_8281 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
      }
      _8306 = (exp2(log2(saturate((_8266 + -16.0f) / _8268)) * 0.5f) * 0.96875f) + 0.015625f;
      _8311 = (1.0f - exp2(-1.1541561f - (dot(float3(_8254, _8255, _8256), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z)) * 4.039546f))) * 1.0280913f;
      // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
      _8314 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_8306, _8304, _8311), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
      _8319 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_8306, _8304, _8311), 0.0f);
      _8326 = (_8261 * _8261) + 1.0f;
      _8327 = _8326 * 0.059683103f;
      _8331 = _miePhaseConst * _miePhaseConst;
      _8337 = _8331 + 1.0f;
      _8338 = _miePhaseConst * 2.0f;
      _8345 = (((1.0f - _8331) * 3.0f) / ((_8331 + 2.0f) * 2.0f)) * 0.07957747f;
      // RenoDX: >>> [Patch: DawnDuskImprovements] [Version: 1.13.00]
      // Description: Uses the boosted Mie-g formula only inside the explicit Dawn/Dusk gate and executes the exact clean native assignment in the Off branch.
      [branch]
      if (DAWN_DUSK_IMPROVEMENTS == 1.f) {
        float _rndx_mie_g2_8338 = _boostedMieG * _boostedMieG;
        float _rndx_mie_g2p1_8338 = _rndx_mie_g2_8338 + 1.0f;
        float _rndx_mie_g2x_8338 = _boostedMieG * 2.0f;
        float _rndx_mie_norm_8338 = (((1.0f - _rndx_mie_g2_8338) * 3.0f) / ((_rndx_mie_g2_8338 + 2.0f) * 2.0f)) * 0.07957747f;
        _8346 = (_8326 / exp2(log2(_rndx_mie_g2p1_8338 - (_rndx_mie_g2x_8338 * _8261)) * 1.5f)) * _rndx_mie_norm_8338;
      } else {
        _8346 = (_8326 / exp2(log2(_8337 - (_8338 * _8261)) * 1.5f)) * _8345;
      }
      // RenoDX: <<< [Patch: DawnDuskImprovements]
      // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
      _8351 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_8306, _8304, _8311), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
      _8356 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_8306, _8304, _8311), 0.0f);
      _8360 = _8246 + (_249 * _126);
      _8366 = sqrt(((_8230 * _8230) + (_8229 * _8229)) + (_8360 * _8360));
      _8367 = _8229 / _8366;
      _8368 = _8360 / _8366;
      _8369 = _8230 / _8366;
      _8372 = dot(float3(_8367, _8368, _8369), float3(_125, _126, _127));
      _8375 = min(max(max((_8366 - _earthRadius), 0.01f), 16.0f), _8264);
      _8382 = max(_8375, 0.0f);
      _8388 = (-0.0f - sqrt((_8382 + _8275) * _8382)) / (_8382 + _earthRadius);
      _8389 = (_8372 > _8388);
      if (_8389) {
        _8411 = ((exp2(log2(saturate((_8372 - _8388) / (1.0f - _8388))) * 0.2f) * 0.4921875f) + 0.50390625f);
      } else {
        _8411 = ((exp2(log2(saturate((_8388 - _8372) / (_8388 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
      }
      _8413 = (exp2(log2(saturate((_8375 + -16.0f) / _8268)) * 0.5f) * 0.96875f) + 0.015625f;
      _8418 = (1.0f - exp2(-1.1541561f - (dot(float3(_8367, _8368, _8369), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z)) * 4.039546f))) * 1.0280913f;
      // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
      _8419 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_8413, _8411, _8418), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
      _8423 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_8413, _8411, _8418), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
      _8433 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_8413, _8411, _8418), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
      _8437 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_8413, _8411, _8418), 0.0f);
      _8450 = dot(float3(_8238, _8247, _8239), float3(_125, _126, _127));
      _8451 = _8450 / _8253;
      _8452 = _8234 - _249;
      _8453 = _8452 * _125;
      _8454 = _8452 * _126;
      _8455 = _8452 * _127;
      _8461 = sqrt(((_8453 * _8453) + (_8454 * _8454)) + (_8455 * _8455));
      _8468 = sqrt((0.5f / _rayleighScaledHeight) * _8253);
      _8469 = sqrt((0.5f / _mieScaledHeight) * _8253);
      _8471 = (_8461 + _8450) / _8253;
      _8472 = _8468 * _8451;
      _8473 = _8471 * _8468;
      _8474 = _8469 * _8451;
      _8475 = _8471 * _8469;
      _8496 = (float)((int)((int)((int)(uint)((int)(_8472 > 0.0f))) - (int)((int)(uint)((int)(_8472 < 0.0f)))));
      _8497 = (float)((int)((int)((int)(uint)((int)(_8473 > 0.0f))) - (int)((int)(uint)((int)(_8473 < 0.0f)))));
      _8498 = (float)((int)((int)((int)(uint)((int)(_8474 > 0.0f))) - (int)((int)(uint)((int)(_8474 < 0.0f)))));
      _8499 = (float)((int)((int)((int)(uint)((int)(_8475 > 0.0f))) - (int)((int)(uint)((int)(_8475 < 0.0f)))));
      _8500 = _8472 * _8472;
      _8501 = _8474 * _8474;
      _8502 = (_8497 > _8496);
      if (_8502) {
        _8507 = exp2(_8500 * 1.442695f);
      } else {
        _8507 = 0.0f;
      }
      _8508 = (_8499 > _8498);
      if (_8508) {
        _8513 = exp2(_8501 * 1.442695f);
      } else {
        _8513 = 0.0f;
      }
      _8544 = -0.0f - _8461;
      _8550 = ((_8461 / (_8253 * 2.0f)) + _8451) * 1.442695f;
      _8557 = _8253 * 6.2831f;
      _8562 = _earthRadius - _8253;
      _8569 = exp2((_8562 / _rayleighScaledHeight) * 1.442695f) * sqrt(_rayleighScaledHeight * _8557);
      _8570 = dot(float2((_8496 / (sqrt((_8500 * 1.52f) + 4.0f) + (abs(_8472) * 2.3193f))), (exp2(_8550 * (_8544 / _rayleighScaledHeight)) * (_8497 / (sqrt(((_8473 * _8473) * 1.52f) + 4.0f) + (abs(_8473) * 2.3193f))))), float2(1.0f, -1.0f));
      _8571 = dot(float2((_8498 / (sqrt((_8501 * 1.52f) + 4.0f) + (abs(_8474) * 2.3193f))), (exp2(_8550 * (_8544 / _mieScaledHeight)) * (_8499 / (sqrt(((_8475 * _8475) * 1.52f) + 4.0f) + (abs(_8475) * 2.3193f))))), float2(1.0f, -1.0f));
      _8574 = (_8570 + _8507) * _8569;
      _8594 = ((_mieAerosolAbsorption + 1.0f) * _mieAerosolDensity) * ((sqrt(_mieScaledHeight * _8557) * 2e-05f) * exp2((_8562 / _mieScaledHeight) * 1.442695f));
      _8595 = _8594 * (_8571 + _8513);
      // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
      // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
      _8600 = (((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 16) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_1);
      _8603 = (((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 8) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_2);
      _8606 = (((float)((uint)((uint)(_rayleighScatteringColor & 255)))) * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_3);
      // RenoDX: <<< [Patch: SkySpectralOzone]
      _8612 = exp2(((_8600 * _8574) + _8595) * -1.442695f);
      _8613 = exp2(((_8603 * _8574) + _8595) * -1.442695f);
      _8614 = exp2(((_8606 * _8574) + _8595) * -1.442695f);
      _8638 = dot(float3(_125, _126, _127), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z));
      if (_8282) {
        _8660 = ((exp2(log2(saturate((_8259 - _8281) / (1.0f - _8281))) * 0.2f) * 0.4921875f) + 0.50390625f);
      } else {
        _8660 = ((exp2(log2(saturate((_8281 - _8259) / (_8281 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
      }
      _8665 = (1.0f - exp2(-1.1541561f - (dot(float3(_8254, _8255, _8256), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z)) * 4.039546f))) * 1.0280913f;
      // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
      _8666 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_8306, _8660, _8665), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
      _8670 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_8306, _8660, _8665), 0.0f);
      _8675 = (_8638 * _8638) + 1.0f;
      _8676 = _8675 * 0.059683103f;
      _8686 = (_8675 / exp2(log2(_8337 - (_8338 * _8638)) * 1.5f)) * _8345;
      // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
      _8690 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_8306, _8660, _8665), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
      _8694 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_8306, _8660, _8665), 0.0f);
      if (_8389) {
        _8720 = ((exp2(log2(saturate((_8372 - _8388) / (1.0f - _8388))) * 0.2f) * 0.4921875f) + 0.50390625f);
      } else {
        _8720 = ((exp2(log2(saturate((_8388 - _8372) / (_8388 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
      }
      _8725 = (1.0f - exp2(-1.1541561f - (dot(float3(_8367, _8368, _8369), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z)) * 4.039546f))) * 1.0280913f;
      // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
      _8726 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_8413, _8720, _8725), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
      _8730 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_8413, _8720, _8725), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
      _8740 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_8413, _8720, _8725), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
      _8744 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_8413, _8720, _8725), 0.0f);
      if (_8502) {
        _8761 = exp2(_8500 * 1.442695f);
      } else {
        _8761 = 0.0f;
      }
      if (_8508) {
        _8766 = exp2(_8501 * 1.442695f);
      } else {
        _8766 = 0.0f;
      }
      _8769 = (_8761 + _8570) * _8569;
      _8770 = _8594 * (_8766 + _8571);
      _8802 = _8612;
      _8803 = _8613;
      _8804 = _8614;
      _8805 = max(0.0f, (((((_8346 * _8319.x) + (_8314.x * _8327)) + _8351.x) + _8356.x) - (_8612 * ((((_8423.x * _8346) + (_8419.x * _8327)) + _8433.x) + _8437.x))));
      _8806 = max(0.0f, (((((_8346 * _8319.y) + (_8314.y * _8327)) + _8351.y) + _8356.y) - (_8613 * ((((_8423.y * _8346) + (_8419.y * _8327)) + _8433.y) + _8437.y))));
      _8807 = max(0.0f, (((((_8346 * _8319.z) + (_8314.z * _8327)) + _8351.z) + _8356.z) - (_8614 * ((((_8423.z * _8346) + (_8419.z * _8327)) + _8433.z) + _8437.z))));
      _8808 = max(0.0f, (((((_8686 * _8670.x) + (_8666.x * _8676)) + _8690.x) + _8694.x) - (exp2((_8770 + (_8769 * _8600)) * -1.442695f) * ((((_8730.x * _8686) + (_8726.x * _8676)) + _8740.x) + _8744.x))));
      _8809 = max(0.0f, (((((_8686 * _8670.y) + (_8666.y * _8676)) + _8690.y) + _8694.y) - (exp2((_8770 + (_8769 * _8603)) * -1.442695f) * ((((_8730.y * _8686) + (_8726.y * _8676)) + _8740.y) + _8744.y))));
      _8810 = max(0.0f, (((((_8686 * _8670.z) + (_8666.z * _8676)) + _8690.z) + _8694.z) - (exp2((_8770 + (_8769 * _8606)) * -1.442695f) * ((((_8730.z * _8686) + (_8726.z * _8676)) + _8740.z) + _8744.z))));
    } else {
      _8802 = _8215;
      _8803 = _8216;
      _8804 = _8217;
      _8805 = _8218;
      _8806 = _8219;
      _8807 = _8220;
      _8808 = _8221;
      _8809 = _8222;
      _8810 = _8223;
    }
    _8844 = ((_cloudScatteringCoefficient / _distanceScale) * (_8208 + _8207)) + (((_8206 * 2e-05f) * _mieAerosolDensity) * (_mieAerosolAbsorption + 1.0f));
    // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
    // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
    _8855 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 16) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_1)) * _8205) + _8844) * -1.442695f);
    _8856 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 8) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_2)) * _8205) + _8844) * -1.442695f);
    _8857 = exp2((_8844 + (((_ozoneRatio * SKY_OZONE_3) + (((float)((uint)((uint)(_rayleighScatteringColor & 255)))) * 1.9607843e-07f)) * _8205)) * -1.442695f);
    // RenoDX: <<< [Patch: SkySpectralOzone]
    _8876 = (((_8805 * _precomputedAmbient7.y) * _8855) + _8209) + (((_8855 * _8808) + _8212) * _precomputedAmbient7.w);
    _8877 = (((_8806 * _precomputedAmbient7.y) * _8856) + _8210) + (((_8856 * _8809) + _8213) * _precomputedAmbient7.w);
    _8878 = (((_8807 * _precomputedAmbient7.y) * _8857) + _8211) + (((_8857 * _8810) + _8214) * _precomputedAmbient7.w);
    _8879 = _8855 * _8802;
    _8880 = _8856 * _8803;
    _8881 = _8857 * _8804;
    _8916 = _viewPos.y + (_126 * _124);
    _8925 = (_waterDepthFieldSize.x + -1.0f) * 0.5f;
    _8928 = 1.0f - _waterDepthMinMax.z;
    if ((_8925 > -0.0f) && (_8928 < 0.0f)) {
      // [sem: _3__36__0__0__g_waterDepthBottom_sampleLod]
      _8935 = __3__36__0__0__g_waterDepthBottom.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(0.5f, 0.5f), 0.0f);
      _8947 = _waterDepthMinMax.y - _waterDepthMinMax.x;
      _8949 = (_viewPos.y + _waterDepthMinMax.z) - _waterDepthMinMax.x;
      if (((_waterDepthDetailFieldSize.x * 0.5f) > 0.0f) && ((_waterDepthDetailFieldSize.z * 0.5f) > 0.0f)) {
        _8959 = ((__3__36__0__0__g_waterDepthTopDetail.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(0.5f, 0.5f), 0.0f)).x);
      } else {
        _8959 = ((__3__36__0__0__g_waterDepthTop.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(0.5f, 0.5f), 0.0f)).x);
      }
      _8965 = select((_8959 < 1.0f), (_8949 - (_8959 * _8947)), -10000.0f);
      _8967 = select((_8935.x < 1.0f), (_8949 - (_8947 * _8935.x)), -10000.0f);
      // [sem: _3__36__0__0__g_airPocketDepthTop_sampleLod]
      _8970 = __3__36__0__0__g_airPocketDepthTop.SampleLevel(__0__4__0__0__g_staticBilinearBlackBorder, float2(0.5f, 0.5f), 0.0f);
      // [sem: _3__36__0__0__g_airPocketDepthBottom_sampleLod]
      _8973 = __3__36__0__0__g_airPocketDepthBottom.SampleLevel(__0__4__0__0__g_staticBilinearBlackBorder, float2(0.5f, 0.5f), 0.0f);
      _8980 = select((_8970.x < 1.0f), (_8949 - (_8970.x * _8947)), -10000.0f);
      _8982 = select((_8973.x < 1.0f), (_8949 - (_8973.x * _8947)), -10000.0f);
      if (((_viewPos.y >= _8967) && (_viewPos.y < _8965)) && ((_viewPos.y > _8980) || (_viewPos.y < _8982))) {
        _8995 = select((_8982 < _8967), 0.0f, 1.0f) * select((_8965 < _8980), 0.0f, 1.0f);
        _9008 = (_8995 * ((_8982 - _8965) + ((_8965 - _8982) * select((_viewPos.y < _8980), 0.0f, 1.0f)))) + _8965;
        _9016 = true;
        _9017 = ((_viewPos.y - _9008) - (((select((_8965 < _8982), 0.0f, 1.0f) * select((_8980 < _8965), 0.0f, 1.0f)) * (1.0f - _8995)) * (_8982 - _9008)));
      } else {
        _9016 = false;
        _9017 = 0.0f;
      }
    } else {
      _9016 = false;
      _9017 = 0.0f;
    }
    if (_9016) {
      _9019 = (_viewPos.x + (_125 * _124)) - _viewPos.x;
      _9021 = (_viewPos.z + (_127 * _124)) - _viewPos.z;
      _9022 = abs(_9019);
      _9024 = abs(_9021);
      if ((((_9022 - _8925) < 0.0f) && ((abs(_8916 - _viewPos.y) + _8928) < 0.0f)) && ((_9024 - _8925) < 0.0f)) {
        _9037 = _waterDepthFieldSize.w * _9021;
        _9038 = (_waterDepthFieldSize.z * _9019) + 0.5f;
        _9039 = _9037 + 0.5f;
        if (!((_9039 >= 1.0f) || ((_9039 <= 0.0f) || ((_9038 <= 0.0f) || (_9038 >= 1.0f))))) {
          _9048 = 0.5f - _9037;
          // [sem: _3__36__0__0__g_waterDepthBottom_sampleLod]
          _9051 = __3__36__0__0__g_waterDepthBottom.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_9038, _9048), 0.0f);
          _9063 = _waterDepthMinMax.y - _waterDepthMinMax.x;
          _9065 = (_viewPos.y + _waterDepthMinMax.z) - _waterDepthMinMax.x;
          if ((_9022 < (_waterDepthDetailFieldSize.x * 0.5f)) && (_9024 < (_waterDepthDetailFieldSize.z * 0.5f))) {
            _9080 = ((__3__36__0__0__g_waterDepthTopDetail.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_waterDepthDetailFieldSize.z * _9019) + 0.5f), (0.5f - (_waterDepthDetailFieldSize.w * _9021))), 0.0f)).x);
          } else {
            _9080 = ((__3__36__0__0__g_waterDepthTop.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_9038, _9048), 0.0f)).x);
          }
          _9086 = select((_9080 < 1.0f), (_9065 - (_9080 * _9063)), -10000.0f);
          _9088 = select((_9051.x < 1.0f), (_9065 - (_9063 * _9051.x)), -10000.0f);
          // [sem: _3__36__0__0__g_airPocketDepthTop_sampleLod]
          _9091 = __3__36__0__0__g_airPocketDepthTop.SampleLevel(__0__4__0__0__g_staticBilinearBlackBorder, float2(_9038, _9048), 0.0f);
          // [sem: _3__36__0__0__g_airPocketDepthBottom_sampleLod]
          _9094 = __3__36__0__0__g_airPocketDepthBottom.SampleLevel(__0__4__0__0__g_staticBilinearBlackBorder, float2(_9038, _9048), 0.0f);
          _9101 = select((_9091.x < 1.0f), (_9065 - (_9091.x * _9063)), -10000.0f);
          _9103 = select((_9094.x < 1.0f), (_9065 - (_9094.x * _9063)), -10000.0f);
          if (((_8916 >= _9088) && (_8916 < _9086)) && ((_8916 > _9101) || (_8916 < _9103))) {
            _9116 = select((_9103 < _9088), 0.0f, 1.0f) * select((_9086 < _9101), 0.0f, 1.0f);
            _9129 = (_9116 * ((_9103 - _9086) + ((_9086 - _9103) * select((_8916 < _9101), 0.0f, 1.0f)))) + _9086;
            _9137 = true;
            _9138 = ((_8916 - _9129) - (((select((_9086 < _9103), 0.0f, 1.0f) * select((_9101 < _9086), 0.0f, 1.0f)) * (1.0f - _9116)) * (_9103 - _9129)));
          } else {
            _9137 = false;
            _9138 = 0.0f;
          }
        } else {
          _9137 = false;
          _9138 = 0.0f;
        }
      } else {
        _9137 = false;
        _9138 = 0.0f;
      }
      _9145 = saturate(max(0.0f, select(_9137, (-0.0f - _9138), ((_viewPos.y - _8916) - _9017))) * 2.0f);  // [sem: expr_sat]
      _9154 = (((1.0f - ((_9145 * _9145) * (3.0f - (_9145 * 2.0f)))) * 0.98f) + 0.02f);
    } else {
      _9154 = 1.0f;
    }
    _9159 = (((_8880 * 0.33951f) + (_8879 * 0.61312f)) + (_8881 * 0.04737f));
    _9160 = (((_8880 * 0.91636f) + (_8879 * 0.0702f)) + (_8881 * 0.01345f));
    _9161 = (((_8880 * 0.10958f) + (_8879 * 0.02062f)) + (_8881 * 0.8698f));
    // RenoDX: >>> [Patch: SpectralAerialPerspective] [Version: 1.16.00]
    // Description: Converts the aerial-perspective in-scatter this dome writes to
    //              g_texSkyInscatterUAV with the spectral matrix instead of the vanilla RGB matrix.
    //              The combined lanes _8876/_8877/_8878 mix two things: the precomputed-LUT aerial
    //              term (sun _8805.._8807 and moon _8808.._8810, already clamped at zero upstream)
    //              scaled by the segment transmittances _8855/_8856/_8857, which is per-wavelength
    //              radiance at 680/550/440 nm and takes SKY_SPEC_DOT; and the ray-march accumulator
    //              (sun _8209.._8211, moon _8212.._8214), which is already working space and which
    //              the native code converts a second time here. Splitting the two lets the
    //              accumulator keep SKY_VAN_DOT so that second conversion is reproduced exactly,
    //              while only the LUT term changes matrix. The max(0, ...) clamps upstream are
    //              untouched, the split is an exact re-association of the native sum, and the
    //              extinction write above stays on the vanilla matrix permanently because a
    //              transmittance needs rows summing to one.
    float _rndx_aerial_680 = ((_8805 * _precomputedAmbient7.y) * _8855) + ((_8855 * _8808) * _precomputedAmbient7.w);
    float _rndx_aerial_550 = ((_8806 * _precomputedAmbient7.y) * _8856) + ((_8856 * _8809) * _precomputedAmbient7.w);
    float _rndx_aerial_440 = ((_8807 * _precomputedAmbient7.y) * _8857) + ((_8857 * _8810) * _precomputedAmbient7.w);
    float _rndx_march_row0 = _8209 + (_8212 * _precomputedAmbient7.w);
    float _rndx_march_row1 = _8210 + (_8213 * _precomputedAmbient7.w);
    float _rndx_march_row2 = _8211 + (_8214 * _precomputedAmbient7.w);
    _9162 = SPECTRAL_AERIAL_PERSPECTIVE
      ? (_9154 * (SKY_SPEC_DOT(0, _rndx_aerial_680, _rndx_aerial_550, _rndx_aerial_440) + SKY_VAN_DOT(0, _rndx_march_row0, _rndx_march_row1, _rndx_march_row2)))
      : (_9154 * (((_8877 * 0.33951f) + (_8876 * 0.61312f)) + (_8878 * 0.04737f)));
    _9163 = SPECTRAL_AERIAL_PERSPECTIVE
      ? (_9154 * (SKY_SPEC_DOT(1, _rndx_aerial_680, _rndx_aerial_550, _rndx_aerial_440) + SKY_VAN_DOT(1, _rndx_march_row0, _rndx_march_row1, _rndx_march_row2)))
      : (_9154 * (((_8877 * 0.91636f) + (_8876 * 0.0702f)) + (_8878 * 0.01345f)));
    _9164 = SPECTRAL_AERIAL_PERSPECTIVE
      ? (_9154 * (SKY_SPEC_DOT(2, _rndx_aerial_680, _rndx_aerial_550, _rndx_aerial_440) + SKY_VAN_DOT(2, _rndx_march_row0, _rndx_march_row1, _rndx_march_row2)))
      : (_9154 * (((_8877 * 0.10958f) + (_8876 * 0.02062f)) + (_8878 * 0.8698f)));
    // RenoDX: <<< [Patch: SpectralAerialPerspective]
  } else {
    _9159 = 1.0f;
    _9160 = 1.0f;
    _9161 = 1.0f;
    _9162 = 0.0f;
    _9163 = 0.0f;
    _9164 = 0.0f;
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
  float3 _inscatterBias = InscatterColorBias(_viewSunDot, _dawnDuskFactor, float3(_9159, _9160, _9161));
  _9162 *= _inscatterBias.x;
  _9163 *= _inscatterBias.y;
  _9164 *= _inscatterBias.z;
  // RenoDX: <<< [Patch: DawnDuskImprovements]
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
    _9162 *= _nightSkyAtten;
    _9163 *= _nightSkyAtten;
    _9164 *= _nightSkyAtten;
  }
  // RenoDX: <<< [Patch: NightSkyAttenuation]
  __3__38__0__1__g_texSkyInscatterUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = float4(_9162, _9163, _9164, _72.x);
  __3__38__0__1__g_texSkyExtinctionUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = float4(_9159, _9160, _9161, 0.0f);
}
