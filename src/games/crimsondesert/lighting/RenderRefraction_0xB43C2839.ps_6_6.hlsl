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

Texture2D<uint2> __3__36__0__0__g_manyLightsHitData : register(t14, space36);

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

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t40, space36);

Texture2D<float4> __3__36__0__0__g_sceneSpecular : register(t41, space36);

Texture2D<float4> __3__36__0__0__g_dlssRRNormalRoughnessOpaque : register(t54, space36);

Texture2D<float> __3__36__0__0__g_depthHalf : register(t55, space36);

RWTexture2D<uint2> __3__38__0__1__g_depthOpaqueTintColorRefractedUAV : register(u0, space38);

RWTexture2D<float4> __3__38__0__1__g_dlssRRDiffuseAlbedoUAV : register(u1, space38);

RWTexture2D<float4> __3__38__0__1__g_dlssRRSpecularAlbedoUAV : register(u2, space38);

RWTexture2D<float4> __3__38__0__1__g_dlssRRNormalRoughnessUAV : register(u3, space38);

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
  float _602;
  float _603;
  float _604;
  float _605;
  float _606;
  float _607;
  int _859;
  float _895;
  float _896;
  float _897;
  float _898;
  int _899;
  int _938;
  float _974;
  float _975;
  float _976;
  float _977;
  int _978;
  int _979;
  int _980;
  int _1032;
  float _1069;
  float _1070;
  float _1071;
  float _1072;
  int _1073;
  int _1074;
  int _1120;
  float _1151;
  float _1152;
  float _1153;
  float _1154;
  int _1155;
  int _1156;
  float _1175;
  float _1247;
  float _1263;
  float _1264;
  float _1265;
  float _1287;
  float _1319;
  float _1343;
  float _1401;
  float _1501;
  float _1502;
  float _1503;
  int _1546;
  int _1604;
  int _1683;
  int _1741;
  int _1743;
  int _1801;
  int _1859;
  float _1907;
  float _1908;
  float _1909;
  float _1910;
  float _1922;
  float _1923;
  float _1924;
  float _1925;
  float _2028;
  float _2039;
  float _2352;
  float _2353;
  float _2354;
  float _2560;
  float _2580;
  float _2581;
  float _2582;
  float _2583;
  float _2597;
  float _2598;
  float _2599;
  float _2604;
  float _2605;
  float _2606;
  float _2639;
  float _2693;
  float _2800;
  float _2801;
  float _2802;
  float _2907;
  float _2908;
  float _2909;
  float _2910;
  float _2965;
  float _2966;
  float _2967;
  float _2978;
  float _2979;
  float _2980;
  float _3021;
  float _3043;
  float _3097;
  float _3098;
  float _3099;
  bool _3108;
  float _3109;
  float _3110;
  float _3111;
  float _3112;
  float _3143;
  float _3144;
  float _3145;
  int _3146;
  int _3147;
  int _3148;
  float _3240;
  float _3241;
  float _3275;
  float _3276;
  float _3277;
  float _3278;
  bool _3279;
  float _3280;
  float _3281;
  float _3282;
  float _3283;
  float _3284;
  float _3285;
  float _3300;
  float _3301;
  float _3302;
  float _3385;
  float _3386;
  float _3387;
  float _3388;
  float _3389;
  float _3390;
  float _3587;
  float _3588;
  float _3589;
  float _3590;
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
  float _539;
  float _541;
  float _545;
  float _546;
  float _547;
  int _550;
  int _551;
  float _556;
  float _557;
  float _574;
  float _576;
  float _578;
  float _579;
  float _595;
  float4 _618;
  float _623;
  float _636;
  float _637;
  float _638;
  float _639;
  float _640;
  float _641;
  float _654;
  float _655;
  float _656;
  float _669;
  float _670;
  float _671;
  float _673;
  float _674;
  float _675;
  float _676;
  float _677;
  float _678;
  float _679;
  float _681;
  float _682;
  float _683;
  float _685;
  float _686;
  float _687;
  float _689;
  float _690;
  float _691;
  float _693;
  float _694;
  float _695;
  float _697;
  float _698;
  float _699;
  float _711;
  int _713;
  float _714;
  float _716;
  uint _726;
  uint _734;
  uint _742;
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
  bool _848;
  float _874;
  float _875;
  float _876;
  float _877;
  bool _888;
  float _901;
  float _902;
  float _903;
  float _905;
  float _906;
  float _907;
  float _909;
  float _910;
  float _911;
  float _913;
  float _914;
  float _915;
  float _927;
  float _953;
  float _954;
  bool _965;
  bool _981;
  float _984;
  float _985;
  float _986;
  float _988;
  float _989;
  float _990;
  float _991;
  float _992;
  float _993;
  float _995;
  float _996;
  float _997;
  float _999;
  float _1000;
  float _1001;
  float _1003;
  float _1004;
  float _1005;
  float _1007;
  float _1008;
  float _1009;
  float _1021;
  float _1033;
  float _1034;
  float _1041;
  float _1043;
  float _1047;
  float _1048;
  float _1049;
  float _1050;
  bool _1061;
  float _1076;
  float _1077;
  float _1078;
  float _1079;
  float _1080;
  float _1081;
  float _1083;
  float _1084;
  float _1085;
  float _1087;
  float _1088;
  float _1089;
  float _1091;
  float _1092;
  float _1093;
  float _1095;
  float _1096;
  float _1097;
  float _1109;
  float _1131;
  float _1132;
  bool _1143;
  float _1159;
  float _1160;
  float _1177;
  float _1178;
  float _1179;
  float _1181;
  float _1182;
  float _1183;
  float _1185;
  float _1186;
  float _1187;
  float _1189;
  float _1190;
  float _1191;
  float _1195;
  float _1199;
  float _1203;
  float _1218;
  float4 _1222;
  float _1227;
  float _1232;
  float _1234;
  float _1241;
  float _1250;
  bool _1251;
  float _1254;
  float _1257;
  float _1258;
  float _1260;
  float _1261;
  float _1268;
  float _1272;
  float _1274;
  float _1278;
  float _1279;
  float _1282;
  float _1289;
  float _1294;
  float _1296;
  float _1304;
  float _1306;
  float _1310;
  float _1311;
  float _1314;
  float _1321;
  float _1326;
  float _1328;
  float _1334;
  float _1335;
  float _1336;
  float _1337;
  float _1345;
  float _1346;
  float _1352;
  float _1357;
  float _1359;
  float _1363;
  float _1371;
  float _1378;
  float2 _1406;
  int _1410;
  float _1423;
  float _1424;
  float _1428;
  float _1430;
  float _1446;
  float _1447;
  float _1448;
  float _1467;
  float _1469;
  float _1474;
  float _1482;
  float _1486;
  float _1489;
  float _1495;
  float _1516;
  float _1517;
  float _1525;
  float _1527;
  float _1534;
  float _1536;
  float _1538;
  float _1540;
  float _1542;
  float _1544;
  float4 _1548;
  float _1549;
  float _1550;
  float _1551;
  float _1552;
  float _1566;
  float _1567;
  float _1568;
  float4 _1576;
  float _1577;
  float _1578;
  float _1579;
  int _1586;
  int _1587;
  int _1588;
  int _1601;
  float _1608;
  float _1609;
  float _1610;
  float _1615;
  float _1616;
  float _1617;
  float _1618;
  float _1619;
  float _1620;
  float _1624;
  float _1625;
  float _1626;
  float _1628;
  float _1637;
  float4 _1640;
  float4 _1646;
  float _1662;
  float _1665;
  float _1667;
  float _1668;
  float _1669;
  int _1679;
  float4 _1685;
  float _1686;
  float _1687;
  float _1688;
  float _1689;
  float _1703;
  float _1704;
  float _1705;
  float4 _1713;
  float _1714;
  float _1715;
  float _1716;
  int _1723;
  int _1724;
  int _1725;
  int _1738;
  float _1749;
  float _1750;
  float _1751;
  float _1753;
  float _1762;
  float4 _1763;
  float4 _1768;
  float _1784;
  float _1787;
  float _1789;
  float _1790;
  float _1791;
  float4 _1803;
  float _1804;
  float _1805;
  float _1806;
  float _1807;
  float _1821;
  float _1822;
  float _1823;
  float4 _1831;
  float _1832;
  float _1833;
  float _1834;
  int _1841;
  int _1842;
  int _1843;
  int _1856;
  float _1863;
  float _1864;
  float _1865;
  float _1867;
  float _1876;
  float4 _1877;
  float4 _1882;
  float _1898;
  float _1901;
  float _1911;
  float _1927;
  float _1928;
  float _1929;
  float _1930;
  float _1932;
  float _1933;
  float _1934;
  float _1935;
  float _1937;
  float _1938;
  float _1939;
  float _1940;
  float _1942;
  float _1943;
  float _1944;
  float _1945;
  float _1947;
  float _1948;
  float _1949;
  float _1950;
  float _1952;
  float _1953;
  float _1954;
  float _1955;
  float _1957;
  float _1958;
  float _1959;
  float _1963;
  float _1964;
  float _1965;
  float _1967;
  float _1968;
  float _1969;
  float _1972;
  float _1973;
  float _1974;
  float _2002;
  float _2003;
  float _2004;
  float _2010;
  float _2040;
  float _2050;
  float _2051;
  float _2052;
  float _2053;
  float _2067;
  float _2071;
  float _2072;
  float _2073;
  float _2083;
  float _2084;
  float _2085;
  float _2087;
  float _2088;
  float _2089;
  float _2090;
  float _2091;
  float _2092;
  float _2094;
  float _2096;
  float _2098;
  float _2099;
  float _2112;
  float _2115;
  float _2116;
  float _2118;
  float _2126;
  float _2136;
  float _2137;
  float _2138;
  float _2173;
  float _2186;
  float _2187;
  float _2188;
  float _2190;
  float _2194;
  float _2195;
  float _2196;
  float _2197;
  float _2198;
  float _2199;
  bool _2201;
  float _2205;
  float _2206;
  float _2207;
  bool _2208;
  float _2212;
  float _2213;
  float _2214;
  float _2215;
  float _2216;
  float _2217;
  float _2218;
  float _2222;
  bool _2223;
  float _2224;
  float _2225;
  float _2226;
  float _2229;
  float _2236;
  float _2237;
  float _2238;
  float _2241;
  float _2245;
  bool _2246;
  float _2249;
  float _2256;
  float _2257;
  float _2258;
  float _2261;
  float _2262;
  float _2263;
  float _2264;
  float _2265;
  float _2266;
  float _2267;
  float _2268;
  float _2271;
  float _2274;
  float _2277;
  float _2280;
  float _2290;
  float _2294;
  float _2300;
  float _2303;
  float _2306;
  float _2308;
  float _2313;
  float _2316;
  float _2323;
  float _2328;
  float _2333;
  float _2347;
  float _2355;
  float _2356;
  float _2357;
  float _2358;
  float _2359;
  float _2360;
  float _2364;
  float _2365;
  float _2366;
  float _2370;
  float _2371;
  float _2372;
  float _2382;
  float _2383;
  int _2385;
  int _2386;
  float _2389;
  float _2391;
  int _2395;
  int _2396;
  float _2419;
  float _2420;
  float _2421;
  float _2427;
  float _2428;
  float _2429;
  float _2430;
  float _2431;
  float _2432;
  float _2435;
  float _2438;
  float _2439;
  int _2442;
  int _2443;
  float _2445;
  float _2446;
  float _2447;
  float _2448;
  float _2449;
  float _2450;
  int _2453;
  float _2460;
  int _2462;
  uint2 _2466;
  int _2473;
  int _2482;
  uint _2483;
  int _2485;
  float2 _2495;
  float _2498;
  float _2499;
  float _2500;
  float _2501;
  float _2503;
  float _2504;
  float _2505;
  float _2506;
  int _2508;
  int _2509;
  int _2511;
  int _2512;
  float _2519;
  float _2520;
  float _2526;
  float _2527;
  float _2528;
  float _2530;
  float _2531;
  float _2532;
  float _2533;
  float _2537;
  float _2538;
  float _2539;
  float _2541;
  float _2542;
  float _2543;
  float _2544;
  float _2547;
  float _2550;
  float _2553;
  float _2561;
  float _2585;
  float _2589;
  float _2607;
  float _2608;
  float _2609;
  float _2615;
  float _2616;
  float _2617;
  float _2618;
  float _2619;
  bool _2620;
  float _2624;
  float _2640;
  float _2641;
  float _2646;
  float _2650;
  float _2651;
  float _2652;
  float _2654;
  float _2655;
  float _2656;
  float _2657;
  float _2658;
  float _2660;
  float _2662;
  float _2667;
  float _2668;
  float _2670;
  float _2685;
  float _2705;
  float _2712;
  float _2713;
  float _2714;
  float _2715;
  float _2720;
  float _2721;
  float _2722;
  float _2723;
  float _2725;
  float _2726;
  float _2727;
  float _2728;
  float _2732;
  float _2733;
  float _2734;
  float _2736;
  float _2737;
  float _2738;
  float _2739;
  float _2742;
  float _2745;
  float _2748;
  float _2750;
  float _2751;
  float _2752;
  float _2753;
  float _2760;
  float _2763;
  float _2771;
  bool _2774;
  bool _2775;
  bool _2776;
  bool _2777;
  float _2794;
  float _2803;
  float _2804;
  float _2805;
  float _2806;
  float _2810;
  float _2811;
  float _2812;
  float _2813;
  float _2815;
  float _2820;
  float _2824;
  float _2825;
  float _2826;
  float _2830;
  float _2834;
  float _2849;
  float _2853;
  float _2863;
  float _2867;
  float _2877;
  float _2885;
  float _2889;
  float _2890;
  float _2891;
  float _2899;
  float _2912;
  float _2913;
  float _2914;
  float _2915;
  float _2916;
  float _2917;
  float _2918;
  float _2920;
  float _2921;
  float _2922;
  float _2923;
  float _2925;
  float _2927;
  float _2929;
  float _2933;
  float _2934;
  float _2936;
  float _2950;
  float _2957;
  float4 _2986;
  float _2995;
  float _2997;
  float _2999;
  float _3000;
  float _3022;
  float _3045;
  float _3047;
  float _3048;
  float _3049;
  float _3050;
  float _3065;
  float _3066;
  float4 _3069;
  float4 _3074;
  float _3080;
  float _3084;
  float _3085;
  float _3086;
  float _3087;
  bool _3102;
  int _3128;
  int _3129;
  float _3131;
  float _3133;
  float _3134;
  float _3135;
  int _3140;
  int _3149;
  float _3152;
  float _3158;
  float _3160;
  float _3164;
  bool _3165;
  float _3166;
  float _3174;
  float _3175;
  float _3176;
  float _3178;
  bool _3179;
  int _3181;
  int _3183;
  int _3184;
  int _3203;
  uint _3208;
  int _3209;
  int _3211;
  float _3223;
  float _3226;
  float _3231;
  float _3232;
  float _3244;
  float _3245;
  float4 _3247;
  float4 _3252;
  float _3289;
  bool _3312;
  int _3317;
  int _3318;
  float _3358;
  float _3359;
  float _3360;
  float _3361;
  float _3374;
  float _3375;
  float _3376;
  float _3377;
  float _3380;
  float4 _3392;
  float _3396;
  float4 _3407;
  uint4 _3415;
  float _3421;
  float _3424;
  float _3428;
  float _3432;
  float _3433;
  float _3434;
  float4 _3454;
  float _3460;
  float _3461;
  float _3462;
  float _3463;
  float _3465;
  float _3473;
  float _3474;
  float _3475;
  float _3476;
  float _3478;
  float _3505;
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
    _128 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticPointMirror, float2(TEXCOORD.x, TEXCOORD.y), 0.0f);
    _3587 = _128.x;
    _3588 = _128.y;
    _3589 = _128.z;
    _3590 = _128.w;  // [sem: _3__36__0__0__g_sceneColor_sampleLod_derived]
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
    if (_247) {
      _279 = select(_263, 1.33f, 1.0f);
      _280 = select(_263, 1.0f, 1.33f);
      _282 = saturate(saturate(dot(float3(_241, _242, _243), float3(_274, _275, _276))));  // [sem: expr_sat]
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
    _539 = dot(float3(_241, _242, _243), float3(_274, _275, _276));
    _541 = abs(_539) + 0.001f;
    _545 = _104 - ((_274 * _244) / _541);
    _546 = _105 - ((_275 * _244) / _541);
    _547 = _106 - ((_276 * _244) / _541);
    _550 = (int)(floor(_534));
    _551 = (int)(floor(_535));
    _556 = abs(_534 - ((float)((int)(_550))));
    _557 = abs(_535 - ((float)((int)(_551))));
    _574 = ((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(((int)(select(((_550 & 1) == 0), _556, (1.0f - _556)) * _338)), ((int)(select(((_551 & 1) == 0), _557, (1.0f - _557)) * _339)), 0)))).x) & 16777215)))) * 5.960465e-08f;
    _576 = (_534 * 2.0f) + -1.0f;
    _578 = 1.0f - (_535 * 2.0f);
    _579 = max(1e-07f, _574);
    _595 = mad(_365, _579, mad(_360, _578, (_576 * _355))) + _370;
    if (!(!(_574 >= _61.x))) {
      _602 = TEXCOORD.x;
      _603 = TEXCOORD.y;
      _604 = _349;
      _605 = _387;
      _606 = _388;
      _607 = _389;
    } else {
      _602 = _534;
      _603 = _535;
      _604 = _574;
      _605 = ((mad(_362, _579, mad(_357, _578, (_576 * _352))) + _367) / _595);
      _606 = ((mad(_363, _579, mad(_358, _578, (_576 * _353))) + _368) / _595);
      _607 = ((mad(_364, _579, mad(_359, _578, (_576 * _354))) + _369) / _595);
    }
    _618 = __3__36__0__0__g_extinction.Load(int3(_58, _59, 0));  // [sem: _3__36__0__0__g_extinction_load]
    _623 = _618.w * 10.0f;  // [sem: _3__36__0__0__g_extinction_load_derived]
    _636 = _623 / (((max(0.001f, _618.x) + -1.0f) * _245) + 1.0f);
    _637 = _623 / (((max(0.001f, _618.y) + -1.0f) * _245) + 1.0f);
    _638 = _623 / (((max(0.001f, _618.z) + -1.0f) * _245) + 1.0f);
    _639 = _636 * _618.x;
    _640 = _637 * _618.y;
    _641 = _638 * _618.z;
    _654 = ((_637 * 0.33951f) + (_636 * 0.61312f)) + (_638 * 0.04737f);
    _655 = ((_637 * 0.91636f) + (_636 * 0.0702f)) + (_638 * 0.01345f);
    _656 = ((_637 * 0.10958f) + (_636 * 0.02062f)) + (_638 * 0.8698f);
    _669 = ((_640 * 0.33951f) + (_639 * 0.61312f)) + (_641 * 0.04737f);
    _670 = ((_640 * 0.91636f) + (_639 * 0.0702f)) + (_641 * 0.01345f);
    _671 = ((_640 * 0.10958f) + (_639 * 0.02062f)) + (_641 * 0.8698f);
    _673 = _viewPos.x;
    _674 = _viewPos.y;
    _675 = -0.0f - _674;
    _676 = _viewPos.z;
    _677 = _111 - _673;
    _678 = _112 - _674;
    _679 = _113 - _676;
    _681 = _dynmaicShadowSizeAndInvSize.y;
    _682 = _dynmaicShadowSizeAndInvSize.z;
    _683 = _dynmaicShadowSizeAndInvSize.w;
    _685 = _dynamicShadowProjRelativeTexScale[1][0].x;
    _686 = _dynamicShadowProjRelativeTexScale[1][1].x;
    _687 = _dynamicShadowProjRelativeTexScale[1][2].x;
    _689 = _dynamicShadowProjRelativeTexScale[1][0].y;
    _690 = _dynamicShadowProjRelativeTexScale[1][1].y;
    _691 = _dynamicShadowProjRelativeTexScale[1][2].y;
    _693 = _dynamicShadowProjRelativeTexScale[1][0].z;
    _694 = _dynamicShadowProjRelativeTexScale[1][1].z;
    _695 = _dynamicShadowProjRelativeTexScale[1][2].z;
    _697 = _dynamicShadowProjRelativeTexScale[1][0].w;
    _698 = _dynamicShadowProjRelativeTexScale[1][1].w;
    _699 = _dynamicShadowProjRelativeTexScale[1][2].w;
    _711 = mad(_695, _679, mad(_691, _678, (_687 * _677))) + _699;
    _713 = _frameNumber.x;
    _714 = (float)((uint)((uint)(_59)));
    _716 = (float)((uint)((uint)(_58)));
    _726 = (uint)((uint)((((int)((uint)((uint)((uint)(_713)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_713)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_713)) >> 5) + (int)(-939442524)))) + (uint)((uint)((_338 * _714) + _716));
    _734 = (uint)((uint)((((int)((uint)((uint)((uint)(_726)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_726)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_726)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_713));
    _742 = (uint)((uint)((((int)((uint)((uint)((uint)(_734)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_734)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_734)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_726));
    _750 = (uint)((uint)((((int)((uint)((uint)((uint)(_742)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_742)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_742)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_734));
    _758 = (uint)((uint)((((int)((uint)((uint)((uint)(_750)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_750)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_750)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_742));
    _766 = (uint)((uint)((((int)((uint)((uint)((uint)(_758)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_758)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_758)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_750));
    _774 = (uint)((uint)((((int)((uint)((uint)((uint)(_766)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_766)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_766)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_758));
    _782 = (uint)((uint)((((int)((uint)((uint)((uint)(_774)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_774)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_774)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_766));
    _790 = (uint)((uint)((((int)((uint)((uint)((uint)(_782)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_782)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_782)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_774));
    _798 = (uint)((uint)((((int)((uint)((uint)((uint)(_790)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_790)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_790)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_782));
    _806 = (uint)((uint)((((int)((uint)((uint)((uint)(_798)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_798)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_798)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_790));
    _814 = (uint)((uint)((((int)((uint)((uint)((uint)(_806)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_806)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_806)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_798));
    _822 = (uint)((uint)((((int)((uint)((uint)((uint)(_814)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_814)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_814)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_806));
    _830 = (uint)((uint)((((int)((uint)((uint)((uint)(_822)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_822)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_822)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_814));
    _838 = (uint)((uint)((((int)((uint)((uint)((uint)(_830)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_830)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_830)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_822));
    _846 = (uint)((uint)((((int)((uint)((uint)((uint)(_838)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_838)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_838)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_830));
    _848 = ((_838 & 16777215) == 0);
    if (_848) {
      _859 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_846)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_846)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_846)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_838))));
    } else {
      _859 = _838;
    }
    _874 = (mad(_693, _679, mad(_689, _678, (_685 * _677))) + _697) + (((_682 * 9.834767e-08f) * ((float)((uint)((uint)(((int)((uint)((uint)(_859)) * (uint)(48271))) & 16777215))))) - (_682 * 0.82500005f));
    _875 = (mad(_694, _679, mad(_690, _678, (_686 * _677))) + _698) + (((_683 * 9.834767e-08f) * ((float)((uint)((uint)(((int)((uint)((uint)(_859)) * (uint)(-1964877855))) & 16777215))))) - (_683 * 0.82500005f));
    _876 = 4.0f / _681;
    _877 = 1.0f - _876;
    if (!or(or((!(_874 >= _876)), (!(_874 <= _877))), (!(_875 <= _877)))) {
      _888 = and((_711 >= -1.0f), and((_711 <= 1.0f), (_875 >= _876)));
      _895 = select(_888, _874, 0.0f);
      _896 = select(_888, _875, 0.0f);
      _897 = select(_888, _711, 0.0f);
      _898 = select(_888, 2e-05f, 0.0f);
      _899 = ((int)(uint)(_888));
    } else {
      _895 = 0.0f;
      _896 = 0.0f;
      _897 = 0.0f;
      _898 = 0.0f;
      _899 = 0;
    }
    _901 = _dynamicShadowProjRelativeTexScale[0][0].x;
    _902 = _dynamicShadowProjRelativeTexScale[0][1].x;
    _903 = _dynamicShadowProjRelativeTexScale[0][2].x;
    _905 = _dynamicShadowProjRelativeTexScale[0][0].y;
    _906 = _dynamicShadowProjRelativeTexScale[0][1].y;
    _907 = _dynamicShadowProjRelativeTexScale[0][2].y;
    _909 = _dynamicShadowProjRelativeTexScale[0][0].z;
    _910 = _dynamicShadowProjRelativeTexScale[0][1].z;
    _911 = _dynamicShadowProjRelativeTexScale[0][2].z;
    _913 = _dynamicShadowProjRelativeTexScale[0][0].w;
    _914 = _dynamicShadowProjRelativeTexScale[0][1].w;
    _915 = _dynamicShadowProjRelativeTexScale[0][2].w;
    _927 = mad(_911, _679, mad(_907, _678, (_903 * _677))) + _915;
    if (_848) {
      _938 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_846)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_846)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_846)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_838))));
    } else {
      _938 = _838;
    }
    _953 = (mad(_909, _679, mad(_905, _678, (_901 * _677))) + _913) + (((_682 * 1.9669534e-07f) * ((float)((uint)((uint)(((int)((uint)((uint)(_938)) * (uint)(48271))) & 16777215))))) - (_682 * 1.6500001f));
    _954 = (mad(_910, _679, mad(_906, _678, (_902 * _677))) + _914) + (((_683 * 1.9669534e-07f) * ((float)((uint)((uint)(((int)((uint)((uint)(_938)) * (uint)(-1964877855))) & 16777215))))) - (_683 * 1.6500001f));
    if (!or(or((!(_953 >= _876)), (!(_953 <= _877))), (!(_954 <= _877)))) {
      _965 = and((_927 >= -1.0f), and((_927 <= 1.0f), (_954 >= _876)));
      _974 = select(_965, _953, _895);
      _975 = select(_965, _954, _896);
      _976 = select(_965, _927, _897);
      _977 = select(_965, 5e-06f, _898);
      _978 = select(_965, 1, _899);
      _979 = select(_965, 1, _899);
      _980 = select(_965, 0, _899);
    } else {
      _974 = _895;
      _975 = _896;
      _976 = _897;
      _977 = _898;
      _978 = _899;
      _979 = _899;
      _980 = _899;
    }
    _981 = (_979 == 0);
    [branch]
    if (_981) {
      _984 = _shadowSizeAndInvSize.y;
      _985 = _shadowSizeAndInvSize.z;
      _986 = _shadowSizeAndInvSize.w;
      _988 = _staticShadowPosition[1].x;
      _989 = _staticShadowPosition[1].y;
      _990 = _staticShadowPosition[1].z;
      _991 = _111 - _988;
      _992 = _112 - _989;
      _993 = _113 - _990;
      _995 = _shadowProjRelativeTexScale[1][0].x;
      _996 = _shadowProjRelativeTexScale[1][1].x;
      _997 = _shadowProjRelativeTexScale[1][2].x;
      _999 = _shadowProjRelativeTexScale[1][0].y;
      _1000 = _shadowProjRelativeTexScale[1][1].y;
      _1001 = _shadowProjRelativeTexScale[1][2].y;
      _1003 = _shadowProjRelativeTexScale[1][0].z;
      _1004 = _shadowProjRelativeTexScale[1][1].z;
      _1005 = _shadowProjRelativeTexScale[1][2].z;
      _1007 = _shadowProjRelativeTexScale[1][0].w;
      _1008 = _shadowProjRelativeTexScale[1][1].w;
      _1009 = _shadowProjRelativeTexScale[1][2].w;
      _1021 = mad(_1005, _993, mad(_1001, _992, (_997 * _991))) + _1009;
      if (_848) {
        _1032 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_846)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_846)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_846)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_838))));
      } else {
        _1032 = _838;
      }
      _1033 = _985 * 2.0f;
      _1034 = _986 * 2.0f;
      _1041 = _985 * 2.3841858e-07f;
      _1043 = _986 * 2.3841858e-07f;
      _1047 = (mad(_1003, _993, mad(_999, _992, (_995 * _991))) + _1007) + ((((float)((uint)((uint)(((int)((uint)((uint)(_1032)) * (uint)(48271))) & 16777215)))) * _1041) - _1033);
      _1048 = (mad(_1004, _993, mad(_1000, _992, (_996 * _991))) + _1008) + ((((float)((uint)((uint)(((int)((uint)((uint)(_1032)) * (uint)(-1964877855))) & 16777215)))) * _1043) - _1034);
      _1049 = 2.0f / _984;
      _1050 = 1.0f - _1049;
      if (!or(or((!(_1047 >= _1049)), (!(_1047 <= _1050))), (!(_1048 <= _1050)))) {
        _1061 = and((_1021 >= 0.0001f), and((_1021 <= 1.0f), (_1048 >= _1049)));
        _1069 = select(_1061, _1047, _974);
        _1070 = select(_1061, _1048, _975);
        _1071 = select(_1061, _1021, _976);
        _1072 = select(_1061, 0.0002f, _977);
        _1073 = select(_1061, 1, _978);
        _1074 = select(_1061, 1, _980);
      } else {
        _1069 = _974;
        _1070 = _975;
        _1071 = _976;
        _1072 = _977;
        _1073 = _978;
        _1074 = _980;
      }
      _1076 = _staticShadowPosition[0].x;
      _1077 = _staticShadowPosition[0].y;
      _1078 = _staticShadowPosition[0].z;
      _1079 = _111 - _1076;
      _1080 = _112 - _1077;
      _1081 = _113 - _1078;
      _1083 = _shadowProjRelativeTexScale[0][0].x;
      _1084 = _shadowProjRelativeTexScale[0][1].x;
      _1085 = _shadowProjRelativeTexScale[0][2].x;
      _1087 = _shadowProjRelativeTexScale[0][0].y;
      _1088 = _shadowProjRelativeTexScale[0][1].y;
      _1089 = _shadowProjRelativeTexScale[0][2].y;
      _1091 = _shadowProjRelativeTexScale[0][0].z;
      _1092 = _shadowProjRelativeTexScale[0][1].z;
      _1093 = _shadowProjRelativeTexScale[0][2].z;
      _1095 = _shadowProjRelativeTexScale[0][0].w;
      _1096 = _shadowProjRelativeTexScale[0][1].w;
      _1097 = _shadowProjRelativeTexScale[0][2].w;
      _1109 = mad(_1093, _1081, mad(_1089, _1080, (_1085 * _1079))) + _1097;
      if (_848) {
        _1120 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_846)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_846)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_846)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_838))));
      } else {
        _1120 = _838;
      }
      _1131 = (mad(_1091, _1081, mad(_1087, _1080, (_1083 * _1079))) + _1095) + ((((float)((uint)((uint)(((int)((uint)((uint)(_1120)) * (uint)(48271))) & 16777215)))) * _1041) - _1033);
      _1132 = (mad(_1092, _1081, mad(_1088, _1080, (_1084 * _1079))) + _1096) + ((((float)((uint)((uint)(((int)((uint)((uint)(_1120)) * (uint)(-1964877855))) & 16777215)))) * _1043) - _1034);
      if (!or(or((!(_1131 >= _1049)), (!(_1131 <= _1050))), (!(_1132 <= _1050)))) {
        _1143 = and((_1109 >= 0.0001f), and((_1109 <= 1.0f), (_1132 >= _1049)));
        _1151 = select(_1143, _1131, _1069);
        _1152 = select(_1143, _1132, _1070);
        _1153 = select(_1143, _1109, _1071);
        _1154 = select(_1143, 0.0002f, _1072);
        _1155 = select(_1143, 1, _1073);
        _1156 = select(_1143, 0, _1074);
      } else {
        _1151 = _1069;
        _1152 = _1070;
        _1153 = _1071;
        _1154 = _1072;
        _1155 = _1073;
        _1156 = _1074;
      }
    } else {
      _1151 = _974;
      _1152 = _975;
      _1153 = _976;
      _1154 = _977;
      _1155 = _978;
      _1156 = _980;
    }
    [branch]
    if (!(_1155 == 0)) {
      _1159 = _1153 - _1154;
      _1160 = (float)((uint)((uint)(_1156)));
      if (_981) {
        _1175 = saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1151, _1152, _1160), _1159)).x));
      } else {
        _1175 = saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1151, _1152, _1160), _1159)).x));
      }
    } else {
      _1175 = 1.0f;  // [sem: expr_sat]
    }
    _1177 = _terrainShadowProjRelativeTexScale[0].x;
    _1178 = _terrainShadowProjRelativeTexScale[1].x;
    _1179 = _terrainShadowProjRelativeTexScale[2].x;
    _1181 = _terrainShadowProjRelativeTexScale[0].y;
    _1182 = _terrainShadowProjRelativeTexScale[1].y;
    _1183 = _terrainShadowProjRelativeTexScale[2].y;
    _1185 = _terrainShadowProjRelativeTexScale[0].z;
    _1186 = _terrainShadowProjRelativeTexScale[1].z;
    _1187 = _terrainShadowProjRelativeTexScale[2].z;
    _1189 = _terrainShadowProjRelativeTexScale[0].w;
    _1190 = _terrainShadowProjRelativeTexScale[1].w;
    _1191 = _terrainShadowProjRelativeTexScale[2].w;
    _1195 = mad(_1185, _679, mad(_1181, _678, (_1177 * _677))) + _1189;
    _1199 = mad(_1186, _679, mad(_1182, _678, (_1178 * _677))) + _1190;
    _1203 = mad(_1187, _679, mad(_1183, _678, (_1179 * _677))) + _1191;
    if (saturate(_1195) == _1195) {
      if (and((_1203 >= 0.0001f), and((_1203 <= 1.0f), (saturate(_1199) == _1199)))) {
        _1218 = frac((_1195 * 1024.0f) + -0.5f);
        _1222 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_1195, _1199));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
        _1227 = _1203 + -0.005f;
        _1232 = select((_1222.w > _1227), 1.0f, 0.0f);
        _1234 = select((_1222.x > _1227), 1.0f, 0.0f);
        _1241 = ((select((_1222.z > _1227), 1.0f, 0.0f) - _1232) * _1218) + _1232;
        _1247 = saturate((((((select((_1222.y > _1227), 1.0f, 0.0f) - _1234) * _1218) + _1234) - _1241) * frac((_1199 * 1024.0f) + -0.5f)) + _1241);
      } else {
        _1247 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _1247 = 1.0f;  // [sem: expr_sat]
    }
    _1250 = _sunDirection.y;
    _1251 = (_1250 > 0.0f);
    bool __branch_chain_1246;
    if (_1251) {
      __branch_chain_1246 = true;
    } else {
      _1254 = _moonDirection.y;
      if (_1250 > _1254) {
        __branch_chain_1246 = true;
      } else {
        __branch_chain_1246 = false;
      }
    }
    if (__branch_chain_1246) {
      _1257 = _sunDirection.x;
      _1258 = _sunDirection.z;
      _1263 = _1257;
      _1264 = _1250;
      _1265 = _1258;
    } else {
      _1260 = _moonDirection.x;
      _1261 = _moonDirection.z;
      _1263 = _1260;
      _1264 = _1254;
      _1265 = _1261;
    }
    bool __defer_1262_1270 = false;
    if (_1251) {
      __defer_1262_1270 = true;
    } else {
      _1268 = _moonDirection.y;
      if (_1250 > _1268) {
        __defer_1262_1270 = true;
      } else {
        _1304 = _precomputedAmbient7.w;
        _1306 = _underwaterLightExtinction;
        if (!(_1306 == 0.0f)) {
          _1310 = _atmosphereSeaBaseline;
          _1311 = _underwaterExtinctionStartDepth;
          _1314 = _underwaterExtinctionEndDepth;
          _1319 = saturate(((_675 - _1311) + _1310) / (_1314 - _1311));  // [sem: expr_sat]
        } else {
          _1319 = 0.0f;  // [sem: expr_sat]
        }
        _1321 = _underwatertExtinctionScale.x;
        _1326 = _exposure0.x;
        _1328 = _inverseExposureBoostMax;
        _1334 = _moonDirection.x;
        _1335 = _moonDirection.z;
        _1336 = _sunDirection.x;
        _1337 = _sunDirection.z;
        _1343 = ((exp2(((-0.0f - ((_1306 * _1319) * _1321)) / min(_1328, max(1.0f, _1326))) * 1.442695f) * _1304) * (0.5f - (dot(float3(_1336, _1250, _1337), float3(_1334, _1268, _1335)) * 0.5f)));
      }
    }
    if (__defer_1262_1270) {
      _1272 = _precomputedAmbient7.y;
      _1274 = _underwaterLightExtinction;
      if (!(_1274 == 0.0f)) {
        _1278 = _atmosphereSeaBaseline;
        _1279 = _underwaterExtinctionStartDepth;
        _1282 = _underwaterExtinctionEndDepth;
        _1287 = saturate(((_675 - _1279) + _1278) / (_1282 - _1279));  // [sem: expr_sat]
      } else {
        _1287 = 0.0f;  // [sem: expr_sat]
      }
      _1289 = _underwatertExtinctionScale.x;
      _1294 = _exposure0.x;
      _1296 = _inverseExposureBoostMax;
      _1343 = (exp2(((-0.0f - ((_1274 * _1287) * _1289)) / min(_1296, max(1.0f, _1294))) * 1.442695f) * _1272);
    }
    _1345 = _earthRadius;
    _1346 = _1345 + _112;
    _1352 = sqrt(((_113 * _113) + (_111 * _111)) + (_1346 * _1346));
    _1357 = dot(float3((_111 / _1352), (_1346 / _1352), (_113 / _1352)), float3(_1263, _1264, _1265));
    _1359 = _atmosphereThickness;
    _1363 = min(max(((_1352 - _1345) / _1359), 16.0f), (_1359 + -16.0f));
    _1371 = max(_1363, 0.0f);
    _1378 = (-0.0f - sqrt((_1371 + (_1345 * 2.0f)) * _1371)) / (_1371 + _1345);
    if (_1357 > _1378) {
      _1401 = ((exp2(log2(saturate((_1357 - _1378) / (1.0f - _1378))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _1401 = ((exp2(log2(saturate((_1378 - _1357) / (_1378 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    _1406 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_1363 + -16.0f) / (_1359 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _1401), 0.0f);
    _1410 = _rayleighScatteringColor;
    _1423 = _mieAerosolDensity;
    _1424 = _mieAerosolAbsorption;
    _1428 = ((_1406.y * 2e-05f) * _1423) * (_1424 + 1.0f);
    _1430 = _ozoneRatio;
    _1446 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_1410)) >> 16) & 255)))) * 1.9607843e-07f) + (_1430 * 2.0556001e-06f)) * _1406.x) + _1428) * -1.442695f);
    _1447 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_1410)) >> 8) & 255)))) * 1.9607843e-07f) + (_1430 * 4.9788005e-06f)) * _1406.x) + _1428) * -1.442695f);
    _1448 = exp2(((((_1430 * 2.1360002e-07f) + (((float)((uint)((uint)(_1410 & 255)))) * 1.9607843e-07f)) * _1406.x) + _1428) * -1.442695f);
    _1467 = sqrt((_677 * _677) + (_679 * _679));
    _1469 = _cloudAltitude;
    _1474 = _1469 - (max(((_1467 * _1467) + -400000.0f), 0.0f) * 1e-06f);
    _1482 = _cloudThickness;
    _1486 = (_1482 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_1264 > 0.0f))) - (int)((int)(uint)((int)(_1264 < 0.0f)))))) * 0.5f))) + _1474;
    if (_112 < _1474) {
      _1489 = dot(float3(0.0f, 1.0f, 0.0f), float3(_1263, _1264, _1265));
      _1495 = select((abs(_1489) < 1e-08f), 1e+08f, ((_1486 - dot(float3(0.0f, 1.0f, 0.0f), float3(_111, _112, _113))) / _1489));
      _1501 = ((_1495 * _1263) + _111);
      _1502 = _1486;
      _1503 = ((_1495 * _1265) + _113);
    } else {
      _1501 = _111;
      _1502 = _112;
      _1503 = _113;
    }
    _1516 = _cloudScatteringCoefficient;
    _1517 = _distanceScale;
    _1525 = saturate(abs(_1264) * 4.0f);  // [sem: expr_sat]
    _1527 = (_1525 * _1525) * exp2(((_1517 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3((((_1501 - _673) * 5e-05f) + 0.5f), ((_1502 - _1469) / _1482), (((_1503 - _676) * 5e-05f) + 0.5f)), 0.0f)).x)) * (_1516 / _1517));
    _1534 = ((1.0f - _1527) * saturate(((_112 - _1469) - _1482) * 0.1f)) + _1527;
    _1536 = _cubemapViewPosRelative.w;
    _1538 = _1536 * (_1343 * min(_1175, _1247));
    _1540 = (_1538 * (((_1447 * 0.33951f) + (_1446 * 0.61312f)) + (_1448 * 0.04737f))) * _1534;
    _1542 = (_1538 * (((_1447 * 0.91636f) + (_1446 * 0.0702f)) + (_1448 * 0.01345f))) * _1534;
    _1544 = (_1538 * (((_1447 * 0.10958f) + (_1446 * 0.02062f)) + (_1448 * 0.8698f))) * _1534;
    _1546 = 0;
    while(true) {
      _1548 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1546) + (int)(20)))];
      _1549 = _1548.x;
      _1550 = _1548.y;
      _1551 = _1548.z;
      _1552 = _1548.w;
      _1566 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
      _1567 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
      _1568 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
      _1576 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1546) + (int)(36)))];
      _1577 = _1576.x;
      _1578 = _1576.y;
      _1579 = _1576.z;
      _1586 = (int)(floor(((_1566 + _104) * _1552) + _1577));
      _1587 = (int)(floor(((_1567 + _105) * _1552) + _1578));
      _1588 = (int)(floor(((_1568 + _106) * _1552) + _1579));
      if (!and(and(and(((int)_1586 >= (int)((int)(_1549 + -63.0f))), ((int)_1586 < (int)((int)(_1549 + 63.0f)))), and(((int)_1587 >= (int)((int)(_1550 + -31.0f))), ((int)_1587 < (int)((int)(_1550 + 31.0f))))), and(((int)_1588 >= (int)((int)(_1551 + -63.0f))), ((int)_1588 < (int)((int)(_1551 + 63.0f)))))) {
        _1601 = (int)(_1546) + (int)(1);
        if ((uint)_1601 < (uint)8) {
          _1546 = _1601;
          continue;
        } else {
          _1604 = -10000;
        }
      } else {
        _1604 = _1546;
      }
      break;
      break;
    }
    if ((uint)_1604 < (uint)3) {
      _1608 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.x;
      _1609 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.y;
      _1610 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.z;
      _1615 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x;
      _1616 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y;
      _1617 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z;
      _1618 = (_1608 * _104) + _1615;
      _1619 = (_1609 * _105) + _1616;
      _1620 = (_1610 * _106) + _1617;
      _1624 = 1.0f / ((float)((uint)((uint)(1) << (_1604 & 31))));
      _1625 = _1618 * _1624;
      _1626 = _1619 * _1624;
      _1628 = frac(_1620 * _1624);
      _1637 = ((((float)((uint)((uint)((uint)(_1604)) * (uint)(66)))) + 1.0f) + ((select((_1628 < 0.0f), 1.0f, 0.0f) + _1628) * 64.0f)) * 0.003787879f;
      _1640 = __3__36__0__1__g_indirectCacheVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1625, _1626, _1637), 0.0f);
      _1646 = __3__36__0__1__g_indirectCacheChromaVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1625, _1626, _1637), 0.0f);
      _1662 = (max(0.0f, ((sqrt(((_1640.y * _1640.y) + (_1640.z * _1640.z)) + (_1640.w * _1640.w)) * 1.0233277f) + (_1640.x * 0.88622755f))) * 1.3333309f) - (_1646.y * 0.5f);
      _1665 = _1662 - (_1646.x * 0.5f);
      _1667 = max(0.0f, (_1665 + _1646.x));
      _1668 = max(0.0f, (_1662 + _1646.y));
      _1669 = max(0.0f, _1665);
      [branch]
      if (and((_1646.z == 0.0f), and(and((_1667 == 0.0f), (_1668 == 0.0f)), (_1669 == 0.0f)))) {
        _1679 = min((int)(3), (int)(((int)(_1604) + (int)(1))));
        if ((uint)_1679 < (uint)8) {
          _1683 = _1679;
          while(true) {
            _1685 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_1683)) + (uint)(20)))];
            _1686 = _1685.x;
            _1687 = _1685.y;
            _1688 = _1685.z;
            _1689 = _1685.w;
            _1703 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
            _1704 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
            _1705 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
            _1713 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_1683)) + (uint)(36)))];
            _1714 = _1713.x;
            _1715 = _1713.y;
            _1716 = _1713.z;
            _1723 = (int)(floor(((_1703 + _104) * _1689) + _1714));
            _1724 = (int)(floor(((_1704 + _105) * _1689) + _1715));
            _1725 = (int)(floor(((_1705 + _106) * _1689) + _1716));
            if (!and(and(and(((int)_1723 >= (int)((int)(_1686 + -63.0f))), ((int)_1723 < (int)((int)(_1686 + 63.0f)))), and(((int)_1724 >= (int)((int)(_1687 + -31.0f))), ((int)_1724 < (int)((int)(_1687 + 31.0f))))), and(((int)_1725 >= (int)((int)(_1688 + -63.0f))), ((int)_1725 < (int)((int)(_1688 + 63.0f)))))) {
              _1738 = (int)(_1683) + (int)(1);
              if ((uint)_1738 < (uint)8) {
                _1683 = _1738;
                continue;
              } else {
                _1741 = -10000;
              }
            } else {
              _1741 = _1683;
            }
            _1743 = _1741;
            break;
          }
        } else {
          _1743 = -10000;
        }
        if ((uint)_1743 < (uint)4) {
          _1749 = 1.0f / ((float)((uint)((uint)(1) << (_1743 & 31))));
          _1750 = _1749 * _1618;
          _1751 = _1749 * _1619;
          _1753 = frac(_1749 * _1620);
          _1762 = ((((float)((uint)((uint)((uint)(_1743)) * (uint)(66)))) + 1.0f) + ((select((_1753 < 0.0f), 1.0f, 0.0f) + _1753) * 64.0f)) * 0.003787879f;
          _1763 = __3__36__0__1__g_indirectCacheVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1750, _1751, _1762), 0.0f);
          _1768 = __3__36__0__1__g_indirectCacheChromaVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1750, _1751, _1762), 0.0f);
          _1784 = (max(0.0f, ((sqrt(((_1763.y * _1763.y) + (_1763.z * _1763.z)) + (_1763.w * _1763.w)) * 1.0233277f) + (_1763.x * 0.88622755f))) * 1.3333309f) - (_1768.y * 0.5f);
          _1787 = _1784 - (_1768.x * 0.5f);
          _1789 = max(0.0f, (_1787 + _1768.x));
          _1790 = max(0.0f, (_1784 + _1768.y));
          _1791 = max(0.0f, _1787);
          if (and((_1768.z == 0.0f), and(and((_1789 == 0.0f), (_1790 == 0.0f)), (_1791 == 0.0f)))) {
            _1801 = 3;
            while(true) {
              _1803 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1801) + (int)(20)))];
              _1804 = _1803.x;
              _1805 = _1803.y;
              _1806 = _1803.z;
              _1807 = _1803.w;
              _1821 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
              _1822 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
              _1823 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
              _1831 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1801) + (int)(36)))];
              _1832 = _1831.x;
              _1833 = _1831.y;
              _1834 = _1831.z;
              _1841 = (int)(floor(((_1821 + _104) * _1807) + _1832));
              _1842 = (int)(floor(((_1822 + _105) * _1807) + _1833));
              _1843 = (int)(floor(((_1823 + _106) * _1807) + _1834));
              if (!and(and(and(((int)_1841 >= (int)((int)(_1804 + -63.0f))), ((int)_1841 < (int)((int)(_1804 + 63.0f)))), and(((int)_1842 >= (int)((int)(_1805 + -31.0f))), ((int)_1842 < (int)((int)(_1805 + 31.0f))))), and(((int)_1843 >= (int)((int)(_1806 + -63.0f))), ((int)_1843 < (int)((int)(_1806 + 63.0f)))))) {
                _1856 = (int)(_1801) + (int)(1);
                if ((uint)_1856 < (uint)8) {
                  _1801 = _1856;
                  continue;
                } else {
                  _1859 = -10000;
                }
              } else {
                _1859 = _1801;
              }
              break;
              break;
            }
            _1863 = 1.0f / ((float)((uint)((uint)(1) << (_1859 & 31))));
            _1864 = _1863 * _1618;
            _1865 = _1863 * _1619;
            _1867 = frac(_1863 * _1620);
            _1876 = ((((float)((uint)((uint)((uint)(_1859)) * (uint)(66)))) + 1.0f) + ((select((_1867 < 0.0f), 1.0f, 0.0f) + _1867) * 64.0f)) * 0.003787879f;
            _1877 = __3__36__0__1__g_indirectCacheVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1864, _1865, _1876), 0.0f);
            _1882 = __3__36__0__1__g_indirectCacheChromaVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1864, _1865, _1876), 0.0f);
            _1898 = (max(0.0f, ((sqrt(((_1877.y * _1877.y) + (_1877.z * _1877.z)) + (_1877.w * _1877.w)) * 1.0233277f) + (_1877.x * 0.88622755f))) * 1.3333309f) - (_1882.y * 0.5f);
            _1901 = _1898 - (_1882.x * 0.5f);
            _1907 = max(0.0f, (_1901 + _1882.x));
            _1908 = max(0.0f, (_1898 + _1882.y));
            _1909 = max(0.0f, _1901);
            _1910 = _1882.z;
          } else {
            _1907 = _1789;
            _1908 = _1790;
            _1909 = _1791;
            _1910 = _1768.z;
          }
        } else {
          _1907 = _1667;
          _1908 = _1668;
          _1909 = _1669;
          _1910 = _1646.z;
        }
      } else {
        _1907 = _1667;
        _1908 = _1668;
        _1909 = _1669;
        _1910 = _1646.z;
      }
      _1911 = max(0.01f, _1910);
      _1922 = ((_1907 / _1911) * 3.1415927f);
      _1923 = ((_1908 / _1911) * 3.1415927f);
      _1924 = ((_1909 / _1911) * 3.1415927f);
      _1925 = saturate((_392 + -64.0f) * 0.0078125f);  // [sem: expr_sat]
    } else {
      _1922 = 0.0f;
      _1923 = 0.0f;
      _1924 = 0.0f;
      _1925 = 1.0f;  // [sem: expr_sat]
    }
    _1927 = _precomputedAmbient0.x;
    _1928 = _precomputedAmbient0.y;
    _1929 = _precomputedAmbient0.z;
    _1930 = _precomputedAmbient0.w;
    _1932 = _precomputedAmbient1.x;
    _1933 = _precomputedAmbient1.y;
    _1934 = _precomputedAmbient1.z;
    _1935 = _precomputedAmbient1.w;
    _1937 = _precomputedAmbient2.x;
    _1938 = _precomputedAmbient2.y;
    _1939 = _precomputedAmbient2.z;
    _1940 = _precomputedAmbient2.w;
    _1942 = _precomputedAmbient3.x;
    _1943 = _precomputedAmbient3.y;
    _1944 = _precomputedAmbient3.z;
    _1945 = _precomputedAmbient3.w;
    _1947 = _precomputedAmbient4.x;
    _1948 = _precomputedAmbient4.y;
    _1949 = _precomputedAmbient4.z;
    _1950 = _precomputedAmbient4.w;
    _1952 = _precomputedAmbient5.x;
    _1953 = _precomputedAmbient5.y;
    _1954 = _precomputedAmbient5.z;
    _1955 = _precomputedAmbient5.w;
    _1957 = _precomputedAmbient6.x;
    _1958 = _precomputedAmbient6.y;
    _1959 = _precomputedAmbient6.z;
    _1963 = _242 * -1.0233277f;
    _1964 = _243 * 1.0233277f;
    _1965 = _241 * -1.0233277f;
    _1967 = (_241 * 0.8580852f) * _242;
    _1968 = _243 * -0.8580852f;
    _1969 = _1968 * _242;
    _1972 = ((_243 * _243) * 0.74312484f) + -0.24770829f;
    _1973 = _1968 * _241;
    _1974 = ((_241 * _241) - (_242 * _242)) * 0.4290426f;
    _2002 = _104 - (_545 + (_249 * (_605 - _545)));
    _2003 = _105 - (_546 + (_249 * (_606 - _546)));
    _2004 = _106 - (_547 + (_249 * (_607 - _547)));
    _2010 = sqrt(((_2003 * _2003) + (_2002 * _2002)) + (_2004 * _2004));
    if (_272 > 5000.0f) {
      _2028 = (((saturate(max((_272 + -5000.0f), 0.0f) * 0.001f) * 10.0f) * exp2(log2(frac(sin(dot(float2(_64, _66), float2(127.1f, 311.7f))) * 437.545f)) * 0.45454544f)) + _2010);
    } else {
      _2028 = _2010;
    }
    if (_248) {
      _2039 = ((saturate(_2028 * 10.0f) * ((_244 - _2028) + ((_2028 - _244) * ((float)((bool)(_149)))))) + _2028);
    } else {
      _2039 = _2028;
    }
    _2040 = _2039 * 2.0f;
    _2050 = -0.0f - max(1e-05f, ((_2040 * _654) / _2039));
    _2051 = -0.0f - max(1e-05f, ((_2040 * _655) / _2039));
    _2052 = -0.0f - max(1e-05f, ((_2040 * _656) / _2039));
    _2053 = _2039 * 1.442695f;
    _2067 = max(1e-05f, _2039) * -1.442695f;
    _2071 = exp2(_2067 * _654);
    _2072 = exp2(_2067 * _655);
    _2073 = exp2(_2067 * _656);
    _2083 = _1263 + _274;
    _2084 = _1264 + _275;
    _2085 = _1265 + _276;
    _2087 = rsqrt(dot(float3(_2083, _2084, _2085), float3(_2083, _2084, _2085)));  // [sem: invLength]
    _2088 = _2087 * _2083;
    _2089 = _2087 * _2084;
    _2090 = _2087 * _2085;
    _2091 = dot(float3(_241, _242, _243), float3(_1263, _1264, _1265));
    _2092 = saturate(_539);  // [sem: _539_sat]
    _2094 = saturate(dot(float3(_241, _242, _243), float3(_2088, _2089, _2090)));  // [sem: expr_sat]
    _2096 = dot(float3(_402, _403, _404), float3(_1263, _1264, _1265));
    _2098 = (_2096 * _2096) + 1.0f;
    _2099 = _2096 * 0.5f;
    _2112 = max(((_2098 / exp2(log2(1.0625f - _2099) * 1.5f)) * 0.054257367f), ((_2098 / exp2(log2(_2099 + 1.0625f) * 1.5f)) * 0.054257367f));
    _2115 = saturate(1.0f - saturate(dot(float3(_274, _275, _276), float3(_2088, _2089, _2090))));  // [sem: expr_sat]
    _2116 = _2115 * _2115;
    _2118 = (_2116 * _2116) * _2115;
    _2126 = (((dot(float3(_274, _275, _276), float3(_1263, _1264, _1265)) * 0.5f) + 0.5f) * _2039) + _2039;
    _2136 = -0.0f - max(1e-05f, ((_2126 * _654) / _2039));
    _2137 = -0.0f - max(1e-05f, ((_2126 * _655) / _2039));
    _2138 = -0.0f - max(1e-05f, ((_2126 * _656) / _2039));
    _2173 = 1.0f - ((_2094 * _2094) * 0.9999998f);
    _2186 = -0.0f - min(0.0f, (-0.0f - ((((_669 * 0.2572201f) * (((max(0.0f, ((dot(float4(_1967, _1969, _1972, _1973), float4(_1932, _1933, _1934, _1935)) + dot(float4(0.88622755f, _1963, _1964, _1965), float4(_1927, _1928, _1929, _1930))) + (_1957 * _1974))) - _1922) * _1925) + _1922)) * ((exp2(_2053 * _2050) + -1.0f) / _2050)) + (((_1540 * _669) * _2112) * ((exp2(_2053 * _2136) + -1.0f) / _2136)))));
    _2187 = -0.0f - min(0.0f, (-0.0f - ((((_670 * 0.2572201f) * (((max(0.0f, ((dot(float4(0.88622755f, _1963, _1964, _1965), float4(_1937, _1938, _1939, _1940)) + (_1958 * _1974)) + dot(float4(_1967, _1969, _1972, _1973), float4(_1942, _1943, _1944, _1945)))) - _1923) * _1925) + _1923)) * ((exp2(_2053 * _2051) + -1.0f) / _2051)) + (((_1542 * _670) * _2112) * ((exp2(_2053 * _2137) + -1.0f) / _2137)))));
    _2188 = -0.0f - min(0.0f, (-0.0f - ((((_671 * 0.2572201f) * (((max(0.0f, ((dot(float4(0.88622755f, _1963, _1964, _1965), float4(_1947, _1948, _1949, _1950)) + (_1959 * _1974)) + dot(float4(_1967, _1969, _1972, _1973), float4(_1952, _1953, _1954, _1955)))) - _1924) * _1925) + _1924)) * ((exp2(_2053 * _2052) + -1.0f) / _2052)) + (((_1544 * _671) * _2112) * ((exp2(_2053 * _2138) + -1.0f) / _2138)))));
    _2190 = -0.0f - (saturate(_2091) * max((((0.5f / ((((_2092 * 0.9996f) + 0.0004f) * _2091) + (((_2091 * 0.9996f) + 0.0004f) * _2092))) * (lerp(_2118, 1.0f, 0.04f))) * (5.0929575e-08f / (_2173 * _2173))), 0.0f));
    _2194 = min(0.0f, (_1540 * _2190));
    _2195 = min(0.0f, (_1542 * _2190));
    _2196 = min(0.0f, (_1544 * _2190));
    _2197 = -0.0f - _2194;
    _2198 = -0.0f - _2195;
    _2199 = -0.0f - _2196;
    if (_263) {
      _2201 = (_242 < 0.0f);
      _2205 = select(_2201, (-0.0f - _241), _241);
      _2206 = select(_2201, (-0.0f - _242), _242);
      _2207 = select(_2201, (-0.0f - _243), _243);
      _2208 = (_165 < 0.0f);
      _2212 = select(_2208, (-0.0f - _164), _164);
      _2213 = select(_2208, (-0.0f - _165), _165);
      _2214 = select(_2208, (-0.0f - _166), _166);
      _2215 = -0.0f - _1263;
      _2216 = -0.0f - _1264;
      _2217 = -0.0f - _1265;
      _2218 = dot(float3(_2215, _2216, _2217), float3(_2205, _2206, _2207));
      _2222 = 1.0f - ((1.0f - (_2218 * _2218)) * 0.5627814f);
      _2223 = (_2222 >= 0.0f);
      _2224 = _1263 * -0.7501876f;
      _2225 = _1264 * -0.7501876f;
      _2226 = _1265 * -0.7501876f;
      _2229 = (_2218 * 0.7501876f) + sqrt(_2222);
      _2236 = select(_2223, (_2224 - (_2229 * _2205)), 0.0f);
      _2237 = select(_2223, (_2225 - (_2229 * _2206)), 0.0f);
      _2238 = select(_2223, (_2226 - (_2229 * _2207)), 0.0f);
      _2241 = dot(float3(_2215, _2216, _2217), float3(_2212, _2213, _2214));
      _2245 = 1.0f - ((1.0f - (_2241 * _2241)) * 0.5627814f);
      _2246 = (_2245 >= 0.0f);
      _2249 = (_2241 * 0.7501876f) + sqrt(_2245);
      _2256 = select(_2246, (_2224 - (_2249 * _2212)), 0.0f);
      _2257 = select(_2246, (_2225 - (_2249 * _2213)), 0.0f);
      _2258 = select(_2246, (_2226 - (_2249 * _2214)), 0.0f);
      _2261 = -0.0f - rsqrt(dot(float3(_2236, _2237, _2238), float3(_2236, _2237, _2238)));
      _2262 = _2236 * _2261;
      _2263 = _2237 * _2261;
      _2264 = _2238 * _2261;
      _2265 = -0.0f - rsqrt(dot(float3(_2256, _2257, _2258), float3(_2256, _2257, _2258)));
      _2266 = _2256 * _2265;
      _2267 = _2257 * _2265;
      _2268 = _2258 * _2265;
      _2271 = (_2267 * _1265) - (_2268 * _1264);
      _2274 = (_2268 * _1263) - (_2266 * _1265);
      _2277 = (_2266 * _1264) - (_2267 * _1263);
      _2280 = min(max(dot(float3(_2266, _2267, _2268), float3(_1263, _1264, _1265)), -0.999f), 1.0f);
      _2290 = dot(float3(_2271, _2274, _2277), float3(_2262, _2263, _2264));
      _2294 = _2280 + 1.0f;
      _2300 = ((((_2271 * _2290) / _2294) + (_2280 * _2262)) - (_2277 * _2263)) + (_2274 * _2264);
      _2303 = ((((_2274 * _2290) / _2294) + (_2280 * _2263)) - (_2271 * _2264)) + (_2277 * _2262);
      _2306 = (((_2280 * _2264) - (_2274 * _2262)) + (_2271 * _2263)) + ((_2277 * _2290) / _2294);
      _2308 = rsqrt(dot(float3(_2300, _2303, _2306), float3(_2300, _2303, _2306)));  // [sem: invLength]
      _2313 = saturate(dot(float3(_402, _403, _404), float3((_2300 * _2308), (_2303 * _2308), (_2306 * _2308))));  // [sem: expr_sat]
      _2316 = saturate((_1264 + -0.02f) * 7.692307f);  // [sem: expr_sat]
      _2323 = saturate((_2313 + -0.992f) * 133.33347f);  // [sem: expr_sat]
      _2328 = saturate((_2313 + -0.9f) * 10.869564f);  // [sem: expr_sat]
      _2333 = saturate((_2313 + -0.82f) * 6.249999f);  // [sem: expr_sat]
      _2347 = ((_2316 * _2316) * (3.0f - (_2316 * 2.0f))) * (((((_2328 * _2328) * 0.012f) * (3.0f - (_2328 * 2.0f))) + (((_2323 * _2323) * 0.075f) * (3.0f - (_2323 * 2.0f)))) + (((_2333 * _2333) * 0.025f) * (3.0f - (_2333 * 2.0f))));
      _2352 = (_2347 * _1540);
      _2353 = (_2347 * _1542);
      _2354 = (_2347 * _1544);
    } else {
      _2352 = 0.0f;
      _2353 = 0.0f;
      _2354 = 0.0f;
    }
    _2355 = QuadReadLaneAt(_2197, 0);
    _2356 = QuadReadLaneAt(_2198, 0);
    _2357 = QuadReadLaneAt(_2199, 0);
    _2358 = QuadReadLaneAt(_2197, 1);
    _2359 = QuadReadLaneAt(_2198, 1);
    _2360 = QuadReadLaneAt(_2199, 1);
    _2364 = QuadReadLaneAt(_2197, 2);
    _2365 = QuadReadLaneAt(_2198, 2);
    _2366 = QuadReadLaneAt(_2199, 2);
    _2370 = QuadReadLaneAt(_2197, 3);
    _2371 = QuadReadLaneAt(_2198, 3);
    _2372 = QuadReadLaneAt(_2199, 3);
    _2382 = _bufferSizeAndInvSize.z;
    _2383 = _bufferSizeAndInvSize.w;
    _2385 = _glareSourceSpecularSize.x;
    _2386 = _glareSourceSpecularSize.y;
    _2389 = ((float)((uint)((uint)(_2385)))) * _2382;
    _2391 = ((float)((uint)((uint)(_2386)))) * _2383;
    _2395 = (int)(floor(_2389 * (_716 + 1.0f)));
    _2396 = (int)(floor(_2391 * (_714 + 1.0f)));
    if ((((int)(_59) | (int)(_58)) & 1) == 0) {
      [branch]
      if (and((_2396 != ((int)(floor(_2391 * (_714 + -1.0f))))), (_2395 != ((int)(floor(_2389 * (_716 + -1.0f))))))) {
        _2419 = log2(((((_2358 + _2355) + _2364) + _2370) * 0.25f) + 1.0f) * 0.30103f;
        _2420 = log2(((((_2359 + _2356) + _2365) + _2371) * 0.25f) + 1.0f) * 0.30103f;
        _2421 = log2(((((_2360 + _2357) + _2366) + _2372) * 0.25f) + 1.0f) * 0.30103f;
        __3__38__0__1__g_glareSourceSpecularUAV[int2(_2395, _2396)] = float3((_2419 * _2419), (_2420 * _2420), (_2421 * _2421));
      }
    }
    _2427 = _2194 * -20.0f;
    _2428 = _2195 * -20.0f;
    _2429 = _2196 * -20.0f;
    _2430 = select(_247, _2427, _2197);
    _2431 = select(_247, _2428, _2198);
    _2432 = select(_247, _2429, _2199);
    if (_247) {
      _2435 = _tiledRadianceCacheParams.x;
      _2438 = _bufferSizeAndInvSize.x;
      _2439 = _bufferSizeAndInvSize.y;
      _2442 = (int)(_2438 * TEXCOORD.x);
      _2443 = (int)(_2439 * TEXCOORD.y);
      _2445 = _viewPos.x;
      _2446 = _viewPos.y;
      _2447 = _viewPos.z;
      _2448 = _111 - _2445;
      _2449 = _112 - _2446;
      _2450 = _113 - _2447;
      _2453 = asint(__3__37__0__0__g_structureCounterBuffer.Load(4));
      _2460 = _exposure2.x;
      _2462 = ((int)((uint)(_2435))) & 31;
      _2466 = __3__36__0__0__g_manyLightsHitData.Load(int3(((int)(_2442) >> _2462), ((int)(_2443) >> _2462), 0));  // [sem: _3__36__0__0__g_manyLightsHitData_load]
      _2473 = select((((int)(_2466.x) | (int)(_2466.y)) != 0), (((uint)((uint)(_2466.x)) >> 16) & 32767), 32767);
      if (and((_2473 != 32767), ((uint)_2473 < (uint)_2453))) {
        _2482 = _frameNumber.x;
        _2483 = (uint)((uint)(_2482)) + (uint)(34);
        _2485 = (uint)((uint)(_2483)) >> 5;
        _2495 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_2485)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_2442)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_2485)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_2443)))) & 127), (_2483 & 31), 0));
        _2498 = __3__37__0__0__g_manyLightsDataBuffer[_2473]._position.x;
        _2499 = __3__37__0__0__g_manyLightsDataBuffer[_2473]._position.y;
        _2500 = __3__37__0__0__g_manyLightsDataBuffer[_2473]._position.z;
        _2501 = __3__37__0__0__g_manyLightsDataBuffer[_2473]._position.w;
        _2503 = __3__37__0__0__g_manyLightsDataBuffer[_2473]._color.x;
        _2504 = __3__37__0__0__g_manyLightsDataBuffer[_2473]._color.y;
        _2505 = __3__37__0__0__g_manyLightsDataBuffer[_2473]._color.z;
        _2506 = __3__37__0__0__g_manyLightsDataBuffer[_2473]._color.w;
        _2508 = __3__37__0__0__g_manyLightsDataBuffer[_2473]._up.x;
        _2509 = __3__37__0__0__g_manyLightsDataBuffer[_2473]._up.y;
        _2511 = __3__37__0__0__g_manyLightsDataBuffer[_2473]._look.x;
        _2512 = __3__37__0__0__g_manyLightsDataBuffer[_2473]._look.y;
        if (_2501 < 0.0f) {
          _2519 = (_2495.x * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_FASTNoise3D_load_derived]
          _2520 = (_2495.y * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_FASTNoise3D_load_derived]
          if (!(_2501 >= 0.0f)) {
            _2526 = f16tof32(((uint)(_2508 & 65535)));
            _2527 = f16tof32(((uint)((uint)((uint)(_2508)) >> 16)));
            _2528 = f16tof32(((uint)(_2509 & 65535)));
            _2530 = rsqrt(dot(float3(_2526, _2527, _2528), float3(_2526, _2527, _2528)));  // [sem: invLength]
            _2531 = _2530 * _2526;
            _2532 = _2530 * _2527;
            _2533 = _2530 * _2528;
            _2537 = f16tof32(((uint)(_2511 & 65535)));
            _2538 = f16tof32(((uint)((uint)((uint)(_2511)) >> 16)));
            _2539 = f16tof32(((uint)(_2512 & 65535)));
            _2541 = rsqrt(dot(float3(_2537, _2538, _2539), float3(_2537, _2538, _2539)));  // [sem: invLength]
            _2542 = _2541 * _2537;
            _2543 = _2541 * _2538;
            _2544 = _2541 * _2539;
            _2547 = (_2543 * _2533) - (_2544 * _2532);
            _2550 = (_2544 * _2531) - (_2542 * _2533);
            _2553 = (_2542 * _2532) - (_2543 * _2531);
            if (!(_2506 > 99999.0f)) {
              _2560 = abs(_2506);
            } else {
              _2560 = 0.0f;
            }
            _2561 = abs(_2501);
            if (_2501 < -200.0f) {
              _2580 = _2519;
              _2581 = _2520;
              _2582 = 0.0f;
              _2583 = max(0.0f, (_2561 + -200.0f));
            } else {
              if (_2501 < -100.0f) {
                _2580 = (sqrt(1.0f - (_2520 * (_2495.y + -0.5f))) * _2519);
                _2581 = (sqrt(1.0f - (_2519 * (_2495.x + -0.5f))) * _2520);
                _2582 = _2560;
                _2583 = _2560;
              } else {
                _2580 = _2519;
                _2581 = _2520;
                _2582 = _2560;
                _2583 = _2561;
              }
            }
            _2585 = _2582 * (_2580 * rsqrt(dot(float3(_2547, _2550, _2553), float3(_2547, _2550, _2553))));
            _2589 = _2583 * _2581;
            _2597 = ((_2589 * _2531) + (_2585 * _2547));
            _2598 = ((_2589 * _2532) + (_2585 * _2550));
            _2599 = ((_2589 * _2533) + (_2585 * _2553));
          } else {
            _2597 = 0.0f;
            _2598 = 0.0f;
            _2599 = 0.0f;
          }
          _2604 = (_2597 + _2498);
          _2605 = (_2598 + _2499);
          _2606 = (_2599 + _2500);
        } else {
          _2604 = _2498;
          _2605 = _2499;
          _2606 = _2500;
        }
        _2607 = _2604 - _2448;
        _2608 = _2605 - _2449;
        _2609 = _2606 - _2450;
        _2615 = sqrt(((_2608 * _2608) + (_2607 * _2607)) + (_2609 * _2609));
        _2616 = 1.0f / _2615;
        _2617 = _2616 * _2607;
        _2618 = _2616 * _2608;
        _2619 = _2616 * _2609;
        _2620 = (_2506 > 99999.0f);
        if (!_2620) {
          _2624 = _cavityParams.w;
          _2639 = min(min(512.0f, ((_2624 * 192.0f) + 128.0f)), ((((min(0.6f, ((_2624 * 0.2f) + 0.2f)) * 0.25f) / max(1e-06f, (_2460 * 8.0f))) * dot(float3(_2503, _2504, _2505), float3(0.212671f, 0.71516f, 0.072169f))) + 8.0f));
        } else {
          _2639 = _2506;
        }
        _2640 = abs(_2506);
        _2641 = _2615 * _2615;
        _2646 = select((_2640 > 99999.0f), 1.0f, (1.0f / max((_2640 * _2640), _2641)));
        _2650 = _2617 - _274;
        _2651 = _2618 - _275;
        _2652 = _2619 - _276;
        _2654 = rsqrt(dot(float3(_2650, _2651, _2652), float3(_2650, _2651, _2652)));  // [sem: invLength]
        _2655 = _2654 * _2650;
        _2656 = _2654 * _2651;
        _2657 = _2654 * _2652;
        _2658 = dot(float3(_164, _165, _166), float3(_2617, _2618, _2619));
        _2660 = saturate(dot(float3(_164, _165, _166), float3(_402, _403, _404)));  // [sem: expr_sat]
        _2662 = saturate(dot(float3(_164, _165, _166), float3(_2655, _2656, _2657)));  // [sem: expr_sat]
        if (!(_2658 <= 0.0f)) {
          _2667 = saturate(1.0f - dot(float3(_402, _403, _404), float3(_2655, _2656, _2657)));  // [sem: expr_sat]
          _2668 = _2667 * _2667;
          _2670 = (_2668 * _2668) * _2667;
          _2685 = 1.0f - ((_2662 * _2662) * 0.99f);
          _2693 = (max((((0.003183099f / (_2685 * _2685)) * (0.5f / ((((_2660 * 0.99f) + 0.010000001f) * _2658) + (_2660 * ((_2658 * 0.99f) + 0.010000001f))))) * (lerp(_2670, 1.0f, 0.04f))), 0.0f) * saturate(_2658));
        } else {
          _2693 = 0.0f;
        }
        bool __defer_2692_2702 = false;
        if ((_2620) || (and((_2615 < _2639), (dot(float3(((_2646 * _2503) * _2693), ((_2646 * _2504) * _2693), ((_2646 * _2505) * _2693)), float3(0.212671f, 0.71516f, 0.072169f)) > (_2460 * ((saturate(dot(float3(_2445, _2446, _2447), float3(_2448, _2449, _2450)) * 0.03125f) * 0.99f) + 0.01f)))))) {
          __defer_2692_2702 = true;
        } else {
          _2965 = _2430;
          _2966 = _2431;
          _2967 = _2432;
        }
        if (__defer_2692_2702) {
          _2705 = select(_2620, 0.0f, _2640);
          _2712 = select(_2620, 1.0f, saturate(select(_2620, 1.0f, (1.0f / max((_2506 * _2506), _2641))))) * ((float)((bool)((((float)((uint)((uint)(_2466.x & 65535)))) * 0.01560998f) >= 1000.0f)));
          _2713 = _2712 * _2503;
          _2714 = _2712 * _2504;
          _2715 = _2712 * _2505;
          _2720 = f16tof32(((uint)(_2508 & 65535)));
          _2721 = f16tof32(((uint)((uint)((uint)(_2508)) >> 16)));
          _2722 = f16tof32(((uint)(_2509 & 65535)));
          _2723 = f16tof32(((uint)((uint)((uint)(_2509)) >> 16)));
          _2725 = rsqrt(dot(float3(_2720, _2721, _2722), float3(_2720, _2721, _2722)));  // [sem: invLength]
          _2726 = _2725 * _2720;
          _2727 = _2725 * _2721;
          _2728 = _2725 * _2722;
          _2732 = f16tof32(((uint)(_2511 & 65535)));
          _2733 = f16tof32(((uint)((uint)((uint)(_2511)) >> 16)));
          _2734 = f16tof32(((uint)(_2512 & 65535)));
          _2736 = rsqrt(dot(float3(_2732, _2733, _2734), float3(_2732, _2733, _2734)));  // [sem: invLength]
          _2737 = _2736 * _2732;
          _2738 = _2736 * _2733;
          _2739 = _2736 * _2734;
          _2742 = (_2738 * _2728) - (_2739 * _2727);
          _2745 = (_2739 * _2726) - (_2737 * _2728);
          _2748 = (_2737 * _2727) - (_2738 * _2726);
          _2750 = rsqrt(dot(float3(_2742, _2745, _2748), float3(_2742, _2745, _2748)));  // [sem: invLength]
          _2751 = _2742 * _2750;
          _2752 = _2745 * _2750;
          _2753 = _2748 * _2750;
          if (!(!(_2723 >= 0.0f))) {
            _2760 = mad(_2619, _2728, mad(_2618, _2727, (_2726 * _2617)));
            _2763 = mad(_2619, _2739, mad(_2618, _2738, (_2737 * _2617)));
            _2771 = atan((-0.0f - _2763) / (-0.0f - _2760));
            _2774 = (_2760 > -0.0f);
            _2775 = (_2760 == -0.0f);
            _2776 = (_2763 <= -0.0f);
            _2777 = (_2763 > -0.0f);
            _2794 = __3__36__0__0__g_lightProfile.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((asin(dot(float3(_2617, _2618, _2619), float3(_2737, _2738, _2739))) * 0.31830987f) + 0.5f), ((abs(f16tof32(((uint)((uint)((uint)(_2512)) >> 16)))) * saturate(abs(select(and(_2775, _2776), 0.5f, select(and(_2775, _2777), -0.5f, (select(and(_2774, _2777), (_2771 + -3.1415927f), select(and(_2774, _2776), (_2771 + 3.1415927f), _2771)) * 0.31830987f)))))) + _2723)), 0.0f);
            _2800 = (_2794.x * _2713);
            _2801 = (_2794.x * _2714);
            _2802 = (_2794.x * _2715);
          } else {
            _2800 = _2713;
            _2801 = _2714;
            _2802 = _2715;
          }
          _2803 = _2617 * _2615;
          _2804 = _2618 * _2615;
          _2805 = _2619 * _2615;
          _2806 = _405 * 2.0f;
          _2810 = _402 - (_2806 * _241);
          _2811 = _403 - (_2806 * _242);
          _2812 = _404 - (_2806 * _243);
          _2813 = dot(float3(_2737, _2738, _2739), float3(_2803, _2804, _2805));
          _2815 = (float)((bool)(_2813 < -0.0f));
          _2820 = max(1e-09f, dot(float3(_2737, _2738, _2739), float3(_2810, _2811, _2812)));
          _2824 = ((_2813 * _2810) / _2820) - _2803;
          _2825 = ((_2813 * _2811) / _2820) - _2804;
          _2826 = ((_2813 * _2812) / _2820) - _2805;
          if (_2501 < -200.0f) {
            _2830 = max(0.0f, (-200.0f - _2501));
            _2834 = min(max(dot(float3(_2726, _2727, _2728), float3(_2824, _2825, _2826)), (-0.0f - _2830)), _2830);
            _2907 = 1.0f;
            _2908 = ((_2834 * _2726) + _2803);
            _2909 = ((_2834 * _2727) + _2804);
            _2910 = ((_2834 * _2728) + _2805);
          } else {
            if (_2501 < -100.0f) {
              _2849 = sqrt(((_2825 * _2825) + (_2824 * _2824)) + (_2826 * _2826));
              _2853 = min(_2705, _2849);
              _2907 = _2815;
              _2908 = ((_2853 * (_2824 / _2849)) + _2803);
              _2909 = ((_2853 * (_2825 / _2849)) + _2804);
              _2910 = ((_2853 * (_2826 / _2849)) + _2805);
            } else {
              if (_2501 < -0.0f) {
                _2863 = abs(_2501);
                _2867 = min(max(dot(float3(_2751, _2752, _2753), float3(_2824, _2825, _2826)), (-0.0f - _2705)), _2705);
                _2877 = min(max(dot(float3(_2726, _2727, _2728), float3(_2824, _2825, _2826)), (-0.0f - _2863)), _2863);
                _2907 = _2815;
                _2908 = (((_2867 * _2751) + _2803) + (_2877 * _2726));
                _2909 = (((_2867 * _2752) + _2804) + (_2877 * _2727));
                _2910 = (((_2867 * _2753) + _2805) + (_2877 * _2728));
              } else {
                _2885 = dot(float3(_2803, _2804, _2805), float3(_2810, _2811, _2812));
                _2889 = (_2885 * _2810) - _2803;
                _2890 = (_2885 * _2811) - _2804;
                _2891 = (_2885 * _2812) - _2805;
                _2899 = saturate(_2705 / sqrt(((_2889 * _2889) + (_2890 * _2890)) + (_2891 * _2891)));  // [sem: expr_sat]
                _2907 = 1.0f;
                _2908 = ((_2899 * _2889) + _2803);
                _2909 = ((_2899 * _2890) + _2804);
                _2910 = ((_2899 * _2891) + _2805);
              }
            }
          }
          _2912 = rsqrt(dot(float3(_2908, _2909, _2910), float3(_2908, _2909, _2910)));  // [sem: invLength]
          _2913 = _2912 * _2908;
          _2914 = _2912 * _2909;
          _2915 = _2912 * _2910;
          _2916 = _2913 - _274;
          _2917 = _2914 - _275;
          _2918 = _2915 - _276;
          _2920 = rsqrt(dot(float3(_2916, _2917, _2918), float3(_2916, _2917, _2918)));  // [sem: invLength]
          _2921 = _2916 * _2920;
          _2922 = _2917 * _2920;
          _2923 = _2918 * _2920;
          _2925 = dot(float3(_241, _242, _243), float3(_2913, _2914, _2915)) * _2907;
          _2927 = saturate(dot(float3(_241, _242, _243), float3(_402, _403, _404)));  // [sem: expr_sat]
          _2929 = saturate(dot(float3(_241, _242, _243), float3(_2921, _2922, _2923)));  // [sem: expr_sat]
          _2933 = saturate(1.0f - saturate(dot(float3(_402, _403, _404), float3(_2921, _2922, _2923))));  // [sem: expr_sat]
          _2934 = _2933 * _2933;
          _2936 = (_2934 * _2934) * _2933;
          _2950 = 1.0f - ((_2929 * _2929) * 0.9999998f);
          _2957 = saturate(_2925) * max((((5.0929575e-08f / (_2950 * _2950)) * (0.5f / ((((_2927 * 0.9996f) + 0.0004f) * _2925) + (((_2925 * 0.9996f) + 0.0004f) * _2927)))) * (lerp(_2936, 1.0f, 0.04f))), 0.0f);
          _2965 = ((_2957 * _2800) + _2430);
          _2966 = ((_2957 * _2801) + _2431);
          _2967 = ((_2957 * _2802) + _2432);
        }
        _2978 = (-0.0f - min(0.0f, (-0.0f - _2965)));
        _2979 = (-0.0f - min(0.0f, (-0.0f - _2966)));
        _2980 = (-0.0f - min(0.0f, (-0.0f - _2967)));
      } else {
        _2978 = _2427;
        _2979 = _2428;
        _2980 = _2429;
      }
    } else {
      _2978 = _2197;
      _2979 = _2198;
      _2980 = _2199;
    }
    _2986 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticPointMirror, float2(_602, _603), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
    _2995 = sqrt(((_606 * _606) + (_605 * _605)) + (_607 * _607));
    _2997 = _volumeSize.z;
    _2999 = max(0.0f, (_2997 + -48.0f));
    _3000 = max(0.0f, _2995);
    if (!(_3000 <= 128.0f)) {
      if (!(_2999 <= 0.0f)) {
        _3021 = ((log2((((_3000 + -128.0f) * 0.0078125f) * (exp2(_2999 * 0.056583475f) + -1.0f)) + 1.0f) * 17.673004f) + 48.0f);
      } else {
        _3021 = 48.0f;
      }
    } else {
      _3021 = (log2((_3000 * 0.04351966f) + 1.0f) * 17.673004f);
    }
    _3022 = max(0.0f, _272);
    if (!(_3022 <= 128.0f)) {
      if (!(_2999 <= 0.0f)) {
        _3043 = ((log2((((_3022 + -128.0f) * 0.0078125f) * (exp2(_2999 * 0.056583475f) + -1.0f)) + 1.0f) * 17.673004f) + 48.0f);
      } else {
        _3043 = 48.0f;
      }
    } else {
      _3043 = (log2((_3022 * 0.04351966f) + 1.0f) * 17.673004f);
    }
    _3045 = _3043 / _2997;
    _3047 = _bufferSizeAndInvSize.x;
    _3048 = _bufferSizeAndInvSize.y;
    _3049 = _volumeSize.x;
    _3050 = _volumeSize.y;
    _3065 = min((1.0f - ((((float)((bool)((_3047 - (_3049 * 4.0f)) > 0.0f))) + 0.5f) / _3049)), _602);
    _3066 = min((1.0f - ((((float)((bool)((_3048 - (_3050 * 4.0f)) > 0.0f))) + 0.5f) / _3050)), _603);
    _3069 = __3__36__0__0__g_texFroxel.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_3065, _3066, (_3021 / _2997)), 0.0f);
    _3074 = __3__36__0__0__g_texFroxel.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_3065, _3066, _3045), 0.0f);
    _3080 = 1.0f / max(0.01f, _3074.w);  // [sem: _3__36__0__0__g_texFroxel_sampleLod_derived]
    _3084 = max(0.0f, (_3069.x - _3074.x));
    _3085 = max(0.0f, (_3069.y - _3074.y));
    _3086 = max(0.0f, (_3069.z - _3074.z));
    _3087 = _3080 * _3069.w;
    bool __defer_3042_3107 = false;
    if (_149) {
      _3108 = false;
      _3109 = _3087;
      _3110 = 0.0f;
      _3111 = 0.0f;
      _3112 = 0.0f;
      __defer_3042_3107 = true;
    } else {
      if (!(_123 == 29)) {
        if (!(_123 == 24)) {
          _3097 = (_3084 * _3080);
          _3098 = (_3085 * _3080);
          _3099 = (_3086 * _3080);
        } else {
          _3097 = 0.0f;
          _3098 = 0.0f;
          _3099 = 0.0f;
        }
        _3102 = or((_604 < 1e-07f), (_604 == 1.0f));
        _3108 = true;
        _3109 = select(_3102, 1.0f, _3087);
        _3110 = select(_3102, 0.0f, _3097);
        _3111 = select(_3102, 0.0f, _3098);
        _3112 = select(_3102, 0.0f, _3099);
        __defer_3042_3107 = true;
      } else {
        _3275 = 0.0f;
        _3276 = 0.0f;
        _3277 = 0.0f;
        _3278 = _3087;
        _3279 = false;
        _3280 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _3281 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _3282 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _3283 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        _3284 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        _3285 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
      }
    }
    if (__defer_3042_3107) {
      if (_123 == 24) {
        if (and((!(_604 == 1.0f)), (!or((_604 < 1e-07f), or((!(_272 <= 128.0f)), (!(_2995 > 128.0f))))))) {
          _3128 = (int)(saturate(_602) * _3047);
          _3129 = (int)(saturate(_603) * _3048);
          _3131 = _nearFarProj.x;
          _3133 = _3131 / max(1e-07f, _604);
          _3134 = 2.0f / _3047;
          _3135 = 2.0f / _3048;
          _3140 = (int)((int)((int)(_3128) % (int)(2)) << 1) + (int)(-1);
          _3143 = _3133;
          _3144 = _3133;
          _3145 = _3133;
          _3146 = 0;
          _3147 = 0;
          _3148 = 0;
          while(true) {
            _3149 = (int)(_3148) * (int)((int)((int)((int)(_3129) % (int)(2)) << 1) + (int)(-1));
            _3152 = (((float)((int)(_3149))) * _3135) + _603;
            _3158 = _nearFarProj.x;
            _3160 = _3158 / max(1e-07f, ((__3__36__0__0__g_depthHalf.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_602, _3152), 0.0f)).x));
            _3164 = abs(_3160 - _3133);
            _3165 = (_3164 < _3145);
            _3166 = select(_3165, _3164, _3145);
            _3174 = _3158 / max(1e-07f, ((__3__36__0__0__g_depthHalf.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(((((float)((int)(_3140))) * _3134) + _602), _3152), 0.0f)).x));
            _3175 = min(min(_3143, _3160), _3174);
            _3176 = max(max(_3144, _3160), _3174);
            _3178 = abs(_3174 - _3133);
            _3179 = (_3178 < _3166);
            _3181 = select(_3179, _3140, select(_3165, 0, _3146));
            _3183 = select(or(_3179, _3165), _3149, _3147);
            _3184 = (int)(_3148) + (int)(1);
            if (!(_3184 == 2)) {
              _3143 = _3175;
              _3144 = _3176;
              _3145 = select(_3179, _3178, _3166);
              _3146 = _3181;
              _3147 = _3183;
              _3148 = _3184;
              continue;
            }
            break;
            break;
          }
          if (((_3176 - _3175) / _3176) > ((max(0.0f, (_3175 + -20000.0f)) * 0.0001f) + 0.1f)) {
            _3240 = ((float)((int)(_3181)));
            _3241 = ((float)((int)(_3183)));
          } else {
            _3203 = _frameNumber.x;
            _3208 = (uint)(((((float)((uint)((uint)(_3129)))) * _3047) + ((float)((uint)((uint)(_3128))))) + ((float)((uint)((uint)(((int)((uint)((uint)(_3203)) * (uint)(11))) & 1023)))));
            _3209 = (uint)((uint)(_3208)) >> 1;
            _3211 = (uint)((uint)(_3208)) >> 3;
            _3223 = (float)((uint)((uint)(_3208)));
            _3226 = 0.33676624f / sqrt(_3223 + -0.3f);
            _3231 = ((((float)((uint)((uint)(((int)((uint)((uint)(_3209)) * (uint)(-1029531031))) ^ _3211)))) * 2.3283064e-10f) + -0.5f) * ((_3223 * 0.7548776f) + _3226);
            _3232 = ((((float)((uint)((uint)(((int)((uint)((uint)(((int)((uint)((uint)(_3209)) * (uint)(1103515245))) ^ 1)) * (uint)(1103515245))) ^ _3211)))) * 2.3283064e-10f) + -0.5f) * ((_3223 * 0.56984025f) + _3226);
            _3240 = ((-0.5f - floor(_3231)) + _3231);
            _3241 = ((-0.5f - floor(_3232)) + _3232);
          }
          _3244 = (_3240 * _3134) + _602;
          _3245 = (_3241 * _3135) + _603;
          _3247 = __3__36__0__0__g_texSkyInscatter.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_3244, _3245), 0.0f);
          _3252 = __3__36__0__0__g_texSkyExtinction.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_3244, _3245), 0.0f);
          _3275 = _3110;
          _3276 = _3111;
          _3277 = _3112;
          _3278 = _3109;
          _3279 = _3108;
          _3280 = (-0.0f - min(0.0f, (-0.0f - _3247.x)));  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _3281 = (-0.0f - min(0.0f, (-0.0f - _3247.y)));  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _3282 = (-0.0f - min(0.0f, (-0.0f - _3247.z)));  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _3283 = (-0.0f - min(0.0f, (-0.0f - _3252.x)));  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
          _3284 = (-0.0f - min(0.0f, (-0.0f - _3252.y)));  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
          _3285 = (-0.0f - min(0.0f, (-0.0f - _3252.z)));  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        } else {
          _3275 = _3110;
          _3276 = _3111;
          _3277 = _3112;
          _3278 = _3109;
          _3279 = _3108;
          _3280 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _3281 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _3282 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _3283 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
          _3284 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
          _3285 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        }
      } else {
        _3275 = _3110;
        _3276 = _3111;
        _3277 = _3112;
        _3278 = _3109;
        _3279 = _3108;
        _3280 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _3281 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _3282 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _3283 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        _3284 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        _3285 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
      }
    }
    if (_149) {
      _3289 = saturate((_3045 + -0.75f) * 4.0f);  // [sem: expr_sat]
      _3300 = ((_3289 * (_2186 - _3084)) + _3084);
      _3301 = ((_3289 * (_2187 - _3085)) + _3085);
      _3302 = ((_3289 * (_2188 - _3086)) + _3086);
    } else {
      _3300 = _2186;
      _3301 = _2187;
      _3302 = _2188;
    }
    // RenoDX: >>> [Patch: RefractionNightInscatterAttenuation] [Version: 2.06.00]
    // Description: _3300/_3301/_3302 are the in-scattering (aerial perspective and fog) that this pass
    //              adds between the camera and refracting surfaces such as water, ice and glass.
    //              They are computed here from the atmosphere constants and the fog volume, so the
    //              sky pass darkening never reaches them and the water would glow brighter than the
    //              night sky above it. This block applies the sky's own curve (NightSkyAttenuation):
    //              10% while the sun is below about +5 degrees, rising to full brightness by +10
    //              degrees. With Darker Nights/Dawn/Dusk off the curve returns 1.
    {
      float _nightSkyAtten = NightSkyAttenuation(_sunDirection.y);
      _3300 *= _nightSkyAtten;
      _3301 *= _nightSkyAtten;
      _3302 *= _nightSkyAtten;
    }
    // RenoDX: <<< [Patch: RefractionNightInscatterAttenuation]
    _3312 = (_123 == 24);
    _3317 = (int)((_3047 * _602) + 0.5f);
    _3318 = (int)((_3048 * _603) + 0.5f);
    [branch]
    if (_3312) {
      if (!(((((uint)(__3__36__0__0__g_sceneNormal.Load(int3(_3317, _3318, 0)))).x) & 1073741824) == 0)) {
        _3358 = exp2((saturate(_115.w) * 20.0f) + -8.0f) + -0.00390625f;  // [sem: _3__36__0__0__g_character_load_derived]
        _3359 = _3358 * select((_115.x < 0.04045f), (_115.x * 0.07739938f), exp2(log2((_115.x + 0.055f) * 0.94786733f) * 2.4f));
        _3360 = _3358 * select((_115.y < 0.04045f), (_115.y * 0.07739938f), exp2(log2((_115.y + 0.055f) * 0.94786733f) * 2.4f));
        _3361 = _3358 * select((_115.z < 0.04045f), (_115.z * 0.07739938f), exp2(log2((_115.z + 0.055f) * 0.94786733f) * 2.4f));
        _3374 = ((_3359 * 0.61312f) + (_3360 * 0.33951f)) + (_3361 * 0.04737f);
        _3375 = ((_3359 * 0.0702f) + (_3360 * 0.91636f)) + (_3361 * 0.01345f);
        _3376 = ((_3359 * 0.02062f) + (_3360 * 0.10958f)) + (_3361 * 0.8698f);
        _3377 = dot(float3(_3374, _3375, _3376), float3(0.212671f, 0.71516f, 0.072169f));
        _3380 = max(_3377, 1.0f) / max(_3377, 0.1f);
        _3385 = (_3374 * _3380);
        _3386 = (_3375 * _3380);
        _3387 = (_3376 * _3380);
        _3388 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
        _3389 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
        _3390 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      } else {
        _3385 = 0.0f;
        _3386 = 0.0f;
        _3387 = 0.0f;
        _3388 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
        _3389 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
        _3390 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      }
    } else {
      _3385 = 0.0f;
      _3386 = 0.0f;
      _3387 = 0.0f;
      _3388 = (_115.x * 4.0f);  // [sem: _3__36__0__0__g_character_load_derived]
      _3389 = (_115.y * 4.0f);  // [sem: _3__36__0__0__g_character_load_derived]
      _3390 = (_115.z * 4.0f);  // [sem: _3__36__0__0__g_character_load_derived]
    }
    _3392 = __3__36__0__0__g_texFroxelLight.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_3065, _3066, _3045), 0.0f);
    _3396 = 1.0f - _262;
    _3407 = __3__36__0__0__g_sceneSpecular.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y), 0.0f);
    _3415 = __3__36__0__0__g_baseColor.Load(int3(_3317, _3318, 0));  // [sem: _3__36__0__0__g_baseColor_load]
    _3421 = ((float)((uint)((uint)(((uint)((uint)(_3415.x)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _3424 = ((float)((uint)((uint)(_3415.x & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _3428 = ((float)((uint)((uint)(((uint)((uint)(_3415.y)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _3432 = saturate(_3421 * _3421);  // [sem: expr_sat]
    _3433 = saturate(_3424 * _3424);  // [sem: expr_sat]
    _3434 = saturate(_3428 * _3428);  // [sem: expr_sat]
    _3454 = __3__36__0__0__g_dlssRRNormalRoughnessOpaque.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_602, _603), 0.0f);
    _3460 = rsqrt(dot(float3(_3454.x, _3454.y, _3454.z), float3(_3454.x, _3454.y, _3454.z)));  // [sem: invLength]
    _3461 = _3460 * _3454.x;
    _3462 = _3460 * _3454.y;
    _3463 = _3460 * _3454.z;
    _3465 = rsqrt(dot(float3(_605, _606, _607), float3(_605, _606, _607)));  // [sem: invLength]
    _3473 = _3454.w * _3454.w;
    _3474 = abs(dot(float3(_3461, _3462, _3463), float3((-0.0f - (_605 * _3465)), (-0.0f - (_606 * _3465)), (-0.0f - (_607 * _3465)))));
    _3475 = _3474 * _3474;
    _3476 = _3475 * _3474;
    _3478 = (_3473 * _3473) * _3473;
    _3505 = mad(0.04f, max(0.0f, ((1.0f / dot(float3(mad(-1.36772f, _3476, mad(3.59685f, _3475, 1.0f)), mad(9.22949f, _3476, mad(-16.3174f, _3475, 9.04401f)), mad(-20.2123f, _3476, mad(19.7886f, _3475, 5.56589f))), float3(1.0f, _3473, _3478))) * dot(float2(mad(3.32707f, _3474, 0.0365463f), mad(-9.04756f, _3474, 9.0632f)), float2(1.0f, _3473)))), max(0.0f, ((1.0f / dot(float3(mad(59.4188f, _3476, mad(2.92338f, _3474, 1.0f)), mad(222.592f, _3476, mad(-27.0302f, _3474, 20.3225f)), mad(316.627f, _3476, mad(626.13f, _3474, 121.563f))), float3(1.0f, _3473, _3478))) * dot(float2(mad(-1.28514f, _3474, 0.99044f), mad(-0.755907f, _3474, 1.29678f)), float2(1.0f, _3473)))));
    __3__38__0__1__g_dlssRRDiffuseAlbedoUAV[int2(_58, _59)] = float4(saturate(((_3433 * 0.33951f) + (_3432 * 0.61312f)) + (_3434 * 0.04737f)), saturate(((_3433 * 0.91636f) + (_3432 * 0.0702f)) + (_3434 * 0.01345f)), saturate(((_3433 * 0.10958f) + (_3432 * 0.02062f)) + (_3434 * 0.8698f)), 1.0f);
    __3__38__0__1__g_dlssRRSpecularAlbedoUAV[int2(_58, _59)] = float4(_3505, _3505, _3505, 1.0f);
    __3__38__0__1__g_dlssRRNormalRoughnessUAV[int2(_58, _59)] = float4(_3461, _3462, _3463, _3454.w);
    [branch]
    if (_3312) {
      __3__38__0__1__g_depthOpaqueTintColorRefractedUAV[int2(_58, _59)] = int2(((int)min((uint)(16777215), (uint)(((int)((uint)((_604 * 1.6777215e+07f) + 0.499999f)))))), ((int)((int)((int)(((int)((uint)((uint)(saturate(sqrt(saturate(_2072))) * 255.0f)) << 8)) & 65280) | (int)(((int)((uint)((uint)(saturate(sqrt(saturate(_2071))) * 255.0f)) << 16)) & 16711680)) | (int)(((int)((uint)(saturate(sqrt(saturate(_2073))) * 255.0f))) & 255)) | (int)((int)((uint)((uint)(saturate(select(_3279, 1.0f, 0.0f)) * 255.0f)) << 24))));
    }
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The direct beam's transmittance is converted to working space earlier in this shader, and the lit refraction result carrying it is converted a second time here; because the matrix rows sum to one that second pass only desaturates. On uses the single conversion, so low-sun light keeps the colour of the sky it arrives through, while every other term of the output is unchanged. Off is the exact vanilla double conversion. The gate is on the whole assignment because the in-scattering terms and the froxel term are summed in a single interleaved expression, so the second matrix application is not a separable sub-expression.
    _3587 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (((((((((min(60000.0f, _2978) * _3396) + _2352) + _3300) + 0.0f) + 0.0f) + ((_2071 * _317) * (((((_3385 + _2986.x) * _3283) + _3280) * _3278) + _3275))) + select(_248, (_3388 * _3392.x), 0.0f)) + (_3407.x * _318))) : (((((((((min(60000.0f, _2978) * _3396) + _2352) + (_3300 * 0.61312f)) + (_3301 * 0.33951f)) + (_3302 * 0.04737f)) + ((_2071 * _317) * (((((_3385 + _2986.x) * _3283) + _3280) * _3278) + _3275))) + select(_248, (_3388 * _3392.x), 0.0f)) + (_3407.x * _318)));
    _3588 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (((((((((min(60000.0f, _2979) * _3396) + _2353) + 0.0f) + _3301) + 0.0f) + ((_2072 * _317) * (((((_3386 + _2986.y) * _3284) + _3281) * _3278) + _3276))) + select(_248, (_3389 * _3392.y), 0.0f)) + (_3407.y * _318))) : (((((((((min(60000.0f, _2979) * _3396) + _2353) + (_3300 * 0.0702f)) + (_3301 * 0.91636f)) + (_3302 * 0.01345f)) + ((_2072 * _317) * (((((_3386 + _2986.y) * _3284) + _3281) * _3278) + _3276))) + select(_248, (_3389 * _3392.y), 0.0f)) + (_3407.y * _318)));
    _3589 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (((((((((min(60000.0f, _2980) * _3396) + _2354) + 0.0f) + 0.0f) + _3302) + ((_2073 * _317) * (((((_3387 + _2986.z) * _3285) + _3282) * _3278) + _3277))) + select(_248, (_3390 * _3392.z), 0.0f)) + (_3407.z * _318))) : (((((((((min(60000.0f, _2980) * _3396) + _2354) + (_3300 * 0.02062f)) + (_3301 * 0.10958f)) + (_3302 * 0.8698f)) + ((_2073 * _317) * (((((_3387 + _2986.z) * _3285) + _3282) * _3278) + _3277))) + select(_248, (_3390 * _3392.z), 0.0f)) + (_3407.z * _318)));
    // RenoDX: <<< [Patch: DirectLightMatrixFix]
    _3590 = 1.0f;  // [sem: _3__36__0__0__g_sceneColor_sampleLod_derived]
    // RenoDX: >>> [Patch: RefractionSurfaceShadowGate] [Version: 1.16.00]
    // Description: Restores visible sun/cloud shadowing on the surface of refracting materials such
    //              as water and ice. Vanilla only accounts for that shadowing inside the
    //              in-scattering integral, so a shadowed water surface still reads at full daylight
    //              brightness against shadowed terrain around it. The weight gates the effect to
    //              pixels that actually take the special refraction path (the refraction material
    //              weight, and the flag marking the special refraction/underwater path) and that
    //              have enough optical thickness, ramped in above 0.04, so thin stencil-only
    //              interior glass keeps the original blending. Where the gate passes, everything
    //              except the light transmitted straight through the surface is multiplied by the
    //              combined cascade and terrain shadow term, floored at 0.3 so shadowed water never
    //              goes fully black, and blended in by the gate weight. The transmitted component is
    //              subtracted out first and added back afterwards so light coming from behind the
    //              surface is not double-shadowed. Since game 2.05.00 that component also carries the
    //              sky and fog scatter the game now adds behind the surface in this shader; a later
    //              pass added it unshadowed before, so it stays outside the shadow term. Only active
    //              when the material improvements feature is enabled.
    //              The game wraps this path in a material 61 pass-through branch and stores the colour in
    //              locals that SV_Target takes at the end, so the gate writes those locals.
    float _rndx_refraction_shadow_weight = saturate(_245 * float((bool)_248) * saturate((_2039 - 0.04f) * 16.0f));
    if (MATERIAL_IMPROVEMENTS == 1.f && _rndx_refraction_shadow_weight > 0.0f) {
      float _rndx_surface_shadow = min(_1175, _1247);
      float _rndx_soft_shadow = lerp(1.0f, max(0.3f, _rndx_surface_shadow), _rndx_refraction_shadow_weight);
      float3 _rndx_scene_through = float3(
        (_2071 * _317) * (((((_3385 + _2986.x) * _3283) + _3280) * _3278) + _3275),
        (_2072 * _317) * (((((_3386 + _2986.y) * _3284) + _3281) * _3278) + _3276),
        (_2073 * _317) * (((((_3387 + _2986.z) * _3285) + _3282) * _3278) + _3277)
      );
      float3 _rndx_lit = (float3(_3587, _3588, _3589) - _rndx_scene_through) * _rndx_soft_shadow + _rndx_scene_through;
      _3587 = _rndx_lit.x;
      _3588 = _rndx_lit.y;
      _3589 = _rndx_lit.z;
    }
    // RenoDX: <<< [Patch: RefractionSurfaceShadowGate]
  }
  SV_Target.x = _3587;
  SV_Target.y = _3588;
  SV_Target.z = _3589;
  SV_Target.w = _3590;
  return SV_Target;
}
