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


Texture2D<float> __3__36__0__0__g_lightProfile : register(t74, space36);

Texture2D<float2> __3__36__0__0__g_texNetDensity : register(t63, space36);

Texture3D<float> __3__36__0__0__g_texCloudVolumeShadow : register(t97, space36);

Texture2D<float4> __3__36__0__0__g_texSkyInscatter : register(t44, space36);

Texture2D<float4> __3__36__0__0__g_texSkyExtinction : register(t64, space36);

Texture2D<float4> __3__36__0__0__g_terrainShadowDepth : register(t69, space36);

Texture2DArray<float4> __3__36__0__0__g_dynamicShadowDepthArray : register(t110, space36);

Texture2DArray<float4> __3__36__0__0__g_shadowDepthArray : register(t113, space36);

Texture3D<float4> __3__36__0__1__g_indirectCacheVoxelsTexturesLikeUav : register(t100, space36);

Texture3D<float4> __3__36__0__1__g_indirectCacheChromaVoxelsTexturesLikeUav : register(t101, space36);

Texture3D<float> __3__36__0__1__g_skyVisibilityVoxelsTexturesLikeUav : register(t104, space36);

Texture2D<uint2> __3__36__0__0__g_manyLightsHitData : register(t52, space36);

TextureCube<float4> __3__36__0__0__g_environmentColor : register(t106, space36);

Texture2D<float2> __3__36__0__0__g_iblBrdfLookup : register(t53, space36);

ByteAddressBuffer __3__37__0__0__g_structureCounterBuffer : register(t20, space37);

StructuredBuffer<ManyLightsData> __3__37__0__0__g_manyLightsDataBuffer : register(t1, space37);

Texture3D<float4> __3__36__0__0__g_texFroxelLight : register(t95, space36);

Texture3D<float4> __3__36__0__0__g_texFroxel : register(t96, space36);

Texture2D<uint> __3__36__0__0__g_depthOpaque : register(t22, space36);

Texture2D<uint4> __3__36__0__0__g_baseColor : register(t23, space36);

Texture2D<float4> __3__36__0__0__g_normal : register(t24, space36);

Texture2D<float4> __3__36__0__0__g_character : register(t25, space36);

Texture2D<float4> __3__36__0__0__g_extinction : register(t26, space36);

Texture2D<float> __3__36__0__0__g_depthTranslucent : register(t28, space36);

Texture2D<uint2> __3__36__0__0__g_stencilTranslucent : register(t29, space36);

Texture2D<uint> __3__36__0__0__g_sceneNormal : register(t31, space36);

Texture2D<uint2> __3__36__0__0__g_waterNormalDepth : register(t32, space36);

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t33, space36);

Texture2D<float4> __3__36__0__0__g_sceneSpecular : register(t34, space36);

Texture2D<float> __3__36__0__0__g_depthHalf : register(t39, space36);

RWTexture2D<uint2> __3__38__0__1__g_depthOpaqueTintColorRefractedUAV : register(u0, space38);

RWTexture2D<float3> __3__38__0__1__g_glareSourceSpecularUAV : register(u4, space38);

