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
  float _875;
  float _887;
  float _903;
  int _904;
  float _1059;
  float _1060;
  float _1182;
  float _1183;
  float _1184;
  float _1185;
  float _1186;
  float _1187;
  float _1188;
  float _1193;
  float _1194;
  float _1195;
  float _1196;
  float _1208;
  float _1209;
  float _1210;
  float _1211;
  float _1212;
  float _1213;
  float _1214;
  float _1239;
  float _1272;
  float _1280;
  float _1298;
  float _1302;
  float _1305;
  bool _1335;
  float _1412;
  float _1451;
  float _1465;
  float _1466;
  float _1467;
  float _1468;
  float _1469;
  float _1470;
  float _1533;
  float _1534;
  float _1535;
  float _1536;
  int _1537;
  float _1591;
  float _1592;
  float _1593;
  float _1594;
  int _1595;
  int _1596;
  float _1608;
  float _1655;
  float _1661;
  float _1859;
  float _1878;
  float _1888;
  float _1897;
  float _1898;
  float _1899;
  float _1900;
  int _1901;
  float _2059;
  float _2060;
  float _2182;
  float _2183;
  float _2184;
  float _2185;
  float _2186;
  float _2187;
  float _2188;
  float _2193;
  float _2194;
  float _2195;
  float _2196;
  float _2208;
  float _2209;
  float _2210;
  float _2211;
  float _2212;
  float _2213;
  float _2214;
  float _2239;
  float _2272;
  float _2280;
  float _2328;
  float _2339;
  float _2340;
  float _2341;
  float _2342;
  float _2346;
  float _2347;
  float _2348;
  float _2349;
  float _2357;
  float _2358;
  float _2359;
  float _2362;
  float _2363;
  float _2364;
  float _2365;
  float _2380;
  float _2381;
  float _2382;
  float _2449;
  float _2450;
  float _2451;
  float _2452;
  float _2453;
  float _2454;
  float _2455;
  float _2456;
  int _2457;
  float _2558;
  float _2568;
  float _2588;
  float _2589;
  float _2590;
  float _2591;
  float _2592;
  float _2593;
  float _2594;
  float _2595;
  float _2599;
  float _2600;
  float _2601;
  float _2602;
  float _2603;
  float _2604;
  float _2605;
  float _2606;
  float _2619;
  float _2620;
  float _2621;
  float _2622;
  float _2623;
  float _2624;
  float _2625;
  float _2626;
  float _2695;
  float _2696;
  float _2697;
  float _2740;
  float _2741;
  float _2742;
  int _2786;
  float _2796;
  float _2797;
  int _2798;
  float _2863;
  float _2864;
  float _2868;
  float _2869;
  float _2899;
  int _2911;
  float _2912;
  float _2913;
  int _2914;
  float _3054;
  float _3055;
  bool _3085;
  float _3086;
  float _3087;
  float _3094;
  float _3095;
  int _3096;
  float _3100;
  float _3101;
  int _3102;
  float _3104;
  float _3105;
  int _3106;
  float _3119;
  float _3120;
  float _3121;
  float _3122;
  float _3123;
  float _3124;
  float _3125;
  float _3126;
  float _3127;
  int _3128;
  float _3356;
  float _3391;
  float _3392;
  float _3404;
  int _3405;
  float _3559;
  float _3560;
  float _3682;
  float _3683;
  float _3684;
  float _3685;
  float _3686;
  float _3687;
  float _3688;
  float _3693;
  float _3694;
  float _3695;
  float _3696;
  float _3708;
  float _3709;
  float _3710;
  float _3711;
  float _3712;
  float _3713;
  float _3714;
  float _3739;
  float _3772;
  float _3780;
  float _3829;
  float _3834;
  float _3838;
  float _3841;
  float _3861;
  float _3873;
  float _4086;
  float _4108;
  float _4120;
  float _4129;
  int _4130;
  float _4283;
  float _4284;
  float _4406;
  float _4407;
  float _4408;
  float _4409;
  float _4410;
  float _4411;
  float _4412;
  float _4417;
  float _4418;
  float _4419;
  float _4420;
  float _4432;
  float _4433;
  float _4434;
  float _4435;
  float _4436;
  float _4437;
  float _4438;
  float _4463;
  float _4496;
  float _4504;
  float _4554;
  float _4559;
  float _4563;
  float _4566;
  float _4745;
  float _4767;
  float _4777;
  float _4783;
  int _4784;
  float _4937;
  float _4938;
  float _5060;
  float _5061;
  float _5062;
  float _5063;
  float _5064;
  float _5065;
  float _5066;
  float _5071;
  float _5072;
  float _5073;
  float _5074;
  float _5086;
  float _5087;
  float _5088;
  float _5089;
  float _5090;
  float _5091;
  float _5092;
  float _5117;
  float _5150;
  float _5158;
  float _5208;
  float _5213;
  float _5217;
  float _5220;
  float _5227;
  float _5228;
  float _5273;
  float _5304;
  float _5328;
  float _5329;
  float _5330;
  float _5342;
  float _5343;
  float _5344;
  float _5357;
  float _5358;
  float _5359;
  float _5809;
  float _5810;
  float _5811;
  float _5812;
  float _5813;
  float _5814;
  float _5828;
  int _5829;
  int _5830;
  float _5831;
  float _5832;
  float _5833;
  float _5834;
  float _5835;
  float _5836;
  float _5837;
  float _5838;
  float _5839;
  float _5840;
  float _5841;
  float _5842;
  float _5843;
  float _5844;
  int _5845;
  int _5846;
  float _5873;
  float _5885;
  float _5934;
  float _6041;
  float _6081;
  float _6095;
  float _6096;
  float _6097;
  float _6098;
  float _6099;
  float _6100;
  float _6310;
  float _6329;
  float _6341;
  float _6355;
  int _6356;
  float _6510;
  float _6511;
  float _6633;
  float _6634;
  float _6635;
  float _6636;
  float _6637;
  float _6638;
  float _6639;
  float _6644;
  float _6645;
  float _6646;
  float _6647;
  float _6659;
  float _6660;
  float _6661;
  float _6662;
  float _6663;
  float _6664;
  float _6665;
  float _6690;
  float _6723;
  float _6731;
  float _6779;
  float _6784;
  float _6788;
  float _6791;
  float _6889;
  float _6890;
  float _6891;
  int _6936;
  float _6946;
  float _6947;
  int _6948;
  float _7013;
  float _7014;
  float _7018;
  float _7019;
  float _7049;
  int _7061;
  float _7062;
  float _7063;
  int _7064;
  float _7204;
  float _7205;
  bool _7235;
  float _7236;
  float _7237;
  float _7244;
  float _7245;
  int _7246;
  float _7250;
  float _7251;
  int _7252;
  float _7254;
  float _7255;
  int _7256;
  float _7281;
  float _7282;
  float _7283;
  float _7284;
  float _7285;
  float _7286;
  float _7287;
  float _7288;
  float _7289;
  int _7290;
  float _7518;
  float _7553;
  float _7554;
  float _7566;
  int _7567;
  float _7721;
  float _7722;
  float _7844;
  float _7845;
  float _7846;
  float _7847;
  float _7848;
  float _7849;
  float _7850;
  float _7855;
  float _7856;
  float _7857;
  float _7858;
  float _7870;
  float _7871;
  float _7872;
  float _7873;
  float _7874;
  float _7875;
  float _7876;
  float _7901;
  float _7934;
  float _7942;
  float _7991;
  float _7996;
  float _8000;
  float _8003;
  float _8023;
  float _8035;
  float _8248;
  float _8270;
  float _8282;
  float _8291;
  int _8292;
  float _8445;
  float _8446;
  float _8568;
  float _8569;
  float _8570;
  float _8571;
  float _8572;
  float _8573;
  float _8574;
  float _8579;
  float _8580;
  float _8581;
  float _8582;
  float _8594;
  float _8595;
  float _8596;
  float _8597;
  float _8598;
  float _8599;
  float _8600;
  float _8625;
  float _8658;
  float _8666;
  float _8716;
  float _8721;
  float _8725;
  float _8728;
  float _8907;
  float _8929;
  float _8939;
  float _8945;
  int _8946;
  float _9099;
  float _9100;
  float _9222;
  float _9223;
  float _9224;
  float _9225;
  float _9226;
  float _9227;
  float _9228;
  float _9233;
  float _9234;
  float _9235;
  float _9236;
  float _9248;
  float _9249;
  float _9250;
  float _9251;
  float _9252;
  float _9253;
  float _9254;
  float _9279;
  float _9312;
  float _9320;
  float _9370;
  float _9375;
  float _9379;
  float _9382;
  float _9389;
  float _9390;
  float _9435;
  float _9466;
  float _9479;
  float _9821;
  float _9822;
  float _9823;
  float _9824;
  float _9825;
  float _9826;
  float _9827;
  float _9828;
  float _9829;
  float _9830;
  float _9831;
  float _9832;
  float _9833;
  float _9834;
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
  float _9921;
  float _10028;
  float _10123;
  float _10129;
  float _10277;
  float _10337;
  float _10378;
  float _10383;
  float _10419;
  float _10420;
  float _10421;
  float _10422;
  float _10423;
  float _10424;
  float _10425;
  float _10426;
  float _10427;
  float _10428;
  float _10429;
  float _10430;
  float _10431;
  float _10432;
  float _10433;
  float _10434;
  float _10435;
  float _10436;
  float _10437;
  float _10438;
  float _10519;
  float _10626;
  float _10722;
  float _10728;
  float _10875;
  float _10935;
  float _10976;
  float _10981;
  float _11017;
  float _11018;
  float _11019;
  float _11020;
  float _11021;
  float _11022;
  float _11023;
  float _11024;
  float _11025;
  float _11174;
  float _11210;
  float _11211;
  bool _11245;
  float _11246;
  float _11310;
  float _11353;
  float _11354;
  bool _11388;
  float _11389;
  float _11405;
  float _11410;
  float _11411;
  float _11412;
  float _11413;
  float _11414;
  float _11415;
  float _185;
  float _187;
  bool _188;
  float _190;
  float _192;
  float _193;
  float _196;
  float _203;
  float _205;
  float _208;
  float _210;
  float _211;
  float _215;
  float _217;
  float _218;
  float _219;
  float _220;
  float _222;
  float _223;
  float _230;
  float _231;
  float _232;
  float _239;
  float _240;
  float _241;
  float _242;
  float _248;
  float _249;
  float _256;
  float _258;
  float _259;
  float _261;
  float _263;
  float _264;
  float _267;
  float _277;
  float _279;
  float _280;
  float _281;
  float _282;
  float _284;
  float _285;
  float _292;
  float _300;
  float _302;
  float _303;
  float _304;
  int _307;
  int _311;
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
  int _517;
  int _521;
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
  float _694;
  float _695;
  float _699;
  float _700;
  float _701;
  int _703;
  int _704;
  float _707;
  float _708;
  float _710;
  float _711;
  float _716;
  float _717;
  float4 _723;
  int _730;
  int _734;
  int _738;
  float _742;
  float _743;
  float _744;
  float _746;
  float _747;
  float _748;
  float _749;
  float _753;
  float _755;
  float _760;
  float _762;
  float _763;
  float _764;
  float _765;
  float _766;
  float _768;
  float _770;
  float _772;
  float _781;
  float _787;
  float _793;
  float _795;
  float _796;
  float _797;
  float _802;
  float _804;
  float _806;
  float _807;
  float _808;
  float _809;
  float _811;
  float _838;
  float _840;
  float _844;
  float _845;
  float _847;
  float _857;
  float _864;
  float _876;
  bool _877;
  float _879;
  int _890;
  int _892;
  bool _893;
  int _897;
  bool _899;
  float _913;
  float _914;
  float _915;
  float _917;
  float _918;
  float _919;
  float _921;
  float _922;
  float _923;
  float _925;
  float _926;
  float _927;
  float _931;
  float _935;
  float _939;
  float _941;
  float _947;
  float _951;
  float _954;
  float _957;
  float _962;
  float _991;
  float _996;
  float _997;
  float _999;
  float _1000;
  float _1001;
  float _1002;
  float _1004;
  float _1005;
  int _1007;
  int _1008;
  float _1010;
  float _1011;
  float _1012;
  float _1013;
  float _1015;
  float _1016;
  float _1017;
  float _1018;
  float _1020;
  float _1021;
  float _1022;
  float _1024;
  float _1025;
  float _1026;
  float _1028;
  float _1029;
  float _1030;
  float _1031;
  float _1037;
  float _1061;
  float _1062;
  float _1070;
  float _1075;
  float _1079;
  float _1080;
  bool _1081;
  bool _1082;
  float _1086;
  float _1092;
  float _1095;
  float _1097;
  bool _1100;
  bool _1101;
  bool _1102;
  bool _1103;
  float _1113;
  float _1114;
  float _1125;
  float _1127;
  float _1128;
  float _1129;
  float _1134;
  float _1143;
  float _1146;
  float _1147;
  float _1148;
  float _1159;
  float _1161;
  float _1165;
  float _1172;
  float _1173;
  float _1174;
  float _1177;
  float _1180;
  float _1197;
  float _1198;
  float _1199;
  float _1217;
  float _1221;
  float _1244;
  bool _1247;
  bool _1248;
  bool _1249;
  bool _1250;
  float _1282;
  float _1288;
  int _1299;
  bool _1308;
  bool _1314;
  int _1316;
  uint _1319;
  float _1321;
  float _1344;
  float _1351;
  float _1352;
  float _1354;
  float _1355;
  float _1357;
  float _1358;
  float _1359;
  float _1360;
  float _1361;
  float _1364;
  float _1366;
  float _1367;
  float _1368;
  float _1371;
  float _1374;
  float _1382;
  float _1389;
  bool _1390;
  float _1414;
  float4 _1421;
  float _1426;
  float _1427;
  float _1428;
  float4 _1457;
  float _1472;
  float _1473;
  float _1475;
  float _1476;
  float _1478;
  float _1480;
  float _1481;
  float _1482;
  float _1483;
  float _1484;
  float _1485;
  float _1487;
  float _1488;
  float _1489;
  float _1491;
  float _1492;
  float _1493;
  float _1495;
  float _1496;
  float _1497;
  float _1499;
  float _1500;
  float _1501;
  float _1505;
  float _1509;
  float _1513;
  float _1514;
  float _1515;
  bool _1526;
  float _1539;
  float _1540;
  float _1541;
  float _1542;
  float _1543;
  float _1544;
  float _1546;
  float _1547;
  float _1548;
  float _1550;
  float _1551;
  float _1552;
  float _1554;
  float _1555;
  float _1556;
  float _1558;
  float _1559;
  float _1560;
  float _1564;
  float _1568;
  float _1572;
  bool _1583;
  float _1610;
  float _1611;
  float _1612;
  float _1614;
  float _1615;
  float _1616;
  float _1618;
  float _1619;
  float _1620;
  float _1622;
  float _1623;
  float _1624;
  float _1628;
  float _1632;
  float _1636;
  float _1656;
  float _1663;
  float _1664;
  float _1665;
  float _1667;
  float _1668;
  float _1669;
  float _1670;
  float _1671;
  float _1673;
  float _1675;
  float _1680;
  float _1681;
  float _1684;
  float _1685;
  float _1689;
  float _1690;
  float _1692;
  float _1693;
  float _1694;
  float _1695;
  float _1701;
  float _1707;
  float _1713;
  float _1715;
  float _1716;
  float _1717;
  float _1721;
  float _1722;
  float _1723;
  float _1725;
  float _1726;
  float _1727;
  float _1728;
  float _1729;
  float _1730;
  float _1731;
  float _1738;
  float _1739;
  float _1742;
  float _1745;
  float _1759;
  float _1761;
  float _1765;
  float _1766;
  float _1768;
  float _1778;
  float _1785;
  float _1790;
  float _1792;
  float _1793;
  float _1798;
  float _1807;
  float _1809;
  float _1810;
  float _1811;
  float _1813;
  float _1817;
  float _1818;
  float _1819;
  float _1827;
  float _1834;
  float _1835;
  float _1836;
  float _1860;
  float _1867;
  float _1880;
  float _1889;
  int _1893;
  bool _1895;
  float _1910;
  float _1911;
  float _1912;
  float _1914;
  float _1915;
  float _1916;
  float _1918;
  float _1919;
  float _1920;
  float _1922;
  float _1923;
  float _1924;
  float _1928;
  float _1932;
  float _1936;
  float _1938;
  float _1944;
  float _1948;
  float _1951;
  float _1954;
  float _1959;
  float _1988;
  float _1989;
  float _1990;
  float _1992;
  float _1993;
  float _1994;
  float _1995;
  float _1997;
  float _1998;
  float _1999;
  float _2000;
  int _2002;
  int _2003;
  float _2005;
  float _2006;
  float _2007;
  float _2008;
  float _2010;
  float _2011;
  float _2012;
  float _2013;
  float _2015;
  float _2016;
  float _2017;
  float _2018;
  float _2020;
  float _2021;
  float _2022;
  float _2024;
  float _2025;
  float _2026;
  float _2027;
  float _2029;
  float _2030;
  float _2031;
  float _2037;
  float _2061;
  float _2062;
  float _2070;
  float _2075;
  float _2079;
  float _2080;
  bool _2081;
  bool _2082;
  float _2086;
  float _2092;
  float _2095;
  float _2097;
  bool _2100;
  bool _2101;
  bool _2102;
  bool _2103;
  float _2113;
  float _2114;
  float _2125;
  float _2127;
  float _2128;
  float _2129;
  float _2134;
  float _2143;
  float _2146;
  float _2147;
  float _2148;
  float _2159;
  float _2161;
  float _2165;
  float _2172;
  float _2173;
  float _2174;
  float _2177;
  float _2180;
  float _2197;
  float _2198;
  float _2199;
  float _2217;
  float _2221;
  float _2244;
  bool _2247;
  bool _2248;
  bool _2249;
  bool _2250;
  float _2282;
  float _2288;
  float _2293;
  float _2300;
  float _2304;
  float _2330;
  int _2343;
  float _2352;
  float _2366;
  float _2375;
  float _2383;
  float _2384;
  float _2385;
  float _2388;
  float _2392;
  float _2394;
  float _2395;
  float _2396;
  float _2397;
  float _2398;
  float _2399;
  float _2400;
  float _2401;
  float _2403;
  float _2404;
  float _2427;
  float _2433;
  float _2435;
  int _2441;
  int _2443;
  float _2466;
  float _2467;
  float _2468;
  float _2470;
  float _2471;
  float _2472;
  float _2474;
  float _2475;
  float _2476;
  float _2478;
  float _2479;
  float _2480;
  float _2482;
  float _2483;
  float _2484;
  float _2485;
  float _2487;
  float _2489;
  float _2490;
  float _2492;
  float _2493;
  float _2494;
  float _2498;
  float _2502;
  float _2506;
  float _2508;
  float _2512;
  float _2513;
  float _2514;
  float _2515;
  float _2516;
  float _2517;
  float _2518;
  float _2529;
  float _2532;
  float _2533;
  float _2536;
  float _2538;
  float _2545;
  float _2555;
  float _2561;
  float _2569;
  int _2596;
  float _2609;
  float _2627;
  float _2629;
  float _2636;
  float _2637;
  float _2638;
  float _2639;
  float _2646;
  float _2652;
  float _2653;
  float _2659;
  float _2667;
  float _2668;
  float _2671;
  float _2672;
  bool _2673;
  float _2699;
  float _2706;
  float _2707;
  float _2709;
  bool _2712;
  float _2713;
  float _2714;
  float _2715;
  bool _2716;
  float _2725;
  float _2728;
  float _2734;
  float _2755;
  float _2756;
  float _2761;
  float _2763;
  float _2765;
  float _2771;
  float _2774;
  float _2775;
  float _2779;
  int _2790;
  float _2807;
  float _2808;
  float _2809;
  float _2811;
  float _2812;
  float _2813;
  float _2815;
  float _2816;
  float _2817;
  float _2819;
  float _2820;
  float _2821;
  float _2825;
  float _2829;
  float _2833;
  float2 _2857;
  int _2865;
  float _2878;
  float _2884;
  float _2919;
  float _2920;
  float _2921;
  float _2923;
  float _2924;
  float _2925;
  float _2927;
  float _2928;
  float _2929;
  float _2931;
  float _2932;
  float _2933;
  float _2937;
  float _2941;
  float _2945;
  float _2948;
  float _2951;
  float _2954;
  float _2955;
  float _2961;
  float _2967;
  float _2982;
  float _2983;
  float _2984;
  float _2988;
  float _2989;
  float _2990;
  float _2994;
  float _2995;
  float _2996;
  float _3007;
  float _3008;
  float _3012;
  float _3013;
  float _3015;
  int _3017;
  float _3020;
  float _3021;
  float _3026;
  float _3031;
  float _3032;
  float _3033;
  float _3035;
  float _3056;
  float _3059;
  float _3060;
  float _3061;
  float _3064;
  float _3069;
  float _3072;
  float _3075;
  float _3079;
  float _3082;
  int _3097;
  float _3107;
  float _3111;
  int _3132;
  float _3133;
  float _3137;
  float _3141;
  float _3142;
  float _3143;
  float _3145;
  float _3146;
  float _3147;
  float _3148;
  float _3152;
  float _3154;
  float _3158;
  float _3162;
  float _3163;
  bool _3164;
  float _3178;
  float _3180;
  float _3182;
  float _3183;
  float _3184;
  float _3185;
  float _3186;
  float _3187;
  float _3188;
  float _3194;
  float _3201;
  float _3207;
  float _3209;
  float _3210;
  float _3211;
  float _3215;
  float _3216;
  float _3217;
  float _3219;
  float _3220;
  float _3222;
  float _3223;
  float _3224;
  float _3225;
  float _3226;
  float _3233;
  float _3234;
  float _3237;
  float _3240;
  float _3254;
  float _3256;
  float _3260;
  float _3261;
  float _3263;
  float _3273;
  float _3280;
  float _3285;
  float _3287;
  float _3288;
  float _3293;
  float _3302;
  float _3304;
  float _3305;
  float _3306;
  float _3308;
  float _3312;
  float _3313;
  float _3314;
  float _3322;
  float _3330;
  float _3331;
  float _3332;
  float _3333;
  float _3359;
  float _3360;
  float _3365;
  float _3370;
  float _3375;
  int _3394;
  int _3396;
  int _3400;
  bool _3402;
  float _3414;
  float _3415;
  float _3416;
  float _3418;
  float _3419;
  float _3420;
  float _3422;
  float _3423;
  float _3424;
  float _3426;
  float _3427;
  float _3428;
  float _3432;
  float _3436;
  float _3440;
  float _3442;
  float _3448;
  float _3452;
  float _3455;
  float _3458;
  float _3463;
  float _3492;
  float _3493;
  float _3494;
  float _3496;
  float _3497;
  float _3498;
  float _3499;
  float _3501;
  float _3502;
  float _3503;
  float _3504;
  int _3506;
  int _3507;
  float _3509;
  float _3510;
  float _3511;
  float _3512;
  float _3514;
  float _3515;
  float _3516;
  float _3517;
  float _3519;
  float _3520;
  float _3521;
  float _3522;
  float _3524;
  float _3525;
  float _3526;
  float _3528;
  float _3529;
  float _3530;
  float _3531;
  float _3537;
  float _3561;
  float _3562;
  float _3570;
  float _3575;
  float _3579;
  float _3580;
  bool _3581;
  bool _3582;
  float _3586;
  float _3592;
  float _3595;
  float _3597;
  bool _3600;
  bool _3601;
  bool _3602;
  bool _3603;
  float _3613;
  float _3614;
  float _3625;
  float _3627;
  float _3628;
  float _3629;
  float _3634;
  float _3643;
  float _3646;
  float _3647;
  float _3648;
  float _3659;
  float _3661;
  float _3665;
  float _3672;
  float _3673;
  float _3674;
  float _3677;
  float _3680;
  float _3697;
  float _3698;
  float _3699;
  float _3717;
  float _3721;
  float _3744;
  bool _3747;
  bool _3748;
  bool _3749;
  bool _3750;
  float _3782;
  float _3788;
  float _3793;
  float _3801;
  float _3805;
  int _3835;
  float _3843;
  float _3847;
  float _3848;
  float _3862;
  float _3863;
  float _3864;
  float _3865;
  float _3866;
  float _3867;
  float _3868;
  float _3869;
  int _3870;
  float _3875;
  int _3879;
  float _3883;
  float _3884;
  float4 _3892;
  int _3896;
  float _3897;
  float _3898;
  float _3899;
  float _3900;
  float _3904;
  float _3909;
  float _3911;
  float _3913;
  float _3914;
  float _3915;
  float _3916;
  float _3917;
  float _3918;
  float _3919;
  float _3920;
  float _3922;
  float _3928;
  float _3934;
  float _3940;
  float _3942;
  float _3943;
  float _3944;
  float _3948;
  float _3949;
  float _3950;
  float _3952;
  float _3953;
  float _3954;
  float _3955;
  float _3956;
  float _3957;
  float _3958;
  float _3965;
  float _3966;
  float _3969;
  float _3972;
  float _3986;
  float _3988;
  float _3992;
  float _3993;
  float _3995;
  float _4005;
  float _4012;
  float _4017;
  float _4019;
  float _4020;
  float _4025;
  float _4034;
  float _4036;
  float _4037;
  float _4038;
  float _4040;
  float _4044;
  float _4045;
  float _4046;
  float _4054;
  float _4061;
  float _4062;
  float _4063;
  float _4089;
  float _4090;
  float _4097;
  float _4109;
  bool _4110;
  float _4112;
  int _4122;
  bool _4124;
  bool _4127;
  float _4138;
  float _4139;
  float _4140;
  float _4142;
  float _4143;
  float _4144;
  float _4146;
  float _4147;
  float _4148;
  float _4150;
  float _4151;
  float _4152;
  float _4156;
  float _4160;
  float _4164;
  float _4166;
  float _4172;
  float _4176;
  float _4179;
  float _4182;
  float _4187;
  float _4216;
  float _4217;
  float _4218;
  float _4220;
  float _4221;
  float _4222;
  float _4223;
  float _4225;
  float _4226;
  float _4227;
  float _4228;
  int _4230;
  int _4231;
  float _4233;
  float _4234;
  float _4235;
  float _4236;
  float _4238;
  float _4239;
  float _4240;
  float _4241;
  float _4243;
  float _4244;
  float _4245;
  float _4246;
  float _4248;
  float _4249;
  float _4250;
  float _4252;
  float _4253;
  float _4254;
  float _4255;
  float _4261;
  float _4285;
  float _4286;
  float _4294;
  float _4299;
  float _4303;
  float _4304;
  bool _4305;
  bool _4306;
  float _4310;
  float _4316;
  float _4319;
  float _4321;
  bool _4324;
  bool _4325;
  bool _4326;
  bool _4327;
  float _4337;
  float _4338;
  float _4349;
  float _4351;
  float _4352;
  float _4353;
  float _4358;
  float _4367;
  float _4370;
  float _4371;
  float _4372;
  float _4383;
  float _4385;
  float _4389;
  float _4396;
  float _4397;
  float _4398;
  float _4401;
  float _4404;
  float _4421;
  float _4422;
  float _4423;
  float _4441;
  float _4445;
  float _4468;
  bool _4471;
  bool _4472;
  bool _4473;
  bool _4474;
  float _4506;
  float _4512;
  float _4517;
  float _4526;
  float _4530;
  int _4560;
  float _4569;
  float _4570;
  float _4571;
  float _4575;
  float _4580;
  float _4587;
  float _4593;
  float _4599;
  float _4601;
  float _4602;
  float _4603;
  float _4607;
  float _4608;
  float _4609;
  float _4611;
  float _4612;
  float _4613;
  float _4614;
  float _4615;
  float _4616;
  float _4617;
  float _4624;
  float _4625;
  float _4628;
  float _4631;
  float _4645;
  float _4647;
  float _4651;
  float _4652;
  float _4654;
  float _4664;
  float _4671;
  float _4676;
  float _4678;
  float _4679;
  float _4684;
  float _4693;
  float _4695;
  float _4696;
  float _4697;
  float _4699;
  float _4703;
  float _4704;
  float _4705;
  float _4713;
  float _4720;
  float _4721;
  float _4722;
  float _4748;
  float _4749;
  float _4756;
  float _4769;
  bool _4781;
  float _4792;
  float _4793;
  float _4794;
  float _4796;
  float _4797;
  float _4798;
  float _4800;
  float _4801;
  float _4802;
  float _4804;
  float _4805;
  float _4806;
  float _4810;
  float _4814;
  float _4818;
  float _4820;
  float _4826;
  float _4830;
  float _4833;
  float _4836;
  float _4841;
  float _4870;
  float _4871;
  float _4872;
  float _4874;
  float _4875;
  float _4876;
  float _4877;
  float _4879;
  float _4880;
  float _4881;
  float _4882;
  int _4884;
  int _4885;
  float _4887;
  float _4888;
  float _4889;
  float _4890;
  float _4892;
  float _4893;
  float _4894;
  float _4895;
  float _4897;
  float _4898;
  float _4899;
  float _4900;
  float _4902;
  float _4903;
  float _4904;
  float _4906;
  float _4907;
  float _4908;
  float _4909;
  float _4915;
  float _4939;
  float _4940;
  float _4948;
  float _4953;
  float _4957;
  float _4958;
  bool _4959;
  bool _4960;
  float _4964;
  float _4970;
  float _4973;
  float _4975;
  bool _4978;
  bool _4979;
  bool _4980;
  bool _4981;
  float _4991;
  float _4992;
  float _5003;
  float _5005;
  float _5006;
  float _5007;
  float _5012;
  float _5021;
  float _5024;
  float _5025;
  float _5026;
  float _5037;
  float _5039;
  float _5043;
  float _5050;
  float _5051;
  float _5052;
  float _5055;
  float _5058;
  float _5075;
  float _5076;
  float _5077;
  float _5095;
  float _5099;
  float _5122;
  bool _5125;
  bool _5126;
  bool _5127;
  bool _5128;
  float _5160;
  float _5166;
  float _5171;
  float _5180;
  float _5184;
  int _5214;
  float _5229;
  float _5230;
  float _5233;
  float _5241;
  float _5243;
  float _5250;
  float _5275;
  float2 _5278;
  float _5281;
  float2 _5305;
  float _5309;
  float _5310;
  float _5311;
  bool _5315;
  float _5317;
  float _5331;
  float _5337;
  float _5346;
  float _5364;
  float _5369;
  float _5370;
  float _5371;
  float _5372;
  float _5373;
  float _5374;
  int _5378;
  float _5381;
  float _5384;
  float _5386;
  float _5390;
  float _5391;
  float _5393;
  float _5394;
  float _5395;
  float _5397;
  float _5402;
  float _5403;
  float _5404;
  float _5405;
  float _5406;
  float _5407;
  float _5408;
  float _5410;
  float _5411;
  float _5413;
  float _5414;
  float _5419;
  float _5420;
  float _5421;
  float _5434;
  float _5435;
  float _5436;
  float _5437;
  float _5438;
  float _5439;
  float _5440;
  float _5441;
  float _5448;
  float _5452;
  float _5456;
  float _5458;
  float _5465;
  float _5466;
  float _5472;
  float _5479;
  float _5481;
  float _5482;
  float _5483;
  float _5485;
  float _5495;
  float _5502;
  float _5505;
  float _5508;
  float _5511;
  float _5528;
  float _5529;
  float _5530;
  float _5541;
  float _5550;
  float _5551;
  float _5552;
  float _5571;
  float _5589;
  float _5594;
  float _5597;
  float _5602;
  float _5605;
  float _5610;
  float _5611;
  float _5613;
  float _5614;
  float _5615;
  float _5617;
  float _5619;
  float _5624;
  float _5625;
  float _5626;
  float _5643;
  float _5654;
  float _5660;
  float _5666;
  float _5683;
  float _5691;
  float _5699;
  float _5702;
  float _5703;
  float _5704;
  float _5717;
  float _5718;
  float _5721;
  float _5722;
  float _5729;
  float _5730;
  float _5731;
  float _5749;
  float _5751;
  float _5752;
  float _5756;
  float _5760;
  float _5773;
  float _5774;
  float _5781;
  float _5782;
  float _5783;
  float _5815;
  uint _5847;
  float _5855;
  float _5858;
  float _5860;
  float _5861;
  float _5865;
  float _5877;
  float _5890;
  float _5891;
  float _5892;
  float _5894;
  float _5895;
  float _5896;
  float _5897;
  float _5901;
  float _5902;
  float _5905;
  float _5906;
  float4 _5910;
  float _5919;
  float _5922;
  float _5926;
  float _5935;
  float _5936;
  float _5938;
  float _5939;
  float _5964;
  int _5967;
  float _5976;
  float _5979;
  float _5980;
  float _5981;
  float _5983;
  float _5984;
  float _5986;
  float _5987;
  float _5988;
  float _5989;
  float _5990;
  float _5993;
  float _5995;
  float _5996;
  float _5997;
  float _6000;
  float _6003;
  float _6011;
  float _6018;
  bool _6019;
  float _6043;
  float4 _6051;
  float _6056;
  float _6057;
  float _6058;
  float4 _6087;
  float _6102;
  float _6103;
  float _6104;
  float _6106;
  float _6107;
  float _6108;
  float _6109;
  float _6110;
  float _6112;
  float _6114;
  float _6119;
  float _6120;
  float _6122;
  float _6123;
  float _6124;
  float _6125;
  float _6128;
  float _6129;
  float _6131;
  float _6135;
  float _6136;
  float _6138;
  float _6140;
  float _6141;
  float _6142;
  float _6143;
  float _6144;
  float _6145;
  float _6147;
  float _6148;
  float _6155;
  float _6162;
  float _6167;
  float _6169;
  float _6170;
  float _6171;
  float _6175;
  float _6176;
  float _6177;
  float _6179;
  float _6180;
  float _6181;
  float _6182;
  float _6183;
  float _6190;
  float _6191;
  float _6194;
  float _6197;
  float _6211;
  float _6213;
  float _6217;
  float _6218;
  float _6219;
  float _6229;
  float _6236;
  float _6241;
  float _6243;
  float _6244;
  float _6249;
  float _6258;
  float _6260;
  float _6261;
  float _6262;
  float _6264;
  float _6268;
  float _6269;
  float _6270;
  float _6278;
  float _6285;
  float _6286;
  float _6287;
  float _6311;
  float _6318;
  float _6330;
  float _6333;
  int _6344;
  int _6346;
  int _6351;
  bool _6353;
  float _6365;
  float _6366;
  float _6367;
  float _6369;
  float _6370;
  float _6371;
  float _6373;
  float _6374;
  float _6375;
  float _6377;
  float _6378;
  float _6379;
  float _6383;
  float _6387;
  float _6391;
  float _6393;
  float _6399;
  float _6403;
  float _6406;
  float _6409;
  float _6414;
  float _6443;
  float _6444;
  float _6445;
  float _6447;
  float _6448;
  float _6449;
  float _6450;
  float _6452;
  float _6453;
  float _6454;
  float _6455;
  int _6457;
  int _6458;
  float _6460;
  float _6461;
  float _6462;
  float _6463;
  float _6465;
  float _6466;
  float _6467;
  float _6468;
  float _6470;
  float _6471;
  float _6472;
  float _6473;
  float _6475;
  float _6476;
  float _6477;
  float _6479;
  float _6480;
  float _6481;
  float _6482;
  float _6488;
  float _6512;
  float _6513;
  float _6521;
  float _6526;
  float _6530;
  float _6531;
  bool _6532;
  bool _6533;
  float _6537;
  float _6543;
  float _6546;
  float _6548;
  bool _6551;
  bool _6552;
  bool _6553;
  bool _6554;
  float _6564;
  float _6565;
  float _6576;
  float _6578;
  float _6579;
  float _6580;
  float _6585;
  float _6594;
  float _6597;
  float _6598;
  float _6599;
  float _6610;
  float _6612;
  float _6616;
  float _6623;
  float _6624;
  float _6625;
  float _6628;
  float _6631;
  float _6648;
  float _6649;
  float _6650;
  float _6668;
  float _6672;
  float _6695;
  bool _6698;
  bool _6699;
  bool _6700;
  bool _6701;
  float _6733;
  float _6739;
  float _6744;
  float _6751;
  float _6755;
  int _6785;
  float _6794;
  float _6795;
  float _6798;
  float _6802;
  float _6804;
  float _6805;
  float _6806;
  float _6807;
  float _6808;
  float _6809;
  float _6830;
  float _6836;
  float _6838;
  float _6843;
  float _6846;
  float _6851;
  float _6855;
  float _6856;
  float _6858;
  bool _6861;
  float _6862;
  float _6863;
  float _6864;
  bool _6865;
  float _6874;
  float _6877;
  float _6883;
  float _6904;
  float _6905;
  float _6906;
  float _6911;
  float _6913;
  float _6915;
  float _6921;
  float _6924;
  float _6925;
  float _6929;
  int _6940;
  float _6957;
  float _6958;
  float _6959;
  float _6961;
  float _6962;
  float _6963;
  float _6965;
  float _6966;
  float _6967;
  float _6969;
  float _6970;
  float _6971;
  float _6975;
  float _6979;
  float _6983;
  float2 _7007;
  int _7015;
  float _7028;
  float _7034;
  float _7069;
  float _7070;
  float _7071;
  float _7073;
  float _7074;
  float _7075;
  float _7077;
  float _7078;
  float _7079;
  float _7081;
  float _7082;
  float _7083;
  float _7087;
  float _7091;
  float _7095;
  float _7098;
  float _7101;
  float _7104;
  float _7105;
  float _7111;
  float _7117;
  float _7132;
  float _7133;
  float _7134;
  float _7138;
  float _7139;
  float _7140;
  float _7144;
  float _7145;
  float _7146;
  float _7157;
  float _7158;
  float _7162;
  float _7163;
  float _7165;
  int _7167;
  float _7170;
  float _7171;
  float _7176;
  float _7181;
  float _7182;
  float _7183;
  float _7185;
  float _7206;
  float _7209;
  float _7210;
  float _7211;
  float _7214;
  float _7219;
  float _7222;
  float _7225;
  float _7229;
  float _7232;
  int _7247;
  float _7257;
  float _7261;
  float _7268;
  float _7269;
  int _7294;
  float _7295;
  float _7299;
  float _7303;
  float _7304;
  float _7305;
  float _7307;
  float _7308;
  float _7309;
  float _7310;
  float _7314;
  float _7316;
  float _7320;
  float _7324;
  float _7325;
  bool _7326;
  float _7340;
  float _7342;
  float _7344;
  float _7345;
  float _7346;
  float _7347;
  float _7348;
  float _7349;
  float _7350;
  float _7356;
  float _7363;
  float _7369;
  float _7371;
  float _7372;
  float _7373;
  float _7377;
  float _7378;
  float _7379;
  float _7381;
  float _7382;
  float _7384;
  float _7385;
  float _7386;
  float _7387;
  float _7388;
  float _7395;
  float _7396;
  float _7399;
  float _7402;
  float _7416;
  float _7418;
  float _7422;
  float _7423;
  float _7425;
  float _7435;
  float _7442;
  float _7447;
  float _7449;
  float _7450;
  float _7455;
  float _7464;
  float _7466;
  float _7467;
  float _7468;
  float _7470;
  float _7474;
  float _7475;
  float _7476;
  float _7484;
  float _7492;
  float _7493;
  float _7494;
  float _7495;
  float _7521;
  float _7522;
  float _7527;
  float _7532;
  float _7537;
  int _7556;
  int _7558;
  int _7562;
  bool _7564;
  float _7576;
  float _7577;
  float _7578;
  float _7580;
  float _7581;
  float _7582;
  float _7584;
  float _7585;
  float _7586;
  float _7588;
  float _7589;
  float _7590;
  float _7594;
  float _7598;
  float _7602;
  float _7604;
  float _7610;
  float _7614;
  float _7617;
  float _7620;
  float _7625;
  float _7654;
  float _7655;
  float _7656;
  float _7658;
  float _7659;
  float _7660;
  float _7661;
  float _7663;
  float _7664;
  float _7665;
  float _7666;
  int _7668;
  int _7669;
  float _7671;
  float _7672;
  float _7673;
  float _7674;
  float _7676;
  float _7677;
  float _7678;
  float _7679;
  float _7681;
  float _7682;
  float _7683;
  float _7684;
  float _7686;
  float _7687;
  float _7688;
  float _7690;
  float _7691;
  float _7692;
  float _7693;
  float _7699;
  float _7723;
  float _7724;
  float _7732;
  float _7737;
  float _7741;
  float _7742;
  bool _7743;
  bool _7744;
  float _7748;
  float _7754;
  float _7757;
  float _7759;
  bool _7762;
  bool _7763;
  bool _7764;
  bool _7765;
  float _7775;
  float _7776;
  float _7787;
  float _7789;
  float _7790;
  float _7791;
  float _7796;
  float _7805;
  float _7808;
  float _7809;
  float _7810;
  float _7821;
  float _7823;
  float _7827;
  float _7834;
  float _7835;
  float _7836;
  float _7839;
  float _7842;
  float _7859;
  float _7860;
  float _7861;
  float _7879;
  float _7883;
  float _7906;
  bool _7909;
  bool _7910;
  bool _7911;
  bool _7912;
  float _7944;
  float _7950;
  float _7955;
  float _7963;
  float _7967;
  int _7997;
  float _8005;
  float _8009;
  float _8010;
  float _8024;
  float _8025;
  float _8026;
  float _8027;
  float _8028;
  float _8029;
  float _8030;
  float _8031;
  int _8032;
  float _8037;
  int _8041;
  float _8045;
  float _8046;
  float4 _8054;
  int _8058;
  float _8059;
  float _8060;
  float _8061;
  float _8062;
  float _8066;
  float _8071;
  float _8073;
  float _8075;
  float _8076;
  float _8077;
  float _8078;
  float _8079;
  float _8080;
  float _8081;
  float _8082;
  float _8084;
  float _8090;
  float _8096;
  float _8102;
  float _8104;
  float _8105;
  float _8106;
  float _8110;
  float _8111;
  float _8112;
  float _8114;
  float _8115;
  float _8116;
  float _8117;
  float _8118;
  float _8119;
  float _8120;
  float _8127;
  float _8128;
  float _8131;
  float _8134;
  float _8148;
  float _8150;
  float _8154;
  float _8155;
  float _8157;
  float _8167;
  float _8174;
  float _8179;
  float _8181;
  float _8182;
  float _8187;
  float _8196;
  float _8198;
  float _8199;
  float _8200;
  float _8202;
  float _8206;
  float _8207;
  float _8208;
  float _8216;
  float _8223;
  float _8224;
  float _8225;
  float _8251;
  float _8252;
  float _8259;
  float _8271;
  bool _8272;
  float _8274;
  int _8284;
  bool _8286;
  bool _8289;
  float _8300;
  float _8301;
  float _8302;
  float _8304;
  float _8305;
  float _8306;
  float _8308;
  float _8309;
  float _8310;
  float _8312;
  float _8313;
  float _8314;
  float _8318;
  float _8322;
  float _8326;
  float _8328;
  float _8334;
  float _8338;
  float _8341;
  float _8344;
  float _8349;
  float _8378;
  float _8379;
  float _8380;
  float _8382;
  float _8383;
  float _8384;
  float _8385;
  float _8387;
  float _8388;
  float _8389;
  float _8390;
  int _8392;
  int _8393;
  float _8395;
  float _8396;
  float _8397;
  float _8398;
  float _8400;
  float _8401;
  float _8402;
  float _8403;
  float _8405;
  float _8406;
  float _8407;
  float _8408;
  float _8410;
  float _8411;
  float _8412;
  float _8414;
  float _8415;
  float _8416;
  float _8417;
  float _8423;
  float _8447;
  float _8448;
  float _8456;
  float _8461;
  float _8465;
  float _8466;
  bool _8467;
  bool _8468;
  float _8472;
  float _8478;
  float _8481;
  float _8483;
  bool _8486;
  bool _8487;
  bool _8488;
  bool _8489;
  float _8499;
  float _8500;
  float _8511;
  float _8513;
  float _8514;
  float _8515;
  float _8520;
  float _8529;
  float _8532;
  float _8533;
  float _8534;
  float _8545;
  float _8547;
  float _8551;
  float _8558;
  float _8559;
  float _8560;
  float _8563;
  float _8566;
  float _8583;
  float _8584;
  float _8585;
  float _8603;
  float _8607;
  float _8630;
  bool _8633;
  bool _8634;
  bool _8635;
  bool _8636;
  float _8668;
  float _8674;
  float _8679;
  float _8688;
  float _8692;
  int _8722;
  float _8731;
  float _8732;
  float _8733;
  float _8737;
  float _8742;
  float _8749;
  float _8755;
  float _8761;
  float _8763;
  float _8764;
  float _8765;
  float _8769;
  float _8770;
  float _8771;
  float _8773;
  float _8774;
  float _8775;
  float _8776;
  float _8777;
  float _8778;
  float _8779;
  float _8786;
  float _8787;
  float _8790;
  float _8793;
  float _8807;
  float _8809;
  float _8813;
  float _8814;
  float _8816;
  float _8826;
  float _8833;
  float _8838;
  float _8840;
  float _8841;
  float _8846;
  float _8855;
  float _8857;
  float _8858;
  float _8859;
  float _8861;
  float _8865;
  float _8866;
  float _8867;
  float _8875;
  float _8882;
  float _8883;
  float _8884;
  float _8910;
  float _8911;
  float _8918;
  float _8931;
  bool _8943;
  float _8954;
  float _8955;
  float _8956;
  float _8958;
  float _8959;
  float _8960;
  float _8962;
  float _8963;
  float _8964;
  float _8966;
  float _8967;
  float _8968;
  float _8972;
  float _8976;
  float _8980;
  float _8982;
  float _8988;
  float _8992;
  float _8995;
  float _8998;
  float _9003;
  float _9032;
  float _9033;
  float _9034;
  float _9036;
  float _9037;
  float _9038;
  float _9039;
  float _9041;
  float _9042;
  float _9043;
  float _9044;
  int _9046;
  int _9047;
  float _9049;
  float _9050;
  float _9051;
  float _9052;
  float _9054;
  float _9055;
  float _9056;
  float _9057;
  float _9059;
  float _9060;
  float _9061;
  float _9062;
  float _9064;
  float _9065;
  float _9066;
  float _9068;
  float _9069;
  float _9070;
  float _9071;
  float _9077;
  float _9101;
  float _9102;
  float _9110;
  float _9115;
  float _9119;
  float _9120;
  bool _9121;
  bool _9122;
  float _9126;
  float _9132;
  float _9135;
  float _9137;
  bool _9140;
  bool _9141;
  bool _9142;
  bool _9143;
  float _9153;
  float _9154;
  float _9165;
  float _9167;
  float _9168;
  float _9169;
  float _9174;
  float _9183;
  float _9186;
  float _9187;
  float _9188;
  float _9199;
  float _9201;
  float _9205;
  float _9212;
  float _9213;
  float _9214;
  float _9217;
  float _9220;
  float _9237;
  float _9238;
  float _9239;
  float _9257;
  float _9261;
  float _9284;
  bool _9287;
  bool _9288;
  bool _9289;
  bool _9290;
  float _9322;
  float _9328;
  float _9333;
  float _9342;
  float _9346;
  int _9376;
  float _9391;
  float _9392;
  float _9395;
  float _9403;
  float _9405;
  float _9412;
  float _9437;
  float2 _9440;
  float _9443;
  float2 _9467;
  float _9471;
  float _9472;
  float _9473;
  float _9488;
  float _9489;
  float _9490;
  float _9491;
  float _9492;
  float _9493;
  int _9497;
  float _9500;
  float _9503;
  float _9505;
  float _9509;
  float _9510;
  float _9512;
  float _9513;
  float _9516;
  float _9521;
  float _9522;
  float _9523;
  float _9524;
  float _9525;
  float _9527;
  float _9529;
  float _9532;
  float _9538;
  float _9539;
  float _9540;
  float _9553;
  float _9554;
  float _9555;
  float _9556;
  float _9557;
  float _9558;
  float _9559;
  float _9566;
  float _9570;
  float _9571;
  float _9575;
  float _9579;
  float _9580;
  float _9586;
  float _9593;
  float _9595;
  float _9596;
  float _9597;
  float _9599;
  float _9608;
  float _9615;
  float _9616;
  float _9618;
  float _9620;
  float _9628;
  float _9632;
  float _9640;
  float _9641;
  float _9642;
  float _9653;
  float _9662;
  float _9663;
  float _9664;
  float _9677;
  float _9678;
  float _9679;
  float _9683;
  float _9688;
  float _9693;
  float _9699;
  float _9700;
  float _9704;
  float _9710;
  float _9714;
  float _9720;
  float _9723;
  float _9727;
  float _9736;
  float _9737;
  float _9738;
  float _9751;
  float _9752;
  float _9753;
  float _9754;
  float _9765;
  float _9771;
  float _9777;
  float _9855;
  float _9856;
  float _9857;
  float _9859;
  float _9860;
  float _9861;
  float _9863;
  float _9864;
  float _9870;
  float _9871;
  float _9872;
  float _9873;
  float _9876;
  float _9878;
  float _9880;
  float _9881;
  float _9883;
  float _9885;
  float _9891;
  float _9892;
  float _9898;
  bool _9899;
  float _9923;
  float _9928;
  float4 _9931;
  float4 _9936;
  float _9941;
  float _9943;
  float _9944;
  float _9948;
  float _9954;
  float _9955;
  float _9962;
  float _9963;
  float4 _9968;
  float4 _9973;
  float _9977;
  float _9983;
  float _9984;
  float _9985;
  float _9986;
  float _9989;
  float _9992;
  float _9999;
  float _10005;
  bool _10006;
  float _10030;
  float _10035;
  float4 _10036;
  float4 _10040;
  float4 _10050;
  float4 _10054;
  float _10067;
  float _10068;
  float _10069;
  float _10070;
  float _10071;
  float _10077;
  float _10078;
  float _10079;
  float _10084;
  float _10085;
  float _10087;
  float _10088;
  float _10089;
  float _10090;
  float _10091;
  float _10112;
  float _10113;
  float _10114;
  float _10115;
  float _10116;
  float _10117;
  bool _10118;
  bool _10124;
  float _10160;
  float _10166;
  float _10173;
  float _10178;
  float _10185;
  float _10186;
  float _10187;
  float _10190;
  int _10192;
  float _10204;
  float _10205;
  float _10210;
  float _10211;
  float _10213;
  float _10217;
  float _10220;
  float _10223;
  float _10229;
  float _10230;
  float _10231;
  float _10251;
  float _10252;
  float _10253;
  float _10255;
  float _10282;
  float4 _10283;
  float4 _10287;
  float _10292;
  float _10293;
  float _10303;
  float4 _10307;
  float4 _10311;
  float _10342;
  float4 _10343;
  float4 _10347;
  float4 _10357;
  float4 _10361;
  float _10386;
  float _10387;
  float _10444;
  float _10445;
  float _10447;
  float _10449;
  float _10453;
  float _10454;
  float _10456;
  float _10457;
  float _10458;
  float _10460;
  float _10461;
  float _10462;
  float _10468;
  float _10469;
  float _10470;
  float _10471;
  float _10474;
  float _10476;
  float _10478;
  float _10479;
  float _10481;
  float _10483;
  float _10489;
  float _10490;
  float _10496;
  bool _10497;
  float _10521;
  float _10526;
  float4 _10529;
  float4 _10534;
  float _10539;
  float _10541;
  float _10542;
  float _10546;
  float _10552;
  float _10553;
  float _10560;
  float _10561;
  float4 _10566;
  float4 _10571;
  float _10575;
  float _10581;
  float _10582;
  float _10583;
  float _10584;
  float _10587;
  float _10590;
  float _10597;
  float _10603;
  bool _10604;
  float _10628;
  float _10633;
  float4 _10634;
  float4 _10638;
  float4 _10648;
  float4 _10652;
  float _10665;
  float _10666;
  float _10667;
  float _10668;
  float _10669;
  float _10670;
  float _10676;
  float _10677;
  float _10678;
  float _10683;
  float _10684;
  float _10686;
  float _10687;
  float _10688;
  float _10689;
  float _10690;
  float _10711;
  float _10712;
  float _10713;
  float _10714;
  float _10715;
  float _10716;
  bool _10717;
  bool _10723;
  float _10759;
  float _10765;
  float _10772;
  float _10777;
  float _10784;
  float _10785;
  float _10786;
  float _10789;
  int _10791;
  float _10803;
  float _10804;
  float _10809;
  float _10810;
  float _10811;
  float _10815;
  float _10818;
  float _10821;
  float _10827;
  float _10828;
  float _10829;
  float _10849;
  float _10850;
  float _10851;
  float _10853;
  float _10880;
  float4 _10881;
  float4 _10885;
  float _10890;
  float _10891;
  float _10901;
  float4 _10905;
  float4 _10909;
  float _10940;
  float4 _10941;
  float4 _10945;
  float4 _10955;
  float4 _10959;
  float _10984;
  float _10985;
  int _11028;
  float _11041;
  float _11042;
  float _11048;
  float _11053;
  float _11054;
  float _11059;
  float _11070;
  float _11071;
  float _11072;
  float _11091;
  float _11092;
  float _11093;
  float _11094;
  float _11095;
  float _11096;
  float _11131;
  float _11134;
  float _11135;
  float _11136;
  float _11138;
  float _11140;
  float _11142;
  float _11143;
  float _11150;
  float _11153;
  float _11154;
  float _11160;
  float _11161;
  float _11162;
  float _11164;
  float _11180;
  float _11182;
  int _11184;
  float _11189;
  float _11192;
  float _11195;
  float _11196;
  float _11197;
  float _11198;
  float _11201;
  float _11224;
  float _11237;
  float _11248;
  float _11250;
  float _11251;
  float _11253;
  float _11263;
  float _11264;
  float _11266;
  float _11267;
  float _11268;
  float _11277;
  float _11280;
  float _11283;
  float _11284;
  float _11290;
  float _11291;
  float _11292;
  float _11294;
  float _11296;
  float _11297;
  float _11316;
  float _11318;
  int _11320;
  float _11324;
  float _11325;
  float _11328;
  float _11329;
  float _11332;
  float _11335;
  float _11338;
  float _11339;
  float _11340;
  float _11341;
  float _11344;
  float _11367;
  float _11380;
  float _11396;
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
    _188 = (_187 == 0.0f);
    if (!_188) {
      _190 = _atmosphereSeaBaseline;
      _192 = _viewPos.y;
      _193 = _underwaterExtinctionStartDepth;
      _196 = _underwaterExtinctionEndDepth;
      _201 = saturate(((_190 - _193) - _192) / (_196 - _193));  // [sem: expr_sat]
    } else {
      _201 = 0.0f;  // [sem: expr_sat]
    }
    _203 = _underwatertExtinctionScale.x;
    _205 = -0.0f - (_203 * _187);
    _208 = _exposure0.x;
    _210 = _inverseExposureBoostMax;
    _211 = min(_210, max(1.0f, _208));
    _215 = exp2(((_201 * _205) / _211) * 1.442695f) * _185;
    _217 = _sunDirection.x;
    _218 = _sunDirection.y;
    _219 = _sunDirection.z;
    _220 = dot(float3(_132, _133, _134), float3(_217, _218, _219));
    _222 = _cloudPhaseConstFront;
    _223 = _222 * _222;
    _230 = (_220 * _220) + 1.0f;
    _231 = _223 + 1.0f;
    _232 = _220 * 2.0f;
    _239 = (((1.0f - _223) * 3.0f) / ((_223 + 2.0f) * 2.0f)) * 0.07957747f;
    _240 = (_230 / exp2(log2(_231 - (_222 * _232)) * 1.5f)) * _239;
    _241 = _cloudPhaseConstBack;
    _242 = _241 * _241;
    _248 = _242 + 1.0f;
    _249 = _241 * -2.0f;
    _256 = (((1.0f - _242) * 3.0f) / ((_242 + 2.0f) * 2.0f)) * 0.039788734f;
    _258 = ((_230 / exp2(log2(_248 - (_249 * _220)) * 1.5f)) * _256) + _240;
    _259 = _precomputedAmbient7.w;
    if (!_188) {
      _261 = _atmosphereSeaBaseline;
      _263 = _viewPos.y;
      _264 = _underwaterExtinctionStartDepth;
      _267 = _underwaterExtinctionEndDepth;
      _272 = saturate(((_261 - _264) - _263) / (_267 - _264));  // [sem: expr_sat]
    } else {
      _272 = 0.0f;  // [sem: expr_sat]
    }
    _277 = exp2(((_272 * _205) / _211) * 1.442695f) * _259;
    _279 = _moonDirection.x;
    _280 = _moonDirection.y;
    _281 = _moonDirection.z;
    _282 = dot(float3(_132, _133, _134), float3(_279, _280, _281));
    _284 = (_282 * _282) + 1.0f;
    _285 = _282 * 2.0f;
    _292 = (_284 / exp2(log2(_231 - (_285 * _222)) * 1.5f)) * _239;
    _300 = ((_284 / exp2(log2(_248 - (_249 * _282)) * 1.5f)) * _256) + _292;
    _302 = _cloudVisibleRange;
    _303 = min(_302, _153);
    _304 = select(_148, _181, _131);
    bool __defer_271_9835 = false;
    bool __defer_271_9820 = false;
    if (_150 > 0.5f) {
      _307 = _cloudDensityVolumeInfo.x;
      if (!((uint)((int)((uint)((uint)(_307)) + (uint)(-1))) > (uint)15)) {
        _311 = _cloudDensityVolumeInfo.y;
        if ((_311 & 1) == 0) {
          _513 = 0.0f;
          _514 = 3.4028235e+38f;
          _515 = ((int)((uint)((uint)(1) << (_307 & 31)) + (uint)(-1)));
        } else {
          _320 = 0;
          _321 = 3.4028235e+38f;
          _322 = 0.0f;
          _323 = 0;
          while(true) {
            if ((uint)_320 < (uint)_307) {
              _328 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_320]._relativeWorldToLocal)[0].x;
              _329 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_320]._relativeWorldToLocal)[1].x;
              _330 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_320]._relativeWorldToLocal)[2].x;
              _332 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_320]._relativeWorldToLocal)[0].y;
              _333 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_320]._relativeWorldToLocal)[1].y;
              _334 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_320]._relativeWorldToLocal)[2].y;
              _336 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_320]._relativeWorldToLocal)[0].z;
              _337 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_320]._relativeWorldToLocal)[1].z;
              _338 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_320]._relativeWorldToLocal)[2].z;
              _340 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_320]._relativeWorldToLocal)[0].w;
              _341 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_320]._relativeWorldToLocal)[1].w;
              _342 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_320]._relativeWorldToLocal)[2].w;
              _346 = mad(_336, _157, mad(_332, _156, (_328 * _155))) + _340;
              _350 = mad(_337, _157, mad(_333, _156, (_329 * _155))) + _341;
              _354 = mad(_338, _157, mad(_334, _156, (_330 * _155))) + _342;
              _357 = mad(_336, _134, mad(_332, _133, (_328 * _132)));
              _360 = mad(_337, _134, mad(_333, _133, (_329 * _132)));
              _363 = mad(_338, _134, mad(_334, _133, (_330 * _132)));
              _364 = abs(_357);
              bool __defer_325_369 = false;
              if (!(_364 < 1e-06f) || !(abs(_346) > 0.5f)) {
                __defer_325_369 = true;
              } else {
                _503 = _321;
                _504 = _322;
                _505 = _323;
              }
              if (__defer_325_369) {
                _370 = abs(_360);
                bool __defer_369_375 = false;
                if (!(_370 < 1e-06f) || !(abs(_350) > 0.5f)) {
                  __defer_369_375 = true;
                } else {
                  _503 = _321;
                  _504 = _322;
                  _505 = _323;
                }
                if (__defer_369_375) {
                  _376 = abs(_363);
                  bool __defer_375_381 = false;
                  if (!(_376 < 1e-06f) || !(abs(_354) > 0.5f)) {
                    __defer_375_381 = true;
                  } else {
                    _503 = _321;
                    _504 = _322;
                    _505 = _323;
                  }
                  if (__defer_375_381) {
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
                        bool __defer_467_493 = false;
                        if (_470 < 1e-12f) {
                          _494 = (_473 < 0.0f);
                          _495 = _416;
                          _496 = _417;
                          __defer_467_493 = true;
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
                            __defer_467_493 = true;
                          } else {
                            _503 = _321;
                            _504 = _322;
                            _505 = _323;
                          }
                        }
                        if (__defer_467_493) {
                          if (_494) {
                            _503 = min(_321, _495);
                            _504 = max(_322, _496);
                            _505 = ((int)(_323) | (int)((int)((uint)(1) << _320)));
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
                  }
                }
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
      _517 = _heightFogDensityVolumeInfo.x;
      if (!((uint)((int)((uint)((uint)(_517)) + (uint)(-1))) > (uint)15)) {
        _521 = _heightFogDensityVolumeInfo.y;
        if ((_521 & 1) == 0) {
          _645 = 0.0f;
          _646 = 3.4028235e+38f;
          _647 = ((int)((uint)((uint)(1) << (_517 & 31)) + (uint)(-1)));
        } else {
          _530 = 0;
          _531 = 3.4028235e+38f;
          _532 = 0.0f;
          _533 = 0;
          while(true) {
            if ((uint)_530 < (uint)_517) {
              _538 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_530]._relativeWorldToLocal)[0].x;
              _539 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_530]._relativeWorldToLocal)[1].x;
              _540 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_530]._relativeWorldToLocal)[2].x;
              _542 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_530]._relativeWorldToLocal)[0].y;
              _543 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_530]._relativeWorldToLocal)[1].y;
              _544 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_530]._relativeWorldToLocal)[2].y;
              _546 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_530]._relativeWorldToLocal)[0].z;
              _547 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_530]._relativeWorldToLocal)[1].z;
              _548 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_530]._relativeWorldToLocal)[2].z;
              _550 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_530]._relativeWorldToLocal)[0].w;
              _551 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_530]._relativeWorldToLocal)[1].w;
              _552 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_530]._relativeWorldToLocal)[2].w;
              _556 = mad(_546, _157, mad(_542, _156, (_538 * _155))) + _550;
              _560 = mad(_547, _157, mad(_543, _156, (_539 * _155))) + _551;
              _564 = mad(_548, _157, mad(_544, _156, (_540 * _155))) + _552;
              _567 = mad(_546, _134, mad(_542, _133, (_538 * _132)));
              _570 = mad(_547, _134, mad(_543, _133, (_539 * _132)));
              _573 = mad(_548, _134, mad(_544, _133, (_540 * _132)));
              _574 = abs(_567);
              bool __defer_535_579 = false;
              if (!(_574 < 1e-06f) || !(abs(_556) > 0.5f)) {
                __defer_535_579 = true;
              } else {
                _635 = _531;
                _636 = _532;
                _637 = _533;
              }
              if (__defer_535_579) {
                _580 = abs(_570);
                bool __defer_579_585 = false;
                if (!(_580 < 1e-06f) || !(abs(_560) > 0.5f)) {
                  __defer_579_585 = true;
                } else {
                  _635 = _531;
                  _636 = _532;
                  _637 = _533;
                }
                if (__defer_579_585) {
                  _586 = abs(_573);
                  bool __defer_585_591 = false;
                  if (!(_586 < 1e-06f) || !(abs(_564) > 0.5f)) {
                    __defer_585_591 = true;
                  } else {
                    _635 = _531;
                    _636 = _532;
                    _637 = _533;
                  }
                  if (__defer_585_591) {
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
                  }
                }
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
      _653 = log2(exp2(log2(max(1.0f, (_302 * 0.00033333333f))) * 0.0033333334f));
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
        _694 = _distanceScale;
        _695 = _694 * _690;
        _699 = (_692 * _132) + _155;
        _700 = (_692 * _133) + _156;
        _701 = (_692 * _134) + _157;
        _703 = _climateTextureSize.x;
        _704 = _climateTextureSize.y;
        _707 = (float)((int)((int)(_703) >> 1));
        _708 = (float)((int)((int)(_704) >> 1));
        _710 = _climateTextureOnePixelMeter.x;
        _711 = _climateTextureOnePixelMeter.y;
        _716 = (float)((int)(_703));
        _717 = (float)((int)(_704));
        // [sem: _3__36__0__0__g_climateTex2_sampleLod]
        _723 = __3__36__0__0__g_climateTex2.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_707 + (_699 / _710)) / _716), (1.0f - ((_708 + (_701 / _711)) / _717))), 0.0f);
        _730 = select(and((_692 >= _513), (_692 <= _514)), _515, 0);
        _734 = select(and((_688 >= _513), (_688 <= _514)), _515, 0);
        _738 = select(and((_692 >= _645), (_692 <= _646)), _647, 0);
        _742 = (_688 * _132) + _155;
        _743 = (_688 * _133) + _156;
        _744 = (_688 * _134) + _157;
        _746 = _viewPos.x;
        _747 = _viewPos.z;
        _748 = _742 - _746;
        _749 = _744 - _747;
        _753 = sqrt((_748 * _748) + (_749 * _749));
        _755 = _cloudAltitude;
        _760 = _755 - (max(((_753 * _753) + -400000.0f), 0.0f) * 1e-06f);
        _762 = _cloudAlpha;
        _763 = _cloudBaseScale;
        _764 = _763 * 0.0004f;
        _765 = _cloudBaseContrast;
        _766 = _765 * 10.0f;
        _768 = _cloudThickness;
        _770 = _earthRadius;
        _772 = _770 + _743;
        _781 = ((sqrt(((_744 * _744) + (_742 * _742)) + (_772 * _772)) - _760) - _770) / _768;
        if (!or((_781 < 0.0f), (_781 > 1.0f))) {
          _787 = _cloudBaseDensity;
          _793 = _cloudSeed;
          _795 = _time.x;
          _796 = _cloudFlow;
          _797 = _cloudScrollMultiplier;
          _802 = _764 * _742;
          _804 = _764 * _744;
          _806 = ((_764 * (_743 - _760)) - _793) - (((_797 * 0.001f) * _796) * _795);
          _807 = _cloudScroll.x;
          _808 = _cloudScroll.y;
          _809 = _764 * _807;
          _811 = _764 * _808;
          _838 = 1.0f - sqrt(saturate((1.0f - _781) * 1.4285715f));
          _840 = saturate(_781 * 10.0f);  // [sem: expr_sat]
          _844 = max((_838 * 0.5f), ((_838 * _838) * _838));
          _845 = _766 + 1.0f;
          _847 = (_723.x + -1.55f) + (saturate((_787 * 0.5f) + 0.175f) * 3.0f);
          _857 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((((_802 * 0.7f) + 0.37f) - (_811 * 0.3600427f)) - (_809 * 0.9863413f)), (_806 + 0.29f), ((((_804 * 0.7f) + 0.71f) - (_811 * 0.9863413f)) + (_809 * 0.3600427f))), 0.0f)).x) + -0.5f) + (_847 / _845)) * ((_765 * 12.857142f) + 1.2857143f)) - _844) * _840;
          _864 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_802 - (_809 * 5.0f)), _806, (_804 - (_811 * 5.0f))), 0.0f)).x) + -0.5f) * _845) + _847) - _844) * _840;
          if (!and((_857 <= 0.0f), (_864 <= 0.0f))) {
            _875 = ((1.0f - ((1.0f - _864) * (1.0f - _857))) * _762);
          } else {
            _875 = 0.0f;
          }
        } else {
          _875 = 0.0f;
        }
        _876 = _cloudFadeRange;
        _877 = (_876 > 1e-05f);
        if (_877) {
          _879 = _cloudNear;
          _887 = saturate((((1.0f - _879) * _753) / max(1e-05f, _876)) + _879);  // [sem: expr_sat]
        } else {
          _887 = 1.0f;  // [sem: expr_sat]
        }
        _890 = _cloudDensityVolumeInfo.x;
        _892 = select(((uint)_890 < (uint)17), _890, 0);
        _893 = (_892 == 0);
        if (!or((_734 == 0), _893)) {
          _897 = _cloudDensityVolumeInfo.y;
          _899 = ((_897 & 32) != 0);
          _903 = 0.0f;
          _904 = 0;
          while(true) {
            if ((uint)_904 < (uint)_892) {
              if (!((((int)((uint)(1) << _904)) & _734) == 0)) {
                _913 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_904]._relativeWorldToLocal)[0].x;
                _914 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_904]._relativeWorldToLocal)[1].x;
                _915 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_904]._relativeWorldToLocal)[2].x;
                _917 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_904]._relativeWorldToLocal)[0].y;
                _918 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_904]._relativeWorldToLocal)[1].y;
                _919 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_904]._relativeWorldToLocal)[2].y;
                _921 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_904]._relativeWorldToLocal)[0].z;
                _922 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_904]._relativeWorldToLocal)[1].z;
                _923 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_904]._relativeWorldToLocal)[2].z;
                _925 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_904]._relativeWorldToLocal)[0].w;
                _926 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_904]._relativeWorldToLocal)[1].w;
                _927 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_904]._relativeWorldToLocal)[2].w;
                _931 = mad(_921, _744, mad(_917, _743, (_913 * _742))) + _925;
                _935 = mad(_922, _744, mad(_918, _743, (_914 * _742))) + _926;
                _939 = mad(_923, _744, mad(_919, _743, (_915 * _742))) + _927;
                _941 = abs(_935);
                _947 = max((abs(_931) + -0.5f), max((_941 + -0.5f), (abs(_939) + -0.5f)));
                if (!(_947 >= 0.0f)) {
                  _951 = __3__37__0__0__g_cloudDensityVolumes[_904]._shapeParameter.y;
                  _954 = max((saturate(_951) * 0.5f), 0.0001f);
                  _957 = saturate((_954 + _947) / _954);  // [sem: expr_sat]
                  _962 = 1.0f - ((_957 * _957) * (3.0f - (_957 * 2.0f)));
                  if (!(_962 <= 0.0f)) {
                    bool __defer_964_990 = false;
                    if (!(_899) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_931 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_935 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_939 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_904)) << 3))), 0))).x) > 0.5f)) {
                      __defer_964_990 = true;
                    } else {
                      _1298 = _903;
                    }
                    if (__defer_964_990) {
                      _991 = __3__37__0__0__g_cloudDensityVolumes[_904]._shapeParameter.x;
                      if ((_897 & 96) == 96) {
                        _1298 = ((_962 * _991) + _903);
                      } else {
                        _996 = __3__37__0__0__g_cloudDensityVolumes[_904]._shapeParameter.z;
                        _997 = __3__37__0__0__g_cloudDensityVolumes[_904]._shapeParameter.w;
                        _999 = __3__37__0__0__g_cloudDensityVolumes[_904]._macroNoiseParameter.x;
                        _1000 = __3__37__0__0__g_cloudDensityVolumes[_904]._macroNoiseParameter.y;
                        _1001 = __3__37__0__0__g_cloudDensityVolumes[_904]._macroNoiseParameter.z;
                        _1002 = __3__37__0__0__g_cloudDensityVolumes[_904]._macroNoiseParameter.w;
                        _1004 = __3__37__0__0__g_cloudDensityVolumes[_904]._detailNoiseParameter.z;
                        _1005 = __3__37__0__0__g_cloudDensityVolumes[_904]._detailNoiseParameter.w;
                        _1007 = __3__37__0__0__g_cloudDensityVolumes[_904]._modeParameter.x;
                        _1008 = __3__37__0__0__g_cloudDensityVolumes[_904]._modeParameter.y;
                        _1010 = __3__37__0__0__g_cloudDensityVolumes[_904]._vortexParameter.x;
                        _1011 = __3__37__0__0__g_cloudDensityVolumes[_904]._vortexParameter.y;
                        _1012 = __3__37__0__0__g_cloudDensityVolumes[_904]._vortexParameter.z;
                        _1013 = __3__37__0__0__g_cloudDensityVolumes[_904]._vortexParameter.w;
                        _1015 = __3__37__0__0__g_cloudDensityVolumes[_904]._spiralParameter.x;
                        _1016 = __3__37__0__0__g_cloudDensityVolumes[_904]._spiralParameter.y;
                        _1017 = __3__37__0__0__g_cloudDensityVolumes[_904]._spiralParameter.z;
                        _1018 = __3__37__0__0__g_cloudDensityVolumes[_904]._spiralParameter.w;
                        _1020 = __3__37__0__0__g_cloudDensityVolumes[_904]._animationParameter.x;
                        _1021 = __3__37__0__0__g_cloudDensityVolumes[_904]._animationParameter.y;
                        _1022 = __3__37__0__0__g_cloudDensityVolumes[_904]._animationParameter.w;
                        _1024 = __3__37__0__0__g_cloudDensityVolumes[_904]._flowParameter.x;
                        _1025 = __3__37__0__0__g_cloudDensityVolumes[_904]._flowParameter.y;
                        _1026 = __3__37__0__0__g_cloudDensityVolumes[_904]._flowParameter.z;
                        _1028 = __3__37__0__0__g_cloudDensityVolumes[_904]._tornadoParameter.x;
                        _1029 = __3__37__0__0__g_cloudDensityVolumes[_904]._tornadoParameter.y;
                        _1030 = __3__37__0__0__g_cloudDensityVolumes[_904]._tornadoParameter.z;
                        _1031 = __3__37__0__0__g_cloudDensityVolumes[_904]._tornadoParameter.w;
                        bool __defer_995_1068 = false;
                        if (_899) {
                          __defer_995_1068 = true;
                        } else {
                          _1037 = (max(_1000, 0.0f) * 0.5f) + (max(_997, 0.0001f) - _996);
                          if (_1007 == 1) {
                            _1059 = (((_1037 + 1.001f) + max(_1020, 0.0f)) + (max(_1013, 0.0f) * 0.5f));
                            _1060 = (1.0f / max(max(_1016, _1017), 0.0001f));
                          } else {
                            if (_1007 == 2) {
                              _1059 = ((_1037 + 0.001f) + max(max(_1028, _1029), 0.0001f));
                              _1060 = 0.0f;
                            } else {
                              _1059 = (_1037 + 1.001f);
                              _1060 = 1.0f;
                            }
                          }
                          _1061 = _1059 * 0.5f;
                          _1062 = _1060 * _935;
                          if (_1061 > 0.0f) {
                            if (dot(float3(_931, _1062, _939), float3(_931, _1062, _939)) < (_1061 * _1061)) {
                              __defer_995_1068 = true;
                            } else {
                              _1298 = _903;
                            }
                          } else {
                            _1298 = _903;
                          }
                        }
                        if (__defer_995_1068) {
                          _1070 = _time.x;
                          _1075 = sqrt((_939 * _939) + (_931 * _931)) * 2.0f;
                          _1079 = saturate(1.0f - (_1075 / max(_1011, 0.0001f)));  // [sem: expr_sat]
                          _1080 = _1070 * _1022;
                          _1081 = (_1007 == 1);
                          _1082 = (_1007 == 2);
                          bool __defer_1068_1192 = false;
                          bool __defer_1068_1181 = false;
                          if (_1081) {
                            _1159 = exp2(log2(_1079) * max(_1018, 0.0001f));
                            _1161 = max(_1017, 0.0001f);
                            _1165 = _935 / (((max(_1016, 0.0001f) - _1161) * _1159) + _1161);
                            _1172 = (((_1079 * _1079) * _1010) * ((_1075 * _1012) + _935)) - (_1079 * _1080);
                            _1173 = sin(_1172);
                            _1174 = cos(_1172);
                            _1177 = (_1174 * _931) - (_1173 * _939);
                            _1180 = (_1174 * _939) + (_1173 * _931);
                            if (_1082) {
                              _1182 = 0.0f;
                              _1183 = 1.0f;
                              _1184 = _1159;
                              _1185 = _1079;
                              _1186 = _1177;
                              _1187 = _1165;
                              _1188 = _1180;
                              __defer_1068_1181 = true;
                            } else {
                              _1193 = _1159;
                              _1194 = _1177;
                              _1195 = _1165;
                              _1196 = _1180;
                              __defer_1068_1192 = true;
                            }
                          } else {
                            if (_1082) {
                              _1086 = saturate(_935 + 0.5f);  // [sem: expr_sat]
                              _1092 = max(_1028, 0.0001f);
                              _1095 = ((max(_1029, 0.0001f) - _1092) * exp2(log2(_1086) * max(_1030, 0.0001f))) + _1092;
                              _1097 = atan(_939 / _931);
                              _1100 = (_931 < 0.0f);
                              _1101 = (_931 == 0.0f);
                              _1102 = (_939 >= 0.0f);
                              _1103 = (_939 < 0.0f);
                              _1113 = max(((float)((uint)((uint)(_1008)))), 1.0f);
                              _1114 = _1086 * _1012;
                              _1125 = _1095 * _1005;
                              _1127 = max((_1095 - _1125), 0.0f);
                              _1128 = _1075 - _1127;
                              _1129 = _1127 * (acos(min(max(cos(((((_1114 * -6.2831855f) - _1080) + select(and(_1101, _1102), 1.5707964f, select(and(_1101, _1103), -1.5707964f, select(and(_1100, _1103), (_1097 + -3.1415927f), select(and(_1100, _1102), (_1097 + 3.1415927f), _1097))))) * _1113) + _1015), -1.0f), 1.0f)) / _1113);
                              _1134 = _1075 - _1095;
                              _1143 = saturate(1.0f - (_1075 / _1095));  // [sem: expr_sat]
                              _1146 = ((_1143 + _1114) * _1010) - _1080;
                              _1147 = sin(_1146);
                              _1148 = cos(_1146);
                              _1182 = ((saturate(_1013) * (((-0.0f - _1134) - _1125) + sqrt((_1128 * _1128) + (_1129 * _1129)))) + _1134);
                              _1183 = _1095;
                              _1184 = 0.0f;
                              _1185 = _1143;
                              _1186 = ((_1148 * _931) - (_1147 * _939));
                              _1187 = _935;
                              _1188 = ((_1148 * _939) + (_1147 * _931));
                              __defer_1068_1181 = true;
                            } else {
                              _1193 = 0.0f;
                              _1194 = _931;
                              _1195 = _935;
                              _1196 = _939;
                              __defer_1068_1192 = true;
                            }
                          }
                          if (__defer_1068_1181) {
                            _1208 = _1183;
                            _1209 = _1184;
                            _1210 = _1185;
                            _1211 = _1186;
                            _1212 = _1187;
                            _1213 = _1188;
                            _1214 = max(_1182, ((_941 * 2.0f) + -1.0f));
                          }
                          if (__defer_1068_1192) {
                            _1197 = _1194 * 2.0f;
                            _1198 = _1195 * 2.0f;
                            _1199 = _1196 * 2.0f;
                            _1208 = 1.0f;
                            _1209 = _1193;
                            _1210 = _1079;
                            _1211 = _1194;
                            _1212 = _1195;
                            _1213 = _1196;
                            _1214 = (sqrt(((_1198 * _1198) + (_1197 * _1197)) + (_1199 * _1199)) + -1.0f);
                          }
                          if (_1000 > 0.0f) {
                            _1217 = _1070 * _1021;
                            _1221 = max(_999, 0.0001f);
                            _1239 = (_1214 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_1217 * _1024) + _1001) + (_1221 * _1211)), (((_1217 * _1025) + _1002) + (_1221 * _1212)), (((_1217 * _1026) + _1004) + (_1221 * _1213))), 0.0f)).x) + -0.5f) * _1000));
                          } else {
                            _1239 = _1214;
                          }
                          if (and(_1081, (_1013 > 0.0f))) {
                            _1244 = atan(_939 / _931);
                            _1247 = (_931 < 0.0f);
                            _1248 = (_931 == 0.0f);
                            _1249 = (_939 >= 0.0f);
                            _1250 = (_939 < 0.0f);
                            _1272 = (_1239 - (((_1013 * 0.5f) * _1210) * cos(((((_1075 * _1012) - _1080) + select(and(_1248, _1249), 1.5707964f, select(and(_1248, _1250), -1.5707964f, select(and(_1247, _1250), (_1244 + -3.1415927f), select(and(_1247, _1249), (_1244 + 3.1415927f), _1244))))) * max(((float)((uint)((uint)(_1008)))), 1.0f)) + _1015)));
                          } else {
                            _1272 = _1239;
                          }
                          if (and(_1082, (_1031 > 0.0f))) {
                            _1280 = max(_1272, ((_1208 * _1031) - _1075));
                          } else {
                            _1280 = _1272;
                          }
                          _1282 = max(_997, 0.0001f);
                          _1288 = saturate((((_996 - (_1209 * _1020)) + _1280) + _1282) / (_1282 * 2.0f));  // [sem: expr_sat]
                          _1298 = (((_962 * _991) * (1.0f - ((_1288 * _1288) * (3.0f - (_1288 * 2.0f))))) + _903);
                        }
                      }
                    }
                  } else {
                    _1298 = _903;
                  }
                } else {
                  _1298 = _903;
                }
              } else {
                _1298 = _903;
              }
              _1299 = (int)(_904) + (int)(1);
              if ((uint)_1299 < (uint)16) {
                _903 = _1298;
                _904 = _1299;
                continue;
              } else {
                _1302 = _1298;
              }
            } else {
              _1302 = _903;
            }
            break;
            break;
          }
          _1305 = saturate(_1302);  // [sem: _1302_sat]
        } else {
          _1305 = 0.0f;  // [sem: _1302_sat]
        }
        _1308 = (saturate(_1305 + (_887 * _875)) > 0.001f);
        if (and((_674 != 0), _1308)) {
          _5828 = _675;
          _5829 = 0;
          _5830 = ((int)((uint)((uint)(_673)) + (uint)(-2)));
          _5831 = _672;
          _5832 = _671;
          _5833 = _670;
          _5834 = _669;
          _5835 = _668;
          _5836 = _667;
          _5837 = _666;
          _5838 = _665;
          _5839 = _664;
          _5840 = _663;
          _5841 = _662;
          _5842 = _661;
          _5843 = _660;
          _5844 = _659;
          _5845 = _658;
          _5846 = 0;
        } else {
          _1314 = ((uint)_673 < (uint)298);
          _1316 = ((int)(uint)(_1308)) ^ 1;
          _1319 = (uint)((uint)(_673)) + (uint)((uint)(select(_1314, _1316, 0)));
          _1321 = _768 + _755;
          if (!(_687 < _304) || !(or(and((_647 != 0), (_687 < _646)), or(and((_515 != 0), (_687 < _514)), (_700 < _1321))))) {
            _1335 = (_156 > _1321);
          } else {
            _1335 = true;
          }
          _1344 = saturate((_692 + -4000.0f) * 0.001f);  // [sem: expr_sat]
          _1351 = _700 + _159;
          _1352 = _699 * _699;
          _1354 = _701 * _701;
          _1355 = _1354 + _1352;
          _1357 = sqrt(_1355 + (_1351 * _1351));
          _1358 = _699 / _1357;
          _1359 = _1351 / _1357;
          _1360 = _701 / _1357;
          _1361 = _1357 - _770;
          if (_1361 > 0.0f) {
            _1364 = dot(float3(_1358, _1359, _1360), float3(_132, _133, _134));
            _1366 = _sunDirection.x;
            _1367 = _sunDirection.y;
            _1368 = _sunDirection.z;
            _1371 = _atmosphereThickness;
            _1374 = min(max(_1361, 16.0f), (_1371 + -16.0f));
            _1382 = max(_1374, 0.0f);
            _1389 = (-0.0f - sqrt((_1382 + (_770 * 2.0f)) * _1382)) / (_1382 + _770);
            _1390 = (_1364 > _1389);
            if (_1390) {
              _1412 = ((exp2(log2(saturate((_1364 - _1389) / (1.0f - _1389))) * 0.2f) * 0.4921875f) + 0.50390625f);
            } else {
              _1412 = ((exp2(log2(saturate((_1389 - _1364) / (_1389 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
            }
            _1414 = (exp2(log2(saturate((_1374 + -16.0f) / (_1371 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f;
            // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod]
            _1421 = __3__36__0__0__g_texPrecomputedLUTMultiGatherAccum.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1414, _1412, ((1.0f - exp2(-1.1541561f - (dot(float3(_1358, _1359, _1360), float3(_1366, _1367, _1368)) * 4.039546f))) * 1.0280913f)), 0.0f);
            _1426 = _moonDirection.x;
            _1427 = _moonDirection.y;
            _1428 = _moonDirection.z;
            if (_1390) {
              _1451 = ((exp2(log2(saturate((_1364 - _1389) / (1.0f - _1389))) * 0.2f) * 0.4921875f) + 0.50390625f);
            } else {
              _1451 = ((exp2(log2(saturate((_1389 - _1364) / (_1389 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
            }
            // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod]
            _1457 = __3__36__0__0__g_texPrecomputedLUTMultiGatherAccum.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1414, _1451, ((1.0f - exp2(-1.1541561f - (dot(float3(_1358, _1359, _1360), float3(_1426, _1427, _1428)) * 4.039546f))) * 1.0280913f)), 0.0f);
            _1465 = _1421.x;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1466 = _1421.y;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1467 = _1421.z;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1468 = (_1457.x * 0.25f);  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1469 = (_1457.y * 0.25f);  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1470 = (_1457.z * 0.25f);  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
          } else {
            _1465 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1466 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1467 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1468 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1469 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _1470 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
          }
          _1472 = _699 - _746;
          _1473 = _701 - _747;
          if (_1344 < 0.9999f) {
            _1475 = _viewPos.y;
            _1476 = _700 - _1475;
            _1478 = _shadowSizeAndInvSize.y;
            _1480 = _staticShadowPosition[1].x;
            _1481 = _staticShadowPosition[1].y;
            _1482 = _staticShadowPosition[1].z;
            _1483 = _699 - _1480;
            _1484 = _700 - _1481;
            _1485 = _701 - _1482;
            _1487 = _shadowProjRelativeTexScale[1][0].x;
            _1488 = _shadowProjRelativeTexScale[1][1].x;
            _1489 = _shadowProjRelativeTexScale[1][2].x;
            _1491 = _shadowProjRelativeTexScale[1][0].y;
            _1492 = _shadowProjRelativeTexScale[1][1].y;
            _1493 = _shadowProjRelativeTexScale[1][2].y;
            _1495 = _shadowProjRelativeTexScale[1][0].z;
            _1496 = _shadowProjRelativeTexScale[1][1].z;
            _1497 = _shadowProjRelativeTexScale[1][2].z;
            _1499 = _shadowProjRelativeTexScale[1][0].w;
            _1500 = _shadowProjRelativeTexScale[1][1].w;
            _1501 = _shadowProjRelativeTexScale[1][2].w;
            _1505 = mad(_1495, _1485, mad(_1491, _1484, (_1487 * _1483))) + _1499;
            _1509 = mad(_1496, _1485, mad(_1492, _1484, (_1488 * _1483))) + _1500;
            _1513 = mad(_1497, _1485, mad(_1493, _1484, (_1489 * _1483))) + _1501;
            _1514 = 2.0f / _1478;
            _1515 = 1.0f - _1514;
            if (!or(or((!(_1505 <= _1515)), (!(_1505 >= _1514))), (!(_1509 <= _1515)))) {
              _1526 = and((_1513 >= 0.0001f), and((_1513 <= 1.0f), (_1509 >= _1514)));
              _1533 = select(_1526, _1505, 0.0f);
              _1534 = select(_1526, _1509, 0.0f);
              _1535 = select(_1526, _1513, 0.0f);
              _1536 = select(_1526, 0.0002f, 0.0f);
              _1537 = ((int)(uint)(_1526));
            } else {
              _1533 = 0.0f;
              _1534 = 0.0f;
              _1535 = 0.0f;
              _1536 = 0.0f;
              _1537 = 0;
            }
            _1539 = _staticShadowPosition[0].x;
            _1540 = _staticShadowPosition[0].y;
            _1541 = _staticShadowPosition[0].z;
            _1542 = _699 - _1539;
            _1543 = _700 - _1540;
            _1544 = _701 - _1541;
            _1546 = _shadowProjRelativeTexScale[0][0].x;
            _1547 = _shadowProjRelativeTexScale[0][1].x;
            _1548 = _shadowProjRelativeTexScale[0][2].x;
            _1550 = _shadowProjRelativeTexScale[0][0].y;
            _1551 = _shadowProjRelativeTexScale[0][1].y;
            _1552 = _shadowProjRelativeTexScale[0][2].y;
            _1554 = _shadowProjRelativeTexScale[0][0].z;
            _1555 = _shadowProjRelativeTexScale[0][1].z;
            _1556 = _shadowProjRelativeTexScale[0][2].z;
            _1558 = _shadowProjRelativeTexScale[0][0].w;
            _1559 = _shadowProjRelativeTexScale[0][1].w;
            _1560 = _shadowProjRelativeTexScale[0][2].w;
            _1564 = mad(_1554, _1544, mad(_1550, _1543, (_1546 * _1542))) + _1558;
            _1568 = mad(_1555, _1544, mad(_1551, _1543, (_1547 * _1542))) + _1559;
            _1572 = mad(_1556, _1544, mad(_1552, _1543, (_1548 * _1542))) + _1560;
            if (!or(or((!(_1564 >= _1514)), (!(_1564 <= _1515))), (!(_1568 <= _1515)))) {
              _1583 = and((_1572 >= 0.0001f), and((_1568 >= _1514), (_1572 <= 1.0f)));
              _1591 = select(_1583, _1564, _1533);
              _1592 = select(_1583, _1568, _1534);
              _1593 = select(_1583, _1572, _1535);
              _1594 = select(_1583, 0.0002f, _1536);
              _1595 = select(_1583, 1, _1537);
              _1596 = select(_1583, 0, _1537);
            } else {
              _1591 = _1533;
              _1592 = _1534;
              _1593 = _1535;
              _1594 = _1536;
              _1595 = _1537;
              _1596 = _1537;
            }
            [branch]
            if (!(_1595 == 0)) {
              // [sem: expr_sat]
              _1608 = saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1591, _1592, ((float)((uint)((uint)(_1596))))), (_1593 - _1594))).x));
            } else {
              _1608 = 1.0f;  // [sem: expr_sat]
            }
            _1610 = _terrainShadowProjRelativeTexScale[0].x;
            _1611 = _terrainShadowProjRelativeTexScale[1].x;
            _1612 = _terrainShadowProjRelativeTexScale[2].x;
            _1614 = _terrainShadowProjRelativeTexScale[0].y;
            _1615 = _terrainShadowProjRelativeTexScale[1].y;
            _1616 = _terrainShadowProjRelativeTexScale[2].y;
            _1618 = _terrainShadowProjRelativeTexScale[0].z;
            _1619 = _terrainShadowProjRelativeTexScale[1].z;
            _1620 = _terrainShadowProjRelativeTexScale[2].z;
            _1622 = _terrainShadowProjRelativeTexScale[0].w;
            _1623 = _terrainShadowProjRelativeTexScale[1].w;
            _1624 = _terrainShadowProjRelativeTexScale[2].w;
            _1628 = mad(_1618, _1473, mad(_1614, _1476, (_1610 * _1472))) + _1622;
            _1632 = mad(_1619, _1473, mad(_1615, _1476, (_1611 * _1472))) + _1623;
            _1636 = mad(_1620, _1473, mad(_1616, _1476, (_1612 * _1472))) + _1624;
            if (saturate(_1628) == _1628) {
              if (and((_1636 >= 0.0001f), and((_1636 <= 1.0f), (saturate(_1632) == _1632)))) {
                // [sem: expr_sat]
                _1655 = saturate(1.0f - ((__3__36__0__0__g_terrainShadowDepth.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float2(_1628, _1632), (_1636 + -0.005f))).x));
              } else {
                _1655 = 1.0f;  // [sem: expr_sat]
              }
            } else {
              _1655 = 1.0f;  // [sem: expr_sat]
            }
            _1656 = min(_1608, _1655);
            _1661 = (lerp(_1656, 1.0f, _1344));  // [sem: blended]
          } else {
            _1661 = 1.0f;  // [sem: blended]
          }
          _1663 = _moonDirection.x;
          _1664 = _moonDirection.y;
          _1665 = _moonDirection.z;
          _1667 = _sunDirection.x;
          _1668 = _sunDirection.y;
          _1669 = _sunDirection.z;
          _1670 = max(_1361, 0.01f);
          _1671 = -0.0f - _1670;
          _1673 = _rayleighScaledHeight;
          _1675 = _mieScaledHeight;
          _1680 = exp2((_1671 / _1673) * 1.442695f);
          _1681 = exp2((_1671 / _1675) * 1.442695f);
          _1684 = (_1472 * _1472) + (_1473 * _1473);
          _1685 = sqrt(_1684);
          _1689 = max(((_1685 * _1685) + -400000.0f), 0.0f) * 1e-06f;
          _1690 = _755 - _1689;
          _1692 = _cloudDetailScale;
          _1693 = _1692 * 0.004f;
          _1694 = _cloudDetailRatio;
          _1695 = _770 + _700;
          _1701 = (((-0.0f - _770) - _1690) + sqrt((_1695 * _1695) + _1355)) / _768;
          if (!or((_1701 < 0.0f), (_1701 > 1.0f))) {
            _1707 = _cloudBaseDensity;
            _1713 = _cloudSeed;
            _1715 = _time.x;
            _1716 = _cloudFlow;
            _1717 = _cloudScrollMultiplier;
            _1721 = (((_1717 * 0.001f) * _1716) * _1715) + _1713;
            _1722 = _700 - _1690;
            _1723 = _764 * _699;
            _1725 = _764 * _701;
            _1726 = (_1722 * _764) - _1721;
            _1727 = _cloudScroll.x;
            _1728 = _cloudScroll.y;
            _1729 = _763 * -0.0019999999f;
            _1730 = _1729 * _1727;
            _1731 = _1729 * _1728;
            _1738 = _764 * _1727;
            _1739 = _764 * _1728;
            _1742 = (_1738 * -0.9863413f) - (_1739 * 0.3600427f);
            _1745 = (_1738 * 0.3600427f) - (_1739 * 0.9863413f);
            _1759 = 1.0f - sqrt(saturate((1.0f - _1701) * 1.4285715f));
            _1761 = saturate(_1701 * 10.0f);  // [sem: expr_sat]
            _1765 = max((_1759 * 0.5f), ((_1759 * _1759) * _1759));
            _1766 = _766 + 1.0f;
            _1768 = (_723.x + -1.55f) + (saturate((_1707 * 0.5f) + 0.175f) * 3.0f);
            _1778 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_1723 * 0.7f) + 0.37f) + _1742), (_1726 + 0.29f), (((_1725 * 0.7f) + 0.71f) + _1745)), 0.0f)).x) + -0.5f) + (_1768 / _1766)) * ((_765 * 12.857142f) + 1.2857143f)) - _1765) * _1761;
            _1785 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_1730 + _1723), _1726, (_1731 + _1725)), 0.0f)).x) + -0.5f) * _1766) + _1768) - _1765) * _1761;
            if (!and((_1778 <= 0.0f), (_1785 <= 0.0f))) {
              _1790 = _1693 * _699;
              _1792 = _1693 * _701;
              _1793 = _1693 / _764;
              _1798 = (_1693 * _1722) - (_1793 * _1721);
              _1807 = saturate(max((_1685 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
              _1809 = 1.884f - (_1807 * 1.413f);
              _1810 = _1809 * _1693;
              _1811 = _1810 * _699;
              _1813 = _1810 * _701;
              _1817 = -1.2355001f - (_1807 * 0.7065f);
              _1818 = _1738 * _1817;
              _1819 = _1739 * _1817;
              _1827 = (_1810 * _1722) - ((_1721 * 4.355f) * _1793);
              _1834 = (saturate(_1701 * 4.0f) * 0.8f) + 0.2f;
              _1835 = _1742 * 1.4285715f;
              _1836 = _1745 * 1.4285715f;
              [branch]
              if (_1778 > 0.0f) {
                _1859 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_1793 * _1835) + _1790), _1798, ((_1793 * _1836) + _1792)), 0.0f)).x)) * _1834) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_1818 + (_1809 * _1835)) * _1793) + _1811), _1827, (((_1819 + (_1809 * _1836)) * _1793) + _1813)), 0.0f)).x));
              } else {
                _1859 = 0.0f;
              }
              _1860 = _1859 * _1694;
              _1867 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_1793 * _1730) + _1790), _1798, ((_1793 * _1731) + _1792)), 0.0f)).x)) * _1694) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_1818 + (_1809 * _1730)) * _1793) + _1811), _1827, (((_1819 + (_1809 * _1731)) * _1793) + _1813)), 0.0f)).x)) * _1834;
              _1878 = ((1.0f - ((1.0f - saturate((_1785 - _1867) / (1.0f - _1867))) * (1.0f - saturate((_1778 - _1860) / (1.0f - _1860))))) * _762);
            } else {
              _1878 = 0.0f;
            }
          } else {
            _1878 = 0.0f;
          }
          if (_877) {
            _1880 = _cloudNear;
            _1888 = saturate(((_1685 * (1.0f - _1880)) / max(1e-05f, _876)) + _1880);  // [sem: expr_sat]
          } else {
            _1888 = 1.0f;  // [sem: expr_sat]
          }
          _1889 = _1888 * _1878;
          if (!or((_730 == 0), _893)) {
            _1893 = _cloudDensityVolumeInfo.y;
            _1895 = ((_1893 & 32) != 0);
            _1897 = 0.0f;
            _1898 = 0.0f;
            _1899 = 0.0f;
            _1900 = 0.0f;
            _1901 = 0;
            while(true) {
              if ((uint)_1901 < (uint)_892) {
                if (!((((int)((uint)(1) << _1901)) & _730) == 0)) {
                  _1910 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1901]._relativeWorldToLocal)[0].x;
                  _1911 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1901]._relativeWorldToLocal)[1].x;
                  _1912 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1901]._relativeWorldToLocal)[2].x;
                  _1914 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1901]._relativeWorldToLocal)[0].y;
                  _1915 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1901]._relativeWorldToLocal)[1].y;
                  _1916 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1901]._relativeWorldToLocal)[2].y;
                  _1918 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1901]._relativeWorldToLocal)[0].z;
                  _1919 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1901]._relativeWorldToLocal)[1].z;
                  _1920 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1901]._relativeWorldToLocal)[2].z;
                  _1922 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1901]._relativeWorldToLocal)[0].w;
                  _1923 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1901]._relativeWorldToLocal)[1].w;
                  _1924 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_1901]._relativeWorldToLocal)[2].w;
                  _1928 = mad(_1918, _701, mad(_1914, _700, (_1910 * _699))) + _1922;
                  _1932 = mad(_1919, _701, mad(_1915, _700, (_1911 * _699))) + _1923;
                  _1936 = mad(_1920, _701, mad(_1916, _700, (_1912 * _699))) + _1924;
                  _1938 = abs(_1932);
                  _1944 = max((abs(_1928) + -0.5f), max((_1938 + -0.5f), (abs(_1936) + -0.5f)));
                  if (!(_1944 >= 0.0f)) {
                    _1948 = __3__37__0__0__g_cloudDensityVolumes[_1901]._shapeParameter.y;
                    _1951 = max((saturate(_1948) * 0.5f), 0.0001f);
                    _1954 = saturate((_1951 + _1944) / _1951);  // [sem: expr_sat]
                    _1959 = 1.0f - ((_1954 * _1954) * (3.0f - (_1954 * 2.0f)));
                    if (!(_1959 <= 0.0f)) {
                      bool __defer_1961_1987 = false;
                      if (!(_1895) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_1928 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_1932 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_1936 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_1901)) << 3))), 0))).x) > 0.5f)) {
                        __defer_1961_1987 = true;
                      } else {
                        _2339 = _1897;
                        _2340 = _1898;
                        _2341 = _1899;
                        _2342 = _1900;
                      }
                      if (__defer_1961_1987) {
                        _1988 = __3__37__0__0__g_cloudDensityVolumes[_1901]._shapeParameter.x;
                        _1989 = __3__37__0__0__g_cloudDensityVolumes[_1901]._shapeParameter.z;
                        _1990 = __3__37__0__0__g_cloudDensityVolumes[_1901]._shapeParameter.w;
                        _1992 = __3__37__0__0__g_cloudDensityVolumes[_1901]._macroNoiseParameter.x;
                        _1993 = __3__37__0__0__g_cloudDensityVolumes[_1901]._macroNoiseParameter.y;
                        _1994 = __3__37__0__0__g_cloudDensityVolumes[_1901]._macroNoiseParameter.z;
                        _1995 = __3__37__0__0__g_cloudDensityVolumes[_1901]._macroNoiseParameter.w;
                        _1997 = __3__37__0__0__g_cloudDensityVolumes[_1901]._detailNoiseParameter.x;
                        _1998 = __3__37__0__0__g_cloudDensityVolumes[_1901]._detailNoiseParameter.y;
                        _1999 = __3__37__0__0__g_cloudDensityVolumes[_1901]._detailNoiseParameter.z;
                        _2000 = __3__37__0__0__g_cloudDensityVolumes[_1901]._detailNoiseParameter.w;
                        _2002 = __3__37__0__0__g_cloudDensityVolumes[_1901]._modeParameter.x;
                        _2003 = __3__37__0__0__g_cloudDensityVolumes[_1901]._modeParameter.y;
                        _2005 = __3__37__0__0__g_cloudDensityVolumes[_1901]._vortexParameter.x;
                        _2006 = __3__37__0__0__g_cloudDensityVolumes[_1901]._vortexParameter.y;
                        _2007 = __3__37__0__0__g_cloudDensityVolumes[_1901]._vortexParameter.z;
                        _2008 = __3__37__0__0__g_cloudDensityVolumes[_1901]._vortexParameter.w;
                        _2010 = __3__37__0__0__g_cloudDensityVolumes[_1901]._spiralParameter.x;
                        _2011 = __3__37__0__0__g_cloudDensityVolumes[_1901]._spiralParameter.y;
                        _2012 = __3__37__0__0__g_cloudDensityVolumes[_1901]._spiralParameter.z;
                        _2013 = __3__37__0__0__g_cloudDensityVolumes[_1901]._spiralParameter.w;
                        _2015 = __3__37__0__0__g_cloudDensityVolumes[_1901]._animationParameter.x;
                        _2016 = __3__37__0__0__g_cloudDensityVolumes[_1901]._animationParameter.y;
                        _2017 = __3__37__0__0__g_cloudDensityVolumes[_1901]._animationParameter.z;
                        _2018 = __3__37__0__0__g_cloudDensityVolumes[_1901]._animationParameter.w;
                        _2020 = __3__37__0__0__g_cloudDensityVolumes[_1901]._flowParameter.x;
                        _2021 = __3__37__0__0__g_cloudDensityVolumes[_1901]._flowParameter.y;
                        _2022 = __3__37__0__0__g_cloudDensityVolumes[_1901]._flowParameter.z;
                        _2024 = __3__37__0__0__g_cloudDensityVolumes[_1901]._tornadoParameter.x;
                        _2025 = __3__37__0__0__g_cloudDensityVolumes[_1901]._tornadoParameter.y;
                        _2026 = __3__37__0__0__g_cloudDensityVolumes[_1901]._tornadoParameter.z;
                        _2027 = __3__37__0__0__g_cloudDensityVolumes[_1901]._tornadoParameter.w;
                        _2029 = __3__37__0__0__g_cloudDensityVolumes[_1901]._scatteringTint.x;
                        _2030 = __3__37__0__0__g_cloudDensityVolumes[_1901]._scatteringTint.y;
                        _2031 = __3__37__0__0__g_cloudDensityVolumes[_1901]._scatteringTint.z;
                        bool __defer_1987_2068 = false;
                        if (_1895) {
                          __defer_1987_2068 = true;
                        } else {
                          _2037 = (max(_1993, 0.0f) * 0.5f) + (max(_1990, 0.0001f) - _1989);
                          if (_2002 == 1) {
                            _2059 = (((_2037 + 1.001f) + max(_2015, 0.0f)) + (max(_2008, 0.0f) * 0.5f));
                            _2060 = (1.0f / max(max(_2011, _2012), 0.0001f));
                          } else {
                            if (_2002 == 2) {
                              _2059 = ((_2037 + 0.001f) + max(max(_2024, _2025), 0.0001f));
                              _2060 = 0.0f;
                            } else {
                              _2059 = (_2037 + 1.001f);
                              _2060 = 1.0f;
                            }
                          }
                          _2061 = _2059 * 0.5f;
                          _2062 = _2060 * _1932;
                          if (_2061 > 0.0f) {
                            if (dot(float3(_1928, _2062, _1936), float3(_1928, _2062, _1936)) < (_2061 * _2061)) {
                              __defer_1987_2068 = true;
                            } else {
                              _2339 = _1897;
                              _2340 = _1898;
                              _2341 = _1899;
                              _2342 = _1900;
                            }
                          } else {
                            _2339 = _1897;
                            _2340 = _1898;
                            _2341 = _1899;
                            _2342 = _1900;
                          }
                        }
                        if (__defer_1987_2068) {
                          _2070 = _time.x;
                          _2075 = sqrt((_1936 * _1936) + (_1928 * _1928)) * 2.0f;
                          _2079 = saturate(1.0f - (_2075 / max(_2006, 0.0001f)));  // [sem: expr_sat]
                          _2080 = _2070 * _2018;
                          _2081 = (_2002 == 1);
                          _2082 = (_2002 == 2);
                          bool __defer_2068_2192 = false;
                          bool __defer_2068_2181 = false;
                          if (_2081) {
                            _2159 = exp2(log2(_2079) * max(_2013, 0.0001f));
                            _2161 = max(_2012, 0.0001f);
                            _2165 = _1932 / (((max(_2011, 0.0001f) - _2161) * _2159) + _2161);
                            _2172 = (((_2079 * _2079) * _2005) * ((_2075 * _2007) + _1932)) - (_2079 * _2080);
                            _2173 = sin(_2172);
                            _2174 = cos(_2172);
                            _2177 = (_2174 * _1928) - (_2173 * _1936);
                            _2180 = (_2174 * _1936) + (_2173 * _1928);
                            if (_2082) {
                              _2182 = 0.0f;
                              _2183 = 1.0f;
                              _2184 = _2159;
                              _2185 = _2079;
                              _2186 = _2177;
                              _2187 = _2165;
                              _2188 = _2180;
                              __defer_2068_2181 = true;
                            } else {
                              _2193 = _2159;
                              _2194 = _2177;
                              _2195 = _2165;
                              _2196 = _2180;
                              __defer_2068_2192 = true;
                            }
                          } else {
                            if (_2082) {
                              _2086 = saturate(_1932 + 0.5f);  // [sem: expr_sat]
                              _2092 = max(_2024, 0.0001f);
                              _2095 = ((max(_2025, 0.0001f) - _2092) * exp2(log2(_2086) * max(_2026, 0.0001f))) + _2092;
                              _2097 = atan(_1936 / _1928);
                              _2100 = (_1928 < 0.0f);
                              _2101 = (_1928 == 0.0f);
                              _2102 = (_1936 >= 0.0f);
                              _2103 = (_1936 < 0.0f);
                              _2113 = max(((float)((uint)((uint)(_2003)))), 1.0f);
                              _2114 = _2086 * _2007;
                              _2125 = _2095 * _2000;
                              _2127 = max((_2095 - _2125), 0.0f);
                              _2128 = _2075 - _2127;
                              _2129 = _2127 * (acos(min(max(cos(((((_2114 * -6.2831855f) - _2080) + select(and(_2101, _2102), 1.5707964f, select(and(_2101, _2103), -1.5707964f, select(and(_2100, _2103), (_2097 + -3.1415927f), select(and(_2100, _2102), (_2097 + 3.1415927f), _2097))))) * _2113) + _2010), -1.0f), 1.0f)) / _2113);
                              _2134 = _2075 - _2095;
                              _2143 = saturate(1.0f - (_2075 / _2095));  // [sem: expr_sat]
                              _2146 = ((_2143 + _2114) * _2005) - _2080;
                              _2147 = sin(_2146);
                              _2148 = cos(_2146);
                              _2182 = ((saturate(_2008) * (((-0.0f - _2134) - _2125) + sqrt((_2128 * _2128) + (_2129 * _2129)))) + _2134);
                              _2183 = _2095;
                              _2184 = 0.0f;
                              _2185 = _2143;
                              _2186 = ((_2148 * _1928) - (_2147 * _1936));
                              _2187 = _1932;
                              _2188 = ((_2148 * _1936) + (_2147 * _1928));
                              __defer_2068_2181 = true;
                            } else {
                              _2193 = 0.0f;
                              _2194 = _1928;
                              _2195 = _1932;
                              _2196 = _1936;
                              __defer_2068_2192 = true;
                            }
                          }
                          if (__defer_2068_2181) {
                            _2208 = _2183;
                            _2209 = _2184;
                            _2210 = _2185;
                            _2211 = _2186;
                            _2212 = _2187;
                            _2213 = _2188;
                            _2214 = max(_2182, ((_1938 * 2.0f) + -1.0f));
                          }
                          if (__defer_2068_2192) {
                            _2197 = _2194 * 2.0f;
                            _2198 = _2195 * 2.0f;
                            _2199 = _2196 * 2.0f;
                            _2208 = 1.0f;
                            _2209 = _2193;
                            _2210 = _2079;
                            _2211 = _2194;
                            _2212 = _2195;
                            _2213 = _2196;
                            _2214 = (sqrt(((_2198 * _2198) + (_2197 * _2197)) + (_2199 * _2199)) + -1.0f);
                          }
                          if (_1993 > 0.0f) {
                            _2217 = _2070 * _2016;
                            _2221 = max(_1992, 0.0001f);
                            _2239 = (_2214 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_2217 * _2020) + _1994) + (_2221 * _2211)), (((_2217 * _2021) + _1995) + (_2221 * _2212)), (((_2217 * _2022) + _1999) + (_2221 * _2213))), 0.0f)).x) + -0.5f) * _1993));
                          } else {
                            _2239 = _2214;
                          }
                          if (and(_2081, (_2008 > 0.0f))) {
                            _2244 = atan(_1936 / _1928);
                            _2247 = (_1928 < 0.0f);
                            _2248 = (_1928 == 0.0f);
                            _2249 = (_1936 >= 0.0f);
                            _2250 = (_1936 < 0.0f);
                            _2272 = (_2239 - (((_2008 * 0.5f) * _2210) * cos(((((_2075 * _2007) - _2080) + select(and(_2248, _2249), 1.5707964f, select(and(_2248, _2250), -1.5707964f, select(and(_2247, _2250), (_2244 + -3.1415927f), select(and(_2247, _2249), (_2244 + 3.1415927f), _2244))))) * max(((float)((uint)((uint)(_2003)))), 1.0f)) + _2010)));
                          } else {
                            _2272 = _2239;
                          }
                          if (and(_2082, (_2027 > 0.0f))) {
                            _2280 = max(_2272, ((_2208 * _2027) - _2075));
                          } else {
                            _2280 = _2272;
                          }
                          _2282 = max(_1990, 0.0001f);
                          _2288 = saturate((((_1989 - (_2209 * _2015)) + _2280) + _2282) / (_2282 * 2.0f));  // [sem: expr_sat]
                          _2293 = 1.0f - ((_2288 * _2288) * (3.0f - (_2288 * 2.0f)));
                          if (!or((_2293 >= 1.0f), or((_1998 <= 0.0f), (_2293 <= 0.0f)))) {
                            _2300 = _2070 * _2017;
                            _2304 = max(_1997, 0.0001f);
                            // [sem: expr_sat]
                            _2328 = saturate(_2293 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_2300 * _2020) + _1994) + (_2304 * _2211)), (((_2300 * _2021) + _1995) + (_2304 * _2212)), (((_2300 * _2022) + _1999) + (_2304 * _2213))), 0.0f)).x) * _1998) * saturate(1.0f - abs((_2293 * 2.0f) + -1.0f))));
                          } else {
                            _2328 = _2293;  // [sem: expr_sat]
                          }
                          _2330 = (_1959 * _1988) * _2328;
                          _2339 = (_2330 + _1897);
                          _2340 = ((_2330 * _2029) + _1898);
                          _2341 = ((_2330 * _2030) + _1899);
                          _2342 = ((_2330 * _2031) + _1900);
                        }
                      }
                    } else {
                      _2339 = _1897;
                      _2340 = _1898;
                      _2341 = _1899;
                      _2342 = _1900;
                    }
                  } else {
                    _2339 = _1897;
                    _2340 = _1898;
                    _2341 = _1899;
                    _2342 = _1900;
                  }
                } else {
                  _2339 = _1897;
                  _2340 = _1898;
                  _2341 = _1899;
                  _2342 = _1900;
                }
                _2343 = (int)(_1901) + (int)(1);
                if ((uint)_2343 < (uint)16) {
                  _1897 = _2339;
                  _1898 = _2340;
                  _1899 = _2341;
                  _1900 = _2342;
                  _1901 = _2343;
                  continue;
                } else {
                  _2346 = _2339;
                  _2347 = _2340;
                  _2348 = _2341;
                  _2349 = _2342;
                }
              } else {
                _2346 = _1897;
                _2347 = _1898;
                _2348 = _1899;
                _2349 = _1900;
              }
              break;
              break;
            }
            if (_2346 > 1e-06f) {
              _2352 = max(_2346, 1e-06f);
              _2357 = (_2347 / _2352);
              _2358 = (_2348 / _2352);
              _2359 = (_2349 / _2352);
            } else {
              _2357 = 1.0f;
              _2358 = 1.0f;
              _2359 = 1.0f;
            }
            _2362 = saturate(_2346);  // [sem: _2346_sat]
            _2363 = _2357;
            _2364 = _2358;
            _2365 = _2359;
          } else {
            _2362 = 0.0f;  // [sem: _2346_sat]
            _2363 = 1.0f;
            _2364 = 1.0f;
            _2365 = 1.0f;
          }
          _2366 = _2362 + _1889;
          if (_2366 > 1e-06f) {
            _2375 = max(_2366, 1e-06f);
            _2380 = (((_2363 * _2362) + _1889) / _2375);
            _2381 = (((_2364 * _2362) + _1889) / _2375);
            _2382 = (((_2365 * _2362) + _1889) / _2375);
          } else {
            _2380 = 1.0f;
            _2381 = 1.0f;
            _2382 = 1.0f;
          }
          _2383 = saturate(_2366);  // [sem: _2366_sat]
          _2384 = _viewPos.y;
          _2385 = _700 - _2384;
          _2388 = sqrt(_1684 + (_2385 * _2385));
          _2392 = _heightFogScale;
          _2394 = max(1e-06f, (_2392 * 0.0025f));
          _2395 = _cloudScroll.x;
          _2396 = _cloudScroll.y;
          _2397 = _2394 * _2395;
          _2398 = _2394 * _2396;
          _2399 = _2394 * _699;
          _2400 = _2394 * _700;
          _2401 = _2394 * _701;
          _2403 = _heightScaleMin;
          _2404 = _heightScaleMax;
          // [sem: _3__36__0__0__g_texCloudDetail_sampleLod]
          _2427 = __3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_2399 * 6.393882f) - (_2397 * 1.871f)), (_2400 * 6.393882f), ((_2401 * 6.393882f) - (_2398 * 1.871f))), 0.0f);
          _2433 = _heightFogNoiseRange_reserved.x;
          _2435 = saturate(1.0f - _2433);  // [sem: expr_sat]
          _2441 = _heightFogDensityVolumeInfo.x;
          _2443 = select(((uint)_2441 < (uint)17), _2441, 0);
          if (!or((_738 == 0), (_2443 == 0))) {
            _2449 = 0.0f;
            _2450 = 0.0f;
            _2451 = 0.0f;
            _2452 = 0.0f;
            _2453 = 0.0f;
            _2454 = 0.0f;
            _2455 = 0.0f;
            _2456 = 0.0f;
            _2457 = 0;
            while(true) {
              if ((uint)_2457 < (uint)_2443) {
                if (!((((int)((uint)(1) << _2457)) & _738) == 0)) {
                  _2466 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_2457]._relativeWorldToLocal)[0].x;
                  _2467 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_2457]._relativeWorldToLocal)[1].x;
                  _2468 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_2457]._relativeWorldToLocal)[2].x;
                  _2470 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_2457]._relativeWorldToLocal)[0].y;
                  _2471 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_2457]._relativeWorldToLocal)[1].y;
                  _2472 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_2457]._relativeWorldToLocal)[2].y;
                  _2474 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_2457]._relativeWorldToLocal)[0].z;
                  _2475 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_2457]._relativeWorldToLocal)[1].z;
                  _2476 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_2457]._relativeWorldToLocal)[2].z;
                  _2478 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_2457]._relativeWorldToLocal)[0].w;
                  _2479 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_2457]._relativeWorldToLocal)[1].w;
                  _2480 = float4x4(__3__37__0__0__g_heightFogDensityVolumes[_2457]._relativeWorldToLocal)[2].w;
                  _2482 = __3__37__0__0__g_heightFogDensityVolumes[_2457]._fogParameter.x;
                  _2483 = __3__37__0__0__g_heightFogDensityVolumes[_2457]._fogParameter.y;
                  _2484 = __3__37__0__0__g_heightFogDensityVolumes[_2457]._fogParameter.z;
                  _2485 = __3__37__0__0__g_heightFogDensityVolumes[_2457]._fogParameter.w;
                  _2487 = __3__37__0__0__g_heightFogDensityVolumes[_2457]._maskParameter.y;
                  _2489 = __3__37__0__0__g_heightFogDensityVolumes[_2457]._shapeParameter.x;
                  _2490 = __3__37__0__0__g_heightFogDensityVolumes[_2457]._shapeParameter.z;
                  _2492 = __3__37__0__0__g_heightFogDensityVolumes[_2457]._scatteringTint.x;
                  _2493 = __3__37__0__0__g_heightFogDensityVolumes[_2457]._scatteringTint.y;
                  _2494 = __3__37__0__0__g_heightFogDensityVolumes[_2457]._scatteringTint.z;
                  _2498 = mad(_2474, _701, mad(_2470, _700, (_2466 * _699))) + _2478;
                  _2502 = mad(_2475, _701, mad(_2471, _700, (_2467 * _699))) + _2479;
                  _2506 = mad(_2476, _701, mad(_2472, _700, (_2468 * _699))) + _2480;
                  _2508 = saturate(_2489) * 0.5f;
                  _2512 = 0.5f - _2508;
                  _2513 = abs(_2498) - _2512;
                  _2514 = abs(_2502) - _2512;
                  _2515 = abs(_2506) - _2512;
                  _2516 = max(_2513, 0.0f);
                  _2517 = max(_2514, 0.0f);
                  _2518 = max(_2515, 0.0f);
                  _2529 = min(max(_2513, max(_2514, _2515)), 0.0f) + (sqrt(((_2517 * _2517) + (_2516 * _2516)) + (_2518 * _2518)) - _2508);
                  if (!(_2529 >= 0.0f)) {
                    _2532 = __3__37__0__0__g_heightFogDensityVolumes[_2457]._shapeParameter.y;
                    _2533 = __3__37__0__0__g_heightFogDensityVolumes[_2457]._maskParameter.x;
                    _2536 = max((saturate(_2533) * 0.5f), 0.0001f);
                    _2538 = saturate(_2532) * 0.25f;
                    bool __branch_chain_2531;
                    if (!(_2538 > 0.0f)) {
                      _2558 = _2529;
                      __branch_chain_2531 = true;
                    } else {
                      if (!(_2529 > ((-0.0f - _2536) - _2538))) {
                        _2558 = _2529;
                        __branch_chain_2531 = true;
                      } else {
                        _2545 = max(_2490, 0.0001f);
                        _2555 = ((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_2545 * _2498), (_2545 * _2502), (_2545 * _2506)), 0.0f)).x)) * _2538) + _2529;
                        if (!(_2555 >= 0.0f)) {
                          _2558 = _2555;
                          __branch_chain_2531 = true;
                        } else {
                          _2568 = 0.0f;
                          __branch_chain_2531 = false;
                        }
                      }
                    }
                    if (__branch_chain_2531) {
                      _2561 = saturate((_2558 + _2536) / _2536);  // [sem: expr_sat]
                      _2568 = (1.0f - ((_2561 * _2561) * (3.0f - (_2561 * 2.0f))));
                    }
                  } else {
                    _2568 = 0.0f;
                  }
                  _2569 = _2568 * _2487;
                  if (!(_2569 <= 0.0f)) {
                    _2588 = (_2569 + _2449);
                    _2589 = ((_2569 * _2482) + _2450);
                    _2590 = ((_2569 * _2483) + _2451);
                    _2591 = ((_2569 * _2484) + _2452);
                    _2592 = ((_2569 * _2485) + _2453);
                    _2593 = ((_2569 * _2492) + _2454);
                    _2594 = ((_2569 * _2493) + _2455);
                    _2595 = ((_2569 * _2494) + _2456);
                  } else {
                    _2588 = _2449;
                    _2589 = _2450;
                    _2590 = _2451;
                    _2591 = _2452;
                    _2592 = _2453;
                    _2593 = _2454;
                    _2594 = _2455;
                    _2595 = _2456;
                  }
                } else {
                  _2588 = _2449;
                  _2589 = _2450;
                  _2590 = _2451;
                  _2591 = _2452;
                  _2592 = _2453;
                  _2593 = _2454;
                  _2594 = _2455;
                  _2595 = _2456;
                }
                _2596 = (int)(_2457) + (int)(1);
                if ((uint)_2596 < (uint)16) {
                  _2449 = _2588;
                  _2450 = _2589;
                  _2451 = _2590;
                  _2452 = _2591;
                  _2453 = _2592;
                  _2454 = _2593;
                  _2455 = _2594;
                  _2456 = _2595;
                  _2457 = _2596;
                  continue;
                } else {
                  _2599 = _2588;
                  _2600 = _2589;
                  _2601 = _2590;
                  _2602 = _2591;
                  _2603 = _2592;
                  _2604 = _2593;
                  _2605 = _2594;
                  _2606 = _2595;
                }
              } else {
                _2599 = _2449;
                _2600 = _2450;
                _2601 = _2451;
                _2602 = _2452;
                _2603 = _2453;
                _2604 = _2454;
                _2605 = _2455;
                _2606 = _2456;
              }
              break;
              break;
            }
            if (_2599 > 1e-06f) {
              _2609 = 1.0f / _2599;
              _2619 = (_2609 * _2604);
              _2620 = (_2609 * _2605);
              _2621 = (_2609 * _2606);
              _2622 = (_2609 * _2603);
              _2623 = (_2609 * _2600);
              _2624 = (_2609 * _2601);
              _2625 = (_2609 * _2602);
              _2626 = saturate(_2599);  // [sem: _2599_sat]
            } else {
              _2619 = 1.0f;
              _2620 = 1.0f;
              _2621 = 1.0f;
              _2622 = 1.0f;
              _2623 = 0.0f;
              _2624 = 0.0f;
              _2625 = 0.0f;
              _2626 = 0.0f;  // [sem: _2599_sat]
            }
          } else {
            _2619 = 1.0f;
            _2620 = 1.0f;
            _2621 = 1.0f;
            _2622 = 1.0f;
            _2623 = 0.0f;
            _2624 = 0.0f;
            _2625 = 0.0f;
            _2626 = 0.0f;  // [sem: _2599_sat]
          }
          _2627 = saturate(_2362);  // [sem: _2346_sat_sat]
          _2629 = (1.0f - _2627) * _2626;
          _2636 = (_2627 * (_2380 - _2619)) + _2619;
          _2637 = (_2627 * (_2381 - _2620)) + _2620;
          _2638 = (_2627 * (_2382 - _2621)) + _2621;
          _2639 = _heightFogFalloff;
          _2646 = _heightFogBaseline;
          _2652 = _heightFogDensity;
          _2653 = exp2((_2639 * -0.14426951f) * max(0.001f, (_1670 - _2646))) * _2652;
          _2659 = exp2((_2625 * -0.14426951f) * max(0.001f, (_1670 - _2624))) * _2623;
          _2667 = (((_2629 * (_2622 + -1.0f)) + 1.0f) * _723.y) * exp2((((_2629 * (_2625 - _2639)) + _2639) * -0.14426951f) * max(0.001f, ((_1670 - _2403) - ((_2404 - _2403) * _723.z))));
          _2668 = _2659 * _2629;
          _2671 = _2667 + (_2653 * (1.0f - _2629));
          _2672 = _2671 + _2668;
          _2673 = (_2672 > 1e-06f);
          if (_2673) {
            _2695 = ((_2671 + (_2668 * _2636)) / _2672);
            _2696 = ((_2671 + (_2668 * _2637)) / _2672);
            _2697 = ((_2671 + (_2668 * _2638)) / _2672);
          } else {
            _2695 = (((_2636 + -1.0f) * _2629) + 1.0f);
            _2696 = (((_2637 + -1.0f) * _2629) + 1.0f);
            _2697 = (((_2638 + -1.0f) * _2629) + 1.0f);
          }
          _2699 = select(_2673, (_2668 / _2672), _2629);
          _2706 = ((saturate(_2388 * 0.0078125f) * 2.0f) * ((((1.0f - _2435) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_2399 * 0.5127f) - _2397), (_2400 * 0.5127f), ((_2401 * 0.5127f) - _2398)), 0.0f)).x))) * (((0.5f - _2427.x) * saturate((_2388 + -300.0f) * 0.0025f)) + _2427.x)) + _2435)) * ((lerp(_2653, _2659, _2629)) + _2667);
          _2707 = _700 - _755;
          _2709 = (_1689 + _2707) / _768;
          _2712 = or((_1668 > 0.0f), (_1668 > _1664));
          _2713 = select(_2712, _1667, _1663);
          _2714 = select(_2712, _1668, _1664);
          _2715 = select(_2712, _1669, _1665);
          _2716 = (_2714 > 0.0f);
          _2725 = ((0.5f - (((float)((int)((int)((int)(uint)(_2716)) - (int)((int)(uint)((int)(_2714 < 0.0f)))))) * 0.5f)) * _768) + _1690;
          if (_700 < _1690) {
            _2728 = dot(float3(0.0f, 1.0f, 0.0f), float3(_2713, _2714, _2715));
            _2734 = select((abs(_2728) < 1e-08f), 1e+08f, ((_2725 - dot(float3(0.0f, 1.0f, 0.0f), float3(_699, _700, _701))) / _2728));
            _2740 = ((_2734 * _2713) + _699);
            _2741 = _2725;
            _2742 = ((_2734 * _2715) + _701);
          } else {
            _2740 = _699;
            _2741 = _700;
            _2742 = _701;
          }
          _2755 = _cloudScatteringCoefficient;
          _2756 = _2755 / _694;
          _2761 = abs(_2714);
          _2763 = saturate(_2761 * 4.0f);  // [sem: expr_sat]
          _2765 = (_2763 * _2763) * exp2(((_694 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3((((_2740 - _746) * 5e-05f) + 0.5f), ((_2741 - _755) / _768), (((_2742 - _747) * 5e-05f) + 0.5f)), 0.0f)).x)) * _2756);
          _2771 = ((1.0f - _2765) * saturate((_2707 - _768) * 0.1f)) + _2765;
          _2774 = -0.0f - _2756;
          _2775 = (log2(_2771) * 0.6931472f) / _2774;
          _2779 = (log2(max(_2771, 0.5f)) * 0.6931472f) / _2774;
          bool __branch_chain_2739;
          if (and((_2709 >= 0.0f), (_2709 <= 1.0f))) {
            _2786 = 16;
            __branch_chain_2739 = true;
          } else {
            if (_2362 > 0.001f) {
              _2786 = 8;
              __branch_chain_2739 = true;
            } else {
              _5227 = _2775;
              _5228 = _2779;
              __branch_chain_2739 = false;
            }
          }
          if (__branch_chain_2739) {
            if (_2383 > 0.001f) {
              _2790 = _cloudDensityVolumeInfo.y;
              if (or((!(_2362 > 0.001f)), ((_2786 & _2790) == 0))) {
                _2884 = (_700 - _1690) / _768;
                if (and(and((_2884 >= 0.0f), (_2884 <= 1.0f)), (_2761 > 0.001f))) {
                  _2899 = min(300.0f, (((_1690 - _700) + select(_2716, _768, 0.0f)) / _2714));
                } else {
                  _2899 = 300.0f;
                }
                if (!((uint)((int)((uint)((uint)(_890)) + (uint)(-1))) > (uint)15)) {
                  if ((_2790 & 1) == 0) {
                    _3104 = 0.0f;
                    _3105 = 3.4028235e+38f;
                    _3106 = ((int)((uint)((uint)(1) << (_890 & 31)) + (uint)(-1)));
                  } else {
                    _2911 = 0;
                    _2912 = 3.4028235e+38f;
                    _2913 = 0.0f;
                    _2914 = 0;
                    while(true) {
                      if ((uint)_2911 < (uint)_890) {
                        _2919 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2911]._relativeWorldToLocal)[0].x;
                        _2920 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2911]._relativeWorldToLocal)[1].x;
                        _2921 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2911]._relativeWorldToLocal)[2].x;
                        _2923 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2911]._relativeWorldToLocal)[0].y;
                        _2924 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2911]._relativeWorldToLocal)[1].y;
                        _2925 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2911]._relativeWorldToLocal)[2].y;
                        _2927 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2911]._relativeWorldToLocal)[0].z;
                        _2928 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2911]._relativeWorldToLocal)[1].z;
                        _2929 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2911]._relativeWorldToLocal)[2].z;
                        _2931 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2911]._relativeWorldToLocal)[0].w;
                        _2932 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2911]._relativeWorldToLocal)[1].w;
                        _2933 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2911]._relativeWorldToLocal)[2].w;
                        _2937 = mad(_2927, _701, mad(_2923, _700, (_2919 * _699))) + _2931;
                        _2941 = mad(_2928, _701, mad(_2924, _700, (_2920 * _699))) + _2932;
                        _2945 = mad(_2929, _701, mad(_2925, _700, (_2921 * _699))) + _2933;
                        _2948 = mad(_2927, _2715, mad(_2923, _2714, (_2919 * _2713)));
                        _2951 = mad(_2928, _2715, mad(_2924, _2714, (_2920 * _2713)));
                        _2954 = mad(_2929, _2715, mad(_2925, _2714, (_2921 * _2713)));
                        _2955 = abs(_2948);
                        bool __defer_2916_2960 = false;
                        if (!(_2955 < 1e-06f) || !(abs(_2937) > 0.5f)) {
                          __defer_2916_2960 = true;
                        } else {
                          _3094 = _2912;
                          _3095 = _2913;
                          _3096 = _2914;
                        }
                        if (__defer_2916_2960) {
                          _2961 = abs(_2951);
                          bool __defer_2960_2966 = false;
                          if (!(_2961 < 1e-06f) || !(abs(_2941) > 0.5f)) {
                            __defer_2960_2966 = true;
                          } else {
                            _3094 = _2912;
                            _3095 = _2913;
                            _3096 = _2914;
                          }
                          if (__defer_2960_2966) {
                            _2967 = abs(_2954);
                            bool __defer_2966_2972 = false;
                            if (!(_2967 < 1e-06f) || !(abs(_2945) > 0.5f)) {
                              __defer_2966_2972 = true;
                            } else {
                              _3094 = _2912;
                              _3095 = _2913;
                              _3096 = _2914;
                            }
                            if (__defer_2966_2972) {
                              _2982 = max(_2955, 1e-06f) * select((_2948 < 0.0f), -1.0f, 1.0f);
                              _2983 = max(_2961, 1e-06f) * select((_2951 < 0.0f), -1.0f, 1.0f);
                              _2984 = max(_2967, 1e-06f) * select((_2954 < 0.0f), -1.0f, 1.0f);
                              _2988 = (-0.5f - _2937) / _2982;
                              _2989 = (-0.5f - _2941) / _2983;
                              _2990 = (-0.5f - _2945) / _2984;
                              _2994 = (0.5f - _2937) / _2982;
                              _2995 = (0.5f - _2941) / _2983;
                              _2996 = (0.5f - _2945) / _2984;
                              _3007 = max(max(max(min(_2988, _2994), min(_2989, _2995)), min(_2990, _2996)), 0.0f);
                              _3008 = min(min(min(max(_2988, _2994), max(_2989, _2995)), max(_2990, _2996)), 3.4028235e+38f);
                              if (!(_3008 < _3007)) {
                                _3012 = __3__37__0__0__g_cloudDensityVolumes[_2911]._shapeParameter.z;
                                _3013 = __3__37__0__0__g_cloudDensityVolumes[_2911]._shapeParameter.w;
                                _3015 = __3__37__0__0__g_cloudDensityVolumes[_2911]._macroNoiseParameter.y;
                                _3017 = __3__37__0__0__g_cloudDensityVolumes[_2911]._modeParameter.x;
                                _3020 = __3__37__0__0__g_cloudDensityVolumes[_2911]._tornadoParameter.x;
                                _3021 = __3__37__0__0__g_cloudDensityVolumes[_2911]._tornadoParameter.y;
                                _3026 = (max(_3015, 0.0f) * 0.5f) + (max(_3013, 0.0001f) - _3012);
                                if (_3017 == 1) {
                                  _3031 = __3__37__0__0__g_cloudDensityVolumes[_2911]._animationParameter.x;
                                  _3032 = __3__37__0__0__g_cloudDensityVolumes[_2911]._spiralParameter.z;
                                  _3033 = __3__37__0__0__g_cloudDensityVolumes[_2911]._spiralParameter.y;
                                  _3035 = __3__37__0__0__g_cloudDensityVolumes[_2911]._vortexParameter.w;
                                  _3054 = (((_3026 + 1.001f) + max(_3031, 0.0f)) + (max(_3035, 0.0f) * 0.5f));
                                  _3055 = (1.0f / max(max(_3033, _3032), 0.0001f));
                                } else {
                                  if (_3017 == 2) {
                                    _3054 = ((_3026 + 0.001f) + max(max(_3020, _3021), 0.0001f));
                                    _3055 = 0.0f;
                                  } else {
                                    _3054 = (_3026 + 1.001f);
                                    _3055 = 1.0f;
                                  }
                                }
                                _3056 = _3054 * 0.5f;
                                if (!(_3056 <= 0.0f)) {
                                  _3059 = _3055 * _2941;
                                  _3060 = _3055 * _2951;
                                  _3061 = dot(float3(_2948, _3060, _2954), float3(_2948, _3060, _2954));
                                  _3064 = dot(float3(_2937, _3059, _2945), float3(_2937, _3059, _2945)) - (_3056 * _3056);
                                  bool __defer_3058_3084 = false;
                                  if (_3061 < 1e-12f) {
                                    _3085 = (_3064 < 0.0f);
                                    _3086 = _3007;
                                    _3087 = _3008;
                                    __defer_3058_3084 = true;
                                  } else {
                                    _3069 = dot(float3(_2937, _3059, _2945), float3(_2948, _3060, _2954));
                                    _3072 = (_3069 * _3069) - (_3064 * _3061);
                                    if (!(_3072 < 0.0f)) {
                                      _3075 = sqrt(_3072);
                                      _3079 = max(_3007, (((-0.0f - _3069) - _3075) / _3061));
                                      _3082 = min(_3008, ((_3075 - _3069) / _3061));
                                      _3085 = (_3082 >= _3079);
                                      _3086 = _3079;
                                      _3087 = _3082;
                                      __defer_3058_3084 = true;
                                    } else {
                                      _3094 = _2912;
                                      _3095 = _2913;
                                      _3096 = _2914;
                                    }
                                  }
                                  if (__defer_3058_3084) {
                                    if (_3085) {
                                      _3094 = min(_2912, _3086);
                                      _3095 = max(_2913, _3087);
                                      _3096 = ((int)(_2914) | (int)((int)((uint)(1) << _2911)));
                                    } else {
                                      _3094 = _2912;
                                      _3095 = _2913;
                                      _3096 = _2914;
                                    }
                                  }
                                } else {
                                  _3094 = _2912;
                                  _3095 = _2913;
                                  _3096 = _2914;
                                }
                              } else {
                                _3094 = _2912;
                                _3095 = _2913;
                                _3096 = _2914;
                              }
                            }
                          }
                        }
                        _3097 = (int)(_2911) + (int)(1);
                        if ((uint)_3097 < (uint)16) {
                          _2911 = _3097;
                          _2912 = _3094;
                          _2913 = _3095;
                          _2914 = _3096;
                          continue;
                        } else {
                          _3100 = _3094;
                          _3101 = _3095;
                          _3102 = _3096;
                        }
                      } else {
                        _3100 = _2912;
                        _3101 = _2913;
                        _3102 = _2914;
                      }
                      _3104 = _3100;
                      _3105 = _3101;
                      _3106 = _3102;
                      break;
                    }
                  }
                } else {
                  _3104 = 3.4028235e+38f;
                  _3105 = 0.0f;
                  _3106 = 0;
                }
                _3107 = _2899 * 0.2f;
                _3111 = _2899 * 0.1f;
                _3119 = 0.0f;
                _3120 = _3107;
                _3121 = (_3107 * _2713);
                _3122 = (_3107 * _2714);
                _3123 = (_3107 * _2715);
                _3124 = _3111;
                _3125 = ((_3111 * _2713) + _699);
                _3126 = ((_3111 * _2714) + _700);
                _3127 = ((_3111 * _2715) + _701);
                _3128 = 0;
                while(true) {
                  _3132 = select(and((_3124 >= _3104), (_3124 <= _3105)), _3106, 0);
                  _3133 = _3126 + _770;
                  _3137 = (_3127 * _3127) + (_3125 * _3125);
                  _3141 = _earthRadius;
                  _3142 = -0.0f - _3141;
                  _3143 = sqrt(_3137 + (_3133 * _3133)) - _3141;
                  _3145 = _viewPos.x;
                  _3146 = _viewPos.z;
                  _3147 = _3125 - _3145;
                  _3148 = _3127 - _3146;
                  _3152 = sqrt((_3147 * _3147) + (_3148 * _3148));
                  _3154 = _cloudAltitude;
                  _3158 = max(((_3152 * _3152) + -400000.0f), 0.0f) * 1e-06f;
                  _3162 = _cloudThickness;
                  _3163 = ((_3143 - _3154) + _3158) / _3162;
                  _3164 = (_3132 == 0);
                  bool __defer_3118_3860 = false;
                  bool __defer_3118_3177 = false;
                  if (!(_3164) || ((_3164) && (!(or((_3163 < 0.0f), (_3163 > 1.0f)))))) {
                    __defer_3118_3177 = true;
                  } else {
                    bool __branch_chain_3169;
                    if (!and((_3124 > _3105), (_3143 > (_3162 + _3154)))) {
                      _3861 = _3119;
                      __branch_chain_3169 = true;
                    } else {
                      if (!(dot(float3(_3125, _3133, _3127), float3(_2713, _2714, _2715)) >= 0.0f)) {
                        _3861 = _3119;
                        __branch_chain_3169 = true;
                      } else {
                        _3873 = _3119;
                        __branch_chain_3169 = false;
                      }
                    }
                    if (__branch_chain_3169) {
                      __defer_3118_3860 = true;
                    }
                  }
                  if (__defer_3118_3177) {
                    _3178 = _3154 - _3158;
                    _3180 = _cloudAlpha;
                    _3182 = _cloudDetailScale;
                    _3183 = _3182 * 0.004f;
                    _3184 = _cloudDetailRatio;
                    _3185 = _cloudBaseScale;
                    _3186 = _3185 * 0.0004f;
                    _3187 = _cloudBaseContrast;
                    _3188 = _3141 + _3126;
                    _3194 = ((_3142 - _3178) + sqrt(_3137 + (_3188 * _3188))) / _3162;
                    if (!or((_3194 < 0.0f), (_3194 > 1.0f))) {
                      _3201 = _cloudBaseDensity;
                      _3207 = _cloudSeed;
                      _3209 = _time.x;
                      _3210 = _cloudFlow;
                      _3211 = _cloudScrollMultiplier;
                      _3215 = (((_3211 * 0.001f) * _3210) * _3209) + _3207;
                      _3216 = _3126 - _3178;
                      _3217 = _3186 * _3125;
                      _3219 = _3186 * _3127;
                      _3220 = (_3186 * _3216) - _3215;
                      _3222 = _cloudScroll.x;
                      _3223 = _cloudScroll.y;
                      _3224 = _3185 * -0.0019999999f;
                      _3225 = _3222 * _3224;
                      _3226 = _3223 * _3224;
                      _3233 = _3222 * _3186;
                      _3234 = _3223 * _3186;
                      _3237 = (_3233 * -0.9863413f) - (_3234 * 0.3600427f);
                      _3240 = (_3233 * 0.3600427f) - (_3234 * 0.9863413f);
                      _3254 = 1.0f - sqrt(saturate((1.0f - _3194) * 1.4285715f));
                      _3256 = saturate(_3194 * 10.0f);  // [sem: expr_sat]
                      _3260 = max((_3254 * 0.5f), ((_3254 * _3254) * _3254));
                      _3261 = (_3187 * 10.0f) + 1.0f;
                      _3263 = (_723.x + -1.55f) + (saturate((_3201 * 0.5f) + 0.175f) * 3.0f);
                      _3273 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_3217 * 0.7f) + 0.37f) + _3237), (_3220 + 0.29f), (((_3219 * 0.7f) + 0.71f) + _3240)), 0.0f)).x) + -0.5f) + (_3263 / _3261)) * ((_3187 * 12.857142f) + 1.2857143f)) - _3260) * _3256;
                      _3280 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_3225 + _3217), _3220, (_3226 + _3219)), 0.0f)).x) + -0.5f) * _3261) + _3263) - _3260) * _3256;
                      if (!and((_3273 <= 0.0f), (_3280 <= 0.0f))) {
                        _3285 = _3183 * _3125;
                        _3287 = _3183 * _3127;
                        _3288 = _3183 / _3186;
                        _3293 = (_3183 * _3216) - (_3288 * _3215);
                        _3302 = saturate(max((_3152 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                        _3304 = 1.884f - (_3302 * 1.413f);
                        _3305 = _3304 * _3183;
                        _3306 = _3305 * _3125;
                        _3308 = _3305 * _3127;
                        _3312 = -1.2355001f - (_3302 * 0.7065f);
                        _3313 = _3233 * _3312;
                        _3314 = _3234 * _3312;
                        _3322 = (_3305 * _3216) - ((_3215 * 4.355f) * _3288);
                        _3330 = (saturate(_3194 * 4.0f) * 0.8f) + 0.2f;
                        _3331 = (((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_3313 + (_3304 * _3225)) * _3288) + _3306), _3322, (((_3314 + (_3304 * _3226)) * _3288) + _3308)), 0.0f)).x) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_3288 * _3225) + _3285), _3293, ((_3288 * _3226) + _3287)), 0.0f)).x))) * _3330;
                        _3332 = _3237 * 1.4285715f;
                        _3333 = _3240 * 1.4285715f;
                        [branch]
                        if (_3273 > 0.0f) {
                          _3356 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_3288 * _3332) + _3285), _3293, ((_3288 * _3333) + _3287)), 0.0f)).x)) * _3330) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_3313 + (_3304 * _3332)) * _3288) + _3306), _3322, (((_3314 + (_3304 * _3333)) * _3288) + _3308)), 0.0f)).x));
                        } else {
                          _3356 = 0.0f;
                        }
                        _3359 = ((_3302 * 0.4f) + 0.1f) * _3184;
                        _3360 = _3356 * _3359;
                        _3365 = _3331 * _3359;
                        _3370 = _3356 * _3184;
                        _3375 = _3331 * _3184;
                        _3391 = ((1.0f - ((1.0f - saturate((_3280 - _3365) / (1.0f - _3365))) * (1.0f - saturate((_3273 - _3360) / (1.0f - _3360))))) * _3180);
                        _3392 = ((1.0f - ((1.0f - saturate((_3280 - _3375) / (1.0f - _3375))) * (1.0f - saturate((_3273 - _3370) / (1.0f - _3370))))) * _3180);
                      } else {
                        _3391 = 0.0f;
                        _3392 = 0.0f;
                      }
                    } else {
                      _3391 = 0.0f;
                      _3392 = 0.0f;
                    }
                    _3394 = _cloudDensityVolumeInfo.x;
                    _3396 = select(((uint)_3394 < (uint)17), _3394, 0);
                    if (!or(_3164, (_3396 == 0))) {
                      _3400 = _cloudDensityVolumeInfo.y;
                      _3402 = ((_3400 & 32) != 0);
                      _3404 = 0.0f;
                      _3405 = 0;
                      while(true) {
                        if ((uint)_3405 < (uint)_3396) {
                          if (!((((int)((uint)(1) << _3405)) & _3132) == 0)) {
                            _3414 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3405]._relativeWorldToLocal)[0].x;
                            _3415 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3405]._relativeWorldToLocal)[1].x;
                            _3416 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3405]._relativeWorldToLocal)[2].x;
                            _3418 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3405]._relativeWorldToLocal)[0].y;
                            _3419 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3405]._relativeWorldToLocal)[1].y;
                            _3420 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3405]._relativeWorldToLocal)[2].y;
                            _3422 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3405]._relativeWorldToLocal)[0].z;
                            _3423 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3405]._relativeWorldToLocal)[1].z;
                            _3424 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3405]._relativeWorldToLocal)[2].z;
                            _3426 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3405]._relativeWorldToLocal)[0].w;
                            _3427 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3405]._relativeWorldToLocal)[1].w;
                            _3428 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_3405]._relativeWorldToLocal)[2].w;
                            _3432 = mad(_3422, _3127, mad(_3418, _3126, (_3414 * _3125))) + _3426;
                            _3436 = mad(_3423, _3127, mad(_3419, _3126, (_3415 * _3125))) + _3427;
                            _3440 = mad(_3424, _3127, mad(_3420, _3126, (_3416 * _3125))) + _3428;
                            _3442 = abs(_3436);
                            _3448 = max((abs(_3432) + -0.5f), max((_3442 + -0.5f), (abs(_3440) + -0.5f)));
                            if (!(_3448 >= 0.0f)) {
                              _3452 = __3__37__0__0__g_cloudDensityVolumes[_3405]._shapeParameter.y;
                              _3455 = max((saturate(_3452) * 0.5f), 0.0001f);
                              _3458 = saturate((_3455 + _3448) / _3455);  // [sem: expr_sat]
                              _3463 = 1.0f - ((_3458 * _3458) * (3.0f - (_3458 * 2.0f)));
                              if (!(_3463 <= 0.0f)) {
                                bool __defer_3465_3491 = false;
                                if (!(_3402) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_3432 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_3436 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_3440 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_3405)) << 3))), 0))).x) > 0.5f)) {
                                  __defer_3465_3491 = true;
                                } else {
                                  _3834 = _3404;
                                }
                                if (__defer_3465_3491) {
                                  _3492 = __3__37__0__0__g_cloudDensityVolumes[_3405]._shapeParameter.x;
                                  _3493 = __3__37__0__0__g_cloudDensityVolumes[_3405]._shapeParameter.z;
                                  _3494 = __3__37__0__0__g_cloudDensityVolumes[_3405]._shapeParameter.w;
                                  _3496 = __3__37__0__0__g_cloudDensityVolumes[_3405]._macroNoiseParameter.x;
                                  _3497 = __3__37__0__0__g_cloudDensityVolumes[_3405]._macroNoiseParameter.y;
                                  _3498 = __3__37__0__0__g_cloudDensityVolumes[_3405]._macroNoiseParameter.z;
                                  _3499 = __3__37__0__0__g_cloudDensityVolumes[_3405]._macroNoiseParameter.w;
                                  _3501 = __3__37__0__0__g_cloudDensityVolumes[_3405]._detailNoiseParameter.x;
                                  _3502 = __3__37__0__0__g_cloudDensityVolumes[_3405]._detailNoiseParameter.y;
                                  _3503 = __3__37__0__0__g_cloudDensityVolumes[_3405]._detailNoiseParameter.z;
                                  _3504 = __3__37__0__0__g_cloudDensityVolumes[_3405]._detailNoiseParameter.w;
                                  _3506 = __3__37__0__0__g_cloudDensityVolumes[_3405]._modeParameter.x;
                                  _3507 = __3__37__0__0__g_cloudDensityVolumes[_3405]._modeParameter.y;
                                  _3509 = __3__37__0__0__g_cloudDensityVolumes[_3405]._vortexParameter.x;
                                  _3510 = __3__37__0__0__g_cloudDensityVolumes[_3405]._vortexParameter.y;
                                  _3511 = __3__37__0__0__g_cloudDensityVolumes[_3405]._vortexParameter.z;
                                  _3512 = __3__37__0__0__g_cloudDensityVolumes[_3405]._vortexParameter.w;
                                  _3514 = __3__37__0__0__g_cloudDensityVolumes[_3405]._spiralParameter.x;
                                  _3515 = __3__37__0__0__g_cloudDensityVolumes[_3405]._spiralParameter.y;
                                  _3516 = __3__37__0__0__g_cloudDensityVolumes[_3405]._spiralParameter.z;
                                  _3517 = __3__37__0__0__g_cloudDensityVolumes[_3405]._spiralParameter.w;
                                  _3519 = __3__37__0__0__g_cloudDensityVolumes[_3405]._animationParameter.x;
                                  _3520 = __3__37__0__0__g_cloudDensityVolumes[_3405]._animationParameter.y;
                                  _3521 = __3__37__0__0__g_cloudDensityVolumes[_3405]._animationParameter.z;
                                  _3522 = __3__37__0__0__g_cloudDensityVolumes[_3405]._animationParameter.w;
                                  _3524 = __3__37__0__0__g_cloudDensityVolumes[_3405]._flowParameter.x;
                                  _3525 = __3__37__0__0__g_cloudDensityVolumes[_3405]._flowParameter.y;
                                  _3526 = __3__37__0__0__g_cloudDensityVolumes[_3405]._flowParameter.z;
                                  _3528 = __3__37__0__0__g_cloudDensityVolumes[_3405]._tornadoParameter.x;
                                  _3529 = __3__37__0__0__g_cloudDensityVolumes[_3405]._tornadoParameter.y;
                                  _3530 = __3__37__0__0__g_cloudDensityVolumes[_3405]._tornadoParameter.z;
                                  _3531 = __3__37__0__0__g_cloudDensityVolumes[_3405]._tornadoParameter.w;
                                  bool __defer_3491_3568 = false;
                                  if (_3402) {
                                    __defer_3491_3568 = true;
                                  } else {
                                    _3537 = (max(_3497, 0.0f) * 0.5f) + (max(_3494, 0.0001f) - _3493);
                                    if (_3506 == 1) {
                                      _3559 = (((_3537 + 1.001f) + max(_3519, 0.0f)) + (max(_3512, 0.0f) * 0.5f));
                                      _3560 = (1.0f / max(max(_3515, _3516), 0.0001f));
                                    } else {
                                      if (_3506 == 2) {
                                        _3559 = ((_3537 + 0.001f) + max(max(_3528, _3529), 0.0001f));
                                        _3560 = 0.0f;
                                      } else {
                                        _3559 = (_3537 + 1.001f);
                                        _3560 = 1.0f;
                                      }
                                    }
                                    _3561 = _3559 * 0.5f;
                                    _3562 = _3560 * _3436;
                                    if (_3561 > 0.0f) {
                                      if (dot(float3(_3432, _3562, _3440), float3(_3432, _3562, _3440)) < (_3561 * _3561)) {
                                        __defer_3491_3568 = true;
                                      } else {
                                        _3834 = _3404;
                                      }
                                    } else {
                                      _3834 = _3404;
                                    }
                                  }
                                  if (__defer_3491_3568) {
                                    _3570 = _time.x;
                                    _3575 = sqrt((_3440 * _3440) + (_3432 * _3432)) * 2.0f;
                                    _3579 = saturate(1.0f - (_3575 / max(_3510, 0.0001f)));  // [sem: expr_sat]
                                    _3580 = _3570 * _3522;
                                    _3581 = (_3506 == 1);
                                    _3582 = (_3506 == 2);
                                    bool __defer_3568_3692 = false;
                                    bool __defer_3568_3681 = false;
                                    if (_3581) {
                                      _3659 = exp2(log2(_3579) * max(_3517, 0.0001f));
                                      _3661 = max(_3516, 0.0001f);
                                      _3665 = _3436 / (((max(_3515, 0.0001f) - _3661) * _3659) + _3661);
                                      _3672 = (((_3579 * _3579) * _3509) * ((_3575 * _3511) + _3436)) - (_3579 * _3580);
                                      _3673 = sin(_3672);
                                      _3674 = cos(_3672);
                                      _3677 = (_3674 * _3432) - (_3673 * _3440);
                                      _3680 = (_3674 * _3440) + (_3673 * _3432);
                                      if (_3582) {
                                        _3682 = 0.0f;
                                        _3683 = 1.0f;
                                        _3684 = _3659;
                                        _3685 = _3579;
                                        _3686 = _3677;
                                        _3687 = _3665;
                                        _3688 = _3680;
                                        __defer_3568_3681 = true;
                                      } else {
                                        _3693 = _3659;
                                        _3694 = _3677;
                                        _3695 = _3665;
                                        _3696 = _3680;
                                        __defer_3568_3692 = true;
                                      }
                                    } else {
                                      if (_3582) {
                                        _3586 = saturate(_3436 + 0.5f);  // [sem: expr_sat]
                                        _3592 = max(_3528, 0.0001f);
                                        _3595 = ((max(_3529, 0.0001f) - _3592) * exp2(log2(_3586) * max(_3530, 0.0001f))) + _3592;
                                        _3597 = atan(_3440 / _3432);
                                        _3600 = (_3432 < 0.0f);
                                        _3601 = (_3432 == 0.0f);
                                        _3602 = (_3440 >= 0.0f);
                                        _3603 = (_3440 < 0.0f);
                                        _3613 = max(((float)((uint)((uint)(_3507)))), 1.0f);
                                        _3614 = _3586 * _3511;
                                        _3625 = _3595 * _3504;
                                        _3627 = max((_3595 - _3625), 0.0f);
                                        _3628 = _3575 - _3627;
                                        _3629 = _3627 * (acos(min(max(cos(((((_3614 * -6.2831855f) - _3580) + select(and(_3601, _3602), 1.5707964f, select(and(_3601, _3603), -1.5707964f, select(and(_3600, _3603), (_3597 + -3.1415927f), select(and(_3600, _3602), (_3597 + 3.1415927f), _3597))))) * _3613) + _3514), -1.0f), 1.0f)) / _3613);
                                        _3634 = _3575 - _3595;
                                        _3643 = saturate(1.0f - (_3575 / _3595));  // [sem: expr_sat]
                                        _3646 = ((_3643 + _3614) * _3509) - _3580;
                                        _3647 = sin(_3646);
                                        _3648 = cos(_3646);
                                        _3682 = ((saturate(_3512) * (((-0.0f - _3634) - _3625) + sqrt((_3628 * _3628) + (_3629 * _3629)))) + _3634);
                                        _3683 = _3595;
                                        _3684 = 0.0f;
                                        _3685 = _3643;
                                        _3686 = ((_3648 * _3432) - (_3647 * _3440));
                                        _3687 = _3436;
                                        _3688 = ((_3648 * _3440) + (_3647 * _3432));
                                        __defer_3568_3681 = true;
                                      } else {
                                        _3693 = 0.0f;
                                        _3694 = _3432;
                                        _3695 = _3436;
                                        _3696 = _3440;
                                        __defer_3568_3692 = true;
                                      }
                                    }
                                    if (__defer_3568_3681) {
                                      _3708 = _3683;
                                      _3709 = _3684;
                                      _3710 = _3685;
                                      _3711 = _3686;
                                      _3712 = _3687;
                                      _3713 = _3688;
                                      _3714 = max(_3682, ((_3442 * 2.0f) + -1.0f));
                                    }
                                    if (__defer_3568_3692) {
                                      _3697 = _3694 * 2.0f;
                                      _3698 = _3695 * 2.0f;
                                      _3699 = _3696 * 2.0f;
                                      _3708 = 1.0f;
                                      _3709 = _3693;
                                      _3710 = _3579;
                                      _3711 = _3694;
                                      _3712 = _3695;
                                      _3713 = _3696;
                                      _3714 = (sqrt(((_3698 * _3698) + (_3697 * _3697)) + (_3699 * _3699)) + -1.0f);
                                    }
                                    if (_3497 > 0.0f) {
                                      _3717 = _3570 * _3520;
                                      _3721 = max(_3496, 0.0001f);
                                      _3739 = (_3714 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_3717 * _3524) + _3498) + (_3721 * _3711)), (((_3717 * _3525) + _3499) + (_3721 * _3712)), (((_3717 * _3526) + _3503) + (_3721 * _3713))), 0.0f)).x) + -0.5f) * _3497));
                                    } else {
                                      _3739 = _3714;
                                    }
                                    if (and(_3581, (_3512 > 0.0f))) {
                                      _3744 = atan(_3440 / _3432);
                                      _3747 = (_3432 < 0.0f);
                                      _3748 = (_3432 == 0.0f);
                                      _3749 = (_3440 >= 0.0f);
                                      _3750 = (_3440 < 0.0f);
                                      _3772 = (_3739 - (((_3512 * 0.5f) * _3710) * cos(((((_3575 * _3511) - _3580) + select(and(_3748, _3749), 1.5707964f, select(and(_3748, _3750), -1.5707964f, select(and(_3747, _3750), (_3744 + -3.1415927f), select(and(_3747, _3749), (_3744 + 3.1415927f), _3744))))) * max(((float)((uint)((uint)(_3507)))), 1.0f)) + _3514)));
                                    } else {
                                      _3772 = _3739;
                                    }
                                    if (and(_3582, (_3531 > 0.0f))) {
                                      _3780 = max(_3772, ((_3708 * _3531) - _3575));
                                    } else {
                                      _3780 = _3772;
                                    }
                                    _3782 = max(_3494, 0.0001f);
                                    _3788 = saturate((((_3493 - (_3709 * _3519)) + _3780) + _3782) / (_3782 * 2.0f));  // [sem: expr_sat]
                                    _3793 = 1.0f - ((_3788 * _3788) * (3.0f - (_3788 * 2.0f)));
                                    if (!or((_3793 >= 1.0f), or(or(((_2790 & 2) != 0), (_3502 <= 0.0f)), (_3793 <= 0.0f)))) {
                                      _3801 = _3570 * _3521;
                                      _3805 = max(_3501, 0.0001f);
                                      // [sem: expr_sat]
                                      _3829 = saturate(_3793 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_3801 * _3524) + _3498) + (_3805 * _3711)), (((_3801 * _3525) + _3499) + (_3805 * _3712)), (((_3801 * _3526) + _3503) + (_3805 * _3713))), 0.0f)).x) * _3502) * saturate(1.0f - abs((_3793 * 2.0f) + -1.0f))));
                                    } else {
                                      _3829 = _3793;  // [sem: expr_sat]
                                    }
                                    _3834 = (((_3463 * _3492) * _3829) + _3404);
                                  }
                                }
                              } else {
                                _3834 = _3404;
                              }
                            } else {
                              _3834 = _3404;
                            }
                          } else {
                            _3834 = _3404;
                          }
                          _3835 = (int)(_3405) + (int)(1);
                          if ((uint)_3835 < (uint)16) {
                            _3404 = _3834;
                            _3405 = _3835;
                            continue;
                          } else {
                            _3838 = _3834;
                          }
                        } else {
                          _3838 = _3404;
                        }
                        break;
                        break;
                      }
                      _3841 = saturate(_3838);  // [sem: _3838_sat]
                    } else {
                      _3841 = 0.0f;  // [sem: _3838_sat]
                    }
                    _3843 = saturate(_3841 + _3391);  // [sem: expr_sat]
                    _3847 = _distanceScale;
                    _3848 = _cloudScatteringCoefficient;
                    _3861 = ((((exp2((((_3119 * -0.0072134747f) * _3120) * _3847) * (_3848 / _3847)) * (saturate(_3841 + _3392) - _3843)) + _3843) * _3120) + _3119);
                    __defer_3118_3860 = true;
                  }
                  if (__defer_3118_3860) {
                    _3862 = _3124 + _3120;
                    _3863 = _3125 + _3121;
                    _3864 = _3126 + _3122;
                    _3865 = _3127 + _3123;
                    _3866 = _3120 * 1.3f;
                    _3867 = _3121 * 1.3f;
                    _3868 = _3122 * 1.3f;
                    _3869 = _3123 * 1.3f;
                    _3870 = (int)(_3128) + (int)(1);
                    if ((uint)_3870 < (uint)6) {
                      _3119 = _3861;
                      _3120 = _3866;
                      _3121 = _3867;
                      _3122 = _3868;
                      _3123 = _3869;
                      _3124 = _3862;
                      _3125 = _3863;
                      _3126 = _3864;
                      _3127 = _3865;
                      _3128 = _3870;
                      continue;
                    } else {
                      _3873 = _3861;
                    }
                  }
                  break;
                  break;
                }
                _3875 = _distanceScale;
                _3879 = _cloudDensityVolumeInfo.y;
                _3883 = _climateTextureOnePixelMeter.x;
                _3884 = _climateTextureOnePixelMeter.y;
                // [sem: _3__36__0__0__g_climateTex2_sampleLod]
                _3892 = __3__36__0__0__g_climateTex2.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((((_699 / _3883) + _707) / _716), (1.0f - (((_701 / _3884) + _708) / _717))), 0.0f);
                _3896 = select(((_3879 & 4) != 0), 1, (((uint)((uint)(_3879)) >> 1) & 1));
                _3897 = _699 + 50.0f;
                _3898 = _700 + 200.0f;
                _3899 = _3897 - _3145;
                _3900 = _701 - _3146;
                _3904 = sqrt((_3899 * _3899) + (_3900 * _3900));
                _3909 = _3154 - (max(((_3904 * _3904) + -400000.0f), 0.0f) * 1e-06f);
                _3911 = _cloudAlpha;
                _3913 = _cloudDetailScale;
                _3914 = _3913 * 0.004f;
                _3915 = _cloudDetailRatio;
                _3916 = _cloudBaseScale;
                _3917 = _3916 * 0.0004f;
                _3918 = _cloudBaseContrast;
                _3919 = _3918 * 10.0f;
                _3920 = _3141 + _3898;
                _3922 = _3920 * _3920;
                _3928 = ((_3142 - _3909) + sqrt(((_3897 * _3897) + _1354) + _3922)) / _3162;
                if (!or((_3928 < 0.0f), (_3928 > 1.0f))) {
                  _3934 = _cloudBaseDensity;
                  _3940 = _cloudSeed;
                  _3942 = _time.x;
                  _3943 = _cloudFlow;
                  _3944 = _cloudScrollMultiplier;
                  _3948 = (((_3944 * 0.001f) * _3943) * _3942) + _3940;
                  _3949 = _3898 - _3909;
                  _3950 = _3917 * _3897;
                  _3952 = _3917 * _701;
                  _3953 = (_3917 * _3949) - _3948;
                  _3954 = _cloudScroll.x;
                  _3955 = _cloudScroll.y;
                  _3956 = _3916 * -0.0019999999f;
                  _3957 = _3956 * _3954;
                  _3958 = _3956 * _3955;
                  _3965 = _3917 * _3954;
                  _3966 = _3917 * _3955;
                  _3969 = (_3965 * -0.9863413f) - (_3966 * 0.3600427f);
                  _3972 = (_3965 * 0.3600427f) - (_3966 * 0.9863413f);
                  _3986 = 1.0f - sqrt(saturate((1.0f - _3928) * 1.4285715f));
                  _3988 = saturate(_3928 * 10.0f);  // [sem: expr_sat]
                  _3992 = max((_3986 * 0.5f), ((_3986 * _3986) * _3986));
                  _3993 = _3919 + 1.0f;
                  _3995 = (_3892.x + -1.55f) + (saturate((_3934 * 0.5f) + 0.175f) * 3.0f);
                  _4005 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_3950 * 0.7f) + 0.37f) + _3969), (_3953 + 0.29f), (((_3952 * 0.7f) + 0.71f) + _3972)), 0.0f)).x) + -0.5f) + (_3995 / _3993)) * ((_3918 * 12.857142f) + 1.2857143f)) - _3992) * _3988;
                  _4012 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_3957 + _3950), _3953, (_3958 + _3952)), 0.0f)).x) + -0.5f) * _3993) + _3995) - _3992) * _3988;
                  if (!and((_4005 <= 0.0f), (_4012 <= 0.0f))) {
                    _4017 = _3914 * _3897;
                    _4019 = _3914 * _701;
                    _4020 = _3914 / _3917;
                    _4025 = (_3914 * _3949) - (_4020 * _3948);
                    _4034 = saturate(max((_3904 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                    _4036 = 1.884f - (_4034 * 1.413f);
                    _4037 = _4036 * _3914;
                    _4038 = _4037 * _3897;
                    _4040 = _4037 * _701;
                    _4044 = -1.2355001f - (_4034 * 0.7065f);
                    _4045 = _3965 * _4044;
                    _4046 = _3966 * _4044;
                    _4054 = (_4037 * _3949) - ((_3948 * 4.355f) * _4020);
                    _4061 = (saturate(_3928 * 4.0f) * 0.8f) + 0.2f;
                    _4062 = _3969 * 1.4285715f;
                    _4063 = _3972 * 1.4285715f;
                    [branch]
                    if (_4005 > 0.0f) {
                      _4086 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_4020 * _4062) + _4017), _4025, ((_4020 * _4063) + _4019)), 0.0f)).x)) * _4061) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_4045 + (_4036 * _4062)) * _4020) + _4038), _4054, (((_4046 + (_4036 * _4063)) * _4020) + _4040)), 0.0f)).x));
                    } else {
                      _4086 = 0.0f;
                    }
                    _4089 = ((_4034 * 0.4f) + 0.1f) * _3915;
                    _4090 = _4086 * _4089;
                    _4097 = ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_4045 + (_4036 * _3957)) * _4020) + _4038), _4054, (((_4046 + (_4036 * _3958)) * _4020) + _4040)), 0.0f)).x) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_4020 * _3957) + _4017), _4025, ((_4020 * _3958) + _4019)), 0.0f)).x))) * _4089) * _4061;
                    _4108 = ((1.0f - ((1.0f - saturate((_4012 - _4097) / (1.0f - _4097))) * (1.0f - saturate((_4005 - _4090) / (1.0f - _4090))))) * _3911);
                  } else {
                    _4108 = 0.0f;
                  }
                } else {
                  _4108 = 0.0f;
                }
                _4109 = _cloudFadeRange;
                _4110 = (_4109 > 1e-05f);
                if (_4110) {
                  _4112 = _cloudNear;
                  _4120 = saturate(((_3904 * (1.0f - _4112)) / max(1e-05f, _4109)) + _4112);  // [sem: expr_sat]
                } else {
                  _4120 = 1.0f;  // [sem: expr_sat]
                }
                _4122 = _cloudDensityVolumeInfo.x;
                _4124 = ((uint)((int)((uint)((uint)(_4122)) + (uint)(-1))) > (uint)15);
                if (!_4124) {
                  _4127 = ((_3879 & 32) != 0);
                  _4129 = 0.0f;
                  _4130 = 0;
                  while(true) {
                    if ((uint)_4130 < (uint)_4122) {
                      if (!((uint)(_4130 & 16) > (uint)15)) {
                        _4138 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4130]._relativeWorldToLocal)[0].x;
                        _4139 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4130]._relativeWorldToLocal)[1].x;
                        _4140 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4130]._relativeWorldToLocal)[2].x;
                        _4142 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4130]._relativeWorldToLocal)[0].y;
                        _4143 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4130]._relativeWorldToLocal)[1].y;
                        _4144 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4130]._relativeWorldToLocal)[2].y;
                        _4146 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4130]._relativeWorldToLocal)[0].z;
                        _4147 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4130]._relativeWorldToLocal)[1].z;
                        _4148 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4130]._relativeWorldToLocal)[2].z;
                        _4150 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4130]._relativeWorldToLocal)[0].w;
                        _4151 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4130]._relativeWorldToLocal)[1].w;
                        _4152 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4130]._relativeWorldToLocal)[2].w;
                        _4156 = mad(_4146, _701, mad(_4142, _3898, (_4138 * _3897))) + _4150;
                        _4160 = mad(_4147, _701, mad(_4143, _3898, (_4139 * _3897))) + _4151;
                        _4164 = mad(_4148, _701, mad(_4144, _3898, (_4140 * _3897))) + _4152;
                        _4166 = abs(_4160);
                        _4172 = max((abs(_4156) + -0.5f), max((_4166 + -0.5f), (abs(_4164) + -0.5f)));
                        if (!(_4172 >= 0.0f)) {
                          _4176 = __3__37__0__0__g_cloudDensityVolumes[_4130]._shapeParameter.y;
                          _4179 = max((saturate(_4176) * 0.5f), 0.0001f);
                          _4182 = saturate((_4179 + _4172) / _4179);  // [sem: expr_sat]
                          _4187 = 1.0f - ((_4182 * _4182) * (3.0f - (_4182 * 2.0f)));
                          if (!(_4187 <= 0.0f)) {
                            bool __defer_4189_4215 = false;
                            if (!(_4127) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_4156 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_4160 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_4164 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_4130)) << 3))), 0))).x) > 0.5f)) {
                              __defer_4189_4215 = true;
                            } else {
                              _4559 = _4129;
                            }
                            if (__defer_4189_4215) {
                              _4216 = __3__37__0__0__g_cloudDensityVolumes[_4130]._shapeParameter.x;
                              _4217 = __3__37__0__0__g_cloudDensityVolumes[_4130]._shapeParameter.z;
                              _4218 = __3__37__0__0__g_cloudDensityVolumes[_4130]._shapeParameter.w;
                              _4220 = __3__37__0__0__g_cloudDensityVolumes[_4130]._macroNoiseParameter.x;
                              _4221 = __3__37__0__0__g_cloudDensityVolumes[_4130]._macroNoiseParameter.y;
                              _4222 = __3__37__0__0__g_cloudDensityVolumes[_4130]._macroNoiseParameter.z;
                              _4223 = __3__37__0__0__g_cloudDensityVolumes[_4130]._macroNoiseParameter.w;
                              _4225 = __3__37__0__0__g_cloudDensityVolumes[_4130]._detailNoiseParameter.x;
                              _4226 = __3__37__0__0__g_cloudDensityVolumes[_4130]._detailNoiseParameter.y;
                              _4227 = __3__37__0__0__g_cloudDensityVolumes[_4130]._detailNoiseParameter.z;
                              _4228 = __3__37__0__0__g_cloudDensityVolumes[_4130]._detailNoiseParameter.w;
                              _4230 = __3__37__0__0__g_cloudDensityVolumes[_4130]._modeParameter.x;
                              _4231 = __3__37__0__0__g_cloudDensityVolumes[_4130]._modeParameter.y;
                              _4233 = __3__37__0__0__g_cloudDensityVolumes[_4130]._vortexParameter.x;
                              _4234 = __3__37__0__0__g_cloudDensityVolumes[_4130]._vortexParameter.y;
                              _4235 = __3__37__0__0__g_cloudDensityVolumes[_4130]._vortexParameter.z;
                              _4236 = __3__37__0__0__g_cloudDensityVolumes[_4130]._vortexParameter.w;
                              _4238 = __3__37__0__0__g_cloudDensityVolumes[_4130]._spiralParameter.x;
                              _4239 = __3__37__0__0__g_cloudDensityVolumes[_4130]._spiralParameter.y;
                              _4240 = __3__37__0__0__g_cloudDensityVolumes[_4130]._spiralParameter.z;
                              _4241 = __3__37__0__0__g_cloudDensityVolumes[_4130]._spiralParameter.w;
                              _4243 = __3__37__0__0__g_cloudDensityVolumes[_4130]._animationParameter.x;
                              _4244 = __3__37__0__0__g_cloudDensityVolumes[_4130]._animationParameter.y;
                              _4245 = __3__37__0__0__g_cloudDensityVolumes[_4130]._animationParameter.z;
                              _4246 = __3__37__0__0__g_cloudDensityVolumes[_4130]._animationParameter.w;
                              _4248 = __3__37__0__0__g_cloudDensityVolumes[_4130]._flowParameter.x;
                              _4249 = __3__37__0__0__g_cloudDensityVolumes[_4130]._flowParameter.y;
                              _4250 = __3__37__0__0__g_cloudDensityVolumes[_4130]._flowParameter.z;
                              _4252 = __3__37__0__0__g_cloudDensityVolumes[_4130]._tornadoParameter.x;
                              _4253 = __3__37__0__0__g_cloudDensityVolumes[_4130]._tornadoParameter.y;
                              _4254 = __3__37__0__0__g_cloudDensityVolumes[_4130]._tornadoParameter.z;
                              _4255 = __3__37__0__0__g_cloudDensityVolumes[_4130]._tornadoParameter.w;
                              bool __defer_4215_4292 = false;
                              if (_4127) {
                                __defer_4215_4292 = true;
                              } else {
                                _4261 = (max(_4221, 0.0f) * 0.5f) + (max(_4218, 0.0001f) - _4217);
                                if (_4230 == 1) {
                                  _4283 = (((_4261 + 1.001f) + max(_4243, 0.0f)) + (max(_4236, 0.0f) * 0.5f));
                                  _4284 = (1.0f / max(max(_4239, _4240), 0.0001f));
                                } else {
                                  if (_4230 == 2) {
                                    _4283 = ((_4261 + 0.001f) + max(max(_4252, _4253), 0.0001f));
                                    _4284 = 0.0f;
                                  } else {
                                    _4283 = (_4261 + 1.001f);
                                    _4284 = 1.0f;
                                  }
                                }
                                _4285 = _4283 * 0.5f;
                                _4286 = _4284 * _4160;
                                if (_4285 > 0.0f) {
                                  if (dot(float3(_4156, _4286, _4164), float3(_4156, _4286, _4164)) < (_4285 * _4285)) {
                                    __defer_4215_4292 = true;
                                  } else {
                                    _4559 = _4129;
                                  }
                                } else {
                                  _4559 = _4129;
                                }
                              }
                              if (__defer_4215_4292) {
                                _4294 = _time.x;
                                _4299 = sqrt((_4164 * _4164) + (_4156 * _4156)) * 2.0f;
                                _4303 = saturate(1.0f - (_4299 / max(_4234, 0.0001f)));  // [sem: expr_sat]
                                _4304 = _4294 * _4246;
                                _4305 = (_4230 == 1);
                                _4306 = (_4230 == 2);
                                bool __defer_4292_4416 = false;
                                bool __defer_4292_4405 = false;
                                if (_4305) {
                                  _4383 = exp2(log2(_4303) * max(_4241, 0.0001f));
                                  _4385 = max(_4240, 0.0001f);
                                  _4389 = _4160 / (((max(_4239, 0.0001f) - _4385) * _4383) + _4385);
                                  _4396 = (((_4303 * _4303) * _4233) * ((_4299 * _4235) + _4160)) - (_4303 * _4304);
                                  _4397 = sin(_4396);
                                  _4398 = cos(_4396);
                                  _4401 = (_4398 * _4156) - (_4397 * _4164);
                                  _4404 = (_4398 * _4164) + (_4397 * _4156);
                                  if (_4306) {
                                    _4406 = 0.0f;
                                    _4407 = 1.0f;
                                    _4408 = _4383;
                                    _4409 = _4303;
                                    _4410 = _4401;
                                    _4411 = _4389;
                                    _4412 = _4404;
                                    __defer_4292_4405 = true;
                                  } else {
                                    _4417 = _4383;
                                    _4418 = _4401;
                                    _4419 = _4389;
                                    _4420 = _4404;
                                    __defer_4292_4416 = true;
                                  }
                                } else {
                                  if (_4306) {
                                    _4310 = saturate(_4160 + 0.5f);  // [sem: expr_sat]
                                    _4316 = max(_4252, 0.0001f);
                                    _4319 = ((max(_4253, 0.0001f) - _4316) * exp2(log2(_4310) * max(_4254, 0.0001f))) + _4316;
                                    _4321 = atan(_4164 / _4156);
                                    _4324 = (_4156 < 0.0f);
                                    _4325 = (_4156 == 0.0f);
                                    _4326 = (_4164 >= 0.0f);
                                    _4327 = (_4164 < 0.0f);
                                    _4337 = max(((float)((uint)((uint)(_4231)))), 1.0f);
                                    _4338 = _4310 * _4235;
                                    _4349 = _4319 * _4228;
                                    _4351 = max((_4319 - _4349), 0.0f);
                                    _4352 = _4299 - _4351;
                                    _4353 = _4351 * (acos(min(max(cos(((((_4338 * -6.2831855f) - _4304) + select(and(_4325, _4326), 1.5707964f, select(and(_4325, _4327), -1.5707964f, select(and(_4324, _4327), (_4321 + -3.1415927f), select(and(_4324, _4326), (_4321 + 3.1415927f), _4321))))) * _4337) + _4238), -1.0f), 1.0f)) / _4337);
                                    _4358 = _4299 - _4319;
                                    _4367 = saturate(1.0f - (_4299 / _4319));  // [sem: expr_sat]
                                    _4370 = ((_4367 + _4338) * _4233) - _4304;
                                    _4371 = sin(_4370);
                                    _4372 = cos(_4370);
                                    _4406 = ((saturate(_4236) * (((-0.0f - _4358) - _4349) + sqrt((_4352 * _4352) + (_4353 * _4353)))) + _4358);
                                    _4407 = _4319;
                                    _4408 = 0.0f;
                                    _4409 = _4367;
                                    _4410 = ((_4372 * _4156) - (_4371 * _4164));
                                    _4411 = _4160;
                                    _4412 = ((_4372 * _4164) + (_4371 * _4156));
                                    __defer_4292_4405 = true;
                                  } else {
                                    _4417 = 0.0f;
                                    _4418 = _4156;
                                    _4419 = _4160;
                                    _4420 = _4164;
                                    __defer_4292_4416 = true;
                                  }
                                }
                                if (__defer_4292_4405) {
                                  _4432 = _4407;
                                  _4433 = _4408;
                                  _4434 = _4409;
                                  _4435 = _4410;
                                  _4436 = _4411;
                                  _4437 = _4412;
                                  _4438 = max(_4406, ((_4166 * 2.0f) + -1.0f));
                                }
                                if (__defer_4292_4416) {
                                  _4421 = _4418 * 2.0f;
                                  _4422 = _4419 * 2.0f;
                                  _4423 = _4420 * 2.0f;
                                  _4432 = 1.0f;
                                  _4433 = _4417;
                                  _4434 = _4303;
                                  _4435 = _4418;
                                  _4436 = _4419;
                                  _4437 = _4420;
                                  _4438 = (sqrt(((_4422 * _4422) + (_4421 * _4421)) + (_4423 * _4423)) + -1.0f);
                                }
                                if (_4221 > 0.0f) {
                                  _4441 = _4294 * _4244;
                                  _4445 = max(_4220, 0.0001f);
                                  _4463 = (_4438 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_4441 * _4248) + _4222) + (_4445 * _4435)), (((_4441 * _4249) + _4223) + (_4445 * _4436)), (((_4441 * _4250) + _4227) + (_4445 * _4437))), 0.0f)).x) + -0.5f) * _4221));
                                } else {
                                  _4463 = _4438;
                                }
                                if (and(_4305, (_4236 > 0.0f))) {
                                  _4468 = atan(_4164 / _4156);
                                  _4471 = (_4156 < 0.0f);
                                  _4472 = (_4156 == 0.0f);
                                  _4473 = (_4164 >= 0.0f);
                                  _4474 = (_4164 < 0.0f);
                                  _4496 = (_4463 - (((_4236 * 0.5f) * _4434) * cos(((((_4299 * _4235) - _4304) + select(and(_4472, _4473), 1.5707964f, select(and(_4472, _4474), -1.5707964f, select(and(_4471, _4474), (_4468 + -3.1415927f), select(and(_4471, _4473), (_4468 + 3.1415927f), _4468))))) * max(((float)((uint)((uint)(_4231)))), 1.0f)) + _4238)));
                                } else {
                                  _4496 = _4463;
                                }
                                if (and(_4306, (_4255 > 0.0f))) {
                                  _4504 = max(_4496, ((_4432 * _4255) - _4299));
                                } else {
                                  _4504 = _4496;
                                }
                                _4506 = max(_4218, 0.0001f);
                                _4512 = saturate((((_4217 - (_4433 * _4243)) + _4504) + _4506) / (_4506 * 2.0f));  // [sem: expr_sat]
                                _4517 = 1.0f - ((_4512 * _4512) * (3.0f - (_4512 * 2.0f)));
                                if (!or((_4517 >= 1.0f), or(or((_3896 == 1), (_4226 <= 0.0f)), (_4517 <= 0.0f)))) {
                                  _4526 = _4294 * _4245;
                                  _4530 = max(_4225, 0.0001f);
                                  // [sem: expr_sat]
                                  _4554 = saturate(_4517 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_4526 * _4248) + _4222) + (_4530 * _4435)), (((_4526 * _4249) + _4223) + (_4530 * _4436)), (((_4526 * _4250) + _4227) + (_4530 * _4437))), 0.0f)).x) * _4226) * saturate(1.0f - abs((_4517 * 2.0f) + -1.0f))));
                                } else {
                                  _4554 = _4517;  // [sem: expr_sat]
                                }
                                _4559 = (((_4187 * _4216) * _4554) + _4129);
                              }
                            }
                          } else {
                            _4559 = _4129;
                          }
                        } else {
                          _4559 = _4129;
                        }
                      } else {
                        _4559 = _4129;
                      }
                      _4560 = (int)(_4130) + (int)(1);
                      if ((uint)_4560 < (uint)16) {
                        _4129 = _4559;
                        _4130 = _4560;
                        continue;
                      } else {
                        _4563 = _4559;
                      }
                    } else {
                      _4563 = _4129;
                    }
                    break;
                    break;
                  }
                  _4566 = saturate(_4563);  // [sem: _4563_sat]
                } else {
                  _4566 = 0.0f;  // [sem: _4563_sat]
                }
                _4569 = _701 + -50.0f;
                _4570 = _699 - _3145;
                _4571 = _4569 - _3146;
                _4575 = sqrt((_4570 * _4570) + (_4571 * _4571));
                _4580 = _3154 - (max(((_4575 * _4575) + -400000.0f), 0.0f) * 1e-06f);
                _4587 = ((sqrt(((_4569 * _4569) + _1352) + _3922) - _3141) - _4580) / _3162;
                if (!or((_4587 < 0.0f), (_4587 > 1.0f))) {
                  _4593 = _cloudBaseDensity;
                  _4599 = _cloudSeed;
                  _4601 = _time.x;
                  _4602 = _cloudFlow;
                  _4603 = _cloudScrollMultiplier;
                  _4607 = (((_4603 * 0.001f) * _4602) * _4601) + _4599;
                  _4608 = _3898 - _4580;
                  _4609 = _3917 * _699;
                  _4611 = _3917 * _4569;
                  _4612 = (_4608 * _3917) - _4607;
                  _4613 = _cloudScroll.x;
                  _4614 = _cloudScroll.y;
                  _4615 = _3916 * -0.0019999999f;
                  _4616 = _4615 * _4613;
                  _4617 = _4615 * _4614;
                  _4624 = _3917 * _4613;
                  _4625 = _3917 * _4614;
                  _4628 = (_4624 * -0.9863413f) - (_4625 * 0.3600427f);
                  _4631 = (_4624 * 0.3600427f) - (_4625 * 0.9863413f);
                  _4645 = 1.0f - sqrt(saturate((1.0f - _4587) * 1.4285715f));
                  _4647 = saturate(_4587 * 10.0f);  // [sem: expr_sat]
                  _4651 = max((_4645 * 0.5f), ((_4645 * _4645) * _4645));
                  _4652 = _3919 + 1.0f;
                  _4654 = (_3892.x + -1.55f) + (saturate((_4593 * 0.5f) + 0.175f) * 3.0f);
                  _4664 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_4609 * 0.7f) + 0.37f) + _4628), (_4612 + 0.29f), (((_4611 * 0.7f) + 0.71f) + _4631)), 0.0f)).x) + -0.5f) + (_4654 / _4652)) * ((_3918 * 12.857142f) + 1.2857143f)) - _4651) * _4647;
                  _4671 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_4616 + _4609), _4612, (_4617 + _4611)), 0.0f)).x) + -0.5f) * _4652) + _4654) - _4651) * _4647;
                  if (!and((_4664 <= 0.0f), (_4671 <= 0.0f))) {
                    _4676 = _3914 * _699;
                    _4678 = _3914 * _4569;
                    _4679 = _3914 / _3917;
                    _4684 = (_4608 * _3914) - (_4679 * _4607);
                    _4693 = saturate(max((_4575 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                    _4695 = 1.884f - (_4693 * 1.413f);
                    _4696 = _4695 * _3914;
                    _4697 = _4696 * _699;
                    _4699 = _4696 * _4569;
                    _4703 = -1.2355001f - (_4693 * 0.7065f);
                    _4704 = _4624 * _4703;
                    _4705 = _4625 * _4703;
                    _4713 = (_4696 * _4608) - ((_4607 * 4.355f) * _4679);
                    _4720 = (saturate(_4587 * 4.0f) * 0.8f) + 0.2f;
                    _4721 = _4628 * 1.4285715f;
                    _4722 = _4631 * 1.4285715f;
                    [branch]
                    if (_4664 > 0.0f) {
                      _4745 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_4679 * _4721) + _4676), _4684, ((_4679 * _4722) + _4678)), 0.0f)).x)) * _4720) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_4704 + (_4695 * _4721)) * _4679) + _4697), _4713, (((_4705 + (_4695 * _4722)) * _4679) + _4699)), 0.0f)).x));
                    } else {
                      _4745 = 0.0f;
                    }
                    _4748 = ((_4693 * 0.4f) + 0.1f) * _3915;
                    _4749 = _4745 * _4748;
                    _4756 = ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_4704 + (_4695 * _4616)) * _4679) + _4697), _4713, (((_4705 + (_4695 * _4617)) * _4679) + _4699)), 0.0f)).x) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_4679 * _4616) + _4676), _4684, ((_4679 * _4617) + _4678)), 0.0f)).x))) * _4748) * _4720;
                    _4767 = ((1.0f - ((1.0f - saturate((_4671 - _4756) / (1.0f - _4756))) * (1.0f - saturate((_4664 - _4749) / (1.0f - _4749))))) * _3911);
                  } else {
                    _4767 = 0.0f;
                  }
                } else {
                  _4767 = 0.0f;
                }
                if (_4110) {
                  _4769 = _cloudNear;
                  _4777 = saturate(((_4575 * (1.0f - _4769)) / max(1e-05f, _4109)) + _4769);  // [sem: expr_sat]
                } else {
                  _4777 = 1.0f;  // [sem: expr_sat]
                }
                if (!_4124) {
                  _4781 = ((_3879 & 32) != 0);
                  _4783 = 0.0f;
                  _4784 = 0;
                  while(true) {
                    if ((uint)_4784 < (uint)_4122) {
                      if (!((uint)(_4784 & 16) > (uint)15)) {
                        _4792 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4784]._relativeWorldToLocal)[0].x;
                        _4793 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4784]._relativeWorldToLocal)[1].x;
                        _4794 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4784]._relativeWorldToLocal)[2].x;
                        _4796 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4784]._relativeWorldToLocal)[0].y;
                        _4797 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4784]._relativeWorldToLocal)[1].y;
                        _4798 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4784]._relativeWorldToLocal)[2].y;
                        _4800 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4784]._relativeWorldToLocal)[0].z;
                        _4801 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4784]._relativeWorldToLocal)[1].z;
                        _4802 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4784]._relativeWorldToLocal)[2].z;
                        _4804 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4784]._relativeWorldToLocal)[0].w;
                        _4805 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4784]._relativeWorldToLocal)[1].w;
                        _4806 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_4784]._relativeWorldToLocal)[2].w;
                        _4810 = mad(_4800, _4569, mad(_4796, _3898, (_4792 * _699))) + _4804;
                        _4814 = mad(_4801, _4569, mad(_4797, _3898, (_4793 * _699))) + _4805;
                        _4818 = mad(_4802, _4569, mad(_4798, _3898, (_4794 * _699))) + _4806;
                        _4820 = abs(_4814);
                        _4826 = max((abs(_4810) + -0.5f), max((_4820 + -0.5f), (abs(_4818) + -0.5f)));
                        if (!(_4826 >= 0.0f)) {
                          _4830 = __3__37__0__0__g_cloudDensityVolumes[_4784]._shapeParameter.y;
                          _4833 = max((saturate(_4830) * 0.5f), 0.0001f);
                          _4836 = saturate((_4833 + _4826) / _4833);  // [sem: expr_sat]
                          _4841 = 1.0f - ((_4836 * _4836) * (3.0f - (_4836 * 2.0f)));
                          if (!(_4841 <= 0.0f)) {
                            bool __defer_4843_4869 = false;
                            if (!(_4781) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_4810 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_4814 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_4818 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_4784)) << 3))), 0))).x) > 0.5f)) {
                              __defer_4843_4869 = true;
                            } else {
                              _5213 = _4783;
                            }
                            if (__defer_4843_4869) {
                              _4870 = __3__37__0__0__g_cloudDensityVolumes[_4784]._shapeParameter.x;
                              _4871 = __3__37__0__0__g_cloudDensityVolumes[_4784]._shapeParameter.z;
                              _4872 = __3__37__0__0__g_cloudDensityVolumes[_4784]._shapeParameter.w;
                              _4874 = __3__37__0__0__g_cloudDensityVolumes[_4784]._macroNoiseParameter.x;
                              _4875 = __3__37__0__0__g_cloudDensityVolumes[_4784]._macroNoiseParameter.y;
                              _4876 = __3__37__0__0__g_cloudDensityVolumes[_4784]._macroNoiseParameter.z;
                              _4877 = __3__37__0__0__g_cloudDensityVolumes[_4784]._macroNoiseParameter.w;
                              _4879 = __3__37__0__0__g_cloudDensityVolumes[_4784]._detailNoiseParameter.x;
                              _4880 = __3__37__0__0__g_cloudDensityVolumes[_4784]._detailNoiseParameter.y;
                              _4881 = __3__37__0__0__g_cloudDensityVolumes[_4784]._detailNoiseParameter.z;
                              _4882 = __3__37__0__0__g_cloudDensityVolumes[_4784]._detailNoiseParameter.w;
                              _4884 = __3__37__0__0__g_cloudDensityVolumes[_4784]._modeParameter.x;
                              _4885 = __3__37__0__0__g_cloudDensityVolumes[_4784]._modeParameter.y;
                              _4887 = __3__37__0__0__g_cloudDensityVolumes[_4784]._vortexParameter.x;
                              _4888 = __3__37__0__0__g_cloudDensityVolumes[_4784]._vortexParameter.y;
                              _4889 = __3__37__0__0__g_cloudDensityVolumes[_4784]._vortexParameter.z;
                              _4890 = __3__37__0__0__g_cloudDensityVolumes[_4784]._vortexParameter.w;
                              _4892 = __3__37__0__0__g_cloudDensityVolumes[_4784]._spiralParameter.x;
                              _4893 = __3__37__0__0__g_cloudDensityVolumes[_4784]._spiralParameter.y;
                              _4894 = __3__37__0__0__g_cloudDensityVolumes[_4784]._spiralParameter.z;
                              _4895 = __3__37__0__0__g_cloudDensityVolumes[_4784]._spiralParameter.w;
                              _4897 = __3__37__0__0__g_cloudDensityVolumes[_4784]._animationParameter.x;
                              _4898 = __3__37__0__0__g_cloudDensityVolumes[_4784]._animationParameter.y;
                              _4899 = __3__37__0__0__g_cloudDensityVolumes[_4784]._animationParameter.z;
                              _4900 = __3__37__0__0__g_cloudDensityVolumes[_4784]._animationParameter.w;
                              _4902 = __3__37__0__0__g_cloudDensityVolumes[_4784]._flowParameter.x;
                              _4903 = __3__37__0__0__g_cloudDensityVolumes[_4784]._flowParameter.y;
                              _4904 = __3__37__0__0__g_cloudDensityVolumes[_4784]._flowParameter.z;
                              _4906 = __3__37__0__0__g_cloudDensityVolumes[_4784]._tornadoParameter.x;
                              _4907 = __3__37__0__0__g_cloudDensityVolumes[_4784]._tornadoParameter.y;
                              _4908 = __3__37__0__0__g_cloudDensityVolumes[_4784]._tornadoParameter.z;
                              _4909 = __3__37__0__0__g_cloudDensityVolumes[_4784]._tornadoParameter.w;
                              bool __defer_4869_4946 = false;
                              if (_4781) {
                                __defer_4869_4946 = true;
                              } else {
                                _4915 = (max(_4875, 0.0f) * 0.5f) + (max(_4872, 0.0001f) - _4871);
                                if (_4884 == 1) {
                                  _4937 = (((_4915 + 1.001f) + max(_4897, 0.0f)) + (max(_4890, 0.0f) * 0.5f));
                                  _4938 = (1.0f / max(max(_4893, _4894), 0.0001f));
                                } else {
                                  if (_4884 == 2) {
                                    _4937 = ((_4915 + 0.001f) + max(max(_4906, _4907), 0.0001f));
                                    _4938 = 0.0f;
                                  } else {
                                    _4937 = (_4915 + 1.001f);
                                    _4938 = 1.0f;
                                  }
                                }
                                _4939 = _4937 * 0.5f;
                                _4940 = _4938 * _4814;
                                if (_4939 > 0.0f) {
                                  if (dot(float3(_4810, _4940, _4818), float3(_4810, _4940, _4818)) < (_4939 * _4939)) {
                                    __defer_4869_4946 = true;
                                  } else {
                                    _5213 = _4783;
                                  }
                                } else {
                                  _5213 = _4783;
                                }
                              }
                              if (__defer_4869_4946) {
                                _4948 = _time.x;
                                _4953 = sqrt((_4818 * _4818) + (_4810 * _4810)) * 2.0f;
                                _4957 = saturate(1.0f - (_4953 / max(_4888, 0.0001f)));  // [sem: expr_sat]
                                _4958 = _4948 * _4900;
                                _4959 = (_4884 == 1);
                                _4960 = (_4884 == 2);
                                bool __defer_4946_5070 = false;
                                bool __defer_4946_5059 = false;
                                if (_4959) {
                                  _5037 = exp2(log2(_4957) * max(_4895, 0.0001f));
                                  _5039 = max(_4894, 0.0001f);
                                  _5043 = _4814 / (((max(_4893, 0.0001f) - _5039) * _5037) + _5039);
                                  _5050 = (((_4957 * _4957) * _4887) * ((_4953 * _4889) + _4814)) - (_4957 * _4958);
                                  _5051 = sin(_5050);
                                  _5052 = cos(_5050);
                                  _5055 = (_5052 * _4810) - (_5051 * _4818);
                                  _5058 = (_5052 * _4818) + (_5051 * _4810);
                                  if (_4960) {
                                    _5060 = 0.0f;
                                    _5061 = 1.0f;
                                    _5062 = _5037;
                                    _5063 = _4957;
                                    _5064 = _5055;
                                    _5065 = _5043;
                                    _5066 = _5058;
                                    __defer_4946_5059 = true;
                                  } else {
                                    _5071 = _5037;
                                    _5072 = _5055;
                                    _5073 = _5043;
                                    _5074 = _5058;
                                    __defer_4946_5070 = true;
                                  }
                                } else {
                                  if (_4960) {
                                    _4964 = saturate(_4814 + 0.5f);  // [sem: expr_sat]
                                    _4970 = max(_4906, 0.0001f);
                                    _4973 = ((max(_4907, 0.0001f) - _4970) * exp2(log2(_4964) * max(_4908, 0.0001f))) + _4970;
                                    _4975 = atan(_4818 / _4810);
                                    _4978 = (_4810 < 0.0f);
                                    _4979 = (_4810 == 0.0f);
                                    _4980 = (_4818 >= 0.0f);
                                    _4981 = (_4818 < 0.0f);
                                    _4991 = max(((float)((uint)((uint)(_4885)))), 1.0f);
                                    _4992 = _4964 * _4889;
                                    _5003 = _4973 * _4882;
                                    _5005 = max((_4973 - _5003), 0.0f);
                                    _5006 = _4953 - _5005;
                                    _5007 = _5005 * (acos(min(max(cos(((((_4992 * -6.2831855f) - _4958) + select(and(_4979, _4980), 1.5707964f, select(and(_4979, _4981), -1.5707964f, select(and(_4978, _4981), (_4975 + -3.1415927f), select(and(_4978, _4980), (_4975 + 3.1415927f), _4975))))) * _4991) + _4892), -1.0f), 1.0f)) / _4991);
                                    _5012 = _4953 - _4973;
                                    _5021 = saturate(1.0f - (_4953 / _4973));  // [sem: expr_sat]
                                    _5024 = ((_5021 + _4992) * _4887) - _4958;
                                    _5025 = sin(_5024);
                                    _5026 = cos(_5024);
                                    _5060 = ((saturate(_4890) * (((-0.0f - _5012) - _5003) + sqrt((_5006 * _5006) + (_5007 * _5007)))) + _5012);
                                    _5061 = _4973;
                                    _5062 = 0.0f;
                                    _5063 = _5021;
                                    _5064 = ((_5026 * _4810) - (_5025 * _4818));
                                    _5065 = _4814;
                                    _5066 = ((_5026 * _4818) + (_5025 * _4810));
                                    __defer_4946_5059 = true;
                                  } else {
                                    _5071 = 0.0f;
                                    _5072 = _4810;
                                    _5073 = _4814;
                                    _5074 = _4818;
                                    __defer_4946_5070 = true;
                                  }
                                }
                                if (__defer_4946_5059) {
                                  _5086 = _5061;
                                  _5087 = _5062;
                                  _5088 = _5063;
                                  _5089 = _5064;
                                  _5090 = _5065;
                                  _5091 = _5066;
                                  _5092 = max(_5060, ((_4820 * 2.0f) + -1.0f));
                                }
                                if (__defer_4946_5070) {
                                  _5075 = _5072 * 2.0f;
                                  _5076 = _5073 * 2.0f;
                                  _5077 = _5074 * 2.0f;
                                  _5086 = 1.0f;
                                  _5087 = _5071;
                                  _5088 = _4957;
                                  _5089 = _5072;
                                  _5090 = _5073;
                                  _5091 = _5074;
                                  _5092 = (sqrt(((_5076 * _5076) + (_5075 * _5075)) + (_5077 * _5077)) + -1.0f);
                                }
                                if (_4875 > 0.0f) {
                                  _5095 = _4948 * _4898;
                                  _5099 = max(_4874, 0.0001f);
                                  _5117 = (_5092 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_5095 * _4902) + _4876) + (_5099 * _5089)), (((_5095 * _4903) + _4877) + (_5099 * _5090)), (((_5095 * _4904) + _4881) + (_5099 * _5091))), 0.0f)).x) + -0.5f) * _4875));
                                } else {
                                  _5117 = _5092;
                                }
                                if (and(_4959, (_4890 > 0.0f))) {
                                  _5122 = atan(_4818 / _4810);
                                  _5125 = (_4810 < 0.0f);
                                  _5126 = (_4810 == 0.0f);
                                  _5127 = (_4818 >= 0.0f);
                                  _5128 = (_4818 < 0.0f);
                                  _5150 = (_5117 - (((_4890 * 0.5f) * _5088) * cos(((((_4953 * _4889) - _4958) + select(and(_5126, _5127), 1.5707964f, select(and(_5126, _5128), -1.5707964f, select(and(_5125, _5128), (_5122 + -3.1415927f), select(and(_5125, _5127), (_5122 + 3.1415927f), _5122))))) * max(((float)((uint)((uint)(_4885)))), 1.0f)) + _4892)));
                                } else {
                                  _5150 = _5117;
                                }
                                if (and(_4960, (_4909 > 0.0f))) {
                                  _5158 = max(_5150, ((_5086 * _4909) - _4953));
                                } else {
                                  _5158 = _5150;
                                }
                                _5160 = max(_4872, 0.0001f);
                                _5166 = saturate((((_4871 - (_5087 * _4897)) + _5158) + _5160) / (_5160 * 2.0f));  // [sem: expr_sat]
                                _5171 = 1.0f - ((_5166 * _5166) * (3.0f - (_5166 * 2.0f)));
                                if (!or((_5171 >= 1.0f), or(or((_3896 == 1), (_4880 <= 0.0f)), (_5171 <= 0.0f)))) {
                                  _5180 = _4948 * _4899;
                                  _5184 = max(_4879, 0.0001f);
                                  // [sem: expr_sat]
                                  _5208 = saturate(_5171 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_5180 * _4902) + _4876) + (_5184 * _5089)), (((_5180 * _4903) + _4877) + (_5184 * _5090)), (((_5180 * _4904) + _4881) + (_5184 * _5091))), 0.0f)).x) * _4880) * saturate(1.0f - abs((_5171 * 2.0f) + -1.0f))));
                                } else {
                                  _5208 = _5171;  // [sem: expr_sat]
                                }
                                _5213 = (((_4841 * _4870) * _5208) + _4783);
                              }
                            }
                          } else {
                            _5213 = _4783;
                          }
                        } else {
                          _5213 = _4783;
                        }
                      } else {
                        _5213 = _4783;
                      }
                      _5214 = (int)(_4784) + (int)(1);
                      if ((uint)_5214 < (uint)16) {
                        _4783 = _5213;
                        _4784 = _5214;
                        continue;
                      } else {
                        _5217 = _5213;
                      }
                    } else {
                      _5217 = _4783;
                    }
                    break;
                    break;
                  }
                  _5220 = saturate(_5217);  // [sem: _5217_sat]
                } else {
                  _5220 = 0.0f;  // [sem: _5217_sat]
                }
                _5227 = max(_2775, (_3875 * _3873));
                _5228 = ((_3875 * 20.0f) * (saturate(_5220 + (_4777 * _4767)) + saturate(_4566 + (_4120 * _4108))));
              } else {
                _2796 = 0.0f;
                _2797 = 0.0f;
                _2798 = 0;
                while(true) {
                  if ((uint)_2798 < (uint)_892) {
                    if (!((((int)((uint)(1) << _2798)) & _730) == 0)) {
                      _2807 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2798]._relativeWorldToLocal)[0].x;
                      _2808 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2798]._relativeWorldToLocal)[1].x;
                      _2809 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2798]._relativeWorldToLocal)[2].x;
                      _2811 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2798]._relativeWorldToLocal)[0].y;
                      _2812 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2798]._relativeWorldToLocal)[1].y;
                      _2813 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2798]._relativeWorldToLocal)[2].y;
                      _2815 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2798]._relativeWorldToLocal)[0].z;
                      _2816 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2798]._relativeWorldToLocal)[1].z;
                      _2817 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2798]._relativeWorldToLocal)[2].z;
                      _2819 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2798]._relativeWorldToLocal)[0].w;
                      _2820 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2798]._relativeWorldToLocal)[1].w;
                      _2821 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_2798]._relativeWorldToLocal)[2].w;
                      _2825 = mad(_2815, _701, mad(_2811, _700, (_2807 * _699))) + _2819;
                      _2829 = mad(_2816, _701, mad(_2812, _700, (_2808 * _699))) + _2820;
                      _2833 = mad(_2817, _701, mad(_2813, _700, (_2809 * _699))) + _2821;
                      if (!or(or((abs(_2825) >= 0.5f), (abs(_2829) >= 0.5f)), (abs(_2833) >= 0.5f))) {
                        // [sem: _3__36__0__0__g_texCloudDensityVolumeShadow_sampleLod]
                        _2857 = __3__36__0__0__g_texCloudDensityVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(min(max((_2825 + 0.5f), 0.03125f), 0.96875f), min(max((_2829 + 0.5f), 0.03125f), 0.96875f), ((min(max((_2833 + 0.5f), 0.03125f), 0.96875f) + ((float)((uint)((uint)(_2798))))) * 0.0625f)), 0.0f);
                        _2863 = max(_2796, _2857.x);
                        _2864 = max(_2797, _2857.y);
                      } else {
                        _2863 = _2796;
                        _2864 = _2797;
                      }
                    } else {
                      _2863 = _2796;
                      _2864 = _2797;
                    }
                    _2865 = (int)(_2798) + (int)(1);
                    if ((uint)_2865 < (uint)16) {
                      _2796 = _2863;
                      _2797 = _2864;
                      _2798 = _2865;
                      continue;
                    } else {
                      _2868 = _2863;
                      _2869 = _2864;
                    }
                  } else {
                    _2868 = _2796;
                    _2869 = _2797;
                  }
                  break;
                  break;
                }
                _2878 = max(_2756, 1e-20f);
                _5227 = max(_2775, ((log2(max((1.0f - _2868), 0.0019607844f)) * -1.3862944f) / _2878));
                _5228 = ((log2(max((1.0f - _2869), 0.0019607844f)) * -1.3862944f) / _2878);
              }
            } else {
              _5227 = _2775;
              _5228 = _2779;
            }
          }
          _5229 = dot(float3(_1358, _1359, _1360), float3(_1667, _1668, _1669));
          _5230 = _atmosphereThickness;
          _5233 = min(max(_1670, 16.0f), (_5230 + -16.0f));
          _5241 = max(_5233, 0.0f);
          _5243 = _earthRadius;
          _5250 = (-0.0f - sqrt(((_5243 * 2.0f) + _5241) * _5241)) / (_5243 + _5241);
          if (_5229 > _5250) {
            _5273 = ((exp2(log2(saturate((_5229 - _5250) / (1.0f - _5250))) * 0.2f) * 0.4921875f) + 0.50390625f);
          } else {
            _5273 = ((exp2(log2(saturate((_5250 - _5229) / (_5250 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          }
          _5275 = (exp2(log2(saturate((_5233 + -16.0f) / (_5230 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f;
          // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
          _5278 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_5275, _5273), 0.0f);
          _5281 = dot(float3(_1358, _1359, _1360), float3(_1663, _1664, _1665));
          if (_5281 > _5250) {
            _5304 = ((exp2(log2(saturate((_5281 - _5250) / (1.0f - _5250))) * 0.2f) * 0.4921875f) + 0.50390625f);
          } else {
            _5304 = ((exp2(log2(saturate((_5250 - _5281) / (_5250 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          }
          // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
          _5305 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_5275, _5304), 0.0f);
          _5309 = _volumeFogScatterColor.x;
          _5310 = _volumeFogScatterColor.y;
          _5311 = _volumeFogScatterColor.z;
          _5315 = (_2699 > 0.0f);
          if (_5315) {
            _5317 = 1.0f - _2699;
            _5328 = (((_5309 + -1.0f) * _5317) + _2695);
            _5329 = (((_5310 + -1.0f) * _5317) + _2696);
            _5330 = (((_5311 + -1.0f) * _5317) + _2697);
          } else {
            _5328 = (_5309 * _2695);
            _5329 = (_5310 * _2696);
            _5330 = (_5311 * _2697);
          }
          _5331 = _2383 * saturate((1.0f - saturate(_692 / _303)) * 10.0f);
          if (_5331 > 1e-06f) {
            _5337 = max(_5331, 1e-06f);
            _5342 = ((_5331 * _2380) / _5337);
            _5343 = ((_5331 * _2381) / _5337);
            _5344 = ((_5331 * _2382) / _5337);
          } else {
            _5342 = 1.0f;
            _5343 = 1.0f;
            _5344 = 1.0f;
          }
          if (_5315) {
            _5346 = 1.0f - _2699;
            _5357 = (((_5342 + -1.0f) * _5346) + _2695);
            _5358 = (((_5343 + -1.0f) * _5346) + _2696);
            _5359 = (((_5344 + -1.0f) * _5346) + _2697);
          } else {
            _5357 = _5342;
            _5358 = _5343;
            _5359 = _5344;
          }
          _5364 = _695 * 0.5f;
          _5369 = ((_1680 + _662) * _5364) + _666;
          _5370 = ((_1681 + _661) * _5364) + _665;
          _5371 = ((_5331 + _660) * _5364) + _664;
          _5372 = ((_2706 + _659) * _5364) + _663;
          _5373 = _5372 + _5371;
          _5374 = _5278.x + _5369;
          _5378 = _rayleighScatteringColor;
          _5381 = (float)((uint)((uint)(((uint)((uint)(_5378)) >> 16) & 255)));
          _5384 = (float)((uint)((uint)(((uint)((uint)(_5378)) >> 8) & 255)));
          _5386 = (float)((uint)((uint)(_5378 & 255)));
          _5390 = _mieAerosolDensity;
          _5391 = _mieAerosolAbsorption;
          _5393 = _5390 * 2e-05f;
          _5394 = _5393 * (_5391 + 1.0f);
          _5395 = _5394 * (_5278.y + _5370);
          _5397 = _ozoneRatio;
          _5402 = _cloudScatteringCoefficient;
          _5403 = _distanceScale;
          _5404 = _5402 / _5403;
          _5405 = _5404 * (_5227 + _5373);
          // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
          // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
          _5406 = (_5381 * 1.9607843e-07f) + (_5397 * SKY_OZONE_1);
          _5407 = _5406 * _5374;
          _5408 = _5405 + _5395;
          _5410 = (_5384 * 1.9607843e-07f) + (_5397 * SKY_OZONE_2);
          _5411 = _5410 * _5374;
          _5413 = (_5386 * 1.9607843e-07f) + (_5397 * SKY_OZONE_3);
          // RenoDX: <<< [Patch: SkySpectralOzone]
          _5414 = _5413 * _5374;
          _5419 = exp2((_5407 + _5408) * -1.442695f);
          _5420 = exp2((_5411 + _5408) * -1.442695f);
          _5421 = exp2((_5414 + _5408) * -1.442695f);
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
          float _cloudRedFactor = CloudReddeningFactor((_5227 + _5404), _dawnDuskFactor, false);
          _5419 *= 1.f;               // R unchanged
          _5420 *= _cloudRedFactor;   // G attenuated
          _5421 *= _cloudRedFactor;   // B attenuated
          // RenoDX: <<< [Patch: DawnDuskCloudReddening]
          _5434 = ((_5420 * 0.33951f) + (_5419 * 0.61312f)) + (_5421 * 0.04737f);
          _5435 = ((_5420 * 0.91636f) + (_5419 * 0.0702f)) + (_5421 * 0.01345f);
          _5436 = ((_5420 * 0.10958f) + (_5419 * 0.02062f)) + (_5421 * 0.8698f);
          _5437 = _1681 * _1661;
          _5438 = _5434 * _5437;
          _5439 = _5435 * _5437;
          _5440 = _5436 * _5437;
          _5441 = _5404 * _5403;
          _5448 = exp2(log2(1.0f - exp2((_5441 * -14.42695f) * _5331)) * 1.25f);
          _5452 = 1.0f - exp2((_5441 * -288.539f) * _2706);
          _5456 = _1680 * 1.9607843e-07f;
          _5458 = ((_230 * 0.059683103f) * _1661) * _5456;
          _5465 = _miePhaseConst;
          _5466 = _5465 * _5465;
          _5472 = _5466 + 1.0f;
          _5479 = (((1.0f - _5466) * 3.0f) / ((_5466 + 2.0f) * 2.0f)) * 0.07957747f;
          _5481 = _mieScatterColor.x;
          _5482 = _mieScatterColor.y;
          _5483 = _mieScatterColor.z;
          // RenoDX: >>> [Patch: DawnDuskImprovements] [Version: 1.13.00]
          // Description: Uses the boosted Mie-g formula only inside the explicit Dawn/Dusk gate and executes the exact clean native assignment in the Off branch.
          [branch]
          if (DAWN_DUSK_IMPROVEMENTS == 1.f) {
            float _rndx_mie_g2_5485 = _boostedMieG * _boostedMieG;
            float _rndx_mie_g2p1_5485 = _rndx_mie_g2_5485 + 1.0f;
            float _rndx_mie_norm_5485 = (((1.0f - _rndx_mie_g2_5485) * 3.0f) / ((_rndx_mie_g2_5485 + 2.0f) * 2.0f)) * 0.07957747f;
            _5485 = (_rndx_mie_norm_5485 * _5393) * (_230 / exp2(log2(_rndx_mie_g2p1_5485 - (_boostedMieG * _232)) * 1.5f));
          } else {
            _5485 = (_5479 * _5393) * (_230 / exp2(log2(_5472 - (_5465 * _232)) * 1.5f));
          }
          // RenoDX: <<< [Patch: DawnDuskImprovements]
          _5495 = _5448 * (((_240 * 64.0f) * _1661) * _5331);
          _5502 = ((_2706 * 2.0f) * _1661) * _258;
          _5505 = ((_5502 * _5328) * _5434) * _5452;
          _5508 = ((_5502 * _5329) * _5435) * _5452;
          _5511 = ((_5502 * _5330) * _5436) * _5452;
          _5528 = _precomputedAmbients[48].x;
          _5529 = _precomputedAmbients[48].y;
          _5530 = _precomputedAmbients[48].z;
          _5541 = (_5404 * (_5228 + _5373)) + (_5394 * _5370);
          _5550 = exp2(((_5406 * _5369) + _5541) * -1.442695f);
          _5551 = exp2(((_5410 * _5369) + _5541) * -1.442695f);
          _5552 = exp2(((_5413 * _5369) + _5541) * -1.442695f);
          // RenoDX: >>> [Patch: DawnDuskCloudReddening] [Version: 1.13.00]
          // Description: Attenuates only the exact green and blue members of this native RGB transmittance triplet using the path-specific cloud optical depth; red is unchanged and the helper returns identity unless all feature gates are active.
          float _rndx_cloud_red_2_5552 = CloudReddeningFactor((_5228 + _5404), _dawnDuskFactor, false);
          _5551 *= _rndx_cloud_red_2_5552;
          _5552 *= _rndx_cloud_red_2_5552;
          // RenoDX: <<< [Patch: DawnDuskCloudReddening]
          _5571 = _1681 * _5393;
          // RenoDX: >>> [Patch: SkySpectralRayleigh] [Version: 1.16.00]
          // Description: Converts this ray-march step's Rayleigh in-scatter radiance with the
          //              spectral matrix instead of the vanilla RGB matrix. The Rayleigh term
          //              (transmittance x beta x phase) is per-wavelength radiance and needs the
          //              spectral-to-working conversion; the Mie term is artist colour already in
          //              display space, so SKY_VAN_DOT keeps it on the vanilla matrix. Beta stays
          //              the native packed value in both branches (only the matrix differs) and each
          //              Off arm is the complete native RGB expression. The same conversion applies
          //              to the sun's direct single-scatter sub-term inside _5594/_5602/_5610, so it
          //              matches the moon counterpart in _5683/_5691/_5699 and both bodies use one
          //              matrix within a pixel; the volume-fog, cloud and Mie sub-terms sharing those
          //              statements carry no Rayleigh beta and keep the vanilla matrix. 2.04.00 gives
          //              the cloud and fog in-scatter per-channel weights (_5342.._5344, _5357.._5359);
          //              they ride inside the SKY_VAN_DOT factor exactly as the native expression has them.
          _5589 = SKY_SCATTERING
            ? (SKY_RAY_INSCATTER(0, _5550, _5551, _5552, _5381, _5384, _5386, _5456) + SKY_VAN_DOT(0, _5550, _5551, _5552) * ((_5481 * _5571) + (_5404 * ((_5357 * _2706) + (_5342 * _5331)))))
            : (((_5481 * _5571) + (_5381 * _5456)) + (_5404 * ((_5357 * _2706) + (_5342 * _5331)))) * (((_5551 * 0.33951f) + (_5550 * 0.61312f)) + (_5552 * 0.04737f));
          _5594 = (((((_5505 + ((_5495 * _5342) * _5434)) * _5404) + (SKY_SCATTERING ? SKY_RAY_INSCATTER(0, _5419, _5420, _5421, _5381, _5384, _5386, _5458) : ((_5381 * _5458) * _5434))) + ((_5485 * _5438) * _5481)) + (_5589 * _1465)) * _695;
          _5597 = SKY_SCATTERING
            ? (SKY_RAY_INSCATTER(1, _5550, _5551, _5552, _5381, _5384, _5386, _5456) + SKY_VAN_DOT(1, _5550, _5551, _5552) * ((_5482 * _5571) + (_5404 * ((_5358 * _2706) + (_5343 * _5331)))))
            : (((_5482 * _5571) + (_5384 * _5456)) + (_5404 * ((_5358 * _2706) + (_5343 * _5331)))) * (((_5551 * 0.91636f) + (_5550 * 0.0702f)) + (_5552 * 0.01345f));
          _5602 = (((((_5508 + ((_5495 * _5343) * _5435)) * _5404) + (SKY_SCATTERING ? SKY_RAY_INSCATTER(1, _5419, _5420, _5421, _5381, _5384, _5386, _5458) : ((_5384 * _5458) * _5435))) + ((_5485 * _5439) * _5482)) + (_5597 * _1466)) * _695;
          _5605 = SKY_SCATTERING
            ? (SKY_RAY_INSCATTER(2, _5550, _5551, _5552, _5381, _5384, _5386, _5456) + SKY_VAN_DOT(2, _5550, _5551, _5552) * ((_5483 * _5571) + (_5404 * ((_5359 * _2706) + (_5344 * _5331)))))
            : (((_5483 * _5571) + (_5386 * _5456)) + (_5404 * ((_5359 * _2706) + (_5344 * _5331)))) * (((_5551 * 0.10958f) + (_5550 * 0.02062f)) + (_5552 * 0.8698f));
          _5610 = (((((_5511 + ((_5495 * _5344) * _5436)) * _5404) + (SKY_SCATTERING ? SKY_RAY_INSCATTER(2, _5419, _5420, _5421, _5381, _5384, _5386, _5458) : ((_5386 * _5458) * _5436))) + ((_5485 * _5440) * _5483)) + (_5605 * _1467)) * _695;
          // RenoDX: <<< [Patch: SkySpectralRayleigh]
          _5611 = _5305.x + _5369;
          _5613 = _5394 * (_5305.y + _5370);
          _5614 = _5406 * _5611;
          _5615 = _5405 + _5613;
          _5617 = _5410 * _5611;
          _5619 = _5413 * _5611;
          _5624 = exp2((_5614 + _5615) * -1.442695f);
          _5625 = exp2((_5617 + _5615) * -1.442695f);
          _5626 = exp2((_5619 + _5615) * -1.442695f);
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
          float _cloudRedFactor3 = CloudReddeningFactor((_5227 + _5404), _dawnDuskFactor, false);
          _5624 *= 1.f;                // R unchanged
          _5625 *= _cloudRedFactor3;   // G attenuated
          _5626 *= _cloudRedFactor3;   // B attenuated
          // RenoDX: <<< [Patch: DawnDuskCloudReddening]
          _5643 = (_284 * 0.059683103f) * _5456;
          _5654 = (_5571 * _5479) * (_284 / exp2(log2(_5472 - (_5465 * _285)) * 1.5f));
          _5660 = _5448 * ((_292 * 64.0f) * _5331);
          _5666 = _5452 * ((_300 * 2.0f) * _2706);
          // RenoDX: >>> [Patch: SkySpectralRayleigh] [Version: 1.16.00]
          // Description: Converts the second in-scatter cluster's Rayleigh radiance with the
          //              spectral matrix instead of the vanilla RGB matrix, leaving the Mie term on
          //              the vanilla matrix because it is artist colour already in display space.
          //              Here the Rayleigh phase carrier is the product _5643 * _1661, so the whole
          //              product is the phase argument and the sun-blend factor _1661 stays applied
          //              to the Mie, cloud and fog terms separately (2.04.00 factors _1661 onto the
          //              whole bracket; the split keeps that association). Beta stays the native
          //              packed value in both branches (only the matrix differs) and each disabled branch is the
          //              complete native RGB expression.
          _5683 = SKY_SCATTERING
            ? ((((SKY_RAY_INSCATTER(0, _5624, _5625, _5626, _5381, _5384, _5386, _5643 * _1661) + (_1661 * SKY_VAN_DOT(0, _5624, _5625, _5626)) * ((_5404 * ((_5660 * _5342) + (_5666 * _2695))) + (_5654 * _5481))) + (_5589 * _1468)) * _695) + _672)
            : ((((_1661 * (((_5625 * 0.33951f) + (_5624 * 0.61312f)) + (_5626 * 0.04737f))) * (((_5381 * _5643) + (_5404 * ((_5660 * _5342) + (_5666 * _2695)))) + (_5654 * _5481))) + (_5589 * _1468)) * _695) + _672;
          _5691 = SKY_SCATTERING
            ? ((((SKY_RAY_INSCATTER(1, _5624, _5625, _5626, _5381, _5384, _5386, _5643 * _1661) + (_1661 * SKY_VAN_DOT(1, _5624, _5625, _5626)) * ((_5404 * ((_5660 * _5343) + (_5666 * _2696))) + (_5654 * _5482))) + (_5597 * _1469)) * _695) + _671)
            : ((((_1661 * (((_5625 * 0.91636f) + (_5624 * 0.0702f)) + (_5626 * 0.01345f))) * (((_5384 * _5643) + (_5404 * ((_5660 * _5343) + (_5666 * _2696)))) + (_5654 * _5482))) + (_5597 * _1469)) * _695) + _671;
          _5699 = SKY_SCATTERING
            ? ((((SKY_RAY_INSCATTER(2, _5624, _5625, _5626, _5381, _5384, _5386, _5643 * _1661) + (_1661 * SKY_VAN_DOT(2, _5624, _5625, _5626)) * ((_5404 * ((_5660 * _5344) + (_5666 * _2697))) + (_5654 * _5483))) + (_5605 * _1470)) * _695) + _670)
            : ((((_1661 * (((_5625 * 0.10958f) + (_5624 * 0.02062f)) + (_5626 * 0.8698f))) * (((_5386 * _5643) + (_5404 * ((_5660 * _5344) + (_5666 * _2697)))) + (_5654 * _5483))) + (_5605 * _1470)) * _695) + _670;
          // RenoDX: <<< [Patch: SkySpectralRayleigh]
          if (_5331 > 0.001f) {
            _5702 = _cloudPhaseConstFront;
            _5703 = _5702 * 0.5f;
            _5704 = _5703 * _5703;
            _5717 = (((1.0f - _5704) * 3.0f) / ((_5704 + 2.0f) * 2.0f)) * 0.07957747f;
            _5718 = (_230 / exp2(log2((1.0f - (_5702 * _220)) + _5704) * 1.5f)) * _5717;
            _5721 = _5404 * ((_5227 * 0.2f) + _5373);
            _5722 = _5721 + _5395;
            _5729 = exp2((_5407 + _5722) * -1.442695f);
            _5730 = exp2((_5411 + _5722) * -1.442695f);
            _5731 = exp2((_5414 + _5722) * -1.442695f);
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
            float _cloudRedFactor4 = CloudReddeningFactor(((_5227 * 0.20000000298023224f) + _5404), _dawnDuskFactor, false);
            _5729 *= 1.f;                // R unchanged
            _5730 *= _cloudRedFactor4;   // G attenuated
            _5731 *= _cloudRedFactor4;   // B attenuated
            // RenoDX: <<< [Patch: DawnDuskCloudReddening]
            _5749 = ((_5331 * _1661) * 51.2f) * _695;
            _5751 = _5448 * _5404;
            _5752 = _5751 * (_5342 * _5749);
            _5756 = _5751 * (_5343 * _5749);
            _5760 = _5751 * (_5344 * _5749);
            _5773 = (_284 / exp2(log2((1.0f - (_5702 * _282)) + _5704) * 1.5f)) * _5717;
            _5774 = _5721 + _5613;
            _5781 = exp2((_5614 + _5774) * -1.442695f);
            _5782 = exp2((_5617 + _5774) * -1.442695f);
            _5783 = exp2((_5619 + _5774) * -1.442695f);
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
            float _cloudRedFactor5 = CloudReddeningFactor(((_5227 * 0.20000000298023224f) + _5404), _dawnDuskFactor, false);
            _5781 *= 1.f;                // R unchanged
            _5782 *= _cloudRedFactor5;   // G attenuated
            _5783 *= _cloudRedFactor5;   // B attenuated
            // RenoDX: <<< [Patch: DawnDuskCloudReddening]
            _5809 = (((_5752 * _5718) * (((_5730 * 0.33951f) + (_5729 * 0.61312f)) + (_5731 * 0.04737f))) + _5594);
            _5810 = (((_5756 * _5718) * (((_5730 * 0.91636f) + (_5729 * 0.0702f)) + (_5731 * 0.01345f))) + _5602);
            _5811 = (((_5760 * _5718) * (((_5730 * 0.10958f) + (_5729 * 0.02062f)) + (_5731 * 0.8698f))) + _5610);
            _5812 = (((_5752 * _5773) * (((_5782 * 0.33951f) + (_5781 * 0.61312f)) + (_5783 * 0.04737f))) + _5683);
            _5813 = (((_5756 * _5773) * (((_5782 * 0.91636f) + (_5781 * 0.0702f)) + (_5783 * 0.01345f))) + _5691);
            _5814 = (((_5760 * _5773) * (((_5782 * 0.10958f) + (_5781 * 0.02062f)) + (_5783 * 0.8698f))) + _5699);
          } else {
            _5809 = _5594;
            _5810 = _5602;
            _5811 = _5610;
            _5812 = _5683;
            _5813 = _5691;
            _5814 = _5699;
          }
          _5815 = saturate(((float)((int)((int)(((float)((uint)((uint)(_1319)))) * 0.33f)))) + _147) * _215;
          _5828 = _688;
          _5829 = select(_1314, _1316, 0);
          _5830 = _1319;
          _5831 = _5812;
          _5832 = _5813;
          _5833 = _5814;
          _5834 = (((((_5505 + (_5438 * _5393)) * _695) * _5528) + _669) + (_5809 * _5815));
          _5835 = (((((_5508 + (_5439 * _5393)) * _695) * _5529) + _668) + (_5810 * _5815));
          _5836 = (((((_5511 + (_5440 * _5393)) * _695) * _5530) + _667) + (_5811 * _5815));
          _5837 = _5369;
          _5838 = _5370;
          _5839 = _5371;
          _5840 = _5372;
          _5841 = _1680;
          _5842 = _1681;
          _5843 = _5331;
          _5844 = _2706;
          _5845 = ((int)(uint)(_1335));
          _5846 = ((int)(uint)((int)(exp2((_5373 * -1.442695f) * _5404) < 0.001f)));
        }
        _5847 = (uint)((uint)(_5830)) + (uint)(1);
        if (and(and(((uint)_5847 < (uint)300), (_5845 != 0)), (_5846 == 0))) {
          _658 = _5845;
          _659 = _5844;
          _660 = _5843;
          _661 = _5842;
          _662 = _5841;
          _663 = _5840;
          _664 = _5839;
          _665 = _5838;
          _666 = _5837;
          _667 = _5836;
          _668 = _5835;
          _669 = _5834;
          _670 = _5833;
          _671 = _5832;
          _672 = _5831;
          _673 = _5847;
          _674 = _5829;
          _675 = _5828;
          continue;
        }
        break;
        break;
      }
      _5855 = select((_5846 != 0), 1e+06f, _5839);
      if (_148) {
        _5858 = _earthRadius;
        _5860 = _cloudCirrusAltitude;
        _5861 = _5860 + _5858;
        _5865 = _170 - ((_167 - (_5861 * _5861)) * _171);
        if (!(_5865 < 0.0f)) {
          _5873 = ((sqrt(_5865) - _166) / (_164 * 2.0f));
        } else {
          _5873 = -1.0f;
        }
        _5877 = _170 - ((_167 - (_5858 * _5858)) * _171);
        if (!(_5877 < 0.0f)) {
          _5885 = ((sqrt(_5877) - _166) / (_164 * 2.0f));
        } else {
          _5885 = -1.0f;
        }
        if (and((_5873 >= 0.0f), (_5885 <= 0.0f))) {
          _5890 = _cloudCirrusScale;
          _5891 = _5890 * 5e-05f;
          _5892 = _5873 * _132;
          _5894 = _5873 * _134;
          _5895 = _5892 + _155;
          _5896 = (_5873 * _133) + _156;
          _5897 = _5894 + _157;
          _5901 = _cloudScroll.x;
          _5902 = _cloudScroll.y;
          _5905 = (_5895 * _5891) - (_5902 * 0.0003f);
          _5906 = (_5897 * _5891) - (_5901 * 0.0003f);
          // [sem: _3__36__0__0__g_texCirrus_SampleBias]
          _5910 = __3__36__0__0__g_texCirrus.SampleBias(__0__95__0__0__g_samplerAnisotropicWrap, float2(_5905, _5906), -1.0f, int2(0, 0));
          _54[0] = _5910.x;
          _54[1] = _5910.y;
          _54[2] = _5910.z;
          _54[3] = _5910.w;
          _5919 = _cloudCirrusDensity;
          _5922 = max(0.01f, ((3.0f - _5919) * 20000.0f));
          _5926 = sqrt((_5892 * _5892) + (_5894 * _5894));
          if (!(_5926 > _5922)) {
            _5934 = (1.0f - cos((1.5707964f / _5922) * _5926));
          } else {
            _5934 = 1.0f;
          }
          _5935 = _5934 * _5919;
          _5936 = _cloudCirrusWeightR;
          _5938 = _cloudCirrusWeightG;
          _5939 = _cloudCirrusWeightB;
          _54[0] = ((_5910.x * _5936) * _5935);
          _54[1] = ((_5935 * _5910.y) * _5938);
          _54[2] = ((_5935 * _5910.z) * _5939);
          _5964 = ((((sin(mad(_5906, -0.6f, (_5905 * 0.8f)) * 3.03f) * 0.25f) * sin(mad(_5906, 0.8f, (_5905 * 0.6f)) * 3.03f)) + ((sin(_5905 * 1.5f) * 0.5f) * sin(_5906 * 1.5f))) * 1.6000001f) + 1.5f;
          _5967 = (int)(min(max(_5964, 0.0f), 2.0f));
          _5976 = _54[min((uint)(_5967), 3u)];
          _5979 = (((_54[min((uint)(((int)((int)(_5967) + (int)(1)) % (int)(3))), 3u)]) - _5976) * saturate(_5964 - ((float)((int)(_5967))))) + _5976;
          _5980 = _5896 + _159;
          _5981 = _5895 * _5895;
          _5983 = _5897 * _5897;
          _5984 = _5983 + _5981;
          _5986 = sqrt(_5984 + (_5980 * _5980));
          _5987 = _5895 / _5986;
          _5988 = _5980 / _5986;
          _5989 = _5897 / _5986;
          _5990 = _5986 - _5858;
          if (_5990 > 0.0f) {
            _5993 = dot(float3(_5987, _5988, _5989), float3(_132, _133, _134));
            _5995 = _sunDirection.x;
            _5996 = _sunDirection.y;
            _5997 = _sunDirection.z;
            _6000 = _atmosphereThickness;
            _6003 = min(max(_5990, 16.0f), (_6000 + -16.0f));
            _6011 = max(_6003, 0.0f);
            _6018 = (-0.0f - sqrt((_6011 + (_5858 * 2.0f)) * _6011)) / (_6011 + _5858);
            _6019 = (_5993 > _6018);
            if (_6019) {
              _6041 = ((exp2(log2(saturate((_5993 - _6018) / (1.0f - _6018))) * 0.2f) * 0.4921875f) + 0.50390625f);
            } else {
              _6041 = ((exp2(log2(saturate((_6018 - _5993) / (_6018 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
            }
            _6043 = (exp2(log2(saturate((_6003 + -16.0f) / (_6000 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f;
            // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod]
            _6051 = __3__36__0__0__g_texPrecomputedLUTMultiGatherAccum.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_6043, _6041, ((1.0f - exp2(-1.1541561f - (dot(float3(_5987, _5988, _5989), float3(_5995, _5996, _5997)) * 4.039546f))) * 1.0280913f)), 0.0f);
            _6056 = _moonDirection.x;
            _6057 = _moonDirection.y;
            _6058 = _moonDirection.z;
            if (_6019) {
              _6081 = ((exp2(log2(saturate((_5993 - _6018) / (1.0f - _6018))) * 0.2f) * 0.4921875f) + 0.50390625f);
            } else {
              _6081 = ((exp2(log2(saturate((_6018 - _5993) / (_6018 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
            }
            // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod]
            _6087 = __3__36__0__0__g_texPrecomputedLUTMultiGatherAccum.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_6043, _6081, ((1.0f - exp2(-1.1541561f - (dot(float3(_5987, _5988, _5989), float3(_6056, _6057, _6058)) * 4.039546f))) * 1.0280913f)), 0.0f);
            _6095 = _6051.x;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _6096 = _6051.y;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _6097 = _6051.z;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _6098 = (_6087.x * 0.25f);  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _6099 = (_6087.y * 0.25f);  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _6100 = (_6087.z * 0.25f);  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
          } else {
            _6095 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _6096 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _6097 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _6098 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _6099 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _6100 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
          }
          _6102 = _moonDirection.x;
          _6103 = _moonDirection.y;
          _6104 = _moonDirection.z;
          _6106 = _sunDirection.x;
          _6107 = _sunDirection.y;
          _6108 = _sunDirection.z;
          _6109 = max(_5990, 0.01f);
          _6110 = -0.0f - _6109;
          _6112 = _rayleighScaledHeight;
          _6114 = _mieScaledHeight;
          _6119 = exp2((_6110 / _6112) * 1.442695f);
          _6120 = exp2((_6110 / _6114) * 1.442695f);
          _6122 = _viewPos.x;
          _6123 = _viewPos.z;
          _6124 = _5895 - _6122;
          _6125 = _5897 - _6123;
          _6128 = (_6124 * _6124) + (_6125 * _6125);
          _6129 = sqrt(_6128);
          _6131 = _cloudAltitude;
          _6135 = max(((_6129 * _6129) + -400000.0f), 0.0f) * 1e-06f;
          _6136 = _6131 - _6135;
          _6138 = _cloudAlpha;
          _6140 = _cloudDetailScale;
          _6141 = _6140 * 0.004f;
          _6142 = _cloudDetailRatio;
          _6143 = _cloudBaseScale;
          _6144 = _6143 * 0.0004f;
          _6145 = _cloudBaseContrast;
          _6147 = _cloudThickness;
          _6148 = _5896 + _5858;
          _6155 = (((-0.0f - _5858) - _6136) + sqrt(_5984 + (_6148 * _6148))) / _6147;
          if (!or((_6155 < 0.0f), (_6155 > 1.0f))) {
            _6162 = _cloudBaseDensity;
            _6167 = _cloudSeed;
            _6169 = _time.x;
            _6170 = _cloudFlow;
            _6171 = _cloudScrollMultiplier;
            _6175 = (((_6170 * 0.001f) * _6171) * _6169) + _6167;
            _6176 = _5896 - _6136;
            _6177 = _6144 * _5895;
            _6179 = _6144 * _5897;
            _6180 = (_6144 * _6176) - _6175;
            _6181 = _6143 * -0.0019999999f;
            _6182 = _6181 * _5901;
            _6183 = _6181 * _5902;
            _6190 = _6144 * _5901;
            _6191 = _6144 * _5902;
            _6194 = (_6190 * -0.9863413f) - (_6191 * 0.3600427f);
            _6197 = (_6190 * 0.3600427f) - (_6191 * 0.9863413f);
            _6211 = 1.0f - sqrt(saturate((1.0f - _6155) * 1.4285715f));
            _6213 = saturate(_6155 * 10.0f);  // [sem: expr_sat]
            _6217 = max((_6211 * 0.5f), ((_6211 * _6211) * _6211));
            _6218 = (_6145 * 10.0f) + 1.0f;
            _6219 = (saturate((_6162 * 0.5f) + 0.175f) * 3.0f) + -1.55f;
            _6229 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_6177 * 0.7f) + 0.37f) + _6194), (_6180 + 0.29f), (((_6179 * 0.7f) + 0.71f) + _6197)), 0.0f)).x) + -0.5f) + (_6219 / _6218)) * ((_6145 * 12.857142f) + 1.2857143f)) - _6217) * _6213;
            _6236 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_6182 + _6177), _6180, (_6183 + _6179)), 0.0f)).x) + -0.5f) * _6218) + _6219) - _6217) * _6213;
            if (!and((_6229 <= 0.0f), (_6236 <= 0.0f))) {
              _6241 = _6141 * _5895;
              _6243 = _6141 * _5897;
              _6244 = _6141 / _6144;
              _6249 = (_6141 * _6176) - (_6244 * _6175);
              _6258 = saturate(max((_6129 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
              _6260 = 1.884f - (_6258 * 1.413f);
              _6261 = _6260 * _6141;
              _6262 = _6261 * _5895;
              _6264 = _6261 * _5897;
              _6268 = -1.2355001f - (_6258 * 0.7065f);
              _6269 = _6190 * _6268;
              _6270 = _6191 * _6268;
              _6278 = (_6261 * _6176) - ((_6175 * 4.355f) * _6244);
              _6285 = (saturate(_6155 * 4.0f) * 0.8f) + 0.2f;
              _6286 = _6194 * 1.4285715f;
              _6287 = _6197 * 1.4285715f;
              [branch]
              if (_6229 > 0.0f) {
                _6310 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_6244 * _6286) + _6241), _6249, ((_6244 * _6287) + _6243)), 0.0f)).x)) * _6285) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_6269 + (_6260 * _6286)) * _6244) + _6262), _6278, (((_6270 + (_6260 * _6287)) * _6244) + _6264)), 0.0f)).x));
              } else {
                _6310 = 0.0f;
              }
              _6311 = _6310 * _6142;
              _6318 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_6244 * _6182) + _6241), _6249, ((_6244 * _6183) + _6243)), 0.0f)).x)) * _6142) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_6269 + (_6260 * _6182)) * _6244) + _6262), _6278, (((_6270 + (_6260 * _6183)) * _6244) + _6264)), 0.0f)).x)) * _6285;
              _6329 = ((1.0f - ((1.0f - saturate((_6236 - _6318) / (1.0f - _6318))) * (1.0f - saturate((_6229 - _6311) / (1.0f - _6311))))) * _6138);
            } else {
              _6329 = 0.0f;
            }
          } else {
            _6329 = 0.0f;
          }
          _6330 = _cloudFadeRange;
          if (_6330 > 1e-05f) {
            _6333 = _cloudNear;
            _6341 = saturate((((1.0f - _6333) * _6129) / max(1e-05f, _6330)) + _6333);  // [sem: expr_sat]
          } else {
            _6341 = 1.0f;  // [sem: expr_sat]
          }
          _6344 = _cloudDensityVolumeInfo.x;
          _6346 = select(((uint)_6344 < (uint)17), _6344, 0);
          if (!or((_515 == 0), (_6346 == 0))) {
            _6351 = _cloudDensityVolumeInfo.y;
            _6353 = ((_6351 & 32) != 0);
            _6355 = 0.0f;
            _6356 = 0;
            while(true) {
              if ((uint)_6356 < (uint)_6346) {
                if (!((((int)((uint)(1) << _6356)) & _515) == 0)) {
                  _6365 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6356]._relativeWorldToLocal)[0].x;
                  _6366 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6356]._relativeWorldToLocal)[1].x;
                  _6367 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6356]._relativeWorldToLocal)[2].x;
                  _6369 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6356]._relativeWorldToLocal)[0].y;
                  _6370 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6356]._relativeWorldToLocal)[1].y;
                  _6371 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6356]._relativeWorldToLocal)[2].y;
                  _6373 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6356]._relativeWorldToLocal)[0].z;
                  _6374 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6356]._relativeWorldToLocal)[1].z;
                  _6375 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6356]._relativeWorldToLocal)[2].z;
                  _6377 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6356]._relativeWorldToLocal)[0].w;
                  _6378 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6356]._relativeWorldToLocal)[1].w;
                  _6379 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6356]._relativeWorldToLocal)[2].w;
                  _6383 = mad(_6373, _5897, mad(_6369, _5896, (_6365 * _5895))) + _6377;
                  _6387 = mad(_6374, _5897, mad(_6370, _5896, (_6366 * _5895))) + _6378;
                  _6391 = mad(_6375, _5897, mad(_6371, _5896, (_6367 * _5895))) + _6379;
                  _6393 = abs(_6387);
                  _6399 = max((abs(_6383) + -0.5f), max((_6393 + -0.5f), (abs(_6391) + -0.5f)));
                  if (!(_6399 >= 0.0f)) {
                    _6403 = __3__37__0__0__g_cloudDensityVolumes[_6356]._shapeParameter.y;
                    _6406 = max((saturate(_6403) * 0.5f), 0.0001f);
                    _6409 = saturate((_6406 + _6399) / _6406);  // [sem: expr_sat]
                    _6414 = 1.0f - ((_6409 * _6409) * (3.0f - (_6409 * 2.0f)));
                    if (!(_6414 <= 0.0f)) {
                      bool __defer_6416_6442 = false;
                      if (!(_6353) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_6383 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_6387 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_6391 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_6356)) << 3))), 0))).x) > 0.5f)) {
                        __defer_6416_6442 = true;
                      } else {
                        _6784 = _6355;
                      }
                      if (__defer_6416_6442) {
                        _6443 = __3__37__0__0__g_cloudDensityVolumes[_6356]._shapeParameter.x;
                        _6444 = __3__37__0__0__g_cloudDensityVolumes[_6356]._shapeParameter.z;
                        _6445 = __3__37__0__0__g_cloudDensityVolumes[_6356]._shapeParameter.w;
                        _6447 = __3__37__0__0__g_cloudDensityVolumes[_6356]._macroNoiseParameter.x;
                        _6448 = __3__37__0__0__g_cloudDensityVolumes[_6356]._macroNoiseParameter.y;
                        _6449 = __3__37__0__0__g_cloudDensityVolumes[_6356]._macroNoiseParameter.z;
                        _6450 = __3__37__0__0__g_cloudDensityVolumes[_6356]._macroNoiseParameter.w;
                        _6452 = __3__37__0__0__g_cloudDensityVolumes[_6356]._detailNoiseParameter.x;
                        _6453 = __3__37__0__0__g_cloudDensityVolumes[_6356]._detailNoiseParameter.y;
                        _6454 = __3__37__0__0__g_cloudDensityVolumes[_6356]._detailNoiseParameter.z;
                        _6455 = __3__37__0__0__g_cloudDensityVolumes[_6356]._detailNoiseParameter.w;
                        _6457 = __3__37__0__0__g_cloudDensityVolumes[_6356]._modeParameter.x;
                        _6458 = __3__37__0__0__g_cloudDensityVolumes[_6356]._modeParameter.y;
                        _6460 = __3__37__0__0__g_cloudDensityVolumes[_6356]._vortexParameter.x;
                        _6461 = __3__37__0__0__g_cloudDensityVolumes[_6356]._vortexParameter.y;
                        _6462 = __3__37__0__0__g_cloudDensityVolumes[_6356]._vortexParameter.z;
                        _6463 = __3__37__0__0__g_cloudDensityVolumes[_6356]._vortexParameter.w;
                        _6465 = __3__37__0__0__g_cloudDensityVolumes[_6356]._spiralParameter.x;
                        _6466 = __3__37__0__0__g_cloudDensityVolumes[_6356]._spiralParameter.y;
                        _6467 = __3__37__0__0__g_cloudDensityVolumes[_6356]._spiralParameter.z;
                        _6468 = __3__37__0__0__g_cloudDensityVolumes[_6356]._spiralParameter.w;
                        _6470 = __3__37__0__0__g_cloudDensityVolumes[_6356]._animationParameter.x;
                        _6471 = __3__37__0__0__g_cloudDensityVolumes[_6356]._animationParameter.y;
                        _6472 = __3__37__0__0__g_cloudDensityVolumes[_6356]._animationParameter.z;
                        _6473 = __3__37__0__0__g_cloudDensityVolumes[_6356]._animationParameter.w;
                        _6475 = __3__37__0__0__g_cloudDensityVolumes[_6356]._flowParameter.x;
                        _6476 = __3__37__0__0__g_cloudDensityVolumes[_6356]._flowParameter.y;
                        _6477 = __3__37__0__0__g_cloudDensityVolumes[_6356]._flowParameter.z;
                        _6479 = __3__37__0__0__g_cloudDensityVolumes[_6356]._tornadoParameter.x;
                        _6480 = __3__37__0__0__g_cloudDensityVolumes[_6356]._tornadoParameter.y;
                        _6481 = __3__37__0__0__g_cloudDensityVolumes[_6356]._tornadoParameter.z;
                        _6482 = __3__37__0__0__g_cloudDensityVolumes[_6356]._tornadoParameter.w;
                        bool __defer_6442_6519 = false;
                        if (_6353) {
                          __defer_6442_6519 = true;
                        } else {
                          _6488 = (max(_6448, 0.0f) * 0.5f) + (max(_6445, 0.0001f) - _6444);
                          if (_6457 == 1) {
                            _6510 = (((_6488 + 1.001f) + max(_6470, 0.0f)) + (max(_6463, 0.0f) * 0.5f));
                            _6511 = (1.0f / max(max(_6466, _6467), 0.0001f));
                          } else {
                            if (_6457 == 2) {
                              _6510 = ((_6488 + 0.001f) + max(max(_6479, _6480), 0.0001f));
                              _6511 = 0.0f;
                            } else {
                              _6510 = (_6488 + 1.001f);
                              _6511 = 1.0f;
                            }
                          }
                          _6512 = _6510 * 0.5f;
                          _6513 = _6511 * _6387;
                          if (_6512 > 0.0f) {
                            if (dot(float3(_6383, _6513, _6391), float3(_6383, _6513, _6391)) < (_6512 * _6512)) {
                              __defer_6442_6519 = true;
                            } else {
                              _6784 = _6355;
                            }
                          } else {
                            _6784 = _6355;
                          }
                        }
                        if (__defer_6442_6519) {
                          _6521 = _time.x;
                          _6526 = sqrt((_6391 * _6391) + (_6383 * _6383)) * 2.0f;
                          _6530 = saturate(1.0f - (_6526 / max(_6461, 0.0001f)));  // [sem: expr_sat]
                          _6531 = _6521 * _6473;
                          _6532 = (_6457 == 1);
                          _6533 = (_6457 == 2);
                          bool __defer_6519_6643 = false;
                          bool __defer_6519_6632 = false;
                          if (_6532) {
                            _6610 = exp2(log2(_6530) * max(_6468, 0.0001f));
                            _6612 = max(_6467, 0.0001f);
                            _6616 = _6387 / (((max(_6466, 0.0001f) - _6612) * _6610) + _6612);
                            _6623 = (((_6530 * _6530) * _6460) * ((_6526 * _6462) + _6387)) - (_6530 * _6531);
                            _6624 = sin(_6623);
                            _6625 = cos(_6623);
                            _6628 = (_6625 * _6383) - (_6624 * _6391);
                            _6631 = (_6625 * _6391) + (_6624 * _6383);
                            if (_6533) {
                              _6633 = 0.0f;
                              _6634 = 1.0f;
                              _6635 = _6610;
                              _6636 = _6530;
                              _6637 = _6628;
                              _6638 = _6616;
                              _6639 = _6631;
                              __defer_6519_6632 = true;
                            } else {
                              _6644 = _6610;
                              _6645 = _6628;
                              _6646 = _6616;
                              _6647 = _6631;
                              __defer_6519_6643 = true;
                            }
                          } else {
                            if (_6533) {
                              _6537 = saturate(_6387 + 0.5f);  // [sem: expr_sat]
                              _6543 = max(_6479, 0.0001f);
                              _6546 = ((max(_6480, 0.0001f) - _6543) * exp2(log2(_6537) * max(_6481, 0.0001f))) + _6543;
                              _6548 = atan(_6391 / _6383);
                              _6551 = (_6383 < 0.0f);
                              _6552 = (_6383 == 0.0f);
                              _6553 = (_6391 >= 0.0f);
                              _6554 = (_6391 < 0.0f);
                              _6564 = max(((float)((uint)((uint)(_6458)))), 1.0f);
                              _6565 = _6537 * _6462;
                              _6576 = _6546 * _6455;
                              _6578 = max((_6546 - _6576), 0.0f);
                              _6579 = _6526 - _6578;
                              _6580 = _6578 * (acos(min(max(cos(((((_6565 * -6.2831855f) - _6531) + select(and(_6552, _6553), 1.5707964f, select(and(_6552, _6554), -1.5707964f, select(and(_6551, _6554), (_6548 + -3.1415927f), select(and(_6551, _6553), (_6548 + 3.1415927f), _6548))))) * _6564) + _6465), -1.0f), 1.0f)) / _6564);
                              _6585 = _6526 - _6546;
                              _6594 = saturate(1.0f - (_6526 / _6546));  // [sem: expr_sat]
                              _6597 = ((_6594 + _6565) * _6460) - _6531;
                              _6598 = sin(_6597);
                              _6599 = cos(_6597);
                              _6633 = ((saturate(_6463) * (((-0.0f - _6585) - _6576) + sqrt((_6579 * _6579) + (_6580 * _6580)))) + _6585);
                              _6634 = _6546;
                              _6635 = 0.0f;
                              _6636 = _6594;
                              _6637 = ((_6599 * _6383) - (_6598 * _6391));
                              _6638 = _6387;
                              _6639 = ((_6599 * _6391) + (_6598 * _6383));
                              __defer_6519_6632 = true;
                            } else {
                              _6644 = 0.0f;
                              _6645 = _6383;
                              _6646 = _6387;
                              _6647 = _6391;
                              __defer_6519_6643 = true;
                            }
                          }
                          if (__defer_6519_6632) {
                            _6659 = _6634;
                            _6660 = _6635;
                            _6661 = _6636;
                            _6662 = _6637;
                            _6663 = _6638;
                            _6664 = _6639;
                            _6665 = max(_6633, ((_6393 * 2.0f) + -1.0f));
                          }
                          if (__defer_6519_6643) {
                            _6648 = _6645 * 2.0f;
                            _6649 = _6646 * 2.0f;
                            _6650 = _6647 * 2.0f;
                            _6659 = 1.0f;
                            _6660 = _6644;
                            _6661 = _6530;
                            _6662 = _6645;
                            _6663 = _6646;
                            _6664 = _6647;
                            _6665 = (sqrt(((_6649 * _6649) + (_6648 * _6648)) + (_6650 * _6650)) + -1.0f);
                          }
                          if (_6448 > 0.0f) {
                            _6668 = _6521 * _6471;
                            _6672 = max(_6447, 0.0001f);
                            _6690 = (_6665 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_6668 * _6475) + _6449) + (_6672 * _6662)), (((_6668 * _6476) + _6450) + (_6672 * _6663)), (((_6668 * _6477) + _6454) + (_6672 * _6664))), 0.0f)).x) + -0.5f) * _6448));
                          } else {
                            _6690 = _6665;
                          }
                          if (and(_6532, (_6463 > 0.0f))) {
                            _6695 = atan(_6391 / _6383);
                            _6698 = (_6383 < 0.0f);
                            _6699 = (_6383 == 0.0f);
                            _6700 = (_6391 >= 0.0f);
                            _6701 = (_6391 < 0.0f);
                            _6723 = (_6690 - (((_6463 * 0.5f) * _6661) * cos(((((_6526 * _6462) - _6531) + select(and(_6699, _6700), 1.5707964f, select(and(_6699, _6701), -1.5707964f, select(and(_6698, _6701), (_6695 + -3.1415927f), select(and(_6698, _6700), (_6695 + 3.1415927f), _6695))))) * max(((float)((uint)((uint)(_6458)))), 1.0f)) + _6465)));
                          } else {
                            _6723 = _6690;
                          }
                          if (and(_6533, (_6482 > 0.0f))) {
                            _6731 = max(_6723, ((_6659 * _6482) - _6526));
                          } else {
                            _6731 = _6723;
                          }
                          _6733 = max(_6445, 0.0001f);
                          _6739 = saturate((((_6444 - (_6660 * _6470)) + _6731) + _6733) / (_6733 * 2.0f));  // [sem: expr_sat]
                          _6744 = 1.0f - ((_6739 * _6739) * (3.0f - (_6739 * 2.0f)));
                          if (!or((_6744 >= 1.0f), or((_6453 <= 0.0f), (_6744 <= 0.0f)))) {
                            _6751 = _6521 * _6472;
                            _6755 = max(_6452, 0.0001f);
                            // [sem: expr_sat]
                            _6779 = saturate(_6744 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_6751 * _6475) + _6449) + (_6755 * _6662)), (((_6751 * _6476) + _6450) + (_6755 * _6663)), (((_6751 * _6477) + _6454) + (_6755 * _6664))), 0.0f)).x) * _6453) * saturate(1.0f - abs((_6744 * 2.0f) + -1.0f))));
                          } else {
                            _6779 = _6744;  // [sem: expr_sat]
                          }
                          _6784 = (((_6414 * _6443) * _6779) + _6355);
                        }
                      }
                    } else {
                      _6784 = _6355;
                    }
                  } else {
                    _6784 = _6355;
                  }
                } else {
                  _6784 = _6355;
                }
                _6785 = (int)(_6356) + (int)(1);
                if ((uint)_6785 < (uint)16) {
                  _6355 = _6784;
                  _6356 = _6785;
                  continue;
                } else {
                  _6788 = _6784;
                }
              } else {
                _6788 = _6355;
              }
              break;
              break;
            }
            _6791 = saturate(_6788);  // [sem: _6788_sat]
          } else {
            _6791 = 0.0f;  // [sem: _6788_sat]
          }
          _6794 = _viewPos.y;
          _6795 = _5896 - _6794;
          _6798 = sqrt(_6128 + (_6795 * _6795));
          _6802 = _heightFogScale;
          _6804 = max(1e-06f, (_6802 * 0.0025f));
          _6805 = _6804 * _5901;
          _6806 = _6804 * _5902;
          _6807 = _6804 * _5895;
          _6808 = _6804 * _5896;
          _6809 = _6804 * _5897;
          // [sem: _3__36__0__0__g_texCloudDetail_sampleLod]
          _6830 = __3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_6807 * 6.393882f) - (_6805 * 1.871f)), (_6808 * 6.393882f), ((_6809 * 6.393882f) - (_6806 * 1.871f))), 0.0f);
          _6836 = _heightFogNoiseRange_reserved.x;
          _6838 = saturate(1.0f - _6836);  // [sem: expr_sat]
          _6843 = _heightFogBaseline;
          _6846 = _heightFogFalloff;
          _6851 = _heightFogDensity;
          _6855 = (((saturate(_6798 * 0.0078125f) * 2.0f) * exp2((_6846 * -0.14426951f) * max(0.001f, (_6109 - _6843)))) * ((((1.0f - _6838) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_6807 * 0.5127f) - _6805), (_6808 * 0.5127f), ((_6809 * 0.5127f) - _6806)), 0.0f)).x))) * (((0.5f - _6830.x) * saturate((_6798 + -300.0f) * 0.0025f)) + _6830.x)) + _6838)) * _6851;
          _6856 = _5896 - _6131;
          _6858 = (_6856 + _6135) / _6147;
          _6861 = or((_6107 > 0.0f), (_6107 > _6103));
          _6862 = select(_6861, _6106, _6102);
          _6863 = select(_6861, _6107, _6103);
          _6864 = select(_6861, _6108, _6104);
          _6865 = (_6863 > 0.0f);
          _6874 = ((0.5f - (((float)((int)((int)((int)(uint)(_6865)) - (int)((int)(uint)((int)(_6863 < 0.0f)))))) * 0.5f)) * _6147) + _6136;
          if (_5896 < _6136) {
            _6877 = dot(float3(0.0f, 1.0f, 0.0f), float3(_6862, _6863, _6864));
            _6883 = select((abs(_6877) < 1e-08f), 1e+08f, ((_6874 - dot(float3(0.0f, 1.0f, 0.0f), float3(_5895, _5896, _5897))) / _6877));
            _6889 = ((_6883 * _6862) + _5895);
            _6890 = _6874;
            _6891 = ((_6883 * _6864) + _5897);
          } else {
            _6889 = _5895;
            _6890 = _5896;
            _6891 = _5897;
          }
          _6904 = _cloudScatteringCoefficient;
          _6905 = _distanceScale;
          _6906 = _6904 / _6905;
          _6911 = abs(_6863);
          _6913 = saturate(_6911 * 4.0f);  // [sem: expr_sat]
          _6915 = (_6913 * _6913) * exp2(((_6905 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3((((_6889 - _6122) * 5e-05f) + 0.5f), ((_6890 - _6131) / _6147), (((_6891 - _6123) * 5e-05f) + 0.5f)), 0.0f)).x)) * _6906);
          _6921 = ((1.0f - _6915) * saturate((_6856 - _6147) * 0.1f)) + _6915;
          _6924 = -0.0f - _6906;
          _6925 = (log2(_6921) * 0.6931472f) / _6924;
          _6929 = (log2(max(_6921, 0.5f)) * 0.6931472f) / _6924;
          bool __branch_chain_6888;
          if (and((_6858 >= 0.0f), (_6858 <= 1.0f))) {
            _6936 = 16;
            __branch_chain_6888 = true;
          } else {
            if (_6791 > 0.001f) {
              _6936 = 8;
              __branch_chain_6888 = true;
            } else {
              _9389 = _6925;
              _9390 = _6929;
              __branch_chain_6888 = false;
            }
          }
          if (__branch_chain_6888) {
            if (saturate(_6791 + (_6341 * _6329)) > 0.001f) {
              _6940 = _cloudDensityVolumeInfo.y;
              if (or((!(_6791 > 0.001f)), ((_6936 & _6940) == 0))) {
                _7034 = (_5896 - _6136) / _6147;
                if (and(and((_7034 >= 0.0f), (_7034 <= 1.0f)), (_6911 > 0.001f))) {
                  _7049 = min(300.0f, (((_6136 - _5896) + select(_6865, _6147, 0.0f)) / _6863));
                } else {
                  _7049 = 300.0f;
                }
                if (!((uint)((int)((uint)((uint)(_6344)) + (uint)(-1))) > (uint)15)) {
                  if ((_6940 & 1) == 0) {
                    _7254 = 0.0f;
                    _7255 = 3.4028235e+38f;
                    _7256 = ((int)((uint)((uint)(1) << (_6344 & 31)) + (uint)(-1)));
                  } else {
                    _7061 = 0;
                    _7062 = 3.4028235e+38f;
                    _7063 = 0.0f;
                    _7064 = 0;
                    while(true) {
                      if ((uint)_7061 < (uint)_6344) {
                        _7069 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7061]._relativeWorldToLocal)[0].x;
                        _7070 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7061]._relativeWorldToLocal)[1].x;
                        _7071 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7061]._relativeWorldToLocal)[2].x;
                        _7073 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7061]._relativeWorldToLocal)[0].y;
                        _7074 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7061]._relativeWorldToLocal)[1].y;
                        _7075 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7061]._relativeWorldToLocal)[2].y;
                        _7077 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7061]._relativeWorldToLocal)[0].z;
                        _7078 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7061]._relativeWorldToLocal)[1].z;
                        _7079 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7061]._relativeWorldToLocal)[2].z;
                        _7081 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7061]._relativeWorldToLocal)[0].w;
                        _7082 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7061]._relativeWorldToLocal)[1].w;
                        _7083 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7061]._relativeWorldToLocal)[2].w;
                        _7087 = mad(_7077, _5897, mad(_7073, _5896, (_7069 * _5895))) + _7081;
                        _7091 = mad(_7078, _5897, mad(_7074, _5896, (_7070 * _5895))) + _7082;
                        _7095 = mad(_7079, _5897, mad(_7075, _5896, (_7071 * _5895))) + _7083;
                        _7098 = mad(_7077, _6864, mad(_7073, _6863, (_7069 * _6862)));
                        _7101 = mad(_7078, _6864, mad(_7074, _6863, (_7070 * _6862)));
                        _7104 = mad(_7079, _6864, mad(_7075, _6863, (_7071 * _6862)));
                        _7105 = abs(_7098);
                        bool __defer_7066_7110 = false;
                        if (!(_7105 < 1e-06f) || !(abs(_7087) > 0.5f)) {
                          __defer_7066_7110 = true;
                        } else {
                          _7244 = _7062;
                          _7245 = _7063;
                          _7246 = _7064;
                        }
                        if (__defer_7066_7110) {
                          _7111 = abs(_7101);
                          bool __defer_7110_7116 = false;
                          if (!(_7111 < 1e-06f) || !(abs(_7091) > 0.5f)) {
                            __defer_7110_7116 = true;
                          } else {
                            _7244 = _7062;
                            _7245 = _7063;
                            _7246 = _7064;
                          }
                          if (__defer_7110_7116) {
                            _7117 = abs(_7104);
                            bool __defer_7116_7122 = false;
                            if (!(_7117 < 1e-06f) || !(abs(_7095) > 0.5f)) {
                              __defer_7116_7122 = true;
                            } else {
                              _7244 = _7062;
                              _7245 = _7063;
                              _7246 = _7064;
                            }
                            if (__defer_7116_7122) {
                              _7132 = max(_7105, 1e-06f) * select((_7098 < 0.0f), -1.0f, 1.0f);
                              _7133 = max(_7111, 1e-06f) * select((_7101 < 0.0f), -1.0f, 1.0f);
                              _7134 = max(_7117, 1e-06f) * select((_7104 < 0.0f), -1.0f, 1.0f);
                              _7138 = (-0.5f - _7087) / _7132;
                              _7139 = (-0.5f - _7091) / _7133;
                              _7140 = (-0.5f - _7095) / _7134;
                              _7144 = (0.5f - _7087) / _7132;
                              _7145 = (0.5f - _7091) / _7133;
                              _7146 = (0.5f - _7095) / _7134;
                              _7157 = max(max(max(min(_7138, _7144), min(_7139, _7145)), min(_7140, _7146)), 0.0f);
                              _7158 = min(min(min(max(_7138, _7144), max(_7139, _7145)), max(_7140, _7146)), 3.4028235e+38f);
                              if (!(_7158 < _7157)) {
                                _7162 = __3__37__0__0__g_cloudDensityVolumes[_7061]._shapeParameter.z;
                                _7163 = __3__37__0__0__g_cloudDensityVolumes[_7061]._shapeParameter.w;
                                _7165 = __3__37__0__0__g_cloudDensityVolumes[_7061]._macroNoiseParameter.y;
                                _7167 = __3__37__0__0__g_cloudDensityVolumes[_7061]._modeParameter.x;
                                _7170 = __3__37__0__0__g_cloudDensityVolumes[_7061]._tornadoParameter.x;
                                _7171 = __3__37__0__0__g_cloudDensityVolumes[_7061]._tornadoParameter.y;
                                _7176 = (max(_7165, 0.0f) * 0.5f) + (max(_7163, 0.0001f) - _7162);
                                if (_7167 == 1) {
                                  _7181 = __3__37__0__0__g_cloudDensityVolumes[_7061]._animationParameter.x;
                                  _7182 = __3__37__0__0__g_cloudDensityVolumes[_7061]._spiralParameter.z;
                                  _7183 = __3__37__0__0__g_cloudDensityVolumes[_7061]._spiralParameter.y;
                                  _7185 = __3__37__0__0__g_cloudDensityVolumes[_7061]._vortexParameter.w;
                                  _7204 = (((_7176 + 1.001f) + max(_7181, 0.0f)) + (max(_7185, 0.0f) * 0.5f));
                                  _7205 = (1.0f / max(max(_7183, _7182), 0.0001f));
                                } else {
                                  if (_7167 == 2) {
                                    _7204 = ((_7176 + 0.001f) + max(max(_7170, _7171), 0.0001f));
                                    _7205 = 0.0f;
                                  } else {
                                    _7204 = (_7176 + 1.001f);
                                    _7205 = 1.0f;
                                  }
                                }
                                _7206 = _7204 * 0.5f;
                                if (!(_7206 <= 0.0f)) {
                                  _7209 = _7205 * _7091;
                                  _7210 = _7205 * _7101;
                                  _7211 = dot(float3(_7098, _7210, _7104), float3(_7098, _7210, _7104));
                                  _7214 = dot(float3(_7087, _7209, _7095), float3(_7087, _7209, _7095)) - (_7206 * _7206);
                                  bool __defer_7208_7234 = false;
                                  if (_7211 < 1e-12f) {
                                    _7235 = (_7214 < 0.0f);
                                    _7236 = _7157;
                                    _7237 = _7158;
                                    __defer_7208_7234 = true;
                                  } else {
                                    _7219 = dot(float3(_7087, _7209, _7095), float3(_7098, _7210, _7104));
                                    _7222 = (_7219 * _7219) - (_7214 * _7211);
                                    if (!(_7222 < 0.0f)) {
                                      _7225 = sqrt(_7222);
                                      _7229 = max(_7157, (((-0.0f - _7219) - _7225) / _7211));
                                      _7232 = min(_7158, ((_7225 - _7219) / _7211));
                                      _7235 = (_7232 >= _7229);
                                      _7236 = _7229;
                                      _7237 = _7232;
                                      __defer_7208_7234 = true;
                                    } else {
                                      _7244 = _7062;
                                      _7245 = _7063;
                                      _7246 = _7064;
                                    }
                                  }
                                  if (__defer_7208_7234) {
                                    if (_7235) {
                                      _7244 = min(_7062, _7236);
                                      _7245 = max(_7063, _7237);
                                      _7246 = ((int)(_7064) | (int)((int)((uint)(1) << _7061)));
                                    } else {
                                      _7244 = _7062;
                                      _7245 = _7063;
                                      _7246 = _7064;
                                    }
                                  }
                                } else {
                                  _7244 = _7062;
                                  _7245 = _7063;
                                  _7246 = _7064;
                                }
                              } else {
                                _7244 = _7062;
                                _7245 = _7063;
                                _7246 = _7064;
                              }
                            }
                          }
                        }
                        _7247 = (int)(_7061) + (int)(1);
                        if ((uint)_7247 < (uint)16) {
                          _7061 = _7247;
                          _7062 = _7244;
                          _7063 = _7245;
                          _7064 = _7246;
                          continue;
                        } else {
                          _7250 = _7244;
                          _7251 = _7245;
                          _7252 = _7246;
                        }
                      } else {
                        _7250 = _7062;
                        _7251 = _7063;
                        _7252 = _7064;
                      }
                      _7254 = _7250;
                      _7255 = _7251;
                      _7256 = _7252;
                      break;
                    }
                  }
                } else {
                  _7254 = 3.4028235e+38f;
                  _7255 = 0.0f;
                  _7256 = 0;
                }
                _7257 = _7049 * 0.2f;
                _7261 = _7049 * 0.1f;
                _7268 = _climateTextureOnePixelMeter.x;
                _7269 = _climateTextureOnePixelMeter.y;
                _7281 = 0.0f;
                _7282 = _7257;
                _7283 = (_7257 * _6862);
                _7284 = (_7257 * _6863);
                _7285 = (_7257 * _6864);
                _7286 = _7261;
                _7287 = ((_7261 * _6862) + _5895);
                _7288 = ((_7261 * _6863) + _5896);
                _7289 = ((_7261 * _6864) + _5897);
                _7290 = 0;
                while(true) {
                  _7294 = select(and((_7286 >= _7254), (_7286 <= _7255)), _7256, 0);
                  _7295 = _7288 + _5858;
                  _7299 = (_7289 * _7289) + (_7287 * _7287);
                  _7303 = _earthRadius;
                  _7304 = -0.0f - _7303;
                  _7305 = sqrt(_7299 + (_7295 * _7295)) - _7303;
                  _7307 = _viewPos.x;
                  _7308 = _viewPos.z;
                  _7309 = _7287 - _7307;
                  _7310 = _7289 - _7308;
                  _7314 = sqrt((_7309 * _7309) + (_7310 * _7310));
                  _7316 = _cloudAltitude;
                  _7320 = max(((_7314 * _7314) + -400000.0f), 0.0f) * 1e-06f;
                  _7324 = _cloudThickness;
                  _7325 = ((_7305 - _7316) + _7320) / _7324;
                  _7326 = (_7294 == 0);
                  bool __defer_7280_8022 = false;
                  bool __defer_7280_7339 = false;
                  if (!(_7326) || ((_7326) && (!(or((_7325 < 0.0f), (_7325 > 1.0f)))))) {
                    __defer_7280_7339 = true;
                  } else {
                    bool __branch_chain_7331;
                    if (!and((_7286 > _7255), (_7305 > (_7324 + _7316)))) {
                      _8023 = _7281;
                      __branch_chain_7331 = true;
                    } else {
                      if (!(dot(float3(_7287, _7295, _7289), float3(_6862, _6863, _6864)) >= 0.0f)) {
                        _8023 = _7281;
                        __branch_chain_7331 = true;
                      } else {
                        _8035 = _7281;
                        __branch_chain_7331 = false;
                      }
                    }
                    if (__branch_chain_7331) {
                      __defer_7280_8022 = true;
                    }
                  }
                  if (__defer_7280_7339) {
                    _7340 = _7316 - _7320;
                    _7342 = _cloudAlpha;
                    _7344 = _cloudDetailScale;
                    _7345 = _7344 * 0.004f;
                    _7346 = _cloudDetailRatio;
                    _7347 = _cloudBaseScale;
                    _7348 = _7347 * 0.0004f;
                    _7349 = _cloudBaseContrast;
                    _7350 = _7303 + _7288;
                    _7356 = ((_7304 - _7340) + sqrt(_7299 + (_7350 * _7350))) / _7324;
                    if (!or((_7356 < 0.0f), (_7356 > 1.0f))) {
                      _7363 = _cloudBaseDensity;
                      _7369 = _cloudSeed;
                      _7371 = _time.x;
                      _7372 = _cloudFlow;
                      _7373 = _cloudScrollMultiplier;
                      _7377 = (((_7373 * 0.001f) * _7372) * _7371) + _7369;
                      _7378 = _7288 - _7340;
                      _7379 = _7348 * _7287;
                      _7381 = _7348 * _7289;
                      _7382 = (_7348 * _7378) - _7377;
                      _7384 = _cloudScroll.x;
                      _7385 = _cloudScroll.y;
                      _7386 = _7347 * -0.0019999999f;
                      _7387 = _7384 * _7386;
                      _7388 = _7385 * _7386;
                      _7395 = _7384 * _7348;
                      _7396 = _7385 * _7348;
                      _7399 = (_7395 * -0.9863413f) - (_7396 * 0.3600427f);
                      _7402 = (_7395 * 0.3600427f) - (_7396 * 0.9863413f);
                      _7416 = 1.0f - sqrt(saturate((1.0f - _7356) * 1.4285715f));
                      _7418 = saturate(_7356 * 10.0f);  // [sem: expr_sat]
                      _7422 = max((_7416 * 0.5f), ((_7416 * _7416) * _7416));
                      _7423 = (_7349 * 10.0f) + 1.0f;
                      _7425 = ((((float4)(__3__36__0__0__g_climateTex2.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((((_5895 / _7268) + _707) / _716), (1.0f - (((_5897 / _7269) + _708) / _717))), 0.0f))).x) + -1.55f) + (saturate((_7363 * 0.5f) + 0.175f) * 3.0f);
                      _7435 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7379 * 0.7f) + 0.37f) + _7399), (_7382 + 0.29f), (((_7381 * 0.7f) + 0.71f) + _7402)), 0.0f)).x) + -0.5f) + (_7425 / _7423)) * ((_7349 * 12.857142f) + 1.2857143f)) - _7422) * _7418;
                      _7442 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_7387 + _7379), _7382, (_7388 + _7381)), 0.0f)).x) + -0.5f) * _7423) + _7425) - _7422) * _7418;
                      if (!and((_7435 <= 0.0f), (_7442 <= 0.0f))) {
                        _7447 = _7345 * _7287;
                        _7449 = _7345 * _7289;
                        _7450 = _7345 / _7348;
                        _7455 = (_7345 * _7378) - (_7450 * _7377);
                        _7464 = saturate(max((_7314 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                        _7466 = 1.884f - (_7464 * 1.413f);
                        _7467 = _7466 * _7345;
                        _7468 = _7467 * _7287;
                        _7470 = _7467 * _7289;
                        _7474 = -1.2355001f - (_7464 * 0.7065f);
                        _7475 = _7395 * _7474;
                        _7476 = _7396 * _7474;
                        _7484 = (_7467 * _7378) - ((_7377 * 4.355f) * _7450);
                        _7492 = (saturate(_7356 * 4.0f) * 0.8f) + 0.2f;
                        _7493 = (((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7475 + (_7466 * _7387)) * _7450) + _7468), _7484, (((_7476 + (_7466 * _7388)) * _7450) + _7470)), 0.0f)).x) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_7450 * _7387) + _7447), _7455, ((_7450 * _7388) + _7449)), 0.0f)).x))) * _7492;
                        _7494 = _7399 * 1.4285715f;
                        _7495 = _7402 * 1.4285715f;
                        [branch]
                        if (_7435 > 0.0f) {
                          _7518 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_7450 * _7494) + _7447), _7455, ((_7450 * _7495) + _7449)), 0.0f)).x)) * _7492) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7475 + (_7466 * _7494)) * _7450) + _7468), _7484, (((_7476 + (_7466 * _7495)) * _7450) + _7470)), 0.0f)).x));
                        } else {
                          _7518 = 0.0f;
                        }
                        _7521 = ((_7464 * 0.4f) + 0.1f) * _7346;
                        _7522 = _7518 * _7521;
                        _7527 = _7493 * _7521;
                        _7532 = _7518 * _7346;
                        _7537 = _7493 * _7346;
                        _7553 = ((1.0f - ((1.0f - saturate((_7442 - _7527) / (1.0f - _7527))) * (1.0f - saturate((_7435 - _7522) / (1.0f - _7522))))) * _7342);
                        _7554 = ((1.0f - ((1.0f - saturate((_7442 - _7537) / (1.0f - _7537))) * (1.0f - saturate((_7435 - _7532) / (1.0f - _7532))))) * _7342);
                      } else {
                        _7553 = 0.0f;
                        _7554 = 0.0f;
                      }
                    } else {
                      _7553 = 0.0f;
                      _7554 = 0.0f;
                    }
                    _7556 = _cloudDensityVolumeInfo.x;
                    _7558 = select(((uint)_7556 < (uint)17), _7556, 0);
                    if (!or(_7326, (_7558 == 0))) {
                      _7562 = _cloudDensityVolumeInfo.y;
                      _7564 = ((_7562 & 32) != 0);
                      _7566 = 0.0f;
                      _7567 = 0;
                      while(true) {
                        if ((uint)_7567 < (uint)_7558) {
                          if (!((((int)((uint)(1) << _7567)) & _7294) == 0)) {
                            _7576 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7567]._relativeWorldToLocal)[0].x;
                            _7577 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7567]._relativeWorldToLocal)[1].x;
                            _7578 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7567]._relativeWorldToLocal)[2].x;
                            _7580 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7567]._relativeWorldToLocal)[0].y;
                            _7581 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7567]._relativeWorldToLocal)[1].y;
                            _7582 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7567]._relativeWorldToLocal)[2].y;
                            _7584 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7567]._relativeWorldToLocal)[0].z;
                            _7585 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7567]._relativeWorldToLocal)[1].z;
                            _7586 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7567]._relativeWorldToLocal)[2].z;
                            _7588 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7567]._relativeWorldToLocal)[0].w;
                            _7589 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7567]._relativeWorldToLocal)[1].w;
                            _7590 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7567]._relativeWorldToLocal)[2].w;
                            _7594 = mad(_7584, _7289, mad(_7580, _7288, (_7576 * _7287))) + _7588;
                            _7598 = mad(_7585, _7289, mad(_7581, _7288, (_7577 * _7287))) + _7589;
                            _7602 = mad(_7586, _7289, mad(_7582, _7288, (_7578 * _7287))) + _7590;
                            _7604 = abs(_7598);
                            _7610 = max((abs(_7594) + -0.5f), max((_7604 + -0.5f), (abs(_7602) + -0.5f)));
                            if (!(_7610 >= 0.0f)) {
                              _7614 = __3__37__0__0__g_cloudDensityVolumes[_7567]._shapeParameter.y;
                              _7617 = max((saturate(_7614) * 0.5f), 0.0001f);
                              _7620 = saturate((_7617 + _7610) / _7617);  // [sem: expr_sat]
                              _7625 = 1.0f - ((_7620 * _7620) * (3.0f - (_7620 * 2.0f)));
                              if (!(_7625 <= 0.0f)) {
                                bool __defer_7627_7653 = false;
                                if (!(_7564) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_7594 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_7598 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_7602 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_7567)) << 3))), 0))).x) > 0.5f)) {
                                  __defer_7627_7653 = true;
                                } else {
                                  _7996 = _7566;
                                }
                                if (__defer_7627_7653) {
                                  _7654 = __3__37__0__0__g_cloudDensityVolumes[_7567]._shapeParameter.x;
                                  _7655 = __3__37__0__0__g_cloudDensityVolumes[_7567]._shapeParameter.z;
                                  _7656 = __3__37__0__0__g_cloudDensityVolumes[_7567]._shapeParameter.w;
                                  _7658 = __3__37__0__0__g_cloudDensityVolumes[_7567]._macroNoiseParameter.x;
                                  _7659 = __3__37__0__0__g_cloudDensityVolumes[_7567]._macroNoiseParameter.y;
                                  _7660 = __3__37__0__0__g_cloudDensityVolumes[_7567]._macroNoiseParameter.z;
                                  _7661 = __3__37__0__0__g_cloudDensityVolumes[_7567]._macroNoiseParameter.w;
                                  _7663 = __3__37__0__0__g_cloudDensityVolumes[_7567]._detailNoiseParameter.x;
                                  _7664 = __3__37__0__0__g_cloudDensityVolumes[_7567]._detailNoiseParameter.y;
                                  _7665 = __3__37__0__0__g_cloudDensityVolumes[_7567]._detailNoiseParameter.z;
                                  _7666 = __3__37__0__0__g_cloudDensityVolumes[_7567]._detailNoiseParameter.w;
                                  _7668 = __3__37__0__0__g_cloudDensityVolumes[_7567]._modeParameter.x;
                                  _7669 = __3__37__0__0__g_cloudDensityVolumes[_7567]._modeParameter.y;
                                  _7671 = __3__37__0__0__g_cloudDensityVolumes[_7567]._vortexParameter.x;
                                  _7672 = __3__37__0__0__g_cloudDensityVolumes[_7567]._vortexParameter.y;
                                  _7673 = __3__37__0__0__g_cloudDensityVolumes[_7567]._vortexParameter.z;
                                  _7674 = __3__37__0__0__g_cloudDensityVolumes[_7567]._vortexParameter.w;
                                  _7676 = __3__37__0__0__g_cloudDensityVolumes[_7567]._spiralParameter.x;
                                  _7677 = __3__37__0__0__g_cloudDensityVolumes[_7567]._spiralParameter.y;
                                  _7678 = __3__37__0__0__g_cloudDensityVolumes[_7567]._spiralParameter.z;
                                  _7679 = __3__37__0__0__g_cloudDensityVolumes[_7567]._spiralParameter.w;
                                  _7681 = __3__37__0__0__g_cloudDensityVolumes[_7567]._animationParameter.x;
                                  _7682 = __3__37__0__0__g_cloudDensityVolumes[_7567]._animationParameter.y;
                                  _7683 = __3__37__0__0__g_cloudDensityVolumes[_7567]._animationParameter.z;
                                  _7684 = __3__37__0__0__g_cloudDensityVolumes[_7567]._animationParameter.w;
                                  _7686 = __3__37__0__0__g_cloudDensityVolumes[_7567]._flowParameter.x;
                                  _7687 = __3__37__0__0__g_cloudDensityVolumes[_7567]._flowParameter.y;
                                  _7688 = __3__37__0__0__g_cloudDensityVolumes[_7567]._flowParameter.z;
                                  _7690 = __3__37__0__0__g_cloudDensityVolumes[_7567]._tornadoParameter.x;
                                  _7691 = __3__37__0__0__g_cloudDensityVolumes[_7567]._tornadoParameter.y;
                                  _7692 = __3__37__0__0__g_cloudDensityVolumes[_7567]._tornadoParameter.z;
                                  _7693 = __3__37__0__0__g_cloudDensityVolumes[_7567]._tornadoParameter.w;
                                  bool __defer_7653_7730 = false;
                                  if (_7564) {
                                    __defer_7653_7730 = true;
                                  } else {
                                    _7699 = (max(_7659, 0.0f) * 0.5f) + (max(_7656, 0.0001f) - _7655);
                                    if (_7668 == 1) {
                                      _7721 = (((_7699 + 1.001f) + max(_7681, 0.0f)) + (max(_7674, 0.0f) * 0.5f));
                                      _7722 = (1.0f / max(max(_7677, _7678), 0.0001f));
                                    } else {
                                      if (_7668 == 2) {
                                        _7721 = ((_7699 + 0.001f) + max(max(_7690, _7691), 0.0001f));
                                        _7722 = 0.0f;
                                      } else {
                                        _7721 = (_7699 + 1.001f);
                                        _7722 = 1.0f;
                                      }
                                    }
                                    _7723 = _7721 * 0.5f;
                                    _7724 = _7722 * _7598;
                                    if (_7723 > 0.0f) {
                                      if (dot(float3(_7594, _7724, _7602), float3(_7594, _7724, _7602)) < (_7723 * _7723)) {
                                        __defer_7653_7730 = true;
                                      } else {
                                        _7996 = _7566;
                                      }
                                    } else {
                                      _7996 = _7566;
                                    }
                                  }
                                  if (__defer_7653_7730) {
                                    _7732 = _time.x;
                                    _7737 = sqrt((_7602 * _7602) + (_7594 * _7594)) * 2.0f;
                                    _7741 = saturate(1.0f - (_7737 / max(_7672, 0.0001f)));  // [sem: expr_sat]
                                    _7742 = _7732 * _7684;
                                    _7743 = (_7668 == 1);
                                    _7744 = (_7668 == 2);
                                    bool __defer_7730_7854 = false;
                                    bool __defer_7730_7843 = false;
                                    if (_7743) {
                                      _7821 = exp2(log2(_7741) * max(_7679, 0.0001f));
                                      _7823 = max(_7678, 0.0001f);
                                      _7827 = _7598 / (((max(_7677, 0.0001f) - _7823) * _7821) + _7823);
                                      _7834 = (((_7741 * _7741) * _7671) * ((_7737 * _7673) + _7598)) - (_7741 * _7742);
                                      _7835 = sin(_7834);
                                      _7836 = cos(_7834);
                                      _7839 = (_7836 * _7594) - (_7835 * _7602);
                                      _7842 = (_7836 * _7602) + (_7835 * _7594);
                                      if (_7744) {
                                        _7844 = 0.0f;
                                        _7845 = 1.0f;
                                        _7846 = _7821;
                                        _7847 = _7741;
                                        _7848 = _7839;
                                        _7849 = _7827;
                                        _7850 = _7842;
                                        __defer_7730_7843 = true;
                                      } else {
                                        _7855 = _7821;
                                        _7856 = _7839;
                                        _7857 = _7827;
                                        _7858 = _7842;
                                        __defer_7730_7854 = true;
                                      }
                                    } else {
                                      if (_7744) {
                                        _7748 = saturate(_7598 + 0.5f);  // [sem: expr_sat]
                                        _7754 = max(_7690, 0.0001f);
                                        _7757 = ((max(_7691, 0.0001f) - _7754) * exp2(log2(_7748) * max(_7692, 0.0001f))) + _7754;
                                        _7759 = atan(_7602 / _7594);
                                        _7762 = (_7594 < 0.0f);
                                        _7763 = (_7594 == 0.0f);
                                        _7764 = (_7602 >= 0.0f);
                                        _7765 = (_7602 < 0.0f);
                                        _7775 = max(((float)((uint)((uint)(_7669)))), 1.0f);
                                        _7776 = _7748 * _7673;
                                        _7787 = _7757 * _7666;
                                        _7789 = max((_7757 - _7787), 0.0f);
                                        _7790 = _7737 - _7789;
                                        _7791 = _7789 * (acos(min(max(cos(((((_7776 * -6.2831855f) - _7742) + select(and(_7763, _7764), 1.5707964f, select(and(_7763, _7765), -1.5707964f, select(and(_7762, _7765), (_7759 + -3.1415927f), select(and(_7762, _7764), (_7759 + 3.1415927f), _7759))))) * _7775) + _7676), -1.0f), 1.0f)) / _7775);
                                        _7796 = _7737 - _7757;
                                        _7805 = saturate(1.0f - (_7737 / _7757));  // [sem: expr_sat]
                                        _7808 = ((_7805 + _7776) * _7671) - _7742;
                                        _7809 = sin(_7808);
                                        _7810 = cos(_7808);
                                        _7844 = ((saturate(_7674) * (((-0.0f - _7796) - _7787) + sqrt((_7790 * _7790) + (_7791 * _7791)))) + _7796);
                                        _7845 = _7757;
                                        _7846 = 0.0f;
                                        _7847 = _7805;
                                        _7848 = ((_7810 * _7594) - (_7809 * _7602));
                                        _7849 = _7598;
                                        _7850 = ((_7810 * _7602) + (_7809 * _7594));
                                        __defer_7730_7843 = true;
                                      } else {
                                        _7855 = 0.0f;
                                        _7856 = _7594;
                                        _7857 = _7598;
                                        _7858 = _7602;
                                        __defer_7730_7854 = true;
                                      }
                                    }
                                    if (__defer_7730_7843) {
                                      _7870 = _7845;
                                      _7871 = _7846;
                                      _7872 = _7847;
                                      _7873 = _7848;
                                      _7874 = _7849;
                                      _7875 = _7850;
                                      _7876 = max(_7844, ((_7604 * 2.0f) + -1.0f));
                                    }
                                    if (__defer_7730_7854) {
                                      _7859 = _7856 * 2.0f;
                                      _7860 = _7857 * 2.0f;
                                      _7861 = _7858 * 2.0f;
                                      _7870 = 1.0f;
                                      _7871 = _7855;
                                      _7872 = _7741;
                                      _7873 = _7856;
                                      _7874 = _7857;
                                      _7875 = _7858;
                                      _7876 = (sqrt(((_7860 * _7860) + (_7859 * _7859)) + (_7861 * _7861)) + -1.0f);
                                    }
                                    if (_7659 > 0.0f) {
                                      _7879 = _7732 * _7682;
                                      _7883 = max(_7658, 0.0001f);
                                      _7901 = (_7876 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7879 * _7686) + _7660) + (_7883 * _7873)), (((_7879 * _7687) + _7661) + (_7883 * _7874)), (((_7879 * _7688) + _7665) + (_7883 * _7875))), 0.0f)).x) + -0.5f) * _7659));
                                    } else {
                                      _7901 = _7876;
                                    }
                                    if (and(_7743, (_7674 > 0.0f))) {
                                      _7906 = atan(_7602 / _7594);
                                      _7909 = (_7594 < 0.0f);
                                      _7910 = (_7594 == 0.0f);
                                      _7911 = (_7602 >= 0.0f);
                                      _7912 = (_7602 < 0.0f);
                                      _7934 = (_7901 - (((_7674 * 0.5f) * _7872) * cos(((((_7737 * _7673) - _7742) + select(and(_7910, _7911), 1.5707964f, select(and(_7910, _7912), -1.5707964f, select(and(_7909, _7912), (_7906 + -3.1415927f), select(and(_7909, _7911), (_7906 + 3.1415927f), _7906))))) * max(((float)((uint)((uint)(_7669)))), 1.0f)) + _7676)));
                                    } else {
                                      _7934 = _7901;
                                    }
                                    if (and(_7744, (_7693 > 0.0f))) {
                                      _7942 = max(_7934, ((_7870 * _7693) - _7737));
                                    } else {
                                      _7942 = _7934;
                                    }
                                    _7944 = max(_7656, 0.0001f);
                                    _7950 = saturate((((_7655 - (_7871 * _7681)) + _7942) + _7944) / (_7944 * 2.0f));  // [sem: expr_sat]
                                    _7955 = 1.0f - ((_7950 * _7950) * (3.0f - (_7950 * 2.0f)));
                                    if (!or((_7955 >= 1.0f), or(or(((_6940 & 2) != 0), (_7664 <= 0.0f)), (_7955 <= 0.0f)))) {
                                      _7963 = _7732 * _7683;
                                      _7967 = max(_7663, 0.0001f);
                                      // [sem: expr_sat]
                                      _7991 = saturate(_7955 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7963 * _7686) + _7660) + (_7967 * _7873)), (((_7963 * _7687) + _7661) + (_7967 * _7874)), (((_7963 * _7688) + _7665) + (_7967 * _7875))), 0.0f)).x) * _7664) * saturate(1.0f - abs((_7955 * 2.0f) + -1.0f))));
                                    } else {
                                      _7991 = _7955;  // [sem: expr_sat]
                                    }
                                    _7996 = (((_7625 * _7654) * _7991) + _7566);
                                  }
                                }
                              } else {
                                _7996 = _7566;
                              }
                            } else {
                              _7996 = _7566;
                            }
                          } else {
                            _7996 = _7566;
                          }
                          _7997 = (int)(_7567) + (int)(1);
                          if ((uint)_7997 < (uint)16) {
                            _7566 = _7996;
                            _7567 = _7997;
                            continue;
                          } else {
                            _8000 = _7996;
                          }
                        } else {
                          _8000 = _7566;
                        }
                        break;
                        break;
                      }
                      _8003 = saturate(_8000);  // [sem: _8000_sat]
                    } else {
                      _8003 = 0.0f;  // [sem: _8000_sat]
                    }
                    _8005 = saturate(_8003 + _7553);  // [sem: expr_sat]
                    _8009 = _distanceScale;
                    _8010 = _cloudScatteringCoefficient;
                    _8023 = ((((exp2((((_7281 * -0.0072134747f) * _7282) * _8009) * (_8010 / _8009)) * (saturate(_8003 + _7554) - _8005)) + _8005) * _7282) + _7281);
                    __defer_7280_8022 = true;
                  }
                  if (__defer_7280_8022) {
                    _8024 = _7286 + _7282;
                    _8025 = _7287 + _7283;
                    _8026 = _7288 + _7284;
                    _8027 = _7289 + _7285;
                    _8028 = _7282 * 1.3f;
                    _8029 = _7283 * 1.3f;
                    _8030 = _7284 * 1.3f;
                    _8031 = _7285 * 1.3f;
                    _8032 = (int)(_7290) + (int)(1);
                    if ((uint)_8032 < (uint)6) {
                      _7281 = _8023;
                      _7282 = _8028;
                      _7283 = _8029;
                      _7284 = _8030;
                      _7285 = _8031;
                      _7286 = _8024;
                      _7287 = _8025;
                      _7288 = _8026;
                      _7289 = _8027;
                      _7290 = _8032;
                      continue;
                    } else {
                      _8035 = _8023;
                    }
                  }
                  break;
                  break;
                }
                _8037 = _distanceScale;
                _8041 = _cloudDensityVolumeInfo.y;
                _8045 = _climateTextureOnePixelMeter.x;
                _8046 = _climateTextureOnePixelMeter.y;
                // [sem: _3__36__0__0__g_climateTex2_sampleLod]
                _8054 = __3__36__0__0__g_climateTex2.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((((_5895 / _8045) + _707) / _716), (1.0f - (((_5897 / _8046) + _708) / _717))), 0.0f);
                _8058 = select(((_8041 & 4) != 0), 1, (((uint)((uint)(_8041)) >> 1) & 1));
                _8059 = _5895 + 50.0f;
                _8060 = _5896 + 200.0f;
                _8061 = _8059 - _7307;
                _8062 = _5897 - _7308;
                _8066 = sqrt((_8061 * _8061) + (_8062 * _8062));
                _8071 = _7316 - (max(((_8066 * _8066) + -400000.0f), 0.0f) * 1e-06f);
                _8073 = _cloudAlpha;
                _8075 = _cloudDetailScale;
                _8076 = _8075 * 0.004f;
                _8077 = _cloudDetailRatio;
                _8078 = _cloudBaseScale;
                _8079 = _8078 * 0.0004f;
                _8080 = _cloudBaseContrast;
                _8081 = _8080 * 10.0f;
                _8082 = _7303 + _8060;
                _8084 = _8082 * _8082;
                _8090 = ((_7304 - _8071) + sqrt(((_8059 * _8059) + _5983) + _8084)) / _7324;
                if (!or((_8090 < 0.0f), (_8090 > 1.0f))) {
                  _8096 = _cloudBaseDensity;
                  _8102 = _cloudSeed;
                  _8104 = _time.x;
                  _8105 = _cloudFlow;
                  _8106 = _cloudScrollMultiplier;
                  _8110 = (((_8106 * 0.001f) * _8105) * _8104) + _8102;
                  _8111 = _8060 - _8071;
                  _8112 = _8079 * _8059;
                  _8114 = _8079 * _5897;
                  _8115 = (_8079 * _8111) - _8110;
                  _8116 = _cloudScroll.x;
                  _8117 = _cloudScroll.y;
                  _8118 = _8078 * -0.0019999999f;
                  _8119 = _8118 * _8116;
                  _8120 = _8118 * _8117;
                  _8127 = _8079 * _8116;
                  _8128 = _8079 * _8117;
                  _8131 = (_8127 * -0.9863413f) - (_8128 * 0.3600427f);
                  _8134 = (_8127 * 0.3600427f) - (_8128 * 0.9863413f);
                  _8148 = 1.0f - sqrt(saturate((1.0f - _8090) * 1.4285715f));
                  _8150 = saturate(_8090 * 10.0f);  // [sem: expr_sat]
                  _8154 = max((_8148 * 0.5f), ((_8148 * _8148) * _8148));
                  _8155 = _8081 + 1.0f;
                  _8157 = (_8054.x + -1.55f) + (saturate((_8096 * 0.5f) + 0.175f) * 3.0f);
                  _8167 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8112 * 0.7f) + 0.37f) + _8131), (_8115 + 0.29f), (((_8114 * 0.7f) + 0.71f) + _8134)), 0.0f)).x) + -0.5f) + (_8157 / _8155)) * ((_8080 * 12.857142f) + 1.2857143f)) - _8154) * _8150;
                  _8174 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_8119 + _8112), _8115, (_8120 + _8114)), 0.0f)).x) + -0.5f) * _8155) + _8157) - _8154) * _8150;
                  if (!and((_8167 <= 0.0f), (_8174 <= 0.0f))) {
                    _8179 = _8076 * _8059;
                    _8181 = _8076 * _5897;
                    _8182 = _8076 / _8079;
                    _8187 = (_8076 * _8111) - (_8182 * _8110);
                    _8196 = saturate(max((_8066 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                    _8198 = 1.884f - (_8196 * 1.413f);
                    _8199 = _8198 * _8076;
                    _8200 = _8199 * _8059;
                    _8202 = _8199 * _5897;
                    _8206 = -1.2355001f - (_8196 * 0.7065f);
                    _8207 = _8127 * _8206;
                    _8208 = _8128 * _8206;
                    _8216 = (_8199 * _8111) - ((_8110 * 4.355f) * _8182);
                    _8223 = (saturate(_8090 * 4.0f) * 0.8f) + 0.2f;
                    _8224 = _8131 * 1.4285715f;
                    _8225 = _8134 * 1.4285715f;
                    [branch]
                    if (_8167 > 0.0f) {
                      _8248 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_8182 * _8224) + _8179), _8187, ((_8182 * _8225) + _8181)), 0.0f)).x)) * _8223) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8207 + (_8198 * _8224)) * _8182) + _8200), _8216, (((_8208 + (_8198 * _8225)) * _8182) + _8202)), 0.0f)).x));
                    } else {
                      _8248 = 0.0f;
                    }
                    _8251 = ((_8196 * 0.4f) + 0.1f) * _8077;
                    _8252 = _8248 * _8251;
                    _8259 = ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8207 + (_8198 * _8119)) * _8182) + _8200), _8216, (((_8208 + (_8198 * _8120)) * _8182) + _8202)), 0.0f)).x) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_8182 * _8119) + _8179), _8187, ((_8182 * _8120) + _8181)), 0.0f)).x))) * _8251) * _8223;
                    _8270 = ((1.0f - ((1.0f - saturate((_8174 - _8259) / (1.0f - _8259))) * (1.0f - saturate((_8167 - _8252) / (1.0f - _8252))))) * _8073);
                  } else {
                    _8270 = 0.0f;
                  }
                } else {
                  _8270 = 0.0f;
                }
                _8271 = _cloudFadeRange;
                _8272 = (_8271 > 1e-05f);
                if (_8272) {
                  _8274 = _cloudNear;
                  _8282 = saturate(((_8066 * (1.0f - _8274)) / max(1e-05f, _8271)) + _8274);  // [sem: expr_sat]
                } else {
                  _8282 = 1.0f;  // [sem: expr_sat]
                }
                _8284 = _cloudDensityVolumeInfo.x;
                _8286 = ((uint)((int)((uint)((uint)(_8284)) + (uint)(-1))) > (uint)15);
                if (!_8286) {
                  _8289 = ((_8041 & 32) != 0);
                  _8291 = 0.0f;
                  _8292 = 0;
                  while(true) {
                    if ((uint)_8292 < (uint)_8284) {
                      if (!((uint)(_8292 & 16) > (uint)15)) {
                        _8300 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8292]._relativeWorldToLocal)[0].x;
                        _8301 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8292]._relativeWorldToLocal)[1].x;
                        _8302 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8292]._relativeWorldToLocal)[2].x;
                        _8304 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8292]._relativeWorldToLocal)[0].y;
                        _8305 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8292]._relativeWorldToLocal)[1].y;
                        _8306 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8292]._relativeWorldToLocal)[2].y;
                        _8308 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8292]._relativeWorldToLocal)[0].z;
                        _8309 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8292]._relativeWorldToLocal)[1].z;
                        _8310 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8292]._relativeWorldToLocal)[2].z;
                        _8312 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8292]._relativeWorldToLocal)[0].w;
                        _8313 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8292]._relativeWorldToLocal)[1].w;
                        _8314 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8292]._relativeWorldToLocal)[2].w;
                        _8318 = mad(_8308, _5897, mad(_8304, _8060, (_8300 * _8059))) + _8312;
                        _8322 = mad(_8309, _5897, mad(_8305, _8060, (_8301 * _8059))) + _8313;
                        _8326 = mad(_8310, _5897, mad(_8306, _8060, (_8302 * _8059))) + _8314;
                        _8328 = abs(_8322);
                        _8334 = max((abs(_8318) + -0.5f), max((_8328 + -0.5f), (abs(_8326) + -0.5f)));
                        if (!(_8334 >= 0.0f)) {
                          _8338 = __3__37__0__0__g_cloudDensityVolumes[_8292]._shapeParameter.y;
                          _8341 = max((saturate(_8338) * 0.5f), 0.0001f);
                          _8344 = saturate((_8341 + _8334) / _8341);  // [sem: expr_sat]
                          _8349 = 1.0f - ((_8344 * _8344) * (3.0f - (_8344 * 2.0f)));
                          if (!(_8349 <= 0.0f)) {
                            bool __defer_8351_8377 = false;
                            if (!(_8289) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_8318 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_8322 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_8326 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_8292)) << 3))), 0))).x) > 0.5f)) {
                              __defer_8351_8377 = true;
                            } else {
                              _8721 = _8291;
                            }
                            if (__defer_8351_8377) {
                              _8378 = __3__37__0__0__g_cloudDensityVolumes[_8292]._shapeParameter.x;
                              _8379 = __3__37__0__0__g_cloudDensityVolumes[_8292]._shapeParameter.z;
                              _8380 = __3__37__0__0__g_cloudDensityVolumes[_8292]._shapeParameter.w;
                              _8382 = __3__37__0__0__g_cloudDensityVolumes[_8292]._macroNoiseParameter.x;
                              _8383 = __3__37__0__0__g_cloudDensityVolumes[_8292]._macroNoiseParameter.y;
                              _8384 = __3__37__0__0__g_cloudDensityVolumes[_8292]._macroNoiseParameter.z;
                              _8385 = __3__37__0__0__g_cloudDensityVolumes[_8292]._macroNoiseParameter.w;
                              _8387 = __3__37__0__0__g_cloudDensityVolumes[_8292]._detailNoiseParameter.x;
                              _8388 = __3__37__0__0__g_cloudDensityVolumes[_8292]._detailNoiseParameter.y;
                              _8389 = __3__37__0__0__g_cloudDensityVolumes[_8292]._detailNoiseParameter.z;
                              _8390 = __3__37__0__0__g_cloudDensityVolumes[_8292]._detailNoiseParameter.w;
                              _8392 = __3__37__0__0__g_cloudDensityVolumes[_8292]._modeParameter.x;
                              _8393 = __3__37__0__0__g_cloudDensityVolumes[_8292]._modeParameter.y;
                              _8395 = __3__37__0__0__g_cloudDensityVolumes[_8292]._vortexParameter.x;
                              _8396 = __3__37__0__0__g_cloudDensityVolumes[_8292]._vortexParameter.y;
                              _8397 = __3__37__0__0__g_cloudDensityVolumes[_8292]._vortexParameter.z;
                              _8398 = __3__37__0__0__g_cloudDensityVolumes[_8292]._vortexParameter.w;
                              _8400 = __3__37__0__0__g_cloudDensityVolumes[_8292]._spiralParameter.x;
                              _8401 = __3__37__0__0__g_cloudDensityVolumes[_8292]._spiralParameter.y;
                              _8402 = __3__37__0__0__g_cloudDensityVolumes[_8292]._spiralParameter.z;
                              _8403 = __3__37__0__0__g_cloudDensityVolumes[_8292]._spiralParameter.w;
                              _8405 = __3__37__0__0__g_cloudDensityVolumes[_8292]._animationParameter.x;
                              _8406 = __3__37__0__0__g_cloudDensityVolumes[_8292]._animationParameter.y;
                              _8407 = __3__37__0__0__g_cloudDensityVolumes[_8292]._animationParameter.z;
                              _8408 = __3__37__0__0__g_cloudDensityVolumes[_8292]._animationParameter.w;
                              _8410 = __3__37__0__0__g_cloudDensityVolumes[_8292]._flowParameter.x;
                              _8411 = __3__37__0__0__g_cloudDensityVolumes[_8292]._flowParameter.y;
                              _8412 = __3__37__0__0__g_cloudDensityVolumes[_8292]._flowParameter.z;
                              _8414 = __3__37__0__0__g_cloudDensityVolumes[_8292]._tornadoParameter.x;
                              _8415 = __3__37__0__0__g_cloudDensityVolumes[_8292]._tornadoParameter.y;
                              _8416 = __3__37__0__0__g_cloudDensityVolumes[_8292]._tornadoParameter.z;
                              _8417 = __3__37__0__0__g_cloudDensityVolumes[_8292]._tornadoParameter.w;
                              bool __defer_8377_8454 = false;
                              if (_8289) {
                                __defer_8377_8454 = true;
                              } else {
                                _8423 = (max(_8383, 0.0f) * 0.5f) + (max(_8380, 0.0001f) - _8379);
                                if (_8392 == 1) {
                                  _8445 = (((_8423 + 1.001f) + max(_8405, 0.0f)) + (max(_8398, 0.0f) * 0.5f));
                                  _8446 = (1.0f / max(max(_8401, _8402), 0.0001f));
                                } else {
                                  if (_8392 == 2) {
                                    _8445 = ((_8423 + 0.001f) + max(max(_8414, _8415), 0.0001f));
                                    _8446 = 0.0f;
                                  } else {
                                    _8445 = (_8423 + 1.001f);
                                    _8446 = 1.0f;
                                  }
                                }
                                _8447 = _8445 * 0.5f;
                                _8448 = _8446 * _8322;
                                if (_8447 > 0.0f) {
                                  if (dot(float3(_8318, _8448, _8326), float3(_8318, _8448, _8326)) < (_8447 * _8447)) {
                                    __defer_8377_8454 = true;
                                  } else {
                                    _8721 = _8291;
                                  }
                                } else {
                                  _8721 = _8291;
                                }
                              }
                              if (__defer_8377_8454) {
                                _8456 = _time.x;
                                _8461 = sqrt((_8326 * _8326) + (_8318 * _8318)) * 2.0f;
                                _8465 = saturate(1.0f - (_8461 / max(_8396, 0.0001f)));  // [sem: expr_sat]
                                _8466 = _8456 * _8408;
                                _8467 = (_8392 == 1);
                                _8468 = (_8392 == 2);
                                bool __defer_8454_8578 = false;
                                bool __defer_8454_8567 = false;
                                if (_8467) {
                                  _8545 = exp2(log2(_8465) * max(_8403, 0.0001f));
                                  _8547 = max(_8402, 0.0001f);
                                  _8551 = _8322 / (((max(_8401, 0.0001f) - _8547) * _8545) + _8547);
                                  _8558 = (((_8465 * _8465) * _8395) * ((_8461 * _8397) + _8322)) - (_8465 * _8466);
                                  _8559 = sin(_8558);
                                  _8560 = cos(_8558);
                                  _8563 = (_8560 * _8318) - (_8559 * _8326);
                                  _8566 = (_8560 * _8326) + (_8559 * _8318);
                                  if (_8468) {
                                    _8568 = 0.0f;
                                    _8569 = 1.0f;
                                    _8570 = _8545;
                                    _8571 = _8465;
                                    _8572 = _8563;
                                    _8573 = _8551;
                                    _8574 = _8566;
                                    __defer_8454_8567 = true;
                                  } else {
                                    _8579 = _8545;
                                    _8580 = _8563;
                                    _8581 = _8551;
                                    _8582 = _8566;
                                    __defer_8454_8578 = true;
                                  }
                                } else {
                                  if (_8468) {
                                    _8472 = saturate(_8322 + 0.5f);  // [sem: expr_sat]
                                    _8478 = max(_8414, 0.0001f);
                                    _8481 = ((max(_8415, 0.0001f) - _8478) * exp2(log2(_8472) * max(_8416, 0.0001f))) + _8478;
                                    _8483 = atan(_8326 / _8318);
                                    _8486 = (_8318 < 0.0f);
                                    _8487 = (_8318 == 0.0f);
                                    _8488 = (_8326 >= 0.0f);
                                    _8489 = (_8326 < 0.0f);
                                    _8499 = max(((float)((uint)((uint)(_8393)))), 1.0f);
                                    _8500 = _8472 * _8397;
                                    _8511 = _8481 * _8390;
                                    _8513 = max((_8481 - _8511), 0.0f);
                                    _8514 = _8461 - _8513;
                                    _8515 = _8513 * (acos(min(max(cos(((((_8500 * -6.2831855f) - _8466) + select(and(_8487, _8488), 1.5707964f, select(and(_8487, _8489), -1.5707964f, select(and(_8486, _8489), (_8483 + -3.1415927f), select(and(_8486, _8488), (_8483 + 3.1415927f), _8483))))) * _8499) + _8400), -1.0f), 1.0f)) / _8499);
                                    _8520 = _8461 - _8481;
                                    _8529 = saturate(1.0f - (_8461 / _8481));  // [sem: expr_sat]
                                    _8532 = ((_8529 + _8500) * _8395) - _8466;
                                    _8533 = sin(_8532);
                                    _8534 = cos(_8532);
                                    _8568 = ((saturate(_8398) * (((-0.0f - _8520) - _8511) + sqrt((_8514 * _8514) + (_8515 * _8515)))) + _8520);
                                    _8569 = _8481;
                                    _8570 = 0.0f;
                                    _8571 = _8529;
                                    _8572 = ((_8534 * _8318) - (_8533 * _8326));
                                    _8573 = _8322;
                                    _8574 = ((_8534 * _8326) + (_8533 * _8318));
                                    __defer_8454_8567 = true;
                                  } else {
                                    _8579 = 0.0f;
                                    _8580 = _8318;
                                    _8581 = _8322;
                                    _8582 = _8326;
                                    __defer_8454_8578 = true;
                                  }
                                }
                                if (__defer_8454_8567) {
                                  _8594 = _8569;
                                  _8595 = _8570;
                                  _8596 = _8571;
                                  _8597 = _8572;
                                  _8598 = _8573;
                                  _8599 = _8574;
                                  _8600 = max(_8568, ((_8328 * 2.0f) + -1.0f));
                                }
                                if (__defer_8454_8578) {
                                  _8583 = _8580 * 2.0f;
                                  _8584 = _8581 * 2.0f;
                                  _8585 = _8582 * 2.0f;
                                  _8594 = 1.0f;
                                  _8595 = _8579;
                                  _8596 = _8465;
                                  _8597 = _8580;
                                  _8598 = _8581;
                                  _8599 = _8582;
                                  _8600 = (sqrt(((_8584 * _8584) + (_8583 * _8583)) + (_8585 * _8585)) + -1.0f);
                                }
                                if (_8383 > 0.0f) {
                                  _8603 = _8456 * _8406;
                                  _8607 = max(_8382, 0.0001f);
                                  _8625 = (_8600 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8603 * _8410) + _8384) + (_8607 * _8597)), (((_8603 * _8411) + _8385) + (_8607 * _8598)), (((_8603 * _8412) + _8389) + (_8607 * _8599))), 0.0f)).x) + -0.5f) * _8383));
                                } else {
                                  _8625 = _8600;
                                }
                                if (and(_8467, (_8398 > 0.0f))) {
                                  _8630 = atan(_8326 / _8318);
                                  _8633 = (_8318 < 0.0f);
                                  _8634 = (_8318 == 0.0f);
                                  _8635 = (_8326 >= 0.0f);
                                  _8636 = (_8326 < 0.0f);
                                  _8658 = (_8625 - (((_8398 * 0.5f) * _8596) * cos(((((_8461 * _8397) - _8466) + select(and(_8634, _8635), 1.5707964f, select(and(_8634, _8636), -1.5707964f, select(and(_8633, _8636), (_8630 + -3.1415927f), select(and(_8633, _8635), (_8630 + 3.1415927f), _8630))))) * max(((float)((uint)((uint)(_8393)))), 1.0f)) + _8400)));
                                } else {
                                  _8658 = _8625;
                                }
                                if (and(_8468, (_8417 > 0.0f))) {
                                  _8666 = max(_8658, ((_8594 * _8417) - _8461));
                                } else {
                                  _8666 = _8658;
                                }
                                _8668 = max(_8380, 0.0001f);
                                _8674 = saturate((((_8379 - (_8595 * _8405)) + _8666) + _8668) / (_8668 * 2.0f));  // [sem: expr_sat]
                                _8679 = 1.0f - ((_8674 * _8674) * (3.0f - (_8674 * 2.0f)));
                                if (!or((_8679 >= 1.0f), or(or((_8058 == 1), (_8388 <= 0.0f)), (_8679 <= 0.0f)))) {
                                  _8688 = _8456 * _8407;
                                  _8692 = max(_8387, 0.0001f);
                                  // [sem: expr_sat]
                                  _8716 = saturate(_8679 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8688 * _8410) + _8384) + (_8692 * _8597)), (((_8688 * _8411) + _8385) + (_8692 * _8598)), (((_8688 * _8412) + _8389) + (_8692 * _8599))), 0.0f)).x) * _8388) * saturate(1.0f - abs((_8679 * 2.0f) + -1.0f))));
                                } else {
                                  _8716 = _8679;  // [sem: expr_sat]
                                }
                                _8721 = (((_8349 * _8378) * _8716) + _8291);
                              }
                            }
                          } else {
                            _8721 = _8291;
                          }
                        } else {
                          _8721 = _8291;
                        }
                      } else {
                        _8721 = _8291;
                      }
                      _8722 = (int)(_8292) + (int)(1);
                      if ((uint)_8722 < (uint)16) {
                        _8291 = _8721;
                        _8292 = _8722;
                        continue;
                      } else {
                        _8725 = _8721;
                      }
                    } else {
                      _8725 = _8291;
                    }
                    break;
                    break;
                  }
                  _8728 = saturate(_8725);  // [sem: _8725_sat]
                } else {
                  _8728 = 0.0f;  // [sem: _8725_sat]
                }
                _8731 = _5897 + -50.0f;
                _8732 = _5895 - _7307;
                _8733 = _8731 - _7308;
                _8737 = sqrt((_8732 * _8732) + (_8733 * _8733));
                _8742 = _7316 - (max(((_8737 * _8737) + -400000.0f), 0.0f) * 1e-06f);
                _8749 = ((sqrt(((_8731 * _8731) + _5981) + _8084) - _7303) - _8742) / _7324;
                if (!or((_8749 < 0.0f), (_8749 > 1.0f))) {
                  _8755 = _cloudBaseDensity;
                  _8761 = _cloudSeed;
                  _8763 = _time.x;
                  _8764 = _cloudFlow;
                  _8765 = _cloudScrollMultiplier;
                  _8769 = (((_8765 * 0.001f) * _8764) * _8763) + _8761;
                  _8770 = _8060 - _8742;
                  _8771 = _8079 * _5895;
                  _8773 = _8079 * _8731;
                  _8774 = (_8770 * _8079) - _8769;
                  _8775 = _cloudScroll.x;
                  _8776 = _cloudScroll.y;
                  _8777 = _8078 * -0.0019999999f;
                  _8778 = _8777 * _8775;
                  _8779 = _8777 * _8776;
                  _8786 = _8079 * _8775;
                  _8787 = _8079 * _8776;
                  _8790 = (_8786 * -0.9863413f) - (_8787 * 0.3600427f);
                  _8793 = (_8786 * 0.3600427f) - (_8787 * 0.9863413f);
                  _8807 = 1.0f - sqrt(saturate((1.0f - _8749) * 1.4285715f));
                  _8809 = saturate(_8749 * 10.0f);  // [sem: expr_sat]
                  _8813 = max((_8807 * 0.5f), ((_8807 * _8807) * _8807));
                  _8814 = _8081 + 1.0f;
                  _8816 = (_8054.x + -1.55f) + (saturate((_8755 * 0.5f) + 0.175f) * 3.0f);
                  _8826 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8771 * 0.7f) + 0.37f) + _8790), (_8774 + 0.29f), (((_8773 * 0.7f) + 0.71f) + _8793)), 0.0f)).x) + -0.5f) + (_8816 / _8814)) * ((_8080 * 12.857142f) + 1.2857143f)) - _8813) * _8809;
                  _8833 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_8778 + _8771), _8774, (_8779 + _8773)), 0.0f)).x) + -0.5f) * _8814) + _8816) - _8813) * _8809;
                  if (!and((_8826 <= 0.0f), (_8833 <= 0.0f))) {
                    _8838 = _8076 * _5895;
                    _8840 = _8076 * _8731;
                    _8841 = _8076 / _8079;
                    _8846 = (_8770 * _8076) - (_8841 * _8769);
                    _8855 = saturate(max((_8737 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                    _8857 = 1.884f - (_8855 * 1.413f);
                    _8858 = _8857 * _8076;
                    _8859 = _8858 * _5895;
                    _8861 = _8858 * _8731;
                    _8865 = -1.2355001f - (_8855 * 0.7065f);
                    _8866 = _8786 * _8865;
                    _8867 = _8787 * _8865;
                    _8875 = (_8858 * _8770) - ((_8769 * 4.355f) * _8841);
                    _8882 = (saturate(_8749 * 4.0f) * 0.8f) + 0.2f;
                    _8883 = _8790 * 1.4285715f;
                    _8884 = _8793 * 1.4285715f;
                    [branch]
                    if (_8826 > 0.0f) {
                      _8907 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_8841 * _8883) + _8838), _8846, ((_8841 * _8884) + _8840)), 0.0f)).x)) * _8882) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8866 + (_8857 * _8883)) * _8841) + _8859), _8875, (((_8867 + (_8857 * _8884)) * _8841) + _8861)), 0.0f)).x));
                    } else {
                      _8907 = 0.0f;
                    }
                    _8910 = ((_8855 * 0.4f) + 0.1f) * _8077;
                    _8911 = _8907 * _8910;
                    _8918 = ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8866 + (_8857 * _8778)) * _8841) + _8859), _8875, (((_8867 + (_8857 * _8779)) * _8841) + _8861)), 0.0f)).x) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_8841 * _8778) + _8838), _8846, ((_8841 * _8779) + _8840)), 0.0f)).x))) * _8910) * _8882;
                    _8929 = ((1.0f - ((1.0f - saturate((_8833 - _8918) / (1.0f - _8918))) * (1.0f - saturate((_8826 - _8911) / (1.0f - _8911))))) * _8073);
                  } else {
                    _8929 = 0.0f;
                  }
                } else {
                  _8929 = 0.0f;
                }
                if (_8272) {
                  _8931 = _cloudNear;
                  _8939 = saturate(((_8737 * (1.0f - _8931)) / max(1e-05f, _8271)) + _8931);  // [sem: expr_sat]
                } else {
                  _8939 = 1.0f;  // [sem: expr_sat]
                }
                if (!_8286) {
                  _8943 = ((_8041 & 32) != 0);
                  _8945 = 0.0f;
                  _8946 = 0;
                  while(true) {
                    if ((uint)_8946 < (uint)_8284) {
                      if (!((uint)(_8946 & 16) > (uint)15)) {
                        _8954 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8946]._relativeWorldToLocal)[0].x;
                        _8955 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8946]._relativeWorldToLocal)[1].x;
                        _8956 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8946]._relativeWorldToLocal)[2].x;
                        _8958 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8946]._relativeWorldToLocal)[0].y;
                        _8959 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8946]._relativeWorldToLocal)[1].y;
                        _8960 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8946]._relativeWorldToLocal)[2].y;
                        _8962 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8946]._relativeWorldToLocal)[0].z;
                        _8963 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8946]._relativeWorldToLocal)[1].z;
                        _8964 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8946]._relativeWorldToLocal)[2].z;
                        _8966 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8946]._relativeWorldToLocal)[0].w;
                        _8967 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8946]._relativeWorldToLocal)[1].w;
                        _8968 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8946]._relativeWorldToLocal)[2].w;
                        _8972 = mad(_8962, _8731, mad(_8958, _8060, (_8954 * _5895))) + _8966;
                        _8976 = mad(_8963, _8731, mad(_8959, _8060, (_8955 * _5895))) + _8967;
                        _8980 = mad(_8964, _8731, mad(_8960, _8060, (_8956 * _5895))) + _8968;
                        _8982 = abs(_8976);
                        _8988 = max((abs(_8972) + -0.5f), max((_8982 + -0.5f), (abs(_8980) + -0.5f)));
                        if (!(_8988 >= 0.0f)) {
                          _8992 = __3__37__0__0__g_cloudDensityVolumes[_8946]._shapeParameter.y;
                          _8995 = max((saturate(_8992) * 0.5f), 0.0001f);
                          _8998 = saturate((_8995 + _8988) / _8995);  // [sem: expr_sat]
                          _9003 = 1.0f - ((_8998 * _8998) * (3.0f - (_8998 * 2.0f)));
                          if (!(_9003 <= 0.0f)) {
                            bool __defer_9005_9031 = false;
                            if (!(_8943) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_8972 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_8976 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_8980 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_8946)) << 3))), 0))).x) > 0.5f)) {
                              __defer_9005_9031 = true;
                            } else {
                              _9375 = _8945;
                            }
                            if (__defer_9005_9031) {
                              _9032 = __3__37__0__0__g_cloudDensityVolumes[_8946]._shapeParameter.x;
                              _9033 = __3__37__0__0__g_cloudDensityVolumes[_8946]._shapeParameter.z;
                              _9034 = __3__37__0__0__g_cloudDensityVolumes[_8946]._shapeParameter.w;
                              _9036 = __3__37__0__0__g_cloudDensityVolumes[_8946]._macroNoiseParameter.x;
                              _9037 = __3__37__0__0__g_cloudDensityVolumes[_8946]._macroNoiseParameter.y;
                              _9038 = __3__37__0__0__g_cloudDensityVolumes[_8946]._macroNoiseParameter.z;
                              _9039 = __3__37__0__0__g_cloudDensityVolumes[_8946]._macroNoiseParameter.w;
                              _9041 = __3__37__0__0__g_cloudDensityVolumes[_8946]._detailNoiseParameter.x;
                              _9042 = __3__37__0__0__g_cloudDensityVolumes[_8946]._detailNoiseParameter.y;
                              _9043 = __3__37__0__0__g_cloudDensityVolumes[_8946]._detailNoiseParameter.z;
                              _9044 = __3__37__0__0__g_cloudDensityVolumes[_8946]._detailNoiseParameter.w;
                              _9046 = __3__37__0__0__g_cloudDensityVolumes[_8946]._modeParameter.x;
                              _9047 = __3__37__0__0__g_cloudDensityVolumes[_8946]._modeParameter.y;
                              _9049 = __3__37__0__0__g_cloudDensityVolumes[_8946]._vortexParameter.x;
                              _9050 = __3__37__0__0__g_cloudDensityVolumes[_8946]._vortexParameter.y;
                              _9051 = __3__37__0__0__g_cloudDensityVolumes[_8946]._vortexParameter.z;
                              _9052 = __3__37__0__0__g_cloudDensityVolumes[_8946]._vortexParameter.w;
                              _9054 = __3__37__0__0__g_cloudDensityVolumes[_8946]._spiralParameter.x;
                              _9055 = __3__37__0__0__g_cloudDensityVolumes[_8946]._spiralParameter.y;
                              _9056 = __3__37__0__0__g_cloudDensityVolumes[_8946]._spiralParameter.z;
                              _9057 = __3__37__0__0__g_cloudDensityVolumes[_8946]._spiralParameter.w;
                              _9059 = __3__37__0__0__g_cloudDensityVolumes[_8946]._animationParameter.x;
                              _9060 = __3__37__0__0__g_cloudDensityVolumes[_8946]._animationParameter.y;
                              _9061 = __3__37__0__0__g_cloudDensityVolumes[_8946]._animationParameter.z;
                              _9062 = __3__37__0__0__g_cloudDensityVolumes[_8946]._animationParameter.w;
                              _9064 = __3__37__0__0__g_cloudDensityVolumes[_8946]._flowParameter.x;
                              _9065 = __3__37__0__0__g_cloudDensityVolumes[_8946]._flowParameter.y;
                              _9066 = __3__37__0__0__g_cloudDensityVolumes[_8946]._flowParameter.z;
                              _9068 = __3__37__0__0__g_cloudDensityVolumes[_8946]._tornadoParameter.x;
                              _9069 = __3__37__0__0__g_cloudDensityVolumes[_8946]._tornadoParameter.y;
                              _9070 = __3__37__0__0__g_cloudDensityVolumes[_8946]._tornadoParameter.z;
                              _9071 = __3__37__0__0__g_cloudDensityVolumes[_8946]._tornadoParameter.w;
                              bool __defer_9031_9108 = false;
                              if (_8943) {
                                __defer_9031_9108 = true;
                              } else {
                                _9077 = (max(_9037, 0.0f) * 0.5f) + (max(_9034, 0.0001f) - _9033);
                                if (_9046 == 1) {
                                  _9099 = (((_9077 + 1.001f) + max(_9059, 0.0f)) + (max(_9052, 0.0f) * 0.5f));
                                  _9100 = (1.0f / max(max(_9055, _9056), 0.0001f));
                                } else {
                                  if (_9046 == 2) {
                                    _9099 = ((_9077 + 0.001f) + max(max(_9068, _9069), 0.0001f));
                                    _9100 = 0.0f;
                                  } else {
                                    _9099 = (_9077 + 1.001f);
                                    _9100 = 1.0f;
                                  }
                                }
                                _9101 = _9099 * 0.5f;
                                _9102 = _9100 * _8976;
                                if (_9101 > 0.0f) {
                                  if (dot(float3(_8972, _9102, _8980), float3(_8972, _9102, _8980)) < (_9101 * _9101)) {
                                    __defer_9031_9108 = true;
                                  } else {
                                    _9375 = _8945;
                                  }
                                } else {
                                  _9375 = _8945;
                                }
                              }
                              if (__defer_9031_9108) {
                                _9110 = _time.x;
                                _9115 = sqrt((_8980 * _8980) + (_8972 * _8972)) * 2.0f;
                                _9119 = saturate(1.0f - (_9115 / max(_9050, 0.0001f)));  // [sem: expr_sat]
                                _9120 = _9110 * _9062;
                                _9121 = (_9046 == 1);
                                _9122 = (_9046 == 2);
                                bool __defer_9108_9232 = false;
                                bool __defer_9108_9221 = false;
                                if (_9121) {
                                  _9199 = exp2(log2(_9119) * max(_9057, 0.0001f));
                                  _9201 = max(_9056, 0.0001f);
                                  _9205 = _8976 / (((max(_9055, 0.0001f) - _9201) * _9199) + _9201);
                                  _9212 = (((_9119 * _9119) * _9049) * ((_9115 * _9051) + _8976)) - (_9119 * _9120);
                                  _9213 = sin(_9212);
                                  _9214 = cos(_9212);
                                  _9217 = (_9214 * _8972) - (_9213 * _8980);
                                  _9220 = (_9214 * _8980) + (_9213 * _8972);
                                  if (_9122) {
                                    _9222 = 0.0f;
                                    _9223 = 1.0f;
                                    _9224 = _9199;
                                    _9225 = _9119;
                                    _9226 = _9217;
                                    _9227 = _9205;
                                    _9228 = _9220;
                                    __defer_9108_9221 = true;
                                  } else {
                                    _9233 = _9199;
                                    _9234 = _9217;
                                    _9235 = _9205;
                                    _9236 = _9220;
                                    __defer_9108_9232 = true;
                                  }
                                } else {
                                  if (_9122) {
                                    _9126 = saturate(_8976 + 0.5f);  // [sem: expr_sat]
                                    _9132 = max(_9068, 0.0001f);
                                    _9135 = ((max(_9069, 0.0001f) - _9132) * exp2(log2(_9126) * max(_9070, 0.0001f))) + _9132;
                                    _9137 = atan(_8980 / _8972);
                                    _9140 = (_8972 < 0.0f);
                                    _9141 = (_8972 == 0.0f);
                                    _9142 = (_8980 >= 0.0f);
                                    _9143 = (_8980 < 0.0f);
                                    _9153 = max(((float)((uint)((uint)(_9047)))), 1.0f);
                                    _9154 = _9126 * _9051;
                                    _9165 = _9135 * _9044;
                                    _9167 = max((_9135 - _9165), 0.0f);
                                    _9168 = _9115 - _9167;
                                    _9169 = _9167 * (acos(min(max(cos(((((_9154 * -6.2831855f) - _9120) + select(and(_9141, _9142), 1.5707964f, select(and(_9141, _9143), -1.5707964f, select(and(_9140, _9143), (_9137 + -3.1415927f), select(and(_9140, _9142), (_9137 + 3.1415927f), _9137))))) * _9153) + _9054), -1.0f), 1.0f)) / _9153);
                                    _9174 = _9115 - _9135;
                                    _9183 = saturate(1.0f - (_9115 / _9135));  // [sem: expr_sat]
                                    _9186 = ((_9183 + _9154) * _9049) - _9120;
                                    _9187 = sin(_9186);
                                    _9188 = cos(_9186);
                                    _9222 = ((saturate(_9052) * (((-0.0f - _9174) - _9165) + sqrt((_9168 * _9168) + (_9169 * _9169)))) + _9174);
                                    _9223 = _9135;
                                    _9224 = 0.0f;
                                    _9225 = _9183;
                                    _9226 = ((_9188 * _8972) - (_9187 * _8980));
                                    _9227 = _8976;
                                    _9228 = ((_9188 * _8980) + (_9187 * _8972));
                                    __defer_9108_9221 = true;
                                  } else {
                                    _9233 = 0.0f;
                                    _9234 = _8972;
                                    _9235 = _8976;
                                    _9236 = _8980;
                                    __defer_9108_9232 = true;
                                  }
                                }
                                if (__defer_9108_9221) {
                                  _9248 = _9223;
                                  _9249 = _9224;
                                  _9250 = _9225;
                                  _9251 = _9226;
                                  _9252 = _9227;
                                  _9253 = _9228;
                                  _9254 = max(_9222, ((_8982 * 2.0f) + -1.0f));
                                }
                                if (__defer_9108_9232) {
                                  _9237 = _9234 * 2.0f;
                                  _9238 = _9235 * 2.0f;
                                  _9239 = _9236 * 2.0f;
                                  _9248 = 1.0f;
                                  _9249 = _9233;
                                  _9250 = _9119;
                                  _9251 = _9234;
                                  _9252 = _9235;
                                  _9253 = _9236;
                                  _9254 = (sqrt(((_9238 * _9238) + (_9237 * _9237)) + (_9239 * _9239)) + -1.0f);
                                }
                                if (_9037 > 0.0f) {
                                  _9257 = _9110 * _9060;
                                  _9261 = max(_9036, 0.0001f);
                                  _9279 = (_9254 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_9257 * _9064) + _9038) + (_9261 * _9251)), (((_9257 * _9065) + _9039) + (_9261 * _9252)), (((_9257 * _9066) + _9043) + (_9261 * _9253))), 0.0f)).x) + -0.5f) * _9037));
                                } else {
                                  _9279 = _9254;
                                }
                                if (and(_9121, (_9052 > 0.0f))) {
                                  _9284 = atan(_8980 / _8972);
                                  _9287 = (_8972 < 0.0f);
                                  _9288 = (_8972 == 0.0f);
                                  _9289 = (_8980 >= 0.0f);
                                  _9290 = (_8980 < 0.0f);
                                  _9312 = (_9279 - (((_9052 * 0.5f) * _9250) * cos(((((_9115 * _9051) - _9120) + select(and(_9288, _9289), 1.5707964f, select(and(_9288, _9290), -1.5707964f, select(and(_9287, _9290), (_9284 + -3.1415927f), select(and(_9287, _9289), (_9284 + 3.1415927f), _9284))))) * max(((float)((uint)((uint)(_9047)))), 1.0f)) + _9054)));
                                } else {
                                  _9312 = _9279;
                                }
                                if (and(_9122, (_9071 > 0.0f))) {
                                  _9320 = max(_9312, ((_9248 * _9071) - _9115));
                                } else {
                                  _9320 = _9312;
                                }
                                _9322 = max(_9034, 0.0001f);
                                _9328 = saturate((((_9033 - (_9249 * _9059)) + _9320) + _9322) / (_9322 * 2.0f));  // [sem: expr_sat]
                                _9333 = 1.0f - ((_9328 * _9328) * (3.0f - (_9328 * 2.0f)));
                                if (!or((_9333 >= 1.0f), or(or((_8058 == 1), (_9042 <= 0.0f)), (_9333 <= 0.0f)))) {
                                  _9342 = _9110 * _9061;
                                  _9346 = max(_9041, 0.0001f);
                                  // [sem: expr_sat]
                                  _9370 = saturate(_9333 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_9342 * _9064) + _9038) + (_9346 * _9251)), (((_9342 * _9065) + _9039) + (_9346 * _9252)), (((_9342 * _9066) + _9043) + (_9346 * _9253))), 0.0f)).x) * _9042) * saturate(1.0f - abs((_9333 * 2.0f) + -1.0f))));
                                } else {
                                  _9370 = _9333;  // [sem: expr_sat]
                                }
                                _9375 = (((_9003 * _9032) * _9370) + _8945);
                              }
                            }
                          } else {
                            _9375 = _8945;
                          }
                        } else {
                          _9375 = _8945;
                        }
                      } else {
                        _9375 = _8945;
                      }
                      _9376 = (int)(_8946) + (int)(1);
                      if ((uint)_9376 < (uint)16) {
                        _8945 = _9375;
                        _8946 = _9376;
                        continue;
                      } else {
                        _9379 = _9375;
                      }
                    } else {
                      _9379 = _8945;
                    }
                    break;
                    break;
                  }
                  _9382 = saturate(_9379);  // [sem: _9379_sat]
                } else {
                  _9382 = 0.0f;  // [sem: _9379_sat]
                }
                _9389 = max(_6925, (_8037 * _8035));
                _9390 = ((_8037 * 20.0f) * (saturate(_9382 + (_8939 * _8929)) + saturate(_8728 + (_8282 * _8270))));
              } else {
                _6946 = 0.0f;
                _6947 = 0.0f;
                _6948 = 0;
                while(true) {
                  if ((uint)_6948 < (uint)_6346) {
                    if (!((((int)((uint)(1) << _6948)) & _515) == 0)) {
                      _6957 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6948]._relativeWorldToLocal)[0].x;
                      _6958 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6948]._relativeWorldToLocal)[1].x;
                      _6959 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6948]._relativeWorldToLocal)[2].x;
                      _6961 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6948]._relativeWorldToLocal)[0].y;
                      _6962 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6948]._relativeWorldToLocal)[1].y;
                      _6963 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6948]._relativeWorldToLocal)[2].y;
                      _6965 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6948]._relativeWorldToLocal)[0].z;
                      _6966 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6948]._relativeWorldToLocal)[1].z;
                      _6967 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6948]._relativeWorldToLocal)[2].z;
                      _6969 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6948]._relativeWorldToLocal)[0].w;
                      _6970 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6948]._relativeWorldToLocal)[1].w;
                      _6971 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6948]._relativeWorldToLocal)[2].w;
                      _6975 = mad(_6965, _5897, mad(_6961, _5896, (_6957 * _5895))) + _6969;
                      _6979 = mad(_6966, _5897, mad(_6962, _5896, (_6958 * _5895))) + _6970;
                      _6983 = mad(_6967, _5897, mad(_6963, _5896, (_6959 * _5895))) + _6971;
                      if (!or(or((abs(_6975) >= 0.5f), (abs(_6979) >= 0.5f)), (abs(_6983) >= 0.5f))) {
                        // [sem: _3__36__0__0__g_texCloudDensityVolumeShadow_sampleLod]
                        _7007 = __3__36__0__0__g_texCloudDensityVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(min(max((_6975 + 0.5f), 0.03125f), 0.96875f), min(max((_6979 + 0.5f), 0.03125f), 0.96875f), ((min(max((_6983 + 0.5f), 0.03125f), 0.96875f) + ((float)((uint)((uint)(_6948))))) * 0.0625f)), 0.0f);
                        _7013 = max(_6946, _7007.x);
                        _7014 = max(_6947, _7007.y);
                      } else {
                        _7013 = _6946;
                        _7014 = _6947;
                      }
                    } else {
                      _7013 = _6946;
                      _7014 = _6947;
                    }
                    _7015 = (int)(_6948) + (int)(1);
                    if ((uint)_7015 < (uint)16) {
                      _6946 = _7013;
                      _6947 = _7014;
                      _6948 = _7015;
                      continue;
                    } else {
                      _7018 = _7013;
                      _7019 = _7014;
                    }
                  } else {
                    _7018 = _6946;
                    _7019 = _6947;
                  }
                  break;
                  break;
                }
                _7028 = max(_6906, 1e-20f);
                _9389 = max(_6925, ((log2(max((1.0f - _7018), 0.0019607844f)) * -1.3862944f) / _7028));
                _9390 = ((log2(max((1.0f - _7019), 0.0019607844f)) * -1.3862944f) / _7028);
              }
            } else {
              _9389 = _6925;
              _9390 = _6929;
            }
          }
          _9391 = dot(float3(_5987, _5988, _5989), float3(_6106, _6107, _6108));
          _9392 = _atmosphereThickness;
          _9395 = min(max(_6109, 16.0f), (_9392 + -16.0f));
          _9403 = max(_9395, 0.0f);
          _9405 = _earthRadius;
          _9412 = (-0.0f - sqrt(((_9405 * 2.0f) + _9403) * _9403)) / (_9405 + _9403);
          if (_9391 > _9412) {
            _9435 = ((exp2(log2(saturate((_9391 - _9412) / (1.0f - _9412))) * 0.2f) * 0.4921875f) + 0.50390625f);
          } else {
            _9435 = ((exp2(log2(saturate((_9412 - _9391) / (_9412 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          }
          _9437 = (exp2(log2(saturate((_9395 + -16.0f) / (_9392 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f;
          // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
          _9440 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_9437, _9435), 0.0f);
          _9443 = dot(float3(_5987, _5988, _5989), float3(_6102, _6103, _6104));
          if (_9443 > _9412) {
            _9466 = ((exp2(log2(saturate((_9443 - _9412) / (1.0f - _9412))) * 0.2f) * 0.4921875f) + 0.50390625f);
          } else {
            _9466 = ((exp2(log2(saturate((_9412 - _9443) / (_9412 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          }
          // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
          _9467 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_9437, _9466), 0.0f);
          _9471 = _volumeFogScatterColor.x;
          _9472 = _volumeFogScatterColor.y;
          _9473 = _volumeFogScatterColor.z;
          if (_5979 > 1e-06f) {
            _9479 = (_5979 / max(_5979, 1e-06f));
          } else {
            _9479 = 1.0f;
          }
          _9488 = ((_6119 + _5841) * 12.5f) + _5837;
          _9489 = ((_6120 + _5842) * 12.5f) + _5838;
          _9490 = ((_5979 + _5843) * 12.5f) + _5855;
          _9491 = ((_6855 + _5844) * 12.5f) + _5840;
          _9492 = _9491 + _9490;
          _9493 = _9440.x + _9488;
          _9497 = _rayleighScatteringColor;
          _9500 = (float)((uint)((uint)(((uint)((uint)(_9497)) >> 16) & 255)));
          _9503 = (float)((uint)((uint)(((uint)((uint)(_9497)) >> 8) & 255)));
          _9505 = (float)((uint)((uint)(_9497 & 255)));
          _9509 = _mieAerosolDensity;
          _9510 = _mieAerosolAbsorption;
          _9512 = _9509 * 2e-05f;
          _9513 = _9512 * (_9510 + 1.0f);
          _9516 = _ozoneRatio;
          _9521 = _cloudScatteringCoefficient;
          _9522 = _distanceScale;
          _9523 = _9521 / _9522;
          _9524 = _9523 * (_9389 + _9492);
          // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
          // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
          _9525 = (_9500 * 1.9607843e-07f) + (_9516 * SKY_OZONE_1);
          _9527 = _9524 + (_9513 * (_9440.y + _9489));
          _9529 = (_9503 * 1.9607843e-07f) + (_9516 * SKY_OZONE_2);
          _9532 = (_9505 * 1.9607843e-07f) + (_9516 * SKY_OZONE_3);
          // RenoDX: <<< [Patch: SkySpectralOzone]
          _9538 = exp2(((_9525 * _9493) + _9527) * -1.442695f);
          _9539 = exp2(((_9529 * _9493) + _9527) * -1.442695f);
          _9540 = exp2(((_9532 * _9493) + _9527) * -1.442695f);
          // RenoDX: >>> [Patch: DawnDuskCloudReddening] [Version: 1.13.00]
          // Description: Attenuates only the exact green and blue members of this native RGB transmittance triplet using the path-specific cloud optical depth; red is unchanged and the helper returns identity unless all feature gates are active.
          float _rndx_cloud_red_6_9540 = CloudReddeningFactor((_9389 + _9492), _dawnDuskFactor, false);
          _9539 *= _rndx_cloud_red_6_9540;
          _9540 *= _rndx_cloud_red_6_9540;
          // RenoDX: <<< [Patch: DawnDuskCloudReddening]
          _9553 = ((_9539 * 0.33951f) + (_9538 * 0.61312f)) + (_9540 * 0.04737f);
          _9554 = ((_9539 * 0.91636f) + (_9538 * 0.0702f)) + (_9540 * 0.01345f);
          _9555 = ((_9539 * 0.10958f) + (_9538 * 0.02062f)) + (_9540 * 0.8698f);
          _9556 = _9553 * _6120;
          _9557 = _9554 * _6120;
          _9558 = _9555 * _6120;
          _9559 = _9523 * _9522;
          _9566 = exp2(log2(1.0f - exp2((_9559 * -14.42695f) * _5979)) * 1.25f);
          _9570 = 1.0f - exp2((_9559 * -288.539f) * _6855);
          _9571 = _9570 * _6855;
          _9575 = _230 * 0.059683103f;
          _9579 = _miePhaseConst;
          _9580 = _9579 * _9579;
          _9586 = _9580 + 1.0f;
          _9593 = (((1.0f - _9580) * 3.0f) / ((_9580 + 2.0f) * 2.0f)) * 0.07957747f;
          _9595 = _mieScatterColor.x;
          _9596 = _mieScatterColor.y;
          _9597 = _mieScatterColor.z;
          // RenoDX: >>> [Patch: DawnDuskImprovements] [Version: 1.13.00]
          // Description: Companion copies of the sun Henyey-Greenstein phase terms computed with the
          //              dawn/dusk-boosted g (see the [Patch: DawnDuskImprovements] setup block near
          //              the top of main): the sun in-scatter path consumes the boosted phase for a
          //              stronger forward-scatter lobe around the low sun, while the moon HG (_9765)
          //              keeps the vanilla _9586/_9593. When Dawn/Dusk Improvements is Off (or the
          //              sun is outside the dawn/dusk window) _boostedMieG equals the vanilla
          //              _miePhaseConst, so the boosted result is bit-identical to the vanilla term
          //              it mirrors.
          // [DAWN_DUSK] Sun HG uses boosted g - moon HG (_9765) still uses vanilla _9586/_9593
          [branch]
          if (DAWN_DUSK_IMPROVEMENTS == 1.f) {
            float _9580b = _boostedMieG * _boostedMieG;
            float _9586b = _9580b + 1.0f;
            float _9593b = (((1.0f - _9580b) * 3.0f) / ((_9580b + 2.0f) * 2.0f)) * 0.07957746833562851f;
            _9599 = (_9593b * _9512) * (_230 / exp2(log2(_9586b - (_boostedMieG * _232)) * 1.5f));
          } else {
            _9599 = (_9593 * _9512) * (_230 / exp2(log2(_9586 - (_9579 * _232)) * 1.5f));
          }
          // RenoDX: <<< [Patch: DawnDuskImprovements]
          _9608 = _9566 * ((_240 * 64.0f) * _5979);
          _9615 = _258 * 2.0f;
          _9616 = (_9571 * _9553) * _9471;
          _9618 = (_9571 * _9554) * _9472;
          _9620 = (_9571 * _9555) * _9473;
          _9628 = _9509 * 0.00049999997f;
          _9632 = _258 * 50.0f;
          _9640 = _precomputedAmbients[48].x;
          _9641 = _precomputedAmbients[48].y;
          _9642 = _precomputedAmbients[48].z;
          _9653 = (_9523 * (_9390 + _9492)) + (_9513 * _9489);
          _9662 = exp2(((_9525 * _9488) + _9653) * -1.442695f);
          _9663 = exp2(((_9529 * _9488) + _9653) * -1.442695f);
          _9664 = exp2(((_9532 * _9488) + _9653) * -1.442695f);
          // RenoDX: >>> [Patch: DawnDuskCloudReddening] [Version: 1.13.00]
          // Description: Attenuates only the exact green and blue members of this native RGB transmittance triplet using the path-specific cloud optical depth; red is unchanged and the helper returns identity unless all feature gates are active.
          float _rndx_cloud_red_7_9664 = CloudReddeningFactor((_9390 + _9492), _dawnDuskFactor, false);
          _9663 *= _rndx_cloud_red_7_9664;
          _9664 *= _rndx_cloud_red_7_9664;
          // RenoDX: <<< [Patch: DawnDuskCloudReddening]
          _9677 = ((_9663 * 0.33951f) + (_9662 * 0.61312f)) + (_9664 * 0.04737f);
          _9678 = ((_9663 * 0.91636f) + (_9662 * 0.0702f)) + (_9664 * 0.01345f);
          _9679 = ((_9663 * 0.10958f) + (_9662 * 0.02062f)) + (_9664 * 0.8698f);
          _9683 = _6120 * _9512;
          _9688 = _9523 * (_6855 + _5979);
          _9693 = _9677 * ((_9595 * _9683) + (_9688 * _9479));
          _9699 = _6119 * 4.901961e-06f;
          _9700 = _9699 * _9500;
          _9704 = _9678 * ((_9596 * _9683) + (_9688 * _9479));
          _9710 = _9699 * _9503;
          _9714 = _9679 * ((_9597 * _9683) + (_9688 * _9479));
          _9720 = _9699 * _9505;
          _9723 = _9467.x + _9488;
          _9727 = _9524 + (_9513 * (_9467.y + _9489));
          _9736 = exp2(((_9525 * _9723) + _9727) * -1.442695f);
          _9737 = exp2(((_9529 * _9723) + _9727) * -1.442695f);
          _9738 = exp2(((_9532 * _9723) + _9727) * -1.442695f);
          // RenoDX: >>> [Patch: DawnDuskCloudReddening] [Version: 1.13.00]
          // Description: Attenuates only the exact green and blue members of this native RGB transmittance triplet using the path-specific cloud optical depth; red is unchanged and the helper returns identity unless all feature gates are active.
          float _rndx_cloud_red_8_9738 = CloudReddeningFactor((_9389 + _9492), _dawnDuskFactor, false);
          _9737 *= _rndx_cloud_red_8_9738;
          _9738 *= _rndx_cloud_red_8_9738;
          // RenoDX: <<< [Patch: DawnDuskCloudReddening]
          _9751 = ((_9737 * 0.33951f) + (_9736 * 0.61312f)) + (_9738 * 0.04737f);
          _9752 = ((_9737 * 0.91636f) + (_9736 * 0.0702f)) + (_9738 * 0.01345f);
          _9753 = ((_9737 * 0.10958f) + (_9736 * 0.02062f)) + (_9738 * 0.8698f);
          _9754 = _284 * 0.059683103f;
          _9765 = (_9683 * _9593) * (_284 / exp2(log2(_9586 - (_9579 * _285)) * 1.5f));
          _9771 = _9566 * ((_292 * 64.0f) * _5979);
          _9777 = ((_300 * 2.0f) * _6855) * _9570;
          // RenoDX: >>> [Patch: SkySpectralRayleigh] [Version: 1.16.00]
          // Description: Converts the Rayleigh in-scatter of this region's ray-march step with the
          //              spectral matrix instead of the vanilla RGB matrix, for the moon cluster
          //              (_9821/_9822/_9823) and the sun cluster (_9824/_9825/_9826) alike. In each
          //              cluster the Rayleigh sub-term is the one carrying a beta channel: the
          //              density carrier _9699 times the packed beta _9500/_9503/_9505, applied to
          //              a body+view transmittance times the body's Rayleigh phase (_9754 moon,
          //              _9575 sun) plus a view-only transmittance times that body's multi-scatter
          //              gather (_6098..5846 moon, _6095..5843 sun). Both halves are per-wavelength
          //              radiance, so each becomes a SKY_RAY_INSCATTER over the raw transmittance
          //              triple with the carrier passed through as the phase argument, which keeps
          //              the native scale exactly. The gather scalar stays factored onto the output
          //              row, matching the shipped pattern. Every other sub-term here is volume
          //              fog, cloud or Mie and carries no beta, so it keeps the vanilla matrix, and
          //              each disabled branch is the complete native expression.
          _9821 = (((SKY_SCATTERING ? (SKY_RAY_INSCATTER(0, _9736, _9737, _9738, _9500, _9503, _9505, _9754 * _9699) + (_6098 * SKY_RAY_INSCATTER(0, _9662, _9663, _9664, _9500, _9503, _9505, _9699))) : (_9700 * ((_9751 * _9754) + (_9677 * _6098)))) + _5831) + (((((_9765 * _9595) + ((_9777 + (_9771 * _9479)) * _9523)) * _9751) + (_9693 * _6098)) * 25.0f));
          _9822 = (((SKY_SCATTERING ? (SKY_RAY_INSCATTER(1, _9736, _9737, _9738, _9500, _9503, _9505, _9754 * _9699) + (_6099 * SKY_RAY_INSCATTER(1, _9662, _9663, _9664, _9500, _9503, _9505, _9699))) : (_9710 * ((_9752 * _9754) + (_9678 * _6099)))) + _5832) + (((((_9765 * _9596) + ((_9777 + (_9771 * _9479)) * _9523)) * _9752) + (_9704 * _6099)) * 25.0f));
          _9823 = (((SKY_SCATTERING ? (SKY_RAY_INSCATTER(2, _9736, _9737, _9738, _9500, _9503, _9505, _9754 * _9699) + (_6100 * SKY_RAY_INSCATTER(2, _9662, _9663, _9664, _9500, _9503, _9505, _9699))) : (_9720 * ((_9753 * _9754) + (_9679 * _6100)))) + _5833) + (((((_9765 * _9597) + ((_9777 + (_9771 * _9479)) * _9523)) * _9753) + (_9714 * _6100)) * 25.0f));
          _9824 = (((_9640 * ((_9556 * _9628) + (_9616 * _9632))) + _5834) + (((SKY_SCATTERING ? ((_6095 * SKY_RAY_INSCATTER(0, _9662, _9663, _9664, _9500, _9503, _9505, _9699)) + SKY_RAY_INSCATTER(0, _9538, _9539, _9540, _9500, _9503, _9505, _9575 * _9699)) : (_9700 * ((_9677 * _6095) + (_9553 * _9575)))) + (((((_9599 * _9556) * _9595) + ((((_9608 * _9479) * _9553) + (_9616 * _9615)) * _9523)) + (_9693 * _6095)) * 25.0f)) * _215));
          _9825 = (((_9641 * ((_9557 * _9628) + (_9618 * _9632))) + _5835) + (((SKY_SCATTERING ? ((_6096 * SKY_RAY_INSCATTER(1, _9662, _9663, _9664, _9500, _9503, _9505, _9699)) + SKY_RAY_INSCATTER(1, _9538, _9539, _9540, _9500, _9503, _9505, _9575 * _9699)) : (_9710 * ((_9678 * _6096) + (_9554 * _9575)))) + (((((_9599 * _9557) * _9596) + ((((_9608 * _9479) * _9554) + (_9618 * _9615)) * _9523)) + (_9704 * _6096)) * 25.0f)) * _215));
          _9826 = (((_9642 * ((_9558 * _9628) + (_9620 * _9632))) + _5836) + (((SKY_SCATTERING ? ((_6097 * SKY_RAY_INSCATTER(2, _9662, _9663, _9664, _9500, _9503, _9505, _9699)) + SKY_RAY_INSCATTER(2, _9538, _9539, _9540, _9500, _9503, _9505, _9575 * _9699)) : (_9720 * ((_9679 * _6097) + (_9555 * _9575)))) + (((((_9599 * _9558) * _9597) + ((((_9608 * _9479) * _9555) + (_9620 * _9615)) * _9523)) + (_9714 * _6097)) * 25.0f)) * _215));
          // RenoDX: <<< [Patch: SkySpectralRayleigh]
          _9827 = _9488;
          _9828 = _9489;
          _9829 = _9490;
          _9830 = _9491;
          _9831 = _699;
          _9832 = _700;
          _9833 = _701;
          _9834 = _687;
        } else {
          _9821 = _5831;
          _9822 = _5832;
          _9823 = _5833;
          _9824 = _5834;
          _9825 = _5835;
          _9826 = _5836;
          _9827 = _5837;
          _9828 = _5838;
          _9829 = _5855;
          _9830 = _5840;
          _9831 = _699;
          _9832 = _700;
          _9833 = _701;
          _9834 = _687;
        }
        __defer_271_9820 = true;
      } else {
        _9836 = _687;
        _9837 = _699;
        _9838 = _700;
        _9839 = _701;
        _9840 = _5837;
        _9841 = _5838;
        _9842 = _5855;
        _9843 = _5840;
        _9844 = _5834;
        _9845 = _5835;
        _9846 = _5836;
        _9847 = _5831;
        _9848 = _5832;
        _9849 = _5833;
        __defer_271_9835 = true;
      }
    } else {
      _9821 = 0.0f;
      _9822 = 0.0f;
      _9823 = 0.0f;
      _9824 = 0.0f;
      _9825 = 0.0f;
      _9826 = 0.0f;
      _9827 = 0.0f;
      _9828 = 0.0f;
      _9829 = 0.0f;
      _9830 = 0.0f;
      _9831 = _155;
      _9832 = _156;
      _9833 = _157;
      _9834 = 0.0f;
      __defer_271_9820 = true;
    }
    if (__defer_271_9820) {
      if (!_148) {
        _9836 = _9834;
        _9837 = _9831;
        _9838 = _9832;
        _9839 = _9833;
        _9840 = _9827;
        _9841 = _9828;
        _9842 = _9829;
        _9843 = _9830;
        _9844 = _9824;
        _9845 = _9825;
        _9846 = _9826;
        _9847 = _9821;
        _9848 = _9822;
        _9849 = _9823;
        __defer_271_9835 = true;
      } else {
        _10419 = _9834;
        _10420 = _9827;
        _10421 = _9828;
        _10422 = _9829;
        _10423 = _9830;
        _10424 = _9824;
        _10425 = _9825;
        _10426 = _9826;
        _10427 = _9821;
        _10428 = _9822;
        _10429 = _9823;
        _10430 = 1.0f;
        _10431 = 1.0f;
        _10432 = 1.0f;
        _10433 = 0.0f;
        _10434 = 0.0f;
        _10435 = 0.0f;
        _10436 = 0.0f;
        _10437 = 0.0f;
        _10438 = 0.0f;
      }
    }
    if (__defer_271_9835) {
      if (_303 < _131) {
        _9855 = _155 + (_132 * _131);
        _9856 = _156 + (_133 * _131);
        _9857 = _157 + (_134 * _131);
        _9859 = _sunDirection.x;
        _9860 = _sunDirection.y;
        _9861 = _sunDirection.z;
        _9863 = _earthRadius;
        _9864 = _9863 + _9838;
        _9870 = sqrt(((_9839 * _9839) + (_9837 * _9837)) + (_9864 * _9864));
        _9871 = _9837 / _9870;
        _9872 = _9864 / _9870;
        _9873 = _9839 / _9870;
        _9876 = dot(float3(_9871, _9872, _9873), float3(_132, _133, _134));
        _9878 = dot(float3(_132, _133, _134), float3(_9859, _9860, _9861));
        _9880 = _atmosphereThickness;
        _9881 = _9880 + -16.0f;
        _9883 = min(max(max((_9870 - _9863), 0.01f), 16.0f), _9881);
        _9885 = _9880 + -32.0f;
        _9891 = max(_9883, 0.0f);
        _9892 = _9863 * 2.0f;
        _9898 = (-0.0f - sqrt((_9891 + _9892) * _9891)) / (_9891 + _9863);
        _9899 = (_9876 > _9898);
        if (_9899) {
          _9921 = ((exp2(log2(saturate((_9876 - _9898) / (1.0f - _9898))) * 0.2f) * 0.4921875f) + 0.50390625f);
        } else {
          _9921 = ((exp2(log2(saturate((_9898 - _9876) / (_9898 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
        }
        _9923 = (exp2(log2(saturate((_9883 + -16.0f) / _9885)) * 0.5f) * 0.96875f) + 0.015625f;
        _9928 = (1.0f - exp2(-1.1541561f - (dot(float3(_9871, _9872, _9873), float3(_9859, _9860, _9861)) * 4.039546f))) * 1.0280913f;
        // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
        _9931 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9923, _9921, _9928), 0.0f);
        // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
        _9936 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9923, _9921, _9928), 0.0f);
        _9941 = _miePhaseConst;
        _9943 = (_9878 * _9878) + 1.0f;
        _9944 = _9943 * 0.059683103f;
        _9948 = _9941 * _9941;
        _9954 = _9948 + 1.0f;
        _9955 = _9941 * 2.0f;
        _9962 = (((1.0f - _9948) * 3.0f) / ((_9948 + 2.0f) * 2.0f)) * 0.07957747f;
        // RenoDX: >>> [Patch: DawnDuskImprovements] [Version: 1.13.00]
        // Description: Uses the boosted Mie-g formula only inside the explicit Dawn/Dusk gate and executes the exact clean native assignment in the Off branch.
        [branch]
        if (DAWN_DUSK_IMPROVEMENTS == 1.f) {
          float _rndx_mie_g2_9963 = _boostedMieG * _boostedMieG;
          float _rndx_mie_g2p1_9963 = _rndx_mie_g2_9963 + 1.0f;
          float _rndx_mie_g2x_9963 = _boostedMieG * 2.0f;
          float _rndx_mie_norm_9963 = (((1.0f - _rndx_mie_g2_9963) * 3.0f) / ((_rndx_mie_g2_9963 + 2.0f) * 2.0f)) * 0.07957747f;
          _9963 = (_9943 / exp2(log2(_rndx_mie_g2p1_9963 - (_rndx_mie_g2x_9963 * _9878)) * 1.5f)) * _rndx_mie_norm_9963;
        } else {
          _9963 = (_9943 / exp2(log2(_9954 - (_9955 * _9878)) * 1.5f)) * _9962;
        }
        // RenoDX: <<< [Patch: DawnDuskImprovements]
        // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
        _9968 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9923, _9921, _9928), 0.0f);
        // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
        _9973 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9923, _9921, _9928), 0.0f);
        _9977 = _9863 + _9856;
        _9983 = sqrt(((_9857 * _9857) + (_9855 * _9855)) + (_9977 * _9977));
        _9984 = _9855 / _9983;
        _9985 = _9977 / _9983;
        _9986 = _9857 / _9983;
        _9989 = dot(float3(_9984, _9985, _9986), float3(_132, _133, _134));
        _9992 = min(max(max((_9983 - _9863), 0.01f), 16.0f), _9881);
        _9999 = max(_9992, 0.0f);
        _10005 = (-0.0f - sqrt((_9999 + _9892) * _9999)) / (_9999 + _9863);
        _10006 = (_9989 > _10005);
        if (_10006) {
          _10028 = ((exp2(log2(saturate((_9989 - _10005) / (1.0f - _10005))) * 0.2f) * 0.4921875f) + 0.50390625f);
        } else {
          _10028 = ((exp2(log2(saturate((_10005 - _9989) / (_10005 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
        }
        _10030 = (exp2(log2(saturate((_9992 + -16.0f) / _9885)) * 0.5f) * 0.96875f) + 0.015625f;
        _10035 = (1.0f - exp2(-1.1541561f - (dot(float3(_9984, _9985, _9986), float3(_9859, _9860, _9861)) * 4.039546f))) * 1.0280913f;
        // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
        _10036 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10030, _10028, _10035), 0.0f);
        // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
        _10040 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10030, _10028, _10035), 0.0f);
        // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
        _10050 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10030, _10028, _10035), 0.0f);
        // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
        _10054 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10030, _10028, _10035), 0.0f);
        _10067 = dot(float3(_9837, _9864, _9839), float3(_132, _133, _134));
        _10068 = _10067 / _9870;
        _10069 = _9837 - _9855;
        _10070 = _9838 - _9856;
        _10071 = _9839 - _9857;
        _10077 = sqrt(((_10070 * _10070) + (_10069 * _10069)) + (_10071 * _10071));
        _10078 = _rayleighScaledHeight;
        _10079 = _mieScaledHeight;
        _10084 = sqrt((0.5f / _10078) * _9870);
        _10085 = sqrt((0.5f / _10079) * _9870);
        _10087 = (_10077 + _10067) / _9870;
        _10088 = _10084 * _10068;
        _10089 = _10087 * _10084;
        _10090 = _10085 * _10068;
        _10091 = _10087 * _10085;
        _10112 = (float)((int)((int)((int)(uint)((int)(_10088 > 0.0f))) - (int)((int)(uint)((int)(_10088 < 0.0f)))));
        _10113 = (float)((int)((int)((int)(uint)((int)(_10089 > 0.0f))) - (int)((int)(uint)((int)(_10089 < 0.0f)))));
        _10114 = (float)((int)((int)((int)(uint)((int)(_10090 > 0.0f))) - (int)((int)(uint)((int)(_10090 < 0.0f)))));
        _10115 = (float)((int)((int)((int)(uint)((int)(_10091 > 0.0f))) - (int)((int)(uint)((int)(_10091 < 0.0f)))));
        _10116 = _10088 * _10088;
        _10117 = _10090 * _10090;
        _10118 = (_10113 > _10112);
        if (_10118) {
          _10123 = exp2(_10116 * 1.442695f);
        } else {
          _10123 = 0.0f;
        }
        _10124 = (_10115 > _10114);
        if (_10124) {
          _10129 = exp2(_10117 * 1.442695f);
        } else {
          _10129 = 0.0f;
        }
        _10160 = -0.0f - _10077;
        _10166 = ((_10077 / (_9870 * 2.0f)) + _10068) * 1.442695f;
        _10173 = _9870 * 6.2831f;
        _10178 = _9863 - _9870;
        _10185 = exp2((_10178 / _10078) * 1.442695f) * sqrt(_10078 * _10173);
        _10186 = dot(float2((_10112 / (sqrt((_10116 * 1.52f) + 4.0f) + (abs(_10088) * 2.3193f))), (exp2(_10166 * (_10160 / _10078)) * (_10113 / (sqrt(((_10089 * _10089) * 1.52f) + 4.0f) + (abs(_10089) * 2.3193f))))), float2(1.0f, -1.0f));
        _10187 = dot(float2((_10114 / (sqrt((_10117 * 1.52f) + 4.0f) + (abs(_10090) * 2.3193f))), (exp2(_10166 * (_10160 / _10079)) * (_10115 / (sqrt(((_10091 * _10091) * 1.52f) + 4.0f) + (abs(_10091) * 2.3193f))))), float2(1.0f, -1.0f));
        _10190 = (_10186 + _10123) * _10185;
        _10192 = _rayleighScatteringColor;
        _10204 = _mieAerosolDensity;
        _10205 = _mieAerosolAbsorption;
        _10210 = ((_10205 + 1.0f) * _10204) * ((sqrt(_10079 * _10173) * 2e-05f) * exp2((_10178 / _10079) * 1.442695f));
        _10211 = _10210 * (_10187 + _10129);
        _10213 = _ozoneRatio;
        // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
        // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
        _10217 = (((float)((uint)((uint)(((uint)((uint)(_10192)) >> 16) & 255)))) * 1.9607843e-07f) + (_10213 * SKY_OZONE_1);
        _10220 = (((float)((uint)((uint)(((uint)((uint)(_10192)) >> 8) & 255)))) * 1.9607843e-07f) + (_10213 * SKY_OZONE_2);
        _10223 = (((float)((uint)((uint)(_10192 & 255)))) * 1.9607843e-07f) + (_10213 * SKY_OZONE_3);
        // RenoDX: <<< [Patch: SkySpectralOzone]
        _10229 = exp2(((_10217 * _10190) + _10211) * -1.442695f);
        _10230 = exp2(((_10220 * _10190) + _10211) * -1.442695f);
        _10231 = exp2(((_10223 * _10190) + _10211) * -1.442695f);
        _10251 = _moonDirection.x;
        _10252 = _moonDirection.y;
        _10253 = _moonDirection.z;
        _10255 = dot(float3(_132, _133, _134), float3(_10251, _10252, _10253));
        if (_9899) {
          _10277 = ((exp2(log2(saturate((_9876 - _9898) / (1.0f - _9898))) * 0.2f) * 0.4921875f) + 0.50390625f);
        } else {
          _10277 = ((exp2(log2(saturate((_9898 - _9876) / (_9898 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
        }
        _10282 = (1.0f - exp2(-1.1541561f - (dot(float3(_9871, _9872, _9873), float3(_10251, _10252, _10253)) * 4.039546f))) * 1.0280913f;
        // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
        _10283 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9923, _10277, _10282), 0.0f);
        // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
        _10287 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9923, _10277, _10282), 0.0f);
        _10292 = (_10255 * _10255) + 1.0f;
        _10293 = _10292 * 0.059683103f;
        _10303 = (_10292 / exp2(log2(_9954 - (_9955 * _10255)) * 1.5f)) * _9962;
        // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
        _10307 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9923, _10277, _10282), 0.0f);
        // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
        _10311 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_9923, _10277, _10282), 0.0f);
        if (_10006) {
          _10337 = ((exp2(log2(saturate((_9989 - _10005) / (1.0f - _10005))) * 0.2f) * 0.4921875f) + 0.50390625f);
        } else {
          _10337 = ((exp2(log2(saturate((_10005 - _9989) / (_10005 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
        }
        _10342 = (1.0f - exp2(-1.1541561f - (dot(float3(_9984, _9985, _9986), float3(_10251, _10252, _10253)) * 4.039546f))) * 1.0280913f;
        // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
        _10343 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10030, _10337, _10342), 0.0f);
        // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
        _10347 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10030, _10337, _10342), 0.0f);
        // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
        _10357 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10030, _10337, _10342), 0.0f);
        // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
        _10361 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10030, _10337, _10342), 0.0f);
        if (_10118) {
          _10378 = exp2(_10116 * 1.442695f);
        } else {
          _10378 = 0.0f;
        }
        if (_10124) {
          _10383 = exp2(_10117 * 1.442695f);
        } else {
          _10383 = 0.0f;
        }
        _10386 = (_10378 + _10186) * _10185;
        _10387 = _10210 * (_10383 + _10187);
        _10419 = _9836;
        _10420 = _9840;
        _10421 = _9841;
        _10422 = _9842;
        _10423 = _9843;
        _10424 = _9844;
        _10425 = _9845;
        _10426 = _9846;
        _10427 = _9847;
        _10428 = _9848;
        _10429 = _9849;
        _10430 = _10229;
        _10431 = _10230;
        _10432 = _10231;
        _10433 = max(0.0f, (((((_9963 * _9936.x) + (_9931.x * _9944)) + _9968.x) + _9973.x) - (_10229 * ((((_10040.x * _9963) + (_10036.x * _9944)) + _10050.x) + _10054.x))));
        _10434 = max(0.0f, (((((_9963 * _9936.y) + (_9931.y * _9944)) + _9968.y) + _9973.y) - (_10230 * ((((_10040.y * _9963) + (_10036.y * _9944)) + _10050.y) + _10054.y))));
        _10435 = max(0.0f, (((((_9963 * _9936.z) + (_9931.z * _9944)) + _9968.z) + _9973.z) - (_10231 * ((((_10040.z * _9963) + (_10036.z * _9944)) + _10050.z) + _10054.z))));
        _10436 = max(0.0f, (((((_10303 * _10287.x) + (_10283.x * _10293)) + _10307.x) + _10311.x) - (exp2((_10387 + (_10386 * _10217)) * -1.442695f) * ((((_10347.x * _10303) + (_10343.x * _10293)) + _10357.x) + _10361.x))));
        _10437 = max(0.0f, (((((_10303 * _10287.y) + (_10283.y * _10293)) + _10307.y) + _10311.y) - (exp2((_10387 + (_10386 * _10220)) * -1.442695f) * ((((_10347.y * _10303) + (_10343.y * _10293)) + _10357.y) + _10361.y))));
        _10438 = max(0.0f, (((((_10303 * _10287.z) + (_10283.z * _10293)) + _10307.z) + _10311.z) - (exp2((_10387 + (_10386 * _10223)) * -1.442695f) * ((((_10347.z * _10303) + (_10343.z * _10293)) + _10357.z) + _10361.z))));
      } else {
        _10419 = _9836;
        _10420 = _9840;
        _10421 = _9841;
        _10422 = _9842;
        _10423 = _9843;
        _10424 = _9844;
        _10425 = _9845;
        _10426 = _9846;
        _10427 = _9847;
        _10428 = _9848;
        _10429 = _9849;
        _10430 = 1.0f;
        _10431 = 1.0f;
        _10432 = 1.0f;
        _10433 = 0.0f;
        _10434 = 0.0f;
        _10435 = 0.0f;
        _10436 = 0.0f;
        _10437 = 0.0f;
        _10438 = 0.0f;
      }
    }
    if (_10419 < _304) {
      _10444 = (_304 * _132) + _155;
      _10445 = (_304 * _134) + _157;
      _10447 = _distanceScale;
      _10449 = min((_10447 * _10419), _304);
      _10453 = (_10449 * _132) + _155;
      _10454 = (_10449 * _134) + _157;
      _10456 = _sunDirection.x;
      _10457 = _sunDirection.y;
      _10458 = _sunDirection.z;
      _10460 = _earthRadius;
      _10461 = _10460 + _156;
      _10462 = _10461 + (_10449 * _133);
      _10468 = sqrt(((_10454 * _10454) + (_10453 * _10453)) + (_10462 * _10462));
      _10469 = _10453 / _10468;
      _10470 = _10462 / _10468;
      _10471 = _10454 / _10468;
      _10474 = dot(float3(_10469, _10470, _10471), float3(_132, _133, _134));
      _10476 = dot(float3(_132, _133, _134), float3(_10456, _10457, _10458));
      _10478 = _atmosphereThickness;
      _10479 = _10478 + -16.0f;
      _10481 = min(max(max((_10468 - _10460), 0.01f), 16.0f), _10479);
      _10483 = _10478 + -32.0f;
      _10489 = max(_10481, 0.0f);
      _10490 = _10460 * 2.0f;
      _10496 = (-0.0f - sqrt((_10489 + _10490) * _10489)) / (_10489 + _10460);
      _10497 = (_10474 > _10496);
      if (_10497) {
        _10519 = ((exp2(log2(saturate((_10474 - _10496) / (1.0f - _10496))) * 0.2f) * 0.4921875f) + 0.50390625f);
      } else {
        _10519 = ((exp2(log2(saturate((_10496 - _10474) / (_10496 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
      }
      _10521 = (exp2(log2(saturate((_10481 + -16.0f) / _10483)) * 0.5f) * 0.96875f) + 0.015625f;
      _10526 = (1.0f - exp2(-1.1541561f - (dot(float3(_10469, _10470, _10471), float3(_10456, _10457, _10458)) * 4.039546f))) * 1.0280913f;
      // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
      _10529 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10521, _10519, _10526), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
      _10534 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10521, _10519, _10526), 0.0f);
      _10539 = _miePhaseConst;
      _10541 = (_10476 * _10476) + 1.0f;
      _10542 = _10541 * 0.059683103f;
      _10546 = _10539 * _10539;
      _10552 = _10546 + 1.0f;
      _10553 = _10539 * 2.0f;
      _10560 = (((1.0f - _10546) * 3.0f) / ((_10546 + 2.0f) * 2.0f)) * 0.07957747f;
      // RenoDX: >>> [Patch: DawnDuskImprovements] [Version: 1.13.00]
      // Description: Uses the boosted Mie-g formula only inside the explicit Dawn/Dusk gate and executes the exact clean native assignment in the Off branch.
      [branch]
      if (DAWN_DUSK_IMPROVEMENTS == 1.f) {
        float _rndx_mie_g2_10561 = _boostedMieG * _boostedMieG;
        float _rndx_mie_g2p1_10561 = _rndx_mie_g2_10561 + 1.0f;
        float _rndx_mie_g2x_10561 = _boostedMieG * 2.0f;
        float _rndx_mie_norm_10561 = (((1.0f - _rndx_mie_g2_10561) * 3.0f) / ((_rndx_mie_g2_10561 + 2.0f) * 2.0f)) * 0.07957747f;
        _10561 = (_10541 / exp2(log2(_rndx_mie_g2p1_10561 - (_rndx_mie_g2x_10561 * _10476)) * 1.5f)) * _rndx_mie_norm_10561;
      } else {
        _10561 = (_10541 / exp2(log2(_10552 - (_10553 * _10476)) * 1.5f)) * _10560;
      }
      // RenoDX: <<< [Patch: DawnDuskImprovements]
      // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
      _10566 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10521, _10519, _10526), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
      _10571 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10521, _10519, _10526), 0.0f);
      _10575 = _10461 + (_304 * _133);
      _10581 = sqrt(((_10445 * _10445) + (_10444 * _10444)) + (_10575 * _10575));
      _10582 = _10444 / _10581;
      _10583 = _10575 / _10581;
      _10584 = _10445 / _10581;
      _10587 = dot(float3(_10582, _10583, _10584), float3(_132, _133, _134));
      _10590 = min(max(max((_10581 - _10460), 0.01f), 16.0f), _10479);
      _10597 = max(_10590, 0.0f);
      _10603 = (-0.0f - sqrt((_10597 + _10490) * _10597)) / (_10597 + _10460);
      _10604 = (_10587 > _10603);
      if (_10604) {
        _10626 = ((exp2(log2(saturate((_10587 - _10603) / (1.0f - _10603))) * 0.2f) * 0.4921875f) + 0.50390625f);
      } else {
        _10626 = ((exp2(log2(saturate((_10603 - _10587) / (_10603 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
      }
      _10628 = (exp2(log2(saturate((_10590 + -16.0f) / _10483)) * 0.5f) * 0.96875f) + 0.015625f;
      _10633 = (1.0f - exp2(-1.1541561f - (dot(float3(_10582, _10583, _10584), float3(_10456, _10457, _10458)) * 4.039546f))) * 1.0280913f;
      // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
      _10634 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10628, _10626, _10633), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
      _10638 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10628, _10626, _10633), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
      _10648 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10628, _10626, _10633), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
      _10652 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10628, _10626, _10633), 0.0f);
      _10665 = dot(float3(_10453, _10462, _10454), float3(_132, _133, _134));
      _10666 = _10665 / _10468;
      _10667 = _10449 - _304;
      _10668 = _10667 * _132;
      _10669 = _10667 * _133;
      _10670 = _10667 * _134;
      _10676 = sqrt(((_10668 * _10668) + (_10669 * _10669)) + (_10670 * _10670));
      _10677 = _rayleighScaledHeight;
      _10678 = _mieScaledHeight;
      _10683 = sqrt((0.5f / _10677) * _10468);
      _10684 = sqrt((0.5f / _10678) * _10468);
      _10686 = (_10676 + _10665) / _10468;
      _10687 = _10683 * _10666;
      _10688 = _10686 * _10683;
      _10689 = _10684 * _10666;
      _10690 = _10686 * _10684;
      _10711 = (float)((int)((int)((int)(uint)((int)(_10687 > 0.0f))) - (int)((int)(uint)((int)(_10687 < 0.0f)))));
      _10712 = (float)((int)((int)((int)(uint)((int)(_10688 > 0.0f))) - (int)((int)(uint)((int)(_10688 < 0.0f)))));
      _10713 = (float)((int)((int)((int)(uint)((int)(_10689 > 0.0f))) - (int)((int)(uint)((int)(_10689 < 0.0f)))));
      _10714 = (float)((int)((int)((int)(uint)((int)(_10690 > 0.0f))) - (int)((int)(uint)((int)(_10690 < 0.0f)))));
      _10715 = _10687 * _10687;
      _10716 = _10689 * _10689;
      _10717 = (_10712 > _10711);
      if (_10717) {
        _10722 = exp2(_10715 * 1.442695f);
      } else {
        _10722 = 0.0f;
      }
      _10723 = (_10714 > _10713);
      if (_10723) {
        _10728 = exp2(_10716 * 1.442695f);
      } else {
        _10728 = 0.0f;
      }
      _10759 = -0.0f - _10676;
      _10765 = ((_10676 / (_10468 * 2.0f)) + _10666) * 1.442695f;
      _10772 = _10468 * 6.2831f;
      _10777 = _10460 - _10468;
      _10784 = exp2((_10777 / _10677) * 1.442695f) * sqrt(_10677 * _10772);
      _10785 = dot(float2((_10711 / (sqrt((_10715 * 1.52f) + 4.0f) + (abs(_10687) * 2.3193f))), (exp2(_10765 * (_10759 / _10677)) * (_10712 / (sqrt(((_10688 * _10688) * 1.52f) + 4.0f) + (abs(_10688) * 2.3193f))))), float2(1.0f, -1.0f));
      _10786 = dot(float2((_10713 / (sqrt((_10716 * 1.52f) + 4.0f) + (abs(_10689) * 2.3193f))), (exp2(_10765 * (_10759 / _10678)) * (_10714 / (sqrt(((_10690 * _10690) * 1.52f) + 4.0f) + (abs(_10690) * 2.3193f))))), float2(1.0f, -1.0f));
      _10789 = (_10785 + _10722) * _10784;
      _10791 = _rayleighScatteringColor;
      _10803 = _mieAerosolDensity;
      _10804 = _mieAerosolAbsorption;
      _10809 = ((_10804 + 1.0f) * _10803) * ((sqrt(_10678 * _10772) * 2e-05f) * exp2((_10777 / _10678) * 1.442695f));
      _10810 = _10809 * (_10786 + _10728);
      _10811 = _ozoneRatio;
      // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
      // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
      _10815 = (((float)((uint)((uint)(((uint)((uint)(_10791)) >> 16) & 255)))) * 1.9607843e-07f) + (_10811 * SKY_OZONE_1);
      _10818 = (((float)((uint)((uint)(((uint)((uint)(_10791)) >> 8) & 255)))) * 1.9607843e-07f) + (_10811 * SKY_OZONE_2);
      _10821 = (((float)((uint)((uint)(_10791 & 255)))) * 1.9607843e-07f) + (_10811 * SKY_OZONE_3);
      // RenoDX: <<< [Patch: SkySpectralOzone]
      _10827 = exp2(((_10815 * _10789) + _10810) * -1.442695f);
      _10828 = exp2(((_10818 * _10789) + _10810) * -1.442695f);
      _10829 = exp2(((_10821 * _10789) + _10810) * -1.442695f);
      _10849 = _moonDirection.x;
      _10850 = _moonDirection.y;
      _10851 = _moonDirection.z;
      _10853 = dot(float3(_132, _133, _134), float3(_10849, _10850, _10851));
      if (_10497) {
        _10875 = ((exp2(log2(saturate((_10474 - _10496) / (1.0f - _10496))) * 0.2f) * 0.4921875f) + 0.50390625f);
      } else {
        _10875 = ((exp2(log2(saturate((_10496 - _10474) / (_10496 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
      }
      _10880 = (1.0f - exp2(-1.1541561f - (dot(float3(_10469, _10470, _10471), float3(_10849, _10850, _10851)) * 4.039546f))) * 1.0280913f;
      // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
      _10881 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10521, _10875, _10880), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
      _10885 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10521, _10875, _10880), 0.0f);
      _10890 = (_10853 * _10853) + 1.0f;
      _10891 = _10890 * 0.059683103f;
      _10901 = (_10890 / exp2(log2(_10552 - (_10553 * _10853)) * 1.5f)) * _10560;
      // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
      _10905 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10521, _10875, _10880), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
      _10909 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10521, _10875, _10880), 0.0f);
      if (_10604) {
        _10935 = ((exp2(log2(saturate((_10587 - _10603) / (1.0f - _10603))) * 0.2f) * 0.4921875f) + 0.50390625f);
      } else {
        _10935 = ((exp2(log2(saturate((_10603 - _10587) / (_10603 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
      }
      _10940 = (1.0f - exp2(-1.1541561f - (dot(float3(_10582, _10583, _10584), float3(_10849, _10850, _10851)) * 4.039546f))) * 1.0280913f;
      // [sem: _3__36__0__0__g_texPrecomputedLUTSingleRayleigh_sampleLod]
      _10941 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10628, _10935, _10940), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTSingleMie_sampleLod]
      _10945 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10628, _10935, _10940), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTMulti_sampleLod]
      _10955 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10628, _10935, _10940), 0.0f);
      // [sem: _3__36__0__0__g_texPrecomputedLUTMultiMie_sampleLod]
      _10959 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10628, _10935, _10940), 0.0f);
      if (_10717) {
        _10976 = exp2(_10715 * 1.442695f);
      } else {
        _10976 = 0.0f;
      }
      if (_10723) {
        _10981 = exp2(_10716 * 1.442695f);
      } else {
        _10981 = 0.0f;
      }
      _10984 = (_10976 + _10785) * _10784;
      _10985 = _10809 * (_10981 + _10786);
      _11017 = _10827;
      _11018 = _10828;
      _11019 = _10829;
      _11020 = max(0.0f, (((((_10561 * _10534.x) + (_10529.x * _10542)) + _10566.x) + _10571.x) - (_10827 * ((((_10638.x * _10561) + (_10634.x * _10542)) + _10648.x) + _10652.x))));
      _11021 = max(0.0f, (((((_10561 * _10534.y) + (_10529.y * _10542)) + _10566.y) + _10571.y) - (_10828 * ((((_10638.y * _10561) + (_10634.y * _10542)) + _10648.y) + _10652.y))));
      _11022 = max(0.0f, (((((_10561 * _10534.z) + (_10529.z * _10542)) + _10566.z) + _10571.z) - (_10829 * ((((_10638.z * _10561) + (_10634.z * _10542)) + _10648.z) + _10652.z))));
      _11023 = max(0.0f, (((((_10901 * _10885.x) + (_10881.x * _10891)) + _10905.x) + _10909.x) - (exp2((_10985 + (_10984 * _10815)) * -1.442695f) * ((((_10945.x * _10901) + (_10941.x * _10891)) + _10955.x) + _10959.x))));
      _11024 = max(0.0f, (((((_10901 * _10885.y) + (_10881.y * _10891)) + _10905.y) + _10909.y) - (exp2((_10985 + (_10984 * _10818)) * -1.442695f) * ((((_10945.y * _10901) + (_10941.y * _10891)) + _10955.y) + _10959.y))));
      _11025 = max(0.0f, (((((_10901 * _10885.z) + (_10881.z * _10891)) + _10905.z) + _10909.z) - (exp2((_10985 + (_10984 * _10821)) * -1.442695f) * ((((_10945.z * _10901) + (_10941.z * _10891)) + _10955.z) + _10959.z))));
    } else {
      _11017 = _10430;
      _11018 = _10431;
      _11019 = _10432;
      _11020 = _10433;
      _11021 = _10434;
      _11022 = _10435;
      _11023 = _10436;
      _11024 = _10437;
      _11025 = _10438;
    }
    _11028 = _rayleighScatteringColor;
    _11041 = _mieAerosolDensity;
    _11042 = _mieAerosolAbsorption;
    _11048 = _ozoneRatio;
    _11053 = _cloudScatteringCoefficient;
    _11054 = _distanceScale;
    _11059 = ((_11053 / _11054) * (_10423 + _10422)) + (((_10421 * 2e-05f) * _11041) * (_11042 + 1.0f));
    // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
    // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
    _11070 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_11028)) >> 16) & 255)))) * 1.9607843e-07f) + (_11048 * SKY_OZONE_1)) * _10420) + _11059) * -1.442695f);
    _11071 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_11028)) >> 8) & 255)))) * 1.9607843e-07f) + (_11048 * SKY_OZONE_2)) * _10420) + _11059) * -1.442695f);
    _11072 = exp2((_11059 + (((_11048 * SKY_OZONE_3) + (((float)((uint)((uint)(_11028 & 255)))) * 1.9607843e-07f)) * _10420)) * -1.442695f);
    // RenoDX: <<< [Patch: SkySpectralOzone]
    _11091 = (((_11020 * _215) * _11070) + _10424) + (((_11070 * _11023) + _10427) * _277);
    _11092 = (((_11021 * _215) * _11071) + _10425) + (((_11071 * _11024) + _10428) * _277);
    _11093 = (((_11022 * _215) * _11072) + _10426) + (((_11072 * _11025) + _10429) * _277);
    _11094 = _11070 * _11017;
    _11095 = _11071 * _11018;
    _11096 = _11072 * _11019;
    _11131 = _156 + (_133 * _131);
    _11134 = _viewPos.x;
    _11135 = _viewPos.y;
    _11136 = _viewPos.z;
    _11138 = _waterDepthFieldSize.x;
    _11140 = (_11138 + -1.0f) * 0.5f;
    _11142 = _waterDepthMinMax.z;
    _11143 = 1.0f - _11142;
    if (and((_11140 > -0.0f), (_11143 < 0.0f))) {
      // [sem: _3__36__0__0__g_waterDepthBottom_sampleLod]
      _11150 = __3__36__0__0__g_waterDepthBottom.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(0.5f, 0.5f), 0.0f);
      _11153 = _waterDepthDetailFieldSize.x;
      _11154 = _waterDepthDetailFieldSize.y;
      _11160 = _waterDepthMinMax.y;
      _11161 = _waterDepthMinMax.x;
      _11162 = _11160 - _11161;
      _11164 = (_11135 + _11142) - _11161;
      if (and(((_11153 * 0.5f) > 0.0f), ((_11154 * 0.5f) > 0.0f))) {
        _11174 = ((__3__36__0__0__g_waterDepthTopDetail.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(0.5f, 0.5f), 0.0f)).x);
      } else {
        _11174 = ((__3__36__0__0__g_waterDepthTop.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(0.5f, 0.5f), 0.0f)).x);
      }
      _11180 = select((_11174 < 1.0f), (_11164 - (_11174 * _11162)), -10000.0f);
      _11182 = select((_11150.x < 1.0f), (_11164 - (_11162 * _11150.x)), -10000.0f);
      _11184 = _isAirPocketRendered;
      if (!(_11184 == 0)) {
        // [sem: _3__36__0__0__g_airPocketDepthTop_sampleLod]
        _11189 = __3__36__0__0__g_airPocketDepthTop.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(0.5f, 0.5f), 0.0f);
        // [sem: _3__36__0__0__g_airPocketDepthBottom_sampleLod]
        _11192 = __3__36__0__0__g_airPocketDepthBottom.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(0.5f, 0.5f), 0.0f);
        _11195 = _airPocketDepthMinMax.z;
        _11196 = _airPocketDepthMinMax.y;
        _11197 = _airPocketDepthMinMax.x;
        _11198 = _11196 - _11197;
        _11201 = (_11195 + _11135) - _11197;
        _11210 = select((_11189.x < 1.0f), (_11201 - (_11198 * _11189.x)), -10000.0f);
        _11211 = select((_11192.x < 1.0f), (_11201 - (_11198 * _11192.x)), -10000.0f);
      } else {
        _11210 = -10000.0f;
        _11211 = -10000.0f;
      }
      if (and(and((_11135 >= _11182), (_11135 < _11180)), or((_11135 > _11210), (_11135 < _11211)))) {
        _11224 = select((_11211 < _11182), 0.0f, 1.0f) * select((_11180 < _11210), 0.0f, 1.0f);
        _11237 = (_11224 * ((_11211 - _11180) + (select((_11135 < _11210), 0.0f, 1.0f) * (_11180 - _11211)))) + _11180;
        _11245 = true;
        _11246 = ((_11135 - _11237) - (((select((_11180 < _11211), 0.0f, 1.0f) * select((_11210 < _11180), 0.0f, 1.0f)) * (1.0f - _11224)) * (_11211 - _11237)));
      } else {
        _11245 = false;
        _11246 = 0.0f;
      }
    } else {
      _11245 = false;
      _11246 = 0.0f;
    }
    if (_11245) {
      _11248 = (_155 + (_132 * _131)) - _11134;
      _11250 = (_157 + (_134 * _131)) - _11136;
      _11251 = abs(_11248);
      _11253 = abs(_11250);
      if (and(and(((_11251 - _11140) < 0.0f), ((abs(_11131 - _11135) + _11143) < 0.0f)), ((_11253 - _11140) < 0.0f))) {
        _11263 = _waterDepthFieldSize.z;
        _11264 = _waterDepthFieldSize.w;
        _11266 = _11264 * _11250;
        _11267 = (_11263 * _11248) + 0.5f;
        _11268 = _11266 + 0.5f;
        if (!or((_11268 >= 1.0f), or((_11268 <= 0.0f), or((_11267 <= 0.0f), (_11267 >= 1.0f))))) {
          _11277 = 0.5f - _11266;
          // [sem: _3__36__0__0__g_waterDepthBottom_sampleLod]
          _11280 = __3__36__0__0__g_waterDepthBottom.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_11267, _11277), 0.0f);
          _11283 = _waterDepthDetailFieldSize.x;
          _11284 = _waterDepthDetailFieldSize.y;
          _11290 = _waterDepthMinMax.y;
          _11291 = _waterDepthMinMax.x;
          _11292 = _11290 - _11291;
          _11294 = (_11135 + _11142) - _11291;
          if (and((_11251 < (_11283 * 0.5f)), (_11253 < (_11284 * 0.5f)))) {
            _11296 = _waterDepthDetailFieldSize.z;
            _11297 = _waterDepthDetailFieldSize.w;
            _11310 = ((__3__36__0__0__g_waterDepthTopDetail.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_11296 * _11248) + 0.5f), (0.5f - (_11297 * _11250))), 0.0f)).x);
          } else {
            _11310 = ((__3__36__0__0__g_waterDepthTop.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_11267, _11277), 0.0f)).x);
          }
          _11316 = select((_11310 < 1.0f), (_11294 - (_11310 * _11292)), -10000.0f);
          _11318 = select((_11280.x < 1.0f), (_11294 - (_11292 * _11280.x)), -10000.0f);
          _11320 = _isAirPocketRendered;
          if (!(_11320 == 0)) {
            _11324 = _airPocketDepthFieldSize.z;
            _11325 = _airPocketDepthFieldSize.w;
            _11328 = (_11324 * _11248) + 0.5f;
            _11329 = 0.5f - (_11325 * _11250);
            // [sem: _3__36__0__0__g_airPocketDepthTop_sampleLod]
            _11332 = __3__36__0__0__g_airPocketDepthTop.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_11328, _11329), 0.0f);
            // [sem: _3__36__0__0__g_airPocketDepthBottom_sampleLod]
            _11335 = __3__36__0__0__g_airPocketDepthBottom.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_11328, _11329), 0.0f);
            _11338 = _airPocketDepthMinMax.z;
            _11339 = _airPocketDepthMinMax.y;
            _11340 = _airPocketDepthMinMax.x;
            _11341 = _11339 - _11340;
            _11344 = (_11338 + _11135) - _11340;
            _11353 = select((_11332.x < 1.0f), (_11344 - (_11341 * _11332.x)), -10000.0f);
            _11354 = select((_11335.x < 1.0f), (_11344 - (_11341 * _11335.x)), -10000.0f);
          } else {
            _11353 = -10000.0f;
            _11354 = -10000.0f;
          }
          if (and(and((_11131 >= _11318), (_11131 < _11316)), or((_11131 > _11353), (_11131 < _11354)))) {
            _11367 = select((_11354 < _11318), 0.0f, 1.0f) * select((_11316 < _11353), 0.0f, 1.0f);
            _11380 = (_11367 * ((_11354 - _11316) + (select((_11131 < _11353), 0.0f, 1.0f) * (_11316 - _11354)))) + _11316;
            _11388 = true;
            _11389 = ((_11131 - _11380) - (((select((_11316 < _11354), 0.0f, 1.0f) * select((_11353 < _11316), 0.0f, 1.0f)) * (1.0f - _11367)) * (_11354 - _11380)));
          } else {
            _11388 = false;
            _11389 = 0.0f;
          }
        } else {
          _11388 = false;
          _11389 = 0.0f;
        }
      } else {
        _11388 = false;
        _11389 = 0.0f;
      }
      _11396 = saturate(max(0.0f, select(_11388, (-0.0f - _11389), ((_11135 - _11131) - _11246))) * 2.0f);  // [sem: expr_sat]
      _11405 = (((1.0f - ((_11396 * _11396) * (3.0f - (_11396 * 2.0f)))) * 0.98f) + 0.02f);
    } else {
      _11405 = 1.0f;
    }
    _11410 = (((_11095 * 0.33951f) + (_11094 * 0.61312f)) + (_11096 * 0.04737f));
    _11411 = (((_11095 * 0.91636f) + (_11094 * 0.0702f)) + (_11096 * 0.01345f));
    _11412 = (((_11095 * 0.10958f) + (_11094 * 0.02062f)) + (_11096 * 0.8698f));
    // RenoDX: >>> [Patch: SpectralAerialPerspective] [Version: 1.16.00]
    // Description: Converts the aerial-perspective in-scatter this dome writes to
    //              g_texSkyInscatterUAV with the spectral matrix instead of the vanilla RGB matrix.
    //              The combined lanes _11091/_11092/_11093 mix two things: the precomputed-LUT aerial
    //              term (sun _11020.._11022 and moon _11023.._11025, already clamped at zero upstream)
    //              scaled by the segment transmittances _11070/_11071/_11072, which is per-wavelength
    //              radiance at 680/550/440 nm and takes SKY_SPEC_DOT; and the ray-march accumulator
    //              (sun _10424.._10426, moon _10427.._10429), which is already working space and which
    //              the native code converts a second time here. Splitting the two lets the
    //              accumulator keep SKY_VAN_DOT so that second conversion is reproduced exactly,
    //              while only the LUT term changes matrix. The max(0, ...) clamps upstream are
    //              untouched, the split is an exact re-association of the native sum, and the
    //              extinction write above stays on the vanilla matrix permanently because a
    //              transmittance needs rows summing to one. 2.04.00 folds the underwater light
    //              extinction into the sun and moon ambient weights (_215 = atten * ambient7.y,
    //              _277 = atten * ambient7.w); the split uses those native products unchanged.
    float _rndx_aerial_680 = ((_11020 * _215) * _11070) + ((_11070 * _11023) * _277);
    float _rndx_aerial_550 = ((_11021 * _215) * _11071) + ((_11071 * _11024) * _277);
    float _rndx_aerial_440 = ((_11022 * _215) * _11072) + ((_11072 * _11025) * _277);
    float _rndx_march_row0 = _10424 + (_10427 * _277);
    float _rndx_march_row1 = _10425 + (_10428 * _277);
    float _rndx_march_row2 = _10426 + (_10429 * _277);
    _11413 = SPECTRAL_AERIAL_PERSPECTIVE
      ? (_11405 * (SKY_SPEC_DOT(0, _rndx_aerial_680, _rndx_aerial_550, _rndx_aerial_440) + SKY_VAN_DOT(0, _rndx_march_row0, _rndx_march_row1, _rndx_march_row2)))
      : (_11405 * (((_11092 * 0.33951f) + (_11091 * 0.61312f)) + (_11093 * 0.04737f)));
    _11414 = SPECTRAL_AERIAL_PERSPECTIVE
      ? (_11405 * (SKY_SPEC_DOT(1, _rndx_aerial_680, _rndx_aerial_550, _rndx_aerial_440) + SKY_VAN_DOT(1, _rndx_march_row0, _rndx_march_row1, _rndx_march_row2)))
      : (_11405 * (((_11092 * 0.91636f) + (_11091 * 0.0702f)) + (_11093 * 0.01345f)));
    _11415 = SPECTRAL_AERIAL_PERSPECTIVE
      ? (_11405 * (SKY_SPEC_DOT(2, _rndx_aerial_680, _rndx_aerial_550, _rndx_aerial_440) + SKY_VAN_DOT(2, _rndx_march_row0, _rndx_march_row1, _rndx_march_row2)))
      : (_11405 * (((_11092 * 0.10958f) + (_11091 * 0.02062f)) + (_11093 * 0.8698f)));
    // RenoDX: <<< [Patch: SpectralAerialPerspective]
  } else {
    _11410 = 1.0f;
    _11411 = 1.0f;
    _11412 = 1.0f;
    _11413 = 0.0f;
    _11414 = 0.0f;
    _11415 = 0.0f;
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
  float3 _inscatterBias = InscatterColorBias(_viewSunDot, _dawnDuskFactor, float3(_11410, _11411, _11412));
  _11413 *= _inscatterBias.x;
  _11414 *= _inscatterBias.y;
  _11415 *= _inscatterBias.z;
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
    _11413 *= _nightSkyAtten;
    _11414 *= _nightSkyAtten;
    _11415 *= _nightSkyAtten;
  }
  // RenoDX: <<< [Patch: NightSkyAttenuation]
  __3__38__0__1__g_texSkyInscatterUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = float4(_11413, _11414, _11415, _79.x);
  __3__38__0__1__g_texSkyExtinctionUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = float4(_11410, _11411, _11412, 0.0f);
}
