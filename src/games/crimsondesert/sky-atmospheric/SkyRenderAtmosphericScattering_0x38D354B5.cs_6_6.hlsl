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
  float4 _scatteringTint;
};

struct HeightFogDensityVolume {
  column_major float4x4 _relativeWorldToLocal;
  float4 _fogParameter;
  float4 _maskParameter;
  float4 _shapeParameter;
  float4 _scatteringTint;
};


Texture2D<float> __3__36__0__0__g_waterDepthTop : register(t11, space36);

Texture2D<float> __3__36__0__0__g_waterDepthTopDetail : register(t12, space36);

Texture2D<float> __3__36__0__0__g_waterDepthBottom : register(t35, space36);

Texture2D<float> __3__36__0__0__g_airPocketDepthTop : register(t36, space36);

Texture2D<float> __3__36__0__0__g_airPocketDepthBottom : register(t13, space36);

Texture2D<float4> __3__36__0__0__g_climateTex2 : register(t1, space36);

Texture2D<float4> __3__36__0__0__g_terrainShadowDepth : register(t46, space36);

Texture2DArray<float4> __3__36__0__0__g_shadowDepthArray : register(t90, space36);

Texture2D<float2> __3__36__0__0__g_texNetDensity : register(t40, space36);

Texture3D<float> __3__36__0__0__g_texCloudVolumeShadow : register(t78, space36);

StructuredBuffer<CloudDensityVolume> __3__37__0__0__g_cloudDensityVolumes : register(t6, space37);

Texture3D<float2> __3__36__0__0__g_texCloudDensityVolumeShadow : register(t61, space36);

Texture3D<float> __3__36__0__0__g_texCloudDensityVolumeOccupancy : register(t62, space36);

Texture3D<float> __3__36__0__0__g_texCloudBase : register(t63, space36);

Texture3D<float> __3__36__0__0__g_texCloudDetail : register(t64, space36);

Texture2D<float4> __3__36__0__0__g_texCirrus : register(t6, space36);

Texture3D<float4> __3__36__0__0__g_texPrecomputedLUTSingleRayleigh : register(t65, space36);

Texture3D<float4> __3__36__0__0__g_texPrecomputedLUTSingleMie : register(t66, space36);

Texture3D<float4> __3__36__0__0__g_texPrecomputedLUTMulti : register(t67, space36);

Texture3D<float4> __3__36__0__0__g_texPrecomputedLUTMultiGatherAccum : register(t70, space36);

Texture3D<float4> __3__36__0__0__g_texPrecomputedLUTMultiMie : register(t71, space36);

StructuredBuffer<HeightFogDensityVolume> __3__37__0__0__g_heightFogDensityVolumes : register(t7, space37);

Texture2D<float> __3__36__0__0__g_depthHalf : register(t26, space36);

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
  uint _sceneVisibilityLayerMask;
  float _sceneConstantDummy;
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

cbuffer __3__35__0__0__WaterConstantBuffer : register(b17, space35) {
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
  float4 _airPocketDepthFieldSize : packoffset(c042.x);
  float4 _airPocketDepthMinMax : packoffset(c043.x);
  column_major float4x4 _airPocketDepthViewProjRelative : packoffset(c044.x);
  column_major float4x4 _airPocketDepthViewProjRelativeInv : packoffset(c048.x);
  float4 _airPocketDepthFrustumPlanes[6] : packoffset(c052.x);
  float4 _ripplePivot : packoffset(c058.x);
  float4 _rippleFieldSize : packoffset(c059.x);
  float4 _rippleFieldTextureSize : packoffset(c060.x);
  float4 _shallowWaterPivot : packoffset(c061.x);
  float4 _shallowWaterFieldSize : packoffset(c062.x);
  float4 _shallowWaterFieldTextureSize : packoffset(c063.x);
  uint _isAirPocketRendered : packoffset(c064.x);
  float3 _waterPadding : packoffset(c064.y);
};

cbuffer __3__35__0__0__WeatherConstantBuffer : register(b16, space35) {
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

cbuffer __3__35__0__0__ExposureConstantBuffer : register(b15, space35) {
  float4 _exposure0 : packoffset(c000.x);
  float4 _exposure1 : packoffset(c001.x);
  float4 _exposure2 : packoffset(c002.x);
  float4 _exposure3 : packoffset(c003.x);
  float4 _exposure4 : packoffset(c004.x);
};

cbuffer __3__35__0__0__AtmosphereConstantBuffer : register(b13, space35) {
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

cbuffer __3__35__0__0__PrecomputedAmbientConstantBuffer : register(b18, space35) {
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

cbuffer __3__35__0__0__HeightFogDensityVolumeConstantBuffer : register(b25, space35) {
  uint4 _heightFogDensityVolumeInfo : packoffset(c000.x);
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

SamplerState __0__4__0__0__g_staticPointBlackBorder : register(s11, space4);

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
  int _60;
  uint _65;
  uint _66;
  float _67;
  float _68;
  float _79;
  float _84;
  float _85;
  float _86;
  float _122;
  float _123;
  float _124;
  float _125;
  float _131;
  float _132;
  float _133;
  float _134;
  float _139;
  float _147;
  bool _148;
  float _162;
  float _163;
  float _164;
  float _166;
  float _167;
  float _170;
  float _171;
  float _173;
  float _181;
  float _201;
  int _278;
  float _279;
  float _280;
  int _281;
  float _421;
  float _422;
  bool _452;
  float _453;
  float _454;
  float _461;
  float _462;
  int _463;
  float _467;
  float _468;
  int _469;
  float _471;
  float _472;
  int _473;
  int _488;
  float _489;
  float _490;
  int _491;
  float _593;
  float _594;
  int _595;
  float _599;
  float _600;
  int _601;
  float _603;
  float _604;
  int _605;
  int _616;
  float _617;
  float _618;
  float _619;
  float _620;
  float _621;
  float _622;
  float _623;
  float _624;
  float _625;
  float _626;
  float _627;
  int _628;
  int _629;
  float _630;
  float _845;
  float _857;
  float _873;
  int _874;
  float _1029;
  float _1030;
  float _1152;
  float _1153;
  float _1154;
  float _1155;
  float _1156;
  float _1157;
  float _1158;
  float _1163;
  float _1164;
  float _1165;
  float _1166;
  float _1178;
  float _1179;
  float _1180;
  float _1181;
  float _1182;
  float _1183;
  float _1184;
  float _1209;
  float _1242;
  float _1250;
  float _1268;
  float _1272;
  float _1275;
  bool _1305;
  float _1382;
  float _1396;
  float _1397;
  float _1398;
  float _1461;
  float _1462;
  float _1463;
  float _1464;
  int _1465;
  float _1519;
  float _1520;
  float _1521;
  float _1522;
  int _1523;
  int _1524;
  float _1536;
  float _1583;
  float _1589;
  float _1728;
  float _1738;
  float _1747;
  float _1748;
  float _1749;
  float _1750;
  int _1751;
  float _1909;
  float _1910;
  float _2032;
  float _2033;
  float _2034;
  float _2035;
  float _2036;
  float _2037;
  float _2038;
  float _2043;
  float _2044;
  float _2045;
  float _2046;
  float _2058;
  float _2059;
  float _2060;
  float _2061;
  float _2062;
  float _2063;
  float _2064;
  float _2089;
  float _2122;
  float _2130;
  float _2178;
  float _2189;
  float _2190;
  float _2191;
  float _2192;
  float _2196;
  float _2197;
  float _2198;
  float _2199;
  float _2207;
  float _2208;
  float _2209;
  float _2212;
  float _2213;
  float _2214;
  float _2215;
  float _2230;
  float _2231;
  float _2232;
  float _2299;
  float _2300;
  float _2301;
  float _2302;
  float _2303;
  float _2304;
  float _2305;
  float _2306;
  int _2307;
  float _2408;
  float _2418;
  float _2438;
  float _2439;
  float _2440;
  float _2441;
  float _2442;
  float _2443;
  float _2444;
  float _2445;
  float _2449;
  float _2450;
  float _2451;
  float _2452;
  float _2453;
  float _2454;
  float _2455;
  float _2456;
  float _2469;
  float _2470;
  float _2471;
  float _2472;
  float _2473;
  float _2474;
  float _2475;
  float _2476;
  float _2545;
  float _2546;
  float _2547;
  float _2569;
  float _2570;
  float _2571;
  float _2596;
  float _2597;
  float _2598;
  int _2642;
  float _2652;
  float _2653;
  int _2654;
  float _2719;
  float _2720;
  float _2724;
  float _2725;
  float _2755;
  int _2767;
  float _2768;
  float _2769;
  int _2770;
  float _2910;
  float _2911;
  bool _2941;
  float _2942;
  float _2943;
  float _2950;
  float _2951;
  int _2952;
  float _2956;
  float _2957;
  int _2958;
  float _2960;
  float _2961;
  int _2962;
  float _2975;
  float _2976;
  float _2977;
  float _2978;
  float _2979;
  float _2980;
  float _2981;
  float _2982;
  float _2983;
  int _2984;
  float _3185;
  float _3186;
  float _3198;
  int _3199;
  float _3353;
  float _3354;
  float _3476;
  float _3477;
  float _3478;
  float _3479;
  float _3480;
  float _3481;
  float _3482;
  float _3487;
  float _3488;
  float _3489;
  float _3490;
  float _3502;
  float _3503;
  float _3504;
  float _3505;
  float _3506;
  float _3507;
  float _3508;
  float _3533;
  float _3566;
  float _3574;
  float _3623;
  float _3628;
  float _3632;
  float _3635;
  float _3655;
  float _3667;
  float _3839;
  float _3851;
  float _3860;
  int _3861;
  float _4014;
  float _4015;
  float _4137;
  float _4138;
  float _4139;
  float _4140;
  float _4141;
  float _4142;
  float _4143;
  float _4148;
  float _4149;
  float _4150;
  float _4151;
  float _4163;
  float _4164;
  float _4165;
  float _4166;
  float _4167;
  float _4168;
  float _4169;
  float _4194;
  float _4227;
  float _4235;
  float _4285;
  float _4290;
  float _4294;
  float _4297;
  float _4428;
  float _4438;
  float _4444;
  int _4445;
  float _4598;
  float _4599;
  float _4721;
  float _4722;
  float _4723;
  float _4724;
  float _4725;
  float _4726;
  float _4727;
  float _4732;
  float _4733;
  float _4734;
  float _4735;
  float _4747;
  float _4748;
  float _4749;
  float _4750;
  float _4751;
  float _4752;
  float _4753;
  float _4778;
  float _4811;
  float _4819;
  float _4869;
  float _4874;
  float _4878;
  float _4881;
  float _4888;
  float _4889;
  float _4934;
  float _4962;
  float _4963;
  float _4964;
  float _4976;
  float _4977;
  float _4978;
  float _4991;
  float _4992;
  float _4993;
  float _5313;
  float _5314;
  float _5315;
  float _5329;
  int _5330;
  int _5331;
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
  int _5343;
  int _5344;
  float _5371;
  float _5383;
  float _5432;
  float _5539;
  float _5554;
  float _5555;
  float _5556;
  float _5707;
  float _5719;
  float _5733;
  int _5734;
  float _5888;
  float _5889;
  float _6011;
  float _6012;
  float _6013;
  float _6014;
  float _6015;
  float _6016;
  float _6017;
  float _6022;
  float _6023;
  float _6024;
  float _6025;
  float _6037;
  float _6038;
  float _6039;
  float _6040;
  float _6041;
  float _6042;
  float _6043;
  float _6068;
  float _6101;
  float _6109;
  float _6157;
  float _6162;
  float _6166;
  float _6169;
  float _6246;
  float _6247;
  float _6248;
  float _6273;
  float _6274;
  float _6275;
  int _6320;
  float _6330;
  float _6331;
  int _6332;
  float _6397;
  float _6398;
  float _6402;
  float _6403;
  float _6433;
  int _6445;
  float _6446;
  float _6447;
  int _6448;
  float _6588;
  float _6589;
  bool _6619;
  float _6620;
  float _6621;
  float _6628;
  float _6629;
  int _6630;
  float _6634;
  float _6635;
  int _6636;
  float _6638;
  float _6639;
  int _6640;
  float _6653;
  float _6654;
  float _6655;
  float _6656;
  float _6657;
  float _6658;
  float _6659;
  float _6660;
  float _6661;
  int _6662;
  float _6863;
  float _6864;
  float _6876;
  int _6877;
  float _7031;
  float _7032;
  float _7154;
  float _7155;
  float _7156;
  float _7157;
  float _7158;
  float _7159;
  float _7160;
  float _7165;
  float _7166;
  float _7167;
  float _7168;
  float _7180;
  float _7181;
  float _7182;
  float _7183;
  float _7184;
  float _7185;
  float _7186;
  float _7211;
  float _7244;
  float _7252;
  float _7301;
  float _7306;
  float _7310;
  float _7313;
  float _7333;
  float _7345;
  float _7517;
  float _7529;
  float _7538;
  int _7539;
  float _7692;
  float _7693;
  float _7815;
  float _7816;
  float _7817;
  float _7818;
  float _7819;
  float _7820;
  float _7821;
  float _7826;
  float _7827;
  float _7828;
  float _7829;
  float _7841;
  float _7842;
  float _7843;
  float _7844;
  float _7845;
  float _7846;
  float _7847;
  float _7872;
  float _7905;
  float _7913;
  float _7963;
  float _7968;
  float _7972;
  float _7975;
  float _8106;
  float _8116;
  float _8122;
  int _8123;
  float _8276;
  float _8277;
  float _8399;
  float _8400;
  float _8401;
  float _8402;
  float _8403;
  float _8404;
  float _8405;
  float _8410;
  float _8411;
  float _8412;
  float _8413;
  float _8425;
  float _8426;
  float _8427;
  float _8428;
  float _8429;
  float _8430;
  float _8431;
  float _8456;
  float _8489;
  float _8497;
  float _8547;
  float _8552;
  float _8556;
  float _8559;
  float _8566;
  float _8567;
  float _8612;
  float _8629;
  float _8877;
  float _8878;
  float _8879;
  float _8880;
  float _8881;
  float _8882;
  float _8883;
  float _8884;
  float _8885;
  float _8886;
  float _8887;
  float _8889;
  float _8890;
  float _8891;
  float _8892;
  float _8893;
  float _8894;
  float _8895;
  float _8896;
  float _8897;
  float _8898;
  float _8899;
  float _8971;
  float _9078;
  float _9173;
  float _9179;
  float _9301;
  float _9302;
  float _9303;
  float _9304;
  float _9305;
  float _9306;
  float _9307;
  float _9308;
  float _9309;
  float _9310;
  float _9311;
  float _9312;
  float _9313;
  float _9314;
  float _9395;
  float _9502;
  float _9598;
  float _9604;
  float _9725;
  float _9726;
  float _9727;
  float _9728;
  float _9729;
  float _9730;
  float _9867;
  float _9903;
  float _9904;
  bool _9938;
  float _9939;
  float _10003;
  float _10046;
  float _10047;
  bool _10081;
  float _10082;
  float _10098;
  float _10103;
  float _10104;
  float _10105;
  float _10106;
  float _10107;
  float _10108;
  float _215;
  float _220;
  float _223;
  float _230;
  float _232;
  float _240;
  float _242;
  float _258;
  float _261;
  float _262;
  float _286;
  float _287;
  float _288;
  float _290;
  float _291;
  float _292;
  float _294;
  float _295;
  float _296;
  float _298;
  float _299;
  float _300;
  float _304;
  float _308;
  float _312;
  float _315;
  float _318;
  float _321;
  float _322;
  float _328;
  float _334;
  float _349;
  float _350;
  float _351;
  float _355;
  float _356;
  float _357;
  float _361;
  float _362;
  float _363;
  float _374;
  float _375;
  float _379;
  float _380;
  float _382;
  int _384;
  float _387;
  float _388;
  float _393;
  float _398;
  float _399;
  float _400;
  float _402;
  float _423;
  float _426;
  float _427;
  float _428;
  float _431;
  float _436;
  float _439;
  float _442;
  float _446;
  float _449;
  int _464;
  float _496;
  float _497;
  float _498;
  float _500;
  float _501;
  float _502;
  float _504;
  float _505;
  float _506;
  float _508;
  float _509;
  float _510;
  float _514;
  float _518;
  float _522;
  float _525;
  float _528;
  float _531;
  float _532;
  float _538;
  float _544;
  float _559;
  float _560;
  float _561;
  float _565;
  float _566;
  float _567;
  float _571;
  float _572;
  float _573;
  float _584;
  float _585;
  int _596;
  float _611;
  float _632;
  float _642;
  float _643;
  float _645;
  float _647;
  float _650;
  float _654;
  float _655;
  float _656;
  float4 _678;
  int _685;
  int _689;
  int _693;
  float _697;
  float _698;
  float _699;
  float _703;
  float _704;
  float _708;
  float _715;
  float _718;
  float _721;
  float _726;
  float _735;
  float _759;
  float _760;
  float _776;
  float _777;
  float _779;
  float _791;
  float _795;
  float _799;
  float _816;
  float _838;
  bool _847;
  int _862;
  bool _863;
  bool _869;
  float _883;
  float _884;
  float _885;
  float _887;
  float _888;
  float _889;
  float _891;
  float _892;
  float _893;
  float _895;
  float _896;
  float _897;
  float _901;
  float _905;
  float _909;
  float _911;
  float _917;
  float _921;
  float _924;
  float _927;
  float _932;
  float _961;
  float _966;
  float _967;
  float _969;
  float _970;
  float _971;
  float _972;
  float _974;
  float _975;
  int _977;
  int _978;
  float _980;
  float _981;
  float _982;
  float _983;
  float _985;
  float _986;
  float _987;
  float _988;
  float _990;
  float _991;
  float _992;
  float _994;
  float _995;
  float _996;
  float _998;
  float _999;
  float _1000;
  float _1001;
  float _1007;
  float _1031;
  float _1032;
  float _1045;
  float _1049;
  float _1050;
  bool _1051;
  bool _1052;
  float _1056;
  float _1062;
  float _1065;
  float _1067;
  bool _1070;
  bool _1071;
  bool _1072;
  bool _1073;
  float _1083;
  float _1084;
  float _1095;
  float _1097;
  float _1098;
  float _1099;
  float _1104;
  float _1113;
  float _1116;
  float _1117;
  float _1118;
  float _1129;
  float _1131;
  float _1135;
  float _1142;
  float _1143;
  float _1144;
  float _1147;
  float _1150;
  float _1167;
  float _1168;
  float _1169;
  float _1187;
  float _1191;
  float _1214;
  bool _1217;
  bool _1218;
  bool _1219;
  bool _1220;
  float _1252;
  float _1258;
  int _1269;
  bool _1278;
  bool _1284;
  int _1286;
  uint _1289;
  float _1291;
  float _1314;
  float _1321;
  float _1322;
  float _1324;
  float _1325;
  float _1327;
  float _1328;
  float _1329;
  float _1330;
  float _1331;
  float _1334;
  float _1344;
  float _1352;
  float _1359;
  float4 _1391;
  float _1400;
  float _1401;
  float _1404;
  float _1411;
  float _1412;
  float _1413;
  float _1433;
  float _1437;
  float _1441;
  float _1442;
  float _1443;
  bool _1454;
  float _1470;
  float _1471;
  float _1472;
  float _1492;
  float _1496;
  float _1500;
  bool _1511;
  float _1556;
  float _1560;
  float _1564;
  float _1584;
  float _1594;
  float _1595;
  float _1604;
  float _1605;
  float _1608;
  float _1609;
  float _1613;
  float _1614;
  float _1615;
  float _1621;
  float _1645;
  float _1646;
  float _1662;
  float _1663;
  float _1665;
  float _1681;
  float _1685;
  float _1702;
  float _1721;
  float _1739;
  bool _1745;
  float _1760;
  float _1761;
  float _1762;
  float _1764;
  float _1765;
  float _1766;
  float _1768;
  float _1769;
  float _1770;
  float _1772;
  float _1773;
  float _1774;
  float _1778;
  float _1782;
  float _1786;
  float _1788;
  float _1794;
  float _1798;
  float _1801;
  float _1804;
  float _1809;
  float _1838;
  float _1839;
  float _1840;
  float _1842;
  float _1843;
  float _1844;
  float _1845;
  float _1847;
  float _1848;
  float _1849;
  float _1850;
  int _1852;
  int _1853;
  float _1855;
  float _1856;
  float _1857;
  float _1858;
  float _1860;
  float _1861;
  float _1862;
  float _1863;
  float _1865;
  float _1866;
  float _1867;
  float _1868;
  float _1870;
  float _1871;
  float _1872;
  float _1874;
  float _1875;
  float _1876;
  float _1877;
  float _1879;
  float _1880;
  float _1881;
  float _1887;
  float _1911;
  float _1912;
  float _1925;
  float _1929;
  float _1930;
  bool _1931;
  bool _1932;
  float _1936;
  float _1942;
  float _1945;
  float _1947;
  bool _1950;
  bool _1951;
  bool _1952;
  bool _1953;
  float _1963;
  float _1964;
  float _1975;
  float _1977;
  float _1978;
  float _1979;
  float _1984;
  float _1993;
  float _1996;
  float _1997;
  float _1998;
  float _2009;
  float _2011;
  float _2015;
  float _2022;
  float _2023;
  float _2024;
  float _2027;
  float _2030;
  float _2047;
  float _2048;
  float _2049;
  float _2067;
  float _2071;
  float _2094;
  bool _2097;
  bool _2098;
  bool _2099;
  bool _2100;
  float _2132;
  float _2138;
  float _2143;
  float _2150;
  float _2154;
  float _2180;
  int _2193;
  float _2202;
  float _2216;
  float _2225;
  float _2233;
  float _2235;
  float _2238;
  float _2244;
  float _2247;
  float _2248;
  float _2249;
  float _2250;
  float _2251;
  float _2277;
  float _2285;
  int _2293;
  float _2316;
  float _2317;
  float _2318;
  float _2320;
  float _2321;
  float _2322;
  float _2324;
  float _2325;
  float _2326;
  float _2328;
  float _2329;
  float _2330;
  float _2332;
  float _2333;
  float _2334;
  float _2335;
  float _2337;
  float _2339;
  float _2340;
  float _2342;
  float _2343;
  float _2344;
  float _2348;
  float _2352;
  float _2356;
  float _2358;
  float _2362;
  float _2363;
  float _2364;
  float _2365;
  float _2366;
  float _2367;
  float _2368;
  float _2379;
  float _2382;
  float _2383;
  float _2386;
  float _2388;
  float _2395;
  float _2405;
  float _2411;
  float _2419;
  int _2446;
  float _2459;
  float _2477;
  float _2479;
  float _2486;
  float _2487;
  float _2488;
  float _2503;
  float _2509;
  float _2517;
  float _2518;
  float _2521;
  float _2522;
  bool _2523;
  float _2549;
  float _2556;
  float _2557;
  float _2559;
  bool _2572;
  float _2581;
  float _2584;
  float _2590;
  float _2612;
  float _2617;
  float _2619;
  float _2621;
  float _2627;
  float _2630;
  float _2631;
  float _2635;
  float _2663;
  float _2664;
  float _2665;
  float _2667;
  float _2668;
  float _2669;
  float _2671;
  float _2672;
  float _2673;
  float _2675;
  float _2676;
  float _2677;
  float _2681;
  float _2685;
  float _2689;
  float2 _2713;
  int _2721;
  float _2734;
  float _2740;
  float _2775;
  float _2776;
  float _2777;
  float _2779;
  float _2780;
  float _2781;
  float _2783;
  float _2784;
  float _2785;
  float _2787;
  float _2788;
  float _2789;
  float _2793;
  float _2797;
  float _2801;
  float _2804;
  float _2807;
  float _2810;
  float _2811;
  float _2817;
  float _2823;
  float _2838;
  float _2839;
  float _2840;
  float _2844;
  float _2845;
  float _2846;
  float _2850;
  float _2851;
  float _2852;
  float _2863;
  float _2864;
  float _2868;
  float _2869;
  float _2871;
  int _2873;
  float _2876;
  float _2877;
  float _2882;
  float _2887;
  float _2888;
  float _2889;
  float _2891;
  float _2912;
  float _2915;
  float _2916;
  float _2917;
  float _2920;
  float _2925;
  float _2928;
  float _2931;
  float _2935;
  float _2938;
  int _2953;
  float _2963;
  float _2967;
  int _2988;
  float _2989;
  float _2993;
  float _2998;
  float _2999;
  float _3003;
  float _3004;
  float _3008;
  float _3014;
  float _3019;
  bool _3020;
  float _3036;
  float _3041;
  float _3043;
  float _3044;
  float _3050;
  float _3094;
  float _3095;
  float _3111;
  float _3112;
  float _3114;
  float _3126;
  float _3130;
  float _3134;
  float _3153;
  float _3169;
  float _3172;
  float _3173;
  int _3190;
  bool _3196;
  float _3208;
  float _3209;
  float _3210;
  float _3212;
  float _3213;
  float _3214;
  float _3216;
  float _3217;
  float _3218;
  float _3220;
  float _3221;
  float _3222;
  float _3226;
  float _3230;
  float _3234;
  float _3236;
  float _3242;
  float _3246;
  float _3249;
  float _3252;
  float _3257;
  float _3286;
  float _3287;
  float _3288;
  float _3290;
  float _3291;
  float _3292;
  float _3293;
  float _3295;
  float _3296;
  float _3297;
  float _3298;
  int _3300;
  int _3301;
  float _3303;
  float _3304;
  float _3305;
  float _3306;
  float _3308;
  float _3309;
  float _3310;
  float _3311;
  float _3313;
  float _3314;
  float _3315;
  float _3316;
  float _3318;
  float _3319;
  float _3320;
  float _3322;
  float _3323;
  float _3324;
  float _3325;
  float _3331;
  float _3355;
  float _3356;
  float _3369;
  float _3373;
  float _3374;
  bool _3375;
  bool _3376;
  float _3380;
  float _3386;
  float _3389;
  float _3391;
  bool _3394;
  bool _3395;
  bool _3396;
  bool _3397;
  float _3407;
  float _3408;
  float _3419;
  float _3421;
  float _3422;
  float _3423;
  float _3428;
  float _3437;
  float _3440;
  float _3441;
  float _3442;
  float _3453;
  float _3455;
  float _3459;
  float _3466;
  float _3467;
  float _3468;
  float _3471;
  float _3474;
  float _3491;
  float _3492;
  float _3493;
  float _3511;
  float _3515;
  float _3538;
  bool _3541;
  bool _3542;
  bool _3543;
  bool _3544;
  float _3576;
  float _3582;
  float _3587;
  float _3595;
  float _3599;
  int _3629;
  float _3637;
  float _3656;
  float _3657;
  float _3658;
  float _3659;
  float _3660;
  float _3661;
  float _3662;
  float _3663;
  int _3664;
  float4 _3697;
  int _3701;
  float _3702;
  float _3703;
  float _3704;
  float _3705;
  float _3709;
  float _3714;
  float _3717;
  float _3720;
  float _3721;
  float _3723;
  float _3729;
  float _3753;
  float _3754;
  float _3770;
  float _3771;
  float _3773;
  float _3785;
  float _3789;
  float _3793;
  float _3810;
  float _3832;
  bool _3841;
  bool _3855;
  bool _3858;
  float _3869;
  float _3870;
  float _3871;
  float _3873;
  float _3874;
  float _3875;
  float _3877;
  float _3878;
  float _3879;
  float _3881;
  float _3882;
  float _3883;
  float _3887;
  float _3891;
  float _3895;
  float _3897;
  float _3903;
  float _3907;
  float _3910;
  float _3913;
  float _3918;
  float _3947;
  float _3948;
  float _3949;
  float _3951;
  float _3952;
  float _3953;
  float _3954;
  float _3956;
  float _3957;
  float _3958;
  float _3959;
  int _3961;
  int _3962;
  float _3964;
  float _3965;
  float _3966;
  float _3967;
  float _3969;
  float _3970;
  float _3971;
  float _3972;
  float _3974;
  float _3975;
  float _3976;
  float _3977;
  float _3979;
  float _3980;
  float _3981;
  float _3983;
  float _3984;
  float _3985;
  float _3986;
  float _3992;
  float _4016;
  float _4017;
  float _4030;
  float _4034;
  float _4035;
  bool _4036;
  bool _4037;
  float _4041;
  float _4047;
  float _4050;
  float _4052;
  bool _4055;
  bool _4056;
  bool _4057;
  bool _4058;
  float _4068;
  float _4069;
  float _4080;
  float _4082;
  float _4083;
  float _4084;
  float _4089;
  float _4098;
  float _4101;
  float _4102;
  float _4103;
  float _4114;
  float _4116;
  float _4120;
  float _4127;
  float _4128;
  float _4129;
  float _4132;
  float _4135;
  float _4152;
  float _4153;
  float _4154;
  float _4172;
  float _4176;
  float _4199;
  bool _4202;
  bool _4203;
  bool _4204;
  bool _4205;
  float _4237;
  float _4243;
  float _4248;
  float _4257;
  float _4261;
  int _4291;
  float _4300;
  float _4301;
  float _4302;
  float _4306;
  float _4311;
  float _4318;
  float _4342;
  float _4343;
  float _4359;
  float _4360;
  float _4362;
  float _4374;
  float _4378;
  float _4382;
  float _4399;
  float _4421;
  bool _4442;
  float _4453;
  float _4454;
  float _4455;
  float _4457;
  float _4458;
  float _4459;
  float _4461;
  float _4462;
  float _4463;
  float _4465;
  float _4466;
  float _4467;
  float _4471;
  float _4475;
  float _4479;
  float _4481;
  float _4487;
  float _4491;
  float _4494;
  float _4497;
  float _4502;
  float _4531;
  float _4532;
  float _4533;
  float _4535;
  float _4536;
  float _4537;
  float _4538;
  float _4540;
  float _4541;
  float _4542;
  float _4543;
  int _4545;
  int _4546;
  float _4548;
  float _4549;
  float _4550;
  float _4551;
  float _4553;
  float _4554;
  float _4555;
  float _4556;
  float _4558;
  float _4559;
  float _4560;
  float _4561;
  float _4563;
  float _4564;
  float _4565;
  float _4567;
  float _4568;
  float _4569;
  float _4570;
  float _4576;
  float _4600;
  float _4601;
  float _4614;
  float _4618;
  float _4619;
  bool _4620;
  bool _4621;
  float _4625;
  float _4631;
  float _4634;
  float _4636;
  bool _4639;
  bool _4640;
  bool _4641;
  bool _4642;
  float _4652;
  float _4653;
  float _4664;
  float _4666;
  float _4667;
  float _4668;
  float _4673;
  float _4682;
  float _4685;
  float _4686;
  float _4687;
  float _4698;
  float _4700;
  float _4704;
  float _4711;
  float _4712;
  float _4713;
  float _4716;
  float _4719;
  float _4736;
  float _4737;
  float _4738;
  float _4756;
  float _4760;
  float _4783;
  bool _4786;
  bool _4787;
  bool _4788;
  bool _4789;
  float _4821;
  float _4827;
  float _4832;
  float _4841;
  float _4845;
  int _4875;
  float _4890;
  float _4894;
  float _4902;
  float _4911;
  float2 _4939;
  bool _4949;
  float _4951;
  float _4965;
  float _4971;
  float _4980;
  float _4998;
  float _5003;
  float _5004;
  float _5005;
  float _5006;
  float _5007;
  float _5008;
  float _5015;
  float _5018;
  float _5020;
  float _5027;
  float _5028;
  float _5029;
  float _5038;
  float _5040;
  float _5041;
  float _5042;
  float _5044;
  float _5045;
  float _5047;
  float _5048;
  float _5053;
  float _5054;
  float _5055;
  float _5068;
  float _5069;
  float _5070;
  float _5071;
  float _5072;
  float _5073;
  float _5074;
  float _5075;
  float _5076;
  float _5077;
  float _5084;
  float _5088;
  float _5090;
  float _5092;
  float _5100;
  float _5119;
  float _5129;
  float _5137;
  float _5140;
  float _5143;
  float _5146;
  float _5176;
  float _5185;
  float _5186;
  float _5187;
  float _5206;
  float _5229;
  float _5237;
  float _5245;
  float _5249;
  float _5250;
  float _5264;
  float _5268;
  float _5275;
  float _5276;
  float _5277;
  float _5296;
  float _5316;
  uint _5345;
  float _5353;
  float _5359;
  float _5363;
  float _5375;
  float _5389;
  float _5390;
  float _5392;
  float _5393;
  float _5394;
  float _5395;
  float _5403;
  float _5404;
  float4 _5408;
  float _5420;
  float _5424;
  float _5433;
  float _5462;
  int _5465;
  float _5474;
  float _5477;
  float _5478;
  float _5479;
  float _5481;
  float _5482;
  float _5484;
  float _5485;
  float _5486;
  float _5487;
  float _5488;
  float _5491;
  float _5501;
  float _5509;
  float _5516;
  float4 _5549;
  float _5561;
  float _5562;
  float _5571;
  float _5572;
  float _5576;
  float _5577;
  float _5580;
  float _5581;
  float _5587;
  float _5588;
  float _5591;
  float _5594;
  float _5597;
  float _5604;
  float _5627;
  float _5628;
  float _5642;
  float _5643;
  float _5645;
  float _5661;
  float _5665;
  float _5682;
  float _5700;
  int _5724;
  bool _5731;
  float _5743;
  float _5744;
  float _5745;
  float _5747;
  float _5748;
  float _5749;
  float _5751;
  float _5752;
  float _5753;
  float _5755;
  float _5756;
  float _5757;
  float _5761;
  float _5765;
  float _5769;
  float _5771;
  float _5777;
  float _5781;
  float _5784;
  float _5787;
  float _5792;
  float _5821;
  float _5822;
  float _5823;
  float _5825;
  float _5826;
  float _5827;
  float _5828;
  float _5830;
  float _5831;
  float _5832;
  float _5833;
  int _5835;
  int _5836;
  float _5838;
  float _5839;
  float _5840;
  float _5841;
  float _5843;
  float _5844;
  float _5845;
  float _5846;
  float _5848;
  float _5849;
  float _5850;
  float _5851;
  float _5853;
  float _5854;
  float _5855;
  float _5857;
  float _5858;
  float _5859;
  float _5860;
  float _5866;
  float _5890;
  float _5891;
  float _5904;
  float _5908;
  float _5909;
  bool _5910;
  bool _5911;
  float _5915;
  float _5921;
  float _5924;
  float _5926;
  bool _5929;
  bool _5930;
  bool _5931;
  bool _5932;
  float _5942;
  float _5943;
  float _5954;
  float _5956;
  float _5957;
  float _5958;
  float _5963;
  float _5972;
  float _5975;
  float _5976;
  float _5977;
  float _5988;
  float _5990;
  float _5994;
  float _6001;
  float _6002;
  float _6003;
  float _6006;
  float _6009;
  float _6026;
  float _6027;
  float _6028;
  float _6046;
  float _6050;
  float _6073;
  bool _6076;
  bool _6077;
  bool _6078;
  bool _6079;
  float _6111;
  float _6117;
  float _6122;
  float _6129;
  float _6133;
  int _6163;
  float _6173;
  float _6176;
  float _6182;
  float _6183;
  float _6184;
  float _6185;
  float _6186;
  float _6187;
  float _6208;
  float _6216;
  float _6233;
  float _6234;
  float _6236;
  bool _6249;
  float _6258;
  float _6261;
  float _6267;
  float _6290;
  float _6295;
  float _6297;
  float _6299;
  float _6305;
  float _6308;
  float _6309;
  float _6313;
  float _6341;
  float _6342;
  float _6343;
  float _6345;
  float _6346;
  float _6347;
  float _6349;
  float _6350;
  float _6351;
  float _6353;
  float _6354;
  float _6355;
  float _6359;
  float _6363;
  float _6367;
  float2 _6391;
  int _6399;
  float _6412;
  float _6418;
  float _6453;
  float _6454;
  float _6455;
  float _6457;
  float _6458;
  float _6459;
  float _6461;
  float _6462;
  float _6463;
  float _6465;
  float _6466;
  float _6467;
  float _6471;
  float _6475;
  float _6479;
  float _6482;
  float _6485;
  float _6488;
  float _6489;
  float _6495;
  float _6501;
  float _6516;
  float _6517;
  float _6518;
  float _6522;
  float _6523;
  float _6524;
  float _6528;
  float _6529;
  float _6530;
  float _6541;
  float _6542;
  float _6546;
  float _6547;
  float _6549;
  int _6551;
  float _6554;
  float _6555;
  float _6560;
  float _6565;
  float _6566;
  float _6567;
  float _6569;
  float _6590;
  float _6593;
  float _6594;
  float _6595;
  float _6598;
  float _6603;
  float _6606;
  float _6609;
  float _6613;
  float _6616;
  int _6631;
  float _6641;
  float _6645;
  int _6666;
  float _6667;
  float _6671;
  float _6676;
  float _6677;
  float _6681;
  float _6682;
  float _6686;
  float _6692;
  float _6697;
  bool _6698;
  float _6714;
  float _6719;
  float _6721;
  float _6722;
  float _6728;
  float _6772;
  float _6773;
  float _6789;
  float _6790;
  float _6792;
  float _6804;
  float _6808;
  float _6812;
  float _6831;
  float _6847;
  float _6850;
  float _6851;
  int _6868;
  bool _6874;
  float _6886;
  float _6887;
  float _6888;
  float _6890;
  float _6891;
  float _6892;
  float _6894;
  float _6895;
  float _6896;
  float _6898;
  float _6899;
  float _6900;
  float _6904;
  float _6908;
  float _6912;
  float _6914;
  float _6920;
  float _6924;
  float _6927;
  float _6930;
  float _6935;
  float _6964;
  float _6965;
  float _6966;
  float _6968;
  float _6969;
  float _6970;
  float _6971;
  float _6973;
  float _6974;
  float _6975;
  float _6976;
  int _6978;
  int _6979;
  float _6981;
  float _6982;
  float _6983;
  float _6984;
  float _6986;
  float _6987;
  float _6988;
  float _6989;
  float _6991;
  float _6992;
  float _6993;
  float _6994;
  float _6996;
  float _6997;
  float _6998;
  float _7000;
  float _7001;
  float _7002;
  float _7003;
  float _7009;
  float _7033;
  float _7034;
  float _7047;
  float _7051;
  float _7052;
  bool _7053;
  bool _7054;
  float _7058;
  float _7064;
  float _7067;
  float _7069;
  bool _7072;
  bool _7073;
  bool _7074;
  bool _7075;
  float _7085;
  float _7086;
  float _7097;
  float _7099;
  float _7100;
  float _7101;
  float _7106;
  float _7115;
  float _7118;
  float _7119;
  float _7120;
  float _7131;
  float _7133;
  float _7137;
  float _7144;
  float _7145;
  float _7146;
  float _7149;
  float _7152;
  float _7169;
  float _7170;
  float _7171;
  float _7189;
  float _7193;
  float _7216;
  bool _7219;
  bool _7220;
  bool _7221;
  bool _7222;
  float _7254;
  float _7260;
  float _7265;
  float _7273;
  float _7277;
  int _7307;
  float _7315;
  float _7334;
  float _7335;
  float _7336;
  float _7337;
  float _7338;
  float _7339;
  float _7340;
  float _7341;
  int _7342;
  float4 _7375;
  int _7379;
  float _7380;
  float _7381;
  float _7382;
  float _7383;
  float _7387;
  float _7392;
  float _7395;
  float _7398;
  float _7399;
  float _7401;
  float _7407;
  float _7431;
  float _7432;
  float _7448;
  float _7449;
  float _7451;
  float _7463;
  float _7467;
  float _7471;
  float _7488;
  float _7510;
  bool _7519;
  bool _7533;
  bool _7536;
  float _7547;
  float _7548;
  float _7549;
  float _7551;
  float _7552;
  float _7553;
  float _7555;
  float _7556;
  float _7557;
  float _7559;
  float _7560;
  float _7561;
  float _7565;
  float _7569;
  float _7573;
  float _7575;
  float _7581;
  float _7585;
  float _7588;
  float _7591;
  float _7596;
  float _7625;
  float _7626;
  float _7627;
  float _7629;
  float _7630;
  float _7631;
  float _7632;
  float _7634;
  float _7635;
  float _7636;
  float _7637;
  int _7639;
  int _7640;
  float _7642;
  float _7643;
  float _7644;
  float _7645;
  float _7647;
  float _7648;
  float _7649;
  float _7650;
  float _7652;
  float _7653;
  float _7654;
  float _7655;
  float _7657;
  float _7658;
  float _7659;
  float _7661;
  float _7662;
  float _7663;
  float _7664;
  float _7670;
  float _7694;
  float _7695;
  float _7708;
  float _7712;
  float _7713;
  bool _7714;
  bool _7715;
  float _7719;
  float _7725;
  float _7728;
  float _7730;
  bool _7733;
  bool _7734;
  bool _7735;
  bool _7736;
  float _7746;
  float _7747;
  float _7758;
  float _7760;
  float _7761;
  float _7762;
  float _7767;
  float _7776;
  float _7779;
  float _7780;
  float _7781;
  float _7792;
  float _7794;
  float _7798;
  float _7805;
  float _7806;
  float _7807;
  float _7810;
  float _7813;
  float _7830;
  float _7831;
  float _7832;
  float _7850;
  float _7854;
  float _7877;
  bool _7880;
  bool _7881;
  bool _7882;
  bool _7883;
  float _7915;
  float _7921;
  float _7926;
  float _7935;
  float _7939;
  int _7969;
  float _7978;
  float _7979;
  float _7980;
  float _7984;
  float _7989;
  float _7996;
  float _8020;
  float _8021;
  float _8037;
  float _8038;
  float _8040;
  float _8052;
  float _8056;
  float _8060;
  float _8077;
  float _8099;
  bool _8120;
  float _8131;
  float _8132;
  float _8133;
  float _8135;
  float _8136;
  float _8137;
  float _8139;
  float _8140;
  float _8141;
  float _8143;
  float _8144;
  float _8145;
  float _8149;
  float _8153;
  float _8157;
  float _8159;
  float _8165;
  float _8169;
  float _8172;
  float _8175;
  float _8180;
  float _8209;
  float _8210;
  float _8211;
  float _8213;
  float _8214;
  float _8215;
  float _8216;
  float _8218;
  float _8219;
  float _8220;
  float _8221;
  int _8223;
  int _8224;
  float _8226;
  float _8227;
  float _8228;
  float _8229;
  float _8231;
  float _8232;
  float _8233;
  float _8234;
  float _8236;
  float _8237;
  float _8238;
  float _8239;
  float _8241;
  float _8242;
  float _8243;
  float _8245;
  float _8246;
  float _8247;
  float _8248;
  float _8254;
  float _8278;
  float _8279;
  float _8292;
  float _8296;
  float _8297;
  bool _8298;
  bool _8299;
  float _8303;
  float _8309;
  float _8312;
  float _8314;
  bool _8317;
  bool _8318;
  bool _8319;
  bool _8320;
  float _8330;
  float _8331;
  float _8342;
  float _8344;
  float _8345;
  float _8346;
  float _8351;
  float _8360;
  float _8363;
  float _8364;
  float _8365;
  float _8376;
  float _8378;
  float _8382;
  float _8389;
  float _8390;
  float _8391;
  float _8394;
  float _8397;
  float _8414;
  float _8415;
  float _8416;
  float _8434;
  float _8438;
  float _8461;
  bool _8464;
  bool _8465;
  bool _8466;
  bool _8467;
  float _8499;
  float _8505;
  float _8510;
  float _8519;
  float _8523;
  int _8553;
  float _8568;
  float _8572;
  float _8580;
  float _8589;
  float2 _8617;
  float _8638;
  float _8639;
  float _8640;
  float _8641;
  float _8642;
  float _8643;
  float _8650;
  float _8653;
  float _8655;
  float _8662;
  float _8663;
  float _8673;
  float _8675;
  float _8677;
  float _8679;
  float _8682;
  float _8688;
  float _8689;
  float _8690;
  float _8703;
  float _8704;
  float _8705;
  float _8706;
  float _8707;
  float _8708;
  float _8709;
  float _8721;
  float _8725;
  float _8730;
  float _8749;
  float _8758;
  float _8765;
  float _8766;
  float _8768;
  float _8770;
  float _8778;
  float _8782;
  float _8803;
  float _8812;
  float _8813;
  float _8814;
  float _8830;
  float _8831;
  float _8832;
  float _8833;
  float _8838;
  float _8848;
  float _8905;
  float _8906;
  float _8907;
  float _8914;
  float _8920;
  float _8921;
  float _8922;
  float _8923;
  float _8926;
  float _8928;
  float _8931;
  float _8933;
  float _8935;
  float _8941;
  float _8942;
  float _8948;
  float _8973;
  float _8978;
  float4 _8981;
  float4 _8986;
  float _8993;
  float _8994;
  float _8998;
  float _9013;
  float4 _9018;
  float4 _9023;
  float _9027;
  float _9033;
  float _9034;
  float _9035;
  float _9036;
  float _9039;
  float _9042;
  float _9049;
  float _9055;
  float _9080;
  float _9085;
  float4 _9086;
  float4 _9090;
  float4 _9100;
  float4 _9104;
  float _9117;
  float _9118;
  float _9119;
  float _9120;
  float _9121;
  float _9127;
  float _9134;
  float _9135;
  float _9137;
  float _9138;
  float _9139;
  float _9140;
  float _9141;
  float _9162;
  float _9163;
  float _9164;
  float _9165;
  float _9166;
  float _9167;
  float _9210;
  float _9216;
  float _9223;
  float _9228;
  float _9240;
  float _9261;
  float _9279;
  float _9280;
  float _9281;
  float _9320;
  float _9321;
  float _9325;
  float _9329;
  float _9330;
  float _9337;
  float _9338;
  float _9344;
  float _9345;
  float _9346;
  float _9347;
  float _9350;
  float _9352;
  float _9355;
  float _9357;
  float _9359;
  float _9365;
  float _9366;
  float _9372;
  float _9397;
  float _9402;
  float4 _9405;
  float4 _9410;
  float _9417;
  float _9418;
  float _9422;
  float _9437;
  float4 _9442;
  float4 _9447;
  float _9451;
  float _9457;
  float _9458;
  float _9459;
  float _9460;
  float _9463;
  float _9466;
  float _9473;
  float _9479;
  float _9504;
  float _9509;
  float4 _9510;
  float4 _9514;
  float4 _9524;
  float4 _9528;
  float _9541;
  float _9542;
  float _9543;
  float _9544;
  float _9545;
  float _9546;
  float _9552;
  float _9559;
  float _9560;
  float _9562;
  float _9563;
  float _9564;
  float _9565;
  float _9566;
  float _9587;
  float _9588;
  float _9589;
  float _9590;
  float _9591;
  float _9592;
  float _9635;
  float _9641;
  float _9648;
  float _9653;
  float _9665;
  float _9686;
  float _9703;
  float _9704;
  float _9705;
  float _9764;
  float _9775;
  float _9776;
  float _9777;
  float _9784;
  float _9785;
  float _9786;
  float _9787;
  float _9788;
  float _9789;
  float _9824;
  float _9833;
  float _9836;
  float _9843;
  float _9855;
  float _9857;
  float _9873;
  float _9875;
  float _9882;
  float _9885;
  float _9891;
  float _9894;
  float _9917;
  float _9930;
  float _9941;
  float _9943;
  float _9944;
  float _9946;
  float _9959;
  float _9960;
  float _9961;
  float _9970;
  float _9973;
  float _9985;
  float _9987;
  float _10009;
  float _10011;
  float _10021;
  float _10022;
  float _10025;
  float _10028;
  float _10034;
  float _10037;
  float _10060;
  float _10073;
  float _10089;
  int __loop_jump_target = -1;
  float _54[4];
  _60 = _global_0[(((int)((uint)((uint)(_frameNumber.x)) + (uint)(SV_DispatchThreadID.x))) & 3)];
  _65 = (uint)((uint)((int)(_60) % (int)(2))) + (uint)((uint)(SV_DispatchThreadID.x) << 1);
  _66 = (uint)((uint)((int)(_60) / (int)(2))) + (uint)((uint)(SV_DispatchThreadID.y) << 1);
  _67 = (float)((int)(_65));
  _68 = (float)((int)(_66));
  _79 = __3__36__0__0__g_depthHalf.Load(int3(_65, _66, 0));  // [sem: _3__36__0__0__g_depthHalf_load]
  _84 = (((_67 + 0.5f) / (_bufferSizeAndInvSize.x * 0.5f)) * 2.0f) + -1.0f;
  _85 = ((1.0f - ((_68 + 0.5f) / (_bufferSizeAndInvSize.y * 0.5f))) * 2.0f) + -1.0f;
  _86 = max(1e-07f, _79.x);  // [sem: _3__36__0__0__g_depthHalf_load_derived]
  _122 = mad((_invViewProjRelative[3].z), _86, mad((_invViewProjRelative[3].y), _85, ((_invViewProjRelative[3].x) * _84))) + (_invViewProjRelative[3].w);
  _123 = (mad((_invViewProjRelative[0].z), _86, mad((_invViewProjRelative[0].y), _85, ((_invViewProjRelative[0].x) * _84))) + (_invViewProjRelative[0].w)) / _122;
  _124 = (mad((_invViewProjRelative[1].z), _86, mad((_invViewProjRelative[1].y), _85, ((_invViewProjRelative[1].x) * _84))) + (_invViewProjRelative[1].w)) / _122;
  _125 = (mad((_invViewProjRelative[2].z), _86, mad((_invViewProjRelative[2].y), _85, ((_invViewProjRelative[2].x) * _84))) + (_invViewProjRelative[2].w)) / _122;
  _131 = sqrt(((_124 * _124) + (_123 * _123)) + (_125 * _125));
  _132 = _123 / _131;
  _133 = _124 / _131;
  _134 = _125 / _131;
  _139 = (float)((uint)((uint)(((uint)((uint)(_frameNumber.x)) >> 2) & 1023)));
  _147 = frac(frac(dot(float2(((_139 * 32.665f) + _67), ((_139 * 11.815f) + _68)), float2(0.06711056f, 0.00583715f))) * 52.982918f);
  _148 = (_79.x < 1e-07f);  // [sem: _3__36__0__0__g_depthHalf_load_derived]
  _162 = _atmosphereThickness + _earthRadius;
  _163 = _earthRadius + _viewPos.y;
  _164 = dot(float3(_132, _133, _134), float3(_132, _133, _134));
  _166 = dot(float3(_viewPos.x, _163, _viewPos.z), float3(_132, _133, _134)) * 2.0f;
  _167 = dot(float3(_viewPos.x, _163, _viewPos.z), float3(_viewPos.x, _163, _viewPos.z));
  _170 = _166 * _166;
  _171 = _164 * 4.0f;
  _173 = _170 - ((_167 - (_162 * _162)) * _171);
  if (!(_173 < 0.0f)) {
    _181 = ((sqrt(_173) - _166) / (_164 * 2.0f));
  } else {
    _181 = -1.0f;
  }
  if (!(_181 <= 0.0f)) {
    if (!(_underwaterLightExtinction == 0.0f)) {
      // [sem: expr_sat]
      _201 = saturate(((_atmosphereSeaBaseline - _underwaterExtinctionStartDepth) - _viewPos.y) / (_underwaterExtinctionEndDepth - _underwaterExtinctionStartDepth));
    } else {
      _201 = 0.0f;  // [sem: expr_sat]
    }
    _215 = exp2(((-0.0f - ((_underwaterLightExtinction * _201) * _underwatertExtinctionScale.x)) / min(_inverseExposureBoostMax, max(1.0f, _exposure0.x))) * 1.442695f) * _precomputedAmbient7.y;
    _220 = dot(float3(_132, _133, _134), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z));
    _223 = _cloudPhaseConstFront * _cloudPhaseConstFront;
    _230 = (_220 * _220) + 1.0f;
    _232 = _220 * 2.0f;
    _240 = ((((1.0f - _223) * 3.0f) / ((_223 + 2.0f) * 2.0f)) * 0.07957747f) * (_230 / exp2(log2((_223 + 1.0f) - (_cloudPhaseConstFront * _232)) * 1.5f));
    _242 = _cloudPhaseConstBack * _cloudPhaseConstBack;
    _258 = (((((1.0f - _242) * 3.0f) / ((_242 + 2.0f) * 2.0f)) * 0.039788734f) * (_230 / exp2(log2((_242 + 1.0f) - ((_220 * -2.0f) * _cloudPhaseConstBack)) * 1.5f))) + _240;
    _261 = min(_cloudVisibleRange, _cloudVisibleRange);
    _262 = select(_148, _181, _131);
    if (_renderFlags.x > 0.5f) {
      if (!((uint)((int)((uint)((uint)(_cloudDensityVolumeInfo.x)) + (uint)(-1))) > (uint)15)) {
        if ((_cloudDensityVolumeInfo.y & 1) == 0) {
          _471 = 0.0f;
          _472 = 3.4028235e+38f;
          _473 = ((int)((uint)((uint)(1) << (_cloudDensityVolumeInfo.x & 31)) + (uint)(-1)));
        } else {
          _278 = 0;
          _279 = 3.4028235e+38f;
          _280 = 0.0f;
          _281 = 0;
          while(true) {
            if ((uint)_278 < (uint)_cloudDensityVolumeInfo.x) {
              _286 = __3__37__0__0__g_cloudDensityVolumes[_278]._relativeWorldToLocal[0].x;
              _287 = __3__37__0__0__g_cloudDensityVolumes[_278]._relativeWorldToLocal[1].x;
              _288 = __3__37__0__0__g_cloudDensityVolumes[_278]._relativeWorldToLocal[2].x;
              _290 = __3__37__0__0__g_cloudDensityVolumes[_278]._relativeWorldToLocal[0].y;
              _291 = __3__37__0__0__g_cloudDensityVolumes[_278]._relativeWorldToLocal[1].y;
              _292 = __3__37__0__0__g_cloudDensityVolumes[_278]._relativeWorldToLocal[2].y;
              _294 = __3__37__0__0__g_cloudDensityVolumes[_278]._relativeWorldToLocal[0].z;
              _295 = __3__37__0__0__g_cloudDensityVolumes[_278]._relativeWorldToLocal[1].z;
              _296 = __3__37__0__0__g_cloudDensityVolumes[_278]._relativeWorldToLocal[2].z;
              _298 = __3__37__0__0__g_cloudDensityVolumes[_278]._relativeWorldToLocal[0].w;
              _299 = __3__37__0__0__g_cloudDensityVolumes[_278]._relativeWorldToLocal[1].w;
              _300 = __3__37__0__0__g_cloudDensityVolumes[_278]._relativeWorldToLocal[2].w;
              _304 = mad(_294, _viewPos.z, mad(_290, _viewPos.y, (_286 * _viewPos.x))) + _298;
              _308 = mad(_295, _viewPos.z, mad(_291, _viewPos.y, (_287 * _viewPos.x))) + _299;
              _312 = mad(_296, _viewPos.z, mad(_292, _viewPos.y, (_288 * _viewPos.x))) + _300;
              _315 = mad(_294, _134, mad(_290, _133, (_286 * _132)));
              _318 = mad(_295, _134, mad(_291, _133, (_287 * _132)));
              _321 = mad(_296, _134, mad(_292, _133, (_288 * _132)));
              _322 = abs(_315);
              if (!(_322 < 1e-06f) || !(abs(_304) > 0.5f)) {
                _328 = abs(_318);
                if (!(_328 < 1e-06f) || !(abs(_308) > 0.5f)) {
                  _334 = abs(_321);
                  if (!(_334 < 1e-06f) || !(abs(_312) > 0.5f)) {
                    _349 = max(_322, 1e-06f) * select((_315 < 0.0f), -1.0f, 1.0f);
                    _350 = max(_328, 1e-06f) * select((_318 < 0.0f), -1.0f, 1.0f);
                    _351 = max(_334, 1e-06f) * select((_321 < 0.0f), -1.0f, 1.0f);
                    _355 = (-0.5f - _304) / _349;
                    _356 = (-0.5f - _308) / _350;
                    _357 = (-0.5f - _312) / _351;
                    _361 = (0.5f - _304) / _349;
                    _362 = (0.5f - _308) / _350;
                    _363 = (0.5f - _312) / _351;
                    _374 = max(max(max(min(_355, _361), min(_356, _362)), min(_357, _363)), 0.0f);
                    _375 = min(min(min(max(_355, _361), max(_356, _362)), max(_357, _363)), _262);
                    if (!(_375 < _374)) {
                      _379 = __3__37__0__0__g_cloudDensityVolumes[_278]._shapeParameter.z;
                      _380 = __3__37__0__0__g_cloudDensityVolumes[_278]._shapeParameter.w;
                      _382 = __3__37__0__0__g_cloudDensityVolumes[_278]._macroNoiseParameter.y;
                      _384 = __3__37__0__0__g_cloudDensityVolumes[_278]._modeParameter.x;
                      _387 = __3__37__0__0__g_cloudDensityVolumes[_278]._tornadoParameter.x;
                      _388 = __3__37__0__0__g_cloudDensityVolumes[_278]._tornadoParameter.y;
                      _393 = (max(_382, 0.0f) * 0.5f) + (max(_380, 0.0001f) - _379);
                      if (_384 == 1) {
                        _398 = __3__37__0__0__g_cloudDensityVolumes[_278]._animationParameter.x;
                        _399 = __3__37__0__0__g_cloudDensityVolumes[_278]._spiralParameter.z;
                        _400 = __3__37__0__0__g_cloudDensityVolumes[_278]._spiralParameter.y;
                        _402 = __3__37__0__0__g_cloudDensityVolumes[_278]._vortexParameter.w;
                        _421 = (((_393 + 1.001f) + max(_398, 0.0f)) + (max(_402, 0.0f) * 0.5f));
                        _422 = (1.0f / max(max(_400, _399), 0.0001f));
                      } else {
                        if (_384 == 2) {
                          _421 = ((_393 + 0.001f) + max(max(_387, _388), 0.0001f));
                          _422 = 0.0f;
                        } else {
                          _421 = (_393 + 1.001f);
                          _422 = 1.0f;
                        }
                      }
                      _423 = _421 * 0.5f;
                      if (!(_423 <= 0.0f)) {
                        _426 = _422 * _308;
                        _427 = _422 * _318;
                        _428 = dot(float3(_315, _427, _321), float3(_315, _427, _321));
                        _431 = dot(float3(_304, _426, _312), float3(_304, _426, _312)) - (_423 * _423);
                        if (_428 < 1e-12f) {
                          _452 = (_431 < 0.0f);
                          _453 = _374;
                          _454 = _375;
                          if (_452) {
                            _461 = min(_279, _453);
                            _462 = max(_280, _454);
                            _463 = ((int)(_281) | (int)((int)((uint)(1) << _278)));
                          } else {
                            _461 = _279;
                            _462 = _280;
                            _463 = _281;
                          }
                        } else {
                          _436 = dot(float3(_304, _426, _312), float3(_315, _427, _321));
                          _439 = (_436 * _436) - (_431 * _428);
                          if (!(_439 < 0.0f)) {
                            _442 = sqrt(_439);
                            _446 = max(_374, (((-0.0f - _436) - _442) / _428));
                            _449 = min(_375, ((_442 - _436) / _428));
                            _452 = (_449 >= _446);
                            _453 = _446;
                            _454 = _449;
                            if (_452) {
                              _461 = min(_279, _453);
                              _462 = max(_280, _454);
                              _463 = ((int)(_281) | (int)((int)((uint)(1) << _278)));
                            } else {
                              _461 = _279;
                              _462 = _280;
                              _463 = _281;
                            }
                          } else {
                            _461 = _279;
                            _462 = _280;
                            _463 = _281;
                          }
                        }
                      } else {
                        _461 = _279;
                        _462 = _280;
                        _463 = _281;
                      }
                    } else {
                      _461 = _279;
                      _462 = _280;
                      _463 = _281;
                    }
                  } else {
                    _461 = _279;
                    _462 = _280;
                    _463 = _281;
                  }
                } else {
                  _461 = _279;
                  _462 = _280;
                  _463 = _281;
                }
              } else {
                _461 = _279;
                _462 = _280;
                _463 = _281;
              }
              _464 = (int)(_278) + (int)(1);
              if ((uint)_464 < (uint)16) {
                _278 = _464;
                _279 = _461;
                _280 = _462;
                _281 = _463;
                continue;
              } else {
                _467 = _461;
                _468 = _462;
                _469 = _463;
              }
            } else {
              _467 = _279;
              _468 = _280;
              _469 = _281;
            }
            _471 = _467;
            _472 = _468;
            _473 = _469;
            break;
          }
        }
      } else {
        _471 = 3.4028235e+38f;
        _472 = 0.0f;
        _473 = 0;
      }
      if (!((uint)((int)((uint)((uint)(_heightFogDensityVolumeInfo.x)) + (uint)(-1))) > (uint)15)) {
        if ((_heightFogDensityVolumeInfo.y & 1) == 0) {
          _603 = 0.0f;
          _604 = 3.4028235e+38f;
          _605 = ((int)((uint)((uint)(1) << (_heightFogDensityVolumeInfo.x & 31)) + (uint)(-1)));
        } else {
          _488 = 0;
          _489 = 3.4028235e+38f;
          _490 = 0.0f;
          _491 = 0;
          while(true) {
            if ((uint)_488 < (uint)_heightFogDensityVolumeInfo.x) {
              _496 = __3__37__0__0__g_heightFogDensityVolumes[_488]._relativeWorldToLocal[0].x;
              _497 = __3__37__0__0__g_heightFogDensityVolumes[_488]._relativeWorldToLocal[1].x;
              _498 = __3__37__0__0__g_heightFogDensityVolumes[_488]._relativeWorldToLocal[2].x;
              _500 = __3__37__0__0__g_heightFogDensityVolumes[_488]._relativeWorldToLocal[0].y;
              _501 = __3__37__0__0__g_heightFogDensityVolumes[_488]._relativeWorldToLocal[1].y;
              _502 = __3__37__0__0__g_heightFogDensityVolumes[_488]._relativeWorldToLocal[2].y;
              _504 = __3__37__0__0__g_heightFogDensityVolumes[_488]._relativeWorldToLocal[0].z;
              _505 = __3__37__0__0__g_heightFogDensityVolumes[_488]._relativeWorldToLocal[1].z;
              _506 = __3__37__0__0__g_heightFogDensityVolumes[_488]._relativeWorldToLocal[2].z;
              _508 = __3__37__0__0__g_heightFogDensityVolumes[_488]._relativeWorldToLocal[0].w;
              _509 = __3__37__0__0__g_heightFogDensityVolumes[_488]._relativeWorldToLocal[1].w;
              _510 = __3__37__0__0__g_heightFogDensityVolumes[_488]._relativeWorldToLocal[2].w;
              _514 = mad(_504, _viewPos.z, mad(_500, _viewPos.y, (_496 * _viewPos.x))) + _508;
              _518 = mad(_505, _viewPos.z, mad(_501, _viewPos.y, (_497 * _viewPos.x))) + _509;
              _522 = mad(_506, _viewPos.z, mad(_502, _viewPos.y, (_498 * _viewPos.x))) + _510;
              _525 = mad(_504, _134, mad(_500, _133, (_496 * _132)));
              _528 = mad(_505, _134, mad(_501, _133, (_497 * _132)));
              _531 = mad(_506, _134, mad(_502, _133, (_498 * _132)));
              _532 = abs(_525);
              if (!(_532 < 1e-06f) || !(abs(_514) > 0.5f)) {
                _538 = abs(_528);
                if (!(_538 < 1e-06f) || !(abs(_518) > 0.5f)) {
                  _544 = abs(_531);
                  if (!(_544 < 1e-06f) || !(abs(_522) > 0.5f)) {
                    _559 = max(_532, 1e-06f) * select((_525 < 0.0f), -1.0f, 1.0f);
                    _560 = max(_538, 1e-06f) * select((_528 < 0.0f), -1.0f, 1.0f);
                    _561 = max(_544, 1e-06f) * select((_531 < 0.0f), -1.0f, 1.0f);
                    _565 = (-0.5f - _514) / _559;
                    _566 = (-0.5f - _518) / _560;
                    _567 = (-0.5f - _522) / _561;
                    _571 = (0.5f - _514) / _559;
                    _572 = (0.5f - _518) / _560;
                    _573 = (0.5f - _522) / _561;
                    _584 = max(max(max(min(_565, _571), min(_566, _572)), min(_567, _573)), 0.0f);
                    _585 = min(min(min(max(_565, _571), max(_566, _572)), max(_567, _573)), _262);
                    if (!(_585 < _584)) {
                      _593 = min(_489, _584);
                      _594 = max(_490, _585);
                      _595 = ((int)(_491) | (int)((int)((uint)(1) << _488)));
                    } else {
                      _593 = _489;
                      _594 = _490;
                      _595 = _491;
                    }
                  } else {
                    _593 = _489;
                    _594 = _490;
                    _595 = _491;
                  }
                } else {
                  _593 = _489;
                  _594 = _490;
                  _595 = _491;
                }
              } else {
                _593 = _489;
                _594 = _490;
                _595 = _491;
              }
              _596 = (int)(_488) + (int)(1);
              if ((uint)_596 < (uint)16) {
                _488 = _596;
                _489 = _593;
                _490 = _594;
                _491 = _595;
                continue;
              } else {
                _599 = _593;
                _600 = _594;
                _601 = _595;
              }
            } else {
              _599 = _489;
              _600 = _490;
              _601 = _491;
            }
            _603 = _599;
            _604 = _600;
            _605 = _601;
            break;
          }
        }
      } else {
        _603 = 3.4028235e+38f;
        _604 = 0.0f;
        _605 = 0;
      }
      _611 = log2(exp2(log2(max(1.0f, (_cloudVisibleRange * 0.00033333333f))) * 0.0033333334f));
      _616 = 1;
      _617 = 0.0f;
      _618 = 0.0f;
      _619 = 0.0f;
      _620 = 0.0f;
      _621 = 0.0f;
      _622 = 0.0f;
      _623 = 0.0f;
      _624 = 0.0f;
      _625 = 0.0f;
      _626 = 0.0f;
      _627 = 0.0f;
      _628 = 0;
      _629 = 0;
      _630 = 128.0f;
      while(true) {
        _632 = (float)((int)(_628));
        _642 = (((exp2(select(((uint)_628 < (uint)12), (_632 * 0.33f), (_632 + -8.039999f)) * _611) + -1.0f) * (_261 + -128.0f)) / (exp2(_611 * 300.0f) + -1.0f)) + 128.0f;
        _643 = min(_642, _262);
        _645 = max(0.0f, (_643 - _630));
        _647 = (_645 * _147) + _630;
        _650 = _distanceScale * _645;
        _654 = (_647 * _132) + _viewPos.x;
        _655 = (_647 * _133) + _viewPos.y;
        _656 = (_647 * _134) + _viewPos.z;
        // [sem: _3__36__0__0__g_climateTex2_sampleLod]
        _678 = __3__36__0__0__g_climateTex2.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_climateTextureSize.x) >> 1))) + (_654 / _climateTextureOnePixelMeter.x)) / ((float)((int)(_climateTextureSize.x)))), (1.0f - ((((float)((int)((int)(_climateTextureSize.y) >> 1))) + (_656 / _climateTextureOnePixelMeter.y)) / ((float)((int)(_climateTextureSize.y)))))), 0.0f);
        _685 = select(((_647 >= _471) && (_647 <= _472)), _473, 0);
        _689 = select(((_643 >= _471) && (_643 <= _472)), _473, 0);
        _693 = select(((_647 >= _603) && (_647 <= _604)), _605, 0);
        _697 = (_643 * _132) + _viewPos.x;
        _698 = (_643 * _133) + _viewPos.y;
        _699 = (_643 * _134) + _viewPos.z;
        _703 = _697 - _viewPos.x;
        _704 = _699 - _viewPos.z;
        _708 = sqrt((_703 * _703) + (_704 * _704));
        _715 = _cloudAltitude - (max(((_708 * _708) + -400000.0f), 0.0f) * 1e-06f);
        _718 = _cloudDetailScale * 0.004f;
        _721 = _cloudBaseScale * 0.0004f;
        _726 = _earthRadius + _698;
        _735 = ((sqrt(((_699 * _699) + (_697 * _697)) + (_726 * _726)) - _715) - _earthRadius) / _cloudThickness;
        if (!((_735 < 0.0f) || (_735 > 1.0f))) {
          _759 = (((_cloudScrollMultiplier * 0.001f) * _cloudFlow) * _time.x) + _cloudSeed;
          _760 = _698 - _715;
          _776 = _718 / _721;
          _777 = _776 * _721;
          _779 = _776 * _759;
          _791 = saturate(max((_708 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
          _795 = (4.0f - (_791 * 3.0f)) * (_cloudDetailScale * 0.001884f);
          _799 = _777 * 4.355f;
          _816 = 1.0f - sqrt(saturate((1.0f - _735) * 1.4285715f));
          _838 = ((((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_718 * _697) - (_777 * _cloudScroll.x)), ((_760 * _718) - _779), ((_718 * _699) - (_777 * _cloudScroll.y))), 0.0f)).x)) * _cloudDetailRatio) * ((_791 * 0.4f) + 0.1f)) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_795 * _697) - (_799 * _cloudScroll.x)), ((_795 * _760) - (_779 * 4.355f)), ((_795 * _699) - (_799 * _cloudScroll.y))), 0.0f)).x)) * ((saturate(_735 * 4.0f) * 0.8f) + 0.2f);
          _845 = (saturate(((saturate(saturate(((_678.x + -1.5f) + (saturate((_cloudBaseDensity * 0.5f) + 0.175f) * 3.0f)) + ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_721 * (_697 - _cloudScroll.x)), ((_721 * _760) - _759), (_721 * (_699 - _cloudScroll.y))), 0.0f)).x) + -0.5f) * ((_cloudBaseContrast * 10.0f) + 1.0f))) - max((_816 * 0.5f), ((_816 * _816) * _816))) * saturate(_735 * 10.0f)) - _838) / (1.0f - _838)) * _cloudAlpha);
        } else {
          _845 = 0.0f;
        }
        _847 = (_cloudFadeRange > 1e-05f);
        if (_847) {
          _857 = saturate((((1.0f - _cloudNear) * _708) / max(1e-05f, _cloudFadeRange)) + _cloudNear);  // [sem: expr_sat]
        } else {
          _857 = 1.0f;  // [sem: expr_sat]
        }
        _862 = select(((uint)_cloudDensityVolumeInfo.x < (uint)17), _cloudDensityVolumeInfo.x, 0);
        _863 = (_862 == 0);
        if (!((_689 == 0) || _863)) {
          _869 = ((_cloudDensityVolumeInfo.y & 32) != 0);
          _873 = 0.0f;
          _874 = 0;
          while(true) {
            if ((uint)_874 < (uint)_862) {
              if (!((((int)((uint)(1) << _874)) & _689) == 0)) {
                _883 = __3__37__0__0__g_cloudDensityVolumes[_874]._relativeWorldToLocal[0].x;
                _884 = __3__37__0__0__g_cloudDensityVolumes[_874]._relativeWorldToLocal[1].x;
                _885 = __3__37__0__0__g_cloudDensityVolumes[_874]._relativeWorldToLocal[2].x;
                _887 = __3__37__0__0__g_cloudDensityVolumes[_874]._relativeWorldToLocal[0].y;
                _888 = __3__37__0__0__g_cloudDensityVolumes[_874]._relativeWorldToLocal[1].y;
                _889 = __3__37__0__0__g_cloudDensityVolumes[_874]._relativeWorldToLocal[2].y;
                _891 = __3__37__0__0__g_cloudDensityVolumes[_874]._relativeWorldToLocal[0].z;
                _892 = __3__37__0__0__g_cloudDensityVolumes[_874]._relativeWorldToLocal[1].z;
                _893 = __3__37__0__0__g_cloudDensityVolumes[_874]._relativeWorldToLocal[2].z;
                _895 = __3__37__0__0__g_cloudDensityVolumes[_874]._relativeWorldToLocal[0].w;
                _896 = __3__37__0__0__g_cloudDensityVolumes[_874]._relativeWorldToLocal[1].w;
                _897 = __3__37__0__0__g_cloudDensityVolumes[_874]._relativeWorldToLocal[2].w;
                _901 = mad(_891, _699, mad(_887, _698, (_883 * _697))) + _895;
                _905 = mad(_892, _699, mad(_888, _698, (_884 * _697))) + _896;
                _909 = mad(_893, _699, mad(_889, _698, (_885 * _697))) + _897;
                _911 = abs(_905);
                _917 = max((abs(_901) + -0.5f), max((_911 + -0.5f), (abs(_909) + -0.5f)));
                if (!(_917 >= 0.0f)) {
                  _921 = __3__37__0__0__g_cloudDensityVolumes[_874]._shapeParameter.y;
                  _924 = max((saturate(_921) * 0.5f), 0.0001f);
                  _927 = saturate((_924 + _917) / _924);  // [sem: expr_sat]
                  _932 = 1.0f - ((_927 * _927) * (3.0f - (_927 * 2.0f)));
                  if (!(_932 <= 0.0f)) {
                    if (!(_869) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_901 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_905 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_909 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_874)) << 3))), 0))).x) > 0.5f)) {
                      _961 = __3__37__0__0__g_cloudDensityVolumes[_874]._shapeParameter.x;
                      if ((_cloudDensityVolumeInfo.y & 96) == 96) {
                        _1268 = ((_932 * _961) + _873);
                      } else {
                        _966 = __3__37__0__0__g_cloudDensityVolumes[_874]._shapeParameter.z;
                        _967 = __3__37__0__0__g_cloudDensityVolumes[_874]._shapeParameter.w;
                        _969 = __3__37__0__0__g_cloudDensityVolumes[_874]._macroNoiseParameter.x;
                        _970 = __3__37__0__0__g_cloudDensityVolumes[_874]._macroNoiseParameter.y;
                        _971 = __3__37__0__0__g_cloudDensityVolumes[_874]._macroNoiseParameter.z;
                        _972 = __3__37__0__0__g_cloudDensityVolumes[_874]._macroNoiseParameter.w;
                        _974 = __3__37__0__0__g_cloudDensityVolumes[_874]._detailNoiseParameter.z;
                        _975 = __3__37__0__0__g_cloudDensityVolumes[_874]._detailNoiseParameter.w;
                        _977 = __3__37__0__0__g_cloudDensityVolumes[_874]._modeParameter.x;
                        _978 = __3__37__0__0__g_cloudDensityVolumes[_874]._modeParameter.y;
                        _980 = __3__37__0__0__g_cloudDensityVolumes[_874]._vortexParameter.x;
                        _981 = __3__37__0__0__g_cloudDensityVolumes[_874]._vortexParameter.y;
                        _982 = __3__37__0__0__g_cloudDensityVolumes[_874]._vortexParameter.z;
                        _983 = __3__37__0__0__g_cloudDensityVolumes[_874]._vortexParameter.w;
                        _985 = __3__37__0__0__g_cloudDensityVolumes[_874]._spiralParameter.x;
                        _986 = __3__37__0__0__g_cloudDensityVolumes[_874]._spiralParameter.y;
                        _987 = __3__37__0__0__g_cloudDensityVolumes[_874]._spiralParameter.z;
                        _988 = __3__37__0__0__g_cloudDensityVolumes[_874]._spiralParameter.w;
                        _990 = __3__37__0__0__g_cloudDensityVolumes[_874]._animationParameter.x;
                        _991 = __3__37__0__0__g_cloudDensityVolumes[_874]._animationParameter.y;
                        _992 = __3__37__0__0__g_cloudDensityVolumes[_874]._animationParameter.w;
                        _994 = __3__37__0__0__g_cloudDensityVolumes[_874]._flowParameter.x;
                        _995 = __3__37__0__0__g_cloudDensityVolumes[_874]._flowParameter.y;
                        _996 = __3__37__0__0__g_cloudDensityVolumes[_874]._flowParameter.z;
                        _998 = __3__37__0__0__g_cloudDensityVolumes[_874]._tornadoParameter.x;
                        _999 = __3__37__0__0__g_cloudDensityVolumes[_874]._tornadoParameter.y;
                        _1000 = __3__37__0__0__g_cloudDensityVolumes[_874]._tornadoParameter.z;
                        _1001 = __3__37__0__0__g_cloudDensityVolumes[_874]._tornadoParameter.w;
                        if (_869) {
                          _1045 = sqrt((_909 * _909) + (_901 * _901)) * 2.0f;
                          _1049 = saturate(1.0f - (_1045 / max(_981, 0.0001f)));  // [sem: expr_sat]
                          _1050 = _time.x * _992;
                          _1051 = (_977 == 1);
                          _1052 = (_977 == 2);
                          if (_1051) {
                            _1129 = exp2(log2(_1049) * max(_988, 0.0001f));
                            _1131 = max(_987, 0.0001f);
                            _1135 = _905 / (((max(_986, 0.0001f) - _1131) * _1129) + _1131);
                            _1142 = (((_1049 * _1049) * _980) * ((_1045 * _982) + _905)) - (_1049 * _1050);
                            _1143 = sin(_1142);
                            _1144 = cos(_1142);
                            _1147 = (_1144 * _901) - (_1143 * _909);
                            _1150 = (_1144 * _909) + (_1143 * _901);
                            if (_1052) {
                              _1152 = 0.0f;
                              _1153 = 1.0f;
                              _1154 = _1129;
                              _1155 = _1049;
                              _1156 = _1147;
                              _1157 = _1135;
                              _1158 = _1150;
                              _1178 = _1153;
                              _1179 = _1154;
                              _1180 = _1155;
                              _1181 = _1156;
                              _1182 = _1157;
                              _1183 = _1158;
                              _1184 = max(_1152, ((_911 * 2.0f) + -1.0f));
                            } else {
                              _1163 = _1129;
                              _1164 = _1147;
                              _1165 = _1135;
                              _1166 = _1150;
                              _1167 = _1164 * 2.0f;
                              _1168 = _1165 * 2.0f;
                              _1169 = _1166 * 2.0f;
                              _1178 = 1.0f;
                              _1179 = _1163;
                              _1180 = _1049;
                              _1181 = _1164;
                              _1182 = _1165;
                              _1183 = _1166;
                              _1184 = (sqrt(((_1168 * _1168) + (_1167 * _1167)) + (_1169 * _1169)) + -1.0f);
                            }
                          } else {
                            if (_1052) {
                              _1056 = saturate(_905 + 0.5f);  // [sem: expr_sat]
                              _1062 = max(_998, 0.0001f);
                              _1065 = ((max(_999, 0.0001f) - _1062) * exp2(log2(_1056) * max(_1000, 0.0001f))) + _1062;
                              _1067 = atan(_909 / _901);
                              _1070 = (_901 < 0.0f);
                              _1071 = (_901 == 0.0f);
                              _1072 = (_909 >= 0.0f);
                              _1073 = (_909 < 0.0f);
                              _1083 = max(((float)((uint)((uint)(_978)))), 1.0f);
                              _1084 = _1056 * _982;
                              _1095 = _1065 * _975;
                              _1097 = max((_1065 - _1095), 0.0f);
                              _1098 = _1045 - _1097;
                              _1099 = _1097 * (acos(min(max(cos(((((_1084 * -6.2831855f) - _1050) + select((_1071 && _1072), 1.5707964f, select((_1071 && _1073), -1.5707964f, select((_1070 && _1073), (_1067 + -3.1415927f), select((_1070 && _1072), (_1067 + 3.1415927f), _1067))))) * _1083) + _985), -1.0f), 1.0f)) / _1083);
                              _1104 = _1045 - _1065;
                              _1113 = saturate(1.0f - (_1045 / _1065));  // [sem: expr_sat]
                              _1116 = ((_1113 + _1084) * _980) - _1050;
                              _1117 = sin(_1116);
                              _1118 = cos(_1116);
                              _1152 = ((saturate(_983) * (((-0.0f - _1104) - _1095) + sqrt((_1098 * _1098) + (_1099 * _1099)))) + _1104);
                              _1153 = _1065;
                              _1154 = 0.0f;
                              _1155 = _1113;
                              _1156 = ((_1118 * _901) - (_1117 * _909));
                              _1157 = _905;
                              _1158 = ((_1118 * _909) + (_1117 * _901));
                              _1178 = _1153;
                              _1179 = _1154;
                              _1180 = _1155;
                              _1181 = _1156;
                              _1182 = _1157;
                              _1183 = _1158;
                              _1184 = max(_1152, ((_911 * 2.0f) + -1.0f));
                            } else {
                              _1163 = 0.0f;
                              _1164 = _901;
                              _1165 = _905;
                              _1166 = _909;
                              _1167 = _1164 * 2.0f;
                              _1168 = _1165 * 2.0f;
                              _1169 = _1166 * 2.0f;
                              _1178 = 1.0f;
                              _1179 = _1163;
                              _1180 = _1049;
                              _1181 = _1164;
                              _1182 = _1165;
                              _1183 = _1166;
                              _1184 = (sqrt(((_1168 * _1168) + (_1167 * _1167)) + (_1169 * _1169)) + -1.0f);
                            }
                          }
                          if (_970 > 0.0f) {
                            _1187 = _time.x * _991;
                            _1191 = max(_969, 0.0001f);
                            _1209 = (_1184 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_1187 * _994) + _971) + (_1191 * _1181)), (((_1187 * _995) + _972) + (_1191 * _1182)), (((_1187 * _996) + _974) + (_1191 * _1183))), 0.0f)).x) + -0.5f) * _970));
                          } else {
                            _1209 = _1184;
                          }
                          if (_1051 && (_983 > 0.0f)) {
                            _1214 = atan(_909 / _901);
                            _1217 = (_901 < 0.0f);
                            _1218 = (_901 == 0.0f);
                            _1219 = (_909 >= 0.0f);
                            _1220 = (_909 < 0.0f);
                            _1242 = (_1209 - (((_983 * 0.5f) * _1180) * cos(((((_1045 * _982) - _1050) + select((_1218 && _1219), 1.5707964f, select((_1218 && _1220), -1.5707964f, select((_1217 && _1220), (_1214 + -3.1415927f), select((_1217 && _1219), (_1214 + 3.1415927f), _1214))))) * max(((float)((uint)((uint)(_978)))), 1.0f)) + _985)));
                          } else {
                            _1242 = _1209;
                          }
                          if (_1052 && (_1001 > 0.0f)) {
                            _1250 = max(_1242, ((_1178 * _1001) - _1045));
                          } else {
                            _1250 = _1242;
                          }
                          _1252 = max(_967, 0.0001f);
                          _1258 = saturate((((_966 - (_1179 * _990)) + _1250) + _1252) / (_1252 * 2.0f));  // [sem: expr_sat]
                          _1268 = (((_932 * _961) * (1.0f - ((_1258 * _1258) * (3.0f - (_1258 * 2.0f))))) + _873);
                        } else {
                          _1007 = (max(_970, 0.0f) * 0.5f) + (max(_967, 0.0001f) - _966);
                          if (_977 == 1) {
                            _1029 = (((_1007 + 1.001f) + max(_990, 0.0f)) + (max(_983, 0.0f) * 0.5f));
                            _1030 = (1.0f / max(max(_986, _987), 0.0001f));
                          } else {
                            if (_977 == 2) {
                              _1029 = ((_1007 + 0.001f) + max(max(_998, _999), 0.0001f));
                              _1030 = 0.0f;
                            } else {
                              _1029 = (_1007 + 1.001f);
                              _1030 = 1.0f;
                            }
                          }
                          _1031 = _1029 * 0.5f;
                          _1032 = _1030 * _905;
                          if (_1031 > 0.0f) {
                            if (dot(float3(_901, _1032, _909), float3(_901, _1032, _909)) < (_1031 * _1031)) {
                              _1045 = sqrt((_909 * _909) + (_901 * _901)) * 2.0f;
                              _1049 = saturate(1.0f - (_1045 / max(_981, 0.0001f)));  // [sem: expr_sat]
                              _1050 = _time.x * _992;
                              _1051 = (_977 == 1);
                              _1052 = (_977 == 2);
                              if (_1051) {
                                _1129 = exp2(log2(_1049) * max(_988, 0.0001f));
                                _1131 = max(_987, 0.0001f);
                                _1135 = _905 / (((max(_986, 0.0001f) - _1131) * _1129) + _1131);
                                _1142 = (((_1049 * _1049) * _980) * ((_1045 * _982) + _905)) - (_1049 * _1050);
                                _1143 = sin(_1142);
                                _1144 = cos(_1142);
                                _1147 = (_1144 * _901) - (_1143 * _909);
                                _1150 = (_1144 * _909) + (_1143 * _901);
                                if (_1052) {
                                  _1152 = 0.0f;
                                  _1153 = 1.0f;
                                  _1154 = _1129;
                                  _1155 = _1049;
                                  _1156 = _1147;
                                  _1157 = _1135;
                                  _1158 = _1150;
                                  _1178 = _1153;
                                  _1179 = _1154;
                                  _1180 = _1155;
                                  _1181 = _1156;
                                  _1182 = _1157;
                                  _1183 = _1158;
                                  _1184 = max(_1152, ((_911 * 2.0f) + -1.0f));
                                } else {
                                  _1163 = _1129;
                                  _1164 = _1147;
                                  _1165 = _1135;
                                  _1166 = _1150;
                                  _1167 = _1164 * 2.0f;
                                  _1168 = _1165 * 2.0f;
                                  _1169 = _1166 * 2.0f;
                                  _1178 = 1.0f;
                                  _1179 = _1163;
                                  _1180 = _1049;
                                  _1181 = _1164;
                                  _1182 = _1165;
                                  _1183 = _1166;
                                  _1184 = (sqrt(((_1168 * _1168) + (_1167 * _1167)) + (_1169 * _1169)) + -1.0f);
                                }
                              } else {
                                if (_1052) {
                                  _1056 = saturate(_905 + 0.5f);  // [sem: expr_sat]
                                  _1062 = max(_998, 0.0001f);
                                  _1065 = ((max(_999, 0.0001f) - _1062) * exp2(log2(_1056) * max(_1000, 0.0001f))) + _1062;
                                  _1067 = atan(_909 / _901);
                                  _1070 = (_901 < 0.0f);
                                  _1071 = (_901 == 0.0f);
                                  _1072 = (_909 >= 0.0f);
                                  _1073 = (_909 < 0.0f);
                                  _1083 = max(((float)((uint)((uint)(_978)))), 1.0f);
                                  _1084 = _1056 * _982;
                                  _1095 = _1065 * _975;
                                  _1097 = max((_1065 - _1095), 0.0f);
                                  _1098 = _1045 - _1097;
                                  _1099 = _1097 * (acos(min(max(cos(((((_1084 * -6.2831855f) - _1050) + select((_1071 && _1072), 1.5707964f, select((_1071 && _1073), -1.5707964f, select((_1070 && _1073), (_1067 + -3.1415927f), select((_1070 && _1072), (_1067 + 3.1415927f), _1067))))) * _1083) + _985), -1.0f), 1.0f)) / _1083);
                                  _1104 = _1045 - _1065;
                                  _1113 = saturate(1.0f - (_1045 / _1065));  // [sem: expr_sat]
                                  _1116 = ((_1113 + _1084) * _980) - _1050;
                                  _1117 = sin(_1116);
                                  _1118 = cos(_1116);
                                  _1152 = ((saturate(_983) * (((-0.0f - _1104) - _1095) + sqrt((_1098 * _1098) + (_1099 * _1099)))) + _1104);
                                  _1153 = _1065;
                                  _1154 = 0.0f;
                                  _1155 = _1113;
                                  _1156 = ((_1118 * _901) - (_1117 * _909));
                                  _1157 = _905;
                                  _1158 = ((_1118 * _909) + (_1117 * _901));
                                  _1178 = _1153;
                                  _1179 = _1154;
                                  _1180 = _1155;
                                  _1181 = _1156;
                                  _1182 = _1157;
                                  _1183 = _1158;
                                  _1184 = max(_1152, ((_911 * 2.0f) + -1.0f));
                                } else {
                                  _1163 = 0.0f;
                                  _1164 = _901;
                                  _1165 = _905;
                                  _1166 = _909;
                                  _1167 = _1164 * 2.0f;
                                  _1168 = _1165 * 2.0f;
                                  _1169 = _1166 * 2.0f;
                                  _1178 = 1.0f;
                                  _1179 = _1163;
                                  _1180 = _1049;
                                  _1181 = _1164;
                                  _1182 = _1165;
                                  _1183 = _1166;
                                  _1184 = (sqrt(((_1168 * _1168) + (_1167 * _1167)) + (_1169 * _1169)) + -1.0f);
                                }
                              }
                              if (_970 > 0.0f) {
                                _1187 = _time.x * _991;
                                _1191 = max(_969, 0.0001f);
                                _1209 = (_1184 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_1187 * _994) + _971) + (_1191 * _1181)), (((_1187 * _995) + _972) + (_1191 * _1182)), (((_1187 * _996) + _974) + (_1191 * _1183))), 0.0f)).x) + -0.5f) * _970));
                              } else {
                                _1209 = _1184;
                              }
                              if (_1051 && (_983 > 0.0f)) {
                                _1214 = atan(_909 / _901);
                                _1217 = (_901 < 0.0f);
                                _1218 = (_901 == 0.0f);
                                _1219 = (_909 >= 0.0f);
                                _1220 = (_909 < 0.0f);
                                _1242 = (_1209 - (((_983 * 0.5f) * _1180) * cos(((((_1045 * _982) - _1050) + select((_1218 && _1219), 1.5707964f, select((_1218 && _1220), -1.5707964f, select((_1217 && _1220), (_1214 + -3.1415927f), select((_1217 && _1219), (_1214 + 3.1415927f), _1214))))) * max(((float)((uint)((uint)(_978)))), 1.0f)) + _985)));
                              } else {
                                _1242 = _1209;
                              }
                              if (_1052 && (_1001 > 0.0f)) {
                                _1250 = max(_1242, ((_1178 * _1001) - _1045));
                              } else {
                                _1250 = _1242;
                              }
                              _1252 = max(_967, 0.0001f);
                              _1258 = saturate((((_966 - (_1179 * _990)) + _1250) + _1252) / (_1252 * 2.0f));  // [sem: expr_sat]
                              _1268 = (((_932 * _961) * (1.0f - ((_1258 * _1258) * (3.0f - (_1258 * 2.0f))))) + _873);
                            } else {
                              _1268 = _873;
                            }
                          } else {
                            _1268 = _873;
                          }
                        }
                      }
                    } else {
                      _1268 = _873;
                    }
                  } else {
                    _1268 = _873;
                  }
                } else {
                  _1268 = _873;
                }
              } else {
                _1268 = _873;
              }
              _1269 = (int)(_874) + (int)(1);
              if ((uint)_1269 < (uint)16) {
                _873 = _1268;
                _874 = _1269;
                continue;
              } else {
                _1272 = _1268;
              }
            } else {
              _1272 = _873;
            }
            _1275 = saturate(_1272);  // [sem: _1272_sat]
            break;
          }
        } else {
          _1275 = 0.0f;  // [sem: _1272_sat]
        }
        _1278 = (saturate(_1275 + (_857 * _845)) > 0.001f);
        if ((_629 != 0) && _1278) {
          _5329 = _630;
          _5330 = 0;
          _5331 = ((int)((uint)((uint)(_628)) + (uint)(-2)));
          _5332 = _627;
          _5333 = _626;
          _5334 = _625;
          _5335 = _624;
          _5336 = _623;
          _5337 = _622;
          _5338 = _621;
          _5339 = _620;
          _5340 = _619;
          _5341 = _618;
          _5342 = _617;
          _5343 = _616;
          _5344 = 0;
        } else {
          _1284 = ((uint)_628 < (uint)298);
          _1286 = ((int)(uint)(_1278)) ^ 1;
          _1289 = (uint)((uint)(_628)) + (uint)((uint)(select(_1284, _1286, 0)));
          _1291 = _cloudThickness + _cloudAltitude;
          if (!(_642 < _262) || !(((_605 != 0) && (_642 < _604)) || (((_473 != 0) && (_642 < _472)) || (_655 < _1291)))) {
            _1305 = (_viewPos.y > _1291);
          } else {
            _1305 = true;
          }
          _1314 = saturate((_647 + -4000.0f) * 0.001f);  // [sem: expr_sat]
          _1321 = _655 + _earthRadius;
          _1322 = _654 * _654;
          _1324 = _656 * _656;
          _1325 = _1324 + _1322;
          _1327 = sqrt(_1325 + (_1321 * _1321));
          _1328 = _654 / _1327;
          _1329 = _1321 / _1327;
          _1330 = _656 / _1327;
          _1331 = _1327 - _earthRadius;
          if (_1331 > 0.0f) {
            _1334 = dot(float3(_1328, _1329, _1330), float3(_132, _133, _134));
            _1344 = min(max(_1331, 16.0f), (_atmosphereThickness + -16.0f));
            _1352 = max(_1344, 0.0f);
            _1359 = (-0.0f - sqrt((_1352 + (_earthRadius * 2.0f)) * _1352)) / (_1352 + _earthRadius);
            if (_1334 > _1359) {
              _1382 = ((exp2(log2(saturate((_1334 - _1359) / (1.0f - _1359))) * 0.2f) * 0.4921875f) + 0.50390625f);
            } else {
              _1382 = ((exp2(log2(saturate((_1359 - _1334) / (_1359 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
            }
            // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod]
            _1391 = __3__36__0__0__g_texPrecomputedLUTMultiGatherAccum.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(((exp2(log2(saturate((_1344 + -16.0f) / (_atmosphereThickness + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _1382, ((1.0f - exp2(-1.1541561f - (dot(float3(_1328, _1329, _1330), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z)) * 4.039546f))) * 1.0280913f)), 0.0f);
            _1396 = _1391.x;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1397 = _1391.y;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1398 = _1391.z;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
          } else {
            _1396 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1397 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1398 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
          }
          _1400 = _654 - _viewPos.x;
          _1401 = _656 - _viewPos.z;
          if (_1314 < 0.9999f) {
            _1404 = _655 - _viewPos.y;
            _1411 = _654 - (_staticShadowPosition[1].x);
            _1412 = _655 - (_staticShadowPosition[1].y);
            _1413 = _656 - (_staticShadowPosition[1].z);
            _1433 = mad((_shadowProjRelativeTexScale[1][0].z), _1413, mad((_shadowProjRelativeTexScale[1][0].y), _1412, ((_shadowProjRelativeTexScale[1][0].x) * _1411))) + (_shadowProjRelativeTexScale[1][0].w);
            _1437 = mad((_shadowProjRelativeTexScale[1][1].z), _1413, mad((_shadowProjRelativeTexScale[1][1].y), _1412, ((_shadowProjRelativeTexScale[1][1].x) * _1411))) + (_shadowProjRelativeTexScale[1][1].w);
            _1441 = mad((_shadowProjRelativeTexScale[1][2].z), _1413, mad((_shadowProjRelativeTexScale[1][2].y), _1412, ((_shadowProjRelativeTexScale[1][2].x) * _1411))) + (_shadowProjRelativeTexScale[1][2].w);
            _1442 = 2.0f / _shadowSizeAndInvSize.y;
            _1443 = 1.0f - _1442;
            if (!(((!(_1433 <= _1443)) || (!(_1433 >= _1442))) || (!(_1437 <= _1443)))) {
              _1454 = (_1441 >= 0.0001f) && ((_1441 <= 1.0f) && (_1437 >= _1442));
              _1461 = select(_1454, _1433, 0.0f);
              _1462 = select(_1454, _1437, 0.0f);
              _1463 = select(_1454, _1441, 0.0f);
              _1464 = select(_1454, 0.0002f, 0.0f);
              _1465 = ((int)(uint)(_1454));
            } else {
              _1461 = 0.0f;
              _1462 = 0.0f;
              _1463 = 0.0f;
              _1464 = 0.0f;
              _1465 = 0;
            }
            _1470 = _654 - (_staticShadowPosition[0].x);
            _1471 = _655 - (_staticShadowPosition[0].y);
            _1472 = _656 - (_staticShadowPosition[0].z);
            _1492 = mad((_shadowProjRelativeTexScale[0][0].z), _1472, mad((_shadowProjRelativeTexScale[0][0].y), _1471, ((_shadowProjRelativeTexScale[0][0].x) * _1470))) + (_shadowProjRelativeTexScale[0][0].w);
            _1496 = mad((_shadowProjRelativeTexScale[0][1].z), _1472, mad((_shadowProjRelativeTexScale[0][1].y), _1471, ((_shadowProjRelativeTexScale[0][1].x) * _1470))) + (_shadowProjRelativeTexScale[0][1].w);
            _1500 = mad((_shadowProjRelativeTexScale[0][2].z), _1472, mad((_shadowProjRelativeTexScale[0][2].y), _1471, ((_shadowProjRelativeTexScale[0][2].x) * _1470))) + (_shadowProjRelativeTexScale[0][2].w);
            if (!(((!(_1492 >= _1442)) || (!(_1492 <= _1443))) || (!(_1496 <= _1443)))) {
              _1511 = (_1500 >= 0.0001f) && ((_1496 >= _1442) && (_1500 <= 1.0f));
              _1519 = select(_1511, _1492, _1461);
              _1520 = select(_1511, _1496, _1462);
              _1521 = select(_1511, _1500, _1463);
              _1522 = select(_1511, 0.0002f, _1464);
              _1523 = select(_1511, 1, _1465);
              _1524 = select(_1511, 0, _1465);
            } else {
              _1519 = _1461;
              _1520 = _1462;
              _1521 = _1463;
              _1522 = _1464;
              _1523 = _1465;
              _1524 = _1465;
            }
            [branch]
            if (!(_1523 == 0)) {
              // [sem: expr_sat]
              _1536 = saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1519, _1520, ((float)((uint)((uint)(_1524))))), (_1521 - _1522))).x));
            } else {
              _1536 = 1.0f;  // [sem: expr_sat]
            }
            _1556 = mad((_terrainShadowProjRelativeTexScale[0].z), _1401, mad((_terrainShadowProjRelativeTexScale[0].y), _1404, ((_terrainShadowProjRelativeTexScale[0].x) * _1400))) + (_terrainShadowProjRelativeTexScale[0].w);
            _1560 = mad((_terrainShadowProjRelativeTexScale[1].z), _1401, mad((_terrainShadowProjRelativeTexScale[1].y), _1404, ((_terrainShadowProjRelativeTexScale[1].x) * _1400))) + (_terrainShadowProjRelativeTexScale[1].w);
            _1564 = mad((_terrainShadowProjRelativeTexScale[2].z), _1401, mad((_terrainShadowProjRelativeTexScale[2].y), _1404, ((_terrainShadowProjRelativeTexScale[2].x) * _1400))) + (_terrainShadowProjRelativeTexScale[2].w);
            if (saturate(_1556) == _1556) {
              if ((_1564 >= 0.0001f) && ((_1564 <= 1.0f) && (saturate(_1560) == _1560))) {
                // [sem: expr_sat]
                _1583 = saturate(1.0f - ((__3__36__0__0__g_terrainShadowDepth.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float2(_1556, _1560), (_1564 + -0.005f))).x));
              } else {
                _1583 = 1.0f;  // [sem: expr_sat]
              }
            } else {
              _1583 = 1.0f;  // [sem: expr_sat]
            }
            _1584 = min(_1536, _1583);
            _1589 = (lerp(_1584, 1.0f, _1314));  // [sem: blended]
          } else {
            _1589 = 1.0f;  // [sem: blended]
          }
          _1594 = max(_1331, 0.01f);
          _1595 = -0.0f - _1594;
          _1604 = exp2((_1595 / _rayleighScaledHeight) * 1.442695f);
          _1605 = exp2((_1595 / _mieScaledHeight) * 1.442695f);
          _1608 = (_1400 * _1400) + (_1401 * _1401);
          _1609 = sqrt(_1608);
          _1613 = max(((_1609 * _1609) + -400000.0f), 0.0f) * 1e-06f;
          _1614 = _cloudAltitude - _1613;
          _1615 = _earthRadius + _655;
          _1621 = ((sqrt((_1615 * _1615) + _1325) - _earthRadius) - _1614) / _cloudThickness;
          if (!((_1621 < 0.0f) || (_1621 > 1.0f))) {
            _1645 = (((_cloudScrollMultiplier * 0.001f) * _cloudFlow) * _time.x) + _cloudSeed;
            _1646 = _655 - _1614;
            _1662 = _718 / _721;
            _1663 = _1662 * _721;
            _1665 = _1662 * _1645;
            _1681 = (4.0f - (saturate(max((_1609 + -2500.0f), 0.0f) * 0.05f) * 3.0f)) * (_cloudDetailScale * 0.001884f);
            _1685 = _1663 * 4.355f;
            _1702 = 1.0f - sqrt(saturate((1.0f - _1621) * 1.4285715f));
            _1721 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_718 * _654) - (_1663 * _cloudScroll.x)), ((_1646 * _718) - _1665), ((_718 * _656) - (_1663 * _cloudScroll.y))), 0.0f)).x)) * _cloudDetailRatio) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_1681 * _654) - (_1685 * _cloudScroll.x)), ((_1681 * _1646) - (_1665 * 4.355f)), ((_1681 * _656) - (_1685 * _cloudScroll.y))), 0.0f)).x)) * ((saturate(_1621 * 4.0f) * 0.8f) + 0.2f);
            _1728 = (saturate(((saturate(saturate(((_678.x + -1.5f) + (saturate((_cloudBaseDensity * 0.5f) + 0.175f) * 3.0f)) + ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_721 * (_654 - _cloudScroll.x)), ((_1646 * _721) - _1645), (_721 * (_656 - _cloudScroll.y))), 0.0f)).x) + -0.5f) * ((_cloudBaseContrast * 10.0f) + 1.0f))) - max((_1702 * 0.5f), ((_1702 * _1702) * _1702))) * saturate(_1621 * 10.0f)) - _1721) / (1.0f - _1721)) * _cloudAlpha);
          } else {
            _1728 = 0.0f;
          }
          if (_847) {
            _1738 = saturate(((_1609 * (1.0f - _cloudNear)) / max(1e-05f, _cloudFadeRange)) + _cloudNear);  // [sem: expr_sat]
          } else {
            _1738 = 1.0f;  // [sem: expr_sat]
          }
          _1739 = _1738 * _1728;
          if (!((_685 == 0) || _863)) {
            _1745 = ((_cloudDensityVolumeInfo.y & 32) != 0);
            _1747 = 0.0f;
            _1748 = 0.0f;
            _1749 = 0.0f;
            _1750 = 0.0f;
            _1751 = 0;
            while(true) {
              if ((uint)_1751 < (uint)_862) {
                if (!((((int)((uint)(1) << _1751)) & _685) == 0)) {
                  _1760 = __3__37__0__0__g_cloudDensityVolumes[_1751]._relativeWorldToLocal[0].x;
                  _1761 = __3__37__0__0__g_cloudDensityVolumes[_1751]._relativeWorldToLocal[1].x;
                  _1762 = __3__37__0__0__g_cloudDensityVolumes[_1751]._relativeWorldToLocal[2].x;
                  _1764 = __3__37__0__0__g_cloudDensityVolumes[_1751]._relativeWorldToLocal[0].y;
                  _1765 = __3__37__0__0__g_cloudDensityVolumes[_1751]._relativeWorldToLocal[1].y;
                  _1766 = __3__37__0__0__g_cloudDensityVolumes[_1751]._relativeWorldToLocal[2].y;
                  _1768 = __3__37__0__0__g_cloudDensityVolumes[_1751]._relativeWorldToLocal[0].z;
                  _1769 = __3__37__0__0__g_cloudDensityVolumes[_1751]._relativeWorldToLocal[1].z;
                  _1770 = __3__37__0__0__g_cloudDensityVolumes[_1751]._relativeWorldToLocal[2].z;
                  _1772 = __3__37__0__0__g_cloudDensityVolumes[_1751]._relativeWorldToLocal[0].w;
                  _1773 = __3__37__0__0__g_cloudDensityVolumes[_1751]._relativeWorldToLocal[1].w;
                  _1774 = __3__37__0__0__g_cloudDensityVolumes[_1751]._relativeWorldToLocal[2].w;
                  _1778 = mad(_1768, _656, mad(_1764, _655, (_1760 * _654))) + _1772;
                  _1782 = mad(_1769, _656, mad(_1765, _655, (_1761 * _654))) + _1773;
                  _1786 = mad(_1770, _656, mad(_1766, _655, (_1762 * _654))) + _1774;
                  _1788 = abs(_1782);
                  _1794 = max((abs(_1778) + -0.5f), max((_1788 + -0.5f), (abs(_1786) + -0.5f)));
                  if (!(_1794 >= 0.0f)) {
                    _1798 = __3__37__0__0__g_cloudDensityVolumes[_1751]._shapeParameter.y;
                    _1801 = max((saturate(_1798) * 0.5f), 0.0001f);
                    _1804 = saturate((_1801 + _1794) / _1801);  // [sem: expr_sat]
                    _1809 = 1.0f - ((_1804 * _1804) * (3.0f - (_1804 * 2.0f)));
                    if (!(_1809 <= 0.0f)) {
                      if (!(_1745) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_1778 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_1782 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_1786 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_1751)) << 3))), 0))).x) > 0.5f)) {
                        _1838 = __3__37__0__0__g_cloudDensityVolumes[_1751]._shapeParameter.x;
                        _1839 = __3__37__0__0__g_cloudDensityVolumes[_1751]._shapeParameter.z;
                        _1840 = __3__37__0__0__g_cloudDensityVolumes[_1751]._shapeParameter.w;
                        _1842 = __3__37__0__0__g_cloudDensityVolumes[_1751]._macroNoiseParameter.x;
                        _1843 = __3__37__0__0__g_cloudDensityVolumes[_1751]._macroNoiseParameter.y;
                        _1844 = __3__37__0__0__g_cloudDensityVolumes[_1751]._macroNoiseParameter.z;
                        _1845 = __3__37__0__0__g_cloudDensityVolumes[_1751]._macroNoiseParameter.w;
                        _1847 = __3__37__0__0__g_cloudDensityVolumes[_1751]._detailNoiseParameter.x;
                        _1848 = __3__37__0__0__g_cloudDensityVolumes[_1751]._detailNoiseParameter.y;
                        _1849 = __3__37__0__0__g_cloudDensityVolumes[_1751]._detailNoiseParameter.z;
                        _1850 = __3__37__0__0__g_cloudDensityVolumes[_1751]._detailNoiseParameter.w;
                        _1852 = __3__37__0__0__g_cloudDensityVolumes[_1751]._modeParameter.x;
                        _1853 = __3__37__0__0__g_cloudDensityVolumes[_1751]._modeParameter.y;
                        _1855 = __3__37__0__0__g_cloudDensityVolumes[_1751]._vortexParameter.x;
                        _1856 = __3__37__0__0__g_cloudDensityVolumes[_1751]._vortexParameter.y;
                        _1857 = __3__37__0__0__g_cloudDensityVolumes[_1751]._vortexParameter.z;
                        _1858 = __3__37__0__0__g_cloudDensityVolumes[_1751]._vortexParameter.w;
                        _1860 = __3__37__0__0__g_cloudDensityVolumes[_1751]._spiralParameter.x;
                        _1861 = __3__37__0__0__g_cloudDensityVolumes[_1751]._spiralParameter.y;
                        _1862 = __3__37__0__0__g_cloudDensityVolumes[_1751]._spiralParameter.z;
                        _1863 = __3__37__0__0__g_cloudDensityVolumes[_1751]._spiralParameter.w;
                        _1865 = __3__37__0__0__g_cloudDensityVolumes[_1751]._animationParameter.x;
                        _1866 = __3__37__0__0__g_cloudDensityVolumes[_1751]._animationParameter.y;
                        _1867 = __3__37__0__0__g_cloudDensityVolumes[_1751]._animationParameter.z;
                        _1868 = __3__37__0__0__g_cloudDensityVolumes[_1751]._animationParameter.w;
                        _1870 = __3__37__0__0__g_cloudDensityVolumes[_1751]._flowParameter.x;
                        _1871 = __3__37__0__0__g_cloudDensityVolumes[_1751]._flowParameter.y;
                        _1872 = __3__37__0__0__g_cloudDensityVolumes[_1751]._flowParameter.z;
                        _1874 = __3__37__0__0__g_cloudDensityVolumes[_1751]._tornadoParameter.x;
                        _1875 = __3__37__0__0__g_cloudDensityVolumes[_1751]._tornadoParameter.y;
                        _1876 = __3__37__0__0__g_cloudDensityVolumes[_1751]._tornadoParameter.z;
                        _1877 = __3__37__0__0__g_cloudDensityVolumes[_1751]._tornadoParameter.w;
                        _1879 = __3__37__0__0__g_cloudDensityVolumes[_1751]._scatteringTint.x;
                        _1880 = __3__37__0__0__g_cloudDensityVolumes[_1751]._scatteringTint.y;
                        _1881 = __3__37__0__0__g_cloudDensityVolumes[_1751]._scatteringTint.z;
                        if (_1745) {
                          _1925 = sqrt((_1786 * _1786) + (_1778 * _1778)) * 2.0f;
                          _1929 = saturate(1.0f - (_1925 / max(_1856, 0.0001f)));  // [sem: expr_sat]
                          _1930 = _time.x * _1868;
                          _1931 = (_1852 == 1);
                          _1932 = (_1852 == 2);
                          if (_1931) {
                            _2009 = exp2(log2(_1929) * max(_1863, 0.0001f));
                            _2011 = max(_1862, 0.0001f);
                            _2015 = _1782 / (((max(_1861, 0.0001f) - _2011) * _2009) + _2011);
                            _2022 = (((_1929 * _1929) * _1855) * ((_1925 * _1857) + _1782)) - (_1929 * _1930);
                            _2023 = sin(_2022);
                            _2024 = cos(_2022);
                            _2027 = (_2024 * _1778) - (_2023 * _1786);
                            _2030 = (_2024 * _1786) + (_2023 * _1778);
                            if (_1932) {
                              _2032 = 0.0f;
                              _2033 = 1.0f;
                              _2034 = _2009;
                              _2035 = _1929;
                              _2036 = _2027;
                              _2037 = _2015;
                              _2038 = _2030;
                              _2058 = _2033;
                              _2059 = _2034;
                              _2060 = _2035;
                              _2061 = _2036;
                              _2062 = _2037;
                              _2063 = _2038;
                              _2064 = max(_2032, ((_1788 * 2.0f) + -1.0f));
                            } else {
                              _2043 = _2009;
                              _2044 = _2027;
                              _2045 = _2015;
                              _2046 = _2030;
                              _2047 = _2044 * 2.0f;
                              _2048 = _2045 * 2.0f;
                              _2049 = _2046 * 2.0f;
                              _2058 = 1.0f;
                              _2059 = _2043;
                              _2060 = _1929;
                              _2061 = _2044;
                              _2062 = _2045;
                              _2063 = _2046;
                              _2064 = (sqrt(((_2048 * _2048) + (_2047 * _2047)) + (_2049 * _2049)) + -1.0f);
                            }
                          } else {
                            if (_1932) {
                              _1936 = saturate(_1782 + 0.5f);  // [sem: expr_sat]
                              _1942 = max(_1874, 0.0001f);
                              _1945 = ((max(_1875, 0.0001f) - _1942) * exp2(log2(_1936) * max(_1876, 0.0001f))) + _1942;
                              _1947 = atan(_1786 / _1778);
                              _1950 = (_1778 < 0.0f);
                              _1951 = (_1778 == 0.0f);
                              _1952 = (_1786 >= 0.0f);
                              _1953 = (_1786 < 0.0f);
                              _1963 = max(((float)((uint)((uint)(_1853)))), 1.0f);
                              _1964 = _1936 * _1857;
                              _1975 = _1945 * _1850;
                              _1977 = max((_1945 - _1975), 0.0f);
                              _1978 = _1925 - _1977;
                              _1979 = _1977 * (acos(min(max(cos(((((_1964 * -6.2831855f) - _1930) + select((_1951 && _1952), 1.5707964f, select((_1951 && _1953), -1.5707964f, select((_1950 && _1953), (_1947 + -3.1415927f), select((_1950 && _1952), (_1947 + 3.1415927f), _1947))))) * _1963) + _1860), -1.0f), 1.0f)) / _1963);
                              _1984 = _1925 - _1945;
                              _1993 = saturate(1.0f - (_1925 / _1945));  // [sem: expr_sat]
                              _1996 = ((_1993 + _1964) * _1855) - _1930;
                              _1997 = sin(_1996);
                              _1998 = cos(_1996);
                              _2032 = ((saturate(_1858) * (((-0.0f - _1984) - _1975) + sqrt((_1978 * _1978) + (_1979 * _1979)))) + _1984);
                              _2033 = _1945;
                              _2034 = 0.0f;
                              _2035 = _1993;
                              _2036 = ((_1998 * _1778) - (_1997 * _1786));
                              _2037 = _1782;
                              _2038 = ((_1998 * _1786) + (_1997 * _1778));
                              _2058 = _2033;
                              _2059 = _2034;
                              _2060 = _2035;
                              _2061 = _2036;
                              _2062 = _2037;
                              _2063 = _2038;
                              _2064 = max(_2032, ((_1788 * 2.0f) + -1.0f));
                            } else {
                              _2043 = 0.0f;
                              _2044 = _1778;
                              _2045 = _1782;
                              _2046 = _1786;
                              _2047 = _2044 * 2.0f;
                              _2048 = _2045 * 2.0f;
                              _2049 = _2046 * 2.0f;
                              _2058 = 1.0f;
                              _2059 = _2043;
                              _2060 = _1929;
                              _2061 = _2044;
                              _2062 = _2045;
                              _2063 = _2046;
                              _2064 = (sqrt(((_2048 * _2048) + (_2047 * _2047)) + (_2049 * _2049)) + -1.0f);
                            }
                          }
                          if (_1843 > 0.0f) {
                            _2067 = _time.x * _1866;
                            _2071 = max(_1842, 0.0001f);
                            _2089 = (_2064 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_2067 * _1870) + _1844) + (_2071 * _2061)), (((_2067 * _1871) + _1845) + (_2071 * _2062)), (((_2067 * _1872) + _1849) + (_2071 * _2063))), 0.0f)).x) + -0.5f) * _1843));
                          } else {
                            _2089 = _2064;
                          }
                          if (_1931 && (_1858 > 0.0f)) {
                            _2094 = atan(_1786 / _1778);
                            _2097 = (_1778 < 0.0f);
                            _2098 = (_1778 == 0.0f);
                            _2099 = (_1786 >= 0.0f);
                            _2100 = (_1786 < 0.0f);
                            _2122 = (_2089 - (((_1858 * 0.5f) * _2060) * cos(((((_1925 * _1857) - _1930) + select((_2098 && _2099), 1.5707964f, select((_2098 && _2100), -1.5707964f, select((_2097 && _2100), (_2094 + -3.1415927f), select((_2097 && _2099), (_2094 + 3.1415927f), _2094))))) * max(((float)((uint)((uint)(_1853)))), 1.0f)) + _1860)));
                          } else {
                            _2122 = _2089;
                          }
                          if (_1932 && (_1877 > 0.0f)) {
                            _2130 = max(_2122, ((_2058 * _1877) - _1925));
                          } else {
                            _2130 = _2122;
                          }
                          _2132 = max(_1840, 0.0001f);
                          _2138 = saturate((((_1839 - (_2059 * _1865)) + _2130) + _2132) / (_2132 * 2.0f));  // [sem: expr_sat]
                          _2143 = 1.0f - ((_2138 * _2138) * (3.0f - (_2138 * 2.0f)));
                          if (!((_2143 >= 1.0f) || ((_1848 <= 0.0f) || (_2143 <= 0.0f)))) {
                            _2150 = _time.x * _1867;
                            _2154 = max(_1847, 0.0001f);
                            // [sem: expr_sat]
                            _2178 = saturate(_2143 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_2150 * _1870) + _1844) + (_2154 * _2061)), (((_2150 * _1871) + _1845) + (_2154 * _2062)), (((_2150 * _1872) + _1849) + (_2154 * _2063))), 0.0f)).x) * _1848) * saturate(1.0f - abs((_2143 * 2.0f) + -1.0f))));
                          } else {
                            _2178 = _2143;  // [sem: expr_sat]
                          }
                          _2180 = (_1809 * _1838) * _2178;
                          _2189 = (_2180 + _1747);
                          _2190 = ((_2180 * _1879) + _1748);
                          _2191 = ((_2180 * _1880) + _1749);
                          _2192 = ((_2180 * _1881) + _1750);
                        } else {
                          _1887 = (max(_1843, 0.0f) * 0.5f) + (max(_1840, 0.0001f) - _1839);
                          if (_1852 == 1) {
                            _1909 = (((_1887 + 1.001f) + max(_1865, 0.0f)) + (max(_1858, 0.0f) * 0.5f));
                            _1910 = (1.0f / max(max(_1861, _1862), 0.0001f));
                          } else {
                            if (_1852 == 2) {
                              _1909 = ((_1887 + 0.001f) + max(max(_1874, _1875), 0.0001f));
                              _1910 = 0.0f;
                            } else {
                              _1909 = (_1887 + 1.001f);
                              _1910 = 1.0f;
                            }
                          }
                          _1911 = _1909 * 0.5f;
                          _1912 = _1910 * _1782;
                          if (_1911 > 0.0f) {
                            if (dot(float3(_1778, _1912, _1786), float3(_1778, _1912, _1786)) < (_1911 * _1911)) {
                              _1925 = sqrt((_1786 * _1786) + (_1778 * _1778)) * 2.0f;
                              _1929 = saturate(1.0f - (_1925 / max(_1856, 0.0001f)));  // [sem: expr_sat]
                              _1930 = _time.x * _1868;
                              _1931 = (_1852 == 1);
                              _1932 = (_1852 == 2);
                              if (_1931) {
                                _2009 = exp2(log2(_1929) * max(_1863, 0.0001f));
                                _2011 = max(_1862, 0.0001f);
                                _2015 = _1782 / (((max(_1861, 0.0001f) - _2011) * _2009) + _2011);
                                _2022 = (((_1929 * _1929) * _1855) * ((_1925 * _1857) + _1782)) - (_1929 * _1930);
                                _2023 = sin(_2022);
                                _2024 = cos(_2022);
                                _2027 = (_2024 * _1778) - (_2023 * _1786);
                                _2030 = (_2024 * _1786) + (_2023 * _1778);
                                if (_1932) {
                                  _2032 = 0.0f;
                                  _2033 = 1.0f;
                                  _2034 = _2009;
                                  _2035 = _1929;
                                  _2036 = _2027;
                                  _2037 = _2015;
                                  _2038 = _2030;
                                  _2058 = _2033;
                                  _2059 = _2034;
                                  _2060 = _2035;
                                  _2061 = _2036;
                                  _2062 = _2037;
                                  _2063 = _2038;
                                  _2064 = max(_2032, ((_1788 * 2.0f) + -1.0f));
                                } else {
                                  _2043 = _2009;
                                  _2044 = _2027;
                                  _2045 = _2015;
                                  _2046 = _2030;
                                  _2047 = _2044 * 2.0f;
                                  _2048 = _2045 * 2.0f;
                                  _2049 = _2046 * 2.0f;
                                  _2058 = 1.0f;
                                  _2059 = _2043;
                                  _2060 = _1929;
                                  _2061 = _2044;
                                  _2062 = _2045;
                                  _2063 = _2046;
                                  _2064 = (sqrt(((_2048 * _2048) + (_2047 * _2047)) + (_2049 * _2049)) + -1.0f);
                                }
                              } else {
                                if (_1932) {
                                  _1936 = saturate(_1782 + 0.5f);  // [sem: expr_sat]
                                  _1942 = max(_1874, 0.0001f);
                                  _1945 = ((max(_1875, 0.0001f) - _1942) * exp2(log2(_1936) * max(_1876, 0.0001f))) + _1942;
                                  _1947 = atan(_1786 / _1778);
                                  _1950 = (_1778 < 0.0f);
                                  _1951 = (_1778 == 0.0f);
                                  _1952 = (_1786 >= 0.0f);
                                  _1953 = (_1786 < 0.0f);
                                  _1963 = max(((float)((uint)((uint)(_1853)))), 1.0f);
                                  _1964 = _1936 * _1857;
                                  _1975 = _1945 * _1850;
                                  _1977 = max((_1945 - _1975), 0.0f);
                                  _1978 = _1925 - _1977;
                                  _1979 = _1977 * (acos(min(max(cos(((((_1964 * -6.2831855f) - _1930) + select((_1951 && _1952), 1.5707964f, select((_1951 && _1953), -1.5707964f, select((_1950 && _1953), (_1947 + -3.1415927f), select((_1950 && _1952), (_1947 + 3.1415927f), _1947))))) * _1963) + _1860), -1.0f), 1.0f)) / _1963);
                                  _1984 = _1925 - _1945;
                                  _1993 = saturate(1.0f - (_1925 / _1945));  // [sem: expr_sat]
                                  _1996 = ((_1993 + _1964) * _1855) - _1930;
                                  _1997 = sin(_1996);
                                  _1998 = cos(_1996);
                                  _2032 = ((saturate(_1858) * (((-0.0f - _1984) - _1975) + sqrt((_1978 * _1978) + (_1979 * _1979)))) + _1984);
                                  _2033 = _1945;
                                  _2034 = 0.0f;
                                  _2035 = _1993;
                                  _2036 = ((_1998 * _1778) - (_1997 * _1786));
                                  _2037 = _1782;
                                  _2038 = ((_1998 * _1786) + (_1997 * _1778));
                                  _2058 = _2033;
                                  _2059 = _2034;
                                  _2060 = _2035;
                                  _2061 = _2036;
                                  _2062 = _2037;
                                  _2063 = _2038;
                                  _2064 = max(_2032, ((_1788 * 2.0f) + -1.0f));
                                } else {
                                  _2043 = 0.0f;
                                  _2044 = _1778;
                                  _2045 = _1782;
                                  _2046 = _1786;
                                  _2047 = _2044 * 2.0f;
                                  _2048 = _2045 * 2.0f;
                                  _2049 = _2046 * 2.0f;
                                  _2058 = 1.0f;
                                  _2059 = _2043;
                                  _2060 = _1929;
                                  _2061 = _2044;
                                  _2062 = _2045;
                                  _2063 = _2046;
                                  _2064 = (sqrt(((_2048 * _2048) + (_2047 * _2047)) + (_2049 * _2049)) + -1.0f);
                                }
                              }
                              if (_1843 > 0.0f) {
                                _2067 = _time.x * _1866;
                                _2071 = max(_1842, 0.0001f);
                                _2089 = (_2064 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_2067 * _1870) + _1844) + (_2071 * _2061)), (((_2067 * _1871) + _1845) + (_2071 * _2062)), (((_2067 * _1872) + _1849) + (_2071 * _2063))), 0.0f)).x) + -0.5f) * _1843));
                              } else {
                                _2089 = _2064;
                              }
                              if (_1931 && (_1858 > 0.0f)) {
                                _2094 = atan(_1786 / _1778);
                                _2097 = (_1778 < 0.0f);
                                _2098 = (_1778 == 0.0f);
                                _2099 = (_1786 >= 0.0f);
                                _2100 = (_1786 < 0.0f);
                                _2122 = (_2089 - (((_1858 * 0.5f) * _2060) * cos(((((_1925 * _1857) - _1930) + select((_2098 && _2099), 1.5707964f, select((_2098 && _2100), -1.5707964f, select((_2097 && _2100), (_2094 + -3.1415927f), select((_2097 && _2099), (_2094 + 3.1415927f), _2094))))) * max(((float)((uint)((uint)(_1853)))), 1.0f)) + _1860)));
                              } else {
                                _2122 = _2089;
                              }
                              if (_1932 && (_1877 > 0.0f)) {
                                _2130 = max(_2122, ((_2058 * _1877) - _1925));
                              } else {
                                _2130 = _2122;
                              }
                              _2132 = max(_1840, 0.0001f);
                              _2138 = saturate((((_1839 - (_2059 * _1865)) + _2130) + _2132) / (_2132 * 2.0f));  // [sem: expr_sat]
                              _2143 = 1.0f - ((_2138 * _2138) * (3.0f - (_2138 * 2.0f)));
                              if (!((_2143 >= 1.0f) || ((_1848 <= 0.0f) || (_2143 <= 0.0f)))) {
                                _2150 = _time.x * _1867;
                                _2154 = max(_1847, 0.0001f);
                                // [sem: expr_sat]
                                _2178 = saturate(_2143 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_2150 * _1870) + _1844) + (_2154 * _2061)), (((_2150 * _1871) + _1845) + (_2154 * _2062)), (((_2150 * _1872) + _1849) + (_2154 * _2063))), 0.0f)).x) * _1848) * saturate(1.0f - abs((_2143 * 2.0f) + -1.0f))));
                              } else {
                                _2178 = _2143;  // [sem: expr_sat]
                              }
                              _2180 = (_1809 * _1838) * _2178;
                              _2189 = (_2180 + _1747);
                              _2190 = ((_2180 * _1879) + _1748);
                              _2191 = ((_2180 * _1880) + _1749);
                              _2192 = ((_2180 * _1881) + _1750);
                            } else {
                              _2189 = _1747;
                              _2190 = _1748;
                              _2191 = _1749;
                              _2192 = _1750;
                            }
                          } else {
                            _2189 = _1747;
                            _2190 = _1748;
                            _2191 = _1749;
                            _2192 = _1750;
                          }
                        }
                      } else {
                        _2189 = _1747;
                        _2190 = _1748;
                        _2191 = _1749;
                        _2192 = _1750;
                      }
                    } else {
                      _2189 = _1747;
                      _2190 = _1748;
                      _2191 = _1749;
                      _2192 = _1750;
                    }
                  } else {
                    _2189 = _1747;
                    _2190 = _1748;
                    _2191 = _1749;
                    _2192 = _1750;
                  }
                } else {
                  _2189 = _1747;
                  _2190 = _1748;
                  _2191 = _1749;
                  _2192 = _1750;
                }
                _2193 = (int)(_1751) + (int)(1);
                if ((uint)_2193 < (uint)16) {
                  _1747 = _2189;
                  _1748 = _2190;
                  _1749 = _2191;
                  _1750 = _2192;
                  _1751 = _2193;
                  continue;
                } else {
                  _2196 = _2189;
                  _2197 = _2190;
                  _2198 = _2191;
                  _2199 = _2192;
                }
              } else {
                _2196 = _1747;
                _2197 = _1748;
                _2198 = _1749;
                _2199 = _1750;
              }
              if (_2196 > 1e-06f) {
                _2202 = max(_2196, 1e-06f);
                _2207 = (_2197 / _2202);
                _2208 = (_2198 / _2202);
                _2209 = (_2199 / _2202);
              } else {
                _2207 = 1.0f;
                _2208 = 1.0f;
                _2209 = 1.0f;
              }
              _2212 = saturate(_2196);  // [sem: _2196_sat]
              _2213 = _2207;
              _2214 = _2208;
              _2215 = _2209;
              break;
            }
          } else {
            _2212 = 0.0f;  // [sem: _2196_sat]
            _2213 = 1.0f;
            _2214 = 1.0f;
            _2215 = 1.0f;
          }
          _2216 = _2212 + _1739;
          if (_2216 > 1e-06f) {
            _2225 = max(_2216, 1e-06f);
            _2230 = (((_2213 * _2212) + _1739) / _2225);
            _2231 = (((_2214 * _2212) + _1739) / _2225);
            _2232 = (((_2215 * _2212) + _1739) / _2225);
          } else {
            _2230 = 1.0f;
            _2231 = 1.0f;
            _2232 = 1.0f;
          }
          _2233 = saturate(_2216);  // [sem: _2216_sat]
          _2235 = _655 - _viewPos.y;
          _2238 = sqrt(_1608 + (_2235 * _2235));
          _2244 = max(1e-06f, (_heightFogScale * 0.0025f));
          _2247 = _2244 * _cloudScroll.x;
          _2248 = _2244 * _cloudScroll.y;
          _2249 = _2244 * _654;
          _2250 = _2244 * _655;
          _2251 = _2244 * _656;
          // [sem: _3__36__0__0__g_texCloudDetail_sampleLod]
          _2277 = __3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_2249 * 6.393882f) - (_2247 * 1.871f)), (_2250 * 6.393882f), ((_2251 * 6.393882f) - (_2248 * 1.871f))), 0.0f);
          _2285 = saturate(1.0f - _heightFogNoiseRange_reserved.x);  // [sem: expr_sat]
          _2293 = select(((uint)_heightFogDensityVolumeInfo.x < (uint)17), _heightFogDensityVolumeInfo.x, 0);
          if (!((_693 == 0) || (_2293 == 0))) {
            _2299 = 0.0f;
            _2300 = 0.0f;
            _2301 = 0.0f;
            _2302 = 0.0f;
            _2303 = 0.0f;
            _2304 = 0.0f;
            _2305 = 0.0f;
            _2306 = 0.0f;
            _2307 = 0;
            while(true) {
              if ((uint)_2307 < (uint)_2293) {
                if (!((((int)((uint)(1) << _2307)) & _693) == 0)) {
                  _2316 = __3__37__0__0__g_heightFogDensityVolumes[_2307]._relativeWorldToLocal[0].x;
                  _2317 = __3__37__0__0__g_heightFogDensityVolumes[_2307]._relativeWorldToLocal[1].x;
                  _2318 = __3__37__0__0__g_heightFogDensityVolumes[_2307]._relativeWorldToLocal[2].x;
                  _2320 = __3__37__0__0__g_heightFogDensityVolumes[_2307]._relativeWorldToLocal[0].y;
                  _2321 = __3__37__0__0__g_heightFogDensityVolumes[_2307]._relativeWorldToLocal[1].y;
                  _2322 = __3__37__0__0__g_heightFogDensityVolumes[_2307]._relativeWorldToLocal[2].y;
                  _2324 = __3__37__0__0__g_heightFogDensityVolumes[_2307]._relativeWorldToLocal[0].z;
                  _2325 = __3__37__0__0__g_heightFogDensityVolumes[_2307]._relativeWorldToLocal[1].z;
                  _2326 = __3__37__0__0__g_heightFogDensityVolumes[_2307]._relativeWorldToLocal[2].z;
                  _2328 = __3__37__0__0__g_heightFogDensityVolumes[_2307]._relativeWorldToLocal[0].w;
                  _2329 = __3__37__0__0__g_heightFogDensityVolumes[_2307]._relativeWorldToLocal[1].w;
                  _2330 = __3__37__0__0__g_heightFogDensityVolumes[_2307]._relativeWorldToLocal[2].w;
                  _2332 = __3__37__0__0__g_heightFogDensityVolumes[_2307]._fogParameter.x;
                  _2333 = __3__37__0__0__g_heightFogDensityVolumes[_2307]._fogParameter.y;
                  _2334 = __3__37__0__0__g_heightFogDensityVolumes[_2307]._fogParameter.z;
                  _2335 = __3__37__0__0__g_heightFogDensityVolumes[_2307]._fogParameter.w;
                  _2337 = __3__37__0__0__g_heightFogDensityVolumes[_2307]._maskParameter.y;
                  _2339 = __3__37__0__0__g_heightFogDensityVolumes[_2307]._shapeParameter.x;
                  _2340 = __3__37__0__0__g_heightFogDensityVolumes[_2307]._shapeParameter.z;
                  _2342 = __3__37__0__0__g_heightFogDensityVolumes[_2307]._scatteringTint.x;
                  _2343 = __3__37__0__0__g_heightFogDensityVolumes[_2307]._scatteringTint.y;
                  _2344 = __3__37__0__0__g_heightFogDensityVolumes[_2307]._scatteringTint.z;
                  _2348 = mad(_2324, _656, mad(_2320, _655, (_2316 * _654))) + _2328;
                  _2352 = mad(_2325, _656, mad(_2321, _655, (_2317 * _654))) + _2329;
                  _2356 = mad(_2326, _656, mad(_2322, _655, (_2318 * _654))) + _2330;
                  _2358 = saturate(_2339) * 0.5f;
                  _2362 = 0.5f - _2358;
                  _2363 = abs(_2348) - _2362;
                  _2364 = abs(_2352) - _2362;
                  _2365 = abs(_2356) - _2362;
                  _2366 = max(_2363, 0.0f);
                  _2367 = max(_2364, 0.0f);
                  _2368 = max(_2365, 0.0f);
                  _2379 = min(max(_2363, max(_2364, _2365)), 0.0f) + (sqrt(((_2367 * _2367) + (_2366 * _2366)) + (_2368 * _2368)) - _2358);
                  if (!(_2379 >= 0.0f)) {
                    _2382 = __3__37__0__0__g_heightFogDensityVolumes[_2307]._shapeParameter.y;
                    _2383 = __3__37__0__0__g_heightFogDensityVolumes[_2307]._maskParameter.x;
                    _2386 = max((saturate(_2383) * 0.5f), 0.0001f);
                    _2388 = saturate(_2382) * 0.25f;
                    bool __branch_chain_2381;
                    if (!(_2388 > 0.0f)) {
                      _2408 = _2379;
                      __branch_chain_2381 = true;
                    } else {
                      if (!(_2379 > ((-0.0f - _2386) - _2388))) {
                        _2408 = _2379;
                        __branch_chain_2381 = true;
                      } else {
                        _2395 = max(_2340, 0.0001f);
                        _2405 = ((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_2395 * _2348), (_2395 * _2352), (_2395 * _2356)), 0.0f)).x)) * _2388) + _2379;
                        if (!(_2405 >= 0.0f)) {
                          _2408 = _2405;
                          __branch_chain_2381 = true;
                        } else {
                          _2418 = 0.0f;
                          __branch_chain_2381 = false;
                        }
                      }
                    }
                    if (__branch_chain_2381) {
                      _2411 = saturate((_2408 + _2386) / _2386);  // [sem: expr_sat]
                      _2418 = (1.0f - ((_2411 * _2411) * (3.0f - (_2411 * 2.0f))));
                    }
                  } else {
                    _2418 = 0.0f;
                  }
                  _2419 = _2418 * _2337;
                  if (!(_2419 <= 0.0f)) {
                    _2438 = (_2419 + _2299);
                    _2439 = ((_2419 * _2332) + _2300);
                    _2440 = ((_2419 * _2333) + _2301);
                    _2441 = ((_2419 * _2334) + _2302);
                    _2442 = ((_2419 * _2335) + _2303);
                    _2443 = ((_2419 * _2342) + _2304);
                    _2444 = ((_2419 * _2343) + _2305);
                    _2445 = ((_2419 * _2344) + _2306);
                  } else {
                    _2438 = _2299;
                    _2439 = _2300;
                    _2440 = _2301;
                    _2441 = _2302;
                    _2442 = _2303;
                    _2443 = _2304;
                    _2444 = _2305;
                    _2445 = _2306;
                  }
                } else {
                  _2438 = _2299;
                  _2439 = _2300;
                  _2440 = _2301;
                  _2441 = _2302;
                  _2442 = _2303;
                  _2443 = _2304;
                  _2444 = _2305;
                  _2445 = _2306;
                }
                _2446 = (int)(_2307) + (int)(1);
                if ((uint)_2446 < (uint)16) {
                  _2299 = _2438;
                  _2300 = _2439;
                  _2301 = _2440;
                  _2302 = _2441;
                  _2303 = _2442;
                  _2304 = _2443;
                  _2305 = _2444;
                  _2306 = _2445;
                  _2307 = _2446;
                  continue;
                } else {
                  _2449 = _2438;
                  _2450 = _2439;
                  _2451 = _2440;
                  _2452 = _2441;
                  _2453 = _2442;
                  _2454 = _2443;
                  _2455 = _2444;
                  _2456 = _2445;
                }
              } else {
                _2449 = _2299;
                _2450 = _2300;
                _2451 = _2301;
                _2452 = _2302;
                _2453 = _2303;
                _2454 = _2304;
                _2455 = _2305;
                _2456 = _2306;
              }
              if (_2449 > 1e-06f) {
                _2459 = 1.0f / _2449;
                _2469 = (_2459 * _2454);
                _2470 = (_2459 * _2455);
                _2471 = (_2459 * _2456);
                _2472 = (_2459 * _2453);
                _2473 = (_2459 * _2450);
                _2474 = (_2459 * _2451);
                _2475 = (_2459 * _2452);
                _2476 = saturate(_2449);  // [sem: _2449_sat]
              } else {
                _2469 = 1.0f;
                _2470 = 1.0f;
                _2471 = 1.0f;
                _2472 = 1.0f;
                _2473 = 0.0f;
                _2474 = 0.0f;
                _2475 = 0.0f;
                _2476 = 0.0f;  // [sem: _2449_sat]
              }
              break;
            }
          } else {
            _2469 = 1.0f;
            _2470 = 1.0f;
            _2471 = 1.0f;
            _2472 = 1.0f;
            _2473 = 0.0f;
            _2474 = 0.0f;
            _2475 = 0.0f;
            _2476 = 0.0f;  // [sem: _2449_sat]
          }
          _2477 = saturate(_2212);  // [sem: _2196_sat_sat]
          _2479 = (1.0f - _2477) * _2476;
          _2486 = (_2477 * (_2230 - _2469)) + _2469;
          _2487 = (_2477 * (_2231 - _2470)) + _2470;
          _2488 = (_2477 * (_2232 - _2471)) + _2471;
          _2503 = exp2((_heightFogFalloff * -0.14426951f) * max(0.001f, (_1594 - _heightFogBaseline))) * _heightFogDensity;
          _2509 = exp2((_2475 * -0.14426951f) * max(0.001f, (_1594 - _2474))) * _2473;
          _2517 = (((_2479 * (_2472 + -1.0f)) + 1.0f) * _678.y) * exp2((((_2479 * (_2475 - _heightFogFalloff)) + _heightFogFalloff) * -0.14426951f) * max(0.001f, ((_1594 - _heightScaleMin) - ((_heightScaleMax - _heightScaleMin) * _678.z))));
          _2518 = _2509 * _2479;
          _2521 = _2517 + (_2503 * (1.0f - _2479));
          _2522 = _2521 + _2518;
          _2523 = (_2522 > 1e-06f);
          if (_2523) {
            _2545 = ((_2521 + (_2518 * _2486)) / _2522);
            _2546 = ((_2521 + (_2518 * _2487)) / _2522);
            _2547 = ((_2521 + (_2518 * _2488)) / _2522);
          } else {
            _2545 = (((_2486 + -1.0f) * _2479) + 1.0f);
            _2546 = (((_2487 + -1.0f) * _2479) + 1.0f);
            _2547 = (((_2488 + -1.0f) * _2479) + 1.0f);
          }
          _2549 = select(_2523, (_2518 / _2522), _2479);
          _2556 = ((saturate(_2238 * 0.0078125f) * 2.0f) * ((((1.0f - _2285) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_2249 * 0.5127f) - _2247), (_2250 * 0.5127f), ((_2251 * 0.5127f) - _2248)), 0.0f)).x))) * (((0.5f - _2277.x) * saturate((_2238 + -300.0f) * 0.0025f)) + _2277.x)) + _2285)) * ((lerp(_2503, _2509, _2479)) + _2517);
          _2557 = _655 - _cloudAltitude;
          _2559 = (_1613 + _2557) / _cloudThickness;
          if (!(_sunDirection.y > 0.0f)) {
            if (!(_sunDirection.y > _moonDirection.y)) {
              _2569 = _moonDirection.x;
              _2570 = _moonDirection.y;
              _2571 = _moonDirection.z;
            } else {
              _2569 = _sunDirection.x;
              _2570 = _sunDirection.y;
              _2571 = _sunDirection.z;
            }
          } else {
            _2569 = _sunDirection.x;
            _2570 = _sunDirection.y;
            _2571 = _sunDirection.z;
          }
          _2572 = (_2570 > 0.0f);
          _2581 = ((0.5f - (((float)((int)((int)((int)(uint)(_2572)) - (int)((int)(uint)((int)(_2570 < 0.0f)))))) * 0.5f)) * _cloudThickness) + _1614;
          if (_655 < _1614) {
            _2584 = dot(float3(0.0f, 1.0f, 0.0f), float3(_2569, _2570, _2571));
            _2590 = select((abs(_2584) < 1e-08f), 1e+08f, ((_2581 - dot(float3(0.0f, 1.0f, 0.0f), float3(_654, _655, _656))) / _2584));
            _2596 = ((_2590 * _2569) + _654);
            _2597 = _2581;
            _2598 = ((_2590 * _2571) + _656);
          } else {
            _2596 = _654;
            _2597 = _655;
            _2598 = _656;
          }
          _2612 = _cloudScatteringCoefficient / _distanceScale;
          _2617 = abs(_2570);
          _2619 = saturate(_2617 * 4.0f);  // [sem: expr_sat]
          _2621 = (_2619 * _2619) * exp2(((_distanceScale * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3((((_2596 - _viewPos.x) * 5e-05f) + 0.5f), ((_2597 - _cloudAltitude) / _cloudThickness), (((_2598 - _viewPos.z) * 5e-05f) + 0.5f)), 0.0f)).x)) * _2612);
          _2627 = ((1.0f - _2621) * saturate((_2557 - _cloudThickness) * 0.1f)) + _2621;
          _2630 = -0.0f - _2612;
          _2631 = (log2(_2627) * 0.6931472f) / _2630;
          _2635 = (log2(max(_2627, 0.5f)) * 0.6931472f) / _2630;
          bool __branch_chain_2595;
          if ((_2559 >= 0.0f) && (_2559 <= 1.0f)) {
            _2642 = 16;
            __branch_chain_2595 = true;
          } else {
            if (_2212 > 0.001f) {
              _2642 = 8;
              __branch_chain_2595 = true;
            } else {
              _4888 = _2631;
              _4889 = _2635;
              __branch_chain_2595 = false;
            }
          }
          if (__branch_chain_2595) {
            if (_2233 > 0.001f) {
              if ((!(_2212 > 0.001f)) || ((_2642 & _cloudDensityVolumeInfo.y) == 0)) {
                _2740 = (_655 - _1614) / _cloudThickness;
                if (((_2740 >= 0.0f) && (_2740 <= 1.0f)) && (_2617 > 0.001f)) {
                  _2755 = min(300.0f, (((_1614 - _655) + select(_2572, _cloudThickness, 0.0f)) / _2570));
                } else {
                  _2755 = 300.0f;
                }
                if (!((uint)((int)((uint)((uint)(_cloudDensityVolumeInfo.x)) + (uint)(-1))) > (uint)15)) {
                  if ((_cloudDensityVolumeInfo.y & 1) == 0) {
                    _2960 = 0.0f;
                    _2961 = 3.4028235e+38f;
                    _2962 = ((int)((uint)((uint)(1) << (_cloudDensityVolumeInfo.x & 31)) + (uint)(-1)));
                  } else {
                    _2767 = 0;
                    _2768 = 3.4028235e+38f;
                    _2769 = 0.0f;
                    _2770 = 0;
                    while(true) {
                      if ((uint)_2767 < (uint)_cloudDensityVolumeInfo.x) {
                        _2775 = __3__37__0__0__g_cloudDensityVolumes[_2767]._relativeWorldToLocal[0].x;
                        _2776 = __3__37__0__0__g_cloudDensityVolumes[_2767]._relativeWorldToLocal[1].x;
                        _2777 = __3__37__0__0__g_cloudDensityVolumes[_2767]._relativeWorldToLocal[2].x;
                        _2779 = __3__37__0__0__g_cloudDensityVolumes[_2767]._relativeWorldToLocal[0].y;
                        _2780 = __3__37__0__0__g_cloudDensityVolumes[_2767]._relativeWorldToLocal[1].y;
                        _2781 = __3__37__0__0__g_cloudDensityVolumes[_2767]._relativeWorldToLocal[2].y;
                        _2783 = __3__37__0__0__g_cloudDensityVolumes[_2767]._relativeWorldToLocal[0].z;
                        _2784 = __3__37__0__0__g_cloudDensityVolumes[_2767]._relativeWorldToLocal[1].z;
                        _2785 = __3__37__0__0__g_cloudDensityVolumes[_2767]._relativeWorldToLocal[2].z;
                        _2787 = __3__37__0__0__g_cloudDensityVolumes[_2767]._relativeWorldToLocal[0].w;
                        _2788 = __3__37__0__0__g_cloudDensityVolumes[_2767]._relativeWorldToLocal[1].w;
                        _2789 = __3__37__0__0__g_cloudDensityVolumes[_2767]._relativeWorldToLocal[2].w;
                        _2793 = mad(_2783, _656, mad(_2779, _655, (_2775 * _654))) + _2787;
                        _2797 = mad(_2784, _656, mad(_2780, _655, (_2776 * _654))) + _2788;
                        _2801 = mad(_2785, _656, mad(_2781, _655, (_2777 * _654))) + _2789;
                        _2804 = mad(_2783, _2571, mad(_2779, _2570, (_2775 * _2569)));
                        _2807 = mad(_2784, _2571, mad(_2780, _2570, (_2776 * _2569)));
                        _2810 = mad(_2785, _2571, mad(_2781, _2570, (_2777 * _2569)));
                        _2811 = abs(_2804);
                        if (!(_2811 < 1e-06f) || !(abs(_2793) > 0.5f)) {
                          _2817 = abs(_2807);
                          if (!(_2817 < 1e-06f) || !(abs(_2797) > 0.5f)) {
                            _2823 = abs(_2810);
                            if (!(_2823 < 1e-06f) || !(abs(_2801) > 0.5f)) {
                              _2838 = max(_2811, 1e-06f) * select((_2804 < 0.0f), -1.0f, 1.0f);
                              _2839 = max(_2817, 1e-06f) * select((_2807 < 0.0f), -1.0f, 1.0f);
                              _2840 = max(_2823, 1e-06f) * select((_2810 < 0.0f), -1.0f, 1.0f);
                              _2844 = (-0.5f - _2793) / _2838;
                              _2845 = (-0.5f - _2797) / _2839;
                              _2846 = (-0.5f - _2801) / _2840;
                              _2850 = (0.5f - _2793) / _2838;
                              _2851 = (0.5f - _2797) / _2839;
                              _2852 = (0.5f - _2801) / _2840;
                              _2863 = max(max(max(min(_2844, _2850), min(_2845, _2851)), min(_2846, _2852)), 0.0f);
                              _2864 = min(min(min(max(_2844, _2850), max(_2845, _2851)), max(_2846, _2852)), 3.4028235e+38f);
                              if (!(_2864 < _2863)) {
                                _2868 = __3__37__0__0__g_cloudDensityVolumes[_2767]._shapeParameter.z;
                                _2869 = __3__37__0__0__g_cloudDensityVolumes[_2767]._shapeParameter.w;
                                _2871 = __3__37__0__0__g_cloudDensityVolumes[_2767]._macroNoiseParameter.y;
                                _2873 = __3__37__0__0__g_cloudDensityVolumes[_2767]._modeParameter.x;
                                _2876 = __3__37__0__0__g_cloudDensityVolumes[_2767]._tornadoParameter.x;
                                _2877 = __3__37__0__0__g_cloudDensityVolumes[_2767]._tornadoParameter.y;
                                _2882 = (max(_2871, 0.0f) * 0.5f) + (max(_2869, 0.0001f) - _2868);
                                if (_2873 == 1) {
                                  _2887 = __3__37__0__0__g_cloudDensityVolumes[_2767]._animationParameter.x;
                                  _2888 = __3__37__0__0__g_cloudDensityVolumes[_2767]._spiralParameter.z;
                                  _2889 = __3__37__0__0__g_cloudDensityVolumes[_2767]._spiralParameter.y;
                                  _2891 = __3__37__0__0__g_cloudDensityVolumes[_2767]._vortexParameter.w;
                                  _2910 = (((_2882 + 1.001f) + max(_2887, 0.0f)) + (max(_2891, 0.0f) * 0.5f));
                                  _2911 = (1.0f / max(max(_2889, _2888), 0.0001f));
                                } else {
                                  if (_2873 == 2) {
                                    _2910 = ((_2882 + 0.001f) + max(max(_2876, _2877), 0.0001f));
                                    _2911 = 0.0f;
                                  } else {
                                    _2910 = (_2882 + 1.001f);
                                    _2911 = 1.0f;
                                  }
                                }
                                _2912 = _2910 * 0.5f;
                                if (!(_2912 <= 0.0f)) {
                                  _2915 = _2911 * _2797;
                                  _2916 = _2911 * _2807;
                                  _2917 = dot(float3(_2804, _2916, _2810), float3(_2804, _2916, _2810));
                                  _2920 = dot(float3(_2793, _2915, _2801), float3(_2793, _2915, _2801)) - (_2912 * _2912);
                                  if (_2917 < 1e-12f) {
                                    _2941 = (_2920 < 0.0f);
                                    _2942 = _2863;
                                    _2943 = _2864;
                                    if (_2941) {
                                      _2950 = min(_2768, _2942);
                                      _2951 = max(_2769, _2943);
                                      _2952 = ((int)(_2770) | (int)((int)((uint)(1) << _2767)));
                                    } else {
                                      _2950 = _2768;
                                      _2951 = _2769;
                                      _2952 = _2770;
                                    }
                                  } else {
                                    _2925 = dot(float3(_2793, _2915, _2801), float3(_2804, _2916, _2810));
                                    _2928 = (_2925 * _2925) - (_2920 * _2917);
                                    if (!(_2928 < 0.0f)) {
                                      _2931 = sqrt(_2928);
                                      _2935 = max(_2863, (((-0.0f - _2925) - _2931) / _2917));
                                      _2938 = min(_2864, ((_2931 - _2925) / _2917));
                                      _2941 = (_2938 >= _2935);
                                      _2942 = _2935;
                                      _2943 = _2938;
                                      if (_2941) {
                                        _2950 = min(_2768, _2942);
                                        _2951 = max(_2769, _2943);
                                        _2952 = ((int)(_2770) | (int)((int)((uint)(1) << _2767)));
                                      } else {
                                        _2950 = _2768;
                                        _2951 = _2769;
                                        _2952 = _2770;
                                      }
                                    } else {
                                      _2950 = _2768;
                                      _2951 = _2769;
                                      _2952 = _2770;
                                    }
                                  }
                                } else {
                                  _2950 = _2768;
                                  _2951 = _2769;
                                  _2952 = _2770;
                                }
                              } else {
                                _2950 = _2768;
                                _2951 = _2769;
                                _2952 = _2770;
                              }
                            } else {
                              _2950 = _2768;
                              _2951 = _2769;
                              _2952 = _2770;
                            }
                          } else {
                            _2950 = _2768;
                            _2951 = _2769;
                            _2952 = _2770;
                          }
                        } else {
                          _2950 = _2768;
                          _2951 = _2769;
                          _2952 = _2770;
                        }
                        _2953 = (int)(_2767) + (int)(1);
                        if ((uint)_2953 < (uint)16) {
                          _2767 = _2953;
                          _2768 = _2950;
                          _2769 = _2951;
                          _2770 = _2952;
                          continue;
                        } else {
                          _2956 = _2950;
                          _2957 = _2951;
                          _2958 = _2952;
                        }
                      } else {
                        _2956 = _2768;
                        _2957 = _2769;
                        _2958 = _2770;
                      }
                      _2960 = _2956;
                      _2961 = _2957;
                      _2962 = _2958;
                      break;
                    }
                  }
                } else {
                  _2960 = 3.4028235e+38f;
                  _2961 = 0.0f;
                  _2962 = 0;
                }
                _2963 = _2755 * 0.2f;
                _2967 = _2755 * 0.1f;
                _2975 = 0.0f;
                _2976 = _2963;
                _2977 = (_2963 * _2569);
                _2978 = (_2963 * _2570);
                _2979 = (_2963 * _2571);
                _2980 = _2967;
                _2981 = ((_2967 * _2569) + _654);
                _2982 = ((_2967 * _2570) + _655);
                _2983 = ((_2967 * _2571) + _656);
                _2984 = 0;
                while(true) {
                  _2988 = select(((_2980 >= _2960) && (_2980 <= _2961)), _2962, 0);
                  _2989 = _2982 + _earthRadius;
                  _2993 = (_2983 * _2983) + (_2981 * _2981);
                  _2998 = -0.0f - _earthRadius;
                  _2999 = sqrt(_2993 + (_2989 * _2989)) - _earthRadius;
                  _3003 = _2981 - _viewPos.x;
                  _3004 = _2983 - _viewPos.z;
                  _3008 = sqrt((_3003 * _3003) + (_3004 * _3004));
                  _3014 = max(((_3008 * _3008) + -400000.0f), 0.0f) * 1e-06f;
                  _3019 = ((_2999 - _cloudAltitude) + _3014) / _cloudThickness;
                  _3020 = (_2988 == 0);
                  if (!(_3020) || ((_3020) && (!((_3019 < 0.0f) || (_3019 > 1.0f))))) {
                    _3036 = _cloudAltitude - _3014;
                    _3041 = _cloudDetailScale * 0.004f;
                    _3043 = _cloudBaseScale * 0.0004f;
                    _3044 = _earthRadius + _2982;
                    _3050 = ((_2998 - _3036) + sqrt(_2993 + (_3044 * _3044))) / _cloudThickness;
                    if (!((_3050 < 0.0f) || (_3050 > 1.0f))) {
                      _3094 = (((_cloudScrollMultiplier * 0.001f) * _cloudFlow) * _time.x) + _cloudSeed;
                      _3095 = _2982 - _3036;
                      _3111 = _3041 / _3043;
                      _3112 = _3111 * _3043;
                      _3114 = _3111 * _3094;
                      _3126 = saturate(max((_3008 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                      _3130 = (4.0f - (_3126 * 3.0f)) * (_cloudDetailScale * 0.001884f);
                      _3134 = _3112 * 4.355f;
                      _3153 = 1.0f - sqrt(saturate((1.0f - _3050) * 1.4285715f));
                      // [sem: expr_sat]
                      _3169 = saturate(saturate((((saturate((_cloudBaseDensity * 0.5f) + 0.175f) * 3.0f) + -1.5f) + (((float4)(__3__36__0__0__g_climateTex2.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((((_2981 / _climateTextureOnePixelMeter.x) + ((float)((int)((int)(_climateTextureSize.x) >> 1)))) / ((float)((int)(_climateTextureSize.x)))), (1.0f - (((_2983 / _climateTextureOnePixelMeter.y) + ((float)((int)((int)(_climateTextureSize.y) >> 1)))) / ((float)((int)(_climateTextureSize.y)))))), 0.0f))).x)) + ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_3043 * (_2981 - _cloudScroll.x)), ((_3043 * _3095) - _3094), (_3043 * (_2983 - _cloudScroll.y))), 0.0f)).x) + -0.5f) * ((_cloudBaseContrast * 10.0f) + 1.0f))) - max((_3153 * 0.5f), ((_3153 * _3153) * _3153))) * saturate(_3050 * 10.0f);
                      _3172 = ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_3130 * _2981) - (_3134 * _cloudScroll.x)), ((_3130 * _3095) - (_3114 * 4.355f)), ((_3130 * _2983) - (_3134 * _cloudScroll.y))), 0.0f)).x) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_3041 * _2981) - (_3112 * _cloudScroll.x)), ((_3041 * _3095) - _3114), ((_3041 * _2983) - (_3112 * _cloudScroll.y))), 0.0f)).x))) * ((saturate(_3050 * 4.0f) * 0.8f) + 0.2f)) * _cloudDetailRatio;
                      _3173 = _3172 * ((_3126 * 0.4f) + 0.1f);
                      _3185 = (saturate((_3169 - _3172) / (1.0f - _3172)) * _cloudAlpha);
                      _3186 = (saturate((_3169 - _3173) / (1.0f - _3173)) * _cloudAlpha);
                    } else {
                      _3185 = 0.0f;
                      _3186 = 0.0f;
                    }
                    _3190 = select(((uint)_cloudDensityVolumeInfo.x < (uint)17), _cloudDensityVolumeInfo.x, 0);
                    if (!(_3020 || (_3190 == 0))) {
                      _3196 = ((_cloudDensityVolumeInfo.y & 32) != 0);
                      _3198 = 0.0f;
                      _3199 = 0;
                      while(true) {
                        if ((uint)_3199 < (uint)_3190) {
                          if (!((((int)((uint)(1) << _3199)) & _2988) == 0)) {
                            _3208 = __3__37__0__0__g_cloudDensityVolumes[_3199]._relativeWorldToLocal[0].x;
                            _3209 = __3__37__0__0__g_cloudDensityVolumes[_3199]._relativeWorldToLocal[1].x;
                            _3210 = __3__37__0__0__g_cloudDensityVolumes[_3199]._relativeWorldToLocal[2].x;
                            _3212 = __3__37__0__0__g_cloudDensityVolumes[_3199]._relativeWorldToLocal[0].y;
                            _3213 = __3__37__0__0__g_cloudDensityVolumes[_3199]._relativeWorldToLocal[1].y;
                            _3214 = __3__37__0__0__g_cloudDensityVolumes[_3199]._relativeWorldToLocal[2].y;
                            _3216 = __3__37__0__0__g_cloudDensityVolumes[_3199]._relativeWorldToLocal[0].z;
                            _3217 = __3__37__0__0__g_cloudDensityVolumes[_3199]._relativeWorldToLocal[1].z;
                            _3218 = __3__37__0__0__g_cloudDensityVolumes[_3199]._relativeWorldToLocal[2].z;
                            _3220 = __3__37__0__0__g_cloudDensityVolumes[_3199]._relativeWorldToLocal[0].w;
                            _3221 = __3__37__0__0__g_cloudDensityVolumes[_3199]._relativeWorldToLocal[1].w;
                            _3222 = __3__37__0__0__g_cloudDensityVolumes[_3199]._relativeWorldToLocal[2].w;
                            _3226 = mad(_3216, _2983, mad(_3212, _2982, (_3208 * _2981))) + _3220;
                            _3230 = mad(_3217, _2983, mad(_3213, _2982, (_3209 * _2981))) + _3221;
                            _3234 = mad(_3218, _2983, mad(_3214, _2982, (_3210 * _2981))) + _3222;
                            _3236 = abs(_3230);
                            _3242 = max((abs(_3226) + -0.5f), max((_3236 + -0.5f), (abs(_3234) + -0.5f)));
                            if (!(_3242 >= 0.0f)) {
                              _3246 = __3__37__0__0__g_cloudDensityVolumes[_3199]._shapeParameter.y;
                              _3249 = max((saturate(_3246) * 0.5f), 0.0001f);
                              _3252 = saturate((_3249 + _3242) / _3249);  // [sem: expr_sat]
                              _3257 = 1.0f - ((_3252 * _3252) * (3.0f - (_3252 * 2.0f)));
                              if (!(_3257 <= 0.0f)) {
                                if (!(_3196) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_3226 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_3230 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_3234 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_3199)) << 3))), 0))).x) > 0.5f)) {
                                  _3286 = __3__37__0__0__g_cloudDensityVolumes[_3199]._shapeParameter.x;
                                  _3287 = __3__37__0__0__g_cloudDensityVolumes[_3199]._shapeParameter.z;
                                  _3288 = __3__37__0__0__g_cloudDensityVolumes[_3199]._shapeParameter.w;
                                  _3290 = __3__37__0__0__g_cloudDensityVolumes[_3199]._macroNoiseParameter.x;
                                  _3291 = __3__37__0__0__g_cloudDensityVolumes[_3199]._macroNoiseParameter.y;
                                  _3292 = __3__37__0__0__g_cloudDensityVolumes[_3199]._macroNoiseParameter.z;
                                  _3293 = __3__37__0__0__g_cloudDensityVolumes[_3199]._macroNoiseParameter.w;
                                  _3295 = __3__37__0__0__g_cloudDensityVolumes[_3199]._detailNoiseParameter.x;
                                  _3296 = __3__37__0__0__g_cloudDensityVolumes[_3199]._detailNoiseParameter.y;
                                  _3297 = __3__37__0__0__g_cloudDensityVolumes[_3199]._detailNoiseParameter.z;
                                  _3298 = __3__37__0__0__g_cloudDensityVolumes[_3199]._detailNoiseParameter.w;
                                  _3300 = __3__37__0__0__g_cloudDensityVolumes[_3199]._modeParameter.x;
                                  _3301 = __3__37__0__0__g_cloudDensityVolumes[_3199]._modeParameter.y;
                                  _3303 = __3__37__0__0__g_cloudDensityVolumes[_3199]._vortexParameter.x;
                                  _3304 = __3__37__0__0__g_cloudDensityVolumes[_3199]._vortexParameter.y;
                                  _3305 = __3__37__0__0__g_cloudDensityVolumes[_3199]._vortexParameter.z;
                                  _3306 = __3__37__0__0__g_cloudDensityVolumes[_3199]._vortexParameter.w;
                                  _3308 = __3__37__0__0__g_cloudDensityVolumes[_3199]._spiralParameter.x;
                                  _3309 = __3__37__0__0__g_cloudDensityVolumes[_3199]._spiralParameter.y;
                                  _3310 = __3__37__0__0__g_cloudDensityVolumes[_3199]._spiralParameter.z;
                                  _3311 = __3__37__0__0__g_cloudDensityVolumes[_3199]._spiralParameter.w;
                                  _3313 = __3__37__0__0__g_cloudDensityVolumes[_3199]._animationParameter.x;
                                  _3314 = __3__37__0__0__g_cloudDensityVolumes[_3199]._animationParameter.y;
                                  _3315 = __3__37__0__0__g_cloudDensityVolumes[_3199]._animationParameter.z;
                                  _3316 = __3__37__0__0__g_cloudDensityVolumes[_3199]._animationParameter.w;
                                  _3318 = __3__37__0__0__g_cloudDensityVolumes[_3199]._flowParameter.x;
                                  _3319 = __3__37__0__0__g_cloudDensityVolumes[_3199]._flowParameter.y;
                                  _3320 = __3__37__0__0__g_cloudDensityVolumes[_3199]._flowParameter.z;
                                  _3322 = __3__37__0__0__g_cloudDensityVolumes[_3199]._tornadoParameter.x;
                                  _3323 = __3__37__0__0__g_cloudDensityVolumes[_3199]._tornadoParameter.y;
                                  _3324 = __3__37__0__0__g_cloudDensityVolumes[_3199]._tornadoParameter.z;
                                  _3325 = __3__37__0__0__g_cloudDensityVolumes[_3199]._tornadoParameter.w;
                                  if (_3196) {
                                    _3369 = sqrt((_3234 * _3234) + (_3226 * _3226)) * 2.0f;
                                    _3373 = saturate(1.0f - (_3369 / max(_3304, 0.0001f)));  // [sem: expr_sat]
                                    _3374 = _time.x * _3316;
                                    _3375 = (_3300 == 1);
                                    _3376 = (_3300 == 2);
                                    if (_3375) {
                                      _3453 = exp2(log2(_3373) * max(_3311, 0.0001f));
                                      _3455 = max(_3310, 0.0001f);
                                      _3459 = _3230 / (((max(_3309, 0.0001f) - _3455) * _3453) + _3455);
                                      _3466 = (((_3373 * _3373) * _3303) * ((_3369 * _3305) + _3230)) - (_3373 * _3374);
                                      _3467 = sin(_3466);
                                      _3468 = cos(_3466);
                                      _3471 = (_3468 * _3226) - (_3467 * _3234);
                                      _3474 = (_3468 * _3234) + (_3467 * _3226);
                                      if (_3376) {
                                        _3476 = 0.0f;
                                        _3477 = 1.0f;
                                        _3478 = _3453;
                                        _3479 = _3373;
                                        _3480 = _3471;
                                        _3481 = _3459;
                                        _3482 = _3474;
                                        _3502 = _3477;
                                        _3503 = _3478;
                                        _3504 = _3479;
                                        _3505 = _3480;
                                        _3506 = _3481;
                                        _3507 = _3482;
                                        _3508 = max(_3476, ((_3236 * 2.0f) + -1.0f));
                                      } else {
                                        _3487 = _3453;
                                        _3488 = _3471;
                                        _3489 = _3459;
                                        _3490 = _3474;
                                        _3491 = _3488 * 2.0f;
                                        _3492 = _3489 * 2.0f;
                                        _3493 = _3490 * 2.0f;
                                        _3502 = 1.0f;
                                        _3503 = _3487;
                                        _3504 = _3373;
                                        _3505 = _3488;
                                        _3506 = _3489;
                                        _3507 = _3490;
                                        _3508 = (sqrt(((_3492 * _3492) + (_3491 * _3491)) + (_3493 * _3493)) + -1.0f);
                                      }
                                    } else {
                                      if (_3376) {
                                        _3380 = saturate(_3230 + 0.5f);  // [sem: expr_sat]
                                        _3386 = max(_3322, 0.0001f);
                                        _3389 = ((max(_3323, 0.0001f) - _3386) * exp2(log2(_3380) * max(_3324, 0.0001f))) + _3386;
                                        _3391 = atan(_3234 / _3226);
                                        _3394 = (_3226 < 0.0f);
                                        _3395 = (_3226 == 0.0f);
                                        _3396 = (_3234 >= 0.0f);
                                        _3397 = (_3234 < 0.0f);
                                        _3407 = max(((float)((uint)((uint)(_3301)))), 1.0f);
                                        _3408 = _3380 * _3305;
                                        _3419 = _3389 * _3298;
                                        _3421 = max((_3389 - _3419), 0.0f);
                                        _3422 = _3369 - _3421;
                                        _3423 = _3421 * (acos(min(max(cos(((((_3408 * -6.2831855f) - _3374) + select((_3395 && _3396), 1.5707964f, select((_3395 && _3397), -1.5707964f, select((_3394 && _3397), (_3391 + -3.1415927f), select((_3394 && _3396), (_3391 + 3.1415927f), _3391))))) * _3407) + _3308), -1.0f), 1.0f)) / _3407);
                                        _3428 = _3369 - _3389;
                                        _3437 = saturate(1.0f - (_3369 / _3389));  // [sem: expr_sat]
                                        _3440 = ((_3437 + _3408) * _3303) - _3374;
                                        _3441 = sin(_3440);
                                        _3442 = cos(_3440);
                                        _3476 = ((saturate(_3306) * (((-0.0f - _3428) - _3419) + sqrt((_3422 * _3422) + (_3423 * _3423)))) + _3428);
                                        _3477 = _3389;
                                        _3478 = 0.0f;
                                        _3479 = _3437;
                                        _3480 = ((_3442 * _3226) - (_3441 * _3234));
                                        _3481 = _3230;
                                        _3482 = ((_3442 * _3234) + (_3441 * _3226));
                                        _3502 = _3477;
                                        _3503 = _3478;
                                        _3504 = _3479;
                                        _3505 = _3480;
                                        _3506 = _3481;
                                        _3507 = _3482;
                                        _3508 = max(_3476, ((_3236 * 2.0f) + -1.0f));
                                      } else {
                                        _3487 = 0.0f;
                                        _3488 = _3226;
                                        _3489 = _3230;
                                        _3490 = _3234;
                                        _3491 = _3488 * 2.0f;
                                        _3492 = _3489 * 2.0f;
                                        _3493 = _3490 * 2.0f;
                                        _3502 = 1.0f;
                                        _3503 = _3487;
                                        _3504 = _3373;
                                        _3505 = _3488;
                                        _3506 = _3489;
                                        _3507 = _3490;
                                        _3508 = (sqrt(((_3492 * _3492) + (_3491 * _3491)) + (_3493 * _3493)) + -1.0f);
                                      }
                                    }
                                    if (_3291 > 0.0f) {
                                      _3511 = _time.x * _3314;
                                      _3515 = max(_3290, 0.0001f);
                                      _3533 = (_3508 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_3511 * _3318) + _3292) + (_3515 * _3505)), (((_3511 * _3319) + _3293) + (_3515 * _3506)), (((_3511 * _3320) + _3297) + (_3515 * _3507))), 0.0f)).x) + -0.5f) * _3291));
                                    } else {
                                      _3533 = _3508;
                                    }
                                    if (_3375 && (_3306 > 0.0f)) {
                                      _3538 = atan(_3234 / _3226);
                                      _3541 = (_3226 < 0.0f);
                                      _3542 = (_3226 == 0.0f);
                                      _3543 = (_3234 >= 0.0f);
                                      _3544 = (_3234 < 0.0f);
                                      _3566 = (_3533 - (((_3306 * 0.5f) * _3504) * cos(((((_3369 * _3305) - _3374) + select((_3542 && _3543), 1.5707964f, select((_3542 && _3544), -1.5707964f, select((_3541 && _3544), (_3538 + -3.1415927f), select((_3541 && _3543), (_3538 + 3.1415927f), _3538))))) * max(((float)((uint)((uint)(_3301)))), 1.0f)) + _3308)));
                                    } else {
                                      _3566 = _3533;
                                    }
                                    if (_3376 && (_3325 > 0.0f)) {
                                      _3574 = max(_3566, ((_3502 * _3325) - _3369));
                                    } else {
                                      _3574 = _3566;
                                    }
                                    _3576 = max(_3288, 0.0001f);
                                    _3582 = saturate((((_3287 - (_3503 * _3313)) + _3574) + _3576) / (_3576 * 2.0f));  // [sem: expr_sat]
                                    _3587 = 1.0f - ((_3582 * _3582) * (3.0f - (_3582 * 2.0f)));
                                    if (!((_3587 >= 1.0f) || ((((_cloudDensityVolumeInfo.y & 2) != 0) || (_3296 <= 0.0f)) || (_3587 <= 0.0f)))) {
                                      _3595 = _time.x * _3315;
                                      _3599 = max(_3295, 0.0001f);
                                      // [sem: expr_sat]
                                      _3623 = saturate(_3587 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_3595 * _3318) + _3292) + (_3599 * _3505)), (((_3595 * _3319) + _3293) + (_3599 * _3506)), (((_3595 * _3320) + _3297) + (_3599 * _3507))), 0.0f)).x) * _3296) * saturate(1.0f - abs((_3587 * 2.0f) + -1.0f))));
                                    } else {
                                      _3623 = _3587;  // [sem: expr_sat]
                                    }
                                    _3628 = (((_3257 * _3286) * _3623) + _3198);
                                  } else {
                                    _3331 = (max(_3291, 0.0f) * 0.5f) + (max(_3288, 0.0001f) - _3287);
                                    if (_3300 == 1) {
                                      _3353 = (((_3331 + 1.001f) + max(_3313, 0.0f)) + (max(_3306, 0.0f) * 0.5f));
                                      _3354 = (1.0f / max(max(_3309, _3310), 0.0001f));
                                    } else {
                                      if (_3300 == 2) {
                                        _3353 = ((_3331 + 0.001f) + max(max(_3322, _3323), 0.0001f));
                                        _3354 = 0.0f;
                                      } else {
                                        _3353 = (_3331 + 1.001f);
                                        _3354 = 1.0f;
                                      }
                                    }
                                    _3355 = _3353 * 0.5f;
                                    _3356 = _3354 * _3230;
                                    if (_3355 > 0.0f) {
                                      if (dot(float3(_3226, _3356, _3234), float3(_3226, _3356, _3234)) < (_3355 * _3355)) {
                                        _3369 = sqrt((_3234 * _3234) + (_3226 * _3226)) * 2.0f;
                                        _3373 = saturate(1.0f - (_3369 / max(_3304, 0.0001f)));  // [sem: expr_sat]
                                        _3374 = _time.x * _3316;
                                        _3375 = (_3300 == 1);
                                        _3376 = (_3300 == 2);
                                        if (_3375) {
                                          _3453 = exp2(log2(_3373) * max(_3311, 0.0001f));
                                          _3455 = max(_3310, 0.0001f);
                                          _3459 = _3230 / (((max(_3309, 0.0001f) - _3455) * _3453) + _3455);
                                          _3466 = (((_3373 * _3373) * _3303) * ((_3369 * _3305) + _3230)) - (_3373 * _3374);
                                          _3467 = sin(_3466);
                                          _3468 = cos(_3466);
                                          _3471 = (_3468 * _3226) - (_3467 * _3234);
                                          _3474 = (_3468 * _3234) + (_3467 * _3226);
                                          if (_3376) {
                                            _3476 = 0.0f;
                                            _3477 = 1.0f;
                                            _3478 = _3453;
                                            _3479 = _3373;
                                            _3480 = _3471;
                                            _3481 = _3459;
                                            _3482 = _3474;
                                            _3502 = _3477;
                                            _3503 = _3478;
                                            _3504 = _3479;
                                            _3505 = _3480;
                                            _3506 = _3481;
                                            _3507 = _3482;
                                            _3508 = max(_3476, ((_3236 * 2.0f) + -1.0f));
                                          } else {
                                            _3487 = _3453;
                                            _3488 = _3471;
                                            _3489 = _3459;
                                            _3490 = _3474;
                                            _3491 = _3488 * 2.0f;
                                            _3492 = _3489 * 2.0f;
                                            _3493 = _3490 * 2.0f;
                                            _3502 = 1.0f;
                                            _3503 = _3487;
                                            _3504 = _3373;
                                            _3505 = _3488;
                                            _3506 = _3489;
                                            _3507 = _3490;
                                            _3508 = (sqrt(((_3492 * _3492) + (_3491 * _3491)) + (_3493 * _3493)) + -1.0f);
                                          }
                                        } else {
                                          if (_3376) {
                                            _3380 = saturate(_3230 + 0.5f);  // [sem: expr_sat]
                                            _3386 = max(_3322, 0.0001f);
                                            _3389 = ((max(_3323, 0.0001f) - _3386) * exp2(log2(_3380) * max(_3324, 0.0001f))) + _3386;
                                            _3391 = atan(_3234 / _3226);
                                            _3394 = (_3226 < 0.0f);
                                            _3395 = (_3226 == 0.0f);
                                            _3396 = (_3234 >= 0.0f);
                                            _3397 = (_3234 < 0.0f);
                                            _3407 = max(((float)((uint)((uint)(_3301)))), 1.0f);
                                            _3408 = _3380 * _3305;
                                            _3419 = _3389 * _3298;
                                            _3421 = max((_3389 - _3419), 0.0f);
                                            _3422 = _3369 - _3421;
                                            _3423 = _3421 * (acos(min(max(cos(((((_3408 * -6.2831855f) - _3374) + select((_3395 && _3396), 1.5707964f, select((_3395 && _3397), -1.5707964f, select((_3394 && _3397), (_3391 + -3.1415927f), select((_3394 && _3396), (_3391 + 3.1415927f), _3391))))) * _3407) + _3308), -1.0f), 1.0f)) / _3407);
                                            _3428 = _3369 - _3389;
                                            _3437 = saturate(1.0f - (_3369 / _3389));  // [sem: expr_sat]
                                            _3440 = ((_3437 + _3408) * _3303) - _3374;
                                            _3441 = sin(_3440);
                                            _3442 = cos(_3440);
                                            _3476 = ((saturate(_3306) * (((-0.0f - _3428) - _3419) + sqrt((_3422 * _3422) + (_3423 * _3423)))) + _3428);
                                            _3477 = _3389;
                                            _3478 = 0.0f;
                                            _3479 = _3437;
                                            _3480 = ((_3442 * _3226) - (_3441 * _3234));
                                            _3481 = _3230;
                                            _3482 = ((_3442 * _3234) + (_3441 * _3226));
                                            _3502 = _3477;
                                            _3503 = _3478;
                                            _3504 = _3479;
                                            _3505 = _3480;
                                            _3506 = _3481;
                                            _3507 = _3482;
                                            _3508 = max(_3476, ((_3236 * 2.0f) + -1.0f));
                                          } else {
                                            _3487 = 0.0f;
                                            _3488 = _3226;
                                            _3489 = _3230;
                                            _3490 = _3234;
                                            _3491 = _3488 * 2.0f;
                                            _3492 = _3489 * 2.0f;
                                            _3493 = _3490 * 2.0f;
                                            _3502 = 1.0f;
                                            _3503 = _3487;
                                            _3504 = _3373;
                                            _3505 = _3488;
                                            _3506 = _3489;
                                            _3507 = _3490;
                                            _3508 = (sqrt(((_3492 * _3492) + (_3491 * _3491)) + (_3493 * _3493)) + -1.0f);
                                          }
                                        }
                                        if (_3291 > 0.0f) {
                                          _3511 = _time.x * _3314;
                                          _3515 = max(_3290, 0.0001f);
                                          _3533 = (_3508 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_3511 * _3318) + _3292) + (_3515 * _3505)), (((_3511 * _3319) + _3293) + (_3515 * _3506)), (((_3511 * _3320) + _3297) + (_3515 * _3507))), 0.0f)).x) + -0.5f) * _3291));
                                        } else {
                                          _3533 = _3508;
                                        }
                                        if (_3375 && (_3306 > 0.0f)) {
                                          _3538 = atan(_3234 / _3226);
                                          _3541 = (_3226 < 0.0f);
                                          _3542 = (_3226 == 0.0f);
                                          _3543 = (_3234 >= 0.0f);
                                          _3544 = (_3234 < 0.0f);
                                          _3566 = (_3533 - (((_3306 * 0.5f) * _3504) * cos(((((_3369 * _3305) - _3374) + select((_3542 && _3543), 1.5707964f, select((_3542 && _3544), -1.5707964f, select((_3541 && _3544), (_3538 + -3.1415927f), select((_3541 && _3543), (_3538 + 3.1415927f), _3538))))) * max(((float)((uint)((uint)(_3301)))), 1.0f)) + _3308)));
                                        } else {
                                          _3566 = _3533;
                                        }
                                        if (_3376 && (_3325 > 0.0f)) {
                                          _3574 = max(_3566, ((_3502 * _3325) - _3369));
                                        } else {
                                          _3574 = _3566;
                                        }
                                        _3576 = max(_3288, 0.0001f);
                                        // [sem: expr_sat]
                                        _3582 = saturate((((_3287 - (_3503 * _3313)) + _3574) + _3576) / (_3576 * 2.0f));
                                        _3587 = 1.0f - ((_3582 * _3582) * (3.0f - (_3582 * 2.0f)));
                                        if (!((_3587 >= 1.0f) || ((((_cloudDensityVolumeInfo.y & 2) != 0) || (_3296 <= 0.0f)) || (_3587 <= 0.0f)))) {
                                          _3595 = _time.x * _3315;
                                          _3599 = max(_3295, 0.0001f);
                                          // [sem: expr_sat]
                                          _3623 = saturate(_3587 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_3595 * _3318) + _3292) + (_3599 * _3505)), (((_3595 * _3319) + _3293) + (_3599 * _3506)), (((_3595 * _3320) + _3297) + (_3599 * _3507))), 0.0f)).x) * _3296) * saturate(1.0f - abs((_3587 * 2.0f) + -1.0f))));
                                        } else {
                                          _3623 = _3587;  // [sem: expr_sat]
                                        }
                                        _3628 = (((_3257 * _3286) * _3623) + _3198);
                                      } else {
                                        _3628 = _3198;
                                      }
                                    } else {
                                      _3628 = _3198;
                                    }
                                  }
                                } else {
                                  _3628 = _3198;
                                }
                              } else {
                                _3628 = _3198;
                              }
                            } else {
                              _3628 = _3198;
                            }
                          } else {
                            _3628 = _3198;
                          }
                          _3629 = (int)(_3199) + (int)(1);
                          if ((uint)_3629 < (uint)16) {
                            _3198 = _3628;
                            _3199 = _3629;
                            continue;
                          } else {
                            _3632 = _3628;
                          }
                        } else {
                          _3632 = _3198;
                        }
                        _3635 = saturate(_3632);  // [sem: _3632_sat]
                        break;
                      }
                    } else {
                      _3635 = 0.0f;  // [sem: _3632_sat]
                    }
                    _3637 = saturate(_3635 + _3186);  // [sem: expr_sat]
                    _3655 = ((((exp2((((_2975 * -0.0072134747f) * _2976) * _distanceScale) * (_cloudScatteringCoefficient / _distanceScale)) * (saturate(_3635 + _3185) - _3637)) + _3637) * _2976) + _2975);
                    _3656 = _2980 + _2976;
                    _3657 = _2981 + _2977;
                    _3658 = _2982 + _2978;
                    _3659 = _2983 + _2979;
                    _3660 = _2976 * 1.3f;
                    _3661 = _2977 * 1.3f;
                    _3662 = _2978 * 1.3f;
                    _3663 = _2979 * 1.3f;
                    _3664 = (int)(_2984) + (int)(1);
                    if ((uint)_3664 < (uint)6) {
                      _2975 = _3655;
                      _2976 = _3660;
                      _2977 = _3661;
                      _2978 = _3662;
                      _2979 = _3663;
                      _2980 = _3656;
                      _2981 = _3657;
                      _2982 = _3658;
                      _2983 = _3659;
                      _2984 = _3664;
                      continue;
                    } else {
                      _3667 = _3655;
                    }
                  } else {
                    bool __branch_chain_3025;
                    if (!((_2980 > _2961) && (_2999 > (_cloudThickness + _cloudAltitude)))) {
                      _3655 = _2975;
                      __branch_chain_3025 = true;
                    } else {
                      if (!(dot(float3(_2981, _2989, _2983), float3(_2569, _2570, _2571)) >= 0.0f)) {
                        _3655 = _2975;
                        __branch_chain_3025 = true;
                      } else {
                        _3667 = _2975;
                        __branch_chain_3025 = false;
                      }
                    }
                    if (__branch_chain_3025) {
                      _3656 = _2980 + _2976;
                      _3657 = _2981 + _2977;
                      _3658 = _2982 + _2978;
                      _3659 = _2983 + _2979;
                      _3660 = _2976 * 1.3f;
                      _3661 = _2977 * 1.3f;
                      _3662 = _2978 * 1.3f;
                      _3663 = _2979 * 1.3f;
                      _3664 = (int)(_2984) + (int)(1);
                      if ((uint)_3664 < (uint)6) {
                        _2975 = _3655;
                        _2976 = _3660;
                        _2977 = _3661;
                        _2978 = _3662;
                        _2979 = _3663;
                        _2980 = _3656;
                        _2981 = _3657;
                        _2982 = _3658;
                        _2983 = _3659;
                        _2984 = _3664;
                        continue;
                      } else {
                        _3667 = _3655;
                      }
                    }
                  }
                  // [sem: _3__36__0__0__g_climateTex2_sampleLod]
                  _3697 = __3__36__0__0__g_climateTex2.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_climateTextureSize.x) >> 1))) + (_654 / _climateTextureOnePixelMeter.x)) / ((float)((int)(_climateTextureSize.x)))), (1.0f - ((((float)((int)((int)(_climateTextureSize.y) >> 1))) + (_656 / _climateTextureOnePixelMeter.y)) / ((float)((int)(_climateTextureSize.y)))))), 0.0f);
                  _3701 = select(((_cloudDensityVolumeInfo.y & 4) != 0), 1, (((uint)((uint)(_cloudDensityVolumeInfo.y)) >> 1) & 1));
                  _3702 = _654 + 50.0f;
                  _3703 = _655 + 200.0f;
                  _3704 = _3702 - _viewPos.x;
                  _3705 = _656 - _viewPos.z;
                  _3709 = sqrt((_3704 * _3704) + (_3705 * _3705));
                  _3714 = _cloudAltitude - (max(((_3709 * _3709) + -400000.0f), 0.0f) * 1e-06f);
                  _3717 = _cloudDetailScale * 0.004f;
                  _3720 = _cloudBaseScale * 0.0004f;
                  _3721 = _earthRadius + _3703;
                  _3723 = _3721 * _3721;
                  _3729 = ((_2998 - _3714) + sqrt(((_3702 * _3702) + _1324) + _3723)) / _cloudThickness;
                  if (!((_3729 < 0.0f) || (_3729 > 1.0f))) {
                    _3753 = (((_cloudScrollMultiplier * 0.001f) * _cloudFlow) * _time.x) + _cloudSeed;
                    _3754 = _3703 - _3714;
                    _3770 = _3717 / _3720;
                    _3771 = _3770 * _3720;
                    _3773 = _3770 * _3753;
                    _3785 = saturate(max((_3709 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                    _3789 = (4.0f - (_3785 * 3.0f)) * (_cloudDetailScale * 0.001884f);
                    _3793 = _3771 * 4.355f;
                    _3810 = 1.0f - sqrt(saturate((1.0f - _3729) * 1.4285715f));
                    _3832 = ((((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_3717 * _3702) - (_3771 * _cloudScroll.x)), ((_3754 * _3717) - _3773), ((_3717 * _656) - (_3771 * _cloudScroll.y))), 0.0f)).x)) * _cloudDetailRatio) * ((_3785 * 0.4f) + 0.1f)) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_3789 * _3702) - (_3793 * _cloudScroll.x)), ((_3789 * _3754) - (_3773 * 4.355f)), ((_3789 * _656) - (_3793 * _cloudScroll.y))), 0.0f)).x)) * ((saturate(_3729 * 4.0f) * 0.8f) + 0.2f);
                    _3839 = (saturate(((saturate(saturate(((_3697.x + -1.5f) + (saturate((_cloudBaseDensity * 0.5f) + 0.175f) * 3.0f)) + ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_3720 * (_3702 - _cloudScroll.x)), ((_3720 * _3754) - _3753), (_3720 * (_656 - _cloudScroll.y))), 0.0f)).x) + -0.5f) * ((_cloudBaseContrast * 10.0f) + 1.0f))) - max((_3810 * 0.5f), ((_3810 * _3810) * _3810))) * saturate(_3729 * 10.0f)) - _3832) / (1.0f - _3832)) * _cloudAlpha);
                  } else {
                    _3839 = 0.0f;
                  }
                  _3841 = (_cloudFadeRange > 1e-05f);
                  if (_3841) {
                    _3851 = saturate(((_3709 * (1.0f - _cloudNear)) / max(1e-05f, _cloudFadeRange)) + _cloudNear);  // [sem: expr_sat]
                  } else {
                    _3851 = 1.0f;  // [sem: expr_sat]
                  }
                  _3855 = ((uint)((int)((uint)((uint)(_cloudDensityVolumeInfo.x)) + (uint)(-1))) > (uint)15);
                  if (!_3855) {
                    _3858 = ((_cloudDensityVolumeInfo.y & 32) != 0);
                    _3860 = 0.0f;
                    _3861 = 0;
                    while(true) {
                      if ((uint)_3861 < (uint)_cloudDensityVolumeInfo.x) {
                        if (!((uint)(_3861 & 16) > (uint)15)) {
                          _3869 = __3__37__0__0__g_cloudDensityVolumes[_3861]._relativeWorldToLocal[0].x;
                          _3870 = __3__37__0__0__g_cloudDensityVolumes[_3861]._relativeWorldToLocal[1].x;
                          _3871 = __3__37__0__0__g_cloudDensityVolumes[_3861]._relativeWorldToLocal[2].x;
                          _3873 = __3__37__0__0__g_cloudDensityVolumes[_3861]._relativeWorldToLocal[0].y;
                          _3874 = __3__37__0__0__g_cloudDensityVolumes[_3861]._relativeWorldToLocal[1].y;
                          _3875 = __3__37__0__0__g_cloudDensityVolumes[_3861]._relativeWorldToLocal[2].y;
                          _3877 = __3__37__0__0__g_cloudDensityVolumes[_3861]._relativeWorldToLocal[0].z;
                          _3878 = __3__37__0__0__g_cloudDensityVolumes[_3861]._relativeWorldToLocal[1].z;
                          _3879 = __3__37__0__0__g_cloudDensityVolumes[_3861]._relativeWorldToLocal[2].z;
                          _3881 = __3__37__0__0__g_cloudDensityVolumes[_3861]._relativeWorldToLocal[0].w;
                          _3882 = __3__37__0__0__g_cloudDensityVolumes[_3861]._relativeWorldToLocal[1].w;
                          _3883 = __3__37__0__0__g_cloudDensityVolumes[_3861]._relativeWorldToLocal[2].w;
                          _3887 = mad(_3877, _656, mad(_3873, _3703, (_3869 * _3702))) + _3881;
                          _3891 = mad(_3878, _656, mad(_3874, _3703, (_3870 * _3702))) + _3882;
                          _3895 = mad(_3879, _656, mad(_3875, _3703, (_3871 * _3702))) + _3883;
                          _3897 = abs(_3891);
                          _3903 = max((abs(_3887) + -0.5f), max((_3897 + -0.5f), (abs(_3895) + -0.5f)));
                          if (!(_3903 >= 0.0f)) {
                            _3907 = __3__37__0__0__g_cloudDensityVolumes[_3861]._shapeParameter.y;
                            _3910 = max((saturate(_3907) * 0.5f), 0.0001f);
                            _3913 = saturate((_3910 + _3903) / _3910);  // [sem: expr_sat]
                            _3918 = 1.0f - ((_3913 * _3913) * (3.0f - (_3913 * 2.0f)));
                            if (!(_3918 <= 0.0f)) {
                              if (!(_3858) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_3887 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_3891 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_3895 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_3861)) << 3))), 0))).x) > 0.5f)) {
                                _3947 = __3__37__0__0__g_cloudDensityVolumes[_3861]._shapeParameter.x;
                                _3948 = __3__37__0__0__g_cloudDensityVolumes[_3861]._shapeParameter.z;
                                _3949 = __3__37__0__0__g_cloudDensityVolumes[_3861]._shapeParameter.w;
                                _3951 = __3__37__0__0__g_cloudDensityVolumes[_3861]._macroNoiseParameter.x;
                                _3952 = __3__37__0__0__g_cloudDensityVolumes[_3861]._macroNoiseParameter.y;
                                _3953 = __3__37__0__0__g_cloudDensityVolumes[_3861]._macroNoiseParameter.z;
                                _3954 = __3__37__0__0__g_cloudDensityVolumes[_3861]._macroNoiseParameter.w;
                                _3956 = __3__37__0__0__g_cloudDensityVolumes[_3861]._detailNoiseParameter.x;
                                _3957 = __3__37__0__0__g_cloudDensityVolumes[_3861]._detailNoiseParameter.y;
                                _3958 = __3__37__0__0__g_cloudDensityVolumes[_3861]._detailNoiseParameter.z;
                                _3959 = __3__37__0__0__g_cloudDensityVolumes[_3861]._detailNoiseParameter.w;
                                _3961 = __3__37__0__0__g_cloudDensityVolumes[_3861]._modeParameter.x;
                                _3962 = __3__37__0__0__g_cloudDensityVolumes[_3861]._modeParameter.y;
                                _3964 = __3__37__0__0__g_cloudDensityVolumes[_3861]._vortexParameter.x;
                                _3965 = __3__37__0__0__g_cloudDensityVolumes[_3861]._vortexParameter.y;
                                _3966 = __3__37__0__0__g_cloudDensityVolumes[_3861]._vortexParameter.z;
                                _3967 = __3__37__0__0__g_cloudDensityVolumes[_3861]._vortexParameter.w;
                                _3969 = __3__37__0__0__g_cloudDensityVolumes[_3861]._spiralParameter.x;
                                _3970 = __3__37__0__0__g_cloudDensityVolumes[_3861]._spiralParameter.y;
                                _3971 = __3__37__0__0__g_cloudDensityVolumes[_3861]._spiralParameter.z;
                                _3972 = __3__37__0__0__g_cloudDensityVolumes[_3861]._spiralParameter.w;
                                _3974 = __3__37__0__0__g_cloudDensityVolumes[_3861]._animationParameter.x;
                                _3975 = __3__37__0__0__g_cloudDensityVolumes[_3861]._animationParameter.y;
                                _3976 = __3__37__0__0__g_cloudDensityVolumes[_3861]._animationParameter.z;
                                _3977 = __3__37__0__0__g_cloudDensityVolumes[_3861]._animationParameter.w;
                                _3979 = __3__37__0__0__g_cloudDensityVolumes[_3861]._flowParameter.x;
                                _3980 = __3__37__0__0__g_cloudDensityVolumes[_3861]._flowParameter.y;
                                _3981 = __3__37__0__0__g_cloudDensityVolumes[_3861]._flowParameter.z;
                                _3983 = __3__37__0__0__g_cloudDensityVolumes[_3861]._tornadoParameter.x;
                                _3984 = __3__37__0__0__g_cloudDensityVolumes[_3861]._tornadoParameter.y;
                                _3985 = __3__37__0__0__g_cloudDensityVolumes[_3861]._tornadoParameter.z;
                                _3986 = __3__37__0__0__g_cloudDensityVolumes[_3861]._tornadoParameter.w;
                                if (_3858) {
                                  _4030 = sqrt((_3895 * _3895) + (_3887 * _3887)) * 2.0f;
                                  _4034 = saturate(1.0f - (_4030 / max(_3965, 0.0001f)));  // [sem: expr_sat]
                                  _4035 = _time.x * _3977;
                                  _4036 = (_3961 == 1);
                                  _4037 = (_3961 == 2);
                                  if (_4036) {
                                    _4114 = exp2(log2(_4034) * max(_3972, 0.0001f));
                                    _4116 = max(_3971, 0.0001f);
                                    _4120 = _3891 / (((max(_3970, 0.0001f) - _4116) * _4114) + _4116);
                                    _4127 = (((_4034 * _4034) * _3964) * ((_4030 * _3966) + _3891)) - (_4034 * _4035);
                                    _4128 = sin(_4127);
                                    _4129 = cos(_4127);
                                    _4132 = (_4129 * _3887) - (_4128 * _3895);
                                    _4135 = (_4129 * _3895) + (_4128 * _3887);
                                    if (_4037) {
                                      _4137 = 0.0f;
                                      _4138 = 1.0f;
                                      _4139 = _4114;
                                      _4140 = _4034;
                                      _4141 = _4132;
                                      _4142 = _4120;
                                      _4143 = _4135;
                                      _4163 = _4138;
                                      _4164 = _4139;
                                      _4165 = _4140;
                                      _4166 = _4141;
                                      _4167 = _4142;
                                      _4168 = _4143;
                                      _4169 = max(_4137, ((_3897 * 2.0f) + -1.0f));
                                    } else {
                                      _4148 = _4114;
                                      _4149 = _4132;
                                      _4150 = _4120;
                                      _4151 = _4135;
                                      _4152 = _4149 * 2.0f;
                                      _4153 = _4150 * 2.0f;
                                      _4154 = _4151 * 2.0f;
                                      _4163 = 1.0f;
                                      _4164 = _4148;
                                      _4165 = _4034;
                                      _4166 = _4149;
                                      _4167 = _4150;
                                      _4168 = _4151;
                                      _4169 = (sqrt(((_4153 * _4153) + (_4152 * _4152)) + (_4154 * _4154)) + -1.0f);
                                    }
                                  } else {
                                    if (_4037) {
                                      _4041 = saturate(_3891 + 0.5f);  // [sem: expr_sat]
                                      _4047 = max(_3983, 0.0001f);
                                      _4050 = ((max(_3984, 0.0001f) - _4047) * exp2(log2(_4041) * max(_3985, 0.0001f))) + _4047;
                                      _4052 = atan(_3895 / _3887);
                                      _4055 = (_3887 < 0.0f);
                                      _4056 = (_3887 == 0.0f);
                                      _4057 = (_3895 >= 0.0f);
                                      _4058 = (_3895 < 0.0f);
                                      _4068 = max(((float)((uint)((uint)(_3962)))), 1.0f);
                                      _4069 = _4041 * _3966;
                                      _4080 = _4050 * _3959;
                                      _4082 = max((_4050 - _4080), 0.0f);
                                      _4083 = _4030 - _4082;
                                      _4084 = _4082 * (acos(min(max(cos(((((_4069 * -6.2831855f) - _4035) + select((_4056 && _4057), 1.5707964f, select((_4056 && _4058), -1.5707964f, select((_4055 && _4058), (_4052 + -3.1415927f), select((_4055 && _4057), (_4052 + 3.1415927f), _4052))))) * _4068) + _3969), -1.0f), 1.0f)) / _4068);
                                      _4089 = _4030 - _4050;
                                      _4098 = saturate(1.0f - (_4030 / _4050));  // [sem: expr_sat]
                                      _4101 = ((_4098 + _4069) * _3964) - _4035;
                                      _4102 = sin(_4101);
                                      _4103 = cos(_4101);
                                      _4137 = ((saturate(_3967) * (((-0.0f - _4089) - _4080) + sqrt((_4083 * _4083) + (_4084 * _4084)))) + _4089);
                                      _4138 = _4050;
                                      _4139 = 0.0f;
                                      _4140 = _4098;
                                      _4141 = ((_4103 * _3887) - (_4102 * _3895));
                                      _4142 = _3891;
                                      _4143 = ((_4103 * _3895) + (_4102 * _3887));
                                      _4163 = _4138;
                                      _4164 = _4139;
                                      _4165 = _4140;
                                      _4166 = _4141;
                                      _4167 = _4142;
                                      _4168 = _4143;
                                      _4169 = max(_4137, ((_3897 * 2.0f) + -1.0f));
                                    } else {
                                      _4148 = 0.0f;
                                      _4149 = _3887;
                                      _4150 = _3891;
                                      _4151 = _3895;
                                      _4152 = _4149 * 2.0f;
                                      _4153 = _4150 * 2.0f;
                                      _4154 = _4151 * 2.0f;
                                      _4163 = 1.0f;
                                      _4164 = _4148;
                                      _4165 = _4034;
                                      _4166 = _4149;
                                      _4167 = _4150;
                                      _4168 = _4151;
                                      _4169 = (sqrt(((_4153 * _4153) + (_4152 * _4152)) + (_4154 * _4154)) + -1.0f);
                                    }
                                  }
                                  if (_3952 > 0.0f) {
                                    _4172 = _time.x * _3975;
                                    _4176 = max(_3951, 0.0001f);
                                    _4194 = (_4169 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_4172 * _3979) + _3953) + (_4176 * _4166)), (((_4172 * _3980) + _3954) + (_4176 * _4167)), (((_4172 * _3981) + _3958) + (_4176 * _4168))), 0.0f)).x) + -0.5f) * _3952));
                                  } else {
                                    _4194 = _4169;
                                  }
                                  if (_4036 && (_3967 > 0.0f)) {
                                    _4199 = atan(_3895 / _3887);
                                    _4202 = (_3887 < 0.0f);
                                    _4203 = (_3887 == 0.0f);
                                    _4204 = (_3895 >= 0.0f);
                                    _4205 = (_3895 < 0.0f);
                                    _4227 = (_4194 - (((_3967 * 0.5f) * _4165) * cos(((((_4030 * _3966) - _4035) + select((_4203 && _4204), 1.5707964f, select((_4203 && _4205), -1.5707964f, select((_4202 && _4205), (_4199 + -3.1415927f), select((_4202 && _4204), (_4199 + 3.1415927f), _4199))))) * max(((float)((uint)((uint)(_3962)))), 1.0f)) + _3969)));
                                  } else {
                                    _4227 = _4194;
                                  }
                                  if (_4037 && (_3986 > 0.0f)) {
                                    _4235 = max(_4227, ((_4163 * _3986) - _4030));
                                  } else {
                                    _4235 = _4227;
                                  }
                                  _4237 = max(_3949, 0.0001f);
                                  _4243 = saturate((((_3948 - (_4164 * _3974)) + _4235) + _4237) / (_4237 * 2.0f));  // [sem: expr_sat]
                                  _4248 = 1.0f - ((_4243 * _4243) * (3.0f - (_4243 * 2.0f)));
                                  if (!((_4248 >= 1.0f) || (((_3701 == 1) || (_3957 <= 0.0f)) || (_4248 <= 0.0f)))) {
                                    _4257 = _time.x * _3976;
                                    _4261 = max(_3956, 0.0001f);
                                    // [sem: expr_sat]
                                    _4285 = saturate(_4248 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_4257 * _3979) + _3953) + (_4261 * _4166)), (((_4257 * _3980) + _3954) + (_4261 * _4167)), (((_4257 * _3981) + _3958) + (_4261 * _4168))), 0.0f)).x) * _3957) * saturate(1.0f - abs((_4248 * 2.0f) + -1.0f))));
                                  } else {
                                    _4285 = _4248;  // [sem: expr_sat]
                                  }
                                  _4290 = (((_3918 * _3947) * _4285) + _3860);
                                } else {
                                  _3992 = (max(_3952, 0.0f) * 0.5f) + (max(_3949, 0.0001f) - _3948);
                                  if (_3961 == 1) {
                                    _4014 = (((_3992 + 1.001f) + max(_3974, 0.0f)) + (max(_3967, 0.0f) * 0.5f));
                                    _4015 = (1.0f / max(max(_3970, _3971), 0.0001f));
                                  } else {
                                    if (_3961 == 2) {
                                      _4014 = ((_3992 + 0.001f) + max(max(_3983, _3984), 0.0001f));
                                      _4015 = 0.0f;
                                    } else {
                                      _4014 = (_3992 + 1.001f);
                                      _4015 = 1.0f;
                                    }
                                  }
                                  _4016 = _4014 * 0.5f;
                                  _4017 = _4015 * _3891;
                                  if (_4016 > 0.0f) {
                                    if (dot(float3(_3887, _4017, _3895), float3(_3887, _4017, _3895)) < (_4016 * _4016)) {
                                      _4030 = sqrt((_3895 * _3895) + (_3887 * _3887)) * 2.0f;
                                      _4034 = saturate(1.0f - (_4030 / max(_3965, 0.0001f)));  // [sem: expr_sat]
                                      _4035 = _time.x * _3977;
                                      _4036 = (_3961 == 1);
                                      _4037 = (_3961 == 2);
                                      if (_4036) {
                                        _4114 = exp2(log2(_4034) * max(_3972, 0.0001f));
                                        _4116 = max(_3971, 0.0001f);
                                        _4120 = _3891 / (((max(_3970, 0.0001f) - _4116) * _4114) + _4116);
                                        _4127 = (((_4034 * _4034) * _3964) * ((_4030 * _3966) + _3891)) - (_4034 * _4035);
                                        _4128 = sin(_4127);
                                        _4129 = cos(_4127);
                                        _4132 = (_4129 * _3887) - (_4128 * _3895);
                                        _4135 = (_4129 * _3895) + (_4128 * _3887);
                                        if (_4037) {
                                          _4137 = 0.0f;
                                          _4138 = 1.0f;
                                          _4139 = _4114;
                                          _4140 = _4034;
                                          _4141 = _4132;
                                          _4142 = _4120;
                                          _4143 = _4135;
                                          _4163 = _4138;
                                          _4164 = _4139;
                                          _4165 = _4140;
                                          _4166 = _4141;
                                          _4167 = _4142;
                                          _4168 = _4143;
                                          _4169 = max(_4137, ((_3897 * 2.0f) + -1.0f));
                                        } else {
                                          _4148 = _4114;
                                          _4149 = _4132;
                                          _4150 = _4120;
                                          _4151 = _4135;
                                          _4152 = _4149 * 2.0f;
                                          _4153 = _4150 * 2.0f;
                                          _4154 = _4151 * 2.0f;
                                          _4163 = 1.0f;
                                          _4164 = _4148;
                                          _4165 = _4034;
                                          _4166 = _4149;
                                          _4167 = _4150;
                                          _4168 = _4151;
                                          _4169 = (sqrt(((_4153 * _4153) + (_4152 * _4152)) + (_4154 * _4154)) + -1.0f);
                                        }
                                      } else {
                                        if (_4037) {
                                          _4041 = saturate(_3891 + 0.5f);  // [sem: expr_sat]
                                          _4047 = max(_3983, 0.0001f);
                                          _4050 = ((max(_3984, 0.0001f) - _4047) * exp2(log2(_4041) * max(_3985, 0.0001f))) + _4047;
                                          _4052 = atan(_3895 / _3887);
                                          _4055 = (_3887 < 0.0f);
                                          _4056 = (_3887 == 0.0f);
                                          _4057 = (_3895 >= 0.0f);
                                          _4058 = (_3895 < 0.0f);
                                          _4068 = max(((float)((uint)((uint)(_3962)))), 1.0f);
                                          _4069 = _4041 * _3966;
                                          _4080 = _4050 * _3959;
                                          _4082 = max((_4050 - _4080), 0.0f);
                                          _4083 = _4030 - _4082;
                                          _4084 = _4082 * (acos(min(max(cos(((((_4069 * -6.2831855f) - _4035) + select((_4056 && _4057), 1.5707964f, select((_4056 && _4058), -1.5707964f, select((_4055 && _4058), (_4052 + -3.1415927f), select((_4055 && _4057), (_4052 + 3.1415927f), _4052))))) * _4068) + _3969), -1.0f), 1.0f)) / _4068);
                                          _4089 = _4030 - _4050;
                                          _4098 = saturate(1.0f - (_4030 / _4050));  // [sem: expr_sat]
                                          _4101 = ((_4098 + _4069) * _3964) - _4035;
                                          _4102 = sin(_4101);
                                          _4103 = cos(_4101);
                                          _4137 = ((saturate(_3967) * (((-0.0f - _4089) - _4080) + sqrt((_4083 * _4083) + (_4084 * _4084)))) + _4089);
                                          _4138 = _4050;
                                          _4139 = 0.0f;
                                          _4140 = _4098;
                                          _4141 = ((_4103 * _3887) - (_4102 * _3895));
                                          _4142 = _3891;
                                          _4143 = ((_4103 * _3895) + (_4102 * _3887));
                                          _4163 = _4138;
                                          _4164 = _4139;
                                          _4165 = _4140;
                                          _4166 = _4141;
                                          _4167 = _4142;
                                          _4168 = _4143;
                                          _4169 = max(_4137, ((_3897 * 2.0f) + -1.0f));
                                        } else {
                                          _4148 = 0.0f;
                                          _4149 = _3887;
                                          _4150 = _3891;
                                          _4151 = _3895;
                                          _4152 = _4149 * 2.0f;
                                          _4153 = _4150 * 2.0f;
                                          _4154 = _4151 * 2.0f;
                                          _4163 = 1.0f;
                                          _4164 = _4148;
                                          _4165 = _4034;
                                          _4166 = _4149;
                                          _4167 = _4150;
                                          _4168 = _4151;
                                          _4169 = (sqrt(((_4153 * _4153) + (_4152 * _4152)) + (_4154 * _4154)) + -1.0f);
                                        }
                                      }
                                      if (_3952 > 0.0f) {
                                        _4172 = _time.x * _3975;
                                        _4176 = max(_3951, 0.0001f);
                                        _4194 = (_4169 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_4172 * _3979) + _3953) + (_4176 * _4166)), (((_4172 * _3980) + _3954) + (_4176 * _4167)), (((_4172 * _3981) + _3958) + (_4176 * _4168))), 0.0f)).x) + -0.5f) * _3952));
                                      } else {
                                        _4194 = _4169;
                                      }
                                      if (_4036 && (_3967 > 0.0f)) {
                                        _4199 = atan(_3895 / _3887);
                                        _4202 = (_3887 < 0.0f);
                                        _4203 = (_3887 == 0.0f);
                                        _4204 = (_3895 >= 0.0f);
                                        _4205 = (_3895 < 0.0f);
                                        _4227 = (_4194 - (((_3967 * 0.5f) * _4165) * cos(((((_4030 * _3966) - _4035) + select((_4203 && _4204), 1.5707964f, select((_4203 && _4205), -1.5707964f, select((_4202 && _4205), (_4199 + -3.1415927f), select((_4202 && _4204), (_4199 + 3.1415927f), _4199))))) * max(((float)((uint)((uint)(_3962)))), 1.0f)) + _3969)));
                                      } else {
                                        _4227 = _4194;
                                      }
                                      if (_4037 && (_3986 > 0.0f)) {
                                        _4235 = max(_4227, ((_4163 * _3986) - _4030));
                                      } else {
                                        _4235 = _4227;
                                      }
                                      _4237 = max(_3949, 0.0001f);
                                      _4243 = saturate((((_3948 - (_4164 * _3974)) + _4235) + _4237) / (_4237 * 2.0f));  // [sem: expr_sat]
                                      _4248 = 1.0f - ((_4243 * _4243) * (3.0f - (_4243 * 2.0f)));
                                      if (!((_4248 >= 1.0f) || (((_3701 == 1) || (_3957 <= 0.0f)) || (_4248 <= 0.0f)))) {
                                        _4257 = _time.x * _3976;
                                        _4261 = max(_3956, 0.0001f);
                                        // [sem: expr_sat]
                                        _4285 = saturate(_4248 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_4257 * _3979) + _3953) + (_4261 * _4166)), (((_4257 * _3980) + _3954) + (_4261 * _4167)), (((_4257 * _3981) + _3958) + (_4261 * _4168))), 0.0f)).x) * _3957) * saturate(1.0f - abs((_4248 * 2.0f) + -1.0f))));
                                      } else {
                                        _4285 = _4248;  // [sem: expr_sat]
                                      }
                                      _4290 = (((_3918 * _3947) * _4285) + _3860);
                                    } else {
                                      _4290 = _3860;
                                    }
                                  } else {
                                    _4290 = _3860;
                                  }
                                }
                              } else {
                                _4290 = _3860;
                              }
                            } else {
                              _4290 = _3860;
                            }
                          } else {
                            _4290 = _3860;
                          }
                        } else {
                          _4290 = _3860;
                        }
                        _4291 = (int)(_3861) + (int)(1);
                        if ((uint)_4291 < (uint)16) {
                          _3860 = _4290;
                          _3861 = _4291;
                          continue;
                        } else {
                          _4294 = _4290;
                        }
                      } else {
                        _4294 = _3860;
                      }
                      _4297 = saturate(_4294);  // [sem: _4294_sat]
                      break;
                    }
                  } else {
                    _4297 = 0.0f;  // [sem: _4294_sat]
                  }
                  _4300 = _656 + -50.0f;
                  _4301 = _654 - _viewPos.x;
                  _4302 = _4300 - _viewPos.z;
                  _4306 = sqrt((_4301 * _4301) + (_4302 * _4302));
                  _4311 = _cloudAltitude - (max(((_4306 * _4306) + -400000.0f), 0.0f) * 1e-06f);
                  _4318 = ((sqrt(((_4300 * _4300) + _1322) + _3723) - _earthRadius) - _4311) / _cloudThickness;
                  if (!((_4318 < 0.0f) || (_4318 > 1.0f))) {
                    _4342 = (((_cloudScrollMultiplier * 0.001f) * _cloudFlow) * _time.x) + _cloudSeed;
                    _4343 = _3703 - _4311;
                    _4359 = _3717 / _3720;
                    _4360 = _4359 * _3720;
                    _4362 = _4359 * _4342;
                    _4374 = saturate(max((_4306 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                    _4378 = (4.0f - (_4374 * 3.0f)) * (_cloudDetailScale * 0.001884f);
                    _4382 = _4360 * 4.355f;
                    _4399 = 1.0f - sqrt(saturate((1.0f - _4318) * 1.4285715f));
                    _4421 = ((((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_3717 * _654) - (_4360 * _cloudScroll.x)), ((_4343 * _3717) - _4362), ((_3717 * _4300) - (_4360 * _cloudScroll.y))), 0.0f)).x)) * _cloudDetailRatio) * ((_4374 * 0.4f) + 0.1f)) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_4378 * _654) - (_4382 * _cloudScroll.x)), ((_4378 * _4343) - (_4362 * 4.355f)), ((_4378 * _4300) - (_4382 * _cloudScroll.y))), 0.0f)).x)) * ((saturate(_4318 * 4.0f) * 0.8f) + 0.2f);
                    _4428 = (saturate(((saturate(saturate(((_3697.x + -1.5f) + (saturate((_cloudBaseDensity * 0.5f) + 0.175f) * 3.0f)) + ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_3720 * (_654 - _cloudScroll.x)), ((_4343 * _3720) - _4342), (_3720 * (_4300 - _cloudScroll.y))), 0.0f)).x) + -0.5f) * ((_cloudBaseContrast * 10.0f) + 1.0f))) - max((_4399 * 0.5f), ((_4399 * _4399) * _4399))) * saturate(_4318 * 10.0f)) - _4421) / (1.0f - _4421)) * _cloudAlpha);
                  } else {
                    _4428 = 0.0f;
                  }
                  if (_3841) {
                    _4438 = saturate(((_4306 * (1.0f - _cloudNear)) / max(1e-05f, _cloudFadeRange)) + _cloudNear);  // [sem: expr_sat]
                  } else {
                    _4438 = 1.0f;  // [sem: expr_sat]
                  }
                  if (!_3855) {
                    _4442 = ((_cloudDensityVolumeInfo.y & 32) != 0);
                    _4444 = 0.0f;
                    _4445 = 0;
                    while(true) {
                      if ((uint)_4445 < (uint)_cloudDensityVolumeInfo.x) {
                        if (!((uint)(_4445 & 16) > (uint)15)) {
                          _4453 = __3__37__0__0__g_cloudDensityVolumes[_4445]._relativeWorldToLocal[0].x;
                          _4454 = __3__37__0__0__g_cloudDensityVolumes[_4445]._relativeWorldToLocal[1].x;
                          _4455 = __3__37__0__0__g_cloudDensityVolumes[_4445]._relativeWorldToLocal[2].x;
                          _4457 = __3__37__0__0__g_cloudDensityVolumes[_4445]._relativeWorldToLocal[0].y;
                          _4458 = __3__37__0__0__g_cloudDensityVolumes[_4445]._relativeWorldToLocal[1].y;
                          _4459 = __3__37__0__0__g_cloudDensityVolumes[_4445]._relativeWorldToLocal[2].y;
                          _4461 = __3__37__0__0__g_cloudDensityVolumes[_4445]._relativeWorldToLocal[0].z;
                          _4462 = __3__37__0__0__g_cloudDensityVolumes[_4445]._relativeWorldToLocal[1].z;
                          _4463 = __3__37__0__0__g_cloudDensityVolumes[_4445]._relativeWorldToLocal[2].z;
                          _4465 = __3__37__0__0__g_cloudDensityVolumes[_4445]._relativeWorldToLocal[0].w;
                          _4466 = __3__37__0__0__g_cloudDensityVolumes[_4445]._relativeWorldToLocal[1].w;
                          _4467 = __3__37__0__0__g_cloudDensityVolumes[_4445]._relativeWorldToLocal[2].w;
                          _4471 = mad(_4461, _4300, mad(_4457, _3703, (_4453 * _654))) + _4465;
                          _4475 = mad(_4462, _4300, mad(_4458, _3703, (_4454 * _654))) + _4466;
                          _4479 = mad(_4463, _4300, mad(_4459, _3703, (_4455 * _654))) + _4467;
                          _4481 = abs(_4475);
                          _4487 = max((abs(_4471) + -0.5f), max((_4481 + -0.5f), (abs(_4479) + -0.5f)));
                          if (!(_4487 >= 0.0f)) {
                            _4491 = __3__37__0__0__g_cloudDensityVolumes[_4445]._shapeParameter.y;
                            _4494 = max((saturate(_4491) * 0.5f), 0.0001f);
                            _4497 = saturate((_4494 + _4487) / _4494);  // [sem: expr_sat]
                            _4502 = 1.0f - ((_4497 * _4497) * (3.0f - (_4497 * 2.0f)));
                            if (!(_4502 <= 0.0f)) {
                              if (!(_4442) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_4471 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_4475 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_4479 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_4445)) << 3))), 0))).x) > 0.5f)) {
                                _4531 = __3__37__0__0__g_cloudDensityVolumes[_4445]._shapeParameter.x;
                                _4532 = __3__37__0__0__g_cloudDensityVolumes[_4445]._shapeParameter.z;
                                _4533 = __3__37__0__0__g_cloudDensityVolumes[_4445]._shapeParameter.w;
                                _4535 = __3__37__0__0__g_cloudDensityVolumes[_4445]._macroNoiseParameter.x;
                                _4536 = __3__37__0__0__g_cloudDensityVolumes[_4445]._macroNoiseParameter.y;
                                _4537 = __3__37__0__0__g_cloudDensityVolumes[_4445]._macroNoiseParameter.z;
                                _4538 = __3__37__0__0__g_cloudDensityVolumes[_4445]._macroNoiseParameter.w;
                                _4540 = __3__37__0__0__g_cloudDensityVolumes[_4445]._detailNoiseParameter.x;
                                _4541 = __3__37__0__0__g_cloudDensityVolumes[_4445]._detailNoiseParameter.y;
                                _4542 = __3__37__0__0__g_cloudDensityVolumes[_4445]._detailNoiseParameter.z;
                                _4543 = __3__37__0__0__g_cloudDensityVolumes[_4445]._detailNoiseParameter.w;
                                _4545 = __3__37__0__0__g_cloudDensityVolumes[_4445]._modeParameter.x;
                                _4546 = __3__37__0__0__g_cloudDensityVolumes[_4445]._modeParameter.y;
                                _4548 = __3__37__0__0__g_cloudDensityVolumes[_4445]._vortexParameter.x;
                                _4549 = __3__37__0__0__g_cloudDensityVolumes[_4445]._vortexParameter.y;
                                _4550 = __3__37__0__0__g_cloudDensityVolumes[_4445]._vortexParameter.z;
                                _4551 = __3__37__0__0__g_cloudDensityVolumes[_4445]._vortexParameter.w;
                                _4553 = __3__37__0__0__g_cloudDensityVolumes[_4445]._spiralParameter.x;
                                _4554 = __3__37__0__0__g_cloudDensityVolumes[_4445]._spiralParameter.y;
                                _4555 = __3__37__0__0__g_cloudDensityVolumes[_4445]._spiralParameter.z;
                                _4556 = __3__37__0__0__g_cloudDensityVolumes[_4445]._spiralParameter.w;
                                _4558 = __3__37__0__0__g_cloudDensityVolumes[_4445]._animationParameter.x;
                                _4559 = __3__37__0__0__g_cloudDensityVolumes[_4445]._animationParameter.y;
                                _4560 = __3__37__0__0__g_cloudDensityVolumes[_4445]._animationParameter.z;
                                _4561 = __3__37__0__0__g_cloudDensityVolumes[_4445]._animationParameter.w;
                                _4563 = __3__37__0__0__g_cloudDensityVolumes[_4445]._flowParameter.x;
                                _4564 = __3__37__0__0__g_cloudDensityVolumes[_4445]._flowParameter.y;
                                _4565 = __3__37__0__0__g_cloudDensityVolumes[_4445]._flowParameter.z;
                                _4567 = __3__37__0__0__g_cloudDensityVolumes[_4445]._tornadoParameter.x;
                                _4568 = __3__37__0__0__g_cloudDensityVolumes[_4445]._tornadoParameter.y;
                                _4569 = __3__37__0__0__g_cloudDensityVolumes[_4445]._tornadoParameter.z;
                                _4570 = __3__37__0__0__g_cloudDensityVolumes[_4445]._tornadoParameter.w;
                                if (_4442) {
                                  _4614 = sqrt((_4479 * _4479) + (_4471 * _4471)) * 2.0f;
                                  _4618 = saturate(1.0f - (_4614 / max(_4549, 0.0001f)));  // [sem: expr_sat]
                                  _4619 = _time.x * _4561;
                                  _4620 = (_4545 == 1);
                                  _4621 = (_4545 == 2);
                                  if (_4620) {
                                    _4698 = exp2(log2(_4618) * max(_4556, 0.0001f));
                                    _4700 = max(_4555, 0.0001f);
                                    _4704 = _4475 / (((max(_4554, 0.0001f) - _4700) * _4698) + _4700);
                                    _4711 = (((_4618 * _4618) * _4548) * ((_4614 * _4550) + _4475)) - (_4618 * _4619);
                                    _4712 = sin(_4711);
                                    _4713 = cos(_4711);
                                    _4716 = (_4713 * _4471) - (_4712 * _4479);
                                    _4719 = (_4713 * _4479) + (_4712 * _4471);
                                    if (_4621) {
                                      _4721 = 0.0f;
                                      _4722 = 1.0f;
                                      _4723 = _4698;
                                      _4724 = _4618;
                                      _4725 = _4716;
                                      _4726 = _4704;
                                      _4727 = _4719;
                                      _4747 = _4722;
                                      _4748 = _4723;
                                      _4749 = _4724;
                                      _4750 = _4725;
                                      _4751 = _4726;
                                      _4752 = _4727;
                                      _4753 = max(_4721, ((_4481 * 2.0f) + -1.0f));
                                    } else {
                                      _4732 = _4698;
                                      _4733 = _4716;
                                      _4734 = _4704;
                                      _4735 = _4719;
                                      _4736 = _4733 * 2.0f;
                                      _4737 = _4734 * 2.0f;
                                      _4738 = _4735 * 2.0f;
                                      _4747 = 1.0f;
                                      _4748 = _4732;
                                      _4749 = _4618;
                                      _4750 = _4733;
                                      _4751 = _4734;
                                      _4752 = _4735;
                                      _4753 = (sqrt(((_4737 * _4737) + (_4736 * _4736)) + (_4738 * _4738)) + -1.0f);
                                    }
                                  } else {
                                    if (_4621) {
                                      _4625 = saturate(_4475 + 0.5f);  // [sem: expr_sat]
                                      _4631 = max(_4567, 0.0001f);
                                      _4634 = ((max(_4568, 0.0001f) - _4631) * exp2(log2(_4625) * max(_4569, 0.0001f))) + _4631;
                                      _4636 = atan(_4479 / _4471);
                                      _4639 = (_4471 < 0.0f);
                                      _4640 = (_4471 == 0.0f);
                                      _4641 = (_4479 >= 0.0f);
                                      _4642 = (_4479 < 0.0f);
                                      _4652 = max(((float)((uint)((uint)(_4546)))), 1.0f);
                                      _4653 = _4625 * _4550;
                                      _4664 = _4634 * _4543;
                                      _4666 = max((_4634 - _4664), 0.0f);
                                      _4667 = _4614 - _4666;
                                      _4668 = _4666 * (acos(min(max(cos(((((_4653 * -6.2831855f) - _4619) + select((_4640 && _4641), 1.5707964f, select((_4640 && _4642), -1.5707964f, select((_4639 && _4642), (_4636 + -3.1415927f), select((_4639 && _4641), (_4636 + 3.1415927f), _4636))))) * _4652) + _4553), -1.0f), 1.0f)) / _4652);
                                      _4673 = _4614 - _4634;
                                      _4682 = saturate(1.0f - (_4614 / _4634));  // [sem: expr_sat]
                                      _4685 = ((_4682 + _4653) * _4548) - _4619;
                                      _4686 = sin(_4685);
                                      _4687 = cos(_4685);
                                      _4721 = ((saturate(_4551) * (((-0.0f - _4673) - _4664) + sqrt((_4667 * _4667) + (_4668 * _4668)))) + _4673);
                                      _4722 = _4634;
                                      _4723 = 0.0f;
                                      _4724 = _4682;
                                      _4725 = ((_4687 * _4471) - (_4686 * _4479));
                                      _4726 = _4475;
                                      _4727 = ((_4687 * _4479) + (_4686 * _4471));
                                      _4747 = _4722;
                                      _4748 = _4723;
                                      _4749 = _4724;
                                      _4750 = _4725;
                                      _4751 = _4726;
                                      _4752 = _4727;
                                      _4753 = max(_4721, ((_4481 * 2.0f) + -1.0f));
                                    } else {
                                      _4732 = 0.0f;
                                      _4733 = _4471;
                                      _4734 = _4475;
                                      _4735 = _4479;
                                      _4736 = _4733 * 2.0f;
                                      _4737 = _4734 * 2.0f;
                                      _4738 = _4735 * 2.0f;
                                      _4747 = 1.0f;
                                      _4748 = _4732;
                                      _4749 = _4618;
                                      _4750 = _4733;
                                      _4751 = _4734;
                                      _4752 = _4735;
                                      _4753 = (sqrt(((_4737 * _4737) + (_4736 * _4736)) + (_4738 * _4738)) + -1.0f);
                                    }
                                  }
                                  if (_4536 > 0.0f) {
                                    _4756 = _time.x * _4559;
                                    _4760 = max(_4535, 0.0001f);
                                    _4778 = (_4753 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_4756 * _4563) + _4537) + (_4760 * _4750)), (((_4756 * _4564) + _4538) + (_4760 * _4751)), (((_4756 * _4565) + _4542) + (_4760 * _4752))), 0.0f)).x) + -0.5f) * _4536));
                                  } else {
                                    _4778 = _4753;
                                  }
                                  if (_4620 && (_4551 > 0.0f)) {
                                    _4783 = atan(_4479 / _4471);
                                    _4786 = (_4471 < 0.0f);
                                    _4787 = (_4471 == 0.0f);
                                    _4788 = (_4479 >= 0.0f);
                                    _4789 = (_4479 < 0.0f);
                                    _4811 = (_4778 - (((_4551 * 0.5f) * _4749) * cos(((((_4614 * _4550) - _4619) + select((_4787 && _4788), 1.5707964f, select((_4787 && _4789), -1.5707964f, select((_4786 && _4789), (_4783 + -3.1415927f), select((_4786 && _4788), (_4783 + 3.1415927f), _4783))))) * max(((float)((uint)((uint)(_4546)))), 1.0f)) + _4553)));
                                  } else {
                                    _4811 = _4778;
                                  }
                                  if (_4621 && (_4570 > 0.0f)) {
                                    _4819 = max(_4811, ((_4747 * _4570) - _4614));
                                  } else {
                                    _4819 = _4811;
                                  }
                                  _4821 = max(_4533, 0.0001f);
                                  _4827 = saturate((((_4532 - (_4748 * _4558)) + _4819) + _4821) / (_4821 * 2.0f));  // [sem: expr_sat]
                                  _4832 = 1.0f - ((_4827 * _4827) * (3.0f - (_4827 * 2.0f)));
                                  if (!((_4832 >= 1.0f) || (((_3701 == 1) || (_4541 <= 0.0f)) || (_4832 <= 0.0f)))) {
                                    _4841 = _time.x * _4560;
                                    _4845 = max(_4540, 0.0001f);
                                    // [sem: expr_sat]
                                    _4869 = saturate(_4832 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_4841 * _4563) + _4537) + (_4845 * _4750)), (((_4841 * _4564) + _4538) + (_4845 * _4751)), (((_4841 * _4565) + _4542) + (_4845 * _4752))), 0.0f)).x) * _4541) * saturate(1.0f - abs((_4832 * 2.0f) + -1.0f))));
                                  } else {
                                    _4869 = _4832;  // [sem: expr_sat]
                                  }
                                  _4874 = (((_4502 * _4531) * _4869) + _4444);
                                } else {
                                  _4576 = (max(_4536, 0.0f) * 0.5f) + (max(_4533, 0.0001f) - _4532);
                                  if (_4545 == 1) {
                                    _4598 = (((_4576 + 1.001f) + max(_4558, 0.0f)) + (max(_4551, 0.0f) * 0.5f));
                                    _4599 = (1.0f / max(max(_4554, _4555), 0.0001f));
                                  } else {
                                    if (_4545 == 2) {
                                      _4598 = ((_4576 + 0.001f) + max(max(_4567, _4568), 0.0001f));
                                      _4599 = 0.0f;
                                    } else {
                                      _4598 = (_4576 + 1.001f);
                                      _4599 = 1.0f;
                                    }
                                  }
                                  _4600 = _4598 * 0.5f;
                                  _4601 = _4599 * _4475;
                                  if (_4600 > 0.0f) {
                                    if (dot(float3(_4471, _4601, _4479), float3(_4471, _4601, _4479)) < (_4600 * _4600)) {
                                      _4614 = sqrt((_4479 * _4479) + (_4471 * _4471)) * 2.0f;
                                      _4618 = saturate(1.0f - (_4614 / max(_4549, 0.0001f)));  // [sem: expr_sat]
                                      _4619 = _time.x * _4561;
                                      _4620 = (_4545 == 1);
                                      _4621 = (_4545 == 2);
                                      if (_4620) {
                                        _4698 = exp2(log2(_4618) * max(_4556, 0.0001f));
                                        _4700 = max(_4555, 0.0001f);
                                        _4704 = _4475 / (((max(_4554, 0.0001f) - _4700) * _4698) + _4700);
                                        _4711 = (((_4618 * _4618) * _4548) * ((_4614 * _4550) + _4475)) - (_4618 * _4619);
                                        _4712 = sin(_4711);
                                        _4713 = cos(_4711);
                                        _4716 = (_4713 * _4471) - (_4712 * _4479);
                                        _4719 = (_4713 * _4479) + (_4712 * _4471);
                                        if (_4621) {
                                          _4721 = 0.0f;
                                          _4722 = 1.0f;
                                          _4723 = _4698;
                                          _4724 = _4618;
                                          _4725 = _4716;
                                          _4726 = _4704;
                                          _4727 = _4719;
                                          _4747 = _4722;
                                          _4748 = _4723;
                                          _4749 = _4724;
                                          _4750 = _4725;
                                          _4751 = _4726;
                                          _4752 = _4727;
                                          _4753 = max(_4721, ((_4481 * 2.0f) + -1.0f));
                                        } else {
                                          _4732 = _4698;
                                          _4733 = _4716;
                                          _4734 = _4704;
                                          _4735 = _4719;
                                          _4736 = _4733 * 2.0f;
                                          _4737 = _4734 * 2.0f;
                                          _4738 = _4735 * 2.0f;
                                          _4747 = 1.0f;
                                          _4748 = _4732;
                                          _4749 = _4618;
                                          _4750 = _4733;
                                          _4751 = _4734;
                                          _4752 = _4735;
                                          _4753 = (sqrt(((_4737 * _4737) + (_4736 * _4736)) + (_4738 * _4738)) + -1.0f);
                                        }
                                      } else {
                                        if (_4621) {
                                          _4625 = saturate(_4475 + 0.5f);  // [sem: expr_sat]
                                          _4631 = max(_4567, 0.0001f);
                                          _4634 = ((max(_4568, 0.0001f) - _4631) * exp2(log2(_4625) * max(_4569, 0.0001f))) + _4631;
                                          _4636 = atan(_4479 / _4471);
                                          _4639 = (_4471 < 0.0f);
                                          _4640 = (_4471 == 0.0f);
                                          _4641 = (_4479 >= 0.0f);
                                          _4642 = (_4479 < 0.0f);
                                          _4652 = max(((float)((uint)((uint)(_4546)))), 1.0f);
                                          _4653 = _4625 * _4550;
                                          _4664 = _4634 * _4543;
                                          _4666 = max((_4634 - _4664), 0.0f);
                                          _4667 = _4614 - _4666;
                                          _4668 = _4666 * (acos(min(max(cos(((((_4653 * -6.2831855f) - _4619) + select((_4640 && _4641), 1.5707964f, select((_4640 && _4642), -1.5707964f, select((_4639 && _4642), (_4636 + -3.1415927f), select((_4639 && _4641), (_4636 + 3.1415927f), _4636))))) * _4652) + _4553), -1.0f), 1.0f)) / _4652);
                                          _4673 = _4614 - _4634;
                                          _4682 = saturate(1.0f - (_4614 / _4634));  // [sem: expr_sat]
                                          _4685 = ((_4682 + _4653) * _4548) - _4619;
                                          _4686 = sin(_4685);
                                          _4687 = cos(_4685);
                                          _4721 = ((saturate(_4551) * (((-0.0f - _4673) - _4664) + sqrt((_4667 * _4667) + (_4668 * _4668)))) + _4673);
                                          _4722 = _4634;
                                          _4723 = 0.0f;
                                          _4724 = _4682;
                                          _4725 = ((_4687 * _4471) - (_4686 * _4479));
                                          _4726 = _4475;
                                          _4727 = ((_4687 * _4479) + (_4686 * _4471));
                                          _4747 = _4722;
                                          _4748 = _4723;
                                          _4749 = _4724;
                                          _4750 = _4725;
                                          _4751 = _4726;
                                          _4752 = _4727;
                                          _4753 = max(_4721, ((_4481 * 2.0f) + -1.0f));
                                        } else {
                                          _4732 = 0.0f;
                                          _4733 = _4471;
                                          _4734 = _4475;
                                          _4735 = _4479;
                                          _4736 = _4733 * 2.0f;
                                          _4737 = _4734 * 2.0f;
                                          _4738 = _4735 * 2.0f;
                                          _4747 = 1.0f;
                                          _4748 = _4732;
                                          _4749 = _4618;
                                          _4750 = _4733;
                                          _4751 = _4734;
                                          _4752 = _4735;
                                          _4753 = (sqrt(((_4737 * _4737) + (_4736 * _4736)) + (_4738 * _4738)) + -1.0f);
                                        }
                                      }
                                      if (_4536 > 0.0f) {
                                        _4756 = _time.x * _4559;
                                        _4760 = max(_4535, 0.0001f);
                                        _4778 = (_4753 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_4756 * _4563) + _4537) + (_4760 * _4750)), (((_4756 * _4564) + _4538) + (_4760 * _4751)), (((_4756 * _4565) + _4542) + (_4760 * _4752))), 0.0f)).x) + -0.5f) * _4536));
                                      } else {
                                        _4778 = _4753;
                                      }
                                      if (_4620 && (_4551 > 0.0f)) {
                                        _4783 = atan(_4479 / _4471);
                                        _4786 = (_4471 < 0.0f);
                                        _4787 = (_4471 == 0.0f);
                                        _4788 = (_4479 >= 0.0f);
                                        _4789 = (_4479 < 0.0f);
                                        _4811 = (_4778 - (((_4551 * 0.5f) * _4749) * cos(((((_4614 * _4550) - _4619) + select((_4787 && _4788), 1.5707964f, select((_4787 && _4789), -1.5707964f, select((_4786 && _4789), (_4783 + -3.1415927f), select((_4786 && _4788), (_4783 + 3.1415927f), _4783))))) * max(((float)((uint)((uint)(_4546)))), 1.0f)) + _4553)));
                                      } else {
                                        _4811 = _4778;
                                      }
                                      if (_4621 && (_4570 > 0.0f)) {
                                        _4819 = max(_4811, ((_4747 * _4570) - _4614));
                                      } else {
                                        _4819 = _4811;
                                      }
                                      _4821 = max(_4533, 0.0001f);
                                      _4827 = saturate((((_4532 - (_4748 * _4558)) + _4819) + _4821) / (_4821 * 2.0f));  // [sem: expr_sat]
                                      _4832 = 1.0f - ((_4827 * _4827) * (3.0f - (_4827 * 2.0f)));
                                      if (!((_4832 >= 1.0f) || (((_3701 == 1) || (_4541 <= 0.0f)) || (_4832 <= 0.0f)))) {
                                        _4841 = _time.x * _4560;
                                        _4845 = max(_4540, 0.0001f);
                                        // [sem: expr_sat]
                                        _4869 = saturate(_4832 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_4841 * _4563) + _4537) + (_4845 * _4750)), (((_4841 * _4564) + _4538) + (_4845 * _4751)), (((_4841 * _4565) + _4542) + (_4845 * _4752))), 0.0f)).x) * _4541) * saturate(1.0f - abs((_4832 * 2.0f) + -1.0f))));
                                      } else {
                                        _4869 = _4832;  // [sem: expr_sat]
                                      }
                                      _4874 = (((_4502 * _4531) * _4869) + _4444);
                                    } else {
                                      _4874 = _4444;
                                    }
                                  } else {
                                    _4874 = _4444;
                                  }
                                }
                              } else {
                                _4874 = _4444;
                              }
                            } else {
                              _4874 = _4444;
                            }
                          } else {
                            _4874 = _4444;
                          }
                        } else {
                          _4874 = _4444;
                        }
                        _4875 = (int)(_4445) + (int)(1);
                        if ((uint)_4875 < (uint)16) {
                          _4444 = _4874;
                          _4445 = _4875;
                          continue;
                        } else {
                          _4878 = _4874;
                        }
                      } else {
                        _4878 = _4444;
                      }
                      _4881 = saturate(_4878);  // [sem: _4878_sat]
                      break;
                    }
                  } else {
                    _4881 = 0.0f;  // [sem: _4878_sat]
                  }
                  _4888 = max(_2631, (_distanceScale * _3667));
                  _4889 = ((_distanceScale * 20.0f) * (saturate(_4881 + (_4438 * _4428)) + saturate(_4297 + (_3851 * _3839))));
                  break;
                }
              } else {
                _2652 = 0.0f;
                _2653 = 0.0f;
                _2654 = 0;
                while(true) {
                  if ((uint)_2654 < (uint)_862) {
                    if (!((((int)((uint)(1) << _2654)) & _685) == 0)) {
                      _2663 = __3__37__0__0__g_cloudDensityVolumes[_2654]._relativeWorldToLocal[0].x;
                      _2664 = __3__37__0__0__g_cloudDensityVolumes[_2654]._relativeWorldToLocal[1].x;
                      _2665 = __3__37__0__0__g_cloudDensityVolumes[_2654]._relativeWorldToLocal[2].x;
                      _2667 = __3__37__0__0__g_cloudDensityVolumes[_2654]._relativeWorldToLocal[0].y;
                      _2668 = __3__37__0__0__g_cloudDensityVolumes[_2654]._relativeWorldToLocal[1].y;
                      _2669 = __3__37__0__0__g_cloudDensityVolumes[_2654]._relativeWorldToLocal[2].y;
                      _2671 = __3__37__0__0__g_cloudDensityVolumes[_2654]._relativeWorldToLocal[0].z;
                      _2672 = __3__37__0__0__g_cloudDensityVolumes[_2654]._relativeWorldToLocal[1].z;
                      _2673 = __3__37__0__0__g_cloudDensityVolumes[_2654]._relativeWorldToLocal[2].z;
                      _2675 = __3__37__0__0__g_cloudDensityVolumes[_2654]._relativeWorldToLocal[0].w;
                      _2676 = __3__37__0__0__g_cloudDensityVolumes[_2654]._relativeWorldToLocal[1].w;
                      _2677 = __3__37__0__0__g_cloudDensityVolumes[_2654]._relativeWorldToLocal[2].w;
                      _2681 = mad(_2671, _656, mad(_2667, _655, (_2663 * _654))) + _2675;
                      _2685 = mad(_2672, _656, mad(_2668, _655, (_2664 * _654))) + _2676;
                      _2689 = mad(_2673, _656, mad(_2669, _655, (_2665 * _654))) + _2677;
                      if (!(((abs(_2681) >= 0.5f) || (abs(_2685) >= 0.5f)) || (abs(_2689) >= 0.5f))) {
                        // [sem: _3__36__0__0__g_texCloudDensityVolumeShadow_sampleLod]
                        _2713 = __3__36__0__0__g_texCloudDensityVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(min(max((_2681 + 0.5f), 0.03125f), 0.96875f), min(max((_2685 + 0.5f), 0.03125f), 0.96875f), ((min(max((_2689 + 0.5f), 0.03125f), 0.96875f) + ((float)((uint)((uint)(_2654))))) * 0.0625f)), 0.0f);
                        _2719 = max(_2652, _2713.x);
                        _2720 = max(_2653, _2713.y);
                      } else {
                        _2719 = _2652;
                        _2720 = _2653;
                      }
                    } else {
                      _2719 = _2652;
                      _2720 = _2653;
                    }
                    _2721 = (int)(_2654) + (int)(1);
                    if ((uint)_2721 < (uint)16) {
                      _2652 = _2719;
                      _2653 = _2720;
                      _2654 = _2721;
                      continue;
                    } else {
                      _2724 = _2719;
                      _2725 = _2720;
                    }
                  } else {
                    _2724 = _2652;
                    _2725 = _2653;
                  }
                  _2734 = max(_2612, 1e-20f);
                  _4888 = max(_2631, ((log2(max((1.0f - _2724), 0.0019607844f)) * -1.3862944f) / _2734));
                  _4889 = ((log2(max((1.0f - _2725), 0.0019607844f)) * -1.3862944f) / _2734);
                  break;
                }
              }
            } else {
              _4888 = _2631;
              _4889 = _2635;
            }
          }
          _4890 = dot(float3(_1328, _1329, _1330), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z));
          _4894 = min(max(_1594, 16.0f), (_atmosphereThickness + -16.0f));
          _4902 = max(_4894, 0.0f);
          _4911 = (-0.0f - sqrt(((_earthRadius * 2.0f) + _4902) * _4902)) / (_earthRadius + _4902);
          if (_4890 > _4911) {
            _4934 = ((exp2(log2(saturate((_4890 - _4911) / (1.0f - _4911))) * 0.2f) * 0.4921875f) + 0.50390625f);
          } else {
            _4934 = ((exp2(log2(saturate((_4911 - _4890) / (_4911 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          }
          // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
          _4939 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_4894 + -16.0f) / (_atmosphereThickness + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _4934), 0.0f);
          _4949 = (_2549 > 0.0f);
          if (_4949) {
            _4951 = 1.0f - _2549;
            _4962 = (((_volumeFogScatterColor.x + -1.0f) * _4951) + _2545);
            _4963 = (((_volumeFogScatterColor.y + -1.0f) * _4951) + _2546);
            _4964 = (((_volumeFogScatterColor.z + -1.0f) * _4951) + _2547);
          } else {
            _4962 = (_volumeFogScatterColor.x * _2545);
            _4963 = (_volumeFogScatterColor.y * _2546);
            _4964 = (_volumeFogScatterColor.z * _2547);
          }
          _4965 = _2233 * saturate((1.0f - saturate(_647 / _261)) * 10.0f);
          if (_4965 > 1e-06f) {
            _4971 = max(_4965, 1e-06f);
            _4976 = ((_4965 * _2230) / _4971);
            _4977 = ((_4965 * _2231) / _4971);
            _4978 = ((_4965 * _2232) / _4971);
          } else {
            _4976 = 1.0f;
            _4977 = 1.0f;
            _4978 = 1.0f;
          }
          if (_4949) {
            _4980 = 1.0f - _2549;
            _4991 = (((_4976 + -1.0f) * _4980) + _2545);
            _4992 = (((_4977 + -1.0f) * _4980) + _2546);
            _4993 = (((_4978 + -1.0f) * _4980) + _2547);
          } else {
            _4991 = _4976;
            _4992 = _4977;
            _4993 = _4978;
          }
          _4998 = _650 * 0.5f;
          _5003 = ((_1604 + _620) * _4998) + _624;
          _5004 = ((_1605 + _619) * _4998) + _623;
          _5005 = ((_4965 + _618) * _4998) + _622;
          _5006 = ((_2556 + _617) * _4998) + _621;
          _5007 = _5006 + _5005;
          _5008 = _4939.x + _5003;
          _5015 = (float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 16) & 255)));
          _5018 = (float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 8) & 255)));
          _5020 = (float)((uint)((uint)(_rayleighScatteringColor & 255)));
          _5027 = _mieAerosolDensity * 2e-05f;
          _5028 = _5027 * (_mieAerosolAbsorption + 1.0f);
          _5029 = _5028 * (_4939.y + _5004);
          _5038 = _cloudScatteringCoefficient / _distanceScale;
          // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
          // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
          _5040 = (_5015 * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_1);
          _5041 = _5040 * _5008;
          _5042 = (_5038 * (_4888 + _5007)) + _5029;
          _5044 = (_5018 * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_2);
          _5045 = _5044 * _5008;
          _5047 = (_5020 * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_3);
          // RenoDX: <<< [Patch: SkySpectralOzone]
          _5048 = _5047 * _5008;
          _5053 = exp2((_5041 + _5042) * -1.442695f);
          _5054 = exp2((_5045 + _5042) * -1.442695f);
          _5055 = exp2((_5048 + _5042) * -1.442695f);
          // RenoDX: >>> [Patch: DawnDuskCloudReddening] [Version: 1.13.00]
          // Description: At cloud-dense ray-march steps during dawn/dusk, attenuates the green/blue
          //              transmittance channels (branchless *= below; red untouched) so sunrise and
          //              sunset clouds redden the way long-path Rayleigh-filtered sunlight should.
          //              Vanilla computes extinction uniformly across cloud and clear air, so clouds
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
          float _cloudRedFactor = CloudReddeningFactor((_5007 * (_4888 + _5038)), _dawnDuskFactor, false);
          _5053 *= 1.f;               // R unchanged
          _5054 *= _cloudRedFactor;   // G attenuated
          _5055 *= _cloudRedFactor;   // B attenuated
          // RenoDX: <<< [Patch: DawnDuskCloudReddening]
          _5068 = ((_5054 * 0.33951f) + (_5053 * 0.61312f)) + (_5055 * 0.04737f);
          _5069 = ((_5054 * 0.91636f) + (_5053 * 0.0702f)) + (_5055 * 0.01345f);
          _5070 = ((_5054 * 0.10958f) + (_5053 * 0.02062f)) + (_5055 * 0.8698f);
          _5071 = _5068 * _1589;
          _5072 = _5071 * _1605;
          _5073 = _5069 * _1589;
          _5074 = _5073 * _1605;
          _5075 = _5070 * _1589;
          _5076 = _5075 * _1605;
          _5077 = _5038 * _distanceScale;
          _5084 = exp2(log2(1.0f - exp2((_5077 * -14.42695f) * _4965)) * 1.25f);
          _5088 = 1.0f - exp2((_5077 * -288.539f) * _2556);
          _5090 = _1604 * 1.9607843e-07f;
          _5092 = ((_230 * 0.059683103f) * _1589) * _5090;
          _5100 = _miePhaseConst * _miePhaseConst;
          _5119 = ((_mieAerosolDensity * 1.5915493e-06f) * (((1.0f - _5100) * 3.0f) / ((_5100 + 2.0f) * 2.0f))) * (_230 / exp2(log2((_5100 + 1.0f) - (_miePhaseConst * _232)) * 1.5f));
          _5129 = _5084 * (((_240 * 64.0f) * _1589) * _4965);
          _5137 = (_258 * 2.0f) * _2556;
          _5140 = ((_5137 * _4962) * _5071) * _5088;
          _5143 = ((_5137 * _4963) * _5073) * _5088;
          _5146 = ((_5137 * _4964) * _5075) * _5088;
          _5176 = (_5038 * (_4889 + _5007)) + (_5028 * _5004);
          _5185 = exp2(((_5040 * _5003) + _5176) * -1.442695f);
          _5186 = exp2(((_5044 * _5003) + _5176) * -1.442695f);
          _5187 = exp2(((_5047 * _5003) + _5176) * -1.442695f);
          // RenoDX: >>> [Patch: DawnDuskCloudReddening] [Version: 1.13.00]
          // Description: Attenuates only the exact green and blue members of this native RGB transmittance triplet using the path-specific cloud optical depth; red is unchanged and the helper returns identity unless all feature gates are active.
          float _rndx_cloud_red_2_5187 = CloudReddeningFactor((_5007 * (_4889 + _5038)), _dawnDuskFactor, false);
          _5186 *= _rndx_cloud_red_2_5187;
          _5187 *= _rndx_cloud_red_2_5187;
          // RenoDX: <<< [Patch: DawnDuskCloudReddening]
          _5206 = _1605 * _5027;
          // RenoDX: >>> [Patch: SkySpectralRayleigh] [Version: 1.16.00]
          // Description: Selects which matrix converts Rayleigh in-scatter radiance into the working
          //              space. Beta stays native everywhere, so extinction and ozone are untouched;
          //              only the conversion changes. Each row carries two Rayleigh radiance terms:
          //              the view-path term against the cloud-attenuated transmittance triple
          //              (_5053/_5054/_5055) and the sun-path term against the sun transmittance
          //              triple (_5185/_5186/_5187), and both convert per wavelength through
          //              SKY_SPECTRAL_TO_WORKING when enabled. The cloud, volume-fog and Mie terms
          //              carry display-referred artist colour and keep the vanilla matrix, as does
          //              transmittance itself. 2.04.00 gives the cloud and fog in-scatter per-channel
          //              weights (_4976.._4978, _4991.._4993); they stay inside the SKY_VAN_DOT factor
          //              exactly as the native expression has them. Each Off arm is the complete native
          //              expression.
          _5229 = SKY_SCATTERING
            ? (((((_5140 + ((_5129 * _4976) * _5068)) * _5038) + SKY_RAY_INSCATTER(0, _5053, _5054, _5055, _5015, _5018, _5020, _5092)) + ((_5119 * _5072) * _mieScatterColor.x)) + (_1396 * SKY_RAY_INSCATTER(0, _5185, _5186, _5187, _5015, _5018, _5020, _5090) + _1396 * SKY_VAN_DOT(0, _5185, _5186, _5187) * ((_mieScatterColor.x * _5206) + (_5038 * ((_4991 * _2556) + (_4976 * _4965)))))) * _650
            : (((((_5140 + ((_5129 * _4976) * _5068)) * _5038) + ((_5015 * _5092) * _5068)) + ((_5119 * _5072) * _mieScatterColor.x)) + ((_1396 * (((_5186 * 0.33951f) + (_5185 * 0.61312f)) + (_5187 * 0.04737f))) * (((_mieScatterColor.x * _5206) + (_5015 * _5090)) + (_5038 * ((_4991 * _2556) + (_4976 * _4965)))))) * _650;
          _5237 = SKY_SCATTERING
            ? (((((_5143 + ((_5129 * _4977) * _5069)) * _5038) + SKY_RAY_INSCATTER(1, _5053, _5054, _5055, _5015, _5018, _5020, _5092)) + ((_5119 * _5074) * _mieScatterColor.y)) + (_1397 * SKY_RAY_INSCATTER(1, _5185, _5186, _5187, _5015, _5018, _5020, _5090) + _1397 * SKY_VAN_DOT(1, _5185, _5186, _5187) * ((_mieScatterColor.y * _5206) + (_5038 * ((_4992 * _2556) + (_4977 * _4965)))))) * _650
            : (((((_5143 + ((_5129 * _4977) * _5069)) * _5038) + ((_5018 * _5092) * _5069)) + ((_5119 * _5074) * _mieScatterColor.y)) + ((_1397 * (((_5186 * 0.91636f) + (_5185 * 0.0702f)) + (_5187 * 0.01345f))) * (((_mieScatterColor.y * _5206) + (_5018 * _5090)) + (_5038 * ((_4992 * _2556) + (_4977 * _4965)))))) * _650;
          _5245 = SKY_SCATTERING
            ? (((((_5146 + ((_5129 * _4978) * _5070)) * _5038) + SKY_RAY_INSCATTER(2, _5053, _5054, _5055, _5015, _5018, _5020, _5092)) + ((_5119 * _5076) * _mieScatterColor.z)) + (_1398 * SKY_RAY_INSCATTER(2, _5185, _5186, _5187, _5015, _5018, _5020, _5090) + _1398 * SKY_VAN_DOT(2, _5185, _5186, _5187) * ((_mieScatterColor.z * _5206) + (_5038 * ((_4993 * _2556) + (_4978 * _4965)))))) * _650
            : (((((_5146 + ((_5129 * _4978) * _5070)) * _5038) + ((_5020 * _5092) * _5070)) + ((_5119 * _5076) * _mieScatterColor.z)) + ((_1398 * (((_5186 * 0.10958f) + (_5185 * 0.02062f)) + (_5187 * 0.8698f))) * (((_mieScatterColor.z * _5206) + (_5020 * _5090)) + (_5038 * ((_4993 * _2556) + (_4978 * _4965)))))) * _650;
          // RenoDX: <<< [Patch: SkySpectralRayleigh]
          if (_4965 > 0.001f) {
            _5249 = _cloudPhaseConstFront * 0.5f;
            _5250 = _5249 * _5249;
            _5264 = ((((1.0f - _5250) * 3.0f) / ((_5250 + 2.0f) * 2.0f)) * 0.07957747f) * (_230 / exp2(log2((1.0f - (_cloudPhaseConstFront * _220)) + _5250) * 1.5f));
            _5268 = (_5038 * ((_4888 * 0.2f) + _5007)) + _5029;
            _5275 = exp2((_5041 + _5268) * -1.442695f);
            _5276 = exp2((_5045 + _5268) * -1.442695f);
            _5277 = exp2((_5048 + _5268) * -1.442695f);
            // RenoDX: >>> [Patch: DawnDuskCloudReddening] [Version: 1.13.00]
            // Description: At cloud-dense ray-march steps during dawn/dusk, attenuates the green/blue
            //              transmittance channels (branchless *= below; red untouched) so sunrise and
            //              sunset clouds redden the way long-path Rayleigh-filtered sunlight should.
            //              Vanilla computes extinction uniformly across cloud and clear air, so clouds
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
            float _cloudRedFactor3 = CloudReddeningFactor((_5007 * ((_4888 * 0.20000000298023224f) + _5038)), _dawnDuskFactor, false);
            _5275 *= 1.f;                // R unchanged
            _5276 *= _cloudRedFactor3;   // G attenuated
            _5277 *= _cloudRedFactor3;   // B attenuated
            // RenoDX: <<< [Patch: DawnDuskCloudReddening]
            _5296 = _5038 * (((_4965 * _1589) * 51.2f) * _650);
            _5313 = (((((_5296 * _4976) * _5084) * _5264) * (((_5276 * 0.33951f) + (_5275 * 0.61312f)) + (_5277 * 0.04737f))) + _5229);
            _5314 = (((((_5296 * _4977) * _5084) * _5264) * (((_5276 * 0.91636f) + (_5275 * 0.0702f)) + (_5277 * 0.01345f))) + _5237);
            _5315 = (((((_5296 * _4978) * _5084) * _5264) * (((_5276 * 0.10958f) + (_5275 * 0.02062f)) + (_5277 * 0.8698f))) + _5245);
          } else {
            _5313 = _5229;
            _5314 = _5237;
            _5315 = _5245;
          }
          _5316 = saturate(((float)((int)((int)(((float)((uint)((uint)(_1289)))) * 0.33f)))) + _147) * _215;
          _5329 = _643;
          _5330 = select(_1284, _1286, 0);
          _5331 = _1289;
          _5332 = (((((_5140 + (_5072 * _5027)) * _650) * (_precomputedAmbients[48].x)) + _627) + (_5313 * _5316));
          _5333 = (((((_5143 + (_5074 * _5027)) * _650) * (_precomputedAmbients[48].y)) + _626) + (_5314 * _5316));
          _5334 = (((((_5146 + (_5076 * _5027)) * _650) * (_precomputedAmbients[48].z)) + _625) + (_5315 * _5316));
          _5335 = _5003;
          _5336 = _5004;
          _5337 = _5005;
          _5338 = _5006;
          _5339 = _1604;
          _5340 = _1605;
          _5341 = _4965;
          _5342 = _2556;
          _5343 = ((int)(uint)(_1305));
          _5344 = ((int)(uint)((int)(exp2((_5007 * -1.442695f) * _5038) < 0.001f)));
        }
        _5345 = (uint)((uint)(_5331)) + (uint)(1);
        if ((((uint)_5345 < (uint)300) && (_5343 != 0)) && (_5344 == 0)) {
          _616 = _5343;
          _617 = _5342;
          _618 = _5341;
          _619 = _5340;
          _620 = _5339;
          _621 = _5338;
          _622 = _5337;
          _623 = _5336;
          _624 = _5335;
          _625 = _5334;
          _626 = _5333;
          _627 = _5332;
          _628 = _5345;
          _629 = _5330;
          _630 = _5329;
          continue;
        }
        _5353 = select((_5344 != 0), 1e+06f, _5337);
        if (_148) {
          _5359 = _cloudCirrusAltitude + _earthRadius;
          _5363 = _170 - ((_167 - (_5359 * _5359)) * _171);
          if (!(_5363 < 0.0f)) {
            _5371 = ((sqrt(_5363) - _166) / (_164 * 2.0f));
          } else {
            _5371 = -1.0f;
          }
          _5375 = _170 - ((_167 - (_earthRadius * _earthRadius)) * _171);
          if (!(_5375 < 0.0f)) {
            _5383 = ((sqrt(_5375) - _166) / (_164 * 2.0f));
          } else {
            _5383 = -1.0f;
          }
          if ((_5371 >= 0.0f) && (_5383 <= 0.0f)) {
            _5389 = _cloudCirrusScale * 5e-05f;
            _5390 = _5371 * _132;
            _5392 = _5371 * _134;
            _5393 = _5390 + _viewPos.x;
            _5394 = (_5371 * _133) + _viewPos.y;
            _5395 = _5392 + _viewPos.z;
            _5403 = (_5393 * _5389) - (_cloudScroll.y * 0.0003f);
            _5404 = (_5395 * _5389) - (_cloudScroll.x * 0.0003f);
            // [sem: _3__36__0__0__g_texCirrus_SampleBias]
            _5408 = __3__36__0__0__g_texCirrus.SampleBias(__0__95__0__0__g_samplerAnisotropicWrap, float2(_5403, _5404), -1.0f, int2(0, 0));
            _54[0] = _5408.x;
            _54[1] = _5408.y;
            _54[2] = _5408.z;
            _54[3] = _5408.w;
            _5420 = max(0.01f, ((3.0f - _cloudCirrusDensity) * 20000.0f));
            _5424 = sqrt((_5390 * _5390) + (_5392 * _5392));
            if (!(_5424 > _5420)) {
              _5432 = (1.0f - cos((1.5707964f / _5420) * _5424));
            } else {
              _5432 = 1.0f;
            }
            _5433 = _5432 * _cloudCirrusDensity;
            _54[0] = ((_5408.x * _cloudCirrusWeightR) * _5433);
            _54[1] = ((_5433 * _5408.y) * _cloudCirrusWeightG);
            _54[2] = ((_5433 * _5408.z) * _cloudCirrusWeightB);
            _5462 = ((((sin(mad(_5404, -0.6f, (_5403 * 0.8f)) * 3.03f) * 0.25f) * sin(mad(_5404, 0.8f, (_5403 * 0.6f)) * 3.03f)) + ((sin(_5403 * 1.5f) * 0.5f) * sin(_5404 * 1.5f))) * 1.6000001f) + 1.5f;
            _5465 = (int)(min(max(_5462, 0.0f), 2.0f));
            _5474 = _54[min((uint)(_5465), 3u)];
            _5477 = (((_54[min((uint)(((int)((int)(_5465) + (int)(1)) % (int)(3))), 3u)]) - _5474) * saturate(_5462 - ((float)((int)(_5465))))) + _5474;
            _5478 = _5394 + _earthRadius;
            _5479 = _5393 * _5393;
            _5481 = _5395 * _5395;
            _5482 = _5481 + _5479;
            _5484 = sqrt(_5482 + (_5478 * _5478));
            _5485 = _5393 / _5484;
            _5486 = _5478 / _5484;
            _5487 = _5395 / _5484;
            _5488 = _5484 - _earthRadius;
            if (_5488 > 0.0f) {
              _5491 = dot(float3(_5485, _5486, _5487), float3(_132, _133, _134));
              _5501 = min(max(_5488, 16.0f), (_atmosphereThickness + -16.0f));
              _5509 = max(_5501, 0.0f);
              _5516 = (-0.0f - sqrt((_5509 + (_earthRadius * 2.0f)) * _5509)) / (_5509 + _earthRadius);
              if (_5491 > _5516) {
                _5539 = ((exp2(log2(saturate((_5491 - _5516) / (1.0f - _5516))) * 0.2f) * 0.4921875f) + 0.50390625f);
              } else {
                _5539 = ((exp2(log2(saturate((_5516 - _5491) / (_5516 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
              }
              // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod]
              _5549 = __3__36__0__0__g_texPrecomputedLUTMultiGatherAccum.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(((exp2(log2(saturate((_5501 + -16.0f) / (_atmosphereThickness + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _5539, ((1.0f - exp2(-1.1541561f - (dot(float3(_5485, _5486, _5487), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z)) * 4.039546f))) * 1.0280913f)), 0.0f);
              _5554 = _5549.x;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
              _5555 = _5549.y;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
              _5556 = _5549.z;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            } else {
              _5554 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
              _5555 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
              _5556 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            }
            _5561 = max(_5488, 0.01f);
            _5562 = -0.0f - _5561;
            _5571 = exp2((_5562 / _rayleighScaledHeight) * 1.442695f);
            _5572 = exp2((_5562 / _mieScaledHeight) * 1.442695f);
            _5576 = _5393 - _viewPos.x;
            _5577 = _5395 - _viewPos.z;
            _5580 = (_5576 * _5576) + (_5577 * _5577);
            _5581 = sqrt(_5580);
            _5587 = max(((_5581 * _5581) + -400000.0f), 0.0f) * 1e-06f;
            _5588 = _cloudAltitude - _5587;
            _5591 = _cloudDetailScale * 0.004f;
            _5594 = _cloudBaseScale * 0.0004f;
            _5597 = _5394 + _earthRadius;
            _5604 = (((-0.0f - _earthRadius) - _5588) + sqrt(_5482 + (_5597 * _5597))) / _cloudThickness;
            if (!((_5604 < 0.0f) || (_5604 > 1.0f))) {
              _5627 = (((_cloudFlow * 0.001f) * _cloudScrollMultiplier) * _time.x) + _cloudSeed;
              _5628 = _5394 - _5588;
              _5642 = _5591 / _5594;
              _5643 = _5642 * _5594;
              _5645 = _5642 * _5627;
              _5661 = (4.0f - (saturate(max((_5581 + -2500.0f), 0.0f) * 0.05f) * 3.0f)) * (_cloudDetailScale * 0.001884f);
              _5665 = _5643 * 4.355f;
              _5682 = 1.0f - sqrt(saturate((1.0f - _5604) * 1.4285715f));
              _5700 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_5591 * _5393) - (_5643 * _cloudScroll.x)), ((_5628 * _5591) - _5645), ((_5591 * _5395) - (_5643 * _cloudScroll.y))), 0.0f)).x)) * _cloudDetailRatio) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_5661 * _5393) - (_5665 * _cloudScroll.x)), ((_5661 * _5628) - (_5645 * 4.355f)), ((_5661 * _5395) - (_5665 * _cloudScroll.y))), 0.0f)).x)) * ((saturate(_5604 * 4.0f) * 0.8f) + 0.2f);
              _5707 = (saturate(((saturate(saturate(((saturate((_cloudBaseDensity * 0.5f) + 0.175f) * 3.0f) + -1.5f) + ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_5594 * (_5393 - _cloudScroll.x)), ((_5594 * _5628) - _5627), (_5594 * (_5395 - _cloudScroll.y))), 0.0f)).x) + -0.5f) * ((_cloudBaseContrast * 10.0f) + 1.0f))) - max((_5682 * 0.5f), ((_5682 * _5682) * _5682))) * saturate(_5604 * 10.0f)) - _5700) / (1.0f - _5700)) * _cloudAlpha);
            } else {
              _5707 = 0.0f;
            }
            if (_cloudFadeRange > 1e-05f) {
              _5719 = saturate((((1.0f - _cloudNear) * _5581) / max(1e-05f, _cloudFadeRange)) + _cloudNear);  // [sem: expr_sat]
            } else {
              _5719 = 1.0f;  // [sem: expr_sat]
            }
            _5724 = select(((uint)_cloudDensityVolumeInfo.x < (uint)17), _cloudDensityVolumeInfo.x, 0);
            if (!((_473 == 0) || (_5724 == 0))) {
              _5731 = ((_cloudDensityVolumeInfo.y & 32) != 0);
              _5733 = 0.0f;
              _5734 = 0;
              while(true) {
                if ((uint)_5734 < (uint)_5724) {
                  if (!((((int)((uint)(1) << _5734)) & _473) == 0)) {
                    _5743 = __3__37__0__0__g_cloudDensityVolumes[_5734]._relativeWorldToLocal[0].x;
                    _5744 = __3__37__0__0__g_cloudDensityVolumes[_5734]._relativeWorldToLocal[1].x;
                    _5745 = __3__37__0__0__g_cloudDensityVolumes[_5734]._relativeWorldToLocal[2].x;
                    _5747 = __3__37__0__0__g_cloudDensityVolumes[_5734]._relativeWorldToLocal[0].y;
                    _5748 = __3__37__0__0__g_cloudDensityVolumes[_5734]._relativeWorldToLocal[1].y;
                    _5749 = __3__37__0__0__g_cloudDensityVolumes[_5734]._relativeWorldToLocal[2].y;
                    _5751 = __3__37__0__0__g_cloudDensityVolumes[_5734]._relativeWorldToLocal[0].z;
                    _5752 = __3__37__0__0__g_cloudDensityVolumes[_5734]._relativeWorldToLocal[1].z;
                    _5753 = __3__37__0__0__g_cloudDensityVolumes[_5734]._relativeWorldToLocal[2].z;
                    _5755 = __3__37__0__0__g_cloudDensityVolumes[_5734]._relativeWorldToLocal[0].w;
                    _5756 = __3__37__0__0__g_cloudDensityVolumes[_5734]._relativeWorldToLocal[1].w;
                    _5757 = __3__37__0__0__g_cloudDensityVolumes[_5734]._relativeWorldToLocal[2].w;
                    _5761 = mad(_5751, _5395, mad(_5747, _5394, (_5743 * _5393))) + _5755;
                    _5765 = mad(_5752, _5395, mad(_5748, _5394, (_5744 * _5393))) + _5756;
                    _5769 = mad(_5753, _5395, mad(_5749, _5394, (_5745 * _5393))) + _5757;
                    _5771 = abs(_5765);
                    _5777 = max((abs(_5761) + -0.5f), max((_5771 + -0.5f), (abs(_5769) + -0.5f)));
                    if (!(_5777 >= 0.0f)) {
                      _5781 = __3__37__0__0__g_cloudDensityVolumes[_5734]._shapeParameter.y;
                      _5784 = max((saturate(_5781) * 0.5f), 0.0001f);
                      _5787 = saturate((_5784 + _5777) / _5784);  // [sem: expr_sat]
                      _5792 = 1.0f - ((_5787 * _5787) * (3.0f - (_5787 * 2.0f)));
                      if (!(_5792 <= 0.0f)) {
                        if (!(_5731) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_5761 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_5765 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_5769 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_5734)) << 3))), 0))).x) > 0.5f)) {
                          _5821 = __3__37__0__0__g_cloudDensityVolumes[_5734]._shapeParameter.x;
                          _5822 = __3__37__0__0__g_cloudDensityVolumes[_5734]._shapeParameter.z;
                          _5823 = __3__37__0__0__g_cloudDensityVolumes[_5734]._shapeParameter.w;
                          _5825 = __3__37__0__0__g_cloudDensityVolumes[_5734]._macroNoiseParameter.x;
                          _5826 = __3__37__0__0__g_cloudDensityVolumes[_5734]._macroNoiseParameter.y;
                          _5827 = __3__37__0__0__g_cloudDensityVolumes[_5734]._macroNoiseParameter.z;
                          _5828 = __3__37__0__0__g_cloudDensityVolumes[_5734]._macroNoiseParameter.w;
                          _5830 = __3__37__0__0__g_cloudDensityVolumes[_5734]._detailNoiseParameter.x;
                          _5831 = __3__37__0__0__g_cloudDensityVolumes[_5734]._detailNoiseParameter.y;
                          _5832 = __3__37__0__0__g_cloudDensityVolumes[_5734]._detailNoiseParameter.z;
                          _5833 = __3__37__0__0__g_cloudDensityVolumes[_5734]._detailNoiseParameter.w;
                          _5835 = __3__37__0__0__g_cloudDensityVolumes[_5734]._modeParameter.x;
                          _5836 = __3__37__0__0__g_cloudDensityVolumes[_5734]._modeParameter.y;
                          _5838 = __3__37__0__0__g_cloudDensityVolumes[_5734]._vortexParameter.x;
                          _5839 = __3__37__0__0__g_cloudDensityVolumes[_5734]._vortexParameter.y;
                          _5840 = __3__37__0__0__g_cloudDensityVolumes[_5734]._vortexParameter.z;
                          _5841 = __3__37__0__0__g_cloudDensityVolumes[_5734]._vortexParameter.w;
                          _5843 = __3__37__0__0__g_cloudDensityVolumes[_5734]._spiralParameter.x;
                          _5844 = __3__37__0__0__g_cloudDensityVolumes[_5734]._spiralParameter.y;
                          _5845 = __3__37__0__0__g_cloudDensityVolumes[_5734]._spiralParameter.z;
                          _5846 = __3__37__0__0__g_cloudDensityVolumes[_5734]._spiralParameter.w;
                          _5848 = __3__37__0__0__g_cloudDensityVolumes[_5734]._animationParameter.x;
                          _5849 = __3__37__0__0__g_cloudDensityVolumes[_5734]._animationParameter.y;
                          _5850 = __3__37__0__0__g_cloudDensityVolumes[_5734]._animationParameter.z;
                          _5851 = __3__37__0__0__g_cloudDensityVolumes[_5734]._animationParameter.w;
                          _5853 = __3__37__0__0__g_cloudDensityVolumes[_5734]._flowParameter.x;
                          _5854 = __3__37__0__0__g_cloudDensityVolumes[_5734]._flowParameter.y;
                          _5855 = __3__37__0__0__g_cloudDensityVolumes[_5734]._flowParameter.z;
                          _5857 = __3__37__0__0__g_cloudDensityVolumes[_5734]._tornadoParameter.x;
                          _5858 = __3__37__0__0__g_cloudDensityVolumes[_5734]._tornadoParameter.y;
                          _5859 = __3__37__0__0__g_cloudDensityVolumes[_5734]._tornadoParameter.z;
                          _5860 = __3__37__0__0__g_cloudDensityVolumes[_5734]._tornadoParameter.w;
                          if (_5731) {
                            _5904 = sqrt((_5769 * _5769) + (_5761 * _5761)) * 2.0f;
                            _5908 = saturate(1.0f - (_5904 / max(_5839, 0.0001f)));  // [sem: expr_sat]
                            _5909 = _time.x * _5851;
                            _5910 = (_5835 == 1);
                            _5911 = (_5835 == 2);
                            if (_5910) {
                              _5988 = exp2(log2(_5908) * max(_5846, 0.0001f));
                              _5990 = max(_5845, 0.0001f);
                              _5994 = _5765 / (((max(_5844, 0.0001f) - _5990) * _5988) + _5990);
                              _6001 = (((_5908 * _5908) * _5838) * ((_5904 * _5840) + _5765)) - (_5908 * _5909);
                              _6002 = sin(_6001);
                              _6003 = cos(_6001);
                              _6006 = (_6003 * _5761) - (_6002 * _5769);
                              _6009 = (_6003 * _5769) + (_6002 * _5761);
                              if (_5911) {
                                _6011 = 0.0f;
                                _6012 = 1.0f;
                                _6013 = _5988;
                                _6014 = _5908;
                                _6015 = _6006;
                                _6016 = _5994;
                                _6017 = _6009;
                                _6037 = _6012;
                                _6038 = _6013;
                                _6039 = _6014;
                                _6040 = _6015;
                                _6041 = _6016;
                                _6042 = _6017;
                                _6043 = max(_6011, ((_5771 * 2.0f) + -1.0f));
                              } else {
                                _6022 = _5988;
                                _6023 = _6006;
                                _6024 = _5994;
                                _6025 = _6009;
                                _6026 = _6023 * 2.0f;
                                _6027 = _6024 * 2.0f;
                                _6028 = _6025 * 2.0f;
                                _6037 = 1.0f;
                                _6038 = _6022;
                                _6039 = _5908;
                                _6040 = _6023;
                                _6041 = _6024;
                                _6042 = _6025;
                                _6043 = (sqrt(((_6027 * _6027) + (_6026 * _6026)) + (_6028 * _6028)) + -1.0f);
                              }
                            } else {
                              if (_5911) {
                                _5915 = saturate(_5765 + 0.5f);  // [sem: expr_sat]
                                _5921 = max(_5857, 0.0001f);
                                _5924 = ((max(_5858, 0.0001f) - _5921) * exp2(log2(_5915) * max(_5859, 0.0001f))) + _5921;
                                _5926 = atan(_5769 / _5761);
                                _5929 = (_5761 < 0.0f);
                                _5930 = (_5761 == 0.0f);
                                _5931 = (_5769 >= 0.0f);
                                _5932 = (_5769 < 0.0f);
                                _5942 = max(((float)((uint)((uint)(_5836)))), 1.0f);
                                _5943 = _5915 * _5840;
                                _5954 = _5924 * _5833;
                                _5956 = max((_5924 - _5954), 0.0f);
                                _5957 = _5904 - _5956;
                                _5958 = _5956 * (acos(min(max(cos(((((_5943 * -6.2831855f) - _5909) + select((_5930 && _5931), 1.5707964f, select((_5930 && _5932), -1.5707964f, select((_5929 && _5932), (_5926 + -3.1415927f), select((_5929 && _5931), (_5926 + 3.1415927f), _5926))))) * _5942) + _5843), -1.0f), 1.0f)) / _5942);
                                _5963 = _5904 - _5924;
                                _5972 = saturate(1.0f - (_5904 / _5924));  // [sem: expr_sat]
                                _5975 = ((_5972 + _5943) * _5838) - _5909;
                                _5976 = sin(_5975);
                                _5977 = cos(_5975);
                                _6011 = ((saturate(_5841) * (((-0.0f - _5963) - _5954) + sqrt((_5957 * _5957) + (_5958 * _5958)))) + _5963);
                                _6012 = _5924;
                                _6013 = 0.0f;
                                _6014 = _5972;
                                _6015 = ((_5977 * _5761) - (_5976 * _5769));
                                _6016 = _5765;
                                _6017 = ((_5977 * _5769) + (_5976 * _5761));
                                _6037 = _6012;
                                _6038 = _6013;
                                _6039 = _6014;
                                _6040 = _6015;
                                _6041 = _6016;
                                _6042 = _6017;
                                _6043 = max(_6011, ((_5771 * 2.0f) + -1.0f));
                              } else {
                                _6022 = 0.0f;
                                _6023 = _5761;
                                _6024 = _5765;
                                _6025 = _5769;
                                _6026 = _6023 * 2.0f;
                                _6027 = _6024 * 2.0f;
                                _6028 = _6025 * 2.0f;
                                _6037 = 1.0f;
                                _6038 = _6022;
                                _6039 = _5908;
                                _6040 = _6023;
                                _6041 = _6024;
                                _6042 = _6025;
                                _6043 = (sqrt(((_6027 * _6027) + (_6026 * _6026)) + (_6028 * _6028)) + -1.0f);
                              }
                            }
                            if (_5826 > 0.0f) {
                              _6046 = _time.x * _5849;
                              _6050 = max(_5825, 0.0001f);
                              _6068 = (_6043 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_6046 * _5853) + _5827) + (_6050 * _6040)), (((_6046 * _5854) + _5828) + (_6050 * _6041)), (((_6046 * _5855) + _5832) + (_6050 * _6042))), 0.0f)).x) + -0.5f) * _5826));
                            } else {
                              _6068 = _6043;
                            }
                            if (_5910 && (_5841 > 0.0f)) {
                              _6073 = atan(_5769 / _5761);
                              _6076 = (_5761 < 0.0f);
                              _6077 = (_5761 == 0.0f);
                              _6078 = (_5769 >= 0.0f);
                              _6079 = (_5769 < 0.0f);
                              _6101 = (_6068 - (((_5841 * 0.5f) * _6039) * cos(((((_5904 * _5840) - _5909) + select((_6077 && _6078), 1.5707964f, select((_6077 && _6079), -1.5707964f, select((_6076 && _6079), (_6073 + -3.1415927f), select((_6076 && _6078), (_6073 + 3.1415927f), _6073))))) * max(((float)((uint)((uint)(_5836)))), 1.0f)) + _5843)));
                            } else {
                              _6101 = _6068;
                            }
                            if (_5911 && (_5860 > 0.0f)) {
                              _6109 = max(_6101, ((_6037 * _5860) - _5904));
                            } else {
                              _6109 = _6101;
                            }
                            _6111 = max(_5823, 0.0001f);
                            _6117 = saturate((((_5822 - (_6038 * _5848)) + _6109) + _6111) / (_6111 * 2.0f));  // [sem: expr_sat]
                            _6122 = 1.0f - ((_6117 * _6117) * (3.0f - (_6117 * 2.0f)));
                            if (!((_6122 >= 1.0f) || ((_5831 <= 0.0f) || (_6122 <= 0.0f)))) {
                              _6129 = _time.x * _5850;
                              _6133 = max(_5830, 0.0001f);
                              // [sem: expr_sat]
                              _6157 = saturate(_6122 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_6129 * _5853) + _5827) + (_6133 * _6040)), (((_6129 * _5854) + _5828) + (_6133 * _6041)), (((_6129 * _5855) + _5832) + (_6133 * _6042))), 0.0f)).x) * _5831) * saturate(1.0f - abs((_6122 * 2.0f) + -1.0f))));
                            } else {
                              _6157 = _6122;  // [sem: expr_sat]
                            }
                            _6162 = (((_5792 * _5821) * _6157) + _5733);
                          } else {
                            _5866 = (max(_5826, 0.0f) * 0.5f) + (max(_5823, 0.0001f) - _5822);
                            if (_5835 == 1) {
                              _5888 = (((_5866 + 1.001f) + max(_5848, 0.0f)) + (max(_5841, 0.0f) * 0.5f));
                              _5889 = (1.0f / max(max(_5844, _5845), 0.0001f));
                            } else {
                              if (_5835 == 2) {
                                _5888 = ((_5866 + 0.001f) + max(max(_5857, _5858), 0.0001f));
                                _5889 = 0.0f;
                              } else {
                                _5888 = (_5866 + 1.001f);
                                _5889 = 1.0f;
                              }
                            }
                            _5890 = _5888 * 0.5f;
                            _5891 = _5889 * _5765;
                            if (_5890 > 0.0f) {
                              if (dot(float3(_5761, _5891, _5769), float3(_5761, _5891, _5769)) < (_5890 * _5890)) {
                                _5904 = sqrt((_5769 * _5769) + (_5761 * _5761)) * 2.0f;
                                _5908 = saturate(1.0f - (_5904 / max(_5839, 0.0001f)));  // [sem: expr_sat]
                                _5909 = _time.x * _5851;
                                _5910 = (_5835 == 1);
                                _5911 = (_5835 == 2);
                                if (_5910) {
                                  _5988 = exp2(log2(_5908) * max(_5846, 0.0001f));
                                  _5990 = max(_5845, 0.0001f);
                                  _5994 = _5765 / (((max(_5844, 0.0001f) - _5990) * _5988) + _5990);
                                  _6001 = (((_5908 * _5908) * _5838) * ((_5904 * _5840) + _5765)) - (_5908 * _5909);
                                  _6002 = sin(_6001);
                                  _6003 = cos(_6001);
                                  _6006 = (_6003 * _5761) - (_6002 * _5769);
                                  _6009 = (_6003 * _5769) + (_6002 * _5761);
                                  if (_5911) {
                                    _6011 = 0.0f;
                                    _6012 = 1.0f;
                                    _6013 = _5988;
                                    _6014 = _5908;
                                    _6015 = _6006;
                                    _6016 = _5994;
                                    _6017 = _6009;
                                    _6037 = _6012;
                                    _6038 = _6013;
                                    _6039 = _6014;
                                    _6040 = _6015;
                                    _6041 = _6016;
                                    _6042 = _6017;
                                    _6043 = max(_6011, ((_5771 * 2.0f) + -1.0f));
                                  } else {
                                    _6022 = _5988;
                                    _6023 = _6006;
                                    _6024 = _5994;
                                    _6025 = _6009;
                                    _6026 = _6023 * 2.0f;
                                    _6027 = _6024 * 2.0f;
                                    _6028 = _6025 * 2.0f;
                                    _6037 = 1.0f;
                                    _6038 = _6022;
                                    _6039 = _5908;
                                    _6040 = _6023;
                                    _6041 = _6024;
                                    _6042 = _6025;
                                    _6043 = (sqrt(((_6027 * _6027) + (_6026 * _6026)) + (_6028 * _6028)) + -1.0f);
                                  }
                                } else {
                                  if (_5911) {
                                    _5915 = saturate(_5765 + 0.5f);  // [sem: expr_sat]
                                    _5921 = max(_5857, 0.0001f);
                                    _5924 = ((max(_5858, 0.0001f) - _5921) * exp2(log2(_5915) * max(_5859, 0.0001f))) + _5921;
                                    _5926 = atan(_5769 / _5761);
                                    _5929 = (_5761 < 0.0f);
                                    _5930 = (_5761 == 0.0f);
                                    _5931 = (_5769 >= 0.0f);
                                    _5932 = (_5769 < 0.0f);
                                    _5942 = max(((float)((uint)((uint)(_5836)))), 1.0f);
                                    _5943 = _5915 * _5840;
                                    _5954 = _5924 * _5833;
                                    _5956 = max((_5924 - _5954), 0.0f);
                                    _5957 = _5904 - _5956;
                                    _5958 = _5956 * (acos(min(max(cos(((((_5943 * -6.2831855f) - _5909) + select((_5930 && _5931), 1.5707964f, select((_5930 && _5932), -1.5707964f, select((_5929 && _5932), (_5926 + -3.1415927f), select((_5929 && _5931), (_5926 + 3.1415927f), _5926))))) * _5942) + _5843), -1.0f), 1.0f)) / _5942);
                                    _5963 = _5904 - _5924;
                                    _5972 = saturate(1.0f - (_5904 / _5924));  // [sem: expr_sat]
                                    _5975 = ((_5972 + _5943) * _5838) - _5909;
                                    _5976 = sin(_5975);
                                    _5977 = cos(_5975);
                                    _6011 = ((saturate(_5841) * (((-0.0f - _5963) - _5954) + sqrt((_5957 * _5957) + (_5958 * _5958)))) + _5963);
                                    _6012 = _5924;
                                    _6013 = 0.0f;
                                    _6014 = _5972;
                                    _6015 = ((_5977 * _5761) - (_5976 * _5769));
                                    _6016 = _5765;
                                    _6017 = ((_5977 * _5769) + (_5976 * _5761));
                                    _6037 = _6012;
                                    _6038 = _6013;
                                    _6039 = _6014;
                                    _6040 = _6015;
                                    _6041 = _6016;
                                    _6042 = _6017;
                                    _6043 = max(_6011, ((_5771 * 2.0f) + -1.0f));
                                  } else {
                                    _6022 = 0.0f;
                                    _6023 = _5761;
                                    _6024 = _5765;
                                    _6025 = _5769;
                                    _6026 = _6023 * 2.0f;
                                    _6027 = _6024 * 2.0f;
                                    _6028 = _6025 * 2.0f;
                                    _6037 = 1.0f;
                                    _6038 = _6022;
                                    _6039 = _5908;
                                    _6040 = _6023;
                                    _6041 = _6024;
                                    _6042 = _6025;
                                    _6043 = (sqrt(((_6027 * _6027) + (_6026 * _6026)) + (_6028 * _6028)) + -1.0f);
                                  }
                                }
                                if (_5826 > 0.0f) {
                                  _6046 = _time.x * _5849;
                                  _6050 = max(_5825, 0.0001f);
                                  _6068 = (_6043 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_6046 * _5853) + _5827) + (_6050 * _6040)), (((_6046 * _5854) + _5828) + (_6050 * _6041)), (((_6046 * _5855) + _5832) + (_6050 * _6042))), 0.0f)).x) + -0.5f) * _5826));
                                } else {
                                  _6068 = _6043;
                                }
                                if (_5910 && (_5841 > 0.0f)) {
                                  _6073 = atan(_5769 / _5761);
                                  _6076 = (_5761 < 0.0f);
                                  _6077 = (_5761 == 0.0f);
                                  _6078 = (_5769 >= 0.0f);
                                  _6079 = (_5769 < 0.0f);
                                  _6101 = (_6068 - (((_5841 * 0.5f) * _6039) * cos(((((_5904 * _5840) - _5909) + select((_6077 && _6078), 1.5707964f, select((_6077 && _6079), -1.5707964f, select((_6076 && _6079), (_6073 + -3.1415927f), select((_6076 && _6078), (_6073 + 3.1415927f), _6073))))) * max(((float)((uint)((uint)(_5836)))), 1.0f)) + _5843)));
                                } else {
                                  _6101 = _6068;
                                }
                                if (_5911 && (_5860 > 0.0f)) {
                                  _6109 = max(_6101, ((_6037 * _5860) - _5904));
                                } else {
                                  _6109 = _6101;
                                }
                                _6111 = max(_5823, 0.0001f);
                                _6117 = saturate((((_5822 - (_6038 * _5848)) + _6109) + _6111) / (_6111 * 2.0f));  // [sem: expr_sat]
                                _6122 = 1.0f - ((_6117 * _6117) * (3.0f - (_6117 * 2.0f)));
                                if (!((_6122 >= 1.0f) || ((_5831 <= 0.0f) || (_6122 <= 0.0f)))) {
                                  _6129 = _time.x * _5850;
                                  _6133 = max(_5830, 0.0001f);
                                  // [sem: expr_sat]
                                  _6157 = saturate(_6122 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_6129 * _5853) + _5827) + (_6133 * _6040)), (((_6129 * _5854) + _5828) + (_6133 * _6041)), (((_6129 * _5855) + _5832) + (_6133 * _6042))), 0.0f)).x) * _5831) * saturate(1.0f - abs((_6122 * 2.0f) + -1.0f))));
                                } else {
                                  _6157 = _6122;  // [sem: expr_sat]
                                }
                                _6162 = (((_5792 * _5821) * _6157) + _5733);
                              } else {
                                _6162 = _5733;
                              }
                            } else {
                              _6162 = _5733;
                            }
                          }
                        } else {
                          _6162 = _5733;
                        }
                      } else {
                        _6162 = _5733;
                      }
                    } else {
                      _6162 = _5733;
                    }
                  } else {
                    _6162 = _5733;
                  }
                  _6163 = (int)(_5734) + (int)(1);
                  if ((uint)_6163 < (uint)16) {
                    _5733 = _6162;
                    _5734 = _6163;
                    continue;
                  } else {
                    _6166 = _6162;
                  }
                } else {
                  _6166 = _5733;
                }
                _6169 = saturate(_6166);  // [sem: _6166_sat]
                break;
              }
            } else {
              _6169 = 0.0f;  // [sem: _6166_sat]
            }
            _6173 = _5394 - _viewPos.y;
            _6176 = sqrt(_5580 + (_6173 * _6173));
            _6182 = max(1e-06f, (_heightFogScale * 0.0025f));
            _6183 = _6182 * _cloudScroll.x;
            _6184 = _6182 * _cloudScroll.y;
            _6185 = _6182 * _5393;
            _6186 = _6182 * _5394;
            _6187 = _6182 * _5395;
            // [sem: _3__36__0__0__g_texCloudDetail_sampleLod]
            _6208 = __3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_6185 * 6.393882f) - (_6183 * 1.871f)), (_6186 * 6.393882f), ((_6187 * 6.393882f) - (_6184 * 1.871f))), 0.0f);
            _6216 = saturate(1.0f - _heightFogNoiseRange_reserved.x);  // [sem: expr_sat]
            _6233 = (((saturate(_6176 * 0.0078125f) * 2.0f) * exp2((_heightFogFalloff * -0.14426951f) * max(0.001f, (_5561 - _heightFogBaseline)))) * ((((1.0f - _6216) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_6185 * 0.5127f) - _6183), (_6186 * 0.5127f), ((_6187 * 0.5127f) - _6184)), 0.0f)).x))) * (((0.5f - _6208.x) * saturate((_6176 + -300.0f) * 0.0025f)) + _6208.x)) + _6216)) * _heightFogDensity;
            _6234 = _5394 - _cloudAltitude;
            _6236 = (_6234 + _5587) / _cloudThickness;
            if (!(_sunDirection.y > 0.0f)) {
              if (!(_sunDirection.y > _moonDirection.y)) {
                _6246 = _moonDirection.x;
                _6247 = _moonDirection.y;
                _6248 = _moonDirection.z;
              } else {
                _6246 = _sunDirection.x;
                _6247 = _sunDirection.y;
                _6248 = _sunDirection.z;
              }
            } else {
              _6246 = _sunDirection.x;
              _6247 = _sunDirection.y;
              _6248 = _sunDirection.z;
            }
            _6249 = (_6247 > 0.0f);
            _6258 = ((0.5f - (((float)((int)((int)((int)(uint)(_6249)) - (int)((int)(uint)((int)(_6247 < 0.0f)))))) * 0.5f)) * _cloudThickness) + _5588;
            if (_5394 < _5588) {
              _6261 = dot(float3(0.0f, 1.0f, 0.0f), float3(_6246, _6247, _6248));
              _6267 = select((abs(_6261) < 1e-08f), 1e+08f, ((_6258 - dot(float3(0.0f, 1.0f, 0.0f), float3(_5393, _5394, _5395))) / _6261));
              _6273 = ((_6267 * _6246) + _5393);
              _6274 = _6258;
              _6275 = ((_6267 * _6248) + _5395);
            } else {
              _6273 = _5393;
              _6274 = _5394;
              _6275 = _5395;
            }
            _6290 = _cloudScatteringCoefficient / _distanceScale;
            _6295 = abs(_6247);
            _6297 = saturate(_6295 * 4.0f);  // [sem: expr_sat]
            _6299 = (_6297 * _6297) * exp2(((_distanceScale * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3((((_6273 - _viewPos.x) * 5e-05f) + 0.5f), ((_6274 - _cloudAltitude) / _cloudThickness), (((_6275 - _viewPos.z) * 5e-05f) + 0.5f)), 0.0f)).x)) * _6290);
            _6305 = ((1.0f - _6299) * saturate((_6234 - _cloudThickness) * 0.1f)) + _6299;
            _6308 = -0.0f - _6290;
            _6309 = (log2(_6305) * 0.6931472f) / _6308;
            _6313 = (log2(max(_6305, 0.5f)) * 0.6931472f) / _6308;
            bool __branch_chain_6272;
            if ((_6236 >= 0.0f) && (_6236 <= 1.0f)) {
              _6320 = 16;
              __branch_chain_6272 = true;
            } else {
              if (_6169 > 0.001f) {
                _6320 = 8;
                __branch_chain_6272 = true;
              } else {
                _8566 = _6309;
                _8567 = _6313;
                __branch_chain_6272 = false;
              }
            }
            if (__branch_chain_6272) {
              if (saturate(_6169 + (_5719 * _5707)) > 0.001f) {
                if ((!(_6169 > 0.001f)) || ((_6320 & _cloudDensityVolumeInfo.y) == 0)) {
                  _6418 = (_5394 - _5588) / _cloudThickness;
                  if (((_6418 >= 0.0f) && (_6418 <= 1.0f)) && (_6295 > 0.001f)) {
                    _6433 = min(300.0f, (((_5588 - _5394) + select(_6249, _cloudThickness, 0.0f)) / _6247));
                  } else {
                    _6433 = 300.0f;
                  }
                  if (!((uint)((int)((uint)((uint)(_cloudDensityVolumeInfo.x)) + (uint)(-1))) > (uint)15)) {
                    if ((_cloudDensityVolumeInfo.y & 1) == 0) {
                      _6638 = 0.0f;
                      _6639 = 3.4028235e+38f;
                      _6640 = ((int)((uint)((uint)(1) << (_cloudDensityVolumeInfo.x & 31)) + (uint)(-1)));
                    } else {
                      _6445 = 0;
                      _6446 = 3.4028235e+38f;
                      _6447 = 0.0f;
                      _6448 = 0;
                      while(true) {
                        if ((uint)_6445 < (uint)_cloudDensityVolumeInfo.x) {
                          _6453 = __3__37__0__0__g_cloudDensityVolumes[_6445]._relativeWorldToLocal[0].x;
                          _6454 = __3__37__0__0__g_cloudDensityVolumes[_6445]._relativeWorldToLocal[1].x;
                          _6455 = __3__37__0__0__g_cloudDensityVolumes[_6445]._relativeWorldToLocal[2].x;
                          _6457 = __3__37__0__0__g_cloudDensityVolumes[_6445]._relativeWorldToLocal[0].y;
                          _6458 = __3__37__0__0__g_cloudDensityVolumes[_6445]._relativeWorldToLocal[1].y;
                          _6459 = __3__37__0__0__g_cloudDensityVolumes[_6445]._relativeWorldToLocal[2].y;
                          _6461 = __3__37__0__0__g_cloudDensityVolumes[_6445]._relativeWorldToLocal[0].z;
                          _6462 = __3__37__0__0__g_cloudDensityVolumes[_6445]._relativeWorldToLocal[1].z;
                          _6463 = __3__37__0__0__g_cloudDensityVolumes[_6445]._relativeWorldToLocal[2].z;
                          _6465 = __3__37__0__0__g_cloudDensityVolumes[_6445]._relativeWorldToLocal[0].w;
                          _6466 = __3__37__0__0__g_cloudDensityVolumes[_6445]._relativeWorldToLocal[1].w;
                          _6467 = __3__37__0__0__g_cloudDensityVolumes[_6445]._relativeWorldToLocal[2].w;
                          _6471 = mad(_6461, _5395, mad(_6457, _5394, (_6453 * _5393))) + _6465;
                          _6475 = mad(_6462, _5395, mad(_6458, _5394, (_6454 * _5393))) + _6466;
                          _6479 = mad(_6463, _5395, mad(_6459, _5394, (_6455 * _5393))) + _6467;
                          _6482 = mad(_6461, _6248, mad(_6457, _6247, (_6453 * _6246)));
                          _6485 = mad(_6462, _6248, mad(_6458, _6247, (_6454 * _6246)));
                          _6488 = mad(_6463, _6248, mad(_6459, _6247, (_6455 * _6246)));
                          _6489 = abs(_6482);
                          if (!(_6489 < 1e-06f) || !(abs(_6471) > 0.5f)) {
                            _6495 = abs(_6485);
                            if (!(_6495 < 1e-06f) || !(abs(_6475) > 0.5f)) {
                              _6501 = abs(_6488);
                              if (!(_6501 < 1e-06f) || !(abs(_6479) > 0.5f)) {
                                _6516 = max(_6489, 1e-06f) * select((_6482 < 0.0f), -1.0f, 1.0f);
                                _6517 = max(_6495, 1e-06f) * select((_6485 < 0.0f), -1.0f, 1.0f);
                                _6518 = max(_6501, 1e-06f) * select((_6488 < 0.0f), -1.0f, 1.0f);
                                _6522 = (-0.5f - _6471) / _6516;
                                _6523 = (-0.5f - _6475) / _6517;
                                _6524 = (-0.5f - _6479) / _6518;
                                _6528 = (0.5f - _6471) / _6516;
                                _6529 = (0.5f - _6475) / _6517;
                                _6530 = (0.5f - _6479) / _6518;
                                _6541 = max(max(max(min(_6522, _6528), min(_6523, _6529)), min(_6524, _6530)), 0.0f);
                                _6542 = min(min(min(max(_6522, _6528), max(_6523, _6529)), max(_6524, _6530)), 3.4028235e+38f);
                                if (!(_6542 < _6541)) {
                                  _6546 = __3__37__0__0__g_cloudDensityVolumes[_6445]._shapeParameter.z;
                                  _6547 = __3__37__0__0__g_cloudDensityVolumes[_6445]._shapeParameter.w;
                                  _6549 = __3__37__0__0__g_cloudDensityVolumes[_6445]._macroNoiseParameter.y;
                                  _6551 = __3__37__0__0__g_cloudDensityVolumes[_6445]._modeParameter.x;
                                  _6554 = __3__37__0__0__g_cloudDensityVolumes[_6445]._tornadoParameter.x;
                                  _6555 = __3__37__0__0__g_cloudDensityVolumes[_6445]._tornadoParameter.y;
                                  _6560 = (max(_6549, 0.0f) * 0.5f) + (max(_6547, 0.0001f) - _6546);
                                  if (_6551 == 1) {
                                    _6565 = __3__37__0__0__g_cloudDensityVolumes[_6445]._animationParameter.x;
                                    _6566 = __3__37__0__0__g_cloudDensityVolumes[_6445]._spiralParameter.z;
                                    _6567 = __3__37__0__0__g_cloudDensityVolumes[_6445]._spiralParameter.y;
                                    _6569 = __3__37__0__0__g_cloudDensityVolumes[_6445]._vortexParameter.w;
                                    _6588 = (((_6560 + 1.001f) + max(_6565, 0.0f)) + (max(_6569, 0.0f) * 0.5f));
                                    _6589 = (1.0f / max(max(_6567, _6566), 0.0001f));
                                  } else {
                                    if (_6551 == 2) {
                                      _6588 = ((_6560 + 0.001f) + max(max(_6554, _6555), 0.0001f));
                                      _6589 = 0.0f;
                                    } else {
                                      _6588 = (_6560 + 1.001f);
                                      _6589 = 1.0f;
                                    }
                                  }
                                  _6590 = _6588 * 0.5f;
                                  if (!(_6590 <= 0.0f)) {
                                    _6593 = _6589 * _6475;
                                    _6594 = _6589 * _6485;
                                    _6595 = dot(float3(_6482, _6594, _6488), float3(_6482, _6594, _6488));
                                    _6598 = dot(float3(_6471, _6593, _6479), float3(_6471, _6593, _6479)) - (_6590 * _6590);
                                    if (_6595 < 1e-12f) {
                                      _6619 = (_6598 < 0.0f);
                                      _6620 = _6541;
                                      _6621 = _6542;
                                      if (_6619) {
                                        _6628 = min(_6446, _6620);
                                        _6629 = max(_6447, _6621);
                                        _6630 = ((int)(_6448) | (int)((int)((uint)(1) << _6445)));
                                      } else {
                                        _6628 = _6446;
                                        _6629 = _6447;
                                        _6630 = _6448;
                                      }
                                    } else {
                                      _6603 = dot(float3(_6471, _6593, _6479), float3(_6482, _6594, _6488));
                                      _6606 = (_6603 * _6603) - (_6598 * _6595);
                                      if (!(_6606 < 0.0f)) {
                                        _6609 = sqrt(_6606);
                                        _6613 = max(_6541, (((-0.0f - _6603) - _6609) / _6595));
                                        _6616 = min(_6542, ((_6609 - _6603) / _6595));
                                        _6619 = (_6616 >= _6613);
                                        _6620 = _6613;
                                        _6621 = _6616;
                                        if (_6619) {
                                          _6628 = min(_6446, _6620);
                                          _6629 = max(_6447, _6621);
                                          _6630 = ((int)(_6448) | (int)((int)((uint)(1) << _6445)));
                                        } else {
                                          _6628 = _6446;
                                          _6629 = _6447;
                                          _6630 = _6448;
                                        }
                                      } else {
                                        _6628 = _6446;
                                        _6629 = _6447;
                                        _6630 = _6448;
                                      }
                                    }
                                  } else {
                                    _6628 = _6446;
                                    _6629 = _6447;
                                    _6630 = _6448;
                                  }
                                } else {
                                  _6628 = _6446;
                                  _6629 = _6447;
                                  _6630 = _6448;
                                }
                              } else {
                                _6628 = _6446;
                                _6629 = _6447;
                                _6630 = _6448;
                              }
                            } else {
                              _6628 = _6446;
                              _6629 = _6447;
                              _6630 = _6448;
                            }
                          } else {
                            _6628 = _6446;
                            _6629 = _6447;
                            _6630 = _6448;
                          }
                          _6631 = (int)(_6445) + (int)(1);
                          if ((uint)_6631 < (uint)16) {
                            _6445 = _6631;
                            _6446 = _6628;
                            _6447 = _6629;
                            _6448 = _6630;
                            continue;
                          } else {
                            _6634 = _6628;
                            _6635 = _6629;
                            _6636 = _6630;
                          }
                        } else {
                          _6634 = _6446;
                          _6635 = _6447;
                          _6636 = _6448;
                        }
                        _6638 = _6634;
                        _6639 = _6635;
                        _6640 = _6636;
                        break;
                      }
                    }
                  } else {
                    _6638 = 3.4028235e+38f;
                    _6639 = 0.0f;
                    _6640 = 0;
                  }
                  _6641 = _6433 * 0.2f;
                  _6645 = _6433 * 0.1f;
                  _6653 = 0.0f;
                  _6654 = _6641;
                  _6655 = (_6641 * _6246);
                  _6656 = (_6641 * _6247);
                  _6657 = (_6641 * _6248);
                  _6658 = _6645;
                  _6659 = ((_6645 * _6246) + _5393);
                  _6660 = ((_6645 * _6247) + _5394);
                  _6661 = ((_6645 * _6248) + _5395);
                  _6662 = 0;
                  while(true) {
                    _6666 = select(((_6658 >= _6638) && (_6658 <= _6639)), _6640, 0);
                    _6667 = _6660 + _earthRadius;
                    _6671 = (_6661 * _6661) + (_6659 * _6659);
                    _6676 = -0.0f - _earthRadius;
                    _6677 = sqrt(_6671 + (_6667 * _6667)) - _earthRadius;
                    _6681 = _6659 - _viewPos.x;
                    _6682 = _6661 - _viewPos.z;
                    _6686 = sqrt((_6681 * _6681) + (_6682 * _6682));
                    _6692 = max(((_6686 * _6686) + -400000.0f), 0.0f) * 1e-06f;
                    _6697 = ((_6677 - _cloudAltitude) + _6692) / _cloudThickness;
                    _6698 = (_6666 == 0);
                    if (!(_6698) || ((_6698) && (!((_6697 < 0.0f) || (_6697 > 1.0f))))) {
                      _6714 = _cloudAltitude - _6692;
                      _6719 = _cloudDetailScale * 0.004f;
                      _6721 = _cloudBaseScale * 0.0004f;
                      _6722 = _earthRadius + _6660;
                      _6728 = ((_6676 - _6714) + sqrt(_6671 + (_6722 * _6722))) / _cloudThickness;
                      if (!((_6728 < 0.0f) || (_6728 > 1.0f))) {
                        _6772 = (((_cloudScrollMultiplier * 0.001f) * _cloudFlow) * _time.x) + _cloudSeed;
                        _6773 = _6660 - _6714;
                        _6789 = _6719 / _6721;
                        _6790 = _6789 * _6721;
                        _6792 = _6789 * _6772;
                        _6804 = saturate(max((_6686 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                        _6808 = (4.0f - (_6804 * 3.0f)) * (_cloudDetailScale * 0.001884f);
                        _6812 = _6790 * 4.355f;
                        _6831 = 1.0f - sqrt(saturate((1.0f - _6728) * 1.4285715f));
                        // [sem: expr_sat]
                        _6847 = saturate(saturate((((saturate((_cloudBaseDensity * 0.5f) + 0.175f) * 3.0f) + -1.5f) + (((float4)(__3__36__0__0__g_climateTex2.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((((_6659 / _climateTextureOnePixelMeter.x) + ((float)((int)((int)(_climateTextureSize.x) >> 1)))) / ((float)((int)(_climateTextureSize.x)))), (1.0f - (((_6661 / _climateTextureOnePixelMeter.y) + ((float)((int)((int)(_climateTextureSize.y) >> 1)))) / ((float)((int)(_climateTextureSize.y)))))), 0.0f))).x)) + ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_6721 * (_6659 - _cloudScroll.x)), ((_6721 * _6773) - _6772), (_6721 * (_6661 - _cloudScroll.y))), 0.0f)).x) + -0.5f) * ((_cloudBaseContrast * 10.0f) + 1.0f))) - max((_6831 * 0.5f), ((_6831 * _6831) * _6831))) * saturate(_6728 * 10.0f);
                        _6850 = ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_6808 * _6659) - (_6812 * _cloudScroll.x)), ((_6808 * _6773) - (_6792 * 4.355f)), ((_6808 * _6661) - (_6812 * _cloudScroll.y))), 0.0f)).x) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_6719 * _6659) - (_6790 * _cloudScroll.x)), ((_6719 * _6773) - _6792), ((_6719 * _6661) - (_6790 * _cloudScroll.y))), 0.0f)).x))) * ((saturate(_6728 * 4.0f) * 0.8f) + 0.2f)) * _cloudDetailRatio;
                        _6851 = _6850 * ((_6804 * 0.4f) + 0.1f);
                        _6863 = (saturate((_6847 - _6850) / (1.0f - _6850)) * _cloudAlpha);
                        _6864 = (saturate((_6847 - _6851) / (1.0f - _6851)) * _cloudAlpha);
                      } else {
                        _6863 = 0.0f;
                        _6864 = 0.0f;
                      }
                      _6868 = select(((uint)_cloudDensityVolumeInfo.x < (uint)17), _cloudDensityVolumeInfo.x, 0);
                      if (!(_6698 || (_6868 == 0))) {
                        _6874 = ((_cloudDensityVolumeInfo.y & 32) != 0);
                        _6876 = 0.0f;
                        _6877 = 0;
                        while(true) {
                          if ((uint)_6877 < (uint)_6868) {
                            if (!((((int)((uint)(1) << _6877)) & _6666) == 0)) {
                              _6886 = __3__37__0__0__g_cloudDensityVolumes[_6877]._relativeWorldToLocal[0].x;
                              _6887 = __3__37__0__0__g_cloudDensityVolumes[_6877]._relativeWorldToLocal[1].x;
                              _6888 = __3__37__0__0__g_cloudDensityVolumes[_6877]._relativeWorldToLocal[2].x;
                              _6890 = __3__37__0__0__g_cloudDensityVolumes[_6877]._relativeWorldToLocal[0].y;
                              _6891 = __3__37__0__0__g_cloudDensityVolumes[_6877]._relativeWorldToLocal[1].y;
                              _6892 = __3__37__0__0__g_cloudDensityVolumes[_6877]._relativeWorldToLocal[2].y;
                              _6894 = __3__37__0__0__g_cloudDensityVolumes[_6877]._relativeWorldToLocal[0].z;
                              _6895 = __3__37__0__0__g_cloudDensityVolumes[_6877]._relativeWorldToLocal[1].z;
                              _6896 = __3__37__0__0__g_cloudDensityVolumes[_6877]._relativeWorldToLocal[2].z;
                              _6898 = __3__37__0__0__g_cloudDensityVolumes[_6877]._relativeWorldToLocal[0].w;
                              _6899 = __3__37__0__0__g_cloudDensityVolumes[_6877]._relativeWorldToLocal[1].w;
                              _6900 = __3__37__0__0__g_cloudDensityVolumes[_6877]._relativeWorldToLocal[2].w;
                              _6904 = mad(_6894, _6661, mad(_6890, _6660, (_6886 * _6659))) + _6898;
                              _6908 = mad(_6895, _6661, mad(_6891, _6660, (_6887 * _6659))) + _6899;
                              _6912 = mad(_6896, _6661, mad(_6892, _6660, (_6888 * _6659))) + _6900;
                              _6914 = abs(_6908);
                              _6920 = max((abs(_6904) + -0.5f), max((_6914 + -0.5f), (abs(_6912) + -0.5f)));
                              if (!(_6920 >= 0.0f)) {
                                _6924 = __3__37__0__0__g_cloudDensityVolumes[_6877]._shapeParameter.y;
                                _6927 = max((saturate(_6924) * 0.5f), 0.0001f);
                                _6930 = saturate((_6927 + _6920) / _6927);  // [sem: expr_sat]
                                _6935 = 1.0f - ((_6930 * _6930) * (3.0f - (_6930 * 2.0f)));
                                if (!(_6935 <= 0.0f)) {
                                  if (!(_6874) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_6904 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_6908 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_6912 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_6877)) << 3))), 0))).x) > 0.5f)) {
                                    _6964 = __3__37__0__0__g_cloudDensityVolumes[_6877]._shapeParameter.x;
                                    _6965 = __3__37__0__0__g_cloudDensityVolumes[_6877]._shapeParameter.z;
                                    _6966 = __3__37__0__0__g_cloudDensityVolumes[_6877]._shapeParameter.w;
                                    _6968 = __3__37__0__0__g_cloudDensityVolumes[_6877]._macroNoiseParameter.x;
                                    _6969 = __3__37__0__0__g_cloudDensityVolumes[_6877]._macroNoiseParameter.y;
                                    _6970 = __3__37__0__0__g_cloudDensityVolumes[_6877]._macroNoiseParameter.z;
                                    _6971 = __3__37__0__0__g_cloudDensityVolumes[_6877]._macroNoiseParameter.w;
                                    _6973 = __3__37__0__0__g_cloudDensityVolumes[_6877]._detailNoiseParameter.x;
                                    _6974 = __3__37__0__0__g_cloudDensityVolumes[_6877]._detailNoiseParameter.y;
                                    _6975 = __3__37__0__0__g_cloudDensityVolumes[_6877]._detailNoiseParameter.z;
                                    _6976 = __3__37__0__0__g_cloudDensityVolumes[_6877]._detailNoiseParameter.w;
                                    _6978 = __3__37__0__0__g_cloudDensityVolumes[_6877]._modeParameter.x;
                                    _6979 = __3__37__0__0__g_cloudDensityVolumes[_6877]._modeParameter.y;
                                    _6981 = __3__37__0__0__g_cloudDensityVolumes[_6877]._vortexParameter.x;
                                    _6982 = __3__37__0__0__g_cloudDensityVolumes[_6877]._vortexParameter.y;
                                    _6983 = __3__37__0__0__g_cloudDensityVolumes[_6877]._vortexParameter.z;
                                    _6984 = __3__37__0__0__g_cloudDensityVolumes[_6877]._vortexParameter.w;
                                    _6986 = __3__37__0__0__g_cloudDensityVolumes[_6877]._spiralParameter.x;
                                    _6987 = __3__37__0__0__g_cloudDensityVolumes[_6877]._spiralParameter.y;
                                    _6988 = __3__37__0__0__g_cloudDensityVolumes[_6877]._spiralParameter.z;
                                    _6989 = __3__37__0__0__g_cloudDensityVolumes[_6877]._spiralParameter.w;
                                    _6991 = __3__37__0__0__g_cloudDensityVolumes[_6877]._animationParameter.x;
                                    _6992 = __3__37__0__0__g_cloudDensityVolumes[_6877]._animationParameter.y;
                                    _6993 = __3__37__0__0__g_cloudDensityVolumes[_6877]._animationParameter.z;
                                    _6994 = __3__37__0__0__g_cloudDensityVolumes[_6877]._animationParameter.w;
                                    _6996 = __3__37__0__0__g_cloudDensityVolumes[_6877]._flowParameter.x;
                                    _6997 = __3__37__0__0__g_cloudDensityVolumes[_6877]._flowParameter.y;
                                    _6998 = __3__37__0__0__g_cloudDensityVolumes[_6877]._flowParameter.z;
                                    _7000 = __3__37__0__0__g_cloudDensityVolumes[_6877]._tornadoParameter.x;
                                    _7001 = __3__37__0__0__g_cloudDensityVolumes[_6877]._tornadoParameter.y;
                                    _7002 = __3__37__0__0__g_cloudDensityVolumes[_6877]._tornadoParameter.z;
                                    _7003 = __3__37__0__0__g_cloudDensityVolumes[_6877]._tornadoParameter.w;
                                    if (_6874) {
                                      _7047 = sqrt((_6912 * _6912) + (_6904 * _6904)) * 2.0f;
                                      _7051 = saturate(1.0f - (_7047 / max(_6982, 0.0001f)));  // [sem: expr_sat]
                                      _7052 = _time.x * _6994;
                                      _7053 = (_6978 == 1);
                                      _7054 = (_6978 == 2);
                                      if (_7053) {
                                        _7131 = exp2(log2(_7051) * max(_6989, 0.0001f));
                                        _7133 = max(_6988, 0.0001f);
                                        _7137 = _6908 / (((max(_6987, 0.0001f) - _7133) * _7131) + _7133);
                                        _7144 = (((_7051 * _7051) * _6981) * ((_7047 * _6983) + _6908)) - (_7051 * _7052);
                                        _7145 = sin(_7144);
                                        _7146 = cos(_7144);
                                        _7149 = (_7146 * _6904) - (_7145 * _6912);
                                        _7152 = (_7146 * _6912) + (_7145 * _6904);
                                        if (_7054) {
                                          _7154 = 0.0f;
                                          _7155 = 1.0f;
                                          _7156 = _7131;
                                          _7157 = _7051;
                                          _7158 = _7149;
                                          _7159 = _7137;
                                          _7160 = _7152;
                                          _7180 = _7155;
                                          _7181 = _7156;
                                          _7182 = _7157;
                                          _7183 = _7158;
                                          _7184 = _7159;
                                          _7185 = _7160;
                                          _7186 = max(_7154, ((_6914 * 2.0f) + -1.0f));
                                        } else {
                                          _7165 = _7131;
                                          _7166 = _7149;
                                          _7167 = _7137;
                                          _7168 = _7152;
                                          _7169 = _7166 * 2.0f;
                                          _7170 = _7167 * 2.0f;
                                          _7171 = _7168 * 2.0f;
                                          _7180 = 1.0f;
                                          _7181 = _7165;
                                          _7182 = _7051;
                                          _7183 = _7166;
                                          _7184 = _7167;
                                          _7185 = _7168;
                                          _7186 = (sqrt(((_7170 * _7170) + (_7169 * _7169)) + (_7171 * _7171)) + -1.0f);
                                        }
                                      } else {
                                        if (_7054) {
                                          _7058 = saturate(_6908 + 0.5f);  // [sem: expr_sat]
                                          _7064 = max(_7000, 0.0001f);
                                          _7067 = ((max(_7001, 0.0001f) - _7064) * exp2(log2(_7058) * max(_7002, 0.0001f))) + _7064;
                                          _7069 = atan(_6912 / _6904);
                                          _7072 = (_6904 < 0.0f);
                                          _7073 = (_6904 == 0.0f);
                                          _7074 = (_6912 >= 0.0f);
                                          _7075 = (_6912 < 0.0f);
                                          _7085 = max(((float)((uint)((uint)(_6979)))), 1.0f);
                                          _7086 = _7058 * _6983;
                                          _7097 = _7067 * _6976;
                                          _7099 = max((_7067 - _7097), 0.0f);
                                          _7100 = _7047 - _7099;
                                          _7101 = _7099 * (acos(min(max(cos(((((_7086 * -6.2831855f) - _7052) + select((_7073 && _7074), 1.5707964f, select((_7073 && _7075), -1.5707964f, select((_7072 && _7075), (_7069 + -3.1415927f), select((_7072 && _7074), (_7069 + 3.1415927f), _7069))))) * _7085) + _6986), -1.0f), 1.0f)) / _7085);
                                          _7106 = _7047 - _7067;
                                          _7115 = saturate(1.0f - (_7047 / _7067));  // [sem: expr_sat]
                                          _7118 = ((_7115 + _7086) * _6981) - _7052;
                                          _7119 = sin(_7118);
                                          _7120 = cos(_7118);
                                          _7154 = ((saturate(_6984) * (((-0.0f - _7106) - _7097) + sqrt((_7100 * _7100) + (_7101 * _7101)))) + _7106);
                                          _7155 = _7067;
                                          _7156 = 0.0f;
                                          _7157 = _7115;
                                          _7158 = ((_7120 * _6904) - (_7119 * _6912));
                                          _7159 = _6908;
                                          _7160 = ((_7120 * _6912) + (_7119 * _6904));
                                          _7180 = _7155;
                                          _7181 = _7156;
                                          _7182 = _7157;
                                          _7183 = _7158;
                                          _7184 = _7159;
                                          _7185 = _7160;
                                          _7186 = max(_7154, ((_6914 * 2.0f) + -1.0f));
                                        } else {
                                          _7165 = 0.0f;
                                          _7166 = _6904;
                                          _7167 = _6908;
                                          _7168 = _6912;
                                          _7169 = _7166 * 2.0f;
                                          _7170 = _7167 * 2.0f;
                                          _7171 = _7168 * 2.0f;
                                          _7180 = 1.0f;
                                          _7181 = _7165;
                                          _7182 = _7051;
                                          _7183 = _7166;
                                          _7184 = _7167;
                                          _7185 = _7168;
                                          _7186 = (sqrt(((_7170 * _7170) + (_7169 * _7169)) + (_7171 * _7171)) + -1.0f);
                                        }
                                      }
                                      if (_6969 > 0.0f) {
                                        _7189 = _time.x * _6992;
                                        _7193 = max(_6968, 0.0001f);
                                        _7211 = (_7186 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7189 * _6996) + _6970) + (_7193 * _7183)), (((_7189 * _6997) + _6971) + (_7193 * _7184)), (((_7189 * _6998) + _6975) + (_7193 * _7185))), 0.0f)).x) + -0.5f) * _6969));
                                      } else {
                                        _7211 = _7186;
                                      }
                                      if (_7053 && (_6984 > 0.0f)) {
                                        _7216 = atan(_6912 / _6904);
                                        _7219 = (_6904 < 0.0f);
                                        _7220 = (_6904 == 0.0f);
                                        _7221 = (_6912 >= 0.0f);
                                        _7222 = (_6912 < 0.0f);
                                        _7244 = (_7211 - (((_6984 * 0.5f) * _7182) * cos(((((_7047 * _6983) - _7052) + select((_7220 && _7221), 1.5707964f, select((_7220 && _7222), -1.5707964f, select((_7219 && _7222), (_7216 + -3.1415927f), select((_7219 && _7221), (_7216 + 3.1415927f), _7216))))) * max(((float)((uint)((uint)(_6979)))), 1.0f)) + _6986)));
                                      } else {
                                        _7244 = _7211;
                                      }
                                      if (_7054 && (_7003 > 0.0f)) {
                                        _7252 = max(_7244, ((_7180 * _7003) - _7047));
                                      } else {
                                        _7252 = _7244;
                                      }
                                      _7254 = max(_6966, 0.0001f);
                                      _7260 = saturate((((_6965 - (_7181 * _6991)) + _7252) + _7254) / (_7254 * 2.0f));  // [sem: expr_sat]
                                      _7265 = 1.0f - ((_7260 * _7260) * (3.0f - (_7260 * 2.0f)));
                                      if (!((_7265 >= 1.0f) || ((((_cloudDensityVolumeInfo.y & 2) != 0) || (_6974 <= 0.0f)) || (_7265 <= 0.0f)))) {
                                        _7273 = _time.x * _6993;
                                        _7277 = max(_6973, 0.0001f);
                                        // [sem: expr_sat]
                                        _7301 = saturate(_7265 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7273 * _6996) + _6970) + (_7277 * _7183)), (((_7273 * _6997) + _6971) + (_7277 * _7184)), (((_7273 * _6998) + _6975) + (_7277 * _7185))), 0.0f)).x) * _6974) * saturate(1.0f - abs((_7265 * 2.0f) + -1.0f))));
                                      } else {
                                        _7301 = _7265;  // [sem: expr_sat]
                                      }
                                      _7306 = (((_6935 * _6964) * _7301) + _6876);
                                    } else {
                                      _7009 = (max(_6969, 0.0f) * 0.5f) + (max(_6966, 0.0001f) - _6965);
                                      if (_6978 == 1) {
                                        _7031 = (((_7009 + 1.001f) + max(_6991, 0.0f)) + (max(_6984, 0.0f) * 0.5f));
                                        _7032 = (1.0f / max(max(_6987, _6988), 0.0001f));
                                      } else {
                                        if (_6978 == 2) {
                                          _7031 = ((_7009 + 0.001f) + max(max(_7000, _7001), 0.0001f));
                                          _7032 = 0.0f;
                                        } else {
                                          _7031 = (_7009 + 1.001f);
                                          _7032 = 1.0f;
                                        }
                                      }
                                      _7033 = _7031 * 0.5f;
                                      _7034 = _7032 * _6908;
                                      if (_7033 > 0.0f) {
                                        if (dot(float3(_6904, _7034, _6912), float3(_6904, _7034, _6912)) < (_7033 * _7033)) {
                                          _7047 = sqrt((_6912 * _6912) + (_6904 * _6904)) * 2.0f;
                                          _7051 = saturate(1.0f - (_7047 / max(_6982, 0.0001f)));  // [sem: expr_sat]
                                          _7052 = _time.x * _6994;
                                          _7053 = (_6978 == 1);
                                          _7054 = (_6978 == 2);
                                          if (_7053) {
                                            _7131 = exp2(log2(_7051) * max(_6989, 0.0001f));
                                            _7133 = max(_6988, 0.0001f);
                                            _7137 = _6908 / (((max(_6987, 0.0001f) - _7133) * _7131) + _7133);
                                            _7144 = (((_7051 * _7051) * _6981) * ((_7047 * _6983) + _6908)) - (_7051 * _7052);
                                            _7145 = sin(_7144);
                                            _7146 = cos(_7144);
                                            _7149 = (_7146 * _6904) - (_7145 * _6912);
                                            _7152 = (_7146 * _6912) + (_7145 * _6904);
                                            if (_7054) {
                                              _7154 = 0.0f;
                                              _7155 = 1.0f;
                                              _7156 = _7131;
                                              _7157 = _7051;
                                              _7158 = _7149;
                                              _7159 = _7137;
                                              _7160 = _7152;
                                              _7180 = _7155;
                                              _7181 = _7156;
                                              _7182 = _7157;
                                              _7183 = _7158;
                                              _7184 = _7159;
                                              _7185 = _7160;
                                              _7186 = max(_7154, ((_6914 * 2.0f) + -1.0f));
                                            } else {
                                              _7165 = _7131;
                                              _7166 = _7149;
                                              _7167 = _7137;
                                              _7168 = _7152;
                                              _7169 = _7166 * 2.0f;
                                              _7170 = _7167 * 2.0f;
                                              _7171 = _7168 * 2.0f;
                                              _7180 = 1.0f;
                                              _7181 = _7165;
                                              _7182 = _7051;
                                              _7183 = _7166;
                                              _7184 = _7167;
                                              _7185 = _7168;
                                              _7186 = (sqrt(((_7170 * _7170) + (_7169 * _7169)) + (_7171 * _7171)) + -1.0f);
                                            }
                                          } else {
                                            if (_7054) {
                                              _7058 = saturate(_6908 + 0.5f);  // [sem: expr_sat]
                                              _7064 = max(_7000, 0.0001f);
                                              _7067 = ((max(_7001, 0.0001f) - _7064) * exp2(log2(_7058) * max(_7002, 0.0001f))) + _7064;
                                              _7069 = atan(_6912 / _6904);
                                              _7072 = (_6904 < 0.0f);
                                              _7073 = (_6904 == 0.0f);
                                              _7074 = (_6912 >= 0.0f);
                                              _7075 = (_6912 < 0.0f);
                                              _7085 = max(((float)((uint)((uint)(_6979)))), 1.0f);
                                              _7086 = _7058 * _6983;
                                              _7097 = _7067 * _6976;
                                              _7099 = max((_7067 - _7097), 0.0f);
                                              _7100 = _7047 - _7099;
                                              _7101 = _7099 * (acos(min(max(cos(((((_7086 * -6.2831855f) - _7052) + select((_7073 && _7074), 1.5707964f, select((_7073 && _7075), -1.5707964f, select((_7072 && _7075), (_7069 + -3.1415927f), select((_7072 && _7074), (_7069 + 3.1415927f), _7069))))) * _7085) + _6986), -1.0f), 1.0f)) / _7085);
                                              _7106 = _7047 - _7067;
                                              _7115 = saturate(1.0f - (_7047 / _7067));  // [sem: expr_sat]
                                              _7118 = ((_7115 + _7086) * _6981) - _7052;
                                              _7119 = sin(_7118);
                                              _7120 = cos(_7118);
                                              _7154 = ((saturate(_6984) * (((-0.0f - _7106) - _7097) + sqrt((_7100 * _7100) + (_7101 * _7101)))) + _7106);
                                              _7155 = _7067;
                                              _7156 = 0.0f;
                                              _7157 = _7115;
                                              _7158 = ((_7120 * _6904) - (_7119 * _6912));
                                              _7159 = _6908;
                                              _7160 = ((_7120 * _6912) + (_7119 * _6904));
                                              _7180 = _7155;
                                              _7181 = _7156;
                                              _7182 = _7157;
                                              _7183 = _7158;
                                              _7184 = _7159;
                                              _7185 = _7160;
                                              _7186 = max(_7154, ((_6914 * 2.0f) + -1.0f));
                                            } else {
                                              _7165 = 0.0f;
                                              _7166 = _6904;
                                              _7167 = _6908;
                                              _7168 = _6912;
                                              _7169 = _7166 * 2.0f;
                                              _7170 = _7167 * 2.0f;
                                              _7171 = _7168 * 2.0f;
                                              _7180 = 1.0f;
                                              _7181 = _7165;
                                              _7182 = _7051;
                                              _7183 = _7166;
                                              _7184 = _7167;
                                              _7185 = _7168;
                                              _7186 = (sqrt(((_7170 * _7170) + (_7169 * _7169)) + (_7171 * _7171)) + -1.0f);
                                            }
                                          }
                                          if (_6969 > 0.0f) {
                                            _7189 = _time.x * _6992;
                                            _7193 = max(_6968, 0.0001f);
                                            _7211 = (_7186 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7189 * _6996) + _6970) + (_7193 * _7183)), (((_7189 * _6997) + _6971) + (_7193 * _7184)), (((_7189 * _6998) + _6975) + (_7193 * _7185))), 0.0f)).x) + -0.5f) * _6969));
                                          } else {
                                            _7211 = _7186;
                                          }
                                          if (_7053 && (_6984 > 0.0f)) {
                                            _7216 = atan(_6912 / _6904);
                                            _7219 = (_6904 < 0.0f);
                                            _7220 = (_6904 == 0.0f);
                                            _7221 = (_6912 >= 0.0f);
                                            _7222 = (_6912 < 0.0f);
                                            _7244 = (_7211 - (((_6984 * 0.5f) * _7182) * cos(((((_7047 * _6983) - _7052) + select((_7220 && _7221), 1.5707964f, select((_7220 && _7222), -1.5707964f, select((_7219 && _7222), (_7216 + -3.1415927f), select((_7219 && _7221), (_7216 + 3.1415927f), _7216))))) * max(((float)((uint)((uint)(_6979)))), 1.0f)) + _6986)));
                                          } else {
                                            _7244 = _7211;
                                          }
                                          if (_7054 && (_7003 > 0.0f)) {
                                            _7252 = max(_7244, ((_7180 * _7003) - _7047));
                                          } else {
                                            _7252 = _7244;
                                          }
                                          _7254 = max(_6966, 0.0001f);
                                          // [sem: expr_sat]
                                          _7260 = saturate((((_6965 - (_7181 * _6991)) + _7252) + _7254) / (_7254 * 2.0f));
                                          _7265 = 1.0f - ((_7260 * _7260) * (3.0f - (_7260 * 2.0f)));
                                          if (!((_7265 >= 1.0f) || ((((_cloudDensityVolumeInfo.y & 2) != 0) || (_6974 <= 0.0f)) || (_7265 <= 0.0f)))) {
                                            _7273 = _time.x * _6993;
                                            _7277 = max(_6973, 0.0001f);
                                            // [sem: expr_sat]
                                            _7301 = saturate(_7265 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7273 * _6996) + _6970) + (_7277 * _7183)), (((_7273 * _6997) + _6971) + (_7277 * _7184)), (((_7273 * _6998) + _6975) + (_7277 * _7185))), 0.0f)).x) * _6974) * saturate(1.0f - abs((_7265 * 2.0f) + -1.0f))));
                                          } else {
                                            _7301 = _7265;  // [sem: expr_sat]
                                          }
                                          _7306 = (((_6935 * _6964) * _7301) + _6876);
                                        } else {
                                          _7306 = _6876;
                                        }
                                      } else {
                                        _7306 = _6876;
                                      }
                                    }
                                  } else {
                                    _7306 = _6876;
                                  }
                                } else {
                                  _7306 = _6876;
                                }
                              } else {
                                _7306 = _6876;
                              }
                            } else {
                              _7306 = _6876;
                            }
                            _7307 = (int)(_6877) + (int)(1);
                            if ((uint)_7307 < (uint)16) {
                              _6876 = _7306;
                              _6877 = _7307;
                              continue;
                            } else {
                              _7310 = _7306;
                            }
                          } else {
                            _7310 = _6876;
                          }
                          _7313 = saturate(_7310);  // [sem: _7310_sat]
                          break;
                        }
                      } else {
                        _7313 = 0.0f;  // [sem: _7310_sat]
                      }
                      _7315 = saturate(_7313 + _6864);  // [sem: expr_sat]
                      _7333 = ((((exp2((((_6653 * -0.0072134747f) * _6654) * _distanceScale) * (_cloudScatteringCoefficient / _distanceScale)) * (saturate(_7313 + _6863) - _7315)) + _7315) * _6654) + _6653);
                      _7334 = _6658 + _6654;
                      _7335 = _6659 + _6655;
                      _7336 = _6660 + _6656;
                      _7337 = _6661 + _6657;
                      _7338 = _6654 * 1.3f;
                      _7339 = _6655 * 1.3f;
                      _7340 = _6656 * 1.3f;
                      _7341 = _6657 * 1.3f;
                      _7342 = (int)(_6662) + (int)(1);
                      if ((uint)_7342 < (uint)6) {
                        _6653 = _7333;
                        _6654 = _7338;
                        _6655 = _7339;
                        _6656 = _7340;
                        _6657 = _7341;
                        _6658 = _7334;
                        _6659 = _7335;
                        _6660 = _7336;
                        _6661 = _7337;
                        _6662 = _7342;
                        continue;
                      } else {
                        _7345 = _7333;
                      }
                    } else {
                      bool __branch_chain_6703;
                      if (!((_6658 > _6639) && (_6677 > (_cloudThickness + _cloudAltitude)))) {
                        _7333 = _6653;
                        __branch_chain_6703 = true;
                      } else {
                        if (!(dot(float3(_6659, _6667, _6661), float3(_6246, _6247, _6248)) >= 0.0f)) {
                          _7333 = _6653;
                          __branch_chain_6703 = true;
                        } else {
                          _7345 = _6653;
                          __branch_chain_6703 = false;
                        }
                      }
                      if (__branch_chain_6703) {
                        _7334 = _6658 + _6654;
                        _7335 = _6659 + _6655;
                        _7336 = _6660 + _6656;
                        _7337 = _6661 + _6657;
                        _7338 = _6654 * 1.3f;
                        _7339 = _6655 * 1.3f;
                        _7340 = _6656 * 1.3f;
                        _7341 = _6657 * 1.3f;
                        _7342 = (int)(_6662) + (int)(1);
                        if ((uint)_7342 < (uint)6) {
                          _6653 = _7333;
                          _6654 = _7338;
                          _6655 = _7339;
                          _6656 = _7340;
                          _6657 = _7341;
                          _6658 = _7334;
                          _6659 = _7335;
                          _6660 = _7336;
                          _6661 = _7337;
                          _6662 = _7342;
                          continue;
                        } else {
                          _7345 = _7333;
                        }
                      }
                    }
                    // [sem: _3__36__0__0__g_climateTex2_sampleLod]
                    _7375 = __3__36__0__0__g_climateTex2.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_climateTextureSize.x) >> 1))) + (_5393 / _climateTextureOnePixelMeter.x)) / ((float)((int)(_climateTextureSize.x)))), (1.0f - ((((float)((int)((int)(_climateTextureSize.y) >> 1))) + (_5395 / _climateTextureOnePixelMeter.y)) / ((float)((int)(_climateTextureSize.y)))))), 0.0f);
                    _7379 = select(((_cloudDensityVolumeInfo.y & 4) != 0), 1, (((uint)((uint)(_cloudDensityVolumeInfo.y)) >> 1) & 1));
                    _7380 = _5393 + 50.0f;
                    _7381 = _5394 + 200.0f;
                    _7382 = _7380 - _viewPos.x;
                    _7383 = _5395 - _viewPos.z;
                    _7387 = sqrt((_7382 * _7382) + (_7383 * _7383));
                    _7392 = _cloudAltitude - (max(((_7387 * _7387) + -400000.0f), 0.0f) * 1e-06f);
                    _7395 = _cloudDetailScale * 0.004f;
                    _7398 = _cloudBaseScale * 0.0004f;
                    _7399 = _earthRadius + _7381;
                    _7401 = _7399 * _7399;
                    _7407 = ((_6676 - _7392) + sqrt(((_7380 * _7380) + _5481) + _7401)) / _cloudThickness;
                    if (!((_7407 < 0.0f) || (_7407 > 1.0f))) {
                      _7431 = (((_cloudScrollMultiplier * 0.001f) * _cloudFlow) * _time.x) + _cloudSeed;
                      _7432 = _7381 - _7392;
                      _7448 = _7395 / _7398;
                      _7449 = _7448 * _7398;
                      _7451 = _7448 * _7431;
                      _7463 = saturate(max((_7387 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                      _7467 = (4.0f - (_7463 * 3.0f)) * (_cloudDetailScale * 0.001884f);
                      _7471 = _7449 * 4.355f;
                      _7488 = 1.0f - sqrt(saturate((1.0f - _7407) * 1.4285715f));
                      _7510 = ((((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_7395 * _7380) - (_7449 * _cloudScroll.x)), ((_7432 * _7395) - _7451), ((_7395 * _5395) - (_7449 * _cloudScroll.y))), 0.0f)).x)) * _cloudDetailRatio) * ((_7463 * 0.4f) + 0.1f)) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_7467 * _7380) - (_7471 * _cloudScroll.x)), ((_7467 * _7432) - (_7451 * 4.355f)), ((_7467 * _5395) - (_7471 * _cloudScroll.y))), 0.0f)).x)) * ((saturate(_7407 * 4.0f) * 0.8f) + 0.2f);
                      _7517 = (saturate(((saturate(saturate(((_7375.x + -1.5f) + (saturate((_cloudBaseDensity * 0.5f) + 0.175f) * 3.0f)) + ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_7398 * (_7380 - _cloudScroll.x)), ((_7398 * _7432) - _7431), (_7398 * (_5395 - _cloudScroll.y))), 0.0f)).x) + -0.5f) * ((_cloudBaseContrast * 10.0f) + 1.0f))) - max((_7488 * 0.5f), ((_7488 * _7488) * _7488))) * saturate(_7407 * 10.0f)) - _7510) / (1.0f - _7510)) * _cloudAlpha);
                    } else {
                      _7517 = 0.0f;
                    }
                    _7519 = (_cloudFadeRange > 1e-05f);
                    if (_7519) {
                      _7529 = saturate(((_7387 * (1.0f - _cloudNear)) / max(1e-05f, _cloudFadeRange)) + _cloudNear);  // [sem: expr_sat]
                    } else {
                      _7529 = 1.0f;  // [sem: expr_sat]
                    }
                    _7533 = ((uint)((int)((uint)((uint)(_cloudDensityVolumeInfo.x)) + (uint)(-1))) > (uint)15);
                    if (!_7533) {
                      _7536 = ((_cloudDensityVolumeInfo.y & 32) != 0);
                      _7538 = 0.0f;
                      _7539 = 0;
                      while(true) {
                        if ((uint)_7539 < (uint)_cloudDensityVolumeInfo.x) {
                          if (!((uint)(_7539 & 16) > (uint)15)) {
                            _7547 = __3__37__0__0__g_cloudDensityVolumes[_7539]._relativeWorldToLocal[0].x;
                            _7548 = __3__37__0__0__g_cloudDensityVolumes[_7539]._relativeWorldToLocal[1].x;
                            _7549 = __3__37__0__0__g_cloudDensityVolumes[_7539]._relativeWorldToLocal[2].x;
                            _7551 = __3__37__0__0__g_cloudDensityVolumes[_7539]._relativeWorldToLocal[0].y;
                            _7552 = __3__37__0__0__g_cloudDensityVolumes[_7539]._relativeWorldToLocal[1].y;
                            _7553 = __3__37__0__0__g_cloudDensityVolumes[_7539]._relativeWorldToLocal[2].y;
                            _7555 = __3__37__0__0__g_cloudDensityVolumes[_7539]._relativeWorldToLocal[0].z;
                            _7556 = __3__37__0__0__g_cloudDensityVolumes[_7539]._relativeWorldToLocal[1].z;
                            _7557 = __3__37__0__0__g_cloudDensityVolumes[_7539]._relativeWorldToLocal[2].z;
                            _7559 = __3__37__0__0__g_cloudDensityVolumes[_7539]._relativeWorldToLocal[0].w;
                            _7560 = __3__37__0__0__g_cloudDensityVolumes[_7539]._relativeWorldToLocal[1].w;
                            _7561 = __3__37__0__0__g_cloudDensityVolumes[_7539]._relativeWorldToLocal[2].w;
                            _7565 = mad(_7555, _5395, mad(_7551, _7381, (_7547 * _7380))) + _7559;
                            _7569 = mad(_7556, _5395, mad(_7552, _7381, (_7548 * _7380))) + _7560;
                            _7573 = mad(_7557, _5395, mad(_7553, _7381, (_7549 * _7380))) + _7561;
                            _7575 = abs(_7569);
                            _7581 = max((abs(_7565) + -0.5f), max((_7575 + -0.5f), (abs(_7573) + -0.5f)));
                            if (!(_7581 >= 0.0f)) {
                              _7585 = __3__37__0__0__g_cloudDensityVolumes[_7539]._shapeParameter.y;
                              _7588 = max((saturate(_7585) * 0.5f), 0.0001f);
                              _7591 = saturate((_7588 + _7581) / _7588);  // [sem: expr_sat]
                              _7596 = 1.0f - ((_7591 * _7591) * (3.0f - (_7591 * 2.0f)));
                              if (!(_7596 <= 0.0f)) {
                                if (!(_7536) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_7565 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_7569 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_7573 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_7539)) << 3))), 0))).x) > 0.5f)) {
                                  _7625 = __3__37__0__0__g_cloudDensityVolumes[_7539]._shapeParameter.x;
                                  _7626 = __3__37__0__0__g_cloudDensityVolumes[_7539]._shapeParameter.z;
                                  _7627 = __3__37__0__0__g_cloudDensityVolumes[_7539]._shapeParameter.w;
                                  _7629 = __3__37__0__0__g_cloudDensityVolumes[_7539]._macroNoiseParameter.x;
                                  _7630 = __3__37__0__0__g_cloudDensityVolumes[_7539]._macroNoiseParameter.y;
                                  _7631 = __3__37__0__0__g_cloudDensityVolumes[_7539]._macroNoiseParameter.z;
                                  _7632 = __3__37__0__0__g_cloudDensityVolumes[_7539]._macroNoiseParameter.w;
                                  _7634 = __3__37__0__0__g_cloudDensityVolumes[_7539]._detailNoiseParameter.x;
                                  _7635 = __3__37__0__0__g_cloudDensityVolumes[_7539]._detailNoiseParameter.y;
                                  _7636 = __3__37__0__0__g_cloudDensityVolumes[_7539]._detailNoiseParameter.z;
                                  _7637 = __3__37__0__0__g_cloudDensityVolumes[_7539]._detailNoiseParameter.w;
                                  _7639 = __3__37__0__0__g_cloudDensityVolumes[_7539]._modeParameter.x;
                                  _7640 = __3__37__0__0__g_cloudDensityVolumes[_7539]._modeParameter.y;
                                  _7642 = __3__37__0__0__g_cloudDensityVolumes[_7539]._vortexParameter.x;
                                  _7643 = __3__37__0__0__g_cloudDensityVolumes[_7539]._vortexParameter.y;
                                  _7644 = __3__37__0__0__g_cloudDensityVolumes[_7539]._vortexParameter.z;
                                  _7645 = __3__37__0__0__g_cloudDensityVolumes[_7539]._vortexParameter.w;
                                  _7647 = __3__37__0__0__g_cloudDensityVolumes[_7539]._spiralParameter.x;
                                  _7648 = __3__37__0__0__g_cloudDensityVolumes[_7539]._spiralParameter.y;
                                  _7649 = __3__37__0__0__g_cloudDensityVolumes[_7539]._spiralParameter.z;
                                  _7650 = __3__37__0__0__g_cloudDensityVolumes[_7539]._spiralParameter.w;
                                  _7652 = __3__37__0__0__g_cloudDensityVolumes[_7539]._animationParameter.x;
                                  _7653 = __3__37__0__0__g_cloudDensityVolumes[_7539]._animationParameter.y;
                                  _7654 = __3__37__0__0__g_cloudDensityVolumes[_7539]._animationParameter.z;
                                  _7655 = __3__37__0__0__g_cloudDensityVolumes[_7539]._animationParameter.w;
                                  _7657 = __3__37__0__0__g_cloudDensityVolumes[_7539]._flowParameter.x;
                                  _7658 = __3__37__0__0__g_cloudDensityVolumes[_7539]._flowParameter.y;
                                  _7659 = __3__37__0__0__g_cloudDensityVolumes[_7539]._flowParameter.z;
                                  _7661 = __3__37__0__0__g_cloudDensityVolumes[_7539]._tornadoParameter.x;
                                  _7662 = __3__37__0__0__g_cloudDensityVolumes[_7539]._tornadoParameter.y;
                                  _7663 = __3__37__0__0__g_cloudDensityVolumes[_7539]._tornadoParameter.z;
                                  _7664 = __3__37__0__0__g_cloudDensityVolumes[_7539]._tornadoParameter.w;
                                  if (_7536) {
                                    _7708 = sqrt((_7573 * _7573) + (_7565 * _7565)) * 2.0f;
                                    _7712 = saturate(1.0f - (_7708 / max(_7643, 0.0001f)));  // [sem: expr_sat]
                                    _7713 = _time.x * _7655;
                                    _7714 = (_7639 == 1);
                                    _7715 = (_7639 == 2);
                                    if (_7714) {
                                      _7792 = exp2(log2(_7712) * max(_7650, 0.0001f));
                                      _7794 = max(_7649, 0.0001f);
                                      _7798 = _7569 / (((max(_7648, 0.0001f) - _7794) * _7792) + _7794);
                                      _7805 = (((_7712 * _7712) * _7642) * ((_7708 * _7644) + _7569)) - (_7712 * _7713);
                                      _7806 = sin(_7805);
                                      _7807 = cos(_7805);
                                      _7810 = (_7807 * _7565) - (_7806 * _7573);
                                      _7813 = (_7807 * _7573) + (_7806 * _7565);
                                      if (_7715) {
                                        _7815 = 0.0f;
                                        _7816 = 1.0f;
                                        _7817 = _7792;
                                        _7818 = _7712;
                                        _7819 = _7810;
                                        _7820 = _7798;
                                        _7821 = _7813;
                                        _7841 = _7816;
                                        _7842 = _7817;
                                        _7843 = _7818;
                                        _7844 = _7819;
                                        _7845 = _7820;
                                        _7846 = _7821;
                                        _7847 = max(_7815, ((_7575 * 2.0f) + -1.0f));
                                      } else {
                                        _7826 = _7792;
                                        _7827 = _7810;
                                        _7828 = _7798;
                                        _7829 = _7813;
                                        _7830 = _7827 * 2.0f;
                                        _7831 = _7828 * 2.0f;
                                        _7832 = _7829 * 2.0f;
                                        _7841 = 1.0f;
                                        _7842 = _7826;
                                        _7843 = _7712;
                                        _7844 = _7827;
                                        _7845 = _7828;
                                        _7846 = _7829;
                                        _7847 = (sqrt(((_7831 * _7831) + (_7830 * _7830)) + (_7832 * _7832)) + -1.0f);
                                      }
                                    } else {
                                      if (_7715) {
                                        _7719 = saturate(_7569 + 0.5f);  // [sem: expr_sat]
                                        _7725 = max(_7661, 0.0001f);
                                        _7728 = ((max(_7662, 0.0001f) - _7725) * exp2(log2(_7719) * max(_7663, 0.0001f))) + _7725;
                                        _7730 = atan(_7573 / _7565);
                                        _7733 = (_7565 < 0.0f);
                                        _7734 = (_7565 == 0.0f);
                                        _7735 = (_7573 >= 0.0f);
                                        _7736 = (_7573 < 0.0f);
                                        _7746 = max(((float)((uint)((uint)(_7640)))), 1.0f);
                                        _7747 = _7719 * _7644;
                                        _7758 = _7728 * _7637;
                                        _7760 = max((_7728 - _7758), 0.0f);
                                        _7761 = _7708 - _7760;
                                        _7762 = _7760 * (acos(min(max(cos(((((_7747 * -6.2831855f) - _7713) + select((_7734 && _7735), 1.5707964f, select((_7734 && _7736), -1.5707964f, select((_7733 && _7736), (_7730 + -3.1415927f), select((_7733 && _7735), (_7730 + 3.1415927f), _7730))))) * _7746) + _7647), -1.0f), 1.0f)) / _7746);
                                        _7767 = _7708 - _7728;
                                        _7776 = saturate(1.0f - (_7708 / _7728));  // [sem: expr_sat]
                                        _7779 = ((_7776 + _7747) * _7642) - _7713;
                                        _7780 = sin(_7779);
                                        _7781 = cos(_7779);
                                        _7815 = ((saturate(_7645) * (((-0.0f - _7767) - _7758) + sqrt((_7761 * _7761) + (_7762 * _7762)))) + _7767);
                                        _7816 = _7728;
                                        _7817 = 0.0f;
                                        _7818 = _7776;
                                        _7819 = ((_7781 * _7565) - (_7780 * _7573));
                                        _7820 = _7569;
                                        _7821 = ((_7781 * _7573) + (_7780 * _7565));
                                        _7841 = _7816;
                                        _7842 = _7817;
                                        _7843 = _7818;
                                        _7844 = _7819;
                                        _7845 = _7820;
                                        _7846 = _7821;
                                        _7847 = max(_7815, ((_7575 * 2.0f) + -1.0f));
                                      } else {
                                        _7826 = 0.0f;
                                        _7827 = _7565;
                                        _7828 = _7569;
                                        _7829 = _7573;
                                        _7830 = _7827 * 2.0f;
                                        _7831 = _7828 * 2.0f;
                                        _7832 = _7829 * 2.0f;
                                        _7841 = 1.0f;
                                        _7842 = _7826;
                                        _7843 = _7712;
                                        _7844 = _7827;
                                        _7845 = _7828;
                                        _7846 = _7829;
                                        _7847 = (sqrt(((_7831 * _7831) + (_7830 * _7830)) + (_7832 * _7832)) + -1.0f);
                                      }
                                    }
                                    if (_7630 > 0.0f) {
                                      _7850 = _time.x * _7653;
                                      _7854 = max(_7629, 0.0001f);
                                      _7872 = (_7847 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7850 * _7657) + _7631) + (_7854 * _7844)), (((_7850 * _7658) + _7632) + (_7854 * _7845)), (((_7850 * _7659) + _7636) + (_7854 * _7846))), 0.0f)).x) + -0.5f) * _7630));
                                    } else {
                                      _7872 = _7847;
                                    }
                                    if (_7714 && (_7645 > 0.0f)) {
                                      _7877 = atan(_7573 / _7565);
                                      _7880 = (_7565 < 0.0f);
                                      _7881 = (_7565 == 0.0f);
                                      _7882 = (_7573 >= 0.0f);
                                      _7883 = (_7573 < 0.0f);
                                      _7905 = (_7872 - (((_7645 * 0.5f) * _7843) * cos(((((_7708 * _7644) - _7713) + select((_7881 && _7882), 1.5707964f, select((_7881 && _7883), -1.5707964f, select((_7880 && _7883), (_7877 + -3.1415927f), select((_7880 && _7882), (_7877 + 3.1415927f), _7877))))) * max(((float)((uint)((uint)(_7640)))), 1.0f)) + _7647)));
                                    } else {
                                      _7905 = _7872;
                                    }
                                    if (_7715 && (_7664 > 0.0f)) {
                                      _7913 = max(_7905, ((_7841 * _7664) - _7708));
                                    } else {
                                      _7913 = _7905;
                                    }
                                    _7915 = max(_7627, 0.0001f);
                                    _7921 = saturate((((_7626 - (_7842 * _7652)) + _7913) + _7915) / (_7915 * 2.0f));  // [sem: expr_sat]
                                    _7926 = 1.0f - ((_7921 * _7921) * (3.0f - (_7921 * 2.0f)));
                                    if (!((_7926 >= 1.0f) || (((_7379 == 1) || (_7635 <= 0.0f)) || (_7926 <= 0.0f)))) {
                                      _7935 = _time.x * _7654;
                                      _7939 = max(_7634, 0.0001f);
                                      // [sem: expr_sat]
                                      _7963 = saturate(_7926 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7935 * _7657) + _7631) + (_7939 * _7844)), (((_7935 * _7658) + _7632) + (_7939 * _7845)), (((_7935 * _7659) + _7636) + (_7939 * _7846))), 0.0f)).x) * _7635) * saturate(1.0f - abs((_7926 * 2.0f) + -1.0f))));
                                    } else {
                                      _7963 = _7926;  // [sem: expr_sat]
                                    }
                                    _7968 = (((_7596 * _7625) * _7963) + _7538);
                                  } else {
                                    _7670 = (max(_7630, 0.0f) * 0.5f) + (max(_7627, 0.0001f) - _7626);
                                    if (_7639 == 1) {
                                      _7692 = (((_7670 + 1.001f) + max(_7652, 0.0f)) + (max(_7645, 0.0f) * 0.5f));
                                      _7693 = (1.0f / max(max(_7648, _7649), 0.0001f));
                                    } else {
                                      if (_7639 == 2) {
                                        _7692 = ((_7670 + 0.001f) + max(max(_7661, _7662), 0.0001f));
                                        _7693 = 0.0f;
                                      } else {
                                        _7692 = (_7670 + 1.001f);
                                        _7693 = 1.0f;
                                      }
                                    }
                                    _7694 = _7692 * 0.5f;
                                    _7695 = _7693 * _7569;
                                    if (_7694 > 0.0f) {
                                      if (dot(float3(_7565, _7695, _7573), float3(_7565, _7695, _7573)) < (_7694 * _7694)) {
                                        _7708 = sqrt((_7573 * _7573) + (_7565 * _7565)) * 2.0f;
                                        _7712 = saturate(1.0f - (_7708 / max(_7643, 0.0001f)));  // [sem: expr_sat]
                                        _7713 = _time.x * _7655;
                                        _7714 = (_7639 == 1);
                                        _7715 = (_7639 == 2);
                                        if (_7714) {
                                          _7792 = exp2(log2(_7712) * max(_7650, 0.0001f));
                                          _7794 = max(_7649, 0.0001f);
                                          _7798 = _7569 / (((max(_7648, 0.0001f) - _7794) * _7792) + _7794);
                                          _7805 = (((_7712 * _7712) * _7642) * ((_7708 * _7644) + _7569)) - (_7712 * _7713);
                                          _7806 = sin(_7805);
                                          _7807 = cos(_7805);
                                          _7810 = (_7807 * _7565) - (_7806 * _7573);
                                          _7813 = (_7807 * _7573) + (_7806 * _7565);
                                          if (_7715) {
                                            _7815 = 0.0f;
                                            _7816 = 1.0f;
                                            _7817 = _7792;
                                            _7818 = _7712;
                                            _7819 = _7810;
                                            _7820 = _7798;
                                            _7821 = _7813;
                                            _7841 = _7816;
                                            _7842 = _7817;
                                            _7843 = _7818;
                                            _7844 = _7819;
                                            _7845 = _7820;
                                            _7846 = _7821;
                                            _7847 = max(_7815, ((_7575 * 2.0f) + -1.0f));
                                          } else {
                                            _7826 = _7792;
                                            _7827 = _7810;
                                            _7828 = _7798;
                                            _7829 = _7813;
                                            _7830 = _7827 * 2.0f;
                                            _7831 = _7828 * 2.0f;
                                            _7832 = _7829 * 2.0f;
                                            _7841 = 1.0f;
                                            _7842 = _7826;
                                            _7843 = _7712;
                                            _7844 = _7827;
                                            _7845 = _7828;
                                            _7846 = _7829;
                                            _7847 = (sqrt(((_7831 * _7831) + (_7830 * _7830)) + (_7832 * _7832)) + -1.0f);
                                          }
                                        } else {
                                          if (_7715) {
                                            _7719 = saturate(_7569 + 0.5f);  // [sem: expr_sat]
                                            _7725 = max(_7661, 0.0001f);
                                            _7728 = ((max(_7662, 0.0001f) - _7725) * exp2(log2(_7719) * max(_7663, 0.0001f))) + _7725;
                                            _7730 = atan(_7573 / _7565);
                                            _7733 = (_7565 < 0.0f);
                                            _7734 = (_7565 == 0.0f);
                                            _7735 = (_7573 >= 0.0f);
                                            _7736 = (_7573 < 0.0f);
                                            _7746 = max(((float)((uint)((uint)(_7640)))), 1.0f);
                                            _7747 = _7719 * _7644;
                                            _7758 = _7728 * _7637;
                                            _7760 = max((_7728 - _7758), 0.0f);
                                            _7761 = _7708 - _7760;
                                            _7762 = _7760 * (acos(min(max(cos(((((_7747 * -6.2831855f) - _7713) + select((_7734 && _7735), 1.5707964f, select((_7734 && _7736), -1.5707964f, select((_7733 && _7736), (_7730 + -3.1415927f), select((_7733 && _7735), (_7730 + 3.1415927f), _7730))))) * _7746) + _7647), -1.0f), 1.0f)) / _7746);
                                            _7767 = _7708 - _7728;
                                            _7776 = saturate(1.0f - (_7708 / _7728));  // [sem: expr_sat]
                                            _7779 = ((_7776 + _7747) * _7642) - _7713;
                                            _7780 = sin(_7779);
                                            _7781 = cos(_7779);
                                            _7815 = ((saturate(_7645) * (((-0.0f - _7767) - _7758) + sqrt((_7761 * _7761) + (_7762 * _7762)))) + _7767);
                                            _7816 = _7728;
                                            _7817 = 0.0f;
                                            _7818 = _7776;
                                            _7819 = ((_7781 * _7565) - (_7780 * _7573));
                                            _7820 = _7569;
                                            _7821 = ((_7781 * _7573) + (_7780 * _7565));
                                            _7841 = _7816;
                                            _7842 = _7817;
                                            _7843 = _7818;
                                            _7844 = _7819;
                                            _7845 = _7820;
                                            _7846 = _7821;
                                            _7847 = max(_7815, ((_7575 * 2.0f) + -1.0f));
                                          } else {
                                            _7826 = 0.0f;
                                            _7827 = _7565;
                                            _7828 = _7569;
                                            _7829 = _7573;
                                            _7830 = _7827 * 2.0f;
                                            _7831 = _7828 * 2.0f;
                                            _7832 = _7829 * 2.0f;
                                            _7841 = 1.0f;
                                            _7842 = _7826;
                                            _7843 = _7712;
                                            _7844 = _7827;
                                            _7845 = _7828;
                                            _7846 = _7829;
                                            _7847 = (sqrt(((_7831 * _7831) + (_7830 * _7830)) + (_7832 * _7832)) + -1.0f);
                                          }
                                        }
                                        if (_7630 > 0.0f) {
                                          _7850 = _time.x * _7653;
                                          _7854 = max(_7629, 0.0001f);
                                          _7872 = (_7847 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7850 * _7657) + _7631) + (_7854 * _7844)), (((_7850 * _7658) + _7632) + (_7854 * _7845)), (((_7850 * _7659) + _7636) + (_7854 * _7846))), 0.0f)).x) + -0.5f) * _7630));
                                        } else {
                                          _7872 = _7847;
                                        }
                                        if (_7714 && (_7645 > 0.0f)) {
                                          _7877 = atan(_7573 / _7565);
                                          _7880 = (_7565 < 0.0f);
                                          _7881 = (_7565 == 0.0f);
                                          _7882 = (_7573 >= 0.0f);
                                          _7883 = (_7573 < 0.0f);
                                          _7905 = (_7872 - (((_7645 * 0.5f) * _7843) * cos(((((_7708 * _7644) - _7713) + select((_7881 && _7882), 1.5707964f, select((_7881 && _7883), -1.5707964f, select((_7880 && _7883), (_7877 + -3.1415927f), select((_7880 && _7882), (_7877 + 3.1415927f), _7877))))) * max(((float)((uint)((uint)(_7640)))), 1.0f)) + _7647)));
                                        } else {
                                          _7905 = _7872;
                                        }
                                        if (_7715 && (_7664 > 0.0f)) {
                                          _7913 = max(_7905, ((_7841 * _7664) - _7708));
                                        } else {
                                          _7913 = _7905;
                                        }
                                        _7915 = max(_7627, 0.0001f);
                                        // [sem: expr_sat]
                                        _7921 = saturate((((_7626 - (_7842 * _7652)) + _7913) + _7915) / (_7915 * 2.0f));
                                        _7926 = 1.0f - ((_7921 * _7921) * (3.0f - (_7921 * 2.0f)));
                                        if (!((_7926 >= 1.0f) || (((_7379 == 1) || (_7635 <= 0.0f)) || (_7926 <= 0.0f)))) {
                                          _7935 = _time.x * _7654;
                                          _7939 = max(_7634, 0.0001f);
                                          // [sem: expr_sat]
                                          _7963 = saturate(_7926 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7935 * _7657) + _7631) + (_7939 * _7844)), (((_7935 * _7658) + _7632) + (_7939 * _7845)), (((_7935 * _7659) + _7636) + (_7939 * _7846))), 0.0f)).x) * _7635) * saturate(1.0f - abs((_7926 * 2.0f) + -1.0f))));
                                        } else {
                                          _7963 = _7926;  // [sem: expr_sat]
                                        }
                                        _7968 = (((_7596 * _7625) * _7963) + _7538);
                                      } else {
                                        _7968 = _7538;
                                      }
                                    } else {
                                      _7968 = _7538;
                                    }
                                  }
                                } else {
                                  _7968 = _7538;
                                }
                              } else {
                                _7968 = _7538;
                              }
                            } else {
                              _7968 = _7538;
                            }
                          } else {
                            _7968 = _7538;
                          }
                          _7969 = (int)(_7539) + (int)(1);
                          if ((uint)_7969 < (uint)16) {
                            _7538 = _7968;
                            _7539 = _7969;
                            continue;
                          } else {
                            _7972 = _7968;
                          }
                        } else {
                          _7972 = _7538;
                        }
                        _7975 = saturate(_7972);  // [sem: _7972_sat]
                        break;
                      }
                    } else {
                      _7975 = 0.0f;  // [sem: _7972_sat]
                    }
                    _7978 = _5395 + -50.0f;
                    _7979 = _5393 - _viewPos.x;
                    _7980 = _7978 - _viewPos.z;
                    _7984 = sqrt((_7979 * _7979) + (_7980 * _7980));
                    _7989 = _cloudAltitude - (max(((_7984 * _7984) + -400000.0f), 0.0f) * 1e-06f);
                    _7996 = ((sqrt(((_7978 * _7978) + _5479) + _7401) - _earthRadius) - _7989) / _cloudThickness;
                    if (!((_7996 < 0.0f) || (_7996 > 1.0f))) {
                      _8020 = (((_cloudScrollMultiplier * 0.001f) * _cloudFlow) * _time.x) + _cloudSeed;
                      _8021 = _7381 - _7989;
                      _8037 = _7395 / _7398;
                      _8038 = _8037 * _7398;
                      _8040 = _8037 * _8020;
                      _8052 = saturate(max((_7984 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                      _8056 = (4.0f - (_8052 * 3.0f)) * (_cloudDetailScale * 0.001884f);
                      _8060 = _8038 * 4.355f;
                      _8077 = 1.0f - sqrt(saturate((1.0f - _7996) * 1.4285715f));
                      _8099 = ((((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_7395 * _5393) - (_8038 * _cloudScroll.x)), ((_8021 * _7395) - _8040), ((_7395 * _7978) - (_8038 * _cloudScroll.y))), 0.0f)).x)) * _cloudDetailRatio) * ((_8052 * 0.4f) + 0.1f)) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_8056 * _5393) - (_8060 * _cloudScroll.x)), ((_8056 * _8021) - (_8040 * 4.355f)), ((_8056 * _7978) - (_8060 * _cloudScroll.y))), 0.0f)).x)) * ((saturate(_7996 * 4.0f) * 0.8f) + 0.2f);
                      _8106 = (saturate(((saturate(saturate(((_7375.x + -1.5f) + (saturate((_cloudBaseDensity * 0.5f) + 0.175f) * 3.0f)) + ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_7398 * (_5393 - _cloudScroll.x)), ((_8021 * _7398) - _8020), (_7398 * (_7978 - _cloudScroll.y))), 0.0f)).x) + -0.5f) * ((_cloudBaseContrast * 10.0f) + 1.0f))) - max((_8077 * 0.5f), ((_8077 * _8077) * _8077))) * saturate(_7996 * 10.0f)) - _8099) / (1.0f - _8099)) * _cloudAlpha);
                    } else {
                      _8106 = 0.0f;
                    }
                    if (_7519) {
                      _8116 = saturate(((_7984 * (1.0f - _cloudNear)) / max(1e-05f, _cloudFadeRange)) + _cloudNear);  // [sem: expr_sat]
                    } else {
                      _8116 = 1.0f;  // [sem: expr_sat]
                    }
                    if (!_7533) {
                      _8120 = ((_cloudDensityVolumeInfo.y & 32) != 0);
                      _8122 = 0.0f;
                      _8123 = 0;
                      while(true) {
                        if ((uint)_8123 < (uint)_cloudDensityVolumeInfo.x) {
                          if (!((uint)(_8123 & 16) > (uint)15)) {
                            _8131 = __3__37__0__0__g_cloudDensityVolumes[_8123]._relativeWorldToLocal[0].x;
                            _8132 = __3__37__0__0__g_cloudDensityVolumes[_8123]._relativeWorldToLocal[1].x;
                            _8133 = __3__37__0__0__g_cloudDensityVolumes[_8123]._relativeWorldToLocal[2].x;
                            _8135 = __3__37__0__0__g_cloudDensityVolumes[_8123]._relativeWorldToLocal[0].y;
                            _8136 = __3__37__0__0__g_cloudDensityVolumes[_8123]._relativeWorldToLocal[1].y;
                            _8137 = __3__37__0__0__g_cloudDensityVolumes[_8123]._relativeWorldToLocal[2].y;
                            _8139 = __3__37__0__0__g_cloudDensityVolumes[_8123]._relativeWorldToLocal[0].z;
                            _8140 = __3__37__0__0__g_cloudDensityVolumes[_8123]._relativeWorldToLocal[1].z;
                            _8141 = __3__37__0__0__g_cloudDensityVolumes[_8123]._relativeWorldToLocal[2].z;
                            _8143 = __3__37__0__0__g_cloudDensityVolumes[_8123]._relativeWorldToLocal[0].w;
                            _8144 = __3__37__0__0__g_cloudDensityVolumes[_8123]._relativeWorldToLocal[1].w;
                            _8145 = __3__37__0__0__g_cloudDensityVolumes[_8123]._relativeWorldToLocal[2].w;
                            _8149 = mad(_8139, _7978, mad(_8135, _7381, (_8131 * _5393))) + _8143;
                            _8153 = mad(_8140, _7978, mad(_8136, _7381, (_8132 * _5393))) + _8144;
                            _8157 = mad(_8141, _7978, mad(_8137, _7381, (_8133 * _5393))) + _8145;
                            _8159 = abs(_8153);
                            _8165 = max((abs(_8149) + -0.5f), max((_8159 + -0.5f), (abs(_8157) + -0.5f)));
                            if (!(_8165 >= 0.0f)) {
                              _8169 = __3__37__0__0__g_cloudDensityVolumes[_8123]._shapeParameter.y;
                              _8172 = max((saturate(_8169) * 0.5f), 0.0001f);
                              _8175 = saturate((_8172 + _8165) / _8172);  // [sem: expr_sat]
                              _8180 = 1.0f - ((_8175 * _8175) * (3.0f - (_8175 * 2.0f)));
                              if (!(_8180 <= 0.0f)) {
                                if (!(_8120) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_8149 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_8153 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_8157 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_8123)) << 3))), 0))).x) > 0.5f)) {
                                  _8209 = __3__37__0__0__g_cloudDensityVolumes[_8123]._shapeParameter.x;
                                  _8210 = __3__37__0__0__g_cloudDensityVolumes[_8123]._shapeParameter.z;
                                  _8211 = __3__37__0__0__g_cloudDensityVolumes[_8123]._shapeParameter.w;
                                  _8213 = __3__37__0__0__g_cloudDensityVolumes[_8123]._macroNoiseParameter.x;
                                  _8214 = __3__37__0__0__g_cloudDensityVolumes[_8123]._macroNoiseParameter.y;
                                  _8215 = __3__37__0__0__g_cloudDensityVolumes[_8123]._macroNoiseParameter.z;
                                  _8216 = __3__37__0__0__g_cloudDensityVolumes[_8123]._macroNoiseParameter.w;
                                  _8218 = __3__37__0__0__g_cloudDensityVolumes[_8123]._detailNoiseParameter.x;
                                  _8219 = __3__37__0__0__g_cloudDensityVolumes[_8123]._detailNoiseParameter.y;
                                  _8220 = __3__37__0__0__g_cloudDensityVolumes[_8123]._detailNoiseParameter.z;
                                  _8221 = __3__37__0__0__g_cloudDensityVolumes[_8123]._detailNoiseParameter.w;
                                  _8223 = __3__37__0__0__g_cloudDensityVolumes[_8123]._modeParameter.x;
                                  _8224 = __3__37__0__0__g_cloudDensityVolumes[_8123]._modeParameter.y;
                                  _8226 = __3__37__0__0__g_cloudDensityVolumes[_8123]._vortexParameter.x;
                                  _8227 = __3__37__0__0__g_cloudDensityVolumes[_8123]._vortexParameter.y;
                                  _8228 = __3__37__0__0__g_cloudDensityVolumes[_8123]._vortexParameter.z;
                                  _8229 = __3__37__0__0__g_cloudDensityVolumes[_8123]._vortexParameter.w;
                                  _8231 = __3__37__0__0__g_cloudDensityVolumes[_8123]._spiralParameter.x;
                                  _8232 = __3__37__0__0__g_cloudDensityVolumes[_8123]._spiralParameter.y;
                                  _8233 = __3__37__0__0__g_cloudDensityVolumes[_8123]._spiralParameter.z;
                                  _8234 = __3__37__0__0__g_cloudDensityVolumes[_8123]._spiralParameter.w;
                                  _8236 = __3__37__0__0__g_cloudDensityVolumes[_8123]._animationParameter.x;
                                  _8237 = __3__37__0__0__g_cloudDensityVolumes[_8123]._animationParameter.y;
                                  _8238 = __3__37__0__0__g_cloudDensityVolumes[_8123]._animationParameter.z;
                                  _8239 = __3__37__0__0__g_cloudDensityVolumes[_8123]._animationParameter.w;
                                  _8241 = __3__37__0__0__g_cloudDensityVolumes[_8123]._flowParameter.x;
                                  _8242 = __3__37__0__0__g_cloudDensityVolumes[_8123]._flowParameter.y;
                                  _8243 = __3__37__0__0__g_cloudDensityVolumes[_8123]._flowParameter.z;
                                  _8245 = __3__37__0__0__g_cloudDensityVolumes[_8123]._tornadoParameter.x;
                                  _8246 = __3__37__0__0__g_cloudDensityVolumes[_8123]._tornadoParameter.y;
                                  _8247 = __3__37__0__0__g_cloudDensityVolumes[_8123]._tornadoParameter.z;
                                  _8248 = __3__37__0__0__g_cloudDensityVolumes[_8123]._tornadoParameter.w;
                                  if (_8120) {
                                    _8292 = sqrt((_8157 * _8157) + (_8149 * _8149)) * 2.0f;
                                    _8296 = saturate(1.0f - (_8292 / max(_8227, 0.0001f)));  // [sem: expr_sat]
                                    _8297 = _time.x * _8239;
                                    _8298 = (_8223 == 1);
                                    _8299 = (_8223 == 2);
                                    if (_8298) {
                                      _8376 = exp2(log2(_8296) * max(_8234, 0.0001f));
                                      _8378 = max(_8233, 0.0001f);
                                      _8382 = _8153 / (((max(_8232, 0.0001f) - _8378) * _8376) + _8378);
                                      _8389 = (((_8296 * _8296) * _8226) * ((_8292 * _8228) + _8153)) - (_8296 * _8297);
                                      _8390 = sin(_8389);
                                      _8391 = cos(_8389);
                                      _8394 = (_8391 * _8149) - (_8390 * _8157);
                                      _8397 = (_8391 * _8157) + (_8390 * _8149);
                                      if (_8299) {
                                        _8399 = _8394;
                                        _8400 = _8382;
                                        _8401 = _8397;
                                        _8402 = _8296;
                                        _8403 = _8376;
                                        _8404 = 1.0f;
                                        _8405 = 0.0f;
                                        _8425 = _8399;
                                        _8426 = _8400;
                                        _8427 = _8401;
                                        _8428 = _8402;
                                        _8429 = _8403;
                                        _8430 = _8404;
                                        _8431 = max(_8405, ((_8159 * 2.0f) + -1.0f));
                                      } else {
                                        _8410 = _8394;
                                        _8411 = _8382;
                                        _8412 = _8397;
                                        _8413 = _8376;
                                        _8414 = _8410 * 2.0f;
                                        _8415 = _8411 * 2.0f;
                                        _8416 = _8412 * 2.0f;
                                        _8425 = _8410;
                                        _8426 = _8411;
                                        _8427 = _8412;
                                        _8428 = _8296;
                                        _8429 = _8413;
                                        _8430 = 1.0f;
                                        _8431 = (sqrt(((_8415 * _8415) + (_8414 * _8414)) + (_8416 * _8416)) + -1.0f);
                                      }
                                    } else {
                                      if (_8299) {
                                        _8303 = saturate(_8153 + 0.5f);  // [sem: expr_sat]
                                        _8309 = max(_8245, 0.0001f);
                                        _8312 = ((max(_8246, 0.0001f) - _8309) * exp2(log2(_8303) * max(_8247, 0.0001f))) + _8309;
                                        _8314 = atan(_8157 / _8149);
                                        _8317 = (_8149 < 0.0f);
                                        _8318 = (_8149 == 0.0f);
                                        _8319 = (_8157 >= 0.0f);
                                        _8320 = (_8157 < 0.0f);
                                        _8330 = max(((float)((uint)((uint)(_8224)))), 1.0f);
                                        _8331 = _8303 * _8228;
                                        _8342 = _8312 * _8221;
                                        _8344 = max((_8312 - _8342), 0.0f);
                                        _8345 = _8292 - _8344;
                                        _8346 = _8344 * (acos(min(max(cos(((((_8331 * -6.2831855f) - _8297) + select((_8318 && _8319), 1.5707964f, select((_8318 && _8320), -1.5707964f, select((_8317 && _8320), (_8314 + -3.1415927f), select((_8317 && _8319), (_8314 + 3.1415927f), _8314))))) * _8330) + _8231), -1.0f), 1.0f)) / _8330);
                                        _8351 = _8292 - _8312;
                                        _8360 = saturate(1.0f - (_8292 / _8312));  // [sem: expr_sat]
                                        _8363 = ((_8360 + _8331) * _8226) - _8297;
                                        _8364 = sin(_8363);
                                        _8365 = cos(_8363);
                                        _8399 = ((_8365 * _8149) - (_8364 * _8157));
                                        _8400 = _8153;
                                        _8401 = ((_8365 * _8157) + (_8364 * _8149));
                                        _8402 = _8360;
                                        _8403 = 0.0f;
                                        _8404 = _8312;
                                        _8405 = ((saturate(_8229) * (((-0.0f - _8351) - _8342) + sqrt((_8345 * _8345) + (_8346 * _8346)))) + _8351);
                                        _8425 = _8399;
                                        _8426 = _8400;
                                        _8427 = _8401;
                                        _8428 = _8402;
                                        _8429 = _8403;
                                        _8430 = _8404;
                                        _8431 = max(_8405, ((_8159 * 2.0f) + -1.0f));
                                      } else {
                                        _8410 = _8149;
                                        _8411 = _8153;
                                        _8412 = _8157;
                                        _8413 = 0.0f;
                                        _8414 = _8410 * 2.0f;
                                        _8415 = _8411 * 2.0f;
                                        _8416 = _8412 * 2.0f;
                                        _8425 = _8410;
                                        _8426 = _8411;
                                        _8427 = _8412;
                                        _8428 = _8296;
                                        _8429 = _8413;
                                        _8430 = 1.0f;
                                        _8431 = (sqrt(((_8415 * _8415) + (_8414 * _8414)) + (_8416 * _8416)) + -1.0f);
                                      }
                                    }
                                    if (_8214 > 0.0f) {
                                      _8434 = _time.x * _8237;
                                      _8438 = max(_8213, 0.0001f);
                                      _8456 = (_8431 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8434 * _8241) + _8215) + (_8438 * _8425)), (((_8434 * _8242) + _8216) + (_8438 * _8426)), (((_8434 * _8243) + _8220) + (_8438 * _8427))), 0.0f)).x) + -0.5f) * _8214));
                                    } else {
                                      _8456 = _8431;
                                    }
                                    if (_8298 && (_8229 > 0.0f)) {
                                      _8461 = atan(_8157 / _8149);
                                      _8464 = (_8149 < 0.0f);
                                      _8465 = (_8149 == 0.0f);
                                      _8466 = (_8157 >= 0.0f);
                                      _8467 = (_8157 < 0.0f);
                                      _8489 = (_8456 - (((_8229 * 0.5f) * _8428) * cos(((((_8292 * _8228) - _8297) + select((_8465 && _8466), 1.5707964f, select((_8465 && _8467), -1.5707964f, select((_8464 && _8467), (_8461 + -3.1415927f), select((_8464 && _8466), (_8461 + 3.1415927f), _8461))))) * max(((float)((uint)((uint)(_8224)))), 1.0f)) + _8231)));
                                    } else {
                                      _8489 = _8456;
                                    }
                                    if (_8299 && (_8248 > 0.0f)) {
                                      _8497 = max(_8489, ((_8430 * _8248) - _8292));
                                    } else {
                                      _8497 = _8489;
                                    }
                                    _8499 = max(_8211, 0.0001f);
                                    _8505 = saturate((((_8210 - (_8429 * _8236)) + _8497) + _8499) / (_8499 * 2.0f));  // [sem: expr_sat]
                                    _8510 = 1.0f - ((_8505 * _8505) * (3.0f - (_8505 * 2.0f)));
                                    if (!((_8510 >= 1.0f) || (((_7379 == 1) || (_8219 <= 0.0f)) || (_8510 <= 0.0f)))) {
                                      _8519 = _time.x * _8238;
                                      _8523 = max(_8218, 0.0001f);
                                      // [sem: expr_sat]
                                      _8547 = saturate(_8510 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8519 * _8241) + _8215) + (_8523 * _8425)), (((_8519 * _8242) + _8216) + (_8523 * _8426)), (((_8519 * _8243) + _8220) + (_8523 * _8427))), 0.0f)).x) * _8219) * saturate(1.0f - abs((_8510 * 2.0f) + -1.0f))));
                                    } else {
                                      _8547 = _8510;  // [sem: expr_sat]
                                    }
                                    _8552 = (((_8180 * _8209) * _8547) + _8122);
                                  } else {
                                    _8254 = (max(_8214, 0.0f) * 0.5f) + (max(_8211, 0.0001f) - _8210);
                                    if (_8223 == 1) {
                                      _8276 = (((_8254 + 1.001f) + max(_8236, 0.0f)) + (max(_8229, 0.0f) * 0.5f));
                                      _8277 = (1.0f / max(max(_8232, _8233), 0.0001f));
                                    } else {
                                      if (_8223 == 2) {
                                        _8276 = ((_8254 + 0.001f) + max(max(_8245, _8246), 0.0001f));
                                        _8277 = 0.0f;
                                      } else {
                                        _8276 = (_8254 + 1.001f);
                                        _8277 = 1.0f;
                                      }
                                    }
                                    _8278 = _8276 * 0.5f;
                                    _8279 = _8277 * _8153;
                                    if (_8278 > 0.0f) {
                                      if (dot(float3(_8149, _8279, _8157), float3(_8149, _8279, _8157)) < (_8278 * _8278)) {
                                        _8292 = sqrt((_8157 * _8157) + (_8149 * _8149)) * 2.0f;
                                        _8296 = saturate(1.0f - (_8292 / max(_8227, 0.0001f)));  // [sem: expr_sat]
                                        _8297 = _time.x * _8239;
                                        _8298 = (_8223 == 1);
                                        _8299 = (_8223 == 2);
                                        if (_8298) {
                                          _8376 = exp2(log2(_8296) * max(_8234, 0.0001f));
                                          _8378 = max(_8233, 0.0001f);
                                          _8382 = _8153 / (((max(_8232, 0.0001f) - _8378) * _8376) + _8378);
                                          _8389 = (((_8296 * _8296) * _8226) * ((_8292 * _8228) + _8153)) - (_8296 * _8297);
                                          _8390 = sin(_8389);
                                          _8391 = cos(_8389);
                                          _8394 = (_8391 * _8149) - (_8390 * _8157);
                                          _8397 = (_8391 * _8157) + (_8390 * _8149);
                                          if (_8299) {
                                            _8399 = _8394;
                                            _8400 = _8382;
                                            _8401 = _8397;
                                            _8402 = _8296;
                                            _8403 = _8376;
                                            _8404 = 1.0f;
                                            _8405 = 0.0f;
                                            _8425 = _8399;
                                            _8426 = _8400;
                                            _8427 = _8401;
                                            _8428 = _8402;
                                            _8429 = _8403;
                                            _8430 = _8404;
                                            _8431 = max(_8405, ((_8159 * 2.0f) + -1.0f));
                                          } else {
                                            _8410 = _8394;
                                            _8411 = _8382;
                                            _8412 = _8397;
                                            _8413 = _8376;
                                            _8414 = _8410 * 2.0f;
                                            _8415 = _8411 * 2.0f;
                                            _8416 = _8412 * 2.0f;
                                            _8425 = _8410;
                                            _8426 = _8411;
                                            _8427 = _8412;
                                            _8428 = _8296;
                                            _8429 = _8413;
                                            _8430 = 1.0f;
                                            _8431 = (sqrt(((_8415 * _8415) + (_8414 * _8414)) + (_8416 * _8416)) + -1.0f);
                                          }
                                        } else {
                                          if (_8299) {
                                            _8303 = saturate(_8153 + 0.5f);  // [sem: expr_sat]
                                            _8309 = max(_8245, 0.0001f);
                                            _8312 = ((max(_8246, 0.0001f) - _8309) * exp2(log2(_8303) * max(_8247, 0.0001f))) + _8309;
                                            _8314 = atan(_8157 / _8149);
                                            _8317 = (_8149 < 0.0f);
                                            _8318 = (_8149 == 0.0f);
                                            _8319 = (_8157 >= 0.0f);
                                            _8320 = (_8157 < 0.0f);
                                            _8330 = max(((float)((uint)((uint)(_8224)))), 1.0f);
                                            _8331 = _8303 * _8228;
                                            _8342 = _8312 * _8221;
                                            _8344 = max((_8312 - _8342), 0.0f);
                                            _8345 = _8292 - _8344;
                                            _8346 = _8344 * (acos(min(max(cos(((((_8331 * -6.2831855f) - _8297) + select((_8318 && _8319), 1.5707964f, select((_8318 && _8320), -1.5707964f, select((_8317 && _8320), (_8314 + -3.1415927f), select((_8317 && _8319), (_8314 + 3.1415927f), _8314))))) * _8330) + _8231), -1.0f), 1.0f)) / _8330);
                                            _8351 = _8292 - _8312;
                                            _8360 = saturate(1.0f - (_8292 / _8312));  // [sem: expr_sat]
                                            _8363 = ((_8360 + _8331) * _8226) - _8297;
                                            _8364 = sin(_8363);
                                            _8365 = cos(_8363);
                                            _8399 = ((_8365 * _8149) - (_8364 * _8157));
                                            _8400 = _8153;
                                            _8401 = ((_8365 * _8157) + (_8364 * _8149));
                                            _8402 = _8360;
                                            _8403 = 0.0f;
                                            _8404 = _8312;
                                            _8405 = ((saturate(_8229) * (((-0.0f - _8351) - _8342) + sqrt((_8345 * _8345) + (_8346 * _8346)))) + _8351);
                                            _8425 = _8399;
                                            _8426 = _8400;
                                            _8427 = _8401;
                                            _8428 = _8402;
                                            _8429 = _8403;
                                            _8430 = _8404;
                                            _8431 = max(_8405, ((_8159 * 2.0f) + -1.0f));
                                          } else {
                                            _8410 = _8149;
                                            _8411 = _8153;
                                            _8412 = _8157;
                                            _8413 = 0.0f;
                                            _8414 = _8410 * 2.0f;
                                            _8415 = _8411 * 2.0f;
                                            _8416 = _8412 * 2.0f;
                                            _8425 = _8410;
                                            _8426 = _8411;
                                            _8427 = _8412;
                                            _8428 = _8296;
                                            _8429 = _8413;
                                            _8430 = 1.0f;
                                            _8431 = (sqrt(((_8415 * _8415) + (_8414 * _8414)) + (_8416 * _8416)) + -1.0f);
                                          }
                                        }
                                        if (_8214 > 0.0f) {
                                          _8434 = _time.x * _8237;
                                          _8438 = max(_8213, 0.0001f);
                                          _8456 = (_8431 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8434 * _8241) + _8215) + (_8438 * _8425)), (((_8434 * _8242) + _8216) + (_8438 * _8426)), (((_8434 * _8243) + _8220) + (_8438 * _8427))), 0.0f)).x) + -0.5f) * _8214));
                                        } else {
                                          _8456 = _8431;
                                        }
                                        if (_8298 && (_8229 > 0.0f)) {
                                          _8461 = atan(_8157 / _8149);
                                          _8464 = (_8149 < 0.0f);
                                          _8465 = (_8149 == 0.0f);
                                          _8466 = (_8157 >= 0.0f);
                                          _8467 = (_8157 < 0.0f);
                                          _8489 = (_8456 - (((_8229 * 0.5f) * _8428) * cos(((((_8292 * _8228) - _8297) + select((_8465 && _8466), 1.5707964f, select((_8465 && _8467), -1.5707964f, select((_8464 && _8467), (_8461 + -3.1415927f), select((_8464 && _8466), (_8461 + 3.1415927f), _8461))))) * max(((float)((uint)((uint)(_8224)))), 1.0f)) + _8231)));
                                        } else {
                                          _8489 = _8456;
                                        }
                                        if (_8299 && (_8248 > 0.0f)) {
                                          _8497 = max(_8489, ((_8430 * _8248) - _8292));
                                        } else {
                                          _8497 = _8489;
                                        }
                                        _8499 = max(_8211, 0.0001f);
                                        // [sem: expr_sat]
                                        _8505 = saturate((((_8210 - (_8429 * _8236)) + _8497) + _8499) / (_8499 * 2.0f));
                                        _8510 = 1.0f - ((_8505 * _8505) * (3.0f - (_8505 * 2.0f)));
                                        if (!((_8510 >= 1.0f) || (((_7379 == 1) || (_8219 <= 0.0f)) || (_8510 <= 0.0f)))) {
                                          _8519 = _time.x * _8238;
                                          _8523 = max(_8218, 0.0001f);
                                          // [sem: expr_sat]
                                          _8547 = saturate(_8510 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8519 * _8241) + _8215) + (_8523 * _8425)), (((_8519 * _8242) + _8216) + (_8523 * _8426)), (((_8519 * _8243) + _8220) + (_8523 * _8427))), 0.0f)).x) * _8219) * saturate(1.0f - abs((_8510 * 2.0f) + -1.0f))));
                                        } else {
                                          _8547 = _8510;  // [sem: expr_sat]
                                        }
                                        _8552 = (((_8180 * _8209) * _8547) + _8122);
                                      } else {
                                        _8552 = _8122;
                                      }
                                    } else {
                                      _8552 = _8122;
                                    }
                                  }
                                } else {
                                  _8552 = _8122;
                                }
                              } else {
                                _8552 = _8122;
                              }
                            } else {
                              _8552 = _8122;
                            }
                          } else {
                            _8552 = _8122;
                          }
                          _8553 = (int)(_8123) + (int)(1);
                          if ((uint)_8553 < (uint)16) {
                            _8122 = _8552;
                            _8123 = _8553;
                            continue;
                          } else {
                            _8556 = _8552;
                          }
                        } else {
                          _8556 = _8122;
                        }
                        _8559 = saturate(_8556);  // [sem: _8556_sat]
                        break;
                      }
                    } else {
                      _8559 = 0.0f;  // [sem: _8556_sat]
                    }
                    _8566 = max(_6309, (_distanceScale * _7345));
                    _8567 = ((_distanceScale * 20.0f) * (saturate(_8559 + (_8116 * _8106)) + saturate(_7975 + (_7529 * _7517))));
                    break;
                  }
                } else {
                  _6330 = 0.0f;
                  _6331 = 0.0f;
                  _6332 = 0;
                  while(true) {
                    if ((uint)_6332 < (uint)_5724) {
                      if (!((((int)((uint)(1) << _6332)) & _473) == 0)) {
                        _6341 = __3__37__0__0__g_cloudDensityVolumes[_6332]._relativeWorldToLocal[0].x;
                        _6342 = __3__37__0__0__g_cloudDensityVolumes[_6332]._relativeWorldToLocal[1].x;
                        _6343 = __3__37__0__0__g_cloudDensityVolumes[_6332]._relativeWorldToLocal[2].x;
                        _6345 = __3__37__0__0__g_cloudDensityVolumes[_6332]._relativeWorldToLocal[0].y;
                        _6346 = __3__37__0__0__g_cloudDensityVolumes[_6332]._relativeWorldToLocal[1].y;
                        _6347 = __3__37__0__0__g_cloudDensityVolumes[_6332]._relativeWorldToLocal[2].y;
                        _6349 = __3__37__0__0__g_cloudDensityVolumes[_6332]._relativeWorldToLocal[0].z;
                        _6350 = __3__37__0__0__g_cloudDensityVolumes[_6332]._relativeWorldToLocal[1].z;
                        _6351 = __3__37__0__0__g_cloudDensityVolumes[_6332]._relativeWorldToLocal[2].z;
                        _6353 = __3__37__0__0__g_cloudDensityVolumes[_6332]._relativeWorldToLocal[0].w;
                        _6354 = __3__37__0__0__g_cloudDensityVolumes[_6332]._relativeWorldToLocal[1].w;
                        _6355 = __3__37__0__0__g_cloudDensityVolumes[_6332]._relativeWorldToLocal[2].w;
                        _6359 = mad(_6349, _5395, mad(_6345, _5394, (_6341 * _5393))) + _6353;
                        _6363 = mad(_6350, _5395, mad(_6346, _5394, (_6342 * _5393))) + _6354;
                        _6367 = mad(_6351, _5395, mad(_6347, _5394, (_6343 * _5393))) + _6355;
                        if (!(((abs(_6359) >= 0.5f) || (abs(_6363) >= 0.5f)) || (abs(_6367) >= 0.5f))) {
                          // [sem: _3__36__0__0__g_texCloudDensityVolumeShadow_sampleLod]
                          _6391 = __3__36__0__0__g_texCloudDensityVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(min(max((_6359 + 0.5f), 0.03125f), 0.96875f), min(max((_6363 + 0.5f), 0.03125f), 0.96875f), ((min(max((_6367 + 0.5f), 0.03125f), 0.96875f) + ((float)((uint)((uint)(_6332))))) * 0.0625f)), 0.0f);
                          _6397 = max(_6330, _6391.x);
                          _6398 = max(_6331, _6391.y);
                        } else {
                          _6397 = _6330;
                          _6398 = _6331;
                        }
                      } else {
                        _6397 = _6330;
                        _6398 = _6331;
                      }
                      _6399 = (int)(_6332) + (int)(1);
                      if ((uint)_6399 < (uint)16) {
                        _6330 = _6397;
                        _6331 = _6398;
                        _6332 = _6399;
                        continue;
                      } else {
                        _6402 = _6397;
                        _6403 = _6398;
                      }
                    } else {
                      _6402 = _6330;
                      _6403 = _6331;
                    }
                    _6412 = max(_6290, 1e-20f);
                    _8566 = max(_6309, ((log2(max((1.0f - _6402), 0.0019607844f)) * -1.3862944f) / _6412));
                    _8567 = ((log2(max((1.0f - _6403), 0.0019607844f)) * -1.3862944f) / _6412);
                    break;
                  }
                }
              } else {
                _8566 = _6309;
                _8567 = _6313;
              }
            }
            _8568 = dot(float3(_5485, _5486, _5487), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z));
            _8572 = min(max(_5561, 16.0f), (_atmosphereThickness + -16.0f));
            _8580 = max(_8572, 0.0f);
            _8589 = (-0.0f - sqrt(((_earthRadius * 2.0f) + _8580) * _8580)) / (_earthRadius + _8580);
            if (_8568 > _8589) {
              _8612 = ((exp2(log2(saturate((_8568 - _8589) / (1.0f - _8589))) * 0.2f) * 0.4921875f) + 0.50390625f);
            } else {
              _8612 = ((exp2(log2(saturate((_8589 - _8568) / (_8589 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
            }
            // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
            _8617 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_8572 + -16.0f) / (_atmosphereThickness + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _8612), 0.0f);
            if (_5477 > 1e-06f) {
              _8629 = (_5477 / max(_5477, 1e-06f));
            } else {
              _8629 = 1.0f;
            }
            _8638 = ((_5571 + _5339) * 12.5f) + _5335;
            _8639 = ((_5572 + _5340) * 12.5f) + _5336;
            _8640 = ((_5477 + _5341) * 12.5f) + _5353;
            _8641 = ((_6233 + _5342) * 12.5f) + _5338;
            _8642 = _8641 + _8640;
            _8643 = _8617.x + _8638;
            _8650 = (float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 16) & 255)));
            _8653 = (float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 8) & 255)));
            _8655 = (float)((uint)((uint)(_rayleighScatteringColor & 255)));
            _8662 = _mieAerosolDensity * 2e-05f;
            _8663 = _8662 * (_mieAerosolAbsorption + 1.0f);
            _8673 = _cloudScatteringCoefficient / _distanceScale;
            // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
            // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
            _8675 = (_8650 * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_1);
            _8677 = (_8673 * (_8566 + _8642)) + (_8663 * (_8617.y + _8639));
            _8679 = (_8653 * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_2);
            _8682 = (_8655 * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_3);
            // RenoDX: <<< [Patch: SkySpectralOzone]
            _8688 = exp2(((_8675 * _8643) + _8677) * -1.442695f);
            _8689 = exp2(((_8679 * _8643) + _8677) * -1.442695f);
            _8690 = exp2(((_8682 * _8643) + _8677) * -1.442695f);
            // RenoDX: >>> [Patch: DawnDuskCloudReddening] [Version: 1.13.00]
            // Description: At cloud-dense ray-march steps during dawn/dusk, attenuates the green/blue
            //              transmittance channels (branchless *= below; red untouched) so sunrise and
            //              sunset clouds redden the way long-path Rayleigh-filtered sunlight should.
            //              Vanilla computes extinction uniformly across cloud and clear air, so clouds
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
            float _cloudRedFactor4 = CloudReddeningFactor((_8673 * (_8566 + _8642)), _dawnDuskFactor, false);
            _8688 *= 1.f;                // R unchanged
            _8689 *= _cloudRedFactor4;   // G attenuated
            _8690 *= _cloudRedFactor4;   // B attenuated
            // RenoDX: <<< [Patch: DawnDuskCloudReddening]
            _8703 = ((_8689 * 0.33951f) + (_8688 * 0.61312f)) + (_8690 * 0.04737f);
            _8704 = ((_8689 * 0.91636f) + (_8688 * 0.0702f)) + (_8690 * 0.01345f);
            _8705 = ((_8689 * 0.10958f) + (_8688 * 0.02062f)) + (_8690 * 0.8698f);
            _8706 = _8703 * _5572;
            _8707 = _8704 * _5572;
            _8708 = _8705 * _5572;
            _8709 = _8673 * _distanceScale;
            _8721 = (1.0f - exp2((_8709 * -288.539f) * _6233)) * _6233;
            _8725 = _230 * 0.059683103f;
            _8730 = _miePhaseConst * _miePhaseConst;
            _8749 = ((_mieAerosolDensity * 1.5915493e-06f) * (((1.0f - _8730) * 3.0f) / ((_8730 + 2.0f) * 2.0f))) * (_230 / exp2(log2((_8730 + 1.0f) - (_miePhaseConst * _232)) * 1.5f));
            _8758 = exp2(log2(1.0f - exp2((_8709 * -14.42695f) * _5477)) * 1.25f) * ((_240 * 64.0f) * _5477);
            // RenoDX: >>> [Patch: DawnDuskImprovements] [Version: 1.13.00]
            // Description: Companion copies of the sun Henyey-Greenstein phase terms computed with the
            //              dawn/dusk-boosted g (see the [Patch: DawnDuskImprovements] setup block near
            //              the top of main): the sun in-scatter path consumes the *b companions for a
            //              stronger forward-scatter lobe around the low sun, while the moon HG keeps
            //              the vanilla variables. When Dawn/Dusk Improvements is Off (or the sun is
            //              outside the dawn/dusk window) _boostedMieG equals the vanilla
            //              _miePhaseConst, so the companions are bit-identical to the vanilla terms
            //              they mirror.
            // [DAWN_DUSK] Sun HG uses boosted g - vanilla _8730/_8749 kept for reference
            float _8730b = _8730;
            float _8749b = _8749;
            [branch]
            if (DAWN_DUSK_IMPROVEMENTS == 1.f) {
              _8730b = _boostedMieG * _boostedMieG;
              _8749b = ((_mieAerosolDensity * 1.591549334989395e-06f) * (((1.0f - _8730b) * 3.0f) / ((_8730b + 2.0f) * 2.0f))) * (_230 / exp2(log2((_8730b + 1.0f) - (_boostedMieG * _232)) * 1.5f));
            }
            // RenoDX: <<< [Patch: DawnDuskImprovements]
            _8765 = _258 * 2.0f;
            _8766 = (_8721 * _8703) * _volumeFogScatterColor.x;
            _8768 = (_8721 * _8704) * _volumeFogScatterColor.y;
            _8770 = (_8721 * _8705) * _volumeFogScatterColor.z;
            _8778 = _mieAerosolDensity * 0.00049999997f;
            _8782 = _258 * 50.0f;
            _8803 = (_8673 * (_8567 + _8642)) + (_8663 * _8639);
            _8812 = exp2(((_8675 * _8638) + _8803) * -1.442695f);
            _8813 = exp2(((_8679 * _8638) + _8803) * -1.442695f);
            _8814 = exp2(((_8682 * _8638) + _8803) * -1.442695f);
            // RenoDX: >>> [Patch: DawnDuskCloudReddening] [Version: 1.13.00]
            // Description: At cloud-dense ray-march steps during dawn/dusk, attenuates the green/blue
            //              transmittance channels (branchless *= below; red untouched) so sunrise and
            //              sunset clouds redden the way long-path Rayleigh-filtered sunlight should.
            //              Vanilla computes extinction uniformly across cloud and clear air, so clouds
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
            float _cloudRedFactor5 = CloudReddeningFactor((_8673 * (_8567 + _8642)), _dawnDuskFactor, false);
            _8812 *= 1.f;                // R unchanged
            _8813 *= _cloudRedFactor5;   // G attenuated
            _8814 *= _cloudRedFactor5;   // B attenuated
            // RenoDX: <<< [Patch: DawnDuskCloudReddening]
            _8830 = (((_8813 * 0.33951f) + (_8812 * 0.61312f)) + (_8814 * 0.04737f)) * _5554;
            _8831 = (((_8813 * 0.91636f) + (_8812 * 0.0702f)) + (_8814 * 0.01345f)) * _5555;
            _8832 = (((_8813 * 0.10958f) + (_8812 * 0.02062f)) + (_8814 * 0.8698f)) * _5556;
            _8833 = _5572 * _8662;
            _8838 = _8673 * (_6233 + _5477);
            _8848 = _5571 * 4.901961e-06f;
            // RenoDX: >>> [Patch: SkySpectralRayleigh] [Version: 1.16.00]
            // Description: Selects which matrix converts this region's sun Rayleigh in-scatter
            //              radiance into the working space. The row carries two Rayleigh terms:
            //              a gather term against the view-path transmittance triple
            //              (_8812/_8813/_8814), weighted by that row's multi-gather channel
            //              (_5554/_5555/_5556), and a single-scatter term against the step
            //              transmittance triple (_8688/_8689/_8690) carrying the sun Rayleigh
            //              phase _8725. Both convert per wavelength through
            //              SKY_SPECTRAL_TO_WORKING when enabled; the density carrier _8848 rides
            //              through as the macro's phase argument, which preserves this region's
            //              scale because its betas are the raw packed ints. Beta stays native, so
            //              extinction and ozone are untouched, and the Mie, cloud and volume-fog
            //              terms of the same accumulator keep the vanilla matrix. Each Off arm is
            //              the complete native expression.
            float _rndx_sky_ray_r2_x = SKY_SCATTERING
              ? ((_5554 * SKY_RAY_INSCATTER(0, _8812, _8813, _8814, _8650, _8653, _8655, _8848)) + SKY_RAY_INSCATTER(0, _8688, _8689, _8690, _8650, _8653, _8655, (_8848 * _8725)))
              : ((_8848 * _8650) * (_8830 + (_8703 * _8725)));
            float _rndx_sky_ray_r2_y = SKY_SCATTERING
              ? ((_5555 * SKY_RAY_INSCATTER(1, _8812, _8813, _8814, _8650, _8653, _8655, _8848)) + SKY_RAY_INSCATTER(1, _8688, _8689, _8690, _8650, _8653, _8655, (_8848 * _8725)))
              : ((_8848 * _8653) * (_8831 + (_8704 * _8725)));
            float _rndx_sky_ray_r2_z = SKY_SCATTERING
              ? ((_5556 * SKY_RAY_INSCATTER(2, _8812, _8813, _8814, _8650, _8653, _8655, _8848)) + SKY_RAY_INSCATTER(2, _8688, _8689, _8690, _8650, _8653, _8655, (_8848 * _8725)))
              : ((_8848 * _8655) * (_8832 + (_8705 * _8725)));
            // RenoDX: <<< [Patch: SkySpectralRayleigh]
            // RenoDX: >>> [Patch: DawnDuskImprovements] [Version: 1.13.00]
            // Description: Routes only the positive sun-Mie term in the recovered RGB accumulation cluster through the existing boosted phase companion; every other native term remains unchanged.
            _8877 = ((((_precomputedAmbients[48].x) * ((_8706 * _8778) + (_8766 * _8782))) + _5332) + ((_rndx_sky_ray_r2_x + (((((_8749b * _8706) * _mieScatterColor.x) + ((((_8758 * _8629) * _8703) + (_8766 * _8765)) * _8673)) + (_8830 * ((_mieScatterColor.x * _8833) + (_8838 * _8629)))) * 25.0f)) * _215));
            _8878 = ((((_precomputedAmbients[48].y) * ((_8707 * _8778) + (_8768 * _8782))) + _5333) + ((_rndx_sky_ray_r2_y + (((((_8749b * _8707) * _mieScatterColor.y) + ((((_8758 * _8629) * _8704) + (_8768 * _8765)) * _8673)) + (_8831 * ((_mieScatterColor.y * _8833) + (_8838 * _8629)))) * 25.0f)) * _215));
            _8879 = ((((_precomputedAmbients[48].z) * ((_8708 * _8778) + (_8770 * _8782))) + _5334) + ((_rndx_sky_ray_r2_z + (((((_8749b * _8708) * _mieScatterColor.z) + ((((_8758 * _8629) * _8705) + (_8770 * _8765)) * _8673)) + (_8832 * ((_mieScatterColor.z * _8833) + (_8838 * _8629)))) * 25.0f)) * _215));
            // RenoDX: <<< [Patch: DawnDuskImprovements]
            _8880 = _8638;
            _8881 = _8639;
            _8882 = _8640;
            _8883 = _8641;
            _8884 = _654;
            _8885 = _655;
            _8886 = _656;
            _8887 = _642;
          } else {
            _8877 = _5332;
            _8878 = _5333;
            _8879 = _5334;
            _8880 = _5335;
            _8881 = _5336;
            _8882 = _5353;
            _8883 = _5338;
            _8884 = _654;
            _8885 = _655;
            _8886 = _656;
            _8887 = _642;
          }
          _9301 = _8887;
          _9302 = _8880;
          _9303 = _8881;
          _9304 = _8882;
          _9305 = _8883;
          _9306 = _8877;
          _9307 = _8878;
          _9308 = _8879;
          _9309 = 1.0f;
          _9310 = 1.0f;
          _9311 = 1.0f;
          _9312 = 0.0f;
          _9313 = 0.0f;
          _9314 = 0.0f;
        } else {
          _8889 = _642;
          _8890 = _654;
          _8891 = _655;
          _8892 = _656;
          _8893 = _5335;
          _8894 = _5336;
          _8895 = _5353;
          _8896 = _5338;
          _8897 = _5332;
          _8898 = _5333;
          _8899 = _5334;
          if (_261 < _131) {
            _8905 = _viewPos.x + (_132 * _131);
            _8906 = _viewPos.y + (_133 * _131);
            _8907 = _viewPos.z + (_134 * _131);
            _8914 = _earthRadius + _8891;
            _8920 = sqrt(((_8892 * _8892) + (_8890 * _8890)) + (_8914 * _8914));
            _8921 = _8890 / _8920;
            _8922 = _8914 / _8920;
            _8923 = _8892 / _8920;
            _8926 = dot(float3(_8921, _8922, _8923), float3(_132, _133, _134));
            _8928 = dot(float3(_132, _133, _134), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z));
            _8931 = _atmosphereThickness + -16.0f;
            _8933 = min(max(max((_8920 - _earthRadius), 0.01f), 16.0f), _8931);
            _8935 = _atmosphereThickness + -32.0f;
            _8941 = max(_8933, 0.0f);
            _8942 = _earthRadius * 2.0f;
            _8948 = (-0.0f - sqrt((_8941 + _8942) * _8941)) / (_8941 + _earthRadius);
            if (_8926 > _8948) {
              _8971 = ((exp2(log2(saturate((_8926 - _8948) / (1.0f - _8948))) * 0.2f) * 0.4921875f) + 0.50390625f);
            } else {
              _8971 = ((exp2(log2(saturate((_8948 - _8926) / (_8948 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
            }
            _8973 = (exp2(log2(saturate((_8933 + -16.0f) / _8935)) * 0.5f) * 0.96875f) + 0.015625f;
            _8978 = (1.0f - exp2(-1.1541561f - (dot(float3(_8921, _8922, _8923), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z)) * 4.039546f))) * 1.0280913f;
            // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
            _8981 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_8973, _8971, _8978), 0.0f);
            // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
            _8986 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_8973, _8971, _8978), 0.0f);
            _8993 = (_8928 * _8928) + 1.0f;
            _8994 = _8993 * 0.059683103f;
            _8998 = _miePhaseConst * _miePhaseConst;
            _9013 = ((((1.0f - _8998) * 3.0f) / ((_8998 + 2.0f) * 2.0f)) * 0.07957747f) * (_8993 / exp2(log2((_8998 + 1.0f) - ((_8928 * 2.0f) * _miePhaseConst)) * 1.5f));
            // RenoDX: >>> [Patch: DawnDuskImprovements] [Version: 1.13.00]
            // Description: Initializes the companion from the exact adjacent native phase and overwrites it with the boosted-g formula only when Dawn/Dusk Improvements is enabled.
            float _rndx_sky_mie_phase_b_1 = _9013;
            [branch]
            if (DAWN_DUSK_IMPROVEMENTS == 1.f) {
              _rndx_sky_mie_phase_b_1 = ((((1.0f - (_boostedMieG * _boostedMieG)) * 3.0f) / (((_boostedMieG * _boostedMieG) + 2.0f) * 2.0f)) * 0.07957747f) * (_8993 / exp2(log2(((_boostedMieG * _boostedMieG) + 1.0f) - ((_8928 * 2.0f) * _boostedMieG)) * 1.5f));
            }
            // RenoDX: <<< [Patch: DawnDuskImprovements]
            // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
            _9018 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_8973, _8971, _8978), 0.0f);
            // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
            _9023 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_8973, _8971, _8978), 0.0f);
            _9027 = _earthRadius + _8906;
            _9033 = sqrt(((_8907 * _8907) + (_8905 * _8905)) + (_9027 * _9027));
            _9034 = _8905 / _9033;
            _9035 = _9027 / _9033;
            _9036 = _8907 / _9033;
            _9039 = dot(float3(_9034, _9035, _9036), float3(_132, _133, _134));
            _9042 = min(max(max((_9033 - _earthRadius), 0.01f), 16.0f), _8931);
            _9049 = max(_9042, 0.0f);
            _9055 = (-0.0f - sqrt((_9049 + _8942) * _9049)) / (_9049 + _earthRadius);
            if (_9039 > _9055) {
              _9078 = ((exp2(log2(saturate((_9039 - _9055) / (1.0f - _9055))) * 0.2f) * 0.4921875f) + 0.50390625f);
            } else {
              _9078 = ((exp2(log2(saturate((_9055 - _9039) / (_9055 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
            }
            _9080 = (exp2(log2(saturate((_9042 + -16.0f) / _8935)) * 0.5f) * 0.96875f) + 0.015625f;
            _9085 = (1.0f - exp2(-1.1541561f - (dot(float3(_9034, _9035, _9036), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z)) * 4.039546f))) * 1.0280913f;
            // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
            _9086 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9080, _9078, _9085), 0.0f);
            // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
            _9090 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9080, _9078, _9085), 0.0f);
            // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
            _9100 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9080, _9078, _9085), 0.0f);
            // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
            _9104 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9080, _9078, _9085), 0.0f);
            _9117 = dot(float3(_8890, _8914, _8892), float3(_132, _133, _134));
            _9118 = _9117 / _8920;
            _9119 = _8890 - _8905;
            _9120 = _8891 - _8906;
            _9121 = _8892 - _8907;
            _9127 = sqrt(((_9120 * _9120) + (_9119 * _9119)) + (_9121 * _9121));
            _9134 = sqrt((0.5f / _rayleighScaledHeight) * _8920);
            _9135 = sqrt((0.5f / _mieScaledHeight) * _8920);
            _9137 = (_9127 + _9117) / _8920;
            _9138 = _9134 * _9118;
            _9139 = _9137 * _9134;
            _9140 = _9135 * _9118;
            _9141 = _9137 * _9135;
            _9162 = (float)((int)((int)((int)(uint)((int)(_9138 > 0.0f))) - (int)((int)(uint)((int)(_9138 < 0.0f)))));
            _9163 = (float)((int)((int)((int)(uint)((int)(_9139 > 0.0f))) - (int)((int)(uint)((int)(_9139 < 0.0f)))));
            _9164 = (float)((int)((int)((int)(uint)((int)(_9140 > 0.0f))) - (int)((int)(uint)((int)(_9140 < 0.0f)))));
            _9165 = (float)((int)((int)((int)(uint)((int)(_9141 > 0.0f))) - (int)((int)(uint)((int)(_9141 < 0.0f)))));
            _9166 = _9138 * _9138;
            _9167 = _9140 * _9140;
            if (_9163 > _9162) {
              _9173 = exp2(_9166 * 1.442695f);
            } else {
              _9173 = 0.0f;
            }
            if (_9165 > _9164) {
              _9179 = exp2(_9167 * 1.442695f);
            } else {
              _9179 = 0.0f;
            }
            _9210 = -0.0f - _9127;
            _9216 = ((_9127 / (_8920 * 2.0f)) + _9118) * 1.442695f;
            _9223 = _8920 * 6.2831f;
            _9228 = _earthRadius - _8920;
            _9240 = (exp2((_9228 / _rayleighScaledHeight) * 1.442695f) * sqrt(_rayleighScaledHeight * _9223)) * (dot(float2((_9162 / (sqrt((_9166 * 1.52f) + 4.0f) + (abs(_9138) * 2.3193f))), (exp2(_9216 * (_9210 / _rayleighScaledHeight)) * (_9163 / (sqrt(((_9139 * _9139) * 1.52f) + 4.0f) + (abs(_9139) * 2.3193f))))), float2(1.0f, -1.0f)) + _9173);
            _9261 = ((((_mieAerosolDensity * 2e-05f) * (_mieAerosolAbsorption + 1.0f)) * sqrt(_mieScaledHeight * _9223)) * exp2((_9228 / _mieScaledHeight) * 1.442695f)) * (dot(float2((_9164 / (sqrt((_9167 * 1.52f) + 4.0f) + (abs(_9140) * 2.3193f))), (exp2(_9216 * (_9210 / _mieScaledHeight)) * (_9165 / (sqrt(((_9141 * _9141) * 1.52f) + 4.0f) + (abs(_9141) * 2.3193f))))), float2(1.0f, -1.0f)) + _9179);
            // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
            // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
            _9279 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 16) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_1)) * _9240) + _9261) * -1.442695f);
            _9280 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 8) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_2)) * _9240) + _9261) * -1.442695f);
            _9281 = exp2(((((((float)((uint)((uint)(_rayleighScatteringColor & 255)))) * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_3)) * _9240) + _9261) * -1.442695f);
            // RenoDX: <<< [Patch: SkySpectralOzone]
            _9301 = _8889;
            _9302 = _8893;
            _9303 = _8894;
            _9304 = _8895;
            _9305 = _8896;
            _9306 = _8897;
            _9307 = _8898;
            _9308 = _8899;
            _9309 = _9279;
            _9310 = _9280;
            _9311 = _9281;
            // RenoDX: >>> [Patch: DawnDuskImprovements] [Version: 1.13.00]
            // Description: Substitutes the boosted phase companion only in each positive sun single-scatter term; the second native phase occurrence in the subtracted occlusion term is intentionally preserved.
            _9312 = max(0.0f, (((((_rndx_sky_mie_phase_b_1 * _8986.x) + (_8981.x * _8994)) + _9018.x) + _9023.x) - (_9279 * ((((_9090.x * _9013) + (_9086.x * _8994)) + _9100.x) + _9104.x))));
            _9313 = max(0.0f, (((((_rndx_sky_mie_phase_b_1 * _8986.y) + (_8981.y * _8994)) + _9018.y) + _9023.y) - (_9280 * ((((_9090.y * _9013) + (_9086.y * _8994)) + _9100.y) + _9104.y))));
            _9314 = max(0.0f, (((((_rndx_sky_mie_phase_b_1 * _8986.z) + (_8981.z * _8994)) + _9018.z) + _9023.z) - (_9281 * ((((_9090.z * _9013) + (_9086.z * _8994)) + _9100.z) + _9104.z))));
            // RenoDX: <<< [Patch: DawnDuskImprovements]
          } else {
            _9301 = _8889;
            _9302 = _8893;
            _9303 = _8894;
            _9304 = _8895;
            _9305 = _8896;
            _9306 = _8897;
            _9307 = _8898;
            _9308 = _8899;
            _9309 = 1.0f;
            _9310 = 1.0f;
            _9311 = 1.0f;
            _9312 = 0.0f;
            _9313 = 0.0f;
            _9314 = 0.0f;
          }
        }
        break;
      }
    } else {
      _8877 = 0.0f;
      _8878 = 0.0f;
      _8879 = 0.0f;
      _8880 = 0.0f;
      _8881 = 0.0f;
      _8882 = 0.0f;
      _8883 = 0.0f;
      _8884 = _viewPos.x;
      _8885 = _viewPos.y;
      _8886 = _viewPos.z;
      _8887 = 0.0f;
      if (!_148) {
        _8889 = _8887;
        _8890 = _8884;
        _8891 = _8885;
        _8892 = _8886;
        _8893 = _8880;
        _8894 = _8881;
        _8895 = _8882;
        _8896 = _8883;
        _8897 = _8877;
        _8898 = _8878;
        _8899 = _8879;
        if (_261 < _131) {
          _8905 = _viewPos.x + (_132 * _131);
          _8906 = _viewPos.y + (_133 * _131);
          _8907 = _viewPos.z + (_134 * _131);
          _8914 = _earthRadius + _8891;
          _8920 = sqrt(((_8892 * _8892) + (_8890 * _8890)) + (_8914 * _8914));
          _8921 = _8890 / _8920;
          _8922 = _8914 / _8920;
          _8923 = _8892 / _8920;
          _8926 = dot(float3(_8921, _8922, _8923), float3(_132, _133, _134));
          _8928 = dot(float3(_132, _133, _134), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z));
          _8931 = _atmosphereThickness + -16.0f;
          _8933 = min(max(max((_8920 - _earthRadius), 0.01f), 16.0f), _8931);
          _8935 = _atmosphereThickness + -32.0f;
          _8941 = max(_8933, 0.0f);
          _8942 = _earthRadius * 2.0f;
          _8948 = (-0.0f - sqrt((_8941 + _8942) * _8941)) / (_8941 + _earthRadius);
          if (_8926 > _8948) {
            _8971 = ((exp2(log2(saturate((_8926 - _8948) / (1.0f - _8948))) * 0.2f) * 0.4921875f) + 0.50390625f);
          } else {
            _8971 = ((exp2(log2(saturate((_8948 - _8926) / (_8948 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          }
          _8973 = (exp2(log2(saturate((_8933 + -16.0f) / _8935)) * 0.5f) * 0.96875f) + 0.015625f;
          _8978 = (1.0f - exp2(-1.1541561f - (dot(float3(_8921, _8922, _8923), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z)) * 4.039546f))) * 1.0280913f;
          // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
          _8981 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_8973, _8971, _8978), 0.0f);
          // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
          _8986 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_8973, _8971, _8978), 0.0f);
          _8993 = (_8928 * _8928) + 1.0f;
          _8994 = _8993 * 0.059683103f;
          _8998 = _miePhaseConst * _miePhaseConst;
          _9013 = ((((1.0f - _8998) * 3.0f) / ((_8998 + 2.0f) * 2.0f)) * 0.07957747f) * (_8993 / exp2(log2((_8998 + 1.0f) - ((_8928 * 2.0f) * _miePhaseConst)) * 1.5f));
          // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
          _9018 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_8973, _8971, _8978), 0.0f);
          // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
          _9023 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_8973, _8971, _8978), 0.0f);
          _9027 = _earthRadius + _8906;
          _9033 = sqrt(((_8907 * _8907) + (_8905 * _8905)) + (_9027 * _9027));
          _9034 = _8905 / _9033;
          _9035 = _9027 / _9033;
          _9036 = _8907 / _9033;
          _9039 = dot(float3(_9034, _9035, _9036), float3(_132, _133, _134));
          _9042 = min(max(max((_9033 - _earthRadius), 0.01f), 16.0f), _8931);
          _9049 = max(_9042, 0.0f);
          _9055 = (-0.0f - sqrt((_9049 + _8942) * _9049)) / (_9049 + _earthRadius);
          if (_9039 > _9055) {
            _9078 = ((exp2(log2(saturate((_9039 - _9055) / (1.0f - _9055))) * 0.2f) * 0.4921875f) + 0.50390625f);
          } else {
            _9078 = ((exp2(log2(saturate((_9055 - _9039) / (_9055 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          }
          _9080 = (exp2(log2(saturate((_9042 + -16.0f) / _8935)) * 0.5f) * 0.96875f) + 0.015625f;
          _9085 = (1.0f - exp2(-1.1541561f - (dot(float3(_9034, _9035, _9036), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z)) * 4.039546f))) * 1.0280913f;
          // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
          _9086 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9080, _9078, _9085), 0.0f);
          // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
          _9090 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9080, _9078, _9085), 0.0f);
          // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
          _9100 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9080, _9078, _9085), 0.0f);
          // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
          _9104 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9080, _9078, _9085), 0.0f);
          _9117 = dot(float3(_8890, _8914, _8892), float3(_132, _133, _134));
          _9118 = _9117 / _8920;
          _9119 = _8890 - _8905;
          _9120 = _8891 - _8906;
          _9121 = _8892 - _8907;
          _9127 = sqrt(((_9120 * _9120) + (_9119 * _9119)) + (_9121 * _9121));
          _9134 = sqrt((0.5f / _rayleighScaledHeight) * _8920);
          _9135 = sqrt((0.5f / _mieScaledHeight) * _8920);
          _9137 = (_9127 + _9117) / _8920;
          _9138 = _9134 * _9118;
          _9139 = _9137 * _9134;
          _9140 = _9135 * _9118;
          _9141 = _9137 * _9135;
          _9162 = (float)((int)((int)((int)(uint)((int)(_9138 > 0.0f))) - (int)((int)(uint)((int)(_9138 < 0.0f)))));
          _9163 = (float)((int)((int)((int)(uint)((int)(_9139 > 0.0f))) - (int)((int)(uint)((int)(_9139 < 0.0f)))));
          _9164 = (float)((int)((int)((int)(uint)((int)(_9140 > 0.0f))) - (int)((int)(uint)((int)(_9140 < 0.0f)))));
          _9165 = (float)((int)((int)((int)(uint)((int)(_9141 > 0.0f))) - (int)((int)(uint)((int)(_9141 < 0.0f)))));
          _9166 = _9138 * _9138;
          _9167 = _9140 * _9140;
          if (_9163 > _9162) {
            _9173 = exp2(_9166 * 1.442695f);
          } else {
            _9173 = 0.0f;
          }
          if (_9165 > _9164) {
            _9179 = exp2(_9167 * 1.442695f);
          } else {
            _9179 = 0.0f;
          }
          _9210 = -0.0f - _9127;
          _9216 = ((_9127 / (_8920 * 2.0f)) + _9118) * 1.442695f;
          _9223 = _8920 * 6.2831f;
          _9228 = _earthRadius - _8920;
          _9240 = (exp2((_9228 / _rayleighScaledHeight) * 1.442695f) * sqrt(_rayleighScaledHeight * _9223)) * (dot(float2((_9162 / (sqrt((_9166 * 1.52f) + 4.0f) + (abs(_9138) * 2.3193f))), (exp2(_9216 * (_9210 / _rayleighScaledHeight)) * (_9163 / (sqrt(((_9139 * _9139) * 1.52f) + 4.0f) + (abs(_9139) * 2.3193f))))), float2(1.0f, -1.0f)) + _9173);
          _9261 = ((((_mieAerosolDensity * 2e-05f) * (_mieAerosolAbsorption + 1.0f)) * sqrt(_mieScaledHeight * _9223)) * exp2((_9228 / _mieScaledHeight) * 1.442695f)) * (dot(float2((_9164 / (sqrt((_9167 * 1.52f) + 4.0f) + (abs(_9140) * 2.3193f))), (exp2(_9216 * (_9210 / _mieScaledHeight)) * (_9165 / (sqrt(((_9141 * _9141) * 1.52f) + 4.0f) + (abs(_9141) * 2.3193f))))), float2(1.0f, -1.0f)) + _9179);
          // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
          // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
          _9279 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 16) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_1)) * _9240) + _9261) * -1.442695f);
          _9280 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 8) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_2)) * _9240) + _9261) * -1.442695f);
          _9281 = exp2(((((((float)((uint)((uint)(_rayleighScatteringColor & 255)))) * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_3)) * _9240) + _9261) * -1.442695f);
          // RenoDX: <<< [Patch: SkySpectralOzone]
          _9301 = _8889;
          _9302 = _8893;
          _9303 = _8894;
          _9304 = _8895;
          _9305 = _8896;
          _9306 = _8897;
          _9307 = _8898;
          _9308 = _8899;
          _9309 = _9279;
          _9310 = _9280;
          _9311 = _9281;
          _9312 = max(0.0f, (((((_9013 * _8986.x) + (_8981.x * _8994)) + _9018.x) + _9023.x) - (_9279 * ((((_9090.x * _9013) + (_9086.x * _8994)) + _9100.x) + _9104.x))));
          _9313 = max(0.0f, (((((_9013 * _8986.y) + (_8981.y * _8994)) + _9018.y) + _9023.y) - (_9280 * ((((_9090.y * _9013) + (_9086.y * _8994)) + _9100.y) + _9104.y))));
          _9314 = max(0.0f, (((((_9013 * _8986.z) + (_8981.z * _8994)) + _9018.z) + _9023.z) - (_9281 * ((((_9090.z * _9013) + (_9086.z * _8994)) + _9100.z) + _9104.z))));
        } else {
          _9301 = _8889;
          _9302 = _8893;
          _9303 = _8894;
          _9304 = _8895;
          _9305 = _8896;
          _9306 = _8897;
          _9307 = _8898;
          _9308 = _8899;
          _9309 = 1.0f;
          _9310 = 1.0f;
          _9311 = 1.0f;
          _9312 = 0.0f;
          _9313 = 0.0f;
          _9314 = 0.0f;
        }
      } else {
        _9301 = _8887;
        _9302 = _8880;
        _9303 = _8881;
        _9304 = _8882;
        _9305 = _8883;
        _9306 = _8877;
        _9307 = _8878;
        _9308 = _8879;
        _9309 = 1.0f;
        _9310 = 1.0f;
        _9311 = 1.0f;
        _9312 = 0.0f;
        _9313 = 0.0f;
        _9314 = 0.0f;
      }
    }
    if (_9301 < _262) {
      _9320 = (_262 * _132) + _viewPos.x;
      _9321 = (_262 * _134) + _viewPos.z;
      _9325 = min((_distanceScale * _9301), _262);
      _9329 = (_9325 * _132) + _viewPos.x;
      _9330 = (_9325 * _134) + _viewPos.z;
      _9337 = _earthRadius + _viewPos.y;
      _9338 = _9337 + (_9325 * _133);
      _9344 = sqrt(((_9330 * _9330) + (_9329 * _9329)) + (_9338 * _9338));
      _9345 = _9329 / _9344;
      _9346 = _9338 / _9344;
      _9347 = _9330 / _9344;
      _9350 = dot(float3(_9345, _9346, _9347), float3(_132, _133, _134));
      _9352 = dot(float3(_132, _133, _134), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z));
      _9355 = _atmosphereThickness + -16.0f;
      _9357 = min(max(max((_9344 - _earthRadius), 0.01f), 16.0f), _9355);
      _9359 = _atmosphereThickness + -32.0f;
      _9365 = max(_9357, 0.0f);
      _9366 = _earthRadius * 2.0f;
      _9372 = (-0.0f - sqrt((_9365 + _9366) * _9365)) / (_9365 + _earthRadius);
      if (_9350 > _9372) {
        _9395 = ((exp2(log2(saturate((_9350 - _9372) / (1.0f - _9372))) * 0.2f) * 0.4921875f) + 0.50390625f);
      } else {
        _9395 = ((exp2(log2(saturate((_9372 - _9350) / (_9372 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
      }
      _9397 = (exp2(log2(saturate((_9357 + -16.0f) / _9359)) * 0.5f) * 0.96875f) + 0.015625f;
      _9402 = (1.0f - exp2(-1.1541561f - (dot(float3(_9345, _9346, _9347), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z)) * 4.039546f))) * 1.0280913f;
      // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
      _9405 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9397, _9395, _9402), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
      _9410 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9397, _9395, _9402), 0.0f);
      _9417 = (_9352 * _9352) + 1.0f;
      _9418 = _9417 * 0.059683103f;
      _9422 = _miePhaseConst * _miePhaseConst;
      _9437 = ((((1.0f - _9422) * 3.0f) / ((_9422 + 2.0f) * 2.0f)) * 0.07957747f) * (_9417 / exp2(log2((_9422 + 1.0f) - ((_9352 * 2.0f) * _miePhaseConst)) * 1.5f));
      // RenoDX: >>> [Patch: DawnDuskImprovements] [Version: 1.13.00]
      // Description: Initializes the companion from the exact adjacent native phase and overwrites it with the boosted-g formula only when Dawn/Dusk Improvements is enabled.
      float _rndx_sky_mie_phase_b_2 = _9437;
      [branch]
      if (DAWN_DUSK_IMPROVEMENTS == 1.f) {
        _rndx_sky_mie_phase_b_2 = ((((1.0f - (_boostedMieG * _boostedMieG)) * 3.0f) / (((_boostedMieG * _boostedMieG) + 2.0f) * 2.0f)) * 0.07957747f) * (_9417 / exp2(log2(((_boostedMieG * _boostedMieG) + 1.0f) - ((_9352 * 2.0f) * _boostedMieG)) * 1.5f));
      }
      // RenoDX: <<< [Patch: DawnDuskImprovements]
      // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
      _9442 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9397, _9395, _9402), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
      _9447 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9397, _9395, _9402), 0.0f);
      _9451 = _9337 + (_262 * _133);
      _9457 = sqrt(((_9321 * _9321) + (_9320 * _9320)) + (_9451 * _9451));
      _9458 = _9320 / _9457;
      _9459 = _9451 / _9457;
      _9460 = _9321 / _9457;
      _9463 = dot(float3(_9458, _9459, _9460), float3(_132, _133, _134));
      _9466 = min(max(max((_9457 - _earthRadius), 0.01f), 16.0f), _9355);
      _9473 = max(_9466, 0.0f);
      _9479 = (-0.0f - sqrt((_9473 + _9366) * _9473)) / (_9473 + _earthRadius);
      if (_9463 > _9479) {
        _9502 = ((exp2(log2(saturate((_9463 - _9479) / (1.0f - _9479))) * 0.2f) * 0.4921875f) + 0.50390625f);
      } else {
        _9502 = ((exp2(log2(saturate((_9479 - _9463) / (_9479 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
      }
      _9504 = (exp2(log2(saturate((_9466 + -16.0f) / _9359)) * 0.5f) * 0.96875f) + 0.015625f;
      _9509 = (1.0f - exp2(-1.1541561f - (dot(float3(_9458, _9459, _9460), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z)) * 4.039546f))) * 1.0280913f;
      // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
      _9510 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9504, _9502, _9509), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
      _9514 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9504, _9502, _9509), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
      _9524 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9504, _9502, _9509), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
      _9528 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9504, _9502, _9509), 0.0f);
      _9541 = dot(float3(_9329, _9338, _9330), float3(_132, _133, _134));
      _9542 = _9541 / _9344;
      _9543 = _9325 - _262;
      _9544 = _9543 * _132;
      _9545 = _9543 * _133;
      _9546 = _9543 * _134;
      _9552 = sqrt(((_9544 * _9544) + (_9545 * _9545)) + (_9546 * _9546));
      _9559 = sqrt((0.5f / _rayleighScaledHeight) * _9344);
      _9560 = sqrt((0.5f / _mieScaledHeight) * _9344);
      _9562 = (_9552 + _9541) / _9344;
      _9563 = _9559 * _9542;
      _9564 = _9562 * _9559;
      _9565 = _9560 * _9542;
      _9566 = _9562 * _9560;
      _9587 = (float)((int)((int)((int)(uint)((int)(_9563 > 0.0f))) - (int)((int)(uint)((int)(_9563 < 0.0f)))));
      _9588 = (float)((int)((int)((int)(uint)((int)(_9564 > 0.0f))) - (int)((int)(uint)((int)(_9564 < 0.0f)))));
      _9589 = (float)((int)((int)((int)(uint)((int)(_9565 > 0.0f))) - (int)((int)(uint)((int)(_9565 < 0.0f)))));
      _9590 = (float)((int)((int)((int)(uint)((int)(_9566 > 0.0f))) - (int)((int)(uint)((int)(_9566 < 0.0f)))));
      _9591 = _9563 * _9563;
      _9592 = _9565 * _9565;
      if (_9588 > _9587) {
        _9598 = exp2(_9591 * 1.442695f);
      } else {
        _9598 = 0.0f;
      }
      if (_9590 > _9589) {
        _9604 = exp2(_9592 * 1.442695f);
      } else {
        _9604 = 0.0f;
      }
      _9635 = -0.0f - _9552;
      _9641 = ((_9552 / (_9344 * 2.0f)) + _9542) * 1.442695f;
      _9648 = _9344 * 6.2831f;
      _9653 = _earthRadius - _9344;
      _9665 = (exp2((_9653 / _rayleighScaledHeight) * 1.442695f) * sqrt(_rayleighScaledHeight * _9648)) * (dot(float2((_9587 / (sqrt((_9591 * 1.52f) + 4.0f) + (abs(_9563) * 2.3193f))), (exp2(_9641 * (_9635 / _rayleighScaledHeight)) * (_9588 / (sqrt(((_9564 * _9564) * 1.52f) + 4.0f) + (abs(_9564) * 2.3193f))))), float2(1.0f, -1.0f)) + _9598);
      _9686 = ((((_mieAerosolDensity * 2e-05f) * (_mieAerosolAbsorption + 1.0f)) * sqrt(_mieScaledHeight * _9648)) * exp2((_9653 / _mieScaledHeight) * 1.442695f)) * (dot(float2((_9589 / (sqrt((_9592 * 1.52f) + 4.0f) + (abs(_9565) * 2.3193f))), (exp2(_9641 * (_9635 / _mieScaledHeight)) * (_9590 / (sqrt(((_9566 * _9566) * 1.52f) + 4.0f) + (abs(_9566) * 2.3193f))))), float2(1.0f, -1.0f)) + _9604);
      // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
      // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
      _9703 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 16) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_1)) * _9665) + _9686) * -1.442695f);
      _9704 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 8) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_2)) * _9665) + _9686) * -1.442695f);
      _9705 = exp2(((((((float)((uint)((uint)(_rayleighScatteringColor & 255)))) * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_3)) * _9665) + _9686) * -1.442695f);
      // RenoDX: <<< [Patch: SkySpectralOzone]
      _9725 = _9703;
      _9726 = _9704;
      _9727 = _9705;
      // RenoDX: >>> [Patch: DawnDuskImprovements] [Version: 1.13.00]
      // Description: Substitutes the boosted phase companion only in each positive sun single-scatter term; the second native phase occurrence in the subtracted occlusion term is intentionally preserved.
      _9728 = max(0.0f, (((((_rndx_sky_mie_phase_b_2 * _9410.x) + (_9405.x * _9418)) + _9442.x) + _9447.x) - (_9703 * ((((_9514.x * _9437) + (_9510.x * _9418)) + _9524.x) + _9528.x))));
      _9729 = max(0.0f, (((((_rndx_sky_mie_phase_b_2 * _9410.y) + (_9405.y * _9418)) + _9442.y) + _9447.y) - (_9704 * ((((_9514.y * _9437) + (_9510.y * _9418)) + _9524.y) + _9528.y))));
      _9730 = max(0.0f, (((((_rndx_sky_mie_phase_b_2 * _9410.z) + (_9405.z * _9418)) + _9442.z) + _9447.z) - (_9705 * ((((_9514.z * _9437) + (_9510.z * _9418)) + _9524.z) + _9528.z))));
      // RenoDX: <<< [Patch: DawnDuskImprovements]
    } else {
      _9725 = _9309;
      _9726 = _9310;
      _9727 = _9311;
      _9728 = _9312;
      _9729 = _9313;
      _9730 = _9314;
    }
    _9764 = ((_cloudScatteringCoefficient / _distanceScale) * (_9305 + _9304)) + (((_9303 * 2e-05f) * _mieAerosolDensity) * (_mieAerosolAbsorption + 1.0f));
    // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
    // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
    _9775 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 16) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_1)) * _9302) + _9764) * -1.442695f);
    _9776 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 8) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_2)) * _9302) + _9764) * -1.442695f);
    _9777 = exp2((_9764 + (((_ozoneRatio * SKY_OZONE_3) + (((float)((uint)((uint)(_rayleighScatteringColor & 255)))) * 1.9607843e-07f)) * _9302)) * -1.442695f);
    // RenoDX: <<< [Patch: SkySpectralOzone]
    _9784 = ((_9728 * _215) * _9775) + _9306;
    _9785 = ((_9729 * _215) * _9776) + _9307;
    _9786 = ((_9730 * _215) * _9777) + _9308;
    // RenoDX: >>> [Patch: SpectralAerialPerspective] [Version: 1.16.00]
    // Description: Carries the aerial LUT in-scatter term with the same per-wavelength segment
    //              transmittance and ambient weight the native combine applies above, identical to
    //              the aerial part of _9784/_9785/_9786, so the terminal write can select which
    //              matrix converts it. 2.04.00 folds the underwater light extinction into the sun
    //              ambient weight (_215 = atten * ambient7.y); the native product is used unchanged.
    float _rndx_ap_lut_x = ((_9728 * _215) * _9775);
    float _rndx_ap_lut_y = ((_9729 * _215) * _9776);
    float _rndx_ap_lut_z = ((_9730 * _215) * _9777);
    // RenoDX: <<< [Patch: SpectralAerialPerspective]
    _9787 = _9775 * _9725;
    _9788 = _9776 * _9726;
    _9789 = _9777 * _9727;
    _9824 = _viewPos.y + (_133 * _131);
    _9833 = (_waterDepthFieldSize.x + -1.0f) * 0.5f;
    _9836 = 1.0f - _waterDepthMinMax.z;
    if ((_9833 > -0.0f) && (_9836 < 0.0f)) {
      // [sem: _3__36__0__0__g_waterDepthBottom_sampleLod]
      _9843 = __3__36__0__0__g_waterDepthBottom.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(0.5f, 0.5f), 0.0f);
      _9855 = _waterDepthMinMax.y - _waterDepthMinMax.x;
      _9857 = (_viewPos.y + _waterDepthMinMax.z) - _waterDepthMinMax.x;
      if (((_waterDepthDetailFieldSize.x * 0.5f) > 0.0f) && ((_waterDepthDetailFieldSize.y * 0.5f) > 0.0f)) {
        _9867 = ((__3__36__0__0__g_waterDepthTopDetail.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(0.5f, 0.5f), 0.0f)).x);
      } else {
        _9867 = ((__3__36__0__0__g_waterDepthTop.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(0.5f, 0.5f), 0.0f)).x);
      }
      _9873 = select((_9867 < 1.0f), (_9857 - (_9867 * _9855)), -10000.0f);
      _9875 = select((_9843.x < 1.0f), (_9857 - (_9855 * _9843.x)), -10000.0f);
      if (!(_isAirPocketRendered == 0)) {
        // [sem: _3__36__0__0__g_airPocketDepthTop_sampleLod]
        _9882 = __3__36__0__0__g_airPocketDepthTop.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(0.5f, 0.5f), 0.0f);
        // [sem: _3__36__0__0__g_airPocketDepthBottom_sampleLod]
        _9885 = __3__36__0__0__g_airPocketDepthBottom.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(0.5f, 0.5f), 0.0f);
        _9891 = _airPocketDepthMinMax.y - _airPocketDepthMinMax.x;
        _9894 = (_airPocketDepthMinMax.z + _viewPos.y) - _airPocketDepthMinMax.x;
        _9903 = select((_9882.x < 1.0f), (_9894 - (_9891 * _9882.x)), -10000.0f);
        _9904 = select((_9885.x < 1.0f), (_9894 - (_9891 * _9885.x)), -10000.0f);
      } else {
        _9903 = -10000.0f;
        _9904 = -10000.0f;
      }
      if (((_viewPos.y >= _9875) && (_viewPos.y < _9873)) && ((_viewPos.y > _9903) || (_viewPos.y < _9904))) {
        _9917 = select((_9904 < _9875), 0.0f, 1.0f) * select((_9873 < _9903), 0.0f, 1.0f);
        _9930 = (_9917 * ((_9904 - _9873) + (select((_viewPos.y < _9903), 0.0f, 1.0f) * (_9873 - _9904)))) + _9873;
        _9938 = true;
        _9939 = ((_viewPos.y - _9930) - (((select((_9873 < _9904), 0.0f, 1.0f) * select((_9903 < _9873), 0.0f, 1.0f)) * (1.0f - _9917)) * (_9904 - _9930)));
      } else {
        _9938 = false;
        _9939 = 0.0f;
      }
    } else {
      _9938 = false;
      _9939 = 0.0f;
    }
    if (_9938) {
      _9941 = (_viewPos.x + (_132 * _131)) - _viewPos.x;
      _9943 = (_viewPos.z + (_134 * _131)) - _viewPos.z;
      _9944 = abs(_9941);
      _9946 = abs(_9943);
      if ((((_9944 - _9833) < 0.0f) && ((abs(_9824 - _viewPos.y) + _9836) < 0.0f)) && ((_9946 - _9833) < 0.0f)) {
        _9959 = _waterDepthFieldSize.w * _9943;
        _9960 = (_waterDepthFieldSize.z * _9941) + 0.5f;
        _9961 = _9959 + 0.5f;
        if (!((_9961 >= 1.0f) || ((_9961 <= 0.0f) || ((_9960 <= 0.0f) || (_9960 >= 1.0f))))) {
          _9970 = 0.5f - _9959;
          // [sem: _3__36__0__0__g_waterDepthBottom_sampleLod]
          _9973 = __3__36__0__0__g_waterDepthBottom.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_9960, _9970), 0.0f);
          _9985 = _waterDepthMinMax.y - _waterDepthMinMax.x;
          _9987 = (_viewPos.y + _waterDepthMinMax.z) - _waterDepthMinMax.x;
          if ((_9944 < (_waterDepthDetailFieldSize.x * 0.5f)) && (_9946 < (_waterDepthDetailFieldSize.y * 0.5f))) {
            _10003 = ((__3__36__0__0__g_waterDepthTopDetail.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_waterDepthDetailFieldSize.z * _9941) + 0.5f), (0.5f - (_waterDepthDetailFieldSize.w * _9943))), 0.0f)).x);
          } else {
            _10003 = ((__3__36__0__0__g_waterDepthTop.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_9960, _9970), 0.0f)).x);
          }
          _10009 = select((_10003 < 1.0f), (_9987 - (_10003 * _9985)), -10000.0f);
          _10011 = select((_9973.x < 1.0f), (_9987 - (_9985 * _9973.x)), -10000.0f);
          if (!(_isAirPocketRendered == 0)) {
            _10021 = (_airPocketDepthFieldSize.z * _9941) + 0.5f;
            _10022 = 0.5f - (_airPocketDepthFieldSize.w * _9943);
            // [sem: _3__36__0__0__g_airPocketDepthTop_sampleLod]
            _10025 = __3__36__0__0__g_airPocketDepthTop.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_10021, _10022), 0.0f);
            // [sem: _3__36__0__0__g_airPocketDepthBottom_sampleLod]
            _10028 = __3__36__0__0__g_airPocketDepthBottom.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_10021, _10022), 0.0f);
            _10034 = _airPocketDepthMinMax.y - _airPocketDepthMinMax.x;
            _10037 = (_airPocketDepthMinMax.z + _viewPos.y) - _airPocketDepthMinMax.x;
            _10046 = select((_10025.x < 1.0f), (_10037 - (_10034 * _10025.x)), -10000.0f);
            _10047 = select((_10028.x < 1.0f), (_10037 - (_10034 * _10028.x)), -10000.0f);
          } else {
            _10046 = -10000.0f;
            _10047 = -10000.0f;
          }
          if (((_9824 >= _10011) && (_9824 < _10009)) && ((_9824 > _10046) || (_9824 < _10047))) {
            _10060 = select((_10047 < _10011), 0.0f, 1.0f) * select((_10009 < _10046), 0.0f, 1.0f);
            _10073 = (_10060 * ((_10047 - _10009) + (select((_9824 < _10046), 0.0f, 1.0f) * (_10009 - _10047)))) + _10009;
            _10081 = true;
            _10082 = ((_9824 - _10073) - (((select((_10009 < _10047), 0.0f, 1.0f) * select((_10046 < _10009), 0.0f, 1.0f)) * (1.0f - _10060)) * (_10047 - _10073)));
          } else {
            _10081 = false;
            _10082 = 0.0f;
          }
        } else {
          _10081 = false;
          _10082 = 0.0f;
        }
      } else {
        _10081 = false;
        _10082 = 0.0f;
      }
      _10089 = saturate(max(0.0f, select(_10081, (-0.0f - _10082), ((_viewPos.y - _9824) - _9939))) * 2.0f);  // [sem: expr_sat]
      _10098 = (((1.0f - ((_10089 * _10089) * (3.0f - (_10089 * 2.0f)))) * 0.98f) + 0.02f);
    } else {
      _10098 = 1.0f;
    }
    _10103 = (((_9788 * 0.33951f) + (_9787 * 0.61312f)) + (_9789 * 0.04737f));
    _10104 = (((_9788 * 0.91636f) + (_9787 * 0.0702f)) + (_9789 * 0.01345f));
    _10105 = (((_9788 * 0.10958f) + (_9787 * 0.02062f)) + (_9789 * 0.8698f));
    // RenoDX: >>> [Patch: SpectralAerialPerspective] [Version: 1.16.00]
    // Description: Selects which matrix converts the aerial in-scatter written to the sky
    //              in-scatter target. The aerial LUT term is per-wavelength radiance at 680/550/440
    //              nm with no colour matrix applied yet, so it converts through
    //              SKY_SPECTRAL_TO_WORKING when enabled; its fused Mie share rides along, which the
    //              near-unit row sums keep within about one percent of the vanilla conversion. The
    //              ray-march accumulator (_9306/_9307/_9308) is already working-space colour and
    //              keeps the vanilla conversion the native code gives it. The adjacent extinction
    //              write below is a transmittance and stays vanilla in both states. Each Off arm is
    //              the complete native expression.
    _10106 = SPECTRAL_AERIAL_PERSPECTIVE
      ? (_10098 * (SKY_SPEC_DOT(0, _rndx_ap_lut_x, _rndx_ap_lut_y, _rndx_ap_lut_z) + SKY_VAN_DOT(0, _9306, _9307, _9308)))
      : (_10098 * (((_9785 * 0.33951f) + (_9784 * 0.61312f)) + (_9786 * 0.04737f)));
    _10107 = SPECTRAL_AERIAL_PERSPECTIVE
      ? (_10098 * (SKY_SPEC_DOT(1, _rndx_ap_lut_x, _rndx_ap_lut_y, _rndx_ap_lut_z) + SKY_VAN_DOT(1, _9306, _9307, _9308)))
      : (_10098 * (((_9785 * 0.91636f) + (_9784 * 0.0702f)) + (_9786 * 0.01345f)));
    _10108 = SPECTRAL_AERIAL_PERSPECTIVE
      ? (_10098 * (SKY_SPEC_DOT(2, _rndx_ap_lut_x, _rndx_ap_lut_y, _rndx_ap_lut_z) + SKY_VAN_DOT(2, _9306, _9307, _9308)))
      : (_10098 * (((_9785 * 0.10958f) + (_9784 * 0.02062f)) + (_9786 * 0.8698f)));
    // RenoDX: <<< [Patch: SpectralAerialPerspective]
  } else {
    _10103 = 1.0f;
    _10104 = 1.0f;
    _10105 = 1.0f;
    _10106 = 0.0f;
    _10107 = 0.0f;
    _10108 = 0.0f;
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
  float _viewSunDot = dot(float3(_132, _133, _134), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z));
  float3 _inscatterBias = InscatterColorBias(_viewSunDot, _dawnDuskFactor, float3(_10103, _10104, _10105));
  _10106 *= _inscatterBias.x;
  _10107 *= _inscatterBias.y;
  _10108 *= _inscatterBias.z;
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
    float _sky_ext_lum = dot(float3(_10103, _10104, _10105), float3(0.2126f, 0.7152f, 0.0722f));
    float _sky_max_insc = max(0.0f, 1.0f - _sky_ext_lum) * 500.0f;
    float _sky_insc_lum = dot(float3(_10106, _10107, _10108), float3(0.2126f, 0.7152f, 0.0722f));
    if (_sky_insc_lum > _sky_max_insc && _sky_insc_lum > 0.0001f) {
      float _sky_clamp_scale = _sky_max_insc / _sky_insc_lum;
      _10106 *= _sky_clamp_scale;
      _10107 *= _sky_clamp_scale;
      _10108 *= _sky_clamp_scale;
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
    _10106 *= _nightSkyAtten;
    _10107 *= _nightSkyAtten;
    _10108 *= _nightSkyAtten;
  }
  // RenoDX: <<< [Patch: NightSkyAttenuation]
  __3__38__0__1__g_texSkyInscatterUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = float4(_10106, _10107, _10108, _79.x);
  __3__38__0__1__g_texSkyExtinctionUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = float4(_10103, _10104, _10105, 0.0f);
}
