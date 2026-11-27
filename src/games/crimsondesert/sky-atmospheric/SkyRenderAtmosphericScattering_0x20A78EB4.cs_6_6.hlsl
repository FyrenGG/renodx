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
  int _56;
  int _60;
  uint _65;
  uint _66;
  float _67;
  float _68;
  float _72;
  float _73;
  float _79;
  float _84;
  float _85;
  float _86;
  float _88;
  float _89;
  float _90;
  float _91;
  float _93;
  float _94;
  float _95;
  float _96;
  float _98;
  float _99;
  float _100;
  float _101;
  float _103;
  float _104;
  float _105;
  float _106;
  float _122;
  float _123;
  float _124;
  float _125;
  float _131;
  float _132;
  float _133;
  float _134;
  int _136;
  float _139;
  float _147;
  bool _148;
  float _150;
  float _153;
  float _155;
  float _156;
  float _157;
  float _159;
  float _161;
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
  float _830;
  float _842;
  float _858;
  int _859;
  float _1014;
  float _1015;
  float _1137;
  float _1138;
  float _1139;
  float _1140;
  float _1141;
  float _1142;
  float _1143;
  float _1148;
  float _1149;
  float _1150;
  float _1151;
  float _1163;
  float _1164;
  float _1165;
  float _1166;
  float _1167;
  float _1168;
  float _1169;
  float _1194;
  float _1227;
  float _1235;
  float _1253;
  float _1257;
  float _1260;
  bool _1290;
  float _1367;
  float _1381;
  float _1382;
  float _1383;
  float _1446;
  float _1447;
  float _1448;
  float _1449;
  int _1450;
  float _1504;
  float _1505;
  float _1506;
  float _1507;
  int _1508;
  int _1509;
  float _1521;
  float _1568;
  float _1574;
  float _1768;
  float _1787;
  float _1797;
  float _1806;
  float _1807;
  float _1808;
  float _1809;
  int _1810;
  float _1968;
  float _1969;
  float _2091;
  float _2092;
  float _2093;
  float _2094;
  float _2095;
  float _2096;
  float _2097;
  float _2102;
  float _2103;
  float _2104;
  float _2105;
  float _2117;
  float _2118;
  float _2119;
  float _2120;
  float _2121;
  float _2122;
  float _2123;
  float _2148;
  float _2181;
  float _2189;
  float _2237;
  float _2248;
  float _2249;
  float _2250;
  float _2251;
  float _2255;
  float _2256;
  float _2257;
  float _2258;
  float _2266;
  float _2267;
  float _2268;
  float _2271;
  float _2272;
  float _2273;
  float _2274;
  float _2289;
  float _2290;
  float _2291;
  float _2358;
  float _2359;
  float _2360;
  float _2361;
  float _2362;
  float _2363;
  float _2364;
  float _2365;
  int _2366;
  float _2467;
  float _2477;
  float _2497;
  float _2498;
  float _2499;
  float _2500;
  float _2501;
  float _2502;
  float _2503;
  float _2504;
  float _2508;
  float _2509;
  float _2510;
  float _2511;
  float _2512;
  float _2513;
  float _2514;
  float _2515;
  float _2528;
  float _2529;
  float _2530;
  float _2531;
  float _2532;
  float _2533;
  float _2534;
  float _2535;
  float _2604;
  float _2605;
  float _2606;
  float _2628;
  float _2629;
  float _2630;
  float _2655;
  float _2656;
  float _2657;
  int _2701;
  float _2711;
  float _2712;
  int _2713;
  float _2778;
  float _2779;
  float _2783;
  float _2784;
  float _2814;
  int _2826;
  float _2827;
  float _2828;
  int _2829;
  float _2969;
  float _2970;
  bool _3000;
  float _3001;
  float _3002;
  float _3009;
  float _3010;
  int _3011;
  float _3015;
  float _3016;
  int _3017;
  float _3019;
  float _3020;
  int _3021;
  float _3034;
  float _3035;
  float _3036;
  float _3037;
  float _3038;
  float _3039;
  float _3040;
  float _3041;
  float _3042;
  int _3043;
  float _3271;
  float _3306;
  float _3307;
  float _3319;
  int _3320;
  float _3474;
  float _3475;
  float _3597;
  float _3598;
  float _3599;
  float _3600;
  float _3601;
  float _3602;
  float _3603;
  float _3608;
  float _3609;
  float _3610;
  float _3611;
  float _3623;
  float _3624;
  float _3625;
  float _3626;
  float _3627;
  float _3628;
  float _3629;
  float _3654;
  float _3687;
  float _3695;
  float _3744;
  float _3749;
  float _3753;
  float _3756;
  float _3776;
  float _3788;
  float _4001;
  float _4023;
  float _4035;
  float _4044;
  int _4045;
  float _4198;
  float _4199;
  float _4321;
  float _4322;
  float _4323;
  float _4324;
  float _4325;
  float _4326;
  float _4327;
  float _4332;
  float _4333;
  float _4334;
  float _4335;
  float _4347;
  float _4348;
  float _4349;
  float _4350;
  float _4351;
  float _4352;
  float _4353;
  float _4378;
  float _4411;
  float _4419;
  float _4469;
  float _4474;
  float _4478;
  float _4481;
  float _4660;
  float _4682;
  float _4692;
  float _4698;
  int _4699;
  float _4852;
  float _4853;
  float _4975;
  float _4976;
  float _4977;
  float _4978;
  float _4979;
  float _4980;
  float _4981;
  float _4986;
  float _4987;
  float _4988;
  float _4989;
  float _5001;
  float _5002;
  float _5003;
  float _5004;
  float _5005;
  float _5006;
  float _5007;
  float _5032;
  float _5065;
  float _5073;
  float _5123;
  float _5128;
  float _5132;
  float _5135;
  float _5142;
  float _5143;
  float _5188;
  float _5216;
  float _5217;
  float _5218;
  float _5230;
  float _5231;
  float _5232;
  float _5245;
  float _5246;
  float _5247;
  float _5567;
  float _5568;
  float _5569;
  float _5583;
  int _5584;
  int _5585;
  float _5586;
  float _5587;
  float _5588;
  float _5589;
  float _5590;
  float _5591;
  float _5592;
  float _5593;
  float _5594;
  float _5595;
  float _5596;
  int _5597;
  int _5598;
  float _5625;
  float _5637;
  float _5686;
  float _5793;
  float _5808;
  float _5809;
  float _5810;
  float _6016;
  float _6035;
  float _6047;
  float _6061;
  int _6062;
  float _6216;
  float _6217;
  float _6339;
  float _6340;
  float _6341;
  float _6342;
  float _6343;
  float _6344;
  float _6345;
  float _6350;
  float _6351;
  float _6352;
  float _6353;
  float _6365;
  float _6366;
  float _6367;
  float _6368;
  float _6369;
  float _6370;
  float _6371;
  float _6396;
  float _6429;
  float _6437;
  float _6485;
  float _6490;
  float _6494;
  float _6497;
  float _6574;
  float _6575;
  float _6576;
  float _6601;
  float _6602;
  float _6603;
  int _6648;
  float _6658;
  float _6659;
  int _6660;
  float _6725;
  float _6726;
  float _6730;
  float _6731;
  float _6761;
  int _6773;
  float _6774;
  float _6775;
  int _6776;
  float _6916;
  float _6917;
  bool _6947;
  float _6948;
  float _6949;
  float _6956;
  float _6957;
  int _6958;
  float _6962;
  float _6963;
  int _6964;
  float _6966;
  float _6967;
  int _6968;
  float _6993;
  float _6994;
  float _6995;
  float _6996;
  float _6997;
  float _6998;
  float _6999;
  float _7000;
  float _7001;
  int _7002;
  float _7230;
  float _7265;
  float _7266;
  float _7278;
  int _7279;
  float _7433;
  float _7434;
  float _7556;
  float _7557;
  float _7558;
  float _7559;
  float _7560;
  float _7561;
  float _7562;
  float _7567;
  float _7568;
  float _7569;
  float _7570;
  float _7582;
  float _7583;
  float _7584;
  float _7585;
  float _7586;
  float _7587;
  float _7588;
  float _7613;
  float _7646;
  float _7654;
  float _7703;
  float _7708;
  float _7712;
  float _7715;
  float _7735;
  float _7747;
  float _7960;
  float _7982;
  float _7994;
  float _8003;
  int _8004;
  float _8157;
  float _8158;
  float _8280;
  float _8281;
  float _8282;
  float _8283;
  float _8284;
  float _8285;
  float _8286;
  float _8291;
  float _8292;
  float _8293;
  float _8294;
  float _8306;
  float _8307;
  float _8308;
  float _8309;
  float _8310;
  float _8311;
  float _8312;
  float _8337;
  float _8370;
  float _8378;
  float _8428;
  float _8433;
  float _8437;
  float _8440;
  float _8619;
  float _8641;
  float _8651;
  int _8657;
  float _8658;
  float _8811;
  float _8812;
  float _8934;
  float _8935;
  float _8936;
  float _8937;
  float _8938;
  float _8939;
  float _8940;
  float _8945;
  float _8946;
  float _8947;
  float _8948;
  float _8960;
  float _8961;
  float _8962;
  float _8963;
  float _8964;
  float _8965;
  float _8966;
  float _8991;
  float _9024;
  float _9032;
  float _9082;
  float _9087;
  float _9091;
  float _9094;
  float _9101;
  float _9102;
  float _9147;
  float _9164;
  float _9412;
  float _9413;
  float _9414;
  float _9415;
  float _9416;
  float _9417;
  float _9418;
  float _9419;
  float _9420;
  float _9421;
  float _9422;
  float _9424;
  float _9425;
  float _9426;
  float _9427;
  float _9428;
  float _9429;
  float _9430;
  float _9431;
  float _9432;
  float _9433;
  float _9434;
  float _9506;
  float _9613;
  float _9708;
  float _9714;
  float _9836;
  float _9837;
  float _9838;
  float _9839;
  float _9840;
  float _9841;
  float _9842;
  float _9843;
  float _9844;
  float _9845;
  float _9846;
  float _9847;
  float _9848;
  float _9849;
  float _9930;
  float _10037;
  float _10133;
  float _10139;
  float _10260;
  float _10261;
  float _10262;
  float _10263;
  float _10264;
  float _10265;
  float _10402;
  float _10438;
  float _10439;
  bool _10473;
  float _10474;
  float _10538;
  float _10581;
  float _10582;
  bool _10616;
  float _10617;
  float _10633;
  float _10638;
  float _10639;
  float _10640;
  float _10641;
  float _10642;
  float _10643;
  float _185;
  float _187;
  float _190;
  float _192;
  float _193;
  float _196;
  float _203;
  float _208;
  float _210;
  float _215;
  float _217;
  float _218;
  float _219;
  float _220;
  float _222;
  float _223;
  float _230;
  float _232;
  float _240;
  float _241;
  float _242;
  float _258;
  float _260;
  float _261;
  float _262;
  int _265;
  int _269;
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
  int _475;
  int _479;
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
  float _649;
  float _650;
  float _654;
  float _655;
  float _656;
  int _658;
  int _659;
  float _662;
  float _663;
  float _665;
  float _666;
  float _671;
  float _672;
  float4 _678;
  int _685;
  int _689;
  int _693;
  float _697;
  float _698;
  float _699;
  float _701;
  float _702;
  float _703;
  float _704;
  float _708;
  float _710;
  float _715;
  float _717;
  float _718;
  float _719;
  float _720;
  float _721;
  float _723;
  float _725;
  float _727;
  float _736;
  float _742;
  float _748;
  float _750;
  float _751;
  float _752;
  float _757;
  float _759;
  float _761;
  float _762;
  float _763;
  float _764;
  float _766;
  float _793;
  float _795;
  float _799;
  float _800;
  float _802;
  float _812;
  float _819;
  float _831;
  bool _832;
  float _834;
  int _845;
  int _847;
  bool _848;
  int _852;
  bool _854;
  float _868;
  float _869;
  float _870;
  float _872;
  float _873;
  float _874;
  float _876;
  float _877;
  float _878;
  float _880;
  float _881;
  float _882;
  float _886;
  float _890;
  float _894;
  float _896;
  float _902;
  float _906;
  float _909;
  float _912;
  float _917;
  float _946;
  float _951;
  float _952;
  float _954;
  float _955;
  float _956;
  float _957;
  float _959;
  float _960;
  int _962;
  int _963;
  float _965;
  float _966;
  float _967;
  float _968;
  float _970;
  float _971;
  float _972;
  float _973;
  float _975;
  float _976;
  float _977;
  float _979;
  float _980;
  float _981;
  float _983;
  float _984;
  float _985;
  float _986;
  float _992;
  float _1016;
  float _1017;
  float _1025;
  float _1030;
  float _1034;
  float _1035;
  bool _1036;
  bool _1037;
  float _1041;
  float _1047;
  float _1050;
  float _1052;
  bool _1055;
  bool _1056;
  bool _1057;
  bool _1058;
  float _1068;
  float _1069;
  float _1080;
  float _1082;
  float _1083;
  float _1084;
  float _1089;
  float _1098;
  float _1101;
  float _1102;
  float _1103;
  float _1114;
  float _1116;
  float _1120;
  float _1127;
  float _1128;
  float _1129;
  float _1132;
  float _1135;
  float _1152;
  float _1153;
  float _1154;
  float _1172;
  float _1176;
  float _1199;
  bool _1202;
  bool _1203;
  bool _1204;
  bool _1205;
  float _1237;
  float _1243;
  int _1254;
  bool _1263;
  bool _1269;
  int _1271;
  uint _1274;
  float _1276;
  float _1299;
  float _1306;
  float _1307;
  float _1309;
  float _1310;
  float _1312;
  float _1313;
  float _1314;
  float _1315;
  float _1316;
  float _1319;
  float _1321;
  float _1322;
  float _1323;
  float _1326;
  float _1329;
  float _1337;
  float _1344;
  float4 _1376;
  float _1385;
  float _1386;
  float _1388;
  float _1389;
  float _1391;
  float _1393;
  float _1394;
  float _1395;
  float _1396;
  float _1397;
  float _1398;
  float _1400;
  float _1401;
  float _1402;
  float _1404;
  float _1405;
  float _1406;
  float _1408;
  float _1409;
  float _1410;
  float _1412;
  float _1413;
  float _1414;
  float _1418;
  float _1422;
  float _1426;
  float _1427;
  float _1428;
  bool _1439;
  float _1452;
  float _1453;
  float _1454;
  float _1455;
  float _1456;
  float _1457;
  float _1459;
  float _1460;
  float _1461;
  float _1463;
  float _1464;
  float _1465;
  float _1467;
  float _1468;
  float _1469;
  float _1471;
  float _1472;
  float _1473;
  float _1477;
  float _1481;
  float _1485;
  bool _1496;
  float _1523;
  float _1524;
  float _1525;
  float _1527;
  float _1528;
  float _1529;
  float _1531;
  float _1532;
  float _1533;
  float _1535;
  float _1536;
  float _1537;
  float _1541;
  float _1545;
  float _1549;
  float _1569;
  float _1576;
  float _1577;
  float _1578;
  float _1579;
  float _1580;
  float _1582;
  float _1584;
  float _1589;
  float _1590;
  float _1593;
  float _1594;
  float _1598;
  float _1599;
  float _1601;
  float _1602;
  float _1603;
  float _1604;
  float _1610;
  float _1616;
  float _1622;
  float _1624;
  float _1625;
  float _1626;
  float _1630;
  float _1631;
  float _1632;
  float _1634;
  float _1635;
  float _1636;
  float _1637;
  float _1638;
  float _1639;
  float _1640;
  float _1647;
  float _1648;
  float _1651;
  float _1654;
  float _1668;
  float _1670;
  float _1674;
  float _1675;
  float _1677;
  float _1687;
  float _1694;
  float _1699;
  float _1701;
  float _1702;
  float _1707;
  float _1716;
  float _1718;
  float _1719;
  float _1720;
  float _1722;
  float _1726;
  float _1727;
  float _1728;
  float _1736;
  float _1743;
  float _1744;
  float _1745;
  float _1769;
  float _1776;
  float _1789;
  float _1798;
  int _1802;
  bool _1804;
  float _1819;
  float _1820;
  float _1821;
  float _1823;
  float _1824;
  float _1825;
  float _1827;
  float _1828;
  float _1829;
  float _1831;
  float _1832;
  float _1833;
  float _1837;
  float _1841;
  float _1845;
  float _1847;
  float _1853;
  float _1857;
  float _1860;
  float _1863;
  float _1868;
  float _1897;
  float _1898;
  float _1899;
  float _1901;
  float _1902;
  float _1903;
  float _1904;
  float _1906;
  float _1907;
  float _1908;
  float _1909;
  int _1911;
  int _1912;
  float _1914;
  float _1915;
  float _1916;
  float _1917;
  float _1919;
  float _1920;
  float _1921;
  float _1922;
  float _1924;
  float _1925;
  float _1926;
  float _1927;
  float _1929;
  float _1930;
  float _1931;
  float _1933;
  float _1934;
  float _1935;
  float _1936;
  float _1938;
  float _1939;
  float _1940;
  float _1946;
  float _1970;
  float _1971;
  float _1979;
  float _1984;
  float _1988;
  float _1989;
  bool _1990;
  bool _1991;
  float _1995;
  float _2001;
  float _2004;
  float _2006;
  bool _2009;
  bool _2010;
  bool _2011;
  bool _2012;
  float _2022;
  float _2023;
  float _2034;
  float _2036;
  float _2037;
  float _2038;
  float _2043;
  float _2052;
  float _2055;
  float _2056;
  float _2057;
  float _2068;
  float _2070;
  float _2074;
  float _2081;
  float _2082;
  float _2083;
  float _2086;
  float _2089;
  float _2106;
  float _2107;
  float _2108;
  float _2126;
  float _2130;
  float _2153;
  bool _2156;
  bool _2157;
  bool _2158;
  bool _2159;
  float _2191;
  float _2197;
  float _2202;
  float _2209;
  float _2213;
  float _2239;
  int _2252;
  float _2261;
  float _2275;
  float _2284;
  float _2292;
  float _2293;
  float _2294;
  float _2297;
  float _2301;
  float _2303;
  float _2304;
  float _2305;
  float _2306;
  float _2307;
  float _2308;
  float _2309;
  float _2310;
  float _2312;
  float _2313;
  float _2336;
  float _2342;
  float _2344;
  int _2350;
  int _2352;
  float _2375;
  float _2376;
  float _2377;
  float _2379;
  float _2380;
  float _2381;
  float _2383;
  float _2384;
  float _2385;
  float _2387;
  float _2388;
  float _2389;
  float _2391;
  float _2392;
  float _2393;
  float _2394;
  float _2396;
  float _2398;
  float _2399;
  float _2401;
  float _2402;
  float _2403;
  float _2407;
  float _2411;
  float _2415;
  float _2417;
  float _2421;
  float _2422;
  float _2423;
  float _2424;
  float _2425;
  float _2426;
  float _2427;
  float _2438;
  float _2441;
  float _2442;
  float _2445;
  float _2447;
  float _2454;
  float _2464;
  float _2470;
  float _2478;
  int _2505;
  float _2518;
  float _2536;
  float _2538;
  float _2545;
  float _2546;
  float _2547;
  float _2548;
  float _2555;
  float _2561;
  float _2562;
  float _2568;
  float _2576;
  float _2577;
  float _2580;
  float _2581;
  bool _2582;
  float _2608;
  float _2615;
  float _2616;
  float _2618;
  float _2622;
  float _2625;
  float _2626;
  bool _2631;
  float _2640;
  float _2643;
  float _2649;
  float _2670;
  float _2671;
  float _2676;
  float _2678;
  float _2680;
  float _2686;
  float _2689;
  float _2690;
  float _2694;
  int _2705;
  float _2722;
  float _2723;
  float _2724;
  float _2726;
  float _2727;
  float _2728;
  float _2730;
  float _2731;
  float _2732;
  float _2734;
  float _2735;
  float _2736;
  float _2740;
  float _2744;
  float _2748;
  float2 _2772;
  int _2780;
  float _2793;
  float _2799;
  float _2834;
  float _2835;
  float _2836;
  float _2838;
  float _2839;
  float _2840;
  float _2842;
  float _2843;
  float _2844;
  float _2846;
  float _2847;
  float _2848;
  float _2852;
  float _2856;
  float _2860;
  float _2863;
  float _2866;
  float _2869;
  float _2870;
  float _2876;
  float _2882;
  float _2897;
  float _2898;
  float _2899;
  float _2903;
  float _2904;
  float _2905;
  float _2909;
  float _2910;
  float _2911;
  float _2922;
  float _2923;
  float _2927;
  float _2928;
  float _2930;
  int _2932;
  float _2935;
  float _2936;
  float _2941;
  float _2946;
  float _2947;
  float _2948;
  float _2950;
  float _2971;
  float _2974;
  float _2975;
  float _2976;
  float _2979;
  float _2984;
  float _2987;
  float _2990;
  float _2994;
  float _2997;
  int _3012;
  float _3022;
  float _3026;
  int _3047;
  float _3048;
  float _3052;
  float _3056;
  float _3057;
  float _3058;
  float _3060;
  float _3061;
  float _3062;
  float _3063;
  float _3067;
  float _3069;
  float _3073;
  float _3077;
  float _3078;
  bool _3079;
  float _3093;
  float _3095;
  float _3097;
  float _3098;
  float _3099;
  float _3100;
  float _3101;
  float _3102;
  float _3103;
  float _3109;
  float _3116;
  float _3122;
  float _3124;
  float _3125;
  float _3126;
  float _3130;
  float _3131;
  float _3132;
  float _3134;
  float _3135;
  float _3137;
  float _3138;
  float _3139;
  float _3140;
  float _3141;
  float _3148;
  float _3149;
  float _3152;
  float _3155;
  float _3169;
  float _3171;
  float _3175;
  float _3176;
  float _3178;
  float _3188;
  float _3195;
  float _3200;
  float _3202;
  float _3203;
  float _3208;
  float _3217;
  float _3219;
  float _3220;
  float _3221;
  float _3223;
  float _3227;
  float _3228;
  float _3229;
  float _3237;
  float _3245;
  float _3246;
  float _3247;
  float _3248;
  float _3274;
  float _3275;
  float _3280;
  float _3285;
  float _3290;
  int _3309;
  int _3311;
  int _3315;
  bool _3317;
  float _3329;
  float _3330;
  float _3331;
  float _3333;
  float _3334;
  float _3335;
  float _3337;
  float _3338;
  float _3339;
  float _3341;
  float _3342;
  float _3343;
  float _3347;
  float _3351;
  float _3355;
  float _3357;
  float _3363;
  float _3367;
  float _3370;
  float _3373;
  float _3378;
  float _3407;
  float _3408;
  float _3409;
  float _3411;
  float _3412;
  float _3413;
  float _3414;
  float _3416;
  float _3417;
  float _3418;
  float _3419;
  int _3421;
  int _3422;
  float _3424;
  float _3425;
  float _3426;
  float _3427;
  float _3429;
  float _3430;
  float _3431;
  float _3432;
  float _3434;
  float _3435;
  float _3436;
  float _3437;
  float _3439;
  float _3440;
  float _3441;
  float _3443;
  float _3444;
  float _3445;
  float _3446;
  float _3452;
  float _3476;
  float _3477;
  float _3485;
  float _3490;
  float _3494;
  float _3495;
  bool _3496;
  bool _3497;
  float _3501;
  float _3507;
  float _3510;
  float _3512;
  bool _3515;
  bool _3516;
  bool _3517;
  bool _3518;
  float _3528;
  float _3529;
  float _3540;
  float _3542;
  float _3543;
  float _3544;
  float _3549;
  float _3558;
  float _3561;
  float _3562;
  float _3563;
  float _3574;
  float _3576;
  float _3580;
  float _3587;
  float _3588;
  float _3589;
  float _3592;
  float _3595;
  float _3612;
  float _3613;
  float _3614;
  float _3632;
  float _3636;
  float _3659;
  bool _3662;
  bool _3663;
  bool _3664;
  bool _3665;
  float _3697;
  float _3703;
  float _3708;
  float _3716;
  float _3720;
  int _3750;
  float _3758;
  float _3762;
  float _3763;
  float _3777;
  float _3778;
  float _3779;
  float _3780;
  float _3781;
  float _3782;
  float _3783;
  float _3784;
  int _3785;
  float _3790;
  int _3794;
  float _3798;
  float _3799;
  float4 _3807;
  int _3811;
  float _3812;
  float _3813;
  float _3814;
  float _3815;
  float _3819;
  float _3824;
  float _3826;
  float _3828;
  float _3829;
  float _3830;
  float _3831;
  float _3832;
  float _3833;
  float _3834;
  float _3835;
  float _3837;
  float _3843;
  float _3849;
  float _3855;
  float _3857;
  float _3858;
  float _3859;
  float _3863;
  float _3864;
  float _3865;
  float _3867;
  float _3868;
  float _3869;
  float _3870;
  float _3871;
  float _3872;
  float _3873;
  float _3880;
  float _3881;
  float _3884;
  float _3887;
  float _3901;
  float _3903;
  float _3907;
  float _3908;
  float _3910;
  float _3920;
  float _3927;
  float _3932;
  float _3934;
  float _3935;
  float _3940;
  float _3949;
  float _3951;
  float _3952;
  float _3953;
  float _3955;
  float _3959;
  float _3960;
  float _3961;
  float _3969;
  float _3976;
  float _3977;
  float _3978;
  float _4004;
  float _4005;
  float _4012;
  float _4024;
  bool _4025;
  float _4027;
  int _4037;
  bool _4039;
  bool _4042;
  float _4053;
  float _4054;
  float _4055;
  float _4057;
  float _4058;
  float _4059;
  float _4061;
  float _4062;
  float _4063;
  float _4065;
  float _4066;
  float _4067;
  float _4071;
  float _4075;
  float _4079;
  float _4081;
  float _4087;
  float _4091;
  float _4094;
  float _4097;
  float _4102;
  float _4131;
  float _4132;
  float _4133;
  float _4135;
  float _4136;
  float _4137;
  float _4138;
  float _4140;
  float _4141;
  float _4142;
  float _4143;
  int _4145;
  int _4146;
  float _4148;
  float _4149;
  float _4150;
  float _4151;
  float _4153;
  float _4154;
  float _4155;
  float _4156;
  float _4158;
  float _4159;
  float _4160;
  float _4161;
  float _4163;
  float _4164;
  float _4165;
  float _4167;
  float _4168;
  float _4169;
  float _4170;
  float _4176;
  float _4200;
  float _4201;
  float _4209;
  float _4214;
  float _4218;
  float _4219;
  bool _4220;
  bool _4221;
  float _4225;
  float _4231;
  float _4234;
  float _4236;
  bool _4239;
  bool _4240;
  bool _4241;
  bool _4242;
  float _4252;
  float _4253;
  float _4264;
  float _4266;
  float _4267;
  float _4268;
  float _4273;
  float _4282;
  float _4285;
  float _4286;
  float _4287;
  float _4298;
  float _4300;
  float _4304;
  float _4311;
  float _4312;
  float _4313;
  float _4316;
  float _4319;
  float _4336;
  float _4337;
  float _4338;
  float _4356;
  float _4360;
  float _4383;
  bool _4386;
  bool _4387;
  bool _4388;
  bool _4389;
  float _4421;
  float _4427;
  float _4432;
  float _4441;
  float _4445;
  int _4475;
  float _4484;
  float _4485;
  float _4486;
  float _4490;
  float _4495;
  float _4502;
  float _4508;
  float _4514;
  float _4516;
  float _4517;
  float _4518;
  float _4522;
  float _4523;
  float _4524;
  float _4526;
  float _4527;
  float _4528;
  float _4529;
  float _4530;
  float _4531;
  float _4532;
  float _4539;
  float _4540;
  float _4543;
  float _4546;
  float _4560;
  float _4562;
  float _4566;
  float _4567;
  float _4569;
  float _4579;
  float _4586;
  float _4591;
  float _4593;
  float _4594;
  float _4599;
  float _4608;
  float _4610;
  float _4611;
  float _4612;
  float _4614;
  float _4618;
  float _4619;
  float _4620;
  float _4628;
  float _4635;
  float _4636;
  float _4637;
  float _4663;
  float _4664;
  float _4671;
  float _4684;
  bool _4696;
  float _4707;
  float _4708;
  float _4709;
  float _4711;
  float _4712;
  float _4713;
  float _4715;
  float _4716;
  float _4717;
  float _4719;
  float _4720;
  float _4721;
  float _4725;
  float _4729;
  float _4733;
  float _4735;
  float _4741;
  float _4745;
  float _4748;
  float _4751;
  float _4756;
  float _4785;
  float _4786;
  float _4787;
  float _4789;
  float _4790;
  float _4791;
  float _4792;
  float _4794;
  float _4795;
  float _4796;
  float _4797;
  int _4799;
  int _4800;
  float _4802;
  float _4803;
  float _4804;
  float _4805;
  float _4807;
  float _4808;
  float _4809;
  float _4810;
  float _4812;
  float _4813;
  float _4814;
  float _4815;
  float _4817;
  float _4818;
  float _4819;
  float _4821;
  float _4822;
  float _4823;
  float _4824;
  float _4830;
  float _4854;
  float _4855;
  float _4863;
  float _4868;
  float _4872;
  float _4873;
  bool _4874;
  bool _4875;
  float _4879;
  float _4885;
  float _4888;
  float _4890;
  bool _4893;
  bool _4894;
  bool _4895;
  bool _4896;
  float _4906;
  float _4907;
  float _4918;
  float _4920;
  float _4921;
  float _4922;
  float _4927;
  float _4936;
  float _4939;
  float _4940;
  float _4941;
  float _4952;
  float _4954;
  float _4958;
  float _4965;
  float _4966;
  float _4967;
  float _4970;
  float _4973;
  float _4990;
  float _4991;
  float _4992;
  float _5010;
  float _5014;
  float _5037;
  bool _5040;
  bool _5041;
  bool _5042;
  bool _5043;
  float _5075;
  float _5081;
  float _5086;
  float _5095;
  float _5099;
  int _5129;
  float _5144;
  float _5145;
  float _5148;
  float _5156;
  float _5158;
  float _5165;
  float2 _5193;
  float _5197;
  float _5198;
  float _5199;
  bool _5203;
  float _5205;
  float _5219;
  float _5225;
  float _5234;
  float _5252;
  float _5257;
  float _5258;
  float _5259;
  float _5260;
  float _5261;
  float _5262;
  int _5266;
  float _5269;
  float _5272;
  float _5274;
  float _5278;
  float _5279;
  float _5281;
  float _5282;
  float _5283;
  float _5285;
  float _5290;
  float _5291;
  float _5292;
  float _5294;
  float _5295;
  float _5296;
  float _5298;
  float _5299;
  float _5301;
  float _5302;
  float _5307;
  float _5308;
  float _5309;
  float _5322;
  float _5323;
  float _5324;
  float _5325;
  float _5326;
  float _5327;
  float _5328;
  float _5329;
  float _5330;
  float _5331;
  float _5338;
  float _5342;
  float _5344;
  float _5346;
  float _5353;
  float _5354;
  float _5368;
  float _5369;
  float _5370;
  float _5373;
  float _5383;
  float _5391;
  float _5394;
  float _5397;
  float _5400;
  float _5417;
  float _5418;
  float _5419;
  float _5430;
  float _5439;
  float _5440;
  float _5441;
  float _5460;
  float _5483;
  float _5491;
  float _5499;
  float _5502;
  float _5503;
  float _5504;
  float _5518;
  float _5522;
  float _5529;
  float _5530;
  float _5531;
  float _5550;
  float _5570;
  uint _5599;
  float _5607;
  float _5610;
  float _5612;
  float _5613;
  float _5617;
  float _5629;
  float _5642;
  float _5643;
  float _5644;
  float _5646;
  float _5647;
  float _5648;
  float _5649;
  float _5653;
  float _5654;
  float _5657;
  float _5658;
  float4 _5662;
  float _5671;
  float _5674;
  float _5678;
  float _5687;
  float _5688;
  float _5690;
  float _5691;
  float _5716;
  int _5719;
  float _5728;
  float _5731;
  float _5732;
  float _5733;
  float _5735;
  float _5736;
  float _5738;
  float _5739;
  float _5740;
  float _5741;
  float _5742;
  float _5745;
  float _5747;
  float _5748;
  float _5749;
  float _5752;
  float _5755;
  float _5763;
  float _5770;
  float4 _5803;
  float _5812;
  float _5813;
  float _5814;
  float _5815;
  float _5816;
  float _5818;
  float _5820;
  float _5825;
  float _5826;
  float _5828;
  float _5829;
  float _5830;
  float _5831;
  float _5834;
  float _5835;
  float _5837;
  float _5841;
  float _5842;
  float _5844;
  float _5846;
  float _5847;
  float _5848;
  float _5849;
  float _5850;
  float _5851;
  float _5853;
  float _5854;
  float _5861;
  float _5868;
  float _5873;
  float _5875;
  float _5876;
  float _5877;
  float _5881;
  float _5882;
  float _5883;
  float _5885;
  float _5886;
  float _5887;
  float _5888;
  float _5889;
  float _5896;
  float _5897;
  float _5900;
  float _5903;
  float _5917;
  float _5919;
  float _5923;
  float _5924;
  float _5925;
  float _5935;
  float _5942;
  float _5947;
  float _5949;
  float _5950;
  float _5955;
  float _5964;
  float _5966;
  float _5967;
  float _5968;
  float _5970;
  float _5974;
  float _5975;
  float _5976;
  float _5984;
  float _5991;
  float _5992;
  float _5993;
  float _6017;
  float _6024;
  float _6036;
  float _6039;
  int _6050;
  int _6052;
  int _6057;
  bool _6059;
  float _6071;
  float _6072;
  float _6073;
  float _6075;
  float _6076;
  float _6077;
  float _6079;
  float _6080;
  float _6081;
  float _6083;
  float _6084;
  float _6085;
  float _6089;
  float _6093;
  float _6097;
  float _6099;
  float _6105;
  float _6109;
  float _6112;
  float _6115;
  float _6120;
  float _6149;
  float _6150;
  float _6151;
  float _6153;
  float _6154;
  float _6155;
  float _6156;
  float _6158;
  float _6159;
  float _6160;
  float _6161;
  int _6163;
  int _6164;
  float _6166;
  float _6167;
  float _6168;
  float _6169;
  float _6171;
  float _6172;
  float _6173;
  float _6174;
  float _6176;
  float _6177;
  float _6178;
  float _6179;
  float _6181;
  float _6182;
  float _6183;
  float _6185;
  float _6186;
  float _6187;
  float _6188;
  float _6194;
  float _6218;
  float _6219;
  float _6227;
  float _6232;
  float _6236;
  float _6237;
  bool _6238;
  bool _6239;
  float _6243;
  float _6249;
  float _6252;
  float _6254;
  bool _6257;
  bool _6258;
  bool _6259;
  bool _6260;
  float _6270;
  float _6271;
  float _6282;
  float _6284;
  float _6285;
  float _6286;
  float _6291;
  float _6300;
  float _6303;
  float _6304;
  float _6305;
  float _6316;
  float _6318;
  float _6322;
  float _6329;
  float _6330;
  float _6331;
  float _6334;
  float _6337;
  float _6354;
  float _6355;
  float _6356;
  float _6374;
  float _6378;
  float _6401;
  bool _6404;
  bool _6405;
  bool _6406;
  bool _6407;
  float _6439;
  float _6445;
  float _6450;
  float _6457;
  float _6461;
  int _6491;
  float _6500;
  float _6501;
  float _6504;
  float _6508;
  float _6510;
  float _6511;
  float _6512;
  float _6513;
  float _6514;
  float _6515;
  float _6536;
  float _6542;
  float _6544;
  float _6549;
  float _6552;
  float _6557;
  float _6561;
  float _6562;
  float _6564;
  float _6568;
  float _6571;
  float _6572;
  bool _6577;
  float _6586;
  float _6589;
  float _6595;
  float _6616;
  float _6617;
  float _6618;
  float _6623;
  float _6625;
  float _6627;
  float _6633;
  float _6636;
  float _6637;
  float _6641;
  int _6652;
  float _6669;
  float _6670;
  float _6671;
  float _6673;
  float _6674;
  float _6675;
  float _6677;
  float _6678;
  float _6679;
  float _6681;
  float _6682;
  float _6683;
  float _6687;
  float _6691;
  float _6695;
  float2 _6719;
  int _6727;
  float _6740;
  float _6746;
  float _6781;
  float _6782;
  float _6783;
  float _6785;
  float _6786;
  float _6787;
  float _6789;
  float _6790;
  float _6791;
  float _6793;
  float _6794;
  float _6795;
  float _6799;
  float _6803;
  float _6807;
  float _6810;
  float _6813;
  float _6816;
  float _6817;
  float _6823;
  float _6829;
  float _6844;
  float _6845;
  float _6846;
  float _6850;
  float _6851;
  float _6852;
  float _6856;
  float _6857;
  float _6858;
  float _6869;
  float _6870;
  float _6874;
  float _6875;
  float _6877;
  int _6879;
  float _6882;
  float _6883;
  float _6888;
  float _6893;
  float _6894;
  float _6895;
  float _6897;
  float _6918;
  float _6921;
  float _6922;
  float _6923;
  float _6926;
  float _6931;
  float _6934;
  float _6937;
  float _6941;
  float _6944;
  int _6959;
  float _6969;
  float _6973;
  float _6980;
  float _6981;
  int _7006;
  float _7007;
  float _7011;
  float _7015;
  float _7016;
  float _7017;
  float _7019;
  float _7020;
  float _7021;
  float _7022;
  float _7026;
  float _7028;
  float _7032;
  float _7036;
  float _7037;
  bool _7038;
  float _7052;
  float _7054;
  float _7056;
  float _7057;
  float _7058;
  float _7059;
  float _7060;
  float _7061;
  float _7062;
  float _7068;
  float _7075;
  float _7081;
  float _7083;
  float _7084;
  float _7085;
  float _7089;
  float _7090;
  float _7091;
  float _7093;
  float _7094;
  float _7096;
  float _7097;
  float _7098;
  float _7099;
  float _7100;
  float _7107;
  float _7108;
  float _7111;
  float _7114;
  float _7128;
  float _7130;
  float _7134;
  float _7135;
  float _7137;
  float _7147;
  float _7154;
  float _7159;
  float _7161;
  float _7162;
  float _7167;
  float _7176;
  float _7178;
  float _7179;
  float _7180;
  float _7182;
  float _7186;
  float _7187;
  float _7188;
  float _7196;
  float _7204;
  float _7205;
  float _7206;
  float _7207;
  float _7233;
  float _7234;
  float _7239;
  float _7244;
  float _7249;
  int _7268;
  int _7270;
  int _7274;
  bool _7276;
  float _7288;
  float _7289;
  float _7290;
  float _7292;
  float _7293;
  float _7294;
  float _7296;
  float _7297;
  float _7298;
  float _7300;
  float _7301;
  float _7302;
  float _7306;
  float _7310;
  float _7314;
  float _7316;
  float _7322;
  float _7326;
  float _7329;
  float _7332;
  float _7337;
  float _7366;
  float _7367;
  float _7368;
  float _7370;
  float _7371;
  float _7372;
  float _7373;
  float _7375;
  float _7376;
  float _7377;
  float _7378;
  int _7380;
  int _7381;
  float _7383;
  float _7384;
  float _7385;
  float _7386;
  float _7388;
  float _7389;
  float _7390;
  float _7391;
  float _7393;
  float _7394;
  float _7395;
  float _7396;
  float _7398;
  float _7399;
  float _7400;
  float _7402;
  float _7403;
  float _7404;
  float _7405;
  float _7411;
  float _7435;
  float _7436;
  float _7444;
  float _7449;
  float _7453;
  float _7454;
  bool _7455;
  bool _7456;
  float _7460;
  float _7466;
  float _7469;
  float _7471;
  bool _7474;
  bool _7475;
  bool _7476;
  bool _7477;
  float _7487;
  float _7488;
  float _7499;
  float _7501;
  float _7502;
  float _7503;
  float _7508;
  float _7517;
  float _7520;
  float _7521;
  float _7522;
  float _7533;
  float _7535;
  float _7539;
  float _7546;
  float _7547;
  float _7548;
  float _7551;
  float _7554;
  float _7571;
  float _7572;
  float _7573;
  float _7591;
  float _7595;
  float _7618;
  bool _7621;
  bool _7622;
  bool _7623;
  bool _7624;
  float _7656;
  float _7662;
  float _7667;
  float _7675;
  float _7679;
  int _7709;
  float _7717;
  float _7721;
  float _7722;
  float _7736;
  float _7737;
  float _7738;
  float _7739;
  float _7740;
  float _7741;
  float _7742;
  float _7743;
  int _7744;
  float _7749;
  int _7753;
  float _7757;
  float _7758;
  float4 _7766;
  int _7770;
  float _7771;
  float _7772;
  float _7773;
  float _7774;
  float _7778;
  float _7783;
  float _7785;
  float _7787;
  float _7788;
  float _7789;
  float _7790;
  float _7791;
  float _7792;
  float _7793;
  float _7794;
  float _7796;
  float _7802;
  float _7808;
  float _7814;
  float _7816;
  float _7817;
  float _7818;
  float _7822;
  float _7823;
  float _7824;
  float _7826;
  float _7827;
  float _7828;
  float _7829;
  float _7830;
  float _7831;
  float _7832;
  float _7839;
  float _7840;
  float _7843;
  float _7846;
  float _7860;
  float _7862;
  float _7866;
  float _7867;
  float _7869;
  float _7879;
  float _7886;
  float _7891;
  float _7893;
  float _7894;
  float _7899;
  float _7908;
  float _7910;
  float _7911;
  float _7912;
  float _7914;
  float _7918;
  float _7919;
  float _7920;
  float _7928;
  float _7935;
  float _7936;
  float _7937;
  float _7963;
  float _7964;
  float _7971;
  float _7983;
  bool _7984;
  float _7986;
  int _7996;
  bool _7998;
  bool _8001;
  float _8012;
  float _8013;
  float _8014;
  float _8016;
  float _8017;
  float _8018;
  float _8020;
  float _8021;
  float _8022;
  float _8024;
  float _8025;
  float _8026;
  float _8030;
  float _8034;
  float _8038;
  float _8040;
  float _8046;
  float _8050;
  float _8053;
  float _8056;
  float _8061;
  float _8090;
  float _8091;
  float _8092;
  float _8094;
  float _8095;
  float _8096;
  float _8097;
  float _8099;
  float _8100;
  float _8101;
  float _8102;
  int _8104;
  int _8105;
  float _8107;
  float _8108;
  float _8109;
  float _8110;
  float _8112;
  float _8113;
  float _8114;
  float _8115;
  float _8117;
  float _8118;
  float _8119;
  float _8120;
  float _8122;
  float _8123;
  float _8124;
  float _8126;
  float _8127;
  float _8128;
  float _8129;
  float _8135;
  float _8159;
  float _8160;
  float _8168;
  float _8173;
  float _8177;
  float _8178;
  bool _8179;
  bool _8180;
  float _8184;
  float _8190;
  float _8193;
  float _8195;
  bool _8198;
  bool _8199;
  bool _8200;
  bool _8201;
  float _8211;
  float _8212;
  float _8223;
  float _8225;
  float _8226;
  float _8227;
  float _8232;
  float _8241;
  float _8244;
  float _8245;
  float _8246;
  float _8257;
  float _8259;
  float _8263;
  float _8270;
  float _8271;
  float _8272;
  float _8275;
  float _8278;
  float _8295;
  float _8296;
  float _8297;
  float _8315;
  float _8319;
  float _8342;
  bool _8345;
  bool _8346;
  bool _8347;
  bool _8348;
  float _8380;
  float _8386;
  float _8391;
  float _8400;
  float _8404;
  int _8434;
  float _8443;
  float _8444;
  float _8445;
  float _8449;
  float _8454;
  float _8461;
  float _8467;
  float _8473;
  float _8475;
  float _8476;
  float _8477;
  float _8481;
  float _8482;
  float _8483;
  float _8485;
  float _8486;
  float _8487;
  float _8488;
  float _8489;
  float _8490;
  float _8491;
  float _8498;
  float _8499;
  float _8502;
  float _8505;
  float _8519;
  float _8521;
  float _8525;
  float _8526;
  float _8528;
  float _8538;
  float _8545;
  float _8550;
  float _8552;
  float _8553;
  float _8558;
  float _8567;
  float _8569;
  float _8570;
  float _8571;
  float _8573;
  float _8577;
  float _8578;
  float _8579;
  float _8587;
  float _8594;
  float _8595;
  float _8596;
  float _8622;
  float _8623;
  float _8630;
  float _8643;
  bool _8655;
  float _8666;
  float _8667;
  float _8668;
  float _8670;
  float _8671;
  float _8672;
  float _8674;
  float _8675;
  float _8676;
  float _8678;
  float _8679;
  float _8680;
  float _8684;
  float _8688;
  float _8692;
  float _8694;
  float _8700;
  float _8704;
  float _8707;
  float _8710;
  float _8715;
  float _8744;
  float _8745;
  float _8746;
  float _8748;
  float _8749;
  float _8750;
  float _8751;
  float _8753;
  float _8754;
  float _8755;
  float _8756;
  int _8758;
  int _8759;
  float _8761;
  float _8762;
  float _8763;
  float _8764;
  float _8766;
  float _8767;
  float _8768;
  float _8769;
  float _8771;
  float _8772;
  float _8773;
  float _8774;
  float _8776;
  float _8777;
  float _8778;
  float _8780;
  float _8781;
  float _8782;
  float _8783;
  float _8789;
  float _8813;
  float _8814;
  float _8822;
  float _8827;
  float _8831;
  float _8832;
  bool _8833;
  bool _8834;
  float _8838;
  float _8844;
  float _8847;
  float _8849;
  bool _8852;
  bool _8853;
  bool _8854;
  bool _8855;
  float _8865;
  float _8866;
  float _8877;
  float _8879;
  float _8880;
  float _8881;
  float _8886;
  float _8895;
  float _8898;
  float _8899;
  float _8900;
  float _8911;
  float _8913;
  float _8917;
  float _8924;
  float _8925;
  float _8926;
  float _8929;
  float _8932;
  float _8949;
  float _8950;
  float _8951;
  float _8969;
  float _8973;
  float _8996;
  bool _8999;
  bool _9000;
  bool _9001;
  bool _9002;
  float _9034;
  float _9040;
  float _9045;
  float _9054;
  float _9058;
  int _9088;
  float _9103;
  float _9104;
  float _9107;
  float _9115;
  float _9117;
  float _9124;
  float2 _9152;
  float _9156;
  float _9157;
  float _9158;
  float _9173;
  float _9174;
  float _9175;
  float _9176;
  float _9177;
  float _9178;
  int _9182;
  float _9185;
  float _9188;
  float _9190;
  float _9194;
  float _9195;
  float _9197;
  float _9198;
  float _9201;
  float _9206;
  float _9207;
  float _9208;
  float _9210;
  float _9212;
  float _9214;
  float _9217;
  float _9223;
  float _9224;
  float _9225;
  float _9238;
  float _9239;
  float _9240;
  float _9241;
  float _9242;
  float _9243;
  float _9244;
  float _9256;
  float _9260;
  float _9264;
  float _9265;
  float _9279;
  float _9280;
  float _9281;
  float _9284;
  float _9293;
  float _9300;
  float _9301;
  float _9303;
  float _9305;
  float _9313;
  float _9317;
  float _9325;
  float _9326;
  float _9327;
  float _9338;
  float _9347;
  float _9348;
  float _9349;
  float _9365;
  float _9366;
  float _9367;
  float _9368;
  float _9373;
  float _9383;
  float _9440;
  float _9441;
  float _9442;
  float _9444;
  float _9445;
  float _9446;
  float _9448;
  float _9449;
  float _9455;
  float _9456;
  float _9457;
  float _9458;
  float _9461;
  float _9463;
  float _9465;
  float _9466;
  float _9468;
  float _9470;
  float _9476;
  float _9477;
  float _9483;
  float _9508;
  float _9513;
  float4 _9516;
  float4 _9521;
  float _9526;
  float _9528;
  float _9529;
  float _9533;
  float _9548;
  float4 _9553;
  float4 _9558;
  float _9562;
  float _9568;
  float _9569;
  float _9570;
  float _9571;
  float _9574;
  float _9577;
  float _9584;
  float _9590;
  float _9615;
  float _9620;
  float4 _9621;
  float4 _9625;
  float4 _9635;
  float4 _9639;
  float _9652;
  float _9653;
  float _9654;
  float _9655;
  float _9656;
  float _9662;
  float _9663;
  float _9664;
  float _9669;
  float _9670;
  float _9672;
  float _9673;
  float _9674;
  float _9675;
  float _9676;
  float _9697;
  float _9698;
  float _9699;
  float _9700;
  float _9701;
  float _9702;
  float _9745;
  float _9751;
  float _9758;
  float _9763;
  float _9775;
  int _9777;
  float _9789;
  float _9790;
  float _9796;
  float _9798;
  float _9814;
  float _9815;
  float _9816;
  float _9855;
  float _9856;
  float _9858;
  float _9860;
  float _9864;
  float _9865;
  float _9867;
  float _9868;
  float _9869;
  float _9871;
  float _9872;
  float _9873;
  float _9879;
  float _9880;
  float _9881;
  float _9882;
  float _9885;
  float _9887;
  float _9889;
  float _9890;
  float _9892;
  float _9894;
  float _9900;
  float _9901;
  float _9907;
  float _9932;
  float _9937;
  float4 _9940;
  float4 _9945;
  float _9950;
  float _9952;
  float _9953;
  float _9957;
  float _9972;
  float4 _9977;
  float4 _9982;
  float _9986;
  float _9992;
  float _9993;
  float _9994;
  float _9995;
  float _9998;
  float _10001;
  float _10008;
  float _10014;
  float _10039;
  float _10044;
  float4 _10045;
  float4 _10049;
  float4 _10059;
  float4 _10063;
  float _10076;
  float _10077;
  float _10078;
  float _10079;
  float _10080;
  float _10081;
  float _10087;
  float _10088;
  float _10089;
  float _10094;
  float _10095;
  float _10097;
  float _10098;
  float _10099;
  float _10100;
  float _10101;
  float _10122;
  float _10123;
  float _10124;
  float _10125;
  float _10126;
  float _10127;
  float _10170;
  float _10176;
  float _10183;
  float _10188;
  float _10200;
  int _10202;
  float _10214;
  float _10215;
  float _10221;
  float _10222;
  float _10238;
  float _10239;
  float _10240;
  int _10268;
  float _10281;
  float _10282;
  float _10288;
  float _10293;
  float _10294;
  float _10299;
  float _10310;
  float _10311;
  float _10312;
  float _10319;
  float _10320;
  float _10321;
  float _10322;
  float _10323;
  float _10324;
  float _10359;
  float _10362;
  float _10363;
  float _10364;
  float _10366;
  float _10368;
  float _10370;
  float _10371;
  float _10378;
  float _10381;
  float _10382;
  float _10388;
  float _10389;
  float _10390;
  float _10392;
  float _10408;
  float _10410;
  int _10412;
  float _10417;
  float _10420;
  float _10423;
  float _10424;
  float _10425;
  float _10426;
  float _10429;
  float _10452;
  float _10465;
  float _10476;
  float _10478;
  float _10479;
  float _10481;
  float _10491;
  float _10492;
  float _10494;
  float _10495;
  float _10496;
  float _10505;
  float _10508;
  float _10511;
  float _10512;
  float _10518;
  float _10519;
  float _10520;
  float _10522;
  float _10524;
  float _10525;
  float _10544;
  float _10546;
  int _10548;
  float _10552;
  float _10553;
  float _10556;
  float _10557;
  float _10560;
  float _10563;
  float _10566;
  float _10567;
  float _10568;
  float _10569;
  float _10572;
  float _10595;
  float _10608;
  float _10624;
  int __loop_jump_target = -1;
  float _54[4];
  _56 = _frameNumber.x;
  _60 = _global_0[(((int)((uint)((uint)(_56)) + (uint)(SV_DispatchThreadID.x))) & 3)];
  _65 = (uint)((uint)((int)(_60) % (int)(2))) + (uint)((uint)(SV_DispatchThreadID.x) << 1);
  _66 = (uint)((uint)((int)(_60) / (int)(2))) + (uint)((uint)(SV_DispatchThreadID.y) << 1);
  _67 = (float)((int)(_65));
  _68 = (float)((int)(_66));
  _72 = _bufferSizeAndInvSize.x;
  _73 = _bufferSizeAndInvSize.y;
  _79 = __3__36__0__0__g_depthHalf.Load(int3(_65, _66, 0));  // [sem: _3__36__0__0__g_depthHalf_load]
  _84 = (((_67 + 0.5f) / (_72 * 0.5f)) * 2.0f) + -1.0f;
  _85 = ((1.0f - ((_68 + 0.5f) / (_73 * 0.5f))) * 2.0f) + -1.0f;
  _86 = max(1e-07f, _79.x);  // [sem: _3__36__0__0__g_depthHalf_load_derived]
  _88 = _invViewProjRelative[0].x;
  _89 = _invViewProjRelative[1].x;
  _90 = _invViewProjRelative[2].x;
  _91 = _invViewProjRelative[3].x;
  _93 = _invViewProjRelative[0].y;
  _94 = _invViewProjRelative[1].y;
  _95 = _invViewProjRelative[2].y;
  _96 = _invViewProjRelative[3].y;
  _98 = _invViewProjRelative[0].z;
  _99 = _invViewProjRelative[1].z;
  _100 = _invViewProjRelative[2].z;
  _101 = _invViewProjRelative[3].z;
  _103 = _invViewProjRelative[0].w;
  _104 = _invViewProjRelative[1].w;
  _105 = _invViewProjRelative[2].w;
  _106 = _invViewProjRelative[3].w;
  _122 = mad(_101, _86, mad(_96, _85, (_91 * _84))) + _106;
  _123 = (mad(_98, _86, mad(_93, _85, (_88 * _84))) + _103) / _122;
  _124 = (mad(_99, _86, mad(_94, _85, (_89 * _84))) + _104) / _122;
  _125 = (mad(_100, _86, mad(_95, _85, (_90 * _84))) + _105) / _122;
  _131 = sqrt(((_124 * _124) + (_123 * _123)) + (_125 * _125));
  _132 = _123 / _131;
  _133 = _124 / _131;
  _134 = _125 / _131;
  _136 = _frameNumber.x;
  _139 = (float)((uint)((uint)(((uint)((uint)(_136)) >> 2) & 1023)));
  _147 = frac(frac(dot(float2(((_139 * 32.665f) + _67), ((_139 * 11.815f) + _68)), float2(0.06711056f, 0.00583715f))) * 52.982918f);
  _148 = (_79.x < 1e-07f);  // [sem: _3__36__0__0__g_depthHalf_load_derived]
  _150 = _renderFlags.x;
  _153 = _cloudVisibleRange;
  _155 = _viewPos.x;
  _156 = _viewPos.y;
  _157 = _viewPos.z;
  _159 = _earthRadius;
  _161 = _atmosphereThickness;
  _162 = _161 + _159;
  _163 = _159 + _156;
  _164 = dot(float3(_132, _133, _134), float3(_132, _133, _134));
  _166 = dot(float3(_155, _163, _157), float3(_132, _133, _134)) * 2.0f;
  _167 = dot(float3(_155, _163, _157), float3(_155, _163, _157));
  _170 = _166 * _166;
  _171 = _164 * 4.0f;
  _173 = _170 - ((_167 - (_162 * _162)) * _171);
  if (!(_173 < 0.0f)) {
    _181 = ((sqrt(_173) - _166) / (_164 * 2.0f));
  } else {
    _181 = -1.0f;
  }
  if (!(_181 <= 0.0f)) {
    _185 = _precomputedAmbient7.y;
    _187 = _underwaterLightExtinction;
    if (!(_187 == 0.0f)) {
      _190 = _atmosphereSeaBaseline;
      _192 = _viewPos.y;
      _193 = _underwaterExtinctionStartDepth;
      _196 = _underwaterExtinctionEndDepth;
      _201 = saturate(((_190 - _193) - _192) / (_196 - _193));  // [sem: expr_sat]
    } else {
      _201 = 0.0f;  // [sem: expr_sat]
    }
    _203 = _underwatertExtinctionScale.x;
    _208 = _exposure0.x;
    _210 = _inverseExposureBoostMax;
    _215 = exp2(((-0.0f - ((_187 * _201) * _203)) / min(_210, max(1.0f, _208))) * 1.442695f) * _185;
    _217 = _sunDirection.x;
    _218 = _sunDirection.y;
    _219 = _sunDirection.z;
    _220 = dot(float3(_132, _133, _134), float3(_217, _218, _219));
    _222 = _cloudPhaseConstFront;
    _223 = _222 * _222;
    _230 = (_220 * _220) + 1.0f;
    _232 = _220 * 2.0f;
    _240 = ((((1.0f - _223) * 3.0f) / ((_223 + 2.0f) * 2.0f)) * 0.07957747f) * (_230 / exp2(log2((_223 + 1.0f) - (_222 * _232)) * 1.5f));
    _241 = _cloudPhaseConstBack;
    _242 = _241 * _241;
    _258 = (((((1.0f - _242) * 3.0f) / ((_242 + 2.0f) * 2.0f)) * 0.039788734f) * (_230 / exp2(log2((_242 + 1.0f) - ((_220 * -2.0f) * _241)) * 1.5f))) + _240;
    _260 = _cloudVisibleRange;
    _261 = min(_260, _153);
    _262 = select(_148, _181, _131);
    bool __defer_200_9423 = false;
    bool __defer_200_9411 = false;
    if (_150 > 0.5f) {
      _265 = _cloudDensityVolumeInfo.x;
      if (!((uint)((int)((uint)((uint)(_265)) + (uint)(-1))) > (uint)15)) {
        _269 = _cloudDensityVolumeInfo.y;
        if ((_269 & 1) == 0) {
          _471 = 0.0f;
          _472 = 3.4028235e+38f;
          _473 = ((int)((uint)((uint)(1) << (_265 & 31)) + (uint)(-1)));
        } else {
          _278 = 0;
          _279 = 3.4028235e+38f;
          _280 = 0.0f;
          _281 = 0;
          while(true) {
            if ((uint)_278 < (uint)_265) {
              _286 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_278]._relativeWorldToLocal)[0].x;
              _287 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_278]._relativeWorldToLocal)[1].x;
              _288 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_278]._relativeWorldToLocal)[2].x;
              _290 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_278]._relativeWorldToLocal)[0].y;
              _291 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_278]._relativeWorldToLocal)[1].y;
              _292 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_278]._relativeWorldToLocal)[2].y;
              _294 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_278]._relativeWorldToLocal)[0].z;
              _295 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_278]._relativeWorldToLocal)[1].z;
              _296 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_278]._relativeWorldToLocal)[2].z;
              _298 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_278]._relativeWorldToLocal)[0].w;
              _299 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_278]._relativeWorldToLocal)[1].w;
              _300 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_278]._relativeWorldToLocal)[2].w;
              _304 = mad(_294, _157, mad(_290, _156, (_286 * _155))) + _298;
              _308 = mad(_295, _157, mad(_291, _156, (_287 * _155))) + _299;
              _312 = mad(_296, _157, mad(_292, _156, (_288 * _155))) + _300;
              _315 = mad(_294, _134, mad(_290, _133, (_286 * _132)));
              _318 = mad(_295, _134, mad(_291, _133, (_287 * _132)));
              _321 = mad(_296, _134, mad(_292, _133, (_288 * _132)));
              _322 = abs(_315);
              bool __defer_283_327 = false;
              if (!(_322 < 1e-06f) || !(abs(_304) > 0.5f)) {
                __defer_283_327 = true;
              } else {
                _461 = _279;
                _462 = _280;
                _463 = _281;
              }
              if (__defer_283_327) {
                _328 = abs(_318);
                bool __defer_327_333 = false;
                if (!(_328 < 1e-06f) || !(abs(_308) > 0.5f)) {
                  __defer_327_333 = true;
                } else {
                  _461 = _279;
                  _462 = _280;
                  _463 = _281;
                }
                if (__defer_327_333) {
                  _334 = abs(_321);
                  bool __defer_333_339 = false;
                  if (!(_334 < 1e-06f) || !(abs(_312) > 0.5f)) {
                    __defer_333_339 = true;
                  } else {
                    _461 = _279;
                    _462 = _280;
                    _463 = _281;
                  }
                  if (__defer_333_339) {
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
                        bool __defer_425_451 = false;
                        if (_428 < 1e-12f) {
                          _452 = (_431 < 0.0f);
                          _453 = _374;
                          _454 = _375;
                          __defer_425_451 = true;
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
                            __defer_425_451 = true;
                          } else {
                            _461 = _279;
                            _462 = _280;
                            _463 = _281;
                          }
                        }
                        if (__defer_425_451) {
                          if (_452) {
                            _461 = min(_279, _453);
                            _462 = max(_280, _454);
                            _463 = ((int)(_281) | (int)((int)((uint)(1) << _278)));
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
                  }
                }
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
      _475 = _heightFogDensityVolumeInfo.x;
      if (!((uint)((int)((uint)((uint)(_475)) + (uint)(-1))) > (uint)15)) {
        _479 = _heightFogDensityVolumeInfo.y;
        if ((_479 & 1) == 0) {
          _603 = 0.0f;
          _604 = 3.4028235e+38f;
          _605 = ((int)((uint)((uint)(1) << (_475 & 31)) + (uint)(-1)));
        } else {
          _488 = 0;
          _489 = 3.4028235e+38f;
          _490 = 0.0f;
          _491 = 0;
          while(true) {
            if ((uint)_488 < (uint)_475) {
              _496 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_488]._relativeWorldToLocal)[0].x;
              _497 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_488]._relativeWorldToLocal)[1].x;
              _498 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_488]._relativeWorldToLocal)[2].x;
              _500 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_488]._relativeWorldToLocal)[0].y;
              _501 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_488]._relativeWorldToLocal)[1].y;
              _502 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_488]._relativeWorldToLocal)[2].y;
              _504 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_488]._relativeWorldToLocal)[0].z;
              _505 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_488]._relativeWorldToLocal)[1].z;
              _506 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_488]._relativeWorldToLocal)[2].z;
              _508 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_488]._relativeWorldToLocal)[0].w;
              _509 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_488]._relativeWorldToLocal)[1].w;
              _510 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_488]._relativeWorldToLocal)[2].w;
              _514 = mad(_504, _157, mad(_500, _156, (_496 * _155))) + _508;
              _518 = mad(_505, _157, mad(_501, _156, (_497 * _155))) + _509;
              _522 = mad(_506, _157, mad(_502, _156, (_498 * _155))) + _510;
              _525 = mad(_504, _134, mad(_500, _133, (_496 * _132)));
              _528 = mad(_505, _134, mad(_501, _133, (_497 * _132)));
              _531 = mad(_506, _134, mad(_502, _133, (_498 * _132)));
              _532 = abs(_525);
              bool __defer_493_537 = false;
              if (!(_532 < 1e-06f) || !(abs(_514) > 0.5f)) {
                __defer_493_537 = true;
              } else {
                _593 = _489;
                _594 = _490;
                _595 = _491;
              }
              if (__defer_493_537) {
                _538 = abs(_528);
                bool __defer_537_543 = false;
                if (!(_538 < 1e-06f) || !(abs(_518) > 0.5f)) {
                  __defer_537_543 = true;
                } else {
                  _593 = _489;
                  _594 = _490;
                  _595 = _491;
                }
                if (__defer_537_543) {
                  _544 = abs(_531);
                  bool __defer_543_549 = false;
                  if (!(_544 < 1e-06f) || !(abs(_522) > 0.5f)) {
                    __defer_543_549 = true;
                  } else {
                    _593 = _489;
                    _594 = _490;
                    _595 = _491;
                  }
                  if (__defer_543_549) {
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
                  }
                }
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
      _611 = log2(exp2(log2(max(1.0f, (_260 * 0.00033333333f))) * 0.0033333334f));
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
        _649 = _distanceScale;
        _650 = _649 * _645;
        _654 = (_647 * _132) + _155;
        _655 = (_647 * _133) + _156;
        _656 = (_647 * _134) + _157;
        _658 = _climateTextureSize.x;
        _659 = _climateTextureSize.y;
        _662 = (float)((int)((int)(_658) >> 1));
        _663 = (float)((int)((int)(_659) >> 1));
        _665 = _climateTextureOnePixelMeter.x;
        _666 = _climateTextureOnePixelMeter.y;
        _671 = (float)((int)(_658));
        _672 = (float)((int)(_659));
        // [sem: _3__36__0__0__g_climateTex2_sampleLod]
        _678 = __3__36__0__0__g_climateTex2.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_662 + (_654 / _665)) / _671), (1.0f - ((_663 + (_656 / _666)) / _672))), 0.0f);
        _685 = select(and((_647 >= _471), (_647 <= _472)), _473, 0);
        _689 = select(and((_643 >= _471), (_643 <= _472)), _473, 0);
        _693 = select(and((_647 >= _603), (_647 <= _604)), _605, 0);
        _697 = (_643 * _132) + _155;
        _698 = (_643 * _133) + _156;
        _699 = (_643 * _134) + _157;
        _701 = _viewPos.x;
        _702 = _viewPos.z;
        _703 = _697 - _701;
        _704 = _699 - _702;
        _708 = sqrt((_703 * _703) + (_704 * _704));
        _710 = _cloudAltitude;
        _715 = _710 - (max(((_708 * _708) + -400000.0f), 0.0f) * 1e-06f);
        _717 = _cloudAlpha;
        _718 = _cloudBaseScale;
        _719 = _718 * 0.0004f;
        _720 = _cloudBaseContrast;
        _721 = _720 * 10.0f;
        _723 = _cloudThickness;
        _725 = _earthRadius;
        _727 = _725 + _698;
        _736 = ((sqrt(((_699 * _699) + (_697 * _697)) + (_727 * _727)) - _715) - _725) / _723;
        if (!or((_736 < 0.0f), (_736 > 1.0f))) {
          _742 = _cloudBaseDensity;
          _748 = _cloudSeed;
          _750 = _time.x;
          _751 = _cloudFlow;
          _752 = _cloudScrollMultiplier;
          _757 = _719 * _697;
          _759 = _719 * _699;
          _761 = ((_719 * (_698 - _715)) - _748) - (((_752 * 0.001f) * _751) * _750);
          _762 = _cloudScroll.x;
          _763 = _cloudScroll.y;
          _764 = _719 * _762;
          _766 = _719 * _763;
          _793 = 1.0f - sqrt(saturate((1.0f - _736) * 1.4285715f));
          _795 = saturate(_736 * 10.0f);  // [sem: expr_sat]
          _799 = max((_793 * 0.5f), ((_793 * _793) * _793));
          _800 = _721 + 1.0f;
          _802 = (_678.x + -1.55f) + (saturate((_742 * 0.5f) + 0.175f) * 3.0f);
          _812 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((((_757 * 0.7f) + 0.37f) - (_766 * 0.3600427f)) - (_764 * 0.9863413f)), (_761 + 0.29f), ((((_759 * 0.7f) + 0.71f) - (_766 * 0.9863413f)) + (_764 * 0.3600427f))), 0.0f)).x) + -0.5f) + (_802 / _800)) * ((_720 * 12.857142f) + 1.2857143f)) - _799) * _795;
          _819 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_757 - (_764 * 5.0f)), _761, (_759 - (_766 * 5.0f))), 0.0f)).x) + -0.5f) * _800) + _802) - _799) * _795;
          if (!and((_812 <= 0.0f), (_819 <= 0.0f))) {
            _830 = ((1.0f - ((1.0f - _819) * (1.0f - _812))) * _717);
          } else {
            _830 = 0.0f;
          }
        } else {
          _830 = 0.0f;
        }
        _831 = _cloudFadeRange;
        _832 = (_831 > 1e-05f);
        if (_832) {
          _834 = _cloudNear;
          _842 = saturate((((1.0f - _834) * _708) / max(1e-05f, _831)) + _834);  // [sem: expr_sat]
        } else {
          _842 = 1.0f;  // [sem: expr_sat]
        }
        _845 = _cloudDensityVolumeInfo.x;
        _847 = select(((uint)_845 < (uint)17), _845, 0);
        _848 = (_847 == 0);
        if (!or((_689 == 0), _848)) {
          _852 = _cloudDensityVolumeInfo.y;
          _854 = ((_852 & 32) != 0);
          _858 = 0.0f;
          _859 = 0;
          while(true) {
            if ((uint)_859 < (uint)_847) {
              if (!((((int)((uint)(1) << _859)) & _689) == 0)) {
                _868 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_859]._relativeWorldToLocal)[0].x;
                _869 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_859]._relativeWorldToLocal)[1].x;
                _870 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_859]._relativeWorldToLocal)[2].x;
                _872 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_859]._relativeWorldToLocal)[0].y;
                _873 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_859]._relativeWorldToLocal)[1].y;
                _874 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_859]._relativeWorldToLocal)[2].y;
                _876 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_859]._relativeWorldToLocal)[0].z;
                _877 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_859]._relativeWorldToLocal)[1].z;
                _878 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_859]._relativeWorldToLocal)[2].z;
                _880 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_859]._relativeWorldToLocal)[0].w;
                _881 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_859]._relativeWorldToLocal)[1].w;
                _882 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_859]._relativeWorldToLocal)[2].w;
                _886 = mad(_876, _699, mad(_872, _698, (_868 * _697))) + _880;
                _890 = mad(_877, _699, mad(_873, _698, (_869 * _697))) + _881;
                _894 = mad(_878, _699, mad(_874, _698, (_870 * _697))) + _882;
                _896 = abs(_890);
                _902 = max((abs(_886) + -0.5f), max((_896 + -0.5f), (abs(_894) + -0.5f)));
                if (!(_902 >= 0.0f)) {
                  _906 = __3__37__0__0__g_cloudDensityVolumes[_859]._shapeParameter.y;
                  _909 = max((saturate(_906) * 0.5f), 0.0001f);
                  _912 = saturate((_909 + _902) / _909);  // [sem: expr_sat]
                  _917 = 1.0f - ((_912 * _912) * (3.0f - (_912 * 2.0f)));
                  if (!(_917 <= 0.0f)) {
                    bool __defer_919_945 = false;
                    if (!(_854) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_886 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_890 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_894 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_859)) << 3))), 0))).x) > 0.5f)) {
                      __defer_919_945 = true;
                    } else {
                      _1253 = _858;
                    }
                    if (__defer_919_945) {
                      _946 = __3__37__0__0__g_cloudDensityVolumes[_859]._shapeParameter.x;
                      if ((_852 & 96) == 96) {
                        _1253 = ((_917 * _946) + _858);
                      } else {
                        _951 = __3__37__0__0__g_cloudDensityVolumes[_859]._shapeParameter.z;
                        _952 = __3__37__0__0__g_cloudDensityVolumes[_859]._shapeParameter.w;
                        _954 = __3__37__0__0__g_cloudDensityVolumes[_859]._macroNoiseParameter.x;
                        _955 = __3__37__0__0__g_cloudDensityVolumes[_859]._macroNoiseParameter.y;
                        _956 = __3__37__0__0__g_cloudDensityVolumes[_859]._macroNoiseParameter.z;
                        _957 = __3__37__0__0__g_cloudDensityVolumes[_859]._macroNoiseParameter.w;
                        _959 = __3__37__0__0__g_cloudDensityVolumes[_859]._detailNoiseParameter.z;
                        _960 = __3__37__0__0__g_cloudDensityVolumes[_859]._detailNoiseParameter.w;
                        _962 = __3__37__0__0__g_cloudDensityVolumes[_859]._modeParameter.x;
                        _963 = __3__37__0__0__g_cloudDensityVolumes[_859]._modeParameter.y;
                        _965 = __3__37__0__0__g_cloudDensityVolumes[_859]._vortexParameter.x;
                        _966 = __3__37__0__0__g_cloudDensityVolumes[_859]._vortexParameter.y;
                        _967 = __3__37__0__0__g_cloudDensityVolumes[_859]._vortexParameter.z;
                        _968 = __3__37__0__0__g_cloudDensityVolumes[_859]._vortexParameter.w;
                        _970 = __3__37__0__0__g_cloudDensityVolumes[_859]._spiralParameter.x;
                        _971 = __3__37__0__0__g_cloudDensityVolumes[_859]._spiralParameter.y;
                        _972 = __3__37__0__0__g_cloudDensityVolumes[_859]._spiralParameter.z;
                        _973 = __3__37__0__0__g_cloudDensityVolumes[_859]._spiralParameter.w;
                        _975 = __3__37__0__0__g_cloudDensityVolumes[_859]._animationParameter.x;
                        _976 = __3__37__0__0__g_cloudDensityVolumes[_859]._animationParameter.y;
                        _977 = __3__37__0__0__g_cloudDensityVolumes[_859]._animationParameter.w;
                        _979 = __3__37__0__0__g_cloudDensityVolumes[_859]._flowParameter.x;
                        _980 = __3__37__0__0__g_cloudDensityVolumes[_859]._flowParameter.y;
                        _981 = __3__37__0__0__g_cloudDensityVolumes[_859]._flowParameter.z;
                        _983 = __3__37__0__0__g_cloudDensityVolumes[_859]._tornadoParameter.x;
                        _984 = __3__37__0__0__g_cloudDensityVolumes[_859]._tornadoParameter.y;
                        _985 = __3__37__0__0__g_cloudDensityVolumes[_859]._tornadoParameter.z;
                        _986 = __3__37__0__0__g_cloudDensityVolumes[_859]._tornadoParameter.w;
                        bool __defer_950_1023 = false;
                        if (_854) {
                          __defer_950_1023 = true;
                        } else {
                          _992 = (max(_955, 0.0f) * 0.5f) + (max(_952, 0.0001f) - _951);
                          if (_962 == 1) {
                            _1014 = (((_992 + 1.001f) + max(_975, 0.0f)) + (max(_968, 0.0f) * 0.5f));
                            _1015 = (1.0f / max(max(_971, _972), 0.0001f));
                          } else {
                            if (_962 == 2) {
                              _1014 = ((_992 + 0.001f) + max(max(_983, _984), 0.0001f));
                              _1015 = 0.0f;
                            } else {
                              _1014 = (_992 + 1.001f);
                              _1015 = 1.0f;
                            }
                          }
                          _1016 = _1014 * 0.5f;
                          _1017 = _1015 * _890;
                          if (_1016 > 0.0f) {
                            if (dot(float3(_886, _1017, _894), float3(_886, _1017, _894)) < (_1016 * _1016)) {
                              __defer_950_1023 = true;
                            } else {
                              _1253 = _858;
                            }
                          } else {
                            _1253 = _858;
                          }
                        }
                        if (__defer_950_1023) {
                          _1025 = _time.x;
                          _1030 = sqrt((_894 * _894) + (_886 * _886)) * 2.0f;
                          _1034 = saturate(1.0f - (_1030 / max(_966, 0.0001f)));  // [sem: expr_sat]
                          _1035 = _1025 * _977;
                          _1036 = (_962 == 1);
                          _1037 = (_962 == 2);
                          bool __defer_1023_1147 = false;
                          bool __defer_1023_1136 = false;
                          if (_1036) {
                            _1114 = exp2(log2(_1034) * max(_973, 0.0001f));
                            _1116 = max(_972, 0.0001f);
                            _1120 = _890 / (((max(_971, 0.0001f) - _1116) * _1114) + _1116);
                            _1127 = (((_1034 * _1034) * _965) * ((_1030 * _967) + _890)) - (_1034 * _1035);
                            _1128 = sin(_1127);
                            _1129 = cos(_1127);
                            _1132 = (_1129 * _886) - (_1128 * _894);
                            _1135 = (_1129 * _894) + (_1128 * _886);
                            if (_1037) {
                              _1137 = 0.0f;
                              _1138 = 1.0f;
                              _1139 = _1114;
                              _1140 = _1034;
                              _1141 = _1132;
                              _1142 = _1120;
                              _1143 = _1135;
                              __defer_1023_1136 = true;
                            } else {
                              _1148 = _1114;
                              _1149 = _1132;
                              _1150 = _1120;
                              _1151 = _1135;
                              __defer_1023_1147 = true;
                            }
                          } else {
                            if (_1037) {
                              _1041 = saturate(_890 + 0.5f);  // [sem: expr_sat]
                              _1047 = max(_983, 0.0001f);
                              _1050 = ((max(_984, 0.0001f) - _1047) * exp2(log2(_1041) * max(_985, 0.0001f))) + _1047;
                              _1052 = atan(_894 / _886);
                              _1055 = (_886 < 0.0f);
                              _1056 = (_886 == 0.0f);
                              _1057 = (_894 >= 0.0f);
                              _1058 = (_894 < 0.0f);
                              _1068 = max(((float)((uint)((uint)(_963)))), 1.0f);
                              _1069 = _1041 * _967;
                              _1080 = _1050 * _960;
                              _1082 = max((_1050 - _1080), 0.0f);
                              _1083 = _1030 - _1082;
                              _1084 = _1082 * (acos(min(max(cos(((((_1069 * -6.2831855f) - _1035) + select(and(_1056, _1057), 1.5707964f, select(and(_1056, _1058), -1.5707964f, select(and(_1055, _1058), (_1052 + -3.1415927f), select(and(_1055, _1057), (_1052 + 3.1415927f), _1052))))) * _1068) + _970), -1.0f), 1.0f)) / _1068);
                              _1089 = _1030 - _1050;
                              _1098 = saturate(1.0f - (_1030 / _1050));  // [sem: expr_sat]
                              _1101 = ((_1098 + _1069) * _965) - _1035;
                              _1102 = sin(_1101);
                              _1103 = cos(_1101);
                              _1137 = ((saturate(_968) * (((-0.0f - _1089) - _1080) + sqrt((_1083 * _1083) + (_1084 * _1084)))) + _1089);
                              _1138 = _1050;
                              _1139 = 0.0f;
                              _1140 = _1098;
                              _1141 = ((_1103 * _886) - (_1102 * _894));
                              _1142 = _890;
                              _1143 = ((_1103 * _894) + (_1102 * _886));
                              __defer_1023_1136 = true;
                            } else {
                              _1148 = 0.0f;
                              _1149 = _886;
                              _1150 = _890;
                              _1151 = _894;
                              __defer_1023_1147 = true;
                            }
                          }
                          if (__defer_1023_1136) {
                            _1163 = _1138;
                            _1164 = _1139;
                            _1165 = _1140;
                            _1166 = _1141;
                            _1167 = _1142;
                            _1168 = _1143;
                            _1169 = max(_1137, ((_896 * 2.0f) + -1.0f));
                          }
                          if (__defer_1023_1147) {
                            _1152 = _1149 * 2.0f;
                            _1153 = _1150 * 2.0f;
                            _1154 = _1151 * 2.0f;
                            _1163 = 1.0f;
                            _1164 = _1148;
                            _1165 = _1034;
                            _1166 = _1149;
                            _1167 = _1150;
                            _1168 = _1151;
                            _1169 = (sqrt(((_1153 * _1153) + (_1152 * _1152)) + (_1154 * _1154)) + -1.0f);
                          }
                          if (_955 > 0.0f) {
                            _1172 = _1025 * _976;
                            _1176 = max(_954, 0.0001f);
                            _1194 = (_1169 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_1172 * _979) + _956) + (_1176 * _1166)), (((_1172 * _980) + _957) + (_1176 * _1167)), (((_1172 * _981) + _959) + (_1176 * _1168))), 0.0f)).x) + -0.5f) * _955));
                          } else {
                            _1194 = _1169;
                          }
                          if (and(_1036, (_968 > 0.0f))) {
                            _1199 = atan(_894 / _886);
                            _1202 = (_886 < 0.0f);
                            _1203 = (_886 == 0.0f);
                            _1204 = (_894 >= 0.0f);
                            _1205 = (_894 < 0.0f);
                            _1227 = (_1194 - (((_968 * 0.5f) * _1165) * cos(((((_1030 * _967) - _1035) + select(and(_1203, _1204), 1.5707964f, select(and(_1203, _1205), -1.5707964f, select(and(_1202, _1205), (_1199 + -3.1415927f), select(and(_1202, _1204), (_1199 + 3.1415927f), _1199))))) * max(((float)((uint)((uint)(_963)))), 1.0f)) + _970)));
                          } else {
                            _1227 = _1194;
                          }
                          if (and(_1037, (_986 > 0.0f))) {
                            _1235 = max(_1227, ((_1163 * _986) - _1030));
                          } else {
                            _1235 = _1227;
                          }
                          _1237 = max(_952, 0.0001f);
                          _1243 = saturate((((_951 - (_1164 * _975)) + _1235) + _1237) / (_1237 * 2.0f));  // [sem: expr_sat]
                          _1253 = (((_917 * _946) * (1.0f - ((_1243 * _1243) * (3.0f - (_1243 * 2.0f))))) + _858);
                        }
                      }
                    }
                  } else {
                    _1253 = _858;
                  }
                } else {
                  _1253 = _858;
                }
              } else {
                _1253 = _858;
              }
              _1254 = (int)(_859) + (int)(1);
              if ((uint)_1254 < (uint)16) {
                _858 = _1253;
                _859 = _1254;
                continue;
              } else {
                _1257 = _1253;
              }
            } else {
              _1257 = _858;
            }
            break;
            break;
          }
          _1260 = saturate(_1257);  // [sem: _1257_sat]
        } else {
          _1260 = 0.0f;  // [sem: _1257_sat]
        }
        _1263 = (saturate(_1260 + (_842 * _830)) > 0.001f);
        if (and((_629 != 0), _1263)) {
          _5583 = _630;
          _5584 = 0;
          _5585 = ((int)((uint)((uint)(_628)) + (uint)(-2)));
          _5586 = _627;
          _5587 = _626;
          _5588 = _625;
          _5589 = _624;
          _5590 = _623;
          _5591 = _622;
          _5592 = _621;
          _5593 = _620;
          _5594 = _619;
          _5595 = _618;
          _5596 = _617;
          _5597 = _616;
          _5598 = 0;
        } else {
          _1269 = ((uint)_628 < (uint)298);
          _1271 = ((int)(uint)(_1263)) ^ 1;
          _1274 = (uint)((uint)(_628)) + (uint)((uint)(select(_1269, _1271, 0)));
          _1276 = _723 + _710;
          if (!(_642 < _262) || !(or(and((_605 != 0), (_642 < _604)), or(and((_473 != 0), (_642 < _472)), (_655 < _1276))))) {
            _1290 = (_156 > _1276);
          } else {
            _1290 = true;
          }
          _1299 = saturate((_647 + -4000.0f) * 0.001f);  // [sem: expr_sat]
          _1306 = _655 + _159;
          _1307 = _654 * _654;
          _1309 = _656 * _656;
          _1310 = _1309 + _1307;
          _1312 = sqrt(_1310 + (_1306 * _1306));
          _1313 = _654 / _1312;
          _1314 = _1306 / _1312;
          _1315 = _656 / _1312;
          _1316 = _1312 - _725;
          if (_1316 > 0.0f) {
            _1319 = dot(float3(_1313, _1314, _1315), float3(_132, _133, _134));
            _1321 = _sunDirection.x;
            _1322 = _sunDirection.y;
            _1323 = _sunDirection.z;
            _1326 = _atmosphereThickness;
            _1329 = min(max(_1316, 16.0f), (_1326 + -16.0f));
            _1337 = max(_1329, 0.0f);
            _1344 = (-0.0f - sqrt((_1337 + (_725 * 2.0f)) * _1337)) / (_1337 + _725);
            if (_1319 > _1344) {
              _1367 = ((exp2(log2(saturate((_1319 - _1344) / (1.0f - _1344))) * 0.2f) * 0.4921875f) + 0.50390625f);
            } else {
              _1367 = ((exp2(log2(saturate((_1344 - _1319) / (_1344 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
            }
            // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod]
            _1376 = __3__36__0__0__g_texPrecomputedLUTMultiGatherAccum.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(((exp2(log2(saturate((_1329 + -16.0f) / (_1326 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _1367, ((1.0f - exp2(-1.1541561f - (dot(float3(_1313, _1314, _1315), float3(_1321, _1322, _1323)) * 4.039546f))) * 1.0280913f)), 0.0f);
            _1381 = _1376.x;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1382 = _1376.y;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1383 = _1376.z;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
          } else {
            _1381 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1382 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1383 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
          }
          _1385 = _654 - _701;
          _1386 = _656 - _702;
          if (_1299 < 0.9999f) {
            _1388 = _viewPos.y;
            _1389 = _655 - _1388;
            _1391 = _shadowSizeAndInvSize.y;
            _1393 = _staticShadowPosition[1].x;
            _1394 = _staticShadowPosition[1].y;
            _1395 = _staticShadowPosition[1].z;
            _1396 = _654 - _1393;
            _1397 = _655 - _1394;
            _1398 = _656 - _1395;
            _1400 = _shadowProjRelativeTexScale[1][0].x;
            _1401 = _shadowProjRelativeTexScale[1][1].x;
            _1402 = _shadowProjRelativeTexScale[1][2].x;
            _1404 = _shadowProjRelativeTexScale[1][0].y;
            _1405 = _shadowProjRelativeTexScale[1][1].y;
            _1406 = _shadowProjRelativeTexScale[1][2].y;
            _1408 = _shadowProjRelativeTexScale[1][0].z;
            _1409 = _shadowProjRelativeTexScale[1][1].z;
            _1410 = _shadowProjRelativeTexScale[1][2].z;
            _1412 = _shadowProjRelativeTexScale[1][0].w;
            _1413 = _shadowProjRelativeTexScale[1][1].w;
            _1414 = _shadowProjRelativeTexScale[1][2].w;
            _1418 = mad(_1408, _1398, mad(_1404, _1397, (_1400 * _1396))) + _1412;
            _1422 = mad(_1409, _1398, mad(_1405, _1397, (_1401 * _1396))) + _1413;
            _1426 = mad(_1410, _1398, mad(_1406, _1397, (_1402 * _1396))) + _1414;
            _1427 = 2.0f / _1391;
            _1428 = 1.0f - _1427;
            if (!or(or((!(_1418 <= _1428)), (!(_1418 >= _1427))), (!(_1422 <= _1428)))) {
              _1439 = and((_1426 >= 0.0001f), and((_1426 <= 1.0f), (_1422 >= _1427)));
              _1446 = select(_1439, _1418, 0.0f);
              _1447 = select(_1439, _1422, 0.0f);
              _1448 = select(_1439, _1426, 0.0f);
              _1449 = select(_1439, 0.0002f, 0.0f);
              _1450 = ((int)(uint)(_1439));
            } else {
              _1446 = 0.0f;
              _1447 = 0.0f;
              _1448 = 0.0f;
              _1449 = 0.0f;
              _1450 = 0;
            }
            _1452 = _staticShadowPosition[0].x;
            _1453 = _staticShadowPosition[0].y;
            _1454 = _staticShadowPosition[0].z;
            _1455 = _654 - _1452;
            _1456 = _655 - _1453;
            _1457 = _656 - _1454;
            _1459 = _shadowProjRelativeTexScale[0][0].x;
            _1460 = _shadowProjRelativeTexScale[0][1].x;
            _1461 = _shadowProjRelativeTexScale[0][2].x;
            _1463 = _shadowProjRelativeTexScale[0][0].y;
            _1464 = _shadowProjRelativeTexScale[0][1].y;
            _1465 = _shadowProjRelativeTexScale[0][2].y;
            _1467 = _shadowProjRelativeTexScale[0][0].z;
            _1468 = _shadowProjRelativeTexScale[0][1].z;
            _1469 = _shadowProjRelativeTexScale[0][2].z;
            _1471 = _shadowProjRelativeTexScale[0][0].w;
            _1472 = _shadowProjRelativeTexScale[0][1].w;
            _1473 = _shadowProjRelativeTexScale[0][2].w;
            _1477 = mad(_1467, _1457, mad(_1463, _1456, (_1459 * _1455))) + _1471;
            _1481 = mad(_1468, _1457, mad(_1464, _1456, (_1460 * _1455))) + _1472;
            _1485 = mad(_1469, _1457, mad(_1465, _1456, (_1461 * _1455))) + _1473;
            if (!or(or((!(_1477 >= _1427)), (!(_1477 <= _1428))), (!(_1481 <= _1428)))) {
              _1496 = and((_1485 >= 0.0001f), and((_1481 >= _1427), (_1485 <= 1.0f)));
              _1504 = select(_1496, _1477, _1446);
              _1505 = select(_1496, _1481, _1447);
              _1506 = select(_1496, _1485, _1448);
              _1507 = select(_1496, 0.0002f, _1449);
              _1508 = select(_1496, 1, _1450);
              _1509 = select(_1496, 0, _1450);
            } else {
              _1504 = _1446;
              _1505 = _1447;
              _1506 = _1448;
              _1507 = _1449;
              _1508 = _1450;
              _1509 = _1450;
            }
            [branch]
            if (!(_1508 == 0)) {
              // [sem: expr_sat]
              _1521 = saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1504, _1505, ((float)((uint)((uint)(_1509))))), (_1506 - _1507))).x));
            } else {
              _1521 = 1.0f;  // [sem: expr_sat]
            }
            _1523 = _terrainShadowProjRelativeTexScale[0].x;
            _1524 = _terrainShadowProjRelativeTexScale[1].x;
            _1525 = _terrainShadowProjRelativeTexScale[2].x;
            _1527 = _terrainShadowProjRelativeTexScale[0].y;
            _1528 = _terrainShadowProjRelativeTexScale[1].y;
            _1529 = _terrainShadowProjRelativeTexScale[2].y;
            _1531 = _terrainShadowProjRelativeTexScale[0].z;
            _1532 = _terrainShadowProjRelativeTexScale[1].z;
            _1533 = _terrainShadowProjRelativeTexScale[2].z;
            _1535 = _terrainShadowProjRelativeTexScale[0].w;
            _1536 = _terrainShadowProjRelativeTexScale[1].w;
            _1537 = _terrainShadowProjRelativeTexScale[2].w;
            _1541 = mad(_1531, _1386, mad(_1527, _1389, (_1523 * _1385))) + _1535;
            _1545 = mad(_1532, _1386, mad(_1528, _1389, (_1524 * _1385))) + _1536;
            _1549 = mad(_1533, _1386, mad(_1529, _1389, (_1525 * _1385))) + _1537;
            if (saturate(_1541) == _1541) {
              if (and((_1549 >= 0.0001f), and((_1549 <= 1.0f), (saturate(_1545) == _1545)))) {
                // [sem: expr_sat]
                _1568 = saturate(1.0f - ((__3__36__0__0__g_terrainShadowDepth.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float2(_1541, _1545), (_1549 + -0.005f))).x));
              } else {
                _1568 = 1.0f;  // [sem: expr_sat]
              }
            } else {
              _1568 = 1.0f;  // [sem: expr_sat]
            }
            _1569 = min(_1521, _1568);
            _1574 = (lerp(_1569, 1.0f, _1299));  // [sem: blended]
          } else {
            _1574 = 1.0f;  // [sem: blended]
          }
          _1576 = _sunDirection.x;
          _1577 = _sunDirection.y;
          _1578 = _sunDirection.z;
          _1579 = max(_1316, 0.01f);
          _1580 = -0.0f - _1579;
          _1582 = _rayleighScaledHeight;
          _1584 = _mieScaledHeight;
          _1589 = exp2((_1580 / _1582) * 1.442695f);
          _1590 = exp2((_1580 / _1584) * 1.442695f);
          _1593 = (_1385 * _1385) + (_1386 * _1386);
          _1594 = sqrt(_1593);
          _1598 = max(((_1594 * _1594) + -400000.0f), 0.0f) * 1e-06f;
          _1599 = _710 - _1598;
          _1601 = _cloudDetailScale;
          _1602 = _1601 * 0.004f;
          _1603 = _cloudDetailRatio;
          _1604 = _725 + _655;
          _1610 = (((-0.0f - _725) - _1599) + sqrt((_1604 * _1604) + _1310)) / _723;
          if (!or((_1610 < 0.0f), (_1610 > 1.0f))) {
            _1616 = _cloudBaseDensity;
            _1622 = _cloudSeed;
            _1624 = _time.x;
            _1625 = _cloudFlow;
            _1626 = _cloudScrollMultiplier;
            _1630 = (((_1626 * 0.001f) * _1625) * _1624) + _1622;
            _1631 = _655 - _1599;
            _1632 = _719 * _654;
            _1634 = _719 * _656;
            _1635 = (_1631 * _719) - _1630;
            _1636 = _cloudScroll.x;
            _1637 = _cloudScroll.y;
            _1638 = _718 * -0.0019999999f;
            _1639 = _1638 * _1636;
            _1640 = _1638 * _1637;
            _1647 = _719 * _1636;
            _1648 = _719 * _1637;
            _1651 = (_1647 * -0.9863413f) - (_1648 * 0.3600427f);
            _1654 = (_1647 * 0.3600427f) - (_1648 * 0.9863413f);
            _1668 = 1.0f - sqrt(saturate((1.0f - _1610) * 1.4285715f));
            _1670 = saturate(_1610 * 10.0f);  // [sem: expr_sat]
            _1674 = max((_1668 * 0.5f), ((_1668 * _1668) * _1668));
            _1675 = _721 + 1.0f;
            _1677 = (_678.x + -1.55f) + (saturate((_1616 * 0.5f) + 0.175f) * 3.0f);
            _1687 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_1632 * 0.7f) + 0.37f) + _1651), (_1635 + 0.29f), (((_1634 * 0.7f) + 0.71f) + _1654)), 0.0f)).x) + -0.5f) + (_1677 / _1675)) * ((_720 * 12.857142f) + 1.2857143f)) - _1674) * _1670;
            _1694 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_1639 + _1632), _1635, (_1640 + _1634)), 0.0f)).x) + -0.5f) * _1675) + _1677) - _1674) * _1670;
            if (!and((_1687 <= 0.0f), (_1694 <= 0.0f))) {
              _1699 = _1602 * _654;
              _1701 = _1602 * _656;
              _1702 = _1602 / _719;
              _1707 = (_1602 * _1631) - (_1702 * _1630);
              _1716 = saturate(max((_1594 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
              _1718 = 1.884f - (_1716 * 1.413f);
              _1719 = _1718 * _1602;
              _1720 = _1719 * _654;
              _1722 = _1719 * _656;
              _1726 = -1.2355001f - (_1716 * 0.7065f);
              _1727 = _1647 * _1726;
              _1728 = _1648 * _1726;
              _1736 = (_1719 * _1631) - ((_1630 * 4.355f) * _1702);
              _1743 = (saturate(_1610 * 4.0f) * 0.8f) + 0.2f;
              _1744 = _1651 * 1.4285715f;
              _1745 = _1654 * 1.4285715f;
              [branch]
              if (_1687 > 0.0f) {
                _1768 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_1702 * _1744) + _1699), _1707, ((_1702 * _1745) + _1701)), 0.0f)).x)) * _1743) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_1727 + (_1718 * _1744)) * _1702) + _1720), _1736, (((_1728 + (_1718 * _1745)) * _1702) + _1722)), 0.0f)).x));
              } else {
                _1768 = 0.0f;
              }
              _1769 = _1768 * _1603;
              _1776 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_1702 * _1639) + _1699), _1707, ((_1702 * _1640) + _1701)), 0.0f)).x)) * _1603) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_1727 + (_1718 * _1639)) * _1702) + _1720), _1736, (((_1728 + (_1718 * _1640)) * _1702) + _1722)), 0.0f)).x)) * _1743;
              _1787 = ((1.0f - ((1.0f - saturate((_1694 - _1776) / (1.0f - _1776))) * (1.0f - saturate((_1687 - _1769) / (1.0f - _1769))))) * _717);
            } else {
              _1787 = 0.0f;
            }
          } else {
            _1787 = 0.0f;
          }
          if (_832) {
            _1789 = _cloudNear;
            _1797 = saturate(((_1594 * (1.0f - _1789)) / max(1e-05f, _831)) + _1789);  // [sem: expr_sat]
          } else {
            _1797 = 1.0f;  // [sem: expr_sat]
          }
          _1798 = _1797 * _1787;
          if (!or((_685 == 0), _848)) {
            _1802 = _cloudDensityVolumeInfo.y;
            _1804 = ((_1802 & 32) != 0);
            _1806 = 0.0f;
            _1807 = 0.0f;
            _1808 = 0.0f;
            _1809 = 0.0f;
            _1810 = 0;
            while(true) {
              if ((uint)_1810 < (uint)_847) {
                if (!((((int)((uint)(1) << _1810)) & _685) == 0)) {
                  _1819 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1810]._relativeWorldToLocal)[0].x;
                  _1820 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1810]._relativeWorldToLocal)[1].x;
                  _1821 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1810]._relativeWorldToLocal)[2].x;
                  _1823 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1810]._relativeWorldToLocal)[0].y;
                  _1824 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1810]._relativeWorldToLocal)[1].y;
                  _1825 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1810]._relativeWorldToLocal)[2].y;
                  _1827 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1810]._relativeWorldToLocal)[0].z;
                  _1828 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1810]._relativeWorldToLocal)[1].z;
                  _1829 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1810]._relativeWorldToLocal)[2].z;
                  _1831 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1810]._relativeWorldToLocal)[0].w;
                  _1832 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1810]._relativeWorldToLocal)[1].w;
                  _1833 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1810]._relativeWorldToLocal)[2].w;
                  _1837 = mad(_1827, _656, mad(_1823, _655, (_1819 * _654))) + _1831;
                  _1841 = mad(_1828, _656, mad(_1824, _655, (_1820 * _654))) + _1832;
                  _1845 = mad(_1829, _656, mad(_1825, _655, (_1821 * _654))) + _1833;
                  _1847 = abs(_1841);
                  _1853 = max((abs(_1837) + -0.5f), max((_1847 + -0.5f), (abs(_1845) + -0.5f)));
                  if (!(_1853 >= 0.0f)) {
                    _1857 = __3__37__0__0__g_cloudDensityVolumes[_1810]._shapeParameter.y;
                    _1860 = max((saturate(_1857) * 0.5f), 0.0001f);
                    _1863 = saturate((_1860 + _1853) / _1860);  // [sem: expr_sat]
                    _1868 = 1.0f - ((_1863 * _1863) * (3.0f - (_1863 * 2.0f)));
                    if (!(_1868 <= 0.0f)) {
                      bool __defer_1870_1896 = false;
                      if (!(_1804) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_1837 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_1841 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_1845 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_1810)) << 3))), 0))).x) > 0.5f)) {
                        __defer_1870_1896 = true;
                      } else {
                        _2248 = _1806;
                        _2249 = _1807;
                        _2250 = _1808;
                        _2251 = _1809;
                      }
                      if (__defer_1870_1896) {
                        _1897 = __3__37__0__0__g_cloudDensityVolumes[_1810]._shapeParameter.x;
                        _1898 = __3__37__0__0__g_cloudDensityVolumes[_1810]._shapeParameter.z;
                        _1899 = __3__37__0__0__g_cloudDensityVolumes[_1810]._shapeParameter.w;
                        _1901 = __3__37__0__0__g_cloudDensityVolumes[_1810]._macroNoiseParameter.x;
                        _1902 = __3__37__0__0__g_cloudDensityVolumes[_1810]._macroNoiseParameter.y;
                        _1903 = __3__37__0__0__g_cloudDensityVolumes[_1810]._macroNoiseParameter.z;
                        _1904 = __3__37__0__0__g_cloudDensityVolumes[_1810]._macroNoiseParameter.w;
                        _1906 = __3__37__0__0__g_cloudDensityVolumes[_1810]._detailNoiseParameter.x;
                        _1907 = __3__37__0__0__g_cloudDensityVolumes[_1810]._detailNoiseParameter.y;
                        _1908 = __3__37__0__0__g_cloudDensityVolumes[_1810]._detailNoiseParameter.z;
                        _1909 = __3__37__0__0__g_cloudDensityVolumes[_1810]._detailNoiseParameter.w;
                        _1911 = __3__37__0__0__g_cloudDensityVolumes[_1810]._modeParameter.x;
                        _1912 = __3__37__0__0__g_cloudDensityVolumes[_1810]._modeParameter.y;
                        _1914 = __3__37__0__0__g_cloudDensityVolumes[_1810]._vortexParameter.x;
                        _1915 = __3__37__0__0__g_cloudDensityVolumes[_1810]._vortexParameter.y;
                        _1916 = __3__37__0__0__g_cloudDensityVolumes[_1810]._vortexParameter.z;
                        _1917 = __3__37__0__0__g_cloudDensityVolumes[_1810]._vortexParameter.w;
                        _1919 = __3__37__0__0__g_cloudDensityVolumes[_1810]._spiralParameter.x;
                        _1920 = __3__37__0__0__g_cloudDensityVolumes[_1810]._spiralParameter.y;
                        _1921 = __3__37__0__0__g_cloudDensityVolumes[_1810]._spiralParameter.z;
                        _1922 = __3__37__0__0__g_cloudDensityVolumes[_1810]._spiralParameter.w;
                        _1924 = __3__37__0__0__g_cloudDensityVolumes[_1810]._animationParameter.x;
                        _1925 = __3__37__0__0__g_cloudDensityVolumes[_1810]._animationParameter.y;
                        _1926 = __3__37__0__0__g_cloudDensityVolumes[_1810]._animationParameter.z;
                        _1927 = __3__37__0__0__g_cloudDensityVolumes[_1810]._animationParameter.w;
                        _1929 = __3__37__0__0__g_cloudDensityVolumes[_1810]._flowParameter.x;
                        _1930 = __3__37__0__0__g_cloudDensityVolumes[_1810]._flowParameter.y;
                        _1931 = __3__37__0__0__g_cloudDensityVolumes[_1810]._flowParameter.z;
                        _1933 = __3__37__0__0__g_cloudDensityVolumes[_1810]._tornadoParameter.x;
                        _1934 = __3__37__0__0__g_cloudDensityVolumes[_1810]._tornadoParameter.y;
                        _1935 = __3__37__0__0__g_cloudDensityVolumes[_1810]._tornadoParameter.z;
                        _1936 = __3__37__0__0__g_cloudDensityVolumes[_1810]._tornadoParameter.w;
                        _1938 = __3__37__0__0__g_cloudDensityVolumes[_1810]._scatteringTint.x;
                        _1939 = __3__37__0__0__g_cloudDensityVolumes[_1810]._scatteringTint.y;
                        _1940 = __3__37__0__0__g_cloudDensityVolumes[_1810]._scatteringTint.z;
                        bool __defer_1896_1977 = false;
                        if (_1804) {
                          __defer_1896_1977 = true;
                        } else {
                          _1946 = (max(_1902, 0.0f) * 0.5f) + (max(_1899, 0.0001f) - _1898);
                          if (_1911 == 1) {
                            _1968 = (((_1946 + 1.001f) + max(_1924, 0.0f)) + (max(_1917, 0.0f) * 0.5f));
                            _1969 = (1.0f / max(max(_1920, _1921), 0.0001f));
                          } else {
                            if (_1911 == 2) {
                              _1968 = ((_1946 + 0.001f) + max(max(_1933, _1934), 0.0001f));
                              _1969 = 0.0f;
                            } else {
                              _1968 = (_1946 + 1.001f);
                              _1969 = 1.0f;
                            }
                          }
                          _1970 = _1968 * 0.5f;
                          _1971 = _1969 * _1841;
                          if (_1970 > 0.0f) {
                            if (dot(float3(_1837, _1971, _1845), float3(_1837, _1971, _1845)) < (_1970 * _1970)) {
                              __defer_1896_1977 = true;
                            } else {
                              _2248 = _1806;
                              _2249 = _1807;
                              _2250 = _1808;
                              _2251 = _1809;
                            }
                          } else {
                            _2248 = _1806;
                            _2249 = _1807;
                            _2250 = _1808;
                            _2251 = _1809;
                          }
                        }
                        if (__defer_1896_1977) {
                          _1979 = _time.x;
                          _1984 = sqrt((_1845 * _1845) + (_1837 * _1837)) * 2.0f;
                          _1988 = saturate(1.0f - (_1984 / max(_1915, 0.0001f)));  // [sem: expr_sat]
                          _1989 = _1979 * _1927;
                          _1990 = (_1911 == 1);
                          _1991 = (_1911 == 2);
                          bool __defer_1977_2101 = false;
                          bool __defer_1977_2090 = false;
                          if (_1990) {
                            _2068 = exp2(log2(_1988) * max(_1922, 0.0001f));
                            _2070 = max(_1921, 0.0001f);
                            _2074 = _1841 / (((max(_1920, 0.0001f) - _2070) * _2068) + _2070);
                            _2081 = (((_1988 * _1988) * _1914) * ((_1984 * _1916) + _1841)) - (_1988 * _1989);
                            _2082 = sin(_2081);
                            _2083 = cos(_2081);
                            _2086 = (_2083 * _1837) - (_2082 * _1845);
                            _2089 = (_2083 * _1845) + (_2082 * _1837);
                            if (_1991) {
                              _2091 = 0.0f;
                              _2092 = 1.0f;
                              _2093 = _2068;
                              _2094 = _1988;
                              _2095 = _2086;
                              _2096 = _2074;
                              _2097 = _2089;
                              __defer_1977_2090 = true;
                            } else {
                              _2102 = _2068;
                              _2103 = _2086;
                              _2104 = _2074;
                              _2105 = _2089;
                              __defer_1977_2101 = true;
                            }
                          } else {
                            if (_1991) {
                              _1995 = saturate(_1841 + 0.5f);  // [sem: expr_sat]
                              _2001 = max(_1933, 0.0001f);
                              _2004 = ((max(_1934, 0.0001f) - _2001) * exp2(log2(_1995) * max(_1935, 0.0001f))) + _2001;
                              _2006 = atan(_1845 / _1837);
                              _2009 = (_1837 < 0.0f);
                              _2010 = (_1837 == 0.0f);
                              _2011 = (_1845 >= 0.0f);
                              _2012 = (_1845 < 0.0f);
                              _2022 = max(((float)((uint)((uint)(_1912)))), 1.0f);
                              _2023 = _1995 * _1916;
                              _2034 = _2004 * _1909;
                              _2036 = max((_2004 - _2034), 0.0f);
                              _2037 = _1984 - _2036;
                              _2038 = _2036 * (acos(min(max(cos(((((_2023 * -6.2831855f) - _1989) + select(and(_2010, _2011), 1.5707964f, select(and(_2010, _2012), -1.5707964f, select(and(_2009, _2012), (_2006 + -3.1415927f), select(and(_2009, _2011), (_2006 + 3.1415927f), _2006))))) * _2022) + _1919), -1.0f), 1.0f)) / _2022);
                              _2043 = _1984 - _2004;
                              _2052 = saturate(1.0f - (_1984 / _2004));  // [sem: expr_sat]
                              _2055 = ((_2052 + _2023) * _1914) - _1989;
                              _2056 = sin(_2055);
                              _2057 = cos(_2055);
                              _2091 = ((saturate(_1917) * (((-0.0f - _2043) - _2034) + sqrt((_2037 * _2037) + (_2038 * _2038)))) + _2043);
                              _2092 = _2004;
                              _2093 = 0.0f;
                              _2094 = _2052;
                              _2095 = ((_2057 * _1837) - (_2056 * _1845));
                              _2096 = _1841;
                              _2097 = ((_2057 * _1845) + (_2056 * _1837));
                              __defer_1977_2090 = true;
                            } else {
                              _2102 = 0.0f;
                              _2103 = _1837;
                              _2104 = _1841;
                              _2105 = _1845;
                              __defer_1977_2101 = true;
                            }
                          }
                          if (__defer_1977_2090) {
                            _2117 = _2092;
                            _2118 = _2093;
                            _2119 = _2094;
                            _2120 = _2095;
                            _2121 = _2096;
                            _2122 = _2097;
                            _2123 = max(_2091, ((_1847 * 2.0f) + -1.0f));
                          }
                          if (__defer_1977_2101) {
                            _2106 = _2103 * 2.0f;
                            _2107 = _2104 * 2.0f;
                            _2108 = _2105 * 2.0f;
                            _2117 = 1.0f;
                            _2118 = _2102;
                            _2119 = _1988;
                            _2120 = _2103;
                            _2121 = _2104;
                            _2122 = _2105;
                            _2123 = (sqrt(((_2107 * _2107) + (_2106 * _2106)) + (_2108 * _2108)) + -1.0f);
                          }
                          if (_1902 > 0.0f) {
                            _2126 = _1979 * _1925;
                            _2130 = max(_1901, 0.0001f);
                            _2148 = (_2123 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_2126 * _1929) + _1903) + (_2130 * _2120)), (((_2126 * _1930) + _1904) + (_2130 * _2121)), (((_2126 * _1931) + _1908) + (_2130 * _2122))), 0.0f)).x) + -0.5f) * _1902));
                          } else {
                            _2148 = _2123;
                          }
                          if (and(_1990, (_1917 > 0.0f))) {
                            _2153 = atan(_1845 / _1837);
                            _2156 = (_1837 < 0.0f);
                            _2157 = (_1837 == 0.0f);
                            _2158 = (_1845 >= 0.0f);
                            _2159 = (_1845 < 0.0f);
                            _2181 = (_2148 - (((_1917 * 0.5f) * _2119) * cos(((((_1984 * _1916) - _1989) + select(and(_2157, _2158), 1.5707964f, select(and(_2157, _2159), -1.5707964f, select(and(_2156, _2159), (_2153 + -3.1415927f), select(and(_2156, _2158), (_2153 + 3.1415927f), _2153))))) * max(((float)((uint)((uint)(_1912)))), 1.0f)) + _1919)));
                          } else {
                            _2181 = _2148;
                          }
                          if (and(_1991, (_1936 > 0.0f))) {
                            _2189 = max(_2181, ((_2117 * _1936) - _1984));
                          } else {
                            _2189 = _2181;
                          }
                          _2191 = max(_1899, 0.0001f);
                          _2197 = saturate((((_1898 - (_2118 * _1924)) + _2189) + _2191) / (_2191 * 2.0f));  // [sem: expr_sat]
                          _2202 = 1.0f - ((_2197 * _2197) * (3.0f - (_2197 * 2.0f)));
                          if (!or((_2202 >= 1.0f), or((_1907 <= 0.0f), (_2202 <= 0.0f)))) {
                            _2209 = _1979 * _1926;
                            _2213 = max(_1906, 0.0001f);
                            // [sem: expr_sat]
                            _2237 = saturate(_2202 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_2209 * _1929) + _1903) + (_2213 * _2120)), (((_2209 * _1930) + _1904) + (_2213 * _2121)), (((_2209 * _1931) + _1908) + (_2213 * _2122))), 0.0f)).x) * _1907) * saturate(1.0f - abs((_2202 * 2.0f) + -1.0f))));
                          } else {
                            _2237 = _2202;  // [sem: expr_sat]
                          }
                          _2239 = (_1868 * _1897) * _2237;
                          _2248 = (_2239 + _1806);
                          _2249 = ((_2239 * _1938) + _1807);
                          _2250 = ((_2239 * _1939) + _1808);
                          _2251 = ((_2239 * _1940) + _1809);
                        }
                      }
                    } else {
                      _2248 = _1806;
                      _2249 = _1807;
                      _2250 = _1808;
                      _2251 = _1809;
                    }
                  } else {
                    _2248 = _1806;
                    _2249 = _1807;
                    _2250 = _1808;
                    _2251 = _1809;
                  }
                } else {
                  _2248 = _1806;
                  _2249 = _1807;
                  _2250 = _1808;
                  _2251 = _1809;
                }
                _2252 = (int)(_1810) + (int)(1);
                if ((uint)_2252 < (uint)16) {
                  _1806 = _2248;
                  _1807 = _2249;
                  _1808 = _2250;
                  _1809 = _2251;
                  _1810 = _2252;
                  continue;
                } else {
                  _2255 = _2248;
                  _2256 = _2249;
                  _2257 = _2250;
                  _2258 = _2251;
                }
              } else {
                _2255 = _1806;
                _2256 = _1807;
                _2257 = _1808;
                _2258 = _1809;
              }
              break;
              break;
            }
            if (_2255 > 1e-06f) {
              _2261 = max(_2255, 1e-06f);
              _2266 = (_2256 / _2261);
              _2267 = (_2257 / _2261);
              _2268 = (_2258 / _2261);
            } else {
              _2266 = 1.0f;
              _2267 = 1.0f;
              _2268 = 1.0f;
            }
            _2271 = saturate(_2255);  // [sem: _2255_sat]
            _2272 = _2266;
            _2273 = _2267;
            _2274 = _2268;
          } else {
            _2271 = 0.0f;  // [sem: _2255_sat]
            _2272 = 1.0f;
            _2273 = 1.0f;
            _2274 = 1.0f;
          }
          _2275 = _2271 + _1798;
          if (_2275 > 1e-06f) {
            _2284 = max(_2275, 1e-06f);
            _2289 = (((_2272 * _2271) + _1798) / _2284);
            _2290 = (((_2273 * _2271) + _1798) / _2284);
            _2291 = (((_2274 * _2271) + _1798) / _2284);
          } else {
            _2289 = 1.0f;
            _2290 = 1.0f;
            _2291 = 1.0f;
          }
          _2292 = saturate(_2275);  // [sem: _2275_sat]
          _2293 = _viewPos.y;
          _2294 = _655 - _2293;
          _2297 = sqrt(_1593 + (_2294 * _2294));
          _2301 = _heightFogScale;
          _2303 = max(1e-06f, (_2301 * 0.0025f));
          _2304 = _cloudScroll.x;
          _2305 = _cloudScroll.y;
          _2306 = _2303 * _2304;
          _2307 = _2303 * _2305;
          _2308 = _2303 * _654;
          _2309 = _2303 * _655;
          _2310 = _2303 * _656;
          _2312 = _heightScaleMin;
          _2313 = _heightScaleMax;
          // [sem: _3__36__0__0__g_texCloudDetail_sampleLod]
          _2336 = __3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_2308 * 6.393882f) - (_2306 * 1.871f)), (_2309 * 6.393882f), ((_2310 * 6.393882f) - (_2307 * 1.871f))), 0.0f);
          _2342 = _heightFogNoiseRange_reserved.x;
          _2344 = saturate(1.0f - _2342);  // [sem: expr_sat]
          _2350 = _heightFogDensityVolumeInfo.x;
          _2352 = select(((uint)_2350 < (uint)17), _2350, 0);
          if (!or((_693 == 0), (_2352 == 0))) {
            _2358 = 0.0f;
            _2359 = 0.0f;
            _2360 = 0.0f;
            _2361 = 0.0f;
            _2362 = 0.0f;
            _2363 = 0.0f;
            _2364 = 0.0f;
            _2365 = 0.0f;
            _2366 = 0;
            while(true) {
              if ((uint)_2366 < (uint)_2352) {
                if (!((((int)((uint)(1) << _2366)) & _693) == 0)) {
                  _2375 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_2366]._relativeWorldToLocal)[0].x;
                  _2376 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_2366]._relativeWorldToLocal)[1].x;
                  _2377 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_2366]._relativeWorldToLocal)[2].x;
                  _2379 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_2366]._relativeWorldToLocal)[0].y;
                  _2380 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_2366]._relativeWorldToLocal)[1].y;
                  _2381 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_2366]._relativeWorldToLocal)[2].y;
                  _2383 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_2366]._relativeWorldToLocal)[0].z;
                  _2384 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_2366]._relativeWorldToLocal)[1].z;
                  _2385 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_2366]._relativeWorldToLocal)[2].z;
                  _2387 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_2366]._relativeWorldToLocal)[0].w;
                  _2388 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_2366]._relativeWorldToLocal)[1].w;
                  _2389 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_2366]._relativeWorldToLocal)[2].w;
                  _2391 = __3__37__0__0__g_heightFogDensityVolumes[_2366]._fogParameter.x;
                  _2392 = __3__37__0__0__g_heightFogDensityVolumes[_2366]._fogParameter.y;
                  _2393 = __3__37__0__0__g_heightFogDensityVolumes[_2366]._fogParameter.z;
                  _2394 = __3__37__0__0__g_heightFogDensityVolumes[_2366]._fogParameter.w;
                  _2396 = __3__37__0__0__g_heightFogDensityVolumes[_2366]._maskParameter.y;
                  _2398 = __3__37__0__0__g_heightFogDensityVolumes[_2366]._shapeParameter.x;
                  _2399 = __3__37__0__0__g_heightFogDensityVolumes[_2366]._shapeParameter.z;
                  _2401 = __3__37__0__0__g_heightFogDensityVolumes[_2366]._scatteringTint.x;
                  _2402 = __3__37__0__0__g_heightFogDensityVolumes[_2366]._scatteringTint.y;
                  _2403 = __3__37__0__0__g_heightFogDensityVolumes[_2366]._scatteringTint.z;
                  _2407 = mad(_2383, _656, mad(_2379, _655, (_2375 * _654))) + _2387;
                  _2411 = mad(_2384, _656, mad(_2380, _655, (_2376 * _654))) + _2388;
                  _2415 = mad(_2385, _656, mad(_2381, _655, (_2377 * _654))) + _2389;
                  _2417 = saturate(_2398) * 0.5f;
                  _2421 = 0.5f - _2417;
                  _2422 = abs(_2407) - _2421;
                  _2423 = abs(_2411) - _2421;
                  _2424 = abs(_2415) - _2421;
                  _2425 = max(_2422, 0.0f);
                  _2426 = max(_2423, 0.0f);
                  _2427 = max(_2424, 0.0f);
                  _2438 = min(max(_2422, max(_2423, _2424)), 0.0f) + (sqrt(((_2426 * _2426) + (_2425 * _2425)) + (_2427 * _2427)) - _2417);
                  if (!(_2438 >= 0.0f)) {
                    _2441 = __3__37__0__0__g_heightFogDensityVolumes[_2366]._shapeParameter.y;
                    _2442 = __3__37__0__0__g_heightFogDensityVolumes[_2366]._maskParameter.x;
                    _2445 = max((saturate(_2442) * 0.5f), 0.0001f);
                    _2447 = saturate(_2441) * 0.25f;
                    bool __branch_chain_2440;
                    if (!(_2447 > 0.0f)) {
                      _2467 = _2438;
                      __branch_chain_2440 = true;
                    } else {
                      if (!(_2438 > ((-0.0f - _2445) - _2447))) {
                        _2467 = _2438;
                        __branch_chain_2440 = true;
                      } else {
                        _2454 = max(_2399, 0.0001f);
                        _2464 = ((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_2454 * _2407), (_2454 * _2411), (_2454 * _2415)), 0.0f)).x)) * _2447) + _2438;
                        if (!(_2464 >= 0.0f)) {
                          _2467 = _2464;
                          __branch_chain_2440 = true;
                        } else {
                          _2477 = 0.0f;
                          __branch_chain_2440 = false;
                        }
                      }
                    }
                    if (__branch_chain_2440) {
                      _2470 = saturate((_2467 + _2445) / _2445);  // [sem: expr_sat]
                      _2477 = (1.0f - ((_2470 * _2470) * (3.0f - (_2470 * 2.0f))));
                    }
                  } else {
                    _2477 = 0.0f;
                  }
                  _2478 = _2477 * _2396;
                  if (!(_2478 <= 0.0f)) {
                    _2497 = (_2478 + _2358);
                    _2498 = ((_2478 * _2391) + _2359);
                    _2499 = ((_2478 * _2392) + _2360);
                    _2500 = ((_2478 * _2393) + _2361);
                    _2501 = ((_2478 * _2394) + _2362);
                    _2502 = ((_2478 * _2401) + _2363);
                    _2503 = ((_2478 * _2402) + _2364);
                    _2504 = ((_2478 * _2403) + _2365);
                  } else {
                    _2497 = _2358;
                    _2498 = _2359;
                    _2499 = _2360;
                    _2500 = _2361;
                    _2501 = _2362;
                    _2502 = _2363;
                    _2503 = _2364;
                    _2504 = _2365;
                  }
                } else {
                  _2497 = _2358;
                  _2498 = _2359;
                  _2499 = _2360;
                  _2500 = _2361;
                  _2501 = _2362;
                  _2502 = _2363;
                  _2503 = _2364;
                  _2504 = _2365;
                }
                _2505 = (int)(_2366) + (int)(1);
                if ((uint)_2505 < (uint)16) {
                  _2358 = _2497;
                  _2359 = _2498;
                  _2360 = _2499;
                  _2361 = _2500;
                  _2362 = _2501;
                  _2363 = _2502;
                  _2364 = _2503;
                  _2365 = _2504;
                  _2366 = _2505;
                  continue;
                } else {
                  _2508 = _2497;
                  _2509 = _2498;
                  _2510 = _2499;
                  _2511 = _2500;
                  _2512 = _2501;
                  _2513 = _2502;
                  _2514 = _2503;
                  _2515 = _2504;
                }
              } else {
                _2508 = _2358;
                _2509 = _2359;
                _2510 = _2360;
                _2511 = _2361;
                _2512 = _2362;
                _2513 = _2363;
                _2514 = _2364;
                _2515 = _2365;
              }
              break;
              break;
            }
            if (_2508 > 1e-06f) {
              _2518 = 1.0f / _2508;
              _2528 = (_2518 * _2513);
              _2529 = (_2518 * _2514);
              _2530 = (_2518 * _2515);
              _2531 = (_2518 * _2512);
              _2532 = (_2518 * _2509);
              _2533 = (_2518 * _2510);
              _2534 = (_2518 * _2511);
              _2535 = saturate(_2508);  // [sem: _2508_sat]
            } else {
              _2528 = 1.0f;
              _2529 = 1.0f;
              _2530 = 1.0f;
              _2531 = 1.0f;
              _2532 = 0.0f;
              _2533 = 0.0f;
              _2534 = 0.0f;
              _2535 = 0.0f;  // [sem: _2508_sat]
            }
          } else {
            _2528 = 1.0f;
            _2529 = 1.0f;
            _2530 = 1.0f;
            _2531 = 1.0f;
            _2532 = 0.0f;
            _2533 = 0.0f;
            _2534 = 0.0f;
            _2535 = 0.0f;  // [sem: _2508_sat]
          }
          _2536 = saturate(_2271);  // [sem: _2255_sat_sat]
          _2538 = (1.0f - _2536) * _2535;
          _2545 = (_2536 * (_2289 - _2528)) + _2528;
          _2546 = (_2536 * (_2290 - _2529)) + _2529;
          _2547 = (_2536 * (_2291 - _2530)) + _2530;
          _2548 = _heightFogFalloff;
          _2555 = _heightFogBaseline;
          _2561 = _heightFogDensity;
          _2562 = exp2((_2548 * -0.14426951f) * max(0.001f, (_1579 - _2555))) * _2561;
          _2568 = exp2((_2534 * -0.14426951f) * max(0.001f, (_1579 - _2533))) * _2532;
          _2576 = (((_2538 * (_2531 + -1.0f)) + 1.0f) * _678.y) * exp2((((_2538 * (_2534 - _2548)) + _2548) * -0.14426951f) * max(0.001f, ((_1579 - _2312) - ((_2313 - _2312) * _678.z))));
          _2577 = _2568 * _2538;
          _2580 = _2576 + (_2562 * (1.0f - _2538));
          _2581 = _2580 + _2577;
          _2582 = (_2581 > 1e-06f);
          if (_2582) {
            _2604 = ((_2580 + (_2577 * _2545)) / _2581);
            _2605 = ((_2580 + (_2577 * _2546)) / _2581);
            _2606 = ((_2580 + (_2577 * _2547)) / _2581);
          } else {
            _2604 = (((_2545 + -1.0f) * _2538) + 1.0f);
            _2605 = (((_2546 + -1.0f) * _2538) + 1.0f);
            _2606 = (((_2547 + -1.0f) * _2538) + 1.0f);
          }
          _2608 = select(_2582, (_2577 / _2581), _2538);
          _2615 = ((saturate(_2297 * 0.0078125f) * 2.0f) * ((((1.0f - _2344) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_2308 * 0.5127f) - _2306), (_2309 * 0.5127f), ((_2310 * 0.5127f) - _2307)), 0.0f)).x))) * (((0.5f - _2336.x) * saturate((_2297 + -300.0f) * 0.0025f)) + _2336.x)) + _2344)) * ((lerp(_2562, _2568, _2538)) + _2576);
          _2616 = _655 - _710;
          _2618 = (_1598 + _2616) / _723;
          if (!(_1577 > 0.0f)) {
            _2622 = _moonDirection.y;
            if (!(_1577 > _2622)) {
              _2625 = _moonDirection.x;
              _2626 = _moonDirection.z;
              _2628 = _2625;
              _2629 = _2622;
              _2630 = _2626;
            } else {
              _2628 = _1576;
              _2629 = _1577;
              _2630 = _1578;
            }
          } else {
            _2628 = _1576;
            _2629 = _1577;
            _2630 = _1578;
          }
          _2631 = (_2629 > 0.0f);
          _2640 = ((0.5f - (((float)((int)((int)((int)(uint)(_2631)) - (int)((int)(uint)((int)(_2629 < 0.0f)))))) * 0.5f)) * _723) + _1599;
          if (_655 < _1599) {
            _2643 = dot(float3(0.0f, 1.0f, 0.0f), float3(_2628, _2629, _2630));
            _2649 = select((abs(_2643) < 1e-08f), 1e+08f, ((_2640 - dot(float3(0.0f, 1.0f, 0.0f), float3(_654, _655, _656))) / _2643));
            _2655 = ((_2649 * _2628) + _654);
            _2656 = _2640;
            _2657 = ((_2649 * _2630) + _656);
          } else {
            _2655 = _654;
            _2656 = _655;
            _2657 = _656;
          }
          _2670 = _cloudScatteringCoefficient;
          _2671 = _2670 / _649;
          _2676 = abs(_2629);
          _2678 = saturate(_2676 * 4.0f);  // [sem: expr_sat]
          _2680 = (_2678 * _2678) * exp2(((_649 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3((((_2655 - _701) * 5e-05f) + 0.5f), ((_2656 - _710) / _723), (((_2657 - _702) * 5e-05f) + 0.5f)), 0.0f)).x)) * _2671);
          _2686 = ((1.0f - _2680) * saturate((_2616 - _723) * 0.1f)) + _2680;
          _2689 = -0.0f - _2671;
          _2690 = (log2(_2686) * 0.6931472f) / _2689;
          _2694 = (log2(max(_2686, 0.5f)) * 0.6931472f) / _2689;
          bool __branch_chain_2654;
          if (and((_2618 >= 0.0f), (_2618 <= 1.0f))) {
            _2701 = 16;
            __branch_chain_2654 = true;
          } else {
            if (_2271 > 0.001f) {
              _2701 = 8;
              __branch_chain_2654 = true;
            } else {
              _5142 = _2690;
              _5143 = _2694;
              __branch_chain_2654 = false;
            }
          }
          if (__branch_chain_2654) {
            if (_2292 > 0.001f) {
              _2705 = _cloudDensityVolumeInfo.y;
              if (or((!(_2271 > 0.001f)), ((_2701 & _2705) == 0))) {
                _2799 = (_655 - _1599) / _723;
                if (and(and((_2799 >= 0.0f), (_2799 <= 1.0f)), (_2676 > 0.001f))) {
                  _2814 = min(300.0f, (((_1599 - _655) + select(_2631, _723, 0.0f)) / _2629));
                } else {
                  _2814 = 300.0f;
                }
                if (!((uint)((int)((uint)((uint)(_845)) + (uint)(-1))) > (uint)15)) {
                  if ((_2705 & 1) == 0) {
                    _3019 = 0.0f;
                    _3020 = 3.4028235e+38f;
                    _3021 = ((int)((uint)((uint)(1) << (_845 & 31)) + (uint)(-1)));
                  } else {
                    _2826 = 0;
                    _2827 = 3.4028235e+38f;
                    _2828 = 0.0f;
                    _2829 = 0;
                    while(true) {
                      if ((uint)_2826 < (uint)_845) {
                        _2834 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2826]._relativeWorldToLocal)[0].x;
                        _2835 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2826]._relativeWorldToLocal)[1].x;
                        _2836 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2826]._relativeWorldToLocal)[2].x;
                        _2838 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2826]._relativeWorldToLocal)[0].y;
                        _2839 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2826]._relativeWorldToLocal)[1].y;
                        _2840 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2826]._relativeWorldToLocal)[2].y;
                        _2842 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2826]._relativeWorldToLocal)[0].z;
                        _2843 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2826]._relativeWorldToLocal)[1].z;
                        _2844 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2826]._relativeWorldToLocal)[2].z;
                        _2846 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2826]._relativeWorldToLocal)[0].w;
                        _2847 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2826]._relativeWorldToLocal)[1].w;
                        _2848 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2826]._relativeWorldToLocal)[2].w;
                        _2852 = mad(_2842, _656, mad(_2838, _655, (_2834 * _654))) + _2846;
                        _2856 = mad(_2843, _656, mad(_2839, _655, (_2835 * _654))) + _2847;
                        _2860 = mad(_2844, _656, mad(_2840, _655, (_2836 * _654))) + _2848;
                        _2863 = mad(_2842, _2630, mad(_2838, _2629, (_2834 * _2628)));
                        _2866 = mad(_2843, _2630, mad(_2839, _2629, (_2835 * _2628)));
                        _2869 = mad(_2844, _2630, mad(_2840, _2629, (_2836 * _2628)));
                        _2870 = abs(_2863);
                        bool __defer_2831_2875 = false;
                        if (!(_2870 < 1e-06f) || !(abs(_2852) > 0.5f)) {
                          __defer_2831_2875 = true;
                        } else {
                          _3009 = _2827;
                          _3010 = _2828;
                          _3011 = _2829;
                        }
                        if (__defer_2831_2875) {
                          _2876 = abs(_2866);
                          bool __defer_2875_2881 = false;
                          if (!(_2876 < 1e-06f) || !(abs(_2856) > 0.5f)) {
                            __defer_2875_2881 = true;
                          } else {
                            _3009 = _2827;
                            _3010 = _2828;
                            _3011 = _2829;
                          }
                          if (__defer_2875_2881) {
                            _2882 = abs(_2869);
                            bool __defer_2881_2887 = false;
                            if (!(_2882 < 1e-06f) || !(abs(_2860) > 0.5f)) {
                              __defer_2881_2887 = true;
                            } else {
                              _3009 = _2827;
                              _3010 = _2828;
                              _3011 = _2829;
                            }
                            if (__defer_2881_2887) {
                              _2897 = max(_2870, 1e-06f) * select((_2863 < 0.0f), -1.0f, 1.0f);
                              _2898 = max(_2876, 1e-06f) * select((_2866 < 0.0f), -1.0f, 1.0f);
                              _2899 = max(_2882, 1e-06f) * select((_2869 < 0.0f), -1.0f, 1.0f);
                              _2903 = (-0.5f - _2852) / _2897;
                              _2904 = (-0.5f - _2856) / _2898;
                              _2905 = (-0.5f - _2860) / _2899;
                              _2909 = (0.5f - _2852) / _2897;
                              _2910 = (0.5f - _2856) / _2898;
                              _2911 = (0.5f - _2860) / _2899;
                              _2922 = max(max(max(min(_2903, _2909), min(_2904, _2910)), min(_2905, _2911)), 0.0f);
                              _2923 = min(min(min(max(_2903, _2909), max(_2904, _2910)), max(_2905, _2911)), 3.4028235e+38f);
                              if (!(_2923 < _2922)) {
                                _2927 = __3__37__0__0__g_cloudDensityVolumes[_2826]._shapeParameter.z;
                                _2928 = __3__37__0__0__g_cloudDensityVolumes[_2826]._shapeParameter.w;
                                _2930 = __3__37__0__0__g_cloudDensityVolumes[_2826]._macroNoiseParameter.y;
                                _2932 = __3__37__0__0__g_cloudDensityVolumes[_2826]._modeParameter.x;
                                _2935 = __3__37__0__0__g_cloudDensityVolumes[_2826]._tornadoParameter.x;
                                _2936 = __3__37__0__0__g_cloudDensityVolumes[_2826]._tornadoParameter.y;
                                _2941 = (max(_2930, 0.0f) * 0.5f) + (max(_2928, 0.0001f) - _2927);
                                if (_2932 == 1) {
                                  _2946 = __3__37__0__0__g_cloudDensityVolumes[_2826]._animationParameter.x;
                                  _2947 = __3__37__0__0__g_cloudDensityVolumes[_2826]._spiralParameter.z;
                                  _2948 = __3__37__0__0__g_cloudDensityVolumes[_2826]._spiralParameter.y;
                                  _2950 = __3__37__0__0__g_cloudDensityVolumes[_2826]._vortexParameter.w;
                                  _2969 = (((_2941 + 1.001f) + max(_2946, 0.0f)) + (max(_2950, 0.0f) * 0.5f));
                                  _2970 = (1.0f / max(max(_2948, _2947), 0.0001f));
                                } else {
                                  if (_2932 == 2) {
                                    _2969 = ((_2941 + 0.001f) + max(max(_2935, _2936), 0.0001f));
                                    _2970 = 0.0f;
                                  } else {
                                    _2969 = (_2941 + 1.001f);
                                    _2970 = 1.0f;
                                  }
                                }
                                _2971 = _2969 * 0.5f;
                                if (!(_2971 <= 0.0f)) {
                                  _2974 = _2970 * _2856;
                                  _2975 = _2970 * _2866;
                                  _2976 = dot(float3(_2863, _2975, _2869), float3(_2863, _2975, _2869));
                                  _2979 = dot(float3(_2852, _2974, _2860), float3(_2852, _2974, _2860)) - (_2971 * _2971);
                                  bool __defer_2973_2999 = false;
                                  if (_2976 < 1e-12f) {
                                    _3000 = (_2979 < 0.0f);
                                    _3001 = _2922;
                                    _3002 = _2923;
                                    __defer_2973_2999 = true;
                                  } else {
                                    _2984 = dot(float3(_2852, _2974, _2860), float3(_2863, _2975, _2869));
                                    _2987 = (_2984 * _2984) - (_2979 * _2976);
                                    if (!(_2987 < 0.0f)) {
                                      _2990 = sqrt(_2987);
                                      _2994 = max(_2922, (((-0.0f - _2984) - _2990) / _2976));
                                      _2997 = min(_2923, ((_2990 - _2984) / _2976));
                                      _3000 = (_2997 >= _2994);
                                      _3001 = _2994;
                                      _3002 = _2997;
                                      __defer_2973_2999 = true;
                                    } else {
                                      _3009 = _2827;
                                      _3010 = _2828;
                                      _3011 = _2829;
                                    }
                                  }
                                  if (__defer_2973_2999) {
                                    if (_3000) {
                                      _3009 = min(_2827, _3001);
                                      _3010 = max(_2828, _3002);
                                      _3011 = ((int)(_2829) | (int)((int)((uint)(1) << _2826)));
                                    } else {
                                      _3009 = _2827;
                                      _3010 = _2828;
                                      _3011 = _2829;
                                    }
                                  }
                                } else {
                                  _3009 = _2827;
                                  _3010 = _2828;
                                  _3011 = _2829;
                                }
                              } else {
                                _3009 = _2827;
                                _3010 = _2828;
                                _3011 = _2829;
                              }
                            }
                          }
                        }
                        _3012 = (int)(_2826) + (int)(1);
                        if ((uint)_3012 < (uint)16) {
                          _2826 = _3012;
                          _2827 = _3009;
                          _2828 = _3010;
                          _2829 = _3011;
                          continue;
                        } else {
                          _3015 = _3009;
                          _3016 = _3010;
                          _3017 = _3011;
                        }
                      } else {
                        _3015 = _2827;
                        _3016 = _2828;
                        _3017 = _2829;
                      }
                      _3019 = _3015;
                      _3020 = _3016;
                      _3021 = _3017;
                      break;
                    }
                  }
                } else {
                  _3019 = 3.4028235e+38f;
                  _3020 = 0.0f;
                  _3021 = 0;
                }
                _3022 = _2814 * 0.2f;
                _3026 = _2814 * 0.1f;
                _3034 = 0.0f;
                _3035 = _3022;
                _3036 = (_3022 * _2628);
                _3037 = (_3022 * _2629);
                _3038 = (_3022 * _2630);
                _3039 = _3026;
                _3040 = ((_3026 * _2628) + _654);
                _3041 = ((_3026 * _2629) + _655);
                _3042 = ((_3026 * _2630) + _656);
                _3043 = 0;
                while(true) {
                  _3047 = select(and((_3039 >= _3019), (_3039 <= _3020)), _3021, 0);
                  _3048 = _3041 + _725;
                  _3052 = (_3042 * _3042) + (_3040 * _3040);
                  _3056 = _earthRadius;
                  _3057 = -0.0f - _3056;
                  _3058 = sqrt(_3052 + (_3048 * _3048)) - _3056;
                  _3060 = _viewPos.x;
                  _3061 = _viewPos.z;
                  _3062 = _3040 - _3060;
                  _3063 = _3042 - _3061;
                  _3067 = sqrt((_3062 * _3062) + (_3063 * _3063));
                  _3069 = _cloudAltitude;
                  _3073 = max(((_3067 * _3067) + -400000.0f), 0.0f) * 1e-06f;
                  _3077 = _cloudThickness;
                  _3078 = ((_3058 - _3069) + _3073) / _3077;
                  _3079 = (_3047 == 0);
                  bool __defer_3033_3775 = false;
                  bool __defer_3033_3092 = false;
                  if (!(_3079) || ((_3079) && (!(or((_3078 < 0.0f), (_3078 > 1.0f)))))) {
                    __defer_3033_3092 = true;
                  } else {
                    bool __branch_chain_3084;
                    if (!and((_3039 > _3020), (_3058 > (_3077 + _3069)))) {
                      _3776 = _3034;
                      __branch_chain_3084 = true;
                    } else {
                      if (!(dot(float3(_3040, _3048, _3042), float3(_2628, _2629, _2630)) >= 0.0f)) {
                        _3776 = _3034;
                        __branch_chain_3084 = true;
                      } else {
                        _3788 = _3034;
                        __branch_chain_3084 = false;
                      }
                    }
                    if (__branch_chain_3084) {
                      __defer_3033_3775 = true;
                    }
                  }
                  if (__defer_3033_3092) {
                    _3093 = _3069 - _3073;
                    _3095 = _cloudAlpha;
                    _3097 = _cloudDetailScale;
                    _3098 = _3097 * 0.004f;
                    _3099 = _cloudDetailRatio;
                    _3100 = _cloudBaseScale;
                    _3101 = _3100 * 0.0004f;
                    _3102 = _cloudBaseContrast;
                    _3103 = _3056 + _3041;
                    _3109 = ((_3057 - _3093) + sqrt(_3052 + (_3103 * _3103))) / _3077;
                    if (!or((_3109 < 0.0f), (_3109 > 1.0f))) {
                      _3116 = _cloudBaseDensity;
                      _3122 = _cloudSeed;
                      _3124 = _time.x;
                      _3125 = _cloudFlow;
                      _3126 = _cloudScrollMultiplier;
                      _3130 = (((_3126 * 0.001f) * _3125) * _3124) + _3122;
                      _3131 = _3041 - _3093;
                      _3132 = _3101 * _3040;
                      _3134 = _3101 * _3042;
                      _3135 = (_3101 * _3131) - _3130;
                      _3137 = _cloudScroll.x;
                      _3138 = _cloudScroll.y;
                      _3139 = _3100 * -0.0019999999f;
                      _3140 = _3137 * _3139;
                      _3141 = _3138 * _3139;
                      _3148 = _3137 * _3101;
                      _3149 = _3138 * _3101;
                      _3152 = (_3148 * -0.9863413f) - (_3149 * 0.3600427f);
                      _3155 = (_3148 * 0.3600427f) - (_3149 * 0.9863413f);
                      _3169 = 1.0f - sqrt(saturate((1.0f - _3109) * 1.4285715f));
                      _3171 = saturate(_3109 * 10.0f);  // [sem: expr_sat]
                      _3175 = max((_3169 * 0.5f), ((_3169 * _3169) * _3169));
                      _3176 = (_3102 * 10.0f) + 1.0f;
                      _3178 = (_678.x + -1.55f) + (saturate((_3116 * 0.5f) + 0.175f) * 3.0f);
                      _3188 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_3132 * 0.7f) + 0.37f) + _3152), (_3135 + 0.29f), (((_3134 * 0.7f) + 0.71f) + _3155)), 0.0f)).x) + -0.5f) + (_3178 / _3176)) * ((_3102 * 12.857142f) + 1.2857143f)) - _3175) * _3171;
                      _3195 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_3140 + _3132), _3135, (_3141 + _3134)), 0.0f)).x) + -0.5f) * _3176) + _3178) - _3175) * _3171;
                      if (!and((_3188 <= 0.0f), (_3195 <= 0.0f))) {
                        _3200 = _3098 * _3040;
                        _3202 = _3098 * _3042;
                        _3203 = _3098 / _3101;
                        _3208 = (_3098 * _3131) - (_3203 * _3130);
                        _3217 = saturate(max((_3067 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                        _3219 = 1.884f - (_3217 * 1.413f);
                        _3220 = _3219 * _3098;
                        _3221 = _3220 * _3040;
                        _3223 = _3220 * _3042;
                        _3227 = -1.2355001f - (_3217 * 0.7065f);
                        _3228 = _3148 * _3227;
                        _3229 = _3149 * _3227;
                        _3237 = (_3220 * _3131) - ((_3130 * 4.355f) * _3203);
                        _3245 = (saturate(_3109 * 4.0f) * 0.8f) + 0.2f;
                        _3246 = (((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_3228 + (_3219 * _3140)) * _3203) + _3221), _3237, (((_3229 + (_3219 * _3141)) * _3203) + _3223)), 0.0f)).x) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_3203 * _3140) + _3200), _3208, ((_3203 * _3141) + _3202)), 0.0f)).x))) * _3245;
                        _3247 = _3152 * 1.4285715f;
                        _3248 = _3155 * 1.4285715f;
                        [branch]
                        if (_3188 > 0.0f) {
                          _3271 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_3203 * _3247) + _3200), _3208, ((_3203 * _3248) + _3202)), 0.0f)).x)) * _3245) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_3228 + (_3219 * _3247)) * _3203) + _3221), _3237, (((_3229 + (_3219 * _3248)) * _3203) + _3223)), 0.0f)).x));
                        } else {
                          _3271 = 0.0f;
                        }
                        _3274 = ((_3217 * 0.4f) + 0.1f) * _3099;
                        _3275 = _3271 * _3274;
                        _3280 = _3246 * _3274;
                        _3285 = _3271 * _3099;
                        _3290 = _3246 * _3099;
                        _3306 = ((1.0f - ((1.0f - saturate((_3195 - _3280) / (1.0f - _3280))) * (1.0f - saturate((_3188 - _3275) / (1.0f - _3275))))) * _3095);
                        _3307 = ((1.0f - ((1.0f - saturate((_3195 - _3290) / (1.0f - _3290))) * (1.0f - saturate((_3188 - _3285) / (1.0f - _3285))))) * _3095);
                      } else {
                        _3306 = 0.0f;
                        _3307 = 0.0f;
                      }
                    } else {
                      _3306 = 0.0f;
                      _3307 = 0.0f;
                    }
                    _3309 = _cloudDensityVolumeInfo.x;
                    _3311 = select(((uint)_3309 < (uint)17), _3309, 0);
                    if (!or(_3079, (_3311 == 0))) {
                      _3315 = _cloudDensityVolumeInfo.y;
                      _3317 = ((_3315 & 32) != 0);
                      _3319 = 0.0f;
                      _3320 = 0;
                      while(true) {
                        if ((uint)_3320 < (uint)_3311) {
                          if (!((((int)((uint)(1) << _3320)) & _3047) == 0)) {
                            _3329 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3320]._relativeWorldToLocal)[0].x;
                            _3330 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3320]._relativeWorldToLocal)[1].x;
                            _3331 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3320]._relativeWorldToLocal)[2].x;
                            _3333 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3320]._relativeWorldToLocal)[0].y;
                            _3334 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3320]._relativeWorldToLocal)[1].y;
                            _3335 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3320]._relativeWorldToLocal)[2].y;
                            _3337 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3320]._relativeWorldToLocal)[0].z;
                            _3338 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3320]._relativeWorldToLocal)[1].z;
                            _3339 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3320]._relativeWorldToLocal)[2].z;
                            _3341 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3320]._relativeWorldToLocal)[0].w;
                            _3342 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3320]._relativeWorldToLocal)[1].w;
                            _3343 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3320]._relativeWorldToLocal)[2].w;
                            _3347 = mad(_3337, _3042, mad(_3333, _3041, (_3329 * _3040))) + _3341;
                            _3351 = mad(_3338, _3042, mad(_3334, _3041, (_3330 * _3040))) + _3342;
                            _3355 = mad(_3339, _3042, mad(_3335, _3041, (_3331 * _3040))) + _3343;
                            _3357 = abs(_3351);
                            _3363 = max((abs(_3347) + -0.5f), max((_3357 + -0.5f), (abs(_3355) + -0.5f)));
                            if (!(_3363 >= 0.0f)) {
                              _3367 = __3__37__0__0__g_cloudDensityVolumes[_3320]._shapeParameter.y;
                              _3370 = max((saturate(_3367) * 0.5f), 0.0001f);
                              _3373 = saturate((_3370 + _3363) / _3370);  // [sem: expr_sat]
                              _3378 = 1.0f - ((_3373 * _3373) * (3.0f - (_3373 * 2.0f)));
                              if (!(_3378 <= 0.0f)) {
                                bool __defer_3380_3406 = false;
                                if (!(_3317) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_3347 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_3351 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_3355 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_3320)) << 3))), 0))).x) > 0.5f)) {
                                  __defer_3380_3406 = true;
                                } else {
                                  _3749 = _3319;
                                }
                                if (__defer_3380_3406) {
                                  _3407 = __3__37__0__0__g_cloudDensityVolumes[_3320]._shapeParameter.x;
                                  _3408 = __3__37__0__0__g_cloudDensityVolumes[_3320]._shapeParameter.z;
                                  _3409 = __3__37__0__0__g_cloudDensityVolumes[_3320]._shapeParameter.w;
                                  _3411 = __3__37__0__0__g_cloudDensityVolumes[_3320]._macroNoiseParameter.x;
                                  _3412 = __3__37__0__0__g_cloudDensityVolumes[_3320]._macroNoiseParameter.y;
                                  _3413 = __3__37__0__0__g_cloudDensityVolumes[_3320]._macroNoiseParameter.z;
                                  _3414 = __3__37__0__0__g_cloudDensityVolumes[_3320]._macroNoiseParameter.w;
                                  _3416 = __3__37__0__0__g_cloudDensityVolumes[_3320]._detailNoiseParameter.x;
                                  _3417 = __3__37__0__0__g_cloudDensityVolumes[_3320]._detailNoiseParameter.y;
                                  _3418 = __3__37__0__0__g_cloudDensityVolumes[_3320]._detailNoiseParameter.z;
                                  _3419 = __3__37__0__0__g_cloudDensityVolumes[_3320]._detailNoiseParameter.w;
                                  _3421 = __3__37__0__0__g_cloudDensityVolumes[_3320]._modeParameter.x;
                                  _3422 = __3__37__0__0__g_cloudDensityVolumes[_3320]._modeParameter.y;
                                  _3424 = __3__37__0__0__g_cloudDensityVolumes[_3320]._vortexParameter.x;
                                  _3425 = __3__37__0__0__g_cloudDensityVolumes[_3320]._vortexParameter.y;
                                  _3426 = __3__37__0__0__g_cloudDensityVolumes[_3320]._vortexParameter.z;
                                  _3427 = __3__37__0__0__g_cloudDensityVolumes[_3320]._vortexParameter.w;
                                  _3429 = __3__37__0__0__g_cloudDensityVolumes[_3320]._spiralParameter.x;
                                  _3430 = __3__37__0__0__g_cloudDensityVolumes[_3320]._spiralParameter.y;
                                  _3431 = __3__37__0__0__g_cloudDensityVolumes[_3320]._spiralParameter.z;
                                  _3432 = __3__37__0__0__g_cloudDensityVolumes[_3320]._spiralParameter.w;
                                  _3434 = __3__37__0__0__g_cloudDensityVolumes[_3320]._animationParameter.x;
                                  _3435 = __3__37__0__0__g_cloudDensityVolumes[_3320]._animationParameter.y;
                                  _3436 = __3__37__0__0__g_cloudDensityVolumes[_3320]._animationParameter.z;
                                  _3437 = __3__37__0__0__g_cloudDensityVolumes[_3320]._animationParameter.w;
                                  _3439 = __3__37__0__0__g_cloudDensityVolumes[_3320]._flowParameter.x;
                                  _3440 = __3__37__0__0__g_cloudDensityVolumes[_3320]._flowParameter.y;
                                  _3441 = __3__37__0__0__g_cloudDensityVolumes[_3320]._flowParameter.z;
                                  _3443 = __3__37__0__0__g_cloudDensityVolumes[_3320]._tornadoParameter.x;
                                  _3444 = __3__37__0__0__g_cloudDensityVolumes[_3320]._tornadoParameter.y;
                                  _3445 = __3__37__0__0__g_cloudDensityVolumes[_3320]._tornadoParameter.z;
                                  _3446 = __3__37__0__0__g_cloudDensityVolumes[_3320]._tornadoParameter.w;
                                  bool __defer_3406_3483 = false;
                                  if (_3317) {
                                    __defer_3406_3483 = true;
                                  } else {
                                    _3452 = (max(_3412, 0.0f) * 0.5f) + (max(_3409, 0.0001f) - _3408);
                                    if (_3421 == 1) {
                                      _3474 = (((_3452 + 1.001f) + max(_3434, 0.0f)) + (max(_3427, 0.0f) * 0.5f));
                                      _3475 = (1.0f / max(max(_3430, _3431), 0.0001f));
                                    } else {
                                      if (_3421 == 2) {
                                        _3474 = ((_3452 + 0.001f) + max(max(_3443, _3444), 0.0001f));
                                        _3475 = 0.0f;
                                      } else {
                                        _3474 = (_3452 + 1.001f);
                                        _3475 = 1.0f;
                                      }
                                    }
                                    _3476 = _3474 * 0.5f;
                                    _3477 = _3475 * _3351;
                                    if (_3476 > 0.0f) {
                                      if (dot(float3(_3347, _3477, _3355), float3(_3347, _3477, _3355)) < (_3476 * _3476)) {
                                        __defer_3406_3483 = true;
                                      } else {
                                        _3749 = _3319;
                                      }
                                    } else {
                                      _3749 = _3319;
                                    }
                                  }
                                  if (__defer_3406_3483) {
                                    _3485 = _time.x;
                                    _3490 = sqrt((_3355 * _3355) + (_3347 * _3347)) * 2.0f;
                                    _3494 = saturate(1.0f - (_3490 / max(_3425, 0.0001f)));  // [sem: expr_sat]
                                    _3495 = _3485 * _3437;
                                    _3496 = (_3421 == 1);
                                    _3497 = (_3421 == 2);
                                    bool __defer_3483_3607 = false;
                                    bool __defer_3483_3596 = false;
                                    if (_3496) {
                                      _3574 = exp2(log2(_3494) * max(_3432, 0.0001f));
                                      _3576 = max(_3431, 0.0001f);
                                      _3580 = _3351 / (((max(_3430, 0.0001f) - _3576) * _3574) + _3576);
                                      _3587 = (((_3494 * _3494) * _3424) * ((_3490 * _3426) + _3351)) - (_3494 * _3495);
                                      _3588 = sin(_3587);
                                      _3589 = cos(_3587);
                                      _3592 = (_3589 * _3347) - (_3588 * _3355);
                                      _3595 = (_3589 * _3355) + (_3588 * _3347);
                                      if (_3497) {
                                        _3597 = 0.0f;
                                        _3598 = 1.0f;
                                        _3599 = _3574;
                                        _3600 = _3494;
                                        _3601 = _3592;
                                        _3602 = _3580;
                                        _3603 = _3595;
                                        __defer_3483_3596 = true;
                                      } else {
                                        _3608 = _3574;
                                        _3609 = _3592;
                                        _3610 = _3580;
                                        _3611 = _3595;
                                        __defer_3483_3607 = true;
                                      }
                                    } else {
                                      if (_3497) {
                                        _3501 = saturate(_3351 + 0.5f);  // [sem: expr_sat]
                                        _3507 = max(_3443, 0.0001f);
                                        _3510 = ((max(_3444, 0.0001f) - _3507) * exp2(log2(_3501) * max(_3445, 0.0001f))) + _3507;
                                        _3512 = atan(_3355 / _3347);
                                        _3515 = (_3347 < 0.0f);
                                        _3516 = (_3347 == 0.0f);
                                        _3517 = (_3355 >= 0.0f);
                                        _3518 = (_3355 < 0.0f);
                                        _3528 = max(((float)((uint)((uint)(_3422)))), 1.0f);
                                        _3529 = _3501 * _3426;
                                        _3540 = _3510 * _3419;
                                        _3542 = max((_3510 - _3540), 0.0f);
                                        _3543 = _3490 - _3542;
                                        _3544 = _3542 * (acos(min(max(cos(((((_3529 * -6.2831855f) - _3495) + select(and(_3516, _3517), 1.5707964f, select(and(_3516, _3518), -1.5707964f, select(and(_3515, _3518), (_3512 + -3.1415927f), select(and(_3515, _3517), (_3512 + 3.1415927f), _3512))))) * _3528) + _3429), -1.0f), 1.0f)) / _3528);
                                        _3549 = _3490 - _3510;
                                        _3558 = saturate(1.0f - (_3490 / _3510));  // [sem: expr_sat]
                                        _3561 = ((_3558 + _3529) * _3424) - _3495;
                                        _3562 = sin(_3561);
                                        _3563 = cos(_3561);
                                        _3597 = ((saturate(_3427) * (((-0.0f - _3549) - _3540) + sqrt((_3543 * _3543) + (_3544 * _3544)))) + _3549);
                                        _3598 = _3510;
                                        _3599 = 0.0f;
                                        _3600 = _3558;
                                        _3601 = ((_3563 * _3347) - (_3562 * _3355));
                                        _3602 = _3351;
                                        _3603 = ((_3563 * _3355) + (_3562 * _3347));
                                        __defer_3483_3596 = true;
                                      } else {
                                        _3608 = 0.0f;
                                        _3609 = _3347;
                                        _3610 = _3351;
                                        _3611 = _3355;
                                        __defer_3483_3607 = true;
                                      }
                                    }
                                    if (__defer_3483_3596) {
                                      _3623 = _3598;
                                      _3624 = _3599;
                                      _3625 = _3600;
                                      _3626 = _3601;
                                      _3627 = _3602;
                                      _3628 = _3603;
                                      _3629 = max(_3597, ((_3357 * 2.0f) + -1.0f));
                                    }
                                    if (__defer_3483_3607) {
                                      _3612 = _3609 * 2.0f;
                                      _3613 = _3610 * 2.0f;
                                      _3614 = _3611 * 2.0f;
                                      _3623 = 1.0f;
                                      _3624 = _3608;
                                      _3625 = _3494;
                                      _3626 = _3609;
                                      _3627 = _3610;
                                      _3628 = _3611;
                                      _3629 = (sqrt(((_3613 * _3613) + (_3612 * _3612)) + (_3614 * _3614)) + -1.0f);
                                    }
                                    if (_3412 > 0.0f) {
                                      _3632 = _3485 * _3435;
                                      _3636 = max(_3411, 0.0001f);
                                      _3654 = (_3629 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_3632 * _3439) + _3413) + (_3636 * _3626)), (((_3632 * _3440) + _3414) + (_3636 * _3627)), (((_3632 * _3441) + _3418) + (_3636 * _3628))), 0.0f)).x) + -0.5f) * _3412));
                                    } else {
                                      _3654 = _3629;
                                    }
                                    if (and(_3496, (_3427 > 0.0f))) {
                                      _3659 = atan(_3355 / _3347);
                                      _3662 = (_3347 < 0.0f);
                                      _3663 = (_3347 == 0.0f);
                                      _3664 = (_3355 >= 0.0f);
                                      _3665 = (_3355 < 0.0f);
                                      _3687 = (_3654 - (((_3427 * 0.5f) * _3625) * cos(((((_3490 * _3426) - _3495) + select(and(_3663, _3664), 1.5707964f, select(and(_3663, _3665), -1.5707964f, select(and(_3662, _3665), (_3659 + -3.1415927f), select(and(_3662, _3664), (_3659 + 3.1415927f), _3659))))) * max(((float)((uint)((uint)(_3422)))), 1.0f)) + _3429)));
                                    } else {
                                      _3687 = _3654;
                                    }
                                    if (and(_3497, (_3446 > 0.0f))) {
                                      _3695 = max(_3687, ((_3623 * _3446) - _3490));
                                    } else {
                                      _3695 = _3687;
                                    }
                                    _3697 = max(_3409, 0.0001f);
                                    _3703 = saturate((((_3408 - (_3624 * _3434)) + _3695) + _3697) / (_3697 * 2.0f));  // [sem: expr_sat]
                                    _3708 = 1.0f - ((_3703 * _3703) * (3.0f - (_3703 * 2.0f)));
                                    if (!or((_3708 >= 1.0f), or(or(((_2705 & 2) != 0), (_3417 <= 0.0f)), (_3708 <= 0.0f)))) {
                                      _3716 = _3485 * _3436;
                                      _3720 = max(_3416, 0.0001f);
                                      // [sem: expr_sat]
                                      _3744 = saturate(_3708 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_3716 * _3439) + _3413) + (_3720 * _3626)), (((_3716 * _3440) + _3414) + (_3720 * _3627)), (((_3716 * _3441) + _3418) + (_3720 * _3628))), 0.0f)).x) * _3417) * saturate(1.0f - abs((_3708 * 2.0f) + -1.0f))));
                                    } else {
                                      _3744 = _3708;  // [sem: expr_sat]
                                    }
                                    _3749 = (((_3378 * _3407) * _3744) + _3319);
                                  }
                                }
                              } else {
                                _3749 = _3319;
                              }
                            } else {
                              _3749 = _3319;
                            }
                          } else {
                            _3749 = _3319;
                          }
                          _3750 = (int)(_3320) + (int)(1);
                          if ((uint)_3750 < (uint)16) {
                            _3319 = _3749;
                            _3320 = _3750;
                            continue;
                          } else {
                            _3753 = _3749;
                          }
                        } else {
                          _3753 = _3319;
                        }
                        break;
                        break;
                      }
                      _3756 = saturate(_3753);  // [sem: _3753_sat]
                    } else {
                      _3756 = 0.0f;  // [sem: _3753_sat]
                    }
                    _3758 = saturate(_3756 + _3306);  // [sem: expr_sat]
                    _3762 = _distanceScale;
                    _3763 = _cloudScatteringCoefficient;
                    _3776 = ((((exp2((((_3034 * -0.0072134747f) * _3035) * _3762) * (_3763 / _3762)) * (saturate(_3756 + _3307) - _3758)) + _3758) * _3035) + _3034);
                    __defer_3033_3775 = true;
                  }
                  if (__defer_3033_3775) {
                    _3777 = _3039 + _3035;
                    _3778 = _3040 + _3036;
                    _3779 = _3041 + _3037;
                    _3780 = _3042 + _3038;
                    _3781 = _3035 * 1.3f;
                    _3782 = _3036 * 1.3f;
                    _3783 = _3037 * 1.3f;
                    _3784 = _3038 * 1.3f;
                    _3785 = (int)(_3043) + (int)(1);
                    if ((uint)_3785 < (uint)6) {
                      _3034 = _3776;
                      _3035 = _3781;
                      _3036 = _3782;
                      _3037 = _3783;
                      _3038 = _3784;
                      _3039 = _3777;
                      _3040 = _3778;
                      _3041 = _3779;
                      _3042 = _3780;
                      _3043 = _3785;
                      continue;
                    } else {
                      _3788 = _3776;
                    }
                  }
                  break;
                  break;
                }
                _3790 = _distanceScale;
                _3794 = _cloudDensityVolumeInfo.y;
                _3798 = _climateTextureOnePixelMeter.x;
                _3799 = _climateTextureOnePixelMeter.y;
                // [sem: _3__36__0__0__g_climateTex2_sampleLod]
                _3807 = __3__36__0__0__g_climateTex2.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((((_654 / _3798) + _662) / _671), (1.0f - (((_656 / _3799) + _663) / _672))), 0.0f);
                _3811 = select(((_3794 & 4) != 0), 1, (((uint)((uint)(_3794)) >> 1) & 1));
                _3812 = _654 + 50.0f;
                _3813 = _655 + 200.0f;
                _3814 = _3812 - _3060;
                _3815 = _656 - _3061;
                _3819 = sqrt((_3814 * _3814) + (_3815 * _3815));
                _3824 = _3069 - (max(((_3819 * _3819) + -400000.0f), 0.0f) * 1e-06f);
                _3826 = _cloudAlpha;
                _3828 = _cloudDetailScale;
                _3829 = _3828 * 0.004f;
                _3830 = _cloudDetailRatio;
                _3831 = _cloudBaseScale;
                _3832 = _3831 * 0.0004f;
                _3833 = _cloudBaseContrast;
                _3834 = _3833 * 10.0f;
                _3835 = _3056 + _3813;
                _3837 = _3835 * _3835;
                _3843 = ((_3057 - _3824) + sqrt(((_3812 * _3812) + _1309) + _3837)) / _3077;
                if (!or((_3843 < 0.0f), (_3843 > 1.0f))) {
                  _3849 = _cloudBaseDensity;
                  _3855 = _cloudSeed;
                  _3857 = _time.x;
                  _3858 = _cloudFlow;
                  _3859 = _cloudScrollMultiplier;
                  _3863 = (((_3859 * 0.001f) * _3858) * _3857) + _3855;
                  _3864 = _3813 - _3824;
                  _3865 = _3832 * _3812;
                  _3867 = _3832 * _656;
                  _3868 = (_3832 * _3864) - _3863;
                  _3869 = _cloudScroll.x;
                  _3870 = _cloudScroll.y;
                  _3871 = _3831 * -0.0019999999f;
                  _3872 = _3871 * _3869;
                  _3873 = _3871 * _3870;
                  _3880 = _3832 * _3869;
                  _3881 = _3832 * _3870;
                  _3884 = (_3880 * -0.9863413f) - (_3881 * 0.3600427f);
                  _3887 = (_3880 * 0.3600427f) - (_3881 * 0.9863413f);
                  _3901 = 1.0f - sqrt(saturate((1.0f - _3843) * 1.4285715f));
                  _3903 = saturate(_3843 * 10.0f);  // [sem: expr_sat]
                  _3907 = max((_3901 * 0.5f), ((_3901 * _3901) * _3901));
                  _3908 = _3834 + 1.0f;
                  _3910 = (_3807.x + -1.55f) + (saturate((_3849 * 0.5f) + 0.175f) * 3.0f);
                  _3920 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_3865 * 0.7f) + 0.37f) + _3884), (_3868 + 0.29f), (((_3867 * 0.7f) + 0.71f) + _3887)), 0.0f)).x) + -0.5f) + (_3910 / _3908)) * ((_3833 * 12.857142f) + 1.2857143f)) - _3907) * _3903;
                  _3927 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_3872 + _3865), _3868, (_3873 + _3867)), 0.0f)).x) + -0.5f) * _3908) + _3910) - _3907) * _3903;
                  if (!and((_3920 <= 0.0f), (_3927 <= 0.0f))) {
                    _3932 = _3829 * _3812;
                    _3934 = _3829 * _656;
                    _3935 = _3829 / _3832;
                    _3940 = (_3829 * _3864) - (_3935 * _3863);
                    _3949 = saturate(max((_3819 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                    _3951 = 1.884f - (_3949 * 1.413f);
                    _3952 = _3951 * _3829;
                    _3953 = _3952 * _3812;
                    _3955 = _3952 * _656;
                    _3959 = -1.2355001f - (_3949 * 0.7065f);
                    _3960 = _3880 * _3959;
                    _3961 = _3881 * _3959;
                    _3969 = (_3952 * _3864) - ((_3863 * 4.355f) * _3935);
                    _3976 = (saturate(_3843 * 4.0f) * 0.8f) + 0.2f;
                    _3977 = _3884 * 1.4285715f;
                    _3978 = _3887 * 1.4285715f;
                    [branch]
                    if (_3920 > 0.0f) {
                      _4001 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_3935 * _3977) + _3932), _3940, ((_3935 * _3978) + _3934)), 0.0f)).x)) * _3976) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_3960 + (_3951 * _3977)) * _3935) + _3953), _3969, (((_3961 + (_3951 * _3978)) * _3935) + _3955)), 0.0f)).x));
                    } else {
                      _4001 = 0.0f;
                    }
                    _4004 = ((_3949 * 0.4f) + 0.1f) * _3830;
                    _4005 = _4001 * _4004;
                    _4012 = ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_3960 + (_3951 * _3872)) * _3935) + _3953), _3969, (((_3961 + (_3951 * _3873)) * _3935) + _3955)), 0.0f)).x) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_3935 * _3872) + _3932), _3940, ((_3935 * _3873) + _3934)), 0.0f)).x))) * _4004) * _3976;
                    _4023 = ((1.0f - ((1.0f - saturate((_3927 - _4012) / (1.0f - _4012))) * (1.0f - saturate((_3920 - _4005) / (1.0f - _4005))))) * _3826);
                  } else {
                    _4023 = 0.0f;
                  }
                } else {
                  _4023 = 0.0f;
                }
                _4024 = _cloudFadeRange;
                _4025 = (_4024 > 1e-05f);
                if (_4025) {
                  _4027 = _cloudNear;
                  _4035 = saturate(((_3819 * (1.0f - _4027)) / max(1e-05f, _4024)) + _4027);  // [sem: expr_sat]
                } else {
                  _4035 = 1.0f;  // [sem: expr_sat]
                }
                _4037 = _cloudDensityVolumeInfo.x;
                _4039 = ((uint)((int)((uint)((uint)(_4037)) + (uint)(-1))) > (uint)15);
                if (!_4039) {
                  _4042 = ((_3794 & 32) != 0);
                  _4044 = 0.0f;
                  _4045 = 0;
                  while(true) {
                    if ((uint)_4045 < (uint)_4037) {
                      if (!((uint)(_4045 & 16) > (uint)15)) {
                        _4053 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4045]._relativeWorldToLocal)[0].x;
                        _4054 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4045]._relativeWorldToLocal)[1].x;
                        _4055 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4045]._relativeWorldToLocal)[2].x;
                        _4057 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4045]._relativeWorldToLocal)[0].y;
                        _4058 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4045]._relativeWorldToLocal)[1].y;
                        _4059 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4045]._relativeWorldToLocal)[2].y;
                        _4061 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4045]._relativeWorldToLocal)[0].z;
                        _4062 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4045]._relativeWorldToLocal)[1].z;
                        _4063 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4045]._relativeWorldToLocal)[2].z;
                        _4065 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4045]._relativeWorldToLocal)[0].w;
                        _4066 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4045]._relativeWorldToLocal)[1].w;
                        _4067 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4045]._relativeWorldToLocal)[2].w;
                        _4071 = mad(_4061, _656, mad(_4057, _3813, (_4053 * _3812))) + _4065;
                        _4075 = mad(_4062, _656, mad(_4058, _3813, (_4054 * _3812))) + _4066;
                        _4079 = mad(_4063, _656, mad(_4059, _3813, (_4055 * _3812))) + _4067;
                        _4081 = abs(_4075);
                        _4087 = max((abs(_4071) + -0.5f), max((_4081 + -0.5f), (abs(_4079) + -0.5f)));
                        if (!(_4087 >= 0.0f)) {
                          _4091 = __3__37__0__0__g_cloudDensityVolumes[_4045]._shapeParameter.y;
                          _4094 = max((saturate(_4091) * 0.5f), 0.0001f);
                          _4097 = saturate((_4094 + _4087) / _4094);  // [sem: expr_sat]
                          _4102 = 1.0f - ((_4097 * _4097) * (3.0f - (_4097 * 2.0f)));
                          if (!(_4102 <= 0.0f)) {
                            bool __defer_4104_4130 = false;
                            if (!(_4042) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_4071 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_4075 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_4079 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_4045)) << 3))), 0))).x) > 0.5f)) {
                              __defer_4104_4130 = true;
                            } else {
                              _4474 = _4044;
                            }
                            if (__defer_4104_4130) {
                              _4131 = __3__37__0__0__g_cloudDensityVolumes[_4045]._shapeParameter.x;
                              _4132 = __3__37__0__0__g_cloudDensityVolumes[_4045]._shapeParameter.z;
                              _4133 = __3__37__0__0__g_cloudDensityVolumes[_4045]._shapeParameter.w;
                              _4135 = __3__37__0__0__g_cloudDensityVolumes[_4045]._macroNoiseParameter.x;
                              _4136 = __3__37__0__0__g_cloudDensityVolumes[_4045]._macroNoiseParameter.y;
                              _4137 = __3__37__0__0__g_cloudDensityVolumes[_4045]._macroNoiseParameter.z;
                              _4138 = __3__37__0__0__g_cloudDensityVolumes[_4045]._macroNoiseParameter.w;
                              _4140 = __3__37__0__0__g_cloudDensityVolumes[_4045]._detailNoiseParameter.x;
                              _4141 = __3__37__0__0__g_cloudDensityVolumes[_4045]._detailNoiseParameter.y;
                              _4142 = __3__37__0__0__g_cloudDensityVolumes[_4045]._detailNoiseParameter.z;
                              _4143 = __3__37__0__0__g_cloudDensityVolumes[_4045]._detailNoiseParameter.w;
                              _4145 = __3__37__0__0__g_cloudDensityVolumes[_4045]._modeParameter.x;
                              _4146 = __3__37__0__0__g_cloudDensityVolumes[_4045]._modeParameter.y;
                              _4148 = __3__37__0__0__g_cloudDensityVolumes[_4045]._vortexParameter.x;
                              _4149 = __3__37__0__0__g_cloudDensityVolumes[_4045]._vortexParameter.y;
                              _4150 = __3__37__0__0__g_cloudDensityVolumes[_4045]._vortexParameter.z;
                              _4151 = __3__37__0__0__g_cloudDensityVolumes[_4045]._vortexParameter.w;
                              _4153 = __3__37__0__0__g_cloudDensityVolumes[_4045]._spiralParameter.x;
                              _4154 = __3__37__0__0__g_cloudDensityVolumes[_4045]._spiralParameter.y;
                              _4155 = __3__37__0__0__g_cloudDensityVolumes[_4045]._spiralParameter.z;
                              _4156 = __3__37__0__0__g_cloudDensityVolumes[_4045]._spiralParameter.w;
                              _4158 = __3__37__0__0__g_cloudDensityVolumes[_4045]._animationParameter.x;
                              _4159 = __3__37__0__0__g_cloudDensityVolumes[_4045]._animationParameter.y;
                              _4160 = __3__37__0__0__g_cloudDensityVolumes[_4045]._animationParameter.z;
                              _4161 = __3__37__0__0__g_cloudDensityVolumes[_4045]._animationParameter.w;
                              _4163 = __3__37__0__0__g_cloudDensityVolumes[_4045]._flowParameter.x;
                              _4164 = __3__37__0__0__g_cloudDensityVolumes[_4045]._flowParameter.y;
                              _4165 = __3__37__0__0__g_cloudDensityVolumes[_4045]._flowParameter.z;
                              _4167 = __3__37__0__0__g_cloudDensityVolumes[_4045]._tornadoParameter.x;
                              _4168 = __3__37__0__0__g_cloudDensityVolumes[_4045]._tornadoParameter.y;
                              _4169 = __3__37__0__0__g_cloudDensityVolumes[_4045]._tornadoParameter.z;
                              _4170 = __3__37__0__0__g_cloudDensityVolumes[_4045]._tornadoParameter.w;
                              bool __defer_4130_4207 = false;
                              if (_4042) {
                                __defer_4130_4207 = true;
                              } else {
                                _4176 = (max(_4136, 0.0f) * 0.5f) + (max(_4133, 0.0001f) - _4132);
                                if (_4145 == 1) {
                                  _4198 = (((_4176 + 1.001f) + max(_4158, 0.0f)) + (max(_4151, 0.0f) * 0.5f));
                                  _4199 = (1.0f / max(max(_4154, _4155), 0.0001f));
                                } else {
                                  if (_4145 == 2) {
                                    _4198 = ((_4176 + 0.001f) + max(max(_4167, _4168), 0.0001f));
                                    _4199 = 0.0f;
                                  } else {
                                    _4198 = (_4176 + 1.001f);
                                    _4199 = 1.0f;
                                  }
                                }
                                _4200 = _4198 * 0.5f;
                                _4201 = _4199 * _4075;
                                if (_4200 > 0.0f) {
                                  if (dot(float3(_4071, _4201, _4079), float3(_4071, _4201, _4079)) < (_4200 * _4200)) {
                                    __defer_4130_4207 = true;
                                  } else {
                                    _4474 = _4044;
                                  }
                                } else {
                                  _4474 = _4044;
                                }
                              }
                              if (__defer_4130_4207) {
                                _4209 = _time.x;
                                _4214 = sqrt((_4079 * _4079) + (_4071 * _4071)) * 2.0f;
                                _4218 = saturate(1.0f - (_4214 / max(_4149, 0.0001f)));  // [sem: expr_sat]
                                _4219 = _4209 * _4161;
                                _4220 = (_4145 == 1);
                                _4221 = (_4145 == 2);
                                bool __defer_4207_4331 = false;
                                bool __defer_4207_4320 = false;
                                if (_4220) {
                                  _4298 = exp2(log2(_4218) * max(_4156, 0.0001f));
                                  _4300 = max(_4155, 0.0001f);
                                  _4304 = _4075 / (((max(_4154, 0.0001f) - _4300) * _4298) + _4300);
                                  _4311 = (((_4218 * _4218) * _4148) * ((_4214 * _4150) + _4075)) - (_4218 * _4219);
                                  _4312 = sin(_4311);
                                  _4313 = cos(_4311);
                                  _4316 = (_4313 * _4071) - (_4312 * _4079);
                                  _4319 = (_4313 * _4079) + (_4312 * _4071);
                                  if (_4221) {
                                    _4321 = 0.0f;
                                    _4322 = 1.0f;
                                    _4323 = _4298;
                                    _4324 = _4218;
                                    _4325 = _4316;
                                    _4326 = _4304;
                                    _4327 = _4319;
                                    __defer_4207_4320 = true;
                                  } else {
                                    _4332 = _4298;
                                    _4333 = _4316;
                                    _4334 = _4304;
                                    _4335 = _4319;
                                    __defer_4207_4331 = true;
                                  }
                                } else {
                                  if (_4221) {
                                    _4225 = saturate(_4075 + 0.5f);  // [sem: expr_sat]
                                    _4231 = max(_4167, 0.0001f);
                                    _4234 = ((max(_4168, 0.0001f) - _4231) * exp2(log2(_4225) * max(_4169, 0.0001f))) + _4231;
                                    _4236 = atan(_4079 / _4071);
                                    _4239 = (_4071 < 0.0f);
                                    _4240 = (_4071 == 0.0f);
                                    _4241 = (_4079 >= 0.0f);
                                    _4242 = (_4079 < 0.0f);
                                    _4252 = max(((float)((uint)((uint)(_4146)))), 1.0f);
                                    _4253 = _4225 * _4150;
                                    _4264 = _4234 * _4143;
                                    _4266 = max((_4234 - _4264), 0.0f);
                                    _4267 = _4214 - _4266;
                                    _4268 = _4266 * (acos(min(max(cos(((((_4253 * -6.2831855f) - _4219) + select(and(_4240, _4241), 1.5707964f, select(and(_4240, _4242), -1.5707964f, select(and(_4239, _4242), (_4236 + -3.1415927f), select(and(_4239, _4241), (_4236 + 3.1415927f), _4236))))) * _4252) + _4153), -1.0f), 1.0f)) / _4252);
                                    _4273 = _4214 - _4234;
                                    _4282 = saturate(1.0f - (_4214 / _4234));  // [sem: expr_sat]
                                    _4285 = ((_4282 + _4253) * _4148) - _4219;
                                    _4286 = sin(_4285);
                                    _4287 = cos(_4285);
                                    _4321 = ((saturate(_4151) * (((-0.0f - _4273) - _4264) + sqrt((_4267 * _4267) + (_4268 * _4268)))) + _4273);
                                    _4322 = _4234;
                                    _4323 = 0.0f;
                                    _4324 = _4282;
                                    _4325 = ((_4287 * _4071) - (_4286 * _4079));
                                    _4326 = _4075;
                                    _4327 = ((_4287 * _4079) + (_4286 * _4071));
                                    __defer_4207_4320 = true;
                                  } else {
                                    _4332 = 0.0f;
                                    _4333 = _4071;
                                    _4334 = _4075;
                                    _4335 = _4079;
                                    __defer_4207_4331 = true;
                                  }
                                }
                                if (__defer_4207_4320) {
                                  _4347 = _4322;
                                  _4348 = _4323;
                                  _4349 = _4324;
                                  _4350 = _4325;
                                  _4351 = _4326;
                                  _4352 = _4327;
                                  _4353 = max(_4321, ((_4081 * 2.0f) + -1.0f));
                                }
                                if (__defer_4207_4331) {
                                  _4336 = _4333 * 2.0f;
                                  _4337 = _4334 * 2.0f;
                                  _4338 = _4335 * 2.0f;
                                  _4347 = 1.0f;
                                  _4348 = _4332;
                                  _4349 = _4218;
                                  _4350 = _4333;
                                  _4351 = _4334;
                                  _4352 = _4335;
                                  _4353 = (sqrt(((_4337 * _4337) + (_4336 * _4336)) + (_4338 * _4338)) + -1.0f);
                                }
                                if (_4136 > 0.0f) {
                                  _4356 = _4209 * _4159;
                                  _4360 = max(_4135, 0.0001f);
                                  _4378 = (_4353 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_4356 * _4163) + _4137) + (_4360 * _4350)), (((_4356 * _4164) + _4138) + (_4360 * _4351)), (((_4356 * _4165) + _4142) + (_4360 * _4352))), 0.0f)).x) + -0.5f) * _4136));
                                } else {
                                  _4378 = _4353;
                                }
                                if (and(_4220, (_4151 > 0.0f))) {
                                  _4383 = atan(_4079 / _4071);
                                  _4386 = (_4071 < 0.0f);
                                  _4387 = (_4071 == 0.0f);
                                  _4388 = (_4079 >= 0.0f);
                                  _4389 = (_4079 < 0.0f);
                                  _4411 = (_4378 - (((_4151 * 0.5f) * _4349) * cos(((((_4214 * _4150) - _4219) + select(and(_4387, _4388), 1.5707964f, select(and(_4387, _4389), -1.5707964f, select(and(_4386, _4389), (_4383 + -3.1415927f), select(and(_4386, _4388), (_4383 + 3.1415927f), _4383))))) * max(((float)((uint)((uint)(_4146)))), 1.0f)) + _4153)));
                                } else {
                                  _4411 = _4378;
                                }
                                if (and(_4221, (_4170 > 0.0f))) {
                                  _4419 = max(_4411, ((_4347 * _4170) - _4214));
                                } else {
                                  _4419 = _4411;
                                }
                                _4421 = max(_4133, 0.0001f);
                                _4427 = saturate((((_4132 - (_4348 * _4158)) + _4419) + _4421) / (_4421 * 2.0f));  // [sem: expr_sat]
                                _4432 = 1.0f - ((_4427 * _4427) * (3.0f - (_4427 * 2.0f)));
                                if (!or((_4432 >= 1.0f), or(or((_3811 == 1), (_4141 <= 0.0f)), (_4432 <= 0.0f)))) {
                                  _4441 = _4209 * _4160;
                                  _4445 = max(_4140, 0.0001f);
                                  // [sem: expr_sat]
                                  _4469 = saturate(_4432 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_4441 * _4163) + _4137) + (_4445 * _4350)), (((_4441 * _4164) + _4138) + (_4445 * _4351)), (((_4441 * _4165) + _4142) + (_4445 * _4352))), 0.0f)).x) * _4141) * saturate(1.0f - abs((_4432 * 2.0f) + -1.0f))));
                                } else {
                                  _4469 = _4432;  // [sem: expr_sat]
                                }
                                _4474 = (((_4102 * _4131) * _4469) + _4044);
                              }
                            }
                          } else {
                            _4474 = _4044;
                          }
                        } else {
                          _4474 = _4044;
                        }
                      } else {
                        _4474 = _4044;
                      }
                      _4475 = (int)(_4045) + (int)(1);
                      if ((uint)_4475 < (uint)16) {
                        _4044 = _4474;
                        _4045 = _4475;
                        continue;
                      } else {
                        _4478 = _4474;
                      }
                    } else {
                      _4478 = _4044;
                    }
                    break;
                    break;
                  }
                  _4481 = saturate(_4478);  // [sem: _4478_sat]
                } else {
                  _4481 = 0.0f;  // [sem: _4478_sat]
                }
                _4484 = _656 + -50.0f;
                _4485 = _654 - _3060;
                _4486 = _4484 - _3061;
                _4490 = sqrt((_4485 * _4485) + (_4486 * _4486));
                _4495 = _3069 - (max(((_4490 * _4490) + -400000.0f), 0.0f) * 1e-06f);
                _4502 = ((sqrt(((_4484 * _4484) + _1307) + _3837) - _3056) - _4495) / _3077;
                if (!or((_4502 < 0.0f), (_4502 > 1.0f))) {
                  _4508 = _cloudBaseDensity;
                  _4514 = _cloudSeed;
                  _4516 = _time.x;
                  _4517 = _cloudFlow;
                  _4518 = _cloudScrollMultiplier;
                  _4522 = (((_4518 * 0.001f) * _4517) * _4516) + _4514;
                  _4523 = _3813 - _4495;
                  _4524 = _3832 * _654;
                  _4526 = _3832 * _4484;
                  _4527 = (_4523 * _3832) - _4522;
                  _4528 = _cloudScroll.x;
                  _4529 = _cloudScroll.y;
                  _4530 = _3831 * -0.0019999999f;
                  _4531 = _4530 * _4528;
                  _4532 = _4530 * _4529;
                  _4539 = _3832 * _4528;
                  _4540 = _3832 * _4529;
                  _4543 = (_4539 * -0.9863413f) - (_4540 * 0.3600427f);
                  _4546 = (_4539 * 0.3600427f) - (_4540 * 0.9863413f);
                  _4560 = 1.0f - sqrt(saturate((1.0f - _4502) * 1.4285715f));
                  _4562 = saturate(_4502 * 10.0f);  // [sem: expr_sat]
                  _4566 = max((_4560 * 0.5f), ((_4560 * _4560) * _4560));
                  _4567 = _3834 + 1.0f;
                  _4569 = (_3807.x + -1.55f) + (saturate((_4508 * 0.5f) + 0.175f) * 3.0f);
                  _4579 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_4524 * 0.7f) + 0.37f) + _4543), (_4527 + 0.29f), (((_4526 * 0.7f) + 0.71f) + _4546)), 0.0f)).x) + -0.5f) + (_4569 / _4567)) * ((_3833 * 12.857142f) + 1.2857143f)) - _4566) * _4562;
                  _4586 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_4531 + _4524), _4527, (_4532 + _4526)), 0.0f)).x) + -0.5f) * _4567) + _4569) - _4566) * _4562;
                  if (!and((_4579 <= 0.0f), (_4586 <= 0.0f))) {
                    _4591 = _3829 * _654;
                    _4593 = _3829 * _4484;
                    _4594 = _3829 / _3832;
                    _4599 = (_4523 * _3829) - (_4594 * _4522);
                    _4608 = saturate(max((_4490 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                    _4610 = 1.884f - (_4608 * 1.413f);
                    _4611 = _4610 * _3829;
                    _4612 = _4611 * _654;
                    _4614 = _4611 * _4484;
                    _4618 = -1.2355001f - (_4608 * 0.7065f);
                    _4619 = _4539 * _4618;
                    _4620 = _4540 * _4618;
                    _4628 = (_4611 * _4523) - ((_4522 * 4.355f) * _4594);
                    _4635 = (saturate(_4502 * 4.0f) * 0.8f) + 0.2f;
                    _4636 = _4543 * 1.4285715f;
                    _4637 = _4546 * 1.4285715f;
                    [branch]
                    if (_4579 > 0.0f) {
                      _4660 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_4594 * _4636) + _4591), _4599, ((_4594 * _4637) + _4593)), 0.0f)).x)) * _4635) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_4619 + (_4610 * _4636)) * _4594) + _4612), _4628, (((_4620 + (_4610 * _4637)) * _4594) + _4614)), 0.0f)).x));
                    } else {
                      _4660 = 0.0f;
                    }
                    _4663 = ((_4608 * 0.4f) + 0.1f) * _3830;
                    _4664 = _4660 * _4663;
                    _4671 = ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_4619 + (_4610 * _4531)) * _4594) + _4612), _4628, (((_4620 + (_4610 * _4532)) * _4594) + _4614)), 0.0f)).x) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_4594 * _4531) + _4591), _4599, ((_4594 * _4532) + _4593)), 0.0f)).x))) * _4663) * _4635;
                    _4682 = ((1.0f - ((1.0f - saturate((_4586 - _4671) / (1.0f - _4671))) * (1.0f - saturate((_4579 - _4664) / (1.0f - _4664))))) * _3826);
                  } else {
                    _4682 = 0.0f;
                  }
                } else {
                  _4682 = 0.0f;
                }
                if (_4025) {
                  _4684 = _cloudNear;
                  _4692 = saturate(((_4490 * (1.0f - _4684)) / max(1e-05f, _4024)) + _4684);  // [sem: expr_sat]
                } else {
                  _4692 = 1.0f;  // [sem: expr_sat]
                }
                if (!_4039) {
                  _4696 = ((_3794 & 32) != 0);
                  _4698 = 0.0f;
                  _4699 = 0;
                  while(true) {
                    if ((uint)_4699 < (uint)_4037) {
                      if (!((uint)(_4699 & 16) > (uint)15)) {
                        _4707 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4699]._relativeWorldToLocal)[0].x;
                        _4708 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4699]._relativeWorldToLocal)[1].x;
                        _4709 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4699]._relativeWorldToLocal)[2].x;
                        _4711 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4699]._relativeWorldToLocal)[0].y;
                        _4712 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4699]._relativeWorldToLocal)[1].y;
                        _4713 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4699]._relativeWorldToLocal)[2].y;
                        _4715 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4699]._relativeWorldToLocal)[0].z;
                        _4716 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4699]._relativeWorldToLocal)[1].z;
                        _4717 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4699]._relativeWorldToLocal)[2].z;
                        _4719 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4699]._relativeWorldToLocal)[0].w;
                        _4720 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4699]._relativeWorldToLocal)[1].w;
                        _4721 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4699]._relativeWorldToLocal)[2].w;
                        _4725 = mad(_4715, _4484, mad(_4711, _3813, (_4707 * _654))) + _4719;
                        _4729 = mad(_4716, _4484, mad(_4712, _3813, (_4708 * _654))) + _4720;
                        _4733 = mad(_4717, _4484, mad(_4713, _3813, (_4709 * _654))) + _4721;
                        _4735 = abs(_4729);
                        _4741 = max((abs(_4725) + -0.5f), max((_4735 + -0.5f), (abs(_4733) + -0.5f)));
                        if (!(_4741 >= 0.0f)) {
                          _4745 = __3__37__0__0__g_cloudDensityVolumes[_4699]._shapeParameter.y;
                          _4748 = max((saturate(_4745) * 0.5f), 0.0001f);
                          _4751 = saturate((_4748 + _4741) / _4748);  // [sem: expr_sat]
                          _4756 = 1.0f - ((_4751 * _4751) * (3.0f - (_4751 * 2.0f)));
                          if (!(_4756 <= 0.0f)) {
                            bool __defer_4758_4784 = false;
                            if (!(_4696) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_4725 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_4729 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_4733 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_4699)) << 3))), 0))).x) > 0.5f)) {
                              __defer_4758_4784 = true;
                            } else {
                              _5128 = _4698;
                            }
                            if (__defer_4758_4784) {
                              _4785 = __3__37__0__0__g_cloudDensityVolumes[_4699]._shapeParameter.x;
                              _4786 = __3__37__0__0__g_cloudDensityVolumes[_4699]._shapeParameter.z;
                              _4787 = __3__37__0__0__g_cloudDensityVolumes[_4699]._shapeParameter.w;
                              _4789 = __3__37__0__0__g_cloudDensityVolumes[_4699]._macroNoiseParameter.x;
                              _4790 = __3__37__0__0__g_cloudDensityVolumes[_4699]._macroNoiseParameter.y;
                              _4791 = __3__37__0__0__g_cloudDensityVolumes[_4699]._macroNoiseParameter.z;
                              _4792 = __3__37__0__0__g_cloudDensityVolumes[_4699]._macroNoiseParameter.w;
                              _4794 = __3__37__0__0__g_cloudDensityVolumes[_4699]._detailNoiseParameter.x;
                              _4795 = __3__37__0__0__g_cloudDensityVolumes[_4699]._detailNoiseParameter.y;
                              _4796 = __3__37__0__0__g_cloudDensityVolumes[_4699]._detailNoiseParameter.z;
                              _4797 = __3__37__0__0__g_cloudDensityVolumes[_4699]._detailNoiseParameter.w;
                              _4799 = __3__37__0__0__g_cloudDensityVolumes[_4699]._modeParameter.x;
                              _4800 = __3__37__0__0__g_cloudDensityVolumes[_4699]._modeParameter.y;
                              _4802 = __3__37__0__0__g_cloudDensityVolumes[_4699]._vortexParameter.x;
                              _4803 = __3__37__0__0__g_cloudDensityVolumes[_4699]._vortexParameter.y;
                              _4804 = __3__37__0__0__g_cloudDensityVolumes[_4699]._vortexParameter.z;
                              _4805 = __3__37__0__0__g_cloudDensityVolumes[_4699]._vortexParameter.w;
                              _4807 = __3__37__0__0__g_cloudDensityVolumes[_4699]._spiralParameter.x;
                              _4808 = __3__37__0__0__g_cloudDensityVolumes[_4699]._spiralParameter.y;
                              _4809 = __3__37__0__0__g_cloudDensityVolumes[_4699]._spiralParameter.z;
                              _4810 = __3__37__0__0__g_cloudDensityVolumes[_4699]._spiralParameter.w;
                              _4812 = __3__37__0__0__g_cloudDensityVolumes[_4699]._animationParameter.x;
                              _4813 = __3__37__0__0__g_cloudDensityVolumes[_4699]._animationParameter.y;
                              _4814 = __3__37__0__0__g_cloudDensityVolumes[_4699]._animationParameter.z;
                              _4815 = __3__37__0__0__g_cloudDensityVolumes[_4699]._animationParameter.w;
                              _4817 = __3__37__0__0__g_cloudDensityVolumes[_4699]._flowParameter.x;
                              _4818 = __3__37__0__0__g_cloudDensityVolumes[_4699]._flowParameter.y;
                              _4819 = __3__37__0__0__g_cloudDensityVolumes[_4699]._flowParameter.z;
                              _4821 = __3__37__0__0__g_cloudDensityVolumes[_4699]._tornadoParameter.x;
                              _4822 = __3__37__0__0__g_cloudDensityVolumes[_4699]._tornadoParameter.y;
                              _4823 = __3__37__0__0__g_cloudDensityVolumes[_4699]._tornadoParameter.z;
                              _4824 = __3__37__0__0__g_cloudDensityVolumes[_4699]._tornadoParameter.w;
                              bool __defer_4784_4861 = false;
                              if (_4696) {
                                __defer_4784_4861 = true;
                              } else {
                                _4830 = (max(_4790, 0.0f) * 0.5f) + (max(_4787, 0.0001f) - _4786);
                                if (_4799 == 1) {
                                  _4852 = (((_4830 + 1.001f) + max(_4812, 0.0f)) + (max(_4805, 0.0f) * 0.5f));
                                  _4853 = (1.0f / max(max(_4808, _4809), 0.0001f));
                                } else {
                                  if (_4799 == 2) {
                                    _4852 = ((_4830 + 0.001f) + max(max(_4821, _4822), 0.0001f));
                                    _4853 = 0.0f;
                                  } else {
                                    _4852 = (_4830 + 1.001f);
                                    _4853 = 1.0f;
                                  }
                                }
                                _4854 = _4852 * 0.5f;
                                _4855 = _4853 * _4729;
                                if (_4854 > 0.0f) {
                                  if (dot(float3(_4725, _4855, _4733), float3(_4725, _4855, _4733)) < (_4854 * _4854)) {
                                    __defer_4784_4861 = true;
                                  } else {
                                    _5128 = _4698;
                                  }
                                } else {
                                  _5128 = _4698;
                                }
                              }
                              if (__defer_4784_4861) {
                                _4863 = _time.x;
                                _4868 = sqrt((_4733 * _4733) + (_4725 * _4725)) * 2.0f;
                                _4872 = saturate(1.0f - (_4868 / max(_4803, 0.0001f)));  // [sem: expr_sat]
                                _4873 = _4863 * _4815;
                                _4874 = (_4799 == 1);
                                _4875 = (_4799 == 2);
                                bool __defer_4861_4985 = false;
                                bool __defer_4861_4974 = false;
                                if (_4874) {
                                  _4952 = exp2(log2(_4872) * max(_4810, 0.0001f));
                                  _4954 = max(_4809, 0.0001f);
                                  _4958 = _4729 / (((max(_4808, 0.0001f) - _4954) * _4952) + _4954);
                                  _4965 = (((_4872 * _4872) * _4802) * ((_4868 * _4804) + _4729)) - (_4872 * _4873);
                                  _4966 = sin(_4965);
                                  _4967 = cos(_4965);
                                  _4970 = (_4967 * _4725) - (_4966 * _4733);
                                  _4973 = (_4967 * _4733) + (_4966 * _4725);
                                  if (_4875) {
                                    _4975 = 0.0f;
                                    _4976 = 1.0f;
                                    _4977 = _4952;
                                    _4978 = _4872;
                                    _4979 = _4970;
                                    _4980 = _4958;
                                    _4981 = _4973;
                                    __defer_4861_4974 = true;
                                  } else {
                                    _4986 = _4952;
                                    _4987 = _4970;
                                    _4988 = _4958;
                                    _4989 = _4973;
                                    __defer_4861_4985 = true;
                                  }
                                } else {
                                  if (_4875) {
                                    _4879 = saturate(_4729 + 0.5f);  // [sem: expr_sat]
                                    _4885 = max(_4821, 0.0001f);
                                    _4888 = ((max(_4822, 0.0001f) - _4885) * exp2(log2(_4879) * max(_4823, 0.0001f))) + _4885;
                                    _4890 = atan(_4733 / _4725);
                                    _4893 = (_4725 < 0.0f);
                                    _4894 = (_4725 == 0.0f);
                                    _4895 = (_4733 >= 0.0f);
                                    _4896 = (_4733 < 0.0f);
                                    _4906 = max(((float)((uint)((uint)(_4800)))), 1.0f);
                                    _4907 = _4879 * _4804;
                                    _4918 = _4888 * _4797;
                                    _4920 = max((_4888 - _4918), 0.0f);
                                    _4921 = _4868 - _4920;
                                    _4922 = _4920 * (acos(min(max(cos(((((_4907 * -6.2831855f) - _4873) + select(and(_4894, _4895), 1.5707964f, select(and(_4894, _4896), -1.5707964f, select(and(_4893, _4896), (_4890 + -3.1415927f), select(and(_4893, _4895), (_4890 + 3.1415927f), _4890))))) * _4906) + _4807), -1.0f), 1.0f)) / _4906);
                                    _4927 = _4868 - _4888;
                                    _4936 = saturate(1.0f - (_4868 / _4888));  // [sem: expr_sat]
                                    _4939 = ((_4936 + _4907) * _4802) - _4873;
                                    _4940 = sin(_4939);
                                    _4941 = cos(_4939);
                                    _4975 = ((saturate(_4805) * (((-0.0f - _4927) - _4918) + sqrt((_4921 * _4921) + (_4922 * _4922)))) + _4927);
                                    _4976 = _4888;
                                    _4977 = 0.0f;
                                    _4978 = _4936;
                                    _4979 = ((_4941 * _4725) - (_4940 * _4733));
                                    _4980 = _4729;
                                    _4981 = ((_4941 * _4733) + (_4940 * _4725));
                                    __defer_4861_4974 = true;
                                  } else {
                                    _4986 = 0.0f;
                                    _4987 = _4725;
                                    _4988 = _4729;
                                    _4989 = _4733;
                                    __defer_4861_4985 = true;
                                  }
                                }
                                if (__defer_4861_4974) {
                                  _5001 = _4976;
                                  _5002 = _4977;
                                  _5003 = _4978;
                                  _5004 = _4979;
                                  _5005 = _4980;
                                  _5006 = _4981;
                                  _5007 = max(_4975, ((_4735 * 2.0f) + -1.0f));
                                }
                                if (__defer_4861_4985) {
                                  _4990 = _4987 * 2.0f;
                                  _4991 = _4988 * 2.0f;
                                  _4992 = _4989 * 2.0f;
                                  _5001 = 1.0f;
                                  _5002 = _4986;
                                  _5003 = _4872;
                                  _5004 = _4987;
                                  _5005 = _4988;
                                  _5006 = _4989;
                                  _5007 = (sqrt(((_4991 * _4991) + (_4990 * _4990)) + (_4992 * _4992)) + -1.0f);
                                }
                                if (_4790 > 0.0f) {
                                  _5010 = _4863 * _4813;
                                  _5014 = max(_4789, 0.0001f);
                                  _5032 = (_5007 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_5010 * _4817) + _4791) + (_5014 * _5004)), (((_5010 * _4818) + _4792) + (_5014 * _5005)), (((_5010 * _4819) + _4796) + (_5014 * _5006))), 0.0f)).x) + -0.5f) * _4790));
                                } else {
                                  _5032 = _5007;
                                }
                                if (and(_4874, (_4805 > 0.0f))) {
                                  _5037 = atan(_4733 / _4725);
                                  _5040 = (_4725 < 0.0f);
                                  _5041 = (_4725 == 0.0f);
                                  _5042 = (_4733 >= 0.0f);
                                  _5043 = (_4733 < 0.0f);
                                  _5065 = (_5032 - (((_4805 * 0.5f) * _5003) * cos(((((_4868 * _4804) - _4873) + select(and(_5041, _5042), 1.5707964f, select(and(_5041, _5043), -1.5707964f, select(and(_5040, _5043), (_5037 + -3.1415927f), select(and(_5040, _5042), (_5037 + 3.1415927f), _5037))))) * max(((float)((uint)((uint)(_4800)))), 1.0f)) + _4807)));
                                } else {
                                  _5065 = _5032;
                                }
                                if (and(_4875, (_4824 > 0.0f))) {
                                  _5073 = max(_5065, ((_5001 * _4824) - _4868));
                                } else {
                                  _5073 = _5065;
                                }
                                _5075 = max(_4787, 0.0001f);
                                _5081 = saturate((((_4786 - (_5002 * _4812)) + _5073) + _5075) / (_5075 * 2.0f));  // [sem: expr_sat]
                                _5086 = 1.0f - ((_5081 * _5081) * (3.0f - (_5081 * 2.0f)));
                                if (!or((_5086 >= 1.0f), or(or((_3811 == 1), (_4795 <= 0.0f)), (_5086 <= 0.0f)))) {
                                  _5095 = _4863 * _4814;
                                  _5099 = max(_4794, 0.0001f);
                                  // [sem: expr_sat]
                                  _5123 = saturate(_5086 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_5095 * _4817) + _4791) + (_5099 * _5004)), (((_5095 * _4818) + _4792) + (_5099 * _5005)), (((_5095 * _4819) + _4796) + (_5099 * _5006))), 0.0f)).x) * _4795) * saturate(1.0f - abs((_5086 * 2.0f) + -1.0f))));
                                } else {
                                  _5123 = _5086;  // [sem: expr_sat]
                                }
                                _5128 = (((_4756 * _4785) * _5123) + _4698);
                              }
                            }
                          } else {
                            _5128 = _4698;
                          }
                        } else {
                          _5128 = _4698;
                        }
                      } else {
                        _5128 = _4698;
                      }
                      _5129 = (int)(_4699) + (int)(1);
                      if ((uint)_5129 < (uint)16) {
                        _4698 = _5128;
                        _4699 = _5129;
                        continue;
                      } else {
                        _5132 = _5128;
                      }
                    } else {
                      _5132 = _4698;
                    }
                    break;
                    break;
                  }
                  _5135 = saturate(_5132);  // [sem: _5132_sat]
                } else {
                  _5135 = 0.0f;  // [sem: _5132_sat]
                }
                _5142 = max(_2690, (_3790 * _3788));
                _5143 = ((_3790 * 20.0f) * (saturate(_5135 + (_4692 * _4682)) + saturate(_4481 + (_4035 * _4023))));
              } else {
                _2711 = 0.0f;
                _2712 = 0.0f;
                _2713 = 0;
                while(true) {
                  if ((uint)_2713 < (uint)_847) {
                    if (!((((int)((uint)(1) << _2713)) & _685) == 0)) {
                      _2722 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2713]._relativeWorldToLocal)[0].x;
                      _2723 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2713]._relativeWorldToLocal)[1].x;
                      _2724 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2713]._relativeWorldToLocal)[2].x;
                      _2726 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2713]._relativeWorldToLocal)[0].y;
                      _2727 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2713]._relativeWorldToLocal)[1].y;
                      _2728 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2713]._relativeWorldToLocal)[2].y;
                      _2730 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2713]._relativeWorldToLocal)[0].z;
                      _2731 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2713]._relativeWorldToLocal)[1].z;
                      _2732 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2713]._relativeWorldToLocal)[2].z;
                      _2734 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2713]._relativeWorldToLocal)[0].w;
                      _2735 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2713]._relativeWorldToLocal)[1].w;
                      _2736 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2713]._relativeWorldToLocal)[2].w;
                      _2740 = mad(_2730, _656, mad(_2726, _655, (_2722 * _654))) + _2734;
                      _2744 = mad(_2731, _656, mad(_2727, _655, (_2723 * _654))) + _2735;
                      _2748 = mad(_2732, _656, mad(_2728, _655, (_2724 * _654))) + _2736;
                      if (!or(or((abs(_2740) >= 0.5f), (abs(_2744) >= 0.5f)), (abs(_2748) >= 0.5f))) {
                        // [sem: _3__36__0__0__g_texCloudDensityVolumeShadow_sampleLod]
                        _2772 = __3__36__0__0__g_texCloudDensityVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(min(max((_2740 + 0.5f), 0.03125f), 0.96875f), min(max((_2744 + 0.5f), 0.03125f), 0.96875f), ((min(max((_2748 + 0.5f), 0.03125f), 0.96875f) + ((float)((uint)((uint)(_2713))))) * 0.0625f)), 0.0f);
                        _2778 = max(_2711, _2772.x);
                        _2779 = max(_2712, _2772.y);
                      } else {
                        _2778 = _2711;
                        _2779 = _2712;
                      }
                    } else {
                      _2778 = _2711;
                      _2779 = _2712;
                    }
                    _2780 = (int)(_2713) + (int)(1);
                    if ((uint)_2780 < (uint)16) {
                      _2711 = _2778;
                      _2712 = _2779;
                      _2713 = _2780;
                      continue;
                    } else {
                      _2783 = _2778;
                      _2784 = _2779;
                    }
                  } else {
                    _2783 = _2711;
                    _2784 = _2712;
                  }
                  break;
                  break;
                }
                _2793 = max(_2671, 1e-20f);
                _5142 = max(_2690, ((log2(max((1.0f - _2783), 0.0019607844f)) * -1.3862944f) / _2793));
                _5143 = ((log2(max((1.0f - _2784), 0.0019607844f)) * -1.3862944f) / _2793);
              }
            } else {
              _5142 = _2690;
              _5143 = _2694;
            }
          }
          _5144 = dot(float3(_1313, _1314, _1315), float3(_1576, _1577, _1578));
          _5145 = _atmosphereThickness;
          _5148 = min(max(_1579, 16.0f), (_5145 + -16.0f));
          _5156 = max(_5148, 0.0f);
          _5158 = _earthRadius;
          _5165 = (-0.0f - sqrt(((_5158 * 2.0f) + _5156) * _5156)) / (_5158 + _5156);
          if (_5144 > _5165) {
            _5188 = ((exp2(log2(saturate((_5144 - _5165) / (1.0f - _5165))) * 0.2f) * 0.4921875f) + 0.50390625f);
          } else {
            _5188 = ((exp2(log2(saturate((_5165 - _5144) / (_5165 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          }
          // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
          _5193 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_5148 + -16.0f) / (_5145 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _5188), 0.0f);
          _5197 = _volumeFogScatterColor.x;
          _5198 = _volumeFogScatterColor.y;
          _5199 = _volumeFogScatterColor.z;
          _5203 = (_2608 > 0.0f);
          if (_5203) {
            _5205 = 1.0f - _2608;
            _5216 = (((_5197 + -1.0f) * _5205) + _2604);
            _5217 = (((_5198 + -1.0f) * _5205) + _2605);
            _5218 = (((_5199 + -1.0f) * _5205) + _2606);
          } else {
            _5216 = (_5197 * _2604);
            _5217 = (_5198 * _2605);
            _5218 = (_5199 * _2606);
          }
          _5219 = _2292 * saturate((1.0f - saturate(_647 / _261)) * 10.0f);
          if (_5219 > 1e-06f) {
            _5225 = max(_5219, 1e-06f);
            _5230 = ((_5219 * _2289) / _5225);
            _5231 = ((_5219 * _2290) / _5225);
            _5232 = ((_5219 * _2291) / _5225);
          } else {
            _5230 = 1.0f;
            _5231 = 1.0f;
            _5232 = 1.0f;
          }
          if (_5203) {
            _5234 = 1.0f - _2608;
            _5245 = (((_5230 + -1.0f) * _5234) + _2604);
            _5246 = (((_5231 + -1.0f) * _5234) + _2605);
            _5247 = (((_5232 + -1.0f) * _5234) + _2606);
          } else {
            _5245 = _5230;
            _5246 = _5231;
            _5247 = _5232;
          }
          _5252 = _650 * 0.5f;
          _5257 = ((_1589 + _620) * _5252) + _624;
          _5258 = ((_1590 + _619) * _5252) + _623;
          _5259 = ((_5219 + _618) * _5252) + _622;
          _5260 = ((_2615 + _617) * _5252) + _621;
          _5261 = _5260 + _5259;
          _5262 = _5193.x + _5257;
          _5266 = _rayleighScatteringColor;
          _5269 = (float)((uint)((uint)(((uint)((uint)(_5266)) >> 16) & 255)));
          _5272 = (float)((uint)((uint)(((uint)((uint)(_5266)) >> 8) & 255)));
          _5274 = (float)((uint)((uint)(_5266 & 255)));
          _5278 = _mieAerosolDensity;
          _5279 = _mieAerosolAbsorption;
          _5281 = _5278 * 2e-05f;
          _5282 = _5281 * (_5279 + 1.0f);
          _5283 = _5282 * (_5193.y + _5258);
          _5285 = _ozoneRatio;
          _5290 = _cloudScatteringCoefficient;
          _5291 = _distanceScale;
          _5292 = _5290 / _5291;
          // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
          // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
          _5294 = (_5269 * 1.9607843e-07f) + (_5285 * SKY_OZONE_1);
          _5295 = _5294 * _5262;
          _5296 = (_5292 * (_5142 + _5261)) + _5283;
          _5298 = (_5272 * 1.9607843e-07f) + (_5285 * SKY_OZONE_2);
          _5299 = _5298 * _5262;
          _5301 = (_5274 * 1.9607843e-07f) + (_5285 * SKY_OZONE_3);
          // RenoDX: <<< [Patch: SkySpectralOzone]
          _5302 = _5301 * _5262;
          _5307 = exp2((_5295 + _5296) * -1.442695f);
          _5308 = exp2((_5299 + _5296) * -1.442695f);
          _5309 = exp2((_5302 + _5296) * -1.442695f);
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
          float _cloudRedFactor = CloudReddeningFactor((_5261 * (_5142 + _5292)), _dawnDuskFactor, false);
          _5307 *= 1.f;               // R unchanged
          _5308 *= _cloudRedFactor;   // G attenuated
          _5309 *= _cloudRedFactor;   // B attenuated
          // RenoDX: <<< [Patch: DawnDuskCloudReddening]
          _5322 = ((_5308 * 0.33951f) + (_5307 * 0.61312f)) + (_5309 * 0.04737f);
          _5323 = ((_5308 * 0.91636f) + (_5307 * 0.0702f)) + (_5309 * 0.01345f);
          _5324 = ((_5308 * 0.10958f) + (_5307 * 0.02062f)) + (_5309 * 0.8698f);
          _5325 = _5322 * _1574;
          _5326 = _5325 * _1590;
          _5327 = _5323 * _1574;
          _5328 = _5327 * _1590;
          _5329 = _5324 * _1574;
          _5330 = _5329 * _1590;
          _5331 = _5292 * _5291;
          _5338 = exp2(log2(1.0f - exp2((_5331 * -14.42695f) * _5219)) * 1.25f);
          _5342 = 1.0f - exp2((_5331 * -288.539f) * _2615);
          _5344 = _1589 * 1.9607843e-07f;
          _5346 = ((_230 * 0.059683103f) * _1574) * _5344;
          _5353 = _miePhaseConst;
          _5354 = _5353 * _5353;
          _5368 = _mieScatterColor.x;
          _5369 = _mieScatterColor.y;
          _5370 = _mieScatterColor.z;
          // RenoDX: >>> [Patch: DawnDuskImprovements] [Version: 2.06.00]
          // Description: Sun Mie in-scatter of each ray-march step, computed with the dawn/dusk-boosted
          //              Henyey-Greenstein g so the glow around a low sun is as strong on this sky path
          //              as on the far-field and final segments. The Off branch is the native assignment.
          [branch]
          if (DAWN_DUSK_IMPROVEMENTS == 1.f) {
            float _rndx_mie_g2_5373 = _boostedMieG * _boostedMieG;
            _5373 = ((_5278 * 1.5915493e-06f) * (((1.0f - _rndx_mie_g2_5373) * 3.0f) / ((_rndx_mie_g2_5373 + 2.0f) * 2.0f))) * (_230 / exp2(log2((_rndx_mie_g2_5373 + 1.0f) - (_boostedMieG * _232)) * 1.5f));
          } else {
            _5373 = ((_5278 * 1.5915493e-06f) * (((1.0f - _5354) * 3.0f) / ((_5354 + 2.0f) * 2.0f))) * (_230 / exp2(log2((_5354 + 1.0f) - (_5353 * _232)) * 1.5f));
          }
          // RenoDX: <<< [Patch: DawnDuskImprovements]
          _5383 = _5338 * (((_240 * 64.0f) * _1574) * _5219);
          _5391 = (_258 * 2.0f) * _2615;
          _5394 = ((_5391 * _5216) * _5325) * _5342;
          _5397 = ((_5391 * _5217) * _5327) * _5342;
          _5400 = ((_5391 * _5218) * _5329) * _5342;
          _5417 = _precomputedAmbients[48].x;
          _5418 = _precomputedAmbients[48].y;
          _5419 = _precomputedAmbients[48].z;
          _5430 = (_5292 * (_5143 + _5261)) + (_5282 * _5258);
          _5439 = exp2(((_5294 * _5257) + _5430) * -1.442695f);
          _5440 = exp2(((_5298 * _5257) + _5430) * -1.442695f);
          _5441 = exp2(((_5301 * _5257) + _5430) * -1.442695f);
          // RenoDX: >>> [Patch: DawnDuskCloudReddening] [Version: 1.13.00]
          // Description: Attenuates only the exact green and blue members of this native RGB transmittance triplet using the path-specific cloud optical depth; red is unchanged and the helper returns identity unless all feature gates are active.
          float _rndx_cloud_red_2_5441 = CloudReddeningFactor((_5261 * (_5143 + _5292)), _dawnDuskFactor, false);
          _5440 *= _rndx_cloud_red_2_5441;
          _5441 *= _rndx_cloud_red_2_5441;
          // RenoDX: <<< [Patch: DawnDuskCloudReddening]
          _5460 = _1590 * _5281;
          // RenoDX: >>> [Patch: SkySpectralRayleigh] [Version: 1.16.00]
          // Description: Selects which matrix converts Rayleigh in-scatter radiance into the working
          //              space. Beta stays native everywhere, so extinction and ozone are untouched;
          //              only the conversion changes. Each row carries two Rayleigh radiance terms:
          //              the view-path term against the cloud-attenuated transmittance triple
          //              (_5307/_5308/_5309) and the sun-path term against the sun transmittance
          //              triple (_5439/_5440/_5441), and both convert per wavelength through
          //              SKY_SPECTRAL_TO_WORKING when enabled. The cloud, volume-fog and Mie terms
          //              carry display-referred artist colour and keep the vanilla matrix, as does
          //              transmittance itself. 2.04.00 gives the cloud and fog in-scatter per-channel
          //              weights (_5230.._5232, _5245.._5247); they stay inside the SKY_VAN_DOT factor
          //              exactly as the native expression has them. Each Off arm is the complete native
          //              expression.
          _5483 = SKY_SCATTERING
            ? (((((_5394 + ((_5383 * _5230) * _5322)) * _5292) + SKY_RAY_INSCATTER(0, _5307, _5308, _5309, _5269, _5272, _5274, _5346)) + ((_5373 * _5326) * _5368)) + (_1381 * SKY_RAY_INSCATTER(0, _5439, _5440, _5441, _5269, _5272, _5274, _5344) + _1381 * SKY_VAN_DOT(0, _5439, _5440, _5441) * ((_5368 * _5460) + (_5292 * ((_5245 * _2615) + (_5230 * _5219)))))) * _650
            : (((((_5394 + ((_5383 * _5230) * _5322)) * _5292) + ((_5269 * _5346) * _5322)) + ((_5373 * _5326) * _5368)) + ((_1381 * (((_5440 * 0.33951f) + (_5439 * 0.61312f)) + (_5441 * 0.04737f))) * (((_5368 * _5460) + (_5269 * _5344)) + (_5292 * ((_5245 * _2615) + (_5230 * _5219)))))) * _650;
          _5491 = SKY_SCATTERING
            ? (((((_5397 + ((_5383 * _5231) * _5323)) * _5292) + SKY_RAY_INSCATTER(1, _5307, _5308, _5309, _5269, _5272, _5274, _5346)) + ((_5373 * _5328) * _5369)) + (_1382 * SKY_RAY_INSCATTER(1, _5439, _5440, _5441, _5269, _5272, _5274, _5344) + _1382 * SKY_VAN_DOT(1, _5439, _5440, _5441) * ((_5369 * _5460) + (_5292 * ((_5246 * _2615) + (_5231 * _5219)))))) * _650
            : (((((_5397 + ((_5383 * _5231) * _5323)) * _5292) + ((_5272 * _5346) * _5323)) + ((_5373 * _5328) * _5369)) + ((_1382 * (((_5440 * 0.91636f) + (_5439 * 0.0702f)) + (_5441 * 0.01345f))) * (((_5369 * _5460) + (_5272 * _5344)) + (_5292 * ((_5246 * _2615) + (_5231 * _5219)))))) * _650;
          _5499 = SKY_SCATTERING
            ? (((((_5400 + ((_5383 * _5232) * _5324)) * _5292) + SKY_RAY_INSCATTER(2, _5307, _5308, _5309, _5269, _5272, _5274, _5346)) + ((_5373 * _5330) * _5370)) + (_1383 * SKY_RAY_INSCATTER(2, _5439, _5440, _5441, _5269, _5272, _5274, _5344) + _1383 * SKY_VAN_DOT(2, _5439, _5440, _5441) * ((_5370 * _5460) + (_5292 * ((_5247 * _2615) + (_5232 * _5219)))))) * _650
            : (((((_5400 + ((_5383 * _5232) * _5324)) * _5292) + ((_5274 * _5346) * _5324)) + ((_5373 * _5330) * _5370)) + ((_1383 * (((_5440 * 0.10958f) + (_5439 * 0.02062f)) + (_5441 * 0.8698f))) * (((_5370 * _5460) + (_5274 * _5344)) + (_5292 * ((_5247 * _2615) + (_5232 * _5219)))))) * _650;
          // RenoDX: <<< [Patch: SkySpectralRayleigh]
          if (_5219 > 0.001f) {
            _5502 = _cloudPhaseConstFront;
            _5503 = _5502 * 0.5f;
            _5504 = _5503 * _5503;
            _5518 = ((((1.0f - _5504) * 3.0f) / ((_5504 + 2.0f) * 2.0f)) * 0.07957747f) * (_230 / exp2(log2((1.0f - (_5502 * _220)) + _5504) * 1.5f));
            _5522 = (_5292 * ((_5142 * 0.2f) + _5261)) + _5283;
            _5529 = exp2((_5295 + _5522) * -1.442695f);
            _5530 = exp2((_5299 + _5522) * -1.442695f);
            _5531 = exp2((_5302 + _5522) * -1.442695f);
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
            float _cloudRedFactor3 = CloudReddeningFactor((_5261 * ((_5142 * 0.20000000298023224f) + _5292)), _dawnDuskFactor, false);
            _5529 *= 1.f;                // R unchanged
            _5530 *= _cloudRedFactor3;   // G attenuated
            _5531 *= _cloudRedFactor3;   // B attenuated
            // RenoDX: <<< [Patch: DawnDuskCloudReddening]
            _5550 = _5292 * (((_5219 * _1574) * 51.2f) * _650);
            _5567 = (((((_5550 * _5230) * _5338) * _5518) * (((_5530 * 0.33951f) + (_5529 * 0.61312f)) + (_5531 * 0.04737f))) + _5483);
            _5568 = (((((_5550 * _5231) * _5338) * _5518) * (((_5530 * 0.91636f) + (_5529 * 0.0702f)) + (_5531 * 0.01345f))) + _5491);
            _5569 = (((((_5550 * _5232) * _5338) * _5518) * (((_5530 * 0.10958f) + (_5529 * 0.02062f)) + (_5531 * 0.8698f))) + _5499);
          } else {
            _5567 = _5483;
            _5568 = _5491;
            _5569 = _5499;
          }
          _5570 = saturate(((float)((int)((int)(((float)((uint)((uint)(_1274)))) * 0.33f)))) + _147) * _215;
          _5583 = _643;
          _5584 = select(_1269, _1271, 0);
          _5585 = _1274;
          _5586 = (((((_5394 + (_5326 * _5281)) * _650) * _5417) + _627) + (_5567 * _5570));
          _5587 = (((((_5397 + (_5328 * _5281)) * _650) * _5418) + _626) + (_5568 * _5570));
          _5588 = (((((_5400 + (_5330 * _5281)) * _650) * _5419) + _625) + (_5569 * _5570));
          _5589 = _5257;
          _5590 = _5258;
          _5591 = _5259;
          _5592 = _5260;
          _5593 = _1589;
          _5594 = _1590;
          _5595 = _5219;
          _5596 = _2615;
          _5597 = ((int)(uint)(_1290));
          _5598 = ((int)(uint)((int)(exp2((_5261 * -1.442695f) * _5292) < 0.001f)));
        }
        _5599 = (uint)((uint)(_5585)) + (uint)(1);
        if (and(and(((uint)_5599 < (uint)300), (_5597 != 0)), (_5598 == 0))) {
          _616 = _5597;
          _617 = _5596;
          _618 = _5595;
          _619 = _5594;
          _620 = _5593;
          _621 = _5592;
          _622 = _5591;
          _623 = _5590;
          _624 = _5589;
          _625 = _5588;
          _626 = _5587;
          _627 = _5586;
          _628 = _5599;
          _629 = _5584;
          _630 = _5583;
          continue;
        }
        break;
        break;
      }
      _5607 = select((_5598 != 0), 1e+06f, _5591);
      if (_148) {
        _5610 = _earthRadius;
        _5612 = _cloudCirrusAltitude;
        _5613 = _5612 + _5610;
        _5617 = _170 - ((_167 - (_5613 * _5613)) * _171);
        if (!(_5617 < 0.0f)) {
          _5625 = ((sqrt(_5617) - _166) / (_164 * 2.0f));
        } else {
          _5625 = -1.0f;
        }
        _5629 = _170 - ((_167 - (_5610 * _5610)) * _171);
        if (!(_5629 < 0.0f)) {
          _5637 = ((sqrt(_5629) - _166) / (_164 * 2.0f));
        } else {
          _5637 = -1.0f;
        }
        if (and((_5625 >= 0.0f), (_5637 <= 0.0f))) {
          _5642 = _cloudCirrusScale;
          _5643 = _5642 * 5e-05f;
          _5644 = _5625 * _132;
          _5646 = _5625 * _134;
          _5647 = _5644 + _155;
          _5648 = (_5625 * _133) + _156;
          _5649 = _5646 + _157;
          _5653 = _cloudScroll.x;
          _5654 = _cloudScroll.y;
          _5657 = (_5647 * _5643) - (_5654 * 0.0003f);
          _5658 = (_5649 * _5643) - (_5653 * 0.0003f);
          // [sem: _3__36__0__0__g_texCirrus_SampleBias]
          _5662 = __3__36__0__0__g_texCirrus.SampleBias(__0__95__0__0__g_samplerAnisotropicWrap, float2(_5657, _5658), -1.0f, int2(0, 0));
          _54[0] = _5662.x;
          _54[1] = _5662.y;
          _54[2] = _5662.z;
          _54[3] = _5662.w;
          _5671 = _cloudCirrusDensity;
          _5674 = max(0.01f, ((3.0f - _5671) * 20000.0f));
          _5678 = sqrt((_5644 * _5644) + (_5646 * _5646));
          if (!(_5678 > _5674)) {
            _5686 = (1.0f - cos((1.5707964f / _5674) * _5678));
          } else {
            _5686 = 1.0f;
          }
          _5687 = _5686 * _5671;
          _5688 = _cloudCirrusWeightR;
          _5690 = _cloudCirrusWeightG;
          _5691 = _cloudCirrusWeightB;
          _54[0] = ((_5662.x * _5688) * _5687);
          _54[1] = ((_5687 * _5662.y) * _5690);
          _54[2] = ((_5687 * _5662.z) * _5691);
          _5716 = ((((sin(mad(_5658, -0.6f, (_5657 * 0.8f)) * 3.03f) * 0.25f) * sin(mad(_5658, 0.8f, (_5657 * 0.6f)) * 3.03f)) + ((sin(_5657 * 1.5f) * 0.5f) * sin(_5658 * 1.5f))) * 1.6000001f) + 1.5f;
          _5719 = (int)(min(max(_5716, 0.0f), 2.0f));
          _5728 = _54[min((uint)(_5719), 3u)];
          _5731 = (((_54[min((uint)(((int)((int)(_5719) + (int)(1)) % (int)(3))), 3u)]) - _5728) * saturate(_5716 - ((float)((int)(_5719))))) + _5728;
          _5732 = _5648 + _159;
          _5733 = _5647 * _5647;
          _5735 = _5649 * _5649;
          _5736 = _5735 + _5733;
          _5738 = sqrt(_5736 + (_5732 * _5732));
          _5739 = _5647 / _5738;
          _5740 = _5732 / _5738;
          _5741 = _5649 / _5738;
          _5742 = _5738 - _5610;
          if (_5742 > 0.0f) {
            _5745 = dot(float3(_5739, _5740, _5741), float3(_132, _133, _134));
            _5747 = _sunDirection.x;
            _5748 = _sunDirection.y;
            _5749 = _sunDirection.z;
            _5752 = _atmosphereThickness;
            _5755 = min(max(_5742, 16.0f), (_5752 + -16.0f));
            _5763 = max(_5755, 0.0f);
            _5770 = (-0.0f - sqrt((_5763 + (_5610 * 2.0f)) * _5763)) / (_5763 + _5610);
            if (_5745 > _5770) {
              _5793 = ((exp2(log2(saturate((_5745 - _5770) / (1.0f - _5770))) * 0.2f) * 0.4921875f) + 0.50390625f);
            } else {
              _5793 = ((exp2(log2(saturate((_5770 - _5745) / (_5770 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
            }
            // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod]
            _5803 = __3__36__0__0__g_texPrecomputedLUTMultiGatherAccum.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(((exp2(log2(saturate((_5755 + -16.0f) / (_5752 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _5793, ((1.0f - exp2(-1.1541561f - (dot(float3(_5739, _5740, _5741), float3(_5747, _5748, _5749)) * 4.039546f))) * 1.0280913f)), 0.0f);
            _5808 = _5803.x;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _5809 = _5803.y;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _5810 = _5803.z;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
          } else {
            _5808 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _5809 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _5810 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
          }
          _5812 = _sunDirection.x;
          _5813 = _sunDirection.y;
          _5814 = _sunDirection.z;
          _5815 = max(_5742, 0.01f);
          _5816 = -0.0f - _5815;
          _5818 = _rayleighScaledHeight;
          _5820 = _mieScaledHeight;
          _5825 = exp2((_5816 / _5818) * 1.442695f);
          _5826 = exp2((_5816 / _5820) * 1.442695f);
          _5828 = _viewPos.x;
          _5829 = _viewPos.z;
          _5830 = _5647 - _5828;
          _5831 = _5649 - _5829;
          _5834 = (_5830 * _5830) + (_5831 * _5831);
          _5835 = sqrt(_5834);
          _5837 = _cloudAltitude;
          _5841 = max(((_5835 * _5835) + -400000.0f), 0.0f) * 1e-06f;
          _5842 = _5837 - _5841;
          _5844 = _cloudAlpha;
          _5846 = _cloudDetailScale;
          _5847 = _5846 * 0.004f;
          _5848 = _cloudDetailRatio;
          _5849 = _cloudBaseScale;
          _5850 = _5849 * 0.0004f;
          _5851 = _cloudBaseContrast;
          _5853 = _cloudThickness;
          _5854 = _5648 + _5610;
          _5861 = (((-0.0f - _5610) - _5842) + sqrt(_5736 + (_5854 * _5854))) / _5853;
          if (!or((_5861 < 0.0f), (_5861 > 1.0f))) {
            _5868 = _cloudBaseDensity;
            _5873 = _cloudSeed;
            _5875 = _time.x;
            _5876 = _cloudFlow;
            _5877 = _cloudScrollMultiplier;
            _5881 = (((_5876 * 0.001f) * _5877) * _5875) + _5873;
            _5882 = _5648 - _5842;
            _5883 = _5850 * _5647;
            _5885 = _5850 * _5649;
            _5886 = (_5850 * _5882) - _5881;
            _5887 = _5849 * -0.0019999999f;
            _5888 = _5887 * _5653;
            _5889 = _5887 * _5654;
            _5896 = _5850 * _5653;
            _5897 = _5850 * _5654;
            _5900 = (_5896 * -0.9863413f) - (_5897 * 0.3600427f);
            _5903 = (_5896 * 0.3600427f) - (_5897 * 0.9863413f);
            _5917 = 1.0f - sqrt(saturate((1.0f - _5861) * 1.4285715f));
            _5919 = saturate(_5861 * 10.0f);  // [sem: expr_sat]
            _5923 = max((_5917 * 0.5f), ((_5917 * _5917) * _5917));
            _5924 = (_5851 * 10.0f) + 1.0f;
            _5925 = (saturate((_5868 * 0.5f) + 0.175f) * 3.0f) + -1.55f;
            _5935 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_5883 * 0.7f) + 0.37f) + _5900), (_5886 + 0.29f), (((_5885 * 0.7f) + 0.71f) + _5903)), 0.0f)).x) + -0.5f) + (_5925 / _5924)) * ((_5851 * 12.857142f) + 1.2857143f)) - _5923) * _5919;
            _5942 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_5888 + _5883), _5886, (_5889 + _5885)), 0.0f)).x) + -0.5f) * _5924) + _5925) - _5923) * _5919;
            if (!and((_5935 <= 0.0f), (_5942 <= 0.0f))) {
              _5947 = _5847 * _5647;
              _5949 = _5847 * _5649;
              _5950 = _5847 / _5850;
              _5955 = (_5847 * _5882) - (_5950 * _5881);
              _5964 = saturate(max((_5835 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
              _5966 = 1.884f - (_5964 * 1.413f);
              _5967 = _5966 * _5847;
              _5968 = _5967 * _5647;
              _5970 = _5967 * _5649;
              _5974 = -1.2355001f - (_5964 * 0.7065f);
              _5975 = _5896 * _5974;
              _5976 = _5897 * _5974;
              _5984 = (_5967 * _5882) - ((_5881 * 4.355f) * _5950);
              _5991 = (saturate(_5861 * 4.0f) * 0.8f) + 0.2f;
              _5992 = _5900 * 1.4285715f;
              _5993 = _5903 * 1.4285715f;
              [branch]
              if (_5935 > 0.0f) {
                _6016 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_5950 * _5992) + _5947), _5955, ((_5950 * _5993) + _5949)), 0.0f)).x)) * _5991) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_5975 + (_5966 * _5992)) * _5950) + _5968), _5984, (((_5976 + (_5966 * _5993)) * _5950) + _5970)), 0.0f)).x));
              } else {
                _6016 = 0.0f;
              }
              _6017 = _6016 * _5848;
              _6024 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_5950 * _5888) + _5947), _5955, ((_5950 * _5889) + _5949)), 0.0f)).x)) * _5848) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_5975 + (_5966 * _5888)) * _5950) + _5968), _5984, (((_5976 + (_5966 * _5889)) * _5950) + _5970)), 0.0f)).x)) * _5991;
              _6035 = ((1.0f - ((1.0f - saturate((_5942 - _6024) / (1.0f - _6024))) * (1.0f - saturate((_5935 - _6017) / (1.0f - _6017))))) * _5844);
            } else {
              _6035 = 0.0f;
            }
          } else {
            _6035 = 0.0f;
          }
          _6036 = _cloudFadeRange;
          if (_6036 > 1e-05f) {
            _6039 = _cloudNear;
            _6047 = saturate((((1.0f - _6039) * _5835) / max(1e-05f, _6036)) + _6039);  // [sem: expr_sat]
          } else {
            _6047 = 1.0f;  // [sem: expr_sat]
          }
          _6050 = _cloudDensityVolumeInfo.x;
          _6052 = select(((uint)_6050 < (uint)17), _6050, 0);
          if (!or((_473 == 0), (_6052 == 0))) {
            _6057 = _cloudDensityVolumeInfo.y;
            _6059 = ((_6057 & 32) != 0);
            _6061 = 0.0f;
            _6062 = 0;
            while(true) {
              if ((uint)_6062 < (uint)_6052) {
                if (!((((int)((uint)(1) << _6062)) & _473) == 0)) {
                  _6071 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6062]._relativeWorldToLocal)[0].x;
                  _6072 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6062]._relativeWorldToLocal)[1].x;
                  _6073 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6062]._relativeWorldToLocal)[2].x;
                  _6075 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6062]._relativeWorldToLocal)[0].y;
                  _6076 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6062]._relativeWorldToLocal)[1].y;
                  _6077 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6062]._relativeWorldToLocal)[2].y;
                  _6079 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6062]._relativeWorldToLocal)[0].z;
                  _6080 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6062]._relativeWorldToLocal)[1].z;
                  _6081 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6062]._relativeWorldToLocal)[2].z;
                  _6083 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6062]._relativeWorldToLocal)[0].w;
                  _6084 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6062]._relativeWorldToLocal)[1].w;
                  _6085 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6062]._relativeWorldToLocal)[2].w;
                  _6089 = mad(_6079, _5649, mad(_6075, _5648, (_6071 * _5647))) + _6083;
                  _6093 = mad(_6080, _5649, mad(_6076, _5648, (_6072 * _5647))) + _6084;
                  _6097 = mad(_6081, _5649, mad(_6077, _5648, (_6073 * _5647))) + _6085;
                  _6099 = abs(_6093);
                  _6105 = max((abs(_6089) + -0.5f), max((_6099 + -0.5f), (abs(_6097) + -0.5f)));
                  if (!(_6105 >= 0.0f)) {
                    _6109 = __3__37__0__0__g_cloudDensityVolumes[_6062]._shapeParameter.y;
                    _6112 = max((saturate(_6109) * 0.5f), 0.0001f);
                    _6115 = saturate((_6112 + _6105) / _6112);  // [sem: expr_sat]
                    _6120 = 1.0f - ((_6115 * _6115) * (3.0f - (_6115 * 2.0f)));
                    if (!(_6120 <= 0.0f)) {
                      bool __defer_6122_6148 = false;
                      if (!(_6059) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_6089 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_6093 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_6097 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_6062)) << 3))), 0))).x) > 0.5f)) {
                        __defer_6122_6148 = true;
                      } else {
                        _6490 = _6061;
                      }
                      if (__defer_6122_6148) {
                        _6149 = __3__37__0__0__g_cloudDensityVolumes[_6062]._shapeParameter.x;
                        _6150 = __3__37__0__0__g_cloudDensityVolumes[_6062]._shapeParameter.z;
                        _6151 = __3__37__0__0__g_cloudDensityVolumes[_6062]._shapeParameter.w;
                        _6153 = __3__37__0__0__g_cloudDensityVolumes[_6062]._macroNoiseParameter.x;
                        _6154 = __3__37__0__0__g_cloudDensityVolumes[_6062]._macroNoiseParameter.y;
                        _6155 = __3__37__0__0__g_cloudDensityVolumes[_6062]._macroNoiseParameter.z;
                        _6156 = __3__37__0__0__g_cloudDensityVolumes[_6062]._macroNoiseParameter.w;
                        _6158 = __3__37__0__0__g_cloudDensityVolumes[_6062]._detailNoiseParameter.x;
                        _6159 = __3__37__0__0__g_cloudDensityVolumes[_6062]._detailNoiseParameter.y;
                        _6160 = __3__37__0__0__g_cloudDensityVolumes[_6062]._detailNoiseParameter.z;
                        _6161 = __3__37__0__0__g_cloudDensityVolumes[_6062]._detailNoiseParameter.w;
                        _6163 = __3__37__0__0__g_cloudDensityVolumes[_6062]._modeParameter.x;
                        _6164 = __3__37__0__0__g_cloudDensityVolumes[_6062]._modeParameter.y;
                        _6166 = __3__37__0__0__g_cloudDensityVolumes[_6062]._vortexParameter.x;
                        _6167 = __3__37__0__0__g_cloudDensityVolumes[_6062]._vortexParameter.y;
                        _6168 = __3__37__0__0__g_cloudDensityVolumes[_6062]._vortexParameter.z;
                        _6169 = __3__37__0__0__g_cloudDensityVolumes[_6062]._vortexParameter.w;
                        _6171 = __3__37__0__0__g_cloudDensityVolumes[_6062]._spiralParameter.x;
                        _6172 = __3__37__0__0__g_cloudDensityVolumes[_6062]._spiralParameter.y;
                        _6173 = __3__37__0__0__g_cloudDensityVolumes[_6062]._spiralParameter.z;
                        _6174 = __3__37__0__0__g_cloudDensityVolumes[_6062]._spiralParameter.w;
                        _6176 = __3__37__0__0__g_cloudDensityVolumes[_6062]._animationParameter.x;
                        _6177 = __3__37__0__0__g_cloudDensityVolumes[_6062]._animationParameter.y;
                        _6178 = __3__37__0__0__g_cloudDensityVolumes[_6062]._animationParameter.z;
                        _6179 = __3__37__0__0__g_cloudDensityVolumes[_6062]._animationParameter.w;
                        _6181 = __3__37__0__0__g_cloudDensityVolumes[_6062]._flowParameter.x;
                        _6182 = __3__37__0__0__g_cloudDensityVolumes[_6062]._flowParameter.y;
                        _6183 = __3__37__0__0__g_cloudDensityVolumes[_6062]._flowParameter.z;
                        _6185 = __3__37__0__0__g_cloudDensityVolumes[_6062]._tornadoParameter.x;
                        _6186 = __3__37__0__0__g_cloudDensityVolumes[_6062]._tornadoParameter.y;
                        _6187 = __3__37__0__0__g_cloudDensityVolumes[_6062]._tornadoParameter.z;
                        _6188 = __3__37__0__0__g_cloudDensityVolumes[_6062]._tornadoParameter.w;
                        bool __defer_6148_6225 = false;
                        if (_6059) {
                          __defer_6148_6225 = true;
                        } else {
                          _6194 = (max(_6154, 0.0f) * 0.5f) + (max(_6151, 0.0001f) - _6150);
                          if (_6163 == 1) {
                            _6216 = (((_6194 + 1.001f) + max(_6176, 0.0f)) + (max(_6169, 0.0f) * 0.5f));
                            _6217 = (1.0f / max(max(_6172, _6173), 0.0001f));
                          } else {
                            if (_6163 == 2) {
                              _6216 = ((_6194 + 0.001f) + max(max(_6185, _6186), 0.0001f));
                              _6217 = 0.0f;
                            } else {
                              _6216 = (_6194 + 1.001f);
                              _6217 = 1.0f;
                            }
                          }
                          _6218 = _6216 * 0.5f;
                          _6219 = _6217 * _6093;
                          if (_6218 > 0.0f) {
                            if (dot(float3(_6089, _6219, _6097), float3(_6089, _6219, _6097)) < (_6218 * _6218)) {
                              __defer_6148_6225 = true;
                            } else {
                              _6490 = _6061;
                            }
                          } else {
                            _6490 = _6061;
                          }
                        }
                        if (__defer_6148_6225) {
                          _6227 = _time.x;
                          _6232 = sqrt((_6097 * _6097) + (_6089 * _6089)) * 2.0f;
                          _6236 = saturate(1.0f - (_6232 / max(_6167, 0.0001f)));  // [sem: expr_sat]
                          _6237 = _6227 * _6179;
                          _6238 = (_6163 == 1);
                          _6239 = (_6163 == 2);
                          bool __defer_6225_6349 = false;
                          bool __defer_6225_6338 = false;
                          if (_6238) {
                            _6316 = exp2(log2(_6236) * max(_6174, 0.0001f));
                            _6318 = max(_6173, 0.0001f);
                            _6322 = _6093 / (((max(_6172, 0.0001f) - _6318) * _6316) + _6318);
                            _6329 = (((_6236 * _6236) * _6166) * ((_6232 * _6168) + _6093)) - (_6236 * _6237);
                            _6330 = sin(_6329);
                            _6331 = cos(_6329);
                            _6334 = (_6331 * _6089) - (_6330 * _6097);
                            _6337 = (_6331 * _6097) + (_6330 * _6089);
                            if (_6239) {
                              _6339 = 0.0f;
                              _6340 = 1.0f;
                              _6341 = _6316;
                              _6342 = _6236;
                              _6343 = _6334;
                              _6344 = _6322;
                              _6345 = _6337;
                              __defer_6225_6338 = true;
                            } else {
                              _6350 = _6316;
                              _6351 = _6334;
                              _6352 = _6322;
                              _6353 = _6337;
                              __defer_6225_6349 = true;
                            }
                          } else {
                            if (_6239) {
                              _6243 = saturate(_6093 + 0.5f);  // [sem: expr_sat]
                              _6249 = max(_6185, 0.0001f);
                              _6252 = ((max(_6186, 0.0001f) - _6249) * exp2(log2(_6243) * max(_6187, 0.0001f))) + _6249;
                              _6254 = atan(_6097 / _6089);
                              _6257 = (_6089 < 0.0f);
                              _6258 = (_6089 == 0.0f);
                              _6259 = (_6097 >= 0.0f);
                              _6260 = (_6097 < 0.0f);
                              _6270 = max(((float)((uint)((uint)(_6164)))), 1.0f);
                              _6271 = _6243 * _6168;
                              _6282 = _6252 * _6161;
                              _6284 = max((_6252 - _6282), 0.0f);
                              _6285 = _6232 - _6284;
                              _6286 = _6284 * (acos(min(max(cos(((((_6271 * -6.2831855f) - _6237) + select(and(_6258, _6259), 1.5707964f, select(and(_6258, _6260), -1.5707964f, select(and(_6257, _6260), (_6254 + -3.1415927f), select(and(_6257, _6259), (_6254 + 3.1415927f), _6254))))) * _6270) + _6171), -1.0f), 1.0f)) / _6270);
                              _6291 = _6232 - _6252;
                              _6300 = saturate(1.0f - (_6232 / _6252));  // [sem: expr_sat]
                              _6303 = ((_6300 + _6271) * _6166) - _6237;
                              _6304 = sin(_6303);
                              _6305 = cos(_6303);
                              _6339 = ((saturate(_6169) * (((-0.0f - _6291) - _6282) + sqrt((_6285 * _6285) + (_6286 * _6286)))) + _6291);
                              _6340 = _6252;
                              _6341 = 0.0f;
                              _6342 = _6300;
                              _6343 = ((_6305 * _6089) - (_6304 * _6097));
                              _6344 = _6093;
                              _6345 = ((_6305 * _6097) + (_6304 * _6089));
                              __defer_6225_6338 = true;
                            } else {
                              _6350 = 0.0f;
                              _6351 = _6089;
                              _6352 = _6093;
                              _6353 = _6097;
                              __defer_6225_6349 = true;
                            }
                          }
                          if (__defer_6225_6338) {
                            _6365 = _6340;
                            _6366 = _6341;
                            _6367 = _6342;
                            _6368 = _6343;
                            _6369 = _6344;
                            _6370 = _6345;
                            _6371 = max(_6339, ((_6099 * 2.0f) + -1.0f));
                          }
                          if (__defer_6225_6349) {
                            _6354 = _6351 * 2.0f;
                            _6355 = _6352 * 2.0f;
                            _6356 = _6353 * 2.0f;
                            _6365 = 1.0f;
                            _6366 = _6350;
                            _6367 = _6236;
                            _6368 = _6351;
                            _6369 = _6352;
                            _6370 = _6353;
                            _6371 = (sqrt(((_6355 * _6355) + (_6354 * _6354)) + (_6356 * _6356)) + -1.0f);
                          }
                          if (_6154 > 0.0f) {
                            _6374 = _6227 * _6177;
                            _6378 = max(_6153, 0.0001f);
                            _6396 = (_6371 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_6374 * _6181) + _6155) + (_6378 * _6368)), (((_6374 * _6182) + _6156) + (_6378 * _6369)), (((_6374 * _6183) + _6160) + (_6378 * _6370))), 0.0f)).x) + -0.5f) * _6154));
                          } else {
                            _6396 = _6371;
                          }
                          if (and(_6238, (_6169 > 0.0f))) {
                            _6401 = atan(_6097 / _6089);
                            _6404 = (_6089 < 0.0f);
                            _6405 = (_6089 == 0.0f);
                            _6406 = (_6097 >= 0.0f);
                            _6407 = (_6097 < 0.0f);
                            _6429 = (_6396 - (((_6169 * 0.5f) * _6367) * cos(((((_6232 * _6168) - _6237) + select(and(_6405, _6406), 1.5707964f, select(and(_6405, _6407), -1.5707964f, select(and(_6404, _6407), (_6401 + -3.1415927f), select(and(_6404, _6406), (_6401 + 3.1415927f), _6401))))) * max(((float)((uint)((uint)(_6164)))), 1.0f)) + _6171)));
                          } else {
                            _6429 = _6396;
                          }
                          if (and(_6239, (_6188 > 0.0f))) {
                            _6437 = max(_6429, ((_6365 * _6188) - _6232));
                          } else {
                            _6437 = _6429;
                          }
                          _6439 = max(_6151, 0.0001f);
                          _6445 = saturate((((_6150 - (_6366 * _6176)) + _6437) + _6439) / (_6439 * 2.0f));  // [sem: expr_sat]
                          _6450 = 1.0f - ((_6445 * _6445) * (3.0f - (_6445 * 2.0f)));
                          if (!or((_6450 >= 1.0f), or((_6159 <= 0.0f), (_6450 <= 0.0f)))) {
                            _6457 = _6227 * _6178;
                            _6461 = max(_6158, 0.0001f);
                            // [sem: expr_sat]
                            _6485 = saturate(_6450 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_6457 * _6181) + _6155) + (_6461 * _6368)), (((_6457 * _6182) + _6156) + (_6461 * _6369)), (((_6457 * _6183) + _6160) + (_6461 * _6370))), 0.0f)).x) * _6159) * saturate(1.0f - abs((_6450 * 2.0f) + -1.0f))));
                          } else {
                            _6485 = _6450;  // [sem: expr_sat]
                          }
                          _6490 = (((_6120 * _6149) * _6485) + _6061);
                        }
                      }
                    } else {
                      _6490 = _6061;
                    }
                  } else {
                    _6490 = _6061;
                  }
                } else {
                  _6490 = _6061;
                }
                _6491 = (int)(_6062) + (int)(1);
                if ((uint)_6491 < (uint)16) {
                  _6061 = _6490;
                  _6062 = _6491;
                  continue;
                } else {
                  _6494 = _6490;
                }
              } else {
                _6494 = _6061;
              }
              break;
              break;
            }
            _6497 = saturate(_6494);  // [sem: _6494_sat]
          } else {
            _6497 = 0.0f;  // [sem: _6494_sat]
          }
          _6500 = _viewPos.y;
          _6501 = _5648 - _6500;
          _6504 = sqrt(_5834 + (_6501 * _6501));
          _6508 = _heightFogScale;
          _6510 = max(1e-06f, (_6508 * 0.0025f));
          _6511 = _6510 * _5653;
          _6512 = _6510 * _5654;
          _6513 = _6510 * _5647;
          _6514 = _6510 * _5648;
          _6515 = _6510 * _5649;
          // [sem: _3__36__0__0__g_texCloudDetail_sampleLod]
          _6536 = __3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_6513 * 6.393882f) - (_6511 * 1.871f)), (_6514 * 6.393882f), ((_6515 * 6.393882f) - (_6512 * 1.871f))), 0.0f);
          _6542 = _heightFogNoiseRange_reserved.x;
          _6544 = saturate(1.0f - _6542);  // [sem: expr_sat]
          _6549 = _heightFogBaseline;
          _6552 = _heightFogFalloff;
          _6557 = _heightFogDensity;
          _6561 = (((saturate(_6504 * 0.0078125f) * 2.0f) * exp2((_6552 * -0.14426951f) * max(0.001f, (_5815 - _6549)))) * ((((1.0f - _6544) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_6513 * 0.5127f) - _6511), (_6514 * 0.5127f), ((_6515 * 0.5127f) - _6512)), 0.0f)).x))) * (((0.5f - _6536.x) * saturate((_6504 + -300.0f) * 0.0025f)) + _6536.x)) + _6544)) * _6557;
          _6562 = _5648 - _5837;
          _6564 = (_6562 + _5841) / _5853;
          if (!(_5813 > 0.0f)) {
            _6568 = _moonDirection.y;
            if (!(_5813 > _6568)) {
              _6571 = _moonDirection.x;
              _6572 = _moonDirection.z;
              _6574 = _6571;
              _6575 = _6568;
              _6576 = _6572;
            } else {
              _6574 = _5812;
              _6575 = _5813;
              _6576 = _5814;
            }
          } else {
            _6574 = _5812;
            _6575 = _5813;
            _6576 = _5814;
          }
          _6577 = (_6575 > 0.0f);
          _6586 = ((0.5f - (((float)((int)((int)((int)(uint)(_6577)) - (int)((int)(uint)((int)(_6575 < 0.0f)))))) * 0.5f)) * _5853) + _5842;
          if (_5648 < _5842) {
            _6589 = dot(float3(0.0f, 1.0f, 0.0f), float3(_6574, _6575, _6576));
            _6595 = select((abs(_6589) < 1e-08f), 1e+08f, ((_6586 - dot(float3(0.0f, 1.0f, 0.0f), float3(_5647, _5648, _5649))) / _6589));
            _6601 = ((_6595 * _6574) + _5647);
            _6602 = _6586;
            _6603 = ((_6595 * _6576) + _5649);
          } else {
            _6601 = _5647;
            _6602 = _5648;
            _6603 = _5649;
          }
          _6616 = _cloudScatteringCoefficient;
          _6617 = _distanceScale;
          _6618 = _6616 / _6617;
          _6623 = abs(_6575);
          _6625 = saturate(_6623 * 4.0f);  // [sem: expr_sat]
          _6627 = (_6625 * _6625) * exp2(((_6617 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3((((_6601 - _5828) * 5e-05f) + 0.5f), ((_6602 - _5837) / _5853), (((_6603 - _5829) * 5e-05f) + 0.5f)), 0.0f)).x)) * _6618);
          _6633 = ((1.0f - _6627) * saturate((_6562 - _5853) * 0.1f)) + _6627;
          _6636 = -0.0f - _6618;
          _6637 = (log2(_6633) * 0.6931472f) / _6636;
          _6641 = (log2(max(_6633, 0.5f)) * 0.6931472f) / _6636;
          bool __branch_chain_6600;
          if (and((_6564 >= 0.0f), (_6564 <= 1.0f))) {
            _6648 = 16;
            __branch_chain_6600 = true;
          } else {
            if (_6497 > 0.001f) {
              _6648 = 8;
              __branch_chain_6600 = true;
            } else {
              _9101 = _6637;
              _9102 = _6641;
              __branch_chain_6600 = false;
            }
          }
          if (__branch_chain_6600) {
            if (saturate(_6497 + (_6047 * _6035)) > 0.001f) {
              _6652 = _cloudDensityVolumeInfo.y;
              if (or((!(_6497 > 0.001f)), ((_6648 & _6652) == 0))) {
                _6746 = (_5648 - _5842) / _5853;
                if (and(and((_6746 >= 0.0f), (_6746 <= 1.0f)), (_6623 > 0.001f))) {
                  _6761 = min(300.0f, (((_5842 - _5648) + select(_6577, _5853, 0.0f)) / _6575));
                } else {
                  _6761 = 300.0f;
                }
                if (!((uint)((int)((uint)((uint)(_6050)) + (uint)(-1))) > (uint)15)) {
                  if ((_6652 & 1) == 0) {
                    _6966 = 0.0f;
                    _6967 = 3.4028235e+38f;
                    _6968 = ((int)((uint)((uint)(1) << (_6050 & 31)) + (uint)(-1)));
                  } else {
                    _6773 = 0;
                    _6774 = 3.4028235e+38f;
                    _6775 = 0.0f;
                    _6776 = 0;
                    while(true) {
                      if ((uint)_6773 < (uint)_6050) {
                        _6781 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6773]._relativeWorldToLocal)[0].x;
                        _6782 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6773]._relativeWorldToLocal)[1].x;
                        _6783 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6773]._relativeWorldToLocal)[2].x;
                        _6785 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6773]._relativeWorldToLocal)[0].y;
                        _6786 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6773]._relativeWorldToLocal)[1].y;
                        _6787 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6773]._relativeWorldToLocal)[2].y;
                        _6789 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6773]._relativeWorldToLocal)[0].z;
                        _6790 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6773]._relativeWorldToLocal)[1].z;
                        _6791 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6773]._relativeWorldToLocal)[2].z;
                        _6793 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6773]._relativeWorldToLocal)[0].w;
                        _6794 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6773]._relativeWorldToLocal)[1].w;
                        _6795 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6773]._relativeWorldToLocal)[2].w;
                        _6799 = mad(_6789, _5649, mad(_6785, _5648, (_6781 * _5647))) + _6793;
                        _6803 = mad(_6790, _5649, mad(_6786, _5648, (_6782 * _5647))) + _6794;
                        _6807 = mad(_6791, _5649, mad(_6787, _5648, (_6783 * _5647))) + _6795;
                        _6810 = mad(_6789, _6576, mad(_6785, _6575, (_6781 * _6574)));
                        _6813 = mad(_6790, _6576, mad(_6786, _6575, (_6782 * _6574)));
                        _6816 = mad(_6791, _6576, mad(_6787, _6575, (_6783 * _6574)));
                        _6817 = abs(_6810);
                        bool __defer_6778_6822 = false;
                        if (!(_6817 < 1e-06f) || !(abs(_6799) > 0.5f)) {
                          __defer_6778_6822 = true;
                        } else {
                          _6956 = _6774;
                          _6957 = _6775;
                          _6958 = _6776;
                        }
                        if (__defer_6778_6822) {
                          _6823 = abs(_6813);
                          bool __defer_6822_6828 = false;
                          if (!(_6823 < 1e-06f) || !(abs(_6803) > 0.5f)) {
                            __defer_6822_6828 = true;
                          } else {
                            _6956 = _6774;
                            _6957 = _6775;
                            _6958 = _6776;
                          }
                          if (__defer_6822_6828) {
                            _6829 = abs(_6816);
                            bool __defer_6828_6834 = false;
                            if (!(_6829 < 1e-06f) || !(abs(_6807) > 0.5f)) {
                              __defer_6828_6834 = true;
                            } else {
                              _6956 = _6774;
                              _6957 = _6775;
                              _6958 = _6776;
                            }
                            if (__defer_6828_6834) {
                              _6844 = max(_6817, 1e-06f) * select((_6810 < 0.0f), -1.0f, 1.0f);
                              _6845 = max(_6823, 1e-06f) * select((_6813 < 0.0f), -1.0f, 1.0f);
                              _6846 = max(_6829, 1e-06f) * select((_6816 < 0.0f), -1.0f, 1.0f);
                              _6850 = (-0.5f - _6799) / _6844;
                              _6851 = (-0.5f - _6803) / _6845;
                              _6852 = (-0.5f - _6807) / _6846;
                              _6856 = (0.5f - _6799) / _6844;
                              _6857 = (0.5f - _6803) / _6845;
                              _6858 = (0.5f - _6807) / _6846;
                              _6869 = max(max(max(min(_6850, _6856), min(_6851, _6857)), min(_6852, _6858)), 0.0f);
                              _6870 = min(min(min(max(_6850, _6856), max(_6851, _6857)), max(_6852, _6858)), 3.4028235e+38f);
                              if (!(_6870 < _6869)) {
                                _6874 = __3__37__0__0__g_cloudDensityVolumes[_6773]._shapeParameter.z;
                                _6875 = __3__37__0__0__g_cloudDensityVolumes[_6773]._shapeParameter.w;
                                _6877 = __3__37__0__0__g_cloudDensityVolumes[_6773]._macroNoiseParameter.y;
                                _6879 = __3__37__0__0__g_cloudDensityVolumes[_6773]._modeParameter.x;
                                _6882 = __3__37__0__0__g_cloudDensityVolumes[_6773]._tornadoParameter.x;
                                _6883 = __3__37__0__0__g_cloudDensityVolumes[_6773]._tornadoParameter.y;
                                _6888 = (max(_6877, 0.0f) * 0.5f) + (max(_6875, 0.0001f) - _6874);
                                if (_6879 == 1) {
                                  _6893 = __3__37__0__0__g_cloudDensityVolumes[_6773]._animationParameter.x;
                                  _6894 = __3__37__0__0__g_cloudDensityVolumes[_6773]._spiralParameter.z;
                                  _6895 = __3__37__0__0__g_cloudDensityVolumes[_6773]._spiralParameter.y;
                                  _6897 = __3__37__0__0__g_cloudDensityVolumes[_6773]._vortexParameter.w;
                                  _6916 = (((_6888 + 1.001f) + max(_6893, 0.0f)) + (max(_6897, 0.0f) * 0.5f));
                                  _6917 = (1.0f / max(max(_6895, _6894), 0.0001f));
                                } else {
                                  if (_6879 == 2) {
                                    _6916 = ((_6888 + 0.001f) + max(max(_6882, _6883), 0.0001f));
                                    _6917 = 0.0f;
                                  } else {
                                    _6916 = (_6888 + 1.001f);
                                    _6917 = 1.0f;
                                  }
                                }
                                _6918 = _6916 * 0.5f;
                                if (!(_6918 <= 0.0f)) {
                                  _6921 = _6917 * _6803;
                                  _6922 = _6917 * _6813;
                                  _6923 = dot(float3(_6810, _6922, _6816), float3(_6810, _6922, _6816));
                                  _6926 = dot(float3(_6799, _6921, _6807), float3(_6799, _6921, _6807)) - (_6918 * _6918);
                                  bool __defer_6920_6946 = false;
                                  if (_6923 < 1e-12f) {
                                    _6947 = (_6926 < 0.0f);
                                    _6948 = _6869;
                                    _6949 = _6870;
                                    __defer_6920_6946 = true;
                                  } else {
                                    _6931 = dot(float3(_6799, _6921, _6807), float3(_6810, _6922, _6816));
                                    _6934 = (_6931 * _6931) - (_6926 * _6923);
                                    if (!(_6934 < 0.0f)) {
                                      _6937 = sqrt(_6934);
                                      _6941 = max(_6869, (((-0.0f - _6931) - _6937) / _6923));
                                      _6944 = min(_6870, ((_6937 - _6931) / _6923));
                                      _6947 = (_6944 >= _6941);
                                      _6948 = _6941;
                                      _6949 = _6944;
                                      __defer_6920_6946 = true;
                                    } else {
                                      _6956 = _6774;
                                      _6957 = _6775;
                                      _6958 = _6776;
                                    }
                                  }
                                  if (__defer_6920_6946) {
                                    if (_6947) {
                                      _6956 = min(_6774, _6948);
                                      _6957 = max(_6775, _6949);
                                      _6958 = ((int)(_6776) | (int)((int)((uint)(1) << _6773)));
                                    } else {
                                      _6956 = _6774;
                                      _6957 = _6775;
                                      _6958 = _6776;
                                    }
                                  }
                                } else {
                                  _6956 = _6774;
                                  _6957 = _6775;
                                  _6958 = _6776;
                                }
                              } else {
                                _6956 = _6774;
                                _6957 = _6775;
                                _6958 = _6776;
                              }
                            }
                          }
                        }
                        _6959 = (int)(_6773) + (int)(1);
                        if ((uint)_6959 < (uint)16) {
                          _6773 = _6959;
                          _6774 = _6956;
                          _6775 = _6957;
                          _6776 = _6958;
                          continue;
                        } else {
                          _6962 = _6956;
                          _6963 = _6957;
                          _6964 = _6958;
                        }
                      } else {
                        _6962 = _6774;
                        _6963 = _6775;
                        _6964 = _6776;
                      }
                      _6966 = _6962;
                      _6967 = _6963;
                      _6968 = _6964;
                      break;
                    }
                  }
                } else {
                  _6966 = 3.4028235e+38f;
                  _6967 = 0.0f;
                  _6968 = 0;
                }
                _6969 = _6761 * 0.2f;
                _6973 = _6761 * 0.1f;
                _6980 = _climateTextureOnePixelMeter.x;
                _6981 = _climateTextureOnePixelMeter.y;
                _6993 = 0.0f;
                _6994 = _6969;
                _6995 = (_6969 * _6574);
                _6996 = (_6969 * _6575);
                _6997 = (_6969 * _6576);
                _6998 = _6973;
                _6999 = ((_6973 * _6574) + _5647);
                _7000 = ((_6973 * _6575) + _5648);
                _7001 = ((_6973 * _6576) + _5649);
                _7002 = 0;
                while(true) {
                  _7006 = select(and((_6998 >= _6966), (_6998 <= _6967)), _6968, 0);
                  _7007 = _7000 + _5610;
                  _7011 = (_7001 * _7001) + (_6999 * _6999);
                  _7015 = _earthRadius;
                  _7016 = -0.0f - _7015;
                  _7017 = sqrt(_7011 + (_7007 * _7007)) - _7015;
                  _7019 = _viewPos.x;
                  _7020 = _viewPos.z;
                  _7021 = _6999 - _7019;
                  _7022 = _7001 - _7020;
                  _7026 = sqrt((_7021 * _7021) + (_7022 * _7022));
                  _7028 = _cloudAltitude;
                  _7032 = max(((_7026 * _7026) + -400000.0f), 0.0f) * 1e-06f;
                  _7036 = _cloudThickness;
                  _7037 = ((_7017 - _7028) + _7032) / _7036;
                  _7038 = (_7006 == 0);
                  bool __defer_6992_7734 = false;
                  bool __defer_6992_7051 = false;
                  if (!(_7038) || ((_7038) && (!(or((_7037 < 0.0f), (_7037 > 1.0f)))))) {
                    __defer_6992_7051 = true;
                  } else {
                    bool __branch_chain_7043;
                    if (!and((_6998 > _6967), (_7017 > (_7036 + _7028)))) {
                      _7735 = _6993;
                      __branch_chain_7043 = true;
                    } else {
                      if (!(dot(float3(_6999, _7007, _7001), float3(_6574, _6575, _6576)) >= 0.0f)) {
                        _7735 = _6993;
                        __branch_chain_7043 = true;
                      } else {
                        _7747 = _6993;
                        __branch_chain_7043 = false;
                      }
                    }
                    if (__branch_chain_7043) {
                      __defer_6992_7734 = true;
                    }
                  }
                  if (__defer_6992_7051) {
                    _7052 = _7028 - _7032;
                    _7054 = _cloudAlpha;
                    _7056 = _cloudDetailScale;
                    _7057 = _7056 * 0.004f;
                    _7058 = _cloudDetailRatio;
                    _7059 = _cloudBaseScale;
                    _7060 = _7059 * 0.0004f;
                    _7061 = _cloudBaseContrast;
                    _7062 = _7015 + _7000;
                    _7068 = ((_7016 - _7052) + sqrt(_7011 + (_7062 * _7062))) / _7036;
                    if (!or((_7068 < 0.0f), (_7068 > 1.0f))) {
                      _7075 = _cloudBaseDensity;
                      _7081 = _cloudSeed;
                      _7083 = _time.x;
                      _7084 = _cloudFlow;
                      _7085 = _cloudScrollMultiplier;
                      _7089 = (((_7085 * 0.001f) * _7084) * _7083) + _7081;
                      _7090 = _7000 - _7052;
                      _7091 = _7060 * _6999;
                      _7093 = _7060 * _7001;
                      _7094 = (_7060 * _7090) - _7089;
                      _7096 = _cloudScroll.x;
                      _7097 = _cloudScroll.y;
                      _7098 = _7059 * -0.0019999999f;
                      _7099 = _7096 * _7098;
                      _7100 = _7097 * _7098;
                      _7107 = _7096 * _7060;
                      _7108 = _7097 * _7060;
                      _7111 = (_7107 * -0.9863413f) - (_7108 * 0.3600427f);
                      _7114 = (_7107 * 0.3600427f) - (_7108 * 0.9863413f);
                      _7128 = 1.0f - sqrt(saturate((1.0f - _7068) * 1.4285715f));
                      _7130 = saturate(_7068 * 10.0f);  // [sem: expr_sat]
                      _7134 = max((_7128 * 0.5f), ((_7128 * _7128) * _7128));
                      _7135 = (_7061 * 10.0f) + 1.0f;
                      _7137 = ((((float4)(__3__36__0__0__g_climateTex2.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((((_5647 / _6980) + _662) / _671), (1.0f - (((_5649 / _6981) + _663) / _672))), 0.0f))).x) + -1.55f) + (saturate((_7075 * 0.5f) + 0.175f) * 3.0f);
                      _7147 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7091 * 0.7f) + 0.37f) + _7111), (_7094 + 0.29f), (((_7093 * 0.7f) + 0.71f) + _7114)), 0.0f)).x) + -0.5f) + (_7137 / _7135)) * ((_7061 * 12.857142f) + 1.2857143f)) - _7134) * _7130;
                      _7154 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_7099 + _7091), _7094, (_7100 + _7093)), 0.0f)).x) + -0.5f) * _7135) + _7137) - _7134) * _7130;
                      if (!and((_7147 <= 0.0f), (_7154 <= 0.0f))) {
                        _7159 = _7057 * _6999;
                        _7161 = _7057 * _7001;
                        _7162 = _7057 / _7060;
                        _7167 = (_7057 * _7090) - (_7162 * _7089);
                        _7176 = saturate(max((_7026 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                        _7178 = 1.884f - (_7176 * 1.413f);
                        _7179 = _7178 * _7057;
                        _7180 = _7179 * _6999;
                        _7182 = _7179 * _7001;
                        _7186 = -1.2355001f - (_7176 * 0.7065f);
                        _7187 = _7107 * _7186;
                        _7188 = _7108 * _7186;
                        _7196 = (_7179 * _7090) - ((_7089 * 4.355f) * _7162);
                        _7204 = (saturate(_7068 * 4.0f) * 0.8f) + 0.2f;
                        _7205 = (((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7187 + (_7178 * _7099)) * _7162) + _7180), _7196, (((_7188 + (_7178 * _7100)) * _7162) + _7182)), 0.0f)).x) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_7162 * _7099) + _7159), _7167, ((_7162 * _7100) + _7161)), 0.0f)).x))) * _7204;
                        _7206 = _7111 * 1.4285715f;
                        _7207 = _7114 * 1.4285715f;
                        [branch]
                        if (_7147 > 0.0f) {
                          _7230 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_7162 * _7206) + _7159), _7167, ((_7162 * _7207) + _7161)), 0.0f)).x)) * _7204) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7187 + (_7178 * _7206)) * _7162) + _7180), _7196, (((_7188 + (_7178 * _7207)) * _7162) + _7182)), 0.0f)).x));
                        } else {
                          _7230 = 0.0f;
                        }
                        _7233 = ((_7176 * 0.4f) + 0.1f) * _7058;
                        _7234 = _7230 * _7233;
                        _7239 = _7205 * _7233;
                        _7244 = _7230 * _7058;
                        _7249 = _7205 * _7058;
                        _7265 = ((1.0f - ((1.0f - saturate((_7154 - _7239) / (1.0f - _7239))) * (1.0f - saturate((_7147 - _7234) / (1.0f - _7234))))) * _7054);
                        _7266 = ((1.0f - ((1.0f - saturate((_7154 - _7249) / (1.0f - _7249))) * (1.0f - saturate((_7147 - _7244) / (1.0f - _7244))))) * _7054);
                      } else {
                        _7265 = 0.0f;
                        _7266 = 0.0f;
                      }
                    } else {
                      _7265 = 0.0f;
                      _7266 = 0.0f;
                    }
                    _7268 = _cloudDensityVolumeInfo.x;
                    _7270 = select(((uint)_7268 < (uint)17), _7268, 0);
                    if (!or(_7038, (_7270 == 0))) {
                      _7274 = _cloudDensityVolumeInfo.y;
                      _7276 = ((_7274 & 32) != 0);
                      _7278 = 0.0f;
                      _7279 = 0;
                      while(true) {
                        if ((uint)_7279 < (uint)_7270) {
                          if (!((((int)((uint)(1) << _7279)) & _7006) == 0)) {
                            _7288 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7279]._relativeWorldToLocal)[0].x;
                            _7289 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7279]._relativeWorldToLocal)[1].x;
                            _7290 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7279]._relativeWorldToLocal)[2].x;
                            _7292 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7279]._relativeWorldToLocal)[0].y;
                            _7293 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7279]._relativeWorldToLocal)[1].y;
                            _7294 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7279]._relativeWorldToLocal)[2].y;
                            _7296 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7279]._relativeWorldToLocal)[0].z;
                            _7297 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7279]._relativeWorldToLocal)[1].z;
                            _7298 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7279]._relativeWorldToLocal)[2].z;
                            _7300 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7279]._relativeWorldToLocal)[0].w;
                            _7301 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7279]._relativeWorldToLocal)[1].w;
                            _7302 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7279]._relativeWorldToLocal)[2].w;
                            _7306 = mad(_7296, _7001, mad(_7292, _7000, (_7288 * _6999))) + _7300;
                            _7310 = mad(_7297, _7001, mad(_7293, _7000, (_7289 * _6999))) + _7301;
                            _7314 = mad(_7298, _7001, mad(_7294, _7000, (_7290 * _6999))) + _7302;
                            _7316 = abs(_7310);
                            _7322 = max((abs(_7306) + -0.5f), max((_7316 + -0.5f), (abs(_7314) + -0.5f)));
                            if (!(_7322 >= 0.0f)) {
                              _7326 = __3__37__0__0__g_cloudDensityVolumes[_7279]._shapeParameter.y;
                              _7329 = max((saturate(_7326) * 0.5f), 0.0001f);
                              _7332 = saturate((_7329 + _7322) / _7329);  // [sem: expr_sat]
                              _7337 = 1.0f - ((_7332 * _7332) * (3.0f - (_7332 * 2.0f)));
                              if (!(_7337 <= 0.0f)) {
                                bool __defer_7339_7365 = false;
                                if (!(_7276) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_7306 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_7310 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_7314 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_7279)) << 3))), 0))).x) > 0.5f)) {
                                  __defer_7339_7365 = true;
                                } else {
                                  _7708 = _7278;
                                }
                                if (__defer_7339_7365) {
                                  _7366 = __3__37__0__0__g_cloudDensityVolumes[_7279]._shapeParameter.x;
                                  _7367 = __3__37__0__0__g_cloudDensityVolumes[_7279]._shapeParameter.z;
                                  _7368 = __3__37__0__0__g_cloudDensityVolumes[_7279]._shapeParameter.w;
                                  _7370 = __3__37__0__0__g_cloudDensityVolumes[_7279]._macroNoiseParameter.x;
                                  _7371 = __3__37__0__0__g_cloudDensityVolumes[_7279]._macroNoiseParameter.y;
                                  _7372 = __3__37__0__0__g_cloudDensityVolumes[_7279]._macroNoiseParameter.z;
                                  _7373 = __3__37__0__0__g_cloudDensityVolumes[_7279]._macroNoiseParameter.w;
                                  _7375 = __3__37__0__0__g_cloudDensityVolumes[_7279]._detailNoiseParameter.x;
                                  _7376 = __3__37__0__0__g_cloudDensityVolumes[_7279]._detailNoiseParameter.y;
                                  _7377 = __3__37__0__0__g_cloudDensityVolumes[_7279]._detailNoiseParameter.z;
                                  _7378 = __3__37__0__0__g_cloudDensityVolumes[_7279]._detailNoiseParameter.w;
                                  _7380 = __3__37__0__0__g_cloudDensityVolumes[_7279]._modeParameter.x;
                                  _7381 = __3__37__0__0__g_cloudDensityVolumes[_7279]._modeParameter.y;
                                  _7383 = __3__37__0__0__g_cloudDensityVolumes[_7279]._vortexParameter.x;
                                  _7384 = __3__37__0__0__g_cloudDensityVolumes[_7279]._vortexParameter.y;
                                  _7385 = __3__37__0__0__g_cloudDensityVolumes[_7279]._vortexParameter.z;
                                  _7386 = __3__37__0__0__g_cloudDensityVolumes[_7279]._vortexParameter.w;
                                  _7388 = __3__37__0__0__g_cloudDensityVolumes[_7279]._spiralParameter.x;
                                  _7389 = __3__37__0__0__g_cloudDensityVolumes[_7279]._spiralParameter.y;
                                  _7390 = __3__37__0__0__g_cloudDensityVolumes[_7279]._spiralParameter.z;
                                  _7391 = __3__37__0__0__g_cloudDensityVolumes[_7279]._spiralParameter.w;
                                  _7393 = __3__37__0__0__g_cloudDensityVolumes[_7279]._animationParameter.x;
                                  _7394 = __3__37__0__0__g_cloudDensityVolumes[_7279]._animationParameter.y;
                                  _7395 = __3__37__0__0__g_cloudDensityVolumes[_7279]._animationParameter.z;
                                  _7396 = __3__37__0__0__g_cloudDensityVolumes[_7279]._animationParameter.w;
                                  _7398 = __3__37__0__0__g_cloudDensityVolumes[_7279]._flowParameter.x;
                                  _7399 = __3__37__0__0__g_cloudDensityVolumes[_7279]._flowParameter.y;
                                  _7400 = __3__37__0__0__g_cloudDensityVolumes[_7279]._flowParameter.z;
                                  _7402 = __3__37__0__0__g_cloudDensityVolumes[_7279]._tornadoParameter.x;
                                  _7403 = __3__37__0__0__g_cloudDensityVolumes[_7279]._tornadoParameter.y;
                                  _7404 = __3__37__0__0__g_cloudDensityVolumes[_7279]._tornadoParameter.z;
                                  _7405 = __3__37__0__0__g_cloudDensityVolumes[_7279]._tornadoParameter.w;
                                  bool __defer_7365_7442 = false;
                                  if (_7276) {
                                    __defer_7365_7442 = true;
                                  } else {
                                    _7411 = (max(_7371, 0.0f) * 0.5f) + (max(_7368, 0.0001f) - _7367);
                                    if (_7380 == 1) {
                                      _7433 = (((_7411 + 1.001f) + max(_7393, 0.0f)) + (max(_7386, 0.0f) * 0.5f));
                                      _7434 = (1.0f / max(max(_7389, _7390), 0.0001f));
                                    } else {
                                      if (_7380 == 2) {
                                        _7433 = ((_7411 + 0.001f) + max(max(_7402, _7403), 0.0001f));
                                        _7434 = 0.0f;
                                      } else {
                                        _7433 = (_7411 + 1.001f);
                                        _7434 = 1.0f;
                                      }
                                    }
                                    _7435 = _7433 * 0.5f;
                                    _7436 = _7434 * _7310;
                                    if (_7435 > 0.0f) {
                                      if (dot(float3(_7306, _7436, _7314), float3(_7306, _7436, _7314)) < (_7435 * _7435)) {
                                        __defer_7365_7442 = true;
                                      } else {
                                        _7708 = _7278;
                                      }
                                    } else {
                                      _7708 = _7278;
                                    }
                                  }
                                  if (__defer_7365_7442) {
                                    _7444 = _time.x;
                                    _7449 = sqrt((_7314 * _7314) + (_7306 * _7306)) * 2.0f;
                                    _7453 = saturate(1.0f - (_7449 / max(_7384, 0.0001f)));  // [sem: expr_sat]
                                    _7454 = _7444 * _7396;
                                    _7455 = (_7380 == 1);
                                    _7456 = (_7380 == 2);
                                    bool __defer_7442_7566 = false;
                                    bool __defer_7442_7555 = false;
                                    if (_7455) {
                                      _7533 = exp2(log2(_7453) * max(_7391, 0.0001f));
                                      _7535 = max(_7390, 0.0001f);
                                      _7539 = _7310 / (((max(_7389, 0.0001f) - _7535) * _7533) + _7535);
                                      _7546 = (((_7453 * _7453) * _7383) * ((_7449 * _7385) + _7310)) - (_7453 * _7454);
                                      _7547 = sin(_7546);
                                      _7548 = cos(_7546);
                                      _7551 = (_7548 * _7306) - (_7547 * _7314);
                                      _7554 = (_7548 * _7314) + (_7547 * _7306);
                                      if (_7456) {
                                        _7556 = 0.0f;
                                        _7557 = 1.0f;
                                        _7558 = _7533;
                                        _7559 = _7453;
                                        _7560 = _7551;
                                        _7561 = _7539;
                                        _7562 = _7554;
                                        __defer_7442_7555 = true;
                                      } else {
                                        _7567 = _7533;
                                        _7568 = _7551;
                                        _7569 = _7539;
                                        _7570 = _7554;
                                        __defer_7442_7566 = true;
                                      }
                                    } else {
                                      if (_7456) {
                                        _7460 = saturate(_7310 + 0.5f);  // [sem: expr_sat]
                                        _7466 = max(_7402, 0.0001f);
                                        _7469 = ((max(_7403, 0.0001f) - _7466) * exp2(log2(_7460) * max(_7404, 0.0001f))) + _7466;
                                        _7471 = atan(_7314 / _7306);
                                        _7474 = (_7306 < 0.0f);
                                        _7475 = (_7306 == 0.0f);
                                        _7476 = (_7314 >= 0.0f);
                                        _7477 = (_7314 < 0.0f);
                                        _7487 = max(((float)((uint)((uint)(_7381)))), 1.0f);
                                        _7488 = _7460 * _7385;
                                        _7499 = _7469 * _7378;
                                        _7501 = max((_7469 - _7499), 0.0f);
                                        _7502 = _7449 - _7501;
                                        _7503 = _7501 * (acos(min(max(cos(((((_7488 * -6.2831855f) - _7454) + select(and(_7475, _7476), 1.5707964f, select(and(_7475, _7477), -1.5707964f, select(and(_7474, _7477), (_7471 + -3.1415927f), select(and(_7474, _7476), (_7471 + 3.1415927f), _7471))))) * _7487) + _7388), -1.0f), 1.0f)) / _7487);
                                        _7508 = _7449 - _7469;
                                        _7517 = saturate(1.0f - (_7449 / _7469));  // [sem: expr_sat]
                                        _7520 = ((_7517 + _7488) * _7383) - _7454;
                                        _7521 = sin(_7520);
                                        _7522 = cos(_7520);
                                        _7556 = ((saturate(_7386) * (((-0.0f - _7508) - _7499) + sqrt((_7502 * _7502) + (_7503 * _7503)))) + _7508);
                                        _7557 = _7469;
                                        _7558 = 0.0f;
                                        _7559 = _7517;
                                        _7560 = ((_7522 * _7306) - (_7521 * _7314));
                                        _7561 = _7310;
                                        _7562 = ((_7522 * _7314) + (_7521 * _7306));
                                        __defer_7442_7555 = true;
                                      } else {
                                        _7567 = 0.0f;
                                        _7568 = _7306;
                                        _7569 = _7310;
                                        _7570 = _7314;
                                        __defer_7442_7566 = true;
                                      }
                                    }
                                    if (__defer_7442_7555) {
                                      _7582 = _7557;
                                      _7583 = _7558;
                                      _7584 = _7559;
                                      _7585 = _7560;
                                      _7586 = _7561;
                                      _7587 = _7562;
                                      _7588 = max(_7556, ((_7316 * 2.0f) + -1.0f));
                                    }
                                    if (__defer_7442_7566) {
                                      _7571 = _7568 * 2.0f;
                                      _7572 = _7569 * 2.0f;
                                      _7573 = _7570 * 2.0f;
                                      _7582 = 1.0f;
                                      _7583 = _7567;
                                      _7584 = _7453;
                                      _7585 = _7568;
                                      _7586 = _7569;
                                      _7587 = _7570;
                                      _7588 = (sqrt(((_7572 * _7572) + (_7571 * _7571)) + (_7573 * _7573)) + -1.0f);
                                    }
                                    if (_7371 > 0.0f) {
                                      _7591 = _7444 * _7394;
                                      _7595 = max(_7370, 0.0001f);
                                      _7613 = (_7588 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7591 * _7398) + _7372) + (_7595 * _7585)), (((_7591 * _7399) + _7373) + (_7595 * _7586)), (((_7591 * _7400) + _7377) + (_7595 * _7587))), 0.0f)).x) + -0.5f) * _7371));
                                    } else {
                                      _7613 = _7588;
                                    }
                                    if (and(_7455, (_7386 > 0.0f))) {
                                      _7618 = atan(_7314 / _7306);
                                      _7621 = (_7306 < 0.0f);
                                      _7622 = (_7306 == 0.0f);
                                      _7623 = (_7314 >= 0.0f);
                                      _7624 = (_7314 < 0.0f);
                                      _7646 = (_7613 - (((_7386 * 0.5f) * _7584) * cos(((((_7449 * _7385) - _7454) + select(and(_7622, _7623), 1.5707964f, select(and(_7622, _7624), -1.5707964f, select(and(_7621, _7624), (_7618 + -3.1415927f), select(and(_7621, _7623), (_7618 + 3.1415927f), _7618))))) * max(((float)((uint)((uint)(_7381)))), 1.0f)) + _7388)));
                                    } else {
                                      _7646 = _7613;
                                    }
                                    if (and(_7456, (_7405 > 0.0f))) {
                                      _7654 = max(_7646, ((_7582 * _7405) - _7449));
                                    } else {
                                      _7654 = _7646;
                                    }
                                    _7656 = max(_7368, 0.0001f);
                                    _7662 = saturate((((_7367 - (_7583 * _7393)) + _7654) + _7656) / (_7656 * 2.0f));  // [sem: expr_sat]
                                    _7667 = 1.0f - ((_7662 * _7662) * (3.0f - (_7662 * 2.0f)));
                                    if (!or((_7667 >= 1.0f), or(or(((_6652 & 2) != 0), (_7376 <= 0.0f)), (_7667 <= 0.0f)))) {
                                      _7675 = _7444 * _7395;
                                      _7679 = max(_7375, 0.0001f);
                                      // [sem: expr_sat]
                                      _7703 = saturate(_7667 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7675 * _7398) + _7372) + (_7679 * _7585)), (((_7675 * _7399) + _7373) + (_7679 * _7586)), (((_7675 * _7400) + _7377) + (_7679 * _7587))), 0.0f)).x) * _7376) * saturate(1.0f - abs((_7667 * 2.0f) + -1.0f))));
                                    } else {
                                      _7703 = _7667;  // [sem: expr_sat]
                                    }
                                    _7708 = (((_7337 * _7366) * _7703) + _7278);
                                  }
                                }
                              } else {
                                _7708 = _7278;
                              }
                            } else {
                              _7708 = _7278;
                            }
                          } else {
                            _7708 = _7278;
                          }
                          _7709 = (int)(_7279) + (int)(1);
                          if ((uint)_7709 < (uint)16) {
                            _7278 = _7708;
                            _7279 = _7709;
                            continue;
                          } else {
                            _7712 = _7708;
                          }
                        } else {
                          _7712 = _7278;
                        }
                        break;
                        break;
                      }
                      _7715 = saturate(_7712);  // [sem: _7712_sat]
                    } else {
                      _7715 = 0.0f;  // [sem: _7712_sat]
                    }
                    _7717 = saturate(_7715 + _7265);  // [sem: expr_sat]
                    _7721 = _distanceScale;
                    _7722 = _cloudScatteringCoefficient;
                    _7735 = ((((exp2((((_6993 * -0.0072134747f) * _6994) * _7721) * (_7722 / _7721)) * (saturate(_7715 + _7266) - _7717)) + _7717) * _6994) + _6993);
                    __defer_6992_7734 = true;
                  }
                  if (__defer_6992_7734) {
                    _7736 = _6998 + _6994;
                    _7737 = _6999 + _6995;
                    _7738 = _7000 + _6996;
                    _7739 = _7001 + _6997;
                    _7740 = _6994 * 1.3f;
                    _7741 = _6995 * 1.3f;
                    _7742 = _6996 * 1.3f;
                    _7743 = _6997 * 1.3f;
                    _7744 = (int)(_7002) + (int)(1);
                    if ((uint)_7744 < (uint)6) {
                      _6993 = _7735;
                      _6994 = _7740;
                      _6995 = _7741;
                      _6996 = _7742;
                      _6997 = _7743;
                      _6998 = _7736;
                      _6999 = _7737;
                      _7000 = _7738;
                      _7001 = _7739;
                      _7002 = _7744;
                      continue;
                    } else {
                      _7747 = _7735;
                    }
                  }
                  break;
                  break;
                }
                _7749 = _distanceScale;
                _7753 = _cloudDensityVolumeInfo.y;
                _7757 = _climateTextureOnePixelMeter.x;
                _7758 = _climateTextureOnePixelMeter.y;
                // [sem: _3__36__0__0__g_climateTex2_sampleLod]
                _7766 = __3__36__0__0__g_climateTex2.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((((_5647 / _7757) + _662) / _671), (1.0f - (((_5649 / _7758) + _663) / _672))), 0.0f);
                _7770 = select(((_7753 & 4) != 0), 1, (((uint)((uint)(_7753)) >> 1) & 1));
                _7771 = _5647 + 50.0f;
                _7772 = _5648 + 200.0f;
                _7773 = _7771 - _7019;
                _7774 = _5649 - _7020;
                _7778 = sqrt((_7773 * _7773) + (_7774 * _7774));
                _7783 = _7028 - (max(((_7778 * _7778) + -400000.0f), 0.0f) * 1e-06f);
                _7785 = _cloudAlpha;
                _7787 = _cloudDetailScale;
                _7788 = _7787 * 0.004f;
                _7789 = _cloudDetailRatio;
                _7790 = _cloudBaseScale;
                _7791 = _7790 * 0.0004f;
                _7792 = _cloudBaseContrast;
                _7793 = _7792 * 10.0f;
                _7794 = _7015 + _7772;
                _7796 = _7794 * _7794;
                _7802 = ((_7016 - _7783) + sqrt(((_7771 * _7771) + _5735) + _7796)) / _7036;
                if (!or((_7802 < 0.0f), (_7802 > 1.0f))) {
                  _7808 = _cloudBaseDensity;
                  _7814 = _cloudSeed;
                  _7816 = _time.x;
                  _7817 = _cloudFlow;
                  _7818 = _cloudScrollMultiplier;
                  _7822 = (((_7818 * 0.001f) * _7817) * _7816) + _7814;
                  _7823 = _7772 - _7783;
                  _7824 = _7791 * _7771;
                  _7826 = _7791 * _5649;
                  _7827 = (_7791 * _7823) - _7822;
                  _7828 = _cloudScroll.x;
                  _7829 = _cloudScroll.y;
                  _7830 = _7790 * -0.0019999999f;
                  _7831 = _7830 * _7828;
                  _7832 = _7830 * _7829;
                  _7839 = _7791 * _7828;
                  _7840 = _7791 * _7829;
                  _7843 = (_7839 * -0.9863413f) - (_7840 * 0.3600427f);
                  _7846 = (_7839 * 0.3600427f) - (_7840 * 0.9863413f);
                  _7860 = 1.0f - sqrt(saturate((1.0f - _7802) * 1.4285715f));
                  _7862 = saturate(_7802 * 10.0f);  // [sem: expr_sat]
                  _7866 = max((_7860 * 0.5f), ((_7860 * _7860) * _7860));
                  _7867 = _7793 + 1.0f;
                  _7869 = (_7766.x + -1.55f) + (saturate((_7808 * 0.5f) + 0.175f) * 3.0f);
                  _7879 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7824 * 0.7f) + 0.37f) + _7843), (_7827 + 0.29f), (((_7826 * 0.7f) + 0.71f) + _7846)), 0.0f)).x) + -0.5f) + (_7869 / _7867)) * ((_7792 * 12.857142f) + 1.2857143f)) - _7866) * _7862;
                  _7886 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_7831 + _7824), _7827, (_7832 + _7826)), 0.0f)).x) + -0.5f) * _7867) + _7869) - _7866) * _7862;
                  if (!and((_7879 <= 0.0f), (_7886 <= 0.0f))) {
                    _7891 = _7788 * _7771;
                    _7893 = _7788 * _5649;
                    _7894 = _7788 / _7791;
                    _7899 = (_7788 * _7823) - (_7894 * _7822);
                    _7908 = saturate(max((_7778 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                    _7910 = 1.884f - (_7908 * 1.413f);
                    _7911 = _7910 * _7788;
                    _7912 = _7911 * _7771;
                    _7914 = _7911 * _5649;
                    _7918 = -1.2355001f - (_7908 * 0.7065f);
                    _7919 = _7839 * _7918;
                    _7920 = _7840 * _7918;
                    _7928 = (_7911 * _7823) - ((_7822 * 4.355f) * _7894);
                    _7935 = (saturate(_7802 * 4.0f) * 0.8f) + 0.2f;
                    _7936 = _7843 * 1.4285715f;
                    _7937 = _7846 * 1.4285715f;
                    [branch]
                    if (_7879 > 0.0f) {
                      _7960 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_7894 * _7936) + _7891), _7899, ((_7894 * _7937) + _7893)), 0.0f)).x)) * _7935) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7919 + (_7910 * _7936)) * _7894) + _7912), _7928, (((_7920 + (_7910 * _7937)) * _7894) + _7914)), 0.0f)).x));
                    } else {
                      _7960 = 0.0f;
                    }
                    _7963 = ((_7908 * 0.4f) + 0.1f) * _7789;
                    _7964 = _7960 * _7963;
                    _7971 = ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7919 + (_7910 * _7831)) * _7894) + _7912), _7928, (((_7920 + (_7910 * _7832)) * _7894) + _7914)), 0.0f)).x) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_7894 * _7831) + _7891), _7899, ((_7894 * _7832) + _7893)), 0.0f)).x))) * _7963) * _7935;
                    _7982 = ((1.0f - ((1.0f - saturate((_7886 - _7971) / (1.0f - _7971))) * (1.0f - saturate((_7879 - _7964) / (1.0f - _7964))))) * _7785);
                  } else {
                    _7982 = 0.0f;
                  }
                } else {
                  _7982 = 0.0f;
                }
                _7983 = _cloudFadeRange;
                _7984 = (_7983 > 1e-05f);
                if (_7984) {
                  _7986 = _cloudNear;
                  _7994 = saturate(((_7778 * (1.0f - _7986)) / max(1e-05f, _7983)) + _7986);  // [sem: expr_sat]
                } else {
                  _7994 = 1.0f;  // [sem: expr_sat]
                }
                _7996 = _cloudDensityVolumeInfo.x;
                _7998 = ((uint)((int)((uint)((uint)(_7996)) + (uint)(-1))) > (uint)15);
                if (!_7998) {
                  _8001 = ((_7753 & 32) != 0);
                  _8003 = 0.0f;
                  _8004 = 0;
                  while(true) {
                    if ((uint)_8004 < (uint)_7996) {
                      if (!((uint)(_8004 & 16) > (uint)15)) {
                        _8012 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8004]._relativeWorldToLocal)[0].x;
                        _8013 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8004]._relativeWorldToLocal)[1].x;
                        _8014 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8004]._relativeWorldToLocal)[2].x;
                        _8016 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8004]._relativeWorldToLocal)[0].y;
                        _8017 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8004]._relativeWorldToLocal)[1].y;
                        _8018 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8004]._relativeWorldToLocal)[2].y;
                        _8020 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8004]._relativeWorldToLocal)[0].z;
                        _8021 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8004]._relativeWorldToLocal)[1].z;
                        _8022 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8004]._relativeWorldToLocal)[2].z;
                        _8024 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8004]._relativeWorldToLocal)[0].w;
                        _8025 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8004]._relativeWorldToLocal)[1].w;
                        _8026 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8004]._relativeWorldToLocal)[2].w;
                        _8030 = mad(_8020, _5649, mad(_8016, _7772, (_8012 * _7771))) + _8024;
                        _8034 = mad(_8021, _5649, mad(_8017, _7772, (_8013 * _7771))) + _8025;
                        _8038 = mad(_8022, _5649, mad(_8018, _7772, (_8014 * _7771))) + _8026;
                        _8040 = abs(_8034);
                        _8046 = max((abs(_8030) + -0.5f), max((_8040 + -0.5f), (abs(_8038) + -0.5f)));
                        if (!(_8046 >= 0.0f)) {
                          _8050 = __3__37__0__0__g_cloudDensityVolumes[_8004]._shapeParameter.y;
                          _8053 = max((saturate(_8050) * 0.5f), 0.0001f);
                          _8056 = saturate((_8053 + _8046) / _8053);  // [sem: expr_sat]
                          _8061 = 1.0f - ((_8056 * _8056) * (3.0f - (_8056 * 2.0f)));
                          if (!(_8061 <= 0.0f)) {
                            bool __defer_8063_8089 = false;
                            if (!(_8001) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_8030 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_8034 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_8038 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_8004)) << 3))), 0))).x) > 0.5f)) {
                              __defer_8063_8089 = true;
                            } else {
                              _8433 = _8003;
                            }
                            if (__defer_8063_8089) {
                              _8090 = __3__37__0__0__g_cloudDensityVolumes[_8004]._shapeParameter.x;
                              _8091 = __3__37__0__0__g_cloudDensityVolumes[_8004]._shapeParameter.z;
                              _8092 = __3__37__0__0__g_cloudDensityVolumes[_8004]._shapeParameter.w;
                              _8094 = __3__37__0__0__g_cloudDensityVolumes[_8004]._macroNoiseParameter.x;
                              _8095 = __3__37__0__0__g_cloudDensityVolumes[_8004]._macroNoiseParameter.y;
                              _8096 = __3__37__0__0__g_cloudDensityVolumes[_8004]._macroNoiseParameter.z;
                              _8097 = __3__37__0__0__g_cloudDensityVolumes[_8004]._macroNoiseParameter.w;
                              _8099 = __3__37__0__0__g_cloudDensityVolumes[_8004]._detailNoiseParameter.x;
                              _8100 = __3__37__0__0__g_cloudDensityVolumes[_8004]._detailNoiseParameter.y;
                              _8101 = __3__37__0__0__g_cloudDensityVolumes[_8004]._detailNoiseParameter.z;
                              _8102 = __3__37__0__0__g_cloudDensityVolumes[_8004]._detailNoiseParameter.w;
                              _8104 = __3__37__0__0__g_cloudDensityVolumes[_8004]._modeParameter.x;
                              _8105 = __3__37__0__0__g_cloudDensityVolumes[_8004]._modeParameter.y;
                              _8107 = __3__37__0__0__g_cloudDensityVolumes[_8004]._vortexParameter.x;
                              _8108 = __3__37__0__0__g_cloudDensityVolumes[_8004]._vortexParameter.y;
                              _8109 = __3__37__0__0__g_cloudDensityVolumes[_8004]._vortexParameter.z;
                              _8110 = __3__37__0__0__g_cloudDensityVolumes[_8004]._vortexParameter.w;
                              _8112 = __3__37__0__0__g_cloudDensityVolumes[_8004]._spiralParameter.x;
                              _8113 = __3__37__0__0__g_cloudDensityVolumes[_8004]._spiralParameter.y;
                              _8114 = __3__37__0__0__g_cloudDensityVolumes[_8004]._spiralParameter.z;
                              _8115 = __3__37__0__0__g_cloudDensityVolumes[_8004]._spiralParameter.w;
                              _8117 = __3__37__0__0__g_cloudDensityVolumes[_8004]._animationParameter.x;
                              _8118 = __3__37__0__0__g_cloudDensityVolumes[_8004]._animationParameter.y;
                              _8119 = __3__37__0__0__g_cloudDensityVolumes[_8004]._animationParameter.z;
                              _8120 = __3__37__0__0__g_cloudDensityVolumes[_8004]._animationParameter.w;
                              _8122 = __3__37__0__0__g_cloudDensityVolumes[_8004]._flowParameter.x;
                              _8123 = __3__37__0__0__g_cloudDensityVolumes[_8004]._flowParameter.y;
                              _8124 = __3__37__0__0__g_cloudDensityVolumes[_8004]._flowParameter.z;
                              _8126 = __3__37__0__0__g_cloudDensityVolumes[_8004]._tornadoParameter.x;
                              _8127 = __3__37__0__0__g_cloudDensityVolumes[_8004]._tornadoParameter.y;
                              _8128 = __3__37__0__0__g_cloudDensityVolumes[_8004]._tornadoParameter.z;
                              _8129 = __3__37__0__0__g_cloudDensityVolumes[_8004]._tornadoParameter.w;
                              bool __defer_8089_8166 = false;
                              if (_8001) {
                                __defer_8089_8166 = true;
                              } else {
                                _8135 = (max(_8095, 0.0f) * 0.5f) + (max(_8092, 0.0001f) - _8091);
                                if (_8104 == 1) {
                                  _8157 = (((_8135 + 1.001f) + max(_8117, 0.0f)) + (max(_8110, 0.0f) * 0.5f));
                                  _8158 = (1.0f / max(max(_8113, _8114), 0.0001f));
                                } else {
                                  if (_8104 == 2) {
                                    _8157 = ((_8135 + 0.001f) + max(max(_8126, _8127), 0.0001f));
                                    _8158 = 0.0f;
                                  } else {
                                    _8157 = (_8135 + 1.001f);
                                    _8158 = 1.0f;
                                  }
                                }
                                _8159 = _8157 * 0.5f;
                                _8160 = _8158 * _8034;
                                if (_8159 > 0.0f) {
                                  if (dot(float3(_8030, _8160, _8038), float3(_8030, _8160, _8038)) < (_8159 * _8159)) {
                                    __defer_8089_8166 = true;
                                  } else {
                                    _8433 = _8003;
                                  }
                                } else {
                                  _8433 = _8003;
                                }
                              }
                              if (__defer_8089_8166) {
                                _8168 = _time.x;
                                _8173 = sqrt((_8038 * _8038) + (_8030 * _8030)) * 2.0f;
                                _8177 = saturate(1.0f - (_8173 / max(_8108, 0.0001f)));  // [sem: expr_sat]
                                _8178 = _8168 * _8120;
                                _8179 = (_8104 == 1);
                                _8180 = (_8104 == 2);
                                bool __defer_8166_8290 = false;
                                bool __defer_8166_8279 = false;
                                if (_8179) {
                                  _8257 = exp2(log2(_8177) * max(_8115, 0.0001f));
                                  _8259 = max(_8114, 0.0001f);
                                  _8263 = _8034 / (((max(_8113, 0.0001f) - _8259) * _8257) + _8259);
                                  _8270 = (((_8177 * _8177) * _8107) * ((_8173 * _8109) + _8034)) - (_8177 * _8178);
                                  _8271 = sin(_8270);
                                  _8272 = cos(_8270);
                                  _8275 = (_8272 * _8030) - (_8271 * _8038);
                                  _8278 = (_8272 * _8038) + (_8271 * _8030);
                                  if (_8180) {
                                    _8280 = 0.0f;
                                    _8281 = 1.0f;
                                    _8282 = _8257;
                                    _8283 = _8177;
                                    _8284 = _8275;
                                    _8285 = _8263;
                                    _8286 = _8278;
                                    __defer_8166_8279 = true;
                                  } else {
                                    _8291 = _8257;
                                    _8292 = _8275;
                                    _8293 = _8263;
                                    _8294 = _8278;
                                    __defer_8166_8290 = true;
                                  }
                                } else {
                                  if (_8180) {
                                    _8184 = saturate(_8034 + 0.5f);  // [sem: expr_sat]
                                    _8190 = max(_8126, 0.0001f);
                                    _8193 = ((max(_8127, 0.0001f) - _8190) * exp2(log2(_8184) * max(_8128, 0.0001f))) + _8190;
                                    _8195 = atan(_8038 / _8030);
                                    _8198 = (_8030 < 0.0f);
                                    _8199 = (_8030 == 0.0f);
                                    _8200 = (_8038 >= 0.0f);
                                    _8201 = (_8038 < 0.0f);
                                    _8211 = max(((float)((uint)((uint)(_8105)))), 1.0f);
                                    _8212 = _8184 * _8109;
                                    _8223 = _8193 * _8102;
                                    _8225 = max((_8193 - _8223), 0.0f);
                                    _8226 = _8173 - _8225;
                                    _8227 = _8225 * (acos(min(max(cos(((((_8212 * -6.2831855f) - _8178) + select(and(_8199, _8200), 1.5707964f, select(and(_8199, _8201), -1.5707964f, select(and(_8198, _8201), (_8195 + -3.1415927f), select(and(_8198, _8200), (_8195 + 3.1415927f), _8195))))) * _8211) + _8112), -1.0f), 1.0f)) / _8211);
                                    _8232 = _8173 - _8193;
                                    _8241 = saturate(1.0f - (_8173 / _8193));  // [sem: expr_sat]
                                    _8244 = ((_8241 + _8212) * _8107) - _8178;
                                    _8245 = sin(_8244);
                                    _8246 = cos(_8244);
                                    _8280 = ((saturate(_8110) * (((-0.0f - _8232) - _8223) + sqrt((_8226 * _8226) + (_8227 * _8227)))) + _8232);
                                    _8281 = _8193;
                                    _8282 = 0.0f;
                                    _8283 = _8241;
                                    _8284 = ((_8246 * _8030) - (_8245 * _8038));
                                    _8285 = _8034;
                                    _8286 = ((_8246 * _8038) + (_8245 * _8030));
                                    __defer_8166_8279 = true;
                                  } else {
                                    _8291 = 0.0f;
                                    _8292 = _8030;
                                    _8293 = _8034;
                                    _8294 = _8038;
                                    __defer_8166_8290 = true;
                                  }
                                }
                                if (__defer_8166_8279) {
                                  _8306 = _8281;
                                  _8307 = _8282;
                                  _8308 = _8283;
                                  _8309 = _8284;
                                  _8310 = _8285;
                                  _8311 = _8286;
                                  _8312 = max(_8280, ((_8040 * 2.0f) + -1.0f));
                                }
                                if (__defer_8166_8290) {
                                  _8295 = _8292 * 2.0f;
                                  _8296 = _8293 * 2.0f;
                                  _8297 = _8294 * 2.0f;
                                  _8306 = 1.0f;
                                  _8307 = _8291;
                                  _8308 = _8177;
                                  _8309 = _8292;
                                  _8310 = _8293;
                                  _8311 = _8294;
                                  _8312 = (sqrt(((_8296 * _8296) + (_8295 * _8295)) + (_8297 * _8297)) + -1.0f);
                                }
                                if (_8095 > 0.0f) {
                                  _8315 = _8168 * _8118;
                                  _8319 = max(_8094, 0.0001f);
                                  _8337 = (_8312 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8315 * _8122) + _8096) + (_8319 * _8309)), (((_8315 * _8123) + _8097) + (_8319 * _8310)), (((_8315 * _8124) + _8101) + (_8319 * _8311))), 0.0f)).x) + -0.5f) * _8095));
                                } else {
                                  _8337 = _8312;
                                }
                                if (and(_8179, (_8110 > 0.0f))) {
                                  _8342 = atan(_8038 / _8030);
                                  _8345 = (_8030 < 0.0f);
                                  _8346 = (_8030 == 0.0f);
                                  _8347 = (_8038 >= 0.0f);
                                  _8348 = (_8038 < 0.0f);
                                  _8370 = (_8337 - (((_8110 * 0.5f) * _8308) * cos(((((_8173 * _8109) - _8178) + select(and(_8346, _8347), 1.5707964f, select(and(_8346, _8348), -1.5707964f, select(and(_8345, _8348), (_8342 + -3.1415927f), select(and(_8345, _8347), (_8342 + 3.1415927f), _8342))))) * max(((float)((uint)((uint)(_8105)))), 1.0f)) + _8112)));
                                } else {
                                  _8370 = _8337;
                                }
                                if (and(_8180, (_8129 > 0.0f))) {
                                  _8378 = max(_8370, ((_8306 * _8129) - _8173));
                                } else {
                                  _8378 = _8370;
                                }
                                _8380 = max(_8092, 0.0001f);
                                _8386 = saturate((((_8091 - (_8307 * _8117)) + _8378) + _8380) / (_8380 * 2.0f));  // [sem: expr_sat]
                                _8391 = 1.0f - ((_8386 * _8386) * (3.0f - (_8386 * 2.0f)));
                                if (!or((_8391 >= 1.0f), or(or((_7770 == 1), (_8100 <= 0.0f)), (_8391 <= 0.0f)))) {
                                  _8400 = _8168 * _8119;
                                  _8404 = max(_8099, 0.0001f);
                                  // [sem: expr_sat]
                                  _8428 = saturate(_8391 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8400 * _8122) + _8096) + (_8404 * _8309)), (((_8400 * _8123) + _8097) + (_8404 * _8310)), (((_8400 * _8124) + _8101) + (_8404 * _8311))), 0.0f)).x) * _8100) * saturate(1.0f - abs((_8391 * 2.0f) + -1.0f))));
                                } else {
                                  _8428 = _8391;  // [sem: expr_sat]
                                }
                                _8433 = (((_8061 * _8090) * _8428) + _8003);
                              }
                            }
                          } else {
                            _8433 = _8003;
                          }
                        } else {
                          _8433 = _8003;
                        }
                      } else {
                        _8433 = _8003;
                      }
                      _8434 = (int)(_8004) + (int)(1);
                      if ((uint)_8434 < (uint)16) {
                        _8003 = _8433;
                        _8004 = _8434;
                        continue;
                      } else {
                        _8437 = _8433;
                      }
                    } else {
                      _8437 = _8003;
                    }
                    break;
                    break;
                  }
                  _8440 = saturate(_8437);  // [sem: _8437_sat]
                } else {
                  _8440 = 0.0f;  // [sem: _8437_sat]
                }
                _8443 = _5649 + -50.0f;
                _8444 = _5647 - _7019;
                _8445 = _8443 - _7020;
                _8449 = sqrt((_8444 * _8444) + (_8445 * _8445));
                _8454 = _7028 - (max(((_8449 * _8449) + -400000.0f), 0.0f) * 1e-06f);
                _8461 = ((sqrt(((_8443 * _8443) + _5733) + _7796) - _7015) - _8454) / _7036;
                if (!or((_8461 < 0.0f), (_8461 > 1.0f))) {
                  _8467 = _cloudBaseDensity;
                  _8473 = _cloudSeed;
                  _8475 = _time.x;
                  _8476 = _cloudFlow;
                  _8477 = _cloudScrollMultiplier;
                  _8481 = (((_8477 * 0.001f) * _8476) * _8475) + _8473;
                  _8482 = _7772 - _8454;
                  _8483 = _7791 * _5647;
                  _8485 = _7791 * _8443;
                  _8486 = (_8482 * _7791) - _8481;
                  _8487 = _cloudScroll.x;
                  _8488 = _cloudScroll.y;
                  _8489 = _7790 * -0.0019999999f;
                  _8490 = _8489 * _8487;
                  _8491 = _8489 * _8488;
                  _8498 = _7791 * _8487;
                  _8499 = _7791 * _8488;
                  _8502 = (_8498 * -0.9863413f) - (_8499 * 0.3600427f);
                  _8505 = (_8498 * 0.3600427f) - (_8499 * 0.9863413f);
                  _8519 = 1.0f - sqrt(saturate((1.0f - _8461) * 1.4285715f));
                  _8521 = saturate(_8461 * 10.0f);  // [sem: expr_sat]
                  _8525 = max((_8519 * 0.5f), ((_8519 * _8519) * _8519));
                  _8526 = _7793 + 1.0f;
                  _8528 = (_7766.x + -1.55f) + (saturate((_8467 * 0.5f) + 0.175f) * 3.0f);
                  _8538 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8483 * 0.7f) + 0.37f) + _8502), (_8486 + 0.29f), (((_8485 * 0.7f) + 0.71f) + _8505)), 0.0f)).x) + -0.5f) + (_8528 / _8526)) * ((_7792 * 12.857142f) + 1.2857143f)) - _8525) * _8521;
                  _8545 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_8490 + _8483), _8486, (_8491 + _8485)), 0.0f)).x) + -0.5f) * _8526) + _8528) - _8525) * _8521;
                  if (!and((_8538 <= 0.0f), (_8545 <= 0.0f))) {
                    _8550 = _7788 * _5647;
                    _8552 = _7788 * _8443;
                    _8553 = _7788 / _7791;
                    _8558 = (_8482 * _7788) - (_8553 * _8481);
                    _8567 = saturate(max((_8449 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                    _8569 = 1.884f - (_8567 * 1.413f);
                    _8570 = _8569 * _7788;
                    _8571 = _8570 * _5647;
                    _8573 = _8570 * _8443;
                    _8577 = -1.2355001f - (_8567 * 0.7065f);
                    _8578 = _8498 * _8577;
                    _8579 = _8499 * _8577;
                    _8587 = (_8570 * _8482) - ((_8481 * 4.355f) * _8553);
                    _8594 = (saturate(_8461 * 4.0f) * 0.8f) + 0.2f;
                    _8595 = _8502 * 1.4285715f;
                    _8596 = _8505 * 1.4285715f;
                    [branch]
                    if (_8538 > 0.0f) {
                      _8619 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_8553 * _8595) + _8550), _8558, ((_8553 * _8596) + _8552)), 0.0f)).x)) * _8594) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8578 + (_8569 * _8595)) * _8553) + _8571), _8587, (((_8579 + (_8569 * _8596)) * _8553) + _8573)), 0.0f)).x));
                    } else {
                      _8619 = 0.0f;
                    }
                    _8622 = ((_8567 * 0.4f) + 0.1f) * _7789;
                    _8623 = _8619 * _8622;
                    _8630 = ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8578 + (_8569 * _8490)) * _8553) + _8571), _8587, (((_8579 + (_8569 * _8491)) * _8553) + _8573)), 0.0f)).x) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_8553 * _8490) + _8550), _8558, ((_8553 * _8491) + _8552)), 0.0f)).x))) * _8622) * _8594;
                    _8641 = ((1.0f - ((1.0f - saturate((_8545 - _8630) / (1.0f - _8630))) * (1.0f - saturate((_8538 - _8623) / (1.0f - _8623))))) * _7785);
                  } else {
                    _8641 = 0.0f;
                  }
                } else {
                  _8641 = 0.0f;
                }
                if (_7984) {
                  _8643 = _cloudNear;
                  _8651 = saturate(((_8449 * (1.0f - _8643)) / max(1e-05f, _7983)) + _8643);  // [sem: expr_sat]
                } else {
                  _8651 = 1.0f;  // [sem: expr_sat]
                }
                if (!_7998) {
                  _8655 = ((_7753 & 32) != 0);
                  _8657 = 0;
                  _8658 = 0.0f;
                  while(true) {
                    if ((uint)_8657 < (uint)_7996) {
                      if (!((uint)(_8657 & 16) > (uint)15)) {
                        _8666 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8657]._relativeWorldToLocal)[0].x;
                        _8667 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8657]._relativeWorldToLocal)[1].x;
                        _8668 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8657]._relativeWorldToLocal)[2].x;
                        _8670 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8657]._relativeWorldToLocal)[0].y;
                        _8671 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8657]._relativeWorldToLocal)[1].y;
                        _8672 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8657]._relativeWorldToLocal)[2].y;
                        _8674 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8657]._relativeWorldToLocal)[0].z;
                        _8675 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8657]._relativeWorldToLocal)[1].z;
                        _8676 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8657]._relativeWorldToLocal)[2].z;
                        _8678 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8657]._relativeWorldToLocal)[0].w;
                        _8679 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8657]._relativeWorldToLocal)[1].w;
                        _8680 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8657]._relativeWorldToLocal)[2].w;
                        _8684 = mad(_8674, _8443, mad(_8670, _7772, (_8666 * _5647))) + _8678;
                        _8688 = mad(_8675, _8443, mad(_8671, _7772, (_8667 * _5647))) + _8679;
                        _8692 = mad(_8676, _8443, mad(_8672, _7772, (_8668 * _5647))) + _8680;
                        _8694 = abs(_8688);
                        _8700 = max((abs(_8684) + -0.5f), max((_8694 + -0.5f), (abs(_8692) + -0.5f)));
                        if (!(_8700 >= 0.0f)) {
                          _8704 = __3__37__0__0__g_cloudDensityVolumes[_8657]._shapeParameter.y;
                          _8707 = max((saturate(_8704) * 0.5f), 0.0001f);
                          _8710 = saturate((_8707 + _8700) / _8707);  // [sem: expr_sat]
                          _8715 = 1.0f - ((_8710 * _8710) * (3.0f - (_8710 * 2.0f)));
                          if (!(_8715 <= 0.0f)) {
                            bool __defer_8717_8743 = false;
                            if (!(_8655) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_8684 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_8688 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_8692 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_8657)) << 3))), 0))).x) > 0.5f)) {
                              __defer_8717_8743 = true;
                            } else {
                              _9087 = _8658;
                            }
                            if (__defer_8717_8743) {
                              _8744 = __3__37__0__0__g_cloudDensityVolumes[_8657]._shapeParameter.x;
                              _8745 = __3__37__0__0__g_cloudDensityVolumes[_8657]._shapeParameter.z;
                              _8746 = __3__37__0__0__g_cloudDensityVolumes[_8657]._shapeParameter.w;
                              _8748 = __3__37__0__0__g_cloudDensityVolumes[_8657]._macroNoiseParameter.x;
                              _8749 = __3__37__0__0__g_cloudDensityVolumes[_8657]._macroNoiseParameter.y;
                              _8750 = __3__37__0__0__g_cloudDensityVolumes[_8657]._macroNoiseParameter.z;
                              _8751 = __3__37__0__0__g_cloudDensityVolumes[_8657]._macroNoiseParameter.w;
                              _8753 = __3__37__0__0__g_cloudDensityVolumes[_8657]._detailNoiseParameter.x;
                              _8754 = __3__37__0__0__g_cloudDensityVolumes[_8657]._detailNoiseParameter.y;
                              _8755 = __3__37__0__0__g_cloudDensityVolumes[_8657]._detailNoiseParameter.z;
                              _8756 = __3__37__0__0__g_cloudDensityVolumes[_8657]._detailNoiseParameter.w;
                              _8758 = __3__37__0__0__g_cloudDensityVolumes[_8657]._modeParameter.x;
                              _8759 = __3__37__0__0__g_cloudDensityVolumes[_8657]._modeParameter.y;
                              _8761 = __3__37__0__0__g_cloudDensityVolumes[_8657]._vortexParameter.x;
                              _8762 = __3__37__0__0__g_cloudDensityVolumes[_8657]._vortexParameter.y;
                              _8763 = __3__37__0__0__g_cloudDensityVolumes[_8657]._vortexParameter.z;
                              _8764 = __3__37__0__0__g_cloudDensityVolumes[_8657]._vortexParameter.w;
                              _8766 = __3__37__0__0__g_cloudDensityVolumes[_8657]._spiralParameter.x;
                              _8767 = __3__37__0__0__g_cloudDensityVolumes[_8657]._spiralParameter.y;
                              _8768 = __3__37__0__0__g_cloudDensityVolumes[_8657]._spiralParameter.z;
                              _8769 = __3__37__0__0__g_cloudDensityVolumes[_8657]._spiralParameter.w;
                              _8771 = __3__37__0__0__g_cloudDensityVolumes[_8657]._animationParameter.x;
                              _8772 = __3__37__0__0__g_cloudDensityVolumes[_8657]._animationParameter.y;
                              _8773 = __3__37__0__0__g_cloudDensityVolumes[_8657]._animationParameter.z;
                              _8774 = __3__37__0__0__g_cloudDensityVolumes[_8657]._animationParameter.w;
                              _8776 = __3__37__0__0__g_cloudDensityVolumes[_8657]._flowParameter.x;
                              _8777 = __3__37__0__0__g_cloudDensityVolumes[_8657]._flowParameter.y;
                              _8778 = __3__37__0__0__g_cloudDensityVolumes[_8657]._flowParameter.z;
                              _8780 = __3__37__0__0__g_cloudDensityVolumes[_8657]._tornadoParameter.x;
                              _8781 = __3__37__0__0__g_cloudDensityVolumes[_8657]._tornadoParameter.y;
                              _8782 = __3__37__0__0__g_cloudDensityVolumes[_8657]._tornadoParameter.z;
                              _8783 = __3__37__0__0__g_cloudDensityVolumes[_8657]._tornadoParameter.w;
                              bool __defer_8743_8820 = false;
                              if (_8655) {
                                __defer_8743_8820 = true;
                              } else {
                                _8789 = (max(_8749, 0.0f) * 0.5f) + (max(_8746, 0.0001f) - _8745);
                                if (_8758 == 1) {
                                  _8811 = (((_8789 + 1.001f) + max(_8771, 0.0f)) + (max(_8764, 0.0f) * 0.5f));
                                  _8812 = (1.0f / max(max(_8767, _8768), 0.0001f));
                                } else {
                                  if (_8758 == 2) {
                                    _8811 = ((_8789 + 0.001f) + max(max(_8780, _8781), 0.0001f));
                                    _8812 = 0.0f;
                                  } else {
                                    _8811 = (_8789 + 1.001f);
                                    _8812 = 1.0f;
                                  }
                                }
                                _8813 = _8811 * 0.5f;
                                _8814 = _8812 * _8688;
                                if (_8813 > 0.0f) {
                                  if (dot(float3(_8684, _8814, _8692), float3(_8684, _8814, _8692)) < (_8813 * _8813)) {
                                    __defer_8743_8820 = true;
                                  } else {
                                    _9087 = _8658;
                                  }
                                } else {
                                  _9087 = _8658;
                                }
                              }
                              if (__defer_8743_8820) {
                                _8822 = _time.x;
                                _8827 = sqrt((_8692 * _8692) + (_8684 * _8684)) * 2.0f;
                                _8831 = saturate(1.0f - (_8827 / max(_8762, 0.0001f)));  // [sem: expr_sat]
                                _8832 = _8822 * _8774;
                                _8833 = (_8758 == 1);
                                _8834 = (_8758 == 2);
                                bool __defer_8820_8944 = false;
                                bool __defer_8820_8933 = false;
                                if (_8833) {
                                  _8911 = exp2(log2(_8831) * max(_8769, 0.0001f));
                                  _8913 = max(_8768, 0.0001f);
                                  _8917 = _8688 / (((max(_8767, 0.0001f) - _8913) * _8911) + _8913);
                                  _8924 = (((_8831 * _8831) * _8761) * ((_8827 * _8763) + _8688)) - (_8831 * _8832);
                                  _8925 = sin(_8924);
                                  _8926 = cos(_8924);
                                  _8929 = (_8926 * _8684) - (_8925 * _8692);
                                  _8932 = (_8926 * _8692) + (_8925 * _8684);
                                  if (_8834) {
                                    _8934 = _8929;
                                    _8935 = _8917;
                                    _8936 = _8932;
                                    _8937 = _8831;
                                    _8938 = _8911;
                                    _8939 = 1.0f;
                                    _8940 = 0.0f;
                                    __defer_8820_8933 = true;
                                  } else {
                                    _8945 = _8929;
                                    _8946 = _8917;
                                    _8947 = _8932;
                                    _8948 = _8911;
                                    __defer_8820_8944 = true;
                                  }
                                } else {
                                  if (_8834) {
                                    _8838 = saturate(_8688 + 0.5f);  // [sem: expr_sat]
                                    _8844 = max(_8780, 0.0001f);
                                    _8847 = ((max(_8781, 0.0001f) - _8844) * exp2(log2(_8838) * max(_8782, 0.0001f))) + _8844;
                                    _8849 = atan(_8692 / _8684);
                                    _8852 = (_8684 < 0.0f);
                                    _8853 = (_8684 == 0.0f);
                                    _8854 = (_8692 >= 0.0f);
                                    _8855 = (_8692 < 0.0f);
                                    _8865 = max(((float)((uint)((uint)(_8759)))), 1.0f);
                                    _8866 = _8838 * _8763;
                                    _8877 = _8847 * _8756;
                                    _8879 = max((_8847 - _8877), 0.0f);
                                    _8880 = _8827 - _8879;
                                    _8881 = _8879 * (acos(min(max(cos(((((_8866 * -6.2831855f) - _8832) + select(and(_8853, _8854), 1.5707964f, select(and(_8853, _8855), -1.5707964f, select(and(_8852, _8855), (_8849 + -3.1415927f), select(and(_8852, _8854), (_8849 + 3.1415927f), _8849))))) * _8865) + _8766), -1.0f), 1.0f)) / _8865);
                                    _8886 = _8827 - _8847;
                                    _8895 = saturate(1.0f - (_8827 / _8847));  // [sem: expr_sat]
                                    _8898 = ((_8895 + _8866) * _8761) - _8832;
                                    _8899 = sin(_8898);
                                    _8900 = cos(_8898);
                                    _8934 = ((_8900 * _8684) - (_8899 * _8692));
                                    _8935 = _8688;
                                    _8936 = ((_8900 * _8692) + (_8899 * _8684));
                                    _8937 = _8895;
                                    _8938 = 0.0f;
                                    _8939 = _8847;
                                    _8940 = ((saturate(_8764) * (((-0.0f - _8886) - _8877) + sqrt((_8880 * _8880) + (_8881 * _8881)))) + _8886);
                                    __defer_8820_8933 = true;
                                  } else {
                                    _8945 = _8684;
                                    _8946 = _8688;
                                    _8947 = _8692;
                                    _8948 = 0.0f;
                                    __defer_8820_8944 = true;
                                  }
                                }
                                if (__defer_8820_8933) {
                                  _8960 = _8934;
                                  _8961 = _8935;
                                  _8962 = _8936;
                                  _8963 = _8937;
                                  _8964 = _8938;
                                  _8965 = _8939;
                                  _8966 = max(_8940, ((_8694 * 2.0f) + -1.0f));
                                }
                                if (__defer_8820_8944) {
                                  _8949 = _8945 * 2.0f;
                                  _8950 = _8946 * 2.0f;
                                  _8951 = _8947 * 2.0f;
                                  _8960 = _8945;
                                  _8961 = _8946;
                                  _8962 = _8947;
                                  _8963 = _8831;
                                  _8964 = _8948;
                                  _8965 = 1.0f;
                                  _8966 = (sqrt(((_8950 * _8950) + (_8949 * _8949)) + (_8951 * _8951)) + -1.0f);
                                }
                                if (_8749 > 0.0f) {
                                  _8969 = _8822 * _8772;
                                  _8973 = max(_8748, 0.0001f);
                                  _8991 = (_8966 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8969 * _8776) + _8750) + (_8973 * _8960)), (((_8969 * _8777) + _8751) + (_8973 * _8961)), (((_8969 * _8778) + _8755) + (_8973 * _8962))), 0.0f)).x) + -0.5f) * _8749));
                                } else {
                                  _8991 = _8966;
                                }
                                if (and(_8833, (_8764 > 0.0f))) {
                                  _8996 = atan(_8692 / _8684);
                                  _8999 = (_8684 < 0.0f);
                                  _9000 = (_8684 == 0.0f);
                                  _9001 = (_8692 >= 0.0f);
                                  _9002 = (_8692 < 0.0f);
                                  _9024 = (_8991 - (((_8764 * 0.5f) * _8963) * cos(((((_8827 * _8763) - _8832) + select(and(_9000, _9001), 1.5707964f, select(and(_9000, _9002), -1.5707964f, select(and(_8999, _9002), (_8996 + -3.1415927f), select(and(_8999, _9001), (_8996 + 3.1415927f), _8996))))) * max(((float)((uint)((uint)(_8759)))), 1.0f)) + _8766)));
                                } else {
                                  _9024 = _8991;
                                }
                                if (and(_8834, (_8783 > 0.0f))) {
                                  _9032 = max(_9024, ((_8965 * _8783) - _8827));
                                } else {
                                  _9032 = _9024;
                                }
                                _9034 = max(_8746, 0.0001f);
                                _9040 = saturate((((_8745 - (_8964 * _8771)) + _9032) + _9034) / (_9034 * 2.0f));  // [sem: expr_sat]
                                _9045 = 1.0f - ((_9040 * _9040) * (3.0f - (_9040 * 2.0f)));
                                if (!or((_9045 >= 1.0f), or(or((_7770 == 1), (_8754 <= 0.0f)), (_9045 <= 0.0f)))) {
                                  _9054 = _8822 * _8773;
                                  _9058 = max(_8753, 0.0001f);
                                  // [sem: expr_sat]
                                  _9082 = saturate(_9045 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_9054 * _8776) + _8750) + (_9058 * _8960)), (((_9054 * _8777) + _8751) + (_9058 * _8961)), (((_9054 * _8778) + _8755) + (_9058 * _8962))), 0.0f)).x) * _8754) * saturate(1.0f - abs((_9045 * 2.0f) + -1.0f))));
                                } else {
                                  _9082 = _9045;  // [sem: expr_sat]
                                }
                                _9087 = (((_8715 * _8744) * _9082) + _8658);
                              }
                            }
                          } else {
                            _9087 = _8658;
                          }
                        } else {
                          _9087 = _8658;
                        }
                      } else {
                        _9087 = _8658;
                      }
                      _9088 = (int)(_8657) + (int)(1);
                      if ((uint)_9088 < (uint)16) {
                        _8657 = _9088;
                        _8658 = _9087;
                        continue;
                      } else {
                        _9091 = _9087;
                      }
                    } else {
                      _9091 = _8658;
                    }
                    break;
                    break;
                  }
                  _9094 = saturate(_9091);  // [sem: _9091_sat]
                } else {
                  _9094 = 0.0f;  // [sem: _9091_sat]
                }
                _9101 = max(_6637, (_7749 * _7747));
                _9102 = ((_7749 * 20.0f) * (saturate(_9094 + (_8651 * _8641)) + saturate(_8440 + (_7994 * _7982))));
              } else {
                _6658 = 0.0f;
                _6659 = 0.0f;
                _6660 = 0;
                while(true) {
                  if ((uint)_6660 < (uint)_6052) {
                    if (!((((int)((uint)(1) << _6660)) & _473) == 0)) {
                      _6669 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6660]._relativeWorldToLocal)[0].x;
                      _6670 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6660]._relativeWorldToLocal)[1].x;
                      _6671 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6660]._relativeWorldToLocal)[2].x;
                      _6673 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6660]._relativeWorldToLocal)[0].y;
                      _6674 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6660]._relativeWorldToLocal)[1].y;
                      _6675 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6660]._relativeWorldToLocal)[2].y;
                      _6677 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6660]._relativeWorldToLocal)[0].z;
                      _6678 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6660]._relativeWorldToLocal)[1].z;
                      _6679 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6660]._relativeWorldToLocal)[2].z;
                      _6681 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6660]._relativeWorldToLocal)[0].w;
                      _6682 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6660]._relativeWorldToLocal)[1].w;
                      _6683 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6660]._relativeWorldToLocal)[2].w;
                      _6687 = mad(_6677, _5649, mad(_6673, _5648, (_6669 * _5647))) + _6681;
                      _6691 = mad(_6678, _5649, mad(_6674, _5648, (_6670 * _5647))) + _6682;
                      _6695 = mad(_6679, _5649, mad(_6675, _5648, (_6671 * _5647))) + _6683;
                      if (!or(or((abs(_6687) >= 0.5f), (abs(_6691) >= 0.5f)), (abs(_6695) >= 0.5f))) {
                        // [sem: _3__36__0__0__g_texCloudDensityVolumeShadow_sampleLod]
                        _6719 = __3__36__0__0__g_texCloudDensityVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(min(max((_6687 + 0.5f), 0.03125f), 0.96875f), min(max((_6691 + 0.5f), 0.03125f), 0.96875f), ((min(max((_6695 + 0.5f), 0.03125f), 0.96875f) + ((float)((uint)((uint)(_6660))))) * 0.0625f)), 0.0f);
                        _6725 = max(_6658, _6719.x);
                        _6726 = max(_6659, _6719.y);
                      } else {
                        _6725 = _6658;
                        _6726 = _6659;
                      }
                    } else {
                      _6725 = _6658;
                      _6726 = _6659;
                    }
                    _6727 = (int)(_6660) + (int)(1);
                    if ((uint)_6727 < (uint)16) {
                      _6658 = _6725;
                      _6659 = _6726;
                      _6660 = _6727;
                      continue;
                    } else {
                      _6730 = _6725;
                      _6731 = _6726;
                    }
                  } else {
                    _6730 = _6658;
                    _6731 = _6659;
                  }
                  break;
                  break;
                }
                _6740 = max(_6618, 1e-20f);
                _9101 = max(_6637, ((log2(max((1.0f - _6730), 0.0019607844f)) * -1.3862944f) / _6740));
                _9102 = ((log2(max((1.0f - _6731), 0.0019607844f)) * -1.3862944f) / _6740);
              }
            } else {
              _9101 = _6637;
              _9102 = _6641;
            }
          }
          _9103 = dot(float3(_5739, _5740, _5741), float3(_5812, _5813, _5814));
          _9104 = _atmosphereThickness;
          _9107 = min(max(_5815, 16.0f), (_9104 + -16.0f));
          _9115 = max(_9107, 0.0f);
          _9117 = _earthRadius;
          _9124 = (-0.0f - sqrt(((_9117 * 2.0f) + _9115) * _9115)) / (_9117 + _9115);
          if (_9103 > _9124) {
            _9147 = ((exp2(log2(saturate((_9103 - _9124) / (1.0f - _9124))) * 0.2f) * 0.4921875f) + 0.50390625f);
          } else {
            _9147 = ((exp2(log2(saturate((_9124 - _9103) / (_9124 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          }
          // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
          _9152 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_9107 + -16.0f) / (_9104 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _9147), 0.0f);
          _9156 = _volumeFogScatterColor.x;
          _9157 = _volumeFogScatterColor.y;
          _9158 = _volumeFogScatterColor.z;
          if (_5731 > 1e-06f) {
            _9164 = (_5731 / max(_5731, 1e-06f));
          } else {
            _9164 = 1.0f;
          }
          _9173 = ((_5825 + _5593) * 12.5f) + _5589;
          _9174 = ((_5826 + _5594) * 12.5f) + _5590;
          _9175 = ((_5731 + _5595) * 12.5f) + _5607;
          _9176 = ((_6561 + _5596) * 12.5f) + _5592;
          _9177 = _9176 + _9175;
          _9178 = _9152.x + _9173;
          _9182 = _rayleighScatteringColor;
          _9185 = (float)((uint)((uint)(((uint)((uint)(_9182)) >> 16) & 255)));
          _9188 = (float)((uint)((uint)(((uint)((uint)(_9182)) >> 8) & 255)));
          _9190 = (float)((uint)((uint)(_9182 & 255)));
          _9194 = _mieAerosolDensity;
          _9195 = _mieAerosolAbsorption;
          _9197 = _9194 * 2e-05f;
          _9198 = _9197 * (_9195 + 1.0f);
          _9201 = _ozoneRatio;
          _9206 = _cloudScatteringCoefficient;
          _9207 = _distanceScale;
          _9208 = _9206 / _9207;
          // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
          // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
          _9210 = (_9185 * 1.9607843e-07f) + (_9201 * SKY_OZONE_1);
          _9212 = (_9208 * (_9101 + _9177)) + (_9198 * (_9152.y + _9174));
          _9214 = (_9188 * 1.9607843e-07f) + (_9201 * SKY_OZONE_2);
          _9217 = (_9190 * 1.9607843e-07f) + (_9201 * SKY_OZONE_3);
          // RenoDX: <<< [Patch: SkySpectralOzone]
          _9223 = exp2(((_9210 * _9178) + _9212) * -1.442695f);
          _9224 = exp2(((_9214 * _9178) + _9212) * -1.442695f);
          _9225 = exp2(((_9217 * _9178) + _9212) * -1.442695f);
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
          float _cloudRedFactor4 = CloudReddeningFactor((_9208 * (_9101 + _9177)), _dawnDuskFactor, false);
          _9223 *= 1.f;                // R unchanged
          _9224 *= _cloudRedFactor4;   // G attenuated
          _9225 *= _cloudRedFactor4;   // B attenuated
          // RenoDX: <<< [Patch: DawnDuskCloudReddening]
          _9238 = ((_9224 * 0.33951f) + (_9223 * 0.61312f)) + (_9225 * 0.04737f);
          _9239 = ((_9224 * 0.91636f) + (_9223 * 0.0702f)) + (_9225 * 0.01345f);
          _9240 = ((_9224 * 0.10958f) + (_9223 * 0.02062f)) + (_9225 * 0.8698f);
          _9241 = _9238 * _5826;
          _9242 = _9239 * _5826;
          _9243 = _9240 * _5826;
          _9244 = _9208 * _9207;
          _9256 = (1.0f - exp2((_9244 * -288.539f) * _6561)) * _6561;
          _9260 = _230 * 0.059683103f;
          _9264 = _miePhaseConst;
          _9265 = _9264 * _9264;
          _9279 = _mieScatterColor.x;
          _9280 = _mieScatterColor.y;
          _9281 = _mieScatterColor.z;
          _9284 = ((_9194 * 1.5915493e-06f) * (((1.0f - _9265) * 3.0f) / ((_9265 + 2.0f) * 2.0f))) * (_230 / exp2(log2((_9265 + 1.0f) - (_9264 * _232)) * 1.5f));
          _9293 = exp2(log2(1.0f - exp2((_9244 * -14.42695f) * _5731)) * 1.25f) * ((_240 * 64.0f) * _5731);
          // RenoDX: >>> [Patch: DawnDuskImprovements] [Version: 1.13.00]
          // Description: Companion copies of the sun Henyey-Greenstein phase terms computed with the
          //              dawn/dusk-boosted g (see the [Patch: DawnDuskImprovements] setup block near
          //              the top of main): the sun in-scatter path consumes the *b companions for a
          //              stronger forward-scatter lobe around the low sun, while the moon HG keeps
          //              the vanilla variables. When Dawn/Dusk Improvements is Off (or the sun is
          //              outside the dawn/dusk window) _boostedMieG equals the vanilla
          //              _miePhaseConst, so the companions are bit-identical to the vanilla terms
          //              they mirror.
          // [DAWN_DUSK] Sun HG uses boosted g - vanilla _9265/_9284 kept for reference
          float _9265b = _9265;
          float _9284b = _9284;
          [branch]
          if (DAWN_DUSK_IMPROVEMENTS == 1.f) {
            _9265b = _boostedMieG * _boostedMieG;
            _9284b = ((_mieAerosolDensity * 1.591549334989395e-06f) * (((1.0f - _9265b) * 3.0f) / ((_9265b + 2.0f) * 2.0f))) * (_230 / exp2(log2((_9265b + 1.0f) - (_boostedMieG * _232)) * 1.5f));
          }
          // RenoDX: <<< [Patch: DawnDuskImprovements]
          _9300 = _258 * 2.0f;
          _9301 = (_9256 * _9238) * _9156;
          _9303 = (_9256 * _9239) * _9157;
          _9305 = (_9256 * _9240) * _9158;
          _9313 = _9194 * 0.00049999997f;
          _9317 = _258 * 50.0f;
          _9325 = _precomputedAmbients[48].x;
          _9326 = _precomputedAmbients[48].y;
          _9327 = _precomputedAmbients[48].z;
          _9338 = (_9208 * (_9102 + _9177)) + (_9198 * _9174);
          _9347 = exp2(((_9210 * _9173) + _9338) * -1.442695f);
          _9348 = exp2(((_9214 * _9173) + _9338) * -1.442695f);
          _9349 = exp2(((_9217 * _9173) + _9338) * -1.442695f);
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
          float _cloudRedFactor5 = CloudReddeningFactor((_9208 * (_9102 + _9177)), _dawnDuskFactor, false);
          _9347 *= 1.f;                // R unchanged
          _9348 *= _cloudRedFactor5;   // G attenuated
          _9349 *= _cloudRedFactor5;   // B attenuated
          // RenoDX: <<< [Patch: DawnDuskCloudReddening]
          _9365 = (((_9348 * 0.33951f) + (_9347 * 0.61312f)) + (_9349 * 0.04737f)) * _5808;
          _9366 = (((_9348 * 0.91636f) + (_9347 * 0.0702f)) + (_9349 * 0.01345f)) * _5809;
          _9367 = (((_9348 * 0.10958f) + (_9347 * 0.02062f)) + (_9349 * 0.8698f)) * _5810;
          _9368 = _5826 * _9197;
          _9373 = _9208 * (_6561 + _5731);
          _9383 = _5825 * 4.901961e-06f;
          // RenoDX: >>> [Patch: SkySpectralRayleigh] [Version: 1.16.00]
          // Description: Selects which matrix converts this region's sun Rayleigh in-scatter
          //              radiance into the working space. The row carries two Rayleigh terms:
          //              a gather term against the view-path transmittance triple
          //              (_9347/_9348/_9349), weighted by that row's multi-gather channel
          //              (_5808/_5809/_5810), and a single-scatter term against the step
          //              transmittance triple (_9223/_9224/_9225) carrying the sun Rayleigh
          //              phase _9260. Both convert per wavelength through
          //              SKY_SPECTRAL_TO_WORKING when enabled; the density carrier _9383 rides
          //              through as the macro's phase argument, which preserves this region's
          //              scale because its betas are the raw packed ints. Beta stays native, so
          //              extinction and ozone are untouched, and the Mie, cloud and volume-fog
          //              terms of the same accumulator keep the vanilla matrix. Each Off arm is
          //              the complete native expression.
          float _rndx_sky_ray_r2_x = SKY_SCATTERING
            ? ((_5808 * SKY_RAY_INSCATTER(0, _9347, _9348, _9349, _9185, _9188, _9190, _9383)) + SKY_RAY_INSCATTER(0, _9223, _9224, _9225, _9185, _9188, _9190, (_9383 * _9260)))
            : ((_9383 * _9185) * (_9365 + (_9238 * _9260)));
          float _rndx_sky_ray_r2_y = SKY_SCATTERING
            ? ((_5809 * SKY_RAY_INSCATTER(1, _9347, _9348, _9349, _9185, _9188, _9190, _9383)) + SKY_RAY_INSCATTER(1, _9223, _9224, _9225, _9185, _9188, _9190, (_9383 * _9260)))
            : ((_9383 * _9188) * (_9366 + (_9239 * _9260)));
          float _rndx_sky_ray_r2_z = SKY_SCATTERING
            ? ((_5810 * SKY_RAY_INSCATTER(2, _9347, _9348, _9349, _9185, _9188, _9190, _9383)) + SKY_RAY_INSCATTER(2, _9223, _9224, _9225, _9185, _9188, _9190, (_9383 * _9260)))
            : ((_9383 * _9190) * (_9367 + (_9240 * _9260)));
          // RenoDX: <<< [Patch: SkySpectralRayleigh]
          // RenoDX: >>> [Patch: DawnDuskImprovements] [Version: 1.13.00]
          // Description: Routes only the positive sun-Mie term in the recovered RGB accumulation cluster through the existing boosted phase companion; every other native term remains unchanged.
          _9412 = (((_9325 * ((_9241 * _9313) + (_9301 * _9317))) + _5586) + ((_rndx_sky_ray_r2_x + (((((_9284b * _9241) * _9279) + ((((_9293 * _9164) * _9238) + (_9301 * _9300)) * _9208)) + (_9365 * ((_9279 * _9368) + (_9373 * _9164)))) * 25.0f)) * _215));
          _9413 = (((_9326 * ((_9242 * _9313) + (_9303 * _9317))) + _5587) + ((_rndx_sky_ray_r2_y + (((((_9284b * _9242) * _9280) + ((((_9293 * _9164) * _9239) + (_9303 * _9300)) * _9208)) + (_9366 * ((_9280 * _9368) + (_9373 * _9164)))) * 25.0f)) * _215));
          _9414 = (((_9327 * ((_9243 * _9313) + (_9305 * _9317))) + _5588) + ((_rndx_sky_ray_r2_z + (((((_9284b * _9243) * _9281) + ((((_9293 * _9164) * _9240) + (_9305 * _9300)) * _9208)) + (_9367 * ((_9281 * _9368) + (_9373 * _9164)))) * 25.0f)) * _215));
          // RenoDX: <<< [Patch: DawnDuskImprovements]
          _9415 = _9173;
          _9416 = _9174;
          _9417 = _9175;
          _9418 = _9176;
          _9419 = _654;
          _9420 = _655;
          _9421 = _656;
          _9422 = _642;
        } else {
          _9412 = _5586;
          _9413 = _5587;
          _9414 = _5588;
          _9415 = _5589;
          _9416 = _5590;
          _9417 = _5607;
          _9418 = _5592;
          _9419 = _654;
          _9420 = _655;
          _9421 = _656;
          _9422 = _642;
        }
        __defer_200_9411 = true;
      } else {
        _9424 = _642;
        _9425 = _654;
        _9426 = _655;
        _9427 = _656;
        _9428 = _5589;
        _9429 = _5590;
        _9430 = _5607;
        _9431 = _5592;
        _9432 = _5586;
        _9433 = _5587;
        _9434 = _5588;
        __defer_200_9423 = true;
      }
    } else {
      _9412 = 0.0f;
      _9413 = 0.0f;
      _9414 = 0.0f;
      _9415 = 0.0f;
      _9416 = 0.0f;
      _9417 = 0.0f;
      _9418 = 0.0f;
      _9419 = _155;
      _9420 = _156;
      _9421 = _157;
      _9422 = 0.0f;
      __defer_200_9411 = true;
    }
    if (__defer_200_9411) {
      if (!_148) {
        _9424 = _9422;
        _9425 = _9419;
        _9426 = _9420;
        _9427 = _9421;
        _9428 = _9415;
        _9429 = _9416;
        _9430 = _9417;
        _9431 = _9418;
        _9432 = _9412;
        _9433 = _9413;
        _9434 = _9414;
        __defer_200_9423 = true;
      } else {
        _9836 = _9422;
        _9837 = _9415;
        _9838 = _9416;
        _9839 = _9417;
        _9840 = _9418;
        _9841 = _9412;
        _9842 = _9413;
        _9843 = _9414;
        _9844 = 1.0f;
        _9845 = 1.0f;
        _9846 = 1.0f;
        _9847 = 0.0f;
        _9848 = 0.0f;
        _9849 = 0.0f;
      }
    }
    if (__defer_200_9423) {
      if (_261 < _131) {
        _9440 = _155 + (_132 * _131);
        _9441 = _156 + (_133 * _131);
        _9442 = _157 + (_134 * _131);
        _9444 = _sunDirection.x;
        _9445 = _sunDirection.y;
        _9446 = _sunDirection.z;
        _9448 = _earthRadius;
        _9449 = _9448 + _9426;
        _9455 = sqrt(((_9427 * _9427) + (_9425 * _9425)) + (_9449 * _9449));
        _9456 = _9425 / _9455;
        _9457 = _9449 / _9455;
        _9458 = _9427 / _9455;
        _9461 = dot(float3(_9456, _9457, _9458), float3(_132, _133, _134));
        _9463 = dot(float3(_132, _133, _134), float3(_9444, _9445, _9446));
        _9465 = _atmosphereThickness;
        _9466 = _9465 + -16.0f;
        _9468 = min(max(max((_9455 - _9448), 0.01f), 16.0f), _9466);
        _9470 = _9465 + -32.0f;
        _9476 = max(_9468, 0.0f);
        _9477 = _9448 * 2.0f;
        _9483 = (-0.0f - sqrt((_9476 + _9477) * _9476)) / (_9476 + _9448);
        if (_9461 > _9483) {
          _9506 = ((exp2(log2(saturate((_9461 - _9483) / (1.0f - _9483))) * 0.2f) * 0.4921875f) + 0.50390625f);
        } else {
          _9506 = ((exp2(log2(saturate((_9483 - _9461) / (_9483 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
        }
        _9508 = (exp2(log2(saturate((_9468 + -16.0f) / _9470)) * 0.5f) * 0.96875f) + 0.015625f;
        _9513 = (1.0f - exp2(-1.1541561f - (dot(float3(_9456, _9457, _9458), float3(_9444, _9445, _9446)) * 4.039546f))) * 1.0280913f;
        // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
        _9516 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9508, _9506, _9513), 0.0f);
        // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
        _9521 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9508, _9506, _9513), 0.0f);
        _9526 = _miePhaseConst;
        _9528 = (_9463 * _9463) + 1.0f;
        _9529 = _9528 * 0.059683103f;
        _9533 = _9526 * _9526;
        _9548 = ((((1.0f - _9533) * 3.0f) / ((_9533 + 2.0f) * 2.0f)) * 0.07957747f) * (_9528 / exp2(log2((_9533 + 1.0f) - ((_9463 * 2.0f) * _9526)) * 1.5f));
        // RenoDX: >>> [Patch: DawnDuskImprovements] [Version: 1.13.00]
        // Description: Initializes the companion from the exact adjacent native phase and overwrites it with the boosted-g formula only when Dawn/Dusk Improvements is enabled.
        float _rndx_sky_mie_phase_b_1 = _9548;
        [branch]
        if (DAWN_DUSK_IMPROVEMENTS == 1.f) {
          _rndx_sky_mie_phase_b_1 = ((((1.0f - (_boostedMieG * _boostedMieG)) * 3.0f) / (((_boostedMieG * _boostedMieG) + 2.0f) * 2.0f)) * 0.07957747f) * (_9528 / exp2(log2(((_boostedMieG * _boostedMieG) + 1.0f) - ((_9463 * 2.0f) * _boostedMieG)) * 1.5f));
        }
        // RenoDX: <<< [Patch: DawnDuskImprovements]
        // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
        _9553 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9508, _9506, _9513), 0.0f);
        // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
        _9558 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9508, _9506, _9513), 0.0f);
        _9562 = _9448 + _9441;
        _9568 = sqrt(((_9442 * _9442) + (_9440 * _9440)) + (_9562 * _9562));
        _9569 = _9440 / _9568;
        _9570 = _9562 / _9568;
        _9571 = _9442 / _9568;
        _9574 = dot(float3(_9569, _9570, _9571), float3(_132, _133, _134));
        _9577 = min(max(max((_9568 - _9448), 0.01f), 16.0f), _9466);
        _9584 = max(_9577, 0.0f);
        _9590 = (-0.0f - sqrt((_9584 + _9477) * _9584)) / (_9584 + _9448);
        if (_9574 > _9590) {
          _9613 = ((exp2(log2(saturate((_9574 - _9590) / (1.0f - _9590))) * 0.2f) * 0.4921875f) + 0.50390625f);
        } else {
          _9613 = ((exp2(log2(saturate((_9590 - _9574) / (_9590 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
        }
        _9615 = (exp2(log2(saturate((_9577 + -16.0f) / _9470)) * 0.5f) * 0.96875f) + 0.015625f;
        _9620 = (1.0f - exp2(-1.1541561f - (dot(float3(_9569, _9570, _9571), float3(_9444, _9445, _9446)) * 4.039546f))) * 1.0280913f;
        // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
        _9621 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9615, _9613, _9620), 0.0f);
        // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
        _9625 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9615, _9613, _9620), 0.0f);
        // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
        _9635 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9615, _9613, _9620), 0.0f);
        // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
        _9639 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9615, _9613, _9620), 0.0f);
        _9652 = dot(float3(_9425, _9449, _9427), float3(_132, _133, _134));
        _9653 = _9652 / _9455;
        _9654 = _9425 - _9440;
        _9655 = _9426 - _9441;
        _9656 = _9427 - _9442;
        _9662 = sqrt(((_9655 * _9655) + (_9654 * _9654)) + (_9656 * _9656));
        _9663 = _rayleighScaledHeight;
        _9664 = _mieScaledHeight;
        _9669 = sqrt((0.5f / _9663) * _9455);
        _9670 = sqrt((0.5f / _9664) * _9455);
        _9672 = (_9662 + _9652) / _9455;
        _9673 = _9669 * _9653;
        _9674 = _9672 * _9669;
        _9675 = _9670 * _9653;
        _9676 = _9672 * _9670;
        _9697 = (float)((int)((int)((int)(uint)((int)(_9673 > 0.0f))) - (int)((int)(uint)((int)(_9673 < 0.0f)))));
        _9698 = (float)((int)((int)((int)(uint)((int)(_9674 > 0.0f))) - (int)((int)(uint)((int)(_9674 < 0.0f)))));
        _9699 = (float)((int)((int)((int)(uint)((int)(_9675 > 0.0f))) - (int)((int)(uint)((int)(_9675 < 0.0f)))));
        _9700 = (float)((int)((int)((int)(uint)((int)(_9676 > 0.0f))) - (int)((int)(uint)((int)(_9676 < 0.0f)))));
        _9701 = _9673 * _9673;
        _9702 = _9675 * _9675;
        if (_9698 > _9697) {
          _9708 = exp2(_9701 * 1.442695f);
        } else {
          _9708 = 0.0f;
        }
        if (_9700 > _9699) {
          _9714 = exp2(_9702 * 1.442695f);
        } else {
          _9714 = 0.0f;
        }
        _9745 = -0.0f - _9662;
        _9751 = ((_9662 / (_9455 * 2.0f)) + _9653) * 1.442695f;
        _9758 = _9455 * 6.2831f;
        _9763 = _9448 - _9455;
        _9775 = (exp2((_9763 / _9663) * 1.442695f) * sqrt(_9663 * _9758)) * (dot(float2((_9697 / (sqrt((_9701 * 1.52f) + 4.0f) + (abs(_9673) * 2.3193f))), (exp2(_9751 * (_9745 / _9663)) * (_9698 / (sqrt(((_9674 * _9674) * 1.52f) + 4.0f) + (abs(_9674) * 2.3193f))))), float2(1.0f, -1.0f)) + _9708);
        _9777 = _rayleighScatteringColor;
        _9789 = _mieAerosolDensity;
        _9790 = _mieAerosolAbsorption;
        _9796 = ((((_9789 * 2e-05f) * (_9790 + 1.0f)) * sqrt(_9664 * _9758)) * exp2((_9763 / _9664) * 1.442695f)) * (dot(float2((_9699 / (sqrt((_9702 * 1.52f) + 4.0f) + (abs(_9675) * 2.3193f))), (exp2(_9751 * (_9745 / _9664)) * (_9700 / (sqrt(((_9676 * _9676) * 1.52f) + 4.0f) + (abs(_9676) * 2.3193f))))), float2(1.0f, -1.0f)) + _9714);
        _9798 = _ozoneRatio;
        // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
        // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
        _9814 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_9777)) >> 16) & 255)))) * 1.9607843e-07f) + (_9798 * SKY_OZONE_1)) * _9775) + _9796) * -1.442695f);
        _9815 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_9777)) >> 8) & 255)))) * 1.9607843e-07f) + (_9798 * SKY_OZONE_2)) * _9775) + _9796) * -1.442695f);
        _9816 = exp2(((((((float)((uint)((uint)(_9777 & 255)))) * 1.9607843e-07f) + (_9798 * SKY_OZONE_3)) * _9775) + _9796) * -1.442695f);
        // RenoDX: <<< [Patch: SkySpectralOzone]
        _9836 = _9424;
        _9837 = _9428;
        _9838 = _9429;
        _9839 = _9430;
        _9840 = _9431;
        _9841 = _9432;
        _9842 = _9433;
        _9843 = _9434;
        _9844 = _9814;
        _9845 = _9815;
        _9846 = _9816;
        // RenoDX: >>> [Patch: DawnDuskImprovements] [Version: 1.13.00]
        // Description: Substitutes the boosted phase companion only in each positive sun single-scatter term; the second native phase occurrence in the subtracted occlusion term is intentionally preserved.
        _9847 = max(0.0f, (((((_rndx_sky_mie_phase_b_1 * _9521.x) + (_9516.x * _9529)) + _9553.x) + _9558.x) - (_9814 * ((((_9625.x * _9548) + (_9621.x * _9529)) + _9635.x) + _9639.x))));
        _9848 = max(0.0f, (((((_rndx_sky_mie_phase_b_1 * _9521.y) + (_9516.y * _9529)) + _9553.y) + _9558.y) - (_9815 * ((((_9625.y * _9548) + (_9621.y * _9529)) + _9635.y) + _9639.y))));
        _9849 = max(0.0f, (((((_rndx_sky_mie_phase_b_1 * _9521.z) + (_9516.z * _9529)) + _9553.z) + _9558.z) - (_9816 * ((((_9625.z * _9548) + (_9621.z * _9529)) + _9635.z) + _9639.z))));
        // RenoDX: <<< [Patch: DawnDuskImprovements]
      } else {
        _9836 = _9424;
        _9837 = _9428;
        _9838 = _9429;
        _9839 = _9430;
        _9840 = _9431;
        _9841 = _9432;
        _9842 = _9433;
        _9843 = _9434;
        _9844 = 1.0f;
        _9845 = 1.0f;
        _9846 = 1.0f;
        _9847 = 0.0f;
        _9848 = 0.0f;
        _9849 = 0.0f;
      }
    }
    if (_9836 < _262) {
      _9855 = (_262 * _132) + _155;
      _9856 = (_262 * _134) + _157;
      _9858 = _distanceScale;
      _9860 = min((_9858 * _9836), _262);
      _9864 = (_9860 * _132) + _155;
      _9865 = (_9860 * _134) + _157;
      _9867 = _sunDirection.x;
      _9868 = _sunDirection.y;
      _9869 = _sunDirection.z;
      _9871 = _earthRadius;
      _9872 = _9871 + _156;
      _9873 = _9872 + (_9860 * _133);
      _9879 = sqrt(((_9865 * _9865) + (_9864 * _9864)) + (_9873 * _9873));
      _9880 = _9864 / _9879;
      _9881 = _9873 / _9879;
      _9882 = _9865 / _9879;
      _9885 = dot(float3(_9880, _9881, _9882), float3(_132, _133, _134));
      _9887 = dot(float3(_132, _133, _134), float3(_9867, _9868, _9869));
      _9889 = _atmosphereThickness;
      _9890 = _9889 + -16.0f;
      _9892 = min(max(max((_9879 - _9871), 0.01f), 16.0f), _9890);
      _9894 = _9889 + -32.0f;
      _9900 = max(_9892, 0.0f);
      _9901 = _9871 * 2.0f;
      _9907 = (-0.0f - sqrt((_9900 + _9901) * _9900)) / (_9900 + _9871);
      if (_9885 > _9907) {
        _9930 = ((exp2(log2(saturate((_9885 - _9907) / (1.0f - _9907))) * 0.2f) * 0.4921875f) + 0.50390625f);
      } else {
        _9930 = ((exp2(log2(saturate((_9907 - _9885) / (_9907 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
      }
      _9932 = (exp2(log2(saturate((_9892 + -16.0f) / _9894)) * 0.5f) * 0.96875f) + 0.015625f;
      _9937 = (1.0f - exp2(-1.1541561f - (dot(float3(_9880, _9881, _9882), float3(_9867, _9868, _9869)) * 4.039546f))) * 1.0280913f;
      // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
      _9940 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9932, _9930, _9937), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
      _9945 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9932, _9930, _9937), 0.0f);
      _9950 = _miePhaseConst;
      _9952 = (_9887 * _9887) + 1.0f;
      _9953 = _9952 * 0.059683103f;
      _9957 = _9950 * _9950;
      _9972 = ((((1.0f - _9957) * 3.0f) / ((_9957 + 2.0f) * 2.0f)) * 0.07957747f) * (_9952 / exp2(log2((_9957 + 1.0f) - ((_9887 * 2.0f) * _9950)) * 1.5f));
      // RenoDX: >>> [Patch: DawnDuskImprovements] [Version: 1.13.00]
      // Description: Initializes the companion from the exact adjacent native phase and overwrites it with the boosted-g formula only when Dawn/Dusk Improvements is enabled.
      float _rndx_sky_mie_phase_b_2 = _9972;
      [branch]
      if (DAWN_DUSK_IMPROVEMENTS == 1.f) {
        _rndx_sky_mie_phase_b_2 = ((((1.0f - (_boostedMieG * _boostedMieG)) * 3.0f) / (((_boostedMieG * _boostedMieG) + 2.0f) * 2.0f)) * 0.07957747f) * (_9952 / exp2(log2(((_boostedMieG * _boostedMieG) + 1.0f) - ((_9887 * 2.0f) * _boostedMieG)) * 1.5f));
      }
      // RenoDX: <<< [Patch: DawnDuskImprovements]
      // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
      _9977 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9932, _9930, _9937), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
      _9982 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9932, _9930, _9937), 0.0f);
      _9986 = _9872 + (_262 * _133);
      _9992 = sqrt(((_9856 * _9856) + (_9855 * _9855)) + (_9986 * _9986));
      _9993 = _9855 / _9992;
      _9994 = _9986 / _9992;
      _9995 = _9856 / _9992;
      _9998 = dot(float3(_9993, _9994, _9995), float3(_132, _133, _134));
      _10001 = min(max(max((_9992 - _9871), 0.01f), 16.0f), _9890);
      _10008 = max(_10001, 0.0f);
      _10014 = (-0.0f - sqrt((_10008 + _9901) * _10008)) / (_10008 + _9871);
      if (_9998 > _10014) {
        _10037 = ((exp2(log2(saturate((_9998 - _10014) / (1.0f - _10014))) * 0.2f) * 0.4921875f) + 0.50390625f);
      } else {
        _10037 = ((exp2(log2(saturate((_10014 - _9998) / (_10014 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
      }
      _10039 = (exp2(log2(saturate((_10001 + -16.0f) / _9894)) * 0.5f) * 0.96875f) + 0.015625f;
      _10044 = (1.0f - exp2(-1.1541561f - (dot(float3(_9993, _9994, _9995), float3(_9867, _9868, _9869)) * 4.039546f))) * 1.0280913f;
      // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
      _10045 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10039, _10037, _10044), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
      _10049 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10039, _10037, _10044), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
      _10059 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10039, _10037, _10044), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
      _10063 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10039, _10037, _10044), 0.0f);
      _10076 = dot(float3(_9864, _9873, _9865), float3(_132, _133, _134));
      _10077 = _10076 / _9879;
      _10078 = _9860 - _262;
      _10079 = _10078 * _132;
      _10080 = _10078 * _133;
      _10081 = _10078 * _134;
      _10087 = sqrt(((_10079 * _10079) + (_10080 * _10080)) + (_10081 * _10081));
      _10088 = _rayleighScaledHeight;
      _10089 = _mieScaledHeight;
      _10094 = sqrt((0.5f / _10088) * _9879);
      _10095 = sqrt((0.5f / _10089) * _9879);
      _10097 = (_10087 + _10076) / _9879;
      _10098 = _10094 * _10077;
      _10099 = _10097 * _10094;
      _10100 = _10095 * _10077;
      _10101 = _10097 * _10095;
      _10122 = (float)((int)((int)((int)(uint)((int)(_10098 > 0.0f))) - (int)((int)(uint)((int)(_10098 < 0.0f)))));
      _10123 = (float)((int)((int)((int)(uint)((int)(_10099 > 0.0f))) - (int)((int)(uint)((int)(_10099 < 0.0f)))));
      _10124 = (float)((int)((int)((int)(uint)((int)(_10100 > 0.0f))) - (int)((int)(uint)((int)(_10100 < 0.0f)))));
      _10125 = (float)((int)((int)((int)(uint)((int)(_10101 > 0.0f))) - (int)((int)(uint)((int)(_10101 < 0.0f)))));
      _10126 = _10098 * _10098;
      _10127 = _10100 * _10100;
      if (_10123 > _10122) {
        _10133 = exp2(_10126 * 1.442695f);
      } else {
        _10133 = 0.0f;
      }
      if (_10125 > _10124) {
        _10139 = exp2(_10127 * 1.442695f);
      } else {
        _10139 = 0.0f;
      }
      _10170 = -0.0f - _10087;
      _10176 = ((_10087 / (_9879 * 2.0f)) + _10077) * 1.442695f;
      _10183 = _9879 * 6.2831f;
      _10188 = _9871 - _9879;
      _10200 = (exp2((_10188 / _10088) * 1.442695f) * sqrt(_10088 * _10183)) * (dot(float2((_10122 / (sqrt((_10126 * 1.52f) + 4.0f) + (abs(_10098) * 2.3193f))), (exp2(_10176 * (_10170 / _10088)) * (_10123 / (sqrt(((_10099 * _10099) * 1.52f) + 4.0f) + (abs(_10099) * 2.3193f))))), float2(1.0f, -1.0f)) + _10133);
      _10202 = _rayleighScatteringColor;
      _10214 = _mieAerosolDensity;
      _10215 = _mieAerosolAbsorption;
      _10221 = ((((_10214 * 2e-05f) * (_10215 + 1.0f)) * sqrt(_10089 * _10183)) * exp2((_10188 / _10089) * 1.442695f)) * (dot(float2((_10124 / (sqrt((_10127 * 1.52f) + 4.0f) + (abs(_10100) * 2.3193f))), (exp2(_10176 * (_10170 / _10089)) * (_10125 / (sqrt(((_10101 * _10101) * 1.52f) + 4.0f) + (abs(_10101) * 2.3193f))))), float2(1.0f, -1.0f)) + _10139);
      _10222 = _ozoneRatio;
      // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
      // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
      _10238 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_10202)) >> 16) & 255)))) * 1.9607843e-07f) + (_10222 * SKY_OZONE_1)) * _10200) + _10221) * -1.442695f);
      _10239 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_10202)) >> 8) & 255)))) * 1.9607843e-07f) + (_10222 * SKY_OZONE_2)) * _10200) + _10221) * -1.442695f);
      _10240 = exp2(((((((float)((uint)((uint)(_10202 & 255)))) * 1.9607843e-07f) + (_10222 * SKY_OZONE_3)) * _10200) + _10221) * -1.442695f);
      // RenoDX: <<< [Patch: SkySpectralOzone]
      _10260 = _10238;
      _10261 = _10239;
      _10262 = _10240;
      // RenoDX: >>> [Patch: DawnDuskImprovements] [Version: 1.13.00]
      // Description: Substitutes the boosted phase companion only in each positive sun single-scatter term; the second native phase occurrence in the subtracted occlusion term is intentionally preserved.
      _10263 = max(0.0f, (((((_rndx_sky_mie_phase_b_2 * _9945.x) + (_9940.x * _9953)) + _9977.x) + _9982.x) - (_10238 * ((((_10049.x * _9972) + (_10045.x * _9953)) + _10059.x) + _10063.x))));
      _10264 = max(0.0f, (((((_rndx_sky_mie_phase_b_2 * _9945.y) + (_9940.y * _9953)) + _9977.y) + _9982.y) - (_10239 * ((((_10049.y * _9972) + (_10045.y * _9953)) + _10059.y) + _10063.y))));
      _10265 = max(0.0f, (((((_rndx_sky_mie_phase_b_2 * _9945.z) + (_9940.z * _9953)) + _9977.z) + _9982.z) - (_10240 * ((((_10049.z * _9972) + (_10045.z * _9953)) + _10059.z) + _10063.z))));
      // RenoDX: <<< [Patch: DawnDuskImprovements]
    } else {
      _10260 = _9844;
      _10261 = _9845;
      _10262 = _9846;
      _10263 = _9847;
      _10264 = _9848;
      _10265 = _9849;
    }
    _10268 = _rayleighScatteringColor;
    _10281 = _mieAerosolDensity;
    _10282 = _mieAerosolAbsorption;
    _10288 = _ozoneRatio;
    _10293 = _cloudScatteringCoefficient;
    _10294 = _distanceScale;
    _10299 = ((_10293 / _10294) * (_9840 + _9839)) + (((_9838 * 2e-05f) * _10281) * (_10282 + 1.0f));
    // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
    // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
    _10310 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_10268)) >> 16) & 255)))) * 1.9607843e-07f) + (_10288 * SKY_OZONE_1)) * _9837) + _10299) * -1.442695f);
    _10311 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_10268)) >> 8) & 255)))) * 1.9607843e-07f) + (_10288 * SKY_OZONE_2)) * _9837) + _10299) * -1.442695f);
    _10312 = exp2((_10299 + (((_10288 * SKY_OZONE_3) + (((float)((uint)((uint)(_10268 & 255)))) * 1.9607843e-07f)) * _9837)) * -1.442695f);
    // RenoDX: <<< [Patch: SkySpectralOzone]
    _10319 = ((_10263 * _215) * _10310) + _9841;
    _10320 = ((_10264 * _215) * _10311) + _9842;
    _10321 = ((_10265 * _215) * _10312) + _9843;
    // RenoDX: >>> [Patch: SpectralAerialPerspective] [Version: 1.16.00]
    // Description: Carries the aerial LUT in-scatter term with the same per-wavelength segment
    //              transmittance and ambient weight the native combine applies above, identical to
    //              the aerial part of _10319/_10320/_10321, so the terminal write can select which
    //              matrix converts it. 2.04.00 folds the underwater light extinction into the sun
    //              ambient weight (_215 = atten * ambient7.y); the native product is used unchanged.
    float _rndx_ap_lut_x = ((_10263 * _215) * _10310);
    float _rndx_ap_lut_y = ((_10264 * _215) * _10311);
    float _rndx_ap_lut_z = ((_10265 * _215) * _10312);
    // RenoDX: <<< [Patch: SpectralAerialPerspective]
    _10322 = _10310 * _10260;
    _10323 = _10311 * _10261;
    _10324 = _10312 * _10262;
    _10359 = _156 + (_133 * _131);
    _10362 = _viewPos.x;
    _10363 = _viewPos.y;
    _10364 = _viewPos.z;
    _10366 = _waterDepthFieldSize.x;
    _10368 = (_10366 + -1.0f) * 0.5f;
    _10370 = _waterDepthMinMax.z;
    _10371 = 1.0f - _10370;
    if (and((_10368 > -0.0f), (_10371 < 0.0f))) {
      // [sem: _3__36__0__0__g_waterDepthBottom_sampleLod]
      _10378 = __3__36__0__0__g_waterDepthBottom.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(0.5f, 0.5f), 0.0f);
      _10381 = _waterDepthDetailFieldSize.x;
      _10382 = _waterDepthDetailFieldSize.y;
      _10388 = _waterDepthMinMax.y;
      _10389 = _waterDepthMinMax.x;
      _10390 = _10388 - _10389;
      _10392 = (_10363 + _10370) - _10389;
      if (and(((_10381 * 0.5f) > 0.0f), ((_10382 * 0.5f) > 0.0f))) {
        _10402 = ((__3__36__0__0__g_waterDepthTopDetail.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(0.5f, 0.5f), 0.0f)).x);
      } else {
        _10402 = ((__3__36__0__0__g_waterDepthTop.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(0.5f, 0.5f), 0.0f)).x);
      }
      _10408 = select((_10402 < 1.0f), (_10392 - (_10402 * _10390)), -10000.0f);
      _10410 = select((_10378.x < 1.0f), (_10392 - (_10390 * _10378.x)), -10000.0f);
      _10412 = _isAirPocketRendered;
      if (!(_10412 == 0)) {
        // [sem: _3__36__0__0__g_airPocketDepthTop_sampleLod]
        _10417 = __3__36__0__0__g_airPocketDepthTop.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(0.5f, 0.5f), 0.0f);
        // [sem: _3__36__0__0__g_airPocketDepthBottom_sampleLod]
        _10420 = __3__36__0__0__g_airPocketDepthBottom.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(0.5f, 0.5f), 0.0f);
        _10423 = _airPocketDepthMinMax.z;
        _10424 = _airPocketDepthMinMax.y;
        _10425 = _airPocketDepthMinMax.x;
        _10426 = _10424 - _10425;
        _10429 = (_10423 + _10363) - _10425;
        _10438 = select((_10417.x < 1.0f), (_10429 - (_10426 * _10417.x)), -10000.0f);
        _10439 = select((_10420.x < 1.0f), (_10429 - (_10426 * _10420.x)), -10000.0f);
      } else {
        _10438 = -10000.0f;
        _10439 = -10000.0f;
      }
      if (and(and((_10363 >= _10410), (_10363 < _10408)), or((_10363 > _10438), (_10363 < _10439)))) {
        _10452 = select((_10439 < _10410), 0.0f, 1.0f) * select((_10408 < _10438), 0.0f, 1.0f);
        _10465 = (_10452 * ((_10439 - _10408) + (select((_10363 < _10438), 0.0f, 1.0f) * (_10408 - _10439)))) + _10408;
        _10473 = true;
        _10474 = ((_10363 - _10465) - (((select((_10408 < _10439), 0.0f, 1.0f) * select((_10438 < _10408), 0.0f, 1.0f)) * (1.0f - _10452)) * (_10439 - _10465)));
      } else {
        _10473 = false;
        _10474 = 0.0f;
      }
    } else {
      _10473 = false;
      _10474 = 0.0f;
    }
    if (_10473) {
      _10476 = (_155 + (_132 * _131)) - _10362;
      _10478 = (_157 + (_134 * _131)) - _10364;
      _10479 = abs(_10476);
      _10481 = abs(_10478);
      if (and(and(((_10479 - _10368) < 0.0f), ((abs(_10359 - _10363) + _10371) < 0.0f)), ((_10481 - _10368) < 0.0f))) {
        _10491 = _waterDepthFieldSize.z;
        _10492 = _waterDepthFieldSize.w;
        _10494 = _10492 * _10478;
        _10495 = (_10491 * _10476) + 0.5f;
        _10496 = _10494 + 0.5f;
        if (!or((_10496 >= 1.0f), or((_10496 <= 0.0f), or((_10495 <= 0.0f), (_10495 >= 1.0f))))) {
          _10505 = 0.5f - _10494;
          // [sem: _3__36__0__0__g_waterDepthBottom_sampleLod]
          _10508 = __3__36__0__0__g_waterDepthBottom.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_10495, _10505), 0.0f);
          _10511 = _waterDepthDetailFieldSize.x;
          _10512 = _waterDepthDetailFieldSize.y;
          _10518 = _waterDepthMinMax.y;
          _10519 = _waterDepthMinMax.x;
          _10520 = _10518 - _10519;
          _10522 = (_10363 + _10370) - _10519;
          if (and((_10479 < (_10511 * 0.5f)), (_10481 < (_10512 * 0.5f)))) {
            _10524 = _waterDepthDetailFieldSize.z;
            _10525 = _waterDepthDetailFieldSize.w;
            _10538 = ((__3__36__0__0__g_waterDepthTopDetail.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_10524 * _10476) + 0.5f), (0.5f - (_10525 * _10478))), 0.0f)).x);
          } else {
            _10538 = ((__3__36__0__0__g_waterDepthTop.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_10495, _10505), 0.0f)).x);
          }
          _10544 = select((_10538 < 1.0f), (_10522 - (_10538 * _10520)), -10000.0f);
          _10546 = select((_10508.x < 1.0f), (_10522 - (_10520 * _10508.x)), -10000.0f);
          _10548 = _isAirPocketRendered;
          if (!(_10548 == 0)) {
            _10552 = _airPocketDepthFieldSize.z;
            _10553 = _airPocketDepthFieldSize.w;
            _10556 = (_10552 * _10476) + 0.5f;
            _10557 = 0.5f - (_10553 * _10478);
            // [sem: _3__36__0__0__g_airPocketDepthTop_sampleLod]
            _10560 = __3__36__0__0__g_airPocketDepthTop.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_10556, _10557), 0.0f);
            // [sem: _3__36__0__0__g_airPocketDepthBottom_sampleLod]
            _10563 = __3__36__0__0__g_airPocketDepthBottom.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_10556, _10557), 0.0f);
            _10566 = _airPocketDepthMinMax.z;
            _10567 = _airPocketDepthMinMax.y;
            _10568 = _airPocketDepthMinMax.x;
            _10569 = _10567 - _10568;
            _10572 = (_10566 + _10363) - _10568;
            _10581 = select((_10560.x < 1.0f), (_10572 - (_10569 * _10560.x)), -10000.0f);
            _10582 = select((_10563.x < 1.0f), (_10572 - (_10569 * _10563.x)), -10000.0f);
          } else {
            _10581 = -10000.0f;
            _10582 = -10000.0f;
          }
          if (and(and((_10359 >= _10546), (_10359 < _10544)), or((_10359 > _10581), (_10359 < _10582)))) {
            _10595 = select((_10582 < _10546), 0.0f, 1.0f) * select((_10544 < _10581), 0.0f, 1.0f);
            _10608 = (_10595 * ((_10582 - _10544) + (select((_10359 < _10581), 0.0f, 1.0f) * (_10544 - _10582)))) + _10544;
            _10616 = true;
            _10617 = ((_10359 - _10608) - (((select((_10544 < _10582), 0.0f, 1.0f) * select((_10581 < _10544), 0.0f, 1.0f)) * (1.0f - _10595)) * (_10582 - _10608)));
          } else {
            _10616 = false;
            _10617 = 0.0f;
          }
        } else {
          _10616 = false;
          _10617 = 0.0f;
        }
      } else {
        _10616 = false;
        _10617 = 0.0f;
      }
      _10624 = saturate(max(0.0f, select(_10616, (-0.0f - _10617), ((_10363 - _10359) - _10474))) * 2.0f);  // [sem: expr_sat]
      _10633 = (((1.0f - ((_10624 * _10624) * (3.0f - (_10624 * 2.0f)))) * 0.98f) + 0.02f);
    } else {
      _10633 = 1.0f;
    }
    _10638 = (((_10323 * 0.33951f) + (_10322 * 0.61312f)) + (_10324 * 0.04737f));
    _10639 = (((_10323 * 0.91636f) + (_10322 * 0.0702f)) + (_10324 * 0.01345f));
    _10640 = (((_10323 * 0.10958f) + (_10322 * 0.02062f)) + (_10324 * 0.8698f));
    // RenoDX: >>> [Patch: SpectralAerialPerspective] [Version: 1.16.00]
    // Description: Selects which matrix converts the aerial in-scatter written to the sky
    //              in-scatter target. The aerial LUT term is per-wavelength radiance at 680/550/440
    //              nm with no colour matrix applied yet, so it converts through
    //              SKY_SPECTRAL_TO_WORKING when enabled; its fused Mie share rides along, which the
    //              near-unit row sums keep within about one percent of the vanilla conversion. The
    //              ray-march accumulator (_9841/_9842/_9843) is already working-space colour and
    //              keeps the vanilla conversion the native code gives it. The adjacent extinction
    //              write below is a transmittance and stays vanilla in both states. Each Off arm is
    //              the complete native expression.
    _10641 = SPECTRAL_AERIAL_PERSPECTIVE
      ? (_10633 * (SKY_SPEC_DOT(0, _rndx_ap_lut_x, _rndx_ap_lut_y, _rndx_ap_lut_z) + SKY_VAN_DOT(0, _9841, _9842, _9843)))
      : (_10633 * (((_10320 * 0.33951f) + (_10319 * 0.61312f)) + (_10321 * 0.04737f)));
    _10642 = SPECTRAL_AERIAL_PERSPECTIVE
      ? (_10633 * (SKY_SPEC_DOT(1, _rndx_ap_lut_x, _rndx_ap_lut_y, _rndx_ap_lut_z) + SKY_VAN_DOT(1, _9841, _9842, _9843)))
      : (_10633 * (((_10320 * 0.91636f) + (_10319 * 0.0702f)) + (_10321 * 0.01345f)));
    _10643 = SPECTRAL_AERIAL_PERSPECTIVE
      ? (_10633 * (SKY_SPEC_DOT(2, _rndx_ap_lut_x, _rndx_ap_lut_y, _rndx_ap_lut_z) + SKY_VAN_DOT(2, _9841, _9842, _9843)))
      : (_10633 * (((_10320 * 0.10958f) + (_10319 * 0.02062f)) + (_10321 * 0.8698f)));
    // RenoDX: <<< [Patch: SpectralAerialPerspective]
  } else {
    _10638 = 1.0f;
    _10639 = 1.0f;
    _10640 = 1.0f;
    _10641 = 0.0f;
    _10642 = 0.0f;
    _10643 = 0.0f;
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
  float3 _inscatterBias = InscatterColorBias(_viewSunDot, _dawnDuskFactor, float3(_10638, _10639, _10640));
  _10641 *= _inscatterBias.x;
  _10642 *= _inscatterBias.y;
  _10643 *= _inscatterBias.z;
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
    float _sky_ext_lum = dot(float3(_10638, _10639, _10640), float3(0.2126f, 0.7152f, 0.0722f));
    float _sky_max_insc = max(0.0f, 1.0f - _sky_ext_lum) * 500.0f;
    float _sky_insc_lum = dot(float3(_10641, _10642, _10643), float3(0.2126f, 0.7152f, 0.0722f));
    if (_sky_insc_lum > _sky_max_insc && _sky_insc_lum > 0.0001f) {
      float _sky_clamp_scale = _sky_max_insc / _sky_insc_lum;
      _10641 *= _sky_clamp_scale;
      _10642 *= _sky_clamp_scale;
      _10643 *= _sky_clamp_scale;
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
    _10641 *= _nightSkyAtten;
    _10642 *= _nightSkyAtten;
    _10643 *= _nightSkyAtten;
  }
  // RenoDX: <<< [Patch: NightSkyAttenuation]
  __3__38__0__1__g_texSkyInscatterUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = float4(_10641, _10642, _10643, _79.x);
  __3__38__0__1__g_texSkyExtinctionUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = float4(_10638, _10639, _10640, 0.0f);
}
