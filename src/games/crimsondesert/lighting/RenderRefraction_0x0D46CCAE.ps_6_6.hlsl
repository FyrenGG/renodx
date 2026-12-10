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
  int _594;
  int _595;
  int _596;
  float _627;
  float _628;
  float _629;
  float _630;
  float _631;
  float _632;
  int _884;
  float _920;
  float _921;
  float _922;
  float _923;
  int _924;
  int _963;
  float _999;
  float _1000;
  float _1001;
  float _1002;
  int _1003;
  int _1004;
  int _1005;
  int _1057;
  float _1094;
  float _1095;
  float _1096;
  float _1097;
  int _1098;
  int _1099;
  int _1145;
  float _1176;
  float _1177;
  float _1178;
  float _1179;
  int _1180;
  int _1181;
  float _1200;
  float _1272;
  float _1288;
  float _1289;
  float _1290;
  float _1312;
  float _1344;
  float _1368;
  float _1426;
  float _1526;
  float _1527;
  float _1528;
  int _1571;
  int _1629;
  int _1708;
  int _1766;
  int _1768;
  int _1826;
  int _1884;
  float _1932;
  float _1933;
  float _1934;
  float _1935;
  float _1947;
  float _1948;
  float _1949;
  float _1950;
  float _2053;
  float _2064;
  float _2377;
  float _2378;
  float _2379;
  float _2501;
  float _2521;
  float _2522;
  float _2523;
  float _2524;
  float _2538;
  float _2539;
  float _2540;
  float _2545;
  float _2546;
  float _2547;
  float _2580;
  float _2634;
  float _2740;
  float _2741;
  float _2742;
  float _2847;
  float _2848;
  float _2849;
  float _2850;
  float _2905;
  float _2906;
  float _2907;
  float _2918;
  float _2919;
  float _2920;
  float _2961;
  float _2983;
  float _3032;
  float _3033;
  float _3034;
  bool _3043;
  float _3044;
  float _3045;
  float _3046;
  float _3047;
  float _3075;
  float _3076;
  float _3077;
  int _3078;
  int _3079;
  int _3080;
  float _3170;
  float _3171;
  float _3205;
  float _3206;
  float _3207;
  float _3208;
  bool _3209;
  float _3210;
  float _3211;
  float _3212;
  float _3213;
  float _3214;
  float _3215;
  float _3230;
  float _3231;
  float _3232;
  float _3310;
  float _3311;
  float _3312;
  float _3440;
  float _3441;
  float _3442;
  float _3443;
  float _3444;
  float _3445;
  float _3446;
  float _3447;
  float _3448;
  float _3449;
  float _3450;
  float _3451;
  int _3466;
  int _3731;
  float _3732;
  float _3733;
  float _3734;
  float _3735;
  float _3736;
  float _3737;
  int _3768;
  float _3786;
  int _3787;
  float _3832;
  float _3833;
  float _3834;
  float _3835;
  float _3861;
  float _3862;
  float _3863;
  float _3864;
  float _3865;
  float _3866;
  float _3867;
  float _3868;
  float _3890;
  float _3899;
  float _3900;
  float _3901;
  float _3902;
  float _3960;
  float _3961;
  float _3962;
  int _3997;
  int _4055;
  float _4096;
  float _4101;
  float _4102;
  float _4103;
  float _4142;
  float _4143;
  float _4144;
  float _4145;
  float _4146;
  float _4147;
  float _4148;
  float _4149;
  float _4150;
  float _4151;
  float _4256;
  float _4257;
  float _4258;
  float _4259;
  float _4272;
  float _4273;
  float _4274;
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
  float _372;
  float _376;
  float _380;
  float _384;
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
  uint _570;
  bool _577;
  uint2 _586;
  float _599;
  float _601;
  float _603;
  float _604;
  float _620;
  float4 _643;
  float _648;
  float _661;
  float _662;
  float _663;
  float _664;
  float _665;
  float _666;
  float _679;
  float _680;
  float _681;
  float _694;
  float _695;
  float _696;
  float _698;
  float _699;
  float _700;
  float _701;
  float _702;
  float _703;
  float _704;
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
  float _736;
  int _738;
  float _739;
  float _741;
  uint _751;
  uint _759;
  uint _767;
  uint _775;
  uint _783;
  uint _791;
  uint _799;
  uint _807;
  uint _815;
  uint _823;
  uint _831;
  uint _839;
  uint _847;
  uint _855;
  uint _863;
  uint _871;
  bool _873;
  float _899;
  float _900;
  float _901;
  float _902;
  bool _913;
  float _926;
  float _927;
  float _928;
  float _930;
  float _931;
  float _932;
  float _934;
  float _935;
  float _936;
  float _938;
  float _939;
  float _940;
  float _952;
  float _978;
  float _979;
  bool _990;
  bool _1006;
  float _1009;
  float _1010;
  float _1011;
  float _1013;
  float _1014;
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
  float _1032;
  float _1033;
  float _1034;
  float _1046;
  float _1058;
  float _1059;
  float _1066;
  float _1068;
  float _1072;
  float _1073;
  float _1074;
  float _1075;
  bool _1086;
  float _1101;
  float _1102;
  float _1103;
  float _1104;
  float _1105;
  float _1106;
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
  float _1134;
  float _1156;
  float _1157;
  bool _1168;
  float _1184;
  float _1185;
  float _1202;
  float _1203;
  float _1204;
  float _1206;
  float _1207;
  float _1208;
  float _1210;
  float _1211;
  float _1212;
  float _1214;
  float _1215;
  float _1216;
  float _1220;
  float _1224;
  float _1228;
  float _1243;
  float4 _1247;
  float _1252;
  float _1257;
  float _1259;
  float _1266;
  float _1275;
  bool _1276;
  float _1279;
  float _1282;
  float _1283;
  float _1285;
  float _1286;
  float _1293;
  float _1297;
  float _1299;
  float _1303;
  float _1304;
  float _1307;
  float _1314;
  float _1319;
  float _1321;
  float _1329;
  float _1331;
  float _1335;
  float _1336;
  float _1339;
  float _1346;
  float _1351;
  float _1353;
  float _1359;
  float _1360;
  float _1361;
  float _1362;
  float _1370;
  float _1371;
  float _1377;
  float _1382;
  float _1384;
  float _1388;
  float _1396;
  float _1403;
  float2 _1431;
  int _1435;
  float _1448;
  float _1449;
  float _1453;
  float _1455;
  float _1471;
  float _1472;
  float _1473;
  float _1492;
  float _1494;
  float _1499;
  float _1507;
  float _1511;
  float _1514;
  float _1520;
  float _1541;
  float _1542;
  float _1550;
  float _1552;
  float _1559;
  float _1561;
  float _1563;
  float _1565;
  float _1567;
  float _1569;
  float4 _1573;
  float _1574;
  float _1575;
  float _1576;
  float _1577;
  float _1591;
  float _1592;
  float _1593;
  float4 _1601;
  float _1602;
  float _1603;
  float _1604;
  int _1611;
  int _1612;
  int _1613;
  int _1626;
  float _1633;
  float _1634;
  float _1635;
  float _1640;
  float _1641;
  float _1642;
  float _1643;
  float _1644;
  float _1645;
  float _1649;
  float _1650;
  float _1651;
  float _1653;
  float _1662;
  float4 _1665;
  float4 _1671;
  float _1687;
  float _1690;
  float _1692;
  float _1693;
  float _1694;
  int _1704;
  float4 _1710;
  float _1711;
  float _1712;
  float _1713;
  float _1714;
  float _1728;
  float _1729;
  float _1730;
  float4 _1738;
  float _1739;
  float _1740;
  float _1741;
  int _1748;
  int _1749;
  int _1750;
  int _1763;
  float _1774;
  float _1775;
  float _1776;
  float _1778;
  float _1787;
  float4 _1788;
  float4 _1793;
  float _1809;
  float _1812;
  float _1814;
  float _1815;
  float _1816;
  float4 _1828;
  float _1829;
  float _1830;
  float _1831;
  float _1832;
  float _1846;
  float _1847;
  float _1848;
  float4 _1856;
  float _1857;
  float _1858;
  float _1859;
  int _1866;
  int _1867;
  int _1868;
  int _1881;
  float _1888;
  float _1889;
  float _1890;
  float _1892;
  float _1901;
  float4 _1902;
  float4 _1907;
  float _1923;
  float _1926;
  float _1936;
  float _1952;
  float _1953;
  float _1954;
  float _1955;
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
  float _1988;
  float _1989;
  float _1990;
  float _1992;
  float _1993;
  float _1994;
  float _1997;
  float _1998;
  float _1999;
  float _2027;
  float _2028;
  float _2029;
  float _2035;
  float _2065;
  float _2075;
  float _2076;
  float _2077;
  float _2078;
  float _2092;
  float _2096;
  float _2097;
  float _2098;
  float _2108;
  float _2109;
  float _2110;
  float _2112;
  float _2113;
  float _2114;
  float _2115;
  float _2116;
  float _2117;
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
  int _2392;
  int _2393;
  int _2396;
  float _2403;
  int _2405;
  uint2 _2409;
  int _2416;
  uint _2424;
  int _2426;
  float2 _2436;
  float _2439;
  float _2440;
  float _2441;
  float _2442;
  float _2444;
  float _2445;
  float _2446;
  float _2447;
  int _2449;
  int _2450;
  int _2452;
  int _2453;
  float _2460;
  float _2461;
  float _2467;
  float _2468;
  float _2469;
  float _2471;
  float _2472;
  float _2473;
  float _2474;
  float _2478;
  float _2479;
  float _2480;
  float _2482;
  float _2483;
  float _2484;
  float _2485;
  float _2488;
  float _2491;
  float _2494;
  float _2502;
  float _2526;
  float _2530;
  float _2548;
  float _2549;
  float _2550;
  float _2556;
  float _2557;
  float _2558;
  float _2559;
  float _2560;
  bool _2561;
  float _2565;
  float _2581;
  float _2582;
  float _2587;
  float _2591;
  float _2592;
  float _2593;
  float _2595;
  float _2596;
  float _2597;
  float _2598;
  float _2599;
  float _2601;
  float _2603;
  float _2608;
  float _2609;
  float _2611;
  float _2626;
  float _2646;
  float _2653;
  float _2654;
  float _2655;
  float _2656;
  float _2661;
  float _2662;
  float _2663;
  float _2664;
  float _2666;
  float _2667;
  float _2668;
  float _2669;
  float _2673;
  float _2674;
  float _2675;
  float _2677;
  float _2678;
  float _2679;
  float _2680;
  float _2683;
  float _2686;
  float _2689;
  float _2691;
  float _2692;
  float _2693;
  float _2694;
  float _2701;
  float _2704;
  float _2712;
  bool _2715;
  bool _2716;
  bool _2717;
  bool _2718;
  float _2734;
  float _2743;
  float _2744;
  float _2745;
  float _2746;
  float _2750;
  float _2751;
  float _2752;
  float _2753;
  float _2755;
  float _2760;
  float _2764;
  float _2765;
  float _2766;
  float _2770;
  float _2774;
  float _2789;
  float _2793;
  float _2803;
  float _2807;
  float _2817;
  float _2825;
  float _2829;
  float _2830;
  float _2831;
  float _2839;
  float _2852;
  float _2853;
  float _2854;
  float _2855;
  float _2856;
  float _2857;
  float _2858;
  float _2860;
  float _2861;
  float _2862;
  float _2863;
  float _2865;
  float _2867;
  float _2869;
  float _2873;
  float _2874;
  float _2876;
  float _2890;
  float _2897;
  float4 _2926;
  float _2935;
  float _2937;
  float _2939;
  float _2940;
  float _2962;
  float _2985;
  float _2986;
  float _2987;
  float _3002;
  float _3003;
  float4 _3005;
  float4 _3010;
  float _3016;
  float _3020;
  float _3021;
  float _3022;
  float _3023;
  bool _3037;
  int _3062;
  int _3063;
  float _3065;
  float _3066;
  float _3067;
  int _3072;
  int _3081;
  float _3084;
  float _3090;
  float _3092;
  float _3096;
  bool _3097;
  float _3098;
  float _3106;
  float _3107;
  float _3108;
  float _3110;
  bool _3111;
  int _3113;
  int _3115;
  int _3116;
  uint _3138;
  int _3139;
  int _3141;
  float _3153;
  float _3156;
  float _3161;
  float _3162;
  float _3174;
  float _3175;
  float4 _3177;
  float4 _3182;
  float _3219;
  int _3247;
  int _3248;
  uint _3250;
  float _3283;
  float _3284;
  float _3285;
  float _3286;
  float _3299;
  float _3300;
  float _3301;
  float _3302;
  float _3305;
  float _3314;
  float _3316;
  uint4 _3317;
  float _3324;
  float _3327;
  float _3331;
  float _3334;
  float _3338;
  float _3342;
  float _3343;
  float _3344;
  float _3360;
  float _3361;
  float _3362;
  bool _3365;
  float _3381;
  float _3382;
  float _3383;
  float _3385;
  float _3391;
  float _3392;
  float _3393;
  float _3401;
  float _3408;
  float _3431;
  float _3432;
  float _3433;
  float _3435;
  uint _3471;
  float _3472;
  float _3483;
  float _3484;
  float _3489;
  float _3505;
  float _3506;
  float _3516;
  float _3519;
  float _3526;
  float _3529;
  float _3532;
  float _3533;
  float _3535;
  float _3538;
  float _3539;
  float _3540;
  float _3541;
  float _3550;
  float _3554;
  float _3558;
  float _3560;
  float _3561;
  float _3562;
  float _3563;
  float _3568;
  float _3572;
  float _3573;
  float _3574;
  float _3579;
  float _3592;
  float _3594;
  float _3596;
  float _3598;
  float _3600;
  float _3602;
  float _3606;
  float _3609;
  float _3615;
  float _3617;
  float _3618;
  float _3619;
  float _3620;
  float _3622;
  float _3623;
  float _3624;
  float _3625;
  float _3627;
  float _3628;
  float _3629;
  float _3630;
  float _3632;
  float _3633;
  float _3634;
  float _3635;
  float _3647;
  float _3651;
  float _3655;
  float _3656;
  float _3657;
  float _3673;
  float _3674;
  float _3675;
  float _3676;
  float _3680;
  float _3681;
  float _3693;
  float _3694;
  float _3700;
  float _3701;
  float _3710;
  float _3712;
  float _3714;
  float _3715;
  float _3722;
  float _3729;
  float _3738;
  uint _3746;
  float _3750;
  float _3752;
  float _3754;
  float _3759;
  bool _3765;
  int _3766;
  float _3778;
  bool _3792;
  float _3794;
  float _3795;
  float _3796;
  float _3803;
  float _3815;
  float _3816;
  float _3822;
  float _3837;
  float _3843;
  float _3855;
  float _3856;
  float _3869;
  bool _3877;
  float _3882;
  float _3883;
  float _3884;
  float _3885;
  float _3886;
  int _3887;
  float _3908;
  float _3909;
  float _3910;
  float _3922;
  float _3923;
  float _3924;
  float _3927;
  float _3928;
  float _3939;
  bool _3955;
  float _3974;
  float4 _3984;
  float4 _3992;
  float4 _3999;
  float _4000;
  float _4001;
  float _4002;
  float _4003;
  float _4017;
  float _4018;
  float _4019;
  float4 _4027;
  float _4028;
  float _4029;
  float _4030;
  int _4037;
  int _4038;
  int _4039;
  int _4052;
  float _4059;
  float _4060;
  float _4061;
  float _4066;
  float _4067;
  float _4068;
  float _4075;
  float _4079;
  float _4108;
  float2 _4126;
  float4 _4153;
  float _4157;
  float4 _4171;
  float _4262;
  float _4275;
  float _4276;
  float _4277;
  float _4278;
  float _4279;
  float _4280;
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
    _4256 = _128.x;
    _4257 = _128.y;
    _4258 = _128.z;
    _4259 = _128.w;  // [sem: _3__36__0__0__g_sceneColor_sampleLod_derived]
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
    _372 = mad(_357, _66, (_352 * _64));
    _376 = mad(_358, _66, (_353 * _64));
    _380 = mad(_359, _66, (_354 * _64));
    _384 = mad(_360, _66, (_355 * _64));
    _386 = mad(_365, _350, _384) + _370;
    _387 = (mad(_362, _350, _372) + _367) / _386;
    _388 = (mad(_363, _350, _376) + _368) / _386;
    _389 = (mad(_364, _350, _380) + _369) / _386;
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
    _570 = __3__36__0__0__g_depthOpaque.Load(int3(((int)(select(((_550 & 1) == 0), _556, (1.0f - _556)) * _338)), ((int)(select(((_551 & 1) == 0), _557, (1.0f - _557)) * _339)), 0));
    _577 = (_123 == 24);
    [branch]
    if (_577) {
      _586 = __3__36__0__0__g_waterNormalDepth.Load(int3(((int)((_534 * _338) + 0.5f)), ((int)((_535 * _339) + 0.5f)), 0));
      _594 = select(and((_586.x != 0), (_586.y != 0)), _586.y, _570.x);
      _595 = _586.x;  // [sem: _3__36__0__0__g_waterNormalDepth_load_derived]
      _596 = _586.y;  // [sem: _3__36__0__0__g_waterNormalDepth_load_derived]
    } else {
      _594 = _570.x;
      _595 = 0;  // [sem: _3__36__0__0__g_waterNormalDepth_load_derived]
      _596 = 0;  // [sem: _3__36__0__0__g_waterNormalDepth_load_derived]
    }
    _599 = ((float)((uint)((uint)(_594 & 16777215)))) * 5.960465e-08f;
    _601 = (_534 * 2.0f) + -1.0f;
    _603 = 1.0f - (_535 * 2.0f);
    _604 = max(1e-07f, _599);
    _620 = mad(_365, _604, mad(_360, _603, (_601 * _355))) + _370;
    if (!(!(_599 >= _61.x))) {
      _627 = TEXCOORD.x;
      _628 = TEXCOORD.y;
      _629 = _349;
      _630 = _387;
      _631 = _388;
      _632 = _389;
    } else {
      _627 = _534;
      _628 = _535;
      _629 = _599;
      _630 = ((mad(_362, _604, mad(_357, _603, (_601 * _352))) + _367) / _620);
      _631 = ((mad(_363, _604, mad(_358, _603, (_601 * _353))) + _368) / _620);
      _632 = ((mad(_364, _604, mad(_359, _603, (_601 * _354))) + _369) / _620);
    }
    _643 = __3__36__0__0__g_extinction.Load(int3(_58, _59, 0));  // [sem: _3__36__0__0__g_extinction_load]
    _648 = _643.w * 10.0f;  // [sem: _3__36__0__0__g_extinction_load_derived]
    _661 = _648 / (((max(0.001f, _643.x) + -1.0f) * _245) + 1.0f);
    _662 = _648 / (((max(0.001f, _643.y) + -1.0f) * _245) + 1.0f);
    _663 = _648 / (((max(0.001f, _643.z) + -1.0f) * _245) + 1.0f);
    _664 = _661 * _643.x;
    _665 = _662 * _643.y;
    _666 = _663 * _643.z;
    _679 = ((_662 * 0.33951f) + (_661 * 0.61312f)) + (_663 * 0.04737f);
    _680 = ((_662 * 0.91636f) + (_661 * 0.0702f)) + (_663 * 0.01345f);
    _681 = ((_662 * 0.10958f) + (_661 * 0.02062f)) + (_663 * 0.8698f);
    _694 = ((_665 * 0.33951f) + (_664 * 0.61312f)) + (_666 * 0.04737f);
    _695 = ((_665 * 0.91636f) + (_664 * 0.0702f)) + (_666 * 0.01345f);
    _696 = ((_665 * 0.10958f) + (_664 * 0.02062f)) + (_666 * 0.8698f);
    _698 = _viewPos.x;
    _699 = _viewPos.y;
    _700 = -0.0f - _699;
    _701 = _viewPos.z;
    _702 = _111 - _698;
    _703 = _112 - _699;
    _704 = _113 - _701;
    _706 = _dynmaicShadowSizeAndInvSize.y;
    _707 = _dynmaicShadowSizeAndInvSize.z;
    _708 = _dynmaicShadowSizeAndInvSize.w;
    _710 = _dynamicShadowProjRelativeTexScale[1][0].x;
    _711 = _dynamicShadowProjRelativeTexScale[1][1].x;
    _712 = _dynamicShadowProjRelativeTexScale[1][2].x;
    _714 = _dynamicShadowProjRelativeTexScale[1][0].y;
    _715 = _dynamicShadowProjRelativeTexScale[1][1].y;
    _716 = _dynamicShadowProjRelativeTexScale[1][2].y;
    _718 = _dynamicShadowProjRelativeTexScale[1][0].z;
    _719 = _dynamicShadowProjRelativeTexScale[1][1].z;
    _720 = _dynamicShadowProjRelativeTexScale[1][2].z;
    _722 = _dynamicShadowProjRelativeTexScale[1][0].w;
    _723 = _dynamicShadowProjRelativeTexScale[1][1].w;
    _724 = _dynamicShadowProjRelativeTexScale[1][2].w;
    _736 = mad(_720, _704, mad(_716, _703, (_712 * _702))) + _724;
    _738 = _frameNumber.x;
    _739 = (float)((uint)((uint)(_59)));
    _741 = (float)((uint)((uint)(_58)));
    _751 = (uint)((uint)((((int)((uint)((uint)((uint)(_738)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_738)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_738)) >> 5) + (int)(-939442524)))) + (uint)((uint)((_338 * _739) + _741));
    _759 = (uint)((uint)((((int)((uint)((uint)((uint)(_751)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_751)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_751)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_738));
    _767 = (uint)((uint)((((int)((uint)((uint)((uint)(_759)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_759)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_759)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_751));
    _775 = (uint)((uint)((((int)((uint)((uint)((uint)(_767)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_767)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_767)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_759));
    _783 = (uint)((uint)((((int)((uint)((uint)((uint)(_775)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_775)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_775)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_767));
    _791 = (uint)((uint)((((int)((uint)((uint)((uint)(_783)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_783)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_783)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_775));
    _799 = (uint)((uint)((((int)((uint)((uint)((uint)(_791)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_791)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_791)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_783));
    _807 = (uint)((uint)((((int)((uint)((uint)((uint)(_799)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_799)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_799)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_791));
    _815 = (uint)((uint)((((int)((uint)((uint)((uint)(_807)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_807)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_807)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_799));
    _823 = (uint)((uint)((((int)((uint)((uint)((uint)(_815)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_815)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_815)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_807));
    _831 = (uint)((uint)((((int)((uint)((uint)((uint)(_823)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_823)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_823)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_815));
    _839 = (uint)((uint)((((int)((uint)((uint)((uint)(_831)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_831)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_831)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_823));
    _847 = (uint)((uint)((((int)((uint)((uint)((uint)(_839)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_839)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_839)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_831));
    _855 = (uint)((uint)((((int)((uint)((uint)((uint)(_847)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_847)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_847)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_839));
    _863 = (uint)((uint)((((int)((uint)((uint)((uint)(_855)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_855)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_855)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_847));
    _871 = (uint)((uint)((((int)((uint)((uint)((uint)(_863)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_863)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_863)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_855));
    _873 = ((_863 & 16777215) == 0);
    if (_873) {
      _884 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_871)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_871)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_871)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_863))));
    } else {
      _884 = _863;
    }
    _899 = (mad(_718, _704, mad(_714, _703, (_710 * _702))) + _722) + (((_707 * 9.834767e-08f) * ((float)((uint)((uint)(((int)((uint)((uint)(_884)) * (uint)(48271))) & 16777215))))) - (_707 * 0.82500005f));
    _900 = (mad(_719, _704, mad(_715, _703, (_711 * _702))) + _723) + (((_708 * 9.834767e-08f) * ((float)((uint)((uint)(((int)((uint)((uint)(_884)) * (uint)(-1964877855))) & 16777215))))) - (_708 * 0.82500005f));
    _901 = 4.0f / _706;
    _902 = 1.0f - _901;
    if (!or(or((!(_899 >= _901)), (!(_899 <= _902))), (!(_900 <= _902)))) {
      _913 = and((_736 >= -1.0f), and((_736 <= 1.0f), (_900 >= _901)));
      _920 = select(_913, _899, 0.0f);
      _921 = select(_913, _900, 0.0f);
      _922 = select(_913, _736, 0.0f);
      _923 = select(_913, 2e-05f, 0.0f);
      _924 = ((int)(uint)(_913));
    } else {
      _920 = 0.0f;
      _921 = 0.0f;
      _922 = 0.0f;
      _923 = 0.0f;
      _924 = 0;
    }
    _926 = _dynamicShadowProjRelativeTexScale[0][0].x;
    _927 = _dynamicShadowProjRelativeTexScale[0][1].x;
    _928 = _dynamicShadowProjRelativeTexScale[0][2].x;
    _930 = _dynamicShadowProjRelativeTexScale[0][0].y;
    _931 = _dynamicShadowProjRelativeTexScale[0][1].y;
    _932 = _dynamicShadowProjRelativeTexScale[0][2].y;
    _934 = _dynamicShadowProjRelativeTexScale[0][0].z;
    _935 = _dynamicShadowProjRelativeTexScale[0][1].z;
    _936 = _dynamicShadowProjRelativeTexScale[0][2].z;
    _938 = _dynamicShadowProjRelativeTexScale[0][0].w;
    _939 = _dynamicShadowProjRelativeTexScale[0][1].w;
    _940 = _dynamicShadowProjRelativeTexScale[0][2].w;
    _952 = mad(_936, _704, mad(_932, _703, (_928 * _702))) + _940;
    if (_873) {
      _963 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_871)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_871)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_871)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_863))));
    } else {
      _963 = _863;
    }
    _978 = (mad(_934, _704, mad(_930, _703, (_926 * _702))) + _938) + (((_707 * 1.9669534e-07f) * ((float)((uint)((uint)(((int)((uint)((uint)(_963)) * (uint)(48271))) & 16777215))))) - (_707 * 1.6500001f));
    _979 = (mad(_935, _704, mad(_931, _703, (_927 * _702))) + _939) + (((_708 * 1.9669534e-07f) * ((float)((uint)((uint)(((int)((uint)((uint)(_963)) * (uint)(-1964877855))) & 16777215))))) - (_708 * 1.6500001f));
    if (!or(or((!(_978 >= _901)), (!(_978 <= _902))), (!(_979 <= _902)))) {
      _990 = and((_952 >= -1.0f), and((_952 <= 1.0f), (_979 >= _901)));
      _999 = select(_990, _978, _920);
      _1000 = select(_990, _979, _921);
      _1001 = select(_990, _952, _922);
      _1002 = select(_990, 5e-06f, _923);
      _1003 = select(_990, 1, _924);
      _1004 = select(_990, 1, _924);
      _1005 = select(_990, 0, _924);
    } else {
      _999 = _920;
      _1000 = _921;
      _1001 = _922;
      _1002 = _923;
      _1003 = _924;
      _1004 = _924;
      _1005 = _924;
    }
    _1006 = (_1004 == 0);
    [branch]
    if (_1006) {
      _1009 = _shadowSizeAndInvSize.y;
      _1010 = _shadowSizeAndInvSize.z;
      _1011 = _shadowSizeAndInvSize.w;
      _1013 = _staticShadowPosition[1].x;
      _1014 = _staticShadowPosition[1].y;
      _1015 = _staticShadowPosition[1].z;
      _1016 = _111 - _1013;
      _1017 = _112 - _1014;
      _1018 = _113 - _1015;
      _1020 = _shadowProjRelativeTexScale[1][0].x;
      _1021 = _shadowProjRelativeTexScale[1][1].x;
      _1022 = _shadowProjRelativeTexScale[1][2].x;
      _1024 = _shadowProjRelativeTexScale[1][0].y;
      _1025 = _shadowProjRelativeTexScale[1][1].y;
      _1026 = _shadowProjRelativeTexScale[1][2].y;
      _1028 = _shadowProjRelativeTexScale[1][0].z;
      _1029 = _shadowProjRelativeTexScale[1][1].z;
      _1030 = _shadowProjRelativeTexScale[1][2].z;
      _1032 = _shadowProjRelativeTexScale[1][0].w;
      _1033 = _shadowProjRelativeTexScale[1][1].w;
      _1034 = _shadowProjRelativeTexScale[1][2].w;
      _1046 = mad(_1030, _1018, mad(_1026, _1017, (_1022 * _1016))) + _1034;
      if (_873) {
        _1057 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_871)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_871)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_871)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_863))));
      } else {
        _1057 = _863;
      }
      _1058 = _1010 * 2.0f;
      _1059 = _1011 * 2.0f;
      _1066 = _1010 * 2.3841858e-07f;
      _1068 = _1011 * 2.3841858e-07f;
      _1072 = (mad(_1028, _1018, mad(_1024, _1017, (_1020 * _1016))) + _1032) + ((((float)((uint)((uint)(((int)((uint)((uint)(_1057)) * (uint)(48271))) & 16777215)))) * _1066) - _1058);
      _1073 = (mad(_1029, _1018, mad(_1025, _1017, (_1021 * _1016))) + _1033) + ((((float)((uint)((uint)(((int)((uint)((uint)(_1057)) * (uint)(-1964877855))) & 16777215)))) * _1068) - _1059);
      _1074 = 2.0f / _1009;
      _1075 = 1.0f - _1074;
      if (!or(or((!(_1072 >= _1074)), (!(_1072 <= _1075))), (!(_1073 <= _1075)))) {
        _1086 = and((_1046 >= 0.0001f), and((_1046 <= 1.0f), (_1073 >= _1074)));
        _1094 = select(_1086, _1072, _999);
        _1095 = select(_1086, _1073, _1000);
        _1096 = select(_1086, _1046, _1001);
        _1097 = select(_1086, 0.0002f, _1002);
        _1098 = select(_1086, 1, _1003);
        _1099 = select(_1086, 1, _1005);
      } else {
        _1094 = _999;
        _1095 = _1000;
        _1096 = _1001;
        _1097 = _1002;
        _1098 = _1003;
        _1099 = _1005;
      }
      _1101 = _staticShadowPosition[0].x;
      _1102 = _staticShadowPosition[0].y;
      _1103 = _staticShadowPosition[0].z;
      _1104 = _111 - _1101;
      _1105 = _112 - _1102;
      _1106 = _113 - _1103;
      _1108 = _shadowProjRelativeTexScale[0][0].x;
      _1109 = _shadowProjRelativeTexScale[0][1].x;
      _1110 = _shadowProjRelativeTexScale[0][2].x;
      _1112 = _shadowProjRelativeTexScale[0][0].y;
      _1113 = _shadowProjRelativeTexScale[0][1].y;
      _1114 = _shadowProjRelativeTexScale[0][2].y;
      _1116 = _shadowProjRelativeTexScale[0][0].z;
      _1117 = _shadowProjRelativeTexScale[0][1].z;
      _1118 = _shadowProjRelativeTexScale[0][2].z;
      _1120 = _shadowProjRelativeTexScale[0][0].w;
      _1121 = _shadowProjRelativeTexScale[0][1].w;
      _1122 = _shadowProjRelativeTexScale[0][2].w;
      _1134 = mad(_1118, _1106, mad(_1114, _1105, (_1110 * _1104))) + _1122;
      if (_873) {
        _1145 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_871)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_871)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_871)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_863))));
      } else {
        _1145 = _863;
      }
      _1156 = (mad(_1116, _1106, mad(_1112, _1105, (_1108 * _1104))) + _1120) + ((((float)((uint)((uint)(((int)((uint)((uint)(_1145)) * (uint)(48271))) & 16777215)))) * _1066) - _1058);
      _1157 = (mad(_1117, _1106, mad(_1113, _1105, (_1109 * _1104))) + _1121) + ((((float)((uint)((uint)(((int)((uint)((uint)(_1145)) * (uint)(-1964877855))) & 16777215)))) * _1068) - _1059);
      if (!or(or((!(_1156 >= _1074)), (!(_1156 <= _1075))), (!(_1157 <= _1075)))) {
        _1168 = and((_1134 >= 0.0001f), and((_1134 <= 1.0f), (_1157 >= _1074)));
        _1176 = select(_1168, _1156, _1094);
        _1177 = select(_1168, _1157, _1095);
        _1178 = select(_1168, _1134, _1096);
        _1179 = select(_1168, 0.0002f, _1097);
        _1180 = select(_1168, 1, _1098);
        _1181 = select(_1168, 0, _1099);
      } else {
        _1176 = _1094;
        _1177 = _1095;
        _1178 = _1096;
        _1179 = _1097;
        _1180 = _1098;
        _1181 = _1099;
      }
    } else {
      _1176 = _999;
      _1177 = _1000;
      _1178 = _1001;
      _1179 = _1002;
      _1180 = _1003;
      _1181 = _1005;
    }
    [branch]
    if (!(_1180 == 0)) {
      _1184 = _1178 - _1179;
      _1185 = (float)((uint)((uint)(_1181)));
      if (_1006) {
        _1200 = saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1176, _1177, _1185), _1184)).x));
      } else {
        _1200 = saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1176, _1177, _1185), _1184)).x));
      }
    } else {
      _1200 = 1.0f;  // [sem: expr_sat]
    }
    _1202 = _terrainShadowProjRelativeTexScale[0].x;
    _1203 = _terrainShadowProjRelativeTexScale[1].x;
    _1204 = _terrainShadowProjRelativeTexScale[2].x;
    _1206 = _terrainShadowProjRelativeTexScale[0].y;
    _1207 = _terrainShadowProjRelativeTexScale[1].y;
    _1208 = _terrainShadowProjRelativeTexScale[2].y;
    _1210 = _terrainShadowProjRelativeTexScale[0].z;
    _1211 = _terrainShadowProjRelativeTexScale[1].z;
    _1212 = _terrainShadowProjRelativeTexScale[2].z;
    _1214 = _terrainShadowProjRelativeTexScale[0].w;
    _1215 = _terrainShadowProjRelativeTexScale[1].w;
    _1216 = _terrainShadowProjRelativeTexScale[2].w;
    _1220 = mad(_1210, _704, mad(_1206, _703, (_1202 * _702))) + _1214;
    _1224 = mad(_1211, _704, mad(_1207, _703, (_1203 * _702))) + _1215;
    _1228 = mad(_1212, _704, mad(_1208, _703, (_1204 * _702))) + _1216;
    if (saturate(_1220) == _1220) {
      if (and((_1228 >= 0.0001f), and((_1228 <= 1.0f), (saturate(_1224) == _1224)))) {
        _1243 = frac((_1220 * 1024.0f) + -0.5f);
        _1247 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_1220, _1224));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
        _1252 = _1228 + -0.005f;
        _1257 = select((_1247.w > _1252), 1.0f, 0.0f);
        _1259 = select((_1247.x > _1252), 1.0f, 0.0f);
        _1266 = ((select((_1247.z > _1252), 1.0f, 0.0f) - _1257) * _1243) + _1257;
        _1272 = saturate((((((select((_1247.y > _1252), 1.0f, 0.0f) - _1259) * _1243) + _1259) - _1266) * frac((_1224 * 1024.0f) + -0.5f)) + _1266);
      } else {
        _1272 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _1272 = 1.0f;  // [sem: expr_sat]
    }
    _1275 = _sunDirection.y;
    _1276 = (_1275 > 0.0f);
    bool __branch_chain_1271;
    if (_1276) {
      __branch_chain_1271 = true;
    } else {
      _1279 = _moonDirection.y;
      if (_1275 > _1279) {
        __branch_chain_1271 = true;
      } else {
        __branch_chain_1271 = false;
      }
    }
    if (__branch_chain_1271) {
      _1282 = _sunDirection.x;
      _1283 = _sunDirection.z;
      _1288 = _1282;
      _1289 = _1275;
      _1290 = _1283;
    } else {
      _1285 = _moonDirection.x;
      _1286 = _moonDirection.z;
      _1288 = _1285;
      _1289 = _1279;
      _1290 = _1286;
    }
    bool __defer_1287_1295 = false;
    if (_1276) {
      __defer_1287_1295 = true;
    } else {
      _1293 = _moonDirection.y;
      if (_1275 > _1293) {
        __defer_1287_1295 = true;
      } else {
        _1329 = _precomputedAmbient7.w;
        _1331 = _underwaterLightExtinction;
        if (!(_1331 == 0.0f)) {
          _1335 = _atmosphereSeaBaseline;
          _1336 = _underwaterExtinctionStartDepth;
          _1339 = _underwaterExtinctionEndDepth;
          _1344 = saturate(((_700 - _1336) + _1335) / (_1339 - _1336));  // [sem: expr_sat]
        } else {
          _1344 = 0.0f;  // [sem: expr_sat]
        }
        _1346 = _underwatertExtinctionScale.x;
        _1351 = _exposure0.x;
        _1353 = _inverseExposureBoostMax;
        _1359 = _moonDirection.x;
        _1360 = _moonDirection.z;
        _1361 = _sunDirection.x;
        _1362 = _sunDirection.z;
        _1368 = ((exp2(((-0.0f - ((_1331 * _1344) * _1346)) / min(_1353, max(1.0f, _1351))) * 1.442695f) * _1329) * (0.5f - (dot(float3(_1361, _1275, _1362), float3(_1359, _1293, _1360)) * 0.5f)));
      }
    }
    if (__defer_1287_1295) {
      _1297 = _precomputedAmbient7.y;
      _1299 = _underwaterLightExtinction;
      if (!(_1299 == 0.0f)) {
        _1303 = _atmosphereSeaBaseline;
        _1304 = _underwaterExtinctionStartDepth;
        _1307 = _underwaterExtinctionEndDepth;
        _1312 = saturate(((_700 - _1304) + _1303) / (_1307 - _1304));  // [sem: expr_sat]
      } else {
        _1312 = 0.0f;  // [sem: expr_sat]
      }
      _1314 = _underwatertExtinctionScale.x;
      _1319 = _exposure0.x;
      _1321 = _inverseExposureBoostMax;
      _1368 = (exp2(((-0.0f - ((_1299 * _1312) * _1314)) / min(_1321, max(1.0f, _1319))) * 1.442695f) * _1297);
    }
    _1370 = _earthRadius;
    _1371 = _1370 + _112;
    _1377 = sqrt(((_113 * _113) + (_111 * _111)) + (_1371 * _1371));
    _1382 = dot(float3((_111 / _1377), (_1371 / _1377), (_113 / _1377)), float3(_1288, _1289, _1290));
    _1384 = _atmosphereThickness;
    _1388 = min(max(((_1377 - _1370) / _1384), 16.0f), (_1384 + -16.0f));
    _1396 = max(_1388, 0.0f);
    _1403 = (-0.0f - sqrt((_1396 + (_1370 * 2.0f)) * _1396)) / (_1396 + _1370);
    if (_1382 > _1403) {
      _1426 = ((exp2(log2(saturate((_1382 - _1403) / (1.0f - _1403))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _1426 = ((exp2(log2(saturate((_1403 - _1382) / (_1403 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    _1431 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_1388 + -16.0f) / (_1384 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _1426), 0.0f);
    _1435 = _rayleighScatteringColor;
    _1448 = _mieAerosolDensity;
    _1449 = _mieAerosolAbsorption;
    _1453 = ((_1431.y * 2e-05f) * _1448) * (_1449 + 1.0f);
    _1455 = _ozoneRatio;
    _1471 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_1435)) >> 16) & 255)))) * 1.9607843e-07f) + (_1455 * 2.0556001e-06f)) * _1431.x) + _1453) * -1.442695f);
    _1472 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_1435)) >> 8) & 255)))) * 1.9607843e-07f) + (_1455 * 4.9788005e-06f)) * _1431.x) + _1453) * -1.442695f);
    _1473 = exp2(((((_1455 * 2.1360002e-07f) + (((float)((uint)((uint)(_1435 & 255)))) * 1.9607843e-07f)) * _1431.x) + _1453) * -1.442695f);
    _1492 = sqrt((_702 * _702) + (_704 * _704));
    _1494 = _cloudAltitude;
    _1499 = _1494 - (max(((_1492 * _1492) + -400000.0f), 0.0f) * 1e-06f);
    _1507 = _cloudThickness;
    _1511 = (_1507 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_1289 > 0.0f))) - (int)((int)(uint)((int)(_1289 < 0.0f)))))) * 0.5f))) + _1499;
    if (_112 < _1499) {
      _1514 = dot(float3(0.0f, 1.0f, 0.0f), float3(_1288, _1289, _1290));
      _1520 = select((abs(_1514) < 1e-08f), 1e+08f, ((_1511 - dot(float3(0.0f, 1.0f, 0.0f), float3(_111, _112, _113))) / _1514));
      _1526 = ((_1520 * _1288) + _111);
      _1527 = _1511;
      _1528 = ((_1520 * _1290) + _113);
    } else {
      _1526 = _111;
      _1527 = _112;
      _1528 = _113;
    }
    _1541 = _cloudScatteringCoefficient;
    _1542 = _distanceScale;
    _1550 = saturate(abs(_1289) * 4.0f);  // [sem: expr_sat]
    _1552 = (_1550 * _1550) * exp2(((_1542 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3((((_1526 - _698) * 5e-05f) + 0.5f), ((_1527 - _1494) / _1507), (((_1528 - _701) * 5e-05f) + 0.5f)), 0.0f)).x)) * (_1541 / _1542));
    _1559 = ((1.0f - _1552) * saturate(((_112 - _1494) - _1507) * 0.1f)) + _1552;
    _1561 = _cubemapViewPosRelative.w;
    _1563 = _1561 * (_1368 * min(_1200, _1272));
    _1565 = (_1563 * (((_1472 * 0.33951f) + (_1471 * 0.61312f)) + (_1473 * 0.04737f))) * _1559;
    _1567 = (_1563 * (((_1472 * 0.91636f) + (_1471 * 0.0702f)) + (_1473 * 0.01345f))) * _1559;
    _1569 = (_1563 * (((_1472 * 0.10958f) + (_1471 * 0.02062f)) + (_1473 * 0.8698f))) * _1559;
    _1571 = 0;
    while(true) {
      _1573 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1571) + (int)(20)))];
      _1574 = _1573.x;
      _1575 = _1573.y;
      _1576 = _1573.z;
      _1577 = _1573.w;
      _1591 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
      _1592 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
      _1593 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
      _1601 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1571) + (int)(36)))];
      _1602 = _1601.x;
      _1603 = _1601.y;
      _1604 = _1601.z;
      _1611 = (int)(floor(((_1591 + _104) * _1577) + _1602));
      _1612 = (int)(floor(((_1592 + _105) * _1577) + _1603));
      _1613 = (int)(floor(((_1593 + _106) * _1577) + _1604));
      if (!and(and(and(((int)_1611 >= (int)((int)(_1574 + -63.0f))), ((int)_1611 < (int)((int)(_1574 + 63.0f)))), and(((int)_1612 >= (int)((int)(_1575 + -31.0f))), ((int)_1612 < (int)((int)(_1575 + 31.0f))))), and(((int)_1613 >= (int)((int)(_1576 + -63.0f))), ((int)_1613 < (int)((int)(_1576 + 63.0f)))))) {
        _1626 = (int)(_1571) + (int)(1);
        if ((uint)_1626 < (uint)8) {
          _1571 = _1626;
          continue;
        } else {
          _1629 = -10000;
        }
      } else {
        _1629 = _1571;
      }
      break;
      break;
    }
    if ((uint)_1629 < (uint)3) {
      _1633 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.x;
      _1634 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.y;
      _1635 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.z;
      _1640 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x;
      _1641 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y;
      _1642 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z;
      _1643 = (_1633 * _104) + _1640;
      _1644 = (_1634 * _105) + _1641;
      _1645 = (_1635 * _106) + _1642;
      _1649 = 1.0f / ((float)((uint)((uint)(1) << (_1629 & 31))));
      _1650 = _1643 * _1649;
      _1651 = _1644 * _1649;
      _1653 = frac(_1645 * _1649);
      _1662 = ((((float)((uint)((uint)((uint)(_1629)) * (uint)(66)))) + 1.0f) + ((select((_1653 < 0.0f), 1.0f, 0.0f) + _1653) * 64.0f)) * 0.003787879f;
      _1665 = __3__36__0__1__g_indirectCacheVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1650, _1651, _1662), 0.0f);
      _1671 = __3__36__0__1__g_indirectCacheChromaVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1650, _1651, _1662), 0.0f);
      _1687 = (max(0.0f, ((sqrt(((_1665.y * _1665.y) + (_1665.z * _1665.z)) + (_1665.w * _1665.w)) * 1.0233277f) + (_1665.x * 0.88622755f))) * 1.3333309f) - (_1671.y * 0.5f);
      _1690 = _1687 - (_1671.x * 0.5f);
      _1692 = max(0.0f, (_1690 + _1671.x));
      _1693 = max(0.0f, (_1687 + _1671.y));
      _1694 = max(0.0f, _1690);
      [branch]
      if (and((_1671.z == 0.0f), and(and((_1692 == 0.0f), (_1693 == 0.0f)), (_1694 == 0.0f)))) {
        _1704 = min((int)(3), (int)(((int)(_1629) + (int)(1))));
        if ((uint)_1704 < (uint)8) {
          _1708 = _1704;
          while(true) {
            _1710 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_1708)) + (uint)(20)))];
            _1711 = _1710.x;
            _1712 = _1710.y;
            _1713 = _1710.z;
            _1714 = _1710.w;
            _1728 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
            _1729 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
            _1730 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
            _1738 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_1708)) + (uint)(36)))];
            _1739 = _1738.x;
            _1740 = _1738.y;
            _1741 = _1738.z;
            _1748 = (int)(floor(((_1728 + _104) * _1714) + _1739));
            _1749 = (int)(floor(((_1729 + _105) * _1714) + _1740));
            _1750 = (int)(floor(((_1730 + _106) * _1714) + _1741));
            if (!and(and(and(((int)_1748 >= (int)((int)(_1711 + -63.0f))), ((int)_1748 < (int)((int)(_1711 + 63.0f)))), and(((int)_1749 >= (int)((int)(_1712 + -31.0f))), ((int)_1749 < (int)((int)(_1712 + 31.0f))))), and(((int)_1750 >= (int)((int)(_1713 + -63.0f))), ((int)_1750 < (int)((int)(_1713 + 63.0f)))))) {
              _1763 = (int)(_1708) + (int)(1);
              if ((uint)_1763 < (uint)8) {
                _1708 = _1763;
                continue;
              } else {
                _1766 = -10000;
              }
            } else {
              _1766 = _1708;
            }
            _1768 = _1766;
            break;
          }
        } else {
          _1768 = -10000;
        }
        if ((uint)_1768 < (uint)4) {
          _1774 = 1.0f / ((float)((uint)((uint)(1) << (_1768 & 31))));
          _1775 = _1774 * _1643;
          _1776 = _1774 * _1644;
          _1778 = frac(_1774 * _1645);
          _1787 = ((((float)((uint)((uint)((uint)(_1768)) * (uint)(66)))) + 1.0f) + ((select((_1778 < 0.0f), 1.0f, 0.0f) + _1778) * 64.0f)) * 0.003787879f;
          _1788 = __3__36__0__1__g_indirectCacheVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1775, _1776, _1787), 0.0f);
          _1793 = __3__36__0__1__g_indirectCacheChromaVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1775, _1776, _1787), 0.0f);
          _1809 = (max(0.0f, ((sqrt(((_1788.y * _1788.y) + (_1788.z * _1788.z)) + (_1788.w * _1788.w)) * 1.0233277f) + (_1788.x * 0.88622755f))) * 1.3333309f) - (_1793.y * 0.5f);
          _1812 = _1809 - (_1793.x * 0.5f);
          _1814 = max(0.0f, (_1812 + _1793.x));
          _1815 = max(0.0f, (_1809 + _1793.y));
          _1816 = max(0.0f, _1812);
          if (and((_1793.z == 0.0f), and(and((_1814 == 0.0f), (_1815 == 0.0f)), (_1816 == 0.0f)))) {
            _1826 = 3;
            while(true) {
              _1828 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1826) + (int)(20)))];
              _1829 = _1828.x;
              _1830 = _1828.y;
              _1831 = _1828.z;
              _1832 = _1828.w;
              _1846 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
              _1847 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
              _1848 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
              _1856 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1826) + (int)(36)))];
              _1857 = _1856.x;
              _1858 = _1856.y;
              _1859 = _1856.z;
              _1866 = (int)(floor(((_1846 + _104) * _1832) + _1857));
              _1867 = (int)(floor(((_1847 + _105) * _1832) + _1858));
              _1868 = (int)(floor(((_1848 + _106) * _1832) + _1859));
              if (!and(and(and(((int)_1866 >= (int)((int)(_1829 + -63.0f))), ((int)_1866 < (int)((int)(_1829 + 63.0f)))), and(((int)_1867 >= (int)((int)(_1830 + -31.0f))), ((int)_1867 < (int)((int)(_1830 + 31.0f))))), and(((int)_1868 >= (int)((int)(_1831 + -63.0f))), ((int)_1868 < (int)((int)(_1831 + 63.0f)))))) {
                _1881 = (int)(_1826) + (int)(1);
                if ((uint)_1881 < (uint)8) {
                  _1826 = _1881;
                  continue;
                } else {
                  _1884 = -10000;
                }
              } else {
                _1884 = _1826;
              }
              break;
              break;
            }
            _1888 = 1.0f / ((float)((uint)((uint)(1) << (_1884 & 31))));
            _1889 = _1888 * _1643;
            _1890 = _1888 * _1644;
            _1892 = frac(_1888 * _1645);
            _1901 = ((((float)((uint)((uint)((uint)(_1884)) * (uint)(66)))) + 1.0f) + ((select((_1892 < 0.0f), 1.0f, 0.0f) + _1892) * 64.0f)) * 0.003787879f;
            _1902 = __3__36__0__1__g_indirectCacheVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1889, _1890, _1901), 0.0f);
            _1907 = __3__36__0__1__g_indirectCacheChromaVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1889, _1890, _1901), 0.0f);
            _1923 = (max(0.0f, ((sqrt(((_1902.y * _1902.y) + (_1902.z * _1902.z)) + (_1902.w * _1902.w)) * 1.0233277f) + (_1902.x * 0.88622755f))) * 1.3333309f) - (_1907.y * 0.5f);
            _1926 = _1923 - (_1907.x * 0.5f);
            _1932 = max(0.0f, (_1926 + _1907.x));
            _1933 = max(0.0f, (_1923 + _1907.y));
            _1934 = max(0.0f, _1926);
            _1935 = _1907.z;
          } else {
            _1932 = _1814;
            _1933 = _1815;
            _1934 = _1816;
            _1935 = _1793.z;
          }
        } else {
          _1932 = _1692;
          _1933 = _1693;
          _1934 = _1694;
          _1935 = _1671.z;
        }
      } else {
        _1932 = _1692;
        _1933 = _1693;
        _1934 = _1694;
        _1935 = _1671.z;
      }
      _1936 = max(0.01f, _1935);
      _1947 = ((_1932 / _1936) * 3.1415927f);
      _1948 = ((_1933 / _1936) * 3.1415927f);
      _1949 = ((_1934 / _1936) * 3.1415927f);
      _1950 = saturate((_392 + -64.0f) * 0.0078125f);  // [sem: expr_sat]
    } else {
      _1947 = 0.0f;
      _1948 = 0.0f;
      _1949 = 0.0f;
      _1950 = 1.0f;  // [sem: expr_sat]
    }
    _1952 = _precomputedAmbient0.x;
    _1953 = _precomputedAmbient0.y;
    _1954 = _precomputedAmbient0.z;
    _1955 = _precomputedAmbient0.w;
    _1957 = _precomputedAmbient1.x;
    _1958 = _precomputedAmbient1.y;
    _1959 = _precomputedAmbient1.z;
    _1960 = _precomputedAmbient1.w;
    _1962 = _precomputedAmbient2.x;
    _1963 = _precomputedAmbient2.y;
    _1964 = _precomputedAmbient2.z;
    _1965 = _precomputedAmbient2.w;
    _1967 = _precomputedAmbient3.x;
    _1968 = _precomputedAmbient3.y;
    _1969 = _precomputedAmbient3.z;
    _1970 = _precomputedAmbient3.w;
    _1972 = _precomputedAmbient4.x;
    _1973 = _precomputedAmbient4.y;
    _1974 = _precomputedAmbient4.z;
    _1975 = _precomputedAmbient4.w;
    _1977 = _precomputedAmbient5.x;
    _1978 = _precomputedAmbient5.y;
    _1979 = _precomputedAmbient5.z;
    _1980 = _precomputedAmbient5.w;
    _1982 = _precomputedAmbient6.x;
    _1983 = _precomputedAmbient6.y;
    _1984 = _precomputedAmbient6.z;
    _1988 = _242 * -1.0233277f;
    _1989 = _243 * 1.0233277f;
    _1990 = _241 * -1.0233277f;
    _1992 = (_241 * 0.8580852f) * _242;
    _1993 = _243 * -0.8580852f;
    _1994 = _1993 * _242;
    _1997 = ((_243 * _243) * 0.74312484f) + -0.24770829f;
    _1998 = _1993 * _241;
    _1999 = ((_241 * _241) - (_242 * _242)) * 0.4290426f;
    _2027 = _104 - (_545 + (_249 * (_630 - _545)));
    _2028 = _105 - (_546 + (_249 * (_631 - _546)));
    _2029 = _106 - (_547 + (_249 * (_632 - _547)));
    _2035 = sqrt(((_2028 * _2028) + (_2027 * _2027)) + (_2029 * _2029));
    if (_272 > 5000.0f) {
      _2053 = (((saturate(max((_272 + -5000.0f), 0.0f) * 0.001f) * 10.0f) * exp2(log2(frac(sin(dot(float2(_64, _66), float2(127.1f, 311.7f))) * 437.545f)) * 0.45454544f)) + _2035);
    } else {
      _2053 = _2035;
    }
    if (_248) {
      _2064 = ((saturate(_2053 * 10.0f) * ((_244 - _2053) + ((_2053 - _244) * ((float)((bool)(_149)))))) + _2053);
    } else {
      _2064 = _2053;
    }
    _2065 = _2064 * 2.0f;
    _2075 = -0.0f - max(1e-05f, ((_2065 * _679) / _2064));
    _2076 = -0.0f - max(1e-05f, ((_2065 * _680) / _2064));
    _2077 = -0.0f - max(1e-05f, ((_2065 * _681) / _2064));
    _2078 = _2064 * 1.442695f;
    _2092 = max(1e-05f, _2064) * -1.442695f;
    _2096 = exp2(_2092 * _679);
    _2097 = exp2(_2092 * _680);
    _2098 = exp2(_2092 * _681);
    _2108 = _1288 + _274;
    _2109 = _1289 + _275;
    _2110 = _1290 + _276;
    _2112 = rsqrt(dot(float3(_2108, _2109, _2110), float3(_2108, _2109, _2110)));  // [sem: invLength]
    _2113 = _2112 * _2108;
    _2114 = _2112 * _2109;
    _2115 = _2112 * _2110;
    _2116 = dot(float3(_241, _242, _243), float3(_1288, _1289, _1290));
    _2117 = saturate(_539);  // [sem: _539_sat]
    _2119 = saturate(dot(float3(_241, _242, _243), float3(_2113, _2114, _2115)));  // [sem: expr_sat]
    _2121 = dot(float3(_402, _403, _404), float3(_1288, _1289, _1290));
    _2123 = (_2121 * _2121) + 1.0f;
    _2124 = _2121 * 0.5f;
    _2137 = max(((_2123 / exp2(log2(1.0625f - _2124) * 1.5f)) * 0.054257367f), ((_2123 / exp2(log2(_2124 + 1.0625f) * 1.5f)) * 0.054257367f));
    _2140 = saturate(1.0f - saturate(dot(float3(_274, _275, _276), float3(_2113, _2114, _2115))));  // [sem: expr_sat]
    _2141 = _2140 * _2140;
    _2143 = (_2141 * _2141) * _2140;
    _2151 = (((dot(float3(_274, _275, _276), float3(_1288, _1289, _1290)) * 0.5f) + 0.5f) * _2064) + _2064;
    _2161 = -0.0f - max(1e-05f, ((_2151 * _679) / _2064));
    _2162 = -0.0f - max(1e-05f, ((_2151 * _680) / _2064));
    _2163 = -0.0f - max(1e-05f, ((_2151 * _681) / _2064));
    _2198 = 1.0f - ((_2119 * _2119) * 0.9999998f);
    _2211 = -0.0f - min(0.0f, (-0.0f - ((((_694 * 0.2572201f) * (((max(0.0f, ((dot(float4(_1992, _1994, _1997, _1998), float4(_1957, _1958, _1959, _1960)) + dot(float4(0.88622755f, _1988, _1989, _1990), float4(_1952, _1953, _1954, _1955))) + (_1982 * _1999))) - _1947) * _1950) + _1947)) * ((exp2(_2078 * _2075) + -1.0f) / _2075)) + (((_1565 * _694) * _2137) * ((exp2(_2078 * _2161) + -1.0f) / _2161)))));
    _2212 = -0.0f - min(0.0f, (-0.0f - ((((_695 * 0.2572201f) * (((max(0.0f, ((dot(float4(0.88622755f, _1988, _1989, _1990), float4(_1962, _1963, _1964, _1965)) + (_1983 * _1999)) + dot(float4(_1992, _1994, _1997, _1998), float4(_1967, _1968, _1969, _1970)))) - _1948) * _1950) + _1948)) * ((exp2(_2078 * _2076) + -1.0f) / _2076)) + (((_1567 * _695) * _2137) * ((exp2(_2078 * _2162) + -1.0f) / _2162)))));
    _2213 = -0.0f - min(0.0f, (-0.0f - ((((_696 * 0.2572201f) * (((max(0.0f, ((dot(float4(0.88622755f, _1988, _1989, _1990), float4(_1972, _1973, _1974, _1975)) + (_1984 * _1999)) + dot(float4(_1992, _1994, _1997, _1998), float4(_1977, _1978, _1979, _1980)))) - _1949) * _1950) + _1949)) * ((exp2(_2078 * _2077) + -1.0f) / _2077)) + (((_1569 * _696) * _2137) * ((exp2(_2078 * _2163) + -1.0f) / _2163)))));
    _2215 = -0.0f - (saturate(_2116) * max((((0.5f / ((((_2117 * 0.9996f) + 0.0004f) * _2116) + (((_2116 * 0.9996f) + 0.0004f) * _2117))) * (lerp(_2143, 1.0f, 0.04f))) * (5.0929575e-08f / (_2198 * _2198))), 0.0f));
    _2219 = min(0.0f, (_1565 * _2215));
    _2220 = min(0.0f, (_1567 * _2215));
    _2221 = min(0.0f, (_1569 * _2215));
    _2222 = -0.0f - _2219;
    _2223 = -0.0f - _2220;
    _2224 = -0.0f - _2221;
    if (_263) {
      _2226 = (_242 < 0.0f);
      _2230 = select(_2226, (-0.0f - _241), _241);
      _2231 = select(_2226, (-0.0f - _242), _242);
      _2232 = select(_2226, (-0.0f - _243), _243);
      _2233 = (_165 < 0.0f);
      _2237 = select(_2233, (-0.0f - _164), _164);
      _2238 = select(_2233, (-0.0f - _165), _165);
      _2239 = select(_2233, (-0.0f - _166), _166);
      _2240 = -0.0f - _1288;
      _2241 = -0.0f - _1289;
      _2242 = -0.0f - _1290;
      _2243 = dot(float3(_2240, _2241, _2242), float3(_2230, _2231, _2232));
      _2247 = 1.0f - ((1.0f - (_2243 * _2243)) * 0.5627814f);
      _2248 = (_2247 >= 0.0f);
      _2249 = _1288 * -0.7501876f;
      _2250 = _1289 * -0.7501876f;
      _2251 = _1290 * -0.7501876f;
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
      _2296 = (_2292 * _1290) - (_2293 * _1289);
      _2299 = (_2293 * _1288) - (_2291 * _1290);
      _2302 = (_2291 * _1289) - (_2292 * _1288);
      _2305 = min(max(dot(float3(_2291, _2292, _2293), float3(_1288, _1289, _1290)), -0.999f), 1.0f);
      _2315 = dot(float3(_2296, _2299, _2302), float3(_2287, _2288, _2289));
      _2319 = _2305 + 1.0f;
      _2325 = ((((_2296 * _2315) / _2319) + (_2305 * _2287)) - (_2302 * _2288)) + (_2299 * _2289);
      _2328 = ((((_2299 * _2315) / _2319) + (_2305 * _2288)) - (_2296 * _2289)) + (_2302 * _2287);
      _2331 = (((_2305 * _2289) - (_2299 * _2287)) + (_2296 * _2288)) + ((_2302 * _2315) / _2319);
      _2333 = rsqrt(dot(float3(_2325, _2328, _2331), float3(_2325, _2328, _2331)));  // [sem: invLength]
      _2338 = saturate(dot(float3(_402, _403, _404), float3((_2325 * _2333), (_2328 * _2333), (_2331 * _2333))));  // [sem: expr_sat]
      _2341 = saturate((_1289 + -0.02f) * 7.692307f);  // [sem: expr_sat]
      _2348 = saturate((_2338 + -0.992f) * 133.33347f);  // [sem: expr_sat]
      _2353 = saturate((_2338 + -0.9f) * 10.869564f);  // [sem: expr_sat]
      _2358 = saturate((_2338 + -0.82f) * 6.249999f);  // [sem: expr_sat]
      _2372 = ((_2341 * _2341) * (3.0f - (_2341 * 2.0f))) * (((((_2353 * _2353) * 0.012f) * (3.0f - (_2353 * 2.0f))) + (((_2348 * _2348) * 0.075f) * (3.0f - (_2348 * 2.0f)))) + (((_2358 * _2358) * 0.025f) * (3.0f - (_2358 * 2.0f))));
      _2377 = (_2372 * _1565);
      _2378 = (_2372 * _1567);
      _2379 = (_2372 * _1569);
    } else {
      _2377 = 0.0f;
      _2378 = 0.0f;
      _2379 = 0.0f;
    }
    _2380 = _2219 * -20.0f;
    _2381 = _2220 * -20.0f;
    _2382 = _2221 * -20.0f;
    _2383 = select(_247, _2380, _2222);
    _2384 = select(_247, _2381, _2223);
    _2385 = select(_247, _2382, _2224);
    if (_247) {
      _2388 = _tiledRadianceCacheParams.x;
      _2392 = (int)(_338 * TEXCOORD.x);
      _2393 = (int)(_339 * TEXCOORD.y);
      _2396 = asint(__3__37__0__0__g_structureCounterBuffer.Load(4));
      _2403 = _exposure2.x;
      _2405 = ((int)((uint)(_2388))) & 31;
      _2409 = __3__36__0__0__g_manyLightsHitData.Load(int3(((int)(_2392) >> _2405), ((int)(_2393) >> _2405), 0));  // [sem: _3__36__0__0__g_manyLightsHitData_load]
      _2416 = select((((int)(_2409.x) | (int)(_2409.y)) != 0), (((uint)((uint)(_2409.x)) >> 16) & 32767), 32767);
      if (and((_2416 != 32767), ((uint)_2416 < (uint)_2396))) {
        _2424 = (uint)((uint)(_738)) + (uint)(34);
        _2426 = (uint)((uint)(_2424)) >> 5;
        _2436 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_2426)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_2392)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_2426)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_2393)))) & 127), (_2424 & 31), 0));
        _2439 = __3__37__0__0__g_manyLightsDataBuffer[_2416]._position.x;
        _2440 = __3__37__0__0__g_manyLightsDataBuffer[_2416]._position.y;
        _2441 = __3__37__0__0__g_manyLightsDataBuffer[_2416]._position.z;
        _2442 = __3__37__0__0__g_manyLightsDataBuffer[_2416]._position.w;
        _2444 = __3__37__0__0__g_manyLightsDataBuffer[_2416]._color.x;
        _2445 = __3__37__0__0__g_manyLightsDataBuffer[_2416]._color.y;
        _2446 = __3__37__0__0__g_manyLightsDataBuffer[_2416]._color.z;
        _2447 = __3__37__0__0__g_manyLightsDataBuffer[_2416]._color.w;
        _2449 = __3__37__0__0__g_manyLightsDataBuffer[_2416]._up.x;
        _2450 = __3__37__0__0__g_manyLightsDataBuffer[_2416]._up.y;
        _2452 = __3__37__0__0__g_manyLightsDataBuffer[_2416]._look.x;
        _2453 = __3__37__0__0__g_manyLightsDataBuffer[_2416]._look.y;
        if (_2442 < 0.0f) {
          _2460 = (_2436.x * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_FASTNoise3D_load_derived]
          _2461 = (_2436.y * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_FASTNoise3D_load_derived]
          if (!(_2442 >= 0.0f)) {
            _2467 = f16tof32(((uint)(_2449 & 65535)));
            _2468 = f16tof32(((uint)((uint)((uint)(_2449)) >> 16)));
            _2469 = f16tof32(((uint)(_2450 & 65535)));
            _2471 = rsqrt(dot(float3(_2467, _2468, _2469), float3(_2467, _2468, _2469)));  // [sem: invLength]
            _2472 = _2471 * _2467;
            _2473 = _2471 * _2468;
            _2474 = _2471 * _2469;
            _2478 = f16tof32(((uint)(_2452 & 65535)));
            _2479 = f16tof32(((uint)((uint)((uint)(_2452)) >> 16)));
            _2480 = f16tof32(((uint)(_2453 & 65535)));
            _2482 = rsqrt(dot(float3(_2478, _2479, _2480), float3(_2478, _2479, _2480)));  // [sem: invLength]
            _2483 = _2482 * _2478;
            _2484 = _2482 * _2479;
            _2485 = _2482 * _2480;
            _2488 = (_2484 * _2474) - (_2485 * _2473);
            _2491 = (_2485 * _2472) - (_2483 * _2474);
            _2494 = (_2483 * _2473) - (_2484 * _2472);
            if (!(_2447 > 99999.0f)) {
              _2501 = abs(_2447);
            } else {
              _2501 = 0.0f;
            }
            _2502 = abs(_2442);
            if (_2442 < -200.0f) {
              _2521 = _2460;
              _2522 = _2461;
              _2523 = 0.0f;
              _2524 = max(0.0f, (_2502 + -200.0f));
            } else {
              if (_2442 < -100.0f) {
                _2521 = (sqrt(1.0f - (_2461 * (_2436.y + -0.5f))) * _2460);
                _2522 = (sqrt(1.0f - (_2460 * (_2436.x + -0.5f))) * _2461);
                _2523 = _2501;
                _2524 = _2501;
              } else {
                _2521 = _2460;
                _2522 = _2461;
                _2523 = _2501;
                _2524 = _2502;
              }
            }
            _2526 = _2523 * (_2521 * rsqrt(dot(float3(_2488, _2491, _2494), float3(_2488, _2491, _2494))));
            _2530 = _2524 * _2522;
            _2538 = ((_2530 * _2472) + (_2526 * _2488));
            _2539 = ((_2530 * _2473) + (_2526 * _2491));
            _2540 = ((_2530 * _2474) + (_2526 * _2494));
          } else {
            _2538 = 0.0f;
            _2539 = 0.0f;
            _2540 = 0.0f;
          }
          _2545 = (_2538 + _2439);
          _2546 = (_2539 + _2440);
          _2547 = (_2540 + _2441);
        } else {
          _2545 = _2439;
          _2546 = _2440;
          _2547 = _2441;
        }
        _2548 = _2545 - _702;
        _2549 = _2546 - _703;
        _2550 = _2547 - _704;
        _2556 = sqrt(((_2549 * _2549) + (_2548 * _2548)) + (_2550 * _2550));
        _2557 = 1.0f / _2556;
        _2558 = _2557 * _2548;
        _2559 = _2557 * _2549;
        _2560 = _2557 * _2550;
        _2561 = (_2447 > 99999.0f);
        if (!_2561) {
          _2565 = _cavityParams.w;
          _2580 = min(min(512.0f, ((_2565 * 192.0f) + 128.0f)), ((((min(0.6f, ((_2565 * 0.2f) + 0.2f)) * 0.25f) / max(1e-06f, (_2403 * 8.0f))) * dot(float3(_2444, _2445, _2446), float3(0.212671f, 0.71516f, 0.072169f))) + 8.0f));
        } else {
          _2580 = _2447;
        }
        _2581 = abs(_2447);
        _2582 = _2556 * _2556;
        _2587 = select((_2581 > 99999.0f), 1.0f, (1.0f / max((_2581 * _2581), _2582)));
        _2591 = _2558 - _274;
        _2592 = _2559 - _275;
        _2593 = _2560 - _276;
        _2595 = rsqrt(dot(float3(_2591, _2592, _2593), float3(_2591, _2592, _2593)));  // [sem: invLength]
        _2596 = _2595 * _2591;
        _2597 = _2595 * _2592;
        _2598 = _2595 * _2593;
        _2599 = dot(float3(_164, _165, _166), float3(_2558, _2559, _2560));
        _2601 = saturate(dot(float3(_164, _165, _166), float3(_402, _403, _404)));  // [sem: expr_sat]
        _2603 = saturate(dot(float3(_164, _165, _166), float3(_2596, _2597, _2598)));  // [sem: expr_sat]
        if (!(_2599 <= 0.0f)) {
          _2608 = saturate(1.0f - dot(float3(_402, _403, _404), float3(_2596, _2597, _2598)));  // [sem: expr_sat]
          _2609 = _2608 * _2608;
          _2611 = (_2609 * _2609) * _2608;
          _2626 = 1.0f - ((_2603 * _2603) * 0.99f);
          _2634 = (max((((0.003183099f / (_2626 * _2626)) * (0.5f / ((((_2601 * 0.99f) + 0.010000001f) * _2599) + (_2601 * ((_2599 * 0.99f) + 0.010000001f))))) * (lerp(_2611, 1.0f, 0.04f))), 0.0f) * saturate(_2599));
        } else {
          _2634 = 0.0f;
        }
        bool __defer_2633_2643 = false;
        if ((_2561) || (and((_2556 < _2580), (dot(float3(((_2587 * _2444) * _2634), ((_2587 * _2445) * _2634), ((_2587 * _2446) * _2634)), float3(0.212671f, 0.71516f, 0.072169f)) > (_2403 * ((saturate(dot(float3(_698, _699, _701), float3(_702, _703, _704)) * 0.03125f) * 0.99f) + 0.01f)))))) {
          __defer_2633_2643 = true;
        } else {
          _2905 = _2383;
          _2906 = _2384;
          _2907 = _2385;
        }
        if (__defer_2633_2643) {
          _2646 = select(_2561, 0.0f, _2581);
          _2653 = select(_2561, 1.0f, saturate(select(_2561, 1.0f, (1.0f / max((_2447 * _2447), _2582))))) * ((float)((bool)((((float)((uint)((uint)(_2409.x & 65535)))) * 0.01560998f) >= 1000.0f)));
          _2654 = _2653 * _2444;
          _2655 = _2653 * _2445;
          _2656 = _2653 * _2446;
          _2661 = f16tof32(((uint)(_2449 & 65535)));
          _2662 = f16tof32(((uint)((uint)((uint)(_2449)) >> 16)));
          _2663 = f16tof32(((uint)(_2450 & 65535)));
          _2664 = f16tof32(((uint)((uint)((uint)(_2450)) >> 16)));
          _2666 = rsqrt(dot(float3(_2661, _2662, _2663), float3(_2661, _2662, _2663)));  // [sem: invLength]
          _2667 = _2666 * _2661;
          _2668 = _2666 * _2662;
          _2669 = _2666 * _2663;
          _2673 = f16tof32(((uint)(_2452 & 65535)));
          _2674 = f16tof32(((uint)((uint)((uint)(_2452)) >> 16)));
          _2675 = f16tof32(((uint)(_2453 & 65535)));
          _2677 = rsqrt(dot(float3(_2673, _2674, _2675), float3(_2673, _2674, _2675)));  // [sem: invLength]
          _2678 = _2677 * _2673;
          _2679 = _2677 * _2674;
          _2680 = _2677 * _2675;
          _2683 = (_2679 * _2669) - (_2680 * _2668);
          _2686 = (_2680 * _2667) - (_2678 * _2669);
          _2689 = (_2678 * _2668) - (_2679 * _2667);
          _2691 = rsqrt(dot(float3(_2683, _2686, _2689), float3(_2683, _2686, _2689)));  // [sem: invLength]
          _2692 = _2683 * _2691;
          _2693 = _2686 * _2691;
          _2694 = _2689 * _2691;
          if (!(!(_2664 >= 0.0f))) {
            _2701 = mad(_2560, _2669, mad(_2559, _2668, (_2667 * _2558)));
            _2704 = mad(_2560, _2680, mad(_2559, _2679, (_2678 * _2558)));
            _2712 = atan((-0.0f - _2704) / (-0.0f - _2701));
            _2715 = (_2701 > -0.0f);
            _2716 = (_2701 == -0.0f);
            _2717 = (_2704 <= -0.0f);
            _2718 = (_2704 > -0.0f);
            _2734 = __3__36__0__0__g_lightProfile.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((asin(dot(float3(_2558, _2559, _2560), float3(_2678, _2679, _2680))) * 0.31830987f) + 0.5f), ((abs(f16tof32(((uint)((uint)((uint)(_2453)) >> 16)))) * saturate(abs(select(and(_2716, _2717), 0.5f, select(and(_2716, _2718), -0.5f, (select(and(_2715, _2718), (_2712 + -3.1415927f), select(and(_2715, _2717), (_2712 + 3.1415927f), _2712)) * 0.31830987f)))))) + _2664)), 0.0f);
            _2740 = (_2734.x * _2654);
            _2741 = (_2734.x * _2655);
            _2742 = (_2734.x * _2656);
          } else {
            _2740 = _2654;
            _2741 = _2655;
            _2742 = _2656;
          }
          _2743 = _2558 * _2556;
          _2744 = _2559 * _2556;
          _2745 = _2560 * _2556;
          _2746 = _405 * 2.0f;
          _2750 = _402 - (_2746 * _241);
          _2751 = _403 - (_2746 * _242);
          _2752 = _404 - (_2746 * _243);
          _2753 = dot(float3(_2678, _2679, _2680), float3(_2743, _2744, _2745));
          _2755 = (float)((bool)(_2753 < -0.0f));
          _2760 = max(1e-09f, dot(float3(_2678, _2679, _2680), float3(_2750, _2751, _2752)));
          _2764 = ((_2753 * _2750) / _2760) - _2743;
          _2765 = ((_2753 * _2751) / _2760) - _2744;
          _2766 = ((_2753 * _2752) / _2760) - _2745;
          if (_2442 < -200.0f) {
            _2770 = max(0.0f, (-200.0f - _2442));
            _2774 = min(max(dot(float3(_2667, _2668, _2669), float3(_2764, _2765, _2766)), (-0.0f - _2770)), _2770);
            _2847 = 1.0f;
            _2848 = ((_2774 * _2667) + _2743);
            _2849 = ((_2774 * _2668) + _2744);
            _2850 = ((_2774 * _2669) + _2745);
          } else {
            if (_2442 < -100.0f) {
              _2789 = sqrt(((_2765 * _2765) + (_2764 * _2764)) + (_2766 * _2766));
              _2793 = min(_2646, _2789);
              _2847 = _2755;
              _2848 = ((_2793 * (_2764 / _2789)) + _2743);
              _2849 = ((_2793 * (_2765 / _2789)) + _2744);
              _2850 = ((_2793 * (_2766 / _2789)) + _2745);
            } else {
              if (_2442 < -0.0f) {
                _2803 = abs(_2442);
                _2807 = min(max(dot(float3(_2692, _2693, _2694), float3(_2764, _2765, _2766)), (-0.0f - _2646)), _2646);
                _2817 = min(max(dot(float3(_2667, _2668, _2669), float3(_2764, _2765, _2766)), (-0.0f - _2803)), _2803);
                _2847 = _2755;
                _2848 = (((_2807 * _2692) + _2743) + (_2817 * _2667));
                _2849 = (((_2807 * _2693) + _2744) + (_2817 * _2668));
                _2850 = (((_2807 * _2694) + _2745) + (_2817 * _2669));
              } else {
                _2825 = dot(float3(_2743, _2744, _2745), float3(_2750, _2751, _2752));
                _2829 = (_2825 * _2750) - _2743;
                _2830 = (_2825 * _2751) - _2744;
                _2831 = (_2825 * _2752) - _2745;
                _2839 = saturate(_2646 / sqrt(((_2829 * _2829) + (_2830 * _2830)) + (_2831 * _2831)));  // [sem: expr_sat]
                _2847 = 1.0f;
                _2848 = ((_2839 * _2829) + _2743);
                _2849 = ((_2839 * _2830) + _2744);
                _2850 = ((_2839 * _2831) + _2745);
              }
            }
          }
          _2852 = rsqrt(dot(float3(_2848, _2849, _2850), float3(_2848, _2849, _2850)));  // [sem: invLength]
          _2853 = _2852 * _2848;
          _2854 = _2852 * _2849;
          _2855 = _2852 * _2850;
          _2856 = _2853 - _274;
          _2857 = _2854 - _275;
          _2858 = _2855 - _276;
          _2860 = rsqrt(dot(float3(_2856, _2857, _2858), float3(_2856, _2857, _2858)));  // [sem: invLength]
          _2861 = _2856 * _2860;
          _2862 = _2857 * _2860;
          _2863 = _2858 * _2860;
          _2865 = dot(float3(_241, _242, _243), float3(_2853, _2854, _2855)) * _2847;
          _2867 = saturate(dot(float3(_241, _242, _243), float3(_402, _403, _404)));  // [sem: expr_sat]
          _2869 = saturate(dot(float3(_241, _242, _243), float3(_2861, _2862, _2863)));  // [sem: expr_sat]
          _2873 = saturate(1.0f - saturate(dot(float3(_402, _403, _404), float3(_2861, _2862, _2863))));  // [sem: expr_sat]
          _2874 = _2873 * _2873;
          _2876 = (_2874 * _2874) * _2873;
          _2890 = 1.0f - ((_2869 * _2869) * 0.9999998f);
          _2897 = saturate(_2865) * max((((5.0929575e-08f / (_2890 * _2890)) * (0.5f / ((((_2867 * 0.9996f) + 0.0004f) * _2865) + (((_2865 * 0.9996f) + 0.0004f) * _2867)))) * (lerp(_2876, 1.0f, 0.04f))), 0.0f);
          _2905 = ((_2897 * _2740) + _2383);
          _2906 = ((_2897 * _2741) + _2384);
          _2907 = ((_2897 * _2742) + _2385);
        }
        _2918 = (-0.0f - min(0.0f, (-0.0f - _2905)));
        _2919 = (-0.0f - min(0.0f, (-0.0f - _2906)));
        _2920 = (-0.0f - min(0.0f, (-0.0f - _2907)));
      } else {
        _2918 = _2380;
        _2919 = _2381;
        _2920 = _2382;
      }
    } else {
      _2918 = _2222;
      _2919 = _2223;
      _2920 = _2224;
    }
    _2926 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticPointMirror, float2(_627, _628), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
    _2935 = sqrt(((_631 * _631) + (_630 * _630)) + (_632 * _632));
    _2937 = _volumeSize.z;
    _2939 = max(0.0f, (_2937 + -48.0f));
    _2940 = max(0.0f, _2935);
    if (!(_2940 <= 128.0f)) {
      if (!(_2939 <= 0.0f)) {
        _2961 = ((log2((((_2940 + -128.0f) * 0.0078125f) * (exp2(_2939 * 0.056583475f) + -1.0f)) + 1.0f) * 17.673004f) + 48.0f);
      } else {
        _2961 = 48.0f;
      }
    } else {
      _2961 = (log2((_2940 * 0.04351966f) + 1.0f) * 17.673004f);
    }
    _2962 = max(0.0f, _272);
    if (!(_2962 <= 128.0f)) {
      if (!(_2939 <= 0.0f)) {
        _2983 = ((log2((((_2962 + -128.0f) * 0.0078125f) * (exp2(_2939 * 0.056583475f) + -1.0f)) + 1.0f) * 17.673004f) + 48.0f);
      } else {
        _2983 = 48.0f;
      }
    } else {
      _2983 = (log2((_2962 * 0.04351966f) + 1.0f) * 17.673004f);
    }
    _2985 = _2983 / _2937;
    _2986 = _volumeSize.x;
    _2987 = _volumeSize.y;
    _3002 = min((1.0f - ((((float)((bool)((_338 - (_2986 * 4.0f)) > 0.0f))) + 0.5f) / _2986)), _627);
    _3003 = min((1.0f - ((((float)((bool)((_339 - (_2987 * 4.0f)) > 0.0f))) + 0.5f) / _2987)), _628);
    _3005 = __3__36__0__0__g_texFroxel.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_3002, _3003, (_2961 / _2937)), 0.0f);
    _3010 = __3__36__0__0__g_texFroxel.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_3002, _3003, _2985), 0.0f);
    _3016 = 1.0f / max(0.01f, _3010.w);  // [sem: _3__36__0__0__g_texFroxel_sampleLod_derived]
    _3020 = max(0.0f, (_3005.x - _3010.x));
    _3021 = max(0.0f, (_3005.y - _3010.y));
    _3022 = max(0.0f, (_3005.z - _3010.z));
    _3023 = _3016 * _3005.w;
    bool __defer_2982_3042 = false;
    if (_149) {
      _3043 = false;
      _3044 = _3023;
      _3045 = 0.0f;
      _3046 = 0.0f;
      _3047 = 0.0f;
      __defer_2982_3042 = true;
    } else {
      if (!(_123 == 29)) {
        if (!_577) {
          _3032 = (_3020 * _3016);
          _3033 = (_3021 * _3016);
          _3034 = (_3022 * _3016);
        } else {
          _3032 = 0.0f;
          _3033 = 0.0f;
          _3034 = 0.0f;
        }
        _3037 = or((_629 < 1e-07f), (_629 == 1.0f));
        _3043 = true;
        _3044 = select(_3037, 1.0f, _3023);
        _3045 = select(_3037, 0.0f, _3032);
        _3046 = select(_3037, 0.0f, _3033);
        _3047 = select(_3037, 0.0f, _3034);
        __defer_2982_3042 = true;
      } else {
        _3205 = 0.0f;
        _3206 = 0.0f;
        _3207 = 0.0f;
        _3208 = _3023;
        _3209 = false;
        _3210 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _3211 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _3212 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _3213 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        _3214 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        _3215 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
      }
    }
    if (__defer_2982_3042) {
      if (_577) {
        if (and((!(_629 == 1.0f)), (!or((_629 < 1e-07f), or((!(_272 <= 128.0f)), (!(_2935 > 128.0f))))))) {
          _3062 = (int)(saturate(_627) * _338);
          _3063 = (int)(saturate(_628) * _339);
          _3065 = _391 / max(1e-07f, _629);
          _3066 = 2.0f / _338;
          _3067 = 2.0f / _339;
          _3072 = (int)((int)((int)(_3062) % (int)(2)) << 1) + (int)(-1);
          _3075 = _3065;
          _3076 = _3065;
          _3077 = _3065;
          _3078 = 0;
          _3079 = 0;
          _3080 = 0;
          while(true) {
            _3081 = (int)(_3080) * (int)((int)((int)((int)(_3063) % (int)(2)) << 1) + (int)(-1));
            _3084 = (((float)((int)(_3081))) * _3067) + _628;
            _3090 = _nearFarProj.x;
            _3092 = _3090 / max(1e-07f, ((__3__36__0__0__g_depthHalf.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_627, _3084), 0.0f)).x));
            _3096 = abs(_3092 - _3065);
            _3097 = (_3096 < _3077);
            _3098 = select(_3097, _3096, _3077);
            _3106 = _3090 / max(1e-07f, ((__3__36__0__0__g_depthHalf.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(((((float)((int)(_3072))) * _3066) + _627), _3084), 0.0f)).x));
            _3107 = min(min(_3075, _3092), _3106);
            _3108 = max(max(_3076, _3092), _3106);
            _3110 = abs(_3106 - _3065);
            _3111 = (_3110 < _3098);
            _3113 = select(_3111, _3072, select(_3097, 0, _3078));
            _3115 = select(or(_3111, _3097), _3081, _3079);
            _3116 = (int)(_3080) + (int)(1);
            if (!(_3116 == 2)) {
              _3075 = _3107;
              _3076 = _3108;
              _3077 = select(_3111, _3110, _3098);
              _3078 = _3113;
              _3079 = _3115;
              _3080 = _3116;
              continue;
            }
            break;
            break;
          }
          if (((_3108 - _3107) / _3108) > ((max(0.0f, (_3107 + -20000.0f)) * 0.0001f) + 0.1f)) {
            _3170 = ((float)((int)(_3113)));
            _3171 = ((float)((int)(_3115)));
          } else {
            _3138 = (uint)((((float)((uint)((uint)(_3062)))) + ((float)((uint)((uint)(((int)((uint)((uint)(_738)) * (uint)(11))) & 1023))))) + (((float)((uint)((uint)(_3063)))) * _338));
            _3139 = (uint)((uint)(_3138)) >> 1;
            _3141 = (uint)((uint)(_3138)) >> 3;
            _3153 = (float)((uint)((uint)(_3138)));
            _3156 = 0.33676624f / sqrt(_3153 + -0.3f);
            _3161 = (_3156 + (_3153 * 0.7548776f)) * ((((float)((uint)((uint)(((int)((uint)((uint)(_3139)) * (uint)(-1029531031))) ^ _3141)))) * 2.3283064e-10f) + -0.5f);
            _3162 = (_3156 + (_3153 * 0.56984025f)) * ((((float)((uint)((uint)(((int)((uint)((uint)(((int)((uint)((uint)(_3139)) * (uint)(1103515245))) ^ 1)) * (uint)(1103515245))) ^ _3141)))) * 2.3283064e-10f) + -0.5f);
            _3170 = ((-0.5f - floor(_3161)) + _3161);
            _3171 = ((-0.5f - floor(_3162)) + _3162);
          }
          _3174 = (_3170 * _3066) + _627;
          _3175 = (_3171 * _3067) + _628;
          _3177 = __3__36__0__0__g_texSkyInscatter.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_3174, _3175), 0.0f);
          _3182 = __3__36__0__0__g_texSkyExtinction.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_3174, _3175), 0.0f);
          _3205 = _3045;
          _3206 = _3046;
          _3207 = _3047;
          _3208 = _3044;
          _3209 = _3043;
          _3210 = (-0.0f - min(0.0f, (-0.0f - _3177.x)));  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _3211 = (-0.0f - min(0.0f, (-0.0f - _3177.y)));  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _3212 = (-0.0f - min(0.0f, (-0.0f - _3177.z)));  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _3213 = (-0.0f - min(0.0f, (-0.0f - _3182.x)));  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
          _3214 = (-0.0f - min(0.0f, (-0.0f - _3182.y)));  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
          _3215 = (-0.0f - min(0.0f, (-0.0f - _3182.z)));  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        } else {
          _3205 = _3045;
          _3206 = _3046;
          _3207 = _3047;
          _3208 = _3044;
          _3209 = _3043;
          _3210 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _3211 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _3212 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _3213 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
          _3214 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
          _3215 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        }
      } else {
        _3205 = _3045;
        _3206 = _3046;
        _3207 = _3047;
        _3208 = _3044;
        _3209 = _3043;
        _3210 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _3211 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _3212 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _3213 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        _3214 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        _3215 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
      }
    }
    if (_149) {
      _3219 = saturate((_2985 + -0.75f) * 4.0f);  // [sem: expr_sat]
      _3230 = ((_3219 * (_2211 - _3020)) + _3020);
      _3231 = ((_3219 * (_2212 - _3021)) + _3021);
      _3232 = ((_3219 * (_2213 - _3022)) + _3022);
    } else {
      _3230 = _2211;
      _3231 = _2212;
      _3232 = _2213;
    }
    // RenoDX: >>> [Patch: RefractionNightInscatterAttenuation] [Version: 2.06.00]
    // Description: _3230/_3231/_3232 are the in-scattering (aerial perspective and fog) that this pass
    //              adds between the camera and refracting surfaces such as water, ice and glass.
    //              They are computed here from the atmosphere constants and the fog volume, so the
    //              sky pass darkening never reaches them and the water would glow brighter than the
    //              night sky above it. This block applies the sky's own curve (NightSkyAttenuation):
    //              10% while the sun is below about +5 degrees, rising to full brightness by +10
    //              degrees. With Darker Nights/Dawn/Dusk off the curve returns 1.
    {
      float _nightSkyAtten = NightSkyAttenuation(_sunDirection.y);
      _3230 *= _nightSkyAtten;
      _3231 *= _nightSkyAtten;
      _3232 *= _nightSkyAtten;
    }
    // RenoDX: <<< [Patch: RefractionNightInscatterAttenuation]
    [branch]
    if (_577) {
      _3247 = (int)((_627 * _338) + 0.5f);
      _3248 = (int)((_628 * _339) + 0.5f);
      _3250 = __3__36__0__0__g_sceneNormal.Load(int3(_3247, _3248, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      if (!((_3250.x & 1073741824) == 0)) {
        _3283 = exp2((saturate(_115.w) * 20.0f) + -8.0f) + -0.00390625f;  // [sem: _3__36__0__0__g_character_load_derived]
        _3284 = _3283 * select((_115.x < 0.04045f), (_115.x * 0.07739938f), exp2(log2((_115.x + 0.055f) * 0.94786733f) * 2.4f));
        _3285 = _3283 * select((_115.y < 0.04045f), (_115.y * 0.07739938f), exp2(log2((_115.y + 0.055f) * 0.94786733f) * 2.4f));
        _3286 = _3283 * select((_115.z < 0.04045f), (_115.z * 0.07739938f), exp2(log2((_115.z + 0.055f) * 0.94786733f) * 2.4f));
        _3299 = ((_3284 * 0.61312f) + (_3285 * 0.33951f)) + (_3286 * 0.04737f);
        _3300 = ((_3284 * 0.0702f) + (_3285 * 0.91636f)) + (_3286 * 0.01345f);
        _3301 = ((_3284 * 0.02062f) + (_3285 * 0.10958f)) + (_3286 * 0.8698f);
        _3302 = dot(float3(_3299, _3300, _3301), float3(0.212671f, 0.71516f, 0.072169f));
        _3305 = max(_3302, 1.0f) / max(_3302, 0.1f);
        _3310 = (_3299 * _3305);
        _3311 = (_3300 * _3305);
        _3312 = (_3301 * _3305);
      } else {
        _3310 = 0.0f;
        _3311 = 0.0f;
        _3312 = 0.0f;
      }
      _3314 = _nearFarProj.x;
      _3316 = _3314 / max(1e-07f, _629);
      _3317 = __3__36__0__0__g_baseColor.Load(int3(_3247, _3248, 0));  // [sem: _3__36__0__0__g_baseColor_load]
      _3324 = ((float)((uint)((uint)(((uint)((uint)(_3317.x)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _3327 = ((float)((uint)((uint)(_3317.x & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _3331 = ((float)((uint)((uint)(((uint)((uint)(_3317.y)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _3334 = ((float)((uint)((uint)(_3317.y & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _3338 = ((float)((uint)((uint)(((uint)((uint)(_3317.z)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _3342 = saturate(_3324 * _3324);  // [sem: expr_sat]
      _3343 = saturate(_3327 * _3327);  // [sem: expr_sat]
      _3344 = saturate(_3331 * _3331);  // [sem: expr_sat]
      _3360 = saturate(((_3343 * 0.33951f) + (_3342 * 0.61312f)) + (_3344 * 0.04737f));  // [sem: expr_sat]
      _3361 = saturate(((_3343 * 0.91636f) + (_3342 * 0.0702f)) + (_3344 * 0.01345f));  // [sem: expr_sat]
      _3362 = saturate(((_3343 * 0.10958f) + (_3342 * 0.02062f)) + (_3344 * 0.8698f));  // [sem: expr_sat]
      _3365 = and((_595 != 0), (_596 != 0));
      if (_3365) {
        _3381 = min(1.0f, ((((float)((uint)((uint)(_595 & 1023)))) * 0.0019569471f) + -1.0f));
        _3382 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_595)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));
        _3383 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_595)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));
        _3385 = rsqrt(dot(float3(_3381, _3382, _3383), float3(_3381, _3382, _3383)));  // [sem: invLength]
        _3391 = ((float)((uint)((uint)(_596 & 16777215)))) * 5.960465e-08f;
        _3392 = max(1e-07f, _3391);
        _3393 = _3314 / _3392;
        _3401 = mad(_365, _3392, _384) + _370;
        _3408 = exp2(max(0.0f, ((_391 / max(1e-07f, (((float)((uint)((uint)(_570.x & 16777215)))) * 5.960465e-08f))) - _3393)) * -0.14426951f);
        _3440 = 0.0f;
        _3441 = _3391;
        _3442 = ((mad(_362, _3392, _372) + _367) / _3401);
        _3443 = ((mad(_363, _3392, _376) + _368) / _3401);
        _3444 = ((mad(_364, _3392, _380) + _369) / _3401);
        _3445 = (_3408 * _2926.x);
        _3446 = (_3408 * _2926.y);
        _3447 = (_3408 * _2926.z);
        _3448 = _3393;
        _3449 = (_3385 * _3381);
        _3450 = (_3385 * _3382);
        _3451 = (_3385 * _3383);
      } else {
        if (and((!(_629 < 1e-07f)), (!(_629 == 1.0f)))) {
          _3431 = min(1.0f, ((((float)((uint)((uint)(_3250.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
          _3432 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3250.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));
          _3433 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3250.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));
          _3435 = rsqrt(dot(float3(_3431, _3432, _3433), float3(_3431, _3432, _3433)));  // [sem: invLength]
          _3440 = _3338;
          _3441 = _629;
          _3442 = _630;
          _3443 = _631;
          _3444 = _632;
          _3445 = _2926.x;
          _3446 = _2926.y;
          _3447 = _2926.z;
          _3448 = _3316;
          _3449 = (_3435 * _3431);
          _3450 = (_3435 * _3432);
          _3451 = (_3435 * _3433);
        } else {
          _3440 = _3338;
          _3441 = _629;
          _3442 = _630;
          _3443 = _631;
          _3444 = _632;
          _3445 = _2926.x;
          _3446 = _2926.y;
          _3447 = _2926.z;
          _3448 = _3316;
          _3449 = 0.0f;
          _3450 = 0.0f;
          _3451 = 0.0f;
        }
      }
      if (and((!(_3441 < 1e-07f)), (!(_3441 == 1.0f)))) {
        if (_873) {
          _3466 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_871)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_871)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_871)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_863))));
        } else {
          _3466 = _863;
        }
        _3471 = (uint)(((float)((uint)((uint)(((int)((uint)((uint)(_3466)) * (uint)(-1964877855))) & 16777215)))) * 3.8141013e-06f);
        _3472 = (float)((uint)((uint)(_738)));
        _3483 = (frac(((_3472 * 92.0f) + _741) * 0.0078125f) * 128.0f) + -64.34062f;
        _3484 = (frac(((_3472 * 71.0f) + _739) * 0.0078125f) * 128.0f) + -72.46562f;
        _3489 = frac(dot(float3((_3483 * _3483), (_3484 * _3484), (_3484 * _3483)), float3(20.390625f, 60.703125f, 2.4281209f)));
        _3505 = _3440 * _3440;
        _3506 = _3505 * 2.0f;
        _3516 = (sqrt((sqrt(1.0f / ((_3506 * _3506) + 1.0f)) + 1.0f) * 0.5f) * 0.95f) * ((((float)((uint)((uint)(reversebits(_3471) ^ ((int)((uint)(_3489 * 2.8747837e+08f))))))) * 2.3283064e-10f) + -0.5f);
        _3519 = frac((((float)((uint)((uint)(((int)((uint)(_3489 * 5.1540816e+07f))) & 65535)))) * 1.5258789e-05f) + (((float)((uint)((uint)(_3471)))) * 0.015625f)) * 6.2831855f;
        _3526 = saturate(sqrt((0.5f - _3516) / (((_3516 + 0.5f) * ((_3505 * _3505) + -1.0f)) + 1.0f)));  // [sem: expr_sat]
        _3529 = sqrt(1.0f - (_3526 * _3526));
        _3532 = cos(_3519) * _3529;
        _3533 = sin(_3519) * _3529;
        _3535 = select((_3451 >= 0.0f), 1.0f, -1.0f);
        _3538 = -0.0f - (1.0f / (_3535 + _3451));
        _3539 = _3450 * _3538;
        _3540 = _3539 * _3449;
        _3541 = _3535 * _3449;
        _3550 = mad(_3526, _3449, mad(_3533, _3540, ((((_3541 * _3449) * _3538) + 1.0f) * _3532)));
        _3554 = mad(_3526, _3450, mad(_3533, (_3535 + (_3539 * _3450)), ((_3532 * _3535) * _3540)));
        _3558 = mad(_3526, _3451, mad(_3533, (-0.0f - _3450), (-0.0f - (_3541 * _3532))));
        _3560 = rsqrt(dot(float3(_3442, _3443, _3444), float3(_3442, _3443, _3444)));  // [sem: invLength]
        _3561 = _3560 * _3442;
        _3562 = _3560 * _3443;
        _3563 = _3560 * _3444;
        _3568 = dot(float3((-0.0f - _3561), (-0.0f - _3562), (-0.0f - _3563)), float3(_3550, _3554, _3558)) * 2.0f;
        _3572 = (_3568 * _3550) + _3561;
        _3573 = (_3568 * _3554) + _3562;
        _3574 = (_3568 * _3558) + _3563;
        bool __defer_3465_3988 = false;
        if (_3440 < 0.3f) {
          _3579 = (float)((uint)((uint)(((int)((uint)((uint)(_738)) * (uint)(71))) & 255)));
          _3592 = _temporalReprojectionParams.y;
          _3594 = (_3592 * min(0.05f, ((_3448 * 0.005f) + 0.04f))) + frac(frac(dot(float2(((_3579 * 32.665f) + _741), ((_3579 * 11.815f) + _739)), float2(0.06711056f, 0.00583715f))) * 52.982918f);
          _3596 = _viewRelative[2].x;
          _3598 = _viewRelative[2].y;
          _3600 = _viewRelative[2].z;
          _3602 = _viewRelative[2].w;
          _3606 = mad(_3600, _3444, mad(_3598, _3443, (_3596 * _3442))) + _3602;
          _3609 = mad(_3600, _3574, mad(_3598, _3573, (_3596 * _3572)));
          _3615 = select((((_3609 * 10000.0f) + _3606) < _3314), ((_3314 - _3606) / _3609), 10000.0f);
          _3617 = _viewProjRelative[0].x;
          _3618 = _viewProjRelative[1].x;
          _3619 = _viewProjRelative[2].x;
          _3620 = _viewProjRelative[3].x;
          _3622 = _viewProjRelative[0].y;
          _3623 = _viewProjRelative[1].y;
          _3624 = _viewProjRelative[2].y;
          _3625 = _viewProjRelative[3].y;
          _3627 = _viewProjRelative[0].z;
          _3628 = _viewProjRelative[1].z;
          _3629 = _viewProjRelative[2].z;
          _3630 = _viewProjRelative[3].z;
          _3632 = _viewProjRelative[0].w;
          _3633 = _viewProjRelative[1].w;
          _3634 = _viewProjRelative[2].w;
          _3635 = _viewProjRelative[3].w;
          _3647 = mad(_3629, _3444, mad(_3624, _3443, (_3619 * _3442))) + _3634;
          _3651 = mad(_3630, _3444, mad(_3625, _3443, (_3620 * _3442))) + _3635;
          _3655 = (_3615 * _3572) + _3442;
          _3656 = (_3615 * _3573) + _3443;
          _3657 = (_3615 * _3574) + _3444;
          _3673 = mad(_3630, _3657, mad(_3625, _3656, (_3620 * _3655))) + _3635;
          _3674 = (mad(_3627, _3444, mad(_3622, _3443, (_3617 * _3442))) + _3632) / _3651;
          _3675 = (mad(_3628, _3444, mad(_3623, _3443, (_3618 * _3442))) + _3633) / _3651;
          _3676 = _3647 / _3651;
          _3680 = ((mad(_3627, _3657, mad(_3622, _3656, (_3617 * _3655))) + _3632) / _3673) - _3674;
          _3681 = ((mad(_3628, _3657, mad(_3623, _3656, (_3618 * _3655))) + _3633) / _3673) - _3675;
          _3693 = max(0.083333336f, (1.0f / min(1.0f, (max(((_338 * 0.5f) * abs(_3680)), ((_339 * 0.5f) * abs(_3681))) * 0.083333336f))));
          _3694 = _3693 * (((mad(_3629, _3657, mad(_3624, _3656, (_3619 * _3655))) + _3634) / _3673) - _3676);
          _3700 = _proj[2].z;
          _3701 = _proj[3].z;
          _3710 = max(abs(_3694), (_3676 - ((mad(_3700, _3448, 0.0f) + _3647) / (mad(_3701, _3448, 0.0f) + _3651)))) * 0.083333336f;
          _3712 = (_3680 * 0.041666668f) * _3693;
          _3714 = (_3681 * -0.041666668f) * _3693;
          _3715 = _3694 * 0.083333336f;
          _3722 = max(_3594, (1.0f / max((abs(_3712) * _338), (abs(_3714) * _339))));
          _3729 = 0.5f / _338;
          _3731 = 0;
          _3732 = 0.0f;
          _3733 = _3594;
          _3734 = (((_3674 * 0.5f) + 0.5f) + (_3722 * _3712));
          _3735 = ((0.5f - (_3675 * 0.5f)) + (_3722 * _3714));
          _3736 = ((_3722 * _3715) + _3676);
          _3737 = 0.0f;
          int __loop_exit_3730 = -1;
          while(true) {
            _3738 = 1.0f - _3729;
            _3746 = __3__36__0__0__g_depthOpaque.Load(int3(((int)(min(max(_3734, _3729), _3738) * _338)), ((int)(_3735 * _339)), 0));
            _3750 = ((float)((uint)((uint)(_3746.x & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_depthOpaque_load_derived]
            _3752 = _3736 - _3750;
            _3754 = _nearFarProj.x;
            _3759 = (_3754 / max(1e-07f, _3750)) - (_3754 / max(1e-07f, _3736));
            bool __branch_chain_3730;
            if (!(abs(_3752 + _3710) < _3710)) {
              _3768 = 0;
              __branch_chain_3730 = true;
            } else {
              _3765 = (_3759 > (_3448 * -0.5f));
              _3766 = (int)(uint)(_3765);
              if (!_3765) {
                _3768 = _3766;
                __branch_chain_3730 = true;
              } else {
                _3786 = _3732;
                _3787 = _3766;
                __branch_chain_3730 = false;
              }
            }
            if (__branch_chain_3730) {
              if (and((_3732 == 0.0f), (_3752 < 0.0f))) {
                _3786 = (-0.0f - _3759);
                _3787 = _3768;
              } else {
                if (_3732 > 0.0f) {
                  _3778 = _3615 * 0.125f;
                  if (or((_3732 < _3778), (_3752 > 0.0f))) {
                    _3786 = 0.0f;
                    _3787 = ((int)(uint)((int)((_3732 - _3778) < 0.0f)));
                  } else {
                    _3786 = _3732;
                    _3787 = _3768;
                  }
                } else {
                  _3786 = _3732;
                  _3787 = _3768;
                }
              }
            }
            if (and(((_3746.x & 2130706432) != 0), (_3787 != 0))) {
              __loop_exit_3730 = 0;
              break;
            } else {
              _3877 = ((uint)_3731 < (uint)11);
              _3882 = select(_3877, (_3733 + 1.0f), _3733);
              _3883 = select(_3877, (_3734 + _3712), _3734);
              _3884 = select(_3877, (_3735 + _3714), _3735);
              _3885 = select(_3877, (_3736 + _3715), _3736);
              _3886 = select(_3877, _3750, _3737);
              _3887 = (int)(_3731) + (int)(1);
              if ((uint)_3887 < (uint)12) {
                _3731 = _3887;
                _3732 = _3786;
                _3733 = _3882;
                _3734 = _3883;
                _3735 = _3884;
                _3736 = _3885;
                _3737 = _3886;
                continue;
              } else {
                _3899 = 0.0f;
                _3900 = 0.0f;
                _3901 = -1.0f;
                _3902 = _3886;
              }
            }
            __loop_exit_3730 = 1;
            break;
            break;
          }
          if (__loop_exit_3730 == 0) {
            _3792 = (_3731 == 0);
            if (!_3792) {
              _3794 = _3734 - _3712;
              _3795 = _3735 - _3714;
              _3796 = _3736 - _3715;
              _3803 = (_3694 * 0.041666668f) + _3796;
              _3815 = ((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(((int)(min(max(((_3712 * 0.5f) + _3794), _3729), _3738) * _338)), ((int)(((_3714 * 0.5f) + _3795) * _339)), 0)))).x) & 16777215)))) * 5.960465e-08f;
              _3816 = _3803 - _3815;
              if (!(abs(_3816 + _3710) < _3710) || !((((_nearFarProj.x) / max(1e-07f, _3815)) - ((_nearFarProj.x) / max(1e-07f, _3803))) > (_3448 * -0.2f))) {
                _3832 = 0.5f;
                _3833 = 1.0f;
                _3834 = _3752;
                _3835 = _3750;
              } else {
                _3832 = 0.0f;
                _3833 = 0.5f;
                _3834 = _3816;
                _3835 = _3815;
              }
              _3837 = (_3833 + _3832) * 0.5f;
              _3843 = (_3837 * _3715) + _3796;
              _3855 = ((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(((int)(min(max(((_3837 * _3712) + _3794), _3729), _3738) * _338)), ((int)(((_3837 * _3714) + _3795) * _339)), 0)))).x) & 16777215)))) * 5.960465e-08f;
              _3856 = _3843 - _3855;
              if (!(abs(_3856 + _3710) < _3710) || !((((_nearFarProj.x) / max(1e-07f, _3855)) - ((_nearFarProj.x) / max(1e-07f, _3843))) > (_3448 * -0.2f))) {
                _4272 = _3833;
                _4273 = _3834;
                _4274 = _3835;
              } else {
                _4272 = _3837;
                _4273 = _3856;
                _4274 = _3855;
              }
              _4275 = _4272 * _3712;
              _4276 = _4272 * _3714;
              _4277 = _4272 * _3715;
              _4278 = _4275 + _3794;
              _4279 = _4276 + _3795;
              _4280 = _4277 + _3796;
              _3861 = _4273;
              _3862 = _4274;
              _3863 = _4278;
              _3864 = _4279;
              _3865 = _4280;
              _3866 = _4275;
              _3867 = _4276;
              _3868 = _4277;
            } else {
              _3861 = _3752;
              _3862 = _3750;
              _3863 = _3734;
              _3864 = _3735;
              _3865 = _3736;
              _3866 = _3712;
              _3867 = _3714;
              _3868 = _3715;
            }
            _3869 = _3737 - _3862;
            if (!_3792) {
              _3890 = (saturate(_3869 / (_3869 - _3861)) - min(_3733, 1.0f));
            } else {
              _3890 = 0.0f;
            }
            _3899 = ((_3890 * _3866) + _3863);
            _3900 = ((_3890 * _3867) + _3864);
            _3901 = ((_3890 * _3868) + _3865);
            _3902 = _3737;
          }
          if (_3901 < 0.0f) {
            _3908 = (_3572 * 100000.0f) + _3442;
            _3909 = (_3573 * 100000.0f) + _3443;
            _3910 = (_3574 * 100000.0f) + _3444;
            _3922 = mad(_3630, _3910, mad(_3625, _3909, (_3620 * _3908))) + _3635;
            _3923 = (mad(_3627, _3910, mad(_3622, _3909, (_3617 * _3908))) + _3632) / _3922;
            _3924 = (mad(_3628, _3910, mad(_3623, _3909, (_3618 * _3908))) + _3633) / _3922;
            _3927 = (_3923 * 0.5f) + 0.5f;
            _3928 = 0.5f - (_3924 * 0.5f);
            _3939 = abs(((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(((int)(_3927 * _338)), ((int)(_3928 * _339)), 0)))).x) & 16777215)))) * 5.960465e-08f);
            if (or((_3939 < 1e-07f), (_3939 == 1.0f))) {
              _3955 = and(and((_3923 > -1.0f), (_3923 < 1.0f)), and((_3924 > -1.0f), (_3924 < 1.0f)));
              _3960 = select(_3955, _3927, _3899);
              _3961 = select(_3955, _3928, _3900);
              _3962 = select(_3955, ((mad(_3629, _3910, mad(_3624, _3909, (_3619 * _3908))) + _3634) / _3922), _3901);
            } else {
              _3960 = _3899;
              _3961 = _3900;
              _3962 = _3901;
            }
          } else {
            _3960 = _3899;
            _3961 = _3900;
            _3962 = _3901;
          }
          if (!(_3962 > 0.0f) || ((_3962 > 0.0f) && (!(and(and((_3960 >= 0.0f), (_3960 <= 1.0f)), and((_3961 >= 0.0f), (_3961 <= 1.0f)))))) || (((_3962 > 0.0f) && (and(and((_3960 >= 0.0f), (_3960 <= 1.0f)), and((_3961 >= 0.0f), (_3961 <= 1.0f))))) && (!(abs(((_nearFarProj.x) / max(1e-07f, _3962)) - ((_nearFarProj.x) / max(1e-07f, _3902))) < (_3448 * 0.2f))))) {
            __defer_3465_3988 = true;
          } else {
            _3984 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3960, _3961), 0.0f);
            _4101 = _3984.x;
            _4102 = _3984.y;
            _4103 = _3984.z;
          }
        } else {
          __defer_3465_3988 = true;
        }
        if (__defer_3465_3988) {
          if (_3365) {
            _3992 = __3__36__0__0__g_environmentColor.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(_3572, _3573, _3574), 0.0f);
            _3997 = 0;
            while(true) {
              _3999 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_3997) + (int)(20)))];
              _4000 = _3999.x;
              _4001 = _3999.y;
              _4002 = _3999.z;
              _4003 = _3999.w;
              _4017 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
              _4018 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
              _4019 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
              _4027 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_3997) + (int)(36)))];
              _4028 = _4027.x;
              _4029 = _4027.y;
              _4030 = _4027.z;
              _4037 = (int)(floor(((_4017 + _3442) * _4003) + _4028));
              _4038 = (int)(floor(((_4018 + _3443) * _4003) + _4029));
              _4039 = (int)(floor(((_4019 + _3444) * _4003) + _4030));
              if (!and(and(and(((int)_4037 >= (int)((int)(_4000 + -63.0f))), ((int)_4037 < (int)((int)(_4000 + 63.0f)))), and(((int)_4038 >= (int)((int)(_4001 + -31.0f))), ((int)_4038 < (int)((int)(_4001 + 31.0f))))), and(((int)_4039 >= (int)((int)(_4002 + -63.0f))), ((int)_4039 < (int)((int)(_4002 + 63.0f)))))) {
                _4052 = (int)(_3997) + (int)(1);
                if ((uint)_4052 < (uint)8) {
                  _3997 = _4052;
                  continue;
                } else {
                  _4055 = -10000;
                }
              } else {
                _4055 = _3997;
              }
              break;
              break;
            }
            if (!((uint)_4055 > (uint)3)) {
              _4059 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.x;
              _4060 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.y;
              _4061 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.z;
              _4066 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x;
              _4067 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y;
              _4068 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z;
              _4075 = 1.0f / ((float)((uint)((uint)(1) << (_4055 & 31))));
              _4079 = frac(((_4061 * _3444) + _4068) * _4075);
              _4096 = saturate(1.0f - ((__3__36__0__1__g_skyVisibilityVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3((((_4059 * _3442) + _4066) * _4075), (((_4060 * _3443) + _4067) * _4075), (((((float)((uint)((uint)((uint)(_4055)) * (uint)(66)))) + 1.0f) + ((select((_4079 < 0.0f), 1.0f, 0.0f) + _4079) * 64.0f)) * 0.003787879f)), 0.0f)).x));
            } else {
              _4096 = 1.0f;  // [sem: expr_sat]
            }
            _4101 = (_4096 * _3992.x);
            _4102 = (_4096 * _3992.y);
            _4103 = (_4096 * _3992.z);
          } else {
            _4101 = 0.0f;
            _4102 = 0.0f;
            _4103 = 0.0f;
          }
        }
        _4108 = 0.7f / min(max(max(max(_3360, _3361), _3362), 0.01f), 0.7f);
        _4126 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, saturate(dot(float3(_3572, _3573, _3574), float3(_3449, _3450, _3451)))), (1.0f - _3440)), 0.0f);
        _4142 = _3441;
        _4143 = _3445;
        _4144 = _3446;
        _4145 = _3447;
        _4146 = ((((_4126.x * ((((_4108 * _3360) + -0.04f) * _3334) + 0.04f)) + _4126.y) * _4101) + _3310);
        _4147 = ((((_4126.x * ((((_4108 * _3361) + -0.04f) * _3334) + 0.04f)) + _4126.y) * _4102) + _3311);
        _4148 = ((((_4126.x * ((((_4108 * _3362) + -0.04f) * _3334) + 0.04f)) + _4126.y) * _4103) + _3312);
        _4149 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
        _4150 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
        _4151 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      } else {
        _4142 = _3441;
        _4143 = _3445;
        _4144 = _3446;
        _4145 = _3447;
        _4146 = _3310;
        _4147 = _3311;
        _4148 = _3312;
        _4149 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
        _4150 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
        _4151 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      }
    } else {
      _4142 = _629;
      _4143 = _2926.x;
      _4144 = _2926.y;
      _4145 = _2926.z;
      _4146 = 0.0f;
      _4147 = 0.0f;
      _4148 = 0.0f;
      _4149 = _115.x;  // [sem: _3__36__0__0__g_character_load_derived]
      _4150 = _115.y;  // [sem: _3__36__0__0__g_character_load_derived]
      _4151 = _115.z;  // [sem: _3__36__0__0__g_character_load_derived]
    }
    _4153 = __3__36__0__0__g_texFroxelLight.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_3002, _3003, _2985), 0.0f);
    _4157 = 1.0f - _262;
    _4171 = __3__36__0__0__g_sceneSpecular.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y), 0.0f);
    [branch]
    if (_577) {
      __3__38__0__1__g_depthOpaqueTintColorRefractedUAV[int2(_58, _59)] = int2(((int)min((uint)(16777215), (uint)(((int)((uint)((_4142 * 1.6777215e+07f) + 0.499999f)))))), ((int)((int)((int)(((int)((uint)((uint)(saturate(sqrt(saturate(_2097))) * 255.0f)) << 8)) & 65280) | (int)(((int)((uint)((uint)(saturate(sqrt(saturate(_2096))) * 255.0f)) << 16)) & 16711680)) | (int)(((int)((uint)(saturate(sqrt(saturate(_2098))) * 255.0f))) & 255)) | (int)((int)((uint)((uint)(saturate(select(_3209, 1.0f, 0.0f)) * 255.0f)) << 24))));
    }
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The direct beam's transmittance is converted to working space earlier in this shader, and the lit refraction result carrying it is converted a second time here; because the matrix rows sum to one that second pass only desaturates. On uses the single conversion, so low-sun light keeps the colour of the sky it arrives through, while every other term of the output is unchanged. Off is the exact vanilla double conversion. The gate is on the whole assignment because the in-scattering terms and the froxel term are summed in a single interleaved expression, so the second matrix application is not a separable sub-expression.
    _4256 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (((((((((min(60000.0f, _2918) * _4157) + _2377) + _3230) + 0.0f) + 0.0f) + ((_2096 * _317) * (((((_4146 + _4143) * _3213) + _3210) * _3208) + _3205))) + select(_248, ((_4149 * 4.0f) * _4153.x), 0.0f)) + (_4171.x * _318))) : (((((((((min(60000.0f, _2918) * _4157) + _2377) + (_3230 * 0.61312f)) + (_3231 * 0.33951f)) + (_3232 * 0.04737f)) + ((_2096 * _317) * (((((_4146 + _4143) * _3213) + _3210) * _3208) + _3205))) + select(_248, ((_4149 * 4.0f) * _4153.x), 0.0f)) + (_4171.x * _318)));
    _4257 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (((((((((min(60000.0f, _2919) * _4157) + _2378) + 0.0f) + _3231) + 0.0f) + ((_2097 * _317) * (((((_4147 + _4144) * _3214) + _3211) * _3208) + _3206))) + select(_248, ((_4150 * 4.0f) * _4153.y), 0.0f)) + (_4171.y * _318))) : (((((((((min(60000.0f, _2919) * _4157) + _2378) + (_3230 * 0.0702f)) + (_3231 * 0.91636f)) + (_3232 * 0.01345f)) + ((_2097 * _317) * (((((_4147 + _4144) * _3214) + _3211) * _3208) + _3206))) + select(_248, ((_4150 * 4.0f) * _4153.y), 0.0f)) + (_4171.y * _318)));
    _4258 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (((((((((min(60000.0f, _2920) * _4157) + _2379) + 0.0f) + 0.0f) + _3232) + ((_2098 * _317) * (((((_4148 + _4145) * _3215) + _3212) * _3208) + _3207))) + select(_248, ((_4151 * 4.0f) * _4153.z), 0.0f)) + (_4171.z * _318))) : (((((((((min(60000.0f, _2920) * _4157) + _2379) + (_3230 * 0.02062f)) + (_3231 * 0.10958f)) + (_3232 * 0.8698f)) + ((_2098 * _317) * (((((_4148 + _4145) * _3215) + _3212) * _3208) + _3207))) + select(_248, ((_4151 * 4.0f) * _4153.z), 0.0f)) + (_4171.z * _318)));
    // RenoDX: <<< [Patch: DirectLightMatrixFix]
    _4259 = 1.0f;  // [sem: _3__36__0__0__g_sceneColor_sampleLod_derived]
  }
  SV_Target.x = _4256;
  SV_Target.y = _4257;
  SV_Target.z = _4258;
  SV_Target.w = _4259;
  return SV_Target;
}
