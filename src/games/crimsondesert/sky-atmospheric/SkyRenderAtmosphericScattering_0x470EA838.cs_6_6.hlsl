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


Texture2D<float> __3__36__0__0__g_waterDepthTop : register(t35, space36);

Texture2D<float> __3__36__0__0__g_waterDepthTopDetail : register(t47, space36);

Texture2D<float> __3__36__0__0__g_waterDepthBottom : register(t24, space36);

Texture2D<float> __3__36__0__0__g_airPocketDepthTop : register(t7, space36);

Texture2D<float> __3__36__0__0__g_airPocketDepthBottom : register(t8, space36);

Texture2D<float4> __3__36__0__0__g_climateTex2 : register(t0, space36);

Texture2D<float4> __3__36__0__0__g_terrainShadowDepth : register(t51, space36);

Texture2DArray<float4> __3__36__0__0__g_shadowDepthArray : register(t91, space36);

Texture2D<float2> __3__36__0__0__g_texNetDensity : register(t39, space36);

Texture3D<float> __3__36__0__0__g_texCloudVolumeShadow : register(t79, space36);

StructuredBuffer<CloudDensityVolume> __3__37__0__0__g_cloudDensityVolumes : register(t4, space37);

Texture3D<float2> __3__36__0__0__g_texCloudDensityVolumeShadow : register(t62, space36);

Texture3D<float> __3__36__0__0__g_texCloudDensityVolumeOccupancy : register(t63, space36);

Texture3D<float> __3__36__0__0__g_texCloudBase : register(t64, space36);

Texture3D<float> __3__36__0__0__g_texCloudDetail : register(t65, space36);

Texture2D<float4> __3__36__0__0__g_texCirrus : register(t3, space36);

Texture3D<float4> __3__36__0__0__g_texPrecomputedLUTSingleRayleigh : register(t66, space36);

Texture3D<float4> __3__36__0__0__g_texPrecomputedLUTSingleMie : register(t67, space36);

Texture3D<float4> __3__36__0__0__g_texPrecomputedLUTMulti : register(t68, space36);

Texture3D<float4> __3__36__0__0__g_texPrecomputedLUTMultiGatherAccum : register(t71, space36);

Texture3D<float4> __3__36__0__0__g_texPrecomputedLUTMultiMie : register(t72, space36);

StructuredBuffer<HeightFogDensityVolume> __3__37__0__0__g_heightFogDensityVolumes : register(t5, space37);

Texture2D<float> __3__36__0__0__g_depthHalf : register(t18, space36);

RWTexture2D<float4> __3__38__0__1__g_texSkyInscatterUAV : register(u2, space38);

RWTexture2D<float4> __3__38__0__1__g_texSkyExtinctionUAV : register(u3, space38);

