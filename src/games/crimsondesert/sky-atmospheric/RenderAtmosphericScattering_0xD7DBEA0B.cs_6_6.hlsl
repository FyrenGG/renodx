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
  float _6102;
  float _6209;
  float _6249;
  float _6263;
  float _6264;
  float _6265;
  float _6266;
  float _6267;
  float _6268;
  float _6478;
  float _6497;
  float _6509;
  float _6523;
  int _6524;
  float _6678;
  float _6679;
  float _6801;
  float _6802;
  float _6803;
  float _6804;
  float _6805;
  float _6806;
  float _6807;
  float _6812;
  float _6813;
  float _6814;
  float _6815;
  float _6827;
  float _6828;
  float _6829;
  float _6830;
  float _6831;
  float _6832;
  float _6833;
  float _6858;
  float _6891;
  float _6899;
  float _6947;
  float _6952;
  float _6956;
  float _6959;
  float _7057;
  float _7058;
  float _7059;
  int _7104;
  float _7114;
  float _7115;
  int _7116;
  float _7181;
  float _7182;
  float _7186;
  float _7187;
  float _7217;
  int _7229;
  float _7230;
  float _7231;
  int _7232;
  float _7372;
  float _7373;
  bool _7403;
  float _7404;
  float _7405;
  float _7412;
  float _7413;
  int _7414;
  float _7418;
  float _7419;
  int _7420;
  float _7422;
  float _7423;
  int _7424;
  float _7449;
  float _7450;
  float _7451;
  float _7452;
  float _7453;
  float _7454;
  float _7455;
  float _7456;
  float _7457;
  int _7458;
  float _7686;
  float _7721;
  float _7722;
  float _7734;
  int _7735;
  float _7889;
  float _7890;
  float _8012;
  float _8013;
  float _8014;
  float _8015;
  float _8016;
  float _8017;
  float _8018;
  float _8023;
  float _8024;
  float _8025;
  float _8026;
  float _8038;
  float _8039;
  float _8040;
  float _8041;
  float _8042;
  float _8043;
  float _8044;
  float _8069;
  float _8102;
  float _8110;
  float _8159;
  float _8164;
  float _8168;
  float _8171;
  float _8191;
  float _8203;
  float _8416;
  float _8438;
  float _8450;
  float _8459;
  int _8460;
  float _8613;
  float _8614;
  float _8736;
  float _8737;
  float _8738;
  float _8739;
  float _8740;
  float _8741;
  float _8742;
  float _8747;
  float _8748;
  float _8749;
  float _8750;
  float _8762;
  float _8763;
  float _8764;
  float _8765;
  float _8766;
  float _8767;
  float _8768;
  float _8793;
  float _8826;
  float _8834;
  float _8884;
  float _8889;
  float _8893;
  float _8896;
  float _9075;
  float _9097;
  float _9107;
  float _9113;
  int _9114;
  float _9267;
  float _9268;
  float _9390;
  float _9391;
  float _9392;
  float _9393;
  float _9394;
  float _9395;
  float _9396;
  float _9401;
  float _9402;
  float _9403;
  float _9404;
  float _9416;
  float _9417;
  float _9418;
  float _9419;
  float _9420;
  float _9421;
  float _9422;
  float _9447;
  float _9480;
  float _9488;
  float _9538;
  float _9543;
  float _9547;
  float _9550;
  float _9557;
  float _9558;
  float _9603;
  float _9634;
  float _9647;
  float _9989;
  float _9990;
  float _9991;
  float _9992;
  float _9993;
  float _9994;
  float _9995;
  float _9996;
  float _9997;
  float _9998;
  float _9999;
  float _10000;
  float _10001;
  float _10002;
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
  float _10089;
  float _10196;
  float _10291;
  float _10297;
  float _10445;
  float _10505;
  float _10546;
  float _10551;
  float _10587;
  float _10588;
  float _10589;
  float _10590;
  float _10591;
  float _10592;
  float _10593;
  float _10594;
  float _10595;
  float _10596;
  float _10597;
  float _10598;
  float _10599;
  float _10600;
  float _10601;
  float _10602;
  float _10603;
  float _10604;
  float _10605;
  float _10606;
  float _10687;
  float _10794;
  float _10890;
  float _10896;
  float _11043;
  float _11103;
  float _11144;
  float _11149;
  float _11185;
  float _11186;
  float _11187;
  float _11188;
  float _11189;
  float _11190;
  float _11191;
  float _11192;
  float _11193;
  float _11342;
  float _11378;
  float _11379;
  bool _11413;
  float _11414;
  float _11478;
  float _11521;
  float _11522;
  bool _11556;
  float _11557;
  float _11573;
  float _11578;
  float _11579;
  float _11580;
  float _11581;
  float _11582;
  float _11583;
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
  float _5910;
  float _5911;
  float _5914;
  float _5915;
  float _5916;
  float _5917;
  float _5918;
  float _5919;
  float _5920;
  float _5921;
  float _5923;
  float _5925;
  float _5927;
  float _5934;
  float _5939;
  float _5940;
  float _5941;
  float _5942;
  float _5943;
  float _5944;
  float _5945;
  float _5946;
  float _5947;
  float _5948;
  float4 _5959;
  float _5967;
  float _5969;
  float _5970;
  float _5971;
  float _5972;
  float4 _5981;
  float _5987;
  float _5990;
  float _5991;
  float _5994;
  float _5995;
  float _5996;
  float _5997;
  float4 _6006;
  float _6020;
  float _6021;
  float _6022;
  float _6032;
  float _6033;
  float _6034;
  float _6044;
  float _6045;
  float _6046;
  float _6056;
  float _6057;
  float _6058;
  float _6060;
  float _6065;
  float _6070;
  float _6075;
  float _6079;
  float _6080;
  float _6081;
  float _6087;
  float _6090;
  float _6094;
  float _6103;
  float _6104;
  float _6106;
  float _6107;
  float _6132;
  int _6135;
  float _6144;
  float _6147;
  float _6148;
  float _6149;
  float _6151;
  float _6152;
  float _6154;
  float _6155;
  float _6156;
  float _6157;
  float _6158;
  float _6161;
  float _6163;
  float _6164;
  float _6165;
  float _6168;
  float _6171;
  float _6179;
  float _6186;
  bool _6187;
  float _6211;
  float4 _6219;
  float _6224;
  float _6225;
  float _6226;
  float4 _6255;
  float _6270;
  float _6271;
  float _6272;
  float _6274;
  float _6275;
  float _6276;
  float _6277;
  float _6278;
  float _6280;
  float _6282;
  float _6287;
  float _6288;
  float _6290;
  float _6291;
  float _6292;
  float _6293;
  float _6296;
  float _6297;
  float _6299;
  float _6303;
  float _6304;
  float _6306;
  float _6308;
  float _6309;
  float _6310;
  float _6311;
  float _6312;
  float _6313;
  float _6315;
  float _6316;
  float _6323;
  float _6330;
  float _6335;
  float _6337;
  float _6338;
  float _6339;
  float _6343;
  float _6344;
  float _6345;
  float _6347;
  float _6348;
  float _6349;
  float _6350;
  float _6351;
  float _6358;
  float _6359;
  float _6362;
  float _6365;
  float _6379;
  float _6381;
  float _6385;
  float _6386;
  float _6387;
  float _6397;
  float _6404;
  float _6409;
  float _6411;
  float _6412;
  float _6417;
  float _6426;
  float _6428;
  float _6429;
  float _6430;
  float _6432;
  float _6436;
  float _6437;
  float _6438;
  float _6446;
  float _6453;
  float _6454;
  float _6455;
  float _6479;
  float _6486;
  float _6498;
  float _6501;
  int _6512;
  int _6514;
  int _6519;
  bool _6521;
  float _6533;
  float _6534;
  float _6535;
  float _6537;
  float _6538;
  float _6539;
  float _6541;
  float _6542;
  float _6543;
  float _6545;
  float _6546;
  float _6547;
  float _6551;
  float _6555;
  float _6559;
  float _6561;
  float _6567;
  float _6571;
  float _6574;
  float _6577;
  float _6582;
  float _6611;
  float _6612;
  float _6613;
  float _6615;
  float _6616;
  float _6617;
  float _6618;
  float _6620;
  float _6621;
  float _6622;
  float _6623;
  int _6625;
  int _6626;
  float _6628;
  float _6629;
  float _6630;
  float _6631;
  float _6633;
  float _6634;
  float _6635;
  float _6636;
  float _6638;
  float _6639;
  float _6640;
  float _6641;
  float _6643;
  float _6644;
  float _6645;
  float _6647;
  float _6648;
  float _6649;
  float _6650;
  float _6656;
  float _6680;
  float _6681;
  float _6689;
  float _6694;
  float _6698;
  float _6699;
  bool _6700;
  bool _6701;
  float _6705;
  float _6711;
  float _6714;
  float _6716;
  bool _6719;
  bool _6720;
  bool _6721;
  bool _6722;
  float _6732;
  float _6733;
  float _6744;
  float _6746;
  float _6747;
  float _6748;
  float _6753;
  float _6762;
  float _6765;
  float _6766;
  float _6767;
  float _6778;
  float _6780;
  float _6784;
  float _6791;
  float _6792;
  float _6793;
  float _6796;
  float _6799;
  float _6816;
  float _6817;
  float _6818;
  float _6836;
  float _6840;
  float _6863;
  bool _6866;
  bool _6867;
  bool _6868;
  bool _6869;
  float _6901;
  float _6907;
  float _6912;
  float _6919;
  float _6923;
  int _6953;
  float _6962;
  float _6963;
  float _6966;
  float _6970;
  float _6972;
  float _6973;
  float _6974;
  float _6975;
  float _6976;
  float _6977;
  float _6998;
  float _7004;
  float _7006;
  float _7011;
  float _7014;
  float _7019;
  float _7023;
  float _7024;
  float _7026;
  bool _7029;
  float _7030;
  float _7031;
  float _7032;
  bool _7033;
  float _7042;
  float _7045;
  float _7051;
  float _7072;
  float _7073;
  float _7074;
  float _7079;
  float _7081;
  float _7083;
  float _7089;
  float _7092;
  float _7093;
  float _7097;
  int _7108;
  float _7125;
  float _7126;
  float _7127;
  float _7129;
  float _7130;
  float _7131;
  float _7133;
  float _7134;
  float _7135;
  float _7137;
  float _7138;
  float _7139;
  float _7143;
  float _7147;
  float _7151;
  float2 _7175;
  int _7183;
  float _7196;
  float _7202;
  float _7237;
  float _7238;
  float _7239;
  float _7241;
  float _7242;
  float _7243;
  float _7245;
  float _7246;
  float _7247;
  float _7249;
  float _7250;
  float _7251;
  float _7255;
  float _7259;
  float _7263;
  float _7266;
  float _7269;
  float _7272;
  float _7273;
  float _7279;
  float _7285;
  float _7300;
  float _7301;
  float _7302;
  float _7306;
  float _7307;
  float _7308;
  float _7312;
  float _7313;
  float _7314;
  float _7325;
  float _7326;
  float _7330;
  float _7331;
  float _7333;
  int _7335;
  float _7338;
  float _7339;
  float _7344;
  float _7349;
  float _7350;
  float _7351;
  float _7353;
  float _7374;
  float _7377;
  float _7378;
  float _7379;
  float _7382;
  float _7387;
  float _7390;
  float _7393;
  float _7397;
  float _7400;
  int _7415;
  float _7425;
  float _7429;
  float _7436;
  float _7437;
  int _7462;
  float _7463;
  float _7467;
  float _7471;
  float _7472;
  float _7473;
  float _7475;
  float _7476;
  float _7477;
  float _7478;
  float _7482;
  float _7484;
  float _7488;
  float _7492;
  float _7493;
  bool _7494;
  float _7508;
  float _7510;
  float _7512;
  float _7513;
  float _7514;
  float _7515;
  float _7516;
  float _7517;
  float _7518;
  float _7524;
  float _7531;
  float _7537;
  float _7539;
  float _7540;
  float _7541;
  float _7545;
  float _7546;
  float _7547;
  float _7549;
  float _7550;
  float _7552;
  float _7553;
  float _7554;
  float _7555;
  float _7556;
  float _7563;
  float _7564;
  float _7567;
  float _7570;
  float _7584;
  float _7586;
  float _7590;
  float _7591;
  float _7593;
  float _7603;
  float _7610;
  float _7615;
  float _7617;
  float _7618;
  float _7623;
  float _7632;
  float _7634;
  float _7635;
  float _7636;
  float _7638;
  float _7642;
  float _7643;
  float _7644;
  float _7652;
  float _7660;
  float _7661;
  float _7662;
  float _7663;
  float _7689;
  float _7690;
  float _7695;
  float _7700;
  float _7705;
  int _7724;
  int _7726;
  int _7730;
  bool _7732;
  float _7744;
  float _7745;
  float _7746;
  float _7748;
  float _7749;
  float _7750;
  float _7752;
  float _7753;
  float _7754;
  float _7756;
  float _7757;
  float _7758;
  float _7762;
  float _7766;
  float _7770;
  float _7772;
  float _7778;
  float _7782;
  float _7785;
  float _7788;
  float _7793;
  float _7822;
  float _7823;
  float _7824;
  float _7826;
  float _7827;
  float _7828;
  float _7829;
  float _7831;
  float _7832;
  float _7833;
  float _7834;
  int _7836;
  int _7837;
  float _7839;
  float _7840;
  float _7841;
  float _7842;
  float _7844;
  float _7845;
  float _7846;
  float _7847;
  float _7849;
  float _7850;
  float _7851;
  float _7852;
  float _7854;
  float _7855;
  float _7856;
  float _7858;
  float _7859;
  float _7860;
  float _7861;
  float _7867;
  float _7891;
  float _7892;
  float _7900;
  float _7905;
  float _7909;
  float _7910;
  bool _7911;
  bool _7912;
  float _7916;
  float _7922;
  float _7925;
  float _7927;
  bool _7930;
  bool _7931;
  bool _7932;
  bool _7933;
  float _7943;
  float _7944;
  float _7955;
  float _7957;
  float _7958;
  float _7959;
  float _7964;
  float _7973;
  float _7976;
  float _7977;
  float _7978;
  float _7989;
  float _7991;
  float _7995;
  float _8002;
  float _8003;
  float _8004;
  float _8007;
  float _8010;
  float _8027;
  float _8028;
  float _8029;
  float _8047;
  float _8051;
  float _8074;
  bool _8077;
  bool _8078;
  bool _8079;
  bool _8080;
  float _8112;
  float _8118;
  float _8123;
  float _8131;
  float _8135;
  int _8165;
  float _8173;
  float _8177;
  float _8178;
  float _8192;
  float _8193;
  float _8194;
  float _8195;
  float _8196;
  float _8197;
  float _8198;
  float _8199;
  int _8200;
  float _8205;
  int _8209;
  float _8213;
  float _8214;
  float4 _8222;
  int _8226;
  float _8227;
  float _8228;
  float _8229;
  float _8230;
  float _8234;
  float _8239;
  float _8241;
  float _8243;
  float _8244;
  float _8245;
  float _8246;
  float _8247;
  float _8248;
  float _8249;
  float _8250;
  float _8252;
  float _8258;
  float _8264;
  float _8270;
  float _8272;
  float _8273;
  float _8274;
  float _8278;
  float _8279;
  float _8280;
  float _8282;
  float _8283;
  float _8284;
  float _8285;
  float _8286;
  float _8287;
  float _8288;
  float _8295;
  float _8296;
  float _8299;
  float _8302;
  float _8316;
  float _8318;
  float _8322;
  float _8323;
  float _8325;
  float _8335;
  float _8342;
  float _8347;
  float _8349;
  float _8350;
  float _8355;
  float _8364;
  float _8366;
  float _8367;
  float _8368;
  float _8370;
  float _8374;
  float _8375;
  float _8376;
  float _8384;
  float _8391;
  float _8392;
  float _8393;
  float _8419;
  float _8420;
  float _8427;
  float _8439;
  bool _8440;
  float _8442;
  int _8452;
  bool _8454;
  bool _8457;
  float _8468;
  float _8469;
  float _8470;
  float _8472;
  float _8473;
  float _8474;
  float _8476;
  float _8477;
  float _8478;
  float _8480;
  float _8481;
  float _8482;
  float _8486;
  float _8490;
  float _8494;
  float _8496;
  float _8502;
  float _8506;
  float _8509;
  float _8512;
  float _8517;
  float _8546;
  float _8547;
  float _8548;
  float _8550;
  float _8551;
  float _8552;
  float _8553;
  float _8555;
  float _8556;
  float _8557;
  float _8558;
  int _8560;
  int _8561;
  float _8563;
  float _8564;
  float _8565;
  float _8566;
  float _8568;
  float _8569;
  float _8570;
  float _8571;
  float _8573;
  float _8574;
  float _8575;
  float _8576;
  float _8578;
  float _8579;
  float _8580;
  float _8582;
  float _8583;
  float _8584;
  float _8585;
  float _8591;
  float _8615;
  float _8616;
  float _8624;
  float _8629;
  float _8633;
  float _8634;
  bool _8635;
  bool _8636;
  float _8640;
  float _8646;
  float _8649;
  float _8651;
  bool _8654;
  bool _8655;
  bool _8656;
  bool _8657;
  float _8667;
  float _8668;
  float _8679;
  float _8681;
  float _8682;
  float _8683;
  float _8688;
  float _8697;
  float _8700;
  float _8701;
  float _8702;
  float _8713;
  float _8715;
  float _8719;
  float _8726;
  float _8727;
  float _8728;
  float _8731;
  float _8734;
  float _8751;
  float _8752;
  float _8753;
  float _8771;
  float _8775;
  float _8798;
  bool _8801;
  bool _8802;
  bool _8803;
  bool _8804;
  float _8836;
  float _8842;
  float _8847;
  float _8856;
  float _8860;
  int _8890;
  float _8899;
  float _8900;
  float _8901;
  float _8905;
  float _8910;
  float _8917;
  float _8923;
  float _8929;
  float _8931;
  float _8932;
  float _8933;
  float _8937;
  float _8938;
  float _8939;
  float _8941;
  float _8942;
  float _8943;
  float _8944;
  float _8945;
  float _8946;
  float _8947;
  float _8954;
  float _8955;
  float _8958;
  float _8961;
  float _8975;
  float _8977;
  float _8981;
  float _8982;
  float _8984;
  float _8994;
  float _9001;
  float _9006;
  float _9008;
  float _9009;
  float _9014;
  float _9023;
  float _9025;
  float _9026;
  float _9027;
  float _9029;
  float _9033;
  float _9034;
  float _9035;
  float _9043;
  float _9050;
  float _9051;
  float _9052;
  float _9078;
  float _9079;
  float _9086;
  float _9099;
  bool _9111;
  float _9122;
  float _9123;
  float _9124;
  float _9126;
  float _9127;
  float _9128;
  float _9130;
  float _9131;
  float _9132;
  float _9134;
  float _9135;
  float _9136;
  float _9140;
  float _9144;
  float _9148;
  float _9150;
  float _9156;
  float _9160;
  float _9163;
  float _9166;
  float _9171;
  float _9200;
  float _9201;
  float _9202;
  float _9204;
  float _9205;
  float _9206;
  float _9207;
  float _9209;
  float _9210;
  float _9211;
  float _9212;
  int _9214;
  int _9215;
  float _9217;
  float _9218;
  float _9219;
  float _9220;
  float _9222;
  float _9223;
  float _9224;
  float _9225;
  float _9227;
  float _9228;
  float _9229;
  float _9230;
  float _9232;
  float _9233;
  float _9234;
  float _9236;
  float _9237;
  float _9238;
  float _9239;
  float _9245;
  float _9269;
  float _9270;
  float _9278;
  float _9283;
  float _9287;
  float _9288;
  bool _9289;
  bool _9290;
  float _9294;
  float _9300;
  float _9303;
  float _9305;
  bool _9308;
  bool _9309;
  bool _9310;
  bool _9311;
  float _9321;
  float _9322;
  float _9333;
  float _9335;
  float _9336;
  float _9337;
  float _9342;
  float _9351;
  float _9354;
  float _9355;
  float _9356;
  float _9367;
  float _9369;
  float _9373;
  float _9380;
  float _9381;
  float _9382;
  float _9385;
  float _9388;
  float _9405;
  float _9406;
  float _9407;
  float _9425;
  float _9429;
  float _9452;
  bool _9455;
  bool _9456;
  bool _9457;
  bool _9458;
  float _9490;
  float _9496;
  float _9501;
  float _9510;
  float _9514;
  int _9544;
  float _9559;
  float _9560;
  float _9563;
  float _9571;
  float _9573;
  float _9580;
  float _9605;
  float2 _9608;
  float _9611;
  float2 _9635;
  float _9639;
  float _9640;
  float _9641;
  float _9656;
  float _9657;
  float _9658;
  float _9659;
  float _9660;
  float _9661;
  int _9665;
  float _9668;
  float _9671;
  float _9673;
  float _9677;
  float _9678;
  float _9680;
  float _9681;
  float _9684;
  float _9689;
  float _9690;
  float _9691;
  float _9692;
  float _9693;
  float _9695;
  float _9697;
  float _9700;
  float _9706;
  float _9707;
  float _9708;
  float _9721;
  float _9722;
  float _9723;
  float _9724;
  float _9725;
  float _9726;
  float _9727;
  float _9734;
  float _9738;
  float _9739;
  float _9743;
  float _9747;
  float _9748;
  float _9754;
  float _9761;
  float _9763;
  float _9764;
  float _9765;
  float _9767;
  float _9776;
  float _9783;
  float _9784;
  float _9786;
  float _9788;
  float _9796;
  float _9800;
  float _9808;
  float _9809;
  float _9810;
  float _9821;
  float _9830;
  float _9831;
  float _9832;
  float _9845;
  float _9846;
  float _9847;
  float _9851;
  float _9856;
  float _9861;
  float _9867;
  float _9868;
  float _9872;
  float _9878;
  float _9882;
  float _9888;
  float _9891;
  float _9895;
  float _9904;
  float _9905;
  float _9906;
  float _9919;
  float _9920;
  float _9921;
  float _9922;
  float _9933;
  float _9939;
  float _9945;
  float _10023;
  float _10024;
  float _10025;
  float _10027;
  float _10028;
  float _10029;
  float _10031;
  float _10032;
  float _10038;
  float _10039;
  float _10040;
  float _10041;
  float _10044;
  float _10046;
  float _10048;
  float _10049;
  float _10051;
  float _10053;
  float _10059;
  float _10060;
  float _10066;
  bool _10067;
  float _10091;
  float _10096;
  float4 _10099;
  float4 _10104;
  float _10109;
  float _10111;
  float _10112;
  float _10116;
  float _10122;
  float _10123;
  float _10130;
  float _10131;
  float4 _10136;
  float4 _10141;
  float _10145;
  float _10151;
  float _10152;
  float _10153;
  float _10154;
  float _10157;
  float _10160;
  float _10167;
  float _10173;
  bool _10174;
  float _10198;
  float _10203;
  float4 _10204;
  float4 _10208;
  float4 _10218;
  float4 _10222;
  float _10235;
  float _10236;
  float _10237;
  float _10238;
  float _10239;
  float _10245;
  float _10246;
  float _10247;
  float _10252;
  float _10253;
  float _10255;
  float _10256;
  float _10257;
  float _10258;
  float _10259;
  float _10280;
  float _10281;
  float _10282;
  float _10283;
  float _10284;
  float _10285;
  bool _10286;
  bool _10292;
  float _10328;
  float _10334;
  float _10341;
  float _10346;
  float _10353;
  float _10354;
  float _10355;
  float _10358;
  int _10360;
  float _10372;
  float _10373;
  float _10378;
  float _10379;
  float _10381;
  float _10385;
  float _10388;
  float _10391;
  float _10397;
  float _10398;
  float _10399;
  float _10419;
  float _10420;
  float _10421;
  float _10423;
  float _10450;
  float4 _10451;
  float4 _10455;
  float _10460;
  float _10461;
  float _10471;
  float4 _10475;
  float4 _10479;
  float _10510;
  float4 _10511;
  float4 _10515;
  float4 _10525;
  float4 _10529;
  float _10554;
  float _10555;
  float _10612;
  float _10613;
  float _10615;
  float _10617;
  float _10621;
  float _10622;
  float _10624;
  float _10625;
  float _10626;
  float _10628;
  float _10629;
  float _10630;
  float _10636;
  float _10637;
  float _10638;
  float _10639;
  float _10642;
  float _10644;
  float _10646;
  float _10647;
  float _10649;
  float _10651;
  float _10657;
  float _10658;
  float _10664;
  bool _10665;
  float _10689;
  float _10694;
  float4 _10697;
  float4 _10702;
  float _10707;
  float _10709;
  float _10710;
  float _10714;
  float _10720;
  float _10721;
  float _10728;
  float _10729;
  float4 _10734;
  float4 _10739;
  float _10743;
  float _10749;
  float _10750;
  float _10751;
  float _10752;
  float _10755;
  float _10758;
  float _10765;
  float _10771;
  bool _10772;
  float _10796;
  float _10801;
  float4 _10802;
  float4 _10806;
  float4 _10816;
  float4 _10820;
  float _10833;
  float _10834;
  float _10835;
  float _10836;
  float _10837;
  float _10838;
  float _10844;
  float _10845;
  float _10846;
  float _10851;
  float _10852;
  float _10854;
  float _10855;
  float _10856;
  float _10857;
  float _10858;
  float _10879;
  float _10880;
  float _10881;
  float _10882;
  float _10883;
  float _10884;
  bool _10885;
  bool _10891;
  float _10927;
  float _10933;
  float _10940;
  float _10945;
  float _10952;
  float _10953;
  float _10954;
  float _10957;
  int _10959;
  float _10971;
  float _10972;
  float _10977;
  float _10978;
  float _10979;
  float _10983;
  float _10986;
  float _10989;
  float _10995;
  float _10996;
  float _10997;
  float _11017;
  float _11018;
  float _11019;
  float _11021;
  float _11048;
  float4 _11049;
  float4 _11053;
  float _11058;
  float _11059;
  float _11069;
  float4 _11073;
  float4 _11077;
  float _11108;
  float4 _11109;
  float4 _11113;
  float4 _11123;
  float4 _11127;
  float _11152;
  float _11153;
  int _11196;
  float _11209;
  float _11210;
  float _11216;
  float _11221;
  float _11222;
  float _11227;
  float _11238;
  float _11239;
  float _11240;
  float _11259;
  float _11260;
  float _11261;
  float _11262;
  float _11263;
  float _11264;
  float _11299;
  float _11302;
  float _11303;
  float _11304;
  float _11306;
  float _11308;
  float _11310;
  float _11311;
  float _11318;
  float _11321;
  float _11322;
  float _11328;
  float _11329;
  float _11330;
  float _11332;
  float _11348;
  float _11350;
  int _11352;
  float _11357;
  float _11360;
  float _11363;
  float _11364;
  float _11365;
  float _11366;
  float _11369;
  float _11392;
  float _11405;
  float _11416;
  float _11418;
  float _11419;
  float _11421;
  float _11431;
  float _11432;
  float _11434;
  float _11435;
  float _11436;
  float _11445;
  float _11448;
  float _11451;
  float _11452;
  float _11458;
  float _11459;
  float _11460;
  float _11462;
  float _11464;
  float _11465;
  float _11484;
  float _11486;
  int _11488;
  float _11492;
  float _11493;
  float _11496;
  float _11497;
  float _11500;
  float _11503;
  float _11506;
  float _11507;
  float _11508;
  float _11509;
  float _11512;
  float _11535;
  float _11548;
  float _11564;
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
    bool __defer_271_10003 = false;
    bool __defer_271_9988 = false;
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
            _1421 = __3__36__0__0__g_texPrecomputedLUTMultiGatherAccum.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1414, _1412, ((1.0f - exp2(-1.1541561f - (dot(float3(_1358, _1359, _1360), float3(_1366, _1367, _1368)) * 4.039546f))) * 1.0280913f)), 0.0f);
            _1426 = _moonDirection.x;
            _1427 = _moonDirection.y;
            _1428 = _moonDirection.z;
            if (_1390) {
              _1451 = ((exp2(log2(saturate((_1364 - _1389) / (1.0f - _1389))) * 0.2f) * 0.4921875f) + 0.50390625f);
            } else {
              _1451 = ((exp2(log2(saturate((_1389 - _1364) / (_1389 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
            }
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
          _5278 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_5275, _5273), 0.0f);
          _5281 = dot(float3(_1358, _1359, _1360), float3(_1663, _1664, _1665));
          if (_5281 > _5250) {
            _5304 = ((exp2(log2(saturate((_5281 - _5250) / (1.0f - _5250))) * 0.2f) * 0.4921875f) + 0.50390625f);
          } else {
            _5304 = ((exp2(log2(saturate((_5250 - _5281) / (_5250 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          }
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
          float _cloudRedFactor = CloudReddeningFactor(_5405, _dawnDuskFactor, false);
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
          float _rndx_cloud_red_2_5552 = CloudReddeningFactor((_5404 * (_5228 + _5373)), _dawnDuskFactor, false);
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
          float _cloudRedFactor3 = CloudReddeningFactor(_5405, _dawnDuskFactor, false);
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
            float _cloudRedFactor4 = CloudReddeningFactor(_5721, _dawnDuskFactor, false);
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
            float _cloudRedFactor5 = CloudReddeningFactor(_5721, _dawnDuskFactor, false);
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
          _5910 = ddy_coarse(_5905) * 0.5f;
          _5911 = ddy_coarse(_5906) * 0.5f;
          _5914 = ddx_coarse(_5905) * 0.5f;
          _5915 = ddx_coarse(_5906) * 0.5f;
          _5916 = mad(-0.57735026f, _5906, _5905);
          _5917 = mad(1.1547005f, _5906, 0.0f);
          _5918 = floor(_5916);
          _5919 = floor(_5917);
          _5920 = frac(_5916);
          _5921 = frac(_5917);
          _5923 = (1.0f - _5920) - _5921;
          _5925 = select((_5923 > -0.0f), 0.0f, 1.0f);
          _5927 = (_5925 * 2.0f) + -1.0f;
          _5934 = _5925 + _5918;
          _5939 = frac(_5934 * 0.1031f);
          _5940 = frac((_5925 + _5919) * 0.103f);
          _5941 = frac(_5934 * 0.0973f);
          _5942 = _5940 + 33.33f;
          _5943 = _5941 + 33.33f;
          _5944 = _5939 + 33.33f;
          _5945 = dot(float3(_5939, _5940, _5941), float3(_5942, _5943, _5944));
          _5946 = _5945 + _5939;
          _5947 = _5945 + _5940;
          _5948 = _5945 + _5941;
          _5959 = __3__36__0__0__g_texCirrus.SampleGrad(__0__95__0__0__g_samplerAnisotropicWrap, float2((frac((_5946 + _5947) * _5948) + _5905), (frac((_5946 + _5948) * _5947) + _5906)), float2(_5914, _5915), float2(_5910, _5911), int2(0, 0));
          _5967 = frac(((_5919 + 1.0f) - _5925) * 0.103f);
          _5969 = dot(float3(_5939, _5967, _5941), float3((_5967 + 33.33f), _5943, _5944));
          _5970 = _5969 + _5939;
          _5971 = _5969 + _5967;
          _5972 = _5969 + _5941;
          _5981 = __3__36__0__0__g_texCirrus.SampleGrad(__0__95__0__0__g_samplerAnisotropicWrap, float2((frac((_5970 + _5971) * _5972) + _5905), (frac((_5970 + _5972) * _5971) + _5906)), float2(_5914, _5915), float2(_5910, _5911), int2(0, 0));
          _5987 = (1.0f - _5925) + _5918;
          _5990 = frac(_5987 * 0.1031f);
          _5991 = frac(_5987 * 0.0973f);
          _5994 = dot(float3(_5990, _5940, _5991), float3(_5942, (_5991 + 33.33f), (_5990 + 33.33f)));
          _5995 = _5994 + _5990;
          _5996 = _5994 + _5940;
          _5997 = _5994 + _5991;
          _6006 = __3__36__0__0__g_texCirrus.SampleGrad(__0__95__0__0__g_samplerAnisotropicWrap, float2((frac((_5995 + _5996) * _5997) + _5905), (frac((_5995 + _5997) * _5996) + _5906)), float2(_5914, _5915), float2(_5910, _5911), int2(0, 0));
          _6020 = exp2(log2(max((-0.0f - (_5923 * _5927)), 0.0f)) * 7.0f);
          _6021 = exp2(log2(max((_5925 - (_5927 * _5921)), 0.0f)) * 7.0f);
          _6022 = exp2(log2(max((_5925 - (_5927 * _5920)), 0.0f)) * 7.0f);
          _6032 = _6020 * (((_5959.x + -1.0f) * 0.6f) + 1.0f);
          _6033 = _6021 * (((_5981.x + -1.0f) * 0.6f) + 1.0f);
          _6034 = _6022 * (((_6006.x + -1.0f) * 0.6f) + 1.0f);
          _6044 = _6020 * (((_5959.y + -1.0f) * 0.6f) + 1.0f);
          _6045 = _6021 * (((_5981.y + -1.0f) * 0.6f) + 1.0f);
          _6046 = _6022 * (((_6006.y + -1.0f) * 0.6f) + 1.0f);
          _6056 = _6020 * (((_5959.z + -1.0f) * 0.6f) + 1.0f);
          _6057 = _6021 * (((_5981.z + -1.0f) * 0.6f) + 1.0f);
          _6058 = _6022 * (((_6006.z + -1.0f) * 0.6f) + 1.0f);
          _6060 = max(dot(float3(_6032, _6033, _6034), float3(1.0f, 1.0f, 1.0f)), 1e-06f);
          _6065 = max(dot(float3(_6044, _6045, _6046), float3(1.0f, 1.0f, 1.0f)), 1e-06f);
          _6070 = max(dot(float3(_6056, _6057, _6058), float3(1.0f, 1.0f, 1.0f)), 1e-06f);
          _6075 = max(dot(float3(_6020, _6021, _6022), float3(1.0f, 1.0f, 1.0f)), 1e-06f);
          _6079 = dot(float3(_5959.x, _5981.x, _6006.x), float3((_6032 / _6060), (_6033 / _6060), (_6034 / _6060)));
          _6080 = dot(float3(_5959.y, _5981.y, _6006.y), float3((_6044 / _6065), (_6045 / _6065), (_6046 / _6065)));
          _6081 = dot(float3(_5959.z, _5981.z, _6006.z), float3((_6056 / _6070), (_6057 / _6070), (_6058 / _6070)));
          _54[0] = _6079;
          _54[1] = _6080;
          _54[2] = _6081;
          _54[3] = dot(float3(_5959.w, _5981.w, _6006.w), float3((_6020 / _6075), (_6021 / _6075), (_6022 / _6075)));
          _6087 = _cloudCirrusDensity;
          _6090 = max(0.01f, ((3.0f - _6087) * 20000.0f));
          _6094 = sqrt((_5892 * _5892) + (_5894 * _5894));
          if (!(_6094 > _6090)) {
            _6102 = (1.0f - cos((1.5707964f / _6090) * _6094));
          } else {
            _6102 = 1.0f;
          }
          _6103 = _6102 * _6087;
          _6104 = _cloudCirrusWeightR;
          _6106 = _cloudCirrusWeightG;
          _6107 = _cloudCirrusWeightB;
          _54[0] = ((_6079 * _6104) * _6103);
          _54[1] = ((_6103 * _6080) * _6106);
          _54[2] = ((_6103 * _6081) * _6107);
          _6132 = ((((sin(mad(_5906, -0.6f, (_5905 * 0.8f)) * 3.03f) * 0.25f) * sin(mad(_5906, 0.8f, (_5905 * 0.6f)) * 3.03f)) + ((sin(_5905 * 1.5f) * 0.5f) * sin(_5906 * 1.5f))) * 1.6000001f) + 1.5f;
          _6135 = (int)(min(max(_6132, 0.0f), 2.0f));
          _6144 = _54[min((uint)(_6135), 3u)];
          _6147 = (((_54[min((uint)(((int)((int)(_6135) + (int)(1)) % (int)(3))), 3u)]) - _6144) * saturate(_6132 - ((float)((int)(_6135))))) + _6144;
          _6148 = _5896 + _159;
          _6149 = _5895 * _5895;
          _6151 = _5897 * _5897;
          _6152 = _6151 + _6149;
          _6154 = sqrt(_6152 + (_6148 * _6148));
          _6155 = _5895 / _6154;
          _6156 = _6148 / _6154;
          _6157 = _5897 / _6154;
          _6158 = _6154 - _5858;
          if (_6158 > 0.0f) {
            _6161 = dot(float3(_6155, _6156, _6157), float3(_132, _133, _134));
            _6163 = _sunDirection.x;
            _6164 = _sunDirection.y;
            _6165 = _sunDirection.z;
            _6168 = _atmosphereThickness;
            _6171 = min(max(_6158, 16.0f), (_6168 + -16.0f));
            _6179 = max(_6171, 0.0f);
            _6186 = (-0.0f - sqrt((_6179 + (_5858 * 2.0f)) * _6179)) / (_6179 + _5858);
            _6187 = (_6161 > _6186);
            if (_6187) {
              _6209 = ((exp2(log2(saturate((_6161 - _6186) / (1.0f - _6186))) * 0.2f) * 0.4921875f) + 0.50390625f);
            } else {
              _6209 = ((exp2(log2(saturate((_6186 - _6161) / (_6186 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
            }
            _6211 = (exp2(log2(saturate((_6171 + -16.0f) / (_6168 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f;
            _6219 = __3__36__0__0__g_texPrecomputedLUTMultiGatherAccum.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_6211, _6209, ((1.0f - exp2(-1.1541561f - (dot(float3(_6155, _6156, _6157), float3(_6163, _6164, _6165)) * 4.039546f))) * 1.0280913f)), 0.0f);
            _6224 = _moonDirection.x;
            _6225 = _moonDirection.y;
            _6226 = _moonDirection.z;
            if (_6187) {
              _6249 = ((exp2(log2(saturate((_6161 - _6186) / (1.0f - _6186))) * 0.2f) * 0.4921875f) + 0.50390625f);
            } else {
              _6249 = ((exp2(log2(saturate((_6186 - _6161) / (_6186 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
            }
            _6255 = __3__36__0__0__g_texPrecomputedLUTMultiGatherAccum.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_6211, _6249, ((1.0f - exp2(-1.1541561f - (dot(float3(_6155, _6156, _6157), float3(_6224, _6225, _6226)) * 4.039546f))) * 1.0280913f)), 0.0f);
            _6263 = _6219.x;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _6264 = _6219.y;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _6265 = _6219.z;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _6266 = (_6255.x * 0.25f);  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _6267 = (_6255.y * 0.25f);  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _6268 = (_6255.z * 0.25f);  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
          } else {
            _6263 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _6264 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _6265 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _6266 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _6267 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
            _6268 = 0.0f;  // [sem: _3__36__0__0__g_texPrecomputedLUTMultiGatherAccum_sampleLod_derived]
          }
          _6270 = _moonDirection.x;
          _6271 = _moonDirection.y;
          _6272 = _moonDirection.z;
          _6274 = _sunDirection.x;
          _6275 = _sunDirection.y;
          _6276 = _sunDirection.z;
          _6277 = max(_6158, 0.01f);
          _6278 = -0.0f - _6277;
          _6280 = _rayleighScaledHeight;
          _6282 = _mieScaledHeight;
          _6287 = exp2((_6278 / _6280) * 1.442695f);
          _6288 = exp2((_6278 / _6282) * 1.442695f);
          _6290 = _viewPos.x;
          _6291 = _viewPos.z;
          _6292 = _5895 - _6290;
          _6293 = _5897 - _6291;
          _6296 = (_6292 * _6292) + (_6293 * _6293);
          _6297 = sqrt(_6296);
          _6299 = _cloudAltitude;
          _6303 = max(((_6297 * _6297) + -400000.0f), 0.0f) * 1e-06f;
          _6304 = _6299 - _6303;
          _6306 = _cloudAlpha;
          _6308 = _cloudDetailScale;
          _6309 = _6308 * 0.004f;
          _6310 = _cloudDetailRatio;
          _6311 = _cloudBaseScale;
          _6312 = _6311 * 0.0004f;
          _6313 = _cloudBaseContrast;
          _6315 = _cloudThickness;
          _6316 = _5896 + _5858;
          _6323 = (((-0.0f - _5858) - _6304) + sqrt(_6152 + (_6316 * _6316))) / _6315;
          if (!or((_6323 < 0.0f), (_6323 > 1.0f))) {
            _6330 = _cloudBaseDensity;
            _6335 = _cloudSeed;
            _6337 = _time.x;
            _6338 = _cloudFlow;
            _6339 = _cloudScrollMultiplier;
            _6343 = (((_6338 * 0.001f) * _6339) * _6337) + _6335;
            _6344 = _5896 - _6304;
            _6345 = _6312 * _5895;
            _6347 = _6312 * _5897;
            _6348 = (_6312 * _6344) - _6343;
            _6349 = _6311 * -0.0019999999f;
            _6350 = _6349 * _5901;
            _6351 = _6349 * _5902;
            _6358 = _6312 * _5901;
            _6359 = _6312 * _5902;
            _6362 = (_6358 * -0.9863413f) - (_6359 * 0.3600427f);
            _6365 = (_6358 * 0.3600427f) - (_6359 * 0.9863413f);
            _6379 = 1.0f - sqrt(saturate((1.0f - _6323) * 1.4285715f));
            _6381 = saturate(_6323 * 10.0f);  // [sem: expr_sat]
            _6385 = max((_6379 * 0.5f), ((_6379 * _6379) * _6379));
            _6386 = (_6313 * 10.0f) + 1.0f;
            _6387 = (saturate((_6330 * 0.5f) + 0.175f) * 3.0f) + -1.55f;
            _6397 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_6345 * 0.7f) + 0.37f) + _6362), (_6348 + 0.29f), (((_6347 * 0.7f) + 0.71f) + _6365)), 0.0f)).x) + -0.5f) + (_6387 / _6386)) * ((_6313 * 12.857142f) + 1.2857143f)) - _6385) * _6381;
            _6404 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_6350 + _6345), _6348, (_6351 + _6347)), 0.0f)).x) + -0.5f) * _6386) + _6387) - _6385) * _6381;
            if (!and((_6397 <= 0.0f), (_6404 <= 0.0f))) {
              _6409 = _6309 * _5895;
              _6411 = _6309 * _5897;
              _6412 = _6309 / _6312;
              _6417 = (_6309 * _6344) - (_6412 * _6343);
              _6426 = saturate(max((_6297 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
              _6428 = 1.884f - (_6426 * 1.413f);
              _6429 = _6428 * _6309;
              _6430 = _6429 * _5895;
              _6432 = _6429 * _5897;
              _6436 = -1.2355001f - (_6426 * 0.7065f);
              _6437 = _6358 * _6436;
              _6438 = _6359 * _6436;
              _6446 = (_6429 * _6344) - ((_6343 * 4.355f) * _6412);
              _6453 = (saturate(_6323 * 4.0f) * 0.8f) + 0.2f;
              _6454 = _6362 * 1.4285715f;
              _6455 = _6365 * 1.4285715f;
              [branch]
              if (_6397 > 0.0f) {
                _6478 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_6412 * _6454) + _6409), _6417, ((_6412 * _6455) + _6411)), 0.0f)).x)) * _6453) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_6437 + (_6428 * _6454)) * _6412) + _6430), _6446, (((_6438 + (_6428 * _6455)) * _6412) + _6432)), 0.0f)).x));
              } else {
                _6478 = 0.0f;
              }
              _6479 = _6478 * _6310;
              _6486 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_6412 * _6350) + _6409), _6417, ((_6412 * _6351) + _6411)), 0.0f)).x)) * _6310) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_6437 + (_6428 * _6350)) * _6412) + _6430), _6446, (((_6438 + (_6428 * _6351)) * _6412) + _6432)), 0.0f)).x)) * _6453;
              _6497 = ((1.0f - ((1.0f - saturate((_6404 - _6486) / (1.0f - _6486))) * (1.0f - saturate((_6397 - _6479) / (1.0f - _6479))))) * _6306);
            } else {
              _6497 = 0.0f;
            }
          } else {
            _6497 = 0.0f;
          }
          _6498 = _cloudFadeRange;
          if (_6498 > 1e-05f) {
            _6501 = _cloudNear;
            _6509 = saturate((((1.0f - _6501) * _6297) / max(1e-05f, _6498)) + _6501);  // [sem: expr_sat]
          } else {
            _6509 = 1.0f;  // [sem: expr_sat]
          }
          _6512 = _cloudDensityVolumeInfo.x;
          _6514 = select(((uint)_6512 < (uint)17), _6512, 0);
          if (!or((_515 == 0), (_6514 == 0))) {
            _6519 = _cloudDensityVolumeInfo.y;
            _6521 = ((_6519 & 32) != 0);
            _6523 = 0.0f;
            _6524 = 0;
            while(true) {
              if ((uint)_6524 < (uint)_6514) {
                if (!((((int)((uint)(1) << _6524)) & _515) == 0)) {
                  _6533 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6524]._relativeWorldToLocal)[0].x;
                  _6534 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6524]._relativeWorldToLocal)[1].x;
                  _6535 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6524]._relativeWorldToLocal)[2].x;
                  _6537 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6524]._relativeWorldToLocal)[0].y;
                  _6538 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6524]._relativeWorldToLocal)[1].y;
                  _6539 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6524]._relativeWorldToLocal)[2].y;
                  _6541 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6524]._relativeWorldToLocal)[0].z;
                  _6542 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6524]._relativeWorldToLocal)[1].z;
                  _6543 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6524]._relativeWorldToLocal)[2].z;
                  _6545 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6524]._relativeWorldToLocal)[0].w;
                  _6546 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6524]._relativeWorldToLocal)[1].w;
                  _6547 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_6524]._relativeWorldToLocal)[2].w;
                  _6551 = mad(_6541, _5897, mad(_6537, _5896, (_6533 * _5895))) + _6545;
                  _6555 = mad(_6542, _5897, mad(_6538, _5896, (_6534 * _5895))) + _6546;
                  _6559 = mad(_6543, _5897, mad(_6539, _5896, (_6535 * _5895))) + _6547;
                  _6561 = abs(_6555);
                  _6567 = max((abs(_6551) + -0.5f), max((_6561 + -0.5f), (abs(_6559) + -0.5f)));
                  if (!(_6567 >= 0.0f)) {
                    _6571 = __3__37__0__0__g_cloudDensityVolumes[_6524]._shapeParameter.y;
                    _6574 = max((saturate(_6571) * 0.5f), 0.0001f);
                    _6577 = saturate((_6574 + _6567) / _6574);  // [sem: expr_sat]
                    _6582 = 1.0f - ((_6577 * _6577) * (3.0f - (_6577 * 2.0f)));
                    if (!(_6582 <= 0.0f)) {
                      bool __defer_6584_6610 = false;
                      if (!(_6521) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_6551 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_6555 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_6559 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_6524)) << 3))), 0))).x) > 0.5f)) {
                        __defer_6584_6610 = true;
                      } else {
                        _6952 = _6523;
                      }
                      if (__defer_6584_6610) {
                        _6611 = __3__37__0__0__g_cloudDensityVolumes[_6524]._shapeParameter.x;
                        _6612 = __3__37__0__0__g_cloudDensityVolumes[_6524]._shapeParameter.z;
                        _6613 = __3__37__0__0__g_cloudDensityVolumes[_6524]._shapeParameter.w;
                        _6615 = __3__37__0__0__g_cloudDensityVolumes[_6524]._macroNoiseParameter.x;
                        _6616 = __3__37__0__0__g_cloudDensityVolumes[_6524]._macroNoiseParameter.y;
                        _6617 = __3__37__0__0__g_cloudDensityVolumes[_6524]._macroNoiseParameter.z;
                        _6618 = __3__37__0__0__g_cloudDensityVolumes[_6524]._macroNoiseParameter.w;
                        _6620 = __3__37__0__0__g_cloudDensityVolumes[_6524]._detailNoiseParameter.x;
                        _6621 = __3__37__0__0__g_cloudDensityVolumes[_6524]._detailNoiseParameter.y;
                        _6622 = __3__37__0__0__g_cloudDensityVolumes[_6524]._detailNoiseParameter.z;
                        _6623 = __3__37__0__0__g_cloudDensityVolumes[_6524]._detailNoiseParameter.w;
                        _6625 = __3__37__0__0__g_cloudDensityVolumes[_6524]._modeParameter.x;
                        _6626 = __3__37__0__0__g_cloudDensityVolumes[_6524]._modeParameter.y;
                        _6628 = __3__37__0__0__g_cloudDensityVolumes[_6524]._vortexParameter.x;
                        _6629 = __3__37__0__0__g_cloudDensityVolumes[_6524]._vortexParameter.y;
                        _6630 = __3__37__0__0__g_cloudDensityVolumes[_6524]._vortexParameter.z;
                        _6631 = __3__37__0__0__g_cloudDensityVolumes[_6524]._vortexParameter.w;
                        _6633 = __3__37__0__0__g_cloudDensityVolumes[_6524]._spiralParameter.x;
                        _6634 = __3__37__0__0__g_cloudDensityVolumes[_6524]._spiralParameter.y;
                        _6635 = __3__37__0__0__g_cloudDensityVolumes[_6524]._spiralParameter.z;
                        _6636 = __3__37__0__0__g_cloudDensityVolumes[_6524]._spiralParameter.w;
                        _6638 = __3__37__0__0__g_cloudDensityVolumes[_6524]._animationParameter.x;
                        _6639 = __3__37__0__0__g_cloudDensityVolumes[_6524]._animationParameter.y;
                        _6640 = __3__37__0__0__g_cloudDensityVolumes[_6524]._animationParameter.z;
                        _6641 = __3__37__0__0__g_cloudDensityVolumes[_6524]._animationParameter.w;
                        _6643 = __3__37__0__0__g_cloudDensityVolumes[_6524]._flowParameter.x;
                        _6644 = __3__37__0__0__g_cloudDensityVolumes[_6524]._flowParameter.y;
                        _6645 = __3__37__0__0__g_cloudDensityVolumes[_6524]._flowParameter.z;
                        _6647 = __3__37__0__0__g_cloudDensityVolumes[_6524]._tornadoParameter.x;
                        _6648 = __3__37__0__0__g_cloudDensityVolumes[_6524]._tornadoParameter.y;
                        _6649 = __3__37__0__0__g_cloudDensityVolumes[_6524]._tornadoParameter.z;
                        _6650 = __3__37__0__0__g_cloudDensityVolumes[_6524]._tornadoParameter.w;
                        bool __defer_6610_6687 = false;
                        if (_6521) {
                          __defer_6610_6687 = true;
                        } else {
                          _6656 = (max(_6616, 0.0f) * 0.5f) + (max(_6613, 0.0001f) - _6612);
                          if (_6625 == 1) {
                            _6678 = (((_6656 + 1.001f) + max(_6638, 0.0f)) + (max(_6631, 0.0f) * 0.5f));
                            _6679 = (1.0f / max(max(_6634, _6635), 0.0001f));
                          } else {
                            if (_6625 == 2) {
                              _6678 = ((_6656 + 0.001f) + max(max(_6647, _6648), 0.0001f));
                              _6679 = 0.0f;
                            } else {
                              _6678 = (_6656 + 1.001f);
                              _6679 = 1.0f;
                            }
                          }
                          _6680 = _6678 * 0.5f;
                          _6681 = _6679 * _6555;
                          if (_6680 > 0.0f) {
                            if (dot(float3(_6551, _6681, _6559), float3(_6551, _6681, _6559)) < (_6680 * _6680)) {
                              __defer_6610_6687 = true;
                            } else {
                              _6952 = _6523;
                            }
                          } else {
                            _6952 = _6523;
                          }
                        }
                        if (__defer_6610_6687) {
                          _6689 = _time.x;
                          _6694 = sqrt((_6559 * _6559) + (_6551 * _6551)) * 2.0f;
                          _6698 = saturate(1.0f - (_6694 / max(_6629, 0.0001f)));  // [sem: expr_sat]
                          _6699 = _6689 * _6641;
                          _6700 = (_6625 == 1);
                          _6701 = (_6625 == 2);
                          bool __defer_6687_6811 = false;
                          bool __defer_6687_6800 = false;
                          if (_6700) {
                            _6778 = exp2(log2(_6698) * max(_6636, 0.0001f));
                            _6780 = max(_6635, 0.0001f);
                            _6784 = _6555 / (((max(_6634, 0.0001f) - _6780) * _6778) + _6780);
                            _6791 = (((_6698 * _6698) * _6628) * ((_6694 * _6630) + _6555)) - (_6698 * _6699);
                            _6792 = sin(_6791);
                            _6793 = cos(_6791);
                            _6796 = (_6793 * _6551) - (_6792 * _6559);
                            _6799 = (_6793 * _6559) + (_6792 * _6551);
                            if (_6701) {
                              _6801 = 0.0f;
                              _6802 = 1.0f;
                              _6803 = _6778;
                              _6804 = _6698;
                              _6805 = _6796;
                              _6806 = _6784;
                              _6807 = _6799;
                              __defer_6687_6800 = true;
                            } else {
                              _6812 = _6778;
                              _6813 = _6796;
                              _6814 = _6784;
                              _6815 = _6799;
                              __defer_6687_6811 = true;
                            }
                          } else {
                            if (_6701) {
                              _6705 = saturate(_6555 + 0.5f);  // [sem: expr_sat]
                              _6711 = max(_6647, 0.0001f);
                              _6714 = ((max(_6648, 0.0001f) - _6711) * exp2(log2(_6705) * max(_6649, 0.0001f))) + _6711;
                              _6716 = atan(_6559 / _6551);
                              _6719 = (_6551 < 0.0f);
                              _6720 = (_6551 == 0.0f);
                              _6721 = (_6559 >= 0.0f);
                              _6722 = (_6559 < 0.0f);
                              _6732 = max(((float)((uint)((uint)(_6626)))), 1.0f);
                              _6733 = _6705 * _6630;
                              _6744 = _6714 * _6623;
                              _6746 = max((_6714 - _6744), 0.0f);
                              _6747 = _6694 - _6746;
                              _6748 = _6746 * (acos(min(max(cos(((((_6733 * -6.2831855f) - _6699) + select(and(_6720, _6721), 1.5707964f, select(and(_6720, _6722), -1.5707964f, select(and(_6719, _6722), (_6716 + -3.1415927f), select(and(_6719, _6721), (_6716 + 3.1415927f), _6716))))) * _6732) + _6633), -1.0f), 1.0f)) / _6732);
                              _6753 = _6694 - _6714;
                              _6762 = saturate(1.0f - (_6694 / _6714));  // [sem: expr_sat]
                              _6765 = ((_6762 + _6733) * _6628) - _6699;
                              _6766 = sin(_6765);
                              _6767 = cos(_6765);
                              _6801 = ((saturate(_6631) * (((-0.0f - _6753) - _6744) + sqrt((_6747 * _6747) + (_6748 * _6748)))) + _6753);
                              _6802 = _6714;
                              _6803 = 0.0f;
                              _6804 = _6762;
                              _6805 = ((_6767 * _6551) - (_6766 * _6559));
                              _6806 = _6555;
                              _6807 = ((_6767 * _6559) + (_6766 * _6551));
                              __defer_6687_6800 = true;
                            } else {
                              _6812 = 0.0f;
                              _6813 = _6551;
                              _6814 = _6555;
                              _6815 = _6559;
                              __defer_6687_6811 = true;
                            }
                          }
                          if (__defer_6687_6800) {
                            _6827 = _6802;
                            _6828 = _6803;
                            _6829 = _6804;
                            _6830 = _6805;
                            _6831 = _6806;
                            _6832 = _6807;
                            _6833 = max(_6801, ((_6561 * 2.0f) + -1.0f));
                          }
                          if (__defer_6687_6811) {
                            _6816 = _6813 * 2.0f;
                            _6817 = _6814 * 2.0f;
                            _6818 = _6815 * 2.0f;
                            _6827 = 1.0f;
                            _6828 = _6812;
                            _6829 = _6698;
                            _6830 = _6813;
                            _6831 = _6814;
                            _6832 = _6815;
                            _6833 = (sqrt(((_6817 * _6817) + (_6816 * _6816)) + (_6818 * _6818)) + -1.0f);
                          }
                          if (_6616 > 0.0f) {
                            _6836 = _6689 * _6639;
                            _6840 = max(_6615, 0.0001f);
                            _6858 = (_6833 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_6836 * _6643) + _6617) + (_6840 * _6830)), (((_6836 * _6644) + _6618) + (_6840 * _6831)), (((_6836 * _6645) + _6622) + (_6840 * _6832))), 0.0f)).x) + -0.5f) * _6616));
                          } else {
                            _6858 = _6833;
                          }
                          if (and(_6700, (_6631 > 0.0f))) {
                            _6863 = atan(_6559 / _6551);
                            _6866 = (_6551 < 0.0f);
                            _6867 = (_6551 == 0.0f);
                            _6868 = (_6559 >= 0.0f);
                            _6869 = (_6559 < 0.0f);
                            _6891 = (_6858 - (((_6631 * 0.5f) * _6829) * cos(((((_6694 * _6630) - _6699) + select(and(_6867, _6868), 1.5707964f, select(and(_6867, _6869), -1.5707964f, select(and(_6866, _6869), (_6863 + -3.1415927f), select(and(_6866, _6868), (_6863 + 3.1415927f), _6863))))) * max(((float)((uint)((uint)(_6626)))), 1.0f)) + _6633)));
                          } else {
                            _6891 = _6858;
                          }
                          if (and(_6701, (_6650 > 0.0f))) {
                            _6899 = max(_6891, ((_6827 * _6650) - _6694));
                          } else {
                            _6899 = _6891;
                          }
                          _6901 = max(_6613, 0.0001f);
                          _6907 = saturate((((_6612 - (_6828 * _6638)) + _6899) + _6901) / (_6901 * 2.0f));  // [sem: expr_sat]
                          _6912 = 1.0f - ((_6907 * _6907) * (3.0f - (_6907 * 2.0f)));
                          if (!or((_6912 >= 1.0f), or((_6621 <= 0.0f), (_6912 <= 0.0f)))) {
                            _6919 = _6689 * _6640;
                            _6923 = max(_6620, 0.0001f);
                            _6947 = saturate(_6912 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_6919 * _6643) + _6617) + (_6923 * _6830)), (((_6919 * _6644) + _6618) + (_6923 * _6831)), (((_6919 * _6645) + _6622) + (_6923 * _6832))), 0.0f)).x) * _6621) * saturate(1.0f - abs((_6912 * 2.0f) + -1.0f))));
                          } else {
                            _6947 = _6912;  // [sem: expr_sat]
                          }
                          _6952 = (((_6582 * _6611) * _6947) + _6523);
                        }
                      }
                    } else {
                      _6952 = _6523;
                    }
                  } else {
                    _6952 = _6523;
                  }
                } else {
                  _6952 = _6523;
                }
                _6953 = (int)(_6524) + (int)(1);
                if ((uint)_6953 < (uint)16) {
                  _6523 = _6952;
                  _6524 = _6953;
                  continue;
                } else {
                  _6956 = _6952;
                }
              } else {
                _6956 = _6523;
              }
              break;
              break;
            }
            _6959 = saturate(_6956);  // [sem: _6956_sat]
          } else {
            _6959 = 0.0f;  // [sem: _6956_sat]
          }
          _6962 = _viewPos.y;
          _6963 = _5896 - _6962;
          _6966 = sqrt(_6296 + (_6963 * _6963));
          _6970 = _heightFogScale;
          _6972 = max(1e-06f, (_6970 * 0.0025f));
          _6973 = _6972 * _5901;
          _6974 = _6972 * _5902;
          _6975 = _6972 * _5895;
          _6976 = _6972 * _5896;
          _6977 = _6972 * _5897;
          _6998 = __3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_6975 * 6.393882f) - (_6973 * 1.871f)), (_6976 * 6.393882f), ((_6977 * 6.393882f) - (_6974 * 1.871f))), 0.0f);
          _7004 = _heightFogNoiseRange_reserved.x;
          _7006 = saturate(1.0f - _7004);  // [sem: expr_sat]
          _7011 = _heightFogBaseline;
          _7014 = _heightFogFalloff;
          _7019 = _heightFogDensity;
          _7023 = (((saturate(_6966 * 0.0078125f) * 2.0f) * exp2((_7014 * -0.14426951f) * max(0.001f, (_6277 - _7011)))) * ((((1.0f - _7006) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_6975 * 0.5127f) - _6973), (_6976 * 0.5127f), ((_6977 * 0.5127f) - _6974)), 0.0f)).x))) * (((0.5f - _6998.x) * saturate((_6966 + -300.0f) * 0.0025f)) + _6998.x)) + _7006)) * _7019;
          _7024 = _5896 - _6299;
          _7026 = (_7024 + _6303) / _6315;
          _7029 = or((_6275 > 0.0f), (_6275 > _6271));
          _7030 = select(_7029, _6274, _6270);
          _7031 = select(_7029, _6275, _6271);
          _7032 = select(_7029, _6276, _6272);
          _7033 = (_7031 > 0.0f);
          _7042 = ((0.5f - (((float)((int)((int)((int)(uint)(_7033)) - (int)((int)(uint)((int)(_7031 < 0.0f)))))) * 0.5f)) * _6315) + _6304;
          if (_5896 < _6304) {
            _7045 = dot(float3(0.0f, 1.0f, 0.0f), float3(_7030, _7031, _7032));
            _7051 = select((abs(_7045) < 1e-08f), 1e+08f, ((_7042 - dot(float3(0.0f, 1.0f, 0.0f), float3(_5895, _5896, _5897))) / _7045));
            _7057 = ((_7051 * _7030) + _5895);
            _7058 = _7042;
            _7059 = ((_7051 * _7032) + _5897);
          } else {
            _7057 = _5895;
            _7058 = _5896;
            _7059 = _5897;
          }
          _7072 = _cloudScatteringCoefficient;
          _7073 = _distanceScale;
          _7074 = _7072 / _7073;
          _7079 = abs(_7031);
          _7081 = saturate(_7079 * 4.0f);  // [sem: expr_sat]
          _7083 = (_7081 * _7081) * exp2(((_7073 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3((((_7057 - _6290) * 5e-05f) + 0.5f), ((_7058 - _6299) / _6315), (((_7059 - _6291) * 5e-05f) + 0.5f)), 0.0f)).x)) * _7074);
          _7089 = ((1.0f - _7083) * saturate((_7024 - _6315) * 0.1f)) + _7083;
          _7092 = -0.0f - _7074;
          _7093 = (log2(_7089) * 0.6931472f) / _7092;
          _7097 = (log2(max(_7089, 0.5f)) * 0.6931472f) / _7092;
          bool __branch_chain_7056;
          if (and((_7026 >= 0.0f), (_7026 <= 1.0f))) {
            _7104 = 16;
            __branch_chain_7056 = true;
          } else {
            if (_6959 > 0.001f) {
              _7104 = 8;
              __branch_chain_7056 = true;
            } else {
              _9557 = _7093;
              _9558 = _7097;
              __branch_chain_7056 = false;
            }
          }
          if (__branch_chain_7056) {
            if (saturate(_6959 + (_6509 * _6497)) > 0.001f) {
              _7108 = _cloudDensityVolumeInfo.y;
              if (or((!(_6959 > 0.001f)), ((_7104 & _7108) == 0))) {
                _7202 = (_5896 - _6304) / _6315;
                if (and(and((_7202 >= 0.0f), (_7202 <= 1.0f)), (_7079 > 0.001f))) {
                  _7217 = min(300.0f, (((_6304 - _5896) + select(_7033, _6315, 0.0f)) / _7031));
                } else {
                  _7217 = 300.0f;
                }
                if (!((uint)((int)((uint)((uint)(_6512)) + (uint)(-1))) > (uint)15)) {
                  if ((_7108 & 1) == 0) {
                    _7422 = 0.0f;
                    _7423 = 3.4028235e+38f;
                    _7424 = ((int)((uint)((uint)(1) << (_6512 & 31)) + (uint)(-1)));
                  } else {
                    _7229 = 0;
                    _7230 = 3.4028235e+38f;
                    _7231 = 0.0f;
                    _7232 = 0;
                    while(true) {
                      if ((uint)_7229 < (uint)_6512) {
                        _7237 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7229]._relativeWorldToLocal)[0].x;
                        _7238 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7229]._relativeWorldToLocal)[1].x;
                        _7239 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7229]._relativeWorldToLocal)[2].x;
                        _7241 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7229]._relativeWorldToLocal)[0].y;
                        _7242 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7229]._relativeWorldToLocal)[1].y;
                        _7243 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7229]._relativeWorldToLocal)[2].y;
                        _7245 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7229]._relativeWorldToLocal)[0].z;
                        _7246 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7229]._relativeWorldToLocal)[1].z;
                        _7247 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7229]._relativeWorldToLocal)[2].z;
                        _7249 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7229]._relativeWorldToLocal)[0].w;
                        _7250 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7229]._relativeWorldToLocal)[1].w;
                        _7251 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7229]._relativeWorldToLocal)[2].w;
                        _7255 = mad(_7245, _5897, mad(_7241, _5896, (_7237 * _5895))) + _7249;
                        _7259 = mad(_7246, _5897, mad(_7242, _5896, (_7238 * _5895))) + _7250;
                        _7263 = mad(_7247, _5897, mad(_7243, _5896, (_7239 * _5895))) + _7251;
                        _7266 = mad(_7245, _7032, mad(_7241, _7031, (_7237 * _7030)));
                        _7269 = mad(_7246, _7032, mad(_7242, _7031, (_7238 * _7030)));
                        _7272 = mad(_7247, _7032, mad(_7243, _7031, (_7239 * _7030)));
                        _7273 = abs(_7266);
                        bool __defer_7234_7278 = false;
                        if (!(_7273 < 1e-06f) || !(abs(_7255) > 0.5f)) {
                          __defer_7234_7278 = true;
                        } else {
                          _7412 = _7230;
                          _7413 = _7231;
                          _7414 = _7232;
                        }
                        if (__defer_7234_7278) {
                          _7279 = abs(_7269);
                          bool __defer_7278_7284 = false;
                          if (!(_7279 < 1e-06f) || !(abs(_7259) > 0.5f)) {
                            __defer_7278_7284 = true;
                          } else {
                            _7412 = _7230;
                            _7413 = _7231;
                            _7414 = _7232;
                          }
                          if (__defer_7278_7284) {
                            _7285 = abs(_7272);
                            bool __defer_7284_7290 = false;
                            if (!(_7285 < 1e-06f) || !(abs(_7263) > 0.5f)) {
                              __defer_7284_7290 = true;
                            } else {
                              _7412 = _7230;
                              _7413 = _7231;
                              _7414 = _7232;
                            }
                            if (__defer_7284_7290) {
                              _7300 = max(_7273, 1e-06f) * select((_7266 < 0.0f), -1.0f, 1.0f);
                              _7301 = max(_7279, 1e-06f) * select((_7269 < 0.0f), -1.0f, 1.0f);
                              _7302 = max(_7285, 1e-06f) * select((_7272 < 0.0f), -1.0f, 1.0f);
                              _7306 = (-0.5f - _7255) / _7300;
                              _7307 = (-0.5f - _7259) / _7301;
                              _7308 = (-0.5f - _7263) / _7302;
                              _7312 = (0.5f - _7255) / _7300;
                              _7313 = (0.5f - _7259) / _7301;
                              _7314 = (0.5f - _7263) / _7302;
                              _7325 = max(max(max(min(_7306, _7312), min(_7307, _7313)), min(_7308, _7314)), 0.0f);
                              _7326 = min(min(min(max(_7306, _7312), max(_7307, _7313)), max(_7308, _7314)), 3.4028235e+38f);
                              if (!(_7326 < _7325)) {
                                _7330 = __3__37__0__0__g_cloudDensityVolumes[_7229]._shapeParameter.z;
                                _7331 = __3__37__0__0__g_cloudDensityVolumes[_7229]._shapeParameter.w;
                                _7333 = __3__37__0__0__g_cloudDensityVolumes[_7229]._macroNoiseParameter.y;
                                _7335 = __3__37__0__0__g_cloudDensityVolumes[_7229]._modeParameter.x;
                                _7338 = __3__37__0__0__g_cloudDensityVolumes[_7229]._tornadoParameter.x;
                                _7339 = __3__37__0__0__g_cloudDensityVolumes[_7229]._tornadoParameter.y;
                                _7344 = (max(_7333, 0.0f) * 0.5f) + (max(_7331, 0.0001f) - _7330);
                                if (_7335 == 1) {
                                  _7349 = __3__37__0__0__g_cloudDensityVolumes[_7229]._animationParameter.x;
                                  _7350 = __3__37__0__0__g_cloudDensityVolumes[_7229]._spiralParameter.z;
                                  _7351 = __3__37__0__0__g_cloudDensityVolumes[_7229]._spiralParameter.y;
                                  _7353 = __3__37__0__0__g_cloudDensityVolumes[_7229]._vortexParameter.w;
                                  _7372 = (((_7344 + 1.001f) + max(_7349, 0.0f)) + (max(_7353, 0.0f) * 0.5f));
                                  _7373 = (1.0f / max(max(_7351, _7350), 0.0001f));
                                } else {
                                  if (_7335 == 2) {
                                    _7372 = ((_7344 + 0.001f) + max(max(_7338, _7339), 0.0001f));
                                    _7373 = 0.0f;
                                  } else {
                                    _7372 = (_7344 + 1.001f);
                                    _7373 = 1.0f;
                                  }
                                }
                                _7374 = _7372 * 0.5f;
                                if (!(_7374 <= 0.0f)) {
                                  _7377 = _7373 * _7259;
                                  _7378 = _7373 * _7269;
                                  _7379 = dot(float3(_7266, _7378, _7272), float3(_7266, _7378, _7272));
                                  _7382 = dot(float3(_7255, _7377, _7263), float3(_7255, _7377, _7263)) - (_7374 * _7374);
                                  bool __defer_7376_7402 = false;
                                  if (_7379 < 1e-12f) {
                                    _7403 = (_7382 < 0.0f);
                                    _7404 = _7325;
                                    _7405 = _7326;
                                    __defer_7376_7402 = true;
                                  } else {
                                    _7387 = dot(float3(_7255, _7377, _7263), float3(_7266, _7378, _7272));
                                    _7390 = (_7387 * _7387) - (_7382 * _7379);
                                    if (!(_7390 < 0.0f)) {
                                      _7393 = sqrt(_7390);
                                      _7397 = max(_7325, (((-0.0f - _7387) - _7393) / _7379));
                                      _7400 = min(_7326, ((_7393 - _7387) / _7379));
                                      _7403 = (_7400 >= _7397);
                                      _7404 = _7397;
                                      _7405 = _7400;
                                      __defer_7376_7402 = true;
                                    } else {
                                      _7412 = _7230;
                                      _7413 = _7231;
                                      _7414 = _7232;
                                    }
                                  }
                                  if (__defer_7376_7402) {
                                    if (_7403) {
                                      _7412 = min(_7230, _7404);
                                      _7413 = max(_7231, _7405);
                                      _7414 = ((int)(_7232) | (int)((int)((uint)(1) << _7229)));
                                    } else {
                                      _7412 = _7230;
                                      _7413 = _7231;
                                      _7414 = _7232;
                                    }
                                  }
                                } else {
                                  _7412 = _7230;
                                  _7413 = _7231;
                                  _7414 = _7232;
                                }
                              } else {
                                _7412 = _7230;
                                _7413 = _7231;
                                _7414 = _7232;
                              }
                            }
                          }
                        }
                        _7415 = (int)(_7229) + (int)(1);
                        if ((uint)_7415 < (uint)16) {
                          _7229 = _7415;
                          _7230 = _7412;
                          _7231 = _7413;
                          _7232 = _7414;
                          continue;
                        } else {
                          _7418 = _7412;
                          _7419 = _7413;
                          _7420 = _7414;
                        }
                      } else {
                        _7418 = _7230;
                        _7419 = _7231;
                        _7420 = _7232;
                      }
                      _7422 = _7418;
                      _7423 = _7419;
                      _7424 = _7420;
                      break;
                    }
                  }
                } else {
                  _7422 = 3.4028235e+38f;
                  _7423 = 0.0f;
                  _7424 = 0;
                }
                _7425 = _7217 * 0.2f;
                _7429 = _7217 * 0.1f;
                _7436 = _climateTextureOnePixelMeter.x;
                _7437 = _climateTextureOnePixelMeter.y;
                _7449 = 0.0f;
                _7450 = _7425;
                _7451 = (_7425 * _7030);
                _7452 = (_7425 * _7031);
                _7453 = (_7425 * _7032);
                _7454 = _7429;
                _7455 = ((_7429 * _7030) + _5895);
                _7456 = ((_7429 * _7031) + _5896);
                _7457 = ((_7429 * _7032) + _5897);
                _7458 = 0;
                while(true) {
                  _7462 = select(and((_7454 >= _7422), (_7454 <= _7423)), _7424, 0);
                  _7463 = _7456 + _5858;
                  _7467 = (_7457 * _7457) + (_7455 * _7455);
                  _7471 = _earthRadius;
                  _7472 = -0.0f - _7471;
                  _7473 = sqrt(_7467 + (_7463 * _7463)) - _7471;
                  _7475 = _viewPos.x;
                  _7476 = _viewPos.z;
                  _7477 = _7455 - _7475;
                  _7478 = _7457 - _7476;
                  _7482 = sqrt((_7477 * _7477) + (_7478 * _7478));
                  _7484 = _cloudAltitude;
                  _7488 = max(((_7482 * _7482) + -400000.0f), 0.0f) * 1e-06f;
                  _7492 = _cloudThickness;
                  _7493 = ((_7473 - _7484) + _7488) / _7492;
                  _7494 = (_7462 == 0);
                  bool __defer_7448_8190 = false;
                  bool __defer_7448_7507 = false;
                  if (!(_7494) || ((_7494) && (!(or((_7493 < 0.0f), (_7493 > 1.0f)))))) {
                    __defer_7448_7507 = true;
                  } else {
                    bool __branch_chain_7499;
                    if (!and((_7454 > _7423), (_7473 > (_7492 + _7484)))) {
                      _8191 = _7449;
                      __branch_chain_7499 = true;
                    } else {
                      if (!(dot(float3(_7455, _7463, _7457), float3(_7030, _7031, _7032)) >= 0.0f)) {
                        _8191 = _7449;
                        __branch_chain_7499 = true;
                      } else {
                        _8203 = _7449;
                        __branch_chain_7499 = false;
                      }
                    }
                    if (__branch_chain_7499) {
                      __defer_7448_8190 = true;
                    }
                  }
                  if (__defer_7448_7507) {
                    _7508 = _7484 - _7488;
                    _7510 = _cloudAlpha;
                    _7512 = _cloudDetailScale;
                    _7513 = _7512 * 0.004f;
                    _7514 = _cloudDetailRatio;
                    _7515 = _cloudBaseScale;
                    _7516 = _7515 * 0.0004f;
                    _7517 = _cloudBaseContrast;
                    _7518 = _7471 + _7456;
                    _7524 = ((_7472 - _7508) + sqrt(_7467 + (_7518 * _7518))) / _7492;
                    if (!or((_7524 < 0.0f), (_7524 > 1.0f))) {
                      _7531 = _cloudBaseDensity;
                      _7537 = _cloudSeed;
                      _7539 = _time.x;
                      _7540 = _cloudFlow;
                      _7541 = _cloudScrollMultiplier;
                      _7545 = (((_7541 * 0.001f) * _7540) * _7539) + _7537;
                      _7546 = _7456 - _7508;
                      _7547 = _7516 * _7455;
                      _7549 = _7516 * _7457;
                      _7550 = (_7516 * _7546) - _7545;
                      _7552 = _cloudScroll.x;
                      _7553 = _cloudScroll.y;
                      _7554 = _7515 * -0.0019999999f;
                      _7555 = _7552 * _7554;
                      _7556 = _7553 * _7554;
                      _7563 = _7552 * _7516;
                      _7564 = _7553 * _7516;
                      _7567 = (_7563 * -0.9863413f) - (_7564 * 0.3600427f);
                      _7570 = (_7563 * 0.3600427f) - (_7564 * 0.9863413f);
                      _7584 = 1.0f - sqrt(saturate((1.0f - _7524) * 1.4285715f));
                      _7586 = saturate(_7524 * 10.0f);  // [sem: expr_sat]
                      _7590 = max((_7584 * 0.5f), ((_7584 * _7584) * _7584));
                      _7591 = (_7517 * 10.0f) + 1.0f;
                      _7593 = ((((float4)(__3__36__0__0__g_climateTex2.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((((_5895 / _7436) + _707) / _716), (1.0f - (((_5897 / _7437) + _708) / _717))), 0.0f))).x) + -1.55f) + (saturate((_7531 * 0.5f) + 0.175f) * 3.0f);
                      _7603 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7547 * 0.7f) + 0.37f) + _7567), (_7550 + 0.29f), (((_7549 * 0.7f) + 0.71f) + _7570)), 0.0f)).x) + -0.5f) + (_7593 / _7591)) * ((_7517 * 12.857142f) + 1.2857143f)) - _7590) * _7586;
                      _7610 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_7555 + _7547), _7550, (_7556 + _7549)), 0.0f)).x) + -0.5f) * _7591) + _7593) - _7590) * _7586;
                      if (!and((_7603 <= 0.0f), (_7610 <= 0.0f))) {
                        _7615 = _7513 * _7455;
                        _7617 = _7513 * _7457;
                        _7618 = _7513 / _7516;
                        _7623 = (_7513 * _7546) - (_7618 * _7545);
                        _7632 = saturate(max((_7482 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                        _7634 = 1.884f - (_7632 * 1.413f);
                        _7635 = _7634 * _7513;
                        _7636 = _7635 * _7455;
                        _7638 = _7635 * _7457;
                        _7642 = -1.2355001f - (_7632 * 0.7065f);
                        _7643 = _7563 * _7642;
                        _7644 = _7564 * _7642;
                        _7652 = (_7635 * _7546) - ((_7545 * 4.355f) * _7618);
                        _7660 = (saturate(_7524 * 4.0f) * 0.8f) + 0.2f;
                        _7661 = (((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7643 + (_7634 * _7555)) * _7618) + _7636), _7652, (((_7644 + (_7634 * _7556)) * _7618) + _7638)), 0.0f)).x) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_7618 * _7555) + _7615), _7623, ((_7618 * _7556) + _7617)), 0.0f)).x))) * _7660;
                        _7662 = _7567 * 1.4285715f;
                        _7663 = _7570 * 1.4285715f;
                        [branch]
                        if (_7603 > 0.0f) {
                          _7686 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_7618 * _7662) + _7615), _7623, ((_7618 * _7663) + _7617)), 0.0f)).x)) * _7660) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_7643 + (_7634 * _7662)) * _7618) + _7636), _7652, (((_7644 + (_7634 * _7663)) * _7618) + _7638)), 0.0f)).x));
                        } else {
                          _7686 = 0.0f;
                        }
                        _7689 = ((_7632 * 0.4f) + 0.1f) * _7514;
                        _7690 = _7686 * _7689;
                        _7695 = _7661 * _7689;
                        _7700 = _7686 * _7514;
                        _7705 = _7661 * _7514;
                        _7721 = ((1.0f - ((1.0f - saturate((_7610 - _7695) / (1.0f - _7695))) * (1.0f - saturate((_7603 - _7690) / (1.0f - _7690))))) * _7510);
                        _7722 = ((1.0f - ((1.0f - saturate((_7610 - _7705) / (1.0f - _7705))) * (1.0f - saturate((_7603 - _7700) / (1.0f - _7700))))) * _7510);
                      } else {
                        _7721 = 0.0f;
                        _7722 = 0.0f;
                      }
                    } else {
                      _7721 = 0.0f;
                      _7722 = 0.0f;
                    }
                    _7724 = _cloudDensityVolumeInfo.x;
                    _7726 = select(((uint)_7724 < (uint)17), _7724, 0);
                    if (!or(_7494, (_7726 == 0))) {
                      _7730 = _cloudDensityVolumeInfo.y;
                      _7732 = ((_7730 & 32) != 0);
                      _7734 = 0.0f;
                      _7735 = 0;
                      while(true) {
                        if ((uint)_7735 < (uint)_7726) {
                          if (!((((int)((uint)(1) << _7735)) & _7462) == 0)) {
                            _7744 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7735]._relativeWorldToLocal)[0].x;
                            _7745 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7735]._relativeWorldToLocal)[1].x;
                            _7746 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7735]._relativeWorldToLocal)[2].x;
                            _7748 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7735]._relativeWorldToLocal)[0].y;
                            _7749 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7735]._relativeWorldToLocal)[1].y;
                            _7750 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7735]._relativeWorldToLocal)[2].y;
                            _7752 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7735]._relativeWorldToLocal)[0].z;
                            _7753 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7735]._relativeWorldToLocal)[1].z;
                            _7754 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7735]._relativeWorldToLocal)[2].z;
                            _7756 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7735]._relativeWorldToLocal)[0].w;
                            _7757 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7735]._relativeWorldToLocal)[1].w;
                            _7758 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7735]._relativeWorldToLocal)[2].w;
                            _7762 = mad(_7752, _7457, mad(_7748, _7456, (_7744 * _7455))) + _7756;
                            _7766 = mad(_7753, _7457, mad(_7749, _7456, (_7745 * _7455))) + _7757;
                            _7770 = mad(_7754, _7457, mad(_7750, _7456, (_7746 * _7455))) + _7758;
                            _7772 = abs(_7766);
                            _7778 = max((abs(_7762) + -0.5f), max((_7772 + -0.5f), (abs(_7770) + -0.5f)));
                            if (!(_7778 >= 0.0f)) {
                              _7782 = __3__37__0__0__g_cloudDensityVolumes[_7735]._shapeParameter.y;
                              _7785 = max((saturate(_7782) * 0.5f), 0.0001f);
                              _7788 = saturate((_7785 + _7778) / _7785);  // [sem: expr_sat]
                              _7793 = 1.0f - ((_7788 * _7788) * (3.0f - (_7788 * 2.0f)));
                              if (!(_7793 <= 0.0f)) {
                                bool __defer_7795_7821 = false;
                                if (!(_7732) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_7762 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_7766 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_7770 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_7735)) << 3))), 0))).x) > 0.5f)) {
                                  __defer_7795_7821 = true;
                                } else {
                                  _8164 = _7734;
                                }
                                if (__defer_7795_7821) {
                                  _7822 = __3__37__0__0__g_cloudDensityVolumes[_7735]._shapeParameter.x;
                                  _7823 = __3__37__0__0__g_cloudDensityVolumes[_7735]._shapeParameter.z;
                                  _7824 = __3__37__0__0__g_cloudDensityVolumes[_7735]._shapeParameter.w;
                                  _7826 = __3__37__0__0__g_cloudDensityVolumes[_7735]._macroNoiseParameter.x;
                                  _7827 = __3__37__0__0__g_cloudDensityVolumes[_7735]._macroNoiseParameter.y;
                                  _7828 = __3__37__0__0__g_cloudDensityVolumes[_7735]._macroNoiseParameter.z;
                                  _7829 = __3__37__0__0__g_cloudDensityVolumes[_7735]._macroNoiseParameter.w;
                                  _7831 = __3__37__0__0__g_cloudDensityVolumes[_7735]._detailNoiseParameter.x;
                                  _7832 = __3__37__0__0__g_cloudDensityVolumes[_7735]._detailNoiseParameter.y;
                                  _7833 = __3__37__0__0__g_cloudDensityVolumes[_7735]._detailNoiseParameter.z;
                                  _7834 = __3__37__0__0__g_cloudDensityVolumes[_7735]._detailNoiseParameter.w;
                                  _7836 = __3__37__0__0__g_cloudDensityVolumes[_7735]._modeParameter.x;
                                  _7837 = __3__37__0__0__g_cloudDensityVolumes[_7735]._modeParameter.y;
                                  _7839 = __3__37__0__0__g_cloudDensityVolumes[_7735]._vortexParameter.x;
                                  _7840 = __3__37__0__0__g_cloudDensityVolumes[_7735]._vortexParameter.y;
                                  _7841 = __3__37__0__0__g_cloudDensityVolumes[_7735]._vortexParameter.z;
                                  _7842 = __3__37__0__0__g_cloudDensityVolumes[_7735]._vortexParameter.w;
                                  _7844 = __3__37__0__0__g_cloudDensityVolumes[_7735]._spiralParameter.x;
                                  _7845 = __3__37__0__0__g_cloudDensityVolumes[_7735]._spiralParameter.y;
                                  _7846 = __3__37__0__0__g_cloudDensityVolumes[_7735]._spiralParameter.z;
                                  _7847 = __3__37__0__0__g_cloudDensityVolumes[_7735]._spiralParameter.w;
                                  _7849 = __3__37__0__0__g_cloudDensityVolumes[_7735]._animationParameter.x;
                                  _7850 = __3__37__0__0__g_cloudDensityVolumes[_7735]._animationParameter.y;
                                  _7851 = __3__37__0__0__g_cloudDensityVolumes[_7735]._animationParameter.z;
                                  _7852 = __3__37__0__0__g_cloudDensityVolumes[_7735]._animationParameter.w;
                                  _7854 = __3__37__0__0__g_cloudDensityVolumes[_7735]._flowParameter.x;
                                  _7855 = __3__37__0__0__g_cloudDensityVolumes[_7735]._flowParameter.y;
                                  _7856 = __3__37__0__0__g_cloudDensityVolumes[_7735]._flowParameter.z;
                                  _7858 = __3__37__0__0__g_cloudDensityVolumes[_7735]._tornadoParameter.x;
                                  _7859 = __3__37__0__0__g_cloudDensityVolumes[_7735]._tornadoParameter.y;
                                  _7860 = __3__37__0__0__g_cloudDensityVolumes[_7735]._tornadoParameter.z;
                                  _7861 = __3__37__0__0__g_cloudDensityVolumes[_7735]._tornadoParameter.w;
                                  bool __defer_7821_7898 = false;
                                  if (_7732) {
                                    __defer_7821_7898 = true;
                                  } else {
                                    _7867 = (max(_7827, 0.0f) * 0.5f) + (max(_7824, 0.0001f) - _7823);
                                    if (_7836 == 1) {
                                      _7889 = (((_7867 + 1.001f) + max(_7849, 0.0f)) + (max(_7842, 0.0f) * 0.5f));
                                      _7890 = (1.0f / max(max(_7845, _7846), 0.0001f));
                                    } else {
                                      if (_7836 == 2) {
                                        _7889 = ((_7867 + 0.001f) + max(max(_7858, _7859), 0.0001f));
                                        _7890 = 0.0f;
                                      } else {
                                        _7889 = (_7867 + 1.001f);
                                        _7890 = 1.0f;
                                      }
                                    }
                                    _7891 = _7889 * 0.5f;
                                    _7892 = _7890 * _7766;
                                    if (_7891 > 0.0f) {
                                      if (dot(float3(_7762, _7892, _7770), float3(_7762, _7892, _7770)) < (_7891 * _7891)) {
                                        __defer_7821_7898 = true;
                                      } else {
                                        _8164 = _7734;
                                      }
                                    } else {
                                      _8164 = _7734;
                                    }
                                  }
                                  if (__defer_7821_7898) {
                                    _7900 = _time.x;
                                    _7905 = sqrt((_7770 * _7770) + (_7762 * _7762)) * 2.0f;
                                    _7909 = saturate(1.0f - (_7905 / max(_7840, 0.0001f)));  // [sem: expr_sat]
                                    _7910 = _7900 * _7852;
                                    _7911 = (_7836 == 1);
                                    _7912 = (_7836 == 2);
                                    bool __defer_7898_8022 = false;
                                    bool __defer_7898_8011 = false;
                                    if (_7911) {
                                      _7989 = exp2(log2(_7909) * max(_7847, 0.0001f));
                                      _7991 = max(_7846, 0.0001f);
                                      _7995 = _7766 / (((max(_7845, 0.0001f) - _7991) * _7989) + _7991);
                                      _8002 = (((_7909 * _7909) * _7839) * ((_7905 * _7841) + _7766)) - (_7909 * _7910);
                                      _8003 = sin(_8002);
                                      _8004 = cos(_8002);
                                      _8007 = (_8004 * _7762) - (_8003 * _7770);
                                      _8010 = (_8004 * _7770) + (_8003 * _7762);
                                      if (_7912) {
                                        _8012 = 0.0f;
                                        _8013 = 1.0f;
                                        _8014 = _7989;
                                        _8015 = _7909;
                                        _8016 = _8007;
                                        _8017 = _7995;
                                        _8018 = _8010;
                                        __defer_7898_8011 = true;
                                      } else {
                                        _8023 = _7989;
                                        _8024 = _8007;
                                        _8025 = _7995;
                                        _8026 = _8010;
                                        __defer_7898_8022 = true;
                                      }
                                    } else {
                                      if (_7912) {
                                        _7916 = saturate(_7766 + 0.5f);  // [sem: expr_sat]
                                        _7922 = max(_7858, 0.0001f);
                                        _7925 = ((max(_7859, 0.0001f) - _7922) * exp2(log2(_7916) * max(_7860, 0.0001f))) + _7922;
                                        _7927 = atan(_7770 / _7762);
                                        _7930 = (_7762 < 0.0f);
                                        _7931 = (_7762 == 0.0f);
                                        _7932 = (_7770 >= 0.0f);
                                        _7933 = (_7770 < 0.0f);
                                        _7943 = max(((float)((uint)((uint)(_7837)))), 1.0f);
                                        _7944 = _7916 * _7841;
                                        _7955 = _7925 * _7834;
                                        _7957 = max((_7925 - _7955), 0.0f);
                                        _7958 = _7905 - _7957;
                                        _7959 = _7957 * (acos(min(max(cos(((((_7944 * -6.2831855f) - _7910) + select(and(_7931, _7932), 1.5707964f, select(and(_7931, _7933), -1.5707964f, select(and(_7930, _7933), (_7927 + -3.1415927f), select(and(_7930, _7932), (_7927 + 3.1415927f), _7927))))) * _7943) + _7844), -1.0f), 1.0f)) / _7943);
                                        _7964 = _7905 - _7925;
                                        _7973 = saturate(1.0f - (_7905 / _7925));  // [sem: expr_sat]
                                        _7976 = ((_7973 + _7944) * _7839) - _7910;
                                        _7977 = sin(_7976);
                                        _7978 = cos(_7976);
                                        _8012 = ((saturate(_7842) * (((-0.0f - _7964) - _7955) + sqrt((_7958 * _7958) + (_7959 * _7959)))) + _7964);
                                        _8013 = _7925;
                                        _8014 = 0.0f;
                                        _8015 = _7973;
                                        _8016 = ((_7978 * _7762) - (_7977 * _7770));
                                        _8017 = _7766;
                                        _8018 = ((_7978 * _7770) + (_7977 * _7762));
                                        __defer_7898_8011 = true;
                                      } else {
                                        _8023 = 0.0f;
                                        _8024 = _7762;
                                        _8025 = _7766;
                                        _8026 = _7770;
                                        __defer_7898_8022 = true;
                                      }
                                    }
                                    if (__defer_7898_8011) {
                                      _8038 = _8013;
                                      _8039 = _8014;
                                      _8040 = _8015;
                                      _8041 = _8016;
                                      _8042 = _8017;
                                      _8043 = _8018;
                                      _8044 = max(_8012, ((_7772 * 2.0f) + -1.0f));
                                    }
                                    if (__defer_7898_8022) {
                                      _8027 = _8024 * 2.0f;
                                      _8028 = _8025 * 2.0f;
                                      _8029 = _8026 * 2.0f;
                                      _8038 = 1.0f;
                                      _8039 = _8023;
                                      _8040 = _7909;
                                      _8041 = _8024;
                                      _8042 = _8025;
                                      _8043 = _8026;
                                      _8044 = (sqrt(((_8028 * _8028) + (_8027 * _8027)) + (_8029 * _8029)) + -1.0f);
                                    }
                                    if (_7827 > 0.0f) {
                                      _8047 = _7900 * _7850;
                                      _8051 = max(_7826, 0.0001f);
                                      _8069 = (_8044 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8047 * _7854) + _7828) + (_8051 * _8041)), (((_8047 * _7855) + _7829) + (_8051 * _8042)), (((_8047 * _7856) + _7833) + (_8051 * _8043))), 0.0f)).x) + -0.5f) * _7827));
                                    } else {
                                      _8069 = _8044;
                                    }
                                    if (and(_7911, (_7842 > 0.0f))) {
                                      _8074 = atan(_7770 / _7762);
                                      _8077 = (_7762 < 0.0f);
                                      _8078 = (_7762 == 0.0f);
                                      _8079 = (_7770 >= 0.0f);
                                      _8080 = (_7770 < 0.0f);
                                      _8102 = (_8069 - (((_7842 * 0.5f) * _8040) * cos(((((_7905 * _7841) - _7910) + select(and(_8078, _8079), 1.5707964f, select(and(_8078, _8080), -1.5707964f, select(and(_8077, _8080), (_8074 + -3.1415927f), select(and(_8077, _8079), (_8074 + 3.1415927f), _8074))))) * max(((float)((uint)((uint)(_7837)))), 1.0f)) + _7844)));
                                    } else {
                                      _8102 = _8069;
                                    }
                                    if (and(_7912, (_7861 > 0.0f))) {
                                      _8110 = max(_8102, ((_8038 * _7861) - _7905));
                                    } else {
                                      _8110 = _8102;
                                    }
                                    _8112 = max(_7824, 0.0001f);
                                    _8118 = saturate((((_7823 - (_8039 * _7849)) + _8110) + _8112) / (_8112 * 2.0f));  // [sem: expr_sat]
                                    _8123 = 1.0f - ((_8118 * _8118) * (3.0f - (_8118 * 2.0f)));
                                    if (!or((_8123 >= 1.0f), or(or(((_7108 & 2) != 0), (_7832 <= 0.0f)), (_8123 <= 0.0f)))) {
                                      _8131 = _7900 * _7851;
                                      _8135 = max(_7831, 0.0001f);
                                      _8159 = saturate(_8123 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8131 * _7854) + _7828) + (_8135 * _8041)), (((_8131 * _7855) + _7829) + (_8135 * _8042)), (((_8131 * _7856) + _7833) + (_8135 * _8043))), 0.0f)).x) * _7832) * saturate(1.0f - abs((_8123 * 2.0f) + -1.0f))));
                                    } else {
                                      _8159 = _8123;  // [sem: expr_sat]
                                    }
                                    _8164 = (((_7793 * _7822) * _8159) + _7734);
                                  }
                                }
                              } else {
                                _8164 = _7734;
                              }
                            } else {
                              _8164 = _7734;
                            }
                          } else {
                            _8164 = _7734;
                          }
                          _8165 = (int)(_7735) + (int)(1);
                          if ((uint)_8165 < (uint)16) {
                            _7734 = _8164;
                            _7735 = _8165;
                            continue;
                          } else {
                            _8168 = _8164;
                          }
                        } else {
                          _8168 = _7734;
                        }
                        break;
                        break;
                      }
                      _8171 = saturate(_8168);  // [sem: _8168_sat]
                    } else {
                      _8171 = 0.0f;  // [sem: _8168_sat]
                    }
                    _8173 = saturate(_8171 + _7721);  // [sem: expr_sat]
                    _8177 = _distanceScale;
                    _8178 = _cloudScatteringCoefficient;
                    _8191 = ((((exp2((((_7449 * -0.0072134747f) * _7450) * _8177) * (_8178 / _8177)) * (saturate(_8171 + _7722) - _8173)) + _8173) * _7450) + _7449);
                    __defer_7448_8190 = true;
                  }
                  if (__defer_7448_8190) {
                    _8192 = _7454 + _7450;
                    _8193 = _7455 + _7451;
                    _8194 = _7456 + _7452;
                    _8195 = _7457 + _7453;
                    _8196 = _7450 * 1.3f;
                    _8197 = _7451 * 1.3f;
                    _8198 = _7452 * 1.3f;
                    _8199 = _7453 * 1.3f;
                    _8200 = (int)(_7458) + (int)(1);
                    if ((uint)_8200 < (uint)6) {
                      _7449 = _8191;
                      _7450 = _8196;
                      _7451 = _8197;
                      _7452 = _8198;
                      _7453 = _8199;
                      _7454 = _8192;
                      _7455 = _8193;
                      _7456 = _8194;
                      _7457 = _8195;
                      _7458 = _8200;
                      continue;
                    } else {
                      _8203 = _8191;
                    }
                  }
                  break;
                  break;
                }
                _8205 = _distanceScale;
                _8209 = _cloudDensityVolumeInfo.y;
                _8213 = _climateTextureOnePixelMeter.x;
                _8214 = _climateTextureOnePixelMeter.y;
                _8222 = __3__36__0__0__g_climateTex2.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((((_5895 / _8213) + _707) / _716), (1.0f - (((_5897 / _8214) + _708) / _717))), 0.0f);
                _8226 = select(((_8209 & 4) != 0), 1, (((uint)((uint)(_8209)) >> 1) & 1));
                _8227 = _5895 + 50.0f;
                _8228 = _5896 + 200.0f;
                _8229 = _8227 - _7475;
                _8230 = _5897 - _7476;
                _8234 = sqrt((_8229 * _8229) + (_8230 * _8230));
                _8239 = _7484 - (max(((_8234 * _8234) + -400000.0f), 0.0f) * 1e-06f);
                _8241 = _cloudAlpha;
                _8243 = _cloudDetailScale;
                _8244 = _8243 * 0.004f;
                _8245 = _cloudDetailRatio;
                _8246 = _cloudBaseScale;
                _8247 = _8246 * 0.0004f;
                _8248 = _cloudBaseContrast;
                _8249 = _8248 * 10.0f;
                _8250 = _7471 + _8228;
                _8252 = _8250 * _8250;
                _8258 = ((_7472 - _8239) + sqrt(((_8227 * _8227) + _6151) + _8252)) / _7492;
                if (!or((_8258 < 0.0f), (_8258 > 1.0f))) {
                  _8264 = _cloudBaseDensity;
                  _8270 = _cloudSeed;
                  _8272 = _time.x;
                  _8273 = _cloudFlow;
                  _8274 = _cloudScrollMultiplier;
                  _8278 = (((_8274 * 0.001f) * _8273) * _8272) + _8270;
                  _8279 = _8228 - _8239;
                  _8280 = _8247 * _8227;
                  _8282 = _8247 * _5897;
                  _8283 = (_8247 * _8279) - _8278;
                  _8284 = _cloudScroll.x;
                  _8285 = _cloudScroll.y;
                  _8286 = _8246 * -0.0019999999f;
                  _8287 = _8286 * _8284;
                  _8288 = _8286 * _8285;
                  _8295 = _8247 * _8284;
                  _8296 = _8247 * _8285;
                  _8299 = (_8295 * -0.9863413f) - (_8296 * 0.3600427f);
                  _8302 = (_8295 * 0.3600427f) - (_8296 * 0.9863413f);
                  _8316 = 1.0f - sqrt(saturate((1.0f - _8258) * 1.4285715f));
                  _8318 = saturate(_8258 * 10.0f);  // [sem: expr_sat]
                  _8322 = max((_8316 * 0.5f), ((_8316 * _8316) * _8316));
                  _8323 = _8249 + 1.0f;
                  _8325 = (_8222.x + -1.55f) + (saturate((_8264 * 0.5f) + 0.175f) * 3.0f);
                  _8335 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8280 * 0.7f) + 0.37f) + _8299), (_8283 + 0.29f), (((_8282 * 0.7f) + 0.71f) + _8302)), 0.0f)).x) + -0.5f) + (_8325 / _8323)) * ((_8248 * 12.857142f) + 1.2857143f)) - _8322) * _8318;
                  _8342 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_8287 + _8280), _8283, (_8288 + _8282)), 0.0f)).x) + -0.5f) * _8323) + _8325) - _8322) * _8318;
                  if (!and((_8335 <= 0.0f), (_8342 <= 0.0f))) {
                    _8347 = _8244 * _8227;
                    _8349 = _8244 * _5897;
                    _8350 = _8244 / _8247;
                    _8355 = (_8244 * _8279) - (_8350 * _8278);
                    _8364 = saturate(max((_8234 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                    _8366 = 1.884f - (_8364 * 1.413f);
                    _8367 = _8366 * _8244;
                    _8368 = _8367 * _8227;
                    _8370 = _8367 * _5897;
                    _8374 = -1.2355001f - (_8364 * 0.7065f);
                    _8375 = _8295 * _8374;
                    _8376 = _8296 * _8374;
                    _8384 = (_8367 * _8279) - ((_8278 * 4.355f) * _8350);
                    _8391 = (saturate(_8258 * 4.0f) * 0.8f) + 0.2f;
                    _8392 = _8299 * 1.4285715f;
                    _8393 = _8302 * 1.4285715f;
                    [branch]
                    if (_8335 > 0.0f) {
                      _8416 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_8350 * _8392) + _8347), _8355, ((_8350 * _8393) + _8349)), 0.0f)).x)) * _8391) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8375 + (_8366 * _8392)) * _8350) + _8368), _8384, (((_8376 + (_8366 * _8393)) * _8350) + _8370)), 0.0f)).x));
                    } else {
                      _8416 = 0.0f;
                    }
                    _8419 = ((_8364 * 0.4f) + 0.1f) * _8245;
                    _8420 = _8416 * _8419;
                    _8427 = ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8375 + (_8366 * _8287)) * _8350) + _8368), _8384, (((_8376 + (_8366 * _8288)) * _8350) + _8370)), 0.0f)).x) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_8350 * _8287) + _8347), _8355, ((_8350 * _8288) + _8349)), 0.0f)).x))) * _8419) * _8391;
                    _8438 = ((1.0f - ((1.0f - saturate((_8342 - _8427) / (1.0f - _8427))) * (1.0f - saturate((_8335 - _8420) / (1.0f - _8420))))) * _8241);
                  } else {
                    _8438 = 0.0f;
                  }
                } else {
                  _8438 = 0.0f;
                }
                _8439 = _cloudFadeRange;
                _8440 = (_8439 > 1e-05f);
                if (_8440) {
                  _8442 = _cloudNear;
                  _8450 = saturate(((_8234 * (1.0f - _8442)) / max(1e-05f, _8439)) + _8442);  // [sem: expr_sat]
                } else {
                  _8450 = 1.0f;  // [sem: expr_sat]
                }
                _8452 = _cloudDensityVolumeInfo.x;
                _8454 = ((uint)((int)((uint)((uint)(_8452)) + (uint)(-1))) > (uint)15);
                if (!_8454) {
                  _8457 = ((_8209 & 32) != 0);
                  _8459 = 0.0f;
                  _8460 = 0;
                  while(true) {
                    if ((uint)_8460 < (uint)_8452) {
                      if (!((uint)(_8460 & 16) > (uint)15)) {
                        _8468 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8460]._relativeWorldToLocal)[0].x;
                        _8469 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8460]._relativeWorldToLocal)[1].x;
                        _8470 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8460]._relativeWorldToLocal)[2].x;
                        _8472 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8460]._relativeWorldToLocal)[0].y;
                        _8473 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8460]._relativeWorldToLocal)[1].y;
                        _8474 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8460]._relativeWorldToLocal)[2].y;
                        _8476 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8460]._relativeWorldToLocal)[0].z;
                        _8477 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8460]._relativeWorldToLocal)[1].z;
                        _8478 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8460]._relativeWorldToLocal)[2].z;
                        _8480 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8460]._relativeWorldToLocal)[0].w;
                        _8481 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8460]._relativeWorldToLocal)[1].w;
                        _8482 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_8460]._relativeWorldToLocal)[2].w;
                        _8486 = mad(_8476, _5897, mad(_8472, _8228, (_8468 * _8227))) + _8480;
                        _8490 = mad(_8477, _5897, mad(_8473, _8228, (_8469 * _8227))) + _8481;
                        _8494 = mad(_8478, _5897, mad(_8474, _8228, (_8470 * _8227))) + _8482;
                        _8496 = abs(_8490);
                        _8502 = max((abs(_8486) + -0.5f), max((_8496 + -0.5f), (abs(_8494) + -0.5f)));
                        if (!(_8502 >= 0.0f)) {
                          _8506 = __3__37__0__0__g_cloudDensityVolumes[_8460]._shapeParameter.y;
                          _8509 = max((saturate(_8506) * 0.5f), 0.0001f);
                          _8512 = saturate((_8509 + _8502) / _8509);  // [sem: expr_sat]
                          _8517 = 1.0f - ((_8512 * _8512) * (3.0f - (_8512 * 2.0f)));
                          if (!(_8517 <= 0.0f)) {
                            bool __defer_8519_8545 = false;
                            if (!(_8457) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_8486 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_8490 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_8494 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_8460)) << 3))), 0))).x) > 0.5f)) {
                              __defer_8519_8545 = true;
                            } else {
                              _8889 = _8459;
                            }
                            if (__defer_8519_8545) {
                              _8546 = __3__37__0__0__g_cloudDensityVolumes[_8460]._shapeParameter.x;
                              _8547 = __3__37__0__0__g_cloudDensityVolumes[_8460]._shapeParameter.z;
                              _8548 = __3__37__0__0__g_cloudDensityVolumes[_8460]._shapeParameter.w;
                              _8550 = __3__37__0__0__g_cloudDensityVolumes[_8460]._macroNoiseParameter.x;
                              _8551 = __3__37__0__0__g_cloudDensityVolumes[_8460]._macroNoiseParameter.y;
                              _8552 = __3__37__0__0__g_cloudDensityVolumes[_8460]._macroNoiseParameter.z;
                              _8553 = __3__37__0__0__g_cloudDensityVolumes[_8460]._macroNoiseParameter.w;
                              _8555 = __3__37__0__0__g_cloudDensityVolumes[_8460]._detailNoiseParameter.x;
                              _8556 = __3__37__0__0__g_cloudDensityVolumes[_8460]._detailNoiseParameter.y;
                              _8557 = __3__37__0__0__g_cloudDensityVolumes[_8460]._detailNoiseParameter.z;
                              _8558 = __3__37__0__0__g_cloudDensityVolumes[_8460]._detailNoiseParameter.w;
                              _8560 = __3__37__0__0__g_cloudDensityVolumes[_8460]._modeParameter.x;
                              _8561 = __3__37__0__0__g_cloudDensityVolumes[_8460]._modeParameter.y;
                              _8563 = __3__37__0__0__g_cloudDensityVolumes[_8460]._vortexParameter.x;
                              _8564 = __3__37__0__0__g_cloudDensityVolumes[_8460]._vortexParameter.y;
                              _8565 = __3__37__0__0__g_cloudDensityVolumes[_8460]._vortexParameter.z;
                              _8566 = __3__37__0__0__g_cloudDensityVolumes[_8460]._vortexParameter.w;
                              _8568 = __3__37__0__0__g_cloudDensityVolumes[_8460]._spiralParameter.x;
                              _8569 = __3__37__0__0__g_cloudDensityVolumes[_8460]._spiralParameter.y;
                              _8570 = __3__37__0__0__g_cloudDensityVolumes[_8460]._spiralParameter.z;
                              _8571 = __3__37__0__0__g_cloudDensityVolumes[_8460]._spiralParameter.w;
                              _8573 = __3__37__0__0__g_cloudDensityVolumes[_8460]._animationParameter.x;
                              _8574 = __3__37__0__0__g_cloudDensityVolumes[_8460]._animationParameter.y;
                              _8575 = __3__37__0__0__g_cloudDensityVolumes[_8460]._animationParameter.z;
                              _8576 = __3__37__0__0__g_cloudDensityVolumes[_8460]._animationParameter.w;
                              _8578 = __3__37__0__0__g_cloudDensityVolumes[_8460]._flowParameter.x;
                              _8579 = __3__37__0__0__g_cloudDensityVolumes[_8460]._flowParameter.y;
                              _8580 = __3__37__0__0__g_cloudDensityVolumes[_8460]._flowParameter.z;
                              _8582 = __3__37__0__0__g_cloudDensityVolumes[_8460]._tornadoParameter.x;
                              _8583 = __3__37__0__0__g_cloudDensityVolumes[_8460]._tornadoParameter.y;
                              _8584 = __3__37__0__0__g_cloudDensityVolumes[_8460]._tornadoParameter.z;
                              _8585 = __3__37__0__0__g_cloudDensityVolumes[_8460]._tornadoParameter.w;
                              bool __defer_8545_8622 = false;
                              if (_8457) {
                                __defer_8545_8622 = true;
                              } else {
                                _8591 = (max(_8551, 0.0f) * 0.5f) + (max(_8548, 0.0001f) - _8547);
                                if (_8560 == 1) {
                                  _8613 = (((_8591 + 1.001f) + max(_8573, 0.0f)) + (max(_8566, 0.0f) * 0.5f));
                                  _8614 = (1.0f / max(max(_8569, _8570), 0.0001f));
                                } else {
                                  if (_8560 == 2) {
                                    _8613 = ((_8591 + 0.001f) + max(max(_8582, _8583), 0.0001f));
                                    _8614 = 0.0f;
                                  } else {
                                    _8613 = (_8591 + 1.001f);
                                    _8614 = 1.0f;
                                  }
                                }
                                _8615 = _8613 * 0.5f;
                                _8616 = _8614 * _8490;
                                if (_8615 > 0.0f) {
                                  if (dot(float3(_8486, _8616, _8494), float3(_8486, _8616, _8494)) < (_8615 * _8615)) {
                                    __defer_8545_8622 = true;
                                  } else {
                                    _8889 = _8459;
                                  }
                                } else {
                                  _8889 = _8459;
                                }
                              }
                              if (__defer_8545_8622) {
                                _8624 = _time.x;
                                _8629 = sqrt((_8494 * _8494) + (_8486 * _8486)) * 2.0f;
                                _8633 = saturate(1.0f - (_8629 / max(_8564, 0.0001f)));  // [sem: expr_sat]
                                _8634 = _8624 * _8576;
                                _8635 = (_8560 == 1);
                                _8636 = (_8560 == 2);
                                bool __defer_8622_8746 = false;
                                bool __defer_8622_8735 = false;
                                if (_8635) {
                                  _8713 = exp2(log2(_8633) * max(_8571, 0.0001f));
                                  _8715 = max(_8570, 0.0001f);
                                  _8719 = _8490 / (((max(_8569, 0.0001f) - _8715) * _8713) + _8715);
                                  _8726 = (((_8633 * _8633) * _8563) * ((_8629 * _8565) + _8490)) - (_8633 * _8634);
                                  _8727 = sin(_8726);
                                  _8728 = cos(_8726);
                                  _8731 = (_8728 * _8486) - (_8727 * _8494);
                                  _8734 = (_8728 * _8494) + (_8727 * _8486);
                                  if (_8636) {
                                    _8736 = 0.0f;
                                    _8737 = 1.0f;
                                    _8738 = _8713;
                                    _8739 = _8633;
                                    _8740 = _8731;
                                    _8741 = _8719;
                                    _8742 = _8734;
                                    __defer_8622_8735 = true;
                                  } else {
                                    _8747 = _8713;
                                    _8748 = _8731;
                                    _8749 = _8719;
                                    _8750 = _8734;
                                    __defer_8622_8746 = true;
                                  }
                                } else {
                                  if (_8636) {
                                    _8640 = saturate(_8490 + 0.5f);  // [sem: expr_sat]
                                    _8646 = max(_8582, 0.0001f);
                                    _8649 = ((max(_8583, 0.0001f) - _8646) * exp2(log2(_8640) * max(_8584, 0.0001f))) + _8646;
                                    _8651 = atan(_8494 / _8486);
                                    _8654 = (_8486 < 0.0f);
                                    _8655 = (_8486 == 0.0f);
                                    _8656 = (_8494 >= 0.0f);
                                    _8657 = (_8494 < 0.0f);
                                    _8667 = max(((float)((uint)((uint)(_8561)))), 1.0f);
                                    _8668 = _8640 * _8565;
                                    _8679 = _8649 * _8558;
                                    _8681 = max((_8649 - _8679), 0.0f);
                                    _8682 = _8629 - _8681;
                                    _8683 = _8681 * (acos(min(max(cos(((((_8668 * -6.2831855f) - _8634) + select(and(_8655, _8656), 1.5707964f, select(and(_8655, _8657), -1.5707964f, select(and(_8654, _8657), (_8651 + -3.1415927f), select(and(_8654, _8656), (_8651 + 3.1415927f), _8651))))) * _8667) + _8568), -1.0f), 1.0f)) / _8667);
                                    _8688 = _8629 - _8649;
                                    _8697 = saturate(1.0f - (_8629 / _8649));  // [sem: expr_sat]
                                    _8700 = ((_8697 + _8668) * _8563) - _8634;
                                    _8701 = sin(_8700);
                                    _8702 = cos(_8700);
                                    _8736 = ((saturate(_8566) * (((-0.0f - _8688) - _8679) + sqrt((_8682 * _8682) + (_8683 * _8683)))) + _8688);
                                    _8737 = _8649;
                                    _8738 = 0.0f;
                                    _8739 = _8697;
                                    _8740 = ((_8702 * _8486) - (_8701 * _8494));
                                    _8741 = _8490;
                                    _8742 = ((_8702 * _8494) + (_8701 * _8486));
                                    __defer_8622_8735 = true;
                                  } else {
                                    _8747 = 0.0f;
                                    _8748 = _8486;
                                    _8749 = _8490;
                                    _8750 = _8494;
                                    __defer_8622_8746 = true;
                                  }
                                }
                                if (__defer_8622_8735) {
                                  _8762 = _8737;
                                  _8763 = _8738;
                                  _8764 = _8739;
                                  _8765 = _8740;
                                  _8766 = _8741;
                                  _8767 = _8742;
                                  _8768 = max(_8736, ((_8496 * 2.0f) + -1.0f));
                                }
                                if (__defer_8622_8746) {
                                  _8751 = _8748 * 2.0f;
                                  _8752 = _8749 * 2.0f;
                                  _8753 = _8750 * 2.0f;
                                  _8762 = 1.0f;
                                  _8763 = _8747;
                                  _8764 = _8633;
                                  _8765 = _8748;
                                  _8766 = _8749;
                                  _8767 = _8750;
                                  _8768 = (sqrt(((_8752 * _8752) + (_8751 * _8751)) + (_8753 * _8753)) + -1.0f);
                                }
                                if (_8551 > 0.0f) {
                                  _8771 = _8624 * _8574;
                                  _8775 = max(_8550, 0.0001f);
                                  _8793 = (_8768 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8771 * _8578) + _8552) + (_8775 * _8765)), (((_8771 * _8579) + _8553) + (_8775 * _8766)), (((_8771 * _8580) + _8557) + (_8775 * _8767))), 0.0f)).x) + -0.5f) * _8551));
                                } else {
                                  _8793 = _8768;
                                }
                                if (and(_8635, (_8566 > 0.0f))) {
                                  _8798 = atan(_8494 / _8486);
                                  _8801 = (_8486 < 0.0f);
                                  _8802 = (_8486 == 0.0f);
                                  _8803 = (_8494 >= 0.0f);
                                  _8804 = (_8494 < 0.0f);
                                  _8826 = (_8793 - (((_8566 * 0.5f) * _8764) * cos(((((_8629 * _8565) - _8634) + select(and(_8802, _8803), 1.5707964f, select(and(_8802, _8804), -1.5707964f, select(and(_8801, _8804), (_8798 + -3.1415927f), select(and(_8801, _8803), (_8798 + 3.1415927f), _8798))))) * max(((float)((uint)((uint)(_8561)))), 1.0f)) + _8568)));
                                } else {
                                  _8826 = _8793;
                                }
                                if (and(_8636, (_8585 > 0.0f))) {
                                  _8834 = max(_8826, ((_8762 * _8585) - _8629));
                                } else {
                                  _8834 = _8826;
                                }
                                _8836 = max(_8548, 0.0001f);
                                _8842 = saturate((((_8547 - (_8763 * _8573)) + _8834) + _8836) / (_8836 * 2.0f));  // [sem: expr_sat]
                                _8847 = 1.0f - ((_8842 * _8842) * (3.0f - (_8842 * 2.0f)));
                                if (!or((_8847 >= 1.0f), or(or((_8226 == 1), (_8556 <= 0.0f)), (_8847 <= 0.0f)))) {
                                  _8856 = _8624 * _8575;
                                  _8860 = max(_8555, 0.0001f);
                                  _8884 = saturate(_8847 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8856 * _8578) + _8552) + (_8860 * _8765)), (((_8856 * _8579) + _8553) + (_8860 * _8766)), (((_8856 * _8580) + _8557) + (_8860 * _8767))), 0.0f)).x) * _8556) * saturate(1.0f - abs((_8847 * 2.0f) + -1.0f))));
                                } else {
                                  _8884 = _8847;  // [sem: expr_sat]
                                }
                                _8889 = (((_8517 * _8546) * _8884) + _8459);
                              }
                            }
                          } else {
                            _8889 = _8459;
                          }
                        } else {
                          _8889 = _8459;
                        }
                      } else {
                        _8889 = _8459;
                      }
                      _8890 = (int)(_8460) + (int)(1);
                      if ((uint)_8890 < (uint)16) {
                        _8459 = _8889;
                        _8460 = _8890;
                        continue;
                      } else {
                        _8893 = _8889;
                      }
                    } else {
                      _8893 = _8459;
                    }
                    break;
                    break;
                  }
                  _8896 = saturate(_8893);  // [sem: _8893_sat]
                } else {
                  _8896 = 0.0f;  // [sem: _8893_sat]
                }
                _8899 = _5897 + -50.0f;
                _8900 = _5895 - _7475;
                _8901 = _8899 - _7476;
                _8905 = sqrt((_8900 * _8900) + (_8901 * _8901));
                _8910 = _7484 - (max(((_8905 * _8905) + -400000.0f), 0.0f) * 1e-06f);
                _8917 = ((sqrt(((_8899 * _8899) + _6149) + _8252) - _7471) - _8910) / _7492;
                if (!or((_8917 < 0.0f), (_8917 > 1.0f))) {
                  _8923 = _cloudBaseDensity;
                  _8929 = _cloudSeed;
                  _8931 = _time.x;
                  _8932 = _cloudFlow;
                  _8933 = _cloudScrollMultiplier;
                  _8937 = (((_8933 * 0.001f) * _8932) * _8931) + _8929;
                  _8938 = _8228 - _8910;
                  _8939 = _8247 * _5895;
                  _8941 = _8247 * _8899;
                  _8942 = (_8938 * _8247) - _8937;
                  _8943 = _cloudScroll.x;
                  _8944 = _cloudScroll.y;
                  _8945 = _8246 * -0.0019999999f;
                  _8946 = _8945 * _8943;
                  _8947 = _8945 * _8944;
                  _8954 = _8247 * _8943;
                  _8955 = _8247 * _8944;
                  _8958 = (_8954 * -0.9863413f) - (_8955 * 0.3600427f);
                  _8961 = (_8954 * 0.3600427f) - (_8955 * 0.9863413f);
                  _8975 = 1.0f - sqrt(saturate((1.0f - _8917) * 1.4285715f));
                  _8977 = saturate(_8917 * 10.0f);  // [sem: expr_sat]
                  _8981 = max((_8975 * 0.5f), ((_8975 * _8975) * _8975));
                  _8982 = _8249 + 1.0f;
                  _8984 = (_8222.x + -1.55f) + (saturate((_8923 * 0.5f) + 0.175f) * 3.0f);
                  _8994 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_8939 * 0.7f) + 0.37f) + _8958), (_8942 + 0.29f), (((_8941 * 0.7f) + 0.71f) + _8961)), 0.0f)).x) + -0.5f) + (_8984 / _8982)) * ((_8248 * 12.857142f) + 1.2857143f)) - _8981) * _8977;
                  _9001 = saturate(saturate(((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((_8946 + _8939), _8942, (_8947 + _8941)), 0.0f)).x) + -0.5f) * _8982) + _8984) - _8981) * _8977;
                  if (!and((_8994 <= 0.0f), (_9001 <= 0.0f))) {
                    _9006 = _8244 * _5895;
                    _9008 = _8244 * _8899;
                    _9009 = _8244 / _8247;
                    _9014 = (_8938 * _8244) - (_9009 * _8937);
                    _9023 = saturate(max((_8905 + -2500.0f), 0.0f) * 0.05f);  // [sem: expr_sat]
                    _9025 = 1.884f - (_9023 * 1.413f);
                    _9026 = _9025 * _8244;
                    _9027 = _9026 * _5895;
                    _9029 = _9026 * _8899;
                    _9033 = -1.2355001f - (_9023 * 0.7065f);
                    _9034 = _8954 * _9033;
                    _9035 = _8955 * _9033;
                    _9043 = (_9026 * _8938) - ((_8937 * 4.355f) * _9009);
                    _9050 = (saturate(_8917 * 4.0f) * 0.8f) + 0.2f;
                    _9051 = _8958 * 1.4285715f;
                    _9052 = _8961 * 1.4285715f;
                    [branch]
                    if (_8994 > 0.0f) {
                      _9075 = (((1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_9009 * _9051) + _9006), _9014, ((_9009 * _9052) + _9008)), 0.0f)).x)) * _9050) * ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_9034 + (_9025 * _9051)) * _9009) + _9027), _9043, (((_9035 + (_9025 * _9052)) * _9009) + _9029)), 0.0f)).x));
                    } else {
                      _9075 = 0.0f;
                    }
                    _9078 = ((_9023 * 0.4f) + 0.1f) * _8245;
                    _9079 = _9075 * _9078;
                    _9086 = ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_9034 + (_9025 * _8946)) * _9009) + _9027), _9043, (((_9035 + (_9025 * _8947)) * _9009) + _9029)), 0.0f)).x) * (1.0f - ((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(((_9009 * _8946) + _9006), _9014, ((_9009 * _8947) + _9008)), 0.0f)).x))) * _9078) * _9050;
                    _9097 = ((1.0f - ((1.0f - saturate((_9001 - _9086) / (1.0f - _9086))) * (1.0f - saturate((_8994 - _9079) / (1.0f - _9079))))) * _8241);
                  } else {
                    _9097 = 0.0f;
                  }
                } else {
                  _9097 = 0.0f;
                }
                if (_8440) {
                  _9099 = _cloudNear;
                  _9107 = saturate(((_8905 * (1.0f - _9099)) / max(1e-05f, _8439)) + _9099);  // [sem: expr_sat]
                } else {
                  _9107 = 1.0f;  // [sem: expr_sat]
                }
                if (!_8454) {
                  _9111 = ((_8209 & 32) != 0);
                  _9113 = 0.0f;
                  _9114 = 0;
                  while(true) {
                    if ((uint)_9114 < (uint)_8452) {
                      if (!((uint)(_9114 & 16) > (uint)15)) {
                        _9122 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_9114]._relativeWorldToLocal)[0].x;
                        _9123 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_9114]._relativeWorldToLocal)[1].x;
                        _9124 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_9114]._relativeWorldToLocal)[2].x;
                        _9126 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_9114]._relativeWorldToLocal)[0].y;
                        _9127 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_9114]._relativeWorldToLocal)[1].y;
                        _9128 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_9114]._relativeWorldToLocal)[2].y;
                        _9130 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_9114]._relativeWorldToLocal)[0].z;
                        _9131 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_9114]._relativeWorldToLocal)[1].z;
                        _9132 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_9114]._relativeWorldToLocal)[2].z;
                        _9134 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_9114]._relativeWorldToLocal)[0].w;
                        _9135 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_9114]._relativeWorldToLocal)[1].w;
                        _9136 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_9114]._relativeWorldToLocal)[2].w;
                        _9140 = mad(_9130, _8899, mad(_9126, _8228, (_9122 * _5895))) + _9134;
                        _9144 = mad(_9131, _8899, mad(_9127, _8228, (_9123 * _5895))) + _9135;
                        _9148 = mad(_9132, _8899, mad(_9128, _8228, (_9124 * _5895))) + _9136;
                        _9150 = abs(_9144);
                        _9156 = max((abs(_9140) + -0.5f), max((_9150 + -0.5f), (abs(_9148) + -0.5f)));
                        if (!(_9156 >= 0.0f)) {
                          _9160 = __3__37__0__0__g_cloudDensityVolumes[_9114]._shapeParameter.y;
                          _9163 = max((saturate(_9160) * 0.5f), 0.0001f);
                          _9166 = saturate((_9163 + _9156) / _9163);  // [sem: expr_sat]
                          _9171 = 1.0f - ((_9166 * _9166) * (3.0f - (_9166 * 2.0f)));
                          if (!(_9171 <= 0.0f)) {
                            bool __defer_9173_9199 = false;
                            if (!(_9111) || !(((__3__36__0__0__g_texCloudDensityVolumeOccupancy.Load(int4(min((int)(max((int)(((int)(floor((_9140 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), min((int)(max((int)(((int)(floor((_9144 + 0.5f) * 8.0f)))), (int)(0))), (int)(7)), ((int)(min((int)(max((int)(((int)(floor((_9148 + 0.5f) * 8.0f)))), (int)(0))), (int)(7))) + (int)((int)((uint)((uint)(_9114)) << 3))), 0))).x) > 0.5f)) {
                              __defer_9173_9199 = true;
                            } else {
                              _9543 = _9113;
                            }
                            if (__defer_9173_9199) {
                              _9200 = __3__37__0__0__g_cloudDensityVolumes[_9114]._shapeParameter.x;
                              _9201 = __3__37__0__0__g_cloudDensityVolumes[_9114]._shapeParameter.z;
                              _9202 = __3__37__0__0__g_cloudDensityVolumes[_9114]._shapeParameter.w;
                              _9204 = __3__37__0__0__g_cloudDensityVolumes[_9114]._macroNoiseParameter.x;
                              _9205 = __3__37__0__0__g_cloudDensityVolumes[_9114]._macroNoiseParameter.y;
                              _9206 = __3__37__0__0__g_cloudDensityVolumes[_9114]._macroNoiseParameter.z;
                              _9207 = __3__37__0__0__g_cloudDensityVolumes[_9114]._macroNoiseParameter.w;
                              _9209 = __3__37__0__0__g_cloudDensityVolumes[_9114]._detailNoiseParameter.x;
                              _9210 = __3__37__0__0__g_cloudDensityVolumes[_9114]._detailNoiseParameter.y;
                              _9211 = __3__37__0__0__g_cloudDensityVolumes[_9114]._detailNoiseParameter.z;
                              _9212 = __3__37__0__0__g_cloudDensityVolumes[_9114]._detailNoiseParameter.w;
                              _9214 = __3__37__0__0__g_cloudDensityVolumes[_9114]._modeParameter.x;
                              _9215 = __3__37__0__0__g_cloudDensityVolumes[_9114]._modeParameter.y;
                              _9217 = __3__37__0__0__g_cloudDensityVolumes[_9114]._vortexParameter.x;
                              _9218 = __3__37__0__0__g_cloudDensityVolumes[_9114]._vortexParameter.y;
                              _9219 = __3__37__0__0__g_cloudDensityVolumes[_9114]._vortexParameter.z;
                              _9220 = __3__37__0__0__g_cloudDensityVolumes[_9114]._vortexParameter.w;
                              _9222 = __3__37__0__0__g_cloudDensityVolumes[_9114]._spiralParameter.x;
                              _9223 = __3__37__0__0__g_cloudDensityVolumes[_9114]._spiralParameter.y;
                              _9224 = __3__37__0__0__g_cloudDensityVolumes[_9114]._spiralParameter.z;
                              _9225 = __3__37__0__0__g_cloudDensityVolumes[_9114]._spiralParameter.w;
                              _9227 = __3__37__0__0__g_cloudDensityVolumes[_9114]._animationParameter.x;
                              _9228 = __3__37__0__0__g_cloudDensityVolumes[_9114]._animationParameter.y;
                              _9229 = __3__37__0__0__g_cloudDensityVolumes[_9114]._animationParameter.z;
                              _9230 = __3__37__0__0__g_cloudDensityVolumes[_9114]._animationParameter.w;
                              _9232 = __3__37__0__0__g_cloudDensityVolumes[_9114]._flowParameter.x;
                              _9233 = __3__37__0__0__g_cloudDensityVolumes[_9114]._flowParameter.y;
                              _9234 = __3__37__0__0__g_cloudDensityVolumes[_9114]._flowParameter.z;
                              _9236 = __3__37__0__0__g_cloudDensityVolumes[_9114]._tornadoParameter.x;
                              _9237 = __3__37__0__0__g_cloudDensityVolumes[_9114]._tornadoParameter.y;
                              _9238 = __3__37__0__0__g_cloudDensityVolumes[_9114]._tornadoParameter.z;
                              _9239 = __3__37__0__0__g_cloudDensityVolumes[_9114]._tornadoParameter.w;
                              bool __defer_9199_9276 = false;
                              if (_9111) {
                                __defer_9199_9276 = true;
                              } else {
                                _9245 = (max(_9205, 0.0f) * 0.5f) + (max(_9202, 0.0001f) - _9201);
                                if (_9214 == 1) {
                                  _9267 = (((_9245 + 1.001f) + max(_9227, 0.0f)) + (max(_9220, 0.0f) * 0.5f));
                                  _9268 = (1.0f / max(max(_9223, _9224), 0.0001f));
                                } else {
                                  if (_9214 == 2) {
                                    _9267 = ((_9245 + 0.001f) + max(max(_9236, _9237), 0.0001f));
                                    _9268 = 0.0f;
                                  } else {
                                    _9267 = (_9245 + 1.001f);
                                    _9268 = 1.0f;
                                  }
                                }
                                _9269 = _9267 * 0.5f;
                                _9270 = _9268 * _9144;
                                if (_9269 > 0.0f) {
                                  if (dot(float3(_9140, _9270, _9148), float3(_9140, _9270, _9148)) < (_9269 * _9269)) {
                                    __defer_9199_9276 = true;
                                  } else {
                                    _9543 = _9113;
                                  }
                                } else {
                                  _9543 = _9113;
                                }
                              }
                              if (__defer_9199_9276) {
                                _9278 = _time.x;
                                _9283 = sqrt((_9148 * _9148) + (_9140 * _9140)) * 2.0f;
                                _9287 = saturate(1.0f - (_9283 / max(_9218, 0.0001f)));  // [sem: expr_sat]
                                _9288 = _9278 * _9230;
                                _9289 = (_9214 == 1);
                                _9290 = (_9214 == 2);
                                bool __defer_9276_9400 = false;
                                bool __defer_9276_9389 = false;
                                if (_9289) {
                                  _9367 = exp2(log2(_9287) * max(_9225, 0.0001f));
                                  _9369 = max(_9224, 0.0001f);
                                  _9373 = _9144 / (((max(_9223, 0.0001f) - _9369) * _9367) + _9369);
                                  _9380 = (((_9287 * _9287) * _9217) * ((_9283 * _9219) + _9144)) - (_9287 * _9288);
                                  _9381 = sin(_9380);
                                  _9382 = cos(_9380);
                                  _9385 = (_9382 * _9140) - (_9381 * _9148);
                                  _9388 = (_9382 * _9148) + (_9381 * _9140);
                                  if (_9290) {
                                    _9390 = 0.0f;
                                    _9391 = 1.0f;
                                    _9392 = _9367;
                                    _9393 = _9287;
                                    _9394 = _9385;
                                    _9395 = _9373;
                                    _9396 = _9388;
                                    __defer_9276_9389 = true;
                                  } else {
                                    _9401 = _9367;
                                    _9402 = _9385;
                                    _9403 = _9373;
                                    _9404 = _9388;
                                    __defer_9276_9400 = true;
                                  }
                                } else {
                                  if (_9290) {
                                    _9294 = saturate(_9144 + 0.5f);  // [sem: expr_sat]
                                    _9300 = max(_9236, 0.0001f);
                                    _9303 = ((max(_9237, 0.0001f) - _9300) * exp2(log2(_9294) * max(_9238, 0.0001f))) + _9300;
                                    _9305 = atan(_9148 / _9140);
                                    _9308 = (_9140 < 0.0f);
                                    _9309 = (_9140 == 0.0f);
                                    _9310 = (_9148 >= 0.0f);
                                    _9311 = (_9148 < 0.0f);
                                    _9321 = max(((float)((uint)((uint)(_9215)))), 1.0f);
                                    _9322 = _9294 * _9219;
                                    _9333 = _9303 * _9212;
                                    _9335 = max((_9303 - _9333), 0.0f);
                                    _9336 = _9283 - _9335;
                                    _9337 = _9335 * (acos(min(max(cos(((((_9322 * -6.2831855f) - _9288) + select(and(_9309, _9310), 1.5707964f, select(and(_9309, _9311), -1.5707964f, select(and(_9308, _9311), (_9305 + -3.1415927f), select(and(_9308, _9310), (_9305 + 3.1415927f), _9305))))) * _9321) + _9222), -1.0f), 1.0f)) / _9321);
                                    _9342 = _9283 - _9303;
                                    _9351 = saturate(1.0f - (_9283 / _9303));  // [sem: expr_sat]
                                    _9354 = ((_9351 + _9322) * _9217) - _9288;
                                    _9355 = sin(_9354);
                                    _9356 = cos(_9354);
                                    _9390 = ((saturate(_9220) * (((-0.0f - _9342) - _9333) + sqrt((_9336 * _9336) + (_9337 * _9337)))) + _9342);
                                    _9391 = _9303;
                                    _9392 = 0.0f;
                                    _9393 = _9351;
                                    _9394 = ((_9356 * _9140) - (_9355 * _9148));
                                    _9395 = _9144;
                                    _9396 = ((_9356 * _9148) + (_9355 * _9140));
                                    __defer_9276_9389 = true;
                                  } else {
                                    _9401 = 0.0f;
                                    _9402 = _9140;
                                    _9403 = _9144;
                                    _9404 = _9148;
                                    __defer_9276_9400 = true;
                                  }
                                }
                                if (__defer_9276_9389) {
                                  _9416 = _9391;
                                  _9417 = _9392;
                                  _9418 = _9393;
                                  _9419 = _9394;
                                  _9420 = _9395;
                                  _9421 = _9396;
                                  _9422 = max(_9390, ((_9150 * 2.0f) + -1.0f));
                                }
                                if (__defer_9276_9400) {
                                  _9405 = _9402 * 2.0f;
                                  _9406 = _9403 * 2.0f;
                                  _9407 = _9404 * 2.0f;
                                  _9416 = 1.0f;
                                  _9417 = _9401;
                                  _9418 = _9287;
                                  _9419 = _9402;
                                  _9420 = _9403;
                                  _9421 = _9404;
                                  _9422 = (sqrt(((_9406 * _9406) + (_9405 * _9405)) + (_9407 * _9407)) + -1.0f);
                                }
                                if (_9205 > 0.0f) {
                                  _9425 = _9278 * _9228;
                                  _9429 = max(_9204, 0.0001f);
                                  _9447 = (_9422 - ((((__3__36__0__0__g_texCloudBase.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_9425 * _9232) + _9206) + (_9429 * _9419)), (((_9425 * _9233) + _9207) + (_9429 * _9420)), (((_9425 * _9234) + _9211) + (_9429 * _9421))), 0.0f)).x) + -0.5f) * _9205));
                                } else {
                                  _9447 = _9422;
                                }
                                if (and(_9289, (_9220 > 0.0f))) {
                                  _9452 = atan(_9148 / _9140);
                                  _9455 = (_9140 < 0.0f);
                                  _9456 = (_9140 == 0.0f);
                                  _9457 = (_9148 >= 0.0f);
                                  _9458 = (_9148 < 0.0f);
                                  _9480 = (_9447 - (((_9220 * 0.5f) * _9418) * cos(((((_9283 * _9219) - _9288) + select(and(_9456, _9457), 1.5707964f, select(and(_9456, _9458), -1.5707964f, select(and(_9455, _9458), (_9452 + -3.1415927f), select(and(_9455, _9457), (_9452 + 3.1415927f), _9452))))) * max(((float)((uint)((uint)(_9215)))), 1.0f)) + _9222)));
                                } else {
                                  _9480 = _9447;
                                }
                                if (and(_9290, (_9239 > 0.0f))) {
                                  _9488 = max(_9480, ((_9416 * _9239) - _9283));
                                } else {
                                  _9488 = _9480;
                                }
                                _9490 = max(_9202, 0.0001f);
                                _9496 = saturate((((_9201 - (_9417 * _9227)) + _9488) + _9490) / (_9490 * 2.0f));  // [sem: expr_sat]
                                _9501 = 1.0f - ((_9496 * _9496) * (3.0f - (_9496 * 2.0f)));
                                if (!or((_9501 >= 1.0f), or(or((_8226 == 1), (_9210 <= 0.0f)), (_9501 <= 0.0f)))) {
                                  _9510 = _9278 * _9229;
                                  _9514 = max(_9209, 0.0001f);
                                  _9538 = saturate(_9501 - ((((__3__36__0__0__g_texCloudDetail.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3((((_9510 * _9232) + _9206) + (_9514 * _9419)), (((_9510 * _9233) + _9207) + (_9514 * _9420)), (((_9510 * _9234) + _9211) + (_9514 * _9421))), 0.0f)).x) * _9210) * saturate(1.0f - abs((_9501 * 2.0f) + -1.0f))));
                                } else {
                                  _9538 = _9501;  // [sem: expr_sat]
                                }
                                _9543 = (((_9171 * _9200) * _9538) + _9113);
                              }
                            }
                          } else {
                            _9543 = _9113;
                          }
                        } else {
                          _9543 = _9113;
                        }
                      } else {
                        _9543 = _9113;
                      }
                      _9544 = (int)(_9114) + (int)(1);
                      if ((uint)_9544 < (uint)16) {
                        _9113 = _9543;
                        _9114 = _9544;
                        continue;
                      } else {
                        _9547 = _9543;
                      }
                    } else {
                      _9547 = _9113;
                    }
                    break;
                    break;
                  }
                  _9550 = saturate(_9547);  // [sem: _9547_sat]
                } else {
                  _9550 = 0.0f;  // [sem: _9547_sat]
                }
                _9557 = max(_7093, (_8205 * _8203));
                _9558 = ((_8205 * 20.0f) * (saturate(_9550 + (_9107 * _9097)) + saturate(_8896 + (_8450 * _8438))));
              } else {
                _7114 = 0.0f;
                _7115 = 0.0f;
                _7116 = 0;
                while(true) {
                  if ((uint)_7116 < (uint)_6514) {
                    if (!((((int)((uint)(1) << _7116)) & _515) == 0)) {
                      _7125 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7116]._relativeWorldToLocal)[0].x;
                      _7126 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7116]._relativeWorldToLocal)[1].x;
                      _7127 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7116]._relativeWorldToLocal)[2].x;
                      _7129 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7116]._relativeWorldToLocal)[0].y;
                      _7130 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7116]._relativeWorldToLocal)[1].y;
                      _7131 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7116]._relativeWorldToLocal)[2].y;
                      _7133 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7116]._relativeWorldToLocal)[0].z;
                      _7134 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7116]._relativeWorldToLocal)[1].z;
                      _7135 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7116]._relativeWorldToLocal)[2].z;
                      _7137 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7116]._relativeWorldToLocal)[0].w;
                      _7138 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7116]._relativeWorldToLocal)[1].w;
                      _7139 = float4x4(__3__37__0__0__g_cloudDensityVolumes[_7116]._relativeWorldToLocal)[2].w;
                      _7143 = mad(_7133, _5897, mad(_7129, _5896, (_7125 * _5895))) + _7137;
                      _7147 = mad(_7134, _5897, mad(_7130, _5896, (_7126 * _5895))) + _7138;
                      _7151 = mad(_7135, _5897, mad(_7131, _5896, (_7127 * _5895))) + _7139;
                      if (!or(or((abs(_7143) >= 0.5f), (abs(_7147) >= 0.5f)), (abs(_7151) >= 0.5f))) {
                        _7175 = __3__36__0__0__g_texCloudDensityVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(min(max((_7143 + 0.5f), 0.03125f), 0.96875f), min(max((_7147 + 0.5f), 0.03125f), 0.96875f), ((min(max((_7151 + 0.5f), 0.03125f), 0.96875f) + ((float)((uint)((uint)(_7116))))) * 0.0625f)), 0.0f);
                        _7181 = max(_7114, _7175.x);
                        _7182 = max(_7115, _7175.y);
                      } else {
                        _7181 = _7114;
                        _7182 = _7115;
                      }
                    } else {
                      _7181 = _7114;
                      _7182 = _7115;
                    }
                    _7183 = (int)(_7116) + (int)(1);
                    if ((uint)_7183 < (uint)16) {
                      _7114 = _7181;
                      _7115 = _7182;
                      _7116 = _7183;
                      continue;
                    } else {
                      _7186 = _7181;
                      _7187 = _7182;
                    }
                  } else {
                    _7186 = _7114;
                    _7187 = _7115;
                  }
                  break;
                  break;
                }
                _7196 = max(_7074, 1e-20f);
                _9557 = max(_7093, ((log2(max((1.0f - _7186), 0.0019607844f)) * -1.3862944f) / _7196));
                _9558 = ((log2(max((1.0f - _7187), 0.0019607844f)) * -1.3862944f) / _7196);
              }
            } else {
              _9557 = _7093;
              _9558 = _7097;
            }
          }
          _9559 = dot(float3(_6155, _6156, _6157), float3(_6274, _6275, _6276));
          _9560 = _atmosphereThickness;
          _9563 = min(max(_6277, 16.0f), (_9560 + -16.0f));
          _9571 = max(_9563, 0.0f);
          _9573 = _earthRadius;
          _9580 = (-0.0f - sqrt(((_9573 * 2.0f) + _9571) * _9571)) / (_9573 + _9571);
          if (_9559 > _9580) {
            _9603 = ((exp2(log2(saturate((_9559 - _9580) / (1.0f - _9580))) * 0.2f) * 0.4921875f) + 0.50390625f);
          } else {
            _9603 = ((exp2(log2(saturate((_9580 - _9559) / (_9580 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          }
          _9605 = (exp2(log2(saturate((_9563 + -16.0f) / (_9560 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f;
          _9608 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_9605, _9603), 0.0f);
          _9611 = dot(float3(_6155, _6156, _6157), float3(_6270, _6271, _6272));
          if (_9611 > _9580) {
            _9634 = ((exp2(log2(saturate((_9611 - _9580) / (1.0f - _9580))) * 0.2f) * 0.4921875f) + 0.50390625f);
          } else {
            _9634 = ((exp2(log2(saturate((_9580 - _9611) / (_9580 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          }
          _9635 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_9605, _9634), 0.0f);
          _9639 = _volumeFogScatterColor.x;
          _9640 = _volumeFogScatterColor.y;
          _9641 = _volumeFogScatterColor.z;
          if (_6147 > 1e-06f) {
            _9647 = (_6147 / max(_6147, 1e-06f));
          } else {
            _9647 = 1.0f;
          }
          _9656 = ((_6287 + _5841) * 12.5f) + _5837;
          _9657 = ((_6288 + _5842) * 12.5f) + _5838;
          _9658 = ((_6147 + _5843) * 12.5f) + _5855;
          _9659 = ((_7023 + _5844) * 12.5f) + _5840;
          _9660 = _9659 + _9658;
          _9661 = _9608.x + _9656;
          _9665 = _rayleighScatteringColor;
          _9668 = (float)((uint)((uint)(((uint)((uint)(_9665)) >> 16) & 255)));
          _9671 = (float)((uint)((uint)(((uint)((uint)(_9665)) >> 8) & 255)));
          _9673 = (float)((uint)((uint)(_9665 & 255)));
          _9677 = _mieAerosolDensity;
          _9678 = _mieAerosolAbsorption;
          _9680 = _9677 * 2e-05f;
          _9681 = _9680 * (_9678 + 1.0f);
          _9684 = _ozoneRatio;
          _9689 = _cloudScatteringCoefficient;
          _9690 = _distanceScale;
          _9691 = _9689 / _9690;
          _9692 = _9691 * (_9557 + _9660);
          // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
          // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
          _9693 = (_9668 * 1.9607843e-07f) + (_9684 * SKY_OZONE_1);
          _9695 = _9692 + (_9681 * (_9608.y + _9657));
          _9697 = (_9671 * 1.9607843e-07f) + (_9684 * SKY_OZONE_2);
          _9700 = (_9673 * 1.9607843e-07f) + (_9684 * SKY_OZONE_3);
          // RenoDX: <<< [Patch: SkySpectralOzone]
          _9706 = exp2(((_9693 * _9661) + _9695) * -1.442695f);
          _9707 = exp2(((_9697 * _9661) + _9695) * -1.442695f);
          _9708 = exp2(((_9700 * _9661) + _9695) * -1.442695f);
          // RenoDX: >>> [Patch: DawnDuskCloudReddening] [Version: 1.13.00]
          // Description: Attenuates only the exact green and blue members of this native RGB transmittance triplet using the path-specific cloud optical depth; red is unchanged and the helper returns identity unless all feature gates are active.
          float _rndx_cloud_red_6_9540 = CloudReddeningFactor(_9692, _dawnDuskFactor, false);
          _9707 *= _rndx_cloud_red_6_9540;
          _9708 *= _rndx_cloud_red_6_9540;
          // RenoDX: <<< [Patch: DawnDuskCloudReddening]
          _9721 = ((_9707 * 0.33951f) + (_9706 * 0.61312f)) + (_9708 * 0.04737f);
          _9722 = ((_9707 * 0.91636f) + (_9706 * 0.0702f)) + (_9708 * 0.01345f);
          _9723 = ((_9707 * 0.10958f) + (_9706 * 0.02062f)) + (_9708 * 0.8698f);
          _9724 = _9721 * _6288;
          _9725 = _9722 * _6288;
          _9726 = _9723 * _6288;
          _9727 = _9691 * _9690;
          _9734 = exp2(log2(1.0f - exp2((_9727 * -14.42695f) * _6147)) * 1.25f);
          _9738 = 1.0f - exp2((_9727 * -288.539f) * _7023);
          _9739 = _9738 * _7023;
          _9743 = _230 * 0.059683103f;
          _9747 = _miePhaseConst;
          _9748 = _9747 * _9747;
          _9754 = _9748 + 1.0f;
          _9761 = (((1.0f - _9748) * 3.0f) / ((_9748 + 2.0f) * 2.0f)) * 0.07957747f;
          _9763 = _mieScatterColor.x;
          _9764 = _mieScatterColor.y;
          _9765 = _mieScatterColor.z;
          // RenoDX: >>> [Patch: DawnDuskImprovements] [Version: 1.13.00]
          // Description: Companion copies of the sun Henyey-Greenstein phase terms computed with the
          //              dawn/dusk-boosted g (see the [Patch: DawnDuskImprovements] setup block near
          //              the top of main): the sun in-scatter path consumes the boosted phase for a
          //              stronger forward-scatter lobe around the low sun, while the moon HG (_9933)
          //              keeps the vanilla _9754/_9761. When Dawn/Dusk Improvements is Off (or the
          //              sun is outside the dawn/dusk window) _boostedMieG equals the vanilla
          //              _miePhaseConst, so the boosted result is bit-identical to the vanilla term
          //              it mirrors.
          // [DAWN_DUSK] Sun HG uses boosted g - moon HG (_9933) still uses vanilla _9754/_9761
          [branch]
          if (DAWN_DUSK_IMPROVEMENTS == 1.f) {
            float _9580b = _boostedMieG * _boostedMieG;
            float _9586b = _9580b + 1.0f;
            float _9593b = (((1.0f - _9580b) * 3.0f) / ((_9580b + 2.0f) * 2.0f)) * 0.07957746833562851f;
            _9767 = (_9593b * _9680) * (_230 / exp2(log2(_9586b - (_boostedMieG * _232)) * 1.5f));
          } else {
            _9767 = (_9761 * _9680) * (_230 / exp2(log2(_9754 - (_9747 * _232)) * 1.5f));
          }
          // RenoDX: <<< [Patch: DawnDuskImprovements]
          _9776 = _9734 * ((_240 * 64.0f) * _6147);
          _9783 = _258 * 2.0f;
          _9784 = (_9739 * _9721) * _9639;
          _9786 = (_9739 * _9722) * _9640;
          _9788 = (_9739 * _9723) * _9641;
          _9796 = _9677 * 0.00049999997f;
          _9800 = _258 * 50.0f;
          _9808 = _precomputedAmbients[48].x;
          _9809 = _precomputedAmbients[48].y;
          _9810 = _precomputedAmbients[48].z;
          _9821 = (_9691 * (_9558 + _9660)) + (_9681 * _9657);
          _9830 = exp2(((_9693 * _9656) + _9821) * -1.442695f);
          _9831 = exp2(((_9697 * _9656) + _9821) * -1.442695f);
          _9832 = exp2(((_9700 * _9656) + _9821) * -1.442695f);
          // RenoDX: >>> [Patch: DawnDuskCloudReddening] [Version: 1.13.00]
          // Description: Attenuates only the exact green and blue members of this native RGB transmittance triplet using the path-specific cloud optical depth; red is unchanged and the helper returns identity unless all feature gates are active.
          float _rndx_cloud_red_7_9664 = CloudReddeningFactor((_9691 * (_9558 + _9660)), _dawnDuskFactor, false);
          _9831 *= _rndx_cloud_red_7_9664;
          _9832 *= _rndx_cloud_red_7_9664;
          // RenoDX: <<< [Patch: DawnDuskCloudReddening]
          _9845 = ((_9831 * 0.33951f) + (_9830 * 0.61312f)) + (_9832 * 0.04737f);
          _9846 = ((_9831 * 0.91636f) + (_9830 * 0.0702f)) + (_9832 * 0.01345f);
          _9847 = ((_9831 * 0.10958f) + (_9830 * 0.02062f)) + (_9832 * 0.8698f);
          _9851 = _6288 * _9680;
          _9856 = _9691 * (_7023 + _6147);
          _9861 = _9845 * ((_9763 * _9851) + (_9856 * _9647));
          _9867 = _6287 * 4.901961e-06f;
          _9868 = _9867 * _9668;
          _9872 = _9846 * ((_9764 * _9851) + (_9856 * _9647));
          _9878 = _9867 * _9671;
          _9882 = _9847 * ((_9765 * _9851) + (_9856 * _9647));
          _9888 = _9867 * _9673;
          _9891 = _9635.x + _9656;
          _9895 = _9692 + (_9681 * (_9635.y + _9657));
          _9904 = exp2(((_9693 * _9891) + _9895) * -1.442695f);
          _9905 = exp2(((_9697 * _9891) + _9895) * -1.442695f);
          _9906 = exp2(((_9700 * _9891) + _9895) * -1.442695f);
          // RenoDX: >>> [Patch: DawnDuskCloudReddening] [Version: 1.13.00]
          // Description: Attenuates only the exact green and blue members of this native RGB transmittance triplet using the path-specific cloud optical depth; red is unchanged and the helper returns identity unless all feature gates are active.
          float _rndx_cloud_red_8_9738 = CloudReddeningFactor(_9692, _dawnDuskFactor, false);
          _9905 *= _rndx_cloud_red_8_9738;
          _9906 *= _rndx_cloud_red_8_9738;
          // RenoDX: <<< [Patch: DawnDuskCloudReddening]
          _9919 = ((_9905 * 0.33951f) + (_9904 * 0.61312f)) + (_9906 * 0.04737f);
          _9920 = ((_9905 * 0.91636f) + (_9904 * 0.0702f)) + (_9906 * 0.01345f);
          _9921 = ((_9905 * 0.10958f) + (_9904 * 0.02062f)) + (_9906 * 0.8698f);
          _9922 = _284 * 0.059683103f;
          _9933 = (_9851 * _9761) * (_284 / exp2(log2(_9754 - (_9747 * _285)) * 1.5f));
          _9939 = _9734 * ((_292 * 64.0f) * _6147);
          _9945 = ((_300 * 2.0f) * _7023) * _9738;
          // RenoDX: >>> [Patch: SkySpectralRayleigh] [Version: 1.16.00]
          // Description: Converts the Rayleigh in-scatter of this region's ray-march step with the
          //              spectral matrix instead of the vanilla RGB matrix, for the moon cluster
          //              (_9989/_9990/_9991) and the sun cluster (_9992/_9993/_9994) alike. In each
          //              cluster the Rayleigh sub-term is the one carrying a beta channel: the
          //              density carrier _9867 times the packed beta _9668/_9671/_9673, applied to
          //              a body+view transmittance times the body's Rayleigh phase (_9922 moon,
          //              _9743 sun) plus a view-only transmittance times that body's multi-scatter
          //              gather (_6266..5846 moon, _6263..5843 sun). Both halves are per-wavelength
          //              radiance, so each becomes a SKY_RAY_INSCATTER over the raw transmittance
          //              triple with the carrier passed through as the phase argument, which keeps
          //              the native scale exactly. The gather scalar stays factored onto the output
          //              row, matching the shipped pattern. Every other sub-term here is volume
          //              fog, cloud or Mie and carries no beta, so it keeps the vanilla matrix, and
          //              each disabled branch is the complete native expression.
          _9989 = (((SKY_SCATTERING ? (SKY_RAY_INSCATTER(0, _9904, _9905, _9906, _9668, _9671, _9673, _9922 * _9867) + (_6266 * SKY_RAY_INSCATTER(0, _9830, _9831, _9832, _9668, _9671, _9673, _9867))) : (_9868 * ((_9919 * _9922) + (_9845 * _6266)))) + _5831) + (((((_9933 * _9763) + ((_9945 + (_9939 * _9647)) * _9691)) * _9919) + (_9861 * _6266)) * 25.0f));
          _9990 = (((SKY_SCATTERING ? (SKY_RAY_INSCATTER(1, _9904, _9905, _9906, _9668, _9671, _9673, _9922 * _9867) + (_6267 * SKY_RAY_INSCATTER(1, _9830, _9831, _9832, _9668, _9671, _9673, _9867))) : (_9878 * ((_9920 * _9922) + (_9846 * _6267)))) + _5832) + (((((_9933 * _9764) + ((_9945 + (_9939 * _9647)) * _9691)) * _9920) + (_9872 * _6267)) * 25.0f));
          _9991 = (((SKY_SCATTERING ? (SKY_RAY_INSCATTER(2, _9904, _9905, _9906, _9668, _9671, _9673, _9922 * _9867) + (_6268 * SKY_RAY_INSCATTER(2, _9830, _9831, _9832, _9668, _9671, _9673, _9867))) : (_9888 * ((_9921 * _9922) + (_9847 * _6268)))) + _5833) + (((((_9933 * _9765) + ((_9945 + (_9939 * _9647)) * _9691)) * _9921) + (_9882 * _6268)) * 25.0f));
          _9992 = (((_9808 * ((_9724 * _9796) + (_9784 * _9800))) + _5834) + (((SKY_SCATTERING ? ((_6263 * SKY_RAY_INSCATTER(0, _9830, _9831, _9832, _9668, _9671, _9673, _9867)) + SKY_RAY_INSCATTER(0, _9706, _9707, _9708, _9668, _9671, _9673, _9743 * _9867)) : (_9868 * ((_9845 * _6263) + (_9721 * _9743)))) + (((((_9767 * _9724) * _9763) + ((((_9776 * _9647) * _9721) + (_9784 * _9783)) * _9691)) + (_9861 * _6263)) * 25.0f)) * _215));
          _9993 = (((_9809 * ((_9725 * _9796) + (_9786 * _9800))) + _5835) + (((SKY_SCATTERING ? ((_6264 * SKY_RAY_INSCATTER(1, _9830, _9831, _9832, _9668, _9671, _9673, _9867)) + SKY_RAY_INSCATTER(1, _9706, _9707, _9708, _9668, _9671, _9673, _9743 * _9867)) : (_9878 * ((_9846 * _6264) + (_9722 * _9743)))) + (((((_9767 * _9725) * _9764) + ((((_9776 * _9647) * _9722) + (_9786 * _9783)) * _9691)) + (_9872 * _6264)) * 25.0f)) * _215));
          _9994 = (((_9810 * ((_9726 * _9796) + (_9788 * _9800))) + _5836) + (((SKY_SCATTERING ? ((_6265 * SKY_RAY_INSCATTER(2, _9830, _9831, _9832, _9668, _9671, _9673, _9867)) + SKY_RAY_INSCATTER(2, _9706, _9707, _9708, _9668, _9671, _9673, _9743 * _9867)) : (_9888 * ((_9847 * _6265) + (_9723 * _9743)))) + (((((_9767 * _9726) * _9765) + ((((_9776 * _9647) * _9723) + (_9788 * _9783)) * _9691)) + (_9882 * _6265)) * 25.0f)) * _215));
          // RenoDX: <<< [Patch: SkySpectralRayleigh]
          _9995 = _9656;
          _9996 = _9657;
          _9997 = _9658;
          _9998 = _9659;
          _9999 = _699;
          _10000 = _700;
          _10001 = _701;
          _10002 = _687;
        } else {
          _9989 = _5831;
          _9990 = _5832;
          _9991 = _5833;
          _9992 = _5834;
          _9993 = _5835;
          _9994 = _5836;
          _9995 = _5837;
          _9996 = _5838;
          _9997 = _5855;
          _9998 = _5840;
          _9999 = _699;
          _10000 = _700;
          _10001 = _701;
          _10002 = _687;
        }
        __defer_271_9988 = true;
      } else {
        _10004 = _687;
        _10005 = _699;
        _10006 = _700;
        _10007 = _701;
        _10008 = _5837;
        _10009 = _5838;
        _10010 = _5855;
        _10011 = _5840;
        _10012 = _5834;
        _10013 = _5835;
        _10014 = _5836;
        _10015 = _5831;
        _10016 = _5832;
        _10017 = _5833;
        __defer_271_10003 = true;
      }
    } else {
      _9989 = 0.0f;
      _9990 = 0.0f;
      _9991 = 0.0f;
      _9992 = 0.0f;
      _9993 = 0.0f;
      _9994 = 0.0f;
      _9995 = 0.0f;
      _9996 = 0.0f;
      _9997 = 0.0f;
      _9998 = 0.0f;
      _9999 = _155;
      _10000 = _156;
      _10001 = _157;
      _10002 = 0.0f;
      __defer_271_9988 = true;
    }
    if (__defer_271_9988) {
      if (!_148) {
        _10004 = _10002;
        _10005 = _9999;
        _10006 = _10000;
        _10007 = _10001;
        _10008 = _9995;
        _10009 = _9996;
        _10010 = _9997;
        _10011 = _9998;
        _10012 = _9992;
        _10013 = _9993;
        _10014 = _9994;
        _10015 = _9989;
        _10016 = _9990;
        _10017 = _9991;
        __defer_271_10003 = true;
      } else {
        _10587 = _10002;
        _10588 = _9995;
        _10589 = _9996;
        _10590 = _9997;
        _10591 = _9998;
        _10592 = _9992;
        _10593 = _9993;
        _10594 = _9994;
        _10595 = _9989;
        _10596 = _9990;
        _10597 = _9991;
        _10598 = 1.0f;
        _10599 = 1.0f;
        _10600 = 1.0f;
        _10601 = 0.0f;
        _10602 = 0.0f;
        _10603 = 0.0f;
        _10604 = 0.0f;
        _10605 = 0.0f;
        _10606 = 0.0f;
      }
    }
    if (__defer_271_10003) {
      if (_303 < _131) {
        _10023 = _155 + (_132 * _131);
        _10024 = _156 + (_133 * _131);
        _10025 = _157 + (_134 * _131);
        _10027 = _sunDirection.x;
        _10028 = _sunDirection.y;
        _10029 = _sunDirection.z;
        _10031 = _earthRadius;
        _10032 = _10031 + _10006;
        _10038 = sqrt(((_10007 * _10007) + (_10005 * _10005)) + (_10032 * _10032));
        _10039 = _10005 / _10038;
        _10040 = _10032 / _10038;
        _10041 = _10007 / _10038;
        _10044 = dot(float3(_10039, _10040, _10041), float3(_132, _133, _134));
        _10046 = dot(float3(_132, _133, _134), float3(_10027, _10028, _10029));
        _10048 = _atmosphereThickness;
        _10049 = _10048 + -16.0f;
        _10051 = min(max(max((_10038 - _10031), 0.01f), 16.0f), _10049);
        _10053 = _10048 + -32.0f;
        _10059 = max(_10051, 0.0f);
        _10060 = _10031 * 2.0f;
        _10066 = (-0.0f - sqrt((_10059 + _10060) * _10059)) / (_10059 + _10031);
        _10067 = (_10044 > _10066);
        if (_10067) {
          _10089 = ((exp2(log2(saturate((_10044 - _10066) / (1.0f - _10066))) * 0.2f) * 0.4921875f) + 0.50390625f);
        } else {
          _10089 = ((exp2(log2(saturate((_10066 - _10044) / (_10066 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
        }
        _10091 = (exp2(log2(saturate((_10051 + -16.0f) / _10053)) * 0.5f) * 0.96875f) + 0.015625f;
        _10096 = (1.0f - exp2(-1.1541561f - (dot(float3(_10039, _10040, _10041), float3(_10027, _10028, _10029)) * 4.039546f))) * 1.0280913f;
        _10099 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10091, _10089, _10096), 0.0f);
        _10104 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10091, _10089, _10096), 0.0f);
        _10109 = _miePhaseConst;
        _10111 = (_10046 * _10046) + 1.0f;
        _10112 = _10111 * 0.059683103f;
        _10116 = _10109 * _10109;
        _10122 = _10116 + 1.0f;
        _10123 = _10109 * 2.0f;
        _10130 = (((1.0f - _10116) * 3.0f) / ((_10116 + 2.0f) * 2.0f)) * 0.07957747f;
        // RenoDX: >>> [Patch: DawnDuskImprovements] [Version: 1.13.00]
        // Description: Uses the boosted Mie-g formula only inside the explicit Dawn/Dusk gate and executes the exact clean native assignment in the Off branch.
        [branch]
        if (DAWN_DUSK_IMPROVEMENTS == 1.f) {
          float _rndx_mie_g2_9963 = _boostedMieG * _boostedMieG;
          float _rndx_mie_g2p1_9963 = _rndx_mie_g2_9963 + 1.0f;
          float _rndx_mie_g2x_9963 = _boostedMieG * 2.0f;
          float _rndx_mie_norm_9963 = (((1.0f - _rndx_mie_g2_9963) * 3.0f) / ((_rndx_mie_g2_9963 + 2.0f) * 2.0f)) * 0.07957747f;
          _10131 = (_10111 / exp2(log2(_rndx_mie_g2p1_9963 - (_rndx_mie_g2x_9963 * _10046)) * 1.5f)) * _rndx_mie_norm_9963;
        } else {
          _10131 = (_10111 / exp2(log2(_10122 - (_10123 * _10046)) * 1.5f)) * _10130;
        }
        // RenoDX: <<< [Patch: DawnDuskImprovements]
        _10136 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10091, _10089, _10096), 0.0f);
        _10141 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10091, _10089, _10096), 0.0f);
        _10145 = _10031 + _10024;
        _10151 = sqrt(((_10025 * _10025) + (_10023 * _10023)) + (_10145 * _10145));
        _10152 = _10023 / _10151;
        _10153 = _10145 / _10151;
        _10154 = _10025 / _10151;
        _10157 = dot(float3(_10152, _10153, _10154), float3(_132, _133, _134));
        _10160 = min(max(max((_10151 - _10031), 0.01f), 16.0f), _10049);
        _10167 = max(_10160, 0.0f);
        _10173 = (-0.0f - sqrt((_10167 + _10060) * _10167)) / (_10167 + _10031);
        _10174 = (_10157 > _10173);
        if (_10174) {
          _10196 = ((exp2(log2(saturate((_10157 - _10173) / (1.0f - _10173))) * 0.2f) * 0.4921875f) + 0.50390625f);
        } else {
          _10196 = ((exp2(log2(saturate((_10173 - _10157) / (_10173 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
        }
        _10198 = (exp2(log2(saturate((_10160 + -16.0f) / _10053)) * 0.5f) * 0.96875f) + 0.015625f;
        _10203 = (1.0f - exp2(-1.1541561f - (dot(float3(_10152, _10153, _10154), float3(_10027, _10028, _10029)) * 4.039546f))) * 1.0280913f;
        _10204 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10198, _10196, _10203), 0.0f);
        _10208 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10198, _10196, _10203), 0.0f);
        _10218 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10198, _10196, _10203), 0.0f);
        _10222 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10198, _10196, _10203), 0.0f);
        _10235 = dot(float3(_10005, _10032, _10007), float3(_132, _133, _134));
        _10236 = _10235 / _10038;
        _10237 = _10005 - _10023;
        _10238 = _10006 - _10024;
        _10239 = _10007 - _10025;
        _10245 = sqrt(((_10238 * _10238) + (_10237 * _10237)) + (_10239 * _10239));
        _10246 = _rayleighScaledHeight;
        _10247 = _mieScaledHeight;
        _10252 = sqrt((0.5f / _10246) * _10038);
        _10253 = sqrt((0.5f / _10247) * _10038);
        _10255 = (_10245 + _10235) / _10038;
        _10256 = _10252 * _10236;
        _10257 = _10255 * _10252;
        _10258 = _10253 * _10236;
        _10259 = _10255 * _10253;
        _10280 = (float)((int)((int)((int)(uint)((int)(_10256 > 0.0f))) - (int)((int)(uint)((int)(_10256 < 0.0f)))));
        _10281 = (float)((int)((int)((int)(uint)((int)(_10257 > 0.0f))) - (int)((int)(uint)((int)(_10257 < 0.0f)))));
        _10282 = (float)((int)((int)((int)(uint)((int)(_10258 > 0.0f))) - (int)((int)(uint)((int)(_10258 < 0.0f)))));
        _10283 = (float)((int)((int)((int)(uint)((int)(_10259 > 0.0f))) - (int)((int)(uint)((int)(_10259 < 0.0f)))));
        _10284 = _10256 * _10256;
        _10285 = _10258 * _10258;
        _10286 = (_10281 > _10280);
        if (_10286) {
          _10291 = exp2(_10284 * 1.442695f);
        } else {
          _10291 = 0.0f;
        }
        _10292 = (_10283 > _10282);
        if (_10292) {
          _10297 = exp2(_10285 * 1.442695f);
        } else {
          _10297 = 0.0f;
        }
        _10328 = -0.0f - _10245;
        _10334 = ((_10245 / (_10038 * 2.0f)) + _10236) * 1.442695f;
        _10341 = _10038 * 6.2831f;
        _10346 = _10031 - _10038;
        _10353 = exp2((_10346 / _10246) * 1.442695f) * sqrt(_10246 * _10341);
        _10354 = dot(float2((_10280 / (sqrt((_10284 * 1.52f) + 4.0f) + (abs(_10256) * 2.3193f))), (exp2(_10334 * (_10328 / _10246)) * (_10281 / (sqrt(((_10257 * _10257) * 1.52f) + 4.0f) + (abs(_10257) * 2.3193f))))), float2(1.0f, -1.0f));
        _10355 = dot(float2((_10282 / (sqrt((_10285 * 1.52f) + 4.0f) + (abs(_10258) * 2.3193f))), (exp2(_10334 * (_10328 / _10247)) * (_10283 / (sqrt(((_10259 * _10259) * 1.52f) + 4.0f) + (abs(_10259) * 2.3193f))))), float2(1.0f, -1.0f));
        _10358 = (_10354 + _10291) * _10353;
        _10360 = _rayleighScatteringColor;
        _10372 = _mieAerosolDensity;
        _10373 = _mieAerosolAbsorption;
        _10378 = ((_10373 + 1.0f) * _10372) * ((sqrt(_10247 * _10341) * 2e-05f) * exp2((_10346 / _10247) * 1.442695f));
        _10379 = _10378 * (_10355 + _10297);
        _10381 = _ozoneRatio;
        // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
        // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
        _10385 = (((float)((uint)((uint)(((uint)((uint)(_10360)) >> 16) & 255)))) * 1.9607843e-07f) + (_10381 * SKY_OZONE_1);
        _10388 = (((float)((uint)((uint)(((uint)((uint)(_10360)) >> 8) & 255)))) * 1.9607843e-07f) + (_10381 * SKY_OZONE_2);
        _10391 = (((float)((uint)((uint)(_10360 & 255)))) * 1.9607843e-07f) + (_10381 * SKY_OZONE_3);
        // RenoDX: <<< [Patch: SkySpectralOzone]
        _10397 = exp2(((_10385 * _10358) + _10379) * -1.442695f);
        _10398 = exp2(((_10388 * _10358) + _10379) * -1.442695f);
        _10399 = exp2(((_10391 * _10358) + _10379) * -1.442695f);
        _10419 = _moonDirection.x;
        _10420 = _moonDirection.y;
        _10421 = _moonDirection.z;
        _10423 = dot(float3(_132, _133, _134), float3(_10419, _10420, _10421));
        if (_10067) {
          _10445 = ((exp2(log2(saturate((_10044 - _10066) / (1.0f - _10066))) * 0.2f) * 0.4921875f) + 0.50390625f);
        } else {
          _10445 = ((exp2(log2(saturate((_10066 - _10044) / (_10066 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
        }
        _10450 = (1.0f - exp2(-1.1541561f - (dot(float3(_10039, _10040, _10041), float3(_10419, _10420, _10421)) * 4.039546f))) * 1.0280913f;
        _10451 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10091, _10445, _10450), 0.0f);
        _10455 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10091, _10445, _10450), 0.0f);
        _10460 = (_10423 * _10423) + 1.0f;
        _10461 = _10460 * 0.059683103f;
        _10471 = (_10460 / exp2(log2(_10122 - (_10123 * _10423)) * 1.5f)) * _10130;
        _10475 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10091, _10445, _10450), 0.0f);
        _10479 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10091, _10445, _10450), 0.0f);
        if (_10174) {
          _10505 = ((exp2(log2(saturate((_10157 - _10173) / (1.0f - _10173))) * 0.2f) * 0.4921875f) + 0.50390625f);
        } else {
          _10505 = ((exp2(log2(saturate((_10173 - _10157) / (_10173 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
        }
        _10510 = (1.0f - exp2(-1.1541561f - (dot(float3(_10152, _10153, _10154), float3(_10419, _10420, _10421)) * 4.039546f))) * 1.0280913f;
        _10511 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10198, _10505, _10510), 0.0f);
        _10515 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10198, _10505, _10510), 0.0f);
        _10525 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10198, _10505, _10510), 0.0f);
        _10529 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10198, _10505, _10510), 0.0f);
        if (_10286) {
          _10546 = exp2(_10284 * 1.442695f);
        } else {
          _10546 = 0.0f;
        }
        if (_10292) {
          _10551 = exp2(_10285 * 1.442695f);
        } else {
          _10551 = 0.0f;
        }
        _10554 = (_10546 + _10354) * _10353;
        _10555 = _10378 * (_10551 + _10355);
        _10587 = _10004;
        _10588 = _10008;
        _10589 = _10009;
        _10590 = _10010;
        _10591 = _10011;
        _10592 = _10012;
        _10593 = _10013;
        _10594 = _10014;
        _10595 = _10015;
        _10596 = _10016;
        _10597 = _10017;
        _10598 = _10397;
        _10599 = _10398;
        _10600 = _10399;
        _10601 = max(0.0f, (((((_10131 * _10104.x) + (_10099.x * _10112)) + _10136.x) + _10141.x) - (_10397 * ((((_10208.x * _10131) + (_10204.x * _10112)) + _10218.x) + _10222.x))));
        _10602 = max(0.0f, (((((_10131 * _10104.y) + (_10099.y * _10112)) + _10136.y) + _10141.y) - (_10398 * ((((_10208.y * _10131) + (_10204.y * _10112)) + _10218.y) + _10222.y))));
        _10603 = max(0.0f, (((((_10131 * _10104.z) + (_10099.z * _10112)) + _10136.z) + _10141.z) - (_10399 * ((((_10208.z * _10131) + (_10204.z * _10112)) + _10218.z) + _10222.z))));
        _10604 = max(0.0f, (((((_10471 * _10455.x) + (_10451.x * _10461)) + _10475.x) + _10479.x) - (exp2((_10555 + (_10554 * _10385)) * -1.442695f) * ((((_10515.x * _10471) + (_10511.x * _10461)) + _10525.x) + _10529.x))));
        _10605 = max(0.0f, (((((_10471 * _10455.y) + (_10451.y * _10461)) + _10475.y) + _10479.y) - (exp2((_10555 + (_10554 * _10388)) * -1.442695f) * ((((_10515.y * _10471) + (_10511.y * _10461)) + _10525.y) + _10529.y))));
        _10606 = max(0.0f, (((((_10471 * _10455.z) + (_10451.z * _10461)) + _10475.z) + _10479.z) - (exp2((_10555 + (_10554 * _10391)) * -1.442695f) * ((((_10515.z * _10471) + (_10511.z * _10461)) + _10525.z) + _10529.z))));
      } else {
        _10587 = _10004;
        _10588 = _10008;
        _10589 = _10009;
        _10590 = _10010;
        _10591 = _10011;
        _10592 = _10012;
        _10593 = _10013;
        _10594 = _10014;
        _10595 = _10015;
        _10596 = _10016;
        _10597 = _10017;
        _10598 = 1.0f;
        _10599 = 1.0f;
        _10600 = 1.0f;
        _10601 = 0.0f;
        _10602 = 0.0f;
        _10603 = 0.0f;
        _10604 = 0.0f;
        _10605 = 0.0f;
        _10606 = 0.0f;
      }
    }
    if (_10587 < _304) {
      _10612 = (_304 * _132) + _155;
      _10613 = (_304 * _134) + _157;
      _10615 = _distanceScale;
      _10617 = min((_10615 * _10587), _304);
      _10621 = (_10617 * _132) + _155;
      _10622 = (_10617 * _134) + _157;
      _10624 = _sunDirection.x;
      _10625 = _sunDirection.y;
      _10626 = _sunDirection.z;
      _10628 = _earthRadius;
      _10629 = _10628 + _156;
      _10630 = _10629 + (_10617 * _133);
      _10636 = sqrt(((_10622 * _10622) + (_10621 * _10621)) + (_10630 * _10630));
      _10637 = _10621 / _10636;
      _10638 = _10630 / _10636;
      _10639 = _10622 / _10636;
      _10642 = dot(float3(_10637, _10638, _10639), float3(_132, _133, _134));
      _10644 = dot(float3(_132, _133, _134), float3(_10624, _10625, _10626));
      _10646 = _atmosphereThickness;
      _10647 = _10646 + -16.0f;
      _10649 = min(max(max((_10636 - _10628), 0.01f), 16.0f), _10647);
      _10651 = _10646 + -32.0f;
      _10657 = max(_10649, 0.0f);
      _10658 = _10628 * 2.0f;
      _10664 = (-0.0f - sqrt((_10657 + _10658) * _10657)) / (_10657 + _10628);
      _10665 = (_10642 > _10664);
      if (_10665) {
        _10687 = ((exp2(log2(saturate((_10642 - _10664) / (1.0f - _10664))) * 0.2f) * 0.4921875f) + 0.50390625f);
      } else {
        _10687 = ((exp2(log2(saturate((_10664 - _10642) / (_10664 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
      }
      _10689 = (exp2(log2(saturate((_10649 + -16.0f) / _10651)) * 0.5f) * 0.96875f) + 0.015625f;
      _10694 = (1.0f - exp2(-1.1541561f - (dot(float3(_10637, _10638, _10639), float3(_10624, _10625, _10626)) * 4.039546f))) * 1.0280913f;
      _10697 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10689, _10687, _10694), 0.0f);
      _10702 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10689, _10687, _10694), 0.0f);
      _10707 = _miePhaseConst;
      _10709 = (_10644 * _10644) + 1.0f;
      _10710 = _10709 * 0.059683103f;
      _10714 = _10707 * _10707;
      _10720 = _10714 + 1.0f;
      _10721 = _10707 * 2.0f;
      _10728 = (((1.0f - _10714) * 3.0f) / ((_10714 + 2.0f) * 2.0f)) * 0.07957747f;
      // RenoDX: >>> [Patch: DawnDuskImprovements] [Version: 1.13.00]
      // Description: Uses the boosted Mie-g formula only inside the explicit Dawn/Dusk gate and executes the exact clean native assignment in the Off branch.
      [branch]
      if (DAWN_DUSK_IMPROVEMENTS == 1.f) {
        float _rndx_mie_g2_10561 = _boostedMieG * _boostedMieG;
        float _rndx_mie_g2p1_10561 = _rndx_mie_g2_10561 + 1.0f;
        float _rndx_mie_g2x_10561 = _boostedMieG * 2.0f;
        float _rndx_mie_norm_10561 = (((1.0f - _rndx_mie_g2_10561) * 3.0f) / ((_rndx_mie_g2_10561 + 2.0f) * 2.0f)) * 0.07957747f;
        _10729 = (_10709 / exp2(log2(_rndx_mie_g2p1_10561 - (_rndx_mie_g2x_10561 * _10644)) * 1.5f)) * _rndx_mie_norm_10561;
      } else {
        _10729 = (_10709 / exp2(log2(_10720 - (_10721 * _10644)) * 1.5f)) * _10728;
      }
      // RenoDX: <<< [Patch: DawnDuskImprovements]
      _10734 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10689, _10687, _10694), 0.0f);
      _10739 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10689, _10687, _10694), 0.0f);
      _10743 = _10629 + (_304 * _133);
      _10749 = sqrt(((_10613 * _10613) + (_10612 * _10612)) + (_10743 * _10743));
      _10750 = _10612 / _10749;
      _10751 = _10743 / _10749;
      _10752 = _10613 / _10749;
      _10755 = dot(float3(_10750, _10751, _10752), float3(_132, _133, _134));
      _10758 = min(max(max((_10749 - _10628), 0.01f), 16.0f), _10647);
      _10765 = max(_10758, 0.0f);
      _10771 = (-0.0f - sqrt((_10765 + _10658) * _10765)) / (_10765 + _10628);
      _10772 = (_10755 > _10771);
      if (_10772) {
        _10794 = ((exp2(log2(saturate((_10755 - _10771) / (1.0f - _10771))) * 0.2f) * 0.4921875f) + 0.50390625f);
      } else {
        _10794 = ((exp2(log2(saturate((_10771 - _10755) / (_10771 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
      }
      _10796 = (exp2(log2(saturate((_10758 + -16.0f) / _10651)) * 0.5f) * 0.96875f) + 0.015625f;
      _10801 = (1.0f - exp2(-1.1541561f - (dot(float3(_10750, _10751, _10752), float3(_10624, _10625, _10626)) * 4.039546f))) * 1.0280913f;
      _10802 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10796, _10794, _10801), 0.0f);
      _10806 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10796, _10794, _10801), 0.0f);
      _10816 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10796, _10794, _10801), 0.0f);
      _10820 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10796, _10794, _10801), 0.0f);
      _10833 = dot(float3(_10621, _10630, _10622), float3(_132, _133, _134));
      _10834 = _10833 / _10636;
      _10835 = _10617 - _304;
      _10836 = _10835 * _132;
      _10837 = _10835 * _133;
      _10838 = _10835 * _134;
      _10844 = sqrt(((_10836 * _10836) + (_10837 * _10837)) + (_10838 * _10838));
      _10845 = _rayleighScaledHeight;
      _10846 = _mieScaledHeight;
      _10851 = sqrt((0.5f / _10845) * _10636);
      _10852 = sqrt((0.5f / _10846) * _10636);
      _10854 = (_10844 + _10833) / _10636;
      _10855 = _10851 * _10834;
      _10856 = _10854 * _10851;
      _10857 = _10852 * _10834;
      _10858 = _10854 * _10852;
      _10879 = (float)((int)((int)((int)(uint)((int)(_10855 > 0.0f))) - (int)((int)(uint)((int)(_10855 < 0.0f)))));
      _10880 = (float)((int)((int)((int)(uint)((int)(_10856 > 0.0f))) - (int)((int)(uint)((int)(_10856 < 0.0f)))));
      _10881 = (float)((int)((int)((int)(uint)((int)(_10857 > 0.0f))) - (int)((int)(uint)((int)(_10857 < 0.0f)))));
      _10882 = (float)((int)((int)((int)(uint)((int)(_10858 > 0.0f))) - (int)((int)(uint)((int)(_10858 < 0.0f)))));
      _10883 = _10855 * _10855;
      _10884 = _10857 * _10857;
      _10885 = (_10880 > _10879);
      if (_10885) {
        _10890 = exp2(_10883 * 1.442695f);
      } else {
        _10890 = 0.0f;
      }
      _10891 = (_10882 > _10881);
      if (_10891) {
        _10896 = exp2(_10884 * 1.442695f);
      } else {
        _10896 = 0.0f;
      }
      _10927 = -0.0f - _10844;
      _10933 = ((_10844 / (_10636 * 2.0f)) + _10834) * 1.442695f;
      _10940 = _10636 * 6.2831f;
      _10945 = _10628 - _10636;
      _10952 = exp2((_10945 / _10845) * 1.442695f) * sqrt(_10845 * _10940);
      _10953 = dot(float2((_10879 / (sqrt((_10883 * 1.52f) + 4.0f) + (abs(_10855) * 2.3193f))), (exp2(_10933 * (_10927 / _10845)) * (_10880 / (sqrt(((_10856 * _10856) * 1.52f) + 4.0f) + (abs(_10856) * 2.3193f))))), float2(1.0f, -1.0f));
      _10954 = dot(float2((_10881 / (sqrt((_10884 * 1.52f) + 4.0f) + (abs(_10857) * 2.3193f))), (exp2(_10933 * (_10927 / _10846)) * (_10882 / (sqrt(((_10858 * _10858) * 1.52f) + 4.0f) + (abs(_10858) * 2.3193f))))), float2(1.0f, -1.0f));
      _10957 = (_10953 + _10890) * _10952;
      _10959 = _rayleighScatteringColor;
      _10971 = _mieAerosolDensity;
      _10972 = _mieAerosolAbsorption;
      _10977 = ((_10972 + 1.0f) * _10971) * ((sqrt(_10846 * _10940) * 2e-05f) * exp2((_10945 / _10846) * 1.442695f));
      _10978 = _10977 * (_10954 + _10896);
      _10979 = _ozoneRatio;
      // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
      // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
      _10983 = (((float)((uint)((uint)(((uint)((uint)(_10959)) >> 16) & 255)))) * 1.9607843e-07f) + (_10979 * SKY_OZONE_1);
      _10986 = (((float)((uint)((uint)(((uint)((uint)(_10959)) >> 8) & 255)))) * 1.9607843e-07f) + (_10979 * SKY_OZONE_2);
      _10989 = (((float)((uint)((uint)(_10959 & 255)))) * 1.9607843e-07f) + (_10979 * SKY_OZONE_3);
      // RenoDX: <<< [Patch: SkySpectralOzone]
      _10995 = exp2(((_10983 * _10957) + _10978) * -1.442695f);
      _10996 = exp2(((_10986 * _10957) + _10978) * -1.442695f);
      _10997 = exp2(((_10989 * _10957) + _10978) * -1.442695f);
      _11017 = _moonDirection.x;
      _11018 = _moonDirection.y;
      _11019 = _moonDirection.z;
      _11021 = dot(float3(_132, _133, _134), float3(_11017, _11018, _11019));
      if (_10665) {
        _11043 = ((exp2(log2(saturate((_10642 - _10664) / (1.0f - _10664))) * 0.2f) * 0.4921875f) + 0.50390625f);
      } else {
        _11043 = ((exp2(log2(saturate((_10664 - _10642) / (_10664 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
      }
      _11048 = (1.0f - exp2(-1.1541561f - (dot(float3(_10637, _10638, _10639), float3(_11017, _11018, _11019)) * 4.039546f))) * 1.0280913f;
      _11049 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10689, _11043, _11048), 0.0f);
      _11053 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10689, _11043, _11048), 0.0f);
      _11058 = (_11021 * _11021) + 1.0f;
      _11059 = _11058 * 0.059683103f;
      _11069 = (_11058 / exp2(log2(_10720 - (_10721 * _11021)) * 1.5f)) * _10728;
      _11073 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10689, _11043, _11048), 0.0f);
      _11077 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10689, _11043, _11048), 0.0f);
      if (_10772) {
        _11103 = ((exp2(log2(saturate((_10755 - _10771) / (1.0f - _10771))) * 0.2f) * 0.4921875f) + 0.50390625f);
      } else {
        _11103 = ((exp2(log2(saturate((_10771 - _10755) / (_10771 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
      }
      _11108 = (1.0f - exp2(-1.1541561f - (dot(float3(_10750, _10751, _10752), float3(_11017, _11018, _11019)) * 4.039546f))) * 1.0280913f;
      _11109 = __3__36__0__0__g_texPrecomputedLUTSingleRayleigh.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10796, _11103, _11108), 0.0f);
      _11113 = __3__36__0__0__g_texPrecomputedLUTSingleMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10796, _11103, _11108), 0.0f);
      _11123 = __3__36__0__0__g_texPrecomputedLUTMulti.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10796, _11103, _11108), 0.0f);
      _11127 = __3__36__0__0__g_texPrecomputedLUTMultiMie.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_10796, _11103, _11108), 0.0f);
      if (_10885) {
        _11144 = exp2(_10883 * 1.442695f);
      } else {
        _11144 = 0.0f;
      }
      if (_10891) {
        _11149 = exp2(_10884 * 1.442695f);
      } else {
        _11149 = 0.0f;
      }
      _11152 = (_11144 + _10953) * _10952;
      _11153 = _10977 * (_11149 + _10954);
      _11185 = _10995;
      _11186 = _10996;
      _11187 = _10997;
      _11188 = max(0.0f, (((((_10729 * _10702.x) + (_10697.x * _10710)) + _10734.x) + _10739.x) - (_10995 * ((((_10806.x * _10729) + (_10802.x * _10710)) + _10816.x) + _10820.x))));
      _11189 = max(0.0f, (((((_10729 * _10702.y) + (_10697.y * _10710)) + _10734.y) + _10739.y) - (_10996 * ((((_10806.y * _10729) + (_10802.y * _10710)) + _10816.y) + _10820.y))));
      _11190 = max(0.0f, (((((_10729 * _10702.z) + (_10697.z * _10710)) + _10734.z) + _10739.z) - (_10997 * ((((_10806.z * _10729) + (_10802.z * _10710)) + _10816.z) + _10820.z))));
      _11191 = max(0.0f, (((((_11069 * _11053.x) + (_11049.x * _11059)) + _11073.x) + _11077.x) - (exp2((_11153 + (_11152 * _10983)) * -1.442695f) * ((((_11113.x * _11069) + (_11109.x * _11059)) + _11123.x) + _11127.x))));
      _11192 = max(0.0f, (((((_11069 * _11053.y) + (_11049.y * _11059)) + _11073.y) + _11077.y) - (exp2((_11153 + (_11152 * _10986)) * -1.442695f) * ((((_11113.y * _11069) + (_11109.y * _11059)) + _11123.y) + _11127.y))));
      _11193 = max(0.0f, (((((_11069 * _11053.z) + (_11049.z * _11059)) + _11073.z) + _11077.z) - (exp2((_11153 + (_11152 * _10989)) * -1.442695f) * ((((_11113.z * _11069) + (_11109.z * _11059)) + _11123.z) + _11127.z))));
    } else {
      _11185 = _10598;
      _11186 = _10599;
      _11187 = _10600;
      _11188 = _10601;
      _11189 = _10602;
      _11190 = _10603;
      _11191 = _10604;
      _11192 = _10605;
      _11193 = _10606;
    }
    _11196 = _rayleighScatteringColor;
    _11209 = _mieAerosolDensity;
    _11210 = _mieAerosolAbsorption;
    _11216 = _ozoneRatio;
    _11221 = _cloudScatteringCoefficient;
    _11222 = _distanceScale;
    _11227 = ((_11221 / _11222) * (_10591 + _10590)) + (((_10589 * 2e-05f) * _11209) * (_11210 + 1.0f));
    // RenoDX: >>> [Patch: SkySpectralOzone] [Version: 1.13.00]
    // Description: Routes the exact native ozone absorption literal(s) through the gated spectral constants; every Off selection resolves to the original float value.
    _11238 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_11196)) >> 16) & 255)))) * 1.9607843e-07f) + (_11216 * SKY_OZONE_1)) * _10588) + _11227) * -1.442695f);
    _11239 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_11196)) >> 8) & 255)))) * 1.9607843e-07f) + (_11216 * SKY_OZONE_2)) * _10588) + _11227) * -1.442695f);
    _11240 = exp2((_11227 + (((_11216 * SKY_OZONE_3) + (((float)((uint)((uint)(_11196 & 255)))) * 1.9607843e-07f)) * _10588)) * -1.442695f);
    // RenoDX: <<< [Patch: SkySpectralOzone]
    _11259 = (((_11188 * _215) * _11238) + _10592) + (((_11238 * _11191) + _10595) * _277);
    _11260 = (((_11189 * _215) * _11239) + _10593) + (((_11239 * _11192) + _10596) * _277);
    _11261 = (((_11190 * _215) * _11240) + _10594) + (((_11240 * _11193) + _10597) * _277);
    _11262 = _11238 * _11185;
    _11263 = _11239 * _11186;
    _11264 = _11240 * _11187;
    _11299 = _156 + (_133 * _131);
    _11302 = _viewPos.x;
    _11303 = _viewPos.y;
    _11304 = _viewPos.z;
    _11306 = _waterDepthFieldSize.x;
    _11308 = (_11306 + -1.0f) * 0.5f;
    _11310 = _waterDepthMinMax.z;
    _11311 = 1.0f - _11310;
    if (and((_11308 > -0.0f), (_11311 < 0.0f))) {
      _11318 = __3__36__0__0__g_waterDepthBottom.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(0.5f, 0.5f), 0.0f);
      _11321 = _waterDepthDetailFieldSize.x;
      _11322 = _waterDepthDetailFieldSize.y;
      _11328 = _waterDepthMinMax.y;
      _11329 = _waterDepthMinMax.x;
      _11330 = _11328 - _11329;
      _11332 = (_11303 + _11310) - _11329;
      if (and(((_11321 * 0.5f) > 0.0f), ((_11322 * 0.5f) > 0.0f))) {
        _11342 = ((__3__36__0__0__g_waterDepthTopDetail.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(0.5f, 0.5f), 0.0f)).x);
      } else {
        _11342 = ((__3__36__0__0__g_waterDepthTop.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(0.5f, 0.5f), 0.0f)).x);
      }
      _11348 = select((_11342 < 1.0f), (_11332 - (_11342 * _11330)), -10000.0f);
      _11350 = select((_11318.x < 1.0f), (_11332 - (_11330 * _11318.x)), -10000.0f);
      _11352 = _isAirPocketRendered;
      if (!(_11352 == 0)) {
        _11357 = __3__36__0__0__g_airPocketDepthTop.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(0.5f, 0.5f), 0.0f);
        _11360 = __3__36__0__0__g_airPocketDepthBottom.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(0.5f, 0.5f), 0.0f);
        _11363 = _airPocketDepthMinMax.z;
        _11364 = _airPocketDepthMinMax.y;
        _11365 = _airPocketDepthMinMax.x;
        _11366 = _11364 - _11365;
        _11369 = (_11363 + _11303) - _11365;
        _11378 = select((_11357.x < 1.0f), (_11369 - (_11366 * _11357.x)), -10000.0f);
        _11379 = select((_11360.x < 1.0f), (_11369 - (_11366 * _11360.x)), -10000.0f);
      } else {
        _11378 = -10000.0f;
        _11379 = -10000.0f;
      }
      if (and(and((_11303 >= _11350), (_11303 < _11348)), or((_11303 > _11378), (_11303 < _11379)))) {
        _11392 = select((_11379 < _11350), 0.0f, 1.0f) * select((_11348 < _11378), 0.0f, 1.0f);
        _11405 = (_11392 * ((_11379 - _11348) + (select((_11303 < _11378), 0.0f, 1.0f) * (_11348 - _11379)))) + _11348;
        _11413 = true;
        _11414 = ((_11303 - _11405) - (((select((_11348 < _11379), 0.0f, 1.0f) * select((_11378 < _11348), 0.0f, 1.0f)) * (1.0f - _11392)) * (_11379 - _11405)));
      } else {
        _11413 = false;
        _11414 = 0.0f;
      }
    } else {
      _11413 = false;
      _11414 = 0.0f;
    }
    if (_11413) {
      _11416 = (_155 + (_132 * _131)) - _11302;
      _11418 = (_157 + (_134 * _131)) - _11304;
      _11419 = abs(_11416);
      _11421 = abs(_11418);
      if (and(and(((_11419 - _11308) < 0.0f), ((abs(_11299 - _11303) + _11311) < 0.0f)), ((_11421 - _11308) < 0.0f))) {
        _11431 = _waterDepthFieldSize.z;
        _11432 = _waterDepthFieldSize.w;
        _11434 = _11432 * _11418;
        _11435 = (_11431 * _11416) + 0.5f;
        _11436 = _11434 + 0.5f;
        if (!or((_11436 >= 1.0f), or((_11436 <= 0.0f), or((_11435 <= 0.0f), (_11435 >= 1.0f))))) {
          _11445 = 0.5f - _11434;
          _11448 = __3__36__0__0__g_waterDepthBottom.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_11435, _11445), 0.0f);
          _11451 = _waterDepthDetailFieldSize.x;
          _11452 = _waterDepthDetailFieldSize.y;
          _11458 = _waterDepthMinMax.y;
          _11459 = _waterDepthMinMax.x;
          _11460 = _11458 - _11459;
          _11462 = (_11303 + _11310) - _11459;
          if (and((_11419 < (_11451 * 0.5f)), (_11421 < (_11452 * 0.5f)))) {
            _11464 = _waterDepthDetailFieldSize.z;
            _11465 = _waterDepthDetailFieldSize.w;
            _11478 = ((__3__36__0__0__g_waterDepthTopDetail.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_11464 * _11416) + 0.5f), (0.5f - (_11465 * _11418))), 0.0f)).x);
          } else {
            _11478 = ((__3__36__0__0__g_waterDepthTop.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_11435, _11445), 0.0f)).x);
          }
          _11484 = select((_11478 < 1.0f), (_11462 - (_11478 * _11460)), -10000.0f);
          _11486 = select((_11448.x < 1.0f), (_11462 - (_11460 * _11448.x)), -10000.0f);
          _11488 = _isAirPocketRendered;
          if (!(_11488 == 0)) {
            _11492 = _airPocketDepthFieldSize.z;
            _11493 = _airPocketDepthFieldSize.w;
            _11496 = (_11492 * _11416) + 0.5f;
            _11497 = 0.5f - (_11493 * _11418);
            _11500 = __3__36__0__0__g_airPocketDepthTop.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_11496, _11497), 0.0f);
            _11503 = __3__36__0__0__g_airPocketDepthBottom.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_11496, _11497), 0.0f);
            _11506 = _airPocketDepthMinMax.z;
            _11507 = _airPocketDepthMinMax.y;
            _11508 = _airPocketDepthMinMax.x;
            _11509 = _11507 - _11508;
            _11512 = (_11506 + _11303) - _11508;
            _11521 = select((_11500.x < 1.0f), (_11512 - (_11509 * _11500.x)), -10000.0f);
            _11522 = select((_11503.x < 1.0f), (_11512 - (_11509 * _11503.x)), -10000.0f);
          } else {
            _11521 = -10000.0f;
            _11522 = -10000.0f;
          }
          if (and(and((_11299 >= _11486), (_11299 < _11484)), or((_11299 > _11521), (_11299 < _11522)))) {
            _11535 = select((_11522 < _11486), 0.0f, 1.0f) * select((_11484 < _11521), 0.0f, 1.0f);
            _11548 = (_11535 * ((_11522 - _11484) + (select((_11299 < _11521), 0.0f, 1.0f) * (_11484 - _11522)))) + _11484;
            _11556 = true;
            _11557 = ((_11299 - _11548) - (((select((_11484 < _11522), 0.0f, 1.0f) * select((_11521 < _11484), 0.0f, 1.0f)) * (1.0f - _11535)) * (_11522 - _11548)));
          } else {
            _11556 = false;
            _11557 = 0.0f;
          }
        } else {
          _11556 = false;
          _11557 = 0.0f;
        }
      } else {
        _11556 = false;
        _11557 = 0.0f;
      }
      _11564 = saturate(max(0.0f, select(_11556, (-0.0f - _11557), ((_11303 - _11299) - _11414))) * 2.0f);  // [sem: expr_sat]
      _11573 = (((1.0f - ((_11564 * _11564) * (3.0f - (_11564 * 2.0f)))) * 0.98f) + 0.02f);
    } else {
      _11573 = 1.0f;
    }
    _11578 = (((_11263 * 0.33951f) + (_11262 * 0.61312f)) + (_11264 * 0.04737f));
    _11579 = (((_11263 * 0.91636f) + (_11262 * 0.0702f)) + (_11264 * 0.01345f));
    _11580 = (((_11263 * 0.10958f) + (_11262 * 0.02062f)) + (_11264 * 0.8698f));
    // RenoDX: >>> [Patch: SpectralAerialPerspective] [Version: 1.16.00]
    // Description: Converts the aerial-perspective in-scatter this dome writes to
    //              g_texSkyInscatterUAV with the spectral matrix instead of the vanilla RGB matrix.
    //              The combined lanes _11259/_11260/_11261 mix two things: the precomputed-LUT aerial
    //              term (sun _11188.._11190 and moon _11191.._11193, already clamped at zero upstream)
    //              scaled by the segment transmittances _11238/_11239/_11240, which is per-wavelength
    //              radiance at 680/550/440 nm and takes SKY_SPEC_DOT; and the ray-march accumulator
    //              (sun _10592.._10594, moon _10595.._10597), which is already working space and which
    //              the native code converts a second time here. Splitting the two lets the
    //              accumulator keep SKY_VAN_DOT so that second conversion is reproduced exactly,
    //              while only the LUT term changes matrix. The max(0, ...) clamps upstream are
    //              untouched, the split is an exact re-association of the native sum, and the
    //              extinction write above stays on the vanilla matrix permanently because a
    //              transmittance needs rows summing to one. 2.04.00 folds the underwater light
    //              extinction into the sun and moon ambient weights (_215 = atten * ambient7.y,
    //              _277 = atten * ambient7.w); the split uses those native products unchanged.
    float _rndx_aerial_680 = ((_11188 * _215) * _11238) + ((_11238 * _11191) * _277);
    float _rndx_aerial_550 = ((_11189 * _215) * _11239) + ((_11239 * _11192) * _277);
    float _rndx_aerial_440 = ((_11190 * _215) * _11240) + ((_11240 * _11193) * _277);
    float _rndx_march_row0 = _10592 + (_10595 * _277);
    float _rndx_march_row1 = _10593 + (_10596 * _277);
    float _rndx_march_row2 = _10594 + (_10597 * _277);
    _11581 = SPECTRAL_AERIAL_PERSPECTIVE
      ? (_11573 * (SKY_SPEC_DOT(0, _rndx_aerial_680, _rndx_aerial_550, _rndx_aerial_440) + SKY_VAN_DOT(0, _rndx_march_row0, _rndx_march_row1, _rndx_march_row2)))
      : (_11573 * (((_11260 * 0.33951f) + (_11259 * 0.61312f)) + (_11261 * 0.04737f)));
    _11582 = SPECTRAL_AERIAL_PERSPECTIVE
      ? (_11573 * (SKY_SPEC_DOT(1, _rndx_aerial_680, _rndx_aerial_550, _rndx_aerial_440) + SKY_VAN_DOT(1, _rndx_march_row0, _rndx_march_row1, _rndx_march_row2)))
      : (_11573 * (((_11260 * 0.91636f) + (_11259 * 0.0702f)) + (_11261 * 0.01345f)));
    _11583 = SPECTRAL_AERIAL_PERSPECTIVE
      ? (_11573 * (SKY_SPEC_DOT(2, _rndx_aerial_680, _rndx_aerial_550, _rndx_aerial_440) + SKY_VAN_DOT(2, _rndx_march_row0, _rndx_march_row1, _rndx_march_row2)))
      : (_11573 * (((_11260 * 0.10958f) + (_11259 * 0.02062f)) + (_11261 * 0.8698f)));
    // RenoDX: <<< [Patch: SpectralAerialPerspective]
  } else {
    _11578 = 1.0f;
    _11579 = 1.0f;
    _11580 = 1.0f;
    _11581 = 0.0f;
    _11582 = 0.0f;
    _11583 = 0.0f;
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
  float3 _inscatterBias = InscatterColorBias(_viewSunDot, _dawnDuskFactor, float3(_11578, _11579, _11580));
  _11581 *= _inscatterBias.x;
  _11582 *= _inscatterBias.y;
  _11583 *= _inscatterBias.z;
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
    _11581 *= _nightSkyAtten;
    _11582 *= _nightSkyAtten;
    _11583 *= _nightSkyAtten;
  }
  // RenoDX: <<< [Patch: NightSkyAttenuation]
  __3__38__0__1__g_texSkyInscatterUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = float4(_11581, _11582, _11583, _79.x);
  __3__38__0__1__g_texSkyExtinctionUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = float4(_11578, _11579, _11580, 0.0f);
}
