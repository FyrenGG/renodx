// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Imports "../shared.h" for the effective RenoDX option gates and injected constants used below.
#include "../shared.h"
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

Texture2D<uint2> __3__36__0__0__g_manyLightsHitData : register(t52, space36);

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
  float _600;
  float _601;
  float _602;
  float _603;
  float _604;
  float _605;
  int _857;
  float _893;
  float _894;
  float _895;
  float _896;
  int _897;
  int _936;
  float _972;
  float _973;
  float _974;
  float _975;
  int _976;
  int _977;
  int _978;
  int _1030;
  float _1067;
  float _1068;
  float _1069;
  float _1070;
  int _1071;
  int _1072;
  int _1118;
  float _1149;
  float _1150;
  float _1151;
  float _1152;
  int _1153;
  int _1154;
  float _1173;
  float _1245;
  float _1261;
  float _1262;
  float _1263;
  float _1285;
  float _1317;
  float _1341;
  float _1399;
  float _1499;
  float _1500;
  float _1501;
  int _1544;
  int _1602;
  int _1681;
  int _1739;
  int _1741;
  int _1799;
  int _1857;
  float _1905;
  float _1906;
  float _1907;
  float _1908;
  float _1920;
  float _1921;
  float _1922;
  float _1923;
  float _2026;
  float _2037;
  float _2348;
  float _2349;
  float _2350;
  float _2525;
  float _2579;
  float _2671;
  float _2672;
  float _2673;
  float _2717;
  float _2718;
  float _2719;
  float _2730;
  float _2731;
  float _2732;
  float _2773;
  float _2795;
  float _2849;
  float _2850;
  float _2851;
  bool _2860;
  float _2861;
  float _2862;
  float _2863;
  float _2864;
  float _2895;
  float _2896;
  float _2897;
  int _2898;
  int _2899;
  int _2900;
  float _2992;
  float _2993;
  float _3027;
  float _3028;
  float _3029;
  float _3030;
  bool _3031;
  float _3032;
  float _3033;
  float _3034;
  float _3035;
  float _3036;
  float _3037;
  float _3052;
  float _3053;
  float _3054;
  float _3137;
  float _3138;
  float _3139;
  float _3140;
  float _3141;
  float _3142;
  float _3339;
  float _3340;
  float _3341;
  float _3342;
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
  float _276;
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
  float _539;
  float _543;
  float _544;
  float _545;
  int _548;
  int _549;
  float _554;
  float _555;
  float _572;
  float _574;
  float _576;
  float _577;
  float _593;
  float4 _616;
  float _621;
  float _634;
  float _635;
  float _636;
  float _637;
  float _638;
  float _639;
  float _652;
  float _653;
  float _654;
  float _667;
  float _668;
  float _669;
  float _671;
  float _672;
  float _673;
  float _674;
  float _675;
  float _676;
  float _677;
  float _679;
  float _680;
  float _681;
  float _683;
  float _684;
  float _685;
  float _687;
  float _688;
  float _689;
  float _691;
  float _692;
  float _693;
  float _695;
  float _696;
  float _697;
  float _709;
  int _711;
  float _712;
  float _714;
  uint _724;
  uint _732;
  uint _740;
  uint _748;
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
  bool _846;
  float _872;
  float _873;
  float _874;
  float _875;
  bool _886;
  float _899;
  float _900;
  float _901;
  float _903;
  float _904;
  float _905;
  float _907;
  float _908;
  float _909;
  float _911;
  float _912;
  float _913;
  float _925;
  float _951;
  float _952;
  bool _963;
  bool _979;
  float _982;
  float _983;
  float _984;
  float _986;
  float _987;
  float _988;
  float _989;
  float _990;
  float _991;
  float _993;
  float _994;
  float _995;
  float _997;
  float _998;
  float _999;
  float _1001;
  float _1002;
  float _1003;
  float _1005;
  float _1006;
  float _1007;
  float _1019;
  float _1031;
  float _1032;
  float _1039;
  float _1041;
  float _1045;
  float _1046;
  float _1047;
  float _1048;
  bool _1059;
  float _1074;
  float _1075;
  float _1076;
  float _1077;
  float _1078;
  float _1079;
  float _1081;
  float _1082;
  float _1083;
  float _1085;
  float _1086;
  float _1087;
  float _1089;
  float _1090;
  float _1091;
  float _1093;
  float _1094;
  float _1095;
  float _1107;
  float _1129;
  float _1130;
  bool _1141;
  float _1157;
  float _1158;
  float _1175;
  float _1176;
  float _1177;
  float _1179;
  float _1180;
  float _1181;
  float _1183;
  float _1184;
  float _1185;
  float _1187;
  float _1188;
  float _1189;
  float _1193;
  float _1197;
  float _1201;
  float _1216;
  float4 _1220;
  float _1225;
  float _1230;
  float _1232;
  float _1239;
  float _1248;
  bool _1249;
  float _1252;
  float _1255;
  float _1256;
  float _1258;
  float _1259;
  float _1266;
  float _1270;
  float _1272;
  float _1276;
  float _1277;
  float _1280;
  float _1287;
  float _1292;
  float _1294;
  float _1302;
  float _1304;
  float _1308;
  float _1309;
  float _1312;
  float _1319;
  float _1324;
  float _1326;
  float _1332;
  float _1333;
  float _1334;
  float _1335;
  float _1343;
  float _1344;
  float _1350;
  float _1355;
  float _1357;
  float _1361;
  float _1369;
  float _1376;
  float2 _1404;
  int _1408;
  float _1421;
  float _1422;
  float _1426;
  float _1428;
  float _1444;
  float _1445;
  float _1446;
  float _1465;
  float _1467;
  float _1472;
  float _1480;
  float _1484;
  float _1487;
  float _1493;
  float _1514;
  float _1515;
  float _1523;
  float _1525;
  float _1532;
  float _1534;
  float _1536;
  float _1538;
  float _1540;
  float _1542;
  float4 _1546;
  float _1547;
  float _1548;
  float _1549;
  float _1550;
  float _1564;
  float _1565;
  float _1566;
  float4 _1574;
  float _1575;
  float _1576;
  float _1577;
  int _1584;
  int _1585;
  int _1586;
  int _1599;
  float _1606;
  float _1607;
  float _1608;
  float _1613;
  float _1614;
  float _1615;
  float _1616;
  float _1617;
  float _1618;
  float _1622;
  float _1623;
  float _1624;
  float _1626;
  float _1635;
  float4 _1638;
  float4 _1644;
  float _1660;
  float _1663;
  float _1665;
  float _1666;
  float _1667;
  int _1677;
  float4 _1683;
  float _1684;
  float _1685;
  float _1686;
  float _1687;
  float _1701;
  float _1702;
  float _1703;
  float4 _1711;
  float _1712;
  float _1713;
  float _1714;
  int _1721;
  int _1722;
  int _1723;
  int _1736;
  float _1747;
  float _1748;
  float _1749;
  float _1751;
  float _1760;
  float4 _1761;
  float4 _1766;
  float _1782;
  float _1785;
  float _1787;
  float _1788;
  float _1789;
  float4 _1801;
  float _1802;
  float _1803;
  float _1804;
  float _1805;
  float _1819;
  float _1820;
  float _1821;
  float4 _1829;
  float _1830;
  float _1831;
  float _1832;
  int _1839;
  int _1840;
  int _1841;
  int _1854;
  float _1861;
  float _1862;
  float _1863;
  float _1865;
  float _1874;
  float4 _1875;
  float4 _1880;
  float _1896;
  float _1899;
  float _1909;
  float _1925;
  float _1926;
  float _1927;
  float _1928;
  float _1930;
  float _1931;
  float _1932;
  float _1933;
  float _1935;
  float _1936;
  float _1937;
  float _1938;
  float _1940;
  float _1941;
  float _1942;
  float _1943;
  float _1945;
  float _1946;
  float _1947;
  float _1948;
  float _1950;
  float _1951;
  float _1952;
  float _1953;
  float _1955;
  float _1956;
  float _1957;
  float _1961;
  float _1962;
  float _1963;
  float _1965;
  float _1966;
  float _1967;
  float _1970;
  float _1971;
  float _1972;
  float _2000;
  float _2001;
  float _2002;
  float _2008;
  float _2038;
  float _2048;
  float _2049;
  float _2050;
  float _2051;
  float _2065;
  float _2069;
  float _2070;
  float _2071;
  float _2081;
  float _2082;
  float _2083;
  float _2085;
  float _2086;
  float _2087;
  float _2088;
  float _2089;
  float _2090;
  float _2092;
  float _2094;
  float _2095;
  float _2108;
  float _2111;
  float _2112;
  float _2114;
  float _2122;
  float _2132;
  float _2133;
  float _2134;
  float _2160;
  float _2169;
  float _2182;
  float _2183;
  float _2184;
  float _2186;
  float _2190;
  float _2191;
  float _2192;
  float _2193;
  float _2194;
  float _2195;
  bool _2197;
  float _2201;
  float _2202;
  float _2203;
  bool _2204;
  float _2208;
  float _2209;
  float _2210;
  float _2211;
  float _2212;
  float _2213;
  float _2214;
  float _2218;
  bool _2219;
  float _2220;
  float _2221;
  float _2222;
  float _2225;
  float _2232;
  float _2233;
  float _2234;
  float _2237;
  float _2241;
  bool _2242;
  float _2245;
  float _2252;
  float _2253;
  float _2254;
  float _2257;
  float _2258;
  float _2259;
  float _2260;
  float _2261;
  float _2262;
  float _2263;
  float _2264;
  float _2267;
  float _2270;
  float _2273;
  float _2276;
  float _2286;
  float _2290;
  float _2296;
  float _2299;
  float _2302;
  float _2304;
  float _2309;
  float _2312;
  float _2319;
  float _2324;
  float _2329;
  float _2343;
  float _2351;
  float _2352;
  float _2353;
  float _2354;
  float _2355;
  float _2356;
  float _2360;
  float _2361;
  float _2362;
  float _2366;
  float _2367;
  float _2368;
  float _2378;
  float _2379;
  int _2381;
  int _2382;
  float _2385;
  float _2387;
  int _2391;
  int _2392;
  float _2415;
  float _2416;
  float _2417;
  float _2423;
  float _2424;
  float _2425;
  float _2426;
  float _2427;
  float _2428;
  float _2431;
  float _2434;
  float _2435;
  float _2441;
  float _2442;
  float _2443;
  float _2444;
  float _2445;
  float _2446;
  int _2449;
  float _2456;
  int _2458;
  uint2 _2462;
  int _2469;
  float _2479;
  float _2480;
  float _2481;
  float _2483;
  float _2484;
  float _2485;
  float _2486;
  int _2488;
  int _2489;
  int _2491;
  int _2492;
  float _2493;
  float _2494;
  float _2495;
  float _2501;
  float _2502;
  float _2503;
  float _2504;
  float _2505;
  bool _2506;
  float _2510;
  float _2526;
  float _2527;
  float _2532;
  float _2536;
  float _2537;
  float _2538;
  float _2540;
  float _2541;
  float _2542;
  float _2543;
  float _2544;
  float _2546;
  float _2548;
  float _2553;
  float _2554;
  float _2556;
  float _2571;
  float _2597;
  float _2598;
  float _2599;
  float _2600;
  float _2605;
  float _2606;
  float _2607;
  float _2608;
  float _2610;
  float _2614;
  float _2615;
  float _2616;
  float _2618;
  float _2619;
  float _2620;
  float _2621;
  float _2631;
  float _2634;
  float _2642;
  bool _2645;
  bool _2646;
  bool _2647;
  bool _2648;
  float _2665;
  float _2674;
  float _2675;
  float _2676;
  float _2678;
  float _2679;
  float _2680;
  float _2681;
  float _2682;
  float _2683;
  float _2687;
  float _2688;
  float _2690;
  float _2702;
  float _2709;
  float4 _2738;
  float _2747;
  float _2749;
  float _2751;
  float _2752;
  float _2774;
  float _2797;
  float _2799;
  float _2800;
  float _2801;
  float _2802;
  float _2817;
  float _2818;
  float4 _2821;
  float4 _2826;
  float _2832;
  float _2836;
  float _2837;
  float _2838;
  float _2839;
  bool _2854;
  int _2880;
  int _2881;
  float _2883;
  float _2885;
  float _2886;
  float _2887;
  int _2892;
  int _2901;
  float _2904;
  float _2910;
  float _2912;
  float _2916;
  bool _2917;
  float _2918;
  float _2926;
  float _2927;
  float _2928;
  float _2930;
  bool _2931;
  int _2933;
  int _2935;
  int _2936;
  int _2955;
  uint _2960;
  int _2961;
  int _2963;
  float _2975;
  float _2978;
  float _2983;
  float _2984;
  float _2996;
  float _2997;
  float4 _2999;
  float4 _3004;
  float _3041;
  bool _3064;
  int _3069;
  int _3070;
  float _3110;
  float _3111;
  float _3112;
  float _3113;
  float _3126;
  float _3127;
  float _3128;
  float _3129;
  float _3132;
  float4 _3144;
  float _3148;
  float4 _3159;
  uint4 _3167;
  float _3173;
  float _3176;
  float _3180;
  float _3184;
  float _3185;
  float _3186;
  float4 _3206;
  float _3212;
  float _3213;
  float _3214;
  float _3215;
  float _3217;
  float _3225;
  float _3226;
  float _3227;
  float _3228;
  float _3230;
  float _3257;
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
    // [sem: _3__36__0__0__g_sceneColor_sampleLod]
    _127 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticPointMirror, float2(TEXCOORD.x, TEXCOORD.y), 0.0f);
    _3339 = _127.x;
    _3340 = _127.y;
    _3341 = _127.z;
    _3342 = _127.w;  // [sem: _3__36__0__0__g_sceneColor_sampleLod_derived]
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
    _276 = dot(float3(_240, _241, _242), float3(_273, _274, _275));
    if (_246) {
      _278 = select(_262, 1.33f, 1.0f);
      _279 = select(_262, 1.0f, 1.33f);
      _281 = saturate(saturate(_276));  // [sem: expr_sat]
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
    _539 = abs(_276) + 0.001f;
    _543 = _103 - ((_273 * _243) / _539);
    _544 = _104 - ((_274 * _243) / _539);
    _545 = _105 - ((_275 * _243) / _539);
    _548 = (int)(floor(_533));
    _549 = (int)(floor(_534));
    _554 = abs(_533 - ((float)((int)(_548))));
    _555 = abs(_534 - ((float)((int)(_549))));
    _572 = ((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(((int)(select(((_548 & 1) == 0), _554, (1.0f - _554)) * _337)), ((int)(select(((_549 & 1) == 0), _555, (1.0f - _555)) * _338)), 0)))).x) & 16777215)))) * 5.960465e-08f;
    _574 = (_533 * 2.0f) + -1.0f;
    _576 = 1.0f - (_534 * 2.0f);
    _577 = max(1e-07f, _572);
    _593 = mad(_364, _577, mad(_359, _576, (_574 * _354))) + _369;
    if (!(!(_572 >= _60.x))) {
      _600 = TEXCOORD.x;
      _601 = TEXCOORD.y;
      _602 = _348;
      _603 = _386;
      _604 = _387;
      _605 = _388;
    } else {
      _600 = _533;
      _601 = _534;
      _602 = _572;
      _603 = ((mad(_361, _577, mad(_356, _576, (_574 * _351))) + _366) / _593);
      _604 = ((mad(_362, _577, mad(_357, _576, (_574 * _352))) + _367) / _593);
      _605 = ((mad(_363, _577, mad(_358, _576, (_574 * _353))) + _368) / _593);
    }
    _616 = __3__36__0__0__g_extinction.Load(int3(_57, _58, 0));  // [sem: _3__36__0__0__g_extinction_load]
    _621 = _616.w * 10.0f;  // [sem: _3__36__0__0__g_extinction_load_derived]
    _634 = _621 / (((max(0.001f, _616.x) + -1.0f) * _244) + 1.0f);
    _635 = _621 / (((max(0.001f, _616.y) + -1.0f) * _244) + 1.0f);
    _636 = _621 / (((max(0.001f, _616.z) + -1.0f) * _244) + 1.0f);
    _637 = _634 * _616.x;
    _638 = _635 * _616.y;
    _639 = _636 * _616.z;
    _652 = ((_635 * 0.33951f) + (_634 * 0.61312f)) + (_636 * 0.04737f);
    _653 = ((_635 * 0.91636f) + (_634 * 0.0702f)) + (_636 * 0.01345f);
    _654 = ((_635 * 0.10958f) + (_634 * 0.02062f)) + (_636 * 0.8698f);
    _667 = ((_638 * 0.33951f) + (_637 * 0.61312f)) + (_639 * 0.04737f);
    _668 = ((_638 * 0.91636f) + (_637 * 0.0702f)) + (_639 * 0.01345f);
    _669 = ((_638 * 0.10958f) + (_637 * 0.02062f)) + (_639 * 0.8698f);
    _671 = _viewPos.x;
    _672 = _viewPos.y;
    _673 = -0.0f - _672;
    _674 = _viewPos.z;
    _675 = _110 - _671;
    _676 = _111 - _672;
    _677 = _112 - _674;
    _679 = _dynmaicShadowSizeAndInvSize.y;
    _680 = _dynmaicShadowSizeAndInvSize.z;
    _681 = _dynmaicShadowSizeAndInvSize.w;
    _683 = _dynamicShadowProjRelativeTexScale[1][0].x;
    _684 = _dynamicShadowProjRelativeTexScale[1][1].x;
    _685 = _dynamicShadowProjRelativeTexScale[1][2].x;
    _687 = _dynamicShadowProjRelativeTexScale[1][0].y;
    _688 = _dynamicShadowProjRelativeTexScale[1][1].y;
    _689 = _dynamicShadowProjRelativeTexScale[1][2].y;
    _691 = _dynamicShadowProjRelativeTexScale[1][0].z;
    _692 = _dynamicShadowProjRelativeTexScale[1][1].z;
    _693 = _dynamicShadowProjRelativeTexScale[1][2].z;
    _695 = _dynamicShadowProjRelativeTexScale[1][0].w;
    _696 = _dynamicShadowProjRelativeTexScale[1][1].w;
    _697 = _dynamicShadowProjRelativeTexScale[1][2].w;
    _709 = mad(_693, _677, mad(_689, _676, (_685 * _675))) + _697;
    _711 = _frameNumber.x;
    _712 = (float)((uint)((uint)(_58)));
    _714 = (float)((uint)((uint)(_57)));
    _724 = (uint)((uint)((((int)((uint)((uint)((uint)(_711)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_711)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_711)) >> 5) + (int)(-939442524)))) + (uint)((uint)((_337 * _712) + _714));
    _732 = (uint)((uint)((((int)((uint)((uint)((uint)(_724)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_724)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_724)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_711));
    _740 = (uint)((uint)((((int)((uint)((uint)((uint)(_732)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_732)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_732)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_724));
    _748 = (uint)((uint)((((int)((uint)((uint)((uint)(_740)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_740)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_740)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_732));
    _756 = (uint)((uint)((((int)((uint)((uint)((uint)(_748)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_748)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_748)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_740));
    _764 = (uint)((uint)((((int)((uint)((uint)((uint)(_756)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_756)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_756)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_748));
    _772 = (uint)((uint)((((int)((uint)((uint)((uint)(_764)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_764)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_764)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_756));
    _780 = (uint)((uint)((((int)((uint)((uint)((uint)(_772)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_772)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_772)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_764));
    _788 = (uint)((uint)((((int)((uint)((uint)((uint)(_780)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_780)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_780)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_772));
    _796 = (uint)((uint)((((int)((uint)((uint)((uint)(_788)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_788)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_788)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_780));
    _804 = (uint)((uint)((((int)((uint)((uint)((uint)(_796)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_796)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_796)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_788));
    _812 = (uint)((uint)((((int)((uint)((uint)((uint)(_804)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_804)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_804)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_796));
    _820 = (uint)((uint)((((int)((uint)((uint)((uint)(_812)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_812)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_812)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_804));
    _828 = (uint)((uint)((((int)((uint)((uint)((uint)(_820)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_820)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_820)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_812));
    _836 = (uint)((uint)((((int)((uint)((uint)((uint)(_828)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_828)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_828)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_820));
    _844 = (uint)((uint)((((int)((uint)((uint)((uint)(_836)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_836)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_836)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_828));
    _846 = ((_836 & 16777215) == 0);
    if (_846) {
      _857 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_844)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_844)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_844)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_836))));
    } else {
      _857 = _836;
    }
    _872 = (mad(_691, _677, mad(_687, _676, (_683 * _675))) + _695) + (((_680 * 9.834767e-08f) * ((float)((uint)((uint)(((int)((uint)((uint)(_857)) * (uint)(48271))) & 16777215))))) - (_680 * 0.82500005f));
    _873 = (mad(_692, _677, mad(_688, _676, (_684 * _675))) + _696) + (((_681 * 9.834767e-08f) * ((float)((uint)((uint)(((int)((uint)((uint)(_857)) * (uint)(-1964877855))) & 16777215))))) - (_681 * 0.82500005f));
    _874 = 4.0f / _679;
    _875 = 1.0f - _874;
    if (!or(or((!(_872 >= _874)), (!(_872 <= _875))), (!(_873 <= _875)))) {
      _886 = and((_709 >= -1.0f), and((_709 <= 1.0f), (_873 >= _874)));
      _893 = select(_886, _872, 0.0f);
      _894 = select(_886, _873, 0.0f);
      _895 = select(_886, _709, 0.0f);
      _896 = select(_886, 2e-05f, 0.0f);
      _897 = ((int)(uint)(_886));
    } else {
      _893 = 0.0f;
      _894 = 0.0f;
      _895 = 0.0f;
      _896 = 0.0f;
      _897 = 0;
    }
    _899 = _dynamicShadowProjRelativeTexScale[0][0].x;
    _900 = _dynamicShadowProjRelativeTexScale[0][1].x;
    _901 = _dynamicShadowProjRelativeTexScale[0][2].x;
    _903 = _dynamicShadowProjRelativeTexScale[0][0].y;
    _904 = _dynamicShadowProjRelativeTexScale[0][1].y;
    _905 = _dynamicShadowProjRelativeTexScale[0][2].y;
    _907 = _dynamicShadowProjRelativeTexScale[0][0].z;
    _908 = _dynamicShadowProjRelativeTexScale[0][1].z;
    _909 = _dynamicShadowProjRelativeTexScale[0][2].z;
    _911 = _dynamicShadowProjRelativeTexScale[0][0].w;
    _912 = _dynamicShadowProjRelativeTexScale[0][1].w;
    _913 = _dynamicShadowProjRelativeTexScale[0][2].w;
    _925 = mad(_909, _677, mad(_905, _676, (_901 * _675))) + _913;
    if (_846) {
      _936 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_844)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_844)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_844)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_836))));
    } else {
      _936 = _836;
    }
    _951 = (mad(_907, _677, mad(_903, _676, (_899 * _675))) + _911) + (((_680 * 1.9669534e-07f) * ((float)((uint)((uint)(((int)((uint)((uint)(_936)) * (uint)(48271))) & 16777215))))) - (_680 * 1.6500001f));
    _952 = (mad(_908, _677, mad(_904, _676, (_900 * _675))) + _912) + (((_681 * 1.9669534e-07f) * ((float)((uint)((uint)(((int)((uint)((uint)(_936)) * (uint)(-1964877855))) & 16777215))))) - (_681 * 1.6500001f));
    if (!or(or((!(_951 >= _874)), (!(_951 <= _875))), (!(_952 <= _875)))) {
      _963 = and((_925 >= -1.0f), and((_925 <= 1.0f), (_952 >= _874)));
      _972 = select(_963, _951, _893);
      _973 = select(_963, _952, _894);
      _974 = select(_963, _925, _895);
      _975 = select(_963, 5e-06f, _896);
      _976 = select(_963, 1, _897);
      _977 = select(_963, 1, _897);
      _978 = select(_963, 0, _897);
    } else {
      _972 = _893;
      _973 = _894;
      _974 = _895;
      _975 = _896;
      _976 = _897;
      _977 = _897;
      _978 = _897;
    }
    _979 = (_977 == 0);
    [branch]
    if (_979) {
      _982 = _shadowSizeAndInvSize.y;
      _983 = _shadowSizeAndInvSize.z;
      _984 = _shadowSizeAndInvSize.w;
      _986 = _staticShadowPosition[1].x;
      _987 = _staticShadowPosition[1].y;
      _988 = _staticShadowPosition[1].z;
      _989 = _110 - _986;
      _990 = _111 - _987;
      _991 = _112 - _988;
      _993 = _shadowProjRelativeTexScale[1][0].x;
      _994 = _shadowProjRelativeTexScale[1][1].x;
      _995 = _shadowProjRelativeTexScale[1][2].x;
      _997 = _shadowProjRelativeTexScale[1][0].y;
      _998 = _shadowProjRelativeTexScale[1][1].y;
      _999 = _shadowProjRelativeTexScale[1][2].y;
      _1001 = _shadowProjRelativeTexScale[1][0].z;
      _1002 = _shadowProjRelativeTexScale[1][1].z;
      _1003 = _shadowProjRelativeTexScale[1][2].z;
      _1005 = _shadowProjRelativeTexScale[1][0].w;
      _1006 = _shadowProjRelativeTexScale[1][1].w;
      _1007 = _shadowProjRelativeTexScale[1][2].w;
      _1019 = mad(_1003, _991, mad(_999, _990, (_995 * _989))) + _1007;
      if (_846) {
        _1030 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_844)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_844)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_844)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_836))));
      } else {
        _1030 = _836;
      }
      _1031 = _983 * 2.0f;
      _1032 = _984 * 2.0f;
      _1039 = _983 * 2.3841858e-07f;
      _1041 = _984 * 2.3841858e-07f;
      _1045 = (mad(_1001, _991, mad(_997, _990, (_993 * _989))) + _1005) + ((((float)((uint)((uint)(((int)((uint)((uint)(_1030)) * (uint)(48271))) & 16777215)))) * _1039) - _1031);
      _1046 = (mad(_1002, _991, mad(_998, _990, (_994 * _989))) + _1006) + ((((float)((uint)((uint)(((int)((uint)((uint)(_1030)) * (uint)(-1964877855))) & 16777215)))) * _1041) - _1032);
      _1047 = 2.0f / _982;
      _1048 = 1.0f - _1047;
      if (!or(or((!(_1045 >= _1047)), (!(_1045 <= _1048))), (!(_1046 <= _1048)))) {
        _1059 = and((_1019 >= 0.0001f), and((_1019 <= 1.0f), (_1046 >= _1047)));
        _1067 = select(_1059, _1045, _972);
        _1068 = select(_1059, _1046, _973);
        _1069 = select(_1059, _1019, _974);
        _1070 = select(_1059, 0.0002f, _975);
        _1071 = select(_1059, 1, _976);
        _1072 = select(_1059, 1, _978);
      } else {
        _1067 = _972;
        _1068 = _973;
        _1069 = _974;
        _1070 = _975;
        _1071 = _976;
        _1072 = _978;
      }
      _1074 = _staticShadowPosition[0].x;
      _1075 = _staticShadowPosition[0].y;
      _1076 = _staticShadowPosition[0].z;
      _1077 = _110 - _1074;
      _1078 = _111 - _1075;
      _1079 = _112 - _1076;
      _1081 = _shadowProjRelativeTexScale[0][0].x;
      _1082 = _shadowProjRelativeTexScale[0][1].x;
      _1083 = _shadowProjRelativeTexScale[0][2].x;
      _1085 = _shadowProjRelativeTexScale[0][0].y;
      _1086 = _shadowProjRelativeTexScale[0][1].y;
      _1087 = _shadowProjRelativeTexScale[0][2].y;
      _1089 = _shadowProjRelativeTexScale[0][0].z;
      _1090 = _shadowProjRelativeTexScale[0][1].z;
      _1091 = _shadowProjRelativeTexScale[0][2].z;
      _1093 = _shadowProjRelativeTexScale[0][0].w;
      _1094 = _shadowProjRelativeTexScale[0][1].w;
      _1095 = _shadowProjRelativeTexScale[0][2].w;
      _1107 = mad(_1091, _1079, mad(_1087, _1078, (_1083 * _1077))) + _1095;
      if (_846) {
        _1118 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_844)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_844)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_844)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_836))));
      } else {
        _1118 = _836;
      }
      _1129 = (mad(_1089, _1079, mad(_1085, _1078, (_1081 * _1077))) + _1093) + ((((float)((uint)((uint)(((int)((uint)((uint)(_1118)) * (uint)(48271))) & 16777215)))) * _1039) - _1031);
      _1130 = (mad(_1090, _1079, mad(_1086, _1078, (_1082 * _1077))) + _1094) + ((((float)((uint)((uint)(((int)((uint)((uint)(_1118)) * (uint)(-1964877855))) & 16777215)))) * _1041) - _1032);
      if (!or(or((!(_1129 >= _1047)), (!(_1129 <= _1048))), (!(_1130 <= _1048)))) {
        _1141 = and((_1107 >= 0.0001f), and((_1107 <= 1.0f), (_1130 >= _1047)));
        _1149 = select(_1141, _1129, _1067);
        _1150 = select(_1141, _1130, _1068);
        _1151 = select(_1141, _1107, _1069);
        _1152 = select(_1141, 0.0002f, _1070);
        _1153 = select(_1141, 1, _1071);
        _1154 = select(_1141, 0, _1072);
      } else {
        _1149 = _1067;
        _1150 = _1068;
        _1151 = _1069;
        _1152 = _1070;
        _1153 = _1071;
        _1154 = _1072;
      }
    } else {
      _1149 = _972;
      _1150 = _973;
      _1151 = _974;
      _1152 = _975;
      _1153 = _976;
      _1154 = _978;
    }
    [branch]
    if (!(_1153 == 0)) {
      _1157 = _1151 - _1152;
      _1158 = (float)((uint)((uint)(_1154)));
      if (_979) {
        // [sem: expr_sat]
        _1173 = saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1149, _1150, _1158), _1157)).x));
      } else {
        // [sem: expr_sat]
        _1173 = saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1149, _1150, _1158), _1157)).x));
      }
    } else {
      _1173 = 1.0f;  // [sem: expr_sat]
    }
    _1175 = _terrainShadowProjRelativeTexScale[0].x;
    _1176 = _terrainShadowProjRelativeTexScale[1].x;
    _1177 = _terrainShadowProjRelativeTexScale[2].x;
    _1179 = _terrainShadowProjRelativeTexScale[0].y;
    _1180 = _terrainShadowProjRelativeTexScale[1].y;
    _1181 = _terrainShadowProjRelativeTexScale[2].y;
    _1183 = _terrainShadowProjRelativeTexScale[0].z;
    _1184 = _terrainShadowProjRelativeTexScale[1].z;
    _1185 = _terrainShadowProjRelativeTexScale[2].z;
    _1187 = _terrainShadowProjRelativeTexScale[0].w;
    _1188 = _terrainShadowProjRelativeTexScale[1].w;
    _1189 = _terrainShadowProjRelativeTexScale[2].w;
    _1193 = mad(_1183, _677, mad(_1179, _676, (_1175 * _675))) + _1187;
    _1197 = mad(_1184, _677, mad(_1180, _676, (_1176 * _675))) + _1188;
    _1201 = mad(_1185, _677, mad(_1181, _676, (_1177 * _675))) + _1189;
    if (saturate(_1193) == _1193) {
      if (and((_1201 >= 0.0001f), and((_1201 <= 1.0f), (saturate(_1197) == _1197)))) {
        _1216 = frac((_1193 * 1024.0f) + -0.5f);
        _1220 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_1193, _1197));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
        _1225 = _1201 + -0.005f;
        _1230 = select((_1220.w > _1225), 1.0f, 0.0f);
        _1232 = select((_1220.x > _1225), 1.0f, 0.0f);
        _1239 = ((select((_1220.z > _1225), 1.0f, 0.0f) - _1230) * _1216) + _1230;
        // [sem: expr_sat]
        _1245 = saturate((((((select((_1220.y > _1225), 1.0f, 0.0f) - _1232) * _1216) + _1232) - _1239) * frac((_1197 * 1024.0f) + -0.5f)) + _1239);
      } else {
        _1245 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _1245 = 1.0f;  // [sem: expr_sat]
    }
    _1248 = _sunDirection.y;
    _1249 = (_1248 > 0.0f);
    bool __branch_chain_1244;
    if (_1249) {
      __branch_chain_1244 = true;
    } else {
      _1252 = _moonDirection.y;
      if (_1248 > _1252) {
        __branch_chain_1244 = true;
      } else {
        __branch_chain_1244 = false;
      }
    }
    if (__branch_chain_1244) {
      _1255 = _sunDirection.x;
      _1256 = _sunDirection.z;
      _1261 = _1255;
      _1262 = _1248;
      _1263 = _1256;
    } else {
      _1258 = _moonDirection.x;
      _1259 = _moonDirection.z;
      _1261 = _1258;
      _1262 = _1252;
      _1263 = _1259;
    }
    bool __defer_1260_1268 = false;
    if (_1249) {
      __defer_1260_1268 = true;
    } else {
      _1266 = _moonDirection.y;
      if (_1248 > _1266) {
        __defer_1260_1268 = true;
      } else {
        _1302 = _precomputedAmbient7.w;
        _1304 = _underwaterLightExtinction;
        if (!(_1304 == 0.0f)) {
          _1308 = _atmosphereSeaBaseline;
          _1309 = _underwaterExtinctionStartDepth;
          _1312 = _underwaterExtinctionEndDepth;
          _1317 = saturate(((_673 - _1309) + _1308) / (_1312 - _1309));  // [sem: expr_sat]
        } else {
          _1317 = 0.0f;  // [sem: expr_sat]
        }
        _1319 = _underwatertExtinctionScale.x;
        _1324 = _exposure0.x;
        _1326 = _inverseExposureBoostMax;
        _1332 = _moonDirection.x;
        _1333 = _moonDirection.z;
        _1334 = _sunDirection.x;
        _1335 = _sunDirection.z;
        _1341 = ((exp2(((-0.0f - ((_1304 * _1317) * _1319)) / min(_1326, max(1.0f, _1324))) * 1.442695f) * _1302) * (0.5f - (dot(float3(_1334, _1248, _1335), float3(_1332, _1266, _1333)) * 0.5f)));
      }
    }
    if (__defer_1260_1268) {
      _1270 = _precomputedAmbient7.y;
      _1272 = _underwaterLightExtinction;
      if (!(_1272 == 0.0f)) {
        _1276 = _atmosphereSeaBaseline;
        _1277 = _underwaterExtinctionStartDepth;
        _1280 = _underwaterExtinctionEndDepth;
        _1285 = saturate(((_673 - _1277) + _1276) / (_1280 - _1277));  // [sem: expr_sat]
      } else {
        _1285 = 0.0f;  // [sem: expr_sat]
      }
      _1287 = _underwatertExtinctionScale.x;
      _1292 = _exposure0.x;
      _1294 = _inverseExposureBoostMax;
      _1341 = (exp2(((-0.0f - ((_1272 * _1285) * _1287)) / min(_1294, max(1.0f, _1292))) * 1.442695f) * _1270);
    }
    _1343 = _earthRadius;
    _1344 = _1343 + _111;
    _1350 = sqrt(((_112 * _112) + (_110 * _110)) + (_1344 * _1344));
    _1355 = dot(float3((_110 / _1350), (_1344 / _1350), (_112 / _1350)), float3(_1261, _1262, _1263));
    _1357 = _atmosphereThickness;
    _1361 = min(max(((_1350 - _1343) / _1357), 16.0f), (_1357 + -16.0f));
    _1369 = max(_1361, 0.0f);
    _1376 = (-0.0f - sqrt((_1369 + (_1343 * 2.0f)) * _1369)) / (_1369 + _1343);
    if (_1355 > _1376) {
      _1399 = ((exp2(log2(saturate((_1355 - _1376) / (1.0f - _1376))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _1399 = ((exp2(log2(saturate((_1376 - _1355) / (_1376 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
    _1404 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_1361 + -16.0f) / (_1357 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _1399), 0.0f);
    _1408 = _rayleighScatteringColor;
    _1421 = _mieAerosolDensity;
    _1422 = _mieAerosolAbsorption;
    _1426 = ((_1404.y * 2e-05f) * _1421) * (_1422 + 1.0f);
    _1428 = _ozoneRatio;
    _1444 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_1408)) >> 16) & 255)))) * 1.9607843e-07f) + (_1428 * 2.0556001e-06f)) * _1404.x) + _1426) * -1.442695f);
    _1445 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_1408)) >> 8) & 255)))) * 1.9607843e-07f) + (_1428 * 4.9788005e-06f)) * _1404.x) + _1426) * -1.442695f);
    _1446 = exp2(((((_1428 * 2.1360002e-07f) + (((float)((uint)((uint)(_1408 & 255)))) * 1.9607843e-07f)) * _1404.x) + _1426) * -1.442695f);
    _1465 = sqrt((_675 * _675) + (_677 * _677));
    _1467 = _cloudAltitude;
    _1472 = _1467 - (max(((_1465 * _1465) + -400000.0f), 0.0f) * 1e-06f);
    _1480 = _cloudThickness;
    _1484 = (_1480 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_1262 > 0.0f))) - (int)((int)(uint)((int)(_1262 < 0.0f)))))) * 0.5f))) + _1472;
    if (_111 < _1472) {
      _1487 = dot(float3(0.0f, 1.0f, 0.0f), float3(_1261, _1262, _1263));
      _1493 = select((abs(_1487) < 1e-08f), 1e+08f, ((_1484 - dot(float3(0.0f, 1.0f, 0.0f), float3(_110, _111, _112))) / _1487));
      _1499 = ((_1493 * _1261) + _110);
      _1500 = _1484;
      _1501 = ((_1493 * _1263) + _112);
    } else {
      _1499 = _110;
      _1500 = _111;
      _1501 = _112;
    }
    _1514 = _cloudScatteringCoefficient;
    _1515 = _distanceScale;
    _1523 = saturate(abs(_1262) * 4.0f);  // [sem: expr_sat]
    _1525 = (_1523 * _1523) * exp2(((_1515 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3((((_1499 - _671) * 5e-05f) + 0.5f), ((_1500 - _1467) / _1480), (((_1501 - _674) * 5e-05f) + 0.5f)), 0.0f)).x)) * (_1514 / _1515));
    _1532 = ((1.0f - _1525) * saturate(((_111 - _1467) - _1480) * 0.1f)) + _1525;
    _1534 = _cubemapViewPosRelative.w;
    _1536 = _1534 * (_1341 * min(_1173, _1245));
    _1538 = (_1536 * (((_1445 * 0.33951f) + (_1444 * 0.61312f)) + (_1446 * 0.04737f))) * _1532;
    _1540 = (_1536 * (((_1445 * 0.91636f) + (_1444 * 0.0702f)) + (_1446 * 0.01345f))) * _1532;
    _1542 = (_1536 * (((_1445 * 0.10958f) + (_1444 * 0.02062f)) + (_1446 * 0.8698f))) * _1532;
    _1544 = 0;
    while(true) {
      _1546 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1544) + (int)(20)))];
      _1547 = _1546.x;
      _1548 = _1546.y;
      _1549 = _1546.z;
      _1550 = _1546.w;
      _1564 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
      _1565 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
      _1566 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
      _1574 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1544) + (int)(36)))];
      _1575 = _1574.x;
      _1576 = _1574.y;
      _1577 = _1574.z;
      _1584 = (int)(floor(((_1564 + _103) * _1550) + _1575));
      _1585 = (int)(floor(((_1565 + _104) * _1550) + _1576));
      _1586 = (int)(floor(((_1566 + _105) * _1550) + _1577));
      if (!and(and(and(((int)_1584 >= (int)((int)(_1547 + -63.0f))), ((int)_1584 < (int)((int)(_1547 + 63.0f)))), and(((int)_1585 >= (int)((int)(_1548 + -31.0f))), ((int)_1585 < (int)((int)(_1548 + 31.0f))))), and(((int)_1586 >= (int)((int)(_1549 + -63.0f))), ((int)_1586 < (int)((int)(_1549 + 63.0f)))))) {
        _1599 = (int)(_1544) + (int)(1);
        if ((uint)_1599 < (uint)8) {
          _1544 = _1599;
          continue;
        } else {
          _1602 = -10000;
        }
      } else {
        _1602 = _1544;
      }
      break;
      break;
    }
    if ((uint)_1602 < (uint)3) {
      _1606 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.x;
      _1607 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.y;
      _1608 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.z;
      _1613 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x;
      _1614 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y;
      _1615 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z;
      _1616 = (_1606 * _103) + _1613;
      _1617 = (_1607 * _104) + _1614;
      _1618 = (_1608 * _105) + _1615;
      _1622 = 1.0f / ((float)((uint)((uint)(1) << (_1602 & 31))));
      _1623 = _1616 * _1622;
      _1624 = _1617 * _1622;
      _1626 = frac(_1618 * _1622);
      _1635 = ((((float)((uint)((uint)((uint)(_1602)) * (uint)(66)))) + 1.0f) + ((select((_1626 < 0.0f), 1.0f, 0.0f) + _1626) * 64.0f)) * 0.003787879f;
      // [sem: _3__36__0__1__g_indirectCacheVoxels_sampleLod]
      _1638 = __3__36__0__1__g_indirectCacheVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1623, _1624, _1635), 0.0f);
      // [sem: _3__36__0__1__g_indirectCacheChromaVoxels_sampleLod]
      _1644 = __3__36__0__1__g_indirectCacheChromaVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1623, _1624, _1635), 0.0f);
      _1660 = (max(0.0f, ((sqrt(((_1638.y * _1638.y) + (_1638.z * _1638.z)) + (_1638.w * _1638.w)) * 1.0233277f) + (_1638.x * 0.88622755f))) * 1.3333309f) - (_1644.y * 0.5f);
      _1663 = _1660 - (_1644.x * 0.5f);
      _1665 = max(0.0f, (_1663 + _1644.x));
      _1666 = max(0.0f, (_1660 + _1644.y));
      _1667 = max(0.0f, _1663);
      [branch]
      if (and((_1644.z == 0.0f), and(and((_1665 == 0.0f), (_1666 == 0.0f)), (_1667 == 0.0f)))) {
        _1677 = min((int)(3), (int)(((int)(_1602) + (int)(1))));
        if ((uint)_1677 < (uint)8) {
          _1681 = _1677;
          while(true) {
            _1683 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_1681)) + (uint)(20)))];
            _1684 = _1683.x;
            _1685 = _1683.y;
            _1686 = _1683.z;
            _1687 = _1683.w;
            _1701 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
            _1702 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
            _1703 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
            _1711 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_1681)) + (uint)(36)))];
            _1712 = _1711.x;
            _1713 = _1711.y;
            _1714 = _1711.z;
            _1721 = (int)(floor(((_1701 + _103) * _1687) + _1712));
            _1722 = (int)(floor(((_1702 + _104) * _1687) + _1713));
            _1723 = (int)(floor(((_1703 + _105) * _1687) + _1714));
            if (!and(and(and(((int)_1721 >= (int)((int)(_1684 + -63.0f))), ((int)_1721 < (int)((int)(_1684 + 63.0f)))), and(((int)_1722 >= (int)((int)(_1685 + -31.0f))), ((int)_1722 < (int)((int)(_1685 + 31.0f))))), and(((int)_1723 >= (int)((int)(_1686 + -63.0f))), ((int)_1723 < (int)((int)(_1686 + 63.0f)))))) {
              _1736 = (int)(_1681) + (int)(1);
              if ((uint)_1736 < (uint)8) {
                _1681 = _1736;
                continue;
              } else {
                _1739 = -10000;
              }
            } else {
              _1739 = _1681;
            }
            _1741 = _1739;
            break;
          }
        } else {
          _1741 = -10000;
        }
        if ((uint)_1741 < (uint)4) {
          _1747 = 1.0f / ((float)((uint)((uint)(1) << (_1741 & 31))));
          _1748 = _1747 * _1616;
          _1749 = _1747 * _1617;
          _1751 = frac(_1747 * _1618);
          _1760 = ((((float)((uint)((uint)((uint)(_1741)) * (uint)(66)))) + 1.0f) + ((select((_1751 < 0.0f), 1.0f, 0.0f) + _1751) * 64.0f)) * 0.003787879f;
          // [sem: _3__36__0__1__g_indirectCacheVoxels_sampleLod]
          _1761 = __3__36__0__1__g_indirectCacheVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1748, _1749, _1760), 0.0f);
          // [sem: _3__36__0__1__g_indirectCacheChromaVoxels_sampleLod]
          _1766 = __3__36__0__1__g_indirectCacheChromaVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1748, _1749, _1760), 0.0f);
          _1782 = (max(0.0f, ((sqrt(((_1761.y * _1761.y) + (_1761.z * _1761.z)) + (_1761.w * _1761.w)) * 1.0233277f) + (_1761.x * 0.88622755f))) * 1.3333309f) - (_1766.y * 0.5f);
          _1785 = _1782 - (_1766.x * 0.5f);
          _1787 = max(0.0f, (_1785 + _1766.x));
          _1788 = max(0.0f, (_1782 + _1766.y));
          _1789 = max(0.0f, _1785);
          if (and((_1766.z == 0.0f), and(and((_1787 == 0.0f), (_1788 == 0.0f)), (_1789 == 0.0f)))) {
            _1799 = 3;
            while(true) {
              _1801 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1799) + (int)(20)))];
              _1802 = _1801.x;
              _1803 = _1801.y;
              _1804 = _1801.z;
              _1805 = _1801.w;
              _1819 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
              _1820 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
              _1821 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
              _1829 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1799) + (int)(36)))];
              _1830 = _1829.x;
              _1831 = _1829.y;
              _1832 = _1829.z;
              _1839 = (int)(floor(((_1819 + _103) * _1805) + _1830));
              _1840 = (int)(floor(((_1820 + _104) * _1805) + _1831));
              _1841 = (int)(floor(((_1821 + _105) * _1805) + _1832));
              if (!and(and(and(((int)_1839 >= (int)((int)(_1802 + -63.0f))), ((int)_1839 < (int)((int)(_1802 + 63.0f)))), and(((int)_1840 >= (int)((int)(_1803 + -31.0f))), ((int)_1840 < (int)((int)(_1803 + 31.0f))))), and(((int)_1841 >= (int)((int)(_1804 + -63.0f))), ((int)_1841 < (int)((int)(_1804 + 63.0f)))))) {
                _1854 = (int)(_1799) + (int)(1);
                if ((uint)_1854 < (uint)8) {
                  _1799 = _1854;
                  continue;
                } else {
                  _1857 = -10000;
                }
              } else {
                _1857 = _1799;
              }
              break;
              break;
            }
            _1861 = 1.0f / ((float)((uint)((uint)(1) << (_1857 & 31))));
            _1862 = _1861 * _1616;
            _1863 = _1861 * _1617;
            _1865 = frac(_1861 * _1618);
            _1874 = ((((float)((uint)((uint)((uint)(_1857)) * (uint)(66)))) + 1.0f) + ((select((_1865 < 0.0f), 1.0f, 0.0f) + _1865) * 64.0f)) * 0.003787879f;
            // [sem: _3__36__0__1__g_indirectCacheVoxels_sampleLod]
            _1875 = __3__36__0__1__g_indirectCacheVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1862, _1863, _1874), 0.0f);
            // [sem: _3__36__0__1__g_indirectCacheChromaVoxels_sampleLod]
            _1880 = __3__36__0__1__g_indirectCacheChromaVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1862, _1863, _1874), 0.0f);
            _1896 = (max(0.0f, ((sqrt(((_1875.y * _1875.y) + (_1875.z * _1875.z)) + (_1875.w * _1875.w)) * 1.0233277f) + (_1875.x * 0.88622755f))) * 1.3333309f) - (_1880.y * 0.5f);
            _1899 = _1896 - (_1880.x * 0.5f);
            _1905 = max(0.0f, (_1899 + _1880.x));
            _1906 = max(0.0f, (_1896 + _1880.y));
            _1907 = max(0.0f, _1899);
            _1908 = _1880.z;
          } else {
            _1905 = _1787;
            _1906 = _1788;
            _1907 = _1789;
            _1908 = _1766.z;
          }
        } else {
          _1905 = _1665;
          _1906 = _1666;
          _1907 = _1667;
          _1908 = _1644.z;
        }
      } else {
        _1905 = _1665;
        _1906 = _1666;
        _1907 = _1667;
        _1908 = _1644.z;
      }
      _1909 = max(0.01f, _1908);
      _1920 = ((_1905 / _1909) * 3.1415927f);
      _1921 = ((_1906 / _1909) * 3.1415927f);
      _1922 = ((_1907 / _1909) * 3.1415927f);
      _1923 = saturate((_391 + -64.0f) * 0.0078125f);  // [sem: expr_sat]
    } else {
      _1920 = 0.0f;
      _1921 = 0.0f;
      _1922 = 0.0f;
      _1923 = 1.0f;  // [sem: expr_sat]
    }
    _1925 = _precomputedAmbient0.x;
    _1926 = _precomputedAmbient0.y;
    _1927 = _precomputedAmbient0.z;
    _1928 = _precomputedAmbient0.w;
    _1930 = _precomputedAmbient1.x;
    _1931 = _precomputedAmbient1.y;
    _1932 = _precomputedAmbient1.z;
    _1933 = _precomputedAmbient1.w;
    _1935 = _precomputedAmbient2.x;
    _1936 = _precomputedAmbient2.y;
    _1937 = _precomputedAmbient2.z;
    _1938 = _precomputedAmbient2.w;
    _1940 = _precomputedAmbient3.x;
    _1941 = _precomputedAmbient3.y;
    _1942 = _precomputedAmbient3.z;
    _1943 = _precomputedAmbient3.w;
    _1945 = _precomputedAmbient4.x;
    _1946 = _precomputedAmbient4.y;
    _1947 = _precomputedAmbient4.z;
    _1948 = _precomputedAmbient4.w;
    _1950 = _precomputedAmbient5.x;
    _1951 = _precomputedAmbient5.y;
    _1952 = _precomputedAmbient5.z;
    _1953 = _precomputedAmbient5.w;
    _1955 = _precomputedAmbient6.x;
    _1956 = _precomputedAmbient6.y;
    _1957 = _precomputedAmbient6.z;
    _1961 = _241 * -1.0233277f;
    _1962 = _242 * 1.0233277f;
    _1963 = _240 * -1.0233277f;
    _1965 = (_240 * 0.8580852f) * _241;
    _1966 = _242 * -0.8580852f;
    _1967 = _1966 * _241;
    _1970 = ((_242 * _242) * 0.74312484f) + -0.24770829f;
    _1971 = _1966 * _240;
    _1972 = ((_240 * _240) - (_241 * _241)) * 0.4290426f;
    _2000 = _103 - (_543 + (_248 * (_603 - _543)));
    _2001 = _104 - (_544 + (_248 * (_604 - _544)));
    _2002 = _105 - (_545 + (_248 * (_605 - _545)));
    _2008 = sqrt(((_2001 * _2001) + (_2000 * _2000)) + (_2002 * _2002));
    if (_271 > 5000.0f) {
      _2026 = (((saturate(max((_271 + -5000.0f), 0.0f) * 0.001f) * 10.0f) * exp2(log2(frac(sin(dot(float2(_63, _65), float2(127.1f, 311.7f))) * 437.545f)) * 0.45454544f)) + _2008);
    } else {
      _2026 = _2008;
    }
    if (_247) {
      _2037 = ((saturate(_2026 * 10.0f) * ((_243 - _2026) + ((_2026 - _243) * ((float)((bool)(_148)))))) + _2026);
    } else {
      _2037 = _2026;
    }
    _2038 = _2037 * 2.0f;
    _2048 = -0.0f - max(1e-05f, ((_2038 * _652) / _2037));
    _2049 = -0.0f - max(1e-05f, ((_2038 * _653) / _2037));
    _2050 = -0.0f - max(1e-05f, ((_2038 * _654) / _2037));
    _2051 = _2037 * 1.442695f;
    _2065 = max(1e-05f, _2037) * -1.442695f;
    _2069 = exp2(_2065 * _652);
    _2070 = exp2(_2065 * _653);
    _2071 = exp2(_2065 * _654);
    _2081 = _1261 + _273;
    _2082 = _1262 + _274;
    _2083 = _1263 + _275;
    _2085 = rsqrt(dot(float3(_2081, _2082, _2083), float3(_2081, _2082, _2083)));  // [sem: invLength]
    _2086 = _2085 * _2081;
    _2087 = _2085 * _2082;
    _2088 = _2085 * _2083;
    _2089 = dot(float3(_240, _241, _242), float3(_1261, _1262, _1263));
    _2090 = dot(float3(_240, _241, _242), float3(_2086, _2087, _2088));
    _2092 = dot(float3(_401, _402, _403), float3(_1261, _1262, _1263));
    _2094 = (_2092 * _2092) + 1.0f;
    _2095 = _2092 * 0.5f;
    _2108 = max(((_2094 / exp2(log2(1.0625f - _2095) * 1.5f)) * 0.054257367f), ((_2094 / exp2(log2(_2095 + 1.0625f) * 1.5f)) * 0.054257367f));
    _2111 = saturate(1.0f - saturate(dot(float3(_273, _274, _275), float3(_2086, _2087, _2088))));  // [sem: expr_sat]
    _2112 = _2111 * _2111;
    _2114 = (_2112 * _2112) * _2111;
    _2122 = (((dot(float3(_273, _274, _275), float3(_1261, _1262, _1263)) * 0.5f) + 0.5f) * _2037) + _2037;
    _2132 = -0.0f - max(1e-05f, ((_2122 * _652) / _2037));
    _2133 = -0.0f - max(1e-05f, ((_2122 * _653) / _2037));
    _2134 = -0.0f - max(1e-05f, ((_2122 * _654) / _2037));
    _2160 = (_276 * 0.9996f) + 0.0004f;
    _2169 = 1.0f - ((_2090 * _2090) * 0.9999998f);
    _2182 = -0.0f - min(0.0f, (-0.0f - ((((_667 * 0.2572201f) * (((max(0.0f, ((dot(float4(_1965, _1967, _1970, _1971), float4(_1930, _1931, _1932, _1933)) + dot(float4(0.88622755f, _1961, _1962, _1963), float4(_1925, _1926, _1927, _1928))) + (_1955 * _1972))) - _1920) * _1923) + _1920)) * ((exp2(_2051 * _2048) + -1.0f) / _2048)) + (((_1538 * _667) * _2108) * ((exp2(_2051 * _2132) + -1.0f) / _2132)))));
    _2183 = -0.0f - min(0.0f, (-0.0f - ((((_668 * 0.2572201f) * (((max(0.0f, ((dot(float4(0.88622755f, _1961, _1962, _1963), float4(_1935, _1936, _1937, _1938)) + (_1956 * _1972)) + dot(float4(_1965, _1967, _1970, _1971), float4(_1940, _1941, _1942, _1943)))) - _1921) * _1923) + _1921)) * ((exp2(_2051 * _2049) + -1.0f) / _2049)) + (((_1540 * _668) * _2108) * ((exp2(_2051 * _2133) + -1.0f) / _2133)))));
    _2184 = -0.0f - min(0.0f, (-0.0f - ((((_669 * 0.2572201f) * (((max(0.0f, ((dot(float4(0.88622755f, _1961, _1962, _1963), float4(_1945, _1946, _1947, _1948)) + (_1957 * _1972)) + dot(float4(_1965, _1967, _1970, _1971), float4(_1950, _1951, _1952, _1953)))) - _1922) * _1923) + _1922)) * ((exp2(_2051 * _2050) + -1.0f) / _2050)) + (((_1542 * _669) * _2108) * ((exp2(_2051 * _2134) + -1.0f) / _2134)))));
    _2186 = -0.0f - (saturate(_2089) * max((((0.5f / ((((_2089 * 0.9996f) + 0.0004f) * _276) + (_2089 * _2160))) * (lerp(_2114, 1.0f, 0.04f))) * (5.0929575e-08f / (_2169 * _2169))), 0.0f));
    _2190 = min(0.0f, (_1538 * _2186));
    _2191 = min(0.0f, (_1540 * _2186));
    _2192 = min(0.0f, (_1542 * _2186));
    _2193 = -0.0f - _2190;
    _2194 = -0.0f - _2191;
    _2195 = -0.0f - _2192;
    if (_262) {
      _2197 = (_241 < 0.0f);
      _2201 = select(_2197, (-0.0f - _240), _240);
      _2202 = select(_2197, (-0.0f - _241), _241);
      _2203 = select(_2197, (-0.0f - _242), _242);
      _2204 = (_164 < 0.0f);
      _2208 = select(_2204, (-0.0f - _163), _163);
      _2209 = select(_2204, (-0.0f - _164), _164);
      _2210 = select(_2204, (-0.0f - _165), _165);
      _2211 = -0.0f - _1261;
      _2212 = -0.0f - _1262;
      _2213 = -0.0f - _1263;
      _2214 = dot(float3(_2211, _2212, _2213), float3(_2201, _2202, _2203));
      _2218 = 1.0f - ((1.0f - (_2214 * _2214)) * 0.5627814f);
      _2219 = (_2218 >= 0.0f);
      _2220 = _1261 * -0.7501876f;
      _2221 = _1262 * -0.7501876f;
      _2222 = _1263 * -0.7501876f;
      _2225 = (_2214 * 0.7501876f) + sqrt(_2218);
      _2232 = select(_2219, (_2220 - (_2225 * _2201)), 0.0f);
      _2233 = select(_2219, (_2221 - (_2225 * _2202)), 0.0f);
      _2234 = select(_2219, (_2222 - (_2225 * _2203)), 0.0f);
      _2237 = dot(float3(_2211, _2212, _2213), float3(_2208, _2209, _2210));
      _2241 = 1.0f - ((1.0f - (_2237 * _2237)) * 0.5627814f);
      _2242 = (_2241 >= 0.0f);
      _2245 = (_2237 * 0.7501876f) + sqrt(_2241);
      _2252 = select(_2242, (_2220 - (_2245 * _2208)), 0.0f);
      _2253 = select(_2242, (_2221 - (_2245 * _2209)), 0.0f);
      _2254 = select(_2242, (_2222 - (_2245 * _2210)), 0.0f);
      _2257 = -0.0f - rsqrt(dot(float3(_2232, _2233, _2234), float3(_2232, _2233, _2234)));
      _2258 = _2232 * _2257;
      _2259 = _2233 * _2257;
      _2260 = _2234 * _2257;
      _2261 = -0.0f - rsqrt(dot(float3(_2252, _2253, _2254), float3(_2252, _2253, _2254)));
      _2262 = _2252 * _2261;
      _2263 = _2253 * _2261;
      _2264 = _2254 * _2261;
      _2267 = (_2263 * _1263) - (_2264 * _1262);
      _2270 = (_2264 * _1261) - (_2262 * _1263);
      _2273 = (_2262 * _1262) - (_2263 * _1261);
      _2276 = min(max(dot(float3(_2262, _2263, _2264), float3(_1261, _1262, _1263)), -0.999f), 1.0f);
      _2286 = dot(float3(_2267, _2270, _2273), float3(_2258, _2259, _2260));
      _2290 = _2276 + 1.0f;
      _2296 = ((((_2267 * _2286) / _2290) + (_2276 * _2258)) - (_2273 * _2259)) + (_2270 * _2260);
      _2299 = ((((_2270 * _2286) / _2290) + (_2276 * _2259)) - (_2267 * _2260)) + (_2273 * _2258);
      _2302 = (((_2276 * _2260) - (_2270 * _2258)) + (_2267 * _2259)) + ((_2273 * _2286) / _2290);
      _2304 = rsqrt(dot(float3(_2296, _2299, _2302), float3(_2296, _2299, _2302)));  // [sem: invLength]
      _2309 = saturate(dot(float3(_401, _402, _403), float3((_2296 * _2304), (_2299 * _2304), (_2302 * _2304))));  // [sem: expr_sat]
      _2312 = saturate((_1262 + -0.02f) * 7.692307f);  // [sem: expr_sat]
      _2319 = saturate((_2309 + -0.992f) * 133.33347f);  // [sem: expr_sat]
      _2324 = saturate((_2309 + -0.9f) * 10.869564f);  // [sem: expr_sat]
      _2329 = saturate((_2309 + -0.82f) * 6.249999f);  // [sem: expr_sat]
      _2343 = ((_2312 * _2312) * (3.0f - (_2312 * 2.0f))) * (((((_2324 * _2324) * 0.012f) * (3.0f - (_2324 * 2.0f))) + (((_2319 * _2319) * 0.075f) * (3.0f - (_2319 * 2.0f)))) + (((_2329 * _2329) * 0.025f) * (3.0f - (_2329 * 2.0f))));
      _2348 = (_2343 * _1538);
      _2349 = (_2343 * _1540);
      _2350 = (_2343 * _1542);
    } else {
      _2348 = 0.0f;
      _2349 = 0.0f;
      _2350 = 0.0f;
    }
    _2351 = QuadReadLaneAt(_2193, 0);
    _2352 = QuadReadLaneAt(_2194, 0);
    _2353 = QuadReadLaneAt(_2195, 0);
    _2354 = QuadReadLaneAt(_2193, 1);
    _2355 = QuadReadLaneAt(_2194, 1);
    _2356 = QuadReadLaneAt(_2195, 1);
    _2360 = QuadReadLaneAt(_2193, 2);
    _2361 = QuadReadLaneAt(_2194, 2);
    _2362 = QuadReadLaneAt(_2195, 2);
    _2366 = QuadReadLaneAt(_2193, 3);
    _2367 = QuadReadLaneAt(_2194, 3);
    _2368 = QuadReadLaneAt(_2195, 3);
    _2378 = _bufferSizeAndInvSize.z;
    _2379 = _bufferSizeAndInvSize.w;
    _2381 = _glareSourceSpecularSize.x;
    _2382 = _glareSourceSpecularSize.y;
    _2385 = ((float)((uint)((uint)(_2381)))) * _2378;
    _2387 = ((float)((uint)((uint)(_2382)))) * _2379;
    _2391 = (int)(floor(_2385 * (_714 + 1.0f)));
    _2392 = (int)(floor(_2387 * (_712 + 1.0f)));
    if ((((int)(_58) | (int)(_57)) & 1) == 0) {
      [branch]
      if (and((_2392 != ((int)(floor(_2387 * (_712 + -1.0f))))), (_2391 != ((int)(floor(_2385 * (_714 + -1.0f))))))) {
        _2415 = log2(((((_2354 + _2351) + _2360) + _2366) * 0.25f) + 1.0f) * 0.30103f;
        _2416 = log2(((((_2355 + _2352) + _2361) + _2367) * 0.25f) + 1.0f) * 0.30103f;
        _2417 = log2(((((_2356 + _2353) + _2362) + _2368) * 0.25f) + 1.0f) * 0.30103f;
        __3__38__0__1__g_glareSourceSpecularUAV[int2(_2391, _2392)] = float3((_2415 * _2415), (_2416 * _2416), (_2417 * _2417));
      }
    }
    _2423 = _2190 * -20.0f;
    _2424 = _2191 * -20.0f;
    _2425 = _2192 * -20.0f;
    _2426 = select(_246, _2423, _2193);
    _2427 = select(_246, _2424, _2194);
    _2428 = select(_246, _2425, _2195);
    if (_246) {
      _2431 = _tiledRadianceCacheParams.x;
      _2434 = _bufferSizeAndInvSize.x;
      _2435 = _bufferSizeAndInvSize.y;
      _2441 = _viewPos.x;
      _2442 = _viewPos.y;
      _2443 = _viewPos.z;
      _2444 = _110 - _2441;
      _2445 = _111 - _2442;
      _2446 = _112 - _2443;
      _2449 = asint(__3__37__0__0__g_structureCounterBuffer.Load(4));
      _2456 = _exposure2.x;
      _2458 = ((int)((uint)(_2431))) & 31;
      // [sem: _3__36__0__0__g_manyLightsHitData_load]
      _2462 = __3__36__0__0__g_manyLightsHitData.Load(int3(((int)((int)(_2434 * TEXCOORD.x)) >> _2458), ((int)((int)(_2435 * TEXCOORD.y)) >> _2458), 0));
      _2469 = select((((int)(_2462.x) | (int)(_2462.y)) != 0), (((uint)((uint)(_2462.x)) >> 16) & 32767), 32767);
      if (and((_2469 != 32767), ((uint)_2469 < (uint)_2449))) {
        _2479 = __3__37__0__0__g_manyLightsDataBuffer[_2469]._position.x;
        _2480 = __3__37__0__0__g_manyLightsDataBuffer[_2469]._position.y;
        _2481 = __3__37__0__0__g_manyLightsDataBuffer[_2469]._position.z;
        _2483 = __3__37__0__0__g_manyLightsDataBuffer[_2469]._color.x;
        _2484 = __3__37__0__0__g_manyLightsDataBuffer[_2469]._color.y;
        _2485 = __3__37__0__0__g_manyLightsDataBuffer[_2469]._color.z;
        _2486 = __3__37__0__0__g_manyLightsDataBuffer[_2469]._color.w;
        _2488 = __3__37__0__0__g_manyLightsDataBuffer[_2469]._up.x;
        _2489 = __3__37__0__0__g_manyLightsDataBuffer[_2469]._up.y;
        _2491 = __3__37__0__0__g_manyLightsDataBuffer[_2469]._look.x;
        _2492 = __3__37__0__0__g_manyLightsDataBuffer[_2469]._look.y;
        _2493 = _2479 - _2444;
        _2494 = _2480 - _2445;
        _2495 = _2481 - _2446;
        _2501 = sqrt(((_2493 * _2493) + (_2494 * _2494)) + (_2495 * _2495));
        _2502 = 1.0f / _2501;
        _2503 = _2502 * _2493;
        _2504 = _2502 * _2494;
        _2505 = _2502 * _2495;
        _2506 = (_2486 > 99999.0f);
        if (!_2506) {
          _2510 = _cavityParams.w;
          _2525 = min(min(512.0f, ((_2510 * 192.0f) + 128.0f)), ((((min(0.6f, ((_2510 * 0.2f) + 0.2f)) * 0.25f) / max(1e-06f, (_2456 * 8.0f))) * dot(float3(_2483, _2484, _2485), float3(0.212671f, 0.71516f, 0.072169f))) + 8.0f));
        } else {
          _2525 = _2486;
        }
        _2526 = abs(_2486);
        _2527 = _2501 * _2501;
        _2532 = select((_2526 > 99999.0f), 1.0f, (1.0f / max((_2526 * _2526), _2527)));
        _2536 = _2503 - _273;
        _2537 = _2504 - _274;
        _2538 = _2505 - _275;
        _2540 = rsqrt(dot(float3(_2536, _2537, _2538), float3(_2536, _2537, _2538)));  // [sem: invLength]
        _2541 = _2540 * _2536;
        _2542 = _2540 * _2537;
        _2543 = _2540 * _2538;
        _2544 = dot(float3(_163, _164, _165), float3(_2503, _2504, _2505));
        _2546 = saturate(dot(float3(_163, _164, _165), float3(_401, _402, _403)));  // [sem: expr_sat]
        _2548 = saturate(dot(float3(_163, _164, _165), float3(_2541, _2542, _2543)));  // [sem: expr_sat]
        if (!(_2544 <= 0.0f)) {
          _2553 = saturate(1.0f - dot(float3(_401, _402, _403), float3(_2541, _2542, _2543)));  // [sem: expr_sat]
          _2554 = _2553 * _2553;
          _2556 = (_2554 * _2554) * _2553;
          _2571 = 1.0f - ((_2548 * _2548) * 0.99f);
          _2579 = (max((((0.003183099f / (_2571 * _2571)) * (0.5f / ((((_2546 * 0.99f) + 0.010000001f) * _2544) + (_2546 * ((_2544 * 0.99f) + 0.010000001f))))) * (lerp(_2556, 1.0f, 0.04f))), 0.0f) * saturate(_2544));
        } else {
          _2579 = 0.0f;
        }
        bool __defer_2578_2588 = false;
        if ((_2506) || (and((_2501 < _2525), (dot(float3(((_2532 * _2483) * _2579), ((_2532 * _2484) * _2579), ((_2532 * _2485) * _2579)), float3(0.212671f, 0.71516f, 0.072169f)) > (_2456 * ((saturate(dot(float3(_2441, _2442, _2443), float3(_2444, _2445, _2446)) * 0.03125f) * 0.99f) + 0.01f)))))) {
          __defer_2578_2588 = true;
        } else {
          _2717 = _2426;
          _2718 = _2427;
          _2719 = _2428;
        }
        if (__defer_2578_2588) {
          _2597 = select(_2506, 1.0f, saturate(select(_2506, 1.0f, (1.0f / max((_2486 * _2486), _2527))))) * ((float)((bool)((((float)((uint)((uint)(_2462.x & 65535)))) * 0.01560998f) >= 1000.0f)));
          _2598 = _2597 * _2483;
          _2599 = _2597 * _2484;
          _2600 = _2597 * _2485;
          _2605 = f16tof32(((uint)(_2488 & 65535)));
          _2606 = f16tof32(((uint)((uint)((uint)(_2488)) >> 16)));
          _2607 = f16tof32(((uint)(_2489 & 65535)));
          _2608 = f16tof32(((uint)((uint)((uint)(_2489)) >> 16)));
          _2610 = rsqrt(dot(float3(_2605, _2606, _2607), float3(_2605, _2606, _2607)));  // [sem: invLength]
          _2614 = f16tof32(((uint)(_2491 & 65535)));
          _2615 = f16tof32(((uint)((uint)((uint)(_2491)) >> 16)));
          _2616 = f16tof32(((uint)(_2492 & 65535)));
          _2618 = rsqrt(dot(float3(_2614, _2615, _2616), float3(_2614, _2615, _2616)));  // [sem: invLength]
          _2619 = _2618 * _2614;
          _2620 = _2618 * _2615;
          _2621 = _2618 * _2616;
          if (!(!(_2608 >= 0.0f))) {
            _2631 = mad(_2505, (_2610 * _2607), mad(_2504, (_2610 * _2606), ((_2605 * _2503) * _2610)));
            _2634 = mad(_2505, _2621, mad(_2504, _2620, (_2619 * _2503)));
            _2642 = atan((-0.0f - _2634) / (-0.0f - _2631));
            _2645 = (_2631 > -0.0f);
            _2646 = (_2631 == -0.0f);
            _2647 = (_2634 <= -0.0f);
            _2648 = (_2634 > -0.0f);
            // [sem: _3__36__0__0__g_lightProfile_sampleLod]
            _2665 = __3__36__0__0__g_lightProfile.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((asin(dot(float3(_2503, _2504, _2505), float3(_2619, _2620, _2621))) * 0.31830987f) + 0.5f), ((abs(f16tof32(((uint)((uint)((uint)(_2492)) >> 16)))) * saturate(abs(select(and(_2646, _2647), 0.5f, select(and(_2646, _2648), -0.5f, (select(and(_2645, _2648), (_2642 + -3.1415927f), select(and(_2645, _2647), (_2642 + 3.1415927f), _2642)) * 0.31830987f)))))) + _2608)), 0.0f);
            _2671 = (_2665.x * _2598);
            _2672 = (_2665.x * _2599);
            _2673 = (_2665.x * _2600);
          } else {
            _2671 = _2598;
            _2672 = _2599;
            _2673 = _2600;
          }
          _2674 = _2503 + _273;
          _2675 = _2504 + _274;
          _2676 = _2505 + _275;
          _2678 = rsqrt(dot(float3(_2674, _2675, _2676), float3(_2674, _2675, _2676)));  // [sem: invLength]
          _2679 = _2678 * _2674;
          _2680 = _2678 * _2675;
          _2681 = _2678 * _2676;
          _2682 = dot(float3(_240, _241, _242), float3(_2503, _2504, _2505));
          _2683 = dot(float3(_240, _241, _242), float3(_2679, _2680, _2681));
          _2687 = saturate(1.0f - saturate(dot(float3(_273, _274, _275), float3(_2679, _2680, _2681))));  // [sem: expr_sat]
          _2688 = _2687 * _2687;
          _2690 = (_2688 * _2688) * _2687;
          _2702 = 1.0f - ((_2683 * _2683) * 0.9999998f);
          // [sem: expr_sat]
          _2709 = saturate(_2682) * max((((5.0929575e-08f / (_2702 * _2702)) * (0.5f / ((((_2682 * 0.9996f) + 0.0004f) * _276) + (_2682 * _2160)))) * (lerp(_2690, 1.0f, 0.04f))), 0.0f);
          _2717 = ((_2709 * _2671) + _2426);
          _2718 = ((_2709 * _2672) + _2427);
          _2719 = ((_2709 * _2673) + _2428);
        }
        _2730 = (-0.0f - min(0.0f, (-0.0f - _2717)));
        _2731 = (-0.0f - min(0.0f, (-0.0f - _2718)));
        _2732 = (-0.0f - min(0.0f, (-0.0f - _2719)));
      } else {
        _2730 = _2423;
        _2731 = _2424;
        _2732 = _2425;
      }
    } else {
      _2730 = _2193;
      _2731 = _2194;
      _2732 = _2195;
    }
    _2738 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticPointMirror, float2(_600, _601), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
    _2747 = sqrt(((_604 * _604) + (_603 * _603)) + (_605 * _605));
    _2749 = _volumeSize.z;
    _2751 = max(0.0f, (_2749 + -48.0f));
    _2752 = max(0.0f, _2747);
    if (!(_2752 <= 128.0f)) {
      if (!(_2751 <= 0.0f)) {
        _2773 = ((log2((((_2752 + -128.0f) * 0.0078125f) * (exp2(_2751 * 0.056583475f) + -1.0f)) + 1.0f) * 17.673004f) + 48.0f);
      } else {
        _2773 = 48.0f;
      }
    } else {
      _2773 = (log2((_2752 * 0.04351966f) + 1.0f) * 17.673004f);
    }
    _2774 = max(0.0f, _271);
    if (!(_2774 <= 128.0f)) {
      if (!(_2751 <= 0.0f)) {
        _2795 = ((log2((((_2774 + -128.0f) * 0.0078125f) * (exp2(_2751 * 0.056583475f) + -1.0f)) + 1.0f) * 17.673004f) + 48.0f);
      } else {
        _2795 = 48.0f;
      }
    } else {
      _2795 = (log2((_2774 * 0.04351966f) + 1.0f) * 17.673004f);
    }
    _2797 = _2795 / _2749;
    _2799 = _bufferSizeAndInvSize.x;
    _2800 = _bufferSizeAndInvSize.y;
    _2801 = _volumeSize.x;
    _2802 = _volumeSize.y;
    _2817 = min((1.0f - ((((float)((bool)((_2799 - (_2801 * 4.0f)) > 0.0f))) + 0.5f) / _2801)), _600);
    _2818 = min((1.0f - ((((float)((bool)((_2800 - (_2802 * 4.0f)) > 0.0f))) + 0.5f) / _2802)), _601);
    // [sem: _3__36__0__0__g_texFroxel_sampleLod]
    _2821 = __3__36__0__0__g_texFroxel.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_2817, _2818, (_2773 / _2749)), 0.0f);
    // [sem: _3__36__0__0__g_texFroxel_sampleLod]
    _2826 = __3__36__0__0__g_texFroxel.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_2817, _2818, _2797), 0.0f);
    _2832 = 1.0f / max(0.01f, _2826.w);  // [sem: _3__36__0__0__g_texFroxel_sampleLod_derived]
    _2836 = max(0.0f, (_2821.x - _2826.x));
    _2837 = max(0.0f, (_2821.y - _2826.y));
    _2838 = max(0.0f, (_2821.z - _2826.z));
    _2839 = _2832 * _2821.w;
    bool __defer_2794_2859 = false;
    if (_148) {
      _2860 = false;
      _2861 = _2839;
      _2862 = 0.0f;
      _2863 = 0.0f;
      _2864 = 0.0f;
      __defer_2794_2859 = true;
    } else {
      if (!(_122 == 29)) {
        if (!(_122 == 24)) {
          _2849 = (_2836 * _2832);
          _2850 = (_2837 * _2832);
          _2851 = (_2838 * _2832);
        } else {
          _2849 = 0.0f;
          _2850 = 0.0f;
          _2851 = 0.0f;
        }
        _2854 = or((_602 < 1e-07f), (_602 == 1.0f));
        _2860 = true;
        _2861 = select(_2854, 1.0f, _2839);
        _2862 = select(_2854, 0.0f, _2849);
        _2863 = select(_2854, 0.0f, _2850);
        _2864 = select(_2854, 0.0f, _2851);
        __defer_2794_2859 = true;
      } else {
        _3027 = 0.0f;
        _3028 = 0.0f;
        _3029 = 0.0f;
        _3030 = _2839;
        _3031 = false;
        _3032 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _3033 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _3034 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _3035 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        _3036 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        _3037 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
      }
    }
    if (__defer_2794_2859) {
      if (_122 == 24) {
        if (and((!(_602 == 1.0f)), (!or((_602 < 1e-07f), or((!(_271 <= 128.0f)), (!(_2747 > 128.0f))))))) {
          _2880 = (int)(saturate(_600) * _2799);
          _2881 = (int)(saturate(_601) * _2800);
          _2883 = _nearFarProj.x;
          _2885 = _2883 / max(1e-07f, _602);
          _2886 = 2.0f / _2799;
          _2887 = 2.0f / _2800;
          _2892 = (int)((int)((int)(_2880) % (int)(2)) << 1) + (int)(-1);
          _2895 = _2885;
          _2896 = _2885;
          _2897 = _2885;
          _2898 = 0;
          _2899 = 0;
          _2900 = 0;
          while(true) {
            _2901 = (int)(_2900) * (int)((int)((int)((int)(_2881) % (int)(2)) << 1) + (int)(-1));
            _2904 = (((float)((int)(_2901))) * _2887) + _601;
            _2910 = _nearFarProj.x;
            _2912 = _2910 / max(1e-07f, ((__3__36__0__0__g_depthHalf.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_600, _2904), 0.0f)).x));
            _2916 = abs(_2912 - _2885);
            _2917 = (_2916 < _2897);
            _2918 = select(_2917, _2916, _2897);
            _2926 = _2910 / max(1e-07f, ((__3__36__0__0__g_depthHalf.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(((((float)((int)(_2892))) * _2886) + _600), _2904), 0.0f)).x));
            _2927 = min(min(_2895, _2912), _2926);
            _2928 = max(max(_2896, _2912), _2926);
            _2930 = abs(_2926 - _2885);
            _2931 = (_2930 < _2918);
            _2933 = select(_2931, _2892, select(_2917, 0, _2898));
            _2935 = select(or(_2931, _2917), _2901, _2899);
            _2936 = (int)(_2900) + (int)(1);
            if (!(_2936 == 2)) {
              _2895 = _2927;
              _2896 = _2928;
              _2897 = select(_2931, _2930, _2918);
              _2898 = _2933;
              _2899 = _2935;
              _2900 = _2936;
              continue;
            }
            break;
            break;
          }
          if (((_2928 - _2927) / _2928) > ((max(0.0f, (_2927 + -20000.0f)) * 0.0001f) + 0.1f)) {
            _2992 = ((float)((int)(_2933)));
            _2993 = ((float)((int)(_2935)));
          } else {
            _2955 = _frameNumber.x;
            _2960 = (uint)(((((float)((uint)((uint)(_2881)))) * _2799) + ((float)((uint)((uint)(_2880))))) + ((float)((uint)((uint)(((int)((uint)((uint)(_2955)) * (uint)(11))) & 1023)))));
            _2961 = (uint)((uint)(_2960)) >> 1;
            _2963 = (uint)((uint)(_2960)) >> 3;
            _2975 = (float)((uint)((uint)(_2960)));
            _2978 = 0.33676624f / sqrt(_2975 + -0.3f);
            _2983 = ((((float)((uint)((uint)(((int)((uint)((uint)(_2961)) * (uint)(-1029531031))) ^ _2963)))) * 2.3283064e-10f) + -0.5f) * ((_2975 * 0.7548776f) + _2978);
            _2984 = ((((float)((uint)((uint)(((int)((uint)((uint)(((int)((uint)((uint)(_2961)) * (uint)(1103515245))) ^ 1)) * (uint)(1103515245))) ^ _2963)))) * 2.3283064e-10f) + -0.5f) * ((_2975 * 0.56984025f) + _2978);
            _2992 = ((-0.5f - floor(_2983)) + _2983);
            _2993 = ((-0.5f - floor(_2984)) + _2984);
          }
          _2996 = (_2992 * _2886) + _600;
          _2997 = (_2993 * _2887) + _601;
          // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod]
          _2999 = __3__36__0__0__g_texSkyInscatter.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_2996, _2997), 0.0f);
          // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod]
          _3004 = __3__36__0__0__g_texSkyExtinction.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_2996, _2997), 0.0f);
          _3027 = _2862;
          _3028 = _2863;
          _3029 = _2864;
          _3030 = _2861;
          _3031 = _2860;
          _3032 = (-0.0f - min(0.0f, (-0.0f - _2999.x)));  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _3033 = (-0.0f - min(0.0f, (-0.0f - _2999.y)));  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _3034 = (-0.0f - min(0.0f, (-0.0f - _2999.z)));  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _3035 = (-0.0f - min(0.0f, (-0.0f - _3004.x)));  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
          _3036 = (-0.0f - min(0.0f, (-0.0f - _3004.y)));  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
          _3037 = (-0.0f - min(0.0f, (-0.0f - _3004.z)));  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        } else {
          _3027 = _2862;
          _3028 = _2863;
          _3029 = _2864;
          _3030 = _2861;
          _3031 = _2860;
          _3032 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _3033 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _3034 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _3035 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
          _3036 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
          _3037 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        }
      } else {
        _3027 = _2862;
        _3028 = _2863;
        _3029 = _2864;
        _3030 = _2861;
        _3031 = _2860;
        _3032 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _3033 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _3034 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _3035 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        _3036 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        _3037 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
      }
    }
    if (_148) {
      _3041 = saturate((_2797 + -0.75f) * 4.0f);  // [sem: expr_sat]
      _3052 = ((_3041 * (_2182 - _2836)) + _2836);
      _3053 = ((_3041 * (_2183 - _2837)) + _2837);
      _3054 = ((_3041 * (_2184 - _2838)) + _2838);
    } else {
      _3052 = _2182;
      _3053 = _2183;
      _3054 = _2184;
    }
    // RenoDX: >>> [Patch: RefractionNightInscatterAttenuation] [Version: 1.16.00]
    // Description: _3052/_3053/_3054 are the atmospheric in-scattering terms that this refraction
    //              pass adds on top of the refracted scene colour for water, ice and other special
    //              refraction surfaces. When the night sky attenuation feature is enabled, the sky
    //              itself is darkened in a separate pass, but this in-scattering is computed from
    //              the unmodified atmosphere constants and therefore stays at daytime brightness -
    //              refracting surfaces end up glowing brighter than the sky behind them at night.
    //              This block scales the in-scattering by sun elevation: fully unattenuated while
    //              the sun is at or above the horizon, ramping to 15% once the sun is more than
    //              about 14 degrees below it, matching the separate sky darkening.
    if (NIGHT_SKY_ATTENUATION == 1.f) {
      float _nightFactor = saturate(-_sunDirection.y * 4.0f);
      float _nightAtten = lerp(1.0f, 0.15f, _nightFactor);
      _3052 *= _nightAtten;
      _3053 *= _nightAtten;
      _3054 *= _nightAtten;
    }
    // RenoDX: <<< [Patch: RefractionNightInscatterAttenuation]
    _3064 = (_122 == 24);
    _3069 = (int)((_2799 * _600) + 0.5f);
    _3070 = (int)((_2800 * _601) + 0.5f);
    [branch]
    if (_3064) {
      if (!(((((uint)(__3__36__0__0__g_sceneNormal.Load(int3(_3069, _3070, 0)))).x) & 1073741824) == 0)) {
        _3110 = exp2((saturate(_114.w) * 20.0f) + -8.0f) + -0.00390625f;  // [sem: _3__36__0__0__g_character_load_derived]
        _3111 = _3110 * select((_114.x < 0.04045f), (_114.x * 0.07739938f), exp2(log2((_114.x + 0.055f) * 0.94786733f) * 2.4f));
        _3112 = _3110 * select((_114.y < 0.04045f), (_114.y * 0.07739938f), exp2(log2((_114.y + 0.055f) * 0.94786733f) * 2.4f));
        _3113 = _3110 * select((_114.z < 0.04045f), (_114.z * 0.07739938f), exp2(log2((_114.z + 0.055f) * 0.94786733f) * 2.4f));
        _3126 = ((_3111 * 0.61312f) + (_3112 * 0.33951f)) + (_3113 * 0.04737f);
        _3127 = ((_3111 * 0.0702f) + (_3112 * 0.91636f)) + (_3113 * 0.01345f);
        _3128 = ((_3111 * 0.02062f) + (_3112 * 0.10958f)) + (_3113 * 0.8698f);
        _3129 = dot(float3(_3126, _3127, _3128), float3(0.212671f, 0.71516f, 0.072169f));
        _3132 = max(_3129, 1.0f) / max(_3129, 0.1f);
        _3137 = (_3126 * _3132);
        _3138 = (_3127 * _3132);
        _3139 = (_3128 * _3132);
        _3140 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
        _3141 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
        _3142 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      } else {
        _3137 = 0.0f;
        _3138 = 0.0f;
        _3139 = 0.0f;
        _3140 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
        _3141 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
        _3142 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      }
    } else {
      _3137 = 0.0f;
      _3138 = 0.0f;
      _3139 = 0.0f;
      _3140 = (_114.x * 4.0f);  // [sem: _3__36__0__0__g_character_load_derived]
      _3141 = (_114.y * 4.0f);  // [sem: _3__36__0__0__g_character_load_derived]
      _3142 = (_114.z * 4.0f);  // [sem: _3__36__0__0__g_character_load_derived]
    }
    // [sem: _3__36__0__0__g_texFroxelLight_sampleLod]
    _3144 = __3__36__0__0__g_texFroxelLight.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_2817, _2818, _2797), 0.0f);
    _3148 = 1.0f - _261;
    // [sem: _3__36__0__0__g_sceneSpecular_sampleLod]
    _3159 = __3__36__0__0__g_sceneSpecular.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y), 0.0f);
    _3167 = __3__36__0__0__g_baseColor.Load(int3(_3069, _3070, 0));  // [sem: _3__36__0__0__g_baseColor_load]
    _3173 = ((float)((uint)((uint)(((uint)((uint)(_3167.x)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _3176 = ((float)((uint)((uint)(_3167.x & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _3180 = ((float)((uint)((uint)(((uint)((uint)(_3167.y)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _3184 = saturate(_3173 * _3173);  // [sem: expr_sat]
    _3185 = saturate(_3176 * _3176);  // [sem: expr_sat]
    _3186 = saturate(_3180 * _3180);  // [sem: expr_sat]
    // [sem: _3__36__0__0__g_dlssRRNormalRoughnessOpaque_sampleLod]
    _3206 = __3__36__0__0__g_dlssRRNormalRoughnessOpaque.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_600, _601), 0.0f);
    _3212 = rsqrt(dot(float3(_3206.x, _3206.y, _3206.z), float3(_3206.x, _3206.y, _3206.z)));  // [sem: invLength]
    _3213 = _3212 * _3206.x;
    _3214 = _3212 * _3206.y;
    _3215 = _3212 * _3206.z;
    _3217 = rsqrt(dot(float3(_603, _604, _605), float3(_603, _604, _605)));  // [sem: invLength]
    _3225 = _3206.w * _3206.w;
    _3226 = abs(dot(float3(_3213, _3214, _3215), float3((-0.0f - (_603 * _3217)), (-0.0f - (_604 * _3217)), (-0.0f - (_605 * _3217)))));
    _3227 = _3226 * _3226;
    _3228 = _3227 * _3226;
    _3230 = (_3225 * _3225) * _3225;
    _3257 = mad(0.04f, max(0.0f, ((1.0f / dot(float3(mad(-1.36772f, _3228, mad(3.59685f, _3227, 1.0f)), mad(9.22949f, _3228, mad(-16.3174f, _3227, 9.04401f)), mad(-20.2123f, _3228, mad(19.7886f, _3227, 5.56589f))), float3(1.0f, _3225, _3230))) * dot(float2(mad(3.32707f, _3226, 0.0365463f), mad(-9.04756f, _3226, 9.0632f)), float2(1.0f, _3225)))), max(0.0f, ((1.0f / dot(float3(mad(59.4188f, _3228, mad(2.92338f, _3226, 1.0f)), mad(222.592f, _3228, mad(-27.0302f, _3226, 20.3225f)), mad(316.627f, _3228, mad(626.13f, _3226, 121.563f))), float3(1.0f, _3225, _3230))) * dot(float2(mad(-1.28514f, _3226, 0.99044f), mad(-0.755907f, _3226, 1.29678f)), float2(1.0f, _3225)))));
    __3__38__0__1__g_dlssRRDiffuseAlbedoUAV[int2(_57, _58)] = float4(saturate(((_3185 * 0.33951f) + (_3184 * 0.61312f)) + (_3186 * 0.04737f)), saturate(((_3185 * 0.91636f) + (_3184 * 0.0702f)) + (_3186 * 0.01345f)), saturate(((_3185 * 0.10958f) + (_3184 * 0.02062f)) + (_3186 * 0.8698f)), 1.0f);
    __3__38__0__1__g_dlssRRSpecularAlbedoUAV[int2(_57, _58)] = float4(_3257, _3257, _3257, 1.0f);
    __3__38__0__1__g_dlssRRNormalRoughnessUAV[int2(_57, _58)] = float4(_3213, _3214, _3215, _3206.w);
    [branch]
    if (_3064) {
      __3__38__0__1__g_depthOpaqueTintColorRefractedUAV[int2(_57, _58)] = int2(((int)min((uint)(16777215), (uint)(((int)((uint)((_602 * 1.6777215e+07f) + 0.499999f)))))), ((int)((int)((int)(((int)((uint)((uint)(saturate(sqrt(saturate(_2070))) * 255.0f)) << 8)) & 65280) | (int)(((int)((uint)((uint)(saturate(sqrt(saturate(_2069))) * 255.0f)) << 16)) & 16711680)) | (int)(((int)((uint)(saturate(sqrt(saturate(_2071))) * 255.0f))) & 255)) | (int)((int)((uint)((uint)(saturate(select(_3031, 1.0f, 0.0f)) * 255.0f)) << 24))));
    }
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The direct beam's transmittance is converted to working space earlier in this shader, and the lit refraction result carrying it is converted a second time here; because the matrix rows sum to one that second pass only desaturates. On uses the single conversion, so low-sun light keeps the colour of the sky it arrives through, while every other term of the output is unchanged. Off is the exact vanilla double conversion. The gate is on the whole assignment because the in-scattering terms and the froxel term are summed in a single interleaved expression, so the second matrix application is not a separable sub-expression.
    _3339 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (((((((((min(60000.0f, _2730) * _3148) + _2348) + _3052) + 0.0f) + 0.0f) + ((_2069 * _316) * (((((_3137 + _2738.x) * _3035) + _3032) * _3030) + _3027))) + select(_247, (_3140 * _3144.x), 0.0f)) + (_3159.x * _317))) : (((((((((min(60000.0f, _2730) * _3148) + _2348) + (_3052 * 0.61312f)) + (_3053 * 0.33951f)) + (_3054 * 0.04737f)) + ((_2069 * _316) * (((((_3137 + _2738.x) * _3035) + _3032) * _3030) + _3027))) + select(_247, (_3140 * _3144.x), 0.0f)) + (_3159.x * _317)));
    _3340 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (((((((((min(60000.0f, _2731) * _3148) + _2349) + 0.0f) + _3053) + 0.0f) + ((_2070 * _316) * (((((_3138 + _2738.y) * _3036) + _3033) * _3030) + _3028))) + select(_247, (_3141 * _3144.y), 0.0f)) + (_3159.y * _317))) : (((((((((min(60000.0f, _2731) * _3148) + _2349) + (_3052 * 0.0702f)) + (_3053 * 0.91636f)) + (_3054 * 0.01345f)) + ((_2070 * _316) * (((((_3138 + _2738.y) * _3036) + _3033) * _3030) + _3028))) + select(_247, (_3141 * _3144.y), 0.0f)) + (_3159.y * _317)));
    _3341 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (((((((((min(60000.0f, _2732) * _3148) + _2350) + 0.0f) + 0.0f) + _3054) + ((_2071 * _316) * (((((_3139 + _2738.z) * _3037) + _3034) * _3030) + _3029))) + select(_247, (_3142 * _3144.z), 0.0f)) + (_3159.z * _317))) : (((((((((min(60000.0f, _2732) * _3148) + _2350) + (_3052 * 0.02062f)) + (_3053 * 0.10958f)) + (_3054 * 0.8698f)) + ((_2071 * _316) * (((((_3139 + _2738.z) * _3037) + _3034) * _3030) + _3029))) + select(_247, (_3142 * _3144.z), 0.0f)) + (_3159.z * _317)));
    // RenoDX: <<< [Patch: DirectLightMatrixFix]
    _3342 = 1.0f;  // [sem: _3__36__0__0__g_sceneColor_sampleLod_derived]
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
    float _rndx_refraction_shadow_weight = saturate(_244 * float((bool)_247) * saturate((_2037 - 0.04f) * 16.0f));
    if (MATERIAL_IMPROVEMENTS == 1.f && _rndx_refraction_shadow_weight > 0.0f) {
      float _rndx_surface_shadow = min(_1173, _1245);
      float _rndx_soft_shadow = lerp(1.0f, max(0.3f, _rndx_surface_shadow), _rndx_refraction_shadow_weight);
      float3 _rndx_scene_through = float3(
        (_2069 * _316) * (((((_3137 + _2738.x) * _3035) + _3032) * _3030) + _3027),
        (_2070 * _316) * (((((_3138 + _2738.y) * _3036) + _3033) * _3030) + _3028),
        (_2071 * _316) * (((((_3139 + _2738.z) * _3037) + _3034) * _3030) + _3029)
      );
      float3 _rndx_lit = (float3(_3339, _3340, _3341) - _rndx_scene_through) * _rndx_soft_shadow + _rndx_scene_through;
      _3339 = _rndx_lit.x;
      _3340 = _rndx_lit.y;
      _3341 = _rndx_lit.z;
    }
    // RenoDX: <<< [Patch: RefractionSurfaceShadowGate]
  }
  SV_Target.x = _3339;
  SV_Target.y = _3340;
  SV_Target.z = _3341;
  SV_Target.w = _3342;
  return SV_Target;
}
