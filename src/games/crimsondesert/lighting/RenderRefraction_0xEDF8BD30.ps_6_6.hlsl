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
  uint _57;
  uint _58;
  float _60;
  float _63;
  float _65;
  float _66;
  float _68;
  float _69;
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
  float _102;
  float _103;
  float _104;
  float _105;
  float _107;
  float _108;
  float _109;
  float _110;
  float _111;
  float _112;
  float4 _114;
  uint2 _120;
  int _122;
  float _233;
  float _234;
  float _235;
  float _236;
  float _240;
  float _241;
  float _242;
  float _243;
  float _244;
  float _258;
  float _261;
  bool _262;
  float _306;
  float _316;
  float _317;
  float _413;
  float _414;
  float _415;
  float _416;
  float _417;
  float _418;
  float _440;
  float _441;
  float _442;
  float _533;
  float _534;
  float _601;
  float _602;
  float _603;
  float _604;
  float _605;
  float _606;
  int _858;
  float _894;
  float _895;
  float _896;
  float _897;
  int _898;
  int _937;
  float _973;
  float _974;
  float _975;
  float _976;
  int _977;
  int _978;
  int _979;
  int _1031;
  float _1068;
  float _1069;
  float _1070;
  float _1071;
  int _1072;
  int _1073;
  int _1119;
  float _1150;
  float _1151;
  float _1152;
  float _1153;
  int _1154;
  int _1155;
  float _1174;
  float _1246;
  float _1262;
  float _1263;
  float _1264;
  float _1286;
  float _1318;
  float _1342;
  float _1400;
  float _1500;
  float _1501;
  float _1502;
  int _1545;
  int _1603;
  int _1682;
  int _1740;
  int _1742;
  int _1800;
  int _1858;
  float _1906;
  float _1907;
  float _1908;
  float _1909;
  float _1921;
  float _1922;
  float _1923;
  float _1924;
  float _2027;
  float _2038;
  float _2351;
  float _2352;
  float _2353;
  float _2475;
  float _2495;
  float _2496;
  float _2497;
  float _2498;
  float _2512;
  float _2513;
  float _2514;
  float _2519;
  float _2520;
  float _2521;
  float _2554;
  float _2608;
  float _2714;
  float _2715;
  float _2716;
  float _2821;
  float _2822;
  float _2823;
  float _2824;
  float _2879;
  float _2880;
  float _2881;
  float _2892;
  float _2893;
  float _2894;
  float _2935;
  float _2957;
  float _3007;
  float _3008;
  float _3009;
  bool _3018;
  float _3019;
  float _3020;
  float _3021;
  float _3022;
  float _3051;
  float _3052;
  float _3053;
  int _3054;
  int _3055;
  int _3056;
  float _3146;
  float _3147;
  float _3181;
  float _3182;
  float _3183;
  float _3184;
  bool _3185;
  float _3186;
  float _3187;
  float _3188;
  float _3189;
  float _3190;
  float _3191;
  float _3206;
  float _3207;
  float _3208;
  float _3291;
  float _3292;
  float _3293;
  float _3294;
  float _3295;
  float _3296;
  float _3492;
  float _3493;
  float _3494;
  float _3495;
  float4 _127;
  uint4 _134;
  float4 _137;
  float _143;
  float _144;
  bool _148;
  float _158;
  float _159;
  float _160;
  float _162;
  float _163;
  float _164;
  float _165;
  float _178;
  float _179;
  float _182;
  float _183;
  float _187;
  float _189;
  float _190;
  float _191;
  float _192;
  float _194;
  float _197;
  float _199;
  float _211;
  float _215;
  float _219;
  float _221;
  float _227;
  float _228;
  float _229;
  float _230;
  bool _246;
  bool _247;
  float _248;
  float _271;
  float _272;
  float _273;
  float _274;
  float _275;
  float _278;
  float _279;
  float _281;
  float _282;
  float _286;
  float _290;
  float _291;
  float _292;
  float _295;
  float _296;
  float _297;
  float _300;
  float _307;
  int _320;
  int _321;
  float _326;
  float _327;
  float _337;
  float _338;
  float _348;
  float _349;
  float _351;
  float _352;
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
  float _385;
  float _386;
  float _387;
  float _388;
  float _390;
  float _391;
  float _392;
  float _393;
  float _394;
  float _400;
  float _401;
  float _402;
  float _403;
  float _404;
  float _419;
  float _424;
  float _432;
  float _449;
  float _457;
  float _461;
  float _462;
  float _463;
  float _465;
  float _466;
  float _467;
  float _469;
  float _470;
  float _471;
  float _473;
  float _474;
  float _475;
  float _477;
  float _478;
  float _479;
  float _491;
  float _500;
  float _503;
  float _505;
  float _527;
  float _538;
  float _540;
  float _544;
  float _545;
  float _546;
  int _549;
  int _550;
  float _555;
  float _556;
  float _573;
  float _575;
  float _577;
  float _578;
  float _594;
  float4 _617;
  float _622;
  float _635;
  float _636;
  float _637;
  float _638;
  float _639;
  float _640;
  float _653;
  float _654;
  float _655;
  float _668;
  float _669;
  float _670;
  float _672;
  float _673;
  float _674;
  float _675;
  float _676;
  float _677;
  float _678;
  float _680;
  float _681;
  float _682;
  float _684;
  float _685;
  float _686;
  float _688;
  float _689;
  float _690;
  float _692;
  float _693;
  float _694;
  float _696;
  float _697;
  float _698;
  float _710;
  int _712;
  uint _725;
  uint _733;
  uint _741;
  uint _749;
  uint _757;
  uint _765;
  uint _773;
  uint _781;
  uint _789;
  uint _797;
  uint _805;
  uint _813;
  uint _821;
  uint _829;
  uint _837;
  uint _845;
  bool _847;
  float _873;
  float _874;
  float _875;
  float _876;
  bool _887;
  float _900;
  float _901;
  float _902;
  float _904;
  float _905;
  float _906;
  float _908;
  float _909;
  float _910;
  float _912;
  float _913;
  float _914;
  float _926;
  float _952;
  float _953;
  bool _964;
  bool _980;
  float _983;
  float _984;
  float _985;
  float _987;
  float _988;
  float _989;
  float _990;
  float _991;
  float _992;
  float _994;
  float _995;
  float _996;
  float _998;
  float _999;
  float _1000;
  float _1002;
  float _1003;
  float _1004;
  float _1006;
  float _1007;
  float _1008;
  float _1020;
  float _1032;
  float _1033;
  float _1040;
  float _1042;
  float _1046;
  float _1047;
  float _1048;
  float _1049;
  bool _1060;
  float _1075;
  float _1076;
  float _1077;
  float _1078;
  float _1079;
  float _1080;
  float _1082;
  float _1083;
  float _1084;
  float _1086;
  float _1087;
  float _1088;
  float _1090;
  float _1091;
  float _1092;
  float _1094;
  float _1095;
  float _1096;
  float _1108;
  float _1130;
  float _1131;
  bool _1142;
  float _1158;
  float _1159;
  float _1176;
  float _1177;
  float _1178;
  float _1180;
  float _1181;
  float _1182;
  float _1184;
  float _1185;
  float _1186;
  float _1188;
  float _1189;
  float _1190;
  float _1194;
  float _1198;
  float _1202;
  float _1217;
  float4 _1221;
  float _1226;
  float _1231;
  float _1233;
  float _1240;
  float _1249;
  bool _1250;
  float _1253;
  float _1256;
  float _1257;
  float _1259;
  float _1260;
  float _1267;
  float _1271;
  float _1273;
  float _1277;
  float _1278;
  float _1281;
  float _1288;
  float _1293;
  float _1295;
  float _1303;
  float _1305;
  float _1309;
  float _1310;
  float _1313;
  float _1320;
  float _1325;
  float _1327;
  float _1333;
  float _1334;
  float _1335;
  float _1336;
  float _1344;
  float _1345;
  float _1351;
  float _1356;
  float _1358;
  float _1362;
  float _1370;
  float _1377;
  float2 _1405;
  int _1409;
  float _1422;
  float _1423;
  float _1427;
  float _1429;
  float _1445;
  float _1446;
  float _1447;
  float _1466;
  float _1468;
  float _1473;
  float _1481;
  float _1485;
  float _1488;
  float _1494;
  float _1515;
  float _1516;
  float _1524;
  float _1526;
  float _1533;
  float _1535;
  float _1537;
  float _1539;
  float _1541;
  float _1543;
  float4 _1547;
  float _1548;
  float _1549;
  float _1550;
  float _1551;
  float _1565;
  float _1566;
  float _1567;
  float4 _1575;
  float _1576;
  float _1577;
  float _1578;
  int _1585;
  int _1586;
  int _1587;
  int _1600;
  float _1607;
  float _1608;
  float _1609;
  float _1614;
  float _1615;
  float _1616;
  float _1617;
  float _1618;
  float _1619;
  float _1623;
  float _1624;
  float _1625;
  float _1627;
  float _1636;
  float4 _1639;
  float4 _1645;
  float _1661;
  float _1664;
  float _1666;
  float _1667;
  float _1668;
  int _1678;
  float4 _1684;
  float _1685;
  float _1686;
  float _1687;
  float _1688;
  float _1702;
  float _1703;
  float _1704;
  float4 _1712;
  float _1713;
  float _1714;
  float _1715;
  int _1722;
  int _1723;
  int _1724;
  int _1737;
  float _1748;
  float _1749;
  float _1750;
  float _1752;
  float _1761;
  float4 _1762;
  float4 _1767;
  float _1783;
  float _1786;
  float _1788;
  float _1789;
  float _1790;
  float4 _1802;
  float _1803;
  float _1804;
  float _1805;
  float _1806;
  float _1820;
  float _1821;
  float _1822;
  float4 _1830;
  float _1831;
  float _1832;
  float _1833;
  int _1840;
  int _1841;
  int _1842;
  int _1855;
  float _1862;
  float _1863;
  float _1864;
  float _1866;
  float _1875;
  float4 _1876;
  float4 _1881;
  float _1897;
  float _1900;
  float _1910;
  float _1926;
  float _1927;
  float _1928;
  float _1929;
  float _1931;
  float _1932;
  float _1933;
  float _1934;
  float _1936;
  float _1937;
  float _1938;
  float _1939;
  float _1941;
  float _1942;
  float _1943;
  float _1944;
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
  float _1962;
  float _1963;
  float _1964;
  float _1966;
  float _1967;
  float _1968;
  float _1971;
  float _1972;
  float _1973;
  float _2001;
  float _2002;
  float _2003;
  float _2009;
  float _2039;
  float _2049;
  float _2050;
  float _2051;
  float _2052;
  float _2066;
  float _2070;
  float _2071;
  float _2072;
  float _2082;
  float _2083;
  float _2084;
  float _2086;
  float _2087;
  float _2088;
  float _2089;
  float _2090;
  float _2091;
  float _2093;
  float _2095;
  float _2097;
  float _2098;
  float _2111;
  float _2114;
  float _2115;
  float _2117;
  float _2125;
  float _2135;
  float _2136;
  float _2137;
  float _2172;
  float _2185;
  float _2186;
  float _2187;
  float _2189;
  float _2193;
  float _2194;
  float _2195;
  float _2196;
  float _2197;
  float _2198;
  bool _2200;
  float _2204;
  float _2205;
  float _2206;
  bool _2207;
  float _2211;
  float _2212;
  float _2213;
  float _2214;
  float _2215;
  float _2216;
  float _2217;
  float _2221;
  bool _2222;
  float _2223;
  float _2224;
  float _2225;
  float _2228;
  float _2235;
  float _2236;
  float _2237;
  float _2240;
  float _2244;
  bool _2245;
  float _2248;
  float _2255;
  float _2256;
  float _2257;
  float _2260;
  float _2261;
  float _2262;
  float _2263;
  float _2264;
  float _2265;
  float _2266;
  float _2267;
  float _2270;
  float _2273;
  float _2276;
  float _2279;
  float _2289;
  float _2293;
  float _2299;
  float _2302;
  float _2305;
  float _2307;
  float _2312;
  float _2315;
  float _2322;
  float _2327;
  float _2332;
  float _2346;
  float _2354;
  float _2355;
  float _2356;
  float _2357;
  float _2358;
  float _2359;
  float _2362;
  int _2366;
  int _2367;
  int _2370;
  float _2377;
  int _2379;
  uint2 _2383;
  int _2390;
  uint _2398;
  int _2400;
  float2 _2410;
  float _2413;
  float _2414;
  float _2415;
  float _2416;
  float _2418;
  float _2419;
  float _2420;
  float _2421;
  int _2423;
  int _2424;
  int _2426;
  int _2427;
  float _2434;
  float _2435;
  float _2441;
  float _2442;
  float _2443;
  float _2445;
  float _2446;
  float _2447;
  float _2448;
  float _2452;
  float _2453;
  float _2454;
  float _2456;
  float _2457;
  float _2458;
  float _2459;
  float _2462;
  float _2465;
  float _2468;
  float _2476;
  float _2500;
  float _2504;
  float _2522;
  float _2523;
  float _2524;
  float _2530;
  float _2531;
  float _2532;
  float _2533;
  float _2534;
  bool _2535;
  float _2539;
  float _2555;
  float _2556;
  float _2561;
  float _2565;
  float _2566;
  float _2567;
  float _2569;
  float _2570;
  float _2571;
  float _2572;
  float _2573;
  float _2575;
  float _2577;
  float _2582;
  float _2583;
  float _2585;
  float _2600;
  float _2620;
  float _2627;
  float _2628;
  float _2629;
  float _2630;
  float _2635;
  float _2636;
  float _2637;
  float _2638;
  float _2640;
  float _2641;
  float _2642;
  float _2643;
  float _2647;
  float _2648;
  float _2649;
  float _2651;
  float _2652;
  float _2653;
  float _2654;
  float _2657;
  float _2660;
  float _2663;
  float _2665;
  float _2666;
  float _2667;
  float _2668;
  float _2675;
  float _2678;
  float _2686;
  bool _2689;
  bool _2690;
  bool _2691;
  bool _2692;
  float _2708;
  float _2717;
  float _2718;
  float _2719;
  float _2720;
  float _2724;
  float _2725;
  float _2726;
  float _2727;
  float _2729;
  float _2734;
  float _2738;
  float _2739;
  float _2740;
  float _2744;
  float _2748;
  float _2763;
  float _2767;
  float _2777;
  float _2781;
  float _2791;
  float _2799;
  float _2803;
  float _2804;
  float _2805;
  float _2813;
  float _2826;
  float _2827;
  float _2828;
  float _2829;
  float _2830;
  float _2831;
  float _2832;
  float _2834;
  float _2835;
  float _2836;
  float _2837;
  float _2839;
  float _2841;
  float _2843;
  float _2847;
  float _2848;
  float _2850;
  float _2864;
  float _2871;
  float4 _2900;
  float _2909;
  float _2911;
  float _2913;
  float _2914;
  float _2936;
  float _2959;
  float _2960;
  float _2961;
  float _2976;
  float _2977;
  float4 _2979;
  float4 _2984;
  float _2990;
  float _2994;
  float _2995;
  float _2996;
  float _2997;
  bool _3012;
  int _3038;
  int _3039;
  float _3041;
  float _3042;
  float _3043;
  int _3048;
  int _3057;
  float _3060;
  float _3066;
  float _3068;
  float _3072;
  bool _3073;
  float _3074;
  float _3082;
  float _3083;
  float _3084;
  float _3086;
  bool _3087;
  int _3089;
  int _3091;
  int _3092;
  uint _3114;
  int _3115;
  int _3117;
  float _3129;
  float _3132;
  float _3137;
  float _3138;
  float _3150;
  float _3151;
  float4 _3153;
  float4 _3158;
  float _3195;
  bool _3218;
  int _3223;
  int _3224;
  float _3264;
  float _3265;
  float _3266;
  float _3267;
  float _3280;
  float _3281;
  float _3282;
  float _3283;
  float _3286;
  float4 _3298;
  float _3302;
  float4 _3313;
  uint4 _3320;
  float _3326;
  float _3329;
  float _3333;
  float _3337;
  float _3338;
  float _3339;
  float4 _3359;
  float _3365;
  float _3366;
  float _3367;
  float _3368;
  float _3370;
  float _3378;
  float _3379;
  float _3380;
  float _3381;
  float _3383;
  float _3410;
  int __loop_jump_target = -1;
  _57 = (uint)(SV_Position.x);
  _58 = (uint)(SV_Position.y);
  _60 = __3__36__0__0__g_depthTranslucent.Load(int3(_57, _58, 0));  // [sem: _3__36__0__0__g_depthTranslucent_load]
  _63 = (TEXCOORD.x * 2.0f) + -1.0f;
  _65 = 1.0f - (TEXCOORD.y * 2.0f);
  _66 = max(1e-07f, _60.x);  // [sem: _3__36__0__0__g_depthTranslucent_load_derived]
  _68 = _invViewProjRelative[0].x;
  _69 = _invViewProjRelative[1].x;
  _70 = _invViewProjRelative[2].x;
  _71 = _invViewProjRelative[3].x;
  _73 = _invViewProjRelative[0].y;
  _74 = _invViewProjRelative[1].y;
  _75 = _invViewProjRelative[2].y;
  _76 = _invViewProjRelative[3].y;
  _78 = _invViewProjRelative[0].z;
  _79 = _invViewProjRelative[1].z;
  _80 = _invViewProjRelative[2].z;
  _81 = _invViewProjRelative[3].z;
  _83 = _invViewProjRelative[0].w;
  _84 = _invViewProjRelative[1].w;
  _85 = _invViewProjRelative[2].w;
  _86 = _invViewProjRelative[3].w;
  _102 = mad(_81, _66, mad(_76, _65, (_71 * _63))) + _86;
  _103 = (mad(_78, _66, mad(_73, _65, (_68 * _63))) + _83) / _102;
  _104 = (mad(_79, _66, mad(_74, _65, (_69 * _63))) + _84) / _102;
  _105 = (mad(_80, _66, mad(_75, _65, (_70 * _63))) + _85) / _102;
  _107 = _viewPos.x;
  _108 = _viewPos.y;
  _109 = _viewPos.z;
  _110 = _107 + _103;
  _111 = _108 + _104;
  _112 = _109 + _105;
  _114 = __3__36__0__0__g_character.Load(int3(_57, _58, 0));  // [sem: _3__36__0__0__g_character_load]
  _120 = __3__36__0__0__g_stencilTranslucent.Load(int3(_57, _58, 0));  // [sem: _3__36__0__0__g_stencilTranslucent_load]
  _122 = _120.x & 127;  // [sem: _3__36__0__0__g_stencilTranslucent_load_derived]
  if (_122 == 61) {
    _127 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticPointMirror, float2(TEXCOORD.x, TEXCOORD.y), 0.0f);
    _3492 = _127.x;
    _3493 = _127.y;
    _3494 = _127.z;
    _3495 = _127.w;  // [sem: _3__36__0__0__g_sceneColor_sampleLod_derived]
  } else {
    _134 = __3__36__0__0__g_baseColor.Load(int3(_57, _58, 0));  // [sem: _3__36__0__0__g_baseColor_load]
    _137 = __3__36__0__0__g_normal.Load(int3(_57, _58, 0));  // [sem: _3__36__0__0__g_normal_load]
    _143 = (float)((uint)((uint)(_134.w & 255)));  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _144 = _143 * 0.003921569f;
    _148 = (((int)((uint)((_137.w * 3.0f) + 0.5f))) == 1);  // [sem: _3__36__0__0__g_normal_load_derived]
    _158 = (saturate(_137.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _159 = (saturate(_137.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _160 = (saturate(_137.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _162 = rsqrt(dot(float3(_158, _159, _160), float3(_158, _159, _160)));  // [sem: invLength]
    _163 = _162 * _158;
    _164 = _162 * _159;
    _165 = _160 * _162;
    bool __defer_132_232 = false;
    if ((_120.x & 126) == 24) {
      _227 = rsqrt(dot(float3(_163, _164, _165), float3(_163, _164, _165)));  // [sem: invLength]
      _228 = _227 * _163;
      _229 = _227 * _164;
      _230 = _227 * _165;
      if (!(_122 == 24)) {
        _233 = _228;
        _234 = _229;
        _235 = _230;
        _236 = _144;
        __defer_132_232 = true;
      } else {
        _240 = _228;
        _241 = _229;
        _242 = _230;
        _243 = _144;
        _244 = 1.0f;
      }
    } else {
      _178 = (((float)((uint)((uint)(((uint)((uint)(_134.w)) >> 8) & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _179 = (_143 * 0.007843138f) + -1.0f;
      _182 = (_178 + _179) * 0.5f;
      _183 = (_178 - _179) * 0.5f;
      _187 = (1.0f - abs(_182)) - abs(_183);
      _189 = rsqrt(dot(float3(_182, _183, _187), float3(_182, _183, _187)));  // [sem: invLength]
      _190 = _189 * _182;
      _191 = _189 * _183;
      _192 = _189 * _187;
      _194 = select((_165 >= 0.0f), 1.0f, -1.0f);
      _197 = -0.0f - (1.0f / (_194 + _165));
      _199 = (_163 * _164) * _197;
      _211 = mad(_192, _163, mad(_191, _199, (((((_163 * _163) * _194) * _197) + 1.0f) * _190)));
      _215 = mad(_192, _164, mad(_191, (((_164 * _164) * _197) + _194), ((_190 * _194) * _199)));
      _219 = mad(_192, _165, mad(_191, (-0.0f - _164), (-0.0f - ((_194 * _163) * _190))));
      _221 = rsqrt(dot(float3(_211, _215, _219), float3(_211, _215, _219)));  // [sem: invLength]
      _233 = (_221 * _211);
      _234 = (_221 * _215);
      _235 = (_221 * _219);
      _236 = (((float)((uint)((uint)(_134.z & 255)))) * 0.003921569f);
      __defer_132_232 = true;
    }
    if (__defer_132_232) {
      _240 = _233;
      _241 = _234;
      _242 = _235;
      _243 = _236;
      _244 = select((_122 == 25), 0.6f, 0.0f);
    }
    _246 = (_122 == 29);
    _247 = or(_246, _148);
    _248 = select(_247, 1.0f, 0.0f);
    bool __defer_239_257 = false;
    if (_148) {
      if (_246) {
        _258 = select(((((int)((uint)(_243 * 255.0f))) & 128) != 0), 1.0f, 0.0f);
        __defer_239_257 = true;
      } else {
        _261 = 0.0f;
        _262 = false;
      }
    } else {
      if (_246) {
        _258 = 0.0f;
        __defer_239_257 = true;
      } else {
        _261 = 0.0f;
        _262 = false;
      }
    }
    if (__defer_239_257) {
      _261 = _258;
      _262 = (_241 < 0.0f);
    }
    _271 = sqrt(((_104 * _104) + (_103 * _103)) + (_105 * _105));
    _272 = max(1e-05f, _271);
    _273 = (-0.0f - _103) / _272;
    _274 = (-0.0f - _104) / _272;
    _275 = (-0.0f - _105) / _272;
    if (_246) {
      _278 = select(_262, 1.33f, 1.0f);
      _279 = select(_262, 1.0f, 1.33f);
      _281 = saturate(saturate(dot(float3(_240, _241, _242), float3(_273, _274, _275))));  // [sem: expr_sat]
      _282 = _278 / _279;
      _286 = (_282 * _282) * (1.0f - (_281 * _281));
      if (!(_286 >= 1.0f)) {
        _290 = sqrt(1.0f - _286);
        _291 = _281 * _278;
        _292 = _290 * _279;
        _295 = (_291 - _292) / (_292 + _291);
        _296 = _281 * _279;
        _297 = _290 * _278;
        _300 = (_296 - _297) / (_297 + _296);
        _306 = (((_300 * _300) + (_295 * _295)) * 0.5f);
      } else {
        _306 = 1.0f;
      }
      _307 = 1.0f - _306;
      if (_262) {
        _316 = _307;
        _317 = max(((5.0f - (saturate(_271 * 0.015625f) * 4.0f)) * _306), 1.0f);
      } else {
        _316 = _307;
        _317 = 1.0f;
      }
    } else {
      _316 = 1.0f;
      _317 = 1.0f;
    }
    _320 = (int)(floor(TEXCOORD.x));
    _321 = (int)(floor(TEXCOORD.y));
    _326 = abs(TEXCOORD.x - ((float)((int)(_320))));
    _327 = abs(TEXCOORD.y - ((float)((int)(_321))));
    _337 = _bufferSizeAndInvSize.x;
    _338 = _bufferSizeAndInvSize.y;
    _348 = ((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(((int)(_337 * select(((_320 & 1) == 0), _326, (1.0f - _326)))), ((int)(select(((_321 & 1) == 0), _327, (1.0f - _327)) * _338)), 0)))).x) & 16777215)))) * 5.960465e-08f;
    _349 = max(1e-07f, _348);
    _351 = _invViewProjRelative[0].x;
    _352 = _invViewProjRelative[1].x;
    _353 = _invViewProjRelative[2].x;
    _354 = _invViewProjRelative[3].x;
    _356 = _invViewProjRelative[0].y;
    _357 = _invViewProjRelative[1].y;
    _358 = _invViewProjRelative[2].y;
    _359 = _invViewProjRelative[3].y;
    _361 = _invViewProjRelative[0].z;
    _362 = _invViewProjRelative[1].z;
    _363 = _invViewProjRelative[2].z;
    _364 = _invViewProjRelative[3].z;
    _366 = _invViewProjRelative[0].w;
    _367 = _invViewProjRelative[1].w;
    _368 = _invViewProjRelative[2].w;
    _369 = _invViewProjRelative[3].w;
    _385 = mad(_364, _349, mad(_359, _65, (_354 * _63))) + _369;
    _386 = (mad(_361, _349, mad(_356, _65, (_351 * _63))) + _366) / _385;
    _387 = (mad(_362, _349, mad(_357, _65, (_352 * _63))) + _367) / _385;
    _388 = (mad(_363, _349, mad(_358, _65, (_353 * _63))) + _368) / _385;
    _390 = _nearFarProj.x;
    _391 = _390 / _66;
    _392 = _103 - _386;
    _393 = _104 - _387;
    _394 = _105 - _388;
    _400 = sqrt(((_393 * _393) + (_392 * _392)) + (_394 * _394));
    _401 = -0.0f - _273;
    _402 = -0.0f - _274;
    _403 = -0.0f - _275;
    _404 = dot(float3(_401, _402, _403), float3(_240, _241, _242));
    if (_404 < 0.0f) {
      _413 = _240;
      _414 = _241;
      _415 = _242;
      _416 = (-0.0f - _404);
      _417 = 1.0f;
      _418 = 1.33f;
    } else {
      _413 = (-0.0f - _240);
      _414 = (-0.0f - _241);
      _415 = (-0.0f - _242);
      _416 = _404;
      _417 = 1.33f;
      _418 = 1.0f;
    }
    _419 = _417 / _418;
    _424 = 1.0f - ((_419 * _419) * (1.0f - (_416 * _416)));
    if (!(_424 < 0.0f)) {
      _432 = (_419 * _416) - sqrt(_424);
      _440 = ((_432 * _413) + (_419 * _401));
      _441 = ((_432 * _414) + (_419 * _402));
      _442 = ((_432 * _415) + (_419 * _403));
    } else {
      _440 = 0.0f;
      _441 = 0.0f;
      _442 = 0.0f;
    }
    _449 = max(0.001f, sqrt(((_441 * _441) + (_440 * _440)) + (_442 * _442)));
    if (_248 < 0.5f) {
      _457 = ((_400 - _243) * _248) + _243;
      _461 = ((_440 / _449) * _457) + _103;
      _462 = ((_441 / _449) * _457) + _104;
      _463 = ((_442 / _449) * _457) + _105;
      _465 = _viewProjRelative[0].x;
      _466 = _viewProjRelative[1].x;
      _467 = _viewProjRelative[3].x;
      _469 = _viewProjRelative[0].y;
      _470 = _viewProjRelative[1].y;
      _471 = _viewProjRelative[3].y;
      _473 = _viewProjRelative[0].z;
      _474 = _viewProjRelative[1].z;
      _475 = _viewProjRelative[3].z;
      _477 = _viewProjRelative[0].w;
      _478 = _viewProjRelative[1].w;
      _479 = _viewProjRelative[3].w;
      _491 = mad(_475, _463, mad(_471, _462, (_467 * _461))) + _479;
      _533 = ((((mad(_473, _463, mad(_469, _462, (_465 * _461))) + _477) / _491) * 0.5f) + 0.5f);
      _534 = (0.5f - (((mad(_474, _463, mad(_470, _462, (_466 * _461))) + _478) / _491) * 0.5f));
    } else {
      _500 = select((_165 >= 0.0f), 1.0f, -1.0f);
      _503 = -0.0f - (1.0f / (_500 + _165));
      _505 = (_163 * _164) * _503;
      _527 = saturate(_400 * 5.0f) * (0.33000004f / (_391 + 1.0f));  // [sem: expr_sat]
      _533 = ((_527 * min(max(dot(float3(_240, _241, _242), float3(((((_163 * _163) * _500) * _503) + 1.0f), (_505 * _500), (-0.0f - (_500 * _163)))), -0.2f), 0.2f)) + TEXCOORD.x);
      _534 = ((_527 * min(max(dot(float3(_240, _241, _242), float3(_505, (((_164 * _164) * _503) + _500), (-0.0f - _164))), -0.2f), 0.2f)) + TEXCOORD.y);
    }
    _538 = dot(float3(_240, _241, _242), float3(_273, _274, _275));
    _540 = abs(_538) + 0.001f;
    _544 = _103 - ((_273 * _243) / _540);
    _545 = _104 - ((_274 * _243) / _540);
    _546 = _105 - ((_275 * _243) / _540);
    _549 = (int)(floor(_533));
    _550 = (int)(floor(_534));
    _555 = abs(_533 - ((float)((int)(_549))));
    _556 = abs(_534 - ((float)((int)(_550))));
    _573 = ((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(((int)(select(((_549 & 1) == 0), _555, (1.0f - _555)) * _337)), ((int)(select(((_550 & 1) == 0), _556, (1.0f - _556)) * _338)), 0)))).x) & 16777215)))) * 5.960465e-08f;
    _575 = (_533 * 2.0f) + -1.0f;
    _577 = 1.0f - (_534 * 2.0f);
    _578 = max(1e-07f, _573);
    _594 = mad(_364, _578, mad(_359, _577, (_575 * _354))) + _369;
    if (!(!(_573 >= _60.x))) {
      _601 = TEXCOORD.x;
      _602 = TEXCOORD.y;
      _603 = _348;
      _604 = _386;
      _605 = _387;
      _606 = _388;
    } else {
      _601 = _533;
      _602 = _534;
      _603 = _573;
      _604 = ((mad(_361, _578, mad(_356, _577, (_575 * _351))) + _366) / _594);
      _605 = ((mad(_362, _578, mad(_357, _577, (_575 * _352))) + _367) / _594);
      _606 = ((mad(_363, _578, mad(_358, _577, (_575 * _353))) + _368) / _594);
    }
    _617 = __3__36__0__0__g_extinction.Load(int3(_57, _58, 0));  // [sem: _3__36__0__0__g_extinction_load]
    _622 = _617.w * 10.0f;  // [sem: _3__36__0__0__g_extinction_load_derived]
    _635 = _622 / (((max(0.001f, _617.x) + -1.0f) * _244) + 1.0f);
    _636 = _622 / (((max(0.001f, _617.y) + -1.0f) * _244) + 1.0f);
    _637 = _622 / (((max(0.001f, _617.z) + -1.0f) * _244) + 1.0f);
    _638 = _635 * _617.x;
    _639 = _636 * _617.y;
    _640 = _637 * _617.z;
    _653 = ((_636 * 0.33951f) + (_635 * 0.61312f)) + (_637 * 0.04737f);
    _654 = ((_636 * 0.91636f) + (_635 * 0.0702f)) + (_637 * 0.01345f);
    _655 = ((_636 * 0.10958f) + (_635 * 0.02062f)) + (_637 * 0.8698f);
    _668 = ((_639 * 0.33951f) + (_638 * 0.61312f)) + (_640 * 0.04737f);
    _669 = ((_639 * 0.91636f) + (_638 * 0.0702f)) + (_640 * 0.01345f);
    _670 = ((_639 * 0.10958f) + (_638 * 0.02062f)) + (_640 * 0.8698f);
    _672 = _viewPos.x;
    _673 = _viewPos.y;
    _674 = -0.0f - _673;
    _675 = _viewPos.z;
    _676 = _110 - _672;
    _677 = _111 - _673;
    _678 = _112 - _675;
    _680 = _dynmaicShadowSizeAndInvSize.y;
    _681 = _dynmaicShadowSizeAndInvSize.z;
    _682 = _dynmaicShadowSizeAndInvSize.w;
    _684 = _dynamicShadowProjRelativeTexScale[1][0].x;
    _685 = _dynamicShadowProjRelativeTexScale[1][1].x;
    _686 = _dynamicShadowProjRelativeTexScale[1][2].x;
    _688 = _dynamicShadowProjRelativeTexScale[1][0].y;
    _689 = _dynamicShadowProjRelativeTexScale[1][1].y;
    _690 = _dynamicShadowProjRelativeTexScale[1][2].y;
    _692 = _dynamicShadowProjRelativeTexScale[1][0].z;
    _693 = _dynamicShadowProjRelativeTexScale[1][1].z;
    _694 = _dynamicShadowProjRelativeTexScale[1][2].z;
    _696 = _dynamicShadowProjRelativeTexScale[1][0].w;
    _697 = _dynamicShadowProjRelativeTexScale[1][1].w;
    _698 = _dynamicShadowProjRelativeTexScale[1][2].w;
    _710 = mad(_694, _678, mad(_690, _677, (_686 * _676))) + _698;
    _712 = _frameNumber.x;
    _725 = (uint)((uint)((((int)((uint)((uint)((uint)(_712)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_712)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_712)) >> 5) + (int)(-939442524)))) + (uint)((uint)((_337 * ((float)((uint)((uint)(_58))))) + ((float)((uint)((uint)(_57))))));
    _733 = (uint)((uint)((((int)((uint)((uint)((uint)(_725)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_725)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_725)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_712));
    _741 = (uint)((uint)((((int)((uint)((uint)((uint)(_733)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_733)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_733)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_725));
    _749 = (uint)((uint)((((int)((uint)((uint)((uint)(_741)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_741)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_741)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_733));
    _757 = (uint)((uint)((((int)((uint)((uint)((uint)(_749)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_749)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_749)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_741));
    _765 = (uint)((uint)((((int)((uint)((uint)((uint)(_757)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_757)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_757)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_749));
    _773 = (uint)((uint)((((int)((uint)((uint)((uint)(_765)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_765)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_765)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_757));
    _781 = (uint)((uint)((((int)((uint)((uint)((uint)(_773)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_773)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_773)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_765));
    _789 = (uint)((uint)((((int)((uint)((uint)((uint)(_781)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_781)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_781)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_773));
    _797 = (uint)((uint)((((int)((uint)((uint)((uint)(_789)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_789)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_789)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_781));
    _805 = (uint)((uint)((((int)((uint)((uint)((uint)(_797)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_797)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_797)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_789));
    _813 = (uint)((uint)((((int)((uint)((uint)((uint)(_805)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_805)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_805)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_797));
    _821 = (uint)((uint)((((int)((uint)((uint)((uint)(_813)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_813)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_813)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_805));
    _829 = (uint)((uint)((((int)((uint)((uint)((uint)(_821)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_821)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_821)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_813));
    _837 = (uint)((uint)((((int)((uint)((uint)((uint)(_829)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_829)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_829)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_821));
    _845 = (uint)((uint)((((int)((uint)((uint)((uint)(_837)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_837)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_837)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_829));
    _847 = ((_837 & 16777215) == 0);
    if (_847) {
      _858 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_845)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_845)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_845)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_837))));
    } else {
      _858 = _837;
    }
    _873 = (mad(_692, _678, mad(_688, _677, (_684 * _676))) + _696) + (((_681 * 9.834767e-08f) * ((float)((uint)((uint)(((int)((uint)((uint)(_858)) * (uint)(48271))) & 16777215))))) - (_681 * 0.82500005f));
    _874 = (mad(_693, _678, mad(_689, _677, (_685 * _676))) + _697) + (((_682 * 9.834767e-08f) * ((float)((uint)((uint)(((int)((uint)((uint)(_858)) * (uint)(-1964877855))) & 16777215))))) - (_682 * 0.82500005f));
    _875 = 4.0f / _680;
    _876 = 1.0f - _875;
    if (!or(or((!(_873 >= _875)), (!(_873 <= _876))), (!(_874 <= _876)))) {
      _887 = and((_710 >= -1.0f), and((_710 <= 1.0f), (_874 >= _875)));
      _894 = select(_887, _873, 0.0f);
      _895 = select(_887, _874, 0.0f);
      _896 = select(_887, _710, 0.0f);
      _897 = select(_887, 2e-05f, 0.0f);
      _898 = ((int)(uint)(_887));
    } else {
      _894 = 0.0f;
      _895 = 0.0f;
      _896 = 0.0f;
      _897 = 0.0f;
      _898 = 0;
    }
    _900 = _dynamicShadowProjRelativeTexScale[0][0].x;
    _901 = _dynamicShadowProjRelativeTexScale[0][1].x;
    _902 = _dynamicShadowProjRelativeTexScale[0][2].x;
    _904 = _dynamicShadowProjRelativeTexScale[0][0].y;
    _905 = _dynamicShadowProjRelativeTexScale[0][1].y;
    _906 = _dynamicShadowProjRelativeTexScale[0][2].y;
    _908 = _dynamicShadowProjRelativeTexScale[0][0].z;
    _909 = _dynamicShadowProjRelativeTexScale[0][1].z;
    _910 = _dynamicShadowProjRelativeTexScale[0][2].z;
    _912 = _dynamicShadowProjRelativeTexScale[0][0].w;
    _913 = _dynamicShadowProjRelativeTexScale[0][1].w;
    _914 = _dynamicShadowProjRelativeTexScale[0][2].w;
    _926 = mad(_910, _678, mad(_906, _677, (_902 * _676))) + _914;
    if (_847) {
      _937 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_845)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_845)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_845)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_837))));
    } else {
      _937 = _837;
    }
    _952 = (mad(_908, _678, mad(_904, _677, (_900 * _676))) + _912) + (((_681 * 1.9669534e-07f) * ((float)((uint)((uint)(((int)((uint)((uint)(_937)) * (uint)(48271))) & 16777215))))) - (_681 * 1.6500001f));
    _953 = (mad(_909, _678, mad(_905, _677, (_901 * _676))) + _913) + (((_682 * 1.9669534e-07f) * ((float)((uint)((uint)(((int)((uint)((uint)(_937)) * (uint)(-1964877855))) & 16777215))))) - (_682 * 1.6500001f));
    if (!or(or((!(_952 >= _875)), (!(_952 <= _876))), (!(_953 <= _876)))) {
      _964 = and((_926 >= -1.0f), and((_926 <= 1.0f), (_953 >= _875)));
      _973 = select(_964, _952, _894);
      _974 = select(_964, _953, _895);
      _975 = select(_964, _926, _896);
      _976 = select(_964, 5e-06f, _897);
      _977 = select(_964, 1, _898);
      _978 = select(_964, 1, _898);
      _979 = select(_964, 0, _898);
    } else {
      _973 = _894;
      _974 = _895;
      _975 = _896;
      _976 = _897;
      _977 = _898;
      _978 = _898;
      _979 = _898;
    }
    _980 = (_978 == 0);
    [branch]
    if (_980) {
      _983 = _shadowSizeAndInvSize.y;
      _984 = _shadowSizeAndInvSize.z;
      _985 = _shadowSizeAndInvSize.w;
      _987 = _staticShadowPosition[1].x;
      _988 = _staticShadowPosition[1].y;
      _989 = _staticShadowPosition[1].z;
      _990 = _110 - _987;
      _991 = _111 - _988;
      _992 = _112 - _989;
      _994 = _shadowProjRelativeTexScale[1][0].x;
      _995 = _shadowProjRelativeTexScale[1][1].x;
      _996 = _shadowProjRelativeTexScale[1][2].x;
      _998 = _shadowProjRelativeTexScale[1][0].y;
      _999 = _shadowProjRelativeTexScale[1][1].y;
      _1000 = _shadowProjRelativeTexScale[1][2].y;
      _1002 = _shadowProjRelativeTexScale[1][0].z;
      _1003 = _shadowProjRelativeTexScale[1][1].z;
      _1004 = _shadowProjRelativeTexScale[1][2].z;
      _1006 = _shadowProjRelativeTexScale[1][0].w;
      _1007 = _shadowProjRelativeTexScale[1][1].w;
      _1008 = _shadowProjRelativeTexScale[1][2].w;
      _1020 = mad(_1004, _992, mad(_1000, _991, (_996 * _990))) + _1008;
      if (_847) {
        _1031 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_845)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_845)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_845)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_837))));
      } else {
        _1031 = _837;
      }
      _1032 = _984 * 2.0f;
      _1033 = _985 * 2.0f;
      _1040 = _984 * 2.3841858e-07f;
      _1042 = _985 * 2.3841858e-07f;
      _1046 = (mad(_1002, _992, mad(_998, _991, (_994 * _990))) + _1006) + ((((float)((uint)((uint)(((int)((uint)((uint)(_1031)) * (uint)(48271))) & 16777215)))) * _1040) - _1032);
      _1047 = (mad(_1003, _992, mad(_999, _991, (_995 * _990))) + _1007) + ((((float)((uint)((uint)(((int)((uint)((uint)(_1031)) * (uint)(-1964877855))) & 16777215)))) * _1042) - _1033);
      _1048 = 2.0f / _983;
      _1049 = 1.0f - _1048;
      if (!or(or((!(_1046 >= _1048)), (!(_1046 <= _1049))), (!(_1047 <= _1049)))) {
        _1060 = and((_1020 >= 0.0001f), and((_1020 <= 1.0f), (_1047 >= _1048)));
        _1068 = select(_1060, _1046, _973);
        _1069 = select(_1060, _1047, _974);
        _1070 = select(_1060, _1020, _975);
        _1071 = select(_1060, 0.0002f, _976);
        _1072 = select(_1060, 1, _977);
        _1073 = select(_1060, 1, _979);
      } else {
        _1068 = _973;
        _1069 = _974;
        _1070 = _975;
        _1071 = _976;
        _1072 = _977;
        _1073 = _979;
      }
      _1075 = _staticShadowPosition[0].x;
      _1076 = _staticShadowPosition[0].y;
      _1077 = _staticShadowPosition[0].z;
      _1078 = _110 - _1075;
      _1079 = _111 - _1076;
      _1080 = _112 - _1077;
      _1082 = _shadowProjRelativeTexScale[0][0].x;
      _1083 = _shadowProjRelativeTexScale[0][1].x;
      _1084 = _shadowProjRelativeTexScale[0][2].x;
      _1086 = _shadowProjRelativeTexScale[0][0].y;
      _1087 = _shadowProjRelativeTexScale[0][1].y;
      _1088 = _shadowProjRelativeTexScale[0][2].y;
      _1090 = _shadowProjRelativeTexScale[0][0].z;
      _1091 = _shadowProjRelativeTexScale[0][1].z;
      _1092 = _shadowProjRelativeTexScale[0][2].z;
      _1094 = _shadowProjRelativeTexScale[0][0].w;
      _1095 = _shadowProjRelativeTexScale[0][1].w;
      _1096 = _shadowProjRelativeTexScale[0][2].w;
      _1108 = mad(_1092, _1080, mad(_1088, _1079, (_1084 * _1078))) + _1096;
      if (_847) {
        _1119 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_845)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_845)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_845)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_837))));
      } else {
        _1119 = _837;
      }
      _1130 = (mad(_1090, _1080, mad(_1086, _1079, (_1082 * _1078))) + _1094) + ((((float)((uint)((uint)(((int)((uint)((uint)(_1119)) * (uint)(48271))) & 16777215)))) * _1040) - _1032);
      _1131 = (mad(_1091, _1080, mad(_1087, _1079, (_1083 * _1078))) + _1095) + ((((float)((uint)((uint)(((int)((uint)((uint)(_1119)) * (uint)(-1964877855))) & 16777215)))) * _1042) - _1033);
      if (!or(or((!(_1130 >= _1048)), (!(_1130 <= _1049))), (!(_1131 <= _1049)))) {
        _1142 = and((_1108 >= 0.0001f), and((_1108 <= 1.0f), (_1131 >= _1048)));
        _1150 = select(_1142, _1130, _1068);
        _1151 = select(_1142, _1131, _1069);
        _1152 = select(_1142, _1108, _1070);
        _1153 = select(_1142, 0.0002f, _1071);
        _1154 = select(_1142, 1, _1072);
        _1155 = select(_1142, 0, _1073);
      } else {
        _1150 = _1068;
        _1151 = _1069;
        _1152 = _1070;
        _1153 = _1071;
        _1154 = _1072;
        _1155 = _1073;
      }
    } else {
      _1150 = _973;
      _1151 = _974;
      _1152 = _975;
      _1153 = _976;
      _1154 = _977;
      _1155 = _979;
    }
    [branch]
    if (!(_1154 == 0)) {
      _1158 = _1152 - _1153;
      _1159 = (float)((uint)((uint)(_1155)));
      if (_980) {
        _1174 = saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1150, _1151, _1159), _1158)).x));
      } else {
        _1174 = saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1150, _1151, _1159), _1158)).x));
      }
    } else {
      _1174 = 1.0f;  // [sem: expr_sat]
    }
    _1176 = _terrainShadowProjRelativeTexScale[0].x;
    _1177 = _terrainShadowProjRelativeTexScale[1].x;
    _1178 = _terrainShadowProjRelativeTexScale[2].x;
    _1180 = _terrainShadowProjRelativeTexScale[0].y;
    _1181 = _terrainShadowProjRelativeTexScale[1].y;
    _1182 = _terrainShadowProjRelativeTexScale[2].y;
    _1184 = _terrainShadowProjRelativeTexScale[0].z;
    _1185 = _terrainShadowProjRelativeTexScale[1].z;
    _1186 = _terrainShadowProjRelativeTexScale[2].z;
    _1188 = _terrainShadowProjRelativeTexScale[0].w;
    _1189 = _terrainShadowProjRelativeTexScale[1].w;
    _1190 = _terrainShadowProjRelativeTexScale[2].w;
    _1194 = mad(_1184, _678, mad(_1180, _677, (_1176 * _676))) + _1188;
    _1198 = mad(_1185, _678, mad(_1181, _677, (_1177 * _676))) + _1189;
    _1202 = mad(_1186, _678, mad(_1182, _677, (_1178 * _676))) + _1190;
    if (saturate(_1194) == _1194) {
      if (and((_1202 >= 0.0001f), and((_1202 <= 1.0f), (saturate(_1198) == _1198)))) {
        _1217 = frac((_1194 * 1024.0f) + -0.5f);
        _1221 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_1194, _1198));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
        _1226 = _1202 + -0.005f;
        _1231 = select((_1221.w > _1226), 1.0f, 0.0f);
        _1233 = select((_1221.x > _1226), 1.0f, 0.0f);
        _1240 = ((select((_1221.z > _1226), 1.0f, 0.0f) - _1231) * _1217) + _1231;
        _1246 = saturate((((((select((_1221.y > _1226), 1.0f, 0.0f) - _1233) * _1217) + _1233) - _1240) * frac((_1198 * 1024.0f) + -0.5f)) + _1240);
      } else {
        _1246 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _1246 = 1.0f;  // [sem: expr_sat]
    }
    _1249 = _sunDirection.y;
    _1250 = (_1249 > 0.0f);
    bool __branch_chain_1245;
    if (_1250) {
      __branch_chain_1245 = true;
    } else {
      _1253 = _moonDirection.y;
      if (_1249 > _1253) {
        __branch_chain_1245 = true;
      } else {
        __branch_chain_1245 = false;
      }
    }
    if (__branch_chain_1245) {
      _1256 = _sunDirection.x;
      _1257 = _sunDirection.z;
      _1262 = _1256;
      _1263 = _1249;
      _1264 = _1257;
    } else {
      _1259 = _moonDirection.x;
      _1260 = _moonDirection.z;
      _1262 = _1259;
      _1263 = _1253;
      _1264 = _1260;
    }
    bool __defer_1261_1269 = false;
    if (_1250) {
      __defer_1261_1269 = true;
    } else {
      _1267 = _moonDirection.y;
      if (_1249 > _1267) {
        __defer_1261_1269 = true;
      } else {
        _1303 = _precomputedAmbient7.w;
        _1305 = _underwaterLightExtinction;
        if (!(_1305 == 0.0f)) {
          _1309 = _atmosphereSeaBaseline;
          _1310 = _underwaterExtinctionStartDepth;
          _1313 = _underwaterExtinctionEndDepth;
          _1318 = saturate(((_674 - _1310) + _1309) / (_1313 - _1310));  // [sem: expr_sat]
        } else {
          _1318 = 0.0f;  // [sem: expr_sat]
        }
        _1320 = _underwatertExtinctionScale.x;
        _1325 = _exposure0.x;
        _1327 = _inverseExposureBoostMax;
        _1333 = _moonDirection.x;
        _1334 = _moonDirection.z;
        _1335 = _sunDirection.x;
        _1336 = _sunDirection.z;
        _1342 = ((exp2(((-0.0f - ((_1305 * _1318) * _1320)) / min(_1327, max(1.0f, _1325))) * 1.442695f) * _1303) * (0.5f - (dot(float3(_1335, _1249, _1336), float3(_1333, _1267, _1334)) * 0.5f)));
      }
    }
    if (__defer_1261_1269) {
      _1271 = _precomputedAmbient7.y;
      _1273 = _underwaterLightExtinction;
      if (!(_1273 == 0.0f)) {
        _1277 = _atmosphereSeaBaseline;
        _1278 = _underwaterExtinctionStartDepth;
        _1281 = _underwaterExtinctionEndDepth;
        _1286 = saturate(((_674 - _1278) + _1277) / (_1281 - _1278));  // [sem: expr_sat]
      } else {
        _1286 = 0.0f;  // [sem: expr_sat]
      }
      _1288 = _underwatertExtinctionScale.x;
      _1293 = _exposure0.x;
      _1295 = _inverseExposureBoostMax;
      _1342 = (exp2(((-0.0f - ((_1273 * _1286) * _1288)) / min(_1295, max(1.0f, _1293))) * 1.442695f) * _1271);
    }
    _1344 = _earthRadius;
    _1345 = _1344 + _111;
    _1351 = sqrt(((_112 * _112) + (_110 * _110)) + (_1345 * _1345));
    _1356 = dot(float3((_110 / _1351), (_1345 / _1351), (_112 / _1351)), float3(_1262, _1263, _1264));
    _1358 = _atmosphereThickness;
    _1362 = min(max(((_1351 - _1344) / _1358), 16.0f), (_1358 + -16.0f));
    _1370 = max(_1362, 0.0f);
    _1377 = (-0.0f - sqrt((_1370 + (_1344 * 2.0f)) * _1370)) / (_1370 + _1344);
    if (_1356 > _1377) {
      _1400 = ((exp2(log2(saturate((_1356 - _1377) / (1.0f - _1377))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _1400 = ((exp2(log2(saturate((_1377 - _1356) / (_1377 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    _1405 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_1362 + -16.0f) / (_1358 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _1400), 0.0f);
    _1409 = _rayleighScatteringColor;
    _1422 = _mieAerosolDensity;
    _1423 = _mieAerosolAbsorption;
    _1427 = ((_1405.y * 2e-05f) * _1422) * (_1423 + 1.0f);
    _1429 = _ozoneRatio;
    _1445 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_1409)) >> 16) & 255)))) * 1.9607843e-07f) + (_1429 * 2.0556001e-06f)) * _1405.x) + _1427) * -1.442695f);
    _1446 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_1409)) >> 8) & 255)))) * 1.9607843e-07f) + (_1429 * 4.9788005e-06f)) * _1405.x) + _1427) * -1.442695f);
    _1447 = exp2(((((_1429 * 2.1360002e-07f) + (((float)((uint)((uint)(_1409 & 255)))) * 1.9607843e-07f)) * _1405.x) + _1427) * -1.442695f);
    _1466 = sqrt((_676 * _676) + (_678 * _678));
    _1468 = _cloudAltitude;
    _1473 = _1468 - (max(((_1466 * _1466) + -400000.0f), 0.0f) * 1e-06f);
    _1481 = _cloudThickness;
    _1485 = (_1481 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_1263 > 0.0f))) - (int)((int)(uint)((int)(_1263 < 0.0f)))))) * 0.5f))) + _1473;
    if (_111 < _1473) {
      _1488 = dot(float3(0.0f, 1.0f, 0.0f), float3(_1262, _1263, _1264));
      _1494 = select((abs(_1488) < 1e-08f), 1e+08f, ((_1485 - dot(float3(0.0f, 1.0f, 0.0f), float3(_110, _111, _112))) / _1488));
      _1500 = ((_1494 * _1262) + _110);
      _1501 = _1485;
      _1502 = ((_1494 * _1264) + _112);
    } else {
      _1500 = _110;
      _1501 = _111;
      _1502 = _112;
    }
    _1515 = _cloudScatteringCoefficient;
    _1516 = _distanceScale;
    _1524 = saturate(abs(_1263) * 4.0f);  // [sem: expr_sat]
    _1526 = (_1524 * _1524) * exp2(((_1516 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3((((_1500 - _672) * 5e-05f) + 0.5f), ((_1501 - _1468) / _1481), (((_1502 - _675) * 5e-05f) + 0.5f)), 0.0f)).x)) * (_1515 / _1516));
    _1533 = ((1.0f - _1526) * saturate(((_111 - _1468) - _1481) * 0.1f)) + _1526;
    _1535 = _cubemapViewPosRelative.w;
    _1537 = _1535 * (_1342 * min(_1174, _1246));
    _1539 = (_1537 * (((_1446 * 0.33951f) + (_1445 * 0.61312f)) + (_1447 * 0.04737f))) * _1533;
    _1541 = (_1537 * (((_1446 * 0.91636f) + (_1445 * 0.0702f)) + (_1447 * 0.01345f))) * _1533;
    _1543 = (_1537 * (((_1446 * 0.10958f) + (_1445 * 0.02062f)) + (_1447 * 0.8698f))) * _1533;
    _1545 = 0;
    while(true) {
      _1547 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1545) + (int)(20)))];
      _1548 = _1547.x;
      _1549 = _1547.y;
      _1550 = _1547.z;
      _1551 = _1547.w;
      _1565 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
      _1566 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
      _1567 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
      _1575 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1545) + (int)(36)))];
      _1576 = _1575.x;
      _1577 = _1575.y;
      _1578 = _1575.z;
      _1585 = (int)(floor(((_1565 + _103) * _1551) + _1576));
      _1586 = (int)(floor(((_1566 + _104) * _1551) + _1577));
      _1587 = (int)(floor(((_1567 + _105) * _1551) + _1578));
      if (!and(and(and(((int)_1585 >= (int)((int)(_1548 + -63.0f))), ((int)_1585 < (int)((int)(_1548 + 63.0f)))), and(((int)_1586 >= (int)((int)(_1549 + -31.0f))), ((int)_1586 < (int)((int)(_1549 + 31.0f))))), and(((int)_1587 >= (int)((int)(_1550 + -63.0f))), ((int)_1587 < (int)((int)(_1550 + 63.0f)))))) {
        _1600 = (int)(_1545) + (int)(1);
        if ((uint)_1600 < (uint)8) {
          _1545 = _1600;
          continue;
        } else {
          _1603 = -10000;
        }
      } else {
        _1603 = _1545;
      }
      break;
      break;
    }
    if ((uint)_1603 < (uint)3) {
      _1607 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.x;
      _1608 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.y;
      _1609 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.z;
      _1614 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x;
      _1615 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y;
      _1616 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z;
      _1617 = (_1607 * _103) + _1614;
      _1618 = (_1608 * _104) + _1615;
      _1619 = (_1609 * _105) + _1616;
      _1623 = 1.0f / ((float)((uint)((uint)(1) << (_1603 & 31))));
      _1624 = _1617 * _1623;
      _1625 = _1618 * _1623;
      _1627 = frac(_1619 * _1623);
      _1636 = ((((float)((uint)((uint)((uint)(_1603)) * (uint)(66)))) + 1.0f) + ((select((_1627 < 0.0f), 1.0f, 0.0f) + _1627) * 64.0f)) * 0.003787879f;
      _1639 = __3__36__0__1__g_indirectCacheVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1624, _1625, _1636), 0.0f);
      _1645 = __3__36__0__1__g_indirectCacheChromaVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1624, _1625, _1636), 0.0f);
      _1661 = (max(0.0f, ((sqrt(((_1639.y * _1639.y) + (_1639.z * _1639.z)) + (_1639.w * _1639.w)) * 1.0233277f) + (_1639.x * 0.88622755f))) * 1.3333309f) - (_1645.y * 0.5f);
      _1664 = _1661 - (_1645.x * 0.5f);
      _1666 = max(0.0f, (_1664 + _1645.x));
      _1667 = max(0.0f, (_1661 + _1645.y));
      _1668 = max(0.0f, _1664);
      [branch]
      if (and((_1645.z == 0.0f), and(and((_1666 == 0.0f), (_1667 == 0.0f)), (_1668 == 0.0f)))) {
        _1678 = min((int)(3), (int)(((int)(_1603) + (int)(1))));
        if ((uint)_1678 < (uint)8) {
          _1682 = _1678;
          while(true) {
            _1684 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_1682)) + (uint)(20)))];
            _1685 = _1684.x;
            _1686 = _1684.y;
            _1687 = _1684.z;
            _1688 = _1684.w;
            _1702 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
            _1703 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
            _1704 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
            _1712 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_1682)) + (uint)(36)))];
            _1713 = _1712.x;
            _1714 = _1712.y;
            _1715 = _1712.z;
            _1722 = (int)(floor(((_1702 + _103) * _1688) + _1713));
            _1723 = (int)(floor(((_1703 + _104) * _1688) + _1714));
            _1724 = (int)(floor(((_1704 + _105) * _1688) + _1715));
            if (!and(and(and(((int)_1722 >= (int)((int)(_1685 + -63.0f))), ((int)_1722 < (int)((int)(_1685 + 63.0f)))), and(((int)_1723 >= (int)((int)(_1686 + -31.0f))), ((int)_1723 < (int)((int)(_1686 + 31.0f))))), and(((int)_1724 >= (int)((int)(_1687 + -63.0f))), ((int)_1724 < (int)((int)(_1687 + 63.0f)))))) {
              _1737 = (int)(_1682) + (int)(1);
              if ((uint)_1737 < (uint)8) {
                _1682 = _1737;
                continue;
              } else {
                _1740 = -10000;
              }
            } else {
              _1740 = _1682;
            }
            _1742 = _1740;
            break;
          }
        } else {
          _1742 = -10000;
        }
        if ((uint)_1742 < (uint)4) {
          _1748 = 1.0f / ((float)((uint)((uint)(1) << (_1742 & 31))));
          _1749 = _1748 * _1617;
          _1750 = _1748 * _1618;
          _1752 = frac(_1748 * _1619);
          _1761 = ((((float)((uint)((uint)((uint)(_1742)) * (uint)(66)))) + 1.0f) + ((select((_1752 < 0.0f), 1.0f, 0.0f) + _1752) * 64.0f)) * 0.003787879f;
          _1762 = __3__36__0__1__g_indirectCacheVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1749, _1750, _1761), 0.0f);
          _1767 = __3__36__0__1__g_indirectCacheChromaVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1749, _1750, _1761), 0.0f);
          _1783 = (max(0.0f, ((sqrt(((_1762.y * _1762.y) + (_1762.z * _1762.z)) + (_1762.w * _1762.w)) * 1.0233277f) + (_1762.x * 0.88622755f))) * 1.3333309f) - (_1767.y * 0.5f);
          _1786 = _1783 - (_1767.x * 0.5f);
          _1788 = max(0.0f, (_1786 + _1767.x));
          _1789 = max(0.0f, (_1783 + _1767.y));
          _1790 = max(0.0f, _1786);
          if (and((_1767.z == 0.0f), and(and((_1788 == 0.0f), (_1789 == 0.0f)), (_1790 == 0.0f)))) {
            _1800 = 3;
            while(true) {
              _1802 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1800) + (int)(20)))];
              _1803 = _1802.x;
              _1804 = _1802.y;
              _1805 = _1802.z;
              _1806 = _1802.w;
              _1820 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
              _1821 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
              _1822 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
              _1830 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1800) + (int)(36)))];
              _1831 = _1830.x;
              _1832 = _1830.y;
              _1833 = _1830.z;
              _1840 = (int)(floor(((_1820 + _103) * _1806) + _1831));
              _1841 = (int)(floor(((_1821 + _104) * _1806) + _1832));
              _1842 = (int)(floor(((_1822 + _105) * _1806) + _1833));
              if (!and(and(and(((int)_1840 >= (int)((int)(_1803 + -63.0f))), ((int)_1840 < (int)((int)(_1803 + 63.0f)))), and(((int)_1841 >= (int)((int)(_1804 + -31.0f))), ((int)_1841 < (int)((int)(_1804 + 31.0f))))), and(((int)_1842 >= (int)((int)(_1805 + -63.0f))), ((int)_1842 < (int)((int)(_1805 + 63.0f)))))) {
                _1855 = (int)(_1800) + (int)(1);
                if ((uint)_1855 < (uint)8) {
                  _1800 = _1855;
                  continue;
                } else {
                  _1858 = -10000;
                }
              } else {
                _1858 = _1800;
              }
              break;
              break;
            }
            _1862 = 1.0f / ((float)((uint)((uint)(1) << (_1858 & 31))));
            _1863 = _1862 * _1617;
            _1864 = _1862 * _1618;
            _1866 = frac(_1862 * _1619);
            _1875 = ((((float)((uint)((uint)((uint)(_1858)) * (uint)(66)))) + 1.0f) + ((select((_1866 < 0.0f), 1.0f, 0.0f) + _1866) * 64.0f)) * 0.003787879f;
            _1876 = __3__36__0__1__g_indirectCacheVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1863, _1864, _1875), 0.0f);
            _1881 = __3__36__0__1__g_indirectCacheChromaVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1863, _1864, _1875), 0.0f);
            _1897 = (max(0.0f, ((sqrt(((_1876.y * _1876.y) + (_1876.z * _1876.z)) + (_1876.w * _1876.w)) * 1.0233277f) + (_1876.x * 0.88622755f))) * 1.3333309f) - (_1881.y * 0.5f);
            _1900 = _1897 - (_1881.x * 0.5f);
            _1906 = max(0.0f, (_1900 + _1881.x));
            _1907 = max(0.0f, (_1897 + _1881.y));
            _1908 = max(0.0f, _1900);
            _1909 = _1881.z;
          } else {
            _1906 = _1788;
            _1907 = _1789;
            _1908 = _1790;
            _1909 = _1767.z;
          }
        } else {
          _1906 = _1666;
          _1907 = _1667;
          _1908 = _1668;
          _1909 = _1645.z;
        }
      } else {
        _1906 = _1666;
        _1907 = _1667;
        _1908 = _1668;
        _1909 = _1645.z;
      }
      _1910 = max(0.01f, _1909);
      _1921 = ((_1906 / _1910) * 3.1415927f);
      _1922 = ((_1907 / _1910) * 3.1415927f);
      _1923 = ((_1908 / _1910) * 3.1415927f);
      _1924 = saturate((_391 + -64.0f) * 0.0078125f);  // [sem: expr_sat]
    } else {
      _1921 = 0.0f;
      _1922 = 0.0f;
      _1923 = 0.0f;
      _1924 = 1.0f;  // [sem: expr_sat]
    }
    _1926 = _precomputedAmbient0.x;
    _1927 = _precomputedAmbient0.y;
    _1928 = _precomputedAmbient0.z;
    _1929 = _precomputedAmbient0.w;
    _1931 = _precomputedAmbient1.x;
    _1932 = _precomputedAmbient1.y;
    _1933 = _precomputedAmbient1.z;
    _1934 = _precomputedAmbient1.w;
    _1936 = _precomputedAmbient2.x;
    _1937 = _precomputedAmbient2.y;
    _1938 = _precomputedAmbient2.z;
    _1939 = _precomputedAmbient2.w;
    _1941 = _precomputedAmbient3.x;
    _1942 = _precomputedAmbient3.y;
    _1943 = _precomputedAmbient3.z;
    _1944 = _precomputedAmbient3.w;
    _1946 = _precomputedAmbient4.x;
    _1947 = _precomputedAmbient4.y;
    _1948 = _precomputedAmbient4.z;
    _1949 = _precomputedAmbient4.w;
    _1951 = _precomputedAmbient5.x;
    _1952 = _precomputedAmbient5.y;
    _1953 = _precomputedAmbient5.z;
    _1954 = _precomputedAmbient5.w;
    _1956 = _precomputedAmbient6.x;
    _1957 = _precomputedAmbient6.y;
    _1958 = _precomputedAmbient6.z;
    _1962 = _241 * -1.0233277f;
    _1963 = _242 * 1.0233277f;
    _1964 = _240 * -1.0233277f;
    _1966 = (_240 * 0.8580852f) * _241;
    _1967 = _242 * -0.8580852f;
    _1968 = _1967 * _241;
    _1971 = ((_242 * _242) * 0.74312484f) + -0.24770829f;
    _1972 = _1967 * _240;
    _1973 = ((_240 * _240) - (_241 * _241)) * 0.4290426f;
    _2001 = _103 - (_544 + (_248 * (_604 - _544)));
    _2002 = _104 - (_545 + (_248 * (_605 - _545)));
    _2003 = _105 - (_546 + (_248 * (_606 - _546)));
    _2009 = sqrt(((_2002 * _2002) + (_2001 * _2001)) + (_2003 * _2003));
    if (_271 > 5000.0f) {
      _2027 = (((saturate(max((_271 + -5000.0f), 0.0f) * 0.001f) * 10.0f) * exp2(log2(frac(sin(dot(float2(_63, _65), float2(127.1f, 311.7f))) * 437.545f)) * 0.45454544f)) + _2009);
    } else {
      _2027 = _2009;
    }
    if (_247) {
      _2038 = ((saturate(_2027 * 10.0f) * ((_243 - _2027) + ((_2027 - _243) * ((float)((bool)(_148)))))) + _2027);
    } else {
      _2038 = _2027;
    }
    _2039 = _2038 * 2.0f;
    _2049 = -0.0f - max(1e-05f, ((_2039 * _653) / _2038));
    _2050 = -0.0f - max(1e-05f, ((_2039 * _654) / _2038));
    _2051 = -0.0f - max(1e-05f, ((_2039 * _655) / _2038));
    _2052 = _2038 * 1.442695f;
    _2066 = max(1e-05f, _2038) * -1.442695f;
    _2070 = exp2(_2066 * _653);
    _2071 = exp2(_2066 * _654);
    _2072 = exp2(_2066 * _655);
    _2082 = _1262 + _273;
    _2083 = _1263 + _274;
    _2084 = _1264 + _275;
    _2086 = rsqrt(dot(float3(_2082, _2083, _2084), float3(_2082, _2083, _2084)));  // [sem: invLength]
    _2087 = _2086 * _2082;
    _2088 = _2086 * _2083;
    _2089 = _2086 * _2084;
    _2090 = dot(float3(_240, _241, _242), float3(_1262, _1263, _1264));
    _2091 = saturate(_538);  // [sem: _538_sat]
    _2093 = saturate(dot(float3(_240, _241, _242), float3(_2087, _2088, _2089)));  // [sem: expr_sat]
    _2095 = dot(float3(_401, _402, _403), float3(_1262, _1263, _1264));
    _2097 = (_2095 * _2095) + 1.0f;
    _2098 = _2095 * 0.5f;
    _2111 = max(((_2097 / exp2(log2(1.0625f - _2098) * 1.5f)) * 0.054257367f), ((_2097 / exp2(log2(_2098 + 1.0625f) * 1.5f)) * 0.054257367f));
    _2114 = saturate(1.0f - saturate(dot(float3(_273, _274, _275), float3(_2087, _2088, _2089))));  // [sem: expr_sat]
    _2115 = _2114 * _2114;
    _2117 = (_2115 * _2115) * _2114;
    _2125 = (((dot(float3(_273, _274, _275), float3(_1262, _1263, _1264)) * 0.5f) + 0.5f) * _2038) + _2038;
    _2135 = -0.0f - max(1e-05f, ((_2125 * _653) / _2038));
    _2136 = -0.0f - max(1e-05f, ((_2125 * _654) / _2038));
    _2137 = -0.0f - max(1e-05f, ((_2125 * _655) / _2038));
    _2172 = 1.0f - ((_2093 * _2093) * 0.9999998f);
    _2185 = -0.0f - min(0.0f, (-0.0f - ((((_668 * 0.2572201f) * (((max(0.0f, ((dot(float4(_1966, _1968, _1971, _1972), float4(_1931, _1932, _1933, _1934)) + dot(float4(0.88622755f, _1962, _1963, _1964), float4(_1926, _1927, _1928, _1929))) + (_1956 * _1973))) - _1921) * _1924) + _1921)) * ((exp2(_2052 * _2049) + -1.0f) / _2049)) + (((_1539 * _668) * _2111) * ((exp2(_2052 * _2135) + -1.0f) / _2135)))));
    _2186 = -0.0f - min(0.0f, (-0.0f - ((((_669 * 0.2572201f) * (((max(0.0f, ((dot(float4(0.88622755f, _1962, _1963, _1964), float4(_1936, _1937, _1938, _1939)) + (_1957 * _1973)) + dot(float4(_1966, _1968, _1971, _1972), float4(_1941, _1942, _1943, _1944)))) - _1922) * _1924) + _1922)) * ((exp2(_2052 * _2050) + -1.0f) / _2050)) + (((_1541 * _669) * _2111) * ((exp2(_2052 * _2136) + -1.0f) / _2136)))));
    _2187 = -0.0f - min(0.0f, (-0.0f - ((((_670 * 0.2572201f) * (((max(0.0f, ((dot(float4(0.88622755f, _1962, _1963, _1964), float4(_1946, _1947, _1948, _1949)) + (_1958 * _1973)) + dot(float4(_1966, _1968, _1971, _1972), float4(_1951, _1952, _1953, _1954)))) - _1923) * _1924) + _1923)) * ((exp2(_2052 * _2051) + -1.0f) / _2051)) + (((_1543 * _670) * _2111) * ((exp2(_2052 * _2137) + -1.0f) / _2137)))));
    _2189 = -0.0f - (saturate(_2090) * max((((0.5f / ((((_2091 * 0.9996f) + 0.0004f) * _2090) + (((_2090 * 0.9996f) + 0.0004f) * _2091))) * (lerp(_2117, 1.0f, 0.04f))) * (5.0929575e-08f / (_2172 * _2172))), 0.0f));
    _2193 = min(0.0f, (_1539 * _2189));
    _2194 = min(0.0f, (_1541 * _2189));
    _2195 = min(0.0f, (_1543 * _2189));
    _2196 = -0.0f - _2193;
    _2197 = -0.0f - _2194;
    _2198 = -0.0f - _2195;
    if (_262) {
      _2200 = (_241 < 0.0f);
      _2204 = select(_2200, (-0.0f - _240), _240);
      _2205 = select(_2200, (-0.0f - _241), _241);
      _2206 = select(_2200, (-0.0f - _242), _242);
      _2207 = (_164 < 0.0f);
      _2211 = select(_2207, (-0.0f - _163), _163);
      _2212 = select(_2207, (-0.0f - _164), _164);
      _2213 = select(_2207, (-0.0f - _165), _165);
      _2214 = -0.0f - _1262;
      _2215 = -0.0f - _1263;
      _2216 = -0.0f - _1264;
      _2217 = dot(float3(_2214, _2215, _2216), float3(_2204, _2205, _2206));
      _2221 = 1.0f - ((1.0f - (_2217 * _2217)) * 0.5627814f);
      _2222 = (_2221 >= 0.0f);
      _2223 = _1262 * -0.7501876f;
      _2224 = _1263 * -0.7501876f;
      _2225 = _1264 * -0.7501876f;
      _2228 = (_2217 * 0.7501876f) + sqrt(_2221);
      _2235 = select(_2222, (_2223 - (_2228 * _2204)), 0.0f);
      _2236 = select(_2222, (_2224 - (_2228 * _2205)), 0.0f);
      _2237 = select(_2222, (_2225 - (_2228 * _2206)), 0.0f);
      _2240 = dot(float3(_2214, _2215, _2216), float3(_2211, _2212, _2213));
      _2244 = 1.0f - ((1.0f - (_2240 * _2240)) * 0.5627814f);
      _2245 = (_2244 >= 0.0f);
      _2248 = (_2240 * 0.7501876f) + sqrt(_2244);
      _2255 = select(_2245, (_2223 - (_2248 * _2211)), 0.0f);
      _2256 = select(_2245, (_2224 - (_2248 * _2212)), 0.0f);
      _2257 = select(_2245, (_2225 - (_2248 * _2213)), 0.0f);
      _2260 = -0.0f - rsqrt(dot(float3(_2235, _2236, _2237), float3(_2235, _2236, _2237)));
      _2261 = _2235 * _2260;
      _2262 = _2236 * _2260;
      _2263 = _2237 * _2260;
      _2264 = -0.0f - rsqrt(dot(float3(_2255, _2256, _2257), float3(_2255, _2256, _2257)));
      _2265 = _2255 * _2264;
      _2266 = _2256 * _2264;
      _2267 = _2257 * _2264;
      _2270 = (_2266 * _1264) - (_2267 * _1263);
      _2273 = (_2267 * _1262) - (_2265 * _1264);
      _2276 = (_2265 * _1263) - (_2266 * _1262);
      _2279 = min(max(dot(float3(_2265, _2266, _2267), float3(_1262, _1263, _1264)), -0.999f), 1.0f);
      _2289 = dot(float3(_2270, _2273, _2276), float3(_2261, _2262, _2263));
      _2293 = _2279 + 1.0f;
      _2299 = ((((_2270 * _2289) / _2293) + (_2279 * _2261)) - (_2276 * _2262)) + (_2273 * _2263);
      _2302 = ((((_2273 * _2289) / _2293) + (_2279 * _2262)) - (_2270 * _2263)) + (_2276 * _2261);
      _2305 = (((_2279 * _2263) - (_2273 * _2261)) + (_2270 * _2262)) + ((_2276 * _2289) / _2293);
      _2307 = rsqrt(dot(float3(_2299, _2302, _2305), float3(_2299, _2302, _2305)));  // [sem: invLength]
      _2312 = saturate(dot(float3(_401, _402, _403), float3((_2299 * _2307), (_2302 * _2307), (_2305 * _2307))));  // [sem: expr_sat]
      _2315 = saturate((_1263 + -0.02f) * 7.692307f);  // [sem: expr_sat]
      _2322 = saturate((_2312 + -0.992f) * 133.33347f);  // [sem: expr_sat]
      _2327 = saturate((_2312 + -0.9f) * 10.869564f);  // [sem: expr_sat]
      _2332 = saturate((_2312 + -0.82f) * 6.249999f);  // [sem: expr_sat]
      _2346 = ((_2315 * _2315) * (3.0f - (_2315 * 2.0f))) * (((((_2327 * _2327) * 0.012f) * (3.0f - (_2327 * 2.0f))) + (((_2322 * _2322) * 0.075f) * (3.0f - (_2322 * 2.0f)))) + (((_2332 * _2332) * 0.025f) * (3.0f - (_2332 * 2.0f))));
      _2351 = (_2346 * _1539);
      _2352 = (_2346 * _1541);
      _2353 = (_2346 * _1543);
    } else {
      _2351 = 0.0f;
      _2352 = 0.0f;
      _2353 = 0.0f;
    }
    _2354 = _2193 * -20.0f;
    _2355 = _2194 * -20.0f;
    _2356 = _2195 * -20.0f;
    _2357 = select(_246, _2354, _2196);
    _2358 = select(_246, _2355, _2197);
    _2359 = select(_246, _2356, _2198);
    if (_246) {
      _2362 = _tiledRadianceCacheParams.x;
      _2366 = (int)(_337 * TEXCOORD.x);
      _2367 = (int)(_338 * TEXCOORD.y);
      _2370 = asint(__3__37__0__0__g_structureCounterBuffer.Load(4));
      _2377 = _exposure2.x;
      _2379 = ((int)((uint)(_2362))) & 31;
      _2383 = __3__36__0__0__g_manyLightsHitData.Load(int3(((int)(_2366) >> _2379), ((int)(_2367) >> _2379), 0));  // [sem: _3__36__0__0__g_manyLightsHitData_load]
      _2390 = select((((int)(_2383.x) | (int)(_2383.y)) != 0), (((uint)((uint)(_2383.x)) >> 16) & 32767), 32767);
      if (and((_2390 != 32767), ((uint)_2390 < (uint)_2370))) {
        _2398 = (uint)((uint)(_712)) + (uint)(34);
        _2400 = (uint)((uint)(_2398)) >> 5;
        _2410 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_2400)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_2366)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_2400)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_2367)))) & 127), (_2398 & 31), 0));
        _2413 = __3__37__0__0__g_manyLightsDataBuffer[_2390]._position.x;
        _2414 = __3__37__0__0__g_manyLightsDataBuffer[_2390]._position.y;
        _2415 = __3__37__0__0__g_manyLightsDataBuffer[_2390]._position.z;
        _2416 = __3__37__0__0__g_manyLightsDataBuffer[_2390]._position.w;
        _2418 = __3__37__0__0__g_manyLightsDataBuffer[_2390]._color.x;
        _2419 = __3__37__0__0__g_manyLightsDataBuffer[_2390]._color.y;
        _2420 = __3__37__0__0__g_manyLightsDataBuffer[_2390]._color.z;
        _2421 = __3__37__0__0__g_manyLightsDataBuffer[_2390]._color.w;
        _2423 = __3__37__0__0__g_manyLightsDataBuffer[_2390]._up.x;
        _2424 = __3__37__0__0__g_manyLightsDataBuffer[_2390]._up.y;
        _2426 = __3__37__0__0__g_manyLightsDataBuffer[_2390]._look.x;
        _2427 = __3__37__0__0__g_manyLightsDataBuffer[_2390]._look.y;
        if (_2416 < 0.0f) {
          _2434 = (_2410.x * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_FASTNoise3D_load_derived]
          _2435 = (_2410.y * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_FASTNoise3D_load_derived]
          if (!(_2416 >= 0.0f)) {
            _2441 = f16tof32(((uint)(_2423 & 65535)));
            _2442 = f16tof32(((uint)((uint)((uint)(_2423)) >> 16)));
            _2443 = f16tof32(((uint)(_2424 & 65535)));
            _2445 = rsqrt(dot(float3(_2441, _2442, _2443), float3(_2441, _2442, _2443)));  // [sem: invLength]
            _2446 = _2445 * _2441;
            _2447 = _2445 * _2442;
            _2448 = _2445 * _2443;
            _2452 = f16tof32(((uint)(_2426 & 65535)));
            _2453 = f16tof32(((uint)((uint)((uint)(_2426)) >> 16)));
            _2454 = f16tof32(((uint)(_2427 & 65535)));
            _2456 = rsqrt(dot(float3(_2452, _2453, _2454), float3(_2452, _2453, _2454)));  // [sem: invLength]
            _2457 = _2456 * _2452;
            _2458 = _2456 * _2453;
            _2459 = _2456 * _2454;
            _2462 = (_2458 * _2448) - (_2459 * _2447);
            _2465 = (_2459 * _2446) - (_2457 * _2448);
            _2468 = (_2457 * _2447) - (_2458 * _2446);
            if (!(_2421 > 99999.0f)) {
              _2475 = abs(_2421);
            } else {
              _2475 = 0.0f;
            }
            _2476 = abs(_2416);
            if (_2416 < -200.0f) {
              _2495 = _2434;
              _2496 = _2435;
              _2497 = 0.0f;
              _2498 = max(0.0f, (_2476 + -200.0f));
            } else {
              if (_2416 < -100.0f) {
                _2495 = (sqrt(1.0f - (_2435 * (_2410.y + -0.5f))) * _2434);
                _2496 = (sqrt(1.0f - (_2434 * (_2410.x + -0.5f))) * _2435);
                _2497 = _2475;
                _2498 = _2475;
              } else {
                _2495 = _2434;
                _2496 = _2435;
                _2497 = _2475;
                _2498 = _2476;
              }
            }
            _2500 = _2497 * (_2495 * rsqrt(dot(float3(_2462, _2465, _2468), float3(_2462, _2465, _2468))));
            _2504 = _2498 * _2496;
            _2512 = ((_2504 * _2446) + (_2500 * _2462));
            _2513 = ((_2504 * _2447) + (_2500 * _2465));
            _2514 = ((_2504 * _2448) + (_2500 * _2468));
          } else {
            _2512 = 0.0f;
            _2513 = 0.0f;
            _2514 = 0.0f;
          }
          _2519 = (_2512 + _2413);
          _2520 = (_2513 + _2414);
          _2521 = (_2514 + _2415);
        } else {
          _2519 = _2413;
          _2520 = _2414;
          _2521 = _2415;
        }
        _2522 = _2519 - _676;
        _2523 = _2520 - _677;
        _2524 = _2521 - _678;
        _2530 = sqrt(((_2523 * _2523) + (_2522 * _2522)) + (_2524 * _2524));
        _2531 = 1.0f / _2530;
        _2532 = _2531 * _2522;
        _2533 = _2531 * _2523;
        _2534 = _2531 * _2524;
        _2535 = (_2421 > 99999.0f);
        if (!_2535) {
          _2539 = _cavityParams.w;
          _2554 = min(min(512.0f, ((_2539 * 192.0f) + 128.0f)), ((((min(0.6f, ((_2539 * 0.2f) + 0.2f)) * 0.25f) / max(1e-06f, (_2377 * 8.0f))) * dot(float3(_2418, _2419, _2420), float3(0.212671f, 0.71516f, 0.072169f))) + 8.0f));
        } else {
          _2554 = _2421;
        }
        _2555 = abs(_2421);
        _2556 = _2530 * _2530;
        _2561 = select((_2555 > 99999.0f), 1.0f, (1.0f / max((_2555 * _2555), _2556)));
        _2565 = _2532 - _273;
        _2566 = _2533 - _274;
        _2567 = _2534 - _275;
        _2569 = rsqrt(dot(float3(_2565, _2566, _2567), float3(_2565, _2566, _2567)));  // [sem: invLength]
        _2570 = _2569 * _2565;
        _2571 = _2569 * _2566;
        _2572 = _2569 * _2567;
        _2573 = dot(float3(_163, _164, _165), float3(_2532, _2533, _2534));
        _2575 = saturate(dot(float3(_163, _164, _165), float3(_401, _402, _403)));  // [sem: expr_sat]
        _2577 = saturate(dot(float3(_163, _164, _165), float3(_2570, _2571, _2572)));  // [sem: expr_sat]
        if (!(_2573 <= 0.0f)) {
          _2582 = saturate(1.0f - dot(float3(_401, _402, _403), float3(_2570, _2571, _2572)));  // [sem: expr_sat]
          _2583 = _2582 * _2582;
          _2585 = (_2583 * _2583) * _2582;
          _2600 = 1.0f - ((_2577 * _2577) * 0.99f);
          _2608 = (max((((0.003183099f / (_2600 * _2600)) * (0.5f / ((((_2575 * 0.99f) + 0.010000001f) * _2573) + (_2575 * ((_2573 * 0.99f) + 0.010000001f))))) * (lerp(_2585, 1.0f, 0.04f))), 0.0f) * saturate(_2573));
        } else {
          _2608 = 0.0f;
        }
        bool __defer_2607_2617 = false;
        if ((_2535) || (and((_2530 < _2554), (dot(float3(((_2561 * _2418) * _2608), ((_2561 * _2419) * _2608), ((_2561 * _2420) * _2608)), float3(0.212671f, 0.71516f, 0.072169f)) > (_2377 * ((saturate(dot(float3(_672, _673, _675), float3(_676, _677, _678)) * 0.03125f) * 0.99f) + 0.01f)))))) {
          __defer_2607_2617 = true;
        } else {
          _2879 = _2357;
          _2880 = _2358;
          _2881 = _2359;
        }
        if (__defer_2607_2617) {
          _2620 = select(_2535, 0.0f, _2555);
          _2627 = select(_2535, 1.0f, saturate(select(_2535, 1.0f, (1.0f / max((_2421 * _2421), _2556))))) * ((float)((bool)((((float)((uint)((uint)(_2383.x & 65535)))) * 0.01560998f) >= 1000.0f)));
          _2628 = _2627 * _2418;
          _2629 = _2627 * _2419;
          _2630 = _2627 * _2420;
          _2635 = f16tof32(((uint)(_2423 & 65535)));
          _2636 = f16tof32(((uint)((uint)((uint)(_2423)) >> 16)));
          _2637 = f16tof32(((uint)(_2424 & 65535)));
          _2638 = f16tof32(((uint)((uint)((uint)(_2424)) >> 16)));
          _2640 = rsqrt(dot(float3(_2635, _2636, _2637), float3(_2635, _2636, _2637)));  // [sem: invLength]
          _2641 = _2640 * _2635;
          _2642 = _2640 * _2636;
          _2643 = _2640 * _2637;
          _2647 = f16tof32(((uint)(_2426 & 65535)));
          _2648 = f16tof32(((uint)((uint)((uint)(_2426)) >> 16)));
          _2649 = f16tof32(((uint)(_2427 & 65535)));
          _2651 = rsqrt(dot(float3(_2647, _2648, _2649), float3(_2647, _2648, _2649)));  // [sem: invLength]
          _2652 = _2651 * _2647;
          _2653 = _2651 * _2648;
          _2654 = _2651 * _2649;
          _2657 = (_2653 * _2643) - (_2654 * _2642);
          _2660 = (_2654 * _2641) - (_2652 * _2643);
          _2663 = (_2652 * _2642) - (_2653 * _2641);
          _2665 = rsqrt(dot(float3(_2657, _2660, _2663), float3(_2657, _2660, _2663)));  // [sem: invLength]
          _2666 = _2657 * _2665;
          _2667 = _2660 * _2665;
          _2668 = _2663 * _2665;
          if (!(!(_2638 >= 0.0f))) {
            _2675 = mad(_2534, _2643, mad(_2533, _2642, (_2641 * _2532)));
            _2678 = mad(_2534, _2654, mad(_2533, _2653, (_2652 * _2532)));
            _2686 = atan((-0.0f - _2678) / (-0.0f - _2675));
            _2689 = (_2675 > -0.0f);
            _2690 = (_2675 == -0.0f);
            _2691 = (_2678 <= -0.0f);
            _2692 = (_2678 > -0.0f);
            _2708 = __3__36__0__0__g_lightProfile.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((asin(dot(float3(_2532, _2533, _2534), float3(_2652, _2653, _2654))) * 0.31830987f) + 0.5f), ((abs(f16tof32(((uint)((uint)((uint)(_2427)) >> 16)))) * saturate(abs(select(and(_2690, _2691), 0.5f, select(and(_2690, _2692), -0.5f, (select(and(_2689, _2692), (_2686 + -3.1415927f), select(and(_2689, _2691), (_2686 + 3.1415927f), _2686)) * 0.31830987f)))))) + _2638)), 0.0f);
            _2714 = (_2708.x * _2628);
            _2715 = (_2708.x * _2629);
            _2716 = (_2708.x * _2630);
          } else {
            _2714 = _2628;
            _2715 = _2629;
            _2716 = _2630;
          }
          _2717 = _2532 * _2530;
          _2718 = _2533 * _2530;
          _2719 = _2534 * _2530;
          _2720 = _404 * 2.0f;
          _2724 = _401 - (_2720 * _240);
          _2725 = _402 - (_2720 * _241);
          _2726 = _403 - (_2720 * _242);
          _2727 = dot(float3(_2652, _2653, _2654), float3(_2717, _2718, _2719));
          _2729 = (float)((bool)(_2727 < -0.0f));
          _2734 = max(1e-09f, dot(float3(_2652, _2653, _2654), float3(_2724, _2725, _2726)));
          _2738 = ((_2727 * _2724) / _2734) - _2717;
          _2739 = ((_2727 * _2725) / _2734) - _2718;
          _2740 = ((_2727 * _2726) / _2734) - _2719;
          if (_2416 < -200.0f) {
            _2744 = max(0.0f, (-200.0f - _2416));
            _2748 = min(max(dot(float3(_2641, _2642, _2643), float3(_2738, _2739, _2740)), (-0.0f - _2744)), _2744);
            _2821 = 1.0f;
            _2822 = ((_2748 * _2641) + _2717);
            _2823 = ((_2748 * _2642) + _2718);
            _2824 = ((_2748 * _2643) + _2719);
          } else {
            if (_2416 < -100.0f) {
              _2763 = sqrt(((_2739 * _2739) + (_2738 * _2738)) + (_2740 * _2740));
              _2767 = min(_2620, _2763);
              _2821 = _2729;
              _2822 = ((_2767 * (_2738 / _2763)) + _2717);
              _2823 = ((_2767 * (_2739 / _2763)) + _2718);
              _2824 = ((_2767 * (_2740 / _2763)) + _2719);
            } else {
              if (_2416 < -0.0f) {
                _2777 = abs(_2416);
                _2781 = min(max(dot(float3(_2666, _2667, _2668), float3(_2738, _2739, _2740)), (-0.0f - _2620)), _2620);
                _2791 = min(max(dot(float3(_2641, _2642, _2643), float3(_2738, _2739, _2740)), (-0.0f - _2777)), _2777);
                _2821 = _2729;
                _2822 = (((_2781 * _2666) + _2717) + (_2791 * _2641));
                _2823 = (((_2781 * _2667) + _2718) + (_2791 * _2642));
                _2824 = (((_2781 * _2668) + _2719) + (_2791 * _2643));
              } else {
                _2799 = dot(float3(_2717, _2718, _2719), float3(_2724, _2725, _2726));
                _2803 = (_2799 * _2724) - _2717;
                _2804 = (_2799 * _2725) - _2718;
                _2805 = (_2799 * _2726) - _2719;
                _2813 = saturate(_2620 / sqrt(((_2803 * _2803) + (_2804 * _2804)) + (_2805 * _2805)));  // [sem: expr_sat]
                _2821 = 1.0f;
                _2822 = ((_2813 * _2803) + _2717);
                _2823 = ((_2813 * _2804) + _2718);
                _2824 = ((_2813 * _2805) + _2719);
              }
            }
          }
          _2826 = rsqrt(dot(float3(_2822, _2823, _2824), float3(_2822, _2823, _2824)));  // [sem: invLength]
          _2827 = _2826 * _2822;
          _2828 = _2826 * _2823;
          _2829 = _2826 * _2824;
          _2830 = _2827 - _273;
          _2831 = _2828 - _274;
          _2832 = _2829 - _275;
          _2834 = rsqrt(dot(float3(_2830, _2831, _2832), float3(_2830, _2831, _2832)));  // [sem: invLength]
          _2835 = _2830 * _2834;
          _2836 = _2831 * _2834;
          _2837 = _2832 * _2834;
          _2839 = dot(float3(_240, _241, _242), float3(_2827, _2828, _2829)) * _2821;
          _2841 = saturate(dot(float3(_240, _241, _242), float3(_401, _402, _403)));  // [sem: expr_sat]
          _2843 = saturate(dot(float3(_240, _241, _242), float3(_2835, _2836, _2837)));  // [sem: expr_sat]
          _2847 = saturate(1.0f - saturate(dot(float3(_401, _402, _403), float3(_2835, _2836, _2837))));  // [sem: expr_sat]
          _2848 = _2847 * _2847;
          _2850 = (_2848 * _2848) * _2847;
          _2864 = 1.0f - ((_2843 * _2843) * 0.9999998f);
          _2871 = saturate(_2839) * max((((5.0929575e-08f / (_2864 * _2864)) * (0.5f / ((((_2841 * 0.9996f) + 0.0004f) * _2839) + (((_2839 * 0.9996f) + 0.0004f) * _2841)))) * (lerp(_2850, 1.0f, 0.04f))), 0.0f);
          _2879 = ((_2871 * _2714) + _2357);
          _2880 = ((_2871 * _2715) + _2358);
          _2881 = ((_2871 * _2716) + _2359);
        }
        _2892 = (-0.0f - min(0.0f, (-0.0f - _2879)));
        _2893 = (-0.0f - min(0.0f, (-0.0f - _2880)));
        _2894 = (-0.0f - min(0.0f, (-0.0f - _2881)));
      } else {
        _2892 = _2354;
        _2893 = _2355;
        _2894 = _2356;
      }
    } else {
      _2892 = _2196;
      _2893 = _2197;
      _2894 = _2198;
    }
    _2900 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticPointMirror, float2(_601, _602), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
    _2909 = sqrt(((_605 * _605) + (_604 * _604)) + (_606 * _606));
    _2911 = _volumeSize.z;
    _2913 = max(0.0f, (_2911 + -48.0f));
    _2914 = max(0.0f, _2909);
    if (!(_2914 <= 128.0f)) {
      if (!(_2913 <= 0.0f)) {
        _2935 = ((log2((((_2914 + -128.0f) * 0.0078125f) * (exp2(_2913 * 0.056583475f) + -1.0f)) + 1.0f) * 17.673004f) + 48.0f);
      } else {
        _2935 = 48.0f;
      }
    } else {
      _2935 = (log2((_2914 * 0.04351966f) + 1.0f) * 17.673004f);
    }
    _2936 = max(0.0f, _271);
    if (!(_2936 <= 128.0f)) {
      if (!(_2913 <= 0.0f)) {
        _2957 = ((log2((((_2936 + -128.0f) * 0.0078125f) * (exp2(_2913 * 0.056583475f) + -1.0f)) + 1.0f) * 17.673004f) + 48.0f);
      } else {
        _2957 = 48.0f;
      }
    } else {
      _2957 = (log2((_2936 * 0.04351966f) + 1.0f) * 17.673004f);
    }
    _2959 = _2957 / _2911;
    _2960 = _volumeSize.x;
    _2961 = _volumeSize.y;
    _2976 = min((1.0f - ((((float)((bool)((_337 - (_2960 * 4.0f)) > 0.0f))) + 0.5f) / _2960)), _601);
    _2977 = min((1.0f - ((((float)((bool)((_338 - (_2961 * 4.0f)) > 0.0f))) + 0.5f) / _2961)), _602);
    _2979 = __3__36__0__0__g_texFroxel.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_2976, _2977, (_2935 / _2911)), 0.0f);
    _2984 = __3__36__0__0__g_texFroxel.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_2976, _2977, _2959), 0.0f);
    _2990 = 1.0f / max(0.01f, _2984.w);  // [sem: _3__36__0__0__g_texFroxel_sampleLod_derived]
    _2994 = max(0.0f, (_2979.x - _2984.x));
    _2995 = max(0.0f, (_2979.y - _2984.y));
    _2996 = max(0.0f, (_2979.z - _2984.z));
    _2997 = _2990 * _2979.w;
    bool __defer_2956_3017 = false;
    if (_148) {
      _3018 = false;
      _3019 = _2997;
      _3020 = 0.0f;
      _3021 = 0.0f;
      _3022 = 0.0f;
      __defer_2956_3017 = true;
    } else {
      if (!(_122 == 29)) {
        if (!(_122 == 24)) {
          _3007 = (_2994 * _2990);
          _3008 = (_2995 * _2990);
          _3009 = (_2996 * _2990);
        } else {
          _3007 = 0.0f;
          _3008 = 0.0f;
          _3009 = 0.0f;
        }
        _3012 = or((_603 < 1e-07f), (_603 == 1.0f));
        _3018 = true;
        _3019 = select(_3012, 1.0f, _2997);
        _3020 = select(_3012, 0.0f, _3007);
        _3021 = select(_3012, 0.0f, _3008);
        _3022 = select(_3012, 0.0f, _3009);
        __defer_2956_3017 = true;
      } else {
        _3181 = 0.0f;
        _3182 = 0.0f;
        _3183 = 0.0f;
        _3184 = _2997;
        _3185 = false;
        _3186 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _3187 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _3188 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _3189 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        _3190 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        _3191 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
      }
    }
    if (__defer_2956_3017) {
      if (_122 == 24) {
        if (and((!(_603 == 1.0f)), (!or((_603 < 1e-07f), or((!(_271 <= 128.0f)), (!(_2909 > 128.0f))))))) {
          _3038 = (int)(saturate(_601) * _337);
          _3039 = (int)(saturate(_602) * _338);
          _3041 = _390 / max(1e-07f, _603);
          _3042 = 2.0f / _337;
          _3043 = 2.0f / _338;
          _3048 = (int)((int)((int)(_3038) % (int)(2)) << 1) + (int)(-1);
          _3051 = _3041;
          _3052 = _3041;
          _3053 = _3041;
          _3054 = 0;
          _3055 = 0;
          _3056 = 0;
          while(true) {
            _3057 = (int)(_3056) * (int)((int)((int)((int)(_3039) % (int)(2)) << 1) + (int)(-1));
            _3060 = (((float)((int)(_3057))) * _3043) + _602;
            _3066 = _nearFarProj.x;
            _3068 = _3066 / max(1e-07f, ((__3__36__0__0__g_depthHalf.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_601, _3060), 0.0f)).x));
            _3072 = abs(_3068 - _3041);
            _3073 = (_3072 < _3053);
            _3074 = select(_3073, _3072, _3053);
            _3082 = _3066 / max(1e-07f, ((__3__36__0__0__g_depthHalf.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(((((float)((int)(_3048))) * _3042) + _601), _3060), 0.0f)).x));
            _3083 = min(min(_3051, _3068), _3082);
            _3084 = max(max(_3052, _3068), _3082);
            _3086 = abs(_3082 - _3041);
            _3087 = (_3086 < _3074);
            _3089 = select(_3087, _3048, select(_3073, 0, _3054));
            _3091 = select(or(_3087, _3073), _3057, _3055);
            _3092 = (int)(_3056) + (int)(1);
            if (!(_3092 == 2)) {
              _3051 = _3083;
              _3052 = _3084;
              _3053 = select(_3087, _3086, _3074);
              _3054 = _3089;
              _3055 = _3091;
              _3056 = _3092;
              continue;
            }
            break;
            break;
          }
          if (((_3084 - _3083) / _3084) > ((max(0.0f, (_3083 + -20000.0f)) * 0.0001f) + 0.1f)) {
            _3146 = ((float)((int)(_3089)));
            _3147 = ((float)((int)(_3091)));
          } else {
            _3114 = (uint)((((float)((uint)((uint)(_3038)))) + ((float)((uint)((uint)(((int)((uint)((uint)(_712)) * (uint)(11))) & 1023))))) + (((float)((uint)((uint)(_3039)))) * _337));
            _3115 = (uint)((uint)(_3114)) >> 1;
            _3117 = (uint)((uint)(_3114)) >> 3;
            _3129 = (float)((uint)((uint)(_3114)));
            _3132 = 0.33676624f / sqrt(_3129 + -0.3f);
            _3137 = (_3132 + (_3129 * 0.7548776f)) * ((((float)((uint)((uint)(((int)((uint)((uint)(_3115)) * (uint)(-1029531031))) ^ _3117)))) * 2.3283064e-10f) + -0.5f);
            _3138 = (_3132 + (_3129 * 0.56984025f)) * ((((float)((uint)((uint)(((int)((uint)((uint)(((int)((uint)((uint)(_3115)) * (uint)(1103515245))) ^ 1)) * (uint)(1103515245))) ^ _3117)))) * 2.3283064e-10f) + -0.5f);
            _3146 = ((-0.5f - floor(_3137)) + _3137);
            _3147 = ((-0.5f - floor(_3138)) + _3138);
          }
          _3150 = (_3146 * _3042) + _601;
          _3151 = (_3147 * _3043) + _602;
          _3153 = __3__36__0__0__g_texSkyInscatter.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_3150, _3151), 0.0f);
          _3158 = __3__36__0__0__g_texSkyExtinction.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_3150, _3151), 0.0f);
          _3181 = _3020;
          _3182 = _3021;
          _3183 = _3022;
          _3184 = _3019;
          _3185 = _3018;
          _3186 = (-0.0f - min(0.0f, (-0.0f - _3153.x)));  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _3187 = (-0.0f - min(0.0f, (-0.0f - _3153.y)));  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _3188 = (-0.0f - min(0.0f, (-0.0f - _3153.z)));  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _3189 = (-0.0f - min(0.0f, (-0.0f - _3158.x)));  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
          _3190 = (-0.0f - min(0.0f, (-0.0f - _3158.y)));  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
          _3191 = (-0.0f - min(0.0f, (-0.0f - _3158.z)));  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        } else {
          _3181 = _3020;
          _3182 = _3021;
          _3183 = _3022;
          _3184 = _3019;
          _3185 = _3018;
          _3186 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _3187 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _3188 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _3189 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
          _3190 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
          _3191 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        }
      } else {
        _3181 = _3020;
        _3182 = _3021;
        _3183 = _3022;
        _3184 = _3019;
        _3185 = _3018;
        _3186 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _3187 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _3188 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _3189 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        _3190 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        _3191 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
      }
    }
    if (_148) {
      _3195 = saturate((_2959 + -0.75f) * 4.0f);  // [sem: expr_sat]
      _3206 = ((_3195 * (_2185 - _2994)) + _2994);
      _3207 = ((_3195 * (_2186 - _2995)) + _2995);
      _3208 = ((_3195 * (_2187 - _2996)) + _2996);
    } else {
      _3206 = _2185;
      _3207 = _2186;
      _3208 = _2187;
    }
    // RenoDX: >>> [Patch: RefractionNightInscatterAttenuation] [Version: 2.06.00]
    // Description: _3206/_3207/_3208 are the in-scattering (aerial perspective and fog) that this pass
    //              adds between the camera and refracting surfaces such as water, ice and glass.
    //              They are computed here from the atmosphere constants and the fog volume, so the
    //              sky pass darkening never reaches them and the water would glow brighter than the
    //              night sky above it. This block applies the sky's own curve (NightSkyAttenuation):
    //              10% while the sun is below about +5 degrees, rising to full brightness by +10
    //              degrees. With Darker Nights/Dawn/Dusk off the curve returns 1.
    {
      float _nightSkyAtten = NightSkyAttenuation(_sunDirection.y);
      _3206 *= _nightSkyAtten;
      _3207 *= _nightSkyAtten;
      _3208 *= _nightSkyAtten;
    }
    // RenoDX: <<< [Patch: RefractionNightInscatterAttenuation]
    _3218 = (_122 == 24);
    _3223 = (int)((_601 * _337) + 0.5f);
    _3224 = (int)((_602 * _338) + 0.5f);
    [branch]
    if (_3218) {
      if (!(((((uint)(__3__36__0__0__g_sceneNormal.Load(int3(_3223, _3224, 0)))).x) & 1073741824) == 0)) {
        _3264 = exp2((saturate(_114.w) * 20.0f) + -8.0f) + -0.00390625f;  // [sem: _3__36__0__0__g_character_load_derived]
        _3265 = _3264 * select((_114.x < 0.04045f), (_114.x * 0.07739938f), exp2(log2((_114.x + 0.055f) * 0.94786733f) * 2.4f));
        _3266 = _3264 * select((_114.y < 0.04045f), (_114.y * 0.07739938f), exp2(log2((_114.y + 0.055f) * 0.94786733f) * 2.4f));
        _3267 = _3264 * select((_114.z < 0.04045f), (_114.z * 0.07739938f), exp2(log2((_114.z + 0.055f) * 0.94786733f) * 2.4f));
        _3280 = ((_3265 * 0.61312f) + (_3266 * 0.33951f)) + (_3267 * 0.04737f);
        _3281 = ((_3265 * 0.0702f) + (_3266 * 0.91636f)) + (_3267 * 0.01345f);
        _3282 = ((_3265 * 0.02062f) + (_3266 * 0.10958f)) + (_3267 * 0.8698f);
        _3283 = dot(float3(_3280, _3281, _3282), float3(0.212671f, 0.71516f, 0.072169f));
        _3286 = max(_3283, 1.0f) / max(_3283, 0.1f);
        _3291 = (_3280 * _3286);
        _3292 = (_3281 * _3286);
        _3293 = (_3282 * _3286);
        _3294 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
        _3295 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
        _3296 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      } else {
        _3291 = 0.0f;
        _3292 = 0.0f;
        _3293 = 0.0f;
        _3294 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
        _3295 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
        _3296 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      }
    } else {
      _3291 = 0.0f;
      _3292 = 0.0f;
      _3293 = 0.0f;
      _3294 = (_114.x * 4.0f);  // [sem: _3__36__0__0__g_character_load_derived]
      _3295 = (_114.y * 4.0f);  // [sem: _3__36__0__0__g_character_load_derived]
      _3296 = (_114.z * 4.0f);  // [sem: _3__36__0__0__g_character_load_derived]
    }
    _3298 = __3__36__0__0__g_texFroxelLight.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_2976, _2977, _2959), 0.0f);
    _3302 = 1.0f - _261;
    _3313 = __3__36__0__0__g_sceneSpecular.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y), 0.0f);
    _3320 = __3__36__0__0__g_baseColor.Load(int3(_3223, _3224, 0));  // [sem: _3__36__0__0__g_baseColor_load]
    _3326 = ((float)((uint)((uint)(((uint)((uint)(_3320.x)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _3329 = ((float)((uint)((uint)(_3320.x & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _3333 = ((float)((uint)((uint)(((uint)((uint)(_3320.y)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _3337 = saturate(_3326 * _3326);  // [sem: expr_sat]
    _3338 = saturate(_3329 * _3329);  // [sem: expr_sat]
    _3339 = saturate(_3333 * _3333);  // [sem: expr_sat]
    _3359 = __3__36__0__0__g_dlssRRNormalRoughnessOpaque.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_601, _602), 0.0f);
    _3365 = rsqrt(dot(float3(_3359.x, _3359.y, _3359.z), float3(_3359.x, _3359.y, _3359.z)));  // [sem: invLength]
    _3366 = _3365 * _3359.x;
    _3367 = _3365 * _3359.y;
    _3368 = _3365 * _3359.z;
    _3370 = rsqrt(dot(float3(_604, _605, _606), float3(_604, _605, _606)));  // [sem: invLength]
    _3378 = _3359.w * _3359.w;
    _3379 = abs(dot(float3(_3366, _3367, _3368), float3((-0.0f - (_604 * _3370)), (-0.0f - (_605 * _3370)), (-0.0f - (_606 * _3370)))));
    _3380 = _3379 * _3379;
    _3381 = _3380 * _3379;
    _3383 = (_3378 * _3378) * _3378;
    _3410 = mad(0.04f, max(0.0f, ((1.0f / dot(float3(mad(-1.36772f, _3381, mad(3.59685f, _3380, 1.0f)), mad(9.22949f, _3381, mad(-16.3174f, _3380, 9.04401f)), mad(-20.2123f, _3381, mad(19.7886f, _3380, 5.56589f))), float3(1.0f, _3378, _3383))) * dot(float2(mad(3.32707f, _3379, 0.0365463f), mad(-9.04756f, _3379, 9.0632f)), float2(1.0f, _3378)))), max(0.0f, ((1.0f / dot(float3(mad(59.4188f, _3381, mad(2.92338f, _3379, 1.0f)), mad(222.592f, _3381, mad(-27.0302f, _3379, 20.3225f)), mad(316.627f, _3381, mad(626.13f, _3379, 121.563f))), float3(1.0f, _3378, _3383))) * dot(float2(mad(-1.28514f, _3379, 0.99044f), mad(-0.755907f, _3379, 1.29678f)), float2(1.0f, _3378)))));
    __3__38__0__1__g_dlssRRDiffuseAlbedoUAV[int2(_57, _58)] = float4(saturate(((_3338 * 0.33951f) + (_3337 * 0.61312f)) + (_3339 * 0.04737f)), saturate(((_3338 * 0.91636f) + (_3337 * 0.0702f)) + (_3339 * 0.01345f)), saturate(((_3338 * 0.10958f) + (_3337 * 0.02062f)) + (_3339 * 0.8698f)), 1.0f);
    __3__38__0__1__g_dlssRRSpecularAlbedoUAV[int2(_57, _58)] = float4(_3410, _3410, _3410, 1.0f);
    __3__38__0__1__g_dlssRRNormalRoughnessUAV[int2(_57, _58)] = float4(_3366, _3367, _3368, _3359.w);
    [branch]
    if (_3218) {
      __3__38__0__1__g_depthOpaqueTintColorRefractedUAV[int2(_57, _58)] = int2(((int)min((uint)(16777215), (uint)(((int)((uint)((_603 * 1.6777215e+07f) + 0.499999f)))))), ((int)((int)((int)(((int)((uint)((uint)(saturate(sqrt(saturate(_2071))) * 255.0f)) << 8)) & 65280) | (int)(((int)((uint)((uint)(saturate(sqrt(saturate(_2070))) * 255.0f)) << 16)) & 16711680)) | (int)(((int)((uint)(saturate(sqrt(saturate(_2072))) * 255.0f))) & 255)) | (int)((int)((uint)((uint)(saturate(select(_3185, 1.0f, 0.0f)) * 255.0f)) << 24))));
    }
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The direct beam's transmittance is converted to working space earlier in this shader, and the lit refraction result carrying it is converted a second time here; because the matrix rows sum to one that second pass only desaturates. On uses the single conversion, so low-sun light keeps the colour of the sky it arrives through, while every other term of the output is unchanged. Off is the exact vanilla double conversion. The gate is on the whole assignment because the in-scattering terms and the froxel term are summed in a single interleaved expression, so the second matrix application is not a separable sub-expression.
    _3492 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (((((((((min(60000.0f, _2892) * _3302) + _2351) + _3206) + 0.0f) + 0.0f) + ((_2070 * _316) * (((((_3291 + _2900.x) * _3189) + _3186) * _3184) + _3181))) + select(_247, (_3294 * _3298.x), 0.0f)) + (_3313.x * _317))) : (((((((((min(60000.0f, _2892) * _3302) + _2351) + (_3206 * 0.61312f)) + (_3207 * 0.33951f)) + (_3208 * 0.04737f)) + ((_2070 * _316) * (((((_3291 + _2900.x) * _3189) + _3186) * _3184) + _3181))) + select(_247, (_3294 * _3298.x), 0.0f)) + (_3313.x * _317)));
    _3493 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (((((((((min(60000.0f, _2893) * _3302) + _2352) + 0.0f) + _3207) + 0.0f) + ((_2071 * _316) * (((((_3292 + _2900.y) * _3190) + _3187) * _3184) + _3182))) + select(_247, (_3295 * _3298.y), 0.0f)) + (_3313.y * _317))) : (((((((((min(60000.0f, _2893) * _3302) + _2352) + (_3206 * 0.0702f)) + (_3207 * 0.91636f)) + (_3208 * 0.01345f)) + ((_2071 * _316) * (((((_3292 + _2900.y) * _3190) + _3187) * _3184) + _3182))) + select(_247, (_3295 * _3298.y), 0.0f)) + (_3313.y * _317)));
    _3494 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (((((((((min(60000.0f, _2894) * _3302) + _2353) + 0.0f) + 0.0f) + _3208) + ((_2072 * _316) * (((((_3293 + _2900.z) * _3191) + _3188) * _3184) + _3183))) + select(_247, (_3296 * _3298.z), 0.0f)) + (_3313.z * _317))) : (((((((((min(60000.0f, _2894) * _3302) + _2353) + (_3206 * 0.02062f)) + (_3207 * 0.10958f)) + (_3208 * 0.8698f)) + ((_2072 * _316) * (((((_3293 + _2900.z) * _3191) + _3188) * _3184) + _3183))) + select(_247, (_3296 * _3298.z), 0.0f)) + (_3313.z * _317)));
    // RenoDX: <<< [Patch: DirectLightMatrixFix]
    _3495 = 1.0f;  // [sem: _3__36__0__0__g_sceneColor_sampleLod_derived]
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
    float _rndx_refraction_shadow_weight = saturate(_244 * float((bool)_247) * saturate((_2038 - 0.04f) * 16.0f));
    if (MATERIAL_IMPROVEMENTS == 1.f && _rndx_refraction_shadow_weight > 0.0f) {
      float _rndx_surface_shadow = min(_1174, _1246);
      float _rndx_soft_shadow = lerp(1.0f, max(0.3f, _rndx_surface_shadow), _rndx_refraction_shadow_weight);
      float3 _rndx_scene_through = float3(
        (_2070 * _316) * (((((_3291 + _2900.x) * _3189) + _3186) * _3184) + _3181),
        (_2071 * _316) * (((((_3292 + _2900.y) * _3190) + _3187) * _3184) + _3182),
        (_2072 * _316) * (((((_3293 + _2900.z) * _3191) + _3188) * _3184) + _3183)
      );
      float3 _rndx_lit = (float3(_3492, _3493, _3494) - _rndx_scene_through) * _rndx_soft_shadow + _rndx_scene_through;
      _3492 = _rndx_lit.x;
      _3493 = _rndx_lit.y;
      _3494 = _rndx_lit.z;
    }
    // RenoDX: <<< [Patch: RefractionSurfaceShadowGate]
  }
  SV_Target.x = _3492;
  SV_Target.y = _3493;
  SV_Target.z = _3494;
  SV_Target.w = _3495;
  return SV_Target;
}