cbuffer __3__35__0__0__SceneConstantBuffer : register(b4, space35) {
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

cbuffer __3__35__0__0__ShadowConstantBuffer : register(b5, space35) {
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

cbuffer __3__35__0__0__WaterConstantBuffer : register(b2, space35) {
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

cbuffer __3__35__0__0__WeatherConstantBuffer : register(b23, space35) {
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

cbuffer __3__35__0__0__ExposureConstantBuffer : register(b17, space35) {
  float4 _exposure0 : packoffset(c000.x);
  float4 _exposure1 : packoffset(c001.x);
  float4 _exposure2 : packoffset(c002.x);
  float4 _exposure3 : packoffset(c003.x);
  float4 _exposure4 : packoffset(c004.x);
};

cbuffer __3__35__0__0__AtmosphereConstantBuffer : register(b14, space35) {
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

cbuffer __3__35__0__0__PrecomputedAmbientConstantBuffer : register(b15, space35) {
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

cbuffer __3__35__0__0__HeightFogDensityVolumeConstantBuffer : register(b24, space35) {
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
  float _5854;
  float _5961;
  float _5976;
  float _5977;
  float _5978;
  float _6184;
  float _6203;
  float _6215;
  float _6229;
  int _6230;
  float _6384;
  float _6385;
  float _6507;
  float _6508;
  float _6509;
  float _6510;
  float _6511;
  float _6512;
  float _6513;
  float _6518;
  float _6519;
  float _6520;
  float _6521;
  float _6533;
  float _6534;
  float _6535;
  float _6536;
  float _6537;
  float _6538;
  float _6539;
  float _6564;
  float _6597;
  float _6605;
  float _6653;
  float _6658;
  float _6662;
  float _6665;
  float _6742;
  float _6743;
  float _6744;
  float _6769;
  float _6770;
  float _6771;
  int _6816;
  float _6826;
  float _6827;
  int _6828;
  float _6893;
  float _6894;
  float _6898;
  float _6899;
  float _6929;
  int _6941;
  float _6942;
  float _6943;
  int _6944;
  float _7084;
  float _7085;
  bool _7115;
  float _7116;
  float _7117;
  float _7124;
  float _7125;
  int _7126;
  float _7130;
  float _7131;
  int _7132;
  float _7134;
  float _7135;
  int _7136;
  float _7161;
  float _7162;
  float _7163;
  float _7164;
  float _7165;
  float _7166;
  float _7167;
  float _7168;
  float _7169;
  int _7170;
  float _7398;
  float _7433;
  float _7434;
  float _7446;
  int _7447;
  float _7601;
  float _7602;
  float _7724;
  float _7725;
  float _7726;
  float _7727;
  float _7728;
  float _7729;
  float _7730;
  float _7735;
  float _7736;
  float _7737;
  float _7738;
  float _7750;
  float _7751;
  float _7752;
  float _7753;
  float _7754;
  float _7755;
  float _7756;
  float _7781;
  float _7814;
  float _7822;
  float _7871;
  float _7876;
  float _7880;
  float _7883;
  float _7903;
  float _7915;
  float _8128;
  float _8150;
  float _8162;
  float _8171;
  int _8172;
  float _8325;
  float _8326;
  float _8448;
  float _8449;
  float _8450;
  float _8451;
  float _8452;
  float _8453;
  float _8454;
  float _8459;
  float _8460;
  float _8461;
  float _8462;
  float _8474;
  float _8475;
  float _8476;
  float _8477;
  float _8478;
  float _8479;
  float _8480;
  float _8505;
  float _8538;
  float _8546;
  float _8596;
  float _8601;
  float _8605;
  float _8608;
  float _8787;
  float _8809;
  float _8819;
  int _8825;
  float _8826;
  float _8979;
  float _8980;
  float _9102;
  float _9103;
  float _9104;
  float _9105;
  float _9106;
  float _9107;
  float _9108;
  float _9113;
  float _9114;
  float _9115;
  float _9116;
  float _9128;
  float _9129;
  float _9130;
  float _9131;
  float _9132;
  float _9133;
  float _9134;
  float _9159;
  float _9192;
  float _9200;
  float _9250;
  float _9255;
  float _9259;
  float _9262;
  float _9269;
  float _9270;
  float _9315;
  float _9332;
  float _9580;
  float _9581;
  float _9582;
  float _9583;
  float _9584;
  float _9585;
  float _9586;
  float _9587;
  float _9588;
  float _9589;
  float _9590;
  float _9592;
  float _9593;
  float _9594;
  float _9595;
  float _9596;
  float _9597;
  float _9598;
  float _9599;
  float _9600;
  float _9601;
  float _9602;
  float _9674;
  float _9781;
  float _9876;
  float _9882;
  float _10004;
  float _10005;
  float _10006;
  float _10007;
  float _10008;
  float _10009;
  float _10010;
  float _10011;
  float _10012;
  float _10013;
  float _10014;
  float _10015;
  float _10016;
  float _10017;
  float _10098;
  float _10205;
  float _10301;
  float _10307;
  float _10428;
  float _10429;
  float _10430;
  float _10431;
  float _10432;
  float _10433;
  float _10570;
  float _10606;
  float _10607;
  bool _10641;
  float _10642;
  float _10706;
  float _10749;
  float _10750;
  bool _10784;
  float _10785;
  float _10801;
  float _10806;
  float _10807;
  float _10808;
  float _10809;
  float _10810;
  float _10811;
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
  float _5662;
  float _5663;
  float _5666;
  float _5667;
  float _5668;
  float _5669;
  float _5670;
  float _5671;
  float _5672;
  float _5673;
  float _5675;
  float _5677;
  float _5679;
  float _5686;
  float _5691;
  float _5692;
  float _5693;
  float _5694;
  float _5695;
  float _5696;
  float _5697;
  float _5698;
  float _5699;
  float _5700;
  float4 _5711;
  float _5719;
  float _5721;
  float _5722;
  float _5723;
  float _5724;
  float4 _5733;
  float _5739;
  float _5742;
  float _5743;
  float _5746;
  float _5747;
  float _5748;
  float _5749;
  float4 _5758;
  float _5772;
  float _5773;
  float _5774;
  float _5784;
  float _5785;
  float _5786;
  float _5796;
  float _5797;
  float _5798;
  float _5808;
  float _5809;
  float _5810;
  float _5812;
  float _5817;
  float _5822;
  float _5827;
  float _5831;
  float _5832;
  float _5833;
  float _5839;
  float _5842;
  float _5846;
  float _5855;
  float _5856;
  float _5858;
  float _5859;
  float _5884;
  int _5887;
  float _5896;
  float _5899;
  float _5900;
  float _5901;
  float _5903;
  float _5904;
  float _5906;
  float _5907;
  float _5908;
  float _5909;
  float _5910;
  float _5913;
  float _5915;
  float _5916;
  float _5917;
  float _5920;
  float _5923;
  float _5931;
  float _5938;
  float4 _5971;
  float _5980;
  float _5981;
  float _5982;
  float _5983;
  float _5984;
  float _5986;
  float _5988;
  float _5993;
  float _5994;
  float _5996;
  float _5997;
  float _5998;
  float _5999;
  float _6002;
  float _6003;
  float _6005;
  float _6009;
  float _6010;
  float _6012;
  float _6014;
  float _6015;
  float _6016;
  float _6017;
  float _6018;
  float _6019;
  float _6021;
  float _6022;
  float _6029;
  float _6036;
  float _6041;
  float _6043;
  float _6044;
  float _6045;
  float _6049;
  float _6050;
  float _6051;
  float _6053;
  float _6054;
  float _6055;
  float _6056;
  float _6057;
  float _6064;
  float _6065;
  float _6068;
  float _6071;
  float _6085;
  float _6087;
  float _6091;
  float _6092;
  float _6093;
  float _6103;
  float _6110;
  float _6115;
  float _6117;
  float _6118;
  float _6123;
  float _6132;
  float _6134;
  float _6135;
  float _6136;
  float _6138;
  float _6142;
  float _6143;
  float _6144;
  float _6152;
  float _6159;
  float _6160;
  float _6161;
  float _6185;
  float _6192;
  float _6204;
  float _6207;
  int _6218;
  int _6220;
  int _6225;
  bool _6227;
  float _6239;
  float _6240;
  float _6241;
  float _6243;
  float _6244;
  float _6245;
  float _6247;
  float _6248;
  float _6249;
  float _6251;
  float _6252;
  float _6253;
  float _6257;
  float _6261;
  float _6265;
  float _6267;
  float _6273;
  float _6277;
  float _6280;
  float _6283;
  float _6288;
  float _6317;
  float _6318;
  float _6319;
  float _6321;
  float _6322;
  float _6323;
  float _6324;
  float _6326;
  float _6327;
  float _6328;
  float _6329;
  int _6331;
  int _6332;
  float _6334;
  float _6335;
  float _6336;
  float _6337;
  float _6339;
  float _6340;
  float _6341;
  float _6342;
  float _6344;
  float _6345;
  float _6346;
  float _6347;
  float _6349;
  float _6350;
  float _6351;
  float _6353;
  float _6354;
  float _6355;
  float _6356;
  float _6362;
  float _6386;
  float _6387;
  float _6395;
  float _6400;
  float _6404;
  float _6405;
  bool _6406;
  bool _6407;
  float _6411;
  float _6417;
  float _6420;
  float _6422;
  bool _6425;
  bool _6426;
  bool _6427;
  bool _6428;
  float _6438;
  float _6439;
  float _6450;
  float _6452;
  float _6453;
  float _6454;
  float _6459;
  float _6468;
  float _6471;
  float _6472;
  float _6473;
  float _6484;
  float _6486;
  float _6490;
  float _6497;
  float _6498;
  float _6499;
  float _6502;
  float _6505;
  float _6522;
  float _6523;
  float _6524;
  float _6542;
  float _6546;
  float _6569;
  bool _6572;
  bool _6573;
  bool _6574;
  bool _6575;
  float _6607;
  float _6613;
  float _6618;
  float _6625;
  float _6629;
  int _6659;
  float _6668;
  float _6669;
  float _6672;
  float _6676;
  float _6678;
  float _6679;
  float _6680;
  float _6681;
  float _6682;
  float _6683;
  float _6704;
  float _6710;
  float _6712;
  float _6717;
  float _6720;
  float _6725;
  float _6729;
  float _6730;
  float _6732;
  float _6736;
  float _6739;
  float _6740;
  bool _6745;
  float _6754;
  float _6757;
  float _6763;
  float _6784;
  float _6785;
  float _6786;
  float _6791;
  float _6793;
  float _6795;
  float _6801;
  float _6804;
  float _6805;
  float _6809;
  int _6820;
  float _6837;
  float _6838;
  float _6839;
  float _6841;
  float _6842;
  float _6843;
  float _6845;
  float _6846;
  float _6847;
  float _6849;
  float _6850;
  float _6851;
  float _6855;
  float _6859;
  float _6863;
  float2 _6887;
  int _6895;
  float _6908;
  float _6914;
  float _6949;
  float _6950;
  float _6951;
  float _6953;
  float _6954;
  float _6955;
  float _6957;
  float _6958;
  float _6959;
  float _6961;
  float _6962;
  float _6963;
  float _6967;
  float _6971;
  float _6975;
  float _6978;
  float _6981;
  float _6984;
  float _6985;
  float _6991;
  float _6997;
  float _7012;
  float _7013;
  float _7014;
  float _7018;
  float _7019;
  float _7020;
  float _7024;
  float _7025;
  float _7026;
  float _7037;
  float _7038;
  float _7042;
  float _7043;
  float _7045;
  int _7047;
  float _7050;
  float _7051;
  float _7056;
  float _7061;
  float _7062;
  float _7063;
  float _7065;
  float _7086;
  float _7089;
  float _7090;
  float _7091;
  float _7094;
  float _7099;
  float _7102;
  float _7105;
  float _7109;
  float _7112;
  int _7127;
  float _7137;
  float _7141;
  float _7148;
  float _7149;
  int _7174;
  float _7175;
  float _7179;
  float _7183;
  float _7184;
  float _7185;
  float _7187;
  float _7188;
  float _7189;
  float _7190;
  float _7194;
  float _7196;
  float _7200;
  float _7204;
  float _7205;
  bool _7206;
  float _7220;
  float _7222;
  float _7224;
  float _7225;
  float _7226;
  float _7227;
  float _7228;
  float _7229;
  float _7230;
  float _7236;
  float _7243;
  float _7249;
  float _7251;
  float _7252;
  float _7253;
  float _7257;
  float _7258;
  float _7259;
  float _7261;
  float _7262;
  float _7264;
  float _7265;
  float _7266;
  float _7267;
  float _7268;
  float _7275;
  float _7276;
  float _7279;
  float _7282;
  float _7296;
  float _7298;
  float _7302;
  float _7303;
  float _7305;
  float _7315;
  float _7322;
  float _7327;
  float _7329;
  float _7330;
  float _7335;
  float _7344;
  float _7346;
  float _7347;
  float _7348;
  float _7350;
  float _7354;
  float _7355;
  float _7356;
  float _7364;
  float _7372;
  float _7373;
  float _7374;
  float _7375;
  float _7401;
  float _7402;
  float _7407;
  float _7412;
  float _7417;
  int _7436;
  int _7438;
  int _7442;
  bool _7444;
  float _7456;
  float _7457;
  float _7458;
  float _7460;
  float _7461;
  float _7462;
  float _7464;
  float _7465;
  float _7466;
  float _7468;
  float _7469;
  float _7470;
  float _7474;
  float _7478;
  float _7482;
  float _7484;
  float _7490;
  float _7494;
  float _7497;
  float _7500;
  float _7505;
  float _7534;
  float _7535;
  float _7536;
  float _7538;
  float _7539;
  float _7540;
  float _7541;
  float _7543;
  float _7544;
  float _7545;
  float _7546;
  int _7548;
  int _7549;
  float _7551;
  float _7552;
  float _7553;
  float _7554;
  float _7556;
  float _7557;
  float _7558;
  float _7559;
  float _7561;
  float _7562;
  float _7563;
  float _7564;
  float _7566;
  float _7567;
  float _7568;
  float _7570;
  float _7571;
  float _7572;
  float _7573;
  float _7579;
  float _7603;
  float _7604;
  float _7612;
  float _7617;
  float _7621;
  float _7622;
  bool _7623;
  bool _7624;
  float _7628;
  float _7634;
  float _7637;
  float _7639;
  bool _7642;
  bool _7643;
  bool _7644;
  bool _7645;
  float _7655;
  float _7656;
  float _7667;
  float _7669;
  float _7670;
  float _7671;
  float _7676;
  float _7685;
  float _7688;
  float _7689;
  float _7690;
  float _7701;
  float _7703;
  float _7707;
  float _7714;
  float _7715;
  float _7716;
  float _7719;
  float _7722;
  float _7739;
  float _7740;
  float _7741;
  float _7759;
  float _7763;
  float _7786;
  bool _7789;
  bool _7790;
  bool _7791;
  bool _7792;
  float _7824;
  float _7830;
  float _7835;
  float _7843;
  float _7847;
  int _7877;
  float _7885;
  float _7889;
  float _7890;
  float _7904;
  float _7905;
  float _7906;
  float _7907;
  float _7908;
  float _7909;
  float _7910;
  float _7911;
  int _7912;
  float _7917;
  int _7921;
  float _7925;
  float _7926;
  float4 _7934;
  int _7938;
  float _7939;
  float _7940;
  float _7941;
  float _7942;
  float _7946;
  float _7951;
  float _7953;
  float _7955;
  float _7956;
  float _7957;
  float _7958;
  float _7959;
  float _7960;
  float _7961;
  float _7962;
  float _7964;
  float _7970;
  float _7976;
  float _7982;
  float _7984;
  float _7985;
  float _7986;
  float _7990;
  float _7991;
  float _7992;
  float _7994;
  float _7995;
  float _7996;
  float _7997;
  float _7998;
  float _7999;
  float _8000;
  float _8007;
  float _8008;
  float _8011;
  float _8014;
  float _8028;
  float _8030;
  float _8034;
  float _8035;
  float _8037;
  float _8047;
  float _8054;
  float _8059;
  float _8061;
  float _8062;
  float _8067;
  float _8076;
  float _8078;
  float _8079;
  float _8080;
  float _8082;
  float _8086;
  float _8087;
  float _8088;
  float _8096;
  float _8103;
  float _8104;
  float _8105;
  float _8131;
  float _8132;
  float _8139;
  float _8151;
  bool _8152;
  float _8154;
  int _8164;
  bool _8166;
  bool _8169;
  float _8180;
  float _8181;
  float _8182;
  float _8184;
  float _8185;
  float _8186;
  float _8188;
  float _8189;
  float _8190;
  float _8192;
  float _8193;
  float _8194;
  float _8198;
  float _8202;
  float _8206;
  float _8208;
  float _8214;
  float _8218;
  float _8221;
  float _8224;
  float _8229;
  float _8258;
  float _8259;
  float _8260;
  float _8262;
  float _8263;
  float _8264;
  float _8265;
  float _8267;
  float _8268;
  float _8269;
  float _8270;
  int _8272;
  int _8273;
  float _8275;
  float _8276;
  float _8277;
  float _8278;
  float _8280;
  float _8281;
  float _8282;
  float _8283;
  float _8285;
  float _8286;
  float _8287;
  float _8288;
  float _8290;
  float _8291;
  float _8292;
  float _8294;
  float _8295;
  float _8296;
  float _8297;
  float _8303;
  float _8327;
  float _8328;
  float _8336;
  float _8341;
  float _8345;
  float _8346;
  bool _8347;
  bool _8348;
  float _8352;
  float _8358;
  float _8361;
  float _8363;
  bool _8366;
  bool _8367;
  bool _8368;
  bool _8369;
  float _8379;
  float _8380;
  float _8391;
  float _8393;
  float _8394;
  float _8395;
  float _8400;
  float _8409;
  float _8412;
  float _8413;
  float _8414;
  float _8425;
  float _8427;
  float _8431;
  float _8438;
  float _8439;
  float _8440;
  float _8443;
  float _8446;
  float _8463;
  float _8464;
  float _8465;
  float _8483;
  float _8487;
  float _8510;
  bool _8513;
  bool _8514;
  bool _8515;
  bool _8516;
  float _8548;
  float _8554;
  float _8559;
  float _8568;
  float _8572;
  int _8602;
  float _8611;
  float _8612;
  float _8613;
  float _8617;
  float _8622;
  float _8629;
  float _8635;
  float _8641;
  float _8643;
  float _8644;
  float _8645;
  float _8649;
  float _8650;
  float _8651;
  float _8653;
  float _8654;
  float _8655;
  float _8656;
  float _8657;
  float _8658;
  float _8659;
  float _8666;
  float _8667;
  float _8670;
  float _8673;
  float _8687;
  float _8689;
  float _8693;
  float _8694;
  float _8696;
  float _8706;
  float _8713;
  float _8718;
  float _8720;
  float _8721;
  float _8726;
  float _8735;
  float _8737;
  float _8738;
  float _8739;
  float _8741;
  float _8745;
  float _8746;
  float _8747;
  float _8755;
  float _8762;
  float _8763;
  float _8764;
  float _8790;
  float _8791;
  float _8798;
  float _8811;
  bool _8823;
  float _8834;
  float _8835;
  float _8836;
  float _8838;
  float _8839;
  float _8840;
  float _8842;
  float _8843;
  float _8844;
  float _8846;
  float _8847;
  float _8848;
  float _8852;
  float _8856;
  float _8860;
  float _8862;
  float _8868;
  float _8872;
  float _8875;
  float _8878;
  float _8883;
  float _8912;
  float _8913;
  float _8914;
  float _8916;
  float _8917;
  float _8918;
  float _8919;
  float _8921;
  float _8922;
  float _8923;
  float _8924;
  int _8926;
  int _8927;
  float _8929;
  float _8930;
  float _8931;
  float _8932;
  float _8934;
  float _8935;
  float _8936;
  float _8937;
  float _8939;
  float _8940;
  float _8941;
  float _8942;
  float _8944;
  float _8945;
  float _8946;
  float _8948;
  float _8949;
  float _8950;
  float _8951;
  float _8957;
  float _8981;
  float _8982;
  float _8990;
  float _8995;
  float _8999;
  float _9000;
  bool _9001;
  bool _9002;
  float _9006;
  float _9012;
  float _9015;
  float _9017;
  bool _9020;
  bool _9021;
  bool _9022;
  bool _9023;
  float _9033;
  float _9034;
  float _9045;
  float _9047;
  float _9048;
  float _9049;
  float _9054;
  float _9063;
  float _9066;
  float _9067;
  float _9068;
  float _9079;
  float _9081;
  float _9085;
  float _9092;
  float _9093;
  float _9094;
  float _9097;
  float _9100;
  float _9117;
  float _9118;
  float _9119;
  float _9137;
  float _9141;
  float _9164;
  bool _9167;
  bool _9168;
  bool _9169;
  bool _9170;
  float _9202;
  float _9208;
  float _9213;
  float _9222;
  float _9226;
  int _9256;
  float _9271;
  float _9272;
  float _9275;
  float _9283;
  float _9285;
  float _9292;
  float2 _9320;
  float _9324;
  float _9325;
  float _9326;
  float _9341;
  float _9342;
  float _9343;
  float _9344;
  float _9345;
  float _9346;
  int _9350;
  float _9353;
  float _9356;
  float _9358;
  float _9362;
  float _9363;
  float _9365;
  float _9366;
  float _9369;
  float _9374;
  float _9375;
  float _9376;
  float _9378;
  float _9380;
  float _9382;
  float _9385;
  float _9391;
  float _9392;
  float _9393;
  float _9406;
  float _9407;
  float _9408;
  float _9409;
  float _9410;
  float _9411;
  float _9412;
  float _9424;
  float _9428;
  float _9432;
  float _9433;
  float _9447;
  float _9448;
  float _9449;
  float _9452;
  float _9461;
  float _9468;
  float _9469;
  float _9471;
  float _9473;
  float _9481;
  float _9485;
  float _9493;
  float _9494;
  float _9495;
  float _9506;
  float _9515;
  float _9516;
  float _9517;
  float _9533;
  float _9534;
  float _9535;
  float _9536;
  float _9541;
  float _9551;
  float _9608;
  float _9609;
  float _9610;
  float _9612;
  float _9613;
  float _9614;
  float _9616;
  float _9617;
  float _9623;
  float _9624;
  float _9625;
  float _9626;
  float _9629;
  float _9631;
  float _9633;
  float _9634;
  float _9636;
  float _9638;
  float _9644;
  float _9645;
  float _9651;
  float _9676;
  float _9681;
  float4 _9684;
  float4 _9689;
  float _9694;
  float _9696;
  float _9697;
  float _9701;
  float _9716;
  float4 _9721;
  float4 _9726;
  float _9730;
  float _9736;
  float _9737;
  float _9738;
  float _9739;
  float _9742;
  float _9745;
  float _9752;
  float _9758;
  float _9783;
  float _9788;
  float4 _9789;
  float4 _9793;
  float4 _9803;
  float4 _9807;
  float _9820;
  float _9821;
  float _9822;
  float _9823;
  float _9824;
  float _9830;
  float _9831;
  float _9832;
  float _9837;
  float _9838;
  float _9840;
  float _9841;
  float _9842;
  float _9843;
  float _9844;
  float _9865;
  float _9866;
  float _9867;
  float _9868;
  float _9869;
  float _9870;
  float _9913;
  float _9919;
  float _9926;
  float _9931;
  float _9943;
  int _9945;
  float _9957;
  float _9958;
  float _9964;
  float _9966;
  float _9982;
  float _9983;
  float _9984;
  float _10023;
  float _10024;
  float _10026;
  float _10028;
  float _10032;
  float _10033;
  float _10035;
  float _10036;
  float _10037;
  float _10039;
  float _10040;
  float _10041;
  float _10047;
  float _10048;
  float _10049;
  float _10050;
  float _10053;
  float _10055;
  float _10057;
  float _10058;
  float _10060;
  float _10062;
  float _10068;
  float _10069;
  float _10075;
  float _10100;
  float _10105;
  float4 _10108;
  float4 _10113;
  float _10118;
  float _10120;
  float _10121;
  float _10125;
  float _10140;
  float4 _10145;
  float4 _10150;
  float _10154;
  float _10160;
  float _10161;
  float _10162;
  float _10163;
  float _10166;
  float _10169;
  float _10176;
  float _10182;
  float _10207;
  float _10212;
  float4 _10213;
  float4 _10217;
  float4 _10227;
  float4 _10231;
  float _10244;
  float _10245;
  float _10246;
  float _10247;
  float _10248;
  float _10249;
  float _10255;
  float _10256;
  float _10257;
  float _10262;
  float _10263;
  float _10265;
  float _10266;
  float _10267;
  float _10268;
  float _10269;
  float _10290;
  float _10291;
  float _10292;
  float _10293;
  float _10294;
  float _10295;
  float _10338;
  float _10344;
  float _10351;
  float _10356;
  float _10368;
  int _10370;
  float _10382;
  float _10383;
  float _10389;
  float _10390;
  float _10406;
  float _10407;
  float _10408;
  int _10436;
  float _10449;
  float _10450;
  float _10456;
  float _10461;
  float _10462;
  float _10467;
  float _10478;
  float _10479;
  float _10480;
  float _10487;
  float _10488;
  float _10489;
  float _10490;
  float _10491;
  float _10492;
  float _10527;
  float _10530;
  float _10531;
  float _10532;
  float _10534;
  float _10536;
  float _10538;
  float _10539;
  float _10546;
  float _10549;
  float _10550;
  float _10556;
  float _10557;
  float _10558;
  float _10560;
  float _10576;
  float _10578;
  int _10580;
  float _10585;
  float _10588;
  float _10591;
  float _10592;
  float _10593;
  float _10594;
  float _10597;
  float _10620;
  float _10633;
  float _10644;
  float _10646;
  float _10647;
  float _10649;
  float _10659;
  float _10660;
  float _10662;
  float _10663;
  float _10664;
  float _10673;
  float _10676;
  float _10679;
  float _10680;
  float _10686;
  float _10687;
  float _10688;
  float _10690;
  float _10692;
  float _10693;
  float _10712;
  float _10714;
  int _10716;
  float _10720;
  float _10721;
  float _10724;
  float _10725;
  float _10728;
  float _10731;
  float _10734;
  float _10735;
  float _10736;
  float _10737;
  float _10740;
  float _10763;
  float _10776;
  float _10792;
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
    bool __defer_200_9591 = false;
    bool __defer_200_9579 = false;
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
          float _cloudRedFactor = CloudReddeningFactor((_5292 * (_5142 + _5261)), _dawnDuskFactor, false);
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
          float _rndx_cloud_red_2_5441 = CloudReddeningFactor((_5292 * (_5143 + _5261)), _dawnDuskFactor, false);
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
            float _cloudRedFactor3 = CloudReddeningFactor((_5292 * ((_5142 * 0.2f) + _5261)), _dawnDuskFactor, false);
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
          _5662 = ddy_coarse(_5657) * 0.5f;
          _5663 = ddy_coarse(_5658) * 0.5f;
          _5666 = ddx_coarse(_5657) * 0.5f;
          _5667 = ddx_coarse(_5658) * 0.5f;
          _5668 = mad(-0.57735026f, _5658, _5657);
          _5669 = mad(1.1547005f, _5658, 0.0f);
          _5670 = floor(_5668);
          _5671 = floor(_5669);
          _5672 = frac(_5668);
          _5673 = frac(_5669);
          _5675 = (1.0f - _5672) - _5673;
          _5677 = select((_5675 > -0.0f), 0.0f, 1.0f);
          _5679 = (_5677 * 2.0f) + -1.0f;
          _5686 = _5677 + _5670;
          _5691 = frac(_5686 * 0.1031f);
          _5692 = frac((_5677 + _5671) * 0.103f);
          _5693 = frac(_5686 * 0.0973f);
          _5694 = _5692 + 33.33f;
          _5695 = _5693 + 33.33f;
          _5696 = _5691 + 33.33f;
          _5697 = dot(float3(_5691, _5692, _5693), float3(_5694, _5695, _5696));
          _5698 = _5697 + _5691;
          _5699 = _5697 + _5692;
          _5700 = _5697 + _5693;
          _5711 = __3__36__0__0__g_texCirrus.SampleGrad(__0__95__0__0__g_samplerAnisotropicWrap, float2((frac((_5698 + _5699) * _5700) + _5657), (frac((_5698 + _5700) * _5699) + _5658)), float2(_5666, _5667), float2(_5662, _5663), int2(0, 0));
          _5719 = frac(((_5671 + 1.0f) - _5677) * 0.103f);
          _5721 = dot(float3(_5691, _5719, _5693), float3((_5719 + 33.33f), _5695, _5696));
          _5722 = _5721 + _5691;
          _5723 = _5721 + _5719;
          _5724 = _5721 + _5693;
          _5733 = __3__36__0__0__g_texCirrus.SampleGrad(__0__95__0__0__g_samplerAnisotropicWrap, float2((frac((_5722 + _5723) * _5724) + _5657), (frac((_5722 + _5724) * _5723) + _5658)), float2(_5666, _5667), float2(_5662, _5663), int2(0, 0));
          _5739 = (1.0f - _5677) + _5670;
          _5742 = frac(_5739 * 0.1031f);
          _5743 = frac(_5739 * 0.0973f);
          _5746 = dot(float3(_5742, _5692, _5743), float3(_5694, (_5743 + 33.33f), (_5742 + 33.33f)));
          _5747 = _5746 + _5742;
          _5748 = _5746 + _5692;
          _5749 = _5746 + _5743;
          _5758 = __3__36__0__0__g_texCirrus.SampleGrad(__0__95__0__0__g_samplerAnisotropicWrap, float2((frac((_5747 + _5748) * _5749) + _5657), (frac((_5747 + _5749) * _5748) + _5658)), float2(_5666, _5667), float2(_5662, _5663), int2(0, 0));
          _5772 = exp2(log2(max((-0.0f - (_5675 * _5679)), 0.0f)) * 7.0f);
          _5773 = exp2(log2(max((_5677 - (_5679 * _5673)), 0.0f)) * 7.0f);
          _5774 = exp2(log2(max((_5677 - (_5679 * _5672)), 0.0f)) * 7.0f);
          _5784 = _5772 * (((_5711.x + -1.0f) * 0.6f) + 1.0f);
          _5785 = _5773 * (((_5733.x + -1.0f) * 0.6f) + 1.0f);
          _5786 = _5774 * (((_5758.x + -1.0f) * 0.6f) + 1.0f);
          _5796 = _5772 * (((_5711.y + -1.0f) * 0.6f) + 1.0f);
          _5797 = _5773 * (((_5733.y + -1.0f) * 0.6f) + 1.0f);
          _5798 = _5774 * (((_5758.y + -1.0f) * 0.6f) + 1.0f);
          _5808 = _5772 * (((_5711.z + -1.0f) * 0.6f) + 1.0f);
          _5809 = _5773 * (((_5733.z + -1.0f) * 0.6f) + 1.0f);
          _5810 = _5774 * (((_5758.z + -1.0f) * 0.6f) + 1.0f);
          _5812 = max(dot(float3(_5784, _5785, _5786), float3(1.0f, 1.0f, 1.0f)), 1e-06f);
          _5817 = max(dot(float3(_5796, _5797, _5798), float3(1.0f, 1.0f, 1.0f)), 1e-06f);
          _5822 = max(dot(float3(_5808, _5809, _5810), float3(1.0f, 1.0f, 1.0f)), 1e-06f);
          _5827 = max(dot(float3(_5772, _5773, _5774), float3(1.0f, 1.0f, 1.0f)), 1e-06f);
          _5831 = dot(float3(_5711.x, _5733.x, _5758.x), float3((_5784 / _5812), (_5785 / _5812), (_5786 / _5812)));
          _5832 = dot(float3(_5711.y, _5733.y, _5758.y), float3((_5796 / _5817), (_5797 / _5817), (_5798 / _5817)));
          _5833 = dot(float3(_5711.z, _5733.z, _5758.z), float3((_5808 / _5822), (_5809 / _5822), (_5810 / _5822)));
          _54[0] = _5831;
          _54[1] = _5832;
          _54[2] = _5833;
          _54[3] = dot(float3(_5711.w, _5733.w, _5758.w), float3((_5772 / _5827), (_5773 / _5827), (_5774 / _5827)));
          _5839 = _cloudCirrusDensity;
          _5842 = max(0.01f, ((3.0f - _5839) * 20000.0f));
          _5846 = sqrt((_5644 * _5644) + (_5646 * _5646));
          if (!(_5846 > _5842)) {
            _5854 = (1.0f - cos((1.5707964f / _5842) * _5846));
          } else {
            _5854 = 1.0f;
          }
          _5855 = _5854 * _5839;
          _5856 = _cloudCirrusWeightR;
          _5858 = _cloudCirrusWeightG;
          _5859 = _cloudCirrusWeightB;
          _54[0] = ((_5831 * _5856) * _5855);
          _54[1] = ((_5855 * _5832) * _5858);
          _54[2] = ((_5855 * _5833) * _5859);
          _5884 = ((((sin(mad(_5658, -0.6f, (_5657 * 0.8f)) * 3.03f) * 0.25f) * sin(mad(_5658, 0.8f, (_5657 * 0.6f)) * 3.03f)) + ((sin(_5657 * 1.5f) * 0.5f) * sin(_5658 * 1.5f))) * 1.6000001f) + 1.5f;
          _5887 = (int)(min(max(_5884, 0.0f), 2.0f));
          _5896 = _54[min((uint)(_5887), 3u)];
          _5899 = (((_54[min((uint)(((int)((int)(_5887) + (int)(1)) % (int)(3))), 3u)]) - _5896) * saturate(_5884 - ((float)((int)(_5887))))) + _5896;
          _5900 = _5648 + _159;
          _5901 = _5647 * _5647;
          _5903 = _5649 * _5649;
          _5904 = _5903 + _5901;
          _5906 = sqrt(_5904 + (_5900 * _5900));
          _5907 = _5647 / _5906;
          _5908 = _5900 / _5906;
          _5909 = _5649 / _5906;
          _5910 = _5906 - _5610;
          if (_5910 > 0.0f) {
            _5913 = dot(float3(_5907, _5908, _5909), float3(_132, _133, _134));
            _5915 = _sunDirection.x;
            _5916 = _sunDirection.y;
            _5917 = _sunDirection.z;
            _5920 = _atmosphereThickness;
            _5923 = min(max(_5910, 16.0f), (_5920 + -16.0f));
            _5931 = max(_5923, 0.0f);
            _5938 = (-0.0f - sqrt((_5931 + (_5610 * 2.0f)) * _5931)) / (_5931 + _5610);
            if (_5913 > _5938) {
              _5961 = ((exp2(log2(saturate((_5913 - _5938) / (1.0f - _5938))) * 0.2f) * 0.4921875f) + 0.50390625f);
            } else {
              _5961 = ((exp2(log2(saturate((_5938 - _5913) / (_5938 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
            }
            _5971 = __3__36__0__0__g_texPrecomputedLUTMultiGatherAccum.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(((exp2(log2(saturate((_5923 + -16.0f) / (_5920 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _5961, ((1.0f - exp2(-1.1541561f - (dot(float3(_5907, _5908, _5909), float3(_5915, _5916, _5917)) * 4.039546f))) * 1.0280913f)), 0.0f);
            _5976 = _5971.x;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _5977 = _5971.y;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _5978 = _5971.z;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
          } else {
            _5976 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _5977 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _5978 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
          }
          _5980 = _sunDirection.x;
          _5981 = _sunDirection.y;
          _5982 = _sunDirection.z;
          _5983 = max(_5910, 0.01f);
          _5984 = -0.0f - _5983;
          _5986 = _rayleighScaledHeight;
          _5988 = _mieScaledHeight;
          _5993 = exp2((_5984 / _5986) * 1.442695f);
          _5994 = exp2((_5984 / _5988) * 1.442695f);
          _5996 = _viewPos.x;
          _5997 = _viewPos.z;
          _5998 = _5647 - _5996;
          _5999 = _5649 - _5997;
          _6002 = (_5998 * _5998) + (_5999 * _5999);
          _6003 = sqrt(_6002);
          _6005 = _cloudAltitude;
          _6009 = max(((_6003 * _6003) + -400000.0f), 0.0f) * 1e-06f;
          _6010 = _6005 - _6009;
          _6012 = _cloudAlpha;
          _6014 = _cloudDetailScale;
          _6015 = _6014 * 0.004f;
          _6016 = _cloudDetailRatio;
          _6017 = _cloudBaseScale;
          _6018 = _6017 * 0.0004f;
          _6019 = _cloudBaseContrast;
          _6021 = _cloudThickness;
          _6022 = _5648 + _5610;
          _6029 = (((-0.0f - _5610) - _6010) + sqrt(_5904 + (_6022 * _6022))) / _6021;
          if (!or((_6029 < 0.0f), (_6029 > 1.0f))) {
            _6036 = _cloudBaseDensity;
            _6041 = _cloudSeed;
            _6043 = _time.x;
            _6044 = _cloudFlow;
            _6045 = _cloudScrollMultiplier;
            _6049 = (((_6044 * 0.001f) * _6045) * _6043) + _6041;
            _6050 = _5648 - _6010;
            _6051 = _6018 * _5647;
            _6053 = _6018 * _5649;
            _6054 = (_6018 * _6050) - _6049;
            _6055 = _6017 * -0.0019999999f;
            _6056 = _6055 * _5653;
            _6057 = _6055 * _5654;
            _6064 = _6018 * _5653;
            _6065 = _6018 * _5654;
            _6068 = (_6064 * -0.9863413f) - (_6065 * 0.3600427f);
            _6071 = (_6064 * 0.3600427f) - (_6065 * 0.9863413f);
            _6085 = 1.0f - sqrt(saturate((1.0f - _6029) * 1.4285715f));
            _6087 = saturate(_6029 * 10.0f);  // [sem: expr_sat]
            _6091 = max((_6085 * 0.5f), ((_6085 * _6085) * _6085));
            _6092 = (_6019 * 10.0f) + 1.0f;
            _6093 = (saturate((_6036 * 0.5f) + 0.175f) * 3.0f) + -1.55f;
            _6103 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_6051 * 0.7f) + 0.37f) + _6068), (_6054 + 0.29f), (((_6053 * 0.7f) + 0.71f) + _6071)), 0.0f)).x) + -0.5f) + (_6093 / _6092)) * ((_6019 * 12.857142f) + 1.2857143f)) - _6091) * _6087;
            _6110 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_6056 + _6051), _6054, (_6057 + _6053)), 0.0f)).x) + -0.5f) * _6092) + _6093) - _6091) * _6087;
            if (!and((_6103 <= 0.0f), (_6110 <= 0.0f))) {
              _6115 = _6015 * _5647;
              _6117 = _6015 * _5649;
              _6118 = _6015 / _6018;
              _6123 = (_6015 * _6050) - (_6118 * _6049);
              _6132 = saturate(max((_6003 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
              _6134 = 1.884f - (_6132 * 1.413f);
              _6135 = _6134 * _6015;
              _6136 = _6135 * _5647;
              _6138 = _6135 * _5649;
              _6142 = -1.2355001f - (_6132 * 0.7065f);
              _6143 = _6064 * _6142;
              _6144 = _6065 * _6142;
              _6152 = (_6135 * _6050) - ((_6049 * 4.355f) * _6118);
              _6159 = (saturate(_6029 * 4.0f) * 0.8f) + 0.2f;
              _6160 = _6068 * 1.4285715f;
              _6161 = _6071 * 1.4285715f;
              [branch]
              if (_6103 > 0.0f) {
                _6184 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_6118 * _6160) + _6115), _6123, ((_6118 * _6161) + _6117)), 0.0f)).x)) * _6159) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_6143 + (_6134 * _6160)) * _6118) + _6136), _6152, (((_6144 + (_6134 * _6161)) * _6118) + _6138)), 0.0f)).x));
              } else {
                _6184 = 0.0f;
              }
              _6185 = _6184 * _6016;
              _6192 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_6118 * _6056) + _6115), _6123, ((_6118 * _6057) + _6117)), 0.0f)).x)) * _6016) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_6143 + (_6134 * _6056)) * _6118) + _6136), _6152, (((_6144 + (_6134 * _6057)) * _6118) + _6138)), 0.0f)).x)) * _6159;
              _6203 = ((1.0f - ((1.0f - saturate((_6110 - _6192) / (1.0f - _6192))) * (1.0f - saturate((_6103 - _6185) / (1.0f - _6185))))) * _6012);
            } else {
              _6203 = 0.0f;
            }
          } else {
            _6203 = 0.0f;
          }
          _6204 = _cloudFadeRange;
          if (_6204 > 1e-05f) {
            _6207 = _cloudNear;
            _6215 = saturate((((1.0f - _6207) * _6003) / max(1e-05f, _6204)) + _6207);  // [sem: expr_sat]
          } else {
            _6215 = 1.0f;  // [sem: expr_sat]
          }
          _6218 = _cloudDensityVolumeInfo.x;
          _6220 = select(((uint)_6218 < (uint)17), _6218, 0);
          if (!or((_473 == 0), (_6220 == 0))) {
            _6225 = _cloudDensityVolumeInfo.y;
            _6227 = ((_6225 & 32) != 0);
            _6229 = 0.0f;
            _6230 = 0;
            while(true) {
              if ((uint)_6230 < (uint)_6220) {
                if (!((((int)((uint)(1) << _6230)) & _473) == 0)) {
                  _6239 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6230]._relativeWorldToLocal)[0].x;
                  _6240 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6230]._relativeWorldToLocal)[1].x;
                  _6241 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6230]._relativeWorldToLocal)[2].x;
                  _6243 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6230]._relativeWorldToLocal)[0].y;
                  _6244 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6230]._relativeWorldToLocal)[1].y;
                  _6245 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6230]._relativeWorldToLocal)[2].y;
                  _6247 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6230]._relativeWorldToLocal)[0].z;
                  _6248 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6230]._relativeWorldToLocal)[1].z;
                  _6249 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6230]._relativeWorldToLocal)[2].z;
                  _6251 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6230]._relativeWorldToLocal)[0].w;
                  _6252 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6230]._relativeWorldToLocal)[1].w;
                  _6253 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6230]._relativeWorldToLocal)[2].w;
                  _6257 = mad(_6247, _5649, mad(_6243, _5648, (_6239 * _5647))) + _6251;
                  _6261 = mad(_6248, _5649, mad(_6244, _5648, (_6240 * _5647))) + _6252;
                  _6265 = mad(_6249, _5649, mad(_6245, _5648, (_6241 * _5647))) + _6253;
                  _6267 = abs(_6261);
                  _6273 = max((abs(_6257) + -0.5f), max((_6267 + -0.5f), (abs(_6265) + -0.5f)));
                  if (!(_6273 >= 0.0f)) {
                    _6277 = __3__37__0__0__g_cloudDensityVolumes[_6230]._shapeParameter.y;
                    _6280 = max((saturate(_6277) * 0.5f), 0.0001f);
                    _6283 = saturate((_6280 + _6273) / _6280);  // [sem: expr_sat]
                    _6288 = 1.0f - ((_6283 * _6283) * (3.0f - (_6283 * 2.0f)));
                    if (!(_6288 <= 0.0f)) {
                      bool __defer_6290_6316 = false;
                      if (!(_6227) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_6257 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_6261 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_6265 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_6230)) << 3))), 0))).x) > 0.5f)) {
                        __defer_6290_6316 = true;
                      } else {
                        _6658 = _6229;
                      }
                      if (__defer_6290_6316) {
                        _6317 = __3__37__0__0__g_cloudDensityVolumes[_6230]._shapeParameter.x;
                        _6318 = __3__37__0__0__g_cloudDensityVolumes[_6230]._shapeParameter.z;
                        _6319 = __3__37__0__0__g_cloudDensityVolumes[_6230]._shapeParameter.w;
                        _6321 = __3__37__0__0__g_cloudDensityVolumes[_6230]._macroNoiseParameter.x;
                        _6322 = __3__37__0__0__g_cloudDensityVolumes[_6230]._macroNoiseParameter.y;
                        _6323 = __3__37__0__0__g_cloudDensityVolumes[_6230]._macroNoiseParameter.z;
                        _6324 = __3__37__0__0__g_cloudDensityVolumes[_6230]._macroNoiseParameter.w;
                        _6326 = __3__37__0__0__g_cloudDensityVolumes[_6230]._detailNoiseParameter.x;
                        _6327 = __3__37__0__0__g_cloudDensityVolumes[_6230]._detailNoiseParameter.y;
                        _6328 = __3__37__0__0__g_cloudDensityVolumes[_6230]._detailNoiseParameter.z;
                        _6329 = __3__37__0__0__g_cloudDensityVolumes[_6230]._detailNoiseParameter.w;
                        _6331 = __3__37__0__0__g_cloudDensityVolumes[_6230]._modeParameter.x;
                        _6332 = __3__37__0__0__g_cloudDensityVolumes[_6230]._modeParameter.y;
                        _6334 = __3__37__0__0__g_cloudDensityVolumes[_6230]._vortexParameter.x;
                        _6335 = __3__37__0__0__g_cloudDensityVolumes[_6230]._vortexParameter.y;
                        _6336 = __3__37__0__0__g_cloudDensityVolumes[_6230]._vortexParameter.z;
                        _6337 = __3__37__0__0__g_cloudDensityVolumes[_6230]._vortexParameter.w;
                        _6339 = __3__37__0__0__g_cloudDensityVolumes[_6230]._spiralParameter.x;
                        _6340 = __3__37__0__0__g_cloudDensityVolumes[_6230]._spiralParameter.y;
                        _6341 = __3__37__0__0__g_cloudDensityVolumes[_6230]._spiralParameter.z;
                        _6342 = __3__37__0__0__g_cloudDensityVolumes[_6230]._spiralParameter.w;
                        _6344 = __3__37__0__0__g_cloudDensityVolumes[_6230]._animationParameter.x;
                        _6345 = __3__37__0__0__g_cloudDensityVolumes[_6230]._animationParameter.y;
                        _6346 = __3__37__0__0__g_cloudDensityVolumes[_6230]._animationParameter.z;
                        _6347 = __3__37__0__0__g_cloudDensityVolumes[_6230]._animationParameter.w;
                        _6349 = __3__37__0__0__g_cloudDensityVolumes[_6230]._flowParameter.x;
                        _6350 = __3__37__0__0__g_cloudDensityVolumes[_6230]._flowParameter.y;
                        _6351 = __3__37__0__0__g_cloudDensityVolumes[_6230]._flowParameter.z;
                        _6353 = __3__37__0__0__g_cloudDensityVolumes[_6230]._tornadoParameter.x;
                        _6354 = __3__37__0__0__g_cloudDensityVolumes[_6230]._tornadoParameter.y;
                        _6355 = __3__37__0__0__g_cloudDensityVolumes[_6230]._tornadoParameter.z;
                        _6356 = __3__37__0__0__g_cloudDensityVolumes[_6230]._tornadoParameter.w;
                        bool __defer_6316_6393 = false;
                        if (_6227) {
                          __defer_6316_6393 = true;
                        } else {
                          _6362 = (max(_6322, 0.0f) * 0.5f) + (max(_6319, 0.0001f) - _6318);
                          if (_6331 == 1) {
                            _6384 = (((_6362 + 1.001f) + max(_6344, 0.0f)) + (max(_6337, 0.0f) * 0.5f));
                            _6385 = (1.0f / max(max(_6340, _6341), 0.0001f));
                          } else {
                            if (_6331 == 2) {
                              _6384 = ((_6362 + 0.001f) + max(max(_6353, _6354), 0.0001f));
                              _6385 = 0.0f;
                            } else {
                              _6384 = (_6362 + 1.001f);
                              _6385 = 1.0f;
                            }
                          }
                          _6386 = _6384 * 0.5f;
                          _6387 = _6385 * _6261;
                          if (_6386 > 0.0f) {
                            if (dot(float3(_6257, _6387, _6265), float3(_6257, _6387, _6265)) < (_6386 * _6386)) {
                              __defer_6316_6393 = true;
                            } else {
                              _6658 = _6229;
                            }
                          } else {
                            _6658 = _6229;
                          }
                        }
                        if (__defer_6316_6393) {
                          _6395 = _time.x;
                          _6400 = sqrt((_6265 * _6265) + (_6257 * _6257)) * 2.0f;
                          _6404 = saturate(1.0f - (_6400 / max(_6335, 0.0001f)));  // [sem: expr_sat]
                          _6405 = _6395 * _6347;
                          _6406 = (_6331 == 1);
                          _6407 = (_6331 == 2);
                          bool __defer_6393_6517 = false;
                          bool __defer_6393_6506 = false;
                          if (_6406) {
                            _6484 = exp2(log2(_6404) * max(_6342, 0.0001f));
                            _6486 = max(_6341, 0.0001f);
                            _6490 = _6261 / (((max(_6340, 0.0001f) - _6486) * _6484) + _6486);
                            _6497 = (((_6404 * _6404) * _6334) * ((_6400 * _6336) + _6261)) - (_6404 * _6405);
                            _6498 = sin(_6497);
                            _6499 = cos(_6497);
                            _6502 = (_6499 * _6257) - (_6498 * _6265);
                            _6505 = (_6499 * _6265) + (_6498 * _6257);
                            if (_6407) {
                              _6507 = 0.0f;
                              _6508 = 1.0f;
                              _6509 = _6484;
                              _6510 = _6404;
                              _6511 = _6502;
                              _6512 = _6490;
                              _6513 = _6505;
                              __defer_6393_6506 = true;
                            } else {
                              _6518 = _6484;
                              _6519 = _6502;
                              _6520 = _6490;
                              _6521 = _6505;
                              __defer_6393_6517 = true;
                            }
                          } else {
                            if (_6407) {
                              _6411 = saturate(_6261 + 0.5f);  // [sem: expr_sat]
                              _6417 = max(_6353, 0.0001f);
                              _6420 = ((max(_6354, 0.0001f) - _6417) * exp2(log2(_6411) * max(_6355, 0.0001f))) + _6417;
                              _6422 = atan(_6265 / _6257);
                              _6425 = (_6257 < 0.0f);
                              _6426 = (_6257 == 0.0f);
                              _6427 = (_6265 >= 0.0f);
                              _6428 = (_6265 < 0.0f);
                              _6438 = max(((float)((uint)((uint)(_6332)))), 1.0f);
                              _6439 = _6411 * _6336;
                              _6450 = _6420 * _6329;
                              _6452 = max((_6420 - _6450), 0.0f);
                              _6453 = _6400 - _6452;
                              _6454 = _6452 * (acos(min(max(cos(((((_6439 * -6.2831855f) - _6405) + select(and(_6426, _6427), 1.5707964f, select(and(_6426, _6428), -1.5707964f, select(and(_6425, _6428), (_6422 + -3.1415927f), select(and(_6425, _6427), (_6422 + 3.1415927f), _6422))))) * _6438) + _6339), -1.0f), 1.0f)) / _6438);
                              _6459 = _6400 - _6420;
                              _6468 = saturate(1.0f - (_6400 / _6420));  // [sem: expr_sat]
                              _6471 = ((_6468 + _6439) * _6334) - _6405;
                              _6472 = sin(_6471);
                              _6473 = cos(_6471);
                              _6507 = ((saturate(_6337) * (((-0.0f - _6459) - _6450) + sqrt((_6453 * _6453) + (_6454 * _6454)))) + _6459);
                              _6508 = _6420;
                              _6509 = 0.0f;
                              _6510 = _6468;
                              _6511 = ((_6473 * _6257) - (_6472 * _6265));
                              _6512 = _6261;
                              _6513 = ((_6473 * _6265) + (_6472 * _6257));
                              __defer_6393_6506 = true;
                            } else {
                              _6518 = 0.0f;
                              _6519 = _6257;
                              _6520 = _6261;
                              _6521 = _6265;
                              __defer_6393_6517 = true;
                            }
                          }
                          if (__defer_6393_6506) {
                            _6533 = _6508;
                            _6534 = _6509;
                            _6535 = _6510;
                            _6536 = _6511;
                            _6537 = _6512;
                            _6538 = _6513;
                            _6539 = max(_6507, ((_6267 * 2.0f) + -1.0f));
                          }
                          if (__defer_6393_6517) {
                            _6522 = _6519 * 2.0f;
                            _6523 = _6520 * 2.0f;
                            _6524 = _6521 * 2.0f;
                            _6533 = 1.0f;
                            _6534 = _6518;
                            _6535 = _6404;
                            _6536 = _6519;
                            _6537 = _6520;
                            _6538 = _6521;
                            _6539 = (sqrt(((_6523 * _6523) + (_6522 * _6522)) + (_6524 * _6524)) + -1.0f);
                          }
                          if (_6322 > 0.0f) {
                            _6542 = _6395 * _6345;
                            _6546 = max(_6321, 0.0001f);
                            _6564 = (_6539 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_6542 * _6349) + _6323) + (_6546 * _6536)), (((_6542 * _6350) + _6324) + (_6546 * _6537)), (((_6542 * _6351) + _6328) + (_6546 * _6538))), 0.0f)).x) + -0.5f) * _6322));
                          } else {
                            _6564 = _6539;
                          }
                          if (and(_6406, (_6337 > 0.0f))) {
                            _6569 = atan(_6265 / _6257);
                            _6572 = (_6257 < 0.0f);
                            _6573 = (_6257 == 0.0f);
                            _6574 = (_6265 >= 0.0f);
                            _6575 = (_6265 < 0.0f);
                            _6597 = (_6564 - (((_6337 * 0.5f) * _6535) * cos(((((_6400 * _6336) - _6405) + select(and(_6573, _6574), 1.5707964f, select(and(_6573, _6575), -1.5707964f, select(and(_6572, _6575), (_6569 + -3.1415927f), select(and(_6572, _6574), (_6569 + 3.1415927f), _6569))))) * max(((float)((uint)((uint)(_6332)))), 1.0f)) + _6339)));
                          } else {
                            _6597 = _6564;
                          }
                          if (and(_6407, (_6356 > 0.0f))) {
                            _6605 = max(_6597, ((_6533 * _6356) - _6400));
                          } else {
                            _6605 = _6597;
                          }
                          _6607 = max(_6319, 0.0001f);
                          _6613 = saturate((((_6318 - (_6534 * _6344)) + _6605) + _6607) / (_6607 * 2.0f));  // [sem: expr_sat]
                          _6618 = 1.0f - ((_6613 * _6613) * (3.0f - (_6613 * 2.0f)));
                          if (!or((_6618 >= 1.0f), or((_6327 <= 0.0f), (_6618 <= 0.0f)))) {
                            _6625 = _6395 * _6346;
                            _6629 = max(_6326, 0.0001f);
                            _6653 = saturate(_6618 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_6625 * _6349) + _6323) + (_6629 * _6536)), (((_6625 * _6350) + _6324) + (_6629 * _6537)), (((_6625 * _6351) + _6328) + (_6629 * _6538))), 0.0f)).x) * _6327) * saturate(1.0f - abs((_6618 * 2.0f) + -1.0f))));
                          } else {
                            _6653 = _6618;  // [sem: expr_sat]
                          }
                          _6658 = (((_6288 * _6317) * _6653) + _6229);
                        }
                      }
                    } else {
                      _6658 = _6229;
                    }
                  } else {
                    _6658 = _6229;
                  }
                } else {
                  _6658 = _6229;
                }
                _6659 = (int)(_6230) + (int)(1);
                if ((uint)_6659 < (uint)16) {
                  _6229 = _6658;
                  _6230 = _6659;
                  continue;
                } else {
                  _6662 = _6658;
                }
              } else {
                _6662 = _6229;
              }
              break;
              break;
            }
            _6665 = saturate(_6662);  // [sem: _6662_sat]
          } else {
            _6665 = 0.0f;  // [sem: _6662_sat]
          }
          _6668 = _viewPos.y;
          _6669 = _5648 - _6668;
          _6672 = sqrt(_6002 + (_6669 * _6669));
          _6676 = _heightFogScale;
          _6678 = max(1e-06f, (_6676 * 0.0025f));
          _6679 = _6678 * _5653;
          _6680 = _6678 * _5654;
          _6681 = _6678 * _5647;
          _6682 = _6678 * _5648;
          _6683 = _6678 * _5649;
          _6704 = __3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_6681 * 6.393882f) - (_6679 * 1.871f)), (_6682 * 6.393882f), ((_6683 * 6.393882f) - (_6680 * 1.871f))), 0.0f);
          _6710 = _heightFogNoiseRange_reserved.x;
          _6712 = saturate(1.0f - _6710);  // [sem: expr_sat]
          _6717 = _heightFogBaseline;
          _6720 = _heightFogFalloff;
          _6725 = _heightFogDensity;
          _6729 = (((saturate(_6672 * 0.0078125f) * 2.0f) * exp2((_6720 * -0.14426951f) * max(0.001f, (_5983 - _6717)))) * ((((1.0f - _6712) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_6681 * 0.5127f) - _6679), (_6682 * 0.5127f), ((_6683 * 0.5127f) - _6680)), 0.0f)).x))) * (((0.5f - _6704.x) * saturate((_6672 + -300.0f) * 0.0025f)) + _6704.x)) + _6712)) * _6725;
          _6730 = _5648 - _6005;
          _6732 = (_6730 + _6009) / _6021;
          if (!(_5981 > 0.0f)) {
            _6736 = _moonDirection.y;
            if (!(_5981 > _6736)) {
              _6739 = _moonDirection.x;
              _6740 = _moonDirection.z;
              _6742 = _6739;
              _6743 = _6736;
              _6744 = _6740;
            } else {
              _6742 = _5980;
              _6743 = _5981;
              _6744 = _5982;
            }
          } else {
            _6742 = _5980;
            _6743 = _5981;
            _6744 = _5982;
          }
          _6745 = (_6743 > 0.0f);
          _6754 = ((0.5f - (((float)((int)((int)((int)(uint)(_6745)) - (int)((int)(uint)((int)(_6743 < 0.0f)))))) * 0.5f)) * _6021) + _6010;
          if (_5648 < _6010) {
            _6757 = dot(float3(0.0f, 1.0f, 0.0f), float3(_6742, _6743, _6744));
            _6763 = select((abs(_6757) < 1e-08f), 1e+08f, ((_6754 - dot(float3(0.0f, 1.0f, 0.0f), float3(_5647, _5648, _5649))) / _6757));
            _6769 = ((_6763 * _6742) + _5647);
            _6770 = _6754;
            _6771 = ((_6763 * _6744) + _5649);
          } else {
            _6769 = _5647;
            _6770 = _5648;
            _6771 = _5649;
          }
          _6784 = _cloudScatteringCoefficient;
          _6785 = _distanceScale;
          _6786 = _6784 / _6785;
          _6791 = abs(_6743);
          _6793 = saturate(_6791 * 4.0f);  // [sem: expr_sat]
          _6795 = (_6793 * _6793) * exp2(((_6785 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3((((_6769 - _5996) * 5e-05f) + 0.5f), ((_6770 - _6005) / _6021), (((_6771 - _5997) * 5e-05f) + 0.5f)), 0.0f)).x)) * _6786);
          _6801 = ((1.0f - _6795) * saturate((_6730 - _6021) * 0.1f)) + _6795;
          _6804 = -0.0f - _6786;
          _6805 = (log2(_6801) * 0.6931472f) / _6804;
          _6809 = (log2(max(_6801, 0.5f)) * 0.6931472f) / _6804;
          bool __branch_chain_6768;
          if (and((_6732 >= 0.0f), (_6732 <= 1.0f))) {
            _6816 = 16;
            __branch_chain_6768 = true;
          } else {
            if (_6665 > 0.001f) {
              _6816 = 8;
              __branch_chain_6768 = true;
            } else {
              _9269 = _6805;
              _9270 = _6809;
              __branch_chain_6768 = false;
            }
          }
          if (__branch_chain_6768) {
            if (saturate(_6665 + (_6215 * _6203)) > 0.001f) {
              _6820 = _cloudDensityVolumeInfo.y;
              if (or((!(_6665 > 0.001f)), ((_6816 & _6820) == 0))) {
                _6914 = (_5648 - _6010) / _6021;
                if (and(and((_6914 >= 0.0f), (_6914 <= 1.0f)), (_6791 > 0.001f))) {
                  _6929 = min(300.0f, (((_6010 - _5648) + select(_6745, _6021, 0.0f)) / _6743));
                } else {
                  _6929 = 300.0f;
                }
                if (!((uint)((int)((uint)((uint)(_6218)) + (uint)(-1))) > (uint)15)) {
                  if ((_6820 & 1) == 0) {
                    _7134 = 0.0f;
                    _7135 = 3.4028235e+38f;
                    _7136 = ((int)((uint)((uint)(1) << (_6218 & 31)) + (uint)(-1)));
                  } else {
                    _6941 = 0;
                    _6942 = 3.4028235e+38f;
                    _6943 = 0.0f;
                    _6944 = 0;
                    while(true) {
                      if ((uint)_6941 < (uint)_6218) {
                        _6949 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6941]._relativeWorldToLocal)[0].x;
                        _6950 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6941]._relativeWorldToLocal)[1].x;
                        _6951 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6941]._relativeWorldToLocal)[2].x;
                        _6953 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6941]._relativeWorldToLocal)[0].y;
                        _6954 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6941]._relativeWorldToLocal)[1].y;
                        _6955 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6941]._relativeWorldToLocal)[2].y;
                        _6957 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6941]._relativeWorldToLocal)[0].z;
                        _6958 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6941]._relativeWorldToLocal)[1].z;
                        _6959 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6941]._relativeWorldToLocal)[2].z;
                        _6961 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6941]._relativeWorldToLocal)[0].w;
                        _6962 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6941]._relativeWorldToLocal)[1].w;
                        _6963 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6941]._relativeWorldToLocal)[2].w;
                        _6967 = mad(_6957, _5649, mad(_6953, _5648, (_6949 * _5647))) + _6961;
                        _6971 = mad(_6958, _5649, mad(_6954, _5648, (_6950 * _5647))) + _6962;
                        _6975 = mad(_6959, _5649, mad(_6955, _5648, (_6951 * _5647))) + _6963;
                        _6978 = mad(_6957, _6744, mad(_6953, _6743, (_6949 * _6742)));
                        _6981 = mad(_6958, _6744, mad(_6954, _6743, (_6950 * _6742)));
                        _6984 = mad(_6959, _6744, mad(_6955, _6743, (_6951 * _6742)));
                        _6985 = abs(_6978);
                        bool __defer_6946_6990 = false;
                        if (!(_6985 < 1e-06f) || !(abs(_6967) > 0.5f)) {
                          __defer_6946_6990 = true;
                        } else {
                          _7124 = _6942;
                          _7125 = _6943;
                          _7126 = _6944;
                        }
                        if (__defer_6946_6990) {
                          _6991 = abs(_6981);
                          bool __defer_6990_6996 = false;
                          if (!(_6991 < 1e-06f) || !(abs(_6971) > 0.5f)) {
                            __defer_6990_6996 = true;
                          } else {
                            _7124 = _6942;
                            _7125 = _6943;
                            _7126 = _6944;
                          }
                          if (__defer_6990_6996) {
                            _6997 = abs(_6984);
                            bool __defer_6996_7002 = false;
                            if (!(_6997 < 1e-06f) || !(abs(_6975) > 0.5f)) {
                              __defer_6996_7002 = true;
                            } else {
                              _7124 = _6942;
                              _7125 = _6943;
                              _7126 = _6944;
                            }
                            if (__defer_6996_7002) {
                              _7012 = max(_6985, 1e-06f) * select((_6978 < 0.0f), -1.0f, 1.0f);
                              _7013 = max(_6991, 1e-06f) * select((_6981 < 0.0f), -1.0f, 1.0f);
                              _7014 = max(_6997, 1e-06f) * select((_6984 < 0.0f), -1.0f, 1.0f);
                              _7018 = (-0.5f - _6967) / _7012;
                              _7019 = (-0.5f - _6971) / _7013;
                              _7020 = (-0.5f - _6975) / _7014;
                              _7024 = (0.5f - _6967) / _7012;
                              _7025 = (0.5f - _6971) / _7013;
                              _7026 = (0.5f - _6975) / _7014;
                              _7037 = max(max(max(min(_7018, _7024), min(_7019, _7025)), min(_7020, _7026)), 0.0f);
                              _7038 = min(min(min(max(_7018, _7024), max(_7019, _7025)), max(_7020, _7026)), 3.4028235e+38f);
                              if (!(_7038 < _7037)) {
                                _7042 = __3__37__0__0__g_cloudDensityVolumes[_6941]._shapeParameter.z;
                                _7043 = __3__37__0__0__g_cloudDensityVolumes[_6941]._shapeParameter.w;
                                _7045 = __3__37__0__0__g_cloudDensityVolumes[_6941]._macroNoiseParameter.y;
                                _7047 = __3__37__0__0__g_cloudDensityVolumes[_6941]._modeParameter.x;
                                _7050 = __3__37__0__0__g_cloudDensityVolumes[_6941]._tornadoParameter.x;
                                _7051 = __3__37__0__0__g_cloudDensityVolumes[_6941]._tornadoParameter.y;
                                _7056 = (max(_7045, 0.0f) * 0.5f) + (max(_7043, 0.0001f) - _7042);
                                if (_7047 == 1) {
                                  _7061 = __3__37__0__0__g_cloudDensityVolumes[_6941]._animationParameter.x;
                                  _7062 = __3__37__0__0__g_cloudDensityVolumes[_6941]._spiralParameter.z;
                                  _7063 = __3__37__0__0__g_cloudDensityVolumes[_6941]._spiralParameter.y;
                                  _7065 = __3__37__0__0__g_cloudDensityVolumes[_6941]._vortexParameter.w;
                                  _7084 = (((_7056 + 1.001f) + max(_7061, 0.0f)) + (max(_7065, 0.0f) * 0.5f));
                                  _7085 = (1.0f / max(max(_7063, _7062), 0.0001f));
                                } else {
                                  if (_7047 == 2) {
                                    _7084 = ((_7056 + 0.001f) + max(max(_7050, _7051), 0.0001f));
                                    _7085 = 0.0f;
                                  } else {
                                    _7084 = (_7056 + 1.001f);
                                    _7085 = 1.0f;
                                  }
                                }
                                _7086 = _7084 * 0.5f;
                                if (!(_7086 <= 0.0f)) {
                                  _7089 = _7085 * _6971;
                                  _7090 = _7085 * _6981;
                                  _7091 = dot(float3(_6978, _7090, _6984), float3(_6978, _7090, _6984));
                                  _7094 = dot(float3(_6967, _7089, _6975), float3(_6967, _7089, _6975)) - (_7086 * _7086);
                                  bool __defer_7088_7114 = false;
                                  if (_7091 < 1e-12f) {
                                    _7115 = (_7094 < 0.0f);
                                    _7116 = _7037;
                                    _7117 = _7038;
                                    __defer_7088_7114 = true;
                                  } else {
                                    _7099 = dot(float3(_6967, _7089, _6975), float3(_6978, _7090, _6984));
                                    _7102 = (_7099 * _7099) - (_7094 * _7091);
                                    if (!(_7102 < 0.0f)) {
                                      _7105 = sqrt(_7102);
                                      _7109 = max(_7037, (((-0.0f - _7099) - _7105) / _7091));
                                      _7112 = min(_7038, ((_7105 - _7099) / _7091));
                                      _7115 = (_7112 >= _7109);
                                      _7116 = _7109;
                                      _7117 = _7112;
                                      __defer_7088_7114 = true;
                                    } else {
                                      _7124 = _6942;
                                      _7125 = _6943;
                                      _7126 = _6944;
                                    }
                                  }
                                  if (__defer_7088_7114) {
                                    if (_7115) {
                                      _7124 = min(_6942, _7116);
                                      _7125 = max(_6943, _7117);
                                      _7126 = ((int)(_6944) | (int)((int)((uint)(1) << _6941)));
                                    } else {
                                      _7124 = _6942;
                                      _7125 = _6943;
                                      _7126 = _6944;
                                    }
                                  }
                                } else {
                                  _7124 = _6942;
                                  _7125 = _6943;
                                  _7126 = _6944;
                                }
                              } else {
                                _7124 = _6942;
                                _7125 = _6943;
                                _7126 = _6944;
                              }
                            }
                          }
                        }
                        _7127 = (int)(_6941) + (int)(1);
                        if ((uint)_7127 < (uint)16) {
                          _6941 = _7127;
                          _6942 = _7124;
                          _6943 = _7125;
                          _6944 = _7126;
                          continue;
                        } else {
                          _7130 = _7124;
                          _7131 = _7125;
                          _7132 = _7126;
                        }
                      } else {
                        _7130 = _6942;
                        _7131 = _6943;
                        _7132 = _6944;
                      }
                      _7134 = _7130;
                      _7135 = _7131;
                      _7136 = _7132;
                      break;
                    }
                  }
                } else {
                  _7134 = 3.4028235e+38f;
                  _7135 = 0.0f;
                  _7136 = 0;
                }
                _7137 = _6929 * 0.2f;
                _7141 = _6929 * 0.1f;
                _7148 = _climateTextureOnePixelMeter.x;
                _7149 = _climateTextureOnePixelMeter.y;
                _7161 = 0.0f;
                _7162 = _7137;
                _7163 = (_7137 * _6742);
                _7164 = (_7137 * _6743);
                _7165 = (_7137 * _6744);
                _7166 = _7141;
                _7167 = ((_7141 * _6742) + _5647);
                _7168 = ((_7141 * _6743) + _5648);
                _7169 = ((_7141 * _6744) + _5649);
                _7170 = 0;
                while(true) {
                  _7174 = select(and((_7166 >= _7134), (_7166 <= _7135)), _7136, 0);
                  _7175 = _7168 + _5610;
                  _7179 = (_7169 * _7169) + (_7167 * _7167);
                  _7183 = _earthRadius;
                  _7184 = -0.0f - _7183;
                  _7185 = sqrt(_7179 + (_7175 * _7175)) - _7183;
                  _7187 = _viewPos.x;
                  _7188 = _viewPos.z;
                  _7189 = _7167 - _7187;
                  _7190 = _7169 - _7188;
                  _7194 = sqrt((_7189 * _7189) + (_7190 * _7190));
                  _7196 = _cloudAltitude;
                  _7200 = max(((_7194 * _7194) + -400000.0f), 0.0f) * 1e-06f;
                  _7204 = _cloudThickness;
                  _7205 = ((_7185 - _7196) + _7200) / _7204;
                  _7206 = (_7174 == 0);
                  bool __defer_7160_7902 = false;
                  bool __defer_7160_7219 = false;
                  if (!(_7206) || ((_7206) && (!(or((_7205 < 0.0f), (_7205 > 1.0f)))))) {
                    __defer_7160_7219 = true;
                  } else {
                    bool __branch_chain_7211;
                    if (!and((_7166 > _7135), (_7185 > (_7204 + _7196)))) {
                      _7903 = _7161;
                      __branch_chain_7211 = true;
                    } else {
                      if (!(dot(float3(_7167, _7175, _7169), float3(_6742, _6743, _6744)) >= 0.0f)) {
                        _7903 = _7161;
                        __branch_chain_7211 = true;
                      } else {
                        _7915 = _7161;
                        __branch_chain_7211 = false;
                      }
                    }
                    if (__branch_chain_7211) {
                      __defer_7160_7902 = true;
                    }
                  }
                  if (__defer_7160_7219) {
                    _7220 = _7196 - _7200;
                    _7222 = _cloudAlpha;
                    _7224 = _cloudDetailScale;
                    _7225 = _7224 * 0.004f;
                    _7226 = _cloudDetailRatio;
                    _7227 = _cloudBaseScale;
                    _7228 = _7227 * 0.0004f;
                    _7229 = _cloudBaseContrast;
                    _7230 = _7183 + _7168;
                    _7236 = ((_7184 - _7220) + sqrt(_7179 + (_7230 * _7230))) / _7204;
                    if (!or((_7236 < 0.0f), (_7236 > 1.0f))) {
                      _7243 = _cloudBaseDensity;
                      _7249 = _cloudSeed;
                      _7251 = _time.x;
                      _7252 = _cloudFlow;
                      _7253 = _cloudScrollMultiplier;
                      _7257 = (((_7253 * 0.001f) * _7252) * _7251) + _7249;
                      _7258 = _7168 - _7220;
                      _7259 = _7228 * _7167;
                      _7261 = _7228 * _7169;
                      _7262 = (_7228 * _7258) - _7257;
                      _7264 = _cloudScroll.x;
                      _7265 = _cloudScroll.y;
                      _7266 = _7227 * -0.0019999999f;
                      _7267 = _7264 * _7266;
                      _7268 = _7265 * _7266;
                      _7275 = _7264 * _7228;
                      _7276 = _7265 * _7228;
                      _7279 = (_7275 * -0.9863413f) - (_7276 * 0.3600427f);
                      _7282 = (_7275 * 0.3600427f) - (_7276 * 0.9863413f);
                      _7296 = 1.0f - sqrt(saturate((1.0f - _7236) * 1.4285715f));
                      _7298 = saturate(_7236 * 10.0f);  // [sem: expr_sat]
                      _7302 = max((_7296 * 0.5f), ((_7296 * _7296) * _7296));
                      _7303 = (_7229 * 10.0f) + 1.0f;
                      _7305 = ((((float4)(__3__36__0__0__g_climateTex2.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((((_5647 / _7148) + _662) / _671), (1.0f - (((_5649 / _7149) + _663) / _672))), 0.0f))).x) + -1.55f) + (saturate((_7243 * 0.5f) + 0.175f) * 3.0f);
                      _7315 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7259 * 0.7f) + 0.37f) + _7279), (_7262 + 0.29f), (((_7261 * 0.7f) + 0.71f) + _7282)), 0.0f)).x) + -0.5f) + (_7305 / _7303)) * ((_7229 * 12.857142f) + 1.2857143f)) - _7302) * _7298;
                      _7322 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_7267 + _7259), _7262, (_7268 + _7261)), 0.0f)).x) + -0.5f) * _7303) + _7305) - _7302) * _7298;
                      if (!and((_7315 <= 0.0f), (_7322 <= 0.0f))) {
                        _7327 = _7225 * _7167;
                        _7329 = _7225 * _7169;
                        _7330 = _7225 / _7228;
                        _7335 = (_7225 * _7258) - (_7330 * _7257);
                        _7344 = saturate(max((_7194 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                        _7346 = 1.884f - (_7344 * 1.413f);
                        _7347 = _7346 * _7225;
                        _7348 = _7347 * _7167;
                        _7350 = _7347 * _7169;
                        _7354 = -1.2355001f - (_7344 * 0.7065f);
                        _7355 = _7275 * _7354;
                        _7356 = _7276 * _7354;
                        _7364 = (_7347 * _7258) - ((_7257 * 4.355f) * _7330);
                        _7372 = (saturate(_7236 * 4.0f) * 0.8f) + 0.2f;
                        _7373 = (((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7355 + (_7346 * _7267)) * _7330) + _7348), _7364, (((_7356 + (_7346 * _7268)) * _7330) + _7350)), 0.0f)).x) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_7330 * _7267) + _7327), _7335, ((_7330 * _7268) + _7329)), 0.0f)).x))) * _7372;
                        _7374 = _7279 * 1.4285715f;
                        _7375 = _7282 * 1.4285715f;
                        [branch]
                        if (_7315 > 0.0f) {
                          _7398 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_7330 * _7374) + _7327), _7335, ((_7330 * _7375) + _7329)), 0.0f)).x)) * _7372) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7355 + (_7346 * _7374)) * _7330) + _7348), _7364, (((_7356 + (_7346 * _7375)) * _7330) + _7350)), 0.0f)).x));
                        } else {
                          _7398 = 0.0f;
                        }
                        _7401 = ((_7344 * 0.4f) + 0.1f) * _7226;
                        _7402 = _7398 * _7401;
                        _7407 = _7373 * _7401;
                        _7412 = _7398 * _7226;
                        _7417 = _7373 * _7226;
                        _7433 = ((1.0f - ((1.0f - saturate((_7322 - _7407) / (1.0f - _7407))) * (1.0f - saturate((_7315 - _7402) / (1.0f - _7402))))) * _7222);
                        _7434 = ((1.0f - ((1.0f - saturate((_7322 - _7417) / (1.0f - _7417))) * (1.0f - saturate((_7315 - _7412) / (1.0f - _7412))))) * _7222);
                      } else {
                        _7433 = 0.0f;
                        _7434 = 0.0f;
                      }
                    } else {
                      _7433 = 0.0f;
                      _7434 = 0.0f;
                    }
                    _7436 = _cloudDensityVolumeInfo.x;
                    _7438 = select(((uint)_7436 < (uint)17), _7436, 0);
                    if (!or(_7206, (_7438 == 0))) {
                      _7442 = _cloudDensityVolumeInfo.y;
                      _7444 = ((_7442 & 32) != 0);
                      _7446 = 0.0f;
                      _7447 = 0;
                      while(true) {
                        if ((uint)_7447 < (uint)_7438) {
                          if (!((((int)((uint)(1) << _7447)) & _7174) == 0)) {
                            _7456 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7447]._relativeWorldToLocal)[0].x;
                            _7457 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7447]._relativeWorldToLocal)[1].x;
                            _7458 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7447]._relativeWorldToLocal)[2].x;
                            _7460 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7447]._relativeWorldToLocal)[0].y;
                            _7461 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7447]._relativeWorldToLocal)[1].y;
                            _7462 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7447]._relativeWorldToLocal)[2].y;
                            _7464 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7447]._relativeWorldToLocal)[0].z;
                            _7465 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7447]._relativeWorldToLocal)[1].z;
                            _7466 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7447]._relativeWorldToLocal)[2].z;
                            _7468 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7447]._relativeWorldToLocal)[0].w;
                            _7469 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7447]._relativeWorldToLocal)[1].w;
                            _7470 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7447]._relativeWorldToLocal)[2].w;
                            _7474 = mad(_7464, _7169, mad(_7460, _7168, (_7456 * _7167))) + _7468;
                            _7478 = mad(_7465, _7169, mad(_7461, _7168, (_7457 * _7167))) + _7469;
                            _7482 = mad(_7466, _7169, mad(_7462, _7168, (_7458 * _7167))) + _7470;
                            _7484 = abs(_7478);
                            _7490 = max((abs(_7474) + -0.5f), max((_7484 + -0.5f), (abs(_7482) + -0.5f)));
                            if (!(_7490 >= 0.0f)) {
                              _7494 = __3__37__0__0__g_cloudDensityVolumes[_7447]._shapeParameter.y;
                              _7497 = max((saturate(_7494) * 0.5f), 0.0001f);
                              _7500 = saturate((_7497 + _7490) / _7497);  // [sem: expr_sat]
                              _7505 = 1.0f - ((_7500 * _7500) * (3.0f - (_7500 * 2.0f)));
                              if (!(_7505 <= 0.0f)) {
                                bool __defer_7507_7533 = false;
                                if (!(_7444) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_7474 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_7478 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_7482 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_7447)) << 3))), 0))).x) > 0.5f)) {
                                  __defer_7507_7533 = true;
                                } else {
                                  _7876 = _7446;
                                }
                                if (__defer_7507_7533) {
                                  _7534 = __3__37__0__0__g_cloudDensityVolumes[_7447]._shapeParameter.x;
                                  _7535 = __3__37__0__0__g_cloudDensityVolumes[_7447]._shapeParameter.z;
                                  _7536 = __3__37__0__0__g_cloudDensityVolumes[_7447]._shapeParameter.w;
                                  _7538 = __3__37__0__0__g_cloudDensityVolumes[_7447]._macroNoiseParameter.x;
                                  _7539 = __3__37__0__0__g_cloudDensityVolumes[_7447]._macroNoiseParameter.y;
                                  _7540 = __3__37__0__0__g_cloudDensityVolumes[_7447]._macroNoiseParameter.z;
                                  _7541 = __3__37__0__0__g_cloudDensityVolumes[_7447]._macroNoiseParameter.w;
                                  _7543 = __3__37__0__0__g_cloudDensityVolumes[_7447]._detailNoiseParameter.x;
                                  _7544 = __3__37__0__0__g_cloudDensityVolumes[_7447]._detailNoiseParameter.y;
                                  _7545 = __3__37__0__0__g_cloudDensityVolumes[_7447]._detailNoiseParameter.z;
                                  _7546 = __3__37__0__0__g_cloudDensityVolumes[_7447]._detailNoiseParameter.w;
                                  _7548 = __3__37__0__0__g_cloudDensityVolumes[_7447]._modeParameter.x;
                                  _7549 = __3__37__0__0__g_cloudDensityVolumes[_7447]._modeParameter.y;
                                  _7551 = __3__37__0__0__g_cloudDensityVolumes[_7447]._vortexParameter.x;
                                  _7552 = __3__37__0__0__g_cloudDensityVolumes[_7447]._vortexParameter.y;
                                  _7553 = __3__37__0__0__g_cloudDensityVolumes[_7447]._vortexParameter.z;
                                  _7554 = __3__37__0__0__g_cloudDensityVolumes[_7447]._vortexParameter.w;
                                  _7556 = __3__37__0__0__g_cloudDensityVolumes[_7447]._spiralParameter.x;
                                  _7557 = __3__37__0__0__g_cloudDensityVolumes[_7447]._spiralParameter.y;
                                  _7558 = __3__37__0__0__g_cloudDensityVolumes[_7447]._spiralParameter.z;
                                  _7559 = __3__37__0__0__g_cloudDensityVolumes[_7447]._spiralParameter.w;
                                  _7561 = __3__37__0__0__g_cloudDensityVolumes[_7447]._animationParameter.x;
                                  _7562 = __3__37__0__0__g_cloudDensityVolumes[_7447]._animationParameter.y;
                                  _7563 = __3__37__0__0__g_cloudDensityVolumes[_7447]._animationParameter.z;
                                  _7564 = __3__37__0__0__g_cloudDensityVolumes[_7447]._animationParameter.w;
                                  _7566 = __3__37__0__0__g_cloudDensityVolumes[_7447]._flowParameter.x;
                                  _7567 = __3__37__0__0__g_cloudDensityVolumes[_7447]._flowParameter.y;
                                  _7568 = __3__37__0__0__g_cloudDensityVolumes[_7447]._flowParameter.z;
                                  _7570 = __3__37__0__0__g_cloudDensityVolumes[_7447]._tornadoParameter.x;
                                  _7571 = __3__37__0__0__g_cloudDensityVolumes[_7447]._tornadoParameter.y;
                                  _7572 = __3__37__0__0__g_cloudDensityVolumes[_7447]._tornadoParameter.z;
                                  _7573 = __3__37__0__0__g_cloudDensityVolumes[_7447]._tornadoParameter.w;
                                  bool __defer_7533_7610 = false;
                                  if (_7444) {
                                    __defer_7533_7610 = true;
                                  } else {
                                    _7579 = (max(_7539, 0.0f) * 0.5f) + (max(_7536, 0.0001f) - _7535);
                                    if (_7548 == 1) {
                                      _7601 = (((_7579 + 1.001f) + max(_7561, 0.0f)) + (max(_7554, 0.0f) * 0.5f));
                                      _7602 = (1.0f / max(max(_7557, _7558), 0.0001f));
                                    } else {
                                      if (_7548 == 2) {
                                        _7601 = ((_7579 + 0.001f) + max(max(_7570, _7571), 0.0001f));
                                        _7602 = 0.0f;
                                      } else {
                                        _7601 = (_7579 + 1.001f);
                                        _7602 = 1.0f;
                                      }
                                    }
                                    _7603 = _7601 * 0.5f;
                                    _7604 = _7602 * _7478;
                                    if (_7603 > 0.0f) {
                                      if (dot(float3(_7474, _7604, _7482), float3(_7474, _7604, _7482)) < (_7603 * _7603)) {
                                        __defer_7533_7610 = true;
                                      } else {
                                        _7876 = _7446;
                                      }
                                    } else {
                                      _7876 = _7446;
                                    }
                                  }
                                  if (__defer_7533_7610) {
                                    _7612 = _time.x;
                                    _7617 = sqrt((_7482 * _7482) + (_7474 * _7474)) * 2.0f;
                                    _7621 = saturate(1.0f - (_7617 / max(_7552, 0.0001f)));  // [sem: expr_sat]
                                    _7622 = _7612 * _7564;
                                    _7623 = (_7548 == 1);
                                    _7624 = (_7548 == 2);
                                    bool __defer_7610_7734 = false;
                                    bool __defer_7610_7723 = false;
                                    if (_7623) {
                                      _7701 = exp2(log2(_7621) * max(_7559, 0.0001f));
                                      _7703 = max(_7558, 0.0001f);
                                      _7707 = _7478 / (((max(_7557, 0.0001f) - _7703) * _7701) + _7703);
                                      _7714 = (((_7621 * _7621) * _7551) * ((_7617 * _7553) + _7478)) - (_7621 * _7622);
                                      _7715 = sin(_7714);
                                      _7716 = cos(_7714);
                                      _7719 = (_7716 * _7474) - (_7715 * _7482);
                                      _7722 = (_7716 * _7482) + (_7715 * _7474);
                                      if (_7624) {
                                        _7724 = 0.0f;
                                        _7725 = 1.0f;
                                        _7726 = _7701;
                                        _7727 = _7621;
                                        _7728 = _7719;
                                        _7729 = _7707;
                                        _7730 = _7722;
                                        __defer_7610_7723 = true;
                                      } else {
                                        _7735 = _7701;
                                        _7736 = _7719;
                                        _7737 = _7707;
                                        _7738 = _7722;
                                        __defer_7610_7734 = true;
                                      }
                                    } else {
                                      if (_7624) {
                                        _7628 = saturate(_7478 + 0.5f);  // [sem: expr_sat]
                                        _7634 = max(_7570, 0.0001f);
                                        _7637 = ((max(_7571, 0.0001f) - _7634) * exp2(log2(_7628) * max(_7572, 0.0001f))) + _7634;
                                        _7639 = atan(_7482 / _7474);
                                        _7642 = (_7474 < 0.0f);
                                        _7643 = (_7474 == 0.0f);
                                        _7644 = (_7482 >= 0.0f);
                                        _7645 = (_7482 < 0.0f);
                                        _7655 = max(((float)((uint)((uint)(_7549)))), 1.0f);
                                        _7656 = _7628 * _7553;
                                        _7667 = _7637 * _7546;
                                        _7669 = max((_7637 - _7667), 0.0f);
                                        _7670 = _7617 - _7669;
                                        _7671 = _7669 * (acos(min(max(cos(((((_7656 * -6.2831855f) - _7622) + select(and(_7643, _7644), 1.5707964f, select(and(_7643, _7645), -1.5707964f, select(and(_7642, _7645), (_7639 + -3.1415927f), select(and(_7642, _7644), (_7639 + 3.1415927f), _7639))))) * _7655) + _7556), -1.0f), 1.0f)) / _7655);
                                        _7676 = _7617 - _7637;
                                        _7685 = saturate(1.0f - (_7617 / _7637));  // [sem: expr_sat]
                                        _7688 = ((_7685 + _7656) * _7551) - _7622;
                                        _7689 = sin(_7688);
                                        _7690 = cos(_7688);
                                        _7724 = ((saturate(_7554) * (((-0.0f - _7676) - _7667) + sqrt((_7670 * _7670) + (_7671 * _7671)))) + _7676);
                                        _7725 = _7637;
                                        _7726 = 0.0f;
                                        _7727 = _7685;
                                        _7728 = ((_7690 * _7474) - (_7689 * _7482));
                                        _7729 = _7478;
                                        _7730 = ((_7690 * _7482) + (_7689 * _7474));
                                        __defer_7610_7723 = true;
                                      } else {
                                        _7735 = 0.0f;
                                        _7736 = _7474;
                                        _7737 = _7478;
                                        _7738 = _7482;
                                        __defer_7610_7734 = true;
                                      }
                                    }
                                    if (__defer_7610_7723) {
                                      _7750 = _7725;
                                      _7751 = _7726;
                                      _7752 = _7727;
                                      _7753 = _7728;
                                      _7754 = _7729;
                                      _7755 = _7730;
                                      _7756 = max(_7724, ((_7484 * 2.0f) + -1.0f));
                                    }
                                    if (__defer_7610_7734) {
                                      _7739 = _7736 * 2.0f;
                                      _7740 = _7737 * 2.0f;
                                      _7741 = _7738 * 2.0f;
                                      _7750 = 1.0f;
                                      _7751 = _7735;
                                      _7752 = _7621;
                                      _7753 = _7736;
                                      _7754 = _7737;
                                      _7755 = _7738;
                                      _7756 = (sqrt(((_7740 * _7740) + (_7739 * _7739)) + (_7741 * _7741)) + -1.0f);
                                    }
                                    if (_7539 > 0.0f) {
                                      _7759 = _7612 * _7562;
                                      _7763 = max(_7538, 0.0001f);
                                      _7781 = (_7756 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7759 * _7566) + _7540) + (_7763 * _7753)), (((_7759 * _7567) + _7541) + (_7763 * _7754)), (((_7759 * _7568) + _7545) + (_7763 * _7755))), 0.0f)).x) + -0.5f) * _7539));
                                    } else {
                                      _7781 = _7756;
                                    }
                                    if (and(_7623, (_7554 > 0.0f))) {
                                      _7786 = atan(_7482 / _7474);
                                      _7789 = (_7474 < 0.0f);
                                      _7790 = (_7474 == 0.0f);
                                      _7791 = (_7482 >= 0.0f);
                                      _7792 = (_7482 < 0.0f);
                                      _7814 = (_7781 - (((_7554 * 0.5f) * _7752) * cos(((((_7617 * _7553) - _7622) + select(and(_7790, _7791), 1.5707964f, select(and(_7790, _7792), -1.5707964f, select(and(_7789, _7792), (_7786 + -3.1415927f), select(and(_7789, _7791), (_7786 + 3.1415927f), _7786))))) * max(((float)((uint)((uint)(_7549)))), 1.0f)) + _7556)));
                                    } else {
                                      _7814 = _7781;
                                    }
                                    if (and(_7624, (_7573 > 0.0f))) {
                                      _7822 = max(_7814, ((_7750 * _7573) - _7617));
                                    } else {
                                      _7822 = _7814;
                                    }
                                    _7824 = max(_7536, 0.0001f);
                                    _7830 = saturate((((_7535 - (_7751 * _7561)) + _7822) + _7824) / (_7824 * 2.0f));  // [sem: expr_sat]
                                    _7835 = 1.0f - ((_7830 * _7830) * (3.0f - (_7830 * 2.0f)));
                                    if (!or((_7835 >= 1.0f), or(or(((_6820 & 2) != 0), (_7544 <= 0.0f)), (_7835 <= 0.0f)))) {
                                      _7843 = _7612 * _7563;
                                      _7847 = max(_7543, 0.0001f);
                                      _7871 = saturate(_7835 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7843 * _7566) + _7540) + (_7847 * _7753)), (((_7843 * _7567) + _7541) + (_7847 * _7754)), (((_7843 * _7568) + _7545) + (_7847 * _7755))), 0.0f)).x) * _7544) * saturate(1.0f - abs((_7835 * 2.0f) + -1.0f))));
                                    } else {
                                      _7871 = _7835;  // [sem: expr_sat]
                                    }
                                    _7876 = (((_7505 * _7534) * _7871) + _7446);
                                  }
                                }
                              } else {
                                _7876 = _7446;
                              }
                            } else {
                              _7876 = _7446;
                            }
                          } else {
                            _7876 = _7446;
                          }
                          _7877 = (int)(_7447) + (int)(1);
                          if ((uint)_7877 < (uint)16) {
                            _7446 = _7876;
                            _7447 = _7877;
                            continue;
                          } else {
                            _7880 = _7876;
                          }
                        } else {
                          _7880 = _7446;
                        }
                        break;
                        break;
                      }
                      _7883 = saturate(_7880);  // [sem: _7880_sat]
                    } else {
                      _7883 = 0.0f;  // [sem: _7880_sat]
                    }
                    _7885 = saturate(_7883 + _7433);  // [sem: expr_sat]
                    _7889 = _distanceScale;
                    _7890 = _cloudScatteringCoefficient;
                    _7903 = ((((exp2((((_7161 * -0.0072134747f) * _7162) * _7889) * (_7890 / _7889)) * (saturate(_7883 + _7434) - _7885)) + _7885) * _7162) + _7161);
                    __defer_7160_7902 = true;
                  }
                  if (__defer_7160_7902) {
                    _7904 = _7166 + _7162;
                    _7905 = _7167 + _7163;
                    _7906 = _7168 + _7164;
                    _7907 = _7169 + _7165;
                    _7908 = _7162 * 1.3f;
                    _7909 = _7163 * 1.3f;
                    _7910 = _7164 * 1.3f;
                    _7911 = _7165 * 1.3f;
                    _7912 = (int)(_7170) + (int)(1);
                    if ((uint)_7912 < (uint)6) {
                      _7161 = _7903;
                      _7162 = _7908;
                      _7163 = _7909;
                      _7164 = _7910;
                      _7165 = _7911;
                      _7166 = _7904;
                      _7167 = _7905;
                      _7168 = _7906;
                      _7169 = _7907;
                      _7170 = _7912;
                      continue;
                    } else {
                      _7915 = _7903;
                    }
                  }
                  break;
                  break;
                }
                _7917 = _distanceScale;
                _7921 = _cloudDensityVolumeInfo.y;
                _7925 = _climateTextureOnePixelMeter.x;
                _7926 = _climateTextureOnePixelMeter.y;
                _7934 = __3__36__0__0__g_climateTex2.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((((_5647 / _7925) + _662) / _671), (1.0f - (((_5649 / _7926) + _663) / _672))), 0.0f);
                _7938 = select(((_7921 & 4) != 0), 1, (((uint)((uint)(_7921)) >> 1) & 1));
                _7939 = _5647 + 50.0f;
                _7940 = _5648 + 200.0f;
                _7941 = _7939 - _7187;
                _7942 = _5649 - _7188;
                _7946 = sqrt((_7941 * _7941) + (_7942 * _7942));
                _7951 = _7196 - (max(((_7946 * _7946) + -400000.0f), 0.0f) * 1e-06f);
                _7953 = _cloudAlpha;
                _7955 = _cloudDetailScale;
                _7956 = _7955 * 0.004f;
                _7957 = _cloudDetailRatio;
                _7958 = _cloudBaseScale;
                _7959 = _7958 * 0.0004f;
                _7960 = _cloudBaseContrast;
                _7961 = _7960 * 10.0f;
                _7962 = _7183 + _7940;
                _7964 = _7962 * _7962;
                _7970 = ((_7184 - _7951) + sqrt(((_7939 * _7939) + _5903) + _7964)) / _7204;
                if (!or((_7970 < 0.0f), (_7970 > 1.0f))) {
                  _7976 = _cloudBaseDensity;
                  _7982 = _cloudSeed;
                  _7984 = _time.x;
                  _7985 = _cloudFlow;
                  _7986 = _cloudScrollMultiplier;
                  _7990 = (((_7986 * 0.001f) * _7985) * _7984) + _7982;
                  _7991 = _7940 - _7951;
                  _7992 = _7959 * _7939;
                  _7994 = _7959 * _5649;
                  _7995 = (_7959 * _7991) - _7990;
                  _7996 = _cloudScroll.x;
                  _7997 = _cloudScroll.y;
                  _7998 = _7958 * -0.0019999999f;
                  _7999 = _7998 * _7996;
                  _8000 = _7998 * _7997;
                  _8007 = _7959 * _7996;
                  _8008 = _7959 * _7997;
                  _8011 = (_8007 * -0.9863413f) - (_8008 * 0.3600427f);
                  _8014 = (_8007 * 0.3600427f) - (_8008 * 0.9863413f);
                  _8028 = 1.0f - sqrt(saturate((1.0f - _7970) * 1.4285715f));
                  _8030 = saturate(_7970 * 10.0f);  // [sem: expr_sat]
                  _8034 = max((_8028 * 0.5f), ((_8028 * _8028) * _8028));
                  _8035 = _7961 + 1.0f;
                  _8037 = (_7934.x + -1.55f) + (saturate((_7976 * 0.5f) + 0.175f) * 3.0f);
                  _8047 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7992 * 0.7f) + 0.37f) + _8011), (_7995 + 0.29f), (((_7994 * 0.7f) + 0.71f) + _8014)), 0.0f)).x) + -0.5f) + (_8037 / _8035)) * ((_7960 * 12.857142f) + 1.2857143f)) - _8034) * _8030;
                  _8054 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_7999 + _7992), _7995, (_8000 + _7994)), 0.0f)).x) + -0.5f) * _8035) + _8037) - _8034) * _8030;
                  if (!and((_8047 <= 0.0f), (_8054 <= 0.0f))) {
                    _8059 = _7956 * _7939;
                    _8061 = _7956 * _5649;
                    _8062 = _7956 / _7959;
                    _8067 = (_7956 * _7991) - (_8062 * _7990);
                    _8076 = saturate(max((_7946 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                    _8078 = 1.884f - (_8076 * 1.413f);
                    _8079 = _8078 * _7956;
                    _8080 = _8079 * _7939;
                    _8082 = _8079 * _5649;
                    _8086 = -1.2355001f - (_8076 * 0.7065f);
                    _8087 = _8007 * _8086;
                    _8088 = _8008 * _8086;
                    _8096 = (_8079 * _7991) - ((_7990 * 4.355f) * _8062);
                    _8103 = (saturate(_7970 * 4.0f) * 0.8f) + 0.2f;
                    _8104 = _8011 * 1.4285715f;
                    _8105 = _8014 * 1.4285715f;
                    [branch]
                    if (_8047 > 0.0f) {
                      _8128 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_8062 * _8104) + _8059), _8067, ((_8062 * _8105) + _8061)), 0.0f)).x)) * _8103) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8087 + (_8078 * _8104)) * _8062) + _8080), _8096, (((_8088 + (_8078 * _8105)) * _8062) + _8082)), 0.0f)).x));
                    } else {
                      _8128 = 0.0f;
                    }
                    _8131 = ((_8076 * 0.4f) + 0.1f) * _7957;
                    _8132 = _8128 * _8131;
                    _8139 = ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8087 + (_8078 * _7999)) * _8062) + _8080), _8096, (((_8088 + (_8078 * _8000)) * _8062) + _8082)), 0.0f)).x) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_8062 * _7999) + _8059), _8067, ((_8062 * _8000) + _8061)), 0.0f)).x))) * _8131) * _8103;
                    _8150 = ((1.0f - ((1.0f - saturate((_8054 - _8139) / (1.0f - _8139))) * (1.0f - saturate((_8047 - _8132) / (1.0f - _8132))))) * _7953);
                  } else {
                    _8150 = 0.0f;
                  }
                } else {
                  _8150 = 0.0f;
                }
                _8151 = _cloudFadeRange;
                _8152 = (_8151 > 1e-05f);
                if (_8152) {
                  _8154 = _cloudNear;
                  _8162 = saturate(((_7946 * (1.0f - _8154)) / max(1e-05f, _8151)) + _8154);  // [sem: expr_sat]
                } else {
                  _8162 = 1.0f;  // [sem: expr_sat]
                }
                _8164 = _cloudDensityVolumeInfo.x;
                _8166 = ((uint)((int)((uint)((uint)(_8164)) + (uint)(-1))) > (uint)15);
                if (!_8166) {
                  _8169 = ((_7921 & 32) != 0);
                  _8171 = 0.0f;
                  _8172 = 0;
                  while(true) {
                    if ((uint)_8172 < (uint)_8164) {
                      if (!((uint)(_8172 & 16) > (uint)15)) {
                        _8180 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8172]._relativeWorldToLocal)[0].x;
                        _8181 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8172]._relativeWorldToLocal)[1].x;
                        _8182 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8172]._relativeWorldToLocal)[2].x;
                        _8184 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8172]._relativeWorldToLocal)[0].y;
                        _8185 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8172]._relativeWorldToLocal)[1].y;
                        _8186 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8172]._relativeWorldToLocal)[2].y;
                        _8188 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8172]._relativeWorldToLocal)[0].z;
                        _8189 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8172]._relativeWorldToLocal)[1].z;
                        _8190 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8172]._relativeWorldToLocal)[2].z;
                        _8192 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8172]._relativeWorldToLocal)[0].w;
                        _8193 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8172]._relativeWorldToLocal)[1].w;
                        _8194 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8172]._relativeWorldToLocal)[2].w;
                        _8198 = mad(_8188, _5649, mad(_8184, _7940, (_8180 * _7939))) + _8192;
                        _8202 = mad(_8189, _5649, mad(_8185, _7940, (_8181 * _7939))) + _8193;
                        _8206 = mad(_8190, _5649, mad(_8186, _7940, (_8182 * _7939))) + _8194;
                        _8208 = abs(_8202);
                        _8214 = max((abs(_8198) + -0.5f), max((_8208 + -0.5f), (abs(_8206) + -0.5f)));
                        if (!(_8214 >= 0.0f)) {
                          _8218 = __3__37__0__0__g_cloudDensityVolumes[_8172]._shapeParameter.y;
                          _8221 = max((saturate(_8218) * 0.5f), 0.0001f);
                          _8224 = saturate((_8221 + _8214) / _8221);  // [sem: expr_sat]
                          _8229 = 1.0f - ((_8224 * _8224) * (3.0f - (_8224 * 2.0f)));
                          if (!(_8229 <= 0.0f)) {
                            bool __defer_8231_8257 = false;
                            if (!(_8169) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_8198 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_8202 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_8206 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_8172)) << 3))), 0))).x) > 0.5f)) {
                              __defer_8231_8257 = true;
                            } else {
                              _8601 = _8171;
                            }
                            if (__defer_8231_8257) {
                              _8258 = __3__37__0__0__g_cloudDensityVolumes[_8172]._shapeParameter.x;
                              _8259 = __3__37__0__0__g_cloudDensityVolumes[_8172]._shapeParameter.z;
                              _8260 = __3__37__0__0__g_cloudDensityVolumes[_8172]._shapeParameter.w;
                              _8262 = __3__37__0__0__g_cloudDensityVolumes[_8172]._macroNoiseParameter.x;
                              _8263 = __3__37__0__0__g_cloudDensityVolumes[_8172]._macroNoiseParameter.y;
                              _8264 = __3__37__0__0__g_cloudDensityVolumes[_8172]._macroNoiseParameter.z;
                              _8265 = __3__37__0__0__g_cloudDensityVolumes[_8172]._macroNoiseParameter.w;
                              _8267 = __3__37__0__0__g_cloudDensityVolumes[_8172]._detailNoiseParameter.x;
                              _8268 = __3__37__0__0__g_cloudDensityVolumes[_8172]._detailNoiseParameter.y;
                              _8269 = __3__37__0__0__g_cloudDensityVolumes[_8172]._detailNoiseParameter.z;
                              _8270 = __3__37__0__0__g_cloudDensityVolumes[_8172]._detailNoiseParameter.w;
                              _8272 = __3__37__0__0__g_cloudDensityVolumes[_8172]._modeParameter.x;
                              _8273 = __3__37__0__0__g_cloudDensityVolumes[_8172]._modeParameter.y;
                              _8275 = __3__37__0__0__g_cloudDensityVolumes[_8172]._vortexParameter.x;
                              _8276 = __3__37__0__0__g_cloudDensityVolumes[_8172]._vortexParameter.y;
                              _8277 = __3__37__0__0__g_cloudDensityVolumes[_8172]._vortexParameter.z;
                              _8278 = __3__37__0__0__g_cloudDensityVolumes[_8172]._vortexParameter.w;
                              _8280 = __3__37__0__0__g_cloudDensityVolumes[_8172]._spiralParameter.x;
                              _8281 = __3__37__0__0__g_cloudDensityVolumes[_8172]._spiralParameter.y;
                              _8282 = __3__37__0__0__g_cloudDensityVolumes[_8172]._spiralParameter.z;
                              _8283 = __3__37__0__0__g_cloudDensityVolumes[_8172]._spiralParameter.w;
                              _8285 = __3__37__0__0__g_cloudDensityVolumes[_8172]._animationParameter.x;
                              _8286 = __3__37__0__0__g_cloudDensityVolumes[_8172]._animationParameter.y;
                              _8287 = __3__37__0__0__g_cloudDensityVolumes[_8172]._animationParameter.z;
                              _8288 = __3__37__0__0__g_cloudDensityVolumes[_8172]._animationParameter.w;
                              _8290 = __3__37__0__0__g_cloudDensityVolumes[_8172]._flowParameter.x;
                              _8291 = __3__37__0__0__g_cloudDensityVolumes[_8172]._flowParameter.y;
                              _8292 = __3__37__0__0__g_cloudDensityVolumes[_8172]._flowParameter.z;
                              _8294 = __3__37__0__0__g_cloudDensityVolumes[_8172]._tornadoParameter.x;
                              _8295 = __3__37__0__0__g_cloudDensityVolumes[_8172]._tornadoParameter.y;
                              _8296 = __3__37__0__0__g_cloudDensityVolumes[_8172]._tornadoParameter.z;
                              _8297 = __3__37__0__0__g_cloudDensityVolumes[_8172]._tornadoParameter.w;
                              bool __defer_8257_8334 = false;
                              if (_8169) {
                                __defer_8257_8334 = true;
                              } else {
                                _8303 = (max(_8263, 0.0f) * 0.5f) + (max(_8260, 0.0001f) - _8259);
                                if (_8272 == 1) {
                                  _8325 = (((_8303 + 1.001f) + max(_8285, 0.0f)) + (max(_8278, 0.0f) * 0.5f));
                                  _8326 = (1.0f / max(max(_8281, _8282), 0.0001f));
                                } else {
                                  if (_8272 == 2) {
                                    _8325 = ((_8303 + 0.001f) + max(max(_8294, _8295), 0.0001f));
                                    _8326 = 0.0f;
                                  } else {
                                    _8325 = (_8303 + 1.001f);
                                    _8326 = 1.0f;
                                  }
                                }
                                _8327 = _8325 * 0.5f;
                                _8328 = _8326 * _8202;
                                if (_8327 > 0.0f) {
                                  if (dot(float3(_8198, _8328, _8206), float3(_8198, _8328, _8206)) < (_8327 * _8327)) {
                                    __defer_8257_8334 = true;
                                  } else {
                                    _8601 = _8171;
                                  }
                                } else {
                                  _8601 = _8171;
                                }
                              }
                              if (__defer_8257_8334) {
                                _8336 = _time.x;
                                _8341 = sqrt((_8206 * _8206) + (_8198 * _8198)) * 2.0f;
                                _8345 = saturate(1.0f - (_8341 / max(_8276, 0.0001f)));  // [sem: expr_sat]
                                _8346 = _8336 * _8288;
                                _8347 = (_8272 == 1);
                                _8348 = (_8272 == 2);
                                bool __defer_8334_8458 = false;
                                bool __defer_8334_8447 = false;
                                if (_8347) {
                                  _8425 = exp2(log2(_8345) * max(_8283, 0.0001f));
                                  _8427 = max(_8282, 0.0001f);
                                  _8431 = _8202 / (((max(_8281, 0.0001f) - _8427) * _8425) + _8427);
                                  _8438 = (((_8345 * _8345) * _8275) * ((_8341 * _8277) + _8202)) - (_8345 * _8346);
                                  _8439 = sin(_8438);
                                  _8440 = cos(_8438);
                                  _8443 = (_8440 * _8198) - (_8439 * _8206);
                                  _8446 = (_8440 * _8206) + (_8439 * _8198);
                                  if (_8348) {
                                    _8448 = 0.0f;
                                    _8449 = 1.0f;
                                    _8450 = _8425;
                                    _8451 = _8345;
                                    _8452 = _8443;
                                    _8453 = _8431;
                                    _8454 = _8446;
                                    __defer_8334_8447 = true;
                                  } else {
                                    _8459 = _8425;
                                    _8460 = _8443;
                                    _8461 = _8431;
                                    _8462 = _8446;
                                    __defer_8334_8458 = true;
                                  }
                                } else {
                                  if (_8348) {
                                    _8352 = saturate(_8202 + 0.5f);  // [sem: expr_sat]
                                    _8358 = max(_8294, 0.0001f);
                                    _8361 = ((max(_8295, 0.0001f) - _8358) * exp2(log2(_8352) * max(_8296, 0.0001f))) + _8358;
                                    _8363 = atan(_8206 / _8198);
                                    _8366 = (_8198 < 0.0f);
                                    _8367 = (_8198 == 0.0f);
                                    _8368 = (_8206 >= 0.0f);
                                    _8369 = (_8206 < 0.0f);
                                    _8379 = max(((float)((uint)((uint)(_8273)))), 1.0f);
                                    _8380 = _8352 * _8277;
                                    _8391 = _8361 * _8270;
                                    _8393 = max((_8361 - _8391), 0.0f);
                                    _8394 = _8341 - _8393;
                                    _8395 = _8393 * (acos(min(max(cos(((((_8380 * -6.2831855f) - _8346) + select(and(_8367, _8368), 1.5707964f, select(and(_8367, _8369), -1.5707964f, select(and(_8366, _8369), (_8363 + -3.1415927f), select(and(_8366, _8368), (_8363 + 3.1415927f), _8363))))) * _8379) + _8280), -1.0f), 1.0f)) / _8379);
                                    _8400 = _8341 - _8361;
                                    _8409 = saturate(1.0f - (_8341 / _8361));  // [sem: expr_sat]
                                    _8412 = ((_8409 + _8380) * _8275) - _8346;
                                    _8413 = sin(_8412);
                                    _8414 = cos(_8412);
                                    _8448 = ((saturate(_8278) * (((-0.0f - _8400) - _8391) + sqrt((_8394 * _8394) + (_8395 * _8395)))) + _8400);
                                    _8449 = _8361;
                                    _8450 = 0.0f;
                                    _8451 = _8409;
                                    _8452 = ((_8414 * _8198) - (_8413 * _8206));
                                    _8453 = _8202;
                                    _8454 = ((_8414 * _8206) + (_8413 * _8198));
                                    __defer_8334_8447 = true;
                                  } else {
                                    _8459 = 0.0f;
                                    _8460 = _8198;
                                    _8461 = _8202;
                                    _8462 = _8206;
                                    __defer_8334_8458 = true;
                                  }
                                }
                                if (__defer_8334_8447) {
                                  _8474 = _8449;
                                  _8475 = _8450;
                                  _8476 = _8451;
                                  _8477 = _8452;
                                  _8478 = _8453;
                                  _8479 = _8454;
                                  _8480 = max(_8448, ((_8208 * 2.0f) + -1.0f));
                                }
                                if (__defer_8334_8458) {
                                  _8463 = _8460 * 2.0f;
                                  _8464 = _8461 * 2.0f;
                                  _8465 = _8462 * 2.0f;
                                  _8474 = 1.0f;
                                  _8475 = _8459;
                                  _8476 = _8345;
                                  _8477 = _8460;
                                  _8478 = _8461;
                                  _8479 = _8462;
                                  _8480 = (sqrt(((_8464 * _8464) + (_8463 * _8463)) + (_8465 * _8465)) + -1.0f);
                                }
                                if (_8263 > 0.0f) {
                                  _8483 = _8336 * _8286;
                                  _8487 = max(_8262, 0.0001f);
                                  _8505 = (_8480 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8483 * _8290) + _8264) + (_8487 * _8477)), (((_8483 * _8291) + _8265) + (_8487 * _8478)), (((_8483 * _8292) + _8269) + (_8487 * _8479))), 0.0f)).x) + -0.5f) * _8263));
                                } else {
                                  _8505 = _8480;
                                }
                                if (and(_8347, (_8278 > 0.0f))) {
                                  _8510 = atan(_8206 / _8198);
                                  _8513 = (_8198 < 0.0f);
                                  _8514 = (_8198 == 0.0f);
                                  _8515 = (_8206 >= 0.0f);
                                  _8516 = (_8206 < 0.0f);
                                  _8538 = (_8505 - (((_8278 * 0.5f) * _8476) * cos(((((_8341 * _8277) - _8346) + select(and(_8514, _8515), 1.5707964f, select(and(_8514, _8516), -1.5707964f, select(and(_8513, _8516), (_8510 + -3.1415927f), select(and(_8513, _8515), (_8510 + 3.1415927f), _8510))))) * max(((float)((uint)((uint)(_8273)))), 1.0f)) + _8280)));
                                } else {
                                  _8538 = _8505;
                                }
                                if (and(_8348, (_8297 > 0.0f))) {
                                  _8546 = max(_8538, ((_8474 * _8297) - _8341));
                                } else {
                                  _8546 = _8538;
                                }
                                _8548 = max(_8260, 0.0001f);
                                _8554 = saturate((((_8259 - (_8475 * _8285)) + _8546) + _8548) / (_8548 * 2.0f));  // [sem: expr_sat]
                                _8559 = 1.0f - ((_8554 * _8554) * (3.0f - (_8554 * 2.0f)));
                                if (!or((_8559 >= 1.0f), or(or((_7938 == 1), (_8268 <= 0.0f)), (_8559 <= 0.0f)))) {
                                  _8568 = _8336 * _8287;
                                  _8572 = max(_8267, 0.0001f);
                                  _8596 = saturate(_8559 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8568 * _8290) + _8264) + (_8572 * _8477)), (((_8568 * _8291) + _8265) + (_8572 * _8478)), (((_8568 * _8292) + _8269) + (_8572 * _8479))), 0.0f)).x) * _8268) * saturate(1.0f - abs((_8559 * 2.0f) + -1.0f))));
                                } else {
                                  _8596 = _8559;  // [sem: expr_sat]
                                }
                                _8601 = (((_8229 * _8258) * _8596) + _8171);
                              }
                            }
                          } else {
                            _8601 = _8171;
                          }
                        } else {
                          _8601 = _8171;
                        }
                      } else {
                        _8601 = _8171;
                      }
                      _8602 = (int)(_8172) + (int)(1);
                      if ((uint)_8602 < (uint)16) {
                        _8171 = _8601;
                        _8172 = _8602;
                        continue;
                      } else {
                        _8605 = _8601;
                      }
                    } else {
                      _8605 = _8171;
                    }
                    break;
                    break;
                  }
                  _8608 = saturate(_8605);  // [sem: _8605_sat]
                } else {
                  _8608 = 0.0f;  // [sem: _8605_sat]
                }
                _8611 = _5649 + -50.0f;
                _8612 = _5647 - _7187;
                _8613 = _8611 - _7188;
                _8617 = sqrt((_8612 * _8612) + (_8613 * _8613));
                _8622 = _7196 - (max(((_8617 * _8617) + -400000.0f), 0.0f) * 1e-06f);
                _8629 = ((sqrt(((_8611 * _8611) + _5901) + _7964) - _7183) - _8622) / _7204;
                if (!or((_8629 < 0.0f), (_8629 > 1.0f))) {
                  _8635 = _cloudBaseDensity;
                  _8641 = _cloudSeed;
                  _8643 = _time.x;
                  _8644 = _cloudFlow;
                  _8645 = _cloudScrollMultiplier;
                  _8649 = (((_8645 * 0.001f) * _8644) * _8643) + _8641;
                  _8650 = _7940 - _8622;
                  _8651 = _7959 * _5647;
                  _8653 = _7959 * _8611;
                  _8654 = (_8650 * _7959) - _8649;
                  _8655 = _cloudScroll.x;
                  _8656 = _cloudScroll.y;
                  _8657 = _7958 * -0.0019999999f;
                  _8658 = _8657 * _8655;
                  _8659 = _8657 * _8656;
                  _8666 = _7959 * _8655;
                  _8667 = _7959 * _8656;
                  _8670 = (_8666 * -0.9863413f) - (_8667 * 0.3600427f);
                  _8673 = (_8666 * 0.3600427f) - (_8667 * 0.9863413f);
                  _8687 = 1.0f - sqrt(saturate((1.0f - _8629) * 1.4285715f));
                  _8689 = saturate(_8629 * 10.0f);  // [sem: expr_sat]
                  _8693 = max((_8687 * 0.5f), ((_8687 * _8687) * _8687));
                  _8694 = _7961 + 1.0f;
                  _8696 = (_7934.x + -1.55f) + (saturate((_8635 * 0.5f) + 0.175f) * 3.0f);
                  _8706 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8651 * 0.7f) + 0.37f) + _8670), (_8654 + 0.29f), (((_8653 * 0.7f) + 0.71f) + _8673)), 0.0f)).x) + -0.5f) + (_8696 / _8694)) * ((_7960 * 12.857142f) + 1.2857143f)) - _8693) * _8689;
                  _8713 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_8658 + _8651), _8654, (_8659 + _8653)), 0.0f)).x) + -0.5f) * _8694) + _8696) - _8693) * _8689;
                  if (!and((_8706 <= 0.0f), (_8713 <= 0.0f))) {
                    _8718 = _7956 * _5647;
                    _8720 = _7956 * _8611;
                    _8721 = _7956 / _7959;
                    _8726 = (_8650 * _7956) - (_8721 * _8649);
                    _8735 = saturate(max((_8617 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                    _8737 = 1.884f - (_8735 * 1.413f);
                    _8738 = _8737 * _7956;
                    _8739 = _8738 * _5647;
                    _8741 = _8738 * _8611;
                    _8745 = -1.2355001f - (_8735 * 0.7065f);
                    _8746 = _8666 * _8745;
                    _8747 = _8667 * _8745;
                    _8755 = (_8738 * _8650) - ((_8649 * 4.355f) * _8721);
                    _8762 = (saturate(_8629 * 4.0f) * 0.8f) + 0.2f;
                    _8763 = _8670 * 1.4285715f;
                    _8764 = _8673 * 1.4285715f;
                    [branch]
                    if (_8706 > 0.0f) {
                      _8787 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_8721 * _8763) + _8718), _8726, ((_8721 * _8764) + _8720)), 0.0f)).x)) * _8762) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8746 + (_8737 * _8763)) * _8721) + _8739), _8755, (((_8747 + (_8737 * _8764)) * _8721) + _8741)), 0.0f)).x));
                    } else {
                      _8787 = 0.0f;
                    }
                    _8790 = ((_8735 * 0.4f) + 0.1f) * _7957;
                    _8791 = _8787 * _8790;
                    _8798 = ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8746 + (_8737 * _8658)) * _8721) + _8739), _8755, (((_8747 + (_8737 * _8659)) * _8721) + _8741)), 0.0f)).x) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_8721 * _8658) + _8718), _8726, ((_8721 * _8659) + _8720)), 0.0f)).x))) * _8790) * _8762;
                    _8809 = ((1.0f - ((1.0f - saturate((_8713 - _8798) / (1.0f - _8798))) * (1.0f - saturate((_8706 - _8791) / (1.0f - _8791))))) * _7953);
                  } else {
                    _8809 = 0.0f;
                  }
                } else {
                  _8809 = 0.0f;
                }
                if (_8152) {
                  _8811 = _cloudNear;
                  _8819 = saturate(((_8617 * (1.0f - _8811)) / max(1e-05f, _8151)) + _8811);  // [sem: expr_sat]
                } else {
                  _8819 = 1.0f;  // [sem: expr_sat]
                }
                if (!_8166) {
                  _8823 = ((_7921 & 32) != 0);
                  _8825 = 0;
                  _8826 = 0.0f;
                  while(true) {
                    if ((uint)_8825 < (uint)_8164) {
                      if (!((uint)(_8825 & 16) > (uint)15)) {
                        _8834 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8825]._relativeWorldToLocal)[0].x;
                        _8835 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8825]._relativeWorldToLocal)[1].x;
                        _8836 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8825]._relativeWorldToLocal)[2].x;
                        _8838 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8825]._relativeWorldToLocal)[0].y;
                        _8839 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8825]._relativeWorldToLocal)[1].y;
                        _8840 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8825]._relativeWorldToLocal)[2].y;
                        _8842 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8825]._relativeWorldToLocal)[0].z;
                        _8843 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8825]._relativeWorldToLocal)[1].z;
                        _8844 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8825]._relativeWorldToLocal)[2].z;
                        _8846 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8825]._relativeWorldToLocal)[0].w;
                        _8847 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8825]._relativeWorldToLocal)[1].w;
                        _8848 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8825]._relativeWorldToLocal)[2].w;
                        _8852 = mad(_8842, _8611, mad(_8838, _7940, (_8834 * _5647))) + _8846;
                        _8856 = mad(_8843, _8611, mad(_8839, _7940, (_8835 * _5647))) + _8847;
                        _8860 = mad(_8844, _8611, mad(_8840, _7940, (_8836 * _5647))) + _8848;
                        _8862 = abs(_8856);
                        _8868 = max((abs(_8852) + -0.5f), max((_8862 + -0.5f), (abs(_8860) + -0.5f)));
                        if (!(_8868 >= 0.0f)) {
                          _8872 = __3__37__0__0__g_cloudDensityVolumes[_8825]._shapeParameter.y;
                          _8875 = max((saturate(_8872) * 0.5f), 0.0001f);
                          _8878 = saturate((_8875 + _8868) / _8875);  // [sem: expr_sat]
                          _8883 = 1.0f - ((_8878 * _8878) * (3.0f - (_8878 * 2.0f)));
                          if (!(_8883 <= 0.0f)) {
                            bool __defer_8885_8911 = false;
                            if (!(_8823) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_8852 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_8856 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_8860 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_8825)) << 3))), 0))).x) > 0.5f)) {
                              __defer_8885_8911 = true;
                            } else {
                              _9255 = _8826;
                            }
                            if (__defer_8885_8911) {
                              _8912 = __3__37__0__0__g_cloudDensityVolumes[_8825]._shapeParameter.x;
                              _8913 = __3__37__0__0__g_cloudDensityVolumes[_8825]._shapeParameter.z;
                              _8914 = __3__37__0__0__g_cloudDensityVolumes[_8825]._shapeParameter.w;
                              _8916 = __3__37__0__0__g_cloudDensityVolumes[_8825]._macroNoiseParameter.x;
                              _8917 = __3__37__0__0__g_cloudDensityVolumes[_8825]._macroNoiseParameter.y;
                              _8918 = __3__37__0__0__g_cloudDensityVolumes[_8825]._macroNoiseParameter.z;
                              _8919 = __3__37__0__0__g_cloudDensityVolumes[_8825]._macroNoiseParameter.w;
                              _8921 = __3__37__0__0__g_cloudDensityVolumes[_8825]._detailNoiseParameter.x;
                              _8922 = __3__37__0__0__g_cloudDensityVolumes[_8825]._detailNoiseParameter.y;
                              _8923 = __3__37__0__0__g_cloudDensityVolumes[_8825]._detailNoiseParameter.z;
                              _8924 = __3__37__0__0__g_cloudDensityVolumes[_8825]._detailNoiseParameter.w;
                              _8926 = __3__37__0__0__g_cloudDensityVolumes[_8825]._modeParameter.x;
                              _8927 = __3__37__0__0__g_cloudDensityVolumes[_8825]._modeParameter.y;
                              _8929 = __3__37__0__0__g_cloudDensityVolumes[_8825]._vortexParameter.x;
                              _8930 = __3__37__0__0__g_cloudDensityVolumes[_8825]._vortexParameter.y;
                              _8931 = __3__37__0__0__g_cloudDensityVolumes[_8825]._vortexParameter.z;
                              _8932 = __3__37__0__0__g_cloudDensityVolumes[_8825]._vortexParameter.w;
                              _8934 = __3__37__0__0__g_cloudDensityVolumes[_8825]._spiralParameter.x;
                              _8935 = __3__37__0__0__g_cloudDensityVolumes[_8825]._spiralParameter.y;
                              _8936 = __3__37__0__0__g_cloudDensityVolumes[_8825]._spiralParameter.z;
                              _8937 = __3__37__0__0__g_cloudDensityVolumes[_8825]._spiralParameter.w;
                              _8939 = __3__37__0__0__g_cloudDensityVolumes[_8825]._animationParameter.x;
                              _8940 = __3__37__0__0__g_cloudDensityVolumes[_8825]._animationParameter.y;
                              _8941 = __3__37__0__0__g_cloudDensityVolumes[_8825]._animationParameter.z;
                              _8942 = __3__37__0__0__g_cloudDensityVolumes[_8825]._animationParameter.w;
                              _8944 = __3__37__0__0__g_cloudDensityVolumes[_8825]._flowParameter.x;
                              _8945 = __3__37__0__0__g_cloudDensityVolumes[_8825]._flowParameter.y;
                              _8946 = __3__37__0__0__g_cloudDensityVolumes[_8825]._flowParameter.z;
                              _8948 = __3__37__0__0__g_cloudDensityVolumes[_8825]._tornadoParameter.x;
                              _8949 = __3__37__0__0__g_cloudDensityVolumes[_8825]._tornadoParameter.y;
                              _8950 = __3__37__0__0__g_cloudDensityVolumes[_8825]._tornadoParameter.z;
                              _8951 = __3__37__0__0__g_cloudDensityVolumes[_8825]._tornadoParameter.w;
                              bool __defer_8911_8988 = false;
                              if (_8823) {
                                __defer_8911_8988 = true;
                              } else {
                                _8957 = (max(_8917, 0.0f) * 0.5f) + (max(_8914, 0.0001f) - _8913);
                                if (_8926 == 1) {
                                  _8979 = (((_8957 + 1.001f) + max(_8939, 0.0f)) + (max(_8932, 0.0f) * 0.5f));
                                  _8980 = (1.0f / max(max(_8935, _8936), 0.0001f));
                                } else {
                                  if (_8926 == 2) {
                                    _8979 = ((_8957 + 0.001f) + max(max(_8948, _8949), 0.0001f));
                                    _8980 = 0.0f;
                                  } else {
                                    _8979 = (_8957 + 1.001f);
                                    _8980 = 1.0f;
                                  }
                                }
                                _8981 = _8979 * 0.5f;
                                _8982 = _8980 * _8856;
                                if (_8981 > 0.0f) {
                                  if (dot(float3(_8852, _8982, _8860), float3(_8852, _8982, _8860)) < (_8981 * _8981)) {
                                    __defer_8911_8988 = true;
                                  } else {
                                    _9255 = _8826;
                                  }
                                } else {
                                  _9255 = _8826;
                                }
                              }
                              if (__defer_8911_8988) {
                                _8990 = _time.x;
                                _8995 = sqrt((_8860 * _8860) + (_8852 * _8852)) * 2.0f;
                                _8999 = saturate(1.0f - (_8995 / max(_8930, 0.0001f)));  // [sem: expr_sat]
                                _9000 = _8990 * _8942;
                                _9001 = (_8926 == 1);
                                _9002 = (_8926 == 2);
                                bool __defer_8988_9112 = false;
                                bool __defer_8988_9101 = false;
                                if (_9001) {
                                  _9079 = exp2(log2(_8999) * max(_8937, 0.0001f));
                                  _9081 = max(_8936, 0.0001f);
                                  _9085 = _8856 / (((max(_8935, 0.0001f) - _9081) * _9079) + _9081);
                                  _9092 = (((_8999 * _8999) * _8929) * ((_8995 * _8931) + _8856)) - (_8999 * _9000);
                                  _9093 = sin(_9092);
                                  _9094 = cos(_9092);
                                  _9097 = (_9094 * _8852) - (_9093 * _8860);
                                  _9100 = (_9094 * _8860) + (_9093 * _8852);
                                  if (_9002) {
                                    _9102 = _9097;
                                    _9103 = _9085;
                                    _9104 = _9100;
                                    _9105 = _8999;
                                    _9106 = _9079;
                                    _9107 = 1.0f;
                                    _9108 = 0.0f;
                                    __defer_8988_9101 = true;
                                  } else {
                                    _9113 = _9097;
                                    _9114 = _9085;
                                    _9115 = _9100;
                                    _9116 = _9079;
                                    __defer_8988_9112 = true;
                                  }
                                } else {
                                  if (_9002) {
                                    _9006 = saturate(_8856 + 0.5f);  // [sem: expr_sat]
                                    _9012 = max(_8948, 0.0001f);
                                    _9015 = ((max(_8949, 0.0001f) - _9012) * exp2(log2(_9006) * max(_8950, 0.0001f))) + _9012;
                                    _9017 = atan(_8860 / _8852);
                                    _9020 = (_8852 < 0.0f);
                                    _9021 = (_8852 == 0.0f);
                                    _9022 = (_8860 >= 0.0f);
                                    _9023 = (_8860 < 0.0f);
                                    _9033 = max(((float)((uint)((uint)(_8927)))), 1.0f);
                                    _9034 = _9006 * _8931;
                                    _9045 = _9015 * _8924;
                                    _9047 = max((_9015 - _9045), 0.0f);
                                    _9048 = _8995 - _9047;
                                    _9049 = _9047 * (acos(min(max(cos(((((_9034 * -6.2831855f) - _9000) + select(and(_9021, _9022), 1.5707964f, select(and(_9021, _9023), -1.5707964f, select(and(_9020, _9023), (_9017 + -3.1415927f), select(and(_9020, _9022), (_9017 + 3.1415927f), _9017))))) * _9033) + _8934), -1.0f), 1.0f)) / _9033);
                                    _9054 = _8995 - _9015;
                                    _9063 = saturate(1.0f - (_8995 / _9015));  // [sem: expr_sat]
                                    _9066 = ((_9063 + _9034) * _8929) - _9000;
                                    _9067 = sin(_9066);
                                    _9068 = cos(_9066);
                                    _9102 = ((_9068 * _8852) - (_9067 * _8860));
                                    _9103 = _8856;
                                    _9104 = ((_9068 * _8860) + (_9067 * _8852));
                                    _9105 = _9063;
                                    _9106 = 0.0f;
                                    _9107 = _9015;
                                    _9108 = ((saturate(_8932) * (((-0.0f - _9054) - _9045) + sqrt((_9048 * _9048) + (_9049 * _9049)))) + _9054);
                                    __defer_8988_9101 = true;
                                  } else {
                                    _9113 = _8852;
                                    _9114 = _8856;
                                    _9115 = _8860;
                                    _9116 = 0.0f;
                                    __defer_8988_9112 = true;
                                  }
                                }
                                if (__defer_8988_9101) {
                                  _9128 = _9102;
                                  _9129 = _9103;
                                  _9130 = _9104;
                                  _9131 = _9105;
                                  _9132 = _9106;
                                  _9133 = _9107;
                                  _9134 = max(_9108, ((_8862 * 2.0f) + -1.0f));
                                }
                                if (__defer_8988_9112) {
                                  _9117 = _9113 * 2.0f;
                                  _9118 = _9114 * 2.0f;
                                  _9119 = _9115 * 2.0f;
                                  _9128 = _9113;
                                  _9129 = _9114;
                                  _9130 = _9115;
                                  _9131 = _8999;
                                  _9132 = _9116;
                                  _9133 = 1.0f;
                                  _9134 = (sqrt(((_9118 * _9118) + (_9117 * _9117)) + (_9119 * _9119)) + -1.0f);
                                }
                                if (_8917 > 0.0f) {
                                  _9137 = _8990 * _8940;
                                  _9141 = max(_8916, 0.0001f);
                                  _9159 = (_9134 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_9137 * _8944) + _8918) + (_9141 * _9128)), (((_9137 * _8945) + _8919) + (_9141 * _9129)), (((_9137 * _8946) + _8923) + (_9141 * _9130))), 0.0f)).x) + -0.5f) * _8917));
                                } else {
                                  _9159 = _9134;
                                }
                                if (and(_9001, (_8932 > 0.0f))) {
                                  _9164 = atan(_8860 / _8852);
                                  _9167 = (_8852 < 0.0f);
                                  _9168 = (_8852 == 0.0f);
                                  _9169 = (_8860 >= 0.0f);
                                  _9170 = (_8860 < 0.0f);
                                  _9192 = (_9159 - (((_8932 * 0.5f) * _9131) * cos(((((_8995 * _8931) - _9000) + select(and(_9168, _9169), 1.5707964f, select(and(_9168, _9170), -1.5707964f, select(and(_9167, _9170), (_9164 + -3.1415927f), select(and(_9167, _9169), (_9164 + 3.1415927f), _9164))))) * max(((float)((uint)((uint)(_8927)))), 1.0f)) + _8934)));
                                } else {
                                  _9192 = _9159;
                                }
                                if (and(_9002, (_8951 > 0.0f))) {
                                  _9200 = max(_9192, ((_9133 * _8951) - _8995));
                                } else {
                                  _9200 = _9192;
                                }
                                _9202 = max(_8914, 0.0001f);
                                _9208 = saturate((((_8913 - (_9132 * _8939)) + _9200) + _9202) / (_9202 * 2.0f));  // [sem: expr_sat]
                                _9213 = 1.0f - ((_9208 * _9208) * (3.0f - (_9208 * 2.0f)));
                                if (!or((_9213 >= 1.0f), or(or((_7938 == 1), (_8922 <= 0.0f)), (_9213 <= 0.0f)))) {
                                  _9222 = _8990 * _8941;
                                  _9226 = max(_8921, 0.0001f);
                                  _9250 = saturate(_9213 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_9222 * _8944) + _8918) + (_9226 * _9128)), (((_9222 * _8945) + _8919) + (_9226 * _9129)), (((_9222 * _8946) + _8923) + (_9226 * _9130))), 0.0f)).x) * _8922) * saturate(1.0f - abs((_9213 * 2.0f) + -1.0f))));
                                } else {
                                  _9250 = _9213;  // [sem: expr_sat]
                                }
                                _9255 = (((_8883 * _8912) * _9250) + _8826);
                              }
                            }
                          } else {
                            _9255 = _8826;
                          }
                        } else {
                          _9255 = _8826;
                        }
                      } else {
                        _9255 = _8826;
                      }
                      _9256 = (int)(_8825) + (int)(1);
                      if ((uint)_9256 < (uint)16) {
                        _8825 = _9256;
                        _8826 = _9255;
                        continue;
                      } else {
                        _9259 = _9255;
                      }
                    } else {
                      _9259 = _8826;
                    }
                    break;
                    break;
                  }
                  _9262 = saturate(_9259);  // [sem: _9259_sat]
                } else {
                  _9262 = 0.0f;  // [sem: _9259_sat]
                }
                _9269 = max(_6805, (_7917 * _7915));
                _9270 = ((_7917 * 20.0f) * (saturate(_9262 + (_8819 * _8809)) + saturate(_8608 + (_8162 * _8150))));
              } else {
                _6826 = 0.0f;
                _6827 = 0.0f;
                _6828 = 0;
                while(true) {
                  if ((uint)_6828 < (uint)_6220) {
                    if (!((((int)((uint)(1) << _6828)) & _473) == 0)) {
                      _6837 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6828]._relativeWorldToLocal)[0].x;
                      _6838 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6828]._relativeWorldToLocal)[1].x;
                      _6839 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6828]._relativeWorldToLocal)[2].x;
                      _6841 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6828]._relativeWorldToLocal)[0].y;
                      _6842 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6828]._relativeWorldToLocal)[1].y;
                      _6843 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6828]._relativeWorldToLocal)[2].y;
                      _6845 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6828]._relativeWorldToLocal)[0].z;
                      _6846 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6828]._relativeWorldToLocal)[1].z;
                      _6847 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6828]._relativeWorldToLocal)[2].z;
                      _6849 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6828]._relativeWorldToLocal)[0].w;
                      _6850 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6828]._relativeWorldToLocal)[1].w;
                      _6851 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6828]._relativeWorldToLocal)[2].w;
                      _6855 = mad(_6845, _5649, mad(_6841, _5648, (_6837 * _5647))) + _6849;
                      _6859 = mad(_6846, _5649, mad(_6842, _5648, (_6838 * _5647))) + _6850;
                      _6863 = mad(_6847, _5649, mad(_6843, _5648, (_6839 * _5647))) + _6851;
                      if (!or(or((abs(_6855) >= 0.5f), (abs(_6859) >= 0.5f)), (abs(_6863) >= 0.5f))) {
                        _6887 = __3__36__0__0__g_texCloudDensityVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(min(max((_6855 + 0.5f), 0.03125f), 0.96875f), min(max((_6859 + 0.5f), 0.03125f), 0.96875f), ((min(max((_6863 + 0.5f), 0.03125f), 0.96875f) + ((float)((uint)((uint)(_6828))))) * 0.0625f)), 0.0f);
                        _6893 = max(_6826, _6887.x);
                        _6894 = max(_6827, _6887.y);
                      } else {
                        _6893 = _6826;
                        _6894 = _6827;
                      }
                    } else {
                      _6893 = _6826;
                      _6894 = _6827;
                    }
                    _6895 = (int)(_6828) + (int)(1);
                    if ((uint)_6895 < (uint)16) {
                      _6826 = _6893;
                      _6827 = _6894;
                      _6828 = _6895;
                      continue;
                    } else {
                      _6898 = _6893;
                      _6899 = _6894;
                    }
                  } else {
                    _6898 = _6826;
                    _6899 = _6827;
                  }
                  break;
                  break;
                }
                _6908 = max(_6786, 1e-20f);
                _9269 = max(_6805, ((log2(max((1.0f - _6898), 0.0019607844f)) * -1.3862944f) / _6908));
                _9270 = ((log2(max((1.0f - _6899), 0.0019607844f)) * -1.3862944f) / _6908);
              }
            } else {
              _9269 = _6805;
              _9270 = _6809;
            }
          }
          _9271 = dot(float3(_5907, _5908, _5909), float3(_5980, _5981, _5982));
          _9272 = _atmosphereThickness;
          _9275 = min(max(_5983, 16.0f), (_9272 + -16.0f));
          _9283 = max(_9275, 0.0f);
          _9285 = _earthRadius;
          _9292 = (-0.0f - sqrt(((_9285 * 2.0f) + _9283) * _9283)) / (_9285 + _9283);
          if (_9271 > _9292) {
            _9315 = ((exp2(log2(saturate((_9271 - _9292) / (1.0f - _9292))) * 0.2f) * 0.4921875f) + 0.50390625f);
          } else {
            _9315 = ((exp2(log2(saturate((_9292 - _9271) / (_9292 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          }
          _9320 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_9275 + -16.0f) / (_9272 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _9315), 0.0f);
          _9324 = _volumeFogScatterColor.x;
          _9325 = _volumeFogScatterColor.y;
          _9326 = _volumeFogScatterColor.z;
          if (_5899 > 1e-06f) {
            _9332 = (_5899 / max(_5899, 1e-06f));
          } else {
            _9332 = 1.0f;
          }
          _9341 = ((_5993 + _5593) * 12.5f) + _5589;
          _9342 = ((_5994 + _5594) * 12.5f) + _5590;
          _9343 = ((_5899 + _5595) * 12.5f) + _5607;
          _9344 = ((_6729 + _5596) * 12.5f) + _5592;
          _9345 = _9344 + _9343;
          _9346 = _9320.x + _9341;
          _9350 = _rayleighScatteringColor;
          _9353 = (float)((uint)((uint)(((uint)((uint)(_9350)) >> 16) & 255)));
          _9356 = (float)((uint)((uint)(((uint)((uint)(_9350)) >> 8) & 255)));
          _9358 = (float)((uint)((uint)(_9350 & 255)));
          _9362 = _mieAerosolDensity;
          _9363 = _mieAerosolAbsorption;
          _9365 = _9362 * 2e-05f;
          _9366 = _9365 * (_9363 + 1.0f);
          _9369 = _ozoneRatio;
          _9374 = _cloudScatteringCoefficient;
          _9375 = _distanceScale;
          _9376 = _9374 / _9375;
          // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
          // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
          _9378 = (_9353 * 1.9607843e-07f) + (_9369 * SKY_OZONE_1);
          _9380 = (_9376 * (_9269 + _9345)) + (_9366 * (_9320.y + _9342));
          _9382 = (_9356 * 1.9607843e-07f) + (_9369 * SKY_OZONE_2);
          _9385 = (_9358 * 1.9607843e-07f) + (_9369 * SKY_OZONE_3);
          // RenoDX: <<< [Patch: SkySpectralOzone]
          _9391 = exp2(((_9378 * _9346) + _9380) * -1.442695f);
          _9392 = exp2(((_9382 * _9346) + _9380) * -1.442695f);
          _9393 = exp2(((_9385 * _9346) + _9380) * -1.442695f);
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
          float _cloudRedFactor4 = CloudReddeningFactor((_9376 * (_9269 + _9345)), _dawnDuskFactor, false);
          _9391 *= 1.f;                // R unchanged
          _9392 *= _cloudRedFactor4;   // G attenuated
          _9393 *= _cloudRedFactor4;   // B attenuated
          // RenoDX: <<< [Patch: DawnDuskCloudReddening]
          _9406 = ((_9392 * 0.33951f) + (_9391 * 0.61312f)) + (_9393 * 0.04737f);
          _9407 = ((_9392 * 0.91636f) + (_9391 * 0.0702f)) + (_9393 * 0.01345f);
          _9408 = ((_9392 * 0.10958f) + (_9391 * 0.02062f)) + (_9393 * 0.8698f);
          _9409 = _9406 * _5994;
          _9410 = _9407 * _5994;
          _9411 = _9408 * _5994;
          _9412 = _9376 * _9375;
          _9424 = (1.0f - exp2((_9412 * -288.539f) * _6729)) * _6729;
          _9428 = _230 * 0.059683103f;
          _9432 = _miePhaseConst;
          _9433 = _9432 * _9432;
          _9447 = _mieScatterColor.x;
          _9448 = _mieScatterColor.y;
          _9449 = _mieScatterColor.z;
          _9452 = ((_9362 * 1.5915493e-06f) * (((1.0f - _9433) * 3.0f) / ((_9433 + 2.0f) * 2.0f))) * (_230 / exp2(log2((_9433 + 1.0f) - (_9432 * _232)) * 1.5f));
          _9461 = exp2(log2(1.0f - exp2((_9412 * -14.42695f) * _5899)) * 1.25f) * ((_240 * 64.0f) * _5899);
          // RenoDX: >>> [Patch: DawnDuskImprovements] [Version: 1.13.00]
          // Description: Companion copies of the sun Henyey-Greenstein phase terms computed with the
          //              dawn/dusk-boosted g (see the [Patch: DawnDuskImprovements] setup block near
          //              the top of main): the sun in-scatter path consumes the *b companions for a
          //              stronger forward-scatter lobe around the low sun, while the moon HG keeps
          //              the vanilla variables. When Dawn/Dusk Improvements is Off (or the sun is
          //              outside the dawn/dusk window) _boostedMieG equals the vanilla
          //              _miePhaseConst, so the companions are bit-identical to the vanilla terms
          //              they mirror.
          // [DAWN_DUSK] Sun HG uses boosted g - vanilla _9433/_9452 kept for reference
          float _9265b = _9433;
          float _9284b = _9452;
          [branch]
          if (DAWN_DUSK_IMPROVEMENTS == 1.f) {
            _9265b = _boostedMieG * _boostedMieG;
            _9284b = ((_mieAerosolDensity * 1.591549334989395e-06f) * (((1.0f - _9265b) * 3.0f) / ((_9265b + 2.0f) * 2.0f))) * (_230 / exp2(log2((_9265b + 1.0f) - (_boostedMieG * _232)) * 1.5f));
          }
          // RenoDX: <<< [Patch: DawnDuskImprovements]
          _9468 = _258 * 2.0f;
          _9469 = (_9424 * _9406) * _9324;
          _9471 = (_9424 * _9407) * _9325;
          _9473 = (_9424 * _9408) * _9326;
          _9481 = _9362 * 0.00049999997f;
          _9485 = _258 * 50.0f;
          _9493 = _precomputedAmbients[48].x;
          _9494 = _precomputedAmbients[48].y;
          _9495 = _precomputedAmbients[48].z;
          _9506 = (_9376 * (_9270 + _9345)) + (_9366 * _9342);
          _9515 = exp2(((_9378 * _9341) + _9506) * -1.442695f);
          _9516 = exp2(((_9382 * _9341) + _9506) * -1.442695f);
          _9517 = exp2(((_9385 * _9341) + _9506) * -1.442695f);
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
          float _cloudRedFactor5 = CloudReddeningFactor((_9376 * (_9270 + _9345)), _dawnDuskFactor, false);
          _9515 *= 1.f;                // R unchanged
          _9516 *= _cloudRedFactor5;   // G attenuated
          _9517 *= _cloudRedFactor5;   // B attenuated
          // RenoDX: <<< [Patch: DawnDuskCloudReddening]
          _9533 = (((_9516 * 0.33951f) + (_9515 * 0.61312f)) + (_9517 * 0.04737f)) * _5976;
          _9534 = (((_9516 * 0.91636f) + (_9515 * 0.0702f)) + (_9517 * 0.01345f)) * _5977;
          _9535 = (((_9516 * 0.10958f) + (_9515 * 0.02062f)) + (_9517 * 0.8698f)) * _5978;
          _9536 = _5994 * _9365;
          _9541 = _9376 * (_6729 + _5899);
          _9551 = _5993 * 4.901961e-06f;
          // RenoDX: >>> [Patch: SkySpectralRayleigh] [Version: 1.16.00]
          // Description: Selects which matrix converts this region's sun Rayleigh in-scatter
          //              radiance into the working space. The row carries two Rayleigh terms:
          //              a gather term against the view-path transmittance triple
          //              (_9515/_9516/_9517), weighted by that row's multi-gather channel
          //              (_5976/_5977/_5978), and a single-scatter term against the step
          //              transmittance triple (_9391/_9392/_9393) carrying the sun Rayleigh
          //              phase _9428. Both convert per wavelength through
          //              SKY_SPECTRAL_TO_WORKING when enabled; the density carrier _9551 rides
          //              through as the macro's phase argument, which preserves this region's
          //              scale because its betas are the raw packed ints. Beta stays native, so
          //              extinction and ozone are untouched, and the Mie, cloud and volume-fog
          //              terms of the same accumulator keep the vanilla matrix. Each Off arm is
          //              the complete native expression.
          float _rndx_sky_ray_r2_x = SKY_SCATTERING
            ? ((_5976 * SKY_RAY_INSCATTER(0, _9515, _9516, _9517, _9353, _9356, _9358, _9551)) + SKY_RAY_INSCATTER(0, _9391, _9392, _9393, _9353, _9356, _9358, (_9551 * _9428)))
            : ((_9551 * _9353) * (_9533 + (_9406 * _9428)));
          float _rndx_sky_ray_r2_y = SKY_SCATTERING
            ? ((_5977 * SKY_RAY_INSCATTER(1, _9515, _9516, _9517, _9353, _9356, _9358, _9551)) + SKY_RAY_INSCATTER(1, _9391, _9392, _9393, _9353, _9356, _9358, (_9551 * _9428)))
            : ((_9551 * _9356) * (_9534 + (_9407 * _9428)));
          float _rndx_sky_ray_r2_z = SKY_SCATTERING
            ? ((_5978 * SKY_RAY_INSCATTER(2, _9515, _9516, _9517, _9353, _9356, _9358, _9551)) + SKY_RAY_INSCATTER(2, _9391, _9392, _9393, _9353, _9356, _9358, (_9551 * _9428)))
            : ((_9551 * _9358) * (_9535 + (_9408 * _9428)));
          // RenoDX: <<< [Patch: SkySpectralRayleigh]
          // RenoDX: >>> [Patch: DawnDuskImprovements] [Version: 1.13.00]
          // Description: Routes only the positive sun-Mie term in the recovered RGB accumulation cluster through the existing boosted phase companion; every other native term remains unchanged.
          _9580 = (((_9493 * ((_9409 * _9481) + (_9469 * _9485))) + _5586) + ((_rndx_sky_ray_r2_x + (((((_9284b * _9409) * _9447) + ((((_9461 * _9332) * _9406) + (_9469 * _9468)) * _9376)) + (_9533 * ((_9447 * _9536) + (_9541 * _9332)))) * 25.0f)) * _215));
          _9581 = (((_9494 * ((_9410 * _9481) + (_9471 * _9485))) + _5587) + ((_rndx_sky_ray_r2_y + (((((_9284b * _9410) * _9448) + ((((_9461 * _9332) * _9407) + (_9471 * _9468)) * _9376)) + (_9534 * ((_9448 * _9536) + (_9541 * _9332)))) * 25.0f)) * _215));
          _9582 = (((_9495 * ((_9411 * _9481) + (_9473 * _9485))) + _5588) + ((_rndx_sky_ray_r2_z + (((((_9284b * _9411) * _9449) + ((((_9461 * _9332) * _9408) + (_9473 * _9468)) * _9376)) + (_9535 * ((_9449 * _9536) + (_9541 * _9332)))) * 25.0f)) * _215));
          // RenoDX: <<< [Patch: DawnDuskImprovements]
          _9583 = _9341;
          _9584 = _9342;
          _9585 = _9343;
          _9586 = _9344;
          _9587 = _654;
          _9588 = _655;
          _9589 = _656;
          _9590 = _642;
        } else {
          _9580 = _5586;
          _9581 = _5587;
          _9582 = _5588;
          _9583 = _5589;
          _9584 = _5590;
          _9585 = _5607;
          _9586 = _5592;
          _9587 = _654;
          _9588 = _655;
          _9589 = _656;
          _9590 = _642;
        }
        __defer_200_9579 = true;
      } else {
        _9592 = _642;
        _9593 = _654;
        _9594 = _655;
        _9595 = _656;
        _9596 = _5589;
        _9597 = _5590;
        _9598 = _5607;
        _9599 = _5592;
        _9600 = _5586;
        _9601 = _5587;
        _9602 = _5588;
        __defer_200_9591 = true;
      }
    } else {
      _9580 = 0.0f;
      _9581 = 0.0f;
      _9582 = 0.0f;
      _9583 = 0.0f;
      _9584 = 0.0f;
      _9585 = 0.0f;
      _9586 = 0.0f;
      _9587 = _155;
      _9588 = _156;
      _9589 = _157;
      _9590 = 0.0f;
      __defer_200_9579 = true;
    }
    if (__defer_200_9579) {
      if (!_148) {
        _9592 = _9590;
        _9593 = _9587;
        _9594 = _9588;
        _9595 = _9589;
        _9596 = _9583;
        _9597 = _9584;
        _9598 = _9585;
        _9599 = _9586;
        _9600 = _9580;
        _9601 = _9581;
        _9602 = _9582;
        __defer_200_9591 = true;
      } else {
        _10004 = _9590;
        _10005 = _9583;
        _10006 = _9584;
        _10007 = _9585;
        _10008 = _9586;
        _10009 = _9580;
        _10010 = _9581;
        _10011 = _9582;
        _10012 = 1.0f;
        _10013 = 1.0f;
        _10014 = 1.0f;
        _10015 = 0.0f;
        _10016 = 0.0f;
        _10017 = 0.0f;
      }
    }
    if (__defer_200_9591) {
      if (_261 < _131) {
        _9608 = _155 + (_132 * _131);
        _9609 = _156 + (_133 * _131);
        _9610 = _157 + (_134 * _131);
        _9612 = _sunDirection.x;
        _9613 = _sunDirection.y;
        _9614 = _sunDirection.z;
        _9616 = _earthRadius;
        _9617 = _9616 + _9594;
        _9623 = sqrt(((_9595 * _9595) + (_9593 * _9593)) + (_9617 * _9617));
        _9624 = _9593 / _9623;
        _9625 = _9617 / _9623;
        _9626 = _9595 / _9623;
        _9629 = dot(float3(_9624, _9625, _9626), float3(_132, _133, _134));
        _9631 = dot(float3(_132, _133, _134), float3(_9612, _9613, _9614));
        _9633 = _atmosphereThickness;
        _9634 = _9633 + -16.0f;
        _9636 = min(max(max((_9623 - _9616), 0.01f), 16.0f), _9634);
        _9638 = _9633 + -32.0f;
        _9644 = max(_9636, 0.0f);
        _9645 = _9616 * 2.0f;
        _9651 = (-0.0f - sqrt((_9644 + _9645) * _9644)) / (_9644 + _9616);
        if (_9629 > _9651) {
          _9674 = ((exp2(log2(saturate((_9629 - _9651) / (1.0f - _9651))) * 0.2f) * 0.4921875f) + 0.50390625f);
        } else {
          _9674 = ((exp2(log2(saturate((_9651 - _9629) / (_9651 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
        }
        _9676 = (exp2(log2(saturate((_9636 + -16.0f) / _9638)) * 0.5f) * 0.96875f) + 0.015625f;
        _9681 = (1.0f - exp2(-1.1541561f - (dot(float3(_9624, _9625, _9626), float3(_9612, _9613, _9614)) * 4.039546f))) * 1.0280913f;
        _9684 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9676, _9674, _9681), 0.0f);
        _9689 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9676, _9674, _9681), 0.0f);
        _9694 = _miePhaseConst;
        _9696 = (_9631 * _9631) + 1.0f;
        _9697 = _9696 * 0.059683103f;
        _9701 = _9694 * _9694;
        _9716 = ((((1.0f - _9701) * 3.0f) / ((_9701 + 2.0f) * 2.0f)) * 0.07957747f) * (_9696 / exp2(log2((_9701 + 1.0f) - ((_9631 * 2.0f) * _9694)) * 1.5f));
        // RenoDX: >>> [Patch: DawnDuskImprovements] [Version: 1.13.00]
        // Description: Initializes the companion from the exact adjacent native phase and overwrites it with the boosted-g formula only when Dawn/Dusk Improvements is enabled.
        float _rndx_sky_mie_phase_b_1 = _9716;
        [branch]
        if (DAWN_DUSK_IMPROVEMENTS == 1.f) {
          _rndx_sky_mie_phase_b_1 = ((((1.0f - (_boostedMieG * _boostedMieG)) * 3.0f) / (((_boostedMieG * _boostedMieG) + 2.0f) * 2.0f)) * 0.07957747f) * (_9696 / exp2(log2(((_boostedMieG * _boostedMieG) + 1.0f) - ((_9631 * 2.0f) * _boostedMieG)) * 1.5f));
        }
        // RenoDX: <<< [Patch: DawnDuskImprovements]
        _9721 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9676, _9674, _9681), 0.0f);
        _9726 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9676, _9674, _9681), 0.0f);
        _9730 = _9616 + _9609;
        _9736 = sqrt(((_9610 * _9610) + (_9608 * _9608)) + (_9730 * _9730));
        _9737 = _9608 / _9736;
        _9738 = _9730 / _9736;
        _9739 = _9610 / _9736;
        _9742 = dot(float3(_9737, _9738, _9739), float3(_132, _133, _134));
        _9745 = min(max(max((_9736 - _9616), 0.01f), 16.0f), _9634);
        _9752 = max(_9745, 0.0f);
        _9758 = (-0.0f - sqrt((_9752 + _9645) * _9752)) / (_9752 + _9616);
        if (_9742 > _9758) {
          _9781 = ((exp2(log2(saturate((_9742 - _9758) / (1.0f - _9758))) * 0.2f) * 0.4921875f) + 0.50390625f);
        } else {
          _9781 = ((exp2(log2(saturate((_9758 - _9742) / (_9758 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
        }
        _9783 = (exp2(log2(saturate((_9745 + -16.0f) / _9638)) * 0.5f) * 0.96875f) + 0.015625f;
        _9788 = (1.0f - exp2(-1.1541561f - (dot(float3(_9737, _9738, _9739), float3(_9612, _9613, _9614)) * 4.039546f))) * 1.0280913f;
        _9789 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9783, _9781, _9788), 0.0f);
        _9793 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9783, _9781, _9788), 0.0f);
        _9803 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9783, _9781, _9788), 0.0f);
        _9807 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9783, _9781, _9788), 0.0f);
        _9820 = dot(float3(_9593, _9617, _9595), float3(_132, _133, _134));
        _9821 = _9820 / _9623;
        _9822 = _9593 - _9608;
        _9823 = _9594 - _9609;
        _9824 = _9595 - _9610;
        _9830 = sqrt(((_9823 * _9823) + (_9822 * _9822)) + (_9824 * _9824));
        _9831 = _rayleighScaledHeight;
        _9832 = _mieScaledHeight;
        _9837 = sqrt((0.5f / _9831) * _9623);
        _9838 = sqrt((0.5f / _9832) * _9623);
        _9840 = (_9830 + _9820) / _9623;
        _9841 = _9837 * _9821;
        _9842 = _9840 * _9837;
        _9843 = _9838 * _9821;
        _9844 = _9840 * _9838;
        _9865 = (float)((int)((int)((int)(uint)((int)(_9841 > 0.0f))) - (int)((int)(uint)((int)(_9841 < 0.0f)))));
        _9866 = (float)((int)((int)((int)(uint)((int)(_9842 > 0.0f))) - (int)((int)(uint)((int)(_9842 < 0.0f)))));
        _9867 = (float)((int)((int)((int)(uint)((int)(_9843 > 0.0f))) - (int)((int)(uint)((int)(_9843 < 0.0f)))));
        _9868 = (float)((int)((int)((int)(uint)((int)(_9844 > 0.0f))) - (int)((int)(uint)((int)(_9844 < 0.0f)))));
        _9869 = _9841 * _9841;
        _9870 = _9843 * _9843;
        if (_9866 > _9865) {
          _9876 = exp2(_9869 * 1.442695f);
        } else {
          _9876 = 0.0f;
        }
        if (_9868 > _9867) {
          _9882 = exp2(_9870 * 1.442695f);
        } else {
          _9882 = 0.0f;
        }
        _9913 = -0.0f - _9830;
        _9919 = ((_9830 / (_9623 * 2.0f)) + _9821) * 1.442695f;
        _9926 = _9623 * 6.2831f;
        _9931 = _9616 - _9623;
        _9943 = (exp2((_9931 / _9831) * 1.442695f) * sqrt(_9831 * _9926)) * (dot(float2((_9865 / (sqrt((_9869 * 1.52f) + 4.0f) + (abs(_9841) * 2.3193f))), (exp2(_9919 * (_9913 / _9831)) * (_9866 / (sqrt(((_9842 * _9842) * 1.52f) + 4.0f) + (abs(_9842) * 2.3193f))))), float2(1.0f, -1.0f)) + _9876);
        _9945 = _rayleighScatteringColor;
        _9957 = _mieAerosolDensity;
        _9958 = _mieAerosolAbsorption;
        _9964 = ((((_9957 * 2e-05f) * (_9958 + 1.0f)) * sqrt(_9832 * _9926)) * exp2((_9931 / _9832) * 1.442695f)) * (dot(float2((_9867 / (sqrt((_9870 * 1.52f) + 4.0f) + (abs(_9843) * 2.3193f))), (exp2(_9919 * (_9913 / _9832)) * (_9868 / (sqrt(((_9844 * _9844) * 1.52f) + 4.0f) + (abs(_9844) * 2.3193f))))), float2(1.0f, -1.0f)) + _9882);
        _9966 = _ozoneRatio;
        // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
        // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
        _9982 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_9945)) >> 16) & 255)))) * 1.9607843e-07f) + (_9966 * SKY_OZONE_1)) * _9943) + _9964) * -1.442695f);
        _9983 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_9945)) >> 8) & 255)))) * 1.9607843e-07f) + (_9966 * SKY_OZONE_2)) * _9943) + _9964) * -1.442695f);
        _9984 = exp2(((((((float)((uint)((uint)(_9945 & 255)))) * 1.9607843e-07f) + (_9966 * SKY_OZONE_3)) * _9943) + _9964) * -1.442695f);
        // RenoDX: <<< [Patch: SkySpectralOzone]
        _10004 = _9592;
        _10005 = _9596;
        _10006 = _9597;
        _10007 = _9598;
        _10008 = _9599;
        _10009 = _9600;
        _10010 = _9601;
        _10011 = _9602;
        _10012 = _9982;
        _10013 = _9983;
        _10014 = _9984;
        // RenoDX: >>> [Patch: DawnDuskImprovements] [Version: 1.13.00]
        // Description: Substitutes the boosted phase companion only in each positive sun single-scatter term; the second native phase occurrence in the subtracted occlusion term is intentionally preserved.
        _10015 = max(0.0f, (((((_rndx_sky_mie_phase_b_1 * _9689.x) + (_9684.x * _9697)) + _9721.x) + _9726.x) - (_9982 * ((((_9793.x * _9716) + (_9789.x * _9697)) + _9803.x) + _9807.x))));
        _10016 = max(0.0f, (((((_rndx_sky_mie_phase_b_1 * _9689.y) + (_9684.y * _9697)) + _9721.y) + _9726.y) - (_9983 * ((((_9793.y * _9716) + (_9789.y * _9697)) + _9803.y) + _9807.y))));
        _10017 = max(0.0f, (((((_rndx_sky_mie_phase_b_1 * _9689.z) + (_9684.z * _9697)) + _9721.z) + _9726.z) - (_9984 * ((((_9793.z * _9716) + (_9789.z * _9697)) + _9803.z) + _9807.z))));
        // RenoDX: <<< [Patch: DawnDuskImprovements]
      } else {
        _10004 = _9592;
        _10005 = _9596;
        _10006 = _9597;
        _10007 = _9598;
        _10008 = _9599;
        _10009 = _9600;
        _10010 = _9601;
        _10011 = _9602;
        _10012 = 1.0f;
        _10013 = 1.0f;
        _10014 = 1.0f;
        _10015 = 0.0f;
        _10016 = 0.0f;
        _10017 = 0.0f;
      }
    }
    if (_10004 < _262) {
      _10023 = (_262 * _132) + _155;
      _10024 = (_262 * _134) + _157;
      _10026 = _distanceScale;
      _10028 = min((_10026 * _10004), _262);
      _10032 = (_10028 * _132) + _155;
      _10033 = (_10028 * _134) + _157;
      _10035 = _sunDirection.x;
      _10036 = _sunDirection.y;
      _10037 = _sunDirection.z;
      _10039 = _earthRadius;
      _10040 = _10039 + _156;
      _10041 = _10040 + (_10028 * _133);
      _10047 = sqrt(((_10033 * _10033) + (_10032 * _10032)) + (_10041 * _10041));
      _10048 = _10032 / _10047;
      _10049 = _10041 / _10047;
      _10050 = _10033 / _10047;
      _10053 = dot(float3(_10048, _10049, _10050), float3(_132, _133, _134));
      _10055 = dot(float3(_132, _133, _134), float3(_10035, _10036, _10037));
      _10057 = _atmosphereThickness;
      _10058 = _10057 + -16.0f;
      _10060 = min(max(max((_10047 - _10039), 0.01f), 16.0f), _10058);
      _10062 = _10057 + -32.0f;
      _10068 = max(_10060, 0.0f);
      _10069 = _10039 * 2.0f;
      _10075 = (-0.0f - sqrt((_10068 + _10069) * _10068)) / (_10068 + _10039);
      if (_10053 > _10075) {
        _10098 = ((exp2(log2(saturate((_10053 - _10075) / (1.0f - _10075))) * 0.2f) * 0.4921875f) + 0.50390625f);
      } else {
        _10098 = ((exp2(log2(saturate((_10075 - _10053) / (_10075 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
      }
      _10100 = (exp2(log2(saturate((_10060 + -16.0f) / _10062)) * 0.5f) * 0.96875f) + 0.015625f;
      _10105 = (1.0f - exp2(-1.1541561f - (dot(float3(_10048, _10049, _10050), float3(_10035, _10036, _10037)) * 4.039546f))) * 1.0280913f;
      _10108 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10100, _10098, _10105), 0.0f);
      _10113 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10100, _10098, _10105), 0.0f);
      _10118 = _miePhaseConst;
      _10120 = (_10055 * _10055) + 1.0f;
      _10121 = _10120 * 0.059683103f;
      _10125 = _10118 * _10118;
      _10140 = ((((1.0f - _10125) * 3.0f) / ((_10125 + 2.0f) * 2.0f)) * 0.07957747f) * (_10120 / exp2(log2((_10125 + 1.0f) - ((_10055 * 2.0f) * _10118)) * 1.5f));
      // RenoDX: >>> [Patch: DawnDuskImprovements] [Version: 1.13.00]
      // Description: Initializes the companion from the exact adjacent native phase and overwrites it with the boosted-g formula only when Dawn/Dusk Improvements is enabled.
      float _rndx_sky_mie_phase_b_2 = _10140;
      [branch]
      if (DAWN_DUSK_IMPROVEMENTS == 1.f) {
        _rndx_sky_mie_phase_b_2 = ((((1.0f - (_boostedMieG * _boostedMieG)) * 3.0f) / (((_boostedMieG * _boostedMieG) + 2.0f) * 2.0f)) * 0.07957747f) * (_10120 / exp2(log2(((_boostedMieG * _boostedMieG) + 1.0f) - ((_10055 * 2.0f) * _boostedMieG)) * 1.5f));
      }
      // RenoDX: <<< [Patch: DawnDuskImprovements]
      _10145 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10100, _10098, _10105), 0.0f);
      _10150 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10100, _10098, _10105), 0.0f);
      _10154 = _10040 + (_262 * _133);
      _10160 = sqrt(((_10024 * _10024) + (_10023 * _10023)) + (_10154 * _10154));
      _10161 = _10023 / _10160;
      _10162 = _10154 / _10160;
      _10163 = _10024 / _10160;
      _10166 = dot(float3(_10161, _10162, _10163), float3(_132, _133, _134));
      _10169 = min(max(max((_10160 - _10039), 0.01f), 16.0f), _10058);
      _10176 = max(_10169, 0.0f);
      _10182 = (-0.0f - sqrt((_10176 + _10069) * _10176)) / (_10176 + _10039);
      if (_10166 > _10182) {
        _10205 = ((exp2(log2(saturate((_10166 - _10182) / (1.0f - _10182))) * 0.2f) * 0.4921875f) + 0.50390625f);
      } else {
        _10205 = ((exp2(log2(saturate((_10182 - _10166) / (_10182 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
      }
      _10207 = (exp2(log2(saturate((_10169 + -16.0f) / _10062)) * 0.5f) * 0.96875f) + 0.015625f;
      _10212 = (1.0f - exp2(-1.1541561f - (dot(float3(_10161, _10162, _10163), float3(_10035, _10036, _10037)) * 4.039546f))) * 1.0280913f;
      _10213 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10207, _10205, _10212), 0.0f);
      _10217 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10207, _10205, _10212), 0.0f);
      _10227 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10207, _10205, _10212), 0.0f);
      _10231 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10207, _10205, _10212), 0.0f);
      _10244 = dot(float3(_10032, _10041, _10033), float3(_132, _133, _134));
      _10245 = _10244 / _10047;
      _10246 = _10028 - _262;
      _10247 = _10246 * _132;
      _10248 = _10246 * _133;
      _10249 = _10246 * _134;
      _10255 = sqrt(((_10247 * _10247) + (_10248 * _10248)) + (_10249 * _10249));
      _10256 = _rayleighScaledHeight;
      _10257 = _mieScaledHeight;
      _10262 = sqrt((0.5f / _10256) * _10047);
      _10263 = sqrt((0.5f / _10257) * _10047);
      _10265 = (_10255 + _10244) / _10047;
      _10266 = _10262 * _10245;
      _10267 = _10265 * _10262;
      _10268 = _10263 * _10245;
      _10269 = _10265 * _10263;
      _10290 = (float)((int)((int)((int)(uint)((int)(_10266 > 0.0f))) - (int)((int)(uint)((int)(_10266 < 0.0f)))));
      _10291 = (float)((int)((int)((int)(uint)((int)(_10267 > 0.0f))) - (int)((int)(uint)((int)(_10267 < 0.0f)))));
      _10292 = (float)((int)((int)((int)(uint)((int)(_10268 > 0.0f))) - (int)((int)(uint)((int)(_10268 < 0.0f)))));
      _10293 = (float)((int)((int)((int)(uint)((int)(_10269 > 0.0f))) - (int)((int)(uint)((int)(_10269 < 0.0f)))));
      _10294 = _10266 * _10266;
      _10295 = _10268 * _10268;
      if (_10291 > _10290) {
        _10301 = exp2(_10294 * 1.442695f);
      } else {
        _10301 = 0.0f;
      }
      if (_10293 > _10292) {
        _10307 = exp2(_10295 * 1.442695f);
      } else {
        _10307 = 0.0f;
      }
      _10338 = -0.0f - _10255;
      _10344 = ((_10255 / (_10047 * 2.0f)) + _10245) * 1.442695f;
      _10351 = _10047 * 6.2831f;
      _10356 = _10039 - _10047;
      _10368 = (exp2((_10356 / _10256) * 1.442695f) * sqrt(_10256 * _10351)) * (dot(float2((_10290 / (sqrt((_10294 * 1.52f) + 4.0f) + (abs(_10266) * 2.3193f))), (exp2(_10344 * (_10338 / _10256)) * (_10291 / (sqrt(((_10267 * _10267) * 1.52f) + 4.0f) + (abs(_10267) * 2.3193f))))), float2(1.0f, -1.0f)) + _10301);
      _10370 = _rayleighScatteringColor;
      _10382 = _mieAerosolDensity;
      _10383 = _mieAerosolAbsorption;
      _10389 = ((((_10382 * 2e-05f) * (_10383 + 1.0f)) * sqrt(_10257 * _10351)) * exp2((_10356 / _10257) * 1.442695f)) * (dot(float2((_10292 / (sqrt((_10295 * 1.52f) + 4.0f) + (abs(_10268) * 2.3193f))), (exp2(_10344 * (_10338 / _10257)) * (_10293 / (sqrt(((_10269 * _10269) * 1.52f) + 4.0f) + (abs(_10269) * 2.3193f))))), float2(1.0f, -1.0f)) + _10307);
      _10390 = _ozoneRatio;
      // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
      // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
      _10406 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_10370)) >> 16) & 255)))) * 1.9607843e-07f) + (_10390 * SKY_OZONE_1)) * _10368) + _10389) * -1.442695f);
      _10407 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_10370)) >> 8) & 255)))) * 1.9607843e-07f) + (_10390 * SKY_OZONE_2)) * _10368) + _10389) * -1.442695f);
      _10408 = exp2(((((((float)((uint)((uint)(_10370 & 255)))) * 1.9607843e-07f) + (_10390 * SKY_OZONE_3)) * _10368) + _10389) * -1.442695f);
      // RenoDX: <<< [Patch: SkySpectralOzone]
      _10428 = _10406;
      _10429 = _10407;
      _10430 = _10408;
      // RenoDX: >>> [Patch: DawnDuskImprovements] [Version: 1.13.00]
      // Description: Substitutes the boosted phase companion only in each positive sun single-scatter term; the second native phase occurrence in the subtracted occlusion term is intentionally preserved.
      _10431 = max(0.0f, (((((_rndx_sky_mie_phase_b_2 * _10113.x) + (_10108.x * _10121)) + _10145.x) + _10150.x) - (_10406 * ((((_10217.x * _10140) + (_10213.x * _10121)) + _10227.x) + _10231.x))));
      _10432 = max(0.0f, (((((_rndx_sky_mie_phase_b_2 * _10113.y) + (_10108.y * _10121)) + _10145.y) + _10150.y) - (_10407 * ((((_10217.y * _10140) + (_10213.y * _10121)) + _10227.y) + _10231.y))));
      _10433 = max(0.0f, (((((_rndx_sky_mie_phase_b_2 * _10113.z) + (_10108.z * _10121)) + _10145.z) + _10150.z) - (_10408 * ((((_10217.z * _10140) + (_10213.z * _10121)) + _10227.z) + _10231.z))));
      // RenoDX: <<< [Patch: DawnDuskImprovements]
    } else {
      _10428 = _10012;
      _10429 = _10013;
      _10430 = _10014;
      _10431 = _10015;
      _10432 = _10016;
      _10433 = _10017;
    }
    _10436 = _rayleighScatteringColor;
    _10449 = _mieAerosolDensity;
    _10450 = _mieAerosolAbsorption;
    _10456 = _ozoneRatio;
    _10461 = _cloudScatteringCoefficient;
    _10462 = _distanceScale;
    _10467 = ((_10461 / _10462) * (_10008 + _10007)) + (((_10006 * 2e-05f) * _10449) * (_10450 + 1.0f));
    // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
    // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
    _10478 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_10436)) >> 16) & 255)))) * 1.9607843e-07f) + (_10456 * SKY_OZONE_1)) * _10005) + _10467) * -1.442695f);
    _10479 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_10436)) >> 8) & 255)))) * 1.9607843e-07f) + (_10456 * SKY_OZONE_2)) * _10005) + _10467) * -1.442695f);
    _10480 = exp2((_10467 + (((_10456 * SKY_OZONE_3) + (((float)((uint)((uint)(_10436 & 255)))) * 1.9607843e-07f)) * _10005)) * -1.442695f);
    // RenoDX: <<< [Patch: SkySpectralOzone]
    _10487 = ((_10431 * _215) * _10478) + _10009;
    _10488 = ((_10432 * _215) * _10479) + _10010;
    _10489 = ((_10433 * _215) * _10480) + _10011;
    // RenoDX: >>> [Patch: SpectralAerialPerspective] [Version: 1.16.00]
    // Description: Carries the aerial LUT in-scatter term with the same per-wavelength segment
    //              transmittance and ambient weight the native combine applies above, identical to
    //              the aerial part of _10487/_10488/_10489, so the terminal write can select which
    //              matrix converts it. 2.04.00 folds the underwater light extinction into the sun
    //              ambient weight (_215 = atten * ambient7.y); the native product is used unchanged.
    float _rndx_ap_lut_x = ((_10431 * _215) * _10478);
    float _rndx_ap_lut_y = ((_10432 * _215) * _10479);
    float _rndx_ap_lut_z = ((_10433 * _215) * _10480);
    // RenoDX: <<< [Patch: SpectralAerialPerspective]
    _10490 = _10478 * _10428;
    _10491 = _10479 * _10429;
    _10492 = _10480 * _10430;
    _10527 = _156 + (_133 * _131);
    _10530 = _viewPos.x;
    _10531 = _viewPos.y;
    _10532 = _viewPos.z;
    _10534 = _waterDepthFieldSize.x;
    _10536 = (_10534 + -1.0f) * 0.5f;
    _10538 = _waterDepthMinMax.z;
    _10539 = 1.0f - _10538;
    if (and((_10536 > -0.0f), (_10539 < 0.0f))) {
      _10546 = __3__36__0__0__g_waterDepthBottom.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(0.5f, 0.5f), 0.0f);
      _10549 = _waterDepthDetailFieldSize.x;
      _10550 = _waterDepthDetailFieldSize.y;
      _10556 = _waterDepthMinMax.y;
      _10557 = _waterDepthMinMax.x;
      _10558 = _10556 - _10557;
      _10560 = (_10531 + _10538) - _10557;
      if (and(((_10549 * 0.5f) > 0.0f), ((_10550 * 0.5f) > 0.0f))) {
        _10570 = ((__3__36__0__0__g_waterDepthTopDetail.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(0.5f, 0.5f), 0.0f)).x);
      } else {
        _10570 = ((__3__36__0__0__g_waterDepthTop.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(0.5f, 0.5f), 0.0f)).x);
      }
      _10576 = select((_10570 < 1.0f), (_10560 - (_10570 * _10558)), -10000.0f);
      _10578 = select((_10546.x < 1.0f), (_10560 - (_10558 * _10546.x)), -10000.0f);
      _10580 = _isAirPocketRendered;
      if (!(_10580 == 0)) {
        _10585 = __3__36__0__0__g_airPocketDepthTop.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(0.5f, 0.5f), 0.0f);
        _10588 = __3__36__0__0__g_airPocketDepthBottom.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(0.5f, 0.5f), 0.0f);
        _10591 = _airPocketDepthMinMax.z;
        _10592 = _airPocketDepthMinMax.y;
        _10593 = _airPocketDepthMinMax.x;
        _10594 = _10592 - _10593;
        _10597 = (_10591 + _10531) - _10593;
        _10606 = select((_10585.x < 1.0f), (_10597 - (_10594 * _10585.x)), -10000.0f);
        _10607 = select((_10588.x < 1.0f), (_10597 - (_10594 * _10588.x)), -10000.0f);
      } else {
        _10606 = -10000.0f;
        _10607 = -10000.0f;
      }
      if (and(and((_10531 >= _10578), (_10531 < _10576)), or((_10531 > _10606), (_10531 < _10607)))) {
        _10620 = select((_10607 < _10578), 0.0f, 1.0f) * select((_10576 < _10606), 0.0f, 1.0f);
        _10633 = (_10620 * ((_10607 - _10576) + (select((_10531 < _10606), 0.0f, 1.0f) * (_10576 - _10607)))) + _10576;
        _10641 = true;
        _10642 = ((_10531 - _10633) - (((select((_10576 < _10607), 0.0f, 1.0f) * select((_10606 < _10576), 0.0f, 1.0f)) * (1.0f - _10620)) * (_10607 - _10633)));
      } else {
        _10641 = false;
        _10642 = 0.0f;
      }
    } else {
      _10641 = false;
      _10642 = 0.0f;
    }
    if (_10641) {
      _10644 = (_155 + (_132 * _131)) - _10530;
      _10646 = (_157 + (_134 * _131)) - _10532;
      _10647 = abs(_10644);
      _10649 = abs(_10646);
      if (and(and(((_10647 - _10536) < 0.0f), ((abs(_10527 - _10531) + _10539) < 0.0f)), ((_10649 - _10536) < 0.0f))) {
        _10659 = _waterDepthFieldSize.z;
        _10660 = _waterDepthFieldSize.w;
        _10662 = _10660 * _10646;
        _10663 = (_10659 * _10644) + 0.5f;
        _10664 = _10662 + 0.5f;
        if (!or((_10664 >= 1.0f), or((_10664 <= 0.0f), or((_10663 <= 0.0f), (_10663 >= 1.0f))))) {
          _10673 = 0.5f - _10662;
          _10676 = __3__36__0__0__g_waterDepthBottom.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_10663, _10673), 0.0f);
          _10679 = _waterDepthDetailFieldSize.x;
          _10680 = _waterDepthDetailFieldSize.y;
          _10686 = _waterDepthMinMax.y;
          _10687 = _waterDepthMinMax.x;
          _10688 = _10686 - _10687;
          _10690 = (_10531 + _10538) - _10687;
          if (and((_10647 < (_10679 * 0.5f)), (_10649 < (_10680 * 0.5f)))) {
            _10692 = _waterDepthDetailFieldSize.z;
            _10693 = _waterDepthDetailFieldSize.w;
            _10706 = ((__3__36__0__0__g_waterDepthTopDetail.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_10692 * _10644) + 0.5f), (0.5f - (_10693 * _10646))), 0.0f)).x);
          } else {
            _10706 = ((__3__36__0__0__g_waterDepthTop.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_10663, _10673), 0.0f)).x);
          }
          _10712 = select((_10706 < 1.0f), (_10690 - (_10706 * _10688)), -10000.0f);
          _10714 = select((_10676.x < 1.0f), (_10690 - (_10688 * _10676.x)), -10000.0f);
          _10716 = _isAirPocketRendered;
          if (!(_10716 == 0)) {
            _10720 = _airPocketDepthFieldSize.z;
            _10721 = _airPocketDepthFieldSize.w;
            _10724 = (_10720 * _10644) + 0.5f;
            _10725 = 0.5f - (_10721 * _10646);
            _10728 = __3__36__0__0__g_airPocketDepthTop.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_10724, _10725), 0.0f);
            _10731 = __3__36__0__0__g_airPocketDepthBottom.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_10724, _10725), 0.0f);
            _10734 = _airPocketDepthMinMax.z;
            _10735 = _airPocketDepthMinMax.y;
            _10736 = _airPocketDepthMinMax.x;
            _10737 = _10735 - _10736;
            _10740 = (_10734 + _10531) - _10736;
            _10749 = select((_10728.x < 1.0f), (_10740 - (_10737 * _10728.x)), -10000.0f);
            _10750 = select((_10731.x < 1.0f), (_10740 - (_10737 * _10731.x)), -10000.0f);
          } else {
            _10749 = -10000.0f;
            _10750 = -10000.0f;
          }
          if (and(and((_10527 >= _10714), (_10527 < _10712)), or((_10527 > _10749), (_10527 < _10750)))) {
            _10763 = select((_10750 < _10714), 0.0f, 1.0f) * select((_10712 < _10749), 0.0f, 1.0f);
            _10776 = (_10763 * ((_10750 - _10712) + (select((_10527 < _10749), 0.0f, 1.0f) * (_10712 - _10750)))) + _10712;
            _10784 = true;
            _10785 = ((_10527 - _10776) - (((select((_10712 < _10750), 0.0f, 1.0f) * select((_10749 < _10712), 0.0f, 1.0f)) * (1.0f - _10763)) * (_10750 - _10776)));
          } else {
            _10784 = false;
            _10785 = 0.0f;
          }
        } else {
          _10784 = false;
          _10785 = 0.0f;
        }
      } else {
        _10784 = false;
        _10785 = 0.0f;
      }
      _10792 = saturate(max(0.0f, select(_10784, (-0.0f - _10785), ((_10531 - _10527) - _10642))) * 2.0f);  // [sem: expr_sat]
      _10801 = (((1.0f - ((_10792 * _10792) * (3.0f - (_10792 * 2.0f)))) * 0.98f) + 0.02f);
    } else {
      _10801 = 1.0f;
    }
    _10806 = (((_10491 * 0.33951f) + (_10490 * 0.61312f)) + (_10492 * 0.04737f));
    _10807 = (((_10491 * 0.91636f) + (_10490 * 0.0702f)) + (_10492 * 0.01345f));
    _10808 = (((_10491 * 0.10958f) + (_10490 * 0.02062f)) + (_10492 * 0.8698f));
    // RenoDX: >>> [Patch: SpectralAerialPerspective] [Version: 1.16.00]
    // Description: Selects which matrix converts the aerial in-scatter written to the sky
    //              in-scatter target. The aerial LUT term is per-wavelength radiance at 680/550/440
    //              nm with no colour matrix applied yet, so it converts through
    //              SKY_SPECTRAL_TO_WORKING when enabled; its fused Mie share rides along, which the
    //              near-unit row sums keep within about one percent of the vanilla conversion. The
    //              ray-march accumulator (_10009/_10010/_10011) is already working-space colour and
    //              keeps the vanilla conversion the native code gives it. The adjacent extinction
    //              write below is a transmittance and stays vanilla in both states. Each Off arm is
    //              the complete native expression.
    _10809 = SPECTRAL_AERIAL_PERSPECTIVE
      ? (_10801 * (SKY_SPEC_DOT(0, _rndx_ap_lut_x, _rndx_ap_lut_y, _rndx_ap_lut_z) + SKY_VAN_DOT(0, _10009, _10010, _10011)))
      : (_10801 * (((_10488 * 0.33951f) + (_10487 * 0.61312f)) + (_10489 * 0.04737f)));
    _10810 = SPECTRAL_AERIAL_PERSPECTIVE
      ? (_10801 * (SKY_SPEC_DOT(1, _rndx_ap_lut_x, _rndx_ap_lut_y, _rndx_ap_lut_z) + SKY_VAN_DOT(1, _10009, _10010, _10011)))
      : (_10801 * (((_10488 * 0.91636f) + (_10487 * 0.0702f)) + (_10489 * 0.01345f)));
    _10811 = SPECTRAL_AERIAL_PERSPECTIVE
      ? (_10801 * (SKY_SPEC_DOT(2, _rndx_ap_lut_x, _rndx_ap_lut_y, _rndx_ap_lut_z) + SKY_VAN_DOT(2, _10009, _10010, _10011)))
      : (_10801 * (((_10488 * 0.10958f) + (_10487 * 0.02062f)) + (_10489 * 0.8698f)));
    // RenoDX: <<< [Patch: SpectralAerialPerspective]
  } else {
    _10806 = 1.0f;
    _10807 = 1.0f;
    _10808 = 1.0f;
    _10809 = 0.0f;
    _10810 = 0.0f;
    _10811 = 0.0f;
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
  float3 _inscatterBias = InscatterColorBias(_viewSunDot, _dawnDuskFactor, float3(_10806, _10807, _10808));
  _10809 *= _inscatterBias.x;
  _10810 *= _inscatterBias.y;
  _10811 *= _inscatterBias.z;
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
    float _sky_ext_lum = dot(float3(_10806, _10807, _10808), float3(0.2126f, 0.7152f, 0.0722f));
    float _sky_max_insc = max(0.0f, 1.0f - _sky_ext_lum) * 500.0f;
    float _sky_insc_lum = dot(float3(_10809, _10810, _10811), float3(0.2126f, 0.7152f, 0.0722f));
    if (_sky_insc_lum > _sky_max_insc && _sky_insc_lum > 0.0001f) {
      float _sky_clamp_scale = _sky_max_insc / _sky_insc_lum;
      _10809 *= _sky_clamp_scale;
      _10810 *= _sky_clamp_scale;
      _10811 *= _sky_clamp_scale;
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
    _10809 *= _nightSkyAtten;
    _10810 *= _nightSkyAtten;
    _10811 *= _nightSkyAtten;
  }
  // RenoDX: <<< [Patch: NightSkyAttenuation]
  __3__38__0__1__g_texSkyInscatterUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = float4(_10809, _10810, _10811, _79.x);
  __3__38__0__1__g_texSkyExtinctionUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = float4(_10806, _10807, _10808, 0.0f);
}
