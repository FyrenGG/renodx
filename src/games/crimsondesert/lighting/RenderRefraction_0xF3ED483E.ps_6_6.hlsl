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

Texture2D<float4> __3__36__0__0__g_dlssRRNormalRoughnessOpaque : register(t38, space36);

Texture2D<float> __3__36__0__0__g_depthHalf : register(t39, space36);

RWTexture2D<uint2> __3__38__0__1__g_depthOpaqueTintColorRefractedUAV : register(u0, space38);

RWTexture2D<float4> __3__38__0__1__g_dlssRRDiffuseAlbedoUAV : register(u1, space38);

RWTexture2D<float4> __3__38__0__1__g_dlssRRSpecularAlbedoUAV : register(u2, space38);

RWTexture2D<float4> __3__38__0__1__g_dlssRRNormalRoughnessUAV : register(u3, space38);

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
  uint _62;
  uint _63;
  float _65;
  float _68;
  float _70;
  float _71;
  float _73;
  float _74;
  float _75;
  float _76;
  float _78;
  float _79;
  float _80;
  float _81;
  float _83;
  float _84;
  float _85;
  float _86;
  float _88;
  float _89;
  float _90;
  float _91;
  float _107;
  float _108;
  float _109;
  float _110;
  float _112;
  float _113;
  float _114;
  float _115;
  float _116;
  float _117;
  float4 _119;
  uint2 _125;
  int _127;
  float _238;
  float _239;
  float _240;
  float _241;
  float _245;
  float _246;
  float _247;
  float _248;
  float _249;
  float _263;
  float _266;
  bool _267;
  float _311;
  float _321;
  float _322;
  float _418;
  float _419;
  float _420;
  float _421;
  float _422;
  float _423;
  float _445;
  float _446;
  float _447;
  float _538;
  float _539;
  int _597;
  int _598;
  int _599;
  float _630;
  float _631;
  float _632;
  float _633;
  float _634;
  float _635;
  int _887;
  float _923;
  float _924;
  float _925;
  float _926;
  int _927;
  int _966;
  float _1002;
  float _1003;
  float _1004;
  float _1005;
  int _1006;
  int _1007;
  int _1008;
  int _1060;
  float _1097;
  float _1098;
  float _1099;
  float _1100;
  int _1101;
  int _1102;
  int _1148;
  float _1179;
  float _1180;
  float _1181;
  float _1182;
  int _1183;
  int _1184;
  float _1203;
  float _1275;
  float _1291;
  float _1292;
  float _1293;
  float _1315;
  float _1347;
  float _1371;
  float _1429;
  float _1529;
  float _1530;
  float _1531;
  int _1574;
  int _1632;
  int _1711;
  int _1769;
  int _1771;
  int _1829;
  int _1887;
  float _1935;
  float _1936;
  float _1937;
  float _1938;
  float _1950;
  float _1951;
  float _1952;
  float _1953;
  float _2056;
  float _2067;
  float _2378;
  float _2379;
  float _2380;
  float _2555;
  float _2609;
  float _2701;
  float _2702;
  float _2703;
  float _2747;
  float _2748;
  float _2749;
  float _2760;
  float _2761;
  float _2762;
  float _2803;
  float _2825;
  float _2878;
  float _2879;
  float _2880;
  bool _2889;
  float _2890;
  float _2891;
  float _2892;
  float _2893;
  float _2923;
  float _2924;
  float _2925;
  int _2926;
  int _2927;
  int _2928;
  float _3020;
  float _3021;
  float _3055;
  float _3056;
  float _3057;
  float _3058;
  bool _3059;
  float _3060;
  float _3061;
  float _3062;
  float _3063;
  float _3064;
  float _3065;
  float _3080;
  float _3081;
  float _3082;
  float _3164;
  float _3165;
  float _3166;
  float _3323;
  float _3324;
  float _3325;
  float _3326;
  float _3327;
  float _3328;
  float _3329;
  float _3330;
  float _3331;
  float _3332;
  float _3333;
  float _3334;
  int _3484;
  float _3749;
  float _3750;
  float _3751;
  float _3752;
  float _3753;
  int _3754;
  float _3755;
  int _3786;
  int _3804;
  float _3805;
  float _3850;
  float _3851;
  float _3852;
  float _3853;
  float _3879;
  float _3880;
  float _3881;
  float _3882;
  float _3883;
  float _3884;
  float _3885;
  float _3886;
  float _3908;
  float _3917;
  float _3918;
  float _3919;
  float _3920;
  float _3978;
  float _3979;
  float _3980;
  int _4015;
  int _4073;
  float _4114;
  float _4119;
  float _4120;
  float _4121;
  float _4160;
  float _4161;
  float _4162;
  float _4163;
  float _4164;
  float _4165;
  float _4166;
  float _4167;
  float _4168;
  float _4169;
  float _4170;
  float _4171;
  float _4172;
  float _4369;
  float _4370;
  float _4371;
  float _4372;
  float _4385;
  float _4386;
  float _4387;
  float4 _132;
  uint4 _139;
  float4 _142;
  float _148;
  float _149;
  bool _153;
  float _163;
  float _164;
  float _165;
  float _167;
  float _168;
  float _169;
  float _170;
  float _183;
  float _184;
  float _187;
  float _188;
  float _192;
  float _194;
  float _195;
  float _196;
  float _197;
  float _199;
  float _202;
  float _204;
  float _216;
  float _220;
  float _224;
  float _226;
  float _232;
  float _233;
  float _234;
  float _235;
  bool _251;
  bool _252;
  float _253;
  float _276;
  float _277;
  float _278;
  float _279;
  float _280;
  float _281;
  float _283;
  float _284;
  float _286;
  float _287;
  float _291;
  float _295;
  float _296;
  float _297;
  float _300;
  float _301;
  float _302;
  float _305;
  float _312;
  int _325;
  int _326;
  float _331;
  float _332;
  float _342;
  float _343;
  float _353;
  float _354;
  float _356;
  float _357;
  float _358;
  float _359;
  float _361;
  float _362;
  float _363;
  float _364;
  float _366;
  float _367;
  float _368;
  float _369;
  float _371;
  float _372;
  float _373;
  float _374;
  float _390;
  float _391;
  float _392;
  float _393;
  float _395;
  float _396;
  float _397;
  float _398;
  float _399;
  float _405;
  float _406;
  float _407;
  float _408;
  float _409;
  float _424;
  float _429;
  float _437;
  float _454;
  float _462;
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
  float _482;
  float _483;
  float _484;
  float _496;
  float _505;
  float _508;
  float _510;
  float _532;
  float _544;
  float _548;
  float _549;
  float _550;
  int _553;
  int _554;
  float _559;
  float _560;
  uint _573;
  bool _580;
  uint2 _589;
  float _602;
  float _604;
  float _606;
  float _607;
  float _623;
  float4 _646;
  float _651;
  float _664;
  float _665;
  float _666;
  float _667;
  float _668;
  float _669;
  float _682;
  float _683;
  float _684;
  float _697;
  float _698;
  float _699;
  float _701;
  float _702;
  float _703;
  float _704;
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
  float _725;
  float _726;
  float _727;
  float _739;
  int _741;
  float _742;
  float _744;
  uint _754;
  uint _762;
  uint _770;
  uint _778;
  uint _786;
  uint _794;
  uint _802;
  uint _810;
  uint _818;
  uint _826;
  uint _834;
  uint _842;
  uint _850;
  uint _858;
  uint _866;
  uint _874;
  bool _876;
  float _902;
  float _903;
  float _904;
  float _905;
  bool _916;
  float _929;
  float _930;
  float _931;
  float _933;
  float _934;
  float _935;
  float _937;
  float _938;
  float _939;
  float _941;
  float _942;
  float _943;
  float _955;
  float _981;
  float _982;
  bool _993;
  bool _1009;
  float _1012;
  float _1013;
  float _1014;
  float _1016;
  float _1017;
  float _1018;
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
  float _1035;
  float _1036;
  float _1037;
  float _1049;
  float _1061;
  float _1062;
  float _1069;
  float _1071;
  float _1075;
  float _1076;
  float _1077;
  float _1078;
  bool _1089;
  float _1104;
  float _1105;
  float _1106;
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
  float _1123;
  float _1124;
  float _1125;
  float _1137;
  float _1159;
  float _1160;
  bool _1171;
  float _1187;
  float _1188;
  float _1205;
  float _1206;
  float _1207;
  float _1209;
  float _1210;
  float _1211;
  float _1213;
  float _1214;
  float _1215;
  float _1217;
  float _1218;
  float _1219;
  float _1223;
  float _1227;
  float _1231;
  float _1246;
  float4 _1250;
  float _1255;
  float _1260;
  float _1262;
  float _1269;
  float _1278;
  bool _1279;
  float _1282;
  float _1285;
  float _1286;
  float _1288;
  float _1289;
  float _1296;
  float _1300;
  float _1302;
  float _1306;
  float _1307;
  float _1310;
  float _1317;
  float _1322;
  float _1324;
  float _1332;
  float _1334;
  float _1338;
  float _1339;
  float _1342;
  float _1349;
  float _1354;
  float _1356;
  float _1362;
  float _1363;
  float _1364;
  float _1365;
  float _1373;
  float _1374;
  float _1380;
  float _1385;
  float _1387;
  float _1391;
  float _1399;
  float _1406;
  float2 _1434;
  int _1438;
  float _1451;
  float _1452;
  float _1456;
  float _1458;
  float _1474;
  float _1475;
  float _1476;
  float _1495;
  float _1497;
  float _1502;
  float _1510;
  float _1514;
  float _1517;
  float _1523;
  float _1544;
  float _1545;
  float _1553;
  float _1555;
  float _1562;
  float _1564;
  float _1566;
  float _1568;
  float _1570;
  float _1572;
  float4 _1576;
  float _1577;
  float _1578;
  float _1579;
  float _1580;
  float _1594;
  float _1595;
  float _1596;
  float4 _1604;
  float _1605;
  float _1606;
  float _1607;
  int _1614;
  int _1615;
  int _1616;
  int _1629;
  float _1636;
  float _1637;
  float _1638;
  float _1643;
  float _1644;
  float _1645;
  float _1646;
  float _1647;
  float _1648;
  float _1652;
  float _1653;
  float _1654;
  float _1656;
  float _1665;
  float4 _1668;
  float4 _1674;
  float _1690;
  float _1693;
  float _1695;
  float _1696;
  float _1697;
  int _1707;
  float4 _1713;
  float _1714;
  float _1715;
  float _1716;
  float _1717;
  float _1731;
  float _1732;
  float _1733;
  float4 _1741;
  float _1742;
  float _1743;
  float _1744;
  int _1751;
  int _1752;
  int _1753;
  int _1766;
  float _1777;
  float _1778;
  float _1779;
  float _1781;
  float _1790;
  float4 _1791;
  float4 _1796;
  float _1812;
  float _1815;
  float _1817;
  float _1818;
  float _1819;
  float4 _1831;
  float _1832;
  float _1833;
  float _1834;
  float _1835;
  float _1849;
  float _1850;
  float _1851;
  float4 _1859;
  float _1860;
  float _1861;
  float _1862;
  int _1869;
  int _1870;
  int _1871;
  int _1884;
  float _1891;
  float _1892;
  float _1893;
  float _1895;
  float _1904;
  float4 _1905;
  float4 _1910;
  float _1926;
  float _1929;
  float _1939;
  float _1955;
  float _1956;
  float _1957;
  float _1958;
  float _1960;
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
  float _1973;
  float _1975;
  float _1976;
  float _1977;
  float _1978;
  float _1980;
  float _1981;
  float _1982;
  float _1983;
  float _1985;
  float _1986;
  float _1987;
  float _1991;
  float _1992;
  float _1993;
  float _1995;
  float _1996;
  float _1997;
  float _2000;
  float _2001;
  float _2002;
  float _2030;
  float _2031;
  float _2032;
  float _2038;
  float _2068;
  float _2078;
  float _2079;
  float _2080;
  float _2081;
  float _2095;
  float _2099;
  float _2100;
  float _2101;
  float _2111;
  float _2112;
  float _2113;
  float _2115;
  float _2116;
  float _2117;
  float _2118;
  float _2119;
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
  float _2190;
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
  float _2509;
  float _2510;
  float _2511;
  float _2513;
  float _2514;
  float _2515;
  float _2516;
  int _2518;
  int _2519;
  int _2521;
  int _2522;
  float _2523;
  float _2524;
  float _2525;
  float _2531;
  float _2532;
  float _2533;
  float _2534;
  float _2535;
  bool _2536;
  float _2540;
  float _2556;
  float _2557;
  float _2562;
  float _2566;
  float _2567;
  float _2568;
  float _2570;
  float _2571;
  float _2572;
  float _2573;
  float _2574;
  float _2576;
  float _2578;
  float _2583;
  float _2584;
  float _2586;
  float _2601;
  float _2627;
  float _2628;
  float _2629;
  float _2630;
  float _2635;
  float _2636;
  float _2637;
  float _2638;
  float _2640;
  float _2644;
  float _2645;
  float _2646;
  float _2648;
  float _2649;
  float _2650;
  float _2651;
  float _2661;
  float _2664;
  float _2672;
  bool _2675;
  bool _2676;
  bool _2677;
  bool _2678;
  float _2695;
  float _2704;
  float _2705;
  float _2706;
  float _2708;
  float _2709;
  float _2710;
  float _2711;
  float _2712;
  float _2713;
  float _2717;
  float _2718;
  float _2720;
  float _2732;
  float _2739;
  float4 _2768;
  float _2777;
  float _2779;
  float _2781;
  float _2782;
  float _2804;
  float _2827;
  float _2829;
  float _2830;
  float _2831;
  float _2832;
  float _2847;
  float _2848;
  float4 _2851;
  float4 _2856;
  float _2862;
  float _2866;
  float _2867;
  float _2868;
  float _2869;
  bool _2883;
  int _2908;
  int _2909;
  float _2911;
  float _2913;
  float _2914;
  float _2915;
  int _2920;
  int _2929;
  float _2932;
  float _2938;
  float _2940;
  float _2944;
  bool _2945;
  float _2946;
  float _2954;
  float _2955;
  float _2956;
  float _2958;
  bool _2959;
  int _2961;
  int _2963;
  int _2964;
  int _2983;
  uint _2988;
  int _2989;
  int _2991;
  float _3003;
  float _3006;
  float _3011;
  float _3012;
  float _3024;
  float _3025;
  float4 _3027;
  float4 _3032;
  float _3069;
  int _3096;
  int _3097;
  uint _3104;
  float _3137;
  float _3138;
  float _3139;
  float _3140;
  float _3153;
  float _3154;
  float _3155;
  float _3156;
  float _3159;
  float _3168;
  float _3170;
  uint4 _3172;
  float _3179;
  float _3182;
  float _3186;
  float _3189;
  float _3193;
  float _3197;
  float _3198;
  float _3199;
  float _3215;
  float _3216;
  float _3217;
  bool _3220;
  float _3236;
  float _3237;
  float _3238;
  float _3240;
  float _3246;
  float _3247;
  float _3248;
  float _3250;
  float _3251;
  float _3252;
  float _3253;
  float _3255;
  float _3256;
  float _3257;
  float _3258;
  float _3260;
  float _3261;
  float _3262;
  float _3263;
  float _3265;
  float _3266;
  float _3267;
  float _3268;
  float _3284;
  float _3291;
  float _3314;
  float _3315;
  float _3316;
  float _3318;
  int _3340;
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
  uint _3471;
  uint _3489;
  float _3490;
  float _3501;
  float _3502;
  float _3507;
  float _3523;
  float _3524;
  float _3534;
  float _3537;
  float _3544;
  float _3547;
  float _3550;
  float _3551;
  float _3553;
  float _3556;
  float _3557;
  float _3558;
  float _3559;
  float _3568;
  float _3572;
  float _3576;
  float _3578;
  float _3579;
  float _3580;
  float _3581;
  float _3586;
  float _3590;
  float _3591;
  float _3592;
  float _3597;
  float _3610;
  float _3612;
  float _3614;
  float _3616;
  float _3618;
  float _3620;
  float _3624;
  float _3627;
  float _3633;
  float _3635;
  float _3636;
  float _3637;
  float _3638;
  float _3640;
  float _3641;
  float _3642;
  float _3643;
  float _3645;
  float _3646;
  float _3647;
  float _3648;
  float _3650;
  float _3651;
  float _3652;
  float _3653;
  float _3665;
  float _3669;
  float _3673;
  float _3674;
  float _3675;
  float _3691;
  float _3692;
  float _3693;
  float _3694;
  float _3698;
  float _3699;
  float _3711;
  float _3712;
  float _3718;
  float _3719;
  float _3728;
  float _3730;
  float _3732;
  float _3733;
  float _3740;
  float _3747;
  float _3756;
  uint _3764;
  float _3768;
  float _3770;
  float _3772;
  float _3777;
  bool _3783;
  int _3784;
  float _3796;
  bool _3810;
  float _3812;
  float _3813;
  float _3814;
  float _3821;
  float _3833;
  float _3834;
  float _3840;
  float _3855;
  float _3861;
  float _3873;
  float _3874;
  float _3887;
  bool _3895;
  float _3900;
  float _3901;
  float _3902;
  float _3903;
  float _3904;
  int _3905;
  float _3926;
  float _3927;
  float _3928;
  float _3940;
  float _3941;
  float _3942;
  float _3945;
  float _3946;
  float _3957;
  bool _3973;
  float _3992;
  float4 _4002;
  float4 _4010;
  float4 _4017;
  float _4018;
  float _4019;
  float _4020;
  float _4021;
  float _4035;
  float _4036;
  float _4037;
  float4 _4045;
  float _4046;
  float _4047;
  float _4048;
  int _4055;
  int _4056;
  int _4057;
  int _4070;
  float _4077;
  float _4078;
  float _4079;
  float _4084;
  float _4085;
  float _4086;
  float _4093;
  float _4097;
  float _4126;
  float2 _4144;
  float4 _4174;
  float _4178;
  float4 _4189;
  uint4 _4197;
  float _4203;
  float _4206;
  float _4210;
  float _4214;
  float _4215;
  float _4216;
  float4 _4236;
  float _4242;
  float _4243;
  float _4244;
  float _4245;
  float _4247;
  float _4255;
  float _4256;
  float _4257;
  float _4258;
  float _4260;
  float _4287;
  float _4375;
  float _4388;
  float _4389;
  float _4390;
  float _4391;
  float _4392;
  float _4393;
  int __loop_jump_target = -1;
  _62 = (uint)(SV_Position.x);
  _63 = (uint)(SV_Position.y);
  _65 = __3__36__0__0__g_depthTranslucent.Load(int3(_62, _63, 0));  // [sem: _3__36__0__0__g_depthTranslucent_load]
  _68 = (TEXCOORD.x * 2.0f) + -1.0f;
  _70 = 1.0f - (TEXCOORD.y * 2.0f);
  _71 = max(1e-07f, _65.x);  // [sem: _3__36__0__0__g_depthTranslucent_load_derived]
  _73 = _invViewProjRelative[0].x;
  _74 = _invViewProjRelative[1].x;
  _75 = _invViewProjRelative[2].x;
  _76 = _invViewProjRelative[3].x;
  _78 = _invViewProjRelative[0].y;
  _79 = _invViewProjRelative[1].y;
  _80 = _invViewProjRelative[2].y;
  _81 = _invViewProjRelative[3].y;
  _83 = _invViewProjRelative[0].z;
  _84 = _invViewProjRelative[1].z;
  _85 = _invViewProjRelative[2].z;
  _86 = _invViewProjRelative[3].z;
  _88 = _invViewProjRelative[0].w;
  _89 = _invViewProjRelative[1].w;
  _90 = _invViewProjRelative[2].w;
  _91 = _invViewProjRelative[3].w;
  _107 = mad(_86, _71, mad(_81, _70, (_76 * _68))) + _91;
  _108 = (mad(_83, _71, mad(_78, _70, (_73 * _68))) + _88) / _107;
  _109 = (mad(_84, _71, mad(_79, _70, (_74 * _68))) + _89) / _107;
  _110 = (mad(_85, _71, mad(_80, _70, (_75 * _68))) + _90) / _107;
  _112 = _viewPos.x;
  _113 = _viewPos.y;
  _114 = _viewPos.z;
  _115 = _112 + _108;
  _116 = _113 + _109;
  _117 = _114 + _110;
  _119 = __3__36__0__0__g_character.Load(int3(_62, _63, 0));  // [sem: _3__36__0__0__g_character_load]
  _125 = __3__36__0__0__g_stencilTranslucent.Load(int3(_62, _63, 0));  // [sem: _3__36__0__0__g_stencilTranslucent_load]
  _127 = _125.x & 127;  // [sem: _3__36__0__0__g_stencilTranslucent_load_derived]
  if (_127 == 61) {
    // [sem: _3__36__0__0__g_sceneColor_sampleLod]
    _132 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticPointMirror, float2(TEXCOORD.x, TEXCOORD.y), 0.0f);
    _4369 = _132.x;
    _4370 = _132.y;
    _4371 = _132.z;
    _4372 = _132.w;  // [sem: _3__36__0__0__g_sceneColor_sampleLod_derived]
  } else {
    _139 = __3__36__0__0__g_baseColor.Load(int3(_62, _63, 0));  // [sem: _3__36__0__0__g_baseColor_load]
    _142 = __3__36__0__0__g_normal.Load(int3(_62, _63, 0));  // [sem: _3__36__0__0__g_normal_load]
    _148 = (float)((uint)((uint)(_139.w & 255)));  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _149 = _148 * 0.003921569f;
    _153 = (((int)((uint)((_142.w * 3.0f) + 0.5f))) == 1);  // [sem: _3__36__0__0__g_normal_load_derived]
    _163 = (saturate(_142.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _164 = (saturate(_142.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _165 = (saturate(_142.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _167 = rsqrt(dot(float3(_163, _164, _165), float3(_163, _164, _165)));  // [sem: invLength]
    _168 = _167 * _163;
    _169 = _167 * _164;
    _170 = _165 * _167;
    bool __defer_137_237 = false;
    if ((_125.x & 126) == 24) {
      _232 = rsqrt(dot(float3(_168, _169, _170), float3(_168, _169, _170)));  // [sem: invLength]
      _233 = _232 * _168;
      _234 = _232 * _169;
      _235 = _232 * _170;
      if (!(_127 == 24)) {
        _238 = _233;
        _239 = _234;
        _240 = _235;
        _241 = _149;
        __defer_137_237 = true;
      } else {
        _245 = _233;
        _246 = _234;
        _247 = _235;
        _248 = _149;
        _249 = 1.0f;
      }
    } else {
      _183 = (((float)((uint)((uint)(((uint)((uint)(_139.w)) >> 8) & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _184 = (_148 * 0.007843138f) + -1.0f;
      _187 = (_183 + _184) * 0.5f;
      _188 = (_183 - _184) * 0.5f;
      _192 = (1.0f - abs(_187)) - abs(_188);
      _194 = rsqrt(dot(float3(_187, _188, _192), float3(_187, _188, _192)));  // [sem: invLength]
      _195 = _194 * _187;
      _196 = _194 * _188;
      _197 = _194 * _192;
      _199 = select((_170 >= 0.0f), 1.0f, -1.0f);
      _202 = -0.0f - (1.0f / (_199 + _170));
      _204 = (_168 * _169) * _202;
      _216 = mad(_197, _168, mad(_196, _204, (((((_168 * _168) * _199) * _202) + 1.0f) * _195)));
      _220 = mad(_197, _169, mad(_196, (((_169 * _169) * _202) + _199), ((_195 * _199) * _204)));
      _224 = mad(_197, _170, mad(_196, (-0.0f - _169), (-0.0f - ((_199 * _168) * _195))));
      _226 = rsqrt(dot(float3(_216, _220, _224), float3(_216, _220, _224)));  // [sem: invLength]
      _238 = (_226 * _216);
      _239 = (_226 * _220);
      _240 = (_226 * _224);
      _241 = (((float)((uint)((uint)(_139.z & 255)))) * 0.003921569f);
      __defer_137_237 = true;
    }
    if (__defer_137_237) {
      _245 = _238;
      _246 = _239;
      _247 = _240;
      _248 = _241;
      _249 = select((_127 == 25), 0.6f, 0.0f);
    }
    _251 = (_127 == 29);
    _252 = or(_251, _153);
    _253 = select(_252, 1.0f, 0.0f);
    bool __defer_244_262 = false;
    if (_153) {
      if (_251) {
        _263 = select(((((int)((uint)(_248 * 255.0f))) & 128) != 0), 1.0f, 0.0f);
        __defer_244_262 = true;
      } else {
        _266 = 0.0f;
        _267 = false;
      }
    } else {
      if (_251) {
        _263 = 0.0f;
        __defer_244_262 = true;
      } else {
        _266 = 0.0f;
        _267 = false;
      }
    }
    if (__defer_244_262) {
      _266 = _263;
      _267 = (_246 < 0.0f);
    }
    _276 = sqrt(((_109 * _109) + (_108 * _108)) + (_110 * _110));
    _277 = max(1e-05f, _276);
    _278 = (-0.0f - _108) / _277;
    _279 = (-0.0f - _109) / _277;
    _280 = (-0.0f - _110) / _277;
    _281 = dot(float3(_245, _246, _247), float3(_278, _279, _280));
    if (_251) {
      _283 = select(_267, 1.33f, 1.0f);
      _284 = select(_267, 1.0f, 1.33f);
      _286 = saturate(saturate(_281));  // [sem: expr_sat]
      _287 = _283 / _284;
      _291 = (_287 * _287) * (1.0f - (_286 * _286));
      if (!(_291 >= 1.0f)) {
        _295 = sqrt(1.0f - _291);
        _296 = _286 * _283;
        _297 = _295 * _284;
        _300 = (_296 - _297) / (_297 + _296);
        _301 = _286 * _284;
        _302 = _295 * _283;
        _305 = (_301 - _302) / (_302 + _301);
        _311 = (((_305 * _305) + (_300 * _300)) * 0.5f);
      } else {
        _311 = 1.0f;
      }
      _312 = 1.0f - _311;
      if (_267) {
        _321 = _312;
        _322 = max(((5.0f - (saturate(_276 * 0.015625f) * 4.0f)) * _311), 1.0f);
      } else {
        _321 = _312;
        _322 = 1.0f;
      }
    } else {
      _321 = 1.0f;
      _322 = 1.0f;
    }
    _325 = (int)(floor(TEXCOORD.x));
    _326 = (int)(floor(TEXCOORD.y));
    _331 = abs(TEXCOORD.x - ((float)((int)(_325))));
    _332 = abs(TEXCOORD.y - ((float)((int)(_326))));
    _342 = _bufferSizeAndInvSize.x;
    _343 = _bufferSizeAndInvSize.y;
    _353 = ((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(((int)(_342 * select(((_325 & 1) == 0), _331, (1.0f - _331)))), ((int)(select(((_326 & 1) == 0), _332, (1.0f - _332)) * _343)), 0)))).x) & 16777215)))) * 5.960465e-08f;
    _354 = max(1e-07f, _353);
    _356 = _invViewProjRelative[0].x;
    _357 = _invViewProjRelative[1].x;
    _358 = _invViewProjRelative[2].x;
    _359 = _invViewProjRelative[3].x;
    _361 = _invViewProjRelative[0].y;
    _362 = _invViewProjRelative[1].y;
    _363 = _invViewProjRelative[2].y;
    _364 = _invViewProjRelative[3].y;
    _366 = _invViewProjRelative[0].z;
    _367 = _invViewProjRelative[1].z;
    _368 = _invViewProjRelative[2].z;
    _369 = _invViewProjRelative[3].z;
    _371 = _invViewProjRelative[0].w;
    _372 = _invViewProjRelative[1].w;
    _373 = _invViewProjRelative[2].w;
    _374 = _invViewProjRelative[3].w;
    _390 = mad(_369, _354, mad(_364, _70, (_359 * _68))) + _374;
    _391 = (mad(_366, _354, mad(_361, _70, (_356 * _68))) + _371) / _390;
    _392 = (mad(_367, _354, mad(_362, _70, (_357 * _68))) + _372) / _390;
    _393 = (mad(_368, _354, mad(_363, _70, (_358 * _68))) + _373) / _390;
    _395 = _nearFarProj.x;
    _396 = _395 / _71;
    _397 = _108 - _391;
    _398 = _109 - _392;
    _399 = _110 - _393;
    _405 = sqrt(((_398 * _398) + (_397 * _397)) + (_399 * _399));
    _406 = -0.0f - _278;
    _407 = -0.0f - _279;
    _408 = -0.0f - _280;
    _409 = dot(float3(_406, _407, _408), float3(_245, _246, _247));
    if (_409 < 0.0f) {
      _418 = _245;
      _419 = _246;
      _420 = _247;
      _421 = (-0.0f - _409);
      _422 = 1.0f;
      _423 = 1.33f;
    } else {
      _418 = (-0.0f - _245);
      _419 = (-0.0f - _246);
      _420 = (-0.0f - _247);
      _421 = _409;
      _422 = 1.33f;
      _423 = 1.0f;
    }
    _424 = _422 / _423;
    _429 = 1.0f - ((_424 * _424) * (1.0f - (_421 * _421)));
    if (!(_429 < 0.0f)) {
      _437 = (_424 * _421) - sqrt(_429);
      _445 = ((_437 * _418) + (_424 * _406));
      _446 = ((_437 * _419) + (_424 * _407));
      _447 = ((_437 * _420) + (_424 * _408));
    } else {
      _445 = 0.0f;
      _446 = 0.0f;
      _447 = 0.0f;
    }
    _454 = max(0.001f, sqrt(((_446 * _446) + (_445 * _445)) + (_447 * _447)));
    if (_253 < 0.5f) {
      _462 = ((_405 - _248) * _253) + _248;
      _466 = ((_445 / _454) * _462) + _108;
      _467 = ((_446 / _454) * _462) + _109;
      _468 = ((_447 / _454) * _462) + _110;
      _470 = _viewProjRelative[0].x;
      _471 = _viewProjRelative[1].x;
      _472 = _viewProjRelative[3].x;
      _474 = _viewProjRelative[0].y;
      _475 = _viewProjRelative[1].y;
      _476 = _viewProjRelative[3].y;
      _478 = _viewProjRelative[0].z;
      _479 = _viewProjRelative[1].z;
      _480 = _viewProjRelative[3].z;
      _482 = _viewProjRelative[0].w;
      _483 = _viewProjRelative[1].w;
      _484 = _viewProjRelative[3].w;
      _496 = mad(_480, _468, mad(_476, _467, (_472 * _466))) + _484;
      _538 = ((((mad(_478, _468, mad(_474, _467, (_470 * _466))) + _482) / _496) * 0.5f) + 0.5f);
      _539 = (0.5f - (((mad(_479, _468, mad(_475, _467, (_471 * _466))) + _483) / _496) * 0.5f));
    } else {
      _505 = select((_170 >= 0.0f), 1.0f, -1.0f);
      _508 = -0.0f - (1.0f / (_505 + _170));
      _510 = (_168 * _169) * _508;
      _532 = saturate(_405 * 5.0f) * (0.33000004f / (_396 + 1.0f));  // [sem: expr_sat]
      _538 = ((_532 * min(max(dot(float3(_245, _246, _247), float3(((((_168 * _168) * _505) * _508) + 1.0f), (_510 * _505), (-0.0f - (_505 * _168)))), -0.2f), 0.2f)) + TEXCOORD.x);
      _539 = ((_532 * min(max(dot(float3(_245, _246, _247), float3(_510, (((_169 * _169) * _508) + _505), (-0.0f - _169))), -0.2f), 0.2f)) + TEXCOORD.y);
    }
    _544 = abs(_281) + 0.001f;
    _548 = _108 - ((_278 * _248) / _544);
    _549 = _109 - ((_279 * _248) / _544);
    _550 = _110 - ((_280 * _248) / _544);
    _553 = (int)(floor(_538));
    _554 = (int)(floor(_539));
    _559 = abs(_538 - ((float)((int)(_553))));
    _560 = abs(_539 - ((float)((int)(_554))));
    // [sem: _3__36__0__0__g_depthOpaque_load]
    _573 = __3__36__0__0__g_depthOpaque.Load(int3(((int)(select(((_553 & 1) == 0), _559, (1.0f - _559)) * _342)), ((int)(select(((_554 & 1) == 0), _560, (1.0f - _560)) * _343)), 0));
    _580 = (_127 == 24);
    [branch]
    if (_580) {
      // [sem: _3__36__0__0__g_waterNormalDepth_load]
      _589 = __3__36__0__0__g_waterNormalDepth.Load(int3(((int)((_538 * _342) + 0.5f)), ((int)((_539 * _343) + 0.5f)), 0));
      _597 = select(and((_589.x != 0), (_589.y != 0)), _589.y, _573.x);
      _598 = _589.x;  // [sem: _3__36__0__0__g_waterNormalDepth_load_derived]
      _599 = _589.y;  // [sem: _3__36__0__0__g_waterNormalDepth_load_derived]
    } else {
      _597 = _573.x;
      _598 = 0;  // [sem: _3__36__0__0__g_waterNormalDepth_load_derived]
      _599 = 0;  // [sem: _3__36__0__0__g_waterNormalDepth_load_derived]
    }
    _602 = ((float)((uint)((uint)(_597 & 16777215)))) * 5.960465e-08f;
    _604 = (_538 * 2.0f) + -1.0f;
    _606 = 1.0f - (_539 * 2.0f);
    _607 = max(1e-07f, _602);
    _623 = mad(_369, _607, mad(_364, _606, (_604 * _359))) + _374;
    if (!(!(_602 >= _65.x))) {
      _630 = TEXCOORD.x;
      _631 = TEXCOORD.y;
      _632 = _353;
      _633 = _391;
      _634 = _392;
      _635 = _393;
    } else {
      _630 = _538;
      _631 = _539;
      _632 = _602;
      _633 = ((mad(_366, _607, mad(_361, _606, (_604 * _356))) + _371) / _623);
      _634 = ((mad(_367, _607, mad(_362, _606, (_604 * _357))) + _372) / _623);
      _635 = ((mad(_368, _607, mad(_363, _606, (_604 * _358))) + _373) / _623);
    }
    _646 = __3__36__0__0__g_extinction.Load(int3(_62, _63, 0));  // [sem: _3__36__0__0__g_extinction_load]
    _651 = _646.w * 10.0f;  // [sem: _3__36__0__0__g_extinction_load_derived]
    _664 = _651 / (((max(0.001f, _646.x) + -1.0f) * _249) + 1.0f);
    _665 = _651 / (((max(0.001f, _646.y) + -1.0f) * _249) + 1.0f);
    _666 = _651 / (((max(0.001f, _646.z) + -1.0f) * _249) + 1.0f);
    _667 = _664 * _646.x;
    _668 = _665 * _646.y;
    _669 = _666 * _646.z;
    _682 = ((_665 * 0.33951f) + (_664 * 0.61312f)) + (_666 * 0.04737f);
    _683 = ((_665 * 0.91636f) + (_664 * 0.0702f)) + (_666 * 0.01345f);
    _684 = ((_665 * 0.10958f) + (_664 * 0.02062f)) + (_666 * 0.8698f);
    _697 = ((_668 * 0.33951f) + (_667 * 0.61312f)) + (_669 * 0.04737f);
    _698 = ((_668 * 0.91636f) + (_667 * 0.0702f)) + (_669 * 0.01345f);
    _699 = ((_668 * 0.10958f) + (_667 * 0.02062f)) + (_669 * 0.8698f);
    _701 = _viewPos.x;
    _702 = _viewPos.y;
    _703 = -0.0f - _702;
    _704 = _viewPos.z;
    _705 = _115 - _701;
    _706 = _116 - _702;
    _707 = _117 - _704;
    _709 = _dynmaicShadowSizeAndInvSize.y;
    _710 = _dynmaicShadowSizeAndInvSize.z;
    _711 = _dynmaicShadowSizeAndInvSize.w;
    _713 = _dynamicShadowProjRelativeTexScale[1][0].x;
    _714 = _dynamicShadowProjRelativeTexScale[1][1].x;
    _715 = _dynamicShadowProjRelativeTexScale[1][2].x;
    _717 = _dynamicShadowProjRelativeTexScale[1][0].y;
    _718 = _dynamicShadowProjRelativeTexScale[1][1].y;
    _719 = _dynamicShadowProjRelativeTexScale[1][2].y;
    _721 = _dynamicShadowProjRelativeTexScale[1][0].z;
    _722 = _dynamicShadowProjRelativeTexScale[1][1].z;
    _723 = _dynamicShadowProjRelativeTexScale[1][2].z;
    _725 = _dynamicShadowProjRelativeTexScale[1][0].w;
    _726 = _dynamicShadowProjRelativeTexScale[1][1].w;
    _727 = _dynamicShadowProjRelativeTexScale[1][2].w;
    _739 = mad(_723, _707, mad(_719, _706, (_715 * _705))) + _727;
    _741 = _frameNumber.x;
    _742 = (float)((uint)((uint)(_63)));
    _744 = (float)((uint)((uint)(_62)));
    _754 = (uint)((uint)((((int)((uint)((uint)((uint)(_741)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_741)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_741)) >> 5) + (int)(-939442524)))) + (uint)((uint)((_342 * _742) + _744));
    _762 = (uint)((uint)((((int)((uint)((uint)((uint)(_754)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_754)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_754)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_741));
    _770 = (uint)((uint)((((int)((uint)((uint)((uint)(_762)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_762)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_762)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_754));
    _778 = (uint)((uint)((((int)((uint)((uint)((uint)(_770)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_770)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_770)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_762));
    _786 = (uint)((uint)((((int)((uint)((uint)((uint)(_778)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_778)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_778)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_770));
    _794 = (uint)((uint)((((int)((uint)((uint)((uint)(_786)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_786)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_786)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_778));
    _802 = (uint)((uint)((((int)((uint)((uint)((uint)(_794)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_794)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_794)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_786));
    _810 = (uint)((uint)((((int)((uint)((uint)((uint)(_802)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_802)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_802)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_794));
    _818 = (uint)((uint)((((int)((uint)((uint)((uint)(_810)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_810)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_810)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_802));
    _826 = (uint)((uint)((((int)((uint)((uint)((uint)(_818)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_818)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_818)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_810));
    _834 = (uint)((uint)((((int)((uint)((uint)((uint)(_826)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_826)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_826)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_818));
    _842 = (uint)((uint)((((int)((uint)((uint)((uint)(_834)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_834)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_834)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_826));
    _850 = (uint)((uint)((((int)((uint)((uint)((uint)(_842)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_842)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_842)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_834));
    _858 = (uint)((uint)((((int)((uint)((uint)((uint)(_850)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_850)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_850)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_842));
    _866 = (uint)((uint)((((int)((uint)((uint)((uint)(_858)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_858)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_858)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_850));
    _874 = (uint)((uint)((((int)((uint)((uint)((uint)(_866)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_866)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_866)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_858));
    _876 = ((_866 & 16777215) == 0);
    if (_876) {
      _887 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_874)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_874)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_874)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_866))));
    } else {
      _887 = _866;
    }
    _902 = (mad(_721, _707, mad(_717, _706, (_713 * _705))) + _725) + (((_710 * 9.834767e-08f) * ((float)((uint)((uint)(((int)((uint)((uint)(_887)) * (uint)(48271))) & 16777215))))) - (_710 * 0.82500005f));
    _903 = (mad(_722, _707, mad(_718, _706, (_714 * _705))) + _726) + (((_711 * 9.834767e-08f) * ((float)((uint)((uint)(((int)((uint)((uint)(_887)) * (uint)(-1964877855))) & 16777215))))) - (_711 * 0.82500005f));
    _904 = 4.0f / _709;
    _905 = 1.0f - _904;
    if (!or(or((!(_902 >= _904)), (!(_902 <= _905))), (!(_903 <= _905)))) {
      _916 = and((_739 >= -1.0f), and((_739 <= 1.0f), (_903 >= _904)));
      _923 = select(_916, _902, 0.0f);
      _924 = select(_916, _903, 0.0f);
      _925 = select(_916, _739, 0.0f);
      _926 = select(_916, 2e-05f, 0.0f);
      _927 = ((int)(uint)(_916));
    } else {
      _923 = 0.0f;
      _924 = 0.0f;
      _925 = 0.0f;
      _926 = 0.0f;
      _927 = 0;
    }
    _929 = _dynamicShadowProjRelativeTexScale[0][0].x;
    _930 = _dynamicShadowProjRelativeTexScale[0][1].x;
    _931 = _dynamicShadowProjRelativeTexScale[0][2].x;
    _933 = _dynamicShadowProjRelativeTexScale[0][0].y;
    _934 = _dynamicShadowProjRelativeTexScale[0][1].y;
    _935 = _dynamicShadowProjRelativeTexScale[0][2].y;
    _937 = _dynamicShadowProjRelativeTexScale[0][0].z;
    _938 = _dynamicShadowProjRelativeTexScale[0][1].z;
    _939 = _dynamicShadowProjRelativeTexScale[0][2].z;
    _941 = _dynamicShadowProjRelativeTexScale[0][0].w;
    _942 = _dynamicShadowProjRelativeTexScale[0][1].w;
    _943 = _dynamicShadowProjRelativeTexScale[0][2].w;
    _955 = mad(_939, _707, mad(_935, _706, (_931 * _705))) + _943;
    if (_876) {
      _966 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_874)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_874)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_874)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_866))));
    } else {
      _966 = _866;
    }
    _981 = (mad(_937, _707, mad(_933, _706, (_929 * _705))) + _941) + (((_710 * 1.9669534e-07f) * ((float)((uint)((uint)(((int)((uint)((uint)(_966)) * (uint)(48271))) & 16777215))))) - (_710 * 1.6500001f));
    _982 = (mad(_938, _707, mad(_934, _706, (_930 * _705))) + _942) + (((_711 * 1.9669534e-07f) * ((float)((uint)((uint)(((int)((uint)((uint)(_966)) * (uint)(-1964877855))) & 16777215))))) - (_711 * 1.6500001f));
    if (!or(or((!(_981 >= _904)), (!(_981 <= _905))), (!(_982 <= _905)))) {
      _993 = and((_955 >= -1.0f), and((_955 <= 1.0f), (_982 >= _904)));
      _1002 = select(_993, _981, _923);
      _1003 = select(_993, _982, _924);
      _1004 = select(_993, _955, _925);
      _1005 = select(_993, 5e-06f, _926);
      _1006 = select(_993, 1, _927);
      _1007 = select(_993, 1, _927);
      _1008 = select(_993, 0, _927);
    } else {
      _1002 = _923;
      _1003 = _924;
      _1004 = _925;
      _1005 = _926;
      _1006 = _927;
      _1007 = _927;
      _1008 = _927;
    }
    _1009 = (_1007 == 0);
    [branch]
    if (_1009) {
      _1012 = _shadowSizeAndInvSize.y;
      _1013 = _shadowSizeAndInvSize.z;
      _1014 = _shadowSizeAndInvSize.w;
      _1016 = _staticShadowPosition[1].x;
      _1017 = _staticShadowPosition[1].y;
      _1018 = _staticShadowPosition[1].z;
      _1019 = _115 - _1016;
      _1020 = _116 - _1017;
      _1021 = _117 - _1018;
      _1023 = _shadowProjRelativeTexScale[1][0].x;
      _1024 = _shadowProjRelativeTexScale[1][1].x;
      _1025 = _shadowProjRelativeTexScale[1][2].x;
      _1027 = _shadowProjRelativeTexScale[1][0].y;
      _1028 = _shadowProjRelativeTexScale[1][1].y;
      _1029 = _shadowProjRelativeTexScale[1][2].y;
      _1031 = _shadowProjRelativeTexScale[1][0].z;
      _1032 = _shadowProjRelativeTexScale[1][1].z;
      _1033 = _shadowProjRelativeTexScale[1][2].z;
      _1035 = _shadowProjRelativeTexScale[1][0].w;
      _1036 = _shadowProjRelativeTexScale[1][1].w;
      _1037 = _shadowProjRelativeTexScale[1][2].w;
      _1049 = mad(_1033, _1021, mad(_1029, _1020, (_1025 * _1019))) + _1037;
      if (_876) {
        _1060 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_874)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_874)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_874)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_866))));
      } else {
        _1060 = _866;
      }
      _1061 = _1013 * 2.0f;
      _1062 = _1014 * 2.0f;
      _1069 = _1013 * 2.3841858e-07f;
      _1071 = _1014 * 2.3841858e-07f;
      _1075 = (mad(_1031, _1021, mad(_1027, _1020, (_1023 * _1019))) + _1035) + ((((float)((uint)((uint)(((int)((uint)((uint)(_1060)) * (uint)(48271))) & 16777215)))) * _1069) - _1061);
      _1076 = (mad(_1032, _1021, mad(_1028, _1020, (_1024 * _1019))) + _1036) + ((((float)((uint)((uint)(((int)((uint)((uint)(_1060)) * (uint)(-1964877855))) & 16777215)))) * _1071) - _1062);
      _1077 = 2.0f / _1012;
      _1078 = 1.0f - _1077;
      if (!or(or((!(_1075 >= _1077)), (!(_1075 <= _1078))), (!(_1076 <= _1078)))) {
        _1089 = and((_1049 >= 0.0001f), and((_1049 <= 1.0f), (_1076 >= _1077)));
        _1097 = select(_1089, _1075, _1002);
        _1098 = select(_1089, _1076, _1003);
        _1099 = select(_1089, _1049, _1004);
        _1100 = select(_1089, 0.0002f, _1005);
        _1101 = select(_1089, 1, _1006);
        _1102 = select(_1089, 1, _1008);
      } else {
        _1097 = _1002;
        _1098 = _1003;
        _1099 = _1004;
        _1100 = _1005;
        _1101 = _1006;
        _1102 = _1008;
      }
      _1104 = _staticShadowPosition[0].x;
      _1105 = _staticShadowPosition[0].y;
      _1106 = _staticShadowPosition[0].z;
      _1107 = _115 - _1104;
      _1108 = _116 - _1105;
      _1109 = _117 - _1106;
      _1111 = _shadowProjRelativeTexScale[0][0].x;
      _1112 = _shadowProjRelativeTexScale[0][1].x;
      _1113 = _shadowProjRelativeTexScale[0][2].x;
      _1115 = _shadowProjRelativeTexScale[0][0].y;
      _1116 = _shadowProjRelativeTexScale[0][1].y;
      _1117 = _shadowProjRelativeTexScale[0][2].y;
      _1119 = _shadowProjRelativeTexScale[0][0].z;
      _1120 = _shadowProjRelativeTexScale[0][1].z;
      _1121 = _shadowProjRelativeTexScale[0][2].z;
      _1123 = _shadowProjRelativeTexScale[0][0].w;
      _1124 = _shadowProjRelativeTexScale[0][1].w;
      _1125 = _shadowProjRelativeTexScale[0][2].w;
      _1137 = mad(_1121, _1109, mad(_1117, _1108, (_1113 * _1107))) + _1125;
      if (_876) {
        _1148 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_874)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_874)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_874)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_866))));
      } else {
        _1148 = _866;
      }
      _1159 = (mad(_1119, _1109, mad(_1115, _1108, (_1111 * _1107))) + _1123) + ((((float)((uint)((uint)(((int)((uint)((uint)(_1148)) * (uint)(48271))) & 16777215)))) * _1069) - _1061);
      _1160 = (mad(_1120, _1109, mad(_1116, _1108, (_1112 * _1107))) + _1124) + ((((float)((uint)((uint)(((int)((uint)((uint)(_1148)) * (uint)(-1964877855))) & 16777215)))) * _1071) - _1062);
      if (!or(or((!(_1159 >= _1077)), (!(_1159 <= _1078))), (!(_1160 <= _1078)))) {
        _1171 = and((_1137 >= 0.0001f), and((_1137 <= 1.0f), (_1160 >= _1077)));
        _1179 = select(_1171, _1159, _1097);
        _1180 = select(_1171, _1160, _1098);
        _1181 = select(_1171, _1137, _1099);
        _1182 = select(_1171, 0.0002f, _1100);
        _1183 = select(_1171, 1, _1101);
        _1184 = select(_1171, 0, _1102);
      } else {
        _1179 = _1097;
        _1180 = _1098;
        _1181 = _1099;
        _1182 = _1100;
        _1183 = _1101;
        _1184 = _1102;
      }
    } else {
      _1179 = _1002;
      _1180 = _1003;
      _1181 = _1004;
      _1182 = _1005;
      _1183 = _1006;
      _1184 = _1008;
    }
    [branch]
    if (!(_1183 == 0)) {
      _1187 = _1181 - _1182;
      _1188 = (float)((uint)((uint)(_1184)));
      if (_1009) {
        // [sem: expr_sat]
        _1203 = saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1179, _1180, _1188), _1187)).x));
      } else {
        // [sem: expr_sat]
        _1203 = saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1179, _1180, _1188), _1187)).x));
      }
    } else {
      _1203 = 1.0f;  // [sem: expr_sat]
    }
    _1205 = _terrainShadowProjRelativeTexScale[0].x;
    _1206 = _terrainShadowProjRelativeTexScale[1].x;
    _1207 = _terrainShadowProjRelativeTexScale[2].x;
    _1209 = _terrainShadowProjRelativeTexScale[0].y;
    _1210 = _terrainShadowProjRelativeTexScale[1].y;
    _1211 = _terrainShadowProjRelativeTexScale[2].y;
    _1213 = _terrainShadowProjRelativeTexScale[0].z;
    _1214 = _terrainShadowProjRelativeTexScale[1].z;
    _1215 = _terrainShadowProjRelativeTexScale[2].z;
    _1217 = _terrainShadowProjRelativeTexScale[0].w;
    _1218 = _terrainShadowProjRelativeTexScale[1].w;
    _1219 = _terrainShadowProjRelativeTexScale[2].w;
    _1223 = mad(_1213, _707, mad(_1209, _706, (_1205 * _705))) + _1217;
    _1227 = mad(_1214, _707, mad(_1210, _706, (_1206 * _705))) + _1218;
    _1231 = mad(_1215, _707, mad(_1211, _706, (_1207 * _705))) + _1219;
    if (saturate(_1223) == _1223) {
      if (and((_1231 >= 0.0001f), and((_1231 <= 1.0f), (saturate(_1227) == _1227)))) {
        _1246 = frac((_1223 * 1024.0f) + -0.5f);
        _1250 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_1223, _1227));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
        _1255 = _1231 + -0.005f;
        _1260 = select((_1250.w > _1255), 1.0f, 0.0f);
        _1262 = select((_1250.x > _1255), 1.0f, 0.0f);
        _1269 = ((select((_1250.z > _1255), 1.0f, 0.0f) - _1260) * _1246) + _1260;
        // [sem: expr_sat]
        _1275 = saturate((((((select((_1250.y > _1255), 1.0f, 0.0f) - _1262) * _1246) + _1262) - _1269) * frac((_1227 * 1024.0f) + -0.5f)) + _1269);
      } else {
        _1275 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _1275 = 1.0f;  // [sem: expr_sat]
    }
    _1278 = _sunDirection.y;
    _1279 = (_1278 > 0.0f);
    bool __branch_chain_1274;
    if (_1279) {
      __branch_chain_1274 = true;
    } else {
      _1282 = _moonDirection.y;
      if (_1278 > _1282) {
        __branch_chain_1274 = true;
      } else {
        __branch_chain_1274 = false;
      }
    }
    if (__branch_chain_1274) {
      _1285 = _sunDirection.x;
      _1286 = _sunDirection.z;
      _1291 = _1285;
      _1292 = _1278;
      _1293 = _1286;
    } else {
      _1288 = _moonDirection.x;
      _1289 = _moonDirection.z;
      _1291 = _1288;
      _1292 = _1282;
      _1293 = _1289;
    }
    bool __defer_1290_1298 = false;
    if (_1279) {
      __defer_1290_1298 = true;
    } else {
      _1296 = _moonDirection.y;
      if (_1278 > _1296) {
        __defer_1290_1298 = true;
      } else {
        _1332 = _precomputedAmbient7.w;
        _1334 = _underwaterLightExtinction;
        if (!(_1334 == 0.0f)) {
          _1338 = _atmosphereSeaBaseline;
          _1339 = _underwaterExtinctionStartDepth;
          _1342 = _underwaterExtinctionEndDepth;
          _1347 = saturate(((_703 - _1339) + _1338) / (_1342 - _1339));  // [sem: expr_sat]
        } else {
          _1347 = 0.0f;  // [sem: expr_sat]
        }
        _1349 = _underwatertExtinctionScale.x;
        _1354 = _exposure0.x;
        _1356 = _inverseExposureBoostMax;
        _1362 = _moonDirection.x;
        _1363 = _moonDirection.z;
        _1364 = _sunDirection.x;
        _1365 = _sunDirection.z;
        _1371 = ((exp2(((-0.0f - ((_1334 * _1347) * _1349)) / min(_1356, max(1.0f, _1354))) * 1.442695f) * _1332) * (0.5f - (dot(float3(_1364, _1278, _1365), float3(_1362, _1296, _1363)) * 0.5f)));
      }
    }
    if (__defer_1290_1298) {
      _1300 = _precomputedAmbient7.y;
      _1302 = _underwaterLightExtinction;
      if (!(_1302 == 0.0f)) {
        _1306 = _atmosphereSeaBaseline;
        _1307 = _underwaterExtinctionStartDepth;
        _1310 = _underwaterExtinctionEndDepth;
        _1315 = saturate(((_703 - _1307) + _1306) / (_1310 - _1307));  // [sem: expr_sat]
      } else {
        _1315 = 0.0f;  // [sem: expr_sat]
      }
      _1317 = _underwatertExtinctionScale.x;
      _1322 = _exposure0.x;
      _1324 = _inverseExposureBoostMax;
      _1371 = (exp2(((-0.0f - ((_1302 * _1315) * _1317)) / min(_1324, max(1.0f, _1322))) * 1.442695f) * _1300);
    }
    _1373 = _earthRadius;
    _1374 = _1373 + _116;
    _1380 = sqrt(((_117 * _117) + (_115 * _115)) + (_1374 * _1374));
    _1385 = dot(float3((_115 / _1380), (_1374 / _1380), (_117 / _1380)), float3(_1291, _1292, _1293));
    _1387 = _atmosphereThickness;
    _1391 = min(max(((_1380 - _1373) / _1387), 16.0f), (_1387 + -16.0f));
    _1399 = max(_1391, 0.0f);
    _1406 = (-0.0f - sqrt((_1399 + (_1373 * 2.0f)) * _1399)) / (_1399 + _1373);
    if (_1385 > _1406) {
      _1429 = ((exp2(log2(saturate((_1385 - _1406) / (1.0f - _1406))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _1429 = ((exp2(log2(saturate((_1406 - _1385) / (_1406 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
    _1434 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_1391 + -16.0f) / (_1387 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _1429), 0.0f);
    _1438 = _rayleighScatteringColor;
    _1451 = _mieAerosolDensity;
    _1452 = _mieAerosolAbsorption;
    _1456 = ((_1434.y * 2e-05f) * _1451) * (_1452 + 1.0f);
    _1458 = _ozoneRatio;
    _1474 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_1438)) >> 16) & 255)))) * 1.9607843e-07f) + (_1458 * 2.0556001e-06f)) * _1434.x) + _1456) * -1.442695f);
    _1475 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_1438)) >> 8) & 255)))) * 1.9607843e-07f) + (_1458 * 4.9788005e-06f)) * _1434.x) + _1456) * -1.442695f);
    _1476 = exp2(((((_1458 * 2.1360002e-07f) + (((float)((uint)((uint)(_1438 & 255)))) * 1.9607843e-07f)) * _1434.x) + _1456) * -1.442695f);
    _1495 = sqrt((_705 * _705) + (_707 * _707));
    _1497 = _cloudAltitude;
    _1502 = _1497 - (max(((_1495 * _1495) + -400000.0f), 0.0f) * 1e-06f);
    _1510 = _cloudThickness;
    _1514 = (_1510 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_1292 > 0.0f))) - (int)((int)(uint)((int)(_1292 < 0.0f)))))) * 0.5f))) + _1502;
    if (_116 < _1502) {
      _1517 = dot(float3(0.0f, 1.0f, 0.0f), float3(_1291, _1292, _1293));
      _1523 = select((abs(_1517) < 1e-08f), 1e+08f, ((_1514 - dot(float3(0.0f, 1.0f, 0.0f), float3(_115, _116, _117))) / _1517));
      _1529 = ((_1523 * _1291) + _115);
      _1530 = _1514;
      _1531 = ((_1523 * _1293) + _117);
    } else {
      _1529 = _115;
      _1530 = _116;
      _1531 = _117;
    }
    _1544 = _cloudScatteringCoefficient;
    _1545 = _distanceScale;
    _1553 = saturate(abs(_1292) * 4.0f);  // [sem: expr_sat]
    _1555 = (_1553 * _1553) * exp2(((_1545 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3((((_1529 - _701) * 5e-05f) + 0.5f), ((_1530 - _1497) / _1510), (((_1531 - _704) * 5e-05f) + 0.5f)), 0.0f)).x)) * (_1544 / _1545));
    _1562 = ((1.0f - _1555) * saturate(((_116 - _1497) - _1510) * 0.1f)) + _1555;
    _1564 = _cubemapViewPosRelative.w;
    _1566 = _1564 * (_1371 * min(_1203, _1275));
    _1568 = (_1566 * (((_1475 * 0.33951f) + (_1474 * 0.61312f)) + (_1476 * 0.04737f))) * _1562;
    _1570 = (_1566 * (((_1475 * 0.91636f) + (_1474 * 0.0702f)) + (_1476 * 0.01345f))) * _1562;
    _1572 = (_1566 * (((_1475 * 0.10958f) + (_1474 * 0.02062f)) + (_1476 * 0.8698f))) * _1562;
    _1574 = 0;
    while(true) {
      _1576 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1574) + (int)(20)))];
      _1577 = _1576.x;
      _1578 = _1576.y;
      _1579 = _1576.z;
      _1580 = _1576.w;
      _1594 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
      _1595 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
      _1596 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
      _1604 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1574) + (int)(36)))];
      _1605 = _1604.x;
      _1606 = _1604.y;
      _1607 = _1604.z;
      _1614 = (int)(floor(((_1594 + _108) * _1580) + _1605));
      _1615 = (int)(floor(((_1595 + _109) * _1580) + _1606));
      _1616 = (int)(floor(((_1596 + _110) * _1580) + _1607));
      if (!and(and(and(((int)_1614 >= (int)((int)(_1577 + -63.0f))), ((int)_1614 < (int)((int)(_1577 + 63.0f)))), and(((int)_1615 >= (int)((int)(_1578 + -31.0f))), ((int)_1615 < (int)((int)(_1578 + 31.0f))))), and(((int)_1616 >= (int)((int)(_1579 + -63.0f))), ((int)_1616 < (int)((int)(_1579 + 63.0f)))))) {
        _1629 = (int)(_1574) + (int)(1);
        if ((uint)_1629 < (uint)8) {
          _1574 = _1629;
          continue;
        } else {
          _1632 = -10000;
        }
      } else {
        _1632 = _1574;
      }
      break;
      break;
    }
    if ((uint)_1632 < (uint)3) {
      _1636 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.x;
      _1637 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.y;
      _1638 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.z;
      _1643 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x;
      _1644 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y;
      _1645 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z;
      _1646 = (_1636 * _108) + _1643;
      _1647 = (_1637 * _109) + _1644;
      _1648 = (_1638 * _110) + _1645;
      _1652 = 1.0f / ((float)((uint)((uint)(1) << (_1632 & 31))));
      _1653 = _1646 * _1652;
      _1654 = _1647 * _1652;
      _1656 = frac(_1648 * _1652);
      _1665 = ((((float)((uint)((uint)((uint)(_1632)) * (uint)(66)))) + 1.0f) + ((select((_1656 < 0.0f), 1.0f, 0.0f) + _1656) * 64.0f)) * 0.003787879f;
      // [sem: _3__36__0__1__g_indirectCacheVoxels_sampleLod]
      _1668 = __3__36__0__1__g_indirectCacheVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1653, _1654, _1665), 0.0f);
      // [sem: _3__36__0__1__g_indirectCacheChromaVoxels_sampleLod]
      _1674 = __3__36__0__1__g_indirectCacheChromaVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1653, _1654, _1665), 0.0f);
      _1690 = (max(0.0f, ((sqrt(((_1668.y * _1668.y) + (_1668.z * _1668.z)) + (_1668.w * _1668.w)) * 1.0233277f) + (_1668.x * 0.88622755f))) * 1.3333309f) - (_1674.y * 0.5f);
      _1693 = _1690 - (_1674.x * 0.5f);
      _1695 = max(0.0f, (_1693 + _1674.x));
      _1696 = max(0.0f, (_1690 + _1674.y));
      _1697 = max(0.0f, _1693);
      [branch]
      if (and((_1674.z == 0.0f), and(and((_1695 == 0.0f), (_1696 == 0.0f)), (_1697 == 0.0f)))) {
        _1707 = min((int)(3), (int)(((int)(_1632) + (int)(1))));
        if ((uint)_1707 < (uint)8) {
          _1711 = _1707;
          while(true) {
            _1713 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_1711)) + (uint)(20)))];
            _1714 = _1713.x;
            _1715 = _1713.y;
            _1716 = _1713.z;
            _1717 = _1713.w;
            _1731 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
            _1732 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
            _1733 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
            _1741 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_1711)) + (uint)(36)))];
            _1742 = _1741.x;
            _1743 = _1741.y;
            _1744 = _1741.z;
            _1751 = (int)(floor(((_1731 + _108) * _1717) + _1742));
            _1752 = (int)(floor(((_1732 + _109) * _1717) + _1743));
            _1753 = (int)(floor(((_1733 + _110) * _1717) + _1744));
            if (!and(and(and(((int)_1751 >= (int)((int)(_1714 + -63.0f))), ((int)_1751 < (int)((int)(_1714 + 63.0f)))), and(((int)_1752 >= (int)((int)(_1715 + -31.0f))), ((int)_1752 < (int)((int)(_1715 + 31.0f))))), and(((int)_1753 >= (int)((int)(_1716 + -63.0f))), ((int)_1753 < (int)((int)(_1716 + 63.0f)))))) {
              _1766 = (int)(_1711) + (int)(1);
              if ((uint)_1766 < (uint)8) {
                _1711 = _1766;
                continue;
              } else {
                _1769 = -10000;
              }
            } else {
              _1769 = _1711;
            }
            _1771 = _1769;
            break;
          }
        } else {
          _1771 = -10000;
        }
        if ((uint)_1771 < (uint)4) {
          _1777 = 1.0f / ((float)((uint)((uint)(1) << (_1771 & 31))));
          _1778 = _1777 * _1646;
          _1779 = _1777 * _1647;
          _1781 = frac(_1777 * _1648);
          _1790 = ((((float)((uint)((uint)((uint)(_1771)) * (uint)(66)))) + 1.0f) + ((select((_1781 < 0.0f), 1.0f, 0.0f) + _1781) * 64.0f)) * 0.003787879f;
          // [sem: _3__36__0__1__g_indirectCacheVoxels_sampleLod]
          _1791 = __3__36__0__1__g_indirectCacheVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1778, _1779, _1790), 0.0f);
          // [sem: _3__36__0__1__g_indirectCacheChromaVoxels_sampleLod]
          _1796 = __3__36__0__1__g_indirectCacheChromaVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1778, _1779, _1790), 0.0f);
          _1812 = (max(0.0f, ((sqrt(((_1791.y * _1791.y) + (_1791.z * _1791.z)) + (_1791.w * _1791.w)) * 1.0233277f) + (_1791.x * 0.88622755f))) * 1.3333309f) - (_1796.y * 0.5f);
          _1815 = _1812 - (_1796.x * 0.5f);
          _1817 = max(0.0f, (_1815 + _1796.x));
          _1818 = max(0.0f, (_1812 + _1796.y));
          _1819 = max(0.0f, _1815);
          if (and((_1796.z == 0.0f), and(and((_1817 == 0.0f), (_1818 == 0.0f)), (_1819 == 0.0f)))) {
            _1829 = 3;
            while(true) {
              _1831 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1829) + (int)(20)))];
              _1832 = _1831.x;
              _1833 = _1831.y;
              _1834 = _1831.z;
              _1835 = _1831.w;
              _1849 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
              _1850 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
              _1851 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
              _1859 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1829) + (int)(36)))];
              _1860 = _1859.x;
              _1861 = _1859.y;
              _1862 = _1859.z;
              _1869 = (int)(floor(((_1849 + _108) * _1835) + _1860));
              _1870 = (int)(floor(((_1850 + _109) * _1835) + _1861));
              _1871 = (int)(floor(((_1851 + _110) * _1835) + _1862));
              if (!and(and(and(((int)_1869 >= (int)((int)(_1832 + -63.0f))), ((int)_1869 < (int)((int)(_1832 + 63.0f)))), and(((int)_1870 >= (int)((int)(_1833 + -31.0f))), ((int)_1870 < (int)((int)(_1833 + 31.0f))))), and(((int)_1871 >= (int)((int)(_1834 + -63.0f))), ((int)_1871 < (int)((int)(_1834 + 63.0f)))))) {
                _1884 = (int)(_1829) + (int)(1);
                if ((uint)_1884 < (uint)8) {
                  _1829 = _1884;
                  continue;
                } else {
                  _1887 = -10000;
                }
              } else {
                _1887 = _1829;
              }
              break;
              break;
            }
            _1891 = 1.0f / ((float)((uint)((uint)(1) << (_1887 & 31))));
            _1892 = _1891 * _1646;
            _1893 = _1891 * _1647;
            _1895 = frac(_1891 * _1648);
            _1904 = ((((float)((uint)((uint)((uint)(_1887)) * (uint)(66)))) + 1.0f) + ((select((_1895 < 0.0f), 1.0f, 0.0f) + _1895) * 64.0f)) * 0.003787879f;
            // [sem: _3__36__0__1__g_indirectCacheVoxels_sampleLod]
            _1905 = __3__36__0__1__g_indirectCacheVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1892, _1893, _1904), 0.0f);
            // [sem: _3__36__0__1__g_indirectCacheChromaVoxels_sampleLod]
            _1910 = __3__36__0__1__g_indirectCacheChromaVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1892, _1893, _1904), 0.0f);
            _1926 = (max(0.0f, ((sqrt(((_1905.y * _1905.y) + (_1905.z * _1905.z)) + (_1905.w * _1905.w)) * 1.0233277f) + (_1905.x * 0.88622755f))) * 1.3333309f) - (_1910.y * 0.5f);
            _1929 = _1926 - (_1910.x * 0.5f);
            _1935 = max(0.0f, (_1929 + _1910.x));
            _1936 = max(0.0f, (_1926 + _1910.y));
            _1937 = max(0.0f, _1929);
            _1938 = _1910.z;
          } else {
            _1935 = _1817;
            _1936 = _1818;
            _1937 = _1819;
            _1938 = _1796.z;
          }
        } else {
          _1935 = _1695;
          _1936 = _1696;
          _1937 = _1697;
          _1938 = _1674.z;
        }
      } else {
        _1935 = _1695;
        _1936 = _1696;
        _1937 = _1697;
        _1938 = _1674.z;
      }
      _1939 = max(0.01f, _1938);
      _1950 = ((_1935 / _1939) * 3.1415927f);
      _1951 = ((_1936 / _1939) * 3.1415927f);
      _1952 = ((_1937 / _1939) * 3.1415927f);
      _1953 = saturate((_396 + -64.0f) * 0.0078125f);  // [sem: expr_sat]
    } else {
      _1950 = 0.0f;
      _1951 = 0.0f;
      _1952 = 0.0f;
      _1953 = 1.0f;  // [sem: expr_sat]
    }
    _1955 = _precomputedAmbient0.x;
    _1956 = _precomputedAmbient0.y;
    _1957 = _precomputedAmbient0.z;
    _1958 = _precomputedAmbient0.w;
    _1960 = _precomputedAmbient1.x;
    _1961 = _precomputedAmbient1.y;
    _1962 = _precomputedAmbient1.z;
    _1963 = _precomputedAmbient1.w;
    _1965 = _precomputedAmbient2.x;
    _1966 = _precomputedAmbient2.y;
    _1967 = _precomputedAmbient2.z;
    _1968 = _precomputedAmbient2.w;
    _1970 = _precomputedAmbient3.x;
    _1971 = _precomputedAmbient3.y;
    _1972 = _precomputedAmbient3.z;
    _1973 = _precomputedAmbient3.w;
    _1975 = _precomputedAmbient4.x;
    _1976 = _precomputedAmbient4.y;
    _1977 = _precomputedAmbient4.z;
    _1978 = _precomputedAmbient4.w;
    _1980 = _precomputedAmbient5.x;
    _1981 = _precomputedAmbient5.y;
    _1982 = _precomputedAmbient5.z;
    _1983 = _precomputedAmbient5.w;
    _1985 = _precomputedAmbient6.x;
    _1986 = _precomputedAmbient6.y;
    _1987 = _precomputedAmbient6.z;
    _1991 = _246 * -1.0233277f;
    _1992 = _247 * 1.0233277f;
    _1993 = _245 * -1.0233277f;
    _1995 = (_245 * 0.8580852f) * _246;
    _1996 = _247 * -0.8580852f;
    _1997 = _1996 * _246;
    _2000 = ((_247 * _247) * 0.74312484f) + -0.24770829f;
    _2001 = _1996 * _245;
    _2002 = ((_245 * _245) - (_246 * _246)) * 0.4290426f;
    _2030 = _108 - (_548 + (_253 * (_633 - _548)));
    _2031 = _109 - (_549 + (_253 * (_634 - _549)));
    _2032 = _110 - (_550 + (_253 * (_635 - _550)));
    _2038 = sqrt(((_2031 * _2031) + (_2030 * _2030)) + (_2032 * _2032));
    if (_276 > 5000.0f) {
      _2056 = (((saturate(max((_276 + -5000.0f), 0.0f) * 0.001f) * 10.0f) * exp2(log2(frac(sin(dot(float2(_68, _70), float2(127.1f, 311.7f))) * 437.545f)) * 0.45454544f)) + _2038);
    } else {
      _2056 = _2038;
    }
    if (_252) {
      _2067 = ((saturate(_2056 * 10.0f) * ((_248 - _2056) + ((_2056 - _248) * ((float)((bool)(_153)))))) + _2056);
    } else {
      _2067 = _2056;
    }
    _2068 = _2067 * 2.0f;
    _2078 = -0.0f - max(1e-05f, ((_2068 * _682) / _2067));
    _2079 = -0.0f - max(1e-05f, ((_2068 * _683) / _2067));
    _2080 = -0.0f - max(1e-05f, ((_2068 * _684) / _2067));
    _2081 = _2067 * 1.442695f;
    _2095 = max(1e-05f, _2067) * -1.442695f;
    _2099 = exp2(_2095 * _682);
    _2100 = exp2(_2095 * _683);
    _2101 = exp2(_2095 * _684);
    _2111 = _1291 + _278;
    _2112 = _1292 + _279;
    _2113 = _1293 + _280;
    _2115 = rsqrt(dot(float3(_2111, _2112, _2113), float3(_2111, _2112, _2113)));  // [sem: invLength]
    _2116 = _2115 * _2111;
    _2117 = _2115 * _2112;
    _2118 = _2115 * _2113;
    _2119 = dot(float3(_245, _246, _247), float3(_1291, _1292, _1293));
    _2120 = dot(float3(_245, _246, _247), float3(_2116, _2117, _2118));
    _2122 = dot(float3(_406, _407, _408), float3(_1291, _1292, _1293));
    _2124 = (_2122 * _2122) + 1.0f;
    _2125 = _2122 * 0.5f;
    _2138 = max(((_2124 / exp2(log2(1.0625f - _2125) * 1.5f)) * 0.054257367f), ((_2124 / exp2(log2(_2125 + 1.0625f) * 1.5f)) * 0.054257367f));
    _2141 = saturate(1.0f - saturate(dot(float3(_278, _279, _280), float3(_2116, _2117, _2118))));  // [sem: expr_sat]
    _2142 = _2141 * _2141;
    _2144 = (_2142 * _2142) * _2141;
    _2152 = (((dot(float3(_278, _279, _280), float3(_1291, _1292, _1293)) * 0.5f) + 0.5f) * _2067) + _2067;
    _2162 = -0.0f - max(1e-05f, ((_2152 * _682) / _2067));
    _2163 = -0.0f - max(1e-05f, ((_2152 * _683) / _2067));
    _2164 = -0.0f - max(1e-05f, ((_2152 * _684) / _2067));
    _2190 = (_281 * 0.9996f) + 0.0004f;
    _2199 = 1.0f - ((_2120 * _2120) * 0.9999998f);
    _2212 = -0.0f - min(0.0f, (-0.0f - ((((_697 * 0.2572201f) * (((max(0.0f, ((dot(float4(_1995, _1997, _2000, _2001), float4(_1960, _1961, _1962, _1963)) + dot(float4(0.88622755f, _1991, _1992, _1993), float4(_1955, _1956, _1957, _1958))) + (_1985 * _2002))) - _1950) * _1953) + _1950)) * ((exp2(_2081 * _2078) + -1.0f) / _2078)) + (((_1568 * _697) * _2138) * ((exp2(_2081 * _2162) + -1.0f) / _2162)))));
    _2213 = -0.0f - min(0.0f, (-0.0f - ((((_698 * 0.2572201f) * (((max(0.0f, ((dot(float4(0.88622755f, _1991, _1992, _1993), float4(_1965, _1966, _1967, _1968)) + (_1986 * _2002)) + dot(float4(_1995, _1997, _2000, _2001), float4(_1970, _1971, _1972, _1973)))) - _1951) * _1953) + _1951)) * ((exp2(_2081 * _2079) + -1.0f) / _2079)) + (((_1570 * _698) * _2138) * ((exp2(_2081 * _2163) + -1.0f) / _2163)))));
    _2214 = -0.0f - min(0.0f, (-0.0f - ((((_699 * 0.2572201f) * (((max(0.0f, ((dot(float4(0.88622755f, _1991, _1992, _1993), float4(_1975, _1976, _1977, _1978)) + (_1987 * _2002)) + dot(float4(_1995, _1997, _2000, _2001), float4(_1980, _1981, _1982, _1983)))) - _1952) * _1953) + _1952)) * ((exp2(_2081 * _2080) + -1.0f) / _2080)) + (((_1572 * _699) * _2138) * ((exp2(_2081 * _2164) + -1.0f) / _2164)))));
    _2216 = -0.0f - (saturate(_2119) * max((((0.5f / ((((_2119 * 0.9996f) + 0.0004f) * _281) + (_2119 * _2190))) * (lerp(_2144, 1.0f, 0.04f))) * (5.0929575e-08f / (_2199 * _2199))), 0.0f));
    _2220 = min(0.0f, (_1568 * _2216));
    _2221 = min(0.0f, (_1570 * _2216));
    _2222 = min(0.0f, (_1572 * _2216));
    _2223 = -0.0f - _2220;
    _2224 = -0.0f - _2221;
    _2225 = -0.0f - _2222;
    if (_267) {
      _2227 = (_246 < 0.0f);
      _2231 = select(_2227, (-0.0f - _245), _245);
      _2232 = select(_2227, (-0.0f - _246), _246);
      _2233 = select(_2227, (-0.0f - _247), _247);
      _2234 = (_169 < 0.0f);
      _2238 = select(_2234, (-0.0f - _168), _168);
      _2239 = select(_2234, (-0.0f - _169), _169);
      _2240 = select(_2234, (-0.0f - _170), _170);
      _2241 = -0.0f - _1291;
      _2242 = -0.0f - _1292;
      _2243 = -0.0f - _1293;
      _2244 = dot(float3(_2241, _2242, _2243), float3(_2231, _2232, _2233));
      _2248 = 1.0f - ((1.0f - (_2244 * _2244)) * 0.5627814f);
      _2249 = (_2248 >= 0.0f);
      _2250 = _1291 * -0.7501876f;
      _2251 = _1292 * -0.7501876f;
      _2252 = _1293 * -0.7501876f;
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
      _2297 = (_2293 * _1293) - (_2294 * _1292);
      _2300 = (_2294 * _1291) - (_2292 * _1293);
      _2303 = (_2292 * _1292) - (_2293 * _1291);
      _2306 = min(max(dot(float3(_2292, _2293, _2294), float3(_1291, _1292, _1293)), -0.999f), 1.0f);
      _2316 = dot(float3(_2297, _2300, _2303), float3(_2288, _2289, _2290));
      _2320 = _2306 + 1.0f;
      _2326 = ((((_2297 * _2316) / _2320) + (_2306 * _2288)) - (_2303 * _2289)) + (_2300 * _2290);
      _2329 = ((((_2300 * _2316) / _2320) + (_2306 * _2289)) - (_2297 * _2290)) + (_2303 * _2288);
      _2332 = (((_2306 * _2290) - (_2300 * _2288)) + (_2297 * _2289)) + ((_2303 * _2316) / _2320);
      _2334 = rsqrt(dot(float3(_2326, _2329, _2332), float3(_2326, _2329, _2332)));  // [sem: invLength]
      _2339 = saturate(dot(float3(_406, _407, _408), float3((_2326 * _2334), (_2329 * _2334), (_2332 * _2334))));  // [sem: expr_sat]
      _2342 = saturate((_1292 + -0.02f) * 7.692307f);  // [sem: expr_sat]
      _2349 = saturate((_2339 + -0.992f) * 133.33347f);  // [sem: expr_sat]
      _2354 = saturate((_2339 + -0.9f) * 10.869564f);  // [sem: expr_sat]
      _2359 = saturate((_2339 + -0.82f) * 6.249999f);  // [sem: expr_sat]
      _2373 = ((_2342 * _2342) * (3.0f - (_2342 * 2.0f))) * (((((_2354 * _2354) * 0.012f) * (3.0f - (_2354 * 2.0f))) + (((_2349 * _2349) * 0.075f) * (3.0f - (_2349 * 2.0f)))) + (((_2359 * _2359) * 0.025f) * (3.0f - (_2359 * 2.0f))));
      _2378 = (_2373 * _1568);
      _2379 = (_2373 * _1570);
      _2380 = (_2373 * _1572);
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
    _2421 = (int)(floor(_2415 * (_744 + 1.0f)));
    _2422 = (int)(floor(_2417 * (_742 + 1.0f)));
    if ((((int)(_63) | (int)(_62)) & 1) == 0) {
      [branch]
      if (and((_2422 != ((int)(floor(_2417 * (_742 + -1.0f))))), (_2421 != ((int)(floor(_2415 * (_744 + -1.0f))))))) {
        _2445 = log2(((((_2384 + _2381) + _2390) + _2396) * 0.25f) + 1.0f) * 0.30103f;
        _2446 = log2(((((_2385 + _2382) + _2391) + _2397) * 0.25f) + 1.0f) * 0.30103f;
        _2447 = log2(((((_2386 + _2383) + _2392) + _2398) * 0.25f) + 1.0f) * 0.30103f;
        __3__38__0__1__g_glareSourceSpecularUAV[int2(_2421, _2422)] = float3((_2445 * _2445), (_2446 * _2446), (_2447 * _2447));
      }
    }
    _2453 = _2220 * -20.0f;
    _2454 = _2221 * -20.0f;
    _2455 = _2222 * -20.0f;
    _2456 = select(_251, _2453, _2223);
    _2457 = select(_251, _2454, _2224);
    _2458 = select(_251, _2455, _2225);
    if (_251) {
      _2461 = _tiledRadianceCacheParams.x;
      _2464 = _bufferSizeAndInvSize.x;
      _2465 = _bufferSizeAndInvSize.y;
      _2471 = _viewPos.x;
      _2472 = _viewPos.y;
      _2473 = _viewPos.z;
      _2474 = _115 - _2471;
      _2475 = _116 - _2472;
      _2476 = _117 - _2473;
      _2479 = asint(__3__37__0__0__g_structureCounterBuffer.Load(4));
      _2486 = _exposure2.x;
      _2488 = ((int)((uint)(_2461))) & 31;
      // [sem: _3__36__0__0__g_manyLightsHitData_load]
      _2492 = __3__36__0__0__g_manyLightsHitData.Load(int3(((int)((int)(_2464 * TEXCOORD.x)) >> _2488), ((int)((int)(_2465 * TEXCOORD.y)) >> _2488), 0));
      _2499 = select((((int)(_2492.x) | (int)(_2492.y)) != 0), (((uint)((uint)(_2492.x)) >> 16) & 32767), 32767);
      if (and((_2499 != 32767), ((uint)_2499 < (uint)_2479))) {
        _2509 = __3__37__0__0__g_manyLightsDataBuffer[_2499]._position.x;
        _2510 = __3__37__0__0__g_manyLightsDataBuffer[_2499]._position.y;
        _2511 = __3__37__0__0__g_manyLightsDataBuffer[_2499]._position.z;
        _2513 = __3__37__0__0__g_manyLightsDataBuffer[_2499]._color.x;
        _2514 = __3__37__0__0__g_manyLightsDataBuffer[_2499]._color.y;
        _2515 = __3__37__0__0__g_manyLightsDataBuffer[_2499]._color.z;
        _2516 = __3__37__0__0__g_manyLightsDataBuffer[_2499]._color.w;
        _2518 = __3__37__0__0__g_manyLightsDataBuffer[_2499]._up.x;
        _2519 = __3__37__0__0__g_manyLightsDataBuffer[_2499]._up.y;
        _2521 = __3__37__0__0__g_manyLightsDataBuffer[_2499]._look.x;
        _2522 = __3__37__0__0__g_manyLightsDataBuffer[_2499]._look.y;
        _2523 = _2509 - _2474;
        _2524 = _2510 - _2475;
        _2525 = _2511 - _2476;
        _2531 = sqrt(((_2523 * _2523) + (_2524 * _2524)) + (_2525 * _2525));
        _2532 = 1.0f / _2531;
        _2533 = _2532 * _2523;
        _2534 = _2532 * _2524;
        _2535 = _2532 * _2525;
        _2536 = (_2516 > 99999.0f);
        if (!_2536) {
          _2540 = _cavityParams.w;
          _2555 = min(min(512.0f, ((_2540 * 192.0f) + 128.0f)), ((((min(0.6f, ((_2540 * 0.2f) + 0.2f)) * 0.25f) / max(1e-06f, (_2486 * 8.0f))) * dot(float3(_2513, _2514, _2515), float3(0.212671f, 0.71516f, 0.072169f))) + 8.0f));
        } else {
          _2555 = _2516;
        }
        _2556 = abs(_2516);
        _2557 = _2531 * _2531;
        _2562 = select((_2556 > 99999.0f), 1.0f, (1.0f / max((_2556 * _2556), _2557)));
        _2566 = _2533 - _278;
        _2567 = _2534 - _279;
        _2568 = _2535 - _280;
        _2570 = rsqrt(dot(float3(_2566, _2567, _2568), float3(_2566, _2567, _2568)));  // [sem: invLength]
        _2571 = _2570 * _2566;
        _2572 = _2570 * _2567;
        _2573 = _2570 * _2568;
        _2574 = dot(float3(_168, _169, _170), float3(_2533, _2534, _2535));
        _2576 = saturate(dot(float3(_168, _169, _170), float3(_406, _407, _408)));  // [sem: expr_sat]
        _2578 = saturate(dot(float3(_168, _169, _170), float3(_2571, _2572, _2573)));  // [sem: expr_sat]
        if (!(_2574 <= 0.0f)) {
          _2583 = saturate(1.0f - dot(float3(_406, _407, _408), float3(_2571, _2572, _2573)));  // [sem: expr_sat]
          _2584 = _2583 * _2583;
          _2586 = (_2584 * _2584) * _2583;
          _2601 = 1.0f - ((_2578 * _2578) * 0.99f);
          _2609 = (max((((0.003183099f / (_2601 * _2601)) * (0.5f / ((((_2576 * 0.99f) + 0.010000001f) * _2574) + (_2576 * ((_2574 * 0.99f) + 0.010000001f))))) * (lerp(_2586, 1.0f, 0.04f))), 0.0f) * saturate(_2574));
        } else {
          _2609 = 0.0f;
        }
        bool __defer_2608_2618 = false;
        if ((_2536) || (and((_2531 < _2555), (dot(float3(((_2562 * _2513) * _2609), ((_2562 * _2514) * _2609), ((_2562 * _2515) * _2609)), float3(0.212671f, 0.71516f, 0.072169f)) > (_2486 * ((saturate(dot(float3(_2471, _2472, _2473), float3(_2474, _2475, _2476)) * 0.03125f) * 0.99f) + 0.01f)))))) {
          __defer_2608_2618 = true;
        } else {
          _2747 = _2456;
          _2748 = _2457;
          _2749 = _2458;
        }
        if (__defer_2608_2618) {
          _2627 = select(_2536, 1.0f, saturate(select(_2536, 1.0f, (1.0f / max((_2516 * _2516), _2557))))) * ((float)((bool)((((float)((uint)((uint)(_2492.x & 65535)))) * 0.01560998f) >= 1000.0f)));
          _2628 = _2627 * _2513;
          _2629 = _2627 * _2514;
          _2630 = _2627 * _2515;
          _2635 = f16tof32(((uint)(_2518 & 65535)));
          _2636 = f16tof32(((uint)((uint)((uint)(_2518)) >> 16)));
          _2637 = f16tof32(((uint)(_2519 & 65535)));
          _2638 = f16tof32(((uint)((uint)((uint)(_2519)) >> 16)));
          _2640 = rsqrt(dot(float3(_2635, _2636, _2637), float3(_2635, _2636, _2637)));  // [sem: invLength]
          _2644 = f16tof32(((uint)(_2521 & 65535)));
          _2645 = f16tof32(((uint)((uint)((uint)(_2521)) >> 16)));
          _2646 = f16tof32(((uint)(_2522 & 65535)));
          _2648 = rsqrt(dot(float3(_2644, _2645, _2646), float3(_2644, _2645, _2646)));  // [sem: invLength]
          _2649 = _2648 * _2644;
          _2650 = _2648 * _2645;
          _2651 = _2648 * _2646;
          if (!(!(_2638 >= 0.0f))) {
            _2661 = mad(_2535, (_2640 * _2637), mad(_2534, (_2640 * _2636), ((_2635 * _2533) * _2640)));
            _2664 = mad(_2535, _2651, mad(_2534, _2650, (_2649 * _2533)));
            _2672 = atan((-0.0f - _2664) / (-0.0f - _2661));
            _2675 = (_2661 > -0.0f);
            _2676 = (_2661 == -0.0f);
            _2677 = (_2664 <= -0.0f);
            _2678 = (_2664 > -0.0f);
            // [sem: _3__36__0__0__g_lightProfile_sampleLod]
            _2695 = __3__36__0__0__g_lightProfile.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((asin(dot(float3(_2533, _2534, _2535), float3(_2649, _2650, _2651))) * 0.31830987f) + 0.5f), ((abs(f16tof32(((uint)((uint)((uint)(_2522)) >> 16)))) * saturate(abs(select(and(_2676, _2677), 0.5f, select(and(_2676, _2678), -0.5f, (select(and(_2675, _2678), (_2672 + -3.1415927f), select(and(_2675, _2677), (_2672 + 3.1415927f), _2672)) * 0.31830987f)))))) + _2638)), 0.0f);
            _2701 = (_2695.x * _2628);
            _2702 = (_2695.x * _2629);
            _2703 = (_2695.x * _2630);
          } else {
            _2701 = _2628;
            _2702 = _2629;
            _2703 = _2630;
          }
          _2704 = _2533 + _278;
          _2705 = _2534 + _279;
          _2706 = _2535 + _280;
          _2708 = rsqrt(dot(float3(_2704, _2705, _2706), float3(_2704, _2705, _2706)));  // [sem: invLength]
          _2709 = _2708 * _2704;
          _2710 = _2708 * _2705;
          _2711 = _2708 * _2706;
          _2712 = dot(float3(_245, _246, _247), float3(_2533, _2534, _2535));
          _2713 = dot(float3(_245, _246, _247), float3(_2709, _2710, _2711));
          _2717 = saturate(1.0f - saturate(dot(float3(_278, _279, _280), float3(_2709, _2710, _2711))));  // [sem: expr_sat]
          _2718 = _2717 * _2717;
          _2720 = (_2718 * _2718) * _2717;
          _2732 = 1.0f - ((_2713 * _2713) * 0.9999998f);
          // [sem: expr_sat]
          _2739 = saturate(_2712) * max((((5.0929575e-08f / (_2732 * _2732)) * (0.5f / ((((_2712 * 0.9996f) + 0.0004f) * _281) + (_2712 * _2190)))) * (lerp(_2720, 1.0f, 0.04f))), 0.0f);
          _2747 = ((_2739 * _2701) + _2456);
          _2748 = ((_2739 * _2702) + _2457);
          _2749 = ((_2739 * _2703) + _2458);
        }
        _2760 = (-0.0f - min(0.0f, (-0.0f - _2747)));
        _2761 = (-0.0f - min(0.0f, (-0.0f - _2748)));
        _2762 = (-0.0f - min(0.0f, (-0.0f - _2749)));
      } else {
        _2760 = _2453;
        _2761 = _2454;
        _2762 = _2455;
      }
    } else {
      _2760 = _2223;
      _2761 = _2224;
      _2762 = _2225;
    }
    _2768 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticPointMirror, float2(_630, _631), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
    _2777 = sqrt(((_634 * _634) + (_633 * _633)) + (_635 * _635));
    _2779 = _volumeSize.z;
    _2781 = max(0.0f, (_2779 + -48.0f));
    _2782 = max(0.0f, _2777);
    if (!(_2782 <= 128.0f)) {
      if (!(_2781 <= 0.0f)) {
        _2803 = ((log2((((_2782 + -128.0f) * 0.0078125f) * (exp2(_2781 * 0.056583475f) + -1.0f)) + 1.0f) * 17.673004f) + 48.0f);
      } else {
        _2803 = 48.0f;
      }
    } else {
      _2803 = (log2((_2782 * 0.04351966f) + 1.0f) * 17.673004f);
    }
    _2804 = max(0.0f, _276);
    if (!(_2804 <= 128.0f)) {
      if (!(_2781 <= 0.0f)) {
        _2825 = ((log2((((_2804 + -128.0f) * 0.0078125f) * (exp2(_2781 * 0.056583475f) + -1.0f)) + 1.0f) * 17.673004f) + 48.0f);
      } else {
        _2825 = 48.0f;
      }
    } else {
      _2825 = (log2((_2804 * 0.04351966f) + 1.0f) * 17.673004f);
    }
    _2827 = _2825 / _2779;
    _2829 = _bufferSizeAndInvSize.x;
    _2830 = _bufferSizeAndInvSize.y;
    _2831 = _volumeSize.x;
    _2832 = _volumeSize.y;
    _2847 = min((1.0f - ((((float)((bool)((_2829 - (_2831 * 4.0f)) > 0.0f))) + 0.5f) / _2831)), _630);
    _2848 = min((1.0f - ((((float)((bool)((_2830 - (_2832 * 4.0f)) > 0.0f))) + 0.5f) / _2832)), _631);
    // [sem: _3__36__0__0__g_texFroxel_sampleLod]
    _2851 = __3__36__0__0__g_texFroxel.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_2847, _2848, (_2803 / _2779)), 0.0f);
    // [sem: _3__36__0__0__g_texFroxel_sampleLod]
    _2856 = __3__36__0__0__g_texFroxel.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_2847, _2848, _2827), 0.0f);
    _2862 = 1.0f / max(0.01f, _2856.w);  // [sem: _3__36__0__0__g_texFroxel_sampleLod_derived]
    _2866 = max(0.0f, (_2851.x - _2856.x));
    _2867 = max(0.0f, (_2851.y - _2856.y));
    _2868 = max(0.0f, (_2851.z - _2856.z));
    _2869 = _2862 * _2851.w;
    bool __defer_2824_2888 = false;
    if (_153) {
      _2889 = false;
      _2890 = _2869;
      _2891 = 0.0f;
      _2892 = 0.0f;
      _2893 = 0.0f;
      __defer_2824_2888 = true;
    } else {
      if (!(_127 == 29)) {
        if (!_580) {
          _2878 = (_2866 * _2862);
          _2879 = (_2867 * _2862);
          _2880 = (_2868 * _2862);
        } else {
          _2878 = 0.0f;
          _2879 = 0.0f;
          _2880 = 0.0f;
        }
        _2883 = or((_632 < 1e-07f), (_632 == 1.0f));
        _2889 = true;
        _2890 = select(_2883, 1.0f, _2869);
        _2891 = select(_2883, 0.0f, _2878);
        _2892 = select(_2883, 0.0f, _2879);
        _2893 = select(_2883, 0.0f, _2880);
        __defer_2824_2888 = true;
      } else {
        _3055 = 0.0f;
        _3056 = 0.0f;
        _3057 = 0.0f;
        _3058 = _2869;
        _3059 = false;
        _3060 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _3061 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _3062 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _3063 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        _3064 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        _3065 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
      }
    }
    if (__defer_2824_2888) {
      if (_580) {
        if (and((!(_632 == 1.0f)), (!or((_632 < 1e-07f), or((!(_276 <= 128.0f)), (!(_2777 > 128.0f))))))) {
          _2908 = (int)(saturate(_630) * _2829);
          _2909 = (int)(saturate(_631) * _2830);
          _2911 = _nearFarProj.x;
          _2913 = _2911 / max(1e-07f, _632);
          _2914 = 2.0f / _2829;
          _2915 = 2.0f / _2830;
          _2920 = (int)((int)((int)(_2908) % (int)(2)) << 1) + (int)(-1);
          _2923 = _2913;
          _2924 = _2913;
          _2925 = _2913;
          _2926 = 0;
          _2927 = 0;
          _2928 = 0;
          while(true) {
            _2929 = (int)(_2928) * (int)((int)((int)((int)(_2909) % (int)(2)) << 1) + (int)(-1));
            _2932 = (((float)((int)(_2929))) * _2915) + _631;
            _2938 = _nearFarProj.x;
            _2940 = _2938 / max(1e-07f, ((__3__36__0__0__g_depthHalf.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_630, _2932), 0.0f)).x));
            _2944 = abs(_2940 - _2913);
            _2945 = (_2944 < _2925);
            _2946 = select(_2945, _2944, _2925);
            _2954 = _2938 / max(1e-07f, ((__3__36__0__0__g_depthHalf.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(((((float)((int)(_2920))) * _2914) + _630), _2932), 0.0f)).x));
            _2955 = min(min(_2923, _2940), _2954);
            _2956 = max(max(_2924, _2940), _2954);
            _2958 = abs(_2954 - _2913);
            _2959 = (_2958 < _2946);
            _2961 = select(_2959, _2920, select(_2945, 0, _2926));
            _2963 = select(or(_2959, _2945), _2929, _2927);
            _2964 = (int)(_2928) + (int)(1);
            if (!(_2964 == 2)) {
              _2923 = _2955;
              _2924 = _2956;
              _2925 = select(_2959, _2958, _2946);
              _2926 = _2961;
              _2927 = _2963;
              _2928 = _2964;
              continue;
            }
            break;
            break;
          }
          if (((_2956 - _2955) / _2956) > ((max(0.0f, (_2955 + -20000.0f)) * 0.0001f) + 0.1f)) {
            _3020 = ((float)((int)(_2961)));
            _3021 = ((float)((int)(_2963)));
          } else {
            _2983 = _frameNumber.x;
            _2988 = (uint)(((((float)((uint)((uint)(_2909)))) * _2829) + ((float)((uint)((uint)(_2908))))) + ((float)((uint)((uint)(((int)((uint)((uint)(_2983)) * (uint)(11))) & 1023)))));
            _2989 = (uint)((uint)(_2988)) >> 1;
            _2991 = (uint)((uint)(_2988)) >> 3;
            _3003 = (float)((uint)((uint)(_2988)));
            _3006 = 0.33676624f / sqrt(_3003 + -0.3f);
            _3011 = ((((float)((uint)((uint)(((int)((uint)((uint)(_2989)) * (uint)(-1029531031))) ^ _2991)))) * 2.3283064e-10f) + -0.5f) * ((_3003 * 0.7548776f) + _3006);
            _3012 = ((((float)((uint)((uint)(((int)((uint)((uint)(((int)((uint)((uint)(_2989)) * (uint)(1103515245))) ^ 1)) * (uint)(1103515245))) ^ _2991)))) * 2.3283064e-10f) + -0.5f) * ((_3003 * 0.56984025f) + _3006);
            _3020 = ((-0.5f - floor(_3011)) + _3011);
            _3021 = ((-0.5f - floor(_3012)) + _3012);
          }
          _3024 = (_3020 * _2914) + _630;
          _3025 = (_3021 * _2915) + _631;
          // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod]
          _3027 = __3__36__0__0__g_texSkyInscatter.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_3024, _3025), 0.0f);
          // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod]
          _3032 = __3__36__0__0__g_texSkyExtinction.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_3024, _3025), 0.0f);
          _3055 = _2891;
          _3056 = _2892;
          _3057 = _2893;
          _3058 = _2890;
          _3059 = _2889;
          _3060 = (-0.0f - min(0.0f, (-0.0f - _3027.x)));  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _3061 = (-0.0f - min(0.0f, (-0.0f - _3027.y)));  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _3062 = (-0.0f - min(0.0f, (-0.0f - _3027.z)));  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _3063 = (-0.0f - min(0.0f, (-0.0f - _3032.x)));  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
          _3064 = (-0.0f - min(0.0f, (-0.0f - _3032.y)));  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
          _3065 = (-0.0f - min(0.0f, (-0.0f - _3032.z)));  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        } else {
          _3055 = _2891;
          _3056 = _2892;
          _3057 = _2893;
          _3058 = _2890;
          _3059 = _2889;
          _3060 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _3061 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _3062 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _3063 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
          _3064 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
          _3065 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        }
      } else {
        _3055 = _2891;
        _3056 = _2892;
        _3057 = _2893;
        _3058 = _2890;
        _3059 = _2889;
        _3060 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _3061 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _3062 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _3063 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        _3064 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        _3065 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
      }
    }
    if (_153) {
      _3069 = saturate((_2827 + -0.75f) * 4.0f);  // [sem: expr_sat]
      _3080 = ((_3069 * (_2212 - _2866)) + _2866);
      _3081 = ((_3069 * (_2213 - _2867)) + _2867);
      _3082 = ((_3069 * (_2214 - _2868)) + _2868);
    } else {
      _3080 = _2212;
      _3081 = _2213;
      _3082 = _2214;
    }
    // RenoDX: >>> [Patch: RefractionNightInscatterAttenuation] [Version: 2.06.00]
    // Description: _3080/_3081/_3082 are the in-scattering (aerial perspective and fog) that this pass
    //              adds between the camera and refracting surfaces such as water, ice and glass.
    //              They are computed here from the atmosphere constants and the fog volume, so the
    //              sky pass darkening never reaches them and the water would glow brighter than the
    //              night sky above it. This block applies the sky's own curve (NightSkyAttenuation):
    //              10% while the sun is below about +5 degrees, rising to full brightness by +10
    //              degrees. With Darker Nights/Dawn/Dusk off the curve returns 1.
    {
      float _nightSkyAtten = NightSkyAttenuation(_sunDirection.y);
      _3080 *= _nightSkyAtten;
      _3081 *= _nightSkyAtten;
      _3082 *= _nightSkyAtten;
    }
    // RenoDX: <<< [Patch: RefractionNightInscatterAttenuation]
    _3096 = (int)((_2829 * _630) + 0.5f);
    _3097 = (int)((_2830 * _631) + 0.5f);
    [branch]
    if (_580) {
      _3104 = __3__36__0__0__g_sceneNormal.Load(int3(_3096, _3097, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      if (!((_3104.x & 1073741824) == 0)) {
        _3137 = exp2((saturate(_119.w) * 20.0f) + -8.0f) + -0.00390625f;  // [sem: _3__36__0__0__g_character_load_derived]
        _3138 = _3137 * select((_119.x < 0.04045f), (_119.x * 0.07739938f), exp2(log2((_119.x + 0.055f) * 0.94786733f) * 2.4f));
        _3139 = _3137 * select((_119.y < 0.04045f), (_119.y * 0.07739938f), exp2(log2((_119.y + 0.055f) * 0.94786733f) * 2.4f));
        _3140 = _3137 * select((_119.z < 0.04045f), (_119.z * 0.07739938f), exp2(log2((_119.z + 0.055f) * 0.94786733f) * 2.4f));
        _3153 = ((_3138 * 0.61312f) + (_3139 * 0.33951f)) + (_3140 * 0.04737f);
        _3154 = ((_3138 * 0.0702f) + (_3139 * 0.91636f)) + (_3140 * 0.01345f);
        _3155 = ((_3138 * 0.02062f) + (_3139 * 0.10958f)) + (_3140 * 0.8698f);
        _3156 = dot(float3(_3153, _3154, _3155), float3(0.212671f, 0.71516f, 0.072169f));
        _3159 = max(_3156, 1.0f) / max(_3156, 0.1f);
        _3164 = (_3153 * _3159);
        _3165 = (_3154 * _3159);
        _3166 = (_3155 * _3159);
      } else {
        _3164 = 0.0f;
        _3165 = 0.0f;
        _3166 = 0.0f;
      }
      _3168 = _nearFarProj.x;
      _3170 = _3168 / max(1e-07f, _632);
      _3172 = __3__36__0__0__g_baseColor.Load(int3(_3096, _3097, 0));  // [sem: _3__36__0__0__g_baseColor_load]
      _3179 = ((float)((uint)((uint)(((uint)((uint)(_3172.x)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _3182 = ((float)((uint)((uint)(_3172.x & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _3186 = ((float)((uint)((uint)(((uint)((uint)(_3172.y)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _3189 = ((float)((uint)((uint)(_3172.y & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _3193 = ((float)((uint)((uint)(((uint)((uint)(_3172.z)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _3197 = saturate(_3179 * _3179);  // [sem: expr_sat]
      _3198 = saturate(_3182 * _3182);  // [sem: expr_sat]
      _3199 = saturate(_3186 * _3186);  // [sem: expr_sat]
      _3215 = saturate(((_3198 * 0.33951f) + (_3197 * 0.61312f)) + (_3199 * 0.04737f));  // [sem: expr_sat]
      _3216 = saturate(((_3198 * 0.91636f) + (_3197 * 0.0702f)) + (_3199 * 0.01345f));  // [sem: expr_sat]
      _3217 = saturate(((_3198 * 0.10958f) + (_3197 * 0.02062f)) + (_3199 * 0.8698f));  // [sem: expr_sat]
      _3220 = and((_598 != 0), (_599 != 0));
      if (_3220) {
        _3236 = min(1.0f, ((((float)((uint)((uint)(_598 & 1023)))) * 0.0019569471f) + -1.0f));
        _3237 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_598)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));
        _3238 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_598)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));
        _3240 = rsqrt(dot(float3(_3236, _3237, _3238), float3(_3236, _3237, _3238)));  // [sem: invLength]
        _3246 = ((float)((uint)((uint)(_599 & 16777215)))) * 5.960465e-08f;
        _3247 = max(1e-07f, _3246);
        _3248 = _3168 / _3247;
        _3250 = _invViewProjRelative[0].x;
        _3251 = _invViewProjRelative[1].x;
        _3252 = _invViewProjRelative[2].x;
        _3253 = _invViewProjRelative[3].x;
        _3255 = _invViewProjRelative[0].y;
        _3256 = _invViewProjRelative[1].y;
        _3257 = _invViewProjRelative[2].y;
        _3258 = _invViewProjRelative[3].y;
        _3260 = _invViewProjRelative[0].z;
        _3261 = _invViewProjRelative[1].z;
        _3262 = _invViewProjRelative[2].z;
        _3263 = _invViewProjRelative[3].z;
        _3265 = _invViewProjRelative[0].w;
        _3266 = _invViewProjRelative[1].w;
        _3267 = _invViewProjRelative[2].w;
        _3268 = _invViewProjRelative[3].w;
        _3284 = mad(_3263, _3247, mad(_3258, _70, (_3253 * _68))) + _3268;
        _3291 = exp2(max(0.0f, ((_395 / max(1e-07f, (((float)((uint)((uint)(_573.x & 16777215)))) * 5.960465e-08f))) - _3248)) * -0.14426951f);
        _3323 = 0.0f;
        _3324 = _3246;
        _3325 = ((mad(_3260, _3247, mad(_3255, _70, (_3250 * _68))) + _3265) / _3284);
        _3326 = ((mad(_3261, _3247, mad(_3256, _70, (_3251 * _68))) + _3266) / _3284);
        _3327 = ((mad(_3262, _3247, mad(_3257, _70, (_3252 * _68))) + _3267) / _3284);
        _3328 = (_3291 * _2768.x);
        _3329 = (_3291 * _2768.y);
        _3330 = (_3291 * _2768.z);
        _3331 = _3248;
        _3332 = (_3240 * _3236);
        _3333 = (_3240 * _3237);
        _3334 = (_3240 * _3238);
      } else {
        if (and((!(_632 < 1e-07f)), (!(_632 == 1.0f)))) {
          _3314 = min(1.0f, ((((float)((uint)((uint)(_3104.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
          // [sem: _3__36__0__0__g_sceneNormal_load_derived]
          _3315 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3104.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));
          // [sem: _3__36__0__0__g_sceneNormal_load_derived]
          _3316 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3104.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));
          _3318 = rsqrt(dot(float3(_3314, _3315, _3316), float3(_3314, _3315, _3316)));  // [sem: invLength]
          _3323 = _3193;
          _3324 = _632;
          _3325 = _633;
          _3326 = _634;
          _3327 = _635;
          _3328 = _2768.x;
          _3329 = _2768.y;
          _3330 = _2768.z;
          _3331 = _3170;
          _3332 = (_3318 * _3314);
          _3333 = (_3318 * _3315);
          _3334 = (_3318 * _3316);
        } else {
          _3323 = _3193;
          _3324 = _632;
          _3325 = _633;
          _3326 = _634;
          _3327 = _635;
          _3328 = _2768.x;
          _3329 = _2768.y;
          _3330 = _2768.z;
          _3331 = _3170;
          _3332 = 0.0f;
          _3333 = 0.0f;
          _3334 = 0.0f;
        }
      }
      if (and((!(_3324 < 1e-07f)), (!(_3324 == 1.0f)))) {
        _3340 = _frameNumber.x;
        _3351 = (uint)((uint)((((int)((uint)((uint)((uint)(_3340)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_3340)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_3340)) >> 5) + (int)(-939442524)))) + (uint)((uint)((_2829 * _742) + _744));
        _3359 = (uint)((uint)((((int)((uint)((uint)((uint)(_3351)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_3351)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_3351)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_3340));
        _3367 = (uint)((uint)((((int)((uint)((uint)((uint)(_3359)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_3359)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_3359)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_3351));
        _3375 = (uint)((uint)((((int)((uint)((uint)((uint)(_3367)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_3367)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_3367)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_3359));
        _3383 = (uint)((uint)((((int)((uint)((uint)((uint)(_3375)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_3375)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_3375)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_3367));
        _3391 = (uint)((uint)((((int)((uint)((uint)((uint)(_3383)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_3383)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_3383)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_3375));
        _3399 = (uint)((uint)((((int)((uint)((uint)((uint)(_3391)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_3391)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_3391)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_3383));
        _3407 = (uint)((uint)((((int)((uint)((uint)((uint)(_3399)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_3399)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_3399)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_3391));
        _3415 = (uint)((uint)((((int)((uint)((uint)((uint)(_3407)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_3407)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_3407)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_3399));
        _3423 = (uint)((uint)((((int)((uint)((uint)((uint)(_3415)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_3415)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_3415)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_3407));
        _3431 = (uint)((uint)((((int)((uint)((uint)((uint)(_3423)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_3423)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_3423)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_3415));
        _3439 = (uint)((uint)((((int)((uint)((uint)((uint)(_3431)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_3431)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_3431)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_3423));
        _3447 = (uint)((uint)((((int)((uint)((uint)((uint)(_3439)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_3439)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_3439)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_3431));
        _3455 = (uint)((uint)((((int)((uint)((uint)((uint)(_3447)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_3447)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_3447)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_3439));
        _3463 = (uint)((uint)((((int)((uint)((uint)((uint)(_3455)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_3455)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_3455)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_3447));
        _3471 = (uint)((uint)((((int)((uint)((uint)((uint)(_3463)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_3463)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_3463)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_3455));
        if ((_3463 & 16777215) == 0) {
          _3484 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_3471)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_3471)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_3471)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_3463))));
        } else {
          _3484 = _3463;
        }
        _3489 = (uint)(((float)((uint)((uint)(((int)((uint)((uint)(_3484)) * (uint)(-1964877855))) & 16777215)))) * 3.8141013e-06f);
        _3490 = (float)((uint)((uint)(_3340)));
        _3501 = (frac(((_3490 * 92.0f) + _744) * 0.0078125f) * 128.0f) + -64.34062f;
        _3502 = (frac(((_3490 * 71.0f) + _742) * 0.0078125f) * 128.0f) + -72.46562f;
        _3507 = frac(dot(float3((_3501 * _3501), (_3502 * _3502), (_3502 * _3501)), float3(20.390625f, 60.703125f, 2.4281209f)));
        _3523 = _3323 * _3323;
        _3524 = _3523 * 2.0f;
        _3534 = (sqrt((sqrt(1.0f / ((_3524 * _3524) + 1.0f)) + 1.0f) * 0.5f) * 0.95f) * ((((float)((uint)((uint)(reversebits(_3489) ^ ((int)((uint)(_3507 * 2.8747837e+08f))))))) * 2.3283064e-10f) + -0.5f);
        _3537 = frac((((float)((uint)((uint)(((int)((uint)(_3507 * 5.1540816e+07f))) & 65535)))) * 1.5258789e-05f) + (((float)((uint)((uint)(_3489)))) * 0.015625f)) * 6.2831855f;
        _3544 = saturate(sqrt((0.5f - _3534) / (((_3534 + 0.5f) * ((_3523 * _3523) + -1.0f)) + 1.0f)));  // [sem: expr_sat]
        _3547 = sqrt(1.0f - (_3544 * _3544));
        _3550 = cos(_3537) * _3547;
        _3551 = sin(_3537) * _3547;
        _3553 = select((_3334 >= 0.0f), 1.0f, -1.0f);
        _3556 = -0.0f - (1.0f / (_3553 + _3334));
        _3557 = _3333 * _3556;
        _3558 = _3557 * _3332;
        _3559 = _3553 * _3332;
        _3568 = mad(_3544, _3332, mad(_3551, _3558, ((((_3559 * _3332) * _3556) + 1.0f) * _3550)));
        _3572 = mad(_3544, _3333, mad(_3551, (_3553 + (_3557 * _3333)), ((_3550 * _3553) * _3558)));
        _3576 = mad(_3544, _3334, mad(_3551, (-0.0f - _3333), (-0.0f - (_3559 * _3550))));
        _3578 = rsqrt(dot(float3(_3325, _3326, _3327), float3(_3325, _3326, _3327)));  // [sem: invLength]
        _3579 = _3578 * _3325;
        _3580 = _3578 * _3326;
        _3581 = _3578 * _3327;
        _3586 = dot(float3((-0.0f - _3579), (-0.0f - _3580), (-0.0f - _3581)), float3(_3568, _3572, _3576)) * 2.0f;
        _3590 = (_3586 * _3568) + _3579;
        _3591 = (_3586 * _3572) + _3580;
        _3592 = (_3586 * _3576) + _3581;
        bool __defer_3483_4006 = false;
        if (_3323 < 0.3f) {
          _3597 = (float)((uint)((uint)(((int)((uint)((uint)(_3340)) * (uint)(71))) & 255)));
          _3610 = _temporalReprojectionParams.y;
          _3612 = (_3610 * min(0.05f, ((_3331 * 0.005f) + 0.04f))) + frac(frac(dot(float2(((_3597 * 32.665f) + _744), ((_3597 * 11.815f) + _742)), float2(0.06711056f, 0.00583715f))) * 52.982918f);
          _3614 = _viewRelative[2].x;
          _3616 = _viewRelative[2].y;
          _3618 = _viewRelative[2].z;
          _3620 = _viewRelative[2].w;
          _3624 = mad(_3618, _3327, mad(_3616, _3326, (_3614 * _3325))) + _3620;
          _3627 = mad(_3618, _3592, mad(_3616, _3591, (_3614 * _3590)));
          _3633 = select((((_3627 * 10000.0f) + _3624) < _3168), ((_3168 - _3624) / _3627), 10000.0f);
          _3635 = _viewProjRelative[0].x;
          _3636 = _viewProjRelative[1].x;
          _3637 = _viewProjRelative[2].x;
          _3638 = _viewProjRelative[3].x;
          _3640 = _viewProjRelative[0].y;
          _3641 = _viewProjRelative[1].y;
          _3642 = _viewProjRelative[2].y;
          _3643 = _viewProjRelative[3].y;
          _3645 = _viewProjRelative[0].z;
          _3646 = _viewProjRelative[1].z;
          _3647 = _viewProjRelative[2].z;
          _3648 = _viewProjRelative[3].z;
          _3650 = _viewProjRelative[0].w;
          _3651 = _viewProjRelative[1].w;
          _3652 = _viewProjRelative[2].w;
          _3653 = _viewProjRelative[3].w;
          _3665 = mad(_3647, _3327, mad(_3642, _3326, (_3637 * _3325))) + _3652;
          _3669 = mad(_3648, _3327, mad(_3643, _3326, (_3638 * _3325))) + _3653;
          _3673 = (_3633 * _3590) + _3325;
          _3674 = (_3633 * _3591) + _3326;
          _3675 = (_3633 * _3592) + _3327;
          _3691 = mad(_3648, _3675, mad(_3643, _3674, (_3638 * _3673))) + _3653;
          _3692 = (mad(_3645, _3327, mad(_3640, _3326, (_3635 * _3325))) + _3650) / _3669;
          _3693 = (mad(_3646, _3327, mad(_3641, _3326, (_3636 * _3325))) + _3651) / _3669;
          _3694 = _3665 / _3669;
          _3698 = ((mad(_3645, _3675, mad(_3640, _3674, (_3635 * _3673))) + _3650) / _3691) - _3692;
          _3699 = ((mad(_3646, _3675, mad(_3641, _3674, (_3636 * _3673))) + _3651) / _3691) - _3693;
          _3711 = max(0.083333336f, (1.0f / min(1.0f, (max(((_2829 * 0.5f) * abs(_3698)), ((_2830 * 0.5f) * abs(_3699))) * 0.083333336f))));
          _3712 = _3711 * (((mad(_3647, _3675, mad(_3642, _3674, (_3637 * _3673))) + _3652) / _3691) - _3694);
          _3718 = _proj[2].z;
          _3719 = _proj[3].z;
          _3728 = max(abs(_3712), (_3694 - ((mad(_3718, _3331, 0.0f) + _3665) / (mad(_3719, _3331, 0.0f) + _3669)))) * 0.083333336f;
          _3730 = (_3698 * 0.041666668f) * _3711;
          _3732 = (_3699 * -0.041666668f) * _3711;
          _3733 = _3712 * 0.083333336f;
          _3740 = max(_3612, (1.0f / max((abs(_3730) * _2829), (abs(_3732) * _2830))));
          _3747 = 0.5f / _2829;
          _3749 = (((_3692 * 0.5f) + 0.5f) + (_3740 * _3730));
          _3750 = ((0.5f - (_3693 * 0.5f)) + (_3740 * _3732));
          _3751 = ((_3740 * _3733) + _3694);
          _3752 = _3612;
          _3753 = 0.0f;
          _3754 = 0;
          _3755 = 0.0f;
          int __loop_exit_3748 = -1;
          while(true) {
            _3756 = 1.0f - _3747;
            // [sem: _3__36__0__0__g_depthOpaque_load]
            _3764 = __3__36__0__0__g_depthOpaque.Load(int3(((int)(min(max(_3749, _3747), _3756) * _2829)), ((int)(_3750 * _2830)), 0));
            _3768 = ((float)((uint)((uint)(_3764.x & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_depthOpaque_load_derived]
            _3770 = _3751 - _3768;
            _3772 = _nearFarProj.x;
            _3777 = (_3772 / max(1e-07f, _3768)) - (_3772 / max(1e-07f, _3751));
            bool __branch_chain_3748;
            if (!(abs(_3770 + _3728) < _3728)) {
              _3786 = 0;
              __branch_chain_3748 = true;
            } else {
              _3783 = (_3777 > (_3331 * -0.5f));
              _3784 = (int)(uint)(_3783);
              if (!_3783) {
                _3786 = _3784;
                __branch_chain_3748 = true;
              } else {
                _3804 = _3784;
                _3805 = _3753;
                __branch_chain_3748 = false;
              }
            }
            if (__branch_chain_3748) {
              if (and((_3753 == 0.0f), (_3770 < 0.0f))) {
                _3804 = _3786;
                _3805 = (-0.0f - _3777);
              } else {
                if (_3753 > 0.0f) {
                  _3796 = _3633 * 0.125f;
                  if (or((_3753 < _3796), (_3770 > 0.0f))) {
                    _3804 = ((int)(uint)((int)((_3753 - _3796) < 0.0f)));
                    _3805 = 0.0f;
                  } else {
                    _3804 = _3786;
                    _3805 = _3753;
                  }
                } else {
                  _3804 = _3786;
                  _3805 = _3753;
                }
              }
            }
            if (and(((_3764.x & 2130706432) != 0), (_3804 != 0))) {
              __loop_exit_3748 = 0;
              break;
            } else {
              _3895 = ((uint)_3754 < (uint)11);
              _3900 = select(_3895, (_3749 + _3730), _3749);
              _3901 = select(_3895, (_3750 + _3732), _3750);
              _3902 = select(_3895, (_3751 + _3733), _3751);
              _3903 = select(_3895, (_3752 + 1.0f), _3752);
              _3904 = select(_3895, _3768, _3755);
              _3905 = (int)(_3754) + (int)(1);
              if ((uint)_3905 < (uint)12) {
                _3749 = _3900;
                _3750 = _3901;
                _3751 = _3902;
                _3752 = _3903;
                _3753 = _3805;
                _3754 = _3905;
                _3755 = _3904;
                continue;
              } else {
                _3917 = 0.0f;
                _3918 = 0.0f;
                _3919 = -1.0f;
                _3920 = _3904;
              }
            }
            __loop_exit_3748 = 1;
            break;
            break;
          }
          if (__loop_exit_3748 == 0) {
            _3810 = (_3754 == 0);
            if (!_3810) {
              _3812 = _3749 - _3730;
              _3813 = _3750 - _3732;
              _3814 = _3751 - _3733;
              _3821 = (_3712 * 0.041666668f) + _3814;
              _3833 = ((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(((int)(min(max(((_3730 * 0.5f) + _3812), _3747), _3756) * _2829)), ((int)(((_3732 * 0.5f) + _3813) * _2830)), 0)))).x) & 16777215)))) * 5.960465e-08f;
              _3834 = _3821 - _3833;
              if (!(abs(_3834 + _3728) < _3728) || !((((_nearFarProj.x) / max(1e-07f, _3833)) - ((_nearFarProj.x) / max(1e-07f, _3821))) > (_3331 * -0.2f))) {
                _3850 = _3768;
                _3851 = _3770;
                _3852 = 0.5f;
                _3853 = 1.0f;
              } else {
                _3850 = _3833;
                _3851 = _3834;
                _3852 = 0.0f;
                _3853 = 0.5f;
              }
              _3855 = (_3853 + _3852) * 0.5f;
              _3861 = (_3855 * _3733) + _3814;
              _3873 = ((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(((int)(min(max(((_3855 * _3730) + _3812), _3747), _3756) * _2829)), ((int)(((_3855 * _3732) + _3813) * _2830)), 0)))).x) & 16777215)))) * 5.960465e-08f;
              _3874 = _3861 - _3873;
              if (!(abs(_3874 + _3728) < _3728) || !((((_nearFarProj.x) / max(1e-07f, _3873)) - ((_nearFarProj.x) / max(1e-07f, _3861))) > (_3331 * -0.2f))) {
                _4385 = _3850;
                _4386 = _3851;
                _4387 = _3853;
              } else {
                _4385 = _3873;
                _4386 = _3874;
                _4387 = _3855;
              }
              _4388 = _4387 * _3730;
              _4389 = _4387 * _3732;
              _4390 = _4387 * _3733;
              _4391 = _4388 + _3812;
              _4392 = _4389 + _3813;
              _4393 = _4390 + _3814;
              _3879 = _4388;
              _3880 = _4389;
              _3881 = _4390;
              _3882 = _4391;
              _3883 = _4392;
              _3884 = _4393;
              _3885 = _4385;
              _3886 = _4386;
            } else {
              _3879 = _3730;
              _3880 = _3732;
              _3881 = _3733;
              _3882 = _3749;
              _3883 = _3750;
              _3884 = _3751;
              _3885 = _3768;
              _3886 = _3770;
            }
            _3887 = _3755 - _3885;
            if (!_3810) {
              _3908 = (saturate(_3887 / (_3887 - _3886)) - min(_3752, 1.0f));
            } else {
              _3908 = 0.0f;
            }
            _3917 = ((_3908 * _3879) + _3882);
            _3918 = ((_3908 * _3880) + _3883);
            _3919 = ((_3908 * _3881) + _3884);
            _3920 = _3755;
          }
          if (_3919 < 0.0f) {
            _3926 = (_3590 * 100000.0f) + _3325;
            _3927 = (_3591 * 100000.0f) + _3326;
            _3928 = (_3592 * 100000.0f) + _3327;
            _3940 = mad(_3648, _3928, mad(_3643, _3927, (_3638 * _3926))) + _3653;
            _3941 = (mad(_3645, _3928, mad(_3640, _3927, (_3635 * _3926))) + _3650) / _3940;
            _3942 = (mad(_3646, _3928, mad(_3641, _3927, (_3636 * _3926))) + _3651) / _3940;
            _3945 = (_3941 * 0.5f) + 0.5f;
            _3946 = 0.5f - (_3942 * 0.5f);
            _3957 = abs(((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(((int)(_3945 * _2829)), ((int)(_3946 * _2830)), 0)))).x) & 16777215)))) * 5.960465e-08f);
            if (or((_3957 < 1e-07f), (_3957 == 1.0f))) {
              _3973 = and(and((_3941 > -1.0f), (_3941 < 1.0f)), and((_3942 > -1.0f), (_3942 < 1.0f)));
              _3978 = select(_3973, _3945, _3917);
              _3979 = select(_3973, _3946, _3918);
              _3980 = select(_3973, ((mad(_3647, _3928, mad(_3642, _3927, (_3637 * _3926))) + _3652) / _3940), _3919);
            } else {
              _3978 = _3917;
              _3979 = _3918;
              _3980 = _3919;
            }
          } else {
            _3978 = _3917;
            _3979 = _3918;
            _3980 = _3919;
          }
          if (!(_3980 > 0.0f) || ((_3980 > 0.0f) && (!(and(and((_3978 >= 0.0f), (_3978 <= 1.0f)), and((_3979 >= 0.0f), (_3979 <= 1.0f)))))) || (((_3980 > 0.0f) && (and(and((_3978 >= 0.0f), (_3978 <= 1.0f)), and((_3979 >= 0.0f), (_3979 <= 1.0f))))) && (!(abs(((_nearFarProj.x) / max(1e-07f, _3980)) - ((_nearFarProj.x) / max(1e-07f, _3920))) < (_3331 * 0.2f))))) {
            __defer_3483_4006 = true;
          } else {
            // [sem: _3__36__0__0__g_sceneColor_sampleLod]
            _4002 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3978, _3979), 0.0f);
            _4119 = _4002.x;
            _4120 = _4002.y;
            _4121 = _4002.z;
          }
        } else {
          __defer_3483_4006 = true;
        }
        if (__defer_3483_4006) {
          if (_3220) {
            // [sem: _3__36__0__0__g_environmentColor_sampleLod]
            _4010 = __3__36__0__0__g_environmentColor.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(_3590, _3591, _3592), 0.0f);
            _4015 = 0;
            while(true) {
              _4017 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4015) + (int)(20)))];
              _4018 = _4017.x;
              _4019 = _4017.y;
              _4020 = _4017.z;
              _4021 = _4017.w;
              _4035 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
              _4036 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
              _4037 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
              _4045 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4015) + (int)(36)))];
              _4046 = _4045.x;
              _4047 = _4045.y;
              _4048 = _4045.z;
              _4055 = (int)(floor(((_4035 + _3325) * _4021) + _4046));
              _4056 = (int)(floor(((_4036 + _3326) * _4021) + _4047));
              _4057 = (int)(floor(((_4037 + _3327) * _4021) + _4048));
              if (!and(and(and(((int)_4055 >= (int)((int)(_4018 + -63.0f))), ((int)_4055 < (int)((int)(_4018 + 63.0f)))), and(((int)_4056 >= (int)((int)(_4019 + -31.0f))), ((int)_4056 < (int)((int)(_4019 + 31.0f))))), and(((int)_4057 >= (int)((int)(_4020 + -63.0f))), ((int)_4057 < (int)((int)(_4020 + 63.0f)))))) {
                _4070 = (int)(_4015) + (int)(1);
                if ((uint)_4070 < (uint)8) {
                  _4015 = _4070;
                  continue;
                } else {
                  _4073 = -10000;
                }
              } else {
                _4073 = _4015;
              }
              break;
              break;
            }
            if (!((uint)_4073 > (uint)3)) {
              _4077 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.x;
              _4078 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.y;
              _4079 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.z;
              _4084 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x;
              _4085 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y;
              _4086 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z;
              _4093 = 1.0f / ((float)((uint)((uint)(1) << (_4073 & 31))));
              _4097 = frac(((_4079 * _3327) + _4086) * _4093);
              // [sem: expr_sat]
              _4114 = saturate(1.0f - ((__3__36__0__1__g_skyVisibilityVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3((((_4077 * _3325) + _4084) * _4093), (((_4078 * _3326) + _4085) * _4093), (((((float)((uint)((uint)((uint)(_4073)) * (uint)(66)))) + 1.0f) + ((select((_4097 < 0.0f), 1.0f, 0.0f) + _4097) * 64.0f)) * 0.003787879f)), 0.0f)).x));
            } else {
              _4114 = 1.0f;  // [sem: expr_sat]
            }
            _4119 = (_4114 * _4010.x);
            _4120 = (_4114 * _4010.y);
            _4121 = (_4114 * _4010.z);
          } else {
            _4119 = 0.0f;
            _4120 = 0.0f;
            _4121 = 0.0f;
          }
        }
        _4126 = 0.7f / min(max(max(max(_3215, _3216), _3217), 0.01f), 0.7f);
        // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
        _4144 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, saturate(dot(float3(_3590, _3591, _3592), float3(_3332, _3333, _3334)))), (1.0f - _3323)), 0.0f);
        _4160 = _3324;
        _4161 = _3325;
        _4162 = _3326;
        _4163 = _3327;
        _4164 = _3328;
        _4165 = _3329;
        _4166 = _3330;
        _4167 = ((((_4144.x * ((((_4126 * _3215) + -0.04f) * _3189) + 0.04f)) + _4144.y) * _4119) + _3164);
        _4168 = ((((_4144.x * ((((_4126 * _3216) + -0.04f) * _3189) + 0.04f)) + _4144.y) * _4120) + _3165);
        _4169 = ((((_4144.x * ((((_4126 * _3217) + -0.04f) * _3189) + 0.04f)) + _4144.y) * _4121) + _3166);
        _4170 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
        _4171 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
        _4172 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      } else {
        _4160 = _3324;
        _4161 = _3325;
        _4162 = _3326;
        _4163 = _3327;
        _4164 = _3328;
        _4165 = _3329;
        _4166 = _3330;
        _4167 = _3164;
        _4168 = _3165;
        _4169 = _3166;
        _4170 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
        _4171 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
        _4172 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      }
    } else {
      _4160 = _632;
      _4161 = _633;
      _4162 = _634;
      _4163 = _635;
      _4164 = _2768.x;
      _4165 = _2768.y;
      _4166 = _2768.z;
      _4167 = 0.0f;
      _4168 = 0.0f;
      _4169 = 0.0f;
      _4170 = (_119.x * 4.0f);  // [sem: _3__36__0__0__g_character_load_derived]
      _4171 = (_119.y * 4.0f);  // [sem: _3__36__0__0__g_character_load_derived]
      _4172 = (_119.z * 4.0f);  // [sem: _3__36__0__0__g_character_load_derived]
    }
    // [sem: _3__36__0__0__g_texFroxelLight_sampleLod]
    _4174 = __3__36__0__0__g_texFroxelLight.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_2847, _2848, _2827), 0.0f);
    _4178 = 1.0f - _266;
    // [sem: _3__36__0__0__g_sceneSpecular_sampleLod]
    _4189 = __3__36__0__0__g_sceneSpecular.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y), 0.0f);
    _4197 = __3__36__0__0__g_baseColor.Load(int3(_3096, _3097, 0));  // [sem: _3__36__0__0__g_baseColor_load]
    _4203 = ((float)((uint)((uint)(((uint)((uint)(_4197.x)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _4206 = ((float)((uint)((uint)(_4197.x & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _4210 = ((float)((uint)((uint)(((uint)((uint)(_4197.y)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _4214 = saturate(_4203 * _4203);  // [sem: expr_sat]
    _4215 = saturate(_4206 * _4206);  // [sem: expr_sat]
    _4216 = saturate(_4210 * _4210);  // [sem: expr_sat]
    // [sem: _3__36__0__0__g_dlssRRNormalRoughnessOpaque_sampleLod]
    _4236 = __3__36__0__0__g_dlssRRNormalRoughnessOpaque.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_630, _631), 0.0f);
    _4242 = rsqrt(dot(float3(_4236.x, _4236.y, _4236.z), float3(_4236.x, _4236.y, _4236.z)));  // [sem: invLength]
    _4243 = _4242 * _4236.x;
    _4244 = _4242 * _4236.y;
    _4245 = _4242 * _4236.z;
    _4247 = rsqrt(dot(float3(_4161, _4162, _4163), float3(_4161, _4162, _4163)));  // [sem: invLength]
    _4255 = _4236.w * _4236.w;
    _4256 = abs(dot(float3(_4243, _4244, _4245), float3((-0.0f - (_4161 * _4247)), (-0.0f - (_4162 * _4247)), (-0.0f - (_4163 * _4247)))));
    _4257 = _4256 * _4256;
    _4258 = _4257 * _4256;
    _4260 = (_4255 * _4255) * _4255;
    _4287 = mad(0.04f, max(0.0f, ((1.0f / dot(float3(mad(-1.36772f, _4258, mad(3.59685f, _4257, 1.0f)), mad(9.22949f, _4258, mad(-16.3174f, _4257, 9.04401f)), mad(-20.2123f, _4258, mad(19.7886f, _4257, 5.56589f))), float3(1.0f, _4255, _4260))) * dot(float2(mad(3.32707f, _4256, 0.0365463f), mad(-9.04756f, _4256, 9.0632f)), float2(1.0f, _4255)))), max(0.0f, ((1.0f / dot(float3(mad(59.4188f, _4258, mad(2.92338f, _4256, 1.0f)), mad(222.592f, _4258, mad(-27.0302f, _4256, 20.3225f)), mad(316.627f, _4258, mad(626.13f, _4256, 121.563f))), float3(1.0f, _4255, _4260))) * dot(float2(mad(-1.28514f, _4256, 0.99044f), mad(-0.755907f, _4256, 1.29678f)), float2(1.0f, _4255)))));
    __3__38__0__1__g_dlssRRDiffuseAlbedoUAV[int2(_62, _63)] = float4(saturate(((_4215 * 0.33951f) + (_4214 * 0.61312f)) + (_4216 * 0.04737f)), saturate(((_4215 * 0.91636f) + (_4214 * 0.0702f)) + (_4216 * 0.01345f)), saturate(((_4215 * 0.10958f) + (_4214 * 0.02062f)) + (_4216 * 0.8698f)), 1.0f);
    __3__38__0__1__g_dlssRRSpecularAlbedoUAV[int2(_62, _63)] = float4(_4287, _4287, _4287, 1.0f);
    __3__38__0__1__g_dlssRRNormalRoughnessUAV[int2(_62, _63)] = float4(_4243, _4244, _4245, _4236.w);
    [branch]
    if (_580) {
      __3__38__0__1__g_depthOpaqueTintColorRefractedUAV[int2(_62, _63)] = int2(((int)min((uint)(16777215), (uint)(((int)((uint)((_4160 * 1.6777215e+07f) + 0.499999f)))))), ((int)((int)((int)(((int)((uint)((uint)(saturate(sqrt(saturate(_2100))) * 255.0f)) << 8)) & 65280) | (int)(((int)((uint)((uint)(saturate(sqrt(saturate(_2099))) * 255.0f)) << 16)) & 16711680)) | (int)(((int)((uint)(saturate(sqrt(saturate(_2101))) * 255.0f))) & 255)) | (int)((int)((uint)((uint)(saturate(select(_3059, 1.0f, 0.0f)) * 255.0f)) << 24))));
    }
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The direct beam's transmittance is converted to working space earlier in this shader, and the lit refraction result carrying it is converted a second time here; because the matrix rows sum to one that second pass only desaturates. On uses the single conversion, so low-sun light keeps the colour of the sky it arrives through, while every other term of the output is unchanged. Off is the exact vanilla double conversion. The gate is on the whole assignment because the in-scattering terms and the froxel term are summed in a single interleaved expression, so the second matrix application is not a separable sub-expression.
    _4369 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (((((((((min(60000.0f, _2760) * _4178) + _2378) + _3080) + 0.0f) + 0.0f) + ((_2099 * _321) * (((((_4167 + _4164) * _3063) + _3060) * _3058) + _3055))) + select(_252, (_4170 * _4174.x), 0.0f)) + (_4189.x * _322))) : (((((((((min(60000.0f, _2760) * _4178) + _2378) + (_3080 * 0.61312f)) + (_3081 * 0.33951f)) + (_3082 * 0.04737f)) + ((_2099 * _321) * (((((_4167 + _4164) * _3063) + _3060) * _3058) + _3055))) + select(_252, (_4170 * _4174.x), 0.0f)) + (_4189.x * _322)));
    _4370 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (((((((((min(60000.0f, _2761) * _4178) + _2379) + 0.0f) + _3081) + 0.0f) + ((_2100 * _321) * (((((_4168 + _4165) * _3064) + _3061) * _3058) + _3056))) + select(_252, (_4171 * _4174.y), 0.0f)) + (_4189.y * _322))) : (((((((((min(60000.0f, _2761) * _4178) + _2379) + (_3080 * 0.0702f)) + (_3081 * 0.91636f)) + (_3082 * 0.01345f)) + ((_2100 * _321) * (((((_4168 + _4165) * _3064) + _3061) * _3058) + _3056))) + select(_252, (_4171 * _4174.y), 0.0f)) + (_4189.y * _322)));
    _4371 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (((((((((min(60000.0f, _2762) * _4178) + _2380) + 0.0f) + 0.0f) + _3082) + ((_2101 * _321) * (((((_4169 + _4166) * _3065) + _3062) * _3058) + _3057))) + select(_252, (_4172 * _4174.z), 0.0f)) + (_4189.z * _322))) : (((((((((min(60000.0f, _2762) * _4178) + _2380) + (_3080 * 0.02062f)) + (_3081 * 0.10958f)) + (_3082 * 0.8698f)) + ((_2101 * _321) * (((((_4169 + _4166) * _3065) + _3062) * _3058) + _3057))) + select(_252, (_4172 * _4174.z), 0.0f)) + (_4189.z * _322)));
    // RenoDX: <<< [Patch: DirectLightMatrixFix]
    _4372 = 1.0f;  // [sem: _3__36__0__0__g_sceneColor_sampleLod_derived]
  }
  SV_Target.x = _4369;
  SV_Target.y = _4370;
  SV_Target.z = _4371;
  SV_Target.w = _4372;
  return SV_Target;
}