cbuffer __3__35__0__0__SceneConstantBuffer : register(b15, space35) {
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

cbuffer __3__35__0__0__ShadowConstantBuffer : register(b16, space35) {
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

cbuffer __3__35__0__0__ExposureConstantBuffer : register(b33, space35) {
  float4 _exposure0 : packoffset(c000.x);
  float4 _exposure1 : packoffset(c001.x);
  float4 _exposure2 : packoffset(c002.x);
  float4 _exposure3 : packoffset(c003.x);
  float4 _exposure4 : packoffset(c004.x);
};

cbuffer __3__35__0__0__AtmosphereConstantBuffer : register(b24, space35) {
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

cbuffer __3__35__0__0__PrecomputedAmbientConstantBuffer : register(b25, space35) {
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

cbuffer __3__35__0__0__VoxelGlobalIlluminationConstantBuffer : register(b32, space35) {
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
  uint _58;
  uint _59;
  float _61;
  float _64;
  float _66;
  float _67;
  float _69;
  float _70;
  float _71;
  float _72;
  float _74;
  float _75;
  float _76;
  float _77;
  float _79;
  float _80;
  float _81;
  float _82;
  float _84;
  float _85;
  float _86;
  float _87;
  float _103;
  float _104;
  float _105;
  float _106;
  float _108;
  float _109;
  float _110;
  float _111;
  float _112;
  float _113;
  float4 _115;
  uint2 _121;
  int _123;
  float _234;
  float _235;
  float _236;
  float _237;
  float _241;
  float _242;
  float _243;
  float _244;
  float _245;
  float _259;
  float _262;
  bool _263;
  float _307;
  float _317;
  float _318;
  float _414;
  float _415;
  float _416;
  float _417;
  float _418;
  float _419;
  float _441;
  float _442;
  float _443;
  float _534;
  float _535;
  int _593;
  int _594;
  int _595;
  float _626;
  float _627;
  float _628;
  float _629;
  float _630;
  float _631;
  int _883;
  float _919;
  float _920;
  float _921;
  float _922;
  int _923;
  int _962;
  float _998;
  float _999;
  float _1000;
  float _1001;
  int _1002;
  int _1003;
  int _1004;
  int _1056;
  float _1093;
  float _1094;
  float _1095;
  float _1096;
  int _1097;
  int _1098;
  int _1144;
  float _1175;
  float _1176;
  float _1177;
  float _1178;
  int _1179;
  int _1180;
  float _1199;
  float _1271;
  float _1287;
  float _1288;
  float _1289;
  float _1311;
  float _1343;
  float _1367;
  float _1425;
  float _1525;
  float _1526;
  float _1527;
  int _1570;
  int _1628;
  int _1707;
  int _1765;
  int _1767;
  int _1825;
  int _1883;
  float _1931;
  float _1932;
  float _1933;
  float _1934;
  float _1946;
  float _1947;
  float _1948;
  float _1949;
  float _2052;
  float _2063;
  float _2374;
  float _2375;
  float _2376;
  float _2551;
  float _2605;
  float _2697;
  float _2698;
  float _2699;
  float _2743;
  float _2744;
  float _2745;
  float _2756;
  float _2757;
  float _2758;
  float _2799;
  float _2821;
  float _2874;
  float _2875;
  float _2876;
  bool _2885;
  float _2886;
  float _2887;
  float _2888;
  float _2889;
  float _2919;
  float _2920;
  float _2921;
  int _2922;
  int _2923;
  int _2924;
  float _3016;
  float _3017;
  float _3051;
  float _3052;
  float _3053;
  float _3054;
  bool _3055;
  float _3056;
  float _3057;
  float _3058;
  float _3059;
  float _3060;
  float _3061;
  float _3076;
  float _3077;
  float _3078;
  float _3156;
  float _3157;
  float _3158;
  float _3315;
  float _3316;
  float _3317;
  float _3318;
  float _3319;
  float _3320;
  float _3321;
  float _3322;
  float _3323;
  float _3324;
  float _3325;
  float _3326;
  int _3476;
  int _3741;
  float _3742;
  float _3743;
  float _3744;
  float _3745;
  float _3746;
  float _3747;
  int _3778;
  float _3796;
  int _3797;
  float _3842;
  float _3843;
  float _3844;
  float _3845;
  float _3871;
  float _3872;
  float _3873;
  float _3874;
  float _3875;
  float _3876;
  float _3877;
  float _3878;
  float _3900;
  float _3909;
  float _3910;
  float _3911;
  float _3912;
  float _3970;
  float _3971;
  float _3972;
  int _4007;
  int _4065;
  float _4106;
  float _4111;
  float _4112;
  float _4113;
  float _4152;
  float _4153;
  float _4154;
  float _4155;
  float _4156;
  float _4157;
  float _4158;
  float _4159;
  float _4160;
  float _4161;
  float _4266;
  float _4267;
  float _4268;
  float _4269;
  float _4282;
  float _4283;
  float _4284;
  float4 _128;
  uint4 _135;
  float4 _138;
  float _144;
  float _145;
  bool _149;
  float _159;
  float _160;
  float _161;
  float _163;
  float _164;
  float _165;
  float _166;
  float _179;
  float _180;
  float _183;
  float _184;
  float _188;
  float _190;
  float _191;
  float _192;
  float _193;
  float _195;
  float _198;
  float _200;
  float _212;
  float _216;
  float _220;
  float _222;
  float _228;
  float _229;
  float _230;
  float _231;
  bool _247;
  bool _248;
  float _249;
  float _272;
  float _273;
  float _274;
  float _275;
  float _276;
  float _277;
  float _279;
  float _280;
  float _282;
  float _283;
  float _287;
  float _291;
  float _292;
  float _293;
  float _296;
  float _297;
  float _298;
  float _301;
  float _308;
  int _321;
  int _322;
  float _327;
  float _328;
  float _338;
  float _339;
  float _349;
  float _350;
  float _352;
  float _353;
  float _354;
  float _355;
  float _357;
  float _358;
  float _359;
  float _360;
  float _362;
  float _363;
  float _364;
  float _365;
  float _367;
  float _368;
  float _369;
  float _370;
  float _386;
  float _387;
  float _388;
  float _389;
  float _391;
  float _392;
  float _393;
  float _394;
  float _395;
  float _401;
  float _402;
  float _403;
  float _404;
  float _405;
  float _420;
  float _425;
  float _433;
  float _450;
  float _458;
  float _462;
  float _463;
  float _464;
  float _466;
  float _467;
  float _468;
  float _470;
  float _471;
  float _472;
  float _474;
  float _475;
  float _476;
  float _478;
  float _479;
  float _480;
  float _492;
  float _501;
  float _504;
  float _506;
  float _528;
  float _540;
  float _544;
  float _545;
  float _546;
  int _549;
  int _550;
  float _555;
  float _556;
  uint _569;
  bool _576;
  uint2 _585;
  float _598;
  float _600;
  float _602;
  float _603;
  float _619;
  float4 _642;
  float _647;
  float _660;
  float _661;
  float _662;
  float _663;
  float _664;
  float _665;
  float _678;
  float _679;
  float _680;
  float _693;
  float _694;
  float _695;
  float _697;
  float _698;
  float _699;
  float _700;
  float _701;
  float _702;
  float _703;
  float _705;
  float _706;
  float _707;
  float _709;
  float _710;
  float _711;
  float _713;
  float _714;
  float _715;
  float _717;
  float _718;
  float _719;
  float _721;
  float _722;
  float _723;
  float _735;
  int _737;
  float _738;
  float _740;
  uint _750;
  uint _758;
  uint _766;
  uint _774;
  uint _782;
  uint _790;
  uint _798;
  uint _806;
  uint _814;
  uint _822;
  uint _830;
  uint _838;
  uint _846;
  uint _854;
  uint _862;
  uint _870;
  bool _872;
  float _898;
  float _899;
  float _900;
  float _901;
  bool _912;
  float _925;
  float _926;
  float _927;
  float _929;
  float _930;
  float _931;
  float _933;
  float _934;
  float _935;
  float _937;
  float _938;
  float _939;
  float _951;
  float _977;
  float _978;
  bool _989;
  bool _1005;
  float _1008;
  float _1009;
  float _1010;
  float _1012;
  float _1013;
  float _1014;
  float _1015;
  float _1016;
  float _1017;
  float _1019;
  float _1020;
  float _1021;
  float _1023;
  float _1024;
  float _1025;
  float _1027;
  float _1028;
  float _1029;
  float _1031;
  float _1032;
  float _1033;
  float _1045;
  float _1057;
  float _1058;
  float _1065;
  float _1067;
  float _1071;
  float _1072;
  float _1073;
  float _1074;
  bool _1085;
  float _1100;
  float _1101;
  float _1102;
  float _1103;
  float _1104;
  float _1105;
  float _1107;
  float _1108;
  float _1109;
  float _1111;
  float _1112;
  float _1113;
  float _1115;
  float _1116;
  float _1117;
  float _1119;
  float _1120;
  float _1121;
  float _1133;
  float _1155;
  float _1156;
  bool _1167;
  float _1183;
  float _1184;
  float _1201;
  float _1202;
  float _1203;
  float _1205;
  float _1206;
  float _1207;
  float _1209;
  float _1210;
  float _1211;
  float _1213;
  float _1214;
  float _1215;
  float _1219;
  float _1223;
  float _1227;
  float _1242;
  float4 _1246;
  float _1251;
  float _1256;
  float _1258;
  float _1265;
  float _1274;
  bool _1275;
  float _1278;
  float _1281;
  float _1282;
  float _1284;
  float _1285;
  float _1292;
  float _1296;
  float _1298;
  float _1302;
  float _1303;
  float _1306;
  float _1313;
  float _1318;
  float _1320;
  float _1328;
  float _1330;
  float _1334;
  float _1335;
  float _1338;
  float _1345;
  float _1350;
  float _1352;
  float _1358;
  float _1359;
  float _1360;
  float _1361;
  float _1369;
  float _1370;
  float _1376;
  float _1381;
  float _1383;
  float _1387;
  float _1395;
  float _1402;
  float2 _1430;
  int _1434;
  float _1447;
  float _1448;
  float _1452;
  float _1454;
  float _1470;
  float _1471;
  float _1472;
  float _1491;
  float _1493;
  float _1498;
  float _1506;
  float _1510;
  float _1513;
  float _1519;
  float _1540;
  float _1541;
  float _1549;
  float _1551;
  float _1558;
  float _1560;
  float _1562;
  float _1564;
  float _1566;
  float _1568;
  float4 _1572;
  float _1573;
  float _1574;
  float _1575;
  float _1576;
  float _1590;
  float _1591;
  float _1592;
  float4 _1600;
  float _1601;
  float _1602;
  float _1603;
  int _1610;
  int _1611;
  int _1612;
  int _1625;
  float _1632;
  float _1633;
  float _1634;
  float _1639;
  float _1640;
  float _1641;
  float _1642;
  float _1643;
  float _1644;
  float _1648;
  float _1649;
  float _1650;
  float _1652;
  float _1661;
  float4 _1664;
  float4 _1670;
  float _1686;
  float _1689;
  float _1691;
  float _1692;
  float _1693;
  int _1703;
  float4 _1709;
  float _1710;
  float _1711;
  float _1712;
  float _1713;
  float _1727;
  float _1728;
  float _1729;
  float4 _1737;
  float _1738;
  float _1739;
  float _1740;
  int _1747;
  int _1748;
  int _1749;
  int _1762;
  float _1773;
  float _1774;
  float _1775;
  float _1777;
  float _1786;
  float4 _1787;
  float4 _1792;
  float _1808;
  float _1811;
  float _1813;
  float _1814;
  float _1815;
  float4 _1827;
  float _1828;
  float _1829;
  float _1830;
  float _1831;
  float _1845;
  float _1846;
  float _1847;
  float4 _1855;
  float _1856;
  float _1857;
  float _1858;
  int _1865;
  int _1866;
  int _1867;
  int _1880;
  float _1887;
  float _1888;
  float _1889;
  float _1891;
  float _1900;
  float4 _1901;
  float4 _1906;
  float _1922;
  float _1925;
  float _1935;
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
  float _1964;
  float _1966;
  float _1967;
  float _1968;
  float _1969;
  float _1971;
  float _1972;
  float _1973;
  float _1974;
  float _1976;
  float _1977;
  float _1978;
  float _1979;
  float _1981;
  float _1982;
  float _1983;
  float _1987;
  float _1988;
  float _1989;
  float _1991;
  float _1992;
  float _1993;
  float _1996;
  float _1997;
  float _1998;
  float _2026;
  float _2027;
  float _2028;
  float _2034;
  float _2064;
  float _2074;
  float _2075;
  float _2076;
  float _2077;
  float _2091;
  float _2095;
  float _2096;
  float _2097;
  float _2107;
  float _2108;
  float _2109;
  float _2111;
  float _2112;
  float _2113;
  float _2114;
  float _2115;
  float _2116;
  float _2118;
  float _2120;
  float _2121;
  float _2134;
  float _2137;
  float _2138;
  float _2140;
  float _2148;
  float _2158;
  float _2159;
  float _2160;
  float _2186;
  float _2195;
  float _2208;
  float _2209;
  float _2210;
  float _2212;
  float _2216;
  float _2217;
  float _2218;
  float _2219;
  float _2220;
  float _2221;
  bool _2223;
  float _2227;
  float _2228;
  float _2229;
  bool _2230;
  float _2234;
  float _2235;
  float _2236;
  float _2237;
  float _2238;
  float _2239;
  float _2240;
  float _2244;
  bool _2245;
  float _2246;
  float _2247;
  float _2248;
  float _2251;
  float _2258;
  float _2259;
  float _2260;
  float _2263;
  float _2267;
  bool _2268;
  float _2271;
  float _2278;
  float _2279;
  float _2280;
  float _2283;
  float _2284;
  float _2285;
  float _2286;
  float _2287;
  float _2288;
  float _2289;
  float _2290;
  float _2293;
  float _2296;
  float _2299;
  float _2302;
  float _2312;
  float _2316;
  float _2322;
  float _2325;
  float _2328;
  float _2330;
  float _2335;
  float _2338;
  float _2345;
  float _2350;
  float _2355;
  float _2369;
  float _2377;
  float _2378;
  float _2379;
  float _2380;
  float _2381;
  float _2382;
  float _2386;
  float _2387;
  float _2388;
  float _2392;
  float _2393;
  float _2394;
  float _2404;
  float _2405;
  int _2407;
  int _2408;
  float _2411;
  float _2413;
  int _2417;
  int _2418;
  float _2441;
  float _2442;
  float _2443;
  float _2449;
  float _2450;
  float _2451;
  float _2452;
  float _2453;
  float _2454;
  float _2457;
  float _2460;
  float _2461;
  float _2467;
  float _2468;
  float _2469;
  float _2470;
  float _2471;
  float _2472;
  int _2475;
  float _2482;
  int _2484;
  uint2 _2488;
  int _2495;
  float _2505;
  float _2506;
  float _2507;
  float _2509;
  float _2510;
  float _2511;
  float _2512;
  int _2514;
  int _2515;
  int _2517;
  int _2518;
  float _2519;
  float _2520;
  float _2521;
  float _2527;
  float _2528;
  float _2529;
  float _2530;
  float _2531;
  bool _2532;
  float _2536;
  float _2552;
  float _2553;
  float _2558;
  float _2562;
  float _2563;
  float _2564;
  float _2566;
  float _2567;
  float _2568;
  float _2569;
  float _2570;
  float _2572;
  float _2574;
  float _2579;
  float _2580;
  float _2582;
  float _2597;
  float _2623;
  float _2624;
  float _2625;
  float _2626;
  float _2631;
  float _2632;
  float _2633;
  float _2634;
  float _2636;
  float _2640;
  float _2641;
  float _2642;
  float _2644;
  float _2645;
  float _2646;
  float _2647;
  float _2657;
  float _2660;
  float _2668;
  bool _2671;
  bool _2672;
  bool _2673;
  bool _2674;
  float _2691;
  float _2700;
  float _2701;
  float _2702;
  float _2704;
  float _2705;
  float _2706;
  float _2707;
  float _2708;
  float _2709;
  float _2713;
  float _2714;
  float _2716;
  float _2728;
  float _2735;
  float4 _2764;
  float _2773;
  float _2775;
  float _2777;
  float _2778;
  float _2800;
  float _2823;
  float _2825;
  float _2826;
  float _2827;
  float _2828;
  float _2843;
  float _2844;
  float4 _2847;
  float4 _2852;
  float _2858;
  float _2862;
  float _2863;
  float _2864;
  float _2865;
  bool _2879;
  int _2904;
  int _2905;
  float _2907;
  float _2909;
  float _2910;
  float _2911;
  int _2916;
  int _2925;
  float _2928;
  float _2934;
  float _2936;
  float _2940;
  bool _2941;
  float _2942;
  float _2950;
  float _2951;
  float _2952;
  float _2954;
  bool _2955;
  int _2957;
  int _2959;
  int _2960;
  int _2979;
  uint _2984;
  int _2985;
  int _2987;
  float _2999;
  float _3002;
  float _3007;
  float _3008;
  float _3020;
  float _3021;
  float4 _3023;
  float4 _3028;
  float _3065;
  int _3093;
  int _3094;
  uint _3096;
  float _3129;
  float _3130;
  float _3131;
  float _3132;
  float _3145;
  float _3146;
  float _3147;
  float _3148;
  float _3151;
  float _3160;
  float _3162;
  uint4 _3164;
  float _3171;
  float _3174;
  float _3178;
  float _3181;
  float _3185;
  float _3189;
  float _3190;
  float _3191;
  float _3207;
  float _3208;
  float _3209;
  bool _3212;
  float _3228;
  float _3229;
  float _3230;
  float _3232;
  float _3238;
  float _3239;
  float _3240;
  float _3242;
  float _3243;
  float _3244;
  float _3245;
  float _3247;
  float _3248;
  float _3249;
  float _3250;
  float _3252;
  float _3253;
  float _3254;
  float _3255;
  float _3257;
  float _3258;
  float _3259;
  float _3260;
  float _3276;
  float _3283;
  float _3306;
  float _3307;
  float _3308;
  float _3310;
  int _3332;
  uint _3343;
  uint _3351;
  uint _3359;
  uint _3367;
  uint _3375;
  uint _3383;
  uint _3391;
  uint _3399;
  uint _3407;
  uint _3415;
  uint _3423;
  uint _3431;
  uint _3439;
  uint _3447;
  uint _3455;
  uint _3463;
  uint _3481;
  float _3482;
  float _3493;
  float _3494;
  float _3499;
  float _3515;
  float _3516;
  float _3526;
  float _3529;
  float _3536;
  float _3539;
  float _3542;
  float _3543;
  float _3545;
  float _3548;
  float _3549;
  float _3550;
  float _3551;
  float _3560;
  float _3564;
  float _3568;
  float _3570;
  float _3571;
  float _3572;
  float _3573;
  float _3578;
  float _3582;
  float _3583;
  float _3584;
  float _3589;
  float _3602;
  float _3604;
  float _3606;
  float _3608;
  float _3610;
  float _3612;
  float _3616;
  float _3619;
  float _3625;
  float _3627;
  float _3628;
  float _3629;
  float _3630;
  float _3632;
  float _3633;
  float _3634;
  float _3635;
  float _3637;
  float _3638;
  float _3639;
  float _3640;
  float _3642;
  float _3643;
  float _3644;
  float _3645;
  float _3657;
  float _3661;
  float _3665;
  float _3666;
  float _3667;
  float _3683;
  float _3684;
  float _3685;
  float _3686;
  float _3690;
  float _3691;
  float _3703;
  float _3704;
  float _3710;
  float _3711;
  float _3720;
  float _3722;
  float _3724;
  float _3725;
  float _3732;
  float _3739;
  float _3748;
  uint _3756;
  float _3760;
  float _3762;
  float _3764;
  float _3769;
  bool _3775;
  int _3776;
  float _3788;
  bool _3802;
  float _3804;
  float _3805;
  float _3806;
  float _3813;
  float _3825;
  float _3826;
  float _3832;
  float _3847;
  float _3853;
  float _3865;
  float _3866;
  float _3879;
  bool _3887;
  float _3892;
  float _3893;
  float _3894;
  float _3895;
  float _3896;
  int _3897;
  float _3918;
  float _3919;
  float _3920;
  float _3932;
  float _3933;
  float _3934;
  float _3937;
  float _3938;
  float _3949;
  bool _3965;
  float _3984;
  float4 _3994;
  float4 _4002;
  float4 _4009;
  float _4010;
  float _4011;
  float _4012;
  float _4013;
  float _4027;
  float _4028;
  float _4029;
  float4 _4037;
  float _4038;
  float _4039;
  float _4040;
  int _4047;
  int _4048;
  int _4049;
  int _4062;
  float _4069;
  float _4070;
  float _4071;
  float _4076;
  float _4077;
  float _4078;
  float _4085;
  float _4089;
  float _4118;
  float2 _4136;
  float4 _4163;
  float _4167;
  float4 _4181;
  float _4272;
  float _4285;
  float _4286;
  float _4287;
  float _4288;
  float _4289;
  float _4290;
  int __loop_jump_target = -1;
  _58 = (uint)(SV_Position.x);
  _59 = (uint)(SV_Position.y);
  _61 = __3__36__0__0__g_depthTranslucent.Load(int3(_58, _59, 0));  // [sem: _3__36__0__0__g_depthTranslucent_load]
  _64 = (TEXCOORD.x * 2.0f) + -1.0f;
  _66 = 1.0f - (TEXCOORD.y * 2.0f);
  _67 = max(1e-07f, _61.x);  // [sem: _3__36__0__0__g_depthTranslucent_load_derived]
  _69 = _invViewProjRelative[0].x;
  _70 = _invViewProjRelative[1].x;
  _71 = _invViewProjRelative[2].x;
  _72 = _invViewProjRelative[3].x;
  _74 = _invViewProjRelative[0].y;
  _75 = _invViewProjRelative[1].y;
  _76 = _invViewProjRelative[2].y;
  _77 = _invViewProjRelative[3].y;
  _79 = _invViewProjRelative[0].z;
  _80 = _invViewProjRelative[1].z;
  _81 = _invViewProjRelative[2].z;
  _82 = _invViewProjRelative[3].z;
  _84 = _invViewProjRelative[0].w;
  _85 = _invViewProjRelative[1].w;
  _86 = _invViewProjRelative[2].w;
  _87 = _invViewProjRelative[3].w;
  _103 = mad(_82, _67, mad(_77, _66, (_72 * _64))) + _87;
  _104 = (mad(_79, _67, mad(_74, _66, (_69 * _64))) + _84) / _103;
  _105 = (mad(_80, _67, mad(_75, _66, (_70 * _64))) + _85) / _103;
  _106 = (mad(_81, _67, mad(_76, _66, (_71 * _64))) + _86) / _103;
  _108 = _viewPos.x;
  _109 = _viewPos.y;
  _110 = _viewPos.z;
  _111 = _108 + _104;
  _112 = _109 + _105;
  _113 = _110 + _106;
  _115 = __3__36__0__0__g_character.Load(int3(_58, _59, 0));  // [sem: _3__36__0__0__g_character_load]
  _121 = __3__36__0__0__g_stencilTranslucent.Load(int3(_58, _59, 0));  // [sem: _3__36__0__0__g_stencilTranslucent_load]
  _123 = _121.x & 127;  // [sem: _3__36__0__0__g_stencilTranslucent_load_derived]
  if (_123 == 61) {
    // [sem: _3__36__0__0__g_sceneColor_sampleLod]
    _128 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticPointMirror, float2(TEXCOORD.x, TEXCOORD.y), 0.0f);
    _4266 = _128.x;
    _4267 = _128.y;
    _4268 = _128.z;
    _4269 = _128.w;  // [sem: _3__36__0__0__g_sceneColor_sampleLod_derived]
  } else {
    _135 = __3__36__0__0__g_baseColor.Load(int3(_58, _59, 0));  // [sem: _3__36__0__0__g_baseColor_load]
    _138 = __3__36__0__0__g_normal.Load(int3(_58, _59, 0));  // [sem: _3__36__0__0__g_normal_load]
    _144 = (float)((uint)((uint)(_135.w & 255)));  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _145 = _144 * 0.003921569f;
    _149 = (((int)((uint)((_138.w * 3.0f) + 0.5f))) == 1);  // [sem: _3__36__0__0__g_normal_load_derived]
    _159 = (saturate(_138.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _160 = (saturate(_138.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _161 = (saturate(_138.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _163 = rsqrt(dot(float3(_159, _160, _161), float3(_159, _160, _161)));  // [sem: invLength]
    _164 = _163 * _159;
    _165 = _163 * _160;
    _166 = _161 * _163;
    bool __defer_133_233 = false;
    if ((_121.x & 126) == 24) {
      _228 = rsqrt(dot(float3(_164, _165, _166), float3(_164, _165, _166)));  // [sem: invLength]
      _229 = _228 * _164;
      _230 = _228 * _165;
      _231 = _228 * _166;
      if (!(_123 == 24)) {
        _234 = _229;
        _235 = _230;
        _236 = _231;
        _237 = _145;
        __defer_133_233 = true;
      } else {
        _241 = _229;
        _242 = _230;
        _243 = _231;
        _244 = _145;
        _245 = 1.0f;
      }
    } else {
      _179 = (((float)((uint)((uint)(((uint)((uint)(_135.w)) >> 8) & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _180 = (_144 * 0.007843138f) + -1.0f;
      _183 = (_179 + _180) * 0.5f;
      _184 = (_179 - _180) * 0.5f;
      _188 = (1.0f - abs(_183)) - abs(_184);
      _190 = rsqrt(dot(float3(_183, _184, _188), float3(_183, _184, _188)));  // [sem: invLength]
      _191 = _190 * _183;
      _192 = _190 * _184;
      _193 = _190 * _188;
      _195 = select((_166 >= 0.0f), 1.0f, -1.0f);
      _198 = -0.0f - (1.0f / (_195 + _166));
      _200 = (_164 * _165) * _198;
      _212 = mad(_193, _164, mad(_192, _200, (((((_164 * _164) * _195) * _198) + 1.0f) * _191)));
      _216 = mad(_193, _165, mad(_192, (((_165 * _165) * _198) + _195), ((_191 * _195) * _200)));
      _220 = mad(_193, _166, mad(_192, (-0.0f - _165), (-0.0f - ((_195 * _164) * _191))));
      _222 = rsqrt(dot(float3(_212, _216, _220), float3(_212, _216, _220)));  // [sem: invLength]
      _234 = (_222 * _212);
      _235 = (_222 * _216);
      _236 = (_222 * _220);
      _237 = (((float)((uint)((uint)(_135.z & 255)))) * 0.003921569f);
      __defer_133_233 = true;
    }
    if (__defer_133_233) {
      _241 = _234;
      _242 = _235;
      _243 = _236;
      _244 = _237;
      _245 = select((_123 == 25), 0.6f, 0.0f);
    }
    _247 = (_123 == 29);
    _248 = or(_247, _149);
    _249 = select(_248, 1.0f, 0.0f);
    bool __defer_240_258 = false;
    if (_149) {
      if (_247) {
        _259 = select(((((int)((uint)(_244 * 255.0f))) & 128) != 0), 1.0f, 0.0f);
        __defer_240_258 = true;
      } else {
        _262 = 0.0f;
        _263 = false;
      }
    } else {
      if (_247) {
        _259 = 0.0f;
        __defer_240_258 = true;
      } else {
        _262 = 0.0f;
        _263 = false;
      }
    }
    if (__defer_240_258) {
      _262 = _259;
      _263 = (_242 < 0.0f);
    }
    _272 = sqrt(((_105 * _105) + (_104 * _104)) + (_106 * _106));
    _273 = max(1e-05f, _272);
    _274 = (-0.0f - _104) / _273;
    _275 = (-0.0f - _105) / _273;
    _276 = (-0.0f - _106) / _273;
    _277 = dot(float3(_241, _242, _243), float3(_274, _275, _276));
    if (_247) {
      _279 = select(_263, 1.33f, 1.0f);
      _280 = select(_263, 1.0f, 1.33f);
      _282 = saturate(saturate(_277));  // [sem: expr_sat]
      _283 = _279 / _280;
      _287 = (_283 * _283) * (1.0f - (_282 * _282));
      if (!(_287 >= 1.0f)) {
        _291 = sqrt(1.0f - _287);
        _292 = _282 * _279;
        _293 = _291 * _280;
        _296 = (_292 - _293) / (_293 + _292);
        _297 = _282 * _280;
        _298 = _291 * _279;
        _301 = (_297 - _298) / (_298 + _297);
        _307 = (((_301 * _301) + (_296 * _296)) * 0.5f);
      } else {
        _307 = 1.0f;
      }
      _308 = 1.0f - _307;
      if (_263) {
        _317 = _308;
        _318 = max(((5.0f - (saturate(_272 * 0.015625f) * 4.0f)) * _307), 1.0f);
      } else {
        _317 = _308;
        _318 = 1.0f;
      }
    } else {
      _317 = 1.0f;
      _318 = 1.0f;
    }
    _321 = (int)(floor(TEXCOORD.x));
    _322 = (int)(floor(TEXCOORD.y));
    _327 = abs(TEXCOORD.x - ((float)((int)(_321))));
    _328 = abs(TEXCOORD.y - ((float)((int)(_322))));
    _338 = _bufferSizeAndInvSize.x;
    _339 = _bufferSizeAndInvSize.y;
    _349 = ((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(((int)(_338 * select(((_321 & 1) == 0), _327, (1.0f - _327)))), ((int)(select(((_322 & 1) == 0), _328, (1.0f - _328)) * _339)), 0)))).x) & 16777215)))) * 5.960465e-08f;
    _350 = max(1e-07f, _349);
    _352 = _invViewProjRelative[0].x;
    _353 = _invViewProjRelative[1].x;
    _354 = _invViewProjRelative[2].x;
    _355 = _invViewProjRelative[3].x;
    _357 = _invViewProjRelative[0].y;
    _358 = _invViewProjRelative[1].y;
    _359 = _invViewProjRelative[2].y;
    _360 = _invViewProjRelative[3].y;
    _362 = _invViewProjRelative[0].z;
    _363 = _invViewProjRelative[1].z;
    _364 = _invViewProjRelative[2].z;
    _365 = _invViewProjRelative[3].z;
    _367 = _invViewProjRelative[0].w;
    _368 = _invViewProjRelative[1].w;
    _369 = _invViewProjRelative[2].w;
    _370 = _invViewProjRelative[3].w;
    _386 = mad(_365, _350, mad(_360, _66, (_355 * _64))) + _370;
    _387 = (mad(_362, _350, mad(_357, _66, (_352 * _64))) + _367) / _386;
    _388 = (mad(_363, _350, mad(_358, _66, (_353 * _64))) + _368) / _386;
    _389 = (mad(_364, _350, mad(_359, _66, (_354 * _64))) + _369) / _386;
    _391 = _nearFarProj.x;
    _392 = _391 / _67;
    _393 = _104 - _387;
    _394 = _105 - _388;
    _395 = _106 - _389;
    _401 = sqrt(((_394 * _394) + (_393 * _393)) + (_395 * _395));
    _402 = -0.0f - _274;
    _403 = -0.0f - _275;
    _404 = -0.0f - _276;
    _405 = dot(float3(_402, _403, _404), float3(_241, _242, _243));
    if (_405 < 0.0f) {
      _414 = _241;
      _415 = _242;
      _416 = _243;
      _417 = (-0.0f - _405);
      _418 = 1.0f;
      _419 = 1.33f;
    } else {
      _414 = (-0.0f - _241);
      _415 = (-0.0f - _242);
      _416 = (-0.0f - _243);
      _417 = _405;
      _418 = 1.33f;
      _419 = 1.0f;
    }
    _420 = _418 / _419;
    _425 = 1.0f - ((_420 * _420) * (1.0f - (_417 * _417)));
    if (!(_425 < 0.0f)) {
      _433 = (_420 * _417) - sqrt(_425);
      _441 = ((_433 * _414) + (_420 * _402));
      _442 = ((_433 * _415) + (_420 * _403));
      _443 = ((_433 * _416) + (_420 * _404));
    } else {
      _441 = 0.0f;
      _442 = 0.0f;
      _443 = 0.0f;
    }
    _450 = max(0.001f, sqrt(((_442 * _442) + (_441 * _441)) + (_443 * _443)));
    if (_249 < 0.5f) {
      _458 = ((_401 - _244) * _249) + _244;
      _462 = ((_441 / _450) * _458) + _104;
      _463 = ((_442 / _450) * _458) + _105;
      _464 = ((_443 / _450) * _458) + _106;
      _466 = _viewProjRelative[0].x;
      _467 = _viewProjRelative[1].x;
      _468 = _viewProjRelative[3].x;
      _470 = _viewProjRelative[0].y;
      _471 = _viewProjRelative[1].y;
      _472 = _viewProjRelative[3].y;
      _474 = _viewProjRelative[0].z;
      _475 = _viewProjRelative[1].z;
      _476 = _viewProjRelative[3].z;
      _478 = _viewProjRelative[0].w;
      _479 = _viewProjRelative[1].w;
      _480 = _viewProjRelative[3].w;
      _492 = mad(_476, _464, mad(_472, _463, (_468 * _462))) + _480;
      _534 = ((((mad(_474, _464, mad(_470, _463, (_466 * _462))) + _478) / _492) * 0.5f) + 0.5f);
      _535 = (0.5f - (((mad(_475, _464, mad(_471, _463, (_467 * _462))) + _479) / _492) * 0.5f));
    } else {
      _501 = select((_166 >= 0.0f), 1.0f, -1.0f);
      _504 = -0.0f - (1.0f / (_501 + _166));
      _506 = (_164 * _165) * _504;
      _528 = saturate(_401 * 5.0f) * (0.33000004f / (_392 + 1.0f));  // [sem: expr_sat]
      _534 = ((_528 * min(max(dot(float3(_241, _242, _243), float3(((((_164 * _164) * _501) * _504) + 1.0f), (_506 * _501), (-0.0f - (_501 * _164)))), -0.2f), 0.2f)) + TEXCOORD.x);
      _535 = ((_528 * min(max(dot(float3(_241, _242, _243), float3(_506, (((_165 * _165) * _504) + _501), (-0.0f - _165))), -0.2f), 0.2f)) + TEXCOORD.y);
    }
    _540 = abs(_277) + 0.001f;
    _544 = _104 - ((_274 * _244) / _540);
    _545 = _105 - ((_275 * _244) / _540);
    _546 = _106 - ((_276 * _244) / _540);
    _549 = (int)(floor(_534));
    _550 = (int)(floor(_535));
    _555 = abs(_534 - ((float)((int)(_549))));
    _556 = abs(_535 - ((float)((int)(_550))));
    // [sem: _3__36__0__0__g_depthOpaque_load]
    _569 = __3__36__0__0__g_depthOpaque.Load(int3(((int)(select(((_549 & 1) == 0), _555, (1.0f - _555)) * _338)), ((int)(select(((_550 & 1) == 0), _556, (1.0f - _556)) * _339)), 0));
    _576 = (_123 == 24);
    [branch]
    if (_576) {
      // [sem: _3__36__0__0__g_waterNormalDepth_load]
      _585 = __3__36__0__0__g_waterNormalDepth.Load(int3(((int)((_534 * _338) + 0.5f)), ((int)((_535 * _339) + 0.5f)), 0));
      _593 = select(and((_585.x != 0), (_585.y != 0)), _585.y, _569.x);
      _594 = _585.x;  // [sem: _3__36__0__0__g_waterNormalDepth_load_derived]
      _595 = _585.y;  // [sem: _3__36__0__0__g_waterNormalDepth_load_derived]
    } else {
      _593 = _569.x;
      _594 = 0;  // [sem: _3__36__0__0__g_waterNormalDepth_load_derived]
      _595 = 0;  // [sem: _3__36__0__0__g_waterNormalDepth_load_derived]
    }
    _598 = ((float)((uint)((uint)(_593 & 16777215)))) * 5.960465e-08f;
    _600 = (_534 * 2.0f) + -1.0f;
    _602 = 1.0f - (_535 * 2.0f);
    _603 = max(1e-07f, _598);
    _619 = mad(_365, _603, mad(_360, _602, (_600 * _355))) + _370;
    if (!(!(_598 >= _61.x))) {
      _626 = TEXCOORD.x;
      _627 = TEXCOORD.y;
      _628 = _349;
      _629 = _387;
      _630 = _388;
      _631 = _389;
    } else {
      _626 = _534;
      _627 = _535;
      _628 = _598;
      _629 = ((mad(_362, _603, mad(_357, _602, (_600 * _352))) + _367) / _619);
      _630 = ((mad(_363, _603, mad(_358, _602, (_600 * _353))) + _368) / _619);
      _631 = ((mad(_364, _603, mad(_359, _602, (_600 * _354))) + _369) / _619);
    }
    _642 = __3__36__0__0__g_extinction.Load(int3(_58, _59, 0));  // [sem: _3__36__0__0__g_extinction_load]
    _647 = _642.w * 10.0f;  // [sem: _3__36__0__0__g_extinction_load_derived]
    _660 = _647 / (((max(0.001f, _642.x) + -1.0f) * _245) + 1.0f);
    _661 = _647 / (((max(0.001f, _642.y) + -1.0f) * _245) + 1.0f);
    _662 = _647 / (((max(0.001f, _642.z) + -1.0f) * _245) + 1.0f);
    _663 = _660 * _642.x;
    _664 = _661 * _642.y;
    _665 = _662 * _642.z;
    _678 = ((_661 * 0.33951f) + (_660 * 0.61312f)) + (_662 * 0.04737f);
    _679 = ((_661 * 0.91636f) + (_660 * 0.0702f)) + (_662 * 0.01345f);
    _680 = ((_661 * 0.10958f) + (_660 * 0.02062f)) + (_662 * 0.8698f);
    _693 = ((_664 * 0.33951f) + (_663 * 0.61312f)) + (_665 * 0.04737f);
    _694 = ((_664 * 0.91636f) + (_663 * 0.0702f)) + (_665 * 0.01345f);
    _695 = ((_664 * 0.10958f) + (_663 * 0.02062f)) + (_665 * 0.8698f);
    _697 = _viewPos.x;
    _698 = _viewPos.y;
    _699 = -0.0f - _698;
    _700 = _viewPos.z;
    _701 = _111 - _697;
    _702 = _112 - _698;
    _703 = _113 - _700;
    _705 = _dynmaicShadowSizeAndInvSize.y;
    _706 = _dynmaicShadowSizeAndInvSize.z;
    _707 = _dynmaicShadowSizeAndInvSize.w;
    _709 = _dynamicShadowProjRelativeTexScale[1][0].x;
    _710 = _dynamicShadowProjRelativeTexScale[1][1].x;
    _711 = _dynamicShadowProjRelativeTexScale[1][2].x;
    _713 = _dynamicShadowProjRelativeTexScale[1][0].y;
    _714 = _dynamicShadowProjRelativeTexScale[1][1].y;
    _715 = _dynamicShadowProjRelativeTexScale[1][2].y;
    _717 = _dynamicShadowProjRelativeTexScale[1][0].z;
    _718 = _dynamicShadowProjRelativeTexScale[1][1].z;
    _719 = _dynamicShadowProjRelativeTexScale[1][2].z;
    _721 = _dynamicShadowProjRelativeTexScale[1][0].w;
    _722 = _dynamicShadowProjRelativeTexScale[1][1].w;
    _723 = _dynamicShadowProjRelativeTexScale[1][2].w;
    _735 = mad(_719, _703, mad(_715, _702, (_711 * _701))) + _723;
    _737 = _frameNumber.x;
    _738 = (float)((uint)((uint)(_59)));
    _740 = (float)((uint)((uint)(_58)));
    _750 = (uint)((uint)((((int)((uint)((uint)((uint)(_737)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_737)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_737)) >> 5) + (int)(-939442524)))) + (uint)((uint)((_338 * _738) + _740));
    _758 = (uint)((uint)((((int)((uint)((uint)((uint)(_750)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_750)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_750)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_737));
    _766 = (uint)((uint)((((int)((uint)((uint)((uint)(_758)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_758)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_758)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_750));
    _774 = (uint)((uint)((((int)((uint)((uint)((uint)(_766)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_766)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_766)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_758));
    _782 = (uint)((uint)((((int)((uint)((uint)((uint)(_774)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_774)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_774)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_766));
    _790 = (uint)((uint)((((int)((uint)((uint)((uint)(_782)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_782)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_782)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_774));
    _798 = (uint)((uint)((((int)((uint)((uint)((uint)(_790)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_790)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_790)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_782));
    _806 = (uint)((uint)((((int)((uint)((uint)((uint)(_798)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_798)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_798)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_790));
    _814 = (uint)((uint)((((int)((uint)((uint)((uint)(_806)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_806)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_806)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_798));
    _822 = (uint)((uint)((((int)((uint)((uint)((uint)(_814)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_814)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_814)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_806));
    _830 = (uint)((uint)((((int)((uint)((uint)((uint)(_822)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_822)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_822)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_814));
    _838 = (uint)((uint)((((int)((uint)((uint)((uint)(_830)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_830)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_830)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_822));
    _846 = (uint)((uint)((((int)((uint)((uint)((uint)(_838)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_838)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_838)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_830));
    _854 = (uint)((uint)((((int)((uint)((uint)((uint)(_846)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_846)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_846)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_838));
    _862 = (uint)((uint)((((int)((uint)((uint)((uint)(_854)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_854)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_854)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_846));
    _870 = (uint)((uint)((((int)((uint)((uint)((uint)(_862)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_862)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_862)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_854));
    _872 = ((_862 & 16777215) == 0);
    if (_872) {
      _883 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_870)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_870)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_870)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_862))));
    } else {
      _883 = _862;
    }
    _898 = (mad(_717, _703, mad(_713, _702, (_709 * _701))) + _721) + (((_706 * 9.834767e-08f) * ((float)((uint)((uint)(((int)((uint)((uint)(_883)) * (uint)(48271))) & 16777215))))) - (_706 * 0.82500005f));
    _899 = (mad(_718, _703, mad(_714, _702, (_710 * _701))) + _722) + (((_707 * 9.834767e-08f) * ((float)((uint)((uint)(((int)((uint)((uint)(_883)) * (uint)(-1964877855))) & 16777215))))) - (_707 * 0.82500005f));
    _900 = 4.0f / _705;
    _901 = 1.0f - _900;
    if (!or(or((!(_898 >= _900)), (!(_898 <= _901))), (!(_899 <= _901)))) {
      _912 = and((_735 >= -1.0f), and((_735 <= 1.0f), (_899 >= _900)));
      _919 = select(_912, _898, 0.0f);
      _920 = select(_912, _899, 0.0f);
      _921 = select(_912, _735, 0.0f);
      _922 = select(_912, 2e-05f, 0.0f);
      _923 = ((int)(uint)(_912));
    } else {
      _919 = 0.0f;
      _920 = 0.0f;
      _921 = 0.0f;
      _922 = 0.0f;
      _923 = 0;
    }
    _925 = _dynamicShadowProjRelativeTexScale[0][0].x;
    _926 = _dynamicShadowProjRelativeTexScale[0][1].x;
    _927 = _dynamicShadowProjRelativeTexScale[0][2].x;
    _929 = _dynamicShadowProjRelativeTexScale[0][0].y;
    _930 = _dynamicShadowProjRelativeTexScale[0][1].y;
    _931 = _dynamicShadowProjRelativeTexScale[0][2].y;
    _933 = _dynamicShadowProjRelativeTexScale[0][0].z;
    _934 = _dynamicShadowProjRelativeTexScale[0][1].z;
    _935 = _dynamicShadowProjRelativeTexScale[0][2].z;
    _937 = _dynamicShadowProjRelativeTexScale[0][0].w;
    _938 = _dynamicShadowProjRelativeTexScale[0][1].w;
    _939 = _dynamicShadowProjRelativeTexScale[0][2].w;
    _951 = mad(_935, _703, mad(_931, _702, (_927 * _701))) + _939;
    if (_872) {
      _962 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_870)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_870)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_870)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_862))));
    } else {
      _962 = _862;
    }
    _977 = (mad(_933, _703, mad(_929, _702, (_925 * _701))) + _937) + (((_706 * 1.9669534e-07f) * ((float)((uint)((uint)(((int)((uint)((uint)(_962)) * (uint)(48271))) & 16777215))))) - (_706 * 1.6500001f));
    _978 = (mad(_934, _703, mad(_930, _702, (_926 * _701))) + _938) + (((_707 * 1.9669534e-07f) * ((float)((uint)((uint)(((int)((uint)((uint)(_962)) * (uint)(-1964877855))) & 16777215))))) - (_707 * 1.6500001f));
    if (!or(or((!(_977 >= _900)), (!(_977 <= _901))), (!(_978 <= _901)))) {
      _989 = and((_951 >= -1.0f), and((_951 <= 1.0f), (_978 >= _900)));
      _998 = select(_989, _977, _919);
      _999 = select(_989, _978, _920);
      _1000 = select(_989, _951, _921);
      _1001 = select(_989, 5e-06f, _922);
      _1002 = select(_989, 1, _923);
      _1003 = select(_989, 1, _923);
      _1004 = select(_989, 0, _923);
    } else {
      _998 = _919;
      _999 = _920;
      _1000 = _921;
      _1001 = _922;
      _1002 = _923;
      _1003 = _923;
      _1004 = _923;
    }
    _1005 = (_1003 == 0);
    [branch]
    if (_1005) {
      _1008 = _shadowSizeAndInvSize.y;
      _1009 = _shadowSizeAndInvSize.z;
      _1010 = _shadowSizeAndInvSize.w;
      _1012 = _staticShadowPosition[1].x;
      _1013 = _staticShadowPosition[1].y;
      _1014 = _staticShadowPosition[1].z;
      _1015 = _111 - _1012;
      _1016 = _112 - _1013;
      _1017 = _113 - _1014;
      _1019 = _shadowProjRelativeTexScale[1][0].x;
      _1020 = _shadowProjRelativeTexScale[1][1].x;
      _1021 = _shadowProjRelativeTexScale[1][2].x;
      _1023 = _shadowProjRelativeTexScale[1][0].y;
      _1024 = _shadowProjRelativeTexScale[1][1].y;
      _1025 = _shadowProjRelativeTexScale[1][2].y;
      _1027 = _shadowProjRelativeTexScale[1][0].z;
      _1028 = _shadowProjRelativeTexScale[1][1].z;
      _1029 = _shadowProjRelativeTexScale[1][2].z;
      _1031 = _shadowProjRelativeTexScale[1][0].w;
      _1032 = _shadowProjRelativeTexScale[1][1].w;
      _1033 = _shadowProjRelativeTexScale[1][2].w;
      _1045 = mad(_1029, _1017, mad(_1025, _1016, (_1021 * _1015))) + _1033;
      if (_872) {
        _1056 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_870)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_870)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_870)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_862))));
      } else {
        _1056 = _862;
      }
      _1057 = _1009 * 2.0f;
      _1058 = _1010 * 2.0f;
      _1065 = _1009 * 2.3841858e-07f;
      _1067 = _1010 * 2.3841858e-07f;
      _1071 = (mad(_1027, _1017, mad(_1023, _1016, (_1019 * _1015))) + _1031) + ((((float)((uint)((uint)(((int)((uint)((uint)(_1056)) * (uint)(48271))) & 16777215)))) * _1065) - _1057);
      _1072 = (mad(_1028, _1017, mad(_1024, _1016, (_1020 * _1015))) + _1032) + ((((float)((uint)((uint)(((int)((uint)((uint)(_1056)) * (uint)(-1964877855))) & 16777215)))) * _1067) - _1058);
      _1073 = 2.0f / _1008;
      _1074 = 1.0f - _1073;
      if (!or(or((!(_1071 >= _1073)), (!(_1071 <= _1074))), (!(_1072 <= _1074)))) {
        _1085 = and((_1045 >= 0.0001f), and((_1045 <= 1.0f), (_1072 >= _1073)));
        _1093 = select(_1085, _1071, _998);
        _1094 = select(_1085, _1072, _999);
        _1095 = select(_1085, _1045, _1000);
        _1096 = select(_1085, 0.0002f, _1001);
        _1097 = select(_1085, 1, _1002);
        _1098 = select(_1085, 1, _1004);
      } else {
        _1093 = _998;
        _1094 = _999;
        _1095 = _1000;
        _1096 = _1001;
        _1097 = _1002;
        _1098 = _1004;
      }
      _1100 = _staticShadowPosition[0].x;
      _1101 = _staticShadowPosition[0].y;
      _1102 = _staticShadowPosition[0].z;
      _1103 = _111 - _1100;
      _1104 = _112 - _1101;
      _1105 = _113 - _1102;
      _1107 = _shadowProjRelativeTexScale[0][0].x;
      _1108 = _shadowProjRelativeTexScale[0][1].x;
      _1109 = _shadowProjRelativeTexScale[0][2].x;
      _1111 = _shadowProjRelativeTexScale[0][0].y;
      _1112 = _shadowProjRelativeTexScale[0][1].y;
      _1113 = _shadowProjRelativeTexScale[0][2].y;
      _1115 = _shadowProjRelativeTexScale[0][0].z;
      _1116 = _shadowProjRelativeTexScale[0][1].z;
      _1117 = _shadowProjRelativeTexScale[0][2].z;
      _1119 = _shadowProjRelativeTexScale[0][0].w;
      _1120 = _shadowProjRelativeTexScale[0][1].w;
      _1121 = _shadowProjRelativeTexScale[0][2].w;
      _1133 = mad(_1117, _1105, mad(_1113, _1104, (_1109 * _1103))) + _1121;
      if (_872) {
        _1144 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_870)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_870)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_870)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_862))));
      } else {
        _1144 = _862;
      }
      _1155 = (mad(_1115, _1105, mad(_1111, _1104, (_1107 * _1103))) + _1119) + ((((float)((uint)((uint)(((int)((uint)((uint)(_1144)) * (uint)(48271))) & 16777215)))) * _1065) - _1057);
      _1156 = (mad(_1116, _1105, mad(_1112, _1104, (_1108 * _1103))) + _1120) + ((((float)((uint)((uint)(((int)((uint)((uint)(_1144)) * (uint)(-1964877855))) & 16777215)))) * _1067) - _1058);
      if (!or(or((!(_1155 >= _1073)), (!(_1155 <= _1074))), (!(_1156 <= _1074)))) {
        _1167 = and((_1133 >= 0.0001f), and((_1133 <= 1.0f), (_1156 >= _1073)));
        _1175 = select(_1167, _1155, _1093);
        _1176 = select(_1167, _1156, _1094);
        _1177 = select(_1167, _1133, _1095);
        _1178 = select(_1167, 0.0002f, _1096);
        _1179 = select(_1167, 1, _1097);
        _1180 = select(_1167, 0, _1098);
      } else {
        _1175 = _1093;
        _1176 = _1094;
        _1177 = _1095;
        _1178 = _1096;
        _1179 = _1097;
        _1180 = _1098;
      }
    } else {
      _1175 = _998;
      _1176 = _999;
      _1177 = _1000;
      _1178 = _1001;
      _1179 = _1002;
      _1180 = _1004;
    }
    [branch]
    if (!(_1179 == 0)) {
      _1183 = _1177 - _1178;
      _1184 = (float)((uint)((uint)(_1180)));
      if (_1005) {
        // [sem: expr_sat]
        _1199 = saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1175, _1176, _1184), _1183)).x));
      } else {
        // [sem: expr_sat]
        _1199 = saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1175, _1176, _1184), _1183)).x));
      }
    } else {
      _1199 = 1.0f;  // [sem: expr_sat]
    }
    _1201 = _terrainShadowProjRelativeTexScale[0].x;
    _1202 = _terrainShadowProjRelativeTexScale[1].x;
    _1203 = _terrainShadowProjRelativeTexScale[2].x;
    _1205 = _terrainShadowProjRelativeTexScale[0].y;
    _1206 = _terrainShadowProjRelativeTexScale[1].y;
    _1207 = _terrainShadowProjRelativeTexScale[2].y;
    _1209 = _terrainShadowProjRelativeTexScale[0].z;
    _1210 = _terrainShadowProjRelativeTexScale[1].z;
    _1211 = _terrainShadowProjRelativeTexScale[2].z;
    _1213 = _terrainShadowProjRelativeTexScale[0].w;
    _1214 = _terrainShadowProjRelativeTexScale[1].w;
    _1215 = _terrainShadowProjRelativeTexScale[2].w;
    _1219 = mad(_1209, _703, mad(_1205, _702, (_1201 * _701))) + _1213;
    _1223 = mad(_1210, _703, mad(_1206, _702, (_1202 * _701))) + _1214;
    _1227 = mad(_1211, _703, mad(_1207, _702, (_1203 * _701))) + _1215;
    if (saturate(_1219) == _1219) {
      if (and((_1227 >= 0.0001f), and((_1227 <= 1.0f), (saturate(_1223) == _1223)))) {
        _1242 = frac((_1219 * 1024.0f) + -0.5f);
        _1246 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_1219, _1223));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
        _1251 = _1227 + -0.005f;
        _1256 = select((_1246.w > _1251), 1.0f, 0.0f);
        _1258 = select((_1246.x > _1251), 1.0f, 0.0f);
        _1265 = ((select((_1246.z > _1251), 1.0f, 0.0f) - _1256) * _1242) + _1256;
        // [sem: expr_sat]
        _1271 = saturate((((((select((_1246.y > _1251), 1.0f, 0.0f) - _1258) * _1242) + _1258) - _1265) * frac((_1223 * 1024.0f) + -0.5f)) + _1265);
      } else {
        _1271 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _1271 = 1.0f;  // [sem: expr_sat]
    }
    _1274 = _sunDirection.y;
    _1275 = (_1274 > 0.0f);
    bool __branch_chain_1270;
    if (_1275) {
      __branch_chain_1270 = true;
    } else {
      _1278 = _moonDirection.y;
      if (_1274 > _1278) {
        __branch_chain_1270 = true;
      } else {
        __branch_chain_1270 = false;
      }
    }
    if (__branch_chain_1270) {
      _1281 = _sunDirection.x;
      _1282 = _sunDirection.z;
      _1287 = _1281;
      _1288 = _1274;
      _1289 = _1282;
    } else {
      _1284 = _moonDirection.x;
      _1285 = _moonDirection.z;
      _1287 = _1284;
      _1288 = _1278;
      _1289 = _1285;
    }
    bool __defer_1286_1294 = false;
    if (_1275) {
      __defer_1286_1294 = true;
    } else {
      _1292 = _moonDirection.y;
      if (_1274 > _1292) {
        __defer_1286_1294 = true;
      } else {
        _1328 = _precomputedAmbient7.w;
        _1330 = _underwaterLightExtinction;
        if (!(_1330 == 0.0f)) {
          _1334 = _atmosphereSeaBaseline;
          _1335 = _underwaterExtinctionStartDepth;
          _1338 = _underwaterExtinctionEndDepth;
          _1343 = saturate(((_699 - _1335) + _1334) / (_1338 - _1335));  // [sem: expr_sat]
        } else {
          _1343 = 0.0f;  // [sem: expr_sat]
        }
        _1345 = _underwatertExtinctionScale.x;
        _1350 = _exposure0.x;
        _1352 = _inverseExposureBoostMax;
        _1358 = _moonDirection.x;
        _1359 = _moonDirection.z;
        _1360 = _sunDirection.x;
        _1361 = _sunDirection.z;
        _1367 = ((exp2(((-0.0f - ((_1330 * _1343) * _1345)) / min(_1352, max(1.0f, _1350))) * 1.442695f) * _1328) * (0.5f - (dot(float3(_1360, _1274, _1361), float3(_1358, _1292, _1359)) * 0.5f)));
      }
    }
    if (__defer_1286_1294) {
      _1296 = _precomputedAmbient7.y;
      _1298 = _underwaterLightExtinction;
      if (!(_1298 == 0.0f)) {
        _1302 = _atmosphereSeaBaseline;
        _1303 = _underwaterExtinctionStartDepth;
        _1306 = _underwaterExtinctionEndDepth;
        _1311 = saturate(((_699 - _1303) + _1302) / (_1306 - _1303));  // [sem: expr_sat]
      } else {
        _1311 = 0.0f;  // [sem: expr_sat]
      }
      _1313 = _underwatertExtinctionScale.x;
      _1318 = _exposure0.x;
      _1320 = _inverseExposureBoostMax;
      _1367 = (exp2(((-0.0f - ((_1298 * _1311) * _1313)) / min(_1320, max(1.0f, _1318))) * 1.442695f) * _1296);
    }
    _1369 = _earthRadius;
    _1370 = _1369 + _112;
    _1376 = sqrt(((_113 * _113) + (_111 * _111)) + (_1370 * _1370));
    _1381 = dot(float3((_111 / _1376), (_1370 / _1376), (_113 / _1376)), float3(_1287, _1288, _1289));
    _1383 = _atmosphereThickness;
    _1387 = min(max(((_1376 - _1369) / _1383), 16.0f), (_1383 + -16.0f));
    _1395 = max(_1387, 0.0f);
    _1402 = (-0.0f - sqrt((_1395 + (_1369 * 2.0f)) * _1395)) / (_1395 + _1369);
    if (_1381 > _1402) {
      _1425 = ((exp2(log2(saturate((_1381 - _1402) / (1.0f - _1402))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _1425 = ((exp2(log2(saturate((_1402 - _1381) / (_1402 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
    _1430 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_1387 + -16.0f) / (_1383 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _1425), 0.0f);
    _1434 = _rayleighScatteringColor;
    _1447 = _mieAerosolDensity;
    _1448 = _mieAerosolAbsorption;
    _1452 = ((_1430.y * 2e-05f) * _1447) * (_1448 + 1.0f);
    _1454 = _ozoneRatio;
    _1470 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_1434)) >> 16) & 255)))) * 1.9607843e-07f) + (_1454 * 2.0556001e-06f)) * _1430.x) + _1452) * -1.442695f);
    _1471 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_1434)) >> 8) & 255)))) * 1.9607843e-07f) + (_1454 * 4.9788005e-06f)) * _1430.x) + _1452) * -1.442695f);
    _1472 = exp2(((((_1454 * 2.1360002e-07f) + (((float)((uint)((uint)(_1434 & 255)))) * 1.9607843e-07f)) * _1430.x) + _1452) * -1.442695f);
    _1491 = sqrt((_701 * _701) + (_703 * _703));
    _1493 = _cloudAltitude;
    _1498 = _1493 - (max(((_1491 * _1491) + -400000.0f), 0.0f) * 1e-06f);
    _1506 = _cloudThickness;
    _1510 = (_1506 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_1288 > 0.0f))) - (int)((int)(uint)((int)(_1288 < 0.0f)))))) * 0.5f))) + _1498;
    if (_112 < _1498) {
      _1513 = dot(float3(0.0f, 1.0f, 0.0f), float3(_1287, _1288, _1289));
      _1519 = select((abs(_1513) < 1e-08f), 1e+08f, ((_1510 - dot(float3(0.0f, 1.0f, 0.0f), float3(_111, _112, _113))) / _1513));
      _1525 = ((_1519 * _1287) + _111);
      _1526 = _1510;
      _1527 = ((_1519 * _1289) + _113);
    } else {
      _1525 = _111;
      _1526 = _112;
      _1527 = _113;
    }
    _1540 = _cloudScatteringCoefficient;
    _1541 = _distanceScale;
    _1549 = saturate(abs(_1288) * 4.0f);  // [sem: expr_sat]
    _1551 = (_1549 * _1549) * exp2(((_1541 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3((((_1525 - _697) * 5e-05f) + 0.5f), ((_1526 - _1493) / _1506), (((_1527 - _700) * 5e-05f) + 0.5f)), 0.0f)).x)) * (_1540 / _1541));
    _1558 = ((1.0f - _1551) * saturate(((_112 - _1493) - _1506) * 0.1f)) + _1551;
    _1560 = _cubemapViewPosRelative.w;
    _1562 = _1560 * (_1367 * min(_1199, _1271));
    _1564 = (_1562 * (((_1471 * 0.33951f) + (_1470 * 0.61312f)) + (_1472 * 0.04737f))) * _1558;
    _1566 = (_1562 * (((_1471 * 0.91636f) + (_1470 * 0.0702f)) + (_1472 * 0.01345f))) * _1558;
    _1568 = (_1562 * (((_1471 * 0.10958f) + (_1470 * 0.02062f)) + (_1472 * 0.8698f))) * _1558;
    _1570 = 0;
    while(true) {
      _1572 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1570) + (int)(20)))];
      _1573 = _1572.x;
      _1574 = _1572.y;
      _1575 = _1572.z;
      _1576 = _1572.w;
      _1590 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
      _1591 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
      _1592 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
      _1600 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1570) + (int)(36)))];
      _1601 = _1600.x;
      _1602 = _1600.y;
      _1603 = _1600.z;
      _1610 = (int)(floor(((_1590 + _104) * _1576) + _1601));
      _1611 = (int)(floor(((_1591 + _105) * _1576) + _1602));
      _1612 = (int)(floor(((_1592 + _106) * _1576) + _1603));
      if (!and(and(and(((int)_1610 >= (int)((int)(_1573 + -63.0f))), ((int)_1610 < (int)((int)(_1573 + 63.0f)))), and(((int)_1611 >= (int)((int)(_1574 + -31.0f))), ((int)_1611 < (int)((int)(_1574 + 31.0f))))), and(((int)_1612 >= (int)((int)(_1575 + -63.0f))), ((int)_1612 < (int)((int)(_1575 + 63.0f)))))) {
        _1625 = (int)(_1570) + (int)(1);
        if ((uint)_1625 < (uint)8) {
          _1570 = _1625;
          continue;
        } else {
          _1628 = -10000;
        }
      } else {
        _1628 = _1570;
      }
      break;
      break;
    }
    if ((uint)_1628 < (uint)3) {
      _1632 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.x;
      _1633 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.y;
      _1634 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.z;
      _1639 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x;
      _1640 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y;
      _1641 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z;
      _1642 = (_1632 * _104) + _1639;
      _1643 = (_1633 * _105) + _1640;
      _1644 = (_1634 * _106) + _1641;
      _1648 = 1.0f / ((float)((uint)((uint)(1) << (_1628 & 31))));
      _1649 = _1642 * _1648;
      _1650 = _1643 * _1648;
      _1652 = frac(_1644 * _1648);
      _1661 = ((((float)((uint)((uint)((uint)(_1628)) * (uint)(66)))) + 1.0f) + ((select((_1652 < 0.0f), 1.0f, 0.0f) + _1652) * 64.0f)) * 0.003787879f;
      // [sem: _3__36__0__1__g_indirectCacheVoxels_sampleLod]
      _1664 = __3__36__0__1__g_indirectCacheVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1649, _1650, _1661), 0.0f);
      // [sem: _3__36__0__1__g_indirectCacheChromaVoxels_sampleLod]
      _1670 = __3__36__0__1__g_indirectCacheChromaVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1649, _1650, _1661), 0.0f);
      _1686 = (max(0.0f, ((sqrt(((_1664.y * _1664.y) + (_1664.z * _1664.z)) + (_1664.w * _1664.w)) * 1.0233277f) + (_1664.x * 0.88622755f))) * 1.3333309f) - (_1670.y * 0.5f);
      _1689 = _1686 - (_1670.x * 0.5f);
      _1691 = max(0.0f, (_1689 + _1670.x));
      _1692 = max(0.0f, (_1686 + _1670.y));
      _1693 = max(0.0f, _1689);
      [branch]
      if (and((_1670.z == 0.0f), and(and((_1691 == 0.0f), (_1692 == 0.0f)), (_1693 == 0.0f)))) {
        _1703 = min((int)(3), (int)(((int)(_1628) + (int)(1))));
        if ((uint)_1703 < (uint)8) {
          _1707 = _1703;
          while(true) {
            _1709 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_1707)) + (uint)(20)))];
            _1710 = _1709.x;
            _1711 = _1709.y;
            _1712 = _1709.z;
            _1713 = _1709.w;
            _1727 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
            _1728 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
            _1729 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
            _1737 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_1707)) + (uint)(36)))];
            _1738 = _1737.x;
            _1739 = _1737.y;
            _1740 = _1737.z;
            _1747 = (int)(floor(((_1727 + _104) * _1713) + _1738));
            _1748 = (int)(floor(((_1728 + _105) * _1713) + _1739));
            _1749 = (int)(floor(((_1729 + _106) * _1713) + _1740));
            if (!and(and(and(((int)_1747 >= (int)((int)(_1710 + -63.0f))), ((int)_1747 < (int)((int)(_1710 + 63.0f)))), and(((int)_1748 >= (int)((int)(_1711 + -31.0f))), ((int)_1748 < (int)((int)(_1711 + 31.0f))))), and(((int)_1749 >= (int)((int)(_1712 + -63.0f))), ((int)_1749 < (int)((int)(_1712 + 63.0f)))))) {
              _1762 = (int)(_1707) + (int)(1);
              if ((uint)_1762 < (uint)8) {
                _1707 = _1762;
                continue;
              } else {
                _1765 = -10000;
              }
            } else {
              _1765 = _1707;
            }
            _1767 = _1765;
            break;
          }
        } else {
          _1767 = -10000;
        }
        if ((uint)_1767 < (uint)4) {
          _1773 = 1.0f / ((float)((uint)((uint)(1) << (_1767 & 31))));
          _1774 = _1773 * _1642;
          _1775 = _1773 * _1643;
          _1777 = frac(_1773 * _1644);
          _1786 = ((((float)((uint)((uint)((uint)(_1767)) * (uint)(66)))) + 1.0f) + ((select((_1777 < 0.0f), 1.0f, 0.0f) + _1777) * 64.0f)) * 0.003787879f;
          // [sem: _3__36__0__1__g_indirectCacheVoxels_sampleLod]
          _1787 = __3__36__0__1__g_indirectCacheVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1774, _1775, _1786), 0.0f);
          // [sem: _3__36__0__1__g_indirectCacheChromaVoxels_sampleLod]
          _1792 = __3__36__0__1__g_indirectCacheChromaVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1774, _1775, _1786), 0.0f);
          _1808 = (max(0.0f, ((sqrt(((_1787.y * _1787.y) + (_1787.z * _1787.z)) + (_1787.w * _1787.w)) * 1.0233277f) + (_1787.x * 0.88622755f))) * 1.3333309f) - (_1792.y * 0.5f);
          _1811 = _1808 - (_1792.x * 0.5f);
          _1813 = max(0.0f, (_1811 + _1792.x));
          _1814 = max(0.0f, (_1808 + _1792.y));
          _1815 = max(0.0f, _1811);
          if (and((_1792.z == 0.0f), and(and((_1813 == 0.0f), (_1814 == 0.0f)), (_1815 == 0.0f)))) {
            _1825 = 3;
            while(true) {
              _1827 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1825) + (int)(20)))];
              _1828 = _1827.x;
              _1829 = _1827.y;
              _1830 = _1827.z;
              _1831 = _1827.w;
              _1845 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
              _1846 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
              _1847 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
              _1855 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1825) + (int)(36)))];
              _1856 = _1855.x;
              _1857 = _1855.y;
              _1858 = _1855.z;
              _1865 = (int)(floor(((_1845 + _104) * _1831) + _1856));
              _1866 = (int)(floor(((_1846 + _105) * _1831) + _1857));
              _1867 = (int)(floor(((_1847 + _106) * _1831) + _1858));
              if (!and(and(and(((int)_1865 >= (int)((int)(_1828 + -63.0f))), ((int)_1865 < (int)((int)(_1828 + 63.0f)))), and(((int)_1866 >= (int)((int)(_1829 + -31.0f))), ((int)_1866 < (int)((int)(_1829 + 31.0f))))), and(((int)_1867 >= (int)((int)(_1830 + -63.0f))), ((int)_1867 < (int)((int)(_1830 + 63.0f)))))) {
                _1880 = (int)(_1825) + (int)(1);
                if ((uint)_1880 < (uint)8) {
                  _1825 = _1880;
                  continue;
                } else {
                  _1883 = -10000;
                }
              } else {
                _1883 = _1825;
              }
              break;
              break;
            }
            _1887 = 1.0f / ((float)((uint)((uint)(1) << (_1883 & 31))));
            _1888 = _1887 * _1642;
            _1889 = _1887 * _1643;
            _1891 = frac(_1887 * _1644);
            _1900 = ((((float)((uint)((uint)((uint)(_1883)) * (uint)(66)))) + 1.0f) + ((select((_1891 < 0.0f), 1.0f, 0.0f) + _1891) * 64.0f)) * 0.003787879f;
            // [sem: _3__36__0__1__g_indirectCacheVoxels_sampleLod]
            _1901 = __3__36__0__1__g_indirectCacheVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1888, _1889, _1900), 0.0f);
            // [sem: _3__36__0__1__g_indirectCacheChromaVoxels_sampleLod]
            _1906 = __3__36__0__1__g_indirectCacheChromaVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1888, _1889, _1900), 0.0f);
            _1922 = (max(0.0f, ((sqrt(((_1901.y * _1901.y) + (_1901.z * _1901.z)) + (_1901.w * _1901.w)) * 1.0233277f) + (_1901.x * 0.88622755f))) * 1.3333309f) - (_1906.y * 0.5f);
            _1925 = _1922 - (_1906.x * 0.5f);
            _1931 = max(0.0f, (_1925 + _1906.x));
            _1932 = max(0.0f, (_1922 + _1906.y));
            _1933 = max(0.0f, _1925);
            _1934 = _1906.z;
          } else {
            _1931 = _1813;
            _1932 = _1814;
            _1933 = _1815;
            _1934 = _1792.z;
          }
        } else {
          _1931 = _1691;
          _1932 = _1692;
          _1933 = _1693;
          _1934 = _1670.z;
        }
      } else {
        _1931 = _1691;
        _1932 = _1692;
        _1933 = _1693;
        _1934 = _1670.z;
      }
      _1935 = max(0.01f, _1934);
      _1946 = ((_1931 / _1935) * 3.1415927f);
      _1947 = ((_1932 / _1935) * 3.1415927f);
      _1948 = ((_1933 / _1935) * 3.1415927f);
      _1949 = saturate((_392 + -64.0f) * 0.0078125f);  // [sem: expr_sat]
    } else {
      _1946 = 0.0f;
      _1947 = 0.0f;
      _1948 = 0.0f;
      _1949 = 1.0f;  // [sem: expr_sat]
    }
    _1951 = _precomputedAmbient0.x;
    _1952 = _precomputedAmbient0.y;
    _1953 = _precomputedAmbient0.z;
    _1954 = _precomputedAmbient0.w;
    _1956 = _precomputedAmbient1.x;
    _1957 = _precomputedAmbient1.y;
    _1958 = _precomputedAmbient1.z;
    _1959 = _precomputedAmbient1.w;
    _1961 = _precomputedAmbient2.x;
    _1962 = _precomputedAmbient2.y;
    _1963 = _precomputedAmbient2.z;
    _1964 = _precomputedAmbient2.w;
    _1966 = _precomputedAmbient3.x;
    _1967 = _precomputedAmbient3.y;
    _1968 = _precomputedAmbient3.z;
    _1969 = _precomputedAmbient3.w;
    _1971 = _precomputedAmbient4.x;
    _1972 = _precomputedAmbient4.y;
    _1973 = _precomputedAmbient4.z;
    _1974 = _precomputedAmbient4.w;
    _1976 = _precomputedAmbient5.x;
    _1977 = _precomputedAmbient5.y;
    _1978 = _precomputedAmbient5.z;
    _1979 = _precomputedAmbient5.w;
    _1981 = _precomputedAmbient6.x;
    _1982 = _precomputedAmbient6.y;
    _1983 = _precomputedAmbient6.z;
    _1987 = _242 * -1.0233277f;
    _1988 = _243 * 1.0233277f;
    _1989 = _241 * -1.0233277f;
    _1991 = (_241 * 0.8580852f) * _242;
    _1992 = _243 * -0.8580852f;
    _1993 = _1992 * _242;
    _1996 = ((_243 * _243) * 0.74312484f) + -0.24770829f;
    _1997 = _1992 * _241;
    _1998 = ((_241 * _241) - (_242 * _242)) * 0.4290426f;
    _2026 = _104 - (_544 + (_249 * (_629 - _544)));
    _2027 = _105 - (_545 + (_249 * (_630 - _545)));
    _2028 = _106 - (_546 + (_249 * (_631 - _546)));
    _2034 = sqrt(((_2027 * _2027) + (_2026 * _2026)) + (_2028 * _2028));
    if (_272 > 5000.0f) {
      _2052 = (((saturate(max((_272 + -5000.0f), 0.0f) * 0.001f) * 10.0f) * exp2(log2(frac(sin(dot(float2(_64, _66), float2(127.1f, 311.7f))) * 437.545f)) * 0.45454544f)) + _2034);
    } else {
      _2052 = _2034;
    }
    if (_248) {
      _2063 = ((saturate(_2052 * 10.0f) * ((_244 - _2052) + ((_2052 - _244) * ((float)((bool)(_149)))))) + _2052);
    } else {
      _2063 = _2052;
    }
    _2064 = _2063 * 2.0f;
    _2074 = -0.0f - max(1e-05f, ((_2064 * _678) / _2063));
    _2075 = -0.0f - max(1e-05f, ((_2064 * _679) / _2063));
    _2076 = -0.0f - max(1e-05f, ((_2064 * _680) / _2063));
    _2077 = _2063 * 1.442695f;
    _2091 = max(1e-05f, _2063) * -1.442695f;
    _2095 = exp2(_2091 * _678);
    _2096 = exp2(_2091 * _679);
    _2097 = exp2(_2091 * _680);
    _2107 = _1287 + _274;
    _2108 = _1288 + _275;
    _2109 = _1289 + _276;
    _2111 = rsqrt(dot(float3(_2107, _2108, _2109), float3(_2107, _2108, _2109)));  // [sem: invLength]
    _2112 = _2111 * _2107;
    _2113 = _2111 * _2108;
    _2114 = _2111 * _2109;
    _2115 = dot(float3(_241, _242, _243), float3(_1287, _1288, _1289));
    _2116 = dot(float3(_241, _242, _243), float3(_2112, _2113, _2114));
    _2118 = dot(float3(_402, _403, _404), float3(_1287, _1288, _1289));
    _2120 = (_2118 * _2118) + 1.0f;
    _2121 = _2118 * 0.5f;
    _2134 = max(((_2120 / exp2(log2(1.0625f - _2121) * 1.5f)) * 0.054257367f), ((_2120 / exp2(log2(_2121 + 1.0625f) * 1.5f)) * 0.054257367f));
    _2137 = saturate(1.0f - saturate(dot(float3(_274, _275, _276), float3(_2112, _2113, _2114))));  // [sem: expr_sat]
    _2138 = _2137 * _2137;
    _2140 = (_2138 * _2138) * _2137;
    _2148 = (((dot(float3(_274, _275, _276), float3(_1287, _1288, _1289)) * 0.5f) + 0.5f) * _2063) + _2063;
    _2158 = -0.0f - max(1e-05f, ((_2148 * _678) / _2063));
    _2159 = -0.0f - max(1e-05f, ((_2148 * _679) / _2063));
    _2160 = -0.0f - max(1e-05f, ((_2148 * _680) / _2063));
    _2186 = (_277 * 0.9996f) + 0.0004f;
    _2195 = 1.0f - ((_2116 * _2116) * 0.9999998f);
    _2208 = -0.0f - min(0.0f, (-0.0f - ((((_693 * 0.2572201f) * (((max(0.0f, ((dot(float4(_1991, _1993, _1996, _1997), float4(_1956, _1957, _1958, _1959)) + dot(float4(0.88622755f, _1987, _1988, _1989), float4(_1951, _1952, _1953, _1954))) + (_1981 * _1998))) - _1946) * _1949) + _1946)) * ((exp2(_2077 * _2074) + -1.0f) / _2074)) + (((_1564 * _693) * _2134) * ((exp2(_2077 * _2158) + -1.0f) / _2158)))));
    _2209 = -0.0f - min(0.0f, (-0.0f - ((((_694 * 0.2572201f) * (((max(0.0f, ((dot(float4(0.88622755f, _1987, _1988, _1989), float4(_1961, _1962, _1963, _1964)) + (_1982 * _1998)) + dot(float4(_1991, _1993, _1996, _1997), float4(_1966, _1967, _1968, _1969)))) - _1947) * _1949) + _1947)) * ((exp2(_2077 * _2075) + -1.0f) / _2075)) + (((_1566 * _694) * _2134) * ((exp2(_2077 * _2159) + -1.0f) / _2159)))));
    _2210 = -0.0f - min(0.0f, (-0.0f - ((((_695 * 0.2572201f) * (((max(0.0f, ((dot(float4(0.88622755f, _1987, _1988, _1989), float4(_1971, _1972, _1973, _1974)) + (_1983 * _1998)) + dot(float4(_1991, _1993, _1996, _1997), float4(_1976, _1977, _1978, _1979)))) - _1948) * _1949) + _1948)) * ((exp2(_2077 * _2076) + -1.0f) / _2076)) + (((_1568 * _695) * _2134) * ((exp2(_2077 * _2160) + -1.0f) / _2160)))));
    _2212 = -0.0f - (saturate(_2115) * max((((0.5f / ((((_2115 * 0.9996f) + 0.0004f) * _277) + (_2115 * _2186))) * (lerp(_2140, 1.0f, 0.04f))) * (5.0929575e-08f / (_2195 * _2195))), 0.0f));
    _2216 = min(0.0f, (_1564 * _2212));
    _2217 = min(0.0f, (_1566 * _2212));
    _2218 = min(0.0f, (_1568 * _2212));
    _2219 = -0.0f - _2216;
    _2220 = -0.0f - _2217;
    _2221 = -0.0f - _2218;
    if (_263) {
      _2223 = (_242 < 0.0f);
      _2227 = select(_2223, (-0.0f - _241), _241);
      _2228 = select(_2223, (-0.0f - _242), _242);
      _2229 = select(_2223, (-0.0f - _243), _243);
      _2230 = (_165 < 0.0f);
      _2234 = select(_2230, (-0.0f - _164), _164);
      _2235 = select(_2230, (-0.0f - _165), _165);
      _2236 = select(_2230, (-0.0f - _166), _166);
      _2237 = -0.0f - _1287;
      _2238 = -0.0f - _1288;
      _2239 = -0.0f - _1289;
      _2240 = dot(float3(_2237, _2238, _2239), float3(_2227, _2228, _2229));
      _2244 = 1.0f - ((1.0f - (_2240 * _2240)) * 0.5627814f);
      _2245 = (_2244 >= 0.0f);
      _2246 = _1287 * -0.7501876f;
      _2247 = _1288 * -0.7501876f;
      _2248 = _1289 * -0.7501876f;
      _2251 = (_2240 * 0.7501876f) + sqrt(_2244);
      _2258 = select(_2245, (_2246 - (_2251 * _2227)), 0.0f);
      _2259 = select(_2245, (_2247 - (_2251 * _2228)), 0.0f);
      _2260 = select(_2245, (_2248 - (_2251 * _2229)), 0.0f);
      _2263 = dot(float3(_2237, _2238, _2239), float3(_2234, _2235, _2236));
      _2267 = 1.0f - ((1.0f - (_2263 * _2263)) * 0.5627814f);
      _2268 = (_2267 >= 0.0f);
      _2271 = (_2263 * 0.7501876f) + sqrt(_2267);
      _2278 = select(_2268, (_2246 - (_2271 * _2234)), 0.0f);
      _2279 = select(_2268, (_2247 - (_2271 * _2235)), 0.0f);
      _2280 = select(_2268, (_2248 - (_2271 * _2236)), 0.0f);
      _2283 = -0.0f - rsqrt(dot(float3(_2258, _2259, _2260), float3(_2258, _2259, _2260)));
      _2284 = _2258 * _2283;
      _2285 = _2259 * _2283;
      _2286 = _2260 * _2283;
      _2287 = -0.0f - rsqrt(dot(float3(_2278, _2279, _2280), float3(_2278, _2279, _2280)));
      _2288 = _2278 * _2287;
      _2289 = _2279 * _2287;
      _2290 = _2280 * _2287;
      _2293 = (_2289 * _1289) - (_2290 * _1288);
      _2296 = (_2290 * _1287) - (_2288 * _1289);
      _2299 = (_2288 * _1288) - (_2289 * _1287);
      _2302 = min(max(dot(float3(_2288, _2289, _2290), float3(_1287, _1288, _1289)), -0.999f), 1.0f);
      _2312 = dot(float3(_2293, _2296, _2299), float3(_2284, _2285, _2286));
      _2316 = _2302 + 1.0f;
      _2322 = ((((_2293 * _2312) / _2316) + (_2302 * _2284)) - (_2299 * _2285)) + (_2296 * _2286);
      _2325 = ((((_2296 * _2312) / _2316) + (_2302 * _2285)) - (_2293 * _2286)) + (_2299 * _2284);
      _2328 = (((_2302 * _2286) - (_2296 * _2284)) + (_2293 * _2285)) + ((_2299 * _2312) / _2316);
      _2330 = rsqrt(dot(float3(_2322, _2325, _2328), float3(_2322, _2325, _2328)));  // [sem: invLength]
      _2335 = saturate(dot(float3(_402, _403, _404), float3((_2322 * _2330), (_2325 * _2330), (_2328 * _2330))));  // [sem: expr_sat]
      _2338 = saturate((_1288 + -0.02f) * 7.692307f);  // [sem: expr_sat]
      _2345 = saturate((_2335 + -0.992f) * 133.33347f);  // [sem: expr_sat]
      _2350 = saturate((_2335 + -0.9f) * 10.869564f);  // [sem: expr_sat]
      _2355 = saturate((_2335 + -0.82f) * 6.249999f);  // [sem: expr_sat]
      _2369 = ((_2338 * _2338) * (3.0f - (_2338 * 2.0f))) * (((((_2350 * _2350) * 0.012f) * (3.0f - (_2350 * 2.0f))) + (((_2345 * _2345) * 0.075f) * (3.0f - (_2345 * 2.0f)))) + (((_2355 * _2355) * 0.025f) * (3.0f - (_2355 * 2.0f))));
      _2374 = (_2369 * _1564);
      _2375 = (_2369 * _1566);
      _2376 = (_2369 * _1568);
    } else {
      _2374 = 0.0f;
      _2375 = 0.0f;
      _2376 = 0.0f;
    }
    _2377 = QuadReadLaneAt(_2219, 0);
    _2378 = QuadReadLaneAt(_2220, 0);
    _2379 = QuadReadLaneAt(_2221, 0);
    _2380 = QuadReadLaneAt(_2219, 1);
    _2381 = QuadReadLaneAt(_2220, 1);
    _2382 = QuadReadLaneAt(_2221, 1);
    _2386 = QuadReadLaneAt(_2219, 2);
    _2387 = QuadReadLaneAt(_2220, 2);
    _2388 = QuadReadLaneAt(_2221, 2);
    _2392 = QuadReadLaneAt(_2219, 3);
    _2393 = QuadReadLaneAt(_2220, 3);
    _2394 = QuadReadLaneAt(_2221, 3);
    _2404 = _bufferSizeAndInvSize.z;
    _2405 = _bufferSizeAndInvSize.w;
    _2407 = _glareSourceSpecularSize.x;
    _2408 = _glareSourceSpecularSize.y;
    _2411 = ((float)((uint)((uint)(_2407)))) * _2404;
    _2413 = ((float)((uint)((uint)(_2408)))) * _2405;
    _2417 = (int)(floor(_2411 * (_740 + 1.0f)));
    _2418 = (int)(floor(_2413 * (_738 + 1.0f)));
    if ((((int)(_59) | (int)(_58)) & 1) == 0) {
      [branch]
      if (and((_2418 != ((int)(floor(_2413 * (_738 + -1.0f))))), (_2417 != ((int)(floor(_2411 * (_740 + -1.0f))))))) {
        _2441 = log2(((((_2380 + _2377) + _2386) + _2392) * 0.25f) + 1.0f) * 0.30103f;
        _2442 = log2(((((_2381 + _2378) + _2387) + _2393) * 0.25f) + 1.0f) * 0.30103f;
        _2443 = log2(((((_2382 + _2379) + _2388) + _2394) * 0.25f) + 1.0f) * 0.30103f;
        __3__38__0__1__g_glareSourceSpecularUAV[int2(_2417, _2418)] = float3((_2441 * _2441), (_2442 * _2442), (_2443 * _2443));
      }
    }
    _2449 = _2216 * -20.0f;
    _2450 = _2217 * -20.0f;
    _2451 = _2218 * -20.0f;
    _2452 = select(_247, _2449, _2219);
    _2453 = select(_247, _2450, _2220);
    _2454 = select(_247, _2451, _2221);
    if (_247) {
      _2457 = _tiledRadianceCacheParams.x;
      _2460 = _bufferSizeAndInvSize.x;
      _2461 = _bufferSizeAndInvSize.y;
      _2467 = _viewPos.x;
      _2468 = _viewPos.y;
      _2469 = _viewPos.z;
      _2470 = _111 - _2467;
      _2471 = _112 - _2468;
      _2472 = _113 - _2469;
      _2475 = asint(__3__37__0__0__g_structureCounterBuffer.Load(4));
      _2482 = _exposure2.x;
      _2484 = ((int)((uint)(_2457))) & 31;
      // [sem: _3__36__0__0__g_manyLightsHitData_load]
      _2488 = __3__36__0__0__g_manyLightsHitData.Load(int3(((int)((int)(_2460 * TEXCOORD.x)) >> _2484), ((int)((int)(_2461 * TEXCOORD.y)) >> _2484), 0));
      _2495 = select((((int)(_2488.x) | (int)(_2488.y)) != 0), (((uint)((uint)(_2488.x)) >> 16) & 32767), 32767);
      if (and((_2495 != 32767), ((uint)_2495 < (uint)_2475))) {
        _2505 = __3__37__0__0__g_manyLightsDataBuffer[_2495]._position.x;
        _2506 = __3__37__0__0__g_manyLightsDataBuffer[_2495]._position.y;
        _2507 = __3__37__0__0__g_manyLightsDataBuffer[_2495]._position.z;
        _2509 = __3__37__0__0__g_manyLightsDataBuffer[_2495]._color.x;
        _2510 = __3__37__0__0__g_manyLightsDataBuffer[_2495]._color.y;
        _2511 = __3__37__0__0__g_manyLightsDataBuffer[_2495]._color.z;
        _2512 = __3__37__0__0__g_manyLightsDataBuffer[_2495]._color.w;
        _2514 = __3__37__0__0__g_manyLightsDataBuffer[_2495]._up.x;
        _2515 = __3__37__0__0__g_manyLightsDataBuffer[_2495]._up.y;
        _2517 = __3__37__0__0__g_manyLightsDataBuffer[_2495]._look.x;
        _2518 = __3__37__0__0__g_manyLightsDataBuffer[_2495]._look.y;
        _2519 = _2505 - _2470;
        _2520 = _2506 - _2471;
        _2521 = _2507 - _2472;
        _2527 = sqrt(((_2519 * _2519) + (_2520 * _2520)) + (_2521 * _2521));
        _2528 = 1.0f / _2527;
        _2529 = _2528 * _2519;
        _2530 = _2528 * _2520;
        _2531 = _2528 * _2521;
        _2532 = (_2512 > 99999.0f);
        if (!_2532) {
          _2536 = _cavityParams.w;
          _2551 = min(min(512.0f, ((_2536 * 192.0f) + 128.0f)), ((((min(0.6f, ((_2536 * 0.2f) + 0.2f)) * 0.25f) / max(1e-06f, (_2482 * 8.0f))) * dot(float3(_2509, _2510, _2511), float3(0.212671f, 0.71516f, 0.072169f))) + 8.0f));
        } else {
          _2551 = _2512;
        }
        _2552 = abs(_2512);
        _2553 = _2527 * _2527;
        _2558 = select((_2552 > 99999.0f), 1.0f, (1.0f / max((_2552 * _2552), _2553)));
        _2562 = _2529 - _274;
        _2563 = _2530 - _275;
        _2564 = _2531 - _276;
        _2566 = rsqrt(dot(float3(_2562, _2563, _2564), float3(_2562, _2563, _2564)));  // [sem: invLength]
        _2567 = _2566 * _2562;
        _2568 = _2566 * _2563;
        _2569 = _2566 * _2564;
        _2570 = dot(float3(_164, _165, _166), float3(_2529, _2530, _2531));
        _2572 = saturate(dot(float3(_164, _165, _166), float3(_402, _403, _404)));  // [sem: expr_sat]
        _2574 = saturate(dot(float3(_164, _165, _166), float3(_2567, _2568, _2569)));  // [sem: expr_sat]
        if (!(_2570 <= 0.0f)) {
          _2579 = saturate(1.0f - dot(float3(_402, _403, _404), float3(_2567, _2568, _2569)));  // [sem: expr_sat]
          _2580 = _2579 * _2579;
          _2582 = (_2580 * _2580) * _2579;
          _2597 = 1.0f - ((_2574 * _2574) * 0.99f);
          _2605 = (max((((0.003183099f / (_2597 * _2597)) * (0.5f / ((((_2572 * 0.99f) + 0.010000001f) * _2570) + (_2572 * ((_2570 * 0.99f) + 0.010000001f))))) * (lerp(_2582, 1.0f, 0.04f))), 0.0f) * saturate(_2570));
        } else {
          _2605 = 0.0f;
        }
        bool __defer_2604_2614 = false;
        if ((_2532) || (and((_2527 < _2551), (dot(float3(((_2558 * _2509) * _2605), ((_2558 * _2510) * _2605), ((_2558 * _2511) * _2605)), float3(0.212671f, 0.71516f, 0.072169f)) > (_2482 * ((saturate(dot(float3(_2467, _2468, _2469), float3(_2470, _2471, _2472)) * 0.03125f) * 0.99f) + 0.01f)))))) {
          __defer_2604_2614 = true;
        } else {
          _2743 = _2452;
          _2744 = _2453;
          _2745 = _2454;
        }
        if (__defer_2604_2614) {
          _2623 = select(_2532, 1.0f, saturate(select(_2532, 1.0f, (1.0f / max((_2512 * _2512), _2553))))) * ((float)((bool)((((float)((uint)((uint)(_2488.x & 65535)))) * 0.01560998f) >= 1000.0f)));
          _2624 = _2623 * _2509;
          _2625 = _2623 * _2510;
          _2626 = _2623 * _2511;
          _2631 = f16tof32(((uint)(_2514 & 65535)));
          _2632 = f16tof32(((uint)((uint)((uint)(_2514)) >> 16)));
          _2633 = f16tof32(((uint)(_2515 & 65535)));
          _2634 = f16tof32(((uint)((uint)((uint)(_2515)) >> 16)));
          _2636 = rsqrt(dot(float3(_2631, _2632, _2633), float3(_2631, _2632, _2633)));  // [sem: invLength]
          _2640 = f16tof32(((uint)(_2517 & 65535)));
          _2641 = f16tof32(((uint)((uint)((uint)(_2517)) >> 16)));
          _2642 = f16tof32(((uint)(_2518 & 65535)));
          _2644 = rsqrt(dot(float3(_2640, _2641, _2642), float3(_2640, _2641, _2642)));  // [sem: invLength]
          _2645 = _2644 * _2640;
          _2646 = _2644 * _2641;
          _2647 = _2644 * _2642;
          if (!(!(_2634 >= 0.0f))) {
            _2657 = mad(_2531, (_2636 * _2633), mad(_2530, (_2636 * _2632), ((_2631 * _2529) * _2636)));
            _2660 = mad(_2531, _2647, mad(_2530, _2646, (_2645 * _2529)));
            _2668 = atan((-0.0f - _2660) / (-0.0f - _2657));
            _2671 = (_2657 > -0.0f);
            _2672 = (_2657 == -0.0f);
            _2673 = (_2660 <= -0.0f);
            _2674 = (_2660 > -0.0f);
            // [sem: _3__36__0__0__g_lightProfile_sampleLod]
            _2691 = __3__36__0__0__g_lightProfile.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((asin(dot(float3(_2529, _2530, _2531), float3(_2645, _2646, _2647))) * 0.31830987f) + 0.5f), ((abs(f16tof32(((uint)((uint)((uint)(_2518)) >> 16)))) * saturate(abs(select(and(_2672, _2673), 0.5f, select(and(_2672, _2674), -0.5f, (select(and(_2671, _2674), (_2668 + -3.1415927f), select(and(_2671, _2673), (_2668 + 3.1415927f), _2668)) * 0.31830987f)))))) + _2634)), 0.0f);
            _2697 = (_2691.x * _2624);
            _2698 = (_2691.x * _2625);
            _2699 = (_2691.x * _2626);
          } else {
            _2697 = _2624;
            _2698 = _2625;
            _2699 = _2626;
          }
          _2700 = _2529 + _274;
          _2701 = _2530 + _275;
          _2702 = _2531 + _276;
          _2704 = rsqrt(dot(float3(_2700, _2701, _2702), float3(_2700, _2701, _2702)));  // [sem: invLength]
          _2705 = _2704 * _2700;
          _2706 = _2704 * _2701;
          _2707 = _2704 * _2702;
          _2708 = dot(float3(_241, _242, _243), float3(_2529, _2530, _2531));
          _2709 = dot(float3(_241, _242, _243), float3(_2705, _2706, _2707));
          _2713 = saturate(1.0f - saturate(dot(float3(_274, _275, _276), float3(_2705, _2706, _2707))));  // [sem: expr_sat]
          _2714 = _2713 * _2713;
          _2716 = (_2714 * _2714) * _2713;
          _2728 = 1.0f - ((_2709 * _2709) * 0.9999998f);
          // [sem: expr_sat]
          _2735 = saturate(_2708) * max((((5.0929575e-08f / (_2728 * _2728)) * (0.5f / ((((_2708 * 0.9996f) + 0.0004f) * _277) + (_2708 * _2186)))) * (lerp(_2716, 1.0f, 0.04f))), 0.0f);
          _2743 = ((_2735 * _2697) + _2452);
          _2744 = ((_2735 * _2698) + _2453);
          _2745 = ((_2735 * _2699) + _2454);
        }
        _2756 = (-0.0f - min(0.0f, (-0.0f - _2743)));
        _2757 = (-0.0f - min(0.0f, (-0.0f - _2744)));
        _2758 = (-0.0f - min(0.0f, (-0.0f - _2745)));
      } else {
        _2756 = _2449;
        _2757 = _2450;
        _2758 = _2451;
      }
    } else {
      _2756 = _2219;
      _2757 = _2220;
      _2758 = _2221;
    }
    _2764 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticPointMirror, float2(_626, _627), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
    _2773 = sqrt(((_630 * _630) + (_629 * _629)) + (_631 * _631));
    _2775 = _volumeSize.z;
    _2777 = max(0.0f, (_2775 + -48.0f));
    _2778 = max(0.0f, _2773);
    if (!(_2778 <= 128.0f)) {
      if (!(_2777 <= 0.0f)) {
        _2799 = ((log2((((_2778 + -128.0f) * 0.0078125f) * (exp2(_2777 * 0.056583475f) + -1.0f)) + 1.0f) * 17.673004f) + 48.0f);
      } else {
        _2799 = 48.0f;
      }
    } else {
      _2799 = (log2((_2778 * 0.04351966f) + 1.0f) * 17.673004f);
    }
    _2800 = max(0.0f, _272);
    if (!(_2800 <= 128.0f)) {
      if (!(_2777 <= 0.0f)) {
        _2821 = ((log2((((_2800 + -128.0f) * 0.0078125f) * (exp2(_2777 * 0.056583475f) + -1.0f)) + 1.0f) * 17.673004f) + 48.0f);
      } else {
        _2821 = 48.0f;
      }
    } else {
      _2821 = (log2((_2800 * 0.04351966f) + 1.0f) * 17.673004f);
    }
    _2823 = _2821 / _2775;
    _2825 = _bufferSizeAndInvSize.x;
    _2826 = _bufferSizeAndInvSize.y;
    _2827 = _volumeSize.x;
    _2828 = _volumeSize.y;
    _2843 = min((1.0f - ((((float)((bool)((_2825 - (_2827 * 4.0f)) > 0.0f))) + 0.5f) / _2827)), _626);
    _2844 = min((1.0f - ((((float)((bool)((_2826 - (_2828 * 4.0f)) > 0.0f))) + 0.5f) / _2828)), _627);
    // [sem: _3__36__0__0__g_texFroxel_sampleLod]
    _2847 = __3__36__0__0__g_texFroxel.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_2843, _2844, (_2799 / _2775)), 0.0f);
    // [sem: _3__36__0__0__g_texFroxel_sampleLod]
    _2852 = __3__36__0__0__g_texFroxel.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_2843, _2844, _2823), 0.0f);
    _2858 = 1.0f / max(0.01f, _2852.w);  // [sem: _3__36__0__0__g_texFroxel_sampleLod_derived]
    _2862 = max(0.0f, (_2847.x - _2852.x));
    _2863 = max(0.0f, (_2847.y - _2852.y));
    _2864 = max(0.0f, (_2847.z - _2852.z));
    _2865 = _2858 * _2847.w;
    bool __defer_2820_2884 = false;
    if (_149) {
      _2885 = false;
      _2886 = _2865;
      _2887 = 0.0f;
      _2888 = 0.0f;
      _2889 = 0.0f;
      __defer_2820_2884 = true;
    } else {
      if (!(_123 == 29)) {
        if (!_576) {
          _2874 = (_2862 * _2858);
          _2875 = (_2863 * _2858);
          _2876 = (_2864 * _2858);
        } else {
          _2874 = 0.0f;
          _2875 = 0.0f;
          _2876 = 0.0f;
        }
        _2879 = or((_628 < 1e-07f), (_628 == 1.0f));
        _2885 = true;
        _2886 = select(_2879, 1.0f, _2865);
        _2887 = select(_2879, 0.0f, _2874);
        _2888 = select(_2879, 0.0f, _2875);
        _2889 = select(_2879, 0.0f, _2876);
        __defer_2820_2884 = true;
      } else {
        _3051 = 0.0f;
        _3052 = 0.0f;
        _3053 = 0.0f;
        _3054 = _2865;
        _3055 = false;
        _3056 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _3057 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _3058 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _3059 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        _3060 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        _3061 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
      }
    }
    if (__defer_2820_2884) {
      if (_576) {
        if (and((!(_628 == 1.0f)), (!or((_628 < 1e-07f), or((!(_272 <= 128.0f)), (!(_2773 > 128.0f))))))) {
          _2904 = (int)(saturate(_626) * _2825);
          _2905 = (int)(saturate(_627) * _2826);
          _2907 = _nearFarProj.x;
          _2909 = _2907 / max(1e-07f, _628);
          _2910 = 2.0f / _2825;
          _2911 = 2.0f / _2826;
          _2916 = (int)((int)((int)(_2904) % (int)(2)) << 1) + (int)(-1);
          _2919 = _2909;
          _2920 = _2909;
          _2921 = _2909;
          _2922 = 0;
          _2923 = 0;
          _2924 = 0;
          while(true) {
            _2925 = (int)(_2924) * (int)((int)((int)((int)(_2905) % (int)(2)) << 1) + (int)(-1));
            _2928 = (((float)((int)(_2925))) * _2911) + _627;
            _2934 = _nearFarProj.x;
            _2936 = _2934 / max(1e-07f, ((__3__36__0__0__g_depthHalf.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_626, _2928), 0.0f)).x));
            _2940 = abs(_2936 - _2909);
            _2941 = (_2940 < _2921);
            _2942 = select(_2941, _2940, _2921);
            _2950 = _2934 / max(1e-07f, ((__3__36__0__0__g_depthHalf.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(((((float)((int)(_2916))) * _2910) + _626), _2928), 0.0f)).x));
            _2951 = min(min(_2919, _2936), _2950);
            _2952 = max(max(_2920, _2936), _2950);
            _2954 = abs(_2950 - _2909);
            _2955 = (_2954 < _2942);
            _2957 = select(_2955, _2916, select(_2941, 0, _2922));
            _2959 = select(or(_2955, _2941), _2925, _2923);
            _2960 = (int)(_2924) + (int)(1);
            if (!(_2960 == 2)) {
              _2919 = _2951;
              _2920 = _2952;
              _2921 = select(_2955, _2954, _2942);
              _2922 = _2957;
              _2923 = _2959;
              _2924 = _2960;
              continue;
            }
            break;
            break;
          }
          if (((_2952 - _2951) / _2952) > ((max(0.0f, (_2951 + -20000.0f)) * 0.0001f) + 0.1f)) {
            _3016 = ((float)((int)(_2957)));
            _3017 = ((float)((int)(_2959)));
          } else {
            _2979 = _frameNumber.x;
            _2984 = (uint)(((((float)((uint)((uint)(_2905)))) * _2825) + ((float)((uint)((uint)(_2904))))) + ((float)((uint)((uint)(((int)((uint)((uint)(_2979)) * (uint)(11))) & 1023)))));
            _2985 = (uint)((uint)(_2984)) >> 1;
            _2987 = (uint)((uint)(_2984)) >> 3;
            _2999 = (float)((uint)((uint)(_2984)));
            _3002 = 0.33676624f / sqrt(_2999 + -0.3f);
            _3007 = ((((float)((uint)((uint)(((int)((uint)((uint)(_2985)) * (uint)(-1029531031))) ^ _2987)))) * 2.3283064e-10f) + -0.5f) * ((_2999 * 0.7548776f) + _3002);
            _3008 = ((((float)((uint)((uint)(((int)((uint)((uint)(((int)((uint)((uint)(_2985)) * (uint)(1103515245))) ^ 1)) * (uint)(1103515245))) ^ _2987)))) * 2.3283064e-10f) + -0.5f) * ((_2999 * 0.56984025f) + _3002);
            _3016 = ((-0.5f - floor(_3007)) + _3007);
            _3017 = ((-0.5f - floor(_3008)) + _3008);
          }
          _3020 = (_3016 * _2910) + _626;
          _3021 = (_3017 * _2911) + _627;
          // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod]
          _3023 = __3__36__0__0__g_texSkyInscatter.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_3020, _3021), 0.0f);
          // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod]
          _3028 = __3__36__0__0__g_texSkyExtinction.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_3020, _3021), 0.0f);
          _3051 = _2887;
          _3052 = _2888;
          _3053 = _2889;
          _3054 = _2886;
          _3055 = _2885;
          _3056 = (-0.0f - min(0.0f, (-0.0f - _3023.x)));  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _3057 = (-0.0f - min(0.0f, (-0.0f - _3023.y)));  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _3058 = (-0.0f - min(0.0f, (-0.0f - _3023.z)));  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _3059 = (-0.0f - min(0.0f, (-0.0f - _3028.x)));  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
          _3060 = (-0.0f - min(0.0f, (-0.0f - _3028.y)));  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
          _3061 = (-0.0f - min(0.0f, (-0.0f - _3028.z)));  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        } else {
          _3051 = _2887;
          _3052 = _2888;
          _3053 = _2889;
          _3054 = _2886;
          _3055 = _2885;
          _3056 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _3057 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _3058 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _3059 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
          _3060 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
          _3061 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        }
      } else {
        _3051 = _2887;
        _3052 = _2888;
        _3053 = _2889;
        _3054 = _2886;
        _3055 = _2885;
        _3056 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _3057 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _3058 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _3059 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        _3060 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        _3061 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
      }
    }
    if (_149) {
      _3065 = saturate((_2823 + -0.75f) * 4.0f);  // [sem: expr_sat]
      _3076 = ((_3065 * (_2208 - _2862)) + _2862);
      _3077 = ((_3065 * (_2209 - _2863)) + _2863);
      _3078 = ((_3065 * (_2210 - _2864)) + _2864);
    } else {
      _3076 = _2208;
      _3077 = _2209;
      _3078 = _2210;
    }
    // RenoDX: >>> [Patch: RefractionNightInscatterAttenuation] [Version: 2.06.00]
    // Description: _3076/_3077/_3078 are the in-scattering (aerial perspective and fog) that this pass
    //              adds between the camera and refracting surfaces such as water, ice and glass.
    //              They are computed here from the atmosphere constants and the fog volume, so the
    //              sky pass darkening never reaches them and the water would glow brighter than the
    //              night sky above it. This block applies the sky's own curve (NightSkyAttenuation):
    //              10% while the sun is below about +5 degrees, rising to full brightness by +10
    //              degrees. With Darker Nights/Dawn/Dusk off the curve returns 1.
    {
      float _nightSkyAtten = NightSkyAttenuation(_sunDirection.y);
      _3076 *= _nightSkyAtten;
      _3077 *= _nightSkyAtten;
      _3078 *= _nightSkyAtten;
    }
    // RenoDX: <<< [Patch: RefractionNightInscatterAttenuation]
    [branch]
    if (_576) {
      _3093 = (int)((_2825 * _626) + 0.5f);
      _3094 = (int)((_2826 * _627) + 0.5f);
      _3096 = __3__36__0__0__g_sceneNormal.Load(int3(_3093, _3094, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      if (!((_3096.x & 1073741824) == 0)) {
        _3129 = exp2((saturate(_115.w) * 20.0f) + -8.0f) + -0.00390625f;  // [sem: _3__36__0__0__g_character_load_derived]
        _3130 = _3129 * select((_115.x < 0.04045f), (_115.x * 0.07739938f), exp2(log2((_115.x + 0.055f) * 0.94786733f) * 2.4f));
        _3131 = _3129 * select((_115.y < 0.04045f), (_115.y * 0.07739938f), exp2(log2((_115.y + 0.055f) * 0.94786733f) * 2.4f));
        _3132 = _3129 * select((_115.z < 0.04045f), (_115.z * 0.07739938f), exp2(log2((_115.z + 0.055f) * 0.94786733f) * 2.4f));
        _3145 = ((_3130 * 0.61312f) + (_3131 * 0.33951f)) + (_3132 * 0.04737f);
        _3146 = ((_3130 * 0.0702f) + (_3131 * 0.91636f)) + (_3132 * 0.01345f);
        _3147 = ((_3130 * 0.02062f) + (_3131 * 0.10958f)) + (_3132 * 0.8698f);
        _3148 = dot(float3(_3145, _3146, _3147), float3(0.212671f, 0.71516f, 0.072169f));
        _3151 = max(_3148, 1.0f) / max(_3148, 0.1f);
        _3156 = (_3145 * _3151);
        _3157 = (_3146 * _3151);
        _3158 = (_3147 * _3151);
      } else {
        _3156 = 0.0f;
        _3157 = 0.0f;
        _3158 = 0.0f;
      }
      _3160 = _nearFarProj.x;
      _3162 = _3160 / max(1e-07f, _628);
      _3164 = __3__36__0__0__g_baseColor.Load(int3(_3093, _3094, 0));  // [sem: _3__36__0__0__g_baseColor_load]
      _3171 = ((float)((uint)((uint)(((uint)((uint)(_3164.x)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _3174 = ((float)((uint)((uint)(_3164.x & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _3178 = ((float)((uint)((uint)(((uint)((uint)(_3164.y)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _3181 = ((float)((uint)((uint)(_3164.y & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _3185 = ((float)((uint)((uint)(((uint)((uint)(_3164.z)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _3189 = saturate(_3171 * _3171);  // [sem: expr_sat]
      _3190 = saturate(_3174 * _3174);  // [sem: expr_sat]
      _3191 = saturate(_3178 * _3178);  // [sem: expr_sat]
      _3207 = saturate(((_3190 * 0.33951f) + (_3189 * 0.61312f)) + (_3191 * 0.04737f));  // [sem: expr_sat]
      _3208 = saturate(((_3190 * 0.91636f) + (_3189 * 0.0702f)) + (_3191 * 0.01345f));  // [sem: expr_sat]
      _3209 = saturate(((_3190 * 0.10958f) + (_3189 * 0.02062f)) + (_3191 * 0.8698f));  // [sem: expr_sat]
      _3212 = and((_594 != 0), (_595 != 0));
      if (_3212) {
        _3228 = min(1.0f, ((((float)((uint)((uint)(_594 & 1023)))) * 0.0019569471f) + -1.0f));
        _3229 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_594)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));
        _3230 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_594)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));
        _3232 = rsqrt(dot(float3(_3228, _3229, _3230), float3(_3228, _3229, _3230)));  // [sem: invLength]
        _3238 = ((float)((uint)((uint)(_595 & 16777215)))) * 5.960465e-08f;
        _3239 = max(1e-07f, _3238);
        _3240 = _3160 / _3239;
        _3242 = _invViewProjRelative[0].x;
        _3243 = _invViewProjRelative[1].x;
        _3244 = _invViewProjRelative[2].x;
        _3245 = _invViewProjRelative[3].x;
        _3247 = _invViewProjRelative[0].y;
        _3248 = _invViewProjRelative[1].y;
        _3249 = _invViewProjRelative[2].y;
        _3250 = _invViewProjRelative[3].y;
        _3252 = _invViewProjRelative[0].z;
        _3253 = _invViewProjRelative[1].z;
        _3254 = _invViewProjRelative[2].z;
        _3255 = _invViewProjRelative[3].z;
        _3257 = _invViewProjRelative[0].w;
        _3258 = _invViewProjRelative[1].w;
        _3259 = _invViewProjRelative[2].w;
        _3260 = _invViewProjRelative[3].w;
        _3276 = mad(_3255, _3239, mad(_3250, _66, (_3245 * _64))) + _3260;
        _3283 = exp2(max(0.0f, ((_391 / max(1e-07f, (((float)((uint)((uint)(_569.x & 16777215)))) * 5.960465e-08f))) - _3240)) * -0.14426951f);
        _3315 = 0.0f;
        _3316 = _3238;
        _3317 = ((mad(_3252, _3239, mad(_3247, _66, (_3242 * _64))) + _3257) / _3276);
        _3318 = ((mad(_3253, _3239, mad(_3248, _66, (_3243 * _64))) + _3258) / _3276);
        _3319 = ((mad(_3254, _3239, mad(_3249, _66, (_3244 * _64))) + _3259) / _3276);
        _3320 = (_3283 * _2764.x);
        _3321 = (_3283 * _2764.y);
        _3322 = (_3283 * _2764.z);
        _3323 = _3240;
        _3324 = (_3232 * _3228);
        _3325 = (_3232 * _3229);
        _3326 = (_3232 * _3230);
      } else {
        if (and((!(_628 < 1e-07f)), (!(_628 == 1.0f)))) {
          _3306 = min(1.0f, ((((float)((uint)((uint)(_3096.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
          // [sem: _3__36__0__0__g_sceneNormal_load_derived]
          _3307 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3096.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));
          // [sem: _3__36__0__0__g_sceneNormal_load_derived]
          _3308 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3096.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));
          _3310 = rsqrt(dot(float3(_3306, _3307, _3308), float3(_3306, _3307, _3308)));  // [sem: invLength]
          _3315 = _3185;
          _3316 = _628;
          _3317 = _629;
          _3318 = _630;
          _3319 = _631;
          _3320 = _2764.x;
          _3321 = _2764.y;
          _3322 = _2764.z;
          _3323 = _3162;
          _3324 = (_3310 * _3306);
          _3325 = (_3310 * _3307);
          _3326 = (_3310 * _3308);
        } else {
          _3315 = _3185;
          _3316 = _628;
          _3317 = _629;
          _3318 = _630;
          _3319 = _631;
          _3320 = _2764.x;
          _3321 = _2764.y;
          _3322 = _2764.z;
          _3323 = _3162;
          _3324 = 0.0f;
          _3325 = 0.0f;
          _3326 = 0.0f;
        }
      }
      if (and((!(_3316 < 1e-07f)), (!(_3316 == 1.0f)))) {
        _3332 = _frameNumber.x;
        _3343 = (uint)((uint)((((int)((uint)((uint)((uint)(_3332)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_3332)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_3332)) >> 5) + (int)(-939442524)))) + (uint)((uint)((_2825 * _738) + _740));
        _3351 = (uint)((uint)((((int)((uint)((uint)((uint)(_3343)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_3343)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_3343)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_3332));
        _3359 = (uint)((uint)((((int)((uint)((uint)((uint)(_3351)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_3351)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_3351)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_3343));
        _3367 = (uint)((uint)((((int)((uint)((uint)((uint)(_3359)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_3359)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_3359)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_3351));
        _3375 = (uint)((uint)((((int)((uint)((uint)((uint)(_3367)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_3367)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_3367)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_3359));
        _3383 = (uint)((uint)((((int)((uint)((uint)((uint)(_3375)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_3375)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_3375)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_3367));
        _3391 = (uint)((uint)((((int)((uint)((uint)((uint)(_3383)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_3383)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_3383)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_3375));
        _3399 = (uint)((uint)((((int)((uint)((uint)((uint)(_3391)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_3391)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_3391)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_3383));
        _3407 = (uint)((uint)((((int)((uint)((uint)((uint)(_3399)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_3399)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_3399)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_3391));
        _3415 = (uint)((uint)((((int)((uint)((uint)((uint)(_3407)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_3407)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_3407)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_3399));
        _3423 = (uint)((uint)((((int)((uint)((uint)((uint)(_3415)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_3415)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_3415)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_3407));
        _3431 = (uint)((uint)((((int)((uint)((uint)((uint)(_3423)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_3423)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_3423)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_3415));
        _3439 = (uint)((uint)((((int)((uint)((uint)((uint)(_3431)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_3431)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_3431)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_3423));
        _3447 = (uint)((uint)((((int)((uint)((uint)((uint)(_3439)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_3439)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_3439)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_3431));
        _3455 = (uint)((uint)((((int)((uint)((uint)((uint)(_3447)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_3447)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_3447)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_3439));
        _3463 = (uint)((uint)((((int)((uint)((uint)((uint)(_3455)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_3455)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_3455)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_3447));
        if ((_3455 & 16777215) == 0) {
          _3476 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_3463)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_3463)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_3463)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_3455))));
        } else {
          _3476 = _3455;
        }
        _3481 = (uint)(((float)((uint)((uint)(((int)((uint)((uint)(_3476)) * (uint)(-1964877855))) & 16777215)))) * 3.8141013e-06f);
        _3482 = (float)((uint)((uint)(_3332)));
        _3493 = (frac(((_3482 * 92.0f) + _740) * 0.0078125f) * 128.0f) + -64.34062f;
        _3494 = (frac(((_3482 * 71.0f) + _738) * 0.0078125f) * 128.0f) + -72.46562f;
        _3499 = frac(dot(float3((_3493 * _3493), (_3494 * _3494), (_3494 * _3493)), float3(20.390625f, 60.703125f, 2.4281209f)));
        _3515 = _3315 * _3315;
        _3516 = _3515 * 2.0f;
        _3526 = (sqrt((sqrt(1.0f / ((_3516 * _3516) + 1.0f)) + 1.0f) * 0.5f) * 0.95f) * ((((float)((uint)((uint)(reversebits(_3481) ^ ((int)((uint)(_3499 * 2.8747837e+08f))))))) * 2.3283064e-10f) + -0.5f);
        _3529 = frac((((float)((uint)((uint)(((int)((uint)(_3499 * 5.1540816e+07f))) & 65535)))) * 1.5258789e-05f) + (((float)((uint)((uint)(_3481)))) * 0.015625f)) * 6.2831855f;
        _3536 = saturate(sqrt((0.5f - _3526) / (((_3526 + 0.5f) * ((_3515 * _3515) + -1.0f)) + 1.0f)));  // [sem: expr_sat]
        _3539 = sqrt(1.0f - (_3536 * _3536));
        _3542 = cos(_3529) * _3539;
        _3543 = sin(_3529) * _3539;
        _3545 = select((_3326 >= 0.0f), 1.0f, -1.0f);
        _3548 = -0.0f - (1.0f / (_3545 + _3326));
        _3549 = _3325 * _3548;
        _3550 = _3549 * _3324;
        _3551 = _3545 * _3324;
        _3560 = mad(_3536, _3324, mad(_3543, _3550, ((((_3551 * _3324) * _3548) + 1.0f) * _3542)));
        _3564 = mad(_3536, _3325, mad(_3543, (_3545 + (_3549 * _3325)), ((_3542 * _3545) * _3550)));
        _3568 = mad(_3536, _3326, mad(_3543, (-0.0f - _3325), (-0.0f - (_3551 * _3542))));
        _3570 = rsqrt(dot(float3(_3317, _3318, _3319), float3(_3317, _3318, _3319)));  // [sem: invLength]
        _3571 = _3570 * _3317;
        _3572 = _3570 * _3318;
        _3573 = _3570 * _3319;
        _3578 = dot(float3((-0.0f - _3571), (-0.0f - _3572), (-0.0f - _3573)), float3(_3560, _3564, _3568)) * 2.0f;
        _3582 = (_3578 * _3560) + _3571;
        _3583 = (_3578 * _3564) + _3572;
        _3584 = (_3578 * _3568) + _3573;
        bool __defer_3475_3998 = false;
        if (_3315 < 0.3f) {
          _3589 = (float)((uint)((uint)(((int)((uint)((uint)(_3332)) * (uint)(71))) & 255)));
          _3602 = _temporalReprojectionParams.y;
          _3604 = (_3602 * min(0.05f, ((_3323 * 0.005f) + 0.04f))) + frac(frac(dot(float2(((_3589 * 32.665f) + _740), ((_3589 * 11.815f) + _738)), float2(0.06711056f, 0.00583715f))) * 52.982918f);
          _3606 = _viewRelative[2].x;
          _3608 = _viewRelative[2].y;
          _3610 = _viewRelative[2].z;
          _3612 = _viewRelative[2].w;
          _3616 = mad(_3610, _3319, mad(_3608, _3318, (_3606 * _3317))) + _3612;
          _3619 = mad(_3610, _3584, mad(_3608, _3583, (_3606 * _3582)));
          _3625 = select((((_3619 * 10000.0f) + _3616) < _3160), ((_3160 - _3616) / _3619), 10000.0f);
          _3627 = _viewProjRelative[0].x;
          _3628 = _viewProjRelative[1].x;
          _3629 = _viewProjRelative[2].x;
          _3630 = _viewProjRelative[3].x;
          _3632 = _viewProjRelative[0].y;
          _3633 = _viewProjRelative[1].y;
          _3634 = _viewProjRelative[2].y;
          _3635 = _viewProjRelative[3].y;
          _3637 = _viewProjRelative[0].z;
          _3638 = _viewProjRelative[1].z;
          _3639 = _viewProjRelative[2].z;
          _3640 = _viewProjRelative[3].z;
          _3642 = _viewProjRelative[0].w;
          _3643 = _viewProjRelative[1].w;
          _3644 = _viewProjRelative[2].w;
          _3645 = _viewProjRelative[3].w;
          _3657 = mad(_3639, _3319, mad(_3634, _3318, (_3629 * _3317))) + _3644;
          _3661 = mad(_3640, _3319, mad(_3635, _3318, (_3630 * _3317))) + _3645;
          _3665 = (_3625 * _3582) + _3317;
          _3666 = (_3625 * _3583) + _3318;
          _3667 = (_3625 * _3584) + _3319;
          _3683 = mad(_3640, _3667, mad(_3635, _3666, (_3630 * _3665))) + _3645;
          _3684 = (mad(_3637, _3319, mad(_3632, _3318, (_3627 * _3317))) + _3642) / _3661;
          _3685 = (mad(_3638, _3319, mad(_3633, _3318, (_3628 * _3317))) + _3643) / _3661;
          _3686 = _3657 / _3661;
          _3690 = ((mad(_3637, _3667, mad(_3632, _3666, (_3627 * _3665))) + _3642) / _3683) - _3684;
          _3691 = ((mad(_3638, _3667, mad(_3633, _3666, (_3628 * _3665))) + _3643) / _3683) - _3685;
          _3703 = max(0.083333336f, (1.0f / min(1.0f, (max(((_2825 * 0.5f) * abs(_3690)), ((_2826 * 0.5f) * abs(_3691))) * 0.083333336f))));
          _3704 = _3703 * (((mad(_3639, _3667, mad(_3634, _3666, (_3629 * _3665))) + _3644) / _3683) - _3686);
          _3710 = _proj[2].z;
          _3711 = _proj[3].z;
          _3720 = max(abs(_3704), (_3686 - ((mad(_3710, _3323, 0.0f) + _3657) / (mad(_3711, _3323, 0.0f) + _3661)))) * 0.083333336f;
          _3722 = (_3690 * 0.041666668f) * _3703;
          _3724 = (_3691 * -0.041666668f) * _3703;
          _3725 = _3704 * 0.083333336f;
          _3732 = max(_3604, (1.0f / max((abs(_3722) * _2825), (abs(_3724) * _2826))));
          _3739 = 0.5f / _2825;
          _3741 = 0;
          _3742 = 0.0f;
          _3743 = _3604;
          _3744 = (((_3684 * 0.5f) + 0.5f) + (_3732 * _3722));
          _3745 = ((0.5f - (_3685 * 0.5f)) + (_3732 * _3724));
          _3746 = ((_3732 * _3725) + _3686);
          _3747 = 0.0f;
          int __loop_exit_3740 = -1;
          while(true) {
            _3748 = 1.0f - _3739;
            // [sem: _3__36__0__0__g_depthOpaque_load]
            _3756 = __3__36__0__0__g_depthOpaque.Load(int3(((int)(min(max(_3744, _3739), _3748) * _2825)), ((int)(_3745 * _2826)), 0));
            _3760 = ((float)((uint)((uint)(_3756.x & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_depthOpaque_load_derived]
            _3762 = _3746 - _3760;
            _3764 = _nearFarProj.x;
            _3769 = (_3764 / max(1e-07f, _3760)) - (_3764 / max(1e-07f, _3746));
            bool __branch_chain_3740;
            if (!(abs(_3762 + _3720) < _3720)) {
              _3778 = 0;
              __branch_chain_3740 = true;
            } else {
              _3775 = (_3769 > (_3323 * -0.5f));
              _3776 = (int)(uint)(_3775);
              if (!_3775) {
                _3778 = _3776;
                __branch_chain_3740 = true;
              } else {
                _3796 = _3742;
                _3797 = _3776;
                __branch_chain_3740 = false;
              }
            }
            if (__branch_chain_3740) {
              if (and((_3742 == 0.0f), (_3762 < 0.0f))) {
                _3796 = (-0.0f - _3769);
                _3797 = _3778;
              } else {
                if (_3742 > 0.0f) {
                  _3788 = _3625 * 0.125f;
                  if (or((_3742 < _3788), (_3762 > 0.0f))) {
                    _3796 = 0.0f;
                    _3797 = ((int)(uint)((int)((_3742 - _3788) < 0.0f)));
                  } else {
                    _3796 = _3742;
                    _3797 = _3778;
                  }
                } else {
                  _3796 = _3742;
                  _3797 = _3778;
                }
              }
            }
            if (and(((_3756.x & 2130706432) != 0), (_3797 != 0))) {
              __loop_exit_3740 = 0;
              break;
            } else {
              _3887 = ((uint)_3741 < (uint)11);
              _3892 = select(_3887, (_3743 + 1.0f), _3743);
              _3893 = select(_3887, (_3744 + _3722), _3744);
              _3894 = select(_3887, (_3745 + _3724), _3745);
              _3895 = select(_3887, (_3746 + _3725), _3746);
              _3896 = select(_3887, _3760, _3747);
              _3897 = (int)(_3741) + (int)(1);
              if ((uint)_3897 < (uint)12) {
                _3741 = _3897;
                _3742 = _3796;
                _3743 = _3892;
                _3744 = _3893;
                _3745 = _3894;
                _3746 = _3895;
                _3747 = _3896;
                continue;
              } else {
                _3909 = 0.0f;
                _3910 = 0.0f;
                _3911 = -1.0f;
                _3912 = _3896;
              }
            }
            __loop_exit_3740 = 1;
            break;
            break;
          }
          if (__loop_exit_3740 == 0) {
            _3802 = (_3741 == 0);
            if (!_3802) {
              _3804 = _3744 - _3722;
              _3805 = _3745 - _3724;
              _3806 = _3746 - _3725;
              _3813 = (_3704 * 0.041666668f) + _3806;
              _3825 = ((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(((int)(min(max(((_3722 * 0.5f) + _3804), _3739), _3748) * _2825)), ((int)(((_3724 * 0.5f) + _3805) * _2826)), 0)))).x) & 16777215)))) * 5.960465e-08f;
              _3826 = _3813 - _3825;
              if (!(abs(_3826 + _3720) < _3720) || !((((_nearFarProj.x) / max(1e-07f, _3825)) - ((_nearFarProj.x) / max(1e-07f, _3813))) > (_3323 * -0.2f))) {
                _3842 = 0.5f;
                _3843 = 1.0f;
                _3844 = _3762;
                _3845 = _3760;
              } else {
                _3842 = 0.0f;
                _3843 = 0.5f;
                _3844 = _3826;
                _3845 = _3825;
              }
              _3847 = (_3843 + _3842) * 0.5f;
              _3853 = (_3847 * _3725) + _3806;
              _3865 = ((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(((int)(min(max(((_3847 * _3722) + _3804), _3739), _3748) * _2825)), ((int)(((_3847 * _3724) + _3805) * _2826)), 0)))).x) & 16777215)))) * 5.960465e-08f;
              _3866 = _3853 - _3865;
              if (!(abs(_3866 + _3720) < _3720) || !((((_nearFarProj.x) / max(1e-07f, _3865)) - ((_nearFarProj.x) / max(1e-07f, _3853))) > (_3323 * -0.2f))) {
                _4282 = _3843;
                _4283 = _3844;
                _4284 = _3845;
              } else {
                _4282 = _3847;
                _4283 = _3866;
                _4284 = _3865;
              }
              _4285 = _4282 * _3722;
              _4286 = _4282 * _3724;
              _4287 = _4282 * _3725;
              _4288 = _4285 + _3804;
              _4289 = _4286 + _3805;
              _4290 = _4287 + _3806;
              _3871 = _4283;
              _3872 = _4284;
              _3873 = _4288;
              _3874 = _4289;
              _3875 = _4290;
              _3876 = _4285;
              _3877 = _4286;
              _3878 = _4287;
            } else {
              _3871 = _3762;
              _3872 = _3760;
              _3873 = _3744;
              _3874 = _3745;
              _3875 = _3746;
              _3876 = _3722;
              _3877 = _3724;
              _3878 = _3725;
            }
            _3879 = _3747 - _3872;
            if (!_3802) {
              _3900 = (saturate(_3879 / (_3879 - _3871)) - min(_3743, 1.0f));
            } else {
              _3900 = 0.0f;
            }
            _3909 = ((_3900 * _3876) + _3873);
            _3910 = ((_3900 * _3877) + _3874);
            _3911 = ((_3900 * _3878) + _3875);
            _3912 = _3747;
          }
          if (_3911 < 0.0f) {
            _3918 = (_3582 * 100000.0f) + _3317;
            _3919 = (_3583 * 100000.0f) + _3318;
            _3920 = (_3584 * 100000.0f) + _3319;
            _3932 = mad(_3640, _3920, mad(_3635, _3919, (_3630 * _3918))) + _3645;
            _3933 = (mad(_3637, _3920, mad(_3632, _3919, (_3627 * _3918))) + _3642) / _3932;
            _3934 = (mad(_3638, _3920, mad(_3633, _3919, (_3628 * _3918))) + _3643) / _3932;
            _3937 = (_3933 * 0.5f) + 0.5f;
            _3938 = 0.5f - (_3934 * 0.5f);
            _3949 = abs(((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(((int)(_3937 * _2825)), ((int)(_3938 * _2826)), 0)))).x) & 16777215)))) * 5.960465e-08f);
            if (or((_3949 < 1e-07f), (_3949 == 1.0f))) {
              _3965 = and(and((_3933 > -1.0f), (_3933 < 1.0f)), and((_3934 > -1.0f), (_3934 < 1.0f)));
              _3970 = select(_3965, _3937, _3909);
              _3971 = select(_3965, _3938, _3910);
              _3972 = select(_3965, ((mad(_3639, _3920, mad(_3634, _3919, (_3629 * _3918))) + _3644) / _3932), _3911);
            } else {
              _3970 = _3909;
              _3971 = _3910;
              _3972 = _3911;
            }
          } else {
            _3970 = _3909;
            _3971 = _3910;
            _3972 = _3911;
          }
          if (!(_3972 > 0.0f) || ((_3972 > 0.0f) && (!(and(and((_3970 >= 0.0f), (_3970 <= 1.0f)), and((_3971 >= 0.0f), (_3971 <= 1.0f)))))) || (((_3972 > 0.0f) && (and(and((_3970 >= 0.0f), (_3970 <= 1.0f)), and((_3971 >= 0.0f), (_3971 <= 1.0f))))) && (!(abs(((_nearFarProj.x) / max(1e-07f, _3972)) - ((_nearFarProj.x) / max(1e-07f, _3912))) < (_3323 * 0.2f))))) {
            __defer_3475_3998 = true;
          } else {
            // [sem: _3__36__0__0__g_sceneColor_sampleLod]
            _3994 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3970, _3971), 0.0f);
            _4111 = _3994.x;
            _4112 = _3994.y;
            _4113 = _3994.z;
          }
        } else {
          __defer_3475_3998 = true;
        }
        if (__defer_3475_3998) {
          if (_3212) {
            // [sem: _3__36__0__0__g_environmentColor_sampleLod]
            _4002 = __3__36__0__0__g_environmentColor.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(_3582, _3583, _3584), 0.0f);
            _4007 = 0;
            while(true) {
              _4009 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4007) + (int)(20)))];
              _4010 = _4009.x;
              _4011 = _4009.y;
              _4012 = _4009.z;
              _4013 = _4009.w;
              _4027 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
              _4028 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
              _4029 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
              _4037 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4007) + (int)(36)))];
              _4038 = _4037.x;
              _4039 = _4037.y;
              _4040 = _4037.z;
              _4047 = (int)(floor(((_4027 + _3317) * _4013) + _4038));
              _4048 = (int)(floor(((_4028 + _3318) * _4013) + _4039));
              _4049 = (int)(floor(((_4029 + _3319) * _4013) + _4040));
              if (!and(and(and(((int)_4047 >= (int)((int)(_4010 + -63.0f))), ((int)_4047 < (int)((int)(_4010 + 63.0f)))), and(((int)_4048 >= (int)((int)(_4011 + -31.0f))), ((int)_4048 < (int)((int)(_4011 + 31.0f))))), and(((int)_4049 >= (int)((int)(_4012 + -63.0f))), ((int)_4049 < (int)((int)(_4012 + 63.0f)))))) {
                _4062 = (int)(_4007) + (int)(1);
                if ((uint)_4062 < (uint)8) {
                  _4007 = _4062;
                  continue;
                } else {
                  _4065 = -10000;
                }
              } else {
                _4065 = _4007;
              }
              break;
              break;
            }
            if (!((uint)_4065 > (uint)3)) {
              _4069 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.x;
              _4070 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.y;
              _4071 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.z;
              _4076 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x;
              _4077 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y;
              _4078 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z;
              _4085 = 1.0f / ((float)((uint)((uint)(1) << (_4065 & 31))));
              _4089 = frac(((_4071 * _3319) + _4078) * _4085);
              // [sem: expr_sat]
              _4106 = saturate(1.0f - ((__3__36__0__1__g_skyVisibilityVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3((((_4069 * _3317) + _4076) * _4085), (((_4070 * _3318) + _4077) * _4085), (((((float)((uint)((uint)((uint)(_4065)) * (uint)(66)))) + 1.0f) + ((select((_4089 < 0.0f), 1.0f, 0.0f) + _4089) * 64.0f)) * 0.003787879f)), 0.0f)).x));
            } else {
              _4106 = 1.0f;  // [sem: expr_sat]
            }
            _4111 = (_4106 * _4002.x);
            _4112 = (_4106 * _4002.y);
            _4113 = (_4106 * _4002.z);
          } else {
            _4111 = 0.0f;
            _4112 = 0.0f;
            _4113 = 0.0f;
          }
        }
        _4118 = 0.7f / min(max(max(max(_3207, _3208), _3209), 0.01f), 0.7f);
        // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
        _4136 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, saturate(dot(float3(_3582, _3583, _3584), float3(_3324, _3325, _3326)))), (1.0f - _3315)), 0.0f);
        _4152 = _3316;
        _4153 = _3320;
        _4154 = _3321;
        _4155 = _3322;
        _4156 = ((((_4136.x * ((((_4118 * _3207) + -0.04f) * _3181) + 0.04f)) + _4136.y) * _4111) + _3156);
        _4157 = ((((_4136.x * ((((_4118 * _3208) + -0.04f) * _3181) + 0.04f)) + _4136.y) * _4112) + _3157);
        _4158 = ((((_4136.x * ((((_4118 * _3209) + -0.04f) * _3181) + 0.04f)) + _4136.y) * _4113) + _3158);
        _4159 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
        _4160 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
        _4161 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      } else {
        _4152 = _3316;
        _4153 = _3320;
        _4154 = _3321;
        _4155 = _3322;
        _4156 = _3156;
        _4157 = _3157;
        _4158 = _3158;
        _4159 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
        _4160 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
        _4161 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      }
    } else {
      _4152 = _628;
      _4153 = _2764.x;
      _4154 = _2764.y;
      _4155 = _2764.z;
      _4156 = 0.0f;
      _4157 = 0.0f;
      _4158 = 0.0f;
      _4159 = _115.x;  // [sem: _3__36__0__0__g_character_load_derived]
      _4160 = _115.y;  // [sem: _3__36__0__0__g_character_load_derived]
      _4161 = _115.z;  // [sem: _3__36__0__0__g_character_load_derived]
    }
    // [sem: _3__36__0__0__g_texFroxelLight_sampleLod]
    _4163 = __3__36__0__0__g_texFroxelLight.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_2843, _2844, _2823), 0.0f);
    _4167 = 1.0f - _262;
    // [sem: _3__36__0__0__g_sceneSpecular_sampleLod]
    _4181 = __3__36__0__0__g_sceneSpecular.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y), 0.0f);
    [branch]
    if (_576) {
      __3__38__0__1__g_depthOpaqueTintColorRefractedUAV[int2(_58, _59)] = int2(((int)min((uint)(16777215), (uint)(((int)((uint)((_4152 * 1.6777215e+07f) + 0.499999f)))))), ((int)((int)((int)(((int)((uint)((uint)(saturate(sqrt(saturate(_2096))) * 255.0f)) << 8)) & 65280) | (int)(((int)((uint)((uint)(saturate(sqrt(saturate(_2095))) * 255.0f)) << 16)) & 16711680)) | (int)(((int)((uint)(saturate(sqrt(saturate(_2097))) * 255.0f))) & 255)) | (int)((int)((uint)((uint)(saturate(select(_3055, 1.0f, 0.0f)) * 255.0f)) << 24))));
    }
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The direct beam's transmittance is converted to working space earlier in this shader, and the lit refraction result carrying it is converted a second time here; because the matrix rows sum to one that second pass only desaturates. On uses the single conversion, so low-sun light keeps the colour of the sky it arrives through, while every other term of the output is unchanged. Off is the exact vanilla double conversion. The gate is on the whole assignment because the in-scattering terms and the froxel term are summed in a single interleaved expression, so the second matrix application is not a separable sub-expression.
    _4266 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (((((((((min(60000.0f, _2756) * _4167) + _2374) + _3076) + 0.0f) + 0.0f) + ((_2095 * _317) * (((((_4156 + _4153) * _3059) + _3056) * _3054) + _3051))) + select(_248, ((_4159 * 4.0f) * _4163.x), 0.0f)) + (_4181.x * _318))) : (((((((((min(60000.0f, _2756) * _4167) + _2374) + (_3076 * 0.61312f)) + (_3077 * 0.33951f)) + (_3078 * 0.04737f)) + ((_2095 * _317) * (((((_4156 + _4153) * _3059) + _3056) * _3054) + _3051))) + select(_248, ((_4159 * 4.0f) * _4163.x), 0.0f)) + (_4181.x * _318)));
    _4267 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (((((((((min(60000.0f, _2757) * _4167) + _2375) + 0.0f) + _3077) + 0.0f) + ((_2096 * _317) * (((((_4157 + _4154) * _3060) + _3057) * _3054) + _3052))) + select(_248, ((_4160 * 4.0f) * _4163.y), 0.0f)) + (_4181.y * _318))) : (((((((((min(60000.0f, _2757) * _4167) + _2375) + (_3076 * 0.0702f)) + (_3077 * 0.91636f)) + (_3078 * 0.01345f)) + ((_2096 * _317) * (((((_4157 + _4154) * _3060) + _3057) * _3054) + _3052))) + select(_248, ((_4160 * 4.0f) * _4163.y), 0.0f)) + (_4181.y * _318)));
    _4268 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (((((((((min(60000.0f, _2758) * _4167) + _2376) + 0.0f) + 0.0f) + _3078) + ((_2097 * _317) * (((((_4158 + _4155) * _3061) + _3058) * _3054) + _3053))) + select(_248, ((_4161 * 4.0f) * _4163.z), 0.0f)) + (_4181.z * _318))) : (((((((((min(60000.0f, _2758) * _4167) + _2376) + (_3076 * 0.02062f)) + (_3077 * 0.10958f)) + (_3078 * 0.8698f)) + ((_2097 * _317) * (((((_4158 + _4155) * _3061) + _3058) * _3054) + _3053))) + select(_248, ((_4161 * 4.0f) * _4163.z), 0.0f)) + (_4181.z * _318)));
    // RenoDX: <<< [Patch: DirectLightMatrixFix]
    _4269 = 1.0f;  // [sem: _3__36__0__0__g_sceneColor_sampleLod_derived]
  }
  SV_Target.x = _4266;
  SV_Target.y = _4267;
  SV_Target.z = _4268;
  SV_Target.w = _4269;
  return SV_Target;
}
