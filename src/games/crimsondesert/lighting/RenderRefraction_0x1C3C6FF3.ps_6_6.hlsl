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
  uint _56;
  uint _57;
  float _59;
  float _62;
  float _64;
  float _65;
  float _67;
  float _68;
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
  float _91;
  float _95;
  float _99;
  float _101;
  float _102;
  float _103;
  float _104;
  float _106;
  float _107;
  float _108;
  float _109;
  float _110;
  float _111;
  float _112;
  float4 _114;
  uint2 _120;
  int _122;
  uint4 _124;
  float4 _127;
  float _133;
  float _134;
  bool _138;
  float _148;
  float _149;
  float _150;
  float _152;
  float _153;
  float _154;
  float _155;
  float _223;
  float _224;
  float _225;
  float _226;
  float _230;
  float _231;
  float _232;
  float _233;
  float _234;
  float _248;
  float _251;
  bool _252;
  float _296;
  float _306;
  float _307;
  float _375;
  float _376;
  float _377;
  float _378;
  float _379;
  float _380;
  float _402;
  float _403;
  float _404;
  float _495;
  float _496;
  float _562;
  float _563;
  float _564;
  float _565;
  float _566;
  float _567;
  int _811;
  float _847;
  float _848;
  float _849;
  float _850;
  int _851;
  int _890;
  float _926;
  float _927;
  float _928;
  float _929;
  int _930;
  int _931;
  int _932;
  int _987;
  float _1024;
  float _1025;
  float _1026;
  float _1027;
  int _1028;
  int _1029;
  int _1075;
  float _1106;
  float _1107;
  float _1108;
  float _1109;
  int _1110;
  int _1111;
  float _1130;
  float _1202;
  float _1218;
  float _1219;
  float _1220;
  float _1242;
  float _1274;
  float _1298;
  float _1356;
  float _1456;
  float _1457;
  float _1458;
  int _1501;
  int _1559;
  int _1638;
  int _1696;
  int _1698;
  int _1756;
  int _1814;
  float _1862;
  float _1863;
  float _1864;
  float _1865;
  float _1877;
  float _1878;
  float _1879;
  float _1880;
  float _1983;
  float _1994;
  float _2305;
  float _2306;
  float _2307;
  float _2400;
  float _2454;
  float _2545;
  float _2546;
  float _2547;
  float _2591;
  float _2592;
  float _2593;
  float _2604;
  float _2605;
  float _2606;
  float _2647;
  float _2669;
  float _2719;
  float _2720;
  float _2721;
  bool _2730;
  float _2731;
  float _2732;
  float _2733;
  float _2734;
  float _2763;
  float _2764;
  float _2765;
  int _2766;
  int _2767;
  int _2768;
  float _2858;
  float _2859;
  float _2893;
  float _2894;
  float _2895;
  float _2896;
  bool _2897;
  float _2898;
  float _2899;
  float _2900;
  float _2901;
  float _2902;
  float _2903;
  float _2918;
  float _2919;
  float _2920;
  float _3003;
  float _3004;
  float _3005;
  float _3006;
  float _3007;
  float _3008;
  float _168;
  float _169;
  float _172;
  float _173;
  float _177;
  float _179;
  float _180;
  float _181;
  float _182;
  float _184;
  float _187;
  float _189;
  float _201;
  float _205;
  float _209;
  float _211;
  float _217;
  float _218;
  float _219;
  float _220;
  bool _236;
  bool _237;
  float _238;
  float _261;
  float _262;
  float _263;
  float _264;
  float _265;
  float _266;
  float _268;
  float _269;
  float _271;
  float _272;
  float _276;
  float _280;
  float _281;
  float _282;
  float _285;
  float _286;
  float _287;
  float _290;
  float _297;
  int _310;
  int _311;
  float _316;
  float _317;
  float _327;
  float _328;
  float _338;
  float _339;
  float _347;
  float _348;
  float _349;
  float _350;
  float _352;
  float _353;
  float _354;
  float _355;
  float _356;
  float _362;
  float _363;
  float _364;
  float _365;
  float _366;
  float _381;
  float _386;
  float _394;
  float _411;
  float _419;
  float _423;
  float _424;
  float _425;
  float _427;
  float _428;
  float _429;
  float _431;
  float _432;
  float _433;
  float _435;
  float _436;
  float _437;
  float _439;
  float _440;
  float _441;
  float _453;
  float _462;
  float _465;
  float _467;
  float _489;
  float _501;
  float _505;
  float _506;
  float _507;
  int _510;
  int _511;
  float _516;
  float _517;
  float _534;
  float _536;
  float _538;
  float _539;
  float _555;
  float4 _578;
  float _583;
  float _596;
  float _597;
  float _598;
  float _599;
  float _600;
  float _601;
  float _614;
  float _615;
  float _616;
  float _629;
  float _630;
  float _631;
  float _633;
  float _634;
  float _635;
  float _637;
  float _638;
  float _639;
  float _641;
  float _642;
  float _643;
  float _645;
  float _646;
  float _647;
  float _649;
  float _650;
  float _651;
  float _663;
  int _665;
  uint _678;
  uint _686;
  uint _694;
  uint _702;
  uint _710;
  uint _718;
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
  bool _800;
  float _826;
  float _827;
  float _828;
  float _829;
  bool _840;
  float _853;
  float _854;
  float _855;
  float _857;
  float _858;
  float _859;
  float _861;
  float _862;
  float _863;
  float _865;
  float _866;
  float _867;
  float _879;
  float _905;
  float _906;
  bool _917;
  bool _933;
  float _936;
  float _937;
  float _938;
  float _939;
  float _940;
  float _941;
  float _943;
  float _944;
  float _945;
  float _946;
  float _947;
  float _948;
  float _950;
  float _951;
  float _952;
  float _954;
  float _955;
  float _956;
  float _958;
  float _959;
  float _960;
  float _962;
  float _963;
  float _964;
  float _976;
  float _988;
  float _989;
  float _996;
  float _998;
  float _1002;
  float _1003;
  float _1004;
  float _1005;
  bool _1016;
  float _1031;
  float _1032;
  float _1033;
  float _1034;
  float _1035;
  float _1036;
  float _1038;
  float _1039;
  float _1040;
  float _1042;
  float _1043;
  float _1044;
  float _1046;
  float _1047;
  float _1048;
  float _1050;
  float _1051;
  float _1052;
  float _1064;
  float _1086;
  float _1087;
  bool _1098;
  float _1114;
  float _1115;
  float _1132;
  float _1133;
  float _1134;
  float _1136;
  float _1137;
  float _1138;
  float _1140;
  float _1141;
  float _1142;
  float _1144;
  float _1145;
  float _1146;
  float _1150;
  float _1154;
  float _1158;
  float _1173;
  float4 _1177;
  float _1182;
  float _1187;
  float _1189;
  float _1196;
  float _1205;
  bool _1206;
  float _1209;
  float _1212;
  float _1213;
  float _1215;
  float _1216;
  float _1223;
  float _1227;
  float _1229;
  float _1233;
  float _1234;
  float _1237;
  float _1244;
  float _1249;
  float _1251;
  float _1259;
  float _1261;
  float _1265;
  float _1266;
  float _1269;
  float _1276;
  float _1281;
  float _1283;
  float _1289;
  float _1290;
  float _1291;
  float _1292;
  float _1300;
  float _1301;
  float _1307;
  float _1312;
  float _1314;
  float _1318;
  float _1326;
  float _1333;
  float2 _1361;
  int _1365;
  float _1378;
  float _1379;
  float _1383;
  float _1385;
  float _1401;
  float _1402;
  float _1403;
  float _1422;
  float _1424;
  float _1429;
  float _1437;
  float _1441;
  float _1444;
  float _1450;
  float _1471;
  float _1472;
  float _1480;
  float _1482;
  float _1489;
  float _1491;
  float _1493;
  float _1495;
  float _1497;
  float _1499;
  float4 _1503;
  float _1504;
  float _1505;
  float _1506;
  float _1507;
  float _1521;
  float _1522;
  float _1523;
  float4 _1531;
  float _1532;
  float _1533;
  float _1534;
  int _1541;
  int _1542;
  int _1543;
  int _1556;
  float _1563;
  float _1564;
  float _1565;
  float _1570;
  float _1571;
  float _1572;
  float _1573;
  float _1574;
  float _1575;
  float _1579;
  float _1580;
  float _1581;
  float _1583;
  float _1592;
  float4 _1595;
  float4 _1601;
  float _1617;
  float _1620;
  float _1622;
  float _1623;
  float _1624;
  int _1634;
  float4 _1640;
  float _1641;
  float _1642;
  float _1643;
  float _1644;
  float _1658;
  float _1659;
  float _1660;
  float4 _1668;
  float _1669;
  float _1670;
  float _1671;
  int _1678;
  int _1679;
  int _1680;
  int _1693;
  float _1704;
  float _1705;
  float _1706;
  float _1708;
  float _1717;
  float4 _1718;
  float4 _1723;
  float _1739;
  float _1742;
  float _1744;
  float _1745;
  float _1746;
  float4 _1758;
  float _1759;
  float _1760;
  float _1761;
  float _1762;
  float _1776;
  float _1777;
  float _1778;
  float4 _1786;
  float _1787;
  float _1788;
  float _1789;
  int _1796;
  int _1797;
  int _1798;
  int _1811;
  float _1818;
  float _1819;
  float _1820;
  float _1822;
  float _1831;
  float4 _1832;
  float4 _1837;
  float _1853;
  float _1856;
  float _1866;
  float _1882;
  float _1883;
  float _1884;
  float _1885;
  float _1887;
  float _1888;
  float _1889;
  float _1890;
  float _1892;
  float _1893;
  float _1894;
  float _1895;
  float _1897;
  float _1898;
  float _1899;
  float _1900;
  float _1902;
  float _1903;
  float _1904;
  float _1905;
  float _1907;
  float _1908;
  float _1909;
  float _1910;
  float _1912;
  float _1913;
  float _1914;
  float _1918;
  float _1919;
  float _1920;
  float _1922;
  float _1923;
  float _1924;
  float _1927;
  float _1928;
  float _1929;
  float _1957;
  float _1958;
  float _1959;
  float _1965;
  float _1995;
  float _2005;
  float _2006;
  float _2007;
  float _2008;
  float _2022;
  float _2026;
  float _2027;
  float _2028;
  float _2038;
  float _2039;
  float _2040;
  float _2042;
  float _2043;
  float _2044;
  float _2045;
  float _2046;
  float _2047;
  float _2049;
  float _2051;
  float _2052;
  float _2065;
  float _2068;
  float _2069;
  float _2071;
  float _2079;
  float _2089;
  float _2090;
  float _2091;
  float _2117;
  float _2126;
  float _2139;
  float _2140;
  float _2141;
  float _2143;
  float _2147;
  float _2148;
  float _2149;
  float _2150;
  float _2151;
  float _2152;
  bool _2154;
  float _2158;
  float _2159;
  float _2160;
  bool _2161;
  float _2165;
  float _2166;
  float _2167;
  float _2168;
  float _2169;
  float _2170;
  float _2171;
  float _2175;
  bool _2176;
  float _2177;
  float _2178;
  float _2179;
  float _2182;
  float _2189;
  float _2190;
  float _2191;
  float _2194;
  float _2198;
  bool _2199;
  float _2202;
  float _2209;
  float _2210;
  float _2211;
  float _2214;
  float _2215;
  float _2216;
  float _2217;
  float _2218;
  float _2219;
  float _2220;
  float _2221;
  float _2224;
  float _2227;
  float _2230;
  float _2233;
  float _2243;
  float _2247;
  float _2253;
  float _2256;
  float _2259;
  float _2261;
  float _2266;
  float _2269;
  float _2276;
  float _2281;
  float _2286;
  float _2300;
  float _2308;
  float _2309;
  float _2310;
  float _2311;
  float _2312;
  float _2313;
  float _2316;
  int _2324;
  float _2331;
  int _2333;
  uint2 _2337;
  int _2344;
  float _2354;
  float _2355;
  float _2356;
  float _2358;
  float _2359;
  float _2360;
  float _2361;
  int _2363;
  int _2364;
  int _2366;
  int _2367;
  float _2368;
  float _2369;
  float _2370;
  float _2376;
  float _2377;
  float _2378;
  float _2379;
  float _2380;
  bool _2381;
  float _2385;
  float _2401;
  float _2402;
  float _2407;
  float _2411;
  float _2412;
  float _2413;
  float _2415;
  float _2416;
  float _2417;
  float _2418;
  float _2419;
  float _2421;
  float _2423;
  float _2428;
  float _2429;
  float _2431;
  float _2446;
  float _2472;
  float _2473;
  float _2474;
  float _2475;
  float _2480;
  float _2481;
  float _2482;
  float _2483;
  float _2485;
  float _2489;
  float _2490;
  float _2491;
  float _2493;
  float _2494;
  float _2495;
  float _2496;
  float _2506;
  float _2509;
  float _2517;
  bool _2520;
  bool _2521;
  bool _2522;
  bool _2523;
  float _2539;
  float _2548;
  float _2549;
  float _2550;
  float _2552;
  float _2553;
  float _2554;
  float _2555;
  float _2556;
  float _2557;
  float _2561;
  float _2562;
  float _2564;
  float _2576;
  float _2583;
  float4 _2612;
  float _2621;
  float _2623;
  float _2625;
  float _2626;
  float _2648;
  float _2671;
  float _2672;
  float _2673;
  float _2688;
  float _2689;
  float4 _2691;
  float4 _2696;
  float _2702;
  float _2706;
  float _2707;
  float _2708;
  float _2709;
  bool _2724;
  int _2750;
  int _2751;
  float _2753;
  float _2754;
  float _2755;
  int _2760;
  int _2769;
  float _2772;
  float _2778;
  float _2780;
  float _2784;
  bool _2785;
  float _2786;
  float _2794;
  float _2795;
  float _2796;
  float _2798;
  bool _2799;
  int _2801;
  int _2803;
  int _2804;
  uint _2826;
  int _2827;
  int _2829;
  float _2841;
  float _2844;
  float _2849;
  float _2850;
  float _2862;
  float _2863;
  float4 _2865;
  float4 _2870;
  float _2907;
  bool _2930;
  int _2935;
  int _2936;
  float _2976;
  float _2977;
  float _2978;
  float _2979;
  float _2992;
  float _2993;
  float _2994;
  float _2995;
  float _2998;
  float4 _3010;
  float _3014;
  float4 _3025;
  uint4 _3032;
  float _3038;
  float _3041;
  float _3045;
  float _3049;
  float _3050;
  float _3051;
  float4 _3071;
  float _3077;
  float _3078;
  float _3079;
  float _3080;
  float _3082;
  float _3090;
  float _3091;
  float _3092;
  float _3093;
  float _3095;
  float _3122;
  int __loop_jump_target = -1;
  _56 = (uint)(SV_Position.x);
  _57 = (uint)(SV_Position.y);
  _59 = __3__36__0__0__g_depthTranslucent.Load(int3(_56, _57, 0));  // [sem: _3__36__0__0__g_depthTranslucent_load]
  _62 = (TEXCOORD.x * 2.0f) + -1.0f;
  _64 = 1.0f - (TEXCOORD.y * 2.0f);
  _65 = max(1e-07f, _59.x);  // [sem: _3__36__0__0__g_depthTranslucent_load_derived]
  _67 = _invViewProjRelative[0].x;
  _68 = _invViewProjRelative[1].x;
  _69 = _invViewProjRelative[2].x;
  _70 = _invViewProjRelative[3].x;
  _72 = _invViewProjRelative[0].y;
  _73 = _invViewProjRelative[1].y;
  _74 = _invViewProjRelative[2].y;
  _75 = _invViewProjRelative[3].y;
  _77 = _invViewProjRelative[0].z;
  _78 = _invViewProjRelative[1].z;
  _79 = _invViewProjRelative[2].z;
  _80 = _invViewProjRelative[3].z;
  _82 = _invViewProjRelative[0].w;
  _83 = _invViewProjRelative[1].w;
  _84 = _invViewProjRelative[2].w;
  _85 = _invViewProjRelative[3].w;
  _87 = mad(_72, _64, (_67 * _62));
  _91 = mad(_73, _64, (_68 * _62));
  _95 = mad(_74, _64, (_69 * _62));
  _99 = mad(_75, _64, (_70 * _62));
  _101 = mad(_80, _65, _99) + _85;
  _102 = (mad(_77, _65, _87) + _82) / _101;
  _103 = (mad(_78, _65, _91) + _83) / _101;
  _104 = (mad(_79, _65, _95) + _84) / _101;
  _106 = _viewPos.x;
  _107 = _viewPos.y;
  _108 = -0.0f - _107;
  _109 = _viewPos.z;
  _110 = _106 + _102;
  _111 = _107 + _103;
  _112 = _109 + _104;
  _114 = __3__36__0__0__g_character.Load(int3(_56, _57, 0));  // [sem: _3__36__0__0__g_character_load]
  _120 = __3__36__0__0__g_stencilTranslucent.Load(int3(_56, _57, 0));  // [sem: _3__36__0__0__g_stencilTranslucent_load]
  _122 = _120.x & 127;  // [sem: _3__36__0__0__g_stencilTranslucent_load_derived]
  _124 = __3__36__0__0__g_baseColor.Load(int3(_56, _57, 0));  // [sem: _3__36__0__0__g_baseColor_load]
  _127 = __3__36__0__0__g_normal.Load(int3(_56, _57, 0));  // [sem: _3__36__0__0__g_normal_load]
  _133 = (float)((uint)((uint)(_124.w & 255)));  // [sem: _3__36__0__0__g_baseColor_load_derived]
  _134 = _133 * 0.003921569f;
  _138 = (((int)((uint)((_127.w * 3.0f) + 0.5f))) == 1);  // [sem: _3__36__0__0__g_normal_load_derived]
  _148 = (saturate(_127.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
  _149 = (saturate(_127.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
  _150 = (saturate(_127.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
  _152 = rsqrt(dot(float3(_148, _149, _150), float3(_148, _149, _150)));  // [sem: invLength]
  _153 = _152 * _148;
  _154 = _152 * _149;
  _155 = _150 * _152;
  bool __defer_0_222 = false;
  if ((_120.x & 126) == 24) {
    _217 = rsqrt(dot(float3(_153, _154, _155), float3(_153, _154, _155)));  // [sem: invLength]
    _218 = _217 * _153;
    _219 = _217 * _154;
    _220 = _217 * _155;
    if (!(_122 == 24)) {
      _223 = _218;
      _224 = _219;
      _225 = _220;
      _226 = _134;
      __defer_0_222 = true;
    } else {
      _230 = _218;
      _231 = _219;
      _232 = _220;
      _233 = _134;
      _234 = 1.0f;
    }
  } else {
    _168 = (((float)((uint)((uint)(((uint)((uint)(_124.w)) >> 8) & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _169 = (_133 * 0.007843138f) + -1.0f;
    _172 = (_168 + _169) * 0.5f;
    _173 = (_168 - _169) * 0.5f;
    _177 = (1.0f - abs(_172)) - abs(_173);
    _179 = rsqrt(dot(float3(_172, _173, _177), float3(_172, _173, _177)));  // [sem: invLength]
    _180 = _179 * _172;
    _181 = _179 * _173;
    _182 = _179 * _177;
    _184 = select((_155 >= 0.0f), 1.0f, -1.0f);
    _187 = -0.0f - (1.0f / (_184 + _155));
    _189 = (_153 * _154) * _187;
    _201 = mad(_182, _153, mad(_181, _189, (((((_153 * _153) * _184) * _187) + 1.0f) * _180)));
    _205 = mad(_182, _154, mad(_181, (((_154 * _154) * _187) + _184), ((_180 * _184) * _189)));
    _209 = mad(_182, _155, mad(_181, (-0.0f - _154), (-0.0f - ((_184 * _153) * _180))));
    _211 = rsqrt(dot(float3(_201, _205, _209), float3(_201, _205, _209)));  // [sem: invLength]
    _223 = (_211 * _201);
    _224 = (_211 * _205);
    _225 = (_211 * _209);
    _226 = (((float)((uint)((uint)(_124.z & 255)))) * 0.003921569f);
    __defer_0_222 = true;
  }
  if (__defer_0_222) {
    _230 = _223;
    _231 = _224;
    _232 = _225;
    _233 = _226;
    _234 = select((_122 == 25), 0.6f, 0.0f);
  }
  _236 = (_122 == 29);
  _237 = or(_236, _138);
  _238 = select(_237, 1.0f, 0.0f);
  bool __defer_229_247 = false;
  if (_138) {
    if (_236) {
      _248 = select(((((int)((uint)(_233 * 255.0f))) & 128) != 0), 1.0f, 0.0f);
      __defer_229_247 = true;
    } else {
      _251 = 0.0f;
      _252 = false;
    }
  } else {
    if (_236) {
      _248 = 0.0f;
      __defer_229_247 = true;
    } else {
      _251 = 0.0f;
      _252 = false;
    }
  }
  if (__defer_229_247) {
    _251 = _248;
    _252 = (_231 < 0.0f);
  }
  _261 = sqrt(((_103 * _103) + (_102 * _102)) + (_104 * _104));
  _262 = max(1e-05f, _261);
  _263 = (-0.0f - _102) / _262;
  _264 = (-0.0f - _103) / _262;
  _265 = (-0.0f - _104) / _262;
  _266 = dot(float3(_230, _231, _232), float3(_263, _264, _265));
  if (_236) {
    _268 = select(_252, 1.33f, 1.0f);
    _269 = select(_252, 1.0f, 1.33f);
    _271 = saturate(saturate(_266));  // [sem: expr_sat]
    _272 = _268 / _269;
    _276 = (_272 * _272) * (1.0f - (_271 * _271));
    if (!(_276 >= 1.0f)) {
      _280 = sqrt(1.0f - _276);
      _281 = _271 * _268;
      _282 = _280 * _269;
      _285 = (_281 - _282) / (_282 + _281);
      _286 = _271 * _269;
      _287 = _280 * _268;
      _290 = (_286 - _287) / (_287 + _286);
      _296 = (((_290 * _290) + (_285 * _285)) * 0.5f);
    } else {
      _296 = 1.0f;
    }
    _297 = 1.0f - _296;
    if (_252) {
      _306 = _297;
      _307 = max(((5.0f - (saturate(_261 * 0.015625f) * 4.0f)) * _296), 1.0f);
    } else {
      _306 = _297;
      _307 = 1.0f;
    }
  } else {
    _306 = 1.0f;
    _307 = 1.0f;
  }
  _310 = (int)(floor(TEXCOORD.x));
  _311 = (int)(floor(TEXCOORD.y));
  _316 = abs(TEXCOORD.x - ((float)((int)(_310))));
  _317 = abs(TEXCOORD.y - ((float)((int)(_311))));
  _327 = _bufferSizeAndInvSize.x;
  _328 = _bufferSizeAndInvSize.y;
  _338 = ((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(((int)(_327 * select(((_310 & 1) == 0), _316, (1.0f - _316)))), ((int)(select(((_311 & 1) == 0), _317, (1.0f - _317)) * _328)), 0)))).x) & 16777215)))) * 5.960465e-08f;
  _339 = max(1e-07f, _338);
  _347 = mad(_80, _339, _99) + _85;
  _348 = (mad(_77, _339, _87) + _82) / _347;
  _349 = (mad(_78, _339, _91) + _83) / _347;
  _350 = (mad(_79, _339, _95) + _84) / _347;
  _352 = _nearFarProj.x;
  _353 = _352 / _65;
  _354 = _102 - _348;
  _355 = _103 - _349;
  _356 = _104 - _350;
  _362 = sqrt(((_355 * _355) + (_354 * _354)) + (_356 * _356));
  _363 = -0.0f - _263;
  _364 = -0.0f - _264;
  _365 = -0.0f - _265;
  _366 = dot(float3(_363, _364, _365), float3(_230, _231, _232));
  if (_366 < 0.0f) {
    _375 = _230;
    _376 = _231;
    _377 = _232;
    _378 = (-0.0f - _366);
    _379 = 1.0f;
    _380 = 1.33f;
  } else {
    _375 = (-0.0f - _230);
    _376 = (-0.0f - _231);
    _377 = (-0.0f - _232);
    _378 = _366;
    _379 = 1.33f;
    _380 = 1.0f;
  }
  _381 = _379 / _380;
  _386 = 1.0f - ((_381 * _381) * (1.0f - (_378 * _378)));
  if (!(_386 < 0.0f)) {
    _394 = (_381 * _378) - sqrt(_386);
    _402 = ((_394 * _375) + (_381 * _363));
    _403 = ((_394 * _376) + (_381 * _364));
    _404 = ((_394 * _377) + (_381 * _365));
  } else {
    _402 = 0.0f;
    _403 = 0.0f;
    _404 = 0.0f;
  }
  _411 = max(0.001f, sqrt(((_403 * _403) + (_402 * _402)) + (_404 * _404)));
  if (_238 < 0.5f) {
    _419 = ((_362 - _233) * _238) + _233;
    _423 = ((_402 / _411) * _419) + _102;
    _424 = ((_403 / _411) * _419) + _103;
    _425 = ((_404 / _411) * _419) + _104;
    _427 = _viewProjRelative[0].x;
    _428 = _viewProjRelative[1].x;
    _429 = _viewProjRelative[3].x;
    _431 = _viewProjRelative[0].y;
    _432 = _viewProjRelative[1].y;
    _433 = _viewProjRelative[3].y;
    _435 = _viewProjRelative[0].z;
    _436 = _viewProjRelative[1].z;
    _437 = _viewProjRelative[3].z;
    _439 = _viewProjRelative[0].w;
    _440 = _viewProjRelative[1].w;
    _441 = _viewProjRelative[3].w;
    _453 = mad(_437, _425, mad(_433, _424, (_429 * _423))) + _441;
    _495 = ((((mad(_435, _425, mad(_431, _424, (_427 * _423))) + _439) / _453) * 0.5f) + 0.5f);
    _496 = (0.5f - (((mad(_436, _425, mad(_432, _424, (_428 * _423))) + _440) / _453) * 0.5f));
  } else {
    _462 = select((_155 >= 0.0f), 1.0f, -1.0f);
    _465 = -0.0f - (1.0f / (_462 + _155));
    _467 = (_153 * _154) * _465;
    _489 = saturate(_362 * 5.0f) * (0.33000004f / (_353 + 1.0f));  // [sem: expr_sat]
    _495 = ((_489 * min(max(dot(float3(_230, _231, _232), float3(((((_153 * _153) * _462) * _465) + 1.0f), (_467 * _462), (-0.0f - (_462 * _153)))), -0.2f), 0.2f)) + TEXCOORD.x);
    _496 = ((_489 * min(max(dot(float3(_230, _231, _232), float3(_467, (((_154 * _154) * _465) + _462), (-0.0f - _154))), -0.2f), 0.2f)) + TEXCOORD.y);
  }
  _501 = abs(_266) + 0.001f;
  _505 = _102 - ((_263 * _233) / _501);
  _506 = _103 - ((_264 * _233) / _501);
  _507 = _104 - ((_265 * _233) / _501);
  _510 = (int)(floor(_495));
  _511 = (int)(floor(_496));
  _516 = abs(_495 - ((float)((int)(_510))));
  _517 = abs(_496 - ((float)((int)(_511))));
  _534 = ((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(((int)(select(((_510 & 1) == 0), _516, (1.0f - _516)) * _327)), ((int)(select(((_511 & 1) == 0), _517, (1.0f - _517)) * _328)), 0)))).x) & 16777215)))) * 5.960465e-08f;
  _536 = (_495 * 2.0f) + -1.0f;
  _538 = 1.0f - (_496 * 2.0f);
  _539 = max(1e-07f, _534);
  _555 = mad(_80, _539, mad(_75, _538, (_536 * _70))) + _85;
  if (!(!(_534 >= _59.x))) {
    _562 = TEXCOORD.x;
    _563 = TEXCOORD.y;
    _564 = _338;
    _565 = _348;
    _566 = _349;
    _567 = _350;
  } else {
    _562 = _495;
    _563 = _496;
    _564 = _534;
    _565 = ((mad(_77, _539, mad(_72, _538, (_536 * _67))) + _82) / _555);
    _566 = ((mad(_78, _539, mad(_73, _538, (_536 * _68))) + _83) / _555);
    _567 = ((mad(_79, _539, mad(_74, _538, (_536 * _69))) + _84) / _555);
  }
  _578 = __3__36__0__0__g_extinction.Load(int3(_56, _57, 0));  // [sem: _3__36__0__0__g_extinction_load]
  _583 = _578.w * 10.0f;  // [sem: _3__36__0__0__g_extinction_load_derived]
  _596 = _583 / (((max(0.001f, _578.x) + -1.0f) * _234) + 1.0f);
  _597 = _583 / (((max(0.001f, _578.y) + -1.0f) * _234) + 1.0f);
  _598 = _583 / (((max(0.001f, _578.z) + -1.0f) * _234) + 1.0f);
  _599 = _596 * _578.x;
  _600 = _597 * _578.y;
  _601 = _598 * _578.z;
  _614 = ((_597 * 0.33951f) + (_596 * 0.61312f)) + (_598 * 0.04737f);
  _615 = ((_597 * 0.91636f) + (_596 * 0.0702f)) + (_598 * 0.01345f);
  _616 = ((_597 * 0.10958f) + (_596 * 0.02062f)) + (_598 * 0.8698f);
  _629 = ((_600 * 0.33951f) + (_599 * 0.61312f)) + (_601 * 0.04737f);
  _630 = ((_600 * 0.91636f) + (_599 * 0.0702f)) + (_601 * 0.01345f);
  _631 = ((_600 * 0.10958f) + (_599 * 0.02062f)) + (_601 * 0.8698f);
  _633 = _dynmaicShadowSizeAndInvSize.y;
  _634 = _dynmaicShadowSizeAndInvSize.z;
  _635 = _dynmaicShadowSizeAndInvSize.w;
  _637 = _dynamicShadowProjRelativeTexScale[1][0].x;
  _638 = _dynamicShadowProjRelativeTexScale[1][1].x;
  _639 = _dynamicShadowProjRelativeTexScale[1][2].x;
  _641 = _dynamicShadowProjRelativeTexScale[1][0].y;
  _642 = _dynamicShadowProjRelativeTexScale[1][1].y;
  _643 = _dynamicShadowProjRelativeTexScale[1][2].y;
  _645 = _dynamicShadowProjRelativeTexScale[1][0].z;
  _646 = _dynamicShadowProjRelativeTexScale[1][1].z;
  _647 = _dynamicShadowProjRelativeTexScale[1][2].z;
  _649 = _dynamicShadowProjRelativeTexScale[1][0].w;
  _650 = _dynamicShadowProjRelativeTexScale[1][1].w;
  _651 = _dynamicShadowProjRelativeTexScale[1][2].w;
  _663 = mad(_647, _104, mad(_643, _103, (_639 * _102))) + _651;
  _665 = _frameNumber.x;
  _678 = (uint)((uint)((((int)((uint)((uint)((uint)(_665)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_665)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_665)) >> 5) + (int)(-939442524)))) + (uint)((uint)((_327 * ((float)((uint)((uint)(_57))))) + ((float)((uint)((uint)(_56))))));
  _686 = (uint)((uint)((((int)((uint)((uint)((uint)(_678)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_678)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_678)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_665));
  _694 = (uint)((uint)((((int)((uint)((uint)((uint)(_686)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_686)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_686)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_678));
  _702 = (uint)((uint)((((int)((uint)((uint)((uint)(_694)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_694)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_694)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_686));
  _710 = (uint)((uint)((((int)((uint)((uint)((uint)(_702)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_702)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_702)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_694));
  _718 = (uint)((uint)((((int)((uint)((uint)((uint)(_710)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_710)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_710)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_702));
  _726 = (uint)((uint)((((int)((uint)((uint)((uint)(_718)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_718)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_718)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_710));
  _734 = (uint)((uint)((((int)((uint)((uint)((uint)(_726)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_726)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_726)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_718));
  _742 = (uint)((uint)((((int)((uint)((uint)((uint)(_734)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_734)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_734)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_726));
  _750 = (uint)((uint)((((int)((uint)((uint)((uint)(_742)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_742)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_742)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_734));
  _758 = (uint)((uint)((((int)((uint)((uint)((uint)(_750)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_750)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_750)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_742));
  _766 = (uint)((uint)((((int)((uint)((uint)((uint)(_758)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_758)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_758)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_750));
  _774 = (uint)((uint)((((int)((uint)((uint)((uint)(_766)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_766)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_766)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_758));
  _782 = (uint)((uint)((((int)((uint)((uint)((uint)(_774)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_774)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_774)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_766));
  _790 = (uint)((uint)((((int)((uint)((uint)((uint)(_782)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_782)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_782)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_774));
  _798 = (uint)((uint)((((int)((uint)((uint)((uint)(_790)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_790)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_790)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_782));
  _800 = ((_790 & 16777215) == 0);
  if (_800) {
    _811 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_798)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_798)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_798)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_790))));
  } else {
    _811 = _790;
  }
  _826 = (mad(_645, _104, mad(_641, _103, (_637 * _102))) + _649) + (((_634 * 9.834767e-08f) * ((float)((uint)((uint)(((int)((uint)((uint)(_811)) * (uint)(48271))) & 16777215))))) - (_634 * 0.82500005f));
  _827 = (mad(_646, _104, mad(_642, _103, (_638 * _102))) + _650) + (((_635 * 9.834767e-08f) * ((float)((uint)((uint)(((int)((uint)((uint)(_811)) * (uint)(-1964877855))) & 16777215))))) - (_635 * 0.82500005f));
  _828 = 4.0f / _633;
  _829 = 1.0f - _828;
  if (!or(or((!(_826 >= _828)), (!(_826 <= _829))), (!(_827 <= _829)))) {
    _840 = and((_663 >= -1.0f), and((_663 <= 1.0f), (_827 >= _828)));
    _847 = select(_840, _826, 0.0f);
    _848 = select(_840, _827, 0.0f);
    _849 = select(_840, _663, 0.0f);
    _850 = select(_840, 2e-05f, 0.0f);
    _851 = ((int)(uint)(_840));
  } else {
    _847 = 0.0f;
    _848 = 0.0f;
    _849 = 0.0f;
    _850 = 0.0f;
    _851 = 0;
  }
  _853 = _dynamicShadowProjRelativeTexScale[0][0].x;
  _854 = _dynamicShadowProjRelativeTexScale[0][1].x;
  _855 = _dynamicShadowProjRelativeTexScale[0][2].x;
  _857 = _dynamicShadowProjRelativeTexScale[0][0].y;
  _858 = _dynamicShadowProjRelativeTexScale[0][1].y;
  _859 = _dynamicShadowProjRelativeTexScale[0][2].y;
  _861 = _dynamicShadowProjRelativeTexScale[0][0].z;
  _862 = _dynamicShadowProjRelativeTexScale[0][1].z;
  _863 = _dynamicShadowProjRelativeTexScale[0][2].z;
  _865 = _dynamicShadowProjRelativeTexScale[0][0].w;
  _866 = _dynamicShadowProjRelativeTexScale[0][1].w;
  _867 = _dynamicShadowProjRelativeTexScale[0][2].w;
  _879 = mad(_863, _104, mad(_859, _103, (_855 * _102))) + _867;
  if (_800) {
    _890 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_798)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_798)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_798)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_790))));
  } else {
    _890 = _790;
  }
  _905 = (mad(_861, _104, mad(_857, _103, (_853 * _102))) + _865) + (((_634 * 1.9669534e-07f) * ((float)((uint)((uint)(((int)((uint)((uint)(_890)) * (uint)(48271))) & 16777215))))) - (_634 * 1.6500001f));
  _906 = (mad(_862, _104, mad(_858, _103, (_854 * _102))) + _866) + (((_635 * 1.9669534e-07f) * ((float)((uint)((uint)(((int)((uint)((uint)(_890)) * (uint)(-1964877855))) & 16777215))))) - (_635 * 1.6500001f));
  if (!or(or((!(_905 >= _828)), (!(_905 <= _829))), (!(_906 <= _829)))) {
    _917 = and((_879 >= -1.0f), and((_879 <= 1.0f), (_906 >= _828)));
    _926 = select(_917, _905, _847);
    _927 = select(_917, _906, _848);
    _928 = select(_917, _879, _849);
    _929 = select(_917, 5e-06f, _850);
    _930 = select(_917, 1, _851);
    _931 = select(_917, 1, _851);
    _932 = select(_917, 0, _851);
  } else {
    _926 = _847;
    _927 = _848;
    _928 = _849;
    _929 = _850;
    _930 = _851;
    _931 = _851;
    _932 = _851;
  }
  _933 = (_931 == 0);
  [branch]
  if (_933) {
    _936 = _shadowSizeAndInvSize.y;
    _937 = _shadowSizeAndInvSize.z;
    _938 = _shadowSizeAndInvSize.w;
    _939 = _102 + _106;
    _940 = _103 + _107;
    _941 = _104 + _109;
    _943 = _staticShadowPosition[1].x;
    _944 = _staticShadowPosition[1].y;
    _945 = _staticShadowPosition[1].z;
    _946 = _939 - _943;
    _947 = _940 - _944;
    _948 = _941 - _945;
    _950 = _shadowProjRelativeTexScale[1][0].x;
    _951 = _shadowProjRelativeTexScale[1][1].x;
    _952 = _shadowProjRelativeTexScale[1][2].x;
    _954 = _shadowProjRelativeTexScale[1][0].y;
    _955 = _shadowProjRelativeTexScale[1][1].y;
    _956 = _shadowProjRelativeTexScale[1][2].y;
    _958 = _shadowProjRelativeTexScale[1][0].z;
    _959 = _shadowProjRelativeTexScale[1][1].z;
    _960 = _shadowProjRelativeTexScale[1][2].z;
    _962 = _shadowProjRelativeTexScale[1][0].w;
    _963 = _shadowProjRelativeTexScale[1][1].w;
    _964 = _shadowProjRelativeTexScale[1][2].w;
    _976 = mad(_960, _948, mad(_956, _947, (_952 * _946))) + _964;
    if (_800) {
      _987 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_798)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_798)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_798)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_790))));
    } else {
      _987 = _790;
    }
    _988 = _937 * 2.0f;
    _989 = _938 * 2.0f;
    _996 = _937 * 2.3841858e-07f;
    _998 = _938 * 2.3841858e-07f;
    _1002 = (mad(_958, _948, mad(_954, _947, (_950 * _946))) + _962) + ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(48271))) & 16777215)))) * _996) - _988);
    _1003 = (mad(_959, _948, mad(_955, _947, (_951 * _946))) + _963) + ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(-1964877855))) & 16777215)))) * _998) - _989);
    _1004 = 2.0f / _936;
    _1005 = 1.0f - _1004;
    if (!or(or((!(_1002 >= _1004)), (!(_1002 <= _1005))), (!(_1003 <= _1005)))) {
      _1016 = and((_976 >= 0.0001f), and((_976 <= 1.0f), (_1003 >= _1004)));
      _1024 = select(_1016, _1002, _926);
      _1025 = select(_1016, _1003, _927);
      _1026 = select(_1016, _976, _928);
      _1027 = select(_1016, 0.0002f, _929);
      _1028 = select(_1016, 1, _930);
      _1029 = select(_1016, 1, _932);
    } else {
      _1024 = _926;
      _1025 = _927;
      _1026 = _928;
      _1027 = _929;
      _1028 = _930;
      _1029 = _932;
    }
    _1031 = _staticShadowPosition[0].x;
    _1032 = _staticShadowPosition[0].y;
    _1033 = _staticShadowPosition[0].z;
    _1034 = _939 - _1031;
    _1035 = _940 - _1032;
    _1036 = _941 - _1033;
    _1038 = _shadowProjRelativeTexScale[0][0].x;
    _1039 = _shadowProjRelativeTexScale[0][1].x;
    _1040 = _shadowProjRelativeTexScale[0][2].x;
    _1042 = _shadowProjRelativeTexScale[0][0].y;
    _1043 = _shadowProjRelativeTexScale[0][1].y;
    _1044 = _shadowProjRelativeTexScale[0][2].y;
    _1046 = _shadowProjRelativeTexScale[0][0].z;
    _1047 = _shadowProjRelativeTexScale[0][1].z;
    _1048 = _shadowProjRelativeTexScale[0][2].z;
    _1050 = _shadowProjRelativeTexScale[0][0].w;
    _1051 = _shadowProjRelativeTexScale[0][1].w;
    _1052 = _shadowProjRelativeTexScale[0][2].w;
    _1064 = mad(_1048, _1036, mad(_1044, _1035, (_1040 * _1034))) + _1052;
    if (_800) {
      _1075 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_798)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_798)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_798)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_790))));
    } else {
      _1075 = _790;
    }
    _1086 = (mad(_1046, _1036, mad(_1042, _1035, (_1038 * _1034))) + _1050) + ((((float)((uint)((uint)(((int)((uint)((uint)(_1075)) * (uint)(48271))) & 16777215)))) * _996) - _988);
    _1087 = (mad(_1047, _1036, mad(_1043, _1035, (_1039 * _1034))) + _1051) + ((((float)((uint)((uint)(((int)((uint)((uint)(_1075)) * (uint)(-1964877855))) & 16777215)))) * _998) - _989);
    if (!or(or((!(_1086 >= _1004)), (!(_1086 <= _1005))), (!(_1087 <= _1005)))) {
      _1098 = and((_1064 >= 0.0001f), and((_1064 <= 1.0f), (_1087 >= _1004)));
      _1106 = select(_1098, _1086, _1024);
      _1107 = select(_1098, _1087, _1025);
      _1108 = select(_1098, _1064, _1026);
      _1109 = select(_1098, 0.0002f, _1027);
      _1110 = select(_1098, 1, _1028);
      _1111 = select(_1098, 0, _1029);
    } else {
      _1106 = _1024;
      _1107 = _1025;
      _1108 = _1026;
      _1109 = _1027;
      _1110 = _1028;
      _1111 = _1029;
    }
  } else {
    _1106 = _926;
    _1107 = _927;
    _1108 = _928;
    _1109 = _929;
    _1110 = _930;
    _1111 = _932;
  }
  [branch]
  if (!(_1110 == 0)) {
    _1114 = _1108 - _1109;
    _1115 = (float)((uint)((uint)(_1111)));
    if (_933) {
      // [sem: expr_sat]
      _1130 = saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1106, _1107, _1115), _1114)).x));
    } else {
      // [sem: expr_sat]
      _1130 = saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1106, _1107, _1115), _1114)).x));
    }
  } else {
    _1130 = 1.0f;  // [sem: expr_sat]
  }
  _1132 = _terrainShadowProjRelativeTexScale[0].x;
  _1133 = _terrainShadowProjRelativeTexScale[1].x;
  _1134 = _terrainShadowProjRelativeTexScale[2].x;
  _1136 = _terrainShadowProjRelativeTexScale[0].y;
  _1137 = _terrainShadowProjRelativeTexScale[1].y;
  _1138 = _terrainShadowProjRelativeTexScale[2].y;
  _1140 = _terrainShadowProjRelativeTexScale[0].z;
  _1141 = _terrainShadowProjRelativeTexScale[1].z;
  _1142 = _terrainShadowProjRelativeTexScale[2].z;
  _1144 = _terrainShadowProjRelativeTexScale[0].w;
  _1145 = _terrainShadowProjRelativeTexScale[1].w;
  _1146 = _terrainShadowProjRelativeTexScale[2].w;
  _1150 = mad(_1140, _104, mad(_1136, _103, (_1132 * _102))) + _1144;
  _1154 = mad(_1141, _104, mad(_1137, _103, (_1133 * _102))) + _1145;
  _1158 = mad(_1142, _104, mad(_1138, _103, (_1134 * _102))) + _1146;
  if (saturate(_1150) == _1150) {
    if (and((_1158 >= 0.0001f), and((_1158 <= 1.0f), (saturate(_1154) == _1154)))) {
      _1173 = frac((_1150 * 1024.0f) + -0.5f);
      _1177 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_1150, _1154));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
      _1182 = _1158 + -0.005f;
      _1187 = select((_1177.w > _1182), 1.0f, 0.0f);
      _1189 = select((_1177.x > _1182), 1.0f, 0.0f);
      _1196 = ((select((_1177.z > _1182), 1.0f, 0.0f) - _1187) * _1173) + _1187;
      // [sem: expr_sat]
      _1202 = saturate((((((select((_1177.y > _1182), 1.0f, 0.0f) - _1189) * _1173) + _1189) - _1196) * frac((_1154 * 1024.0f) + -0.5f)) + _1196);
    } else {
      _1202 = 1.0f;  // [sem: expr_sat]
    }
  } else {
    _1202 = 1.0f;  // [sem: expr_sat]
  }
  _1205 = _sunDirection.y;
  _1206 = (_1205 > 0.0f);
  bool __branch_chain_1201;
  if (_1206) {
    __branch_chain_1201 = true;
  } else {
    _1209 = _moonDirection.y;
    if (_1205 > _1209) {
      __branch_chain_1201 = true;
    } else {
      __branch_chain_1201 = false;
    }
  }
  if (__branch_chain_1201) {
    _1212 = _sunDirection.x;
    _1213 = _sunDirection.z;
    _1218 = _1212;
    _1219 = _1205;
    _1220 = _1213;
  } else {
    _1215 = _moonDirection.x;
    _1216 = _moonDirection.z;
    _1218 = _1215;
    _1219 = _1209;
    _1220 = _1216;
  }
  bool __defer_1217_1225 = false;
  if (_1206) {
    __defer_1217_1225 = true;
  } else {
    _1223 = _moonDirection.y;
    if (_1205 > _1223) {
      __defer_1217_1225 = true;
    } else {
      _1259 = _precomputedAmbient7.w;
      _1261 = _underwaterLightExtinction;
      if (!(_1261 == 0.0f)) {
        _1265 = _atmosphereSeaBaseline;
        _1266 = _underwaterExtinctionStartDepth;
        _1269 = _underwaterExtinctionEndDepth;
        _1274 = saturate(((_108 - _1266) + _1265) / (_1269 - _1266));  // [sem: expr_sat]
      } else {
        _1274 = 0.0f;  // [sem: expr_sat]
      }
      _1276 = _underwatertExtinctionScale.x;
      _1281 = _exposure0.x;
      _1283 = _inverseExposureBoostMax;
      _1289 = _moonDirection.x;
      _1290 = _moonDirection.z;
      _1291 = _sunDirection.x;
      _1292 = _sunDirection.z;
      _1298 = ((exp2(((-0.0f - ((_1261 * _1274) * _1276)) / min(_1283, max(1.0f, _1281))) * 1.442695f) * _1259) * (0.5f - (dot(float3(_1291, _1205, _1292), float3(_1289, _1223, _1290)) * 0.5f)));
    }
  }
  if (__defer_1217_1225) {
    _1227 = _precomputedAmbient7.y;
    _1229 = _underwaterLightExtinction;
    if (!(_1229 == 0.0f)) {
      _1233 = _atmosphereSeaBaseline;
      _1234 = _underwaterExtinctionStartDepth;
      _1237 = _underwaterExtinctionEndDepth;
      _1242 = saturate(((_108 - _1234) + _1233) / (_1237 - _1234));  // [sem: expr_sat]
    } else {
      _1242 = 0.0f;  // [sem: expr_sat]
    }
    _1244 = _underwatertExtinctionScale.x;
    _1249 = _exposure0.x;
    _1251 = _inverseExposureBoostMax;
    _1298 = (exp2(((-0.0f - ((_1229 * _1242) * _1244)) / min(_1251, max(1.0f, _1249))) * 1.442695f) * _1227);
  }
  _1300 = _earthRadius;
  _1301 = _1300 + _111;
  _1307 = sqrt(((_112 * _112) + (_110 * _110)) + (_1301 * _1301));
  _1312 = dot(float3((_110 / _1307), (_1301 / _1307), (_112 / _1307)), float3(_1218, _1219, _1220));
  _1314 = _atmosphereThickness;
  _1318 = min(max(((_1307 - _1300) / _1314), 16.0f), (_1314 + -16.0f));
  _1326 = max(_1318, 0.0f);
  _1333 = (-0.0f - sqrt((_1326 + (_1300 * 2.0f)) * _1326)) / (_1326 + _1300);
  if (_1312 > _1333) {
    _1356 = ((exp2(log2(saturate((_1312 - _1333) / (1.0f - _1333))) * 0.2f) * 0.4921875f) + 0.50390625f);
  } else {
    _1356 = ((exp2(log2(saturate((_1333 - _1312) / (_1333 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
  }
  // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
  _1361 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_1318 + -16.0f) / (_1314 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _1356), 0.0f);
  _1365 = _rayleighScatteringColor;
  _1378 = _mieAerosolDensity;
  _1379 = _mieAerosolAbsorption;
  _1383 = ((_1361.y * 2e-05f) * _1378) * (_1379 + 1.0f);
  _1385 = _ozoneRatio;
  _1401 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_1365)) >> 16) & 255)))) * 1.9607843e-07f) + (_1385 * 2.0556001e-06f)) * _1361.x) + _1383) * -1.442695f);
  _1402 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_1365)) >> 8) & 255)))) * 1.9607843e-07f) + (_1385 * 4.9788005e-06f)) * _1361.x) + _1383) * -1.442695f);
  _1403 = exp2(((((_1385 * 2.1360002e-07f) + (((float)((uint)((uint)(_1365 & 255)))) * 1.9607843e-07f)) * _1361.x) + _1383) * -1.442695f);
  _1422 = sqrt((_102 * _102) + (_104 * _104));
  _1424 = _cloudAltitude;
  _1429 = _1424 - (max(((_1422 * _1422) + -400000.0f), 0.0f) * 1e-06f);
  _1437 = _cloudThickness;
  _1441 = (_1437 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_1219 > 0.0f))) - (int)((int)(uint)((int)(_1219 < 0.0f)))))) * 0.5f))) + _1429;
  if (_111 < _1429) {
    _1444 = dot(float3(0.0f, 1.0f, 0.0f), float3(_1218, _1219, _1220));
    _1450 = select((abs(_1444) < 1e-08f), 1e+08f, ((_1441 - dot(float3(0.0f, 1.0f, 0.0f), float3(_110, _111, _112))) / _1444));
    _1456 = ((_1450 * _1218) + _110);
    _1457 = _1441;
    _1458 = ((_1450 * _1220) + _112);
  } else {
    _1456 = _110;
    _1457 = _111;
    _1458 = _112;
  }
  _1471 = _cloudScatteringCoefficient;
  _1472 = _distanceScale;
  _1480 = saturate(abs(_1219) * 4.0f);  // [sem: expr_sat]
  _1482 = (_1480 * _1480) * exp2(((_1472 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3((((_1456 - _106) * 5e-05f) + 0.5f), ((_1457 - _1424) / _1437), (((_1458 - _109) * 5e-05f) + 0.5f)), 0.0f)).x)) * (_1471 / _1472));
  _1489 = ((1.0f - _1482) * saturate(((_111 - _1424) - _1437) * 0.1f)) + _1482;
  _1491 = _cubemapViewPosRelative.w;
  _1493 = _1491 * (_1298 * min(_1130, _1202));
  _1495 = (_1493 * (((_1402 * 0.33951f) + (_1401 * 0.61312f)) + (_1403 * 0.04737f))) * _1489;
  _1497 = (_1493 * (((_1402 * 0.91636f) + (_1401 * 0.0702f)) + (_1403 * 0.01345f))) * _1489;
  _1499 = (_1493 * (((_1402 * 0.10958f) + (_1401 * 0.02062f)) + (_1403 * 0.8698f))) * _1489;
  _1501 = 0;
  while(true) {
    _1503 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1501) + (int)(20)))];
    _1504 = _1503.x;
    _1505 = _1503.y;
    _1506 = _1503.z;
    _1507 = _1503.w;
    _1521 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
    _1522 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
    _1523 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
    _1531 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1501) + (int)(36)))];
    _1532 = _1531.x;
    _1533 = _1531.y;
    _1534 = _1531.z;
    _1541 = (int)(floor(((_1521 + _102) * _1507) + _1532));
    _1542 = (int)(floor(((_1522 + _103) * _1507) + _1533));
    _1543 = (int)(floor(((_1523 + _104) * _1507) + _1534));
    if (!and(and(and(((int)_1541 >= (int)((int)(_1504 + -63.0f))), ((int)_1541 < (int)((int)(_1504 + 63.0f)))), and(((int)_1542 >= (int)((int)(_1505 + -31.0f))), ((int)_1542 < (int)((int)(_1505 + 31.0f))))), and(((int)_1543 >= (int)((int)(_1506 + -63.0f))), ((int)_1543 < (int)((int)(_1506 + 63.0f)))))) {
      _1556 = (int)(_1501) + (int)(1);
      if ((uint)_1556 < (uint)8) {
        _1501 = _1556;
        continue;
      } else {
        _1559 = -10000;
      }
    } else {
      _1559 = _1501;
    }
    break;
    break;
  }
  if ((uint)_1559 < (uint)3) {
    _1563 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.x;
    _1564 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.y;
    _1565 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.z;
    _1570 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x;
    _1571 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y;
    _1572 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z;
    _1573 = (_1563 * _102) + _1570;
    _1574 = (_1564 * _103) + _1571;
    _1575 = (_1565 * _104) + _1572;
    _1579 = 1.0f / ((float)((uint)((uint)(1) << (_1559 & 31))));
    _1580 = _1573 * _1579;
    _1581 = _1574 * _1579;
    _1583 = frac(_1575 * _1579);
    _1592 = ((((float)((uint)((uint)((uint)(_1559)) * (uint)(66)))) + 1.0f) + ((select((_1583 < 0.0f), 1.0f, 0.0f) + _1583) * 64.0f)) * 0.003787879f;
    // [sem: _3__36__0__1__g_indirectCacheVoxels_sampleLod]
    _1595 = __3__36__0__1__g_indirectCacheVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1580, _1581, _1592), 0.0f);
    // [sem: _3__36__0__1__g_indirectCacheChromaVoxels_sampleLod]
    _1601 = __3__36__0__1__g_indirectCacheChromaVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1580, _1581, _1592), 0.0f);
    _1617 = (max(0.0f, ((sqrt(((_1595.y * _1595.y) + (_1595.z * _1595.z)) + (_1595.w * _1595.w)) * 1.0233277f) + (_1595.x * 0.88622755f))) * 1.3333309f) - (_1601.y * 0.5f);
    _1620 = _1617 - (_1601.x * 0.5f);
    _1622 = max(0.0f, (_1620 + _1601.x));
    _1623 = max(0.0f, (_1617 + _1601.y));
    _1624 = max(0.0f, _1620);
    [branch]
    if (and((_1601.z == 0.0f), and(and((_1622 == 0.0f), (_1623 == 0.0f)), (_1624 == 0.0f)))) {
      _1634 = min((int)(3), (int)(((int)(_1559) + (int)(1))));
      if ((uint)_1634 < (uint)8) {
        _1638 = _1634;
        while(true) {
          _1640 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_1638)) + (uint)(20)))];
          _1641 = _1640.x;
          _1642 = _1640.y;
          _1643 = _1640.z;
          _1644 = _1640.w;
          _1658 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
          _1659 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
          _1660 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
          _1668 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_1638)) + (uint)(36)))];
          _1669 = _1668.x;
          _1670 = _1668.y;
          _1671 = _1668.z;
          _1678 = (int)(floor(((_1658 + _102) * _1644) + _1669));
          _1679 = (int)(floor(((_1659 + _103) * _1644) + _1670));
          _1680 = (int)(floor(((_1660 + _104) * _1644) + _1671));
          if (!and(and(and(((int)_1678 >= (int)((int)(_1641 + -63.0f))), ((int)_1678 < (int)((int)(_1641 + 63.0f)))), and(((int)_1679 >= (int)((int)(_1642 + -31.0f))), ((int)_1679 < (int)((int)(_1642 + 31.0f))))), and(((int)_1680 >= (int)((int)(_1643 + -63.0f))), ((int)_1680 < (int)((int)(_1643 + 63.0f)))))) {
            _1693 = (int)(_1638) + (int)(1);
            if ((uint)_1693 < (uint)8) {
              _1638 = _1693;
              continue;
            } else {
              _1696 = -10000;
            }
          } else {
            _1696 = _1638;
          }
          _1698 = _1696;
          break;
        }
      } else {
        _1698 = -10000;
      }
      if ((uint)_1698 < (uint)4) {
        _1704 = 1.0f / ((float)((uint)((uint)(1) << (_1698 & 31))));
        _1705 = _1704 * _1573;
        _1706 = _1704 * _1574;
        _1708 = frac(_1704 * _1575);
        _1717 = ((((float)((uint)((uint)((uint)(_1698)) * (uint)(66)))) + 1.0f) + ((select((_1708 < 0.0f), 1.0f, 0.0f) + _1708) * 64.0f)) * 0.003787879f;
        // [sem: _3__36__0__1__g_indirectCacheVoxels_sampleLod]
        _1718 = __3__36__0__1__g_indirectCacheVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1705, _1706, _1717), 0.0f);
        // [sem: _3__36__0__1__g_indirectCacheChromaVoxels_sampleLod]
        _1723 = __3__36__0__1__g_indirectCacheChromaVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1705, _1706, _1717), 0.0f);
        _1739 = (max(0.0f, ((sqrt(((_1718.y * _1718.y) + (_1718.z * _1718.z)) + (_1718.w * _1718.w)) * 1.0233277f) + (_1718.x * 0.88622755f))) * 1.3333309f) - (_1723.y * 0.5f);
        _1742 = _1739 - (_1723.x * 0.5f);
        _1744 = max(0.0f, (_1742 + _1723.x));
        _1745 = max(0.0f, (_1739 + _1723.y));
        _1746 = max(0.0f, _1742);
        if (and((_1723.z == 0.0f), and(and((_1744 == 0.0f), (_1745 == 0.0f)), (_1746 == 0.0f)))) {
          _1756 = 3;
          while(true) {
            _1758 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1756) + (int)(20)))];
            _1759 = _1758.x;
            _1760 = _1758.y;
            _1761 = _1758.z;
            _1762 = _1758.w;
            _1776 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
            _1777 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
            _1778 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
            _1786 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1756) + (int)(36)))];
            _1787 = _1786.x;
            _1788 = _1786.y;
            _1789 = _1786.z;
            _1796 = (int)(floor(((_1776 + _102) * _1762) + _1787));
            _1797 = (int)(floor(((_1777 + _103) * _1762) + _1788));
            _1798 = (int)(floor(((_1778 + _104) * _1762) + _1789));
            if (!and(and(and(((int)_1796 >= (int)((int)(_1759 + -63.0f))), ((int)_1796 < (int)((int)(_1759 + 63.0f)))), and(((int)_1797 >= (int)((int)(_1760 + -31.0f))), ((int)_1797 < (int)((int)(_1760 + 31.0f))))), and(((int)_1798 >= (int)((int)(_1761 + -63.0f))), ((int)_1798 < (int)((int)(_1761 + 63.0f)))))) {
              _1811 = (int)(_1756) + (int)(1);
              if ((uint)_1811 < (uint)8) {
                _1756 = _1811;
                continue;
              } else {
                _1814 = -10000;
              }
            } else {
              _1814 = _1756;
            }
            break;
            break;
          }
          _1818 = 1.0f / ((float)((uint)((uint)(1) << (_1814 & 31))));
          _1819 = _1818 * _1573;
          _1820 = _1818 * _1574;
          _1822 = frac(_1818 * _1575);
          _1831 = ((((float)((uint)((uint)((uint)(_1814)) * (uint)(66)))) + 1.0f) + ((select((_1822 < 0.0f), 1.0f, 0.0f) + _1822) * 64.0f)) * 0.003787879f;
          // [sem: _3__36__0__1__g_indirectCacheVoxels_sampleLod]
          _1832 = __3__36__0__1__g_indirectCacheVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1819, _1820, _1831), 0.0f);
          // [sem: _3__36__0__1__g_indirectCacheChromaVoxels_sampleLod]
          _1837 = __3__36__0__1__g_indirectCacheChromaVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1819, _1820, _1831), 0.0f);
          _1853 = (max(0.0f, ((sqrt(((_1832.y * _1832.y) + (_1832.z * _1832.z)) + (_1832.w * _1832.w)) * 1.0233277f) + (_1832.x * 0.88622755f))) * 1.3333309f) - (_1837.y * 0.5f);
          _1856 = _1853 - (_1837.x * 0.5f);
          _1862 = max(0.0f, (_1856 + _1837.x));
          _1863 = max(0.0f, (_1853 + _1837.y));
          _1864 = max(0.0f, _1856);
          _1865 = _1837.z;
        } else {
          _1862 = _1744;
          _1863 = _1745;
          _1864 = _1746;
          _1865 = _1723.z;
        }
      } else {
        _1862 = _1622;
        _1863 = _1623;
        _1864 = _1624;
        _1865 = _1601.z;
      }
    } else {
      _1862 = _1622;
      _1863 = _1623;
      _1864 = _1624;
      _1865 = _1601.z;
    }
    _1866 = max(0.01f, _1865);
    _1877 = ((_1862 / _1866) * 3.1415927f);
    _1878 = ((_1863 / _1866) * 3.1415927f);
    _1879 = ((_1864 / _1866) * 3.1415927f);
    _1880 = saturate((_353 + -64.0f) * 0.0078125f);  // [sem: expr_sat]
  } else {
    _1877 = 0.0f;
    _1878 = 0.0f;
    _1879 = 0.0f;
    _1880 = 1.0f;  // [sem: expr_sat]
  }
  _1882 = _precomputedAmbient0.x;
  _1883 = _precomputedAmbient0.y;
  _1884 = _precomputedAmbient0.z;
  _1885 = _precomputedAmbient0.w;
  _1887 = _precomputedAmbient1.x;
  _1888 = _precomputedAmbient1.y;
  _1889 = _precomputedAmbient1.z;
  _1890 = _precomputedAmbient1.w;
  _1892 = _precomputedAmbient2.x;
  _1893 = _precomputedAmbient2.y;
  _1894 = _precomputedAmbient2.z;
  _1895 = _precomputedAmbient2.w;
  _1897 = _precomputedAmbient3.x;
  _1898 = _precomputedAmbient3.y;
  _1899 = _precomputedAmbient3.z;
  _1900 = _precomputedAmbient3.w;
  _1902 = _precomputedAmbient4.x;
  _1903 = _precomputedAmbient4.y;
  _1904 = _precomputedAmbient4.z;
  _1905 = _precomputedAmbient4.w;
  _1907 = _precomputedAmbient5.x;
  _1908 = _precomputedAmbient5.y;
  _1909 = _precomputedAmbient5.z;
  _1910 = _precomputedAmbient5.w;
  _1912 = _precomputedAmbient6.x;
  _1913 = _precomputedAmbient6.y;
  _1914 = _precomputedAmbient6.z;
  _1918 = _231 * -1.0233277f;
  _1919 = _232 * 1.0233277f;
  _1920 = _230 * -1.0233277f;
  _1922 = (_230 * 0.8580852f) * _231;
  _1923 = _232 * -0.8580852f;
  _1924 = _1923 * _231;
  _1927 = ((_232 * _232) * 0.74312484f) + -0.24770829f;
  _1928 = _1923 * _230;
  _1929 = ((_230 * _230) - (_231 * _231)) * 0.4290426f;
  _1957 = _102 - (_505 + (_238 * (_565 - _505)));
  _1958 = _103 - (_506 + (_238 * (_566 - _506)));
  _1959 = _104 - (_507 + (_238 * (_567 - _507)));
  _1965 = sqrt(((_1958 * _1958) + (_1957 * _1957)) + (_1959 * _1959));
  if (_261 > 5000.0f) {
    _1983 = (((saturate(max((_261 + -5000.0f), 0.0f) * 0.001f) * 10.0f) * exp2(log2(frac(sin(dot(float2(_62, _64), float2(127.1f, 311.7f))) * 437.545f)) * 0.45454544f)) + _1965);
  } else {
    _1983 = _1965;
  }
  if (_237) {
    _1994 = ((saturate(_1983 * 10.0f) * ((_233 - _1983) + ((_1983 - _233) * ((float)((bool)(_138)))))) + _1983);
  } else {
    _1994 = _1983;
  }
  _1995 = _1994 * 2.0f;
  _2005 = -0.0f - max(1e-05f, ((_1995 * _614) / _1994));
  _2006 = -0.0f - max(1e-05f, ((_1995 * _615) / _1994));
  _2007 = -0.0f - max(1e-05f, ((_1995 * _616) / _1994));
  _2008 = _1994 * 1.442695f;
  _2022 = max(1e-05f, _1994) * -1.442695f;
  _2026 = exp2(_2022 * _614);
  _2027 = exp2(_2022 * _615);
  _2028 = exp2(_2022 * _616);
  _2038 = _1218 + _263;
  _2039 = _1219 + _264;
  _2040 = _1220 + _265;
  _2042 = rsqrt(dot(float3(_2038, _2039, _2040), float3(_2038, _2039, _2040)));  // [sem: invLength]
  _2043 = _2042 * _2038;
  _2044 = _2042 * _2039;
  _2045 = _2042 * _2040;
  _2046 = dot(float3(_230, _231, _232), float3(_1218, _1219, _1220));
  _2047 = dot(float3(_230, _231, _232), float3(_2043, _2044, _2045));
  _2049 = dot(float3(_363, _364, _365), float3(_1218, _1219, _1220));
  _2051 = (_2049 * _2049) + 1.0f;
  _2052 = _2049 * 0.5f;
  _2065 = max(((_2051 / exp2(log2(1.0625f - _2052) * 1.5f)) * 0.054257367f), ((_2051 / exp2(log2(_2052 + 1.0625f) * 1.5f)) * 0.054257367f));
  _2068 = saturate(1.0f - saturate(dot(float3(_263, _264, _265), float3(_2043, _2044, _2045))));  // [sem: expr_sat]
  _2069 = _2068 * _2068;
  _2071 = (_2069 * _2069) * _2068;
  _2079 = (((dot(float3(_263, _264, _265), float3(_1218, _1219, _1220)) * 0.5f) + 0.5f) * _1994) + _1994;
  _2089 = -0.0f - max(1e-05f, ((_2079 * _614) / _1994));
  _2090 = -0.0f - max(1e-05f, ((_2079 * _615) / _1994));
  _2091 = -0.0f - max(1e-05f, ((_2079 * _616) / _1994));
  _2117 = (_266 * 0.9996f) + 0.0004f;
  _2126 = 1.0f - ((_2047 * _2047) * 0.9999998f);
  _2139 = -0.0f - min(0.0f, (-0.0f - ((((_629 * 0.2572201f) * (((max(0.0f, ((dot(float4(_1922, _1924, _1927, _1928), float4(_1887, _1888, _1889, _1890)) + dot(float4(0.88622755f, _1918, _1919, _1920), float4(_1882, _1883, _1884, _1885))) + (_1912 * _1929))) - _1877) * _1880) + _1877)) * ((exp2(_2008 * _2005) + -1.0f) / _2005)) + (((_1495 * _629) * _2065) * ((exp2(_2008 * _2089) + -1.0f) / _2089)))));
  _2140 = -0.0f - min(0.0f, (-0.0f - ((((_630 * 0.2572201f) * (((max(0.0f, ((dot(float4(0.88622755f, _1918, _1919, _1920), float4(_1892, _1893, _1894, _1895)) + (_1913 * _1929)) + dot(float4(_1922, _1924, _1927, _1928), float4(_1897, _1898, _1899, _1900)))) - _1878) * _1880) + _1878)) * ((exp2(_2008 * _2006) + -1.0f) / _2006)) + (((_1497 * _630) * _2065) * ((exp2(_2008 * _2090) + -1.0f) / _2090)))));
  _2141 = -0.0f - min(0.0f, (-0.0f - ((((_631 * 0.2572201f) * (((max(0.0f, ((dot(float4(0.88622755f, _1918, _1919, _1920), float4(_1902, _1903, _1904, _1905)) + (_1914 * _1929)) + dot(float4(_1922, _1924, _1927, _1928), float4(_1907, _1908, _1909, _1910)))) - _1879) * _1880) + _1879)) * ((exp2(_2008 * _2007) + -1.0f) / _2007)) + (((_1499 * _631) * _2065) * ((exp2(_2008 * _2091) + -1.0f) / _2091)))));
  _2143 = -0.0f - (saturate(_2046) * max((((0.5f / ((((_2046 * 0.9996f) + 0.0004f) * _266) + (_2046 * _2117))) * (lerp(_2071, 1.0f, 0.04f))) * (5.0929575e-08f / (_2126 * _2126))), 0.0f));
  _2147 = min(0.0f, (_1495 * _2143));
  _2148 = min(0.0f, (_1497 * _2143));
  _2149 = min(0.0f, (_1499 * _2143));
  _2150 = -0.0f - _2147;
  _2151 = -0.0f - _2148;
  _2152 = -0.0f - _2149;
  if (_252) {
    _2154 = (_231 < 0.0f);
    _2158 = select(_2154, (-0.0f - _230), _230);
    _2159 = select(_2154, (-0.0f - _231), _231);
    _2160 = select(_2154, (-0.0f - _232), _232);
    _2161 = (_154 < 0.0f);
    _2165 = select(_2161, (-0.0f - _153), _153);
    _2166 = select(_2161, (-0.0f - _154), _154);
    _2167 = select(_2161, (-0.0f - _155), _155);
    _2168 = -0.0f - _1218;
    _2169 = -0.0f - _1219;
    _2170 = -0.0f - _1220;
    _2171 = dot(float3(_2168, _2169, _2170), float3(_2158, _2159, _2160));
    _2175 = 1.0f - ((1.0f - (_2171 * _2171)) * 0.5627814f);
    _2176 = (_2175 >= 0.0f);
    _2177 = _1218 * -0.7501876f;
    _2178 = _1219 * -0.7501876f;
    _2179 = _1220 * -0.7501876f;
    _2182 = (_2171 * 0.7501876f) + sqrt(_2175);
    _2189 = select(_2176, (_2177 - (_2182 * _2158)), 0.0f);
    _2190 = select(_2176, (_2178 - (_2182 * _2159)), 0.0f);
    _2191 = select(_2176, (_2179 - (_2182 * _2160)), 0.0f);
    _2194 = dot(float3(_2168, _2169, _2170), float3(_2165, _2166, _2167));
    _2198 = 1.0f - ((1.0f - (_2194 * _2194)) * 0.5627814f);
    _2199 = (_2198 >= 0.0f);
    _2202 = (_2194 * 0.7501876f) + sqrt(_2198);
    _2209 = select(_2199, (_2177 - (_2202 * _2165)), 0.0f);
    _2210 = select(_2199, (_2178 - (_2202 * _2166)), 0.0f);
    _2211 = select(_2199, (_2179 - (_2202 * _2167)), 0.0f);
    _2214 = -0.0f - rsqrt(dot(float3(_2189, _2190, _2191), float3(_2189, _2190, _2191)));
    _2215 = _2189 * _2214;
    _2216 = _2190 * _2214;
    _2217 = _2191 * _2214;
    _2218 = -0.0f - rsqrt(dot(float3(_2209, _2210, _2211), float3(_2209, _2210, _2211)));
    _2219 = _2209 * _2218;
    _2220 = _2210 * _2218;
    _2221 = _2211 * _2218;
    _2224 = (_2220 * _1220) - (_2221 * _1219);
    _2227 = (_2221 * _1218) - (_2219 * _1220);
    _2230 = (_2219 * _1219) - (_2220 * _1218);
    _2233 = min(max(dot(float3(_2219, _2220, _2221), float3(_1218, _1219, _1220)), -0.999f), 1.0f);
    _2243 = dot(float3(_2224, _2227, _2230), float3(_2215, _2216, _2217));
    _2247 = _2233 + 1.0f;
    _2253 = ((((_2224 * _2243) / _2247) + (_2233 * _2215)) - (_2230 * _2216)) + (_2227 * _2217);
    _2256 = ((((_2227 * _2243) / _2247) + (_2233 * _2216)) - (_2224 * _2217)) + (_2230 * _2215);
    _2259 = (((_2233 * _2217) - (_2227 * _2215)) + (_2224 * _2216)) + ((_2230 * _2243) / _2247);
    _2261 = rsqrt(dot(float3(_2253, _2256, _2259), float3(_2253, _2256, _2259)));  // [sem: invLength]
    _2266 = saturate(dot(float3(_363, _364, _365), float3((_2253 * _2261), (_2256 * _2261), (_2259 * _2261))));  // [sem: expr_sat]
    _2269 = saturate((_1219 + -0.02f) * 7.692307f);  // [sem: expr_sat]
    _2276 = saturate((_2266 + -0.992f) * 133.33347f);  // [sem: expr_sat]
    _2281 = saturate((_2266 + -0.9f) * 10.869564f);  // [sem: expr_sat]
    _2286 = saturate((_2266 + -0.82f) * 6.249999f);  // [sem: expr_sat]
    _2300 = ((_2269 * _2269) * (3.0f - (_2269 * 2.0f))) * (((((_2281 * _2281) * 0.012f) * (3.0f - (_2281 * 2.0f))) + (((_2276 * _2276) * 0.075f) * (3.0f - (_2276 * 2.0f)))) + (((_2286 * _2286) * 0.025f) * (3.0f - (_2286 * 2.0f))));
    _2305 = (_2300 * _1495);
    _2306 = (_2300 * _1497);
    _2307 = (_2300 * _1499);
  } else {
    _2305 = 0.0f;
    _2306 = 0.0f;
    _2307 = 0.0f;
  }
  _2308 = _2147 * -20.0f;
  _2309 = _2148 * -20.0f;
  _2310 = _2149 * -20.0f;
  _2311 = select(_236, _2308, _2150);
  _2312 = select(_236, _2309, _2151);
  _2313 = select(_236, _2310, _2152);
  if (_236) {
    _2316 = _tiledRadianceCacheParams.x;
    _2324 = asint(__3__37__0__0__g_structureCounterBuffer.Load(4));
    _2331 = _exposure2.x;
    _2333 = ((int)((uint)(_2316))) & 31;
    // [sem: _3__36__0__0__g_manyLightsHitData_load]
    _2337 = __3__36__0__0__g_manyLightsHitData.Load(int3(((int)((int)(_327 * TEXCOORD.x)) >> _2333), ((int)((int)(_328 * TEXCOORD.y)) >> _2333), 0));
    _2344 = select((((int)(_2337.x) | (int)(_2337.y)) != 0), (((uint)((uint)(_2337.x)) >> 16) & 32767), 32767);
    if (and((_2344 != 32767), ((uint)_2344 < (uint)_2324))) {
      _2354 = __3__37__0__0__g_manyLightsDataBuffer[_2344]._position.x;
      _2355 = __3__37__0__0__g_manyLightsDataBuffer[_2344]._position.y;
      _2356 = __3__37__0__0__g_manyLightsDataBuffer[_2344]._position.z;
      _2358 = __3__37__0__0__g_manyLightsDataBuffer[_2344]._color.x;
      _2359 = __3__37__0__0__g_manyLightsDataBuffer[_2344]._color.y;
      _2360 = __3__37__0__0__g_manyLightsDataBuffer[_2344]._color.z;
      _2361 = __3__37__0__0__g_manyLightsDataBuffer[_2344]._color.w;
      _2363 = __3__37__0__0__g_manyLightsDataBuffer[_2344]._up.x;
      _2364 = __3__37__0__0__g_manyLightsDataBuffer[_2344]._up.y;
      _2366 = __3__37__0__0__g_manyLightsDataBuffer[_2344]._look.x;
      _2367 = __3__37__0__0__g_manyLightsDataBuffer[_2344]._look.y;
      _2368 = _2354 - _102;
      _2369 = _2355 - _103;
      _2370 = _2356 - _104;
      _2376 = sqrt(((_2368 * _2368) + (_2369 * _2369)) + (_2370 * _2370));
      _2377 = 1.0f / _2376;
      _2378 = _2377 * _2368;
      _2379 = _2377 * _2369;
      _2380 = _2377 * _2370;
      _2381 = (_2361 > 99999.0f);
      if (!_2381) {
        _2385 = _cavityParams.w;
        _2400 = min(min(512.0f, ((_2385 * 192.0f) + 128.0f)), ((((min(0.6f, ((_2385 * 0.2f) + 0.2f)) * 0.25f) / max(1e-06f, (_2331 * 8.0f))) * dot(float3(_2358, _2359, _2360), float3(0.212671f, 0.71516f, 0.072169f))) + 8.0f));
      } else {
        _2400 = _2361;
      }
      _2401 = abs(_2361);
      _2402 = _2376 * _2376;
      _2407 = select((_2401 > 99999.0f), 1.0f, (1.0f / max((_2401 * _2401), _2402)));
      _2411 = _2378 - _263;
      _2412 = _2379 - _264;
      _2413 = _2380 - _265;
      _2415 = rsqrt(dot(float3(_2411, _2412, _2413), float3(_2411, _2412, _2413)));  // [sem: invLength]
      _2416 = _2415 * _2411;
      _2417 = _2415 * _2412;
      _2418 = _2415 * _2413;
      _2419 = dot(float3(_153, _154, _155), float3(_2378, _2379, _2380));
      _2421 = saturate(dot(float3(_153, _154, _155), float3(_363, _364, _365)));  // [sem: expr_sat]
      _2423 = saturate(dot(float3(_153, _154, _155), float3(_2416, _2417, _2418)));  // [sem: expr_sat]
      if (!(_2419 <= 0.0f)) {
        _2428 = saturate(1.0f - dot(float3(_363, _364, _365), float3(_2416, _2417, _2418)));  // [sem: expr_sat]
        _2429 = _2428 * _2428;
        _2431 = (_2429 * _2429) * _2428;
        _2446 = 1.0f - ((_2423 * _2423) * 0.99f);
        _2454 = (max((((0.003183099f / (_2446 * _2446)) * (0.5f / ((((_2421 * 0.99f) + 0.010000001f) * _2419) + (_2421 * ((_2419 * 0.99f) + 0.010000001f))))) * (lerp(_2431, 1.0f, 0.04f))), 0.0f) * saturate(_2419));
      } else {
        _2454 = 0.0f;
      }
      bool __defer_2453_2463 = false;
      if ((_2381) || (and((_2376 < _2400), (dot(float3(((_2407 * _2358) * _2454), ((_2407 * _2359) * _2454), ((_2407 * _2360) * _2454)), float3(0.212671f, 0.71516f, 0.072169f)) > (_2331 * ((saturate(dot(float3(_106, _107, _109), float3(_102, _103, _104)) * 0.03125f) * 0.99f) + 0.01f)))))) {
        __defer_2453_2463 = true;
      } else {
        _2591 = _2311;
        _2592 = _2312;
        _2593 = _2313;
      }
      if (__defer_2453_2463) {
        _2472 = select(_2381, 1.0f, saturate(select(_2381, 1.0f, (1.0f / max((_2361 * _2361), _2402))))) * ((float)((bool)((((float)((uint)((uint)(_2337.x & 65535)))) * 0.01560998f) >= 1000.0f)));
        _2473 = _2472 * _2358;
        _2474 = _2472 * _2359;
        _2475 = _2472 * _2360;
        _2480 = f16tof32(((uint)(_2363 & 65535)));
        _2481 = f16tof32(((uint)((uint)((uint)(_2363)) >> 16)));
        _2482 = f16tof32(((uint)(_2364 & 65535)));
        _2483 = f16tof32(((uint)((uint)((uint)(_2364)) >> 16)));
        _2485 = rsqrt(dot(float3(_2480, _2481, _2482), float3(_2480, _2481, _2482)));  // [sem: invLength]
        _2489 = f16tof32(((uint)(_2366 & 65535)));
        _2490 = f16tof32(((uint)((uint)((uint)(_2366)) >> 16)));
        _2491 = f16tof32(((uint)(_2367 & 65535)));
        _2493 = rsqrt(dot(float3(_2489, _2490, _2491), float3(_2489, _2490, _2491)));  // [sem: invLength]
        _2494 = _2493 * _2489;
        _2495 = _2493 * _2490;
        _2496 = _2493 * _2491;
        if (!(!(_2483 >= 0.0f))) {
          _2506 = mad(_2380, (_2485 * _2482), mad(_2379, (_2485 * _2481), ((_2480 * _2378) * _2485)));
          _2509 = mad(_2380, _2496, mad(_2379, _2495, (_2494 * _2378)));
          _2517 = atan((-0.0f - _2509) / (-0.0f - _2506));
          _2520 = (_2506 > -0.0f);
          _2521 = (_2506 == -0.0f);
          _2522 = (_2509 <= -0.0f);
          _2523 = (_2509 > -0.0f);
          // [sem: _3__36__0__0__g_lightProfile_sampleLod]
          _2539 = __3__36__0__0__g_lightProfile.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((asin(dot(float3(_2378, _2379, _2380), float3(_2494, _2495, _2496))) * 0.31830987f) + 0.5f), ((abs(f16tof32(((uint)((uint)((uint)(_2367)) >> 16)))) * saturate(abs(select(and(_2521, _2522), 0.5f, select(and(_2521, _2523), -0.5f, (select(and(_2520, _2523), (_2517 + -3.1415927f), select(and(_2520, _2522), (_2517 + 3.1415927f), _2517)) * 0.31830987f)))))) + _2483)), 0.0f);
          _2545 = (_2539.x * _2473);
          _2546 = (_2539.x * _2474);
          _2547 = (_2539.x * _2475);
        } else {
          _2545 = _2473;
          _2546 = _2474;
          _2547 = _2475;
        }
        _2548 = _2378 + _263;
        _2549 = _2379 + _264;
        _2550 = _2380 + _265;
        _2552 = rsqrt(dot(float3(_2548, _2549, _2550), float3(_2548, _2549, _2550)));  // [sem: invLength]
        _2553 = _2552 * _2548;
        _2554 = _2552 * _2549;
        _2555 = _2552 * _2550;
        _2556 = dot(float3(_230, _231, _232), float3(_2378, _2379, _2380));
        _2557 = dot(float3(_230, _231, _232), float3(_2553, _2554, _2555));
        _2561 = saturate(1.0f - saturate(dot(float3(_263, _264, _265), float3(_2553, _2554, _2555))));  // [sem: expr_sat]
        _2562 = _2561 * _2561;
        _2564 = (_2562 * _2562) * _2561;
        _2576 = 1.0f - ((_2557 * _2557) * 0.9999998f);
        // [sem: expr_sat]
        _2583 = saturate(_2556) * max((((5.0929575e-08f / (_2576 * _2576)) * (0.5f / ((((_2556 * 0.9996f) + 0.0004f) * _266) + (_2556 * _2117)))) * (lerp(_2564, 1.0f, 0.04f))), 0.0f);
        _2591 = ((_2583 * _2545) + _2311);
        _2592 = ((_2583 * _2546) + _2312);
        _2593 = ((_2583 * _2547) + _2313);
      }
      _2604 = (-0.0f - min(0.0f, (-0.0f - _2591)));
      _2605 = (-0.0f - min(0.0f, (-0.0f - _2592)));
      _2606 = (-0.0f - min(0.0f, (-0.0f - _2593)));
    } else {
      _2604 = _2308;
      _2605 = _2309;
      _2606 = _2310;
    }
  } else {
    _2604 = _2150;
    _2605 = _2151;
    _2606 = _2152;
  }
  _2612 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticPointMirror, float2(_562, _563), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
  _2621 = sqrt(((_566 * _566) + (_565 * _565)) + (_567 * _567));
  _2623 = _volumeSize.z;
  _2625 = max(0.0f, (_2623 + -48.0f));
  _2626 = max(0.0f, _2621);
  if (!(_2626 <= 128.0f)) {
    if (!(_2625 <= 0.0f)) {
      _2647 = ((log2((((_2626 + -128.0f) * 0.0078125f) * (exp2(_2625 * 0.056583475f) + -1.0f)) + 1.0f) * 17.673004f) + 48.0f);
    } else {
      _2647 = 48.0f;
    }
  } else {
    _2647 = (log2((_2626 * 0.04351966f) + 1.0f) * 17.673004f);
  }
  _2648 = max(0.0f, _261);
  if (!(_2648 <= 128.0f)) {
    if (!(_2625 <= 0.0f)) {
      _2669 = ((log2((((_2648 + -128.0f) * 0.0078125f) * (exp2(_2625 * 0.056583475f) + -1.0f)) + 1.0f) * 17.673004f) + 48.0f);
    } else {
      _2669 = 48.0f;
    }
  } else {
    _2669 = (log2((_2648 * 0.04351966f) + 1.0f) * 17.673004f);
  }
  _2671 = _2669 / _2623;
  _2672 = _volumeSize.x;
  _2673 = _volumeSize.y;
  _2688 = min((1.0f - ((((float)((bool)((_327 - (_2672 * 4.0f)) > 0.0f))) + 0.5f) / _2672)), _562);
  _2689 = min((1.0f - ((((float)((bool)((_328 - (_2673 * 4.0f)) > 0.0f))) + 0.5f) / _2673)), _563);
  // [sem: _3__36__0__0__g_texFroxel_sampleLod]
  _2691 = __3__36__0__0__g_texFroxel.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_2688, _2689, (_2647 / _2623)), 0.0f);
  // [sem: _3__36__0__0__g_texFroxel_sampleLod]
  _2696 = __3__36__0__0__g_texFroxel.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_2688, _2689, _2671), 0.0f);
  _2702 = 1.0f / max(0.01f, _2696.w);  // [sem: _3__36__0__0__g_texFroxel_sampleLod_derived]
  _2706 = max(0.0f, (_2691.x - _2696.x));
  _2707 = max(0.0f, (_2691.y - _2696.y));
  _2708 = max(0.0f, (_2691.z - _2696.z));
  _2709 = _2702 * _2691.w;
  bool __defer_2668_2729 = false;
  if (_138) {
    _2730 = false;
    _2731 = _2709;
    _2732 = 0.0f;
    _2733 = 0.0f;
    _2734 = 0.0f;
    __defer_2668_2729 = true;
  } else {
    if (!(_122 == 29)) {
      if (!(_122 == 24)) {
        _2719 = (_2706 * _2702);
        _2720 = (_2707 * _2702);
        _2721 = (_2708 * _2702);
      } else {
        _2719 = 0.0f;
        _2720 = 0.0f;
        _2721 = 0.0f;
      }
      _2724 = or((_564 < 1e-07f), (_564 == 1.0f));
      _2730 = true;
      _2731 = select(_2724, 1.0f, _2709);
      _2732 = select(_2724, 0.0f, _2719);
      _2733 = select(_2724, 0.0f, _2720);
      _2734 = select(_2724, 0.0f, _2721);
      __defer_2668_2729 = true;
    } else {
      _2893 = 0.0f;
      _2894 = 0.0f;
      _2895 = 0.0f;
      _2896 = _2709;
      _2897 = false;
      _2898 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
      _2899 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
      _2900 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
      _2901 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
      _2902 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
      _2903 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
    }
  }
  if (__defer_2668_2729) {
    if (_122 == 24) {
      if (and((!(_564 == 1.0f)), (!or((_564 < 1e-07f), or((!(_261 <= 128.0f)), (!(_2621 > 128.0f))))))) {
        _2750 = (int)(saturate(_562) * _327);
        _2751 = (int)(saturate(_563) * _328);
        _2753 = _352 / max(1e-07f, _564);
        _2754 = 2.0f / _327;
        _2755 = 2.0f / _328;
        _2760 = (int)((int)((int)(_2750) % (int)(2)) << 1) + (int)(-1);
        _2763 = _2753;
        _2764 = _2753;
        _2765 = _2753;
        _2766 = 0;
        _2767 = 0;
        _2768 = 0;
        while(true) {
          _2769 = (int)(_2768) * (int)((int)((int)((int)(_2751) % (int)(2)) << 1) + (int)(-1));
          _2772 = (((float)((int)(_2769))) * _2755) + _563;
          _2778 = _nearFarProj.x;
          _2780 = _2778 / max(1e-07f, ((__3__36__0__0__g_depthHalf.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_562, _2772), 0.0f)).x));
          _2784 = abs(_2780 - _2753);
          _2785 = (_2784 < _2765);
          _2786 = select(_2785, _2784, _2765);
          _2794 = _2778 / max(1e-07f, ((__3__36__0__0__g_depthHalf.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(((((float)((int)(_2760))) * _2754) + _562), _2772), 0.0f)).x));
          _2795 = min(min(_2763, _2780), _2794);
          _2796 = max(max(_2764, _2780), _2794);
          _2798 = abs(_2794 - _2753);
          _2799 = (_2798 < _2786);
          _2801 = select(_2799, _2760, select(_2785, 0, _2766));
          _2803 = select(or(_2799, _2785), _2769, _2767);
          _2804 = (int)(_2768) + (int)(1);
          if (!(_2804 == 2)) {
            _2763 = _2795;
            _2764 = _2796;
            _2765 = select(_2799, _2798, _2786);
            _2766 = _2801;
            _2767 = _2803;
            _2768 = _2804;
            continue;
          }
          break;
          break;
        }
        if (((_2796 - _2795) / _2796) > ((max(0.0f, (_2795 + -20000.0f)) * 0.0001f) + 0.1f)) {
          _2858 = ((float)((int)(_2801)));
          _2859 = ((float)((int)(_2803)));
        } else {
          _2826 = (uint)((((float)((uint)((uint)(_2750)))) + ((float)((uint)((uint)(((int)((uint)((uint)(_665)) * (uint)(11))) & 1023))))) + (((float)((uint)((uint)(_2751)))) * _327));
          _2827 = (uint)((uint)(_2826)) >> 1;
          _2829 = (uint)((uint)(_2826)) >> 3;
          _2841 = (float)((uint)((uint)(_2826)));
          _2844 = 0.33676624f / sqrt(_2841 + -0.3f);
          _2849 = (_2844 + (_2841 * 0.7548776f)) * ((((float)((uint)((uint)(((int)((uint)((uint)(_2827)) * (uint)(-1029531031))) ^ _2829)))) * 2.3283064e-10f) + -0.5f);
          _2850 = (_2844 + (_2841 * 0.56984025f)) * ((((float)((uint)((uint)(((int)((uint)((uint)(((int)((uint)((uint)(_2827)) * (uint)(1103515245))) ^ 1)) * (uint)(1103515245))) ^ _2829)))) * 2.3283064e-10f) + -0.5f);
          _2858 = ((-0.5f - floor(_2849)) + _2849);
          _2859 = ((-0.5f - floor(_2850)) + _2850);
        }
        _2862 = (_2858 * _2754) + _562;
        _2863 = (_2859 * _2755) + _563;
        // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod]
        _2865 = __3__36__0__0__g_texSkyInscatter.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_2862, _2863), 0.0f);
        // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod]
        _2870 = __3__36__0__0__g_texSkyExtinction.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_2862, _2863), 0.0f);
        _2893 = _2732;
        _2894 = _2733;
        _2895 = _2734;
        _2896 = _2731;
        _2897 = _2730;
        _2898 = (-0.0f - min(0.0f, (-0.0f - _2865.x)));  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _2899 = (-0.0f - min(0.0f, (-0.0f - _2865.y)));  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _2900 = (-0.0f - min(0.0f, (-0.0f - _2865.z)));  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _2901 = (-0.0f - min(0.0f, (-0.0f - _2870.x)));  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        _2902 = (-0.0f - min(0.0f, (-0.0f - _2870.y)));  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        _2903 = (-0.0f - min(0.0f, (-0.0f - _2870.z)));  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
      } else {
        _2893 = _2732;
        _2894 = _2733;
        _2895 = _2734;
        _2896 = _2731;
        _2897 = _2730;
        _2898 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _2899 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _2900 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _2901 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        _2902 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        _2903 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
      }
    } else {
      _2893 = _2732;
      _2894 = _2733;
      _2895 = _2734;
      _2896 = _2731;
      _2897 = _2730;
      _2898 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
      _2899 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
      _2900 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
      _2901 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
      _2902 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
      _2903 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
    }
  }
  if (_138) {
    _2907 = saturate((_2671 + -0.75f) * 4.0f);  // [sem: expr_sat]
    _2918 = ((_2907 * (_2139 - _2706)) + _2706);
    _2919 = ((_2907 * (_2140 - _2707)) + _2707);
    _2920 = ((_2907 * (_2141 - _2708)) + _2708);
  } else {
    _2918 = _2139;
    _2919 = _2140;
    _2920 = _2141;
  }
  // RenoDX: >>> [Patch: RefractionNightInscatterAttenuation] [Version: 1.16.00]
  // Description: _2918/_2919/_2920 are the atmospheric in-scattering terms that this refraction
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
    _2918 *= _nightAtten;
    _2919 *= _nightAtten;
    _2920 *= _nightAtten;
  }
  // RenoDX: <<< [Patch: RefractionNightInscatterAttenuation]
  _2930 = (_122 == 24);
  _2935 = (int)((_562 * _327) + 0.5f);
  _2936 = (int)((_563 * _328) + 0.5f);
  [branch]
  if (_2930) {
    if (!(((((uint)(__3__36__0__0__g_sceneNormal.Load(int3(_2935, _2936, 0)))).x) & 1073741824) == 0)) {
      _2976 = exp2((saturate(_114.w) * 20.0f) + -8.0f) + -0.00390625f;  // [sem: _3__36__0__0__g_character_load_derived]
      _2977 = _2976 * select((_114.x < 0.04045f), (_114.x * 0.07739938f), exp2(log2((_114.x + 0.055f) * 0.94786733f) * 2.4f));
      _2978 = _2976 * select((_114.y < 0.04045f), (_114.y * 0.07739938f), exp2(log2((_114.y + 0.055f) * 0.94786733f) * 2.4f));
      _2979 = _2976 * select((_114.z < 0.04045f), (_114.z * 0.07739938f), exp2(log2((_114.z + 0.055f) * 0.94786733f) * 2.4f));
      _2992 = ((_2977 * 0.61312f) + (_2978 * 0.33951f)) + (_2979 * 0.04737f);
      _2993 = ((_2977 * 0.0702f) + (_2978 * 0.91636f)) + (_2979 * 0.01345f);
      _2994 = ((_2977 * 0.02062f) + (_2978 * 0.10958f)) + (_2979 * 0.8698f);
      _2995 = dot(float3(_2992, _2993, _2994), float3(0.212671f, 0.71516f, 0.072169f));
      _2998 = max(_2995, 1.0f) / max(_2995, 0.1f);
      _3003 = (_2992 * _2998);
      _3004 = (_2993 * _2998);
      _3005 = (_2994 * _2998);
      _3006 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _3007 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _3008 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
    } else {
      _3003 = 0.0f;
      _3004 = 0.0f;
      _3005 = 0.0f;
      _3006 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _3007 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      _3008 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
    }
  } else {
    _3003 = 0.0f;
    _3004 = 0.0f;
    _3005 = 0.0f;
    _3006 = (_114.x * 4.0f);  // [sem: _3__36__0__0__g_character_load_derived]
    _3007 = (_114.y * 4.0f);  // [sem: _3__36__0__0__g_character_load_derived]
    _3008 = (_114.z * 4.0f);  // [sem: _3__36__0__0__g_character_load_derived]
  }
  // [sem: _3__36__0__0__g_texFroxelLight_sampleLod]
  _3010 = __3__36__0__0__g_texFroxelLight.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_2688, _2689, _2671), 0.0f);
  _3014 = 1.0f - _251;
  // [sem: _3__36__0__0__g_sceneSpecular_sampleLod]
  _3025 = __3__36__0__0__g_sceneSpecular.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y), 0.0f);
  _3032 = __3__36__0__0__g_baseColor.Load(int3(_2935, _2936, 0));  // [sem: _3__36__0__0__g_baseColor_load]
  _3038 = ((float)((uint)((uint)(((uint)((uint)(_3032.x)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
  _3041 = ((float)((uint)((uint)(_3032.x & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
  _3045 = ((float)((uint)((uint)(((uint)((uint)(_3032.y)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
  _3049 = saturate(_3038 * _3038);  // [sem: expr_sat]
  _3050 = saturate(_3041 * _3041);  // [sem: expr_sat]
  _3051 = saturate(_3045 * _3045);  // [sem: expr_sat]
  // [sem: _3__36__0__0__g_dlssRRNormalRoughnessOpaque_sampleLod]
  _3071 = __3__36__0__0__g_dlssRRNormalRoughnessOpaque.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_562, _563), 0.0f);
  _3077 = rsqrt(dot(float3(_3071.x, _3071.y, _3071.z), float3(_3071.x, _3071.y, _3071.z)));  // [sem: invLength]
  _3078 = _3077 * _3071.x;
  _3079 = _3077 * _3071.y;
  _3080 = _3077 * _3071.z;
  _3082 = rsqrt(dot(float3(_565, _566, _567), float3(_565, _566, _567)));  // [sem: invLength]
  _3090 = _3071.w * _3071.w;
  _3091 = abs(dot(float3(_3078, _3079, _3080), float3((-0.0f - (_565 * _3082)), (-0.0f - (_566 * _3082)), (-0.0f - (_567 * _3082)))));
  _3092 = _3091 * _3091;
  _3093 = _3092 * _3091;
  _3095 = (_3090 * _3090) * _3090;
  _3122 = mad(0.04f, max(0.0f, ((1.0f / dot(float3(mad(-1.36772f, _3093, mad(3.59685f, _3092, 1.0f)), mad(9.22949f, _3093, mad(-16.3174f, _3092, 9.04401f)), mad(-20.2123f, _3093, mad(19.7886f, _3092, 5.56589f))), float3(1.0f, _3090, _3095))) * dot(float2(mad(3.32707f, _3091, 0.0365463f), mad(-9.04756f, _3091, 9.0632f)), float2(1.0f, _3090)))), max(0.0f, ((1.0f / dot(float3(mad(59.4188f, _3093, mad(2.92338f, _3091, 1.0f)), mad(222.592f, _3093, mad(-27.0302f, _3091, 20.3225f)), mad(316.627f, _3093, mad(626.13f, _3091, 121.563f))), float3(1.0f, _3090, _3095))) * dot(float2(mad(-1.28514f, _3091, 0.99044f), mad(-0.755907f, _3091, 1.29678f)), float2(1.0f, _3090)))));
  __3__38__0__1__g_dlssRRDiffuseAlbedoUAV[int2(_56, _57)] = float4(saturate(((_3050 * 0.33951f) + (_3049 * 0.61312f)) + (_3051 * 0.04737f)), saturate(((_3050 * 0.91636f) + (_3049 * 0.0702f)) + (_3051 * 0.01345f)), saturate(((_3050 * 0.10958f) + (_3049 * 0.02062f)) + (_3051 * 0.8698f)), 1.0f);
  __3__38__0__1__g_dlssRRSpecularAlbedoUAV[int2(_56, _57)] = float4(_3122, _3122, _3122, 1.0f);
  __3__38__0__1__g_dlssRRNormalRoughnessUAV[int2(_56, _57)] = float4(_3078, _3079, _3080, _3071.w);
  [branch]
  if (_2930) {
    __3__38__0__1__g_depthOpaqueTintColorRefractedUAV[int2(_56, _57)] = int2(((int)min((uint)(16777215), (uint)(((int)((uint)((_564 * 1.6777215e+07f) + 0.499999f)))))), ((int)((int)((int)(((int)((uint)((uint)(saturate(sqrt(saturate(_2027))) * 255.0f)) << 8)) & 65280) | (int)(((int)((uint)((uint)(saturate(sqrt(saturate(_2026))) * 255.0f)) << 16)) & 16711680)) | (int)(((int)((uint)(saturate(sqrt(saturate(_2028))) * 255.0f))) & 255)) | (int)((int)((uint)((uint)(saturate(select(_2897, 1.0f, 0.0f)) * 255.0f)) << 24))));
  }
  // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
  // Description: The direct beam's transmittance is converted to working space earlier in this shader, and the lit refraction result carrying it is converted a second time here; because the matrix rows sum to one that second pass only desaturates. On uses the single conversion, so low-sun light keeps the colour of the sky it arrives through, while every other term of the output is unchanged. Off is the exact vanilla double conversion. The gate is on the whole assignment because the in-scattering terms and the froxel term are summed in a single interleaved expression, so the second matrix application is not a separable sub-expression.
  SV_Target.x = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (((((((((min(60000.0f, _2604) * _3014) + _2305) + _2918) + 0.0f) + 0.0f) + ((_2026 * _306) * (((((_3003 + _2612.x) * _2901) + _2898) * _2896) + _2893))) + select(_237, (_3006 * _3010.x), 0.0f)) + (_3025.x * _307))) : (((((((((min(60000.0f, _2604) * _3014) + _2305) + (_2918 * 0.61312f)) + (_2919 * 0.33951f)) + (_2920 * 0.04737f)) + ((_2026 * _306) * (((((_3003 + _2612.x) * _2901) + _2898) * _2896) + _2893))) + select(_237, (_3006 * _3010.x), 0.0f)) + (_3025.x * _307)));
  SV_Target.y = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (((((((((min(60000.0f, _2605) * _3014) + _2306) + 0.0f) + _2919) + 0.0f) + ((_2027 * _306) * (((((_3004 + _2612.y) * _2902) + _2899) * _2896) + _2894))) + select(_237, (_3007 * _3010.y), 0.0f)) + (_3025.y * _307))) : (((((((((min(60000.0f, _2605) * _3014) + _2306) + (_2918 * 0.0702f)) + (_2919 * 0.91636f)) + (_2920 * 0.01345f)) + ((_2027 * _306) * (((((_3004 + _2612.y) * _2902) + _2899) * _2896) + _2894))) + select(_237, (_3007 * _3010.y), 0.0f)) + (_3025.y * _307)));
  SV_Target.z = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (((((((((min(60000.0f, _2606) * _3014) + _2307) + 0.0f) + 0.0f) + _2920) + ((_2028 * _306) * (((((_3005 + _2612.z) * _2903) + _2900) * _2896) + _2895))) + select(_237, (_3008 * _3010.z), 0.0f)) + (_3025.z * _307))) : (((((((((min(60000.0f, _2606) * _3014) + _2307) + (_2918 * 0.02062f)) + (_2919 * 0.10958f)) + (_2920 * 0.8698f)) + ((_2028 * _306) * (((((_3005 + _2612.z) * _2903) + _2900) * _2896) + _2895))) + select(_237, (_3008 * _3010.z), 0.0f)) + (_3025.z * _307)));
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
  float _rndx_refraction_shadow_weight = saturate(_234 * float((bool)_237) * saturate((_1994 - 0.04f) * 16.0f));
  if (MATERIAL_IMPROVEMENTS == 1.f && _rndx_refraction_shadow_weight > 0.0f) {
    float _rndx_surface_shadow = min(_1130, _1202);
    float _rndx_soft_shadow = lerp(1.0f, max(0.3f, _rndx_surface_shadow), _rndx_refraction_shadow_weight);
    float3 _rndx_scene_through = float3(
      (_2026 * _306) * (((((_3003 + _2612.x) * _2901) + _2898) * _2896) + _2893),
      (_2027 * _306) * (((((_3004 + _2612.y) * _2902) + _2899) * _2896) + _2894),
      (_2028 * _306) * (((((_3005 + _2612.z) * _2903) + _2900) * _2896) + _2895)
    );
    SV_Target.xyz = (SV_Target.xyz - _rndx_scene_through) * _rndx_soft_shadow + _rndx_scene_through;
  }
  // RenoDX: <<< [Patch: RefractionSurfaceShadowGate]
  return SV_Target;
}
