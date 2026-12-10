// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 2.06.00]
// Description: Imports "../shared.h" for the effective RenoDX option gates and injected constants used below,
//              and the sky's night darkening curve (NightSkyAttenuation) from sky_dawn_dusk_common.hlsli.
#include "../shared.h"
#include "../sky-atmospheric/sky_dawn_dusk_common.hlsli"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]
struct ManyLightsData {
  float4 _position;
  float4 _color;
  uint2 _up;
  uint2 _look;
};


Texture3D<float2> __3__36__0__0__g_FASTNoise3D : register(t98, space36);

Texture2D<float> __3__36__0__0__g_lightProfile : register(t76, space36);

Texture2D<float2> __3__36__0__0__g_texNetDensity : register(t65, space36);

Texture3D<float> __3__36__0__0__g_texCloudVolumeShadow : register(t97, space36);

Texture2D<float4> __3__36__0__0__g_texSkyInscatter : register(t66, space36);

Texture2D<float4> __3__36__0__0__g_texSkyExtinction : register(t36, space36);

Texture2D<float4> __3__36__0__0__g_terrainShadowDepth : register(t71, space36);

Texture2DArray<float4> __3__36__0__0__g_dynamicShadowDepthArray : register(t111, space36);

Texture2DArray<float4> __3__36__0__0__g_shadowDepthArray : register(t114, space36);

Texture3D<float4> __3__36__0__1__g_indirectCacheVoxelsTexturesLikeUav : register(t101, space36);

Texture3D<float4> __3__36__0__1__g_indirectCacheChromaVoxelsTexturesLikeUav : register(t102, space36);

Texture3D<float> __3__36__0__1__g_skyVisibilityVoxelsTexturesLikeUav : register(t105, space36);

Texture2D<uint2> __3__36__0__0__g_manyLightsHitData : register(t14, space36);

TextureCube<float4> __3__36__0__0__g_environmentColor : register(t107, space36);

Texture2D<float2> __3__36__0__0__g_iblBrdfLookup : register(t52, space36);

ByteAddressBuffer __3__37__0__0__g_structureCounterBuffer : register(t19, space37);

StructuredBuffer<ManyLightsData> __3__37__0__0__g_manyLightsDataBuffer : register(t1, space37);

Texture3D<float4> __3__36__0__0__g_texFroxelLight : register(t95, space36);

Texture3D<float4> __3__36__0__0__g_texFroxel : register(t96, space36);

Texture2D<uint> __3__36__0__0__g_depthOpaque : register(t39, space36);

Texture2D<uint4> __3__36__0__0__g_baseColor : register(t23, space36);

Texture2D<float4> __3__36__0__0__g_normal : register(t24, space36);

Texture2D<float4> __3__36__0__0__g_character : register(t25, space36);

Texture2D<float4> __3__36__0__0__g_extinction : register(t26, space36);

Texture2D<float> __3__36__0__0__g_depthTranslucent : register(t28, space36);

Texture2D<uint2> __3__36__0__0__g_stencilTranslucent : register(t29, space36);

Texture2D<uint> __3__36__0__0__g_sceneNormal : register(t31, space36);

Texture2D<uint2> __3__36__0__0__g_waterNormalDepth : register(t32, space36);

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t40, space36);

Texture2D<float4> __3__36__0__0__g_sceneSpecular : register(t41, space36);

Texture2D<float> __3__36__0__0__g_depthHalf : register(t55, space36);

RWTexture2D<uint2> __3__38__0__1__g_depthOpaqueTintColorRefractedUAV : register(u0, space38);

RWTexture2D<float3> __3__38__0__1__g_glareSourceSpecularUAV : register(u4, space38);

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

