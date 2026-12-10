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
  uint _63;
  uint _64;
  float _66;
  float _69;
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
  float _89;
  float _90;
  float _91;
  float _92;
  float _108;
  float _109;
  float _110;
  float _111;
  float _113;
  float _114;
  float _115;
  float _116;
  float _117;
  float _118;
  float4 _120;
  uint2 _126;
  int _128;
  float _239;
  float _240;
  float _241;
  float _242;
  float _246;
  float _247;
  float _248;
  float _249;
  float _250;
  float _264;
  float _267;
  bool _268;
  float _312;
  float _322;
  float _323;
  float _419;
  float _420;
  float _421;
  float _422;
  float _423;
  float _424;
  float _446;
  float _447;
  float _448;
  float _539;
  float _540;
  int _599;
  int _600;
  int _601;
  float _632;
  float _633;
  float _634;
  float _635;
  float _636;
  float _637;
  int _889;
  float _925;
  float _926;
  float _927;
  float _928;
  int _929;
  int _968;
  float _1004;
  float _1005;
  float _1006;
  float _1007;
  int _1008;
  int _1009;
  int _1010;
  int _1062;
  float _1099;
  float _1100;
  float _1101;
  float _1102;
  int _1103;
  int _1104;
  int _1150;
  float _1181;
  float _1182;
  float _1183;
  float _1184;
  int _1185;
  int _1186;
  float _1205;
  float _1277;
  float _1293;
  float _1294;
  float _1295;
  float _1317;
  float _1349;
  float _1373;
  float _1431;
  float _1531;
  float _1532;
  float _1533;
  int _1576;
  int _1634;
  int _1713;
  int _1771;
  int _1773;
  int _1831;
  int _1889;
  float _1937;
  float _1938;
  float _1939;
  float _1940;
  float _1952;
  float _1953;
  float _1954;
  float _1955;
  float _2058;
  float _2069;
  float _2382;
  float _2383;
  float _2384;
  float _2590;
  float _2610;
  float _2611;
  float _2612;
  float _2613;
  float _2627;
  float _2628;
  float _2629;
  float _2634;
  float _2635;
  float _2636;
  float _2669;
  float _2723;
  float _2830;
  float _2831;
  float _2832;
  float _2937;
  float _2938;
  float _2939;
  float _2940;
  float _2995;
  float _2996;
  float _2997;
  float _3008;
  float _3009;
  float _3010;
  float _3051;
  float _3073;
  float _3126;
  float _3127;
  float _3128;
  bool _3137;
  float _3138;
  float _3139;
  float _3140;
  float _3141;
  float _3171;
  float _3172;
  float _3173;
  int _3174;
  int _3175;
  int _3176;
  float _3268;
  float _3269;
  float _3303;
  float _3304;
  float _3305;
  float _3306;
  bool _3307;
  float _3308;
  float _3309;
  float _3310;
  float _3311;
  float _3312;
  float _3313;
  float _3328;
  float _3329;
  float _3330;
  float _3412;
  float _3413;
  float _3414;
  float _3571;
  float _3572;
  float _3573;
  float _3574;
  float _3575;
  float _3576;
  float _3577;
  float _3578;
  float _3579;
  float _3580;
  float _3581;
  float _3582;
  int _3732;
  float _3997;
  float _3998;
  float _3999;
  float _4000;
  float _4001;
  int _4002;
  float _4003;
  int _4034;
  int _4052;
  float _4053;
  float _4098;
  float _4099;
  float _4100;
  float _4101;
  float _4127;
  float _4128;
  float _4129;
  float _4130;
  float _4131;
  float _4132;
  float _4133;
  float _4134;
  float _4156;
  float _4165;
  float _4166;
  float _4167;
  float _4168;
  float _4226;
  float _4227;
  float _4228;
  int _4263;
  int _4321;
  float _4362;
  float _4367;
  float _4368;
  float _4369;
  float _4408;
  float _4409;
  float _4410;
  float _4411;
  float _4412;
  float _4413;
  float _4414;
  float _4415;
  float _4416;
  float _4417;
  float _4418;
  float _4419;
  float _4420;
  float _4617;
  float _4618;
  float _4619;
  float _4620;
  float _4633;
  float _4634;
  float _4635;
  float4 _133;
  uint4 _140;
  float4 _143;
  float _149;
  float _150;
  bool _154;
  float _164;
  float _165;
  float _166;
  float _168;
  float _169;
  float _170;
  float _171;
  float _184;
  float _185;
  float _188;
  float _189;
  float _193;
  float _195;
  float _196;
  float _197;
  float _198;
  float _200;
  float _203;
  float _205;
  float _217;
  float _221;
  float _225;
  float _227;
  float _233;
  float _234;
  float _235;
  float _236;
  bool _252;
  bool _253;
  float _254;
  float _277;
  float _278;
  float _279;
  float _280;
  float _281;
  float _284;
  float _285;
  float _287;
  float _288;
  float _292;
  float _296;
  float _297;
  float _298;
  float _301;
  float _302;
  float _303;
  float _306;
  float _313;
  int _326;
  int _327;
  float _332;
  float _333;
  float _343;
  float _344;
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
  float _372;
  float _373;
  float _374;
  float _375;
  float _391;
  float _392;
  float _393;
  float _394;
  float _396;
  float _397;
  float _398;
  float _399;
  float _400;
  float _406;
  float _407;
  float _408;
  float _409;
  float _410;
  float _425;
  float _430;
  float _438;
  float _455;
  float _463;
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
  float _483;
  float _484;
  float _485;
  float _497;
  float _506;
  float _509;
  float _511;
  float _533;
  float _544;
  float _546;
  float _550;
  float _551;
  float _552;
  int _555;
  int _556;
  float _561;
  float _562;
  uint _575;
  bool _582;
  uint2 _591;
  float _604;
  float _606;
  float _608;
  float _609;
  float _625;
  float4 _648;
  float _653;
  float _666;
  float _667;
  float _668;
  float _669;
  float _670;
  float _671;
  float _684;
  float _685;
  float _686;
  float _699;
  float _700;
  float _701;
  float _703;
  float _704;
  float _705;
  float _706;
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
  float _727;
  float _728;
  float _729;
  float _741;
  int _743;
  float _744;
  float _746;
  uint _756;
  uint _764;
  uint _772;
  uint _780;
  uint _788;
  uint _796;
  uint _804;
  uint _812;
  uint _820;
  uint _828;
  uint _836;
  uint _844;
  uint _852;
  uint _860;
  uint _868;
  uint _876;
  bool _878;
  float _904;
  float _905;
  float _906;
  float _907;
  bool _918;
  float _931;
  float _932;
  float _933;
  float _935;
  float _936;
  float _937;
  float _939;
  float _940;
  float _941;
  float _943;
  float _944;
  float _945;
  float _957;
  float _983;
  float _984;
  bool _995;
  bool _1011;
  float _1014;
  float _1015;
  float _1016;
  float _1018;
  float _1019;
  float _1020;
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
  float _1037;
  float _1038;
  float _1039;
  float _1051;
  float _1063;
  float _1064;
  float _1071;
  float _1073;
  float _1077;
  float _1078;
  float _1079;
  float _1080;
  bool _1091;
  float _1106;
  float _1107;
  float _1108;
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
  float _1125;
  float _1126;
  float _1127;
  float _1139;
  float _1161;
  float _1162;
  bool _1173;
  float _1189;
  float _1190;
  float _1207;
  float _1208;
  float _1209;
  float _1211;
  float _1212;
  float _1213;
  float _1215;
  float _1216;
  float _1217;
  float _1219;
  float _1220;
  float _1221;
  float _1225;
  float _1229;
  float _1233;
  float _1248;
  float4 _1252;
  float _1257;
  float _1262;
  float _1264;
  float _1271;
  float _1280;
  bool _1281;
  float _1284;
  float _1287;
  float _1288;
  float _1290;
  float _1291;
  float _1298;
  float _1302;
  float _1304;
  float _1308;
  float _1309;
  float _1312;
  float _1319;
  float _1324;
  float _1326;
  float _1334;
  float _1336;
  float _1340;
  float _1341;
  float _1344;
  float _1351;
  float _1356;
  float _1358;
  float _1364;
  float _1365;
  float _1366;
  float _1367;
  float _1375;
  float _1376;
  float _1382;
  float _1387;
  float _1389;
  float _1393;
  float _1401;
  float _1408;
  float2 _1436;
  int _1440;
  float _1453;
  float _1454;
  float _1458;
  float _1460;
  float _1476;
  float _1477;
  float _1478;
  float _1497;
  float _1499;
  float _1504;
  float _1512;
  float _1516;
  float _1519;
  float _1525;
  float _1546;
  float _1547;
  float _1555;
  float _1557;
  float _1564;
  float _1566;
  float _1568;
  float _1570;
  float _1572;
  float _1574;
  float4 _1578;
  float _1579;
  float _1580;
  float _1581;
  float _1582;
  float _1596;
  float _1597;
  float _1598;
  float4 _1606;
  float _1607;
  float _1608;
  float _1609;
  int _1616;
  int _1617;
  int _1618;
  int _1631;
  float _1638;
  float _1639;
  float _1640;
  float _1645;
  float _1646;
  float _1647;
  float _1648;
  float _1649;
  float _1650;
  float _1654;
  float _1655;
  float _1656;
  float _1658;
  float _1667;
  float4 _1670;
  float4 _1676;
  float _1692;
  float _1695;
  float _1697;
  float _1698;
  float _1699;
  int _1709;
  float4 _1715;
  float _1716;
  float _1717;
  float _1718;
  float _1719;
  float _1733;
  float _1734;
  float _1735;
  float4 _1743;
  float _1744;
  float _1745;
  float _1746;
  int _1753;
  int _1754;
  int _1755;
  int _1768;
  float _1779;
  float _1780;
  float _1781;
  float _1783;
  float _1792;
  float4 _1793;
  float4 _1798;
  float _1814;
  float _1817;
  float _1819;
  float _1820;
  float _1821;
  float4 _1833;
  float _1834;
  float _1835;
  float _1836;
  float _1837;
  float _1851;
  float _1852;
  float _1853;
  float4 _1861;
  float _1862;
  float _1863;
  float _1864;
  int _1871;
  int _1872;
  int _1873;
  int _1886;
  float _1893;
  float _1894;
  float _1895;
  float _1897;
  float _1906;
  float4 _1907;
  float4 _1912;
  float _1928;
  float _1931;
  float _1941;
  float _1957;
  float _1958;
  float _1959;
  float _1960;
  float _1962;
  float _1963;
  float _1964;
  float _1965;
  float _1967;
  float _1968;
  float _1969;
  float _1970;
  float _1972;
  float _1973;
  float _1974;
  float _1975;
  float _1977;
  float _1978;
  float _1979;
  float _1980;
  float _1982;
  float _1983;
  float _1984;
  float _1985;
  float _1987;
  float _1988;
  float _1989;
  float _1993;
  float _1994;
  float _1995;
  float _1997;
  float _1998;
  float _1999;
  float _2002;
  float _2003;
  float _2004;
  float _2032;
  float _2033;
  float _2034;
  float _2040;
  float _2070;
  float _2080;
  float _2081;
  float _2082;
  float _2083;
  float _2097;
  float _2101;
  float _2102;
  float _2103;
  float _2113;
  float _2114;
  float _2115;
  float _2117;
  float _2118;
  float _2119;
  float _2120;
  float _2121;
  float _2122;
  float _2124;
  float _2126;
  float _2128;
  float _2129;
  float _2142;
  float _2145;
  float _2146;
  float _2148;
  float _2156;
  float _2166;
  float _2167;
  float _2168;
  float _2203;
  float _2216;
  float _2217;
  float _2218;
  float _2220;
  float _2224;
  float _2225;
  float _2226;
  float _2227;
  float _2228;
  float _2229;
  bool _2231;
  float _2235;
  float _2236;
  float _2237;
  bool _2238;
  float _2242;
  float _2243;
  float _2244;
  float _2245;
  float _2246;
  float _2247;
  float _2248;
  float _2252;
  bool _2253;
  float _2254;
  float _2255;
  float _2256;
  float _2259;
  float _2266;
  float _2267;
  float _2268;
  float _2271;
  float _2275;
  bool _2276;
  float _2279;
  float _2286;
  float _2287;
  float _2288;
  float _2291;
  float _2292;
  float _2293;
  float _2294;
  float _2295;
  float _2296;
  float _2297;
  float _2298;
  float _2301;
  float _2304;
  float _2307;
  float _2310;
  float _2320;
  float _2324;
  float _2330;
  float _2333;
  float _2336;
  float _2338;
  float _2343;
  float _2346;
  float _2353;
  float _2358;
  float _2363;
  float _2377;
  float _2385;
  float _2386;
  float _2387;
  float _2388;
  float _2389;
  float _2390;
  float _2394;
  float _2395;
  float _2396;
  float _2400;
  float _2401;
  float _2402;
  float _2412;
  float _2413;
  int _2415;
  int _2416;
  float _2419;
  float _2421;
  int _2425;
  int _2426;
  float _2449;
  float _2450;
  float _2451;
  float _2457;
  float _2458;
  float _2459;
  float _2460;
  float _2461;
  float _2462;
  float _2465;
  float _2468;
  float _2469;
  int _2472;
  int _2473;
  float _2475;
  float _2476;
  float _2477;
  float _2478;
  float _2479;
  float _2480;
  int _2483;
  float _2490;
  int _2492;
  uint2 _2496;
  int _2503;
  int _2512;
  uint _2513;
  int _2515;
  float2 _2525;
  float _2528;
  float _2529;
  float _2530;
  float _2531;
  float _2533;
  float _2534;
  float _2535;
  float _2536;
  int _2538;
  int _2539;
  int _2541;
  int _2542;
  float _2549;
  float _2550;
  float _2556;
  float _2557;
  float _2558;
  float _2560;
  float _2561;
  float _2562;
  float _2563;
  float _2567;
  float _2568;
  float _2569;
  float _2571;
  float _2572;
  float _2573;
  float _2574;
  float _2577;
  float _2580;
  float _2583;
  float _2591;
  float _2615;
  float _2619;
  float _2637;
  float _2638;
  float _2639;
  float _2645;
  float _2646;
  float _2647;
  float _2648;
  float _2649;
  bool _2650;
  float _2654;
  float _2670;
  float _2671;
  float _2676;
  float _2680;
  float _2681;
  float _2682;
  float _2684;
  float _2685;
  float _2686;
  float _2687;
  float _2688;
  float _2690;
  float _2692;
  float _2697;
  float _2698;
  float _2700;
  float _2715;
  float _2735;
  float _2742;
  float _2743;
  float _2744;
  float _2745;
  float _2750;
  float _2751;
  float _2752;
  float _2753;
  float _2755;
  float _2756;
  float _2757;
  float _2758;
  float _2762;
  float _2763;
  float _2764;
  float _2766;
  float _2767;
  float _2768;
  float _2769;
  float _2772;
  float _2775;
  float _2778;
  float _2780;
  float _2781;
  float _2782;
  float _2783;
  float _2790;
  float _2793;
  float _2801;
  bool _2804;
  bool _2805;
  bool _2806;
  bool _2807;
  float _2824;
  float _2833;
  float _2834;
  float _2835;
  float _2836;
  float _2840;
  float _2841;
  float _2842;
  float _2843;
  float _2845;
  float _2850;
  float _2854;
  float _2855;
  float _2856;
  float _2860;
  float _2864;
  float _2879;
  float _2883;
  float _2893;
  float _2897;
  float _2907;
  float _2915;
  float _2919;
  float _2920;
  float _2921;
  float _2929;
  float _2942;
  float _2943;
  float _2944;
  float _2945;
  float _2946;
  float _2947;
  float _2948;
  float _2950;
  float _2951;
  float _2952;
  float _2953;
  float _2955;
  float _2957;
  float _2959;
  float _2963;
  float _2964;
  float _2966;
  float _2980;
  float _2987;
  float4 _3016;
  float _3025;
  float _3027;
  float _3029;
  float _3030;
  float _3052;
  float _3075;
  float _3077;
  float _3078;
  float _3079;
  float _3080;
  float _3095;
  float _3096;
  float4 _3099;
  float4 _3104;
  float _3110;
  float _3114;
  float _3115;
  float _3116;
  float _3117;
  bool _3131;
  int _3156;
  int _3157;
  float _3159;
  float _3161;
  float _3162;
  float _3163;
  int _3168;
  int _3177;
  float _3180;
  float _3186;
  float _3188;
  float _3192;
  bool _3193;
  float _3194;
  float _3202;
  float _3203;
  float _3204;
  float _3206;
  bool _3207;
  int _3209;
  int _3211;
  int _3212;
  int _3231;
  uint _3236;
  int _3237;
  int _3239;
  float _3251;
  float _3254;
  float _3259;
  float _3260;
  float _3272;
  float _3273;
  float4 _3275;
  float4 _3280;
  float _3317;
  int _3344;
  int _3345;
  uint _3352;
  float _3385;
  float _3386;
  float _3387;
  float _3388;
  float _3401;
  float _3402;
  float _3403;
  float _3404;
  float _3407;
  float _3416;
  float _3418;
  uint4 _3420;
  float _3427;
  float _3430;
  float _3434;
  float _3437;
  float _3441;
  float _3445;
  float _3446;
  float _3447;
  float _3463;
  float _3464;
  float _3465;
  bool _3468;
  float _3484;
  float _3485;
  float _3486;
  float _3488;
  float _3494;
  float _3495;
  float _3496;
  float _3498;
  float _3499;
  float _3500;
  float _3501;
  float _3503;
  float _3504;
  float _3505;
  float _3506;
  float _3508;
  float _3509;
  float _3510;
  float _3511;
  float _3513;
  float _3514;
  float _3515;
  float _3516;
  float _3532;
  float _3539;
  float _3562;
  float _3563;
  float _3564;
  float _3566;
  int _3588;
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
  uint _3719;
  uint _3737;
  float _3738;
  float _3749;
  float _3750;
  float _3755;
  float _3771;
  float _3772;
  float _3782;
  float _3785;
  float _3792;
  float _3795;
  float _3798;
  float _3799;
  float _3801;
  float _3804;
  float _3805;
  float _3806;
  float _3807;
  float _3816;
  float _3820;
  float _3824;
  float _3826;
  float _3827;
  float _3828;
  float _3829;
  float _3834;
  float _3838;
  float _3839;
  float _3840;
  float _3845;
  float _3858;
  float _3860;
  float _3862;
  float _3864;
  float _3866;
  float _3868;
  float _3872;
  float _3875;
  float _3881;
  float _3883;
  float _3884;
  float _3885;
  float _3886;
  float _3888;
  float _3889;
  float _3890;
  float _3891;
  float _3893;
  float _3894;
  float _3895;
  float _3896;
  float _3898;
  float _3899;
  float _3900;
  float _3901;
  float _3913;
  float _3917;
  float _3921;
  float _3922;
  float _3923;
  float _3939;
  float _3940;
  float _3941;
  float _3942;
  float _3946;
  float _3947;
  float _3959;
  float _3960;
  float _3966;
  float _3967;
  float _3976;
  float _3978;
  float _3980;
  float _3981;
  float _3988;
  float _3995;
  float _4004;
  uint _4012;
  float _4016;
  float _4018;
  float _4020;
  float _4025;
  bool _4031;
  int _4032;
  float _4044;
  bool _4058;
  float _4060;
  float _4061;
  float _4062;
  float _4069;
  float _4081;
  float _4082;
  float _4088;
  float _4103;
  float _4109;
  float _4121;
  float _4122;
  float _4135;
  bool _4143;
  float _4148;
  float _4149;
  float _4150;
  float _4151;
  float _4152;
  int _4153;
  float _4174;
  float _4175;
  float _4176;
  float _4188;
  float _4189;
  float _4190;
  float _4193;
  float _4194;
  float _4205;
  bool _4221;
  float _4240;
  float4 _4250;
  float4 _4258;
  float4 _4265;
  float _4266;
  float _4267;
  float _4268;
  float _4269;
  float _4283;
  float _4284;
  float _4285;
  float4 _4293;
  float _4294;
  float _4295;
  float _4296;
  int _4303;
  int _4304;
  int _4305;
  int _4318;
  float _4325;
  float _4326;
  float _4327;
  float _4332;
  float _4333;
  float _4334;
  float _4341;
  float _4345;
  float _4374;
  float2 _4392;
  float4 _4422;
  float _4426;
  float4 _4437;
  uint4 _4445;
  float _4451;
  float _4454;
  float _4458;
  float _4462;
  float _4463;
  float _4464;
  float4 _4484;
  float _4490;
  float _4491;
  float _4492;
  float _4493;
  float _4495;
  float _4503;
  float _4504;
  float _4505;
  float _4506;
  float _4508;
  float _4535;
  float _4623;
  float _4636;
  float _4637;
  float _4638;
  float _4639;
  float _4640;
  float _4641;
  int __loop_jump_target = -1;
  _63 = (uint)(SV_Position.x);
  _64 = (uint)(SV_Position.y);
  _66 = __3__36__0__0__g_depthTranslucent.Load(int3(_63, _64, 0));  // [sem: _3__36__0__0__g_depthTranslucent_load]
  _69 = (TEXCOORD.x * 2.0f) + -1.0f;
  _71 = 1.0f - (TEXCOORD.y * 2.0f);
  _72 = max(1e-07f, _66.x);  // [sem: _3__36__0__0__g_depthTranslucent_load_derived]
  _74 = _invViewProjRelative[0].x;
  _75 = _invViewProjRelative[1].x;
  _76 = _invViewProjRelative[2].x;
  _77 = _invViewProjRelative[3].x;
  _79 = _invViewProjRelative[0].y;
  _80 = _invViewProjRelative[1].y;
  _81 = _invViewProjRelative[2].y;
  _82 = _invViewProjRelative[3].y;
  _84 = _invViewProjRelative[0].z;
  _85 = _invViewProjRelative[1].z;
  _86 = _invViewProjRelative[2].z;
  _87 = _invViewProjRelative[3].z;
  _89 = _invViewProjRelative[0].w;
  _90 = _invViewProjRelative[1].w;
  _91 = _invViewProjRelative[2].w;
  _92 = _invViewProjRelative[3].w;
  _108 = mad(_87, _72, mad(_82, _71, (_77 * _69))) + _92;
  _109 = (mad(_84, _72, mad(_79, _71, (_74 * _69))) + _89) / _108;
  _110 = (mad(_85, _72, mad(_80, _71, (_75 * _69))) + _90) / _108;
  _111 = (mad(_86, _72, mad(_81, _71, (_76 * _69))) + _91) / _108;
  _113 = _viewPos.x;
  _114 = _viewPos.y;
  _115 = _viewPos.z;
  _116 = _113 + _109;
  _117 = _114 + _110;
  _118 = _115 + _111;
  _120 = __3__36__0__0__g_character.Load(int3(_63, _64, 0));  // [sem: _3__36__0__0__g_character_load]
  _126 = __3__36__0__0__g_stencilTranslucent.Load(int3(_63, _64, 0));  // [sem: _3__36__0__0__g_stencilTranslucent_load]
  _128 = _126.x & 127;  // [sem: _3__36__0__0__g_stencilTranslucent_load_derived]
  if (_128 == 61) {
    _133 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticPointMirror, float2(TEXCOORD.x, TEXCOORD.y), 0.0f);
    _4617 = _133.x;
    _4618 = _133.y;
    _4619 = _133.z;
    _4620 = _133.w;  // [sem: _3__36__0__0__g_sceneColor_sampleLod_derived]
  } else {
    _140 = __3__36__0__0__g_baseColor.Load(int3(_63, _64, 0));  // [sem: _3__36__0__0__g_baseColor_load]
    _143 = __3__36__0__0__g_normal.Load(int3(_63, _64, 0));  // [sem: _3__36__0__0__g_normal_load]
    _149 = (float)((uint)((uint)(_140.w & 255)));  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _150 = _149 * 0.003921569f;
    _154 = (((int)((uint)((_143.w * 3.0f) + 0.5f))) == 1);  // [sem: _3__36__0__0__g_normal_load_derived]
    _164 = (saturate(_143.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _165 = (saturate(_143.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _166 = (saturate(_143.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _168 = rsqrt(dot(float3(_164, _165, _166), float3(_164, _165, _166)));  // [sem: invLength]
    _169 = _168 * _164;
    _170 = _168 * _165;
    _171 = _166 * _168;
    bool __defer_138_238 = false;
    if ((_126.x & 126) == 24) {
      _233 = rsqrt(dot(float3(_169, _170, _171), float3(_169, _170, _171)));  // [sem: invLength]
      _234 = _233 * _169;
      _235 = _233 * _170;
      _236 = _233 * _171;
      if (!(_128 == 24)) {
        _239 = _234;
        _240 = _235;
        _241 = _236;
        _242 = _150;
        __defer_138_238 = true;
      } else {
        _246 = _234;
        _247 = _235;
        _248 = _236;
        _249 = _150;
        _250 = 1.0f;
      }
    } else {
      _184 = (((float)((uint)((uint)(((uint)((uint)(_140.w)) >> 8) & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _185 = (_149 * 0.007843138f) + -1.0f;
      _188 = (_184 + _185) * 0.5f;
      _189 = (_184 - _185) * 0.5f;
      _193 = (1.0f - abs(_188)) - abs(_189);
      _195 = rsqrt(dot(float3(_188, _189, _193), float3(_188, _189, _193)));  // [sem: invLength]
      _196 = _195 * _188;
      _197 = _195 * _189;
      _198 = _195 * _193;
      _200 = select((_171 >= 0.0f), 1.0f, -1.0f);
      _203 = -0.0f - (1.0f / (_200 + _171));
      _205 = (_169 * _170) * _203;
      _217 = mad(_198, _169, mad(_197, _205, (((((_169 * _169) * _200) * _203) + 1.0f) * _196)));
      _221 = mad(_198, _170, mad(_197, (((_170 * _170) * _203) + _200), ((_196 * _200) * _205)));
      _225 = mad(_198, _171, mad(_197, (-0.0f - _170), (-0.0f - ((_200 * _169) * _196))));
      _227 = rsqrt(dot(float3(_217, _221, _225), float3(_217, _221, _225)));  // [sem: invLength]
      _239 = (_227 * _217);
      _240 = (_227 * _221);
      _241 = (_227 * _225);
      _242 = (((float)((uint)((uint)(_140.z & 255)))) * 0.003921569f);
      __defer_138_238 = true;
    }
    if (__defer_138_238) {
      _246 = _239;
      _247 = _240;
      _248 = _241;
      _249 = _242;
      _250 = select((_128 == 25), 0.6f, 0.0f);
    }
    _252 = (_128 == 29);
    _253 = or(_252, _154);
    _254 = select(_253, 1.0f, 0.0f);
    bool __defer_245_263 = false;
    if (_154) {
      if (_252) {
        _264 = select(((((int)((uint)(_249 * 255.0f))) & 128) != 0), 1.0f, 0.0f);
        __defer_245_263 = true;
      } else {
        _267 = 0.0f;
        _268 = false;
      }
    } else {
      if (_252) {
        _264 = 0.0f;
        __defer_245_263 = true;
      } else {
        _267 = 0.0f;
        _268 = false;
      }
    }
    if (__defer_245_263) {
      _267 = _264;
      _268 = (_247 < 0.0f);
    }
    _277 = sqrt(((_110 * _110) + (_109 * _109)) + (_111 * _111));
    _278 = max(1e-05f, _277);
    _279 = (-0.0f - _109) / _278;
    _280 = (-0.0f - _110) / _278;
    _281 = (-0.0f - _111) / _278;
    if (_252) {
      _284 = select(_268, 1.33f, 1.0f);
      _285 = select(_268, 1.0f, 1.33f);
      _287 = saturate(saturate(dot(float3(_246, _247, _248), float3(_279, _280, _281))));  // [sem: expr_sat]
      _288 = _284 / _285;
      _292 = (_288 * _288) * (1.0f - (_287 * _287));
      if (!(_292 >= 1.0f)) {
        _296 = sqrt(1.0f - _292);
        _297 = _287 * _284;
        _298 = _296 * _285;
        _301 = (_297 - _298) / (_298 + _297);
        _302 = _287 * _285;
        _303 = _296 * _284;
        _306 = (_302 - _303) / (_303 + _302);
        _312 = (((_306 * _306) + (_301 * _301)) * 0.5f);
      } else {
        _312 = 1.0f;
      }
      _313 = 1.0f - _312;
      if (_268) {
        _322 = _313;
        _323 = max(((5.0f - (saturate(_277 * 0.015625f) * 4.0f)) * _312), 1.0f);
      } else {
        _322 = _313;
        _323 = 1.0f;
      }
    } else {
      _322 = 1.0f;
      _323 = 1.0f;
    }
    _326 = (int)(floor(TEXCOORD.x));
    _327 = (int)(floor(TEXCOORD.y));
    _332 = abs(TEXCOORD.x - ((float)((int)(_326))));
    _333 = abs(TEXCOORD.y - ((float)((int)(_327))));
    _343 = _bufferSizeAndInvSize.x;
    _344 = _bufferSizeAndInvSize.y;
    _354 = ((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(((int)(_343 * select(((_326 & 1) == 0), _332, (1.0f - _332)))), ((int)(select(((_327 & 1) == 0), _333, (1.0f - _333)) * _344)), 0)))).x) & 16777215)))) * 5.960465e-08f;
    _355 = max(1e-07f, _354);
    _357 = _invViewProjRelative[0].x;
    _358 = _invViewProjRelative[1].x;
    _359 = _invViewProjRelative[2].x;
    _360 = _invViewProjRelative[3].x;
    _362 = _invViewProjRelative[0].y;
    _363 = _invViewProjRelative[1].y;
    _364 = _invViewProjRelative[2].y;
    _365 = _invViewProjRelative[3].y;
    _367 = _invViewProjRelative[0].z;
    _368 = _invViewProjRelative[1].z;
    _369 = _invViewProjRelative[2].z;
    _370 = _invViewProjRelative[3].z;
    _372 = _invViewProjRelative[0].w;
    _373 = _invViewProjRelative[1].w;
    _374 = _invViewProjRelative[2].w;
    _375 = _invViewProjRelative[3].w;
    _391 = mad(_370, _355, mad(_365, _71, (_360 * _69))) + _375;
    _392 = (mad(_367, _355, mad(_362, _71, (_357 * _69))) + _372) / _391;
    _393 = (mad(_368, _355, mad(_363, _71, (_358 * _69))) + _373) / _391;
    _394 = (mad(_369, _355, mad(_364, _71, (_359 * _69))) + _374) / _391;
    _396 = _nearFarProj.x;
    _397 = _396 / _72;
    _398 = _109 - _392;
    _399 = _110 - _393;
    _400 = _111 - _394;
    _406 = sqrt(((_399 * _399) + (_398 * _398)) + (_400 * _400));
    _407 = -0.0f - _279;
    _408 = -0.0f - _280;
    _409 = -0.0f - _281;
    _410 = dot(float3(_407, _408, _409), float3(_246, _247, _248));
    if (_410 < 0.0f) {
      _419 = _246;
      _420 = _247;
      _421 = _248;
      _422 = (-0.0f - _410);
      _423 = 1.0f;
      _424 = 1.33f;
    } else {
      _419 = (-0.0f - _246);
      _420 = (-0.0f - _247);
      _421 = (-0.0f - _248);
      _422 = _410;
      _423 = 1.33f;
      _424 = 1.0f;
    }
    _425 = _423 / _424;
    _430 = 1.0f - ((_425 * _425) * (1.0f - (_422 * _422)));
    if (!(_430 < 0.0f)) {
      _438 = (_425 * _422) - sqrt(_430);
      _446 = ((_438 * _419) + (_425 * _407));
      _447 = ((_438 * _420) + (_425 * _408));
      _448 = ((_438 * _421) + (_425 * _409));
    } else {
      _446 = 0.0f;
      _447 = 0.0f;
      _448 = 0.0f;
    }
    _455 = max(0.001f, sqrt(((_447 * _447) + (_446 * _446)) + (_448 * _448)));
    if (_254 < 0.5f) {
      _463 = ((_406 - _249) * _254) + _249;
      _467 = ((_446 / _455) * _463) + _109;
      _468 = ((_447 / _455) * _463) + _110;
      _469 = ((_448 / _455) * _463) + _111;
      _471 = _viewProjRelative[0].x;
      _472 = _viewProjRelative[1].x;
      _473 = _viewProjRelative[3].x;
      _475 = _viewProjRelative[0].y;
      _476 = _viewProjRelative[1].y;
      _477 = _viewProjRelative[3].y;
      _479 = _viewProjRelative[0].z;
      _480 = _viewProjRelative[1].z;
      _481 = _viewProjRelative[3].z;
      _483 = _viewProjRelative[0].w;
      _484 = _viewProjRelative[1].w;
      _485 = _viewProjRelative[3].w;
      _497 = mad(_481, _469, mad(_477, _468, (_473 * _467))) + _485;
      _539 = ((((mad(_479, _469, mad(_475, _468, (_471 * _467))) + _483) / _497) * 0.5f) + 0.5f);
      _540 = (0.5f - (((mad(_480, _469, mad(_476, _468, (_472 * _467))) + _484) / _497) * 0.5f));
    } else {
      _506 = select((_171 >= 0.0f), 1.0f, -1.0f);
      _509 = -0.0f - (1.0f / (_506 + _171));
      _511 = (_169 * _170) * _509;
      _533 = saturate(_406 * 5.0f) * (0.33000004f / (_397 + 1.0f));  // [sem: expr_sat]
      _539 = ((_533 * min(max(dot(float3(_246, _247, _248), float3(((((_169 * _169) * _506) * _509) + 1.0f), (_511 * _506), (-0.0f - (_506 * _169)))), -0.2f), 0.2f)) + TEXCOORD.x);
      _540 = ((_533 * min(max(dot(float3(_246, _247, _248), float3(_511, (((_170 * _170) * _509) + _506), (-0.0f - _170))), -0.2f), 0.2f)) + TEXCOORD.y);
    }
    _544 = dot(float3(_246, _247, _248), float3(_279, _280, _281));
    _546 = abs(_544) + 0.001f;
    _550 = _109 - ((_279 * _249) / _546);
    _551 = _110 - ((_280 * _249) / _546);
    _552 = _111 - ((_281 * _249) / _546);
    _555 = (int)(floor(_539));
    _556 = (int)(floor(_540));
    _561 = abs(_539 - ((float)((int)(_555))));
    _562 = abs(_540 - ((float)((int)(_556))));
    _575 = __3__36__0__0__g_depthOpaque.Load(int3(((int)(select(((_555 & 1) == 0), _561, (1.0f - _561)) * _343)), ((int)(select(((_556 & 1) == 0), _562, (1.0f - _562)) * _344)), 0));
    _582 = (_128 == 24);
    [branch]
    if (_582) {
      _591 = __3__36__0__0__g_waterNormalDepth.Load(int3(((int)((_539 * _343) + 0.5f)), ((int)((_540 * _344) + 0.5f)), 0));
      _599 = select(and((_591.x != 0), (_591.y != 0)), _591.y, _575.x);
      _600 = _591.x;  // [sem: _3__36__0__0__g_waterNormalDepth_load_derived]
      _601 = _591.y;  // [sem: _3__36__0__0__g_waterNormalDepth_load_derived]
    } else {
      _599 = _575.x;
      _600 = 0;  // [sem: _3__36__0__0__g_waterNormalDepth_load_derived]
      _601 = 0;  // [sem: _3__36__0__0__g_waterNormalDepth_load_derived]
    }
    _604 = ((float)((uint)((uint)(_599 & 16777215)))) * 5.960465e-08f;
    _606 = (_539 * 2.0f) + -1.0f;
    _608 = 1.0f - (_540 * 2.0f);
    _609 = max(1e-07f, _604);
    _625 = mad(_370, _609, mad(_365, _608, (_606 * _360))) + _375;
    if (!(!(_604 >= _66.x))) {
      _632 = TEXCOORD.x;
      _633 = TEXCOORD.y;
      _634 = _354;
      _635 = _392;
      _636 = _393;
      _637 = _394;
    } else {
      _632 = _539;
      _633 = _540;
      _634 = _604;
      _635 = ((mad(_367, _609, mad(_362, _608, (_606 * _357))) + _372) / _625);
      _636 = ((mad(_368, _609, mad(_363, _608, (_606 * _358))) + _373) / _625);
      _637 = ((mad(_369, _609, mad(_364, _608, (_606 * _359))) + _374) / _625);
    }
    _648 = __3__36__0__0__g_extinction.Load(int3(_63, _64, 0));  // [sem: _3__36__0__0__g_extinction_load]
    _653 = _648.w * 10.0f;  // [sem: _3__36__0__0__g_extinction_load_derived]
    _666 = _653 / (((max(0.001f, _648.x) + -1.0f) * _250) + 1.0f);
    _667 = _653 / (((max(0.001f, _648.y) + -1.0f) * _250) + 1.0f);
    _668 = _653 / (((max(0.001f, _648.z) + -1.0f) * _250) + 1.0f);
    _669 = _666 * _648.x;
    _670 = _667 * _648.y;
    _671 = _668 * _648.z;
    _684 = ((_667 * 0.33951f) + (_666 * 0.61312f)) + (_668 * 0.04737f);
    _685 = ((_667 * 0.91636f) + (_666 * 0.0702f)) + (_668 * 0.01345f);
    _686 = ((_667 * 0.10958f) + (_666 * 0.02062f)) + (_668 * 0.8698f);
    _699 = ((_670 * 0.33951f) + (_669 * 0.61312f)) + (_671 * 0.04737f);
    _700 = ((_670 * 0.91636f) + (_669 * 0.0702f)) + (_671 * 0.01345f);
    _701 = ((_670 * 0.10958f) + (_669 * 0.02062f)) + (_671 * 0.8698f);
    _703 = _viewPos.x;
    _704 = _viewPos.y;
    _705 = -0.0f - _704;
    _706 = _viewPos.z;
    _707 = _116 - _703;
    _708 = _117 - _704;
    _709 = _118 - _706;
    _711 = _dynmaicShadowSizeAndInvSize.y;
    _712 = _dynmaicShadowSizeAndInvSize.z;
    _713 = _dynmaicShadowSizeAndInvSize.w;
    _715 = _dynamicShadowProjRelativeTexScale[1][0].x;
    _716 = _dynamicShadowProjRelativeTexScale[1][1].x;
    _717 = _dynamicShadowProjRelativeTexScale[1][2].x;
    _719 = _dynamicShadowProjRelativeTexScale[1][0].y;
    _720 = _dynamicShadowProjRelativeTexScale[1][1].y;
    _721 = _dynamicShadowProjRelativeTexScale[1][2].y;
    _723 = _dynamicShadowProjRelativeTexScale[1][0].z;
    _724 = _dynamicShadowProjRelativeTexScale[1][1].z;
    _725 = _dynamicShadowProjRelativeTexScale[1][2].z;
    _727 = _dynamicShadowProjRelativeTexScale[1][0].w;
    _728 = _dynamicShadowProjRelativeTexScale[1][1].w;
    _729 = _dynamicShadowProjRelativeTexScale[1][2].w;
    _741 = mad(_725, _709, mad(_721, _708, (_717 * _707))) + _729;
    _743 = _frameNumber.x;
    _744 = (float)((uint)((uint)(_64)));
    _746 = (float)((uint)((uint)(_63)));
    _756 = (uint)((uint)((((int)((uint)((uint)((uint)(_743)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_743)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_743)) >> 5) + (int)(-939442524)))) + (uint)((uint)((_343 * _744) + _746));
    _764 = (uint)((uint)((((int)((uint)((uint)((uint)(_756)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_756)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_756)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_743));
    _772 = (uint)((uint)((((int)((uint)((uint)((uint)(_764)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_764)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_764)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_756));
    _780 = (uint)((uint)((((int)((uint)((uint)((uint)(_772)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_772)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_772)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_764));
    _788 = (uint)((uint)((((int)((uint)((uint)((uint)(_780)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_780)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_780)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_772));
    _796 = (uint)((uint)((((int)((uint)((uint)((uint)(_788)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_788)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_788)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_780));
    _804 = (uint)((uint)((((int)((uint)((uint)((uint)(_796)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_796)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_796)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_788));
    _812 = (uint)((uint)((((int)((uint)((uint)((uint)(_804)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_804)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_804)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_796));
    _820 = (uint)((uint)((((int)((uint)((uint)((uint)(_812)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_812)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_812)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_804));
    _828 = (uint)((uint)((((int)((uint)((uint)((uint)(_820)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_820)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_820)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_812));
    _836 = (uint)((uint)((((int)((uint)((uint)((uint)(_828)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_828)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_828)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_820));
    _844 = (uint)((uint)((((int)((uint)((uint)((uint)(_836)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_836)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_836)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_828));
    _852 = (uint)((uint)((((int)((uint)((uint)((uint)(_844)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_844)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_844)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_836));
    _860 = (uint)((uint)((((int)((uint)((uint)((uint)(_852)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_852)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_852)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_844));
    _868 = (uint)((uint)((((int)((uint)((uint)((uint)(_860)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_860)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_860)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_852));
    _876 = (uint)((uint)((((int)((uint)((uint)((uint)(_868)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_868)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_868)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_860));
    _878 = ((_868 & 16777215) == 0);
    if (_878) {
      _889 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_876)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_876)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_876)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_868))));
    } else {
      _889 = _868;
    }
    _904 = (mad(_723, _709, mad(_719, _708, (_715 * _707))) + _727) + (((_712 * 9.834767e-08f) * ((float)((uint)((uint)(((int)((uint)((uint)(_889)) * (uint)(48271))) & 16777215))))) - (_712 * 0.82500005f));
    _905 = (mad(_724, _709, mad(_720, _708, (_716 * _707))) + _728) + (((_713 * 9.834767e-08f) * ((float)((uint)((uint)(((int)((uint)((uint)(_889)) * (uint)(-1964877855))) & 16777215))))) - (_713 * 0.82500005f));
    _906 = 4.0f / _711;
    _907 = 1.0f - _906;
    if (!or(or((!(_904 >= _906)), (!(_904 <= _907))), (!(_905 <= _907)))) {
      _918 = and((_741 >= -1.0f), and((_741 <= 1.0f), (_905 >= _906)));
      _925 = select(_918, _904, 0.0f);
      _926 = select(_918, _905, 0.0f);
      _927 = select(_918, _741, 0.0f);
      _928 = select(_918, 2e-05f, 0.0f);
      _929 = ((int)(uint)(_918));
    } else {
      _925 = 0.0f;
      _926 = 0.0f;
      _927 = 0.0f;
      _928 = 0.0f;
      _929 = 0;
    }
    _931 = _dynamicShadowProjRelativeTexScale[0][0].x;
    _932 = _dynamicShadowProjRelativeTexScale[0][1].x;
    _933 = _dynamicShadowProjRelativeTexScale[0][2].x;
    _935 = _dynamicShadowProjRelativeTexScale[0][0].y;
    _936 = _dynamicShadowProjRelativeTexScale[0][1].y;
    _937 = _dynamicShadowProjRelativeTexScale[0][2].y;
    _939 = _dynamicShadowProjRelativeTexScale[0][0].z;
    _940 = _dynamicShadowProjRelativeTexScale[0][1].z;
    _941 = _dynamicShadowProjRelativeTexScale[0][2].z;
    _943 = _dynamicShadowProjRelativeTexScale[0][0].w;
    _944 = _dynamicShadowProjRelativeTexScale[0][1].w;
    _945 = _dynamicShadowProjRelativeTexScale[0][2].w;
    _957 = mad(_941, _709, mad(_937, _708, (_933 * _707))) + _945;
    if (_878) {
      _968 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_876)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_876)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_876)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_868))));
    } else {
      _968 = _868;
    }
    _983 = (mad(_939, _709, mad(_935, _708, (_931 * _707))) + _943) + (((_712 * 1.9669534e-07f) * ((float)((uint)((uint)(((int)((uint)((uint)(_968)) * (uint)(48271))) & 16777215))))) - (_712 * 1.6500001f));
    _984 = (mad(_940, _709, mad(_936, _708, (_932 * _707))) + _944) + (((_713 * 1.9669534e-07f) * ((float)((uint)((uint)(((int)((uint)((uint)(_968)) * (uint)(-1964877855))) & 16777215))))) - (_713 * 1.6500001f));
    if (!or(or((!(_983 >= _906)), (!(_983 <= _907))), (!(_984 <= _907)))) {
      _995 = and((_957 >= -1.0f), and((_957 <= 1.0f), (_984 >= _906)));
      _1004 = select(_995, _983, _925);
      _1005 = select(_995, _984, _926);
      _1006 = select(_995, _957, _927);
      _1007 = select(_995, 5e-06f, _928);
      _1008 = select(_995, 1, _929);
      _1009 = select(_995, 1, _929);
      _1010 = select(_995, 0, _929);
    } else {
      _1004 = _925;
      _1005 = _926;
      _1006 = _927;
      _1007 = _928;
      _1008 = _929;
      _1009 = _929;
      _1010 = _929;
    }
    _1011 = (_1009 == 0);
    [branch]
    if (_1011) {
      _1014 = _shadowSizeAndInvSize.y;
      _1015 = _shadowSizeAndInvSize.z;
      _1016 = _shadowSizeAndInvSize.w;
      _1018 = _staticShadowPosition[1].x;
      _1019 = _staticShadowPosition[1].y;
      _1020 = _staticShadowPosition[1].z;
      _1021 = _116 - _1018;
      _1022 = _117 - _1019;
      _1023 = _118 - _1020;
      _1025 = _shadowProjRelativeTexScale[1][0].x;
      _1026 = _shadowProjRelativeTexScale[1][1].x;
      _1027 = _shadowProjRelativeTexScale[1][2].x;
      _1029 = _shadowProjRelativeTexScale[1][0].y;
      _1030 = _shadowProjRelativeTexScale[1][1].y;
      _1031 = _shadowProjRelativeTexScale[1][2].y;
      _1033 = _shadowProjRelativeTexScale[1][0].z;
      _1034 = _shadowProjRelativeTexScale[1][1].z;
      _1035 = _shadowProjRelativeTexScale[1][2].z;
      _1037 = _shadowProjRelativeTexScale[1][0].w;
      _1038 = _shadowProjRelativeTexScale[1][1].w;
      _1039 = _shadowProjRelativeTexScale[1][2].w;
      _1051 = mad(_1035, _1023, mad(_1031, _1022, (_1027 * _1021))) + _1039;
      if (_878) {
        _1062 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_876)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_876)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_876)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_868))));
      } else {
        _1062 = _868;
      }
      _1063 = _1015 * 2.0f;
      _1064 = _1016 * 2.0f;
      _1071 = _1015 * 2.3841858e-07f;
      _1073 = _1016 * 2.3841858e-07f;
      _1077 = (mad(_1033, _1023, mad(_1029, _1022, (_1025 * _1021))) + _1037) + ((((float)((uint)((uint)(((int)((uint)((uint)(_1062)) * (uint)(48271))) & 16777215)))) * _1071) - _1063);
      _1078 = (mad(_1034, _1023, mad(_1030, _1022, (_1026 * _1021))) + _1038) + ((((float)((uint)((uint)(((int)((uint)((uint)(_1062)) * (uint)(-1964877855))) & 16777215)))) * _1073) - _1064);
      _1079 = 2.0f / _1014;
      _1080 = 1.0f - _1079;
      if (!or(or((!(_1077 >= _1079)), (!(_1077 <= _1080))), (!(_1078 <= _1080)))) {
        _1091 = and((_1051 >= 0.0001f), and((_1051 <= 1.0f), (_1078 >= _1079)));
        _1099 = select(_1091, _1077, _1004);
        _1100 = select(_1091, _1078, _1005);
        _1101 = select(_1091, _1051, _1006);
        _1102 = select(_1091, 0.0002f, _1007);
        _1103 = select(_1091, 1, _1008);
        _1104 = select(_1091, 1, _1010);
      } else {
        _1099 = _1004;
        _1100 = _1005;
        _1101 = _1006;
        _1102 = _1007;
        _1103 = _1008;
        _1104 = _1010;
      }
      _1106 = _staticShadowPosition[0].x;
      _1107 = _staticShadowPosition[0].y;
      _1108 = _staticShadowPosition[0].z;
      _1109 = _116 - _1106;
      _1110 = _117 - _1107;
      _1111 = _118 - _1108;
      _1113 = _shadowProjRelativeTexScale[0][0].x;
      _1114 = _shadowProjRelativeTexScale[0][1].x;
      _1115 = _shadowProjRelativeTexScale[0][2].x;
      _1117 = _shadowProjRelativeTexScale[0][0].y;
      _1118 = _shadowProjRelativeTexScale[0][1].y;
      _1119 = _shadowProjRelativeTexScale[0][2].y;
      _1121 = _shadowProjRelativeTexScale[0][0].z;
      _1122 = _shadowProjRelativeTexScale[0][1].z;
      _1123 = _shadowProjRelativeTexScale[0][2].z;
      _1125 = _shadowProjRelativeTexScale[0][0].w;
      _1126 = _shadowProjRelativeTexScale[0][1].w;
      _1127 = _shadowProjRelativeTexScale[0][2].w;
      _1139 = mad(_1123, _1111, mad(_1119, _1110, (_1115 * _1109))) + _1127;
      if (_878) {
        _1150 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_876)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_876)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_876)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_868))));
      } else {
        _1150 = _868;
      }
      _1161 = (mad(_1121, _1111, mad(_1117, _1110, (_1113 * _1109))) + _1125) + ((((float)((uint)((uint)(((int)((uint)((uint)(_1150)) * (uint)(48271))) & 16777215)))) * _1071) - _1063);
      _1162 = (mad(_1122, _1111, mad(_1118, _1110, (_1114 * _1109))) + _1126) + ((((float)((uint)((uint)(((int)((uint)((uint)(_1150)) * (uint)(-1964877855))) & 16777215)))) * _1073) - _1064);
      if (!or(or((!(_1161 >= _1079)), (!(_1161 <= _1080))), (!(_1162 <= _1080)))) {
        _1173 = and((_1139 >= 0.0001f), and((_1139 <= 1.0f), (_1162 >= _1079)));
        _1181 = select(_1173, _1161, _1099);
        _1182 = select(_1173, _1162, _1100);
        _1183 = select(_1173, _1139, _1101);
        _1184 = select(_1173, 0.0002f, _1102);
        _1185 = select(_1173, 1, _1103);
        _1186 = select(_1173, 0, _1104);
      } else {
        _1181 = _1099;
        _1182 = _1100;
        _1183 = _1101;
        _1184 = _1102;
        _1185 = _1103;
        _1186 = _1104;
      }
    } else {
      _1181 = _1004;
      _1182 = _1005;
      _1183 = _1006;
      _1184 = _1007;
      _1185 = _1008;
      _1186 = _1010;
    }
    [branch]
    if (!(_1185 == 0)) {
      _1189 = _1183 - _1184;
      _1190 = (float)((uint)((uint)(_1186)));
      if (_1011) {
        _1205 = saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1181, _1182, _1190), _1189)).x));
      } else {
        _1205 = saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1181, _1182, _1190), _1189)).x));
      }
    } else {
      _1205 = 1.0f;  // [sem: expr_sat]
    }
    _1207 = _terrainShadowProjRelativeTexScale[0].x;
    _1208 = _terrainShadowProjRelativeTexScale[1].x;
    _1209 = _terrainShadowProjRelativeTexScale[2].x;
    _1211 = _terrainShadowProjRelativeTexScale[0].y;
    _1212 = _terrainShadowProjRelativeTexScale[1].y;
    _1213 = _terrainShadowProjRelativeTexScale[2].y;
    _1215 = _terrainShadowProjRelativeTexScale[0].z;
    _1216 = _terrainShadowProjRelativeTexScale[1].z;
    _1217 = _terrainShadowProjRelativeTexScale[2].z;
    _1219 = _terrainShadowProjRelativeTexScale[0].w;
    _1220 = _terrainShadowProjRelativeTexScale[1].w;
    _1221 = _terrainShadowProjRelativeTexScale[2].w;
    _1225 = mad(_1215, _709, mad(_1211, _708, (_1207 * _707))) + _1219;
    _1229 = mad(_1216, _709, mad(_1212, _708, (_1208 * _707))) + _1220;
    _1233 = mad(_1217, _709, mad(_1213, _708, (_1209 * _707))) + _1221;
    if (saturate(_1225) == _1225) {
      if (and((_1233 >= 0.0001f), and((_1233 <= 1.0f), (saturate(_1229) == _1229)))) {
        _1248 = frac((_1225 * 1024.0f) + -0.5f);
        _1252 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_1225, _1229));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
        _1257 = _1233 + -0.005f;
        _1262 = select((_1252.w > _1257), 1.0f, 0.0f);
        _1264 = select((_1252.x > _1257), 1.0f, 0.0f);
        _1271 = ((select((_1252.z > _1257), 1.0f, 0.0f) - _1262) * _1248) + _1262;
        _1277 = saturate((((((select((_1252.y > _1257), 1.0f, 0.0f) - _1264) * _1248) + _1264) - _1271) * frac((_1229 * 1024.0f) + -0.5f)) + _1271);
      } else {
        _1277 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _1277 = 1.0f;  // [sem: expr_sat]
    }
    _1280 = _sunDirection.y;
    _1281 = (_1280 > 0.0f);
    bool __branch_chain_1276;
    if (_1281) {
      __branch_chain_1276 = true;
    } else {
      _1284 = _moonDirection.y;
      if (_1280 > _1284) {
        __branch_chain_1276 = true;
      } else {
        __branch_chain_1276 = false;
      }
    }
    if (__branch_chain_1276) {
      _1287 = _sunDirection.x;
      _1288 = _sunDirection.z;
      _1293 = _1287;
      _1294 = _1280;
      _1295 = _1288;
    } else {
      _1290 = _moonDirection.x;
      _1291 = _moonDirection.z;
      _1293 = _1290;
      _1294 = _1284;
      _1295 = _1291;
    }
    bool __defer_1292_1300 = false;
    if (_1281) {
      __defer_1292_1300 = true;
    } else {
      _1298 = _moonDirection.y;
      if (_1280 > _1298) {
        __defer_1292_1300 = true;
      } else {
        _1334 = _precomputedAmbient7.w;
        _1336 = _underwaterLightExtinction;
        if (!(_1336 == 0.0f)) {
          _1340 = _atmosphereSeaBaseline;
          _1341 = _underwaterExtinctionStartDepth;
          _1344 = _underwaterExtinctionEndDepth;
          _1349 = saturate(((_705 - _1341) + _1340) / (_1344 - _1341));  // [sem: expr_sat]
        } else {
          _1349 = 0.0f;  // [sem: expr_sat]
        }
        _1351 = _underwatertExtinctionScale.x;
        _1356 = _exposure0.x;
        _1358 = _inverseExposureBoostMax;
        _1364 = _moonDirection.x;
        _1365 = _moonDirection.z;
        _1366 = _sunDirection.x;
        _1367 = _sunDirection.z;
        _1373 = ((exp2(((-0.0f - ((_1336 * _1349) * _1351)) / min(_1358, max(1.0f, _1356))) * 1.442695f) * _1334) * (0.5f - (dot(float3(_1366, _1280, _1367), float3(_1364, _1298, _1365)) * 0.5f)));
      }
    }
    if (__defer_1292_1300) {
      _1302 = _precomputedAmbient7.y;
      _1304 = _underwaterLightExtinction;
      if (!(_1304 == 0.0f)) {
        _1308 = _atmosphereSeaBaseline;
        _1309 = _underwaterExtinctionStartDepth;
        _1312 = _underwaterExtinctionEndDepth;
        _1317 = saturate(((_705 - _1309) + _1308) / (_1312 - _1309));  // [sem: expr_sat]
      } else {
        _1317 = 0.0f;  // [sem: expr_sat]
      }
      _1319 = _underwatertExtinctionScale.x;
      _1324 = _exposure0.x;
      _1326 = _inverseExposureBoostMax;
      _1373 = (exp2(((-0.0f - ((_1304 * _1317) * _1319)) / min(_1326, max(1.0f, _1324))) * 1.442695f) * _1302);
    }
    _1375 = _earthRadius;
    _1376 = _1375 + _117;
    _1382 = sqrt(((_118 * _118) + (_116 * _116)) + (_1376 * _1376));
    _1387 = dot(float3((_116 / _1382), (_1376 / _1382), (_118 / _1382)), float3(_1293, _1294, _1295));
    _1389 = _atmosphereThickness;
    _1393 = min(max(((_1382 - _1375) / _1389), 16.0f), (_1389 + -16.0f));
    _1401 = max(_1393, 0.0f);
    _1408 = (-0.0f - sqrt((_1401 + (_1375 * 2.0f)) * _1401)) / (_1401 + _1375);
    if (_1387 > _1408) {
      _1431 = ((exp2(log2(saturate((_1387 - _1408) / (1.0f - _1408))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _1431 = ((exp2(log2(saturate((_1408 - _1387) / (_1408 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    _1436 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_1393 + -16.0f) / (_1389 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _1431), 0.0f);
    _1440 = _rayleighScatteringColor;
    _1453 = _mieAerosolDensity;
    _1454 = _mieAerosolAbsorption;
    _1458 = ((_1436.y * 2e-05f) * _1453) * (_1454 + 1.0f);
    _1460 = _ozoneRatio;
    _1476 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_1440)) >> 16) & 255)))) * 1.9607843e-07f) + (_1460 * 2.0556001e-06f)) * _1436.x) + _1458) * -1.442695f);
    _1477 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_1440)) >> 8) & 255)))) * 1.9607843e-07f) + (_1460 * 4.9788005e-06f)) * _1436.x) + _1458) * -1.442695f);
    _1478 = exp2(((((_1460 * 2.1360002e-07f) + (((float)((uint)((uint)(_1440 & 255)))) * 1.9607843e-07f)) * _1436.x) + _1458) * -1.442695f);
    _1497 = sqrt((_707 * _707) + (_709 * _709));
    _1499 = _cloudAltitude;
    _1504 = _1499 - (max(((_1497 * _1497) + -400000.0f), 0.0f) * 1e-06f);
    _1512 = _cloudThickness;
    _1516 = (_1512 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_1294 > 0.0f))) - (int)((int)(uint)((int)(_1294 < 0.0f)))))) * 0.5f))) + _1504;
    if (_117 < _1504) {
      _1519 = dot(float3(0.0f, 1.0f, 0.0f), float3(_1293, _1294, _1295));
      _1525 = select((abs(_1519) < 1e-08f), 1e+08f, ((_1516 - dot(float3(0.0f, 1.0f, 0.0f), float3(_116, _117, _118))) / _1519));
      _1531 = ((_1525 * _1293) + _116);
      _1532 = _1516;
      _1533 = ((_1525 * _1295) + _118);
    } else {
      _1531 = _116;
      _1532 = _117;
      _1533 = _118;
    }
    _1546 = _cloudScatteringCoefficient;
    _1547 = _distanceScale;
    _1555 = saturate(abs(_1294) * 4.0f);  // [sem: expr_sat]
    _1557 = (_1555 * _1555) * exp2(((_1547 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3((((_1531 - _703) * 5e-05f) + 0.5f), ((_1532 - _1499) / _1512), (((_1533 - _706) * 5e-05f) + 0.5f)), 0.0f)).x)) * (_1546 / _1547));
    _1564 = ((1.0f - _1557) * saturate(((_117 - _1499) - _1512) * 0.1f)) + _1557;
    _1566 = _cubemapViewPosRelative.w;
    _1568 = _1566 * (_1373 * min(_1205, _1277));
    _1570 = (_1568 * (((_1477 * 0.33951f) + (_1476 * 0.61312f)) + (_1478 * 0.04737f))) * _1564;
    _1572 = (_1568 * (((_1477 * 0.91636f) + (_1476 * 0.0702f)) + (_1478 * 0.01345f))) * _1564;
    _1574 = (_1568 * (((_1477 * 0.10958f) + (_1476 * 0.02062f)) + (_1478 * 0.8698f))) * _1564;
    _1576 = 0;
    while(true) {
      _1578 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1576) + (int)(20)))];
      _1579 = _1578.x;
      _1580 = _1578.y;
      _1581 = _1578.z;
      _1582 = _1578.w;
      _1596 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
      _1597 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
      _1598 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
      _1606 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1576) + (int)(36)))];
      _1607 = _1606.x;
      _1608 = _1606.y;
      _1609 = _1606.z;
      _1616 = (int)(floor(((_1596 + _109) * _1582) + _1607));
      _1617 = (int)(floor(((_1597 + _110) * _1582) + _1608));
      _1618 = (int)(floor(((_1598 + _111) * _1582) + _1609));
      if (!and(and(and(((int)_1616 >= (int)((int)(_1579 + -63.0f))), ((int)_1616 < (int)((int)(_1579 + 63.0f)))), and(((int)_1617 >= (int)((int)(_1580 + -31.0f))), ((int)_1617 < (int)((int)(_1580 + 31.0f))))), and(((int)_1618 >= (int)((int)(_1581 + -63.0f))), ((int)_1618 < (int)((int)(_1581 + 63.0f)))))) {
        _1631 = (int)(_1576) + (int)(1);
        if ((uint)_1631 < (uint)8) {
          _1576 = _1631;
          continue;
        } else {
          _1634 = -10000;
        }
      } else {
        _1634 = _1576;
      }
      break;
      break;
    }
    if ((uint)_1634 < (uint)3) {
      _1638 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.x;
      _1639 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.y;
      _1640 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.z;
      _1645 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x;
      _1646 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y;
      _1647 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z;
      _1648 = (_1638 * _109) + _1645;
      _1649 = (_1639 * _110) + _1646;
      _1650 = (_1640 * _111) + _1647;
      _1654 = 1.0f / ((float)((uint)((uint)(1) << (_1634 & 31))));
      _1655 = _1648 * _1654;
      _1656 = _1649 * _1654;
      _1658 = frac(_1650 * _1654);
      _1667 = ((((float)((uint)((uint)((uint)(_1634)) * (uint)(66)))) + 1.0f) + ((select((_1658 < 0.0f), 1.0f, 0.0f) + _1658) * 64.0f)) * 0.003787879f;
      _1670 = __3__36__0__1__g_indirectCacheVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1655, _1656, _1667), 0.0f);
      _1676 = __3__36__0__1__g_indirectCacheChromaVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1655, _1656, _1667), 0.0f);
      _1692 = (max(0.0f, ((sqrt(((_1670.y * _1670.y) + (_1670.z * _1670.z)) + (_1670.w * _1670.w)) * 1.0233277f) + (_1670.x * 0.88622755f))) * 1.3333309f) - (_1676.y * 0.5f);
      _1695 = _1692 - (_1676.x * 0.5f);
      _1697 = max(0.0f, (_1695 + _1676.x));
      _1698 = max(0.0f, (_1692 + _1676.y));
      _1699 = max(0.0f, _1695);
      [branch]
      if (and((_1676.z == 0.0f), and(and((_1697 == 0.0f), (_1698 == 0.0f)), (_1699 == 0.0f)))) {
        _1709 = min((int)(3), (int)(((int)(_1634) + (int)(1))));
        if ((uint)_1709 < (uint)8) {
          _1713 = _1709;
          while(true) {
            _1715 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_1713)) + (uint)(20)))];
            _1716 = _1715.x;
            _1717 = _1715.y;
            _1718 = _1715.z;
            _1719 = _1715.w;
            _1733 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
            _1734 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
            _1735 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
            _1743 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_1713)) + (uint)(36)))];
            _1744 = _1743.x;
            _1745 = _1743.y;
            _1746 = _1743.z;
            _1753 = (int)(floor(((_1733 + _109) * _1719) + _1744));
            _1754 = (int)(floor(((_1734 + _110) * _1719) + _1745));
            _1755 = (int)(floor(((_1735 + _111) * _1719) + _1746));
            if (!and(and(and(((int)_1753 >= (int)((int)(_1716 + -63.0f))), ((int)_1753 < (int)((int)(_1716 + 63.0f)))), and(((int)_1754 >= (int)((int)(_1717 + -31.0f))), ((int)_1754 < (int)((int)(_1717 + 31.0f))))), and(((int)_1755 >= (int)((int)(_1718 + -63.0f))), ((int)_1755 < (int)((int)(_1718 + 63.0f)))))) {
              _1768 = (int)(_1713) + (int)(1);
              if ((uint)_1768 < (uint)8) {
                _1713 = _1768;
                continue;
              } else {
                _1771 = -10000;
              }
            } else {
              _1771 = _1713;
            }
            _1773 = _1771;
            break;
          }
        } else {
          _1773 = -10000;
        }
        if ((uint)_1773 < (uint)4) {
          _1779 = 1.0f / ((float)((uint)((uint)(1) << (_1773 & 31))));
          _1780 = _1779 * _1648;
          _1781 = _1779 * _1649;
          _1783 = frac(_1779 * _1650);
          _1792 = ((((float)((uint)((uint)((uint)(_1773)) * (uint)(66)))) + 1.0f) + ((select((_1783 < 0.0f), 1.0f, 0.0f) + _1783) * 64.0f)) * 0.003787879f;
          _1793 = __3__36__0__1__g_indirectCacheVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1780, _1781, _1792), 0.0f);
          _1798 = __3__36__0__1__g_indirectCacheChromaVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1780, _1781, _1792), 0.0f);
          _1814 = (max(0.0f, ((sqrt(((_1793.y * _1793.y) + (_1793.z * _1793.z)) + (_1793.w * _1793.w)) * 1.0233277f) + (_1793.x * 0.88622755f))) * 1.3333309f) - (_1798.y * 0.5f);
          _1817 = _1814 - (_1798.x * 0.5f);
          _1819 = max(0.0f, (_1817 + _1798.x));
          _1820 = max(0.0f, (_1814 + _1798.y));
          _1821 = max(0.0f, _1817);
          if (and((_1798.z == 0.0f), and(and((_1819 == 0.0f), (_1820 == 0.0f)), (_1821 == 0.0f)))) {
            _1831 = 3;
            while(true) {
              _1833 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1831) + (int)(20)))];
              _1834 = _1833.x;
              _1835 = _1833.y;
              _1836 = _1833.z;
              _1837 = _1833.w;
              _1851 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
              _1852 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
              _1853 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
              _1861 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1831) + (int)(36)))];
              _1862 = _1861.x;
              _1863 = _1861.y;
              _1864 = _1861.z;
              _1871 = (int)(floor(((_1851 + _109) * _1837) + _1862));
              _1872 = (int)(floor(((_1852 + _110) * _1837) + _1863));
              _1873 = (int)(floor(((_1853 + _111) * _1837) + _1864));
              if (!and(and(and(((int)_1871 >= (int)((int)(_1834 + -63.0f))), ((int)_1871 < (int)((int)(_1834 + 63.0f)))), and(((int)_1872 >= (int)((int)(_1835 + -31.0f))), ((int)_1872 < (int)((int)(_1835 + 31.0f))))), and(((int)_1873 >= (int)((int)(_1836 + -63.0f))), ((int)_1873 < (int)((int)(_1836 + 63.0f)))))) {
                _1886 = (int)(_1831) + (int)(1);
                if ((uint)_1886 < (uint)8) {
                  _1831 = _1886;
                  continue;
                } else {
                  _1889 = -10000;
                }
              } else {
                _1889 = _1831;
              }
              break;
              break;
            }
            _1893 = 1.0f / ((float)((uint)((uint)(1) << (_1889 & 31))));
            _1894 = _1893 * _1648;
            _1895 = _1893 * _1649;
            _1897 = frac(_1893 * _1650);
            _1906 = ((((float)((uint)((uint)((uint)(_1889)) * (uint)(66)))) + 1.0f) + ((select((_1897 < 0.0f), 1.0f, 0.0f) + _1897) * 64.0f)) * 0.003787879f;
            _1907 = __3__36__0__1__g_indirectCacheVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1894, _1895, _1906), 0.0f);
            _1912 = __3__36__0__1__g_indirectCacheChromaVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1894, _1895, _1906), 0.0f);
            _1928 = (max(0.0f, ((sqrt(((_1907.y * _1907.y) + (_1907.z * _1907.z)) + (_1907.w * _1907.w)) * 1.0233277f) + (_1907.x * 0.88622755f))) * 1.3333309f) - (_1912.y * 0.5f);
            _1931 = _1928 - (_1912.x * 0.5f);
            _1937 = max(0.0f, (_1931 + _1912.x));
            _1938 = max(0.0f, (_1928 + _1912.y));
            _1939 = max(0.0f, _1931);
            _1940 = _1912.z;
          } else {
            _1937 = _1819;
            _1938 = _1820;
            _1939 = _1821;
            _1940 = _1798.z;
          }
        } else {
          _1937 = _1697;
          _1938 = _1698;
          _1939 = _1699;
          _1940 = _1676.z;
        }
      } else {
        _1937 = _1697;
        _1938 = _1698;
        _1939 = _1699;
        _1940 = _1676.z;
      }
      _1941 = max(0.01f, _1940);
      _1952 = ((_1937 / _1941) * 3.1415927f);
      _1953 = ((_1938 / _1941) * 3.1415927f);
      _1954 = ((_1939 / _1941) * 3.1415927f);
      _1955 = saturate((_397 + -64.0f) * 0.0078125f);  // [sem: expr_sat]
    } else {
      _1952 = 0.0f;
      _1953 = 0.0f;
      _1954 = 0.0f;
      _1955 = 1.0f;  // [sem: expr_sat]
    }
    _1957 = _precomputedAmbient0.x;
    _1958 = _precomputedAmbient0.y;
    _1959 = _precomputedAmbient0.z;
    _1960 = _precomputedAmbient0.w;
    _1962 = _precomputedAmbient1.x;
    _1963 = _precomputedAmbient1.y;
    _1964 = _precomputedAmbient1.z;
    _1965 = _precomputedAmbient1.w;
    _1967 = _precomputedAmbient2.x;
    _1968 = _precomputedAmbient2.y;
    _1969 = _precomputedAmbient2.z;
    _1970 = _precomputedAmbient2.w;
    _1972 = _precomputedAmbient3.x;
    _1973 = _precomputedAmbient3.y;
    _1974 = _precomputedAmbient3.z;
    _1975 = _precomputedAmbient3.w;
    _1977 = _precomputedAmbient4.x;
    _1978 = _precomputedAmbient4.y;
    _1979 = _precomputedAmbient4.z;
    _1980 = _precomputedAmbient4.w;
    _1982 = _precomputedAmbient5.x;
    _1983 = _precomputedAmbient5.y;
    _1984 = _precomputedAmbient5.z;
    _1985 = _precomputedAmbient5.w;
    _1987 = _precomputedAmbient6.x;
    _1988 = _precomputedAmbient6.y;
    _1989 = _precomputedAmbient6.z;
    _1993 = _247 * -1.0233277f;
    _1994 = _248 * 1.0233277f;
    _1995 = _246 * -1.0233277f;
    _1997 = (_246 * 0.8580852f) * _247;
    _1998 = _248 * -0.8580852f;
    _1999 = _1998 * _247;
    _2002 = ((_248 * _248) * 0.74312484f) + -0.24770829f;
    _2003 = _1998 * _246;
    _2004 = ((_246 * _246) - (_247 * _247)) * 0.4290426f;
    _2032 = _109 - (_550 + (_254 * (_635 - _550)));
    _2033 = _110 - (_551 + (_254 * (_636 - _551)));
    _2034 = _111 - (_552 + (_254 * (_637 - _552)));
    _2040 = sqrt(((_2033 * _2033) + (_2032 * _2032)) + (_2034 * _2034));
    if (_277 > 5000.0f) {
      _2058 = (((saturate(max((_277 + -5000.0f), 0.0f) * 0.001f) * 10.0f) * exp2(log2(frac(sin(dot(float2(_69, _71), float2(127.1f, 311.7f))) * 437.545f)) * 0.45454544f)) + _2040);
    } else {
      _2058 = _2040;
    }
    if (_253) {
      _2069 = ((saturate(_2058 * 10.0f) * ((_249 - _2058) + ((_2058 - _249) * ((float)((bool)(_154)))))) + _2058);
    } else {
      _2069 = _2058;
    }
    _2070 = _2069 * 2.0f;
    _2080 = -0.0f - max(1e-05f, ((_2070 * _684) / _2069));
    _2081 = -0.0f - max(1e-05f, ((_2070 * _685) / _2069));
    _2082 = -0.0f - max(1e-05f, ((_2070 * _686) / _2069));
    _2083 = _2069 * 1.442695f;
    _2097 = max(1e-05f, _2069) * -1.442695f;
    _2101 = exp2(_2097 * _684);
    _2102 = exp2(_2097 * _685);
    _2103 = exp2(_2097 * _686);
    _2113 = _1293 + _279;
    _2114 = _1294 + _280;
    _2115 = _1295 + _281;
    _2117 = rsqrt(dot(float3(_2113, _2114, _2115), float3(_2113, _2114, _2115)));  // [sem: invLength]
    _2118 = _2117 * _2113;
    _2119 = _2117 * _2114;
    _2120 = _2117 * _2115;
    _2121 = dot(float3(_246, _247, _248), float3(_1293, _1294, _1295));
    _2122 = saturate(_544);  // [sem: _544_sat]
    _2124 = saturate(dot(float3(_246, _247, _248), float3(_2118, _2119, _2120)));  // [sem: expr_sat]
    _2126 = dot(float3(_407, _408, _409), float3(_1293, _1294, _1295));
    _2128 = (_2126 * _2126) + 1.0f;
    _2129 = _2126 * 0.5f;
    _2142 = max(((_2128 / exp2(log2(1.0625f - _2129) * 1.5f)) * 0.054257367f), ((_2128 / exp2(log2(_2129 + 1.0625f) * 1.5f)) * 0.054257367f));
    _2145 = saturate(1.0f - saturate(dot(float3(_279, _280, _281), float3(_2118, _2119, _2120))));  // [sem: expr_sat]
    _2146 = _2145 * _2145;
    _2148 = (_2146 * _2146) * _2145;
    _2156 = (((dot(float3(_279, _280, _281), float3(_1293, _1294, _1295)) * 0.5f) + 0.5f) * _2069) + _2069;
    _2166 = -0.0f - max(1e-05f, ((_2156 * _684) / _2069));
    _2167 = -0.0f - max(1e-05f, ((_2156 * _685) / _2069));
    _2168 = -0.0f - max(1e-05f, ((_2156 * _686) / _2069));
    _2203 = 1.0f - ((_2124 * _2124) * 0.9999998f);
    _2216 = -0.0f - min(0.0f, (-0.0f - ((((_699 * 0.2572201f) * (((max(0.0f, ((dot(float4(_1997, _1999, _2002, _2003), float4(_1962, _1963, _1964, _1965)) + dot(float4(0.88622755f, _1993, _1994, _1995), float4(_1957, _1958, _1959, _1960))) + (_1987 * _2004))) - _1952) * _1955) + _1952)) * ((exp2(_2083 * _2080) + -1.0f) / _2080)) + (((_1570 * _699) * _2142) * ((exp2(_2083 * _2166) + -1.0f) / _2166)))));
    _2217 = -0.0f - min(0.0f, (-0.0f - ((((_700 * 0.2572201f) * (((max(0.0f, ((dot(float4(0.88622755f, _1993, _1994, _1995), float4(_1967, _1968, _1969, _1970)) + (_1988 * _2004)) + dot(float4(_1997, _1999, _2002, _2003), float4(_1972, _1973, _1974, _1975)))) - _1953) * _1955) + _1953)) * ((exp2(_2083 * _2081) + -1.0f) / _2081)) + (((_1572 * _700) * _2142) * ((exp2(_2083 * _2167) + -1.0f) / _2167)))));
    _2218 = -0.0f - min(0.0f, (-0.0f - ((((_701 * 0.2572201f) * (((max(0.0f, ((dot(float4(0.88622755f, _1993, _1994, _1995), float4(_1977, _1978, _1979, _1980)) + (_1989 * _2004)) + dot(float4(_1997, _1999, _2002, _2003), float4(_1982, _1983, _1984, _1985)))) - _1954) * _1955) + _1954)) * ((exp2(_2083 * _2082) + -1.0f) / _2082)) + (((_1574 * _701) * _2142) * ((exp2(_2083 * _2168) + -1.0f) / _2168)))));
    _2220 = -0.0f - (saturate(_2121) * max((((0.5f / ((((_2122 * 0.9996f) + 0.0004f) * _2121) + (((_2121 * 0.9996f) + 0.0004f) * _2122))) * (lerp(_2148, 1.0f, 0.04f))) * (5.0929575e-08f / (_2203 * _2203))), 0.0f));
    _2224 = min(0.0f, (_1570 * _2220));
    _2225 = min(0.0f, (_1572 * _2220));
    _2226 = min(0.0f, (_1574 * _2220));
    _2227 = -0.0f - _2224;
    _2228 = -0.0f - _2225;
    _2229 = -0.0f - _2226;
    if (_268) {
      _2231 = (_247 < 0.0f);
      _2235 = select(_2231, (-0.0f - _246), _246);
      _2236 = select(_2231, (-0.0f - _247), _247);
      _2237 = select(_2231, (-0.0f - _248), _248);
      _2238 = (_170 < 0.0f);
      _2242 = select(_2238, (-0.0f - _169), _169);
      _2243 = select(_2238, (-0.0f - _170), _170);
      _2244 = select(_2238, (-0.0f - _171), _171);
      _2245 = -0.0f - _1293;
      _2246 = -0.0f - _1294;
      _2247 = -0.0f - _1295;
      _2248 = dot(float3(_2245, _2246, _2247), float3(_2235, _2236, _2237));
      _2252 = 1.0f - ((1.0f - (_2248 * _2248)) * 0.5627814f);
      _2253 = (_2252 >= 0.0f);
      _2254 = _1293 * -0.7501876f;
      _2255 = _1294 * -0.7501876f;
      _2256 = _1295 * -0.7501876f;
      _2259 = (_2248 * 0.7501876f) + sqrt(_2252);
      _2266 = select(_2253, (_2254 - (_2259 * _2235)), 0.0f);
      _2267 = select(_2253, (_2255 - (_2259 * _2236)), 0.0f);
      _2268 = select(_2253, (_2256 - (_2259 * _2237)), 0.0f);
      _2271 = dot(float3(_2245, _2246, _2247), float3(_2242, _2243, _2244));
      _2275 = 1.0f - ((1.0f - (_2271 * _2271)) * 0.5627814f);
      _2276 = (_2275 >= 0.0f);
      _2279 = (_2271 * 0.7501876f) + sqrt(_2275);
      _2286 = select(_2276, (_2254 - (_2279 * _2242)), 0.0f);
      _2287 = select(_2276, (_2255 - (_2279 * _2243)), 0.0f);
      _2288 = select(_2276, (_2256 - (_2279 * _2244)), 0.0f);
      _2291 = -0.0f - rsqrt(dot(float3(_2266, _2267, _2268), float3(_2266, _2267, _2268)));
      _2292 = _2266 * _2291;
      _2293 = _2267 * _2291;
      _2294 = _2268 * _2291;
      _2295 = -0.0f - rsqrt(dot(float3(_2286, _2287, _2288), float3(_2286, _2287, _2288)));
      _2296 = _2286 * _2295;
      _2297 = _2287 * _2295;
      _2298 = _2288 * _2295;
      _2301 = (_2297 * _1295) - (_2298 * _1294);
      _2304 = (_2298 * _1293) - (_2296 * _1295);
      _2307 = (_2296 * _1294) - (_2297 * _1293);
      _2310 = min(max(dot(float3(_2296, _2297, _2298), float3(_1293, _1294, _1295)), -0.999f), 1.0f);
      _2320 = dot(float3(_2301, _2304, _2307), float3(_2292, _2293, _2294));
      _2324 = _2310 + 1.0f;
      _2330 = ((((_2301 * _2320) / _2324) + (_2310 * _2292)) - (_2307 * _2293)) + (_2304 * _2294);
      _2333 = ((((_2304 * _2320) / _2324) + (_2310 * _2293)) - (_2301 * _2294)) + (_2307 * _2292);
      _2336 = (((_2310 * _2294) - (_2304 * _2292)) + (_2301 * _2293)) + ((_2307 * _2320) / _2324);
      _2338 = rsqrt(dot(float3(_2330, _2333, _2336), float3(_2330, _2333, _2336)));  // [sem: invLength]
      _2343 = saturate(dot(float3(_407, _408, _409), float3((_2330 * _2338), (_2333 * _2338), (_2336 * _2338))));  // [sem: expr_sat]
      _2346 = saturate((_1294 + -0.02f) * 7.692307f);  // [sem: expr_sat]
      _2353 = saturate((_2343 + -0.992f) * 133.33347f);  // [sem: expr_sat]
      _2358 = saturate((_2343 + -0.9f) * 10.869564f);  // [sem: expr_sat]
      _2363 = saturate((_2343 + -0.82f) * 6.249999f);  // [sem: expr_sat]
      _2377 = ((_2346 * _2346) * (3.0f - (_2346 * 2.0f))) * (((((_2358 * _2358) * 0.012f) * (3.0f - (_2358 * 2.0f))) + (((_2353 * _2353) * 0.075f) * (3.0f - (_2353 * 2.0f)))) + (((_2363 * _2363) * 0.025f) * (3.0f - (_2363 * 2.0f))));
      _2382 = (_2377 * _1570);
      _2383 = (_2377 * _1572);
      _2384 = (_2377 * _1574);
    } else {
      _2382 = 0.0f;
      _2383 = 0.0f;
      _2384 = 0.0f;
    }
    _2385 = QuadReadLaneAt(_2227, 0);
    _2386 = QuadReadLaneAt(_2228, 0);
    _2387 = QuadReadLaneAt(_2229, 0);
    _2388 = QuadReadLaneAt(_2227, 1);
    _2389 = QuadReadLaneAt(_2228, 1);
    _2390 = QuadReadLaneAt(_2229, 1);
    _2394 = QuadReadLaneAt(_2227, 2);
    _2395 = QuadReadLaneAt(_2228, 2);
    _2396 = QuadReadLaneAt(_2229, 2);
    _2400 = QuadReadLaneAt(_2227, 3);
    _2401 = QuadReadLaneAt(_2228, 3);
    _2402 = QuadReadLaneAt(_2229, 3);
    _2412 = _bufferSizeAndInvSize.z;
    _2413 = _bufferSizeAndInvSize.w;
    _2415 = _glareSourceSpecularSize.x;
    _2416 = _glareSourceSpecularSize.y;
    _2419 = ((float)((uint)((uint)(_2415)))) * _2412;
    _2421 = ((float)((uint)((uint)(_2416)))) * _2413;
    _2425 = (int)(floor(_2419 * (_746 + 1.0f)));
    _2426 = (int)(floor(_2421 * (_744 + 1.0f)));
    if ((((int)(_64) | (int)(_63)) & 1) == 0) {
      [branch]
      if (and((_2426 != ((int)(floor(_2421 * (_744 + -1.0f))))), (_2425 != ((int)(floor(_2419 * (_746 + -1.0f))))))) {
        _2449 = log2(((((_2388 + _2385) + _2394) + _2400) * 0.25f) + 1.0f) * 0.30103f;
        _2450 = log2(((((_2389 + _2386) + _2395) + _2401) * 0.25f) + 1.0f) * 0.30103f;
        _2451 = log2(((((_2390 + _2387) + _2396) + _2402) * 0.25f) + 1.0f) * 0.30103f;
        __3__38__0__1__g_glareSourceSpecularUAV[int2(_2425, _2426)] = float3((_2449 * _2449), (_2450 * _2450), (_2451 * _2451));
      }
    }
    _2457 = _2224 * -20.0f;
    _2458 = _2225 * -20.0f;
    _2459 = _2226 * -20.0f;
    _2460 = select(_252, _2457, _2227);
    _2461 = select(_252, _2458, _2228);
    _2462 = select(_252, _2459, _2229);
    if (_252) {
      _2465 = _tiledRadianceCacheParams.x;
      _2468 = _bufferSizeAndInvSize.x;
      _2469 = _bufferSizeAndInvSize.y;
      _2472 = (int)(_2468 * TEXCOORD.x);
      _2473 = (int)(_2469 * TEXCOORD.y);
      _2475 = _viewPos.x;
      _2476 = _viewPos.y;
      _2477 = _viewPos.z;
      _2478 = _116 - _2475;
      _2479 = _117 - _2476;
      _2480 = _118 - _2477;
      _2483 = asint(__3__37__0__0__g_structureCounterBuffer.Load(4));
      _2490 = _exposure2.x;
      _2492 = ((int)((uint)(_2465))) & 31;
      _2496 = __3__36__0__0__g_manyLightsHitData.Load(int3(((int)(_2472) >> _2492), ((int)(_2473) >> _2492), 0));  // [sem: _3__36__0__0__g_manyLightsHitData_load]
      _2503 = select((((int)(_2496.x) | (int)(_2496.y)) != 0), (((uint)((uint)(_2496.x)) >> 16) & 32767), 32767);
      if (and((_2503 != 32767), ((uint)_2503 < (uint)_2483))) {
        _2512 = _frameNumber.x;
        _2513 = (uint)((uint)(_2512)) + (uint)(34);
        _2515 = (uint)((uint)(_2513)) >> 5;
        _2525 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_2515)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_2472)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_2515)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_2473)))) & 127), (_2513 & 31), 0));
        _2528 = __3__37__0__0__g_manyLightsDataBuffer[_2503]._position.x;
        _2529 = __3__37__0__0__g_manyLightsDataBuffer[_2503]._position.y;
        _2530 = __3__37__0__0__g_manyLightsDataBuffer[_2503]._position.z;
        _2531 = __3__37__0__0__g_manyLightsDataBuffer[_2503]._position.w;
        _2533 = __3__37__0__0__g_manyLightsDataBuffer[_2503]._color.x;
        _2534 = __3__37__0__0__g_manyLightsDataBuffer[_2503]._color.y;
        _2535 = __3__37__0__0__g_manyLightsDataBuffer[_2503]._color.z;
        _2536 = __3__37__0__0__g_manyLightsDataBuffer[_2503]._color.w;
        _2538 = __3__37__0__0__g_manyLightsDataBuffer[_2503]._up.x;
        _2539 = __3__37__0__0__g_manyLightsDataBuffer[_2503]._up.y;
        _2541 = __3__37__0__0__g_manyLightsDataBuffer[_2503]._look.x;
        _2542 = __3__37__0__0__g_manyLightsDataBuffer[_2503]._look.y;
        if (_2531 < 0.0f) {
          _2549 = (_2525.x * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_FASTNoise3D_load_derived]
          _2550 = (_2525.y * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_FASTNoise3D_load_derived]
          if (!(_2531 >= 0.0f)) {
            _2556 = f16tof32(((uint)(_2538 & 65535)));
            _2557 = f16tof32(((uint)((uint)((uint)(_2538)) >> 16)));
            _2558 = f16tof32(((uint)(_2539 & 65535)));
            _2560 = rsqrt(dot(float3(_2556, _2557, _2558), float3(_2556, _2557, _2558)));  // [sem: invLength]
            _2561 = _2560 * _2556;
            _2562 = _2560 * _2557;
            _2563 = _2560 * _2558;
            _2567 = f16tof32(((uint)(_2541 & 65535)));
            _2568 = f16tof32(((uint)((uint)((uint)(_2541)) >> 16)));
            _2569 = f16tof32(((uint)(_2542 & 65535)));
            _2571 = rsqrt(dot(float3(_2567, _2568, _2569), float3(_2567, _2568, _2569)));  // [sem: invLength]
            _2572 = _2571 * _2567;
            _2573 = _2571 * _2568;
            _2574 = _2571 * _2569;
            _2577 = (_2573 * _2563) - (_2574 * _2562);
            _2580 = (_2574 * _2561) - (_2572 * _2563);
            _2583 = (_2572 * _2562) - (_2573 * _2561);
            if (!(_2536 > 99999.0f)) {
              _2590 = abs(_2536);
            } else {
              _2590 = 0.0f;
            }
            _2591 = abs(_2531);
            if (_2531 < -200.0f) {
              _2610 = _2549;
              _2611 = _2550;
              _2612 = 0.0f;
              _2613 = max(0.0f, (_2591 + -200.0f));
            } else {
              if (_2531 < -100.0f) {
                _2610 = (sqrt(1.0f - (_2550 * (_2525.y + -0.5f))) * _2549);
                _2611 = (sqrt(1.0f - (_2549 * (_2525.x + -0.5f))) * _2550);
                _2612 = _2590;
                _2613 = _2590;
              } else {
                _2610 = _2549;
                _2611 = _2550;
                _2612 = _2590;
                _2613 = _2591;
              }
            }
            _2615 = _2612 * (_2610 * rsqrt(dot(float3(_2577, _2580, _2583), float3(_2577, _2580, _2583))));
            _2619 = _2613 * _2611;
            _2627 = ((_2619 * _2561) + (_2615 * _2577));
            _2628 = ((_2619 * _2562) + (_2615 * _2580));
            _2629 = ((_2619 * _2563) + (_2615 * _2583));
          } else {
            _2627 = 0.0f;
            _2628 = 0.0f;
            _2629 = 0.0f;
          }
          _2634 = (_2627 + _2528);
          _2635 = (_2628 + _2529);
          _2636 = (_2629 + _2530);
        } else {
          _2634 = _2528;
          _2635 = _2529;
          _2636 = _2530;
        }
        _2637 = _2634 - _2478;
        _2638 = _2635 - _2479;
        _2639 = _2636 - _2480;
        _2645 = sqrt(((_2638 * _2638) + (_2637 * _2637)) + (_2639 * _2639));
        _2646 = 1.0f / _2645;
        _2647 = _2646 * _2637;
        _2648 = _2646 * _2638;
        _2649 = _2646 * _2639;
        _2650 = (_2536 > 99999.0f);
        if (!_2650) {
          _2654 = _cavityParams.w;
          _2669 = min(min(512.0f, ((_2654 * 192.0f) + 128.0f)), ((((min(0.6f, ((_2654 * 0.2f) + 0.2f)) * 0.25f) / max(1e-06f, (_2490 * 8.0f))) * dot(float3(_2533, _2534, _2535), float3(0.212671f, 0.71516f, 0.072169f))) + 8.0f));
        } else {
          _2669 = _2536;
        }
        _2670 = abs(_2536);
        _2671 = _2645 * _2645;
        _2676 = select((_2670 > 99999.0f), 1.0f, (1.0f / max((_2670 * _2670), _2671)));
        _2680 = _2647 - _279;
        _2681 = _2648 - _280;
        _2682 = _2649 - _281;
        _2684 = rsqrt(dot(float3(_2680, _2681, _2682), float3(_2680, _2681, _2682)));  // [sem: invLength]
        _2685 = _2684 * _2680;
        _2686 = _2684 * _2681;
        _2687 = _2684 * _2682;
        _2688 = dot(float3(_169, _170, _171), float3(_2647, _2648, _2649));
        _2690 = saturate(dot(float3(_169, _170, _171), float3(_407, _408, _409)));  // [sem: expr_sat]
        _2692 = saturate(dot(float3(_169, _170, _171), float3(_2685, _2686, _2687)));  // [sem: expr_sat]
        if (!(_2688 <= 0.0f)) {
          _2697 = saturate(1.0f - dot(float3(_407, _408, _409), float3(_2685, _2686, _2687)));  // [sem: expr_sat]
          _2698 = _2697 * _2697;
          _2700 = (_2698 * _2698) * _2697;
          _2715 = 1.0f - ((_2692 * _2692) * 0.99f);
          _2723 = (max((((0.003183099f / (_2715 * _2715)) * (0.5f / ((((_2690 * 0.99f) + 0.010000001f) * _2688) + (_2690 * ((_2688 * 0.99f) + 0.010000001f))))) * (lerp(_2700, 1.0f, 0.04f))), 0.0f) * saturate(_2688));
        } else {
          _2723 = 0.0f;
        }
        bool __defer_2722_2732 = false;
        if ((_2650) || (and((_2645 < _2669), (dot(float3(((_2676 * _2533) * _2723), ((_2676 * _2534) * _2723), ((_2676 * _2535) * _2723)), float3(0.212671f, 0.71516f, 0.072169f)) > (_2490 * ((saturate(dot(float3(_2475, _2476, _2477), float3(_2478, _2479, _2480)) * 0.03125f) * 0.99f) + 0.01f)))))) {
          __defer_2722_2732 = true;
        } else {
          _2995 = _2460;
          _2996 = _2461;
          _2997 = _2462;
        }
        if (__defer_2722_2732) {
          _2735 = select(_2650, 0.0f, _2670);
          _2742 = select(_2650, 1.0f, saturate(select(_2650, 1.0f, (1.0f / max((_2536 * _2536), _2671))))) * ((float)((bool)((((float)((uint)((uint)(_2496.x & 65535)))) * 0.01560998f) >= 1000.0f)));
          _2743 = _2742 * _2533;
          _2744 = _2742 * _2534;
          _2745 = _2742 * _2535;
          _2750 = f16tof32(((uint)(_2538 & 65535)));
          _2751 = f16tof32(((uint)((uint)((uint)(_2538)) >> 16)));
          _2752 = f16tof32(((uint)(_2539 & 65535)));
          _2753 = f16tof32(((uint)((uint)((uint)(_2539)) >> 16)));
          _2755 = rsqrt(dot(float3(_2750, _2751, _2752), float3(_2750, _2751, _2752)));  // [sem: invLength]
          _2756 = _2755 * _2750;
          _2757 = _2755 * _2751;
          _2758 = _2755 * _2752;
          _2762 = f16tof32(((uint)(_2541 & 65535)));
          _2763 = f16tof32(((uint)((uint)((uint)(_2541)) >> 16)));
          _2764 = f16tof32(((uint)(_2542 & 65535)));
          _2766 = rsqrt(dot(float3(_2762, _2763, _2764), float3(_2762, _2763, _2764)));  // [sem: invLength]
          _2767 = _2766 * _2762;
          _2768 = _2766 * _2763;
          _2769 = _2766 * _2764;
          _2772 = (_2768 * _2758) - (_2769 * _2757);
          _2775 = (_2769 * _2756) - (_2767 * _2758);
          _2778 = (_2767 * _2757) - (_2768 * _2756);
          _2780 = rsqrt(dot(float3(_2772, _2775, _2778), float3(_2772, _2775, _2778)));  // [sem: invLength]
          _2781 = _2772 * _2780;
          _2782 = _2775 * _2780;
          _2783 = _2778 * _2780;
          if (!(!(_2753 >= 0.0f))) {
            _2790 = mad(_2649, _2758, mad(_2648, _2757, (_2756 * _2647)));
            _2793 = mad(_2649, _2769, mad(_2648, _2768, (_2767 * _2647)));
            _2801 = atan((-0.0f - _2793) / (-0.0f - _2790));
            _2804 = (_2790 > -0.0f);
            _2805 = (_2790 == -0.0f);
            _2806 = (_2793 <= -0.0f);
            _2807 = (_2793 > -0.0f);
            _2824 = __3__36__0__0__g_lightProfile.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((asin(dot(float3(_2647, _2648, _2649), float3(_2767, _2768, _2769))) * 0.31830987f) + 0.5f), ((abs(f16tof32(((uint)((uint)((uint)(_2542)) >> 16)))) * saturate(abs(select(and(_2805, _2806), 0.5f, select(and(_2805, _2807), -0.5f, (select(and(_2804, _2807), (_2801 + -3.1415927f), select(and(_2804, _2806), (_2801 + 3.1415927f), _2801)) * 0.31830987f)))))) + _2753)), 0.0f);
            _2830 = (_2824.x * _2743);
            _2831 = (_2824.x * _2744);
            _2832 = (_2824.x * _2745);
          } else {
            _2830 = _2743;
            _2831 = _2744;
            _2832 = _2745;
          }
          _2833 = _2647 * _2645;
          _2834 = _2648 * _2645;
          _2835 = _2649 * _2645;
          _2836 = _410 * 2.0f;
          _2840 = _407 - (_2836 * _246);
          _2841 = _408 - (_2836 * _247);
          _2842 = _409 - (_2836 * _248);
          _2843 = dot(float3(_2767, _2768, _2769), float3(_2833, _2834, _2835));
          _2845 = (float)((bool)(_2843 < -0.0f));
          _2850 = max(1e-09f, dot(float3(_2767, _2768, _2769), float3(_2840, _2841, _2842)));
          _2854 = ((_2843 * _2840) / _2850) - _2833;
          _2855 = ((_2843 * _2841) / _2850) - _2834;
          _2856 = ((_2843 * _2842) / _2850) - _2835;
          if (_2531 < -200.0f) {
            _2860 = max(0.0f, (-200.0f - _2531));
            _2864 = min(max(dot(float3(_2756, _2757, _2758), float3(_2854, _2855, _2856)), (-0.0f - _2860)), _2860);
            _2937 = 1.0f;
            _2938 = ((_2864 * _2756) + _2833);
            _2939 = ((_2864 * _2757) + _2834);
            _2940 = ((_2864 * _2758) + _2835);
          } else {
            if (_2531 < -100.0f) {
              _2879 = sqrt(((_2855 * _2855) + (_2854 * _2854)) + (_2856 * _2856));
              _2883 = min(_2735, _2879);
              _2937 = _2845;
              _2938 = ((_2883 * (_2854 / _2879)) + _2833);
              _2939 = ((_2883 * (_2855 / _2879)) + _2834);
              _2940 = ((_2883 * (_2856 / _2879)) + _2835);
            } else {
              if (_2531 < -0.0f) {
                _2893 = abs(_2531);
                _2897 = min(max(dot(float3(_2781, _2782, _2783), float3(_2854, _2855, _2856)), (-0.0f - _2735)), _2735);
                _2907 = min(max(dot(float3(_2756, _2757, _2758), float3(_2854, _2855, _2856)), (-0.0f - _2893)), _2893);
                _2937 = _2845;
                _2938 = (((_2897 * _2781) + _2833) + (_2907 * _2756));
                _2939 = (((_2897 * _2782) + _2834) + (_2907 * _2757));
                _2940 = (((_2897 * _2783) + _2835) + (_2907 * _2758));
              } else {
                _2915 = dot(float3(_2833, _2834, _2835), float3(_2840, _2841, _2842));
                _2919 = (_2915 * _2840) - _2833;
                _2920 = (_2915 * _2841) - _2834;
                _2921 = (_2915 * _2842) - _2835;
                _2929 = saturate(_2735 / sqrt(((_2919 * _2919) + (_2920 * _2920)) + (_2921 * _2921)));  // [sem: expr_sat]
                _2937 = 1.0f;
                _2938 = ((_2929 * _2919) + _2833);
                _2939 = ((_2929 * _2920) + _2834);
                _2940 = ((_2929 * _2921) + _2835);
              }
            }
          }
          _2942 = rsqrt(dot(float3(_2938, _2939, _2940), float3(_2938, _2939, _2940)));  // [sem: invLength]
          _2943 = _2942 * _2938;
          _2944 = _2942 * _2939;
          _2945 = _2942 * _2940;
          _2946 = _2943 - _279;
          _2947 = _2944 - _280;
          _2948 = _2945 - _281;
          _2950 = rsqrt(dot(float3(_2946, _2947, _2948), float3(_2946, _2947, _2948)));  // [sem: invLength]
          _2951 = _2946 * _2950;
          _2952 = _2947 * _2950;
          _2953 = _2948 * _2950;
          _2955 = dot(float3(_246, _247, _248), float3(_2943, _2944, _2945)) * _2937;
          _2957 = saturate(dot(float3(_246, _247, _248), float3(_407, _408, _409)));  // [sem: expr_sat]
          _2959 = saturate(dot(float3(_246, _247, _248), float3(_2951, _2952, _2953)));  // [sem: expr_sat]
          _2963 = saturate(1.0f - saturate(dot(float3(_407, _408, _409), float3(_2951, _2952, _2953))));  // [sem: expr_sat]
          _2964 = _2963 * _2963;
          _2966 = (_2964 * _2964) * _2963;
          _2980 = 1.0f - ((_2959 * _2959) * 0.9999998f);
          _2987 = saturate(_2955) * max((((5.0929575e-08f / (_2980 * _2980)) * (0.5f / ((((_2957 * 0.9996f) + 0.0004f) * _2955) + (((_2955 * 0.9996f) + 0.0004f) * _2957)))) * (lerp(_2966, 1.0f, 0.04f))), 0.0f);
          _2995 = ((_2987 * _2830) + _2460);
          _2996 = ((_2987 * _2831) + _2461);
          _2997 = ((_2987 * _2832) + _2462);
        }
        _3008 = (-0.0f - min(0.0f, (-0.0f - _2995)));
        _3009 = (-0.0f - min(0.0f, (-0.0f - _2996)));
        _3010 = (-0.0f - min(0.0f, (-0.0f - _2997)));
      } else {
        _3008 = _2457;
        _3009 = _2458;
        _3010 = _2459;
      }
    } else {
      _3008 = _2227;
      _3009 = _2228;
      _3010 = _2229;
    }
    _3016 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticPointMirror, float2(_632, _633), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
    _3025 = sqrt(((_636 * _636) + (_635 * _635)) + (_637 * _637));
    _3027 = _volumeSize.z;
    _3029 = max(0.0f, (_3027 + -48.0f));
    _3030 = max(0.0f, _3025);
    if (!(_3030 <= 128.0f)) {
      if (!(_3029 <= 0.0f)) {
        _3051 = ((log2((((_3030 + -128.0f) * 0.0078125f) * (exp2(_3029 * 0.056583475f) + -1.0f)) + 1.0f) * 17.673004f) + 48.0f);
      } else {
        _3051 = 48.0f;
      }
    } else {
      _3051 = (log2((_3030 * 0.04351966f) + 1.0f) * 17.673004f);
    }
    _3052 = max(0.0f, _277);
    if (!(_3052 <= 128.0f)) {
      if (!(_3029 <= 0.0f)) {
        _3073 = ((log2((((_3052 + -128.0f) * 0.0078125f) * (exp2(_3029 * 0.056583475f) + -1.0f)) + 1.0f) * 17.673004f) + 48.0f);
      } else {
        _3073 = 48.0f;
      }
    } else {
      _3073 = (log2((_3052 * 0.04351966f) + 1.0f) * 17.673004f);
    }
    _3075 = _3073 / _3027;
    _3077 = _bufferSizeAndInvSize.x;
    _3078 = _bufferSizeAndInvSize.y;
    _3079 = _volumeSize.x;
    _3080 = _volumeSize.y;
    _3095 = min((1.0f - ((((float)((bool)((_3077 - (_3079 * 4.0f)) > 0.0f))) + 0.5f) / _3079)), _632);
    _3096 = min((1.0f - ((((float)((bool)((_3078 - (_3080 * 4.0f)) > 0.0f))) + 0.5f) / _3080)), _633);
    _3099 = __3__36__0__0__g_texFroxel.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_3095, _3096, (_3051 / _3027)), 0.0f);
    _3104 = __3__36__0__0__g_texFroxel.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_3095, _3096, _3075), 0.0f);
    _3110 = 1.0f / max(0.01f, _3104.w);  // [sem: _3__36__0__0__g_texFroxel_sampleLod_derived]
    _3114 = max(0.0f, (_3099.x - _3104.x));
    _3115 = max(0.0f, (_3099.y - _3104.y));
    _3116 = max(0.0f, (_3099.z - _3104.z));
    _3117 = _3110 * _3099.w;
    bool __defer_3072_3136 = false;
    if (_154) {
      _3137 = false;
      _3138 = _3117;
      _3139 = 0.0f;
      _3140 = 0.0f;
      _3141 = 0.0f;
      __defer_3072_3136 = true;
    } else {
      if (!(_128 == 29)) {
        if (!_582) {
          _3126 = (_3114 * _3110);
          _3127 = (_3115 * _3110);
          _3128 = (_3116 * _3110);
        } else {
          _3126 = 0.0f;
          _3127 = 0.0f;
          _3128 = 0.0f;
        }
        _3131 = or((_634 < 1e-07f), (_634 == 1.0f));
        _3137 = true;
        _3138 = select(_3131, 1.0f, _3117);
        _3139 = select(_3131, 0.0f, _3126);
        _3140 = select(_3131, 0.0f, _3127);
        _3141 = select(_3131, 0.0f, _3128);
        __defer_3072_3136 = true;
      } else {
        _3303 = 0.0f;
        _3304 = 0.0f;
        _3305 = 0.0f;
        _3306 = _3117;
        _3307 = false;
        _3308 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _3309 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _3310 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _3311 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        _3312 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        _3313 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
      }
    }
    if (__defer_3072_3136) {
      if (_582) {
        if (and((!(_634 == 1.0f)), (!or((_634 < 1e-07f), or((!(_277 <= 128.0f)), (!(_3025 > 128.0f))))))) {
          _3156 = (int)(saturate(_632) * _3077);
          _3157 = (int)(saturate(_633) * _3078);
          _3159 = _nearFarProj.x;
          _3161 = _3159 / max(1e-07f, _634);
          _3162 = 2.0f / _3077;
          _3163 = 2.0f / _3078;
          _3168 = (int)((int)((int)(_3156) % (int)(2)) << 1) + (int)(-1);
          _3171 = _3161;
          _3172 = _3161;
          _3173 = _3161;
          _3174 = 0;
          _3175 = 0;
          _3176 = 0;
          while(true) {
            _3177 = (int)(_3176) * (int)((int)((int)((int)(_3157) % (int)(2)) << 1) + (int)(-1));
            _3180 = (((float)((int)(_3177))) * _3163) + _633;
            _3186 = _nearFarProj.x;
            _3188 = _3186 / max(1e-07f, ((__3__36__0__0__g_depthHalf.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_632, _3180), 0.0f)).x));
            _3192 = abs(_3188 - _3161);
            _3193 = (_3192 < _3173);
            _3194 = select(_3193, _3192, _3173);
            _3202 = _3186 / max(1e-07f, ((__3__36__0__0__g_depthHalf.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(((((float)((int)(_3168))) * _3162) + _632), _3180), 0.0f)).x));
            _3203 = min(min(_3171, _3188), _3202);
            _3204 = max(max(_3172, _3188), _3202);
            _3206 = abs(_3202 - _3161);
            _3207 = (_3206 < _3194);
            _3209 = select(_3207, _3168, select(_3193, 0, _3174));
            _3211 = select(or(_3207, _3193), _3177, _3175);
            _3212 = (int)(_3176) + (int)(1);
            if (!(_3212 == 2)) {
              _3171 = _3203;
              _3172 = _3204;
              _3173 = select(_3207, _3206, _3194);
              _3174 = _3209;
              _3175 = _3211;
              _3176 = _3212;
              continue;
            }
            break;
            break;
          }
          if (((_3204 - _3203) / _3204) > ((max(0.0f, (_3203 + -20000.0f)) * 0.0001f) + 0.1f)) {
            _3268 = ((float)((int)(_3209)));
            _3269 = ((float)((int)(_3211)));
          } else {
            _3231 = _frameNumber.x;
            _3236 = (uint)(((((float)((uint)((uint)(_3157)))) * _3077) + ((float)((uint)((uint)(_3156))))) + ((float)((uint)((uint)(((int)((uint)((uint)(_3231)) * (uint)(11))) & 1023)))));
            _3237 = (uint)((uint)(_3236)) >> 1;
            _3239 = (uint)((uint)(_3236)) >> 3;
            _3251 = (float)((uint)((uint)(_3236)));
            _3254 = 0.33676624f / sqrt(_3251 + -0.3f);
            _3259 = ((((float)((uint)((uint)(((int)((uint)((uint)(_3237)) * (uint)(-1029531031))) ^ _3239)))) * 2.3283064e-10f) + -0.5f) * ((_3251 * 0.7548776f) + _3254);
            _3260 = ((((float)((uint)((uint)(((int)((uint)((uint)(((int)((uint)((uint)(_3237)) * (uint)(1103515245))) ^ 1)) * (uint)(1103515245))) ^ _3239)))) * 2.3283064e-10f) + -0.5f) * ((_3251 * 0.56984025f) + _3254);
            _3268 = ((-0.5f - floor(_3259)) + _3259);
            _3269 = ((-0.5f - floor(_3260)) + _3260);
          }
          _3272 = (_3268 * _3162) + _632;
          _3273 = (_3269 * _3163) + _633;
          _3275 = __3__36__0__0__g_texSkyInscatter.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_3272, _3273), 0.0f);
          _3280 = __3__36__0__0__g_texSkyExtinction.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_3272, _3273), 0.0f);
          _3303 = _3139;
          _3304 = _3140;
          _3305 = _3141;
          _3306 = _3138;
          _3307 = _3137;
          _3308 = (-0.0f - min(0.0f, (-0.0f - _3275.x)));  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _3309 = (-0.0f - min(0.0f, (-0.0f - _3275.y)));  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _3310 = (-0.0f - min(0.0f, (-0.0f - _3275.z)));  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _3311 = (-0.0f - min(0.0f, (-0.0f - _3280.x)));  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
          _3312 = (-0.0f - min(0.0f, (-0.0f - _3280.y)));  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
          _3313 = (-0.0f - min(0.0f, (-0.0f - _3280.z)));  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        } else {
          _3303 = _3139;
          _3304 = _3140;
          _3305 = _3141;
          _3306 = _3138;
          _3307 = _3137;
          _3308 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _3309 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _3310 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _3311 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
          _3312 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
          _3313 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        }
      } else {
        _3303 = _3139;
        _3304 = _3140;
        _3305 = _3141;
        _3306 = _3138;
        _3307 = _3137;
        _3308 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _3309 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _3310 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _3311 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        _3312 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        _3313 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
      }
    }
    if (_154) {
      _3317 = saturate((_3075 + -0.75f) * 4.0f);  // [sem: expr_sat]
      _3328 = ((_3317 * (_2216 - _3114)) + _3114);
      _3329 = ((_3317 * (_2217 - _3115)) + _3115);
      _3330 = ((_3317 * (_2218 - _3116)) + _3116);
    } else {
      _3328 = _2216;
      _3329 = _2217;
      _3330 = _2218;
    }
    // RenoDX: >>> [Patch: RefractionNightInscatterAttenuation] [Version: 2.06.00]
    // Description: _3328/_3329/_3330 are the in-scattering (aerial perspective and fog) that this pass
    //              adds between the camera and refracting surfaces such as water, ice and glass.
    //              They are computed here from the atmosphere constants and the fog volume, so the
    //              sky pass darkening never reaches them and the water would glow brighter than the
    //              night sky above it. This block applies the sky's own curve (NightSkyAttenuation):
    //              10% while the sun is below about +5 degrees, rising to full brightness by +10
    //              degrees. With Darker Nights/Dawn/Dusk off the curve returns 1.
    {
      float _nightSkyAtten = NightSkyAttenuation(_sunDirection.y);
      _3328 *= _nightSkyAtten;
      _3329 *= _nightSkyAtten;
      _3330 *= _nightSkyAtten;
    }
    // RenoDX: <<< [Patch: RefractionNightInscatterAttenuation]
    _3344 = (int)((_3077 * _632) + 0.5f);
    _3345 = (int)((_3078 * _633) + 0.5f);
    [branch]
    if (_582) {
      _3352 = __3__36__0__0__g_sceneNormal.Load(int3(_3344, _3345, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      if (!((_3352.x & 1073741824) == 0)) {
        _3385 = exp2((saturate(_120.w) * 20.0f) + -8.0f) + -0.00390625f;  // [sem: _3__36__0__0__g_character_load_derived]
        _3386 = _3385 * select((_120.x < 0.04045f), (_120.x * 0.07739938f), exp2(log2((_120.x + 0.055f) * 0.94786733f) * 2.4f));
        _3387 = _3385 * select((_120.y < 0.04045f), (_120.y * 0.07739938f), exp2(log2((_120.y + 0.055f) * 0.94786733f) * 2.4f));
        _3388 = _3385 * select((_120.z < 0.04045f), (_120.z * 0.07739938f), exp2(log2((_120.z + 0.055f) * 0.94786733f) * 2.4f));
        _3401 = ((_3386 * 0.61312f) + (_3387 * 0.33951f)) + (_3388 * 0.04737f);
        _3402 = ((_3386 * 0.0702f) + (_3387 * 0.91636f)) + (_3388 * 0.01345f);
        _3403 = ((_3386 * 0.02062f) + (_3387 * 0.10958f)) + (_3388 * 0.8698f);
        _3404 = dot(float3(_3401, _3402, _3403), float3(0.212671f, 0.71516f, 0.072169f));
        _3407 = max(_3404, 1.0f) / max(_3404, 0.1f);
        _3412 = (_3401 * _3407);
        _3413 = (_3402 * _3407);
        _3414 = (_3403 * _3407);
      } else {
        _3412 = 0.0f;
        _3413 = 0.0f;
        _3414 = 0.0f;
      }
      _3416 = _nearFarProj.x;
      _3418 = _3416 / max(1e-07f, _634);
      _3420 = __3__36__0__0__g_baseColor.Load(int3(_3344, _3345, 0));  // [sem: _3__36__0__0__g_baseColor_load]
      _3427 = ((float)((uint)((uint)(((uint)((uint)(_3420.x)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _3430 = ((float)((uint)((uint)(_3420.x & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _3434 = ((float)((uint)((uint)(((uint)((uint)(_3420.y)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _3437 = ((float)((uint)((uint)(_3420.y & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _3441 = ((float)((uint)((uint)(((uint)((uint)(_3420.z)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _3445 = saturate(_3427 * _3427);  // [sem: expr_sat]
      _3446 = saturate(_3430 * _3430);  // [sem: expr_sat]
      _3447 = saturate(_3434 * _3434);  // [sem: expr_sat]
      _3463 = saturate(((_3446 * 0.33951f) + (_3445 * 0.61312f)) + (_3447 * 0.04737f));  // [sem: expr_sat]
      _3464 = saturate(((_3446 * 0.91636f) + (_3445 * 0.0702f)) + (_3447 * 0.01345f));  // [sem: expr_sat]
      _3465 = saturate(((_3446 * 0.10958f) + (_3445 * 0.02062f)) + (_3447 * 0.8698f));  // [sem: expr_sat]
      _3468 = and((_600 != 0), (_601 != 0));
      if (_3468) {
        _3484 = min(1.0f, ((((float)((uint)((uint)(_600 & 1023)))) * 0.0019569471f) + -1.0f));
        _3485 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_600)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));
        _3486 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_600)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));
        _3488 = rsqrt(dot(float3(_3484, _3485, _3486), float3(_3484, _3485, _3486)));  // [sem: invLength]
        _3494 = ((float)((uint)((uint)(_601 & 16777215)))) * 5.960465e-08f;
        _3495 = max(1e-07f, _3494);
        _3496 = _3416 / _3495;
        _3498 = _invViewProjRelative[0].x;
        _3499 = _invViewProjRelative[1].x;
        _3500 = _invViewProjRelative[2].x;
        _3501 = _invViewProjRelative[3].x;
        _3503 = _invViewProjRelative[0].y;
        _3504 = _invViewProjRelative[1].y;
        _3505 = _invViewProjRelative[2].y;
        _3506 = _invViewProjRelative[3].y;
        _3508 = _invViewProjRelative[0].z;
        _3509 = _invViewProjRelative[1].z;
        _3510 = _invViewProjRelative[2].z;
        _3511 = _invViewProjRelative[3].z;
        _3513 = _invViewProjRelative[0].w;
        _3514 = _invViewProjRelative[1].w;
        _3515 = _invViewProjRelative[2].w;
        _3516 = _invViewProjRelative[3].w;
        _3532 = mad(_3511, _3495, mad(_3506, _71, (_3501 * _69))) + _3516;
        _3539 = exp2(max(0.0f, ((_396 / max(1e-07f, (((float)((uint)((uint)(_575.x & 16777215)))) * 5.960465e-08f))) - _3496)) * -0.14426951f);
        _3571 = 0.0f;
        _3572 = _3494;
        _3573 = ((mad(_3508, _3495, mad(_3503, _71, (_3498 * _69))) + _3513) / _3532);
        _3574 = ((mad(_3509, _3495, mad(_3504, _71, (_3499 * _69))) + _3514) / _3532);
        _3575 = ((mad(_3510, _3495, mad(_3505, _71, (_3500 * _69))) + _3515) / _3532);
        _3576 = (_3539 * _3016.x);
        _3577 = (_3539 * _3016.y);
        _3578 = (_3539 * _3016.z);
        _3579 = _3496;
        _3580 = (_3488 * _3484);
        _3581 = (_3488 * _3485);
        _3582 = (_3488 * _3486);
      } else {
        if (and((!(_634 < 1e-07f)), (!(_634 == 1.0f)))) {
          _3562 = min(1.0f, ((((float)((uint)((uint)(_3352.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
          _3563 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3352.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));
          _3564 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3352.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));
          _3566 = rsqrt(dot(float3(_3562, _3563, _3564), float3(_3562, _3563, _3564)));  // [sem: invLength]
          _3571 = _3441;
          _3572 = _634;
          _3573 = _635;
          _3574 = _636;
          _3575 = _637;
          _3576 = _3016.x;
          _3577 = _3016.y;
          _3578 = _3016.z;
          _3579 = _3418;
          _3580 = (_3566 * _3562);
          _3581 = (_3566 * _3563);
          _3582 = (_3566 * _3564);
        } else {
          _3571 = _3441;
          _3572 = _634;
          _3573 = _635;
          _3574 = _636;
          _3575 = _637;
          _3576 = _3016.x;
          _3577 = _3016.y;
          _3578 = _3016.z;
          _3579 = _3418;
          _3580 = 0.0f;
          _3581 = 0.0f;
          _3582 = 0.0f;
        }
      }
      if (and((!(_3572 < 1e-07f)), (!(_3572 == 1.0f)))) {
        _3588 = _frameNumber.x;
        _3599 = (uint)((uint)((((int)((uint)((uint)((uint)(_3588)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_3588)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_3588)) >> 5) + (int)(-939442524)))) + (uint)((uint)((_3077 * _744) + _746));
        _3607 = (uint)((uint)((((int)((uint)((uint)((uint)(_3599)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_3599)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_3599)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_3588));
        _3615 = (uint)((uint)((((int)((uint)((uint)((uint)(_3607)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_3607)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_3607)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_3599));
        _3623 = (uint)((uint)((((int)((uint)((uint)((uint)(_3615)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_3615)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_3615)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_3607));
        _3631 = (uint)((uint)((((int)((uint)((uint)((uint)(_3623)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_3623)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_3623)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_3615));
        _3639 = (uint)((uint)((((int)((uint)((uint)((uint)(_3631)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_3631)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_3631)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_3623));
        _3647 = (uint)((uint)((((int)((uint)((uint)((uint)(_3639)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_3639)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_3639)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_3631));
        _3655 = (uint)((uint)((((int)((uint)((uint)((uint)(_3647)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_3647)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_3647)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_3639));
        _3663 = (uint)((uint)((((int)((uint)((uint)((uint)(_3655)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_3655)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_3655)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_3647));
        _3671 = (uint)((uint)((((int)((uint)((uint)((uint)(_3663)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_3663)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_3663)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_3655));
        _3679 = (uint)((uint)((((int)((uint)((uint)((uint)(_3671)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_3671)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_3671)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_3663));
        _3687 = (uint)((uint)((((int)((uint)((uint)((uint)(_3679)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_3679)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_3679)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_3671));
        _3695 = (uint)((uint)((((int)((uint)((uint)((uint)(_3687)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_3687)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_3687)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_3679));
        _3703 = (uint)((uint)((((int)((uint)((uint)((uint)(_3695)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_3695)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_3695)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_3687));
        _3711 = (uint)((uint)((((int)((uint)((uint)((uint)(_3703)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_3703)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_3703)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_3695));
        _3719 = (uint)((uint)((((int)((uint)((uint)((uint)(_3711)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_3711)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_3711)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_3703));
        if ((_3711 & 16777215) == 0) {
          _3732 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_3719)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_3719)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_3719)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_3711))));
        } else {
          _3732 = _3711;
        }
        _3737 = (uint)(((float)((uint)((uint)(((int)((uint)((uint)(_3732)) * (uint)(-1964877855))) & 16777215)))) * 3.8141013e-06f);
        _3738 = (float)((uint)((uint)(_3588)));
        _3749 = (frac(((_3738 * 92.0f) + _746) * 0.0078125f) * 128.0f) + -64.34062f;
        _3750 = (frac(((_3738 * 71.0f) + _744) * 0.0078125f) * 128.0f) + -72.46562f;
        _3755 = frac(dot(float3((_3749 * _3749), (_3750 * _3750), (_3750 * _3749)), float3(20.390625f, 60.703125f, 2.4281209f)));
        _3771 = _3571 * _3571;
        _3772 = _3771 * 2.0f;
        _3782 = (sqrt((sqrt(1.0f / ((_3772 * _3772) + 1.0f)) + 1.0f) * 0.5f) * 0.95f) * ((((float)((uint)((uint)(reversebits(_3737) ^ ((int)((uint)(_3755 * 2.8747837e+08f))))))) * 2.3283064e-10f) + -0.5f);
        _3785 = frac((((float)((uint)((uint)(((int)((uint)(_3755 * 5.1540816e+07f))) & 65535)))) * 1.5258789e-05f) + (((float)((uint)((uint)(_3737)))) * 0.015625f)) * 6.2831855f;
        _3792 = saturate(sqrt((0.5f - _3782) / (((_3782 + 0.5f) * ((_3771 * _3771) + -1.0f)) + 1.0f)));  // [sem: expr_sat]
        _3795 = sqrt(1.0f - (_3792 * _3792));
        _3798 = cos(_3785) * _3795;
        _3799 = sin(_3785) * _3795;
        _3801 = select((_3582 >= 0.0f), 1.0f, -1.0f);
        _3804 = -0.0f - (1.0f / (_3801 + _3582));
        _3805 = _3581 * _3804;
        _3806 = _3805 * _3580;
        _3807 = _3801 * _3580;
        _3816 = mad(_3792, _3580, mad(_3799, _3806, ((((_3807 * _3580) * _3804) + 1.0f) * _3798)));
        _3820 = mad(_3792, _3581, mad(_3799, (_3801 + (_3805 * _3581)), ((_3798 * _3801) * _3806)));
        _3824 = mad(_3792, _3582, mad(_3799, (-0.0f - _3581), (-0.0f - (_3807 * _3798))));
        _3826 = rsqrt(dot(float3(_3573, _3574, _3575), float3(_3573, _3574, _3575)));  // [sem: invLength]
        _3827 = _3826 * _3573;
        _3828 = _3826 * _3574;
        _3829 = _3826 * _3575;
        _3834 = dot(float3((-0.0f - _3827), (-0.0f - _3828), (-0.0f - _3829)), float3(_3816, _3820, _3824)) * 2.0f;
        _3838 = (_3834 * _3816) + _3827;
        _3839 = (_3834 * _3820) + _3828;
        _3840 = (_3834 * _3824) + _3829;
        bool __defer_3731_4254 = false;
        if (_3571 < 0.3f) {
          _3845 = (float)((uint)((uint)(((int)((uint)((uint)(_3588)) * (uint)(71))) & 255)));
          _3858 = _temporalReprojectionParams.y;
          _3860 = (_3858 * min(0.05f, ((_3579 * 0.005f) + 0.04f))) + frac(frac(dot(float2(((_3845 * 32.665f) + _746), ((_3845 * 11.815f) + _744)), float2(0.06711056f, 0.00583715f))) * 52.982918f);
          _3862 = _viewRelative[2].x;
          _3864 = _viewRelative[2].y;
          _3866 = _viewRelative[2].z;
          _3868 = _viewRelative[2].w;
          _3872 = mad(_3866, _3575, mad(_3864, _3574, (_3862 * _3573))) + _3868;
          _3875 = mad(_3866, _3840, mad(_3864, _3839, (_3862 * _3838)));
          _3881 = select((((_3875 * 10000.0f) + _3872) < _3416), ((_3416 - _3872) / _3875), 10000.0f);
          _3883 = _viewProjRelative[0].x;
          _3884 = _viewProjRelative[1].x;
          _3885 = _viewProjRelative[2].x;
          _3886 = _viewProjRelative[3].x;
          _3888 = _viewProjRelative[0].y;
          _3889 = _viewProjRelative[1].y;
          _3890 = _viewProjRelative[2].y;
          _3891 = _viewProjRelative[3].y;
          _3893 = _viewProjRelative[0].z;
          _3894 = _viewProjRelative[1].z;
          _3895 = _viewProjRelative[2].z;
          _3896 = _viewProjRelative[3].z;
          _3898 = _viewProjRelative[0].w;
          _3899 = _viewProjRelative[1].w;
          _3900 = _viewProjRelative[2].w;
          _3901 = _viewProjRelative[3].w;
          _3913 = mad(_3895, _3575, mad(_3890, _3574, (_3885 * _3573))) + _3900;
          _3917 = mad(_3896, _3575, mad(_3891, _3574, (_3886 * _3573))) + _3901;
          _3921 = (_3881 * _3838) + _3573;
          _3922 = (_3881 * _3839) + _3574;
          _3923 = (_3881 * _3840) + _3575;
          _3939 = mad(_3896, _3923, mad(_3891, _3922, (_3886 * _3921))) + _3901;
          _3940 = (mad(_3893, _3575, mad(_3888, _3574, (_3883 * _3573))) + _3898) / _3917;
          _3941 = (mad(_3894, _3575, mad(_3889, _3574, (_3884 * _3573))) + _3899) / _3917;
          _3942 = _3913 / _3917;
          _3946 = ((mad(_3893, _3923, mad(_3888, _3922, (_3883 * _3921))) + _3898) / _3939) - _3940;
          _3947 = ((mad(_3894, _3923, mad(_3889, _3922, (_3884 * _3921))) + _3899) / _3939) - _3941;
          _3959 = max(0.083333336f, (1.0f / min(1.0f, (max(((_3077 * 0.5f) * abs(_3946)), ((_3078 * 0.5f) * abs(_3947))) * 0.083333336f))));
          _3960 = _3959 * (((mad(_3895, _3923, mad(_3890, _3922, (_3885 * _3921))) + _3900) / _3939) - _3942);
          _3966 = _proj[2].z;
          _3967 = _proj[3].z;
          _3976 = max(abs(_3960), (_3942 - ((mad(_3966, _3579, 0.0f) + _3913) / (mad(_3967, _3579, 0.0f) + _3917)))) * 0.083333336f;
          _3978 = (_3946 * 0.041666668f) * _3959;
          _3980 = (_3947 * -0.041666668f) * _3959;
          _3981 = _3960 * 0.083333336f;
          _3988 = max(_3860, (1.0f / max((abs(_3978) * _3077), (abs(_3980) * _3078))));
          _3995 = 0.5f / _3077;
          _3997 = (((_3940 * 0.5f) + 0.5f) + (_3988 * _3978));
          _3998 = ((0.5f - (_3941 * 0.5f)) + (_3988 * _3980));
          _3999 = ((_3988 * _3981) + _3942);
          _4000 = _3860;
          _4001 = 0.0f;
          _4002 = 0;
          _4003 = 0.0f;
          int __loop_exit_3996 = -1;
          while(true) {
            _4004 = 1.0f - _3995;
            _4012 = __3__36__0__0__g_depthOpaque.Load(int3(((int)(min(max(_3997, _3995), _4004) * _3077)), ((int)(_3998 * _3078)), 0));
            _4016 = ((float)((uint)((uint)(_4012.x & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_depthOpaque_load_derived]
            _4018 = _3999 - _4016;
            _4020 = _nearFarProj.x;
            _4025 = (_4020 / max(1e-07f, _4016)) - (_4020 / max(1e-07f, _3999));
            bool __branch_chain_3996;
            if (!(abs(_4018 + _3976) < _3976)) {
              _4034 = 0;
              __branch_chain_3996 = true;
            } else {
              _4031 = (_4025 > (_3579 * -0.5f));
              _4032 = (int)(uint)(_4031);
              if (!_4031) {
                _4034 = _4032;
                __branch_chain_3996 = true;
              } else {
                _4052 = _4032;
                _4053 = _4001;
                __branch_chain_3996 = false;
              }
            }
            if (__branch_chain_3996) {
              if (and((_4001 == 0.0f), (_4018 < 0.0f))) {
                _4052 = _4034;
                _4053 = (-0.0f - _4025);
              } else {
                if (_4001 > 0.0f) {
                  _4044 = _3881 * 0.125f;
                  if (or((_4001 < _4044), (_4018 > 0.0f))) {
                    _4052 = ((int)(uint)((int)((_4001 - _4044) < 0.0f)));
                    _4053 = 0.0f;
                  } else {
                    _4052 = _4034;
                    _4053 = _4001;
                  }
                } else {
                  _4052 = _4034;
                  _4053 = _4001;
                }
              }
            }
            if (and(((_4012.x & 2130706432) != 0), (_4052 != 0))) {
              __loop_exit_3996 = 0;
              break;
            } else {
              _4143 = ((uint)_4002 < (uint)11);
              _4148 = select(_4143, (_3997 + _3978), _3997);
              _4149 = select(_4143, (_3998 + _3980), _3998);
              _4150 = select(_4143, (_3999 + _3981), _3999);
              _4151 = select(_4143, (_4000 + 1.0f), _4000);
              _4152 = select(_4143, _4016, _4003);
              _4153 = (int)(_4002) + (int)(1);
              if ((uint)_4153 < (uint)12) {
                _3997 = _4148;
                _3998 = _4149;
                _3999 = _4150;
                _4000 = _4151;
                _4001 = _4053;
                _4002 = _4153;
                _4003 = _4152;
                continue;
              } else {
                _4165 = 0.0f;
                _4166 = 0.0f;
                _4167 = -1.0f;
                _4168 = _4152;
              }
            }
            __loop_exit_3996 = 1;
            break;
            break;
          }
          if (__loop_exit_3996 == 0) {
            _4058 = (_4002 == 0);
            if (!_4058) {
              _4060 = _3997 - _3978;
              _4061 = _3998 - _3980;
              _4062 = _3999 - _3981;
              _4069 = (_3960 * 0.041666668f) + _4062;
              _4081 = ((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(((int)(min(max(((_3978 * 0.5f) + _4060), _3995), _4004) * _3077)), ((int)(((_3980 * 0.5f) + _4061) * _3078)), 0)))).x) & 16777215)))) * 5.960465e-08f;
              _4082 = _4069 - _4081;
              if (!(abs(_4082 + _3976) < _3976) || !((((_nearFarProj.x) / max(1e-07f, _4081)) - ((_nearFarProj.x) / max(1e-07f, _4069))) > (_3579 * -0.2f))) {
                _4098 = _4016;
                _4099 = _4018;
                _4100 = 0.5f;
                _4101 = 1.0f;
              } else {
                _4098 = _4081;
                _4099 = _4082;
                _4100 = 0.0f;
                _4101 = 0.5f;
              }
              _4103 = (_4101 + _4100) * 0.5f;
              _4109 = (_4103 * _3981) + _4062;
              _4121 = ((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(((int)(min(max(((_4103 * _3978) + _4060), _3995), _4004) * _3077)), ((int)(((_4103 * _3980) + _4061) * _3078)), 0)))).x) & 16777215)))) * 5.960465e-08f;
              _4122 = _4109 - _4121;
              if (!(abs(_4122 + _3976) < _3976) || !((((_nearFarProj.x) / max(1e-07f, _4121)) - ((_nearFarProj.x) / max(1e-07f, _4109))) > (_3579 * -0.2f))) {
                _4633 = _4098;
                _4634 = _4099;
                _4635 = _4101;
              } else {
                _4633 = _4121;
                _4634 = _4122;
                _4635 = _4103;
              }
              _4636 = _4635 * _3978;
              _4637 = _4635 * _3980;
              _4638 = _4635 * _3981;
              _4639 = _4636 + _4060;
              _4640 = _4637 + _4061;
              _4641 = _4638 + _4062;
              _4127 = _4636;
              _4128 = _4637;
              _4129 = _4638;
              _4130 = _4639;
              _4131 = _4640;
              _4132 = _4641;
              _4133 = _4633;
              _4134 = _4634;
            } else {
              _4127 = _3978;
              _4128 = _3980;
              _4129 = _3981;
              _4130 = _3997;
              _4131 = _3998;
              _4132 = _3999;
              _4133 = _4016;
              _4134 = _4018;
            }
            _4135 = _4003 - _4133;
            if (!_4058) {
              _4156 = (saturate(_4135 / (_4135 - _4134)) - min(_4000, 1.0f));
            } else {
              _4156 = 0.0f;
            }
            _4165 = ((_4156 * _4127) + _4130);
            _4166 = ((_4156 * _4128) + _4131);
            _4167 = ((_4156 * _4129) + _4132);
            _4168 = _4003;
          }
          if (_4167 < 0.0f) {
            _4174 = (_3838 * 100000.0f) + _3573;
            _4175 = (_3839 * 100000.0f) + _3574;
            _4176 = (_3840 * 100000.0f) + _3575;
            _4188 = mad(_3896, _4176, mad(_3891, _4175, (_3886 * _4174))) + _3901;
            _4189 = (mad(_3893, _4176, mad(_3888, _4175, (_3883 * _4174))) + _3898) / _4188;
            _4190 = (mad(_3894, _4176, mad(_3889, _4175, (_3884 * _4174))) + _3899) / _4188;
            _4193 = (_4189 * 0.5f) + 0.5f;
            _4194 = 0.5f - (_4190 * 0.5f);
            _4205 = abs(((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(((int)(_4193 * _3077)), ((int)(_4194 * _3078)), 0)))).x) & 16777215)))) * 5.960465e-08f);
            if (or((_4205 < 1e-07f), (_4205 == 1.0f))) {
              _4221 = and(and((_4189 > -1.0f), (_4189 < 1.0f)), and((_4190 > -1.0f), (_4190 < 1.0f)));
              _4226 = select(_4221, _4193, _4165);
              _4227 = select(_4221, _4194, _4166);
              _4228 = select(_4221, ((mad(_3895, _4176, mad(_3890, _4175, (_3885 * _4174))) + _3900) / _4188), _4167);
            } else {
              _4226 = _4165;
              _4227 = _4166;
              _4228 = _4167;
            }
          } else {
            _4226 = _4165;
            _4227 = _4166;
            _4228 = _4167;
          }
          if (!(_4228 > 0.0f) || ((_4228 > 0.0f) && (!(and(and((_4226 >= 0.0f), (_4226 <= 1.0f)), and((_4227 >= 0.0f), (_4227 <= 1.0f)))))) || (((_4228 > 0.0f) && (and(and((_4226 >= 0.0f), (_4226 <= 1.0f)), and((_4227 >= 0.0f), (_4227 <= 1.0f))))) && (!(abs(((_nearFarProj.x) / max(1e-07f, _4228)) - ((_nearFarProj.x) / max(1e-07f, _4168))) < (_3579 * 0.2f))))) {
            __defer_3731_4254 = true;
          } else {
            _4250 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_4226, _4227), 0.0f);
            _4367 = _4250.x;
            _4368 = _4250.y;
            _4369 = _4250.z;
          }
        } else {
          __defer_3731_4254 = true;
        }
        if (__defer_3731_4254) {
          if (_3468) {
            _4258 = __3__36__0__0__g_environmentColor.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(_3838, _3839, _3840), 0.0f);
            _4263 = 0;
            while(true) {
              _4265 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4263) + (int)(20)))];
              _4266 = _4265.x;
              _4267 = _4265.y;
              _4268 = _4265.z;
              _4269 = _4265.w;
              _4283 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
              _4284 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
              _4285 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
              _4293 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4263) + (int)(36)))];
              _4294 = _4293.x;
              _4295 = _4293.y;
              _4296 = _4293.z;
              _4303 = (int)(floor(((_4283 + _3573) * _4269) + _4294));
              _4304 = (int)(floor(((_4284 + _3574) * _4269) + _4295));
              _4305 = (int)(floor(((_4285 + _3575) * _4269) + _4296));
              if (!and(and(and(((int)_4303 >= (int)((int)(_4266 + -63.0f))), ((int)_4303 < (int)((int)(_4266 + 63.0f)))), and(((int)_4304 >= (int)((int)(_4267 + -31.0f))), ((int)_4304 < (int)((int)(_4267 + 31.0f))))), and(((int)_4305 >= (int)((int)(_4268 + -63.0f))), ((int)_4305 < (int)((int)(_4268 + 63.0f)))))) {
                _4318 = (int)(_4263) + (int)(1);
                if ((uint)_4318 < (uint)8) {
                  _4263 = _4318;
                  continue;
                } else {
                  _4321 = -10000;
                }
              } else {
                _4321 = _4263;
              }
              break;
              break;
            }
            if (!((uint)_4321 > (uint)3)) {
              _4325 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.x;
              _4326 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.y;
              _4327 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.z;
              _4332 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x;
              _4333 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y;
              _4334 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z;
              _4341 = 1.0f / ((float)((uint)((uint)(1) << (_4321 & 31))));
              _4345 = frac(((_4327 * _3575) + _4334) * _4341);
              _4362 = saturate(1.0f - ((__3__36__0__1__g_skyVisibilityVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3((((_4325 * _3573) + _4332) * _4341), (((_4326 * _3574) + _4333) * _4341), (((((float)((uint)((uint)((uint)(_4321)) * (uint)(66)))) + 1.0f) + ((select((_4345 < 0.0f), 1.0f, 0.0f) + _4345) * 64.0f)) * 0.003787879f)), 0.0f)).x));
            } else {
              _4362 = 1.0f;  // [sem: expr_sat]
            }
            _4367 = (_4362 * _4258.x);
            _4368 = (_4362 * _4258.y);
            _4369 = (_4362 * _4258.z);
          } else {
            _4367 = 0.0f;
            _4368 = 0.0f;
            _4369 = 0.0f;
          }
        }
        _4374 = 0.7f / min(max(max(max(_3463, _3464), _3465), 0.01f), 0.7f);
        _4392 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, saturate(dot(float3(_3838, _3839, _3840), float3(_3580, _3581, _3582)))), (1.0f - _3571)), 0.0f);
        _4408 = _3572;
        _4409 = _3573;
        _4410 = _3574;
        _4411 = _3575;
        _4412 = _3576;
        _4413 = _3577;
        _4414 = _3578;
        _4415 = ((((_4392.x * ((((_4374 * _3463) + -0.04f) * _3437) + 0.04f)) + _4392.y) * _4367) + _3412);
        _4416 = ((((_4392.x * ((((_4374 * _3464) + -0.04f) * _3437) + 0.04f)) + _4392.y) * _4368) + _3413);
        _4417 = ((((_4392.x * ((((_4374 * _3465) + -0.04f) * _3437) + 0.04f)) + _4392.y) * _4369) + _3414);
        _4418 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
        _4419 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
        _4420 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      } else {
        _4408 = _3572;
        _4409 = _3573;
        _4410 = _3574;
        _4411 = _3575;
        _4412 = _3576;
        _4413 = _3577;
        _4414 = _3578;
        _4415 = _3412;
        _4416 = _3413;
        _4417 = _3414;
        _4418 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
        _4419 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
        _4420 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      }
    } else {
      _4408 = _634;
      _4409 = _635;
      _4410 = _636;
      _4411 = _637;
      _4412 = _3016.x;
      _4413 = _3016.y;
      _4414 = _3016.z;
      _4415 = 0.0f;
      _4416 = 0.0f;
      _4417 = 0.0f;
      _4418 = (_120.x * 4.0f);  // [sem: _3__36__0__0__g_character_load_derived]
      _4419 = (_120.y * 4.0f);  // [sem: _3__36__0__0__g_character_load_derived]
      _4420 = (_120.z * 4.0f);  // [sem: _3__36__0__0__g_character_load_derived]
    }
    _4422 = __3__36__0__0__g_texFroxelLight.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_3095, _3096, _3075), 0.0f);
    _4426 = 1.0f - _267;
    _4437 = __3__36__0__0__g_sceneSpecular.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y), 0.0f);
    _4445 = __3__36__0__0__g_baseColor.Load(int3(_3344, _3345, 0));  // [sem: _3__36__0__0__g_baseColor_load]
    _4451 = ((float)((uint)((uint)(((uint)((uint)(_4445.x)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _4454 = ((float)((uint)((uint)(_4445.x & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _4458 = ((float)((uint)((uint)(((uint)((uint)(_4445.y)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _4462 = saturate(_4451 * _4451);  // [sem: expr_sat]
    _4463 = saturate(_4454 * _4454);  // [sem: expr_sat]
    _4464 = saturate(_4458 * _4458);  // [sem: expr_sat]
    _4484 = __3__36__0__0__g_dlssRRNormalRoughnessOpaque.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_632, _633), 0.0f);
    _4490 = rsqrt(dot(float3(_4484.x, _4484.y, _4484.z), float3(_4484.x, _4484.y, _4484.z)));  // [sem: invLength]
    _4491 = _4490 * _4484.x;
    _4492 = _4490 * _4484.y;
    _4493 = _4490 * _4484.z;
    _4495 = rsqrt(dot(float3(_4409, _4410, _4411), float3(_4409, _4410, _4411)));  // [sem: invLength]
    _4503 = _4484.w * _4484.w;
    _4504 = abs(dot(float3(_4491, _4492, _4493), float3((-0.0f - (_4409 * _4495)), (-0.0f - (_4410 * _4495)), (-0.0f - (_4411 * _4495)))));
    _4505 = _4504 * _4504;
    _4506 = _4505 * _4504;
    _4508 = (_4503 * _4503) * _4503;
    _4535 = mad(0.04f, max(0.0f, ((1.0f / dot(float3(mad(-1.36772f, _4506, mad(3.59685f, _4505, 1.0f)), mad(9.22949f, _4506, mad(-16.3174f, _4505, 9.04401f)), mad(-20.2123f, _4506, mad(19.7886f, _4505, 5.56589f))), float3(1.0f, _4503, _4508))) * dot(float2(mad(3.32707f, _4504, 0.0365463f), mad(-9.04756f, _4504, 9.0632f)), float2(1.0f, _4503)))), max(0.0f, ((1.0f / dot(float3(mad(59.4188f, _4506, mad(2.92338f, _4504, 1.0f)), mad(222.592f, _4506, mad(-27.0302f, _4504, 20.3225f)), mad(316.627f, _4506, mad(626.13f, _4504, 121.563f))), float3(1.0f, _4503, _4508))) * dot(float2(mad(-1.28514f, _4504, 0.99044f), mad(-0.755907f, _4504, 1.29678f)), float2(1.0f, _4503)))));
    __3__38__0__1__g_dlssRRDiffuseAlbedoUAV[int2(_63, _64)] = float4(saturate(((_4463 * 0.33951f) + (_4462 * 0.61312f)) + (_4464 * 0.04737f)), saturate(((_4463 * 0.91636f) + (_4462 * 0.0702f)) + (_4464 * 0.01345f)), saturate(((_4463 * 0.10958f) + (_4462 * 0.02062f)) + (_4464 * 0.8698f)), 1.0f);
    __3__38__0__1__g_dlssRRSpecularAlbedoUAV[int2(_63, _64)] = float4(_4535, _4535, _4535, 1.0f);
    __3__38__0__1__g_dlssRRNormalRoughnessUAV[int2(_63, _64)] = float4(_4491, _4492, _4493, _4484.w);
    [branch]
    if (_582) {
      __3__38__0__1__g_depthOpaqueTintColorRefractedUAV[int2(_63, _64)] = int2(((int)min((uint)(16777215), (uint)(((int)((uint)((_4408 * 1.6777215e+07f) + 0.499999f)))))), ((int)((int)((int)(((int)((uint)((uint)(saturate(sqrt(saturate(_2102))) * 255.0f)) << 8)) & 65280) | (int)(((int)((uint)((uint)(saturate(sqrt(saturate(_2101))) * 255.0f)) << 16)) & 16711680)) | (int)(((int)((uint)(saturate(sqrt(saturate(_2103))) * 255.0f))) & 255)) | (int)((int)((uint)((uint)(saturate(select(_3307, 1.0f, 0.0f)) * 255.0f)) << 24))));
    }
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The direct beam's transmittance is converted to working space earlier in this shader, and the lit refraction result carrying it is converted a second time here; because the matrix rows sum to one that second pass only desaturates. On uses the single conversion, so low-sun light keeps the colour of the sky it arrives through, while every other term of the output is unchanged. Off is the exact vanilla double conversion. The gate is on the whole assignment because the in-scattering terms and the froxel term are summed in a single interleaved expression, so the second matrix application is not a separable sub-expression.
    _4617 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (((((((((min(60000.0f, _3008) * _4426) + _2382) + _3328) + 0.0f) + 0.0f) + ((_2101 * _322) * (((((_4415 + _4412) * _3311) + _3308) * _3306) + _3303))) + select(_253, (_4418 * _4422.x), 0.0f)) + (_4437.x * _323))) : (((((((((min(60000.0f, _3008) * _4426) + _2382) + (_3328 * 0.61312f)) + (_3329 * 0.33951f)) + (_3330 * 0.04737f)) + ((_2101 * _322) * (((((_4415 + _4412) * _3311) + _3308) * _3306) + _3303))) + select(_253, (_4418 * _4422.x), 0.0f)) + (_4437.x * _323)));
    _4618 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (((((((((min(60000.0f, _3009) * _4426) + _2383) + 0.0f) + _3329) + 0.0f) + ((_2102 * _322) * (((((_4416 + _4413) * _3312) + _3309) * _3306) + _3304))) + select(_253, (_4419 * _4422.y), 0.0f)) + (_4437.y * _323))) : (((((((((min(60000.0f, _3009) * _4426) + _2383) + (_3328 * 0.0702f)) + (_3329 * 0.91636f)) + (_3330 * 0.01345f)) + ((_2102 * _322) * (((((_4416 + _4413) * _3312) + _3309) * _3306) + _3304))) + select(_253, (_4419 * _4422.y), 0.0f)) + (_4437.y * _323)));
    _4619 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (((((((((min(60000.0f, _3010) * _4426) + _2384) + 0.0f) + 0.0f) + _3330) + ((_2103 * _322) * (((((_4417 + _4414) * _3313) + _3310) * _3306) + _3305))) + select(_253, (_4420 * _4422.z), 0.0f)) + (_4437.z * _323))) : (((((((((min(60000.0f, _3010) * _4426) + _2384) + (_3328 * 0.02062f)) + (_3329 * 0.10958f)) + (_3330 * 0.8698f)) + ((_2103 * _322) * (((((_4417 + _4414) * _3313) + _3310) * _3306) + _3305))) + select(_253, (_4420 * _4422.z), 0.0f)) + (_4437.z * _323)));
    // RenoDX: <<< [Patch: DirectLightMatrixFix]
    _4620 = 1.0f;  // [sem: _3__36__0__0__g_sceneColor_sampleLod_derived]
  }
  SV_Target.x = _4617;
  SV_Target.y = _4618;
  SV_Target.z = _4619;
  SV_Target.w = _4620;
  return SV_Target;
}
