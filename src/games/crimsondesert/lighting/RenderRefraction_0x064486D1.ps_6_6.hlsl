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

Texture2D<float> __3__36__0__0__g_depthHalf : register(t39, space36);

RWTexture2D<uint2> __3__38__0__1__g_depthOpaqueTintColorRefractedUAV : register(u0, space38);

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
  int _592;
  int _593;
  int _594;
  float _625;
  float _626;
  float _627;
  float _628;
  float _629;
  float _630;
  int _882;
  float _918;
  float _919;
  float _920;
  float _921;
  int _922;
  int _961;
  float _997;
  float _998;
  float _999;
  float _1000;
  int _1001;
  int _1002;
  int _1003;
  int _1055;
  float _1092;
  float _1093;
  float _1094;
  float _1095;
  int _1096;
  int _1097;
  int _1143;
  float _1174;
  float _1175;
  float _1176;
  float _1177;
  int _1178;
  int _1179;
  float _1198;
  float _1270;
  float _1286;
  float _1287;
  float _1288;
  float _1310;
  float _1342;
  float _1366;
  float _1424;
  float _1524;
  float _1525;
  float _1526;
  int _1569;
  int _1627;
  int _1706;
  int _1764;
  int _1766;
  int _1824;
  int _1882;
  float _1930;
  float _1931;
  float _1932;
  float _1933;
  float _1945;
  float _1946;
  float _1947;
  float _1948;
  float _2051;
  float _2062;
  float _2373;
  float _2374;
  float _2375;
  float _2468;
  float _2522;
  float _2613;
  float _2614;
  float _2615;
  float _2659;
  float _2660;
  float _2661;
  float _2672;
  float _2673;
  float _2674;
  float _2715;
  float _2737;
  float _2786;
  float _2787;
  float _2788;
  bool _2797;
  float _2798;
  float _2799;
  float _2800;
  float _2801;
  float _2829;
  float _2830;
  float _2831;
  int _2832;
  int _2833;
  int _2834;
  float _2924;
  float _2925;
  float _2959;
  float _2960;
  float _2961;
  float _2962;
  bool _2963;
  float _2964;
  float _2965;
  float _2966;
  float _2967;
  float _2968;
  float _2969;
  float _2984;
  float _2985;
  float _2986;
  float _3064;
  float _3065;
  float _3066;
  float _3194;
  float _3195;
  float _3196;
  float _3197;
  float _3198;
  float _3199;
  float _3200;
  float _3201;
  float _3202;
  float _3203;
  float _3204;
  float _3205;
  int _3220;
  int _3485;
  float _3486;
  float _3487;
  float _3488;
  float _3489;
  float _3490;
  float _3491;
  int _3522;
  float _3540;
  int _3541;
  float _3586;
  float _3587;
  float _3588;
  float _3589;
  float _3615;
  float _3616;
  float _3617;
  float _3618;
  float _3619;
  float _3620;
  float _3621;
  float _3622;
  float _3644;
  float _3653;
  float _3654;
  float _3655;
  float _3656;
  float _3714;
  float _3715;
  float _3716;
  int _3751;
  int _3809;
  float _3850;
  float _3855;
  float _3856;
  float _3857;
  float _3896;
  float _3897;
  float _3898;
  float _3899;
  float _3900;
  float _3901;
  float _3902;
  float _3903;
  float _3904;
  float _3905;
  float _4010;
  float _4011;
  float _4012;
  float _4013;
  float _4026;
  float _4027;
  float _4028;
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
  float _371;
  float _375;
  float _379;
  float _383;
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
  uint _568;
  bool _575;
  uint2 _584;
  float _597;
  float _599;
  float _601;
  float _602;
  float _618;
  float4 _641;
  float _646;
  float _659;
  float _660;
  float _661;
  float _662;
  float _663;
  float _664;
  float _677;
  float _678;
  float _679;
  float _692;
  float _693;
  float _694;
  float _696;
  float _697;
  float _698;
  float _699;
  float _700;
  float _701;
  float _702;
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
  float _734;
  int _736;
  float _737;
  float _739;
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
  uint _853;
  uint _861;
  uint _869;
  bool _871;
  float _897;
  float _898;
  float _899;
  float _900;
  bool _911;
  float _924;
  float _925;
  float _926;
  float _928;
  float _929;
  float _930;
  float _932;
  float _933;
  float _934;
  float _936;
  float _937;
  float _938;
  float _950;
  float _976;
  float _977;
  bool _988;
  bool _1004;
  float _1007;
  float _1008;
  float _1009;
  float _1011;
  float _1012;
  float _1013;
  float _1014;
  float _1015;
  float _1016;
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
  float _1044;
  float _1056;
  float _1057;
  float _1064;
  float _1066;
  float _1070;
  float _1071;
  float _1072;
  float _1073;
  bool _1084;
  float _1099;
  float _1100;
  float _1101;
  float _1102;
  float _1103;
  float _1104;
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
  float _1132;
  float _1154;
  float _1155;
  bool _1166;
  float _1182;
  float _1183;
  float _1200;
  float _1201;
  float _1202;
  float _1204;
  float _1205;
  float _1206;
  float _1208;
  float _1209;
  float _1210;
  float _1212;
  float _1213;
  float _1214;
  float _1218;
  float _1222;
  float _1226;
  float _1241;
  float4 _1245;
  float _1250;
  float _1255;
  float _1257;
  float _1264;
  float _1273;
  bool _1274;
  float _1277;
  float _1280;
  float _1281;
  float _1283;
  float _1284;
  float _1291;
  float _1295;
  float _1297;
  float _1301;
  float _1302;
  float _1305;
  float _1312;
  float _1317;
  float _1319;
  float _1327;
  float _1329;
  float _1333;
  float _1334;
  float _1337;
  float _1344;
  float _1349;
  float _1351;
  float _1357;
  float _1358;
  float _1359;
  float _1360;
  float _1368;
  float _1369;
  float _1375;
  float _1380;
  float _1382;
  float _1386;
  float _1394;
  float _1401;
  float2 _1429;
  int _1433;
  float _1446;
  float _1447;
  float _1451;
  float _1453;
  float _1469;
  float _1470;
  float _1471;
  float _1490;
  float _1492;
  float _1497;
  float _1505;
  float _1509;
  float _1512;
  float _1518;
  float _1539;
  float _1540;
  float _1548;
  float _1550;
  float _1557;
  float _1559;
  float _1561;
  float _1563;
  float _1565;
  float _1567;
  float4 _1571;
  float _1572;
  float _1573;
  float _1574;
  float _1575;
  float _1589;
  float _1590;
  float _1591;
  float4 _1599;
  float _1600;
  float _1601;
  float _1602;
  int _1609;
  int _1610;
  int _1611;
  int _1624;
  float _1631;
  float _1632;
  float _1633;
  float _1638;
  float _1639;
  float _1640;
  float _1641;
  float _1642;
  float _1643;
  float _1647;
  float _1648;
  float _1649;
  float _1651;
  float _1660;
  float4 _1663;
  float4 _1669;
  float _1685;
  float _1688;
  float _1690;
  float _1691;
  float _1692;
  int _1702;
  float4 _1708;
  float _1709;
  float _1710;
  float _1711;
  float _1712;
  float _1726;
  float _1727;
  float _1728;
  float4 _1736;
  float _1737;
  float _1738;
  float _1739;
  int _1746;
  int _1747;
  int _1748;
  int _1761;
  float _1772;
  float _1773;
  float _1774;
  float _1776;
  float _1785;
  float4 _1786;
  float4 _1791;
  float _1807;
  float _1810;
  float _1812;
  float _1813;
  float _1814;
  float4 _1826;
  float _1827;
  float _1828;
  float _1829;
  float _1830;
  float _1844;
  float _1845;
  float _1846;
  float4 _1854;
  float _1855;
  float _1856;
  float _1857;
  int _1864;
  int _1865;
  int _1866;
  int _1879;
  float _1886;
  float _1887;
  float _1888;
  float _1890;
  float _1899;
  float4 _1900;
  float4 _1905;
  float _1921;
  float _1924;
  float _1934;
  float _1950;
  float _1951;
  float _1952;
  float _1953;
  float _1955;
  float _1956;
  float _1957;
  float _1958;
  float _1960;
  float _1961;
  float _1962;
  float _1963;
  float _1965;
  float _1966;
  float _1967;
  float _1968;
  float _1970;
  float _1971;
  float _1972;
  float _1973;
  float _1975;
  float _1976;
  float _1977;
  float _1978;
  float _1980;
  float _1981;
  float _1982;
  float _1986;
  float _1987;
  float _1988;
  float _1990;
  float _1991;
  float _1992;
  float _1995;
  float _1996;
  float _1997;
  float _2025;
  float _2026;
  float _2027;
  float _2033;
  float _2063;
  float _2073;
  float _2074;
  float _2075;
  float _2076;
  float _2090;
  float _2094;
  float _2095;
  float _2096;
  float _2106;
  float _2107;
  float _2108;
  float _2110;
  float _2111;
  float _2112;
  float _2113;
  float _2114;
  float _2115;
  float _2117;
  float _2119;
  float _2120;
  float _2133;
  float _2136;
  float _2137;
  float _2139;
  float _2147;
  float _2157;
  float _2158;
  float _2159;
  float _2185;
  float _2194;
  float _2207;
  float _2208;
  float _2209;
  float _2211;
  float _2215;
  float _2216;
  float _2217;
  float _2218;
  float _2219;
  float _2220;
  bool _2222;
  float _2226;
  float _2227;
  float _2228;
  bool _2229;
  float _2233;
  float _2234;
  float _2235;
  float _2236;
  float _2237;
  float _2238;
  float _2239;
  float _2243;
  bool _2244;
  float _2245;
  float _2246;
  float _2247;
  float _2250;
  float _2257;
  float _2258;
  float _2259;
  float _2262;
  float _2266;
  bool _2267;
  float _2270;
  float _2277;
  float _2278;
  float _2279;
  float _2282;
  float _2283;
  float _2284;
  float _2285;
  float _2286;
  float _2287;
  float _2288;
  float _2289;
  float _2292;
  float _2295;
  float _2298;
  float _2301;
  float _2311;
  float _2315;
  float _2321;
  float _2324;
  float _2327;
  float _2329;
  float _2334;
  float _2337;
  float _2344;
  float _2349;
  float _2354;
  float _2368;
  float _2376;
  float _2377;
  float _2378;
  float _2379;
  float _2380;
  float _2381;
  float _2384;
  int _2392;
  float _2399;
  int _2401;
  uint2 _2405;
  int _2412;
  float _2422;
  float _2423;
  float _2424;
  float _2426;
  float _2427;
  float _2428;
  float _2429;
  int _2431;
  int _2432;
  int _2434;
  int _2435;
  float _2436;
  float _2437;
  float _2438;
  float _2444;
  float _2445;
  float _2446;
  float _2447;
  float _2448;
  bool _2449;
  float _2453;
  float _2469;
  float _2470;
  float _2475;
  float _2479;
  float _2480;
  float _2481;
  float _2483;
  float _2484;
  float _2485;
  float _2486;
  float _2487;
  float _2489;
  float _2491;
  float _2496;
  float _2497;
  float _2499;
  float _2514;
  float _2540;
  float _2541;
  float _2542;
  float _2543;
  float _2548;
  float _2549;
  float _2550;
  float _2551;
  float _2553;
  float _2557;
  float _2558;
  float _2559;
  float _2561;
  float _2562;
  float _2563;
  float _2564;
  float _2574;
  float _2577;
  float _2585;
  bool _2588;
  bool _2589;
  bool _2590;
  bool _2591;
  float _2607;
  float _2616;
  float _2617;
  float _2618;
  float _2620;
  float _2621;
  float _2622;
  float _2623;
  float _2624;
  float _2625;
  float _2629;
  float _2630;
  float _2632;
  float _2644;
  float _2651;
  float4 _2680;
  float _2689;
  float _2691;
  float _2693;
  float _2694;
  float _2716;
  float _2739;
  float _2740;
  float _2741;
  float _2756;
  float _2757;
  float4 _2759;
  float4 _2764;
  float _2770;
  float _2774;
  float _2775;
  float _2776;
  float _2777;
  bool _2791;
  int _2816;
  int _2817;
  float _2819;
  float _2820;
  float _2821;
  int _2826;
  int _2835;
  float _2838;
  float _2844;
  float _2846;
  float _2850;
  bool _2851;
  float _2852;
  float _2860;
  float _2861;
  float _2862;
  float _2864;
  bool _2865;
  int _2867;
  int _2869;
  int _2870;
  uint _2892;
  int _2893;
  int _2895;
  float _2907;
  float _2910;
  float _2915;
  float _2916;
  float _2928;
  float _2929;
  float4 _2931;
  float4 _2936;
  float _2973;
  int _3001;
  int _3002;
  uint _3004;
  float _3037;
  float _3038;
  float _3039;
  float _3040;
  float _3053;
  float _3054;
  float _3055;
  float _3056;
  float _3059;
  float _3068;
  float _3070;
  uint4 _3071;
  float _3078;
  float _3081;
  float _3085;
  float _3088;
  float _3092;
  float _3096;
  float _3097;
  float _3098;
  float _3114;
  float _3115;
  float _3116;
  bool _3119;
  float _3135;
  float _3136;
  float _3137;
  float _3139;
  float _3145;
  float _3146;
  float _3147;
  float _3155;
  float _3162;
  float _3185;
  float _3186;
  float _3187;
  float _3189;
  uint _3225;
  float _3226;
  float _3237;
  float _3238;
  float _3243;
  float _3259;
  float _3260;
  float _3270;
  float _3273;
  float _3280;
  float _3283;
  float _3286;
  float _3287;
  float _3289;
  float _3292;
  float _3293;
  float _3294;
  float _3295;
  float _3304;
  float _3308;
  float _3312;
  float _3314;
  float _3315;
  float _3316;
  float _3317;
  float _3322;
  float _3326;
  float _3327;
  float _3328;
  float _3333;
  float _3346;
  float _3348;
  float _3350;
  float _3352;
  float _3354;
  float _3356;
  float _3360;
  float _3363;
  float _3369;
  float _3371;
  float _3372;
  float _3373;
  float _3374;
  float _3376;
  float _3377;
  float _3378;
  float _3379;
  float _3381;
  float _3382;
  float _3383;
  float _3384;
  float _3386;
  float _3387;
  float _3388;
  float _3389;
  float _3401;
  float _3405;
  float _3409;
  float _3410;
  float _3411;
  float _3427;
  float _3428;
  float _3429;
  float _3430;
  float _3434;
  float _3435;
  float _3447;
  float _3448;
  float _3454;
  float _3455;
  float _3464;
  float _3466;
  float _3468;
  float _3469;
  float _3476;
  float _3483;
  float _3492;
  uint _3500;
  float _3504;
  float _3506;
  float _3508;
  float _3513;
  bool _3519;
  int _3520;
  float _3532;
  bool _3546;
  float _3548;
  float _3549;
  float _3550;
  float _3557;
  float _3569;
  float _3570;
  float _3576;
  float _3591;
  float _3597;
  float _3609;
  float _3610;
  float _3623;
  bool _3631;
  float _3636;
  float _3637;
  float _3638;
  float _3639;
  float _3640;
  int _3641;
  float _3662;
  float _3663;
  float _3664;
  float _3676;
  float _3677;
  float _3678;
  float _3681;
  float _3682;
  float _3693;
  bool _3709;
  float _3728;
  float4 _3738;
  float4 _3746;
  float4 _3753;
  float _3754;
  float _3755;
  float _3756;
  float _3757;
  float _3771;
  float _3772;
  float _3773;
  float4 _3781;
  float _3782;
  float _3783;
  float _3784;
  int _3791;
  int _3792;
  int _3793;
  int _3806;
  float _3813;
  float _3814;
  float _3815;
  float _3820;
  float _3821;
  float _3822;
  float _3829;
  float _3833;
  float _3862;
  float2 _3880;
  float4 _3907;
  float _3911;
  float4 _3925;
  float _4016;
  float _4029;
  float _4030;
  float _4031;
  float _4032;
  float _4033;
  float _4034;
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
    _4010 = _127.x;
    _4011 = _127.y;
    _4012 = _127.z;
    _4013 = _127.w;  // [sem: _3__36__0__0__g_sceneColor_sampleLod_derived]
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
    _371 = mad(_356, _65, (_351 * _63));
    _375 = mad(_357, _65, (_352 * _63));
    _379 = mad(_358, _65, (_353 * _63));
    _383 = mad(_359, _65, (_354 * _63));
    _385 = mad(_364, _349, _383) + _369;
    _386 = (mad(_361, _349, _371) + _366) / _385;
    _387 = (mad(_362, _349, _375) + _367) / _385;
    _388 = (mad(_363, _349, _379) + _368) / _385;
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
    // [sem: _3__36__0__0__g_depthOpaque_load]
    _568 = __3__36__0__0__g_depthOpaque.Load(int3(((int)(select(((_548 & 1) == 0), _554, (1.0f - _554)) * _337)), ((int)(select(((_549 & 1) == 0), _555, (1.0f - _555)) * _338)), 0));
    _575 = (_122 == 24);
    [branch]
    if (_575) {
      // [sem: _3__36__0__0__g_waterNormalDepth_load]
      _584 = __3__36__0__0__g_waterNormalDepth.Load(int3(((int)((_533 * _337) + 0.5f)), ((int)((_534 * _338) + 0.5f)), 0));
      _592 = select(and((_584.x != 0), (_584.y != 0)), _584.y, _568.x);
      _593 = _584.x;  // [sem: _3__36__0__0__g_waterNormalDepth_load_derived]
      _594 = _584.y;  // [sem: _3__36__0__0__g_waterNormalDepth_load_derived]
    } else {
      _592 = _568.x;
      _593 = 0;  // [sem: _3__36__0__0__g_waterNormalDepth_load_derived]
      _594 = 0;  // [sem: _3__36__0__0__g_waterNormalDepth_load_derived]
    }
    _597 = ((float)((uint)((uint)(_592 & 16777215)))) * 5.960465e-08f;
    _599 = (_533 * 2.0f) + -1.0f;
    _601 = 1.0f - (_534 * 2.0f);
    _602 = max(1e-07f, _597);
    _618 = mad(_364, _602, mad(_359, _601, (_599 * _354))) + _369;
    if (!(!(_597 >= _60.x))) {
      _625 = TEXCOORD.x;
      _626 = TEXCOORD.y;
      _627 = _348;
      _628 = _386;
      _629 = _387;
      _630 = _388;
    } else {
      _625 = _533;
      _626 = _534;
      _627 = _597;
      _628 = ((mad(_361, _602, mad(_356, _601, (_599 * _351))) + _366) / _618);
      _629 = ((mad(_362, _602, mad(_357, _601, (_599 * _352))) + _367) / _618);
      _630 = ((mad(_363, _602, mad(_358, _601, (_599 * _353))) + _368) / _618);
    }
    _641 = __3__36__0__0__g_extinction.Load(int3(_57, _58, 0));  // [sem: _3__36__0__0__g_extinction_load]
    _646 = _641.w * 10.0f;  // [sem: _3__36__0__0__g_extinction_load_derived]
    _659 = _646 / (((max(0.001f, _641.x) + -1.0f) * _244) + 1.0f);
    _660 = _646 / (((max(0.001f, _641.y) + -1.0f) * _244) + 1.0f);
    _661 = _646 / (((max(0.001f, _641.z) + -1.0f) * _244) + 1.0f);
    _662 = _659 * _641.x;
    _663 = _660 * _641.y;
    _664 = _661 * _641.z;
    _677 = ((_660 * 0.33951f) + (_659 * 0.61312f)) + (_661 * 0.04737f);
    _678 = ((_660 * 0.91636f) + (_659 * 0.0702f)) + (_661 * 0.01345f);
    _679 = ((_660 * 0.10958f) + (_659 * 0.02062f)) + (_661 * 0.8698f);
    _692 = ((_663 * 0.33951f) + (_662 * 0.61312f)) + (_664 * 0.04737f);
    _693 = ((_663 * 0.91636f) + (_662 * 0.0702f)) + (_664 * 0.01345f);
    _694 = ((_663 * 0.10958f) + (_662 * 0.02062f)) + (_664 * 0.8698f);
    _696 = _viewPos.x;
    _697 = _viewPos.y;
    _698 = -0.0f - _697;
    _699 = _viewPos.z;
    _700 = _110 - _696;
    _701 = _111 - _697;
    _702 = _112 - _699;
    _704 = _dynmaicShadowSizeAndInvSize.y;
    _705 = _dynmaicShadowSizeAndInvSize.z;
    _706 = _dynmaicShadowSizeAndInvSize.w;
    _708 = _dynamicShadowProjRelativeTexScale[1][0].x;
    _709 = _dynamicShadowProjRelativeTexScale[1][1].x;
    _710 = _dynamicShadowProjRelativeTexScale[1][2].x;
    _712 = _dynamicShadowProjRelativeTexScale[1][0].y;
    _713 = _dynamicShadowProjRelativeTexScale[1][1].y;
    _714 = _dynamicShadowProjRelativeTexScale[1][2].y;
    _716 = _dynamicShadowProjRelativeTexScale[1][0].z;
    _717 = _dynamicShadowProjRelativeTexScale[1][1].z;
    _718 = _dynamicShadowProjRelativeTexScale[1][2].z;
    _720 = _dynamicShadowProjRelativeTexScale[1][0].w;
    _721 = _dynamicShadowProjRelativeTexScale[1][1].w;
    _722 = _dynamicShadowProjRelativeTexScale[1][2].w;
    _734 = mad(_718, _702, mad(_714, _701, (_710 * _700))) + _722;
    _736 = _frameNumber.x;
    _737 = (float)((uint)((uint)(_58)));
    _739 = (float)((uint)((uint)(_57)));
    _749 = (uint)((uint)((((int)((uint)((uint)((uint)(_736)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_736)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_736)) >> 5) + (int)(-939442524)))) + (uint)((uint)((_337 * _737) + _739));
    _757 = (uint)((uint)((((int)((uint)((uint)((uint)(_749)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_749)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_749)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_736));
    _765 = (uint)((uint)((((int)((uint)((uint)((uint)(_757)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_757)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_757)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_749));
    _773 = (uint)((uint)((((int)((uint)((uint)((uint)(_765)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_765)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_765)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_757));
    _781 = (uint)((uint)((((int)((uint)((uint)((uint)(_773)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_773)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_773)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_765));
    _789 = (uint)((uint)((((int)((uint)((uint)((uint)(_781)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_781)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_781)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_773));
    _797 = (uint)((uint)((((int)((uint)((uint)((uint)(_789)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_789)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_789)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_781));
    _805 = (uint)((uint)((((int)((uint)((uint)((uint)(_797)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_797)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_797)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_789));
    _813 = (uint)((uint)((((int)((uint)((uint)((uint)(_805)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_805)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_805)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_797));
    _821 = (uint)((uint)((((int)((uint)((uint)((uint)(_813)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_813)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_813)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_805));
    _829 = (uint)((uint)((((int)((uint)((uint)((uint)(_821)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_821)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_821)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_813));
    _837 = (uint)((uint)((((int)((uint)((uint)((uint)(_829)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_829)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_829)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_821));
    _845 = (uint)((uint)((((int)((uint)((uint)((uint)(_837)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_837)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_837)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_829));
    _853 = (uint)((uint)((((int)((uint)((uint)((uint)(_845)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_845)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_845)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_837));
    _861 = (uint)((uint)((((int)((uint)((uint)((uint)(_853)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_853)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_853)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_845));
    _869 = (uint)((uint)((((int)((uint)((uint)((uint)(_861)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_861)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_861)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_853));
    _871 = ((_861 & 16777215) == 0);
    if (_871) {
      _882 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_869)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_869)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_869)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_861))));
    } else {
      _882 = _861;
    }
    _897 = (mad(_716, _702, mad(_712, _701, (_708 * _700))) + _720) + (((_705 * 9.834767e-08f) * ((float)((uint)((uint)(((int)((uint)((uint)(_882)) * (uint)(48271))) & 16777215))))) - (_705 * 0.82500005f));
    _898 = (mad(_717, _702, mad(_713, _701, (_709 * _700))) + _721) + (((_706 * 9.834767e-08f) * ((float)((uint)((uint)(((int)((uint)((uint)(_882)) * (uint)(-1964877855))) & 16777215))))) - (_706 * 0.82500005f));
    _899 = 4.0f / _704;
    _900 = 1.0f - _899;
    if (!or(or((!(_897 >= _899)), (!(_897 <= _900))), (!(_898 <= _900)))) {
      _911 = and((_734 >= -1.0f), and((_734 <= 1.0f), (_898 >= _899)));
      _918 = select(_911, _897, 0.0f);
      _919 = select(_911, _898, 0.0f);
      _920 = select(_911, _734, 0.0f);
      _921 = select(_911, 2e-05f, 0.0f);
      _922 = ((int)(uint)(_911));
    } else {
      _918 = 0.0f;
      _919 = 0.0f;
      _920 = 0.0f;
      _921 = 0.0f;
      _922 = 0;
    }
    _924 = _dynamicShadowProjRelativeTexScale[0][0].x;
    _925 = _dynamicShadowProjRelativeTexScale[0][1].x;
    _926 = _dynamicShadowProjRelativeTexScale[0][2].x;
    _928 = _dynamicShadowProjRelativeTexScale[0][0].y;
    _929 = _dynamicShadowProjRelativeTexScale[0][1].y;
    _930 = _dynamicShadowProjRelativeTexScale[0][2].y;
    _932 = _dynamicShadowProjRelativeTexScale[0][0].z;
    _933 = _dynamicShadowProjRelativeTexScale[0][1].z;
    _934 = _dynamicShadowProjRelativeTexScale[0][2].z;
    _936 = _dynamicShadowProjRelativeTexScale[0][0].w;
    _937 = _dynamicShadowProjRelativeTexScale[0][1].w;
    _938 = _dynamicShadowProjRelativeTexScale[0][2].w;
    _950 = mad(_934, _702, mad(_930, _701, (_926 * _700))) + _938;
    if (_871) {
      _961 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_869)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_869)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_869)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_861))));
    } else {
      _961 = _861;
    }
    _976 = (mad(_932, _702, mad(_928, _701, (_924 * _700))) + _936) + (((_705 * 1.9669534e-07f) * ((float)((uint)((uint)(((int)((uint)((uint)(_961)) * (uint)(48271))) & 16777215))))) - (_705 * 1.6500001f));
    _977 = (mad(_933, _702, mad(_929, _701, (_925 * _700))) + _937) + (((_706 * 1.9669534e-07f) * ((float)((uint)((uint)(((int)((uint)((uint)(_961)) * (uint)(-1964877855))) & 16777215))))) - (_706 * 1.6500001f));
    if (!or(or((!(_976 >= _899)), (!(_976 <= _900))), (!(_977 <= _900)))) {
      _988 = and((_950 >= -1.0f), and((_950 <= 1.0f), (_977 >= _899)));
      _997 = select(_988, _976, _918);
      _998 = select(_988, _977, _919);
      _999 = select(_988, _950, _920);
      _1000 = select(_988, 5e-06f, _921);
      _1001 = select(_988, 1, _922);
      _1002 = select(_988, 1, _922);
      _1003 = select(_988, 0, _922);
    } else {
      _997 = _918;
      _998 = _919;
      _999 = _920;
      _1000 = _921;
      _1001 = _922;
      _1002 = _922;
      _1003 = _922;
    }
    _1004 = (_1002 == 0);
    [branch]
    if (_1004) {
      _1007 = _shadowSizeAndInvSize.y;
      _1008 = _shadowSizeAndInvSize.z;
      _1009 = _shadowSizeAndInvSize.w;
      _1011 = _staticShadowPosition[1].x;
      _1012 = _staticShadowPosition[1].y;
      _1013 = _staticShadowPosition[1].z;
      _1014 = _110 - _1011;
      _1015 = _111 - _1012;
      _1016 = _112 - _1013;
      _1018 = _shadowProjRelativeTexScale[1][0].x;
      _1019 = _shadowProjRelativeTexScale[1][1].x;
      _1020 = _shadowProjRelativeTexScale[1][2].x;
      _1022 = _shadowProjRelativeTexScale[1][0].y;
      _1023 = _shadowProjRelativeTexScale[1][1].y;
      _1024 = _shadowProjRelativeTexScale[1][2].y;
      _1026 = _shadowProjRelativeTexScale[1][0].z;
      _1027 = _shadowProjRelativeTexScale[1][1].z;
      _1028 = _shadowProjRelativeTexScale[1][2].z;
      _1030 = _shadowProjRelativeTexScale[1][0].w;
      _1031 = _shadowProjRelativeTexScale[1][1].w;
      _1032 = _shadowProjRelativeTexScale[1][2].w;
      _1044 = mad(_1028, _1016, mad(_1024, _1015, (_1020 * _1014))) + _1032;
      if (_871) {
        _1055 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_869)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_869)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_869)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_861))));
      } else {
        _1055 = _861;
      }
      _1056 = _1008 * 2.0f;
      _1057 = _1009 * 2.0f;
      _1064 = _1008 * 2.3841858e-07f;
      _1066 = _1009 * 2.3841858e-07f;
      _1070 = (mad(_1026, _1016, mad(_1022, _1015, (_1018 * _1014))) + _1030) + ((((float)((uint)((uint)(((int)((uint)((uint)(_1055)) * (uint)(48271))) & 16777215)))) * _1064) - _1056);
      _1071 = (mad(_1027, _1016, mad(_1023, _1015, (_1019 * _1014))) + _1031) + ((((float)((uint)((uint)(((int)((uint)((uint)(_1055)) * (uint)(-1964877855))) & 16777215)))) * _1066) - _1057);
      _1072 = 2.0f / _1007;
      _1073 = 1.0f - _1072;
      if (!or(or((!(_1070 >= _1072)), (!(_1070 <= _1073))), (!(_1071 <= _1073)))) {
        _1084 = and((_1044 >= 0.0001f), and((_1044 <= 1.0f), (_1071 >= _1072)));
        _1092 = select(_1084, _1070, _997);
        _1093 = select(_1084, _1071, _998);
        _1094 = select(_1084, _1044, _999);
        _1095 = select(_1084, 0.0002f, _1000);
        _1096 = select(_1084, 1, _1001);
        _1097 = select(_1084, 1, _1003);
      } else {
        _1092 = _997;
        _1093 = _998;
        _1094 = _999;
        _1095 = _1000;
        _1096 = _1001;
        _1097 = _1003;
      }
      _1099 = _staticShadowPosition[0].x;
      _1100 = _staticShadowPosition[0].y;
      _1101 = _staticShadowPosition[0].z;
      _1102 = _110 - _1099;
      _1103 = _111 - _1100;
      _1104 = _112 - _1101;
      _1106 = _shadowProjRelativeTexScale[0][0].x;
      _1107 = _shadowProjRelativeTexScale[0][1].x;
      _1108 = _shadowProjRelativeTexScale[0][2].x;
      _1110 = _shadowProjRelativeTexScale[0][0].y;
      _1111 = _shadowProjRelativeTexScale[0][1].y;
      _1112 = _shadowProjRelativeTexScale[0][2].y;
      _1114 = _shadowProjRelativeTexScale[0][0].z;
      _1115 = _shadowProjRelativeTexScale[0][1].z;
      _1116 = _shadowProjRelativeTexScale[0][2].z;
      _1118 = _shadowProjRelativeTexScale[0][0].w;
      _1119 = _shadowProjRelativeTexScale[0][1].w;
      _1120 = _shadowProjRelativeTexScale[0][2].w;
      _1132 = mad(_1116, _1104, mad(_1112, _1103, (_1108 * _1102))) + _1120;
      if (_871) {
        _1143 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_869)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_869)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_869)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_861))));
      } else {
        _1143 = _861;
      }
      _1154 = (mad(_1114, _1104, mad(_1110, _1103, (_1106 * _1102))) + _1118) + ((((float)((uint)((uint)(((int)((uint)((uint)(_1143)) * (uint)(48271))) & 16777215)))) * _1064) - _1056);
      _1155 = (mad(_1115, _1104, mad(_1111, _1103, (_1107 * _1102))) + _1119) + ((((float)((uint)((uint)(((int)((uint)((uint)(_1143)) * (uint)(-1964877855))) & 16777215)))) * _1066) - _1057);
      if (!or(or((!(_1154 >= _1072)), (!(_1154 <= _1073))), (!(_1155 <= _1073)))) {
        _1166 = and((_1132 >= 0.0001f), and((_1132 <= 1.0f), (_1155 >= _1072)));
        _1174 = select(_1166, _1154, _1092);
        _1175 = select(_1166, _1155, _1093);
        _1176 = select(_1166, _1132, _1094);
        _1177 = select(_1166, 0.0002f, _1095);
        _1178 = select(_1166, 1, _1096);
        _1179 = select(_1166, 0, _1097);
      } else {
        _1174 = _1092;
        _1175 = _1093;
        _1176 = _1094;
        _1177 = _1095;
        _1178 = _1096;
        _1179 = _1097;
      }
    } else {
      _1174 = _997;
      _1175 = _998;
      _1176 = _999;
      _1177 = _1000;
      _1178 = _1001;
      _1179 = _1003;
    }
    [branch]
    if (!(_1178 == 0)) {
      _1182 = _1176 - _1177;
      _1183 = (float)((uint)((uint)(_1179)));
      if (_1004) {
        // [sem: expr_sat]
        _1198 = saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1174, _1175, _1183), _1182)).x));
      } else {
        // [sem: expr_sat]
        _1198 = saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1174, _1175, _1183), _1182)).x));
      }
    } else {
      _1198 = 1.0f;  // [sem: expr_sat]
    }
    _1200 = _terrainShadowProjRelativeTexScale[0].x;
    _1201 = _terrainShadowProjRelativeTexScale[1].x;
    _1202 = _terrainShadowProjRelativeTexScale[2].x;
    _1204 = _terrainShadowProjRelativeTexScale[0].y;
    _1205 = _terrainShadowProjRelativeTexScale[1].y;
    _1206 = _terrainShadowProjRelativeTexScale[2].y;
    _1208 = _terrainShadowProjRelativeTexScale[0].z;
    _1209 = _terrainShadowProjRelativeTexScale[1].z;
    _1210 = _terrainShadowProjRelativeTexScale[2].z;
    _1212 = _terrainShadowProjRelativeTexScale[0].w;
    _1213 = _terrainShadowProjRelativeTexScale[1].w;
    _1214 = _terrainShadowProjRelativeTexScale[2].w;
    _1218 = mad(_1208, _702, mad(_1204, _701, (_1200 * _700))) + _1212;
    _1222 = mad(_1209, _702, mad(_1205, _701, (_1201 * _700))) + _1213;
    _1226 = mad(_1210, _702, mad(_1206, _701, (_1202 * _700))) + _1214;
    if (saturate(_1218) == _1218) {
      if (and((_1226 >= 0.0001f), and((_1226 <= 1.0f), (saturate(_1222) == _1222)))) {
        _1241 = frac((_1218 * 1024.0f) + -0.5f);
        _1245 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_1218, _1222));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
        _1250 = _1226 + -0.005f;
        _1255 = select((_1245.w > _1250), 1.0f, 0.0f);
        _1257 = select((_1245.x > _1250), 1.0f, 0.0f);
        _1264 = ((select((_1245.z > _1250), 1.0f, 0.0f) - _1255) * _1241) + _1255;
        // [sem: expr_sat]
        _1270 = saturate((((((select((_1245.y > _1250), 1.0f, 0.0f) - _1257) * _1241) + _1257) - _1264) * frac((_1222 * 1024.0f) + -0.5f)) + _1264);
      } else {
        _1270 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _1270 = 1.0f;  // [sem: expr_sat]
    }
    _1273 = _sunDirection.y;
    _1274 = (_1273 > 0.0f);
    bool __branch_chain_1269;
    if (_1274) {
      __branch_chain_1269 = true;
    } else {
      _1277 = _moonDirection.y;
      if (_1273 > _1277) {
        __branch_chain_1269 = true;
      } else {
        __branch_chain_1269 = false;
      }
    }
    if (__branch_chain_1269) {
      _1280 = _sunDirection.x;
      _1281 = _sunDirection.z;
      _1286 = _1280;
      _1287 = _1273;
      _1288 = _1281;
    } else {
      _1283 = _moonDirection.x;
      _1284 = _moonDirection.z;
      _1286 = _1283;
      _1287 = _1277;
      _1288 = _1284;
    }
    bool __defer_1285_1293 = false;
    if (_1274) {
      __defer_1285_1293 = true;
    } else {
      _1291 = _moonDirection.y;
      if (_1273 > _1291) {
        __defer_1285_1293 = true;
      } else {
        _1327 = _precomputedAmbient7.w;
        _1329 = _underwaterLightExtinction;
        if (!(_1329 == 0.0f)) {
          _1333 = _atmosphereSeaBaseline;
          _1334 = _underwaterExtinctionStartDepth;
          _1337 = _underwaterExtinctionEndDepth;
          _1342 = saturate(((_698 - _1334) + _1333) / (_1337 - _1334));  // [sem: expr_sat]
        } else {
          _1342 = 0.0f;  // [sem: expr_sat]
        }
        _1344 = _underwatertExtinctionScale.x;
        _1349 = _exposure0.x;
        _1351 = _inverseExposureBoostMax;
        _1357 = _moonDirection.x;
        _1358 = _moonDirection.z;
        _1359 = _sunDirection.x;
        _1360 = _sunDirection.z;
        _1366 = ((exp2(((-0.0f - ((_1329 * _1342) * _1344)) / min(_1351, max(1.0f, _1349))) * 1.442695f) * _1327) * (0.5f - (dot(float3(_1359, _1273, _1360), float3(_1357, _1291, _1358)) * 0.5f)));
      }
    }
    if (__defer_1285_1293) {
      _1295 = _precomputedAmbient7.y;
      _1297 = _underwaterLightExtinction;
      if (!(_1297 == 0.0f)) {
        _1301 = _atmosphereSeaBaseline;
        _1302 = _underwaterExtinctionStartDepth;
        _1305 = _underwaterExtinctionEndDepth;
        _1310 = saturate(((_698 - _1302) + _1301) / (_1305 - _1302));  // [sem: expr_sat]
      } else {
        _1310 = 0.0f;  // [sem: expr_sat]
      }
      _1312 = _underwatertExtinctionScale.x;
      _1317 = _exposure0.x;
      _1319 = _inverseExposureBoostMax;
      _1366 = (exp2(((-0.0f - ((_1297 * _1310) * _1312)) / min(_1319, max(1.0f, _1317))) * 1.442695f) * _1295);
    }
    _1368 = _earthRadius;
    _1369 = _1368 + _111;
    _1375 = sqrt(((_112 * _112) + (_110 * _110)) + (_1369 * _1369));
    _1380 = dot(float3((_110 / _1375), (_1369 / _1375), (_112 / _1375)), float3(_1286, _1287, _1288));
    _1382 = _atmosphereThickness;
    _1386 = min(max(((_1375 - _1368) / _1382), 16.0f), (_1382 + -16.0f));
    _1394 = max(_1386, 0.0f);
    _1401 = (-0.0f - sqrt((_1394 + (_1368 * 2.0f)) * _1394)) / (_1394 + _1368);
    if (_1380 > _1401) {
      _1424 = ((exp2(log2(saturate((_1380 - _1401) / (1.0f - _1401))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _1424 = ((exp2(log2(saturate((_1401 - _1380) / (_1401 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
    _1429 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_1386 + -16.0f) / (_1382 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _1424), 0.0f);
    _1433 = _rayleighScatteringColor;
    _1446 = _mieAerosolDensity;
    _1447 = _mieAerosolAbsorption;
    _1451 = ((_1429.y * 2e-05f) * _1446) * (_1447 + 1.0f);
    _1453 = _ozoneRatio;
    _1469 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_1433)) >> 16) & 255)))) * 1.9607843e-07f) + (_1453 * 2.0556001e-06f)) * _1429.x) + _1451) * -1.442695f);
    _1470 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_1433)) >> 8) & 255)))) * 1.9607843e-07f) + (_1453 * 4.9788005e-06f)) * _1429.x) + _1451) * -1.442695f);
    _1471 = exp2(((((_1453 * 2.1360002e-07f) + (((float)((uint)((uint)(_1433 & 255)))) * 1.9607843e-07f)) * _1429.x) + _1451) * -1.442695f);
    _1490 = sqrt((_700 * _700) + (_702 * _702));
    _1492 = _cloudAltitude;
    _1497 = _1492 - (max(((_1490 * _1490) + -400000.0f), 0.0f) * 1e-06f);
    _1505 = _cloudThickness;
    _1509 = (_1505 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_1287 > 0.0f))) - (int)((int)(uint)((int)(_1287 < 0.0f)))))) * 0.5f))) + _1497;
    if (_111 < _1497) {
      _1512 = dot(float3(0.0f, 1.0f, 0.0f), float3(_1286, _1287, _1288));
      _1518 = select((abs(_1512) < 1e-08f), 1e+08f, ((_1509 - dot(float3(0.0f, 1.0f, 0.0f), float3(_110, _111, _112))) / _1512));
      _1524 = ((_1518 * _1286) + _110);
      _1525 = _1509;
      _1526 = ((_1518 * _1288) + _112);
    } else {
      _1524 = _110;
      _1525 = _111;
      _1526 = _112;
    }
    _1539 = _cloudScatteringCoefficient;
    _1540 = _distanceScale;
    _1548 = saturate(abs(_1287) * 4.0f);  // [sem: expr_sat]
    _1550 = (_1548 * _1548) * exp2(((_1540 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3((((_1524 - _696) * 5e-05f) + 0.5f), ((_1525 - _1492) / _1505), (((_1526 - _699) * 5e-05f) + 0.5f)), 0.0f)).x)) * (_1539 / _1540));
    _1557 = ((1.0f - _1550) * saturate(((_111 - _1492) - _1505) * 0.1f)) + _1550;
    _1559 = _cubemapViewPosRelative.w;
    _1561 = _1559 * (_1366 * min(_1198, _1270));
    _1563 = (_1561 * (((_1470 * 0.33951f) + (_1469 * 0.61312f)) + (_1471 * 0.04737f))) * _1557;
    _1565 = (_1561 * (((_1470 * 0.91636f) + (_1469 * 0.0702f)) + (_1471 * 0.01345f))) * _1557;
    _1567 = (_1561 * (((_1470 * 0.10958f) + (_1469 * 0.02062f)) + (_1471 * 0.8698f))) * _1557;
    _1569 = 0;
    while(true) {
      _1571 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1569) + (int)(20)))];
      _1572 = _1571.x;
      _1573 = _1571.y;
      _1574 = _1571.z;
      _1575 = _1571.w;
      _1589 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
      _1590 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
      _1591 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
      _1599 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1569) + (int)(36)))];
      _1600 = _1599.x;
      _1601 = _1599.y;
      _1602 = _1599.z;
      _1609 = (int)(floor(((_1589 + _103) * _1575) + _1600));
      _1610 = (int)(floor(((_1590 + _104) * _1575) + _1601));
      _1611 = (int)(floor(((_1591 + _105) * _1575) + _1602));
      if (!and(and(and(((int)_1609 >= (int)((int)(_1572 + -63.0f))), ((int)_1609 < (int)((int)(_1572 + 63.0f)))), and(((int)_1610 >= (int)((int)(_1573 + -31.0f))), ((int)_1610 < (int)((int)(_1573 + 31.0f))))), and(((int)_1611 >= (int)((int)(_1574 + -63.0f))), ((int)_1611 < (int)((int)(_1574 + 63.0f)))))) {
        _1624 = (int)(_1569) + (int)(1);
        if ((uint)_1624 < (uint)8) {
          _1569 = _1624;
          continue;
        } else {
          _1627 = -10000;
        }
      } else {
        _1627 = _1569;
      }
      break;
      break;
    }
    if ((uint)_1627 < (uint)3) {
      _1631 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.x;
      _1632 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.y;
      _1633 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.z;
      _1638 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x;
      _1639 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y;
      _1640 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z;
      _1641 = (_1631 * _103) + _1638;
      _1642 = (_1632 * _104) + _1639;
      _1643 = (_1633 * _105) + _1640;
      _1647 = 1.0f / ((float)((uint)((uint)(1) << (_1627 & 31))));
      _1648 = _1641 * _1647;
      _1649 = _1642 * _1647;
      _1651 = frac(_1643 * _1647);
      _1660 = ((((float)((uint)((uint)((uint)(_1627)) * (uint)(66)))) + 1.0f) + ((select((_1651 < 0.0f), 1.0f, 0.0f) + _1651) * 64.0f)) * 0.003787879f;
      // [sem: _3__36__0__1__g_indirectCacheVoxels_sampleLod]
      _1663 = __3__36__0__1__g_indirectCacheVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1648, _1649, _1660), 0.0f);
      // [sem: _3__36__0__1__g_indirectCacheChromaVoxels_sampleLod]
      _1669 = __3__36__0__1__g_indirectCacheChromaVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1648, _1649, _1660), 0.0f);
      _1685 = (max(0.0f, ((sqrt(((_1663.y * _1663.y) + (_1663.z * _1663.z)) + (_1663.w * _1663.w)) * 1.0233277f) + (_1663.x * 0.88622755f))) * 1.3333309f) - (_1669.y * 0.5f);
      _1688 = _1685 - (_1669.x * 0.5f);
      _1690 = max(0.0f, (_1688 + _1669.x));
      _1691 = max(0.0f, (_1685 + _1669.y));
      _1692 = max(0.0f, _1688);
      [branch]
      if (and((_1669.z == 0.0f), and(and((_1690 == 0.0f), (_1691 == 0.0f)), (_1692 == 0.0f)))) {
        _1702 = min((int)(3), (int)(((int)(_1627) + (int)(1))));
        if ((uint)_1702 < (uint)8) {
          _1706 = _1702;
          while(true) {
            _1708 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_1706)) + (uint)(20)))];
            _1709 = _1708.x;
            _1710 = _1708.y;
            _1711 = _1708.z;
            _1712 = _1708.w;
            _1726 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
            _1727 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
            _1728 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
            _1736 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_1706)) + (uint)(36)))];
            _1737 = _1736.x;
            _1738 = _1736.y;
            _1739 = _1736.z;
            _1746 = (int)(floor(((_1726 + _103) * _1712) + _1737));
            _1747 = (int)(floor(((_1727 + _104) * _1712) + _1738));
            _1748 = (int)(floor(((_1728 + _105) * _1712) + _1739));
            if (!and(and(and(((int)_1746 >= (int)((int)(_1709 + -63.0f))), ((int)_1746 < (int)((int)(_1709 + 63.0f)))), and(((int)_1747 >= (int)((int)(_1710 + -31.0f))), ((int)_1747 < (int)((int)(_1710 + 31.0f))))), and(((int)_1748 >= (int)((int)(_1711 + -63.0f))), ((int)_1748 < (int)((int)(_1711 + 63.0f)))))) {
              _1761 = (int)(_1706) + (int)(1);
              if ((uint)_1761 < (uint)8) {
                _1706 = _1761;
                continue;
              } else {
                _1764 = -10000;
              }
            } else {
              _1764 = _1706;
            }
            _1766 = _1764;
            break;
          }
        } else {
          _1766 = -10000;
        }
        if ((uint)_1766 < (uint)4) {
          _1772 = 1.0f / ((float)((uint)((uint)(1) << (_1766 & 31))));
          _1773 = _1772 * _1641;
          _1774 = _1772 * _1642;
          _1776 = frac(_1772 * _1643);
          _1785 = ((((float)((uint)((uint)((uint)(_1766)) * (uint)(66)))) + 1.0f) + ((select((_1776 < 0.0f), 1.0f, 0.0f) + _1776) * 64.0f)) * 0.003787879f;
          // [sem: _3__36__0__1__g_indirectCacheVoxels_sampleLod]
          _1786 = __3__36__0__1__g_indirectCacheVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1773, _1774, _1785), 0.0f);
          // [sem: _3__36__0__1__g_indirectCacheChromaVoxels_sampleLod]
          _1791 = __3__36__0__1__g_indirectCacheChromaVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1773, _1774, _1785), 0.0f);
          _1807 = (max(0.0f, ((sqrt(((_1786.y * _1786.y) + (_1786.z * _1786.z)) + (_1786.w * _1786.w)) * 1.0233277f) + (_1786.x * 0.88622755f))) * 1.3333309f) - (_1791.y * 0.5f);
          _1810 = _1807 - (_1791.x * 0.5f);
          _1812 = max(0.0f, (_1810 + _1791.x));
          _1813 = max(0.0f, (_1807 + _1791.y));
          _1814 = max(0.0f, _1810);
          if (and((_1791.z == 0.0f), and(and((_1812 == 0.0f), (_1813 == 0.0f)), (_1814 == 0.0f)))) {
            _1824 = 3;
            while(true) {
              _1826 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1824) + (int)(20)))];
              _1827 = _1826.x;
              _1828 = _1826.y;
              _1829 = _1826.z;
              _1830 = _1826.w;
              _1844 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
              _1845 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
              _1846 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
              _1854 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1824) + (int)(36)))];
              _1855 = _1854.x;
              _1856 = _1854.y;
              _1857 = _1854.z;
              _1864 = (int)(floor(((_1844 + _103) * _1830) + _1855));
              _1865 = (int)(floor(((_1845 + _104) * _1830) + _1856));
              _1866 = (int)(floor(((_1846 + _105) * _1830) + _1857));
              if (!and(and(and(((int)_1864 >= (int)((int)(_1827 + -63.0f))), ((int)_1864 < (int)((int)(_1827 + 63.0f)))), and(((int)_1865 >= (int)((int)(_1828 + -31.0f))), ((int)_1865 < (int)((int)(_1828 + 31.0f))))), and(((int)_1866 >= (int)((int)(_1829 + -63.0f))), ((int)_1866 < (int)((int)(_1829 + 63.0f)))))) {
                _1879 = (int)(_1824) + (int)(1);
                if ((uint)_1879 < (uint)8) {
                  _1824 = _1879;
                  continue;
                } else {
                  _1882 = -10000;
                }
              } else {
                _1882 = _1824;
              }
              break;
              break;
            }
            _1886 = 1.0f / ((float)((uint)((uint)(1) << (_1882 & 31))));
            _1887 = _1886 * _1641;
            _1888 = _1886 * _1642;
            _1890 = frac(_1886 * _1643);
            _1899 = ((((float)((uint)((uint)((uint)(_1882)) * (uint)(66)))) + 1.0f) + ((select((_1890 < 0.0f), 1.0f, 0.0f) + _1890) * 64.0f)) * 0.003787879f;
            // [sem: _3__36__0__1__g_indirectCacheVoxels_sampleLod]
            _1900 = __3__36__0__1__g_indirectCacheVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1887, _1888, _1899), 0.0f);
            // [sem: _3__36__0__1__g_indirectCacheChromaVoxels_sampleLod]
            _1905 = __3__36__0__1__g_indirectCacheChromaVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1887, _1888, _1899), 0.0f);
            _1921 = (max(0.0f, ((sqrt(((_1900.y * _1900.y) + (_1900.z * _1900.z)) + (_1900.w * _1900.w)) * 1.0233277f) + (_1900.x * 0.88622755f))) * 1.3333309f) - (_1905.y * 0.5f);
            _1924 = _1921 - (_1905.x * 0.5f);
            _1930 = max(0.0f, (_1924 + _1905.x));
            _1931 = max(0.0f, (_1921 + _1905.y));
            _1932 = max(0.0f, _1924);
            _1933 = _1905.z;
          } else {
            _1930 = _1812;
            _1931 = _1813;
            _1932 = _1814;
            _1933 = _1791.z;
          }
        } else {
          _1930 = _1690;
          _1931 = _1691;
          _1932 = _1692;
          _1933 = _1669.z;
        }
      } else {
        _1930 = _1690;
        _1931 = _1691;
        _1932 = _1692;
        _1933 = _1669.z;
      }
      _1934 = max(0.01f, _1933);
      _1945 = ((_1930 / _1934) * 3.1415927f);
      _1946 = ((_1931 / _1934) * 3.1415927f);
      _1947 = ((_1932 / _1934) * 3.1415927f);
      _1948 = saturate((_391 + -64.0f) * 0.0078125f);  // [sem: expr_sat]
    } else {
      _1945 = 0.0f;
      _1946 = 0.0f;
      _1947 = 0.0f;
      _1948 = 1.0f;  // [sem: expr_sat]
    }
    _1950 = _precomputedAmbient0.x;
    _1951 = _precomputedAmbient0.y;
    _1952 = _precomputedAmbient0.z;
    _1953 = _precomputedAmbient0.w;
    _1955 = _precomputedAmbient1.x;
    _1956 = _precomputedAmbient1.y;
    _1957 = _precomputedAmbient1.z;
    _1958 = _precomputedAmbient1.w;
    _1960 = _precomputedAmbient2.x;
    _1961 = _precomputedAmbient2.y;
    _1962 = _precomputedAmbient2.z;
    _1963 = _precomputedAmbient2.w;
    _1965 = _precomputedAmbient3.x;
    _1966 = _precomputedAmbient3.y;
    _1967 = _precomputedAmbient3.z;
    _1968 = _precomputedAmbient3.w;
    _1970 = _precomputedAmbient4.x;
    _1971 = _precomputedAmbient4.y;
    _1972 = _precomputedAmbient4.z;
    _1973 = _precomputedAmbient4.w;
    _1975 = _precomputedAmbient5.x;
    _1976 = _precomputedAmbient5.y;
    _1977 = _precomputedAmbient5.z;
    _1978 = _precomputedAmbient5.w;
    _1980 = _precomputedAmbient6.x;
    _1981 = _precomputedAmbient6.y;
    _1982 = _precomputedAmbient6.z;
    _1986 = _241 * -1.0233277f;
    _1987 = _242 * 1.0233277f;
    _1988 = _240 * -1.0233277f;
    _1990 = (_240 * 0.8580852f) * _241;
    _1991 = _242 * -0.8580852f;
    _1992 = _1991 * _241;
    _1995 = ((_242 * _242) * 0.74312484f) + -0.24770829f;
    _1996 = _1991 * _240;
    _1997 = ((_240 * _240) - (_241 * _241)) * 0.4290426f;
    _2025 = _103 - (_543 + (_248 * (_628 - _543)));
    _2026 = _104 - (_544 + (_248 * (_629 - _544)));
    _2027 = _105 - (_545 + (_248 * (_630 - _545)));
    _2033 = sqrt(((_2026 * _2026) + (_2025 * _2025)) + (_2027 * _2027));
    if (_271 > 5000.0f) {
      _2051 = (((saturate(max((_271 + -5000.0f), 0.0f) * 0.001f) * 10.0f) * exp2(log2(frac(sin(dot(float2(_63, _65), float2(127.1f, 311.7f))) * 437.545f)) * 0.45454544f)) + _2033);
    } else {
      _2051 = _2033;
    }
    if (_247) {
      _2062 = ((saturate(_2051 * 10.0f) * ((_243 - _2051) + ((_2051 - _243) * ((float)((bool)(_148)))))) + _2051);
    } else {
      _2062 = _2051;
    }
    _2063 = _2062 * 2.0f;
    _2073 = -0.0f - max(1e-05f, ((_2063 * _677) / _2062));
    _2074 = -0.0f - max(1e-05f, ((_2063 * _678) / _2062));
    _2075 = -0.0f - max(1e-05f, ((_2063 * _679) / _2062));
    _2076 = _2062 * 1.442695f;
    _2090 = max(1e-05f, _2062) * -1.442695f;
    _2094 = exp2(_2090 * _677);
    _2095 = exp2(_2090 * _678);
    _2096 = exp2(_2090 * _679);
    _2106 = _1286 + _273;
    _2107 = _1287 + _274;
    _2108 = _1288 + _275;
    _2110 = rsqrt(dot(float3(_2106, _2107, _2108), float3(_2106, _2107, _2108)));  // [sem: invLength]
    _2111 = _2110 * _2106;
    _2112 = _2110 * _2107;
    _2113 = _2110 * _2108;
    _2114 = dot(float3(_240, _241, _242), float3(_1286, _1287, _1288));
    _2115 = dot(float3(_240, _241, _242), float3(_2111, _2112, _2113));
    _2117 = dot(float3(_401, _402, _403), float3(_1286, _1287, _1288));
    _2119 = (_2117 * _2117) + 1.0f;
    _2120 = _2117 * 0.5f;
    _2133 = max(((_2119 / exp2(log2(1.0625f - _2120) * 1.5f)) * 0.054257367f), ((_2119 / exp2(log2(_2120 + 1.0625f) * 1.5f)) * 0.054257367f));
    _2136 = saturate(1.0f - saturate(dot(float3(_273, _274, _275), float3(_2111, _2112, _2113))));  // [sem: expr_sat]
    _2137 = _2136 * _2136;
    _2139 = (_2137 * _2137) * _2136;
    _2147 = (((dot(float3(_273, _274, _275), float3(_1286, _1287, _1288)) * 0.5f) + 0.5f) * _2062) + _2062;
    _2157 = -0.0f - max(1e-05f, ((_2147 * _677) / _2062));
    _2158 = -0.0f - max(1e-05f, ((_2147 * _678) / _2062));
    _2159 = -0.0f - max(1e-05f, ((_2147 * _679) / _2062));
    _2185 = (_276 * 0.9996f) + 0.0004f;
    _2194 = 1.0f - ((_2115 * _2115) * 0.9999998f);
    _2207 = -0.0f - min(0.0f, (-0.0f - ((((_692 * 0.2572201f) * (((max(0.0f, ((dot(float4(_1990, _1992, _1995, _1996), float4(_1955, _1956, _1957, _1958)) + dot(float4(0.88622755f, _1986, _1987, _1988), float4(_1950, _1951, _1952, _1953))) + (_1980 * _1997))) - _1945) * _1948) + _1945)) * ((exp2(_2076 * _2073) + -1.0f) / _2073)) + (((_1563 * _692) * _2133) * ((exp2(_2076 * _2157) + -1.0f) / _2157)))));
    _2208 = -0.0f - min(0.0f, (-0.0f - ((((_693 * 0.2572201f) * (((max(0.0f, ((dot(float4(0.88622755f, _1986, _1987, _1988), float4(_1960, _1961, _1962, _1963)) + (_1981 * _1997)) + dot(float4(_1990, _1992, _1995, _1996), float4(_1965, _1966, _1967, _1968)))) - _1946) * _1948) + _1946)) * ((exp2(_2076 * _2074) + -1.0f) / _2074)) + (((_1565 * _693) * _2133) * ((exp2(_2076 * _2158) + -1.0f) / _2158)))));
    _2209 = -0.0f - min(0.0f, (-0.0f - ((((_694 * 0.2572201f) * (((max(0.0f, ((dot(float4(0.88622755f, _1986, _1987, _1988), float4(_1970, _1971, _1972, _1973)) + (_1982 * _1997)) + dot(float4(_1990, _1992, _1995, _1996), float4(_1975, _1976, _1977, _1978)))) - _1947) * _1948) + _1947)) * ((exp2(_2076 * _2075) + -1.0f) / _2075)) + (((_1567 * _694) * _2133) * ((exp2(_2076 * _2159) + -1.0f) / _2159)))));
    _2211 = -0.0f - (saturate(_2114) * max((((0.5f / ((((_2114 * 0.9996f) + 0.0004f) * _276) + (_2114 * _2185))) * (lerp(_2139, 1.0f, 0.04f))) * (5.0929575e-08f / (_2194 * _2194))), 0.0f));
    _2215 = min(0.0f, (_1563 * _2211));
    _2216 = min(0.0f, (_1565 * _2211));
    _2217 = min(0.0f, (_1567 * _2211));
    _2218 = -0.0f - _2215;
    _2219 = -0.0f - _2216;
    _2220 = -0.0f - _2217;
    if (_262) {
      _2222 = (_241 < 0.0f);
      _2226 = select(_2222, (-0.0f - _240), _240);
      _2227 = select(_2222, (-0.0f - _241), _241);
      _2228 = select(_2222, (-0.0f - _242), _242);
      _2229 = (_164 < 0.0f);
      _2233 = select(_2229, (-0.0f - _163), _163);
      _2234 = select(_2229, (-0.0f - _164), _164);
      _2235 = select(_2229, (-0.0f - _165), _165);
      _2236 = -0.0f - _1286;
      _2237 = -0.0f - _1287;
      _2238 = -0.0f - _1288;
      _2239 = dot(float3(_2236, _2237, _2238), float3(_2226, _2227, _2228));
      _2243 = 1.0f - ((1.0f - (_2239 * _2239)) * 0.5627814f);
      _2244 = (_2243 >= 0.0f);
      _2245 = _1286 * -0.7501876f;
      _2246 = _1287 * -0.7501876f;
      _2247 = _1288 * -0.7501876f;
      _2250 = (_2239 * 0.7501876f) + sqrt(_2243);
      _2257 = select(_2244, (_2245 - (_2250 * _2226)), 0.0f);
      _2258 = select(_2244, (_2246 - (_2250 * _2227)), 0.0f);
      _2259 = select(_2244, (_2247 - (_2250 * _2228)), 0.0f);
      _2262 = dot(float3(_2236, _2237, _2238), float3(_2233, _2234, _2235));
      _2266 = 1.0f - ((1.0f - (_2262 * _2262)) * 0.5627814f);
      _2267 = (_2266 >= 0.0f);
      _2270 = (_2262 * 0.7501876f) + sqrt(_2266);
      _2277 = select(_2267, (_2245 - (_2270 * _2233)), 0.0f);
      _2278 = select(_2267, (_2246 - (_2270 * _2234)), 0.0f);
      _2279 = select(_2267, (_2247 - (_2270 * _2235)), 0.0f);
      _2282 = -0.0f - rsqrt(dot(float3(_2257, _2258, _2259), float3(_2257, _2258, _2259)));
      _2283 = _2257 * _2282;
      _2284 = _2258 * _2282;
      _2285 = _2259 * _2282;
      _2286 = -0.0f - rsqrt(dot(float3(_2277, _2278, _2279), float3(_2277, _2278, _2279)));
      _2287 = _2277 * _2286;
      _2288 = _2278 * _2286;
      _2289 = _2279 * _2286;
      _2292 = (_2288 * _1288) - (_2289 * _1287);
      _2295 = (_2289 * _1286) - (_2287 * _1288);
      _2298 = (_2287 * _1287) - (_2288 * _1286);
      _2301 = min(max(dot(float3(_2287, _2288, _2289), float3(_1286, _1287, _1288)), -0.999f), 1.0f);
      _2311 = dot(float3(_2292, _2295, _2298), float3(_2283, _2284, _2285));
      _2315 = _2301 + 1.0f;
      _2321 = ((((_2292 * _2311) / _2315) + (_2301 * _2283)) - (_2298 * _2284)) + (_2295 * _2285);
      _2324 = ((((_2295 * _2311) / _2315) + (_2301 * _2284)) - (_2292 * _2285)) + (_2298 * _2283);
      _2327 = (((_2301 * _2285) - (_2295 * _2283)) + (_2292 * _2284)) + ((_2298 * _2311) / _2315);
      _2329 = rsqrt(dot(float3(_2321, _2324, _2327), float3(_2321, _2324, _2327)));  // [sem: invLength]
      _2334 = saturate(dot(float3(_401, _402, _403), float3((_2321 * _2329), (_2324 * _2329), (_2327 * _2329))));  // [sem: expr_sat]
      _2337 = saturate((_1287 + -0.02f) * 7.692307f);  // [sem: expr_sat]
      _2344 = saturate((_2334 + -0.992f) * 133.33347f);  // [sem: expr_sat]
      _2349 = saturate((_2334 + -0.9f) * 10.869564f);  // [sem: expr_sat]
      _2354 = saturate((_2334 + -0.82f) * 6.249999f);  // [sem: expr_sat]
      _2368 = ((_2337 * _2337) * (3.0f - (_2337 * 2.0f))) * (((((_2349 * _2349) * 0.012f) * (3.0f - (_2349 * 2.0f))) + (((_2344 * _2344) * 0.075f) * (3.0f - (_2344 * 2.0f)))) + (((_2354 * _2354) * 0.025f) * (3.0f - (_2354 * 2.0f))));
      _2373 = (_2368 * _1563);
      _2374 = (_2368 * _1565);
      _2375 = (_2368 * _1567);
    } else {
      _2373 = 0.0f;
      _2374 = 0.0f;
      _2375 = 0.0f;
    }
    _2376 = _2215 * -20.0f;
    _2377 = _2216 * -20.0f;
    _2378 = _2217 * -20.0f;
    _2379 = select(_246, _2376, _2218);
    _2380 = select(_246, _2377, _2219);
    _2381 = select(_246, _2378, _2220);
    if (_246) {
      _2384 = _tiledRadianceCacheParams.x;
      _2392 = asint(__3__37__0__0__g_structureCounterBuffer.Load(4));
      _2399 = _exposure2.x;
      _2401 = ((int)((uint)(_2384))) & 31;
      // [sem: _3__36__0__0__g_manyLightsHitData_load]
      _2405 = __3__36__0__0__g_manyLightsHitData.Load(int3(((int)((int)(_337 * TEXCOORD.x)) >> _2401), ((int)((int)(_338 * TEXCOORD.y)) >> _2401), 0));
      _2412 = select((((int)(_2405.x) | (int)(_2405.y)) != 0), (((uint)((uint)(_2405.x)) >> 16) & 32767), 32767);
      if (and((_2412 != 32767), ((uint)_2412 < (uint)_2392))) {
        _2422 = __3__37__0__0__g_manyLightsDataBuffer[_2412]._position.x;
        _2423 = __3__37__0__0__g_manyLightsDataBuffer[_2412]._position.y;
        _2424 = __3__37__0__0__g_manyLightsDataBuffer[_2412]._position.z;
        _2426 = __3__37__0__0__g_manyLightsDataBuffer[_2412]._color.x;
        _2427 = __3__37__0__0__g_manyLightsDataBuffer[_2412]._color.y;
        _2428 = __3__37__0__0__g_manyLightsDataBuffer[_2412]._color.z;
        _2429 = __3__37__0__0__g_manyLightsDataBuffer[_2412]._color.w;
        _2431 = __3__37__0__0__g_manyLightsDataBuffer[_2412]._up.x;
        _2432 = __3__37__0__0__g_manyLightsDataBuffer[_2412]._up.y;
        _2434 = __3__37__0__0__g_manyLightsDataBuffer[_2412]._look.x;
        _2435 = __3__37__0__0__g_manyLightsDataBuffer[_2412]._look.y;
        _2436 = _2422 - _700;
        _2437 = _2423 - _701;
        _2438 = _2424 - _702;
        _2444 = sqrt(((_2436 * _2436) + (_2437 * _2437)) + (_2438 * _2438));
        _2445 = 1.0f / _2444;
        _2446 = _2445 * _2436;
        _2447 = _2445 * _2437;
        _2448 = _2445 * _2438;
        _2449 = (_2429 > 99999.0f);
        if (!_2449) {
          _2453 = _cavityParams.w;
          _2468 = min(min(512.0f, ((_2453 * 192.0f) + 128.0f)), ((((min(0.6f, ((_2453 * 0.2f) + 0.2f)) * 0.25f) / max(1e-06f, (_2399 * 8.0f))) * dot(float3(_2426, _2427, _2428), float3(0.212671f, 0.71516f, 0.072169f))) + 8.0f));
        } else {
          _2468 = _2429;
        }
        _2469 = abs(_2429);
        _2470 = _2444 * _2444;
        _2475 = select((_2469 > 99999.0f), 1.0f, (1.0f / max((_2469 * _2469), _2470)));
        _2479 = _2446 - _273;
        _2480 = _2447 - _274;
        _2481 = _2448 - _275;
        _2483 = rsqrt(dot(float3(_2479, _2480, _2481), float3(_2479, _2480, _2481)));  // [sem: invLength]
        _2484 = _2483 * _2479;
        _2485 = _2483 * _2480;
        _2486 = _2483 * _2481;
        _2487 = dot(float3(_163, _164, _165), float3(_2446, _2447, _2448));
        _2489 = saturate(dot(float3(_163, _164, _165), float3(_401, _402, _403)));  // [sem: expr_sat]
        _2491 = saturate(dot(float3(_163, _164, _165), float3(_2484, _2485, _2486)));  // [sem: expr_sat]
        if (!(_2487 <= 0.0f)) {
          _2496 = saturate(1.0f - dot(float3(_401, _402, _403), float3(_2484, _2485, _2486)));  // [sem: expr_sat]
          _2497 = _2496 * _2496;
          _2499 = (_2497 * _2497) * _2496;
          _2514 = 1.0f - ((_2491 * _2491) * 0.99f);
          _2522 = (max((((0.003183099f / (_2514 * _2514)) * (0.5f / ((((_2489 * 0.99f) + 0.010000001f) * _2487) + (_2489 * ((_2487 * 0.99f) + 0.010000001f))))) * (lerp(_2499, 1.0f, 0.04f))), 0.0f) * saturate(_2487));
        } else {
          _2522 = 0.0f;
        }
        bool __defer_2521_2531 = false;
        if ((_2449) || (and((_2444 < _2468), (dot(float3(((_2475 * _2426) * _2522), ((_2475 * _2427) * _2522), ((_2475 * _2428) * _2522)), float3(0.212671f, 0.71516f, 0.072169f)) > (_2399 * ((saturate(dot(float3(_696, _697, _699), float3(_700, _701, _702)) * 0.03125f) * 0.99f) + 0.01f)))))) {
          __defer_2521_2531 = true;
        } else {
          _2659 = _2379;
          _2660 = _2380;
          _2661 = _2381;
        }
        if (__defer_2521_2531) {
          _2540 = select(_2449, 1.0f, saturate(select(_2449, 1.0f, (1.0f / max((_2429 * _2429), _2470))))) * ((float)((bool)((((float)((uint)((uint)(_2405.x & 65535)))) * 0.01560998f) >= 1000.0f)));
          _2541 = _2540 * _2426;
          _2542 = _2540 * _2427;
          _2543 = _2540 * _2428;
          _2548 = f16tof32(((uint)(_2431 & 65535)));
          _2549 = f16tof32(((uint)((uint)((uint)(_2431)) >> 16)));
          _2550 = f16tof32(((uint)(_2432 & 65535)));
          _2551 = f16tof32(((uint)((uint)((uint)(_2432)) >> 16)));
          _2553 = rsqrt(dot(float3(_2548, _2549, _2550), float3(_2548, _2549, _2550)));  // [sem: invLength]
          _2557 = f16tof32(((uint)(_2434 & 65535)));
          _2558 = f16tof32(((uint)((uint)((uint)(_2434)) >> 16)));
          _2559 = f16tof32(((uint)(_2435 & 65535)));
          _2561 = rsqrt(dot(float3(_2557, _2558, _2559), float3(_2557, _2558, _2559)));  // [sem: invLength]
          _2562 = _2561 * _2557;
          _2563 = _2561 * _2558;
          _2564 = _2561 * _2559;
          if (!(!(_2551 >= 0.0f))) {
            _2574 = mad(_2448, (_2553 * _2550), mad(_2447, (_2553 * _2549), ((_2548 * _2446) * _2553)));
            _2577 = mad(_2448, _2564, mad(_2447, _2563, (_2562 * _2446)));
            _2585 = atan((-0.0f - _2577) / (-0.0f - _2574));
            _2588 = (_2574 > -0.0f);
            _2589 = (_2574 == -0.0f);
            _2590 = (_2577 <= -0.0f);
            _2591 = (_2577 > -0.0f);
            // [sem: _3__36__0__0__g_lightProfile_sampleLod]
            _2607 = __3__36__0__0__g_lightProfile.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((asin(dot(float3(_2446, _2447, _2448), float3(_2562, _2563, _2564))) * 0.31830987f) + 0.5f), ((abs(f16tof32(((uint)((uint)((uint)(_2435)) >> 16)))) * saturate(abs(select(and(_2589, _2590), 0.5f, select(and(_2589, _2591), -0.5f, (select(and(_2588, _2591), (_2585 + -3.1415927f), select(and(_2588, _2590), (_2585 + 3.1415927f), _2585)) * 0.31830987f)))))) + _2551)), 0.0f);
            _2613 = (_2607.x * _2541);
            _2614 = (_2607.x * _2542);
            _2615 = (_2607.x * _2543);
          } else {
            _2613 = _2541;
            _2614 = _2542;
            _2615 = _2543;
          }
          _2616 = _2446 + _273;
          _2617 = _2447 + _274;
          _2618 = _2448 + _275;
          _2620 = rsqrt(dot(float3(_2616, _2617, _2618), float3(_2616, _2617, _2618)));  // [sem: invLength]
          _2621 = _2620 * _2616;
          _2622 = _2620 * _2617;
          _2623 = _2620 * _2618;
          _2624 = dot(float3(_240, _241, _242), float3(_2446, _2447, _2448));
          _2625 = dot(float3(_240, _241, _242), float3(_2621, _2622, _2623));
          _2629 = saturate(1.0f - saturate(dot(float3(_273, _274, _275), float3(_2621, _2622, _2623))));  // [sem: expr_sat]
          _2630 = _2629 * _2629;
          _2632 = (_2630 * _2630) * _2629;
          _2644 = 1.0f - ((_2625 * _2625) * 0.9999998f);
          // [sem: expr_sat]
          _2651 = saturate(_2624) * max((((5.0929575e-08f / (_2644 * _2644)) * (0.5f / ((((_2624 * 0.9996f) + 0.0004f) * _276) + (_2624 * _2185)))) * (lerp(_2632, 1.0f, 0.04f))), 0.0f);
          _2659 = ((_2651 * _2613) + _2379);
          _2660 = ((_2651 * _2614) + _2380);
          _2661 = ((_2651 * _2615) + _2381);
        }
        _2672 = (-0.0f - min(0.0f, (-0.0f - _2659)));
        _2673 = (-0.0f - min(0.0f, (-0.0f - _2660)));
        _2674 = (-0.0f - min(0.0f, (-0.0f - _2661)));
      } else {
        _2672 = _2376;
        _2673 = _2377;
        _2674 = _2378;
      }
    } else {
      _2672 = _2218;
      _2673 = _2219;
      _2674 = _2220;
    }
    _2680 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticPointMirror, float2(_625, _626), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
    _2689 = sqrt(((_629 * _629) + (_628 * _628)) + (_630 * _630));
    _2691 = _volumeSize.z;
    _2693 = max(0.0f, (_2691 + -48.0f));
    _2694 = max(0.0f, _2689);
    if (!(_2694 <= 128.0f)) {
      if (!(_2693 <= 0.0f)) {
        _2715 = ((log2((((_2694 + -128.0f) * 0.0078125f) * (exp2(_2693 * 0.056583475f) + -1.0f)) + 1.0f) * 17.673004f) + 48.0f);
      } else {
        _2715 = 48.0f;
      }
    } else {
      _2715 = (log2((_2694 * 0.04351966f) + 1.0f) * 17.673004f);
    }
    _2716 = max(0.0f, _271);
    if (!(_2716 <= 128.0f)) {
      if (!(_2693 <= 0.0f)) {
        _2737 = ((log2((((_2716 + -128.0f) * 0.0078125f) * (exp2(_2693 * 0.056583475f) + -1.0f)) + 1.0f) * 17.673004f) + 48.0f);
      } else {
        _2737 = 48.0f;
      }
    } else {
      _2737 = (log2((_2716 * 0.04351966f) + 1.0f) * 17.673004f);
    }
    _2739 = _2737 / _2691;
    _2740 = _volumeSize.x;
    _2741 = _volumeSize.y;
    _2756 = min((1.0f - ((((float)((bool)((_337 - (_2740 * 4.0f)) > 0.0f))) + 0.5f) / _2740)), _625);
    _2757 = min((1.0f - ((((float)((bool)((_338 - (_2741 * 4.0f)) > 0.0f))) + 0.5f) / _2741)), _626);
    // [sem: _3__36__0__0__g_texFroxel_sampleLod]
    _2759 = __3__36__0__0__g_texFroxel.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_2756, _2757, (_2715 / _2691)), 0.0f);
    // [sem: _3__36__0__0__g_texFroxel_sampleLod]
    _2764 = __3__36__0__0__g_texFroxel.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_2756, _2757, _2739), 0.0f);
    _2770 = 1.0f / max(0.01f, _2764.w);  // [sem: _3__36__0__0__g_texFroxel_sampleLod_derived]
    _2774 = max(0.0f, (_2759.x - _2764.x));
    _2775 = max(0.0f, (_2759.y - _2764.y));
    _2776 = max(0.0f, (_2759.z - _2764.z));
    _2777 = _2770 * _2759.w;
    bool __defer_2736_2796 = false;
    if (_148) {
      _2797 = false;
      _2798 = _2777;
      _2799 = 0.0f;
      _2800 = 0.0f;
      _2801 = 0.0f;
      __defer_2736_2796 = true;
    } else {
      if (!(_122 == 29)) {
        if (!_575) {
          _2786 = (_2774 * _2770);
          _2787 = (_2775 * _2770);
          _2788 = (_2776 * _2770);
        } else {
          _2786 = 0.0f;
          _2787 = 0.0f;
          _2788 = 0.0f;
        }
        _2791 = or((_627 < 1e-07f), (_627 == 1.0f));
        _2797 = true;
        _2798 = select(_2791, 1.0f, _2777);
        _2799 = select(_2791, 0.0f, _2786);
        _2800 = select(_2791, 0.0f, _2787);
        _2801 = select(_2791, 0.0f, _2788);
        __defer_2736_2796 = true;
      } else {
        _2959 = 0.0f;
        _2960 = 0.0f;
        _2961 = 0.0f;
        _2962 = _2777;
        _2963 = false;
        _2964 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _2965 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _2966 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _2967 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        _2968 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        _2969 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
      }
    }
    if (__defer_2736_2796) {
      if (_575) {
        if (and((!(_627 == 1.0f)), (!or((_627 < 1e-07f), or((!(_271 <= 128.0f)), (!(_2689 > 128.0f))))))) {
          _2816 = (int)(saturate(_625) * _337);
          _2817 = (int)(saturate(_626) * _338);
          _2819 = _390 / max(1e-07f, _627);
          _2820 = 2.0f / _337;
          _2821 = 2.0f / _338;
          _2826 = (int)((int)((int)(_2816) % (int)(2)) << 1) + (int)(-1);
          _2829 = _2819;
          _2830 = _2819;
          _2831 = _2819;
          _2832 = 0;
          _2833 = 0;
          _2834 = 0;
          while(true) {
            _2835 = (int)(_2834) * (int)((int)((int)((int)(_2817) % (int)(2)) << 1) + (int)(-1));
            _2838 = (((float)((int)(_2835))) * _2821) + _626;
            _2844 = _nearFarProj.x;
            _2846 = _2844 / max(1e-07f, ((__3__36__0__0__g_depthHalf.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_625, _2838), 0.0f)).x));
            _2850 = abs(_2846 - _2819);
            _2851 = (_2850 < _2831);
            _2852 = select(_2851, _2850, _2831);
            _2860 = _2844 / max(1e-07f, ((__3__36__0__0__g_depthHalf.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(((((float)((int)(_2826))) * _2820) + _625), _2838), 0.0f)).x));
            _2861 = min(min(_2829, _2846), _2860);
            _2862 = max(max(_2830, _2846), _2860);
            _2864 = abs(_2860 - _2819);
            _2865 = (_2864 < _2852);
            _2867 = select(_2865, _2826, select(_2851, 0, _2832));
            _2869 = select(or(_2865, _2851), _2835, _2833);
            _2870 = (int)(_2834) + (int)(1);
            if (!(_2870 == 2)) {
              _2829 = _2861;
              _2830 = _2862;
              _2831 = select(_2865, _2864, _2852);
              _2832 = _2867;
              _2833 = _2869;
              _2834 = _2870;
              continue;
            }
            break;
            break;
          }
          if (((_2862 - _2861) / _2862) > ((max(0.0f, (_2861 + -20000.0f)) * 0.0001f) + 0.1f)) {
            _2924 = ((float)((int)(_2867)));
            _2925 = ((float)((int)(_2869)));
          } else {
            _2892 = (uint)((((float)((uint)((uint)(_2816)))) + ((float)((uint)((uint)(((int)((uint)((uint)(_736)) * (uint)(11))) & 1023))))) + (((float)((uint)((uint)(_2817)))) * _337));
            _2893 = (uint)((uint)(_2892)) >> 1;
            _2895 = (uint)((uint)(_2892)) >> 3;
            _2907 = (float)((uint)((uint)(_2892)));
            _2910 = 0.33676624f / sqrt(_2907 + -0.3f);
            _2915 = (_2910 + (_2907 * 0.7548776f)) * ((((float)((uint)((uint)(((int)((uint)((uint)(_2893)) * (uint)(-1029531031))) ^ _2895)))) * 2.3283064e-10f) + -0.5f);
            _2916 = (_2910 + (_2907 * 0.56984025f)) * ((((float)((uint)((uint)(((int)((uint)((uint)(((int)((uint)((uint)(_2893)) * (uint)(1103515245))) ^ 1)) * (uint)(1103515245))) ^ _2895)))) * 2.3283064e-10f) + -0.5f);
            _2924 = ((-0.5f - floor(_2915)) + _2915);
            _2925 = ((-0.5f - floor(_2916)) + _2916);
          }
          _2928 = (_2924 * _2820) + _625;
          _2929 = (_2925 * _2821) + _626;
          // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod]
          _2931 = __3__36__0__0__g_texSkyInscatter.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_2928, _2929), 0.0f);
          // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod]
          _2936 = __3__36__0__0__g_texSkyExtinction.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_2928, _2929), 0.0f);
          _2959 = _2799;
          _2960 = _2800;
          _2961 = _2801;
          _2962 = _2798;
          _2963 = _2797;
          _2964 = (-0.0f - min(0.0f, (-0.0f - _2931.x)));  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _2965 = (-0.0f - min(0.0f, (-0.0f - _2931.y)));  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _2966 = (-0.0f - min(0.0f, (-0.0f - _2931.z)));  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _2967 = (-0.0f - min(0.0f, (-0.0f - _2936.x)));  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
          _2968 = (-0.0f - min(0.0f, (-0.0f - _2936.y)));  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
          _2969 = (-0.0f - min(0.0f, (-0.0f - _2936.z)));  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        } else {
          _2959 = _2799;
          _2960 = _2800;
          _2961 = _2801;
          _2962 = _2798;
          _2963 = _2797;
          _2964 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _2965 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _2966 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
          _2967 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
          _2968 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
          _2969 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        }
      } else {
        _2959 = _2799;
        _2960 = _2800;
        _2961 = _2801;
        _2962 = _2798;
        _2963 = _2797;
        _2964 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _2965 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _2966 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
        _2967 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        _2968 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
        _2969 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
      }
    }
    if (_148) {
      _2973 = saturate((_2739 + -0.75f) * 4.0f);  // [sem: expr_sat]
      _2984 = ((_2973 * (_2207 - _2774)) + _2774);
      _2985 = ((_2973 * (_2208 - _2775)) + _2775);
      _2986 = ((_2973 * (_2209 - _2776)) + _2776);
    } else {
      _2984 = _2207;
      _2985 = _2208;
      _2986 = _2209;
    }
    // RenoDX: >>> [Patch: RefractionNightInscatterAttenuation] [Version: 2.06.00]
    // Description: _2984/_2985/_2986 are the in-scattering (aerial perspective and fog) that this pass
    //              adds between the camera and refracting surfaces such as water, ice and glass.
    //              They are computed here from the atmosphere constants and the fog volume, so the
    //              sky pass darkening never reaches them and the water would glow brighter than the
    //              night sky above it. This block applies the sky's own curve (NightSkyAttenuation):
    //              10% while the sun is below about +5 degrees, rising to full brightness by +10
    //              degrees. With Darker Nights/Dawn/Dusk off the curve returns 1.
    {
      float _nightSkyAtten = NightSkyAttenuation(_sunDirection.y);
      _2984 *= _nightSkyAtten;
      _2985 *= _nightSkyAtten;
      _2986 *= _nightSkyAtten;
    }
    // RenoDX: <<< [Patch: RefractionNightInscatterAttenuation]
    [branch]
    if (_575) {
      _3001 = (int)((_625 * _337) + 0.5f);
      _3002 = (int)((_626 * _338) + 0.5f);
      _3004 = __3__36__0__0__g_sceneNormal.Load(int3(_3001, _3002, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
      if (!((_3004.x & 1073741824) == 0)) {
        _3037 = exp2((saturate(_114.w) * 20.0f) + -8.0f) + -0.00390625f;  // [sem: _3__36__0__0__g_character_load_derived]
        _3038 = _3037 * select((_114.x < 0.04045f), (_114.x * 0.07739938f), exp2(log2((_114.x + 0.055f) * 0.94786733f) * 2.4f));
        _3039 = _3037 * select((_114.y < 0.04045f), (_114.y * 0.07739938f), exp2(log2((_114.y + 0.055f) * 0.94786733f) * 2.4f));
        _3040 = _3037 * select((_114.z < 0.04045f), (_114.z * 0.07739938f), exp2(log2((_114.z + 0.055f) * 0.94786733f) * 2.4f));
        _3053 = ((_3038 * 0.61312f) + (_3039 * 0.33951f)) + (_3040 * 0.04737f);
        _3054 = ((_3038 * 0.0702f) + (_3039 * 0.91636f)) + (_3040 * 0.01345f);
        _3055 = ((_3038 * 0.02062f) + (_3039 * 0.10958f)) + (_3040 * 0.8698f);
        _3056 = dot(float3(_3053, _3054, _3055), float3(0.212671f, 0.71516f, 0.072169f));
        _3059 = max(_3056, 1.0f) / max(_3056, 0.1f);
        _3064 = (_3053 * _3059);
        _3065 = (_3054 * _3059);
        _3066 = (_3055 * _3059);
      } else {
        _3064 = 0.0f;
        _3065 = 0.0f;
        _3066 = 0.0f;
      }
      _3068 = _nearFarProj.x;
      _3070 = _3068 / max(1e-07f, _627);
      _3071 = __3__36__0__0__g_baseColor.Load(int3(_3001, _3002, 0));  // [sem: _3__36__0__0__g_baseColor_load]
      _3078 = ((float)((uint)((uint)(((uint)((uint)(_3071.x)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _3081 = ((float)((uint)((uint)(_3071.x & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _3085 = ((float)((uint)((uint)(((uint)((uint)(_3071.y)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _3088 = ((float)((uint)((uint)(_3071.y & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _3092 = ((float)((uint)((uint)(((uint)((uint)(_3071.z)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _3096 = saturate(_3078 * _3078);  // [sem: expr_sat]
      _3097 = saturate(_3081 * _3081);  // [sem: expr_sat]
      _3098 = saturate(_3085 * _3085);  // [sem: expr_sat]
      _3114 = saturate(((_3097 * 0.33951f) + (_3096 * 0.61312f)) + (_3098 * 0.04737f));  // [sem: expr_sat]
      _3115 = saturate(((_3097 * 0.91636f) + (_3096 * 0.0702f)) + (_3098 * 0.01345f));  // [sem: expr_sat]
      _3116 = saturate(((_3097 * 0.10958f) + (_3096 * 0.02062f)) + (_3098 * 0.8698f));  // [sem: expr_sat]
      _3119 = and((_593 != 0), (_594 != 0));
      if (_3119) {
        _3135 = min(1.0f, ((((float)((uint)((uint)(_593 & 1023)))) * 0.0019569471f) + -1.0f));
        _3136 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_593)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));
        _3137 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_593)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));
        _3139 = rsqrt(dot(float3(_3135, _3136, _3137), float3(_3135, _3136, _3137)));  // [sem: invLength]
        _3145 = ((float)((uint)((uint)(_594 & 16777215)))) * 5.960465e-08f;
        _3146 = max(1e-07f, _3145);
        _3147 = _3068 / _3146;
        _3155 = mad(_364, _3146, _383) + _369;
        _3162 = exp2(max(0.0f, ((_390 / max(1e-07f, (((float)((uint)((uint)(_568.x & 16777215)))) * 5.960465e-08f))) - _3147)) * -0.14426951f);
        _3194 = 0.0f;
        _3195 = _3145;
        _3196 = ((mad(_361, _3146, _371) + _366) / _3155);
        _3197 = ((mad(_362, _3146, _375) + _367) / _3155);
        _3198 = ((mad(_363, _3146, _379) + _368) / _3155);
        _3199 = (_3162 * _2680.x);
        _3200 = (_3162 * _2680.y);
        _3201 = (_3162 * _2680.z);
        _3202 = _3147;
        _3203 = (_3139 * _3135);
        _3204 = (_3139 * _3136);
        _3205 = (_3139 * _3137);
      } else {
        if (and((!(_627 < 1e-07f)), (!(_627 == 1.0f)))) {
          _3185 = min(1.0f, ((((float)((uint)((uint)(_3004.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
          // [sem: _3__36__0__0__g_sceneNormal_load_derived]
          _3186 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3004.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));
          // [sem: _3__36__0__0__g_sceneNormal_load_derived]
          _3187 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_3004.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));
          _3189 = rsqrt(dot(float3(_3185, _3186, _3187), float3(_3185, _3186, _3187)));  // [sem: invLength]
          _3194 = _3092;
          _3195 = _627;
          _3196 = _628;
          _3197 = _629;
          _3198 = _630;
          _3199 = _2680.x;
          _3200 = _2680.y;
          _3201 = _2680.z;
          _3202 = _3070;
          _3203 = (_3189 * _3185);
          _3204 = (_3189 * _3186);
          _3205 = (_3189 * _3187);
        } else {
          _3194 = _3092;
          _3195 = _627;
          _3196 = _628;
          _3197 = _629;
          _3198 = _630;
          _3199 = _2680.x;
          _3200 = _2680.y;
          _3201 = _2680.z;
          _3202 = _3070;
          _3203 = 0.0f;
          _3204 = 0.0f;
          _3205 = 0.0f;
        }
      }
      if (and((!(_3195 < 1e-07f)), (!(_3195 == 1.0f)))) {
        if (_871) {
          _3220 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_869)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_869)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_869)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_861))));
        } else {
          _3220 = _861;
        }
        _3225 = (uint)(((float)((uint)((uint)(((int)((uint)((uint)(_3220)) * (uint)(-1964877855))) & 16777215)))) * 3.8141013e-06f);
        _3226 = (float)((uint)((uint)(_736)));
        _3237 = (frac(((_3226 * 92.0f) + _739) * 0.0078125f) * 128.0f) + -64.34062f;
        _3238 = (frac(((_3226 * 71.0f) + _737) * 0.0078125f) * 128.0f) + -72.46562f;
        _3243 = frac(dot(float3((_3237 * _3237), (_3238 * _3238), (_3238 * _3237)), float3(20.390625f, 60.703125f, 2.4281209f)));
        _3259 = _3194 * _3194;
        _3260 = _3259 * 2.0f;
        _3270 = (sqrt((sqrt(1.0f / ((_3260 * _3260) + 1.0f)) + 1.0f) * 0.5f) * 0.95f) * ((((float)((uint)((uint)(reversebits(_3225) ^ ((int)((uint)(_3243 * 2.8747837e+08f))))))) * 2.3283064e-10f) + -0.5f);
        _3273 = frac((((float)((uint)((uint)(((int)((uint)(_3243 * 5.1540816e+07f))) & 65535)))) * 1.5258789e-05f) + (((float)((uint)((uint)(_3225)))) * 0.015625f)) * 6.2831855f;
        _3280 = saturate(sqrt((0.5f - _3270) / (((_3270 + 0.5f) * ((_3259 * _3259) + -1.0f)) + 1.0f)));  // [sem: expr_sat]
        _3283 = sqrt(1.0f - (_3280 * _3280));
        _3286 = cos(_3273) * _3283;
        _3287 = sin(_3273) * _3283;
        _3289 = select((_3205 >= 0.0f), 1.0f, -1.0f);
        _3292 = -0.0f - (1.0f / (_3289 + _3205));
        _3293 = _3204 * _3292;
        _3294 = _3293 * _3203;
        _3295 = _3289 * _3203;
        _3304 = mad(_3280, _3203, mad(_3287, _3294, ((((_3295 * _3203) * _3292) + 1.0f) * _3286)));
        _3308 = mad(_3280, _3204, mad(_3287, (_3289 + (_3293 * _3204)), ((_3286 * _3289) * _3294)));
        _3312 = mad(_3280, _3205, mad(_3287, (-0.0f - _3204), (-0.0f - (_3295 * _3286))));
        _3314 = rsqrt(dot(float3(_3196, _3197, _3198), float3(_3196, _3197, _3198)));  // [sem: invLength]
        _3315 = _3314 * _3196;
        _3316 = _3314 * _3197;
        _3317 = _3314 * _3198;
        _3322 = dot(float3((-0.0f - _3315), (-0.0f - _3316), (-0.0f - _3317)), float3(_3304, _3308, _3312)) * 2.0f;
        _3326 = (_3322 * _3304) + _3315;
        _3327 = (_3322 * _3308) + _3316;
        _3328 = (_3322 * _3312) + _3317;
        bool __defer_3219_3742 = false;
        if (_3194 < 0.3f) {
          _3333 = (float)((uint)((uint)(((int)((uint)((uint)(_736)) * (uint)(71))) & 255)));
          _3346 = _temporalReprojectionParams.y;
          _3348 = (_3346 * min(0.05f, ((_3202 * 0.005f) + 0.04f))) + frac(frac(dot(float2(((_3333 * 32.665f) + _739), ((_3333 * 11.815f) + _737)), float2(0.06711056f, 0.00583715f))) * 52.982918f);
          _3350 = _viewRelative[2].x;
          _3352 = _viewRelative[2].y;
          _3354 = _viewRelative[2].z;
          _3356 = _viewRelative[2].w;
          _3360 = mad(_3354, _3198, mad(_3352, _3197, (_3350 * _3196))) + _3356;
          _3363 = mad(_3354, _3328, mad(_3352, _3327, (_3350 * _3326)));
          _3369 = select((((_3363 * 10000.0f) + _3360) < _3068), ((_3068 - _3360) / _3363), 10000.0f);
          _3371 = _viewProjRelative[0].x;
          _3372 = _viewProjRelative[1].x;
          _3373 = _viewProjRelative[2].x;
          _3374 = _viewProjRelative[3].x;
          _3376 = _viewProjRelative[0].y;
          _3377 = _viewProjRelative[1].y;
          _3378 = _viewProjRelative[2].y;
          _3379 = _viewProjRelative[3].y;
          _3381 = _viewProjRelative[0].z;
          _3382 = _viewProjRelative[1].z;
          _3383 = _viewProjRelative[2].z;
          _3384 = _viewProjRelative[3].z;
          _3386 = _viewProjRelative[0].w;
          _3387 = _viewProjRelative[1].w;
          _3388 = _viewProjRelative[2].w;
          _3389 = _viewProjRelative[3].w;
          _3401 = mad(_3383, _3198, mad(_3378, _3197, (_3373 * _3196))) + _3388;
          _3405 = mad(_3384, _3198, mad(_3379, _3197, (_3374 * _3196))) + _3389;
          _3409 = (_3369 * _3326) + _3196;
          _3410 = (_3369 * _3327) + _3197;
          _3411 = (_3369 * _3328) + _3198;
          _3427 = mad(_3384, _3411, mad(_3379, _3410, (_3374 * _3409))) + _3389;
          _3428 = (mad(_3381, _3198, mad(_3376, _3197, (_3371 * _3196))) + _3386) / _3405;
          _3429 = (mad(_3382, _3198, mad(_3377, _3197, (_3372 * _3196))) + _3387) / _3405;
          _3430 = _3401 / _3405;
          _3434 = ((mad(_3381, _3411, mad(_3376, _3410, (_3371 * _3409))) + _3386) / _3427) - _3428;
          _3435 = ((mad(_3382, _3411, mad(_3377, _3410, (_3372 * _3409))) + _3387) / _3427) - _3429;
          _3447 = max(0.083333336f, (1.0f / min(1.0f, (max(((_337 * 0.5f) * abs(_3434)), ((_338 * 0.5f) * abs(_3435))) * 0.083333336f))));
          _3448 = _3447 * (((mad(_3383, _3411, mad(_3378, _3410, (_3373 * _3409))) + _3388) / _3427) - _3430);
          _3454 = _proj[2].z;
          _3455 = _proj[3].z;
          _3464 = max(abs(_3448), (_3430 - ((mad(_3454, _3202, 0.0f) + _3401) / (mad(_3455, _3202, 0.0f) + _3405)))) * 0.083333336f;
          _3466 = (_3434 * 0.041666668f) * _3447;
          _3468 = (_3435 * -0.041666668f) * _3447;
          _3469 = _3448 * 0.083333336f;
          _3476 = max(_3348, (1.0f / max((abs(_3466) * _337), (abs(_3468) * _338))));
          _3483 = 0.5f / _337;
          _3485 = 0;
          _3486 = 0.0f;
          _3487 = _3348;
          _3488 = (((_3428 * 0.5f) + 0.5f) + (_3476 * _3466));
          _3489 = ((0.5f - (_3429 * 0.5f)) + (_3476 * _3468));
          _3490 = ((_3476 * _3469) + _3430);
          _3491 = 0.0f;
          int __loop_exit_3484 = -1;
          while(true) {
            _3492 = 1.0f - _3483;
            // [sem: _3__36__0__0__g_depthOpaque_load]
            _3500 = __3__36__0__0__g_depthOpaque.Load(int3(((int)(min(max(_3488, _3483), _3492) * _337)), ((int)(_3489 * _338)), 0));
            _3504 = ((float)((uint)((uint)(_3500.x & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_depthOpaque_load_derived]
            _3506 = _3490 - _3504;
            _3508 = _nearFarProj.x;
            _3513 = (_3508 / max(1e-07f, _3504)) - (_3508 / max(1e-07f, _3490));
            bool __branch_chain_3484;
            if (!(abs(_3506 + _3464) < _3464)) {
              _3522 = 0;
              __branch_chain_3484 = true;
            } else {
              _3519 = (_3513 > (_3202 * -0.5f));
              _3520 = (int)(uint)(_3519);
              if (!_3519) {
                _3522 = _3520;
                __branch_chain_3484 = true;
              } else {
                _3540 = _3486;
                _3541 = _3520;
                __branch_chain_3484 = false;
              }
            }
            if (__branch_chain_3484) {
              if (and((_3486 == 0.0f), (_3506 < 0.0f))) {
                _3540 = (-0.0f - _3513);
                _3541 = _3522;
              } else {
                if (_3486 > 0.0f) {
                  _3532 = _3369 * 0.125f;
                  if (or((_3486 < _3532), (_3506 > 0.0f))) {
                    _3540 = 0.0f;
                    _3541 = ((int)(uint)((int)((_3486 - _3532) < 0.0f)));
                  } else {
                    _3540 = _3486;
                    _3541 = _3522;
                  }
                } else {
                  _3540 = _3486;
                  _3541 = _3522;
                }
              }
            }
            if (and(((_3500.x & 2130706432) != 0), (_3541 != 0))) {
              __loop_exit_3484 = 0;
              break;
            } else {
              _3631 = ((uint)_3485 < (uint)11);
              _3636 = select(_3631, (_3487 + 1.0f), _3487);
              _3637 = select(_3631, (_3488 + _3466), _3488);
              _3638 = select(_3631, (_3489 + _3468), _3489);
              _3639 = select(_3631, (_3490 + _3469), _3490);
              _3640 = select(_3631, _3504, _3491);
              _3641 = (int)(_3485) + (int)(1);
              if ((uint)_3641 < (uint)12) {
                _3485 = _3641;
                _3486 = _3540;
                _3487 = _3636;
                _3488 = _3637;
                _3489 = _3638;
                _3490 = _3639;
                _3491 = _3640;
                continue;
              } else {
                _3653 = 0.0f;
                _3654 = 0.0f;
                _3655 = -1.0f;
                _3656 = _3640;
              }
            }
            __loop_exit_3484 = 1;
            break;
            break;
          }
          if (__loop_exit_3484 == 0) {
            _3546 = (_3485 == 0);
            if (!_3546) {
              _3548 = _3488 - _3466;
              _3549 = _3489 - _3468;
              _3550 = _3490 - _3469;
              _3557 = (_3448 * 0.041666668f) + _3550;
              _3569 = ((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(((int)(min(max(((_3466 * 0.5f) + _3548), _3483), _3492) * _337)), ((int)(((_3468 * 0.5f) + _3549) * _338)), 0)))).x) & 16777215)))) * 5.960465e-08f;
              _3570 = _3557 - _3569;
              if (!(abs(_3570 + _3464) < _3464) || !((((_nearFarProj.x) / max(1e-07f, _3569)) - ((_nearFarProj.x) / max(1e-07f, _3557))) > (_3202 * -0.2f))) {
                _3586 = 0.5f;
                _3587 = 1.0f;
                _3588 = _3506;
                _3589 = _3504;
              } else {
                _3586 = 0.0f;
                _3587 = 0.5f;
                _3588 = _3570;
                _3589 = _3569;
              }
              _3591 = (_3587 + _3586) * 0.5f;
              _3597 = (_3591 * _3469) + _3550;
              _3609 = ((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(((int)(min(max(((_3591 * _3466) + _3548), _3483), _3492) * _337)), ((int)(((_3591 * _3468) + _3549) * _338)), 0)))).x) & 16777215)))) * 5.960465e-08f;
              _3610 = _3597 - _3609;
              if (!(abs(_3610 + _3464) < _3464) || !((((_nearFarProj.x) / max(1e-07f, _3609)) - ((_nearFarProj.x) / max(1e-07f, _3597))) > (_3202 * -0.2f))) {
                _4026 = _3587;
                _4027 = _3588;
                _4028 = _3589;
              } else {
                _4026 = _3591;
                _4027 = _3610;
                _4028 = _3609;
              }
              _4029 = _4026 * _3466;
              _4030 = _4026 * _3468;
              _4031 = _4026 * _3469;
              _4032 = _4029 + _3548;
              _4033 = _4030 + _3549;
              _4034 = _4031 + _3550;
              _3615 = _4027;
              _3616 = _4028;
              _3617 = _4032;
              _3618 = _4033;
              _3619 = _4034;
              _3620 = _4029;
              _3621 = _4030;
              _3622 = _4031;
            } else {
              _3615 = _3506;
              _3616 = _3504;
              _3617 = _3488;
              _3618 = _3489;
              _3619 = _3490;
              _3620 = _3466;
              _3621 = _3468;
              _3622 = _3469;
            }
            _3623 = _3491 - _3616;
            if (!_3546) {
              _3644 = (saturate(_3623 / (_3623 - _3615)) - min(_3487, 1.0f));
            } else {
              _3644 = 0.0f;
            }
            _3653 = ((_3644 * _3620) + _3617);
            _3654 = ((_3644 * _3621) + _3618);
            _3655 = ((_3644 * _3622) + _3619);
            _3656 = _3491;
          }
          if (_3655 < 0.0f) {
            _3662 = (_3326 * 100000.0f) + _3196;
            _3663 = (_3327 * 100000.0f) + _3197;
            _3664 = (_3328 * 100000.0f) + _3198;
            _3676 = mad(_3384, _3664, mad(_3379, _3663, (_3374 * _3662))) + _3389;
            _3677 = (mad(_3381, _3664, mad(_3376, _3663, (_3371 * _3662))) + _3386) / _3676;
            _3678 = (mad(_3382, _3664, mad(_3377, _3663, (_3372 * _3662))) + _3387) / _3676;
            _3681 = (_3677 * 0.5f) + 0.5f;
            _3682 = 0.5f - (_3678 * 0.5f);
            _3693 = abs(((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(((int)(_3681 * _337)), ((int)(_3682 * _338)), 0)))).x) & 16777215)))) * 5.960465e-08f);
            if (or((_3693 < 1e-07f), (_3693 == 1.0f))) {
              _3709 = and(and((_3677 > -1.0f), (_3677 < 1.0f)), and((_3678 > -1.0f), (_3678 < 1.0f)));
              _3714 = select(_3709, _3681, _3653);
              _3715 = select(_3709, _3682, _3654);
              _3716 = select(_3709, ((mad(_3383, _3664, mad(_3378, _3663, (_3373 * _3662))) + _3388) / _3676), _3655);
            } else {
              _3714 = _3653;
              _3715 = _3654;
              _3716 = _3655;
            }
          } else {
            _3714 = _3653;
            _3715 = _3654;
            _3716 = _3655;
          }
          if (!(_3716 > 0.0f) || ((_3716 > 0.0f) && (!(and(and((_3714 >= 0.0f), (_3714 <= 1.0f)), and((_3715 >= 0.0f), (_3715 <= 1.0f)))))) || (((_3716 > 0.0f) && (and(and((_3714 >= 0.0f), (_3714 <= 1.0f)), and((_3715 >= 0.0f), (_3715 <= 1.0f))))) && (!(abs(((_nearFarProj.x) / max(1e-07f, _3716)) - ((_nearFarProj.x) / max(1e-07f, _3656))) < (_3202 * 0.2f))))) {
            __defer_3219_3742 = true;
          } else {
            // [sem: _3__36__0__0__g_sceneColor_sampleLod]
            _3738 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_3714, _3715), 0.0f);
            _3855 = _3738.x;
            _3856 = _3738.y;
            _3857 = _3738.z;
          }
        } else {
          __defer_3219_3742 = true;
        }
        if (__defer_3219_3742) {
          if (_3119) {
            // [sem: _3__36__0__0__g_environmentColor_sampleLod]
            _3746 = __3__36__0__0__g_environmentColor.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float3(_3326, _3327, _3328), 0.0f);
            _3751 = 0;
            while(true) {
              _3753 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_3751) + (int)(20)))];
              _3754 = _3753.x;
              _3755 = _3753.y;
              _3756 = _3753.z;
              _3757 = _3753.w;
              _3771 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
              _3772 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
              _3773 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
              _3781 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_3751) + (int)(36)))];
              _3782 = _3781.x;
              _3783 = _3781.y;
              _3784 = _3781.z;
              _3791 = (int)(floor(((_3771 + _3196) * _3757) + _3782));
              _3792 = (int)(floor(((_3772 + _3197) * _3757) + _3783));
              _3793 = (int)(floor(((_3773 + _3198) * _3757) + _3784));
              if (!and(and(and(((int)_3791 >= (int)((int)(_3754 + -63.0f))), ((int)_3791 < (int)((int)(_3754 + 63.0f)))), and(((int)_3792 >= (int)((int)(_3755 + -31.0f))), ((int)_3792 < (int)((int)(_3755 + 31.0f))))), and(((int)_3793 >= (int)((int)(_3756 + -63.0f))), ((int)_3793 < (int)((int)(_3756 + 63.0f)))))) {
                _3806 = (int)(_3751) + (int)(1);
                if ((uint)_3806 < (uint)8) {
                  _3751 = _3806;
                  continue;
                } else {
                  _3809 = -10000;
                }
              } else {
                _3809 = _3751;
              }
              break;
              break;
            }
            if (!((uint)_3809 > (uint)3)) {
              _3813 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.x;
              _3814 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.y;
              _3815 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.z;
              _3820 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x;
              _3821 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y;
              _3822 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z;
              _3829 = 1.0f / ((float)((uint)((uint)(1) << (_3809 & 31))));
              _3833 = frac(((_3815 * _3198) + _3822) * _3829);
              // [sem: expr_sat]
              _3850 = saturate(1.0f - ((__3__36__0__1__g_skyVisibilityVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3((((_3813 * _3196) + _3820) * _3829), (((_3814 * _3197) + _3821) * _3829), (((((float)((uint)((uint)((uint)(_3809)) * (uint)(66)))) + 1.0f) + ((select((_3833 < 0.0f), 1.0f, 0.0f) + _3833) * 64.0f)) * 0.003787879f)), 0.0f)).x));
            } else {
              _3850 = 1.0f;  // [sem: expr_sat]
            }
            _3855 = (_3850 * _3746.x);
            _3856 = (_3850 * _3746.y);
            _3857 = (_3850 * _3746.z);
          } else {
            _3855 = 0.0f;
            _3856 = 0.0f;
            _3857 = 0.0f;
          }
        }
        _3862 = 0.7f / min(max(max(max(_3114, _3115), _3116), 0.01f), 0.7f);
        // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
        _3880 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, saturate(dot(float3(_3326, _3327, _3328), float3(_3203, _3204, _3205)))), (1.0f - _3194)), 0.0f);
        _3896 = _3195;
        _3897 = _3199;
        _3898 = _3200;
        _3899 = _3201;
        _3900 = ((((_3880.x * ((((_3862 * _3114) + -0.04f) * _3088) + 0.04f)) + _3880.y) * _3855) + _3064);
        _3901 = ((((_3880.x * ((((_3862 * _3115) + -0.04f) * _3088) + 0.04f)) + _3880.y) * _3856) + _3065);
        _3902 = ((((_3880.x * ((((_3862 * _3116) + -0.04f) * _3088) + 0.04f)) + _3880.y) * _3857) + _3066);
        _3903 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
        _3904 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
        _3905 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      } else {
        _3896 = _3195;
        _3897 = _3199;
        _3898 = _3200;
        _3899 = _3201;
        _3900 = _3064;
        _3901 = _3065;
        _3902 = _3066;
        _3903 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
        _3904 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
        _3905 = 0.0f;  // [sem: _3__36__0__0__g_character_load_derived]
      }
    } else {
      _3896 = _627;
      _3897 = _2680.x;
      _3898 = _2680.y;
      _3899 = _2680.z;
      _3900 = 0.0f;
      _3901 = 0.0f;
      _3902 = 0.0f;
      _3903 = _114.x;  // [sem: _3__36__0__0__g_character_load_derived]
      _3904 = _114.y;  // [sem: _3__36__0__0__g_character_load_derived]
      _3905 = _114.z;  // [sem: _3__36__0__0__g_character_load_derived]
    }
    // [sem: _3__36__0__0__g_texFroxelLight_sampleLod]
    _3907 = __3__36__0__0__g_texFroxelLight.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_2756, _2757, _2739), 0.0f);
    _3911 = 1.0f - _261;
    // [sem: _3__36__0__0__g_sceneSpecular_sampleLod]
    _3925 = __3__36__0__0__g_sceneSpecular.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y), 0.0f);
    [branch]
    if (_575) {
      __3__38__0__1__g_depthOpaqueTintColorRefractedUAV[int2(_57, _58)] = int2(((int)min((uint)(16777215), (uint)(((int)((uint)((_3896 * 1.6777215e+07f) + 0.499999f)))))), ((int)((int)((int)(((int)((uint)((uint)(saturate(sqrt(saturate(_2095))) * 255.0f)) << 8)) & 65280) | (int)(((int)((uint)((uint)(saturate(sqrt(saturate(_2094))) * 255.0f)) << 16)) & 16711680)) | (int)(((int)((uint)(saturate(sqrt(saturate(_2096))) * 255.0f))) & 255)) | (int)((int)((uint)((uint)(saturate(select(_2963, 1.0f, 0.0f)) * 255.0f)) << 24))));
    }
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The direct beam's transmittance is converted to working space earlier in this shader, and the lit refraction result carrying it is converted a second time here; because the matrix rows sum to one that second pass only desaturates. On uses the single conversion, so low-sun light keeps the colour of the sky it arrives through, while every other term of the output is unchanged. Off is the exact vanilla double conversion. The gate is on the whole assignment because the in-scattering terms and the froxel term are summed in a single interleaved expression, so the second matrix application is not a separable sub-expression.
    _4010 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (((((((((min(60000.0f, _2672) * _3911) + _2373) + _2984) + 0.0f) + 0.0f) + ((_2094 * _316) * (((((_3900 + _3897) * _2967) + _2964) * _2962) + _2959))) + select(_247, ((_3903 * 4.0f) * _3907.x), 0.0f)) + (_3925.x * _317))) : (((((((((min(60000.0f, _2672) * _3911) + _2373) + (_2984 * 0.61312f)) + (_2985 * 0.33951f)) + (_2986 * 0.04737f)) + ((_2094 * _316) * (((((_3900 + _3897) * _2967) + _2964) * _2962) + _2959))) + select(_247, ((_3903 * 4.0f) * _3907.x), 0.0f)) + (_3925.x * _317)));
    _4011 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (((((((((min(60000.0f, _2673) * _3911) + _2374) + 0.0f) + _2985) + 0.0f) + ((_2095 * _316) * (((((_3901 + _3898) * _2968) + _2965) * _2962) + _2960))) + select(_247, ((_3904 * 4.0f) * _3907.y), 0.0f)) + (_3925.y * _317))) : (((((((((min(60000.0f, _2673) * _3911) + _2374) + (_2984 * 0.0702f)) + (_2985 * 0.91636f)) + (_2986 * 0.01345f)) + ((_2095 * _316) * (((((_3901 + _3898) * _2968) + _2965) * _2962) + _2960))) + select(_247, ((_3904 * 4.0f) * _3907.y), 0.0f)) + (_3925.y * _317)));
    _4012 = (DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (((((((((min(60000.0f, _2674) * _3911) + _2375) + 0.0f) + 0.0f) + _2986) + ((_2096 * _316) * (((((_3902 + _3899) * _2969) + _2966) * _2962) + _2961))) + select(_247, ((_3905 * 4.0f) * _3907.z), 0.0f)) + (_3925.z * _317))) : (((((((((min(60000.0f, _2674) * _3911) + _2375) + (_2984 * 0.02062f)) + (_2985 * 0.10958f)) + (_2986 * 0.8698f)) + ((_2096 * _316) * (((((_3902 + _3899) * _2969) + _2966) * _2962) + _2961))) + select(_247, ((_3905 * 4.0f) * _3907.z), 0.0f)) + (_3925.z * _317)));
    // RenoDX: <<< [Patch: DirectLightMatrixFix]
    _4013 = 1.0f;  // [sem: _3__36__0__0__g_sceneColor_sampleLod_derived]
  }
  SV_Target.x = _4010;
  SV_Target.y = _4011;
  SV_Target.z = _4012;
  SV_Target.w = _4013;
  return SV_Target;
}
