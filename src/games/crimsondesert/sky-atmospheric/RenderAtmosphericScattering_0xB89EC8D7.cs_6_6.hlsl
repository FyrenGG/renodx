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
  float _272;
  int _320;
  float _321;
  float _322;
  int _323;
  float _463;
  float _464;
  bool _494;
  float _495;
  float _496;
  float _503;
  float _504;
  int _505;
  float _509;
  float _510;
  int _511;
  float _513;
  float _514;
  int _515;
  int _530;
  float _531;
  float _532;
  int _533;
  float _635;
  float _636;
  int _637;
  float _641;
  float _642;
  int _643;
  float _645;
  float _646;
  int _647;
  int _658;
  float _659;
  float _660;
  float _661;
  float _662;
  float _663;
  float _664;
  float _665;
  float _666;
  float _667;
  float _668;
  float _669;
  float _670;
  float _671;
  float _672;
  int _673;
  int _674;
  float _675;
  float _890;
  float _902;
  float _918;
  int _919;
  float _1074;
  float _1075;
  float _1197;
  float _1198;
  float _1199;
  float _1200;
  float _1201;
  float _1202;
  float _1203;
  float _1208;
  float _1209;
  float _1210;
  float _1211;
  float _1223;
  float _1224;
  float _1225;
  float _1226;
  float _1227;
  float _1228;
  float _1229;
  float _1254;
  float _1287;
  float _1295;
  float _1313;
  float _1317;
  float _1320;
  bool _1350;
  float _1427;
  float _1466;
  float _1480;
  float _1481;
  float _1482;
  float _1483;
  float _1484;
  float _1485;
  float _1548;
  float _1549;
  float _1550;
  float _1551;
  int _1552;
  float _1606;
  float _1607;
  float _1608;
  float _1609;
  int _1610;
  int _1611;
  float _1623;
  float _1670;
  float _1676;
  float _1819;
  float _1829;
  float _1838;
  float _1839;
  float _1840;
  float _1841;
  int _1842;
  float _2000;
  float _2001;
  float _2123;
  float _2124;
  float _2125;
  float _2126;
  float _2127;
  float _2128;
  float _2129;
  float _2134;
  float _2135;
  float _2136;
  float _2137;
  float _2149;
  float _2150;
  float _2151;
  float _2152;
  float _2153;
  float _2154;
  float _2155;
  float _2180;
  float _2213;
  float _2221;
  float _2269;
  float _2280;
  float _2281;
  float _2282;
  float _2283;
  float _2287;
  float _2288;
  float _2289;
  float _2290;
  float _2298;
  float _2299;
  float _2300;
  float _2303;
  float _2304;
  float _2305;
  float _2306;
  float _2321;
  float _2322;
  float _2323;
  float _2390;
  float _2391;
  float _2392;
  float _2393;
  float _2394;
  float _2395;
  float _2396;
  float _2397;
  int _2398;
  float _2499;
  float _2509;
  float _2529;
  float _2530;
  float _2531;
  float _2532;
  float _2533;
  float _2534;
  float _2535;
  float _2536;
  float _2540;
  float _2541;
  float _2542;
  float _2543;
  float _2544;
  float _2545;
  float _2546;
  float _2547;
  float _2560;
  float _2561;
  float _2562;
  float _2563;
  float _2564;
  float _2565;
  float _2566;
  float _2567;
  float _2636;
  float _2637;
  float _2638;
  float _2681;
  float _2682;
  float _2683;
  int _2727;
  float _2737;
  float _2738;
  int _2739;
  float _2804;
  float _2805;
  float _2809;
  float _2810;
  float _2840;
  int _2852;
  float _2853;
  float _2854;
  int _2855;
  float _2995;
  float _2996;
  bool _3026;
  float _3027;
  float _3028;
  float _3035;
  float _3036;
  int _3037;
  float _3041;
  float _3042;
  int _3043;
  float _3045;
  float _3046;
  int _3047;
  float _3060;
  float _3061;
  float _3062;
  float _3063;
  float _3064;
  float _3065;
  float _3066;
  float _3067;
  float _3068;
  int _3069;
  float _3270;
  float _3271;
  float _3283;
  int _3284;
  float _3438;
  float _3439;
  float _3561;
  float _3562;
  float _3563;
  float _3564;
  float _3565;
  float _3566;
  float _3567;
  float _3572;
  float _3573;
  float _3574;
  float _3575;
  float _3587;
  float _3588;
  float _3589;
  float _3590;
  float _3591;
  float _3592;
  float _3593;
  float _3618;
  float _3651;
  float _3659;
  float _3708;
  float _3713;
  float _3717;
  float _3720;
  float _3740;
  float _3752;
  float _3924;
  float _3936;
  float _3945;
  int _3946;
  float _4099;
  float _4100;
  float _4222;
  float _4223;
  float _4224;
  float _4225;
  float _4226;
  float _4227;
  float _4228;
  float _4233;
  float _4234;
  float _4235;
  float _4236;
  float _4248;
  float _4249;
  float _4250;
  float _4251;
  float _4252;
  float _4253;
  float _4254;
  float _4279;
  float _4312;
  float _4320;
  float _4370;
  float _4375;
  float _4379;
  float _4382;
  float _4513;
  float _4523;
  float _4529;
  int _4530;
  float _4683;
  float _4684;
  float _4806;
  float _4807;
  float _4808;
  float _4809;
  float _4810;
  float _4811;
  float _4812;
  float _4817;
  float _4818;
  float _4819;
  float _4820;
  float _4832;
  float _4833;
  float _4834;
  float _4835;
  float _4836;
  float _4837;
  float _4838;
  float _4863;
  float _4896;
  float _4904;
  float _4954;
  float _4959;
  float _4963;
  float _4966;
  float _4973;
  float _4974;
  float _5019;
  float _5050;
  float _5074;
  float _5075;
  float _5076;
  float _5088;
  float _5089;
  float _5090;
  float _5103;
  float _5104;
  float _5105;
  float _5555;
  float _5556;
  float _5557;
  float _5558;
  float _5559;
  float _5560;
  float _5574;
  int _5575;
  int _5576;
  float _5577;
  float _5578;
  float _5579;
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
  int _5591;
  int _5592;
  float _5619;
  float _5631;
  float _5680;
  float _5787;
  float _5827;
  float _5841;
  float _5842;
  float _5843;
  float _5844;
  float _5845;
  float _5846;
  float _6001;
  float _6013;
  float _6027;
  int _6028;
  float _6182;
  float _6183;
  float _6305;
  float _6306;
  float _6307;
  float _6308;
  float _6309;
  float _6310;
  float _6311;
  float _6316;
  float _6317;
  float _6318;
  float _6319;
  float _6331;
  float _6332;
  float _6333;
  float _6334;
  float _6335;
  float _6336;
  float _6337;
  float _6362;
  float _6395;
  float _6403;
  float _6451;
  float _6456;
  float _6460;
  float _6463;
  float _6561;
  float _6562;
  float _6563;
  int _6608;
  float _6618;
  float _6619;
  int _6620;
  float _6685;
  float _6686;
  float _6690;
  float _6691;
  float _6721;
  int _6733;
  float _6734;
  float _6735;
  int _6736;
  float _6876;
  float _6877;
  bool _6907;
  float _6908;
  float _6909;
  float _6916;
  float _6917;
  int _6918;
  float _6922;
  float _6923;
  int _6924;
  float _6926;
  float _6927;
  int _6928;
  float _6941;
  float _6942;
  float _6943;
  float _6944;
  float _6945;
  float _6946;
  float _6947;
  float _6948;
  float _6949;
  int _6950;
  float _7151;
  float _7152;
  float _7164;
  int _7165;
  float _7319;
  float _7320;
  float _7442;
  float _7443;
  float _7444;
  float _7445;
  float _7446;
  float _7447;
  float _7448;
  float _7453;
  float _7454;
  float _7455;
  float _7456;
  float _7468;
  float _7469;
  float _7470;
  float _7471;
  float _7472;
  float _7473;
  float _7474;
  float _7499;
  float _7532;
  float _7540;
  float _7589;
  float _7594;
  float _7598;
  float _7601;
  float _7621;
  float _7633;
  float _7805;
  float _7817;
  float _7826;
  int _7827;
  float _7980;
  float _7981;
  float _8103;
  float _8104;
  float _8105;
  float _8106;
  float _8107;
  float _8108;
  float _8109;
  float _8114;
  float _8115;
  float _8116;
  float _8117;
  float _8129;
  float _8130;
  float _8131;
  float _8132;
  float _8133;
  float _8134;
  float _8135;
  float _8160;
  float _8193;
  float _8201;
  float _8251;
  float _8256;
  float _8260;
  float _8263;
  float _8394;
  float _8404;
  float _8410;
  int _8411;
  float _8564;
  float _8565;
  float _8687;
  float _8688;
  float _8689;
  float _8690;
  float _8691;
  float _8692;
  float _8693;
  float _8698;
  float _8699;
  float _8700;
  float _8701;
  float _8713;
  float _8714;
  float _8715;
  float _8716;
  float _8717;
  float _8718;
  float _8719;
  float _8744;
  float _8777;
  float _8785;
  float _8835;
  float _8840;
  float _8844;
  float _8847;
  float _8854;
  float _8855;
  float _8900;
  float _8931;
  float _8944;
  float _9286;
  float _9287;
  float _9288;
  float _9289;
  float _9290;
  float _9291;
  float _9292;
  float _9293;
  float _9294;
  float _9295;
  float _9296;
  float _9297;
  float _9298;
  float _9299;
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
  float _9386;
  float _9493;
  float _9588;
  float _9594;
  float _9742;
  float _9802;
  float _9843;
  float _9848;
  float _9884;
  float _9885;
  float _9886;
  float _9887;
  float _9888;
  float _9889;
  float _9890;
  float _9891;
  float _9892;
  float _9893;
  float _9894;
  float _9895;
  float _9896;
  float _9897;
  float _9898;
  float _9899;
  float _9900;
  float _9901;
  float _9902;
  float _9903;
  float _9984;
  float _10091;
  float _10187;
  float _10193;
  float _10340;
  float _10400;
  float _10441;
  float _10446;
  float _10482;
  float _10483;
  float _10484;
  float _10485;
  float _10486;
  float _10487;
  float _10488;
  float _10489;
  float _10490;
  float _10639;
  float _10675;
  float _10676;
  bool _10710;
  float _10711;
  float _10775;
  float _10818;
  float _10819;
  bool _10853;
  float _10854;
  float _10870;
  float _10875;
  float _10876;
  float _10877;
  float _10878;
  float _10879;
  float _10880;
  bool _188;
  float _205;
  float _211;
  float _215;
  float _220;
  float _223;
  float _230;
  float _231;
  float _232;
  float _239;
  float _240;
  float _242;
  float _248;
  float _249;
  float _256;
  float _258;
  float _277;
  float _282;
  float _284;
  float _285;
  float _292;
  float _300;
  float _303;
  float _304;
  float _328;
  float _329;
  float _330;
  float _332;
  float _333;
  float _334;
  float _336;
  float _337;
  float _338;
  float _340;
  float _341;
  float _342;
  float _346;
  float _350;
  float _354;
  float _357;
  float _360;
  float _363;
  float _364;
  float _370;
  float _376;
  float _391;
  float _392;
  float _393;
  float _397;
  float _398;
  float _399;
  float _403;
  float _404;
  float _405;
  float _416;
  float _417;
  float _421;
  float _422;
  float _424;
  int _426;
  float _429;
  float _430;
  float _435;
  float _440;
  float _441;
  float _442;
  float _444;
  float _465;
  float _468;
  float _469;
  float _470;
  float _473;
  float _478;
  float _481;
  float _484;
  float _488;
  float _491;
  int _506;
  float _538;
  float _539;
  float _540;
  float _542;
  float _543;
  float _544;
  float _546;
  float _547;
  float _548;
  float _550;
  float _551;
  float _552;
  float _556;
  float _560;
  float _564;
  float _567;
  float _570;
  float _573;
  float _574;
  float _580;
  float _586;
  float _601;
  float _602;
  float _603;
  float _607;
  float _608;
  float _609;
  float _613;
  float _614;
  float _615;
  float _626;
  float _627;
  int _638;
  float _653;
  float _677;
  float _687;
  float _688;
  float _690;
  float _692;
  float _695;
  float _699;
  float _700;
  float _701;
  float4 _723;
  int _730;
  int _734;
  int _738;
  float _742;
  float _743;
  float _744;
  float _748;
  float _749;
  float _753;
  float _760;
  float _763;
  float _766;
  float _771;
  float _780;
  float _804;
  float _805;
  float _821;
  float _822;
  float _824;
  float _836;
  float _840;
  float _844;
  float _861;
  float _883;
  bool _892;
  int _907;
  bool _908;
  bool _914;
  float _928;
  float _929;
  float _930;
  float _932;
  float _933;
  float _934;
  float _936;
  float _937;
  float _938;
  float _940;
  float _941;
  float _942;
  float _946;
  float _950;
  float _954;
  float _956;
  float _962;
  float _966;
  float _969;
  float _972;
  float _977;
  float _1006;
  float _1011;
  float _1012;
  float _1014;
  float _1015;
  float _1016;
  float _1017;
  float _1019;
  float _1020;
  int _1022;
  int _1023;
  float _1025;
  float _1026;
  float _1027;
  float _1028;
  float _1030;
  float _1031;
  float _1032;
  float _1033;
  float _1035;
  float _1036;
  float _1037;
  float _1039;
  float _1040;
  float _1041;
  float _1043;
  float _1044;
  float _1045;
  float _1046;
  float _1052;
  float _1076;
  float _1077;
  float _1090;
  float _1094;
  float _1095;
  bool _1096;
  bool _1097;
  float _1101;
  float _1107;
  float _1110;
  float _1112;
  bool _1115;
  bool _1116;
  bool _1117;
  bool _1118;
  float _1128;
  float _1129;
  float _1140;
  float _1142;
  float _1143;
  float _1144;
  float _1149;
  float _1158;
  float _1161;
  float _1162;
  float _1163;
  float _1174;
  float _1176;
  float _1180;
  float _1187;
  float _1188;
  float _1189;
  float _1192;
  float _1195;
  float _1212;
  float _1213;
  float _1214;
  float _1232;
  float _1236;
  float _1259;
  bool _1262;
  bool _1263;
  bool _1264;
  bool _1265;
  float _1297;
  float _1303;
  int _1314;
  bool _1323;
  bool _1329;
  int _1331;
  uint _1334;
  float _1336;
  float _1359;
  float _1366;
  float _1367;
  float _1369;
  float _1370;
  float _1372;
  float _1373;
  float _1374;
  float _1375;
  float _1376;
  float _1379;
  float _1389;
  float _1397;
  float _1404;
  bool _1405;
  float _1429;
  float4 _1436;
  float4 _1472;
  float _1487;
  float _1488;
  float _1491;
  float _1498;
  float _1499;
  float _1500;
  float _1520;
  float _1524;
  float _1528;
  float _1529;
  float _1530;
  bool _1541;
  float _1557;
  float _1558;
  float _1559;
  float _1579;
  float _1583;
  float _1587;
  bool _1598;
  float _1643;
  float _1647;
  float _1651;
  float _1671;
  float _1685;
  float _1686;
  float _1695;
  float _1696;
  float _1699;
  float _1700;
  float _1704;
  float _1705;
  float _1706;
  float _1712;
  float _1736;
  float _1737;
  float _1753;
  float _1754;
  float _1756;
  float _1772;
  float _1776;
  float _1793;
  float _1812;
  float _1830;
  bool _1836;
  float _1851;
  float _1852;
  float _1853;
  float _1855;
  float _1856;
  float _1857;
  float _1859;
  float _1860;
  float _1861;
  float _1863;
  float _1864;
  float _1865;
  float _1869;
  float _1873;
  float _1877;
  float _1879;
  float _1885;
  float _1889;
  float _1892;
  float _1895;
  float _1900;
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
  float _1941;
  int _1943;
  int _1944;
  float _1946;
  float _1947;
  float _1948;
  float _1949;
  float _1951;
  float _1952;
  float _1953;
  float _1954;
  float _1956;
  float _1957;
  float _1958;
  float _1959;
  float _1961;
  float _1962;
  float _1963;
  float _1965;
  float _1966;
  float _1967;
  float _1968;
  float _1970;
  float _1971;
  float _1972;
  float _1978;
  float _2002;
  float _2003;
  float _2016;
  float _2020;
  float _2021;
  bool _2022;
  bool _2023;
  float _2027;
  float _2033;
  float _2036;
  float _2038;
  bool _2041;
  bool _2042;
  bool _2043;
  bool _2044;
  float _2054;
  float _2055;
  float _2066;
  float _2068;
  float _2069;
  float _2070;
  float _2075;
  float _2084;
  float _2087;
  float _2088;
  float _2089;
  float _2100;
  float _2102;
  float _2106;
  float _2113;
  float _2114;
  float _2115;
  float _2118;
  float _2121;
  float _2138;
  float _2139;
  float _2140;
  float _2158;
  float _2162;
  float _2185;
  bool _2188;
  bool _2189;
  bool _2190;
  bool _2191;
  float _2223;
  float _2229;
  float _2234;
  float _2241;
  float _2245;
  float _2271;
  int _2284;
  float _2293;
  float _2307;
  float _2316;
  float _2324;
  float _2326;
  float _2329;
  float _2335;
  float _2338;
  float _2339;
  float _2340;
  float _2341;
  float _2342;
  float _2368;
  float _2376;
  int _2384;
  float _2407;
  float _2408;
  float _2409;
  float _2411;
  float _2412;
  float _2413;
  float _2415;
  float _2416;
  float _2417;
  float _2419;
  float _2420;
  float _2421;
  float _2423;
  float _2424;
  float _2425;
  float _2426;
  float _2428;
  float _2430;
  float _2431;
  float _2433;
  float _2434;
  float _2435;
  float _2439;
  float _2443;
  float _2447;
  float _2449;
  float _2453;
  float _2454;
  float _2455;
  float _2456;
  float _2457;
  float _2458;
  float _2459;
  float _2470;
  float _2473;
  float _2474;
  float _2477;
  float _2479;
  float _2486;
  float _2496;
  float _2502;
  float _2510;
  int _2537;
  float _2550;
  float _2568;
  float _2570;
  float _2577;
  float _2578;
  float _2579;
  float _2594;
  float _2600;
  float _2608;
  float _2609;
  float _2612;
  float _2613;
  bool _2614;
  float _2640;
  float _2647;
  float _2648;
  float _2650;
  bool _2653;
  float _2654;
  float _2655;
  float _2656;
  bool _2657;
  float _2666;
  float _2669;
  float _2675;
  float _2697;
  float _2702;
  float _2704;
  float _2706;
  float _2712;
  float _2715;
  float _2716;
  float _2720;
  float _2748;
  float _2749;
  float _2750;
  float _2752;
  float _2753;
  float _2754;
  float _2756;
  float _2757;
  float _2758;
  float _2760;
  float _2761;
  float _2762;
  float _2766;
  float _2770;
  float _2774;
  float2 _2798;
  int _2806;
  float _2819;
  float _2825;
  float _2860;
  float _2861;
  float _2862;
  float _2864;
  float _2865;
  float _2866;
  float _2868;
  float _2869;
  float _2870;
  float _2872;
  float _2873;
  float _2874;
  float _2878;
  float _2882;
  float _2886;
  float _2889;
  float _2892;
  float _2895;
  float _2896;
  float _2902;
  float _2908;
  float _2923;
  float _2924;
  float _2925;
  float _2929;
  float _2930;
  float _2931;
  float _2935;
  float _2936;
  float _2937;
  float _2948;
  float _2949;
  float _2953;
  float _2954;
  float _2956;
  int _2958;
  float _2961;
  float _2962;
  float _2967;
  float _2972;
  float _2973;
  float _2974;
  float _2976;
  float _2997;
  float _3000;
  float _3001;
  float _3002;
  float _3005;
  float _3010;
  float _3013;
  float _3016;
  float _3020;
  float _3023;
  int _3038;
  float _3048;
  float _3052;
  int _3073;
  float _3074;
  float _3078;
  float _3083;
  float _3084;
  float _3088;
  float _3089;
  float _3093;
  float _3099;
  float _3104;
  bool _3105;
  float _3121;
  float _3126;
  float _3128;
  float _3129;
  float _3135;
  float _3179;
  float _3180;
  float _3196;
  float _3197;
  float _3199;
  float _3211;
  float _3215;
  float _3219;
  float _3238;
  float _3254;
  float _3257;
  float _3258;
  int _3275;
  bool _3281;
  float _3293;
  float _3294;
  float _3295;
  float _3297;
  float _3298;
  float _3299;
  float _3301;
  float _3302;
  float _3303;
  float _3305;
  float _3306;
  float _3307;
  float _3311;
  float _3315;
  float _3319;
  float _3321;
  float _3327;
  float _3331;
  float _3334;
  float _3337;
  float _3342;
  float _3371;
  float _3372;
  float _3373;
  float _3375;
  float _3376;
  float _3377;
  float _3378;
  float _3380;
  float _3381;
  float _3382;
  float _3383;
  int _3385;
  int _3386;
  float _3388;
  float _3389;
  float _3390;
  float _3391;
  float _3393;
  float _3394;
  float _3395;
  float _3396;
  float _3398;
  float _3399;
  float _3400;
  float _3401;
  float _3403;
  float _3404;
  float _3405;
  float _3407;
  float _3408;
  float _3409;
  float _3410;
  float _3416;
  float _3440;
  float _3441;
  float _3454;
  float _3458;
  float _3459;
  bool _3460;
  bool _3461;
  float _3465;
  float _3471;
  float _3474;
  float _3476;
  bool _3479;
  bool _3480;
  bool _3481;
  bool _3482;
  float _3492;
  float _3493;
  float _3504;
  float _3506;
  float _3507;
  float _3508;
  float _3513;
  float _3522;
  float _3525;
  float _3526;
  float _3527;
  float _3538;
  float _3540;
  float _3544;
  float _3551;
  float _3552;
  float _3553;
  float _3556;
  float _3559;
  float _3576;
  float _3577;
  float _3578;
  float _3596;
  float _3600;
  float _3623;
  bool _3626;
  bool _3627;
  bool _3628;
  bool _3629;
  float _3661;
  float _3667;
  float _3672;
  float _3680;
  float _3684;
  int _3714;
  float _3722;
  float _3741;
  float _3742;
  float _3743;
  float _3744;
  float _3745;
  float _3746;
  float _3747;
  float _3748;
  int _3749;
  float4 _3782;
  int _3786;
  float _3787;
  float _3788;
  float _3789;
  float _3790;
  float _3794;
  float _3799;
  float _3802;
  float _3805;
  float _3806;
  float _3808;
  float _3814;
  float _3838;
  float _3839;
  float _3855;
  float _3856;
  float _3858;
  float _3870;
  float _3874;
  float _3878;
  float _3895;
  float _3917;
  bool _3926;
  bool _3940;
  bool _3943;
  float _3954;
  float _3955;
  float _3956;
  float _3958;
  float _3959;
  float _3960;
  float _3962;
  float _3963;
  float _3964;
  float _3966;
  float _3967;
  float _3968;
  float _3972;
  float _3976;
  float _3980;
  float _3982;
  float _3988;
  float _3992;
  float _3995;
  float _3998;
  float _4003;
  float _4032;
  float _4033;
  float _4034;
  float _4036;
  float _4037;
  float _4038;
  float _4039;
  float _4041;
  float _4042;
  float _4043;
  float _4044;
  int _4046;
  int _4047;
  float _4049;
  float _4050;
  float _4051;
  float _4052;
  float _4054;
  float _4055;
  float _4056;
  float _4057;
  float _4059;
  float _4060;
  float _4061;
  float _4062;
  float _4064;
  float _4065;
  float _4066;
  float _4068;
  float _4069;
  float _4070;
  float _4071;
  float _4077;
  float _4101;
  float _4102;
  float _4115;
  float _4119;
  float _4120;
  bool _4121;
  bool _4122;
  float _4126;
  float _4132;
  float _4135;
  float _4137;
  bool _4140;
  bool _4141;
  bool _4142;
  bool _4143;
  float _4153;
  float _4154;
  float _4165;
  float _4167;
  float _4168;
  float _4169;
  float _4174;
  float _4183;
  float _4186;
  float _4187;
  float _4188;
  float _4199;
  float _4201;
  float _4205;
  float _4212;
  float _4213;
  float _4214;
  float _4217;
  float _4220;
  float _4237;
  float _4238;
  float _4239;
  float _4257;
  float _4261;
  float _4284;
  bool _4287;
  bool _4288;
  bool _4289;
  bool _4290;
  float _4322;
  float _4328;
  float _4333;
  float _4342;
  float _4346;
  int _4376;
  float _4385;
  float _4386;
  float _4387;
  float _4391;
  float _4396;
  float _4403;
  float _4427;
  float _4428;
  float _4444;
  float _4445;
  float _4447;
  float _4459;
  float _4463;
  float _4467;
  float _4484;
  float _4506;
  bool _4527;
  float _4538;
  float _4539;
  float _4540;
  float _4542;
  float _4543;
  float _4544;
  float _4546;
  float _4547;
  float _4548;
  float _4550;
  float _4551;
  float _4552;
  float _4556;
  float _4560;
  float _4564;
  float _4566;
  float _4572;
  float _4576;
  float _4579;
  float _4582;
  float _4587;
  float _4616;
  float _4617;
  float _4618;
  float _4620;
  float _4621;
  float _4622;
  float _4623;
  float _4625;
  float _4626;
  float _4627;
  float _4628;
  int _4630;
  int _4631;
  float _4633;
  float _4634;
  float _4635;
  float _4636;
  float _4638;
  float _4639;
  float _4640;
  float _4641;
  float _4643;
  float _4644;
  float _4645;
  float _4646;
  float _4648;
  float _4649;
  float _4650;
  float _4652;
  float _4653;
  float _4654;
  float _4655;
  float _4661;
  float _4685;
  float _4686;
  float _4699;
  float _4703;
  float _4704;
  bool _4705;
  bool _4706;
  float _4710;
  float _4716;
  float _4719;
  float _4721;
  bool _4724;
  bool _4725;
  bool _4726;
  bool _4727;
  float _4737;
  float _4738;
  float _4749;
  float _4751;
  float _4752;
  float _4753;
  float _4758;
  float _4767;
  float _4770;
  float _4771;
  float _4772;
  float _4783;
  float _4785;
  float _4789;
  float _4796;
  float _4797;
  float _4798;
  float _4801;
  float _4804;
  float _4821;
  float _4822;
  float _4823;
  float _4841;
  float _4845;
  float _4868;
  bool _4871;
  bool _4872;
  bool _4873;
  bool _4874;
  float _4906;
  float _4912;
  float _4917;
  float _4926;
  float _4930;
  int _4960;
  float _4975;
  float _4979;
  float _4987;
  float _4996;
  float _5021;
  float2 _5024;
  float _5027;
  float2 _5051;
  bool _5061;
  float _5063;
  float _5077;
  float _5083;
  float _5092;
  float _5110;
  float _5115;
  float _5116;
  float _5117;
  float _5118;
  float _5119;
  float _5120;
  float _5127;
  float _5130;
  float _5132;
  float _5139;
  float _5140;
  float _5141;
  float _5150;
  float _5151;
  float _5152;
  float _5153;
  float _5154;
  float _5156;
  float _5157;
  float _5159;
  float _5160;
  float _5165;
  float _5166;
  float _5167;
  float _5180;
  float _5181;
  float _5182;
  float _5183;
  float _5184;
  float _5185;
  float _5186;
  float _5187;
  float _5194;
  float _5198;
  float _5202;
  float _5204;
  float _5212;
  float _5218;
  float _5225;
  float _5231;
  float _5241;
  float _5248;
  float _5251;
  float _5254;
  float _5257;
  float _5287;
  float _5296;
  float _5297;
  float _5298;
  float _5317;
  float _5335;
  float _5340;
  float _5343;
  float _5348;
  float _5351;
  float _5356;
  float _5357;
  float _5359;
  float _5360;
  float _5361;
  float _5363;
  float _5365;
  float _5370;
  float _5371;
  float _5372;
  float _5389;
  float _5400;
  float _5406;
  float _5412;
  float _5429;
  float _5437;
  float _5445;
  float _5449;
  float _5450;
  float _5463;
  float _5464;
  float _5467;
  float _5468;
  float _5475;
  float _5476;
  float _5477;
  float _5495;
  float _5497;
  float _5498;
  float _5502;
  float _5506;
  float _5519;
  float _5520;
  float _5527;
  float _5528;
  float _5529;
  float _5561;
  uint _5593;
  float _5601;
  float _5607;
  float _5611;
  float _5623;
  float _5637;
  float _5638;
  float _5640;
  float _5641;
  float _5642;
  float _5643;
  float _5651;
  float _5652;
  float4 _5656;
  float _5668;
  float _5672;
  float _5681;
  float _5710;
  int _5713;
  float _5722;
  float _5725;
  float _5726;
  float _5727;
  float _5729;
  float _5730;
  float _5732;
  float _5733;
  float _5734;
  float _5735;
  float _5736;
  float _5739;
  float _5749;
  float _5757;
  float _5764;
  bool _5765;
  float _5789;
  float4 _5797;
  float4 _5833;
  float _5855;
  float _5856;
  float _5865;
  float _5866;
  float _5870;
  float _5871;
  float _5874;
  float _5875;
  float _5881;
  float _5882;
  float _5885;
  float _5888;
  float _5891;
  float _5898;
  float _5921;
  float _5922;
  float _5936;
  float _5937;
  float _5939;
  float _5955;
  float _5959;
  float _5976;
  float _5994;
  int _6018;
  bool _6025;
  float _6037;
  float _6038;
  float _6039;
  float _6041;
  float _6042;
  float _6043;
  float _6045;
  float _6046;
  float _6047;
  float _6049;
  float _6050;
  float _6051;
  float _6055;
  float _6059;
  float _6063;
  float _6065;
  float _6071;
  float _6075;
  float _6078;
  float _6081;
  float _6086;
  float _6115;
  float _6116;
  float _6117;
  float _6119;
  float _6120;
  float _6121;
  float _6122;
  float _6124;
  float _6125;
  float _6126;
  float _6127;
  int _6129;
  int _6130;
  float _6132;
  float _6133;
  float _6134;
  float _6135;
  float _6137;
  float _6138;
  float _6139;
  float _6140;
  float _6142;
  float _6143;
  float _6144;
  float _6145;
  float _6147;
  float _6148;
  float _6149;
  float _6151;
  float _6152;
  float _6153;
  float _6154;
  float _6160;
  float _6184;
  float _6185;
  float _6198;
  float _6202;
  float _6203;
  bool _6204;
  bool _6205;
  float _6209;
  float _6215;
  float _6218;
  float _6220;
  bool _6223;
  bool _6224;
  bool _6225;
  bool _6226;
  float _6236;
  float _6237;
  float _6248;
  float _6250;
  float _6251;
  float _6252;
  float _6257;
  float _6266;
  float _6269;
  float _6270;
  float _6271;
  float _6282;
  float _6284;
  float _6288;
  float _6295;
  float _6296;
  float _6297;
  float _6300;
  float _6303;
  float _6320;
  float _6321;
  float _6322;
  float _6340;
  float _6344;
  float _6367;
  bool _6370;
  bool _6371;
  bool _6372;
  bool _6373;
  float _6405;
  float _6411;
  float _6416;
  float _6423;
  float _6427;
  int _6457;
  float _6467;
  float _6470;
  float _6476;
  float _6477;
  float _6478;
  float _6479;
  float _6480;
  float _6481;
  float _6502;
  float _6510;
  float _6527;
  float _6528;
  float _6530;
  bool _6533;
  float _6534;
  float _6535;
  float _6536;
  bool _6537;
  float _6546;
  float _6549;
  float _6555;
  float _6578;
  float _6583;
  float _6585;
  float _6587;
  float _6593;
  float _6596;
  float _6597;
  float _6601;
  float _6629;
  float _6630;
  float _6631;
  float _6633;
  float _6634;
  float _6635;
  float _6637;
  float _6638;
  float _6639;
  float _6641;
  float _6642;
  float _6643;
  float _6647;
  float _6651;
  float _6655;
  float2 _6679;
  int _6687;
  float _6700;
  float _6706;
  float _6741;
  float _6742;
  float _6743;
  float _6745;
  float _6746;
  float _6747;
  float _6749;
  float _6750;
  float _6751;
  float _6753;
  float _6754;
  float _6755;
  float _6759;
  float _6763;
  float _6767;
  float _6770;
  float _6773;
  float _6776;
  float _6777;
  float _6783;
  float _6789;
  float _6804;
  float _6805;
  float _6806;
  float _6810;
  float _6811;
  float _6812;
  float _6816;
  float _6817;
  float _6818;
  float _6829;
  float _6830;
  float _6834;
  float _6835;
  float _6837;
  int _6839;
  float _6842;
  float _6843;
  float _6848;
  float _6853;
  float _6854;
  float _6855;
  float _6857;
  float _6878;
  float _6881;
  float _6882;
  float _6883;
  float _6886;
  float _6891;
  float _6894;
  float _6897;
  float _6901;
  float _6904;
  int _6919;
  float _6929;
  float _6933;
  int _6954;
  float _6955;
  float _6959;
  float _6964;
  float _6965;
  float _6969;
  float _6970;
  float _6974;
  float _6980;
  float _6985;
  bool _6986;
  float _7002;
  float _7007;
  float _7009;
  float _7010;
  float _7016;
  float _7060;
  float _7061;
  float _7077;
  float _7078;
  float _7080;
  float _7092;
  float _7096;
  float _7100;
  float _7119;
  float _7135;
  float _7138;
  float _7139;
  int _7156;
  bool _7162;
  float _7174;
  float _7175;
  float _7176;
  float _7178;
  float _7179;
  float _7180;
  float _7182;
  float _7183;
  float _7184;
  float _7186;
  float _7187;
  float _7188;
  float _7192;
  float _7196;
  float _7200;
  float _7202;
  float _7208;
  float _7212;
  float _7215;
  float _7218;
  float _7223;
  float _7252;
  float _7253;
  float _7254;
  float _7256;
  float _7257;
  float _7258;
  float _7259;
  float _7261;
  float _7262;
  float _7263;
  float _7264;
  int _7266;
  int _7267;
  float _7269;
  float _7270;
  float _7271;
  float _7272;
  float _7274;
  float _7275;
  float _7276;
  float _7277;
  float _7279;
  float _7280;
  float _7281;
  float _7282;
  float _7284;
  float _7285;
  float _7286;
  float _7288;
  float _7289;
  float _7290;
  float _7291;
  float _7297;
  float _7321;
  float _7322;
  float _7335;
  float _7339;
  float _7340;
  bool _7341;
  bool _7342;
  float _7346;
  float _7352;
  float _7355;
  float _7357;
  bool _7360;
  bool _7361;
  bool _7362;
  bool _7363;
  float _7373;
  float _7374;
  float _7385;
  float _7387;
  float _7388;
  float _7389;
  float _7394;
  float _7403;
  float _7406;
  float _7407;
  float _7408;
  float _7419;
  float _7421;
  float _7425;
  float _7432;
  float _7433;
  float _7434;
  float _7437;
  float _7440;
  float _7457;
  float _7458;
  float _7459;
  float _7477;
  float _7481;
  float _7504;
  bool _7507;
  bool _7508;
  bool _7509;
  bool _7510;
  float _7542;
  float _7548;
  float _7553;
  float _7561;
  float _7565;
  int _7595;
  float _7603;
  float _7622;
  float _7623;
  float _7624;
  float _7625;
  float _7626;
  float _7627;
  float _7628;
  float _7629;
  int _7630;
  float4 _7663;
  int _7667;
  float _7668;
  float _7669;
  float _7670;
  float _7671;
  float _7675;
  float _7680;
  float _7683;
  float _7686;
  float _7687;
  float _7689;
  float _7695;
  float _7719;
  float _7720;
  float _7736;
  float _7737;
  float _7739;
  float _7751;
  float _7755;
  float _7759;
  float _7776;
  float _7798;
  bool _7807;
  bool _7821;
  bool _7824;
  float _7835;
  float _7836;
  float _7837;
  float _7839;
  float _7840;
  float _7841;
  float _7843;
  float _7844;
  float _7845;
  float _7847;
  float _7848;
  float _7849;
  float _7853;
  float _7857;
  float _7861;
  float _7863;
  float _7869;
  float _7873;
  float _7876;
  float _7879;
  float _7884;
  float _7913;
  float _7914;
  float _7915;
  float _7917;
  float _7918;
  float _7919;
  float _7920;
  float _7922;
  float _7923;
  float _7924;
  float _7925;
  int _7927;
  int _7928;
  float _7930;
  float _7931;
  float _7932;
  float _7933;
  float _7935;
  float _7936;
  float _7937;
  float _7938;
  float _7940;
  float _7941;
  float _7942;
  float _7943;
  float _7945;
  float _7946;
  float _7947;
  float _7949;
  float _7950;
  float _7951;
  float _7952;
  float _7958;
  float _7982;
  float _7983;
  float _7996;
  float _8000;
  float _8001;
  bool _8002;
  bool _8003;
  float _8007;
  float _8013;
  float _8016;
  float _8018;
  bool _8021;
  bool _8022;
  bool _8023;
  bool _8024;
  float _8034;
  float _8035;
  float _8046;
  float _8048;
  float _8049;
  float _8050;
  float _8055;
  float _8064;
  float _8067;
  float _8068;
  float _8069;
  float _8080;
  float _8082;
  float _8086;
  float _8093;
  float _8094;
  float _8095;
  float _8098;
  float _8101;
  float _8118;
  float _8119;
  float _8120;
  float _8138;
  float _8142;
  float _8165;
  bool _8168;
  bool _8169;
  bool _8170;
  bool _8171;
  float _8203;
  float _8209;
  float _8214;
  float _8223;
  float _8227;
  int _8257;
  float _8266;
  float _8267;
  float _8268;
  float _8272;
  float _8277;
  float _8284;
  float _8308;
  float _8309;
  float _8325;
  float _8326;
  float _8328;
  float _8340;
  float _8344;
  float _8348;
  float _8365;
  float _8387;
  bool _8408;
  float _8419;
  float _8420;
  float _8421;
  float _8423;
  float _8424;
  float _8425;
  float _8427;
  float _8428;
  float _8429;
  float _8431;
  float _8432;
  float _8433;
  float _8437;
  float _8441;
  float _8445;
  float _8447;
  float _8453;
  float _8457;
  float _8460;
  float _8463;
  float _8468;
  float _8497;
  float _8498;
  float _8499;
  float _8501;
  float _8502;
  float _8503;
  float _8504;
  float _8506;
  float _8507;
  float _8508;
  float _8509;
  int _8511;
  int _8512;
  float _8514;
  float _8515;
  float _8516;
  float _8517;
  float _8519;
  float _8520;
  float _8521;
  float _8522;
  float _8524;
  float _8525;
  float _8526;
  float _8527;
  float _8529;
  float _8530;
  float _8531;
  float _8533;
  float _8534;
  float _8535;
  float _8536;
  float _8542;
  float _8566;
  float _8567;
  float _8580;
  float _8584;
  float _8585;
  bool _8586;
  bool _8587;
  float _8591;
  float _8597;
  float _8600;
  float _8602;
  bool _8605;
  bool _8606;
  bool _8607;
  bool _8608;
  float _8618;
  float _8619;
  float _8630;
  float _8632;
  float _8633;
  float _8634;
  float _8639;
  float _8648;
  float _8651;
  float _8652;
  float _8653;
  float _8664;
  float _8666;
  float _8670;
  float _8677;
  float _8678;
  float _8679;
  float _8682;
  float _8685;
  float _8702;
  float _8703;
  float _8704;
  float _8722;
  float _8726;
  float _8749;
  bool _8752;
  bool _8753;
  bool _8754;
  bool _8755;
  float _8787;
  float _8793;
  float _8798;
  float _8807;
  float _8811;
  int _8841;
  float _8856;
  float _8860;
  float _8868;
  float _8877;
  float _8902;
  float2 _8905;
  float _8908;
  float2 _8932;
  float _8953;
  float _8954;
  float _8955;
  float _8956;
  float _8957;
  float _8958;
  float _8965;
  float _8968;
  float _8970;
  float _8977;
  float _8978;
  float _8988;
  float _8989;
  float _8990;
  float _8992;
  float _8994;
  float _8997;
  float _9003;
  float _9004;
  float _9005;
  float _9018;
  float _9019;
  float _9020;
  float _9021;
  float _9022;
  float _9023;
  float _9024;
  float _9031;
  float _9035;
  float _9036;
  float _9040;
  float _9045;
  float _9051;
  float _9058;
  float _9064;
  float _9073;
  float _9080;
  float _9081;
  float _9083;
  float _9085;
  float _9093;
  float _9097;
  float _9118;
  float _9127;
  float _9128;
  float _9129;
  float _9142;
  float _9143;
  float _9144;
  float _9148;
  float _9153;
  float _9158;
  float _9164;
  float _9165;
  float _9169;
  float _9175;
  float _9179;
  float _9185;
  float _9188;
  float _9192;
  float _9201;
  float _9202;
  float _9203;
  float _9216;
  float _9217;
  float _9218;
  float _9219;
  float _9230;
  float _9236;
  float _9242;
  float _9320;
  float _9321;
  float _9322;
  float _9329;
  float _9335;
  float _9336;
  float _9337;
  float _9338;
  float _9341;
  float _9343;
  float _9346;
  float _9348;
  float _9350;
  float _9356;
  float _9357;
  float _9363;
  bool _9364;
  float _9388;
  float _9393;
  float4 _9396;
  float4 _9401;
  float _9408;
  float _9409;
  float _9413;
  float _9419;
  float _9420;
  float _9427;
  float _9428;
  float4 _9433;
  float4 _9438;
  float _9442;
  float _9448;
  float _9449;
  float _9450;
  float _9451;
  float _9454;
  float _9457;
  float _9464;
  float _9470;
  bool _9471;
  float _9495;
  float _9500;
  float4 _9501;
  float4 _9505;
  float4 _9515;
  float4 _9519;
  float _9532;
  float _9533;
  float _9534;
  float _9535;
  float _9536;
  float _9542;
  float _9549;
  float _9550;
  float _9552;
  float _9553;
  float _9554;
  float _9555;
  float _9556;
  float _9577;
  float _9578;
  float _9579;
  float _9580;
  float _9581;
  float _9582;
  bool _9583;
  bool _9589;
  float _9625;
  float _9631;
  float _9638;
  float _9643;
  float _9650;
  float _9651;
  float _9652;
  float _9655;
  float _9675;
  float _9676;
  float _9682;
  float _9685;
  float _9688;
  float _9694;
  float _9695;
  float _9696;
  float _9720;
  float _9747;
  float4 _9748;
  float4 _9752;
  float _9757;
  float _9758;
  float _9768;
  float4 _9772;
  float4 _9776;
  float _9807;
  float4 _9808;
  float4 _9812;
  float4 _9822;
  float4 _9826;
  float _9851;
  float _9852;
  float _9909;
  float _9910;
  float _9914;
  float _9918;
  float _9919;
  float _9926;
  float _9927;
  float _9933;
  float _9934;
  float _9935;
  float _9936;
  float _9939;
  float _9941;
  float _9944;
  float _9946;
  float _9948;
  float _9954;
  float _9955;
  float _9961;
  bool _9962;
  float _9986;
  float _9991;
  float4 _9994;
  float4 _9999;
  float _10006;
  float _10007;
  float _10011;
  float _10017;
  float _10018;
  float _10025;
  float _10026;
  float4 _10031;
  float4 _10036;
  float _10040;
  float _10046;
  float _10047;
  float _10048;
  float _10049;
  float _10052;
  float _10055;
  float _10062;
  float _10068;
  bool _10069;
  float _10093;
  float _10098;
  float4 _10099;
  float4 _10103;
  float4 _10113;
  float4 _10117;
  float _10130;
  float _10131;
  float _10132;
  float _10133;
  float _10134;
  float _10135;
  float _10141;
  float _10148;
  float _10149;
  float _10151;
  float _10152;
  float _10153;
  float _10154;
  float _10155;
  float _10176;
  float _10177;
  float _10178;
  float _10179;
  float _10180;
  float _10181;
  bool _10182;
  bool _10188;
  float _10224;
  float _10230;
  float _10237;
  float _10242;
  float _10249;
  float _10250;
  float _10251;
  float _10254;
  float _10274;
  float _10275;
  float _10280;
  float _10283;
  float _10286;
  float _10292;
  float _10293;
  float _10294;
  float _10318;
  float _10345;
  float4 _10346;
  float4 _10350;
  float _10355;
  float _10356;
  float _10366;
  float4 _10370;
  float4 _10374;
  float _10405;
  float4 _10406;
  float4 _10410;
  float4 _10420;
  float4 _10424;
  float _10449;
  float _10450;
  float _10524;
  float _10535;
  float _10536;
  float _10537;
  float _10556;
  float _10557;
  float _10558;
  float _10559;
  float _10560;
  float _10561;
  float _10596;
  float _10605;
  float _10608;
  float _10615;
  float _10627;
  float _10629;
  float _10645;
  float _10647;
  float _10654;
  float _10657;
  float _10663;
  float _10666;
  float _10689;
  float _10702;
  float _10713;
  float _10715;
  float _10716;
  float _10718;
  float _10731;
  float _10732;
  float _10733;
  float _10742;
  float _10745;
  float _10757;
  float _10759;
  float _10781;
  float _10783;
  float _10793;
  float _10794;
  float _10797;
  float _10800;
  float _10806;
  float _10809;
  float _10832;
  float _10845;
  float _10861;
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
    _188 = (_underwaterLightExtinction == 0.0f);
    if (!_188) {
      // [sem: expr_sat]
      _201 = saturate(((_atmosphereSeaBaseline - _underwaterExtinctionStartDepth) - _viewPos.y) / (_underwaterExtinctionEndDepth - _underwaterExtinctionStartDepth));
    } else {
      _201 = 0.0f;  // [sem: expr_sat]
    }
    _205 = -0.0f - (_underwatertExtinctionScale.x * _underwaterLightExtinction);
    _211 = min(_inverseExposureBoostMax, max(1.0f, _exposure0.x));
    _215 = exp2(((_201 * _205) / _211) * 1.442695f) * _precomputedAmbient7.y;
    _220 = dot(float3(_132, _133, _134), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z));
    _223 = _cloudPhaseConstFront * _cloudPhaseConstFront;
    _230 = (_220 * _220) + 1.0f;
    _231 = _223 + 1.0f;
    _232 = _220 * 2.0f;
    _239 = (((1.0f - _223) * 3.0f) / ((_223 + 2.0f) * 2.0f)) * 0.07957747f;
    _240 = (_230 / exp2(log2(_231 - (_cloudPhaseConstFront * _232)) * 1.5f)) * _239;
    _242 = _cloudPhaseConstBack * _cloudPhaseConstBack;
    _248 = _242 + 1.0f;
    _249 = _cloudPhaseConstBack * -2.0f;
    _256 = (((1.0f - _242) * 3.0f) / ((_242 + 2.0f) * 2.0f)) * 0.039788734f;
    _258 = ((_230 / exp2(log2(_248 - (_249 * _220)) * 1.5f)) * _256) + _240;
    if (!_188) {
      // [sem: expr_sat]
      _272 = saturate(((_atmosphereSeaBaseline - _underwaterExtinctionStartDepth) - _viewPos.y) / (_underwaterExtinctionEndDepth - _underwaterExtinctionStartDepth));
    } else {
      _272 = 0.0f;  // [sem: expr_sat]
    }
    _277 = exp2(((_272 * _205) / _211) * 1.442695f) * _precomputedAmbient7.w;
    _282 = dot(float3(_132, _133, _134), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z));
    _284 = (_282 * _282) + 1.0f;
    _285 = _282 * 2.0f;
    _292 = (_284 / exp2(log2(_231 - (_285 * _cloudPhaseConstFront)) * 1.5f)) * _239;
    _300 = ((_284 / exp2(log2(_248 - (_249 * _282)) * 1.5f)) * _256) + _292;
    _303 = min(_cloudVisibleRange, _cloudVisibleRange);
    _304 = select(_148, _181, _131);
    if (_renderFlags.x > 0.5f) {
      if (!((uint)((int)((uint)((uint)(_cloudDensityVolumeInfo.x)) + (uint)(-1))) > (uint)15)) {
        if ((_cloudDensityVolumeInfo.y & 1) == 0) {
          _513 = 0.0f;
          _514 = 3.4028235e+38f;
          _515 = ((int)((uint)((uint)(1) << (_cloudDensityVolumeInfo.x & 31)) + (uint)(-1)));
        } else {
          _320 = 0;
          _321 = 3.4028235e+38f;
          _322 = 0.0f;
          _323 = 0;
          while(true) {
            if ((uint)_320 < (uint)_cloudDensityVolumeInfo.x) {
              _328 = __3__37__0__0__g_cloudDensityVolumes[_320]._relativeWorldToLocal[0].x;
              _329 = __3__37__0__0__g_cloudDensityVolumes[_320]._relativeWorldToLocal[1].x;
              _330 = __3__37__0__0__g_cloudDensityVolumes[_320]._relativeWorldToLocal[2].x;
              _332 = __3__37__0__0__g_cloudDensityVolumes[_320]._relativeWorldToLocal[0].y;
              _333 = __3__37__0__0__g_cloudDensityVolumes[_320]._relativeWorldToLocal[1].y;
              _334 = __3__37__0__0__g_cloudDensityVolumes[_320]._relativeWorldToLocal[2].y;
              _336 = __3__37__0__0__g_cloudDensityVolumes[_320]._relativeWorldToLocal[0].z;
              _337 = __3__37__0__0__g_cloudDensityVolumes[_320]._relativeWorldToLocal[1].z;
              _338 = __3__37__0__0__g_cloudDensityVolumes[_320]._relativeWorldToLocal[2].z;
              _340 = __3__37__0__0__g_cloudDensityVolumes[_320]._relativeWorldToLocal[0].w;
              _341 = __3__37__0__0__g_cloudDensityVolumes[_320]._relativeWorldToLocal[1].w;
              _342 = __3__37__0__0__g_cloudDensityVolumes[_320]._relativeWorldToLocal[2].w;
              _346 = mad(_336, _viewPos.z, mad(_332, _viewPos.y, (_328 * _viewPos.x))) + _340;
              _350 = mad(_337, _viewPos.z, mad(_333, _viewPos.y, (_329 * _viewPos.x))) + _341;
              _354 = mad(_338, _viewPos.z, mad(_334, _viewPos.y, (_330 * _viewPos.x))) + _342;
              _357 = mad(_336, _134, mad(_332, _133, (_328 * _132)));
              _360 = mad(_337, _134, mad(_333, _133, (_329 * _132)));
              _363 = mad(_338, _134, mad(_334, _133, (_330 * _132)));
              _364 = abs(_357);
              if (!(_364 < 1e-06f) || !(abs(_346) > 0.5f)) {
                _370 = abs(_360);
                if (!(_370 < 1e-06f) || !(abs(_350) > 0.5f)) {
                  _376 = abs(_363);
                  if (!(_376 < 1e-06f) || !(abs(_354) > 0.5f)) {
                    _391 = max(_364, 1e-06f) * select((_357 < 0.0f), -1.0f, 1.0f);
                    _392 = max(_370, 1e-06f) * select((_360 < 0.0f), -1.0f, 1.0f);
                    _393 = max(_376, 1e-06f) * select((_363 < 0.0f), -1.0f, 1.0f);
                    _397 = (-0.5f - _346) / _391;
                    _398 = (-0.5f - _350) / _392;
                    _399 = (-0.5f - _354) / _393;
                    _403 = (0.5f - _346) / _391;
                    _404 = (0.5f - _350) / _392;
                    _405 = (0.5f - _354) / _393;
                    _416 = max(max(max(min(_397, _403), min(_398, _404)), min(_399, _405)), 0.0f);
                    _417 = min(min(min(max(_397, _403), max(_398, _404)), max(_399, _405)), _304);
                    if (!(_417 < _416)) {
                      _421 = __3__37__0__0__g_cloudDensityVolumes[_320]._shapeParameter.z;
                      _422 = __3__37__0__0__g_cloudDensityVolumes[_320]._shapeParameter.w;
                      _424 = __3__37__0__0__g_cloudDensityVolumes[_320]._macroNoiseParameter.y;
                      _426 = __3__37__0__0__g_cloudDensityVolumes[_320]._modeParameter.x;
                      _429 = __3__37__0__0__g_cloudDensityVolumes[_320]._tornadoParameter.x;
                      _430 = __3__37__0__0__g_cloudDensityVolumes[_320]._tornadoParameter.y;
                      _435 = (max(_424, 0.0f) * 0.5f) + (max(_422, 0.0001f) - _421);
                      if (_426 == 1) {
                        _440 = __3__37__0__0__g_cloudDensityVolumes[_320]._animationParameter.x;
                        _441 = __3__37__0__0__g_cloudDensityVolumes[_320]._spiralParameter.z;
                        _442 = __3__37__0__0__g_cloudDensityVolumes[_320]._spiralParameter.y;
                        _444 = __3__37__0__0__g_cloudDensityVolumes[_320]._vortexParameter.w;
                        _463 = (((_435 + 1.001f) + max(_440, 0.0f)) + (max(_444, 0.0f) * 0.5f));
                        _464 = (1.0f / max(max(_442, _441), 0.0001f));
                      } else {
                        if (_426 == 2) {
                          _463 = ((_435 + 0.001f) + max(max(_429, _430), 0.0001f));
                          _464 = 0.0f;
                        } else {
                          _463 = (_435 + 1.001f);
                          _464 = 1.0f;
                        }
                      }
                      _465 = _463 * 0.5f;
                      if (!(_465 <= 0.0f)) {
                        _468 = _464 * _350;
                        _469 = _464 * _360;
                        _470 = dot(float3(_357, _469, _363), float3(_357, _469, _363));
                        _473 = dot(float3(_346, _468, _354), float3(_346, _468, _354)) - (_465 * _465);
                        if (_470 < 1e-12f) {
                          _494 = (_473 < 0.0f);
                          _495 = _416;
                          _496 = _417;
                          if (_494) {
                            _503 = min(_321, _495);
                            _504 = max(_322, _496);
                            _505 = ((int)(_323) | (int)((int)((uint)(1) << _320)));
                          } else {
                            _503 = _321;
                            _504 = _322;
                            _505 = _323;
                          }
                        } else {
                          _478 = dot(float3(_346, _468, _354), float3(_357, _469, _363));
                          _481 = (_478 * _478) - (_473 * _470);
                          if (!(_481 < 0.0f)) {
                            _484 = sqrt(_481);
                            _488 = max(_416, (((-0.0f - _478) - _484) / _470));
                            _491 = min(_417, ((_484 - _478) / _470));
                            _494 = (_491 >= _488);
                            _495 = _488;
                            _496 = _491;
                            if (_494) {
                              _503 = min(_321, _495);
                              _504 = max(_322, _496);
                              _505 = ((int)(_323) | (int)((int)((uint)(1) << _320)));
                            } else {
                              _503 = _321;
                              _504 = _322;
                              _505 = _323;
                            }
                          } else {
                            _503 = _321;
                            _504 = _322;
                            _505 = _323;
                          }
                        }
                      } else {
                        _503 = _321;
                        _504 = _322;
                        _505 = _323;
                      }
                    } else {
                      _503 = _321;
                      _504 = _322;
                      _505 = _323;
                    }
                  } else {
                    _503 = _321;
                    _504 = _322;
                    _505 = _323;
                  }
                } else {
                  _503 = _321;
                  _504 = _322;
                  _505 = _323;
                }
              } else {
                _503 = _321;
                _504 = _322;
                _505 = _323;
              }
              _506 = (int)(_320) + (int)(1);
              if ((uint)_506 < (uint)16) {
                _320 = _506;
                _321 = _503;
                _322 = _504;
                _323 = _505;
                continue;
              } else {
                _509 = _503;
                _510 = _504;
                _511 = _505;
              }
            } else {
              _509 = _321;
              _510 = _322;
              _511 = _323;
            }
            _513 = _509;
            _514 = _510;
            _515 = _511;
            break;
          }
        }
      } else {
        _513 = 3.4028235e+38f;
        _514 = 0.0f;
        _515 = 0;
      }
      if (!((uint)((int)((uint)((uint)(_heightFogDensityVolumeInfo.x)) + (uint)(-1))) > (uint)15)) {
        if ((_heightFogDensityVolumeInfo.y & 1) == 0) {
          _645 = 0.0f;
          _646 = 3.4028235e+38f;
          _647 = ((int)((uint)((uint)(1) << (_heightFogDensityVolumeInfo.x & 31)) + (uint)(-1)));
        } else {
          _530 = 0;
          _531 = 3.4028235e+38f;
          _532 = 0.0f;
          _533 = 0;
          while(true) {
            if ((uint)_530 < (uint)_heightFogDensityVolumeInfo.x) {
              _538 = __3__37__0__0__g_heightFogDensityVolumes[_530]._relativeWorldToLocal[0].x;
              _539 = __3__37__0__0__g_heightFogDensityVolumes[_530]._relativeWorldToLocal[1].x;
              _540 = __3__37__0__0__g_heightFogDensityVolumes[_530]._relativeWorldToLocal[2].x;
              _542 = __3__37__0__0__g_heightFogDensityVolumes[_530]._relativeWorldToLocal[0].y;
              _543 = __3__37__0__0__g_heightFogDensityVolumes[_530]._relativeWorldToLocal[1].y;
              _544 = __3__37__0__0__g_heightFogDensityVolumes[_530]._relativeWorldToLocal[2].y;
              _546 = __3__37__0__0__g_heightFogDensityVolumes[_530]._relativeWorldToLocal[0].z;
              _547 = __3__37__0__0__g_heightFogDensityVolumes[_530]._relativeWorldToLocal[1].z;
              _548 = __3__37__0__0__g_heightFogDensityVolumes[_530]._relativeWorldToLocal[2].z;
              _550 = __3__37__0__0__g_heightFogDensityVolumes[_530]._relativeWorldToLocal[0].w;
              _551 = __3__37__0__0__g_heightFogDensityVolumes[_530]._relativeWorldToLocal[1].w;
              _552 = __3__37__0__0__g_heightFogDensityVolumes[_530]._relativeWorldToLocal[2].w;
              _556 = mad(_546, _viewPos.z, mad(_542, _viewPos.y, (_538 * _viewPos.x))) + _550;
              _560 = mad(_547, _viewPos.z, mad(_543, _viewPos.y, (_539 * _viewPos.x))) + _551;
              _564 = mad(_548, _viewPos.z, mad(_544, _viewPos.y, (_540 * _viewPos.x))) + _552;
              _567 = mad(_546, _134, mad(_542, _133, (_538 * _132)));
              _570 = mad(_547, _134, mad(_543, _133, (_539 * _132)));
              _573 = mad(_548, _134, mad(_544, _133, (_540 * _132)));
              _574 = abs(_567);
              if (!(_574 < 1e-06f) || !(abs(_556) > 0.5f)) {
                _580 = abs(_570);
                if (!(_580 < 1e-06f) || !(abs(_560) > 0.5f)) {
                  _586 = abs(_573);
                  if (!(_586 < 1e-06f) || !(abs(_564) > 0.5f)) {
                    _601 = max(_574, 1e-06f) * select((_567 < 0.0f), -1.0f, 1.0f);
                    _602 = max(_580, 1e-06f) * select((_570 < 0.0f), -1.0f, 1.0f);
                    _603 = max(_586, 1e-06f) * select((_573 < 0.0f), -1.0f, 1.0f);
                    _607 = (-0.5f - _556) / _601;
                    _608 = (-0.5f - _560) / _602;
                    _609 = (-0.5f - _564) / _603;
                    _613 = (0.5f - _556) / _601;
                    _614 = (0.5f - _560) / _602;
                    _615 = (0.5f - _564) / _603;
                    _626 = max(max(max(min(_607, _613), min(_608, _614)), min(_609, _615)), 0.0f);
                    _627 = min(min(min(max(_607, _613), max(_608, _614)), max(_609, _615)), _304);
                    if (!(_627 < _626)) {
                      _635 = min(_531, _626);
                      _636 = max(_532, _627);
                      _637 = ((int)(_533) | (int)((int)((uint)(1) << _530)));
                    } else {
                      _635 = _531;
                      _636 = _532;
                      _637 = _533;
                    }
                  } else {
                    _635 = _531;
                    _636 = _532;
                    _637 = _533;
                  }
                } else {
                  _635 = _531;
                  _636 = _532;
                  _637 = _533;
                }
              } else {
                _635 = _531;
                _636 = _532;
                _637 = _533;
              }
              _638 = (int)(_530) + (int)(1);
              if ((uint)_638 < (uint)16) {
                _530 = _638;
                _531 = _635;
                _532 = _636;
                _533 = _637;
                continue;
              } else {
                _641 = _635;
                _642 = _636;
                _643 = _637;
              }
            } else {
              _641 = _531;
              _642 = _532;
              _643 = _533;
            }
            _645 = _641;
            _646 = _642;
            _647 = _643;
            break;
          }
        }
      } else {
        _645 = 3.4028235e+38f;
        _646 = 0.0f;
        _647 = 0;
      }
      _653 = log2(exp2(log2(max(1.0f, (_cloudVisibleRange * 0.00033333333f))) * 0.0033333334f));
      _658 = 1;
      _659 = 0.0f;
      _660 = 0.0f;
      _661 = 0.0f;
      _662 = 0.0f;
      _663 = 0.0f;
      _664 = 0.0f;
      _665 = 0.0f;
      _666 = 0.0f;
      _667 = 0.0f;
      _668 = 0.0f;
      _669 = 0.0f;
      _670 = 0.0f;
      _671 = 0.0f;
      _672 = 0.0f;
      _673 = 0;
      _674 = 0;
      _675 = 128.0f;
      while(true) {
        _677 = (float)((int)(_673));
        _687 = (((exp2(select(((uint)_673 < (uint)12), (_677 * 0.33f), (_677 + -8.039999f)) * _653) + -1.0f) * (_303 + -128.0f)) / (exp2(_653 * 300.0f) + -1.0f)) + 128.0f;
        _688 = min(_687, _304);
        _690 = max(0.0f, (_688 - _675));
        _692 = (_690 * _147) + _675;
        _695 = _distanceScale * _690;
        _699 = (_692 * _132) + _viewPos.x;
        _700 = (_692 * _133) + _viewPos.y;
        _701 = (_692 * _134) + _viewPos.z;
        // [sem: _3__36__0__0__g_climateTex2_sampleLod]
        _723 = __3__36__0__0__g_climateTex2.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_climateTextureSize.x) >> 1))) + (_699 / _climateTextureOnePixelMeter.x)) / ((float)((int)(_climateTextureSize.x)))), (1.0f - ((((float)((int)((int)(_climateTextureSize.y) >> 1))) + (_701 / _climateTextureOnePixelMeter.y)) / ((float)((int)(_climateTextureSize.y)))))), 0.0f);
        _730 = select(((_692 >= _513) && (_692 <= _514)), _515, 0);
        _734 = select(((_688 >= _513) && (_688 <= _514)), _515, 0);
        _738 = select(((_692 >= _645) && (_692 <= _646)), _647, 0);
        _742 = (_688 * _132) + _viewPos.x;
        _743 = (_688 * _133) + _viewPos.y;
        _744 = (_688 * _134) + _viewPos.z;
        _748 = _742 - _viewPos.x;
        _749 = _744 - _viewPos.z;
        _753 = sqrt((_748 * _748) + (_749 * _749));
        _760 = _cloudAltitude - (max(((_753 * _753) + -400000.0f), 0.0f) * 1e-06f);
        _763 = _cloudDetailScale * 0.004f;
        _766 = _cloudBaseScale * 0.0004f;
        _771 = _earthRadius + _743;
        _780 = ((sqrt(((_744 * _744) + (_742 * _742)) + (_771 * _771)) - _760) - _earthRadius) / _cloudThickness;
        if (!((_780 < 0.0f) || (_780 > 1.0f))) {
          _804 = (((_cloudScrollMultiplier * 0.001f) * _cloudFlow) * _time.x) + _cloudSeed;
          _805 = _743 - _760;
          _821 = _763 / _766;
          _822 = _821 * _766;
          _824 = _821 * _804;
          _836 = saturate(max((_753 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
          _840 = (4.0f - (_836 * 3.0f)) * (_cloudDetailScale * 0.001884f);
          _844 = _822 * 4.355f;
          _861 = 1.0f - sqrt(saturate((1.0f - _780) * 1.4285715f));
          _883 = ((((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_763 * _742) - (_822 * _cloudScroll.x)), ((_805 * _763) - _824), ((_763 * _744) - (_822 * _cloudScroll.y))), 0.0f)).x)) * _cloudDetailRatio) * ((_836 * 0.4f) + 0.1f)) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_840 * _742) - (_844 * _cloudScroll.x)), ((_840 * _805) - (_824 * 4.355f)), ((_840 * _744) - (_844 * _cloudScroll.y))), 0.0f)).x)) * ((saturate(_780 * 4.0f) * 0.8f) + 0.2f);
          _890 = (saturate(((saturate(saturate(((_723.x + -1.5f) + (saturate((_cloudBaseDensity * 0.5f) + 0.175f) * 3.0f)) + ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_766 * (_742 - _cloudScroll.x)), ((_766 * _805) - _804), (_766 * (_744 - _cloudScroll.y))), 0.0f)).x) + -0.5f) * ((_cloudBaseContrast * 10.0f) + 1.0f))) - max((_861 * 0.5f), ((_861 * _861) * _861))) * saturate(_780 * 10.0f)) - _883) / (1.0f - _883)) * _cloudAlpha);
        } else {
          _890 = 0.0f;
        }
        _892 = (_cloudFadeRange > 1e-05f);
        if (_892) {
          _902 = saturate((((1.0f - _cloudNear) * _753) / max(1e-05f, _cloudFadeRange)) + _cloudNear);  // [sem: expr_sat]
        } else {
          _902 = 1.0f;  // [sem: expr_sat]
        }
        _907 = select(((uint)_cloudDensityVolumeInfo.x < (uint)17), _cloudDensityVolumeInfo.x, 0);
        _908 = (_907 == 0);
        if (!((_734 == 0) || _908)) {
          _914 = ((_cloudDensityVolumeInfo.y & 32) != 0);
          _918 = 0.0f;
          _919 = 0;
          while(true) {
            if ((uint)_919 < (uint)_907) {
              if (!((((int)((uint)(1) << _919)) & _734) == 0)) {
                _928 = __3__37__0__0__g_cloudDensityVolumes[_919]._relativeWorldToLocal[0].x;
                _929 = __3__37__0__0__g_cloudDensityVolumes[_919]._relativeWorldToLocal[1].x;
                _930 = __3__37__0__0__g_cloudDensityVolumes[_919]._relativeWorldToLocal[2].x;
                _932 = __3__37__0__0__g_cloudDensityVolumes[_919]._relativeWorldToLocal[0].y;
                _933 = __3__37__0__0__g_cloudDensityVolumes[_919]._relativeWorldToLocal[1].y;
                _934 = __3__37__0__0__g_cloudDensityVolumes[_919]._relativeWorldToLocal[2].y;
                _936 = __3__37__0__0__g_cloudDensityVolumes[_919]._relativeWorldToLocal[0].z;
                _937 = __3__37__0__0__g_cloudDensityVolumes[_919]._relativeWorldToLocal[1].z;
                _938 = __3__37__0__0__g_cloudDensityVolumes[_919]._relativeWorldToLocal[2].z;
                _940 = __3__37__0__0__g_cloudDensityVolumes[_919]._relativeWorldToLocal[0].w;
                _941 = __3__37__0__0__g_cloudDensityVolumes[_919]._relativeWorldToLocal[1].w;
                _942 = __3__37__0__0__g_cloudDensityVolumes[_919]._relativeWorldToLocal[2].w;
                _946 = mad(_936, _744, mad(_932, _743, (_928 * _742))) + _940;
                _950 = mad(_937, _744, mad(_933, _743, (_929 * _742))) + _941;
                _954 = mad(_938, _744, mad(_934, _743, (_930 * _742))) + _942;
                _956 = abs(_950);
                _962 = max((abs(_946) + -0.5f), max((_956 + -0.5f), (abs(_954) + -0.5f)));
                if (!(_962 >= 0.0f)) {
                  _966 = __3__37__0__0__g_cloudDensityVolumes[_919]._shapeParameter.y;
                  _969 = max((saturate(_966) * 0.5f), 0.0001f);
                  _972 = saturate((_969 + _962) / _969);  // [sem: expr_sat]
                  _977 = 1.0f - ((_972 * _972) * (3.0f - (_972 * 2.0f)));
                  if (!(_977 <= 0.0f)) {
                    if (!(_914) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_946 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_950 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_954 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_919)) << 3))), 0))).x) > 0.5f)) {
                      _1006 = __3__37__0__0__g_cloudDensityVolumes[_919]._shapeParameter.x;
                      if ((_cloudDensityVolumeInfo.y & 96) == 96) {
                        _1313 = ((_977 * _1006) + _918);
                      } else {
                        _1011 = __3__37__0__0__g_cloudDensityVolumes[_919]._shapeParameter.z;
                        _1012 = __3__37__0__0__g_cloudDensityVolumes[_919]._shapeParameter.w;
                        _1014 = __3__37__0__0__g_cloudDensityVolumes[_919]._macroNoiseParameter.x;
                        _1015 = __3__37__0__0__g_cloudDensityVolumes[_919]._macroNoiseParameter.y;
                        _1016 = __3__37__0__0__g_cloudDensityVolumes[_919]._macroNoiseParameter.z;
                        _1017 = __3__37__0__0__g_cloudDensityVolumes[_919]._macroNoiseParameter.w;
                        _1019 = __3__37__0__0__g_cloudDensityVolumes[_919]._detailNoiseParameter.z;
                        _1020 = __3__37__0__0__g_cloudDensityVolumes[_919]._detailNoiseParameter.w;
                        _1022 = __3__37__0__0__g_cloudDensityVolumes[_919]._modeParameter.x;
                        _1023 = __3__37__0__0__g_cloudDensityVolumes[_919]._modeParameter.y;
                        _1025 = __3__37__0__0__g_cloudDensityVolumes[_919]._vortexParameter.x;
                        _1026 = __3__37__0__0__g_cloudDensityVolumes[_919]._vortexParameter.y;
                        _1027 = __3__37__0__0__g_cloudDensityVolumes[_919]._vortexParameter.z;
                        _1028 = __3__37__0__0__g_cloudDensityVolumes[_919]._vortexParameter.w;
                        _1030 = __3__37__0__0__g_cloudDensityVolumes[_919]._spiralParameter.x;
                        _1031 = __3__37__0__0__g_cloudDensityVolumes[_919]._spiralParameter.y;
                        _1032 = __3__37__0__0__g_cloudDensityVolumes[_919]._spiralParameter.z;
                        _1033 = __3__37__0__0__g_cloudDensityVolumes[_919]._spiralParameter.w;
                        _1035 = __3__37__0__0__g_cloudDensityVolumes[_919]._animationParameter.x;
                        _1036 = __3__37__0__0__g_cloudDensityVolumes[_919]._animationParameter.y;
                        _1037 = __3__37__0__0__g_cloudDensityVolumes[_919]._animationParameter.w;
                        _1039 = __3__37__0__0__g_cloudDensityVolumes[_919]._flowParameter.x;
                        _1040 = __3__37__0__0__g_cloudDensityVolumes[_919]._flowParameter.y;
                        _1041 = __3__37__0__0__g_cloudDensityVolumes[_919]._flowParameter.z;
                        _1043 = __3__37__0__0__g_cloudDensityVolumes[_919]._tornadoParameter.x;
                        _1044 = __3__37__0__0__g_cloudDensityVolumes[_919]._tornadoParameter.y;
                        _1045 = __3__37__0__0__g_cloudDensityVolumes[_919]._tornadoParameter.z;
                        _1046 = __3__37__0__0__g_cloudDensityVolumes[_919]._tornadoParameter.w;
                        if (_914) {
                          _1090 = sqrt((_954 * _954) + (_946 * _946)) * 2.0f;
                          _1094 = saturate(1.0f - (_1090 / max(_1026, 0.0001f)));  // [sem: expr_sat]
                          _1095 = _time.x * _1037;
                          _1096 = (_1022 == 1);
                          _1097 = (_1022 == 2);
                          if (_1096) {
                            _1174 = exp2(log2(_1094) * max(_1033, 0.0001f));
                            _1176 = max(_1032, 0.0001f);
                            _1180 = _950 / (((max(_1031, 0.0001f) - _1176) * _1174) + _1176);
                            _1187 = (((_1094 * _1094) * _1025) * ((_1090 * _1027) + _950)) - (_1094 * _1095);
                            _1188 = sin(_1187);
                            _1189 = cos(_1187);
                            _1192 = (_1189 * _946) - (_1188 * _954);
                            _1195 = (_1189 * _954) + (_1188 * _946);
                            if (_1097) {
                              _1197 = 0.0f;
                              _1198 = 1.0f;
                              _1199 = _1174;
                              _1200 = _1094;
                              _1201 = _1192;
                              _1202 = _1180;
                              _1203 = _1195;
                              _1223 = _1198;
                              _1224 = _1199;
                              _1225 = _1200;
                              _1226 = _1201;
                              _1227 = _1202;
                              _1228 = _1203;
                              _1229 = max(_1197, ((_956 * 2.0f) + -1.0f));
                            } else {
                              _1208 = _1174;
                              _1209 = _1192;
                              _1210 = _1180;
                              _1211 = _1195;
                              _1212 = _1209 * 2.0f;
                              _1213 = _1210 * 2.0f;
                              _1214 = _1211 * 2.0f;
                              _1223 = 1.0f;
                              _1224 = _1208;
                              _1225 = _1094;
                              _1226 = _1209;
                              _1227 = _1210;
                              _1228 = _1211;
                              _1229 = (sqrt(((_1213 * _1213) + (_1212 * _1212)) + (_1214 * _1214)) + -1.0f);
                            }
                          } else {
                            if (_1097) {
                              _1101 = saturate(_950 + 0.5f);  // [sem: expr_sat]
                              _1107 = max(_1043, 0.0001f);
                              _1110 = ((max(_1044, 0.0001f) - _1107) * exp2(log2(_1101) * max(_1045, 0.0001f))) + _1107;
                              _1112 = atan(_954 / _946);
                              _1115 = (_946 < 0.0f);
                              _1116 = (_946 == 0.0f);
                              _1117 = (_954 >= 0.0f);
                              _1118 = (_954 < 0.0f);
                              _1128 = max(((float)((uint)((uint)(_1023)))), 1.0f);
                              _1129 = _1101 * _1027;
                              _1140 = _1110 * _1020;
                              _1142 = max((_1110 - _1140), 0.0f);
                              _1143 = _1090 - _1142;
                              _1144 = _1142 * (acos(min(max(cos(((((_1129 * -6.2831855f) - _1095) + select((_1116 && _1117), 1.5707964f, select((_1116 && _1118), -1.5707964f, select((_1115 && _1118), (_1112 + -3.1415927f), select((_1115 && _1117), (_1112 + 3.1415927f), _1112))))) * _1128) + _1030), -1.0f), 1.0f)) / _1128);
                              _1149 = _1090 - _1110;
                              _1158 = saturate(1.0f - (_1090 / _1110));  // [sem: expr_sat]
                              _1161 = ((_1158 + _1129) * _1025) - _1095;
                              _1162 = sin(_1161);
                              _1163 = cos(_1161);
                              _1197 = ((saturate(_1028) * (((-0.0f - _1149) - _1140) + sqrt((_1143 * _1143) + (_1144 * _1144)))) + _1149);
                              _1198 = _1110;
                              _1199 = 0.0f;
                              _1200 = _1158;
                              _1201 = ((_1163 * _946) - (_1162 * _954));
                              _1202 = _950;
                              _1203 = ((_1163 * _954) + (_1162 * _946));
                              _1223 = _1198;
                              _1224 = _1199;
                              _1225 = _1200;
                              _1226 = _1201;
                              _1227 = _1202;
                              _1228 = _1203;
                              _1229 = max(_1197, ((_956 * 2.0f) + -1.0f));
                            } else {
                              _1208 = 0.0f;
                              _1209 = _946;
                              _1210 = _950;
                              _1211 = _954;
                              _1212 = _1209 * 2.0f;
                              _1213 = _1210 * 2.0f;
                              _1214 = _1211 * 2.0f;
                              _1223 = 1.0f;
                              _1224 = _1208;
                              _1225 = _1094;
                              _1226 = _1209;
                              _1227 = _1210;
                              _1228 = _1211;
                              _1229 = (sqrt(((_1213 * _1213) + (_1212 * _1212)) + (_1214 * _1214)) + -1.0f);
                            }
                          }
                          if (_1015 > 0.0f) {
                            _1232 = _time.x * _1036;
                            _1236 = max(_1014, 0.0001f);
                            _1254 = (_1229 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_1232 * _1039) + _1016) + (_1236 * _1226)), (((_1232 * _1040) + _1017) + (_1236 * _1227)), (((_1232 * _1041) + _1019) + (_1236 * _1228))), 0.0f)).x) + -0.5f) * _1015));
                          } else {
                            _1254 = _1229;
                          }
                          if (_1096 && (_1028 > 0.0f)) {
                            _1259 = atan(_954 / _946);
                            _1262 = (_946 < 0.0f);
                            _1263 = (_946 == 0.0f);
                            _1264 = (_954 >= 0.0f);
                            _1265 = (_954 < 0.0f);
                            _1287 = (_1254 - (((_1028 * 0.5f) * _1225) * cos(((((_1090 * _1027) - _1095) + select((_1263 && _1264), 1.5707964f, select((_1263 && _1265), -1.5707964f, select((_1262 && _1265), (_1259 + -3.1415927f), select((_1262 && _1264), (_1259 + 3.1415927f), _1259))))) * max(((float)((uint)((uint)(_1023)))), 1.0f)) + _1030)));
                          } else {
                            _1287 = _1254;
                          }
                          if (_1097 && (_1046 > 0.0f)) {
                            _1295 = max(_1287, ((_1223 * _1046) - _1090));
                          } else {
                            _1295 = _1287;
                          }
                          _1297 = max(_1012, 0.0001f);
                          _1303 = saturate((((_1011 - (_1224 * _1035)) + _1295) + _1297) / (_1297 * 2.0f));  // [sem: expr_sat]
                          _1313 = (((_977 * _1006) * (1.0f - ((_1303 * _1303) * (3.0f - (_1303 * 2.0f))))) + _918);
                        } else {
                          _1052 = (max(_1015, 0.0f) * 0.5f) + (max(_1012, 0.0001f) - _1011);
                          if (_1022 == 1) {
                            _1074 = (((_1052 + 1.001f) + max(_1035, 0.0f)) + (max(_1028, 0.0f) * 0.5f));
                            _1075 = (1.0f / max(max(_1031, _1032), 0.0001f));
                          } else {
                            if (_1022 == 2) {
                              _1074 = ((_1052 + 0.001f) + max(max(_1043, _1044), 0.0001f));
                              _1075 = 0.0f;
                            } else {
                              _1074 = (_1052 + 1.001f);
                              _1075 = 1.0f;
                            }
                          }
                          _1076 = _1074 * 0.5f;
                          _1077 = _1075 * _950;
                          if (_1076 > 0.0f) {
                            if (dot(float3(_946, _1077, _954), float3(_946, _1077, _954)) < (_1076 * _1076)) {
                              _1090 = sqrt((_954 * _954) + (_946 * _946)) * 2.0f;
                              _1094 = saturate(1.0f - (_1090 / max(_1026, 0.0001f)));  // [sem: expr_sat]
                              _1095 = _time.x * _1037;
                              _1096 = (_1022 == 1);
                              _1097 = (_1022 == 2);
                              if (_1096) {
                                _1174 = exp2(log2(_1094) * max(_1033, 0.0001f));
                                _1176 = max(_1032, 0.0001f);
                                _1180 = _950 / (((max(_1031, 0.0001f) - _1176) * _1174) + _1176);
                                _1187 = (((_1094 * _1094) * _1025) * ((_1090 * _1027) + _950)) - (_1094 * _1095);
                                _1188 = sin(_1187);
                                _1189 = cos(_1187);
                                _1192 = (_1189 * _946) - (_1188 * _954);
                                _1195 = (_1189 * _954) + (_1188 * _946);
                                if (_1097) {
                                  _1197 = 0.0f;
                                  _1198 = 1.0f;
                                  _1199 = _1174;
                                  _1200 = _1094;
                                  _1201 = _1192;
                                  _1202 = _1180;
                                  _1203 = _1195;
                                  _1223 = _1198;
                                  _1224 = _1199;
                                  _1225 = _1200;
                                  _1226 = _1201;
                                  _1227 = _1202;
                                  _1228 = _1203;
                                  _1229 = max(_1197, ((_956 * 2.0f) + -1.0f));
                                } else {
                                  _1208 = _1174;
                                  _1209 = _1192;
                                  _1210 = _1180;
                                  _1211 = _1195;
                                  _1212 = _1209 * 2.0f;
                                  _1213 = _1210 * 2.0f;
                                  _1214 = _1211 * 2.0f;
                                  _1223 = 1.0f;
                                  _1224 = _1208;
                                  _1225 = _1094;
                                  _1226 = _1209;
                                  _1227 = _1210;
                                  _1228 = _1211;
                                  _1229 = (sqrt(((_1213 * _1213) + (_1212 * _1212)) + (_1214 * _1214)) + -1.0f);
                                }
                              } else {
                                if (_1097) {
                                  _1101 = saturate(_950 + 0.5f);  // [sem: expr_sat]
                                  _1107 = max(_1043, 0.0001f);
                                  _1110 = ((max(_1044, 0.0001f) - _1107) * exp2(log2(_1101) * max(_1045, 0.0001f))) + _1107;
                                  _1112 = atan(_954 / _946);
                                  _1115 = (_946 < 0.0f);
                                  _1116 = (_946 == 0.0f);
                                  _1117 = (_954 >= 0.0f);
                                  _1118 = (_954 < 0.0f);
                                  _1128 = max(((float)((uint)((uint)(_1023)))), 1.0f);
                                  _1129 = _1101 * _1027;
                                  _1140 = _1110 * _1020;
                                  _1142 = max((_1110 - _1140), 0.0f);
                                  _1143 = _1090 - _1142;
                                  _1144 = _1142 * (acos(min(max(cos(((((_1129 * -6.2831855f) - _1095) + select((_1116 && _1117), 1.5707964f, select((_1116 && _1118), -1.5707964f, select((_1115 && _1118), (_1112 + -3.1415927f), select((_1115 && _1117), (_1112 + 3.1415927f), _1112))))) * _1128) + _1030), -1.0f), 1.0f)) / _1128);
                                  _1149 = _1090 - _1110;
                                  _1158 = saturate(1.0f - (_1090 / _1110));  // [sem: expr_sat]
                                  _1161 = ((_1158 + _1129) * _1025) - _1095;
                                  _1162 = sin(_1161);
                                  _1163 = cos(_1161);
                                  _1197 = ((saturate(_1028) * (((-0.0f - _1149) - _1140) + sqrt((_1143 * _1143) + (_1144 * _1144)))) + _1149);
                                  _1198 = _1110;
                                  _1199 = 0.0f;
                                  _1200 = _1158;
                                  _1201 = ((_1163 * _946) - (_1162 * _954));
                                  _1202 = _950;
                                  _1203 = ((_1163 * _954) + (_1162 * _946));
                                  _1223 = _1198;
                                  _1224 = _1199;
                                  _1225 = _1200;
                                  _1226 = _1201;
                                  _1227 = _1202;
                                  _1228 = _1203;
                                  _1229 = max(_1197, ((_956 * 2.0f) + -1.0f));
                                } else {
                                  _1208 = 0.0f;
                                  _1209 = _946;
                                  _1210 = _950;
                                  _1211 = _954;
                                  _1212 = _1209 * 2.0f;
                                  _1213 = _1210 * 2.0f;
                                  _1214 = _1211 * 2.0f;
                                  _1223 = 1.0f;
                                  _1224 = _1208;
                                  _1225 = _1094;
                                  _1226 = _1209;
                                  _1227 = _1210;
                                  _1228 = _1211;
                                  _1229 = (sqrt(((_1213 * _1213) + (_1212 * _1212)) + (_1214 * _1214)) + -1.0f);
                                }
                              }
                              if (_1015 > 0.0f) {
                                _1232 = _time.x * _1036;
                                _1236 = max(_1014, 0.0001f);
                                _1254 = (_1229 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_1232 * _1039) + _1016) + (_1236 * _1226)), (((_1232 * _1040) + _1017) + (_1236 * _1227)), (((_1232 * _1041) + _1019) + (_1236 * _1228))), 0.0f)).x) + -0.5f) * _1015));
                              } else {
                                _1254 = _1229;
                              }
                              if (_1096 && (_1028 > 0.0f)) {
                                _1259 = atan(_954 / _946);
                                _1262 = (_946 < 0.0f);
                                _1263 = (_946 == 0.0f);
                                _1264 = (_954 >= 0.0f);
                                _1265 = (_954 < 0.0f);
                                _1287 = (_1254 - (((_1028 * 0.5f) * _1225) * cos(((((_1090 * _1027) - _1095) + select((_1263 && _1264), 1.5707964f, select((_1263 && _1265), -1.5707964f, select((_1262 && _1265), (_1259 + -3.1415927f), select((_1262 && _1264), (_1259 + 3.1415927f), _1259))))) * max(((float)((uint)((uint)(_1023)))), 1.0f)) + _1030)));
                              } else {
                                _1287 = _1254;
                              }
                              if (_1097 && (_1046 > 0.0f)) {
                                _1295 = max(_1287, ((_1223 * _1046) - _1090));
                              } else {
                                _1295 = _1287;
                              }
                              _1297 = max(_1012, 0.0001f);
                              _1303 = saturate((((_1011 - (_1224 * _1035)) + _1295) + _1297) / (_1297 * 2.0f));  // [sem: expr_sat]
                              _1313 = (((_977 * _1006) * (1.0f - ((_1303 * _1303) * (3.0f - (_1303 * 2.0f))))) + _918);
                            } else {
                              _1313 = _918;
                            }
                          } else {
                            _1313 = _918;
                          }
                        }
                      }
                    } else {
                      _1313 = _918;
                    }
                  } else {
                    _1313 = _918;
                  }
                } else {
                  _1313 = _918;
                }
              } else {
                _1313 = _918;
              }
              _1314 = (int)(_919) + (int)(1);
              if ((uint)_1314 < (uint)16) {
                _918 = _1313;
                _919 = _1314;
                continue;
              } else {
                _1317 = _1313;
              }
            } else {
              _1317 = _918;
            }
            _1320 = saturate(_1317);  // [sem: _1317_sat]
            break;
          }
        } else {
          _1320 = 0.0f;  // [sem: _1317_sat]
        }
        _1323 = (saturate(_1320 + (_902 * _890)) > 0.001f);
        if ((_674 != 0) && _1323) {
          _5574 = _675;
          _5575 = 0;
          _5576 = ((int)((uint)((uint)(_673)) + (uint)(-2)));
          _5577 = _672;
          _5578 = _671;
          _5579 = _670;
          _5580 = _669;
          _5581 = _668;
          _5582 = _667;
          _5583 = _666;
          _5584 = _665;
          _5585 = _664;
          _5586 = _663;
          _5587 = _662;
          _5588 = _661;
          _5589 = _660;
          _5590 = _659;
          _5591 = _658;
          _5592 = 0;
        } else {
          _1329 = ((uint)_673 < (uint)298);
          _1331 = ((int)(uint)(_1323)) ^ 1;
          _1334 = (uint)((uint)(_673)) + (uint)((uint)(select(_1329, _1331, 0)));
          _1336 = _cloudThickness + _cloudAltitude;
          if (!(_687 < _304) || !(((_647 != 0) && (_687 < _646)) || (((_515 != 0) && (_687 < _514)) || (_700 < _1336)))) {
            _1350 = (_viewPos.y > _1336);
          } else {
            _1350 = true;
          }
          _1359 = saturate((_692 + -4000.0f) * 0.001f);  // [sem: expr_sat]
          _1366 = _700 + _earthRadius;
          _1367 = _699 * _699;
          _1369 = _701 * _701;
          _1370 = _1369 + _1367;
          _1372 = sqrt(_1370 + (_1366 * _1366));
          _1373 = _699 / _1372;
          _1374 = _1366 / _1372;
          _1375 = _701 / _1372;
          _1376 = _1372 - _earthRadius;
          if (_1376 > 0.0f) {
            _1379 = dot(float3(_1373, _1374, _1375), float3(_132, _133, _134));
            _1389 = min(max(_1376, 16.0f), (_atmosphereThickness + -16.0f));
            _1397 = max(_1389, 0.0f);
            _1404 = (-0.0f - sqrt((_1397 + (_earthRadius * 2.0f)) * _1397)) / (_1397 + _earthRadius);
            _1405 = (_1379 > _1404);
            if (_1405) {
              _1427 = ((exp2(log2(saturate((_1379 - _1404) / (1.0f - _1404))) * 0.2f) * 0.4921875f) + 0.50390625f);
            } else {
              _1427 = ((exp2(log2(saturate((_1404 - _1379) / (_1404 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
            }
            _1429 = (exp2(log2(saturate((_1389 + -16.0f) / (_atmosphereThickness + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f;
            // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod]
            _1436 = __3__36__0__0__g_texPrecomputedLUTMultiGatherAccum.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1429, _1427, ((1.0f - exp2(-1.1541561f - (dot(float3(_1373, _1374, _1375), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z)) * 4.039546f))) * 1.0280913f)), 0.0f);
            if (_1405) {
              _1466 = ((exp2(log2(saturate((_1379 - _1404) / (1.0f - _1404))) * 0.2f) * 0.4921875f) + 0.50390625f);
            } else {
              _1466 = ((exp2(log2(saturate((_1404 - _1379) / (_1404 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
            }
            // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod]
            _1472 = __3__36__0__0__g_texPrecomputedLUTMultiGatherAccum.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1429, _1466, ((1.0f - exp2(-1.1541561f - (dot(float3(_1373, _1374, _1375), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z)) * 4.039546f))) * 1.0280913f)), 0.0f);
            _1480 = _1436.x;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1481 = _1436.y;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1482 = _1436.z;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1483 = (_1472.x * 0.25f);  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1484 = (_1472.y * 0.25f);  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1485 = (_1472.z * 0.25f);  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
          } else {
            _1480 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1481 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1482 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1483 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1484 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1485 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
          }
          _1487 = _699 - _viewPos.x;
          _1488 = _701 - _viewPos.z;
          if (_1359 < 0.9999f) {
            _1491 = _700 - _viewPos.y;
            _1498 = _699 - (_staticShadowPosition[1].x);
            _1499 = _700 - (_staticShadowPosition[1].y);
            _1500 = _701 - (_staticShadowPosition[1].z);
            _1520 = mad((_shadowProjRelativeTexScale[1][0].z), _1500, mad((_shadowProjRelativeTexScale[1][0].y), _1499, ((_shadowProjRelativeTexScale[1][0].x) * _1498))) + (_shadowProjRelativeTexScale[1][0].w);
            _1524 = mad((_shadowProjRelativeTexScale[1][1].z), _1500, mad((_shadowProjRelativeTexScale[1][1].y), _1499, ((_shadowProjRelativeTexScale[1][1].x) * _1498))) + (_shadowProjRelativeTexScale[1][1].w);
            _1528 = mad((_shadowProjRelativeTexScale[1][2].z), _1500, mad((_shadowProjRelativeTexScale[1][2].y), _1499, ((_shadowProjRelativeTexScale[1][2].x) * _1498))) + (_shadowProjRelativeTexScale[1][2].w);
            _1529 = 2.0f / _shadowSizeAndInvSize.y;
            _1530 = 1.0f - _1529;
            if (!(((!(_1520 <= _1530)) || (!(_1520 >= _1529))) || (!(_1524 <= _1530)))) {
              _1541 = (_1528 >= 0.0001f) && ((_1528 <= 1.0f) && (_1524 >= _1529));
              _1548 = select(_1541, _1520, 0.0f);
              _1549 = select(_1541, _1524, 0.0f);
              _1550 = select(_1541, _1528, 0.0f);
              _1551 = select(_1541, 0.0002f, 0.0f);
              _1552 = ((int)(uint)(_1541));
            } else {
              _1548 = 0.0f;
              _1549 = 0.0f;
              _1550 = 0.0f;
              _1551 = 0.0f;
              _1552 = 0;
            }
            _1557 = _699 - (_staticShadowPosition[0].x);
            _1558 = _700 - (_staticShadowPosition[0].y);
            _1559 = _701 - (_staticShadowPosition[0].z);
            _1579 = mad((_shadowProjRelativeTexScale[0][0].z), _1559, mad((_shadowProjRelativeTexScale[0][0].y), _1558, ((_shadowProjRelativeTexScale[0][0].x) * _1557))) + (_shadowProjRelativeTexScale[0][0].w);
            _1583 = mad((_shadowProjRelativeTexScale[0][1].z), _1559, mad((_shadowProjRelativeTexScale[0][1].y), _1558, ((_shadowProjRelativeTexScale[0][1].x) * _1557))) + (_shadowProjRelativeTexScale[0][1].w);
            _1587 = mad((_shadowProjRelativeTexScale[0][2].z), _1559, mad((_shadowProjRelativeTexScale[0][2].y), _1558, ((_shadowProjRelativeTexScale[0][2].x) * _1557))) + (_shadowProjRelativeTexScale[0][2].w);
            if (!(((!(_1579 >= _1529)) || (!(_1579 <= _1530))) || (!(_1583 <= _1530)))) {
              _1598 = (_1587 >= 0.0001f) && ((_1583 >= _1529) && (_1587 <= 1.0f));
              _1606 = select(_1598, _1579, _1548);
              _1607 = select(_1598, _1583, _1549);
              _1608 = select(_1598, _1587, _1550);
              _1609 = select(_1598, 0.0002f, _1551);
              _1610 = select(_1598, 1, _1552);
              _1611 = select(_1598, 0, _1552);
            } else {
              _1606 = _1548;
              _1607 = _1549;
              _1608 = _1550;
              _1609 = _1551;
              _1610 = _1552;
              _1611 = _1552;
            }
            [branch]
            if (!(_1610 == 0)) {
              // [sem: expr_sat]
              _1623 = saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1606, _1607, ((float)((uint)((uint)(_1611))))), (_1608 - _1609))).x));
            } else {
              _1623 = 1.0f;  // [sem: expr_sat]
            }
            _1643 = mad((_terrainShadowProjRelativeTexScale[0].z), _1488, mad((_terrainShadowProjRelativeTexScale[0].y), _1491, ((_terrainShadowProjRelativeTexScale[0].x) * _1487))) + (_terrainShadowProjRelativeTexScale[0].w);
            _1647 = mad((_terrainShadowProjRelativeTexScale[1].z), _1488, mad((_terrainShadowProjRelativeTexScale[1].y), _1491, ((_terrainShadowProjRelativeTexScale[1].x) * _1487))) + (_terrainShadowProjRelativeTexScale[1].w);
            _1651 = mad((_terrainShadowProjRelativeTexScale[2].z), _1488, mad((_terrainShadowProjRelativeTexScale[2].y), _1491, ((_terrainShadowProjRelativeTexScale[2].x) * _1487))) + (_terrainShadowProjRelativeTexScale[2].w);
            if (saturate(_1643) == _1643) {
              if ((_1651 >= 0.0001f) && ((_1651 <= 1.0f) && (saturate(_1647) == _1647))) {
                // [sem: expr_sat]
                _1670 = saturate(1.0f - ((__3__36__0__0__g_terrainShadowDepth.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float2(_1643, _1647), (_1651 + -0.005f))).x));
              } else {
                _1670 = 1.0f;  // [sem: expr_sat]
              }
            } else {
              _1670 = 1.0f;  // [sem: expr_sat]
            }
            _1671 = min(_1623, _1670);
            _1676 = (lerp(_1671, 1.0f, _1359));  // [sem: blended]
          } else {
            _1676 = 1.0f;  // [sem: blended]
          }
          _1685 = max(_1376, 0.01f);
          _1686 = -0.0f - _1685;
          _1695 = exp2((_1686 / _rayleighScaledHeight) * 1.442695f);
          _1696 = exp2((_1686 / _mieScaledHeight) * 1.442695f);
          _1699 = (_1487 * _1487) + (_1488 * _1488);
          _1700 = sqrt(_1699);
          _1704 = max(((_1700 * _1700) + -400000.0f), 0.0f) * 1e-06f;
          _1705 = _cloudAltitude - _1704;
          _1706 = _earthRadius + _700;
          _1712 = ((sqrt((_1706 * _1706) + _1370) - _earthRadius) - _1705) / _cloudThickness;
          if (!((_1712 < 0.0f) || (_1712 > 1.0f))) {
            _1736 = (((_cloudScrollMultiplier * 0.001f) * _cloudFlow) * _time.x) + _cloudSeed;
            _1737 = _700 - _1705;
            _1753 = _763 / _766;
            _1754 = _1753 * _766;
            _1756 = _1753 * _1736;
            _1772 = (4.0f - (saturate(max((_1700 + -2500.0f), 0.0f) * 0.05f) * 3.0f)) * (_cloudDetailScale * 0.001884f);
            _1776 = _1754 * 4.355f;
            _1793 = 1.0f - sqrt(saturate((1.0f - _1712) * 1.4285715f));
            _1812 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_763 * _699) - (_1754 * _cloudScroll.x)), ((_1737 * _763) - _1756), ((_763 * _701) - (_1754 * _cloudScroll.y))), 0.0f)).x)) * _cloudDetailRatio) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_1772 * _699) - (_1776 * _cloudScroll.x)), ((_1772 * _1737) - (_1756 * 4.355f)), ((_1772 * _701) - (_1776 * _cloudScroll.y))), 0.0f)).x)) * ((saturate(_1712 * 4.0f) * 0.8f) + 0.2f);
            _1819 = (saturate(((saturate(saturate(((_723.x + -1.5f) + (saturate((_cloudBaseDensity * 0.5f) + 0.175f) * 3.0f)) + ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_766 * (_699 - _cloudScroll.x)), ((_1737 * _766) - _1736), (_766 * (_701 - _cloudScroll.y))), 0.0f)).x) + -0.5f) * ((_cloudBaseContrast * 10.0f) + 1.0f))) - max((_1793 * 0.5f), ((_1793 * _1793) * _1793))) * saturate(_1712 * 10.0f)) - _1812) / (1.0f - _1812)) * _cloudAlpha);
          } else {
            _1819 = 0.0f;
          }
          if (_892) {
            _1829 = saturate(((_1700 * (1.0f - _cloudNear)) / max(1e-05f, _cloudFadeRange)) + _cloudNear);  // [sem: expr_sat]
          } else {
            _1829 = 1.0f;  // [sem: expr_sat]
          }
          _1830 = _1829 * _1819;
          if (!((_730 == 0) || _908)) {
            _1836 = ((_cloudDensityVolumeInfo.y & 32) != 0);
            _1838 = 0.0f;
            _1839 = 0.0f;
            _1840 = 0.0f;
            _1841 = 0.0f;
            _1842 = 0;
            while(true) {
              if ((uint)_1842 < (uint)_907) {
                if (!((((int)((uint)(1) << _1842)) & _730) == 0)) {
                  _1851 = __3__37__0__0__g_cloudDensityVolumes[_1842]._relativeWorldToLocal[0].x;
                  _1852 = __3__37__0__0__g_cloudDensityVolumes[_1842]._relativeWorldToLocal[1].x;
                  _1853 = __3__37__0__0__g_cloudDensityVolumes[_1842]._relativeWorldToLocal[2].x;
                  _1855 = __3__37__0__0__g_cloudDensityVolumes[_1842]._relativeWorldToLocal[0].y;
                  _1856 = __3__37__0__0__g_cloudDensityVolumes[_1842]._relativeWorldToLocal[1].y;
                  _1857 = __3__37__0__0__g_cloudDensityVolumes[_1842]._relativeWorldToLocal[2].y;
                  _1859 = __3__37__0__0__g_cloudDensityVolumes[_1842]._relativeWorldToLocal[0].z;
                  _1860 = __3__37__0__0__g_cloudDensityVolumes[_1842]._relativeWorldToLocal[1].z;
                  _1861 = __3__37__0__0__g_cloudDensityVolumes[_1842]._relativeWorldToLocal[2].z;
                  _1863 = __3__37__0__0__g_cloudDensityVolumes[_1842]._relativeWorldToLocal[0].w;
                  _1864 = __3__37__0__0__g_cloudDensityVolumes[_1842]._relativeWorldToLocal[1].w;
                  _1865 = __3__37__0__0__g_cloudDensityVolumes[_1842]._relativeWorldToLocal[2].w;
                  _1869 = mad(_1859, _701, mad(_1855, _700, (_1851 * _699))) + _1863;
                  _1873 = mad(_1860, _701, mad(_1856, _700, (_1852 * _699))) + _1864;
                  _1877 = mad(_1861, _701, mad(_1857, _700, (_1853 * _699))) + _1865;
                  _1879 = abs(_1873);
                  _1885 = max((abs(_1869) + -0.5f), max((_1879 + -0.5f), (abs(_1877) + -0.5f)));
                  if (!(_1885 >= 0.0f)) {
                    _1889 = __3__37__0__0__g_cloudDensityVolumes[_1842]._shapeParameter.y;
                    _1892 = max((saturate(_1889) * 0.5f), 0.0001f);
                    _1895 = saturate((_1892 + _1885) / _1892);  // [sem: expr_sat]
                    _1900 = 1.0f - ((_1895 * _1895) * (3.0f - (_1895 * 2.0f)));
                    if (!(_1900 <= 0.0f)) {
                      if (!(_1836) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_1869 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_1873 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_1877 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_1842)) << 3))), 0))).x) > 0.5f)) {
                        _1929 = __3__37__0__0__g_cloudDensityVolumes[_1842]._shapeParameter.x;
                        _1930 = __3__37__0__0__g_cloudDensityVolumes[_1842]._shapeParameter.z;
                        _1931 = __3__37__0__0__g_cloudDensityVolumes[_1842]._shapeParameter.w;
                        _1933 = __3__37__0__0__g_cloudDensityVolumes[_1842]._macroNoiseParameter.x;
                        _1934 = __3__37__0__0__g_cloudDensityVolumes[_1842]._macroNoiseParameter.y;
                        _1935 = __3__37__0__0__g_cloudDensityVolumes[_1842]._macroNoiseParameter.z;
                        _1936 = __3__37__0__0__g_cloudDensityVolumes[_1842]._macroNoiseParameter.w;
                        _1938 = __3__37__0__0__g_cloudDensityVolumes[_1842]._detailNoiseParameter.x;
                        _1939 = __3__37__0__0__g_cloudDensityVolumes[_1842]._detailNoiseParameter.y;
                        _1940 = __3__37__0__0__g_cloudDensityVolumes[_1842]._detailNoiseParameter.z;
                        _1941 = __3__37__0__0__g_cloudDensityVolumes[_1842]._detailNoiseParameter.w;
                        _1943 = __3__37__0__0__g_cloudDensityVolumes[_1842]._modeParameter.x;
                        _1944 = __3__37__0__0__g_cloudDensityVolumes[_1842]._modeParameter.y;
                        _1946 = __3__37__0__0__g_cloudDensityVolumes[_1842]._vortexParameter.x;
                        _1947 = __3__37__0__0__g_cloudDensityVolumes[_1842]._vortexParameter.y;
                        _1948 = __3__37__0__0__g_cloudDensityVolumes[_1842]._vortexParameter.z;
                        _1949 = __3__37__0__0__g_cloudDensityVolumes[_1842]._vortexParameter.w;
                        _1951 = __3__37__0__0__g_cloudDensityVolumes[_1842]._spiralParameter.x;
                        _1952 = __3__37__0__0__g_cloudDensityVolumes[_1842]._spiralParameter.y;
                        _1953 = __3__37__0__0__g_cloudDensityVolumes[_1842]._spiralParameter.z;
                        _1954 = __3__37__0__0__g_cloudDensityVolumes[_1842]._spiralParameter.w;
                        _1956 = __3__37__0__0__g_cloudDensityVolumes[_1842]._animationParameter.x;
                        _1957 = __3__37__0__0__g_cloudDensityVolumes[_1842]._animationParameter.y;
                        _1958 = __3__37__0__0__g_cloudDensityVolumes[_1842]._animationParameter.z;
                        _1959 = __3__37__0__0__g_cloudDensityVolumes[_1842]._animationParameter.w;
                        _1961 = __3__37__0__0__g_cloudDensityVolumes[_1842]._flowParameter.x;
                        _1962 = __3__37__0__0__g_cloudDensityVolumes[_1842]._flowParameter.y;
                        _1963 = __3__37__0__0__g_cloudDensityVolumes[_1842]._flowParameter.z;
                        _1965 = __3__37__0__0__g_cloudDensityVolumes[_1842]._tornadoParameter.x;
                        _1966 = __3__37__0__0__g_cloudDensityVolumes[_1842]._tornadoParameter.y;
                        _1967 = __3__37__0__0__g_cloudDensityVolumes[_1842]._tornadoParameter.z;
                        _1968 = __3__37__0__0__g_cloudDensityVolumes[_1842]._tornadoParameter.w;
                        _1970 = __3__37__0__0__g_cloudDensityVolumes[_1842]._scatteringTint.x;
                        _1971 = __3__37__0__0__g_cloudDensityVolumes[_1842]._scatteringTint.y;
                        _1972 = __3__37__0__0__g_cloudDensityVolumes[_1842]._scatteringTint.z;
                        if (_1836) {
                          _2016 = sqrt((_1877 * _1877) + (_1869 * _1869)) * 2.0f;
                          _2020 = saturate(1.0f - (_2016 / max(_1947, 0.0001f)));  // [sem: expr_sat]
                          _2021 = _time.x * _1959;
                          _2022 = (_1943 == 1);
                          _2023 = (_1943 == 2);
                          if (_2022) {
                            _2100 = exp2(log2(_2020) * max(_1954, 0.0001f));
                            _2102 = max(_1953, 0.0001f);
                            _2106 = _1873 / (((max(_1952, 0.0001f) - _2102) * _2100) + _2102);
                            _2113 = (((_2020 * _2020) * _1946) * ((_2016 * _1948) + _1873)) - (_2020 * _2021);
                            _2114 = sin(_2113);
                            _2115 = cos(_2113);
                            _2118 = (_2115 * _1869) - (_2114 * _1877);
                            _2121 = (_2115 * _1877) + (_2114 * _1869);
                            if (_2023) {
                              _2123 = 0.0f;
                              _2124 = 1.0f;
                              _2125 = _2100;
                              _2126 = _2020;
                              _2127 = _2118;
                              _2128 = _2106;
                              _2129 = _2121;
                              _2149 = _2124;
                              _2150 = _2125;
                              _2151 = _2126;
                              _2152 = _2127;
                              _2153 = _2128;
                              _2154 = _2129;
                              _2155 = max(_2123, ((_1879 * 2.0f) + -1.0f));
                            } else {
                              _2134 = _2100;
                              _2135 = _2118;
                              _2136 = _2106;
                              _2137 = _2121;
                              _2138 = _2135 * 2.0f;
                              _2139 = _2136 * 2.0f;
                              _2140 = _2137 * 2.0f;
                              _2149 = 1.0f;
                              _2150 = _2134;
                              _2151 = _2020;
                              _2152 = _2135;
                              _2153 = _2136;
                              _2154 = _2137;
                              _2155 = (sqrt(((_2139 * _2139) + (_2138 * _2138)) + (_2140 * _2140)) + -1.0f);
                            }
                          } else {
                            if (_2023) {
                              _2027 = saturate(_1873 + 0.5f);  // [sem: expr_sat]
                              _2033 = max(_1965, 0.0001f);
                              _2036 = ((max(_1966, 0.0001f) - _2033) * exp2(log2(_2027) * max(_1967, 0.0001f))) + _2033;
                              _2038 = atan(_1877 / _1869);
                              _2041 = (_1869 < 0.0f);
                              _2042 = (_1869 == 0.0f);
                              _2043 = (_1877 >= 0.0f);
                              _2044 = (_1877 < 0.0f);
                              _2054 = max(((float)((uint)((uint)(_1944)))), 1.0f);
                              _2055 = _2027 * _1948;
                              _2066 = _2036 * _1941;
                              _2068 = max((_2036 - _2066), 0.0f);
                              _2069 = _2016 - _2068;
                              _2070 = _2068 * (acos(min(max(cos(((((_2055 * -6.2831855f) - _2021) + select((_2042 && _2043), 1.5707964f, select((_2042 && _2044), -1.5707964f, select((_2041 && _2044), (_2038 + -3.1415927f), select((_2041 && _2043), (_2038 + 3.1415927f), _2038))))) * _2054) + _1951), -1.0f), 1.0f)) / _2054);
                              _2075 = _2016 - _2036;
                              _2084 = saturate(1.0f - (_2016 / _2036));  // [sem: expr_sat]
                              _2087 = ((_2084 + _2055) * _1946) - _2021;
                              _2088 = sin(_2087);
                              _2089 = cos(_2087);
                              _2123 = ((saturate(_1949) * (((-0.0f - _2075) - _2066) + sqrt((_2069 * _2069) + (_2070 * _2070)))) + _2075);
                              _2124 = _2036;
                              _2125 = 0.0f;
                              _2126 = _2084;
                              _2127 = ((_2089 * _1869) - (_2088 * _1877));
                              _2128 = _1873;
                              _2129 = ((_2089 * _1877) + (_2088 * _1869));
                              _2149 = _2124;
                              _2150 = _2125;
                              _2151 = _2126;
                              _2152 = _2127;
                              _2153 = _2128;
                              _2154 = _2129;
                              _2155 = max(_2123, ((_1879 * 2.0f) + -1.0f));
                            } else {
                              _2134 = 0.0f;
                              _2135 = _1869;
                              _2136 = _1873;
                              _2137 = _1877;
                              _2138 = _2135 * 2.0f;
                              _2139 = _2136 * 2.0f;
                              _2140 = _2137 * 2.0f;
                              _2149 = 1.0f;
                              _2150 = _2134;
                              _2151 = _2020;
                              _2152 = _2135;
                              _2153 = _2136;
                              _2154 = _2137;
                              _2155 = (sqrt(((_2139 * _2139) + (_2138 * _2138)) + (_2140 * _2140)) + -1.0f);
                            }
                          }
                          if (_1934 > 0.0f) {
                            _2158 = _time.x * _1957;
                            _2162 = max(_1933, 0.0001f);
                            _2180 = (_2155 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_2158 * _1961) + _1935) + (_2162 * _2152)), (((_2158 * _1962) + _1936) + (_2162 * _2153)), (((_2158 * _1963) + _1940) + (_2162 * _2154))), 0.0f)).x) + -0.5f) * _1934));
                          } else {
                            _2180 = _2155;
                          }
                          if (_2022 && (_1949 > 0.0f)) {
                            _2185 = atan(_1877 / _1869);
                            _2188 = (_1869 < 0.0f);
                            _2189 = (_1869 == 0.0f);
                            _2190 = (_1877 >= 0.0f);
                            _2191 = (_1877 < 0.0f);
                            _2213 = (_2180 - (((_1949 * 0.5f) * _2151) * cos(((((_2016 * _1948) - _2021) + select((_2189 && _2190), 1.5707964f, select((_2189 && _2191), -1.5707964f, select((_2188 && _2191), (_2185 + -3.1415927f), select((_2188 && _2190), (_2185 + 3.1415927f), _2185))))) * max(((float)((uint)((uint)(_1944)))), 1.0f)) + _1951)));
                          } else {
                            _2213 = _2180;
                          }
                          if (_2023 && (_1968 > 0.0f)) {
                            _2221 = max(_2213, ((_2149 * _1968) - _2016));
                          } else {
                            _2221 = _2213;
                          }
                          _2223 = max(_1931, 0.0001f);
                          _2229 = saturate((((_1930 - (_2150 * _1956)) + _2221) + _2223) / (_2223 * 2.0f));  // [sem: expr_sat]
                          _2234 = 1.0f - ((_2229 * _2229) * (3.0f - (_2229 * 2.0f)));
                          if (!((_2234 >= 1.0f) || ((_1939 <= 0.0f) || (_2234 <= 0.0f)))) {
                            _2241 = _time.x * _1958;
                            _2245 = max(_1938, 0.0001f);
                            // [sem: expr_sat]
                            _2269 = saturate(_2234 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_2241 * _1961) + _1935) + (_2245 * _2152)), (((_2241 * _1962) + _1936) + (_2245 * _2153)), (((_2241 * _1963) + _1940) + (_2245 * _2154))), 0.0f)).x) * _1939) * saturate(1.0f - abs((_2234 * 2.0f) + -1.0f))));
                          } else {
                            _2269 = _2234;  // [sem: expr_sat]
                          }
                          _2271 = (_1900 * _1929) * _2269;
                          _2280 = (_2271 + _1838);
                          _2281 = ((_2271 * _1970) + _1839);
                          _2282 = ((_2271 * _1971) + _1840);
                          _2283 = ((_2271 * _1972) + _1841);
                        } else {
                          _1978 = (max(_1934, 0.0f) * 0.5f) + (max(_1931, 0.0001f) - _1930);
                          if (_1943 == 1) {
                            _2000 = (((_1978 + 1.001f) + max(_1956, 0.0f)) + (max(_1949, 0.0f) * 0.5f));
                            _2001 = (1.0f / max(max(_1952, _1953), 0.0001f));
                          } else {
                            if (_1943 == 2) {
                              _2000 = ((_1978 + 0.001f) + max(max(_1965, _1966), 0.0001f));
                              _2001 = 0.0f;
                            } else {
                              _2000 = (_1978 + 1.001f);
                              _2001 = 1.0f;
                            }
                          }
                          _2002 = _2000 * 0.5f;
                          _2003 = _2001 * _1873;
                          if (_2002 > 0.0f) {
                            if (dot(float3(_1869, _2003, _1877), float3(_1869, _2003, _1877)) < (_2002 * _2002)) {
                              _2016 = sqrt((_1877 * _1877) + (_1869 * _1869)) * 2.0f;
                              _2020 = saturate(1.0f - (_2016 / max(_1947, 0.0001f)));  // [sem: expr_sat]
                              _2021 = _time.x * _1959;
                              _2022 = (_1943 == 1);
                              _2023 = (_1943 == 2);
                              if (_2022) {
                                _2100 = exp2(log2(_2020) * max(_1954, 0.0001f));
                                _2102 = max(_1953, 0.0001f);
                                _2106 = _1873 / (((max(_1952, 0.0001f) - _2102) * _2100) + _2102);
                                _2113 = (((_2020 * _2020) * _1946) * ((_2016 * _1948) + _1873)) - (_2020 * _2021);
                                _2114 = sin(_2113);
                                _2115 = cos(_2113);
                                _2118 = (_2115 * _1869) - (_2114 * _1877);
                                _2121 = (_2115 * _1877) + (_2114 * _1869);
                                if (_2023) {
                                  _2123 = 0.0f;
                                  _2124 = 1.0f;
                                  _2125 = _2100;
                                  _2126 = _2020;
                                  _2127 = _2118;
                                  _2128 = _2106;
                                  _2129 = _2121;
                                  _2149 = _2124;
                                  _2150 = _2125;
                                  _2151 = _2126;
                                  _2152 = _2127;
                                  _2153 = _2128;
                                  _2154 = _2129;
                                  _2155 = max(_2123, ((_1879 * 2.0f) + -1.0f));
                                } else {
                                  _2134 = _2100;
                                  _2135 = _2118;
                                  _2136 = _2106;
                                  _2137 = _2121;
                                  _2138 = _2135 * 2.0f;
                                  _2139 = _2136 * 2.0f;
                                  _2140 = _2137 * 2.0f;
                                  _2149 = 1.0f;
                                  _2150 = _2134;
                                  _2151 = _2020;
                                  _2152 = _2135;
                                  _2153 = _2136;
                                  _2154 = _2137;
                                  _2155 = (sqrt(((_2139 * _2139) + (_2138 * _2138)) + (_2140 * _2140)) + -1.0f);
                                }
                              } else {
                                if (_2023) {
                                  _2027 = saturate(_1873 + 0.5f);  // [sem: expr_sat]
                                  _2033 = max(_1965, 0.0001f);
                                  _2036 = ((max(_1966, 0.0001f) - _2033) * exp2(log2(_2027) * max(_1967, 0.0001f))) + _2033;
                                  _2038 = atan(_1877 / _1869);
                                  _2041 = (_1869 < 0.0f);
                                  _2042 = (_1869 == 0.0f);
                                  _2043 = (_1877 >= 0.0f);
                                  _2044 = (_1877 < 0.0f);
                                  _2054 = max(((float)((uint)((uint)(_1944)))), 1.0f);
                                  _2055 = _2027 * _1948;
                                  _2066 = _2036 * _1941;
                                  _2068 = max((_2036 - _2066), 0.0f);
                                  _2069 = _2016 - _2068;
                                  _2070 = _2068 * (acos(min(max(cos(((((_2055 * -6.2831855f) - _2021) + select((_2042 && _2043), 1.5707964f, select((_2042 && _2044), -1.5707964f, select((_2041 && _2044), (_2038 + -3.1415927f), select((_2041 && _2043), (_2038 + 3.1415927f), _2038))))) * _2054) + _1951), -1.0f), 1.0f)) / _2054);
                                  _2075 = _2016 - _2036;
                                  _2084 = saturate(1.0f - (_2016 / _2036));  // [sem: expr_sat]
                                  _2087 = ((_2084 + _2055) * _1946) - _2021;
                                  _2088 = sin(_2087);
                                  _2089 = cos(_2087);
                                  _2123 = ((saturate(_1949) * (((-0.0f - _2075) - _2066) + sqrt((_2069 * _2069) + (_2070 * _2070)))) + _2075);
                                  _2124 = _2036;
                                  _2125 = 0.0f;
                                  _2126 = _2084;
                                  _2127 = ((_2089 * _1869) - (_2088 * _1877));
                                  _2128 = _1873;
                                  _2129 = ((_2089 * _1877) + (_2088 * _1869));
                                  _2149 = _2124;
                                  _2150 = _2125;
                                  _2151 = _2126;
                                  _2152 = _2127;
                                  _2153 = _2128;
                                  _2154 = _2129;
                                  _2155 = max(_2123, ((_1879 * 2.0f) + -1.0f));
                                } else {
                                  _2134 = 0.0f;
                                  _2135 = _1869;
                                  _2136 = _1873;
                                  _2137 = _1877;
                                  _2138 = _2135 * 2.0f;
                                  _2139 = _2136 * 2.0f;
                                  _2140 = _2137 * 2.0f;
                                  _2149 = 1.0f;
                                  _2150 = _2134;
                                  _2151 = _2020;
                                  _2152 = _2135;
                                  _2153 = _2136;
                                  _2154 = _2137;
                                  _2155 = (sqrt(((_2139 * _2139) + (_2138 * _2138)) + (_2140 * _2140)) + -1.0f);
                                }
                              }
                              if (_1934 > 0.0f) {
                                _2158 = _time.x * _1957;
                                _2162 = max(_1933, 0.0001f);
                                _2180 = (_2155 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_2158 * _1961) + _1935) + (_2162 * _2152)), (((_2158 * _1962) + _1936) + (_2162 * _2153)), (((_2158 * _1963) + _1940) + (_2162 * _2154))), 0.0f)).x) + -0.5f) * _1934));
                              } else {
                                _2180 = _2155;
                              }
                              if (_2022 && (_1949 > 0.0f)) {
                                _2185 = atan(_1877 / _1869);
                                _2188 = (_1869 < 0.0f);
                                _2189 = (_1869 == 0.0f);
                                _2190 = (_1877 >= 0.0f);
                                _2191 = (_1877 < 0.0f);
                                _2213 = (_2180 - (((_1949 * 0.5f) * _2151) * cos(((((_2016 * _1948) - _2021) + select((_2189 && _2190), 1.5707964f, select((_2189 && _2191), -1.5707964f, select((_2188 && _2191), (_2185 + -3.1415927f), select((_2188 && _2190), (_2185 + 3.1415927f), _2185))))) * max(((float)((uint)((uint)(_1944)))), 1.0f)) + _1951)));
                              } else {
                                _2213 = _2180;
                              }
                              if (_2023 && (_1968 > 0.0f)) {
                                _2221 = max(_2213, ((_2149 * _1968) - _2016));
                              } else {
                                _2221 = _2213;
                              }
                              _2223 = max(_1931, 0.0001f);
                              _2229 = saturate((((_1930 - (_2150 * _1956)) + _2221) + _2223) / (_2223 * 2.0f));  // [sem: expr_sat]
                              _2234 = 1.0f - ((_2229 * _2229) * (3.0f - (_2229 * 2.0f)));
                              if (!((_2234 >= 1.0f) || ((_1939 <= 0.0f) || (_2234 <= 0.0f)))) {
                                _2241 = _time.x * _1958;
                                _2245 = max(_1938, 0.0001f);
                                // [sem: expr_sat]
                                _2269 = saturate(_2234 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_2241 * _1961) + _1935) + (_2245 * _2152)), (((_2241 * _1962) + _1936) + (_2245 * _2153)), (((_2241 * _1963) + _1940) + (_2245 * _2154))), 0.0f)).x) * _1939) * saturate(1.0f - abs((_2234 * 2.0f) + -1.0f))));
                              } else {
                                _2269 = _2234;  // [sem: expr_sat]
                              }
                              _2271 = (_1900 * _1929) * _2269;
                              _2280 = (_2271 + _1838);
                              _2281 = ((_2271 * _1970) + _1839);
                              _2282 = ((_2271 * _1971) + _1840);
                              _2283 = ((_2271 * _1972) + _1841);
                            } else {
                              _2280 = _1838;
                              _2281 = _1839;
                              _2282 = _1840;
                              _2283 = _1841;
                            }
                          } else {
                            _2280 = _1838;
                            _2281 = _1839;
                            _2282 = _1840;
                            _2283 = _1841;
                          }
                        }
                      } else {
                        _2280 = _1838;
                        _2281 = _1839;
                        _2282 = _1840;
                        _2283 = _1841;
                      }
                    } else {
                      _2280 = _1838;
                      _2281 = _1839;
                      _2282 = _1840;
                      _2283 = _1841;
                    }
                  } else {
                    _2280 = _1838;
                    _2281 = _1839;
                    _2282 = _1840;
                    _2283 = _1841;
                  }
                } else {
                  _2280 = _1838;
                  _2281 = _1839;
                  _2282 = _1840;
                  _2283 = _1841;
                }
                _2284 = (int)(_1842) + (int)(1);
                if ((uint)_2284 < (uint)16) {
                  _1838 = _2280;
                  _1839 = _2281;
                  _1840 = _2282;
                  _1841 = _2283;
                  _1842 = _2284;
                  continue;
                } else {
                  _2287 = _2280;
                  _2288 = _2281;
                  _2289 = _2282;
                  _2290 = _2283;
                }
              } else {
                _2287 = _1838;
                _2288 = _1839;
                _2289 = _1840;
                _2290 = _1841;
              }
              if (_2287 > 1e-06f) {
                _2293 = max(_2287, 1e-06f);
                _2298 = (_2288 / _2293);
                _2299 = (_2289 / _2293);
                _2300 = (_2290 / _2293);
              } else {
                _2298 = 1.0f;
                _2299 = 1.0f;
                _2300 = 1.0f;
              }
              _2303 = saturate(_2287);  // [sem: _2287_sat]
              _2304 = _2298;
              _2305 = _2299;
              _2306 = _2300;
              break;
            }
          } else {
            _2303 = 0.0f;  // [sem: _2287_sat]
            _2304 = 1.0f;
            _2305 = 1.0f;
            _2306 = 1.0f;
          }
          _2307 = _2303 + _1830;
          if (_2307 > 1e-06f) {
            _2316 = max(_2307, 1e-06f);
            _2321 = (((_2304 * _2303) + _1830) / _2316);
            _2322 = (((_2305 * _2303) + _1830) / _2316);
            _2323 = (((_2306 * _2303) + _1830) / _2316);
          } else {
            _2321 = 1.0f;
            _2322 = 1.0f;
            _2323 = 1.0f;
          }
          _2324 = saturate(_2307);  // [sem: _2307_sat]
          _2326 = _700 - _viewPos.y;
          _2329 = sqrt(_1699 + (_2326 * _2326));
          _2335 = max(1e-06f, (_heightFogScale * 0.0025f));
          _2338 = _2335 * _cloudScroll.x;
          _2339 = _2335 * _cloudScroll.y;
          _2340 = _2335 * _699;
          _2341 = _2335 * _700;
          _2342 = _2335 * _701;
          // [sem: _3__36__0__0__g_texCloudDetail_sampleLod]
          _2368 = __3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_2340 * 6.393882f) - (_2338 * 1.871f)), (_2341 * 6.393882f), ((_2342 * 6.393882f) - (_2339 * 1.871f))), 0.0f);
          _2376 = saturate(1.0f - _heightFogNoiseRange_reserved.x);  // [sem: expr_sat]
          _2384 = select(((uint)_heightFogDensityVolumeInfo.x < (uint)17), _heightFogDensityVolumeInfo.x, 0);
          if (!((_738 == 0) || (_2384 == 0))) {
            _2390 = 0.0f;
            _2391 = 0.0f;
            _2392 = 0.0f;
            _2393 = 0.0f;
            _2394 = 0.0f;
            _2395 = 0.0f;
            _2396 = 0.0f;
            _2397 = 0.0f;
            _2398 = 0;
            while(true) {
              if ((uint)_2398 < (uint)_2384) {
                if (!((((int)((uint)(1) << _2398)) & _738) == 0)) {
                  _2407 = __3__37__0__0__g_heightFogDensityVolumes[_2398]._relativeWorldToLocal[0].x;
                  _2408 = __3__37__0__0__g_heightFogDensityVolumes[_2398]._relativeWorldToLocal[1].x;
                  _2409 = __3__37__0__0__g_heightFogDensityVolumes[_2398]._relativeWorldToLocal[2].x;
                  _2411 = __3__37__0__0__g_heightFogDensityVolumes[_2398]._relativeWorldToLocal[0].y;
                  _2412 = __3__37__0__0__g_heightFogDensityVolumes[_2398]._relativeWorldToLocal[1].y;
                  _2413 = __3__37__0__0__g_heightFogDensityVolumes[_2398]._relativeWorldToLocal[2].y;
                  _2415 = __3__37__0__0__g_heightFogDensityVolumes[_2398]._relativeWorldToLocal[0].z;
                  _2416 = __3__37__0__0__g_heightFogDensityVolumes[_2398]._relativeWorldToLocal[1].z;
                  _2417 = __3__37__0__0__g_heightFogDensityVolumes[_2398]._relativeWorldToLocal[2].z;
                  _2419 = __3__37__0__0__g_heightFogDensityVolumes[_2398]._relativeWorldToLocal[0].w;
                  _2420 = __3__37__0__0__g_heightFogDensityVolumes[_2398]._relativeWorldToLocal[1].w;
                  _2421 = __3__37__0__0__g_heightFogDensityVolumes[_2398]._relativeWorldToLocal[2].w;
                  _2423 = __3__37__0__0__g_heightFogDensityVolumes[_2398]._fogParameter.x;
                  _2424 = __3__37__0__0__g_heightFogDensityVolumes[_2398]._fogParameter.y;
                  _2425 = __3__37__0__0__g_heightFogDensityVolumes[_2398]._fogParameter.z;
                  _2426 = __3__37__0__0__g_heightFogDensityVolumes[_2398]._fogParameter.w;
                  _2428 = __3__37__0__0__g_heightFogDensityVolumes[_2398]._maskParameter.y;
                  _2430 = __3__37__0__0__g_heightFogDensityVolumes[_2398]._shapeParameter.x;
                  _2431 = __3__37__0__0__g_heightFogDensityVolumes[_2398]._shapeParameter.z;
                  _2433 = __3__37__0__0__g_heightFogDensityVolumes[_2398]._scatteringTint.x;
                  _2434 = __3__37__0__0__g_heightFogDensityVolumes[_2398]._scatteringTint.y;
                  _2435 = __3__37__0__0__g_heightFogDensityVolumes[_2398]._scatteringTint.z;
                  _2439 = mad(_2415, _701, mad(_2411, _700, (_2407 * _699))) + _2419;
                  _2443 = mad(_2416, _701, mad(_2412, _700, (_2408 * _699))) + _2420;
                  _2447 = mad(_2417, _701, mad(_2413, _700, (_2409 * _699))) + _2421;
                  _2449 = saturate(_2430) * 0.5f;
                  _2453 = 0.5f - _2449;
                  _2454 = abs(_2439) - _2453;
                  _2455 = abs(_2443) - _2453;
                  _2456 = abs(_2447) - _2453;
                  _2457 = max(_2454, 0.0f);
                  _2458 = max(_2455, 0.0f);
                  _2459 = max(_2456, 0.0f);
                  _2470 = min(max(_2454, max(_2455, _2456)), 0.0f) + (sqrt(((_2458 * _2458) + (_2457 * _2457)) + (_2459 * _2459)) - _2449);
                  if (!(_2470 >= 0.0f)) {
                    _2473 = __3__37__0__0__g_heightFogDensityVolumes[_2398]._shapeParameter.y;
                    _2474 = __3__37__0__0__g_heightFogDensityVolumes[_2398]._maskParameter.x;
                    _2477 = max((saturate(_2474) * 0.5f), 0.0001f);
                    _2479 = saturate(_2473) * 0.25f;
                    bool __branch_chain_2472;
                    if (!(_2479 > 0.0f)) {
                      _2499 = _2470;
                      __branch_chain_2472 = true;
                    } else {
                      if (!(_2470 > ((-0.0f - _2477) - _2479))) {
                        _2499 = _2470;
                        __branch_chain_2472 = true;
                      } else {
                        _2486 = max(_2431, 0.0001f);
                        _2496 = ((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_2486 * _2439), (_2486 * _2443), (_2486 * _2447)), 0.0f)).x)) * _2479) + _2470;
                        if (!(_2496 >= 0.0f)) {
                          _2499 = _2496;
                          __branch_chain_2472 = true;
                        } else {
                          _2509 = 0.0f;
                          __branch_chain_2472 = false;
                        }
                      }
                    }
                    if (__branch_chain_2472) {
                      _2502 = saturate((_2499 + _2477) / _2477);  // [sem: expr_sat]
                      _2509 = (1.0f - ((_2502 * _2502) * (3.0f - (_2502 * 2.0f))));
                    }
                  } else {
                    _2509 = 0.0f;
                  }
                  _2510 = _2509 * _2428;
                  if (!(_2510 <= 0.0f)) {
                    _2529 = (_2510 + _2390);
                    _2530 = ((_2510 * _2423) + _2391);
                    _2531 = ((_2510 * _2424) + _2392);
                    _2532 = ((_2510 * _2425) + _2393);
                    _2533 = ((_2510 * _2426) + _2394);
                    _2534 = ((_2510 * _2433) + _2395);
                    _2535 = ((_2510 * _2434) + _2396);
                    _2536 = ((_2510 * _2435) + _2397);
                  } else {
                    _2529 = _2390;
                    _2530 = _2391;
                    _2531 = _2392;
                    _2532 = _2393;
                    _2533 = _2394;
                    _2534 = _2395;
                    _2535 = _2396;
                    _2536 = _2397;
                  }
                } else {
                  _2529 = _2390;
                  _2530 = _2391;
                  _2531 = _2392;
                  _2532 = _2393;
                  _2533 = _2394;
                  _2534 = _2395;
                  _2535 = _2396;
                  _2536 = _2397;
                }
                _2537 = (int)(_2398) + (int)(1);
                if ((uint)_2537 < (uint)16) {
                  _2390 = _2529;
                  _2391 = _2530;
                  _2392 = _2531;
                  _2393 = _2532;
                  _2394 = _2533;
                  _2395 = _2534;
                  _2396 = _2535;
                  _2397 = _2536;
                  _2398 = _2537;
                  continue;
                } else {
                  _2540 = _2529;
                  _2541 = _2530;
                  _2542 = _2531;
                  _2543 = _2532;
                  _2544 = _2533;
                  _2545 = _2534;
                  _2546 = _2535;
                  _2547 = _2536;
                }
              } else {
                _2540 = _2390;
                _2541 = _2391;
                _2542 = _2392;
                _2543 = _2393;
                _2544 = _2394;
                _2545 = _2395;
                _2546 = _2396;
                _2547 = _2397;
              }
              if (_2540 > 1e-06f) {
                _2550 = 1.0f / _2540;
                _2560 = (_2550 * _2545);
                _2561 = (_2550 * _2546);
                _2562 = (_2550 * _2547);
                _2563 = (_2550 * _2544);
                _2564 = (_2550 * _2541);
                _2565 = (_2550 * _2542);
                _2566 = (_2550 * _2543);
                _2567 = saturate(_2540);  // [sem: _2540_sat]
              } else {
                _2560 = 1.0f;
                _2561 = 1.0f;
                _2562 = 1.0f;
                _2563 = 1.0f;
                _2564 = 0.0f;
                _2565 = 0.0f;
                _2566 = 0.0f;
                _2567 = 0.0f;  // [sem: _2540_sat]
              }
              break;
            }
          } else {
            _2560 = 1.0f;
            _2561 = 1.0f;
            _2562 = 1.0f;
            _2563 = 1.0f;
            _2564 = 0.0f;
            _2565 = 0.0f;
            _2566 = 0.0f;
            _2567 = 0.0f;  // [sem: _2540_sat]
          }
          _2568 = saturate(_2303);  // [sem: _2287_sat_sat]
          _2570 = (1.0f - _2568) * _2567;
          _2577 = (_2568 * (_2321 - _2560)) + _2560;
          _2578 = (_2568 * (_2322 - _2561)) + _2561;
          _2579 = (_2568 * (_2323 - _2562)) + _2562;
          _2594 = exp2((_heightFogFalloff * -0.14426951f) * max(0.001f, (_1685 - _heightFogBaseline))) * _heightFogDensity;
          _2600 = exp2((_2566 * -0.14426951f) * max(0.001f, (_1685 - _2565))) * _2564;
          _2608 = (((_2570 * (_2563 + -1.0f)) + 1.0f) * _723.y) * exp2((((_2570 * (_2566 - _heightFogFalloff)) + _heightFogFalloff) * -0.14426951f) * max(0.001f, ((_1685 - _heightScaleMin) - ((_heightScaleMax - _heightScaleMin) * _723.z))));
          _2609 = _2600 * _2570;
          _2612 = _2608 + (_2594 * (1.0f - _2570));
          _2613 = _2612 + _2609;
          _2614 = (_2613 > 1e-06f);
          if (_2614) {
            _2636 = ((_2612 + (_2609 * _2577)) / _2613);
            _2637 = ((_2612 + (_2609 * _2578)) / _2613);
            _2638 = ((_2612 + (_2609 * _2579)) / _2613);
          } else {
            _2636 = (((_2577 + -1.0f) * _2570) + 1.0f);
            _2637 = (((_2578 + -1.0f) * _2570) + 1.0f);
            _2638 = (((_2579 + -1.0f) * _2570) + 1.0f);
          }
          _2640 = select(_2614, (_2609 / _2613), _2570);
          _2647 = ((saturate(_2329 * 0.0078125f) * 2.0f) * ((((1.0f - _2376) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_2340 * 0.5127f) - _2338), (_2341 * 0.5127f), ((_2342 * 0.5127f) - _2339)), 0.0f)).x))) * (((0.5f - _2368.x) * saturate((_2329 + -300.0f) * 0.0025f)) + _2368.x)) + _2376)) * ((lerp(_2594, _2600, _2570)) + _2608);
          _2648 = _700 - _cloudAltitude;
          _2650 = (_1704 + _2648) / _cloudThickness;
          _2653 = (_sunDirection.y > 0.0f) || (_sunDirection.y > _moonDirection.y);
          _2654 = select(_2653, _sunDirection.x, _moonDirection.x);
          _2655 = select(_2653, _sunDirection.y, _moonDirection.y);
          _2656 = select(_2653, _sunDirection.z, _moonDirection.z);
          _2657 = (_2655 > 0.0f);
          _2666 = ((0.5f - (((float)((int)((int)((int)(uint)(_2657)) - (int)((int)(uint)((int)(_2655 < 0.0f)))))) * 0.5f)) * _cloudThickness) + _1705;
          if (_700 < _1705) {
            _2669 = dot(float3(0.0f, 1.0f, 0.0f), float3(_2654, _2655, _2656));
            _2675 = select((abs(_2669) < 1e-08f), 1e+08f, ((_2666 - dot(float3(0.0f, 1.0f, 0.0f), float3(_699, _700, _701))) / _2669));
            _2681 = ((_2675 * _2654) + _699);
            _2682 = _2666;
            _2683 = ((_2675 * _2656) + _701);
          } else {
            _2681 = _699;
            _2682 = _700;
            _2683 = _701;
          }
          _2697 = _cloudScatteringCoefficient / _distanceScale;
          _2702 = abs(_2655);
          _2704 = saturate(_2702 * 4.0f);  // [sem: expr_sat]
          _2706 = (_2704 * _2704) * exp2(((_distanceScale * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3((((_2681 - _viewPos.x) * 5e-05f) + 0.5f), ((_2682 - _cloudAltitude) / _cloudThickness), (((_2683 - _viewPos.z) * 5e-05f) + 0.5f)), 0.0f)).x)) * _2697);
          _2712 = ((1.0f - _2706) * saturate((_2648 - _cloudThickness) * 0.1f)) + _2706;
          _2715 = -0.0f - _2697;
          _2716 = (log2(_2712) * 0.6931472f) / _2715;
          _2720 = (log2(max(_2712, 0.5f)) * 0.6931472f) / _2715;
          bool __branch_chain_2680;
          if ((_2650 >= 0.0f) && (_2650 <= 1.0f)) {
            _2727 = 16;
            __branch_chain_2680 = true;
          } else {
            if (_2303 > 0.001f) {
              _2727 = 8;
              __branch_chain_2680 = true;
            } else {
              _4973 = _2716;
              _4974 = _2720;
              __branch_chain_2680 = false;
            }
          }
          if (__branch_chain_2680) {
            if (_2324 > 0.001f) {
              if ((!(_2303 > 0.001f)) || ((_2727 & _cloudDensityVolumeInfo.y) == 0)) {
                _2825 = (_700 - _1705) / _cloudThickness;
                if (((_2825 >= 0.0f) && (_2825 <= 1.0f)) && (_2702 > 0.001f)) {
                  _2840 = min(300.0f, (((_1705 - _700) + select(_2657, _cloudThickness, 0.0f)) / _2655));
                } else {
                  _2840 = 300.0f;
                }
                if (!((uint)((int)((uint)((uint)(_cloudDensityVolumeInfo.x)) + (uint)(-1))) > (uint)15)) {
                  if ((_cloudDensityVolumeInfo.y & 1) == 0) {
                    _3045 = 0.0f;
                    _3046 = 3.4028235e+38f;
                    _3047 = ((int)((uint)((uint)(1) << (_cloudDensityVolumeInfo.x & 31)) + (uint)(-1)));
                  } else {
                    _2852 = 0;
                    _2853 = 3.4028235e+38f;
                    _2854 = 0.0f;
                    _2855 = 0;
                    while(true) {
                      if ((uint)_2852 < (uint)_cloudDensityVolumeInfo.x) {
                        _2860 = __3__37__0__0__g_cloudDensityVolumes[_2852]._relativeWorldToLocal[0].x;
                        _2861 = __3__37__0__0__g_cloudDensityVolumes[_2852]._relativeWorldToLocal[1].x;
                        _2862 = __3__37__0__0__g_cloudDensityVolumes[_2852]._relativeWorldToLocal[2].x;
                        _2864 = __3__37__0__0__g_cloudDensityVolumes[_2852]._relativeWorldToLocal[0].y;
                        _2865 = __3__37__0__0__g_cloudDensityVolumes[_2852]._relativeWorldToLocal[1].y;
                        _2866 = __3__37__0__0__g_cloudDensityVolumes[_2852]._relativeWorldToLocal[2].y;
                        _2868 = __3__37__0__0__g_cloudDensityVolumes[_2852]._relativeWorldToLocal[0].z;
                        _2869 = __3__37__0__0__g_cloudDensityVolumes[_2852]._relativeWorldToLocal[1].z;
                        _2870 = __3__37__0__0__g_cloudDensityVolumes[_2852]._relativeWorldToLocal[2].z;
                        _2872 = __3__37__0__0__g_cloudDensityVolumes[_2852]._relativeWorldToLocal[0].w;
                        _2873 = __3__37__0__0__g_cloudDensityVolumes[_2852]._relativeWorldToLocal[1].w;
                        _2874 = __3__37__0__0__g_cloudDensityVolumes[_2852]._relativeWorldToLocal[2].w;
                        _2878 = mad(_2868, _701, mad(_2864, _700, (_2860 * _699))) + _2872;
                        _2882 = mad(_2869, _701, mad(_2865, _700, (_2861 * _699))) + _2873;
                        _2886 = mad(_2870, _701, mad(_2866, _700, (_2862 * _699))) + _2874;
                        _2889 = mad(_2868, _2656, mad(_2864, _2655, (_2860 * _2654)));
                        _2892 = mad(_2869, _2656, mad(_2865, _2655, (_2861 * _2654)));
                        _2895 = mad(_2870, _2656, mad(_2866, _2655, (_2862 * _2654)));
                        _2896 = abs(_2889);
                        if (!(_2896 < 1e-06f) || !(abs(_2878) > 0.5f)) {
                          _2902 = abs(_2892);
                          if (!(_2902 < 1e-06f) || !(abs(_2882) > 0.5f)) {
                            _2908 = abs(_2895);
                            if (!(_2908 < 1e-06f) || !(abs(_2886) > 0.5f)) {
                              _2923 = max(_2896, 1e-06f) * select((_2889 < 0.0f), -1.0f, 1.0f);
                              _2924 = max(_2902, 1e-06f) * select((_2892 < 0.0f), -1.0f, 1.0f);
                              _2925 = max(_2908, 1e-06f) * select((_2895 < 0.0f), -1.0f, 1.0f);
                              _2929 = (-0.5f - _2878) / _2923;
                              _2930 = (-0.5f - _2882) / _2924;
                              _2931 = (-0.5f - _2886) / _2925;
                              _2935 = (0.5f - _2878) / _2923;
                              _2936 = (0.5f - _2882) / _2924;
                              _2937 = (0.5f - _2886) / _2925;
                              _2948 = max(max(max(min(_2929, _2935), min(_2930, _2936)), min(_2931, _2937)), 0.0f);
                              _2949 = min(min(min(max(_2929, _2935), max(_2930, _2936)), max(_2931, _2937)), 3.4028235e+38f);
                              if (!(_2949 < _2948)) {
                                _2953 = __3__37__0__0__g_cloudDensityVolumes[_2852]._shapeParameter.z;
                                _2954 = __3__37__0__0__g_cloudDensityVolumes[_2852]._shapeParameter.w;
                                _2956 = __3__37__0__0__g_cloudDensityVolumes[_2852]._macroNoiseParameter.y;
                                _2958 = __3__37__0__0__g_cloudDensityVolumes[_2852]._modeParameter.x;
                                _2961 = __3__37__0__0__g_cloudDensityVolumes[_2852]._tornadoParameter.x;
                                _2962 = __3__37__0__0__g_cloudDensityVolumes[_2852]._tornadoParameter.y;
                                _2967 = (max(_2956, 0.0f) * 0.5f) + (max(_2954, 0.0001f) - _2953);
                                if (_2958 == 1) {
                                  _2972 = __3__37__0__0__g_cloudDensityVolumes[_2852]._animationParameter.x;
                                  _2973 = __3__37__0__0__g_cloudDensityVolumes[_2852]._spiralParameter.z;
                                  _2974 = __3__37__0__0__g_cloudDensityVolumes[_2852]._spiralParameter.y;
                                  _2976 = __3__37__0__0__g_cloudDensityVolumes[_2852]._vortexParameter.w;
                                  _2995 = (((_2967 + 1.001f) + max(_2972, 0.0f)) + (max(_2976, 0.0f) * 0.5f));
                                  _2996 = (1.0f / max(max(_2974, _2973), 0.0001f));
                                } else {
                                  if (_2958 == 2) {
                                    _2995 = ((_2967 + 0.001f) + max(max(_2961, _2962), 0.0001f));
                                    _2996 = 0.0f;
                                  } else {
                                    _2995 = (_2967 + 1.001f);
                                    _2996 = 1.0f;
                                  }
                                }
                                _2997 = _2995 * 0.5f;
                                if (!(_2997 <= 0.0f)) {
                                  _3000 = _2996 * _2882;
                                  _3001 = _2996 * _2892;
                                  _3002 = dot(float3(_2889, _3001, _2895), float3(_2889, _3001, _2895));
                                  _3005 = dot(float3(_2878, _3000, _2886), float3(_2878, _3000, _2886)) - (_2997 * _2997);
                                  if (_3002 < 1e-12f) {
                                    _3026 = (_3005 < 0.0f);
                                    _3027 = _2948;
                                    _3028 = _2949;
                                    if (_3026) {
                                      _3035 = min(_2853, _3027);
                                      _3036 = max(_2854, _3028);
                                      _3037 = ((int)(_2855) | (int)((int)((uint)(1) << _2852)));
                                    } else {
                                      _3035 = _2853;
                                      _3036 = _2854;
                                      _3037 = _2855;
                                    }
                                  } else {
                                    _3010 = dot(float3(_2878, _3000, _2886), float3(_2889, _3001, _2895));
                                    _3013 = (_3010 * _3010) - (_3005 * _3002);
                                    if (!(_3013 < 0.0f)) {
                                      _3016 = sqrt(_3013);
                                      _3020 = max(_2948, (((-0.0f - _3010) - _3016) / _3002));
                                      _3023 = min(_2949, ((_3016 - _3010) / _3002));
                                      _3026 = (_3023 >= _3020);
                                      _3027 = _3020;
                                      _3028 = _3023;
                                      if (_3026) {
                                        _3035 = min(_2853, _3027);
                                        _3036 = max(_2854, _3028);
                                        _3037 = ((int)(_2855) | (int)((int)((uint)(1) << _2852)));
                                      } else {
                                        _3035 = _2853;
                                        _3036 = _2854;
                                        _3037 = _2855;
                                      }
                                    } else {
                                      _3035 = _2853;
                                      _3036 = _2854;
                                      _3037 = _2855;
                                    }
                                  }
                                } else {
                                  _3035 = _2853;
                                  _3036 = _2854;
                                  _3037 = _2855;
                                }
                              } else {
                                _3035 = _2853;
                                _3036 = _2854;
                                _3037 = _2855;
                              }
                            } else {
                              _3035 = _2853;
                              _3036 = _2854;
                              _3037 = _2855;
                            }
                          } else {
                            _3035 = _2853;
                            _3036 = _2854;
                            _3037 = _2855;
                          }
                        } else {
                          _3035 = _2853;
                          _3036 = _2854;
                          _3037 = _2855;
                        }
                        _3038 = (int)(_2852) + (int)(1);
                        if ((uint)_3038 < (uint)16) {
                          _2852 = _3038;
                          _2853 = _3035;
                          _2854 = _3036;
                          _2855 = _3037;
                          continue;
                        } else {
                          _3041 = _3035;
                          _3042 = _3036;
                          _3043 = _3037;
                        }
                      } else {
                        _3041 = _2853;
                        _3042 = _2854;
                        _3043 = _2855;
                      }
                      _3045 = _3041;
                      _3046 = _3042;
                      _3047 = _3043;
                      break;
                    }
                  }
                } else {
                  _3045 = 3.4028235e+38f;
                  _3046 = 0.0f;
                  _3047 = 0;
                }
                _3048 = _2840 * 0.2f;
                _3052 = _2840 * 0.1f;
                _3060 = 0.0f;
                _3061 = _3048;
                _3062 = (_3048 * _2654);
                _3063 = (_3048 * _2655);
                _3064 = (_3048 * _2656);
                _3065 = _3052;
                _3066 = ((_3052 * _2654) + _699);
                _3067 = ((_3052 * _2655) + _700);
                _3068 = ((_3052 * _2656) + _701);
                _3069 = 0;
                while(true) {
                  _3073 = select(((_3065 >= _3045) && (_3065 <= _3046)), _3047, 0);
                  _3074 = _3067 + _earthRadius;
                  _3078 = (_3068 * _3068) + (_3066 * _3066);
                  _3083 = -0.0f - _earthRadius;
                  _3084 = sqrt(_3078 + (_3074 * _3074)) - _earthRadius;
                  _3088 = _3066 - _viewPos.x;
                  _3089 = _3068 - _viewPos.z;
                  _3093 = sqrt((_3088 * _3088) + (_3089 * _3089));
                  _3099 = max(((_3093 * _3093) + -400000.0f), 0.0f) * 1e-06f;
                  _3104 = ((_3084 - _cloudAltitude) + _3099) / _cloudThickness;
                  _3105 = (_3073 == 0);
                  if (!(_3105) || ((_3105) && (!((_3104 < 0.0f) || (_3104 > 1.0f))))) {
                    _3121 = _cloudAltitude - _3099;
                    _3126 = _cloudDetailScale * 0.004f;
                    _3128 = _cloudBaseScale * 0.0004f;
                    _3129 = _earthRadius + _3067;
                    _3135 = ((_3083 - _3121) + sqrt(_3078 + (_3129 * _3129))) / _cloudThickness;
                    if (!((_3135 < 0.0f) || (_3135 > 1.0f))) {
                      _3179 = (((_cloudScrollMultiplier * 0.001f) * _cloudFlow) * _time.x) + _cloudSeed;
                      _3180 = _3067 - _3121;
                      _3196 = _3126 / _3128;
                      _3197 = _3196 * _3128;
                      _3199 = _3196 * _3179;
                      _3211 = saturate(max((_3093 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                      _3215 = (4.0f - (_3211 * 3.0f)) * (_cloudDetailScale * 0.001884f);
                      _3219 = _3197 * 4.355f;
                      _3238 = 1.0f - sqrt(saturate((1.0f - _3135) * 1.4285715f));
                      // [sem: expr_sat]
                      _3254 = saturate(saturate((((saturate((_cloudBaseDensity * 0.5f) + 0.175f) * 3.0f) + -1.5f) + (((float4)(__3__36__0__0__g_climateTex2.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((((_3066 / _climateTextureOnePixelMeter.x) + ((float)((int)((int)(_climateTextureSize.x) >> 1)))) / ((float)((int)(_climateTextureSize.x)))), (1.0f - (((_3068 / _climateTextureOnePixelMeter.y) + ((float)((int)((int)(_climateTextureSize.y) >> 1)))) / ((float)((int)(_climateTextureSize.y)))))), 0.0f))).x)) + ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_3128 * (_3066 - _cloudScroll.x)), ((_3128 * _3180) - _3179), (_3128 * (_3068 - _cloudScroll.y))), 0.0f)).x) + -0.5f) * ((_cloudBaseContrast * 10.0f) + 1.0f))) - max((_3238 * 0.5f), ((_3238 * _3238) * _3238))) * saturate(_3135 * 10.0f);
                      _3257 = ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_3215 * _3066) - (_3219 * _cloudScroll.x)), ((_3215 * _3180) - (_3199 * 4.355f)), ((_3215 * _3068) - (_3219 * _cloudScroll.y))), 0.0f)).x) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_3126 * _3066) - (_3197 * _cloudScroll.x)), ((_3126 * _3180) - _3199), ((_3126 * _3068) - (_3197 * _cloudScroll.y))), 0.0f)).x))) * ((saturate(_3135 * 4.0f) * 0.8f) + 0.2f)) * _cloudDetailRatio;
                      _3258 = _3257 * ((_3211 * 0.4f) + 0.1f);
                      _3270 = (saturate((_3254 - _3257) / (1.0f - _3257)) * _cloudAlpha);
                      _3271 = (saturate((_3254 - _3258) / (1.0f - _3258)) * _cloudAlpha);
                    } else {
                      _3270 = 0.0f;
                      _3271 = 0.0f;
                    }
                    _3275 = select(((uint)_cloudDensityVolumeInfo.x < (uint)17), _cloudDensityVolumeInfo.x, 0);
                    if (!(_3105 || (_3275 == 0))) {
                      _3281 = ((_cloudDensityVolumeInfo.y & 32) != 0);
                      _3283 = 0.0f;
                      _3284 = 0;
                      while(true) {
                        if ((uint)_3284 < (uint)_3275) {
                          if (!((((int)((uint)(1) << _3284)) & _3073) == 0)) {
                            _3293 = __3__37__0__0__g_cloudDensityVolumes[_3284]._relativeWorldToLocal[0].x;
                            _3294 = __3__37__0__0__g_cloudDensityVolumes[_3284]._relativeWorldToLocal[1].x;
                            _3295 = __3__37__0__0__g_cloudDensityVolumes[_3284]._relativeWorldToLocal[2].x;
                            _3297 = __3__37__0__0__g_cloudDensityVolumes[_3284]._relativeWorldToLocal[0].y;
                            _3298 = __3__37__0__0__g_cloudDensityVolumes[_3284]._relativeWorldToLocal[1].y;
                            _3299 = __3__37__0__0__g_cloudDensityVolumes[_3284]._relativeWorldToLocal[2].y;
                            _3301 = __3__37__0__0__g_cloudDensityVolumes[_3284]._relativeWorldToLocal[0].z;
                            _3302 = __3__37__0__0__g_cloudDensityVolumes[_3284]._relativeWorldToLocal[1].z;
                            _3303 = __3__37__0__0__g_cloudDensityVolumes[_3284]._relativeWorldToLocal[2].z;
                            _3305 = __3__37__0__0__g_cloudDensityVolumes[_3284]._relativeWorldToLocal[0].w;
                            _3306 = __3__37__0__0__g_cloudDensityVolumes[_3284]._relativeWorldToLocal[1].w;
                            _3307 = __3__37__0__0__g_cloudDensityVolumes[_3284]._relativeWorldToLocal[2].w;
                            _3311 = mad(_3301, _3068, mad(_3297, _3067, (_3293 * _3066))) + _3305;
                            _3315 = mad(_3302, _3068, mad(_3298, _3067, (_3294 * _3066))) + _3306;
                            _3319 = mad(_3303, _3068, mad(_3299, _3067, (_3295 * _3066))) + _3307;
                            _3321 = abs(_3315);
                            _3327 = max((abs(_3311) + -0.5f), max((_3321 + -0.5f), (abs(_3319) + -0.5f)));
                            if (!(_3327 >= 0.0f)) {
                              _3331 = __3__37__0__0__g_cloudDensityVolumes[_3284]._shapeParameter.y;
                              _3334 = max((saturate(_3331) * 0.5f), 0.0001f);
                              _3337 = saturate((_3334 + _3327) / _3334);  // [sem: expr_sat]
                              _3342 = 1.0f - ((_3337 * _3337) * (3.0f - (_3337 * 2.0f)));
                              if (!(_3342 <= 0.0f)) {
                                if (!(_3281) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_3311 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_3315 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_3319 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_3284)) << 3))), 0))).x) > 0.5f)) {
                                  _3371 = __3__37__0__0__g_cloudDensityVolumes[_3284]._shapeParameter.x;
                                  _3372 = __3__37__0__0__g_cloudDensityVolumes[_3284]._shapeParameter.z;
                                  _3373 = __3__37__0__0__g_cloudDensityVolumes[_3284]._shapeParameter.w;
                                  _3375 = __3__37__0__0__g_cloudDensityVolumes[_3284]._macroNoiseParameter.x;
                                  _3376 = __3__37__0__0__g_cloudDensityVolumes[_3284]._macroNoiseParameter.y;
                                  _3377 = __3__37__0__0__g_cloudDensityVolumes[_3284]._macroNoiseParameter.z;
                                  _3378 = __3__37__0__0__g_cloudDensityVolumes[_3284]._macroNoiseParameter.w;
                                  _3380 = __3__37__0__0__g_cloudDensityVolumes[_3284]._detailNoiseParameter.x;
                                  _3381 = __3__37__0__0__g_cloudDensityVolumes[_3284]._detailNoiseParameter.y;
                                  _3382 = __3__37__0__0__g_cloudDensityVolumes[_3284]._detailNoiseParameter.z;
                                  _3383 = __3__37__0__0__g_cloudDensityVolumes[_3284]._detailNoiseParameter.w;
                                  _3385 = __3__37__0__0__g_cloudDensityVolumes[_3284]._modeParameter.x;
                                  _3386 = __3__37__0__0__g_cloudDensityVolumes[_3284]._modeParameter.y;
                                  _3388 = __3__37__0__0__g_cloudDensityVolumes[_3284]._vortexParameter.x;
                                  _3389 = __3__37__0__0__g_cloudDensityVolumes[_3284]._vortexParameter.y;
                                  _3390 = __3__37__0__0__g_cloudDensityVolumes[_3284]._vortexParameter.z;
                                  _3391 = __3__37__0__0__g_cloudDensityVolumes[_3284]._vortexParameter.w;
                                  _3393 = __3__37__0__0__g_cloudDensityVolumes[_3284]._spiralParameter.x;
                                  _3394 = __3__37__0__0__g_cloudDensityVolumes[_3284]._spiralParameter.y;
                                  _3395 = __3__37__0__0__g_cloudDensityVolumes[_3284]._spiralParameter.z;
                                  _3396 = __3__37__0__0__g_cloudDensityVolumes[_3284]._spiralParameter.w;
                                  _3398 = __3__37__0__0__g_cloudDensityVolumes[_3284]._animationParameter.x;
                                  _3399 = __3__37__0__0__g_cloudDensityVolumes[_3284]._animationParameter.y;
                                  _3400 = __3__37__0__0__g_cloudDensityVolumes[_3284]._animationParameter.z;
                                  _3401 = __3__37__0__0__g_cloudDensityVolumes[_3284]._animationParameter.w;
                                  _3403 = __3__37__0__0__g_cloudDensityVolumes[_3284]._flowParameter.x;
                                  _3404 = __3__37__0__0__g_cloudDensityVolumes[_3284]._flowParameter.y;
                                  _3405 = __3__37__0__0__g_cloudDensityVolumes[_3284]._flowParameter.z;
                                  _3407 = __3__37__0__0__g_cloudDensityVolumes[_3284]._tornadoParameter.x;
                                  _3408 = __3__37__0__0__g_cloudDensityVolumes[_3284]._tornadoParameter.y;
                                  _3409 = __3__37__0__0__g_cloudDensityVolumes[_3284]._tornadoParameter.z;
                                  _3410 = __3__37__0__0__g_cloudDensityVolumes[_3284]._tornadoParameter.w;
                                  if (_3281) {
                                    _3454 = sqrt((_3319 * _3319) + (_3311 * _3311)) * 2.0f;
                                    _3458 = saturate(1.0f - (_3454 / max(_3389, 0.0001f)));  // [sem: expr_sat]
                                    _3459 = _time.x * _3401;
                                    _3460 = (_3385 == 1);
                                    _3461 = (_3385 == 2);
                                    if (_3460) {
                                      _3538 = exp2(log2(_3458) * max(_3396, 0.0001f));
                                      _3540 = max(_3395, 0.0001f);
                                      _3544 = _3315 / (((max(_3394, 0.0001f) - _3540) * _3538) + _3540);
                                      _3551 = (((_3458 * _3458) * _3388) * ((_3454 * _3390) + _3315)) - (_3458 * _3459);
                                      _3552 = sin(_3551);
                                      _3553 = cos(_3551);
                                      _3556 = (_3553 * _3311) - (_3552 * _3319);
                                      _3559 = (_3553 * _3319) + (_3552 * _3311);
                                      if (_3461) {
                                        _3561 = 0.0f;
                                        _3562 = 1.0f;
                                        _3563 = _3538;
                                        _3564 = _3458;
                                        _3565 = _3556;
                                        _3566 = _3544;
                                        _3567 = _3559;
                                        _3587 = _3562;
                                        _3588 = _3563;
                                        _3589 = _3564;
                                        _3590 = _3565;
                                        _3591 = _3566;
                                        _3592 = _3567;
                                        _3593 = max(_3561, ((_3321 * 2.0f) + -1.0f));
                                      } else {
                                        _3572 = _3538;
                                        _3573 = _3556;
                                        _3574 = _3544;
                                        _3575 = _3559;
                                        _3576 = _3573 * 2.0f;
                                        _3577 = _3574 * 2.0f;
                                        _3578 = _3575 * 2.0f;
                                        _3587 = 1.0f;
                                        _3588 = _3572;
                                        _3589 = _3458;
                                        _3590 = _3573;
                                        _3591 = _3574;
                                        _3592 = _3575;
                                        _3593 = (sqrt(((_3577 * _3577) + (_3576 * _3576)) + (_3578 * _3578)) + -1.0f);
                                      }
                                    } else {
                                      if (_3461) {
                                        _3465 = saturate(_3315 + 0.5f);  // [sem: expr_sat]
                                        _3471 = max(_3407, 0.0001f);
                                        _3474 = ((max(_3408, 0.0001f) - _3471) * exp2(log2(_3465) * max(_3409, 0.0001f))) + _3471;
                                        _3476 = atan(_3319 / _3311);
                                        _3479 = (_3311 < 0.0f);
                                        _3480 = (_3311 == 0.0f);
                                        _3481 = (_3319 >= 0.0f);
                                        _3482 = (_3319 < 0.0f);
                                        _3492 = max(((float)((uint)((uint)(_3386)))), 1.0f);
                                        _3493 = _3465 * _3390;
                                        _3504 = _3474 * _3383;
                                        _3506 = max((_3474 - _3504), 0.0f);
                                        _3507 = _3454 - _3506;
                                        _3508 = _3506 * (acos(min(max(cos(((((_3493 * -6.2831855f) - _3459) + select((_3480 && _3481), 1.5707964f, select((_3480 && _3482), -1.5707964f, select((_3479 && _3482), (_3476 + -3.1415927f), select((_3479 && _3481), (_3476 + 3.1415927f), _3476))))) * _3492) + _3393), -1.0f), 1.0f)) / _3492);
                                        _3513 = _3454 - _3474;
                                        _3522 = saturate(1.0f - (_3454 / _3474));  // [sem: expr_sat]
                                        _3525 = ((_3522 + _3493) * _3388) - _3459;
                                        _3526 = sin(_3525);
                                        _3527 = cos(_3525);
                                        _3561 = ((saturate(_3391) * (((-0.0f - _3513) - _3504) + sqrt((_3507 * _3507) + (_3508 * _3508)))) + _3513);
                                        _3562 = _3474;
                                        _3563 = 0.0f;
                                        _3564 = _3522;
                                        _3565 = ((_3527 * _3311) - (_3526 * _3319));
                                        _3566 = _3315;
                                        _3567 = ((_3527 * _3319) + (_3526 * _3311));
                                        _3587 = _3562;
                                        _3588 = _3563;
                                        _3589 = _3564;
                                        _3590 = _3565;
                                        _3591 = _3566;
                                        _3592 = _3567;
                                        _3593 = max(_3561, ((_3321 * 2.0f) + -1.0f));
                                      } else {
                                        _3572 = 0.0f;
                                        _3573 = _3311;
                                        _3574 = _3315;
                                        _3575 = _3319;
                                        _3576 = _3573 * 2.0f;
                                        _3577 = _3574 * 2.0f;
                                        _3578 = _3575 * 2.0f;
                                        _3587 = 1.0f;
                                        _3588 = _3572;
                                        _3589 = _3458;
                                        _3590 = _3573;
                                        _3591 = _3574;
                                        _3592 = _3575;
                                        _3593 = (sqrt(((_3577 * _3577) + (_3576 * _3576)) + (_3578 * _3578)) + -1.0f);
                                      }
                                    }
                                    if (_3376 > 0.0f) {
                                      _3596 = _time.x * _3399;
                                      _3600 = max(_3375, 0.0001f);
                                      _3618 = (_3593 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_3596 * _3403) + _3377) + (_3600 * _3590)), (((_3596 * _3404) + _3378) + (_3600 * _3591)), (((_3596 * _3405) + _3382) + (_3600 * _3592))), 0.0f)).x) + -0.5f) * _3376));
                                    } else {
                                      _3618 = _3593;
                                    }
                                    if (_3460 && (_3391 > 0.0f)) {
                                      _3623 = atan(_3319 / _3311);
                                      _3626 = (_3311 < 0.0f);
                                      _3627 = (_3311 == 0.0f);
                                      _3628 = (_3319 >= 0.0f);
                                      _3629 = (_3319 < 0.0f);
                                      _3651 = (_3618 - (((_3391 * 0.5f) * _3589) * cos(((((_3454 * _3390) - _3459) + select((_3627 && _3628), 1.5707964f, select((_3627 && _3629), -1.5707964f, select((_3626 && _3629), (_3623 + -3.1415927f), select((_3626 && _3628), (_3623 + 3.1415927f), _3623))))) * max(((float)((uint)((uint)(_3386)))), 1.0f)) + _3393)));
                                    } else {
                                      _3651 = _3618;
                                    }
                                    if (_3461 && (_3410 > 0.0f)) {
                                      _3659 = max(_3651, ((_3587 * _3410) - _3454));
                                    } else {
                                      _3659 = _3651;
                                    }
                                    _3661 = max(_3373, 0.0001f);
                                    _3667 = saturate((((_3372 - (_3588 * _3398)) + _3659) + _3661) / (_3661 * 2.0f));  // [sem: expr_sat]
                                    _3672 = 1.0f - ((_3667 * _3667) * (3.0f - (_3667 * 2.0f)));
                                    if (!((_3672 >= 1.0f) || ((((_cloudDensityVolumeInfo.y & 2) != 0) || (_3381 <= 0.0f)) || (_3672 <= 0.0f)))) {
                                      _3680 = _time.x * _3400;
                                      _3684 = max(_3380, 0.0001f);
                                      // [sem: expr_sat]
                                      _3708 = saturate(_3672 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_3680 * _3403) + _3377) + (_3684 * _3590)), (((_3680 * _3404) + _3378) + (_3684 * _3591)), (((_3680 * _3405) + _3382) + (_3684 * _3592))), 0.0f)).x) * _3381) * saturate(1.0f - abs((_3672 * 2.0f) + -1.0f))));
                                    } else {
                                      _3708 = _3672;  // [sem: expr_sat]
                                    }
                                    _3713 = (((_3342 * _3371) * _3708) + _3283);
                                  } else {
                                    _3416 = (max(_3376, 0.0f) * 0.5f) + (max(_3373, 0.0001f) - _3372);
                                    if (_3385 == 1) {
                                      _3438 = (((_3416 + 1.001f) + max(_3398, 0.0f)) + (max(_3391, 0.0f) * 0.5f));
                                      _3439 = (1.0f / max(max(_3394, _3395), 0.0001f));
                                    } else {
                                      if (_3385 == 2) {
                                        _3438 = ((_3416 + 0.001f) + max(max(_3407, _3408), 0.0001f));
                                        _3439 = 0.0f;
                                      } else {
                                        _3438 = (_3416 + 1.001f);
                                        _3439 = 1.0f;
                                      }
                                    }
                                    _3440 = _3438 * 0.5f;
                                    _3441 = _3439 * _3315;
                                    if (_3440 > 0.0f) {
                                      if (dot(float3(_3311, _3441, _3319), float3(_3311, _3441, _3319)) < (_3440 * _3440)) {
                                        _3454 = sqrt((_3319 * _3319) + (_3311 * _3311)) * 2.0f;
                                        _3458 = saturate(1.0f - (_3454 / max(_3389, 0.0001f)));  // [sem: expr_sat]
                                        _3459 = _time.x * _3401;
                                        _3460 = (_3385 == 1);
                                        _3461 = (_3385 == 2);
                                        if (_3460) {
                                          _3538 = exp2(log2(_3458) * max(_3396, 0.0001f));
                                          _3540 = max(_3395, 0.0001f);
                                          _3544 = _3315 / (((max(_3394, 0.0001f) - _3540) * _3538) + _3540);
                                          _3551 = (((_3458 * _3458) * _3388) * ((_3454 * _3390) + _3315)) - (_3458 * _3459);
                                          _3552 = sin(_3551);
                                          _3553 = cos(_3551);
                                          _3556 = (_3553 * _3311) - (_3552 * _3319);
                                          _3559 = (_3553 * _3319) + (_3552 * _3311);
                                          if (_3461) {
                                            _3561 = 0.0f;
                                            _3562 = 1.0f;
                                            _3563 = _3538;
                                            _3564 = _3458;
                                            _3565 = _3556;
                                            _3566 = _3544;
                                            _3567 = _3559;
                                            _3587 = _3562;
                                            _3588 = _3563;
                                            _3589 = _3564;
                                            _3590 = _3565;
                                            _3591 = _3566;
                                            _3592 = _3567;
                                            _3593 = max(_3561, ((_3321 * 2.0f) + -1.0f));
                                          } else {
                                            _3572 = _3538;
                                            _3573 = _3556;
                                            _3574 = _3544;
                                            _3575 = _3559;
                                            _3576 = _3573 * 2.0f;
                                            _3577 = _3574 * 2.0f;
                                            _3578 = _3575 * 2.0f;
                                            _3587 = 1.0f;
                                            _3588 = _3572;
                                            _3589 = _3458;
                                            _3590 = _3573;
                                            _3591 = _3574;
                                            _3592 = _3575;
                                            _3593 = (sqrt(((_3577 * _3577) + (_3576 * _3576)) + (_3578 * _3578)) + -1.0f);
                                          }
                                        } else {
                                          if (_3461) {
                                            _3465 = saturate(_3315 + 0.5f);  // [sem: expr_sat]
                                            _3471 = max(_3407, 0.0001f);
                                            _3474 = ((max(_3408, 0.0001f) - _3471) * exp2(log2(_3465) * max(_3409, 0.0001f))) + _3471;
                                            _3476 = atan(_3319 / _3311);
                                            _3479 = (_3311 < 0.0f);
                                            _3480 = (_3311 == 0.0f);
                                            _3481 = (_3319 >= 0.0f);
                                            _3482 = (_3319 < 0.0f);
                                            _3492 = max(((float)((uint)((uint)(_3386)))), 1.0f);
                                            _3493 = _3465 * _3390;
                                            _3504 = _3474 * _3383;
                                            _3506 = max((_3474 - _3504), 0.0f);
                                            _3507 = _3454 - _3506;
                                            _3508 = _3506 * (acos(min(max(cos(((((_3493 * -6.2831855f) - _3459) + select((_3480 && _3481), 1.5707964f, select((_3480 && _3482), -1.5707964f, select((_3479 && _3482), (_3476 + -3.1415927f), select((_3479 && _3481), (_3476 + 3.1415927f), _3476))))) * _3492) + _3393), -1.0f), 1.0f)) / _3492);
                                            _3513 = _3454 - _3474;
                                            _3522 = saturate(1.0f - (_3454 / _3474));  // [sem: expr_sat]
                                            _3525 = ((_3522 + _3493) * _3388) - _3459;
                                            _3526 = sin(_3525);
                                            _3527 = cos(_3525);
                                            _3561 = ((saturate(_3391) * (((-0.0f - _3513) - _3504) + sqrt((_3507 * _3507) + (_3508 * _3508)))) + _3513);
                                            _3562 = _3474;
                                            _3563 = 0.0f;
                                            _3564 = _3522;
                                            _3565 = ((_3527 * _3311) - (_3526 * _3319));
                                            _3566 = _3315;
                                            _3567 = ((_3527 * _3319) + (_3526 * _3311));
                                            _3587 = _3562;
                                            _3588 = _3563;
                                            _3589 = _3564;
                                            _3590 = _3565;
                                            _3591 = _3566;
                                            _3592 = _3567;
                                            _3593 = max(_3561, ((_3321 * 2.0f) + -1.0f));
                                          } else {
                                            _3572 = 0.0f;
                                            _3573 = _3311;
                                            _3574 = _3315;
                                            _3575 = _3319;
                                            _3576 = _3573 * 2.0f;
                                            _3577 = _3574 * 2.0f;
                                            _3578 = _3575 * 2.0f;
                                            _3587 = 1.0f;
                                            _3588 = _3572;
                                            _3589 = _3458;
                                            _3590 = _3573;
                                            _3591 = _3574;
                                            _3592 = _3575;
                                            _3593 = (sqrt(((_3577 * _3577) + (_3576 * _3576)) + (_3578 * _3578)) + -1.0f);
                                          }
                                        }
                                        if (_3376 > 0.0f) {
                                          _3596 = _time.x * _3399;
                                          _3600 = max(_3375, 0.0001f);
                                          _3618 = (_3593 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_3596 * _3403) + _3377) + (_3600 * _3590)), (((_3596 * _3404) + _3378) + (_3600 * _3591)), (((_3596 * _3405) + _3382) + (_3600 * _3592))), 0.0f)).x) + -0.5f) * _3376));
                                        } else {
                                          _3618 = _3593;
                                        }
                                        if (_3460 && (_3391 > 0.0f)) {
                                          _3623 = atan(_3319 / _3311);
                                          _3626 = (_3311 < 0.0f);
                                          _3627 = (_3311 == 0.0f);
                                          _3628 = (_3319 >= 0.0f);
                                          _3629 = (_3319 < 0.0f);
                                          _3651 = (_3618 - (((_3391 * 0.5f) * _3589) * cos(((((_3454 * _3390) - _3459) + select((_3627 && _3628), 1.5707964f, select((_3627 && _3629), -1.5707964f, select((_3626 && _3629), (_3623 + -3.1415927f), select((_3626 && _3628), (_3623 + 3.1415927f), _3623))))) * max(((float)((uint)((uint)(_3386)))), 1.0f)) + _3393)));
                                        } else {
                                          _3651 = _3618;
                                        }
                                        if (_3461 && (_3410 > 0.0f)) {
                                          _3659 = max(_3651, ((_3587 * _3410) - _3454));
                                        } else {
                                          _3659 = _3651;
                                        }
                                        _3661 = max(_3373, 0.0001f);
                                        // [sem: expr_sat]
                                        _3667 = saturate((((_3372 - (_3588 * _3398)) + _3659) + _3661) / (_3661 * 2.0f));
                                        _3672 = 1.0f - ((_3667 * _3667) * (3.0f - (_3667 * 2.0f)));
                                        if (!((_3672 >= 1.0f) || ((((_cloudDensityVolumeInfo.y & 2) != 0) || (_3381 <= 0.0f)) || (_3672 <= 0.0f)))) {
                                          _3680 = _time.x * _3400;
                                          _3684 = max(_3380, 0.0001f);
                                          // [sem: expr_sat]
                                          _3708 = saturate(_3672 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_3680 * _3403) + _3377) + (_3684 * _3590)), (((_3680 * _3404) + _3378) + (_3684 * _3591)), (((_3680 * _3405) + _3382) + (_3684 * _3592))), 0.0f)).x) * _3381) * saturate(1.0f - abs((_3672 * 2.0f) + -1.0f))));
                                        } else {
                                          _3708 = _3672;  // [sem: expr_sat]
                                        }
                                        _3713 = (((_3342 * _3371) * _3708) + _3283);
                                      } else {
                                        _3713 = _3283;
                                      }
                                    } else {
                                      _3713 = _3283;
                                    }
                                  }
                                } else {
                                  _3713 = _3283;
                                }
                              } else {
                                _3713 = _3283;
                              }
                            } else {
                              _3713 = _3283;
                            }
                          } else {
                            _3713 = _3283;
                          }
                          _3714 = (int)(_3284) + (int)(1);
                          if ((uint)_3714 < (uint)16) {
                            _3283 = _3713;
                            _3284 = _3714;
                            continue;
                          } else {
                            _3717 = _3713;
                          }
                        } else {
                          _3717 = _3283;
                        }
                        _3720 = saturate(_3717);  // [sem: _3717_sat]
                        break;
                      }
                    } else {
                      _3720 = 0.0f;  // [sem: _3717_sat]
                    }
                    _3722 = saturate(_3720 + _3271);  // [sem: expr_sat]
                    _3740 = ((((exp2((((_3060 * -0.0072134747f) * _3061) * _distanceScale) * (_cloudScatteringCoefficient / _distanceScale)) * (saturate(_3720 + _3270) - _3722)) + _3722) * _3061) + _3060);
                    _3741 = _3065 + _3061;
                    _3742 = _3066 + _3062;
                    _3743 = _3067 + _3063;
                    _3744 = _3068 + _3064;
                    _3745 = _3061 * 1.3f;
                    _3746 = _3062 * 1.3f;
                    _3747 = _3063 * 1.3f;
                    _3748 = _3064 * 1.3f;
                    _3749 = (int)(_3069) + (int)(1);
                    if ((uint)_3749 < (uint)6) {
                      _3060 = _3740;
                      _3061 = _3745;
                      _3062 = _3746;
                      _3063 = _3747;
                      _3064 = _3748;
                      _3065 = _3741;
                      _3066 = _3742;
                      _3067 = _3743;
                      _3068 = _3744;
                      _3069 = _3749;
                      continue;
                    } else {
                      _3752 = _3740;
                    }
                  } else {
                    bool __branch_chain_3110;
                    if (!((_3065 > _3046) && (_3084 > (_cloudThickness + _cloudAltitude)))) {
                      _3740 = _3060;
                      __branch_chain_3110 = true;
                    } else {
                      if (!(dot(float3(_3066, _3074, _3068), float3(_2654, _2655, _2656)) >= 0.0f)) {
                        _3740 = _3060;
                        __branch_chain_3110 = true;
                      } else {
                        _3752 = _3060;
                        __branch_chain_3110 = false;
                      }
                    }
                    if (__branch_chain_3110) {
                      _3741 = _3065 + _3061;
                      _3742 = _3066 + _3062;
                      _3743 = _3067 + _3063;
                      _3744 = _3068 + _3064;
                      _3745 = _3061 * 1.3f;
                      _3746 = _3062 * 1.3f;
                      _3747 = _3063 * 1.3f;
                      _3748 = _3064 * 1.3f;
                      _3749 = (int)(_3069) + (int)(1);
                      if ((uint)_3749 < (uint)6) {
                        _3060 = _3740;
                        _3061 = _3745;
                        _3062 = _3746;
                        _3063 = _3747;
                        _3064 = _3748;
                        _3065 = _3741;
                        _3066 = _3742;
                        _3067 = _3743;
                        _3068 = _3744;
                        _3069 = _3749;
                        continue;
                      } else {
                        _3752 = _3740;
                      }
                    }
                  }
                  // [sem: _3__36__0__0__g_climateTex2_sampleLod]
                  _3782 = __3__36__0__0__g_climateTex2.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_climateTextureSize.x) >> 1))) + (_699 / _climateTextureOnePixelMeter.x)) / ((float)((int)(_climateTextureSize.x)))), (1.0f - ((((float)((int)((int)(_climateTextureSize.y) >> 1))) + (_701 / _climateTextureOnePixelMeter.y)) / ((float)((int)(_climateTextureSize.y)))))), 0.0f);
                  _3786 = select(((_cloudDensityVolumeInfo.y & 4) != 0), 1, (((uint)((uint)(_cloudDensityVolumeInfo.y)) >> 1) & 1));
                  _3787 = _699 + 50.0f;
                  _3788 = _700 + 200.0f;
                  _3789 = _3787 - _viewPos.x;
                  _3790 = _701 - _viewPos.z;
                  _3794 = sqrt((_3789 * _3789) + (_3790 * _3790));
                  _3799 = _cloudAltitude - (max(((_3794 * _3794) + -400000.0f), 0.0f) * 1e-06f);
                  _3802 = _cloudDetailScale * 0.004f;
                  _3805 = _cloudBaseScale * 0.0004f;
                  _3806 = _earthRadius + _3788;
                  _3808 = _3806 * _3806;
                  _3814 = ((_3083 - _3799) + sqrt(((_3787 * _3787) + _1369) + _3808)) / _cloudThickness;
                  if (!((_3814 < 0.0f) || (_3814 > 1.0f))) {
                    _3838 = (((_cloudScrollMultiplier * 0.001f) * _cloudFlow) * _time.x) + _cloudSeed;
                    _3839 = _3788 - _3799;
                    _3855 = _3802 / _3805;
                    _3856 = _3855 * _3805;
                    _3858 = _3855 * _3838;
                    _3870 = saturate(max((_3794 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                    _3874 = (4.0f - (_3870 * 3.0f)) * (_cloudDetailScale * 0.001884f);
                    _3878 = _3856 * 4.355f;
                    _3895 = 1.0f - sqrt(saturate((1.0f - _3814) * 1.4285715f));
                    _3917 = ((((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_3802 * _3787) - (_3856 * _cloudScroll.x)), ((_3839 * _3802) - _3858), ((_3802 * _701) - (_3856 * _cloudScroll.y))), 0.0f)).x)) * _cloudDetailRatio) * ((_3870 * 0.4f) + 0.1f)) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_3874 * _3787) - (_3878 * _cloudScroll.x)), ((_3874 * _3839) - (_3858 * 4.355f)), ((_3874 * _701) - (_3878 * _cloudScroll.y))), 0.0f)).x)) * ((saturate(_3814 * 4.0f) * 0.8f) + 0.2f);
                    _3924 = (saturate(((saturate(saturate(((_3782.x + -1.5f) + (saturate((_cloudBaseDensity * 0.5f) + 0.175f) * 3.0f)) + ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_3805 * (_3787 - _cloudScroll.x)), ((_3805 * _3839) - _3838), (_3805 * (_701 - _cloudScroll.y))), 0.0f)).x) + -0.5f) * ((_cloudBaseContrast * 10.0f) + 1.0f))) - max((_3895 * 0.5f), ((_3895 * _3895) * _3895))) * saturate(_3814 * 10.0f)) - _3917) / (1.0f - _3917)) * _cloudAlpha);
                  } else {
                    _3924 = 0.0f;
                  }
                  _3926 = (_cloudFadeRange > 1e-05f);
                  if (_3926) {
                    _3936 = saturate(((_3794 * (1.0f - _cloudNear)) / max(1e-05f, _cloudFadeRange)) + _cloudNear);  // [sem: expr_sat]
                  } else {
                    _3936 = 1.0f;  // [sem: expr_sat]
                  }
                  _3940 = ((uint)((int)((uint)((uint)(_cloudDensityVolumeInfo.x)) + (uint)(-1))) > (uint)15);
                  if (!_3940) {
                    _3943 = ((_cloudDensityVolumeInfo.y & 32) != 0);
                    _3945 = 0.0f;
                    _3946 = 0;
                    while(true) {
                      if ((uint)_3946 < (uint)_cloudDensityVolumeInfo.x) {
                        if (!((uint)(_3946 & 16) > (uint)15)) {
                          _3954 = __3__37__0__0__g_cloudDensityVolumes[_3946]._relativeWorldToLocal[0].x;
                          _3955 = __3__37__0__0__g_cloudDensityVolumes[_3946]._relativeWorldToLocal[1].x;
                          _3956 = __3__37__0__0__g_cloudDensityVolumes[_3946]._relativeWorldToLocal[2].x;
                          _3958 = __3__37__0__0__g_cloudDensityVolumes[_3946]._relativeWorldToLocal[0].y;
                          _3959 = __3__37__0__0__g_cloudDensityVolumes[_3946]._relativeWorldToLocal[1].y;
                          _3960 = __3__37__0__0__g_cloudDensityVolumes[_3946]._relativeWorldToLocal[2].y;
                          _3962 = __3__37__0__0__g_cloudDensityVolumes[_3946]._relativeWorldToLocal[0].z;
                          _3963 = __3__37__0__0__g_cloudDensityVolumes[_3946]._relativeWorldToLocal[1].z;
                          _3964 = __3__37__0__0__g_cloudDensityVolumes[_3946]._relativeWorldToLocal[2].z;
                          _3966 = __3__37__0__0__g_cloudDensityVolumes[_3946]._relativeWorldToLocal[0].w;
                          _3967 = __3__37__0__0__g_cloudDensityVolumes[_3946]._relativeWorldToLocal[1].w;
                          _3968 = __3__37__0__0__g_cloudDensityVolumes[_3946]._relativeWorldToLocal[2].w;
                          _3972 = mad(_3962, _701, mad(_3958, _3788, (_3954 * _3787))) + _3966;
                          _3976 = mad(_3963, _701, mad(_3959, _3788, (_3955 * _3787))) + _3967;
                          _3980 = mad(_3964, _701, mad(_3960, _3788, (_3956 * _3787))) + _3968;
                          _3982 = abs(_3976);
                          _3988 = max((abs(_3972) + -0.5f), max((_3982 + -0.5f), (abs(_3980) + -0.5f)));
                          if (!(_3988 >= 0.0f)) {
                            _3992 = __3__37__0__0__g_cloudDensityVolumes[_3946]._shapeParameter.y;
                            _3995 = max((saturate(_3992) * 0.5f), 0.0001f);
                            _3998 = saturate((_3995 + _3988) / _3995);  // [sem: expr_sat]
                            _4003 = 1.0f - ((_3998 * _3998) * (3.0f - (_3998 * 2.0f)));
                            if (!(_4003 <= 0.0f)) {
                              if (!(_3943) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_3972 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_3976 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_3980 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_3946)) << 3))), 0))).x) > 0.5f)) {
                                _4032 = __3__37__0__0__g_cloudDensityVolumes[_3946]._shapeParameter.x;
                                _4033 = __3__37__0__0__g_cloudDensityVolumes[_3946]._shapeParameter.z;
                                _4034 = __3__37__0__0__g_cloudDensityVolumes[_3946]._shapeParameter.w;
                                _4036 = __3__37__0__0__g_cloudDensityVolumes[_3946]._macroNoiseParameter.x;
                                _4037 = __3__37__0__0__g_cloudDensityVolumes[_3946]._macroNoiseParameter.y;
                                _4038 = __3__37__0__0__g_cloudDensityVolumes[_3946]._macroNoiseParameter.z;
                                _4039 = __3__37__0__0__g_cloudDensityVolumes[_3946]._macroNoiseParameter.w;
                                _4041 = __3__37__0__0__g_cloudDensityVolumes[_3946]._detailNoiseParameter.x;
                                _4042 = __3__37__0__0__g_cloudDensityVolumes[_3946]._detailNoiseParameter.y;
                                _4043 = __3__37__0__0__g_cloudDensityVolumes[_3946]._detailNoiseParameter.z;
                                _4044 = __3__37__0__0__g_cloudDensityVolumes[_3946]._detailNoiseParameter.w;
                                _4046 = __3__37__0__0__g_cloudDensityVolumes[_3946]._modeParameter.x;
                                _4047 = __3__37__0__0__g_cloudDensityVolumes[_3946]._modeParameter.y;
                                _4049 = __3__37__0__0__g_cloudDensityVolumes[_3946]._vortexParameter.x;
                                _4050 = __3__37__0__0__g_cloudDensityVolumes[_3946]._vortexParameter.y;
                                _4051 = __3__37__0__0__g_cloudDensityVolumes[_3946]._vortexParameter.z;
                                _4052 = __3__37__0__0__g_cloudDensityVolumes[_3946]._vortexParameter.w;
                                _4054 = __3__37__0__0__g_cloudDensityVolumes[_3946]._spiralParameter.x;
                                _4055 = __3__37__0__0__g_cloudDensityVolumes[_3946]._spiralParameter.y;
                                _4056 = __3__37__0__0__g_cloudDensityVolumes[_3946]._spiralParameter.z;
                                _4057 = __3__37__0__0__g_cloudDensityVolumes[_3946]._spiralParameter.w;
                                _4059 = __3__37__0__0__g_cloudDensityVolumes[_3946]._animationParameter.x;
                                _4060 = __3__37__0__0__g_cloudDensityVolumes[_3946]._animationParameter.y;
                                _4061 = __3__37__0__0__g_cloudDensityVolumes[_3946]._animationParameter.z;
                                _4062 = __3__37__0__0__g_cloudDensityVolumes[_3946]._animationParameter.w;
                                _4064 = __3__37__0__0__g_cloudDensityVolumes[_3946]._flowParameter.x;
                                _4065 = __3__37__0__0__g_cloudDensityVolumes[_3946]._flowParameter.y;
                                _4066 = __3__37__0__0__g_cloudDensityVolumes[_3946]._flowParameter.z;
                                _4068 = __3__37__0__0__g_cloudDensityVolumes[_3946]._tornadoParameter.x;
                                _4069 = __3__37__0__0__g_cloudDensityVolumes[_3946]._tornadoParameter.y;
                                _4070 = __3__37__0__0__g_cloudDensityVolumes[_3946]._tornadoParameter.z;
                                _4071 = __3__37__0__0__g_cloudDensityVolumes[_3946]._tornadoParameter.w;
                                if (_3943) {
                                  _4115 = sqrt((_3980 * _3980) + (_3972 * _3972)) * 2.0f;
                                  _4119 = saturate(1.0f - (_4115 / max(_4050, 0.0001f)));  // [sem: expr_sat]
                                  _4120 = _time.x * _4062;
                                  _4121 = (_4046 == 1);
                                  _4122 = (_4046 == 2);
                                  if (_4121) {
                                    _4199 = exp2(log2(_4119) * max(_4057, 0.0001f));
                                    _4201 = max(_4056, 0.0001f);
                                    _4205 = _3976 / (((max(_4055, 0.0001f) - _4201) * _4199) + _4201);
                                    _4212 = (((_4119 * _4119) * _4049) * ((_4115 * _4051) + _3976)) - (_4119 * _4120);
                                    _4213 = sin(_4212);
                                    _4214 = cos(_4212);
                                    _4217 = (_4214 * _3972) - (_4213 * _3980);
                                    _4220 = (_4214 * _3980) + (_4213 * _3972);
                                    if (_4122) {
                                      _4222 = 0.0f;
                                      _4223 = 1.0f;
                                      _4224 = _4199;
                                      _4225 = _4119;
                                      _4226 = _4217;
                                      _4227 = _4205;
                                      _4228 = _4220;
                                      _4248 = _4223;
                                      _4249 = _4224;
                                      _4250 = _4225;
                                      _4251 = _4226;
                                      _4252 = _4227;
                                      _4253 = _4228;
                                      _4254 = max(_4222, ((_3982 * 2.0f) + -1.0f));
                                    } else {
                                      _4233 = _4199;
                                      _4234 = _4217;
                                      _4235 = _4205;
                                      _4236 = _4220;
                                      _4237 = _4234 * 2.0f;
                                      _4238 = _4235 * 2.0f;
                                      _4239 = _4236 * 2.0f;
                                      _4248 = 1.0f;
                                      _4249 = _4233;
                                      _4250 = _4119;
                                      _4251 = _4234;
                                      _4252 = _4235;
                                      _4253 = _4236;
                                      _4254 = (sqrt(((_4238 * _4238) + (_4237 * _4237)) + (_4239 * _4239)) + -1.0f);
                                    }
                                  } else {
                                    if (_4122) {
                                      _4126 = saturate(_3976 + 0.5f);  // [sem: expr_sat]
                                      _4132 = max(_4068, 0.0001f);
                                      _4135 = ((max(_4069, 0.0001f) - _4132) * exp2(log2(_4126) * max(_4070, 0.0001f))) + _4132;
                                      _4137 = atan(_3980 / _3972);
                                      _4140 = (_3972 < 0.0f);
                                      _4141 = (_3972 == 0.0f);
                                      _4142 = (_3980 >= 0.0f);
                                      _4143 = (_3980 < 0.0f);
                                      _4153 = max(((float)((uint)((uint)(_4047)))), 1.0f);
                                      _4154 = _4126 * _4051;
                                      _4165 = _4135 * _4044;
                                      _4167 = max((_4135 - _4165), 0.0f);
                                      _4168 = _4115 - _4167;
                                      _4169 = _4167 * (acos(min(max(cos(((((_4154 * -6.2831855f) - _4120) + select((_4141 && _4142), 1.5707964f, select((_4141 && _4143), -1.5707964f, select((_4140 && _4143), (_4137 + -3.1415927f), select((_4140 && _4142), (_4137 + 3.1415927f), _4137))))) * _4153) + _4054), -1.0f), 1.0f)) / _4153);
                                      _4174 = _4115 - _4135;
                                      _4183 = saturate(1.0f - (_4115 / _4135));  // [sem: expr_sat]
                                      _4186 = ((_4183 + _4154) * _4049) - _4120;
                                      _4187 = sin(_4186);
                                      _4188 = cos(_4186);
                                      _4222 = ((saturate(_4052) * (((-0.0f - _4174) - _4165) + sqrt((_4168 * _4168) + (_4169 * _4169)))) + _4174);
                                      _4223 = _4135;
                                      _4224 = 0.0f;
                                      _4225 = _4183;
                                      _4226 = ((_4188 * _3972) - (_4187 * _3980));
                                      _4227 = _3976;
                                      _4228 = ((_4188 * _3980) + (_4187 * _3972));
                                      _4248 = _4223;
                                      _4249 = _4224;
                                      _4250 = _4225;
                                      _4251 = _4226;
                                      _4252 = _4227;
                                      _4253 = _4228;
                                      _4254 = max(_4222, ((_3982 * 2.0f) + -1.0f));
                                    } else {
                                      _4233 = 0.0f;
                                      _4234 = _3972;
                                      _4235 = _3976;
                                      _4236 = _3980;
                                      _4237 = _4234 * 2.0f;
                                      _4238 = _4235 * 2.0f;
                                      _4239 = _4236 * 2.0f;
                                      _4248 = 1.0f;
                                      _4249 = _4233;
                                      _4250 = _4119;
                                      _4251 = _4234;
                                      _4252 = _4235;
                                      _4253 = _4236;
                                      _4254 = (sqrt(((_4238 * _4238) + (_4237 * _4237)) + (_4239 * _4239)) + -1.0f);
                                    }
                                  }
                                  if (_4037 > 0.0f) {
                                    _4257 = _time.x * _4060;
                                    _4261 = max(_4036, 0.0001f);
                                    _4279 = (_4254 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_4257 * _4064) + _4038) + (_4261 * _4251)), (((_4257 * _4065) + _4039) + (_4261 * _4252)), (((_4257 * _4066) + _4043) + (_4261 * _4253))), 0.0f)).x) + -0.5f) * _4037));
                                  } else {
                                    _4279 = _4254;
                                  }
                                  if (_4121 && (_4052 > 0.0f)) {
                                    _4284 = atan(_3980 / _3972);
                                    _4287 = (_3972 < 0.0f);
                                    _4288 = (_3972 == 0.0f);
                                    _4289 = (_3980 >= 0.0f);
                                    _4290 = (_3980 < 0.0f);
                                    _4312 = (_4279 - (((_4052 * 0.5f) * _4250) * cos(((((_4115 * _4051) - _4120) + select((_4288 && _4289), 1.5707964f, select((_4288 && _4290), -1.5707964f, select((_4287 && _4290), (_4284 + -3.1415927f), select((_4287 && _4289), (_4284 + 3.1415927f), _4284))))) * max(((float)((uint)((uint)(_4047)))), 1.0f)) + _4054)));
                                  } else {
                                    _4312 = _4279;
                                  }
                                  if (_4122 && (_4071 > 0.0f)) {
                                    _4320 = max(_4312, ((_4248 * _4071) - _4115));
                                  } else {
                                    _4320 = _4312;
                                  }
                                  _4322 = max(_4034, 0.0001f);
                                  _4328 = saturate((((_4033 - (_4249 * _4059)) + _4320) + _4322) / (_4322 * 2.0f));  // [sem: expr_sat]
                                  _4333 = 1.0f - ((_4328 * _4328) * (3.0f - (_4328 * 2.0f)));
                                  if (!((_4333 >= 1.0f) || (((_3786 == 1) || (_4042 <= 0.0f)) || (_4333 <= 0.0f)))) {
                                    _4342 = _time.x * _4061;
                                    _4346 = max(_4041, 0.0001f);
                                    // [sem: expr_sat]
                                    _4370 = saturate(_4333 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_4342 * _4064) + _4038) + (_4346 * _4251)), (((_4342 * _4065) + _4039) + (_4346 * _4252)), (((_4342 * _4066) + _4043) + (_4346 * _4253))), 0.0f)).x) * _4042) * saturate(1.0f - abs((_4333 * 2.0f) + -1.0f))));
                                  } else {
                                    _4370 = _4333;  // [sem: expr_sat]
                                  }
                                  _4375 = (((_4003 * _4032) * _4370) + _3945);
                                } else {
                                  _4077 = (max(_4037, 0.0f) * 0.5f) + (max(_4034, 0.0001f) - _4033);
                                  if (_4046 == 1) {
                                    _4099 = (((_4077 + 1.001f) + max(_4059, 0.0f)) + (max(_4052, 0.0f) * 0.5f));
                                    _4100 = (1.0f / max(max(_4055, _4056), 0.0001f));
                                  } else {
                                    if (_4046 == 2) {
                                      _4099 = ((_4077 + 0.001f) + max(max(_4068, _4069), 0.0001f));
                                      _4100 = 0.0f;
                                    } else {
                                      _4099 = (_4077 + 1.001f);
                                      _4100 = 1.0f;
                                    }
                                  }
                                  _4101 = _4099 * 0.5f;
                                  _4102 = _4100 * _3976;
                                  if (_4101 > 0.0f) {
                                    if (dot(float3(_3972, _4102, _3980), float3(_3972, _4102, _3980)) < (_4101 * _4101)) {
                                      _4115 = sqrt((_3980 * _3980) + (_3972 * _3972)) * 2.0f;
                                      _4119 = saturate(1.0f - (_4115 / max(_4050, 0.0001f)));  // [sem: expr_sat]
                                      _4120 = _time.x * _4062;
                                      _4121 = (_4046 == 1);
                                      _4122 = (_4046 == 2);
                                      if (_4121) {
                                        _4199 = exp2(log2(_4119) * max(_4057, 0.0001f));
                                        _4201 = max(_4056, 0.0001f);
                                        _4205 = _3976 / (((max(_4055, 0.0001f) - _4201) * _4199) + _4201);
                                        _4212 = (((_4119 * _4119) * _4049) * ((_4115 * _4051) + _3976)) - (_4119 * _4120);
                                        _4213 = sin(_4212);
                                        _4214 = cos(_4212);
                                        _4217 = (_4214 * _3972) - (_4213 * _3980);
                                        _4220 = (_4214 * _3980) + (_4213 * _3972);
                                        if (_4122) {
                                          _4222 = 0.0f;
                                          _4223 = 1.0f;
                                          _4224 = _4199;
                                          _4225 = _4119;
                                          _4226 = _4217;
                                          _4227 = _4205;
                                          _4228 = _4220;
                                          _4248 = _4223;
                                          _4249 = _4224;
                                          _4250 = _4225;
                                          _4251 = _4226;
                                          _4252 = _4227;
                                          _4253 = _4228;
                                          _4254 = max(_4222, ((_3982 * 2.0f) + -1.0f));
                                        } else {
                                          _4233 = _4199;
                                          _4234 = _4217;
                                          _4235 = _4205;
                                          _4236 = _4220;
                                          _4237 = _4234 * 2.0f;
                                          _4238 = _4235 * 2.0f;
                                          _4239 = _4236 * 2.0f;
                                          _4248 = 1.0f;
                                          _4249 = _4233;
                                          _4250 = _4119;
                                          _4251 = _4234;
                                          _4252 = _4235;
                                          _4253 = _4236;
                                          _4254 = (sqrt(((_4238 * _4238) + (_4237 * _4237)) + (_4239 * _4239)) + -1.0f);
                                        }
                                      } else {
                                        if (_4122) {
                                          _4126 = saturate(_3976 + 0.5f);  // [sem: expr_sat]
                                          _4132 = max(_4068, 0.0001f);
                                          _4135 = ((max(_4069, 0.0001f) - _4132) * exp2(log2(_4126) * max(_4070, 0.0001f))) + _4132;
                                          _4137 = atan(_3980 / _3972);
                                          _4140 = (_3972 < 0.0f);
                                          _4141 = (_3972 == 0.0f);
                                          _4142 = (_3980 >= 0.0f);
                                          _4143 = (_3980 < 0.0f);
                                          _4153 = max(((float)((uint)((uint)(_4047)))), 1.0f);
                                          _4154 = _4126 * _4051;
                                          _4165 = _4135 * _4044;
                                          _4167 = max((_4135 - _4165), 0.0f);
                                          _4168 = _4115 - _4167;
                                          _4169 = _4167 * (acos(min(max(cos(((((_4154 * -6.2831855f) - _4120) + select((_4141 && _4142), 1.5707964f, select((_4141 && _4143), -1.5707964f, select((_4140 && _4143), (_4137 + -3.1415927f), select((_4140 && _4142), (_4137 + 3.1415927f), _4137))))) * _4153) + _4054), -1.0f), 1.0f)) / _4153);
                                          _4174 = _4115 - _4135;
                                          _4183 = saturate(1.0f - (_4115 / _4135));  // [sem: expr_sat]
                                          _4186 = ((_4183 + _4154) * _4049) - _4120;
                                          _4187 = sin(_4186);
                                          _4188 = cos(_4186);
                                          _4222 = ((saturate(_4052) * (((-0.0f - _4174) - _4165) + sqrt((_4168 * _4168) + (_4169 * _4169)))) + _4174);
                                          _4223 = _4135;
                                          _4224 = 0.0f;
                                          _4225 = _4183;
                                          _4226 = ((_4188 * _3972) - (_4187 * _3980));
                                          _4227 = _3976;
                                          _4228 = ((_4188 * _3980) + (_4187 * _3972));
                                          _4248 = _4223;
                                          _4249 = _4224;
                                          _4250 = _4225;
                                          _4251 = _4226;
                                          _4252 = _4227;
                                          _4253 = _4228;
                                          _4254 = max(_4222, ((_3982 * 2.0f) + -1.0f));
                                        } else {
                                          _4233 = 0.0f;
                                          _4234 = _3972;
                                          _4235 = _3976;
                                          _4236 = _3980;
                                          _4237 = _4234 * 2.0f;
                                          _4238 = _4235 * 2.0f;
                                          _4239 = _4236 * 2.0f;
                                          _4248 = 1.0f;
                                          _4249 = _4233;
                                          _4250 = _4119;
                                          _4251 = _4234;
                                          _4252 = _4235;
                                          _4253 = _4236;
                                          _4254 = (sqrt(((_4238 * _4238) + (_4237 * _4237)) + (_4239 * _4239)) + -1.0f);
                                        }
                                      }
                                      if (_4037 > 0.0f) {
                                        _4257 = _time.x * _4060;
                                        _4261 = max(_4036, 0.0001f);
                                        _4279 = (_4254 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_4257 * _4064) + _4038) + (_4261 * _4251)), (((_4257 * _4065) + _4039) + (_4261 * _4252)), (((_4257 * _4066) + _4043) + (_4261 * _4253))), 0.0f)).x) + -0.5f) * _4037));
                                      } else {
                                        _4279 = _4254;
                                      }
                                      if (_4121 && (_4052 > 0.0f)) {
                                        _4284 = atan(_3980 / _3972);
                                        _4287 = (_3972 < 0.0f);
                                        _4288 = (_3972 == 0.0f);
                                        _4289 = (_3980 >= 0.0f);
                                        _4290 = (_3980 < 0.0f);
                                        _4312 = (_4279 - (((_4052 * 0.5f) * _4250) * cos(((((_4115 * _4051) - _4120) + select((_4288 && _4289), 1.5707964f, select((_4288 && _4290), -1.5707964f, select((_4287 && _4290), (_4284 + -3.1415927f), select((_4287 && _4289), (_4284 + 3.1415927f), _4284))))) * max(((float)((uint)((uint)(_4047)))), 1.0f)) + _4054)));
                                      } else {
                                        _4312 = _4279;
                                      }
                                      if (_4122 && (_4071 > 0.0f)) {
                                        _4320 = max(_4312, ((_4248 * _4071) - _4115));
                                      } else {
                                        _4320 = _4312;
                                      }
                                      _4322 = max(_4034, 0.0001f);
                                      _4328 = saturate((((_4033 - (_4249 * _4059)) + _4320) + _4322) / (_4322 * 2.0f));  // [sem: expr_sat]
                                      _4333 = 1.0f - ((_4328 * _4328) * (3.0f - (_4328 * 2.0f)));
                                      if (!((_4333 >= 1.0f) || (((_3786 == 1) || (_4042 <= 0.0f)) || (_4333 <= 0.0f)))) {
                                        _4342 = _time.x * _4061;
                                        _4346 = max(_4041, 0.0001f);
                                        // [sem: expr_sat]
                                        _4370 = saturate(_4333 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_4342 * _4064) + _4038) + (_4346 * _4251)), (((_4342 * _4065) + _4039) + (_4346 * _4252)), (((_4342 * _4066) + _4043) + (_4346 * _4253))), 0.0f)).x) * _4042) * saturate(1.0f - abs((_4333 * 2.0f) + -1.0f))));
                                      } else {
                                        _4370 = _4333;  // [sem: expr_sat]
                                      }
                                      _4375 = (((_4003 * _4032) * _4370) + _3945);
                                    } else {
                                      _4375 = _3945;
                                    }
                                  } else {
                                    _4375 = _3945;
                                  }
                                }
                              } else {
                                _4375 = _3945;
                              }
                            } else {
                              _4375 = _3945;
                            }
                          } else {
                            _4375 = _3945;
                          }
                        } else {
                          _4375 = _3945;
                        }
                        _4376 = (int)(_3946) + (int)(1);
                        if ((uint)_4376 < (uint)16) {
                          _3945 = _4375;
                          _3946 = _4376;
                          continue;
                        } else {
                          _4379 = _4375;
                        }
                      } else {
                        _4379 = _3945;
                      }
                      _4382 = saturate(_4379);  // [sem: _4379_sat]
                      break;
                    }
                  } else {
                    _4382 = 0.0f;  // [sem: _4379_sat]
                  }
                  _4385 = _701 + -50.0f;
                  _4386 = _699 - _viewPos.x;
                  _4387 = _4385 - _viewPos.z;
                  _4391 = sqrt((_4386 * _4386) + (_4387 * _4387));
                  _4396 = _cloudAltitude - (max(((_4391 * _4391) + -400000.0f), 0.0f) * 1e-06f);
                  _4403 = ((sqrt(((_4385 * _4385) + _1367) + _3808) - _earthRadius) - _4396) / _cloudThickness;
                  if (!((_4403 < 0.0f) || (_4403 > 1.0f))) {
                    _4427 = (((_cloudScrollMultiplier * 0.001f) * _cloudFlow) * _time.x) + _cloudSeed;
                    _4428 = _3788 - _4396;
                    _4444 = _3802 / _3805;
                    _4445 = _4444 * _3805;
                    _4447 = _4444 * _4427;
                    _4459 = saturate(max((_4391 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                    _4463 = (4.0f - (_4459 * 3.0f)) * (_cloudDetailScale * 0.001884f);
                    _4467 = _4445 * 4.355f;
                    _4484 = 1.0f - sqrt(saturate((1.0f - _4403) * 1.4285715f));
                    _4506 = ((((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_3802 * _699) - (_4445 * _cloudScroll.x)), ((_4428 * _3802) - _4447), ((_3802 * _4385) - (_4445 * _cloudScroll.y))), 0.0f)).x)) * _cloudDetailRatio) * ((_4459 * 0.4f) + 0.1f)) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_4463 * _699) - (_4467 * _cloudScroll.x)), ((_4463 * _4428) - (_4447 * 4.355f)), ((_4463 * _4385) - (_4467 * _cloudScroll.y))), 0.0f)).x)) * ((saturate(_4403 * 4.0f) * 0.8f) + 0.2f);
                    _4513 = (saturate(((saturate(saturate(((_3782.x + -1.5f) + (saturate((_cloudBaseDensity * 0.5f) + 0.175f) * 3.0f)) + ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_3805 * (_699 - _cloudScroll.x)), ((_4428 * _3805) - _4427), (_3805 * (_4385 - _cloudScroll.y))), 0.0f)).x) + -0.5f) * ((_cloudBaseContrast * 10.0f) + 1.0f))) - max((_4484 * 0.5f), ((_4484 * _4484) * _4484))) * saturate(_4403 * 10.0f)) - _4506) / (1.0f - _4506)) * _cloudAlpha);
                  } else {
                    _4513 = 0.0f;
                  }
                  if (_3926) {
                    _4523 = saturate(((_4391 * (1.0f - _cloudNear)) / max(1e-05f, _cloudFadeRange)) + _cloudNear);  // [sem: expr_sat]
                  } else {
                    _4523 = 1.0f;  // [sem: expr_sat]
                  }
                  if (!_3940) {
                    _4527 = ((_cloudDensityVolumeInfo.y & 32) != 0);
                    _4529 = 0.0f;
                    _4530 = 0;
                    while(true) {
                      if ((uint)_4530 < (uint)_cloudDensityVolumeInfo.x) {
                        if (!((uint)(_4530 & 16) > (uint)15)) {
                          _4538 = __3__37__0__0__g_cloudDensityVolumes[_4530]._relativeWorldToLocal[0].x;
                          _4539 = __3__37__0__0__g_cloudDensityVolumes[_4530]._relativeWorldToLocal[1].x;
                          _4540 = __3__37__0__0__g_cloudDensityVolumes[_4530]._relativeWorldToLocal[2].x;
                          _4542 = __3__37__0__0__g_cloudDensityVolumes[_4530]._relativeWorldToLocal[0].y;
                          _4543 = __3__37__0__0__g_cloudDensityVolumes[_4530]._relativeWorldToLocal[1].y;
                          _4544 = __3__37__0__0__g_cloudDensityVolumes[_4530]._relativeWorldToLocal[2].y;
                          _4546 = __3__37__0__0__g_cloudDensityVolumes[_4530]._relativeWorldToLocal[0].z;
                          _4547 = __3__37__0__0__g_cloudDensityVolumes[_4530]._relativeWorldToLocal[1].z;
                          _4548 = __3__37__0__0__g_cloudDensityVolumes[_4530]._relativeWorldToLocal[2].z;
                          _4550 = __3__37__0__0__g_cloudDensityVolumes[_4530]._relativeWorldToLocal[0].w;
                          _4551 = __3__37__0__0__g_cloudDensityVolumes[_4530]._relativeWorldToLocal[1].w;
                          _4552 = __3__37__0__0__g_cloudDensityVolumes[_4530]._relativeWorldToLocal[2].w;
                          _4556 = mad(_4546, _4385, mad(_4542, _3788, (_4538 * _699))) + _4550;
                          _4560 = mad(_4547, _4385, mad(_4543, _3788, (_4539 * _699))) + _4551;
                          _4564 = mad(_4548, _4385, mad(_4544, _3788, (_4540 * _699))) + _4552;
                          _4566 = abs(_4560);
                          _4572 = max((abs(_4556) + -0.5f), max((_4566 + -0.5f), (abs(_4564) + -0.5f)));
                          if (!(_4572 >= 0.0f)) {
                            _4576 = __3__37__0__0__g_cloudDensityVolumes[_4530]._shapeParameter.y;
                            _4579 = max((saturate(_4576) * 0.5f), 0.0001f);
                            _4582 = saturate((_4579 + _4572) / _4579);  // [sem: expr_sat]
                            _4587 = 1.0f - ((_4582 * _4582) * (3.0f - (_4582 * 2.0f)));
                            if (!(_4587 <= 0.0f)) {
                              if (!(_4527) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_4556 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_4560 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_4564 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_4530)) << 3))), 0))).x) > 0.5f)) {
                                _4616 = __3__37__0__0__g_cloudDensityVolumes[_4530]._shapeParameter.x;
                                _4617 = __3__37__0__0__g_cloudDensityVolumes[_4530]._shapeParameter.z;
                                _4618 = __3__37__0__0__g_cloudDensityVolumes[_4530]._shapeParameter.w;
                                _4620 = __3__37__0__0__g_cloudDensityVolumes[_4530]._macroNoiseParameter.x;
                                _4621 = __3__37__0__0__g_cloudDensityVolumes[_4530]._macroNoiseParameter.y;
                                _4622 = __3__37__0__0__g_cloudDensityVolumes[_4530]._macroNoiseParameter.z;
                                _4623 = __3__37__0__0__g_cloudDensityVolumes[_4530]._macroNoiseParameter.w;
                                _4625 = __3__37__0__0__g_cloudDensityVolumes[_4530]._detailNoiseParameter.x;
                                _4626 = __3__37__0__0__g_cloudDensityVolumes[_4530]._detailNoiseParameter.y;
                                _4627 = __3__37__0__0__g_cloudDensityVolumes[_4530]._detailNoiseParameter.z;
                                _4628 = __3__37__0__0__g_cloudDensityVolumes[_4530]._detailNoiseParameter.w;
                                _4630 = __3__37__0__0__g_cloudDensityVolumes[_4530]._modeParameter.x;
                                _4631 = __3__37__0__0__g_cloudDensityVolumes[_4530]._modeParameter.y;
                                _4633 = __3__37__0__0__g_cloudDensityVolumes[_4530]._vortexParameter.x;
                                _4634 = __3__37__0__0__g_cloudDensityVolumes[_4530]._vortexParameter.y;
                                _4635 = __3__37__0__0__g_cloudDensityVolumes[_4530]._vortexParameter.z;
                                _4636 = __3__37__0__0__g_cloudDensityVolumes[_4530]._vortexParameter.w;
                                _4638 = __3__37__0__0__g_cloudDensityVolumes[_4530]._spiralParameter.x;
                                _4639 = __3__37__0__0__g_cloudDensityVolumes[_4530]._spiralParameter.y;
                                _4640 = __3__37__0__0__g_cloudDensityVolumes[_4530]._spiralParameter.z;
                                _4641 = __3__37__0__0__g_cloudDensityVolumes[_4530]._spiralParameter.w;
                                _4643 = __3__37__0__0__g_cloudDensityVolumes[_4530]._animationParameter.x;
                                _4644 = __3__37__0__0__g_cloudDensityVolumes[_4530]._animationParameter.y;
                                _4645 = __3__37__0__0__g_cloudDensityVolumes[_4530]._animationParameter.z;
                                _4646 = __3__37__0__0__g_cloudDensityVolumes[_4530]._animationParameter.w;
                                _4648 = __3__37__0__0__g_cloudDensityVolumes[_4530]._flowParameter.x;
                                _4649 = __3__37__0__0__g_cloudDensityVolumes[_4530]._flowParameter.y;
                                _4650 = __3__37__0__0__g_cloudDensityVolumes[_4530]._flowParameter.z;
                                _4652 = __3__37__0__0__g_cloudDensityVolumes[_4530]._tornadoParameter.x;
                                _4653 = __3__37__0__0__g_cloudDensityVolumes[_4530]._tornadoParameter.y;
                                _4654 = __3__37__0__0__g_cloudDensityVolumes[_4530]._tornadoParameter.z;
                                _4655 = __3__37__0__0__g_cloudDensityVolumes[_4530]._tornadoParameter.w;
                                if (_4527) {
                                  _4699 = sqrt((_4564 * _4564) + (_4556 * _4556)) * 2.0f;
                                  _4703 = saturate(1.0f - (_4699 / max(_4634, 0.0001f)));  // [sem: expr_sat]
                                  _4704 = _time.x * _4646;
                                  _4705 = (_4630 == 1);
                                  _4706 = (_4630 == 2);
                                  if (_4705) {
                                    _4783 = exp2(log2(_4703) * max(_4641, 0.0001f));
                                    _4785 = max(_4640, 0.0001f);
                                    _4789 = _4560 / (((max(_4639, 0.0001f) - _4785) * _4783) + _4785);
                                    _4796 = (((_4703 * _4703) * _4633) * ((_4699 * _4635) + _4560)) - (_4703 * _4704);
                                    _4797 = sin(_4796);
                                    _4798 = cos(_4796);
                                    _4801 = (_4798 * _4556) - (_4797 * _4564);
                                    _4804 = (_4798 * _4564) + (_4797 * _4556);
                                    if (_4706) {
                                      _4806 = 0.0f;
                                      _4807 = 1.0f;
                                      _4808 = _4783;
                                      _4809 = _4703;
                                      _4810 = _4801;
                                      _4811 = _4789;
                                      _4812 = _4804;
                                      _4832 = _4807;
                                      _4833 = _4808;
                                      _4834 = _4809;
                                      _4835 = _4810;
                                      _4836 = _4811;
                                      _4837 = _4812;
                                      _4838 = max(_4806, ((_4566 * 2.0f) + -1.0f));
                                    } else {
                                      _4817 = _4783;
                                      _4818 = _4801;
                                      _4819 = _4789;
                                      _4820 = _4804;
                                      _4821 = _4818 * 2.0f;
                                      _4822 = _4819 * 2.0f;
                                      _4823 = _4820 * 2.0f;
                                      _4832 = 1.0f;
                                      _4833 = _4817;
                                      _4834 = _4703;
                                      _4835 = _4818;
                                      _4836 = _4819;
                                      _4837 = _4820;
                                      _4838 = (sqrt(((_4822 * _4822) + (_4821 * _4821)) + (_4823 * _4823)) + -1.0f);
                                    }
                                  } else {
                                    if (_4706) {
                                      _4710 = saturate(_4560 + 0.5f);  // [sem: expr_sat]
                                      _4716 = max(_4652, 0.0001f);
                                      _4719 = ((max(_4653, 0.0001f) - _4716) * exp2(log2(_4710) * max(_4654, 0.0001f))) + _4716;
                                      _4721 = atan(_4564 / _4556);
                                      _4724 = (_4556 < 0.0f);
                                      _4725 = (_4556 == 0.0f);
                                      _4726 = (_4564 >= 0.0f);
                                      _4727 = (_4564 < 0.0f);
                                      _4737 = max(((float)((uint)((uint)(_4631)))), 1.0f);
                                      _4738 = _4710 * _4635;
                                      _4749 = _4719 * _4628;
                                      _4751 = max((_4719 - _4749), 0.0f);
                                      _4752 = _4699 - _4751;
                                      _4753 = _4751 * (acos(min(max(cos(((((_4738 * -6.2831855f) - _4704) + select((_4725 && _4726), 1.5707964f, select((_4725 && _4727), -1.5707964f, select((_4724 && _4727), (_4721 + -3.1415927f), select((_4724 && _4726), (_4721 + 3.1415927f), _4721))))) * _4737) + _4638), -1.0f), 1.0f)) / _4737);
                                      _4758 = _4699 - _4719;
                                      _4767 = saturate(1.0f - (_4699 / _4719));  // [sem: expr_sat]
                                      _4770 = ((_4767 + _4738) * _4633) - _4704;
                                      _4771 = sin(_4770);
                                      _4772 = cos(_4770);
                                      _4806 = ((saturate(_4636) * (((-0.0f - _4758) - _4749) + sqrt((_4752 * _4752) + (_4753 * _4753)))) + _4758);
                                      _4807 = _4719;
                                      _4808 = 0.0f;
                                      _4809 = _4767;
                                      _4810 = ((_4772 * _4556) - (_4771 * _4564));
                                      _4811 = _4560;
                                      _4812 = ((_4772 * _4564) + (_4771 * _4556));
                                      _4832 = _4807;
                                      _4833 = _4808;
                                      _4834 = _4809;
                                      _4835 = _4810;
                                      _4836 = _4811;
                                      _4837 = _4812;
                                      _4838 = max(_4806, ((_4566 * 2.0f) + -1.0f));
                                    } else {
                                      _4817 = 0.0f;
                                      _4818 = _4556;
                                      _4819 = _4560;
                                      _4820 = _4564;
                                      _4821 = _4818 * 2.0f;
                                      _4822 = _4819 * 2.0f;
                                      _4823 = _4820 * 2.0f;
                                      _4832 = 1.0f;
                                      _4833 = _4817;
                                      _4834 = _4703;
                                      _4835 = _4818;
                                      _4836 = _4819;
                                      _4837 = _4820;
                                      _4838 = (sqrt(((_4822 * _4822) + (_4821 * _4821)) + (_4823 * _4823)) + -1.0f);
                                    }
                                  }
                                  if (_4621 > 0.0f) {
                                    _4841 = _time.x * _4644;
                                    _4845 = max(_4620, 0.0001f);
                                    _4863 = (_4838 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_4841 * _4648) + _4622) + (_4845 * _4835)), (((_4841 * _4649) + _4623) + (_4845 * _4836)), (((_4841 * _4650) + _4627) + (_4845 * _4837))), 0.0f)).x) + -0.5f) * _4621));
                                  } else {
                                    _4863 = _4838;
                                  }
                                  if (_4705 && (_4636 > 0.0f)) {
                                    _4868 = atan(_4564 / _4556);
                                    _4871 = (_4556 < 0.0f);
                                    _4872 = (_4556 == 0.0f);
                                    _4873 = (_4564 >= 0.0f);
                                    _4874 = (_4564 < 0.0f);
                                    _4896 = (_4863 - (((_4636 * 0.5f) * _4834) * cos(((((_4699 * _4635) - _4704) + select((_4872 && _4873), 1.5707964f, select((_4872 && _4874), -1.5707964f, select((_4871 && _4874), (_4868 + -3.1415927f), select((_4871 && _4873), (_4868 + 3.1415927f), _4868))))) * max(((float)((uint)((uint)(_4631)))), 1.0f)) + _4638)));
                                  } else {
                                    _4896 = _4863;
                                  }
                                  if (_4706 && (_4655 > 0.0f)) {
                                    _4904 = max(_4896, ((_4832 * _4655) - _4699));
                                  } else {
                                    _4904 = _4896;
                                  }
                                  _4906 = max(_4618, 0.0001f);
                                  _4912 = saturate((((_4617 - (_4833 * _4643)) + _4904) + _4906) / (_4906 * 2.0f));  // [sem: expr_sat]
                                  _4917 = 1.0f - ((_4912 * _4912) * (3.0f - (_4912 * 2.0f)));
                                  if (!((_4917 >= 1.0f) || (((_3786 == 1) || (_4626 <= 0.0f)) || (_4917 <= 0.0f)))) {
                                    _4926 = _time.x * _4645;
                                    _4930 = max(_4625, 0.0001f);
                                    // [sem: expr_sat]
                                    _4954 = saturate(_4917 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_4926 * _4648) + _4622) + (_4930 * _4835)), (((_4926 * _4649) + _4623) + (_4930 * _4836)), (((_4926 * _4650) + _4627) + (_4930 * _4837))), 0.0f)).x) * _4626) * saturate(1.0f - abs((_4917 * 2.0f) + -1.0f))));
                                  } else {
                                    _4954 = _4917;  // [sem: expr_sat]
                                  }
                                  _4959 = (((_4587 * _4616) * _4954) + _4529);
                                } else {
                                  _4661 = (max(_4621, 0.0f) * 0.5f) + (max(_4618, 0.0001f) - _4617);
                                  if (_4630 == 1) {
                                    _4683 = (((_4661 + 1.001f) + max(_4643, 0.0f)) + (max(_4636, 0.0f) * 0.5f));
                                    _4684 = (1.0f / max(max(_4639, _4640), 0.0001f));
                                  } else {
                                    if (_4630 == 2) {
                                      _4683 = ((_4661 + 0.001f) + max(max(_4652, _4653), 0.0001f));
                                      _4684 = 0.0f;
                                    } else {
                                      _4683 = (_4661 + 1.001f);
                                      _4684 = 1.0f;
                                    }
                                  }
                                  _4685 = _4683 * 0.5f;
                                  _4686 = _4684 * _4560;
                                  if (_4685 > 0.0f) {
                                    if (dot(float3(_4556, _4686, _4564), float3(_4556, _4686, _4564)) < (_4685 * _4685)) {
                                      _4699 = sqrt((_4564 * _4564) + (_4556 * _4556)) * 2.0f;
                                      _4703 = saturate(1.0f - (_4699 / max(_4634, 0.0001f)));  // [sem: expr_sat]
                                      _4704 = _time.x * _4646;
                                      _4705 = (_4630 == 1);
                                      _4706 = (_4630 == 2);
                                      if (_4705) {
                                        _4783 = exp2(log2(_4703) * max(_4641, 0.0001f));
                                        _4785 = max(_4640, 0.0001f);
                                        _4789 = _4560 / (((max(_4639, 0.0001f) - _4785) * _4783) + _4785);
                                        _4796 = (((_4703 * _4703) * _4633) * ((_4699 * _4635) + _4560)) - (_4703 * _4704);
                                        _4797 = sin(_4796);
                                        _4798 = cos(_4796);
                                        _4801 = (_4798 * _4556) - (_4797 * _4564);
                                        _4804 = (_4798 * _4564) + (_4797 * _4556);
                                        if (_4706) {
                                          _4806 = 0.0f;
                                          _4807 = 1.0f;
                                          _4808 = _4783;
                                          _4809 = _4703;
                                          _4810 = _4801;
                                          _4811 = _4789;
                                          _4812 = _4804;
                                          _4832 = _4807;
                                          _4833 = _4808;
                                          _4834 = _4809;
                                          _4835 = _4810;
                                          _4836 = _4811;
                                          _4837 = _4812;
                                          _4838 = max(_4806, ((_4566 * 2.0f) + -1.0f));
                                        } else {
                                          _4817 = _4783;
                                          _4818 = _4801;
                                          _4819 = _4789;
                                          _4820 = _4804;
                                          _4821 = _4818 * 2.0f;
                                          _4822 = _4819 * 2.0f;
                                          _4823 = _4820 * 2.0f;
                                          _4832 = 1.0f;
                                          _4833 = _4817;
                                          _4834 = _4703;
                                          _4835 = _4818;
                                          _4836 = _4819;
                                          _4837 = _4820;
                                          _4838 = (sqrt(((_4822 * _4822) + (_4821 * _4821)) + (_4823 * _4823)) + -1.0f);
                                        }
                                      } else {
                                        if (_4706) {
                                          _4710 = saturate(_4560 + 0.5f);  // [sem: expr_sat]
                                          _4716 = max(_4652, 0.0001f);
                                          _4719 = ((max(_4653, 0.0001f) - _4716) * exp2(log2(_4710) * max(_4654, 0.0001f))) + _4716;
                                          _4721 = atan(_4564 / _4556);
                                          _4724 = (_4556 < 0.0f);
                                          _4725 = (_4556 == 0.0f);
                                          _4726 = (_4564 >= 0.0f);
                                          _4727 = (_4564 < 0.0f);
                                          _4737 = max(((float)((uint)((uint)(_4631)))), 1.0f);
                                          _4738 = _4710 * _4635;
                                          _4749 = _4719 * _4628;
                                          _4751 = max((_4719 - _4749), 0.0f);
                                          _4752 = _4699 - _4751;
                                          _4753 = _4751 * (acos(min(max(cos(((((_4738 * -6.2831855f) - _4704) + select((_4725 && _4726), 1.5707964f, select((_4725 && _4727), -1.5707964f, select((_4724 && _4727), (_4721 + -3.1415927f), select((_4724 && _4726), (_4721 + 3.1415927f), _4721))))) * _4737) + _4638), -1.0f), 1.0f)) / _4737);
                                          _4758 = _4699 - _4719;
                                          _4767 = saturate(1.0f - (_4699 / _4719));  // [sem: expr_sat]
                                          _4770 = ((_4767 + _4738) * _4633) - _4704;
                                          _4771 = sin(_4770);
                                          _4772 = cos(_4770);
                                          _4806 = ((saturate(_4636) * (((-0.0f - _4758) - _4749) + sqrt((_4752 * _4752) + (_4753 * _4753)))) + _4758);
                                          _4807 = _4719;
                                          _4808 = 0.0f;
                                          _4809 = _4767;
                                          _4810 = ((_4772 * _4556) - (_4771 * _4564));
                                          _4811 = _4560;
                                          _4812 = ((_4772 * _4564) + (_4771 * _4556));
                                          _4832 = _4807;
                                          _4833 = _4808;
                                          _4834 = _4809;
                                          _4835 = _4810;
                                          _4836 = _4811;
                                          _4837 = _4812;
                                          _4838 = max(_4806, ((_4566 * 2.0f) + -1.0f));
                                        } else {
                                          _4817 = 0.0f;
                                          _4818 = _4556;
                                          _4819 = _4560;
                                          _4820 = _4564;
                                          _4821 = _4818 * 2.0f;
                                          _4822 = _4819 * 2.0f;
                                          _4823 = _4820 * 2.0f;
                                          _4832 = 1.0f;
                                          _4833 = _4817;
                                          _4834 = _4703;
                                          _4835 = _4818;
                                          _4836 = _4819;
                                          _4837 = _4820;
                                          _4838 = (sqrt(((_4822 * _4822) + (_4821 * _4821)) + (_4823 * _4823)) + -1.0f);
                                        }
                                      }
                                      if (_4621 > 0.0f) {
                                        _4841 = _time.x * _4644;
                                        _4845 = max(_4620, 0.0001f);
                                        _4863 = (_4838 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_4841 * _4648) + _4622) + (_4845 * _4835)), (((_4841 * _4649) + _4623) + (_4845 * _4836)), (((_4841 * _4650) + _4627) + (_4845 * _4837))), 0.0f)).x) + -0.5f) * _4621));
                                      } else {
                                        _4863 = _4838;
                                      }
                                      if (_4705 && (_4636 > 0.0f)) {
                                        _4868 = atan(_4564 / _4556);
                                        _4871 = (_4556 < 0.0f);
                                        _4872 = (_4556 == 0.0f);
                                        _4873 = (_4564 >= 0.0f);
                                        _4874 = (_4564 < 0.0f);
                                        _4896 = (_4863 - (((_4636 * 0.5f) * _4834) * cos(((((_4699 * _4635) - _4704) + select((_4872 && _4873), 1.5707964f, select((_4872 && _4874), -1.5707964f, select((_4871 && _4874), (_4868 + -3.1415927f), select((_4871 && _4873), (_4868 + 3.1415927f), _4868))))) * max(((float)((uint)((uint)(_4631)))), 1.0f)) + _4638)));
                                      } else {
                                        _4896 = _4863;
                                      }
                                      if (_4706 && (_4655 > 0.0f)) {
                                        _4904 = max(_4896, ((_4832 * _4655) - _4699));
                                      } else {
                                        _4904 = _4896;
                                      }
                                      _4906 = max(_4618, 0.0001f);
                                      _4912 = saturate((((_4617 - (_4833 * _4643)) + _4904) + _4906) / (_4906 * 2.0f));  // [sem: expr_sat]
                                      _4917 = 1.0f - ((_4912 * _4912) * (3.0f - (_4912 * 2.0f)));
                                      if (!((_4917 >= 1.0f) || (((_3786 == 1) || (_4626 <= 0.0f)) || (_4917 <= 0.0f)))) {
                                        _4926 = _time.x * _4645;
                                        _4930 = max(_4625, 0.0001f);
                                        // [sem: expr_sat]
                                        _4954 = saturate(_4917 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_4926 * _4648) + _4622) + (_4930 * _4835)), (((_4926 * _4649) + _4623) + (_4930 * _4836)), (((_4926 * _4650) + _4627) + (_4930 * _4837))), 0.0f)).x) * _4626) * saturate(1.0f - abs((_4917 * 2.0f) + -1.0f))));
                                      } else {
                                        _4954 = _4917;  // [sem: expr_sat]
                                      }
                                      _4959 = (((_4587 * _4616) * _4954) + _4529);
                                    } else {
                                      _4959 = _4529;
                                    }
                                  } else {
                                    _4959 = _4529;
                                  }
                                }
                              } else {
                                _4959 = _4529;
                              }
                            } else {
                              _4959 = _4529;
                            }
                          } else {
                            _4959 = _4529;
                          }
                        } else {
                          _4959 = _4529;
                        }
                        _4960 = (int)(_4530) + (int)(1);
                        if ((uint)_4960 < (uint)16) {
                          _4529 = _4959;
                          _4530 = _4960;
                          continue;
                        } else {
                          _4963 = _4959;
                        }
                      } else {
                        _4963 = _4529;
                      }
                      _4966 = saturate(_4963);  // [sem: _4963_sat]
                      break;
                    }
                  } else {
                    _4966 = 0.0f;  // [sem: _4963_sat]
                  }
                  _4973 = max(_2716, (_distanceScale * _3752));
                  _4974 = ((_distanceScale * 20.0f) * (saturate(_4966 + (_4523 * _4513)) + saturate(_4382 + (_3936 * _3924))));
                  break;
                }
              } else {
                _2737 = 0.0f;
                _2738 = 0.0f;
                _2739 = 0;
                while(true) {
                  if ((uint)_2739 < (uint)_907) {
                    if (!((((int)((uint)(1) << _2739)) & _730) == 0)) {
                      _2748 = __3__37__0__0__g_cloudDensityVolumes[_2739]._relativeWorldToLocal[0].x;
                      _2749 = __3__37__0__0__g_cloudDensityVolumes[_2739]._relativeWorldToLocal[1].x;
                      _2750 = __3__37__0__0__g_cloudDensityVolumes[_2739]._relativeWorldToLocal[2].x;
                      _2752 = __3__37__0__0__g_cloudDensityVolumes[_2739]._relativeWorldToLocal[0].y;
                      _2753 = __3__37__0__0__g_cloudDensityVolumes[_2739]._relativeWorldToLocal[1].y;
                      _2754 = __3__37__0__0__g_cloudDensityVolumes[_2739]._relativeWorldToLocal[2].y;
                      _2756 = __3__37__0__0__g_cloudDensityVolumes[_2739]._relativeWorldToLocal[0].z;
                      _2757 = __3__37__0__0__g_cloudDensityVolumes[_2739]._relativeWorldToLocal[1].z;
                      _2758 = __3__37__0__0__g_cloudDensityVolumes[_2739]._relativeWorldToLocal[2].z;
                      _2760 = __3__37__0__0__g_cloudDensityVolumes[_2739]._relativeWorldToLocal[0].w;
                      _2761 = __3__37__0__0__g_cloudDensityVolumes[_2739]._relativeWorldToLocal[1].w;
                      _2762 = __3__37__0__0__g_cloudDensityVolumes[_2739]._relativeWorldToLocal[2].w;
                      _2766 = mad(_2756, _701, mad(_2752, _700, (_2748 * _699))) + _2760;
                      _2770 = mad(_2757, _701, mad(_2753, _700, (_2749 * _699))) + _2761;
                      _2774 = mad(_2758, _701, mad(_2754, _700, (_2750 * _699))) + _2762;
                      if (!(((abs(_2766) >= 0.5f) || (abs(_2770) >= 0.5f)) || (abs(_2774) >= 0.5f))) {
                        // [sem: _3__36__0__0__g_texCloudDensityVolumeShadow_sampleLod]
                        _2798 = __3__36__0__0__g_texCloudDensityVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(min(max((_2766 + 0.5f), 0.03125f), 0.96875f), min(max((_2770 + 0.5f), 0.03125f), 0.96875f), ((min(max((_2774 + 0.5f), 0.03125f), 0.96875f) + ((float)((uint)((uint)(_2739))))) * 0.0625f)), 0.0f);
                        _2804 = max(_2737, _2798.x);
                        _2805 = max(_2738, _2798.y);
                      } else {
                        _2804 = _2737;
                        _2805 = _2738;
                      }
                    } else {
                      _2804 = _2737;
                      _2805 = _2738;
                    }
                    _2806 = (int)(_2739) + (int)(1);
                    if ((uint)_2806 < (uint)16) {
                      _2737 = _2804;
                      _2738 = _2805;
                      _2739 = _2806;
                      continue;
                    } else {
                      _2809 = _2804;
                      _2810 = _2805;
                    }
                  } else {
                    _2809 = _2737;
                    _2810 = _2738;
                  }
                  _2819 = max(_2697, 1e-20f);
                  _4973 = max(_2716, ((log2(max((1.0f - _2809), 0.0019607844f)) * -1.3862944f) / _2819));
                  _4974 = ((log2(max((1.0f - _2810), 0.0019607844f)) * -1.3862944f) / _2819);
                  break;
                }
              }
            } else {
              _4973 = _2716;
              _4974 = _2720;
            }
          }
          _4975 = dot(float3(_1373, _1374, _1375), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z));
          _4979 = min(max(_1685, 16.0f), (_atmosphereThickness + -16.0f));
          _4987 = max(_4979, 0.0f);
          _4996 = (-0.0f - sqrt(((_earthRadius * 2.0f) + _4987) * _4987)) / (_earthRadius + _4987);
          if (_4975 > _4996) {
            _5019 = ((exp2(log2(saturate((_4975 - _4996) / (1.0f - _4996))) * 0.2f) * 0.4921875f) + 0.50390625f);
          } else {
            _5019 = ((exp2(log2(saturate((_4996 - _4975) / (_4996 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          }
          _5021 = (exp2(log2(saturate((_4979 + -16.0f) / (_atmosphereThickness + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f;
          // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
          _5024 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_5021, _5019), 0.0f);
          _5027 = dot(float3(_1373, _1374, _1375), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z));
          if (_5027 > _4996) {
            _5050 = ((exp2(log2(saturate((_5027 - _4996) / (1.0f - _4996))) * 0.2f) * 0.4921875f) + 0.50390625f);
          } else {
            _5050 = ((exp2(log2(saturate((_4996 - _5027) / (_4996 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          }
          // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
          _5051 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_5021, _5050), 0.0f);
          _5061 = (_2640 > 0.0f);
          if (_5061) {
            _5063 = 1.0f - _2640;
            _5074 = (((_volumeFogScatterColor.x + -1.0f) * _5063) + _2636);
            _5075 = (((_volumeFogScatterColor.y + -1.0f) * _5063) + _2637);
            _5076 = (((_volumeFogScatterColor.z + -1.0f) * _5063) + _2638);
          } else {
            _5074 = (_volumeFogScatterColor.x * _2636);
            _5075 = (_volumeFogScatterColor.y * _2637);
            _5076 = (_volumeFogScatterColor.z * _2638);
          }
          _5077 = _2324 * saturate((1.0f - saturate(_692 / _303)) * 10.0f);
          if (_5077 > 1e-06f) {
            _5083 = max(_5077, 1e-06f);
            _5088 = ((_5077 * _2321) / _5083);
            _5089 = ((_5077 * _2322) / _5083);
            _5090 = ((_5077 * _2323) / _5083);
          } else {
            _5088 = 1.0f;
            _5089 = 1.0f;
            _5090 = 1.0f;
          }
          if (_5061) {
            _5092 = 1.0f - _2640;
            _5103 = (((_5088 + -1.0f) * _5092) + _2636);
            _5104 = (((_5089 + -1.0f) * _5092) + _2637);
            _5105 = (((_5090 + -1.0f) * _5092) + _2638);
          } else {
            _5103 = _5088;
            _5104 = _5089;
            _5105 = _5090;
          }
          _5110 = _695 * 0.5f;
          _5115 = ((_1695 + _662) * _5110) + _666;
          _5116 = ((_1696 + _661) * _5110) + _665;
          _5117 = ((_5077 + _660) * _5110) + _664;
          _5118 = ((_2647 + _659) * _5110) + _663;
          _5119 = _5118 + _5117;
          _5120 = _5024.x + _5115;
          _5127 = (float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 16) & 255)));
          _5130 = (float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 8) & 255)));
          _5132 = (float)((uint)((uint)(_rayleighScatteringColor & 255)));
          _5139 = _mieAerosolDensity * 2e-05f;
          _5140 = _5139 * (_mieAerosolAbsorption + 1.0f);
          _5141 = _5140 * (_5024.y + _5116);
          _5150 = _cloudScatteringCoefficient / _distanceScale;
          _5151 = _5150 * (_4973 + _5119);
          // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
          // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
          _5152 = (_5127 * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_1);
          _5153 = _5152 * _5120;
          _5154 = _5151 + _5141;
          _5156 = (_5130 * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_2);
          _5157 = _5156 * _5120;
          _5159 = (_5132 * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_3);
          // RenoDX: <<< [Patch: SkySpectralOzone]
          _5160 = _5159 * _5120;
          _5165 = exp2((_5153 + _5154) * -1.442695f);
          _5166 = exp2((_5157 + _5154) * -1.442695f);
          _5167 = exp2((_5160 + _5154) * -1.442695f);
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
          float _cloudRedFactor = CloudReddeningFactor((_4973 + _5150), _dawnDuskFactor, false);
          _5165 *= 1.f;               // R unchanged
          _5166 *= _cloudRedFactor;   // G attenuated
          _5167 *= _cloudRedFactor;   // B attenuated
          // RenoDX: <<< [Patch: DawnDuskCloudReddening]
          _5180 = ((_5166 * 0.33951f) + (_5165 * 0.61312f)) + (_5167 * 0.04737f);
          _5181 = ((_5166 * 0.91636f) + (_5165 * 0.0702f)) + (_5167 * 0.01345f);
          _5182 = ((_5166 * 0.10958f) + (_5165 * 0.02062f)) + (_5167 * 0.8698f);
          _5183 = _1696 * _1676;
          _5184 = _5180 * _5183;
          _5185 = _5181 * _5183;
          _5186 = _5182 * _5183;
          _5187 = _5150 * _distanceScale;
          _5194 = exp2(log2(1.0f - exp2((_5187 * -14.42695f) * _5077)) * 1.25f);
          _5198 = 1.0f - exp2((_5187 * -288.539f) * _2647);
          _5202 = _1695 * 1.9607843e-07f;
          _5204 = ((_230 * 0.059683103f) * _1676) * _5202;
          _5212 = _miePhaseConst * _miePhaseConst;
          _5218 = _5212 + 1.0f;
          _5225 = (((1.0f - _5212) * 3.0f) / ((_5212 + 2.0f) * 2.0f)) * 0.07957747f;
          // RenoDX: >>> [Patch: DawnDuskImprovements] [Version: 1.13.00]
          // Description: Uses the boosted Mie-g formula only inside the explicit Dawn/Dusk gate and executes the exact clean native assignment in the Off branch.
          [branch]
          if (DAWN_DUSK_IMPROVEMENTS == 1.f) {
            float _rndx_mie_g2_5231 = _boostedMieG * _boostedMieG;
            float _rndx_mie_g2p1_5231 = _rndx_mie_g2_5231 + 1.0f;
            float _rndx_mie_norm_5231 = (((1.0f - _rndx_mie_g2_5231) * 3.0f) / ((_rndx_mie_g2_5231 + 2.0f) * 2.0f)) * 0.07957747f;
            _5231 = (_rndx_mie_norm_5231 * _5139) * (_230 / exp2(log2(_rndx_mie_g2p1_5231 - (_boostedMieG * _232)) * 1.5f));
          } else {
            _5231 = (_5225 * _5139) * (_230 / exp2(log2(_5218 - (_miePhaseConst * _232)) * 1.5f));
          }
          // RenoDX: <<< [Patch: DawnDuskImprovements]
          _5241 = _5194 * (((_240 * 64.0f) * _1676) * _5077);
          _5248 = ((_2647 * 2.0f) * _1676) * _258;
          _5251 = ((_5248 * _5074) * _5180) * _5198;
          _5254 = ((_5248 * _5075) * _5181) * _5198;
          _5257 = ((_5248 * _5076) * _5182) * _5198;
          _5287 = (_5150 * (_4974 + _5119)) + (_5140 * _5116);
          _5296 = exp2(((_5152 * _5115) + _5287) * -1.442695f);
          _5297 = exp2(((_5156 * _5115) + _5287) * -1.442695f);
          _5298 = exp2(((_5159 * _5115) + _5287) * -1.442695f);
          // RenoDX: >>> [Patch: DawnDuskCloudReddening] [Version: 1.13.00]
          // Description: Attenuates only the exact green and blue members of this native RGB transmittance triplet using the path-specific cloud optical depth; red is unchanged and the helper returns identity unless all feature gates are active.
          float _rndx_cloud_red_2_5298 = CloudReddeningFactor((_4974 + _5150), _dawnDuskFactor, false);
          _5297 *= _rndx_cloud_red_2_5298;
          _5298 *= _rndx_cloud_red_2_5298;
          // RenoDX: <<< [Patch: DawnDuskCloudReddening]
          _5317 = _1696 * _5139;
          // RenoDX: >>> [Patch: SkySpectralRayleigh] [Version: 1.16.00]
          // Description: Converts this ray-march step's Rayleigh in-scatter radiance with the
          //              spectral matrix instead of the vanilla RGB matrix. The Rayleigh term
          //              (transmittance x beta x phase) is per-wavelength radiance and needs the
          //              spectral-to-working conversion; the Mie term is artist colour already in
          //              display space, so SKY_VAN_DOT keeps it on the vanilla matrix. Beta stays
          //              the native packed value in both branches (only the matrix differs) and each
          //              Off arm is the complete native RGB expression. The same conversion applies
          //              to the sun's direct single-scatter sub-term inside _5340/_5348/_5356, so it
          //              matches the moon counterpart in _5429/_5437/_5445 and both bodies use one
          //              matrix within a pixel; the volume-fog, cloud and Mie sub-terms sharing those
          //              statements carry no Rayleigh beta and keep the vanilla matrix. 2.04.00 gives
          //              the cloud and fog in-scatter per-channel weights (_5088.._5090, _5103.._5105);
          //              they ride inside the SKY_VAN_DOT factor exactly as the native expression has them.
          _5335 = SKY_SCATTERING
            ? (SKY_RAY_INSCATTER(0, _5296, _5297, _5298, _5127, _5130, _5132, _5202) + SKY_VAN_DOT(0, _5296, _5297, _5298) * ((_mieScatterColor.x * _5317) + (_5150 * ((_5103 * _2647) + (_5088 * _5077)))))
            : (((_mieScatterColor.x * _5317) + (_5127 * _5202)) + (_5150 * ((_5103 * _2647) + (_5088 * _5077)))) * (((_5297 * 0.33951f) + (_5296 * 0.61312f)) + (_5298 * 0.04737f));
          _5340 = (((((_5251 + ((_5241 * _5088) * _5180)) * _5150) + (SKY_SCATTERING ? SKY_RAY_INSCATTER(0, _5165, _5166, _5167, _5127, _5130, _5132, _5204) : ((_5127 * _5204) * _5180))) + ((_5231 * _5184) * _mieScatterColor.x)) + (_5335 * _1480)) * _695;
          _5343 = SKY_SCATTERING
            ? (SKY_RAY_INSCATTER(1, _5296, _5297, _5298, _5127, _5130, _5132, _5202) + SKY_VAN_DOT(1, _5296, _5297, _5298) * ((_mieScatterColor.y * _5317) + (_5150 * ((_5104 * _2647) + (_5089 * _5077)))))
            : (((_mieScatterColor.y * _5317) + (_5130 * _5202)) + (_5150 * ((_5104 * _2647) + (_5089 * _5077)))) * (((_5297 * 0.91636f) + (_5296 * 0.0702f)) + (_5298 * 0.01345f));
          _5348 = (((((_5254 + ((_5241 * _5089) * _5181)) * _5150) + (SKY_SCATTERING ? SKY_RAY_INSCATTER(1, _5165, _5166, _5167, _5127, _5130, _5132, _5204) : ((_5130 * _5204) * _5181))) + ((_5231 * _5185) * _mieScatterColor.y)) + (_5343 * _1481)) * _695;
          _5351 = SKY_SCATTERING
            ? (SKY_RAY_INSCATTER(2, _5296, _5297, _5298, _5127, _5130, _5132, _5202) + SKY_VAN_DOT(2, _5296, _5297, _5298) * ((_mieScatterColor.z * _5317) + (_5150 * ((_5105 * _2647) + (_5090 * _5077)))))
            : (((_mieScatterColor.z * _5317) + (_5132 * _5202)) + (_5150 * ((_5105 * _2647) + (_5090 * _5077)))) * (((_5297 * 0.10958f) + (_5296 * 0.02062f)) + (_5298 * 0.8698f));
          _5356 = (((((_5257 + ((_5241 * _5090) * _5182)) * _5150) + (SKY_SCATTERING ? SKY_RAY_INSCATTER(2, _5165, _5166, _5167, _5127, _5130, _5132, _5204) : ((_5132 * _5204) * _5182))) + ((_5231 * _5186) * _mieScatterColor.z)) + (_5351 * _1482)) * _695;
          // RenoDX: <<< [Patch: SkySpectralRayleigh]
          _5357 = _5051.x + _5115;
          _5359 = _5140 * (_5051.y + _5116);
          _5360 = _5152 * _5357;
          _5361 = _5151 + _5359;
          _5363 = _5156 * _5357;
          _5365 = _5159 * _5357;
          _5370 = exp2((_5360 + _5361) * -1.442695f);
          _5371 = exp2((_5363 + _5361) * -1.442695f);
          _5372 = exp2((_5365 + _5361) * -1.442695f);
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
          float _cloudRedFactor3 = CloudReddeningFactor((_4973 + _5150), _dawnDuskFactor, false);
          _5370 *= 1.f;                // R unchanged
          _5371 *= _cloudRedFactor3;   // G attenuated
          _5372 *= _cloudRedFactor3;   // B attenuated
          // RenoDX: <<< [Patch: DawnDuskCloudReddening]
          _5389 = (_284 * 0.059683103f) * _5202;
          _5400 = (_5317 * _5225) * (_284 / exp2(log2(_5218 - (_miePhaseConst * _285)) * 1.5f));
          _5406 = _5194 * ((_292 * 64.0f) * _5077);
          _5412 = _5198 * ((_300 * 2.0f) * _2647);
          // RenoDX: >>> [Patch: SkySpectralRayleigh] [Version: 1.16.00]
          // Description: Converts the second in-scatter cluster's Rayleigh radiance with the
          //              spectral matrix instead of the vanilla RGB matrix, leaving the Mie term on
          //              the vanilla matrix because it is artist colour already in display space.
          //              Here the Rayleigh phase carrier is the product _5389 * _1676, so the whole
          //              product is the phase argument and the sun-blend factor _1676 stays applied
          //              to the Mie, cloud and fog terms separately (2.04.00 factors _1676 onto the
          //              whole bracket; the split keeps that association). Beta stays the native
          //              packed value in both branches (only the matrix differs) and each disabled branch is the
          //              complete native RGB expression.
          _5429 = SKY_SCATTERING
            ? ((((SKY_RAY_INSCATTER(0, _5370, _5371, _5372, _5127, _5130, _5132, _5389 * _1676) + (_1676 * SKY_VAN_DOT(0, _5370, _5371, _5372)) * ((_5150 * ((_5406 * _5088) + (_5412 * _2636))) + (_5400 * _mieScatterColor.x))) + (_5335 * _1483)) * _695) + _672)
            : ((((_1676 * (((_5371 * 0.33951f) + (_5370 * 0.61312f)) + (_5372 * 0.04737f))) * (((_5127 * _5389) + (_5150 * ((_5406 * _5088) + (_5412 * _2636)))) + (_5400 * _mieScatterColor.x))) + (_5335 * _1483)) * _695) + _672;
          _5437 = SKY_SCATTERING
            ? ((((SKY_RAY_INSCATTER(1, _5370, _5371, _5372, _5127, _5130, _5132, _5389 * _1676) + (_1676 * SKY_VAN_DOT(1, _5370, _5371, _5372)) * ((_5150 * ((_5406 * _5089) + (_5412 * _2637))) + (_5400 * _mieScatterColor.y))) + (_5343 * _1484)) * _695) + _671)
            : ((((_1676 * (((_5371 * 0.91636f) + (_5370 * 0.0702f)) + (_5372 * 0.01345f))) * (((_5130 * _5389) + (_5150 * ((_5406 * _5089) + (_5412 * _2637)))) + (_5400 * _mieScatterColor.y))) + (_5343 * _1484)) * _695) + _671;
          _5445 = SKY_SCATTERING
            ? ((((SKY_RAY_INSCATTER(2, _5370, _5371, _5372, _5127, _5130, _5132, _5389 * _1676) + (_1676 * SKY_VAN_DOT(2, _5370, _5371, _5372)) * ((_5150 * ((_5406 * _5090) + (_5412 * _2638))) + (_5400 * _mieScatterColor.z))) + (_5351 * _1485)) * _695) + _670)
            : ((((_1676 * (((_5371 * 0.10958f) + (_5370 * 0.02062f)) + (_5372 * 0.8698f))) * (((_5132 * _5389) + (_5150 * ((_5406 * _5090) + (_5412 * _2638)))) + (_5400 * _mieScatterColor.z))) + (_5351 * _1485)) * _695) + _670;
          // RenoDX: <<< [Patch: SkySpectralRayleigh]
          if (_5077 > 0.001f) {
            _5449 = _cloudPhaseConstFront * 0.5f;
            _5450 = _5449 * _5449;
            _5463 = (((1.0f - _5450) * 3.0f) / ((_5450 + 2.0f) * 2.0f)) * 0.07957747f;
            _5464 = (_230 / exp2(log2((1.0f - (_cloudPhaseConstFront * _220)) + _5450) * 1.5f)) * _5463;
            _5467 = _5150 * ((_4973 * 0.2f) + _5119);
            _5468 = _5467 + _5141;
            _5475 = exp2((_5153 + _5468) * -1.442695f);
            _5476 = exp2((_5157 + _5468) * -1.442695f);
            _5477 = exp2((_5160 + _5468) * -1.442695f);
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
            float _cloudRedFactor4 = CloudReddeningFactor(((_4973 * 0.20000000298023224f) + _5150), _dawnDuskFactor, false);
            _5475 *= 1.f;                // R unchanged
            _5476 *= _cloudRedFactor4;   // G attenuated
            _5477 *= _cloudRedFactor4;   // B attenuated
            // RenoDX: <<< [Patch: DawnDuskCloudReddening]
            _5495 = ((_5077 * _1676) * 51.2f) * _695;
            _5497 = _5194 * _5150;
            _5498 = _5497 * (_5088 * _5495);
            _5502 = _5497 * (_5089 * _5495);
            _5506 = _5497 * (_5090 * _5495);
            _5519 = (_284 / exp2(log2((1.0f - (_cloudPhaseConstFront * _282)) + _5450) * 1.5f)) * _5463;
            _5520 = _5467 + _5359;
            _5527 = exp2((_5360 + _5520) * -1.442695f);
            _5528 = exp2((_5363 + _5520) * -1.442695f);
            _5529 = exp2((_5365 + _5520) * -1.442695f);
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
            float _cloudRedFactor5 = CloudReddeningFactor(((_4973 * 0.20000000298023224f) + _5150), _dawnDuskFactor, false);
            _5527 *= 1.f;                // R unchanged
            _5528 *= _cloudRedFactor5;   // G attenuated
            _5529 *= _cloudRedFactor5;   // B attenuated
            // RenoDX: <<< [Patch: DawnDuskCloudReddening]
            _5555 = (((_5498 * _5464) * (((_5476 * 0.33951f) + (_5475 * 0.61312f)) + (_5477 * 0.04737f))) + _5340);
            _5556 = (((_5502 * _5464) * (((_5476 * 0.91636f) + (_5475 * 0.0702f)) + (_5477 * 0.01345f))) + _5348);
            _5557 = (((_5506 * _5464) * (((_5476 * 0.10958f) + (_5475 * 0.02062f)) + (_5477 * 0.8698f))) + _5356);
            _5558 = (((_5498 * _5519) * (((_5528 * 0.33951f) + (_5527 * 0.61312f)) + (_5529 * 0.04737f))) + _5429);
            _5559 = (((_5502 * _5519) * (((_5528 * 0.91636f) + (_5527 * 0.0702f)) + (_5529 * 0.01345f))) + _5437);
            _5560 = (((_5506 * _5519) * (((_5528 * 0.10958f) + (_5527 * 0.02062f)) + (_5529 * 0.8698f))) + _5445);
          } else {
            _5555 = _5340;
            _5556 = _5348;
            _5557 = _5356;
            _5558 = _5429;
            _5559 = _5437;
            _5560 = _5445;
          }
          _5561 = saturate(((float)((int)((int)(((float)((uint)((uint)(_1334)))) * 0.33f)))) + _147) * _215;
          _5574 = _688;
          _5575 = select(_1329, _1331, 0);
          _5576 = _1334;
          _5577 = _5558;
          _5578 = _5559;
          _5579 = _5560;
          _5580 = (((((_5251 + (_5184 * _5139)) * _695) * (_precomputedAmbients[48].x)) + _669) + (_5555 * _5561));
          _5581 = (((((_5254 + (_5185 * _5139)) * _695) * (_precomputedAmbients[48].y)) + _668) + (_5556 * _5561));
          _5582 = (((((_5257 + (_5186 * _5139)) * _695) * (_precomputedAmbients[48].z)) + _667) + (_5557 * _5561));
          _5583 = _5115;
          _5584 = _5116;
          _5585 = _5117;
          _5586 = _5118;
          _5587 = _1695;
          _5588 = _1696;
          _5589 = _5077;
          _5590 = _2647;
          _5591 = ((int)(uint)(_1350));
          _5592 = ((int)(uint)((int)(exp2((_5119 * -1.442695f) * _5150) < 0.001f)));
        }
        _5593 = (uint)((uint)(_5576)) + (uint)(1);
        if ((((uint)_5593 < (uint)300) && (_5591 != 0)) && (_5592 == 0)) {
          _658 = _5591;
          _659 = _5590;
          _660 = _5589;
          _661 = _5588;
          _662 = _5587;
          _663 = _5586;
          _664 = _5585;
          _665 = _5584;
          _666 = _5583;
          _667 = _5582;
          _668 = _5581;
          _669 = _5580;
          _670 = _5579;
          _671 = _5578;
          _672 = _5577;
          _673 = _5593;
          _674 = _5575;
          _675 = _5574;
          continue;
        }
        _5601 = select((_5592 != 0), 1e+06f, _5585);
        if (_148) {
          _5607 = _cloudCirrusAltitude + _earthRadius;
          _5611 = _170 - ((_167 - (_5607 * _5607)) * _171);
          if (!(_5611 < 0.0f)) {
            _5619 = ((sqrt(_5611) - _166) / (_164 * 2.0f));
          } else {
            _5619 = -1.0f;
          }
          _5623 = _170 - ((_167 - (_earthRadius * _earthRadius)) * _171);
          if (!(_5623 < 0.0f)) {
            _5631 = ((sqrt(_5623) - _166) / (_164 * 2.0f));
          } else {
            _5631 = -1.0f;
          }
          if ((_5619 >= 0.0f) && (_5631 <= 0.0f)) {
            _5637 = _cloudCirrusScale * 5e-05f;
            _5638 = _5619 * _132;
            _5640 = _5619 * _134;
            _5641 = _5638 + _viewPos.x;
            _5642 = (_5619 * _133) + _viewPos.y;
            _5643 = _5640 + _viewPos.z;
            _5651 = (_5641 * _5637) - (_cloudScroll.y * 0.0003f);
            _5652 = (_5643 * _5637) - (_cloudScroll.x * 0.0003f);
            // [sem: _3__36__0__0__g_texCirrus_SampleBias]
            _5656 = __3__36__0__0__g_texCirrus.SampleBias(__0__95__0__0__g_samplerAnisotropicWrap, float2(_5651, _5652), -1.0f, int2(0, 0));
            _54[0] = _5656.x;
            _54[1] = _5656.y;
            _54[2] = _5656.z;
            _54[3] = _5656.w;
            _5668 = max(0.01f, ((3.0f - _cloudCirrusDensity) * 20000.0f));
            _5672 = sqrt((_5638 * _5638) + (_5640 * _5640));
            if (!(_5672 > _5668)) {
              _5680 = (1.0f - cos((1.5707964f / _5668) * _5672));
            } else {
              _5680 = 1.0f;
            }
            _5681 = _5680 * _cloudCirrusDensity;
            _54[0] = ((_5656.x * _cloudCirrusWeightR) * _5681);
            _54[1] = ((_5681 * _5656.y) * _cloudCirrusWeightG);
            _54[2] = ((_5681 * _5656.z) * _cloudCirrusWeightB);
            _5710 = ((((sin(mad(_5652, -0.6f, (_5651 * 0.8f)) * 3.03f) * 0.25f) * sin(mad(_5652, 0.8f, (_5651 * 0.6f)) * 3.03f)) + ((sin(_5651 * 1.5f) * 0.5f) * sin(_5652 * 1.5f))) * 1.6000001f) + 1.5f;
            _5713 = (int)(min(max(_5710, 0.0f), 2.0f));
            _5722 = _54[min((uint)(_5713), 3u)];
            _5725 = (((_54[min((uint)(((int)((int)(_5713) + (int)(1)) % (int)(3))), 3u)]) - _5722) * saturate(_5710 - ((float)((int)(_5713))))) + _5722;
            _5726 = _5642 + _earthRadius;
            _5727 = _5641 * _5641;
            _5729 = _5643 * _5643;
            _5730 = _5729 + _5727;
            _5732 = sqrt(_5730 + (_5726 * _5726));
            _5733 = _5641 / _5732;
            _5734 = _5726 / _5732;
            _5735 = _5643 / _5732;
            _5736 = _5732 - _earthRadius;
            if (_5736 > 0.0f) {
              _5739 = dot(float3(_5733, _5734, _5735), float3(_132, _133, _134));
              _5749 = min(max(_5736, 16.0f), (_atmosphereThickness + -16.0f));
              _5757 = max(_5749, 0.0f);
              _5764 = (-0.0f - sqrt((_5757 + (_earthRadius * 2.0f)) * _5757)) / (_5757 + _earthRadius);
              _5765 = (_5739 > _5764);
              if (_5765) {
                _5787 = ((exp2(log2(saturate((_5739 - _5764) / (1.0f - _5764))) * 0.2f) * 0.4921875f) + 0.50390625f);
              } else {
                _5787 = ((exp2(log2(saturate((_5764 - _5739) / (_5764 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
              }
              _5789 = (exp2(log2(saturate((_5749 + -16.0f) / (_atmosphereThickness + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f;
              // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod]
              _5797 = __3__36__0__0__g_texPrecomputedLUTMultiGatherAccum.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_5789, _5787, ((1.0f - exp2(-1.1541561f - (dot(float3(_5733, _5734, _5735), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z)) * 4.039546f))) * 1.0280913f)), 0.0f);
              if (_5765) {
                _5827 = ((exp2(log2(saturate((_5739 - _5764) / (1.0f - _5764))) * 0.2f) * 0.4921875f) + 0.50390625f);
              } else {
                _5827 = ((exp2(log2(saturate((_5764 - _5739) / (_5764 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
              }
              // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod]
              _5833 = __3__36__0__0__g_texPrecomputedLUTMultiGatherAccum.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_5789, _5827, ((1.0f - exp2(-1.1541561f - (dot(float3(_5733, _5734, _5735), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z)) * 4.039546f))) * 1.0280913f)), 0.0f);
              _5841 = _5797.x;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
              _5842 = _5797.y;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
              _5843 = _5797.z;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
              _5844 = (_5833.x * 0.25f);  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
              _5845 = (_5833.y * 0.25f);  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
              _5846 = (_5833.z * 0.25f);  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            } else {
              _5841 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
              _5842 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
              _5843 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
              _5844 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
              _5845 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
              _5846 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            }
            _5855 = max(_5736, 0.01f);
            _5856 = -0.0f - _5855;
            _5865 = exp2((_5856 / _rayleighScaledHeight) * 1.442695f);
            _5866 = exp2((_5856 / _mieScaledHeight) * 1.442695f);
            _5870 = _5641 - _viewPos.x;
            _5871 = _5643 - _viewPos.z;
            _5874 = (_5870 * _5870) + (_5871 * _5871);
            _5875 = sqrt(_5874);
            _5881 = max(((_5875 * _5875) + -400000.0f), 0.0f) * 1e-06f;
            _5882 = _cloudAltitude - _5881;
            _5885 = _cloudDetailScale * 0.004f;
            _5888 = _cloudBaseScale * 0.0004f;
            _5891 = _5642 + _earthRadius;
            _5898 = (((-0.0f - _earthRadius) - _5882) + sqrt(_5730 + (_5891 * _5891))) / _cloudThickness;
            if (!((_5898 < 0.0f) || (_5898 > 1.0f))) {
              _5921 = (((_cloudFlow * 0.001f) * _cloudScrollMultiplier) * _time.x) + _cloudSeed;
              _5922 = _5642 - _5882;
              _5936 = _5885 / _5888;
              _5937 = _5936 * _5888;
              _5939 = _5936 * _5921;
              _5955 = (4.0f - (saturate(max((_5875 + -2500.0f), 0.0f) * 0.05f) * 3.0f)) * (_cloudDetailScale * 0.001884f);
              _5959 = _5937 * 4.355f;
              _5976 = 1.0f - sqrt(saturate((1.0f - _5898) * 1.4285715f));
              _5994 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_5885 * _5641) - (_5937 * _cloudScroll.x)), ((_5922 * _5885) - _5939), ((_5885 * _5643) - (_5937 * _cloudScroll.y))), 0.0f)).x)) * _cloudDetailRatio) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_5955 * _5641) - (_5959 * _cloudScroll.x)), ((_5955 * _5922) - (_5939 * 4.355f)), ((_5955 * _5643) - (_5959 * _cloudScroll.y))), 0.0f)).x)) * ((saturate(_5898 * 4.0f) * 0.8f) + 0.2f);
              _6001 = (saturate(((saturate(saturate(((saturate((_cloudBaseDensity * 0.5f) + 0.175f) * 3.0f) + -1.5f) + ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_5888 * (_5641 - _cloudScroll.x)), ((_5888 * _5922) - _5921), (_5888 * (_5643 - _cloudScroll.y))), 0.0f)).x) + -0.5f) * ((_cloudBaseContrast * 10.0f) + 1.0f))) - max((_5976 * 0.5f), ((_5976 * _5976) * _5976))) * saturate(_5898 * 10.0f)) - _5994) / (1.0f - _5994)) * _cloudAlpha);
            } else {
              _6001 = 0.0f;
            }
            if (_cloudFadeRange > 1e-05f) {
              _6013 = saturate((((1.0f - _cloudNear) * _5875) / max(1e-05f, _cloudFadeRange)) + _cloudNear);  // [sem: expr_sat]
            } else {
              _6013 = 1.0f;  // [sem: expr_sat]
            }
            _6018 = select(((uint)_cloudDensityVolumeInfo.x < (uint)17), _cloudDensityVolumeInfo.x, 0);
            if (!((_515 == 0) || (_6018 == 0))) {
              _6025 = ((_cloudDensityVolumeInfo.y & 32) != 0);
              _6027 = 0.0f;
              _6028 = 0;
              while(true) {
                if ((uint)_6028 < (uint)_6018) {
                  if (!((((int)((uint)(1) << _6028)) & _515) == 0)) {
                    _6037 = __3__37__0__0__g_cloudDensityVolumes[_6028]._relativeWorldToLocal[0].x;
                    _6038 = __3__37__0__0__g_cloudDensityVolumes[_6028]._relativeWorldToLocal[1].x;
                    _6039 = __3__37__0__0__g_cloudDensityVolumes[_6028]._relativeWorldToLocal[2].x;
                    _6041 = __3__37__0__0__g_cloudDensityVolumes[_6028]._relativeWorldToLocal[0].y;
                    _6042 = __3__37__0__0__g_cloudDensityVolumes[_6028]._relativeWorldToLocal[1].y;
                    _6043 = __3__37__0__0__g_cloudDensityVolumes[_6028]._relativeWorldToLocal[2].y;
                    _6045 = __3__37__0__0__g_cloudDensityVolumes[_6028]._relativeWorldToLocal[0].z;
                    _6046 = __3__37__0__0__g_cloudDensityVolumes[_6028]._relativeWorldToLocal[1].z;
                    _6047 = __3__37__0__0__g_cloudDensityVolumes[_6028]._relativeWorldToLocal[2].z;
                    _6049 = __3__37__0__0__g_cloudDensityVolumes[_6028]._relativeWorldToLocal[0].w;
                    _6050 = __3__37__0__0__g_cloudDensityVolumes[_6028]._relativeWorldToLocal[1].w;
                    _6051 = __3__37__0__0__g_cloudDensityVolumes[_6028]._relativeWorldToLocal[2].w;
                    _6055 = mad(_6045, _5643, mad(_6041, _5642, (_6037 * _5641))) + _6049;
                    _6059 = mad(_6046, _5643, mad(_6042, _5642, (_6038 * _5641))) + _6050;
                    _6063 = mad(_6047, _5643, mad(_6043, _5642, (_6039 * _5641))) + _6051;
                    _6065 = abs(_6059);
                    _6071 = max((abs(_6055) + -0.5f), max((_6065 + -0.5f), (abs(_6063) + -0.5f)));
                    if (!(_6071 >= 0.0f)) {
                      _6075 = __3__37__0__0__g_cloudDensityVolumes[_6028]._shapeParameter.y;
                      _6078 = max((saturate(_6075) * 0.5f), 0.0001f);
                      _6081 = saturate((_6078 + _6071) / _6078);  // [sem: expr_sat]
                      _6086 = 1.0f - ((_6081 * _6081) * (3.0f - (_6081 * 2.0f)));
                      if (!(_6086 <= 0.0f)) {
                        if (!(_6025) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_6055 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_6059 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_6063 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_6028)) << 3))), 0))).x) > 0.5f)) {
                          _6115 = __3__37__0__0__g_cloudDensityVolumes[_6028]._shapeParameter.x;
                          _6116 = __3__37__0__0__g_cloudDensityVolumes[_6028]._shapeParameter.z;
                          _6117 = __3__37__0__0__g_cloudDensityVolumes[_6028]._shapeParameter.w;
                          _6119 = __3__37__0__0__g_cloudDensityVolumes[_6028]._macroNoiseParameter.x;
                          _6120 = __3__37__0__0__g_cloudDensityVolumes[_6028]._macroNoiseParameter.y;
                          _6121 = __3__37__0__0__g_cloudDensityVolumes[_6028]._macroNoiseParameter.z;
                          _6122 = __3__37__0__0__g_cloudDensityVolumes[_6028]._macroNoiseParameter.w;
                          _6124 = __3__37__0__0__g_cloudDensityVolumes[_6028]._detailNoiseParameter.x;
                          _6125 = __3__37__0__0__g_cloudDensityVolumes[_6028]._detailNoiseParameter.y;
                          _6126 = __3__37__0__0__g_cloudDensityVolumes[_6028]._detailNoiseParameter.z;
                          _6127 = __3__37__0__0__g_cloudDensityVolumes[_6028]._detailNoiseParameter.w;
                          _6129 = __3__37__0__0__g_cloudDensityVolumes[_6028]._modeParameter.x;
                          _6130 = __3__37__0__0__g_cloudDensityVolumes[_6028]._modeParameter.y;
                          _6132 = __3__37__0__0__g_cloudDensityVolumes[_6028]._vortexParameter.x;
                          _6133 = __3__37__0__0__g_cloudDensityVolumes[_6028]._vortexParameter.y;
                          _6134 = __3__37__0__0__g_cloudDensityVolumes[_6028]._vortexParameter.z;
                          _6135 = __3__37__0__0__g_cloudDensityVolumes[_6028]._vortexParameter.w;
                          _6137 = __3__37__0__0__g_cloudDensityVolumes[_6028]._spiralParameter.x;
                          _6138 = __3__37__0__0__g_cloudDensityVolumes[_6028]._spiralParameter.y;
                          _6139 = __3__37__0__0__g_cloudDensityVolumes[_6028]._spiralParameter.z;
                          _6140 = __3__37__0__0__g_cloudDensityVolumes[_6028]._spiralParameter.w;
                          _6142 = __3__37__0__0__g_cloudDensityVolumes[_6028]._animationParameter.x;
                          _6143 = __3__37__0__0__g_cloudDensityVolumes[_6028]._animationParameter.y;
                          _6144 = __3__37__0__0__g_cloudDensityVolumes[_6028]._animationParameter.z;
                          _6145 = __3__37__0__0__g_cloudDensityVolumes[_6028]._animationParameter.w;
                          _6147 = __3__37__0__0__g_cloudDensityVolumes[_6028]._flowParameter.x;
                          _6148 = __3__37__0__0__g_cloudDensityVolumes[_6028]._flowParameter.y;
                          _6149 = __3__37__0__0__g_cloudDensityVolumes[_6028]._flowParameter.z;
                          _6151 = __3__37__0__0__g_cloudDensityVolumes[_6028]._tornadoParameter.x;
                          _6152 = __3__37__0__0__g_cloudDensityVolumes[_6028]._tornadoParameter.y;
                          _6153 = __3__37__0__0__g_cloudDensityVolumes[_6028]._tornadoParameter.z;
                          _6154 = __3__37__0__0__g_cloudDensityVolumes[_6028]._tornadoParameter.w;
                          if (_6025) {
                            _6198 = sqrt((_6063 * _6063) + (_6055 * _6055)) * 2.0f;
                            _6202 = saturate(1.0f - (_6198 / max(_6133, 0.0001f)));  // [sem: expr_sat]
                            _6203 = _time.x * _6145;
                            _6204 = (_6129 == 1);
                            _6205 = (_6129 == 2);
                            if (_6204) {
                              _6282 = exp2(log2(_6202) * max(_6140, 0.0001f));
                              _6284 = max(_6139, 0.0001f);
                              _6288 = _6059 / (((max(_6138, 0.0001f) - _6284) * _6282) + _6284);
                              _6295 = (((_6202 * _6202) * _6132) * ((_6198 * _6134) + _6059)) - (_6202 * _6203);
                              _6296 = sin(_6295);
                              _6297 = cos(_6295);
                              _6300 = (_6297 * _6055) - (_6296 * _6063);
                              _6303 = (_6297 * _6063) + (_6296 * _6055);
                              if (_6205) {
                                _6305 = 0.0f;
                                _6306 = 1.0f;
                                _6307 = _6282;
                                _6308 = _6202;
                                _6309 = _6300;
                                _6310 = _6288;
                                _6311 = _6303;
                                _6331 = _6306;
                                _6332 = _6307;
                                _6333 = _6308;
                                _6334 = _6309;
                                _6335 = _6310;
                                _6336 = _6311;
                                _6337 = max(_6305, ((_6065 * 2.0f) + -1.0f));
                              } else {
                                _6316 = _6282;
                                _6317 = _6300;
                                _6318 = _6288;
                                _6319 = _6303;
                                _6320 = _6317 * 2.0f;
                                _6321 = _6318 * 2.0f;
                                _6322 = _6319 * 2.0f;
                                _6331 = 1.0f;
                                _6332 = _6316;
                                _6333 = _6202;
                                _6334 = _6317;
                                _6335 = _6318;
                                _6336 = _6319;
                                _6337 = (sqrt(((_6321 * _6321) + (_6320 * _6320)) + (_6322 * _6322)) + -1.0f);
                              }
                            } else {
                              if (_6205) {
                                _6209 = saturate(_6059 + 0.5f);  // [sem: expr_sat]
                                _6215 = max(_6151, 0.0001f);
                                _6218 = ((max(_6152, 0.0001f) - _6215) * exp2(log2(_6209) * max(_6153, 0.0001f))) + _6215;
                                _6220 = atan(_6063 / _6055);
                                _6223 = (_6055 < 0.0f);
                                _6224 = (_6055 == 0.0f);
                                _6225 = (_6063 >= 0.0f);
                                _6226 = (_6063 < 0.0f);
                                _6236 = max(((float)((uint)((uint)(_6130)))), 1.0f);
                                _6237 = _6209 * _6134;
                                _6248 = _6218 * _6127;
                                _6250 = max((_6218 - _6248), 0.0f);
                                _6251 = _6198 - _6250;
                                _6252 = _6250 * (acos(min(max(cos(((((_6237 * -6.2831855f) - _6203) + select((_6224 && _6225), 1.5707964f, select((_6224 && _6226), -1.5707964f, select((_6223 && _6226), (_6220 + -3.1415927f), select((_6223 && _6225), (_6220 + 3.1415927f), _6220))))) * _6236) + _6137), -1.0f), 1.0f)) / _6236);
                                _6257 = _6198 - _6218;
                                _6266 = saturate(1.0f - (_6198 / _6218));  // [sem: expr_sat]
                                _6269 = ((_6266 + _6237) * _6132) - _6203;
                                _6270 = sin(_6269);
                                _6271 = cos(_6269);
                                _6305 = ((saturate(_6135) * (((-0.0f - _6257) - _6248) + sqrt((_6251 * _6251) + (_6252 * _6252)))) + _6257);
                                _6306 = _6218;
                                _6307 = 0.0f;
                                _6308 = _6266;
                                _6309 = ((_6271 * _6055) - (_6270 * _6063));
                                _6310 = _6059;
                                _6311 = ((_6271 * _6063) + (_6270 * _6055));
                                _6331 = _6306;
                                _6332 = _6307;
                                _6333 = _6308;
                                _6334 = _6309;
                                _6335 = _6310;
                                _6336 = _6311;
                                _6337 = max(_6305, ((_6065 * 2.0f) + -1.0f));
                              } else {
                                _6316 = 0.0f;
                                _6317 = _6055;
                                _6318 = _6059;
                                _6319 = _6063;
                                _6320 = _6317 * 2.0f;
                                _6321 = _6318 * 2.0f;
                                _6322 = _6319 * 2.0f;
                                _6331 = 1.0f;
                                _6332 = _6316;
                                _6333 = _6202;
                                _6334 = _6317;
                                _6335 = _6318;
                                _6336 = _6319;
                                _6337 = (sqrt(((_6321 * _6321) + (_6320 * _6320)) + (_6322 * _6322)) + -1.0f);
                              }
                            }
                            if (_6120 > 0.0f) {
                              _6340 = _time.x * _6143;
                              _6344 = max(_6119, 0.0001f);
                              _6362 = (_6337 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_6340 * _6147) + _6121) + (_6344 * _6334)), (((_6340 * _6148) + _6122) + (_6344 * _6335)), (((_6340 * _6149) + _6126) + (_6344 * _6336))), 0.0f)).x) + -0.5f) * _6120));
                            } else {
                              _6362 = _6337;
                            }
                            if (_6204 && (_6135 > 0.0f)) {
                              _6367 = atan(_6063 / _6055);
                              _6370 = (_6055 < 0.0f);
                              _6371 = (_6055 == 0.0f);
                              _6372 = (_6063 >= 0.0f);
                              _6373 = (_6063 < 0.0f);
                              _6395 = (_6362 - (((_6135 * 0.5f) * _6333) * cos(((((_6198 * _6134) - _6203) + select((_6371 && _6372), 1.5707964f, select((_6371 && _6373), -1.5707964f, select((_6370 && _6373), (_6367 + -3.1415927f), select((_6370 && _6372), (_6367 + 3.1415927f), _6367))))) * max(((float)((uint)((uint)(_6130)))), 1.0f)) + _6137)));
                            } else {
                              _6395 = _6362;
                            }
                            if (_6205 && (_6154 > 0.0f)) {
                              _6403 = max(_6395, ((_6331 * _6154) - _6198));
                            } else {
                              _6403 = _6395;
                            }
                            _6405 = max(_6117, 0.0001f);
                            _6411 = saturate((((_6116 - (_6332 * _6142)) + _6403) + _6405) / (_6405 * 2.0f));  // [sem: expr_sat]
                            _6416 = 1.0f - ((_6411 * _6411) * (3.0f - (_6411 * 2.0f)));
                            if (!((_6416 >= 1.0f) || ((_6125 <= 0.0f) || (_6416 <= 0.0f)))) {
                              _6423 = _time.x * _6144;
                              _6427 = max(_6124, 0.0001f);
                              // [sem: expr_sat]
                              _6451 = saturate(_6416 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_6423 * _6147) + _6121) + (_6427 * _6334)), (((_6423 * _6148) + _6122) + (_6427 * _6335)), (((_6423 * _6149) + _6126) + (_6427 * _6336))), 0.0f)).x) * _6125) * saturate(1.0f - abs((_6416 * 2.0f) + -1.0f))));
                            } else {
                              _6451 = _6416;  // [sem: expr_sat]
                            }
                            _6456 = (((_6086 * _6115) * _6451) + _6027);
                          } else {
                            _6160 = (max(_6120, 0.0f) * 0.5f) + (max(_6117, 0.0001f) - _6116);
                            if (_6129 == 1) {
                              _6182 = (((_6160 + 1.001f) + max(_6142, 0.0f)) + (max(_6135, 0.0f) * 0.5f));
                              _6183 = (1.0f / max(max(_6138, _6139), 0.0001f));
                            } else {
                              if (_6129 == 2) {
                                _6182 = ((_6160 + 0.001f) + max(max(_6151, _6152), 0.0001f));
                                _6183 = 0.0f;
                              } else {
                                _6182 = (_6160 + 1.001f);
                                _6183 = 1.0f;
                              }
                            }
                            _6184 = _6182 * 0.5f;
                            _6185 = _6183 * _6059;
                            if (_6184 > 0.0f) {
                              if (dot(float3(_6055, _6185, _6063), float3(_6055, _6185, _6063)) < (_6184 * _6184)) {
                                _6198 = sqrt((_6063 * _6063) + (_6055 * _6055)) * 2.0f;
                                _6202 = saturate(1.0f - (_6198 / max(_6133, 0.0001f)));  // [sem: expr_sat]
                                _6203 = _time.x * _6145;
                                _6204 = (_6129 == 1);
                                _6205 = (_6129 == 2);
                                if (_6204) {
                                  _6282 = exp2(log2(_6202) * max(_6140, 0.0001f));
                                  _6284 = max(_6139, 0.0001f);
                                  _6288 = _6059 / (((max(_6138, 0.0001f) - _6284) * _6282) + _6284);
                                  _6295 = (((_6202 * _6202) * _6132) * ((_6198 * _6134) + _6059)) - (_6202 * _6203);
                                  _6296 = sin(_6295);
                                  _6297 = cos(_6295);
                                  _6300 = (_6297 * _6055) - (_6296 * _6063);
                                  _6303 = (_6297 * _6063) + (_6296 * _6055);
                                  if (_6205) {
                                    _6305 = 0.0f;
                                    _6306 = 1.0f;
                                    _6307 = _6282;
                                    _6308 = _6202;
                                    _6309 = _6300;
                                    _6310 = _6288;
                                    _6311 = _6303;
                                    _6331 = _6306;
                                    _6332 = _6307;
                                    _6333 = _6308;
                                    _6334 = _6309;
                                    _6335 = _6310;
                                    _6336 = _6311;
                                    _6337 = max(_6305, ((_6065 * 2.0f) + -1.0f));
                                  } else {
                                    _6316 = _6282;
                                    _6317 = _6300;
                                    _6318 = _6288;
                                    _6319 = _6303;
                                    _6320 = _6317 * 2.0f;
                                    _6321 = _6318 * 2.0f;
                                    _6322 = _6319 * 2.0f;
                                    _6331 = 1.0f;
                                    _6332 = _6316;
                                    _6333 = _6202;
                                    _6334 = _6317;
                                    _6335 = _6318;
                                    _6336 = _6319;
                                    _6337 = (sqrt(((_6321 * _6321) + (_6320 * _6320)) + (_6322 * _6322)) + -1.0f);
                                  }
                                } else {
                                  if (_6205) {
                                    _6209 = saturate(_6059 + 0.5f);  // [sem: expr_sat]
                                    _6215 = max(_6151, 0.0001f);
                                    _6218 = ((max(_6152, 0.0001f) - _6215) * exp2(log2(_6209) * max(_6153, 0.0001f))) + _6215;
                                    _6220 = atan(_6063 / _6055);
                                    _6223 = (_6055 < 0.0f);
                                    _6224 = (_6055 == 0.0f);
                                    _6225 = (_6063 >= 0.0f);
                                    _6226 = (_6063 < 0.0f);
                                    _6236 = max(((float)((uint)((uint)(_6130)))), 1.0f);
                                    _6237 = _6209 * _6134;
                                    _6248 = _6218 * _6127;
                                    _6250 = max((_6218 - _6248), 0.0f);
                                    _6251 = _6198 - _6250;
                                    _6252 = _6250 * (acos(min(max(cos(((((_6237 * -6.2831855f) - _6203) + select((_6224 && _6225), 1.5707964f, select((_6224 && _6226), -1.5707964f, select((_6223 && _6226), (_6220 + -3.1415927f), select((_6223 && _6225), (_6220 + 3.1415927f), _6220))))) * _6236) + _6137), -1.0f), 1.0f)) / _6236);
                                    _6257 = _6198 - _6218;
                                    _6266 = saturate(1.0f - (_6198 / _6218));  // [sem: expr_sat]
                                    _6269 = ((_6266 + _6237) * _6132) - _6203;
                                    _6270 = sin(_6269);
                                    _6271 = cos(_6269);
                                    _6305 = ((saturate(_6135) * (((-0.0f - _6257) - _6248) + sqrt((_6251 * _6251) + (_6252 * _6252)))) + _6257);
                                    _6306 = _6218;
                                    _6307 = 0.0f;
                                    _6308 = _6266;
                                    _6309 = ((_6271 * _6055) - (_6270 * _6063));
                                    _6310 = _6059;
                                    _6311 = ((_6271 * _6063) + (_6270 * _6055));
                                    _6331 = _6306;
                                    _6332 = _6307;
                                    _6333 = _6308;
                                    _6334 = _6309;
                                    _6335 = _6310;
                                    _6336 = _6311;
                                    _6337 = max(_6305, ((_6065 * 2.0f) + -1.0f));
                                  } else {
                                    _6316 = 0.0f;
                                    _6317 = _6055;
                                    _6318 = _6059;
                                    _6319 = _6063;
                                    _6320 = _6317 * 2.0f;
                                    _6321 = _6318 * 2.0f;
                                    _6322 = _6319 * 2.0f;
                                    _6331 = 1.0f;
                                    _6332 = _6316;
                                    _6333 = _6202;
                                    _6334 = _6317;
                                    _6335 = _6318;
                                    _6336 = _6319;
                                    _6337 = (sqrt(((_6321 * _6321) + (_6320 * _6320)) + (_6322 * _6322)) + -1.0f);
                                  }
                                }
                                if (_6120 > 0.0f) {
                                  _6340 = _time.x * _6143;
                                  _6344 = max(_6119, 0.0001f);
                                  _6362 = (_6337 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_6340 * _6147) + _6121) + (_6344 * _6334)), (((_6340 * _6148) + _6122) + (_6344 * _6335)), (((_6340 * _6149) + _6126) + (_6344 * _6336))), 0.0f)).x) + -0.5f) * _6120));
                                } else {
                                  _6362 = _6337;
                                }
                                if (_6204 && (_6135 > 0.0f)) {
                                  _6367 = atan(_6063 / _6055);
                                  _6370 = (_6055 < 0.0f);
                                  _6371 = (_6055 == 0.0f);
                                  _6372 = (_6063 >= 0.0f);
                                  _6373 = (_6063 < 0.0f);
                                  _6395 = (_6362 - (((_6135 * 0.5f) * _6333) * cos(((((_6198 * _6134) - _6203) + select((_6371 && _6372), 1.5707964f, select((_6371 && _6373), -1.5707964f, select((_6370 && _6373), (_6367 + -3.1415927f), select((_6370 && _6372), (_6367 + 3.1415927f), _6367))))) * max(((float)((uint)((uint)(_6130)))), 1.0f)) + _6137)));
                                } else {
                                  _6395 = _6362;
                                }
                                if (_6205 && (_6154 > 0.0f)) {
                                  _6403 = max(_6395, ((_6331 * _6154) - _6198));
                                } else {
                                  _6403 = _6395;
                                }
                                _6405 = max(_6117, 0.0001f);
                                _6411 = saturate((((_6116 - (_6332 * _6142)) + _6403) + _6405) / (_6405 * 2.0f));  // [sem: expr_sat]
                                _6416 = 1.0f - ((_6411 * _6411) * (3.0f - (_6411 * 2.0f)));
                                if (!((_6416 >= 1.0f) || ((_6125 <= 0.0f) || (_6416 <= 0.0f)))) {
                                  _6423 = _time.x * _6144;
                                  _6427 = max(_6124, 0.0001f);
                                  // [sem: expr_sat]
                                  _6451 = saturate(_6416 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_6423 * _6147) + _6121) + (_6427 * _6334)), (((_6423 * _6148) + _6122) + (_6427 * _6335)), (((_6423 * _6149) + _6126) + (_6427 * _6336))), 0.0f)).x) * _6125) * saturate(1.0f - abs((_6416 * 2.0f) + -1.0f))));
                                } else {
                                  _6451 = _6416;  // [sem: expr_sat]
                                }
                                _6456 = (((_6086 * _6115) * _6451) + _6027);
                              } else {
                                _6456 = _6027;
                              }
                            } else {
                              _6456 = _6027;
                            }
                          }
                        } else {
                          _6456 = _6027;
                        }
                      } else {
                        _6456 = _6027;
                      }
                    } else {
                      _6456 = _6027;
                    }
                  } else {
                    _6456 = _6027;
                  }
                  _6457 = (int)(_6028) + (int)(1);
                  if ((uint)_6457 < (uint)16) {
                    _6027 = _6456;
                    _6028 = _6457;
                    continue;
                  } else {
                    _6460 = _6456;
                  }
                } else {
                  _6460 = _6027;
                }
                _6463 = saturate(_6460);  // [sem: _6460_sat]
                break;
              }
            } else {
              _6463 = 0.0f;  // [sem: _6460_sat]
            }
            _6467 = _5642 - _viewPos.y;
            _6470 = sqrt(_5874 + (_6467 * _6467));
            _6476 = max(1e-06f, (_heightFogScale * 0.0025f));
            _6477 = _6476 * _cloudScroll.x;
            _6478 = _6476 * _cloudScroll.y;
            _6479 = _6476 * _5641;
            _6480 = _6476 * _5642;
            _6481 = _6476 * _5643;
            // [sem: _3__36__0__0__g_texCloudDetail_sampleLod]
            _6502 = __3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_6479 * 6.393882f) - (_6477 * 1.871f)), (_6480 * 6.393882f), ((_6481 * 6.393882f) - (_6478 * 1.871f))), 0.0f);
            _6510 = saturate(1.0f - _heightFogNoiseRange_reserved.x);  // [sem: expr_sat]
            _6527 = (((saturate(_6470 * 0.0078125f) * 2.0f) * exp2((_heightFogFalloff * -0.14426951f) * max(0.001f, (_5855 - _heightFogBaseline)))) * ((((1.0f - _6510) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_6479 * 0.5127f) - _6477), (_6480 * 0.5127f), ((_6481 * 0.5127f) - _6478)), 0.0f)).x))) * (((0.5f - _6502.x) * saturate((_6470 + -300.0f) * 0.0025f)) + _6502.x)) + _6510)) * _heightFogDensity;
            _6528 = _5642 - _cloudAltitude;
            _6530 = (_6528 + _5881) / _cloudThickness;
            _6533 = (_sunDirection.y > 0.0f) || (_sunDirection.y > _moonDirection.y);
            _6534 = select(_6533, _sunDirection.x, _moonDirection.x);
            _6535 = select(_6533, _sunDirection.y, _moonDirection.y);
            _6536 = select(_6533, _sunDirection.z, _moonDirection.z);
            _6537 = (_6535 > 0.0f);
            _6546 = ((0.5f - (((float)((int)((int)((int)(uint)(_6537)) - (int)((int)(uint)((int)(_6535 < 0.0f)))))) * 0.5f)) * _cloudThickness) + _5882;
            if (_5642 < _5882) {
              _6549 = dot(float3(0.0f, 1.0f, 0.0f), float3(_6534, _6535, _6536));
              _6555 = select((abs(_6549) < 1e-08f), 1e+08f, ((_6546 - dot(float3(0.0f, 1.0f, 0.0f), float3(_5641, _5642, _5643))) / _6549));
              _6561 = ((_6555 * _6534) + _5641);
              _6562 = _6546;
              _6563 = ((_6555 * _6536) + _5643);
            } else {
              _6561 = _5641;
              _6562 = _5642;
              _6563 = _5643;
            }
            _6578 = _cloudScatteringCoefficient / _distanceScale;
            _6583 = abs(_6535);
            _6585 = saturate(_6583 * 4.0f);  // [sem: expr_sat]
            _6587 = (_6585 * _6585) * exp2(((_distanceScale * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3((((_6561 - _viewPos.x) * 5e-05f) + 0.5f), ((_6562 - _cloudAltitude) / _cloudThickness), (((_6563 - _viewPos.z) * 5e-05f) + 0.5f)), 0.0f)).x)) * _6578);
            _6593 = ((1.0f - _6587) * saturate((_6528 - _cloudThickness) * 0.1f)) + _6587;
            _6596 = -0.0f - _6578;
            _6597 = (log2(_6593) * 0.6931472f) / _6596;
            _6601 = (log2(max(_6593, 0.5f)) * 0.6931472f) / _6596;
            bool __branch_chain_6560;
            if ((_6530 >= 0.0f) && (_6530 <= 1.0f)) {
              _6608 = 16;
              __branch_chain_6560 = true;
            } else {
              if (_6463 > 0.001f) {
                _6608 = 8;
                __branch_chain_6560 = true;
              } else {
                _8854 = _6597;
                _8855 = _6601;
                __branch_chain_6560 = false;
              }
            }
            if (__branch_chain_6560) {
              if (saturate(_6463 + (_6013 * _6001)) > 0.001f) {
                if ((!(_6463 > 0.001f)) || ((_6608 & _cloudDensityVolumeInfo.y) == 0)) {
                  _6706 = (_5642 - _5882) / _cloudThickness;
                  if (((_6706 >= 0.0f) && (_6706 <= 1.0f)) && (_6583 > 0.001f)) {
                    _6721 = min(300.0f, (((_5882 - _5642) + select(_6537, _cloudThickness, 0.0f)) / _6535));
                  } else {
                    _6721 = 300.0f;
                  }
                  if (!((uint)((int)((uint)((uint)(_cloudDensityVolumeInfo.x)) + (uint)(-1))) > (uint)15)) {
                    if ((_cloudDensityVolumeInfo.y & 1) == 0) {
                      _6926 = 0.0f;
                      _6927 = 3.4028235e+38f;
                      _6928 = ((int)((uint)((uint)(1) << (_cloudDensityVolumeInfo.x & 31)) + (uint)(-1)));
                    } else {
                      _6733 = 0;
                      _6734 = 3.4028235e+38f;
                      _6735 = 0.0f;
                      _6736 = 0;
                      while(true) {
                        if ((uint)_6733 < (uint)_cloudDensityVolumeInfo.x) {
                          _6741 = __3__37__0__0__g_cloudDensityVolumes[_6733]._relativeWorldToLocal[0].x;
                          _6742 = __3__37__0__0__g_cloudDensityVolumes[_6733]._relativeWorldToLocal[1].x;
                          _6743 = __3__37__0__0__g_cloudDensityVolumes[_6733]._relativeWorldToLocal[2].x;
                          _6745 = __3__37__0__0__g_cloudDensityVolumes[_6733]._relativeWorldToLocal[0].y;
                          _6746 = __3__37__0__0__g_cloudDensityVolumes[_6733]._relativeWorldToLocal[1].y;
                          _6747 = __3__37__0__0__g_cloudDensityVolumes[_6733]._relativeWorldToLocal[2].y;
                          _6749 = __3__37__0__0__g_cloudDensityVolumes[_6733]._relativeWorldToLocal[0].z;
                          _6750 = __3__37__0__0__g_cloudDensityVolumes[_6733]._relativeWorldToLocal[1].z;
                          _6751 = __3__37__0__0__g_cloudDensityVolumes[_6733]._relativeWorldToLocal[2].z;
                          _6753 = __3__37__0__0__g_cloudDensityVolumes[_6733]._relativeWorldToLocal[0].w;
                          _6754 = __3__37__0__0__g_cloudDensityVolumes[_6733]._relativeWorldToLocal[1].w;
                          _6755 = __3__37__0__0__g_cloudDensityVolumes[_6733]._relativeWorldToLocal[2].w;
                          _6759 = mad(_6749, _5643, mad(_6745, _5642, (_6741 * _5641))) + _6753;
                          _6763 = mad(_6750, _5643, mad(_6746, _5642, (_6742 * _5641))) + _6754;
                          _6767 = mad(_6751, _5643, mad(_6747, _5642, (_6743 * _5641))) + _6755;
                          _6770 = mad(_6749, _6536, mad(_6745, _6535, (_6741 * _6534)));
                          _6773 = mad(_6750, _6536, mad(_6746, _6535, (_6742 * _6534)));
                          _6776 = mad(_6751, _6536, mad(_6747, _6535, (_6743 * _6534)));
                          _6777 = abs(_6770);
                          if (!(_6777 < 1e-06f) || !(abs(_6759) > 0.5f)) {
                            _6783 = abs(_6773);
                            if (!(_6783 < 1e-06f) || !(abs(_6763) > 0.5f)) {
                              _6789 = abs(_6776);
                              if (!(_6789 < 1e-06f) || !(abs(_6767) > 0.5f)) {
                                _6804 = max(_6777, 1e-06f) * select((_6770 < 0.0f), -1.0f, 1.0f);
                                _6805 = max(_6783, 1e-06f) * select((_6773 < 0.0f), -1.0f, 1.0f);
                                _6806 = max(_6789, 1e-06f) * select((_6776 < 0.0f), -1.0f, 1.0f);
                                _6810 = (-0.5f - _6759) / _6804;
                                _6811 = (-0.5f - _6763) / _6805;
                                _6812 = (-0.5f - _6767) / _6806;
                                _6816 = (0.5f - _6759) / _6804;
                                _6817 = (0.5f - _6763) / _6805;
                                _6818 = (0.5f - _6767) / _6806;
                                _6829 = max(max(max(min(_6810, _6816), min(_6811, _6817)), min(_6812, _6818)), 0.0f);
                                _6830 = min(min(min(max(_6810, _6816), max(_6811, _6817)), max(_6812, _6818)), 3.4028235e+38f);
                                if (!(_6830 < _6829)) {
                                  _6834 = __3__37__0__0__g_cloudDensityVolumes[_6733]._shapeParameter.z;
                                  _6835 = __3__37__0__0__g_cloudDensityVolumes[_6733]._shapeParameter.w;
                                  _6837 = __3__37__0__0__g_cloudDensityVolumes[_6733]._macroNoiseParameter.y;
                                  _6839 = __3__37__0__0__g_cloudDensityVolumes[_6733]._modeParameter.x;
                                  _6842 = __3__37__0__0__g_cloudDensityVolumes[_6733]._tornadoParameter.x;
                                  _6843 = __3__37__0__0__g_cloudDensityVolumes[_6733]._tornadoParameter.y;
                                  _6848 = (max(_6837, 0.0f) * 0.5f) + (max(_6835, 0.0001f) - _6834);
                                  if (_6839 == 1) {
                                    _6853 = __3__37__0__0__g_cloudDensityVolumes[_6733]._animationParameter.x;
                                    _6854 = __3__37__0__0__g_cloudDensityVolumes[_6733]._spiralParameter.z;
                                    _6855 = __3__37__0__0__g_cloudDensityVolumes[_6733]._spiralParameter.y;
                                    _6857 = __3__37__0__0__g_cloudDensityVolumes[_6733]._vortexParameter.w;
                                    _6876 = (((_6848 + 1.001f) + max(_6853, 0.0f)) + (max(_6857, 0.0f) * 0.5f));
                                    _6877 = (1.0f / max(max(_6855, _6854), 0.0001f));
                                  } else {
                                    if (_6839 == 2) {
                                      _6876 = ((_6848 + 0.001f) + max(max(_6842, _6843), 0.0001f));
                                      _6877 = 0.0f;
                                    } else {
                                      _6876 = (_6848 + 1.001f);
                                      _6877 = 1.0f;
                                    }
                                  }
                                  _6878 = _6876 * 0.5f;
                                  if (!(_6878 <= 0.0f)) {
                                    _6881 = _6877 * _6763;
                                    _6882 = _6877 * _6773;
                                    _6883 = dot(float3(_6770, _6882, _6776), float3(_6770, _6882, _6776));
                                    _6886 = dot(float3(_6759, _6881, _6767), float3(_6759, _6881, _6767)) - (_6878 * _6878);
                                    if (_6883 < 1e-12f) {
                                      _6907 = (_6886 < 0.0f);
                                      _6908 = _6829;
                                      _6909 = _6830;
                                      if (_6907) {
                                        _6916 = min(_6734, _6908);
                                        _6917 = max(_6735, _6909);
                                        _6918 = ((int)(_6736) | (int)((int)((uint)(1) << _6733)));
                                      } else {
                                        _6916 = _6734;
                                        _6917 = _6735;
                                        _6918 = _6736;
                                      }
                                    } else {
                                      _6891 = dot(float3(_6759, _6881, _6767), float3(_6770, _6882, _6776));
                                      _6894 = (_6891 * _6891) - (_6886 * _6883);
                                      if (!(_6894 < 0.0f)) {
                                        _6897 = sqrt(_6894);
                                        _6901 = max(_6829, (((-0.0f - _6891) - _6897) / _6883));
                                        _6904 = min(_6830, ((_6897 - _6891) / _6883));
                                        _6907 = (_6904 >= _6901);
                                        _6908 = _6901;
                                        _6909 = _6904;
                                        if (_6907) {
                                          _6916 = min(_6734, _6908);
                                          _6917 = max(_6735, _6909);
                                          _6918 = ((int)(_6736) | (int)((int)((uint)(1) << _6733)));
                                        } else {
                                          _6916 = _6734;
                                          _6917 = _6735;
                                          _6918 = _6736;
                                        }
                                      } else {
                                        _6916 = _6734;
                                        _6917 = _6735;
                                        _6918 = _6736;
                                      }
                                    }
                                  } else {
                                    _6916 = _6734;
                                    _6917 = _6735;
                                    _6918 = _6736;
                                  }
                                } else {
                                  _6916 = _6734;
                                  _6917 = _6735;
                                  _6918 = _6736;
                                }
                              } else {
                                _6916 = _6734;
                                _6917 = _6735;
                                _6918 = _6736;
                              }
                            } else {
                              _6916 = _6734;
                              _6917 = _6735;
                              _6918 = _6736;
                            }
                          } else {
                            _6916 = _6734;
                            _6917 = _6735;
                            _6918 = _6736;
                          }
                          _6919 = (int)(_6733) + (int)(1);
                          if ((uint)_6919 < (uint)16) {
                            _6733 = _6919;
                            _6734 = _6916;
                            _6735 = _6917;
                            _6736 = _6918;
                            continue;
                          } else {
                            _6922 = _6916;
                            _6923 = _6917;
                            _6924 = _6918;
                          }
                        } else {
                          _6922 = _6734;
                          _6923 = _6735;
                          _6924 = _6736;
                        }
                        _6926 = _6922;
                        _6927 = _6923;
                        _6928 = _6924;
                        break;
                      }
                    }
                  } else {
                    _6926 = 3.4028235e+38f;
                    _6927 = 0.0f;
                    _6928 = 0;
                  }
                  _6929 = _6721 * 0.2f;
                  _6933 = _6721 * 0.1f;
                  _6941 = 0.0f;
                  _6942 = _6929;
                  _6943 = (_6929 * _6534);
                  _6944 = (_6929 * _6535);
                  _6945 = (_6929 * _6536);
                  _6946 = _6933;
                  _6947 = ((_6933 * _6534) + _5641);
                  _6948 = ((_6933 * _6535) + _5642);
                  _6949 = ((_6933 * _6536) + _5643);
                  _6950 = 0;
                  while(true) {
                    _6954 = select(((_6946 >= _6926) && (_6946 <= _6927)), _6928, 0);
                    _6955 = _6948 + _earthRadius;
                    _6959 = (_6949 * _6949) + (_6947 * _6947);
                    _6964 = -0.0f - _earthRadius;
                    _6965 = sqrt(_6959 + (_6955 * _6955)) - _earthRadius;
                    _6969 = _6947 - _viewPos.x;
                    _6970 = _6949 - _viewPos.z;
                    _6974 = sqrt((_6969 * _6969) + (_6970 * _6970));
                    _6980 = max(((_6974 * _6974) + -400000.0f), 0.0f) * 1e-06f;
                    _6985 = ((_6965 - _cloudAltitude) + _6980) / _cloudThickness;
                    _6986 = (_6954 == 0);
                    if (!(_6986) || ((_6986) && (!((_6985 < 0.0f) || (_6985 > 1.0f))))) {
                      _7002 = _cloudAltitude - _6980;
                      _7007 = _cloudDetailScale * 0.004f;
                      _7009 = _cloudBaseScale * 0.0004f;
                      _7010 = _earthRadius + _6948;
                      _7016 = ((_6964 - _7002) + sqrt(_6959 + (_7010 * _7010))) / _cloudThickness;
                      if (!((_7016 < 0.0f) || (_7016 > 1.0f))) {
                        _7060 = (((_cloudScrollMultiplier * 0.001f) * _cloudFlow) * _time.x) + _cloudSeed;
                        _7061 = _6948 - _7002;
                        _7077 = _7007 / _7009;
                        _7078 = _7077 * _7009;
                        _7080 = _7077 * _7060;
                        _7092 = saturate(max((_6974 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                        _7096 = (4.0f - (_7092 * 3.0f)) * (_cloudDetailScale * 0.001884f);
                        _7100 = _7078 * 4.355f;
                        _7119 = 1.0f - sqrt(saturate((1.0f - _7016) * 1.4285715f));
                        // [sem: expr_sat]
                        _7135 = saturate(saturate((((saturate((_cloudBaseDensity * 0.5f) + 0.175f) * 3.0f) + -1.5f) + (((float4)(__3__36__0__0__g_climateTex2.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((((_6947 / _climateTextureOnePixelMeter.x) + ((float)((int)((int)(_climateTextureSize.x) >> 1)))) / ((float)((int)(_climateTextureSize.x)))), (1.0f - (((_6949 / _climateTextureOnePixelMeter.y) + ((float)((int)((int)(_climateTextureSize.y) >> 1)))) / ((float)((int)(_climateTextureSize.y)))))), 0.0f))).x)) + ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_7009 * (_6947 - _cloudScroll.x)), ((_7009 * _7061) - _7060), (_7009 * (_6949 - _cloudScroll.y))), 0.0f)).x) + -0.5f) * ((_cloudBaseContrast * 10.0f) + 1.0f))) - max((_7119 * 0.5f), ((_7119 * _7119) * _7119))) * saturate(_7016 * 10.0f);
                        _7138 = ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_7096 * _6947) - (_7100 * _cloudScroll.x)), ((_7096 * _7061) - (_7080 * 4.355f)), ((_7096 * _6949) - (_7100 * _cloudScroll.y))), 0.0f)).x) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_7007 * _6947) - (_7078 * _cloudScroll.x)), ((_7007 * _7061) - _7080), ((_7007 * _6949) - (_7078 * _cloudScroll.y))), 0.0f)).x))) * ((saturate(_7016 * 4.0f) * 0.8f) + 0.2f)) * _cloudDetailRatio;
                        _7139 = _7138 * ((_7092 * 0.4f) + 0.1f);
                        _7151 = (saturate((_7135 - _7138) / (1.0f - _7138)) * _cloudAlpha);
                        _7152 = (saturate((_7135 - _7139) / (1.0f - _7139)) * _cloudAlpha);
                      } else {
                        _7151 = 0.0f;
                        _7152 = 0.0f;
                      }
                      _7156 = select(((uint)_cloudDensityVolumeInfo.x < (uint)17), _cloudDensityVolumeInfo.x, 0);
                      if (!(_6986 || (_7156 == 0))) {
                        _7162 = ((_cloudDensityVolumeInfo.y & 32) != 0);
                        _7164 = 0.0f;
                        _7165 = 0;
                        while(true) {
                          if ((uint)_7165 < (uint)_7156) {
                            if (!((((int)((uint)(1) << _7165)) & _6954) == 0)) {
                              _7174 = __3__37__0__0__g_cloudDensityVolumes[_7165]._relativeWorldToLocal[0].x;
                              _7175 = __3__37__0__0__g_cloudDensityVolumes[_7165]._relativeWorldToLocal[1].x;
                              _7176 = __3__37__0__0__g_cloudDensityVolumes[_7165]._relativeWorldToLocal[2].x;
                              _7178 = __3__37__0__0__g_cloudDensityVolumes[_7165]._relativeWorldToLocal[0].y;
                              _7179 = __3__37__0__0__g_cloudDensityVolumes[_7165]._relativeWorldToLocal[1].y;
                              _7180 = __3__37__0__0__g_cloudDensityVolumes[_7165]._relativeWorldToLocal[2].y;
                              _7182 = __3__37__0__0__g_cloudDensityVolumes[_7165]._relativeWorldToLocal[0].z;
                              _7183 = __3__37__0__0__g_cloudDensityVolumes[_7165]._relativeWorldToLocal[1].z;
                              _7184 = __3__37__0__0__g_cloudDensityVolumes[_7165]._relativeWorldToLocal[2].z;
                              _7186 = __3__37__0__0__g_cloudDensityVolumes[_7165]._relativeWorldToLocal[0].w;
                              _7187 = __3__37__0__0__g_cloudDensityVolumes[_7165]._relativeWorldToLocal[1].w;
                              _7188 = __3__37__0__0__g_cloudDensityVolumes[_7165]._relativeWorldToLocal[2].w;
                              _7192 = mad(_7182, _6949, mad(_7178, _6948, (_7174 * _6947))) + _7186;
                              _7196 = mad(_7183, _6949, mad(_7179, _6948, (_7175 * _6947))) + _7187;
                              _7200 = mad(_7184, _6949, mad(_7180, _6948, (_7176 * _6947))) + _7188;
                              _7202 = abs(_7196);
                              _7208 = max((abs(_7192) + -0.5f), max((_7202 + -0.5f), (abs(_7200) + -0.5f)));
                              if (!(_7208 >= 0.0f)) {
                                _7212 = __3__37__0__0__g_cloudDensityVolumes[_7165]._shapeParameter.y;
                                _7215 = max((saturate(_7212) * 0.5f), 0.0001f);
                                _7218 = saturate((_7215 + _7208) / _7215);  // [sem: expr_sat]
                                _7223 = 1.0f - ((_7218 * _7218) * (3.0f - (_7218 * 2.0f)));
                                if (!(_7223 <= 0.0f)) {
                                  if (!(_7162) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_7192 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_7196 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_7200 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_7165)) << 3))), 0))).x) > 0.5f)) {
                                    _7252 = __3__37__0__0__g_cloudDensityVolumes[_7165]._shapeParameter.x;
                                    _7253 = __3__37__0__0__g_cloudDensityVolumes[_7165]._shapeParameter.z;
                                    _7254 = __3__37__0__0__g_cloudDensityVolumes[_7165]._shapeParameter.w;
                                    _7256 = __3__37__0__0__g_cloudDensityVolumes[_7165]._macroNoiseParameter.x;
                                    _7257 = __3__37__0__0__g_cloudDensityVolumes[_7165]._macroNoiseParameter.y;
                                    _7258 = __3__37__0__0__g_cloudDensityVolumes[_7165]._macroNoiseParameter.z;
                                    _7259 = __3__37__0__0__g_cloudDensityVolumes[_7165]._macroNoiseParameter.w;
                                    _7261 = __3__37__0__0__g_cloudDensityVolumes[_7165]._detailNoiseParameter.x;
                                    _7262 = __3__37__0__0__g_cloudDensityVolumes[_7165]._detailNoiseParameter.y;
                                    _7263 = __3__37__0__0__g_cloudDensityVolumes[_7165]._detailNoiseParameter.z;
                                    _7264 = __3__37__0__0__g_cloudDensityVolumes[_7165]._detailNoiseParameter.w;
                                    _7266 = __3__37__0__0__g_cloudDensityVolumes[_7165]._modeParameter.x;
                                    _7267 = __3__37__0__0__g_cloudDensityVolumes[_7165]._modeParameter.y;
                                    _7269 = __3__37__0__0__g_cloudDensityVolumes[_7165]._vortexParameter.x;
                                    _7270 = __3__37__0__0__g_cloudDensityVolumes[_7165]._vortexParameter.y;
                                    _7271 = __3__37__0__0__g_cloudDensityVolumes[_7165]._vortexParameter.z;
                                    _7272 = __3__37__0__0__g_cloudDensityVolumes[_7165]._vortexParameter.w;
                                    _7274 = __3__37__0__0__g_cloudDensityVolumes[_7165]._spiralParameter.x;
                                    _7275 = __3__37__0__0__g_cloudDensityVolumes[_7165]._spiralParameter.y;
                                    _7276 = __3__37__0__0__g_cloudDensityVolumes[_7165]._spiralParameter.z;
                                    _7277 = __3__37__0__0__g_cloudDensityVolumes[_7165]._spiralParameter.w;
                                    _7279 = __3__37__0__0__g_cloudDensityVolumes[_7165]._animationParameter.x;
                                    _7280 = __3__37__0__0__g_cloudDensityVolumes[_7165]._animationParameter.y;
                                    _7281 = __3__37__0__0__g_cloudDensityVolumes[_7165]._animationParameter.z;
                                    _7282 = __3__37__0__0__g_cloudDensityVolumes[_7165]._animationParameter.w;
                                    _7284 = __3__37__0__0__g_cloudDensityVolumes[_7165]._flowParameter.x;
                                    _7285 = __3__37__0__0__g_cloudDensityVolumes[_7165]._flowParameter.y;
                                    _7286 = __3__37__0__0__g_cloudDensityVolumes[_7165]._flowParameter.z;
                                    _7288 = __3__37__0__0__g_cloudDensityVolumes[_7165]._tornadoParameter.x;
                                    _7289 = __3__37__0__0__g_cloudDensityVolumes[_7165]._tornadoParameter.y;
                                    _7290 = __3__37__0__0__g_cloudDensityVolumes[_7165]._tornadoParameter.z;
                                    _7291 = __3__37__0__0__g_cloudDensityVolumes[_7165]._tornadoParameter.w;
                                    if (_7162) {
                                      _7335 = sqrt((_7200 * _7200) + (_7192 * _7192)) * 2.0f;
                                      _7339 = saturate(1.0f - (_7335 / max(_7270, 0.0001f)));  // [sem: expr_sat]
                                      _7340 = _time.x * _7282;
                                      _7341 = (_7266 == 1);
                                      _7342 = (_7266 == 2);
                                      if (_7341) {
                                        _7419 = exp2(log2(_7339) * max(_7277, 0.0001f));
                                        _7421 = max(_7276, 0.0001f);
                                        _7425 = _7196 / (((max(_7275, 0.0001f) - _7421) * _7419) + _7421);
                                        _7432 = (((_7339 * _7339) * _7269) * ((_7335 * _7271) + _7196)) - (_7339 * _7340);
                                        _7433 = sin(_7432);
                                        _7434 = cos(_7432);
                                        _7437 = (_7434 * _7192) - (_7433 * _7200);
                                        _7440 = (_7434 * _7200) + (_7433 * _7192);
                                        if (_7342) {
                                          _7442 = 0.0f;
                                          _7443 = 1.0f;
                                          _7444 = _7419;
                                          _7445 = _7339;
                                          _7446 = _7437;
                                          _7447 = _7425;
                                          _7448 = _7440;
                                          _7468 = _7443;
                                          _7469 = _7444;
                                          _7470 = _7445;
                                          _7471 = _7446;
                                          _7472 = _7447;
                                          _7473 = _7448;
                                          _7474 = max(_7442, ((_7202 * 2.0f) + -1.0f));
                                        } else {
                                          _7453 = _7419;
                                          _7454 = _7437;
                                          _7455 = _7425;
                                          _7456 = _7440;
                                          _7457 = _7454 * 2.0f;
                                          _7458 = _7455 * 2.0f;
                                          _7459 = _7456 * 2.0f;
                                          _7468 = 1.0f;
                                          _7469 = _7453;
                                          _7470 = _7339;
                                          _7471 = _7454;
                                          _7472 = _7455;
                                          _7473 = _7456;
                                          _7474 = (sqrt(((_7458 * _7458) + (_7457 * _7457)) + (_7459 * _7459)) + -1.0f);
                                        }
                                      } else {
                                        if (_7342) {
                                          _7346 = saturate(_7196 + 0.5f);  // [sem: expr_sat]
                                          _7352 = max(_7288, 0.0001f);
                                          _7355 = ((max(_7289, 0.0001f) - _7352) * exp2(log2(_7346) * max(_7290, 0.0001f))) + _7352;
                                          _7357 = atan(_7200 / _7192);
                                          _7360 = (_7192 < 0.0f);
                                          _7361 = (_7192 == 0.0f);
                                          _7362 = (_7200 >= 0.0f);
                                          _7363 = (_7200 < 0.0f);
                                          _7373 = max(((float)((uint)((uint)(_7267)))), 1.0f);
                                          _7374 = _7346 * _7271;
                                          _7385 = _7355 * _7264;
                                          _7387 = max((_7355 - _7385), 0.0f);
                                          _7388 = _7335 - _7387;
                                          _7389 = _7387 * (acos(min(max(cos(((((_7374 * -6.2831855f) - _7340) + select((_7361 && _7362), 1.5707964f, select((_7361 && _7363), -1.5707964f, select((_7360 && _7363), (_7357 + -3.1415927f), select((_7360 && _7362), (_7357 + 3.1415927f), _7357))))) * _7373) + _7274), -1.0f), 1.0f)) / _7373);
                                          _7394 = _7335 - _7355;
                                          _7403 = saturate(1.0f - (_7335 / _7355));  // [sem: expr_sat]
                                          _7406 = ((_7403 + _7374) * _7269) - _7340;
                                          _7407 = sin(_7406);
                                          _7408 = cos(_7406);
                                          _7442 = ((saturate(_7272) * (((-0.0f - _7394) - _7385) + sqrt((_7388 * _7388) + (_7389 * _7389)))) + _7394);
                                          _7443 = _7355;
                                          _7444 = 0.0f;
                                          _7445 = _7403;
                                          _7446 = ((_7408 * _7192) - (_7407 * _7200));
                                          _7447 = _7196;
                                          _7448 = ((_7408 * _7200) + (_7407 * _7192));
                                          _7468 = _7443;
                                          _7469 = _7444;
                                          _7470 = _7445;
                                          _7471 = _7446;
                                          _7472 = _7447;
                                          _7473 = _7448;
                                          _7474 = max(_7442, ((_7202 * 2.0f) + -1.0f));
                                        } else {
                                          _7453 = 0.0f;
                                          _7454 = _7192;
                                          _7455 = _7196;
                                          _7456 = _7200;
                                          _7457 = _7454 * 2.0f;
                                          _7458 = _7455 * 2.0f;
                                          _7459 = _7456 * 2.0f;
                                          _7468 = 1.0f;
                                          _7469 = _7453;
                                          _7470 = _7339;
                                          _7471 = _7454;
                                          _7472 = _7455;
                                          _7473 = _7456;
                                          _7474 = (sqrt(((_7458 * _7458) + (_7457 * _7457)) + (_7459 * _7459)) + -1.0f);
                                        }
                                      }
                                      if (_7257 > 0.0f) {
                                        _7477 = _time.x * _7280;
                                        _7481 = max(_7256, 0.0001f);
                                        _7499 = (_7474 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7477 * _7284) + _7258) + (_7481 * _7471)), (((_7477 * _7285) + _7259) + (_7481 * _7472)), (((_7477 * _7286) + _7263) + (_7481 * _7473))), 0.0f)).x) + -0.5f) * _7257));
                                      } else {
                                        _7499 = _7474;
                                      }
                                      if (_7341 && (_7272 > 0.0f)) {
                                        _7504 = atan(_7200 / _7192);
                                        _7507 = (_7192 < 0.0f);
                                        _7508 = (_7192 == 0.0f);
                                        _7509 = (_7200 >= 0.0f);
                                        _7510 = (_7200 < 0.0f);
                                        _7532 = (_7499 - (((_7272 * 0.5f) * _7470) * cos(((((_7335 * _7271) - _7340) + select((_7508 && _7509), 1.5707964f, select((_7508 && _7510), -1.5707964f, select((_7507 && _7510), (_7504 + -3.1415927f), select((_7507 && _7509), (_7504 + 3.1415927f), _7504))))) * max(((float)((uint)((uint)(_7267)))), 1.0f)) + _7274)));
                                      } else {
                                        _7532 = _7499;
                                      }
                                      if (_7342 && (_7291 > 0.0f)) {
                                        _7540 = max(_7532, ((_7468 * _7291) - _7335));
                                      } else {
                                        _7540 = _7532;
                                      }
                                      _7542 = max(_7254, 0.0001f);
                                      _7548 = saturate((((_7253 - (_7469 * _7279)) + _7540) + _7542) / (_7542 * 2.0f));  // [sem: expr_sat]
                                      _7553 = 1.0f - ((_7548 * _7548) * (3.0f - (_7548 * 2.0f)));
                                      if (!((_7553 >= 1.0f) || ((((_cloudDensityVolumeInfo.y & 2) != 0) || (_7262 <= 0.0f)) || (_7553 <= 0.0f)))) {
                                        _7561 = _time.x * _7281;
                                        _7565 = max(_7261, 0.0001f);
                                        // [sem: expr_sat]
                                        _7589 = saturate(_7553 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7561 * _7284) + _7258) + (_7565 * _7471)), (((_7561 * _7285) + _7259) + (_7565 * _7472)), (((_7561 * _7286) + _7263) + (_7565 * _7473))), 0.0f)).x) * _7262) * saturate(1.0f - abs((_7553 * 2.0f) + -1.0f))));
                                      } else {
                                        _7589 = _7553;  // [sem: expr_sat]
                                      }
                                      _7594 = (((_7223 * _7252) * _7589) + _7164);
                                    } else {
                                      _7297 = (max(_7257, 0.0f) * 0.5f) + (max(_7254, 0.0001f) - _7253);
                                      if (_7266 == 1) {
                                        _7319 = (((_7297 + 1.001f) + max(_7279, 0.0f)) + (max(_7272, 0.0f) * 0.5f));
                                        _7320 = (1.0f / max(max(_7275, _7276), 0.0001f));
                                      } else {
                                        if (_7266 == 2) {
                                          _7319 = ((_7297 + 0.001f) + max(max(_7288, _7289), 0.0001f));
                                          _7320 = 0.0f;
                                        } else {
                                          _7319 = (_7297 + 1.001f);
                                          _7320 = 1.0f;
                                        }
                                      }
                                      _7321 = _7319 * 0.5f;
                                      _7322 = _7320 * _7196;
                                      if (_7321 > 0.0f) {
                                        if (dot(float3(_7192, _7322, _7200), float3(_7192, _7322, _7200)) < (_7321 * _7321)) {
                                          _7335 = sqrt((_7200 * _7200) + (_7192 * _7192)) * 2.0f;
                                          _7339 = saturate(1.0f - (_7335 / max(_7270, 0.0001f)));  // [sem: expr_sat]
                                          _7340 = _time.x * _7282;
                                          _7341 = (_7266 == 1);
                                          _7342 = (_7266 == 2);
                                          if (_7341) {
                                            _7419 = exp2(log2(_7339) * max(_7277, 0.0001f));
                                            _7421 = max(_7276, 0.0001f);
                                            _7425 = _7196 / (((max(_7275, 0.0001f) - _7421) * _7419) + _7421);
                                            _7432 = (((_7339 * _7339) * _7269) * ((_7335 * _7271) + _7196)) - (_7339 * _7340);
                                            _7433 = sin(_7432);
                                            _7434 = cos(_7432);
                                            _7437 = (_7434 * _7192) - (_7433 * _7200);
                                            _7440 = (_7434 * _7200) + (_7433 * _7192);
                                            if (_7342) {
                                              _7442 = 0.0f;
                                              _7443 = 1.0f;
                                              _7444 = _7419;
                                              _7445 = _7339;
                                              _7446 = _7437;
                                              _7447 = _7425;
                                              _7448 = _7440;
                                              _7468 = _7443;
                                              _7469 = _7444;
                                              _7470 = _7445;
                                              _7471 = _7446;
                                              _7472 = _7447;
                                              _7473 = _7448;
                                              _7474 = max(_7442, ((_7202 * 2.0f) + -1.0f));
                                            } else {
                                              _7453 = _7419;
                                              _7454 = _7437;
                                              _7455 = _7425;
                                              _7456 = _7440;
                                              _7457 = _7454 * 2.0f;
                                              _7458 = _7455 * 2.0f;
                                              _7459 = _7456 * 2.0f;
                                              _7468 = 1.0f;
                                              _7469 = _7453;
                                              _7470 = _7339;
                                              _7471 = _7454;
                                              _7472 = _7455;
                                              _7473 = _7456;
                                              _7474 = (sqrt(((_7458 * _7458) + (_7457 * _7457)) + (_7459 * _7459)) + -1.0f);
                                            }
                                          } else {
                                            if (_7342) {
                                              _7346 = saturate(_7196 + 0.5f);  // [sem: expr_sat]
                                              _7352 = max(_7288, 0.0001f);
                                              _7355 = ((max(_7289, 0.0001f) - _7352) * exp2(log2(_7346) * max(_7290, 0.0001f))) + _7352;
                                              _7357 = atan(_7200 / _7192);
                                              _7360 = (_7192 < 0.0f);
                                              _7361 = (_7192 == 0.0f);
                                              _7362 = (_7200 >= 0.0f);
                                              _7363 = (_7200 < 0.0f);
                                              _7373 = max(((float)((uint)((uint)(_7267)))), 1.0f);
                                              _7374 = _7346 * _7271;
                                              _7385 = _7355 * _7264;
                                              _7387 = max((_7355 - _7385), 0.0f);
                                              _7388 = _7335 - _7387;
                                              _7389 = _7387 * (acos(min(max(cos(((((_7374 * -6.2831855f) - _7340) + select((_7361 && _7362), 1.5707964f, select((_7361 && _7363), -1.5707964f, select((_7360 && _7363), (_7357 + -3.1415927f), select((_7360 && _7362), (_7357 + 3.1415927f), _7357))))) * _7373) + _7274), -1.0f), 1.0f)) / _7373);
                                              _7394 = _7335 - _7355;
                                              _7403 = saturate(1.0f - (_7335 / _7355));  // [sem: expr_sat]
                                              _7406 = ((_7403 + _7374) * _7269) - _7340;
                                              _7407 = sin(_7406);
                                              _7408 = cos(_7406);
                                              _7442 = ((saturate(_7272) * (((-0.0f - _7394) - _7385) + sqrt((_7388 * _7388) + (_7389 * _7389)))) + _7394);
                                              _7443 = _7355;
                                              _7444 = 0.0f;
                                              _7445 = _7403;
                                              _7446 = ((_7408 * _7192) - (_7407 * _7200));
                                              _7447 = _7196;
                                              _7448 = ((_7408 * _7200) + (_7407 * _7192));
                                              _7468 = _7443;
                                              _7469 = _7444;
                                              _7470 = _7445;
                                              _7471 = _7446;
                                              _7472 = _7447;
                                              _7473 = _7448;
                                              _7474 = max(_7442, ((_7202 * 2.0f) + -1.0f));
                                            } else {
                                              _7453 = 0.0f;
                                              _7454 = _7192;
                                              _7455 = _7196;
                                              _7456 = _7200;
                                              _7457 = _7454 * 2.0f;
                                              _7458 = _7455 * 2.0f;
                                              _7459 = _7456 * 2.0f;
                                              _7468 = 1.0f;
                                              _7469 = _7453;
                                              _7470 = _7339;
                                              _7471 = _7454;
                                              _7472 = _7455;
                                              _7473 = _7456;
                                              _7474 = (sqrt(((_7458 * _7458) + (_7457 * _7457)) + (_7459 * _7459)) + -1.0f);
                                            }
                                          }
                                          if (_7257 > 0.0f) {
                                            _7477 = _time.x * _7280;
                                            _7481 = max(_7256, 0.0001f);
                                            _7499 = (_7474 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7477 * _7284) + _7258) + (_7481 * _7471)), (((_7477 * _7285) + _7259) + (_7481 * _7472)), (((_7477 * _7286) + _7263) + (_7481 * _7473))), 0.0f)).x) + -0.5f) * _7257));
                                          } else {
                                            _7499 = _7474;
                                          }
                                          if (_7341 && (_7272 > 0.0f)) {
                                            _7504 = atan(_7200 / _7192);
                                            _7507 = (_7192 < 0.0f);
                                            _7508 = (_7192 == 0.0f);
                                            _7509 = (_7200 >= 0.0f);
                                            _7510 = (_7200 < 0.0f);
                                            _7532 = (_7499 - (((_7272 * 0.5f) * _7470) * cos(((((_7335 * _7271) - _7340) + select((_7508 && _7509), 1.5707964f, select((_7508 && _7510), -1.5707964f, select((_7507 && _7510), (_7504 + -3.1415927f), select((_7507 && _7509), (_7504 + 3.1415927f), _7504))))) * max(((float)((uint)((uint)(_7267)))), 1.0f)) + _7274)));
                                          } else {
                                            _7532 = _7499;
                                          }
                                          if (_7342 && (_7291 > 0.0f)) {
                                            _7540 = max(_7532, ((_7468 * _7291) - _7335));
                                          } else {
                                            _7540 = _7532;
                                          }
                                          _7542 = max(_7254, 0.0001f);
                                          // [sem: expr_sat]
                                          _7548 = saturate((((_7253 - (_7469 * _7279)) + _7540) + _7542) / (_7542 * 2.0f));
                                          _7553 = 1.0f - ((_7548 * _7548) * (3.0f - (_7548 * 2.0f)));
                                          if (!((_7553 >= 1.0f) || ((((_cloudDensityVolumeInfo.y & 2) != 0) || (_7262 <= 0.0f)) || (_7553 <= 0.0f)))) {
                                            _7561 = _time.x * _7281;
                                            _7565 = max(_7261, 0.0001f);
                                            // [sem: expr_sat]
                                            _7589 = saturate(_7553 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7561 * _7284) + _7258) + (_7565 * _7471)), (((_7561 * _7285) + _7259) + (_7565 * _7472)), (((_7561 * _7286) + _7263) + (_7565 * _7473))), 0.0f)).x) * _7262) * saturate(1.0f - abs((_7553 * 2.0f) + -1.0f))));
                                          } else {
                                            _7589 = _7553;  // [sem: expr_sat]
                                          }
                                          _7594 = (((_7223 * _7252) * _7589) + _7164);
                                        } else {
                                          _7594 = _7164;
                                        }
                                      } else {
                                        _7594 = _7164;
                                      }
                                    }
                                  } else {
                                    _7594 = _7164;
                                  }
                                } else {
                                  _7594 = _7164;
                                }
                              } else {
                                _7594 = _7164;
                              }
                            } else {
                              _7594 = _7164;
                            }
                            _7595 = (int)(_7165) + (int)(1);
                            if ((uint)_7595 < (uint)16) {
                              _7164 = _7594;
                              _7165 = _7595;
                              continue;
                            } else {
                              _7598 = _7594;
                            }
                          } else {
                            _7598 = _7164;
                          }
                          _7601 = saturate(_7598);  // [sem: _7598_sat]
                          break;
                        }
                      } else {
                        _7601 = 0.0f;  // [sem: _7598_sat]
                      }
                      _7603 = saturate(_7601 + _7152);  // [sem: expr_sat]
                      _7621 = ((((exp2((((_6941 * -0.0072134747f) * _6942) * _distanceScale) * (_cloudScatteringCoefficient / _distanceScale)) * (saturate(_7601 + _7151) - _7603)) + _7603) * _6942) + _6941);
                      _7622 = _6946 + _6942;
                      _7623 = _6947 + _6943;
                      _7624 = _6948 + _6944;
                      _7625 = _6949 + _6945;
                      _7626 = _6942 * 1.3f;
                      _7627 = _6943 * 1.3f;
                      _7628 = _6944 * 1.3f;
                      _7629 = _6945 * 1.3f;
                      _7630 = (int)(_6950) + (int)(1);
                      if ((uint)_7630 < (uint)6) {
                        _6941 = _7621;
                        _6942 = _7626;
                        _6943 = _7627;
                        _6944 = _7628;
                        _6945 = _7629;
                        _6946 = _7622;
                        _6947 = _7623;
                        _6948 = _7624;
                        _6949 = _7625;
                        _6950 = _7630;
                        continue;
                      } else {
                        _7633 = _7621;
                      }
                    } else {
                      bool __branch_chain_6991;
                      if (!((_6946 > _6927) && (_6965 > (_cloudThickness + _cloudAltitude)))) {
                        _7621 = _6941;
                        __branch_chain_6991 = true;
                      } else {
                        if (!(dot(float3(_6947, _6955, _6949), float3(_6534, _6535, _6536)) >= 0.0f)) {
                          _7621 = _6941;
                          __branch_chain_6991 = true;
                        } else {
                          _7633 = _6941;
                          __branch_chain_6991 = false;
                        }
                      }
                      if (__branch_chain_6991) {
                        _7622 = _6946 + _6942;
                        _7623 = _6947 + _6943;
                        _7624 = _6948 + _6944;
                        _7625 = _6949 + _6945;
                        _7626 = _6942 * 1.3f;
                        _7627 = _6943 * 1.3f;
                        _7628 = _6944 * 1.3f;
                        _7629 = _6945 * 1.3f;
                        _7630 = (int)(_6950) + (int)(1);
                        if ((uint)_7630 < (uint)6) {
                          _6941 = _7621;
                          _6942 = _7626;
                          _6943 = _7627;
                          _6944 = _7628;
                          _6945 = _7629;
                          _6946 = _7622;
                          _6947 = _7623;
                          _6948 = _7624;
                          _6949 = _7625;
                          _6950 = _7630;
                          continue;
                        } else {
                          _7633 = _7621;
                        }
                      }
                    }
                    // [sem: _3__36__0__0__g_climateTex2_sampleLod]
                    _7663 = __3__36__0__0__g_climateTex2.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_climateTextureSize.x) >> 1))) + (_5641 / _climateTextureOnePixelMeter.x)) / ((float)((int)(_climateTextureSize.x)))), (1.0f - ((((float)((int)((int)(_climateTextureSize.y) >> 1))) + (_5643 / _climateTextureOnePixelMeter.y)) / ((float)((int)(_climateTextureSize.y)))))), 0.0f);
                    _7667 = select(((_cloudDensityVolumeInfo.y & 4) != 0), 1, (((uint)((uint)(_cloudDensityVolumeInfo.y)) >> 1) & 1));
                    _7668 = _5641 + 50.0f;
                    _7669 = _5642 + 200.0f;
                    _7670 = _7668 - _viewPos.x;
                    _7671 = _5643 - _viewPos.z;
                    _7675 = sqrt((_7670 * _7670) + (_7671 * _7671));
                    _7680 = _cloudAltitude - (max(((_7675 * _7675) + -400000.0f), 0.0f) * 1e-06f);
                    _7683 = _cloudDetailScale * 0.004f;
                    _7686 = _cloudBaseScale * 0.0004f;
                    _7687 = _earthRadius + _7669;
                    _7689 = _7687 * _7687;
                    _7695 = ((_6964 - _7680) + sqrt(((_7668 * _7668) + _5729) + _7689)) / _cloudThickness;
                    if (!((_7695 < 0.0f) || (_7695 > 1.0f))) {
                      _7719 = (((_cloudScrollMultiplier * 0.001f) * _cloudFlow) * _time.x) + _cloudSeed;
                      _7720 = _7669 - _7680;
                      _7736 = _7683 / _7686;
                      _7737 = _7736 * _7686;
                      _7739 = _7736 * _7719;
                      _7751 = saturate(max((_7675 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                      _7755 = (4.0f - (_7751 * 3.0f)) * (_cloudDetailScale * 0.001884f);
                      _7759 = _7737 * 4.355f;
                      _7776 = 1.0f - sqrt(saturate((1.0f - _7695) * 1.4285715f));
                      _7798 = ((((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_7683 * _7668) - (_7737 * _cloudScroll.x)), ((_7720 * _7683) - _7739), ((_7683 * _5643) - (_7737 * _cloudScroll.y))), 0.0f)).x)) * _cloudDetailRatio) * ((_7751 * 0.4f) + 0.1f)) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_7755 * _7668) - (_7759 * _cloudScroll.x)), ((_7755 * _7720) - (_7739 * 4.355f)), ((_7755 * _5643) - (_7759 * _cloudScroll.y))), 0.0f)).x)) * ((saturate(_7695 * 4.0f) * 0.8f) + 0.2f);
                      _7805 = (saturate(((saturate(saturate(((_7663.x + -1.5f) + (saturate((_cloudBaseDensity * 0.5f) + 0.175f) * 3.0f)) + ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_7686 * (_7668 - _cloudScroll.x)), ((_7686 * _7720) - _7719), (_7686 * (_5643 - _cloudScroll.y))), 0.0f)).x) + -0.5f) * ((_cloudBaseContrast * 10.0f) + 1.0f))) - max((_7776 * 0.5f), ((_7776 * _7776) * _7776))) * saturate(_7695 * 10.0f)) - _7798) / (1.0f - _7798)) * _cloudAlpha);
                    } else {
                      _7805 = 0.0f;
                    }
                    _7807 = (_cloudFadeRange > 1e-05f);
                    if (_7807) {
                      _7817 = saturate(((_7675 * (1.0f - _cloudNear)) / max(1e-05f, _cloudFadeRange)) + _cloudNear);  // [sem: expr_sat]
                    } else {
                      _7817 = 1.0f;  // [sem: expr_sat]
                    }
                    _7821 = ((uint)((int)((uint)((uint)(_cloudDensityVolumeInfo.x)) + (uint)(-1))) > (uint)15);
                    if (!_7821) {
                      _7824 = ((_cloudDensityVolumeInfo.y & 32) != 0);
                      _7826 = 0.0f;
                      _7827 = 0;
                      while(true) {
                        if ((uint)_7827 < (uint)_cloudDensityVolumeInfo.x) {
                          if (!((uint)(_7827 & 16) > (uint)15)) {
                            _7835 = __3__37__0__0__g_cloudDensityVolumes[_7827]._relativeWorldToLocal[0].x;
                            _7836 = __3__37__0__0__g_cloudDensityVolumes[_7827]._relativeWorldToLocal[1].x;
                            _7837 = __3__37__0__0__g_cloudDensityVolumes[_7827]._relativeWorldToLocal[2].x;
                            _7839 = __3__37__0__0__g_cloudDensityVolumes[_7827]._relativeWorldToLocal[0].y;
                            _7840 = __3__37__0__0__g_cloudDensityVolumes[_7827]._relativeWorldToLocal[1].y;
                            _7841 = __3__37__0__0__g_cloudDensityVolumes[_7827]._relativeWorldToLocal[2].y;
                            _7843 = __3__37__0__0__g_cloudDensityVolumes[_7827]._relativeWorldToLocal[0].z;
                            _7844 = __3__37__0__0__g_cloudDensityVolumes[_7827]._relativeWorldToLocal[1].z;
                            _7845 = __3__37__0__0__g_cloudDensityVolumes[_7827]._relativeWorldToLocal[2].z;
                            _7847 = __3__37__0__0__g_cloudDensityVolumes[_7827]._relativeWorldToLocal[0].w;
                            _7848 = __3__37__0__0__g_cloudDensityVolumes[_7827]._relativeWorldToLocal[1].w;
                            _7849 = __3__37__0__0__g_cloudDensityVolumes[_7827]._relativeWorldToLocal[2].w;
                            _7853 = mad(_7843, _5643, mad(_7839, _7669, (_7835 * _7668))) + _7847;
                            _7857 = mad(_7844, _5643, mad(_7840, _7669, (_7836 * _7668))) + _7848;
                            _7861 = mad(_7845, _5643, mad(_7841, _7669, (_7837 * _7668))) + _7849;
                            _7863 = abs(_7857);
                            _7869 = max((abs(_7853) + -0.5f), max((_7863 + -0.5f), (abs(_7861) + -0.5f)));
                            if (!(_7869 >= 0.0f)) {
                              _7873 = __3__37__0__0__g_cloudDensityVolumes[_7827]._shapeParameter.y;
                              _7876 = max((saturate(_7873) * 0.5f), 0.0001f);
                              _7879 = saturate((_7876 + _7869) / _7876);  // [sem: expr_sat]
                              _7884 = 1.0f - ((_7879 * _7879) * (3.0f - (_7879 * 2.0f)));
                              if (!(_7884 <= 0.0f)) {
                                if (!(_7824) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_7853 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_7857 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_7861 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_7827)) << 3))), 0))).x) > 0.5f)) {
                                  _7913 = __3__37__0__0__g_cloudDensityVolumes[_7827]._shapeParameter.x;
                                  _7914 = __3__37__0__0__g_cloudDensityVolumes[_7827]._shapeParameter.z;
                                  _7915 = __3__37__0__0__g_cloudDensityVolumes[_7827]._shapeParameter.w;
                                  _7917 = __3__37__0__0__g_cloudDensityVolumes[_7827]._macroNoiseParameter.x;
                                  _7918 = __3__37__0__0__g_cloudDensityVolumes[_7827]._macroNoiseParameter.y;
                                  _7919 = __3__37__0__0__g_cloudDensityVolumes[_7827]._macroNoiseParameter.z;
                                  _7920 = __3__37__0__0__g_cloudDensityVolumes[_7827]._macroNoiseParameter.w;
                                  _7922 = __3__37__0__0__g_cloudDensityVolumes[_7827]._detailNoiseParameter.x;
                                  _7923 = __3__37__0__0__g_cloudDensityVolumes[_7827]._detailNoiseParameter.y;
                                  _7924 = __3__37__0__0__g_cloudDensityVolumes[_7827]._detailNoiseParameter.z;
                                  _7925 = __3__37__0__0__g_cloudDensityVolumes[_7827]._detailNoiseParameter.w;
                                  _7927 = __3__37__0__0__g_cloudDensityVolumes[_7827]._modeParameter.x;
                                  _7928 = __3__37__0__0__g_cloudDensityVolumes[_7827]._modeParameter.y;
                                  _7930 = __3__37__0__0__g_cloudDensityVolumes[_7827]._vortexParameter.x;
                                  _7931 = __3__37__0__0__g_cloudDensityVolumes[_7827]._vortexParameter.y;
                                  _7932 = __3__37__0__0__g_cloudDensityVolumes[_7827]._vortexParameter.z;
                                  _7933 = __3__37__0__0__g_cloudDensityVolumes[_7827]._vortexParameter.w;
                                  _7935 = __3__37__0__0__g_cloudDensityVolumes[_7827]._spiralParameter.x;
                                  _7936 = __3__37__0__0__g_cloudDensityVolumes[_7827]._spiralParameter.y;
                                  _7937 = __3__37__0__0__g_cloudDensityVolumes[_7827]._spiralParameter.z;
                                  _7938 = __3__37__0__0__g_cloudDensityVolumes[_7827]._spiralParameter.w;
                                  _7940 = __3__37__0__0__g_cloudDensityVolumes[_7827]._animationParameter.x;
                                  _7941 = __3__37__0__0__g_cloudDensityVolumes[_7827]._animationParameter.y;
                                  _7942 = __3__37__0__0__g_cloudDensityVolumes[_7827]._animationParameter.z;
                                  _7943 = __3__37__0__0__g_cloudDensityVolumes[_7827]._animationParameter.w;
                                  _7945 = __3__37__0__0__g_cloudDensityVolumes[_7827]._flowParameter.x;
                                  _7946 = __3__37__0__0__g_cloudDensityVolumes[_7827]._flowParameter.y;
                                  _7947 = __3__37__0__0__g_cloudDensityVolumes[_7827]._flowParameter.z;
                                  _7949 = __3__37__0__0__g_cloudDensityVolumes[_7827]._tornadoParameter.x;
                                  _7950 = __3__37__0__0__g_cloudDensityVolumes[_7827]._tornadoParameter.y;
                                  _7951 = __3__37__0__0__g_cloudDensityVolumes[_7827]._tornadoParameter.z;
                                  _7952 = __3__37__0__0__g_cloudDensityVolumes[_7827]._tornadoParameter.w;
                                  if (_7824) {
                                    _7996 = sqrt((_7861 * _7861) + (_7853 * _7853)) * 2.0f;
                                    _8000 = saturate(1.0f - (_7996 / max(_7931, 0.0001f)));  // [sem: expr_sat]
                                    _8001 = _time.x * _7943;
                                    _8002 = (_7927 == 1);
                                    _8003 = (_7927 == 2);
                                    if (_8002) {
                                      _8080 = exp2(log2(_8000) * max(_7938, 0.0001f));
                                      _8082 = max(_7937, 0.0001f);
                                      _8086 = _7857 / (((max(_7936, 0.0001f) - _8082) * _8080) + _8082);
                                      _8093 = (((_8000 * _8000) * _7930) * ((_7996 * _7932) + _7857)) - (_8000 * _8001);
                                      _8094 = sin(_8093);
                                      _8095 = cos(_8093);
                                      _8098 = (_8095 * _7853) - (_8094 * _7861);
                                      _8101 = (_8095 * _7861) + (_8094 * _7853);
                                      if (_8003) {
                                        _8103 = 0.0f;
                                        _8104 = 1.0f;
                                        _8105 = _8080;
                                        _8106 = _8000;
                                        _8107 = _8098;
                                        _8108 = _8086;
                                        _8109 = _8101;
                                        _8129 = _8104;
                                        _8130 = _8105;
                                        _8131 = _8106;
                                        _8132 = _8107;
                                        _8133 = _8108;
                                        _8134 = _8109;
                                        _8135 = max(_8103, ((_7863 * 2.0f) + -1.0f));
                                      } else {
                                        _8114 = _8080;
                                        _8115 = _8098;
                                        _8116 = _8086;
                                        _8117 = _8101;
                                        _8118 = _8115 * 2.0f;
                                        _8119 = _8116 * 2.0f;
                                        _8120 = _8117 * 2.0f;
                                        _8129 = 1.0f;
                                        _8130 = _8114;
                                        _8131 = _8000;
                                        _8132 = _8115;
                                        _8133 = _8116;
                                        _8134 = _8117;
                                        _8135 = (sqrt(((_8119 * _8119) + (_8118 * _8118)) + (_8120 * _8120)) + -1.0f);
                                      }
                                    } else {
                                      if (_8003) {
                                        _8007 = saturate(_7857 + 0.5f);  // [sem: expr_sat]
                                        _8013 = max(_7949, 0.0001f);
                                        _8016 = ((max(_7950, 0.0001f) - _8013) * exp2(log2(_8007) * max(_7951, 0.0001f))) + _8013;
                                        _8018 = atan(_7861 / _7853);
                                        _8021 = (_7853 < 0.0f);
                                        _8022 = (_7853 == 0.0f);
                                        _8023 = (_7861 >= 0.0f);
                                        _8024 = (_7861 < 0.0f);
                                        _8034 = max(((float)((uint)((uint)(_7928)))), 1.0f);
                                        _8035 = _8007 * _7932;
                                        _8046 = _8016 * _7925;
                                        _8048 = max((_8016 - _8046), 0.0f);
                                        _8049 = _7996 - _8048;
                                        _8050 = _8048 * (acos(min(max(cos(((((_8035 * -6.2831855f) - _8001) + select((_8022 && _8023), 1.5707964f, select((_8022 && _8024), -1.5707964f, select((_8021 && _8024), (_8018 + -3.1415927f), select((_8021 && _8023), (_8018 + 3.1415927f), _8018))))) * _8034) + _7935), -1.0f), 1.0f)) / _8034);
                                        _8055 = _7996 - _8016;
                                        _8064 = saturate(1.0f - (_7996 / _8016));  // [sem: expr_sat]
                                        _8067 = ((_8064 + _8035) * _7930) - _8001;
                                        _8068 = sin(_8067);
                                        _8069 = cos(_8067);
                                        _8103 = ((saturate(_7933) * (((-0.0f - _8055) - _8046) + sqrt((_8049 * _8049) + (_8050 * _8050)))) + _8055);
                                        _8104 = _8016;
                                        _8105 = 0.0f;
                                        _8106 = _8064;
                                        _8107 = ((_8069 * _7853) - (_8068 * _7861));
                                        _8108 = _7857;
                                        _8109 = ((_8069 * _7861) + (_8068 * _7853));
                                        _8129 = _8104;
                                        _8130 = _8105;
                                        _8131 = _8106;
                                        _8132 = _8107;
                                        _8133 = _8108;
                                        _8134 = _8109;
                                        _8135 = max(_8103, ((_7863 * 2.0f) + -1.0f));
                                      } else {
                                        _8114 = 0.0f;
                                        _8115 = _7853;
                                        _8116 = _7857;
                                        _8117 = _7861;
                                        _8118 = _8115 * 2.0f;
                                        _8119 = _8116 * 2.0f;
                                        _8120 = _8117 * 2.0f;
                                        _8129 = 1.0f;
                                        _8130 = _8114;
                                        _8131 = _8000;
                                        _8132 = _8115;
                                        _8133 = _8116;
                                        _8134 = _8117;
                                        _8135 = (sqrt(((_8119 * _8119) + (_8118 * _8118)) + (_8120 * _8120)) + -1.0f);
                                      }
                                    }
                                    if (_7918 > 0.0f) {
                                      _8138 = _time.x * _7941;
                                      _8142 = max(_7917, 0.0001f);
                                      _8160 = (_8135 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8138 * _7945) + _7919) + (_8142 * _8132)), (((_8138 * _7946) + _7920) + (_8142 * _8133)), (((_8138 * _7947) + _7924) + (_8142 * _8134))), 0.0f)).x) + -0.5f) * _7918));
                                    } else {
                                      _8160 = _8135;
                                    }
                                    if (_8002 && (_7933 > 0.0f)) {
                                      _8165 = atan(_7861 / _7853);
                                      _8168 = (_7853 < 0.0f);
                                      _8169 = (_7853 == 0.0f);
                                      _8170 = (_7861 >= 0.0f);
                                      _8171 = (_7861 < 0.0f);
                                      _8193 = (_8160 - (((_7933 * 0.5f) * _8131) * cos(((((_7996 * _7932) - _8001) + select((_8169 && _8170), 1.5707964f, select((_8169 && _8171), -1.5707964f, select((_8168 && _8171), (_8165 + -3.1415927f), select((_8168 && _8170), (_8165 + 3.1415927f), _8165))))) * max(((float)((uint)((uint)(_7928)))), 1.0f)) + _7935)));
                                    } else {
                                      _8193 = _8160;
                                    }
                                    if (_8003 && (_7952 > 0.0f)) {
                                      _8201 = max(_8193, ((_8129 * _7952) - _7996));
                                    } else {
                                      _8201 = _8193;
                                    }
                                    _8203 = max(_7915, 0.0001f);
                                    _8209 = saturate((((_7914 - (_8130 * _7940)) + _8201) + _8203) / (_8203 * 2.0f));  // [sem: expr_sat]
                                    _8214 = 1.0f - ((_8209 * _8209) * (3.0f - (_8209 * 2.0f)));
                                    if (!((_8214 >= 1.0f) || (((_7667 == 1) || (_7923 <= 0.0f)) || (_8214 <= 0.0f)))) {
                                      _8223 = _time.x * _7942;
                                      _8227 = max(_7922, 0.0001f);
                                      // [sem: expr_sat]
                                      _8251 = saturate(_8214 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8223 * _7945) + _7919) + (_8227 * _8132)), (((_8223 * _7946) + _7920) + (_8227 * _8133)), (((_8223 * _7947) + _7924) + (_8227 * _8134))), 0.0f)).x) * _7923) * saturate(1.0f - abs((_8214 * 2.0f) + -1.0f))));
                                    } else {
                                      _8251 = _8214;  // [sem: expr_sat]
                                    }
                                    _8256 = (((_7884 * _7913) * _8251) + _7826);
                                  } else {
                                    _7958 = (max(_7918, 0.0f) * 0.5f) + (max(_7915, 0.0001f) - _7914);
                                    if (_7927 == 1) {
                                      _7980 = (((_7958 + 1.001f) + max(_7940, 0.0f)) + (max(_7933, 0.0f) * 0.5f));
                                      _7981 = (1.0f / max(max(_7936, _7937), 0.0001f));
                                    } else {
                                      if (_7927 == 2) {
                                        _7980 = ((_7958 + 0.001f) + max(max(_7949, _7950), 0.0001f));
                                        _7981 = 0.0f;
                                      } else {
                                        _7980 = (_7958 + 1.001f);
                                        _7981 = 1.0f;
                                      }
                                    }
                                    _7982 = _7980 * 0.5f;
                                    _7983 = _7981 * _7857;
                                    if (_7982 > 0.0f) {
                                      if (dot(float3(_7853, _7983, _7861), float3(_7853, _7983, _7861)) < (_7982 * _7982)) {
                                        _7996 = sqrt((_7861 * _7861) + (_7853 * _7853)) * 2.0f;
                                        _8000 = saturate(1.0f - (_7996 / max(_7931, 0.0001f)));  // [sem: expr_sat]
                                        _8001 = _time.x * _7943;
                                        _8002 = (_7927 == 1);
                                        _8003 = (_7927 == 2);
                                        if (_8002) {
                                          _8080 = exp2(log2(_8000) * max(_7938, 0.0001f));
                                          _8082 = max(_7937, 0.0001f);
                                          _8086 = _7857 / (((max(_7936, 0.0001f) - _8082) * _8080) + _8082);
                                          _8093 = (((_8000 * _8000) * _7930) * ((_7996 * _7932) + _7857)) - (_8000 * _8001);
                                          _8094 = sin(_8093);
                                          _8095 = cos(_8093);
                                          _8098 = (_8095 * _7853) - (_8094 * _7861);
                                          _8101 = (_8095 * _7861) + (_8094 * _7853);
                                          if (_8003) {
                                            _8103 = 0.0f;
                                            _8104 = 1.0f;
                                            _8105 = _8080;
                                            _8106 = _8000;
                                            _8107 = _8098;
                                            _8108 = _8086;
                                            _8109 = _8101;
                                            _8129 = _8104;
                                            _8130 = _8105;
                                            _8131 = _8106;
                                            _8132 = _8107;
                                            _8133 = _8108;
                                            _8134 = _8109;
                                            _8135 = max(_8103, ((_7863 * 2.0f) + -1.0f));
                                          } else {
                                            _8114 = _8080;
                                            _8115 = _8098;
                                            _8116 = _8086;
                                            _8117 = _8101;
                                            _8118 = _8115 * 2.0f;
                                            _8119 = _8116 * 2.0f;
                                            _8120 = _8117 * 2.0f;
                                            _8129 = 1.0f;
                                            _8130 = _8114;
                                            _8131 = _8000;
                                            _8132 = _8115;
                                            _8133 = _8116;
                                            _8134 = _8117;
                                            _8135 = (sqrt(((_8119 * _8119) + (_8118 * _8118)) + (_8120 * _8120)) + -1.0f);
                                          }
                                        } else {
                                          if (_8003) {
                                            _8007 = saturate(_7857 + 0.5f);  // [sem: expr_sat]
                                            _8013 = max(_7949, 0.0001f);
                                            _8016 = ((max(_7950, 0.0001f) - _8013) * exp2(log2(_8007) * max(_7951, 0.0001f))) + _8013;
                                            _8018 = atan(_7861 / _7853);
                                            _8021 = (_7853 < 0.0f);
                                            _8022 = (_7853 == 0.0f);
                                            _8023 = (_7861 >= 0.0f);
                                            _8024 = (_7861 < 0.0f);
                                            _8034 = max(((float)((uint)((uint)(_7928)))), 1.0f);
                                            _8035 = _8007 * _7932;
                                            _8046 = _8016 * _7925;
                                            _8048 = max((_8016 - _8046), 0.0f);
                                            _8049 = _7996 - _8048;
                                            _8050 = _8048 * (acos(min(max(cos(((((_8035 * -6.2831855f) - _8001) + select((_8022 && _8023), 1.5707964f, select((_8022 && _8024), -1.5707964f, select((_8021 && _8024), (_8018 + -3.1415927f), select((_8021 && _8023), (_8018 + 3.1415927f), _8018))))) * _8034) + _7935), -1.0f), 1.0f)) / _8034);
                                            _8055 = _7996 - _8016;
                                            _8064 = saturate(1.0f - (_7996 / _8016));  // [sem: expr_sat]
                                            _8067 = ((_8064 + _8035) * _7930) - _8001;
                                            _8068 = sin(_8067);
                                            _8069 = cos(_8067);
                                            _8103 = ((saturate(_7933) * (((-0.0f - _8055) - _8046) + sqrt((_8049 * _8049) + (_8050 * _8050)))) + _8055);
                                            _8104 = _8016;
                                            _8105 = 0.0f;
                                            _8106 = _8064;
                                            _8107 = ((_8069 * _7853) - (_8068 * _7861));
                                            _8108 = _7857;
                                            _8109 = ((_8069 * _7861) + (_8068 * _7853));
                                            _8129 = _8104;
                                            _8130 = _8105;
                                            _8131 = _8106;
                                            _8132 = _8107;
                                            _8133 = _8108;
                                            _8134 = _8109;
                                            _8135 = max(_8103, ((_7863 * 2.0f) + -1.0f));
                                          } else {
                                            _8114 = 0.0f;
                                            _8115 = _7853;
                                            _8116 = _7857;
                                            _8117 = _7861;
                                            _8118 = _8115 * 2.0f;
                                            _8119 = _8116 * 2.0f;
                                            _8120 = _8117 * 2.0f;
                                            _8129 = 1.0f;
                                            _8130 = _8114;
                                            _8131 = _8000;
                                            _8132 = _8115;
                                            _8133 = _8116;
                                            _8134 = _8117;
                                            _8135 = (sqrt(((_8119 * _8119) + (_8118 * _8118)) + (_8120 * _8120)) + -1.0f);
                                          }
                                        }
                                        if (_7918 > 0.0f) {
                                          _8138 = _time.x * _7941;
                                          _8142 = max(_7917, 0.0001f);
                                          _8160 = (_8135 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8138 * _7945) + _7919) + (_8142 * _8132)), (((_8138 * _7946) + _7920) + (_8142 * _8133)), (((_8138 * _7947) + _7924) + (_8142 * _8134))), 0.0f)).x) + -0.5f) * _7918));
                                        } else {
                                          _8160 = _8135;
                                        }
                                        if (_8002 && (_7933 > 0.0f)) {
                                          _8165 = atan(_7861 / _7853);
                                          _8168 = (_7853 < 0.0f);
                                          _8169 = (_7853 == 0.0f);
                                          _8170 = (_7861 >= 0.0f);
                                          _8171 = (_7861 < 0.0f);
                                          _8193 = (_8160 - (((_7933 * 0.5f) * _8131) * cos(((((_7996 * _7932) - _8001) + select((_8169 && _8170), 1.5707964f, select((_8169 && _8171), -1.5707964f, select((_8168 && _8171), (_8165 + -3.1415927f), select((_8168 && _8170), (_8165 + 3.1415927f), _8165))))) * max(((float)((uint)((uint)(_7928)))), 1.0f)) + _7935)));
                                        } else {
                                          _8193 = _8160;
                                        }
                                        if (_8003 && (_7952 > 0.0f)) {
                                          _8201 = max(_8193, ((_8129 * _7952) - _7996));
                                        } else {
                                          _8201 = _8193;
                                        }
                                        _8203 = max(_7915, 0.0001f);
                                        // [sem: expr_sat]
                                        _8209 = saturate((((_7914 - (_8130 * _7940)) + _8201) + _8203) / (_8203 * 2.0f));
                                        _8214 = 1.0f - ((_8209 * _8209) * (3.0f - (_8209 * 2.0f)));
                                        if (!((_8214 >= 1.0f) || (((_7667 == 1) || (_7923 <= 0.0f)) || (_8214 <= 0.0f)))) {
                                          _8223 = _time.x * _7942;
                                          _8227 = max(_7922, 0.0001f);
                                          // [sem: expr_sat]
                                          _8251 = saturate(_8214 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8223 * _7945) + _7919) + (_8227 * _8132)), (((_8223 * _7946) + _7920) + (_8227 * _8133)), (((_8223 * _7947) + _7924) + (_8227 * _8134))), 0.0f)).x) * _7923) * saturate(1.0f - abs((_8214 * 2.0f) + -1.0f))));
                                        } else {
                                          _8251 = _8214;  // [sem: expr_sat]
                                        }
                                        _8256 = (((_7884 * _7913) * _8251) + _7826);
                                      } else {
                                        _8256 = _7826;
                                      }
                                    } else {
                                      _8256 = _7826;
                                    }
                                  }
                                } else {
                                  _8256 = _7826;
                                }
                              } else {
                                _8256 = _7826;
                              }
                            } else {
                              _8256 = _7826;
                            }
                          } else {
                            _8256 = _7826;
                          }
                          _8257 = (int)(_7827) + (int)(1);
                          if ((uint)_8257 < (uint)16) {
                            _7826 = _8256;
                            _7827 = _8257;
                            continue;
                          } else {
                            _8260 = _8256;
                          }
                        } else {
                          _8260 = _7826;
                        }
                        _8263 = saturate(_8260);  // [sem: _8260_sat]
                        break;
                      }
                    } else {
                      _8263 = 0.0f;  // [sem: _8260_sat]
                    }
                    _8266 = _5643 + -50.0f;
                    _8267 = _5641 - _viewPos.x;
                    _8268 = _8266 - _viewPos.z;
                    _8272 = sqrt((_8267 * _8267) + (_8268 * _8268));
                    _8277 = _cloudAltitude - (max(((_8272 * _8272) + -400000.0f), 0.0f) * 1e-06f);
                    _8284 = ((sqrt(((_8266 * _8266) + _5727) + _7689) - _earthRadius) - _8277) / _cloudThickness;
                    if (!((_8284 < 0.0f) || (_8284 > 1.0f))) {
                      _8308 = (((_cloudScrollMultiplier * 0.001f) * _cloudFlow) * _time.x) + _cloudSeed;
                      _8309 = _7669 - _8277;
                      _8325 = _7683 / _7686;
                      _8326 = _8325 * _7686;
                      _8328 = _8325 * _8308;
                      _8340 = saturate(max((_8272 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                      _8344 = (4.0f - (_8340 * 3.0f)) * (_cloudDetailScale * 0.001884f);
                      _8348 = _8326 * 4.355f;
                      _8365 = 1.0f - sqrt(saturate((1.0f - _8284) * 1.4285715f));
                      _8387 = ((((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_7683 * _5641) - (_8326 * _cloudScroll.x)), ((_8309 * _7683) - _8328), ((_7683 * _8266) - (_8326 * _cloudScroll.y))), 0.0f)).x)) * _cloudDetailRatio) * ((_8340 * 0.4f) + 0.1f)) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_8344 * _5641) - (_8348 * _cloudScroll.x)), ((_8344 * _8309) - (_8328 * 4.355f)), ((_8344 * _8266) - (_8348 * _cloudScroll.y))), 0.0f)).x)) * ((saturate(_8284 * 4.0f) * 0.8f) + 0.2f);
                      _8394 = (saturate(((saturate(saturate(((_7663.x + -1.5f) + (saturate((_cloudBaseDensity * 0.5f) + 0.175f) * 3.0f)) + ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_7686 * (_5641 - _cloudScroll.x)), ((_8309 * _7686) - _8308), (_7686 * (_8266 - _cloudScroll.y))), 0.0f)).x) + -0.5f) * ((_cloudBaseContrast * 10.0f) + 1.0f))) - max((_8365 * 0.5f), ((_8365 * _8365) * _8365))) * saturate(_8284 * 10.0f)) - _8387) / (1.0f - _8387)) * _cloudAlpha);
                    } else {
                      _8394 = 0.0f;
                    }
                    if (_7807) {
                      _8404 = saturate(((_8272 * (1.0f - _cloudNear)) / max(1e-05f, _cloudFadeRange)) + _cloudNear);  // [sem: expr_sat]
                    } else {
                      _8404 = 1.0f;  // [sem: expr_sat]
                    }
                    if (!_7821) {
                      _8408 = ((_cloudDensityVolumeInfo.y & 32) != 0);
                      _8410 = 0.0f;
                      _8411 = 0;
                      while(true) {
                        if ((uint)_8411 < (uint)_cloudDensityVolumeInfo.x) {
                          if (!((uint)(_8411 & 16) > (uint)15)) {
                            _8419 = __3__37__0__0__g_cloudDensityVolumes[_8411]._relativeWorldToLocal[0].x;
                            _8420 = __3__37__0__0__g_cloudDensityVolumes[_8411]._relativeWorldToLocal[1].x;
                            _8421 = __3__37__0__0__g_cloudDensityVolumes[_8411]._relativeWorldToLocal[2].x;
                            _8423 = __3__37__0__0__g_cloudDensityVolumes[_8411]._relativeWorldToLocal[0].y;
                            _8424 = __3__37__0__0__g_cloudDensityVolumes[_8411]._relativeWorldToLocal[1].y;
                            _8425 = __3__37__0__0__g_cloudDensityVolumes[_8411]._relativeWorldToLocal[2].y;
                            _8427 = __3__37__0__0__g_cloudDensityVolumes[_8411]._relativeWorldToLocal[0].z;
                            _8428 = __3__37__0__0__g_cloudDensityVolumes[_8411]._relativeWorldToLocal[1].z;
                            _8429 = __3__37__0__0__g_cloudDensityVolumes[_8411]._relativeWorldToLocal[2].z;
                            _8431 = __3__37__0__0__g_cloudDensityVolumes[_8411]._relativeWorldToLocal[0].w;
                            _8432 = __3__37__0__0__g_cloudDensityVolumes[_8411]._relativeWorldToLocal[1].w;
                            _8433 = __3__37__0__0__g_cloudDensityVolumes[_8411]._relativeWorldToLocal[2].w;
                            _8437 = mad(_8427, _8266, mad(_8423, _7669, (_8419 * _5641))) + _8431;
                            _8441 = mad(_8428, _8266, mad(_8424, _7669, (_8420 * _5641))) + _8432;
                            _8445 = mad(_8429, _8266, mad(_8425, _7669, (_8421 * _5641))) + _8433;
                            _8447 = abs(_8441);
                            _8453 = max((abs(_8437) + -0.5f), max((_8447 + -0.5f), (abs(_8445) + -0.5f)));
                            if (!(_8453 >= 0.0f)) {
                              _8457 = __3__37__0__0__g_cloudDensityVolumes[_8411]._shapeParameter.y;
                              _8460 = max((saturate(_8457) * 0.5f), 0.0001f);
                              _8463 = saturate((_8460 + _8453) / _8460);  // [sem: expr_sat]
                              _8468 = 1.0f - ((_8463 * _8463) * (3.0f - (_8463 * 2.0f)));
                              if (!(_8468 <= 0.0f)) {
                                if (!(_8408) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_8437 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_8441 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_8445 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_8411)) << 3))), 0))).x) > 0.5f)) {
                                  _8497 = __3__37__0__0__g_cloudDensityVolumes[_8411]._shapeParameter.x;
                                  _8498 = __3__37__0__0__g_cloudDensityVolumes[_8411]._shapeParameter.z;
                                  _8499 = __3__37__0__0__g_cloudDensityVolumes[_8411]._shapeParameter.w;
                                  _8501 = __3__37__0__0__g_cloudDensityVolumes[_8411]._macroNoiseParameter.x;
                                  _8502 = __3__37__0__0__g_cloudDensityVolumes[_8411]._macroNoiseParameter.y;
                                  _8503 = __3__37__0__0__g_cloudDensityVolumes[_8411]._macroNoiseParameter.z;
                                  _8504 = __3__37__0__0__g_cloudDensityVolumes[_8411]._macroNoiseParameter.w;
                                  _8506 = __3__37__0__0__g_cloudDensityVolumes[_8411]._detailNoiseParameter.x;
                                  _8507 = __3__37__0__0__g_cloudDensityVolumes[_8411]._detailNoiseParameter.y;
                                  _8508 = __3__37__0__0__g_cloudDensityVolumes[_8411]._detailNoiseParameter.z;
                                  _8509 = __3__37__0__0__g_cloudDensityVolumes[_8411]._detailNoiseParameter.w;
                                  _8511 = __3__37__0__0__g_cloudDensityVolumes[_8411]._modeParameter.x;
                                  _8512 = __3__37__0__0__g_cloudDensityVolumes[_8411]._modeParameter.y;
                                  _8514 = __3__37__0__0__g_cloudDensityVolumes[_8411]._vortexParameter.x;
                                  _8515 = __3__37__0__0__g_cloudDensityVolumes[_8411]._vortexParameter.y;
                                  _8516 = __3__37__0__0__g_cloudDensityVolumes[_8411]._vortexParameter.z;
                                  _8517 = __3__37__0__0__g_cloudDensityVolumes[_8411]._vortexParameter.w;
                                  _8519 = __3__37__0__0__g_cloudDensityVolumes[_8411]._spiralParameter.x;
                                  _8520 = __3__37__0__0__g_cloudDensityVolumes[_8411]._spiralParameter.y;
                                  _8521 = __3__37__0__0__g_cloudDensityVolumes[_8411]._spiralParameter.z;
                                  _8522 = __3__37__0__0__g_cloudDensityVolumes[_8411]._spiralParameter.w;
                                  _8524 = __3__37__0__0__g_cloudDensityVolumes[_8411]._animationParameter.x;
                                  _8525 = __3__37__0__0__g_cloudDensityVolumes[_8411]._animationParameter.y;
                                  _8526 = __3__37__0__0__g_cloudDensityVolumes[_8411]._animationParameter.z;
                                  _8527 = __3__37__0__0__g_cloudDensityVolumes[_8411]._animationParameter.w;
                                  _8529 = __3__37__0__0__g_cloudDensityVolumes[_8411]._flowParameter.x;
                                  _8530 = __3__37__0__0__g_cloudDensityVolumes[_8411]._flowParameter.y;
                                  _8531 = __3__37__0__0__g_cloudDensityVolumes[_8411]._flowParameter.z;
                                  _8533 = __3__37__0__0__g_cloudDensityVolumes[_8411]._tornadoParameter.x;
                                  _8534 = __3__37__0__0__g_cloudDensityVolumes[_8411]._tornadoParameter.y;
                                  _8535 = __3__37__0__0__g_cloudDensityVolumes[_8411]._tornadoParameter.z;
                                  _8536 = __3__37__0__0__g_cloudDensityVolumes[_8411]._tornadoParameter.w;
                                  if (_8408) {
                                    _8580 = sqrt((_8445 * _8445) + (_8437 * _8437)) * 2.0f;
                                    _8584 = saturate(1.0f - (_8580 / max(_8515, 0.0001f)));  // [sem: expr_sat]
                                    _8585 = _time.x * _8527;
                                    _8586 = (_8511 == 1);
                                    _8587 = (_8511 == 2);
                                    if (_8586) {
                                      _8664 = exp2(log2(_8584) * max(_8522, 0.0001f));
                                      _8666 = max(_8521, 0.0001f);
                                      _8670 = _8441 / (((max(_8520, 0.0001f) - _8666) * _8664) + _8666);
                                      _8677 = (((_8584 * _8584) * _8514) * ((_8580 * _8516) + _8441)) - (_8584 * _8585);
                                      _8678 = sin(_8677);
                                      _8679 = cos(_8677);
                                      _8682 = (_8679 * _8437) - (_8678 * _8445);
                                      _8685 = (_8679 * _8445) + (_8678 * _8437);
                                      if (_8587) {
                                        _8687 = 0.0f;
                                        _8688 = 1.0f;
                                        _8689 = _8664;
                                        _8690 = _8584;
                                        _8691 = _8682;
                                        _8692 = _8670;
                                        _8693 = _8685;
                                        _8713 = _8688;
                                        _8714 = _8689;
                                        _8715 = _8690;
                                        _8716 = _8691;
                                        _8717 = _8692;
                                        _8718 = _8693;
                                        _8719 = max(_8687, ((_8447 * 2.0f) + -1.0f));
                                      } else {
                                        _8698 = _8664;
                                        _8699 = _8682;
                                        _8700 = _8670;
                                        _8701 = _8685;
                                        _8702 = _8699 * 2.0f;
                                        _8703 = _8700 * 2.0f;
                                        _8704 = _8701 * 2.0f;
                                        _8713 = 1.0f;
                                        _8714 = _8698;
                                        _8715 = _8584;
                                        _8716 = _8699;
                                        _8717 = _8700;
                                        _8718 = _8701;
                                        _8719 = (sqrt(((_8703 * _8703) + (_8702 * _8702)) + (_8704 * _8704)) + -1.0f);
                                      }
                                    } else {
                                      if (_8587) {
                                        _8591 = saturate(_8441 + 0.5f);  // [sem: expr_sat]
                                        _8597 = max(_8533, 0.0001f);
                                        _8600 = ((max(_8534, 0.0001f) - _8597) * exp2(log2(_8591) * max(_8535, 0.0001f))) + _8597;
                                        _8602 = atan(_8445 / _8437);
                                        _8605 = (_8437 < 0.0f);
                                        _8606 = (_8437 == 0.0f);
                                        _8607 = (_8445 >= 0.0f);
                                        _8608 = (_8445 < 0.0f);
                                        _8618 = max(((float)((uint)((uint)(_8512)))), 1.0f);
                                        _8619 = _8591 * _8516;
                                        _8630 = _8600 * _8509;
                                        _8632 = max((_8600 - _8630), 0.0f);
                                        _8633 = _8580 - _8632;
                                        _8634 = _8632 * (acos(min(max(cos(((((_8619 * -6.2831855f) - _8585) + select((_8606 && _8607), 1.5707964f, select((_8606 && _8608), -1.5707964f, select((_8605 && _8608), (_8602 + -3.1415927f), select((_8605 && _8607), (_8602 + 3.1415927f), _8602))))) * _8618) + _8519), -1.0f), 1.0f)) / _8618);
                                        _8639 = _8580 - _8600;
                                        _8648 = saturate(1.0f - (_8580 / _8600));  // [sem: expr_sat]
                                        _8651 = ((_8648 + _8619) * _8514) - _8585;
                                        _8652 = sin(_8651);
                                        _8653 = cos(_8651);
                                        _8687 = ((saturate(_8517) * (((-0.0f - _8639) - _8630) + sqrt((_8633 * _8633) + (_8634 * _8634)))) + _8639);
                                        _8688 = _8600;
                                        _8689 = 0.0f;
                                        _8690 = _8648;
                                        _8691 = ((_8653 * _8437) - (_8652 * _8445));
                                        _8692 = _8441;
                                        _8693 = ((_8653 * _8445) + (_8652 * _8437));
                                        _8713 = _8688;
                                        _8714 = _8689;
                                        _8715 = _8690;
                                        _8716 = _8691;
                                        _8717 = _8692;
                                        _8718 = _8693;
                                        _8719 = max(_8687, ((_8447 * 2.0f) + -1.0f));
                                      } else {
                                        _8698 = 0.0f;
                                        _8699 = _8437;
                                        _8700 = _8441;
                                        _8701 = _8445;
                                        _8702 = _8699 * 2.0f;
                                        _8703 = _8700 * 2.0f;
                                        _8704 = _8701 * 2.0f;
                                        _8713 = 1.0f;
                                        _8714 = _8698;
                                        _8715 = _8584;
                                        _8716 = _8699;
                                        _8717 = _8700;
                                        _8718 = _8701;
                                        _8719 = (sqrt(((_8703 * _8703) + (_8702 * _8702)) + (_8704 * _8704)) + -1.0f);
                                      }
                                    }
                                    if (_8502 > 0.0f) {
                                      _8722 = _time.x * _8525;
                                      _8726 = max(_8501, 0.0001f);
                                      _8744 = (_8719 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8722 * _8529) + _8503) + (_8726 * _8716)), (((_8722 * _8530) + _8504) + (_8726 * _8717)), (((_8722 * _8531) + _8508) + (_8726 * _8718))), 0.0f)).x) + -0.5f) * _8502));
                                    } else {
                                      _8744 = _8719;
                                    }
                                    if (_8586 && (_8517 > 0.0f)) {
                                      _8749 = atan(_8445 / _8437);
                                      _8752 = (_8437 < 0.0f);
                                      _8753 = (_8437 == 0.0f);
                                      _8754 = (_8445 >= 0.0f);
                                      _8755 = (_8445 < 0.0f);
                                      _8777 = (_8744 - (((_8517 * 0.5f) * _8715) * cos(((((_8580 * _8516) - _8585) + select((_8753 && _8754), 1.5707964f, select((_8753 && _8755), -1.5707964f, select((_8752 && _8755), (_8749 + -3.1415927f), select((_8752 && _8754), (_8749 + 3.1415927f), _8749))))) * max(((float)((uint)((uint)(_8512)))), 1.0f)) + _8519)));
                                    } else {
                                      _8777 = _8744;
                                    }
                                    if (_8587 && (_8536 > 0.0f)) {
                                      _8785 = max(_8777, ((_8713 * _8536) - _8580));
                                    } else {
                                      _8785 = _8777;
                                    }
                                    _8787 = max(_8499, 0.0001f);
                                    _8793 = saturate((((_8498 - (_8714 * _8524)) + _8785) + _8787) / (_8787 * 2.0f));  // [sem: expr_sat]
                                    _8798 = 1.0f - ((_8793 * _8793) * (3.0f - (_8793 * 2.0f)));
                                    if (!((_8798 >= 1.0f) || (((_7667 == 1) || (_8507 <= 0.0f)) || (_8798 <= 0.0f)))) {
                                      _8807 = _time.x * _8526;
                                      _8811 = max(_8506, 0.0001f);
                                      // [sem: expr_sat]
                                      _8835 = saturate(_8798 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8807 * _8529) + _8503) + (_8811 * _8716)), (((_8807 * _8530) + _8504) + (_8811 * _8717)), (((_8807 * _8531) + _8508) + (_8811 * _8718))), 0.0f)).x) * _8507) * saturate(1.0f - abs((_8798 * 2.0f) + -1.0f))));
                                    } else {
                                      _8835 = _8798;  // [sem: expr_sat]
                                    }
                                    _8840 = (((_8468 * _8497) * _8835) + _8410);
                                  } else {
                                    _8542 = (max(_8502, 0.0f) * 0.5f) + (max(_8499, 0.0001f) - _8498);
                                    if (_8511 == 1) {
                                      _8564 = (((_8542 + 1.001f) + max(_8524, 0.0f)) + (max(_8517, 0.0f) * 0.5f));
                                      _8565 = (1.0f / max(max(_8520, _8521), 0.0001f));
                                    } else {
                                      if (_8511 == 2) {
                                        _8564 = ((_8542 + 0.001f) + max(max(_8533, _8534), 0.0001f));
                                        _8565 = 0.0f;
                                      } else {
                                        _8564 = (_8542 + 1.001f);
                                        _8565 = 1.0f;
                                      }
                                    }
                                    _8566 = _8564 * 0.5f;
                                    _8567 = _8565 * _8441;
                                    if (_8566 > 0.0f) {
                                      if (dot(float3(_8437, _8567, _8445), float3(_8437, _8567, _8445)) < (_8566 * _8566)) {
                                        _8580 = sqrt((_8445 * _8445) + (_8437 * _8437)) * 2.0f;
                                        _8584 = saturate(1.0f - (_8580 / max(_8515, 0.0001f)));  // [sem: expr_sat]
                                        _8585 = _time.x * _8527;
                                        _8586 = (_8511 == 1);
                                        _8587 = (_8511 == 2);
                                        if (_8586) {
                                          _8664 = exp2(log2(_8584) * max(_8522, 0.0001f));
                                          _8666 = max(_8521, 0.0001f);
                                          _8670 = _8441 / (((max(_8520, 0.0001f) - _8666) * _8664) + _8666);
                                          _8677 = (((_8584 * _8584) * _8514) * ((_8580 * _8516) + _8441)) - (_8584 * _8585);
                                          _8678 = sin(_8677);
                                          _8679 = cos(_8677);
                                          _8682 = (_8679 * _8437) - (_8678 * _8445);
                                          _8685 = (_8679 * _8445) + (_8678 * _8437);
                                          if (_8587) {
                                            _8687 = 0.0f;
                                            _8688 = 1.0f;
                                            _8689 = _8664;
                                            _8690 = _8584;
                                            _8691 = _8682;
                                            _8692 = _8670;
                                            _8693 = _8685;
                                            _8713 = _8688;
                                            _8714 = _8689;
                                            _8715 = _8690;
                                            _8716 = _8691;
                                            _8717 = _8692;
                                            _8718 = _8693;
                                            _8719 = max(_8687, ((_8447 * 2.0f) + -1.0f));
                                          } else {
                                            _8698 = _8664;
                                            _8699 = _8682;
                                            _8700 = _8670;
                                            _8701 = _8685;
                                            _8702 = _8699 * 2.0f;
                                            _8703 = _8700 * 2.0f;
                                            _8704 = _8701 * 2.0f;
                                            _8713 = 1.0f;
                                            _8714 = _8698;
                                            _8715 = _8584;
                                            _8716 = _8699;
                                            _8717 = _8700;
                                            _8718 = _8701;
                                            _8719 = (sqrt(((_8703 * _8703) + (_8702 * _8702)) + (_8704 * _8704)) + -1.0f);
                                          }
                                        } else {
                                          if (_8587) {
                                            _8591 = saturate(_8441 + 0.5f);  // [sem: expr_sat]
                                            _8597 = max(_8533, 0.0001f);
                                            _8600 = ((max(_8534, 0.0001f) - _8597) * exp2(log2(_8591) * max(_8535, 0.0001f))) + _8597;
                                            _8602 = atan(_8445 / _8437);
                                            _8605 = (_8437 < 0.0f);
                                            _8606 = (_8437 == 0.0f);
                                            _8607 = (_8445 >= 0.0f);
                                            _8608 = (_8445 < 0.0f);
                                            _8618 = max(((float)((uint)((uint)(_8512)))), 1.0f);
                                            _8619 = _8591 * _8516;
                                            _8630 = _8600 * _8509;
                                            _8632 = max((_8600 - _8630), 0.0f);
                                            _8633 = _8580 - _8632;
                                            _8634 = _8632 * (acos(min(max(cos(((((_8619 * -6.2831855f) - _8585) + select((_8606 && _8607), 1.5707964f, select((_8606 && _8608), -1.5707964f, select((_8605 && _8608), (_8602 + -3.1415927f), select((_8605 && _8607), (_8602 + 3.1415927f), _8602))))) * _8618) + _8519), -1.0f), 1.0f)) / _8618);
                                            _8639 = _8580 - _8600;
                                            _8648 = saturate(1.0f - (_8580 / _8600));  // [sem: expr_sat]
                                            _8651 = ((_8648 + _8619) * _8514) - _8585;
                                            _8652 = sin(_8651);
                                            _8653 = cos(_8651);
                                            _8687 = ((saturate(_8517) * (((-0.0f - _8639) - _8630) + sqrt((_8633 * _8633) + (_8634 * _8634)))) + _8639);
                                            _8688 = _8600;
                                            _8689 = 0.0f;
                                            _8690 = _8648;
                                            _8691 = ((_8653 * _8437) - (_8652 * _8445));
                                            _8692 = _8441;
                                            _8693 = ((_8653 * _8445) + (_8652 * _8437));
                                            _8713 = _8688;
                                            _8714 = _8689;
                                            _8715 = _8690;
                                            _8716 = _8691;
                                            _8717 = _8692;
                                            _8718 = _8693;
                                            _8719 = max(_8687, ((_8447 * 2.0f) + -1.0f));
                                          } else {
                                            _8698 = 0.0f;
                                            _8699 = _8437;
                                            _8700 = _8441;
                                            _8701 = _8445;
                                            _8702 = _8699 * 2.0f;
                                            _8703 = _8700 * 2.0f;
                                            _8704 = _8701 * 2.0f;
                                            _8713 = 1.0f;
                                            _8714 = _8698;
                                            _8715 = _8584;
                                            _8716 = _8699;
                                            _8717 = _8700;
                                            _8718 = _8701;
                                            _8719 = (sqrt(((_8703 * _8703) + (_8702 * _8702)) + (_8704 * _8704)) + -1.0f);
                                          }
                                        }
                                        if (_8502 > 0.0f) {
                                          _8722 = _time.x * _8525;
                                          _8726 = max(_8501, 0.0001f);
                                          _8744 = (_8719 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8722 * _8529) + _8503) + (_8726 * _8716)), (((_8722 * _8530) + _8504) + (_8726 * _8717)), (((_8722 * _8531) + _8508) + (_8726 * _8718))), 0.0f)).x) + -0.5f) * _8502));
                                        } else {
                                          _8744 = _8719;
                                        }
                                        if (_8586 && (_8517 > 0.0f)) {
                                          _8749 = atan(_8445 / _8437);
                                          _8752 = (_8437 < 0.0f);
                                          _8753 = (_8437 == 0.0f);
                                          _8754 = (_8445 >= 0.0f);
                                          _8755 = (_8445 < 0.0f);
                                          _8777 = (_8744 - (((_8517 * 0.5f) * _8715) * cos(((((_8580 * _8516) - _8585) + select((_8753 && _8754), 1.5707964f, select((_8753 && _8755), -1.5707964f, select((_8752 && _8755), (_8749 + -3.1415927f), select((_8752 && _8754), (_8749 + 3.1415927f), _8749))))) * max(((float)((uint)((uint)(_8512)))), 1.0f)) + _8519)));
                                        } else {
                                          _8777 = _8744;
                                        }
                                        if (_8587 && (_8536 > 0.0f)) {
                                          _8785 = max(_8777, ((_8713 * _8536) - _8580));
                                        } else {
                                          _8785 = _8777;
                                        }
                                        _8787 = max(_8499, 0.0001f);
                                        // [sem: expr_sat]
                                        _8793 = saturate((((_8498 - (_8714 * _8524)) + _8785) + _8787) / (_8787 * 2.0f));
                                        _8798 = 1.0f - ((_8793 * _8793) * (3.0f - (_8793 * 2.0f)));
                                        if (!((_8798 >= 1.0f) || (((_7667 == 1) || (_8507 <= 0.0f)) || (_8798 <= 0.0f)))) {
                                          _8807 = _time.x * _8526;
                                          _8811 = max(_8506, 0.0001f);
                                          // [sem: expr_sat]
                                          _8835 = saturate(_8798 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8807 * _8529) + _8503) + (_8811 * _8716)), (((_8807 * _8530) + _8504) + (_8811 * _8717)), (((_8807 * _8531) + _8508) + (_8811 * _8718))), 0.0f)).x) * _8507) * saturate(1.0f - abs((_8798 * 2.0f) + -1.0f))));
                                        } else {
                                          _8835 = _8798;  // [sem: expr_sat]
                                        }
                                        _8840 = (((_8468 * _8497) * _8835) + _8410);
                                      } else {
                                        _8840 = _8410;
                                      }
                                    } else {
                                      _8840 = _8410;
                                    }
                                  }
                                } else {
                                  _8840 = _8410;
                                }
                              } else {
                                _8840 = _8410;
                              }
                            } else {
                              _8840 = _8410;
                            }
                          } else {
                            _8840 = _8410;
                          }
                          _8841 = (int)(_8411) + (int)(1);
                          if ((uint)_8841 < (uint)16) {
                            _8410 = _8840;
                            _8411 = _8841;
                            continue;
                          } else {
                            _8844 = _8840;
                          }
                        } else {
                          _8844 = _8410;
                        }
                        _8847 = saturate(_8844);  // [sem: _8844_sat]
                        break;
                      }
                    } else {
                      _8847 = 0.0f;  // [sem: _8844_sat]
                    }
                    _8854 = max(_6597, (_distanceScale * _7633));
                    _8855 = ((_distanceScale * 20.0f) * (saturate(_8847 + (_8404 * _8394)) + saturate(_8263 + (_7817 * _7805))));
                    break;
                  }
                } else {
                  _6618 = 0.0f;
                  _6619 = 0.0f;
                  _6620 = 0;
                  while(true) {
                    if ((uint)_6620 < (uint)_6018) {
                      if (!((((int)((uint)(1) << _6620)) & _515) == 0)) {
                        _6629 = __3__37__0__0__g_cloudDensityVolumes[_6620]._relativeWorldToLocal[0].x;
                        _6630 = __3__37__0__0__g_cloudDensityVolumes[_6620]._relativeWorldToLocal[1].x;
                        _6631 = __3__37__0__0__g_cloudDensityVolumes[_6620]._relativeWorldToLocal[2].x;
                        _6633 = __3__37__0__0__g_cloudDensityVolumes[_6620]._relativeWorldToLocal[0].y;
                        _6634 = __3__37__0__0__g_cloudDensityVolumes[_6620]._relativeWorldToLocal[1].y;
                        _6635 = __3__37__0__0__g_cloudDensityVolumes[_6620]._relativeWorldToLocal[2].y;
                        _6637 = __3__37__0__0__g_cloudDensityVolumes[_6620]._relativeWorldToLocal[0].z;
                        _6638 = __3__37__0__0__g_cloudDensityVolumes[_6620]._relativeWorldToLocal[1].z;
                        _6639 = __3__37__0__0__g_cloudDensityVolumes[_6620]._relativeWorldToLocal[2].z;
                        _6641 = __3__37__0__0__g_cloudDensityVolumes[_6620]._relativeWorldToLocal[0].w;
                        _6642 = __3__37__0__0__g_cloudDensityVolumes[_6620]._relativeWorldToLocal[1].w;
                        _6643 = __3__37__0__0__g_cloudDensityVolumes[_6620]._relativeWorldToLocal[2].w;
                        _6647 = mad(_6637, _5643, mad(_6633, _5642, (_6629 * _5641))) + _6641;
                        _6651 = mad(_6638, _5643, mad(_6634, _5642, (_6630 * _5641))) + _6642;
                        _6655 = mad(_6639, _5643, mad(_6635, _5642, (_6631 * _5641))) + _6643;
                        if (!(((abs(_6647) >= 0.5f) || (abs(_6651) >= 0.5f)) || (abs(_6655) >= 0.5f))) {
                          // [sem: _3__36__0__0__g_texCloudDensityVolumeShadow_sampleLod]
                          _6679 = __3__36__0__0__g_texCloudDensityVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(min(max((_6647 + 0.5f), 0.03125f), 0.96875f), min(max((_6651 + 0.5f), 0.03125f), 0.96875f), ((min(max((_6655 + 0.5f), 0.03125f), 0.96875f) + ((float)((uint)((uint)(_6620))))) * 0.0625f)), 0.0f);
                          _6685 = max(_6618, _6679.x);
                          _6686 = max(_6619, _6679.y);
                        } else {
                          _6685 = _6618;
                          _6686 = _6619;
                        }
                      } else {
                        _6685 = _6618;
                        _6686 = _6619;
                      }
                      _6687 = (int)(_6620) + (int)(1);
                      if ((uint)_6687 < (uint)16) {
                        _6618 = _6685;
                        _6619 = _6686;
                        _6620 = _6687;
                        continue;
                      } else {
                        _6690 = _6685;
                        _6691 = _6686;
                      }
                    } else {
                      _6690 = _6618;
                      _6691 = _6619;
                    }
                    _6700 = max(_6578, 1e-20f);
                    _8854 = max(_6597, ((log2(max((1.0f - _6690), 0.0019607844f)) * -1.3862944f) / _6700));
                    _8855 = ((log2(max((1.0f - _6691), 0.0019607844f)) * -1.3862944f) / _6700);
                    break;
                  }
                }
              } else {
                _8854 = _6597;
                _8855 = _6601;
              }
            }
            _8856 = dot(float3(_5733, _5734, _5735), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z));
            _8860 = min(max(_5855, 16.0f), (_atmosphereThickness + -16.0f));
            _8868 = max(_8860, 0.0f);
            _8877 = (-0.0f - sqrt(((_earthRadius * 2.0f) + _8868) * _8868)) / (_earthRadius + _8868);
            if (_8856 > _8877) {
              _8900 = ((exp2(log2(saturate((_8856 - _8877) / (1.0f - _8877))) * 0.2f) * 0.4921875f) + 0.50390625f);
            } else {
              _8900 = ((exp2(log2(saturate((_8877 - _8856) / (_8877 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
            }
            _8902 = (exp2(log2(saturate((_8860 + -16.0f) / (_atmosphereThickness + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f;
            // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
            _8905 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_8902, _8900), 0.0f);
            _8908 = dot(float3(_5733, _5734, _5735), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z));
            if (_8908 > _8877) {
              _8931 = ((exp2(log2(saturate((_8908 - _8877) / (1.0f - _8877))) * 0.2f) * 0.4921875f) + 0.50390625f);
            } else {
              _8931 = ((exp2(log2(saturate((_8877 - _8908) / (_8877 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
            }
            // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
            _8932 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_8902, _8931), 0.0f);
            if (_5725 > 1e-06f) {
              _8944 = (_5725 / max(_5725, 1e-06f));
            } else {
              _8944 = 1.0f;
            }
            _8953 = ((_5865 + _5587) * 12.5f) + _5583;
            _8954 = ((_5866 + _5588) * 12.5f) + _5584;
            _8955 = ((_5725 + _5589) * 12.5f) + _5601;
            _8956 = ((_6527 + _5590) * 12.5f) + _5586;
            _8957 = _8956 + _8955;
            _8958 = _8905.x + _8953;
            _8965 = (float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 16) & 255)));
            _8968 = (float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 8) & 255)));
            _8970 = (float)((uint)((uint)(_rayleighScatteringColor & 255)));
            _8977 = _mieAerosolDensity * 2e-05f;
            _8978 = _8977 * (_mieAerosolAbsorption + 1.0f);
            _8988 = _cloudScatteringCoefficient / _distanceScale;
            _8989 = _8988 * (_8854 + _8957);
            // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
            // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
            _8990 = (_8965 * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_1);
            _8992 = _8989 + (_8978 * (_8905.y + _8954));
            _8994 = (_8968 * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_2);
            _8997 = (_8970 * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_3);
            // RenoDX: <<< [Patch: SkySpectralOzone]
            _9003 = exp2(((_8990 * _8958) + _8992) * -1.442695f);
            _9004 = exp2(((_8994 * _8958) + _8992) * -1.442695f);
            _9005 = exp2(((_8997 * _8958) + _8992) * -1.442695f);
            // RenoDX: >>> [Patch: DawnDuskCloudReddening] [Version: 1.13.00]
            // Description: Attenuates only the exact green and blue members of this native RGB transmittance triplet using the path-specific cloud optical depth; red is unchanged and the helper returns identity unless all feature gates are active.
            float _rndx_cloud_red_6_9005 = CloudReddeningFactor((_8854 + _8957), _dawnDuskFactor, false);
            _9004 *= _rndx_cloud_red_6_9005;
            _9005 *= _rndx_cloud_red_6_9005;
            // RenoDX: <<< [Patch: DawnDuskCloudReddening]
            _9018 = ((_9004 * 0.33951f) + (_9003 * 0.61312f)) + (_9005 * 0.04737f);
            _9019 = ((_9004 * 0.91636f) + (_9003 * 0.0702f)) + (_9005 * 0.01345f);
            _9020 = ((_9004 * 0.10958f) + (_9003 * 0.02062f)) + (_9005 * 0.8698f);
            _9021 = _9018 * _5866;
            _9022 = _9019 * _5866;
            _9023 = _9020 * _5866;
            _9024 = _8988 * _distanceScale;
            _9031 = exp2(log2(1.0f - exp2((_9024 * -14.42695f) * _5725)) * 1.25f);
            _9035 = 1.0f - exp2((_9024 * -288.539f) * _6527);
            _9036 = _9035 * _6527;
            _9040 = _230 * 0.059683103f;
            _9045 = _miePhaseConst * _miePhaseConst;
            _9051 = _9045 + 1.0f;
            _9058 = (((1.0f - _9045) * 3.0f) / ((_9045 + 2.0f) * 2.0f)) * 0.07957747f;
            // RenoDX: >>> [Patch: DawnDuskImprovements] [Version: 1.13.00]
            // Description: Companion copies of the sun Henyey-Greenstein phase terms computed with the
            //              dawn/dusk-boosted g (see the [Patch: DawnDuskImprovements] setup block near
            //              the top of main): the sun in-scatter path consumes the boosted phase for a
            //              stronger forward-scatter lobe around the low sun, while the moon HG (_9230)
            //              keeps the vanilla _9051/_9058. When Dawn/Dusk Improvements is Off (or the
            //              sun is outside the dawn/dusk window) _boostedMieG equals the vanilla
            //              _miePhaseConst, so the boosted result is bit-identical to the vanilla term
            //              it mirrors.
            // [DAWN_DUSK] Sun HG uses boosted g - moon HG (_9230) still uses vanilla _9051/_9058
            [branch]
            if (DAWN_DUSK_IMPROVEMENTS == 1.f) {
              float _9045b = _boostedMieG * _boostedMieG;
              float _9051b = _9045b + 1.0f;
              float _9058b = (((1.0f - _9045b) * 3.0f) / ((_9045b + 2.0f) * 2.0f)) * 0.07957746833562851f;
              _9064 = (_9058b * _8977) * (_230 / exp2(log2(_9051b - (_boostedMieG * _232)) * 1.5f));
            } else {
              _9064 = (_9058 * _8977) * (_230 / exp2(log2(_9051 - (_miePhaseConst * _232)) * 1.5f));
            }
            // RenoDX: <<< [Patch: DawnDuskImprovements]
            _9073 = _9031 * ((_240 * 64.0f) * _5725);
            _9080 = _258 * 2.0f;
            _9081 = (_9036 * _9018) * _volumeFogScatterColor.x;
            _9083 = (_9036 * _9019) * _volumeFogScatterColor.y;
            _9085 = (_9036 * _9020) * _volumeFogScatterColor.z;
            _9093 = _mieAerosolDensity * 0.00049999997f;
            _9097 = _258 * 50.0f;
            _9118 = (_8988 * (_8855 + _8957)) + (_8978 * _8954);
            _9127 = exp2(((_8990 * _8953) + _9118) * -1.442695f);
            _9128 = exp2(((_8994 * _8953) + _9118) * -1.442695f);
            _9129 = exp2(((_8997 * _8953) + _9118) * -1.442695f);
            // RenoDX: >>> [Patch: DawnDuskCloudReddening] [Version: 1.13.00]
            // Description: Attenuates only the exact green and blue members of this native RGB transmittance triplet using the path-specific cloud optical depth; red is unchanged and the helper returns identity unless all feature gates are active.
            float _rndx_cloud_red_7_9129 = CloudReddeningFactor((_8855 + _8957), _dawnDuskFactor, false);
            _9128 *= _rndx_cloud_red_7_9129;
            _9129 *= _rndx_cloud_red_7_9129;
            // RenoDX: <<< [Patch: DawnDuskCloudReddening]
            _9142 = ((_9128 * 0.33951f) + (_9127 * 0.61312f)) + (_9129 * 0.04737f);
            _9143 = ((_9128 * 0.91636f) + (_9127 * 0.0702f)) + (_9129 * 0.01345f);
            _9144 = ((_9128 * 0.10958f) + (_9127 * 0.02062f)) + (_9129 * 0.8698f);
            _9148 = _5866 * _8977;
            _9153 = _8988 * (_6527 + _5725);
            _9158 = _9142 * ((_mieScatterColor.x * _9148) + (_9153 * _8944));
            _9164 = _5865 * 4.901961e-06f;
            _9165 = _9164 * _8965;
            _9169 = _9143 * ((_mieScatterColor.y * _9148) + (_9153 * _8944));
            _9175 = _9164 * _8968;
            _9179 = _9144 * ((_mieScatterColor.z * _9148) + (_9153 * _8944));
            _9185 = _9164 * _8970;
            _9188 = _8932.x + _8953;
            _9192 = _8989 + (_8978 * (_8932.y + _8954));
            _9201 = exp2(((_8990 * _9188) + _9192) * -1.442695f);
            _9202 = exp2(((_8994 * _9188) + _9192) * -1.442695f);
            _9203 = exp2(((_8997 * _9188) + _9192) * -1.442695f);
            // RenoDX: >>> [Patch: DawnDuskCloudReddening] [Version: 1.13.00]
            // Description: Attenuates only the exact green and blue members of this native RGB transmittance triplet using the path-specific cloud optical depth; red is unchanged and the helper returns identity unless all feature gates are active.
            float _rndx_cloud_red_8_9203 = CloudReddeningFactor((_8854 + _8957), _dawnDuskFactor, false);
            _9202 *= _rndx_cloud_red_8_9203;
            _9203 *= _rndx_cloud_red_8_9203;
            // RenoDX: <<< [Patch: DawnDuskCloudReddening]
            _9216 = ((_9202 * 0.33951f) + (_9201 * 0.61312f)) + (_9203 * 0.04737f);
            _9217 = ((_9202 * 0.91636f) + (_9201 * 0.0702f)) + (_9203 * 0.01345f);
            _9218 = ((_9202 * 0.10958f) + (_9201 * 0.02062f)) + (_9203 * 0.8698f);
            _9219 = _284 * 0.059683103f;
            _9230 = (_9148 * _9058) * (_284 / exp2(log2(_9051 - (_miePhaseConst * _285)) * 1.5f));
            _9236 = _9031 * ((_292 * 64.0f) * _5725);
            _9242 = ((_300 * 2.0f) * _6527) * _9035;
            // RenoDX: >>> [Patch: SkySpectralRayleigh] [Version: 1.16.00]
            // Description: Converts the Rayleigh in-scatter of this region's ray-march step with the
            //              spectral matrix instead of the vanilla RGB matrix, for the moon cluster
            //              (_9286/_9287/_9288) and the sun cluster (_9289/_9290/_9291) alike. In each
            //              cluster the Rayleigh sub-term is the one carrying a beta channel: the
            //              density carrier _9164 times the packed beta _8965/_8968/_8970, applied to
            //              a body+view transmittance times the body's Rayleigh phase (_9219 moon,
            //              _9040 sun) plus a view-only transmittance times that body's multi-scatter
            //              gather (_5844..5846 moon, _5841..5843 sun). Both halves are per-wavelength
            //              radiance, so each becomes a SKY_RAY_INSCATTER over the raw transmittance
            //              triple with the carrier passed through as the phase argument, which keeps
            //              the native scale exactly. The gather scalar stays factored onto the output
            //              row, matching the shipped pattern. Every other sub-term here is volume
            //              fog, cloud or Mie and carries no beta, so it keeps the vanilla matrix, and
            //              each disabled branch is the complete native expression.
            _9286 = (((SKY_SCATTERING ? (SKY_RAY_INSCATTER(0, _9201, _9202, _9203, _8965, _8968, _8970, _9219 * _9164) + (_5844 * SKY_RAY_INSCATTER(0, _9127, _9128, _9129, _8965, _8968, _8970, _9164))) : (_9165 * ((_9216 * _9219) + (_9142 * _5844)))) + _5577) + (((((_9230 * _mieScatterColor.x) + ((_9242 + (_9236 * _8944)) * _8988)) * _9216) + (_9158 * _5844)) * 25.0f));
            _9287 = (((SKY_SCATTERING ? (SKY_RAY_INSCATTER(1, _9201, _9202, _9203, _8965, _8968, _8970, _9219 * _9164) + (_5845 * SKY_RAY_INSCATTER(1, _9127, _9128, _9129, _8965, _8968, _8970, _9164))) : (_9175 * ((_9217 * _9219) + (_9143 * _5845)))) + _5578) + (((((_9230 * _mieScatterColor.y) + ((_9242 + (_9236 * _8944)) * _8988)) * _9217) + (_9169 * _5845)) * 25.0f));
            _9288 = (((SKY_SCATTERING ? (SKY_RAY_INSCATTER(2, _9201, _9202, _9203, _8965, _8968, _8970, _9219 * _9164) + (_5846 * SKY_RAY_INSCATTER(2, _9127, _9128, _9129, _8965, _8968, _8970, _9164))) : (_9185 * ((_9218 * _9219) + (_9144 * _5846)))) + _5579) + (((((_9230 * _mieScatterColor.z) + ((_9242 + (_9236 * _8944)) * _8988)) * _9218) + (_9179 * _5846)) * 25.0f));
            _9289 = ((((_precomputedAmbients[48].x) * ((_9021 * _9093) + (_9081 * _9097))) + _5580) + (((SKY_SCATTERING ? ((_5841 * SKY_RAY_INSCATTER(0, _9127, _9128, _9129, _8965, _8968, _8970, _9164)) + SKY_RAY_INSCATTER(0, _9003, _9004, _9005, _8965, _8968, _8970, _9040 * _9164)) : (_9165 * ((_9142 * _5841) + (_9018 * _9040)))) + (((((_9064 * _9021) * _mieScatterColor.x) + ((((_9073 * _8944) * _9018) + (_9081 * _9080)) * _8988)) + (_9158 * _5841)) * 25.0f)) * _215));
            _9290 = ((((_precomputedAmbients[48].y) * ((_9022 * _9093) + (_9083 * _9097))) + _5581) + (((SKY_SCATTERING ? ((_5842 * SKY_RAY_INSCATTER(1, _9127, _9128, _9129, _8965, _8968, _8970, _9164)) + SKY_RAY_INSCATTER(1, _9003, _9004, _9005, _8965, _8968, _8970, _9040 * _9164)) : (_9175 * ((_9143 * _5842) + (_9019 * _9040)))) + (((((_9064 * _9022) * _mieScatterColor.y) + ((((_9073 * _8944) * _9019) + (_9083 * _9080)) * _8988)) + (_9169 * _5842)) * 25.0f)) * _215));
            _9291 = ((((_precomputedAmbients[48].z) * ((_9023 * _9093) + (_9085 * _9097))) + _5582) + (((SKY_SCATTERING ? ((_5843 * SKY_RAY_INSCATTER(2, _9127, _9128, _9129, _8965, _8968, _8970, _9164)) + SKY_RAY_INSCATTER(2, _9003, _9004, _9005, _8965, _8968, _8970, _9040 * _9164)) : (_9185 * ((_9144 * _5843) + (_9020 * _9040)))) + (((((_9064 * _9023) * _mieScatterColor.z) + ((((_9073 * _8944) * _9020) + (_9085 * _9080)) * _8988)) + (_9179 * _5843)) * 25.0f)) * _215));
            // RenoDX: <<< [Patch: SkySpectralRayleigh]
            _9292 = _8953;
            _9293 = _8954;
            _9294 = _8955;
            _9295 = _8956;
            _9296 = _699;
            _9297 = _700;
            _9298 = _701;
            _9299 = _687;
          } else {
            _9286 = _5577;
            _9287 = _5578;
            _9288 = _5579;
            _9289 = _5580;
            _9290 = _5581;
            _9291 = _5582;
            _9292 = _5583;
            _9293 = _5584;
            _9294 = _5601;
            _9295 = _5586;
            _9296 = _699;
            _9297 = _700;
            _9298 = _701;
            _9299 = _687;
          }
          _9884 = _9299;
          _9885 = _9292;
          _9886 = _9293;
          _9887 = _9294;
          _9888 = _9295;
          _9889 = _9289;
          _9890 = _9290;
          _9891 = _9291;
          _9892 = _9286;
          _9893 = _9287;
          _9894 = _9288;
          _9895 = 1.0f;
          _9896 = 1.0f;
          _9897 = 1.0f;
          _9898 = 0.0f;
          _9899 = 0.0f;
          _9900 = 0.0f;
          _9901 = 0.0f;
          _9902 = 0.0f;
          _9903 = 0.0f;
        } else {
          _9301 = _687;
          _9302 = _699;
          _9303 = _700;
          _9304 = _701;
          _9305 = _5583;
          _9306 = _5584;
          _9307 = _5601;
          _9308 = _5586;
          _9309 = _5580;
          _9310 = _5581;
          _9311 = _5582;
          _9312 = _5577;
          _9313 = _5578;
          _9314 = _5579;
          if (_303 < _131) {
            _9320 = _viewPos.x + (_132 * _131);
            _9321 = _viewPos.y + (_133 * _131);
            _9322 = _viewPos.z + (_134 * _131);
            _9329 = _earthRadius + _9303;
            _9335 = sqrt(((_9304 * _9304) + (_9302 * _9302)) + (_9329 * _9329));
            _9336 = _9302 / _9335;
            _9337 = _9329 / _9335;
            _9338 = _9304 / _9335;
            _9341 = dot(float3(_9336, _9337, _9338), float3(_132, _133, _134));
            _9343 = dot(float3(_132, _133, _134), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z));
            _9346 = _atmosphereThickness + -16.0f;
            _9348 = min(max(max((_9335 - _earthRadius), 0.01f), 16.0f), _9346);
            _9350 = _atmosphereThickness + -32.0f;
            _9356 = max(_9348, 0.0f);
            _9357 = _earthRadius * 2.0f;
            _9363 = (-0.0f - sqrt((_9356 + _9357) * _9356)) / (_9356 + _earthRadius);
            _9364 = (_9341 > _9363);
            if (_9364) {
              _9386 = ((exp2(log2(saturate((_9341 - _9363) / (1.0f - _9363))) * 0.2f) * 0.4921875f) + 0.50390625f);
            } else {
              _9386 = ((exp2(log2(saturate((_9363 - _9341) / (_9363 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
            }
            _9388 = (exp2(log2(saturate((_9348 + -16.0f) / _9350)) * 0.5f) * 0.96875f) + 0.015625f;
            _9393 = (1.0f - exp2(-1.1541561f - (dot(float3(_9336, _9337, _9338), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z)) * 4.039546f))) * 1.0280913f;
            // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
            _9396 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9388, _9386, _9393), 0.0f);
            // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
            _9401 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9388, _9386, _9393), 0.0f);
            _9408 = (_9343 * _9343) + 1.0f;
            _9409 = _9408 * 0.059683103f;
            _9413 = _miePhaseConst * _miePhaseConst;
            _9419 = _9413 + 1.0f;
            _9420 = _miePhaseConst * 2.0f;
            _9427 = (((1.0f - _9413) * 3.0f) / ((_9413 + 2.0f) * 2.0f)) * 0.07957747f;
            // RenoDX: >>> [Patch: DawnDuskImprovements] [Version: 1.13.00]
            // Description: Uses the boosted Mie-g formula only inside the explicit Dawn/Dusk gate and executes the exact clean native assignment in the Off branch.
            [branch]
            if (DAWN_DUSK_IMPROVEMENTS == 1.f) {
              float _rndx_mie_g2_9428 = _boostedMieG * _boostedMieG;
              float _rndx_mie_g2p1_9428 = _rndx_mie_g2_9428 + 1.0f;
              float _rndx_mie_g2x_9428 = _boostedMieG * 2.0f;
              float _rndx_mie_norm_9428 = (((1.0f - _rndx_mie_g2_9428) * 3.0f) / ((_rndx_mie_g2_9428 + 2.0f) * 2.0f)) * 0.07957747f;
              _9428 = (_9408 / exp2(log2(_rndx_mie_g2p1_9428 - (_rndx_mie_g2x_9428 * _9343)) * 1.5f)) * _rndx_mie_norm_9428;
            } else {
              _9428 = (_9408 / exp2(log2(_9419 - (_9420 * _9343)) * 1.5f)) * _9427;
            }
            // RenoDX: <<< [Patch: DawnDuskImprovements]
            // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
            _9433 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9388, _9386, _9393), 0.0f);
            // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
            _9438 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9388, _9386, _9393), 0.0f);
            _9442 = _earthRadius + _9321;
            _9448 = sqrt(((_9322 * _9322) + (_9320 * _9320)) + (_9442 * _9442));
            _9449 = _9320 / _9448;
            _9450 = _9442 / _9448;
            _9451 = _9322 / _9448;
            _9454 = dot(float3(_9449, _9450, _9451), float3(_132, _133, _134));
            _9457 = min(max(max((_9448 - _earthRadius), 0.01f), 16.0f), _9346);
            _9464 = max(_9457, 0.0f);
            _9470 = (-0.0f - sqrt((_9464 + _9357) * _9464)) / (_9464 + _earthRadius);
            _9471 = (_9454 > _9470);
            if (_9471) {
              _9493 = ((exp2(log2(saturate((_9454 - _9470) / (1.0f - _9470))) * 0.2f) * 0.4921875f) + 0.50390625f);
            } else {
              _9493 = ((exp2(log2(saturate((_9470 - _9454) / (_9470 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
            }
            _9495 = (exp2(log2(saturate((_9457 + -16.0f) / _9350)) * 0.5f) * 0.96875f) + 0.015625f;
            _9500 = (1.0f - exp2(-1.1541561f - (dot(float3(_9449, _9450, _9451), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z)) * 4.039546f))) * 1.0280913f;
            // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
            _9501 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9495, _9493, _9500), 0.0f);
            // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
            _9505 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9495, _9493, _9500), 0.0f);
            // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
            _9515 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9495, _9493, _9500), 0.0f);
            // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
            _9519 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9495, _9493, _9500), 0.0f);
            _9532 = dot(float3(_9302, _9329, _9304), float3(_132, _133, _134));
            _9533 = _9532 / _9335;
            _9534 = _9302 - _9320;
            _9535 = _9303 - _9321;
            _9536 = _9304 - _9322;
            _9542 = sqrt(((_9535 * _9535) + (_9534 * _9534)) + (_9536 * _9536));
            _9549 = sqrt((0.5f / _rayleighScaledHeight) * _9335);
            _9550 = sqrt((0.5f / _mieScaledHeight) * _9335);
            _9552 = (_9542 + _9532) / _9335;
            _9553 = _9549 * _9533;
            _9554 = _9552 * _9549;
            _9555 = _9550 * _9533;
            _9556 = _9552 * _9550;
            _9577 = (float)((int)((int)((int)(uint)((int)(_9553 > 0.0f))) - (int)((int)(uint)((int)(_9553 < 0.0f)))));
            _9578 = (float)((int)((int)((int)(uint)((int)(_9554 > 0.0f))) - (int)((int)(uint)((int)(_9554 < 0.0f)))));
            _9579 = (float)((int)((int)((int)(uint)((int)(_9555 > 0.0f))) - (int)((int)(uint)((int)(_9555 < 0.0f)))));
            _9580 = (float)((int)((int)((int)(uint)((int)(_9556 > 0.0f))) - (int)((int)(uint)((int)(_9556 < 0.0f)))));
            _9581 = _9553 * _9553;
            _9582 = _9555 * _9555;
            _9583 = (_9578 > _9577);
            if (_9583) {
              _9588 = exp2(_9581 * 1.442695f);
            } else {
              _9588 = 0.0f;
            }
            _9589 = (_9580 > _9579);
            if (_9589) {
              _9594 = exp2(_9582 * 1.442695f);
            } else {
              _9594 = 0.0f;
            }
            _9625 = -0.0f - _9542;
            _9631 = ((_9542 / (_9335 * 2.0f)) + _9533) * 1.442695f;
            _9638 = _9335 * 6.2831f;
            _9643 = _earthRadius - _9335;
            _9650 = exp2((_9643 / _rayleighScaledHeight) * 1.442695f) * sqrt(_rayleighScaledHeight * _9638);
            _9651 = dot(float2((_9577 / (sqrt((_9581 * 1.52f) + 4.0f) + (abs(_9553) * 2.3193f))), (exp2(_9631 * (_9625 / _rayleighScaledHeight)) * (_9578 / (sqrt(((_9554 * _9554) * 1.52f) + 4.0f) + (abs(_9554) * 2.3193f))))), float2(1.0f, -1.0f));
            _9652 = dot(float2((_9579 / (sqrt((_9582 * 1.52f) + 4.0f) + (abs(_9555) * 2.3193f))), (exp2(_9631 * (_9625 / _mieScaledHeight)) * (_9580 / (sqrt(((_9556 * _9556) * 1.52f) + 4.0f) + (abs(_9556) * 2.3193f))))), float2(1.0f, -1.0f));
            _9655 = (_9651 + _9588) * _9650;
            _9675 = ((_mieAerosolAbsorption + 1.0f) * _mieAerosolDensity) * ((sqrt(_mieScaledHeight * _9638) * 2e-05f) * exp2((_9643 / _mieScaledHeight) * 1.442695f));
            _9676 = _9675 * (_9652 + _9594);
            // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
            // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
            _9682 = (((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 16) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_1);
            _9685 = (((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 8) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_2);
            _9688 = (((float)((uint)((uint)(_rayleighScatteringColor & 255)))) * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_3);
            // RenoDX: <<< [Patch: SkySpectralOzone]
            _9694 = exp2(((_9682 * _9655) + _9676) * -1.442695f);
            _9695 = exp2(((_9685 * _9655) + _9676) * -1.442695f);
            _9696 = exp2(((_9688 * _9655) + _9676) * -1.442695f);
            _9720 = dot(float3(_132, _133, _134), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z));
            if (_9364) {
              _9742 = ((exp2(log2(saturate((_9341 - _9363) / (1.0f - _9363))) * 0.2f) * 0.4921875f) + 0.50390625f);
            } else {
              _9742 = ((exp2(log2(saturate((_9363 - _9341) / (_9363 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
            }
            _9747 = (1.0f - exp2(-1.1541561f - (dot(float3(_9336, _9337, _9338), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z)) * 4.039546f))) * 1.0280913f;
            // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
            _9748 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9388, _9742, _9747), 0.0f);
            // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
            _9752 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9388, _9742, _9747), 0.0f);
            _9757 = (_9720 * _9720) + 1.0f;
            _9758 = _9757 * 0.059683103f;
            _9768 = (_9757 / exp2(log2(_9419 - (_9420 * _9720)) * 1.5f)) * _9427;
            // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
            _9772 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9388, _9742, _9747), 0.0f);
            // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
            _9776 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9388, _9742, _9747), 0.0f);
            if (_9471) {
              _9802 = ((exp2(log2(saturate((_9454 - _9470) / (1.0f - _9470))) * 0.2f) * 0.4921875f) + 0.50390625f);
            } else {
              _9802 = ((exp2(log2(saturate((_9470 - _9454) / (_9470 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
            }
            _9807 = (1.0f - exp2(-1.1541561f - (dot(float3(_9449, _9450, _9451), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z)) * 4.039546f))) * 1.0280913f;
            // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
            _9808 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9495, _9802, _9807), 0.0f);
            // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
            _9812 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9495, _9802, _9807), 0.0f);
            // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
            _9822 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9495, _9802, _9807), 0.0f);
            // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
            _9826 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9495, _9802, _9807), 0.0f);
            if (_9583) {
              _9843 = exp2(_9581 * 1.442695f);
            } else {
              _9843 = 0.0f;
            }
            if (_9589) {
              _9848 = exp2(_9582 * 1.442695f);
            } else {
              _9848 = 0.0f;
            }
            _9851 = (_9843 + _9651) * _9650;
            _9852 = _9675 * (_9848 + _9652);
            _9884 = _9301;
            _9885 = _9305;
            _9886 = _9306;
            _9887 = _9307;
            _9888 = _9308;
            _9889 = _9309;
            _9890 = _9310;
            _9891 = _9311;
            _9892 = _9312;
            _9893 = _9313;
            _9894 = _9314;
            _9895 = _9694;
            _9896 = _9695;
            _9897 = _9696;
            _9898 = max(0.0f, (((((_9428 * _9401.x) + (_9396.x * _9409)) + _9433.x) + _9438.x) - (_9694 * ((((_9505.x * _9428) + (_9501.x * _9409)) + _9515.x) + _9519.x))));
            _9899 = max(0.0f, (((((_9428 * _9401.y) + (_9396.y * _9409)) + _9433.y) + _9438.y) - (_9695 * ((((_9505.y * _9428) + (_9501.y * _9409)) + _9515.y) + _9519.y))));
            _9900 = max(0.0f, (((((_9428 * _9401.z) + (_9396.z * _9409)) + _9433.z) + _9438.z) - (_9696 * ((((_9505.z * _9428) + (_9501.z * _9409)) + _9515.z) + _9519.z))));
            _9901 = max(0.0f, (((((_9768 * _9752.x) + (_9748.x * _9758)) + _9772.x) + _9776.x) - (exp2((_9852 + (_9851 * _9682)) * -1.442695f) * ((((_9812.x * _9768) + (_9808.x * _9758)) + _9822.x) + _9826.x))));
            _9902 = max(0.0f, (((((_9768 * _9752.y) + (_9748.y * _9758)) + _9772.y) + _9776.y) - (exp2((_9852 + (_9851 * _9685)) * -1.442695f) * ((((_9812.y * _9768) + (_9808.y * _9758)) + _9822.y) + _9826.y))));
            _9903 = max(0.0f, (((((_9768 * _9752.z) + (_9748.z * _9758)) + _9772.z) + _9776.z) - (exp2((_9852 + (_9851 * _9688)) * -1.442695f) * ((((_9812.z * _9768) + (_9808.z * _9758)) + _9822.z) + _9826.z))));
          } else {
            _9884 = _9301;
            _9885 = _9305;
            _9886 = _9306;
            _9887 = _9307;
            _9888 = _9308;
            _9889 = _9309;
            _9890 = _9310;
            _9891 = _9311;
            _9892 = _9312;
            _9893 = _9313;
            _9894 = _9314;
            _9895 = 1.0f;
            _9896 = 1.0f;
            _9897 = 1.0f;
            _9898 = 0.0f;
            _9899 = 0.0f;
            _9900 = 0.0f;
            _9901 = 0.0f;
            _9902 = 0.0f;
            _9903 = 0.0f;
          }
        }
        break;
      }
    } else {
      _9286 = 0.0f;
      _9287 = 0.0f;
      _9288 = 0.0f;
      _9289 = 0.0f;
      _9290 = 0.0f;
      _9291 = 0.0f;
      _9292 = 0.0f;
      _9293 = 0.0f;
      _9294 = 0.0f;
      _9295 = 0.0f;
      _9296 = _viewPos.x;
      _9297 = _viewPos.y;
      _9298 = _viewPos.z;
      _9299 = 0.0f;
      if (!_148) {
        _9301 = _9299;
        _9302 = _9296;
        _9303 = _9297;
        _9304 = _9298;
        _9305 = _9292;
        _9306 = _9293;
        _9307 = _9294;
        _9308 = _9295;
        _9309 = _9289;
        _9310 = _9290;
        _9311 = _9291;
        _9312 = _9286;
        _9313 = _9287;
        _9314 = _9288;
        if (_303 < _131) {
          _9320 = _viewPos.x + (_132 * _131);
          _9321 = _viewPos.y + (_133 * _131);
          _9322 = _viewPos.z + (_134 * _131);
          _9329 = _earthRadius + _9303;
          _9335 = sqrt(((_9304 * _9304) + (_9302 * _9302)) + (_9329 * _9329));
          _9336 = _9302 / _9335;
          _9337 = _9329 / _9335;
          _9338 = _9304 / _9335;
          _9341 = dot(float3(_9336, _9337, _9338), float3(_132, _133, _134));
          _9343 = dot(float3(_132, _133, _134), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z));
          _9346 = _atmosphereThickness + -16.0f;
          _9348 = min(max(max((_9335 - _earthRadius), 0.01f), 16.0f), _9346);
          _9350 = _atmosphereThickness + -32.0f;
          _9356 = max(_9348, 0.0f);
          _9357 = _earthRadius * 2.0f;
          _9363 = (-0.0f - sqrt((_9356 + _9357) * _9356)) / (_9356 + _earthRadius);
          _9364 = (_9341 > _9363);
          if (_9364) {
            _9386 = ((exp2(log2(saturate((_9341 - _9363) / (1.0f - _9363))) * 0.2f) * 0.4921875f) + 0.50390625f);
          } else {
            _9386 = ((exp2(log2(saturate((_9363 - _9341) / (_9363 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          }
          _9388 = (exp2(log2(saturate((_9348 + -16.0f) / _9350)) * 0.5f) * 0.96875f) + 0.015625f;
          _9393 = (1.0f - exp2(-1.1541561f - (dot(float3(_9336, _9337, _9338), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z)) * 4.039546f))) * 1.0280913f;
          // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
          _9396 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9388, _9386, _9393), 0.0f);
          // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
          _9401 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9388, _9386, _9393), 0.0f);
          _9408 = (_9343 * _9343) + 1.0f;
          _9409 = _9408 * 0.059683103f;
          _9413 = _miePhaseConst * _miePhaseConst;
          _9419 = _9413 + 1.0f;
          _9420 = _miePhaseConst * 2.0f;
          _9427 = (((1.0f - _9413) * 3.0f) / ((_9413 + 2.0f) * 2.0f)) * 0.07957747f;
          _9428 = (_9408 / exp2(log2(_9419 - (_9420 * _9343)) * 1.5f)) * _9427;
          // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
          _9433 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9388, _9386, _9393), 0.0f);
          // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
          _9438 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9388, _9386, _9393), 0.0f);
          _9442 = _earthRadius + _9321;
          _9448 = sqrt(((_9322 * _9322) + (_9320 * _9320)) + (_9442 * _9442));
          _9449 = _9320 / _9448;
          _9450 = _9442 / _9448;
          _9451 = _9322 / _9448;
          _9454 = dot(float3(_9449, _9450, _9451), float3(_132, _133, _134));
          _9457 = min(max(max((_9448 - _earthRadius), 0.01f), 16.0f), _9346);
          _9464 = max(_9457, 0.0f);
          _9470 = (-0.0f - sqrt((_9464 + _9357) * _9464)) / (_9464 + _earthRadius);
          _9471 = (_9454 > _9470);
          if (_9471) {
            _9493 = ((exp2(log2(saturate((_9454 - _9470) / (1.0f - _9470))) * 0.2f) * 0.4921875f) + 0.50390625f);
          } else {
            _9493 = ((exp2(log2(saturate((_9470 - _9454) / (_9470 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          }
          _9495 = (exp2(log2(saturate((_9457 + -16.0f) / _9350)) * 0.5f) * 0.96875f) + 0.015625f;
          _9500 = (1.0f - exp2(-1.1541561f - (dot(float3(_9449, _9450, _9451), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z)) * 4.039546f))) * 1.0280913f;
          // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
          _9501 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9495, _9493, _9500), 0.0f);
          // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
          _9505 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9495, _9493, _9500), 0.0f);
          // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
          _9515 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9495, _9493, _9500), 0.0f);
          // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
          _9519 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9495, _9493, _9500), 0.0f);
          _9532 = dot(float3(_9302, _9329, _9304), float3(_132, _133, _134));
          _9533 = _9532 / _9335;
          _9534 = _9302 - _9320;
          _9535 = _9303 - _9321;
          _9536 = _9304 - _9322;
          _9542 = sqrt(((_9535 * _9535) + (_9534 * _9534)) + (_9536 * _9536));
          _9549 = sqrt((0.5f / _rayleighScaledHeight) * _9335);
          _9550 = sqrt((0.5f / _mieScaledHeight) * _9335);
          _9552 = (_9542 + _9532) / _9335;
          _9553 = _9549 * _9533;
          _9554 = _9552 * _9549;
          _9555 = _9550 * _9533;
          _9556 = _9552 * _9550;
          _9577 = (float)((int)((int)((int)(uint)((int)(_9553 > 0.0f))) - (int)((int)(uint)((int)(_9553 < 0.0f)))));
          _9578 = (float)((int)((int)((int)(uint)((int)(_9554 > 0.0f))) - (int)((int)(uint)((int)(_9554 < 0.0f)))));
          _9579 = (float)((int)((int)((int)(uint)((int)(_9555 > 0.0f))) - (int)((int)(uint)((int)(_9555 < 0.0f)))));
          _9580 = (float)((int)((int)((int)(uint)((int)(_9556 > 0.0f))) - (int)((int)(uint)((int)(_9556 < 0.0f)))));
          _9581 = _9553 * _9553;
          _9582 = _9555 * _9555;
          _9583 = (_9578 > _9577);
          if (_9583) {
            _9588 = exp2(_9581 * 1.442695f);
          } else {
            _9588 = 0.0f;
          }
          _9589 = (_9580 > _9579);
          if (_9589) {
            _9594 = exp2(_9582 * 1.442695f);
          } else {
            _9594 = 0.0f;
          }
          _9625 = -0.0f - _9542;
          _9631 = ((_9542 / (_9335 * 2.0f)) + _9533) * 1.442695f;
          _9638 = _9335 * 6.2831f;
          _9643 = _earthRadius - _9335;
          _9650 = exp2((_9643 / _rayleighScaledHeight) * 1.442695f) * sqrt(_rayleighScaledHeight * _9638);
          _9651 = dot(float2((_9577 / (sqrt((_9581 * 1.52f) + 4.0f) + (abs(_9553) * 2.3193f))), (exp2(_9631 * (_9625 / _rayleighScaledHeight)) * (_9578 / (sqrt(((_9554 * _9554) * 1.52f) + 4.0f) + (abs(_9554) * 2.3193f))))), float2(1.0f, -1.0f));
          _9652 = dot(float2((_9579 / (sqrt((_9582 * 1.52f) + 4.0f) + (abs(_9555) * 2.3193f))), (exp2(_9631 * (_9625 / _mieScaledHeight)) * (_9580 / (sqrt(((_9556 * _9556) * 1.52f) + 4.0f) + (abs(_9556) * 2.3193f))))), float2(1.0f, -1.0f));
          _9655 = (_9651 + _9588) * _9650;
          _9675 = ((_mieAerosolAbsorption + 1.0f) * _mieAerosolDensity) * ((sqrt(_mieScaledHeight * _9638) * 2e-05f) * exp2((_9643 / _mieScaledHeight) * 1.442695f));
          _9676 = _9675 * (_9652 + _9594);
          // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
          // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
          _9682 = (((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 16) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_1);
          _9685 = (((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 8) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_2);
          _9688 = (((float)((uint)((uint)(_rayleighScatteringColor & 255)))) * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_3);
          // RenoDX: <<< [Patch: SkySpectralOzone]
          _9694 = exp2(((_9682 * _9655) + _9676) * -1.442695f);
          _9695 = exp2(((_9685 * _9655) + _9676) * -1.442695f);
          _9696 = exp2(((_9688 * _9655) + _9676) * -1.442695f);
          _9720 = dot(float3(_132, _133, _134), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z));
          if (_9364) {
            _9742 = ((exp2(log2(saturate((_9341 - _9363) / (1.0f - _9363))) * 0.2f) * 0.4921875f) + 0.50390625f);
          } else {
            _9742 = ((exp2(log2(saturate((_9363 - _9341) / (_9363 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          }
          _9747 = (1.0f - exp2(-1.1541561f - (dot(float3(_9336, _9337, _9338), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z)) * 4.039546f))) * 1.0280913f;
          // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
          _9748 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9388, _9742, _9747), 0.0f);
          // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
          _9752 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9388, _9742, _9747), 0.0f);
          _9757 = (_9720 * _9720) + 1.0f;
          _9758 = _9757 * 0.059683103f;
          _9768 = (_9757 / exp2(log2(_9419 - (_9420 * _9720)) * 1.5f)) * _9427;
          // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
          _9772 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9388, _9742, _9747), 0.0f);
          // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
          _9776 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9388, _9742, _9747), 0.0f);
          if (_9471) {
            _9802 = ((exp2(log2(saturate((_9454 - _9470) / (1.0f - _9470))) * 0.2f) * 0.4921875f) + 0.50390625f);
          } else {
            _9802 = ((exp2(log2(saturate((_9470 - _9454) / (_9470 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          }
          _9807 = (1.0f - exp2(-1.1541561f - (dot(float3(_9449, _9450, _9451), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z)) * 4.039546f))) * 1.0280913f;
          // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
          _9808 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9495, _9802, _9807), 0.0f);
          // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
          _9812 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9495, _9802, _9807), 0.0f);
          // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
          _9822 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9495, _9802, _9807), 0.0f);
          // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
          _9826 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9495, _9802, _9807), 0.0f);
          if (_9583) {
            _9843 = exp2(_9581 * 1.442695f);
          } else {
            _9843 = 0.0f;
          }
          if (_9589) {
            _9848 = exp2(_9582 * 1.442695f);
          } else {
            _9848 = 0.0f;
          }
          _9851 = (_9843 + _9651) * _9650;
          _9852 = _9675 * (_9848 + _9652);
          _9884 = _9301;
          _9885 = _9305;
          _9886 = _9306;
          _9887 = _9307;
          _9888 = _9308;
          _9889 = _9309;
          _9890 = _9310;
          _9891 = _9311;
          _9892 = _9312;
          _9893 = _9313;
          _9894 = _9314;
          _9895 = _9694;
          _9896 = _9695;
          _9897 = _9696;
          _9898 = max(0.0f, (((((_9428 * _9401.x) + (_9396.x * _9409)) + _9433.x) + _9438.x) - (_9694 * ((((_9505.x * _9428) + (_9501.x * _9409)) + _9515.x) + _9519.x))));
          _9899 = max(0.0f, (((((_9428 * _9401.y) + (_9396.y * _9409)) + _9433.y) + _9438.y) - (_9695 * ((((_9505.y * _9428) + (_9501.y * _9409)) + _9515.y) + _9519.y))));
          _9900 = max(0.0f, (((((_9428 * _9401.z) + (_9396.z * _9409)) + _9433.z) + _9438.z) - (_9696 * ((((_9505.z * _9428) + (_9501.z * _9409)) + _9515.z) + _9519.z))));
          _9901 = max(0.0f, (((((_9768 * _9752.x) + (_9748.x * _9758)) + _9772.x) + _9776.x) - (exp2((_9852 + (_9851 * _9682)) * -1.442695f) * ((((_9812.x * _9768) + (_9808.x * _9758)) + _9822.x) + _9826.x))));
          _9902 = max(0.0f, (((((_9768 * _9752.y) + (_9748.y * _9758)) + _9772.y) + _9776.y) - (exp2((_9852 + (_9851 * _9685)) * -1.442695f) * ((((_9812.y * _9768) + (_9808.y * _9758)) + _9822.y) + _9826.y))));
          _9903 = max(0.0f, (((((_9768 * _9752.z) + (_9748.z * _9758)) + _9772.z) + _9776.z) - (exp2((_9852 + (_9851 * _9688)) * -1.442695f) * ((((_9812.z * _9768) + (_9808.z * _9758)) + _9822.z) + _9826.z))));
        } else {
          _9884 = _9301;
          _9885 = _9305;
          _9886 = _9306;
          _9887 = _9307;
          _9888 = _9308;
          _9889 = _9309;
          _9890 = _9310;
          _9891 = _9311;
          _9892 = _9312;
          _9893 = _9313;
          _9894 = _9314;
          _9895 = 1.0f;
          _9896 = 1.0f;
          _9897 = 1.0f;
          _9898 = 0.0f;
          _9899 = 0.0f;
          _9900 = 0.0f;
          _9901 = 0.0f;
          _9902 = 0.0f;
          _9903 = 0.0f;
        }
      } else {
        _9884 = _9299;
        _9885 = _9292;
        _9886 = _9293;
        _9887 = _9294;
        _9888 = _9295;
        _9889 = _9289;
        _9890 = _9290;
        _9891 = _9291;
        _9892 = _9286;
        _9893 = _9287;
        _9894 = _9288;
        _9895 = 1.0f;
        _9896 = 1.0f;
        _9897 = 1.0f;
        _9898 = 0.0f;
        _9899 = 0.0f;
        _9900 = 0.0f;
        _9901 = 0.0f;
        _9902 = 0.0f;
        _9903 = 0.0f;
      }
    }
    if (_9884 < _304) {
      _9909 = (_304 * _132) + _viewPos.x;
      _9910 = (_304 * _134) + _viewPos.z;
      _9914 = min((_distanceScale * _9884), _304);
      _9918 = (_9914 * _132) + _viewPos.x;
      _9919 = (_9914 * _134) + _viewPos.z;
      _9926 = _earthRadius + _viewPos.y;
      _9927 = _9926 + (_9914 * _133);
      _9933 = sqrt(((_9919 * _9919) + (_9918 * _9918)) + (_9927 * _9927));
      _9934 = _9918 / _9933;
      _9935 = _9927 / _9933;
      _9936 = _9919 / _9933;
      _9939 = dot(float3(_9934, _9935, _9936), float3(_132, _133, _134));
      _9941 = dot(float3(_132, _133, _134), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z));
      _9944 = _atmosphereThickness + -16.0f;
      _9946 = min(max(max((_9933 - _earthRadius), 0.01f), 16.0f), _9944);
      _9948 = _atmosphereThickness + -32.0f;
      _9954 = max(_9946, 0.0f);
      _9955 = _earthRadius * 2.0f;
      _9961 = (-0.0f - sqrt((_9954 + _9955) * _9954)) / (_9954 + _earthRadius);
      _9962 = (_9939 > _9961);
      if (_9962) {
        _9984 = ((exp2(log2(saturate((_9939 - _9961) / (1.0f - _9961))) * 0.2f) * 0.4921875f) + 0.50390625f);
      } else {
        _9984 = ((exp2(log2(saturate((_9961 - _9939) / (_9961 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
      }
      _9986 = (exp2(log2(saturate((_9946 + -16.0f) / _9948)) * 0.5f) * 0.96875f) + 0.015625f;
      _9991 = (1.0f - exp2(-1.1541561f - (dot(float3(_9934, _9935, _9936), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z)) * 4.039546f))) * 1.0280913f;
      // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
      _9994 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9986, _9984, _9991), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
      _9999 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9986, _9984, _9991), 0.0f);
      _10006 = (_9941 * _9941) + 1.0f;
      _10007 = _10006 * 0.059683103f;
      _10011 = _miePhaseConst * _miePhaseConst;
      _10017 = _10011 + 1.0f;
      _10018 = _miePhaseConst * 2.0f;
      _10025 = (((1.0f - _10011) * 3.0f) / ((_10011 + 2.0f) * 2.0f)) * 0.07957747f;
      // RenoDX: >>> [Patch: DawnDuskImprovements] [Version: 1.13.00]
      // Description: Uses the boosted Mie-g formula only inside the explicit Dawn/Dusk gate and executes the exact clean native assignment in the Off branch.
      [branch]
      if (DAWN_DUSK_IMPROVEMENTS == 1.f) {
        float _rndx_mie_g2_10026 = _boostedMieG * _boostedMieG;
        float _rndx_mie_g2p1_10026 = _rndx_mie_g2_10026 + 1.0f;
        float _rndx_mie_g2x_10026 = _boostedMieG * 2.0f;
        float _rndx_mie_norm_10026 = (((1.0f - _rndx_mie_g2_10026) * 3.0f) / ((_rndx_mie_g2_10026 + 2.0f) * 2.0f)) * 0.07957747f;
        _10026 = (_10006 / exp2(log2(_rndx_mie_g2p1_10026 - (_rndx_mie_g2x_10026 * _9941)) * 1.5f)) * _rndx_mie_norm_10026;
      } else {
        _10026 = (_10006 / exp2(log2(_10017 - (_10018 * _9941)) * 1.5f)) * _10025;
      }
      // RenoDX: <<< [Patch: DawnDuskImprovements]
      // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
      _10031 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9986, _9984, _9991), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
      _10036 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9986, _9984, _9991), 0.0f);
      _10040 = _9926 + (_304 * _133);
      _10046 = sqrt(((_9910 * _9910) + (_9909 * _9909)) + (_10040 * _10040));
      _10047 = _9909 / _10046;
      _10048 = _10040 / _10046;
      _10049 = _9910 / _10046;
      _10052 = dot(float3(_10047, _10048, _10049), float3(_132, _133, _134));
      _10055 = min(max(max((_10046 - _earthRadius), 0.01f), 16.0f), _9944);
      _10062 = max(_10055, 0.0f);
      _10068 = (-0.0f - sqrt((_10062 + _9955) * _10062)) / (_10062 + _earthRadius);
      _10069 = (_10052 > _10068);
      if (_10069) {
        _10091 = ((exp2(log2(saturate((_10052 - _10068) / (1.0f - _10068))) * 0.2f) * 0.4921875f) + 0.50390625f);
      } else {
        _10091 = ((exp2(log2(saturate((_10068 - _10052) / (_10068 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
      }
      _10093 = (exp2(log2(saturate((_10055 + -16.0f) / _9948)) * 0.5f) * 0.96875f) + 0.015625f;
      _10098 = (1.0f - exp2(-1.1541561f - (dot(float3(_10047, _10048, _10049), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z)) * 4.039546f))) * 1.0280913f;
      // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
      _10099 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10093, _10091, _10098), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
      _10103 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10093, _10091, _10098), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
      _10113 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10093, _10091, _10098), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
      _10117 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10093, _10091, _10098), 0.0f);
      _10130 = dot(float3(_9918, _9927, _9919), float3(_132, _133, _134));
      _10131 = _10130 / _9933;
      _10132 = _9914 - _304;
      _10133 = _10132 * _132;
      _10134 = _10132 * _133;
      _10135 = _10132 * _134;
      _10141 = sqrt(((_10133 * _10133) + (_10134 * _10134)) + (_10135 * _10135));
      _10148 = sqrt((0.5f / _rayleighScaledHeight) * _9933);
      _10149 = sqrt((0.5f / _mieScaledHeight) * _9933);
      _10151 = (_10141 + _10130) / _9933;
      _10152 = _10148 * _10131;
      _10153 = _10151 * _10148;
      _10154 = _10149 * _10131;
      _10155 = _10151 * _10149;
      _10176 = (float)((int)((int)((int)(uint)((int)(_10152 > 0.0f))) - (int)((int)(uint)((int)(_10152 < 0.0f)))));
      _10177 = (float)((int)((int)((int)(uint)((int)(_10153 > 0.0f))) - (int)((int)(uint)((int)(_10153 < 0.0f)))));
      _10178 = (float)((int)((int)((int)(uint)((int)(_10154 > 0.0f))) - (int)((int)(uint)((int)(_10154 < 0.0f)))));
      _10179 = (float)((int)((int)((int)(uint)((int)(_10155 > 0.0f))) - (int)((int)(uint)((int)(_10155 < 0.0f)))));
      _10180 = _10152 * _10152;
      _10181 = _10154 * _10154;
      _10182 = (_10177 > _10176);
      if (_10182) {
        _10187 = exp2(_10180 * 1.442695f);
      } else {
        _10187 = 0.0f;
      }
      _10188 = (_10179 > _10178);
      if (_10188) {
        _10193 = exp2(_10181 * 1.442695f);
      } else {
        _10193 = 0.0f;
      }
      _10224 = -0.0f - _10141;
      _10230 = ((_10141 / (_9933 * 2.0f)) + _10131) * 1.442695f;
      _10237 = _9933 * 6.2831f;
      _10242 = _earthRadius - _9933;
      _10249 = exp2((_10242 / _rayleighScaledHeight) * 1.442695f) * sqrt(_rayleighScaledHeight * _10237);
      _10250 = dot(float2((_10176 / (sqrt((_10180 * 1.52f) + 4.0f) + (abs(_10152) * 2.3193f))), (exp2(_10230 * (_10224 / _rayleighScaledHeight)) * (_10177 / (sqrt(((_10153 * _10153) * 1.52f) + 4.0f) + (abs(_10153) * 2.3193f))))), float2(1.0f, -1.0f));
      _10251 = dot(float2((_10178 / (sqrt((_10181 * 1.52f) + 4.0f) + (abs(_10154) * 2.3193f))), (exp2(_10230 * (_10224 / _mieScaledHeight)) * (_10179 / (sqrt(((_10155 * _10155) * 1.52f) + 4.0f) + (abs(_10155) * 2.3193f))))), float2(1.0f, -1.0f));
      _10254 = (_10250 + _10187) * _10249;
      _10274 = ((_mieAerosolAbsorption + 1.0f) * _mieAerosolDensity) * ((sqrt(_mieScaledHeight * _10237) * 2e-05f) * exp2((_10242 / _mieScaledHeight) * 1.442695f));
      _10275 = _10274 * (_10251 + _10193);
      // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
      // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
      _10280 = (((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 16) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_1);
      _10283 = (((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 8) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_2);
      _10286 = (((float)((uint)((uint)(_rayleighScatteringColor & 255)))) * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_3);
      // RenoDX: <<< [Patch: SkySpectralOzone]
      _10292 = exp2(((_10280 * _10254) + _10275) * -1.442695f);
      _10293 = exp2(((_10283 * _10254) + _10275) * -1.442695f);
      _10294 = exp2(((_10286 * _10254) + _10275) * -1.442695f);
      _10318 = dot(float3(_132, _133, _134), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z));
      if (_9962) {
        _10340 = ((exp2(log2(saturate((_9939 - _9961) / (1.0f - _9961))) * 0.2f) * 0.4921875f) + 0.50390625f);
      } else {
        _10340 = ((exp2(log2(saturate((_9961 - _9939) / (_9961 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
      }
      _10345 = (1.0f - exp2(-1.1541561f - (dot(float3(_9934, _9935, _9936), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z)) * 4.039546f))) * 1.0280913f;
      // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
      _10346 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9986, _10340, _10345), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
      _10350 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9986, _10340, _10345), 0.0f);
      _10355 = (_10318 * _10318) + 1.0f;
      _10356 = _10355 * 0.059683103f;
      _10366 = (_10355 / exp2(log2(_10017 - (_10018 * _10318)) * 1.5f)) * _10025;
      // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
      _10370 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9986, _10340, _10345), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
      _10374 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9986, _10340, _10345), 0.0f);
      if (_10069) {
        _10400 = ((exp2(log2(saturate((_10052 - _10068) / (1.0f - _10068))) * 0.2f) * 0.4921875f) + 0.50390625f);
      } else {
        _10400 = ((exp2(log2(saturate((_10068 - _10052) / (_10068 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
      }
      _10405 = (1.0f - exp2(-1.1541561f - (dot(float3(_10047, _10048, _10049), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z)) * 4.039546f))) * 1.0280913f;
      // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
      _10406 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10093, _10400, _10405), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
      _10410 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10093, _10400, _10405), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
      _10420 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10093, _10400, _10405), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
      _10424 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10093, _10400, _10405), 0.0f);
      if (_10182) {
        _10441 = exp2(_10180 * 1.442695f);
      } else {
        _10441 = 0.0f;
      }
      if (_10188) {
        _10446 = exp2(_10181 * 1.442695f);
      } else {
        _10446 = 0.0f;
      }
      _10449 = (_10441 + _10250) * _10249;
      _10450 = _10274 * (_10446 + _10251);
      _10482 = _10292;
      _10483 = _10293;
      _10484 = _10294;
      _10485 = max(0.0f, (((((_10026 * _9999.x) + (_9994.x * _10007)) + _10031.x) + _10036.x) - (_10292 * ((((_10103.x * _10026) + (_10099.x * _10007)) + _10113.x) + _10117.x))));
      _10486 = max(0.0f, (((((_10026 * _9999.y) + (_9994.y * _10007)) + _10031.y) + _10036.y) - (_10293 * ((((_10103.y * _10026) + (_10099.y * _10007)) + _10113.y) + _10117.y))));
      _10487 = max(0.0f, (((((_10026 * _9999.z) + (_9994.z * _10007)) + _10031.z) + _10036.z) - (_10294 * ((((_10103.z * _10026) + (_10099.z * _10007)) + _10113.z) + _10117.z))));
      _10488 = max(0.0f, (((((_10366 * _10350.x) + (_10346.x * _10356)) + _10370.x) + _10374.x) - (exp2((_10450 + (_10449 * _10280)) * -1.442695f) * ((((_10410.x * _10366) + (_10406.x * _10356)) + _10420.x) + _10424.x))));
      _10489 = max(0.0f, (((((_10366 * _10350.y) + (_10346.y * _10356)) + _10370.y) + _10374.y) - (exp2((_10450 + (_10449 * _10283)) * -1.442695f) * ((((_10410.y * _10366) + (_10406.y * _10356)) + _10420.y) + _10424.y))));
      _10490 = max(0.0f, (((((_10366 * _10350.z) + (_10346.z * _10356)) + _10370.z) + _10374.z) - (exp2((_10450 + (_10449 * _10286)) * -1.442695f) * ((((_10410.z * _10366) + (_10406.z * _10356)) + _10420.z) + _10424.z))));
    } else {
      _10482 = _9895;
      _10483 = _9896;
      _10484 = _9897;
      _10485 = _9898;
      _10486 = _9899;
      _10487 = _9900;
      _10488 = _9901;
      _10489 = _9902;
      _10490 = _9903;
    }
    _10524 = ((_cloudScatteringCoefficient / _distanceScale) * (_9888 + _9887)) + (((_9886 * 2e-05f) * _mieAerosolDensity) * (_mieAerosolAbsorption + 1.0f));
    // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
    // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
    _10535 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 16) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_1)) * _9885) + _10524) * -1.442695f);
    _10536 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 8) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * SKY_OZONE_2)) * _9885) + _10524) * -1.442695f);
    _10537 = exp2((_10524 + (((_ozoneRatio * SKY_OZONE_3) + (((float)((uint)((uint)(_rayleighScatteringColor & 255)))) * 1.9607843e-07f)) * _9885)) * -1.442695f);
    // RenoDX: <<< [Patch: SkySpectralOzone]
    _10556 = (((_10485 * _215) * _10535) + _9889) + (((_10535 * _10488) + _9892) * _277);
    _10557 = (((_10486 * _215) * _10536) + _9890) + (((_10536 * _10489) + _9893) * _277);
    _10558 = (((_10487 * _215) * _10537) + _9891) + (((_10537 * _10490) + _9894) * _277);
    _10559 = _10535 * _10482;
    _10560 = _10536 * _10483;
    _10561 = _10537 * _10484;
    _10596 = _viewPos.y + (_133 * _131);
    _10605 = (_waterDepthFieldSize.x + -1.0f) * 0.5f;
    _10608 = 1.0f - _waterDepthMinMax.z;
    if ((_10605 > -0.0f) && (_10608 < 0.0f)) {
      // [sem: _3__36__0__0__g_waterDepthBottom_sampleLod]
      _10615 = __3__36__0__0__g_waterDepthBottom.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(0.5f, 0.5f), 0.0f);
      _10627 = _waterDepthMinMax.y - _waterDepthMinMax.x;
      _10629 = (_viewPos.y + _waterDepthMinMax.z) - _waterDepthMinMax.x;
      if (((_waterDepthDetailFieldSize.x * 0.5f) > 0.0f) && ((_waterDepthDetailFieldSize.y * 0.5f) > 0.0f)) {
        _10639 = ((__3__36__0__0__g_waterDepthTopDetail.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(0.5f, 0.5f), 0.0f)).x);
      } else {
        _10639 = ((__3__36__0__0__g_waterDepthTop.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(0.5f, 0.5f), 0.0f)).x);
      }
      _10645 = select((_10639 < 1.0f), (_10629 - (_10639 * _10627)), -10000.0f);
      _10647 = select((_10615.x < 1.0f), (_10629 - (_10627 * _10615.x)), -10000.0f);
      if (!(_isAirPocketRendered == 0)) {
        // [sem: _3__36__0__0__g_airPocketDepthTop_sampleLod]
        _10654 = __3__36__0__0__g_airPocketDepthTop.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(0.5f, 0.5f), 0.0f);
        // [sem: _3__36__0__0__g_airPocketDepthBottom_sampleLod]
        _10657 = __3__36__0__0__g_airPocketDepthBottom.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(0.5f, 0.5f), 0.0f);
        _10663 = _airPocketDepthMinMax.y - _airPocketDepthMinMax.x;
        _10666 = (_airPocketDepthMinMax.z + _viewPos.y) - _airPocketDepthMinMax.x;
        _10675 = select((_10654.x < 1.0f), (_10666 - (_10663 * _10654.x)), -10000.0f);
        _10676 = select((_10657.x < 1.0f), (_10666 - (_10663 * _10657.x)), -10000.0f);
      } else {
        _10675 = -10000.0f;
        _10676 = -10000.0f;
      }
      if (((_viewPos.y >= _10647) && (_viewPos.y < _10645)) && ((_viewPos.y > _10675) || (_viewPos.y < _10676))) {
        _10689 = select((_10676 < _10647), 0.0f, 1.0f) * select((_10645 < _10675), 0.0f, 1.0f);
        _10702 = (_10689 * ((_10676 - _10645) + (select((_viewPos.y < _10675), 0.0f, 1.0f) * (_10645 - _10676)))) + _10645;
        _10710 = true;
        _10711 = ((_viewPos.y - _10702) - (((select((_10645 < _10676), 0.0f, 1.0f) * select((_10675 < _10645), 0.0f, 1.0f)) * (1.0f - _10689)) * (_10676 - _10702)));
      } else {
        _10710 = false;
        _10711 = 0.0f;
      }
    } else {
      _10710 = false;
      _10711 = 0.0f;
    }
    if (_10710) {
      _10713 = (_viewPos.x + (_132 * _131)) - _viewPos.x;
      _10715 = (_viewPos.z + (_134 * _131)) - _viewPos.z;
      _10716 = abs(_10713);
      _10718 = abs(_10715);
      if ((((_10716 - _10605) < 0.0f) && ((abs(_10596 - _viewPos.y) + _10608) < 0.0f)) && ((_10718 - _10605) < 0.0f)) {
        _10731 = _waterDepthFieldSize.w * _10715;
        _10732 = (_waterDepthFieldSize.z * _10713) + 0.5f;
        _10733 = _10731 + 0.5f;
        if (!((_10733 >= 1.0f) || ((_10733 <= 0.0f) || ((_10732 <= 0.0f) || (_10732 >= 1.0f))))) {
          _10742 = 0.5f - _10731;
          // [sem: _3__36__0__0__g_waterDepthBottom_sampleLod]
          _10745 = __3__36__0__0__g_waterDepthBottom.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_10732, _10742), 0.0f);
          _10757 = _waterDepthMinMax.y - _waterDepthMinMax.x;
          _10759 = (_viewPos.y + _waterDepthMinMax.z) - _waterDepthMinMax.x;
          if ((_10716 < (_waterDepthDetailFieldSize.x * 0.5f)) && (_10718 < (_waterDepthDetailFieldSize.y * 0.5f))) {
            _10775 = ((__3__36__0__0__g_waterDepthTopDetail.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_waterDepthDetailFieldSize.z * _10713) + 0.5f), (0.5f - (_waterDepthDetailFieldSize.w * _10715))), 0.0f)).x);
          } else {
            _10775 = ((__3__36__0__0__g_waterDepthTop.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_10732, _10742), 0.0f)).x);
          }
          _10781 = select((_10775 < 1.0f), (_10759 - (_10775 * _10757)), -10000.0f);
          _10783 = select((_10745.x < 1.0f), (_10759 - (_10757 * _10745.x)), -10000.0f);
          if (!(_isAirPocketRendered == 0)) {
            _10793 = (_airPocketDepthFieldSize.z * _10713) + 0.5f;
            _10794 = 0.5f - (_airPocketDepthFieldSize.w * _10715);
            // [sem: _3__36__0__0__g_airPocketDepthTop_sampleLod]
            _10797 = __3__36__0__0__g_airPocketDepthTop.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_10793, _10794), 0.0f);
            // [sem: _3__36__0__0__g_airPocketDepthBottom_sampleLod]
            _10800 = __3__36__0__0__g_airPocketDepthBottom.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_10793, _10794), 0.0f);
            _10806 = _airPocketDepthMinMax.y - _airPocketDepthMinMax.x;
            _10809 = (_airPocketDepthMinMax.z + _viewPos.y) - _airPocketDepthMinMax.x;
            _10818 = select((_10797.x < 1.0f), (_10809 - (_10806 * _10797.x)), -10000.0f);
            _10819 = select((_10800.x < 1.0f), (_10809 - (_10806 * _10800.x)), -10000.0f);
          } else {
            _10818 = -10000.0f;
            _10819 = -10000.0f;
          }
          if (((_10596 >= _10783) && (_10596 < _10781)) && ((_10596 > _10818) || (_10596 < _10819))) {
            _10832 = select((_10819 < _10783), 0.0f, 1.0f) * select((_10781 < _10818), 0.0f, 1.0f);
            _10845 = (_10832 * ((_10819 - _10781) + (select((_10596 < _10818), 0.0f, 1.0f) * (_10781 - _10819)))) + _10781;
            _10853 = true;
            _10854 = ((_10596 - _10845) - (((select((_10781 < _10819), 0.0f, 1.0f) * select((_10818 < _10781), 0.0f, 1.0f)) * (1.0f - _10832)) * (_10819 - _10845)));
          } else {
            _10853 = false;
            _10854 = 0.0f;
          }
        } else {
          _10853 = false;
          _10854 = 0.0f;
        }
      } else {
        _10853 = false;
        _10854 = 0.0f;
      }
      _10861 = saturate(max(0.0f, select(_10853, (-0.0f - _10854), ((_viewPos.y - _10596) - _10711))) * 2.0f);  // [sem: expr_sat]
      _10870 = (((1.0f - ((_10861 * _10861) * (3.0f - (_10861 * 2.0f)))) * 0.98f) + 0.02f);
    } else {
      _10870 = 1.0f;
    }
    _10875 = (((_10560 * 0.33951f) + (_10559 * 0.61312f)) + (_10561 * 0.04737f));
    _10876 = (((_10560 * 0.91636f) + (_10559 * 0.0702f)) + (_10561 * 0.01345f));
    _10877 = (((_10560 * 0.10958f) + (_10559 * 0.02062f)) + (_10561 * 0.8698f));
    // RenoDX: >>> [Patch: SpectralAerialPerspective] [Version: 1.16.00]
    // Description: Converts the aerial-perspective in-scatter this dome writes to
    //              g_texSkyInscatterUAV with the spectral matrix instead of the vanilla RGB matrix.
    //              The combined lanes _10556/_10557/_10558 mix two things: the precomputed-LUT aerial
    //              term (sun _10485.._10487 and moon _10488.._10490, already clamped at zero upstream)
    //              scaled by the segment transmittances _10535/_10536/_10537, which is per-wavelength
    //              radiance at 680/550/440 nm and takes SKY_SPEC_DOT; and the ray-march accumulator
    //              (sun _9889.._9891, moon _9892.._9894), which is already working space and which
    //              the native code converts a second time here. Splitting the two lets the
    //              accumulator keep SKY_VAN_DOT so that second conversion is reproduced exactly,
    //              while only the LUT term changes matrix. The max(0, ...) clamps upstream are
    //              untouched, the split is an exact re-association of the native sum, and the
    //              extinction write above stays on the vanilla matrix permanently because a
    //              transmittance needs rows summing to one. 2.04.00 folds the underwater light
    //              extinction into the sun and moon ambient weights (_215 = atten * ambient7.y,
    //              _277 = atten * ambient7.w); the split uses those native products unchanged.
    float _rndx_aerial_680 = ((_10485 * _215) * _10535) + ((_10535 * _10488) * _277);
    float _rndx_aerial_550 = ((_10486 * _215) * _10536) + ((_10536 * _10489) * _277);
    float _rndx_aerial_440 = ((_10487 * _215) * _10537) + ((_10537 * _10490) * _277);
    float _rndx_march_row0 = _9889 + (_9892 * _277);
    float _rndx_march_row1 = _9890 + (_9893 * _277);
    float _rndx_march_row2 = _9891 + (_9894 * _277);
    _10878 = SPECTRAL_AERIAL_PERSPECTIVE
      ? (_10870 * (SKY_SPEC_DOT(0, _rndx_aerial_680, _rndx_aerial_550, _rndx_aerial_440) + SKY_VAN_DOT(0, _rndx_march_row0, _rndx_march_row1, _rndx_march_row2)))
      : (_10870 * (((_10557 * 0.33951f) + (_10556 * 0.61312f)) + (_10558 * 0.04737f)));
    _10879 = SPECTRAL_AERIAL_PERSPECTIVE
      ? (_10870 * (SKY_SPEC_DOT(1, _rndx_aerial_680, _rndx_aerial_550, _rndx_aerial_440) + SKY_VAN_DOT(1, _rndx_march_row0, _rndx_march_row1, _rndx_march_row2)))
      : (_10870 * (((_10557 * 0.91636f) + (_10556 * 0.0702f)) + (_10558 * 0.01345f)));
    _10880 = SPECTRAL_AERIAL_PERSPECTIVE
      ? (_10870 * (SKY_SPEC_DOT(2, _rndx_aerial_680, _rndx_aerial_550, _rndx_aerial_440) + SKY_VAN_DOT(2, _rndx_march_row0, _rndx_march_row1, _rndx_march_row2)))
      : (_10870 * (((_10557 * 0.10958f) + (_10556 * 0.02062f)) + (_10558 * 0.8698f)));
    // RenoDX: <<< [Patch: SpectralAerialPerspective]
  } else {
    _10875 = 1.0f;
    _10876 = 1.0f;
    _10877 = 1.0f;
    _10878 = 0.0f;
    _10879 = 0.0f;
    _10880 = 0.0f;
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
  float3 _inscatterBias = InscatterColorBias(_viewSunDot, _dawnDuskFactor, float3(_10875, _10876, _10877));
  _10878 *= _inscatterBias.x;
  _10879 *= _inscatterBias.y;
  _10880 *= _inscatterBias.z;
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
    _10878 *= _nightSkyAtten;
    _10879 *= _nightSkyAtten;
    _10880 *= _nightSkyAtten;
  }
  // RenoDX: <<< [Patch: NightSkyAttenuation]
  __3__38__0__1__g_texSkyInscatterUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = float4(_10878, _10879, _10880, _79.x);
  __3__38__0__1__g_texSkyExtinctionUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = float4(_10875, _10876, _10877, 0.0f);
}
