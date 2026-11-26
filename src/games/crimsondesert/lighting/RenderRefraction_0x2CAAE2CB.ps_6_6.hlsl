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
  float4 _113;
  uint2 _119;
  int _121;
  float _232;
  float _233;
  float _234;
  float _235;
  float _239;
  float _240;
  float _241;
  float _242;
  float _243;
  float _257;
  float _260;
  bool _261;
  float _305;
  float _315;
  float _316;
  float _412;
  float _413;
  float _414;
  float _415;
  float _416;
  float _417;
  float _439;
  float _440;
  float _441;
  float _532;
  float _533;
  float _599;
  float _600;
  float _601;
  float _602;
  float _603;
  float _604;
  int _856;
  float _892;
  float _893;
  float _894;
  float _895;
  int _896;
  int _935;
  float _971;
  float _972;
  float _973;
  float _974;
  int _975;
  int _976;
  int _977;
  int _1029;
  float _1066;
  float _1067;
  float _1068;
  float _1069;
  int _1070;
  int _1071;
  int _1117;
  float _1148;
  float _1149;
  float _1150;
  float _1151;
  int _1152;
  int _1153;
  float _1172;
  float _1244;
  float _1260;
  float _1261;
  float _1262;
  float _1284;
  float _1316;
  float _1340;
  float _1398;
  float _1498;
  float _1499;
  float _1500;
  int _1543;
  int _1601;
  int _1680;
  int _1738;
  int _1740;
  int _1798;
  int _1856;
  float _1904;
  float _1905;
  float _1906;
  float _1907;
  float _1919;
  float _1920;
  float _1921;
  float _1922;
  float _2025;
  float _2036;
  float _2347;
  float _2348;
  float _2349;
  float _2442;
  float _2496;
  float _2587;
  float _2588;
  float _2589;
  float _2633;
  float _2634;
  float _2635;
  float _2646;
  float _2647;
  float _2648;
  float _2689;
  float _2711;
  float _2761;
  float _2762;
  float _2763;
  bool _2772;
  float _2773;
  float _2774;
  float _2775;
  float _2776;
  float _2805;
  float _2806;
  float _2807;
  int _2808;
  int _2809;
  int _2810;
  float _2900;
  float _2901;
  float _2935;
  float _2936;
  float _2937;
  float _2938;
  bool _2939;
  float _2940;
  float _2941;
  float _2942;
  float _2943;
  float _2944;
  float _2945;
  float _2960;
  float _2961;
  float _2962;
  float _3045;
  float _3046;
  float _3047;
  float _3048;
  float _3049;
  float _3050;
  float _3246;
  float _3247;
  float _3248;
  float _3249;
  float4 _126;
  uint4 _133;
  float4 _136;
  float _142;
  float _143;
  bool _147;
  float _157;
  float _158;
  float _159;
  float _161;
  float _162;
  float _163;
  float _164;
  float _177;
  float _178;
  float _181;
  float _182;
  float _186;
  float _188;
  float _189;
  float _190;
  float _191;
  float _193;
  float _196;
  float _198;
  float _210;
  float _214;
  float _218;
  float _220;
  float _226;
  float _227;
  float _228;
  float _229;
  bool _245;
  bool _246;
  float _247;
  float _270;
  float _271;
  float _272;
  float _273;
  float _274;
  float _275;
  float _277;
  float _278;
  float _280;
  float _281;
  float _285;
  float _289;
  float _290;
  float _291;
  float _294;
  float _295;
  float _296;
  float _299;
  float _306;
  int _319;
  int _320;
  float _325;
  float _326;
  float _336;
  float _337;
  float _347;
  float _348;
  float _350;
  float _351;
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
  float _384;
  float _385;
  float _386;
  float _387;
  float _389;
  float _390;
  float _391;
  float _392;
  float _393;
  float _399;
  float _400;
  float _401;
  float _402;
  float _403;
  float _418;
  float _423;
  float _431;
  float _448;
  float _456;
  float _460;
  float _461;
  float _462;
  float _464;
  float _465;
  float _466;
  float _468;
  float _469;
  float _470;
  float _472;
  float _473;
  float _474;
  float _476;
  float _477;
  float _478;
  float _490;
  float _499;
  float _502;
  float _504;
  float _526;
  float _538;
  float _542;
  float _543;
  float _544;
  int _547;
  int _548;
  float _553;
  float _554;
  float _571;
  float _573;
  float _575;
  float _576;
  float _592;
  float4 _615;
  float _620;
  float _633;
  float _634;
  float _635;
  float _636;
  float _637;
  float _638;
  float _651;
  float _652;
  float _653;
  float _666;
  float _667;
  float _668;
  float _670;
  float _671;
  float _672;
  float _673;
  float _674;
  float _675;
  float _676;
  float _678;
  float _679;
  float _680;
  float _682;
  float _683;
  float _684;
  float _686;
  float _687;
  float _688;
  float _690;
  float _691;
  float _692;
  float _694;
  float _695;
  float _696;
  float _708;
  int _710;
  uint _723;
  uint _731;
  uint _739;
  uint _747;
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
  bool _845;
  float _871;
  float _872;
  float _873;
  float _874;
  bool _885;
  float _898;
  float _899;
  float _900;
  float _902;
  float _903;
  float _904;
  float _906;
  float _907;
  float _908;
  float _910;
  float _911;
  float _912;
  float _924;
  float _950;
  float _951;
  bool _962;
  bool _978;
  float _981;
  float _982;
  float _983;
  float _985;
  float _986;
  float _987;
  float _988;
  float _989;
  float _990;
  float _992;
  float _993;
  float _994;
  float _996;
  float _997;
  float _998;
  float _1000;
  float _1001;
  float _1002;
  float _1004;
  float _1005;
  float _1006;
  float _1018;
  float _1030;
  float _1031;
  float _1038;
  float _1040;
  float _1044;
  float _1045;
  float _1046;
  float _1047;
  bool _1058;
  float _1073;
  float _1074;
  float _1075;
  float _1076;
  float _1077;
  float _1078;
  float _1080;
  float _1081;
  float _1082;
  float _1084;
  float _1085;
  float _1086;
  float _1088;
  float _1089;
  float _1090;
  float _1092;
  float _1093;
  float _1094;
  float _1106;
  float _1128;
  float _1129;
  bool _1140;
  float _1156;
  float _1157;
  float _1174;
  float _1175;
  float _1176;
  float _1178;
  float _1179;
  float _1180;
  float _1182;
  float _1183;
  float _1184;
  float _1186;
  float _1187;
  float _1188;
  float _1192;
  float _1196;
  float _1200;
  float _1215;
  float4 _1219;
  float _1224;
  float _1229;
  float _1231;
  float _1238;
  float _1247;
  bool _1248;
  float _1251;
  float _1254;
  float _1255;
  float _1257;
  float _1258;
  float _1265;
  float _1269;
  float _1271;
  float _1275;
  float _1276;
  float _1279;
  float _1286;
  float _1291;
  float _1293;
  float _1301;
  float _1303;
  float _1307;
  float _1308;
  float _1311;
  float _1318;
  float _1323;
  float _1325;
  float _1331;
  float _1332;
  float _1333;
  float _1334;
  float _1342;
  float _1343;
  float _1349;
  float _1354;
  float _1356;
  float _1360;
  float _1368;
  float _1375;
  float2 _1403;
  int _1407;
  float _1420;
  float _1421;
  float _1425;
  float _1427;
  float _1443;
  float _1444;
  float _1445;
  float _1464;
  float _1466;
  float _1471;
  float _1479;
  float _1483;
  float _1486;
  float _1492;
  float _1513;
  float _1514;
  float _1522;
  float _1524;
  float _1531;
  float _1533;
  float _1535;
  float _1537;
  float _1539;
  float _1541;
  float4 _1545;
  float _1546;
  float _1547;
  float _1548;
  float _1549;
  float _1563;
  float _1564;
  float _1565;
  float4 _1573;
  float _1574;
  float _1575;
  float _1576;
  int _1583;
  int _1584;
  int _1585;
  int _1598;
  float _1605;
  float _1606;
  float _1607;
  float _1612;
  float _1613;
  float _1614;
  float _1615;
  float _1616;
  float _1617;
  float _1621;
  float _1622;
  float _1623;
  float _1625;
  float _1634;
  float4 _1637;
  float4 _1643;
  float _1659;
  float _1662;
  float _1664;
  float _1665;
  float _1666;
  int _1676;
  float4 _1682;
  float _1683;
  float _1684;
  float _1685;
  float _1686;
  float _1700;
  float _1701;
  float _1702;
  float4 _1710;
  float _1711;
  float _1712;
  float _1713;
  int _1720;
  int _1721;
  int _1722;
  int _1735;
  float _1746;
  float _1747;
  float _1748;
  float _1750;
  float _1759;
  float4 _1760;
  float4 _1765;
  float _1781;
  float _1784;
  float _1786;
  float _1787;
  float _1788;
  float4 _1800;
  float _1801;
  float _1802;
  float _1803;
  float _1804;
  float _1818;
  float _1819;
  float _1820;
  float4 _1828;
  float _1829;
  float _1830;
  float _1831;
  int _1838;
  int _1839;
  int _1840;
  int _1853;
  float _1860;
  float _1861;
  float _1862;
  float _1864;
  float _1873;
  float4 _1874;
  float4 _1879;
  float _1895;
  float _1898;
  float _1908;
  float _1924;
  float _1925;
  float _1926;
  float _1927;
  float _1929;
  float _1930;
  float _1931;
  float _1932;
  float _1934;
  float _1935;
  float _1936;
  float _1937;
  float _1939;
  float _1940;
  float _1941;
  float _1942;
  float _1944;
  float _1945;
  float _1946;
  float _1947;
  float _1949;
  float _1950;
  float _1951;
  float _1952;
  float _1954;
  float _1955;
  float _1956;
  float _1960;
  float _1961;
  float _1962;
  float _1964;
  float _1965;
  float _1966;
  float _1969;
  float _1970;
  float _1971;
  float _1999;
  float _2000;
  float _2001;
  float _2007;
  float _2037;
  float _2047;
  float _2048;
  float _2049;
  float _2050;
  float _2064;
  float _2068;
  float _2069;
  float _2070;
  float _2080;
  float _2081;
  float _2082;
  float _2084;
  float _2085;
  float _2086;
  float _2087;
  float _2088;
  float _2089;
  float _2091;
  float _2093;
  float _2094;
  float _2107;
  float _2110;
  float _2111;
  float _2113;
  float _2121;
  float _2131;
  float _2132;
  float _2133;
  float _2159;
  float _2168;
  float _2181;
  float _2182;
  float _2183;
  float _2185;
  float _2189;
  float _2190;
  float _2191;
  float _2192;
  float _2193;
  float _2194;
  bool _2196;
  float _2200;
  float _2201;
  float _2202;
  bool _2203;
  float _2207;
  float _2208;
  float _2209;
  float _2210;
  float _2211;
  float _2212;
  float _2213;
  float _2217;
  bool _2218;
  float _2219;
  float _2220;
  float _2221;
  float _2224;
  float _2231;
  float _2232;
  float _2233;
  float _2236;
  float _2240;
  bool _2241;
  float _2244;
  float _2251;
  float _2252;
  float _2253;
  float _2256;
  float _2257;
  float _2258;
  float _2259;
  float _2260;
  float _2261;
  float _2262;
  float _2263;
  float _2266;
  float _2269;
  float _2272;
  float _2275;
  float _2285;
  float _2289;
  float _2295;
  float _2298;
  float _2301;
  float _2303;
  float _2308;
  float _2311;
  float _2318;
  float _2323;
  float _2328;
  float _2342;
  float _2350;
  float _2351;
  float _2352;
  float _2353;
  float _2354;
  float _2355;
  float _2358;
  int _2366;
  float _2373;
  int _2375;
  uint2 _2379;
  int _2386;
  float _2396;
  float _2397;
  float _2398;
  float _2400;
  float _2401;
  float _2402;
  float _2403;
  int _2405;
  int _2406;
  int _2408;
  int _2409;
  float _2410;
  float _2411;
  float _2412;
  float _2418;
  float _2419;
  float _2420;
  float _2421;
  float _2422;
  bool _2423;
  float _2427;
  float _2443;
  float _2444;
  float _2449;
  float _2453;
  float _2454;
  float _2455;
  float _2457;
  float _2458;
  float _2459;
  float _2460;
  float _2461;
  float _2463;
  float _2465;
  float _2470;
  float _2471;
  float _2473;
  float _2488;
  float _2514;
  float _2515;
  float _2516;
  float _2517;
  float _2522;
  float _2523;
  float _2524;
  float _2525;
  float _2527;
  float _2531;
  float _2532;
  float _2533;
  float _2535;
  float _2536;
  float _2537;
  float _2538;
  float _2548;
  float _2551;
  float _2559;
  bool _2562;
  bool _2563;
  bool _2564;
  bool _2565;
  float _2581;
  float _2590;
  float _2591;
  float _2592;
  float _2594;
  float _2595;
  float _2596;
  float _2597;
  float _2598;
  float _2599;
  float _2603;
  float _2604;
  float _2606;
  float _2618;
  float _2625;
  float4 _2654;
  float _2663;
  float _2665;
  float _2667;
  float _2668;
  float _2690;
  float _2713;
  float _2714;
  float _2715;
  float _2730;
  float _2731;
  float4 _2733;
  float4 _2738;
  float _2744;
  float _2748;
  float _2749;
  float _2750;
  float _2751;
  bool _2766;
  int _2792;
  int _2793;
  float _2795;
  float _2796;
  float _2797;
  int _2802;
  int _2811;
  float _2814;
  float _2820;
  float _2822;
  float _2826;
  bool _2827;
  float _2828;
  float _2836;
  float _2837;
  float _2838;
  float _2840;
  bool _2841;
  int _2843;
  int _2845;
  int _2846;
  uint _2868;
  int _2869;
  int _2871;
  float _2883;
  float _2886;
  float _2891;
  float _2892;
  float _2904;
  float _2905;
  float4 _2907;
  float4 _2912;
  float _2949;
  bool _2972;
  int _2977;
  int _2978;
  float _3018;
  float _3019;
  float _3020;
  float _3021;
  float _3034;
  float _3035;
  float _3036;
  float _3037;
  float _3040;
  float4 _3052;
  float _3056;
  float4 _3067;
  uint4 _3074;
  float _3080;
  float _3083;
  float _3087;
  float _3091;
  float _3092;
  float _3093;
  float4 _3113;
  float _3119;
  float _3120;
  float _3121;
  float _3122;
  float _3124;
  float _3132;
  float _3133;
  float _3134;
  float _3135;
  float _3137;
  float _3164;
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
  _101 = mad(_80, _65, mad(_75, _64, (_70 * _62))) + _85;
  _102 = (mad(_77, _65, mad(_72, _64, (_67 * _62))) + _82) / _101;
  _103 = (mad(_78, _65, mad(_73, _64, (_68 * _62))) + _83) / _101;
  _104 = (mad(_79, _65, mad(_74, _64, (_69 * _62))) + _84) / _101;
  _106 = _viewPos.x;
  _107 = _viewPos.y;
  _108 = _viewPos.z;
  _109 = _106 + _102;
  _110 = _107 + _103;
  _111 = _108 + _104;
  _113 = __3__36__0__0__g_character.Load(int3(_56, _57, 0));  // [sem: _3__36__0__0__g_character_load]
  _119 = __3__36__0__0__g_stencilTranslucent.Load(int3(_56, _57, 0));  // [sem: _3__36__0__0__g_stencilTranslucent_load]
  _121 = _119.x & 127;  // [sem: _3__36__0__0__g_stencilTranslucent_load_derived]
  if (_121 == 61) {
    // [sem: _3__36__0__0__g_sceneColor_sampleLod]
    _126 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticPointMirror, float2(TEXCOORD.x, TEXCOORD.y), 0.0f);
    _3246 = _126.x;
    _3247 = _126.y;
    _3248 = _126.z;
    _3249 = _126.w;  // [sem: _3__36__0__0__g_sceneColor_sampleLod_derived]
  } else {
    _133 = __3__36__0__0__g_baseColor.Load(int3(_56, _57, 0));  // [sem: _3__36__0__0__g_baseColor_load]
    _136 = __3__36__0__0__g_normal.Load(int3(_56, _57, 0));  // [sem: _3__36__0__0__g_normal_load]
    _142 = (float)((uint)((uint)(_133.w & 255)));  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _143 = _142 * 0.003921569f;
    _147 = (((int)((uint)((_136.w * 3.0f) + 0.5f))) == 1);  // [sem: _3__36__0__0__g_normal_load_derived]
    _157 = (saturate(_136.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _158 = (saturate(_136.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _159 = (saturate(_136.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _161 = rsqrt(dot(float3(_157, _158, _159), float3(_157, _158, _159)));  // [sem: invLength]
    _162 = _161 * _157;
    _163 = _161 * _158;
    _164 = _159 * _161;
    bool __defer_131_231 = false;
    if ((_119.x & 126) == 24) {
      _226 = rsqrt(dot(float3(_162, _163, _164), float3(_162, _163, _164)));  // [sem: invLength]
      _227 = _226 * _162;
      _228 = _226 * _163;
      _229 = _226 * _164;
      if (!(_121 == 24)) {
        _232 = _227;
        _233 = _228;
        _234 = _229;
        _235 = _143;
        __defer_131_231 = true;
      } else {
        _239 = _227;
        _240 = _228;
        _241 = _229;
        _242 = _143;
        _243 = 1.0f;
      }
    } else {
      _177 = (((float)((uint)((uint)(((uint)((uint)(_133.w)) >> 8) & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _178 = (_142 * 0.007843138f) + -1.0f;
      _181 = (_177 + _178) * 0.5f;
      _182 = (_177 - _178) * 0.5f;
      _186 = (1.0f - abs(_181)) - abs(_182);
      _188 = rsqrt(dot(float3(_181, _182, _186), float3(_181, _182, _186)));  // [sem: invLength]
      _189 = _188 * _181;
      _190 = _188 * _182;
      _191 = _188 * _186;
      _193 = select((_164 >= 0.0f), 1.0f, -1.0f);
      _196 = -0.0f - (1.0f / (_193 + _164));
      _198 = (_162 * _163) * _196;
      _210 = mad(_191, _162, mad(_190, _198, (((((_162 * _162) * _193) * _196) + 1.0f) * _189)));
      _214 = mad(_191, _163, mad(_190, (((_163 * _163) * _196) + _193), ((_189 * _193) * _198)));
      _218 = mad(_191, _164, mad(_190, (-0.0f - _163), (-0.0f - ((_193 * _162) * _189))));
      _220 = rsqrt(dot(float3(_210, _214, _218), float3(_210, _214, _218)));  // [sem: invLength]
      _232 = (_220 * _210);
      _233 = (_220 * _214);
      _234 = (_220 * _218);
      _235 = (((float)((uint)((uint)(_133.z & 255)))) * 0.003921569f);
      __defer_131_231 = true;
    }
    if (__defer_131_231) {
      _239 = _232;
      _240 = _233;
      _241 = _234;
      _242 = _235;
      _243 = select((_121 == 25), 0.6f, 0.0f);
    }
    _245 = (_121 == 29);
    _246 = or(_245, _147);
    _247 = select(_246, 1.0f, 0.0f);
    bool __defer_238_256 = false;
    if (_147) {
      if (_245) {
        _257 = select(((((int)((uint)(_242 * 255.0f))) & 128) != 0), 1.0f, 0.0f);
        __defer_238_256 = true;
      } else {
        _260 = 0.0f;
        _261 = false;
      }
    } else {
      if (_245) {
        _257 = 0.0f;
        __defer_238_256 = true;
      } else {
        _260 = 0.0f;
        _261 = false;
      }
    }
    if (__defer_238_256) {
      _260 = _257;
      _261 = (_240 < 0.0f);
    }
    _270 = sqrt(((_103 * _103) + (_102 * _102)) + (_104 * _104));
    _271 = max(1e-05f, _270);
    _272 = (-0.0f - _102) / _271;
    _273 = (-0.0f - _103) / _271;
    _274 = (-0.0f - _104) / _271;
    _275 = dot(float3(_239, _240, _241), float3(_272, _273, _274));
    if (_245) {
      _277 = select(_261, 1.33f, 1.0f);
      _278 = select(_261, 1.0f, 1.33f);
      _280 = saturate(saturate(_275));  // [sem: expr_sat]
      _281 = _277 / _278;
      _285 = (_281 * _281) * (1.0f - (_280 * _280));
      if (!(_285 >= 1.0f)) {
        _289 = sqrt(1.0f - _285);
        _290 = _280 * _277;
        _291 = _289 * _278;
        _294 = (_290 - _291) / (_291 + _290);
        _295 = _280 * _278;
        _296 = _289 * _277;
        _299 = (_295 - _296) / (_296 + _295);
        _305 = (((_299 * _299) + (_294 * _294)) * 0.5f);
      } else {
        _305 = 1.0f;
      }
      _306 = 1.0f - _305;
      if (_261) {
        _315 = _306;
        _316 = max(((5.0f - (saturate(_270 * 0.015625f) * 4.0f)) * _305), 1.0f);
      } else {
        _315 = _306;
        _316 = 1.0f;
      }
    } else {
      _315 = 1.0f;
      _316 = 1.0f;
    }
    _319 = (int)(floor(TEXCOORD.x));
    _320 = (int)(floor(TEXCOORD.y));
    _325 = abs(TEXCOORD.x - ((float)((int)(_319))));
    _326 = abs(TEXCOORD.y - ((float)((int)(_320))));
    _336 = _bufferSizeAndInvSize.x;
    _337 = _bufferSizeAndInvSize.y;
    _347 = ((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(((int)(_336 * select(((_319 & 1) == 0), _325, (1.0f - _325)))), ((int)(select(((_320 & 1) == 0), _326, (1.0f - _326)) * _337)), 0)))).x) & 16777215)))) * 5.960465e-08f;
    _348 = max(1e-07f, _347);
    _350 = _invViewProjRelative[0].x;
    _351 = _invViewProjRelative[1].x;
    _352 = _invViewProjRelative[2].x;
    _353 = _invViewProjRelative[3].x;
    _355 = _invViewProjRelative[0].y;
    _356 = _invViewProjRelative[1].y;
    _357 = _invViewProjRelative[2].y;
    _358 = _invViewProjRelative[3].y;
    _360 = _invViewProjRelative[0].z;
    _361 = _invViewProjRelative[1].z;
    _362 = _invViewProjRelative[2].z;
    _363 = _invViewProjRelative[3].z;
    _365 = _invViewProjRelative[0].w;
    _366 = _invViewProjRelative[1].w;
    _367 = _invViewProjRelative[2].w;
    _368 = _invViewProjRelative[3].w;
    _384 = mad(_363, _348, mad(_358, _64, (_353 * _62))) + _368;
    _385 = (mad(_360, _348, mad(_355, _64, (_350 * _62))) + _365) / _384;
    _386 = (mad(_361, _348, mad(_356, _64, (_351 * _62))) + _366) / _384;
    _387 = (mad(_362, _348, mad(_357, _64, (_352 * _62))) + _367) / _384;
    _389 = _nearFarProj.x;
    _390 = _389 / _65;
    _391 = _102 - _385;
    _392 = _103 - _386;
    _393 = _104 - _387;
    _399 = sqrt(((_392 * _392) + (_391 * _391)) + (_393 * _393));
    _400 = -0.0f - _272;
    _401 = -0.0f - _273;
    _402 = -0.0f - _274;
    _403 = dot(float3(_400, _401, _402), float3(_239, _240, _241));
    if (_403 < 0.0f) {
      _412 = _239;
      _413 = _240;
      _414 = _241;
      _415 = (-0.0f - _403);
      _416 = 1.0f;
      _417 = 1.33f;
    } else {
      _412 = (-0.0f - _239);
      _413 = (-0.0f - _240);
      _414 = (-0.0f - _241);
      _415 = _403;
      _416 = 1.33f;
      _417 = 1.0f;
    }
    _418 = _416 / _417;
    _423 = 1.0f - ((_418 * _418) * (1.0f - (_415 * _415)));
    if (!(_423 < 0.0f)) {
      _431 = (_418 * _415) - sqrt(_423);
      _439 = ((_431 * _412) + (_418 * _400));
      _440 = ((_431 * _413) + (_418 * _401));
      _441 = ((_431 * _414) + (_418 * _402));
    } else {
      _439 = 0.0f;
      _440 = 0.0f;
      _441 = 0.0f;
    }
    _448 = max(0.001f, sqrt(((_440 * _440) + (_439 * _439)) + (_441 * _441)));
    if (_247 < 0.5f) {
      _456 = ((_399 - _242) * _247) + _242;
      _460 = ((_439 / _448) * _456) + _102;
      _461 = ((_440 / _448) * _456) + _103;
      _462 = ((_441 / _448) * _456) + _104;
      _464 = _viewProjRelative[0].x;
      _465 = _viewProjRelative[1].x;
      _466 = _viewProjRelative[3].x;
      _468 = _viewProjRelative[0].y;
      _469 = _viewProjRelative[1].y;
      _470 = _viewProjRelative[3].y;
      _472 = _viewProjRelative[0].z;
      _473 = _viewProjRelative[1].z;
      _474 = _viewProjRelative[3].z;
      _476 = _viewProjRelative[0].w;
      _477 = _viewProjRelative[1].w;
      _478 = _viewProjRelative[3].w;
      _490 = mad(_474, _462, mad(_470, _461, (_466 * _460))) + _478;
      _532 = ((((mad(_472, _462, mad(_468, _461, (_464 * _460))) + _476) / _490) * 0.5f) + 0.5f);
      _533 = (0.5f - (((mad(_473, _462, mad(_469, _461, (_465 * _460))) + _477) / _490) * 0.5f));
    } else {
      _499 = select((_164 >= 0.0f), 1.0f, -1.0f);
      _502 = -0.0f - (1.0f / (_499 + _164));
      _504 = (_162 * _163) * _502;
      _526 = saturate(_399 * 5.0f) * (0.33000004f / (_390 + 1.0f));  // [sem: expr_sat]
      _532 = ((_526 * min(max(dot(float3(_239, _240, _241), float3(((((_162 * _162) * _499) * _502) + 1.0f), (_504 * _499), (-0.0f - (_499 * _162)))), -0.2f), 0.2f)) + TEXCOORD.x);
      _533 = ((_526 * min(max(dot(float3(_239, _240, _241), float3(_504, (((_163 * _163) * _502) + _499), (-0.0f - _163))), -0.2f), 0.2f)) + TEXCOORD.y);
    }
    _538 = abs(_275) + 0.001f;
    _542 = _102 - ((_272 * _242) / _538);
    _543 = _103 - ((_273 * _242) / _538);
    _544 = _104 - ((_274 * _242) / _538);
    _547 = (int)(floor(_532));
    _548 = (int)(floor(_533));
    _553 = abs(_532 - ((float)((int)(_547))));
    _554 = abs(_533 - ((float)((int)(_548))));
    _571 = ((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(((int)(select(((_547 & 1) == 0), _553, (1.0f - _553)) * _336)), ((int)(select(((_548 & 1) == 0), _554, (1.0f - _554)) * _337)), 0)))).x) & 16777215)))) * 5.960465e-08f;
    _573 = (_532 * 2.0f) + -1.0f;
    _575 = 1.0f - (_533 * 2.0f);
    _576 = max(1e-07f, _571);
    _592 = mad(_363, _576, mad(_358, _575, (_573 * _353))) + _368;
    if (!(!(_571 >= _59.x))) {
      _599 = TEXCOORD.x;
      _600 = TEXCOORD.y;
      _601 = _347;
      _602 = _385;
      _603 = _386;
      _604 = _387;
    } else {
      _599 = _532;
      _600 = _533;
      _601 = _571;
      _602 = ((mad(_360, _576, mad(_355, _575, (_573 * _350))) + _365) / _592);
      _603 = ((mad(_361, _576, mad(_356, _575, (_573 * _351))) + _366) / _592);
      _604 = ((mad(_362, _576, mad(_357, _575, (_573 * _352))) + _367) / _592);
    }
    _615 = __3__36__0__0__g_extinction.Load(int3(_56, _57, 0));  // [sem: _3__36__0__0__g_extinction_load]
    _620 = _615.w * 10.0f;  // [sem: _3__36__0__0__g_extinction_load_derived]
    _633 = _620 / (((max(0.001f, _615.x) + -1.0f) * _243) + 1.0f);
    _634 = _620 / (((max(0.001f, _615.y) + -1.0f) * _243) + 1.0f);
    _635 = _620 / (((max(0.001f, _615.z) + -1.0f) * _243) + 1.0f);
    _636 = _633 * _615.x;
    _637 = _634 * _615.y;
    _638 = _635 * _615.z;
    _651 = ((_634 * 0.33951f) + (_633 * 0.61312f)) + (_635 * 0.04737f);
    _652 = ((_634 * 0.91636f) + (_633 * 0.0702f)) + (_635 * 0.01345f);
    _653 = ((_634 * 0.10958f) + (_633 * 0.02062f)) + (_635 * 0.8698f);
    _666 = ((_637 * 0.33951f) + (_636 * 0.61312f)) + (_638 * 0.04737f);
    _667 = ((_637 * 0.91636f) + (_636 * 0.0702f)) + (_638 * 0.01345f);
    _668 = ((_637 * 0.10958f) + (_636 * 0.02062f)) + (_638 * 0.8698f);
    _670 = _viewPos.x;
    _671 = _viewPos.y;
    _672 = -0.0f - _671;
    _673 = _viewPos.z;
    _674 = _109 - _670;
    _675 = _110 - _671;
    _676 = _111 - _673;
    _678 = _dynmaicShadowSizeAndInvSize.y;
    _679 = _dynmaicShadowSizeAndInvSize.z;
    _680 = _dynmaicShadowSizeAndInvSize.w;
    _682 = _dynamicShadowProjRelativeTexScale[1][0].x;
    _683 = _dynamicShadowProjRelativeTexScale[1][1].x;
    _684 = _dynamicShadowProjRelativeTexScale[1][2].x;
    _686 = _dynamicShadowProjRelativeTexScale[1][0].y;
    _687 = _dynamicShadowProjRelativeTexScale[1][1].y;
    _688 = _dynamicShadowProjRelativeTexScale[1][2].y;
    _690 = _dynamicShadowProjRelativeTexScale[1][0].z;
    _691 = _dynamicShadowProjRelativeTexScale[1][1].z;
    _692 = _dynamicShadowProjRelativeTexScale[1][2].z;
    _694 = _dynamicShadowProjRelativeTexScale[1][0].w;
    _695 = _dynamicShadowProjRelativeTexScale[1][1].w;
    _696 = _dynamicShadowProjRelativeTexScale[1][2].w;
    _708 = mad(_692, _676, mad(_688, _675, (_684 * _674))) + _696;
    _710 = _frameNumber.x;
    _723 = (uint)((uint)((((int)((uint)((uint)((uint)(_710)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_710)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_710)) >> 5) + (int)(-939442524)))) + (uint)((uint)((_336 * ((float)((uint)((uint)(_57))))) + ((float)((uint)((uint)(_56))))));
    _731 = (uint)((uint)((((int)((uint)((uint)((uint)(_723)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_723)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_723)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_710));
    _739 = (uint)((uint)((((int)((uint)((uint)((uint)(_731)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_731)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_731)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_723));
    _747 = (uint)((uint)((((int)((uint)((uint)((uint)(_739)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_739)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_739)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_731));
    _755 = (uint)((uint)((((int)((uint)((uint)((uint)(_747)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_747)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_747)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_739));
    _763 = (uint)((uint)((((int)((uint)((uint)((uint)(_755)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_755)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_755)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_747));
    _771 = (uint)((uint)((((int)((uint)((uint)((uint)(_763)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_763)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_763)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_755));
    _779 = (uint)((uint)((((int)((uint)((uint)((uint)(_771)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_771)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_771)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_763));
    _787 = (uint)((uint)((((int)((uint)((uint)((uint)(_779)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_779)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_779)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_771));
    _795 = (uint)((uint)((((int)((uint)((uint)((uint)(_787)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_787)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_787)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_779));
    _803 = (uint)((uint)((((int)((uint)((uint)((uint)(_795)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_795)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_795)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_787));
    _811 = (uint)((uint)((((int)((uint)((uint)((uint)(_803)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_803)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_803)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_795));
    _819 = (uint)((uint)((((int)((uint)((uint)((uint)(_811)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_811)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_811)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_803));
    _827 = (uint)((uint)((((int)((uint)((uint)((uint)(_819)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_819)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_819)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_811));
    _835 = (uint)((uint)((((int)((uint)((uint)((uint)(_827)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_827)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_827)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_819));
    _843 = (uint)((uint)((((int)((uint)((uint)((uint)(_835)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_835)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_835)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_827));
    _845 = ((_835 & 16777215) == 0);
    if (_845) {
      _856 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_843)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_843)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_843)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_835))));
    } else {
      _856 = _835;
    }
    _871 = (mad(_690, _676, mad(_686, _675, (_682 * _674))) + _694) + (((_679 * 9.834767e-08f) * ((float)((uint)((uint)(((int)((uint)((uint)(_856)) * (uint)(48271))) & 16777215))))) - (_679 * 0.82500005f));
    _872 = (mad(_691, _676, mad(_687, _675, (_683 * _674))) + _695) + (((_680 * 9.834767e-08f) * ((float)((uint)((uint)(((int)((uint)((uint)(_856)) * (uint)(-1964877855))) & 16777215))))) - (_680 * 0.82500005f));
    _873 = 4.0f / _678;
    _874 = 1.0f - _873;
    if (!or(or((!(_871 >= _873)), (!(_871 <= _874))), (!(_872 <= _874)))) {
      _885 = and((_708 >= -1.0f), and((_708 <= 1.0f), (_872 >= _873)));
      _892 = select(_885, _871, 0.0f);
      _893 = select(_885, _872, 0.0f);
      _894 = select(_885, _708, 0.0f);
      _895 = select(_885, 2e-05f, 0.0f);
      _896 = ((int)(uint)(_885));
    } else {
      _892 = 0.0f;
      _893 = 0.0f;
      _894 = 0.0f;
      _895 = 0.0f;
      _896 = 0;
    }
    _898 = _dynamicShadowProjRelativeTexScale[0][0].x;
    _899 = _dynamicShadowProjRelativeTexScale[0][1].x;
    _900 = _dynamicShadowProjRelativeTexScale[0][2].x;
    _902 = _dynamicShadowProjRelativeTexScale[0][0].y;
    _903 = _dynamicShadowProjRelativeTexScale[0][1].y;
    _904 = _dynamicShadowProjRelativeTexScale[0][2].y;
    _906 = _dynamicShadowProjRelativeTexScale[0][0].z;
    _907 = _dynamicShadowProjRelativeTexScale[0][1].z;
    _908 = _dynamicShadowProjRelativeTexScale[0][2].z;
    _910 = _dynamicShadowProjRelativeTexScale[0][0].w;
    _911 = _dynamicShadowProjRelativeTexScale[0][1].w;
    _912 = _dynamicShadowProjRelativeTexScale[0][2].w;
    _924 = mad(_908, _676, mad(_904, _675, (_900 * _674))) + _912;
    if (_845) {
      _935 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_843)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_843)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_843)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_835))));
    } else {
      _935 = _835;
    }
    _950 = (mad(_906, _676, mad(_902, _675, (_898 * _674))) + _910) + (((_679 * 1.9669534e-07f) * ((float)((uint)((uint)(((int)((uint)((uint)(_935)) * (uint)(48271))) & 16777215))))) - (_679 * 1.6500001f));
    _951 = (mad(_907, _676, mad(_903, _675, (_899 * _674))) + _911) + (((_680 * 1.9669534e-07f) * ((float)((uint)((uint)(((int)((uint)((uint)(_935)) * (uint)(-1964877855))) & 16777215))))) - (_680 * 1.6500001f));
    if (!or(or((!(_950 >= _873)), (!(_950 <= _874))), (!(_951 <= _874)))) {
      _962 = and((_924 >= -1.0f), and((_924 <= 1.0f), (_951 >= _873)));
      _971 = select(_962, _950, _892);
      _972 = select(_962, _951, _893);
      _973 = select(_962, _924, _894);
      _974 = select(_962, 5e-06f, _895);
      _975 = select(_962, 1, _896);
      _976 = select(_962, 1, _896);
      _977 = select(_962, 0, _896);
    } else {
      _971 = _892;
      _972 = _893;
      _973 = _894;
      _974 = _895;
      _975 = _896;
      _976 = _896;
      _977 = _896;
    }
    _978 = (_976 == 0);
    [branch]
    if (_978) {
      _981 = _shadowSizeAndInvSize.y;
      _982 = _shadowSizeAndInvSize.z;
      _983 = _shadowSizeAndInvSize.w;
      _985 = _staticShadowPosition[1].x;
      _986 = _staticShadowPosition[1].y;
      _987 = _staticShadowPosition[1].z;
      _988 = _109 - _985;
      _989 = _110 - _986;
      _990 = _111 - _987;
      _992 = _shadowProjRelativeTexScale[1][0].x;
      _993 = _shadowProjRelativeTexScale[1][1].x;
      _994 = _shadowProjRelativeTexScale[1][2].x;
      _996 = _shadowProjRelativeTexScale[1][0].y;
      _997 = _shadowProjRelativeTexScale[1][1].y;
      _998 = _shadowProjRelativeTexScale[1][2].y;
      _1000 = _shadowProjRelativeTexScale[1][0].z;
      _1001 = _shadowProjRelativeTexScale[1][1].z;
      _1002 = _shadowProjRelativeTexScale[1][2].z;
      _1004 = _shadowProjRelativeTexScale[1][0].w;
      _1005 = _shadowProjRelativeTexScale[1][1].w;
      _1006 = _shadowProjRelativeTexScale[1][2].w;
      _1018 = mad(_1002, _990, mad(_998, _989, (_994 * _988))) + _1006;
      if (_845) {
        _1029 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_843)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_843)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_843)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_835))));
      } else {
        _1029 = _835;
      }
      _1030 = _982 * 2.0f;
      _1031 = _983 * 2.0f;
      _1038 = _982 * 2.3841858e-07f;
      _1040 = _983 * 2.3841858e-07f;
      _1044 = (mad(_1000, _990, mad(_996, _989, (_992 * _988))) + _1004) + ((((float)((uint)((uint)(((int)((uint)((uint)(_1029)) * (uint)(48271))) & 16777215)))) * _1038) - _1030);
      _1045 = (mad(_1001, _990, mad(_997, _989, (_993 * _988))) + _1005) + ((((float)((uint)((uint)(((int)((uint)((uint)(_1029)) * (uint)(-1964877855))) & 16777215)))) * _1040) - _1031);
      _1046 = 2.0f / _981;
      _1047 = 1.0f - _1046;
      if (!or(or((!(_1044 >= _1046)), (!(_1044 <= _1047))), (!(_1045 <= _1047)))) {
        _1058 = and((_1018 >= 0.0001f), and((_1018 <= 1.0f), (_1045 >= _1046)));
        _1066 = select(_1058, _1044, _971);
        _1067 = select(_1058, _1045, _972);
        _1068 = select(_1058, _1018, _973);
        _1069 = select(_1058, 0.0002f, _974);
        _1070 = select(_1058, 1, _975);
        _1071 = select(_1058, 1, _977);
      } else {
        _1066 = _971;
        _1067 = _972;
        _1068 = _973;
        _1069 = _974;
        _1070 = _975;
        _1071 = _977;
      }
      _1073 = _staticShadowPosition[0].x;
      _1074 = _staticShadowPosition[0].y;
      _1075 = _staticShadowPosition[0].z;
      _1076 = _109 - _1073;
      _1077 = _110 - _1074;
      _1078 = _111 - _1075;
      _1080 = _shadowProjRelativeTexScale[0][0].x;
      _1081 = _shadowProjRelativeTexScale[0][1].x;
      _1082 = _shadowProjRelativeTexScale[0][2].x;
      _1084 = _shadowProjRelativeTexScale[0][0].y;
      _1085 = _shadowProjRelativeTexScale[0][1].y;
      _1086 = _shadowProjRelativeTexScale[0][2].y;
      _1088 = _shadowProjRelativeTexScale[0][0].z;
      _1089 = _shadowProjRelativeTexScale[0][1].z;
      _1090 = _shadowProjRelativeTexScale[0][2].z;
      _1092 = _shadowProjRelativeTexScale[0][0].w;
      _1093 = _shadowProjRelativeTexScale[0][1].w;
      _1094 = _shadowProjRelativeTexScale[0][2].w;
      _1106 = mad(_1090, _1078, mad(_1086, _1077, (_1082 * _1076))) + _1094;
      if (_845) {
        _1117 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_843)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_843)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_843)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_835))));
      } else {
        _1117 = _835;
      }
      _1128 = (mad(_1088, _1078, mad(_1084, _1077, (_1080 * _1076))) + _1092) + ((((float)((uint)((uint)(((int)((uint)((uint)(_1117)) * (uint)(48271))) & 16777215)))) * _1038) - _1030);
      _1129 = (mad(_1089, _1078, mad(_1085, _1077, (_1081 * _1076))) + _1093) + ((((float)((uint)((uint)(((int)((uint)((uint)(_1117)) * (uint)(-1964877855))) & 16777215)))) * _1040) - _1031);
      if (!or(or((!(_1128 >= _1046)), (!(_1128 <= _1047))), (!(_1129 <= _1047)))) {
        _1140 = and((_1106 >= 0.0001f), and((_1106 <= 1.0f), (_1129 >= _1046)));
        _1148 = select(_1140, _1128, _1066);
        _1149 = select(_1140, _1129, _1067);
        _1150 = select(_1140, _1106, _1068);
        _1151 = select(_1140, 0.0002f, _1069);
        _1152 = select(_1140, 1, _1070);
        _1153 = select(_1140, 0, _1071);
      } else {
        _1148 = _1066;
        _1149 = _1067;
        _1150 = _1068;
        _1151 = _1069;
        _1152 = _1070;
        _1153 = _1071;
      }
    } else {
      _1148 = _971;
      _1149 = _972;
      _1150 = _973;
      _1151 = _974;
      _1152 = _975;
      _1153 = _977;
    }
    [branch]
    if (!(_1152 == 0)) {
      _1156 = _1150 - _1151;
      _1157 = (float)((uint)((uint)(_1153)));
      if (_978) {
        // [sem: expr_sat]
        _1172 = saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1148, _1149, _1157), _1156)).x));
      } else {
        // [sem: expr_sat]
        _1172 = saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1148, _1149, _1157), _1156)).x));
      }
    } else {
      _1172 = 1.0f;  // [sem: expr_sat]
    }
    _1174 = _terrainShadowProjRelativeTexScale[0].x;
    _1175 = _terrainShadowProjRelativeTexScale[1].x;
    _1176 = _terrainShadowProjRelativeTexScale[2].x;
    _1178 = _terrainShadowProjRelativeTexScale[0].y;
    _1179 = _terrainShadowProjRelativeTexScale[1].y;
    _1180 = _terrainShadowProjRelativeTexScale[2].y;
    _1182 = _terrainShadowProjRelativeTexScale[0].z;
    _1183 = _terrainShadowProjRelativeTexScale[1].z;
    _1184 = _terrainShadowProjRelativeTexScale[2].z;
    _1186 = _terrainShadowProjRelativeTexScale[0].w;
    _1187 = _terrainShadowProjRelativeTexScale[1].w;
    _1188 = _terrainShadowProjRelativeTexScale[2].w;
    _1192 = mad(_1182, _676, mad(_1178, _675, (_1174 * _674))) + _1186;
    _1196 = mad(_1183, _676, mad(_1179, _675, (_1175 * _674))) + _1187;
    _1200 = mad(_1184, _676, mad(_1180, _675, (_1176 * _674))) + _1188;
    if (saturate(_1192) == _1192) {
      if (and((_1200 >= 0.0001f), and((_1200 <= 1.0f), (saturate(_1196) == _1196)))) {
        _1215 = frac((_1192 * 1024.0f) + -0.5f);
        _1219 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_1192, _1196));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
        _1224 = _1200 + -0.005f;
        _1229 = select((_1219.w > _1224), 1.0f, 0.0f);
        _1231 = select((_1219.x > _1224), 1.0f, 0.0f);
        _1238 = ((select((_1219.z > _1224), 1.0f, 0.0f) - _1229) * _1215) + _1229;
        // [sem: expr_sat]
        _1244 = saturate((((((select((_1219.y > _1224), 1.0f, 0.0f) - _1231) * _1215) + _1231) - _1238) * frac((_1196 * 1024.0f) + -0.5f)) + _1238);
      } else {
        _1244 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _1244 = 1.0f;  // [sem: expr_sat]
    }
    _1247 = _sunDirection.y;
    _1248 = (_1247 > 0.0f);
    bool __branch_chain_1243;
    if (_1248) {
      __branch_chain_1243 = true;
    } else {
      _1251 = _moonDirection.y;
      if (_1247 > _1251) {
        __branch_chain_1243 = true;
      } else {
        __branch_chain_1243 = false;
      }
    }
    if (__branch_chain_1243) {
      _1254 = _sunDirection.x;
      _1255 = _sunDirection.z;
      _1260 = _1254;
      _1261 = _1247;
      _1262 = _1255;
    } else {
      _1257 = _moonDirection.x;
      _1258 = _moonDirection.z;
      _1260 = _1257;
      _1261 = _1251;
      _1262 = _1258;
    }
    bool __defer_1259_1267 = false;
    if (_1248) {
      __defer_1259_1267 = true;
    } else {
      _1265 = _moonDirection.y;
      if (_1247 > _1265) {
        __defer_1259_1267 = true;
      } else {
        _1301 = _precomputedAmbient7.w;
        _1303 = _underwaterLightExtinction;
        if (!(_1303 == 0.0f)) {
          _1307 = _atmosphereSeaBaseline;
          _1308 = _underwaterExtinctionStartDepth;
          _1311 = _underwaterExtinctionEndDepth;
          _1316 = saturate(((_672 - _1308) + _1307) / (_1311 - _1308));  // [sem: expr_sat]
        } else {
          _1316 = 0.0f;  // [sem: expr_sat]
        }
        _1318 = _underwatertExtinctionScale.x;
        _1323 = _exposure0.x;
        _1325 = _inverseExposureBoostMax;
        _1331 = _moonDirection.x;
        _1332 = _moonDirection.z;
        _1333 = _sunDirection.x;
        _1334 = _sunDirection.z;
        _1340 = ((exp2(((-0.0f - ((_1303 * _1316) * _1318)) / min(_1325, max(1.0f, _1323))) * 1.442695f) * _1301) * (0.5f - (dot(float3(_1333, _1247, _1334), float3(_1331, _1265, _1332)) * 0.5f)));
      }
    }
    if (__defer_1259_1267) {
      _1269 = _precomputedAmbient7.y;
      _1271 = _underwaterLightExtinction;
      if (!(_1271 == 0.0f)) {
        _1275 = _atmosphereSeaBaseline;
        _1276 = _underwaterExtinctionStartDepth;
        _1279 = _underwaterExtinctionEndDepth;
        _1284 = saturate(((_672 - _1276) + _1275) / (_1279 - _1276));  // [sem: expr_sat]
      } else {
        _1284 = 0.0f;  // [sem: expr_sat]
      }
      _1286 = _underwatertExtinctionScale.x;
      _1291 = _exposure0.x;
      _1293 = _inverseExposureBoostMax;
      _1340 = (exp2(((-0.0f - ((_1271 * _1284) * _1286)) / min(_1293, max(1.0f, _1291))) * 1.442695f) * _1269);
    }
    _1342 = _earthRadius;
    _1343 = _1342 + _110;
    _1349 = sqrt(((_111 * _111) + (_109 * _109)) + (_1343 * _1343));
    _1354 = dot(float3((_109 / _1349), (_1343 / _1349), (_111 / _1349)), float3(_1260, _1261, _1262));
    _1356 = _atmosphereThickness;
    _1360 = min(max(((_1349 - _1342) / _1356), 16.0f), (_1356 + -16.0f));
    _1368 = max(_1360, 0.0f);
    _1375 = (-0.0f - sqrt((_1368 + (_1342 * 2.0f)) * _1368)) / (_1368 + _1342);
    if (_1354 > _1375) {
      _1398 = ((exp2(log2(saturate((_1354 - _1375) / (1.0f - _1375))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _1398 = ((exp2(log2(saturate((_1375 - _1354) / (_1375 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
    _1403 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_1360 + -16.0f) / (_1356 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _1398), 0.0f);
    _1407 = _rayleighScatteringColor;
    _1420 = _mieAerosolDensity;
    _1421 = _mieAerosolAbsorption;
    _1425 = ((_1403.y * 2e-05f) * _1420) * (_1421 + 1.0f);
    _1427 = _ozoneRatio;
    _1443 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_1407)) >> 16) & 255)))) * 1.9607843e-07f) + (_1427 * 2.0556001e-06f)) * _1403.x) + _1425) * -1.442695f);
    _1444 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_1407)) >> 8) & 255)))) * 1.9607843e-07f) + (_1427 * 4.9788005e-06f)) * _1403.x) + _1425) * -1.442695f);
    _1445 = exp2(((((_1427 * 2.1360002e-07f) + (((float)((uint)((uint)(_1407 & 255)))) * 1.9607843e-07f)) * _1403.x) + _1425) * -1.442695f);
    _1464 = sqrt((_674 * _674) + (_676 * _676));
    _1466 = _cloudAltitude;
    _1471 = _1466 - (max(((_1464 * _1464) + -400000.0f), 0.0f) * 1e-06f);
    _1479 = _cloudThickness;
    _1483 = (_1479 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_1261 > 0.0f))) - (int)((int)(uint)((int)(_1261 < 0.0f)))))) * 0.5f))) + _1471;
    if (_110 < _1471) {
      _1486 = dot(float3(0.0f, 1.0f, 0.0f), float3(_1260, _1261, _1262));
      _1492 = select((abs(_1486) < 1e-08f), 1e+08f, ((_1483 - dot(float3(0.0f, 1.0f, 0.0f), float3(_109, _110, _111))) / _1486));
      _1498 = ((_1492 * _1260) + _109);
      _1499 = _1483;
      _1500 = ((_1492 * _1262) + _111);
    } else {
      _1498 = _109;
      _1499 = _110;
      _1500 = _111;
    }
    _1513 = _cloudScatteringCoefficient;
    _1514 = _distanceScale;
    _1522 = saturate(abs(_1261) * 4.0f);  // [sem: expr_sat]
    _1524 = (_1522 * _1522) * exp2(((_1514 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3((((_1498 - _670) * 5e-05f) + 0.5f), ((_1499 - _1466) / _1479), (((_1500 - _673) * 5e-05f) + 0.5f)), 0.0f)).x)) * (_1513 / _1514));
    _1531 = ((1.0f - _1524) * saturate(((_110 - _1466) - _1479) * 0.1f)) + _1524;
    _1533 = _cubemapViewPosRelative.w;
    _1535 = _1533 * (_1340 * min(_1172, _1244));
    _1537 = (_1535 * (((_1444 * 0.33951f) + (_1443 * 0.61312f)) + (_1445 * 0.04737f))) * _1531;
    _1539 = (_1535 * (((_1444 * 0.91636f) + (_1443 * 0.0702f)) + (_1445 * 0.01345f))) * _1531;
    _1541 = (_1535 * (((_1444 * 0.10958f) + (_1443 * 0.02062f)) + (_1445 * 0.8698f))) * _1531;
    _1543 = 0;
    while(true) {
      _1545 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1543) + (int)(20)))];
      _1546 = _1545.x;
      _1547 = _1545.y;
      _1548 = _1545.z;
      _1549 = _1545.w;
      _1563 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
      _1564 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
      _1565 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
      _1573 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1543) + (int)(36)))];
      _1574 = _1573.x;
      _1575 = _1573.y;
      _1576 = _1573.z;
      _1583 = (int)(floor(((_1563 + _102) * _1549) + _1574));
      _1584 = (int)(floor(((_1564 + _103) * _1549) + _1575));
      _1585 = (int)(floor(((_1565 + _104) * _1549) + _1576));
      if (!and(and(and(((int)_1583 >= (int)((int)(_1546 + -63.0f))), ((int)_1583 < (int)((int)(_1546 + 63.0f)))), and(((int)_1584 >= (int)((int)(_1547 + -31.0f))), ((int)_1584 < (int)((int)(_1547 + 31.0f))))), and(((int)_1585 >= (int)((int)(_1548 + -63.0f))), ((int)_1585 < (int)((int)(_1548 + 63.0f)))))) {
        _1598 = (int)(_1543) + (int)(1);
        if ((uint)_1598 < (uint)8) {
          _1543 = _1598;
          continue;
        } else {
          _1601 = -10000;
        }
      } else {
        _1601 = _1543;
      }
      break;
      break;
    }
    if ((uint)_1601 < (uint)3) {
      _1605 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.x;
      _1606 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.y;
      _1607 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.z;
      _1612 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x;
      _1613 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y;
      _1614 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z;
      _1615 = (_1605 * _102) + _1612;
      _1616 = (_1606 * _103) + _1613;
      _1617 = (_1607 * _104) + _1614;
      _1621 = 1.0f / ((float)((uint)((uint)(1) << (_1601 & 31))));
      _1622 = _1615 * _1621;
      _1623 = _1616 * _1621;
      _1625 = frac(_1617 * _1621);
      _1634 = ((((float)((uint)((uint)((uint)(_1601)) * (uint)(66)))) + 1.0f) + ((select((_1625 < 0.0f), 1.0f, 0.0f) + _1625) * 64.0f)) * 0.003787879f;
      // [sem: _3__36__0__1__g_indirectCacheVoxels_sampleLod]
      _1637 = __3__36__0__1__g_indirectCacheVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1622, _1623, _1634), 0.0f);
      // [sem: _3__36__0__1__g_indirectCacheChromaVoxels_sampleLod]
      _1643 = __3__36__0__1__g_indirectCacheChromaVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1622, _1623, _1634), 0.0f);
      _1659 = (max(0.0f, ((sqrt(((_1637.y * _1637.y) + (_1637.z * _1637.z)) + (_1637.w * _1637.w)) * 1.0233277f) + (_1637.x * 0.88622755f))) * 1.3333309f) - (_1643.y * 0.5f);
      _1662 = _1659 - (_1643.x * 0.5f);
      _1664 = max(0.0f, (_1662 + _1643.x));
      _1665 = max(0.0f, (_1659 + _1643.y));
      _1666 = max(0.0f, _1662);
      [branch]
      if (and((_1643.z == 0.0f), and(and((_1664 == 0.0f), (_1665 == 0.0f)), (_1666 == 0.0f)))) {
        _1676 = min((int)(3), (int)(((int)(_1601) + (int)(1))));
        if ((uint)_1676 < (uint)8) {
          _1680 = _1676;
          while(true) {
            _1682 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_1680)) + (uint)(20)))];
            _1683 = _1682.x;
            _1684 = _1682.y;
            _1685 = _1682.z;
            _1686 = _1682.w;
            _1700 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
            _1701 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
            _1702 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
            _1710 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_1680)) + (uint)(36)))];
            _1711 = _1710.x;
            _1712 = _1710.y;
            _1713 = _1710.z;
            _1720 = (int)(floor(((_1700 + _102) * _1686) + _1711));
            _1721 = (int)(floor(((_1701 + _103) * _1686) + _1712));
            _1722 = (int)(floor(((_1702 + _104) * _1686) + _1713));
            if (!and(and(and(((int)_1720 >= (int)((int)(_1683 + -63.0f))), ((int)_1720 < (int)((int)(_1683 + 63.0f)))), and(((int)_1721 >= (int)((int)(_1684 + -31.0f))), ((int)_1721 < (int)((int)(_1684 + 31.0f))))), and(((int)_1722 >= (int)((int)(_1685 + -63.0f))), ((int)_1722 < (int)((int)(_1685 + 63.0f)))))) {
              _1735 = (int)(_1680) + (int)(1);
              if ((uint)_1735 < (uint)8) {
                _1680 = _1735;
                continue;
              } else {
                _1738 = -10000;
              }
            } else {
              _1738 = _1680;
            }
            _1740 = _1738;
            break;
          }
        } else {
          _1740 = -10000;
        }
        if ((uint)_1740 < (uint)4) {
          _1746 = 1.0f / ((float)((uint)((uint)(1) << (_1740 & 31))));
          _1747 = _1746 * _1615;
          _1748 = _1746 * _1616;
          _1750 = frac(_1746 * _1617);
          _1759 = ((((float)((uint)((uint)((uint)(_1740)) * (uint)(66)))) + 1.0f) + ((select((_1750 < 0.0f), 1.0f, 0.0f) + _1750) * 64.0f)) * 0.003787879f;
          // [sem: _3__36__0__1__g_indirectCacheVoxels_sampleLod]
          _1760 = __3__36__0__1__g_indirectCacheVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1747, _1748, _1759), 0.0f);
          // [sem: _3__36__0__1__g_indirectCacheChromaVoxels_sampleLod]
          _1765 = __3__36__0__1__g_indirectCacheChromaVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1747, _1748, _1759), 0.0f);
          _1781 = (max(0.0f, ((sqrt(((_1760.y * _1760.y) + (_1760.z * _1760.z)) + (_1760.w * _1760.w)) * 1.0233277f) + (_1760.x * 0.88622755f))) * 1.3333309f) - (_1765.y * 0.5f);
          _1784 = _1781 - (_1765.x * 0.5f);
          _1786 = max(0.0f, (_1784 + _1765.x));
          _1787 = max(0.0f, (_1781 + _1765.y));
          _1788 = max(0.0f, _1784);
          if (and((_1765.z == 0.0f), and(and((_1786 == 0.0f), (_1787 == 0.0f)), (_1788 == 0.0f)))) {
            _1798 = 3;
            while(true) {
              _1800 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1798) + (int)(20)))];
              _1801 = _1800.x;
              _1802 = _1800.y;
              _1803 = _1800.z;
              _1804 = _1800.w;
              _1818 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
              _1819 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
              _1820 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
              _1828 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1798) + (int)(36)))];
              _1829 = _1828.x;
              _1830 = _1828.y;
              _1831 = _1828.z;
              _1838 = (int)(floor(((_1818 + _102) * _1804) + _1829));
              _1839 = (int)(floor(((_1819 + _103) * _1804) + _1830));
              _1840 = (int)(floor(((_1820 + _104) * _1804) + _1831));
              if (!and(and(and(((int)_1838 >= (int)((int)(_1801 + -63.0f))), ((int)_1838 < (int)((int)(_1801 + 63.0f)))), and(((int)_1839 >= (int)((int)(_1802 + -31.0f))), ((int)_1839 < (int)((int)(_1802 + 31.0f))))), and(((int)_1840 >= (int)((int)(_1803 + -63.0f))), ((int)_1840 < (int)((int)(_1803 + 63.0f)))))) {
                _1853 = (int)(_1798) + (int)(1);
                if ((uint)_1853 < (uint)8) {
                  _1798 = _1853;
                  continue;
                } else {
                  _1856 = -10000;
                }
              } else {
                _1856 = _1798;
              }
              break;
              break;
            }
            _1860 = 1.0f / ((float)((uint)((uint)(1) << (_1856 & 31))));
            _1861 = _1860 * _1615;
            _1862 = _1860 * _1616;
            _1864 = frac(_1860 * _1617);
            _1873 = ((((float)((uint)((uint)((uint)(_1856)) * (uint)(66)))) + 1.0f) + ((select((_1864 < 0.0f), 1.0f, 0.0f) + _1864) * 64.0f)) * 0.003787879f;
            // [sem: _3__36__0__1__g_indirectCacheVoxels_sampleLod]
            _1874 = __3__36__0__1__g_indirectCacheVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1861, _1862, _1873), 0.0f);
            // [sem: _3__36__0__1__g_indirectCacheChromaVoxels_sampleLod]
            _1879 = __3__36__0__1__g_indirectCacheChromaVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1861, _1862, _1873), 0.0f);
            _1895 = (max(0.0f, ((sqrt(((_1874.y * _1874.y) + (_1874.z * _1874.z)) + (_1874.w * _1874.w)) * 1.0233277f) + (_1874.x * 0.88622755f))) * 1.3333309f) - (_1879.y * 0.5f);
            _1898 = _1895 - (_1879.x * 0.5f);
            _1904 = max(0.0f, (_1898 + _1879.x));
            _1905 = max(0.0f, (_1895 + _1879.y));
            _1906 = max(0.0f, _1898);
            _1907 = _1879.z;
          } else {
            _1904 = _1786;
            _1905 = _1787;
            _1906 = _1788;
            _1907 = _1765.z;
          }
        } else {
          _1904 = _1664;
          _1905 = _1665;
          _1906 = _1666;
          _1907 = _1643.z;
        }
      } else {
        _1904 = _1664;
        _1905 = _1665;
        _1906 = _1666;
        _1907 = _1643.z;
      }
      _1908 = max(0.01f, _1907);
      _1919 = ((_1904 / _1908) * 3.1415927f);
      _1920 = ((_1905 / _1908) * 3.1415927f);
      _1921 = ((_1906 / _1908) * 3.1415927f);
      _1922 = saturate((_390 + -64.0f) * 0.0078125f);  // [sem: expr_sat]
    } else {
      _1919 = 0.0f;
      _1920 = 0.0f;
      _1921 = 0.0f;
      _1922 = 1.0f;  // [sem: expr_sat]
    }
    _1924 = _precomputedAmbient0.x;
    _1925 = _precomputedAmbient0.y;
    _1926 = _precomputedAmbient0.z;
    _1927 = _precomputedAmbient0.w;
    _1929 = _precomputedAmbient1.x;
    _1930 = _precomputedAmbient1.y;
    _1931 = _precomputedAmbient1.z;
    _1932 = _precomputedAmbient1.w;
    _1934 = _precomputedAmbient2.x;
    _1935 = _precomputedAmbient2.y;
    _1936 = _precomputedAmbient2.z;
    _1937 = _precomputedAmbient2.w;
    _1939 = _precomputedAmbient3.x;
    _1940 = _precomputedAmbient3.y;
    _1941 = _precomputedAmbient3.z;
    _1942 = _precomputedAmbient3.w;
    _1944 = _precomputedAmbient4.x;
    _1945 = _precomputedAmbient4.y;
    _1946 = _precomputedAmbient4.z;
    _1947 = _precomputedAmbient4.w;
    _1949 = _precomputedAmbient5.x;
    _1950 = _precomputedAmbient5.y;
    _1951 = _precomputedAmbient5.z;
    _1952 = _precomputedAmbient5.w;
    _1954 = _precomputedAmbient6.x;
    _1955 = _precomputedAmbient6.y;
    _1956 = _precomputedAmbient6.z;
    _1960 = _240 * -1.0233277f;
    _1961 = _241 * 1.0233277f;
    _1962 = _239 * -1.0233277f;
    _1964 = (_239 * 0.8580852f) * _240;
    _1965 = _241 * -0.8580852f;
    _1966 = _1965 * _240;
    _1969 = ((_241 * _241) * 0.74312484f) + -0.24770829f;
    _1970 = _1965 * _239;
    _1971 = ((_239 * _239) - (_240 * _240)) * 0.4290426f;
    _1999 = _102 - (_542 + (_247 * (_602 - _542)));
    _2000 = _103 - (_543 + (_247 * (_603 - _543)));
    _2001 = _104 - (_544 + (_247 * (_604 - _544)));
    _2007 = sqrt(((_2000 * _2000) + (_1999 * _1999)) + (_2001 * _2001));
    if (_270 > 5000.0f) {
      _2025 = (((saturate(max((_270 + -5000.0f), 0.0f) * 0.001f) * 10.0f) * exp2(log2(frac(sin(dot(float2(_62, _64), float2(127.1f, 311.7f))) * 437.545f)) * 0.45454544f)) + _2007);
    } else {
      _2025 = _2007;
    }
    if (_246) {
      _2036 = ((saturate(_2025 * 10.0f) * ((_242 - _2025) + ((_2025 - _242) * ((float)((bool)(_147)))))) + _2025);
    } else {
      _2036 = _2025;
    }
    _2037 = _2036 * 2.0f;
    _2047 = -0.0f - max(1e-05f, ((_2037 * _651) / _2036));
    _2048 = -0.0f - max(1e-05f, ((_2037 * _652) / _2036));
    _2049 = -0.0f - max(1e-05f, ((_2037 * _653) / _2036));
    _2050 = _2036 * 1.442695f;
    _2064 = max(1e-05f, _2036) * -1.442695f;
    _2068 = exp2(_2064 * _651);
    _2069 = exp2(_2064 * _652);
    _2070 = exp2(_2064 * _653);
    _2080 = _1260 + _272;
    _2081 = _1261 + _273;
    _2082 = _1262 + _274;
    _2084 = rsqrt(dot(float3(_2080, _2081, _2082), float3(_2080, _2081, _2082)));  // [sem: invLength]
    _2085 = _2084 * _2080;
    _2086 = _2084 * _2081;
    _2087 = _2084 * _2082;
    _2088 = dot(float3(_239, _240, _241), float3(_1260, _1261, _1262));
    _2089 = dot(float3(_239, _240, _241), float3(_2085, _2086, _2087));
    _2091 = dot(float3(_400, _401, _402), float3(_1260, _1261, _1262));
    _2093 = (_2091 * _2091) + 1.0f;
    _2094 = _2091 * 0.5f;
    _2107 = max(((_2093 / exp2(log2(1.0625f - _2094) * 1.5f)) * 0.054257367f), ((_2093 / exp2(log2(_2094 + 1.0625f) * 1.5f)) * 0.054257367f));
    _2110 = saturate(1.0f - saturate(dot(float3(_272, _273, _274), float3(_2085, _2086, _2087))));  // [sem: expr_sat]
    _2111 = _2110 * _2110;
    _2113 = (_2111 * _2111) * _2110;
    _2121 = (((dot(float3(_272, _273, _274), float3(_1260, _1261, _1262)) * 0.5f) + 0.5f) * _2036) + _2036;
    _2131 = -0.0f - max(1e-05f, ((_2121 * _651) / _2036));
    _2132 = -0.0f - max(1e-05f, ((_2121 * _652) / _2036));
    _2133 = -0.0f - max(1e-05f, ((_2121 * _653) / _2036));
    _2159 = (_275 * 0.9996f) + 0.0004f;
    _2168 = 1.0f - ((_2089 * _2089) * 0.9999998f);
    _2181 = -0.0f - min(0.0f, (-0.0f - ((((_666 * 0.2572201f) * (((max(0.0f, ((dot(float4(_1964, _1966, _1969, _1970), float4(_1929, _1930, _1931, _1932)) + dot(float4(0.88622755f, _1960, _1961, _1962), float4(_1924, _1925, _1926, _1927))) + (_1954 * _1971))) - _1919) * _1922) + _1919)) * ((exp2(_2050 * _2047) + -1.0f) / _2047)) + (((_1537 * _666) * _2107) * ((exp2(_2050 * _2131) + -1.0f) / _2131)))));
    _2182 = -0.0f - min(0.0f, (-0.0f - ((((_667 * 0.2572201f) * (((max(0.0f, ((dot(float4(0.88622755f, _1960, _1961, _1962), float4(_1934, _1935, _1936, _1937)) + (_1955 * _1971)) + dot(float4(_1964, _1966, _1969, _1970), float4(_1939, _1940, _1941, _1942)))) - _1920) * _1922) + _1920)) * ((exp2(_2050 * _2048) + -1.0f) / _2048)) + (((_1539 * _667) * _2107) * ((exp2(_2050 * _2132) + -1.0f) / _2132)))));
    _2183 = -0.0f - min(0.0f, (-0.0f - ((((_668 * 0.2572201f) * (((max(0.0f, ((dot(float4(0.88622755f, _1960, _1961, _1962), float4(_1944, _1945, _1946, _1947)) + (_1956 * _1971)) + dot(float4(_1964, _1966, _1969, _1970), float4(_1949, _1950, _1951, _1952)))) - _1921) * _1922) + _1921)) * ((exp2(_2050 * _2049) + -1.0f) / _2049)) + (((_1541 * _668) * _2107) * ((exp2(_2050 * _2133) + -1.0f) / _2133)))));
    _2185 = -0.0f - (saturate(_2088) * max((((0.5f / ((((_2088 * 0.9996f) + 0.0004f) * _275) + (_2088 * _2159))) * (lerp(_2113, 1.0f, 0.04f))) * (5.0929575e-08f / (_2168 * _2168))), 0.0f));
    _2189 = min(0.0f, (_1537 * _2185));
    _2190 = min(0.0f, (_1539 * _2185));
    _2191 = min(0.0f, (_1541 * _2185));
    _2192 = -0.0f - _2189;
    _2193 = -0.0f - _2190;
    _2194 = -0.0f - _2191;
    if (_261) {
      _2196 = (_240 < 0.0f);
      _2200 = select(_2196, (-0.0f - _239), _239);
      _2201 = select(_2196, (-0.0f - _240), _240);
      _2202 = select(_2196, (-0.0f - _241), _241);
      _2203 = (_163 < 0.0f);
      _2207 = select(_2203, (-0.0f - _162), _162);
      _2208 = select(_2203, (-0.0f - _163), _163);
      _2209 = select(_2203, (-0.0f - _164), _164);
      _2210 = -0.0f - _1260;
      _2211 = -0.0f - _1261;
      _2212 = -0.0f - _1262;
      _2213 = dot(float3(_2210, _2211, _2212), float3(_2200, _2201, _2202));
      _2217 = 1.0f - ((1.0f - (_2213 * _2213)) * 0.5627814f);
      _2218 = (_2217 >= 0.0f);
      _2219 = _1260 * -0.7501876f;
      _2220 = _1261 * -0.7501876f;
      _2221 = _1262 * -0.7501876f;
      _2224 = (_2213 * 0.7501876f) + sqrt(_2217);
      _2231 = select(_2218, (_2219 - (_2224 * _2200)), 0.0f);
      _2232 = select(_2218, (_2220 - (_2224 * _2201)), 0.0f);
      _2233 = select(_2218, (_2221 - (_2224 * _2202)), 0.0f);
      _2236 = dot(float3(_2210, _2211, _2212), float3(_2207, _2208, _2209));
      _2240 = 1.0f - ((1.0f - (_2236 * _2236)) * 0.5627814f);
      _2241 = (_2240 >= 0.0f);
      _2244 = (_2236 * 0.7501876f) + sqrt(_2240);
      _2251 = select(_2241, (_2219 - (_2244 * _2207)), 0.0f);
      _2252 = select(_2241, (_2220 - (_2244 * _2208)), 0.0f);
      _2253 = select(_2241, (_2221 - (_2244 * _2209)), 0.0f);
      _2256 = -0.0f - rsqrt(dot(float3(_2231, _2232, _2233), float3(_2231, _2232, _2233)));
      _2257 = _2231 * _2256;
      _2258 = _2232 * _2256;
      _2259 = _2233 * _2256;
      _2260 = -0.0f - rsqrt(dot(float3(_2251, _2252, _2253), float3(_2251, _2252, _2253)));
      _2261 = _2251 * _2260;
      _2262 = _2252 * _2260;
      _2263 = _2253 * _2260;
      _2266 = (_2262 * _1262) - (_2263 * _1261);
      _2269 = (_2263 * _1260) - (_2261 * _1262);
      _2272 = (_2261 * _1261) - (_2262 * _1260);
      _2275 = min(max(dot(float3(_2261, _2262, _2263), float3(_1260, _1261, _1262)), -0.999f), 1.0f);
      _2285 = dot(float3(_2266, _2269, _2272), float3(_2257, _2258, _2259));
      _2289 = _2275 + 1.0f;
      _2295 = ((((_2266 * _2285) / _2289) + (_2275 * _2257)) - (_2272 * _2258)) + (_2269 * _2259);
      _2298 = ((((_2269 * _2285) / _2289) + (_2275 * _2258)) - (_2266 * _2259)) + (_2272 * _2257);
      _2301 = (((_2275 * _2259) - (_2269 * _2257)) + (_2266 * _2258)) + ((_2272 * _2285) / _2289);
      _2303 = rsqrt(dot(float3(_2295, _2298, _2301), float3(_2295, _2298, _2301)));  // [sem: invLength]
      _2308 = saturate(dot(float3(_400, _401, _402), float3((_2295 * _2303), (_2298 * _2303), (_2301 * _2303))));  // [sem: expr_sat]
      _2311 = saturate((_1261 + -0.02f) * 7.692307f);  // [sem: expr_sat]
      _2318 = saturate((_2308 + -0.992f) * 133.33347f);  // [sem: expr_sat]
      _2323 = saturate((_2308 + -0.9f) * 10.869564f);  // [sem: expr_sat]
      _2328 = saturate((_2308 + -0.82f) * 6.249999f);  // [sem: expr_sat]
      _2342 = ((_2311 * _2311) * (3.0f - (_2311 * 2.0f))) * (((((_2323 * _2323) * 0.012f) * (3.0f - (_2323 * 2.0f))) + (((_2318 * _2318) * 0.075f) * (3.0f - (_2318 * 2.0f)))) + (((_2328 * _2328) * 0.025f) * (3.0f - (_2328 * 2.0f))));
      _2347 = (_2342 * _1537);
      _2348 = (_2342 * _1539);
      _2349 = (_2342 * _1541);
    } else {
      _2347 = 0.0f;
      _2348 = 0.0f;
      _2349 = 0.0f;
    }
    _2350 = _2189 * -20.0f;
    _2351 = _2190 * -20.0f;
    _2352 = _2191 * -20.0f;
    _2353 = select(_245, _2350, _2192);
    _2354 = select(_245, _2351, _2193);
    _2355 = select(_245, _2352, _2194);
    if (_245) {
      _2358 = _tiledRadianceCacheParams.x;
      _2366 = asint(__3__37__0__0__g_structureCounterBuffer.Load(4));
      _2373 = _exposure2.x;
      _2375 = ((int)((uint)(_2358))) & 31;
      // [sem: _3__36__0__0__g_manyLightsHitData_load]
      _2379 = __3__36__0__0__g_manyLightsHitData.Load(int3(((int)((int)(_336 * TEXCOORD.x)) >> _2375), ((int)((int)(_337 * TEXCOORD.y)) >> _2375), 0));
      _2386 = select((((int)(_2379.x) | (int)(_2379.y)) != 0), (((uint)((uint)(_2379.x)) >> 16) & 32767), 32767);
      if (and((_2386 != 32767), ((uint)_2386 < (uint)_2366))) {
        _2396 = __3__37__0__0__g_manyLightsDataBuffer[_2386]._position.x;
        _2397 = __3__37__0__0__g_manyLightsDataBuffer[_2386]._position.y;
        _2398 = __3__37__0__0__g_manyLightsDataBuffer[_2386]._position.z;
        _2400 = __3__37__0__0__g_manyLightsDataBuffer[_2386]._color.x;
        _2401 = __3__37__0__0__g_manyLightsDataBuffer[_2386]._color.y;
        _2402 = __3__37__0__0__g_manyLightsDataBuffer[_2386]._color.z;
        _2403 = __3__37__0__0__g_manyLightsDataBuffer[_2386]._color.w;
        _2405 = __3__37__0__0__g_manyLightsDataBuffer[_2386]._up.x;
        _2406 = __3__37__0__0__g_manyLightsDataBuffer[_2386]._up.y;
        _2408 = __3__37__0__0__g_manyLightsDataBuffer[_2386]._look.x;
        _2409 = __3__37__0__0__g_manyLightsDataBuffer[_2386]._look.y;
        _2410 = _2396 - _674;
        _2411 = _2397 - _675;
        _2412 = _2398 - _676;
        _2418 = sqrt(((_2410 * _2410) + (_2411 * _2411)) + (_2412 * _2412));
        _2419 = 1.0f / _2418;
        _2420 = _2419 * _2410;
        _2421 = _2419 * _2411;
        _2422 = _2419 * _2412;
        _2423 = (_2403 > 99999.0f);
        if (!_2423) {
          _2427 = _cavityParams.w;
          _2442 = min(min(512.0f, ((_2427 * 192.0f) + 128.0f)), ((((min(0.6f, ((_2427 * 0.2f) + 0.2f)) * 0.25f) / max(1e-06f, (_2373 * 8.0f))) * dot(float3(_2400, _2401, _2402), float3(0.212671f, 0.71516f, 0.072169f))) + 8.0f));
        } else {
          _2442 = _2403;
        }
        _2443 = abs(_2403);
        _2444 = _2418 * _2418;
        _2449 = select((_2443 > 99999.0f), 1.0f, (1.0f / max((_2443 * _2443), _2444)));
        _2453 = _2420 - _272;
        _2454 = _2421 - _273;
        _2455 = _2422 - _274;
        _2457 = rsqrt(dot(float3(_2453, _2454, _2455), float3(_2453, _2454, _2455)));  // [sem: invLength]
        _2458 = _2457 * _2453;
        _2459 = _2457 * _2454;
        _2460 = _2457 * _2455;
        _2461 = dot(float3(_162, _163, _164), float3(_2420, _2421, _2422));
        _2463 = saturate(dot(float3(_162, _163, _164), float3(_400, _401, _402)));  // [sem: expr_sat]
        _2465 = saturate(dot(float3(_162, _163, _164), float3(_2458, _2459, _2460)));  // [sem: expr_sat]
        if (!(_2461 <= 0.0f)) {
          _2470 = saturate(1.0f - dot(float3(_400, _401, _402), float3(_2458, _2459, _2460)));  // [sem: expr_sat]
          _2471 = _2470 * _2470;
          _2473 = (_2471 * _2471) * _2470;
          _2488 = 1.0f - ((_2465 * _2465) * 0.99f);
          _2496 = (max((((0.003183099f / (_2488 * _2488)) * (0.5f / ((((_2463 * 0.99f) + 0.010000001f) * _2461) + (_2463 * ((_2461 * 0.99f) + 0.010000001f))))) * (lerp(_2473, 1.0f, 0.04f))), 0.0f) * saturate(_2461));
        } else {
          _2496 = 0.0f;
        }
        bool __defer_2495_2505 = false;
        if ((_2423) || (and((_2418 < _2442), (dot(float3(((_2449 * _2400) * _2496), ((_2449 * _2401) * _2496), ((_2449 * _2402) * _2496)), float3(0.212671f, 0.71516f, 0.072169f)) > (_2373 * ((saturate(dot(float3(_670, _671, _673), float3(_674, _675, _676)) * 0.03125f) * 0.99f) + 0.01f)))))) {
          __defer_2495_2505 = true;
        } else {
          _2633 = _2353;
          _2634 = _2354;
          _2635 = _2355;
        }
        if (__defer_2495_2505) {
          _2514 = select(_2423, 1.0f, saturate(select(_2423, 1.0f, (1.0f / max((_2403 * _2403), _2444))))) * ((float)((bool)((((float)((uint)((uint)(_2379.x & 65535)))) * 0.01560998f) >= 1000.0f)));
          _2515 = _2514 * _2400;
          _2516 = _2514 * _2401;
          _2517 = _2514 * _2402;
          _2522 = f16tof32(((uint)(_2405 & 65535)));
          _2523 = f16tof32(((uint)((uint)((uint)(_2405)) >> 16)));
          _2524 = f16tof32(((uint)(_2406 & 65535)));
          _2525 = f16tof32(((uint)((uint)((uint)(_2406)) >> 16)));
          _2527 = rsqrt(dot(float3(_2522, _2523, _2524), float3(_2522, _2523, _2524)));  // [sem: invLength]
          _2531 = f16tof32(((uint)(_2408 & 65535)));
          _2532 = f16tof32(((uint)((uint)((uint)(_2408)) >> 16)));
          _2533 = f16tof32(((uint)(_2409 & 65535)));
          _2535 = rsqrt(dot(float3(_2531, _2532, _2533), float3(_2531, _2532, _2533)));  // [sem: invLength]
          _2536 = _2535 * _2531;
          _2537 = _2535 * _2532;
          _2538 = _2535 * _2533;
          if (!(!(_2525 >= 0.0f))) {
            _2548 = mad(_2422, (_2527 * _2524), mad(_2421, (_2527 * _2523), ((_2522 * _2420) * _2527)));
            _2551 = mad(_2422, _2538, mad(_2421, _2537, (_2536 * _2420)));
            _2559 = atan((-0.0f - _2551) / (-0.0f - _2548));
            _2562 = (_2548 > -0.0f);
            _2563 = (_2548 == -0.0f);
            _2564 = (_2551 <= -0.0f);
            _2565 = (_2551 > -0.0f);
            // [sem: _3__36__0__0__g_lightProfile_sampleLod]
            _2581 = __3__36__0__0__g_lightProfile.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((asin(dot(float3(_2420, _2421, _2422), float3(_2536, _2537, _2538))) * 0.31830987f) + 0.5f), ((abs(f16tof32(((uint)((uint)((uint)(_2409)) >> 16)))) * saturate(abs(select(and(_2563, _2564), 0.5f, select(and(_2563, _2565), -0.5f, (select(and(_2562, _2565), (_2559 + -3.1415927f), select(and(_2562, _2564), (_2559 + 3.1415927f), _2559)) * 0.31830987f)))))) + _2525)), 0.0f);
            _2587 = (_2581.x * _2515);
            _2588 = (_2581.x * _2516);
            _2589 = (_2581.x * _2517);
          } else {
            _2587 = _2515;
            _2588 = _2516;
            _2589 = _2517;
          }
          _2590 = _2420 + _272;
          _2591 = _2421 + _273;
          _2592 = _2422 + _274;
          _2594 = rsqrt(dot(float3(_2590, _2591, _2592), float3(_2590, _2591, _2592)));  // [sem: invLength]
          _2595 = _2594 * _2590;
          _2596 = _2594 * _2591;
          _2597 = _2594 * _2592;
          _2598 = dot(float3(_239, _240, _241), float3(_2420, _2421, _2422));
          _2599 = dot(float3(_239, _240, _241), float3(_2595, _2596, _2597));
          _2603 = saturate(1.0f - saturate(dot(float3(_272, _273, _274), float3(_2595, _2596, _2597))));  // [sem: expr_sat]
          _2604 = _2603 * _2603;
          _2606 = (_2604 * _2604) * _2603;
          _2618 = 1.0f - ((_2599 * _2599) * 0.9999998f);
          // [sem: expr_sat]
          _2625 = saturate(_2598) * max((((5.0929575e-08f / (_2618 * _2618)) * (0.5f / ((((_2598 * 0.9996f) + 0.0004f) * _275) + (_2598 * _2159)))) * (lerp(_2606, 1.0f, 0.04f))), 0.0f);
          _2633 = ((_2625 * _2587) + _2353);
          _2634 = ((_2625 * _2588) + _2354);
          _2635 = ((_2625 * _2589) + _2355);
        }
        _2646 = (-0.0f - min(0.0f, (-0.0f - _2633)));
        _2647 = (-0.0f - min(0.0f, (-0.0f - _2634)));
        _2648 = (-0.0f - min(0.0f, (-0.0f - _2635)));
      } else {
        _2646 = _2350;
        _2647 = _2351;
        _2648 = _2352;
      }
    } else {
      _2646 = _2192;
      _2647 = _2193;
      _2648 = _2194;
    }
    _2654 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticPointMirror, float2(_599, _600), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
    _2663 = sqrt(((_603 * _603) + (_602 * _602)) + (_604 * _604));
    _2665 = _volumeSize.z;
    _2667 = max(0.0f, (_2665 + -48.0f));
    _2668 = max(0.0f, _2663);
    if (!(_2668 <= 128.0f)) {
      if (!(_2667 <= 0.0f)) {
        _2689 = ((log2((((_2668 + -128.0f) * 0.0078125f) * (exp2(_2667 * 0.056583475f) + -1.0f)) + 1.0f) * 17.673004f) + 48.0f);
      } else {
        _2689 = 48.0f;
      }
    } else {
      _2689 = (log2((_2668 * 0.04351966f) + 1.0f) * 17.673004f);
    }
    _2690 = max(0.0f, _270);
    if (!(_2690 <= 128.0f)) {
      if (!(_2667 <= 0.0f)) {
        _2711 = ((log2((((_2690 + -128.0f) * 0.0078125f) * (exp2(_2667 * 0.056583475f) + -1.0f)) + 1.0f) * 17.673004f) + 48.0f);
      } else {
        _2711 = 48.0f;
      }
    } else {
      _2711 = (log2((_2690 * 0.04351966f) + 1.0f) * 17.673004f);
    }
    _2713 = _2711 / _2665;
    _2714 = _volumeSize.x;
    _2715 = _volumeSize.y;
    _2730 = min((1.0f - ((((float)((bool)((_336 - (_2714 * 4.0f)) > 0.0f))) + 0.5f) / _2714)), _599);
    _2731 = min((1.0f - ((((float)((bool)((_337 - (_2715 * 4.0f)) > 0.0f))) + 0.5f) / _2715)), _600);
    // [sem: _3__36__0__0__g_texFroxel_sampleLod]
    _2733 = __3__36__0__0__g_texFroxel.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_2730, _2731, (_2689 / _2665)), 0.0f);
    // [sem: _3__36__0__0__g_texFroxel_sampleLod]
    _2738 = __3__36__0__0__g_texFroxel.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_2730, _2731, _2713), 0.0f);
    _2744 = 1.0f / max(0.01f, _2738.w);  // [sem: _3__36__0__0__g_texFroxel_sampleLod_derived]
    _2748 = max(0.0f, (_2733.x - _2738.x));
    _2749 = max(0.0f, (_2733.y - _2738.y));
    _2750 = max(0.0f, (_2733.z - _2738.z));
    _2751 = _2744 * _2733.w;
    bool __defer_2710_2771 = false;
    if (_147) {
      _2772 = false;
      _2773 = _2751;
      _2774 = 0.0f;
      _2775 = 0.0f;
      _2776 = 0.0f;
      __defer_2710_2771 = true;
    } else {
      if (!(_121 == 29)) {
        if (!(_121 == 24)) {
          _2761 = (_2748 * _2744);
          _2762 = (_2749 * _2744);
          _2763 = (_2750 * _2744);
        } else {
          _2761 = 0.0f;
          _2762 = 0.0f;
          _2763 = 0.0f;
        }
        _2766 = or((_601 < 1e-07f), (_601 == 1.0f));
        _2772 = true;
        _2773 = select(_2766, 1.0f, _2751);
        _2774 = select(_2766, 0.0f, _2761);
        _2775 = select(_2766, 0.0f, _2762);
        _2776 = select(_2766, 0.0f, _2763);
        __defer_2710_2771 = true;
      } else {
        _2935 = 0.0f;
        _2936 = 0.0f;
        _2937 = 0.0f;
        _2938 = _2751;
        _2939 = false;
        _2940 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _2941 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _2942 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _2943 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        _2944 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        _2945 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
      }
    }
    if (__defer_2710_2771) {
      if (_121 == 24) {
        if (and((!(_601 == 1.0f)), (!or((_601 < 1e-07f), or((!(_270 <= 128.0f)), (!(_2663 > 128.0f))))))) {
          _2792 = (int)(saturate(_599) * _336);
          _2793 = (int)(saturate(_600) * _337);
          _2795 = _389 / max(1e-07f, _601);
          _2796 = 2.0f / _336;
          _2797 = 2.0f / _337;
          _2802 = (int)((int)((int)(_2792) % (int)(2)) << 1) + (int)(-1);
          _2805 = _2795;
          _2806 = _2795;
          _2807 = _2795;
          _2808 = 0;
          _2809 = 0;
          _2810 = 0;
          while(true) {
            _2811 = (int)(_2810) * (int)((int)((int)((int)(_2793) % (int)(2)) << 1) + (int)(-1));
            _2814 = (((float)((int)(_2811))) * _2797) + _600;
            _2820 = _nearFarProj.x;
            _2822 = _2820 / max(1e-07f, ((__3__36__0__0__g_depthHalf.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_599, _2814), 0.0f)).x));
            _2826 = abs(_2822 - _2795);
            _2827 = (_2826 < _2807);
            _2828 = select(_2827, _2826, _2807);
            _2836 = _2820 / max(1e-07f, ((__3__36__0__0__g_depthHalf.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(((((float)((int)(_2802))) * _2796) + _599), _2814), 0.0f)).x));
            _2837 = min(min(_2805, _2822), _2836);
            _2838 = max(max(_2806, _2822), _2836);
            _2840 = abs(_2836 - _2795);
            _2841 = (_2840 < _2828);
            _2843 = select(_2841, _2802, select(_2827, 0, _2808));
            _2845 = select(or(_2841, _2827), _2811, _2809);
            _2846 = (int)(_2810) + (int)(1);
            if (!(_2846 == 2)) {
              _2805 = _2837;
              _2806 = _2838;
              _2807 = select(_2841, _2840, _2828);
              _2808 = _2843;
              _2809 = _2845;
              _2810 = _2846;
              continue;
            }
            break;
            break;
          }
          if (((_2838 - _2837) / _2838) > ((max(0.0f, (_2837 + -20000.0f)) * 0.0001f) + 0.1f)) {
            _2900 = ((float)((int)(_2843)));
            _2901 = ((float)((int)(_2845)));
          } else {
            _2868 = (uint)((((float)((uint)((uint)(_2792)))) + ((float)((uint)((uint)(((int)((uint)((uint)(_710)) * (uint)(11))) & 1023))))) + (((float)((uint)((uint)(_2793)))) * _336));
            _2869 = (uint)((uint)(_2868)) >> 1;
            _2871 = (uint)((uint)(_2868)) >> 3;
            _2883 = (float)((uint)((uint)(_2868)));
            _2886 = 0.33676624f / sqrt(_2883 + -0.3f);
            _2891 = (_2886 + (_2883 * 0.7548776f)) * ((((float)((uint)((uint)(((int)((uint)((uint)(_2869)) * (uint)(-1029531031))) ^ _2871)))) * 2.3283064e-10f) + -0.5f);
            _2892 = (_2886 + (_2883 * 0.56984025f)) * ((((float)((uint)((uint)(((int)((uint)((uint)(((int)((uint)((uint)(_2869)) * (uint)(1103515245))) ^ 1)) * (uint)(1103515245))) ^ _2871)))) * 2.3283064e-10f) + -0.5f);
            _2900 = ((-0.5f - floor(_2891)) + _2891);
            _2901 = ((-0.5f - floor(_2892)) + _2892);
          }
          _2904 = (_2900 * _2796) + _599;
          _2905 = (_2901 * _2797) + _600;
          // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod]
          _2907 = __3__36__0__0__g_texSkyInscatter.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_2904, _2905), 0.0f);
          // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod]
          _2912 = __3__36__0__0__g_texSkyExtinction.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_2904, _2905), 0.0f);
          _2935 = _2774;
          _2936 = _2775;
          _2937 = _2776;
          _2938 = _2773;
          _2939 = _2772;
          _2940 = (-0.0f - min(0.0f, (-0.0f - _2907.x)));  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _2941 = (-0.0f - min(0.0f, (-0.0f - _2907.y)));  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _2942 = (-0.0f - min(0.0f, (-0.0f - _2907.z)));  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _2943 = (-0.0f - min(0.0f, (-0.0f - _2912.x)));  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
          _2944 = (-0.0f - min(0.0f, (-0.0f - _2912.y)));  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
          _2945 = (-0.0f - min(0.0f, (-0.0f - _2912.z)));  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        } else {
          _2935 = _2774;
          _2936 = _2775;
          _2937 = _2776;
          _2938 = _2773;
          _2939 = _2772;
          _2940 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _2941 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _2942 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _2943 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
          _2944 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
          _2945 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        }
      } else {
        _2935 = _2774;
        _2936 = _2775;
        _2937 = _2776;
        _2938 = _2773;
        _2939 = _2772;
        _2940 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _2941 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _2942 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _2943 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        _2944 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        _2945 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
      }
    }
    if (_147) {
      _2949 = saturate((_2713 + -0.75f) * 4.0f);  // [sem: expr_sat]
      _2960 = ((_2949 * (_2181 - _2748)) + _2748);
      _2961 = ((_2949 * (_2182 - _2749)) + _2749);
      _2962 = ((_2949 * (_2183 - _2750)) + _2750);
    } else {
      _2960 = _2181;
      _2961 = _2182;
      _2962 = _2183;
    }
    // RenoDX: >>> [Patch: RefractionNightInscatterAttenuation] [Version: 1.16.00]
    // Description: _2960/_2961/_2962 are the atmospheric in-scattering terms that this refraction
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
      _2960 *= _nightAtten;
      _2961 *= _nightAtten;
      _2962 *= _nightAtten;
    }
    // RenoDX: <<< [Patch: RefractionNightInscatterAttenuation]
    _2972 = (_121 == 24);
    _2977 = (int)((_599 * _336) + 0.5f);
    _2978 = (int)((_600 * _337) + 0.5f);
    [branch]
    if (_2972) {
      if (!(((((uint)(__3__36__0__0__g_sceneNormal.Load(int3(_2977, _2978, 0)))).x) & 1073741824) == 0)) {
        _3018 = exp2((saturate(_113.w) * 20.0f) + -8.0f) + -0.00390625f;  // [sem: _3__36__0__0__g_character_load_derived]
        _3019 = _3018 * select((_113.x < 0.04045f), (_113.x * 0.07739938f), exp2(log2((_113.x + 0.055f) * 0.94786733f) * 2.4f));
        _3020 = _3018 * select((_113.y < 0.04045f), (_113.y * 0.07739938f), exp2(log2((_113.y + 0.055f) * 0.94786733f) * 2.4f));
        _3021 = _3018 * select((_113.z < 0.04045f), (_113.z * 0.07739938f), exp2(log2((_113.z + 0.055f) * 0.94786733f) * 2.4f));
        _3034 = ((_3019 * 0.61312f) + (_3020 * 0.33951f)) + (_3021 * 0.04737f);
        _3035 = ((_3019 * 0.0702f) + (_3020 * 0.91636f)) + (_3021 * 0.01345f);
        _3036 = ((_3019 * 0.02062f) + (_3020 * 0.10958f)) + (_3021 * 0.8698f);
        _3037 = dot(float3(_3034, _3035, _3036), float3(0.212671f, 0.71516f, 0.072169f));
        _3040 = max(_3037, 1.0f) / max(_3037, 0.1f);
        _3045 = (_3034 * _3040);
        _3046 = (_3035 * _3040);
        _3047 = (_3036 * _3040);
        _3048 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
        _3049 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
        _3050 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      } else {
        _3045 = 0.0f;
        _3046 = 0.0f;
        _3047 = 0.0f;
        _3048 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
        _3049 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
        _3050 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      }
    } else {
      _3045 = 0.0f;
      _3046 = 0.0f;
      _3047 = 0.0f;
      _3048 = (_113.x * 4.0f);  // [sem: _3__36__0__0__g_character_load_derived]
      _3049 = (_113.y * 4.0f);  // [sem: _3__36__0__0__g_character_load_derived]
      _3050 = (_113.z * 4.0f);  // [sem: _3__36__0__0__g_character_load_derived]
    }
    // [sem: _3__36__0__0__g_texFroxelLight_sampleLod]
    _3052 = __3__36__0__0__g_texFroxelLight.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_2730, _2731, _2713), 0.0f);
    _3056 = 1.0f - _260;
    // [sem: _3__36__0__0__g_sceneSpecular_sampleLod]
    _3067 = __3__36__0__0__g_sceneSpecular.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y), 0.0f);
    _3074 = __3__36__0__0__g_baseColor.Load(int3(_2977, _2978, 0));  // [sem: _3__36__0__0__g_baseColor_load]
    _3080 = ((float)((uint)((uint)(((uint)((uint)(_3074.x)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _3083 = ((float)((uint)((uint)(_3074.x & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _3087 = ((float)((uint)((uint)(((uint)((uint)(_3074.y)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
    _3091 = saturate(_3080 * _3080);  // [sem: expr_sat]
    _3092 = saturate(_3083 * _3083);  // [sem: expr_sat]
    _3093 = saturate(_3087 * _3087);  // [sem: expr_sat]
    // [sem: _3__36__0__0__g_dlssRRNormalRoughnessOpaque_sampleLod]
    _3113 = __3__36__0__0__g_dlssRRNormalRoughnessOpaque.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_599, _600), 0.0f);
    _3119 = rsqrt(dot(float3(_3113.x, _3113.y, _3113.z), float3(_3113.x, _3113.y, _3113.z)));  // [sem: invLength]
    _3120 = _3119 * _3113.x;
    _3121 = _3119 * _3113.y;
    _3122 = _3119 * _3113.z;
    _3124 = rsqrt(dot(float3(_602, _603, _604), float3(_602, _603, _604)));  // [sem: invLength]
    _3132 = _3113.w * _3113.w;
    _3133 = abs(dot(float3(_3120, _3121, _3122), float3((-0.0f - (_602 * _3124)), (-0.0f - (_603 * _3124)), (-0.0f - (_604 * _3124)))));
    _3134 = _3133 * _3133;
    _3135 = _3134 * _3133;
    _3137 = (_3132 * _3132) * _3132;
    _3164 = mad(0.04f, max(0.0f, ((1.0f / dot(float3(mad(-1.36772f, _3135, mad(3.59685f, _3134, 1.0f)), mad(9.22949f, _3135, mad(-16.3174f, _3134, 9.04401f)), mad(-20.2123f, _3135, mad(19.7886f, _3134, 5.56589f))), float3(1.0f, _3132, _3137))) * dot(float2(mad(3.32707f, _3133, 0.0365463f), mad(-9.04756f, _3133, 9.0632f)), float2(1.0f, _3132)))), max(0.0f, ((1.0f / dot(float3(mad(59.4188f, _3135, mad(2.92338f, _3133, 1.0f)), mad(222.592f, _3135, mad(-27.0302f, _3133, 20.3225f)), mad(316.627f, _3135, mad(626.13f, _3133, 121.563f))), float3(1.0f, _3132, _3137))) * dot(float2(mad(-1.28514f, _3133, 0.99044f), mad(-0.755907f, _3133, 1.29678f)), float2(1.0f, _3132)))));
    __3__38__0__1__g_dlssRRDiffuseAlbedoUAV[int2(_56, _57)] = float4(saturate(((_3092 * 0.33951f) + (_3091 * 0.61312f)) + (_3093 * 0.04737f)), saturate(((_3092 * 0.91636f) + (_3091 * 0.0702f)) + (_3093 * 0.01345f)), saturate(((_3092 * 0.10958f) + (_3091 * 0.02062f)) + (_3093 * 0.8698f)), 1.0f);
    __3__38__0__1__g_dlssRRSpecularAlbedoUAV[int2(_56, _57)] = float4(_3164, _3164, _3164, 1.0f);
    __3__38__0__1__g_dlssRRNormalRoughnessUAV[int2(_56, _57)] = float4(_3120, _3121, _3122, _3113.w);
    [branch]
    if (_2972) {
      __3__38__0__1__g_depthOpaqueTintColorRefractedUAV[int2(_56, _57)] = int2(((int)min((uint)(16777215), (uint)(((int)((uint)((_601 * 1.6777215e+07f) + 0.499999f)))))), ((int)((int)((int)(((int)((uint)((uint)(saturate(sqrt(saturate(_2069))) * 255.0f)) << 8)) & 65280) | (int)(((int)((uint)((uint)(saturate(sqrt(saturate(_2068))) * 255.0f)) << 16)) & 16711680)) | (int)(((int)((uint)(saturate(sqrt(saturate(_2070))) * 255.0f))) & 255)) | (int)((int)((uint)((uint)(saturate(select(_2939, 1.0f, 0.0f)) * 255.0f)) << 24))));
    }
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The direct beam's transmittance is converted to working space earlier in this shader, and the lit refraction result carrying it is converted a second time here; because the matrix rows sum to one that second pass only desaturates. On uses the single conversion, so low-sun light keeps the colour of the sky it arrives through, while every other term of the output is unchanged. Off is the exact vanilla double conversion. The gate is on the whole assignment because the in-scattering terms and the froxel term are summed in a single interleaved expression, so the second matrix application is not a separable sub-expression.
    _3246 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (((((((((min(60000.0f, _2646) * _3056) + _2347) + _2960) + 0.0f) + 0.0f) + ((_2068 * _315) * (((((_3045 + _2654.x) * _2943) + _2940) * _2938) + _2935))) + select(_246, (_3048 * _3052.x), 0.0f)) + (_3067.x * _316))) : (((((((((min(60000.0f, _2646) * _3056) + _2347) + (_2960 * 0.61312f)) + (_2961 * 0.33951f)) + (_2962 * 0.04737f)) + ((_2068 * _315) * (((((_3045 + _2654.x) * _2943) + _2940) * _2938) + _2935))) + select(_246, (_3048 * _3052.x), 0.0f)) + (_3067.x * _316)));
    _3247 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (((((((((min(60000.0f, _2647) * _3056) + _2348) + 0.0f) + _2961) + 0.0f) + ((_2069 * _315) * (((((_3046 + _2654.y) * _2944) + _2941) * _2938) + _2936))) + select(_246, (_3049 * _3052.y), 0.0f)) + (_3067.y * _316))) : (((((((((min(60000.0f, _2647) * _3056) + _2348) + (_2960 * 0.0702f)) + (_2961 * 0.91636f)) + (_2962 * 0.01345f)) + ((_2069 * _315) * (((((_3046 + _2654.y) * _2944) + _2941) * _2938) + _2936))) + select(_246, (_3049 * _3052.y), 0.0f)) + (_3067.y * _316)));
    _3248 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (((((((((min(60000.0f, _2648) * _3056) + _2349) + 0.0f) + 0.0f) + _2962) + ((_2070 * _315) * (((((_3047 + _2654.z) * _2945) + _2942) * _2938) + _2937))) + select(_246, (_3050 * _3052.z), 0.0f)) + (_3067.z * _316))) : (((((((((min(60000.0f, _2648) * _3056) + _2349) + (_2960 * 0.02062f)) + (_2961 * 0.10958f)) + (_2962 * 0.8698f)) + ((_2070 * _315) * (((((_3047 + _2654.z) * _2945) + _2942) * _2938) + _2937))) + select(_246, (_3050 * _3052.z), 0.0f)) + (_3067.z * _316)));
    // RenoDX: <<< [Patch: DirectLightMatrixFix]
    _3249 = 1.0f;  // [sem: _3__36__0__0__g_sceneColor_sampleLod_derived]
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
    float _rndx_refraction_shadow_weight = saturate(_243 * float((bool)_246) * saturate((_2036 - 0.04f) * 16.0f));
    if (MATERIAL_IMPROVEMENTS == 1.f && _rndx_refraction_shadow_weight > 0.0f) {
      float _rndx_surface_shadow = min(_1172, _1244);
      float _rndx_soft_shadow = lerp(1.0f, max(0.3f, _rndx_surface_shadow), _rndx_refraction_shadow_weight);
      float3 _rndx_scene_through = float3(
        (_2068 * _315) * (((((_3045 + _2654.x) * _2943) + _2940) * _2938) + _2935),
        (_2069 * _315) * (((((_3046 + _2654.y) * _2944) + _2941) * _2938) + _2936),
        (_2070 * _315) * (((((_3047 + _2654.z) * _2945) + _2942) * _2938) + _2937)
      );
      float3 _rndx_lit = (float3(_3246, _3247, _3248) - _rndx_scene_through) * _rndx_soft_shadow + _rndx_scene_through;
      _3246 = _rndx_lit.x;
      _3247 = _rndx_lit.y;
      _3248 = _rndx_lit.z;
    }
    // RenoDX: <<< [Patch: RefractionSurfaceShadowGate]
  }
  SV_Target.x = _3246;
  SV_Target.y = _3247;
  SV_Target.z = _3248;
  SV_Target.w = _3249;
  return SV_Target;
}
