// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Imports "../shared.h" for the effective RenoDX option gates and injected constants used below.
#include "../shared.h"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]
struct SurfelData {
  uint _baseColor;
  uint _normal;
  half3 _radiance;
  uint16_t _radius;
};
// RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.13.00]
// Description: Smooths large square diffuse-GI patches that appear on snowy terrain in RR-on EvaluateDiffuseRadianceCS variants. Vanilla quantizes surfel voxel clipmap lookups with floor(wrappedViewPos...), so adjacent pixels can snap to visible cell boundaries. When Snow / Fog Lighting Fixes is enabled, this adds small per-pixel, frame-varying jitter before quantization; Off returns the exact vanilla coordinate.
static const float RENODX_SURFEL_JITTER_AMOUNT = 1.0f;

float RenoDXSurfelHash(float2 p) {
  return frac(frac(dot(p, float2(0.0671105608344078f, 0.005837149918079376f))) * 52.98291778564453f);
}

float3 RenoDXSurfelVoxelJitter(float3 voxelCoord, float2 pixelCoord, float frameIndex, uint frameNumber) {
  if (SNOW_FOG_FIX <= 0.0f) {
    return voxelCoord;
  }

  float rand0 = RenoDXSurfelHash(pixelCoord);
  float rand1 = RenoDXSurfelHash(pixelCoord + float2(frameIndex * 32.665000915527344f, frameIndex * 11.8149995803833f));
  float framePhase = frac(float(frameNumber) * 0.6180339887f);
  float r0 = frac(rand0 + framePhase) * 2.0f - 1.0f;
  float r1 = frac(rand1 + framePhase * 1.3247179572f) * 2.0f - 1.0f;
  float r2 = frac(rand0 * 7.461f + rand1 * 3.517f + framePhase * 0.7548776662f) * 2.0f - 1.0f;
  return voxelCoord + float3(r0, r1, r2) * RENODX_SURFEL_JITTER_AMOUNT;
}
// RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]


Texture3D<float> __3__36__0__1__g_skyVisibilityVoxelsTexturesLikeUav : register(t240, space36);

Texture3D<float> __3__36__0__1__g_signedDistanceVoxelsTexturesLikeUav : register(t241, space36);

Texture3D<uint> __3__36__0__0__g_surfelIndicesVoxelsTextures : register(t232, space36);

Texture3D<uint4> __3__36__0__0__g_axisAlignedDistanceTextures : register(t233, space36);

Texture2D<float2> __3__36__0__0__g_texNetDensity : register(t40, space36);

Texture3D<float> __3__36__0__0__g_texCloudVolumeShadow : register(t209, space36);

Texture2D<float4> __3__36__0__0__g_terrainShadowDepth : register(t47, space36);

Texture2DArray<float4> __3__36__0__0__g_dynamicShadowDepthArray : register(t246, space36);

Texture2DArray<float4> __3__36__0__0__g_shadowDepthArray : register(t249, space36);

Texture2DArray<half4> __3__36__0__0__g_shadowColorArray : register(t251, space36);

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t150, space36);

TextureCube<float4> __3__36__0__0__g_environmentColor : register(t242, space36);

Texture2D<float> __3__36__0__0__g_raytracingDiffuseRayInversePDF : register(t157, space36);

Texture2D<float4> __3__36__0__0__g_raytracingBaseColor : register(t174, space36);

Texture2D<float4> __3__36__0__0__g_raytracingNormal : register(t158, space36);

StructuredBuffer<SurfelData> __3__37__0__0__g_surfelDataBuffer : register(t0, space37);

Texture2D<uint4> __3__36__0__0__g_baseColor : register(t23, space36);

Texture2D<uint2> __3__36__0__0__g_normalDepth : register(t27, space36);

Texture2D<uint2> __3__36__0__0__g_normalDepthPrev : register(t77, space36);

Texture2D<half4> __3__36__0__0__g_sceneShadowColor : register(t66, space36);

RWTexture2D<float4> __3__38__0__1__g_raytracingHitResultUAV : register(u31, space38);

RWTexture2D<half4> __3__38__0__1__g_diffuseResultUAV : register(u12, space38);

