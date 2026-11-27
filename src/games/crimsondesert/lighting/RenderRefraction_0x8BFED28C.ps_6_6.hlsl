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
  uint _61;
  uint _62;
  float _64;
  float _67;
  float _69;
  float _70;
  float _72;
  float _73;
  float _74;
  float _75;
  float _77;
  float _78;
  float _79;
  float _80;
  float _82;
  float _83;
  float _84;
  float _85;
  float _87;
  float _88;
  float _89;
  float _90;
  float _106;
  float _107;
  float _108;
  float _109;
  float _111;
  float _112;
  float _113;
  float _114;
  float _115;
  float _116;
  float4 _118;
  uint2 _124;
  int _126;
  float _237;
  float _238;
  float _239;
  float _240;
  float _244;
  float _245;
  float _246;
  float _247;
  float _248;
  float _262;
  float _265;
  bool _266;
  float _310;
  float _320;
  float _321;
  float _417;
  float _418;
  float _419;
  float _420;
  float _421;
  float _422;
  float _444;
  float _445;
  float _446;
  float _537;
  float _538;
  int _596;
  int _597;
  int _598;
  float _629;
  float _630;
  float _631;
  float _632;
  float _633;
  float _634;
  int _886;
  float _922;
  float _923;
  float _924;
  float _925;
  int _926;
  int _965;
  float _1001;
  float _1002;
  float _1003;
  float _1004;
  int _1005;
  int _1006;
  int _1007;
  int _1059;
  float _1096;
  float _1097;
  float _1098;
  float _1099;
  int _1100;
  int _1101;
  int _1147;
  float _1178;
  float _1179;
  float _1180;
  float _1181;
  int _1182;
  int _1183;
  float _1202;
  float _1274;
  float _1290;
  float _1291;
  float _1292;
  float _1314;
  float _1346;
  float _1370;
  float _1428;
  float _1528;
  float _1529;
  float _1530;
  int _1573;
  int _1631;
  int _1710;
  int _1768;
  int _1770;
  int _1828;
  int _1886;
  float _1934;
  float _1935;
  float _1936;
  float _1937;
  float _1949;
  float _1950;
  float _1951;
  float _1952;
  float _2055;
  float _2066;
  float _2377;
  float _2378;
  float _2379;
  float _2472;
  float _2526;
  float _2617;
  float _2618;
  float _2619;
  float _2663;
  float _2664;
  float _2665;
  float _2676;
  float _2677;
  float _2678;
  float _2719;
  float _2741;
  float _2790;
  float _2791;
  float _2792;
  bool _2801;
  float _2802;
  float _2803;
  float _2804;
  float _2805;
  float _2833;
  float _2834;
  float _2835;
  int _2836;
  int _2837;
  int _2838;
  float _2928;
  float _2929;
  float _2963;
  float _2964;
  float _2965;
  float _2966;
  bool _2967;
  float _2968;
  float _2969;
  float _2970;
  float _2971;
  float _2972;
  float _2973;
  float _2988;
  float _2989;
  float _2990;
  float _3072;
  float _3073;
  float _3074;
  float _3202;
  float _3203;
  float _3204;
  float _3205;
  float _3206;
  float _3207;
  float _3208;
  float _3209;
  float _3210;
  float _3211;
  float _3212;
  float _3213;
  int _3228;
  float _3493;
  float _3494;
  float _3495;
  float _3496;
  float _3497;
  int _3498;
  float _3499;
  int _3530;
  int _3548;
  float _3549;
  float _3594;
  float _3595;
  float _3596;
  float _3597;
  float _3623;
  float _3624;
  float _3625;
  float _3626;
  float _3627;
  float _3628;
  float _3629;
  float _3630;
  float _3652;
  float _3661;
  float _3662;
  float _3663;
  float _3664;
  float _3722;
  float _3723;
  float _3724;
  int _3759;
  int _3817;
  float _3858;
  float _3863;
  float _3864;
  float _3865;
  float _3904;
  float _3905;
  float _3906;
  float _3907;
  float _3908;
  float _3909;
  float _3910;
  float _3911;
  float _3912;
  float _3913;
  float _3914;
  float _3915;
  float _3916;
  float _4112;
  float _4113;
  float _4114;
  float _4115;
  float _4128;
  float _4129;
  float _4130;
  float4 _131;
  uint4 _138;
  float4 _141;
  float _147;
  float _148;
  bool _152;
  float _162;
  float _163;
  float _164;
  float _166;
  float _167;
  float _168;
  float _169;
  float _182;
  float _183;
  float _186;
  float _187;
  float _191;
  float _193;
  float _194;
  float _195;
  float _196;
  float _198;
  float _201;
  float _203;
  float _215;
  float _219;
  float _223;
  float _225;
  float _231;
  float _232;
  float _233;
  float _234;
  bool _250;
  bool _251;
  float _252;
  float _275;
  float _276;
  float _277;
  float _278;
  float _279;
  float _280;
  float _282;
  float _283;
  float _285;
  float _286;
  float _290;
  float _294;
  float _295;
  float _296;
  float _299;
  float _300;
  float _301;
  float _304;
  float _311;
  int _324;
  int _325;
  float _330;
  float _331;
  float _341;
  float _342;
  float _352;
  float _353;
  float _355;
  float _356;
  float _357;
  float _358;
  float _360;
  float _361;
  float _362;
  float _363;
  float _365;
  float _366;
  float _367;
  float _368;
  float _370;
  float _371;
  float _372;
  float _373;
  float _375;
  float _379;
  float _383;
  float _387;
  float _389;
  float _390;
  float _391;
  float _392;
  float _394;
  float _395;
  float _396;
  float _397;
  float _398;
  float _404;
  float _405;
  float _406;
  float _407;
  float _408;
  float _423;
  float _428;
  float _436;
  float _453;
  float _461;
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
  float _481;
  float _482;
  float _483;
  float _495;
  float _504;
  float _507;
  float _509;
  float _531;
  float _543;
  float _547;
  float _548;
  float _549;
  int _552;
  int _553;
  float _558;
  float _559;
  uint _572;
  bool _579;
  uint2 _588;
  float _601;
  float _603;
  float _605;
  float _606;
  float _622;
  float4 _645;
  float _650;
  float _663;
  float _664;
  float _665;
  float _666;
  float _667;
  float _668;
  float _681;
  float _682;
  float _683;
  float _696;
  float _697;
  float _698;
  float _700;
  float _701;
  float _702;
  float _703;
  float _704;
  float _705;
  float _706;
  float _708;
  float _709;
  float _710;
  float _712;
  float _713;
  float _714;
  float _716;
  float _717;
  float _718;
  float _720;
  float _721;
  float _722;
  float _724;
  float _725;
  float _726;
  float _738;
  int _740;
  float _741;
  float _743;
  uint _753;
  uint _761;
  uint _769;
  uint _777;
  uint _785;
  uint _793;
  uint _801;
  uint _809;
  uint _817;
  uint _825;
  uint _833;
  uint _841;
  uint _849;
  uint _857;
  uint _865;
  uint _873;
  bool _875;
  float _901;
  float _902;
  float _903;
  float _904;
  bool _915;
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
  float _954;
  float _980;
  float _981;
  bool _992;
  bool _1008;
  float _1011;
  float _1012;
  float _1013;
  float _1015;
  float _1016;
  float _1017;
  float _1018;
  float _1019;
  float _1020;
  float _1022;
  float _1023;
  float _1024;
  float _1026;
  float _1027;
  float _1028;
  float _1030;
  float _1031;
  float _1032;
  float _1034;
  float _1035;
  float _1036;
  float _1048;
  float _1060;
  float _1061;
  float _1068;
  float _1070;
  float _1074;
  float _1075;
  float _1076;
  float _1077;
  bool _1088;
  float _1103;
  float _1104;
  float _1105;
  float _1106;
  float _1107;
  float _1108;
  float _1110;
  float _1111;
  float _1112;
  float _1114;
  float _1115;
  float _1116;
  float _1118;
  float _1119;
  float _1120;
  float _1122;
  float _1123;
  float _1124;
  float _1136;
  float _1158;
  float _1159;
  bool _1170;
  float _1186;
  float _1187;
  float _1204;
  float _1205;
  float _1206;
  float _1208;
  float _1209;
  float _1210;
  float _1212;
  float _1213;
  float _1214;
  float _1216;
  float _1217;
  float _1218;
  float _1222;
  float _1226;
  float _1230;
  float _1245;
  float4 _1249;
  float _1254;
  float _1259;
  float _1261;
  float _1268;
  float _1277;
  bool _1278;
  float _1281;
  float _1284;
  float _1285;
  float _1287;
  float _1288;
  float _1295;
  float _1299;
  float _1301;
  float _1305;
  float _1306;
  float _1309;
  float _1316;
  float _1321;
  float _1323;
  float _1331;
  float _1333;
  float _1337;
  float _1338;
  float _1341;
  float _1348;
  float _1353;
  float _1355;
  float _1361;
  float _1362;
  float _1363;
  float _1364;
  float _1372;
  float _1373;
  float _1379;
  float _1384;
  float _1386;
  float _1390;
  float _1398;
  float _1405;
  float2 _1433;
  int _1437;
  float _1450;
  float _1451;
  float _1455;
  float _1457;
  float _1473;
  float _1474;
  float _1475;
  float _1494;
  float _1496;
  float _1501;
  float _1509;
  float _1513;
  float _1516;
  float _1522;
  float _1543;
  float _1544;
  float _1552;
  float _1554;
  float _1561;
  float _1563;
  float _1565;
  float _1567;
  float _1569;
  float _1571;
  float4 _1575;
  float _1576;
  float _1577;
  float _1578;
  float _1579;
  float _1593;
  float _1594;
  float _1595;
  float4 _1603;
  float _1604;
  float _1605;
  float _1606;
  int _1613;
  int _1614;
  int _1615;
  int _1628;
  float _1635;
  float _1636;
  float _1637;
  float _1642;
  float _1643;
  float _1644;
  float _1645;
  float _1646;
  float _1647;
  float _1651;
  float _1652;
  float _1653;
  float _1655;
  float _1664;
  float4 _1667;
  float4 _1673;
  float _1689;
  float _1692;
  float _1694;
  float _1695;
  float _1696;
  int _1706;
  float4 _1712;
  float _1713;
  float _1714;
  float _1715;
  float _1716;
  float _1730;
  float _1731;
  float _1732;
  float4 _1740;
  float _1741;
  float _1742;
  float _1743;
  int _1750;
  int _1751;
  int _1752;
  int _1765;
  float _1776;
  float _1777;
  float _1778;
  float _1780;
  float _1789;
  float4 _1790;
  float4 _1795;
  float _1811;
  float _1814;
  float _1816;
  float _1817;
  float _1818;
  float4 _1830;
  float _1831;
  float _1832;
  float _1833;
  float _1834;
  float _1848;
  float _1849;
  float _1850;
  float4 _1858;
  float _1859;
  float _1860;
  float _1861;
  int _1868;
  int _1869;
  int _1870;
  int _1883;
  float _1890;
  float _1891;
  float _1892;
  float _1894;
  float _1903;
  float4 _1904;
  float4 _1909;
  float _1925;
  float _1928;
  float _1938;
  float _1954;
  float _1955;
  float _1956;
  float _1957;
  float _1959;
  float _1960;
  float _1961;
  float _1962;
  float _1964;
  float _1965;
  float _1966;
  float _1967;
  float _1969;
  float _1970;
  float _1971;
  float _1972;
  float _1974;
  float _1975;
  float _1976;
  float _1977;
  float _1979;
  float _1980;
  float _1981;
  float _1982;
  float _1984;
  float _1985;
  float _1986;
  float _1990;
  float _1991;
  float _1992;
  float _1994;
  float _1995;
  float _1996;
  float _1999;
  float _2000;
  float _2001;
  float _2029;
  float _2030;
  float _2031;
  float _2037;
  float _2067;
  float _2077;
  float _2078;
  float _2079;
  float _2080;
  float _2094;
  float _2098;
  float _2099;
  float _2100;
  float _2110;
  float _2111;
  float _2112;
  float _2114;
  float _2115;
  float _2116;
  float _2117;
  float _2118;
  float _2119;
  float _2121;
  float _2123;
  float _2124;
  float _2137;
  float _2140;
  float _2141;
  float _2143;
  float _2151;
  float _2161;
  float _2162;
  float _2163;
  float _2189;
  float _2198;
  float _2211;
  float _2212;
  float _2213;
  float _2215;
  float _2219;
  float _2220;
  float _2221;
  float _2222;
  float _2223;
  float _2224;
  bool _2226;
  float _2230;
  float _2231;
  float _2232;
  bool _2233;
  float _2237;
  float _2238;
  float _2239;
  float _2240;
  float _2241;
  float _2242;
  float _2243;
  float _2247;
  bool _2248;
  float _2249;
  float _2250;
  float _2251;
  float _2254;
  float _2261;
  float _2262;
  float _2263;
  float _2266;
  float _2270;
  bool _2271;
  float _2274;
  float _2281;
  float _2282;
  float _2283;
  float _2286;
  float _2287;
  float _2288;
  float _2289;
  float _2290;
  float _2291;
  float _2292;
  float _2293;
  float _2296;
  float _2299;
  float _2302;
  float _2305;
  float _2315;
  float _2319;
  float _2325;
  float _2328;
  float _2331;
  float _2333;
  float _2338;
  float _2341;
  float _2348;
  float _2353;
  float _2358;
  float _2372;
  float _2380;
  float _2381;
  float _2382;
  float _2383;
  float _2384;
  float _2385;
  float _2388;
  int _2396;
  float _2403;
  int _2405;
  uint2 _2409;
  int _2416;
  float _2426;
  float _2427;
  float _2428;
  float _2430;
  float _2431;
  float _2432;
  float _2433;
  int _2435;
  int _2436;
  int _2438;
  int _2439;
  float _2440;
  float _2441;
  float _2442;
  float _2448;
  float _2449;
  float _2450;
  float _2451;
  float _2452;
  bool _2453;
  float _2457;
  float _2473;
  float _2474;
  float _2479;
  float _2483;
  float _2484;
  float _2485;
  float _2487;
  float _2488;
  float _2489;
  float _2490;
  float _2491;
  float _2493;
  float _2495;
  float _2500;
  float _2501;
  float _2503;
  float _2518;
  float _2544;
  float _2545;
  float _2546;
  float _2547;
  float _2552;
  float _2553;
  float _2554;
  float _2555;
  float _2557;
  float _2561;
  float _2562;
  float _2563;
  float _2565;
  float _2566;
  float _2567;
  float _2568;
  float _2578;
  float _2581;
  float _2589;
  bool _2592;
  bool _2593;
  bool _2594;
  bool _2595;
  float _2611;
  float _2620;
  float _2621;
  float _2622;
  float _2624;
  float _2625;
  float _2626;
  float _2627;
  float _2628;
  float _2629;
  float _2633;
  float _2634;
  float _2636;
  float _2648;
  float _2655;
  float4 _2684;
  float _2693;
  float _2695;
  float _2697;
  float _2698;
  float _2720;
  float _2743;
  float _2744;
  float _2745;
  float _2760;
  float _2761;
  float4 _2763;
  float4 _2768;
  float _2774;
  float _2778;
  float _2779;
  float _2780;
  float _2781;
  bool _2795;
  int _2820;
  int _2821;
  float _2823;
  float _2824;
  float _2825;
  int _2830;
  int _2839;
  float _2842;
  float _2848;
  float _2850;
  float _2854;
  bool _2855;
  float _2856;
  float _2864;
  float _2865;
  float _2866;
  float _2868;
  bool _2869;
  int _2871;
  int _2873;
  int _2874;
  uint _2896;
  int _2897;
  int _2899;
  float _2911;
  float _2914;
  float _2919;
  float _2920;
  float _2932;
  float _2933;
  float4 _2935;
  float4 _2940;
  float _2977;
  int _3004;
  int _3005;
  uint _3012;
  float _3045;
  float _3046;
  float _3047;
  float _3048;
  float _3061;
  float _3062;
  float _3063;
  float _3064;
  float _3067;
  float _3076;
  float _3078;
  uint4 _3079;
  float _3086;
  float _3089;
  float _3093;
  float _3096;
  float _3100;
  float _3104;
  float _3105;
  float _3106;
  float _3122;
  float _3123;
  float _3124;
  bool _3127;
  float _3143;
  float _3144;
  float _3145;
  float _3147;
  float _3153;
  float _3154;
  float _3155;
  float _3163;
  float _3170;
  float _3193;
  float _3194;
  float _3195;
  float _3197;
  uint _3233;
  float _3234;
  float _3245;
  float _3246;
  float _3251;
  float _3267;
  float _3268;
  float _3278;
  float _3281;
  float _3288;
  float _3291;
  float _3294;
  float _3295;
  float _3297;
  float _3300;
  float _3301;
  float _3302;
  float _3303;
  float _3312;
  float _3316;
  float _3320;
  float _3322;
  float _3323;
  float _3324;
  float _3325;
  float _3330;
  float _3334;
  float _3335;
  float _3336;
  float _3341;
  float _3354;
  float _3356;
  float _3358;
  float _3360;
  float _3362;
  float _3364;
  float _3368;
  float _3371;
  float _3377;
  float _3379;
  float _3380;
  float _3381;
  float _3382;
  float _3384;
  float _3385;
  float _3386;
  float _3387;
  float _3389;
  float _3390;
  float _3391;
  float _3392;
  float _3394;
  float _3395;
  float _3396;
  float _3397;
  float _3409;
  float _3413;
  float _3417;
  float _3418;
  float _3419;
  float _3435;
  float _3436;
  float _3437;
  float _3438;
  float _3442;
  float _3443;
  float _3455;
  float _3456;
  float _3462;
  float _3463;
  float _3472;
  float _3474;
  float _3476;
  float _3477;
  float _3484;
  float _3491;
  float _3500;
  uint _3508;
  float _3512;
  float _3514;
  float _3516;
  float _3521;
  bool _3527;
  int _3528;
  float _3540;
  bool _3554;
  float _3556;
  float _3557;
  float _3558;
  float _3565;
  float _3577;
  float _3578;
  float _3584;
  float _3599;
  float _3605;
  float _3617;
  float _3618;
  float _3631;
  bool _3639;
  float _3644;
  float _3645;
  float _3646;
  float _3647;
  float _3648;
  int _3649;
  float _3670;
  float _3671;
  float _3672;
  float _3684;
  float _3685;
  float _3686;
  float _3689;
  float _3690;
  float _3701;
  bool _3717;
  float _3736;
  float4 _3746;
  float4 _3754;
  float4 _3761;
  float _3762;
  float _3763;
  float _3764;
  float _3765;
  float _3779;
  float _3780;
  float _3781;
  float4 _3789;
  float _3790;
  float _3791;
  float _3792;
  int _3799;
  int _3800;
  int _3801;
  int _3814;
  float _3821;
  float _3822;
  float _3823;
  float _3828;
  float _3829;
  float _3830;
  float _3837;
  float _3841;
  float _3870;
  float2 _3888;
  float4 _3918;
  float _3922;
  float4 _3933;
  uint4 _3940;
  float _3946;
  float _3949;
  float _3953;
  float _3957;
  float _3958;
  float _3959;
  float4 _3979;
  float _3985;
  float _3986;
  float _3987;
  float _3988;
  float _3990;
  float _3998;
  float _3999;
  float _4000;
  float _4001;
  float _4003;
  float _4030;
  float _4118;
  float _4131;
  float _4132;
  float _4133;
  float _4134;
  float _4135;
  float _4136;
  int __loop_jump_target = -1;
  _61 = (uint)(SV_Position.x);
  _62 = (uint)(SV_Position.y);
  _64 = __3__36__0__0__g_depthTranslucent.Load(int3(_61, _62, 0));  // [sem: _3__36__0__0__g_depthTranslucent_load]
  _67 = (TEXCOORD.x * 2.0f) + -1.0f;
  _69 = 1.0f - (TEXCOORD.y * 2.0f);
  _70 = max(1e-07f, _64.x);  // [sem: _3__36__0__0__g_depthTranslucent_load_derived]
  _72 = _invViewProjRelative[0].x;
  _73 = _invViewProjRelative[1].x;
  _74 = _invViewProjRelative[2].x;
  _75 = _invViewProjRelative[3].x;
  _77 = _invViewProjRelative[0].y;
  _78 = _invViewProjRelative[1].y;
  _79 = _invViewProjRelative[2].y;
  _80 = _invViewProjRelative[3].y;
  _82 = _invViewProjRelative[0].z;
  _83 = _invViewProjRelative[1].z;
  _84 = _invViewProjRelative[2].z;
  _85 = _invViewProjRelative[3].z;
  _87 = _invViewProjRelative[0].w;
  _88 = _invViewProjRelative[1].w;
  _89 = _invViewProjRelative[2].w;
  _90 = _invViewProjRelative[3].w;
  _106 = mad(_85, _70, mad(_80, _69, (_75 * _67))) + _90;
  _107 = (mad(_82, _70, mad(_77, _69, (_72 * _67))) + _87) / _106;
  _108 = (mad(_83, _70, mad(_78, _69, (_73 * _67))) + _88) / _106;
  _109 = (mad(_84, _70, mad(_79, _69, (_74 * _67))) + _89) / _106;
  _111 = _viewPos.x;
  _112 = _viewPos.y;
  _113 = _viewPos.z;
  _114 = _111 + _107;
  _115 = _112 + _108;
  _116 = _113 + _109;
  _118 = __3__36__0__0__g_character.Load(int3(_61, _62, 0));  // [sem: _3__36__0__0__g_character_load]
  _124 = __3__36__0__0__g_stencilTranslucent.Load(int3(_61, _62, 0));  // [sem: _3__36__0__0__g_stencilTranslucent_load]
  _126 = _124.x & 127;  // [sem: _3__36__0__0__g_stencilTranslucent_load_derived]
  if (_126 == 61) {
    // [sem: _3__36__0__0__g_sceneColor_sampleLod]
    _131 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticPointMirror, float2(TEXCOORD.x, TEXCOORD.y), 0.0f);
    _4112 = _131.x;
    _4113 = _131.y;
    _4114 = _131.z;
    _4115 = _131.w;  // [sem: _3__36__0__0__g_sceneColor_sampleLod_derived]
  } else {
    _138 = __3__36__0__0__g_baseColor.Load(int3(_61, _62, 0));  // [sem: _3__36__0__0__g_baseColor_load]
    _141 = __3__36__0__0__g_normal.Load(int3(_61, _62, 0));  // [sem: _3__36__0__0__g_normal_load]
    _147 = (float)((uint)((uint)(_138.w & 255)));  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _148 = _147 * 0.003921569f;
    _152 = (((int)((uint)((_141.w * 3.0f) + 0.5f))) == 1);  // [sem: _3__36__0__0__g_normal_load_derived]
    _162 = (saturate(_141.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _163 = (saturate(_141.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _164 = (saturate(_141.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _166 = rsqrt(dot(float3(_162, _163, _164), float3(_162, _163, _164)));  // [sem: invLength]
    _167 = _166 * _162;
    _168 = _166 * _163;
    _169 = _164 * _166;
    bool __defer_136_236 = false;
    if ((_124.x & 126) == 24) {
      _231 = rsqrt(dot(float3(_167, _168, _169), float3(_167, _168, _169)));  // [sem: invLength]
      _232 = _231 * _167;
      _233 = _231 * _168;
      _234 = _231 * _169;
      if (!(_126 == 24)) {
        _237 = _232;
        _238 = _233;
        _239 = _234;
        _240 = _148;
        __defer_136_236 = true;
      } else {
        _244 = _232;
        _245 = _233;
        _246 = _234;
        _247 = _148;
        _248 = 1.0f;
      }
    } else {
      _182 = (((float)((uint)((uint)(((uint)((uint)(_138.w)) >> 8) & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _183 = (_147 * 0.007843138f) + -1.0f;
      _186 = (_182 + _183) * 0.5f;
      _187 = (_182 - _183) * 0.5f;
      _191 = (1.0f - abs(_186)) - abs(_187);
      _193 = rsqrt(dot(float3(_186, _187, _191), float3(_186, _187, _191)));  // [sem: invLength]
      _194 = _193 * _186;
      _195 = _193 * _187;
      _196 = _193 * _191;
      _198 = select((_169 >= 0.0f), 1.0f, -1.0f);
      _201 = -0.0f - (1.0f / (_198 + _169));
      _203 = (_167 * _168) * _201;
      _215 = mad(_196, _167, mad(_195, _203, (((((_167 * _167) * _198) * _201) + 1.0f) * _194)));
      _219 = mad(_196, _168, mad(_195, (((_168 * _168) * _201) + _198), ((_194 * _198) * _203)));
      _223 = mad(_196, _169, mad(_195, (-0.0f - _168), (-0.0f - ((_198 * _167) * _194))));
      _225 = rsqrt(dot(float3(_215, _219, _223), float3(_215, _219, _223)));  // [sem: invLength]
      _237 = (_225 * _215);
      _238 = (_225 * _219);
      _239 = (_225 * _223);
      _240 = (((float)((uint)((uint)(_138.z & 255)))) * 0.003921569f);
      __defer_136_236 = true;
    }
    if (__defer_136_236) {
      _244 = _237;
      _245 = _238;
      _246 = _239;
      _247 = _240;
      _248 = select((_126 == 25), 0.6f, 0.0f);
    }
    _250 = (_126 == 29);
    _251 = or(_250, _152);
    _252 = select(_251, 1.0f, 0.0f);
    bool __defer_243_261 = false;
    if (_152) {
      if (_250) {
        _262 = select(((((int)((uint)(_247 * 255.0f))) & 128) != 0), 1.0f, 0.0f);
        __defer_243_261 = true;
      } else {
        _265 = 0.0f;
        _266 = false;
      }
    } else {
      if (_250) {
        _262 = 0.0f;
        __defer_243_261 = true;
      } else {
        _265 = 0.0f;
        _266 = false;
      }
    }
    if (__defer_243_261) {
      _265 = _262;
      _266 = (_245 < 0.0f);
    }
    _275 = sqrt(((_108 * _108) + (_107 * _107)) + (_109 * _109));
    _276 = max(1e-05f, _275);
    _277 = (-0.0f - _107) / _276;
    _278 = (-0.0f - _108) / _276;
    _279 = (-0.0f - _109) / _276;
    _280 = dot(float3(_244, _245, _246), float3(_277, _278, _279));
    if (_250) {
      _282 = select(_266, 1.33f, 1.0f);
      _283 = select(_266, 1.0f, 1.33f);
      _285 = saturate(saturate(_280));  // [sem: expr_sat]
      _286 = _282 / _283;
      _290 = (_286 * _286) * (1.0f - (_285 * _285));
      if (!(_290 >= 1.0f)) {
        _294 = sqrt(1.0f - _290);
        _295 = _285 * _282;
        _296 = _294 * _283;
        _299 = (_295 - _296) / (_296 + _295);
        _300 = _285 * _283;
        _301 = _294 * _282;
        _304 = (_300 - _301) / (_301 + _300);
        _310 = (((_304 * _304) + (_299 * _299)) * 0.5f);
      } else {
        _310 = 1.0f;
      }
      _311 = 1.0f - _310;
      if (_266) {
        _320 = _311;
        _321 = max(((5.0f - (saturate(_275 * 0.015625f) * 4.0f)) * _310), 1.0f);
      } else {
        _320 = _311;
        _321 = 1.0f;
      }
    } else {
      _320 = 1.0f;
      _321 = 1.0f;
    }
    _324 = (int)(floor(TEXCOORD.x));
    _325 = (int)(floor(TEXCOORD.y));
    _330 = abs(TEXCOORD.x - ((float)((int)(_324))));
    _331 = abs(TEXCOORD.y - ((float)((int)(_325))));
    _341 = _bufferSizeAndInvSize.x;
    _342 = _bufferSizeAndInvSize.y;
    _352 = ((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(((int)(_341 * select(((_324 & 1) == 0), _330, (1.0f - _330)))), ((int)(select(((_325 & 1) == 0), _331, (1.0f - _331)) * _342)), 0)))).x) & 16777215)))) * 5.960465e-08f;
    _353 = max(1e-07f, _352);
    _355 = _invViewProjRelative[0].x;
    _356 = _invViewProjRelative[1].x;
    _357 = _invViewProjRelative[2].x;
    _358 = _invViewProjRelative[3].x;
    _360 = _invViewProjRelative[0].y;
    _361 = _invViewProjRelative[1].y;
    _362 = _invViewProjRelative[2].y;
    _363 = _invViewProjRelative[3].y;
    _365 = _invViewProjRelative[0].z;
    _366 = _invViewProjRelative[1].z;
    _367 = _invViewProjRelative[2].z;
    _368 = _invViewProjRelative[3].z;
    _370 = _invViewProjRelative[0].w;
    _371 = _invViewProjRelative[1].w;
    _372 = _invViewProjRelative[2].w;
    _373 = _invViewProjRelative[3].w;
    _375 = mad(_360, _69, (_355 * _67));
    _379 = mad(_361, _69, (_356 * _67));
    _383 = mad(_362, _69, (_357 * _67));
    _387 = mad(_363, _69, (_358 * _67));
    _389 = mad(_368, _353, _387) + _373;
    _390 = (mad(_365, _353, _375) + _370) / _389;
    _391 = (mad(_366, _353, _379) + _371) / _389;
    _392 = (mad(_367, _353, _383) + _372) / _389;
    _394 = _nearFarProj.x;
    _395 = _394 / _70;
    _396 = _107 - _390;
    _397 = _108 - _391;
    _398 = _109 - _392;
    _404 = sqrt(((_397 * _397) + (_396 * _396)) + (_398 * _398));
    _405 = -0.0f - _277;
    _406 = -0.0f - _278;
    _407 = -0.0f - _279;
    _408 = dot(float3(_405, _406, _407), float3(_244, _245, _246));
    if (_408 < 0.0f) {
      _417 = _244;
      _418 = _245;
      _419 = _246;
      _420 = (-0.0f - _408);
      _421 = 1.0f;
      _422 = 1.33f;
    } else {
      _417 = (-0.0f - _244);
      _418 = (-0.0f - _245);
      _419 = (-0.0f - _246);
      _420 = _408;
      _421 = 1.33f;
      _422 = 1.0f;
    }
    _423 = _421 / _422;
    _428 = 1.0f - ((_423 * _423) * (1.0f - (_420 * _420)));
    if (!(_428 < 0.0f)) {
      _436 = (_423 * _420) - sqrt(_428);
      _444 = ((_436 * _417) + (_423 * _405));
      _445 = ((_436 * _418) + (_423 * _406));
      _446 = ((_436 * _419) + (_423 * _407));
    } else {
      _444 = 0.0f;
      _445 = 0.0f;
      _446 = 0.0f;
    }
    _453 = max(0.001f, sqrt(((_445 * _445) + (_444 * _444)) + (_446 * _446)));
    if (_252 < 0.5f) {
      _461 = ((_404 - _247) * _252) + _247;
      _465 = ((_444 / _453) * _461) + _107;
      _466 = ((_445 / _453) * _461) + _108;
      _467 = ((_446 / _453) * _461) + _109;
      _469 = _viewProjRelative[0].x;
      _470 = _viewProjRelative[1].x;
      _471 = _viewProjRelative[3].x;
      _473 = _viewProjRelative[0].y;
      _474 = _viewProjRelative[1].y;
      _475 = _viewProjRelative[3].y;
      _477 = _viewProjRelative[0].z;
      _478 = _viewProjRelative[1].z;
      _479 = _viewProjRelative[3].z;
      _481 = _viewProjRelative[0].w;
      _482 = _viewProjRelative[1].w;
      _483 = _viewProjRelative[3].w;
      _495 = mad(_479, _467, mad(_475, _466, (_471 * _465))) + _483;
      _537 = ((((mad(_477, _467, mad(_473, _466, (_469 * _465))) + _481) / _495) * 0.5f) + 0.5f);
      _538 = (0.5f - (((mad(_478, _467, mad(_474, _466, (_470 * _465))) + _482) / _495) * 0.5f));
    } else {
      _504 = select((_169 >= 0.0f), 1.0f, -1.0f);
      _507 = -0.0f - (1.0f / (_504 + _169));
      _509 = (_167 * _168) * _507;
      _531 = saturate(_404 * 5.0f) * (0.33000004f / (_395 + 1.0f));  // [sem: expr_sat]
      _537 = ((_531 * min(max(dot(float3(_244, _245, _246), float3(((((_167 * _167) * _504) * _507) + 1.0f), (_509 * _504), (-0.0f - (_504 * _167)))), -0.2f), 0.2f)) + TEXCOORD.x);
      _538 = ((_531 * min(max(dot(float3(_244, _245, _246), float3(_509, (((_168 * _168) * _507) + _504), (-0.0f - _168))), -0.2f), 0.2f)) + TEXCOORD.y);
    }
    _543 = abs(_280) + 0.001f;
    _547 = _107 - ((_277 * _247) / _543);
    _548 = _108 - ((_278 * _247) / _543);
    _549 = _109 - ((_279 * _247) / _543);
    _552 = (int)(floor(_537));
    _553 = (int)(floor(_538));
    _558 = abs(_537 - ((float)((int)(_552))));
    _559 = abs(_538 - ((float)((int)(_553))));
    // [sem: _3__36__0__0__g_depthOpaque_load]
    _572 = __3__36__0__0__g_depthOpaque.Load(int3(((int)(select(((_552 & 1) == 0), _558, (1.0f - _558)) * _341)), ((int)(select(((_553 & 1) == 0), _559, (1.0f - _559)) * _342)), 0));
    _579 = (_126 == 24);
    [branch]
    if (_579) {
      // [sem: _3__36__0__0__g_waterNormalDepth_load]
      _588 = __3__36__0__0__g_waterNormalDepth.Load(int3(((int)((_537 * _341) + 0.5f)), ((int)((_538 * _342) + 0.5f)), 0));
      _596 = select(and((_588.x != 0), (_588.y != 0)), _588.y, _572.x);
      _597 = _588.x;  // [sem: _3__36__0__0__g_waterNormalDepth_load_derived]
      _598 = _588.y;  // [sem: _3__36__0__0__g_waterNormalDepth_load_derived]
    } else {
      _596 = _572.x;
      _597 = 0;  // [sem: _3__36__0__0__g_waterNormalDepth_load_derived]
      _598 = 0;  // [sem: _3__36__0__0__g_waterNormalDepth_load_derived]
    }
    _601 = ((float)((uint)((uint)(_596 & 16777215)))) * 5.960465e-08f;
    _603 = (_537 * 2.0f) + -1.0f;
    _605 = 1.0f - (_538 * 2.0f);
    _606 = max(1e-07f, _601);
    _622 = mad(_368, _606, mad(_363, _605, (_603 * _358))) + _373;
    if (!(!(_601 >= _64.x))) {
      _629 = TEXCOORD.x;
      _630 = TEXCOORD.y;
      _631 = _352;
      _632 = _390;
      _633 = _391;
      _634 = _392;
    } else {
      _629 = _537;
      _630 = _538;
      _631 = _601;
      _632 = ((mad(_365, _606, mad(_360, _605, (_603 * _355))) + _370) / _622);
      _633 = ((mad(_366, _606, mad(_361, _605, (_603 * _356))) + _371) / _622);
      _634 = ((mad(_367, _606, mad(_362, _605, (_603 * _357))) + _372) / _622);
    }
    _645 = __3__36__0__0__g_extinction.Load(int3(_61, _62, 0));  // [sem: _3__36__0__0__g_extinction_load]
    _650 = _645.w * 10.0f;  // [sem: _3__36__0__0__g_extinction_load_derived]
    _663 = _650 / (((max(0.001f, _645.x) + -1.0f) * _248) + 1.0f);
    _664 = _650 / (((max(0.001f, _645.y) + -1.0f) * _248) + 1.0f);
    _665 = _650 / (((max(0.001f, _645.z) + -1.0f) * _248) + 1.0f);
    _666 = _663 * _645.x;
    _667 = _664 * _645.y;
    _668 = _665 * _645.z;
    _681 = ((_664 * 0.33951f) + (_663 * 0.61312f)) + (_665 * 0.04737f);
    _682 = ((_664 * 0.91636f) + (_663 * 0.0702f)) + (_665 * 0.01345f);
    _683 = ((_664 * 0.10958f) + (_663 * 0.02062f)) + (_665 * 0.8698f);
    _696 = ((_667 * 0.33951f) + (_666 * 0.61312f)) + (_668 * 0.04737f);
    _697 = ((_667 * 0.91636f) + (_666 * 0.0702f)) + (_668 * 0.01345f);
    _698 = ((_667 * 0.10958f) + (_666 * 0.02062f)) + (_668 * 0.8698f);
    _700 = _viewPos.x;
    _701 = _viewPos.y;
    _702 = -0.0f - _701;
    _703 = _viewPos.z;
    _704 = _114 - _700;
    _705 = _115 - _701;
    _706 = _116 - _703;
    _708 = _dynmaicShadowSizeAndInvSize.y;
    _709 = _dynmaicShadowSizeAndInvSize.z;
    _710 = _dynmaicShadowSizeAndInvSize.w;
    _712 = _dynamicShadowProjRelativeTexScale[1][0].x;
    _713 = _dynamicShadowProjRelativeTexScale[1][1].x;
    _714 = _dynamicShadowProjRelativeTexScale[1][2].x;
    _716 = _dynamicShadowProjRelativeTexScale[1][0].y;
    _717 = _dynamicShadowProjRelativeTexScale[1][1].y;
    _718 = _dynamicShadowProjRelativeTexScale[1][2].y;
    _720 = _dynamicShadowProjRelativeTexScale[1][0].z;
    _721 = _dynamicShadowProjRelativeTexScale[1][1].z;
    _722 = _dynamicShadowProjRelativeTexScale[1][2].z;
    _724 = _dynamicShadowProjRelativeTexScale[1][0].w;
    _725 = _dynamicShadowProjRelativeTexScale[1][1].w;
    _726 = _dynamicShadowProjRelativeTexScale[1][2].w;
    _738 = mad(_722, _706, mad(_718, _705, (_714 * _704))) + _726;
    _740 = _frameNumber.x;
    _741 = (float)((uint)((uint)(_62)));
    _743 = (float)((uint)((uint)(_61)));
    _753 = (uint)((uint)((((int)((uint)((uint)((uint)(_740)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_740)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_740)) >> 5) + (int)(-939442524)))) + (uint)((uint)((_341 * _741) + _743));
    _761 = (uint)((uint)((((int)((uint)((uint)((uint)(_753)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_753)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_753)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_740));
    _769 = (uint)((uint)((((int)((uint)((uint)((uint)(_761)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_761)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_761)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_753));
    _777 = (uint)((uint)((((int)((uint)((uint)((uint)(_769)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_769)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_769)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_761));
    _785 = (uint)((uint)((((int)((uint)((uint)((uint)(_777)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_777)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_777)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_769));
    _793 = (uint)((uint)((((int)((uint)((uint)((uint)(_785)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_785)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_785)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_777));
    _801 = (uint)((uint)((((int)((uint)((uint)((uint)(_793)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_793)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_793)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_785));
    _809 = (uint)((uint)((((int)((uint)((uint)((uint)(_801)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_801)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_801)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_793));
    _817 = (uint)((uint)((((int)((uint)((uint)((uint)(_809)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_809)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_809)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_801));
    _825 = (uint)((uint)((((int)((uint)((uint)((uint)(_817)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_817)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_817)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_809));
    _833 = (uint)((uint)((((int)((uint)((uint)((uint)(_825)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_825)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_825)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_817));
    _841 = (uint)((uint)((((int)((uint)((uint)((uint)(_833)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_833)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_833)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_825));
    _849 = (uint)((uint)((((int)((uint)((uint)((uint)(_841)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_841)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_841)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_833));
    _857 = (uint)((uint)((((int)((uint)((uint)((uint)(_849)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_849)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_849)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_841));
    _865 = (uint)((uint)((((int)((uint)((uint)((uint)(_857)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_857)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_857)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_849));
    _873 = (uint)((uint)((((int)((uint)((uint)((uint)(_865)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_865)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_865)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_857));
    _875 = ((_865 & 16777215) == 0);
    if (_875) {
      _886 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_873)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_873)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_873)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_865))));
    } else {
      _886 = _865;
    }
    _901 = (mad(_720, _706, mad(_716, _705, (_712 * _704))) + _724) + (((_709 * 9.834767e-08f) * ((float)((uint)((uint)(((int)((uint)((uint)(_886)) * (uint)(48271))) & 16777215))))) - (_709 * 0.82500005f));
    _902 = (mad(_721, _706, mad(_717, _705, (_713 * _704))) + _725) + (((_710 * 9.834767e-08f) * ((float)((uint)((uint)(((int)((uint)((uint)(_886)) * (uint)(-1964877855))) & 16777215))))) - (_710 * 0.82500005f));
    _903 = 4.0f / _708;
    _904 = 1.0f - _903;
    if (!or(or((!(_901 >= _903)), (!(_901 <= _904))), (!(_902 <= _904)))) {
      _915 = and((_738 >= -1.0f), and((_738 <= 1.0f), (_902 >= _903)));
      _922 = select(_915, _901, 0.0f);
      _923 = select(_915, _902, 0.0f);
      _924 = select(_915, _738, 0.0f);
      _925 = select(_915, 2e-05f, 0.0f);
      _926 = ((int)(uint)(_915));
    } else {
      _922 = 0.0f;
      _923 = 0.0f;
      _924 = 0.0f;
      _925 = 0.0f;
      _926 = 0;
    }
    _928 = _dynamicShadowProjRelativeTexScale[0][0].x;
    _929 = _dynamicShadowProjRelativeTexScale[0][1].x;
    _930 = _dynamicShadowProjRelativeTexScale[0][2].x;
    _932 = _dynamicShadowProjRelativeTexScale[0][0].y;
    _933 = _dynamicShadowProjRelativeTexScale[0][1].y;
    _934 = _dynamicShadowProjRelativeTexScale[0][2].y;
    _936 = _dynamicShadowProjRelativeTexScale[0][0].z;
    _937 = _dynamicShadowProjRelativeTexScale[0][1].z;
    _938 = _dynamicShadowProjRelativeTexScale[0][2].z;
    _940 = _dynamicShadowProjRelativeTexScale[0][0].w;
    _941 = _dynamicShadowProjRelativeTexScale[0][1].w;
    _942 = _dynamicShadowProjRelativeTexScale[0][2].w;
    _954 = mad(_938, _706, mad(_934, _705, (_930 * _704))) + _942;
    if (_875) {
      _965 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_873)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_873)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_873)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_865))));
    } else {
      _965 = _865;
    }
    _980 = (mad(_936, _706, mad(_932, _705, (_928 * _704))) + _940) + (((_709 * 1.9669534e-07f) * ((float)((uint)((uint)(((int)((uint)((uint)(_965)) * (uint)(48271))) & 16777215))))) - (_709 * 1.6500001f));
    _981 = (mad(_937, _706, mad(_933, _705, (_929 * _704))) + _941) + (((_710 * 1.9669534e-07f) * ((float)((uint)((uint)(((int)((uint)((uint)(_965)) * (uint)(-1964877855))) & 16777215))))) - (_710 * 1.6500001f));
    if (!or(or((!(_980 >= _903)), (!(_980 <= _904))), (!(_981 <= _904)))) {
      _992 = and((_954 >= -1.0f), and((_954 <= 1.0f), (_981 >= _903)));
      _1001 = select(_992, _980, _922);
      _1002 = select(_992, _981, _923);
      _1003 = select(_992, _954, _924);
      _1004 = select(_992, 5e-06f, _925);
      _1005 = select(_992, 1, _926);
      _1006 = select(_992, 1, _926);
      _1007 = select(_992, 0, _926);
    } else {
      _1001 = _922;
      _1002 = _923;
      _1003 = _924;
      _1004 = _925;
      _1005 = _926;
      _1006 = _926;
      _1007 = _926;
    }
    _1008 = (_1006 == 0);
    [branch]
    if (_1008) {
      _1011 = _shadowSizeAndInvSize.y;
      _1012 = _shadowSizeAndInvSize.z;
      _1013 = _shadowSizeAndInvSize.w;
      _1015 = _staticShadowPosition[1].x;
      _1016 = _staticShadowPosition[1].y;
      _1017 = _staticShadowPosition[1].z;
      _1018 = _114 - _1015;
      _1019 = _115 - _1016;
      _1020 = _116 - _1017;
      _1022 = _shadowProjRelativeTexScale[1][0].x;
      _1023 = _shadowProjRelativeTexScale[1][1].x;
      _1024 = _shadowProjRelativeTexScale[1][2].x;
      _1026 = _shadowProjRelativeTexScale[1][0].y;
      _1027 = _shadowProjRelativeTexScale[1][1].y;
      _1028 = _shadowProjRelativeTexScale[1][2].y;
      _1030 = _shadowProjRelativeTexScale[1][0].z;
      _1031 = _shadowProjRelativeTexScale[1][1].z;
      _1032 = _shadowProjRelativeTexScale[1][2].z;
      _1034 = _shadowProjRelativeTexScale[1][0].w;
      _1035 = _shadowProjRelativeTexScale[1][1].w;
      _1036 = _shadowProjRelativeTexScale[1][2].w;
      _1048 = mad(_1032, _1020, mad(_1028, _1019, (_1024 * _1018))) + _1036;
      if (_875) {
        _1059 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_873)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_873)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_873)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_865))));
      } else {
        _1059 = _865;
      }
      _1060 = _1012 * 2.0f;
      _1061 = _1013 * 2.0f;
      _1068 = _1012 * 2.3841858e-07f;
      _1070 = _1013 * 2.3841858e-07f;
      _1074 = (mad(_1030, _1020, mad(_1026, _1019, (_1022 * _1018))) + _1034) + ((((float)((uint)((uint)(((int)((uint)((uint)(_1059)) * (uint)(48271))) & 16777215)))) * _1068) - _1060);
      _1075 = (mad(_1031, _1020, mad(_1027, _1019, (_1023 * _1018))) + _1035) + ((((float)((uint)((uint)(((int)((uint)((uint)(_1059)) * (uint)(-1964877855))) & 16777215)))) * _1070) - _1061);
      _1076 = 2.0f / _1011;
      _1077 = 1.0f - _1076;
      if (!or(or((!(_1074 >= _1076)), (!(_1074 <= _1077))), (!(_1075 <= _1077)))) {
        _1088 = and((_1048 >= 0.0001f), and((_1048 <= 1.0f), (_1075 >= _1076)));
        _1096 = select(_1088, _1074, _1001);
        _1097 = select(_1088, _1075, _1002);
        _1098 = select(_1088, _1048, _1003);
        _1099 = select(_1088, 0.0002f, _1004);
        _1100 = select(_1088, 1, _1005);
        _1101 = select(_1088, 1, _1007);
      } else {
        _1096 = _1001;
        _1097 = _1002;
        _1098 = _1003;
        _1099 = _1004;
        _1100 = _1005;
        _1101 = _1007;
      }
      _1103 = _staticShadowPosition[0].x;
      _1104 = _staticShadowPosition[0].y;
      _1105 = _staticShadowPosition[0].z;
      _1106 = _114 - _1103;
      _1107 = _115 - _1104;
      _1108 = _116 - _1105;
      _1110 = _shadowProjRelativeTexScale[0][0].x;
      _1111 = _shadowProjRelativeTexScale[0][1].x;
      _1112 = _shadowProjRelativeTexScale[0][2].x;
      _1114 = _shadowProjRelativeTexScale[0][0].y;
      _1115 = _shadowProjRelativeTexScale[0][1].y;
      _1116 = _shadowProjRelativeTexScale[0][2].y;
      _1118 = _shadowProjRelativeTexScale[0][0].z;
      _1119 = _shadowProjRelativeTexScale[0][1].z;
      _1120 = _shadowProjRelativeTexScale[0][2].z;
      _1122 = _shadowProjRelativeTexScale[0][0].w;
      _1123 = _shadowProjRelativeTexScale[0][1].w;
      _1124 = _shadowProjRelativeTexScale[0][2].w;
      _1136 = mad(_1120, _1108, mad(_1116, _1107, (_1112 * _1106))) + _1124;
      if (_875) {
        _1147 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_873)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_873)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_873)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_865))));
      } else {
        _1147 = _865;
      }
      _1158 = (mad(_1118, _1108, mad(_1114, _1107, (_1110 * _1106))) + _1122) + ((((float)((uint)((uint)(((int)((uint)((uint)(_1147)) * (uint)(48271))) & 16777215)))) * _1068) - _1060);
      _1159 = (mad(_1119, _1108, mad(_1115, _1107, (_1111 * _1106))) + _1123) + ((((float)((uint)((uint)(((int)((uint)((uint)(_1147)) * (uint)(-1964877855))) & 16777215)))) * _1070) - _1061);
      if (!or(or((!(_1158 >= _1076)), (!(_1158 <= _1077))), (!(_1159 <= _1077)))) {
        _1170 = and((_1136 >= 0.0001f), and((_1136 <= 1.0f), (_1159 >= _1076)));
        _1178 = select(_1170, _1158, _1096);
        _1179 = select(_1170, _1159, _1097);
        _1180 = select(_1170, _1136, _1098);
        _1181 = select(_1170, 0.0002f, _1099);
        _1182 = select(_1170, 1, _1100);
        _1183 = select(_1170, 0, _1101);
      } else {
        _1178 = _1096;
        _1179 = _1097;
        _1180 = _1098;
        _1181 = _1099;
        _1182 = _1100;
        _1183 = _1101;
      }
    } else {
      _1178 = _1001;
      _1179 = _1002;
      _1180 = _1003;
      _1181 = _1004;
      _1182 = _1005;
      _1183 = _1007;
    }
    [branch]
    if (!(_1182 == 0)) {
      _1186 = _1180 - _1181;
      _1187 = (float)((uint)((uint)(_1183)));
      if (_1008) {
        // [sem: expr_sat]
        _1202 = saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1178, _1179, _1187), _1186)).x));
      } else {
        // [sem: expr_sat]
        _1202 = saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1178, _1179, _1187), _1186)).x));
      }
    } else {
      _1202 = 1.0f;  // [sem: expr_sat]
    }
    _1204 = _terrainShadowProjRelativeTexScale[0].x;
    _1205 = _terrainShadowProjRelativeTexScale[1].x;
    _1206 = _terrainShadowProjRelativeTexScale[2].x;
    _1208 = _terrainShadowProjRelativeTexScale[0].y;
    _1209 = _terrainShadowProjRelativeTexScale[1].y;
    _1210 = _terrainShadowProjRelativeTexScale[2].y;
    _1212 = _terrainShadowProjRelativeTexScale[0].z;
    _1213 = _terrainShadowProjRelativeTexScale[1].z;
    _1214 = _terrainShadowProjRelativeTexScale[2].z;
    _1216 = _terrainShadowProjRelativeTexScale[0].w;
    _1217 = _terrainShadowProjRelativeTexScale[1].w;
    _1218 = _terrainShadowProjRelativeTexScale[2].w;
    _1222 = mad(_1212, _706, mad(_1208, _705, (_1204 * _704))) + _1216;
    _1226 = mad(_1213, _706, mad(_1209, _705, (_1205 * _704))) + _1217;
    _1230 = mad(_1214, _706, mad(_1210, _705, (_1206 * _704))) + _1218;
    if (saturate(_1222) == _1222) {
      if (and((_1230 >= 0.0001f), and((_1230 <= 1.0f), (saturate(_1226) == _1226)))) {
        _1245 = frac((_1222 * 1024.0f) + -0.5f);
        _1249 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_1222, _1226));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
        _1254 = _1230 + -0.005f;
        _1259 = select((_1249.w > _1254), 1.0f, 0.0f);
        _1261 = select((_1249.x > _1254), 1.0f, 0.0f);
        _1268 = ((select((_1249.z > _1254), 1.0f, 0.0f) - _1259) * _1245) + _1259;
        // [sem: expr_sat]
        _1274 = saturate((((((select((_1249.y > _1254), 1.0f, 0.0f) - _1261) * _1245) + _1261) - _1268) * frac((_1226 * 1024.0f) + -0.5f)) + _1268);
      } else {
        _1274 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _1274 = 1.0f;  // [sem: expr_sat]
    }
    _1277 = _sunDirection.y;
    _1278 = (_1277 > 0.0f);
    bool __branch_chain_1273;
    if (_1278) {
      __branch_chain_1273 = true;
    } else {
      _1281 = _moonDirection.y;
      if (_1277 > _1281) {
        __branch_chain_1273 = true;
      } else {
        __branch_chain_1273 = false;
      }
    }
    if (__branch_chain_1273) {
      _1284 = _sunDirection.x;
      _1285 = _sunDirection.z;
      _1290 = _1284;
      _1291 = _1277;
      _1292 = _1285;
    } else {
      _1287 = _moonDirection.x;
      _1288 = _moonDirection.z;
      _1290 = _1287;
      _1291 = _1281;
      _1292 = _1288;
    }
    bool __defer_1289_1297 = false;
    if (_1278) {
      __defer_1289_1297 = true;
    } else {
      _1295 = _moonDirection.y;
      if (_1277 > _1295) {
        __defer_1289_1297 = true;
      } else {
        _1331 = _precomputedAmbient7.w;
        _1333 = _underwaterLightExtinction;
        if (!(_1333 == 0.0f)) {
          _1337 = _atmosphereSeaBaseline;
          _1338 = _underwaterExtinctionStartDepth;
          _1341 = _underwaterExtinctionEndDepth;
          _1346 = saturate(((_702 - _1338) + _1337) / (_1341 - _1338));  // [sem: expr_sat]
        } else {
          _1346 = 0.0f;  // [sem: expr_sat]
        }
        _1348 = _underwatertExtinctionScale.x;
        _1353 = _exposure0.x;
        _1355 = _inverseExposureBoostMax;
        _1361 = _moonDirection.x;
        _1362 = _moonDirection.z;
        _1363 = _sunDirection.x;
        _1364 = _sunDirection.z;
        _1370 = ((exp2(((-0.0f - ((_1333 * _1346) * _1348)) / min(_1355, max(1.0f, _1353))) * 1.442695f) * _1331) * (0.5f - (dot(float3(_1363, _1277, _1364), float3(_1361, _1295, _1362)) * 0.5f)));
      }
    }
    if (__defer_1289_1297) {
      _1299 = _precomputedAmbient7.y;
      _1301 = _underwaterLightExtinction;
      if (!(_1301 == 0.0f)) {
        _1305 = _atmosphereSeaBaseline;
        _1306 = _underwaterExtinctionStartDepth;
        _1309 = _underwaterExtinctionEndDepth;
        _1314 = saturate(((_702 - _1306) + _1305) / (_1309 - _1306));  // [sem: expr_sat]
      } else {
        _1314 = 0.0f;  // [sem: expr_sat]
      }
      _1316 = _underwatertExtinctionScale.x;
      _1321 = _exposure0.x;
      _1323 = _inverseExposureBoostMax;
      _1370 = (exp2(((-0.0f - ((_1301 * _1314) * _1316)) / min(_1323, max(1.0f, _1321))) * 1.442695f) * _1299);
    }
    _1372 = _earthRadius;
    _1373 = _1372 + _115;
    _1379 = sqrt(((_116 * _116) + (_114 * _114)) + (_1373 * _1373));
    _1384 = dot(float3((_114 / _1379), (_1373 / _1379), (_116 / _1379)), float3(_1290, _1291, _1292));
    _1386 = _atmosphereThickness;
    _1390 = min(max(((_1379 - _1372) / _1386), 16.0f), (_1386 + -16.0f));
    _1398 = max(_1390, 0.0f);
    _1405 = (-0.0f - sqrt((_1398 + (_1372 * 2.0f)) * _1398)) / (_1398 + _1372);
    if (_1384 > _1405) {
      _1428 = ((exp2(log2(saturate((_1384 - _1405) / (1.0f - _1405))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _1428 = ((exp2(log2(saturate((_1405 - _1384) / (_1405 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
    _1433 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_1390 + -16.0f) / (_1386 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _1428), 0.0f);
    _1437 = _rayleighScatteringColor;
    _1450 = _mieAerosolDensity;
    _1451 = _mieAerosolAbsorption;
    _1455 = ((_1433.y * 2e-05f) * _1450) * (_1451 + 1.0f);
    _1457 = _ozoneRatio;
    _1473 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_1437)) >> 16) & 255)))) * 1.9607843e-07f) + (_1457 * 2.0556001e-06f)) * _1433.x) + _1455) * -1.442695f);
    _1474 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_1437)) >> 8) & 255)))) * 1.9607843e-07f) + (_1457 * 4.9788005e-06f)) * _1433.x) + _1455) * -1.442695f);
    _1475 = exp2(((((_1457 * 2.1360002e-07f) + (((float)((uint)((uint)(_1437 & 255)))) * 1.9607843e-07f)) * _1433.x) + _1455) * -1.442695f);
    _1494 = sqrt((_704 * _704) + (_706 * _706));
    _1496 = _cloudAltitude;
    _1501 = _1496 - (max(((_1494 * _1494) + -400000.0f), 0.0f) * 1e-06f);
    _1509 = _cloudThickness;
    _1513 = (_1509 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_1291 > 0.0f))) - (int)((int)(uint)((int)(_1291 < 0.0f)))))) * 0.5f))) + _1501;
    if (_115 < _1501) {
      _1516 = dot(float3(0.0f, 1.0f, 0.0f), float3(_1290, _1291, _1292));
      _1522 = select((abs(_1516) < 1e-08f), 1e+08f, ((_1513 - dot(float3(0.0f, 1.0f, 0.0f), float3(_114, _115, _116))) / _1516));
      _1528 = ((_1522 * _1290) + _114);
      _1529 = _1513;
      _1530 = ((_1522 * _1292) + _116);
    } else {
      _1528 = _114;
      _1529 = _115;
      _1530 = _116;
    }
    _1543 = _cloudScatteringCoefficient;
    _1544 = _distanceScale;
    _1552 = saturate(abs(_1291) * 4.0f);  // [sem: expr_sat]
    _1554 = (_1552 * _1552) * exp2(((_1544 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3((((_1528 - _700) * 5e-05f) + 0.5f), ((_1529 - _1496) / _1509), (((_1530 - _703) * 5e-05f) + 0.5f)), 0.0f)).x)) * (_1543 / _1544));
    _1561 = ((1.0f - _1554) * saturate(((_115 - _1496) - _1509) * 0.1f)) + _1554;
    _1563 = _cubemapViewPosRelative.w;
    _1565 = _1563 * (_1370 * min(_1202, _1274));
    _1567 = (_1565 * (((_1474 * 0.33951f) + (_1473 * 0.61312f)) + (_1475 * 0.04737f))) * _1561;
    _1569 = (_1565 * (((_1474 * 0.91636f) + (_1473 * 0.0702f)) + (_1475 * 0.01345f))) * _1561;
    _1571 = (_1565 * (((_1474 * 0.10958f) + (_1473 * 0.02062f)) + (_1475 * 0.8698f))) * _1561;
    _1573 = 0;
    while(true) {
      _1575 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1573) + (int)(20)))];
      _1576 = _1575.x;
      _1577 = _1575.y;
      _1578 = _1575.z;
      _1579 = _1575.w;
      _1593 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
      _1594 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
      _1595 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
      _1603 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1573) + (int)(36)))];
      _1604 = _1603.x;
      _1605 = _1603.y;
      _1606 = _1603.z;
      _1613 = (int)(floor(((_1593 + _107) * _1579) + _1604));
      _1614 = (int)(floor(((_1594 + _108) * _1579) + _1605));
      _1615 = (int)(floor(((_1595 + _109) * _1579) + _1606));
      if (!and(and(and(((int)_1613 >= (int)((int)(_1576 + -63.0f))), ((int)_1613 < (int)((int)(_1576 + 63.0f)))), and(((int)_1614 >= (int)((int)(_1577 + -31.0f))), ((int)_1614 < (int)((int)(_1577 + 31.0f))))), and(((int)_1615 >= (int)((int)(_1578 + -63.0f))), ((int)_1615 < (int)((int)(_1578 + 63.0f)))))) {
        _1628 = (int)(_1573) + (int)(1);
        if ((uint)_1628 < (uint)8) {
          _1573 = _1628;
          continue;
        } else {
          _1631 = -10000;
        }
      } else {
        _1631 = _1573;
      }
      break;
      break;
    }
    if ((uint)_1631 < (uint)3) {
      _1635 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.x;
      _1636 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.y;
      _1637 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.z;
      _1642 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x;
      _1643 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y;
      _1644 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z;
      _1645 = (_1635 * _107) + _1642;
      _1646 = (_1636 * _108) + _1643;
      _1647 = (_1637 * _109) + _1644;
      _1651 = 1.0f / ((float)((uint)((uint)(1) << (_1631 & 31))));
      _1652 = _1645 * _1651;
      _1653 = _1646 * _1651;
      _1655 = frac(_1647 * _1651);
      _1664 = ((((float)((uint)((uint)((uint)(_1631)) * (uint)(66)))) + 1.0f) + ((select((_1655 < 0.0f), 1.0f, 0.0f) + _1655) * 64.0f)) * 0.003787879f;
      // [sem: _3__36__0__1__g_indirectCacheVoxels_sampleLod]
      _1667 = __3__36__0__1__g_indirectCacheVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1652, _1653, _1664), 0.0f);
      // [sem: _3__36__0__1__g_indirectCacheChromaVoxels_sampleLod]
      _1673 = __3__36__0__1__g_indirectCacheChromaVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1652, _1653, _1664), 0.0f);
      _1689 = (max(0.0f, ((sqrt(((_1667.y * _1667.y) + (_1667.z * _1667.z)) + (_1667.w * _1667.w)) * 1.0233277f) + (_1667.x * 0.88622755f))) * 1.3333309f) - (_1673.y * 0.5f);
      _1692 = _1689 - (_1673.x * 0.5f);
      _1694 = max(0.0f, (_1692 + _1673.x));
      _1695 = max(0.0f, (_1689 + _1673.y));
      _1696 = max(0.0f, _1692);
      [branch]
      if (and((_1673.z == 0.0f), and(and((_1694 == 0.0f), (_1695 == 0.0f)), (_1696 == 0.0f)))) {
        _1706 = min((int)(3), (int)(((int)(_1631) + (int)(1))));
        if ((uint)_1706 < (uint)8) {
          _1710 = _1706;
          while(true) {
            _1712 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_1710)) + (uint)(20)))];
            _1713 = _1712.x;
            _1714 = _1712.y;
            _1715 = _1712.z;
            _1716 = _1712.w;
            _1730 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
            _1731 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
            _1732 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
            _1740 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_1710)) + (uint)(36)))];
            _1741 = _1740.x;
            _1742 = _1740.y;
            _1743 = _1740.z;
            _1750 = (int)(floor(((_1730 + _107) * _1716) + _1741));
            _1751 = (int)(floor(((_1731 + _108) * _1716) + _1742));
            _1752 = (int)(floor(((_1732 + _109) * _1716) + _1743));
            if (!and(and(and(((int)_1750 >= (int)((int)(_1713 + -63.0f))), ((int)_1750 < (int)((int)(_1713 + 63.0f)))), and(((int)_1751 >= (int)((int)(_1714 + -31.0f))), ((int)_1751 < (int)((int)(_1714 + 31.0f))))), and(((int)_1752 >= (int)((int)(_1715 + -63.0f))), ((int)_1752 < (int)((int)(_1715 + 63.0f)))))) {
              _1765 = (int)(_1710) + (int)(1);
              if ((uint)_1765 < (uint)8) {
                _1710 = _1765;
                continue;
              } else {
                _1768 = -10000;
              }
            } else {
              _1768 = _1710;
            }
            _1770 = _1768;
            break;
          }
        } else {
          _1770 = -10000;
        }
        if ((uint)_1770 < (uint)4) {
          _1776 = 1.0f / ((float)((uint)((uint)(1) << (_1770 & 31))));
          _1777 = _1776 * _1645;
          _1778 = _1776 * _1646;
          _1780 = frac(_1776 * _1647);
          _1789 = ((((float)((uint)((uint)((uint)(_1770)) * (uint)(66)))) + 1.0f) + ((select((_1780 < 0.0f), 1.0f, 0.0f) + _1780) * 64.0f)) * 0.003787879f;
          // [sem: _3__36__0__1__g_indirectCacheVoxels_sampleLod]
          _1790 = __3__36__0__1__g_indirectCacheVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1777, _1778, _1789), 0.0f);
          // [sem: _3__36__0__1__g_indirectCacheChromaVoxels_sampleLod]
          _1795 = __3__36__0__1__g_indirectCacheChromaVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1777, _1778, _1789), 0.0f);
          _1811 = (max(0.0f, ((sqrt(((_1790.y * _1790.y) + (_1790.z * _1790.z)) + (_1790.w * _1790.w)) * 1.0233277f) + (_1790.x * 0.88622755f))) * 1.3333309f) - (_1795.y * 0.5f);
          _1814 = _1811 - (_1795.x * 0.5f);
          _1816 = max(0.0f, (_1814 + _1795.x));
          _1817 = max(0.0f, (_1811 + _1795.y));
          _1818 = max(0.0f, _1814);
          if (and((_1795.z == 0.0f), and(and((_1816 == 0.0f), (_1817 == 0.0f)), (_1818 == 0.0f)))) {
            _1828 = 3;
            while(true) {
              _1830 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1828) + (int)(20)))];
              _1831 = _1830.x;
              _1832 = _1830.y;
              _1833 = _1830.z;
              _1834 = _1830.w;
              _1848 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
              _1849 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
              _1850 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
              _1858 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1828) + (int)(36)))];
              _1859 = _1858.x;
              _1860 = _1858.y;
              _1861 = _1858.z;
              _1868 = (int)(floor(((_1848 + _107) * _1834) + _1859));
              _1869 = (int)(floor(((_1849 + _108) * _1834) + _1860));
              _1870 = (int)(floor(((_1850 + _109) * _1834) + _1861));
              if (!and(and(and(((int)_1868 >= (int)((int)(_1831 + -63.0f))), ((int)_1868 < (int)((int)(_1831 + 63.0f)))), and(((int)_1869 >= (int)((int)(_1832 + -31.0f))), ((int)_1869 < (int)((int)(_1832 + 31.0f))))), and(((int)_1870 >= (int)((int)(_1833 + -63.0f))), ((int)_1870 < (int)((int)(_1833 + 63.0f)))))) {
                _1883 = (int)(_1828) + (int)(1);
                if ((uint)_1883 < (uint)8) {
                  _1828 = _1883;
                  continue;
                } else {
                  _1886 = -10000;
                }
              } else {
                _1886 = _1828;
              }
              break;
              break;
            }
            _1890 = 1.0f / ((float)((uint)((uint)(1) << (_1886 & 31))));
            _1891 = _1890 * _1645;
            _1892 = _1890 * _1646;
            _1894 = frac(_1890 * _1647);
            _1903 = ((((float)((uint)((uint)((uint)(_1886)) * (uint)(66)))) + 1.0f) + ((select((_1894 < 0.0f), 1.0f, 0.0f) + _1894) * 64.0f)) * 0.003787879f;
            // [sem: _3__36__0__1__g_indirectCacheVoxels_sampleLod]
            _1904 = __3__36__0__1__g_indirectCacheVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1891, _1892, _1903), 0.0f);
            // [sem: _3__36__0__1__g_indirectCacheChromaVoxels_sampleLod]
            _1909 = __3__36__0__1__g_indirectCacheChromaVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1891, _1892, _1903), 0.0f);
            _1925 = (max(0.0f, ((sqrt(((_1904.y * _1904.y) + (_1904.z * _1904.z)) + (_1904.w * _1904.w)) * 1.0233277f) + (_1904.x * 0.88622755f))) * 1.3333309f) - (_1909.y * 0.5f);
            _1928 = _1925 - (_1909.x * 0.5f);
            _1934 = max(0.0f, (_1928 + _1909.x));
            _1935 = max(0.0f, (_1925 + _1909.y));
            _1936 = max(0.0f, _1928);
            _1937 = _1909.z;
          } else {
            _1934 = _1816;
            _1935 = _1817;
            _1936 = _1818;
            _1937 = _1795.z;
          }
        } else {
          _1934 = _1694;
          _1935 = _1695;
          _1936 = _1696;
          _1937 = _1673.z;
        }
      } else {
        _1934 = _1694;
        _1935 = _1695;
        _1936 = _1696;
        _1937 = _1673.z;
      }
      _1938 = max(0.01f, _1937);
      _1949 = ((_1934 / _1938) * 3.1415927f);
      _1950 = ((_1935 / _1938) * 3.1415927f);
      _1951 = ((_1936 / _1938) * 3.1415927f);
      _1952 = saturate((_395 + -64.0f) * 0.0078125f);  // [sem: expr_sat]
    } else {
      _1949 = 0.0f;
      _1950 = 0.0f;
      _1951 = 0.0f;
      _1952 = 1.0f;  // [sem: expr_sat]
    }
    _1954 = _precomputedAmbient0.x;
    _1955 = _precomputedAmbient0.y;
    _1956 = _precomputedAmbient0.z;
    _1957 = _precomputedAmbient0.w;
    _1959 = _precomputedAmbient1.x;
    _1960 = _precomputedAmbient1.y;
    _1961 = _precomputedAmbient1.z;
    _1962 = _precomputedAmbient1.w;
    _1964 = _precomputedAmbient2.x;
    _1965 = _precomputedAmbient2.y;
    _1966 = _precomputedAmbient2.z;
    _1967 = _precomputedAmbient2.w;
    _1969 = _precomputedAmbient3.x;
    _1970 = _precomputedAmbient3.y;
    _1971 = _precomputedAmbient3.z;
    _1972 = _precomputedAmbient3.w;
    _1974 = _precomputedAmbient4.x;
    _1975 = _precomputedAmbient4.y;
    _1976 = _precomputedAmbient4.z;
    _1977 = _precomputedAmbient4.w;
    _1979 = _precomputedAmbient5.x;
    _1980 = _precomputedAmbient5.y;
    _1981 = _precomputedAmbient5.z;
    _1982 = _precomputedAmbient5.w;
    _1984 = _precomputedAmbient6.x;
    _1985 = _precomputedAmbient6.y;
    _1986 = _precomputedAmbient6.z;
    _1990 = _245 * -1.0233277f;
    _1991 = _246 * 1.0233277f;
    _1992 = _244 * -1.0233277f;
    _1994 = (_244 * 0.8580852f) * _245;
    _1995 = _246 * -0.8580852f;
    _1996 = _1995 * _245;
    _1999 = ((_246 * _246) * 0.74312484f) + -0.24770829f;
    _2000 = _1995 * _244;
    _2001 = ((_244 * _244) - (_245 * _245)) * 0.4290426f;
    _2029 = _107 - (_547 + (_252 * (_632 - _547)));
    _2030 = _108 - (_548 + (_252 * (_633 - _548)));
    _2031 = _109 - (_549 + (_252 * (_634 - _549)));
    _2037 = sqrt(((_2030 * _2030) + (_2029 * _2029)) + (_2031 * _2031));
    if (_275 > 5000.0f) {
      _2055 = (((saturate(max((_275 + -5000.0f), 0.0f) * 0.001f) * 10.0f) * exp2(log2(frac(sin(dot(float2(_67, _69), float2(127.1f, 311.7f))) * 437.545f)) * 0.45454544f)) + _2037);
    } else {
      _2055 = _2037;
    }
    if (_251) {
      _2066 = ((saturate(_2055 * 10.0f) * ((_247 - _2055) + ((_2055 - _247) * ((float)((bool)(_152)))))) + _2055);
    } else {
      _2066 = _2055;
    }
    _2067 = _2066 * 2.0f;
    _2077 = -0.0f - max(1e-05f, ((_2067 * _681) / _2066));
    _2078 = -0.0f - max(1e-05f, ((_2067 * _682) / _2066));
    _2079 = -0.0f - max(1e-05f, ((_2067 * _683) / _2066));
    _2080 = _2066 * 1.442695f;
    _2094 = max(1e-05f, _2066) * -1.442695f;
    _2098 = exp2(_2094 * _681);
    _2099 = exp2(_2094 * _682);
    _2100 = exp2(_2094 * _683);
    _2110 = _1290 + _277;
    _2111 = _1291 + _278;
    _2112 = _1292 + _279;
    _2114 = rsqrt(dot(float3(_2110, _2111, _2112), float3(_2110, _2111, _2112)));  // [sem: invLength]
    _2115 = _2114 * _2110;
    _2116 = _2114 * _2111;
    _2117 = _2114 * _2112;
    _2118 = dot(float3(_244, _245, _246), float3(_1290, _1291, _1292));
    _2119 = dot(float3(_244, _245, _246), float3(_2115, _2116, _2117));
    _2121 = dot(float3(_405, _406, _407), float3(_1290, _1291, _1292));
    _2123 = (_2121 * _2121) + 1.0f;
    _2124 = _2121 * 0.5f;
    _2137 = max(((_2123 / exp2(log2(1.0625f - _2124) * 1.5f)) * 0.054257367f), ((_2123 / exp2(log2(_2124 + 1.0625f) * 1.5f)) * 0.054257367f));
    _2140 = saturate(1.0f - saturate(dot(float3(_277, _278, _279), float3(_2115, _2116, _2117))));  // [sem: expr_sat]
    _2141 = _2140 * _2140;
    _2143 = (_2141 * _2141) * _2140;
    _2151 = (((dot(float3(_277, _278, _279), float3(_1290, _1291, _1292)) * 0.5f) + 0.5f) * _2066) + _2066;
    _2161 = -0.0f - max(1e-05f, ((_2151 * _681) / _2066));
    _2162 = -0.0f - max(1e-05f, ((_2151 * _682) / _2066));
    _2163 = -0.0f - max(1e-05f, ((_2151 * _683) / _2066));
    _2189 = (_280 * 0.9996f) + 0.0004f;
    _2198 = 1.0f - ((_2119 * _2119) * 0.9999998f);
    _2211 = -0.0f - min(0.0f, (-0.0f - ((((_696 * 0.2572201f) * (((max(0.0f, ((dot(float4(_1994, _1996, _1999, _2000), float4(_1959, _1960, _1961, _1962)) + dot(float4(0.88622755f, _1990, _1991, _1992), float4(_1954, _1955, _1956, _1957))) + (_1984 * _2001))) - _1949) * _1952) + _1949)) * ((exp2(_2080 * _2077) + -1.0f) / _2077)) + (((_1567 * _696) * _2137) * ((exp2(_2080 * _2161) + -1.0f) / _2161)))));
    _2212 = -0.0f - min(0.0f, (-0.0f - ((((_697 * 0.2572201f) * (((max(0.0f, ((dot(float4(0.88622755f, _1990, _1991, _1992), float4(_1964, _1965, _1966, _1967)) + (_1985 * _2001)) + dot(float4(_1994, _1996, _1999, _2000), float4(_1969, _1970, _1971, _1972)))) - _1950) * _1952) + _1950)) * ((exp2(_2080 * _2078) + -1.0f) / _2078)) + (((_1569 * _697) * _2137) * ((exp2(_2080 * _2162) + -1.0f) / _2162)))));
    _2213 = -0.0f - min(0.0f, (-0.0f - ((((_698 * 0.2572201f) * (((max(0.0f, ((dot(float4(0.88622755f, _1990, _1991, _1992), float4(_1974, _1975, _1976, _1977)) + (_1986 * _2001)) + dot(float4(_1994, _1996, _1999, _2000), float4(_1979, _1980, _1981, _1982)))) - _1951) * _1952) + _1951)) * ((exp2(_2080 * _2079) + -1.0f) / _2079)) + (((_1571 * _698) * _2137) * ((exp2(_2080 * _2163) + -1.0f) / _2163)))));
    _2215 = -0.0f - (saturate(_2118) * max((((0.5f / ((((_2118 * 0.9996f) + 0.0004f) * _280) + (_2118 * _2189))) * (lerp(_2143, 1.0f, 0.04f))) * (5.0929575e-08f / (_2198 * _2198))), 0.0f));
    _2219 = min(0.0f, (_1567 * _2215));
    _2220 = min(0.0f, (_1569 * _2215));
    _2221 = min(0.0f, (_1571 * _2215));
    _2222 = -0.0f - _2219;
    _2223 = -0.0f - _2220;
    _2224 = -0.0f - _2221;
    if (_266) {
      _2226 = (_245 < 0.0f);
      _2230 = select(_2226, (-0.0f - _244), _244);
      _2231 = select(_2226, (-0.0f - _245), _245);
      _2232 = select(_2226, (-0.0f - _246), _246);
      _2233 = (_168 < 0.0f);
      _2237 = select(_2233, (-0.0f - _167), _167);
      _2238 = select(_2233, (-0.0f - _168), _168);
      _2239 = select(_2233, (-0.0f - _169), _169);
      _2240 = -0.0f - _1290;
      _2241 = -0.0f - _1291;
      _2242 = -0.0f - _1292;
      _2243 = dot(float3(_2240, _2241, _2242), float3(_2230, _2231, _2232));
      _2247 = 1.0f - ((1.0f - (_2243 * _2243)) * 0.5627814f);
      _2248 = (_2247 >= 0.0f);
      _2249 = _1290 * -0.7501876f;
      _2250 = _1291 * -0.7501876f;
      _2251 = _1292 * -0.7501876f;
      _2254 = (_2243 * 0.7501876f) + sqrt(_2247);
      _2261 = select(_2248, (_2249 - (_2254 * _2230)), 0.0f);
      _2262 = select(_2248, (_2250 - (_2254 * _2231)), 0.0f);
      _2263 = select(_2248, (_2251 - (_2254 * _2232)), 0.0f);
      _2266 = dot(float3(_2240, _2241, _2242), float3(_2237, _2238, _2239));
      _2270 = 1.0f - ((1.0f - (_2266 * _2266)) * 0.5627814f);
      _2271 = (_2270 >= 0.0f);
      _2274 = (_2266 * 0.7501876f) + sqrt(_2270);
      _2281 = select(_2271, (_2249 - (_2274 * _2237)), 0.0f);
      _2282 = select(_2271, (_2250 - (_2274 * _2238)), 0.0f);
      _2283 = select(_2271, (_2251 - (_2274 * _2239)), 0.0f);
      _2286 = -0.0f - rsqrt(dot(float3(_2261, _2262, _2263), float3(_2261, _2262, _2263)));
      _2287 = _2261 * _2286;
      _2288 = _2262 * _2286;
      _2289 = _2263 * _2286;
      _2290 = -0.0f - rsqrt(dot(float3(_2281, _2282, _2283), float3(_2281, _2282, _2283)));
      _2291 = _2281 * _2290;
      _2292 = _2282 * _2290;
      _2293 = _2283 * _2290;
      _2296 = (_2292 * _1292) - (_2293 * _1291);
      _2299 = (_2293 * _1290) - (_2291 * _1292);
      _2302 = (_2291 * _1291) - (_2292 * _1290);
      _2305 = min(max(dot(float3(_2291, _2292, _2293), float3(_1290, _1291, _1292)), -0.999f), 1.0f);
      _2315 = dot(float3(_2296, _2299, _2302), float3(_2287, _2288, _2289));
      _2319 = _2305 + 1.0f;
      _2325 = ((((_2296 * _2315) / _2319) + (_2305 * _2287)) - (_2302 * _2288)) + (_2299 * _2289);
      _2328 = ((((_2299 * _2315) / _2319) + (_2305 * _2288)) - (_2296 * _2289)) + (_2302 * _2287);
      _2331 = (((_2305 * _2289) - (_2299 * _2287)) + (_2296 * _2288)) + ((_2302 * _2315) / _2319);
      _2333 = rsqrt(dot(float3(_2325, _2328, _2331), float3(_2325, _2328, _2331)));  // [sem: invLength]
      _2338 = saturate(dot(float3(_405, _406, _407), float3((_2325 * _2333), (_2328 * _2333), (_2331 * _2333))));  // [sem: expr_sat]
      _2341 = saturate((_1291 + -0.02f) * 7.692307f);  // [sem: expr_sat]
      _2348 = saturate((_2338 + -0.992f) * 133.33347f);  // [sem: expr_sat]
      _2353 = saturate((_2338 + -0.9f) * 10.869564f);  // [sem: expr_sat]
      _2358 = saturate((_2338 + -0.82f) * 6.249999f);  // [sem: expr_sat]
      _2372 = ((_2341 * _2341) * (3.0f - (_2341 * 2.0f))) * (((((_2353 * _2353) * 0.012f) * (3.0f - (_2353 * 2.0f))) + (((_2348 * _2348) * 0.075f) * (3.0f - (_2348 * 2.0f)))) + (((_2358 * _2358) * 0.025f) * (3.0f - (_2358 * 2.0f))));
      _2377 = (_2372 * _1567);
      _2378 = (_2372 * _1569);
      _2379 = (_2372 * _1571);
    } else {
      _2377 = 0.0f;
      _2378 = 0.0f;
      _2379 = 0.0f;
    }
    _2380 = _2219 * -20.0f;
    _2381 = _2220 * -20.0f;
    _2382 = _2221 * -20.0f;
    _2383 = select(_250, _2380, _2222);
    _2384 = select(_250, _2381, _2223);
    _2385 = select(_250, _2382, _2224);
    if (_250) {
      _2388 = _tiledRadianceCacheParams.x;
      _2396 = asint(__3__37__0__0__g_structureCounterBuffer.Load(4));
      _2403 = _exposure2.x;
      _2405 = ((int)((uint)(_2388))) & 31;
      // [sem: _3__36__0__0__g_manyLightsHitData_load]
      _2409 = __3__36__0__0__g_manyLightsHitData.Load(int3(((int)((int)(_341 * TEXCOORD.x)) >> _2405), ((int)((int)(_342 * TEXCOORD.y)) >> _2405), 0));
      _2416 = select((((int)(_2409.x) | (int)(_2409.y)) != 0), (((uint)((uint)(_2409.x)) >> 16) & 32767), 32767);
      if (and((_2416 != 32767), ((uint)_2416 < (uint)_2396))) {
        _2426 = __3__37__0__0__g_manyLightsDataBuffer[_2416]._position.x;
        _2427 = __3__37__0__0__g_manyLightsDataBuffer[_2416]._position.y;
        _2428 = __3__37__0__0__g_manyLightsDataBuffer[_2416]._position.z;
        _2430 = __3__37__0__0__g_manyLightsDataBuffer[_2416]._color.x;
        _2431 = __3__37__0__0__g_manyLightsDataBuffer[_2416]._color.y;
        _2432 = __3__37__0__0__g_manyLightsDataBuffer[_2416]._color.z;
        _2433 = __3__37__0__0__g_manyLightsDataBuffer[_2416]._color.w;
        _2435 = __3__37__0__0__g_manyLightsDataBuffer[_2416]._up.x;
        _2436 = __3__37__0__0__g_manyLightsDataBuffer[_2416]._up.y;
        _2438 = __3__37__0__0__g_manyLightsDataBuffer[_2416]._look.x;
        _2439 = __3__37__0__0__g_manyLightsDataBuffer[_2416]._look.y;
        _2440 = _2426 - _704;
        _2441 = _2427 - _705;
        _2442 = _2428 - _706;
        _2448 = sqrt(((_2440 * _2440) + (_2441 * _2441)) + (_2442 * _2442));
        _2449 = 1.0f / _2448;
        _2450 = _2449 * _2440;
        _2451 = _2449 * _2441;
        _2452 = _2449 * _2442;
        _2453 = (_2433 > 99999.0f);
        if (!_2453) {
          _2457 = _cavityParams.w;
          _2472 = min(min(512.0f, ((_2457 * 192.0f) + 128.0f)), ((((min(0.6f, ((_2457 * 0.2f) + 0.2f)) * 0.25f) / max(1e-06f, (_2403 * 8.0f))) * dot(float3(_2430, _2431, _2432), float3(0.212671f, 0.71516f, 0.072169f))) + 8.0f));
        } else {
          _2472 = _2433;
        }
        _2473 = abs(_2433);
        _2474 = _2448 * _2448;
        _2479 = select((_2473 > 99999.0f), 1.0f, (1.0f / max((_2473 * _2473), _2474)));
        _2483 = _2450 - _277;
        _2484 = _2451 - _278;
        _2485 = _2452 - _279;
        _2487 = rsqrt(dot(float3(_2483, _2484, _2485), float3(_2483, _2484, _2485)));  // [sem: invLength]
        _2488 = _2487 * _2483;
        _2489 = _2487 * _2484;
        _2490 = _2487 * _2485;
        _2491 = dot(float3(_167, _168, _169), float3(_2450, _2451, _2452));
        _2493 = saturate(dot(float3(_167, _168, _169), float3(_405, _406, _407)));  // [sem: expr_sat]
        _2495 = saturate(dot(float3(_167, _168, _169), float3(_2488, _2489, _2490)));  // [sem: expr_sat]
        if (!(_2491 <= 0.0f)) {
          _2500 = saturate(1.0f - dot(float3(_405, _406, _407), float3(_2488, _2489, _2490)));  // [sem: expr_sat]
          _2501 = _2500 * _2500;
          _2503 = (_2501 * _2501) * _2500;
          _2518 = 1.0f - ((_2495 * _2495) * 0.99f);
          _2526 = (max((((0.003183099f / (_2518 * _2518)) * (0.5f / ((((_2493 * 0.99f) + 0.010000001f) * _2491) + (_2493 * ((_2491 * 0.99f) + 0.010000001f))))) * (lerp(_2503, 1.0f, 0.04f))), 0.0f) * saturate(_2491));
        } else {
          _2526 = 0.0f;
        }
        bool __defer_2525_2535 = false;
        if ((_2453) || (and((_2448 < _2472), (dot(float3(((_2479 * _2430) * _2526), ((_2479 * _2431) * _2526), ((_2479 * _2432) * _2526)), float3(0.212671f, 0.71516f, 0.072169f)) > (_2403 * ((saturate(dot(float3(_700, _701, _703), float3(_704, _705, _706)) * 0.03125f) * 0.99f) + 0.01f)))))) {
          __defer_2525_2535 = true;
        } else {
          _2663 = _2383;
          _2664 = _2384;
          _2665 = _2385;
        }
        if (__defer_2525_2535) {
          _2544 = select(_2453, 1.0f, saturate(select(_2453, 1.0f, (1.0f / max((_2433 * _2433), _2474))))) * ((float)((bool)((((float)((uint)((uint)(_2409.x & 65535)))) * 0.01560998f) >= 1000.0f)));
          _2545 = _2544 * _2430;
          _2546 = _2544 * _2431;
          _2547 = _2544 * _2432;
          _2552 = f16tof32(((uint)(_2435 & 65535)));
          _2553 = f16tof32(((uint)((uint)((uint)(_2435)) >> 16)));
          _2554 = f16tof32(((uint)(_2436 & 65535)));
          _2555 = f16tof32(((uint)((uint)((uint)(_2436)) >> 16)));
          _2557 = rsqrt(dot(float3(_2552, _2553, _2554), float3(_2552, _2553, _2554)));  // [sem: invLength]
          _2561 = f16tof32(((uint)(_2438 & 65535)));
          _2562 = f16tof32(((uint)((uint)((uint)(_2438)) >> 16)));
          _2563 = f16tof32(((uint)(_2439 & 65535)));
          _2565 = rsqrt(dot(float3(_2561, _2562, _2563), float3(_2561, _2562, _2563)));  // [sem: invLength]
          _2566 = _2565 * _2561;
          _2567 = _2565 * _2562;
          _2568 = _2565 * _2563;
          if (!(!(_2555 >= 0.0f))) {
            _2578 = mad(_2452, (_2557 * _2554), mad(_2451, (_2557 * _2553), ((_2552 * _2450) * _2557)));
            _2581 = mad(_2452, _2568, mad(_2451, _2567, (_2566 * _2450)));
            _2589 = atan((-0.0f - _2581) / (-0.0f - _2578));
            _2592 = (_2578 > -0.0f);
            _2593 = (_2578 == -0.0f);
            _2594 = (_2581 <= -0.0f);
            _2595 = (_2581 > -0.0f);
            // [sem: _3__36__0__0__g_lightProfile_sampleLod]
            _2611 = __3__36__0__0__g_lightProfile.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((asin(dot(float3(_2450, _2451, _2452), float3(_2566, _2567, _2568))) * 0.31830987f) + 0.5f), ((abs(f16tof32(((uint)((uint)((uint)(_2439)) >> 16)))) * saturate(abs(select(and(_2593, _2594), 0.5f, select(and(_2593, _2595), -0.5f, (select(and(_2592, _2595), (_2589 + -3.1415927f), select(and(_2592, _2594), (_2589 + 3.1415927f), _2589)) * 0.31830987f)))))) + _2555)), 0.0f);
            _2617 = (_2611.x * _2545);
            _2618 = (_2611.x * _2546);
            _2619 = (_2611.x * _2547);
          } else {
            _2617 = _2545;
            _2618 = _2546;
            _2619 = _2547;
          }
          _2620 = _2450 + _277;
          _2621 = _2451 + _278;
          _2622 = _2452 + _279;
          _2624 = rsqrt(dot(float3(_2620, _2621, _2622), float3(_2620, _2621, _2622)));  // [sem: invLength]
          _2625 = _2624 * _2620;
          _2626 = _2624 * _2621;
          _2627 = _2624 * _2622;
          _2628 = dot(float3(_244, _245, _246), float3(_2450, _2451, _2452));
          _2629 = dot(float3(_244, _245, _246), float3(_2625, _2626, _2627));
          _2633 = saturate(1.0f - saturate(dot(float3(_277, _278, _279), float3(_2625, _2626, _2627))));  // [sem: expr_sat]
          _2634 = _2633 * _2633;
          _2636 = (_2634 * _2634) * _2633;
          _2648 = 1.0f - ((_2629 * _2629) * 0.9999998f);
          // [sem: expr_sat]
          _2655 = saturate(_2628) * max((((5.0929575e-08f / (_2648 * _2648)) * (0.5f / ((((_2628 * 0.9996f) + 0.0004f) * _280) + (_2628 * _2189)))) * (lerp(_2636, 1.0f, 0.04f))), 0.0f);
          _2663 = ((_2655 * _2617) + _2383);
          _2664 = ((_2655 * _2618) + _2384);
          _2665 = ((_2655 * _2619) + _2385);
        }
        _2676 = (-0.0f - min(0.0f, (-0.0f - _2663)));
        _2677 = (-0.0f - min(0.0f, (-0.0f - _2664)));
        _2678 = (-0.0f - min(0.0f, (-0.0f - _2665)));
      } else {
        _2676 = _2380;
        _2677 = _2381;
        _2678 = _2382;
      }
    } else {
      _2676 = _2222;
      _2677 = _2223;
      _2678 = _2224;
    }
    _2684 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticPointMirror, float2(_629, _630), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
    _2693 = sqrt(((_633 * _633) + (_632 * _632)) + (_634 * _634));
    _2695 = _volumeSize.z;
    _2697 = max(0.0f, (_2695 + -48.0f));
    _2698 = max(0.0f, _2693);
    if (!(_2698 <= 128.0f)) {
      if (!(_2697 <= 0.0f)) {
        _2719 = ((log2((((_2698 + -128.0f) * 0.0078125f) * (exp2(_2697 * 0.056583475f) + -1.0f)) + 1.0f) * 17.673004f) + 48.0f);
      } else {
        _2719 = 48.0f;
      }
    } else {
      _2719 = (log2((_2698 * 0.04351966f) + 1.0f) * 17.673004f);
    }
    _2720 = max(0.0f, _275);
    if (!(_2720 <= 128.0f)) {
      if (!(_2697 <= 0.0f)) {
        _2741 = ((log2((((_2720 + -128.0f) * 0.0078125f) * (exp2(_2697 * 0.056583475f) + -1.0f)) + 1.0f) * 17.673004f) + 48.0f);
      } else {
        _2741 = 48.0f;
      }
    } else {
      _2741 = (log2((_2720 * 0.04351966f) + 1.0f) * 17.673004f);
    }
    _2743 = _2741 / _2695;
    _2744 = _volumeSize.x;
    _2745 = _volumeSize.y;
    _2760 = min((1.0f - ((((float)((bool)((_341 - (_2744 * 4.0f)) > 0.0f))) + 0.5f) / _2744)), _629);
    _2761 = min((1.0f - ((((float)((bool)((_342 - (_2745 * 4.0f)) > 0.0f))) + 0.5f) / _2745)), _630);
    // [sem: _3__36__0__0__g_texFroxel_sampleLod]
    _2763 = __3__36__0__0__g_texFroxel.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_2760, _2761, (_2719 / _2695)), 0.0f);
    // [sem: _3__36__0__0__g_texFroxel_sampleLod]
    _2768 = __3__36__0__0__g_texFroxel.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_2760, _2761, _2743), 0.0f);
    _2774 = 1.0f / max(0.01f, _2768.w);  // [sem: _3__36__0__0__g_texFroxel_sampleLod_derived]
    _2778 = max(0.0f, (_2763.x - _2768.x));
    _2779 = max(0.0f, (_2763.y - _2768.y));
    _2780 = max(0.0f, (_2763.z - _2768.z));
    _2781 = _2774 * _2763.w;
    bool __defer_2740_2800 = false;
    if (_152) {
      _2801 = false;
      _2802 = _2781;
      _2803 = 0.0f;
      _2804 = 0.0f;
      _2805 = 0.0f;
      __defer_2740_2800 = true;
    } else {
      if (!(_126 == 29)) {
        if (!_579) {
          _2790 = (_2778 * _2774);
          _2791 = (_2779 * _2774);
          _2792 = (_2780 * _2774);
        } else {
          _2790 = 0.0f;
          _2791 = 0.0f;
          _2792 = 0.0f;
        }
        _2795 = or((_631 < 1e-07f), (_631 == 1.0f));
        _2801 = true;
        _2802 = select(_2795, 1.0f, _2781);
        _2803 = select(_2795, 0.0f, _2790);
        _2804 = select(_2795, 0.0f, _2791);
        _2805 = select(_2795, 0.0f, _2792);
        __defer_2740_2800 = true;
      } else {
        _2963 = 0.0f;
        _2964 = 0.0f;
        _2965 = 0.0f;
        _2966 = _2781;
        _2967 = false;
        _2968 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _2969 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _2970 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _2971 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        _2972 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        _2973 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
      }
    }
    if (__defer_2740_2800) {
      if (_579) {
        if (and((!(_631 == 1.0f)), (!or((_631 < 1e-07f), or((!(_275 <= 128.0f)), (!(_2693 > 128.0f))))))) {
          _2820 = (int)(saturate(_629) * _341);
          _2821 = (int)(saturate(_630) * _342);
          _2823 = _394 / max(1e-07f, _631);
          _2824 = 2.0f / _341;
          _2825 = 2.0f / _342;
          _2830 = (int)((int)((int)(_2820) % (int)(2)) << 1) + (int)(-1);
          _2833 = _2823;
          _2834 = _2823;
          _2835 = _2823;
          _2836 = 0;
          _2837 = 0;
          _2838 = 0;
          while(true) {
            _2839 = (int)(_2838) * (int)((int)((int)((int)(_2821) % (int)(2)) << 1) + (int)(-1));
            _2842 = (((float)((int)(_2839))) * _2825) + _630;
            _2848 = _nearFarProj.x;
            _2850 = _2848 / max(1e-07f, ((__3__36__0__0__g_depthHalf.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_629, _2842), 0.0f)).x));
            _2854 = abs(_2850 - _2823);
            _2855 = (_2854 < _2835);
            _2856 = select(_2855, _2854, _2835);
            _2864 = _2848 / max(1e-07f, ((__3__36__0__0__g_depthHalf.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(((((float)((int)(_2830))) * _2824) + _629), _2842), 0.0f)).x));
            _2865 = min(min(_2833, _2850), _2864);
            _2866 = max(max(_2834, _2850), _2864);
            _2868 = abs(_2864 - _2823);
            _2869 = (_2868 < _2856);
            _2871 = select(_2869, _2830, select(_2855, 0, _2836));
            _2873 = select(or(_2869, _2855), _2839, _2837);
            _2874 = (int)(_2838) + (int)(1);
            if (!(_2874 == 2)) {
              _2833 = _2865;
              _2834 = _2866;
              _2835 = select(_2869, _2868, _2856);
              _2836 = _2871;
              _2837 = _2873;
              _2838 = _2874;
              continue;
            }
            break;
            break;
          }
          if (((_2866 - _2865) / _2866) > ((max(0.0f, (_2865 + -20000.0f)) * 0.0001f) + 0.1f)) {
            _2928 = ((float)((int)(_2871)));
            _2929 = ((float)((int)(_2873)));
          } else {
            _2896 = (uint)((((float)((uint)((uint)(_2820)))) + ((float)((uint)((uint)(((int)((uint)((uint)(_740)) * (uint)(11))) & 1023))))) + (((float)((uint)((uint)(_2821)))) * _341));
            _2897 = (uint)((uint)(_2896)) >> 1;
            _2899 = (uint)((uint)(_2896)) >> 3;
            _2911 = (float)((uint)((uint)(_2896)));
            _2914 = 0.33676624f / sqrt(_2911 + -0.3f);
            _2919 = (_2914 + (_2911 * 0.7548776f)) * ((((float)((uint)((uint)(((int)((uint)((uint)(_2897)) * (uint)(-1029531031))) ^ _2899)))) * 2.3283064e-10f) + -0.5f);
            _2920 = (_2914 + (_2911 * 0.56984025f)) * ((((float)((uint)((uint)(((int)((uint)((uint)(((int)((uint)((uint)(_2897)) * (uint)(1103515245))) ^ 1)) * (uint)(1103515245))) ^ _2899)))) * 2.3283064e-10f) + -0.5f);
            _2928 = ((-0.5f - floor(_2919)) + _2919);
            _2929 = ((-0.5f - floor(_2920)) + _2920);
          }
          _2932 = (_2928 * _2824) + _629;
          _2933 = (_2929 * _2825) + _630;
          // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod]
          _2935 = __3__36__0__0__g_texSkyInscatter.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_2932, _2933), 0.0f);
          // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod]
          _2940 = __3__36__0__0__g_texSkyExtinction.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_2932, _2933), 0.0f);
          _2963 = _2803;
          _2964 = _2804;
          _2965 = _2805;
          _2966 = _2802;
          _2967 = _2801;
          _2968 = (-0.0f - min(0.0f, (-0.0f - _2935.x)));  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _2969 = (-0.0f - min(0.0f, (-0.0f - _2935.y)));  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _2970 = (-0.0f - min(0.0f, (-0.0f - _2935.z)));  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _2971 = (-0.0f - min(0.0f, (-0.0f - _2940.x)));  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
          _2972 = (-0.0f - min(0.0f, (-0.0f - _2940.y)));  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
          _2973 = (-0.0f - min(0.0f, (-0.0f - _2940.z)));  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        } else {
          _2963 = _2803;
          _2964 = _2804;
          _2965 = _2805;
          _2966 = _2802;
          _2967 = _2801;
          _2968 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _2969 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _2970 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _2971 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
          _2972 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
          _2973 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        }
      } else {
        _2963 = _2803;
        _2964 = _2804;
        _2965 = _2805;
        _2966 = _2802;
        _2967 = _2801;
        _2968 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _2969 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _2970 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _2971 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        _2972 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        _2973 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
      }
    }
    if (_152) {
      _2977 = saturate((_2743 + -0.75f) * 4.0f);  // [sem: expr_sat]
      _2988 = ((_2977 * (_2211 - _2778)) + _2778);
      _2989 = ((_2977 * (_2212 - _2779)) + _2779);
      _2990 = ((_2977 * (_2213 - _2780)) + _2780);
    } else {
      _2988 = _2211;
      _2989 = _2212;
      _2990 = _2213;
    }
    // RenoDX: >>> [Patch: RefractionNightInscatterAttenuation] [Version: 2.06.00]
    // Description: _2988/_2989/_2990 are the in-scattering (aerial perspective and fog) that this pass
    //              adds between the camera and refracting surfaces such as water, ice and glass.
    //              They are computed here from the atmosphere constants and the fog volume, so the
    //              sky pass darkening never reaches them and the water would glow brighter than the
    //              night sky above it. This block applies the sky's own curve (NightSkyAttenuation):
    //              10% while the sun is below about +5 degrees, rising to full brightness by +10
    //              degrees. With Darker Nights/Dawn/Dusk off the curve returns 1.
    {
      float _nightSkyAtten = NightSkyAttenuation(_sunDirection.y);
      _2988 *= _nightSkyAtten;
      _2989 *= _nightSkyAtten;
      _2990 *= _nightSkyAtten;
    }
    // RenoDX: <<< [Patch: RefractionNightInscatterAttenuation]
    _3004 = (int)((_629 * _341) + 0.5f);
    _3005 = (int)((_630 * _342) + 0.5f);
    [branch]
    if (_579) {
      _3012 = __3__36__0__0__g_sceneNormal.Load(int3(_3004, _3005, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      if (!((_3012.x & 1073741824) == 0)) {
        _3045 = exp2((saturate(_118.w) * 20.0f) + -8.0f) + -0.00390625f;  // [sem: _3__36__0__0__g_character_load_derived]
        _3046 = _3045 * select((_118.x < 0.04045f), (_118.x * 0.07739938f), exp2(log2((_118.x + 0.055f) * 0.94786733f) * 2.4f));
        _3047 = _3045 * select((_118.y < 0.04045f), (_118.y * 0.07739938f), exp2(log2((_118.y + 0.055f) * 0.94786733f) * 2.4f));
        _3048 = _3045 * select((_118.z < 0.04045f), (_118.z * 0.07739938f), exp2(log2((_118.z + 0.055f) * 0.94786733f) * 2.4f));
        _3061 = ((_3046 * 0.61312f) + (_3047 * 0.33951f)) + (_3048 * 0.04737f);
        _3062 = ((_3046 * 0.0702f) + (_3047 * 0.91636f)) + (_3048 * 0.01345f);
        _3063 = ((_3046 * 0.02062f) + (_3047 * 0.10958f)) + (_3048 * 0.8698f);
        _3064 = dot(float3(_3061, _3062, _3063), float3(0.212671f, 0.71516f, 0.072169f));
        _3067 = max(_3064, 1.0f) / max(_3064, 0.1f);
        _3072 = (_3061 * _3067);
        _3073 = (_3062 * _3067);
        _3074 = (_3063 * _3067);
      } else {
        _3072 = 0.0f;
        _3073 = 0.0f;
        _3074 = 0.0f;
      }
      _3076 = _nearFarProj.x;
      _3078 = _3076 / max(1e-07f, _631);
      _3079 = __3__36__0__0__g_baseColor.Load(int3(_3004, _3005, 0));  // [sem: _3__36__0__0__g_baseColor_load]
      _3086 = ((float)((uint)((uint)(((uint)((uint)(_3079.x)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _3089 = ((float)((uint)((uint)(_3079.x & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _3093 = ((float)((uint)((uint)(((uint)((uint)(_3079.y)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _3096 = ((float)((uint)((uint)(_3079.y & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _3100 = ((float)((uint)((uint)(((uint)((uint)(_3079.z)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _3104 = saturate(_3086 * _3086);  // [sem: expr_sat]
      _3105 = saturate(_3089 * _3089);  // [sem: expr_sat]
      _3106 = saturate(_3093 * _3093);  // [sem: expr_sat]
      _3122 = saturate(((_3105 * 0.33951f) + (_3104 * 0.61312f)) + (_3106 * 0.04737f));  // [sem: expr_sat]
      _3123 = saturate(((_3105 * 0.91636f) + (_3104 * 0.0702f)) + (_3106 * 0.01345f));  // [sem: expr_sat]
      _3124 = saturate(((_3105 * 0.10958f) + (_3104 * 0.02062f)) + (_3106 * 0.8698f));  // [sem: expr_sat]
      _3127 = and((_597 != 0), (_598 != 0));
      if (_3127) {
        _3143 = min(1.0f, ((((float)((uint)((uint)(_597 & 1023)))) * 0.0019569471f) + -1.0f));
        _3144 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_597)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));
        _3145 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_597)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));
        _3147 = rsqrt(dot(float3(_3143, _3144, _3145), float3(_3143, _3144, _3145)));  // [sem: invLength]
        _3153 = ((float)((uint)((uint)(_598 & 16777215)))) * 5.960465e-08f;
        _3154 = max(1e-07f, _3153);
        _3155 = _3076 / _3154;
        _3163 = mad(_368, _3154, _387) + _373;
        _3170 = exp2(max(0.0f, ((_394 / max(1e-07f, (((float)((uint)((uint)(_572.x & 16777215)))) * 5.960465e-08f))) - _3155)) * -0.14426951f);
        _3202 = 0.0f;
        _3203 = _3153;
        _3204 = ((mad(_365, _3154, _375) + _370) / _3163);
        _3205 = ((mad(_366, _3154, _379) + _371) / _3163);
        _3206 = ((mad(_367, _3154, _383) + _372) / _3163);
        _3207 = (_3170 * _2684.x);
        _3208 = (_3170 * _2684.y);
        _3209 = (_3170 * _2684.z);
        _3210 = _3155;
        _3211 = (_3147 * _3143);
        _3212 = (_3147 * _3144);
        _3213 = (_3147 * _3145);
      } else {
        if (and((!(_631 < 1e-07f)), (!(_631 == 1.0f)))) {
          _3193 = min(1.0f, ((((float)((uint)((uint)(_3012.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
          // [sem: _3__36__0__0__g_sceneNormal_load_derived]
          _3194 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3012.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));
          // [sem: _3__36__0__0__g_sceneNormal_load_derived]
          _3195 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3012.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));
          _3197 = rsqrt(dot(float3(_3193, _3194, _3195), float3(_3193, _3194, _3195)));  // [sem: invLength]
          _3202 = _3100;
          _3203 = _631;
          _3204 = _632;
          _3205 = _633;
          _3206 = _634;
          _3207 = _2684.x;
          _3208 = _2684.y;
          _3209 = _2684.z;
          _3210 = _3078;
          _3211 = (_3197 * _3193);
          _3212 = (_3197 * _3194);
          _3213 = (_3197 * _3195);
        } else {
          _3202 = _3100;
          _3203 = _631;
          _3204 = _632;
          _3205 = _633;
          _3206 = _634;
          _3207 = _2684.x;
          _3208 = _2684.y;
          _3209 = _2684.z;
          _3210 = _3078;
          _3211 = 0.0f;
          _3212 = 0.0f;
          _3213 = 0.0f;
        }
      }
      if (and((!(_3203 < 1e-07f)), (!(_3203 == 1.0f)))) {
        if (_875) {
          _3228 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_873)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_873)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_873)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_865))));
        } else {
          _3228 = _865;
        }
        _3233 = (uint)(((float)((uint)((uint)(((int)((uint)((uint)(_3228)) * (uint)(-1964877855))) & 16777215)))) * 3.8141013e-06f);
        _3234 = (float)((uint)((uint)(_740)));
        _3245 = (frac(((_3234 * 92.0f) + _743) * 0.0078125f) * 128.0f) + -64.34062f;
        _3246 = (frac(((_3234 * 71.0f) + _741) * 0.0078125f) * 128.0f) + -72.46562f;
        _3251 = frac(dot(float3((_3245 * _3245), (_3246 * _3246), (_3246 * _3245)), float3(20.390625f, 60.703125f, 2.4281209f)));
        _3267 = _3202 * _3202;
        _3268 = _3267 * 2.0f;
        _3278 = (sqrt((sqrt(1.0f / ((_3268 * _3268) + 1.0f)) + 1.0f) * 0.5f) * 0.95f) * ((((float)((uint)((uint)(reversebits(_3233) ^ ((int)((uint)(_3251 * 2.8747837e+08f))))))) * 2.3283064e-10f) + -0.5f);
        _3281 = frac((((float)((uint)((uint)(((int)((uint)(_3251 * 5.1540816e+07f))) & 65535)))) * 1.5258789e-05f) + (((float)((uint)((uint)(_3233)))) * 0.015625f)) * 6.2831855f;
        _3288 = saturate(sqrt((0.5f - _3278) / (((_3278 + 0.5f) * ((_3267 * _3267) + -1.0f)) + 1.0f)));  // [sem: expr_sat]
        _3291 = sqrt(1.0f - (_3288 * _3288));
        _3294 = cos(_3281) * _3291;
        _3295 = sin(_3281) * _3291;
        _3297 = select((_3213 >= 0.0f), 1.0f, -1.0f);
        _3300 = -0.0f - (1.0f / (_3297 + _3213));
        _3301 = _3212 * _3300;
        _3302 = _3301 * _3211;
        _3303 = _3297 * _3211;
        _3312 = mad(_3288, _3211, mad(_3295, _3302, ((((_3303 * _3211) * _3300) + 1.0f) * _3294)));
        _3316 = mad(_3288, _3212, mad(_3295, (_3297 + (_3301 * _3212)), ((_3294 * _3297) * _3302)));
        _3320 = mad(_3288, _3213, mad(_3295, (-0.0f - _3212), (-0.0f - (_3303 * _3294))));
        _3322 = rsqrt(dot(float3(_3204, _3205, _3206), float3(_3204, _3205, _3206)));  // [sem: invLength]
        _3323 = _3322 * _3204;
        _3324 = _3322 * _3205;
        _3325 = _3322 * _3206;
        _3330 = dot(float3((-0.0f - _3323), (-0.0f - _3324), (-0.0f - _3325)), float3(_3312, _3316, _3320)) * 2.0f;
        _3334 = (_3330 * _3312) + _3323;
        _3335 = (_3330 * _3316) + _3324;
        _3336 = (_3330 * _3320) + _3325;
        bool __defer_3227_3750 = false;
        if (_3202 < 0.3f) {
          _3341 = (float)((uint)((uint)(((int)((uint)((uint)(_740)) * (uint)(71))) & 255)));
          _3354 = _temporalReprojectionParams.y;
          _3356 = (_3354 * min(0.05f, ((_3210 * 0.005f) + 0.04f))) + frac(frac(dot(float2(((_3341 * 32.665f) + _743), ((_3341 * 11.815f) + _741)), float2(0.06711056f, 0.00583715f))) * 52.982918f);
          _3358 = _viewRelative[2].x;
          _3360 = _viewRelative[2].y;
          _3362 = _viewRelative[2].z;
          _3364 = _viewRelative[2].w;
          _3368 = mad(_3362, _3206, mad(_3360, _3205, (_3358 * _3204))) + _3364;
          _3371 = mad(_3362, _3336, mad(_3360, _3335, (_3358 * _3334)));
          _3377 = select((((_3371 * 10000.0f) + _3368) < _3076), ((_3076 - _3368) / _3371), 10000.0f);
          _3379 = _viewProjRelative[0].x;
          _3380 = _viewProjRelative[1].x;
          _3381 = _viewProjRelative[2].x;
          _3382 = _viewProjRelative[3].x;
          _3384 = _viewProjRelative[0].y;
          _3385 = _viewProjRelative[1].y;
          _3386 = _viewProjRelative[2].y;
          _3387 = _viewProjRelative[3].y;
          _3389 = _viewProjRelative[0].z;
          _3390 = _viewProjRelative[1].z;
          _3391 = _viewProjRelative[2].z;
          _3392 = _viewProjRelative[3].z;
          _3394 = _viewProjRelative[0].w;
          _3395 = _viewProjRelative[1].w;
          _3396 = _viewProjRelative[2].w;
          _3397 = _viewProjRelative[3].w;
          _3409 = mad(_3391, _3206, mad(_3386, _3205, (_3381 * _3204))) + _3396;
          _3413 = mad(_3392, _3206, mad(_3387, _3205, (_3382 * _3204))) + _3397;
          _3417 = (_3377 * _3334) + _3204;
          _3418 = (_3377 * _3335) + _3205;
          _3419 = (_3377 * _3336) + _3206;
          _3435 = mad(_3392, _3419, mad(_3387, _3418, (_3382 * _3417))) + _3397;
          _3436 = (mad(_3389, _3206, mad(_3384, _3205, (_3379 * _3204))) + _3394) / _3413;
          _3437 = (mad(_3390, _3206, mad(_3385, _3205, (_3380 * _3204))) + _3395) / _3413;
          _3438 = _3409 / _3413;
          _3442 = ((mad(_3389, _3419, mad(_3384, _3418, (_3379 * _3417))) + _3394) / _3435) - _3436;
          _3443 = ((mad(_3390, _3419, mad(_3385, _3418, (_3380 * _3417))) + _3395) / _3435) - _3437;
          _3455 = max(0.083333336f, (1.0f / min(1.0f, (max(((_341 * 0.5f) * abs(_3442)), ((_342 * 0.5f) * abs(_3443))) * 0.083333336f))));
          _3456 = _3455 * (((mad(_3391, _3419, mad(_3386, _3418, (_3381 * _3417))) + _3396) / _3435) - _3438);
          _3462 = _proj[2].z;
          _3463 = _proj[3].z;
          _3472 = max(abs(_3456), (_3438 - ((mad(_3462, _3210, 0.0f) + _3409) / (mad(_3463, _3210, 0.0f) + _3413)))) * 0.083333336f;
          _3474 = (_3442 * 0.041666668f) * _3455;
          _3476 = (_3443 * -0.041666668f) * _3455;
          _3477 = _3456 * 0.083333336f;
          _3484 = max(_3356, (1.0f / max((abs(_3474) * _341), (abs(_3476) * _342))));
          _3491 = 0.5f / _341;
          _3493 = (((_3436 * 0.5f) + 0.5f) + (_3484 * _3474));
          _3494 = ((0.5f - (_3437 * 0.5f)) + (_3484 * _3476));
          _3495 = ((_3484 * _3477) + _3438);
          _3496 = _3356;
          _3497 = 0.0f;
          _3498 = 0;
          _3499 = 0.0f;
          int __loop_exit_3492 = -1;
          while(true) {
            _3500 = 1.0f - _3491;
            // [sem: _3__36__0__0__g_depthOpaque_load]
            _3508 = __3__36__0__0__g_depthOpaque.Load(int3(((int)(min(max(_3493, _3491), _3500) * _341)), ((int)(_3494 * _342)), 0));
            _3512 = ((float)((uint)((uint)(_3508.x & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_depthOpaque_load_derived]
            _3514 = _3495 - _3512;
            _3516 = _nearFarProj.x;
            _3521 = (_3516 / max(1e-07f, _3512)) - (_3516 / max(1e-07f, _3495));
            bool __branch_chain_3492;
            if (!(abs(_3514 + _3472) < _3472)) {
              _3530 = 0;
              __branch_chain_3492 = true;
            } else {
              _3527 = (_3521 > (_3210 * -0.5f));
              _3528 = (int)(uint)(_3527);
              if (!_3527) {
                _3530 = _3528;
                __branch_chain_3492 = true;
              } else {
                _3548 = _3528;
                _3549 = _3497;
                __branch_chain_3492 = false;
              }
            }
            if (__branch_chain_3492) {
              if (and((_3497 == 0.0f), (_3514 < 0.0f))) {
                _3548 = _3530;
                _3549 = (-0.0f - _3521);
              } else {
                if (_3497 > 0.0f) {
                  _3540 = _3377 * 0.125f;
                  if (or((_3497 < _3540), (_3514 > 0.0f))) {
                    _3548 = ((int)(uint)((int)((_3497 - _3540) < 0.0f)));
                    _3549 = 0.0f;
                  } else {
                    _3548 = _3530;
                    _3549 = _3497;
                  }
                } else {
                  _3548 = _3530;
                  _3549 = _3497;
                }
              }
            }
            if (and(((_3508.x & 2130706432) != 0), (_3548 != 0))) {
              __loop_exit_3492 = 0;
              break;
            } else {
              _3639 = ((uint)_3498 < (uint)11);
              _3644 = select(_3639, (_3493 + _3474), _3493);
              _3645 = select(_3639, (_3494 + _3476), _3494);
              _3646 = select(_3639, (_3495 + _3477), _3495);
              _3647 = select(_3639, (_3496 + 1.0f), _3496);
              _3648 = select(_3639, _3512, _3499);
              _3649 = (int)(_3498) + (int)(1);
              if ((uint)_3649 < (uint)12) {
                _3493 = _3644;
                _3494 = _3645;
                _3495 = _3646;
                _3496 = _3647;
                _3497 = _3549;
                _3498 = _3649;
                _3499 = _3648;
                continue;
              } else {
                _3661 = 0.0f;
                _3662 = 0.0f;
                _3663 = -1.0f;
                _3664 = _3648;
              }
            }
            __loop_exit_3492 = 1;
            break;
            break;
          }
          if (__loop_exit_3492 == 0) {
            _3554 = (_3498 == 0);
            if (!_3554) {
              _3556 = _3493 - _3474;
              _3557 = _3494 - _3476;
              _3558 = _3495 - _3477;
              _3565 = (_3456 * 0.041666668f) + _3558;
              _3577 = ((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(((int)(min(max(((_3474 * 0.5f) + _3556), _3491), _3500) * _341)), ((int)(((_3476 * 0.5f) + _3557) * _342)), 0)))).x) & 16777215)))) * 5.960465e-08f;
              _3578 = _3565 - _3577;
              if (!(abs(_3578 + _3472) < _3472) || !((((_nearFarProj.x) / max(1e-07f, _3577)) - ((_nearFarProj.x) / max(1e-07f, _3565))) > (_3210 * -0.2f))) {
                _3594 = _3512;
                _3595 = _3514;
                _3596 = 0.5f;
                _3597 = 1.0f;
              } else {
                _3594 = _3577;
                _3595 = _3578;
                _3596 = 0.0f;
                _3597 = 0.5f;
              }
              _3599 = (_3597 + _3596) * 0.5f;
              _3605 = (_3599 * _3477) + _3558;
              _3617 = ((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(((int)(min(max(((_3599 * _3474) + _3556), _3491), _3500) * _341)), ((int)(((_3599 * _3476) + _3557) * _342)), 0)))).x) & 16777215)))) * 5.960465e-08f;
              _3618 = _3605 - _3617;
              if (!(abs(_3618 + _3472) < _3472) || !((((_nearFarProj.x) / max(1e-07f, _3617)) - ((_nearFarProj.x) / max(1e-07f, _3605))) > (_3210 * -0.2f))) {
                _4128 = _3594;
                _4129 = _3595;
                _4130 = _3597;
              } else {
                _4128 = _3617;
                _4129 = _3618;
                _4130 = _3599;
              }
              _4131 = _4130 * _3474;
              _4132 = _4130 * _3476;
              _4133 = _4130 * _3477;
              _4134 = _4131 + _3556;
              _4135 = _4132 + _3557;
              _4136 = _4133 + _3558;
              _3623 = _4131;
              _3624 = _4132;
              _3625 = _4133;
              _3626 = _4134;
              _3627 = _4135;
              _3628 = _4136;
              _3629 = _4128;
              _3630 = _4129;
            } else {
              _3623 = _3474;
              _3624 = _3476;
              _3625 = _3477;
              _3626 = _3493;
              _3627 = _3494;
              _3628 = _3495;
              _3629 = _3512;
              _3630 = _3514;
            }
            _3631 = _3499 - _3629;
            if (!_3554) {
              _3652 = (saturate(_3631 / (_3631 - _3630)) - min(_3496, 1.0f));
            } else {
              _3652 = 0.0f;
            }
            _3661 = ((_3652 * _3623) + _3626);
            _3662 = ((_3652 * _3624) + _3627);
            _3663 = ((_3652 * _3625) + _3628);
            _3664 = _3499;
          }
          if (_3663 < 0.0f) {
            _3670 = (_3334 * 100000.0f) + _3204;
            _3671 = (_3335 * 100000.0f) + _3205;
            _3672 = (_3336 * 100000.0f) + _3206;
            _3684 = mad(_3392, _3672, mad(_3387, _3671, (_3382 * _3670))) + _3397;
            _3685 = (mad(_3389, _3672, mad(_3384, _3671, (_3379 * _3670))) + _3394) / _3684;
            _3686 = (mad(_3390, _3672, mad(_3385, _3671, (_3380 * _3670))) + _3395) / _3684;
            _3689 = (_3685 * 0.5f) + 0.5f;
            _3690 = 0.5f - (_3686 * 0.5f);
            _3701 = abs(((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(((int)(_3689 * _341)), ((int)(_3690 * _342)), 0)))).x) & 16777215)))) * 5.960465e-08f);
            if (or((_3701 < 1e-07f), (_3701 == 1.0f))) {
              _3717 = and(and((_3685 > -1.0f), (_3685 < 1.0f)), and((_3686 > -1.0f), (_3686 < 1.0f)));
              _3722 = select(_3717, _3689, _3661);
              _3723 = select(_3717, _3690, _3662);
              _3724 = select(_3717, ((mad(_3391, _3672, mad(_3386, _3671, (_3381 * _3670))) + _3396) / _3684), _3663);
            } else {
              _3722 = _3661;
              _3723 = _3662;
              _3724 = _3663;
            }
          } else {
            _3722 = _3661;
            _3723 = _3662;
            _3724 = _3663;
          }
          if (!(_3724 > 0.0f) || ((_3724 > 0.0f) && (!(and(and((_3722 >= 0.0f), (_3722 <= 1.0f)), and((_3723 >= 0.0f), (_3723 <= 1.0f)))))) || (((_3724 > 0.0f) && (and(and((_3722 >= 0.0f), (_3722 <= 1.0f)), and((_3723 >= 0.0f), (_3723 <= 1.0f))))) && (!(abs(((_nearFarProj.x) / max(1e-07f, _3724)) - ((_nearFarProj.x) / max(1e-07f, _3664))) < (_3210 * 0.2f))))) {
            __defer_3227_3750 = true;
          } else {
            // [sem: _3__36__0__0__g_sceneColor_sampleLod]
            _3746 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3722, _3723), 0.0f);
            _3863 = _3746.x;
            _3864 = _3746.y;
            _3865 = _3746.z;
          }
        } else {
          __defer_3227_3750 = true;
        }
        if (__defer_3227_3750) {
          if (_3127) {
            // [sem: _3__36__0__0__g_environmentColor_sampleLod]
            _3754 = __3__36__0__0__g_environmentColor.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(_3334, _3335, _3336), 0.0f);
            _3759 = 0;
            while(true) {
              _3761 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_3759) + (int)(20)))];
              _3762 = _3761.x;
              _3763 = _3761.y;
              _3764 = _3761.z;
              _3765 = _3761.w;
              _3779 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
              _3780 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
              _3781 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
              _3789 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_3759) + (int)(36)))];
              _3790 = _3789.x;
              _3791 = _3789.y;
              _3792 = _3789.z;
              _3799 = (int)(floor(((_3779 + _3204) * _3765) + _3790));
              _3800 = (int)(floor(((_3780 + _3205) * _3765) + _3791));
              _3801 = (int)(floor(((_3781 + _3206) * _3765) + _3792));
              if (!and(and(and(((int)_3799 >= (int)((int)(_3762 + -63.0f))), ((int)_3799 < (int)((int)(_3762 + 63.0f)))), and(((int)_3800 >= (int)((int)(_3763 + -31.0f))), ((int)_3800 < (int)((int)(_3763 + 31.0f))))), and(((int)_3801 >= (int)((int)(_3764 + -63.0f))), ((int)_3801 < (int)((int)(_3764 + 63.0f)))))) {
                _3814 = (int)(_3759) + (int)(1);
                if ((uint)_3814 < (uint)8) {
                  _3759 = _3814;
                  continue;
                } else {
                  _3817 = -10000;
                }
              } else {
                _3817 = _3759;
              }
              break;
              break;
            }
            if (!((uint)_3817 > (uint)3)) {
              _3821 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.x;
              _3822 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.y;
              _3823 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.z;
              _3828 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x;
              _3829 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y;
              _3830 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z;
              _3837 = 1.0f / ((float)((uint)((uint)(1) << (_3817 & 31))));
              _3841 = frac(((_3823 * _3206) + _3830) * _3837);
              // [sem: expr_sat]
              _3858 = saturate(1.0f - ((__3__36__0__1__g_skyVisibilityVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3((((_3821 * _3204) + _3828) * _3837), (((_3822 * _3205) + _3829) * _3837), (((((float)((uint)((uint)((uint)(_3817)) * (uint)(66)))) + 1.0f) + ((select((_3841 < 0.0f), 1.0f, 0.0f) + _3841) * 64.0f)) * 0.003787879f)), 0.0f)).x));
            } else {
              _3858 = 1.0f;  // [sem: expr_sat]
            }
            _3863 = (_3858 * _3754.x);
            _3864 = (_3858 * _3754.y);
            _3865 = (_3858 * _3754.z);
          } else {
            _3863 = 0.0f;
            _3864 = 0.0f;
            _3865 = 0.0f;
          }
        }
        _3870 = 0.7f / min(max(max(max(_3122, _3123), _3124), 0.01f), 0.7f);
        // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
        _3888 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, saturate(dot(float3(_3334, _3335, _3336), float3(_3211, _3212, _3213)))), (1.0f - _3202)), 0.0f);
        _3904 = _3203;
        _3905 = _3204;
        _3906 = _3205;
        _3907 = _3206;
        _3908 = _3207;
        _3909 = _3208;
        _3910 = _3209;
        _3911 = ((((_3888.x * ((((_3870 * _3122) + -0.04f) * _3096) + 0.04f)) + _3888.y) * _3863) + _3072);
        _3912 = ((((_3888.x * ((((_3870 * _3123) + -0.04f) * _3096) + 0.04f)) + _3888.y) * _3864) + _3073);
        _3913 = ((((_3888.x * ((((_3870 * _3124) + -0.04f) * _3096) + 0.04f)) + _3888.y) * _3865) + _3074);
        _3914 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
        _3915 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
        _3916 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      } else {
        _3904 = _3203;
        _3905 = _3204;
        _3906 = _3205;
        _3907 = _3206;
        _3908 = _3207;
        _3909 = _3208;
        _3910 = _3209;
        _3911 = _3072;
        _3912 = _3073;
        _3913 = _3074;
        _3914 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
        _3915 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
        _3916 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      }
    } else {
      _3904 = _631;
      _3905 = _632;
      _3906 = _633;
      _3907 = _634;
      _3908 = _2684.x;
      _3909 = _2684.y;
      _3910 = _2684.z;
      _3911 = 0.0f;
      _3912 = 0.0f;
      _3913 = 0.0f;
      _3914 = (_118.x * 4.0f);  // [sem: _3__36__0__0__g_character_load_derived]
      _3915 = (_118.y * 4.0f);  // [sem: _3__36__0__0__g_character_load_derived]
      _3916 = (_118.z * 4.0f);  // [sem: _3__36__0__0__g_character_load_derived]
    }
    // [sem: _3__36__0__0__g_texFroxelLight_sampleLod]
    _3918 = __3__36__0__0__g_texFroxelLight.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_2760, _2761, _2743), 0.0f);
    _3922 = 1.0f - _265;
    // [sem: _3__36__0__0__g_sceneSpecular_sampleLod]
    _3933 = __3__36__0__0__g_sceneSpecular.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y), 0.0f);
    _3940 = __3__36__0__0__g_baseColor.Load(int3(_3004, _3005, 0));  // [sem: _3__36__0__0__g_baseColor_load]
    _3946 = ((float)((uint)((uint)(((uint)((uint)(_3940.x)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _3949 = ((float)((uint)((uint)(_3940.x & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _3953 = ((float)((uint)((uint)(((uint)((uint)(_3940.y)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _3957 = saturate(_3946 * _3946);  // [sem: expr_sat]
    _3958 = saturate(_3949 * _3949);  // [sem: expr_sat]
    _3959 = saturate(_3953 * _3953);  // [sem: expr_sat]
    // [sem: _3__36__0__0__g_dlssRRNormalRoughnessOpaque_sampleLod]
    _3979 = __3__36__0__0__g_dlssRRNormalRoughnessOpaque.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_629, _630), 0.0f);
    _3985 = rsqrt(dot(float3(_3979.x, _3979.y, _3979.z), float3(_3979.x, _3979.y, _3979.z)));  // [sem: invLength]
    _3986 = _3985 * _3979.x;
    _3987 = _3985 * _3979.y;
    _3988 = _3985 * _3979.z;
    _3990 = rsqrt(dot(float3(_3905, _3906, _3907), float3(_3905, _3906, _3907)));  // [sem: invLength]
    _3998 = _3979.w * _3979.w;
    _3999 = abs(dot(float3(_3986, _3987, _3988), float3((-0.0f - (_3905 * _3990)), (-0.0f - (_3906 * _3990)), (-0.0f - (_3907 * _3990)))));
    _4000 = _3999 * _3999;
    _4001 = _4000 * _3999;
    _4003 = (_3998 * _3998) * _3998;
    _4030 = mad(0.04f, max(0.0f, ((1.0f / dot(float3(mad(-1.36772f, _4001, mad(3.59685f, _4000, 1.0f)), mad(9.22949f, _4001, mad(-16.3174f, _4000, 9.04401f)), mad(-20.2123f, _4001, mad(19.7886f, _4000, 5.56589f))), float3(1.0f, _3998, _4003))) * dot(float2(mad(3.32707f, _3999, 0.0365463f), mad(-9.04756f, _3999, 9.0632f)), float2(1.0f, _3998)))), max(0.0f, ((1.0f / dot(float3(mad(59.4188f, _4001, mad(2.92338f, _3999, 1.0f)), mad(222.592f, _4001, mad(-27.0302f, _3999, 20.3225f)), mad(316.627f, _4001, mad(626.13f, _3999, 121.563f))), float3(1.0f, _3998, _4003))) * dot(float2(mad(-1.28514f, _3999, 0.99044f), mad(-0.755907f, _3999, 1.29678f)), float2(1.0f, _3998)))));
    __3__38__0__1__g_dlssRRDiffuseAlbedoUAV[int2(_61, _62)] = float4(saturate(((_3958 * 0.33951f) + (_3957 * 0.61312f)) + (_3959 * 0.04737f)), saturate(((_3958 * 0.91636f) + (_3957 * 0.0702f)) + (_3959 * 0.01345f)), saturate(((_3958 * 0.10958f) + (_3957 * 0.02062f)) + (_3959 * 0.8698f)), 1.0f);
    __3__38__0__1__g_dlssRRSpecularAlbedoUAV[int2(_61, _62)] = float4(_4030, _4030, _4030, 1.0f);
    __3__38__0__1__g_dlssRRNormalRoughnessUAV[int2(_61, _62)] = float4(_3986, _3987, _3988, _3979.w);
    [branch]
    if (_579) {
      __3__38__0__1__g_depthOpaqueTintColorRefractedUAV[int2(_61, _62)] = int2(((int)min((uint)(16777215), (uint)(((int)((uint)((_3904 * 1.6777215e+07f) + 0.499999f)))))), ((int)((int)((int)(((int)((uint)((uint)(saturate(sqrt(saturate(_2099))) * 255.0f)) << 8)) & 65280) | (int)(((int)((uint)((uint)(saturate(sqrt(saturate(_2098))) * 255.0f)) << 16)) & 16711680)) | (int)(((int)((uint)(saturate(sqrt(saturate(_2100))) * 255.0f))) & 255)) | (int)((int)((uint)((uint)(saturate(select(_2967, 1.0f, 0.0f)) * 255.0f)) << 24))));
    }
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The direct beam's transmittance is converted to working space earlier in this shader, and the lit refraction result carrying it is converted a second time here; because the matrix rows sum to one that second pass only desaturates. On uses the single conversion, so low-sun light keeps the colour of the sky it arrives through, while every other term of the output is unchanged. Off is the exact vanilla double conversion. The gate is on the whole assignment because the in-scattering terms and the froxel term are summed in a single interleaved expression, so the second matrix application is not a separable sub-expression.
    _4112 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (((((((((min(60000.0f, _2676) * _3922) + _2377) + _2988) + 0.0f) + 0.0f) + ((_2098 * _320) * (((((_3911 + _3908) * _2971) + _2968) * _2966) + _2963))) + select(_251, (_3914 * _3918.x), 0.0f)) + (_3933.x * _321))) : (((((((((min(60000.0f, _2676) * _3922) + _2377) + (_2988 * 0.61312f)) + (_2989 * 0.33951f)) + (_2990 * 0.04737f)) + ((_2098 * _320) * (((((_3911 + _3908) * _2971) + _2968) * _2966) + _2963))) + select(_251, (_3914 * _3918.x), 0.0f)) + (_3933.x * _321)));
    _4113 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (((((((((min(60000.0f, _2677) * _3922) + _2378) + 0.0f) + _2989) + 0.0f) + ((_2099 * _320) * (((((_3912 + _3909) * _2972) + _2969) * _2966) + _2964))) + select(_251, (_3915 * _3918.y), 0.0f)) + (_3933.y * _321))) : (((((((((min(60000.0f, _2677) * _3922) + _2378) + (_2988 * 0.0702f)) + (_2989 * 0.91636f)) + (_2990 * 0.01345f)) + ((_2099 * _320) * (((((_3912 + _3909) * _2972) + _2969) * _2966) + _2964))) + select(_251, (_3915 * _3918.y), 0.0f)) + (_3933.y * _321)));
    _4114 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (((((((((min(60000.0f, _2678) * _3922) + _2379) + 0.0f) + 0.0f) + _2990) + ((_2100 * _320) * (((((_3913 + _3910) * _2973) + _2970) * _2966) + _2965))) + select(_251, (_3916 * _3918.z), 0.0f)) + (_3933.z * _321))) : (((((((((min(60000.0f, _2678) * _3922) + _2379) + (_2988 * 0.02062f)) + (_2989 * 0.10958f)) + (_2990 * 0.8698f)) + ((_2100 * _320) * (((((_3913 + _3910) * _2973) + _2970) * _2966) + _2965))) + select(_251, (_3916 * _3918.z), 0.0f)) + (_3933.z * _321)));
    // RenoDX: <<< [Patch: DirectLightMatrixFix]
    _4115 = 1.0f;  // [sem: _3__36__0__0__g_sceneColor_sampleLod_derived]
  }
  SV_Target.x = _4112;
  SV_Target.y = _4113;
  SV_Target.z = _4114;
  SV_Target.w = _4115;
  return SV_Target;
}
