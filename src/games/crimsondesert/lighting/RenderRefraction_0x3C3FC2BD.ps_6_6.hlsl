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
  float _88;
  float _92;
  float _96;
  float _100;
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
  float _113;
  float4 _115;
  uint2 _121;
  int _123;
  uint4 _125;
  float4 _128;
  float _134;
  float _135;
  bool _139;
  float _149;
  float _150;
  float _151;
  float _153;
  float _154;
  float _155;
  float _156;
  float _224;
  float _225;
  float _226;
  float _227;
  float _231;
  float _232;
  float _233;
  float _234;
  float _235;
  float _249;
  float _252;
  bool _253;
  float _297;
  float _307;
  float _308;
  float _376;
  float _377;
  float _378;
  float _379;
  float _380;
  float _381;
  float _403;
  float _404;
  float _405;
  float _496;
  float _497;
  float _563;
  float _564;
  float _565;
  float _566;
  float _567;
  float _568;
  int _812;
  float _848;
  float _849;
  float _850;
  float _851;
  int _852;
  int _891;
  float _927;
  float _928;
  float _929;
  float _930;
  int _931;
  int _932;
  int _933;
  int _988;
  float _1025;
  float _1026;
  float _1027;
  float _1028;
  int _1029;
  int _1030;
  int _1076;
  float _1107;
  float _1108;
  float _1109;
  float _1110;
  int _1111;
  int _1112;
  float _1131;
  float _1203;
  float _1219;
  float _1220;
  float _1221;
  float _1243;
  float _1275;
  float _1299;
  float _1357;
  float _1457;
  float _1458;
  float _1459;
  int _1502;
  int _1560;
  int _1639;
  int _1697;
  int _1699;
  int _1757;
  int _1815;
  float _1863;
  float _1864;
  float _1865;
  float _1866;
  float _1878;
  float _1879;
  float _1880;
  float _1881;
  float _1984;
  float _1995;
  float _2306;
  float _2307;
  float _2308;
  float _2483;
  float _2537;
  float _2629;
  float _2630;
  float _2631;
  float _2675;
  float _2676;
  float _2677;
  float _2688;
  float _2689;
  float _2690;
  float _2731;
  float _2753;
  float _2807;
  float _2808;
  float _2809;
  bool _2818;
  float _2819;
  float _2820;
  float _2821;
  float _2822;
  float _2853;
  float _2854;
  float _2855;
  int _2856;
  int _2857;
  int _2858;
  float _2950;
  float _2951;
  float _2985;
  float _2986;
  float _2987;
  float _2988;
  bool _2989;
  float _2990;
  float _2991;
  float _2992;
  float _2993;
  float _2994;
  float _2995;
  float _3010;
  float _3011;
  float _3012;
  float _3095;
  float _3096;
  float _3097;
  float _3098;
  float _3099;
  float _3100;
  float _169;
  float _170;
  float _173;
  float _174;
  float _178;
  float _180;
  float _181;
  float _182;
  float _183;
  float _185;
  float _188;
  float _190;
  float _202;
  float _206;
  float _210;
  float _212;
  float _218;
  float _219;
  float _220;
  float _221;
  bool _237;
  bool _238;
  float _239;
  float _262;
  float _263;
  float _264;
  float _265;
  float _266;
  float _267;
  float _269;
  float _270;
  float _272;
  float _273;
  float _277;
  float _281;
  float _282;
  float _283;
  float _286;
  float _287;
  float _288;
  float _291;
  float _298;
  int _311;
  int _312;
  float _317;
  float _318;
  float _328;
  float _329;
  float _339;
  float _340;
  float _348;
  float _349;
  float _350;
  float _351;
  float _353;
  float _354;
  float _355;
  float _356;
  float _357;
  float _363;
  float _364;
  float _365;
  float _366;
  float _367;
  float _382;
  float _387;
  float _395;
  float _412;
  float _420;
  float _424;
  float _425;
  float _426;
  float _428;
  float _429;
  float _430;
  float _432;
  float _433;
  float _434;
  float _436;
  float _437;
  float _438;
  float _440;
  float _441;
  float _442;
  float _454;
  float _463;
  float _466;
  float _468;
  float _490;
  float _502;
  float _506;
  float _507;
  float _508;
  int _511;
  int _512;
  float _517;
  float _518;
  float _535;
  float _537;
  float _539;
  float _540;
  float _556;
  float4 _579;
  float _584;
  float _597;
  float _598;
  float _599;
  float _600;
  float _601;
  float _602;
  float _615;
  float _616;
  float _617;
  float _630;
  float _631;
  float _632;
  float _634;
  float _635;
  float _636;
  float _638;
  float _639;
  float _640;
  float _642;
  float _643;
  float _644;
  float _646;
  float _647;
  float _648;
  float _650;
  float _651;
  float _652;
  float _664;
  int _666;
  float _667;
  float _669;
  uint _679;
  uint _687;
  uint _695;
  uint _703;
  uint _711;
  uint _719;
  uint _727;
  uint _735;
  uint _743;
  uint _751;
  uint _759;
  uint _767;
  uint _775;
  uint _783;
  uint _791;
  uint _799;
  bool _801;
  float _827;
  float _828;
  float _829;
  float _830;
  bool _841;
  float _854;
  float _855;
  float _856;
  float _858;
  float _859;
  float _860;
  float _862;
  float _863;
  float _864;
  float _866;
  float _867;
  float _868;
  float _880;
  float _906;
  float _907;
  bool _918;
  bool _934;
  float _937;
  float _938;
  float _939;
  float _940;
  float _941;
  float _942;
  float _944;
  float _945;
  float _946;
  float _947;
  float _948;
  float _949;
  float _951;
  float _952;
  float _953;
  float _955;
  float _956;
  float _957;
  float _959;
  float _960;
  float _961;
  float _963;
  float _964;
  float _965;
  float _977;
  float _989;
  float _990;
  float _997;
  float _999;
  float _1003;
  float _1004;
  float _1005;
  float _1006;
  bool _1017;
  float _1032;
  float _1033;
  float _1034;
  float _1035;
  float _1036;
  float _1037;
  float _1039;
  float _1040;
  float _1041;
  float _1043;
  float _1044;
  float _1045;
  float _1047;
  float _1048;
  float _1049;
  float _1051;
  float _1052;
  float _1053;
  float _1065;
  float _1087;
  float _1088;
  bool _1099;
  float _1115;
  float _1116;
  float _1133;
  float _1134;
  float _1135;
  float _1137;
  float _1138;
  float _1139;
  float _1141;
  float _1142;
  float _1143;
  float _1145;
  float _1146;
  float _1147;
  float _1151;
  float _1155;
  float _1159;
  float _1174;
  float4 _1178;
  float _1183;
  float _1188;
  float _1190;
  float _1197;
  float _1206;
  bool _1207;
  float _1210;
  float _1213;
  float _1214;
  float _1216;
  float _1217;
  float _1224;
  float _1228;
  float _1230;
  float _1234;
  float _1235;
  float _1238;
  float _1245;
  float _1250;
  float _1252;
  float _1260;
  float _1262;
  float _1266;
  float _1267;
  float _1270;
  float _1277;
  float _1282;
  float _1284;
  float _1290;
  float _1291;
  float _1292;
  float _1293;
  float _1301;
  float _1302;
  float _1308;
  float _1313;
  float _1315;
  float _1319;
  float _1327;
  float _1334;
  float2 _1362;
  int _1366;
  float _1379;
  float _1380;
  float _1384;
  float _1386;
  float _1402;
  float _1403;
  float _1404;
  float _1423;
  float _1425;
  float _1430;
  float _1438;
  float _1442;
  float _1445;
  float _1451;
  float _1472;
  float _1473;
  float _1481;
  float _1483;
  float _1490;
  float _1492;
  float _1494;
  float _1496;
  float _1498;
  float _1500;
  float4 _1504;
  float _1505;
  float _1506;
  float _1507;
  float _1508;
  float _1522;
  float _1523;
  float _1524;
  float4 _1532;
  float _1533;
  float _1534;
  float _1535;
  int _1542;
  int _1543;
  int _1544;
  int _1557;
  float _1564;
  float _1565;
  float _1566;
  float _1571;
  float _1572;
  float _1573;
  float _1574;
  float _1575;
  float _1576;
  float _1580;
  float _1581;
  float _1582;
  float _1584;
  float _1593;
  float4 _1596;
  float4 _1602;
  float _1618;
  float _1621;
  float _1623;
  float _1624;
  float _1625;
  int _1635;
  float4 _1641;
  float _1642;
  float _1643;
  float _1644;
  float _1645;
  float _1659;
  float _1660;
  float _1661;
  float4 _1669;
  float _1670;
  float _1671;
  float _1672;
  int _1679;
  int _1680;
  int _1681;
  int _1694;
  float _1705;
  float _1706;
  float _1707;
  float _1709;
  float _1718;
  float4 _1719;
  float4 _1724;
  float _1740;
  float _1743;
  float _1745;
  float _1746;
  float _1747;
  float4 _1759;
  float _1760;
  float _1761;
  float _1762;
  float _1763;
  float _1777;
  float _1778;
  float _1779;
  float4 _1787;
  float _1788;
  float _1789;
  float _1790;
  int _1797;
  int _1798;
  int _1799;
  int _1812;
  float _1819;
  float _1820;
  float _1821;
  float _1823;
  float _1832;
  float4 _1833;
  float4 _1838;
  float _1854;
  float _1857;
  float _1867;
  float _1883;
  float _1884;
  float _1885;
  float _1886;
  float _1888;
  float _1889;
  float _1890;
  float _1891;
  float _1893;
  float _1894;
  float _1895;
  float _1896;
  float _1898;
  float _1899;
  float _1900;
  float _1901;
  float _1903;
  float _1904;
  float _1905;
  float _1906;
  float _1908;
  float _1909;
  float _1910;
  float _1911;
  float _1913;
  float _1914;
  float _1915;
  float _1919;
  float _1920;
  float _1921;
  float _1923;
  float _1924;
  float _1925;
  float _1928;
  float _1929;
  float _1930;
  float _1958;
  float _1959;
  float _1960;
  float _1966;
  float _1996;
  float _2006;
  float _2007;
  float _2008;
  float _2009;
  float _2023;
  float _2027;
  float _2028;
  float _2029;
  float _2039;
  float _2040;
  float _2041;
  float _2043;
  float _2044;
  float _2045;
  float _2046;
  float _2047;
  float _2048;
  float _2050;
  float _2052;
  float _2053;
  float _2066;
  float _2069;
  float _2070;
  float _2072;
  float _2080;
  float _2090;
  float _2091;
  float _2092;
  float _2118;
  float _2127;
  float _2140;
  float _2141;
  float _2142;
  float _2144;
  float _2148;
  float _2149;
  float _2150;
  float _2151;
  float _2152;
  float _2153;
  bool _2155;
  float _2159;
  float _2160;
  float _2161;
  bool _2162;
  float _2166;
  float _2167;
  float _2168;
  float _2169;
  float _2170;
  float _2171;
  float _2172;
  float _2176;
  bool _2177;
  float _2178;
  float _2179;
  float _2180;
  float _2183;
  float _2190;
  float _2191;
  float _2192;
  float _2195;
  float _2199;
  bool _2200;
  float _2203;
  float _2210;
  float _2211;
  float _2212;
  float _2215;
  float _2216;
  float _2217;
  float _2218;
  float _2219;
  float _2220;
  float _2221;
  float _2222;
  float _2225;
  float _2228;
  float _2231;
  float _2234;
  float _2244;
  float _2248;
  float _2254;
  float _2257;
  float _2260;
  float _2262;
  float _2267;
  float _2270;
  float _2277;
  float _2282;
  float _2287;
  float _2301;
  float _2309;
  float _2310;
  float _2311;
  float _2312;
  float _2313;
  float _2314;
  float _2318;
  float _2319;
  float _2320;
  float _2324;
  float _2325;
  float _2326;
  float _2336;
  float _2337;
  int _2339;
  int _2340;
  float _2343;
  float _2345;
  int _2349;
  int _2350;
  float _2373;
  float _2374;
  float _2375;
  float _2381;
  float _2382;
  float _2383;
  float _2384;
  float _2385;
  float _2386;
  float _2389;
  float _2392;
  float _2393;
  float _2399;
  float _2400;
  float _2401;
  float _2402;
  float _2403;
  float _2404;
  int _2407;
  float _2414;
  int _2416;
  uint2 _2420;
  int _2427;
  float _2437;
  float _2438;
  float _2439;
  float _2441;
  float _2442;
  float _2443;
  float _2444;
  int _2446;
  int _2447;
  int _2449;
  int _2450;
  float _2451;
  float _2452;
  float _2453;
  float _2459;
  float _2460;
  float _2461;
  float _2462;
  float _2463;
  bool _2464;
  float _2468;
  float _2484;
  float _2485;
  float _2490;
  float _2494;
  float _2495;
  float _2496;
  float _2498;
  float _2499;
  float _2500;
  float _2501;
  float _2502;
  float _2504;
  float _2506;
  float _2511;
  float _2512;
  float _2514;
  float _2529;
  float _2555;
  float _2556;
  float _2557;
  float _2558;
  float _2563;
  float _2564;
  float _2565;
  float _2566;
  float _2568;
  float _2572;
  float _2573;
  float _2574;
  float _2576;
  float _2577;
  float _2578;
  float _2579;
  float _2589;
  float _2592;
  float _2600;
  bool _2603;
  bool _2604;
  bool _2605;
  bool _2606;
  float _2623;
  float _2632;
  float _2633;
  float _2634;
  float _2636;
  float _2637;
  float _2638;
  float _2639;
  float _2640;
  float _2641;
  float _2645;
  float _2646;
  float _2648;
  float _2660;
  float _2667;
  float4 _2696;
  float _2705;
  float _2707;
  float _2709;
  float _2710;
  float _2732;
  float _2755;
  float _2757;
  float _2758;
  float _2759;
  float _2760;
  float _2775;
  float _2776;
  float4 _2779;
  float4 _2784;
  float _2790;
  float _2794;
  float _2795;
  float _2796;
  float _2797;
  bool _2812;
  int _2838;
  int _2839;
  float _2841;
  float _2843;
  float _2844;
  float _2845;
  int _2850;
  int _2859;
  float _2862;
  float _2868;
  float _2870;
  float _2874;
  bool _2875;
  float _2876;
  float _2884;
  float _2885;
  float _2886;
  float _2888;
  bool _2889;
  int _2891;
  int _2893;
  int _2894;
  int _2913;
  uint _2918;
  int _2919;
  int _2921;
  float _2933;
  float _2936;
  float _2941;
  float _2942;
  float _2954;
  float _2955;
  float4 _2957;
  float4 _2962;
  float _2999;
  bool _3022;
  int _3027;
  int _3028;
  float _3068;
  float _3069;
  float _3070;
  float _3071;
  float _3084;
  float _3085;
  float _3086;
  float _3087;
  float _3090;
  float4 _3102;
  float _3106;
  float4 _3117;
  uint4 _3125;
  float _3131;
  float _3134;
  float _3138;
  float _3142;
  float _3143;
  float _3144;
  float4 _3164;
  float _3170;
  float _3171;
  float _3172;
  float _3173;
  float _3175;
  float _3183;
  float _3184;
  float _3185;
  float _3186;
  float _3188;
  float _3215;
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
  _88 = mad(_73, _65, (_68 * _63));
  _92 = mad(_74, _65, (_69 * _63));
  _96 = mad(_75, _65, (_70 * _63));
  _100 = mad(_76, _65, (_71 * _63));
  _102 = mad(_81, _66, _100) + _86;
  _103 = (mad(_78, _66, _88) + _83) / _102;
  _104 = (mad(_79, _66, _92) + _84) / _102;
  _105 = (mad(_80, _66, _96) + _85) / _102;
  _107 = _viewPos.x;
  _108 = _viewPos.y;
  _109 = -0.0f - _108;
  _110 = _viewPos.z;
  _111 = _107 + _103;
  _112 = _108 + _104;
  _113 = _110 + _105;
  _115 = __3__36__0__0__g_character.Load(int3(_57, _58, 0));  // [sem: _3__36__0__0__g_character_load]
  _121 = __3__36__0__0__g_stencilTranslucent.Load(int3(_57, _58, 0));  // [sem: _3__36__0__0__g_stencilTranslucent_load]
  _123 = _121.x & 127;  // [sem: _3__36__0__0__g_stencilTranslucent_load_derived]
  _125 = __3__36__0__0__g_baseColor.Load(int3(_57, _58, 0));  // [sem: _3__36__0__0__g_baseColor_load]
  _128 = __3__36__0__0__g_normal.Load(int3(_57, _58, 0));  // [sem: _3__36__0__0__g_normal_load]
  _134 = (float)((uint)((uint)(_125.w & 255)));  // [sem: _3__36__0__0__g_baseColor_load_derived]
  _135 = _134 * 0.003921569f;
  _139 = (((int)((uint)((_128.w * 3.0f) + 0.5f))) == 1);  // [sem: _3__36__0__0__g_normal_load_derived]
  _149 = (saturate(_128.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
  _150 = (saturate(_128.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
  _151 = (saturate(_128.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
  _153 = rsqrt(dot(float3(_149, _150, _151), float3(_149, _150, _151)));  // [sem: invLength]
  _154 = _153 * _149;
  _155 = _153 * _150;
  _156 = _151 * _153;
  bool __defer_0_223 = false;
  if ((_121.x & 126) == 24) {
    _218 = rsqrt(dot(float3(_154, _155, _156), float3(_154, _155, _156)));  // [sem: invLength]
    _219 = _218 * _154;
    _220 = _218 * _155;
    _221 = _218 * _156;
    if (!(_123 == 24)) {
      _224 = _219;
      _225 = _220;
      _226 = _221;
      _227 = _135;
      __defer_0_223 = true;
    } else {
      _231 = _219;
      _232 = _220;
      _233 = _221;
      _234 = _135;
      _235 = 1.0f;
    }
  } else {
    _169 = (((float)((uint)((uint)(((uint)((uint)(_125.w)) >> 8) & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _170 = (_134 * 0.007843138f) + -1.0f;
    _173 = (_169 + _170) * 0.5f;
    _174 = (_169 - _170) * 0.5f;
    _178 = (1.0f - abs(_173)) - abs(_174);
    _180 = rsqrt(dot(float3(_173, _174, _178), float3(_173, _174, _178)));  // [sem: invLength]
    _181 = _180 * _173;
    _182 = _180 * _174;
    _183 = _180 * _178;
    _185 = select((_156 >= 0.0f), 1.0f, -1.0f);
    _188 = -0.0f - (1.0f / (_185 + _156));
    _190 = (_154 * _155) * _188;
    _202 = mad(_183, _154, mad(_182, _190, (((((_154 * _154) * _185) * _188) + 1.0f) * _181)));
    _206 = mad(_183, _155, mad(_182, (((_155 * _155) * _188) + _185), ((_181 * _185) * _190)));
    _210 = mad(_183, _156, mad(_182, (-0.0f - _155), (-0.0f - ((_185 * _154) * _181))));
    _212 = rsqrt(dot(float3(_202, _206, _210), float3(_202, _206, _210)));  // [sem: invLength]
    _224 = (_212 * _202);
    _225 = (_212 * _206);
    _226 = (_212 * _210);
    _227 = (((float)((uint)((uint)(_125.z & 255)))) * 0.003921569f);
    __defer_0_223 = true;
  }
  if (__defer_0_223) {
    _231 = _224;
    _232 = _225;
    _233 = _226;
    _234 = _227;
    _235 = select((_123 == 25), 0.6f, 0.0f);
  }
  _237 = (_123 == 29);
  _238 = or(_237, _139);
  _239 = select(_238, 1.0f, 0.0f);
  bool __defer_230_248 = false;
  if (_139) {
    if (_237) {
      _249 = select(((((int)((uint)(_234 * 255.0f))) & 128) != 0), 1.0f, 0.0f);
      __defer_230_248 = true;
    } else {
      _252 = 0.0f;
      _253 = false;
    }
  } else {
    if (_237) {
      _249 = 0.0f;
      __defer_230_248 = true;
    } else {
      _252 = 0.0f;
      _253 = false;
    }
  }
  if (__defer_230_248) {
    _252 = _249;
    _253 = (_232 < 0.0f);
  }
  _262 = sqrt(((_104 * _104) + (_103 * _103)) + (_105 * _105));
  _263 = max(1e-05f, _262);
  _264 = (-0.0f - _103) / _263;
  _265 = (-0.0f - _104) / _263;
  _266 = (-0.0f - _105) / _263;
  _267 = dot(float3(_231, _232, _233), float3(_264, _265, _266));
  if (_237) {
    _269 = select(_253, 1.33f, 1.0f);
    _270 = select(_253, 1.0f, 1.33f);
    _272 = saturate(saturate(_267));  // [sem: expr_sat]
    _273 = _269 / _270;
    _277 = (_273 * _273) * (1.0f - (_272 * _272));
    if (!(_277 >= 1.0f)) {
      _281 = sqrt(1.0f - _277);
      _282 = _272 * _269;
      _283 = _281 * _270;
      _286 = (_282 - _283) / (_283 + _282);
      _287 = _272 * _270;
      _288 = _281 * _269;
      _291 = (_287 - _288) / (_288 + _287);
      _297 = (((_291 * _291) + (_286 * _286)) * 0.5f);
    } else {
      _297 = 1.0f;
    }
    _298 = 1.0f - _297;
    if (_253) {
      _307 = _298;
      _308 = max(((5.0f - (saturate(_262 * 0.015625f) * 4.0f)) * _297), 1.0f);
    } else {
      _307 = _298;
      _308 = 1.0f;
    }
  } else {
    _307 = 1.0f;
    _308 = 1.0f;
  }
  _311 = (int)(floor(TEXCOORD.x));
  _312 = (int)(floor(TEXCOORD.y));
  _317 = abs(TEXCOORD.x - ((float)((int)(_311))));
  _318 = abs(TEXCOORD.y - ((float)((int)(_312))));
  _328 = _bufferSizeAndInvSize.x;
  _329 = _bufferSizeAndInvSize.y;
  _339 = ((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(((int)(_328 * select(((_311 & 1) == 0), _317, (1.0f - _317)))), ((int)(select(((_312 & 1) == 0), _318, (1.0f - _318)) * _329)), 0)))).x) & 16777215)))) * 5.960465e-08f;
  _340 = max(1e-07f, _339);
  _348 = mad(_81, _340, _100) + _86;
  _349 = (mad(_78, _340, _88) + _83) / _348;
  _350 = (mad(_79, _340, _92) + _84) / _348;
  _351 = (mad(_80, _340, _96) + _85) / _348;
  _353 = _nearFarProj.x;
  _354 = _353 / _66;
  _355 = _103 - _349;
  _356 = _104 - _350;
  _357 = _105 - _351;
  _363 = sqrt(((_356 * _356) + (_355 * _355)) + (_357 * _357));
  _364 = -0.0f - _264;
  _365 = -0.0f - _265;
  _366 = -0.0f - _266;
  _367 = dot(float3(_364, _365, _366), float3(_231, _232, _233));
  if (_367 < 0.0f) {
    _376 = _231;
    _377 = _232;
    _378 = _233;
    _379 = (-0.0f - _367);
    _380 = 1.0f;
    _381 = 1.33f;
  } else {
    _376 = (-0.0f - _231);
    _377 = (-0.0f - _232);
    _378 = (-0.0f - _233);
    _379 = _367;
    _380 = 1.33f;
    _381 = 1.0f;
  }
  _382 = _380 / _381;
  _387 = 1.0f - ((_382 * _382) * (1.0f - (_379 * _379)));
  if (!(_387 < 0.0f)) {
    _395 = (_382 * _379) - sqrt(_387);
    _403 = ((_395 * _376) + (_382 * _364));
    _404 = ((_395 * _377) + (_382 * _365));
    _405 = ((_395 * _378) + (_382 * _366));
  } else {
    _403 = 0.0f;
    _404 = 0.0f;
    _405 = 0.0f;
  }
  _412 = max(0.001f, sqrt(((_404 * _404) + (_403 * _403)) + (_405 * _405)));
  if (_239 < 0.5f) {
    _420 = ((_363 - _234) * _239) + _234;
    _424 = ((_403 / _412) * _420) + _103;
    _425 = ((_404 / _412) * _420) + _104;
    _426 = ((_405 / _412) * _420) + _105;
    _428 = _viewProjRelative[0].x;
    _429 = _viewProjRelative[1].x;
    _430 = _viewProjRelative[3].x;
    _432 = _viewProjRelative[0].y;
    _433 = _viewProjRelative[1].y;
    _434 = _viewProjRelative[3].y;
    _436 = _viewProjRelative[0].z;
    _437 = _viewProjRelative[1].z;
    _438 = _viewProjRelative[3].z;
    _440 = _viewProjRelative[0].w;
    _441 = _viewProjRelative[1].w;
    _442 = _viewProjRelative[3].w;
    _454 = mad(_438, _426, mad(_434, _425, (_430 * _424))) + _442;
    _496 = ((((mad(_436, _426, mad(_432, _425, (_428 * _424))) + _440) / _454) * 0.5f) + 0.5f);
    _497 = (0.5f - (((mad(_437, _426, mad(_433, _425, (_429 * _424))) + _441) / _454) * 0.5f));
  } else {
    _463 = select((_156 >= 0.0f), 1.0f, -1.0f);
    _466 = -0.0f - (1.0f / (_463 + _156));
    _468 = (_154 * _155) * _466;
    _490 = saturate(_363 * 5.0f) * (0.33000004f / (_354 + 1.0f));  // [sem: expr_sat]
    _496 = ((_490 * min(max(dot(float3(_231, _232, _233), float3(((((_154 * _154) * _463) * _466) + 1.0f), (_468 * _463), (-0.0f - (_463 * _154)))), -0.2f), 0.2f)) + TEXCOORD.x);
    _497 = ((_490 * min(max(dot(float3(_231, _232, _233), float3(_468, (((_155 * _155) * _466) + _463), (-0.0f - _155))), -0.2f), 0.2f)) + TEXCOORD.y);
  }
  _502 = abs(_267) + 0.001f;
  _506 = _103 - ((_264 * _234) / _502);
  _507 = _104 - ((_265 * _234) / _502);
  _508 = _105 - ((_266 * _234) / _502);
  _511 = (int)(floor(_496));
  _512 = (int)(floor(_497));
  _517 = abs(_496 - ((float)((int)(_511))));
  _518 = abs(_497 - ((float)((int)(_512))));
  _535 = ((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(((int)(select(((_511 & 1) == 0), _517, (1.0f - _517)) * _328)), ((int)(select(((_512 & 1) == 0), _518, (1.0f - _518)) * _329)), 0)))).x) & 16777215)))) * 5.960465e-08f;
  _537 = (_496 * 2.0f) + -1.0f;
  _539 = 1.0f - (_497 * 2.0f);
  _540 = max(1e-07f, _535);
  _556 = mad(_81, _540, mad(_76, _539, (_537 * _71))) + _86;
  if (!(!(_535 >= _60.x))) {
    _563 = TEXCOORD.x;
    _564 = TEXCOORD.y;
    _565 = _339;
    _566 = _349;
    _567 = _350;
    _568 = _351;
  } else {
    _563 = _496;
    _564 = _497;
    _565 = _535;
    _566 = ((mad(_78, _540, mad(_73, _539, (_537 * _68))) + _83) / _556);
    _567 = ((mad(_79, _540, mad(_74, _539, (_537 * _69))) + _84) / _556);
    _568 = ((mad(_80, _540, mad(_75, _539, (_537 * _70))) + _85) / _556);
  }
  _579 = __3__36__0__0__g_extinction.Load(int3(_57, _58, 0));  // [sem: _3__36__0__0__g_extinction_load]
  _584 = _579.w * 10.0f;  // [sem: _3__36__0__0__g_extinction_load_derived]
  _597 = _584 / (((max(0.001f, _579.x) + -1.0f) * _235) + 1.0f);
  _598 = _584 / (((max(0.001f, _579.y) + -1.0f) * _235) + 1.0f);
  _599 = _584 / (((max(0.001f, _579.z) + -1.0f) * _235) + 1.0f);
  _600 = _597 * _579.x;
  _601 = _598 * _579.y;
  _602 = _599 * _579.z;
  _615 = ((_598 * 0.33951f) + (_597 * 0.61312f)) + (_599 * 0.04737f);
  _616 = ((_598 * 0.91636f) + (_597 * 0.0702f)) + (_599 * 0.01345f);
  _617 = ((_598 * 0.10958f) + (_597 * 0.02062f)) + (_599 * 0.8698f);
  _630 = ((_601 * 0.33951f) + (_600 * 0.61312f)) + (_602 * 0.04737f);
  _631 = ((_601 * 0.91636f) + (_600 * 0.0702f)) + (_602 * 0.01345f);
  _632 = ((_601 * 0.10958f) + (_600 * 0.02062f)) + (_602 * 0.8698f);
  _634 = _dynmaicShadowSizeAndInvSize.y;
  _635 = _dynmaicShadowSizeAndInvSize.z;
  _636 = _dynmaicShadowSizeAndInvSize.w;
  _638 = _dynamicShadowProjRelativeTexScale[1][0].x;
  _639 = _dynamicShadowProjRelativeTexScale[1][1].x;
  _640 = _dynamicShadowProjRelativeTexScale[1][2].x;
  _642 = _dynamicShadowProjRelativeTexScale[1][0].y;
  _643 = _dynamicShadowProjRelativeTexScale[1][1].y;
  _644 = _dynamicShadowProjRelativeTexScale[1][2].y;
  _646 = _dynamicShadowProjRelativeTexScale[1][0].z;
  _647 = _dynamicShadowProjRelativeTexScale[1][1].z;
  _648 = _dynamicShadowProjRelativeTexScale[1][2].z;
  _650 = _dynamicShadowProjRelativeTexScale[1][0].w;
  _651 = _dynamicShadowProjRelativeTexScale[1][1].w;
  _652 = _dynamicShadowProjRelativeTexScale[1][2].w;
  _664 = mad(_648, _105, mad(_644, _104, (_640 * _103))) + _652;
  _666 = _frameNumber.x;
  _667 = (float)((uint)((uint)(_58)));
  _669 = (float)((uint)((uint)(_57)));
  _679 = (uint)((uint)((((int)((uint)((uint)((uint)(_666)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_666)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_666)) >> 5) + (int)(-939442524)))) + (uint)((uint)((_328 * _667) + _669));
  _687 = (uint)((uint)((((int)((uint)((uint)((uint)(_679)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_679)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_679)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_666));
  _695 = (uint)((uint)((((int)((uint)((uint)((uint)(_687)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_687)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_687)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_679));
  _703 = (uint)((uint)((((int)((uint)((uint)((uint)(_695)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_695)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_695)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_687));
  _711 = (uint)((uint)((((int)((uint)((uint)((uint)(_703)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_703)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_703)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_695));
  _719 = (uint)((uint)((((int)((uint)((uint)((uint)(_711)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_711)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_711)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_703));
  _727 = (uint)((uint)((((int)((uint)((uint)((uint)(_719)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_719)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_719)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_711));
  _735 = (uint)((uint)((((int)((uint)((uint)((uint)(_727)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_727)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_727)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_719));
  _743 = (uint)((uint)((((int)((uint)((uint)((uint)(_735)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_735)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_735)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_727));
  _751 = (uint)((uint)((((int)((uint)((uint)((uint)(_743)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_743)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_743)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_735));
  _759 = (uint)((uint)((((int)((uint)((uint)((uint)(_751)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_751)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_751)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_743));
  _767 = (uint)((uint)((((int)((uint)((uint)((uint)(_759)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_759)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_759)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_751));
  _775 = (uint)((uint)((((int)((uint)((uint)((uint)(_767)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_767)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_767)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_759));
  _783 = (uint)((uint)((((int)((uint)((uint)((uint)(_775)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_775)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_775)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_767));
  _791 = (uint)((uint)((((int)((uint)((uint)((uint)(_783)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_783)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_783)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_775));
  _799 = (uint)((uint)((((int)((uint)((uint)((uint)(_791)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_791)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_791)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_783));
  _801 = ((_791 & 16777215) == 0);
  if (_801) {
    _812 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_799)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_799)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_799)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_791))));
  } else {
    _812 = _791;
  }
  _827 = (mad(_646, _105, mad(_642, _104, (_638 * _103))) + _650) + (((_635 * 9.834767e-08f) * ((float)((uint)((uint)(((int)((uint)((uint)(_812)) * (uint)(48271))) & 16777215))))) - (_635 * 0.82500005f));
  _828 = (mad(_647, _105, mad(_643, _104, (_639 * _103))) + _651) + (((_636 * 9.834767e-08f) * ((float)((uint)((uint)(((int)((uint)((uint)(_812)) * (uint)(-1964877855))) & 16777215))))) - (_636 * 0.82500005f));
  _829 = 4.0f / _634;
  _830 = 1.0f - _829;
  if (!or(or((!(_827 >= _829)), (!(_827 <= _830))), (!(_828 <= _830)))) {
    _841 = and((_664 >= -1.0f), and((_664 <= 1.0f), (_828 >= _829)));
    _848 = select(_841, _827, 0.0f);
    _849 = select(_841, _828, 0.0f);
    _850 = select(_841, _664, 0.0f);
    _851 = select(_841, 2e-05f, 0.0f);
    _852 = ((int)(uint)(_841));
  } else {
    _848 = 0.0f;
    _849 = 0.0f;
    _850 = 0.0f;
    _851 = 0.0f;
    _852 = 0;
  }
  _854 = _dynamicShadowProjRelativeTexScale[0][0].x;
  _855 = _dynamicShadowProjRelativeTexScale[0][1].x;
  _856 = _dynamicShadowProjRelativeTexScale[0][2].x;
  _858 = _dynamicShadowProjRelativeTexScale[0][0].y;
  _859 = _dynamicShadowProjRelativeTexScale[0][1].y;
  _860 = _dynamicShadowProjRelativeTexScale[0][2].y;
  _862 = _dynamicShadowProjRelativeTexScale[0][0].z;
  _863 = _dynamicShadowProjRelativeTexScale[0][1].z;
  _864 = _dynamicShadowProjRelativeTexScale[0][2].z;
  _866 = _dynamicShadowProjRelativeTexScale[0][0].w;
  _867 = _dynamicShadowProjRelativeTexScale[0][1].w;
  _868 = _dynamicShadowProjRelativeTexScale[0][2].w;
  _880 = mad(_864, _105, mad(_860, _104, (_856 * _103))) + _868;
  if (_801) {
    _891 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_799)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_799)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_799)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_791))));
  } else {
    _891 = _791;
  }
  _906 = (mad(_862, _105, mad(_858, _104, (_854 * _103))) + _866) + (((_635 * 1.9669534e-07f) * ((float)((uint)((uint)(((int)((uint)((uint)(_891)) * (uint)(48271))) & 16777215))))) - (_635 * 1.6500001f));
  _907 = (mad(_863, _105, mad(_859, _104, (_855 * _103))) + _867) + (((_636 * 1.9669534e-07f) * ((float)((uint)((uint)(((int)((uint)((uint)(_891)) * (uint)(-1964877855))) & 16777215))))) - (_636 * 1.6500001f));
  if (!or(or((!(_906 >= _829)), (!(_906 <= _830))), (!(_907 <= _830)))) {
    _918 = and((_880 >= -1.0f), and((_880 <= 1.0f), (_907 >= _829)));
    _927 = select(_918, _906, _848);
    _928 = select(_918, _907, _849);
    _929 = select(_918, _880, _850);
    _930 = select(_918, 5e-06f, _851);
    _931 = select(_918, 1, _852);
    _932 = select(_918, 1, _852);
    _933 = select(_918, 0, _852);
  } else {
    _927 = _848;
    _928 = _849;
    _929 = _850;
    _930 = _851;
    _931 = _852;
    _932 = _852;
    _933 = _852;
  }
  _934 = (_932 == 0);
  [branch]
  if (_934) {
    _937 = _shadowSizeAndInvSize.y;
    _938 = _shadowSizeAndInvSize.z;
    _939 = _shadowSizeAndInvSize.w;
    _940 = _103 + _107;
    _941 = _104 + _108;
    _942 = _105 + _110;
    _944 = _staticShadowPosition[1].x;
    _945 = _staticShadowPosition[1].y;
    _946 = _staticShadowPosition[1].z;
    _947 = _940 - _944;
    _948 = _941 - _945;
    _949 = _942 - _946;
    _951 = _shadowProjRelativeTexScale[1][0].x;
    _952 = _shadowProjRelativeTexScale[1][1].x;
    _953 = _shadowProjRelativeTexScale[1][2].x;
    _955 = _shadowProjRelativeTexScale[1][0].y;
    _956 = _shadowProjRelativeTexScale[1][1].y;
    _957 = _shadowProjRelativeTexScale[1][2].y;
    _959 = _shadowProjRelativeTexScale[1][0].z;
    _960 = _shadowProjRelativeTexScale[1][1].z;
    _961 = _shadowProjRelativeTexScale[1][2].z;
    _963 = _shadowProjRelativeTexScale[1][0].w;
    _964 = _shadowProjRelativeTexScale[1][1].w;
    _965 = _shadowProjRelativeTexScale[1][2].w;
    _977 = mad(_961, _949, mad(_957, _948, (_953 * _947))) + _965;
    if (_801) {
      _988 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_799)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_799)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_799)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_791))));
    } else {
      _988 = _791;
    }
    _989 = _938 * 2.0f;
    _990 = _939 * 2.0f;
    _997 = _938 * 2.3841858e-07f;
    _999 = _939 * 2.3841858e-07f;
    _1003 = (mad(_959, _949, mad(_955, _948, (_951 * _947))) + _963) + ((((float)((uint)((uint)(((int)((uint)((uint)(_988)) * (uint)(48271))) & 16777215)))) * _997) - _989);
    _1004 = (mad(_960, _949, mad(_956, _948, (_952 * _947))) + _964) + ((((float)((uint)((uint)(((int)((uint)((uint)(_988)) * (uint)(-1964877855))) & 16777215)))) * _999) - _990);
    _1005 = 2.0f / _937;
    _1006 = 1.0f - _1005;
    if (!or(or((!(_1003 >= _1005)), (!(_1003 <= _1006))), (!(_1004 <= _1006)))) {
      _1017 = and((_977 >= 0.0001f), and((_977 <= 1.0f), (_1004 >= _1005)));
      _1025 = select(_1017, _1003, _927);
      _1026 = select(_1017, _1004, _928);
      _1027 = select(_1017, _977, _929);
      _1028 = select(_1017, 0.0002f, _930);
      _1029 = select(_1017, 1, _931);
      _1030 = select(_1017, 1, _933);
    } else {
      _1025 = _927;
      _1026 = _928;
      _1027 = _929;
      _1028 = _930;
      _1029 = _931;
      _1030 = _933;
    }
    _1032 = _staticShadowPosition[0].x;
    _1033 = _staticShadowPosition[0].y;
    _1034 = _staticShadowPosition[0].z;
    _1035 = _940 - _1032;
    _1036 = _941 - _1033;
    _1037 = _942 - _1034;
    _1039 = _shadowProjRelativeTexScale[0][0].x;
    _1040 = _shadowProjRelativeTexScale[0][1].x;
    _1041 = _shadowProjRelativeTexScale[0][2].x;
    _1043 = _shadowProjRelativeTexScale[0][0].y;
    _1044 = _shadowProjRelativeTexScale[0][1].y;
    _1045 = _shadowProjRelativeTexScale[0][2].y;
    _1047 = _shadowProjRelativeTexScale[0][0].z;
    _1048 = _shadowProjRelativeTexScale[0][1].z;
    _1049 = _shadowProjRelativeTexScale[0][2].z;
    _1051 = _shadowProjRelativeTexScale[0][0].w;
    _1052 = _shadowProjRelativeTexScale[0][1].w;
    _1053 = _shadowProjRelativeTexScale[0][2].w;
    _1065 = mad(_1049, _1037, mad(_1045, _1036, (_1041 * _1035))) + _1053;
    if (_801) {
      _1076 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_799)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_799)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_799)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_791))));
    } else {
      _1076 = _791;
    }
    _1087 = (mad(_1047, _1037, mad(_1043, _1036, (_1039 * _1035))) + _1051) + ((((float)((uint)((uint)(((int)((uint)((uint)(_1076)) * (uint)(48271))) & 16777215)))) * _997) - _989);
    _1088 = (mad(_1048, _1037, mad(_1044, _1036, (_1040 * _1035))) + _1052) + ((((float)((uint)((uint)(((int)((uint)((uint)(_1076)) * (uint)(-1964877855))) & 16777215)))) * _999) - _990);
    if (!or(or((!(_1087 >= _1005)), (!(_1087 <= _1006))), (!(_1088 <= _1006)))) {
      _1099 = and((_1065 >= 0.0001f), and((_1065 <= 1.0f), (_1088 >= _1005)));
      _1107 = select(_1099, _1087, _1025);
      _1108 = select(_1099, _1088, _1026);
      _1109 = select(_1099, _1065, _1027);
      _1110 = select(_1099, 0.0002f, _1028);
      _1111 = select(_1099, 1, _1029);
      _1112 = select(_1099, 0, _1030);
    } else {
      _1107 = _1025;
      _1108 = _1026;
      _1109 = _1027;
      _1110 = _1028;
      _1111 = _1029;
      _1112 = _1030;
    }
  } else {
    _1107 = _927;
    _1108 = _928;
    _1109 = _929;
    _1110 = _930;
    _1111 = _931;
    _1112 = _933;
  }
  [branch]
  if (!(_1111 == 0)) {
    _1115 = _1109 - _1110;
    _1116 = (float)((uint)((uint)(_1112)));
    if (_934) {
      // [sem: expr_sat]
      _1131 = saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1107, _1108, _1116), _1115)).x));
    } else {
      // [sem: expr_sat]
      _1131 = saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1107, _1108, _1116), _1115)).x));
    }
  } else {
    _1131 = 1.0f;  // [sem: expr_sat]
  }
  _1133 = _terrainShadowProjRelativeTexScale[0].x;
  _1134 = _terrainShadowProjRelativeTexScale[1].x;
  _1135 = _terrainShadowProjRelativeTexScale[2].x;
  _1137 = _terrainShadowProjRelativeTexScale[0].y;
  _1138 = _terrainShadowProjRelativeTexScale[1].y;
  _1139 = _terrainShadowProjRelativeTexScale[2].y;
  _1141 = _terrainShadowProjRelativeTexScale[0].z;
  _1142 = _terrainShadowProjRelativeTexScale[1].z;
  _1143 = _terrainShadowProjRelativeTexScale[2].z;
  _1145 = _terrainShadowProjRelativeTexScale[0].w;
  _1146 = _terrainShadowProjRelativeTexScale[1].w;
  _1147 = _terrainShadowProjRelativeTexScale[2].w;
  _1151 = mad(_1141, _105, mad(_1137, _104, (_1133 * _103))) + _1145;
  _1155 = mad(_1142, _105, mad(_1138, _104, (_1134 * _103))) + _1146;
  _1159 = mad(_1143, _105, mad(_1139, _104, (_1135 * _103))) + _1147;
  if (saturate(_1151) == _1151) {
    if (and((_1159 >= 0.0001f), and((_1159 <= 1.0f), (saturate(_1155) == _1155)))) {
      _1174 = frac((_1151 * 1024.0f) + -0.5f);
      _1178 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_1151, _1155));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
      _1183 = _1159 + -0.005f;
      _1188 = select((_1178.w > _1183), 1.0f, 0.0f);
      _1190 = select((_1178.x > _1183), 1.0f, 0.0f);
      _1197 = ((select((_1178.z > _1183), 1.0f, 0.0f) - _1188) * _1174) + _1188;
      // [sem: expr_sat]
      _1203 = saturate((((((select((_1178.y > _1183), 1.0f, 0.0f) - _1190) * _1174) + _1190) - _1197) * frac((_1155 * 1024.0f) + -0.5f)) + _1197);
    } else {
      _1203 = 1.0f;  // [sem: expr_sat]
    }
  } else {
    _1203 = 1.0f;  // [sem: expr_sat]
  }
  _1206 = _sunDirection.y;
  _1207 = (_1206 > 0.0f);
  bool __branch_chain_1202;
  if (_1207) {
    __branch_chain_1202 = true;
  } else {
    _1210 = _moonDirection.y;
    if (_1206 > _1210) {
      __branch_chain_1202 = true;
    } else {
      __branch_chain_1202 = false;
    }
  }
  if (__branch_chain_1202) {
    _1213 = _sunDirection.x;
    _1214 = _sunDirection.z;
    _1219 = _1213;
    _1220 = _1206;
    _1221 = _1214;
  } else {
    _1216 = _moonDirection.x;
    _1217 = _moonDirection.z;
    _1219 = _1216;
    _1220 = _1210;
    _1221 = _1217;
  }
  bool __defer_1218_1226 = false;
  if (_1207) {
    __defer_1218_1226 = true;
  } else {
    _1224 = _moonDirection.y;
    if (_1206 > _1224) {
      __defer_1218_1226 = true;
    } else {
      _1260 = _precomputedAmbient7.w;
      _1262 = _underwaterLightExtinction;
      if (!(_1262 == 0.0f)) {
        _1266 = _atmosphereSeaBaseline;
        _1267 = _underwaterExtinctionStartDepth;
        _1270 = _underwaterExtinctionEndDepth;
        _1275 = saturate(((_109 - _1267) + _1266) / (_1270 - _1267));  // [sem: expr_sat]
      } else {
        _1275 = 0.0f;  // [sem: expr_sat]
      }
      _1277 = _underwatertExtinctionScale.x;
      _1282 = _exposure0.x;
      _1284 = _inverseExposureBoostMax;
      _1290 = _moonDirection.x;
      _1291 = _moonDirection.z;
      _1292 = _sunDirection.x;
      _1293 = _sunDirection.z;
      _1299 = ((exp2(((-0.0f - ((_1262 * _1275) * _1277)) / min(_1284, max(1.0f, _1282))) * 1.442695f) * _1260) * (0.5f - (dot(float3(_1292, _1206, _1293), float3(_1290, _1224, _1291)) * 0.5f)));
    }
  }
  if (__defer_1218_1226) {
    _1228 = _precomputedAmbient7.y;
    _1230 = _underwaterLightExtinction;
    if (!(_1230 == 0.0f)) {
      _1234 = _atmosphereSeaBaseline;
      _1235 = _underwaterExtinctionStartDepth;
      _1238 = _underwaterExtinctionEndDepth;
      _1243 = saturate(((_109 - _1235) + _1234) / (_1238 - _1235));  // [sem: expr_sat]
    } else {
      _1243 = 0.0f;  // [sem: expr_sat]
    }
    _1245 = _underwatertExtinctionScale.x;
    _1250 = _exposure0.x;
    _1252 = _inverseExposureBoostMax;
    _1299 = (exp2(((-0.0f - ((_1230 * _1243) * _1245)) / min(_1252, max(1.0f, _1250))) * 1.442695f) * _1228);
  }
  _1301 = _earthRadius;
  _1302 = _1301 + _112;
  _1308 = sqrt(((_113 * _113) + (_111 * _111)) + (_1302 * _1302));
  _1313 = dot(float3((_111 / _1308), (_1302 / _1308), (_113 / _1308)), float3(_1219, _1220, _1221));
  _1315 = _atmosphereThickness;
  _1319 = min(max(((_1308 - _1301) / _1315), 16.0f), (_1315 + -16.0f));
  _1327 = max(_1319, 0.0f);
  _1334 = (-0.0f - sqrt((_1327 + (_1301 * 2.0f)) * _1327)) / (_1327 + _1301);
  if (_1313 > _1334) {
    _1357 = ((exp2(log2(saturate((_1313 - _1334) / (1.0f - _1334))) * 0.2f) * 0.4921875f) + 0.50390625f);
  } else {
    _1357 = ((exp2(log2(saturate((_1334 - _1313) / (_1334 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
  }
  // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
  _1362 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_1319 + -16.0f) / (_1315 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _1357), 0.0f);
  _1366 = _rayleighScatteringColor;
  _1379 = _mieAerosolDensity;
  _1380 = _mieAerosolAbsorption;
  _1384 = ((_1362.y * 2e-05f) * _1379) * (_1380 + 1.0f);
  _1386 = _ozoneRatio;
  _1402 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_1366)) >> 16) & 255)))) * 1.9607843e-07f) + (_1386 * 2.0556001e-06f)) * _1362.x) + _1384) * -1.442695f);
  _1403 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_1366)) >> 8) & 255)))) * 1.9607843e-07f) + (_1386 * 4.9788005e-06f)) * _1362.x) + _1384) * -1.442695f);
  _1404 = exp2(((((_1386 * 2.1360002e-07f) + (((float)((uint)((uint)(_1366 & 255)))) * 1.9607843e-07f)) * _1362.x) + _1384) * -1.442695f);
  _1423 = sqrt((_103 * _103) + (_105 * _105));
  _1425 = _cloudAltitude;
  _1430 = _1425 - (max(((_1423 * _1423) + -400000.0f), 0.0f) * 1e-06f);
  _1438 = _cloudThickness;
  _1442 = (_1438 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_1220 > 0.0f))) - (int)((int)(uint)((int)(_1220 < 0.0f)))))) * 0.5f))) + _1430;
  if (_112 < _1430) {
    _1445 = dot(float3(0.0f, 1.0f, 0.0f), float3(_1219, _1220, _1221));
    _1451 = select((abs(_1445) < 1e-08f), 1e+08f, ((_1442 - dot(float3(0.0f, 1.0f, 0.0f), float3(_111, _112, _113))) / _1445));
    _1457 = ((_1451 * _1219) + _111);
    _1458 = _1442;
    _1459 = ((_1451 * _1221) + _113);
  } else {
    _1457 = _111;
    _1458 = _112;
    _1459 = _113;
  }
  _1472 = _cloudScatteringCoefficient;
  _1473 = _distanceScale;
  _1481 = saturate(abs(_1220) * 4.0f);  // [sem: expr_sat]
  _1483 = (_1481 * _1481) * exp2(((_1473 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3((((_1457 - _107) * 5e-05f) + 0.5f), ((_1458 - _1425) / _1438), (((_1459 - _110) * 5e-05f) + 0.5f)), 0.0f)).x)) * (_1472 / _1473));
  _1490 = ((1.0f - _1483) * saturate(((_112 - _1425) - _1438) * 0.1f)) + _1483;
  _1492 = _cubemapViewPosRelative.w;
  _1494 = _1492 * (_1299 * min(_1131, _1203));
  _1496 = (_1494 * (((_1403 * 0.33951f) + (_1402 * 0.61312f)) + (_1404 * 0.04737f))) * _1490;
  _1498 = (_1494 * (((_1403 * 0.91636f) + (_1402 * 0.0702f)) + (_1404 * 0.01345f))) * _1490;
  _1500 = (_1494 * (((_1403 * 0.10958f) + (_1402 * 0.02062f)) + (_1404 * 0.8698f))) * _1490;
  _1502 = 0;
  while(true) {
    _1504 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1502) + (int)(20)))];
    _1505 = _1504.x;
    _1506 = _1504.y;
    _1507 = _1504.z;
    _1508 = _1504.w;
    _1522 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
    _1523 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
    _1524 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
    _1532 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1502) + (int)(36)))];
    _1533 = _1532.x;
    _1534 = _1532.y;
    _1535 = _1532.z;
    _1542 = (int)(floor(((_1522 + _103) * _1508) + _1533));
    _1543 = (int)(floor(((_1523 + _104) * _1508) + _1534));
    _1544 = (int)(floor(((_1524 + _105) * _1508) + _1535));
    if (!and(and(and(((int)_1542 >= (int)((int)(_1505 + -63.0f))), ((int)_1542 < (int)((int)(_1505 + 63.0f)))), and(((int)_1543 >= (int)((int)(_1506 + -31.0f))), ((int)_1543 < (int)((int)(_1506 + 31.0f))))), and(((int)_1544 >= (int)((int)(_1507 + -63.0f))), ((int)_1544 < (int)((int)(_1507 + 63.0f)))))) {
      _1557 = (int)(_1502) + (int)(1);
      if ((uint)_1557 < (uint)8) {
        _1502 = _1557;
        continue;
      } else {
        _1560 = -10000;
      }
    } else {
      _1560 = _1502;
    }
    break;
    break;
  }
  if ((uint)_1560 < (uint)3) {
    _1564 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.x;
    _1565 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.y;
    _1566 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.z;
    _1571 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x;
    _1572 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y;
    _1573 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z;
    _1574 = (_1564 * _103) + _1571;
    _1575 = (_1565 * _104) + _1572;
    _1576 = (_1566 * _105) + _1573;
    _1580 = 1.0f / ((float)((uint)((uint)(1) << (_1560 & 31))));
    _1581 = _1574 * _1580;
    _1582 = _1575 * _1580;
    _1584 = frac(_1576 * _1580);
    _1593 = ((((float)((uint)((uint)((uint)(_1560)) * (uint)(66)))) + 1.0f) + ((select((_1584 < 0.0f), 1.0f, 0.0f) + _1584) * 64.0f)) * 0.003787879f;
    // [sem: _3__36__0__1__g_indirectCacheVoxels_sampleLod]
    _1596 = __3__36__0__1__g_indirectCacheVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1581, _1582, _1593), 0.0f);
    // [sem: _3__36__0__1__g_indirectCacheChromaVoxels_sampleLod]
    _1602 = __3__36__0__1__g_indirectCacheChromaVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1581, _1582, _1593), 0.0f);
    _1618 = (max(0.0f, ((sqrt(((_1596.y * _1596.y) + (_1596.z * _1596.z)) + (_1596.w * _1596.w)) * 1.0233277f) + (_1596.x * 0.88622755f))) * 1.3333309f) - (_1602.y * 0.5f);
    _1621 = _1618 - (_1602.x * 0.5f);
    _1623 = max(0.0f, (_1621 + _1602.x));
    _1624 = max(0.0f, (_1618 + _1602.y));
    _1625 = max(0.0f, _1621);
    [branch]
    if (and((_1602.z == 0.0f), and(and((_1623 == 0.0f), (_1624 == 0.0f)), (_1625 == 0.0f)))) {
      _1635 = min((int)(3), (int)(((int)(_1560) + (int)(1))));
      if ((uint)_1635 < (uint)8) {
        _1639 = _1635;
        while(true) {
          _1641 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_1639)) + (uint)(20)))];
          _1642 = _1641.x;
          _1643 = _1641.y;
          _1644 = _1641.z;
          _1645 = _1641.w;
          _1659 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
          _1660 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
          _1661 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
          _1669 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_1639)) + (uint)(36)))];
          _1670 = _1669.x;
          _1671 = _1669.y;
          _1672 = _1669.z;
          _1679 = (int)(floor(((_1659 + _103) * _1645) + _1670));
          _1680 = (int)(floor(((_1660 + _104) * _1645) + _1671));
          _1681 = (int)(floor(((_1661 + _105) * _1645) + _1672));
          if (!and(and(and(((int)_1679 >= (int)((int)(_1642 + -63.0f))), ((int)_1679 < (int)((int)(_1642 + 63.0f)))), and(((int)_1680 >= (int)((int)(_1643 + -31.0f))), ((int)_1680 < (int)((int)(_1643 + 31.0f))))), and(((int)_1681 >= (int)((int)(_1644 + -63.0f))), ((int)_1681 < (int)((int)(_1644 + 63.0f)))))) {
            _1694 = (int)(_1639) + (int)(1);
            if ((uint)_1694 < (uint)8) {
              _1639 = _1694;
              continue;
            } else {
              _1697 = -10000;
            }
          } else {
            _1697 = _1639;
          }
          _1699 = _1697;
          break;
        }
      } else {
        _1699 = -10000;
      }
      if ((uint)_1699 < (uint)4) {
        _1705 = 1.0f / ((float)((uint)((uint)(1) << (_1699 & 31))));
        _1706 = _1705 * _1574;
        _1707 = _1705 * _1575;
        _1709 = frac(_1705 * _1576);
        _1718 = ((((float)((uint)((uint)((uint)(_1699)) * (uint)(66)))) + 1.0f) + ((select((_1709 < 0.0f), 1.0f, 0.0f) + _1709) * 64.0f)) * 0.003787879f;
        // [sem: _3__36__0__1__g_indirectCacheVoxels_sampleLod]
        _1719 = __3__36__0__1__g_indirectCacheVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1706, _1707, _1718), 0.0f);
        // [sem: _3__36__0__1__g_indirectCacheChromaVoxels_sampleLod]
        _1724 = __3__36__0__1__g_indirectCacheChromaVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1706, _1707, _1718), 0.0f);
        _1740 = (max(0.0f, ((sqrt(((_1719.y * _1719.y) + (_1719.z * _1719.z)) + (_1719.w * _1719.w)) * 1.0233277f) + (_1719.x * 0.88622755f))) * 1.3333309f) - (_1724.y * 0.5f);
        _1743 = _1740 - (_1724.x * 0.5f);
        _1745 = max(0.0f, (_1743 + _1724.x));
        _1746 = max(0.0f, (_1740 + _1724.y));
        _1747 = max(0.0f, _1743);
        if (and((_1724.z == 0.0f), and(and((_1745 == 0.0f), (_1746 == 0.0f)), (_1747 == 0.0f)))) {
          _1757 = 3;
          while(true) {
            _1759 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1757) + (int)(20)))];
            _1760 = _1759.x;
            _1761 = _1759.y;
            _1762 = _1759.z;
            _1763 = _1759.w;
            _1777 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
            _1778 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
            _1779 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
            _1787 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1757) + (int)(36)))];
            _1788 = _1787.x;
            _1789 = _1787.y;
            _1790 = _1787.z;
            _1797 = (int)(floor(((_1777 + _103) * _1763) + _1788));
            _1798 = (int)(floor(((_1778 + _104) * _1763) + _1789));
            _1799 = (int)(floor(((_1779 + _105) * _1763) + _1790));
            if (!and(and(and(((int)_1797 >= (int)((int)(_1760 + -63.0f))), ((int)_1797 < (int)((int)(_1760 + 63.0f)))), and(((int)_1798 >= (int)((int)(_1761 + -31.0f))), ((int)_1798 < (int)((int)(_1761 + 31.0f))))), and(((int)_1799 >= (int)((int)(_1762 + -63.0f))), ((int)_1799 < (int)((int)(_1762 + 63.0f)))))) {
              _1812 = (int)(_1757) + (int)(1);
              if ((uint)_1812 < (uint)8) {
                _1757 = _1812;
                continue;
              } else {
                _1815 = -10000;
              }
            } else {
              _1815 = _1757;
            }
            break;
            break;
          }
          _1819 = 1.0f / ((float)((uint)((uint)(1) << (_1815 & 31))));
          _1820 = _1819 * _1574;
          _1821 = _1819 * _1575;
          _1823 = frac(_1819 * _1576);
          _1832 = ((((float)((uint)((uint)((uint)(_1815)) * (uint)(66)))) + 1.0f) + ((select((_1823 < 0.0f), 1.0f, 0.0f) + _1823) * 64.0f)) * 0.003787879f;
          // [sem: _3__36__0__1__g_indirectCacheVoxels_sampleLod]
          _1833 = __3__36__0__1__g_indirectCacheVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1820, _1821, _1832), 0.0f);
          // [sem: _3__36__0__1__g_indirectCacheChromaVoxels_sampleLod]
          _1838 = __3__36__0__1__g_indirectCacheChromaVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1820, _1821, _1832), 0.0f);
          _1854 = (max(0.0f, ((sqrt(((_1833.y * _1833.y) + (_1833.z * _1833.z)) + (_1833.w * _1833.w)) * 1.0233277f) + (_1833.x * 0.88622755f))) * 1.3333309f) - (_1838.y * 0.5f);
          _1857 = _1854 - (_1838.x * 0.5f);
          _1863 = max(0.0f, (_1857 + _1838.x));
          _1864 = max(0.0f, (_1854 + _1838.y));
          _1865 = max(0.0f, _1857);
          _1866 = _1838.z;
        } else {
          _1863 = _1745;
          _1864 = _1746;
          _1865 = _1747;
          _1866 = _1724.z;
        }
      } else {
        _1863 = _1623;
        _1864 = _1624;
        _1865 = _1625;
        _1866 = _1602.z;
      }
    } else {
      _1863 = _1623;
      _1864 = _1624;
      _1865 = _1625;
      _1866 = _1602.z;
    }
    _1867 = max(0.01f, _1866);
    _1878 = ((_1863 / _1867) * 3.1415927f);
    _1879 = ((_1864 / _1867) * 3.1415927f);
    _1880 = ((_1865 / _1867) * 3.1415927f);
    _1881 = saturate((_354 + -64.0f) * 0.0078125f);  // [sem: expr_sat]
  } else {
    _1878 = 0.0f;
    _1879 = 0.0f;
    _1880 = 0.0f;
    _1881 = 1.0f;  // [sem: expr_sat]
  }
  _1883 = _precomputedAmbient0.x;
  _1884 = _precomputedAmbient0.y;
  _1885 = _precomputedAmbient0.z;
  _1886 = _precomputedAmbient0.w;
  _1888 = _precomputedAmbient1.x;
  _1889 = _precomputedAmbient1.y;
  _1890 = _precomputedAmbient1.z;
  _1891 = _precomputedAmbient1.w;
  _1893 = _precomputedAmbient2.x;
  _1894 = _precomputedAmbient2.y;
  _1895 = _precomputedAmbient2.z;
  _1896 = _precomputedAmbient2.w;
  _1898 = _precomputedAmbient3.x;
  _1899 = _precomputedAmbient3.y;
  _1900 = _precomputedAmbient3.z;
  _1901 = _precomputedAmbient3.w;
  _1903 = _precomputedAmbient4.x;
  _1904 = _precomputedAmbient4.y;
  _1905 = _precomputedAmbient4.z;
  _1906 = _precomputedAmbient4.w;
  _1908 = _precomputedAmbient5.x;
  _1909 = _precomputedAmbient5.y;
  _1910 = _precomputedAmbient5.z;
  _1911 = _precomputedAmbient5.w;
  _1913 = _precomputedAmbient6.x;
  _1914 = _precomputedAmbient6.y;
  _1915 = _precomputedAmbient6.z;
  _1919 = _232 * -1.0233277f;
  _1920 = _233 * 1.0233277f;
  _1921 = _231 * -1.0233277f;
  _1923 = (_231 * 0.8580852f) * _232;
  _1924 = _233 * -0.8580852f;
  _1925 = _1924 * _232;
  _1928 = ((_233 * _233) * 0.74312484f) + -0.24770829f;
  _1929 = _1924 * _231;
  _1930 = ((_231 * _231) - (_232 * _232)) * 0.4290426f;
  _1958 = _103 - (_506 + (_239 * (_566 - _506)));
  _1959 = _104 - (_507 + (_239 * (_567 - _507)));
  _1960 = _105 - (_508 + (_239 * (_568 - _508)));
  _1966 = sqrt(((_1959 * _1959) + (_1958 * _1958)) + (_1960 * _1960));
  if (_262 > 5000.0f) {
    _1984 = (((saturate(max((_262 + -5000.0f), 0.0f) * 0.001f) * 10.0f) * exp2(log2(frac(sin(dot(float2(_63, _65), float2(127.1f, 311.7f))) * 437.545f)) * 0.45454544f)) + _1966);
  } else {
    _1984 = _1966;
  }
  if (_238) {
    _1995 = ((saturate(_1984 * 10.0f) * ((_234 - _1984) + ((_1984 - _234) * ((float)((bool)(_139)))))) + _1984);
  } else {
    _1995 = _1984;
  }
  _1996 = _1995 * 2.0f;
  _2006 = -0.0f - max(1e-05f, ((_1996 * _615) / _1995));
  _2007 = -0.0f - max(1e-05f, ((_1996 * _616) / _1995));
  _2008 = -0.0f - max(1e-05f, ((_1996 * _617) / _1995));
  _2009 = _1995 * 1.442695f;
  _2023 = max(1e-05f, _1995) * -1.442695f;
  _2027 = exp2(_2023 * _615);
  _2028 = exp2(_2023 * _616);
  _2029 = exp2(_2023 * _617);
  _2039 = _1219 + _264;
  _2040 = _1220 + _265;
  _2041 = _1221 + _266;
  _2043 = rsqrt(dot(float3(_2039, _2040, _2041), float3(_2039, _2040, _2041)));  // [sem: invLength]
  _2044 = _2043 * _2039;
  _2045 = _2043 * _2040;
  _2046 = _2043 * _2041;
  _2047 = dot(float3(_231, _232, _233), float3(_1219, _1220, _1221));
  _2048 = dot(float3(_231, _232, _233), float3(_2044, _2045, _2046));
  _2050 = dot(float3(_364, _365, _366), float3(_1219, _1220, _1221));
  _2052 = (_2050 * _2050) + 1.0f;
  _2053 = _2050 * 0.5f;
  _2066 = max(((_2052 / exp2(log2(1.0625f - _2053) * 1.5f)) * 0.054257367f), ((_2052 / exp2(log2(_2053 + 1.0625f) * 1.5f)) * 0.054257367f));
  _2069 = saturate(1.0f - saturate(dot(float3(_264, _265, _266), float3(_2044, _2045, _2046))));  // [sem: expr_sat]
  _2070 = _2069 * _2069;
  _2072 = (_2070 * _2070) * _2069;
  _2080 = (((dot(float3(_264, _265, _266), float3(_1219, _1220, _1221)) * 0.5f) + 0.5f) * _1995) + _1995;
  _2090 = -0.0f - max(1e-05f, ((_2080 * _615) / _1995));
  _2091 = -0.0f - max(1e-05f, ((_2080 * _616) / _1995));
  _2092 = -0.0f - max(1e-05f, ((_2080 * _617) / _1995));
  _2118 = (_267 * 0.9996f) + 0.0004f;
  _2127 = 1.0f - ((_2048 * _2048) * 0.9999998f);
  _2140 = -0.0f - min(0.0f, (-0.0f - ((((_630 * 0.2572201f) * (((max(0.0f, ((dot(float4(_1923, _1925, _1928, _1929), float4(_1888, _1889, _1890, _1891)) + dot(float4(0.88622755f, _1919, _1920, _1921), float4(_1883, _1884, _1885, _1886))) + (_1913 * _1930))) - _1878) * _1881) + _1878)) * ((exp2(_2009 * _2006) + -1.0f) / _2006)) + (((_1496 * _630) * _2066) * ((exp2(_2009 * _2090) + -1.0f) / _2090)))));
  _2141 = -0.0f - min(0.0f, (-0.0f - ((((_631 * 0.2572201f) * (((max(0.0f, ((dot(float4(0.88622755f, _1919, _1920, _1921), float4(_1893, _1894, _1895, _1896)) + (_1914 * _1930)) + dot(float4(_1923, _1925, _1928, _1929), float4(_1898, _1899, _1900, _1901)))) - _1879) * _1881) + _1879)) * ((exp2(_2009 * _2007) + -1.0f) / _2007)) + (((_1498 * _631) * _2066) * ((exp2(_2009 * _2091) + -1.0f) / _2091)))));
  _2142 = -0.0f - min(0.0f, (-0.0f - ((((_632 * 0.2572201f) * (((max(0.0f, ((dot(float4(0.88622755f, _1919, _1920, _1921), float4(_1903, _1904, _1905, _1906)) + (_1915 * _1930)) + dot(float4(_1923, _1925, _1928, _1929), float4(_1908, _1909, _1910, _1911)))) - _1880) * _1881) + _1880)) * ((exp2(_2009 * _2008) + -1.0f) / _2008)) + (((_1500 * _632) * _2066) * ((exp2(_2009 * _2092) + -1.0f) / _2092)))));
  _2144 = -0.0f - (saturate(_2047) * max((((0.5f / ((((_2047 * 0.9996f) + 0.0004f) * _267) + (_2047 * _2118))) * (lerp(_2072, 1.0f, 0.04f))) * (5.0929575e-08f / (_2127 * _2127))), 0.0f));
  _2148 = min(0.0f, (_1496 * _2144));
  _2149 = min(0.0f, (_1498 * _2144));
  _2150 = min(0.0f, (_1500 * _2144));
  _2151 = -0.0f - _2148;
  _2152 = -0.0f - _2149;
  _2153 = -0.0f - _2150;
  if (_253) {
    _2155 = (_232 < 0.0f);
    _2159 = select(_2155, (-0.0f - _231), _231);
    _2160 = select(_2155, (-0.0f - _232), _232);
    _2161 = select(_2155, (-0.0f - _233), _233);
    _2162 = (_155 < 0.0f);
    _2166 = select(_2162, (-0.0f - _154), _154);
    _2167 = select(_2162, (-0.0f - _155), _155);
    _2168 = select(_2162, (-0.0f - _156), _156);
    _2169 = -0.0f - _1219;
    _2170 = -0.0f - _1220;
    _2171 = -0.0f - _1221;
    _2172 = dot(float3(_2169, _2170, _2171), float3(_2159, _2160, _2161));
    _2176 = 1.0f - ((1.0f - (_2172 * _2172)) * 0.5627814f);
    _2177 = (_2176 >= 0.0f);
    _2178 = _1219 * -0.7501876f;
    _2179 = _1220 * -0.7501876f;
    _2180 = _1221 * -0.7501876f;
    _2183 = (_2172 * 0.7501876f) + sqrt(_2176);
    _2190 = select(_2177, (_2178 - (_2183 * _2159)), 0.0f);
    _2191 = select(_2177, (_2179 - (_2183 * _2160)), 0.0f);
    _2192 = select(_2177, (_2180 - (_2183 * _2161)), 0.0f);
    _2195 = dot(float3(_2169, _2170, _2171), float3(_2166, _2167, _2168));
    _2199 = 1.0f - ((1.0f - (_2195 * _2195)) * 0.5627814f);
    _2200 = (_2199 >= 0.0f);
    _2203 = (_2195 * 0.7501876f) + sqrt(_2199);
    _2210 = select(_2200, (_2178 - (_2203 * _2166)), 0.0f);
    _2211 = select(_2200, (_2179 - (_2203 * _2167)), 0.0f);
    _2212 = select(_2200, (_2180 - (_2203 * _2168)), 0.0f);
    _2215 = -0.0f - rsqrt(dot(float3(_2190, _2191, _2192), float3(_2190, _2191, _2192)));
    _2216 = _2190 * _2215;
    _2217 = _2191 * _2215;
    _2218 = _2192 * _2215;
    _2219 = -0.0f - rsqrt(dot(float3(_2210, _2211, _2212), float3(_2210, _2211, _2212)));
    _2220 = _2210 * _2219;
    _2221 = _2211 * _2219;
    _2222 = _2212 * _2219;
    _2225 = (_2221 * _1221) - (_2222 * _1220);
    _2228 = (_2222 * _1219) - (_2220 * _1221);
    _2231 = (_2220 * _1220) - (_2221 * _1219);
    _2234 = min(max(dot(float3(_2220, _2221, _2222), float3(_1219, _1220, _1221)), -0.999f), 1.0f);
    _2244 = dot(float3(_2225, _2228, _2231), float3(_2216, _2217, _2218));
    _2248 = _2234 + 1.0f;
    _2254 = ((((_2225 * _2244) / _2248) + (_2234 * _2216)) - (_2231 * _2217)) + (_2228 * _2218);
    _2257 = ((((_2228 * _2244) / _2248) + (_2234 * _2217)) - (_2225 * _2218)) + (_2231 * _2216);
    _2260 = (((_2234 * _2218) - (_2228 * _2216)) + (_2225 * _2217)) + ((_2231 * _2244) / _2248);
    _2262 = rsqrt(dot(float3(_2254, _2257, _2260), float3(_2254, _2257, _2260)));  // [sem: invLength]
    _2267 = saturate(dot(float3(_364, _365, _366), float3((_2254 * _2262), (_2257 * _2262), (_2260 * _2262))));  // [sem: expr_sat]
    _2270 = saturate((_1220 + -0.02f) * 7.692307f);  // [sem: expr_sat]
    _2277 = saturate((_2267 + -0.992f) * 133.33347f);  // [sem: expr_sat]
    _2282 = saturate((_2267 + -0.9f) * 10.869564f);  // [sem: expr_sat]
    _2287 = saturate((_2267 + -0.82f) * 6.249999f);  // [sem: expr_sat]
    _2301 = ((_2270 * _2270) * (3.0f - (_2270 * 2.0f))) * (((((_2282 * _2282) * 0.012f) * (3.0f - (_2282 * 2.0f))) + (((_2277 * _2277) * 0.075f) * (3.0f - (_2277 * 2.0f)))) + (((_2287 * _2287) * 0.025f) * (3.0f - (_2287 * 2.0f))));
    _2306 = (_2301 * _1496);
    _2307 = (_2301 * _1498);
    _2308 = (_2301 * _1500);
  } else {
    _2306 = 0.0f;
    _2307 = 0.0f;
    _2308 = 0.0f;
  }
  _2309 = QuadReadLaneAt(_2151, 0);
  _2310 = QuadReadLaneAt(_2152, 0);
  _2311 = QuadReadLaneAt(_2153, 0);
  _2312 = QuadReadLaneAt(_2151, 1);
  _2313 = QuadReadLaneAt(_2152, 1);
  _2314 = QuadReadLaneAt(_2153, 1);
  _2318 = QuadReadLaneAt(_2151, 2);
  _2319 = QuadReadLaneAt(_2152, 2);
  _2320 = QuadReadLaneAt(_2153, 2);
  _2324 = QuadReadLaneAt(_2151, 3);
  _2325 = QuadReadLaneAt(_2152, 3);
  _2326 = QuadReadLaneAt(_2153, 3);
  _2336 = _bufferSizeAndInvSize.z;
  _2337 = _bufferSizeAndInvSize.w;
  _2339 = _glareSourceSpecularSize.x;
  _2340 = _glareSourceSpecularSize.y;
  _2343 = ((float)((uint)((uint)(_2339)))) * _2336;
  _2345 = ((float)((uint)((uint)(_2340)))) * _2337;
  _2349 = (int)(floor(_2343 * (_669 + 1.0f)));
  _2350 = (int)(floor(_2345 * (_667 + 1.0f)));
  if ((((int)(_58) | (int)(_57)) & 1) == 0) {
    [branch]
    if (and((_2350 != ((int)(floor(_2345 * (_667 + -1.0f))))), (_2349 != ((int)(floor(_2343 * (_669 + -1.0f))))))) {
      _2373 = log2(((((_2312 + _2309) + _2318) + _2324) * 0.25f) + 1.0f) * 0.30103f;
      _2374 = log2(((((_2313 + _2310) + _2319) + _2325) * 0.25f) + 1.0f) * 0.30103f;
      _2375 = log2(((((_2314 + _2311) + _2320) + _2326) * 0.25f) + 1.0f) * 0.30103f;
      __3__38__0__1__g_glareSourceSpecularUAV[int2(_2349, _2350)] = float3((_2373 * _2373), (_2374 * _2374), (_2375 * _2375));
    }
  }
  _2381 = _2148 * -20.0f;
  _2382 = _2149 * -20.0f;
  _2383 = _2150 * -20.0f;
  _2384 = select(_237, _2381, _2151);
  _2385 = select(_237, _2382, _2152);
  _2386 = select(_237, _2383, _2153);
  if (_237) {
    _2389 = _tiledRadianceCacheParams.x;
    _2392 = _bufferSizeAndInvSize.x;
    _2393 = _bufferSizeAndInvSize.y;
    _2399 = _viewPos.x;
    _2400 = _viewPos.y;
    _2401 = _viewPos.z;
    _2402 = _111 - _2399;
    _2403 = _112 - _2400;
    _2404 = _113 - _2401;
    _2407 = asint(__3__37__0__0__g_structureCounterBuffer.Load(4));
    _2414 = _exposure2.x;
    _2416 = ((int)((uint)(_2389))) & 31;
    // [sem: _3__36__0__0__g_manyLightsHitData_load]
    _2420 = __3__36__0__0__g_manyLightsHitData.Load(int3(((int)((int)(_2392 * TEXCOORD.x)) >> _2416), ((int)((int)(_2393 * TEXCOORD.y)) >> _2416), 0));
    _2427 = select((((int)(_2420.x) | (int)(_2420.y)) != 0), (((uint)((uint)(_2420.x)) >> 16) & 32767), 32767);
    if (and((_2427 != 32767), ((uint)_2427 < (uint)_2407))) {
      _2437 = __3__37__0__0__g_manyLightsDataBuffer[_2427]._position.x;
      _2438 = __3__37__0__0__g_manyLightsDataBuffer[_2427]._position.y;
      _2439 = __3__37__0__0__g_manyLightsDataBuffer[_2427]._position.z;
      _2441 = __3__37__0__0__g_manyLightsDataBuffer[_2427]._color.x;
      _2442 = __3__37__0__0__g_manyLightsDataBuffer[_2427]._color.y;
      _2443 = __3__37__0__0__g_manyLightsDataBuffer[_2427]._color.z;
      _2444 = __3__37__0__0__g_manyLightsDataBuffer[_2427]._color.w;
      _2446 = __3__37__0__0__g_manyLightsDataBuffer[_2427]._up.x;
      _2447 = __3__37__0__0__g_manyLightsDataBuffer[_2427]._up.y;
      _2449 = __3__37__0__0__g_manyLightsDataBuffer[_2427]._look.x;
      _2450 = __3__37__0__0__g_manyLightsDataBuffer[_2427]._look.y;
      _2451 = _2437 - _2402;
      _2452 = _2438 - _2403;
      _2453 = _2439 - _2404;
      _2459 = sqrt(((_2451 * _2451) + (_2452 * _2452)) + (_2453 * _2453));
      _2460 = 1.0f / _2459;
      _2461 = _2460 * _2451;
      _2462 = _2460 * _2452;
      _2463 = _2460 * _2453;
      _2464 = (_2444 > 99999.0f);
      if (!_2464) {
        _2468 = _cavityParams.w;
        _2483 = min(min(512.0f, ((_2468 * 192.0f) + 128.0f)), ((((min(0.6f, ((_2468 * 0.2f) + 0.2f)) * 0.25f) / max(1e-06f, (_2414 * 8.0f))) * dot(float3(_2441, _2442, _2443), float3(0.212671f, 0.71516f, 0.072169f))) + 8.0f));
      } else {
        _2483 = _2444;
      }
      _2484 = abs(_2444);
      _2485 = _2459 * _2459;
      _2490 = select((_2484 > 99999.0f), 1.0f, (1.0f / max((_2484 * _2484), _2485)));
      _2494 = _2461 - _264;
      _2495 = _2462 - _265;
      _2496 = _2463 - _266;
      _2498 = rsqrt(dot(float3(_2494, _2495, _2496), float3(_2494, _2495, _2496)));  // [sem: invLength]
      _2499 = _2498 * _2494;
      _2500 = _2498 * _2495;
      _2501 = _2498 * _2496;
      _2502 = dot(float3(_154, _155, _156), float3(_2461, _2462, _2463));
      _2504 = saturate(dot(float3(_154, _155, _156), float3(_364, _365, _366)));  // [sem: expr_sat]
      _2506 = saturate(dot(float3(_154, _155, _156), float3(_2499, _2500, _2501)));  // [sem: expr_sat]
      if (!(_2502 <= 0.0f)) {
        _2511 = saturate(1.0f - dot(float3(_364, _365, _366), float3(_2499, _2500, _2501)));  // [sem: expr_sat]
        _2512 = _2511 * _2511;
        _2514 = (_2512 * _2512) * _2511;
        _2529 = 1.0f - ((_2506 * _2506) * 0.99f);
        _2537 = (max((((0.003183099f / (_2529 * _2529)) * (0.5f / ((((_2504 * 0.99f) + 0.010000001f) * _2502) + (_2504 * ((_2502 * 0.99f) + 0.010000001f))))) * (lerp(_2514, 1.0f, 0.04f))), 0.0f) * saturate(_2502));
      } else {
        _2537 = 0.0f;
      }
      bool __defer_2536_2546 = false;
      if ((_2464) || (and((_2459 < _2483), (dot(float3(((_2490 * _2441) * _2537), ((_2490 * _2442) * _2537), ((_2490 * _2443) * _2537)), float3(0.212671f, 0.71516f, 0.072169f)) > (_2414 * ((saturate(dot(float3(_2399, _2400, _2401), float3(_2402, _2403, _2404)) * 0.03125f) * 0.99f) + 0.01f)))))) {
        __defer_2536_2546 = true;
      } else {
        _2675 = _2384;
        _2676 = _2385;
        _2677 = _2386;
      }
      if (__defer_2536_2546) {
        _2555 = select(_2464, 1.0f, saturate(select(_2464, 1.0f, (1.0f / max((_2444 * _2444), _2485))))) * ((float)((bool)((((float)((uint)((uint)(_2420.x & 65535)))) * 0.01560998f) >= 1000.0f)));
        _2556 = _2555 * _2441;
        _2557 = _2555 * _2442;
        _2558 = _2555 * _2443;
        _2563 = f16tof32(((uint)(_2446 & 65535)));
        _2564 = f16tof32(((uint)((uint)((uint)(_2446)) >> 16)));
        _2565 = f16tof32(((uint)(_2447 & 65535)));
        _2566 = f16tof32(((uint)((uint)((uint)(_2447)) >> 16)));
        _2568 = rsqrt(dot(float3(_2563, _2564, _2565), float3(_2563, _2564, _2565)));  // [sem: invLength]
        _2572 = f16tof32(((uint)(_2449 & 65535)));
        _2573 = f16tof32(((uint)((uint)((uint)(_2449)) >> 16)));
        _2574 = f16tof32(((uint)(_2450 & 65535)));
        _2576 = rsqrt(dot(float3(_2572, _2573, _2574), float3(_2572, _2573, _2574)));  // [sem: invLength]
        _2577 = _2576 * _2572;
        _2578 = _2576 * _2573;
        _2579 = _2576 * _2574;
        if (!(!(_2566 >= 0.0f))) {
          _2589 = mad(_2463, (_2568 * _2565), mad(_2462, (_2568 * _2564), ((_2563 * _2461) * _2568)));
          _2592 = mad(_2463, _2579, mad(_2462, _2578, (_2577 * _2461)));
          _2600 = atan((-0.0f - _2592) / (-0.0f - _2589));
          _2603 = (_2589 > -0.0f);
          _2604 = (_2589 == -0.0f);
          _2605 = (_2592 <= -0.0f);
          _2606 = (_2592 > -0.0f);
          // [sem: _3__36__0__0__g_lightProfile_sampleLod]
          _2623 = __3__36__0__0__g_lightProfile.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((asin(dot(float3(_2461, _2462, _2463), float3(_2577, _2578, _2579))) * 0.31830987f) + 0.5f), ((abs(f16tof32(((uint)((uint)((uint)(_2450)) >> 16)))) * saturate(abs(select(and(_2604, _2605), 0.5f, select(and(_2604, _2606), -0.5f, (select(and(_2603, _2606), (_2600 + -3.1415927f), select(and(_2603, _2605), (_2600 + 3.1415927f), _2600)) * 0.31830987f)))))) + _2566)), 0.0f);
          _2629 = (_2623.x * _2556);
          _2630 = (_2623.x * _2557);
          _2631 = (_2623.x * _2558);
        } else {
          _2629 = _2556;
          _2630 = _2557;
          _2631 = _2558;
        }
        _2632 = _2461 + _264;
        _2633 = _2462 + _265;
        _2634 = _2463 + _266;
        _2636 = rsqrt(dot(float3(_2632, _2633, _2634), float3(_2632, _2633, _2634)));  // [sem: invLength]
        _2637 = _2636 * _2632;
        _2638 = _2636 * _2633;
        _2639 = _2636 * _2634;
        _2640 = dot(float3(_231, _232, _233), float3(_2461, _2462, _2463));
        _2641 = dot(float3(_231, _232, _233), float3(_2637, _2638, _2639));
        _2645 = saturate(1.0f - saturate(dot(float3(_264, _265, _266), float3(_2637, _2638, _2639))));  // [sem: expr_sat]
        _2646 = _2645 * _2645;
        _2648 = (_2646 * _2646) * _2645;
        _2660 = 1.0f - ((_2641 * _2641) * 0.9999998f);
        // [sem: expr_sat]
        _2667 = saturate(_2640) * max((((5.0929575e-08f / (_2660 * _2660)) * (0.5f / ((((_2640 * 0.9996f) + 0.0004f) * _267) + (_2640 * _2118)))) * (lerp(_2648, 1.0f, 0.04f))), 0.0f);
        _2675 = ((_2667 * _2629) + _2384);
        _2676 = ((_2667 * _2630) + _2385);
        _2677 = ((_2667 * _2631) + _2386);
      }
      _2688 = (-0.0f - min(0.0f, (-0.0f - _2675)));
      _2689 = (-0.0f - min(0.0f, (-0.0f - _2676)));
      _2690 = (-0.0f - min(0.0f, (-0.0f - _2677)));
    } else {
      _2688 = _2381;
      _2689 = _2382;
      _2690 = _2383;
    }
  } else {
    _2688 = _2151;
    _2689 = _2152;
    _2690 = _2153;
  }
  _2696 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticPointMirror, float2(_563, _564), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
  _2705 = sqrt(((_567 * _567) + (_566 * _566)) + (_568 * _568));
  _2707 = _volumeSize.z;
  _2709 = max(0.0f, (_2707 + -48.0f));
  _2710 = max(0.0f, _2705);
  if (!(_2710 <= 128.0f)) {
    if (!(_2709 <= 0.0f)) {
      _2731 = ((log2((((_2710 + -128.0f) * 0.0078125f) * (exp2(_2709 * 0.056583475f) + -1.0f)) + 1.0f) * 17.673004f) + 48.0f);
    } else {
      _2731 = 48.0f;
    }
  } else {
    _2731 = (log2((_2710 * 0.04351966f) + 1.0f) * 17.673004f);
  }
  _2732 = max(0.0f, _262);
  if (!(_2732 <= 128.0f)) {
    if (!(_2709 <= 0.0f)) {
      _2753 = ((log2((((_2732 + -128.0f) * 0.0078125f) * (exp2(_2709 * 0.056583475f) + -1.0f)) + 1.0f) * 17.673004f) + 48.0f);
    } else {
      _2753 = 48.0f;
    }
  } else {
    _2753 = (log2((_2732 * 0.04351966f) + 1.0f) * 17.673004f);
  }
  _2755 = _2753 / _2707;
  _2757 = _bufferSizeAndInvSize.x;
  _2758 = _bufferSizeAndInvSize.y;
  _2759 = _volumeSize.x;
  _2760 = _volumeSize.y;
  _2775 = min((1.0f - ((((float)((bool)((_2757 - (_2759 * 4.0f)) > 0.0f))) + 0.5f) / _2759)), _563);
  _2776 = min((1.0f - ((((float)((bool)((_2758 - (_2760 * 4.0f)) > 0.0f))) + 0.5f) / _2760)), _564);
  // [sem: _3__36__0__0__g_texFroxel_sampleLod]
  _2779 = __3__36__0__0__g_texFroxel.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_2775, _2776, (_2731 / _2707)), 0.0f);
  // [sem: _3__36__0__0__g_texFroxel_sampleLod]
  _2784 = __3__36__0__0__g_texFroxel.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_2775, _2776, _2755), 0.0f);
  _2790 = 1.0f / max(0.01f, _2784.w);  // [sem: _3__36__0__0__g_texFroxel_sampleLod_derived]
  _2794 = max(0.0f, (_2779.x - _2784.x));
  _2795 = max(0.0f, (_2779.y - _2784.y));
  _2796 = max(0.0f, (_2779.z - _2784.z));
  _2797 = _2790 * _2779.w;
  bool __defer_2752_2817 = false;
  if (_139) {
    _2818 = false;
    _2819 = _2797;
    _2820 = 0.0f;
    _2821 = 0.0f;
    _2822 = 0.0f;
    __defer_2752_2817 = true;
  } else {
    if (!(_123 == 29)) {
      if (!(_123 == 24)) {
        _2807 = (_2794 * _2790);
        _2808 = (_2795 * _2790);
        _2809 = (_2796 * _2790);
      } else {
        _2807 = 0.0f;
        _2808 = 0.0f;
        _2809 = 0.0f;
      }
      _2812 = or((_565 < 1e-07f), (_565 == 1.0f));
      _2818 = true;
      _2819 = select(_2812, 1.0f, _2797);
      _2820 = select(_2812, 0.0f, _2807);
      _2821 = select(_2812, 0.0f, _2808);
      _2822 = select(_2812, 0.0f, _2809);
      __defer_2752_2817 = true;
    } else {
      _2985 = 0.0f;
      _2986 = 0.0f;
      _2987 = 0.0f;
      _2988 = _2797;
      _2989 = false;
      _2990 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
      _2991 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
      _2992 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
      _2993 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
      _2994 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
      _2995 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
    }
  }
  if (__defer_2752_2817) {
    if (_123 == 24) {
      if (and((!(_565 == 1.0f)), (!or((_565 < 1e-07f), or((!(_262 <= 128.0f)), (!(_2705 > 128.0f))))))) {
        _2838 = (int)(saturate(_563) * _2757);
        _2839 = (int)(saturate(_564) * _2758);
        _2841 = _nearFarProj.x;
        _2843 = _2841 / max(1e-07f, _565);
        _2844 = 2.0f / _2757;
        _2845 = 2.0f / _2758;
        _2850 = (int)((int)((int)(_2838) % (int)(2)) << 1) + (int)(-1);
        _2853 = _2843;
        _2854 = _2843;
        _2855 = _2843;
        _2856 = 0;
        _2857 = 0;
        _2858 = 0;
        while(true) {
          _2859 = (int)(_2858) * (int)((int)((int)((int)(_2839) % (int)(2)) << 1) + (int)(-1));
          _2862 = (((float)((int)(_2859))) * _2845) + _564;
          _2868 = _nearFarProj.x;
          _2870 = _2868 / max(1e-07f, ((__3__36__0__0__g_depthHalf.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_563, _2862), 0.0f)).x));
          _2874 = abs(_2870 - _2843);
          _2875 = (_2874 < _2855);
          _2876 = select(_2875, _2874, _2855);
          _2884 = _2868 / max(1e-07f, ((__3__36__0__0__g_depthHalf.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(((((float)((int)(_2850))) * _2844) + _563), _2862), 0.0f)).x));
          _2885 = min(min(_2853, _2870), _2884);
          _2886 = max(max(_2854, _2870), _2884);
          _2888 = abs(_2884 - _2843);
          _2889 = (_2888 < _2876);
          _2891 = select(_2889, _2850, select(_2875, 0, _2856));
          _2893 = select(or(_2889, _2875), _2859, _2857);
          _2894 = (int)(_2858) + (int)(1);
          if (!(_2894 == 2)) {
            _2853 = _2885;
            _2854 = _2886;
            _2855 = select(_2889, _2888, _2876);
            _2856 = _2891;
            _2857 = _2893;
            _2858 = _2894;
            continue;
          }
          break;
          break;
        }
        if (((_2886 - _2885) / _2886) > ((max(0.0f, (_2885 + -20000.0f)) * 0.0001f) + 0.1f)) {
          _2950 = ((float)((int)(_2891)));
          _2951 = ((float)((int)(_2893)));
        } else {
          _2913 = _frameNumber.x;
          _2918 = (uint)(((((float)((uint)((uint)(_2839)))) * _2757) + ((float)((uint)((uint)(_2838))))) + ((float)((uint)((uint)(((int)((uint)((uint)(_2913)) * (uint)(11))) & 1023)))));
          _2919 = (uint)((uint)(_2918)) >> 1;
          _2921 = (uint)((uint)(_2918)) >> 3;
          _2933 = (float)((uint)((uint)(_2918)));
          _2936 = 0.33676624f / sqrt(_2933 + -0.3f);
          _2941 = ((((float)((uint)((uint)(((int)((uint)((uint)(_2919)) * (uint)(-1029531031))) ^ _2921)))) * 2.3283064e-10f) + -0.5f) * ((_2933 * 0.7548776f) + _2936);
          _2942 = ((((float)((uint)((uint)(((int)((uint)((uint)(((int)((uint)((uint)(_2919)) * (uint)(1103515245))) ^ 1)) * (uint)(1103515245))) ^ _2921)))) * 2.3283064e-10f) + -0.5f) * ((_2933 * 0.56984025f) + _2936);
          _2950 = ((-0.5f - floor(_2941)) + _2941);
          _2951 = ((-0.5f - floor(_2942)) + _2942);
        }
        _2954 = (_2950 * _2844) + _563;
        _2955 = (_2951 * _2845) + _564;
        // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod]
        _2957 = __3__36__0__0__g_texSkyInscatter.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_2954, _2955), 0.0f);
        // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod]
        _2962 = __3__36__0__0__g_texSkyExtinction.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_2954, _2955), 0.0f);
        _2985 = _2820;
        _2986 = _2821;
        _2987 = _2822;
        _2988 = _2819;
        _2989 = _2818;
        _2990 = (-0.0f - min(0.0f, (-0.0f - _2957.x)));  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _2991 = (-0.0f - min(0.0f, (-0.0f - _2957.y)));  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _2992 = (-0.0f - min(0.0f, (-0.0f - _2957.z)));  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _2993 = (-0.0f - min(0.0f, (-0.0f - _2962.x)));  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        _2994 = (-0.0f - min(0.0f, (-0.0f - _2962.y)));  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        _2995 = (-0.0f - min(0.0f, (-0.0f - _2962.z)));  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
      } else {
        _2985 = _2820;
        _2986 = _2821;
        _2987 = _2822;
        _2988 = _2819;
        _2989 = _2818;
        _2990 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _2991 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _2992 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _2993 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        _2994 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        _2995 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
      }
    } else {
      _2985 = _2820;
      _2986 = _2821;
      _2987 = _2822;
      _2988 = _2819;
      _2989 = _2818;
      _2990 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
      _2991 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
      _2992 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
      _2993 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
      _2994 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
      _2995 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
    }
  }
  if (_139) {
    _2999 = saturate((_2755 + -0.75f) * 4.0f);  // [sem: expr_sat]
    _3010 = ((_2999 * (_2140 - _2794)) + _2794);
    _3011 = ((_2999 * (_2141 - _2795)) + _2795);
    _3012 = ((_2999 * (_2142 - _2796)) + _2796);
  } else {
    _3010 = _2140;
    _3011 = _2141;
    _3012 = _2142;
  }
  // RenoDX: >>> [Patch: RefractionNightInscatterAttenuation] [Version: 1.16.00]
  // Description: _3010/_3011/_3012 are the atmospheric in-scattering terms that this refraction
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
    _3010 *= _nightAtten;
    _3011 *= _nightAtten;
    _3012 *= _nightAtten;
  }
  // RenoDX: <<< [Patch: RefractionNightInscatterAttenuation]
  _3022 = (_123 == 24);
  _3027 = (int)((_2757 * _563) + 0.5f);
  _3028 = (int)((_2758 * _564) + 0.5f);
  [branch]
  if (_3022) {
    if (!(((((uint)(__3__36__0__0__g_sceneNormal.Load(int3(_3027, _3028, 0)))).x) & 1073741824) == 0)) {
      _3068 = exp2((saturate(_115.w) * 20.0f) + -8.0f) + -0.00390625f;  // [sem: _3__36__0__0__g_character_load_derived]
      _3069 = _3068 * select((_115.x < 0.04045f), (_115.x * 0.07739938f), exp2(log2((_115.x + 0.055f) * 0.94786733f) * 2.4f));
      _3070 = _3068 * select((_115.y < 0.04045f), (_115.y * 0.07739938f), exp2(log2((_115.y + 0.055f) * 0.94786733f) * 2.4f));
      _3071 = _3068 * select((_115.z < 0.04045f), (_115.z * 0.07739938f), exp2(log2((_115.z + 0.055f) * 0.94786733f) * 2.4f));
      _3084 = ((_3069 * 0.61312f) + (_3070 * 0.33951f)) + (_3071 * 0.04737f);
      _3085 = ((_3069 * 0.0702f) + (_3070 * 0.91636f)) + (_3071 * 0.01345f);
      _3086 = ((_3069 * 0.02062f) + (_3070 * 0.10958f)) + (_3071 * 0.8698f);
      _3087 = dot(float3(_3084, _3085, _3086), float3(0.212671f, 0.71516f, 0.072169f));
      _3090 = max(_3087, 1.0f) / max(_3087, 0.1f);
      _3095 = (_3084 * _3090);
      _3096 = (_3085 * _3090);
      _3097 = (_3086 * _3090);
      _3098 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _3099 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _3100 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
    } else {
      _3095 = 0.0f;
      _3096 = 0.0f;
      _3097 = 0.0f;
      _3098 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _3099 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _3100 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
    }
  } else {
    _3095 = 0.0f;
    _3096 = 0.0f;
    _3097 = 0.0f;
    _3098 = (_115.x * 4.0f);  // [sem: _3__36__0__0__g_character_load_derived]
    _3099 = (_115.y * 4.0f);  // [sem: _3__36__0__0__g_character_load_derived]
    _3100 = (_115.z * 4.0f);  // [sem: _3__36__0__0__g_character_load_derived]
  }
  // [sem: _3__36__0__0__g_texFroxelLight_sampleLod]
  _3102 = __3__36__0__0__g_texFroxelLight.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_2775, _2776, _2755), 0.0f);
  _3106 = 1.0f - _252;
  // [sem: _3__36__0__0__g_sceneSpecular_sampleLod]
  _3117 = __3__36__0__0__g_sceneSpecular.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y), 0.0f);
  _3125 = __3__36__0__0__g_baseColor.Load(int3(_3027, _3028, 0));  // [sem: _3__36__0__0__g_baseColor_load]
  _3131 = ((float)((uint)((uint)(((uint)((uint)(_3125.x)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
  _3134 = ((float)((uint)((uint)(_3125.x & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
  _3138 = ((float)((uint)((uint)(((uint)((uint)(_3125.y)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
  _3142 = saturate(_3131 * _3131);  // [sem: expr_sat]
  _3143 = saturate(_3134 * _3134);  // [sem: expr_sat]
  _3144 = saturate(_3138 * _3138);  // [sem: expr_sat]
  // [sem: _3__36__0__0__g_dlssRRNormalRoughnessOpaque_sampleLod]
  _3164 = __3__36__0__0__g_dlssRRNormalRoughnessOpaque.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_563, _564), 0.0f);
  _3170 = rsqrt(dot(float3(_3164.x, _3164.y, _3164.z), float3(_3164.x, _3164.y, _3164.z)));  // [sem: invLength]
  _3171 = _3170 * _3164.x;
  _3172 = _3170 * _3164.y;
  _3173 = _3170 * _3164.z;
  _3175 = rsqrt(dot(float3(_566, _567, _568), float3(_566, _567, _568)));  // [sem: invLength]
  _3183 = _3164.w * _3164.w;
  _3184 = abs(dot(float3(_3171, _3172, _3173), float3((-0.0f - (_566 * _3175)), (-0.0f - (_567 * _3175)), (-0.0f - (_568 * _3175)))));
  _3185 = _3184 * _3184;
  _3186 = _3185 * _3184;
  _3188 = (_3183 * _3183) * _3183;
  _3215 = mad(0.04f, max(0.0f, ((1.0f / dot(float3(mad(-1.36772f, _3186, mad(3.59685f, _3185, 1.0f)), mad(9.22949f, _3186, mad(-16.3174f, _3185, 9.04401f)), mad(-20.2123f, _3186, mad(19.7886f, _3185, 5.56589f))), float3(1.0f, _3183, _3188))) * dot(float2(mad(3.32707f, _3184, 0.0365463f), mad(-9.04756f, _3184, 9.0632f)), float2(1.0f, _3183)))), max(0.0f, ((1.0f / dot(float3(mad(59.4188f, _3186, mad(2.92338f, _3184, 1.0f)), mad(222.592f, _3186, mad(-27.0302f, _3184, 20.3225f)), mad(316.627f, _3186, mad(626.13f, _3184, 121.563f))), float3(1.0f, _3183, _3188))) * dot(float2(mad(-1.28514f, _3184, 0.99044f), mad(-0.755907f, _3184, 1.29678f)), float2(1.0f, _3183)))));
  __3__38__0__1__g_dlssRRDiffuseAlbedoUAV[int2(_57, _58)] = float4(saturate(((_3143 * 0.33951f) + (_3142 * 0.61312f)) + (_3144 * 0.04737f)), saturate(((_3143 * 0.91636f) + (_3142 * 0.0702f)) + (_3144 * 0.01345f)), saturate(((_3143 * 0.10958f) + (_3142 * 0.02062f)) + (_3144 * 0.8698f)), 1.0f);
  __3__38__0__1__g_dlssRRSpecularAlbedoUAV[int2(_57, _58)] = float4(_3215, _3215, _3215, 1.0f);
  __3__38__0__1__g_dlssRRNormalRoughnessUAV[int2(_57, _58)] = float4(_3171, _3172, _3173, _3164.w);
  [branch]
  if (_3022) {
    __3__38__0__1__g_depthOpaqueTintColorRefractedUAV[int2(_57, _58)] = int2(((int)min((uint)(16777215), (uint)(((int)((uint)((_565 * 1.6777215e+07f) + 0.499999f)))))), ((int)((int)((int)(((int)((uint)((uint)(saturate(sqrt(saturate(_2028))) * 255.0f)) << 8)) & 65280) | (int)(((int)((uint)((uint)(saturate(sqrt(saturate(_2027))) * 255.0f)) << 16)) & 16711680)) | (int)(((int)((uint)(saturate(sqrt(saturate(_2029))) * 255.0f))) & 255)) | (int)((int)((uint)((uint)(saturate(select(_2989, 1.0f, 0.0f)) * 255.0f)) << 24))));
  }
  // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
  // Description: The direct beam's transmittance is converted to working space earlier in this shader, and the lit refraction result carrying it is converted a second time here; because the matrix rows sum to one that second pass only desaturates. On uses the single conversion, so low-sun light keeps the colour of the sky it arrives through, while every other term of the output is unchanged. Off is the exact vanilla double conversion. The gate is on the whole assignment because the in-scattering terms and the froxel term are summed in a single interleaved expression, so the second matrix application is not a separable sub-expression.
  SV_Target.x = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (((((((((min(60000.0f, _2688) * _3106) + _2306) + _3010) + 0.0f) + 0.0f) + ((_2027 * _307) * (((((_3095 + _2696.x) * _2993) + _2990) * _2988) + _2985))) + select(_238, (_3098 * _3102.x), 0.0f)) + (_3117.x * _308))) : (((((((((min(60000.0f, _2688) * _3106) + _2306) + (_3010 * 0.61312f)) + (_3011 * 0.33951f)) + (_3012 * 0.04737f)) + ((_2027 * _307) * (((((_3095 + _2696.x) * _2993) + _2990) * _2988) + _2985))) + select(_238, (_3098 * _3102.x), 0.0f)) + (_3117.x * _308)));
  SV_Target.y = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (((((((((min(60000.0f, _2689) * _3106) + _2307) + 0.0f) + _3011) + 0.0f) + ((_2028 * _307) * (((((_3096 + _2696.y) * _2994) + _2991) * _2988) + _2986))) + select(_238, (_3099 * _3102.y), 0.0f)) + (_3117.y * _308))) : (((((((((min(60000.0f, _2689) * _3106) + _2307) + (_3010 * 0.0702f)) + (_3011 * 0.91636f)) + (_3012 * 0.01345f)) + ((_2028 * _307) * (((((_3096 + _2696.y) * _2994) + _2991) * _2988) + _2986))) + select(_238, (_3099 * _3102.y), 0.0f)) + (_3117.y * _308)));
  SV_Target.z = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (((((((((min(60000.0f, _2690) * _3106) + _2308) + 0.0f) + 0.0f) + _3012) + ((_2029 * _307) * (((((_3097 + _2696.z) * _2995) + _2992) * _2988) + _2987))) + select(_238, (_3100 * _3102.z), 0.0f)) + (_3117.z * _308))) : (((((((((min(60000.0f, _2690) * _3106) + _2308) + (_3010 * 0.02062f)) + (_3011 * 0.10958f)) + (_3012 * 0.8698f)) + ((_2029 * _307) * (((((_3097 + _2696.z) * _2995) + _2992) * _2988) + _2987))) + select(_238, (_3100 * _3102.z), 0.0f)) + (_3117.z * _308)));
  // RenoDX: <<< [Patch: DirectLightMatrixFix]
  SV_Target.w = 1.0f;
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
  float _rndx_refraction_shadow_weight = saturate(_235 * float((bool)_238) * saturate((_1995 - 0.04f) * 16.0f));
  if (MATERIAL_IMPROVEMENTS == 1.f && _rndx_refraction_shadow_weight > 0.0f) {
    float _rndx_surface_shadow = min(_1131, _1203);
    float _rndx_soft_shadow = lerp(1.0f, max(0.3f, _rndx_surface_shadow), _rndx_refraction_shadow_weight);
    float3 _rndx_scene_through = float3(
      (_2027 * _307) * (((((_3095 + _2696.x) * _2993) + _2990) * _2988) + _2985),
      (_2028 * _307) * (((((_3096 + _2696.y) * _2994) + _2991) * _2988) + _2986),
      (_2029 * _307) * (((((_3097 + _2696.z) * _2995) + _2992) * _2988) + _2987)
    );
    SV_Target.xyz = (SV_Target.xyz - _rndx_scene_through) * _rndx_soft_shadow + _rndx_scene_through;
  }
  // RenoDX: <<< [Patch: RefractionSurfaceShadowGate]
  return SV_Target;
}