cbuffer __3__35__0__0__SceneConstantBuffer : register(b18, space35) {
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

cbuffer __3__35__0__0__ShadowConstantBuffer : register(b19, space35) {
  struct {
    float4 _shadowDepthRanges;
    float4 _massiveShadowSizeAndInvSize;
    uint4 _shadowParam;
    int4 _updateIndex;
    float4 _jitterOffset[8];
    float4 _shadowRelativePosition;
    float4 _dynmaicShadowSizeAndInvSize;
    column_major float4x4 _dynamicShadowProjTexScale[2];
    column_major float4x4 _dynamicShadowProjRelativeTexScale[2];
    float4 _dynamicShadowFrustumPlanes0[6];
    float4 _dynamicShadowFrustumPlanes1[6];
    column_major float4x4 _dynamicShadowViewProj[2];
    column_major float4x4 _dynamicShadowViewProjPrev[2];
    column_major float4x4 _invDynamicShadowViewProj[2];
    column_major float4x4 _invDynamicShadowViewProjPrev[2];
    float4 _dynamicShadowPosition[2];
    float4 _shadowSizeAndInvSize;
    column_major float4x4 _shadowProjTexScale[2];
    column_major float4x4 _shadowProjRelativeTexScale[2];
    float4 _staticShadowPosition[2];
    column_major float4x4 _shadowViewProj[2];
    column_major float4x4 _shadowViewProjRelative[2];
    column_major float4x4 _invShadowViewProj[2];
    float4 _currShadowFrustumPlanes[6];
    column_major float4x4 _currShadowViewProjRelative;
    column_major float4x4 _currInvShadowViewProjRelative;
    float4 _currStaticShadowPosition;
    float4 _currTerrainShadowFrustumPlanes[6];
    column_major float4x4 _terrainShadowProjTexScale;
    column_major float4x4 _terrainShadowProjRelativeTexScale;
    column_major float4x4 _terrainShadowViewProj;
    column_major float4x4 _nearFieldShadowViewProj;
    float4 _nearFieldShadowFlag;
    float4 _nearFieldShadowFrustumPlanes[6];
  } __3__35__0__0__ShadowConstantBuffer_view : packoffset(c000.x);

  // Raw views preserve dynamic cbufferLoadLegacy.f32/i32 access.
  float4 __3__35__0__0__ShadowConstantBuffer_raw[163] : packoffset(c0);
  uint4 __3__35__0__0__ShadowConstantBuffer_raw_uint[163] : packoffset(c0);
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

cbuffer __3__35__0__0__ExposureConstantBuffer : register(b29, space35) {
  float4 _exposure0 : packoffset(c000.x);
  float4 _exposure1 : packoffset(c001.x);
  float4 _exposure2 : packoffset(c002.x);
  float4 _exposure3 : packoffset(c003.x);
  float4 _exposure4 : packoffset(c004.x);
};

cbuffer __3__35__0__0__AtmosphereConstantBuffer : register(b47, space35) {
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

cbuffer __3__35__0__0__PrecomputedAmbientConstantBuffer : register(b48, space35) {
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

cbuffer __3__35__0__0__TileConstantBuffer : register(b28, space35) {
  struct {
    uint4 g_tileIndex[4096];
  } __3__35__0__0__TileConstantBuffer_view : packoffset(c000.x);

  // Raw views preserve dynamic cbufferLoadLegacy.f32/i32 access.
  float4 __3__35__0__0__TileConstantBuffer_raw[4096] : packoffset(c0);
  uint4 __3__35__0__0__TileConstantBuffer_raw_uint[4096] : packoffset(c0);
};

cbuffer __3__1__0__0__RenderVoxelConstants : register(b0, space1) {
  float4 _renderParams : packoffset(c000.x);
  float4 _renderParams2 : packoffset(c001.x);
  float4 _cubemapViewPosRelative : packoffset(c002.x);
  float4 _lightingParams : packoffset(c003.x);
  float4 _tiledRadianceCacheParams : packoffset(c004.x);
  float _rtaoIntensity : packoffset(c005.x);
};

SamplerState __3__40__0__0__g_sampler : register(s1, space40);

SamplerState __3__40__0__0__g_samplerClamp : register(s3, space40);

SamplerState __3__40__0__0__g_samplerTrilinear : register(s7, space40);

SamplerState __0__4__0__0__g_staticBilinearWrapUWClampV : register(s1, space4);

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

SamplerState __0__4__0__0__g_staticPointClamp : register(s10, space4);

SamplerState __0__4__0__0__g_staticVoxelSampler : register(s12, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

[numthreads(16, 16, 1)]
void main(
  uint3 SV_DispatchThreadID : SV_DispatchThreadID,
  uint3 SV_GroupID : SV_GroupID,
  uint3 SV_GroupThreadID : SV_GroupThreadID,
  uint SV_GroupIndex : SV_GroupIndex
) {
  int4 _53;
  int _63;
  int _67;
  uint _72;
  uint _73;
  float _74;
  float _75;
  float _92;
  float _95;
  uint2 _97;
  int _100;
  int _104;
  float _119;
  float _120;
  float _121;
  float _123;
  float _124;
  float _125;
  float _126;
  float _127;
  float _163;
  float _164;
  float _165;
  float _166;
  float _169;
  float _177;
  bool _194;
  int _247;
  int _305;
  int _326;
  int _384;
  int _392;
  int _455;
  int _456;
  int _457;
  int _458;
  int _485;
  int _548;
  int _549;
  int _550;
  int _551;
  int _557;
  int _558;
  int _559;
  int _560;
  int _561;
  int _564;
  int _565;
  int _566;
  int _567;
  int _570;
  int _571;
  int _572;
  int _573;
  int _574;
  int _581;
  int _602;
  int _608;
  int _609;
  int _610;
  int _611;
  int _612;
  float _671;
  float _672;
  float _673;
  float _674;
  float _675;
  float _676;
  float _677;
  int _678;
  float _917;
  float _918;
  float _919;
  float _920;
  float _937;
  float _938;
  float _939;
  float _959;
  float _960;
  float _961;
  float _983;
  float _984;
  float _985;
  float _992;
  float _993;
  float _994;
  float _995;
  float _996;
  float _997;
  float _998;
  float _999;
  int _1000;
  float _1001;
  float _1002;
  float _1003;
  float _1004;
  float _1005;
  bool _1020;
  float _1188;
  float _1189;
  float _1190;
  float _1191;
  float _1202;
  float _1203;
  float _1204;
  float _1205;
  float _1206;
  float _1207;
  float _1208;
  float _1209;
  float _1210;
  int _1211;
  int _1213;
  int _1274;
  int _1275;
  float _1282;
  float _1342;
  float _1343;
  float _1344;
  float _1345;
  int _1351;
  int _1409;
  int _1446;
  float _1447;
  float _1448;
  float _1449;
  float _1450;
  float _1451;
  int _1453;
  float _1670;
  float _1671;
  float _1690;
  float _1691;
  float _1692;
  float _1693;
  float _1694;
  float _1696;
  float _1697;
  float _1698;
  float _1699;
  float _1700;
  float _1701;
  int _1718;
  int _1781;
  int _1782;
  int _1783;
  int _1784;
  int _1810;
  int _1873;
  int _1874;
  int _1875;
  int _1876;
  int _1882;
  int _1883;
  int _1884;
  int _1885;
  int _1886;
  int _1889;
  int _1890;
  int _1891;
  int _1892;
  int _1895;
  int _1896;
  int _1897;
  int _1898;
  int _1899;
  int _1906;
  int _1927;
  int _1933;
  int _1934;
  int _1935;
  int _1936;
  int _1937;
  float _1996;
  float _1997;
  float _1998;
  float _1999;
  int _2000;
  float _2231;
  float _2232;
  float _2233;
  float _2234;
  float _2251;
  float _2252;
  float _2253;
  float _2254;
  float _2282;
  float _2283;
  float _2284;
  float _2285;
  float _2286;
  bool _2300;
  float _2323;
  float _2324;
  float _2325;
  float _2326;
  float _2412;
  float _2413;
  float _2414;
  float _2558;
  float _2559;
  float _2560;
  float _2561;
  half _2562;
  half _2563;
  half _2564;
  half _2565;
  float _2703;
  float _2704;
  float _2705;
  float _2706;
  float _2707;
  float _2708;
  float _2709;
  float _2710;
  half _2711;
  half _2712;
  half _2713;
  half _2714;
  float _2765;
  float _2766;
  float _2767;
  float _2768;
  int _2769;
  int _2770;
  float _2817;
  float _2818;
  float _2819;
  float _2820;
  int _2821;
  int _2822;
  float _2852;
  float _2853;
  float _2854;
  float _2855;
  float _2974;
  float _2975;
  float _2976;
  float _2995;
  float _2996;
  float _2997;
  float _2998;
  float _3080;
  float _3115;
  float _3116;
  float _3117;
  float _3139;
  float _3171;
  float _3195;
  float _3253;
  float _3354;
  float _3355;
  float _3356;
  float _3424;
  float _3425;
  float _3426;
  float _3427;
  half _3428;
  half _3429;
  half _3430;
  float _3431;
  float _3432;
  float _3433;
  float _3434;
  float _3435;
  float _3567;
  float _3568;
  float _3569;
  float _3673;
  float _3674;
  float _3675;
  float _3676;
  float _3814;
  float _3815;
  float _3816;
  float _3817;
  float _3818;
  float _3849;
  float _3850;
  float _3851;
  float _3852;
  int _3853;
  int _3854;
  float _3885;
  float _3886;
  float _3887;
  float _3888;
  int _3889;
  int _3890;
  float _3920;
  float _3921;
  float _3922;
  float _3923;
  float _3935;
  float _3936;
  float _3937;
  float _3956;
  float _4015;
  float _4073;
  float _4104;
  float _4128;
  float _4182;
  float _4251;
  float _4252;
  float _4253;
  float _4306;
  float _4307;
  float _4308;
  float _4328;
  float _4329;
  float _4330;
  float _4331;
  int _4342;
  int _4400;
  float _4441;
  float _4467;
  float _4468;
  float _4469;
  float _4526;
  float _4527;
  float _4528;
  int _4631;
  int _4689;
  int _4702;
  float _4703;
  float _4704;
  float _4705;
  float _4706;
  float _4707;
  float _4708;
  float _4709;
  float _4710;
  int _4712;
  int _4762;
  int _4825;
  int _4826;
  int _4827;
  int _4828;
  int _4857;
  int _4920;
  int _4921;
  int _4922;
  int _4923;
  int _4929;
  int _4930;
  int _4931;
  int _4932;
  int _4933;
  int _4936;
  int _4937;
  int _4938;
  int _4939;
  int _4942;
  int _4943;
  int _4944;
  int _4945;
  int _4946;
  int _4953;
  int _4974;
  int _4980;
  int _4981;
  int _4982;
  int _4983;
  int _4984;
  float _5043;
  float _5044;
  float _5045;
  float _5046;
  int _5047;
  float _5272;
  float _5273;
  float _5274;
  float _5275;
  float _5292;
  float _5293;
  float _5294;
  float _5320;
  float _5321;
  float _5322;
  float _5323;
  float _5325;
  float _5326;
  float _5327;
  float _5328;
  float _5357;
  float _5358;
  float _5359;
  float _5383;
  float _5417;
  float _5441;
  float _5506;
  float _5607;
  float _5608;
  float _5609;
  float _5790;
  float _5791;
  float _5792;
  float _5793;
  float _5931;
  float _5932;
  float _5933;
  float _5934;
  float _5935;
  int _5986;
  int _5987;
  float _5988;
  float _5989;
  float _5990;
  float _5991;
  int _6038;
  int _6039;
  float _6040;
  float _6041;
  float _6042;
  float _6043;
  float _6073;
  float _6074;
  float _6075;
  float _6076;
  float _6088;
  float _6089;
  float _6090;
  float _6109;
  float _6191;
  float _6209;
  float _6210;
  float _6211;
  float _6225;
  float _6226;
  float _6227;
  float _197;
  float _198;
  float _199;
  float _200;
  float _202;
  float _203;
  float _204;
  float _205;
  bool _206;
  float _207;
  float4 _213;
  float4 _219;
  float _227;
  float _228;
  float _229;
  float _231;
  float _232;
  float _233;
  float _234;
  float _235;
  float _236;
  float _237;
  int _239;
  float _240;
  float _241;
  float _242;
  float _243;
  float _244;
  float _245;
  float4 _249;
  float4 _277;
  int _287;
  int _288;
  int _289;
  int _302;
  float _312;
  float _313;
  float _314;
  float _318;
  float _322;
  float _323;
  float _324;
  float4 _328;
  float4 _356;
  int _366;
  int _367;
  int _368;
  int _381;
  float4 _394;
  float4 _422;
  int _432;
  int _433;
  int _434;
  int _447;
  int _470;
  bool _474;
  int _475;
  int _476;
  int _477;
  int _478;
  float _480;
  float4 _487;
  float4 _515;
  int _525;
  int _526;
  int _527;
  int _540;
  int _576;
  int _582;
  int _583;
  int _584;
  int _596;
  int _603;
  int _613;
  uint _618;
  int _624;
  uint _631;
  float _633;
  float4 _635;
  int _680;
  int _683;
  int _685;
  int16_t _688;
  half _691;
  half _692;
  half _693;
  float _699;
  float _700;
  float _701;
  float _726;
  float _727;
  float _728;
  float _740;
  float _741;
  float _742;
  float _744;
  bool _746;
  float _750;
  float _766;
  float _767;
  float _768;
  float _802;
  float _803;
  float _804;
  bool _822;
  float _823;
  float _824;
  float _825;
  float _828;
  float _831;
  float _834;
  float _835;
  float _839;
  float _840;
  float _841;
  float _867;
  float _871;
  float _896;
  bool _900;
  float _910;
  float _911;
  float _912;
  float _913;
  int _914;
  float _923;
  float _943;
  float _944;
  float _945;
  float _946;
  float _949;
  float _950;
  float _954;
  float _975;
  bool _1007;
  float _1031;
  float _1032;
  float _1033;
  float _1069;
  float _1070;
  float _1071;
  float _1072;
  float _1075;
  float _1076;
  uint2 _1101;
  float _1108;
  float4 _1135;
  float _1160;
  float _1161;
  float _1162;
  float _1164;
  float _1165;
  float _1166;
  float _1167;
  float _1173;
  float _1175;
  float _1183;
  float _1192;
  float _1193;
  float4 _1215;
  float4 _1243;
  int _1253;
  int _1254;
  int _1255;
  int _1268;
  float _1288;
  float _1290;
  float _1291;
  float _1304;
  float _1305;
  float _1306;
  float _1310;
  float _1311;
  float _1312;
  float _1316;
  float _1317;
  float _1318;
  float _1328;
  float _1349;
  float4 _1353;
  float4 _1381;
  int _1391;
  int _1392;
  int _1393;
  int _1406;
  float _1419;
  float _1420;
  float _1421;
  bool _1425;
  bool _1426;
  bool _1427;
  float _1428;
  float _1429;
  float _1430;
  bool _1431;
  bool _1432;
  bool _1433;
  float4 _1455;
  float4 _1474;
  float _1478;
  float _1479;
  float _1480;
  int _1496;
  float _1503;
  float _1504;
  float _1505;
  float _1506;
  float _1515;
  float _1516;
  float _1517;
  float _1518;
  float _1519;
  float _1520;
  int _1524;
  int _1525;
  int _1526;
  uint4 _1533;
  float _1550;
  float _1573;
  float _1574;
  float _1575;
  float _1606;
  float _1608;
  float _1615;
  float _1627;
  float _1633;
  float _1634;
  float _1650;
  float _1656;
  float _1676;
  float _1677;
  float _1681;
  float _1682;
  float _1683;
  int _1684;
  int _1702;
  float _1705;
  float _1709;
  float _1710;
  float _1711;
  float4 _1720;
  float4 _1748;
  int _1758;
  int _1759;
  int _1760;
  int _1773;
  int _1796;
  bool _1800;
  int _1801;
  int _1802;
  int _1803;
  int _1804;
  float _1805;
  float4 _1812;
  float4 _1840;
  int _1850;
  int _1851;
  int _1852;
  int _1865;
  int _1901;
  int _1907;
  int _1908;
  int _1909;
  int _1921;
  int _1928;
  int _1938;
  uint _1943;
  int _1949;
  uint _1956;
  float _1958;
  float4 _1960;
  int _2002;
  int _2005;
  int _2007;
  int16_t _2010;
  half _2013;
  half _2014;
  half _2015;
  float _2021;
  float _2022;
  float _2023;
  float _2048;
  float _2049;
  float _2050;
  float _2062;
  float _2063;
  float _2064;
  float _2066;
  bool _2068;
  float _2072;
  float _2088;
  float _2089;
  float _2090;
  float _2112;
  float _2115;
  float _2118;
  float _2127;
  float _2128;
  float _2129;
  float _2149;
  float _2152;
  float _2155;
  float _2156;
  float _2160;
  float _2161;
  float _2162;
  float _2188;
  float _2192;
  float _2217;
  float _2224;
  float _2225;
  float _2226;
  float _2227;
  int _2228;
  float _2237;
  float _2262;
  float _2272;
  float _2273;
  float _2274;
  float _2276;
  float _2277;
  float _2289;
  bool _2290;
  float _2304;
  float _2305;
  float _2308;
  float _2329;
  float _2333;
  float _2335;
  float _2339;
  float _2340;
  float _2341;
  float _2371;
  float _2376;
  float _2377;
  half4 _2404;
  float _2420;
  float _2422;
  float _2423;
  float _2424;
  float _2429;
  float _2430;
  float _2431;
  float _2451;
  float _2455;
  float _2462;
  float _2463;
  bool _2470;
  float _2479;
  float _2480;
  float _2481;
  float _2501;
  float _2505;
  bool _2516;
  float _2517;
  float _2518;
  float _2519;
  int _2520;
  float _2526;
  float _2527;
  int _2530;
  int _2531;
  uint _2534;
  uint _2535;
  half4 _2552;
  int _2566;
  float4 _2568;
  float4 _2574;
  float4 _2580;
  float4 _2586;
  float _2591;
  float _2595;
  float _2599;
  float _2603;
  float _2606;
  float _2607;
  float _2608;
  float _2609;
  float _2612;
  float _2628;
  float _2634;
  float _2646;
  float _2650;
  float _2651;
  float _2652;
  float _2653;
  float _2654;
  float _2655;
  float _2658;
  float _2661;
  float _2664;
  float _2666;
  float _2667;
  float _2668;
  float _2669;
  float _2670;
  float _2675;
  float _2688;
  float _2690;
  float _2696;
  float _2734;
  float _2738;
  float _2742;
  float _2745;
  float _2746;
  bool _2757;
  float _2790;
  float _2794;
  float _2798;
  bool _2809;
  int _2832;
  int _2833;
  uint _2836;
  uint _2837;
  uint _2856;
  float4 _2858;
  float4 _2864;
  float4 _2870;
  float4 _2876;
  float _2881;
  float _2885;
  float _2889;
  float _2893;
  float _2896;
  float _2897;
  float _2898;
  float _2899;
  float _2902;
  float _2918;
  float _2924;
  float _2936;
  float _2940;
  float _2941;
  float _2942;
  float _2943;
  float _2944;
  float _2945;
  float _2948;
  float _2951;
  float _2954;
  float _2956;
  float _2982;
  float _3003;
  float _3004;
  float _3005;
  float _3006;
  float _3007;
  float _3008;
  float _3028;
  float _3032;
  float _3036;
  float _3051;
  float4 _3055;
  float _3060;
  float _3065;
  float _3067;
  float _3074;
  float _3081;
  half _3082;
  half _3083;
  half _3084;
  half _3098;
  half _3099;
  half _3100;
  bool _3103;
  float _3198;
  float _3204;
  float _3209;
  float _3213;
  float _3215;
  float _3217;
  float _3223;
  float _3224;
  float _3230;
  float2 _3258;
  float _3277;
  float _3278;
  float _3280;
  float _3286;
  float _3289;
  float _3292;
  float _3298;
  float _3299;
  float _3300;
  float _3319;
  float _3327;
  float _3339;
  float _3342;
  float _3348;
  float _3369;
  float _3370;
  float _3376;
  float _3378;
  float _3385;
  float _3386;
  float _3387;
  float _3388;
  float _3407;
  bool _3409;
  float _3410;
  float _3411;
  float _3412;
  float _3413;
  half _3416;
  half _3417;
  half _3418;
  float _3443;
  float _3451;
  float _3462;
  float _3464;
  float _3465;
  float _3466;
  float _3468;
  float _3469;
  float _3470;
  float _3471;
  float _3472;
  float _3473;
  float _3474;
  float _3479;
  float _3481;
  float _3484;
  float _3485;
  float _3487;
  float _3490;
  float _3491;
  float _3499;
  float _3500;
  float _3501;
  float _3502;
  float _3514;
  float _3518;
  float _3529;
  float _3531;
  float _3533;
  float _3538;
  float _3539;
  float _3543;
  float _3544;
  float _3545;
  float _3546;
  float _3574;
  float _3575;
  float _3576;
  float _3577;
  float _3581;
  float _3582;
  float _3583;
  float _3587;
  float _3588;
  float _3589;
  float _3593;
  float _3597;
  bool _3608;
  float _3616;
  float _3617;
  float _3618;
  float _3622;
  float _3626;
  bool _3637;
  float _3639;
  float _3640;
  float _3641;
  float _3642;
  int _3643;
  float _3649;
  float _3650;
  int _3653;
  int _3654;
  uint _3657;
  uint _3658;
  int _3677;
  float4 _3679;
  float4 _3685;
  float4 _3691;
  float4 _3697;
  float _3702;
  float _3706;
  float _3710;
  float _3714;
  float _3717;
  float _3718;
  float _3719;
  float _3720;
  float _3723;
  float _3739;
  float _3745;
  float _3757;
  float _3761;
  float _3762;
  float _3763;
  float _3764;
  float _3765;
  float _3766;
  float _3769;
  float _3772;
  float _3775;
  float _3777;
  float _3781;
  float _3786;
  float _3799;
  float _3801;
  float _3807;
  float _3822;
  float _3826;
  float _3830;
  bool _3841;
  float _3858;
  float _3862;
  float _3866;
  bool _3877;
  int _3900;
  int _3901;
  uint _3904;
  uint _3905;
  float _3943;
  float _3957;
  float _3958;
  float _3959;
  float _3963;
  float _3967;
  float _3971;
  float _3986;
  float4 _3990;
  float _3995;
  float _4000;
  float _4002;
  float _4009;
  uint4 _4021;
  float _4027;
  float _4030;
  float _4034;
  float _4035;
  float _4036;
  float _4037;
  float _4129;
  float _4131;
  float _4132;
  float _4138;
  float _4143;
  float _4146;
  float _4153;
  float _4159;
  float2 _4185;
  float _4189;
  float _4199;
  float _4200;
  float _4201;
  float _4220;
  float _4226;
  float _4236;
  float _4239;
  float _4245;
  float _4267;
  float _4269;
  float _4276;
  float _4277;
  float _4278;
  float _4279;
  float _4295;
  float _4309;
  float _4310;
  float _4311;
  float _4315;
  float _4316;
  float _4317;
  float4 _4344;
  float4 _4372;
  int _4382;
  int _4383;
  int _4384;
  int _4397;
  float _4420;
  float _4424;
  float _4444;
  bool _4445;
  float4 _4453;
  float _4476;
  float _4480;
  float4 _4484;
  float _4490;
  float _4491;
  float _4492;
  float _4493;
  float _4498;
  float _4499;
  float _4503;
  float _4513;
  float _4514;
  float _4515;
  float _4516;
  float _4521;
  float _4538;
  float _4549;
  float _4550;
  float _4555;
  float _4562;
  int _4573;
  float _4586;
  float _4587;
  float _4590;
  float _4593;
  float _4596;
  float _4597;
  float _4599;
  float _4602;
  float _4604;
  float _4605;
  float _4607;
  float _4608;
  float _4617;
  float _4621;
  float _4624;
  float _4629;
  float4 _4633;
  float4 _4661;
  int _4671;
  int _4672;
  int _4673;
  int _4686;
  float4 _4714;
  float4 _4733;
  float _4737;
  float _4738;
  float _4739;
  int _4755;
  float _4760;
  float4 _4764;
  float4 _4792;
  int _4802;
  int _4803;
  int _4804;
  int _4817;
  int _4842;
  bool _4846;
  int _4847;
  int _4848;
  int _4849;
  int _4850;
  float _4852;
  float4 _4859;
  float4 _4887;
  int _4897;
  int _4898;
  int _4899;
  int _4912;
  int _4948;
  int _4954;
  int _4955;
  int _4956;
  int _4968;
  int _4975;
  int _4985;
  uint _4990;
  int _4996;
  uint _5003;
  float _5005;
  float4 _5007;
  int _5049;
  int _5052;
  int _5054;
  int16_t _5057;
  half _5060;
  half _5061;
  half _5062;
  float _5068;
  float _5069;
  float _5070;
  float _5095;
  float _5096;
  float _5097;
  float _5109;
  float _5110;
  float _5111;
  float _5113;
  bool _5115;
  float _5119;
  float _5135;
  float _5136;
  float _5137;
  float _5159;
  float _5162;
  float _5165;
  float _5174;
  float _5175;
  float _5176;
  float _5194;
  float _5195;
  float _5196;
  float _5197;
  float _5201;
  float _5202;
  float _5203;
  float _5229;
  float _5233;
  float _5258;
  float _5265;
  float _5266;
  float _5267;
  float _5268;
  int _5269;
  float _5278;
  float _5295;
  float _5299;
  float _5300;
  float _5301;
  float _5304;
  float _5307;
  float _5311;
  float _5312;
  float _5313;
  int _5314;
  float _5340;
  float _5341;
  float _5342;
  bool _5345;
  float _5448;
  float _5450;
  float _5451;
  float _5457;
  float _5462;
  float _5468;
  float _5476;
  float _5483;
  float2 _5511;
  float _5533;
  float _5551;
  float _5552;
  float _5553;
  float _5572;
  float _5580;
  float _5592;
  float _5595;
  float _5601;
  float _5629;
  float _5631;
  float _5638;
  float _5639;
  float _5640;
  float _5641;
  float _5664;
  float _5665;
  float _5666;
  float _5686;
  float _5690;
  float _5697;
  float _5698;
  bool _5705;
  float _5717;
  float _5718;
  float _5719;
  float _5739;
  float _5743;
  bool _5754;
  int _5755;
  float _5756;
  float _5757;
  float _5758;
  float _5760;
  float _5766;
  float _5767;
  int _5770;
  int _5771;
  uint _5774;
  uint _5775;
  int _5794;
  float4 _5796;
  float4 _5802;
  float4 _5808;
  float4 _5814;
  float _5819;
  float _5823;
  float _5827;
  float _5831;
  float _5834;
  float _5835;
  float _5836;
  float _5837;
  float _5840;
  float _5856;
  float _5862;
  float _5874;
  float _5878;
  float _5879;
  float _5880;
  float _5881;
  float _5882;
  float _5883;
  float _5886;
  float _5889;
  float _5892;
  float _5894;
  float _5898;
  float _5903;
  float _5916;
  float _5918;
  float _5924;
  float _5955;
  float _5959;
  float _5963;
  float _5966;
  float _5967;
  bool _5978;
  float _6011;
  float _6015;
  float _6019;
  bool _6030;
  int _6053;
  int _6054;
  uint _6057;
  uint _6058;
  float _6096;
  float _6117;
  float _6118;
  float _6119;
  float _6139;
  float _6143;
  float _6147;
  float _6162;
  float4 _6166;
  float _6171;
  float _6176;
  float _6178;
  float _6185;
  float _6194;
  float _6195;
  float _6204;
  float _6217;
  int __loop_jump_target = -1;
  int _38[4];
  _53 = asint(__3__35__0__0__TileConstantBuffer_raw_uint[((int)((uint)(SV_GroupID.x) >> 3))]);
  _38[0] = _53.x;
  _38[1] = _53.y;
  _38[2] = _53.z;
  _38[3] = _53.w;
  _63 = _38[(((uint)(SV_GroupID.x) >> 1) & 3)];
  _67 = select((((int)(SV_GroupID.x) & 1) == 0), _63, ((uint)((uint)(_63)) >> 16));
  _72 = (uint)((uint)(((int)((uint)((uint)(_67)) << 4)) & 4080)) + (uint)(SV_GroupThreadID.x);
  _73 = (uint)((uint)(((uint)((uint)(_67)) >> 4) & 4080)) + (uint)(SV_GroupThreadID.y);
  _74 = (float)((uint)((uint)(_72)));
  _75 = (float)((uint)((uint)(_73)));
  _92 = ((_bufferSizeAndInvSize.z * 4.0f) * (_74 + 0.5f)) + -1.0f;
  _95 = 1.0f - ((_bufferSizeAndInvSize.w * 4.0f) * (_75 + 0.5f));
  _97 = __3__36__0__0__g_normalDepth.Load(int3(_72, _73, 0));  // [sem: _3__36__0__0__g_normalDepth_load]
  _100 = (uint)((uint)(_97.y)) >> 24;  // [sem: _3__36__0__0__g_normalDepth_load_derived]
  _104 = _100 & 127;
  _119 = min(1.0f, ((((float)((uint)((uint)(_97.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepth_load_derived]
  _120 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_97.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepth_load_derived]
  _121 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_97.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepth_load_derived]
  _123 = rsqrt(dot(float3(_119, _120, _121), float3(_119, _120, _121)));  // [sem: invLength]
  _124 = _123 * _119;
  _125 = _123 * _120;
  _126 = _123 * _121;
  _127 = max(1e-07f, (((float)((uint)((uint)(_97.y & 16777215)))) * 5.960465e-08f));  // [sem: _3__36__0__0__g_normalDepth_load_derived]
  _163 = mad((_invViewProjRelative[3].z), _127, mad((_invViewProjRelative[3].y), _95, ((_invViewProjRelative[3].x) * _92))) + (_invViewProjRelative[3].w);
  _164 = (mad((_invViewProjRelative[0].z), _127, mad((_invViewProjRelative[0].y), _95, ((_invViewProjRelative[0].x) * _92))) + (_invViewProjRelative[0].w)) / _163;
  _165 = (mad((_invViewProjRelative[1].z), _127, mad((_invViewProjRelative[1].y), _95, ((_invViewProjRelative[1].x) * _92))) + (_invViewProjRelative[1].w)) / _163;
  _166 = (mad((_invViewProjRelative[2].z), _127, mad((_invViewProjRelative[2].y), _95, ((_invViewProjRelative[2].x) * _92))) + (_invViewProjRelative[2].w)) / _163;
  _169 = _nearFarProj.x / _127;
  _177 = (float)((uint)((uint)(((int)((uint)((uint)((uint)((uint)(_frameNumber.x)) >> 2)) * (uint)(71))) & 31)));
  if (!((uint)_104 > (uint)11) || !(((uint)_104 < (uint)21) || (_104 == 107))) {
    _194 = (_104 == 40);
  } else {
    _194 = true;
  }
  _197 = __3__38__0__1__g_raytracingHitResultUAV[int2(_72, _73)].x;
  _198 = __3__38__0__1__g_raytracingHitResultUAV[int2(_72, _73)].y;
  _199 = __3__38__0__1__g_raytracingHitResultUAV[int2(_72, _73)].z;
  _200 = __3__38__0__1__g_raytracingHitResultUAV[int2(_72, _73)].w;
  _202 = rsqrt(dot(float3(_197, _198, _199), float3(_197, _198, _199)));  // [sem: invLength]
  _203 = _202 * _197;
  _204 = _202 * _198;
  _205 = _202 * _199;
  _206 = (_200 < 0.0f);
  _207 = abs(_200);
  if ((_207 > 0.0f) && (_207 < 10000.0f)) {
    _213 = __3__36__0__0__g_raytracingBaseColor.Load(int3(_72, _73, 0));  // [sem: _3__36__0__0__g_raytracingBaseColor_load]
    _219 = __3__36__0__0__g_raytracingNormal.Load(int3(_72, _73, 0));  // [sem: _3__36__0__0__g_raytracingNormal_load]
    _227 = (_219.x * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_raytracingNormal_load_derived]
    _228 = (_219.y * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_raytracingNormal_load_derived]
    _229 = (_219.z * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_raytracingNormal_load_derived]
    _231 = rsqrt(dot(float3(_227, _228, _229), float3(_227, _228, _229)));  // [sem: invLength]
    _232 = _227 * _231;
    _233 = _228 * _231;
    _234 = _229 * _231;
    _235 = select(_206, 0.0f, _232);
    _236 = select(_206, 0.0f, _233);
    _237 = select(_206, 0.0f, _234);
    _239 = (int)(uint)((int)(_213.w > 0.0f));  // [sem: _3__36__0__0__g_raytracingBaseColor_load_derived]
    _240 = _203 * _207;
    _241 = _204 * _207;
    _242 = _205 * _207;
    _243 = _240 + _164;
    _244 = _241 + _165;
    _245 = _242 + _166;
    _247 = 0;
    while(true) {
      _249 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_247) + (int)(20)))];
      _277 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_247) + (int)(36)))];
      // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
      // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
      float3 _rndx_surfel_jitter_291 = RenoDXSurfelVoxelJitter(float3(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x + _243) * _249.w) + _277.x, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y + _244) * _249.w) + _277.y, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z + _245) * _249.w) + _277.z), float2(_74, _75), _177, _frameNumber.x);
      _287 = (int)(floor(_rndx_surfel_jitter_291.x));
      _288 = (int)(floor(_rndx_surfel_jitter_291.y));
      _289 = (int)(floor(_rndx_surfel_jitter_291.z));
      // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
      if (!(((((int)_287 >= (int)((int)(_249.x + -63.0f))) && ((int)_287 < (int)((int)(_249.x + 63.0f)))) && (((int)_288 >= (int)((int)(_249.y + -31.0f))) && ((int)_288 < (int)((int)(_249.y + 31.0f))))) && (((int)_289 >= (int)((int)(_249.z + -63.0f))) && ((int)_289 < (int)((int)(_249.z + 63.0f)))))) {
        _302 = (int)(_247) + (int)(1);
        if ((uint)_302 < (uint)8) {
          _247 = _302;
          continue;
        } else {
          _305 = -10000;
        }
      } else {
        _305 = _247;
      }
      _312 = -0.0f - _203;
      _313 = -0.0f - _204;
      _314 = -0.0f - _205;
      _318 = min(_207, (((float)((int)((int)((uint)(1) << (_305 & 31))))) * __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x));
      _322 = (_318 * select(_206, _312, _232)) + _243;
      _323 = (_318 * select(_206, _313, _233)) + _244;
      _324 = (_318 * select(_206, _314, _234)) + _245;
      _326 = 0;
      while(true) {
        _328 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_326) + (int)(20)))];
        _356 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_326) + (int)(36)))];
        // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
        // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
        float3 _rndx_surfel_jitter_370 = RenoDXSurfelVoxelJitter(float3(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x + _322) * _328.w) + _356.x, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y + _323) * _328.w) + _356.y, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z + _324) * _328.w) + _356.z), float2(_74, _75), _177, _frameNumber.x);
        _366 = (int)(floor(_rndx_surfel_jitter_370.x));
        _367 = (int)(floor(_rndx_surfel_jitter_370.y));
        _368 = (int)(floor(_rndx_surfel_jitter_370.z));
        // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
        if (!(((((int)_366 >= (int)((int)(_328.x + -63.0f))) && ((int)_366 < (int)((int)(_328.x + 63.0f)))) && (((int)_367 >= (int)((int)(_328.y + -31.0f))) && ((int)_367 < (int)((int)(_328.y + 31.0f))))) && (((int)_368 >= (int)((int)(_328.z + -63.0f))) && ((int)_368 < (int)((int)(_328.z + 63.0f)))))) {
          _381 = (int)(_326) + (int)(1);
          if ((uint)_381 < (uint)8) {
            _326 = _381;
            continue;
          } else {
            _384 = -10000;
          }
        } else {
          _384 = _326;
        }
        if ((_384 != -10000) && ((int)_384 < (int)4)) {
          if ((int)_384 < (int)6) {
            _392 = 0;
            while(true) {
              _394 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_392) + (int)(20)))];
              _422 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_392) + (int)(36)))];
              // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
              // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
              float3 _rndx_surfel_jitter_436 = RenoDXSurfelVoxelJitter(float3(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x + _322) * _394.w) + _422.x, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y + _323) * _394.w) + _422.y, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z + _324) * _394.w) + _422.z), float2(_74, _75), _177, _frameNumber.x);
              _432 = (int)(floor(_rndx_surfel_jitter_436.x));
              _433 = (int)(floor(_rndx_surfel_jitter_436.y));
              _434 = (int)(floor(_rndx_surfel_jitter_436.z));
              // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
              if (((((int)_432 >= (int)((int)(_394.x + -63.0f))) && ((int)_432 < (int)((int)(_394.x + 63.0f)))) && (((int)_433 >= (int)((int)(_394.y + -31.0f))) && ((int)_433 < (int)((int)(_394.y + 31.0f))))) && (((int)_434 >= (int)((int)(_394.z + -63.0f))) && ((int)_434 < (int)((int)(_394.z + 63.0f))))) {
                _455 = (_432 & 127);
                _456 = (_433 & 63);
                _457 = (_434 & 127);
                _458 = _392;
              } else {
                _447 = (int)(_392) + (int)(1);
                if ((uint)_447 < (uint)8) {
                  _392 = _447;
                  continue;
                } else {
                  _455 = -10000;
                  _456 = -10000;
                  _457 = -10000;
                  _458 = -10000;
                }
              }
              if (!((uint)_458 > (uint)5)) {
                _470 = (((uint)(__3__36__0__0__g_surfelIndicesVoxelsTextures.Load(int4(_455, _456, ((int)((uint)((uint)((int)((int)((uint)((uint)(_458)) * (uint)(130))) | (int)(1))) + (uint)((uint)(_457)))), 0)))).x) & 4194303;
                _474 = (_470 != 0) && ((uint)((int)(_470) + (int)(4)) < (uint)3145729);
                _475 = select(_474, _455, -10000);
                _476 = select(_474, _456, -10000);
                _477 = select(_474, _457, -10000);
                _478 = select(_474, _458, -10000);
                _480 = (__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x * 0.5f) * ((float)((int)((int)((uint)(1) << (_458 & 31)))));
                _485 = 0;
                while(true) {
                  _487 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_485) + (int)(20)))];
                  _515 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_485) + (int)(36)))];
                  // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
                  // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
                  float3 _rndx_surfel_jitter_529 = RenoDXSurfelVoxelJitter(float3((((_322 - _480) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x) * _487.w) + _515.x, (((_323 - _480) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y) * _487.w) + _515.y, (((_324 - _480) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z) * _487.w) + _515.z), float2(_74, _75), _177, _frameNumber.x);
                  _525 = (int)(floor(_rndx_surfel_jitter_529.x));
                  _526 = (int)(floor(_rndx_surfel_jitter_529.y));
                  _527 = (int)(floor(_rndx_surfel_jitter_529.z));
                  // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
                  if (((((int)_525 >= (int)((int)(_487.x + -63.0f))) && ((int)_525 < (int)((int)(_487.x + 63.0f)))) && (((int)_526 >= (int)((int)(_487.y + -31.0f))) && ((int)_526 < (int)((int)(_487.y + 31.0f))))) && (((int)_527 >= (int)((int)(_487.z + -63.0f))) && ((int)_527 < (int)((int)(_487.z + 63.0f))))) {
                    _548 = (_525 & 127);
                    _549 = (_526 & 63);
                    _550 = (_527 & 127);
                    _551 = _485;
                  } else {
                    _540 = (int)(_485) + (int)(1);
                    if ((uint)_540 < (uint)8) {
                      _485 = _540;
                      continue;
                    } else {
                      _548 = -10000;
                      _549 = -10000;
                      _550 = -10000;
                      _551 = -10000;
                    }
                  }
                  if (!((uint)_551 > (uint)5)) {
                    if (_470 == 0) {
                      _557 = 0;
                      _558 = _478;
                      _559 = _477;
                      _560 = _476;
                      _561 = _475;
                      while(true) {
                        _570 = 0;
                        _571 = _558;
                        _572 = _559;
                        _573 = _560;
                        _574 = _561;
                        while(true) {
                          _581 = 0;
                          while(true) {
                            _582 = (int)(_581) + (int)(_548);
                            _583 = (int)(_570) + (int)(_549);
                            _584 = (int)(_557) + (int)(_550);
                            bool __branch_chain_580;
                            if (((uint)_583 > (uint)63) || ((uint)((int)(_582) | (int)(_584)) > (uint)127)) {
                              _602 = 0;
                              __branch_chain_580 = true;
                            } else {
                              _596 = (((uint)(__3__36__0__0__g_surfelIndicesVoxelsTextures.Load(int4(_582, _583, ((int)((uint)((uint)(_584)) + (uint)((uint)((int)((int)((uint)((uint)(_551)) * (uint)(130))) | (int)(1))))), 0)))).x) & 4194303;
                              if (!((_596 != 0) && ((uint)((int)(_596) + (int)(4)) < (uint)3145729))) {
                                _602 = _596;
                                __branch_chain_580 = true;
                              } else {
                                _608 = _582;
                                _609 = _583;
                                _610 = _584;
                                _611 = _551;
                                _612 = _596;
                                __branch_chain_580 = false;
                              }
                            }
                            if (__branch_chain_580) {
                              _603 = (int)(_581) + (int)(1);
                              if (((int)_603 < (int)2) && (_602 == 0)) {
                                _581 = _603;
                                continue;
                              } else {
                                _608 = _574;
                                _609 = _573;
                                _610 = _572;
                                _611 = _571;
                                _612 = _602;
                              }
                            }
                            _613 = (int)(_570) + (int)(1);
                            if (((int)_613 < (int)2) && (_612 == 0)) {
                              _570 = _613;
                              _571 = _611;
                              _572 = _610;
                              _573 = _609;
                              _574 = _608;
                              __loop_jump_target = 569;
                              break;
                            }
                            while(true) {
                              _576 = (int)(_557) + (int)(1);
                              if (((int)_576 < (int)2) && (_612 == 0)) {
                                _557 = _576;
                                _558 = _611;
                                _559 = _610;
                                _560 = _609;
                                _561 = _608;
                                __loop_jump_target = 556;
                                break;
                              }
                              while(true) {
                                _564 = _611;
                                _565 = _610;
                                _566 = _609;
                                _567 = _608;
                                break;
                              }
                              break;
                            }
                            if (__loop_jump_target != -1) {
                              break;
                            }
                            break;
                          }
                          if (__loop_jump_target == 569) {
                            __loop_jump_target = -1;
                            continue;
                          }
                          if (__loop_jump_target != -1) {
                            break;
                          }
                          break;
                        }
                        if (__loop_jump_target == 556) {
                          __loop_jump_target = -1;
                          continue;
                        }
                        if (__loop_jump_target != -1) {
                          break;
                        }
                        break;
                      }
                    } else {
                      _564 = _478;
                      _565 = _477;
                      _566 = _476;
                      _567 = _475;
                    }
                    if ((uint)_564 < (uint)6) {
                      _618 = (uint)((uint)(_564)) * (uint)(130);
                      _624 = (((uint)(__3__36__0__0__g_surfelIndicesVoxelsTextures.Load(int4(_567, _566, ((int)((uint)((uint)((int)(_618) | (int)(1))) + (uint)((uint)(_565)))), 0)))).x) & 4194303;
                      if ((_624 != 0) && ((uint)((int)(_624) + (int)(4)) < (uint)3145729)) {
                        _631 = (uint)(1) << (_564 & 31);
                        _633 = ((float)((int)(_631))) * __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x;
                        _635 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_564)) + (uint)(20)))];
                        _671 = 0.0f;
                        _672 = 0.0f;
                        _673 = 0.0f;
                        _674 = _235;
                        _675 = _236;
                        _676 = _237;
                        _677 = 0.0f;
                        _678 = 0;
                        while(true) {
                          _680 = (int)((int)(_624) + (int)(-1)) + (int)(_678);
                          _683 = __3__37__0__0__g_surfelDataBuffer[_680]._baseColor;
                          _685 = __3__37__0__0__g_surfelDataBuffer[_680]._normal;
                          _688 = __3__37__0__0__g_surfelDataBuffer[_680]._radius;
                          if (!(_683 == 0)) {
                            _691 = __3__37__0__0__g_surfelDataBuffer[_680]._radiance.z;
                            _692 = __3__37__0__0__g_surfelDataBuffer[_680]._radiance.y;
                            _693 = __3__37__0__0__g_surfelDataBuffer[_680]._radiance.x;
                            _699 = (float)((uint)((uint)(_683 & 255)));
                            _700 = (float)((uint)((uint)(((uint)((uint)(_683)) >> 8) & 255)));
                            _701 = (float)((uint)((uint)(((uint)((uint)(_683)) >> 16) & 255)));
                            _726 = select(((_699 * 0.003921569f) < 0.04045f), (_699 * 0.000303527f), exp2(log2((_699 * 0.003717127f) + 0.052132703f) * 2.4f));
                            _727 = select(((_700 * 0.003921569f) < 0.04045f), (_700 * 0.000303527f), exp2(log2((_700 * 0.003717127f) + 0.052132703f) * 2.4f));
                            _728 = select(((_701 * 0.003921569f) < 0.04045f), (_701 * 0.000303527f), exp2(log2((_701 * 0.003717127f) + 0.052132703f) * 2.4f));
                            _740 = (((float)((uint)((uint)(_685 & 255)))) * 0.007874016f) + -1.0f;
                            _741 = (((float)((uint)((uint)(((uint)((uint)(_685)) >> 8) & 255)))) * 0.007874016f) + -1.0f;
                            _742 = (((float)((uint)((uint)(((uint)((uint)(_685)) >> 16) & 255)))) * 0.007874016f) + -1.0f;
                            _744 = rsqrt(dot(float3(_740, _741, _742), float3(_740, _741, _742)));  // [sem: invLength]
                            _746 = ((_685 & 16777215) == 0);
                            _750 = (_633 * 0.0019607844f) * ((float)((uint16_t)((int16_t)(_688 & 255))));
                            _766 = (((((float)((uint)((uint)((uint)((uint)(_683)) >> 24)))) * 0.003937008f) + -0.5f) * _633) + ((((_635.x + -63.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_567)) + (uint)(64)) - (uint)((uint)((int)(_635.x))))) & 127)))) * _633) - _viewPos.x);
                            _767 = (((((float)((uint)((uint)((uint)((uint)(_685)) >> 24)))) * 0.003937008f) + -0.5f) * _633) + ((((_635.y + -31.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_566)) + (uint)(32)) - (uint)((uint)((int)(_635.y))))) & 63)))) * _633) - _viewPos.y);
                            _768 = (((((float)((uint16_t)((int16_t)((uint16_t)(_688) >> 8)))) * 0.003937008f) + -0.5f) * _633) + ((((_635.z + -63.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_565)) + (uint)(64)) - (uint)((uint)((int)(_635.z))))) & 127)))) * _633) - _viewPos.z);
                            if (!((((_693 < 0.0h) || ((_726 > 1.1f) || (_726 < 0.0f))) || ((_692 < 0.0h) || ((_727 > 1.1f) || (_727 < 0.0f)))) || ((_691 < 0.0h) || ((_728 > 1.1f) || (_728 < 0.0f))))) {
                              _802 = -0.0f - min(0.0f, (-0.0f - float(_693)));
                              _803 = -0.0f - min(0.0f, (-0.0f - float(_692)));
                              _804 = -0.0f - min(0.0f, (-0.0f - float(_691)));
                              _822 = (_219.w == 0.0f);  // [sem: _3__36__0__0__g_raytracingNormal_load_derived]
                              _823 = select(_822, _312, _674);
                              _824 = select(_822, _313, _675);
                              _825 = select(_822, _314, _676);
                              _828 = ((-0.0f - _164) - _240) + _766;
                              _831 = ((-0.0f - _165) - _241) + _767;
                              _834 = ((-0.0f - _166) - _242) + _768;
                              _835 = dot(float3(_828, _831, _834), float3(_823, _824, _825));
                              _839 = _828 - (_835 * _823);
                              _840 = _831 - (_835 * _824);
                              _841 = _834 - (_835 * _825);
                              _867 = 1.0f / ((float)((uint)((uint)(_631))));
                              _871 = frac(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.z * _768) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z) * _867);
                              _896 = select(((int)_564 > (int)5), 1.0f, ((saturate((saturate(dot(float3(_312, _313, _314), float3(select(_746, _312, (_744 * _740)), select(_746, _313, (_744 * _741)), select(_746, _314, (_744 * _742))))) + -0.03125f) * 1.032258f) * ((float)((bool)(dot(float3(_839, _840, _841), float3(_839, _840, _841)) < ((_750 * _750) * 64.0f))))) * ((float)((bool)(((__3__36__0__1__g_signedDistanceVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3((((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.x * _766) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x) * _867), (((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.y * _767) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y) * _867), (((((float)((uint)((uint)(_618)))) + 1.0f) + ((select((_871 < 0.0f), 1.0f, 0.0f) + _871) * 128.0f)) * 0.00096153846f)), 0.0f)).x) > ((_633 * 0.25f) * (saturate((dot(float3(_802, _803, _804), float3(0.212671f, 0.71516f, 0.072169f)) * 0.0001f) / _exposure3.w) + 1.0f)))))));
                              _900 = (!(_213.w > 0.0f)) || ((_683 & 16777215) == 16777215);
                              _910 = ((select(_900, (((_727 * 0.33951f) + (_726 * 0.61312f)) + (_728 * 0.04737f)), _213.x) * _802) * _896) + _671;
                              _911 = ((select(_900, (((_727 * 0.91636f) + (_726 * 0.0702f)) + (_728 * 0.01345f)), _213.y) * _803) * _896) + _672;
                              _912 = ((select(_900, (((_727 * 0.10958f) + (_726 * 0.02062f)) + (_728 * 0.8698f)), _213.z) * _804) * _896) + _673;
                              _913 = _896 + _677;
                              _914 = (int)(_678) + (int)(1);
                              if ((uint)_914 < (uint)4) {
                                _671 = _910;
                                _672 = _911;
                                _673 = _912;
                                _674 = _823;
                                _675 = _824;
                                _676 = _825;
                                _677 = _913;
                                _678 = _914;
                                continue;
                              } else {
                                _917 = _910;
                                _918 = _911;
                                _919 = _912;
                                _920 = _913;
                              }
                            } else {
                              _917 = _671;
                              _918 = _672;
                              _919 = _673;
                              _920 = _677;
                            }
                          } else {
                            _917 = _671;
                            _918 = _672;
                            _919 = _673;
                            _920 = _677;
                          }
                          if (_920 > 0.0f) {
                            _923 = 1.0f / _920;
                            _937 = (-0.0f - min(0.0f, (-0.0f - (_917 * _923))));
                            _938 = (-0.0f - min(0.0f, (-0.0f - (_918 * _923))));
                            _939 = (-0.0f - min(0.0f, (-0.0f - (_919 * _923))));
                          } else {
                            _937 = _917;
                            _938 = _918;
                            _939 = _919;
                          }
                          break;
                        }
                      } else {
                        _937 = 0.0f;
                        _938 = 0.0f;
                        _939 = 0.0f;
                      }
                    } else {
                      _937 = 0.0f;
                      _938 = 0.0f;
                      _939 = 0.0f;
                    }
                  } else {
                    _937 = 0.0f;
                    _938 = 0.0f;
                    _939 = 0.0f;
                  }
                  break;
                }
              } else {
                _937 = 0.0f;
                _938 = 0.0f;
                _939 = 0.0f;
              }
              _943 = max(1e-06f, (_exposure3.w * 0.001f));
              _944 = max(_943, _937);
              _945 = max(_943, _938);
              _946 = max(_943, _939);
              _949 = dot(float3(_944, _945, _946), float3(0.212671f, 0.71516f, 0.072169f));
              _950 = min((max(0.0005f, _exposure3.w) * 512.0f), _949);
              _954 = max(1e-09f, _949);
              _959 = ((_950 * _944) / _954);
              _960 = ((_950 * _945) / _954);
              _961 = ((_950 * _946) / _954);
              break;
            }
          } else {
            _959 = 0.0f;
            _960 = 0.0f;
            _961 = 0.0f;
          }
          if (saturate(_219.w) == 0.0f) {
            _975 = (exp2((saturate(saturate(_213.w)) * 20.0f) + -8.0f) + -0.00390625f) * (1.0f / (((_207 * _207) * 0.1f) + 1.0f));
            _983 = ((_975 * _213.x) + _959);
            _984 = ((_975 * _213.y) + _960);
            _985 = ((_975 * _213.z) + _961);
          } else {
            _983 = _959;
            _984 = _960;
            _985 = _961;
          }
          _992 = _235;
          _993 = _236;
          _994 = _237;
          _995 = _219.w;
          _996 = _213.x;
          _997 = _213.y;
          _998 = _213.z;
          _999 = _213.w;
          _1000 = _239;
          _1001 = (_renderParams2.y * _983);
          _1002 = (_renderParams2.y * _984);
          _1003 = (_renderParams2.y * _985);
          _1004 = 1.0f;
          _1005 = _207;
        } else {
          _992 = _235;
          _993 = _236;
          _994 = _237;
          _995 = _219.w;
          _996 = _213.x;
          _997 = _213.y;
          _998 = _213.z;
          _999 = _213.w;
          _1000 = _239;
          _1001 = 0.0f;
          _1002 = 0.0f;
          _1003 = 0.0f;
          _1004 = 1.0f;
          _1005 = _207;
        }
        break;
      }
      break;
    }
  } else {
    _992 = 0.0f;
    _993 = 0.0f;
    _994 = 0.0f;
    _995 = 0.0f;
    _996 = 0.0f;
    _997 = 0.0f;
    _998 = 0.0f;
    _999 = 0.0f;
    _1000 = 0;
    _1001 = 0.0f;
    _1002 = 0.0f;
    _1003 = 0.0f;
    _1004 = 0.0f;
    _1005 = 0.0f;
  }
  _1007 = (_1005 > 0.0f);
  if ((_169 > (_lightingParams.z * 0.875f)) && (!_1007)) {
    _1020 = (_169 < (__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x * 11585.126f));
  } else {
    _1020 = false;
  }
  _1031 = ((_1005 * _203) + _164) + _diffViewPosAccurate.x;
  _1032 = ((_1005 * _204) + _165) + _diffViewPosAccurate.y;
  _1033 = ((_1005 * _205) + _166) + _diffViewPosAccurate.z;
  _1069 = mad((_viewProjRelativePrev[3].z), _1033, mad((_viewProjRelativePrev[3].y), _1032, ((_viewProjRelativePrev[3].x) * _1031))) + (_viewProjRelativePrev[3].w);
  _1070 = (mad((_viewProjRelativePrev[0].z), _1033, mad((_viewProjRelativePrev[0].y), _1032, ((_viewProjRelativePrev[0].x) * _1031))) + (_viewProjRelativePrev[0].w)) / _1069;
  _1071 = (mad((_viewProjRelativePrev[1].z), _1033, mad((_viewProjRelativePrev[1].y), _1032, ((_viewProjRelativePrev[1].x) * _1031))) + (_viewProjRelativePrev[1].w)) / _1069;
  _1072 = (mad((_viewProjRelativePrev[2].z), _1033, mad((_viewProjRelativePrev[2].y), _1032, ((_viewProjRelativePrev[2].x) * _1031))) + (_viewProjRelativePrev[2].w)) / _1069;
  _1075 = (_1070 * 0.5f) + 0.5f;
  _1076 = 0.5f - (_1071 * 0.5f);
  if (_206) {
    if (_1007) {
      // [sem: _3__36__0__0__g_normalDepthPrev_load]
      _1101 = __3__36__0__0__g_normalDepthPrev.Load(int3(((int)(((_1070 * 0.25f) + 0.25f) * _bufferSizeAndInvSize.x)), ((int)((0.25f - (_1071 * 0.25f)) * _bufferSizeAndInvSize.y)), 0));
      _1108 = _nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_1101.y & 16777215)))) * 5.960465e-08f));
      if ((_1072 > 0.0f) && (((_1075 >= 0.0f) && (_1075 <= 1.0f)) && ((_1076 >= 0.0f) && (_1076 <= 1.0f)))) {
        if (((_1108 - dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z))) > 0.0f) && (abs(_1108 - _1069) < max(0.5f, (_1069 * 0.05f)))) {
          _1135 = __3__36__0__0__g_sceneColor.SampleLevel(__3__40__0__0__g_samplerClamp, float2(_1075, _1076), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
          if (!(!(_1135.w >= 0.0f))) {
            _1160 = min(1.0f, ((((float)((uint)((uint)(_1101.x & 1023)))) * 0.0019569471f) + -1.0f));
            _1161 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1101.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));
            _1162 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1101.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));
            _1164 = rsqrt(dot(float3(_1160, _1161, _1162), float3(_1160, _1161, _1162)));  // [sem: invLength]
            _1165 = _1164 * _1160;
            _1166 = _1164 * _1161;
            _1167 = _1164 * _1162;
            _1173 = select((dot(float3((-0.0f - _203), (-0.0f - _204), (-0.0f - _205)), float3(_1165, _1166, _1167)) > 0.2f), 1.0f, 0.0f);
            _1175 = saturate(_169 * 0.01f);  // [sem: expr_sat]
            _1183 = (float)((bool)(abs(_nearFarProj.x - _1108) < (_1108 * 0.5f)));
            _1188 = _1165;
            _1189 = _1166;
            _1190 = _1167;
            _1191 = 0.8f;
            _1192 = _renderParams2.x * _renderParams2.x;
            _1193 = ((_1173 - (_1173 * _1175)) + _1175) * _1192;
            _1202 = ((_1005 * 0.9999f) * _renderParams2.x);
            _1203 = _1188;
            _1204 = _1189;
            _1205 = _1190;
            _1206 = _1191;
            _1207 = ((_1193 * min(10000.0f, _1135.x)) * _1183);
            _1208 = ((_1193 * min(10000.0f, _1135.y)) * _1183);
            _1209 = ((_1193 * min(10000.0f, _1135.z)) * _1183);
            _1210 = _1192;
            _1211 = 1;
          } else {
            _1202 = _1005;
            _1203 = _992;
            _1204 = _993;
            _1205 = _994;
            _1206 = _995;
            _1207 = 0.0f;
            _1208 = 0.0f;
            _1209 = 0.0f;
            _1210 = 0.0f;
            _1211 = 0;
          }
        } else {
          _1202 = _1005;
          _1203 = _992;
          _1204 = _993;
          _1205 = _994;
          _1206 = _995;
          _1207 = 0.0f;
          _1208 = 0.0f;
          _1209 = 0.0f;
          _1210 = 0.0f;
          _1211 = 0;
        }
      } else {
        _1202 = _1005;
        _1203 = _992;
        _1204 = _993;
        _1205 = _994;
        _1206 = _995;
        _1207 = 0.0f;
        _1208 = 0.0f;
        _1209 = 0.0f;
        _1210 = 0.0f;
        _1211 = 0;
      }
    } else {
      _1202 = _1005;
      _1203 = _992;
      _1204 = _993;
      _1205 = _994;
      _1206 = _995;
      _1207 = 0.0f;
      _1208 = 0.0f;
      _1209 = 0.0f;
      _1210 = 0.0f;
      _1211 = 0;
    }
  } else {
    if (_1007 && ((_1072 > 0.0f) && (((_1075 >= 0.0f) && (_1075 <= 1.0f)) && ((_1076 >= 0.0f) && (_1076 <= 1.0f))))) {
      // [sem: _3__36__0__0__g_normalDepthPrev_load]
      _1101 = __3__36__0__0__g_normalDepthPrev.Load(int3(((int)(((_1070 * 0.25f) + 0.25f) * _bufferSizeAndInvSize.x)), ((int)((0.25f - (_1071 * 0.25f)) * _bufferSizeAndInvSize.y)), 0));
      _1108 = _nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_1101.y & 16777215)))) * 5.960465e-08f));
      if ((_1072 > 0.0f) && (((_1075 >= 0.0f) && (_1075 <= 1.0f)) && ((_1076 >= 0.0f) && (_1076 <= 1.0f)))) {
        if (((_1108 - dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z))) > 0.0f) && (abs(_1108 - _1069) < max(0.5f, (_1069 * 0.05f)))) {
          _1135 = __3__36__0__0__g_sceneColor.SampleLevel(__3__40__0__0__g_samplerClamp, float2(_1075, _1076), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
          if (!(!(_1135.w >= 0.0f))) {
            _1160 = min(1.0f, ((((float)((uint)((uint)(_1101.x & 1023)))) * 0.0019569471f) + -1.0f));
            _1161 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1101.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));
            _1162 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1101.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));
            _1164 = rsqrt(dot(float3(_1160, _1161, _1162), float3(_1160, _1161, _1162)));  // [sem: invLength]
            _1165 = _1164 * _1160;
            _1166 = _1164 * _1161;
            _1167 = _1164 * _1162;
            _1173 = select((dot(float3((-0.0f - _203), (-0.0f - _204), (-0.0f - _205)), float3(_1165, _1166, _1167)) > 0.2f), 1.0f, 0.0f);
            _1175 = saturate(_169 * 0.01f);  // [sem: expr_sat]
            _1183 = (float)((bool)(abs(_nearFarProj.x - _1108) < (_1108 * 0.5f)));
            _1188 = _992;
            _1189 = _993;
            _1190 = _994;
            _1191 = _995;
            _1192 = _renderParams2.x * _renderParams2.x;
            _1193 = ((_1173 - (_1173 * _1175)) + _1175) * _1192;
            _1202 = ((_1005 * 0.9999f) * _renderParams2.x);
            _1203 = _1188;
            _1204 = _1189;
            _1205 = _1190;
            _1206 = _1191;
            _1207 = ((_1193 * min(10000.0f, _1135.x)) * _1183);
            _1208 = ((_1193 * min(10000.0f, _1135.y)) * _1183);
            _1209 = ((_1193 * min(10000.0f, _1135.z)) * _1183);
            _1210 = _1192;
            _1211 = 1;
          } else {
            _1202 = _1005;
            _1203 = _992;
            _1204 = _993;
            _1205 = _994;
            _1206 = _995;
            _1207 = 0.0f;
            _1208 = 0.0f;
            _1209 = 0.0f;
            _1210 = 0.0f;
            _1211 = 0;
          }
        } else {
          _1202 = _1005;
          _1203 = _992;
          _1204 = _993;
          _1205 = _994;
          _1206 = _995;
          _1207 = 0.0f;
          _1208 = 0.0f;
          _1209 = 0.0f;
          _1210 = 0.0f;
          _1211 = 0;
        }
      } else {
        _1202 = _1005;
        _1203 = _992;
        _1204 = _993;
        _1205 = _994;
        _1206 = _995;
        _1207 = 0.0f;
        _1208 = 0.0f;
        _1209 = 0.0f;
        _1210 = 0.0f;
        _1211 = 0;
      }
    } else {
      _1202 = _1005;
      _1203 = _992;
      _1204 = _993;
      _1205 = _994;
      _1206 = _995;
      _1207 = 0.0f;
      _1208 = 0.0f;
      _1209 = 0.0f;
      _1210 = 0.0f;
      _1211 = 0;
    }
  }
  _1213 = 0;
  while(true) {
    _1215 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1213) + (int)(20)))];
    _1243 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1213) + (int)(36)))];
    // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
    // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
    float3 _rndx_surfel_jitter_1254 = RenoDXSurfelVoxelJitter(float3(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x + _164) * _1215.w) + _1243.x, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y + _165) * _1215.w) + _1243.y, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z + _166) * _1215.w) + _1243.z), float2(_74, _75), _177, _frameNumber.x);
    _1253 = (int)(floor(_rndx_surfel_jitter_1254.x));
    _1254 = (int)(floor(_rndx_surfel_jitter_1254.y));
    _1255 = (int)(floor(_rndx_surfel_jitter_1254.z));
    // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
    if (((((int)_1253 >= (int)((int)(_1215.x + -63.0f))) && ((int)_1253 < (int)((int)(_1215.x + 63.0f)))) && (((int)_1254 >= (int)((int)(_1215.y + -31.0f))) && ((int)_1254 < (int)((int)(_1215.y + 31.0f))))) && (((int)_1255 >= (int)((int)(_1215.z + -63.0f))) && ((int)_1255 < (int)((int)(_1215.z + 63.0f))))) {
      _1274 = (_1253 & 127);
      _1275 = _1213;
    } else {
      _1268 = (int)(_1213) + (int)(1);
      if ((uint)_1268 < (uint)8) {
        _1213 = _1268;
        continue;
      } else {
        _1274 = -10000;
        _1275 = -10000;
      }
    }
    if (!(_1274 == -10000)) {
      _1282 = ((float)((int)((int)((uint)(1) << (_1275 & 31)))));
    } else {
      _1282 = 1.0f;
    }
    _1288 = select(_194, (((frac(frac(dot(float2(((_177 * 32.665f) + _74), ((_177 * 11.815f) + _75)), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 2.0f) * _1282) * __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x), 0.0f);
    if (_1020) {
      _1290 = _lightingParams.z * 1.3434899f;
      _1291 = -0.0f - _1290;
      if (((_166 > _1291) && (_166 < _1290)) && (((_164 > _1291) && (_164 < _1290)) && ((_165 > _1291) && (_165 < _1290)))) {
        _1304 = 1.0f / _203;
        _1305 = 1.0f / _204;
        _1306 = 1.0f / _205;
        _1310 = _1304 * (_1291 - _164);
        _1311 = _1305 * (_1291 - _165);
        _1312 = _1306 * (_1291 - _166);
        _1316 = _1304 * (_1290 - _164);
        _1317 = _1305 * (_1290 - _165);
        _1318 = _1306 * (_1290 - _166);
        _1328 = min(min(max(_1310, _1316), max(_1311, _1317)), max(_1312, _1318));
        if ((_1328 > 0.0f) && ((_1328 >= 0.0f) && (max(max(min(_1310, _1316), min(_1311, _1317)), min(_1312, _1318)) <= _1328))) {
          _1342 = _1328;
          _1343 = ((_1328 * _203) + _164);
          _1344 = ((_1328 * _204) + _165);
          _1345 = ((_1328 * _205) + _166);
        } else {
          _1342 = 0.0f;
          _1343 = _164;
          _1344 = _165;
          _1345 = _166;
        }
      } else {
        _1342 = 0.0f;
        _1343 = _164;
        _1344 = _165;
        _1345 = _166;
      }
      _1349 = select(((_1202 > 0.0f) && (_1210 >= 1.0f)), _1202, 256.0f);
      _1351 = 0;
      while(true) {
        _1353 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1351) + (int)(20)))];
        _1381 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1351) + (int)(36)))];
        // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
        // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
        float3 _rndx_surfel_jitter_1392 = RenoDXSurfelVoxelJitter(float3(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x + _1343) * _1353.w) + _1381.x, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y + _1344) * _1353.w) + _1381.y, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z + _1345) * _1353.w) + _1381.z), float2(_74, _75), _177, _frameNumber.x);
        _1391 = (int)(floor(_rndx_surfel_jitter_1392.x));
        _1392 = (int)(floor(_rndx_surfel_jitter_1392.y));
        _1393 = (int)(floor(_rndx_surfel_jitter_1392.z));
        // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
        if (!(((((int)_1391 >= (int)((int)(_1353.x + -63.0f))) && ((int)_1391 < (int)((int)(_1353.x + 63.0f)))) && (((int)_1392 >= (int)((int)(_1353.y + -31.0f))) && ((int)_1392 < (int)((int)(_1353.y + 31.0f))))) && (((int)_1393 >= (int)((int)(_1353.z + -63.0f))) && ((int)_1393 < (int)((int)(_1353.z + 63.0f)))))) {
          _1406 = (int)(_1351) + (int)(1);
          if ((uint)_1406 < (uint)8) {
            _1351 = _1406;
            continue;
          } else {
            _1409 = -10000;
          }
        } else {
          _1409 = _1351;
        }
        if (!((_1409 == -10000) || ((int)_1409 > (int)4))) {
          _1419 = _1343 + (_1288 * _203);
          _1420 = _1344 + (_1288 * _204);
          _1421 = _1345 + (_1288 * _205);
          _1425 = (_203 == 0.0f);
          _1426 = (_204 == 0.0f);
          _1427 = (_205 == 0.0f);
          _1428 = select(_1425, 0.0f, (1.0f / _203));
          _1429 = select(_1426, 0.0f, (1.0f / _204));
          _1430 = select(_1427, 0.0f, (1.0f / _205));
          _1431 = (_203 > 0.0f);
          _1432 = (_204 > 0.0f);
          _1433 = (_205 > 0.0f);
          if (_1349 > 0.0f) {
            _1446 = 0;
            _1447 = 0.0f;
            _1448 = 0.0f;
            _1449 = _1421;
            _1450 = _1420;
            _1451 = _1419;
            while(true) {
              _1453 = 0;
              while(true) {
                _1455 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1453) + (int)(20)))];
                _1474 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1453) + (int)(36)))];
                _1478 = ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x + _1451) * _1455.w) + _1474.x;
                _1479 = ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y + _1450) * _1455.w) + _1474.y;
                _1480 = ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z + _1449) * _1455.w) + _1474.z;
                if (!((_1480 >= (_1455.z + -63.0f)) && ((_1478 >= (_1455.x + -63.0f)) && (_1479 >= (_1455.y + -31.0f)))) || (((_1480 >= (_1455.z + -63.0f)) && ((_1478 >= (_1455.x + -63.0f)) && (_1479 >= (_1455.y + -31.0f)))) && (!((_1480 < (_1455.z + 63.0f)) && ((_1478 < (_1455.x + 63.0f)) && (_1479 < (_1455.y + 31.0f))))))) {
                  _1496 = (int)(_1453) + (int)(1);
                  if ((int)_1496 < (int)8) {
                    _1453 = _1496;
                    continue;
                  } else {
                    _1696 = _1448;
                    _1697 = _1449;
                    _1698 = _1450;
                    _1699 = _1451;
                    _1700 = _1447;
                    _1701 = -10000.0f;
                  }
                } else {
                  if (_1453 == -10000) {
                    _1690 = _1448;
                    _1691 = _1449;
                    _1692 = _1450;
                    _1693 = _1451;
                    _1694 = _1447;
                    _1696 = _1690;
                    _1697 = _1691;
                    _1698 = _1692;
                    _1699 = _1693;
                    _1700 = _1694;
                    _1701 = -10000.0f;
                  } else {
                    _1503 = (float)((int)((int)((uint)(1) << (_1453 & 31))));
                    _1504 = _1503 * __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x;
                    _1505 = 1.0f / _1503;
                    _1506 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.y * 0.0078125f;
                    _1515 = _1505 * ((_1451 * _1506) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x);
                    _1516 = _1505 * (((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.y * 0.015625f) * _1450) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y);
                    _1517 = _1505 * ((_1449 * _1506) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z);
                    _1518 = _1515 * 64.0f;
                    _1519 = _1516 * 32.0f;
                    _1520 = _1517 * 64.0f;
                    _1524 = (int)(floor(_1518));
                    _1525 = (int)(floor(_1519));
                    _1526 = (int)(floor(_1520));
                    // [sem: _3__36__0__0__g_axisAlignedDistance_load]
                    _1533 = __3__36__0__0__g_axisAlignedDistanceTextures.Load(int4((_1524 & 63), (_1525 & 31), ((int)(_1526 & 63) | (int)((int)(_1453) << 6)), 0));
                    _1550 = saturate(((float)((uint)((uint)((uint)((uint)(_1533.w)) >> 2)))) * 0.015873017f);  // [sem: expr_sat]
                    _1573 = _1518 - ((float)((int)(_1524)));
                    _1574 = _1519 - ((float)((int)(_1525)));
                    _1575 = _1520 - ((float)((int)(_1526)));
                    _1606 = max(((_1504 * 0.5f) * min(min(select(_1425, 999999.0f, ((select(_1431, 1.0f, 0.0f) - frac(_1515 * 256.0f)) * _1428)), select(_1426, 999999.0f, ((select(_1432, 1.0f, 0.0f) - frac(_1516 * 128.0f)) * _1429))), select(_1427, 999999.0f, ((select(_1433, 1.0f, 0.0f) - frac(_1517 * 256.0f)) * _1430)))), ((_1504 * 2.0f) * min(min(select(_1425, 999999.0f, (select(_1431, ((0.01f - _1573) + ((float)((uint)((uint)(((uint)((uint)(_1533.x)) >> 4) & 15))))), ((0.99f - _1573) - ((float)((uint)((uint)(_1533.x & 15)))))) * _1428)), select(_1426, 999999.0f, (select(_1432, ((0.01f - _1574) + ((float)((uint)((uint)(((uint)((uint)(_1533.y)) >> 4) & 15))))), ((0.99f - _1574) - ((float)((uint)((uint)(_1533.y & 15)))))) * _1429))), select(_1427, 999999.0f, (select(_1433, ((0.01f - _1575) + ((float)((uint)((uint)(((uint)((uint)(_1533.z)) >> 4) & 15))))), ((0.99f - _1575) - ((float)((uint)((uint)(_1533.z & 15)))))) * _1430)))));
                    _1608 = (float)((bool)(_1550 > 0.0f));
                    if (((uint)_1446 < (uint)16) || (_1448 < min(32.0f, (_1504 * 32.0f)))) {
                      _1615 = frac(_1517);
                      // [sem: _3__36__0__1__g_signedDistanceVoxels_sampleLod]
                      _1627 = __3__36__0__1__g_signedDistanceVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1515, _1516, (((((float)((uint)((uint)((uint)(_1453)) * (uint)(130)))) + 1.0f) + ((select((_1615 < 0.0f), 1.0f, 0.0f) + _1615) * 128.0f)) * 0.00096153846f)), 0.0f);
                      _1633 = _1448 * 0.01f;
                      _1634 = 1.0f / _1504;
                      _1650 = (_1627.x + ((_169 * _169) * 0.0002f)) / (((max(((_1504 * 1.06066f) * saturate((_1448 * 0.5f) + 0.5f)), _1633) - _1633) * saturate(((max(1.0f, (_1634 * 0.5f)) * _1634) * min(_1448, max(0.0f, (_1349 - _1448)))) + -1.0f)) + _1633);
                      _1656 = saturate((saturate(1.0f - (_1650 * _1650)) * _1608) + _1447);  // [sem: expr_sat]
                      if (!(((int)_1453 > (int)2) || (_1627.x > _1504))) {
                        _1670 = _1656;  // [sem: expr_sat]
                        _1671 = min(_1606, _1627.x);
                      } else {
                        _1670 = _1656;  // [sem: expr_sat]
                        _1671 = _1606;
                      }
                    } else {
                      if (!((_1533.w & 1) == 0)) {
                        _1670 = saturate((_1608 * 0.5f) + _1447);  // [sem: expr_sat]
                        _1671 = _1606;
                      } else {
                        _1670 = _1447;  // [sem: expr_sat]
                        _1671 = _1606;
                      }
                    }
                    if (!(_1670 >= 0.5f)) {
                      _1676 = max(_1671, (__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x * 0.05f));
                      _1677 = _1676 + _1448;
                      _1681 = (_1676 * _203) + _1451;
                      _1682 = (_1676 * _204) + _1450;
                      _1683 = (_1676 * _205) + _1449;
                      _1684 = (int)(_1446) + (int)(1);
                      if (((uint)_1684 < (uint)192) && (_1677 < _1349)) {
                        _1446 = _1684;
                        _1447 = _1670;
                        _1448 = _1677;
                        _1449 = _1683;
                        _1450 = _1682;
                        _1451 = _1681;
                        __loop_jump_target = 1445;
                        break;
                      } else {
                        _1690 = _1677;
                        _1691 = _1683;
                        _1692 = _1682;
                        _1693 = _1681;
                        _1694 = _1670;
                        _1696 = _1690;
                        _1697 = _1691;
                        _1698 = _1692;
                        _1699 = _1693;
                        _1700 = _1694;
                        _1701 = -10000.0f;
                      }
                    } else {
                      _1696 = _1448;
                      _1697 = _1449;
                      _1698 = _1450;
                      _1699 = _1451;
                      _1700 = _1550;
                      _1701 = ((float)((int)(_1453)));
                    }
                  }
                }
                break;
              }
              if (__loop_jump_target == 1445) {
                __loop_jump_target = -1;
                continue;
              }
              if (__loop_jump_target != -1) {
                break;
              }
              break;
            }
          } else {
            _1696 = 0.0f;
            _1697 = _1421;
            _1698 = _1420;
            _1699 = _1419;
            _1700 = 0.0f;
            _1701 = -10000.0f;
          }
          _1702 = (int)(_1701);
          if ((uint)_1702 < (uint)8) {
            _1705 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x * 0.5f;
            _1709 = _1699 - (_1705 * _203);
            _1710 = _1698 - (_1705 * _204);
            _1711 = _1697 - (_1705 * _205);
            if ((int)_1702 < (int)6) {
              _1718 = 0;
              while(true) {
                _1720 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1718) + (int)(20)))];
                _1748 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1718) + (int)(36)))];
                // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
                // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
                float3 _rndx_surfel_jitter_1759 = RenoDXSurfelVoxelJitter(float3(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x + _1709) * _1720.w) + _1748.x, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y + _1710) * _1720.w) + _1748.y, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z + _1711) * _1720.w) + _1748.z), float2(_74, _75), _177, _frameNumber.x);
                _1758 = (int)(floor(_rndx_surfel_jitter_1759.x));
                _1759 = (int)(floor(_rndx_surfel_jitter_1759.y));
                _1760 = (int)(floor(_rndx_surfel_jitter_1759.z));
                // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
                if (((((int)_1758 >= (int)((int)(_1720.x + -63.0f))) && ((int)_1758 < (int)((int)(_1720.x + 63.0f)))) && (((int)_1759 >= (int)((int)(_1720.y + -31.0f))) && ((int)_1759 < (int)((int)(_1720.y + 31.0f))))) && (((int)_1760 >= (int)((int)(_1720.z + -63.0f))) && ((int)_1760 < (int)((int)(_1720.z + 63.0f))))) {
                  _1781 = (_1758 & 127);
                  _1782 = (_1759 & 63);
                  _1783 = (_1760 & 127);
                  _1784 = _1718;
                } else {
                  _1773 = (int)(_1718) + (int)(1);
                  if ((uint)_1773 < (uint)8) {
                    _1718 = _1773;
                    continue;
                  } else {
                    _1781 = -10000;
                    _1782 = -10000;
                    _1783 = -10000;
                    _1784 = -10000;
                  }
                }
                if (!((uint)_1784 > (uint)5)) {
                  _1796 = (((uint)(__3__36__0__0__g_surfelIndicesVoxelsTextures.Load(int4(_1781, _1782, ((int)((uint)((uint)((int)((int)((uint)((uint)(_1784)) * (uint)(130))) | (int)(1))) + (uint)((uint)(_1783)))), 0)))).x) & 4194303;
                  _1800 = (_1796 != 0) && ((uint)((int)(_1796) + (int)(4)) < (uint)3145729);
                  _1801 = select(_1800, _1781, -10000);
                  _1802 = select(_1800, _1782, -10000);
                  _1803 = select(_1800, _1783, -10000);
                  _1804 = select(_1800, _1784, -10000);
                  _1805 = _1705 * ((float)((int)((int)((uint)(1) << (_1784 & 31)))));
                  _1810 = 0;
                  while(true) {
                    _1812 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1810) + (int)(20)))];
                    _1840 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1810) + (int)(36)))];
                    // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
                    // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
                    float3 _rndx_surfel_jitter_1851 = RenoDXSurfelVoxelJitter(float3((((_1709 - _1805) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x) * _1812.w) + _1840.x, (((_1710 - _1805) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y) * _1812.w) + _1840.y, (((_1711 - _1805) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z) * _1812.w) + _1840.z), float2(_74, _75), _177, _frameNumber.x);
                    _1850 = (int)(floor(_rndx_surfel_jitter_1851.x));
                    _1851 = (int)(floor(_rndx_surfel_jitter_1851.y));
                    _1852 = (int)(floor(_rndx_surfel_jitter_1851.z));
                    // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
                    if (((((int)_1850 >= (int)((int)(_1812.x + -63.0f))) && ((int)_1850 < (int)((int)(_1812.x + 63.0f)))) && (((int)_1851 >= (int)((int)(_1812.y + -31.0f))) && ((int)_1851 < (int)((int)(_1812.y + 31.0f))))) && (((int)_1852 >= (int)((int)(_1812.z + -63.0f))) && ((int)_1852 < (int)((int)(_1812.z + 63.0f))))) {
                      _1873 = (_1850 & 127);
                      _1874 = (_1851 & 63);
                      _1875 = (_1852 & 127);
                      _1876 = _1810;
                    } else {
                      _1865 = (int)(_1810) + (int)(1);
                      if ((uint)_1865 < (uint)8) {
                        _1810 = _1865;
                        continue;
                      } else {
                        _1873 = -10000;
                        _1874 = -10000;
                        _1875 = -10000;
                        _1876 = -10000;
                      }
                    }
                    if (!((uint)_1876 > (uint)5)) {
                      if (_1796 == 0) {
                        _1882 = 0;
                        _1883 = _1804;
                        _1884 = _1803;
                        _1885 = _1802;
                        _1886 = _1801;
                        while(true) {
                          _1895 = 0;
                          _1896 = _1883;
                          _1897 = _1884;
                          _1898 = _1885;
                          _1899 = _1886;
                          while(true) {
                            _1906 = 0;
                            while(true) {
                              _1907 = (int)(_1906) + (int)(_1873);
                              _1908 = (int)(_1895) + (int)(_1874);
                              _1909 = (int)(_1882) + (int)(_1875);
                              bool __branch_chain_1905;
                              if (((uint)_1908 > (uint)63) || ((uint)((int)(_1907) | (int)(_1909)) > (uint)127)) {
                                _1927 = 0;
                                __branch_chain_1905 = true;
                              } else {
                                _1921 = (((uint)(__3__36__0__0__g_surfelIndicesVoxelsTextures.Load(int4(_1907, _1908, ((int)((uint)((uint)(_1909)) + (uint)((uint)((int)((int)((uint)((uint)(_1876)) * (uint)(130))) | (int)(1))))), 0)))).x) & 4194303;
                                if (!((_1921 != 0) && ((uint)((int)(_1921) + (int)(4)) < (uint)3145729))) {
                                  _1927 = _1921;
                                  __branch_chain_1905 = true;
                                } else {
                                  _1933 = _1907;
                                  _1934 = _1908;
                                  _1935 = _1909;
                                  _1936 = _1876;
                                  _1937 = _1921;
                                  __branch_chain_1905 = false;
                                }
                              }
                              if (__branch_chain_1905) {
                                _1928 = (int)(_1906) + (int)(1);
                                if (((int)_1928 < (int)2) && (_1927 == 0)) {
                                  _1906 = _1928;
                                  continue;
                                } else {
                                  _1933 = _1899;
                                  _1934 = _1898;
                                  _1935 = _1897;
                                  _1936 = _1896;
                                  _1937 = _1927;
                                }
                              }
                              _1938 = (int)(_1895) + (int)(1);
                              if (((int)_1938 < (int)2) && (_1937 == 0)) {
                                _1895 = _1938;
                                _1896 = _1936;
                                _1897 = _1935;
                                _1898 = _1934;
                                _1899 = _1933;
                                __loop_jump_target = 1894;
                                break;
                              }
                              while(true) {
                                _1901 = (int)(_1882) + (int)(1);
                                if (((int)_1901 < (int)2) && (_1937 == 0)) {
                                  _1882 = _1901;
                                  _1883 = _1936;
                                  _1884 = _1935;
                                  _1885 = _1934;
                                  _1886 = _1933;
                                  __loop_jump_target = 1881;
                                  break;
                                }
                                while(true) {
                                  _1889 = _1936;
                                  _1890 = _1935;
                                  _1891 = _1934;
                                  _1892 = _1933;
                                  break;
                                }
                                break;
                              }
                              if (__loop_jump_target != -1) {
                                break;
                              }
                              break;
                            }
                            if (__loop_jump_target == 1894) {
                              __loop_jump_target = -1;
                              continue;
                            }
                            if (__loop_jump_target != -1) {
                              break;
                            }
                            break;
                          }
                          if (__loop_jump_target == 1881) {
                            __loop_jump_target = -1;
                            continue;
                          }
                          if (__loop_jump_target != -1) {
                            break;
                          }
                          break;
                        }
                      } else {
                        _1889 = _1804;
                        _1890 = _1803;
                        _1891 = _1802;
                        _1892 = _1801;
                      }
                      if ((uint)_1889 < (uint)6) {
                        _1943 = (uint)((uint)(_1889)) * (uint)(130);
                        _1949 = (((uint)(__3__36__0__0__g_surfelIndicesVoxelsTextures.Load(int4(_1892, _1891, ((int)((uint)((uint)((int)(_1943) | (int)(1))) + (uint)((uint)(_1890)))), 0)))).x) & 4194303;
                        if ((_1949 != 0) && ((uint)((int)(_1949) + (int)(4)) < (uint)3145729)) {
                          _1956 = (uint)(1) << (_1889 & 31);
                          _1958 = ((float)((int)(_1956))) * __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x;
                          _1960 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_1889)) + (uint)(20)))];
                          _1996 = 0.0f;
                          _1997 = 0.0f;
                          _1998 = 0.0f;
                          _1999 = 0.0f;
                          _2000 = 0;
                          while(true) {
                            _2002 = (int)((int)(_1949) + (int)(-1)) + (int)(_2000);
                            _2005 = __3__37__0__0__g_surfelDataBuffer[_2002]._baseColor;
                            _2007 = __3__37__0__0__g_surfelDataBuffer[_2002]._normal;
                            _2010 = __3__37__0__0__g_surfelDataBuffer[_2002]._radius;
                            if (!(_2005 == 0)) {
                              _2013 = __3__37__0__0__g_surfelDataBuffer[_2002]._radiance.z;
                              _2014 = __3__37__0__0__g_surfelDataBuffer[_2002]._radiance.y;
                              _2015 = __3__37__0__0__g_surfelDataBuffer[_2002]._radiance.x;
                              _2021 = (float)((uint)((uint)(_2005 & 255)));
                              _2022 = (float)((uint)((uint)(((uint)((uint)(_2005)) >> 8) & 255)));
                              _2023 = (float)((uint)((uint)(((uint)((uint)(_2005)) >> 16) & 255)));
                              _2048 = select(((_2021 * 0.003921569f) < 0.04045f), (_2021 * 0.000303527f), exp2(log2((_2021 * 0.003717127f) + 0.052132703f) * 2.4f));
                              _2049 = select(((_2022 * 0.003921569f) < 0.04045f), (_2022 * 0.000303527f), exp2(log2((_2022 * 0.003717127f) + 0.052132703f) * 2.4f));
                              _2050 = select(((_2023 * 0.003921569f) < 0.04045f), (_2023 * 0.000303527f), exp2(log2((_2023 * 0.003717127f) + 0.052132703f) * 2.4f));
                              _2062 = (((float)((uint)((uint)(_2007 & 255)))) * 0.007874016f) + -1.0f;
                              _2063 = (((float)((uint)((uint)(((uint)((uint)(_2007)) >> 8) & 255)))) * 0.007874016f) + -1.0f;
                              _2064 = (((float)((uint)((uint)(((uint)((uint)(_2007)) >> 16) & 255)))) * 0.007874016f) + -1.0f;
                              _2066 = rsqrt(dot(float3(_2062, _2063, _2064), float3(_2062, _2063, _2064)));  // [sem: invLength]
                              _2068 = ((_2007 & 16777215) == 0);
                              _2072 = (_1958 * 0.0019607844f) * ((float)((uint16_t)((int16_t)(_2010 & 255))));
                              _2088 = (((((float)((uint)((uint)((uint)((uint)(_2005)) >> 24)))) * 0.003937008f) + -0.5f) * _1958) + ((((_1960.x + -63.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_1892)) + (uint)(64)) - (uint)((uint)((int)(_1960.x))))) & 127)))) * _1958) - _viewPos.x);
                              _2089 = (((((float)((uint)((uint)((uint)((uint)(_2007)) >> 24)))) * 0.003937008f) + -0.5f) * _1958) + ((((_1960.y + -31.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_1891)) + (uint)(32)) - (uint)((uint)((int)(_1960.y))))) & 63)))) * _1958) - _viewPos.y);
                              _2090 = (((((float)((uint16_t)((int16_t)((uint16_t)(_2010) >> 8)))) * 0.003937008f) + -0.5f) * _1958) + ((((_1960.z + -63.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_1890)) + (uint)(64)) - (uint)((uint)((int)(_1960.z))))) & 127)))) * _1958) - _viewPos.z);
                              if (!((((_2015 < 0.0h) || ((_2048 > 1.1f) || (_2048 < 0.0f))) || ((_2014 < 0.0h) || ((_2049 > 1.1f) || (_2049 < 0.0f)))) || ((_2013 < 0.0h) || ((_2050 > 1.1f) || (_2050 < 0.0f))))) {
                                _2112 = -0.0f - _205;
                                _2115 = -0.0f - _204;
                                _2118 = -0.0f - _203;
                                _2127 = -0.0f - min(0.0f, (-0.0f - float(_2015)));
                                _2128 = -0.0f - min(0.0f, (-0.0f - float(_2014)));
                                _2129 = -0.0f - min(0.0f, (-0.0f - float(_2013)));
                                _2149 = ((-0.0f - _1343) - (_1696 * _203)) + _2088;
                                _2152 = ((-0.0f - _1344) - (_1696 * _204)) + _2089;
                                _2155 = ((-0.0f - _1345) - (_1696 * _205)) + _2090;
                                _2156 = dot(float3(_2149, _2152, _2155), float3(_2118, _2115, _2112));
                                _2160 = _2149 - (_2156 * _2118);
                                _2161 = _2152 - (_2156 * _2115);
                                _2162 = _2155 - (_2156 * _2112);
                                _2188 = 1.0f / ((float)((uint)((uint)(_1956))));
                                _2192 = frac(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.z * _2090) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z) * _2188);
                                _2217 = select(((int)_1889 > (int)5), 1.0f, ((saturate((saturate(dot(float3(_2118, _2115, _2112), float3(select(_2068, _2118, (_2066 * _2062)), select(_2068, _2115, (_2066 * _2063)), select(_2068, _2112, (_2066 * _2064))))) + -0.03125f) * 1.032258f) * ((float)((bool)(dot(float3(_2160, _2161, _2162), float3(_2160, _2161, _2162)) < ((_2072 * _2072) * 64.0f))))) * ((float)((bool)(((__3__36__0__1__g_signedDistanceVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3((((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.x * _2088) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x) * _2188), (((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.y * _2089) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y) * _2188), (((((float)((uint)((uint)(_1943)))) + 1.0f) + ((select((_2192 < 0.0f), 1.0f, 0.0f) + _2192) * 128.0f)) * 0.00096153846f)), 0.0f)).x) > ((_1958 * 0.25f) * (saturate((dot(float3(_2127, _2128, _2129), float3(0.212671f, 0.71516f, 0.072169f)) * 0.0001f) / _exposure3.w) + 1.0f)))))));
                                _2224 = (((((_2049 * 0.33951f) + (_2048 * 0.61312f)) + (_2050 * 0.04737f)) * _2127) * _2217) + _1996;
                                _2225 = (((((_2049 * 0.91636f) + (_2048 * 0.0702f)) + (_2050 * 0.01345f)) * _2128) * _2217) + _1997;
                                _2226 = (((((_2049 * 0.10958f) + (_2048 * 0.02062f)) + (_2050 * 0.8698f)) * _2129) * _2217) + _1998;
                                _2227 = _2217 + _1999;
                                _2228 = (int)(_2000) + (int)(1);
                                if ((uint)_2228 < (uint)4) {
                                  _1996 = _2224;
                                  _1997 = _2225;
                                  _1998 = _2226;
                                  _1999 = _2227;
                                  _2000 = _2228;
                                  continue;
                                } else {
                                  _2231 = _2224;
                                  _2232 = _2225;
                                  _2233 = _2226;
                                  _2234 = _2227;
                                }
                              } else {
                                _2231 = _1996;
                                _2232 = _1997;
                                _2233 = _1998;
                                _2234 = _1999;
                              }
                            } else {
                              _2231 = _1996;
                              _2232 = _1997;
                              _2233 = _1998;
                              _2234 = _1999;
                            }
                            if (_2234 > 0.0f) {
                              _2237 = 1.0f / _2234;
                              _2251 = 1.0f;
                              _2252 = (-0.0f - min(0.0f, (-0.0f - (_2231 * _2237))));
                              _2253 = (-0.0f - min(0.0f, (-0.0f - (_2232 * _2237))));
                              _2254 = (-0.0f - min(0.0f, (-0.0f - (_2233 * _2237))));
                            } else {
                              _2251 = 0.0f;
                              _2252 = _2231;
                              _2253 = _2232;
                              _2254 = _2233;
                            }
                            break;
                          }
                        } else {
                          _2251 = 0.0f;
                          _2252 = 0.0f;
                          _2253 = 0.0f;
                          _2254 = 0.0f;
                        }
                      } else {
                        _2251 = 0.0f;
                        _2252 = 0.0f;
                        _2253 = 0.0f;
                        _2254 = 0.0f;
                      }
                    } else {
                      _2251 = 1.0f;
                      _2252 = 0.0f;
                      _2253 = 0.0f;
                      _2254 = 0.0f;
                    }
                    break;
                  }
                } else {
                  _2251 = 1.0f;
                  _2252 = 0.0f;
                  _2253 = 0.0f;
                  _2254 = 0.0f;
                }
                break;
              }
            } else {
              _2251 = 1.0f;
              _2252 = 0.0f;
              _2253 = 0.0f;
              _2254 = 0.0f;
            }
            _2262 = saturate((_1696 * 0.25f) / (((float)((int)((int)((uint)(1) << (_1409 & 31))))) * __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x)) * _2251;
            _2272 = -0.0f - min(0.0f, (-0.0f - (_2252 * _2262)));
            _2273 = -0.0f - min(0.0f, (-0.0f - (_2253 * _2262)));
            _2274 = -0.0f - min(0.0f, (-0.0f - (_2254 * _2262)));
            _2276 = select(((int)_1702 > (int)-1), 1.0f, 0.0f);
            _2277 = max(1e-06f, _1696);
            if (_2277 > 0.0f) {
              _2282 = (_2277 + _1342);
              _2283 = _2272;
              _2284 = _2273;
              _2285 = _2274;
              _2286 = _2276;
            } else {
              _2282 = _2277;
              _2283 = _2272;
              _2284 = _2273;
              _2285 = _2274;
              _2286 = _2276;
            }
          } else {
            _2282 = 0.0f;
            _2283 = 0.0f;
            _2284 = 0.0f;
            _2285 = 0.0f;
            _2286 = _1700;
          }
        } else {
          _2282 = 0.0f;
          _2283 = 0.0f;
          _2284 = 0.0f;
          _2285 = 0.0f;
          _2286 = 0.0f;
        }
        break;
      }
    } else {
      _2282 = _1005;
      _2283 = _1001;
      _2284 = _1002;
      _2285 = _1003;
      _2286 = _1004;
    }
    _2289 = saturate(5.0000005f - (_169 * 0.019531252f));  // [sem: expr_sat]
    _2290 = (_1211 != 0);
    if ((_1210 > 0.0f) && ((_1202 > 0.0f) && _2290)) {
      if (!(_1202 < _2282)) {
        _2300 = (_2282 <= 0.0f);
      } else {
        _2300 = true;
      }
    } else {
      _2300 = false;
    }
    _2304 = saturate(max(select(_2300, 1.0f, 0.0f), (1.0f - _2289)));  // [sem: expr_sat]
    _2305 = _2304 * _1210;
    _2308 = min(_2289, saturate(1.0f - _2305));
    if (!(_2286 == 0.0f)) {
      _2323 = ((_2308 * _2283) + (_2304 * _1207));
      _2324 = ((_2308 * _2284) + (_2304 * _1208));
      _2325 = ((_2308 * _2285) + (_2304 * _1209));
      _2326 = ((_2308 * _2286) + _2305);
    } else {
      _2323 = _1207;
      _2324 = _1208;
      _2325 = _1209;
      _2326 = _1210;
    }
    _2329 = 1.0f / max(1e-06f, (_2308 + _2304));
    _2333 = _2329 * ((_2308 * _2282) + (_2304 * _1202));
    _2335 = _2329 * _2304;
    _2339 = (_2333 * _203) + _164;
    _2340 = (_2333 * _204) + _165;
    _2341 = (_2333 * _205) + _166;
    [branch]
    if (!(_2333 <= 0.0f)) {
      _2371 = mad((_viewProjRelative[3].z), _2341, mad((_viewProjRelative[3].y), _2340, ((_viewProjRelative[3].x) * _2339))) + (_viewProjRelative[3].w);
      _2376 = (((mad((_viewProjRelative[0].z), _2341, mad((_viewProjRelative[0].y), _2340, ((_viewProjRelative[0].x) * _2339))) + (_viewProjRelative[0].w)) / _2371) * 0.5f) + 0.5f;
      _2377 = 0.5f - (((mad((_viewProjRelative[1].z), _2341, mad((_viewProjRelative[1].y), _2340, ((_viewProjRelative[1].x) * _2339))) + (_viewProjRelative[1].w)) / _2371) * 0.5f);
      if (((_2376 >= 0.0f) && (_2376 <= 1.0f)) && ((_2377 >= 0.0f) && (_2377 <= 1.0f))) {
        if (_2290 && (((mad((_viewProjRelative[2].z), _2341, mad((_viewProjRelative[2].y), _2340, ((_viewProjRelative[2].x) * _2339))) + (_viewProjRelative[2].w)) / _2371) > 0.0f)) {
          if (_renderParams.x == 0.0f) {
            // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod]
            half4 _2404 = __3__36__0__0__g_sceneShadowColor.SampleLevel(__3__40__0__0__g_sampler, float2(_2376, _2377), 0.0f);
            _2412 = float(_2404.x);  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
            _2413 = float(_2404.y);  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
            _2414 = float(_2404.z);  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
          } else {
            _2412 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
            _2413 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
            _2414 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
          }
        } else {
          _2412 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
          _2413 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
          _2414 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
        }
      } else {
        _2412 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
        _2413 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
        _2414 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
      }
      _2420 = -0.0f - _viewPos.y;
      _2422 = _viewPos.x + _2339;
      _2423 = _viewPos.y + _2340;
      _2424 = _viewPos.z + _2341;
      _2429 = _2422 - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].x);
      _2430 = _2423 - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].y);
      _2431 = _2424 - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].z);
      _2451 = mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].z), _2431, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].y), _2430, ((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].x) * _2429))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].w);
      _2455 = mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].z), _2431, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].y), _2430, ((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].x) * _2429))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].w);
      _2462 = 2.0f / __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.y;
      _2463 = 1.0f - _2462;
      _2470 = (((!(_2451 <= _2463)) || (!(_2451 >= _2462))) || (!(_2455 <= _2463))) || (!(_2455 >= _2462));
      _2479 = _2422 - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].x);
      _2480 = _2423 - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].y);
      _2481 = _2424 - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].z);
      _2501 = mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].z), _2481, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].y), _2480, ((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].x) * _2479))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].w);
      _2505 = mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].z), _2481, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].y), _2480, ((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].x) * _2479))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].w);
      _2516 = (((!(_2501 <= _2463)) || (!(_2501 >= _2462))) || (!(_2505 <= _2463))) || (!(_2505 >= _2462));
      _2517 = select(_2516, select(_2470, 0.0f, _2451), _2501);
      _2518 = select(_2516, select(_2470, 0.0f, _2455), _2505);
      _2519 = select(_2516, select(_2470, 0.0f, (mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].z), _2431, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].y), _2430, ((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].x) * _2429))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].w))), (mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].z), _2481, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].y), _2480, ((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].x) * _2479))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].w)));
      _2520 = select(_2516, select(_2470, -1, 1), 0);
      [branch]
      if (!(_2520 == -1)) {
        _2526 = (_2517 * __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.x) + -0.5f;
        _2527 = (_2518 * __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.y) + -0.5f;
        _2530 = (int)(floor(_2526));
        _2531 = (int)(floor(_2527));
        _2534 = (uint)((uint)(_2530)) + (uint)(1);
        _2535 = (uint)((uint)(_2531)) + (uint)(1);
        if (!(((uint)_2530 > (uint)((int)((uint)(__3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.x)))) || ((uint)_2531 > (uint)((int)((uint)(__3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.y)))))) {
          // [sem: _3__36__0__0__g_shadowColorArray_sampleLod]
          half4 _2552 = __3__36__0__0__g_shadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_2517, _2518, ((float)((uint)((uint)(_2520))))), 0.0f);
          _2558 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_2530, _2531, _2520, 0)))).x);
          _2559 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_2534, _2531, _2520, 0)))).x);
          _2560 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_2530, _2535, _2520, 0)))).x);
          _2561 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_2534, _2535, _2520, 0)))).x);
          _2562 = (half)(_2552.x);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
          _2563 = (half)(_2552.y);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
          _2564 = (half)(_2552.z);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
          _2565 = (half)(_2552.w);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
        } else {
          _2558 = 0.0f;
          _2559 = 0.0f;
          _2560 = 0.0f;
          _2561 = 0.0f;
          _2562 = 1.0h;  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
          _2563 = 1.0h;  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
          _2564 = 1.0h;  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
          _2565 = 1.0h;  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
        }
        _2566 = (int)(_2520) << 2;
        _2568 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2566) + (int)(111)))];
        _2574 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2566) + (int)(112)))];
        _2580 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2566) + (int)(113)))];
        _2586 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2566) + (int)(114)))];
        _2591 = _2568.x * _2517;
        _2595 = _2568.y * _2517;
        _2599 = _2568.z * _2517;
        _2603 = _2568.w * _2517;
        _2606 = mad(_2580.w, _2558, mad(_2574.w, _2518, _2603)) + _2586.w;
        _2607 = (mad(_2580.x, _2558, mad(_2574.x, _2518, _2591)) + _2586.x) / _2606;
        _2608 = (mad(_2580.y, _2558, mad(_2574.y, _2518, _2595)) + _2586.y) / _2606;
        _2609 = (mad(_2580.z, _2558, mad(_2574.z, _2518, _2599)) + _2586.z) / _2606;
        _2612 = _2517 + (__3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.z * 4.0f);
        _2628 = mad(_2580.w, _2559, mad(_2574.w, _2518, (_2568.w * _2612))) + _2586.w;
        _2634 = _2518 - (__3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.w * 2.0f);
        _2646 = mad(_2580.w, _2560, mad(_2574.w, _2634, _2603)) + _2586.w;
        _2650 = ((mad(_2580.x, _2560, mad(_2574.x, _2634, _2591)) + _2586.x) / _2646) - _2607;
        _2651 = ((mad(_2580.y, _2560, mad(_2574.y, _2634, _2595)) + _2586.y) / _2646) - _2608;
        _2652 = ((mad(_2580.z, _2560, mad(_2574.z, _2634, _2599)) + _2586.z) / _2646) - _2609;
        _2653 = ((mad(_2580.x, _2559, mad(_2574.x, _2518, (_2568.x * _2612))) + _2586.x) / _2628) - _2607;
        _2654 = ((mad(_2580.y, _2559, mad(_2574.y, _2518, (_2568.y * _2612))) + _2586.y) / _2628) - _2608;
        _2655 = ((mad(_2580.z, _2559, mad(_2574.z, _2518, (_2568.z * _2612))) + _2586.z) / _2628) - _2609;
        _2658 = (_2652 * _2654) - (_2651 * _2655);
        _2661 = (_2650 * _2655) - (_2652 * _2653);
        _2664 = (_2651 * _2653) - (_2650 * _2654);
        _2666 = rsqrt(dot(float3(_2658, _2661, _2664), float3(_2658, _2661, _2664)));  // [sem: invLength]
        _2667 = _2658 * _2666;
        _2668 = _2661 * _2666;
        _2669 = _2664 * _2666;
        _2670 = frac(_2526);
        _2675 = (saturate(dot(float3(_203, _204, _205), float3(_2667, _2668, _2669))) * 0.002f) + _2519;
        _2688 = saturate(exp2((_2558 - _2675) * 1.442695e+06f));  // [sem: expr_sat]
        _2690 = saturate(exp2((_2560 - _2675) * 1.442695e+06f));  // [sem: expr_sat]
        _2696 = ((saturate(exp2((_2559 - _2675) * 1.442695e+06f)) - _2688) * _2670) + _2688;
        _2703 = _2667;
        _2704 = _2668;
        _2705 = _2669;
        // [sem: expr_sat]
        _2706 = saturate((((_2690 - _2696) + ((saturate(exp2((_2561 - _2675) * 1.442695e+06f)) - _2690) * _2670)) * frac(_2527)) + _2696);
        _2707 = _2558;
        _2708 = _2559;
        _2709 = _2560;
        _2710 = _2561;
        _2711 = _2562;
        _2712 = _2563;
        _2713 = _2564;
        _2714 = _2565;
      } else {
        _2703 = 0.0f;
        _2704 = 0.0f;
        _2705 = 0.0f;
        _2706 = 0.0f;  // [sem: expr_sat]
        _2707 = 0.0f;
        _2708 = 0.0f;
        _2709 = 0.0f;
        _2710 = 0.0f;
        _2711 = 0.0h;
        _2712 = 0.0h;
        _2713 = 0.0h;
        _2714 = 0.0h;
      }
      _2734 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].z), _2341, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].y), _2340, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].x) * _2339))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].w);
      _2738 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].z), _2341, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].y), _2340, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].x) * _2339))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].w);
      _2742 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].z), _2341, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].y), _2340, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].x) * _2339))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].w);
      _2745 = 4.0f / __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.y;
      _2746 = 1.0f - _2745;
      if (!(((!(_2734 <= _2746)) || (!(_2734 >= _2745))) || (!(_2738 <= _2746)))) {
        _2757 = (_2742 >= -1.0f) && ((_2742 <= 1.0f) && (_2738 >= _2745));
        _2765 = select(_2757, 1e-05f, -0.0001f);
        _2766 = select(_2757, _2734, _2517);
        _2767 = select(_2757, _2738, _2518);
        _2768 = select(_2757, _2742, _2519);
        _2769 = select(_2757, 1, _2520);
        _2770 = ((int)(uint)(_2757));
      } else {
        _2765 = -0.0001f;
        _2766 = _2517;
        _2767 = _2518;
        _2768 = _2519;
        _2769 = _2520;
        _2770 = 0;
      }
      _2790 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].z), _2341, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].y), _2340, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].x) * _2339))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].w);
      _2794 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].z), _2341, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].y), _2340, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].x) * _2339))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].w);
      _2798 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].z), _2341, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].y), _2340, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].x) * _2339))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].w);
      if (!(((!(_2790 <= _2746)) || (!(_2790 >= _2745))) || (!(_2794 <= _2746)))) {
        _2809 = (_2798 >= -1.0f) && ((_2794 >= _2745) && (_2798 <= 1.0f));
        _2817 = select(_2809, 1e-05f, _2765);
        _2818 = select(_2809, _2790, _2766);
        _2819 = select(_2809, _2794, _2767);
        _2820 = select(_2809, _2798, _2768);
        _2821 = select(_2809, 0, _2769);
        _2822 = select(_2809, 1, _2770);
      } else {
        _2817 = _2765;
        _2818 = _2766;
        _2819 = _2767;
        _2820 = _2768;
        _2821 = _2769;
        _2822 = _2770;
      }
      [branch]
      if (!(_2822 == 0)) {
        _2832 = (int)(floor((_2818 * __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.x) + -0.5f));
        _2833 = (int)(floor((_2819 * __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.y) + -0.5f));
        _2836 = (uint)((uint)(_2832)) + (uint)(1);
        _2837 = (uint)((uint)(_2833)) + (uint)(1);
        if (!(((uint)_2832 > (uint)((int)((uint)(__3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.x)))) || ((uint)_2833 > (uint)((int)((uint)(__3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.y)))))) {
          _2852 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2832, _2833, _2821, 0)))).x);
          _2853 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2836, _2833, _2821, 0)))).x);
          _2854 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2832, _2837, _2821, 0)))).x);
          _2855 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2836, _2837, _2821, 0)))).x);
        } else {
          _2852 = _2707;
          _2853 = _2708;
          _2854 = _2709;
          _2855 = _2710;
        }
        _2856 = (uint)((uint)(_2821)) << 2;
        _2858 = __3__35__0__0__ShadowConstantBuffer_raw[((uint)((uint)((uint)(_2856)) + (uint)(58)))];
        _2864 = __3__35__0__0__ShadowConstantBuffer_raw[((uint)((uint)((uint)(_2856)) + (uint)(59)))];
        _2870 = __3__35__0__0__ShadowConstantBuffer_raw[((uint)((uint)((uint)(_2856)) + (uint)(60)))];
        _2876 = __3__35__0__0__ShadowConstantBuffer_raw[((uint)((uint)((uint)(_2856)) + (uint)(61)))];
        _2881 = _2858.x * _2818;
        _2885 = _2858.y * _2818;
        _2889 = _2858.z * _2818;
        _2893 = _2858.w * _2818;
        _2896 = mad(_2870.w, _2852, mad(_2864.w, _2819, _2893)) + _2876.w;
        _2897 = (mad(_2870.x, _2852, mad(_2864.x, _2819, _2881)) + _2876.x) / _2896;
        _2898 = (mad(_2870.y, _2852, mad(_2864.y, _2819, _2885)) + _2876.y) / _2896;
        _2899 = (mad(_2870.z, _2852, mad(_2864.z, _2819, _2889)) + _2876.z) / _2896;
        _2902 = _2818 + (__3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.z * 8.0f);
        _2918 = mad(_2870.w, _2853, mad(_2864.w, _2819, (_2858.w * _2902))) + _2876.w;
        _2924 = _2819 - (__3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.w * 4.0f);
        _2936 = mad(_2870.w, _2854, mad(_2864.w, _2924, _2893)) + _2876.w;
        _2940 = ((mad(_2870.x, _2854, mad(_2864.x, _2924, _2881)) + _2876.x) / _2936) - _2897;
        _2941 = ((mad(_2870.y, _2854, mad(_2864.y, _2924, _2885)) + _2876.y) / _2936) - _2898;
        _2942 = ((mad(_2870.z, _2854, mad(_2864.z, _2924, _2889)) + _2876.z) / _2936) - _2899;
        _2943 = ((mad(_2870.x, _2853, mad(_2864.x, _2819, (_2858.x * _2902))) + _2876.x) / _2918) - _2897;
        _2944 = ((mad(_2870.y, _2853, mad(_2864.y, _2819, (_2858.y * _2902))) + _2876.y) / _2918) - _2898;
        _2945 = ((mad(_2870.z, _2853, mad(_2864.z, _2819, (_2858.z * _2902))) + _2876.z) / _2918) - _2899;
        _2948 = (_2942 * _2944) - (_2941 * _2945);
        _2951 = (_2940 * _2945) - (_2942 * _2943);
        _2954 = (_2941 * _2943) - (_2940 * _2944);
        _2956 = rsqrt(dot(float3(_2948, _2951, _2954), float3(_2948, _2951, _2954)));  // [sem: invLength]
        if ((_sunDirection.y > 0.0f) || ((!(_sunDirection.y > 0.0f)) && (_sunDirection.y > _moonDirection.y))) {
          _2974 = _sunDirection.x;
          _2975 = _sunDirection.y;
          _2976 = _sunDirection.z;
        } else {
          _2974 = _moonDirection.x;
          _2975 = _moonDirection.y;
          _2976 = _moonDirection.z;
        }
        _2982 = (_2817 - (saturate(-0.0f - dot(float3(_2974, _2975, _2976), float3(_203, _204, _205))) * 0.0001f)) + _2820;
        _2995 = (_2948 * _2956);
        _2996 = (_2951 * _2956);
        _2997 = (_2954 * _2956);
        _2998 = min(((float)((bool)(_2852 > _2982))), min(min(((float)((bool)(_2853 > _2982))), ((float)((bool)(_2854 > _2982)))), ((float)((bool)(_2855 > _2982)))));
      } else {
        _2995 = _2703;
        _2996 = _2704;
        _2997 = _2705;
        _2998 = _2706;
      }
      _3003 = _viewPos.x - __3__35__0__0__ShadowConstantBuffer_view._shadowRelativePosition.x;
      _3004 = _viewPos.y - __3__35__0__0__ShadowConstantBuffer_view._shadowRelativePosition.y;
      _3005 = _viewPos.z - __3__35__0__0__ShadowConstantBuffer_view._shadowRelativePosition.z;
      _3006 = _3003 + _2339;
      _3007 = _3004 + _2340;
      _3008 = _3005 + _2341;
      _3028 = mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].z), _3008, mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].y), _3007, (_3006 * (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].w);
      _3032 = mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].z), _3008, mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].y), _3007, (_3006 * (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].w);
      _3036 = mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].z), _3008, mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].y), _3007, (_3006 * (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].w);
      if (saturate(_3028) == _3028) {
        if ((_3036 >= 0.0001f) && ((_3036 <= 1.0f) && (saturate(_3032) == _3032))) {
          _3051 = frac((_3028 * 1024.0f) + -0.5f);
          _3055 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_3028, _3032));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
          _3060 = _3036 + -0.005f;
          _3065 = select((_3055.w > _3060), 1.0f, 0.0f);
          _3067 = select((_3055.x > _3060), 1.0f, 0.0f);
          _3074 = ((select((_3055.z > _3060), 1.0f, 0.0f) - _3065) * _3051) + _3065;
          // [sem: expr_sat]
          _3080 = saturate((((((select((_3055.y > _3060), 1.0f, 0.0f) - _3067) * _3051) + _3067) - _3074) * frac((_3032 * 1024.0f) + -0.5f)) + _3074);
        } else {
          _3080 = 1.0f;  // [sem: expr_sat]
        }
      } else {
        _3080 = 1.0f;  // [sem: expr_sat]
      }
      _3081 = min(_2998, _3080);
      _3082 = saturate(_2711);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived_derived_sat]
      _3083 = saturate(_2712);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived_derived_sat]
      _3084 = saturate(_2713);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived_derived_sat]
      _3098 = ((half)(((half)(_3083 * 0.3395996h)) + ((half)(_3082 * 0.61328125h)))) + ((half)(_3084 * 0.04736328h));
      _3099 = ((half)(((half)(_3083 * 0.9165039h)) + ((half)(_3082 * 0.07019043h)))) + ((half)(_3084 * 0.013450623h));
      _3100 = ((half)(((half)(_3083 * 0.109558105h)) + ((half)(_3082 * 0.020614624h)))) + ((half)(_3084 * 0.8696289h));
      _3103 = (_sunDirection.y > 0.0f);
      if ((_3103) || ((!(_3103)) && (_sunDirection.y > _moonDirection.y))) {
        _3115 = _sunDirection.x;
        _3116 = _sunDirection.y;
        _3117 = _sunDirection.z;
      } else {
        _3115 = _moonDirection.x;
        _3116 = _moonDirection.y;
        _3117 = _moonDirection.z;
      }
      if ((_3103) || ((!(_3103)) && (_sunDirection.y > _moonDirection.y))) {
        if (!(_underwaterLightExtinction == 0.0f)) {
          // [sem: expr_sat]
          _3139 = saturate(((_2420 - _underwaterExtinctionStartDepth) + _atmosphereSeaBaseline) / (_underwaterExtinctionEndDepth - _underwaterExtinctionStartDepth));
        } else {
          _3139 = 0.0f;  // [sem: expr_sat]
        }
        _3195 = (exp2(((-0.0f - ((_underwaterLightExtinction * _3139) * _underwatertExtinctionScale.x)) / min(_inverseExposureBoostMax, max(1.0f, _exposure0.x))) * 1.442695f) * _precomputedAmbient7.y);
      } else {
        if (!(_underwaterLightExtinction == 0.0f)) {
          // [sem: expr_sat]
          _3171 = saturate(((_2420 - _underwaterExtinctionStartDepth) + _atmosphereSeaBaseline) / (_underwaterExtinctionEndDepth - _underwaterExtinctionStartDepth));
        } else {
          _3171 = 0.0f;  // [sem: expr_sat]
        }
        _3195 = ((exp2(((-0.0f - ((_underwaterLightExtinction * _3171) * _underwatertExtinctionScale.x)) / min(_inverseExposureBoostMax, max(1.0f, _exposure0.x))) * 1.442695f) * _precomputedAmbient7.w) * (0.5f - (dot(float3(_sunDirection.x, _sunDirection.y, _sunDirection.z), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z)) * 0.5f)));
      }
      _3198 = _2423 + _earthRadius;
      _3204 = sqrt(((_2424 * _2424) + (_2422 * _2422)) + (_3198 * _3198));
      _3209 = dot(float3((_2422 / _3204), (_3198 / _3204), (_2424 / _3204)), float3(_3115, _3116, _3117));
      _3213 = _atmosphereThickness + -16.0f;
      _3215 = min(max(((_3204 - _earthRadius) / _atmosphereThickness), 16.0f), _3213);
      _3217 = _atmosphereThickness + -32.0f;
      _3223 = max(_3215, 0.0f);
      _3224 = _earthRadius * 2.0f;
      _3230 = (-0.0f - sqrt((_3223 + _3224) * _3223)) / (_3223 + _earthRadius);
      if (_3209 > _3230) {
        _3253 = ((exp2(log2(saturate((_3209 - _3230) / (1.0f - _3230))) * 0.2f) * 0.4921875f) + 0.50390625f);
      } else {
        _3253 = ((exp2(log2(saturate((_3230 - _3209) / (_3230 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
      }
      // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
      _3258 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_3215 + -16.0f) / _3217)) * 0.5f) * 0.96875f) + 0.015625f), _3253), 0.0f);
      _3277 = _mieAerosolAbsorption + 1.0f;
      _3278 = _mieAerosolDensity * 2e-05f;
      _3280 = (_3278 * _3258.y) * _3277;
      _3286 = (((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 16) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * 2.0556001e-06f);
      _3289 = (((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 8) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * 4.9788005e-06f);
      _3292 = (_ozoneRatio * 2.1360002e-07f) + (((float)((uint)((uint)(_rayleighScatteringColor & 255)))) * 1.9607843e-07f);
      _3298 = exp2(((_3286 * _3258.x) + _3280) * -1.442695f);
      _3299 = exp2(((_3289 * _3258.x) + _3280) * -1.442695f);
      _3300 = exp2(((_3292 * _3258.x) + _3280) * -1.442695f);
      _3319 = sqrt((_2339 * _2339) + (_2341 * _2341));
      _3327 = (_cloudAltitude - (max(((_3319 * _3319) + -400000.0f), 0.0f) * 1e-06f)) - _viewPos.y;
      _3339 = (_cloudThickness * (0.5f - (((float)((int)((int)((int)(uint)((int)(_3116 > 0.0f))) - (int)((int)(uint)((int)(_3116 < 0.0f)))))) * 0.5f))) + _3327;
      if (_2340 < _3327) {
        _3342 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3115, _3116, _3117));
        _3348 = select((abs(_3342) < 1e-08f), 1e+08f, ((_3339 - dot(float3(0.0f, 1.0f, 0.0f), float3(_2339, _2340, _2341))) / _3342));
        _3354 = ((_3348 * _3115) + _2339);
        _3355 = _3339;
        _3356 = ((_3348 * _3117) + _2341);
      } else {
        _3354 = _2339;
        _3355 = _2340;
        _3356 = _2341;
      }
      _3369 = _cloudScatteringCoefficient / _distanceScale;
      _3370 = _distanceScale * -1.442695f;
      _3376 = saturate(abs(_3116) * 4.0f);  // [sem: expr_sat]
      _3378 = (_3376 * _3376) * exp2((_3370 * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_3354 * 5e-05f) + 0.5f), ((_3355 - _3327) / _cloudThickness), ((_3356 * 5e-05f) + 0.5f)), 0.0f)).x)) * _3369);
      _3385 = ((1.0f - _3378) * saturate(((_2340 - _cloudThickness) - _3327) * 0.1f)) + _3378;
      _3386 = _3385 * (((_3299 * 0.33951f) + (_3298 * 0.61312f)) + (_3300 * 0.04737f));
      _3387 = _3385 * (((_3299 * 0.91636f) + (_3298 * 0.0702f)) + (_3300 * 0.01345f));
      _3388 = _3385 * (((_3299 * 0.10958f) + (_3298 * 0.02062f)) + (_3300 * 0.8698f));
      _3407 = float(saturate(_2714));
      if ((_1000 != 0) && (!_1020)) {
        _3409 = (_1206 > 0.0f);
        _3410 = select(_3409, _1203, _2995);
        _3411 = select(_3409, _1204, _2996);
        _3412 = select(_3409, _1205, _2997);
        _3413 = select(_3409, _1206, 0.8f);
        if (_999 > 0.0f) {
          _3416 = half(_996);
          _3417 = half(_997);
          _3418 = half(_998);
          _3424 = _3413;
          _3425 = _3410;
          _3426 = _3411;
          _3427 = _3412;
          _3428 = _3416;
          _3429 = _3417;
          _3430 = _3418;
          _3431 = _999;
          _3432 = float(_3416);
          _3433 = float(_3417);
          _3434 = float(_3418);
          _3435 = dot(float3(_3410, _3411, _3412), float3(_3115, _3116, _3117));
        } else {
          _3424 = _3413;
          _3425 = _3410;
          _3426 = _3411;
          _3427 = _3412;
          _3428 = _3098;
          _3429 = _3099;
          _3430 = _3100;
          _3431 = 0.1f;
          _3432 = 1.0f;
          _3433 = 1.0f;
          _3434 = 1.0f;
          _3435 = _3407;
        }
      } else {
        _3424 = 0.8f;
        _3425 = _2995;
        _3426 = _2996;
        _3427 = _2997;
        _3428 = _3098;
        _3429 = _3099;
        _3430 = _3100;
        _3431 = 0.1f;
        _3432 = 1.0f;
        _3433 = 1.0f;
        _3434 = 1.0f;
        _3435 = _3407;
      }
      _3443 = float(half(saturate(_3435) * 0.31830987f)) * _3081;
      _3451 = 0.7f / min(max(max(max(_3432, _3433), _3434), 0.01f), 0.7f);
      _3462 = (((_3451 * _3433) + -0.04f) * _3431) + 0.04f;
      _3464 = _3115 - _203;
      _3465 = _3116 - _204;
      _3466 = _3117 - _205;
      _3468 = rsqrt(dot(float3(_3464, _3465, _3466), float3(_3464, _3465, _3466)));  // [sem: invLength]
      _3469 = _3468 * _3464;
      _3470 = _3468 * _3465;
      _3471 = _3468 * _3466;
      _3472 = -0.0f - _203;
      _3473 = -0.0f - _204;
      _3474 = -0.0f - _205;
      _3479 = saturate(max(1e-05f, dot(float3(_3472, _3473, _3474), float3(_3425, _3426, _3427))));  // [sem: expr_sat]
      _3481 = saturate(dot(float3(_3425, _3426, _3427), float3(_3469, _3470, _3471)));  // [sem: expr_sat]
      _3484 = saturate(1.0f - saturate(saturate(dot(float3(_3472, _3473, _3474), float3(_3469, _3470, _3471)))));  // [sem: expr_sat]
      _3485 = _3484 * _3484;
      _3487 = (_3485 * _3485) * _3484;
      _3490 = _3487 * saturate(_3462 * 50.0f);
      _3491 = 1.0f - _3487;
      _3499 = saturate(_3435 * _3081);  // [sem: expr_sat]
      _3500 = _3424 * _3424;
      _3501 = _3500 * _3500;
      _3502 = 1.0f - _3500;
      _3514 = (((_3481 * _3501) - _3481) * _3481) + 1.0f;
      _3518 = (_3501 / ((_3514 * _3514) * 3.1415927f)) * (0.5f / ((((_3479 * _3502) + _3500) * _3435) + (_3479 * ((_3435 * _3502) + _3500))));
      // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
      // Description: The game converts the direct beam's transmittance to working space a second time here, on a value the lines above already converted; because the matrix rows sum to one that second pass only desaturates. On uses the single conversion, so low-sun light keeps the colour of the sky it arrives through, while every other factor of the term is unchanged. Off is the exact vanilla double conversion.
      _3529 = ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_3386 * _3195) : ((((_3386 * 0.61312f) + (_3387 * 0.33951f)) + (_3388 * 0.04737f)) * _3195)) * ((max((((_3491 * ((((_3451 * _3432) + -0.04f) * _3431) + 0.04f)) + _3490) * _3518), 0.0f) * _3499) + (_3443 * float(_3428)));
      _3531 = ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_3387 * _3195) : ((((_3386 * 0.0702f) + (_3387 * 0.91636f)) + (_3388 * 0.01345f)) * _3195)) * ((max((((_3491 * _3462) + _3490) * _3518), 0.0f) * _3499) + (_3443 * float(_3429)));
      _3533 = ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_3388 * _3195) : ((((_3386 * 0.02062f) + (_3387 * 0.10958f)) + (_3388 * 0.8698f)) * _3195)) * ((max((((_3491 * ((((_3451 * _3434) + -0.04f) * _3431) + 0.04f)) + _3490) * _3518), 0.0f) * _3499) + (_3443 * float(_3430)));
      // RenoDX: <<< [Patch: DirectLightMatrixFix]
      _3538 = dot(float3(_3529, _3531, _3533), float3(0.212671f, 0.71516f, 0.072169f));
      _3539 = min((max(0.0005f, _exposure3.w) * 4096.0f), _3538);
      _3543 = max(1e-09f, _3538);
      _3544 = (_3539 * _3529) / _3543;
      _3545 = (_3539 * _3531) / _3543;
      _3546 = (_3539 * _3533) / _3543;
      if ((_104 == 33) || (_104 == 54)) {
        if ((_3103) || ((!(_3103)) && (_sunDirection.y > _moonDirection.y))) {
          _3567 = _sunDirection.x;
          _3568 = _sunDirection.y;
          _3569 = _sunDirection.z;
        } else {
          _3567 = _moonDirection.x;
          _3568 = _moonDirection.y;
          _3569 = _moonDirection.z;
        }
        _3574 = rsqrt(dot(float3(_164, _165, _166), float3(_164, _165, _166)));  // [sem: invLength]
        _3575 = _3574 * _164;
        _3576 = _3574 * _165;
        _3577 = _3574 * _166;
        _3581 = _164 - (_124 * 0.04f);
        _3582 = _165 - (_125 * 0.04f);
        _3583 = _166 - (_126 * 0.04f);
        _3587 = (_viewPos.x - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].x)) + _3581;
        _3588 = (_viewPos.y - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].y)) + _3582;
        _3589 = (_viewPos.z - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].z)) + _3583;
        _3593 = mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].z), _3589, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].y), _3588, (_3587 * (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].w);
        _3597 = mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].z), _3589, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].y), _3588, (_3587 * (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].w);
        _3608 = (((!(_3593 <= _2463)) || (!(_3593 >= _2462))) || (!(_3597 <= _2463))) || (!(_3597 >= _2462));
        _3616 = (_viewPos.x - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].x)) + _3581;
        _3617 = (_viewPos.y - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].y)) + _3582;
        _3618 = (_viewPos.z - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].z)) + _3583;
        _3622 = mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].z), _3618, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].y), _3617, (_3616 * (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].w);
        _3626 = mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].z), _3618, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].y), _3617, (_3616 * (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].w);
        _3637 = (((!(_3622 <= _2463)) || (!(_3622 >= _2462))) || (!(_3626 <= _2463))) || (!(_3626 >= _2462));
        _3639 = select((_3637 && _3608), 0.0f, 0.001f);
        _3640 = select(_3637, select(_3608, 0.0f, _3593), _3622);
        _3641 = select(_3637, select(_3608, 0.0f, _3597), _3626);
        _3642 = select(_3637, select(_3608, 0.0f, (mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].z), _3589, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].y), _3588, (_3587 * (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].w))), (mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].z), _3618, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].y), _3617, (_3616 * (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].w)));
        _3643 = select(_3637, select(_3608, -1, 1), 0);
        [branch]
        if (!(_3643 == -1)) {
          _3649 = (_3640 * __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.x) + -0.5f;
          _3650 = (_3641 * __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.y) + -0.5f;
          _3653 = (int)(floor(_3649));
          _3654 = (int)(floor(_3650));
          _3657 = (uint)((uint)(_3653)) + (uint)(1);
          _3658 = (uint)((uint)(_3654)) + (uint)(1);
          if (!(((uint)_3653 > (uint)((int)((uint)(__3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.x)))) || ((uint)_3654 > (uint)((int)((uint)(__3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.y)))))) {
            _3673 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_3653, _3654, _3643, 0)))).x);
            _3674 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_3657, _3654, _3643, 0)))).x);
            _3675 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_3653, _3658, _3643, 0)))).x);
            _3676 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_3657, _3658, _3643, 0)))).x);
          } else {
            _3673 = 0.0f;
            _3674 = 0.0f;
            _3675 = 0.0f;
            _3676 = 0.0f;
          }
          _3677 = (int)(_3643) << 2;
          _3679 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3677) + (int)(111)))];
          _3685 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3677) + (int)(112)))];
          _3691 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3677) + (int)(113)))];
          _3697 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3677) + (int)(114)))];
          _3702 = _3679.x * _3640;
          _3706 = _3679.y * _3640;
          _3710 = _3679.z * _3640;
          _3714 = _3679.w * _3640;
          _3717 = mad(_3691.w, _3673, mad(_3685.w, _3641, _3714)) + _3697.w;
          _3718 = (mad(_3691.x, _3673, mad(_3685.x, _3641, _3702)) + _3697.x) / _3717;
          _3719 = (mad(_3691.y, _3673, mad(_3685.y, _3641, _3706)) + _3697.y) / _3717;
          _3720 = (mad(_3691.z, _3673, mad(_3685.z, _3641, _3710)) + _3697.z) / _3717;
          _3723 = _3640 + (__3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.z * 4.0f);
          _3739 = mad(_3691.w, _3674, mad(_3685.w, _3641, (_3679.w * _3723))) + _3697.w;
          _3745 = _3641 - (__3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.w * 2.0f);
          _3757 = mad(_3691.w, _3675, mad(_3685.w, _3745, _3714)) + _3697.w;
          _3761 = ((mad(_3691.x, _3675, mad(_3685.x, _3745, _3702)) + _3697.x) / _3757) - _3718;
          _3762 = ((mad(_3691.y, _3675, mad(_3685.y, _3745, _3706)) + _3697.y) / _3757) - _3719;
          _3763 = ((mad(_3691.z, _3675, mad(_3685.z, _3745, _3710)) + _3697.z) / _3757) - _3720;
          _3764 = ((mad(_3691.x, _3674, mad(_3685.x, _3641, (_3679.x * _3723))) + _3697.x) / _3739) - _3718;
          _3765 = ((mad(_3691.y, _3674, mad(_3685.y, _3641, (_3679.y * _3723))) + _3697.y) / _3739) - _3719;
          _3766 = ((mad(_3691.z, _3674, mad(_3685.z, _3641, (_3679.z * _3723))) + _3697.z) / _3739) - _3720;
          _3769 = (_3763 * _3765) - (_3762 * _3766);
          _3772 = (_3761 * _3766) - (_3763 * _3764);
          _3775 = (_3762 * _3764) - (_3761 * _3765);
          _3777 = rsqrt(dot(float3(_3769, _3772, _3775), float3(_3769, _3772, _3775)));  // [sem: invLength]
          _3781 = frac(_3649);
          _3786 = (saturate(dot(float3(_3575, _3576, _3577), float3((_3769 * _3777), (_3772 * _3777), (_3775 * _3777)))) * 0.002f) + _3642;
          _3799 = saturate(exp2((_3673 - _3786) * 1.442695e+06f));  // [sem: expr_sat]
          _3801 = saturate(exp2((_3675 - _3786) * 1.442695e+06f));  // [sem: expr_sat]
          _3807 = ((saturate(exp2((_3674 - _3786) * 1.442695e+06f)) - _3799) * _3781) + _3799;
          // [sem: expr_sat]
          _3814 = saturate((((_3801 - _3807) + ((saturate(exp2((_3676 - _3786) * 1.442695e+06f)) - _3801) * _3781)) * frac(_3650)) + _3807);
          _3815 = _3673;
          _3816 = _3674;
          _3817 = _3675;
          _3818 = _3676;
        } else {
          _3814 = 1.0f;  // [sem: expr_sat]
          _3815 = 0.0f;
          _3816 = 0.0f;
          _3817 = 0.0f;
          _3818 = 0.0f;
        }
        _3822 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].z), _3583, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].y), _3582, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].x) * _3581))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].w);
        _3826 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].z), _3583, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].y), _3582, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].x) * _3581))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].w);
        _3830 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].z), _3583, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].y), _3582, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].x) * _3581))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].w);
        if (!(((!(_3822 <= _2746)) || (!(_3822 >= _2745))) || (!(_3826 <= _2746)))) {
          _3841 = (_3830 >= -1.0f) && ((_3826 >= _2745) && (_3830 <= 1.0f));
          _3849 = select(_3841, 1e-05f, _3639);
          _3850 = select(_3841, _3822, _3640);
          _3851 = select(_3841, _3826, _3641);
          _3852 = select(_3841, _3830, _3642);
          _3853 = select(_3841, 1, _3643);
          _3854 = ((int)(uint)(_3841));
        } else {
          _3849 = _3639;
          _3850 = _3640;
          _3851 = _3641;
          _3852 = _3642;
          _3853 = _3643;
          _3854 = 0;
        }
        _3858 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].z), _3583, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].y), _3582, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].x) * _3581))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].w);
        _3862 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].z), _3583, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].y), _3582, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].x) * _3581))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].w);
        _3866 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].z), _3583, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].y), _3582, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].x) * _3581))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].w);
        if (!(((!(_3858 <= _2746)) || (!(_3858 >= _2745))) || (!(_3862 <= _2746)))) {
          _3877 = (_3866 >= -1.0f) && ((_3862 >= _2745) && (_3866 <= 1.0f));
          _3885 = select(_3877, 1e-05f, _3849);
          _3886 = select(_3877, _3858, _3850);
          _3887 = select(_3877, _3862, _3851);
          _3888 = select(_3877, _3866, _3852);
          _3889 = select(_3877, 0, _3853);
          _3890 = select(_3877, 1, _3854);
        } else {
          _3885 = _3849;
          _3886 = _3850;
          _3887 = _3851;
          _3888 = _3852;
          _3889 = _3853;
          _3890 = _3854;
        }
        [branch]
        if (!(_3890 == 0)) {
          _3900 = (int)(floor((_3886 * __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.x) + -0.5f));
          _3901 = (int)(floor((_3887 * __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.y) + -0.5f));
          _3904 = (uint)((uint)(_3900)) + (uint)(1);
          _3905 = (uint)((uint)(_3901)) + (uint)(1);
          if (!(((uint)_3900 > (uint)((int)((uint)(__3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.x)))) || ((uint)_3901 > (uint)((int)((uint)(__3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.y)))))) {
            _3920 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3900, _3901, _3889, 0)))).x);
            _3921 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3904, _3901, _3889, 0)))).x);
            _3922 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3900, _3905, _3889, 0)))).x);
            _3923 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3904, _3905, _3889, 0)))).x);
          } else {
            _3920 = _3815;
            _3921 = _3816;
            _3922 = _3817;
            _3923 = _3818;
          }
          if ((_3103) || ((!(_3103)) && (_sunDirection.y > _moonDirection.y))) {
            _3935 = _sunDirection.x;
            _3936 = _sunDirection.y;
            _3937 = _sunDirection.z;
          } else {
            _3935 = _moonDirection.x;
            _3936 = _moonDirection.y;
            _3937 = _moonDirection.z;
          }
          _3943 = (_3885 - (saturate(-0.0f - dot(float3(_3935, _3936, _3937), float3(_3575, _3576, _3577))) * 0.0001f)) + _3888;
          _3956 = min(((float)((bool)(_3920 > _3943))), min(min(((float)((bool)(_3921 > _3943))), ((float)((bool)(_3922 > _3943)))), ((float)((bool)(_3923 > _3943)))));
        } else {
          _3956 = _3814;
        }
        _3957 = _3003 + _3581;
        _3958 = _3004 + _3582;
        _3959 = _3005 + _3583;
        _3963 = mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].z), _3959, mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].y), _3958, (_3957 * (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].w);
        _3967 = mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].z), _3959, mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].y), _3958, (_3957 * (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].w);
        _3971 = mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].z), _3959, mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].y), _3958, (_3957 * (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].w);
        if (saturate(_3963) == _3963) {
          if ((_3971 >= 0.0001f) && ((_3971 <= 1.0f) && (saturate(_3967) == _3967))) {
            _3986 = frac((_3963 * 1024.0f) + -0.5f);
            // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
            _3990 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_3963, _3967));
            _3995 = _3971 + -0.005f;
            _4000 = select((_3990.w > _3995), 1.0f, 0.0f);
            _4002 = select((_3990.x > _3995), 1.0f, 0.0f);
            _4009 = ((select((_3990.z > _3995), 1.0f, 0.0f) - _4000) * _3986) + _4000;
            // [sem: expr_sat]
            _4015 = saturate((((((select((_3990.y > _3995), 1.0f, 0.0f) - _4002) * _3986) + _4002) - _4009) * frac((_3967 * 1024.0f) + -0.5f)) + _4009);
          } else {
            _4015 = 1.0f;  // [sem: expr_sat]
          }
        } else {
          _4015 = 1.0f;  // [sem: expr_sat]
        }
        // [sem: _3__36__0__0__g_baseColor_load]
        _4021 = __3__36__0__0__g_baseColor.Load(int3(((int)((int)((uint)((uint)(_72)) << 1)) | (int)(_frameNumber.x & 1)), ((int)((int)((uint)((uint)(_73)) << 1)) | (int)(((uint)((uint)(_frameNumber.x)) >> 1) & 1)), 0));
        _4027 = ((float)((uint)((uint)(((uint)((uint)(_4021.x)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
        _4030 = ((float)((uint)((uint)(_4021.x & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
        _4034 = ((float)((uint)((uint)(((uint)((uint)(_4021.y)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
        _4035 = _4027 * _4027;
        _4036 = _4030 * _4030;
        _4037 = _4034 * _4034;
        if ((_3103) || ((!(_3103)) && (_sunDirection.y > _moonDirection.y))) {
          if (!(_underwaterLightExtinction == 0.0f)) {
            // [sem: expr_sat]
            _4073 = saturate(((_atmosphereSeaBaseline - _viewPos.y) - _underwaterExtinctionStartDepth) / (_underwaterExtinctionEndDepth - _underwaterExtinctionStartDepth));
          } else {
            _4073 = 0.0f;  // [sem: expr_sat]
          }
          _4128 = (exp2(((-0.0f - ((_underwaterLightExtinction * _4073) * _underwatertExtinctionScale.x)) / min(_inverseExposureBoostMax, max(1.0f, _exposure0.x))) * 1.442695f) * _precomputedAmbient7.y);
        } else {
          if (!(_underwaterLightExtinction == 0.0f)) {
            // [sem: expr_sat]
            _4104 = saturate(((_atmosphereSeaBaseline - _viewPos.y) - _underwaterExtinctionStartDepth) / (_underwaterExtinctionEndDepth - _underwaterExtinctionStartDepth));
          } else {
            _4104 = 0.0f;  // [sem: expr_sat]
          }
          _4128 = ((exp2(((-0.0f - ((_underwaterLightExtinction * _4104) * _underwatertExtinctionScale.x)) / min(_inverseExposureBoostMax, max(1.0f, _exposure0.x))) * 1.442695f) * _precomputedAmbient7.w) * (0.5f - (dot(float3(_sunDirection.x, _sunDirection.y, _sunDirection.z), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z)) * 0.5f)));
        }
        _4129 = _viewPos.x + _164;
        _4131 = (_earthRadius + _viewPos.y) + _165;
        _4132 = _viewPos.z + _166;
        _4138 = sqrt(((_4132 * _4132) + (_4129 * _4129)) + (_4131 * _4131));
        _4143 = dot(float3((_4129 / _4138), (_4131 / _4138), (_4132 / _4138)), float3(_3567, _3568, _3569));
        _4146 = min(max(((_4138 - _earthRadius) / _atmosphereThickness), 16.0f), _3213);
        _4153 = max(_4146, 0.0f);
        _4159 = (-0.0f - sqrt((_4153 + _3224) * _4153)) / (_4153 + _earthRadius);
        if (_4143 > _4159) {
          _4182 = ((exp2(log2(saturate((_4143 - _4159) / (1.0f - _4159))) * 0.2f) * 0.4921875f) + 0.50390625f);
        } else {
          _4182 = ((exp2(log2(saturate((_4159 - _4143) / (_4159 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
        }
        // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
        _4185 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_4146 + -16.0f) / _3217)) * 0.5f) * 0.96875f) + 0.015625f), _4182), 0.0f);
        _4189 = (_3278 * _3277) * _4185.y;
        _4199 = exp2((_4189 + (_4185.x * _3286)) * -1.442695f);
        _4200 = exp2((_4189 + (_4185.x * _3289)) * -1.442695f);
        _4201 = exp2((_4189 + (_4185.x * _3292)) * -1.442695f);
        _4220 = sqrt((_166 * _166) + (_164 * _164));
        _4226 = (_cloudAltitude - (max(((_4220 * _4220) + -400000.0f), 0.0f) * 1e-06f)) - _viewPos.y;
        _4236 = _4226 + ((0.5f - (((float)((int)((int)((int)(uint)((int)(_3568 > 0.0f))) - (int)((int)(uint)((int)(_3568 < 0.0f)))))) * 0.5f)) * _cloudThickness);
        if (_165 < _4226) {
          _4239 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3567, _3568, _3569));
          _4245 = select((abs(_4239) < 1e-08f), 1e+08f, ((_4236 - dot(float3(0.0f, 1.0f, 0.0f), float3(_164, _165, _166))) / _4239));
          _4251 = ((_4245 * _3567) + _164);
          _4252 = _4236;
          _4253 = ((_4245 * _3569) + _166);
        } else {
          _4251 = _164;
          _4252 = _165;
          _4253 = _166;
        }
        _4267 = saturate(abs(_3568) * 4.0f);  // [sem: expr_sat]
        _4269 = (_4267 * _4267) * exp2((_3370 * _3369) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_4251 * 5e-05f) + 0.5f), ((_4252 - _4226) / _cloudThickness), ((_4253 * 5e-05f) + 0.5f)), 0.0f)).x));
        _4276 = ((1.0f - _4269) * saturate(((_165 - _cloudThickness) - _4226) * 0.1f)) + _4269;
        _4277 = _4276 * (((_4200 * 0.33951f) + (_4199 * 0.61312f)) + (_4201 * 0.04737f));
        _4278 = _4276 * (((_4200 * 0.91636f) + (_4199 * 0.0702f)) + (_4201 * 0.01345f));
        _4279 = _4276 * (((_4200 * 0.10958f) + (_4199 * 0.02062f)) + (_4201 * 0.8698f));
        _4295 = ((max(0.0f, (0.3f - dot(float3(_124, _125, _126), float3(_3567, _3568, _3569)))) * 0.15734209f) * saturate(min(_3956, _4015))) * _4128;
        // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
        // Description: The game converts this direct beam's transmittance to working space a second time here, on a value the lines above already converted; because the matrix rows sum to one that second pass only desaturates. On uses the single conversion, so low-sun light keeps the colour of the sky it arrives through, while every other factor of the term is unchanged. Off is the exact vanilla double conversion. The neighbouring conversion in the same product is applied to a separately derived vector and stays vanilla in both states.
        _4306 = (((_4295 * (((_4035 * 0.61312f) + (_4036 * 0.33951f)) + (_4037 * 0.04737f))) * ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? _4277 : (((_4277 * 0.61312f) + (_4278 * 0.33951f)) + (_4279 * 0.04737f)))) + _3544);
        _4307 = (((_4295 * (((_4035 * 0.0702f) + (_4036 * 0.91636f)) + (_4037 * 0.01345f))) * ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? _4278 : (((_4277 * 0.0702f) + (_4278 * 0.91636f)) + (_4279 * 0.01345f)))) + _3545);
        _4308 = (((_4295 * (((_4035 * 0.02062f) + (_4036 * 0.10958f)) + (_4037 * 0.8698f))) * ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? _4279 : (((_4277 * 0.02062f) + (_4278 * 0.10958f)) + (_4279 * 0.8698f)))) + _3546);
        // RenoDX: <<< [Patch: DirectLightMatrixFix]
      } else {
        _4306 = _3544;
        _4307 = _3545;
        _4308 = _3546;
      }
      _4309 = (_renderParams2.z * _2412) * _4306;
      _4310 = (_renderParams2.z * _2413) * _4307;
      _4311 = (_renderParams2.z * _2414) * _4308;
      _4315 = _4309 + _2323;
      _4316 = _4310 + _2324;
      _4317 = _4311 + _2325;
      _4328 = _2333;
      _4329 = (((max(_2323, _4309) - _4315) * _2335) + _4315);
      _4330 = (((max(_2324, _4310) - _4316) * _2335) + _4316);
      _4331 = (((max(_2325, _4311) - _4317) * _2335) + _4317);
    } else {
      _4328 = 1000.0f;
      _4329 = _2323;
      _4330 = _2324;
      _4331 = _2325;
    }
    if (!_1007) {
      __3__38__0__1__g_raytracingHitResultUAV[int2(_72, _73)] = float4(_197, _198, _199, select((_4328 <= 0.0f), 1000.0f, _4328));
    }
    if ((_4328 > 128.0f) && (dot(float3(_4329, _4330, _4331), float3(0.212671f, 0.71516f, 0.072169f)) == 0.0f)) {
      _4342 = 1;
      while(true) {
        _4344 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4342) + (int)(20)))];
        _4372 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4342) + (int)(36)))];
        // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
        // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
        float3 _rndx_surfel_jitter_4268 = RenoDXSurfelVoxelJitter(float3(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x + _2339) * _4344.w) + _4372.x, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y + _2340) * _4344.w) + _4372.y, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z + _2341) * _4344.w) + _4372.z), float2(_74, _75), _177, _frameNumber.x);
        _4382 = (int)(floor(_rndx_surfel_jitter_4268.x));
        _4383 = (int)(floor(_rndx_surfel_jitter_4268.y));
        _4384 = (int)(floor(_rndx_surfel_jitter_4268.z));
        // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
        if (!(((((int)_4382 >= (int)((int)(_4344.x + -63.0f))) && ((int)_4382 < (int)((int)(_4344.x + 63.0f)))) && (((int)_4383 >= (int)((int)(_4344.y + -31.0f))) && ((int)_4383 < (int)((int)(_4344.y + 31.0f))))) && (((int)_4384 >= (int)((int)(_4344.z + -63.0f))) && ((int)_4384 < (int)((int)(_4344.z + 63.0f)))))) {
          _4397 = (int)(_4342) + (int)(1);
          if ((uint)_4397 < (uint)8) {
            _4342 = _4397;
            continue;
          } else {
            _4400 = -10000;
          }
        } else {
          _4400 = _4342;
        }
        if (!((uint)_4400 > (uint)3)) {
          _4420 = 1.0f / ((float)((uint)((uint)(1) << (_4400 & 31))));
          _4424 = frac(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.z * _2341) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z) * _4420);
          // [sem: expr_sat]
          _4441 = saturate(1.0f - ((__3__36__0__1__g_skyVisibilityVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3((((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.x * _2339) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x) * _4420), (((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.y * _2340) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y) * _4420), (((((float)((uint)((uint)((uint)(_4400)) * (uint)(66)))) + 1.0f) + ((select((_4424 < 0.0f), 1.0f, 0.0f) + _4424) * 64.0f)) * 0.003787879f)), 0.0f)).x));
        } else {
          _4441 = 1.0f;  // [sem: expr_sat]
        }
        _4444 = _renderParams.w * _4441;
        _4445 = (_999 == 0.0f);
        // [sem: _3__36__0__0__g_environmentColor_sampleLod]
        _4453 = __3__36__0__0__g_environmentColor.SampleLevel(__3__40__0__0__g_samplerTrilinear, float3(select(_4445, (-0.0f - _203), _1203), select(_4445, _204, _1204), select(_4445, (-0.0f - _205), _1205)), 4.0f);
        _4467 = ((_4444 * select(_4445, 0.03125f, _996)) * _4453.x);
        _4468 = ((_4444 * select(_4445, 0.03125f, _997)) * _4453.y);
        _4469 = ((_4444 * select(_4445, 0.03125f, _998)) * _4453.z);
        break;
      }
    } else {
      _4467 = _4329;
      _4468 = _4330;
      _4469 = _4331;
    }
    _4476 = saturate(1.0f - saturate(_2326));  // [sem: expr_sat]
    _4480 = (_4476 - (_renderParams2.w * _4476)) + _renderParams2.w;
    // [sem: _3__36__0__0__g_environmentColor_sampleLod]
    _4484 = __3__36__0__0__g_environmentColor.SampleLevel(__3__40__0__0__g_samplerTrilinear, float3(_203, _204, _205), 4.0f);
    _4490 = _renderParams.w * _4480;
    _4491 = _4490 * _4484.x;
    _4492 = _4490 * _4484.y;
    _4493 = _4490 * _4484.z;
    _4498 = dot(float3(_4491, _4492, _4493), float3(0.212671f, 0.71516f, 0.072169f));
    _4499 = min((max(0.01f, _exposure3.w) * 2048.0f), _4498);
    _4503 = max(1e-09f, _4498);
    _4513 = ((__3__36__0__0__g_raytracingDiffuseRayInversePDF.Load(int3(_72, _73, 0))).x) * 2.0f;
    _4514 = _4513 * (((_4499 * _4491) / _4503) + (_renderParams2.y * _4467));
    _4515 = _4513 * (((_4499 * _4492) / _4503) + (_renderParams2.y * _4468));
    _4516 = _4513 * (((_4499 * _4493) / _4503) + (_renderParams2.y * _4469));
    if (!(_renderParams.y == 0.0f)) {
      _4521 = saturate(dot(float3(_124, _125, _126), float3(_203, _204, _205)));  // [sem: expr_sat]
      _4526 = (_4521 * _4514);
      _4527 = (_4521 * _4515);
      _4528 = (_4521 * _4516);
    } else {
      _4526 = _4514;
      _4527 = _4515;
      _4528 = _4516;
    }
    if ((((_100 & 126) == 96) || (_104 == 98)) && (_169 < 1000.0f)) {
      _4538 = (float)((uint)((uint)(_frameNumber.x)));
      _4549 = (frac(((_4538 * 92.0f) + _74) * 0.0078125f) * 128.0f) + -64.34062f;
      _4550 = (frac(((_4538 * 71.0f) + _75) * 0.0078125f) * 128.0f) + -72.46562f;
      _4555 = frac(dot(float3((_4549 * _4549), (_4550 * _4550), (_4550 * _4549)), float3(20.390625f, 60.703125f, 2.4281209f)));
      _4562 = (float)((uint)((uint)(((int)((uint)((uint)(_frameNumber.x)) * (uint)(91))) & 15)));
      _4573 = (int)min((uint)(15), (uint)(((int)((uint)(frac(frac(dot(float2(((_4562 * 32.665f) + _74), ((_4562 * 11.815f) + _75)), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 16.0f)))));
      _4586 = 0.27749997f / ((((float)((uint)((uint)(reversebits(_4573) ^ ((int)((uint)(_4555 * 2.8747837e+08f))))))) * 3.958121e-10f) + 0.14999998f);
      _4587 = frac((((float)((uint)((uint)(_4573)))) * 0.0625f) + (((float)((uint)((uint)(((int)((uint)(_4555 * 5.1540816e+07f))) & 65535)))) * 1.5258789e-05f)) * 6.2831855f;
      _4590 = saturate((_4586 * _4586) * -0.58823526f);  // [sem: expr_sat]
      _4593 = sqrt(1.0f - (_4590 * _4590));
      _4596 = cos(_4587) * _4593;
      _4597 = sin(_4587) * _4593;
      _4599 = -0.0f - _125;
      _4602 = select((_126 <= -0.0f), 1.0f, -1.0f);
      _4604 = 1.0f / (_4602 - _126);
      _4605 = -0.0f - _4604;
      _4607 = (_124 * _4605) * _125;
      _4608 = _4602 * _124;
      _4617 = mad(_4590, (-0.0f - _124), mad(_4597, _4607, ((((_4608 * _124) * _4605) + 1.0f) * _4596)));
      _4621 = mad(_4590, _4599, mad(_4597, (((_125 * _4599) * _4604) + _4602), ((_4596 * _4602) * _4607)));
      _4624 = mad(_4590, (-0.0f - _126), mad(_4597, _125, (_4608 * _4596)));
      _4629 = ((frac(frac(dot(float2(_74, _75), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 0.1f) + 0.01f) * __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x;
      _4631 = 0;
      while(true) {
        _4633 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4631) + (int)(20)))];
        _4661 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4631) + (int)(36)))];
        // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
        // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
        float3 _rndx_surfel_jitter_4557 = RenoDXSurfelVoxelJitter(float3(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x + _164) * _4633.w) + _4661.x, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y + _165) * _4633.w) + _4661.y, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z + _166) * _4633.w) + _4661.z), float2(_74, _75), _177, _frameNumber.x);
        _4671 = (int)(floor(_rndx_surfel_jitter_4557.x));
        _4672 = (int)(floor(_rndx_surfel_jitter_4557.y));
        _4673 = (int)(floor(_rndx_surfel_jitter_4557.z));
        // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
        if (!(((((int)_4671 >= (int)((int)(_4633.x + -63.0f))) && ((int)_4671 < (int)((int)(_4633.x + 63.0f)))) && (((int)_4672 >= (int)((int)(_4633.y + -31.0f))) && ((int)_4672 < (int)((int)(_4633.y + 31.0f))))) && (((int)_4673 >= (int)((int)(_4633.z + -63.0f))) && ((int)_4673 < (int)((int)(_4633.z + 63.0f)))))) {
          _4686 = (int)(_4631) + (int)(1);
          if ((uint)_4686 < (uint)8) {
            _4631 = _4686;
            continue;
          } else {
            _4689 = -10000;
          }
        } else {
          _4689 = _4631;
        }
        if (!((_4689 == -10000) || ((int)_4689 > (int)4))) {
          _4702 = 0;
          _4703 = 1.0f;
          _4704 = 0.0f;
          _4705 = 0.0f;
          _4706 = 0.0f;
          _4707 = 0.05f;
          _4708 = ((_4629 * _4624) + _166);
          _4709 = ((_4629 * _4621) + _165);
          _4710 = ((_4629 * _4617) + _164);
          while(true) {
            _4712 = 0;
            while(true) {
              _4714 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4712) + (int)(20)))];
              _4733 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4712) + (int)(36)))];
              _4737 = ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x + _4710) * _4714.w) + _4733.x;
              _4738 = ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y + _4709) * _4714.w) + _4733.y;
              _4739 = ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z + _4708) * _4714.w) + _4733.z;
              if (!((_4739 >= (_4714.z + -63.0f)) && ((_4737 >= (_4714.x + -63.0f)) && (_4738 >= (_4714.y + -31.0f)))) || (((_4739 >= (_4714.z + -63.0f)) && ((_4737 >= (_4714.x + -63.0f)) && (_4738 >= (_4714.y + -31.0f)))) && (!((_4739 < (_4714.z + 63.0f)) && ((_4737 < (_4714.x + 63.0f)) && (_4738 < (_4714.y + 31.0f))))))) {
                _4755 = (int)(_4712) + (int)(1);
                if ((int)_4755 < (int)8) {
                  _4712 = _4755;
                  continue;
                } else {
                  _5325 = _4706;
                  _5326 = _4705;
                  _5327 = _4704;
                  _5328 = 0.0f;
                }
              } else {
                if ((uint)_4712 > (uint)3) {
                  _5320 = _4706;
                  _5321 = _4705;
                  _5322 = _4704;
                  _5323 = 0.0f;
                  _5325 = _5320;
                  _5326 = _5321;
                  _5327 = _5322;
                  _5328 = _5323;
                } else {
                  _4760 = max(0.05f, (__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x * 0.05f));
                  _4762 = 0;
                  while(true) {
                    _4764 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4762) + (int)(20)))];
                    _4792 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4762) + (int)(36)))];
                    // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
                    // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
                    float3 _rndx_surfel_jitter_4688 = RenoDXSurfelVoxelJitter(float3(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x + _4710) * _4764.w) + _4792.x, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y + _4709) * _4764.w) + _4792.y, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z + _4708) * _4764.w) + _4792.z), float2(_74, _75), _177, _frameNumber.x);
                    _4802 = (int)(floor(_rndx_surfel_jitter_4688.x));
                    _4803 = (int)(floor(_rndx_surfel_jitter_4688.y));
                    _4804 = (int)(floor(_rndx_surfel_jitter_4688.z));
                    // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
                    if (((((int)_4802 >= (int)((int)(_4764.x + -63.0f))) && ((int)_4802 < (int)((int)(_4764.x + 63.0f)))) && (((int)_4803 >= (int)((int)(_4764.y + -31.0f))) && ((int)_4803 < (int)((int)(_4764.y + 31.0f))))) && (((int)_4804 >= (int)((int)(_4764.z + -63.0f))) && ((int)_4804 < (int)((int)(_4764.z + 63.0f))))) {
                      _4825 = (_4802 & 127);
                      _4826 = (_4803 & 63);
                      _4827 = (_4804 & 127);
                      _4828 = _4762;
                    } else {
                      _4817 = (int)(_4762) + (int)(1);
                      if ((uint)_4817 < (uint)8) {
                        _4762 = _4817;
                        continue;
                      } else {
                        _4825 = -10000;
                        _4826 = -10000;
                        _4827 = -10000;
                        _4828 = -10000;
                      }
                    }
                    if (!((uint)_4828 > (uint)5)) {
                      _4842 = (((uint)(__3__36__0__0__g_surfelIndicesVoxelsTextures.Load(int4(_4825, _4826, ((int)((uint)((uint)((int)((int)((uint)((uint)(_4828)) * (uint)(130))) | (int)(1))) + (uint)((uint)(_4827)))), 0)))).x) & 4194303;
                      _4846 = (_4842 != 0) && ((uint)((int)(_4842) + (int)(4)) < (uint)3145729);
                      _4847 = select(_4846, _4825, -10000);
                      _4848 = select(_4846, _4826, -10000);
                      _4849 = select(_4846, _4827, -10000);
                      _4850 = select(_4846, _4828, -10000);
                      _4852 = (((float)((int)((int)((uint)(1) << (_4828 & 31))))) * 0.5f) * __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x;
                      _4857 = 0;
                      while(true) {
                        _4859 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4857) + (int)(20)))];
                        _4887 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4857) + (int)(36)))];
                        // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
                        // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
                        float3 _rndx_surfel_jitter_4783 = RenoDXSurfelVoxelJitter(float3((((_4710 - _4852) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x) * _4859.w) + _4887.x, (((_4709 - _4852) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y) * _4859.w) + _4887.y, (((_4708 - _4852) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z) * _4859.w) + _4887.z), float2(_74, _75), _177, _frameNumber.x);
                        _4897 = (int)(floor(_rndx_surfel_jitter_4783.x));
                        _4898 = (int)(floor(_rndx_surfel_jitter_4783.y));
                        _4899 = (int)(floor(_rndx_surfel_jitter_4783.z));
                        // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
                        if (((((int)_4897 >= (int)((int)(_4859.x + -63.0f))) && ((int)_4897 < (int)((int)(_4859.x + 63.0f)))) && (((int)_4898 >= (int)((int)(_4859.y + -31.0f))) && ((int)_4898 < (int)((int)(_4859.y + 31.0f))))) && (((int)_4899 >= (int)((int)(_4859.z + -63.0f))) && ((int)_4899 < (int)((int)(_4859.z + 63.0f))))) {
                          _4920 = (_4897 & 127);
                          _4921 = (_4898 & 63);
                          _4922 = (_4899 & 127);
                          _4923 = _4857;
                        } else {
                          _4912 = (int)(_4857) + (int)(1);
                          if ((uint)_4912 < (uint)8) {
                            _4857 = _4912;
                            continue;
                          } else {
                            _4920 = -10000;
                            _4921 = -10000;
                            _4922 = -10000;
                            _4923 = -10000;
                          }
                        }
                        if (!((uint)_4923 > (uint)5)) {
                          if (_4842 == 0) {
                            _4929 = 0;
                            _4930 = _4850;
                            _4931 = _4849;
                            _4932 = _4848;
                            _4933 = _4847;
                            while(true) {
                              _4942 = 0;
                              _4943 = _4930;
                              _4944 = _4931;
                              _4945 = _4932;
                              _4946 = _4933;
                              while(true) {
                                _4953 = 0;
                                while(true) {
                                  _4954 = (int)(_4953) + (int)(_4920);
                                  _4955 = (int)(_4942) + (int)(_4921);
                                  _4956 = (int)(_4929) + (int)(_4922);
                                  bool __branch_chain_4952;
                                  if (((uint)_4955 > (uint)63) || ((uint)((int)(_4954) | (int)(_4956)) > (uint)127)) {
                                    _4974 = 0;
                                    __branch_chain_4952 = true;
                                  } else {
                                    _4968 = (((uint)(__3__36__0__0__g_surfelIndicesVoxelsTextures.Load(int4(_4954, _4955, ((int)((uint)((uint)(_4956)) + (uint)((uint)((int)((int)((uint)((uint)(_4923)) * (uint)(130))) | (int)(1))))), 0)))).x) & 4194303;
                                    if (!((_4968 != 0) && ((uint)((int)(_4968) + (int)(4)) < (uint)3145729))) {
                                      _4974 = _4968;
                                      __branch_chain_4952 = true;
                                    } else {
                                      _4980 = _4954;
                                      _4981 = _4955;
                                      _4982 = _4956;
                                      _4983 = _4923;
                                      _4984 = _4968;
                                      __branch_chain_4952 = false;
                                    }
                                  }
                                  if (__branch_chain_4952) {
                                    _4975 = (int)(_4953) + (int)(1);
                                    if (((int)_4975 < (int)2) && (_4974 == 0)) {
                                      _4953 = _4975;
                                      continue;
                                    } else {
                                      _4980 = _4946;
                                      _4981 = _4945;
                                      _4982 = _4944;
                                      _4983 = _4943;
                                      _4984 = _4974;
                                    }
                                  }
                                  _4985 = (int)(_4942) + (int)(1);
                                  if (((int)_4985 < (int)2) && (_4984 == 0)) {
                                    _4942 = _4985;
                                    _4943 = _4983;
                                    _4944 = _4982;
                                    _4945 = _4981;
                                    _4946 = _4980;
                                    __loop_jump_target = 4941;
                                    break;
                                  }
                                  while(true) {
                                    _4948 = (int)(_4929) + (int)(1);
                                    if (((int)_4948 < (int)2) && (_4984 == 0)) {
                                      _4929 = _4948;
                                      _4930 = _4983;
                                      _4931 = _4982;
                                      _4932 = _4981;
                                      _4933 = _4980;
                                      __loop_jump_target = 4928;
                                      break;
                                    }
                                    while(true) {
                                      _4936 = _4983;
                                      _4937 = _4982;
                                      _4938 = _4981;
                                      _4939 = _4980;
                                      break;
                                    }
                                    break;
                                  }
                                  if (__loop_jump_target != -1) {
                                    break;
                                  }
                                  break;
                                }
                                if (__loop_jump_target == 4941) {
                                  __loop_jump_target = -1;
                                  continue;
                                }
                                if (__loop_jump_target != -1) {
                                  break;
                                }
                                break;
                              }
                              if (__loop_jump_target == 4928) {
                                __loop_jump_target = -1;
                                continue;
                              }
                              if (__loop_jump_target != -1) {
                                break;
                              }
                              break;
                            }
                          } else {
                            _4936 = _4850;
                            _4937 = _4849;
                            _4938 = _4848;
                            _4939 = _4847;
                          }
                          if ((uint)_4936 < (uint)6) {
                            _4990 = (uint)((uint)(_4936)) * (uint)(130);
                            _4996 = (((uint)(__3__36__0__0__g_surfelIndicesVoxelsTextures.Load(int4(_4939, _4938, ((int)((uint)((uint)((int)(_4990) | (int)(1))) + (uint)((uint)(_4937)))), 0)))).x) & 4194303;
                            if ((_4996 != 0) && ((uint)((int)(_4996) + (int)(4)) < (uint)3145729)) {
                              _5003 = (uint)(1) << (_4936 & 31);
                              _5005 = ((float)((int)(_5003))) * __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x;
                              _5007 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_4936)) + (uint)(20)))];
                              _5043 = 0.0f;
                              _5044 = 0.0f;
                              _5045 = 0.0f;
                              _5046 = 0.0f;
                              _5047 = 0;
                              while(true) {
                                _5049 = (int)((int)(_4996) + (int)(-1)) + (int)(_5047);
                                _5052 = __3__37__0__0__g_surfelDataBuffer[_5049]._baseColor;
                                _5054 = __3__37__0__0__g_surfelDataBuffer[_5049]._normal;
                                _5057 = __3__37__0__0__g_surfelDataBuffer[_5049]._radius;
                                if (!(_5052 == 0)) {
                                  _5060 = __3__37__0__0__g_surfelDataBuffer[_5049]._radiance.z;
                                  _5061 = __3__37__0__0__g_surfelDataBuffer[_5049]._radiance.y;
                                  _5062 = __3__37__0__0__g_surfelDataBuffer[_5049]._radiance.x;
                                  _5068 = (float)((uint)((uint)(_5052 & 255)));
                                  _5069 = (float)((uint)((uint)(((uint)((uint)(_5052)) >> 8) & 255)));
                                  _5070 = (float)((uint)((uint)(((uint)((uint)(_5052)) >> 16) & 255)));
                                  _5095 = select(((_5068 * 0.003921569f) < 0.04045f), (_5068 * 0.000303527f), exp2(log2((_5068 * 0.003717127f) + 0.052132703f) * 2.4f));
                                  _5096 = select(((_5069 * 0.003921569f) < 0.04045f), (_5069 * 0.000303527f), exp2(log2((_5069 * 0.003717127f) + 0.052132703f) * 2.4f));
                                  _5097 = select(((_5070 * 0.003921569f) < 0.04045f), (_5070 * 0.000303527f), exp2(log2((_5070 * 0.003717127f) + 0.052132703f) * 2.4f));
                                  _5109 = (((float)((uint)((uint)(_5054 & 255)))) * 0.007874016f) + -1.0f;
                                  _5110 = (((float)((uint)((uint)(((uint)((uint)(_5054)) >> 8) & 255)))) * 0.007874016f) + -1.0f;
                                  _5111 = (((float)((uint)((uint)(((uint)((uint)(_5054)) >> 16) & 255)))) * 0.007874016f) + -1.0f;
                                  _5113 = rsqrt(dot(float3(_5109, _5110, _5111), float3(_5109, _5110, _5111)));  // [sem: invLength]
                                  _5115 = ((_5054 & 16777215) == 0);
                                  _5119 = (_5005 * 0.0019607844f) * ((float)((uint16_t)((int16_t)(_5057 & 255))));
                                  _5135 = (((((float)((uint)((uint)((uint)((uint)(_5052)) >> 24)))) * 0.003937008f) + -0.5f) * _5005) + ((((_5007.x + -63.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_4939)) + (uint)(64)) - (uint)((uint)((int)(_5007.x))))) & 127)))) * _5005) - _viewPos.x);
                                  _5136 = (((((float)((uint)((uint)((uint)((uint)(_5054)) >> 24)))) * 0.003937008f) + -0.5f) * _5005) + ((((_5007.y + -31.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_4938)) + (uint)(32)) - (uint)((uint)((int)(_5007.y))))) & 63)))) * _5005) - _viewPos.y);
                                  _5137 = (((((float)((uint16_t)((int16_t)((uint16_t)(_5057) >> 8)))) * 0.003937008f) + -0.5f) * _5005) + ((((_5007.z + -63.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_4937)) + (uint)(64)) - (uint)((uint)((int)(_5007.z))))) & 127)))) * _5005) - _viewPos.z);
                                  if (!((((_5062 < 0.0h) || ((_5095 > 1.1f) || (_5095 < 0.0f))) || ((_5061 < 0.0h) || ((_5096 > 1.1f) || (_5096 < 0.0f)))) || ((_5060 < 0.0h) || ((_5097 > 1.1f) || (_5097 < 0.0f))))) {
                                    _5159 = -0.0f - _4624;
                                    _5162 = -0.0f - _4621;
                                    _5165 = -0.0f - _4617;
                                    _5174 = -0.0f - min(0.0f, (-0.0f - float(_5062)));
                                    _5175 = -0.0f - min(0.0f, (-0.0f - float(_5061)));
                                    _5176 = -0.0f - min(0.0f, (-0.0f - float(_5060)));
                                    _5194 = _5135 - _4710;
                                    _5195 = _5136 - _4709;
                                    _5196 = _5137 - _4708;
                                    _5197 = dot(float3(_5194, _5195, _5196), float3(_5165, _5162, _5159));
                                    _5201 = _5194 - (_5197 * _5165);
                                    _5202 = _5195 - (_5197 * _5162);
                                    _5203 = _5196 - (_5197 * _5159);
                                    _5229 = 1.0f / ((float)((uint)((uint)(_5003))));
                                    _5233 = frac(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.z * _5137) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z) * _5229);
                                    _5258 = select(((int)_4936 > (int)5), 1.0f, ((saturate((saturate(dot(float3(_5165, _5162, _5159), float3(select(_5115, _5165, (_5113 * _5109)), select(_5115, _5162, (_5113 * _5110)), select(_5115, _5159, (_5113 * _5111))))) + -0.03125f) * 1.032258f) * ((float)((bool)(dot(float3(_5201, _5202, _5203), float3(_5201, _5202, _5203)) < ((_5119 * _5119) * 64.0f))))) * ((float)((bool)(((__3__36__0__1__g_signedDistanceVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3((((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.x * _5135) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x) * _5229), (((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.y * _5136) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y) * _5229), (((((float)((uint)((uint)(_4990)))) + 1.0f) + ((select((_5233 < 0.0f), 1.0f, 0.0f) + _5233) * 128.0f)) * 0.00096153846f)), 0.0f)).x) > ((_5005 * 0.25f) * (saturate((dot(float3(_5174, _5175, _5176), float3(0.212671f, 0.71516f, 0.072169f)) * 0.0001f) / _exposure3.w) + 1.0f)))))));
                                    _5265 = (((((_5096 * 0.33951f) + (_5095 * 0.61312f)) + (_5097 * 0.04737f)) * _5174) * _5258) + _5043;
                                    _5266 = (((((_5096 * 0.91636f) + (_5095 * 0.0702f)) + (_5097 * 0.01345f)) * _5175) * _5258) + _5044;
                                    _5267 = (((((_5096 * 0.10958f) + (_5095 * 0.02062f)) + (_5097 * 0.8698f)) * _5176) * _5258) + _5045;
                                    _5268 = _5258 + _5046;
                                    _5269 = (int)(_5047) + (int)(1);
                                    if ((uint)_5269 < (uint)4) {
                                      _5043 = _5265;
                                      _5044 = _5266;
                                      _5045 = _5267;
                                      _5046 = _5268;
                                      _5047 = _5269;
                                      continue;
                                    } else {
                                      _5272 = _5265;
                                      _5273 = _5266;
                                      _5274 = _5267;
                                      _5275 = _5268;
                                    }
                                  } else {
                                    _5272 = _5043;
                                    _5273 = _5044;
                                    _5274 = _5045;
                                    _5275 = _5046;
                                  }
                                } else {
                                  _5272 = _5043;
                                  _5273 = _5044;
                                  _5274 = _5045;
                                  _5275 = _5046;
                                }
                                if (_5275 > 0.0f) {
                                  _5278 = 1.0f / _5275;
                                  _5292 = (-0.0f - min(0.0f, (-0.0f - (_5272 * _5278))));
                                  _5293 = (-0.0f - min(0.0f, (-0.0f - (_5273 * _5278))));
                                  _5294 = (-0.0f - min(0.0f, (-0.0f - (_5274 * _5278))));
                                } else {
                                  _5292 = _5272;
                                  _5293 = _5273;
                                  _5294 = _5274;
                                }
                                break;
                              }
                            } else {
                              _5292 = 0.0f;
                              _5293 = 0.0f;
                              _5294 = 0.0f;
                            }
                          } else {
                            _5292 = 0.0f;
                            _5293 = 0.0f;
                            _5294 = 0.0f;
                          }
                        } else {
                          _5292 = 0.0f;
                          _5293 = 0.0f;
                          _5294 = 0.0f;
                        }
                        break;
                      }
                    } else {
                      _5292 = 0.0f;
                      _5293 = 0.0f;
                      _5294 = 0.0f;
                    }
                    _5295 = _4703 * 0.31830987f;
                    _5299 = (_5292 * _5295) + _4706;
                    _5300 = (_5293 * _5295) + _4705;
                    _5301 = (_5294 * _5295) + _4704;
                    _5304 = exp2(_4760 * -28.8539f) * _4703;
                    if (_5304 < 0.050000012f) {
                      _5320 = _5299;
                      _5321 = _5300;
                      _5322 = _5301;
                      _5323 = _4707;
                      _5325 = _5320;
                      _5326 = _5321;
                      _5327 = _5322;
                      _5328 = _5323;
                    } else {
                      _5307 = _4760 + _4707;
                      _5311 = (_4760 * _4617) + _4710;
                      _5312 = (_4760 * _4621) + _4709;
                      _5313 = (_4760 * _4624) + _4708;
                      _5314 = (int)(_4702) + (int)(1);
                      if (((uint)_5314 < (uint)32) && (_5307 < 32.0f)) {
                        _4702 = _5314;
                        _4703 = _5304;
                        _4704 = _5301;
                        _4705 = _5300;
                        _4706 = _5299;
                        _4707 = _5307;
                        _4708 = _5313;
                        _4709 = _5312;
                        _4710 = _5311;
                        __loop_jump_target = 4701;
                        break;
                      } else {
                        _5320 = _5299;
                        _5321 = _5300;
                        _5322 = _5301;
                        _5323 = 0.0f;
                        _5325 = _5320;
                        _5326 = _5321;
                        _5327 = _5322;
                        _5328 = _5323;
                      }
                    }
                    break;
                  }
                  if (__loop_jump_target != -1) {
                    break;
                  }
                }
              }
              break;
            }
            if (__loop_jump_target == 4701) {
              __loop_jump_target = -1;
              continue;
            }
            if (__loop_jump_target != -1) {
              break;
            }
            break;
          }
        } else {
          _5325 = 0.0f;
          _5326 = 0.0f;
          _5327 = 0.0f;
          _5328 = 0.0f;
        }
        if (_5328 > 0.0f) {
          _5340 = (_5328 * _4617) + _164;
          _5341 = (_5328 * _4621) + _165;
          _5342 = (_5328 * _4624) + _166;
          _5345 = (_sunDirection.y > 0.0f);
          if ((_5345) || ((!(_5345)) && (_sunDirection.y > _moonDirection.y))) {
            _5357 = _sunDirection.x;
            _5358 = _sunDirection.y;
            _5359 = _sunDirection.z;
          } else {
            _5357 = _moonDirection.x;
            _5358 = _moonDirection.y;
            _5359 = _moonDirection.z;
          }
          if ((_5345) || ((!(_5345)) && (_sunDirection.y > _moonDirection.y))) {
            if (!(_underwaterLightExtinction == 0.0f)) {
              // [sem: expr_sat]
              _5383 = saturate(((_atmosphereSeaBaseline - _underwaterExtinctionStartDepth) - _viewPos.y) / (_underwaterExtinctionEndDepth - _underwaterExtinctionStartDepth));
            } else {
              _5383 = 0.0f;  // [sem: expr_sat]
            }
            _5441 = (exp2(((-0.0f - ((_underwaterLightExtinction * _5383) * _underwatertExtinctionScale.x)) / min(_inverseExposureBoostMax, max(1.0f, _exposure0.x))) * 1.442695f) * _precomputedAmbient7.y);
          } else {
            if (!(_underwaterLightExtinction == 0.0f)) {
              // [sem: expr_sat]
              _5417 = saturate(((_atmosphereSeaBaseline - _underwaterExtinctionStartDepth) - _viewPos.y) / (_underwaterExtinctionEndDepth - _underwaterExtinctionStartDepth));
            } else {
              _5417 = 0.0f;  // [sem: expr_sat]
            }
            _5441 = ((exp2(((-0.0f - ((_underwaterLightExtinction * _5417) * _underwatertExtinctionScale.x)) / min(_inverseExposureBoostMax, max(1.0f, _exposure0.x))) * 1.442695f) * _precomputedAmbient7.w) * (0.5f - (dot(float3(_sunDirection.x, _sunDirection.y, _sunDirection.z), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z)) * 0.5f)));
          }
          _5448 = _viewPos.x + _5340;
          _5450 = (_earthRadius + _5341) + _viewPos.y;
          _5451 = _viewPos.z + _5342;
          _5457 = sqrt(((_5448 * _5448) + (_5450 * _5450)) + (_5451 * _5451));
          _5462 = dot(float3((_5448 / _5457), (_5450 / _5457), (_5451 / _5457)), float3(_5357, _5358, _5359));
          _5468 = min(max(((_5457 - _earthRadius) / _atmosphereThickness), 16.0f), (_atmosphereThickness + -16.0f));
          _5476 = max(_5468, 0.0f);
          _5483 = (-0.0f - sqrt((_5476 + (_earthRadius * 2.0f)) * _5476)) / (_5476 + _earthRadius);
          if (_5462 > _5483) {
            _5506 = ((exp2(log2(saturate((_5462 - _5483) / (1.0f - _5483))) * 0.2f) * 0.4921875f) + 0.50390625f);
          } else {
            _5506 = ((exp2(log2(saturate((_5483 - _5462) / (_5483 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          }
          // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
          _5511 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_5468 + -16.0f) / (_atmosphereThickness + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _5506), 0.0f);
          _5533 = ((_5511.y * 2e-05f) * _mieAerosolDensity) * (_mieAerosolAbsorption + 1.0f);  // [sem: _3__36__0__0__g_texNetDensity_sampleLod_derived]
          _5551 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 16) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * 2.0556001e-06f)) * _5511.x) + _5533) * -1.442695f);
          _5552 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 8) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * 4.9788005e-06f)) * _5511.x) + _5533) * -1.442695f);
          _5553 = exp2(((((_ozoneRatio * 2.1360002e-07f) + (((float)((uint)((uint)(_rayleighScatteringColor & 255)))) * 1.9607843e-07f)) * _5511.x) + _5533) * -1.442695f);
          _5572 = sqrt((_5340 * _5340) + (_5342 * _5342));
          _5580 = (_cloudAltitude - (max(((_5572 * _5572) + -400000.0f), 0.0f) * 1e-06f)) - _viewPos.y;
          _5592 = (_cloudThickness * (0.5f - (((float)((int)((int)((int)(uint)((int)(_5358 > 0.0f))) - (int)((int)(uint)((int)(_5358 < 0.0f)))))) * 0.5f))) + _5580;
          if (_5341 < _5580) {
            _5595 = dot(float3(0.0f, 1.0f, 0.0f), float3(_5357, _5358, _5359));
            _5601 = select((abs(_5595) < 1e-08f), 1e+08f, ((_5592 - dot(float3(0.0f, 1.0f, 0.0f), float3(_5340, _5341, _5342))) / _5595));
            _5607 = ((_5601 * _5357) + _5340);
            _5608 = _5592;
            _5609 = ((_5601 * _5359) + _5342);
          } else {
            _5607 = _5340;
            _5608 = _5341;
            _5609 = _5342;
          }
          _5629 = saturate(abs(_5358) * 4.0f);  // [sem: expr_sat]
          _5631 = (_5629 * _5629) * exp2(((_distanceScale * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_5607 * 5e-05f) + 0.5f), ((_5608 - _5580) / _cloudThickness), ((_5609 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_cloudScatteringCoefficient / _distanceScale));
          _5638 = ((1.0f - _5631) * saturate(((_5341 - _cloudThickness) - _5580) * 0.1f)) + _5631;
          _5639 = _5638 * (((_5552 * 0.33951f) + (_5551 * 0.61312f)) + (_5553 * 0.04737f));
          _5640 = _5638 * (((_5552 * 0.91636f) + (_5551 * 0.0702f)) + (_5553 * 0.01345f));
          _5641 = _5638 * (((_5552 * 0.10958f) + (_5551 * 0.02062f)) + (_5553 * 0.8698f));
          _5664 = (_viewPos.x - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].x)) + _5340;
          _5665 = (_viewPos.y - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].y)) + _5341;
          _5666 = (_viewPos.z - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].z)) + _5342;
          _5686 = mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].z), _5666, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].y), _5665, (_5664 * (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].w);
          _5690 = mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].z), _5666, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].y), _5665, (_5664 * (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].w);
          _5697 = 2.0f / __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.y;
          _5698 = 1.0f - _5697;
          _5705 = (((!(_5686 <= _5698)) || (!(_5686 >= _5697))) || (!(_5690 <= _5698))) || (!(_5690 >= _5697));
          _5717 = (_viewPos.x - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].x)) + _5340;
          _5718 = (_viewPos.y - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].y)) + _5341;
          _5719 = (_viewPos.z - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].z)) + _5342;
          _5739 = mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].z), _5719, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].y), _5718, (_5717 * (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].w);
          _5743 = mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].z), _5719, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].y), _5718, (_5717 * (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].w);
          _5754 = (((!(_5739 <= _5698)) || (!(_5739 >= _5697))) || (!(_5743 <= _5698))) || (!(_5743 >= _5697));
          _5755 = select(_5754, select(_5705, -1, 1), 0);
          _5756 = select(_5754, select(_5705, 0.0f, _5686), _5739);
          _5757 = select(_5754, select(_5705, 0.0f, _5690), _5743);
          _5758 = select(_5754, select(_5705, 0.0f, (mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].z), _5666, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].y), _5665, (_5664 * (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].w))), (mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].z), _5719, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].y), _5718, (_5717 * (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].w)));
          _5760 = select((_5754 && _5705), 0.0f, 0.001f);
          [branch]
          if (!(_5755 == -1)) {
            _5766 = (_5756 * __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.x) + -0.5f;
            _5767 = (_5757 * __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.y) + -0.5f;
            _5770 = (int)(floor(_5766));
            _5771 = (int)(floor(_5767));
            _5774 = (uint)((uint)(_5770)) + (uint)(1);
            _5775 = (uint)((uint)(_5771)) + (uint)(1);
            if (!(((uint)_5770 > (uint)((int)((uint)(__3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.x)))) || ((uint)_5771 > (uint)((int)((uint)(__3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.y)))))) {
              _5790 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_5770, _5771, _5755, 0)))).x);
              _5791 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_5774, _5771, _5755, 0)))).x);
              _5792 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_5770, _5775, _5755, 0)))).x);
              _5793 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_5774, _5775, _5755, 0)))).x);
            } else {
              _5790 = 0.0f;
              _5791 = 0.0f;
              _5792 = 0.0f;
              _5793 = 0.0f;
            }
            _5794 = (int)(_5755) << 2;
            _5796 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_5794) + (int)(111)))];
            _5802 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_5794) + (int)(112)))];
            _5808 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_5794) + (int)(113)))];
            _5814 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_5794) + (int)(114)))];
            _5819 = _5796.x * _5756;
            _5823 = _5796.y * _5756;
            _5827 = _5796.z * _5756;
            _5831 = _5796.w * _5756;
            _5834 = mad(_5808.w, _5790, mad(_5802.w, _5757, _5831)) + _5814.w;
            _5835 = (mad(_5808.x, _5790, mad(_5802.x, _5757, _5819)) + _5814.x) / _5834;
            _5836 = (mad(_5808.y, _5790, mad(_5802.y, _5757, _5823)) + _5814.y) / _5834;
            _5837 = (mad(_5808.z, _5790, mad(_5802.z, _5757, _5827)) + _5814.z) / _5834;
            _5840 = _5756 + (__3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.z * 4.0f);
            _5856 = mad(_5808.w, _5791, mad(_5802.w, _5757, (_5796.w * _5840))) + _5814.w;
            _5862 = _5757 - (__3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.w * 2.0f);
            _5874 = mad(_5808.w, _5792, mad(_5802.w, _5862, _5831)) + _5814.w;
            _5878 = ((mad(_5808.x, _5792, mad(_5802.x, _5862, _5819)) + _5814.x) / _5874) - _5835;
            _5879 = ((mad(_5808.y, _5792, mad(_5802.y, _5862, _5823)) + _5814.y) / _5874) - _5836;
            _5880 = ((mad(_5808.z, _5792, mad(_5802.z, _5862, _5827)) + _5814.z) / _5874) - _5837;
            _5881 = ((mad(_5808.x, _5791, mad(_5802.x, _5757, (_5796.x * _5840))) + _5814.x) / _5856) - _5835;
            _5882 = ((mad(_5808.y, _5791, mad(_5802.y, _5757, (_5796.y * _5840))) + _5814.y) / _5856) - _5836;
            _5883 = ((mad(_5808.z, _5791, mad(_5802.z, _5757, (_5796.z * _5840))) + _5814.z) / _5856) - _5837;
            _5886 = (_5880 * _5882) - (_5879 * _5883);
            _5889 = (_5878 * _5883) - (_5880 * _5881);
            _5892 = (_5879 * _5881) - (_5878 * _5882);
            _5894 = rsqrt(dot(float3(_5886, _5889, _5892), float3(_5886, _5889, _5892)));  // [sem: invLength]
            _5898 = frac(_5766);
            _5903 = (saturate(dot(float3(_4617, _4621, _4624), float3((_5886 * _5894), (_5889 * _5894), (_5892 * _5894)))) * 0.002f) + _5758;
            _5916 = saturate(exp2((_5790 - _5903) * 1.442695e+06f));  // [sem: expr_sat]
            _5918 = saturate(exp2((_5792 - _5903) * 1.442695e+06f));  // [sem: expr_sat]
            _5924 = ((saturate(exp2((_5791 - _5903) * 1.442695e+06f)) - _5916) * _5898) + _5916;
            _5931 = _5790;
            _5932 = _5791;
            _5933 = _5792;
            _5934 = _5793;
            // [sem: expr_sat]
            _5935 = saturate((((_5918 - _5924) + ((saturate(exp2((_5793 - _5903) * 1.442695e+06f)) - _5918) * _5898)) * frac(_5767)) + _5924);
          } else {
            _5931 = 0.0f;
            _5932 = 0.0f;
            _5933 = 0.0f;
            _5934 = 0.0f;
            _5935 = 1.0f;  // [sem: expr_sat]
          }
          _5955 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].z), _5342, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].y), _5341, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].x) * _5340))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].w);
          _5959 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].z), _5342, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].y), _5341, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].x) * _5340))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].w);
          _5963 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].z), _5342, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].y), _5341, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].x) * _5340))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].w);
          _5966 = 4.0f / __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.y;
          _5967 = 1.0f - _5966;
          if (!(((!(_5955 <= _5967)) || (!(_5955 >= _5966))) || (!(_5959 <= _5967)))) {
            _5978 = (_5963 >= -1.0f) && ((_5963 <= 1.0f) && (_5959 >= _5966));
            _5986 = ((int)(uint)(_5978));
            _5987 = select(_5978, 1, _5755);
            _5988 = select(_5978, _5955, _5756);
            _5989 = select(_5978, _5959, _5757);
            _5990 = select(_5978, _5963, _5758);
            _5991 = select(_5978, 1e-05f, _5760);
          } else {
            _5986 = 0;
            _5987 = _5755;
            _5988 = _5756;
            _5989 = _5757;
            _5990 = _5758;
            _5991 = _5760;
          }
          _6011 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].z), _5342, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].y), _5341, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].x) * _5340))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].w);
          _6015 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].z), _5342, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].y), _5341, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].x) * _5340))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].w);
          _6019 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].z), _5342, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].y), _5341, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].x) * _5340))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].w);
          if (!(((!(_6011 <= _5967)) || (!(_6011 >= _5966))) || (!(_6015 <= _5967)))) {
            _6030 = (_6019 >= -1.0f) && ((_6015 >= _5966) && (_6019 <= 1.0f));
            _6038 = select(_6030, 1, _5986);
            _6039 = select(_6030, 0, _5987);
            _6040 = select(_6030, _6011, _5988);
            _6041 = select(_6030, _6015, _5989);
            _6042 = select(_6030, _6019, _5990);
            _6043 = select(_6030, 1e-05f, _5991);
          } else {
            _6038 = _5986;
            _6039 = _5987;
            _6040 = _5988;
            _6041 = _5989;
            _6042 = _5990;
            _6043 = _5991;
          }
          [branch]
          if (!(_6038 == 0)) {
            _6053 = (int)(floor((_6040 * __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.x) + -0.5f));
            _6054 = (int)(floor((_6041 * __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.y) + -0.5f));
            _6057 = (uint)((uint)(_6053)) + (uint)(1);
            _6058 = (uint)((uint)(_6054)) + (uint)(1);
            if (!(((uint)_6053 > (uint)((int)((uint)(__3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.x)))) || ((uint)_6054 > (uint)((int)((uint)(__3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.y)))))) {
              _6073 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_6053, _6054, _6039, 0)))).x);
              _6074 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_6057, _6054, _6039, 0)))).x);
              _6075 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_6053, _6058, _6039, 0)))).x);
              _6076 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_6057, _6058, _6039, 0)))).x);
            } else {
              _6073 = _5931;
              _6074 = _5932;
              _6075 = _5933;
              _6076 = _5934;
            }
            if ((_5345) || ((!(_5345)) && (_sunDirection.y > _moonDirection.y))) {
              _6088 = _sunDirection.x;
              _6089 = _sunDirection.y;
              _6090 = _sunDirection.z;
            } else {
              _6088 = _moonDirection.x;
              _6089 = _moonDirection.y;
              _6090 = _moonDirection.z;
            }
            _6096 = (_6043 - (saturate(-0.0f - dot(float3(_6088, _6089, _6090), float3(_4617, _4621, _4624))) * 0.0001f)) + _6042;
            _6109 = min(((float)((bool)(_6073 > _6096))), min(min(((float)((bool)(_6074 > _6096))), ((float)((bool)(_6075 > _6096)))), ((float)((bool)(_6076 > _6096)))));
          } else {
            _6109 = _5935;
          }
          _6117 = (_viewPos.x - __3__35__0__0__ShadowConstantBuffer_view._shadowRelativePosition.x) + _5340;
          _6118 = (_viewPos.y - __3__35__0__0__ShadowConstantBuffer_view._shadowRelativePosition.y) + _5341;
          _6119 = (_viewPos.z - __3__35__0__0__ShadowConstantBuffer_view._shadowRelativePosition.z) + _5342;
          _6139 = mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].z), _6119, mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].y), _6118, (_6117 * (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].w);
          _6143 = mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].z), _6119, mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].y), _6118, (_6117 * (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].w);
          _6147 = mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].z), _6119, mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].y), _6118, (_6117 * (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].w);
          if (saturate(_6139) == _6139) {
            if ((_6147 >= 0.0001f) && ((_6147 <= 1.0f) && (saturate(_6143) == _6143))) {
              _6162 = frac((_6139 * 1024.0f) + -0.5f);
              // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
              _6166 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_6139, _6143));
              _6171 = _6147 + -0.005f;
              _6176 = select((_6166.w > _6171), 1.0f, 0.0f);
              _6178 = select((_6166.x > _6171), 1.0f, 0.0f);
              _6185 = ((select((_6166.z > _6171), 1.0f, 0.0f) - _6176) * _6162) + _6176;
              // [sem: expr_sat]
              _6191 = saturate((((((select((_6166.y > _6171), 1.0f, 0.0f) - _6178) * _6162) + _6178) - _6185) * frac((_6143 * 1024.0f) + -0.5f)) + _6185);
            } else {
              _6191 = 1.0f;  // [sem: expr_sat]
            }
          } else {
            _6191 = 1.0f;  // [sem: expr_sat]
          }
          _6194 = _5328 * 20.0f;
          _6195 = _6194 * _6194;
          _6204 = (((exp2(_6195 * -0.48089835f) * 3.0f) + exp2(_6195 * -1.442695f)) * 0.25f) * (saturate(min(_6109, _6191)) * _5441);
          // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
          // Description: The game converts this direct beam's transmittance to working space a second time here, on a value the lines above already converted; because the matrix rows sum to one that second pass only desaturates. On uses the single conversion, so low-sun light keeps the colour of the sky it arrives through, while every other factor of the term is unchanged. Off is the exact vanilla double conversion.
          _6209 = ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_6204 * _5639) : (_6204 * (((_5639 * 0.61312f) + (_5640 * 0.33951f)) + (_5641 * 0.04737f))));
          _6210 = ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_6204 * _5640) : (_6204 * (((_5639 * 0.0702f) + (_5640 * 0.91636f)) + (_5641 * 0.01345f))));
          _6211 = ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_6204 * _5641) : (_6204 * (((_5639 * 0.02062f) + (_5640 * 0.10958f)) + (_5641 * 0.8698f))));
          // RenoDX: <<< [Patch: DirectLightMatrixFix]
        } else {
          _6209 = -0.0f;
          _6210 = -0.0f;
          _6211 = -0.0f;
        }
        _6217 = saturate(1.0f - (_169 * 0.001f));  // [sem: expr_sat]
        _6225 = ((_6217 * (_6209 - min(0.0f, (-0.0f - _5325)))) + _4526);
        _6226 = ((_6217 * (_6210 - min(0.0f, (-0.0f - _5326)))) + _4527);
        _6227 = (((_6211 - min(0.0f, (-0.0f - _5327))) * _6217) + _4528);
        break;
      }
    } else {
      _6225 = _4526;
      _6226 = _4527;
      _6227 = _4528;
    }
    __3__38__0__1__g_diffuseResultUAV[int2(_72, _73)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - min(15000.0f, (_exposure4.x * _6225)))))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - min(15000.0f, (_exposure4.x * _6226)))))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - min(15000.0f, (_exposure4.x * _6227)))))))), (half)(half(1.0f - _4480)));
    break;
  }
}