cbuffer __3__35__0__0__ShadowConstantBuffer : register(b18, space35) {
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

cbuffer __3__35__0__0__ExposureConstantBuffer : register(b30, space35) {
  float4 _exposure0 : packoffset(c000.x);
  float4 _exposure1 : packoffset(c001.x);
  float4 _exposure2 : packoffset(c002.x);
  float4 _exposure3 : packoffset(c003.x);
  float4 _exposure4 : packoffset(c004.x);
};

cbuffer __3__35__0__0__AtmosphereConstantBuffer : register(b27, space35) {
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

cbuffer __3__35__0__0__PrecomputedAmbientConstantBuffer : register(b28, space35) {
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

cbuffer __3__35__0__0__VoxelGlobalIlluminationConstantBuffer : register(b1, space35) {
  struct {
    float4 _voxelParams;
    float4 _invClipmapExtent;
    float4 _wrappedViewPosForInject;
    float4 _clipmapOffsetsForInject[8];
    float4 _clipmapRelativeIndexOffsetsForInject[8];
    float4 _wrappedViewPos;
    float4 _clipmapOffsets[8];
    float4 _clipmapOffsetsPrev[8];
    float4 _clipmapRelativeIndexOffsets[8];
    float4 _clipmapUVParams[2];
    float4 _clipmapUVRelativeOffset;
    uint4 _surfelTimestamps;
  } __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view : packoffset(c000.x);

  // Raw views preserve dynamic cbufferLoadLegacy.f32/i32 access.
  float4 __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[48] : packoffset(c0);
  uint4 __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw_uint[48] : packoffset(c0);
};

cbuffer __3__1__0__0__GlobalPushConstants : register(b0, space1) {
  float4 _debugColor : packoffset(c000.x);
  float4 _cubemapViewPosRelative : packoffset(c001.x);
  float4 _volumeSize : packoffset(c002.x);
  float4 _tiledRadianceCacheParams : packoffset(c003.x);
  uint2 _glareSourceSpecularSize : packoffset(c004.x);
};

SamplerState __0__4__0__0__g_staticBilinearWrap : register(s0, space4);

SamplerState __0__4__0__0__g_staticBilinearWrapUWClampV : register(s1, space4);

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

SamplerState __0__4__0__0__g_staticPointMirror : register(s9, space4);

SamplerState __0__4__0__0__g_staticPointClamp : register(s10, space4);

SamplerState __0__4__0__0__g_staticVoxelSampler : register(s12, space4);

SamplerComparisonState __3__40__0__0__g_samplerShadow : register(s0, space40);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

[earlydepthstencil]
float4 main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD
) : SV_Target {
  float4 SV_Target;
  uint _59;
  uint _60;
  float _62;
  float _65;
  float _67;
  float _68;
  float _70;
  float _71;
  float _72;
  float _73;
  float _75;
  float _76;
  float _77;
  float _78;
  float _80;
  float _81;
  float _82;
  float _83;
  float _85;
  float _86;
  float _87;
  float _88;
  float _104;
  float _105;
  float _106;
  float _107;
  float _109;
  float _110;
  float _111;
  float _112;
  float _113;
  float _114;
  float4 _116;
  uint2 _122;
  int _124;
  float _235;
  float _236;
  float _237;
  float _238;
  float _242;
  float _243;
  float _244;
  float _245;
  float _246;
  float _260;
  float _263;
  bool _264;
  float _308;
  float _318;
  float _319;
  float _415;
  float _416;
  float _417;
  float _418;
  float _419;
  float _420;
  float _442;
  float _443;
  float _444;
  float _535;
  float _536;
  int _595;
  int _596;
  int _597;
  float _628;
  float _629;
  float _630;
  float _631;
  float _632;
  float _633;
  int _885;
  float _921;
  float _922;
  float _923;
  float _924;
  int _925;
  int _964;
  float _1000;
  float _1001;
  float _1002;
  float _1003;
  int _1004;
  int _1005;
  int _1006;
  int _1058;
  float _1095;
  float _1096;
  float _1097;
  float _1098;
  int _1099;
  int _1100;
  int _1146;
  float _1177;
  float _1178;
  float _1179;
  float _1180;
  int _1181;
  int _1182;
  float _1201;
  float _1273;
  float _1289;
  float _1290;
  float _1291;
  float _1313;
  float _1345;
  float _1369;
  float _1427;
  float _1527;
  float _1528;
  float _1529;
  int _1572;
  int _1630;
  int _1709;
  int _1767;
  int _1769;
  int _1827;
  int _1885;
  float _1933;
  float _1934;
  float _1935;
  float _1936;
  float _1948;
  float _1949;
  float _1950;
  float _1951;
  float _2054;
  float _2065;
  float _2378;
  float _2379;
  float _2380;
  float _2586;
  float _2606;
  float _2607;
  float _2608;
  float _2609;
  float _2623;
  float _2624;
  float _2625;
  float _2630;
  float _2631;
  float _2632;
  float _2665;
  float _2719;
  float _2826;
  float _2827;
  float _2828;
  float _2933;
  float _2934;
  float _2935;
  float _2936;
  float _2991;
  float _2992;
  float _2993;
  float _3004;
  float _3005;
  float _3006;
  float _3047;
  float _3069;
  float _3122;
  float _3123;
  float _3124;
  bool _3133;
  float _3134;
  float _3135;
  float _3136;
  float _3137;
  float _3167;
  float _3168;
  float _3169;
  int _3170;
  int _3171;
  int _3172;
  float _3264;
  float _3265;
  float _3299;
  float _3300;
  float _3301;
  float _3302;
  bool _3303;
  float _3304;
  float _3305;
  float _3306;
  float _3307;
  float _3308;
  float _3309;
  float _3324;
  float _3325;
  float _3326;
  float _3404;
  float _3405;
  float _3406;
  float _3563;
  float _3564;
  float _3565;
  float _3566;
  float _3567;
  float _3568;
  float _3569;
  float _3570;
  float _3571;
  float _3572;
  float _3573;
  float _3574;
  int _3724;
  int _3989;
  float _3990;
  float _3991;
  float _3992;
  float _3993;
  float _3994;
  float _3995;
  int _4026;
  float _4044;
  int _4045;
  float _4090;
  float _4091;
  float _4092;
  float _4093;
  float _4119;
  float _4120;
  float _4121;
  float _4122;
  float _4123;
  float _4124;
  float _4125;
  float _4126;
  float _4148;
  float _4157;
  float _4158;
  float _4159;
  float _4160;
  float _4218;
  float _4219;
  float _4220;
  int _4255;
  int _4313;
  float _4354;
  float _4359;
  float _4360;
  float _4361;
  float _4400;
  float _4401;
  float _4402;
  float _4403;
  float _4404;
  float _4405;
  float _4406;
  float _4407;
  float _4408;
  float _4409;
  float _4514;
  float _4515;
  float _4516;
  float _4517;
  float _4530;
  float _4531;
  float _4532;
  float4 _129;
  uint4 _136;
  float4 _139;
  float _145;
  float _146;
  bool _150;
  float _160;
  float _161;
  float _162;
  float _164;
  float _165;
  float _166;
  float _167;
  float _180;
  float _181;
  float _184;
  float _185;
  float _189;
  float _191;
  float _192;
  float _193;
  float _194;
  float _196;
  float _199;
  float _201;
  float _213;
  float _217;
  float _221;
  float _223;
  float _229;
  float _230;
  float _231;
  float _232;
  bool _248;
  bool _249;
  float _250;
  float _273;
  float _274;
  float _275;
  float _276;
  float _277;
  float _280;
  float _281;
  float _283;
  float _284;
  float _288;
  float _292;
  float _293;
  float _294;
  float _297;
  float _298;
  float _299;
  float _302;
  float _309;
  int _322;
  int _323;
  float _328;
  float _329;
  float _339;
  float _340;
  float _350;
  float _351;
  float _353;
  float _354;
  float _355;
  float _356;
  float _358;
  float _359;
  float _360;
  float _361;
  float _363;
  float _364;
  float _365;
  float _366;
  float _368;
  float _369;
  float _370;
  float _371;
  float _387;
  float _388;
  float _389;
  float _390;
  float _392;
  float _393;
  float _394;
  float _395;
  float _396;
  float _402;
  float _403;
  float _404;
  float _405;
  float _406;
  float _421;
  float _426;
  float _434;
  float _451;
  float _459;
  float _463;
  float _464;
  float _465;
  float _467;
  float _468;
  float _469;
  float _471;
  float _472;
  float _473;
  float _475;
  float _476;
  float _477;
  float _479;
  float _480;
  float _481;
  float _493;
  float _502;
  float _505;
  float _507;
  float _529;
  float _540;
  float _542;
  float _546;
  float _547;
  float _548;
  int _551;
  int _552;
  float _557;
  float _558;
  uint _571;
  bool _578;
  uint2 _587;
  float _600;
  float _602;
  float _604;
  float _605;
  float _621;
  float4 _644;
  float _649;
  float _662;
  float _663;
  float _664;
  float _665;
  float _666;
  float _667;
  float _680;
  float _681;
  float _682;
  float _695;
  float _696;
  float _697;
  float _699;
  float _700;
  float _701;
  float _702;
  float _703;
  float _704;
  float _705;
  float _707;
  float _708;
  float _709;
  float _711;
  float _712;
  float _713;
  float _715;
  float _716;
  float _717;
  float _719;
  float _720;
  float _721;
  float _723;
  float _724;
  float _725;
  float _737;
  int _739;
  float _740;
  float _742;
  uint _752;
  uint _760;
  uint _768;
  uint _776;
  uint _784;
  uint _792;
  uint _800;
  uint _808;
  uint _816;
  uint _824;
  uint _832;
  uint _840;
  uint _848;
  uint _856;
  uint _864;
  uint _872;
  bool _874;
  float _900;
  float _901;
  float _902;
  float _903;
  bool _914;
  float _927;
  float _928;
  float _929;
  float _931;
  float _932;
  float _933;
  float _935;
  float _936;
  float _937;
  float _939;
  float _940;
  float _941;
  float _953;
  float _979;
  float _980;
  bool _991;
  bool _1007;
  float _1010;
  float _1011;
  float _1012;
  float _1014;
  float _1015;
  float _1016;
  float _1017;
  float _1018;
  float _1019;
  float _1021;
  float _1022;
  float _1023;
  float _1025;
  float _1026;
  float _1027;
  float _1029;
  float _1030;
  float _1031;
  float _1033;
  float _1034;
  float _1035;
  float _1047;
  float _1059;
  float _1060;
  float _1067;
  float _1069;
  float _1073;
  float _1074;
  float _1075;
  float _1076;
  bool _1087;
  float _1102;
  float _1103;
  float _1104;
  float _1105;
  float _1106;
  float _1107;
  float _1109;
  float _1110;
  float _1111;
  float _1113;
  float _1114;
  float _1115;
  float _1117;
  float _1118;
  float _1119;
  float _1121;
  float _1122;
  float _1123;
  float _1135;
  float _1157;
  float _1158;
  bool _1169;
  float _1185;
  float _1186;
  float _1203;
  float _1204;
  float _1205;
  float _1207;
  float _1208;
  float _1209;
  float _1211;
  float _1212;
  float _1213;
  float _1215;
  float _1216;
  float _1217;
  float _1221;
  float _1225;
  float _1229;
  float _1244;
  float4 _1248;
  float _1253;
  float _1258;
  float _1260;
  float _1267;
  float _1276;
  bool _1277;
  float _1280;
  float _1283;
  float _1284;
  float _1286;
  float _1287;
  float _1294;
  float _1298;
  float _1300;
  float _1304;
  float _1305;
  float _1308;
  float _1315;
  float _1320;
  float _1322;
  float _1330;
  float _1332;
  float _1336;
  float _1337;
  float _1340;
  float _1347;
  float _1352;
  float _1354;
  float _1360;
  float _1361;
  float _1362;
  float _1363;
  float _1371;
  float _1372;
  float _1378;
  float _1383;
  float _1385;
  float _1389;
  float _1397;
  float _1404;
  float2 _1432;
  int _1436;
  float _1449;
  float _1450;
  float _1454;
  float _1456;
  float _1472;
  float _1473;
  float _1474;
  float _1493;
  float _1495;
  float _1500;
  float _1508;
  float _1512;
  float _1515;
  float _1521;
  float _1542;
  float _1543;
  float _1551;
  float _1553;
  float _1560;
  float _1562;
  float _1564;
  float _1566;
  float _1568;
  float _1570;
  float4 _1574;
  float _1575;
  float _1576;
  float _1577;
  float _1578;
  float _1592;
  float _1593;
  float _1594;
  float4 _1602;
  float _1603;
  float _1604;
  float _1605;
  int _1612;
  int _1613;
  int _1614;
  int _1627;
  float _1634;
  float _1635;
  float _1636;
  float _1641;
  float _1642;
  float _1643;
  float _1644;
  float _1645;
  float _1646;
  float _1650;
  float _1651;
  float _1652;
  float _1654;
  float _1663;
  float4 _1666;
  float4 _1672;
  float _1688;
  float _1691;
  float _1693;
  float _1694;
  float _1695;
  int _1705;
  float4 _1711;
  float _1712;
  float _1713;
  float _1714;
  float _1715;
  float _1729;
  float _1730;
  float _1731;
  float4 _1739;
  float _1740;
  float _1741;
  float _1742;
  int _1749;
  int _1750;
  int _1751;
  int _1764;
  float _1775;
  float _1776;
  float _1777;
  float _1779;
  float _1788;
  float4 _1789;
  float4 _1794;
  float _1810;
  float _1813;
  float _1815;
  float _1816;
  float _1817;
  float4 _1829;
  float _1830;
  float _1831;
  float _1832;
  float _1833;
  float _1847;
  float _1848;
  float _1849;
  float4 _1857;
  float _1858;
  float _1859;
  float _1860;
  int _1867;
  int _1868;
  int _1869;
  int _1882;
  float _1889;
  float _1890;
  float _1891;
  float _1893;
  float _1902;
  float4 _1903;
  float4 _1908;
  float _1924;
  float _1927;
  float _1937;
  float _1953;
  float _1954;
  float _1955;
  float _1956;
  float _1958;
  float _1959;
  float _1960;
  float _1961;
  float _1963;
  float _1964;
  float _1965;
  float _1966;
  float _1968;
  float _1969;
  float _1970;
  float _1971;
  float _1973;
  float _1974;
  float _1975;
  float _1976;
  float _1978;
  float _1979;
  float _1980;
  float _1981;
  float _1983;
  float _1984;
  float _1985;
  float _1989;
  float _1990;
  float _1991;
  float _1993;
  float _1994;
  float _1995;
  float _1998;
  float _1999;
  float _2000;
  float _2028;
  float _2029;
  float _2030;
  float _2036;
  float _2066;
  float _2076;
  float _2077;
  float _2078;
  float _2079;
  float _2093;
  float _2097;
  float _2098;
  float _2099;
  float _2109;
  float _2110;
  float _2111;
  float _2113;
  float _2114;
  float _2115;
  float _2116;
  float _2117;
  float _2118;
  float _2120;
  float _2122;
  float _2124;
  float _2125;
  float _2138;
  float _2141;
  float _2142;
  float _2144;
  float _2152;
  float _2162;
  float _2163;
  float _2164;
  float _2199;
  float _2212;
  float _2213;
  float _2214;
  float _2216;
  float _2220;
  float _2221;
  float _2222;
  float _2223;
  float _2224;
  float _2225;
  bool _2227;
  float _2231;
  float _2232;
  float _2233;
  bool _2234;
  float _2238;
  float _2239;
  float _2240;
  float _2241;
  float _2242;
  float _2243;
  float _2244;
  float _2248;
  bool _2249;
  float _2250;
  float _2251;
  float _2252;
  float _2255;
  float _2262;
  float _2263;
  float _2264;
  float _2267;
  float _2271;
  bool _2272;
  float _2275;
  float _2282;
  float _2283;
  float _2284;
  float _2287;
  float _2288;
  float _2289;
  float _2290;
  float _2291;
  float _2292;
  float _2293;
  float _2294;
  float _2297;
  float _2300;
  float _2303;
  float _2306;
  float _2316;
  float _2320;
  float _2326;
  float _2329;
  float _2332;
  float _2334;
  float _2339;
  float _2342;
  float _2349;
  float _2354;
  float _2359;
  float _2373;
  float _2381;
  float _2382;
  float _2383;
  float _2384;
  float _2385;
  float _2386;
  float _2390;
  float _2391;
  float _2392;
  float _2396;
  float _2397;
  float _2398;
  float _2408;
  float _2409;
  int _2411;
  int _2412;
  float _2415;
  float _2417;
  int _2421;
  int _2422;
  float _2445;
  float _2446;
  float _2447;
  float _2453;
  float _2454;
  float _2455;
  float _2456;
  float _2457;
  float _2458;
  float _2461;
  float _2464;
  float _2465;
  int _2468;
  int _2469;
  float _2471;
  float _2472;
  float _2473;
  float _2474;
  float _2475;
  float _2476;
  int _2479;
  float _2486;
  int _2488;
  uint2 _2492;
  int _2499;
  int _2508;
  uint _2509;
  int _2511;
  float2 _2521;
  float _2524;
  float _2525;
  float _2526;
  float _2527;
  float _2529;
  float _2530;
  float _2531;
  float _2532;
  int _2534;
  int _2535;
  int _2537;
  int _2538;
  float _2545;
  float _2546;
  float _2552;
  float _2553;
  float _2554;
  float _2556;
  float _2557;
  float _2558;
  float _2559;
  float _2563;
  float _2564;
  float _2565;
  float _2567;
  float _2568;
  float _2569;
  float _2570;
  float _2573;
  float _2576;
  float _2579;
  float _2587;
  float _2611;
  float _2615;
  float _2633;
  float _2634;
  float _2635;
  float _2641;
  float _2642;
  float _2643;
  float _2644;
  float _2645;
  bool _2646;
  float _2650;
  float _2666;
  float _2667;
  float _2672;
  float _2676;
  float _2677;
  float _2678;
  float _2680;
  float _2681;
  float _2682;
  float _2683;
  float _2684;
  float _2686;
  float _2688;
  float _2693;
  float _2694;
  float _2696;
  float _2711;
  float _2731;
  float _2738;
  float _2739;
  float _2740;
  float _2741;
  float _2746;
  float _2747;
  float _2748;
  float _2749;
  float _2751;
  float _2752;
  float _2753;
  float _2754;
  float _2758;
  float _2759;
  float _2760;
  float _2762;
  float _2763;
  float _2764;
  float _2765;
  float _2768;
  float _2771;
  float _2774;
  float _2776;
  float _2777;
  float _2778;
  float _2779;
  float _2786;
  float _2789;
  float _2797;
  bool _2800;
  bool _2801;
  bool _2802;
  bool _2803;
  float _2820;
  float _2829;
  float _2830;
  float _2831;
  float _2832;
  float _2836;
  float _2837;
  float _2838;
  float _2839;
  float _2841;
  float _2846;
  float _2850;
  float _2851;
  float _2852;
  float _2856;
  float _2860;
  float _2875;
  float _2879;
  float _2889;
  float _2893;
  float _2903;
  float _2911;
  float _2915;
  float _2916;
  float _2917;
  float _2925;
  float _2938;
  float _2939;
  float _2940;
  float _2941;
  float _2942;
  float _2943;
  float _2944;
  float _2946;
  float _2947;
  float _2948;
  float _2949;
  float _2951;
  float _2953;
  float _2955;
  float _2959;
  float _2960;
  float _2962;
  float _2976;
  float _2983;
  float4 _3012;
  float _3021;
  float _3023;
  float _3025;
  float _3026;
  float _3048;
  float _3071;
  float _3073;
  float _3074;
  float _3075;
  float _3076;
  float _3091;
  float _3092;
  float4 _3095;
  float4 _3100;
  float _3106;
  float _3110;
  float _3111;
  float _3112;
  float _3113;
  bool _3127;
  int _3152;
  int _3153;
  float _3155;
  float _3157;
  float _3158;
  float _3159;
  int _3164;
  int _3173;
  float _3176;
  float _3182;
  float _3184;
  float _3188;
  bool _3189;
  float _3190;
  float _3198;
  float _3199;
  float _3200;
  float _3202;
  bool _3203;
  int _3205;
  int _3207;
  int _3208;
  int _3227;
  uint _3232;
  int _3233;
  int _3235;
  float _3247;
  float _3250;
  float _3255;
  float _3256;
  float _3268;
  float _3269;
  float4 _3271;
  float4 _3276;
  float _3313;
  int _3341;
  int _3342;
  uint _3344;
  float _3377;
  float _3378;
  float _3379;
  float _3380;
  float _3393;
  float _3394;
  float _3395;
  float _3396;
  float _3399;
  float _3408;
  float _3410;
  uint4 _3412;
  float _3419;
  float _3422;
  float _3426;
  float _3429;
  float _3433;
  float _3437;
  float _3438;
  float _3439;
  float _3455;
  float _3456;
  float _3457;
  bool _3460;
  float _3476;
  float _3477;
  float _3478;
  float _3480;
  float _3486;
  float _3487;
  float _3488;
  float _3490;
  float _3491;
  float _3492;
  float _3493;
  float _3495;
  float _3496;
  float _3497;
  float _3498;
  float _3500;
  float _3501;
  float _3502;
  float _3503;
  float _3505;
  float _3506;
  float _3507;
  float _3508;
  float _3524;
  float _3531;
  float _3554;
  float _3555;
  float _3556;
  float _3558;
  int _3580;
  uint _3591;
  uint _3599;
  uint _3607;
  uint _3615;
  uint _3623;
  uint _3631;
  uint _3639;
  uint _3647;
  uint _3655;
  uint _3663;
  uint _3671;
  uint _3679;
  uint _3687;
  uint _3695;
  uint _3703;
  uint _3711;
  uint _3729;
  float _3730;
  float _3741;
  float _3742;
  float _3747;
  float _3763;
  float _3764;
  float _3774;
  float _3777;
  float _3784;
  float _3787;
  float _3790;
  float _3791;
  float _3793;
  float _3796;
  float _3797;
  float _3798;
  float _3799;
  float _3808;
  float _3812;
  float _3816;
  float _3818;
  float _3819;
  float _3820;
  float _3821;
  float _3826;
  float _3830;
  float _3831;
  float _3832;
  float _3837;
  float _3850;
  float _3852;
  float _3854;
  float _3856;
  float _3858;
  float _3860;
  float _3864;
  float _3867;
  float _3873;
  float _3875;
  float _3876;
  float _3877;
  float _3878;
  float _3880;
  float _3881;
  float _3882;
  float _3883;
  float _3885;
  float _3886;
  float _3887;
  float _3888;
  float _3890;
  float _3891;
  float _3892;
  float _3893;
  float _3905;
  float _3909;
  float _3913;
  float _3914;
  float _3915;
  float _3931;
  float _3932;
  float _3933;
  float _3934;
  float _3938;
  float _3939;
  float _3951;
  float _3952;
  float _3958;
  float _3959;
  float _3968;
  float _3970;
  float _3972;
  float _3973;
  float _3980;
  float _3987;
  float _3996;
  uint _4004;
  float _4008;
  float _4010;
  float _4012;
  float _4017;
  bool _4023;
  int _4024;
  float _4036;
  bool _4050;
  float _4052;
  float _4053;
  float _4054;
  float _4061;
  float _4073;
  float _4074;
  float _4080;
  float _4095;
  float _4101;
  float _4113;
  float _4114;
  float _4127;
  bool _4135;
  float _4140;
  float _4141;
  float _4142;
  float _4143;
  float _4144;
  int _4145;
  float _4166;
  float _4167;
  float _4168;
  float _4180;
  float _4181;
  float _4182;
  float _4185;
  float _4186;
  float _4197;
  bool _4213;
  float _4232;
  float4 _4242;
  float4 _4250;
  float4 _4257;
  float _4258;
  float _4259;
  float _4260;
  float _4261;
  float _4275;
  float _4276;
  float _4277;
  float4 _4285;
  float _4286;
  float _4287;
  float _4288;
  int _4295;
  int _4296;
  int _4297;
  int _4310;
  float _4317;
  float _4318;
  float _4319;
  float _4324;
  float _4325;
  float _4326;
  float _4333;
  float _4337;
  float _4366;
  float2 _4384;
  float4 _4411;
  float _4415;
  float4 _4429;
  float _4520;
  float _4533;
  float _4534;
  float _4535;
  float _4536;
  float _4537;
  float _4538;
  int __loop_jump_target = -1;
  _59 = (uint)(SV_Position.x);
  _60 = (uint)(SV_Position.y);
  _62 = __3__36__0__0__g_depthTranslucent.Load(int3(_59, _60, 0));  // [sem: _3__36__0__0__g_depthTranslucent_load]
  _65 = (TEXCOORD.x * 2.0f) + -1.0f;
  _67 = 1.0f - (TEXCOORD.y * 2.0f);
  _68 = max(1e-07f, _62.x);  // [sem: _3__36__0__0__g_depthTranslucent_load_derived]
  _70 = _invViewProjRelative[0].x;
  _71 = _invViewProjRelative[1].x;
  _72 = _invViewProjRelative[2].x;
  _73 = _invViewProjRelative[3].x;
  _75 = _invViewProjRelative[0].y;
  _76 = _invViewProjRelative[1].y;
  _77 = _invViewProjRelative[2].y;
  _78 = _invViewProjRelative[3].y;
  _80 = _invViewProjRelative[0].z;
  _81 = _invViewProjRelative[1].z;
  _82 = _invViewProjRelative[2].z;
  _83 = _invViewProjRelative[3].z;
  _85 = _invViewProjRelative[0].w;
  _86 = _invViewProjRelative[1].w;
  _87 = _invViewProjRelative[2].w;
  _88 = _invViewProjRelative[3].w;
  _104 = mad(_83, _68, mad(_78, _67, (_73 * _65))) + _88;
  _105 = (mad(_80, _68, mad(_75, _67, (_70 * _65))) + _85) / _104;
  _106 = (mad(_81, _68, mad(_76, _67, (_71 * _65))) + _86) / _104;
  _107 = (mad(_82, _68, mad(_77, _67, (_72 * _65))) + _87) / _104;
  _109 = _viewPos.x;
  _110 = _viewPos.y;
  _111 = _viewPos.z;
  _112 = _109 + _105;
  _113 = _110 + _106;
  _114 = _111 + _107;
  _116 = __3__36__0__0__g_character.Load(int3(_59, _60, 0));  // [sem: _3__36__0__0__g_character_load]
  _122 = __3__36__0__0__g_stencilTranslucent.Load(int3(_59, _60, 0));  // [sem: _3__36__0__0__g_stencilTranslucent_load]
  _124 = _122.x & 127;  // [sem: _3__36__0__0__g_stencilTranslucent_load_derived]
  if (_124 == 61) {
    _129 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticPointMirror, float2(TEXCOORD.x, TEXCOORD.y), 0.0f);
    _4514 = _129.x;
    _4515 = _129.y;
    _4516 = _129.z;
    _4517 = _129.w;  // [sem: _3__36__0__0__g_sceneColor_sampleLod_derived]
  } else {
    _136 = __3__36__0__0__g_baseColor.Load(int3(_59, _60, 0));  // [sem: _3__36__0__0__g_baseColor_load]
    _139 = __3__36__0__0__g_normal.Load(int3(_59, _60, 0));  // [sem: _3__36__0__0__g_normal_load]
    _145 = (float)((uint)((uint)(_136.w & 255)));  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _146 = _145 * 0.003921569f;
    _150 = (((int)((uint)((_139.w * 3.0f) + 0.5f))) == 1);  // [sem: _3__36__0__0__g_normal_load_derived]
    _160 = (saturate(_139.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _161 = (saturate(_139.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _162 = (saturate(_139.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _164 = rsqrt(dot(float3(_160, _161, _162), float3(_160, _161, _162)));  // [sem: invLength]
    _165 = _164 * _160;
    _166 = _164 * _161;
    _167 = _162 * _164;
    bool __defer_134_234 = false;
    if ((_122.x & 126) == 24) {
      _229 = rsqrt(dot(float3(_165, _166, _167), float3(_165, _166, _167)));  // [sem: invLength]
      _230 = _229 * _165;
      _231 = _229 * _166;
      _232 = _229 * _167;
      if (!(_124 == 24)) {
        _235 = _230;
        _236 = _231;
        _237 = _232;
        _238 = _146;
        __defer_134_234 = true;
      } else {
        _242 = _230;
        _243 = _231;
        _244 = _232;
        _245 = _146;
        _246 = 1.0f;
      }
    } else {
      _180 = (((float)((uint)((uint)(((uint)((uint)(_136.w)) >> 8) & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _181 = (_145 * 0.007843138f) + -1.0f;
      _184 = (_180 + _181) * 0.5f;
      _185 = (_180 - _181) * 0.5f;
      _189 = (1.0f - abs(_184)) - abs(_185);
      _191 = rsqrt(dot(float3(_184, _185, _189), float3(_184, _185, _189)));  // [sem: invLength]
      _192 = _191 * _184;
      _193 = _191 * _185;
      _194 = _191 * _189;
      _196 = select((_167 >= 0.0f), 1.0f, -1.0f);
      _199 = -0.0f - (1.0f / (_196 + _167));
      _201 = (_165 * _166) * _199;
      _213 = mad(_194, _165, mad(_193, _201, (((((_165 * _165) * _196) * _199) + 1.0f) * _192)));
      _217 = mad(_194, _166, mad(_193, (((_166 * _166) * _199) + _196), ((_192 * _196) * _201)));
      _221 = mad(_194, _167, mad(_193, (-0.0f - _166), (-0.0f - ((_196 * _165) * _192))));
      _223 = rsqrt(dot(float3(_213, _217, _221), float3(_213, _217, _221)));  // [sem: invLength]
      _235 = (_223 * _213);
      _236 = (_223 * _217);
      _237 = (_223 * _221);
      _238 = (((float)((uint)((uint)(_136.z & 255)))) * 0.003921569f);
      __defer_134_234 = true;
    }
    if (__defer_134_234) {
      _242 = _235;
      _243 = _236;
      _244 = _237;
      _245 = _238;
      _246 = select((_124 == 25), 0.6f, 0.0f);
    }
    _248 = (_124 == 29);
    _249 = or(_248, _150);
    _250 = select(_249, 1.0f, 0.0f);
    bool __defer_241_259 = false;
    if (_150) {
      if (_248) {
        _260 = select(((((int)((uint)(_245 * 255.0f))) & 128) != 0), 1.0f, 0.0f);
        __defer_241_259 = true;
      } else {
        _263 = 0.0f;
        _264 = false;
      }
    } else {
      if (_248) {
        _260 = 0.0f;
        __defer_241_259 = true;
      } else {
        _263 = 0.0f;
        _264 = false;
      }
    }
    if (__defer_241_259) {
      _263 = _260;
      _264 = (_243 < 0.0f);
    }
    _273 = sqrt(((_106 * _106) + (_105 * _105)) + (_107 * _107));
    _274 = max(1e-05f, _273);
    _275 = (-0.0f - _105) / _274;
    _276 = (-0.0f - _106) / _274;
    _277 = (-0.0f - _107) / _274;
    if (_248) {
      _280 = select(_264, 1.33f, 1.0f);
      _281 = select(_264, 1.0f, 1.33f);
      _283 = saturate(saturate(dot(float3(_242, _243, _244), float3(_275, _276, _277))));  // [sem: expr_sat]
      _284 = _280 / _281;
      _288 = (_284 * _284) * (1.0f - (_283 * _283));
      if (!(_288 >= 1.0f)) {
        _292 = sqrt(1.0f - _288);
        _293 = _283 * _280;
        _294 = _292 * _281;
        _297 = (_293 - _294) / (_294 + _293);
        _298 = _283 * _281;
        _299 = _292 * _280;
        _302 = (_298 - _299) / (_299 + _298);
        _308 = (((_302 * _302) + (_297 * _297)) * 0.5f);
      } else {
        _308 = 1.0f;
      }
      _309 = 1.0f - _308;
      if (_264) {
        _318 = _309;
        _319 = max(((5.0f - (saturate(_273 * 0.015625f) * 4.0f)) * _308), 1.0f);
      } else {
        _318 = _309;
        _319 = 1.0f;
      }
    } else {
      _318 = 1.0f;
      _319 = 1.0f;
    }
    _322 = (int)(floor(TEXCOORD.x));
    _323 = (int)(floor(TEXCOORD.y));
    _328 = abs(TEXCOORD.x - ((float)((int)(_322))));
    _329 = abs(TEXCOORD.y - ((float)((int)(_323))));
    _339 = _bufferSizeAndInvSize.x;
    _340 = _bufferSizeAndInvSize.y;
    _350 = ((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(((int)(_339 * select(((_322 & 1) == 0), _328, (1.0f - _328)))), ((int)(select(((_323 & 1) == 0), _329, (1.0f - _329)) * _340)), 0)))).x) & 16777215)))) * 5.960465e-08f;
    _351 = max(1e-07f, _350);
    _353 = _invViewProjRelative[0].x;
    _354 = _invViewProjRelative[1].x;
    _355 = _invViewProjRelative[2].x;
    _356 = _invViewProjRelative[3].x;
    _358 = _invViewProjRelative[0].y;
    _359 = _invViewProjRelative[1].y;
    _360 = _invViewProjRelative[2].y;
    _361 = _invViewProjRelative[3].y;
    _363 = _invViewProjRelative[0].z;
    _364 = _invViewProjRelative[1].z;
    _365 = _invViewProjRelative[2].z;
    _366 = _invViewProjRelative[3].z;
    _368 = _invViewProjRelative[0].w;
    _369 = _invViewProjRelative[1].w;
    _370 = _invViewProjRelative[2].w;
    _371 = _invViewProjRelative[3].w;
    _387 = mad(_366, _351, mad(_361, _67, (_356 * _65))) + _371;
    _388 = (mad(_363, _351, mad(_358, _67, (_353 * _65))) + _368) / _387;
    _389 = (mad(_364, _351, mad(_359, _67, (_354 * _65))) + _369) / _387;
    _390 = (mad(_365, _351, mad(_360, _67, (_355 * _65))) + _370) / _387;
    _392 = _nearFarProj.x;
    _393 = _392 / _68;
    _394 = _105 - _388;
    _395 = _106 - _389;
    _396 = _107 - _390;
    _402 = sqrt(((_395 * _395) + (_394 * _394)) + (_396 * _396));
    _403 = -0.0f - _275;
    _404 = -0.0f - _276;
    _405 = -0.0f - _277;
    _406 = dot(float3(_403, _404, _405), float3(_242, _243, _244));
    if (_406 < 0.0f) {
      _415 = _242;
      _416 = _243;
      _417 = _244;
      _418 = (-0.0f - _406);
      _419 = 1.0f;
      _420 = 1.33f;
    } else {
      _415 = (-0.0f - _242);
      _416 = (-0.0f - _243);
      _417 = (-0.0f - _244);
      _418 = _406;
      _419 = 1.33f;
      _420 = 1.0f;
    }
    _421 = _419 / _420;
    _426 = 1.0f - ((_421 * _421) * (1.0f - (_418 * _418)));
    if (!(_426 < 0.0f)) {
      _434 = (_421 * _418) - sqrt(_426);
      _442 = ((_434 * _415) + (_421 * _403));
      _443 = ((_434 * _416) + (_421 * _404));
      _444 = ((_434 * _417) + (_421 * _405));
    } else {
      _442 = 0.0f;
      _443 = 0.0f;
      _444 = 0.0f;
    }
    _451 = max(0.001f, sqrt(((_443 * _443) + (_442 * _442)) + (_444 * _444)));
    if (_250 < 0.5f) {
      _459 = ((_402 - _245) * _250) + _245;
      _463 = ((_442 / _451) * _459) + _105;
      _464 = ((_443 / _451) * _459) + _106;
      _465 = ((_444 / _451) * _459) + _107;
      _467 = _viewProjRelative[0].x;
      _468 = _viewProjRelative[1].x;
      _469 = _viewProjRelative[3].x;
      _471 = _viewProjRelative[0].y;
      _472 = _viewProjRelative[1].y;
      _473 = _viewProjRelative[3].y;
      _475 = _viewProjRelative[0].z;
      _476 = _viewProjRelative[1].z;
      _477 = _viewProjRelative[3].z;
      _479 = _viewProjRelative[0].w;
      _480 = _viewProjRelative[1].w;
      _481 = _viewProjRelative[3].w;
      _493 = mad(_477, _465, mad(_473, _464, (_469 * _463))) + _481;
      _535 = ((((mad(_475, _465, mad(_471, _464, (_467 * _463))) + _479) / _493) * 0.5f) + 0.5f);
      _536 = (0.5f - (((mad(_476, _465, mad(_472, _464, (_468 * _463))) + _480) / _493) * 0.5f));
    } else {
      _502 = select((_167 >= 0.0f), 1.0f, -1.0f);
      _505 = -0.0f - (1.0f / (_502 + _167));
      _507 = (_165 * _166) * _505;
      _529 = saturate(_402 * 5.0f) * (0.33000004f / (_393 + 1.0f));  // [sem: expr_sat]
      _535 = ((_529 * min(max(dot(float3(_242, _243, _244), float3(((((_165 * _165) * _502) * _505) + 1.0f), (_507 * _502), (-0.0f - (_502 * _165)))), -0.2f), 0.2f)) + TEXCOORD.x);
      _536 = ((_529 * min(max(dot(float3(_242, _243, _244), float3(_507, (((_166 * _166) * _505) + _502), (-0.0f - _166))), -0.2f), 0.2f)) + TEXCOORD.y);
    }
    _540 = dot(float3(_242, _243, _244), float3(_275, _276, _277));
    _542 = abs(_540) + 0.001f;
    _546 = _105 - ((_275 * _245) / _542);
    _547 = _106 - ((_276 * _245) / _542);
    _548 = _107 - ((_277 * _245) / _542);
    _551 = (int)(floor(_535));
    _552 = (int)(floor(_536));
    _557 = abs(_535 - ((float)((int)(_551))));
    _558 = abs(_536 - ((float)((int)(_552))));
    _571 = __3__36__0__0__g_depthOpaque.Load(int3(((int)(select(((_551 & 1) == 0), _557, (1.0f - _557)) * _339)), ((int)(select(((_552 & 1) == 0), _558, (1.0f - _558)) * _340)), 0));
    _578 = (_124 == 24);
    [branch]
    if (_578) {
      _587 = __3__36__0__0__g_waterNormalDepth.Load(int3(((int)((_535 * _339) + 0.5f)), ((int)((_536 * _340) + 0.5f)), 0));
      _595 = select(and((_587.x != 0), (_587.y != 0)), _587.y, _571.x);
      _596 = _587.x;  // [sem: _3__36__0__0__g_waterNormalDepth_load_derived]
      _597 = _587.y;  // [sem: _3__36__0__0__g_waterNormalDepth_load_derived]
    } else {
      _595 = _571.x;
      _596 = 0;  // [sem: _3__36__0__0__g_waterNormalDepth_load_derived]
      _597 = 0;  // [sem: _3__36__0__0__g_waterNormalDepth_load_derived]
    }
    _600 = ((float)((uint)((uint)(_595 & 16777215)))) * 5.960465e-08f;
    _602 = (_535 * 2.0f) + -1.0f;
    _604 = 1.0f - (_536 * 2.0f);
    _605 = max(1e-07f, _600);
    _621 = mad(_366, _605, mad(_361, _604, (_602 * _356))) + _371;
    if (!(!(_600 >= _62.x))) {
      _628 = TEXCOORD.x;
      _629 = TEXCOORD.y;
      _630 = _350;
      _631 = _388;
      _632 = _389;
      _633 = _390;
    } else {
      _628 = _535;
      _629 = _536;
      _630 = _600;
      _631 = ((mad(_363, _605, mad(_358, _604, (_602 * _353))) + _368) / _621);
      _632 = ((mad(_364, _605, mad(_359, _604, (_602 * _354))) + _369) / _621);
      _633 = ((mad(_365, _605, mad(_360, _604, (_602 * _355))) + _370) / _621);
    }
    _644 = __3__36__0__0__g_extinction.Load(int3(_59, _60, 0));  // [sem: _3__36__0__0__g_extinction_load]
    _649 = _644.w * 10.0f;  // [sem: _3__36__0__0__g_extinction_load_derived]
    _662 = _649 / (((max(0.001f, _644.x) + -1.0f) * _246) + 1.0f);
    _663 = _649 / (((max(0.001f, _644.y) + -1.0f) * _246) + 1.0f);
    _664 = _649 / (((max(0.001f, _644.z) + -1.0f) * _246) + 1.0f);
    _665 = _662 * _644.x;
    _666 = _663 * _644.y;
    _667 = _664 * _644.z;
    _680 = ((_663 * 0.33951f) + (_662 * 0.61312f)) + (_664 * 0.04737f);
    _681 = ((_663 * 0.91636f) + (_662 * 0.0702f)) + (_664 * 0.01345f);
    _682 = ((_663 * 0.10958f) + (_662 * 0.02062f)) + (_664 * 0.8698f);
    _695 = ((_666 * 0.33951f) + (_665 * 0.61312f)) + (_667 * 0.04737f);
    _696 = ((_666 * 0.91636f) + (_665 * 0.0702f)) + (_667 * 0.01345f);
    _697 = ((_666 * 0.10958f) + (_665 * 0.02062f)) + (_667 * 0.8698f);
    _699 = _viewPos.x;
    _700 = _viewPos.y;
    _701 = -0.0f - _700;
    _702 = _viewPos.z;
    _703 = _112 - _699;
    _704 = _113 - _700;
    _705 = _114 - _702;
    _707 = _dynmaicShadowSizeAndInvSize.y;
    _708 = _dynmaicShadowSizeAndInvSize.z;
    _709 = _dynmaicShadowSizeAndInvSize.w;
    _711 = _dynamicShadowProjRelativeTexScale[1][0].x;
    _712 = _dynamicShadowProjRelativeTexScale[1][1].x;
    _713 = _dynamicShadowProjRelativeTexScale[1][2].x;
    _715 = _dynamicShadowProjRelativeTexScale[1][0].y;
    _716 = _dynamicShadowProjRelativeTexScale[1][1].y;
    _717 = _dynamicShadowProjRelativeTexScale[1][2].y;
    _719 = _dynamicShadowProjRelativeTexScale[1][0].z;
    _720 = _dynamicShadowProjRelativeTexScale[1][1].z;
    _721 = _dynamicShadowProjRelativeTexScale[1][2].z;
    _723 = _dynamicShadowProjRelativeTexScale[1][0].w;
    _724 = _dynamicShadowProjRelativeTexScale[1][1].w;
    _725 = _dynamicShadowProjRelativeTexScale[1][2].w;
    _737 = mad(_721, _705, mad(_717, _704, (_713 * _703))) + _725;
    _739 = _frameNumber.x;
    _740 = (float)((uint)((uint)(_60)));
    _742 = (float)((uint)((uint)(_59)));
    _752 = (uint)((uint)((((int)((uint)((uint)((uint)(_739)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_739)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_739)) >> 5) + (int)(-939442524)))) + (uint)((uint)((_339 * _740) + _742));
    _760 = (uint)((uint)((((int)((uint)((uint)((uint)(_752)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_752)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_752)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_739));
    _768 = (uint)((uint)((((int)((uint)((uint)((uint)(_760)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_760)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_760)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_752));
    _776 = (uint)((uint)((((int)((uint)((uint)((uint)(_768)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_768)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_768)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_760));
    _784 = (uint)((uint)((((int)((uint)((uint)((uint)(_776)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_776)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_776)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_768));
    _792 = (uint)((uint)((((int)((uint)((uint)((uint)(_784)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_784)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_784)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_776));
    _800 = (uint)((uint)((((int)((uint)((uint)((uint)(_792)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_792)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_792)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_784));
    _808 = (uint)((uint)((((int)((uint)((uint)((uint)(_800)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_800)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_800)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_792));
    _816 = (uint)((uint)((((int)((uint)((uint)((uint)(_808)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_808)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_808)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_800));
    _824 = (uint)((uint)((((int)((uint)((uint)((uint)(_816)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_816)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_816)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_808));
    _832 = (uint)((uint)((((int)((uint)((uint)((uint)(_824)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_824)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_824)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_816));
    _840 = (uint)((uint)((((int)((uint)((uint)((uint)(_832)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_832)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_832)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_824));
    _848 = (uint)((uint)((((int)((uint)((uint)((uint)(_840)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_840)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_840)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_832));
    _856 = (uint)((uint)((((int)((uint)((uint)((uint)(_848)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_848)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_848)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_840));
    _864 = (uint)((uint)((((int)((uint)((uint)((uint)(_856)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_856)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_856)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_848));
    _872 = (uint)((uint)((((int)((uint)((uint)((uint)(_864)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_864)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_864)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_856));
    _874 = ((_864 & 16777215) == 0);
    if (_874) {
      _885 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_872)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_872)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_872)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_864))));
    } else {
      _885 = _864;
    }
    _900 = (mad(_719, _705, mad(_715, _704, (_711 * _703))) + _723) + (((_708 * 9.834767e-08f) * ((float)((uint)((uint)(((int)((uint)((uint)(_885)) * (uint)(48271))) & 16777215))))) - (_708 * 0.82500005f));
    _901 = (mad(_720, _705, mad(_716, _704, (_712 * _703))) + _724) + (((_709 * 9.834767e-08f) * ((float)((uint)((uint)(((int)((uint)((uint)(_885)) * (uint)(-1964877855))) & 16777215))))) - (_709 * 0.82500005f));
    _902 = 4.0f / _707;
    _903 = 1.0f - _902;
    if (!or(or((!(_900 >= _902)), (!(_900 <= _903))), (!(_901 <= _903)))) {
      _914 = and((_737 >= -1.0f), and((_737 <= 1.0f), (_901 >= _902)));
      _921 = select(_914, _900, 0.0f);
      _922 = select(_914, _901, 0.0f);
      _923 = select(_914, _737, 0.0f);
      _924 = select(_914, 2e-05f, 0.0f);
      _925 = ((int)(uint)(_914));
    } else {
      _921 = 0.0f;
      _922 = 0.0f;
      _923 = 0.0f;
      _924 = 0.0f;
      _925 = 0;
    }
    _927 = _dynamicShadowProjRelativeTexScale[0][0].x;
    _928 = _dynamicShadowProjRelativeTexScale[0][1].x;
    _929 = _dynamicShadowProjRelativeTexScale[0][2].x;
    _931 = _dynamicShadowProjRelativeTexScale[0][0].y;
    _932 = _dynamicShadowProjRelativeTexScale[0][1].y;
    _933 = _dynamicShadowProjRelativeTexScale[0][2].y;
    _935 = _dynamicShadowProjRelativeTexScale[0][0].z;
    _936 = _dynamicShadowProjRelativeTexScale[0][1].z;
    _937 = _dynamicShadowProjRelativeTexScale[0][2].z;
    _939 = _dynamicShadowProjRelativeTexScale[0][0].w;
    _940 = _dynamicShadowProjRelativeTexScale[0][1].w;
    _941 = _dynamicShadowProjRelativeTexScale[0][2].w;
    _953 = mad(_937, _705, mad(_933, _704, (_929 * _703))) + _941;
    if (_874) {
      _964 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_872)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_872)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_872)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_864))));
    } else {
      _964 = _864;
    }
    _979 = (mad(_935, _705, mad(_931, _704, (_927 * _703))) + _939) + (((_708 * 1.9669534e-07f) * ((float)((uint)((uint)(((int)((uint)((uint)(_964)) * (uint)(48271))) & 16777215))))) - (_708 * 1.6500001f));
    _980 = (mad(_936, _705, mad(_932, _704, (_928 * _703))) + _940) + (((_709 * 1.9669534e-07f) * ((float)((uint)((uint)(((int)((uint)((uint)(_964)) * (uint)(-1964877855))) & 16777215))))) - (_709 * 1.6500001f));
    if (!or(or((!(_979 >= _902)), (!(_979 <= _903))), (!(_980 <= _903)))) {
      _991 = and((_953 >= -1.0f), and((_953 <= 1.0f), (_980 >= _902)));
      _1000 = select(_991, _979, _921);
      _1001 = select(_991, _980, _922);
      _1002 = select(_991, _953, _923);
      _1003 = select(_991, 5e-06f, _924);
      _1004 = select(_991, 1, _925);
      _1005 = select(_991, 1, _925);
      _1006 = select(_991, 0, _925);
    } else {
      _1000 = _921;
      _1001 = _922;
      _1002 = _923;
      _1003 = _924;
      _1004 = _925;
      _1005 = _925;
      _1006 = _925;
    }
    _1007 = (_1005 == 0);
    [branch]
    if (_1007) {
      _1010 = _shadowSizeAndInvSize.y;
      _1011 = _shadowSizeAndInvSize.z;
      _1012 = _shadowSizeAndInvSize.w;
      _1014 = _staticShadowPosition[1].x;
      _1015 = _staticShadowPosition[1].y;
      _1016 = _staticShadowPosition[1].z;
      _1017 = _112 - _1014;
      _1018 = _113 - _1015;
      _1019 = _114 - _1016;
      _1021 = _shadowProjRelativeTexScale[1][0].x;
      _1022 = _shadowProjRelativeTexScale[1][1].x;
      _1023 = _shadowProjRelativeTexScale[1][2].x;
      _1025 = _shadowProjRelativeTexScale[1][0].y;
      _1026 = _shadowProjRelativeTexScale[1][1].y;
      _1027 = _shadowProjRelativeTexScale[1][2].y;
      _1029 = _shadowProjRelativeTexScale[1][0].z;
      _1030 = _shadowProjRelativeTexScale[1][1].z;
      _1031 = _shadowProjRelativeTexScale[1][2].z;
      _1033 = _shadowProjRelativeTexScale[1][0].w;
      _1034 = _shadowProjRelativeTexScale[1][1].w;
      _1035 = _shadowProjRelativeTexScale[1][2].w;
      _1047 = mad(_1031, _1019, mad(_1027, _1018, (_1023 * _1017))) + _1035;
      if (_874) {
        _1058 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_872)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_872)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_872)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_864))));
      } else {
        _1058 = _864;
      }
      _1059 = _1011 * 2.0f;
      _1060 = _1012 * 2.0f;
      _1067 = _1011 * 2.3841858e-07f;
      _1069 = _1012 * 2.3841858e-07f;
      _1073 = (mad(_1029, _1019, mad(_1025, _1018, (_1021 * _1017))) + _1033) + ((((float)((uint)((uint)(((int)((uint)((uint)(_1058)) * (uint)(48271))) & 16777215)))) * _1067) - _1059);
      _1074 = (mad(_1030, _1019, mad(_1026, _1018, (_1022 * _1017))) + _1034) + ((((float)((uint)((uint)(((int)((uint)((uint)(_1058)) * (uint)(-1964877855))) & 16777215)))) * _1069) - _1060);
      _1075 = 2.0f / _1010;
      _1076 = 1.0f - _1075;
      if (!or(or((!(_1073 >= _1075)), (!(_1073 <= _1076))), (!(_1074 <= _1076)))) {
        _1087 = and((_1047 >= 0.0001f), and((_1047 <= 1.0f), (_1074 >= _1075)));
        _1095 = select(_1087, _1073, _1000);
        _1096 = select(_1087, _1074, _1001);
        _1097 = select(_1087, _1047, _1002);
        _1098 = select(_1087, 0.0002f, _1003);
        _1099 = select(_1087, 1, _1004);
        _1100 = select(_1087, 1, _1006);
      } else {
        _1095 = _1000;
        _1096 = _1001;
        _1097 = _1002;
        _1098 = _1003;
        _1099 = _1004;
        _1100 = _1006;
      }
      _1102 = _staticShadowPosition[0].x;
      _1103 = _staticShadowPosition[0].y;
      _1104 = _staticShadowPosition[0].z;
      _1105 = _112 - _1102;
      _1106 = _113 - _1103;
      _1107 = _114 - _1104;
      _1109 = _shadowProjRelativeTexScale[0][0].x;
      _1110 = _shadowProjRelativeTexScale[0][1].x;
      _1111 = _shadowProjRelativeTexScale[0][2].x;
      _1113 = _shadowProjRelativeTexScale[0][0].y;
      _1114 = _shadowProjRelativeTexScale[0][1].y;
      _1115 = _shadowProjRelativeTexScale[0][2].y;
      _1117 = _shadowProjRelativeTexScale[0][0].z;
      _1118 = _shadowProjRelativeTexScale[0][1].z;
      _1119 = _shadowProjRelativeTexScale[0][2].z;
      _1121 = _shadowProjRelativeTexScale[0][0].w;
      _1122 = _shadowProjRelativeTexScale[0][1].w;
      _1123 = _shadowProjRelativeTexScale[0][2].w;
      _1135 = mad(_1119, _1107, mad(_1115, _1106, (_1111 * _1105))) + _1123;
      if (_874) {
        _1146 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_872)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_872)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_872)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_864))));
      } else {
        _1146 = _864;
      }
      _1157 = (mad(_1117, _1107, mad(_1113, _1106, (_1109 * _1105))) + _1121) + ((((float)((uint)((uint)(((int)((uint)((uint)(_1146)) * (uint)(48271))) & 16777215)))) * _1067) - _1059);
      _1158 = (mad(_1118, _1107, mad(_1114, _1106, (_1110 * _1105))) + _1122) + ((((float)((uint)((uint)(((int)((uint)((uint)(_1146)) * (uint)(-1964877855))) & 16777215)))) * _1069) - _1060);
      if (!or(or((!(_1157 >= _1075)), (!(_1157 <= _1076))), (!(_1158 <= _1076)))) {
        _1169 = and((_1135 >= 0.0001f), and((_1135 <= 1.0f), (_1158 >= _1075)));
        _1177 = select(_1169, _1157, _1095);
        _1178 = select(_1169, _1158, _1096);
        _1179 = select(_1169, _1135, _1097);
        _1180 = select(_1169, 0.0002f, _1098);
        _1181 = select(_1169, 1, _1099);
        _1182 = select(_1169, 0, _1100);
      } else {
        _1177 = _1095;
        _1178 = _1096;
        _1179 = _1097;
        _1180 = _1098;
        _1181 = _1099;
        _1182 = _1100;
      }
    } else {
      _1177 = _1000;
      _1178 = _1001;
      _1179 = _1002;
      _1180 = _1003;
      _1181 = _1004;
      _1182 = _1006;
    }
    [branch]
    if (!(_1181 == 0)) {
      _1185 = _1179 - _1180;
      _1186 = (float)((uint)((uint)(_1182)));
      if (_1007) {
        _1201 = saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1177, _1178, _1186), _1185)).x));
      } else {
        _1201 = saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1177, _1178, _1186), _1185)).x));
      }
    } else {
      _1201 = 1.0f;  // [sem: expr_sat]
    }
    _1203 = _terrainShadowProjRelativeTexScale[0].x;
    _1204 = _terrainShadowProjRelativeTexScale[1].x;
    _1205 = _terrainShadowProjRelativeTexScale[2].x;
    _1207 = _terrainShadowProjRelativeTexScale[0].y;
    _1208 = _terrainShadowProjRelativeTexScale[1].y;
    _1209 = _terrainShadowProjRelativeTexScale[2].y;
    _1211 = _terrainShadowProjRelativeTexScale[0].z;
    _1212 = _terrainShadowProjRelativeTexScale[1].z;
    _1213 = _terrainShadowProjRelativeTexScale[2].z;
    _1215 = _terrainShadowProjRelativeTexScale[0].w;
    _1216 = _terrainShadowProjRelativeTexScale[1].w;
    _1217 = _terrainShadowProjRelativeTexScale[2].w;
    _1221 = mad(_1211, _705, mad(_1207, _704, (_1203 * _703))) + _1215;
    _1225 = mad(_1212, _705, mad(_1208, _704, (_1204 * _703))) + _1216;
    _1229 = mad(_1213, _705, mad(_1209, _704, (_1205 * _703))) + _1217;
    if (saturate(_1221) == _1221) {
      if (and((_1229 >= 0.0001f), and((_1229 <= 1.0f), (saturate(_1225) == _1225)))) {
        _1244 = frac((_1221 * 1024.0f) + -0.5f);
        _1248 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_1221, _1225));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
        _1253 = _1229 + -0.005f;
        _1258 = select((_1248.w > _1253), 1.0f, 0.0f);
        _1260 = select((_1248.x > _1253), 1.0f, 0.0f);
        _1267 = ((select((_1248.z > _1253), 1.0f, 0.0f) - _1258) * _1244) + _1258;
        _1273 = saturate((((((select((_1248.y > _1253), 1.0f, 0.0f) - _1260) * _1244) + _1260) - _1267) * frac((_1225 * 1024.0f) + -0.5f)) + _1267);
      } else {
        _1273 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _1273 = 1.0f;  // [sem: expr_sat]
    }
    _1276 = _sunDirection.y;
    _1277 = (_1276 > 0.0f);
    bool __branch_chain_1272;
    if (_1277) {
      __branch_chain_1272 = true;
    } else {
      _1280 = _moonDirection.y;
      if (_1276 > _1280) {
        __branch_chain_1272 = true;
      } else {
        __branch_chain_1272 = false;
      }
    }
    if (__branch_chain_1272) {
      _1283 = _sunDirection.x;
      _1284 = _sunDirection.z;
      _1289 = _1283;
      _1290 = _1276;
      _1291 = _1284;
    } else {
      _1286 = _moonDirection.x;
      _1287 = _moonDirection.z;
      _1289 = _1286;
      _1290 = _1280;
      _1291 = _1287;
    }
    bool __defer_1288_1296 = false;
    if (_1277) {
      __defer_1288_1296 = true;
    } else {
      _1294 = _moonDirection.y;
      if (_1276 > _1294) {
        __defer_1288_1296 = true;
      } else {
        _1330 = _precomputedAmbient7.w;
        _1332 = _underwaterLightExtinction;
        if (!(_1332 == 0.0f)) {
          _1336 = _atmosphereSeaBaseline;
          _1337 = _underwaterExtinctionStartDepth;
          _1340 = _underwaterExtinctionEndDepth;
          _1345 = saturate(((_701 - _1337) + _1336) / (_1340 - _1337));  // [sem: expr_sat]
        } else {
          _1345 = 0.0f;  // [sem: expr_sat]
        }
        _1347 = _underwatertExtinctionScale.x;
        _1352 = _exposure0.x;
        _1354 = _inverseExposureBoostMax;
        _1360 = _moonDirection.x;
        _1361 = _moonDirection.z;
        _1362 = _sunDirection.x;
        _1363 = _sunDirection.z;
        _1369 = ((exp2(((-0.0f - ((_1332 * _1345) * _1347)) / min(_1354, max(1.0f, _1352))) * 1.442695f) * _1330) * (0.5f - (dot(float3(_1362, _1276, _1363), float3(_1360, _1294, _1361)) * 0.5f)));
      }
    }
    if (__defer_1288_1296) {
      _1298 = _precomputedAmbient7.y;
      _1300 = _underwaterLightExtinction;
      if (!(_1300 == 0.0f)) {
        _1304 = _atmosphereSeaBaseline;
        _1305 = _underwaterExtinctionStartDepth;
        _1308 = _underwaterExtinctionEndDepth;
        _1313 = saturate(((_701 - _1305) + _1304) / (_1308 - _1305));  // [sem: expr_sat]
      } else {
        _1313 = 0.0f;  // [sem: expr_sat]
      }
      _1315 = _underwatertExtinctionScale.x;
      _1320 = _exposure0.x;
      _1322 = _inverseExposureBoostMax;
      _1369 = (exp2(((-0.0f - ((_1300 * _1313) * _1315)) / min(_1322, max(1.0f, _1320))) * 1.442695f) * _1298);
    }
    _1371 = _earthRadius;
    _1372 = _1371 + _113;
    _1378 = sqrt(((_114 * _114) + (_112 * _112)) + (_1372 * _1372));
    _1383 = dot(float3((_112 / _1378), (_1372 / _1378), (_114 / _1378)), float3(_1289, _1290, _1291));
    _1385 = _atmosphereThickness;
    _1389 = min(max(((_1378 - _1371) / _1385), 16.0f), (_1385 + -16.0f));
    _1397 = max(_1389, 0.0f);
    _1404 = (-0.0f - sqrt((_1397 + (_1371 * 2.0f)) * _1397)) / (_1397 + _1371);
    if (_1383 > _1404) {
      _1427 = ((exp2(log2(saturate((_1383 - _1404) / (1.0f - _1404))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _1427 = ((exp2(log2(saturate((_1404 - _1383) / (_1404 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    _1432 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_1389 + -16.0f) / (_1385 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _1427), 0.0f);
    _1436 = _rayleighScatteringColor;
    _1449 = _mieAerosolDensity;
    _1450 = _mieAerosolAbsorption;
    _1454 = ((_1432.y * 2e-05f) * _1449) * (_1450 + 1.0f);
    _1456 = _ozoneRatio;
    _1472 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_1436)) >> 16) & 255)))) * 1.9607843e-07f) + (_1456 * 2.0556001e-06f)) * _1432.x) + _1454) * -1.442695f);
    _1473 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_1436)) >> 8) & 255)))) * 1.9607843e-07f) + (_1456 * 4.9788005e-06f)) * _1432.x) + _1454) * -1.442695f);
    _1474 = exp2(((((_1456 * 2.1360002e-07f) + (((float)((uint)((uint)(_1436 & 255)))) * 1.9607843e-07f)) * _1432.x) + _1454) * -1.442695f);
    _1493 = sqrt((_703 * _703) + (_705 * _705));
    _1495 = _cloudAltitude;
    _1500 = _1495 - (max(((_1493 * _1493) + -400000.0f), 0.0f) * 1e-06f);
    _1508 = _cloudThickness;
    _1512 = (_1508 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_1290 > 0.0f))) - (int)((int)(uint)((int)(_1290 < 0.0f)))))) * 0.5f))) + _1500;
    if (_113 < _1500) {
      _1515 = dot(float3(0.0f, 1.0f, 0.0f), float3(_1289, _1290, _1291));
      _1521 = select((abs(_1515) < 1e-08f), 1e+08f, ((_1512 - dot(float3(0.0f, 1.0f, 0.0f), float3(_112, _113, _114))) / _1515));
      _1527 = ((_1521 * _1289) + _112);
      _1528 = _1512;
      _1529 = ((_1521 * _1291) + _114);
    } else {
      _1527 = _112;
      _1528 = _113;
      _1529 = _114;
    }
    _1542 = _cloudScatteringCoefficient;
    _1543 = _distanceScale;
    _1551 = saturate(abs(_1290) * 4.0f);  // [sem: expr_sat]
    _1553 = (_1551 * _1551) * exp2(((_1543 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3((((_1527 - _699) * 5e-05f) + 0.5f), ((_1528 - _1495) / _1508), (((_1529 - _702) * 5e-05f) + 0.5f)), 0.0f)).x)) * (_1542 / _1543));
    _1560 = ((1.0f - _1553) * saturate(((_113 - _1495) - _1508) * 0.1f)) + _1553;
    _1562 = _cubemapViewPosRelative.w;
    _1564 = _1562 * (_1369 * min(_1201, _1273));
    _1566 = (_1564 * (((_1473 * 0.33951f) + (_1472 * 0.61312f)) + (_1474 * 0.04737f))) * _1560;
    _1568 = (_1564 * (((_1473 * 0.91636f) + (_1472 * 0.0702f)) + (_1474 * 0.01345f))) * _1560;
    _1570 = (_1564 * (((_1473 * 0.10958f) + (_1472 * 0.02062f)) + (_1474 * 0.8698f))) * _1560;
    _1572 = 0;
    while(true) {
      _1574 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1572) + (int)(20)))];
      _1575 = _1574.x;
      _1576 = _1574.y;
      _1577 = _1574.z;
      _1578 = _1574.w;
      _1592 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
      _1593 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
      _1594 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
      _1602 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1572) + (int)(36)))];
      _1603 = _1602.x;
      _1604 = _1602.y;
      _1605 = _1602.z;
      _1612 = (int)(floor(((_1592 + _105) * _1578) + _1603));
      _1613 = (int)(floor(((_1593 + _106) * _1578) + _1604));
      _1614 = (int)(floor(((_1594 + _107) * _1578) + _1605));
      if (!and(and(and(((int)_1612 >= (int)((int)(_1575 + -63.0f))), ((int)_1612 < (int)((int)(_1575 + 63.0f)))), and(((int)_1613 >= (int)((int)(_1576 + -31.0f))), ((int)_1613 < (int)((int)(_1576 + 31.0f))))), and(((int)_1614 >= (int)((int)(_1577 + -63.0f))), ((int)_1614 < (int)((int)(_1577 + 63.0f)))))) {
        _1627 = (int)(_1572) + (int)(1);
        if ((uint)_1627 < (uint)8) {
          _1572 = _1627;
          continue;
        } else {
          _1630 = -10000;
        }
      } else {
        _1630 = _1572;
      }
      break;
      break;
    }
    if ((uint)_1630 < (uint)3) {
      _1634 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.x;
      _1635 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.y;
      _1636 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.z;
      _1641 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x;
      _1642 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y;
      _1643 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z;
      _1644 = (_1634 * _105) + _1641;
      _1645 = (_1635 * _106) + _1642;
      _1646 = (_1636 * _107) + _1643;
      _1650 = 1.0f / ((float)((uint)((uint)(1) << (_1630 & 31))));
      _1651 = _1644 * _1650;
      _1652 = _1645 * _1650;
      _1654 = frac(_1646 * _1650);
      _1663 = ((((float)((uint)((uint)((uint)(_1630)) * (uint)(66)))) + 1.0f) + ((select((_1654 < 0.0f), 1.0f, 0.0f) + _1654) * 64.0f)) * 0.003787879f;
      _1666 = __3__36__0__1__g_indirectCacheVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1651, _1652, _1663), 0.0f);
      _1672 = __3__36__0__1__g_indirectCacheChromaVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1651, _1652, _1663), 0.0f);
      _1688 = (max(0.0f, ((sqrt(((_1666.y * _1666.y) + (_1666.z * _1666.z)) + (_1666.w * _1666.w)) * 1.0233277f) + (_1666.x * 0.88622755f))) * 1.3333309f) - (_1672.y * 0.5f);
      _1691 = _1688 - (_1672.x * 0.5f);
      _1693 = max(0.0f, (_1691 + _1672.x));
      _1694 = max(0.0f, (_1688 + _1672.y));
      _1695 = max(0.0f, _1691);
      [branch]
      if (and((_1672.z == 0.0f), and(and((_1693 == 0.0f), (_1694 == 0.0f)), (_1695 == 0.0f)))) {
        _1705 = min((int)(3), (int)(((int)(_1630) + (int)(1))));
        if ((uint)_1705 < (uint)8) {
          _1709 = _1705;
          while(true) {
            _1711 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_1709)) + (uint)(20)))];
            _1712 = _1711.x;
            _1713 = _1711.y;
            _1714 = _1711.z;
            _1715 = _1711.w;
            _1729 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
            _1730 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
            _1731 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
            _1739 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_1709)) + (uint)(36)))];
            _1740 = _1739.x;
            _1741 = _1739.y;
            _1742 = _1739.z;
            _1749 = (int)(floor(((_1729 + _105) * _1715) + _1740));
            _1750 = (int)(floor(((_1730 + _106) * _1715) + _1741));
            _1751 = (int)(floor(((_1731 + _107) * _1715) + _1742));
            if (!and(and(and(((int)_1749 >= (int)((int)(_1712 + -63.0f))), ((int)_1749 < (int)((int)(_1712 + 63.0f)))), and(((int)_1750 >= (int)((int)(_1713 + -31.0f))), ((int)_1750 < (int)((int)(_1713 + 31.0f))))), and(((int)_1751 >= (int)((int)(_1714 + -63.0f))), ((int)_1751 < (int)((int)(_1714 + 63.0f)))))) {
              _1764 = (int)(_1709) + (int)(1);
              if ((uint)_1764 < (uint)8) {
                _1709 = _1764;
                continue;
              } else {
                _1767 = -10000;
              }
            } else {
              _1767 = _1709;
            }
            _1769 = _1767;
            break;
          }
        } else {
          _1769 = -10000;
        }
        if ((uint)_1769 < (uint)4) {
          _1775 = 1.0f / ((float)((uint)((uint)(1) << (_1769 & 31))));
          _1776 = _1775 * _1644;
          _1777 = _1775 * _1645;
          _1779 = frac(_1775 * _1646);
          _1788 = ((((float)((uint)((uint)((uint)(_1769)) * (uint)(66)))) + 1.0f) + ((select((_1779 < 0.0f), 1.0f, 0.0f) + _1779) * 64.0f)) * 0.003787879f;
          _1789 = __3__36__0__1__g_indirectCacheVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1776, _1777, _1788), 0.0f);
          _1794 = __3__36__0__1__g_indirectCacheChromaVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1776, _1777, _1788), 0.0f);
          _1810 = (max(0.0f, ((sqrt(((_1789.y * _1789.y) + (_1789.z * _1789.z)) + (_1789.w * _1789.w)) * 1.0233277f) + (_1789.x * 0.88622755f))) * 1.3333309f) - (_1794.y * 0.5f);
          _1813 = _1810 - (_1794.x * 0.5f);
          _1815 = max(0.0f, (_1813 + _1794.x));
          _1816 = max(0.0f, (_1810 + _1794.y));
          _1817 = max(0.0f, _1813);
          if (and((_1794.z == 0.0f), and(and((_1815 == 0.0f), (_1816 == 0.0f)), (_1817 == 0.0f)))) {
            _1827 = 3;
            while(true) {
              _1829 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1827) + (int)(20)))];
              _1830 = _1829.x;
              _1831 = _1829.y;
              _1832 = _1829.z;
              _1833 = _1829.w;
              _1847 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
              _1848 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
              _1849 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
              _1857 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1827) + (int)(36)))];
              _1858 = _1857.x;
              _1859 = _1857.y;
              _1860 = _1857.z;
              _1867 = (int)(floor(((_1847 + _105) * _1833) + _1858));
              _1868 = (int)(floor(((_1848 + _106) * _1833) + _1859));
              _1869 = (int)(floor(((_1849 + _107) * _1833) + _1860));
              if (!and(and(and(((int)_1867 >= (int)((int)(_1830 + -63.0f))), ((int)_1867 < (int)((int)(_1830 + 63.0f)))), and(((int)_1868 >= (int)((int)(_1831 + -31.0f))), ((int)_1868 < (int)((int)(_1831 + 31.0f))))), and(((int)_1869 >= (int)((int)(_1832 + -63.0f))), ((int)_1869 < (int)((int)(_1832 + 63.0f)))))) {
                _1882 = (int)(_1827) + (int)(1);
                if ((uint)_1882 < (uint)8) {
                  _1827 = _1882;
                  continue;
                } else {
                  _1885 = -10000;
                }
              } else {
                _1885 = _1827;
              }
              break;
              break;
            }
            _1889 = 1.0f / ((float)((uint)((uint)(1) << (_1885 & 31))));
            _1890 = _1889 * _1644;
            _1891 = _1889 * _1645;
            _1893 = frac(_1889 * _1646);
            _1902 = ((((float)((uint)((uint)((uint)(_1885)) * (uint)(66)))) + 1.0f) + ((select((_1893 < 0.0f), 1.0f, 0.0f) + _1893) * 64.0f)) * 0.003787879f;
            _1903 = __3__36__0__1__g_indirectCacheVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1890, _1891, _1902), 0.0f);
            _1908 = __3__36__0__1__g_indirectCacheChromaVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1890, _1891, _1902), 0.0f);
            _1924 = (max(0.0f, ((sqrt(((_1903.y * _1903.y) + (_1903.z * _1903.z)) + (_1903.w * _1903.w)) * 1.0233277f) + (_1903.x * 0.88622755f))) * 1.3333309f) - (_1908.y * 0.5f);
            _1927 = _1924 - (_1908.x * 0.5f);
            _1933 = max(0.0f, (_1927 + _1908.x));
            _1934 = max(0.0f, (_1924 + _1908.y));
            _1935 = max(0.0f, _1927);
            _1936 = _1908.z;
          } else {
            _1933 = _1815;
            _1934 = _1816;
            _1935 = _1817;
            _1936 = _1794.z;
          }
        } else {
          _1933 = _1693;
          _1934 = _1694;
          _1935 = _1695;
          _1936 = _1672.z;
        }
      } else {
        _1933 = _1693;
        _1934 = _1694;
        _1935 = _1695;
        _1936 = _1672.z;
      }
      _1937 = max(0.01f, _1936);
      _1948 = ((_1933 / _1937) * 3.1415927f);
      _1949 = ((_1934 / _1937) * 3.1415927f);
      _1950 = ((_1935 / _1937) * 3.1415927f);
      _1951 = saturate((_393 + -64.0f) * 0.0078125f);  // [sem: expr_sat]
    } else {
      _1948 = 0.0f;
      _1949 = 0.0f;
      _1950 = 0.0f;
      _1951 = 1.0f;  // [sem: expr_sat]
    }
    _1953 = _precomputedAmbient0.x;
    _1954 = _precomputedAmbient0.y;
    _1955 = _precomputedAmbient0.z;
    _1956 = _precomputedAmbient0.w;
    _1958 = _precomputedAmbient1.x;
    _1959 = _precomputedAmbient1.y;
    _1960 = _precomputedAmbient1.z;
    _1961 = _precomputedAmbient1.w;
    _1963 = _precomputedAmbient2.x;
    _1964 = _precomputedAmbient2.y;
    _1965 = _precomputedAmbient2.z;
    _1966 = _precomputedAmbient2.w;
    _1968 = _precomputedAmbient3.x;
    _1969 = _precomputedAmbient3.y;
    _1970 = _precomputedAmbient3.z;
    _1971 = _precomputedAmbient3.w;
    _1973 = _precomputedAmbient4.x;
    _1974 = _precomputedAmbient4.y;
    _1975 = _precomputedAmbient4.z;
    _1976 = _precomputedAmbient4.w;
    _1978 = _precomputedAmbient5.x;
    _1979 = _precomputedAmbient5.y;
    _1980 = _precomputedAmbient5.z;
    _1981 = _precomputedAmbient5.w;
    _1983 = _precomputedAmbient6.x;
    _1984 = _precomputedAmbient6.y;
    _1985 = _precomputedAmbient6.z;
    _1989 = _243 * -1.0233277f;
    _1990 = _244 * 1.0233277f;
    _1991 = _242 * -1.0233277f;
    _1993 = (_242 * 0.8580852f) * _243;
    _1994 = _244 * -0.8580852f;
    _1995 = _1994 * _243;
    _1998 = ((_244 * _244) * 0.74312484f) + -0.24770829f;
    _1999 = _1994 * _242;
    _2000 = ((_242 * _242) - (_243 * _243)) * 0.4290426f;
    _2028 = _105 - (_546 + (_250 * (_631 - _546)));
    _2029 = _106 - (_547 + (_250 * (_632 - _547)));
    _2030 = _107 - (_548 + (_250 * (_633 - _548)));
    _2036 = sqrt(((_2029 * _2029) + (_2028 * _2028)) + (_2030 * _2030));
    if (_273 > 5000.0f) {
      _2054 = (((saturate(max((_273 + -5000.0f), 0.0f) * 0.001f) * 10.0f) * exp2(log2(frac(sin(dot(float2(_65, _67), float2(127.1f, 311.7f))) * 437.545f)) * 0.45454544f)) + _2036);
    } else {
      _2054 = _2036;
    }
    if (_249) {
      _2065 = ((saturate(_2054 * 10.0f) * ((_245 - _2054) + ((_2054 - _245) * ((float)((bool)(_150)))))) + _2054);
    } else {
      _2065 = _2054;
    }
    _2066 = _2065 * 2.0f;
    _2076 = -0.0f - max(1e-05f, ((_2066 * _680) / _2065));
    _2077 = -0.0f - max(1e-05f, ((_2066 * _681) / _2065));
    _2078 = -0.0f - max(1e-05f, ((_2066 * _682) / _2065));
    _2079 = _2065 * 1.442695f;
    _2093 = max(1e-05f, _2065) * -1.442695f;
    _2097 = exp2(_2093 * _680);
    _2098 = exp2(_2093 * _681);
    _2099 = exp2(_2093 * _682);
    _2109 = _1289 + _275;
    _2110 = _1290 + _276;
    _2111 = _1291 + _277;
    _2113 = rsqrt(dot(float3(_2109, _2110, _2111), float3(_2109, _2110, _2111)));  // [sem: invLength]
    _2114 = _2113 * _2109;
    _2115 = _2113 * _2110;
    _2116 = _2113 * _2111;
    _2117 = dot(float3(_242, _243, _244), float3(_1289, _1290, _1291));
    _2118 = saturate(_540);  // [sem: _540_sat]
    _2120 = saturate(dot(float3(_242, _243, _244), float3(_2114, _2115, _2116)));  // [sem: expr_sat]
    _2122 = dot(float3(_403, _404, _405), float3(_1289, _1290, _1291));
    _2124 = (_2122 * _2122) + 1.0f;
    _2125 = _2122 * 0.5f;
    _2138 = max(((_2124 / exp2(log2(1.0625f - _2125) * 1.5f)) * 0.054257367f), ((_2124 / exp2(log2(_2125 + 1.0625f) * 1.5f)) * 0.054257367f));
    _2141 = saturate(1.0f - saturate(dot(float3(_275, _276, _277), float3(_2114, _2115, _2116))));  // [sem: expr_sat]
    _2142 = _2141 * _2141;
    _2144 = (_2142 * _2142) * _2141;
    _2152 = (((dot(float3(_275, _276, _277), float3(_1289, _1290, _1291)) * 0.5f) + 0.5f) * _2065) + _2065;
    _2162 = -0.0f - max(1e-05f, ((_2152 * _680) / _2065));
    _2163 = -0.0f - max(1e-05f, ((_2152 * _681) / _2065));
    _2164 = -0.0f - max(1e-05f, ((_2152 * _682) / _2065));
    _2199 = 1.0f - ((_2120 * _2120) * 0.9999998f);
    _2212 = -0.0f - min(0.0f, (-0.0f - ((((_695 * 0.2572201f) * (((max(0.0f, ((dot(float4(_1993, _1995, _1998, _1999), float4(_1958, _1959, _1960, _1961)) + dot(float4(0.88622755f, _1989, _1990, _1991), float4(_1953, _1954, _1955, _1956))) + (_1983 * _2000))) - _1948) * _1951) + _1948)) * ((exp2(_2079 * _2076) + -1.0f) / _2076)) + (((_1566 * _695) * _2138) * ((exp2(_2079 * _2162) + -1.0f) / _2162)))));
    _2213 = -0.0f - min(0.0f, (-0.0f - ((((_696 * 0.2572201f) * (((max(0.0f, ((dot(float4(0.88622755f, _1989, _1990, _1991), float4(_1963, _1964, _1965, _1966)) + (_1984 * _2000)) + dot(float4(_1993, _1995, _1998, _1999), float4(_1968, _1969, _1970, _1971)))) - _1949) * _1951) + _1949)) * ((exp2(_2079 * _2077) + -1.0f) / _2077)) + (((_1568 * _696) * _2138) * ((exp2(_2079 * _2163) + -1.0f) / _2163)))));
    _2214 = -0.0f - min(0.0f, (-0.0f - ((((_697 * 0.2572201f) * (((max(0.0f, ((dot(float4(0.88622755f, _1989, _1990, _1991), float4(_1973, _1974, _1975, _1976)) + (_1985 * _2000)) + dot(float4(_1993, _1995, _1998, _1999), float4(_1978, _1979, _1980, _1981)))) - _1950) * _1951) + _1950)) * ((exp2(_2079 * _2078) + -1.0f) / _2078)) + (((_1570 * _697) * _2138) * ((exp2(_2079 * _2164) + -1.0f) / _2164)))));
    _2216 = -0.0f - (saturate(_2117) * max((((0.5f / ((((_2118 * 0.9996f) + 0.0004f) * _2117) + (((_2117 * 0.9996f) + 0.0004f) * _2118))) * (lerp(_2144, 1.0f, 0.04f))) * (5.0929575e-08f / (_2199 * _2199))), 0.0f));
    _2220 = min(0.0f, (_1566 * _2216));
    _2221 = min(0.0f, (_1568 * _2216));
    _2222 = min(0.0f, (_1570 * _2216));
    _2223 = -0.0f - _2220;
    _2224 = -0.0f - _2221;
    _2225 = -0.0f - _2222;
    if (_264) {
      _2227 = (_243 < 0.0f);
      _2231 = select(_2227, (-0.0f - _242), _242);
      _2232 = select(_2227, (-0.0f - _243), _243);
      _2233 = select(_2227, (-0.0f - _244), _244);
      _2234 = (_166 < 0.0f);
      _2238 = select(_2234, (-0.0f - _165), _165);
      _2239 = select(_2234, (-0.0f - _166), _166);
      _2240 = select(_2234, (-0.0f - _167), _167);
      _2241 = -0.0f - _1289;
      _2242 = -0.0f - _1290;
      _2243 = -0.0f - _1291;
      _2244 = dot(float3(_2241, _2242, _2243), float3(_2231, _2232, _2233));
      _2248 = 1.0f - ((1.0f - (_2244 * _2244)) * 0.5627814f);
      _2249 = (_2248 >= 0.0f);
      _2250 = _1289 * -0.7501876f;
      _2251 = _1290 * -0.7501876f;
      _2252 = _1291 * -0.7501876f;
      _2255 = (_2244 * 0.7501876f) + sqrt(_2248);
      _2262 = select(_2249, (_2250 - (_2255 * _2231)), 0.0f);
      _2263 = select(_2249, (_2251 - (_2255 * _2232)), 0.0f);
      _2264 = select(_2249, (_2252 - (_2255 * _2233)), 0.0f);
      _2267 = dot(float3(_2241, _2242, _2243), float3(_2238, _2239, _2240));
      _2271 = 1.0f - ((1.0f - (_2267 * _2267)) * 0.5627814f);
      _2272 = (_2271 >= 0.0f);
      _2275 = (_2267 * 0.7501876f) + sqrt(_2271);
      _2282 = select(_2272, (_2250 - (_2275 * _2238)), 0.0f);
      _2283 = select(_2272, (_2251 - (_2275 * _2239)), 0.0f);
      _2284 = select(_2272, (_2252 - (_2275 * _2240)), 0.0f);
      _2287 = -0.0f - rsqrt(dot(float3(_2262, _2263, _2264), float3(_2262, _2263, _2264)));
      _2288 = _2262 * _2287;
      _2289 = _2263 * _2287;
      _2290 = _2264 * _2287;
      _2291 = -0.0f - rsqrt(dot(float3(_2282, _2283, _2284), float3(_2282, _2283, _2284)));
      _2292 = _2282 * _2291;
      _2293 = _2283 * _2291;
      _2294 = _2284 * _2291;
      _2297 = (_2293 * _1291) - (_2294 * _1290);
      _2300 = (_2294 * _1289) - (_2292 * _1291);
      _2303 = (_2292 * _1290) - (_2293 * _1289);
      _2306 = min(max(dot(float3(_2292, _2293, _2294), float3(_1289, _1290, _1291)), -0.999f), 1.0f);
      _2316 = dot(float3(_2297, _2300, _2303), float3(_2288, _2289, _2290));
      _2320 = _2306 + 1.0f;
      _2326 = ((((_2297 * _2316) / _2320) + (_2306 * _2288)) - (_2303 * _2289)) + (_2300 * _2290);
      _2329 = ((((_2300 * _2316) / _2320) + (_2306 * _2289)) - (_2297 * _2290)) + (_2303 * _2288);
      _2332 = (((_2306 * _2290) - (_2300 * _2288)) + (_2297 * _2289)) + ((_2303 * _2316) / _2320);
      _2334 = rsqrt(dot(float3(_2326, _2329, _2332), float3(_2326, _2329, _2332)));  // [sem: invLength]
      _2339 = saturate(dot(float3(_403, _404, _405), float3((_2326 * _2334), (_2329 * _2334), (_2332 * _2334))));  // [sem: expr_sat]
      _2342 = saturate((_1290 + -0.02f) * 7.692307f);  // [sem: expr_sat]
      _2349 = saturate((_2339 + -0.992f) * 133.33347f);  // [sem: expr_sat]
      _2354 = saturate((_2339 + -0.9f) * 10.869564f);  // [sem: expr_sat]
      _2359 = saturate((_2339 + -0.82f) * 6.249999f);  // [sem: expr_sat]
      _2373 = ((_2342 * _2342) * (3.0f - (_2342 * 2.0f))) * (((((_2354 * _2354) * 0.012f) * (3.0f - (_2354 * 2.0f))) + (((_2349 * _2349) * 0.075f) * (3.0f - (_2349 * 2.0f)))) + (((_2359 * _2359) * 0.025f) * (3.0f - (_2359 * 2.0f))));
      _2378 = (_2373 * _1566);
      _2379 = (_2373 * _1568);
      _2380 = (_2373 * _1570);
    } else {
      _2378 = 0.0f;
      _2379 = 0.0f;
      _2380 = 0.0f;
    }
    _2381 = QuadReadLaneAt(_2223, 0);
    _2382 = QuadReadLaneAt(_2224, 0);
    _2383 = QuadReadLaneAt(_2225, 0);
    _2384 = QuadReadLaneAt(_2223, 1);
    _2385 = QuadReadLaneAt(_2224, 1);
    _2386 = QuadReadLaneAt(_2225, 1);
    _2390 = QuadReadLaneAt(_2223, 2);
    _2391 = QuadReadLaneAt(_2224, 2);
    _2392 = QuadReadLaneAt(_2225, 2);
    _2396 = QuadReadLaneAt(_2223, 3);
    _2397 = QuadReadLaneAt(_2224, 3);
    _2398 = QuadReadLaneAt(_2225, 3);
    _2408 = _bufferSizeAndInvSize.z;
    _2409 = _bufferSizeAndInvSize.w;
    _2411 = _glareSourceSpecularSize.x;
    _2412 = _glareSourceSpecularSize.y;
    _2415 = ((float)((uint)((uint)(_2411)))) * _2408;
    _2417 = ((float)((uint)((uint)(_2412)))) * _2409;
    _2421 = (int)(floor(_2415 * (_742 + 1.0f)));
    _2422 = (int)(floor(_2417 * (_740 + 1.0f)));
    if ((((int)(_60) | (int)(_59)) & 1) == 0) {
      [branch]
      if (and((_2422 != ((int)(floor(_2417 * (_740 + -1.0f))))), (_2421 != ((int)(floor(_2415 * (_742 + -1.0f))))))) {
        _2445 = log2(((((_2384 + _2381) + _2390) + _2396) * 0.25f) + 1.0f) * 0.30103f;
        _2446 = log2(((((_2385 + _2382) + _2391) + _2397) * 0.25f) + 1.0f) * 0.30103f;
        _2447 = log2(((((_2386 + _2383) + _2392) + _2398) * 0.25f) + 1.0f) * 0.30103f;
        __3__38__0__1__g_glareSourceSpecularUAV[int2(_2421, _2422)] = float3((_2445 * _2445), (_2446 * _2446), (_2447 * _2447));
      }
    }
    _2453 = _2220 * -20.0f;
    _2454 = _2221 * -20.0f;
    _2455 = _2222 * -20.0f;
    _2456 = select(_248, _2453, _2223);
    _2457 = select(_248, _2454, _2224);
    _2458 = select(_248, _2455, _2225);
    if (_248) {
      _2461 = _tiledRadianceCacheParams.x;
      _2464 = _bufferSizeAndInvSize.x;
      _2465 = _bufferSizeAndInvSize.y;
      _2468 = (int)(_2464 * TEXCOORD.x);
      _2469 = (int)(_2465 * TEXCOORD.y);
      _2471 = _viewPos.x;
      _2472 = _viewPos.y;
      _2473 = _viewPos.z;
      _2474 = _112 - _2471;
      _2475 = _113 - _2472;
      _2476 = _114 - _2473;
      _2479 = asint(__3__37__0__0__g_structureCounterBuffer.Load(4));
      _2486 = _exposure2.x;
      _2488 = ((int)((uint)(_2461))) & 31;
      _2492 = __3__36__0__0__g_manyLightsHitData.Load(int3(((int)(_2468) >> _2488), ((int)(_2469) >> _2488), 0));  // [sem: _3__36__0__0__g_manyLightsHitData_load]
      _2499 = select((((int)(_2492.x) | (int)(_2492.y)) != 0), (((uint)((uint)(_2492.x)) >> 16) & 32767), 32767);
      if (and((_2499 != 32767), ((uint)_2499 < (uint)_2479))) {
        _2508 = _frameNumber.x;
        _2509 = (uint)((uint)(_2508)) + (uint)(34);
        _2511 = (uint)((uint)(_2509)) >> 5;
        _2521 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_2511)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_2468)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_2511)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_2469)))) & 127), (_2509 & 31), 0));
        _2524 = __3__37__0__0__g_manyLightsDataBuffer[_2499]._position.x;
        _2525 = __3__37__0__0__g_manyLightsDataBuffer[_2499]._position.y;
        _2526 = __3__37__0__0__g_manyLightsDataBuffer[_2499]._position.z;
        _2527 = __3__37__0__0__g_manyLightsDataBuffer[_2499]._position.w;
        _2529 = __3__37__0__0__g_manyLightsDataBuffer[_2499]._color.x;
        _2530 = __3__37__0__0__g_manyLightsDataBuffer[_2499]._color.y;
        _2531 = __3__37__0__0__g_manyLightsDataBuffer[_2499]._color.z;
        _2532 = __3__37__0__0__g_manyLightsDataBuffer[_2499]._color.w;
        _2534 = __3__37__0__0__g_manyLightsDataBuffer[_2499]._up.x;
        _2535 = __3__37__0__0__g_manyLightsDataBuffer[_2499]._up.y;
        _2537 = __3__37__0__0__g_manyLightsDataBuffer[_2499]._look.x;
        _2538 = __3__37__0__0__g_manyLightsDataBuffer[_2499]._look.y;
        if (_2527 < 0.0f) {
          _2545 = (_2521.x * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_FASTNoise3D_load_derived]
          _2546 = (_2521.y * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_FASTNoise3D_load_derived]
          if (!(_2527 >= 0.0f)) {
            _2552 = f16tof32(((uint)(_2534 & 65535)));
            _2553 = f16tof32(((uint)((uint)((uint)(_2534)) >> 16)));
            _2554 = f16tof32(((uint)(_2535 & 65535)));
            _2556 = rsqrt(dot(float3(_2552, _2553, _2554), float3(_2552, _2553, _2554)));  // [sem: invLength]
            _2557 = _2556 * _2552;
            _2558 = _2556 * _2553;
            _2559 = _2556 * _2554;
            _2563 = f16tof32(((uint)(_2537 & 65535)));
            _2564 = f16tof32(((uint)((uint)((uint)(_2537)) >> 16)));
            _2565 = f16tof32(((uint)(_2538 & 65535)));
            _2567 = rsqrt(dot(float3(_2563, _2564, _2565), float3(_2563, _2564, _2565)));  // [sem: invLength]
            _2568 = _2567 * _2563;
            _2569 = _2567 * _2564;
            _2570 = _2567 * _2565;
            _2573 = (_2569 * _2559) - (_2570 * _2558);
            _2576 = (_2570 * _2557) - (_2568 * _2559);
            _2579 = (_2568 * _2558) - (_2569 * _2557);
            if (!(_2532 > 99999.0f)) {
              _2586 = abs(_2532);
            } else {
              _2586 = 0.0f;
            }
            _2587 = abs(_2527);
            if (_2527 < -200.0f) {
              _2606 = _2545;
              _2607 = _2546;
              _2608 = 0.0f;
              _2609 = max(0.0f, (_2587 + -200.0f));
            } else {
              if (_2527 < -100.0f) {
                _2606 = (sqrt(1.0f - (_2546 * (_2521.y + -0.5f))) * _2545);
                _2607 = (sqrt(1.0f - (_2545 * (_2521.x + -0.5f))) * _2546);
                _2608 = _2586;
                _2609 = _2586;
              } else {
                _2606 = _2545;
                _2607 = _2546;
                _2608 = _2586;
                _2609 = _2587;
              }
            }
            _2611 = _2608 * (_2606 * rsqrt(dot(float3(_2573, _2576, _2579), float3(_2573, _2576, _2579))));
            _2615 = _2609 * _2607;
            _2623 = ((_2615 * _2557) + (_2611 * _2573));
            _2624 = ((_2615 * _2558) + (_2611 * _2576));
            _2625 = ((_2615 * _2559) + (_2611 * _2579));
          } else {
            _2623 = 0.0f;
            _2624 = 0.0f;
            _2625 = 0.0f;
          }
          _2630 = (_2623 + _2524);
          _2631 = (_2624 + _2525);
          _2632 = (_2625 + _2526);
        } else {
          _2630 = _2524;
          _2631 = _2525;
          _2632 = _2526;
        }
        _2633 = _2630 - _2474;
        _2634 = _2631 - _2475;
        _2635 = _2632 - _2476;
        _2641 = sqrt(((_2634 * _2634) + (_2633 * _2633)) + (_2635 * _2635));
        _2642 = 1.0f / _2641;
        _2643 = _2642 * _2633;
        _2644 = _2642 * _2634;
        _2645 = _2642 * _2635;
        _2646 = (_2532 > 99999.0f);
        if (!_2646) {
          _2650 = _cavityParams.w;
          _2665 = min(min(512.0f, ((_2650 * 192.0f) + 128.0f)), ((((min(0.6f, ((_2650 * 0.2f) + 0.2f)) * 0.25f) / max(1e-06f, (_2486 * 8.0f))) * dot(float3(_2529, _2530, _2531), float3(0.212671f, 0.71516f, 0.072169f))) + 8.0f));
        } else {
          _2665 = _2532;
        }
        _2666 = abs(_2532);
        _2667 = _2641 * _2641;
        _2672 = select((_2666 > 99999.0f), 1.0f, (1.0f / max((_2666 * _2666), _2667)));
        _2676 = _2643 - _275;
        _2677 = _2644 - _276;
        _2678 = _2645 - _277;
        _2680 = rsqrt(dot(float3(_2676, _2677, _2678), float3(_2676, _2677, _2678)));  // [sem: invLength]
        _2681 = _2680 * _2676;
        _2682 = _2680 * _2677;
        _2683 = _2680 * _2678;
        _2684 = dot(float3(_165, _166, _167), float3(_2643, _2644, _2645));
        _2686 = saturate(dot(float3(_165, _166, _167), float3(_403, _404, _405)));  // [sem: expr_sat]
        _2688 = saturate(dot(float3(_165, _166, _167), float3(_2681, _2682, _2683)));  // [sem: expr_sat]
        if (!(_2684 <= 0.0f)) {
          _2693 = saturate(1.0f - dot(float3(_403, _404, _405), float3(_2681, _2682, _2683)));  // [sem: expr_sat]
          _2694 = _2693 * _2693;
          _2696 = (_2694 * _2694) * _2693;
          _2711 = 1.0f - ((_2688 * _2688) * 0.99f);
          _2719 = (max((((0.003183099f / (_2711 * _2711)) * (0.5f / ((((_2686 * 0.99f) + 0.010000001f) * _2684) + (_2686 * ((_2684 * 0.99f) + 0.010000001f))))) * (lerp(_2696, 1.0f, 0.04f))), 0.0f) * saturate(_2684));
        } else {
          _2719 = 0.0f;
        }
        bool __defer_2718_2728 = false;
        if ((_2646) || (and((_2641 < _2665), (dot(float3(((_2672 * _2529) * _2719), ((_2672 * _2530) * _2719), ((_2672 * _2531) * _2719)), float3(0.212671f, 0.71516f, 0.072169f)) > (_2486 * ((saturate(dot(float3(_2471, _2472, _2473), float3(_2474, _2475, _2476)) * 0.03125f) * 0.99f) + 0.01f)))))) {
          __defer_2718_2728 = true;
        } else {
          _2991 = _2456;
          _2992 = _2457;
          _2993 = _2458;
        }
        if (__defer_2718_2728) {
          _2731 = select(_2646, 0.0f, _2666);
          _2738 = select(_2646, 1.0f, saturate(select(_2646, 1.0f, (1.0f / max((_2532 * _2532), _2667))))) * ((float)((bool)((((float)((uint)((uint)(_2492.x & 65535)))) * 0.01560998f) >= 1000.0f)));
          _2739 = _2738 * _2529;
          _2740 = _2738 * _2530;
          _2741 = _2738 * _2531;
          _2746 = f16tof32(((uint)(_2534 & 65535)));
          _2747 = f16tof32(((uint)((uint)((uint)(_2534)) >> 16)));
          _2748 = f16tof32(((uint)(_2535 & 65535)));
          _2749 = f16tof32(((uint)((uint)((uint)(_2535)) >> 16)));
          _2751 = rsqrt(dot(float3(_2746, _2747, _2748), float3(_2746, _2747, _2748)));  // [sem: invLength]
          _2752 = _2751 * _2746;
          _2753 = _2751 * _2747;
          _2754 = _2751 * _2748;
          _2758 = f16tof32(((uint)(_2537 & 65535)));
          _2759 = f16tof32(((uint)((uint)((uint)(_2537)) >> 16)));
          _2760 = f16tof32(((uint)(_2538 & 65535)));
          _2762 = rsqrt(dot(float3(_2758, _2759, _2760), float3(_2758, _2759, _2760)));  // [sem: invLength]
          _2763 = _2762 * _2758;
          _2764 = _2762 * _2759;
          _2765 = _2762 * _2760;
          _2768 = (_2764 * _2754) - (_2765 * _2753);
          _2771 = (_2765 * _2752) - (_2763 * _2754);
          _2774 = (_2763 * _2753) - (_2764 * _2752);
          _2776 = rsqrt(dot(float3(_2768, _2771, _2774), float3(_2768, _2771, _2774)));  // [sem: invLength]
          _2777 = _2768 * _2776;
          _2778 = _2771 * _2776;
          _2779 = _2774 * _2776;
          if (!(!(_2749 >= 0.0f))) {
            _2786 = mad(_2645, _2754, mad(_2644, _2753, (_2752 * _2643)));
            _2789 = mad(_2645, _2765, mad(_2644, _2764, (_2763 * _2643)));
            _2797 = atan((-0.0f - _2789) / (-0.0f - _2786));
            _2800 = (_2786 > -0.0f);
            _2801 = (_2786 == -0.0f);
            _2802 = (_2789 <= -0.0f);
            _2803 = (_2789 > -0.0f);
            _2820 = __3__36__0__0__g_lightProfile.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((asin(dot(float3(_2643, _2644, _2645), float3(_2763, _2764, _2765))) * 0.31830987f) + 0.5f), ((abs(f16tof32(((uint)((uint)((uint)(_2538)) >> 16)))) * saturate(abs(select(and(_2801, _2802), 0.5f, select(and(_2801, _2803), -0.5f, (select(and(_2800, _2803), (_2797 + -3.1415927f), select(and(_2800, _2802), (_2797 + 3.1415927f), _2797)) * 0.31830987f)))))) + _2749)), 0.0f);
            _2826 = (_2820.x * _2739);
            _2827 = (_2820.x * _2740);
            _2828 = (_2820.x * _2741);
          } else {
            _2826 = _2739;
            _2827 = _2740;
            _2828 = _2741;
          }
          _2829 = _2643 * _2641;
          _2830 = _2644 * _2641;
          _2831 = _2645 * _2641;
          _2832 = _406 * 2.0f;
          _2836 = _403 - (_2832 * _242);
          _2837 = _404 - (_2832 * _243);
          _2838 = _405 - (_2832 * _244);
          _2839 = dot(float3(_2763, _2764, _2765), float3(_2829, _2830, _2831));
          _2841 = (float)((bool)(_2839 < -0.0f));
          _2846 = max(1e-09f, dot(float3(_2763, _2764, _2765), float3(_2836, _2837, _2838)));
          _2850 = ((_2839 * _2836) / _2846) - _2829;
          _2851 = ((_2839 * _2837) / _2846) - _2830;
          _2852 = ((_2839 * _2838) / _2846) - _2831;
          if (_2527 < -200.0f) {
            _2856 = max(0.0f, (-200.0f - _2527));
            _2860 = min(max(dot(float3(_2752, _2753, _2754), float3(_2850, _2851, _2852)), (-0.0f - _2856)), _2856);
            _2933 = 1.0f;
            _2934 = ((_2860 * _2752) + _2829);
            _2935 = ((_2860 * _2753) + _2830);
            _2936 = ((_2860 * _2754) + _2831);
          } else {
            if (_2527 < -100.0f) {
              _2875 = sqrt(((_2851 * _2851) + (_2850 * _2850)) + (_2852 * _2852));
              _2879 = min(_2731, _2875);
              _2933 = _2841;
              _2934 = ((_2879 * (_2850 / _2875)) + _2829);
              _2935 = ((_2879 * (_2851 / _2875)) + _2830);
              _2936 = ((_2879 * (_2852 / _2875)) + _2831);
            } else {
              if (_2527 < -0.0f) {
                _2889 = abs(_2527);
                _2893 = min(max(dot(float3(_2777, _2778, _2779), float3(_2850, _2851, _2852)), (-0.0f - _2731)), _2731);
                _2903 = min(max(dot(float3(_2752, _2753, _2754), float3(_2850, _2851, _2852)), (-0.0f - _2889)), _2889);
                _2933 = _2841;
                _2934 = (((_2893 * _2777) + _2829) + (_2903 * _2752));
                _2935 = (((_2893 * _2778) + _2830) + (_2903 * _2753));
                _2936 = (((_2893 * _2779) + _2831) + (_2903 * _2754));
              } else {
                _2911 = dot(float3(_2829, _2830, _2831), float3(_2836, _2837, _2838));
                _2915 = (_2911 * _2836) - _2829;
                _2916 = (_2911 * _2837) - _2830;
                _2917 = (_2911 * _2838) - _2831;
                _2925 = saturate(_2731 / sqrt(((_2915 * _2915) + (_2916 * _2916)) + (_2917 * _2917)));  // [sem: expr_sat]
                _2933 = 1.0f;
                _2934 = ((_2925 * _2915) + _2829);
                _2935 = ((_2925 * _2916) + _2830);
                _2936 = ((_2925 * _2917) + _2831);
              }
            }
          }
          _2938 = rsqrt(dot(float3(_2934, _2935, _2936), float3(_2934, _2935, _2936)));  // [sem: invLength]
          _2939 = _2938 * _2934;
          _2940 = _2938 * _2935;
          _2941 = _2938 * _2936;
          _2942 = _2939 - _275;
          _2943 = _2940 - _276;
          _2944 = _2941 - _277;
          _2946 = rsqrt(dot(float3(_2942, _2943, _2944), float3(_2942, _2943, _2944)));  // [sem: invLength]
          _2947 = _2942 * _2946;
          _2948 = _2943 * _2946;
          _2949 = _2944 * _2946;
          _2951 = dot(float3(_242, _243, _244), float3(_2939, _2940, _2941)) * _2933;
          _2953 = saturate(dot(float3(_242, _243, _244), float3(_403, _404, _405)));  // [sem: expr_sat]
          _2955 = saturate(dot(float3(_242, _243, _244), float3(_2947, _2948, _2949)));  // [sem: expr_sat]
          _2959 = saturate(1.0f - saturate(dot(float3(_403, _404, _405), float3(_2947, _2948, _2949))));  // [sem: expr_sat]
          _2960 = _2959 * _2959;
          _2962 = (_2960 * _2960) * _2959;
          _2976 = 1.0f - ((_2955 * _2955) * 0.9999998f);
          _2983 = saturate(_2951) * max((((5.0929575e-08f / (_2976 * _2976)) * (0.5f / ((((_2953 * 0.9996f) + 0.0004f) * _2951) + (((_2951 * 0.9996f) + 0.0004f) * _2953)))) * (lerp(_2962, 1.0f, 0.04f))), 0.0f);
          _2991 = ((_2983 * _2826) + _2456);
          _2992 = ((_2983 * _2827) + _2457);
          _2993 = ((_2983 * _2828) + _2458);
        }
        _3004 = (-0.0f - min(0.0f, (-0.0f - _2991)));
        _3005 = (-0.0f - min(0.0f, (-0.0f - _2992)));
        _3006 = (-0.0f - min(0.0f, (-0.0f - _2993)));
      } else {
        _3004 = _2453;
        _3005 = _2454;
        _3006 = _2455;
      }
    } else {
      _3004 = _2223;
      _3005 = _2224;
      _3006 = _2225;
    }
    _3012 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticPointMirror, float2(_628, _629), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
    _3021 = sqrt(((_632 * _632) + (_631 * _631)) + (_633 * _633));
    _3023 = _volumeSize.z;
    _3025 = max(0.0f, (_3023 + -48.0f));
    _3026 = max(0.0f, _3021);
    if (!(_3026 <= 128.0f)) {
      if (!(_3025 <= 0.0f)) {
        _3047 = ((log2((((_3026 + -128.0f) * 0.0078125f) * (exp2(_3025 * 0.056583475f) + -1.0f)) + 1.0f) * 17.673004f) + 48.0f);
      } else {
        _3047 = 48.0f;
      }
    } else {
      _3047 = (log2((_3026 * 0.04351966f) + 1.0f) * 17.673004f);
    }
    _3048 = max(0.0f, _273);
    if (!(_3048 <= 128.0f)) {
      if (!(_3025 <= 0.0f)) {
        _3069 = ((log2((((_3048 + -128.0f) * 0.0078125f) * (exp2(_3025 * 0.056583475f) + -1.0f)) + 1.0f) * 17.673004f) + 48.0f);
      } else {
        _3069 = 48.0f;
      }
    } else {
      _3069 = (log2((_3048 * 0.04351966f) + 1.0f) * 17.673004f);
    }
    _3071 = _3069 / _3023;
    _3073 = _bufferSizeAndInvSize.x;
    _3074 = _bufferSizeAndInvSize.y;
    _3075 = _volumeSize.x;
    _3076 = _volumeSize.y;
    _3091 = min((1.0f - ((((float)((bool)((_3073 - (_3075 * 4.0f)) > 0.0f))) + 0.5f) / _3075)), _628);
    _3092 = min((1.0f - ((((float)((bool)((_3074 - (_3076 * 4.0f)) > 0.0f))) + 0.5f) / _3076)), _629);
    _3095 = __3__36__0__0__g_texFroxel.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_3091, _3092, (_3047 / _3023)), 0.0f);
    _3100 = __3__36__0__0__g_texFroxel.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_3091, _3092, _3071), 0.0f);
    _3106 = 1.0f / max(0.01f, _3100.w);  // [sem: _3__36__0__0__g_texFroxel_sampleLod_derived]
    _3110 = max(0.0f, (_3095.x - _3100.x));
    _3111 = max(0.0f, (_3095.y - _3100.y));
    _3112 = max(0.0f, (_3095.z - _3100.z));
    _3113 = _3106 * _3095.w;
    bool __defer_3068_3132 = false;
    if (_150) {
      _3133 = false;
      _3134 = _3113;
      _3135 = 0.0f;
      _3136 = 0.0f;
      _3137 = 0.0f;
      __defer_3068_3132 = true;
    } else {
      if (!(_124 == 29)) {
        if (!_578) {
          _3122 = (_3110 * _3106);
          _3123 = (_3111 * _3106);
          _3124 = (_3112 * _3106);
        } else {
          _3122 = 0.0f;
          _3123 = 0.0f;
          _3124 = 0.0f;
        }
        _3127 = or((_630 < 1e-07f), (_630 == 1.0f));
        _3133 = true;
        _3134 = select(_3127, 1.0f, _3113);
        _3135 = select(_3127, 0.0f, _3122);
        _3136 = select(_3127, 0.0f, _3123);
        _3137 = select(_3127, 0.0f, _3124);
        __defer_3068_3132 = true;
      } else {
        _3299 = 0.0f;
        _3300 = 0.0f;
        _3301 = 0.0f;
        _3302 = _3113;
        _3303 = false;
        _3304 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _3305 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _3306 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _3307 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        _3308 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        _3309 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
      }
    }
    if (__defer_3068_3132) {
      if (_578) {
        if (and((!(_630 == 1.0f)), (!or((_630 < 1e-07f), or((!(_273 <= 128.0f)), (!(_3021 > 128.0f))))))) {
          _3152 = (int)(saturate(_628) * _3073);
          _3153 = (int)(saturate(_629) * _3074);
          _3155 = _nearFarProj.x;
          _3157 = _3155 / max(1e-07f, _630);
          _3158 = 2.0f / _3073;
          _3159 = 2.0f / _3074;
          _3164 = (int)((int)((int)(_3152) % (int)(2)) << 1) + (int)(-1);
          _3167 = _3157;
          _3168 = _3157;
          _3169 = _3157;
          _3170 = 0;
          _3171 = 0;
          _3172 = 0;
          while(true) {
            _3173 = (int)(_3172) * (int)((int)((int)((int)(_3153) % (int)(2)) << 1) + (int)(-1));
            _3176 = (((float)((int)(_3173))) * _3159) + _629;
            _3182 = _nearFarProj.x;
            _3184 = _3182 / max(1e-07f, ((__3__36__0__0__g_depthHalf.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_628, _3176), 0.0f)).x));
            _3188 = abs(_3184 - _3157);
            _3189 = (_3188 < _3169);
            _3190 = select(_3189, _3188, _3169);
            _3198 = _3182 / max(1e-07f, ((__3__36__0__0__g_depthHalf.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(((((float)((int)(_3164))) * _3158) + _628), _3176), 0.0f)).x));
            _3199 = min(min(_3167, _3184), _3198);
            _3200 = max(max(_3168, _3184), _3198);
            _3202 = abs(_3198 - _3157);
            _3203 = (_3202 < _3190);
            _3205 = select(_3203, _3164, select(_3189, 0, _3170));
            _3207 = select(or(_3203, _3189), _3173, _3171);
            _3208 = (int)(_3172) + (int)(1);
            if (!(_3208 == 2)) {
              _3167 = _3199;
              _3168 = _3200;
              _3169 = select(_3203, _3202, _3190);
              _3170 = _3205;
              _3171 = _3207;
              _3172 = _3208;
              continue;
            }
            break;
            break;
          }
          if (((_3200 - _3199) / _3200) > ((max(0.0f, (_3199 + -20000.0f)) * 0.0001f) + 0.1f)) {
            _3264 = ((float)((int)(_3205)));
            _3265 = ((float)((int)(_3207)));
          } else {
            _3227 = _frameNumber.x;
            _3232 = (uint)(((((float)((uint)((uint)(_3153)))) * _3073) + ((float)((uint)((uint)(_3152))))) + ((float)((uint)((uint)(((int)((uint)((uint)(_3227)) * (uint)(11))) & 1023)))));
            _3233 = (uint)((uint)(_3232)) >> 1;
            _3235 = (uint)((uint)(_3232)) >> 3;
            _3247 = (float)((uint)((uint)(_3232)));
            _3250 = 0.33676624f / sqrt(_3247 + -0.3f);
            _3255 = ((((float)((uint)((uint)(((int)((uint)((uint)(_3233)) * (uint)(-1029531031))) ^ _3235)))) * 2.3283064e-10f) + -0.5f) * ((_3247 * 0.7548776f) + _3250);
            _3256 = ((((float)((uint)((uint)(((int)((uint)((uint)(((int)((uint)((uint)(_3233)) * (uint)(1103515245))) ^ 1)) * (uint)(1103515245))) ^ _3235)))) * 2.3283064e-10f) + -0.5f) * ((_3247 * 0.56984025f) + _3250);
            _3264 = ((-0.5f - floor(_3255)) + _3255);
            _3265 = ((-0.5f - floor(_3256)) + _3256);
          }
          _3268 = (_3264 * _3158) + _628;
          _3269 = (_3265 * _3159) + _629;
          _3271 = __3__36__0__0__g_texSkyInscatter.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_3268, _3269), 0.0f);
          _3276 = __3__36__0__0__g_texSkyExtinction.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_3268, _3269), 0.0f);
          _3299 = _3135;
          _3300 = _3136;
          _3301 = _3137;
          _3302 = _3134;
          _3303 = _3133;
          _3304 = (-0.0f - min(0.0f, (-0.0f - _3271.x)));  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _3305 = (-0.0f - min(0.0f, (-0.0f - _3271.y)));  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _3306 = (-0.0f - min(0.0f, (-0.0f - _3271.z)));  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _3307 = (-0.0f - min(0.0f, (-0.0f - _3276.x)));  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
          _3308 = (-0.0f - min(0.0f, (-0.0f - _3276.y)));  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
          _3309 = (-0.0f - min(0.0f, (-0.0f - _3276.z)));  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        } else {
          _3299 = _3135;
          _3300 = _3136;
          _3301 = _3137;
          _3302 = _3134;
          _3303 = _3133;
          _3304 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _3305 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _3306 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _3307 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
          _3308 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
          _3309 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        }
      } else {
        _3299 = _3135;
        _3300 = _3136;
        _3301 = _3137;
        _3302 = _3134;
        _3303 = _3133;
        _3304 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _3305 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _3306 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _3307 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        _3308 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        _3309 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
      }
    }
    if (_150) {
      _3313 = saturate((_3071 + -0.75f) * 4.0f);  // [sem: expr_sat]
      _3324 = ((_3313 * (_2212 - _3110)) + _3110);
      _3325 = ((_3313 * (_2213 - _3111)) + _3111);
      _3326 = ((_3313 * (_2214 - _3112)) + _3112);
    } else {
      _3324 = _2212;
      _3325 = _2213;
      _3326 = _2214;
    }
    // RenoDX: >>> [Patch: RefractionNightInscatterAttenuation] [Version: 2.06.00]
    // Description: _3324/_3325/_3326 are the in-scattering (aerial perspective and fog) that this pass
    //              adds between the camera and refracting surfaces such as water, ice and glass.
    //              They are computed here from the atmosphere constants and the fog volume, so the
    //              sky pass darkening never reaches them and the water would glow brighter than the
    //              night sky above it. This block applies the sky's own curve (NightSkyAttenuation):
    //              10% while the sun is below about +5 degrees, rising to full brightness by +10
    //              degrees. With Darker Nights/Dawn/Dusk off the curve returns 1.
    {
      float _nightSkyAtten = NightSkyAttenuation(_sunDirection.y);
      _3324 *= _nightSkyAtten;
      _3325 *= _nightSkyAtten;
      _3326 *= _nightSkyAtten;
    }
    // RenoDX: <<< [Patch: RefractionNightInscatterAttenuation]
    [branch]
    if (_578) {
      _3341 = (int)((_3073 * _628) + 0.5f);
      _3342 = (int)((_3074 * _629) + 0.5f);
      _3344 = __3__36__0__0__g_sceneNormal.Load(int3(_3341, _3342, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      if (!((_3344.x & 1073741824) == 0)) {
        _3377 = exp2((saturate(_116.w) * 20.0f) + -8.0f) + -0.00390625f;  // [sem: _3__36__0__0__g_character_load_derived]
        _3378 = _3377 * select((_116.x < 0.04045f), (_116.x * 0.07739938f), exp2(log2((_116.x + 0.055f) * 0.94786733f) * 2.4f));
        _3379 = _3377 * select((_116.y < 0.04045f), (_116.y * 0.07739938f), exp2(log2((_116.y + 0.055f) * 0.94786733f) * 2.4f));
        _3380 = _3377 * select((_116.z < 0.04045f), (_116.z * 0.07739938f), exp2(log2((_116.z + 0.055f) * 0.94786733f) * 2.4f));
        _3393 = ((_3378 * 0.61312f) + (_3379 * 0.33951f)) + (_3380 * 0.04737f);
        _3394 = ((_3378 * 0.0702f) + (_3379 * 0.91636f)) + (_3380 * 0.01345f);
        _3395 = ((_3378 * 0.02062f) + (_3379 * 0.10958f)) + (_3380 * 0.8698f);
        _3396 = dot(float3(_3393, _3394, _3395), float3(0.212671f, 0.71516f, 0.072169f));
        _3399 = max(_3396, 1.0f) / max(_3396, 0.1f);
        _3404 = (_3393 * _3399);
        _3405 = (_3394 * _3399);
        _3406 = (_3395 * _3399);
      } else {
        _3404 = 0.0f;
        _3405 = 0.0f;
        _3406 = 0.0f;
      }
      _3408 = _nearFarProj.x;
      _3410 = _3408 / max(1e-07f, _630);
      _3412 = __3__36__0__0__g_baseColor.Load(int3(_3341, _3342, 0));  // [sem: _3__36__0__0__g_baseColor_load]
      _3419 = ((float)((uint)((uint)(((uint)((uint)(_3412.x)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _3422 = ((float)((uint)((uint)(_3412.x & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _3426 = ((float)((uint)((uint)(((uint)((uint)(_3412.y)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _3429 = ((float)((uint)((uint)(_3412.y & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _3433 = ((float)((uint)((uint)(((uint)((uint)(_3412.z)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _3437 = saturate(_3419 * _3419);  // [sem: expr_sat]
      _3438 = saturate(_3422 * _3422);  // [sem: expr_sat]
      _3439 = saturate(_3426 * _3426);  // [sem: expr_sat]
      _3455 = saturate(((_3438 * 0.33951f) + (_3437 * 0.61312f)) + (_3439 * 0.04737f));  // [sem: expr_sat]
      _3456 = saturate(((_3438 * 0.91636f) + (_3437 * 0.0702f)) + (_3439 * 0.01345f));  // [sem: expr_sat]
      _3457 = saturate(((_3438 * 0.10958f) + (_3437 * 0.02062f)) + (_3439 * 0.8698f));  // [sem: expr_sat]
      _3460 = and((_596 != 0), (_597 != 0));
      if (_3460) {
        _3476 = min(1.0f, ((((float)((uint)((uint)(_596 & 1023)))) * 0.0019569471f) + -1.0f));
        _3477 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_596)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));
        _3478 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_596)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));
        _3480 = rsqrt(dot(float3(_3476, _3477, _3478), float3(_3476, _3477, _3478)));  // [sem: invLength]
        _3486 = ((float)((uint)((uint)(_597 & 16777215)))) * 5.960465e-08f;
        _3487 = max(1e-07f, _3486);
        _3488 = _3408 / _3487;
        _3490 = _invViewProjRelative[0].x;
        _3491 = _invViewProjRelative[1].x;
        _3492 = _invViewProjRelative[2].x;
        _3493 = _invViewProjRelative[3].x;
        _3495 = _invViewProjRelative[0].y;
        _3496 = _invViewProjRelative[1].y;
        _3497 = _invViewProjRelative[2].y;
        _3498 = _invViewProjRelative[3].y;
        _3500 = _invViewProjRelative[0].z;
        _3501 = _invViewProjRelative[1].z;
        _3502 = _invViewProjRelative[2].z;
        _3503 = _invViewProjRelative[3].z;
        _3505 = _invViewProjRelative[0].w;
        _3506 = _invViewProjRelative[1].w;
        _3507 = _invViewProjRelative[2].w;
        _3508 = _invViewProjRelative[3].w;
        _3524 = mad(_3503, _3487, mad(_3498, _67, (_3493 * _65))) + _3508;
        _3531 = exp2(max(0.0f, ((_392 / max(1e-07f, (((float)((uint)((uint)(_571.x & 16777215)))) * 5.960465e-08f))) - _3488)) * -0.14426951f);
        _3563 = 0.0f;
        _3564 = _3486;
        _3565 = ((mad(_3500, _3487, mad(_3495, _67, (_3490 * _65))) + _3505) / _3524);
        _3566 = ((mad(_3501, _3487, mad(_3496, _67, (_3491 * _65))) + _3506) / _3524);
        _3567 = ((mad(_3502, _3487, mad(_3497, _67, (_3492 * _65))) + _3507) / _3524);
        _3568 = (_3531 * _3012.x);
        _3569 = (_3531 * _3012.y);
        _3570 = (_3531 * _3012.z);
        _3571 = _3488;
        _3572 = (_3480 * _3476);
        _3573 = (_3480 * _3477);
        _3574 = (_3480 * _3478);
      } else {
        if (and((!(_630 < 1e-07f)), (!(_630 == 1.0f)))) {
          _3554 = min(1.0f, ((((float)((uint)((uint)(_3344.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
          _3555 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3344.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));
          _3556 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3344.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));
          _3558 = rsqrt(dot(float3(_3554, _3555, _3556), float3(_3554, _3555, _3556)));  // [sem: invLength]
          _3563 = _3433;
          _3564 = _630;
          _3565 = _631;
          _3566 = _632;
          _3567 = _633;
          _3568 = _3012.x;
          _3569 = _3012.y;
          _3570 = _3012.z;
          _3571 = _3410;
          _3572 = (_3558 * _3554);
          _3573 = (_3558 * _3555);
          _3574 = (_3558 * _3556);
        } else {
          _3563 = _3433;
          _3564 = _630;
          _3565 = _631;
          _3566 = _632;
          _3567 = _633;
          _3568 = _3012.x;
          _3569 = _3012.y;
          _3570 = _3012.z;
          _3571 = _3410;
          _3572 = 0.0f;
          _3573 = 0.0f;
          _3574 = 0.0f;
        }
      }
      if (and((!(_3564 < 1e-07f)), (!(_3564 == 1.0f)))) {
        _3580 = _frameNumber.x;
        _3591 = (uint)((uint)((((int)((uint)((uint)((uint)(_3580)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_3580)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_3580)) >> 5) + (int)(-939442524)))) + (uint)((uint)((_3073 * _740) + _742));
        _3599 = (uint)((uint)((((int)((uint)((uint)((uint)(_3591)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_3591)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_3591)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_3580));
        _3607 = (uint)((uint)((((int)((uint)((uint)((uint)(_3599)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_3599)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_3599)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_3591));
        _3615 = (uint)((uint)((((int)((uint)((uint)((uint)(_3607)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_3607)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_3607)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_3599));
        _3623 = (uint)((uint)((((int)((uint)((uint)((uint)(_3615)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_3615)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_3615)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_3607));
        _3631 = (uint)((uint)((((int)((uint)((uint)((uint)(_3623)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_3623)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_3623)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_3615));
        _3639 = (uint)((uint)((((int)((uint)((uint)((uint)(_3631)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_3631)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_3631)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_3623));
        _3647 = (uint)((uint)((((int)((uint)((uint)((uint)(_3639)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_3639)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_3639)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_3631));
        _3655 = (uint)((uint)((((int)((uint)((uint)((uint)(_3647)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_3647)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_3647)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_3639));
        _3663 = (uint)((uint)((((int)((uint)((uint)((uint)(_3655)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_3655)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_3655)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_3647));
        _3671 = (uint)((uint)((((int)((uint)((uint)((uint)(_3663)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_3663)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_3663)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_3655));
        _3679 = (uint)((uint)((((int)((uint)((uint)((uint)(_3671)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_3671)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_3671)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_3663));
        _3687 = (uint)((uint)((((int)((uint)((uint)((uint)(_3679)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_3679)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_3679)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_3671));
        _3695 = (uint)((uint)((((int)((uint)((uint)((uint)(_3687)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_3687)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_3687)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_3679));
        _3703 = (uint)((uint)((((int)((uint)((uint)((uint)(_3695)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_3695)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_3695)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_3687));
        _3711 = (uint)((uint)((((int)((uint)((uint)((uint)(_3703)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_3703)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_3703)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_3695));
        if ((_3703 & 16777215) == 0) {
          _3724 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_3711)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_3711)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_3711)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_3703))));
        } else {
          _3724 = _3703;
        }
        _3729 = (uint)(((float)((uint)((uint)(((int)((uint)((uint)(_3724)) * (uint)(-1964877855))) & 16777215)))) * 3.8141013e-06f);
        _3730 = (float)((uint)((uint)(_3580)));
        _3741 = (frac(((_3730 * 92.0f) + _742) * 0.0078125f) * 128.0f) + -64.34062f;
        _3742 = (frac(((_3730 * 71.0f) + _740) * 0.0078125f) * 128.0f) + -72.46562f;
        _3747 = frac(dot(float3((_3741 * _3741), (_3742 * _3742), (_3742 * _3741)), float3(20.390625f, 60.703125f, 2.4281209f)));
        _3763 = _3563 * _3563;
        _3764 = _3763 * 2.0f;
        _3774 = (sqrt((sqrt(1.0f / ((_3764 * _3764) + 1.0f)) + 1.0f) * 0.5f) * 0.95f) * ((((float)((uint)((uint)(reversebits(_3729) ^ ((int)((uint)(_3747 * 2.8747837e+08f))))))) * 2.3283064e-10f) + -0.5f);
        _3777 = frac((((float)((uint)((uint)(((int)((uint)(_3747 * 5.1540816e+07f))) & 65535)))) * 1.5258789e-05f) + (((float)((uint)((uint)(_3729)))) * 0.015625f)) * 6.2831855f;
        _3784 = saturate(sqrt((0.5f - _3774) / (((_3774 + 0.5f) * ((_3763 * _3763) + -1.0f)) + 1.0f)));  // [sem: expr_sat]
        _3787 = sqrt(1.0f - (_3784 * _3784));
        _3790 = cos(_3777) * _3787;
        _3791 = sin(_3777) * _3787;
        _3793 = select((_3574 >= 0.0f), 1.0f, -1.0f);
        _3796 = -0.0f - (1.0f / (_3793 + _3574));
        _3797 = _3573 * _3796;
        _3798 = _3797 * _3572;
        _3799 = _3793 * _3572;
        _3808 = mad(_3784, _3572, mad(_3791, _3798, ((((_3799 * _3572) * _3796) + 1.0f) * _3790)));
        _3812 = mad(_3784, _3573, mad(_3791, (_3793 + (_3797 * _3573)), ((_3790 * _3793) * _3798)));
        _3816 = mad(_3784, _3574, mad(_3791, (-0.0f - _3573), (-0.0f - (_3799 * _3790))));
        _3818 = rsqrt(dot(float3(_3565, _3566, _3567), float3(_3565, _3566, _3567)));  // [sem: invLength]
        _3819 = _3818 * _3565;
        _3820 = _3818 * _3566;
        _3821 = _3818 * _3567;
        _3826 = dot(float3((-0.0f - _3819), (-0.0f - _3820), (-0.0f - _3821)), float3(_3808, _3812, _3816)) * 2.0f;
        _3830 = (_3826 * _3808) + _3819;
        _3831 = (_3826 * _3812) + _3820;
        _3832 = (_3826 * _3816) + _3821;
        bool __defer_3723_4246 = false;
        if (_3563 < 0.3f) {
          _3837 = (float)((uint)((uint)(((int)((uint)((uint)(_3580)) * (uint)(71))) & 255)));
          _3850 = _temporalReprojectionParams.y;
          _3852 = (_3850 * min(0.05f, ((_3571 * 0.005f) + 0.04f))) + frac(frac(dot(float2(((_3837 * 32.665f) + _742), ((_3837 * 11.815f) + _740)), float2(0.06711056f, 0.00583715f))) * 52.982918f);
          _3854 = _viewRelative[2].x;
          _3856 = _viewRelative[2].y;
          _3858 = _viewRelative[2].z;
          _3860 = _viewRelative[2].w;
          _3864 = mad(_3858, _3567, mad(_3856, _3566, (_3854 * _3565))) + _3860;
          _3867 = mad(_3858, _3832, mad(_3856, _3831, (_3854 * _3830)));
          _3873 = select((((_3867 * 10000.0f) + _3864) < _3408), ((_3408 - _3864) / _3867), 10000.0f);
          _3875 = _viewProjRelative[0].x;
          _3876 = _viewProjRelative[1].x;
          _3877 = _viewProjRelative[2].x;
          _3878 = _viewProjRelative[3].x;
          _3880 = _viewProjRelative[0].y;
          _3881 = _viewProjRelative[1].y;
          _3882 = _viewProjRelative[2].y;
          _3883 = _viewProjRelative[3].y;
          _3885 = _viewProjRelative[0].z;
          _3886 = _viewProjRelative[1].z;
          _3887 = _viewProjRelative[2].z;
          _3888 = _viewProjRelative[3].z;
          _3890 = _viewProjRelative[0].w;
          _3891 = _viewProjRelative[1].w;
          _3892 = _viewProjRelative[2].w;
          _3893 = _viewProjRelative[3].w;
          _3905 = mad(_3887, _3567, mad(_3882, _3566, (_3877 * _3565))) + _3892;
          _3909 = mad(_3888, _3567, mad(_3883, _3566, (_3878 * _3565))) + _3893;
          _3913 = (_3873 * _3830) + _3565;
          _3914 = (_3873 * _3831) + _3566;
          _3915 = (_3873 * _3832) + _3567;
          _3931 = mad(_3888, _3915, mad(_3883, _3914, (_3878 * _3913))) + _3893;
          _3932 = (mad(_3885, _3567, mad(_3880, _3566, (_3875 * _3565))) + _3890) / _3909;
          _3933 = (mad(_3886, _3567, mad(_3881, _3566, (_3876 * _3565))) + _3891) / _3909;
          _3934 = _3905 / _3909;
          _3938 = ((mad(_3885, _3915, mad(_3880, _3914, (_3875 * _3913))) + _3890) / _3931) - _3932;
          _3939 = ((mad(_3886, _3915, mad(_3881, _3914, (_3876 * _3913))) + _3891) / _3931) - _3933;
          _3951 = max(0.083333336f, (1.0f / min(1.0f, (max(((_3073 * 0.5f) * abs(_3938)), ((_3074 * 0.5f) * abs(_3939))) * 0.083333336f))));
          _3952 = _3951 * (((mad(_3887, _3915, mad(_3882, _3914, (_3877 * _3913))) + _3892) / _3931) - _3934);
          _3958 = _proj[2].z;
          _3959 = _proj[3].z;
          _3968 = max(abs(_3952), (_3934 - ((mad(_3958, _3571, 0.0f) + _3905) / (mad(_3959, _3571, 0.0f) + _3909)))) * 0.083333336f;
          _3970 = (_3938 * 0.041666668f) * _3951;
          _3972 = (_3939 * -0.041666668f) * _3951;
          _3973 = _3952 * 0.083333336f;
          _3980 = max(_3852, (1.0f / max((abs(_3970) * _3073), (abs(_3972) * _3074))));
          _3987 = 0.5f / _3073;
          _3989 = 0;
          _3990 = 0.0f;
          _3991 = _3852;
          _3992 = (((_3932 * 0.5f) + 0.5f) + (_3980 * _3970));
          _3993 = ((0.5f - (_3933 * 0.5f)) + (_3980 * _3972));
          _3994 = ((_3980 * _3973) + _3934);
          _3995 = 0.0f;
          int __loop_exit_3988 = -1;
          while(true) {
            _3996 = 1.0f - _3987;
            _4004 = __3__36__0__0__g_depthOpaque.Load(int3(((int)(min(max(_3992, _3987), _3996) * _3073)), ((int)(_3993 * _3074)), 0));
            _4008 = ((float)((uint)((uint)(_4004.x & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_depthOpaque_load_derived]
            _4010 = _3994 - _4008;
            _4012 = _nearFarProj.x;
            _4017 = (_4012 / max(1e-07f, _4008)) - (_4012 / max(1e-07f, _3994));
            bool __branch_chain_3988;
            if (!(abs(_4010 + _3968) < _3968)) {
              _4026 = 0;
              __branch_chain_3988 = true;
            } else {
              _4023 = (_4017 > (_3571 * -0.5f));
              _4024 = (int)(uint)(_4023);
              if (!_4023) {
                _4026 = _4024;
                __branch_chain_3988 = true;
              } else {
                _4044 = _3990;
                _4045 = _4024;
                __branch_chain_3988 = false;
              }
            }
            if (__branch_chain_3988) {
              if (and((_3990 == 0.0f), (_4010 < 0.0f))) {
                _4044 = (-0.0f - _4017);
                _4045 = _4026;
              } else {
                if (_3990 > 0.0f) {
                  _4036 = _3873 * 0.125f;
                  if (or((_3990 < _4036), (_4010 > 0.0f))) {
                    _4044 = 0.0f;
                    _4045 = ((int)(uint)((int)((_3990 - _4036) < 0.0f)));
                  } else {
                    _4044 = _3990;
                    _4045 = _4026;
                  }
                } else {
                  _4044 = _3990;
                  _4045 = _4026;
                }
              }
            }
            if (and(((_4004.x & 2130706432) != 0), (_4045 != 0))) {
              __loop_exit_3988 = 0;
              break;
            } else {
              _4135 = ((uint)_3989 < (uint)11);
              _4140 = select(_4135, (_3991 + 1.0f), _3991);
              _4141 = select(_4135, (_3992 + _3970), _3992);
              _4142 = select(_4135, (_3993 + _3972), _3993);
              _4143 = select(_4135, (_3994 + _3973), _3994);
              _4144 = select(_4135, _4008, _3995);
              _4145 = (int)(_3989) + (int)(1);
              if ((uint)_4145 < (uint)12) {
                _3989 = _4145;
                _3990 = _4044;
                _3991 = _4140;
                _3992 = _4141;
                _3993 = _4142;
                _3994 = _4143;
                _3995 = _4144;
                continue;
              } else {
                _4157 = 0.0f;
                _4158 = 0.0f;
                _4159 = -1.0f;
                _4160 = _4144;
              }
            }
            __loop_exit_3988 = 1;
            break;
            break;
          }
          if (__loop_exit_3988 == 0) {
            _4050 = (_3989 == 0);
            if (!_4050) {
              _4052 = _3992 - _3970;
              _4053 = _3993 - _3972;
              _4054 = _3994 - _3973;
              _4061 = (_3952 * 0.041666668f) + _4054;
              _4073 = ((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(((int)(min(max(((_3970 * 0.5f) + _4052), _3987), _3996) * _3073)), ((int)(((_3972 * 0.5f) + _4053) * _3074)), 0)))).x) & 16777215)))) * 5.960465e-08f;
              _4074 = _4061 - _4073;
              if (!(abs(_4074 + _3968) < _3968) || !((((_nearFarProj.x) / max(1e-07f, _4073)) - ((_nearFarProj.x) / max(1e-07f, _4061))) > (_3571 * -0.2f))) {
                _4090 = 0.5f;
                _4091 = 1.0f;
                _4092 = _4010;
                _4093 = _4008;
              } else {
                _4090 = 0.0f;
                _4091 = 0.5f;
                _4092 = _4074;
                _4093 = _4073;
              }
              _4095 = (_4091 + _4090) * 0.5f;
              _4101 = (_4095 * _3973) + _4054;
              _4113 = ((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(((int)(min(max(((_4095 * _3970) + _4052), _3987), _3996) * _3073)), ((int)(((_4095 * _3972) + _4053) * _3074)), 0)))).x) & 16777215)))) * 5.960465e-08f;
              _4114 = _4101 - _4113;
              if (!(abs(_4114 + _3968) < _3968) || !((((_nearFarProj.x) / max(1e-07f, _4113)) - ((_nearFarProj.x) / max(1e-07f, _4101))) > (_3571 * -0.2f))) {
                _4530 = _4091;
                _4531 = _4092;
                _4532 = _4093;
              } else {
                _4530 = _4095;
                _4531 = _4114;
                _4532 = _4113;
              }
              _4533 = _4530 * _3970;
              _4534 = _4530 * _3972;
              _4535 = _4530 * _3973;
              _4536 = _4533 + _4052;
              _4537 = _4534 + _4053;
              _4538 = _4535 + _4054;
              _4119 = _4531;
              _4120 = _4532;
              _4121 = _4536;
              _4122 = _4537;
              _4123 = _4538;
              _4124 = _4533;
              _4125 = _4534;
              _4126 = _4535;
            } else {
              _4119 = _4010;
              _4120 = _4008;
              _4121 = _3992;
              _4122 = _3993;
              _4123 = _3994;
              _4124 = _3970;
              _4125 = _3972;
              _4126 = _3973;
            }
            _4127 = _3995 - _4120;
            if (!_4050) {
              _4148 = (saturate(_4127 / (_4127 - _4119)) - min(_3991, 1.0f));
            } else {
              _4148 = 0.0f;
            }
            _4157 = ((_4148 * _4124) + _4121);
            _4158 = ((_4148 * _4125) + _4122);
            _4159 = ((_4148 * _4126) + _4123);
            _4160 = _3995;
          }
          if (_4159 < 0.0f) {
            _4166 = (_3830 * 100000.0f) + _3565;
            _4167 = (_3831 * 100000.0f) + _3566;
            _4168 = (_3832 * 100000.0f) + _3567;
            _4180 = mad(_3888, _4168, mad(_3883, _4167, (_3878 * _4166))) + _3893;
            _4181 = (mad(_3885, _4168, mad(_3880, _4167, (_3875 * _4166))) + _3890) / _4180;
            _4182 = (mad(_3886, _4168, mad(_3881, _4167, (_3876 * _4166))) + _3891) / _4180;
            _4185 = (_4181 * 0.5f) + 0.5f;
            _4186 = 0.5f - (_4182 * 0.5f);
            _4197 = abs(((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(((int)(_4185 * _3073)), ((int)(_4186 * _3074)), 0)))).x) & 16777215)))) * 5.960465e-08f);
            if (or((_4197 < 1e-07f), (_4197 == 1.0f))) {
              _4213 = and(and((_4181 > -1.0f), (_4181 < 1.0f)), and((_4182 > -1.0f), (_4182 < 1.0f)));
              _4218 = select(_4213, _4185, _4157);
              _4219 = select(_4213, _4186, _4158);
              _4220 = select(_4213, ((mad(_3887, _4168, mad(_3882, _4167, (_3877 * _4166))) + _3892) / _4180), _4159);
            } else {
              _4218 = _4157;
              _4219 = _4158;
              _4220 = _4159;
            }
          } else {
            _4218 = _4157;
            _4219 = _4158;
            _4220 = _4159;
          }
          if (!(_4220 > 0.0f) || ((_4220 > 0.0f) && (!(and(and((_4218 >= 0.0f), (_4218 <= 1.0f)), and((_4219 >= 0.0f), (_4219 <= 1.0f)))))) || (((_4220 > 0.0f) && (and(and((_4218 >= 0.0f), (_4218 <= 1.0f)), and((_4219 >= 0.0f), (_4219 <= 1.0f))))) && (!(abs(((_nearFarProj.x) / max(1e-07f, _4220)) - ((_nearFarProj.x) / max(1e-07f, _4160))) < (_3571 * 0.2f))))) {
            __defer_3723_4246 = true;
          } else {
            _4242 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_4218, _4219), 0.0f);
            _4359 = _4242.x;
            _4360 = _4242.y;
            _4361 = _4242.z;
          }
        } else {
          __defer_3723_4246 = true;
        }
        if (__defer_3723_4246) {
          if (_3460) {
            _4250 = __3__36__0__0__g_environmentColor.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(_3830, _3831, _3832), 0.0f);
            _4255 = 0;
            while(true) {
              _4257 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4255) + (int)(20)))];
              _4258 = _4257.x;
              _4259 = _4257.y;
              _4260 = _4257.z;
              _4261 = _4257.w;
              _4275 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
              _4276 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
              _4277 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
              _4285 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4255) + (int)(36)))];
              _4286 = _4285.x;
              _4287 = _4285.y;
              _4288 = _4285.z;
              _4295 = (int)(floor(((_4275 + _3565) * _4261) + _4286));
              _4296 = (int)(floor(((_4276 + _3566) * _4261) + _4287));
              _4297 = (int)(floor(((_4277 + _3567) * _4261) + _4288));
              if (!and(and(and(((int)_4295 >= (int)((int)(_4258 + -63.0f))), ((int)_4295 < (int)((int)(_4258 + 63.0f)))), and(((int)_4296 >= (int)((int)(_4259 + -31.0f))), ((int)_4296 < (int)((int)(_4259 + 31.0f))))), and(((int)_4297 >= (int)((int)(_4260 + -63.0f))), ((int)_4297 < (int)((int)(_4260 + 63.0f)))))) {
                _4310 = (int)(_4255) + (int)(1);
                if ((uint)_4310 < (uint)8) {
                  _4255 = _4310;
                  continue;
                } else {
                  _4313 = -10000;
                }
              } else {
                _4313 = _4255;
              }
              break;
              break;
            }
            if (!((uint)_4313 > (uint)3)) {
              _4317 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.x;
              _4318 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.y;
              _4319 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.z;
              _4324 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x;
              _4325 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y;
              _4326 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z;
              _4333 = 1.0f / ((float)((uint)((uint)(1) << (_4313 & 31))));
              _4337 = frac(((_4319 * _3567) + _4326) * _4333);
              _4354 = saturate(1.0f - ((__3__36__0__1__g_skyVisibilityVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3((((_4317 * _3565) + _4324) * _4333), (((_4318 * _3566) + _4325) * _4333), (((((float)((uint)((uint)((uint)(_4313)) * (uint)(66)))) + 1.0f) + ((select((_4337 < 0.0f), 1.0f, 0.0f) + _4337) * 64.0f)) * 0.003787879f)), 0.0f)).x));
            } else {
              _4354 = 1.0f;  // [sem: expr_sat]
            }
            _4359 = (_4354 * _4250.x);
            _4360 = (_4354 * _4250.y);
            _4361 = (_4354 * _4250.z);
          } else {
            _4359 = 0.0f;
            _4360 = 0.0f;
            _4361 = 0.0f;
          }
        }
        _4366 = 0.7f / min(max(max(max(_3455, _3456), _3457), 0.01f), 0.7f);
        _4384 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, saturate(dot(float3(_3830, _3831, _3832), float3(_3572, _3573, _3574)))), (1.0f - _3563)), 0.0f);
        _4400 = _3564;
        _4401 = _3568;
        _4402 = _3569;
        _4403 = _3570;
        _4404 = ((((_4384.x * ((((_4366 * _3455) + -0.04f) * _3429) + 0.04f)) + _4384.y) * _4359) + _3404);
        _4405 = ((((_4384.x * ((((_4366 * _3456) + -0.04f) * _3429) + 0.04f)) + _4384.y) * _4360) + _3405);
        _4406 = ((((_4384.x * ((((_4366 * _3457) + -0.04f) * _3429) + 0.04f)) + _4384.y) * _4361) + _3406);
        _4407 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
        _4408 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
        _4409 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      } else {
        _4400 = _3564;
        _4401 = _3568;
        _4402 = _3569;
        _4403 = _3570;
        _4404 = _3404;
        _4405 = _3405;
        _4406 = _3406;
        _4407 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
        _4408 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
        _4409 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      }
    } else {
      _4400 = _630;
      _4401 = _3012.x;
      _4402 = _3012.y;
      _4403 = _3012.z;
      _4404 = 0.0f;
      _4405 = 0.0f;
      _4406 = 0.0f;
      _4407 = _116.x;  // [sem: _3__36__0__0__g_character_load_derived]
      _4408 = _116.y;  // [sem: _3__36__0__0__g_character_load_derived]
      _4409 = _116.z;  // [sem: _3__36__0__0__g_character_load_derived]
    }
    _4411 = __3__36__0__0__g_texFroxelLight.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_3091, _3092, _3071), 0.0f);
    _4415 = 1.0f - _263;
    _4429 = __3__36__0__0__g_sceneSpecular.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y), 0.0f);
    [branch]
    if (_578) {
      __3__38__0__1__g_depthOpaqueTintColorRefractedUAV[int2(_59, _60)] = int2(((int)min((uint)(16777215), (uint)(((int)((uint)((_4400 * 1.6777215e+07f) + 0.499999f)))))), ((int)((int)((int)(((int)((uint)((uint)(saturate(sqrt(saturate(_2098))) * 255.0f)) << 8)) & 65280) | (int)(((int)((uint)((uint)(saturate(sqrt(saturate(_2097))) * 255.0f)) << 16)) & 16711680)) | (int)(((int)((uint)(saturate(sqrt(saturate(_2099))) * 255.0f))) & 255)) | (int)((int)((uint)((uint)(saturate(select(_3303, 1.0f, 0.0f)) * 255.0f)) << 24))));
    }
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The direct beam's transmittance is converted to working space earlier in this shader, and the lit refraction result carrying it is converted a second time here; because the matrix rows sum to one that second pass only desaturates. On uses the single conversion, so low-sun light keeps the colour of the sky it arrives through, while every other term of the output is unchanged. Off is the exact vanilla double conversion. The gate is on the whole assignment because the in-scattering terms and the froxel term are summed in a single interleaved expression, so the second matrix application is not a separable sub-expression.
    _4514 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (((((((((min(60000.0f, _3004) * _4415) + _2378) + _3324) + 0.0f) + 0.0f) + ((_2097 * _318) * (((((_4404 + _4401) * _3307) + _3304) * _3302) + _3299))) + select(_249, ((_4407 * 4.0f) * _4411.x), 0.0f)) + (_4429.x * _319))) : (((((((((min(60000.0f, _3004) * _4415) + _2378) + (_3324 * 0.61312f)) + (_3325 * 0.33951f)) + (_3326 * 0.04737f)) + ((_2097 * _318) * (((((_4404 + _4401) * _3307) + _3304) * _3302) + _3299))) + select(_249, ((_4407 * 4.0f) * _4411.x), 0.0f)) + (_4429.x * _319)));
    _4515 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (((((((((min(60000.0f, _3005) * _4415) + _2379) + 0.0f) + _3325) + 0.0f) + ((_2098 * _318) * (((((_4405 + _4402) * _3308) + _3305) * _3302) + _3300))) + select(_249, ((_4408 * 4.0f) * _4411.y), 0.0f)) + (_4429.y * _319))) : (((((((((min(60000.0f, _3005) * _4415) + _2379) + (_3324 * 0.0702f)) + (_3325 * 0.91636f)) + (_3326 * 0.01345f)) + ((_2098 * _318) * (((((_4405 + _4402) * _3308) + _3305) * _3302) + _3300))) + select(_249, ((_4408 * 4.0f) * _4411.y), 0.0f)) + (_4429.y * _319)));
    _4516 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (((((((((min(60000.0f, _3006) * _4415) + _2380) + 0.0f) + 0.0f) + _3326) + ((_2099 * _318) * (((((_4406 + _4403) * _3309) + _3306) * _3302) + _3301))) + select(_249, ((_4409 * 4.0f) * _4411.z), 0.0f)) + (_4429.z * _319))) : (((((((((min(60000.0f, _3006) * _4415) + _2380) + (_3324 * 0.02062f)) + (_3325 * 0.10958f)) + (_3326 * 0.8698f)) + ((_2099 * _318) * (((((_4406 + _4403) * _3309) + _3306) * _3302) + _3301))) + select(_249, ((_4409 * 4.0f) * _4411.z), 0.0f)) + (_4429.z * _319)));
    // RenoDX: <<< [Patch: DirectLightMatrixFix]
    _4517 = 1.0f;  // [sem: _3__36__0__0__g_sceneColor_sampleLod_derived]
  }
  SV_Target.x = _4514;
  SV_Target.y = _4515;
  SV_Target.z = _4516;
  SV_Target.w = _4517;
  return SV_Target;
}
