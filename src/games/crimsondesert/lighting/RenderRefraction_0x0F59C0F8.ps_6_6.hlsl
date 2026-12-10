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

Texture2D<float4> __3__36__0__0__g_dlssRRNormalRoughnessOpaque : register(t54, space36);

Texture2D<float> __3__36__0__0__g_depthHalf : register(t55, space36);

RWTexture2D<uint2> __3__38__0__1__g_depthOpaqueTintColorRefractedUAV : register(u0, space38);

RWTexture2D<float4> __3__38__0__1__g_dlssRRDiffuseAlbedoUAV : register(u1, space38);

RWTexture2D<float4> __3__38__0__1__g_dlssRRSpecularAlbedoUAV : register(u2, space38);

RWTexture2D<float4> __3__38__0__1__g_dlssRRNormalRoughnessUAV : register(u3, space38);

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
  int _598;
  int _599;
  int _600;
  float _631;
  float _632;
  float _633;
  float _634;
  float _635;
  float _636;
  int _888;
  float _924;
  float _925;
  float _926;
  float _927;
  int _928;
  int _967;
  float _1003;
  float _1004;
  float _1005;
  float _1006;
  int _1007;
  int _1008;
  int _1009;
  int _1061;
  float _1098;
  float _1099;
  float _1100;
  float _1101;
  int _1102;
  int _1103;
  int _1149;
  float _1180;
  float _1181;
  float _1182;
  float _1183;
  int _1184;
  int _1185;
  float _1204;
  float _1276;
  float _1292;
  float _1293;
  float _1294;
  float _1316;
  float _1348;
  float _1372;
  float _1430;
  float _1530;
  float _1531;
  float _1532;
  int _1575;
  int _1633;
  int _1712;
  int _1770;
  int _1772;
  int _1830;
  int _1888;
  float _1936;
  float _1937;
  float _1938;
  float _1939;
  float _1951;
  float _1952;
  float _1953;
  float _1954;
  float _2057;
  float _2068;
  float _2381;
  float _2382;
  float _2383;
  float _2505;
  float _2525;
  float _2526;
  float _2527;
  float _2528;
  float _2542;
  float _2543;
  float _2544;
  float _2549;
  float _2550;
  float _2551;
  float _2584;
  float _2638;
  float _2744;
  float _2745;
  float _2746;
  float _2851;
  float _2852;
  float _2853;
  float _2854;
  float _2909;
  float _2910;
  float _2911;
  float _2922;
  float _2923;
  float _2924;
  float _2965;
  float _2987;
  float _3036;
  float _3037;
  float _3038;
  bool _3047;
  float _3048;
  float _3049;
  float _3050;
  float _3051;
  float _3079;
  float _3080;
  float _3081;
  int _3082;
  int _3083;
  int _3084;
  float _3174;
  float _3175;
  float _3209;
  float _3210;
  float _3211;
  float _3212;
  bool _3213;
  float _3214;
  float _3215;
  float _3216;
  float _3217;
  float _3218;
  float _3219;
  float _3234;
  float _3235;
  float _3236;
  float _3318;
  float _3319;
  float _3320;
  float _3448;
  float _3449;
  float _3450;
  float _3451;
  float _3452;
  float _3453;
  float _3454;
  float _3455;
  float _3456;
  float _3457;
  float _3458;
  float _3459;
  int _3474;
  float _3739;
  float _3740;
  float _3741;
  float _3742;
  float _3743;
  int _3744;
  float _3745;
  int _3776;
  int _3794;
  float _3795;
  float _3840;
  float _3841;
  float _3842;
  float _3843;
  float _3869;
  float _3870;
  float _3871;
  float _3872;
  float _3873;
  float _3874;
  float _3875;
  float _3876;
  float _3898;
  float _3907;
  float _3908;
  float _3909;
  float _3910;
  float _3968;
  float _3969;
  float _3970;
  int _4005;
  int _4063;
  float _4104;
  float _4109;
  float _4110;
  float _4111;
  float _4150;
  float _4151;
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
  float _4162;
  float _4358;
  float _4359;
  float _4360;
  float _4361;
  float _4374;
  float _4375;
  float _4376;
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
  float _376;
  float _380;
  float _384;
  float _388;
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
  float _543;
  float _545;
  float _549;
  float _550;
  float _551;
  int _554;
  int _555;
  float _560;
  float _561;
  uint _574;
  bool _581;
  uint2 _590;
  float _603;
  float _605;
  float _607;
  float _608;
  float _624;
  float4 _647;
  float _652;
  float _665;
  float _666;
  float _667;
  float _668;
  float _669;
  float _670;
  float _683;
  float _684;
  float _685;
  float _698;
  float _699;
  float _700;
  float _702;
  float _703;
  float _704;
  float _705;
  float _706;
  float _707;
  float _708;
  float _710;
  float _711;
  float _712;
  float _714;
  float _715;
  float _716;
  float _718;
  float _719;
  float _720;
  float _722;
  float _723;
  float _724;
  float _726;
  float _727;
  float _728;
  float _740;
  int _742;
  float _743;
  float _745;
  uint _755;
  uint _763;
  uint _771;
  uint _779;
  uint _787;
  uint _795;
  uint _803;
  uint _811;
  uint _819;
  uint _827;
  uint _835;
  uint _843;
  uint _851;
  uint _859;
  uint _867;
  uint _875;
  bool _877;
  float _903;
  float _904;
  float _905;
  float _906;
  bool _917;
  float _930;
  float _931;
  float _932;
  float _934;
  float _935;
  float _936;
  float _938;
  float _939;
  float _940;
  float _942;
  float _943;
  float _944;
  float _956;
  float _982;
  float _983;
  bool _994;
  bool _1010;
  float _1013;
  float _1014;
  float _1015;
  float _1017;
  float _1018;
  float _1019;
  float _1020;
  float _1021;
  float _1022;
  float _1024;
  float _1025;
  float _1026;
  float _1028;
  float _1029;
  float _1030;
  float _1032;
  float _1033;
  float _1034;
  float _1036;
  float _1037;
  float _1038;
  float _1050;
  float _1062;
  float _1063;
  float _1070;
  float _1072;
  float _1076;
  float _1077;
  float _1078;
  float _1079;
  bool _1090;
  float _1105;
  float _1106;
  float _1107;
  float _1108;
  float _1109;
  float _1110;
  float _1112;
  float _1113;
  float _1114;
  float _1116;
  float _1117;
  float _1118;
  float _1120;
  float _1121;
  float _1122;
  float _1124;
  float _1125;
  float _1126;
  float _1138;
  float _1160;
  float _1161;
  bool _1172;
  float _1188;
  float _1189;
  float _1206;
  float _1207;
  float _1208;
  float _1210;
  float _1211;
  float _1212;
  float _1214;
  float _1215;
  float _1216;
  float _1218;
  float _1219;
  float _1220;
  float _1224;
  float _1228;
  float _1232;
  float _1247;
  float4 _1251;
  float _1256;
  float _1261;
  float _1263;
  float _1270;
  float _1279;
  bool _1280;
  float _1283;
  float _1286;
  float _1287;
  float _1289;
  float _1290;
  float _1297;
  float _1301;
  float _1303;
  float _1307;
  float _1308;
  float _1311;
  float _1318;
  float _1323;
  float _1325;
  float _1333;
  float _1335;
  float _1339;
  float _1340;
  float _1343;
  float _1350;
  float _1355;
  float _1357;
  float _1363;
  float _1364;
  float _1365;
  float _1366;
  float _1374;
  float _1375;
  float _1381;
  float _1386;
  float _1388;
  float _1392;
  float _1400;
  float _1407;
  float2 _1435;
  int _1439;
  float _1452;
  float _1453;
  float _1457;
  float _1459;
  float _1475;
  float _1476;
  float _1477;
  float _1496;
  float _1498;
  float _1503;
  float _1511;
  float _1515;
  float _1518;
  float _1524;
  float _1545;
  float _1546;
  float _1554;
  float _1556;
  float _1563;
  float _1565;
  float _1567;
  float _1569;
  float _1571;
  float _1573;
  float4 _1577;
  float _1578;
  float _1579;
  float _1580;
  float _1581;
  float _1595;
  float _1596;
  float _1597;
  float4 _1605;
  float _1606;
  float _1607;
  float _1608;
  int _1615;
  int _1616;
  int _1617;
  int _1630;
  float _1637;
  float _1638;
  float _1639;
  float _1644;
  float _1645;
  float _1646;
  float _1647;
  float _1648;
  float _1649;
  float _1653;
  float _1654;
  float _1655;
  float _1657;
  float _1666;
  float4 _1669;
  float4 _1675;
  float _1691;
  float _1694;
  float _1696;
  float _1697;
  float _1698;
  int _1708;
  float4 _1714;
  float _1715;
  float _1716;
  float _1717;
  float _1718;
  float _1732;
  float _1733;
  float _1734;
  float4 _1742;
  float _1743;
  float _1744;
  float _1745;
  int _1752;
  int _1753;
  int _1754;
  int _1767;
  float _1778;
  float _1779;
  float _1780;
  float _1782;
  float _1791;
  float4 _1792;
  float4 _1797;
  float _1813;
  float _1816;
  float _1818;
  float _1819;
  float _1820;
  float4 _1832;
  float _1833;
  float _1834;
  float _1835;
  float _1836;
  float _1850;
  float _1851;
  float _1852;
  float4 _1860;
  float _1861;
  float _1862;
  float _1863;
  int _1870;
  int _1871;
  int _1872;
  int _1885;
  float _1892;
  float _1893;
  float _1894;
  float _1896;
  float _1905;
  float4 _1906;
  float4 _1911;
  float _1927;
  float _1930;
  float _1940;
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
  float _1984;
  float _1986;
  float _1987;
  float _1988;
  float _1992;
  float _1993;
  float _1994;
  float _1996;
  float _1997;
  float _1998;
  float _2001;
  float _2002;
  float _2003;
  float _2031;
  float _2032;
  float _2033;
  float _2039;
  float _2069;
  float _2079;
  float _2080;
  float _2081;
  float _2082;
  float _2096;
  float _2100;
  float _2101;
  float _2102;
  float _2112;
  float _2113;
  float _2114;
  float _2116;
  float _2117;
  float _2118;
  float _2119;
  float _2120;
  float _2121;
  float _2123;
  float _2125;
  float _2127;
  float _2128;
  float _2141;
  float _2144;
  float _2145;
  float _2147;
  float _2155;
  float _2165;
  float _2166;
  float _2167;
  float _2202;
  float _2215;
  float _2216;
  float _2217;
  float _2219;
  float _2223;
  float _2224;
  float _2225;
  float _2226;
  float _2227;
  float _2228;
  bool _2230;
  float _2234;
  float _2235;
  float _2236;
  bool _2237;
  float _2241;
  float _2242;
  float _2243;
  float _2244;
  float _2245;
  float _2246;
  float _2247;
  float _2251;
  bool _2252;
  float _2253;
  float _2254;
  float _2255;
  float _2258;
  float _2265;
  float _2266;
  float _2267;
  float _2270;
  float _2274;
  bool _2275;
  float _2278;
  float _2285;
  float _2286;
  float _2287;
  float _2290;
  float _2291;
  float _2292;
  float _2293;
  float _2294;
  float _2295;
  float _2296;
  float _2297;
  float _2300;
  float _2303;
  float _2306;
  float _2309;
  float _2319;
  float _2323;
  float _2329;
  float _2332;
  float _2335;
  float _2337;
  float _2342;
  float _2345;
  float _2352;
  float _2357;
  float _2362;
  float _2376;
  float _2384;
  float _2385;
  float _2386;
  float _2387;
  float _2388;
  float _2389;
  float _2392;
  int _2396;
  int _2397;
  int _2400;
  float _2407;
  int _2409;
  uint2 _2413;
  int _2420;
  uint _2428;
  int _2430;
  float2 _2440;
  float _2443;
  float _2444;
  float _2445;
  float _2446;
  float _2448;
  float _2449;
  float _2450;
  float _2451;
  int _2453;
  int _2454;
  int _2456;
  int _2457;
  float _2464;
  float _2465;
  float _2471;
  float _2472;
  float _2473;
  float _2475;
  float _2476;
  float _2477;
  float _2478;
  float _2482;
  float _2483;
  float _2484;
  float _2486;
  float _2487;
  float _2488;
  float _2489;
  float _2492;
  float _2495;
  float _2498;
  float _2506;
  float _2530;
  float _2534;
  float _2552;
  float _2553;
  float _2554;
  float _2560;
  float _2561;
  float _2562;
  float _2563;
  float _2564;
  bool _2565;
  float _2569;
  float _2585;
  float _2586;
  float _2591;
  float _2595;
  float _2596;
  float _2597;
  float _2599;
  float _2600;
  float _2601;
  float _2602;
  float _2603;
  float _2605;
  float _2607;
  float _2612;
  float _2613;
  float _2615;
  float _2630;
  float _2650;
  float _2657;
  float _2658;
  float _2659;
  float _2660;
  float _2665;
  float _2666;
  float _2667;
  float _2668;
  float _2670;
  float _2671;
  float _2672;
  float _2673;
  float _2677;
  float _2678;
  float _2679;
  float _2681;
  float _2682;
  float _2683;
  float _2684;
  float _2687;
  float _2690;
  float _2693;
  float _2695;
  float _2696;
  float _2697;
  float _2698;
  float _2705;
  float _2708;
  float _2716;
  bool _2719;
  bool _2720;
  bool _2721;
  bool _2722;
  float _2738;
  float _2747;
  float _2748;
  float _2749;
  float _2750;
  float _2754;
  float _2755;
  float _2756;
  float _2757;
  float _2759;
  float _2764;
  float _2768;
  float _2769;
  float _2770;
  float _2774;
  float _2778;
  float _2793;
  float _2797;
  float _2807;
  float _2811;
  float _2821;
  float _2829;
  float _2833;
  float _2834;
  float _2835;
  float _2843;
  float _2856;
  float _2857;
  float _2858;
  float _2859;
  float _2860;
  float _2861;
  float _2862;
  float _2864;
  float _2865;
  float _2866;
  float _2867;
  float _2869;
  float _2871;
  float _2873;
  float _2877;
  float _2878;
  float _2880;
  float _2894;
  float _2901;
  float4 _2930;
  float _2939;
  float _2941;
  float _2943;
  float _2944;
  float _2966;
  float _2989;
  float _2990;
  float _2991;
  float _3006;
  float _3007;
  float4 _3009;
  float4 _3014;
  float _3020;
  float _3024;
  float _3025;
  float _3026;
  float _3027;
  bool _3041;
  int _3066;
  int _3067;
  float _3069;
  float _3070;
  float _3071;
  int _3076;
  int _3085;
  float _3088;
  float _3094;
  float _3096;
  float _3100;
  bool _3101;
  float _3102;
  float _3110;
  float _3111;
  float _3112;
  float _3114;
  bool _3115;
  int _3117;
  int _3119;
  int _3120;
  uint _3142;
  int _3143;
  int _3145;
  float _3157;
  float _3160;
  float _3165;
  float _3166;
  float _3178;
  float _3179;
  float4 _3181;
  float4 _3186;
  float _3223;
  int _3250;
  int _3251;
  uint _3258;
  float _3291;
  float _3292;
  float _3293;
  float _3294;
  float _3307;
  float _3308;
  float _3309;
  float _3310;
  float _3313;
  float _3322;
  float _3324;
  uint4 _3325;
  float _3332;
  float _3335;
  float _3339;
  float _3342;
  float _3346;
  float _3350;
  float _3351;
  float _3352;
  float _3368;
  float _3369;
  float _3370;
  bool _3373;
  float _3389;
  float _3390;
  float _3391;
  float _3393;
  float _3399;
  float _3400;
  float _3401;
  float _3409;
  float _3416;
  float _3439;
  float _3440;
  float _3441;
  float _3443;
  uint _3479;
  float _3480;
  float _3491;
  float _3492;
  float _3497;
  float _3513;
  float _3514;
  float _3524;
  float _3527;
  float _3534;
  float _3537;
  float _3540;
  float _3541;
  float _3543;
  float _3546;
  float _3547;
  float _3548;
  float _3549;
  float _3558;
  float _3562;
  float _3566;
  float _3568;
  float _3569;
  float _3570;
  float _3571;
  float _3576;
  float _3580;
  float _3581;
  float _3582;
  float _3587;
  float _3600;
  float _3602;
  float _3604;
  float _3606;
  float _3608;
  float _3610;
  float _3614;
  float _3617;
  float _3623;
  float _3625;
  float _3626;
  float _3627;
  float _3628;
  float _3630;
  float _3631;
  float _3632;
  float _3633;
  float _3635;
  float _3636;
  float _3637;
  float _3638;
  float _3640;
  float _3641;
  float _3642;
  float _3643;
  float _3655;
  float _3659;
  float _3663;
  float _3664;
  float _3665;
  float _3681;
  float _3682;
  float _3683;
  float _3684;
  float _3688;
  float _3689;
  float _3701;
  float _3702;
  float _3708;
  float _3709;
  float _3718;
  float _3720;
  float _3722;
  float _3723;
  float _3730;
  float _3737;
  float _3746;
  uint _3754;
  float _3758;
  float _3760;
  float _3762;
  float _3767;
  bool _3773;
  int _3774;
  float _3786;
  bool _3800;
  float _3802;
  float _3803;
  float _3804;
  float _3811;
  float _3823;
  float _3824;
  float _3830;
  float _3845;
  float _3851;
  float _3863;
  float _3864;
  float _3877;
  bool _3885;
  float _3890;
  float _3891;
  float _3892;
  float _3893;
  float _3894;
  int _3895;
  float _3916;
  float _3917;
  float _3918;
  float _3930;
  float _3931;
  float _3932;
  float _3935;
  float _3936;
  float _3947;
  bool _3963;
  float _3982;
  float4 _3992;
  float4 _4000;
  float4 _4007;
  float _4008;
  float _4009;
  float _4010;
  float _4011;
  float _4025;
  float _4026;
  float _4027;
  float4 _4035;
  float _4036;
  float _4037;
  float _4038;
  int _4045;
  int _4046;
  int _4047;
  int _4060;
  float _4067;
  float _4068;
  float _4069;
  float _4074;
  float _4075;
  float _4076;
  float _4083;
  float _4087;
  float _4116;
  float2 _4134;
  float4 _4164;
  float _4168;
  float4 _4179;
  uint4 _4186;
  float _4192;
  float _4195;
  float _4199;
  float _4203;
  float _4204;
  float _4205;
  float4 _4225;
  float _4231;
  float _4232;
  float _4233;
  float _4234;
  float _4236;
  float _4244;
  float _4245;
  float _4246;
  float _4247;
  float _4249;
  float _4276;
  float _4364;
  float _4377;
  float _4378;
  float _4379;
  float _4380;
  float _4381;
  float _4382;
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
    _132 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticPointMirror, float2(TEXCOORD.x, TEXCOORD.y), 0.0f);
    _4358 = _132.x;
    _4359 = _132.y;
    _4360 = _132.z;
    _4361 = _132.w;  // [sem: _3__36__0__0__g_sceneColor_sampleLod_derived]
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
    if (_251) {
      _283 = select(_267, 1.33f, 1.0f);
      _284 = select(_267, 1.0f, 1.33f);
      _286 = saturate(saturate(dot(float3(_245, _246, _247), float3(_278, _279, _280))));  // [sem: expr_sat]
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
    _376 = mad(_361, _70, (_356 * _68));
    _380 = mad(_362, _70, (_357 * _68));
    _384 = mad(_363, _70, (_358 * _68));
    _388 = mad(_364, _70, (_359 * _68));
    _390 = mad(_369, _354, _388) + _374;
    _391 = (mad(_366, _354, _376) + _371) / _390;
    _392 = (mad(_367, _354, _380) + _372) / _390;
    _393 = (mad(_368, _354, _384) + _373) / _390;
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
    _543 = dot(float3(_245, _246, _247), float3(_278, _279, _280));
    _545 = abs(_543) + 0.001f;
    _549 = _108 - ((_278 * _248) / _545);
    _550 = _109 - ((_279 * _248) / _545);
    _551 = _110 - ((_280 * _248) / _545);
    _554 = (int)(floor(_538));
    _555 = (int)(floor(_539));
    _560 = abs(_538 - ((float)((int)(_554))));
    _561 = abs(_539 - ((float)((int)(_555))));
    _574 = __3__36__0__0__g_depthOpaque.Load(int3(((int)(select(((_554 & 1) == 0), _560, (1.0f - _560)) * _342)), ((int)(select(((_555 & 1) == 0), _561, (1.0f - _561)) * _343)), 0));
    _581 = (_127 == 24);
    [branch]
    if (_581) {
      _590 = __3__36__0__0__g_waterNormalDepth.Load(int3(((int)((_538 * _342) + 0.5f)), ((int)((_539 * _343) + 0.5f)), 0));
      _598 = select(and((_590.x != 0), (_590.y != 0)), _590.y, _574.x);
      _599 = _590.x;  // [sem: _3__36__0__0__g_waterNormalDepth_load_derived]
      _600 = _590.y;  // [sem: _3__36__0__0__g_waterNormalDepth_load_derived]
    } else {
      _598 = _574.x;
      _599 = 0;  // [sem: _3__36__0__0__g_waterNormalDepth_load_derived]
      _600 = 0;  // [sem: _3__36__0__0__g_waterNormalDepth_load_derived]
    }
    _603 = ((float)((uint)((uint)(_598 & 16777215)))) * 5.960465e-08f;
    _605 = (_538 * 2.0f) + -1.0f;
    _607 = 1.0f - (_539 * 2.0f);
    _608 = max(1e-07f, _603);
    _624 = mad(_369, _608, mad(_364, _607, (_605 * _359))) + _374;
    if (!(!(_603 >= _65.x))) {
      _631 = TEXCOORD.x;
      _632 = TEXCOORD.y;
      _633 = _353;
      _634 = _391;
      _635 = _392;
      _636 = _393;
    } else {
      _631 = _538;
      _632 = _539;
      _633 = _603;
      _634 = ((mad(_366, _608, mad(_361, _607, (_605 * _356))) + _371) / _624);
      _635 = ((mad(_367, _608, mad(_362, _607, (_605 * _357))) + _372) / _624);
      _636 = ((mad(_368, _608, mad(_363, _607, (_605 * _358))) + _373) / _624);
    }
    _647 = __3__36__0__0__g_extinction.Load(int3(_62, _63, 0));  // [sem: _3__36__0__0__g_extinction_load]
    _652 = _647.w * 10.0f;  // [sem: _3__36__0__0__g_extinction_load_derived]
    _665 = _652 / (((max(0.001f, _647.x) + -1.0f) * _249) + 1.0f);
    _666 = _652 / (((max(0.001f, _647.y) + -1.0f) * _249) + 1.0f);
    _667 = _652 / (((max(0.001f, _647.z) + -1.0f) * _249) + 1.0f);
    _668 = _665 * _647.x;
    _669 = _666 * _647.y;
    _670 = _667 * _647.z;
    _683 = ((_666 * 0.33951f) + (_665 * 0.61312f)) + (_667 * 0.04737f);
    _684 = ((_666 * 0.91636f) + (_665 * 0.0702f)) + (_667 * 0.01345f);
    _685 = ((_666 * 0.10958f) + (_665 * 0.02062f)) + (_667 * 0.8698f);
    _698 = ((_669 * 0.33951f) + (_668 * 0.61312f)) + (_670 * 0.04737f);
    _699 = ((_669 * 0.91636f) + (_668 * 0.0702f)) + (_670 * 0.01345f);
    _700 = ((_669 * 0.10958f) + (_668 * 0.02062f)) + (_670 * 0.8698f);
    _702 = _viewPos.x;
    _703 = _viewPos.y;
    _704 = -0.0f - _703;
    _705 = _viewPos.z;
    _706 = _115 - _702;
    _707 = _116 - _703;
    _708 = _117 - _705;
    _710 = _dynmaicShadowSizeAndInvSize.y;
    _711 = _dynmaicShadowSizeAndInvSize.z;
    _712 = _dynmaicShadowSizeAndInvSize.w;
    _714 = _dynamicShadowProjRelativeTexScale[1][0].x;
    _715 = _dynamicShadowProjRelativeTexScale[1][1].x;
    _716 = _dynamicShadowProjRelativeTexScale[1][2].x;
    _718 = _dynamicShadowProjRelativeTexScale[1][0].y;
    _719 = _dynamicShadowProjRelativeTexScale[1][1].y;
    _720 = _dynamicShadowProjRelativeTexScale[1][2].y;
    _722 = _dynamicShadowProjRelativeTexScale[1][0].z;
    _723 = _dynamicShadowProjRelativeTexScale[1][1].z;
    _724 = _dynamicShadowProjRelativeTexScale[1][2].z;
    _726 = _dynamicShadowProjRelativeTexScale[1][0].w;
    _727 = _dynamicShadowProjRelativeTexScale[1][1].w;
    _728 = _dynamicShadowProjRelativeTexScale[1][2].w;
    _740 = mad(_724, _708, mad(_720, _707, (_716 * _706))) + _728;
    _742 = _frameNumber.x;
    _743 = (float)((uint)((uint)(_63)));
    _745 = (float)((uint)((uint)(_62)));
    _755 = (uint)((uint)((((int)((uint)((uint)((uint)(_742)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_742)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_742)) >> 5) + (int)(-939442524)))) + (uint)((uint)((_342 * _743) + _745));
    _763 = (uint)((uint)((((int)((uint)((uint)((uint)(_755)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_755)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_755)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_742));
    _771 = (uint)((uint)((((int)((uint)((uint)((uint)(_763)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_763)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_763)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_755));
    _779 = (uint)((uint)((((int)((uint)((uint)((uint)(_771)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_771)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_771)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_763));
    _787 = (uint)((uint)((((int)((uint)((uint)((uint)(_779)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_779)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_779)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_771));
    _795 = (uint)((uint)((((int)((uint)((uint)((uint)(_787)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_787)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_787)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_779));
    _803 = (uint)((uint)((((int)((uint)((uint)((uint)(_795)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_795)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_795)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_787));
    _811 = (uint)((uint)((((int)((uint)((uint)((uint)(_803)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_803)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_803)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_795));
    _819 = (uint)((uint)((((int)((uint)((uint)((uint)(_811)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_811)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_811)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_803));
    _827 = (uint)((uint)((((int)((uint)((uint)((uint)(_819)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_819)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_819)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_811));
    _835 = (uint)((uint)((((int)((uint)((uint)((uint)(_827)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_827)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_827)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_819));
    _843 = (uint)((uint)((((int)((uint)((uint)((uint)(_835)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_835)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_835)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_827));
    _851 = (uint)((uint)((((int)((uint)((uint)((uint)(_843)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_843)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_843)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_835));
    _859 = (uint)((uint)((((int)((uint)((uint)((uint)(_851)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_851)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_851)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_843));
    _867 = (uint)((uint)((((int)((uint)((uint)((uint)(_859)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_859)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_859)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_851));
    _875 = (uint)((uint)((((int)((uint)((uint)((uint)(_867)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_867)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_867)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_859));
    _877 = ((_867 & 16777215) == 0);
    if (_877) {
      _888 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_875)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_875)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_875)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_867))));
    } else {
      _888 = _867;
    }
    _903 = (mad(_722, _708, mad(_718, _707, (_714 * _706))) + _726) + (((_711 * 9.834767e-08f) * ((float)((uint)((uint)(((int)((uint)((uint)(_888)) * (uint)(48271))) & 16777215))))) - (_711 * 0.82500005f));
    _904 = (mad(_723, _708, mad(_719, _707, (_715 * _706))) + _727) + (((_712 * 9.834767e-08f) * ((float)((uint)((uint)(((int)((uint)((uint)(_888)) * (uint)(-1964877855))) & 16777215))))) - (_712 * 0.82500005f));
    _905 = 4.0f / _710;
    _906 = 1.0f - _905;
    if (!or(or((!(_903 >= _905)), (!(_903 <= _906))), (!(_904 <= _906)))) {
      _917 = and((_740 >= -1.0f), and((_740 <= 1.0f), (_904 >= _905)));
      _924 = select(_917, _903, 0.0f);
      _925 = select(_917, _904, 0.0f);
      _926 = select(_917, _740, 0.0f);
      _927 = select(_917, 2e-05f, 0.0f);
      _928 = ((int)(uint)(_917));
    } else {
      _924 = 0.0f;
      _925 = 0.0f;
      _926 = 0.0f;
      _927 = 0.0f;
      _928 = 0;
    }
    _930 = _dynamicShadowProjRelativeTexScale[0][0].x;
    _931 = _dynamicShadowProjRelativeTexScale[0][1].x;
    _932 = _dynamicShadowProjRelativeTexScale[0][2].x;
    _934 = _dynamicShadowProjRelativeTexScale[0][0].y;
    _935 = _dynamicShadowProjRelativeTexScale[0][1].y;
    _936 = _dynamicShadowProjRelativeTexScale[0][2].y;
    _938 = _dynamicShadowProjRelativeTexScale[0][0].z;
    _939 = _dynamicShadowProjRelativeTexScale[0][1].z;
    _940 = _dynamicShadowProjRelativeTexScale[0][2].z;
    _942 = _dynamicShadowProjRelativeTexScale[0][0].w;
    _943 = _dynamicShadowProjRelativeTexScale[0][1].w;
    _944 = _dynamicShadowProjRelativeTexScale[0][2].w;
    _956 = mad(_940, _708, mad(_936, _707, (_932 * _706))) + _944;
    if (_877) {
      _967 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_875)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_875)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_875)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_867))));
    } else {
      _967 = _867;
    }
    _982 = (mad(_938, _708, mad(_934, _707, (_930 * _706))) + _942) + (((_711 * 1.9669534e-07f) * ((float)((uint)((uint)(((int)((uint)((uint)(_967)) * (uint)(48271))) & 16777215))))) - (_711 * 1.6500001f));
    _983 = (mad(_939, _708, mad(_935, _707, (_931 * _706))) + _943) + (((_712 * 1.9669534e-07f) * ((float)((uint)((uint)(((int)((uint)((uint)(_967)) * (uint)(-1964877855))) & 16777215))))) - (_712 * 1.6500001f));
    if (!or(or((!(_982 >= _905)), (!(_982 <= _906))), (!(_983 <= _906)))) {
      _994 = and((_956 >= -1.0f), and((_956 <= 1.0f), (_983 >= _905)));
      _1003 = select(_994, _982, _924);
      _1004 = select(_994, _983, _925);
      _1005 = select(_994, _956, _926);
      _1006 = select(_994, 5e-06f, _927);
      _1007 = select(_994, 1, _928);
      _1008 = select(_994, 1, _928);
      _1009 = select(_994, 0, _928);
    } else {
      _1003 = _924;
      _1004 = _925;
      _1005 = _926;
      _1006 = _927;
      _1007 = _928;
      _1008 = _928;
      _1009 = _928;
    }
    _1010 = (_1008 == 0);
    [branch]
    if (_1010) {
      _1013 = _shadowSizeAndInvSize.y;
      _1014 = _shadowSizeAndInvSize.z;
      _1015 = _shadowSizeAndInvSize.w;
      _1017 = _staticShadowPosition[1].x;
      _1018 = _staticShadowPosition[1].y;
      _1019 = _staticShadowPosition[1].z;
      _1020 = _115 - _1017;
      _1021 = _116 - _1018;
      _1022 = _117 - _1019;
      _1024 = _shadowProjRelativeTexScale[1][0].x;
      _1025 = _shadowProjRelativeTexScale[1][1].x;
      _1026 = _shadowProjRelativeTexScale[1][2].x;
      _1028 = _shadowProjRelativeTexScale[1][0].y;
      _1029 = _shadowProjRelativeTexScale[1][1].y;
      _1030 = _shadowProjRelativeTexScale[1][2].y;
      _1032 = _shadowProjRelativeTexScale[1][0].z;
      _1033 = _shadowProjRelativeTexScale[1][1].z;
      _1034 = _shadowProjRelativeTexScale[1][2].z;
      _1036 = _shadowProjRelativeTexScale[1][0].w;
      _1037 = _shadowProjRelativeTexScale[1][1].w;
      _1038 = _shadowProjRelativeTexScale[1][2].w;
      _1050 = mad(_1034, _1022, mad(_1030, _1021, (_1026 * _1020))) + _1038;
      if (_877) {
        _1061 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_875)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_875)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_875)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_867))));
      } else {
        _1061 = _867;
      }
      _1062 = _1014 * 2.0f;
      _1063 = _1015 * 2.0f;
      _1070 = _1014 * 2.3841858e-07f;
      _1072 = _1015 * 2.3841858e-07f;
      _1076 = (mad(_1032, _1022, mad(_1028, _1021, (_1024 * _1020))) + _1036) + ((((float)((uint)((uint)(((int)((uint)((uint)(_1061)) * (uint)(48271))) & 16777215)))) * _1070) - _1062);
      _1077 = (mad(_1033, _1022, mad(_1029, _1021, (_1025 * _1020))) + _1037) + ((((float)((uint)((uint)(((int)((uint)((uint)(_1061)) * (uint)(-1964877855))) & 16777215)))) * _1072) - _1063);
      _1078 = 2.0f / _1013;
      _1079 = 1.0f - _1078;
      if (!or(or((!(_1076 >= _1078)), (!(_1076 <= _1079))), (!(_1077 <= _1079)))) {
        _1090 = and((_1050 >= 0.0001f), and((_1050 <= 1.0f), (_1077 >= _1078)));
        _1098 = select(_1090, _1076, _1003);
        _1099 = select(_1090, _1077, _1004);
        _1100 = select(_1090, _1050, _1005);
        _1101 = select(_1090, 0.0002f, _1006);
        _1102 = select(_1090, 1, _1007);
        _1103 = select(_1090, 1, _1009);
      } else {
        _1098 = _1003;
        _1099 = _1004;
        _1100 = _1005;
        _1101 = _1006;
        _1102 = _1007;
        _1103 = _1009;
      }
      _1105 = _staticShadowPosition[0].x;
      _1106 = _staticShadowPosition[0].y;
      _1107 = _staticShadowPosition[0].z;
      _1108 = _115 - _1105;
      _1109 = _116 - _1106;
      _1110 = _117 - _1107;
      _1112 = _shadowProjRelativeTexScale[0][0].x;
      _1113 = _shadowProjRelativeTexScale[0][1].x;
      _1114 = _shadowProjRelativeTexScale[0][2].x;
      _1116 = _shadowProjRelativeTexScale[0][0].y;
      _1117 = _shadowProjRelativeTexScale[0][1].y;
      _1118 = _shadowProjRelativeTexScale[0][2].y;
      _1120 = _shadowProjRelativeTexScale[0][0].z;
      _1121 = _shadowProjRelativeTexScale[0][1].z;
      _1122 = _shadowProjRelativeTexScale[0][2].z;
      _1124 = _shadowProjRelativeTexScale[0][0].w;
      _1125 = _shadowProjRelativeTexScale[0][1].w;
      _1126 = _shadowProjRelativeTexScale[0][2].w;
      _1138 = mad(_1122, _1110, mad(_1118, _1109, (_1114 * _1108))) + _1126;
      if (_877) {
        _1149 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_875)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_875)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_875)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_867))));
      } else {
        _1149 = _867;
      }
      _1160 = (mad(_1120, _1110, mad(_1116, _1109, (_1112 * _1108))) + _1124) + ((((float)((uint)((uint)(((int)((uint)((uint)(_1149)) * (uint)(48271))) & 16777215)))) * _1070) - _1062);
      _1161 = (mad(_1121, _1110, mad(_1117, _1109, (_1113 * _1108))) + _1125) + ((((float)((uint)((uint)(((int)((uint)((uint)(_1149)) * (uint)(-1964877855))) & 16777215)))) * _1072) - _1063);
      if (!or(or((!(_1160 >= _1078)), (!(_1160 <= _1079))), (!(_1161 <= _1079)))) {
        _1172 = and((_1138 >= 0.0001f), and((_1138 <= 1.0f), (_1161 >= _1078)));
        _1180 = select(_1172, _1160, _1098);
        _1181 = select(_1172, _1161, _1099);
        _1182 = select(_1172, _1138, _1100);
        _1183 = select(_1172, 0.0002f, _1101);
        _1184 = select(_1172, 1, _1102);
        _1185 = select(_1172, 0, _1103);
      } else {
        _1180 = _1098;
        _1181 = _1099;
        _1182 = _1100;
        _1183 = _1101;
        _1184 = _1102;
        _1185 = _1103;
      }
    } else {
      _1180 = _1003;
      _1181 = _1004;
      _1182 = _1005;
      _1183 = _1006;
      _1184 = _1007;
      _1185 = _1009;
    }
    [branch]
    if (!(_1184 == 0)) {
      _1188 = _1182 - _1183;
      _1189 = (float)((uint)((uint)(_1185)));
      if (_1010) {
        _1204 = saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1180, _1181, _1189), _1188)).x));
      } else {
        _1204 = saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1180, _1181, _1189), _1188)).x));
      }
    } else {
      _1204 = 1.0f;  // [sem: expr_sat]
    }
    _1206 = _terrainShadowProjRelativeTexScale[0].x;
    _1207 = _terrainShadowProjRelativeTexScale[1].x;
    _1208 = _terrainShadowProjRelativeTexScale[2].x;
    _1210 = _terrainShadowProjRelativeTexScale[0].y;
    _1211 = _terrainShadowProjRelativeTexScale[1].y;
    _1212 = _terrainShadowProjRelativeTexScale[2].y;
    _1214 = _terrainShadowProjRelativeTexScale[0].z;
    _1215 = _terrainShadowProjRelativeTexScale[1].z;
    _1216 = _terrainShadowProjRelativeTexScale[2].z;
    _1218 = _terrainShadowProjRelativeTexScale[0].w;
    _1219 = _terrainShadowProjRelativeTexScale[1].w;
    _1220 = _terrainShadowProjRelativeTexScale[2].w;
    _1224 = mad(_1214, _708, mad(_1210, _707, (_1206 * _706))) + _1218;
    _1228 = mad(_1215, _708, mad(_1211, _707, (_1207 * _706))) + _1219;
    _1232 = mad(_1216, _708, mad(_1212, _707, (_1208 * _706))) + _1220;
    if (saturate(_1224) == _1224) {
      if (and((_1232 >= 0.0001f), and((_1232 <= 1.0f), (saturate(_1228) == _1228)))) {
        _1247 = frac((_1224 * 1024.0f) + -0.5f);
        _1251 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_1224, _1228));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
        _1256 = _1232 + -0.005f;
        _1261 = select((_1251.w > _1256), 1.0f, 0.0f);
        _1263 = select((_1251.x > _1256), 1.0f, 0.0f);
        _1270 = ((select((_1251.z > _1256), 1.0f, 0.0f) - _1261) * _1247) + _1261;
        _1276 = saturate((((((select((_1251.y > _1256), 1.0f, 0.0f) - _1263) * _1247) + _1263) - _1270) * frac((_1228 * 1024.0f) + -0.5f)) + _1270);
      } else {
        _1276 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _1276 = 1.0f;  // [sem: expr_sat]
    }
    _1279 = _sunDirection.y;
    _1280 = (_1279 > 0.0f);
    bool __branch_chain_1275;
    if (_1280) {
      __branch_chain_1275 = true;
    } else {
      _1283 = _moonDirection.y;
      if (_1279 > _1283) {
        __branch_chain_1275 = true;
      } else {
        __branch_chain_1275 = false;
      }
    }
    if (__branch_chain_1275) {
      _1286 = _sunDirection.x;
      _1287 = _sunDirection.z;
      _1292 = _1286;
      _1293 = _1279;
      _1294 = _1287;
    } else {
      _1289 = _moonDirection.x;
      _1290 = _moonDirection.z;
      _1292 = _1289;
      _1293 = _1283;
      _1294 = _1290;
    }
    bool __defer_1291_1299 = false;
    if (_1280) {
      __defer_1291_1299 = true;
    } else {
      _1297 = _moonDirection.y;
      if (_1279 > _1297) {
        __defer_1291_1299 = true;
      } else {
        _1333 = _precomputedAmbient7.w;
        _1335 = _underwaterLightExtinction;
        if (!(_1335 == 0.0f)) {
          _1339 = _atmosphereSeaBaseline;
          _1340 = _underwaterExtinctionStartDepth;
          _1343 = _underwaterExtinctionEndDepth;
          _1348 = saturate(((_704 - _1340) + _1339) / (_1343 - _1340));  // [sem: expr_sat]
        } else {
          _1348 = 0.0f;  // [sem: expr_sat]
        }
        _1350 = _underwatertExtinctionScale.x;
        _1355 = _exposure0.x;
        _1357 = _inverseExposureBoostMax;
        _1363 = _moonDirection.x;
        _1364 = _moonDirection.z;
        _1365 = _sunDirection.x;
        _1366 = _sunDirection.z;
        _1372 = ((exp2(((-0.0f - ((_1335 * _1348) * _1350)) / min(_1357, max(1.0f, _1355))) * 1.442695f) * _1333) * (0.5f - (dot(float3(_1365, _1279, _1366), float3(_1363, _1297, _1364)) * 0.5f)));
      }
    }
    if (__defer_1291_1299) {
      _1301 = _precomputedAmbient7.y;
      _1303 = _underwaterLightExtinction;
      if (!(_1303 == 0.0f)) {
        _1307 = _atmosphereSeaBaseline;
        _1308 = _underwaterExtinctionStartDepth;
        _1311 = _underwaterExtinctionEndDepth;
        _1316 = saturate(((_704 - _1308) + _1307) / (_1311 - _1308));  // [sem: expr_sat]
      } else {
        _1316 = 0.0f;  // [sem: expr_sat]
      }
      _1318 = _underwatertExtinctionScale.x;
      _1323 = _exposure0.x;
      _1325 = _inverseExposureBoostMax;
      _1372 = (exp2(((-0.0f - ((_1303 * _1316) * _1318)) / min(_1325, max(1.0f, _1323))) * 1.442695f) * _1301);
    }
    _1374 = _earthRadius;
    _1375 = _1374 + _116;
    _1381 = sqrt(((_117 * _117) + (_115 * _115)) + (_1375 * _1375));
    _1386 = dot(float3((_115 / _1381), (_1375 / _1381), (_117 / _1381)), float3(_1292, _1293, _1294));
    _1388 = _atmosphereThickness;
    _1392 = min(max(((_1381 - _1374) / _1388), 16.0f), (_1388 + -16.0f));
    _1400 = max(_1392, 0.0f);
    _1407 = (-0.0f - sqrt((_1400 + (_1374 * 2.0f)) * _1400)) / (_1400 + _1374);
    if (_1386 > _1407) {
      _1430 = ((exp2(log2(saturate((_1386 - _1407) / (1.0f - _1407))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _1430 = ((exp2(log2(saturate((_1407 - _1386) / (_1407 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    _1435 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_1392 + -16.0f) / (_1388 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _1430), 0.0f);
    _1439 = _rayleighScatteringColor;
    _1452 = _mieAerosolDensity;
    _1453 = _mieAerosolAbsorption;
    _1457 = ((_1435.y * 2e-05f) * _1452) * (_1453 + 1.0f);
    _1459 = _ozoneRatio;
    _1475 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_1439)) >> 16) & 255)))) * 1.9607843e-07f) + (_1459 * 2.0556001e-06f)) * _1435.x) + _1457) * -1.442695f);
    _1476 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_1439)) >> 8) & 255)))) * 1.9607843e-07f) + (_1459 * 4.9788005e-06f)) * _1435.x) + _1457) * -1.442695f);
    _1477 = exp2(((((_1459 * 2.1360002e-07f) + (((float)((uint)((uint)(_1439 & 255)))) * 1.9607843e-07f)) * _1435.x) + _1457) * -1.442695f);
    _1496 = sqrt((_706 * _706) + (_708 * _708));
    _1498 = _cloudAltitude;
    _1503 = _1498 - (max(((_1496 * _1496) + -400000.0f), 0.0f) * 1e-06f);
    _1511 = _cloudThickness;
    _1515 = (_1511 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_1293 > 0.0f))) - (int)((int)(uint)((int)(_1293 < 0.0f)))))) * 0.5f))) + _1503;
    if (_116 < _1503) {
      _1518 = dot(float3(0.0f, 1.0f, 0.0f), float3(_1292, _1293, _1294));
      _1524 = select((abs(_1518) < 1e-08f), 1e+08f, ((_1515 - dot(float3(0.0f, 1.0f, 0.0f), float3(_115, _116, _117))) / _1518));
      _1530 = ((_1524 * _1292) + _115);
      _1531 = _1515;
      _1532 = ((_1524 * _1294) + _117);
    } else {
      _1530 = _115;
      _1531 = _116;
      _1532 = _117;
    }
    _1545 = _cloudScatteringCoefficient;
    _1546 = _distanceScale;
    _1554 = saturate(abs(_1293) * 4.0f);  // [sem: expr_sat]
    _1556 = (_1554 * _1554) * exp2(((_1546 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3((((_1530 - _702) * 5e-05f) + 0.5f), ((_1531 - _1498) / _1511), (((_1532 - _705) * 5e-05f) + 0.5f)), 0.0f)).x)) * (_1545 / _1546));
    _1563 = ((1.0f - _1556) * saturate(((_116 - _1498) - _1511) * 0.1f)) + _1556;
    _1565 = _cubemapViewPosRelative.w;
    _1567 = _1565 * (_1372 * min(_1204, _1276));
    _1569 = (_1567 * (((_1476 * 0.33951f) + (_1475 * 0.61312f)) + (_1477 * 0.04737f))) * _1563;
    _1571 = (_1567 * (((_1476 * 0.91636f) + (_1475 * 0.0702f)) + (_1477 * 0.01345f))) * _1563;
    _1573 = (_1567 * (((_1476 * 0.10958f) + (_1475 * 0.02062f)) + (_1477 * 0.8698f))) * _1563;
    _1575 = 0;
    while(true) {
      _1577 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1575) + (int)(20)))];
      _1578 = _1577.x;
      _1579 = _1577.y;
      _1580 = _1577.z;
      _1581 = _1577.w;
      _1595 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
      _1596 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
      _1597 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
      _1605 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1575) + (int)(36)))];
      _1606 = _1605.x;
      _1607 = _1605.y;
      _1608 = _1605.z;
      _1615 = (int)(floor(((_1595 + _108) * _1581) + _1606));
      _1616 = (int)(floor(((_1596 + _109) * _1581) + _1607));
      _1617 = (int)(floor(((_1597 + _110) * _1581) + _1608));
      if (!and(and(and(((int)_1615 >= (int)((int)(_1578 + -63.0f))), ((int)_1615 < (int)((int)(_1578 + 63.0f)))), and(((int)_1616 >= (int)((int)(_1579 + -31.0f))), ((int)_1616 < (int)((int)(_1579 + 31.0f))))), and(((int)_1617 >= (int)((int)(_1580 + -63.0f))), ((int)_1617 < (int)((int)(_1580 + 63.0f)))))) {
        _1630 = (int)(_1575) + (int)(1);
        if ((uint)_1630 < (uint)8) {
          _1575 = _1630;
          continue;
        } else {
          _1633 = -10000;
        }
      } else {
        _1633 = _1575;
      }
      break;
      break;
    }
    if ((uint)_1633 < (uint)3) {
      _1637 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.x;
      _1638 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.y;
      _1639 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.z;
      _1644 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x;
      _1645 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y;
      _1646 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z;
      _1647 = (_1637 * _108) + _1644;
      _1648 = (_1638 * _109) + _1645;
      _1649 = (_1639 * _110) + _1646;
      _1653 = 1.0f / ((float)((uint)((uint)(1) << (_1633 & 31))));
      _1654 = _1647 * _1653;
      _1655 = _1648 * _1653;
      _1657 = frac(_1649 * _1653);
      _1666 = ((((float)((uint)((uint)((uint)(_1633)) * (uint)(66)))) + 1.0f) + ((select((_1657 < 0.0f), 1.0f, 0.0f) + _1657) * 64.0f)) * 0.003787879f;
      _1669 = __3__36__0__1__g_indirectCacheVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1654, _1655, _1666), 0.0f);
      _1675 = __3__36__0__1__g_indirectCacheChromaVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1654, _1655, _1666), 0.0f);
      _1691 = (max(0.0f, ((sqrt(((_1669.y * _1669.y) + (_1669.z * _1669.z)) + (_1669.w * _1669.w)) * 1.0233277f) + (_1669.x * 0.88622755f))) * 1.3333309f) - (_1675.y * 0.5f);
      _1694 = _1691 - (_1675.x * 0.5f);
      _1696 = max(0.0f, (_1694 + _1675.x));
      _1697 = max(0.0f, (_1691 + _1675.y));
      _1698 = max(0.0f, _1694);
      [branch]
      if (and((_1675.z == 0.0f), and(and((_1696 == 0.0f), (_1697 == 0.0f)), (_1698 == 0.0f)))) {
        _1708 = min((int)(3), (int)(((int)(_1633) + (int)(1))));
        if ((uint)_1708 < (uint)8) {
          _1712 = _1708;
          while(true) {
            _1714 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_1712)) + (uint)(20)))];
            _1715 = _1714.x;
            _1716 = _1714.y;
            _1717 = _1714.z;
            _1718 = _1714.w;
            _1732 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
            _1733 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
            _1734 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
            _1742 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_1712)) + (uint)(36)))];
            _1743 = _1742.x;
            _1744 = _1742.y;
            _1745 = _1742.z;
            _1752 = (int)(floor(((_1732 + _108) * _1718) + _1743));
            _1753 = (int)(floor(((_1733 + _109) * _1718) + _1744));
            _1754 = (int)(floor(((_1734 + _110) * _1718) + _1745));
            if (!and(and(and(((int)_1752 >= (int)((int)(_1715 + -63.0f))), ((int)_1752 < (int)((int)(_1715 + 63.0f)))), and(((int)_1753 >= (int)((int)(_1716 + -31.0f))), ((int)_1753 < (int)((int)(_1716 + 31.0f))))), and(((int)_1754 >= (int)((int)(_1717 + -63.0f))), ((int)_1754 < (int)((int)(_1717 + 63.0f)))))) {
              _1767 = (int)(_1712) + (int)(1);
              if ((uint)_1767 < (uint)8) {
                _1712 = _1767;
                continue;
              } else {
                _1770 = -10000;
              }
            } else {
              _1770 = _1712;
            }
            _1772 = _1770;
            break;
          }
        } else {
          _1772 = -10000;
        }
        if ((uint)_1772 < (uint)4) {
          _1778 = 1.0f / ((float)((uint)((uint)(1) << (_1772 & 31))));
          _1779 = _1778 * _1647;
          _1780 = _1778 * _1648;
          _1782 = frac(_1778 * _1649);
          _1791 = ((((float)((uint)((uint)((uint)(_1772)) * (uint)(66)))) + 1.0f) + ((select((_1782 < 0.0f), 1.0f, 0.0f) + _1782) * 64.0f)) * 0.003787879f;
          _1792 = __3__36__0__1__g_indirectCacheVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1779, _1780, _1791), 0.0f);
          _1797 = __3__36__0__1__g_indirectCacheChromaVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1779, _1780, _1791), 0.0f);
          _1813 = (max(0.0f, ((sqrt(((_1792.y * _1792.y) + (_1792.z * _1792.z)) + (_1792.w * _1792.w)) * 1.0233277f) + (_1792.x * 0.88622755f))) * 1.3333309f) - (_1797.y * 0.5f);
          _1816 = _1813 - (_1797.x * 0.5f);
          _1818 = max(0.0f, (_1816 + _1797.x));
          _1819 = max(0.0f, (_1813 + _1797.y));
          _1820 = max(0.0f, _1816);
          if (and((_1797.z == 0.0f), and(and((_1818 == 0.0f), (_1819 == 0.0f)), (_1820 == 0.0f)))) {
            _1830 = 3;
            while(true) {
              _1832 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1830) + (int)(20)))];
              _1833 = _1832.x;
              _1834 = _1832.y;
              _1835 = _1832.z;
              _1836 = _1832.w;
              _1850 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
              _1851 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
              _1852 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
              _1860 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1830) + (int)(36)))];
              _1861 = _1860.x;
              _1862 = _1860.y;
              _1863 = _1860.z;
              _1870 = (int)(floor(((_1850 + _108) * _1836) + _1861));
              _1871 = (int)(floor(((_1851 + _109) * _1836) + _1862));
              _1872 = (int)(floor(((_1852 + _110) * _1836) + _1863));
              if (!and(and(and(((int)_1870 >= (int)((int)(_1833 + -63.0f))), ((int)_1870 < (int)((int)(_1833 + 63.0f)))), and(((int)_1871 >= (int)((int)(_1834 + -31.0f))), ((int)_1871 < (int)((int)(_1834 + 31.0f))))), and(((int)_1872 >= (int)((int)(_1835 + -63.0f))), ((int)_1872 < (int)((int)(_1835 + 63.0f)))))) {
                _1885 = (int)(_1830) + (int)(1);
                if ((uint)_1885 < (uint)8) {
                  _1830 = _1885;
                  continue;
                } else {
                  _1888 = -10000;
                }
              } else {
                _1888 = _1830;
              }
              break;
              break;
            }
            _1892 = 1.0f / ((float)((uint)((uint)(1) << (_1888 & 31))));
            _1893 = _1892 * _1647;
            _1894 = _1892 * _1648;
            _1896 = frac(_1892 * _1649);
            _1905 = ((((float)((uint)((uint)((uint)(_1888)) * (uint)(66)))) + 1.0f) + ((select((_1896 < 0.0f), 1.0f, 0.0f) + _1896) * 64.0f)) * 0.003787879f;
            _1906 = __3__36__0__1__g_indirectCacheVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1893, _1894, _1905), 0.0f);
            _1911 = __3__36__0__1__g_indirectCacheChromaVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1893, _1894, _1905), 0.0f);
            _1927 = (max(0.0f, ((sqrt(((_1906.y * _1906.y) + (_1906.z * _1906.z)) + (_1906.w * _1906.w)) * 1.0233277f) + (_1906.x * 0.88622755f))) * 1.3333309f) - (_1911.y * 0.5f);
            _1930 = _1927 - (_1911.x * 0.5f);
            _1936 = max(0.0f, (_1930 + _1911.x));
            _1937 = max(0.0f, (_1927 + _1911.y));
            _1938 = max(0.0f, _1930);
            _1939 = _1911.z;
          } else {
            _1936 = _1818;
            _1937 = _1819;
            _1938 = _1820;
            _1939 = _1797.z;
          }
        } else {
          _1936 = _1696;
          _1937 = _1697;
          _1938 = _1698;
          _1939 = _1675.z;
        }
      } else {
        _1936 = _1696;
        _1937 = _1697;
        _1938 = _1698;
        _1939 = _1675.z;
      }
      _1940 = max(0.01f, _1939);
      _1951 = ((_1936 / _1940) * 3.1415927f);
      _1952 = ((_1937 / _1940) * 3.1415927f);
      _1953 = ((_1938 / _1940) * 3.1415927f);
      _1954 = saturate((_396 + -64.0f) * 0.0078125f);  // [sem: expr_sat]
    } else {
      _1951 = 0.0f;
      _1952 = 0.0f;
      _1953 = 0.0f;
      _1954 = 1.0f;  // [sem: expr_sat]
    }
    _1956 = _precomputedAmbient0.x;
    _1957 = _precomputedAmbient0.y;
    _1958 = _precomputedAmbient0.z;
    _1959 = _precomputedAmbient0.w;
    _1961 = _precomputedAmbient1.x;
    _1962 = _precomputedAmbient1.y;
    _1963 = _precomputedAmbient1.z;
    _1964 = _precomputedAmbient1.w;
    _1966 = _precomputedAmbient2.x;
    _1967 = _precomputedAmbient2.y;
    _1968 = _precomputedAmbient2.z;
    _1969 = _precomputedAmbient2.w;
    _1971 = _precomputedAmbient3.x;
    _1972 = _precomputedAmbient3.y;
    _1973 = _precomputedAmbient3.z;
    _1974 = _precomputedAmbient3.w;
    _1976 = _precomputedAmbient4.x;
    _1977 = _precomputedAmbient4.y;
    _1978 = _precomputedAmbient4.z;
    _1979 = _precomputedAmbient4.w;
    _1981 = _precomputedAmbient5.x;
    _1982 = _precomputedAmbient5.y;
    _1983 = _precomputedAmbient5.z;
    _1984 = _precomputedAmbient5.w;
    _1986 = _precomputedAmbient6.x;
    _1987 = _precomputedAmbient6.y;
    _1988 = _precomputedAmbient6.z;
    _1992 = _246 * -1.0233277f;
    _1993 = _247 * 1.0233277f;
    _1994 = _245 * -1.0233277f;
    _1996 = (_245 * 0.8580852f) * _246;
    _1997 = _247 * -0.8580852f;
    _1998 = _1997 * _246;
    _2001 = ((_247 * _247) * 0.74312484f) + -0.24770829f;
    _2002 = _1997 * _245;
    _2003 = ((_245 * _245) - (_246 * _246)) * 0.4290426f;
    _2031 = _108 - (_549 + (_253 * (_634 - _549)));
    _2032 = _109 - (_550 + (_253 * (_635 - _550)));
    _2033 = _110 - (_551 + (_253 * (_636 - _551)));
    _2039 = sqrt(((_2032 * _2032) + (_2031 * _2031)) + (_2033 * _2033));
    if (_276 > 5000.0f) {
      _2057 = (((saturate(max((_276 + -5000.0f), 0.0f) * 0.001f) * 10.0f) * exp2(log2(frac(sin(dot(float2(_68, _70), float2(127.1f, 311.7f))) * 437.545f)) * 0.45454544f)) + _2039);
    } else {
      _2057 = _2039;
    }
    if (_252) {
      _2068 = ((saturate(_2057 * 10.0f) * ((_248 - _2057) + ((_2057 - _248) * ((float)((bool)(_153)))))) + _2057);
    } else {
      _2068 = _2057;
    }
    _2069 = _2068 * 2.0f;
    _2079 = -0.0f - max(1e-05f, ((_2069 * _683) / _2068));
    _2080 = -0.0f - max(1e-05f, ((_2069 * _684) / _2068));
    _2081 = -0.0f - max(1e-05f, ((_2069 * _685) / _2068));
    _2082 = _2068 * 1.442695f;
    _2096 = max(1e-05f, _2068) * -1.442695f;
    _2100 = exp2(_2096 * _683);
    _2101 = exp2(_2096 * _684);
    _2102 = exp2(_2096 * _685);
    _2112 = _1292 + _278;
    _2113 = _1293 + _279;
    _2114 = _1294 + _280;
    _2116 = rsqrt(dot(float3(_2112, _2113, _2114), float3(_2112, _2113, _2114)));  // [sem: invLength]
    _2117 = _2116 * _2112;
    _2118 = _2116 * _2113;
    _2119 = _2116 * _2114;
    _2120 = dot(float3(_245, _246, _247), float3(_1292, _1293, _1294));
    _2121 = saturate(_543);  // [sem: _543_sat]
    _2123 = saturate(dot(float3(_245, _246, _247), float3(_2117, _2118, _2119)));  // [sem: expr_sat]
    _2125 = dot(float3(_406, _407, _408), float3(_1292, _1293, _1294));
    _2127 = (_2125 * _2125) + 1.0f;
    _2128 = _2125 * 0.5f;
    _2141 = max(((_2127 / exp2(log2(1.0625f - _2128) * 1.5f)) * 0.054257367f), ((_2127 / exp2(log2(_2128 + 1.0625f) * 1.5f)) * 0.054257367f));
    _2144 = saturate(1.0f - saturate(dot(float3(_278, _279, _280), float3(_2117, _2118, _2119))));  // [sem: expr_sat]
    _2145 = _2144 * _2144;
    _2147 = (_2145 * _2145) * _2144;
    _2155 = (((dot(float3(_278, _279, _280), float3(_1292, _1293, _1294)) * 0.5f) + 0.5f) * _2068) + _2068;
    _2165 = -0.0f - max(1e-05f, ((_2155 * _683) / _2068));
    _2166 = -0.0f - max(1e-05f, ((_2155 * _684) / _2068));
    _2167 = -0.0f - max(1e-05f, ((_2155 * _685) / _2068));
    _2202 = 1.0f - ((_2123 * _2123) * 0.9999998f);
    _2215 = -0.0f - min(0.0f, (-0.0f - ((((_698 * 0.2572201f) * (((max(0.0f, ((dot(float4(_1996, _1998, _2001, _2002), float4(_1961, _1962, _1963, _1964)) + dot(float4(0.88622755f, _1992, _1993, _1994), float4(_1956, _1957, _1958, _1959))) + (_1986 * _2003))) - _1951) * _1954) + _1951)) * ((exp2(_2082 * _2079) + -1.0f) / _2079)) + (((_1569 * _698) * _2141) * ((exp2(_2082 * _2165) + -1.0f) / _2165)))));
    _2216 = -0.0f - min(0.0f, (-0.0f - ((((_699 * 0.2572201f) * (((max(0.0f, ((dot(float4(0.88622755f, _1992, _1993, _1994), float4(_1966, _1967, _1968, _1969)) + (_1987 * _2003)) + dot(float4(_1996, _1998, _2001, _2002), float4(_1971, _1972, _1973, _1974)))) - _1952) * _1954) + _1952)) * ((exp2(_2082 * _2080) + -1.0f) / _2080)) + (((_1571 * _699) * _2141) * ((exp2(_2082 * _2166) + -1.0f) / _2166)))));
    _2217 = -0.0f - min(0.0f, (-0.0f - ((((_700 * 0.2572201f) * (((max(0.0f, ((dot(float4(0.88622755f, _1992, _1993, _1994), float4(_1976, _1977, _1978, _1979)) + (_1988 * _2003)) + dot(float4(_1996, _1998, _2001, _2002), float4(_1981, _1982, _1983, _1984)))) - _1953) * _1954) + _1953)) * ((exp2(_2082 * _2081) + -1.0f) / _2081)) + (((_1573 * _700) * _2141) * ((exp2(_2082 * _2167) + -1.0f) / _2167)))));
    _2219 = -0.0f - (saturate(_2120) * max((((0.5f / ((((_2121 * 0.9996f) + 0.0004f) * _2120) + (((_2120 * 0.9996f) + 0.0004f) * _2121))) * (lerp(_2147, 1.0f, 0.04f))) * (5.0929575e-08f / (_2202 * _2202))), 0.0f));
    _2223 = min(0.0f, (_1569 * _2219));
    _2224 = min(0.0f, (_1571 * _2219));
    _2225 = min(0.0f, (_1573 * _2219));
    _2226 = -0.0f - _2223;
    _2227 = -0.0f - _2224;
    _2228 = -0.0f - _2225;
    if (_267) {
      _2230 = (_246 < 0.0f);
      _2234 = select(_2230, (-0.0f - _245), _245);
      _2235 = select(_2230, (-0.0f - _246), _246);
      _2236 = select(_2230, (-0.0f - _247), _247);
      _2237 = (_169 < 0.0f);
      _2241 = select(_2237, (-0.0f - _168), _168);
      _2242 = select(_2237, (-0.0f - _169), _169);
      _2243 = select(_2237, (-0.0f - _170), _170);
      _2244 = -0.0f - _1292;
      _2245 = -0.0f - _1293;
      _2246 = -0.0f - _1294;
      _2247 = dot(float3(_2244, _2245, _2246), float3(_2234, _2235, _2236));
      _2251 = 1.0f - ((1.0f - (_2247 * _2247)) * 0.5627814f);
      _2252 = (_2251 >= 0.0f);
      _2253 = _1292 * -0.7501876f;
      _2254 = _1293 * -0.7501876f;
      _2255 = _1294 * -0.7501876f;
      _2258 = (_2247 * 0.7501876f) + sqrt(_2251);
      _2265 = select(_2252, (_2253 - (_2258 * _2234)), 0.0f);
      _2266 = select(_2252, (_2254 - (_2258 * _2235)), 0.0f);
      _2267 = select(_2252, (_2255 - (_2258 * _2236)), 0.0f);
      _2270 = dot(float3(_2244, _2245, _2246), float3(_2241, _2242, _2243));
      _2274 = 1.0f - ((1.0f - (_2270 * _2270)) * 0.5627814f);
      _2275 = (_2274 >= 0.0f);
      _2278 = (_2270 * 0.7501876f) + sqrt(_2274);
      _2285 = select(_2275, (_2253 - (_2278 * _2241)), 0.0f);
      _2286 = select(_2275, (_2254 - (_2278 * _2242)), 0.0f);
      _2287 = select(_2275, (_2255 - (_2278 * _2243)), 0.0f);
      _2290 = -0.0f - rsqrt(dot(float3(_2265, _2266, _2267), float3(_2265, _2266, _2267)));
      _2291 = _2265 * _2290;
      _2292 = _2266 * _2290;
      _2293 = _2267 * _2290;
      _2294 = -0.0f - rsqrt(dot(float3(_2285, _2286, _2287), float3(_2285, _2286, _2287)));
      _2295 = _2285 * _2294;
      _2296 = _2286 * _2294;
      _2297 = _2287 * _2294;
      _2300 = (_2296 * _1294) - (_2297 * _1293);
      _2303 = (_2297 * _1292) - (_2295 * _1294);
      _2306 = (_2295 * _1293) - (_2296 * _1292);
      _2309 = min(max(dot(float3(_2295, _2296, _2297), float3(_1292, _1293, _1294)), -0.999f), 1.0f);
      _2319 = dot(float3(_2300, _2303, _2306), float3(_2291, _2292, _2293));
      _2323 = _2309 + 1.0f;
      _2329 = ((((_2300 * _2319) / _2323) + (_2309 * _2291)) - (_2306 * _2292)) + (_2303 * _2293);
      _2332 = ((((_2303 * _2319) / _2323) + (_2309 * _2292)) - (_2300 * _2293)) + (_2306 * _2291);
      _2335 = (((_2309 * _2293) - (_2303 * _2291)) + (_2300 * _2292)) + ((_2306 * _2319) / _2323);
      _2337 = rsqrt(dot(float3(_2329, _2332, _2335), float3(_2329, _2332, _2335)));  // [sem: invLength]
      _2342 = saturate(dot(float3(_406, _407, _408), float3((_2329 * _2337), (_2332 * _2337), (_2335 * _2337))));  // [sem: expr_sat]
      _2345 = saturate((_1293 + -0.02f) * 7.692307f);  // [sem: expr_sat]
      _2352 = saturate((_2342 + -0.992f) * 133.33347f);  // [sem: expr_sat]
      _2357 = saturate((_2342 + -0.9f) * 10.869564f);  // [sem: expr_sat]
      _2362 = saturate((_2342 + -0.82f) * 6.249999f);  // [sem: expr_sat]
      _2376 = ((_2345 * _2345) * (3.0f - (_2345 * 2.0f))) * (((((_2357 * _2357) * 0.012f) * (3.0f - (_2357 * 2.0f))) + (((_2352 * _2352) * 0.075f) * (3.0f - (_2352 * 2.0f)))) + (((_2362 * _2362) * 0.025f) * (3.0f - (_2362 * 2.0f))));
      _2381 = (_2376 * _1569);
      _2382 = (_2376 * _1571);
      _2383 = (_2376 * _1573);
    } else {
      _2381 = 0.0f;
      _2382 = 0.0f;
      _2383 = 0.0f;
    }
    _2384 = _2223 * -20.0f;
    _2385 = _2224 * -20.0f;
    _2386 = _2225 * -20.0f;
    _2387 = select(_251, _2384, _2226);
    _2388 = select(_251, _2385, _2227);
    _2389 = select(_251, _2386, _2228);
    if (_251) {
      _2392 = _tiledRadianceCacheParams.x;
      _2396 = (int)(_342 * TEXCOORD.x);
      _2397 = (int)(_343 * TEXCOORD.y);
      _2400 = asint(__3__37__0__0__g_structureCounterBuffer.Load(4));
      _2407 = _exposure2.x;
      _2409 = ((int)((uint)(_2392))) & 31;
      _2413 = __3__36__0__0__g_manyLightsHitData.Load(int3(((int)(_2396) >> _2409), ((int)(_2397) >> _2409), 0));  // [sem: _3__36__0__0__g_manyLightsHitData_load]
      _2420 = select((((int)(_2413.x) | (int)(_2413.y)) != 0), (((uint)((uint)(_2413.x)) >> 16) & 32767), 32767);
      if (and((_2420 != 32767), ((uint)_2420 < (uint)_2400))) {
        _2428 = (uint)((uint)(_742)) + (uint)(34);
        _2430 = (uint)((uint)(_2428)) >> 5;
        _2440 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_2430)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_2396)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_2430)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_2397)))) & 127), (_2428 & 31), 0));
        _2443 = __3__37__0__0__g_manyLightsDataBuffer[_2420]._position.x;
        _2444 = __3__37__0__0__g_manyLightsDataBuffer[_2420]._position.y;
        _2445 = __3__37__0__0__g_manyLightsDataBuffer[_2420]._position.z;
        _2446 = __3__37__0__0__g_manyLightsDataBuffer[_2420]._position.w;
        _2448 = __3__37__0__0__g_manyLightsDataBuffer[_2420]._color.x;
        _2449 = __3__37__0__0__g_manyLightsDataBuffer[_2420]._color.y;
        _2450 = __3__37__0__0__g_manyLightsDataBuffer[_2420]._color.z;
        _2451 = __3__37__0__0__g_manyLightsDataBuffer[_2420]._color.w;
        _2453 = __3__37__0__0__g_manyLightsDataBuffer[_2420]._up.x;
        _2454 = __3__37__0__0__g_manyLightsDataBuffer[_2420]._up.y;
        _2456 = __3__37__0__0__g_manyLightsDataBuffer[_2420]._look.x;
        _2457 = __3__37__0__0__g_manyLightsDataBuffer[_2420]._look.y;
        if (_2446 < 0.0f) {
          _2464 = (_2440.x * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_FASTNoise3D_load_derived]
          _2465 = (_2440.y * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_FASTNoise3D_load_derived]
          if (!(_2446 >= 0.0f)) {
            _2471 = f16tof32(((uint)(_2453 & 65535)));
            _2472 = f16tof32(((uint)((uint)((uint)(_2453)) >> 16)));
            _2473 = f16tof32(((uint)(_2454 & 65535)));
            _2475 = rsqrt(dot(float3(_2471, _2472, _2473), float3(_2471, _2472, _2473)));  // [sem: invLength]
            _2476 = _2475 * _2471;
            _2477 = _2475 * _2472;
            _2478 = _2475 * _2473;
            _2482 = f16tof32(((uint)(_2456 & 65535)));
            _2483 = f16tof32(((uint)((uint)((uint)(_2456)) >> 16)));
            _2484 = f16tof32(((uint)(_2457 & 65535)));
            _2486 = rsqrt(dot(float3(_2482, _2483, _2484), float3(_2482, _2483, _2484)));  // [sem: invLength]
            _2487 = _2486 * _2482;
            _2488 = _2486 * _2483;
            _2489 = _2486 * _2484;
            _2492 = (_2488 * _2478) - (_2489 * _2477);
            _2495 = (_2489 * _2476) - (_2487 * _2478);
            _2498 = (_2487 * _2477) - (_2488 * _2476);
            if (!(_2451 > 99999.0f)) {
              _2505 = abs(_2451);
            } else {
              _2505 = 0.0f;
            }
            _2506 = abs(_2446);
            if (_2446 < -200.0f) {
              _2525 = _2464;
              _2526 = _2465;
              _2527 = 0.0f;
              _2528 = max(0.0f, (_2506 + -200.0f));
            } else {
              if (_2446 < -100.0f) {
                _2525 = (sqrt(1.0f - (_2465 * (_2440.y + -0.5f))) * _2464);
                _2526 = (sqrt(1.0f - (_2464 * (_2440.x + -0.5f))) * _2465);
                _2527 = _2505;
                _2528 = _2505;
              } else {
                _2525 = _2464;
                _2526 = _2465;
                _2527 = _2505;
                _2528 = _2506;
              }
            }
            _2530 = _2527 * (_2525 * rsqrt(dot(float3(_2492, _2495, _2498), float3(_2492, _2495, _2498))));
            _2534 = _2528 * _2526;
            _2542 = ((_2534 * _2476) + (_2530 * _2492));
            _2543 = ((_2534 * _2477) + (_2530 * _2495));
            _2544 = ((_2534 * _2478) + (_2530 * _2498));
          } else {
            _2542 = 0.0f;
            _2543 = 0.0f;
            _2544 = 0.0f;
          }
          _2549 = (_2542 + _2443);
          _2550 = (_2543 + _2444);
          _2551 = (_2544 + _2445);
        } else {
          _2549 = _2443;
          _2550 = _2444;
          _2551 = _2445;
        }
        _2552 = _2549 - _706;
        _2553 = _2550 - _707;
        _2554 = _2551 - _708;
        _2560 = sqrt(((_2553 * _2553) + (_2552 * _2552)) + (_2554 * _2554));
        _2561 = 1.0f / _2560;
        _2562 = _2561 * _2552;
        _2563 = _2561 * _2553;
        _2564 = _2561 * _2554;
        _2565 = (_2451 > 99999.0f);
        if (!_2565) {
          _2569 = _cavityParams.w;
          _2584 = min(min(512.0f, ((_2569 * 192.0f) + 128.0f)), ((((min(0.6f, ((_2569 * 0.2f) + 0.2f)) * 0.25f) / max(1e-06f, (_2407 * 8.0f))) * dot(float3(_2448, _2449, _2450), float3(0.212671f, 0.71516f, 0.072169f))) + 8.0f));
        } else {
          _2584 = _2451;
        }
        _2585 = abs(_2451);
        _2586 = _2560 * _2560;
        _2591 = select((_2585 > 99999.0f), 1.0f, (1.0f / max((_2585 * _2585), _2586)));
        _2595 = _2562 - _278;
        _2596 = _2563 - _279;
        _2597 = _2564 - _280;
        _2599 = rsqrt(dot(float3(_2595, _2596, _2597), float3(_2595, _2596, _2597)));  // [sem: invLength]
        _2600 = _2599 * _2595;
        _2601 = _2599 * _2596;
        _2602 = _2599 * _2597;
        _2603 = dot(float3(_168, _169, _170), float3(_2562, _2563, _2564));
        _2605 = saturate(dot(float3(_168, _169, _170), float3(_406, _407, _408)));  // [sem: expr_sat]
        _2607 = saturate(dot(float3(_168, _169, _170), float3(_2600, _2601, _2602)));  // [sem: expr_sat]
        if (!(_2603 <= 0.0f)) {
          _2612 = saturate(1.0f - dot(float3(_406, _407, _408), float3(_2600, _2601, _2602)));  // [sem: expr_sat]
          _2613 = _2612 * _2612;
          _2615 = (_2613 * _2613) * _2612;
          _2630 = 1.0f - ((_2607 * _2607) * 0.99f);
          _2638 = (max((((0.003183099f / (_2630 * _2630)) * (0.5f / ((((_2605 * 0.99f) + 0.010000001f) * _2603) + (_2605 * ((_2603 * 0.99f) + 0.010000001f))))) * (lerp(_2615, 1.0f, 0.04f))), 0.0f) * saturate(_2603));
        } else {
          _2638 = 0.0f;
        }
        bool __defer_2637_2647 = false;
        if ((_2565) || (and((_2560 < _2584), (dot(float3(((_2591 * _2448) * _2638), ((_2591 * _2449) * _2638), ((_2591 * _2450) * _2638)), float3(0.212671f, 0.71516f, 0.072169f)) > (_2407 * ((saturate(dot(float3(_702, _703, _705), float3(_706, _707, _708)) * 0.03125f) * 0.99f) + 0.01f)))))) {
          __defer_2637_2647 = true;
        } else {
          _2909 = _2387;
          _2910 = _2388;
          _2911 = _2389;
        }
        if (__defer_2637_2647) {
          _2650 = select(_2565, 0.0f, _2585);
          _2657 = select(_2565, 1.0f, saturate(select(_2565, 1.0f, (1.0f / max((_2451 * _2451), _2586))))) * ((float)((bool)((((float)((uint)((uint)(_2413.x & 65535)))) * 0.01560998f) >= 1000.0f)));
          _2658 = _2657 * _2448;
          _2659 = _2657 * _2449;
          _2660 = _2657 * _2450;
          _2665 = f16tof32(((uint)(_2453 & 65535)));
          _2666 = f16tof32(((uint)((uint)((uint)(_2453)) >> 16)));
          _2667 = f16tof32(((uint)(_2454 & 65535)));
          _2668 = f16tof32(((uint)((uint)((uint)(_2454)) >> 16)));
          _2670 = rsqrt(dot(float3(_2665, _2666, _2667), float3(_2665, _2666, _2667)));  // [sem: invLength]
          _2671 = _2670 * _2665;
          _2672 = _2670 * _2666;
          _2673 = _2670 * _2667;
          _2677 = f16tof32(((uint)(_2456 & 65535)));
          _2678 = f16tof32(((uint)((uint)((uint)(_2456)) >> 16)));
          _2679 = f16tof32(((uint)(_2457 & 65535)));
          _2681 = rsqrt(dot(float3(_2677, _2678, _2679), float3(_2677, _2678, _2679)));  // [sem: invLength]
          _2682 = _2681 * _2677;
          _2683 = _2681 * _2678;
          _2684 = _2681 * _2679;
          _2687 = (_2683 * _2673) - (_2684 * _2672);
          _2690 = (_2684 * _2671) - (_2682 * _2673);
          _2693 = (_2682 * _2672) - (_2683 * _2671);
          _2695 = rsqrt(dot(float3(_2687, _2690, _2693), float3(_2687, _2690, _2693)));  // [sem: invLength]
          _2696 = _2687 * _2695;
          _2697 = _2690 * _2695;
          _2698 = _2693 * _2695;
          if (!(!(_2668 >= 0.0f))) {
            _2705 = mad(_2564, _2673, mad(_2563, _2672, (_2671 * _2562)));
            _2708 = mad(_2564, _2684, mad(_2563, _2683, (_2682 * _2562)));
            _2716 = atan((-0.0f - _2708) / (-0.0f - _2705));
            _2719 = (_2705 > -0.0f);
            _2720 = (_2705 == -0.0f);
            _2721 = (_2708 <= -0.0f);
            _2722 = (_2708 > -0.0f);
            _2738 = __3__36__0__0__g_lightProfile.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((asin(dot(float3(_2562, _2563, _2564), float3(_2682, _2683, _2684))) * 0.31830987f) + 0.5f), ((abs(f16tof32(((uint)((uint)((uint)(_2457)) >> 16)))) * saturate(abs(select(and(_2720, _2721), 0.5f, select(and(_2720, _2722), -0.5f, (select(and(_2719, _2722), (_2716 + -3.1415927f), select(and(_2719, _2721), (_2716 + 3.1415927f), _2716)) * 0.31830987f)))))) + _2668)), 0.0f);
            _2744 = (_2738.x * _2658);
            _2745 = (_2738.x * _2659);
            _2746 = (_2738.x * _2660);
          } else {
            _2744 = _2658;
            _2745 = _2659;
            _2746 = _2660;
          }
          _2747 = _2562 * _2560;
          _2748 = _2563 * _2560;
          _2749 = _2564 * _2560;
          _2750 = _409 * 2.0f;
          _2754 = _406 - (_2750 * _245);
          _2755 = _407 - (_2750 * _246);
          _2756 = _408 - (_2750 * _247);
          _2757 = dot(float3(_2682, _2683, _2684), float3(_2747, _2748, _2749));
          _2759 = (float)((bool)(_2757 < -0.0f));
          _2764 = max(1e-09f, dot(float3(_2682, _2683, _2684), float3(_2754, _2755, _2756)));
          _2768 = ((_2757 * _2754) / _2764) - _2747;
          _2769 = ((_2757 * _2755) / _2764) - _2748;
          _2770 = ((_2757 * _2756) / _2764) - _2749;
          if (_2446 < -200.0f) {
            _2774 = max(0.0f, (-200.0f - _2446));
            _2778 = min(max(dot(float3(_2671, _2672, _2673), float3(_2768, _2769, _2770)), (-0.0f - _2774)), _2774);
            _2851 = 1.0f;
            _2852 = ((_2778 * _2671) + _2747);
            _2853 = ((_2778 * _2672) + _2748);
            _2854 = ((_2778 * _2673) + _2749);
          } else {
            if (_2446 < -100.0f) {
              _2793 = sqrt(((_2769 * _2769) + (_2768 * _2768)) + (_2770 * _2770));
              _2797 = min(_2650, _2793);
              _2851 = _2759;
              _2852 = ((_2797 * (_2768 / _2793)) + _2747);
              _2853 = ((_2797 * (_2769 / _2793)) + _2748);
              _2854 = ((_2797 * (_2770 / _2793)) + _2749);
            } else {
              if (_2446 < -0.0f) {
                _2807 = abs(_2446);
                _2811 = min(max(dot(float3(_2696, _2697, _2698), float3(_2768, _2769, _2770)), (-0.0f - _2650)), _2650);
                _2821 = min(max(dot(float3(_2671, _2672, _2673), float3(_2768, _2769, _2770)), (-0.0f - _2807)), _2807);
                _2851 = _2759;
                _2852 = (((_2811 * _2696) + _2747) + (_2821 * _2671));
                _2853 = (((_2811 * _2697) + _2748) + (_2821 * _2672));
                _2854 = (((_2811 * _2698) + _2749) + (_2821 * _2673));
              } else {
                _2829 = dot(float3(_2747, _2748, _2749), float3(_2754, _2755, _2756));
                _2833 = (_2829 * _2754) - _2747;
                _2834 = (_2829 * _2755) - _2748;
                _2835 = (_2829 * _2756) - _2749;
                _2843 = saturate(_2650 / sqrt(((_2833 * _2833) + (_2834 * _2834)) + (_2835 * _2835)));  // [sem: expr_sat]
                _2851 = 1.0f;
                _2852 = ((_2843 * _2833) + _2747);
                _2853 = ((_2843 * _2834) + _2748);
                _2854 = ((_2843 * _2835) + _2749);
              }
            }
          }
          _2856 = rsqrt(dot(float3(_2852, _2853, _2854), float3(_2852, _2853, _2854)));  // [sem: invLength]
          _2857 = _2856 * _2852;
          _2858 = _2856 * _2853;
          _2859 = _2856 * _2854;
          _2860 = _2857 - _278;
          _2861 = _2858 - _279;
          _2862 = _2859 - _280;
          _2864 = rsqrt(dot(float3(_2860, _2861, _2862), float3(_2860, _2861, _2862)));  // [sem: invLength]
          _2865 = _2860 * _2864;
          _2866 = _2861 * _2864;
          _2867 = _2862 * _2864;
          _2869 = dot(float3(_245, _246, _247), float3(_2857, _2858, _2859)) * _2851;
          _2871 = saturate(dot(float3(_245, _246, _247), float3(_406, _407, _408)));  // [sem: expr_sat]
          _2873 = saturate(dot(float3(_245, _246, _247), float3(_2865, _2866, _2867)));  // [sem: expr_sat]
          _2877 = saturate(1.0f - saturate(dot(float3(_406, _407, _408), float3(_2865, _2866, _2867))));  // [sem: expr_sat]
          _2878 = _2877 * _2877;
          _2880 = (_2878 * _2878) * _2877;
          _2894 = 1.0f - ((_2873 * _2873) * 0.9999998f);
          _2901 = saturate(_2869) * max((((5.0929575e-08f / (_2894 * _2894)) * (0.5f / ((((_2871 * 0.9996f) + 0.0004f) * _2869) + (((_2869 * 0.9996f) + 0.0004f) * _2871)))) * (lerp(_2880, 1.0f, 0.04f))), 0.0f);
          _2909 = ((_2901 * _2744) + _2387);
          _2910 = ((_2901 * _2745) + _2388);
          _2911 = ((_2901 * _2746) + _2389);
        }
        _2922 = (-0.0f - min(0.0f, (-0.0f - _2909)));
        _2923 = (-0.0f - min(0.0f, (-0.0f - _2910)));
        _2924 = (-0.0f - min(0.0f, (-0.0f - _2911)));
      } else {
        _2922 = _2384;
        _2923 = _2385;
        _2924 = _2386;
      }
    } else {
      _2922 = _2226;
      _2923 = _2227;
      _2924 = _2228;
    }
    _2930 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticPointMirror, float2(_631, _632), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
    _2939 = sqrt(((_635 * _635) + (_634 * _634)) + (_636 * _636));
    _2941 = _volumeSize.z;
    _2943 = max(0.0f, (_2941 + -48.0f));
    _2944 = max(0.0f, _2939);
    if (!(_2944 <= 128.0f)) {
      if (!(_2943 <= 0.0f)) {
        _2965 = ((log2((((_2944 + -128.0f) * 0.0078125f) * (exp2(_2943 * 0.056583475f) + -1.0f)) + 1.0f) * 17.673004f) + 48.0f);
      } else {
        _2965 = 48.0f;
      }
    } else {
      _2965 = (log2((_2944 * 0.04351966f) + 1.0f) * 17.673004f);
    }
    _2966 = max(0.0f, _276);
    if (!(_2966 <= 128.0f)) {
      if (!(_2943 <= 0.0f)) {
        _2987 = ((log2((((_2966 + -128.0f) * 0.0078125f) * (exp2(_2943 * 0.056583475f) + -1.0f)) + 1.0f) * 17.673004f) + 48.0f);
      } else {
        _2987 = 48.0f;
      }
    } else {
      _2987 = (log2((_2966 * 0.04351966f) + 1.0f) * 17.673004f);
    }
    _2989 = _2987 / _2941;
    _2990 = _volumeSize.x;
    _2991 = _volumeSize.y;
    _3006 = min((1.0f - ((((float)((bool)((_342 - (_2990 * 4.0f)) > 0.0f))) + 0.5f) / _2990)), _631);
    _3007 = min((1.0f - ((((float)((bool)((_343 - (_2991 * 4.0f)) > 0.0f))) + 0.5f) / _2991)), _632);
    _3009 = __3__36__0__0__g_texFroxel.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_3006, _3007, (_2965 / _2941)), 0.0f);
    _3014 = __3__36__0__0__g_texFroxel.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_3006, _3007, _2989), 0.0f);
    _3020 = 1.0f / max(0.01f, _3014.w);  // [sem: _3__36__0__0__g_texFroxel_sampleLod_derived]
    _3024 = max(0.0f, (_3009.x - _3014.x));
    _3025 = max(0.0f, (_3009.y - _3014.y));
    _3026 = max(0.0f, (_3009.z - _3014.z));
    _3027 = _3020 * _3009.w;
    bool __defer_2986_3046 = false;
    if (_153) {
      _3047 = false;
      _3048 = _3027;
      _3049 = 0.0f;
      _3050 = 0.0f;
      _3051 = 0.0f;
      __defer_2986_3046 = true;
    } else {
      if (!(_127 == 29)) {
        if (!_581) {
          _3036 = (_3024 * _3020);
          _3037 = (_3025 * _3020);
          _3038 = (_3026 * _3020);
        } else {
          _3036 = 0.0f;
          _3037 = 0.0f;
          _3038 = 0.0f;
        }
        _3041 = or((_633 < 1e-07f), (_633 == 1.0f));
        _3047 = true;
        _3048 = select(_3041, 1.0f, _3027);
        _3049 = select(_3041, 0.0f, _3036);
        _3050 = select(_3041, 0.0f, _3037);
        _3051 = select(_3041, 0.0f, _3038);
        __defer_2986_3046 = true;
      } else {
        _3209 = 0.0f;
        _3210 = 0.0f;
        _3211 = 0.0f;
        _3212 = _3027;
        _3213 = false;
        _3214 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _3215 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _3216 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _3217 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        _3218 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        _3219 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
      }
    }
    if (__defer_2986_3046) {
      if (_581) {
        if (and((!(_633 == 1.0f)), (!or((_633 < 1e-07f), or((!(_276 <= 128.0f)), (!(_2939 > 128.0f))))))) {
          _3066 = (int)(saturate(_631) * _342);
          _3067 = (int)(saturate(_632) * _343);
          _3069 = _395 / max(1e-07f, _633);
          _3070 = 2.0f / _342;
          _3071 = 2.0f / _343;
          _3076 = (int)((int)((int)(_3066) % (int)(2)) << 1) + (int)(-1);
          _3079 = _3069;
          _3080 = _3069;
          _3081 = _3069;
          _3082 = 0;
          _3083 = 0;
          _3084 = 0;
          while(true) {
            _3085 = (int)(_3084) * (int)((int)((int)((int)(_3067) % (int)(2)) << 1) + (int)(-1));
            _3088 = (((float)((int)(_3085))) * _3071) + _632;
            _3094 = _nearFarProj.x;
            _3096 = _3094 / max(1e-07f, ((__3__36__0__0__g_depthHalf.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_631, _3088), 0.0f)).x));
            _3100 = abs(_3096 - _3069);
            _3101 = (_3100 < _3081);
            _3102 = select(_3101, _3100, _3081);
            _3110 = _3094 / max(1e-07f, ((__3__36__0__0__g_depthHalf.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(((((float)((int)(_3076))) * _3070) + _631), _3088), 0.0f)).x));
            _3111 = min(min(_3079, _3096), _3110);
            _3112 = max(max(_3080, _3096), _3110);
            _3114 = abs(_3110 - _3069);
            _3115 = (_3114 < _3102);
            _3117 = select(_3115, _3076, select(_3101, 0, _3082));
            _3119 = select(or(_3115, _3101), _3085, _3083);
            _3120 = (int)(_3084) + (int)(1);
            if (!(_3120 == 2)) {
              _3079 = _3111;
              _3080 = _3112;
              _3081 = select(_3115, _3114, _3102);
              _3082 = _3117;
              _3083 = _3119;
              _3084 = _3120;
              continue;
            }
            break;
            break;
          }
          if (((_3112 - _3111) / _3112) > ((max(0.0f, (_3111 + -20000.0f)) * 0.0001f) + 0.1f)) {
            _3174 = ((float)((int)(_3117)));
            _3175 = ((float)((int)(_3119)));
          } else {
            _3142 = (uint)((((float)((uint)((uint)(_3066)))) + ((float)((uint)((uint)(((int)((uint)((uint)(_742)) * (uint)(11))) & 1023))))) + (((float)((uint)((uint)(_3067)))) * _342));
            _3143 = (uint)((uint)(_3142)) >> 1;
            _3145 = (uint)((uint)(_3142)) >> 3;
            _3157 = (float)((uint)((uint)(_3142)));
            _3160 = 0.33676624f / sqrt(_3157 + -0.3f);
            _3165 = (_3160 + (_3157 * 0.7548776f)) * ((((float)((uint)((uint)(((int)((uint)((uint)(_3143)) * (uint)(-1029531031))) ^ _3145)))) * 2.3283064e-10f) + -0.5f);
            _3166 = (_3160 + (_3157 * 0.56984025f)) * ((((float)((uint)((uint)(((int)((uint)((uint)(((int)((uint)((uint)(_3143)) * (uint)(1103515245))) ^ 1)) * (uint)(1103515245))) ^ _3145)))) * 2.3283064e-10f) + -0.5f);
            _3174 = ((-0.5f - floor(_3165)) + _3165);
            _3175 = ((-0.5f - floor(_3166)) + _3166);
          }
          _3178 = (_3174 * _3070) + _631;
          _3179 = (_3175 * _3071) + _632;
          _3181 = __3__36__0__0__g_texSkyInscatter.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_3178, _3179), 0.0f);
          _3186 = __3__36__0__0__g_texSkyExtinction.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_3178, _3179), 0.0f);
          _3209 = _3049;
          _3210 = _3050;
          _3211 = _3051;
          _3212 = _3048;
          _3213 = _3047;
          _3214 = (-0.0f - min(0.0f, (-0.0f - _3181.x)));  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _3215 = (-0.0f - min(0.0f, (-0.0f - _3181.y)));  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _3216 = (-0.0f - min(0.0f, (-0.0f - _3181.z)));  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _3217 = (-0.0f - min(0.0f, (-0.0f - _3186.x)));  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
          _3218 = (-0.0f - min(0.0f, (-0.0f - _3186.y)));  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
          _3219 = (-0.0f - min(0.0f, (-0.0f - _3186.z)));  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        } else {
          _3209 = _3049;
          _3210 = _3050;
          _3211 = _3051;
          _3212 = _3048;
          _3213 = _3047;
          _3214 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _3215 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _3216 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _3217 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
          _3218 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
          _3219 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        }
      } else {
        _3209 = _3049;
        _3210 = _3050;
        _3211 = _3051;
        _3212 = _3048;
        _3213 = _3047;
        _3214 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _3215 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _3216 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _3217 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        _3218 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        _3219 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
      }
    }
    if (_153) {
      _3223 = saturate((_2989 + -0.75f) * 4.0f);  // [sem: expr_sat]
      _3234 = ((_3223 * (_2215 - _3024)) + _3024);
      _3235 = ((_3223 * (_2216 - _3025)) + _3025);
      _3236 = ((_3223 * (_2217 - _3026)) + _3026);
    } else {
      _3234 = _2215;
      _3235 = _2216;
      _3236 = _2217;
    }
    // RenoDX: >>> [Patch: RefractionNightInscatterAttenuation] [Version: 2.06.00]
    // Description: _3234/_3235/_3236 are the in-scattering (aerial perspective and fog) that this pass
    //              adds between the camera and refracting surfaces such as water, ice and glass.
    //              They are computed here from the atmosphere constants and the fog volume, so the
    //              sky pass darkening never reaches them and the water would glow brighter than the
    //              night sky above it. This block applies the sky's own curve (NightSkyAttenuation):
    //              10% while the sun is below about +5 degrees, rising to full brightness by +10
    //              degrees. With Darker Nights/Dawn/Dusk off the curve returns 1.
    {
      float _nightSkyAtten = NightSkyAttenuation(_sunDirection.y);
      _3234 *= _nightSkyAtten;
      _3235 *= _nightSkyAtten;
      _3236 *= _nightSkyAtten;
    }
    // RenoDX: <<< [Patch: RefractionNightInscatterAttenuation]
    _3250 = (int)((_631 * _342) + 0.5f);
    _3251 = (int)((_632 * _343) + 0.5f);
    [branch]
    if (_581) {
      _3258 = __3__36__0__0__g_sceneNormal.Load(int3(_3250, _3251, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      if (!((_3258.x & 1073741824) == 0)) {
        _3291 = exp2((saturate(_119.w) * 20.0f) + -8.0f) + -0.00390625f;  // [sem: _3__36__0__0__g_character_load_derived]
        _3292 = _3291 * select((_119.x < 0.04045f), (_119.x * 0.07739938f), exp2(log2((_119.x + 0.055f) * 0.94786733f) * 2.4f));
        _3293 = _3291 * select((_119.y < 0.04045f), (_119.y * 0.07739938f), exp2(log2((_119.y + 0.055f) * 0.94786733f) * 2.4f));
        _3294 = _3291 * select((_119.z < 0.04045f), (_119.z * 0.07739938f), exp2(log2((_119.z + 0.055f) * 0.94786733f) * 2.4f));
        _3307 = ((_3292 * 0.61312f) + (_3293 * 0.33951f)) + (_3294 * 0.04737f);
        _3308 = ((_3292 * 0.0702f) + (_3293 * 0.91636f)) + (_3294 * 0.01345f);
        _3309 = ((_3292 * 0.02062f) + (_3293 * 0.10958f)) + (_3294 * 0.8698f);
        _3310 = dot(float3(_3307, _3308, _3309), float3(0.212671f, 0.71516f, 0.072169f));
        _3313 = max(_3310, 1.0f) / max(_3310, 0.1f);
        _3318 = (_3307 * _3313);
        _3319 = (_3308 * _3313);
        _3320 = (_3309 * _3313);
      } else {
        _3318 = 0.0f;
        _3319 = 0.0f;
        _3320 = 0.0f;
      }
      _3322 = _nearFarProj.x;
      _3324 = _3322 / max(1e-07f, _633);
      _3325 = __3__36__0__0__g_baseColor.Load(int3(_3250, _3251, 0));  // [sem: _3__36__0__0__g_baseColor_load]
      _3332 = ((float)((uint)((uint)(((uint)((uint)(_3325.x)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _3335 = ((float)((uint)((uint)(_3325.x & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _3339 = ((float)((uint)((uint)(((uint)((uint)(_3325.y)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _3342 = ((float)((uint)((uint)(_3325.y & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _3346 = ((float)((uint)((uint)(((uint)((uint)(_3325.z)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _3350 = saturate(_3332 * _3332);  // [sem: expr_sat]
      _3351 = saturate(_3335 * _3335);  // [sem: expr_sat]
      _3352 = saturate(_3339 * _3339);  // [sem: expr_sat]
      _3368 = saturate(((_3351 * 0.33951f) + (_3350 * 0.61312f)) + (_3352 * 0.04737f));  // [sem: expr_sat]
      _3369 = saturate(((_3351 * 0.91636f) + (_3350 * 0.0702f)) + (_3352 * 0.01345f));  // [sem: expr_sat]
      _3370 = saturate(((_3351 * 0.10958f) + (_3350 * 0.02062f)) + (_3352 * 0.8698f));  // [sem: expr_sat]
      _3373 = and((_599 != 0), (_600 != 0));
      if (_3373) {
        _3389 = min(1.0f, ((((float)((uint)((uint)(_599 & 1023)))) * 0.0019569471f) + -1.0f));
        _3390 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_599)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));
        _3391 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_599)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));
        _3393 = rsqrt(dot(float3(_3389, _3390, _3391), float3(_3389, _3390, _3391)));  // [sem: invLength]
        _3399 = ((float)((uint)((uint)(_600 & 16777215)))) * 5.960465e-08f;
        _3400 = max(1e-07f, _3399);
        _3401 = _3322 / _3400;
        _3409 = mad(_369, _3400, _388) + _374;
        _3416 = exp2(max(0.0f, ((_395 / max(1e-07f, (((float)((uint)((uint)(_574.x & 16777215)))) * 5.960465e-08f))) - _3401)) * -0.14426951f);
        _3448 = 0.0f;
        _3449 = _3399;
        _3450 = ((mad(_366, _3400, _376) + _371) / _3409);
        _3451 = ((mad(_367, _3400, _380) + _372) / _3409);
        _3452 = ((mad(_368, _3400, _384) + _373) / _3409);
        _3453 = (_3416 * _2930.x);
        _3454 = (_3416 * _2930.y);
        _3455 = (_3416 * _2930.z);
        _3456 = _3401;
        _3457 = (_3393 * _3389);
        _3458 = (_3393 * _3390);
        _3459 = (_3393 * _3391);
      } else {
        if (and((!(_633 < 1e-07f)), (!(_633 == 1.0f)))) {
          _3439 = min(1.0f, ((((float)((uint)((uint)(_3258.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
          _3440 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3258.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));
          _3441 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3258.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));
          _3443 = rsqrt(dot(float3(_3439, _3440, _3441), float3(_3439, _3440, _3441)));  // [sem: invLength]
          _3448 = _3346;
          _3449 = _633;
          _3450 = _634;
          _3451 = _635;
          _3452 = _636;
          _3453 = _2930.x;
          _3454 = _2930.y;
          _3455 = _2930.z;
          _3456 = _3324;
          _3457 = (_3443 * _3439);
          _3458 = (_3443 * _3440);
          _3459 = (_3443 * _3441);
        } else {
          _3448 = _3346;
          _3449 = _633;
          _3450 = _634;
          _3451 = _635;
          _3452 = _636;
          _3453 = _2930.x;
          _3454 = _2930.y;
          _3455 = _2930.z;
          _3456 = _3324;
          _3457 = 0.0f;
          _3458 = 0.0f;
          _3459 = 0.0f;
        }
      }
      if (and((!(_3449 < 1e-07f)), (!(_3449 == 1.0f)))) {
        if (_877) {
          _3474 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_875)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_875)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_875)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_867))));
        } else {
          _3474 = _867;
        }
        _3479 = (uint)(((float)((uint)((uint)(((int)((uint)((uint)(_3474)) * (uint)(-1964877855))) & 16777215)))) * 3.8141013e-06f);
        _3480 = (float)((uint)((uint)(_742)));
        _3491 = (frac(((_3480 * 92.0f) + _745) * 0.0078125f) * 128.0f) + -64.34062f;
        _3492 = (frac(((_3480 * 71.0f) + _743) * 0.0078125f) * 128.0f) + -72.46562f;
        _3497 = frac(dot(float3((_3491 * _3491), (_3492 * _3492), (_3492 * _3491)), float3(20.390625f, 60.703125f, 2.4281209f)));
        _3513 = _3448 * _3448;
        _3514 = _3513 * 2.0f;
        _3524 = (sqrt((sqrt(1.0f / ((_3514 * _3514) + 1.0f)) + 1.0f) * 0.5f) * 0.95f) * ((((float)((uint)((uint)(reversebits(_3479) ^ ((int)((uint)(_3497 * 2.8747837e+08f))))))) * 2.3283064e-10f) + -0.5f);
        _3527 = frac((((float)((uint)((uint)(((int)((uint)(_3497 * 5.1540816e+07f))) & 65535)))) * 1.5258789e-05f) + (((float)((uint)((uint)(_3479)))) * 0.015625f)) * 6.2831855f;
        _3534 = saturate(sqrt((0.5f - _3524) / (((_3524 + 0.5f) * ((_3513 * _3513) + -1.0f)) + 1.0f)));  // [sem: expr_sat]
        _3537 = sqrt(1.0f - (_3534 * _3534));
        _3540 = cos(_3527) * _3537;
        _3541 = sin(_3527) * _3537;
        _3543 = select((_3459 >= 0.0f), 1.0f, -1.0f);
        _3546 = -0.0f - (1.0f / (_3543 + _3459));
        _3547 = _3458 * _3546;
        _3548 = _3547 * _3457;
        _3549 = _3543 * _3457;
        _3558 = mad(_3534, _3457, mad(_3541, _3548, ((((_3549 * _3457) * _3546) + 1.0f) * _3540)));
        _3562 = mad(_3534, _3458, mad(_3541, (_3543 + (_3547 * _3458)), ((_3540 * _3543) * _3548)));
        _3566 = mad(_3534, _3459, mad(_3541, (-0.0f - _3458), (-0.0f - (_3549 * _3540))));
        _3568 = rsqrt(dot(float3(_3450, _3451, _3452), float3(_3450, _3451, _3452)));  // [sem: invLength]
        _3569 = _3568 * _3450;
        _3570 = _3568 * _3451;
        _3571 = _3568 * _3452;
        _3576 = dot(float3((-0.0f - _3569), (-0.0f - _3570), (-0.0f - _3571)), float3(_3558, _3562, _3566)) * 2.0f;
        _3580 = (_3576 * _3558) + _3569;
        _3581 = (_3576 * _3562) + _3570;
        _3582 = (_3576 * _3566) + _3571;
        bool __defer_3473_3996 = false;
        if (_3448 < 0.3f) {
          _3587 = (float)((uint)((uint)(((int)((uint)((uint)(_742)) * (uint)(71))) & 255)));
          _3600 = _temporalReprojectionParams.y;
          _3602 = (_3600 * min(0.05f, ((_3456 * 0.005f) + 0.04f))) + frac(frac(dot(float2(((_3587 * 32.665f) + _745), ((_3587 * 11.815f) + _743)), float2(0.06711056f, 0.00583715f))) * 52.982918f);
          _3604 = _viewRelative[2].x;
          _3606 = _viewRelative[2].y;
          _3608 = _viewRelative[2].z;
          _3610 = _viewRelative[2].w;
          _3614 = mad(_3608, _3452, mad(_3606, _3451, (_3604 * _3450))) + _3610;
          _3617 = mad(_3608, _3582, mad(_3606, _3581, (_3604 * _3580)));
          _3623 = select((((_3617 * 10000.0f) + _3614) < _3322), ((_3322 - _3614) / _3617), 10000.0f);
          _3625 = _viewProjRelative[0].x;
          _3626 = _viewProjRelative[1].x;
          _3627 = _viewProjRelative[2].x;
          _3628 = _viewProjRelative[3].x;
          _3630 = _viewProjRelative[0].y;
          _3631 = _viewProjRelative[1].y;
          _3632 = _viewProjRelative[2].y;
          _3633 = _viewProjRelative[3].y;
          _3635 = _viewProjRelative[0].z;
          _3636 = _viewProjRelative[1].z;
          _3637 = _viewProjRelative[2].z;
          _3638 = _viewProjRelative[3].z;
          _3640 = _viewProjRelative[0].w;
          _3641 = _viewProjRelative[1].w;
          _3642 = _viewProjRelative[2].w;
          _3643 = _viewProjRelative[3].w;
          _3655 = mad(_3637, _3452, mad(_3632, _3451, (_3627 * _3450))) + _3642;
          _3659 = mad(_3638, _3452, mad(_3633, _3451, (_3628 * _3450))) + _3643;
          _3663 = (_3623 * _3580) + _3450;
          _3664 = (_3623 * _3581) + _3451;
          _3665 = (_3623 * _3582) + _3452;
          _3681 = mad(_3638, _3665, mad(_3633, _3664, (_3628 * _3663))) + _3643;
          _3682 = (mad(_3635, _3452, mad(_3630, _3451, (_3625 * _3450))) + _3640) / _3659;
          _3683 = (mad(_3636, _3452, mad(_3631, _3451, (_3626 * _3450))) + _3641) / _3659;
          _3684 = _3655 / _3659;
          _3688 = ((mad(_3635, _3665, mad(_3630, _3664, (_3625 * _3663))) + _3640) / _3681) - _3682;
          _3689 = ((mad(_3636, _3665, mad(_3631, _3664, (_3626 * _3663))) + _3641) / _3681) - _3683;
          _3701 = max(0.083333336f, (1.0f / min(1.0f, (max(((_342 * 0.5f) * abs(_3688)), ((_343 * 0.5f) * abs(_3689))) * 0.083333336f))));
          _3702 = _3701 * (((mad(_3637, _3665, mad(_3632, _3664, (_3627 * _3663))) + _3642) / _3681) - _3684);
          _3708 = _proj[2].z;
          _3709 = _proj[3].z;
          _3718 = max(abs(_3702), (_3684 - ((mad(_3708, _3456, 0.0f) + _3655) / (mad(_3709, _3456, 0.0f) + _3659)))) * 0.083333336f;
          _3720 = (_3688 * 0.041666668f) * _3701;
          _3722 = (_3689 * -0.041666668f) * _3701;
          _3723 = _3702 * 0.083333336f;
          _3730 = max(_3602, (1.0f / max((abs(_3720) * _342), (abs(_3722) * _343))));
          _3737 = 0.5f / _342;
          _3739 = (((_3682 * 0.5f) + 0.5f) + (_3730 * _3720));
          _3740 = ((0.5f - (_3683 * 0.5f)) + (_3730 * _3722));
          _3741 = ((_3730 * _3723) + _3684);
          _3742 = _3602;
          _3743 = 0.0f;
          _3744 = 0;
          _3745 = 0.0f;
          int __loop_exit_3738 = -1;
          while(true) {
            _3746 = 1.0f - _3737;
            _3754 = __3__36__0__0__g_depthOpaque.Load(int3(((int)(min(max(_3739, _3737), _3746) * _342)), ((int)(_3740 * _343)), 0));
            _3758 = ((float)((uint)((uint)(_3754.x & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_depthOpaque_load_derived]
            _3760 = _3741 - _3758;
            _3762 = _nearFarProj.x;
            _3767 = (_3762 / max(1e-07f, _3758)) - (_3762 / max(1e-07f, _3741));
            bool __branch_chain_3738;
            if (!(abs(_3760 + _3718) < _3718)) {
              _3776 = 0;
              __branch_chain_3738 = true;
            } else {
              _3773 = (_3767 > (_3456 * -0.5f));
              _3774 = (int)(uint)(_3773);
              if (!_3773) {
                _3776 = _3774;
                __branch_chain_3738 = true;
              } else {
                _3794 = _3774;
                _3795 = _3743;
                __branch_chain_3738 = false;
              }
            }
            if (__branch_chain_3738) {
              if (and((_3743 == 0.0f), (_3760 < 0.0f))) {
                _3794 = _3776;
                _3795 = (-0.0f - _3767);
              } else {
                if (_3743 > 0.0f) {
                  _3786 = _3623 * 0.125f;
                  if (or((_3743 < _3786), (_3760 > 0.0f))) {
                    _3794 = ((int)(uint)((int)((_3743 - _3786) < 0.0f)));
                    _3795 = 0.0f;
                  } else {
                    _3794 = _3776;
                    _3795 = _3743;
                  }
                } else {
                  _3794 = _3776;
                  _3795 = _3743;
                }
              }
            }
            if (and(((_3754.x & 2130706432) != 0), (_3794 != 0))) {
              __loop_exit_3738 = 0;
              break;
            } else {
              _3885 = ((uint)_3744 < (uint)11);
              _3890 = select(_3885, (_3739 + _3720), _3739);
              _3891 = select(_3885, (_3740 + _3722), _3740);
              _3892 = select(_3885, (_3741 + _3723), _3741);
              _3893 = select(_3885, (_3742 + 1.0f), _3742);
              _3894 = select(_3885, _3758, _3745);
              _3895 = (int)(_3744) + (int)(1);
              if ((uint)_3895 < (uint)12) {
                _3739 = _3890;
                _3740 = _3891;
                _3741 = _3892;
                _3742 = _3893;
                _3743 = _3795;
                _3744 = _3895;
                _3745 = _3894;
                continue;
              } else {
                _3907 = 0.0f;
                _3908 = 0.0f;
                _3909 = -1.0f;
                _3910 = _3894;
              }
            }
            __loop_exit_3738 = 1;
            break;
            break;
          }
          if (__loop_exit_3738 == 0) {
            _3800 = (_3744 == 0);
            if (!_3800) {
              _3802 = _3739 - _3720;
              _3803 = _3740 - _3722;
              _3804 = _3741 - _3723;
              _3811 = (_3702 * 0.041666668f) + _3804;
              _3823 = ((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(((int)(min(max(((_3720 * 0.5f) + _3802), _3737), _3746) * _342)), ((int)(((_3722 * 0.5f) + _3803) * _343)), 0)))).x) & 16777215)))) * 5.960465e-08f;
              _3824 = _3811 - _3823;
              if (!(abs(_3824 + _3718) < _3718) || !((((_nearFarProj.x) / max(1e-07f, _3823)) - ((_nearFarProj.x) / max(1e-07f, _3811))) > (_3456 * -0.2f))) {
                _3840 = _3758;
                _3841 = _3760;
                _3842 = 0.5f;
                _3843 = 1.0f;
              } else {
                _3840 = _3823;
                _3841 = _3824;
                _3842 = 0.0f;
                _3843 = 0.5f;
              }
              _3845 = (_3843 + _3842) * 0.5f;
              _3851 = (_3845 * _3723) + _3804;
              _3863 = ((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(((int)(min(max(((_3845 * _3720) + _3802), _3737), _3746) * _342)), ((int)(((_3845 * _3722) + _3803) * _343)), 0)))).x) & 16777215)))) * 5.960465e-08f;
              _3864 = _3851 - _3863;
              if (!(abs(_3864 + _3718) < _3718) || !((((_nearFarProj.x) / max(1e-07f, _3863)) - ((_nearFarProj.x) / max(1e-07f, _3851))) > (_3456 * -0.2f))) {
                _4374 = _3840;
                _4375 = _3841;
                _4376 = _3843;
              } else {
                _4374 = _3863;
                _4375 = _3864;
                _4376 = _3845;
              }
              _4377 = _4376 * _3720;
              _4378 = _4376 * _3722;
              _4379 = _4376 * _3723;
              _4380 = _4377 + _3802;
              _4381 = _4378 + _3803;
              _4382 = _4379 + _3804;
              _3869 = _4377;
              _3870 = _4378;
              _3871 = _4379;
              _3872 = _4380;
              _3873 = _4381;
              _3874 = _4382;
              _3875 = _4374;
              _3876 = _4375;
            } else {
              _3869 = _3720;
              _3870 = _3722;
              _3871 = _3723;
              _3872 = _3739;
              _3873 = _3740;
              _3874 = _3741;
              _3875 = _3758;
              _3876 = _3760;
            }
            _3877 = _3745 - _3875;
            if (!_3800) {
              _3898 = (saturate(_3877 / (_3877 - _3876)) - min(_3742, 1.0f));
            } else {
              _3898 = 0.0f;
            }
            _3907 = ((_3898 * _3869) + _3872);
            _3908 = ((_3898 * _3870) + _3873);
            _3909 = ((_3898 * _3871) + _3874);
            _3910 = _3745;
          }
          if (_3909 < 0.0f) {
            _3916 = (_3580 * 100000.0f) + _3450;
            _3917 = (_3581 * 100000.0f) + _3451;
            _3918 = (_3582 * 100000.0f) + _3452;
            _3930 = mad(_3638, _3918, mad(_3633, _3917, (_3628 * _3916))) + _3643;
            _3931 = (mad(_3635, _3918, mad(_3630, _3917, (_3625 * _3916))) + _3640) / _3930;
            _3932 = (mad(_3636, _3918, mad(_3631, _3917, (_3626 * _3916))) + _3641) / _3930;
            _3935 = (_3931 * 0.5f) + 0.5f;
            _3936 = 0.5f - (_3932 * 0.5f);
            _3947 = abs(((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(((int)(_3935 * _342)), ((int)(_3936 * _343)), 0)))).x) & 16777215)))) * 5.960465e-08f);
            if (or((_3947 < 1e-07f), (_3947 == 1.0f))) {
              _3963 = and(and((_3931 > -1.0f), (_3931 < 1.0f)), and((_3932 > -1.0f), (_3932 < 1.0f)));
              _3968 = select(_3963, _3935, _3907);
              _3969 = select(_3963, _3936, _3908);
              _3970 = select(_3963, ((mad(_3637, _3918, mad(_3632, _3917, (_3627 * _3916))) + _3642) / _3930), _3909);
            } else {
              _3968 = _3907;
              _3969 = _3908;
              _3970 = _3909;
            }
          } else {
            _3968 = _3907;
            _3969 = _3908;
            _3970 = _3909;
          }
          if (!(_3970 > 0.0f) || ((_3970 > 0.0f) && (!(and(and((_3968 >= 0.0f), (_3968 <= 1.0f)), and((_3969 >= 0.0f), (_3969 <= 1.0f)))))) || (((_3970 > 0.0f) && (and(and((_3968 >= 0.0f), (_3968 <= 1.0f)), and((_3969 >= 0.0f), (_3969 <= 1.0f))))) && (!(abs(((_nearFarProj.x) / max(1e-07f, _3970)) - ((_nearFarProj.x) / max(1e-07f, _3910))) < (_3456 * 0.2f))))) {
            __defer_3473_3996 = true;
          } else {
            _3992 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3968, _3969), 0.0f);
            _4109 = _3992.x;
            _4110 = _3992.y;
            _4111 = _3992.z;
          }
        } else {
          __defer_3473_3996 = true;
        }
        if (__defer_3473_3996) {
          if (_3373) {
            _4000 = __3__36__0__0__g_environmentColor.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(_3580, _3581, _3582), 0.0f);
            _4005 = 0;
            while(true) {
              _4007 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4005) + (int)(20)))];
              _4008 = _4007.x;
              _4009 = _4007.y;
              _4010 = _4007.z;
              _4011 = _4007.w;
              _4025 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
              _4026 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
              _4027 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
              _4035 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4005) + (int)(36)))];
              _4036 = _4035.x;
              _4037 = _4035.y;
              _4038 = _4035.z;
              _4045 = (int)(floor(((_4025 + _3450) * _4011) + _4036));
              _4046 = (int)(floor(((_4026 + _3451) * _4011) + _4037));
              _4047 = (int)(floor(((_4027 + _3452) * _4011) + _4038));
              if (!and(and(and(((int)_4045 >= (int)((int)(_4008 + -63.0f))), ((int)_4045 < (int)((int)(_4008 + 63.0f)))), and(((int)_4046 >= (int)((int)(_4009 + -31.0f))), ((int)_4046 < (int)((int)(_4009 + 31.0f))))), and(((int)_4047 >= (int)((int)(_4010 + -63.0f))), ((int)_4047 < (int)((int)(_4010 + 63.0f)))))) {
                _4060 = (int)(_4005) + (int)(1);
                if ((uint)_4060 < (uint)8) {
                  _4005 = _4060;
                  continue;
                } else {
                  _4063 = -10000;
                }
              } else {
                _4063 = _4005;
              }
              break;
              break;
            }
            if (!((uint)_4063 > (uint)3)) {
              _4067 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.x;
              _4068 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.y;
              _4069 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.z;
              _4074 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x;
              _4075 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y;
              _4076 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z;
              _4083 = 1.0f / ((float)((uint)((uint)(1) << (_4063 & 31))));
              _4087 = frac(((_4069 * _3452) + _4076) * _4083);
              _4104 = saturate(1.0f - ((__3__36__0__1__g_skyVisibilityVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3((((_4067 * _3450) + _4074) * _4083), (((_4068 * _3451) + _4075) * _4083), (((((float)((uint)((uint)((uint)(_4063)) * (uint)(66)))) + 1.0f) + ((select((_4087 < 0.0f), 1.0f, 0.0f) + _4087) * 64.0f)) * 0.003787879f)), 0.0f)).x));
            } else {
              _4104 = 1.0f;  // [sem: expr_sat]
            }
            _4109 = (_4104 * _4000.x);
            _4110 = (_4104 * _4000.y);
            _4111 = (_4104 * _4000.z);
          } else {
            _4109 = 0.0f;
            _4110 = 0.0f;
            _4111 = 0.0f;
          }
        }
        _4116 = 0.7f / min(max(max(max(_3368, _3369), _3370), 0.01f), 0.7f);
        _4134 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, saturate(dot(float3(_3580, _3581, _3582), float3(_3457, _3458, _3459)))), (1.0f - _3448)), 0.0f);
        _4150 = _3449;
        _4151 = _3450;
        _4152 = _3451;
        _4153 = _3452;
        _4154 = _3453;
        _4155 = _3454;
        _4156 = _3455;
        _4157 = ((((_4134.x * ((((_4116 * _3368) + -0.04f) * _3342) + 0.04f)) + _4134.y) * _4109) + _3318);
        _4158 = ((((_4134.x * ((((_4116 * _3369) + -0.04f) * _3342) + 0.04f)) + _4134.y) * _4110) + _3319);
        _4159 = ((((_4134.x * ((((_4116 * _3370) + -0.04f) * _3342) + 0.04f)) + _4134.y) * _4111) + _3320);
        _4160 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
        _4161 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
        _4162 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      } else {
        _4150 = _3449;
        _4151 = _3450;
        _4152 = _3451;
        _4153 = _3452;
        _4154 = _3453;
        _4155 = _3454;
        _4156 = _3455;
        _4157 = _3318;
        _4158 = _3319;
        _4159 = _3320;
        _4160 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
        _4161 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
        _4162 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      }
    } else {
      _4150 = _633;
      _4151 = _634;
      _4152 = _635;
      _4153 = _636;
      _4154 = _2930.x;
      _4155 = _2930.y;
      _4156 = _2930.z;
      _4157 = 0.0f;
      _4158 = 0.0f;
      _4159 = 0.0f;
      _4160 = (_119.x * 4.0f);  // [sem: _3__36__0__0__g_character_load_derived]
      _4161 = (_119.y * 4.0f);  // [sem: _3__36__0__0__g_character_load_derived]
      _4162 = (_119.z * 4.0f);  // [sem: _3__36__0__0__g_character_load_derived]
    }
    _4164 = __3__36__0__0__g_texFroxelLight.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_3006, _3007, _2989), 0.0f);
    _4168 = 1.0f - _266;
    _4179 = __3__36__0__0__g_sceneSpecular.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y), 0.0f);
    _4186 = __3__36__0__0__g_baseColor.Load(int3(_3250, _3251, 0));  // [sem: _3__36__0__0__g_baseColor_load]
    _4192 = ((float)((uint)((uint)(((uint)((uint)(_4186.x)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _4195 = ((float)((uint)((uint)(_4186.x & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _4199 = ((float)((uint)((uint)(((uint)((uint)(_4186.y)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _4203 = saturate(_4192 * _4192);  // [sem: expr_sat]
    _4204 = saturate(_4195 * _4195);  // [sem: expr_sat]
    _4205 = saturate(_4199 * _4199);  // [sem: expr_sat]
    _4225 = __3__36__0__0__g_dlssRRNormalRoughnessOpaque.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_631, _632), 0.0f);
    _4231 = rsqrt(dot(float3(_4225.x, _4225.y, _4225.z), float3(_4225.x, _4225.y, _4225.z)));  // [sem: invLength]
    _4232 = _4231 * _4225.x;
    _4233 = _4231 * _4225.y;
    _4234 = _4231 * _4225.z;
    _4236 = rsqrt(dot(float3(_4151, _4152, _4153), float3(_4151, _4152, _4153)));  // [sem: invLength]
    _4244 = _4225.w * _4225.w;
    _4245 = abs(dot(float3(_4232, _4233, _4234), float3((-0.0f - (_4151 * _4236)), (-0.0f - (_4152 * _4236)), (-0.0f - (_4153 * _4236)))));
    _4246 = _4245 * _4245;
    _4247 = _4246 * _4245;
    _4249 = (_4244 * _4244) * _4244;
    _4276 = mad(0.04f, max(0.0f, ((1.0f / dot(float3(mad(-1.36772f, _4247, mad(3.59685f, _4246, 1.0f)), mad(9.22949f, _4247, mad(-16.3174f, _4246, 9.04401f)), mad(-20.2123f, _4247, mad(19.7886f, _4246, 5.56589f))), float3(1.0f, _4244, _4249))) * dot(float2(mad(3.32707f, _4245, 0.0365463f), mad(-9.04756f, _4245, 9.0632f)), float2(1.0f, _4244)))), max(0.0f, ((1.0f / dot(float3(mad(59.4188f, _4247, mad(2.92338f, _4245, 1.0f)), mad(222.592f, _4247, mad(-27.0302f, _4245, 20.3225f)), mad(316.627f, _4247, mad(626.13f, _4245, 121.563f))), float3(1.0f, _4244, _4249))) * dot(float2(mad(-1.28514f, _4245, 0.99044f), mad(-0.755907f, _4245, 1.29678f)), float2(1.0f, _4244)))));
    __3__38__0__1__g_dlssRRDiffuseAlbedoUAV[int2(_62, _63)] = float4(saturate(((_4204 * 0.33951f) + (_4203 * 0.61312f)) + (_4205 * 0.04737f)), saturate(((_4204 * 0.91636f) + (_4203 * 0.0702f)) + (_4205 * 0.01345f)), saturate(((_4204 * 0.10958f) + (_4203 * 0.02062f)) + (_4205 * 0.8698f)), 1.0f);
    __3__38__0__1__g_dlssRRSpecularAlbedoUAV[int2(_62, _63)] = float4(_4276, _4276, _4276, 1.0f);
    __3__38__0__1__g_dlssRRNormalRoughnessUAV[int2(_62, _63)] = float4(_4232, _4233, _4234, _4225.w);
    [branch]
    if (_581) {
      __3__38__0__1__g_depthOpaqueTintColorRefractedUAV[int2(_62, _63)] = int2(((int)min((uint)(16777215), (uint)(((int)((uint)((_4150 * 1.6777215e+07f) + 0.499999f)))))), ((int)((int)((int)(((int)((uint)((uint)(saturate(sqrt(saturate(_2101))) * 255.0f)) << 8)) & 65280) | (int)(((int)((uint)((uint)(saturate(sqrt(saturate(_2100))) * 255.0f)) << 16)) & 16711680)) | (int)(((int)((uint)(saturate(sqrt(saturate(_2102))) * 255.0f))) & 255)) | (int)((int)((uint)((uint)(saturate(select(_3213, 1.0f, 0.0f)) * 255.0f)) << 24))));
    }
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The direct beam's transmittance is converted to working space earlier in this shader, and the lit refraction result carrying it is converted a second time here; because the matrix rows sum to one that second pass only desaturates. On uses the single conversion, so low-sun light keeps the colour of the sky it arrives through, while every other term of the output is unchanged. Off is the exact vanilla double conversion. The gate is on the whole assignment because the in-scattering terms and the froxel term are summed in a single interleaved expression, so the second matrix application is not a separable sub-expression.
    _4358 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (((((((((min(60000.0f, _2922) * _4168) + _2381) + _3234) + 0.0f) + 0.0f) + ((_2100 * _321) * (((((_4157 + _4154) * _3217) + _3214) * _3212) + _3209))) + select(_252, (_4160 * _4164.x), 0.0f)) + (_4179.x * _322))) : (((((((((min(60000.0f, _2922) * _4168) + _2381) + (_3234 * 0.61312f)) + (_3235 * 0.33951f)) + (_3236 * 0.04737f)) + ((_2100 * _321) * (((((_4157 + _4154) * _3217) + _3214) * _3212) + _3209))) + select(_252, (_4160 * _4164.x), 0.0f)) + (_4179.x * _322)));
    _4359 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (((((((((min(60000.0f, _2923) * _4168) + _2382) + 0.0f) + _3235) + 0.0f) + ((_2101 * _321) * (((((_4158 + _4155) * _3218) + _3215) * _3212) + _3210))) + select(_252, (_4161 * _4164.y), 0.0f)) + (_4179.y * _322))) : (((((((((min(60000.0f, _2923) * _4168) + _2382) + (_3234 * 0.0702f)) + (_3235 * 0.91636f)) + (_3236 * 0.01345f)) + ((_2101 * _321) * (((((_4158 + _4155) * _3218) + _3215) * _3212) + _3210))) + select(_252, (_4161 * _4164.y), 0.0f)) + (_4179.y * _322)));
    _4360 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (((((((((min(60000.0f, _2924) * _4168) + _2383) + 0.0f) + 0.0f) + _3236) + ((_2102 * _321) * (((((_4159 + _4156) * _3219) + _3216) * _3212) + _3211))) + select(_252, (_4162 * _4164.z), 0.0f)) + (_4179.z * _322))) : (((((((((min(60000.0f, _2924) * _4168) + _2383) + (_3234 * 0.02062f)) + (_3235 * 0.10958f)) + (_3236 * 0.8698f)) + ((_2102 * _321) * (((((_4159 + _4156) * _3219) + _3216) * _3212) + _3211))) + select(_252, (_4162 * _4164.z), 0.0f)) + (_4179.z * _322)));
    // RenoDX: <<< [Patch: DirectLightMatrixFix]
    _4361 = 1.0f;  // [sem: _3__36__0__0__g_sceneColor_sampleLod_derived]
  }
  SV_Target.x = _4358;
  SV_Target.y = _4359;
  SV_Target.z = _4360;
  SV_Target.w = _4361;
  return SV_Target;
}
