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

Texture2D<uint> __3__36__0__0__g_sceneNormal : register(t26, space36);

Texture2D<uint> __3__36__0__0__g_depthOpaque : register(t79, space36);

Texture2D<uint> __3__36__0__0__g_depthOpaquePrev : register(t80, space36);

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
  int _51;
  int _52;
  int4 _60;
  int _70;
  int _74;
  uint _80;
  uint _82;
  float _83;
  float _84;
  float _92;
  float _95;
  uint _97;
  int _99;
  int _103;
  uint _105;
  float _121;
  float _122;
  float _123;
  float _125;
  float _126;
  float _127;
  float _128;
  float _129;
  float _165;
  float _166;
  float _167;
  float _168;
  float _171;
  float _181;
  bool _198;
  int _251;
  int _309;
  int _330;
  int _388;
  int _396;
  int _459;
  int _460;
  int _461;
  int _462;
  int _489;
  int _552;
  int _553;
  int _554;
  int _555;
  int _561;
  int _562;
  int _563;
  int _564;
  int _565;
  int _568;
  int _569;
  int _570;
  int _571;
  int _574;
  int _575;
  int _576;
  int _577;
  int _578;
  int _585;
  int _606;
  int _612;
  int _613;
  int _614;
  int _615;
  int _616;
  float _675;
  float _676;
  float _677;
  float _678;
  float _679;
  float _680;
  float _681;
  int _682;
  float _921;
  float _922;
  float _923;
  float _924;
  float _941;
  float _942;
  float _943;
  float _963;
  float _964;
  float _965;
  float _987;
  float _988;
  float _989;
  float _996;
  float _997;
  float _998;
  float _999;
  float _1000;
  float _1001;
  float _1002;
  float _1003;
  int _1004;
  float _1005;
  float _1006;
  float _1007;
  float _1008;
  float _1009;
  bool _1024;
  float _1189;
  float _1190;
  float _1191;
  float _1192;
  float _1203;
  float _1204;
  float _1205;
  float _1206;
  float _1207;
  float _1208;
  float _1209;
  float _1210;
  float _1211;
  int _1212;
  int _1214;
  int _1275;
  int _1276;
  float _1283;
  float _1343;
  float _1344;
  float _1345;
  float _1346;
  int _1352;
  int _1410;
  int _1447;
  float _1448;
  float _1449;
  float _1450;
  float _1451;
  float _1452;
  int _1454;
  float _1671;
  float _1672;
  float _1691;
  float _1692;
  float _1693;
  float _1694;
  float _1695;
  float _1697;
  float _1698;
  float _1699;
  float _1700;
  float _1701;
  float _1702;
  int _1719;
  int _1782;
  int _1783;
  int _1784;
  int _1785;
  int _1811;
  int _1874;
  int _1875;
  int _1876;
  int _1877;
  int _1883;
  int _1884;
  int _1885;
  int _1886;
  int _1887;
  int _1890;
  int _1891;
  int _1892;
  int _1893;
  int _1896;
  int _1897;
  int _1898;
  int _1899;
  int _1900;
  int _1907;
  int _1928;
  int _1934;
  int _1935;
  int _1936;
  int _1937;
  int _1938;
  float _1997;
  float _1998;
  float _1999;
  float _2000;
  int _2001;
  float _2232;
  float _2233;
  float _2234;
  float _2235;
  float _2252;
  float _2253;
  float _2254;
  float _2255;
  float _2283;
  float _2284;
  float _2285;
  float _2286;
  float _2287;
  bool _2301;
  float _2324;
  float _2325;
  float _2326;
  float _2327;
  float _2413;
  float _2414;
  float _2415;
  float _2559;
  float _2560;
  float _2561;
  float _2562;
  half _2563;
  half _2564;
  half _2565;
  half _2566;
  float _2704;
  float _2705;
  float _2706;
  float _2707;
  float _2708;
  float _2709;
  float _2710;
  float _2711;
  half _2712;
  half _2713;
  half _2714;
  half _2715;
  float _2766;
  float _2767;
  float _2768;
  float _2769;
  int _2770;
  int _2771;
  float _2818;
  float _2819;
  float _2820;
  float _2821;
  int _2822;
  int _2823;
  float _2853;
  float _2854;
  float _2855;
  float _2856;
  float _2975;
  float _2976;
  float _2977;
  float _2996;
  float _2997;
  float _2998;
  float _2999;
  float _3081;
  float _3116;
  float _3117;
  float _3118;
  float _3140;
  float _3172;
  float _3196;
  float _3254;
  float _3355;
  float _3356;
  float _3357;
  float _3425;
  float _3426;
  float _3427;
  float _3428;
  half _3429;
  half _3430;
  half _3431;
  float _3432;
  float _3433;
  float _3434;
  float _3435;
  float _3436;
  float _3568;
  float _3569;
  float _3570;
  float _3674;
  float _3675;
  float _3676;
  float _3677;
  float _3815;
  float _3816;
  float _3817;
  float _3818;
  float _3819;
  float _3850;
  float _3851;
  float _3852;
  float _3853;
  int _3854;
  int _3855;
  float _3886;
  float _3887;
  float _3888;
  float _3889;
  int _3890;
  int _3891;
  float _3921;
  float _3922;
  float _3923;
  float _3924;
  float _3936;
  float _3937;
  float _3938;
  float _3957;
  float _4016;
  float _4074;
  float _4105;
  float _4129;
  float _4183;
  float _4252;
  float _4253;
  float _4254;
  float _4307;
  float _4308;
  float _4309;
  float _4329;
  float _4330;
  float _4331;
  float _4332;
  int _4343;
  int _4401;
  float _4442;
  float _4468;
  float _4469;
  float _4470;
  float _4527;
  float _4528;
  float _4529;
  int _4632;
  int _4690;
  int _4703;
  float _4704;
  float _4705;
  float _4706;
  float _4707;
  float _4708;
  float _4709;
  float _4710;
  float _4711;
  int _4713;
  int _4763;
  int _4826;
  int _4827;
  int _4828;
  int _4829;
  int _4858;
  int _4921;
  int _4922;
  int _4923;
  int _4924;
  int _4930;
  int _4931;
  int _4932;
  int _4933;
  int _4934;
  int _4937;
  int _4938;
  int _4939;
  int _4940;
  int _4943;
  int _4944;
  int _4945;
  int _4946;
  int _4947;
  int _4954;
  int _4975;
  int _4981;
  int _4982;
  int _4983;
  int _4984;
  int _4985;
  float _5044;
  float _5045;
  float _5046;
  float _5047;
  int _5048;
  float _5273;
  float _5274;
  float _5275;
  float _5276;
  float _5293;
  float _5294;
  float _5295;
  float _5321;
  float _5322;
  float _5323;
  float _5324;
  float _5326;
  float _5327;
  float _5328;
  float _5329;
  float _5358;
  float _5359;
  float _5360;
  float _5384;
  float _5418;
  float _5442;
  float _5507;
  float _5608;
  float _5609;
  float _5610;
  float _5791;
  float _5792;
  float _5793;
  float _5794;
  float _5932;
  float _5933;
  float _5934;
  float _5935;
  float _5936;
  int _5987;
  int _5988;
  float _5989;
  float _5990;
  float _5991;
  float _5992;
  int _6039;
  int _6040;
  float _6041;
  float _6042;
  float _6043;
  float _6044;
  float _6074;
  float _6075;
  float _6076;
  float _6077;
  float _6089;
  float _6090;
  float _6091;
  float _6110;
  float _6192;
  float _6210;
  float _6211;
  float _6212;
  float _6226;
  float _6227;
  float _6228;
  float _201;
  float _202;
  float _203;
  float _204;
  float _206;
  float _207;
  float _208;
  float _209;
  bool _210;
  float _211;
  float4 _217;
  float4 _223;
  float _231;
  float _232;
  float _233;
  float _235;
  float _236;
  float _237;
  float _238;
  float _239;
  float _240;
  float _241;
  int _243;
  float _244;
  float _245;
  float _246;
  float _247;
  float _248;
  float _249;
  float4 _253;
  float4 _281;
  int _291;
  int _292;
  int _293;
  int _306;
  float _316;
  float _317;
  float _318;
  float _322;
  float _326;
  float _327;
  float _328;
  float4 _332;
  float4 _360;
  int _370;
  int _371;
  int _372;
  int _385;
  float4 _398;
  float4 _426;
  int _436;
  int _437;
  int _438;
  int _451;
  int _474;
  bool _478;
  int _479;
  int _480;
  int _481;
  int _482;
  float _484;
  float4 _491;
  float4 _519;
  int _529;
  int _530;
  int _531;
  int _544;
  int _580;
  int _586;
  int _587;
  int _588;
  int _600;
  int _607;
  int _617;
  uint _622;
  int _628;
  uint _635;
  float _637;
  float4 _639;
  int _684;
  int _687;
  int _689;
  int16_t _692;
  half _695;
  half _696;
  half _697;
  float _703;
  float _704;
  float _705;
  float _730;
  float _731;
  float _732;
  float _744;
  float _745;
  float _746;
  float _748;
  bool _750;
  float _754;
  float _770;
  float _771;
  float _772;
  float _806;
  float _807;
  float _808;
  bool _826;
  float _827;
  float _828;
  float _829;
  float _832;
  float _835;
  float _838;
  float _839;
  float _843;
  float _844;
  float _845;
  float _871;
  float _875;
  float _900;
  bool _904;
  float _914;
  float _915;
  float _916;
  float _917;
  int _918;
  float _927;
  float _947;
  float _948;
  float _949;
  float _950;
  float _953;
  float _954;
  float _958;
  float _979;
  bool _1011;
  float _1035;
  float _1036;
  float _1037;
  float _1073;
  float _1076;
  float _1079;
  float _1080;
  int _1098;
  int _1099;
  float _1107;
  float4 _1134;
  uint _1145;
  float _1161;
  float _1162;
  float _1163;
  float _1165;
  float _1166;
  float _1167;
  float _1168;
  float _1174;
  float _1176;
  float _1184;
  float _1193;
  float _1194;
  float4 _1216;
  float4 _1244;
  int _1254;
  int _1255;
  int _1256;
  int _1269;
  float _1289;
  float _1291;
  float _1292;
  float _1305;
  float _1306;
  float _1307;
  float _1311;
  float _1312;
  float _1313;
  float _1317;
  float _1318;
  float _1319;
  float _1329;
  float _1350;
  float4 _1354;
  float4 _1382;
  int _1392;
  int _1393;
  int _1394;
  int _1407;
  float _1420;
  float _1421;
  float _1422;
  bool _1426;
  bool _1427;
  bool _1428;
  float _1429;
  float _1430;
  float _1431;
  bool _1432;
  bool _1433;
  bool _1434;
  float4 _1456;
  float4 _1475;
  float _1479;
  float _1480;
  float _1481;
  int _1497;
  float _1504;
  float _1505;
  float _1506;
  float _1507;
  float _1516;
  float _1517;
  float _1518;
  float _1519;
  float _1520;
  float _1521;
  int _1525;
  int _1526;
  int _1527;
  uint4 _1534;
  float _1551;
  float _1574;
  float _1575;
  float _1576;
  float _1607;
  float _1609;
  float _1616;
  float _1628;
  float _1634;
  float _1635;
  float _1651;
  float _1657;
  float _1677;
  float _1678;
  float _1682;
  float _1683;
  float _1684;
  int _1685;
  int _1703;
  float _1706;
  float _1710;
  float _1711;
  float _1712;
  float4 _1721;
  float4 _1749;
  int _1759;
  int _1760;
  int _1761;
  int _1774;
  int _1797;
  bool _1801;
  int _1802;
  int _1803;
  int _1804;
  int _1805;
  float _1806;
  float4 _1813;
  float4 _1841;
  int _1851;
  int _1852;
  int _1853;
  int _1866;
  int _1902;
  int _1908;
  int _1909;
  int _1910;
  int _1922;
  int _1929;
  int _1939;
  uint _1944;
  int _1950;
  uint _1957;
  float _1959;
  float4 _1961;
  int _2003;
  int _2006;
  int _2008;
  int16_t _2011;
  half _2014;
  half _2015;
  half _2016;
  float _2022;
  float _2023;
  float _2024;
  float _2049;
  float _2050;
  float _2051;
  float _2063;
  float _2064;
  float _2065;
  float _2067;
  bool _2069;
  float _2073;
  float _2089;
  float _2090;
  float _2091;
  float _2113;
  float _2116;
  float _2119;
  float _2128;
  float _2129;
  float _2130;
  float _2150;
  float _2153;
  float _2156;
  float _2157;
  float _2161;
  float _2162;
  float _2163;
  float _2189;
  float _2193;
  float _2218;
  float _2225;
  float _2226;
  float _2227;
  float _2228;
  int _2229;
  float _2238;
  float _2263;
  float _2273;
  float _2274;
  float _2275;
  float _2277;
  float _2278;
  float _2290;
  bool _2291;
  float _2305;
  float _2306;
  float _2309;
  float _2330;
  float _2334;
  float _2336;
  float _2340;
  float _2341;
  float _2342;
  float _2372;
  float _2377;
  float _2378;
  half4 _2405;
  float _2421;
  float _2423;
  float _2424;
  float _2425;
  float _2430;
  float _2431;
  float _2432;
  float _2452;
  float _2456;
  float _2463;
  float _2464;
  bool _2471;
  float _2480;
  float _2481;
  float _2482;
  float _2502;
  float _2506;
  bool _2517;
  float _2518;
  float _2519;
  float _2520;
  int _2521;
  float _2527;
  float _2528;
  int _2531;
  int _2532;
  uint _2535;
  uint _2536;
  half4 _2553;
  int _2567;
  float4 _2569;
  float4 _2575;
  float4 _2581;
  float4 _2587;
  float _2592;
  float _2596;
  float _2600;
  float _2604;
  float _2607;
  float _2608;
  float _2609;
  float _2610;
  float _2613;
  float _2629;
  float _2635;
  float _2647;
  float _2651;
  float _2652;
  float _2653;
  float _2654;
  float _2655;
  float _2656;
  float _2659;
  float _2662;
  float _2665;
  float _2667;
  float _2668;
  float _2669;
  float _2670;
  float _2671;
  float _2676;
  float _2689;
  float _2691;
  float _2697;
  float _2735;
  float _2739;
  float _2743;
  float _2746;
  float _2747;
  bool _2758;
  float _2791;
  float _2795;
  float _2799;
  bool _2810;
  int _2833;
  int _2834;
  uint _2837;
  uint _2838;
  uint _2857;
  float4 _2859;
  float4 _2865;
  float4 _2871;
  float4 _2877;
  float _2882;
  float _2886;
  float _2890;
  float _2894;
  float _2897;
  float _2898;
  float _2899;
  float _2900;
  float _2903;
  float _2919;
  float _2925;
  float _2937;
  float _2941;
  float _2942;
  float _2943;
  float _2944;
  float _2945;
  float _2946;
  float _2949;
  float _2952;
  float _2955;
  float _2957;
  float _2983;
  float _3004;
  float _3005;
  float _3006;
  float _3007;
  float _3008;
  float _3009;
  float _3029;
  float _3033;
  float _3037;
  float _3052;
  float4 _3056;
  float _3061;
  float _3066;
  float _3068;
  float _3075;
  float _3082;
  half _3083;
  half _3084;
  half _3085;
  half _3099;
  half _3100;
  half _3101;
  bool _3104;
  float _3199;
  float _3205;
  float _3210;
  float _3214;
  float _3216;
  float _3218;
  float _3224;
  float _3225;
  float _3231;
  float2 _3259;
  float _3278;
  float _3279;
  float _3281;
  float _3287;
  float _3290;
  float _3293;
  float _3299;
  float _3300;
  float _3301;
  float _3320;
  float _3328;
  float _3340;
  float _3343;
  float _3349;
  float _3370;
  float _3371;
  float _3377;
  float _3379;
  float _3386;
  float _3387;
  float _3388;
  float _3389;
  float _3408;
  bool _3410;
  float _3411;
  float _3412;
  float _3413;
  float _3414;
  half _3417;
  half _3418;
  half _3419;
  float _3444;
  float _3452;
  float _3463;
  float _3465;
  float _3466;
  float _3467;
  float _3469;
  float _3470;
  float _3471;
  float _3472;
  float _3473;
  float _3474;
  float _3475;
  float _3480;
  float _3482;
  float _3485;
  float _3486;
  float _3488;
  float _3491;
  float _3492;
  float _3500;
  float _3501;
  float _3502;
  float _3503;
  float _3515;
  float _3519;
  float _3530;
  float _3532;
  float _3534;
  float _3539;
  float _3540;
  float _3544;
  float _3545;
  float _3546;
  float _3547;
  float _3575;
  float _3576;
  float _3577;
  float _3578;
  float _3582;
  float _3583;
  float _3584;
  float _3588;
  float _3589;
  float _3590;
  float _3594;
  float _3598;
  bool _3609;
  float _3617;
  float _3618;
  float _3619;
  float _3623;
  float _3627;
  bool _3638;
  float _3640;
  float _3641;
  float _3642;
  float _3643;
  int _3644;
  float _3650;
  float _3651;
  int _3654;
  int _3655;
  uint _3658;
  uint _3659;
  int _3678;
  float4 _3680;
  float4 _3686;
  float4 _3692;
  float4 _3698;
  float _3703;
  float _3707;
  float _3711;
  float _3715;
  float _3718;
  float _3719;
  float _3720;
  float _3721;
  float _3724;
  float _3740;
  float _3746;
  float _3758;
  float _3762;
  float _3763;
  float _3764;
  float _3765;
  float _3766;
  float _3767;
  float _3770;
  float _3773;
  float _3776;
  float _3778;
  float _3782;
  float _3787;
  float _3800;
  float _3802;
  float _3808;
  float _3823;
  float _3827;
  float _3831;
  bool _3842;
  float _3859;
  float _3863;
  float _3867;
  bool _3878;
  int _3901;
  int _3902;
  uint _3905;
  uint _3906;
  float _3944;
  float _3958;
  float _3959;
  float _3960;
  float _3964;
  float _3968;
  float _3972;
  float _3987;
  float4 _3991;
  float _3996;
  float _4001;
  float _4003;
  float _4010;
  uint4 _4022;
  float _4028;
  float _4031;
  float _4035;
  float _4036;
  float _4037;
  float _4038;
  float _4130;
  float _4132;
  float _4133;
  float _4139;
  float _4144;
  float _4147;
  float _4154;
  float _4160;
  float2 _4186;
  float _4190;
  float _4200;
  float _4201;
  float _4202;
  float _4221;
  float _4227;
  float _4237;
  float _4240;
  float _4246;
  float _4268;
  float _4270;
  float _4277;
  float _4278;
  float _4279;
  float _4280;
  float _4296;
  float _4310;
  float _4311;
  float _4312;
  float _4316;
  float _4317;
  float _4318;
  float4 _4345;
  float4 _4373;
  int _4383;
  int _4384;
  int _4385;
  int _4398;
  float _4421;
  float _4425;
  float _4445;
  bool _4446;
  float4 _4454;
  float _4477;
  float _4481;
  float4 _4485;
  float _4491;
  float _4492;
  float _4493;
  float _4494;
  float _4499;
  float _4500;
  float _4504;
  float _4514;
  float _4515;
  float _4516;
  float _4517;
  float _4522;
  float _4539;
  float _4550;
  float _4551;
  float _4556;
  float _4563;
  int _4574;
  float _4587;
  float _4588;
  float _4591;
  float _4594;
  float _4597;
  float _4598;
  float _4600;
  float _4603;
  float _4605;
  float _4606;
  float _4608;
  float _4609;
  float _4618;
  float _4622;
  float _4625;
  float _4630;
  float4 _4634;
  float4 _4662;
  int _4672;
  int _4673;
  int _4674;
  int _4687;
  float4 _4715;
  float4 _4734;
  float _4738;
  float _4739;
  float _4740;
  int _4756;
  float _4761;
  float4 _4765;
  float4 _4793;
  int _4803;
  int _4804;
  int _4805;
  int _4818;
  int _4843;
  bool _4847;
  int _4848;
  int _4849;
  int _4850;
  int _4851;
  float _4853;
  float4 _4860;
  float4 _4888;
  int _4898;
  int _4899;
  int _4900;
  int _4913;
  int _4949;
  int _4955;
  int _4956;
  int _4957;
  int _4969;
  int _4976;
  int _4986;
  uint _4991;
  int _4997;
  uint _5004;
  float _5006;
  float4 _5008;
  int _5050;
  int _5053;
  int _5055;
  int16_t _5058;
  half _5061;
  half _5062;
  half _5063;
  float _5069;
  float _5070;
  float _5071;
  float _5096;
  float _5097;
  float _5098;
  float _5110;
  float _5111;
  float _5112;
  float _5114;
  bool _5116;
  float _5120;
  float _5136;
  float _5137;
  float _5138;
  float _5160;
  float _5163;
  float _5166;
  float _5175;
  float _5176;
  float _5177;
  float _5195;
  float _5196;
  float _5197;
  float _5198;
  float _5202;
  float _5203;
  float _5204;
  float _5230;
  float _5234;
  float _5259;
  float _5266;
  float _5267;
  float _5268;
  float _5269;
  int _5270;
  float _5279;
  float _5296;
  float _5300;
  float _5301;
  float _5302;
  float _5305;
  float _5308;
  float _5312;
  float _5313;
  float _5314;
  int _5315;
  float _5341;
  float _5342;
  float _5343;
  bool _5346;
  float _5449;
  float _5451;
  float _5452;
  float _5458;
  float _5463;
  float _5469;
  float _5477;
  float _5484;
  float2 _5512;
  float _5534;
  float _5552;
  float _5553;
  float _5554;
  float _5573;
  float _5581;
  float _5593;
  float _5596;
  float _5602;
  float _5630;
  float _5632;
  float _5639;
  float _5640;
  float _5641;
  float _5642;
  float _5665;
  float _5666;
  float _5667;
  float _5687;
  float _5691;
  float _5698;
  float _5699;
  bool _5706;
  float _5718;
  float _5719;
  float _5720;
  float _5740;
  float _5744;
  bool _5755;
  int _5756;
  float _5757;
  float _5758;
  float _5759;
  float _5761;
  float _5767;
  float _5768;
  int _5771;
  int _5772;
  uint _5775;
  uint _5776;
  int _5795;
  float4 _5797;
  float4 _5803;
  float4 _5809;
  float4 _5815;
  float _5820;
  float _5824;
  float _5828;
  float _5832;
  float _5835;
  float _5836;
  float _5837;
  float _5838;
  float _5841;
  float _5857;
  float _5863;
  float _5875;
  float _5879;
  float _5880;
  float _5881;
  float _5882;
  float _5883;
  float _5884;
  float _5887;
  float _5890;
  float _5893;
  float _5895;
  float _5899;
  float _5904;
  float _5917;
  float _5919;
  float _5925;
  float _5956;
  float _5960;
  float _5964;
  float _5967;
  float _5968;
  bool _5979;
  float _6012;
  float _6016;
  float _6020;
  bool _6031;
  int _6054;
  int _6055;
  uint _6058;
  uint _6059;
  float _6097;
  float _6118;
  float _6119;
  float _6120;
  float _6140;
  float _6144;
  float _6148;
  float _6163;
  float4 _6167;
  float _6172;
  float _6177;
  float _6179;
  float _6186;
  float _6195;
  float _6196;
  float _6205;
  float _6218;
  int __loop_jump_target = -1;
  int _39[4];
  _51 = (int)(SV_GroupID.x) & 3;
  _52 = (uint)((uint)(_51)) >> 1;
  _60 = asint(__3__35__0__0__TileConstantBuffer_raw_uint[((int)((uint)(SV_GroupID.x) >> 5))]);
  _39[0] = _60.x;
  _39[1] = _60.y;
  _39[2] = _60.z;
  _39[3] = _60.w;
  _70 = _39[(((uint)(SV_GroupID.x) >> 3) & 3)];
  _74 = select((((int)(SV_GroupID.x) & 4) == 0), _70, ((uint)((uint)(_70)) >> 16));
  _80 = (uint)((uint)((uint)((int)((int)(_51) - (int)((int)(_52) << 1)) << 4)) + (uint)(SV_GroupThreadID.x)) + (uint)((uint)(((int)((uint)((uint)(_74)) << 5)) & 8160));
  _82 = (uint)((uint)((uint)((int)(_52) << 4)) + (uint)(SV_GroupThreadID.y)) + (uint)((uint)(((uint)((uint)(_74)) >> 3) & 8160));
  _83 = (float)((uint)((uint)(_80)));
  _84 = (float)((uint)((uint)(_82)));
  _92 = ((_bufferSizeAndInvSize.z * 2.0f) * (_83 + 0.5f)) + -1.0f;
  _95 = 1.0f - ((_bufferSizeAndInvSize.w * 2.0f) * (_84 + 0.5f));
  _97 = __3__36__0__0__g_depthOpaque.Load(int3(_80, _82, 0));  // [sem: _3__36__0__0__g_depthOpaque_load]
  _99 = (uint)((uint)(_97.x)) >> 24;  // [sem: _3__36__0__0__g_depthOpaque_load_derived]
  _103 = _99 & 127;
  _105 = __3__36__0__0__g_sceneNormal.Load(int3(_80, _82, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
  _121 = min(1.0f, ((((float)((uint)((uint)(_105.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
  _122 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_105.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
  _123 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_105.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
  _125 = rsqrt(dot(float3(_121, _122, _123), float3(_121, _122, _123)));  // [sem: invLength]
  _126 = _125 * _121;
  _127 = _125 * _122;
  _128 = _125 * _123;
  _129 = max(1e-07f, (((float)((uint)((uint)(_97.x & 16777215)))) * 5.960465e-08f));  // [sem: _3__36__0__0__g_depthOpaque_load_derived]
  _165 = mad((_invViewProjRelative[3].z), _129, mad((_invViewProjRelative[3].y), _95, ((_invViewProjRelative[3].x) * _92))) + (_invViewProjRelative[3].w);
  _166 = (mad((_invViewProjRelative[0].z), _129, mad((_invViewProjRelative[0].y), _95, ((_invViewProjRelative[0].x) * _92))) + (_invViewProjRelative[0].w)) / _165;
  _167 = (mad((_invViewProjRelative[1].z), _129, mad((_invViewProjRelative[1].y), _95, ((_invViewProjRelative[1].x) * _92))) + (_invViewProjRelative[1].w)) / _165;
  _168 = (mad((_invViewProjRelative[2].z), _129, mad((_invViewProjRelative[2].y), _95, ((_invViewProjRelative[2].x) * _92))) + (_invViewProjRelative[2].w)) / _165;
  _171 = _nearFarProj.x / _129;
  _181 = (float)((uint)((uint)(((int)((uint)((uint)((uint)((uint)(_frameNumber.x)) >> 2)) * (uint)(71))) & 31)));
  if (!((uint)_103 > (uint)11) || !(((uint)_103 < (uint)21) || (_103 == 107))) {
    _198 = (_103 == 40);
  } else {
    _198 = true;
  }
  _201 = __3__38__0__1__g_raytracingHitResultUAV[int2(_80, _82)].x;
  _202 = __3__38__0__1__g_raytracingHitResultUAV[int2(_80, _82)].y;
  _203 = __3__38__0__1__g_raytracingHitResultUAV[int2(_80, _82)].z;
  _204 = __3__38__0__1__g_raytracingHitResultUAV[int2(_80, _82)].w;
  _206 = rsqrt(dot(float3(_201, _202, _203), float3(_201, _202, _203)));  // [sem: invLength]
  _207 = _206 * _201;
  _208 = _206 * _202;
  _209 = _206 * _203;
  _210 = (_204 < 0.0f);
  _211 = abs(_204);
  if ((_211 > 0.0f) && (_211 < 10000.0f)) {
    _217 = __3__36__0__0__g_raytracingBaseColor.Load(int3(_80, _82, 0));  // [sem: _3__36__0__0__g_raytracingBaseColor_load]
    _223 = __3__36__0__0__g_raytracingNormal.Load(int3(_80, _82, 0));  // [sem: _3__36__0__0__g_raytracingNormal_load]
    _231 = (_223.x * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_raytracingNormal_load_derived]
    _232 = (_223.y * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_raytracingNormal_load_derived]
    _233 = (_223.z * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_raytracingNormal_load_derived]
    _235 = rsqrt(dot(float3(_231, _232, _233), float3(_231, _232, _233)));  // [sem: invLength]
    _236 = _231 * _235;
    _237 = _232 * _235;
    _238 = _233 * _235;
    _239 = select(_210, 0.0f, _236);
    _240 = select(_210, 0.0f, _237);
    _241 = select(_210, 0.0f, _238);
    _243 = (int)(uint)((int)(_217.w > 0.0f));  // [sem: _3__36__0__0__g_raytracingBaseColor_load_derived]
    _244 = _207 * _211;
    _245 = _208 * _211;
    _246 = _209 * _211;
    _247 = _244 + _166;
    _248 = _245 + _167;
    _249 = _246 + _168;
    _251 = 0;
    while(true) {
      _253 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_251) + (int)(20)))];
      _281 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_251) + (int)(36)))];
      // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
      // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
      float3 _rndx_surfel_jitter_302 = RenoDXSurfelVoxelJitter(float3(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x + _247) * _253.w) + _281.x, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y + _248) * _253.w) + _281.y, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z + _249) * _253.w) + _281.z), float2(_83, _84), _181, _frameNumber.x);
      _291 = (int)(floor(_rndx_surfel_jitter_302.x));
      _292 = (int)(floor(_rndx_surfel_jitter_302.y));
      _293 = (int)(floor(_rndx_surfel_jitter_302.z));
      // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
      if (!(((((int)_291 >= (int)((int)(_253.x + -63.0f))) && ((int)_291 < (int)((int)(_253.x + 63.0f)))) && (((int)_292 >= (int)((int)(_253.y + -31.0f))) && ((int)_292 < (int)((int)(_253.y + 31.0f))))) && (((int)_293 >= (int)((int)(_253.z + -63.0f))) && ((int)_293 < (int)((int)(_253.z + 63.0f)))))) {
        _306 = (int)(_251) + (int)(1);
        if ((uint)_306 < (uint)8) {
          _251 = _306;
          continue;
        } else {
          _309 = -10000;
        }
      } else {
        _309 = _251;
      }
      _316 = -0.0f - _207;
      _317 = -0.0f - _208;
      _318 = -0.0f - _209;
      _322 = min(_211, (((float)((int)((int)((uint)(1) << (_309 & 31))))) * __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x));
      _326 = (_322 * select(_210, _316, _236)) + _247;
      _327 = (_322 * select(_210, _317, _237)) + _248;
      _328 = (_322 * select(_210, _318, _238)) + _249;
      _330 = 0;
      while(true) {
        _332 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_330) + (int)(20)))];
        _360 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_330) + (int)(36)))];
        // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
        // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
        float3 _rndx_surfel_jitter_381 = RenoDXSurfelVoxelJitter(float3(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x + _326) * _332.w) + _360.x, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y + _327) * _332.w) + _360.y, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z + _328) * _332.w) + _360.z), float2(_83, _84), _181, _frameNumber.x);
        _370 = (int)(floor(_rndx_surfel_jitter_381.x));
        _371 = (int)(floor(_rndx_surfel_jitter_381.y));
        _372 = (int)(floor(_rndx_surfel_jitter_381.z));
        // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
        if (!(((((int)_370 >= (int)((int)(_332.x + -63.0f))) && ((int)_370 < (int)((int)(_332.x + 63.0f)))) && (((int)_371 >= (int)((int)(_332.y + -31.0f))) && ((int)_371 < (int)((int)(_332.y + 31.0f))))) && (((int)_372 >= (int)((int)(_332.z + -63.0f))) && ((int)_372 < (int)((int)(_332.z + 63.0f)))))) {
          _385 = (int)(_330) + (int)(1);
          if ((uint)_385 < (uint)8) {
            _330 = _385;
            continue;
          } else {
            _388 = -10000;
          }
        } else {
          _388 = _330;
        }
        if ((_388 != -10000) && ((int)_388 < (int)4)) {
          if ((int)_388 < (int)6) {
            _396 = 0;
            while(true) {
              _398 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_396) + (int)(20)))];
              _426 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_396) + (int)(36)))];
              // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
              // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
              float3 _rndx_surfel_jitter_447 = RenoDXSurfelVoxelJitter(float3(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x + _326) * _398.w) + _426.x, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y + _327) * _398.w) + _426.y, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z + _328) * _398.w) + _426.z), float2(_83, _84), _181, _frameNumber.x);
              _436 = (int)(floor(_rndx_surfel_jitter_447.x));
              _437 = (int)(floor(_rndx_surfel_jitter_447.y));
              _438 = (int)(floor(_rndx_surfel_jitter_447.z));
              // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
              if (((((int)_436 >= (int)((int)(_398.x + -63.0f))) && ((int)_436 < (int)((int)(_398.x + 63.0f)))) && (((int)_437 >= (int)((int)(_398.y + -31.0f))) && ((int)_437 < (int)((int)(_398.y + 31.0f))))) && (((int)_438 >= (int)((int)(_398.z + -63.0f))) && ((int)_438 < (int)((int)(_398.z + 63.0f))))) {
                _459 = (_436 & 127);
                _460 = (_437 & 63);
                _461 = (_438 & 127);
                _462 = _396;
              } else {
                _451 = (int)(_396) + (int)(1);
                if ((uint)_451 < (uint)8) {
                  _396 = _451;
                  continue;
                } else {
                  _459 = -10000;
                  _460 = -10000;
                  _461 = -10000;
                  _462 = -10000;
                }
              }
              if (!((uint)_462 > (uint)5)) {
                _474 = (((uint)(__3__36__0__0__g_surfelIndicesVoxelsTextures.Load(int4(_459, _460, ((int)((uint)((uint)((int)((int)((uint)((uint)(_462)) * (uint)(130))) | (int)(1))) + (uint)((uint)(_461)))), 0)))).x) & 4194303;
                _478 = (_474 != 0) && ((uint)((int)(_474) + (int)(4)) < (uint)3145729);
                _479 = select(_478, _459, -10000);
                _480 = select(_478, _460, -10000);
                _481 = select(_478, _461, -10000);
                _482 = select(_478, _462, -10000);
                _484 = (__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x * 0.5f) * ((float)((int)((int)((uint)(1) << (_462 & 31)))));
                _489 = 0;
                while(true) {
                  _491 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_489) + (int)(20)))];
                  _519 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_489) + (int)(36)))];
                  // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
                  // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
                  float3 _rndx_surfel_jitter_540 = RenoDXSurfelVoxelJitter(float3((((_326 - _484) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x) * _491.w) + _519.x, (((_327 - _484) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y) * _491.w) + _519.y, (((_328 - _484) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z) * _491.w) + _519.z), float2(_83, _84), _181, _frameNumber.x);
                  _529 = (int)(floor(_rndx_surfel_jitter_540.x));
                  _530 = (int)(floor(_rndx_surfel_jitter_540.y));
                  _531 = (int)(floor(_rndx_surfel_jitter_540.z));
                  // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
                  if (((((int)_529 >= (int)((int)(_491.x + -63.0f))) && ((int)_529 < (int)((int)(_491.x + 63.0f)))) && (((int)_530 >= (int)((int)(_491.y + -31.0f))) && ((int)_530 < (int)((int)(_491.y + 31.0f))))) && (((int)_531 >= (int)((int)(_491.z + -63.0f))) && ((int)_531 < (int)((int)(_491.z + 63.0f))))) {
                    _552 = (_529 & 127);
                    _553 = (_530 & 63);
                    _554 = (_531 & 127);
                    _555 = _489;
                  } else {
                    _544 = (int)(_489) + (int)(1);
                    if ((uint)_544 < (uint)8) {
                      _489 = _544;
                      continue;
                    } else {
                      _552 = -10000;
                      _553 = -10000;
                      _554 = -10000;
                      _555 = -10000;
                    }
                  }
                  if (!((uint)_555 > (uint)5)) {
                    if (_474 == 0) {
                      _561 = 0;
                      _562 = _482;
                      _563 = _481;
                      _564 = _480;
                      _565 = _479;
                      while(true) {
                        _574 = 0;
                        _575 = _562;
                        _576 = _563;
                        _577 = _564;
                        _578 = _565;
                        while(true) {
                          _585 = 0;
                          while(true) {
                            _586 = (int)(_585) + (int)(_552);
                            _587 = (int)(_574) + (int)(_553);
                            _588 = (int)(_561) + (int)(_554);
                            bool __branch_chain_584;
                            if (((uint)_587 > (uint)63) || ((uint)((int)(_586) | (int)(_588)) > (uint)127)) {
                              _606 = 0;
                              __branch_chain_584 = true;
                            } else {
                              _600 = (((uint)(__3__36__0__0__g_surfelIndicesVoxelsTextures.Load(int4(_586, _587, ((int)((uint)((uint)(_588)) + (uint)((uint)((int)((int)((uint)((uint)(_555)) * (uint)(130))) | (int)(1))))), 0)))).x) & 4194303;
                              if (!((_600 != 0) && ((uint)((int)(_600) + (int)(4)) < (uint)3145729))) {
                                _606 = _600;
                                __branch_chain_584 = true;
                              } else {
                                _612 = _586;
                                _613 = _587;
                                _614 = _588;
                                _615 = _555;
                                _616 = _600;
                                __branch_chain_584 = false;
                              }
                            }
                            if (__branch_chain_584) {
                              _607 = (int)(_585) + (int)(1);
                              if (((int)_607 < (int)2) && (_606 == 0)) {
                                _585 = _607;
                                continue;
                              } else {
                                _612 = _578;
                                _613 = _577;
                                _614 = _576;
                                _615 = _575;
                                _616 = _606;
                              }
                            }
                            _617 = (int)(_574) + (int)(1);
                            if (((int)_617 < (int)2) && (_616 == 0)) {
                              _574 = _617;
                              _575 = _615;
                              _576 = _614;
                              _577 = _613;
                              _578 = _612;
                              __loop_jump_target = 573;
                              break;
                            }
                            while(true) {
                              _580 = (int)(_561) + (int)(1);
                              if (((int)_580 < (int)2) && (_616 == 0)) {
                                _561 = _580;
                                _562 = _615;
                                _563 = _614;
                                _564 = _613;
                                _565 = _612;
                                __loop_jump_target = 560;
                                break;
                              }
                              while(true) {
                                _568 = _615;
                                _569 = _614;
                                _570 = _613;
                                _571 = _612;
                                break;
                              }
                              break;
                            }
                            if (__loop_jump_target != -1) {
                              break;
                            }
                            break;
                          }
                          if (__loop_jump_target == 573) {
                            __loop_jump_target = -1;
                            continue;
                          }
                          if (__loop_jump_target != -1) {
                            break;
                          }
                          break;
                        }
                        if (__loop_jump_target == 560) {
                          __loop_jump_target = -1;
                          continue;
                        }
                        if (__loop_jump_target != -1) {
                          break;
                        }
                        break;
                      }
                    } else {
                      _568 = _482;
                      _569 = _481;
                      _570 = _480;
                      _571 = _479;
                    }
                    if ((uint)_568 < (uint)6) {
                      _622 = (uint)((uint)(_568)) * (uint)(130);
                      _628 = (((uint)(__3__36__0__0__g_surfelIndicesVoxelsTextures.Load(int4(_571, _570, ((int)((uint)((uint)((int)(_622) | (int)(1))) + (uint)((uint)(_569)))), 0)))).x) & 4194303;
                      if ((_628 != 0) && ((uint)((int)(_628) + (int)(4)) < (uint)3145729)) {
                        _635 = (uint)(1) << (_568 & 31);
                        _637 = ((float)((int)(_635))) * __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x;
                        _639 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_568)) + (uint)(20)))];
                        _675 = 0.0f;
                        _676 = 0.0f;
                        _677 = 0.0f;
                        _678 = _239;
                        _679 = _240;
                        _680 = _241;
                        _681 = 0.0f;
                        _682 = 0;
                        while(true) {
                          _684 = (int)((int)(_628) + (int)(-1)) + (int)(_682);
                          _687 = __3__37__0__0__g_surfelDataBuffer[_684]._baseColor;
                          _689 = __3__37__0__0__g_surfelDataBuffer[_684]._normal;
                          _692 = __3__37__0__0__g_surfelDataBuffer[_684]._radius;
                          if (!(_687 == 0)) {
                            _695 = __3__37__0__0__g_surfelDataBuffer[_684]._radiance.z;
                            _696 = __3__37__0__0__g_surfelDataBuffer[_684]._radiance.y;
                            _697 = __3__37__0__0__g_surfelDataBuffer[_684]._radiance.x;
                            _703 = (float)((uint)((uint)(_687 & 255)));
                            _704 = (float)((uint)((uint)(((uint)((uint)(_687)) >> 8) & 255)));
                            _705 = (float)((uint)((uint)(((uint)((uint)(_687)) >> 16) & 255)));
                            _730 = select(((_703 * 0.003921569f) < 0.04045f), (_703 * 0.000303527f), exp2(log2((_703 * 0.003717127f) + 0.052132703f) * 2.4f));
                            _731 = select(((_704 * 0.003921569f) < 0.04045f), (_704 * 0.000303527f), exp2(log2((_704 * 0.003717127f) + 0.052132703f) * 2.4f));
                            _732 = select(((_705 * 0.003921569f) < 0.04045f), (_705 * 0.000303527f), exp2(log2((_705 * 0.003717127f) + 0.052132703f) * 2.4f));
                            _744 = (((float)((uint)((uint)(_689 & 255)))) * 0.007874016f) + -1.0f;
                            _745 = (((float)((uint)((uint)(((uint)((uint)(_689)) >> 8) & 255)))) * 0.007874016f) + -1.0f;
                            _746 = (((float)((uint)((uint)(((uint)((uint)(_689)) >> 16) & 255)))) * 0.007874016f) + -1.0f;
                            _748 = rsqrt(dot(float3(_744, _745, _746), float3(_744, _745, _746)));  // [sem: invLength]
                            _750 = ((_689 & 16777215) == 0);
                            _754 = (_637 * 0.0019607844f) * ((float)((uint16_t)((int16_t)(_692 & 255))));
                            _770 = (((((float)((uint)((uint)((uint)((uint)(_687)) >> 24)))) * 0.003937008f) + -0.5f) * _637) + ((((_639.x + -63.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_571)) + (uint)(64)) - (uint)((uint)((int)(_639.x))))) & 127)))) * _637) - _viewPos.x);
                            _771 = (((((float)((uint)((uint)((uint)((uint)(_689)) >> 24)))) * 0.003937008f) + -0.5f) * _637) + ((((_639.y + -31.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_570)) + (uint)(32)) - (uint)((uint)((int)(_639.y))))) & 63)))) * _637) - _viewPos.y);
                            _772 = (((((float)((uint16_t)((int16_t)((uint16_t)(_692) >> 8)))) * 0.003937008f) + -0.5f) * _637) + ((((_639.z + -63.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_569)) + (uint)(64)) - (uint)((uint)((int)(_639.z))))) & 127)))) * _637) - _viewPos.z);
                            if (!((((_697 < 0.0h) || ((_730 > 1.1f) || (_730 < 0.0f))) || ((_696 < 0.0h) || ((_731 > 1.1f) || (_731 < 0.0f)))) || ((_695 < 0.0h) || ((_732 > 1.1f) || (_732 < 0.0f))))) {
                              _806 = -0.0f - min(0.0f, (-0.0f - float(_697)));
                              _807 = -0.0f - min(0.0f, (-0.0f - float(_696)));
                              _808 = -0.0f - min(0.0f, (-0.0f - float(_695)));
                              _826 = (_223.w == 0.0f);  // [sem: _3__36__0__0__g_raytracingNormal_load_derived]
                              _827 = select(_826, _316, _678);
                              _828 = select(_826, _317, _679);
                              _829 = select(_826, _318, _680);
                              _832 = ((-0.0f - _166) - _244) + _770;
                              _835 = ((-0.0f - _167) - _245) + _771;
                              _838 = ((-0.0f - _168) - _246) + _772;
                              _839 = dot(float3(_832, _835, _838), float3(_827, _828, _829));
                              _843 = _832 - (_839 * _827);
                              _844 = _835 - (_839 * _828);
                              _845 = _838 - (_839 * _829);
                              _871 = 1.0f / ((float)((uint)((uint)(_635))));
                              _875 = frac(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.z * _772) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z) * _871);
                              _900 = select(((int)_568 > (int)5), 1.0f, ((saturate((saturate(dot(float3(_316, _317, _318), float3(select(_750, _316, (_748 * _744)), select(_750, _317, (_748 * _745)), select(_750, _318, (_748 * _746))))) + -0.03125f) * 1.032258f) * ((float)((bool)(dot(float3(_843, _844, _845), float3(_843, _844, _845)) < ((_754 * _754) * 64.0f))))) * ((float)((bool)(((__3__36__0__1__g_signedDistanceVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3((((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.x * _770) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x) * _871), (((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.y * _771) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y) * _871), (((((float)((uint)((uint)(_622)))) + 1.0f) + ((select((_875 < 0.0f), 1.0f, 0.0f) + _875) * 128.0f)) * 0.00096153846f)), 0.0f)).x) > ((_637 * 0.25f) * (saturate((dot(float3(_806, _807, _808), float3(0.212671f, 0.71516f, 0.072169f)) * 0.0001f) / _exposure3.w) + 1.0f)))))));
                              _904 = (!(_217.w > 0.0f)) || ((_687 & 16777215) == 16777215);
                              _914 = ((select(_904, (((_731 * 0.33951f) + (_730 * 0.61312f)) + (_732 * 0.04737f)), _217.x) * _806) * _900) + _675;
                              _915 = ((select(_904, (((_731 * 0.91636f) + (_730 * 0.0702f)) + (_732 * 0.01345f)), _217.y) * _807) * _900) + _676;
                              _916 = ((select(_904, (((_731 * 0.10958f) + (_730 * 0.02062f)) + (_732 * 0.8698f)), _217.z) * _808) * _900) + _677;
                              _917 = _900 + _681;
                              _918 = (int)(_682) + (int)(1);
                              if ((uint)_918 < (uint)4) {
                                _675 = _914;
                                _676 = _915;
                                _677 = _916;
                                _678 = _827;
                                _679 = _828;
                                _680 = _829;
                                _681 = _917;
                                _682 = _918;
                                continue;
                              } else {
                                _921 = _914;
                                _922 = _915;
                                _923 = _916;
                                _924 = _917;
                              }
                            } else {
                              _921 = _675;
                              _922 = _676;
                              _923 = _677;
                              _924 = _681;
                            }
                          } else {
                            _921 = _675;
                            _922 = _676;
                            _923 = _677;
                            _924 = _681;
                          }
                          if (_924 > 0.0f) {
                            _927 = 1.0f / _924;
                            _941 = (-0.0f - min(0.0f, (-0.0f - (_921 * _927))));
                            _942 = (-0.0f - min(0.0f, (-0.0f - (_922 * _927))));
                            _943 = (-0.0f - min(0.0f, (-0.0f - (_923 * _927))));
                          } else {
                            _941 = _921;
                            _942 = _922;
                            _943 = _923;
                          }
                          break;
                        }
                      } else {
                        _941 = 0.0f;
                        _942 = 0.0f;
                        _943 = 0.0f;
                      }
                    } else {
                      _941 = 0.0f;
                      _942 = 0.0f;
                      _943 = 0.0f;
                    }
                  } else {
                    _941 = 0.0f;
                    _942 = 0.0f;
                    _943 = 0.0f;
                  }
                  break;
                }
              } else {
                _941 = 0.0f;
                _942 = 0.0f;
                _943 = 0.0f;
              }
              _947 = max(1e-06f, (_exposure3.w * 0.001f));
              _948 = max(_947, _941);
              _949 = max(_947, _942);
              _950 = max(_947, _943);
              _953 = dot(float3(_948, _949, _950), float3(0.212671f, 0.71516f, 0.072169f));
              _954 = min((max(0.0005f, _exposure3.w) * 512.0f), _953);
              _958 = max(1e-09f, _953);
              _963 = ((_954 * _948) / _958);
              _964 = ((_954 * _949) / _958);
              _965 = ((_954 * _950) / _958);
              break;
            }
          } else {
            _963 = 0.0f;
            _964 = 0.0f;
            _965 = 0.0f;
          }
          if (saturate(_223.w) == 0.0f) {
            _979 = (exp2((saturate(saturate(_217.w)) * 20.0f) + -8.0f) + -0.00390625f) * (1.0f / (((_211 * _211) * 0.1f) + 1.0f));
            _987 = ((_979 * _217.x) + _963);
            _988 = ((_979 * _217.y) + _964);
            _989 = ((_979 * _217.z) + _965);
          } else {
            _987 = _963;
            _988 = _964;
            _989 = _965;
          }
          _996 = _239;
          _997 = _240;
          _998 = _241;
          _999 = _223.w;
          _1000 = _217.x;
          _1001 = _217.y;
          _1002 = _217.z;
          _1003 = _217.w;
          _1004 = _243;
          _1005 = (_renderParams2.y * _987);
          _1006 = (_renderParams2.y * _988);
          _1007 = (_renderParams2.y * _989);
          _1008 = 1.0f;
          _1009 = _211;
        } else {
          _996 = _239;
          _997 = _240;
          _998 = _241;
          _999 = _223.w;
          _1000 = _217.x;
          _1001 = _217.y;
          _1002 = _217.z;
          _1003 = _217.w;
          _1004 = _243;
          _1005 = 0.0f;
          _1006 = 0.0f;
          _1007 = 0.0f;
          _1008 = 1.0f;
          _1009 = _211;
        }
        break;
      }
      break;
    }
  } else {
    _996 = 0.0f;
    _997 = 0.0f;
    _998 = 0.0f;
    _999 = 0.0f;
    _1000 = 0.0f;
    _1001 = 0.0f;
    _1002 = 0.0f;
    _1003 = 0.0f;
    _1004 = 0;
    _1005 = 0.0f;
    _1006 = 0.0f;
    _1007 = 0.0f;
    _1008 = 0.0f;
    _1009 = 0.0f;
  }
  _1011 = (_1009 > 0.0f);
  if ((_171 > (_lightingParams.z * 0.875f)) && (!_1011)) {
    _1024 = (_171 < (__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x * 11585.126f));
  } else {
    _1024 = false;
  }
  _1035 = ((_1009 * _207) + _166) + _diffViewPosAccurate.x;
  _1036 = ((_1009 * _208) + _167) + _diffViewPosAccurate.y;
  _1037 = ((_1009 * _209) + _168) + _diffViewPosAccurate.z;
  _1073 = mad((_viewProjRelativePrev[3].z), _1037, mad((_viewProjRelativePrev[3].y), _1036, ((_viewProjRelativePrev[3].x) * _1035))) + (_viewProjRelativePrev[3].w);
  _1076 = (mad((_viewProjRelativePrev[2].z), _1037, mad((_viewProjRelativePrev[2].y), _1036, ((_viewProjRelativePrev[2].x) * _1035))) + (_viewProjRelativePrev[2].w)) / _1073;
  _1079 = (((mad((_viewProjRelativePrev[0].z), _1037, mad((_viewProjRelativePrev[0].y), _1036, ((_viewProjRelativePrev[0].x) * _1035))) + (_viewProjRelativePrev[0].w)) / _1073) * 0.5f) + 0.5f;
  _1080 = 0.5f - (((mad((_viewProjRelativePrev[1].z), _1037, mad((_viewProjRelativePrev[1].y), _1036, ((_viewProjRelativePrev[1].x) * _1035))) + (_viewProjRelativePrev[1].w)) / _1073) * 0.5f);
  if (_210) {
    if (_1011) {
      _1098 = (int)(_1079 * _bufferSizeAndInvSize.x);
      _1099 = (int)(_1080 * _bufferSizeAndInvSize.y);
      _1107 = _nearFarProj.x / max(1e-07f, (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaquePrev.Load(int3(_1098, _1099, 0)))).x) & 16777215)))) * 5.960465e-08f));
      if ((_1076 > 0.0f) && (((_1079 >= 0.0f) && (_1079 <= 1.0f)) && ((_1080 >= 0.0f) && (_1080 <= 1.0f)))) {
        if (((_1107 - dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z))) > 0.0f) && (abs(_1107 - _1073) < max(0.5f, (_1073 * 0.05f)))) {
          _1134 = __3__36__0__0__g_sceneColor.SampleLevel(__3__40__0__0__g_samplerClamp, float2(_1079, _1080), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
          if (!(!(_1134.w >= 0.0f))) {
            _1145 = __3__36__0__0__g_sceneNormal.Load(int3(_1098, _1099, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
            _1161 = min(1.0f, ((((float)((uint)((uint)(_1145.x & 1023)))) * 0.0019569471f) + -1.0f));
            _1162 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1145.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));
            _1163 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1145.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));
            _1165 = rsqrt(dot(float3(_1161, _1162, _1163), float3(_1161, _1162, _1163)));  // [sem: invLength]
            _1166 = _1165 * _1161;
            _1167 = _1165 * _1162;
            _1168 = _1165 * _1163;
            _1174 = select((dot(float3((-0.0f - _207), (-0.0f - _208), (-0.0f - _209)), float3(_1166, _1167, _1168)) > 0.2f), 1.0f, 0.0f);
            _1176 = saturate(_171 * 0.01f);  // [sem: expr_sat]
            _1184 = (float)((bool)(abs(_nearFarProj.x - _1107) < (_1107 * 0.5f)));
            _1189 = _1166;
            _1190 = _1167;
            _1191 = _1168;
            _1192 = 0.8f;
            _1193 = _renderParams2.x * _renderParams2.x;
            _1194 = ((_1174 - (_1174 * _1176)) + _1176) * _1193;
            _1203 = ((_1009 * 0.9999f) * _renderParams2.x);
            _1204 = _1189;
            _1205 = _1190;
            _1206 = _1191;
            _1207 = _1192;
            _1208 = ((_1194 * min(10000.0f, _1134.x)) * _1184);
            _1209 = ((_1194 * min(10000.0f, _1134.y)) * _1184);
            _1210 = ((_1194 * min(10000.0f, _1134.z)) * _1184);
            _1211 = _1193;
            _1212 = 1;
          } else {
            _1203 = _1009;
            _1204 = _996;
            _1205 = _997;
            _1206 = _998;
            _1207 = _999;
            _1208 = 0.0f;
            _1209 = 0.0f;
            _1210 = 0.0f;
            _1211 = 0.0f;
            _1212 = 0;
          }
        } else {
          _1203 = _1009;
          _1204 = _996;
          _1205 = _997;
          _1206 = _998;
          _1207 = _999;
          _1208 = 0.0f;
          _1209 = 0.0f;
          _1210 = 0.0f;
          _1211 = 0.0f;
          _1212 = 0;
        }
      } else {
        _1203 = _1009;
        _1204 = _996;
        _1205 = _997;
        _1206 = _998;
        _1207 = _999;
        _1208 = 0.0f;
        _1209 = 0.0f;
        _1210 = 0.0f;
        _1211 = 0.0f;
        _1212 = 0;
      }
    } else {
      _1203 = _1009;
      _1204 = _996;
      _1205 = _997;
      _1206 = _998;
      _1207 = _999;
      _1208 = 0.0f;
      _1209 = 0.0f;
      _1210 = 0.0f;
      _1211 = 0.0f;
      _1212 = 0;
    }
  } else {
    if (_1011 && ((_1076 > 0.0f) && (((_1079 >= 0.0f) && (_1079 <= 1.0f)) && ((_1080 >= 0.0f) && (_1080 <= 1.0f))))) {
      _1098 = (int)(_1079 * _bufferSizeAndInvSize.x);
      _1099 = (int)(_1080 * _bufferSizeAndInvSize.y);
      _1107 = _nearFarProj.x / max(1e-07f, (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaquePrev.Load(int3(_1098, _1099, 0)))).x) & 16777215)))) * 5.960465e-08f));
      if ((_1076 > 0.0f) && (((_1079 >= 0.0f) && (_1079 <= 1.0f)) && ((_1080 >= 0.0f) && (_1080 <= 1.0f)))) {
        if (((_1107 - dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z))) > 0.0f) && (abs(_1107 - _1073) < max(0.5f, (_1073 * 0.05f)))) {
          _1134 = __3__36__0__0__g_sceneColor.SampleLevel(__3__40__0__0__g_samplerClamp, float2(_1079, _1080), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
          if (!(!(_1134.w >= 0.0f))) {
            _1145 = __3__36__0__0__g_sceneNormal.Load(int3(_1098, _1099, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
            _1161 = min(1.0f, ((((float)((uint)((uint)(_1145.x & 1023)))) * 0.0019569471f) + -1.0f));
            _1162 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1145.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));
            _1163 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1145.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));
            _1165 = rsqrt(dot(float3(_1161, _1162, _1163), float3(_1161, _1162, _1163)));  // [sem: invLength]
            _1166 = _1165 * _1161;
            _1167 = _1165 * _1162;
            _1168 = _1165 * _1163;
            _1174 = select((dot(float3((-0.0f - _207), (-0.0f - _208), (-0.0f - _209)), float3(_1166, _1167, _1168)) > 0.2f), 1.0f, 0.0f);
            _1176 = saturate(_171 * 0.01f);  // [sem: expr_sat]
            _1184 = (float)((bool)(abs(_nearFarProj.x - _1107) < (_1107 * 0.5f)));
            _1189 = _996;
            _1190 = _997;
            _1191 = _998;
            _1192 = _999;
            _1193 = _renderParams2.x * _renderParams2.x;
            _1194 = ((_1174 - (_1174 * _1176)) + _1176) * _1193;
            _1203 = ((_1009 * 0.9999f) * _renderParams2.x);
            _1204 = _1189;
            _1205 = _1190;
            _1206 = _1191;
            _1207 = _1192;
            _1208 = ((_1194 * min(10000.0f, _1134.x)) * _1184);
            _1209 = ((_1194 * min(10000.0f, _1134.y)) * _1184);
            _1210 = ((_1194 * min(10000.0f, _1134.z)) * _1184);
            _1211 = _1193;
            _1212 = 1;
          } else {
            _1203 = _1009;
            _1204 = _996;
            _1205 = _997;
            _1206 = _998;
            _1207 = _999;
            _1208 = 0.0f;
            _1209 = 0.0f;
            _1210 = 0.0f;
            _1211 = 0.0f;
            _1212 = 0;
          }
        } else {
          _1203 = _1009;
          _1204 = _996;
          _1205 = _997;
          _1206 = _998;
          _1207 = _999;
          _1208 = 0.0f;
          _1209 = 0.0f;
          _1210 = 0.0f;
          _1211 = 0.0f;
          _1212 = 0;
        }
      } else {
        _1203 = _1009;
        _1204 = _996;
        _1205 = _997;
        _1206 = _998;
        _1207 = _999;
        _1208 = 0.0f;
        _1209 = 0.0f;
        _1210 = 0.0f;
        _1211 = 0.0f;
        _1212 = 0;
      }
    } else {
      _1203 = _1009;
      _1204 = _996;
      _1205 = _997;
      _1206 = _998;
      _1207 = _999;
      _1208 = 0.0f;
      _1209 = 0.0f;
      _1210 = 0.0f;
      _1211 = 0.0f;
      _1212 = 0;
    }
  }
  _1214 = 0;
  while(true) {
    _1216 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1214) + (int)(20)))];
    _1244 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1214) + (int)(36)))];
    // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
    // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
    float3 _rndx_surfel_jitter_1262 = RenoDXSurfelVoxelJitter(float3(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x + _166) * _1216.w) + _1244.x, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y + _167) * _1216.w) + _1244.y, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z + _168) * _1216.w) + _1244.z), float2(_83, _84), _181, _frameNumber.x);
    _1254 = (int)(floor(_rndx_surfel_jitter_1262.x));
    _1255 = (int)(floor(_rndx_surfel_jitter_1262.y));
    _1256 = (int)(floor(_rndx_surfel_jitter_1262.z));
    // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
    if (((((int)_1254 >= (int)((int)(_1216.x + -63.0f))) && ((int)_1254 < (int)((int)(_1216.x + 63.0f)))) && (((int)_1255 >= (int)((int)(_1216.y + -31.0f))) && ((int)_1255 < (int)((int)(_1216.y + 31.0f))))) && (((int)_1256 >= (int)((int)(_1216.z + -63.0f))) && ((int)_1256 < (int)((int)(_1216.z + 63.0f))))) {
      _1275 = (_1254 & 127);
      _1276 = _1214;
    } else {
      _1269 = (int)(_1214) + (int)(1);
      if ((uint)_1269 < (uint)8) {
        _1214 = _1269;
        continue;
      } else {
        _1275 = -10000;
        _1276 = -10000;
      }
    }
    if (!(_1275 == -10000)) {
      _1283 = ((float)((int)((int)((uint)(1) << (_1276 & 31)))));
    } else {
      _1283 = 1.0f;
    }
    _1289 = select(_198, (((frac(frac(dot(float2(((_181 * 32.665f) + _83), ((_181 * 11.815f) + _84)), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 2.0f) * _1283) * __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x), 0.0f);
    if (_1024) {
      _1291 = _lightingParams.z * 1.3434899f;
      _1292 = -0.0f - _1291;
      if (((_168 > _1292) && (_168 < _1291)) && (((_166 > _1292) && (_166 < _1291)) && ((_167 > _1292) && (_167 < _1291)))) {
        _1305 = 1.0f / _207;
        _1306 = 1.0f / _208;
        _1307 = 1.0f / _209;
        _1311 = _1305 * (_1292 - _166);
        _1312 = _1306 * (_1292 - _167);
        _1313 = _1307 * (_1292 - _168);
        _1317 = _1305 * (_1291 - _166);
        _1318 = _1306 * (_1291 - _167);
        _1319 = _1307 * (_1291 - _168);
        _1329 = min(min(max(_1311, _1317), max(_1312, _1318)), max(_1313, _1319));
        if ((_1329 > 0.0f) && ((_1329 >= 0.0f) && (max(max(min(_1311, _1317), min(_1312, _1318)), min(_1313, _1319)) <= _1329))) {
          _1343 = _1329;
          _1344 = ((_1329 * _207) + _166);
          _1345 = ((_1329 * _208) + _167);
          _1346 = ((_1329 * _209) + _168);
        } else {
          _1343 = 0.0f;
          _1344 = _166;
          _1345 = _167;
          _1346 = _168;
        }
      } else {
        _1343 = 0.0f;
        _1344 = _166;
        _1345 = _167;
        _1346 = _168;
      }
      _1350 = select(((_1203 > 0.0f) && (_1211 >= 1.0f)), _1203, 256.0f);
      _1352 = 0;
      while(true) {
        _1354 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1352) + (int)(20)))];
        _1382 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1352) + (int)(36)))];
        // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
        // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
        float3 _rndx_surfel_jitter_1400 = RenoDXSurfelVoxelJitter(float3(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x + _1344) * _1354.w) + _1382.x, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y + _1345) * _1354.w) + _1382.y, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z + _1346) * _1354.w) + _1382.z), float2(_83, _84), _181, _frameNumber.x);
        _1392 = (int)(floor(_rndx_surfel_jitter_1400.x));
        _1393 = (int)(floor(_rndx_surfel_jitter_1400.y));
        _1394 = (int)(floor(_rndx_surfel_jitter_1400.z));
        // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
        if (!(((((int)_1392 >= (int)((int)(_1354.x + -63.0f))) && ((int)_1392 < (int)((int)(_1354.x + 63.0f)))) && (((int)_1393 >= (int)((int)(_1354.y + -31.0f))) && ((int)_1393 < (int)((int)(_1354.y + 31.0f))))) && (((int)_1394 >= (int)((int)(_1354.z + -63.0f))) && ((int)_1394 < (int)((int)(_1354.z + 63.0f)))))) {
          _1407 = (int)(_1352) + (int)(1);
          if ((uint)_1407 < (uint)8) {
            _1352 = _1407;
            continue;
          } else {
            _1410 = -10000;
          }
        } else {
          _1410 = _1352;
        }
        if (!((_1410 == -10000) || ((int)_1410 > (int)4))) {
          _1420 = _1344 + (_1289 * _207);
          _1421 = _1345 + (_1289 * _208);
          _1422 = _1346 + (_1289 * _209);
          _1426 = (_207 == 0.0f);
          _1427 = (_208 == 0.0f);
          _1428 = (_209 == 0.0f);
          _1429 = select(_1426, 0.0f, (1.0f / _207));
          _1430 = select(_1427, 0.0f, (1.0f / _208));
          _1431 = select(_1428, 0.0f, (1.0f / _209));
          _1432 = (_207 > 0.0f);
          _1433 = (_208 > 0.0f);
          _1434 = (_209 > 0.0f);
          if (_1350 > 0.0f) {
            _1447 = 0;
            _1448 = 0.0f;
            _1449 = 0.0f;
            _1450 = _1422;
            _1451 = _1421;
            _1452 = _1420;
            while(true) {
              _1454 = 0;
              while(true) {
                _1456 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1454) + (int)(20)))];
                _1475 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1454) + (int)(36)))];
                _1479 = ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x + _1452) * _1456.w) + _1475.x;
                _1480 = ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y + _1451) * _1456.w) + _1475.y;
                _1481 = ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z + _1450) * _1456.w) + _1475.z;
                if (!((_1481 >= (_1456.z + -63.0f)) && ((_1479 >= (_1456.x + -63.0f)) && (_1480 >= (_1456.y + -31.0f)))) || (((_1481 >= (_1456.z + -63.0f)) && ((_1479 >= (_1456.x + -63.0f)) && (_1480 >= (_1456.y + -31.0f)))) && (!((_1481 < (_1456.z + 63.0f)) && ((_1479 < (_1456.x + 63.0f)) && (_1480 < (_1456.y + 31.0f))))))) {
                  _1497 = (int)(_1454) + (int)(1);
                  if ((int)_1497 < (int)8) {
                    _1454 = _1497;
                    continue;
                  } else {
                    _1697 = _1449;
                    _1698 = _1450;
                    _1699 = _1451;
                    _1700 = _1452;
                    _1701 = _1448;
                    _1702 = -10000.0f;
                  }
                } else {
                  if (_1454 == -10000) {
                    _1691 = _1449;
                    _1692 = _1450;
                    _1693 = _1451;
                    _1694 = _1452;
                    _1695 = _1448;
                    _1697 = _1691;
                    _1698 = _1692;
                    _1699 = _1693;
                    _1700 = _1694;
                    _1701 = _1695;
                    _1702 = -10000.0f;
                  } else {
                    _1504 = (float)((int)((int)((uint)(1) << (_1454 & 31))));
                    _1505 = _1504 * __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x;
                    _1506 = 1.0f / _1504;
                    _1507 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.y * 0.0078125f;
                    _1516 = _1506 * ((_1452 * _1507) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x);
                    _1517 = _1506 * (((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.y * 0.015625f) * _1451) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y);
                    _1518 = _1506 * ((_1450 * _1507) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z);
                    _1519 = _1516 * 64.0f;
                    _1520 = _1517 * 32.0f;
                    _1521 = _1518 * 64.0f;
                    _1525 = (int)(floor(_1519));
                    _1526 = (int)(floor(_1520));
                    _1527 = (int)(floor(_1521));
                    // [sem: _3__36__0__0__g_axisAlignedDistance_load]
                    _1534 = __3__36__0__0__g_axisAlignedDistanceTextures.Load(int4((_1525 & 63), (_1526 & 31), ((int)(_1527 & 63) | (int)((int)(_1454) << 6)), 0));
                    _1551 = saturate(((float)((uint)((uint)((uint)((uint)(_1534.w)) >> 2)))) * 0.015873017f);  // [sem: expr_sat]
                    _1574 = _1519 - ((float)((int)(_1525)));
                    _1575 = _1520 - ((float)((int)(_1526)));
                    _1576 = _1521 - ((float)((int)(_1527)));
                    _1607 = max(((_1505 * 0.5f) * min(min(select(_1426, 999999.0f, ((select(_1432, 1.0f, 0.0f) - frac(_1516 * 256.0f)) * _1429)), select(_1427, 999999.0f, ((select(_1433, 1.0f, 0.0f) - frac(_1517 * 128.0f)) * _1430))), select(_1428, 999999.0f, ((select(_1434, 1.0f, 0.0f) - frac(_1518 * 256.0f)) * _1431)))), ((_1505 * 2.0f) * min(min(select(_1426, 999999.0f, (select(_1432, ((0.01f - _1574) + ((float)((uint)((uint)(((uint)((uint)(_1534.x)) >> 4) & 15))))), ((0.99f - _1574) - ((float)((uint)((uint)(_1534.x & 15)))))) * _1429)), select(_1427, 999999.0f, (select(_1433, ((0.01f - _1575) + ((float)((uint)((uint)(((uint)((uint)(_1534.y)) >> 4) & 15))))), ((0.99f - _1575) - ((float)((uint)((uint)(_1534.y & 15)))))) * _1430))), select(_1428, 999999.0f, (select(_1434, ((0.01f - _1576) + ((float)((uint)((uint)(((uint)((uint)(_1534.z)) >> 4) & 15))))), ((0.99f - _1576) - ((float)((uint)((uint)(_1534.z & 15)))))) * _1431)))));
                    _1609 = (float)((bool)(_1551 > 0.0f));
                    if (((uint)_1447 < (uint)16) || (_1449 < min(32.0f, (_1505 * 32.0f)))) {
                      _1616 = frac(_1518);
                      // [sem: _3__36__0__1__g_signedDistanceVoxels_sampleLod]
                      _1628 = __3__36__0__1__g_signedDistanceVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1516, _1517, (((((float)((uint)((uint)((uint)(_1454)) * (uint)(130)))) + 1.0f) + ((select((_1616 < 0.0f), 1.0f, 0.0f) + _1616) * 128.0f)) * 0.00096153846f)), 0.0f);
                      _1634 = _1449 * 0.01f;
                      _1635 = 1.0f / _1505;
                      _1651 = (_1628.x + ((_171 * _171) * 0.0002f)) / (((max(((_1505 * 1.06066f) * saturate((_1449 * 0.5f) + 0.5f)), _1634) - _1634) * saturate(((max(1.0f, (_1635 * 0.5f)) * _1635) * min(_1449, max(0.0f, (_1350 - _1449)))) + -1.0f)) + _1634);
                      _1657 = saturate((saturate(1.0f - (_1651 * _1651)) * _1609) + _1448);  // [sem: expr_sat]
                      if (!(((int)_1454 > (int)2) || (_1628.x > _1505))) {
                        _1671 = _1657;  // [sem: expr_sat]
                        _1672 = min(_1607, _1628.x);
                      } else {
                        _1671 = _1657;  // [sem: expr_sat]
                        _1672 = _1607;
                      }
                    } else {
                      if (!((_1534.w & 1) == 0)) {
                        _1671 = saturate((_1609 * 0.5f) + _1448);  // [sem: expr_sat]
                        _1672 = _1607;
                      } else {
                        _1671 = _1448;  // [sem: expr_sat]
                        _1672 = _1607;
                      }
                    }
                    if (!(_1671 >= 0.5f)) {
                      _1677 = max(_1672, (__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x * 0.05f));
                      _1678 = _1677 + _1449;
                      _1682 = (_1677 * _207) + _1452;
                      _1683 = (_1677 * _208) + _1451;
                      _1684 = (_1677 * _209) + _1450;
                      _1685 = (int)(_1447) + (int)(1);
                      if (((uint)_1685 < (uint)192) && (_1678 < _1350)) {
                        _1447 = _1685;
                        _1448 = _1671;
                        _1449 = _1678;
                        _1450 = _1684;
                        _1451 = _1683;
                        _1452 = _1682;
                        __loop_jump_target = 1446;
                        break;
                      } else {
                        _1691 = _1678;
                        _1692 = _1684;
                        _1693 = _1683;
                        _1694 = _1682;
                        _1695 = _1671;
                        _1697 = _1691;
                        _1698 = _1692;
                        _1699 = _1693;
                        _1700 = _1694;
                        _1701 = _1695;
                        _1702 = -10000.0f;
                      }
                    } else {
                      _1697 = _1449;
                      _1698 = _1450;
                      _1699 = _1451;
                      _1700 = _1452;
                      _1701 = _1551;
                      _1702 = ((float)((int)(_1454)));
                    }
                  }
                }
                break;
              }
              if (__loop_jump_target == 1446) {
                __loop_jump_target = -1;
                continue;
              }
              if (__loop_jump_target != -1) {
                break;
              }
              break;
            }
          } else {
            _1697 = 0.0f;
            _1698 = _1422;
            _1699 = _1421;
            _1700 = _1420;
            _1701 = 0.0f;
            _1702 = -10000.0f;
          }
          _1703 = (int)(_1702);
          if ((uint)_1703 < (uint)8) {
            _1706 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x * 0.5f;
            _1710 = _1700 - (_1706 * _207);
            _1711 = _1699 - (_1706 * _208);
            _1712 = _1698 - (_1706 * _209);
            if ((int)_1703 < (int)6) {
              _1719 = 0;
              while(true) {
                _1721 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1719) + (int)(20)))];
                _1749 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1719) + (int)(36)))];
                // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
                // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
                float3 _rndx_surfel_jitter_1767 = RenoDXSurfelVoxelJitter(float3(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x + _1710) * _1721.w) + _1749.x, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y + _1711) * _1721.w) + _1749.y, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z + _1712) * _1721.w) + _1749.z), float2(_83, _84), _181, _frameNumber.x);
                _1759 = (int)(floor(_rndx_surfel_jitter_1767.x));
                _1760 = (int)(floor(_rndx_surfel_jitter_1767.y));
                _1761 = (int)(floor(_rndx_surfel_jitter_1767.z));
                // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
                if (((((int)_1759 >= (int)((int)(_1721.x + -63.0f))) && ((int)_1759 < (int)((int)(_1721.x + 63.0f)))) && (((int)_1760 >= (int)((int)(_1721.y + -31.0f))) && ((int)_1760 < (int)((int)(_1721.y + 31.0f))))) && (((int)_1761 >= (int)((int)(_1721.z + -63.0f))) && ((int)_1761 < (int)((int)(_1721.z + 63.0f))))) {
                  _1782 = (_1759 & 127);
                  _1783 = (_1760 & 63);
                  _1784 = (_1761 & 127);
                  _1785 = _1719;
                } else {
                  _1774 = (int)(_1719) + (int)(1);
                  if ((uint)_1774 < (uint)8) {
                    _1719 = _1774;
                    continue;
                  } else {
                    _1782 = -10000;
                    _1783 = -10000;
                    _1784 = -10000;
                    _1785 = -10000;
                  }
                }
                if (!((uint)_1785 > (uint)5)) {
                  _1797 = (((uint)(__3__36__0__0__g_surfelIndicesVoxelsTextures.Load(int4(_1782, _1783, ((int)((uint)((uint)((int)((int)((uint)((uint)(_1785)) * (uint)(130))) | (int)(1))) + (uint)((uint)(_1784)))), 0)))).x) & 4194303;
                  _1801 = (_1797 != 0) && ((uint)((int)(_1797) + (int)(4)) < (uint)3145729);
                  _1802 = select(_1801, _1782, -10000);
                  _1803 = select(_1801, _1783, -10000);
                  _1804 = select(_1801, _1784, -10000);
                  _1805 = select(_1801, _1785, -10000);
                  _1806 = _1706 * ((float)((int)((int)((uint)(1) << (_1785 & 31)))));
                  _1811 = 0;
                  while(true) {
                    _1813 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1811) + (int)(20)))];
                    _1841 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1811) + (int)(36)))];
                    // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
                    // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
                    float3 _rndx_surfel_jitter_1859 = RenoDXSurfelVoxelJitter(float3((((_1710 - _1806) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x) * _1813.w) + _1841.x, (((_1711 - _1806) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y) * _1813.w) + _1841.y, (((_1712 - _1806) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z) * _1813.w) + _1841.z), float2(_83, _84), _181, _frameNumber.x);
                    _1851 = (int)(floor(_rndx_surfel_jitter_1859.x));
                    _1852 = (int)(floor(_rndx_surfel_jitter_1859.y));
                    _1853 = (int)(floor(_rndx_surfel_jitter_1859.z));
                    // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
                    if (((((int)_1851 >= (int)((int)(_1813.x + -63.0f))) && ((int)_1851 < (int)((int)(_1813.x + 63.0f)))) && (((int)_1852 >= (int)((int)(_1813.y + -31.0f))) && ((int)_1852 < (int)((int)(_1813.y + 31.0f))))) && (((int)_1853 >= (int)((int)(_1813.z + -63.0f))) && ((int)_1853 < (int)((int)(_1813.z + 63.0f))))) {
                      _1874 = (_1851 & 127);
                      _1875 = (_1852 & 63);
                      _1876 = (_1853 & 127);
                      _1877 = _1811;
                    } else {
                      _1866 = (int)(_1811) + (int)(1);
                      if ((uint)_1866 < (uint)8) {
                        _1811 = _1866;
                        continue;
                      } else {
                        _1874 = -10000;
                        _1875 = -10000;
                        _1876 = -10000;
                        _1877 = -10000;
                      }
                    }
                    if (!((uint)_1877 > (uint)5)) {
                      if (_1797 == 0) {
                        _1883 = 0;
                        _1884 = _1805;
                        _1885 = _1804;
                        _1886 = _1803;
                        _1887 = _1802;
                        while(true) {
                          _1896 = 0;
                          _1897 = _1884;
                          _1898 = _1885;
                          _1899 = _1886;
                          _1900 = _1887;
                          while(true) {
                            _1907 = 0;
                            while(true) {
                              _1908 = (int)(_1907) + (int)(_1874);
                              _1909 = (int)(_1896) + (int)(_1875);
                              _1910 = (int)(_1883) + (int)(_1876);
                              bool __branch_chain_1906;
                              if (((uint)_1909 > (uint)63) || ((uint)((int)(_1908) | (int)(_1910)) > (uint)127)) {
                                _1928 = 0;
                                __branch_chain_1906 = true;
                              } else {
                                _1922 = (((uint)(__3__36__0__0__g_surfelIndicesVoxelsTextures.Load(int4(_1908, _1909, ((int)((uint)((uint)(_1910)) + (uint)((uint)((int)((int)((uint)((uint)(_1877)) * (uint)(130))) | (int)(1))))), 0)))).x) & 4194303;
                                if (!((_1922 != 0) && ((uint)((int)(_1922) + (int)(4)) < (uint)3145729))) {
                                  _1928 = _1922;
                                  __branch_chain_1906 = true;
                                } else {
                                  _1934 = _1908;
                                  _1935 = _1909;
                                  _1936 = _1910;
                                  _1937 = _1877;
                                  _1938 = _1922;
                                  __branch_chain_1906 = false;
                                }
                              }
                              if (__branch_chain_1906) {
                                _1929 = (int)(_1907) + (int)(1);
                                if (((int)_1929 < (int)2) && (_1928 == 0)) {
                                  _1907 = _1929;
                                  continue;
                                } else {
                                  _1934 = _1900;
                                  _1935 = _1899;
                                  _1936 = _1898;
                                  _1937 = _1897;
                                  _1938 = _1928;
                                }
                              }
                              _1939 = (int)(_1896) + (int)(1);
                              if (((int)_1939 < (int)2) && (_1938 == 0)) {
                                _1896 = _1939;
                                _1897 = _1937;
                                _1898 = _1936;
                                _1899 = _1935;
                                _1900 = _1934;
                                __loop_jump_target = 1895;
                                break;
                              }
                              while(true) {
                                _1902 = (int)(_1883) + (int)(1);
                                if (((int)_1902 < (int)2) && (_1938 == 0)) {
                                  _1883 = _1902;
                                  _1884 = _1937;
                                  _1885 = _1936;
                                  _1886 = _1935;
                                  _1887 = _1934;
                                  __loop_jump_target = 1882;
                                  break;
                                }
                                while(true) {
                                  _1890 = _1937;
                                  _1891 = _1936;
                                  _1892 = _1935;
                                  _1893 = _1934;
                                  break;
                                }
                                break;
                              }
                              if (__loop_jump_target != -1) {
                                break;
                              }
                              break;
                            }
                            if (__loop_jump_target == 1895) {
                              __loop_jump_target = -1;
                              continue;
                            }
                            if (__loop_jump_target != -1) {
                              break;
                            }
                            break;
                          }
                          if (__loop_jump_target == 1882) {
                            __loop_jump_target = -1;
                            continue;
                          }
                          if (__loop_jump_target != -1) {
                            break;
                          }
                          break;
                        }
                      } else {
                        _1890 = _1805;
                        _1891 = _1804;
                        _1892 = _1803;
                        _1893 = _1802;
                      }
                      if ((uint)_1890 < (uint)6) {
                        _1944 = (uint)((uint)(_1890)) * (uint)(130);
                        _1950 = (((uint)(__3__36__0__0__g_surfelIndicesVoxelsTextures.Load(int4(_1893, _1892, ((int)((uint)((uint)((int)(_1944) | (int)(1))) + (uint)((uint)(_1891)))), 0)))).x) & 4194303;
                        if ((_1950 != 0) && ((uint)((int)(_1950) + (int)(4)) < (uint)3145729)) {
                          _1957 = (uint)(1) << (_1890 & 31);
                          _1959 = ((float)((int)(_1957))) * __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x;
                          _1961 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_1890)) + (uint)(20)))];
                          _1997 = 0.0f;
                          _1998 = 0.0f;
                          _1999 = 0.0f;
                          _2000 = 0.0f;
                          _2001 = 0;
                          while(true) {
                            _2003 = (int)((int)(_1950) + (int)(-1)) + (int)(_2001);
                            _2006 = __3__37__0__0__g_surfelDataBuffer[_2003]._baseColor;
                            _2008 = __3__37__0__0__g_surfelDataBuffer[_2003]._normal;
                            _2011 = __3__37__0__0__g_surfelDataBuffer[_2003]._radius;
                            if (!(_2006 == 0)) {
                              _2014 = __3__37__0__0__g_surfelDataBuffer[_2003]._radiance.z;
                              _2015 = __3__37__0__0__g_surfelDataBuffer[_2003]._radiance.y;
                              _2016 = __3__37__0__0__g_surfelDataBuffer[_2003]._radiance.x;
                              _2022 = (float)((uint)((uint)(_2006 & 255)));
                              _2023 = (float)((uint)((uint)(((uint)((uint)(_2006)) >> 8) & 255)));
                              _2024 = (float)((uint)((uint)(((uint)((uint)(_2006)) >> 16) & 255)));
                              _2049 = select(((_2022 * 0.003921569f) < 0.04045f), (_2022 * 0.000303527f), exp2(log2((_2022 * 0.003717127f) + 0.052132703f) * 2.4f));
                              _2050 = select(((_2023 * 0.003921569f) < 0.04045f), (_2023 * 0.000303527f), exp2(log2((_2023 * 0.003717127f) + 0.052132703f) * 2.4f));
                              _2051 = select(((_2024 * 0.003921569f) < 0.04045f), (_2024 * 0.000303527f), exp2(log2((_2024 * 0.003717127f) + 0.052132703f) * 2.4f));
                              _2063 = (((float)((uint)((uint)(_2008 & 255)))) * 0.007874016f) + -1.0f;
                              _2064 = (((float)((uint)((uint)(((uint)((uint)(_2008)) >> 8) & 255)))) * 0.007874016f) + -1.0f;
                              _2065 = (((float)((uint)((uint)(((uint)((uint)(_2008)) >> 16) & 255)))) * 0.007874016f) + -1.0f;
                              _2067 = rsqrt(dot(float3(_2063, _2064, _2065), float3(_2063, _2064, _2065)));  // [sem: invLength]
                              _2069 = ((_2008 & 16777215) == 0);
                              _2073 = (_1959 * 0.0019607844f) * ((float)((uint16_t)((int16_t)(_2011 & 255))));
                              _2089 = (((((float)((uint)((uint)((uint)((uint)(_2006)) >> 24)))) * 0.003937008f) + -0.5f) * _1959) + ((((_1961.x + -63.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_1893)) + (uint)(64)) - (uint)((uint)((int)(_1961.x))))) & 127)))) * _1959) - _viewPos.x);
                              _2090 = (((((float)((uint)((uint)((uint)((uint)(_2008)) >> 24)))) * 0.003937008f) + -0.5f) * _1959) + ((((_1961.y + -31.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_1892)) + (uint)(32)) - (uint)((uint)((int)(_1961.y))))) & 63)))) * _1959) - _viewPos.y);
                              _2091 = (((((float)((uint16_t)((int16_t)((uint16_t)(_2011) >> 8)))) * 0.003937008f) + -0.5f) * _1959) + ((((_1961.z + -63.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_1891)) + (uint)(64)) - (uint)((uint)((int)(_1961.z))))) & 127)))) * _1959) - _viewPos.z);
                              if (!((((_2016 < 0.0h) || ((_2049 > 1.1f) || (_2049 < 0.0f))) || ((_2015 < 0.0h) || ((_2050 > 1.1f) || (_2050 < 0.0f)))) || ((_2014 < 0.0h) || ((_2051 > 1.1f) || (_2051 < 0.0f))))) {
                                _2113 = -0.0f - _209;
                                _2116 = -0.0f - _208;
                                _2119 = -0.0f - _207;
                                _2128 = -0.0f - min(0.0f, (-0.0f - float(_2016)));
                                _2129 = -0.0f - min(0.0f, (-0.0f - float(_2015)));
                                _2130 = -0.0f - min(0.0f, (-0.0f - float(_2014)));
                                _2150 = ((-0.0f - _1344) - (_1697 * _207)) + _2089;
                                _2153 = ((-0.0f - _1345) - (_1697 * _208)) + _2090;
                                _2156 = ((-0.0f - _1346) - (_1697 * _209)) + _2091;
                                _2157 = dot(float3(_2150, _2153, _2156), float3(_2119, _2116, _2113));
                                _2161 = _2150 - (_2157 * _2119);
                                _2162 = _2153 - (_2157 * _2116);
                                _2163 = _2156 - (_2157 * _2113);
                                _2189 = 1.0f / ((float)((uint)((uint)(_1957))));
                                _2193 = frac(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.z * _2091) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z) * _2189);
                                _2218 = select(((int)_1890 > (int)5), 1.0f, ((saturate((saturate(dot(float3(_2119, _2116, _2113), float3(select(_2069, _2119, (_2067 * _2063)), select(_2069, _2116, (_2067 * _2064)), select(_2069, _2113, (_2067 * _2065))))) + -0.03125f) * 1.032258f) * ((float)((bool)(dot(float3(_2161, _2162, _2163), float3(_2161, _2162, _2163)) < ((_2073 * _2073) * 64.0f))))) * ((float)((bool)(((__3__36__0__1__g_signedDistanceVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3((((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.x * _2089) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x) * _2189), (((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.y * _2090) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y) * _2189), (((((float)((uint)((uint)(_1944)))) + 1.0f) + ((select((_2193 < 0.0f), 1.0f, 0.0f) + _2193) * 128.0f)) * 0.00096153846f)), 0.0f)).x) > ((_1959 * 0.25f) * (saturate((dot(float3(_2128, _2129, _2130), float3(0.212671f, 0.71516f, 0.072169f)) * 0.0001f) / _exposure3.w) + 1.0f)))))));
                                _2225 = (((((_2050 * 0.33951f) + (_2049 * 0.61312f)) + (_2051 * 0.04737f)) * _2128) * _2218) + _1997;
                                _2226 = (((((_2050 * 0.91636f) + (_2049 * 0.0702f)) + (_2051 * 0.01345f)) * _2129) * _2218) + _1998;
                                _2227 = (((((_2050 * 0.10958f) + (_2049 * 0.02062f)) + (_2051 * 0.8698f)) * _2130) * _2218) + _1999;
                                _2228 = _2218 + _2000;
                                _2229 = (int)(_2001) + (int)(1);
                                if ((uint)_2229 < (uint)4) {
                                  _1997 = _2225;
                                  _1998 = _2226;
                                  _1999 = _2227;
                                  _2000 = _2228;
                                  _2001 = _2229;
                                  continue;
                                } else {
                                  _2232 = _2225;
                                  _2233 = _2226;
                                  _2234 = _2227;
                                  _2235 = _2228;
                                }
                              } else {
                                _2232 = _1997;
                                _2233 = _1998;
                                _2234 = _1999;
                                _2235 = _2000;
                              }
                            } else {
                              _2232 = _1997;
                              _2233 = _1998;
                              _2234 = _1999;
                              _2235 = _2000;
                            }
                            if (_2235 > 0.0f) {
                              _2238 = 1.0f / _2235;
                              _2252 = 1.0f;
                              _2253 = (-0.0f - min(0.0f, (-0.0f - (_2232 * _2238))));
                              _2254 = (-0.0f - min(0.0f, (-0.0f - (_2233 * _2238))));
                              _2255 = (-0.0f - min(0.0f, (-0.0f - (_2234 * _2238))));
                            } else {
                              _2252 = 0.0f;
                              _2253 = _2232;
                              _2254 = _2233;
                              _2255 = _2234;
                            }
                            break;
                          }
                        } else {
                          _2252 = 0.0f;
                          _2253 = 0.0f;
                          _2254 = 0.0f;
                          _2255 = 0.0f;
                        }
                      } else {
                        _2252 = 0.0f;
                        _2253 = 0.0f;
                        _2254 = 0.0f;
                        _2255 = 0.0f;
                      }
                    } else {
                      _2252 = 1.0f;
                      _2253 = 0.0f;
                      _2254 = 0.0f;
                      _2255 = 0.0f;
                    }
                    break;
                  }
                } else {
                  _2252 = 1.0f;
                  _2253 = 0.0f;
                  _2254 = 0.0f;
                  _2255 = 0.0f;
                }
                break;
              }
            } else {
              _2252 = 1.0f;
              _2253 = 0.0f;
              _2254 = 0.0f;
              _2255 = 0.0f;
            }
            _2263 = saturate((_1697 * 0.25f) / (((float)((int)((int)((uint)(1) << (_1410 & 31))))) * __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x)) * _2252;
            _2273 = -0.0f - min(0.0f, (-0.0f - (_2253 * _2263)));
            _2274 = -0.0f - min(0.0f, (-0.0f - (_2254 * _2263)));
            _2275 = -0.0f - min(0.0f, (-0.0f - (_2255 * _2263)));
            _2277 = select(((int)_1703 > (int)-1), 1.0f, 0.0f);
            _2278 = max(1e-06f, _1697);
            if (_2278 > 0.0f) {
              _2283 = (_2278 + _1343);
              _2284 = _2273;
              _2285 = _2274;
              _2286 = _2275;
              _2287 = _2277;
            } else {
              _2283 = _2278;
              _2284 = _2273;
              _2285 = _2274;
              _2286 = _2275;
              _2287 = _2277;
            }
          } else {
            _2283 = 0.0f;
            _2284 = 0.0f;
            _2285 = 0.0f;
            _2286 = 0.0f;
            _2287 = _1701;
          }
        } else {
          _2283 = 0.0f;
          _2284 = 0.0f;
          _2285 = 0.0f;
          _2286 = 0.0f;
          _2287 = 0.0f;
        }
        break;
      }
    } else {
      _2283 = _1009;
      _2284 = _1005;
      _2285 = _1006;
      _2286 = _1007;
      _2287 = _1008;
    }
    _2290 = saturate(5.0000005f - (_171 * 0.019531252f));  // [sem: expr_sat]
    _2291 = (_1212 != 0);
    if ((_1211 > 0.0f) && ((_1203 > 0.0f) && _2291)) {
      if (!(_1203 < _2283)) {
        _2301 = (_2283 <= 0.0f);
      } else {
        _2301 = true;
      }
    } else {
      _2301 = false;
    }
    _2305 = saturate(max(select(_2301, 1.0f, 0.0f), (1.0f - _2290)));  // [sem: expr_sat]
    _2306 = _2305 * _1211;
    _2309 = min(_2290, saturate(1.0f - _2306));
    if (!(_2287 == 0.0f)) {
      _2324 = ((_2309 * _2284) + (_2305 * _1208));
      _2325 = ((_2309 * _2285) + (_2305 * _1209));
      _2326 = ((_2309 * _2286) + (_2305 * _1210));
      _2327 = ((_2309 * _2287) + _2306);
    } else {
      _2324 = _1208;
      _2325 = _1209;
      _2326 = _1210;
      _2327 = _1211;
    }
    _2330 = 1.0f / max(1e-06f, (_2309 + _2305));
    _2334 = _2330 * ((_2309 * _2283) + (_2305 * _1203));
    _2336 = _2330 * _2305;
    _2340 = (_2334 * _207) + _166;
    _2341 = (_2334 * _208) + _167;
    _2342 = (_2334 * _209) + _168;
    [branch]
    if (!(_2334 <= 0.0f)) {
      _2372 = mad((_viewProjRelative[3].z), _2342, mad((_viewProjRelative[3].y), _2341, ((_viewProjRelative[3].x) * _2340))) + (_viewProjRelative[3].w);
      _2377 = (((mad((_viewProjRelative[0].z), _2342, mad((_viewProjRelative[0].y), _2341, ((_viewProjRelative[0].x) * _2340))) + (_viewProjRelative[0].w)) / _2372) * 0.5f) + 0.5f;
      _2378 = 0.5f - (((mad((_viewProjRelative[1].z), _2342, mad((_viewProjRelative[1].y), _2341, ((_viewProjRelative[1].x) * _2340))) + (_viewProjRelative[1].w)) / _2372) * 0.5f);
      if (((_2377 >= 0.0f) && (_2377 <= 1.0f)) && ((_2378 >= 0.0f) && (_2378 <= 1.0f))) {
        if (_2291 && (((mad((_viewProjRelative[2].z), _2342, mad((_viewProjRelative[2].y), _2341, ((_viewProjRelative[2].x) * _2340))) + (_viewProjRelative[2].w)) / _2372) > 0.0f)) {
          if (_renderParams.x == 0.0f) {
            // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod]
            half4 _2405 = __3__36__0__0__g_sceneShadowColor.SampleLevel(__3__40__0__0__g_sampler, float2(_2377, _2378), 0.0f);
            _2413 = float(_2405.x);  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
            _2414 = float(_2405.y);  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
            _2415 = float(_2405.z);  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
          } else {
            _2413 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
            _2414 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
            _2415 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
          }
        } else {
          _2413 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
          _2414 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
          _2415 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
        }
      } else {
        _2413 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
        _2414 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
        _2415 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
      }
      _2421 = -0.0f - _viewPos.y;
      _2423 = _viewPos.x + _2340;
      _2424 = _viewPos.y + _2341;
      _2425 = _viewPos.z + _2342;
      _2430 = _2423 - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].x);
      _2431 = _2424 - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].y);
      _2432 = _2425 - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].z);
      _2452 = mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].z), _2432, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].y), _2431, ((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].x) * _2430))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].w);
      _2456 = mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].z), _2432, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].y), _2431, ((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].x) * _2430))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].w);
      _2463 = 2.0f / __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.y;
      _2464 = 1.0f - _2463;
      _2471 = (((!(_2452 <= _2464)) || (!(_2452 >= _2463))) || (!(_2456 <= _2464))) || (!(_2456 >= _2463));
      _2480 = _2423 - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].x);
      _2481 = _2424 - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].y);
      _2482 = _2425 - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].z);
      _2502 = mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].z), _2482, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].y), _2481, ((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].x) * _2480))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].w);
      _2506 = mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].z), _2482, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].y), _2481, ((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].x) * _2480))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].w);
      _2517 = (((!(_2502 <= _2464)) || (!(_2502 >= _2463))) || (!(_2506 <= _2464))) || (!(_2506 >= _2463));
      _2518 = select(_2517, select(_2471, 0.0f, _2452), _2502);
      _2519 = select(_2517, select(_2471, 0.0f, _2456), _2506);
      _2520 = select(_2517, select(_2471, 0.0f, (mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].z), _2432, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].y), _2431, ((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].x) * _2430))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].w))), (mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].z), _2482, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].y), _2481, ((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].x) * _2480))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].w)));
      _2521 = select(_2517, select(_2471, -1, 1), 0);
      [branch]
      if (!(_2521 == -1)) {
        _2527 = (_2518 * __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.x) + -0.5f;
        _2528 = (_2519 * __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.y) + -0.5f;
        _2531 = (int)(floor(_2527));
        _2532 = (int)(floor(_2528));
        _2535 = (uint)((uint)(_2531)) + (uint)(1);
        _2536 = (uint)((uint)(_2532)) + (uint)(1);
        if (!(((uint)_2531 > (uint)((int)((uint)(__3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.x)))) || ((uint)_2532 > (uint)((int)((uint)(__3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.y)))))) {
          // [sem: _3__36__0__0__g_shadowColorArray_sampleLod]
          half4 _2553 = __3__36__0__0__g_shadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_2518, _2519, ((float)((uint)((uint)(_2521))))), 0.0f);
          _2559 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_2531, _2532, _2521, 0)))).x);
          _2560 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_2535, _2532, _2521, 0)))).x);
          _2561 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_2531, _2536, _2521, 0)))).x);
          _2562 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_2535, _2536, _2521, 0)))).x);
          _2563 = (half)(_2553.x);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
          _2564 = (half)(_2553.y);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
          _2565 = (half)(_2553.z);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
          _2566 = (half)(_2553.w);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
        } else {
          _2559 = 0.0f;
          _2560 = 0.0f;
          _2561 = 0.0f;
          _2562 = 0.0f;
          _2563 = 1.0h;  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
          _2564 = 1.0h;  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
          _2565 = 1.0h;  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
          _2566 = 1.0h;  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
        }
        _2567 = (int)(_2521) << 2;
        _2569 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2567) + (int)(111)))];
        _2575 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2567) + (int)(112)))];
        _2581 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2567) + (int)(113)))];
        _2587 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2567) + (int)(114)))];
        _2592 = _2569.x * _2518;
        _2596 = _2569.y * _2518;
        _2600 = _2569.z * _2518;
        _2604 = _2569.w * _2518;
        _2607 = mad(_2581.w, _2559, mad(_2575.w, _2519, _2604)) + _2587.w;
        _2608 = (mad(_2581.x, _2559, mad(_2575.x, _2519, _2592)) + _2587.x) / _2607;
        _2609 = (mad(_2581.y, _2559, mad(_2575.y, _2519, _2596)) + _2587.y) / _2607;
        _2610 = (mad(_2581.z, _2559, mad(_2575.z, _2519, _2600)) + _2587.z) / _2607;
        _2613 = _2518 + (__3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.z * 4.0f);
        _2629 = mad(_2581.w, _2560, mad(_2575.w, _2519, (_2569.w * _2613))) + _2587.w;
        _2635 = _2519 - (__3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.w * 2.0f);
        _2647 = mad(_2581.w, _2561, mad(_2575.w, _2635, _2604)) + _2587.w;
        _2651 = ((mad(_2581.x, _2561, mad(_2575.x, _2635, _2592)) + _2587.x) / _2647) - _2608;
        _2652 = ((mad(_2581.y, _2561, mad(_2575.y, _2635, _2596)) + _2587.y) / _2647) - _2609;
        _2653 = ((mad(_2581.z, _2561, mad(_2575.z, _2635, _2600)) + _2587.z) / _2647) - _2610;
        _2654 = ((mad(_2581.x, _2560, mad(_2575.x, _2519, (_2569.x * _2613))) + _2587.x) / _2629) - _2608;
        _2655 = ((mad(_2581.y, _2560, mad(_2575.y, _2519, (_2569.y * _2613))) + _2587.y) / _2629) - _2609;
        _2656 = ((mad(_2581.z, _2560, mad(_2575.z, _2519, (_2569.z * _2613))) + _2587.z) / _2629) - _2610;
        _2659 = (_2653 * _2655) - (_2652 * _2656);
        _2662 = (_2651 * _2656) - (_2653 * _2654);
        _2665 = (_2652 * _2654) - (_2651 * _2655);
        _2667 = rsqrt(dot(float3(_2659, _2662, _2665), float3(_2659, _2662, _2665)));  // [sem: invLength]
        _2668 = _2659 * _2667;
        _2669 = _2662 * _2667;
        _2670 = _2665 * _2667;
        _2671 = frac(_2527);
        _2676 = (saturate(dot(float3(_207, _208, _209), float3(_2668, _2669, _2670))) * 0.002f) + _2520;
        _2689 = saturate(exp2((_2559 - _2676) * 1.442695e+06f));  // [sem: expr_sat]
        _2691 = saturate(exp2((_2561 - _2676) * 1.442695e+06f));  // [sem: expr_sat]
        _2697 = ((saturate(exp2((_2560 - _2676) * 1.442695e+06f)) - _2689) * _2671) + _2689;
        _2704 = _2668;
        _2705 = _2669;
        _2706 = _2670;
        // [sem: expr_sat]
        _2707 = saturate((((_2691 - _2697) + ((saturate(exp2((_2562 - _2676) * 1.442695e+06f)) - _2691) * _2671)) * frac(_2528)) + _2697);
        _2708 = _2559;
        _2709 = _2560;
        _2710 = _2561;
        _2711 = _2562;
        _2712 = _2563;
        _2713 = _2564;
        _2714 = _2565;
        _2715 = _2566;
      } else {
        _2704 = 0.0f;
        _2705 = 0.0f;
        _2706 = 0.0f;
        _2707 = 0.0f;  // [sem: expr_sat]
        _2708 = 0.0f;
        _2709 = 0.0f;
        _2710 = 0.0f;
        _2711 = 0.0f;
        _2712 = 0.0h;
        _2713 = 0.0h;
        _2714 = 0.0h;
        _2715 = 0.0h;
      }
      _2735 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].z), _2342, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].y), _2341, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].x) * _2340))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].w);
      _2739 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].z), _2342, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].y), _2341, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].x) * _2340))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].w);
      _2743 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].z), _2342, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].y), _2341, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].x) * _2340))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].w);
      _2746 = 4.0f / __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.y;
      _2747 = 1.0f - _2746;
      if (!(((!(_2735 <= _2747)) || (!(_2735 >= _2746))) || (!(_2739 <= _2747)))) {
        _2758 = (_2743 >= -1.0f) && ((_2743 <= 1.0f) && (_2739 >= _2746));
        _2766 = select(_2758, 1e-05f, -0.0001f);
        _2767 = select(_2758, _2735, _2518);
        _2768 = select(_2758, _2739, _2519);
        _2769 = select(_2758, _2743, _2520);
        _2770 = select(_2758, 1, _2521);
        _2771 = ((int)(uint)(_2758));
      } else {
        _2766 = -0.0001f;
        _2767 = _2518;
        _2768 = _2519;
        _2769 = _2520;
        _2770 = _2521;
        _2771 = 0;
      }
      _2791 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].z), _2342, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].y), _2341, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].x) * _2340))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].w);
      _2795 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].z), _2342, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].y), _2341, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].x) * _2340))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].w);
      _2799 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].z), _2342, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].y), _2341, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].x) * _2340))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].w);
      if (!(((!(_2791 <= _2747)) || (!(_2791 >= _2746))) || (!(_2795 <= _2747)))) {
        _2810 = (_2799 >= -1.0f) && ((_2795 >= _2746) && (_2799 <= 1.0f));
        _2818 = select(_2810, 1e-05f, _2766);
        _2819 = select(_2810, _2791, _2767);
        _2820 = select(_2810, _2795, _2768);
        _2821 = select(_2810, _2799, _2769);
        _2822 = select(_2810, 0, _2770);
        _2823 = select(_2810, 1, _2771);
      } else {
        _2818 = _2766;
        _2819 = _2767;
        _2820 = _2768;
        _2821 = _2769;
        _2822 = _2770;
        _2823 = _2771;
      }
      [branch]
      if (!(_2823 == 0)) {
        _2833 = (int)(floor((_2819 * __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.x) + -0.5f));
        _2834 = (int)(floor((_2820 * __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.y) + -0.5f));
        _2837 = (uint)((uint)(_2833)) + (uint)(1);
        _2838 = (uint)((uint)(_2834)) + (uint)(1);
        if (!(((uint)_2833 > (uint)((int)((uint)(__3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.x)))) || ((uint)_2834 > (uint)((int)((uint)(__3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.y)))))) {
          _2853 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2833, _2834, _2822, 0)))).x);
          _2854 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2837, _2834, _2822, 0)))).x);
          _2855 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2833, _2838, _2822, 0)))).x);
          _2856 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2837, _2838, _2822, 0)))).x);
        } else {
          _2853 = _2708;
          _2854 = _2709;
          _2855 = _2710;
          _2856 = _2711;
        }
        _2857 = (uint)((uint)(_2822)) << 2;
        _2859 = __3__35__0__0__ShadowConstantBuffer_raw[((uint)((uint)((uint)(_2857)) + (uint)(58)))];
        _2865 = __3__35__0__0__ShadowConstantBuffer_raw[((uint)((uint)((uint)(_2857)) + (uint)(59)))];
        _2871 = __3__35__0__0__ShadowConstantBuffer_raw[((uint)((uint)((uint)(_2857)) + (uint)(60)))];
        _2877 = __3__35__0__0__ShadowConstantBuffer_raw[((uint)((uint)((uint)(_2857)) + (uint)(61)))];
        _2882 = _2859.x * _2819;
        _2886 = _2859.y * _2819;
        _2890 = _2859.z * _2819;
        _2894 = _2859.w * _2819;
        _2897 = mad(_2871.w, _2853, mad(_2865.w, _2820, _2894)) + _2877.w;
        _2898 = (mad(_2871.x, _2853, mad(_2865.x, _2820, _2882)) + _2877.x) / _2897;
        _2899 = (mad(_2871.y, _2853, mad(_2865.y, _2820, _2886)) + _2877.y) / _2897;
        _2900 = (mad(_2871.z, _2853, mad(_2865.z, _2820, _2890)) + _2877.z) / _2897;
        _2903 = _2819 + (__3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.z * 8.0f);
        _2919 = mad(_2871.w, _2854, mad(_2865.w, _2820, (_2859.w * _2903))) + _2877.w;
        _2925 = _2820 - (__3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.w * 4.0f);
        _2937 = mad(_2871.w, _2855, mad(_2865.w, _2925, _2894)) + _2877.w;
        _2941 = ((mad(_2871.x, _2855, mad(_2865.x, _2925, _2882)) + _2877.x) / _2937) - _2898;
        _2942 = ((mad(_2871.y, _2855, mad(_2865.y, _2925, _2886)) + _2877.y) / _2937) - _2899;
        _2943 = ((mad(_2871.z, _2855, mad(_2865.z, _2925, _2890)) + _2877.z) / _2937) - _2900;
        _2944 = ((mad(_2871.x, _2854, mad(_2865.x, _2820, (_2859.x * _2903))) + _2877.x) / _2919) - _2898;
        _2945 = ((mad(_2871.y, _2854, mad(_2865.y, _2820, (_2859.y * _2903))) + _2877.y) / _2919) - _2899;
        _2946 = ((mad(_2871.z, _2854, mad(_2865.z, _2820, (_2859.z * _2903))) + _2877.z) / _2919) - _2900;
        _2949 = (_2943 * _2945) - (_2942 * _2946);
        _2952 = (_2941 * _2946) - (_2943 * _2944);
        _2955 = (_2942 * _2944) - (_2941 * _2945);
        _2957 = rsqrt(dot(float3(_2949, _2952, _2955), float3(_2949, _2952, _2955)));  // [sem: invLength]
        if ((_sunDirection.y > 0.0f) || ((!(_sunDirection.y > 0.0f)) && (_sunDirection.y > _moonDirection.y))) {
          _2975 = _sunDirection.x;
          _2976 = _sunDirection.y;
          _2977 = _sunDirection.z;
        } else {
          _2975 = _moonDirection.x;
          _2976 = _moonDirection.y;
          _2977 = _moonDirection.z;
        }
        _2983 = (_2818 - (saturate(-0.0f - dot(float3(_2975, _2976, _2977), float3(_207, _208, _209))) * 0.0001f)) + _2821;
        _2996 = (_2949 * _2957);
        _2997 = (_2952 * _2957);
        _2998 = (_2955 * _2957);
        _2999 = min(((float)((bool)(_2853 > _2983))), min(min(((float)((bool)(_2854 > _2983))), ((float)((bool)(_2855 > _2983)))), ((float)((bool)(_2856 > _2983)))));
      } else {
        _2996 = _2704;
        _2997 = _2705;
        _2998 = _2706;
        _2999 = _2707;
      }
      _3004 = _viewPos.x - __3__35__0__0__ShadowConstantBuffer_view._shadowRelativePosition.x;
      _3005 = _viewPos.y - __3__35__0__0__ShadowConstantBuffer_view._shadowRelativePosition.y;
      _3006 = _viewPos.z - __3__35__0__0__ShadowConstantBuffer_view._shadowRelativePosition.z;
      _3007 = _3004 + _2340;
      _3008 = _3005 + _2341;
      _3009 = _3006 + _2342;
      _3029 = mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].z), _3009, mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].y), _3008, (_3007 * (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].w);
      _3033 = mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].z), _3009, mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].y), _3008, (_3007 * (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].w);
      _3037 = mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].z), _3009, mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].y), _3008, (_3007 * (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].w);
      if (saturate(_3029) == _3029) {
        if ((_3037 >= 0.0001f) && ((_3037 <= 1.0f) && (saturate(_3033) == _3033))) {
          _3052 = frac((_3029 * 1024.0f) + -0.5f);
          _3056 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_3029, _3033));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
          _3061 = _3037 + -0.005f;
          _3066 = select((_3056.w > _3061), 1.0f, 0.0f);
          _3068 = select((_3056.x > _3061), 1.0f, 0.0f);
          _3075 = ((select((_3056.z > _3061), 1.0f, 0.0f) - _3066) * _3052) + _3066;
          // [sem: expr_sat]
          _3081 = saturate((((((select((_3056.y > _3061), 1.0f, 0.0f) - _3068) * _3052) + _3068) - _3075) * frac((_3033 * 1024.0f) + -0.5f)) + _3075);
        } else {
          _3081 = 1.0f;  // [sem: expr_sat]
        }
      } else {
        _3081 = 1.0f;  // [sem: expr_sat]
      }
      _3082 = min(_2999, _3081);
      _3083 = saturate(_2712);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived_derived_sat]
      _3084 = saturate(_2713);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived_derived_sat]
      _3085 = saturate(_2714);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived_derived_sat]
      _3099 = ((half)(((half)(_3084 * 0.3395996h)) + ((half)(_3083 * 0.61328125h)))) + ((half)(_3085 * 0.04736328h));
      _3100 = ((half)(((half)(_3084 * 0.9165039h)) + ((half)(_3083 * 0.07019043h)))) + ((half)(_3085 * 0.013450623h));
      _3101 = ((half)(((half)(_3084 * 0.109558105h)) + ((half)(_3083 * 0.020614624h)))) + ((half)(_3085 * 0.8696289h));
      _3104 = (_sunDirection.y > 0.0f);
      if ((_3104) || ((!(_3104)) && (_sunDirection.y > _moonDirection.y))) {
        _3116 = _sunDirection.x;
        _3117 = _sunDirection.y;
        _3118 = _sunDirection.z;
      } else {
        _3116 = _moonDirection.x;
        _3117 = _moonDirection.y;
        _3118 = _moonDirection.z;
      }
      if ((_3104) || ((!(_3104)) && (_sunDirection.y > _moonDirection.y))) {
        if (!(_underwaterLightExtinction == 0.0f)) {
          // [sem: expr_sat]
          _3140 = saturate(((_2421 - _underwaterExtinctionStartDepth) + _atmosphereSeaBaseline) / (_underwaterExtinctionEndDepth - _underwaterExtinctionStartDepth));
        } else {
          _3140 = 0.0f;  // [sem: expr_sat]
        }
        _3196 = (exp2(((-0.0f - ((_underwaterLightExtinction * _3140) * _underwatertExtinctionScale.x)) / min(_inverseExposureBoostMax, max(1.0f, _exposure0.x))) * 1.442695f) * _precomputedAmbient7.y);
      } else {
        if (!(_underwaterLightExtinction == 0.0f)) {
          // [sem: expr_sat]
          _3172 = saturate(((_2421 - _underwaterExtinctionStartDepth) + _atmosphereSeaBaseline) / (_underwaterExtinctionEndDepth - _underwaterExtinctionStartDepth));
        } else {
          _3172 = 0.0f;  // [sem: expr_sat]
        }
        _3196 = ((exp2(((-0.0f - ((_underwaterLightExtinction * _3172) * _underwatertExtinctionScale.x)) / min(_inverseExposureBoostMax, max(1.0f, _exposure0.x))) * 1.442695f) * _precomputedAmbient7.w) * (0.5f - (dot(float3(_sunDirection.x, _sunDirection.y, _sunDirection.z), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z)) * 0.5f)));
      }
      _3199 = _2424 + _earthRadius;
      _3205 = sqrt(((_2425 * _2425) + (_2423 * _2423)) + (_3199 * _3199));
      _3210 = dot(float3((_2423 / _3205), (_3199 / _3205), (_2425 / _3205)), float3(_3116, _3117, _3118));
      _3214 = _atmosphereThickness + -16.0f;
      _3216 = min(max(((_3205 - _earthRadius) / _atmosphereThickness), 16.0f), _3214);
      _3218 = _atmosphereThickness + -32.0f;
      _3224 = max(_3216, 0.0f);
      _3225 = _earthRadius * 2.0f;
      _3231 = (-0.0f - sqrt((_3224 + _3225) * _3224)) / (_3224 + _earthRadius);
      if (_3210 > _3231) {
        _3254 = ((exp2(log2(saturate((_3210 - _3231) / (1.0f - _3231))) * 0.2f) * 0.4921875f) + 0.50390625f);
      } else {
        _3254 = ((exp2(log2(saturate((_3231 - _3210) / (_3231 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
      }
      // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
      _3259 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_3216 + -16.0f) / _3218)) * 0.5f) * 0.96875f) + 0.015625f), _3254), 0.0f);
      _3278 = _mieAerosolAbsorption + 1.0f;
      _3279 = _mieAerosolDensity * 2e-05f;
      _3281 = (_3279 * _3259.y) * _3278;
      _3287 = (((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 16) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * 2.0556001e-06f);
      _3290 = (((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 8) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * 4.9788005e-06f);
      _3293 = (_ozoneRatio * 2.1360002e-07f) + (((float)((uint)((uint)(_rayleighScatteringColor & 255)))) * 1.9607843e-07f);
      _3299 = exp2(((_3287 * _3259.x) + _3281) * -1.442695f);
      _3300 = exp2(((_3290 * _3259.x) + _3281) * -1.442695f);
      _3301 = exp2(((_3293 * _3259.x) + _3281) * -1.442695f);
      _3320 = sqrt((_2340 * _2340) + (_2342 * _2342));
      _3328 = (_cloudAltitude - (max(((_3320 * _3320) + -400000.0f), 0.0f) * 1e-06f)) - _viewPos.y;
      _3340 = (_cloudThickness * (0.5f - (((float)((int)((int)((int)(uint)((int)(_3117 > 0.0f))) - (int)((int)(uint)((int)(_3117 < 0.0f)))))) * 0.5f))) + _3328;
      if (_2341 < _3328) {
        _3343 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3116, _3117, _3118));
        _3349 = select((abs(_3343) < 1e-08f), 1e+08f, ((_3340 - dot(float3(0.0f, 1.0f, 0.0f), float3(_2340, _2341, _2342))) / _3343));
        _3355 = ((_3349 * _3116) + _2340);
        _3356 = _3340;
        _3357 = ((_3349 * _3118) + _2342);
      } else {
        _3355 = _2340;
        _3356 = _2341;
        _3357 = _2342;
      }
      _3370 = _cloudScatteringCoefficient / _distanceScale;
      _3371 = _distanceScale * -1.442695f;
      _3377 = saturate(abs(_3117) * 4.0f);  // [sem: expr_sat]
      _3379 = (_3377 * _3377) * exp2((_3371 * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_3355 * 5e-05f) + 0.5f), ((_3356 - _3328) / _cloudThickness), ((_3357 * 5e-05f) + 0.5f)), 0.0f)).x)) * _3370);
      _3386 = ((1.0f - _3379) * saturate(((_2341 - _cloudThickness) - _3328) * 0.1f)) + _3379;
      _3387 = _3386 * (((_3300 * 0.33951f) + (_3299 * 0.61312f)) + (_3301 * 0.04737f));
      _3388 = _3386 * (((_3300 * 0.91636f) + (_3299 * 0.0702f)) + (_3301 * 0.01345f));
      _3389 = _3386 * (((_3300 * 0.10958f) + (_3299 * 0.02062f)) + (_3301 * 0.8698f));
      _3408 = float(saturate(_2715));
      if ((_1004 != 0) && (!_1024)) {
        _3410 = (_1207 > 0.0f);
        _3411 = select(_3410, _1204, _2996);
        _3412 = select(_3410, _1205, _2997);
        _3413 = select(_3410, _1206, _2998);
        _3414 = select(_3410, _1207, 0.8f);
        if (_1003 > 0.0f) {
          _3417 = half(_1000);
          _3418 = half(_1001);
          _3419 = half(_1002);
          _3425 = _3414;
          _3426 = _3411;
          _3427 = _3412;
          _3428 = _3413;
          _3429 = _3417;
          _3430 = _3418;
          _3431 = _3419;
          _3432 = _1003;
          _3433 = float(_3417);
          _3434 = float(_3418);
          _3435 = float(_3419);
          _3436 = dot(float3(_3411, _3412, _3413), float3(_3116, _3117, _3118));
        } else {
          _3425 = _3414;
          _3426 = _3411;
          _3427 = _3412;
          _3428 = _3413;
          _3429 = _3099;
          _3430 = _3100;
          _3431 = _3101;
          _3432 = 0.1f;
          _3433 = 1.0f;
          _3434 = 1.0f;
          _3435 = 1.0f;
          _3436 = _3408;
        }
      } else {
        _3425 = 0.8f;
        _3426 = _2996;
        _3427 = _2997;
        _3428 = _2998;
        _3429 = _3099;
        _3430 = _3100;
        _3431 = _3101;
        _3432 = 0.1f;
        _3433 = 1.0f;
        _3434 = 1.0f;
        _3435 = 1.0f;
        _3436 = _3408;
      }
      _3444 = float(half(saturate(_3436) * 0.31830987f)) * _3082;
      _3452 = 0.7f / min(max(max(max(_3433, _3434), _3435), 0.01f), 0.7f);
      _3463 = (((_3452 * _3434) + -0.04f) * _3432) + 0.04f;
      _3465 = _3116 - _207;
      _3466 = _3117 - _208;
      _3467 = _3118 - _209;
      _3469 = rsqrt(dot(float3(_3465, _3466, _3467), float3(_3465, _3466, _3467)));  // [sem: invLength]
      _3470 = _3469 * _3465;
      _3471 = _3469 * _3466;
      _3472 = _3469 * _3467;
      _3473 = -0.0f - _207;
      _3474 = -0.0f - _208;
      _3475 = -0.0f - _209;
      _3480 = saturate(max(1e-05f, dot(float3(_3473, _3474, _3475), float3(_3426, _3427, _3428))));  // [sem: expr_sat]
      _3482 = saturate(dot(float3(_3426, _3427, _3428), float3(_3470, _3471, _3472)));  // [sem: expr_sat]
      _3485 = saturate(1.0f - saturate(saturate(dot(float3(_3473, _3474, _3475), float3(_3470, _3471, _3472)))));  // [sem: expr_sat]
      _3486 = _3485 * _3485;
      _3488 = (_3486 * _3486) * _3485;
      _3491 = _3488 * saturate(_3463 * 50.0f);
      _3492 = 1.0f - _3488;
      _3500 = saturate(_3436 * _3082);  // [sem: expr_sat]
      _3501 = _3425 * _3425;
      _3502 = _3501 * _3501;
      _3503 = 1.0f - _3501;
      _3515 = (((_3482 * _3502) - _3482) * _3482) + 1.0f;
      _3519 = (_3502 / ((_3515 * _3515) * 3.1415927f)) * (0.5f / ((((_3480 * _3503) + _3501) * _3436) + (_3480 * ((_3436 * _3503) + _3501))));
      // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
      // Description: The game converts the direct beam's transmittance to working space a second time here, on a value the lines above already converted; because the matrix rows sum to one that second pass only desaturates. On uses the single conversion, so low-sun light keeps the colour of the sky it arrives through, while every other factor of the term is unchanged. Off is the exact vanilla double conversion.
      _3530 = ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_3387 * _3196) : ((((_3387 * 0.61312f) + (_3388 * 0.33951f)) + (_3389 * 0.04737f)) * _3196)) * ((max((((_3492 * ((((_3452 * _3433) + -0.04f) * _3432) + 0.04f)) + _3491) * _3519), 0.0f) * _3500) + (_3444 * float(_3429)));
      _3532 = ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_3388 * _3196) : ((((_3387 * 0.0702f) + (_3388 * 0.91636f)) + (_3389 * 0.01345f)) * _3196)) * ((max((((_3492 * _3463) + _3491) * _3519), 0.0f) * _3500) + (_3444 * float(_3430)));
      _3534 = ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_3389 * _3196) : ((((_3387 * 0.02062f) + (_3388 * 0.10958f)) + (_3389 * 0.8698f)) * _3196)) * ((max((((_3492 * ((((_3452 * _3435) + -0.04f) * _3432) + 0.04f)) + _3491) * _3519), 0.0f) * _3500) + (_3444 * float(_3431)));
      // RenoDX: <<< [Patch: DirectLightMatrixFix]
      _3539 = dot(float3(_3530, _3532, _3534), float3(0.212671f, 0.71516f, 0.072169f));
      _3540 = min((max(0.0005f, _exposure3.w) * 4096.0f), _3539);
      _3544 = max(1e-09f, _3539);
      _3545 = (_3540 * _3530) / _3544;
      _3546 = (_3540 * _3532) / _3544;
      _3547 = (_3540 * _3534) / _3544;
      if ((_103 == 33) || (_103 == 54)) {
        if ((_3104) || ((!(_3104)) && (_sunDirection.y > _moonDirection.y))) {
          _3568 = _sunDirection.x;
          _3569 = _sunDirection.y;
          _3570 = _sunDirection.z;
        } else {
          _3568 = _moonDirection.x;
          _3569 = _moonDirection.y;
          _3570 = _moonDirection.z;
        }
        _3575 = rsqrt(dot(float3(_166, _167, _168), float3(_166, _167, _168)));  // [sem: invLength]
        _3576 = _3575 * _166;
        _3577 = _3575 * _167;
        _3578 = _3575 * _168;
        _3582 = _166 - (_126 * 0.04f);
        _3583 = _167 - (_127 * 0.04f);
        _3584 = _168 - (_128 * 0.04f);
        _3588 = (_viewPos.x - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].x)) + _3582;
        _3589 = (_viewPos.y - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].y)) + _3583;
        _3590 = (_viewPos.z - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].z)) + _3584;
        _3594 = mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].z), _3590, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].y), _3589, (_3588 * (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].w);
        _3598 = mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].z), _3590, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].y), _3589, (_3588 * (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].w);
        _3609 = (((!(_3594 <= _2464)) || (!(_3594 >= _2463))) || (!(_3598 <= _2464))) || (!(_3598 >= _2463));
        _3617 = (_viewPos.x - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].x)) + _3582;
        _3618 = (_viewPos.y - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].y)) + _3583;
        _3619 = (_viewPos.z - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].z)) + _3584;
        _3623 = mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].z), _3619, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].y), _3618, (_3617 * (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].w);
        _3627 = mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].z), _3619, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].y), _3618, (_3617 * (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].w);
        _3638 = (((!(_3623 <= _2464)) || (!(_3623 >= _2463))) || (!(_3627 <= _2464))) || (!(_3627 >= _2463));
        _3640 = select((_3638 && _3609), 0.0f, 0.001f);
        _3641 = select(_3638, select(_3609, 0.0f, _3594), _3623);
        _3642 = select(_3638, select(_3609, 0.0f, _3598), _3627);
        _3643 = select(_3638, select(_3609, 0.0f, (mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].z), _3590, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].y), _3589, (_3588 * (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].w))), (mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].z), _3619, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].y), _3618, (_3617 * (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].w)));
        _3644 = select(_3638, select(_3609, -1, 1), 0);
        [branch]
        if (!(_3644 == -1)) {
          _3650 = (_3641 * __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.x) + -0.5f;
          _3651 = (_3642 * __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.y) + -0.5f;
          _3654 = (int)(floor(_3650));
          _3655 = (int)(floor(_3651));
          _3658 = (uint)((uint)(_3654)) + (uint)(1);
          _3659 = (uint)((uint)(_3655)) + (uint)(1);
          if (!(((uint)_3654 > (uint)((int)((uint)(__3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.x)))) || ((uint)_3655 > (uint)((int)((uint)(__3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.y)))))) {
            _3674 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_3654, _3655, _3644, 0)))).x);
            _3675 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_3658, _3655, _3644, 0)))).x);
            _3676 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_3654, _3659, _3644, 0)))).x);
            _3677 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_3658, _3659, _3644, 0)))).x);
          } else {
            _3674 = 0.0f;
            _3675 = 0.0f;
            _3676 = 0.0f;
            _3677 = 0.0f;
          }
          _3678 = (int)(_3644) << 2;
          _3680 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3678) + (int)(111)))];
          _3686 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3678) + (int)(112)))];
          _3692 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3678) + (int)(113)))];
          _3698 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3678) + (int)(114)))];
          _3703 = _3680.x * _3641;
          _3707 = _3680.y * _3641;
          _3711 = _3680.z * _3641;
          _3715 = _3680.w * _3641;
          _3718 = mad(_3692.w, _3674, mad(_3686.w, _3642, _3715)) + _3698.w;
          _3719 = (mad(_3692.x, _3674, mad(_3686.x, _3642, _3703)) + _3698.x) / _3718;
          _3720 = (mad(_3692.y, _3674, mad(_3686.y, _3642, _3707)) + _3698.y) / _3718;
          _3721 = (mad(_3692.z, _3674, mad(_3686.z, _3642, _3711)) + _3698.z) / _3718;
          _3724 = _3641 + (__3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.z * 4.0f);
          _3740 = mad(_3692.w, _3675, mad(_3686.w, _3642, (_3680.w * _3724))) + _3698.w;
          _3746 = _3642 - (__3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.w * 2.0f);
          _3758 = mad(_3692.w, _3676, mad(_3686.w, _3746, _3715)) + _3698.w;
          _3762 = ((mad(_3692.x, _3676, mad(_3686.x, _3746, _3703)) + _3698.x) / _3758) - _3719;
          _3763 = ((mad(_3692.y, _3676, mad(_3686.y, _3746, _3707)) + _3698.y) / _3758) - _3720;
          _3764 = ((mad(_3692.z, _3676, mad(_3686.z, _3746, _3711)) + _3698.z) / _3758) - _3721;
          _3765 = ((mad(_3692.x, _3675, mad(_3686.x, _3642, (_3680.x * _3724))) + _3698.x) / _3740) - _3719;
          _3766 = ((mad(_3692.y, _3675, mad(_3686.y, _3642, (_3680.y * _3724))) + _3698.y) / _3740) - _3720;
          _3767 = ((mad(_3692.z, _3675, mad(_3686.z, _3642, (_3680.z * _3724))) + _3698.z) / _3740) - _3721;
          _3770 = (_3764 * _3766) - (_3763 * _3767);
          _3773 = (_3762 * _3767) - (_3764 * _3765);
          _3776 = (_3763 * _3765) - (_3762 * _3766);
          _3778 = rsqrt(dot(float3(_3770, _3773, _3776), float3(_3770, _3773, _3776)));  // [sem: invLength]
          _3782 = frac(_3650);
          _3787 = (saturate(dot(float3(_3576, _3577, _3578), float3((_3770 * _3778), (_3773 * _3778), (_3776 * _3778)))) * 0.002f) + _3643;
          _3800 = saturate(exp2((_3674 - _3787) * 1.442695e+06f));  // [sem: expr_sat]
          _3802 = saturate(exp2((_3676 - _3787) * 1.442695e+06f));  // [sem: expr_sat]
          _3808 = ((saturate(exp2((_3675 - _3787) * 1.442695e+06f)) - _3800) * _3782) + _3800;
          // [sem: expr_sat]
          _3815 = saturate((((_3802 - _3808) + ((saturate(exp2((_3677 - _3787) * 1.442695e+06f)) - _3802) * _3782)) * frac(_3651)) + _3808);
          _3816 = _3674;
          _3817 = _3675;
          _3818 = _3676;
          _3819 = _3677;
        } else {
          _3815 = 1.0f;  // [sem: expr_sat]
          _3816 = 0.0f;
          _3817 = 0.0f;
          _3818 = 0.0f;
          _3819 = 0.0f;
        }
        _3823 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].z), _3584, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].y), _3583, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].x) * _3582))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].w);
        _3827 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].z), _3584, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].y), _3583, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].x) * _3582))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].w);
        _3831 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].z), _3584, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].y), _3583, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].x) * _3582))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].w);
        if (!(((!(_3823 <= _2747)) || (!(_3823 >= _2746))) || (!(_3827 <= _2747)))) {
          _3842 = (_3831 >= -1.0f) && ((_3827 >= _2746) && (_3831 <= 1.0f));
          _3850 = select(_3842, 1e-05f, _3640);
          _3851 = select(_3842, _3823, _3641);
          _3852 = select(_3842, _3827, _3642);
          _3853 = select(_3842, _3831, _3643);
          _3854 = select(_3842, 1, _3644);
          _3855 = ((int)(uint)(_3842));
        } else {
          _3850 = _3640;
          _3851 = _3641;
          _3852 = _3642;
          _3853 = _3643;
          _3854 = _3644;
          _3855 = 0;
        }
        _3859 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].z), _3584, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].y), _3583, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].x) * _3582))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].w);
        _3863 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].z), _3584, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].y), _3583, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].x) * _3582))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].w);
        _3867 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].z), _3584, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].y), _3583, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].x) * _3582))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].w);
        if (!(((!(_3859 <= _2747)) || (!(_3859 >= _2746))) || (!(_3863 <= _2747)))) {
          _3878 = (_3867 >= -1.0f) && ((_3863 >= _2746) && (_3867 <= 1.0f));
          _3886 = select(_3878, 1e-05f, _3850);
          _3887 = select(_3878, _3859, _3851);
          _3888 = select(_3878, _3863, _3852);
          _3889 = select(_3878, _3867, _3853);
          _3890 = select(_3878, 0, _3854);
          _3891 = select(_3878, 1, _3855);
        } else {
          _3886 = _3850;
          _3887 = _3851;
          _3888 = _3852;
          _3889 = _3853;
          _3890 = _3854;
          _3891 = _3855;
        }
        [branch]
        if (!(_3891 == 0)) {
          _3901 = (int)(floor((_3887 * __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.x) + -0.5f));
          _3902 = (int)(floor((_3888 * __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.y) + -0.5f));
          _3905 = (uint)((uint)(_3901)) + (uint)(1);
          _3906 = (uint)((uint)(_3902)) + (uint)(1);
          if (!(((uint)_3901 > (uint)((int)((uint)(__3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.x)))) || ((uint)_3902 > (uint)((int)((uint)(__3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.y)))))) {
            _3921 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3901, _3902, _3890, 0)))).x);
            _3922 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3905, _3902, _3890, 0)))).x);
            _3923 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3901, _3906, _3890, 0)))).x);
            _3924 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3905, _3906, _3890, 0)))).x);
          } else {
            _3921 = _3816;
            _3922 = _3817;
            _3923 = _3818;
            _3924 = _3819;
          }
          if ((_3104) || ((!(_3104)) && (_sunDirection.y > _moonDirection.y))) {
            _3936 = _sunDirection.x;
            _3937 = _sunDirection.y;
            _3938 = _sunDirection.z;
          } else {
            _3936 = _moonDirection.x;
            _3937 = _moonDirection.y;
            _3938 = _moonDirection.z;
          }
          _3944 = (_3886 - (saturate(-0.0f - dot(float3(_3936, _3937, _3938), float3(_3576, _3577, _3578))) * 0.0001f)) + _3889;
          _3957 = min(((float)((bool)(_3921 > _3944))), min(min(((float)((bool)(_3922 > _3944))), ((float)((bool)(_3923 > _3944)))), ((float)((bool)(_3924 > _3944)))));
        } else {
          _3957 = _3815;
        }
        _3958 = _3004 + _3582;
        _3959 = _3005 + _3583;
        _3960 = _3006 + _3584;
        _3964 = mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].z), _3960, mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].y), _3959, (_3958 * (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].w);
        _3968 = mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].z), _3960, mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].y), _3959, (_3958 * (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].w);
        _3972 = mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].z), _3960, mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].y), _3959, (_3958 * (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].w);
        if (saturate(_3964) == _3964) {
          if ((_3972 >= 0.0001f) && ((_3972 <= 1.0f) && (saturate(_3968) == _3968))) {
            _3987 = frac((_3964 * 1024.0f) + -0.5f);
            // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
            _3991 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_3964, _3968));
            _3996 = _3972 + -0.005f;
            _4001 = select((_3991.w > _3996), 1.0f, 0.0f);
            _4003 = select((_3991.x > _3996), 1.0f, 0.0f);
            _4010 = ((select((_3991.z > _3996), 1.0f, 0.0f) - _4001) * _3987) + _4001;
            // [sem: expr_sat]
            _4016 = saturate((((((select((_3991.y > _3996), 1.0f, 0.0f) - _4003) * _3987) + _4003) - _4010) * frac((_3968 * 1024.0f) + -0.5f)) + _4010);
          } else {
            _4016 = 1.0f;  // [sem: expr_sat]
          }
        } else {
          _4016 = 1.0f;  // [sem: expr_sat]
        }
        _4022 = __3__36__0__0__g_baseColor.Load(int3(_80, _82, 0));  // [sem: _3__36__0__0__g_baseColor_load]
        _4028 = ((float)((uint)((uint)(((uint)((uint)(_4022.x)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
        _4031 = ((float)((uint)((uint)(_4022.x & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
        _4035 = ((float)((uint)((uint)(((uint)((uint)(_4022.y)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
        _4036 = _4028 * _4028;
        _4037 = _4031 * _4031;
        _4038 = _4035 * _4035;
        if ((_3104) || ((!(_3104)) && (_sunDirection.y > _moonDirection.y))) {
          if (!(_underwaterLightExtinction == 0.0f)) {
            // [sem: expr_sat]
            _4074 = saturate(((_atmosphereSeaBaseline - _viewPos.y) - _underwaterExtinctionStartDepth) / (_underwaterExtinctionEndDepth - _underwaterExtinctionStartDepth));
          } else {
            _4074 = 0.0f;  // [sem: expr_sat]
          }
          _4129 = (exp2(((-0.0f - ((_underwaterLightExtinction * _4074) * _underwatertExtinctionScale.x)) / min(_inverseExposureBoostMax, max(1.0f, _exposure0.x))) * 1.442695f) * _precomputedAmbient7.y);
        } else {
          if (!(_underwaterLightExtinction == 0.0f)) {
            // [sem: expr_sat]
            _4105 = saturate(((_atmosphereSeaBaseline - _viewPos.y) - _underwaterExtinctionStartDepth) / (_underwaterExtinctionEndDepth - _underwaterExtinctionStartDepth));
          } else {
            _4105 = 0.0f;  // [sem: expr_sat]
          }
          _4129 = ((exp2(((-0.0f - ((_underwaterLightExtinction * _4105) * _underwatertExtinctionScale.x)) / min(_inverseExposureBoostMax, max(1.0f, _exposure0.x))) * 1.442695f) * _precomputedAmbient7.w) * (0.5f - (dot(float3(_sunDirection.x, _sunDirection.y, _sunDirection.z), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z)) * 0.5f)));
        }
        _4130 = _viewPos.x + _166;
        _4132 = (_earthRadius + _viewPos.y) + _167;
        _4133 = _viewPos.z + _168;
        _4139 = sqrt(((_4133 * _4133) + (_4130 * _4130)) + (_4132 * _4132));
        _4144 = dot(float3((_4130 / _4139), (_4132 / _4139), (_4133 / _4139)), float3(_3568, _3569, _3570));
        _4147 = min(max(((_4139 - _earthRadius) / _atmosphereThickness), 16.0f), _3214);
        _4154 = max(_4147, 0.0f);
        _4160 = (-0.0f - sqrt((_4154 + _3225) * _4154)) / (_4154 + _earthRadius);
        if (_4144 > _4160) {
          _4183 = ((exp2(log2(saturate((_4144 - _4160) / (1.0f - _4160))) * 0.2f) * 0.4921875f) + 0.50390625f);
        } else {
          _4183 = ((exp2(log2(saturate((_4160 - _4144) / (_4160 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
        }
        // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
        _4186 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_4147 + -16.0f) / _3218)) * 0.5f) * 0.96875f) + 0.015625f), _4183), 0.0f);
        _4190 = (_3279 * _3278) * _4186.y;
        _4200 = exp2((_4190 + (_4186.x * _3287)) * -1.442695f);
        _4201 = exp2((_4190 + (_4186.x * _3290)) * -1.442695f);
        _4202 = exp2((_4190 + (_4186.x * _3293)) * -1.442695f);
        _4221 = sqrt((_168 * _168) + (_166 * _166));
        _4227 = (_cloudAltitude - (max(((_4221 * _4221) + -400000.0f), 0.0f) * 1e-06f)) - _viewPos.y;
        _4237 = _4227 + ((0.5f - (((float)((int)((int)((int)(uint)((int)(_3569 > 0.0f))) - (int)((int)(uint)((int)(_3569 < 0.0f)))))) * 0.5f)) * _cloudThickness);
        if (_167 < _4227) {
          _4240 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3568, _3569, _3570));
          _4246 = select((abs(_4240) < 1e-08f), 1e+08f, ((_4237 - dot(float3(0.0f, 1.0f, 0.0f), float3(_166, _167, _168))) / _4240));
          _4252 = ((_4246 * _3568) + _166);
          _4253 = _4237;
          _4254 = ((_4246 * _3570) + _168);
        } else {
          _4252 = _166;
          _4253 = _167;
          _4254 = _168;
        }
        _4268 = saturate(abs(_3569) * 4.0f);  // [sem: expr_sat]
        _4270 = (_4268 * _4268) * exp2((_3371 * _3370) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_4252 * 5e-05f) + 0.5f), ((_4253 - _4227) / _cloudThickness), ((_4254 * 5e-05f) + 0.5f)), 0.0f)).x));
        _4277 = ((1.0f - _4270) * saturate(((_167 - _cloudThickness) - _4227) * 0.1f)) + _4270;
        _4278 = _4277 * (((_4201 * 0.33951f) + (_4200 * 0.61312f)) + (_4202 * 0.04737f));
        _4279 = _4277 * (((_4201 * 0.91636f) + (_4200 * 0.0702f)) + (_4202 * 0.01345f));
        _4280 = _4277 * (((_4201 * 0.10958f) + (_4200 * 0.02062f)) + (_4202 * 0.8698f));
        _4296 = ((max(0.0f, (0.3f - dot(float3(_126, _127, _128), float3(_3568, _3569, _3570)))) * 0.15734209f) * saturate(min(_3957, _4016))) * _4129;
        // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
        // Description: The game converts this direct beam's transmittance to working space a second time here, on a value the lines above already converted; because the matrix rows sum to one that second pass only desaturates. On uses the single conversion, so low-sun light keeps the colour of the sky it arrives through, while every other factor of the term is unchanged. Off is the exact vanilla double conversion. The neighbouring conversion in the same product is applied to a separately derived vector and stays vanilla in both states.
        _4307 = (((_4296 * (((_4036 * 0.61312f) + (_4037 * 0.33951f)) + (_4038 * 0.04737f))) * ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? _4278 : (((_4278 * 0.61312f) + (_4279 * 0.33951f)) + (_4280 * 0.04737f)))) + _3545);
        _4308 = (((_4296 * (((_4036 * 0.0702f) + (_4037 * 0.91636f)) + (_4038 * 0.01345f))) * ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? _4279 : (((_4278 * 0.0702f) + (_4279 * 0.91636f)) + (_4280 * 0.01345f)))) + _3546);
        _4309 = (((_4296 * (((_4036 * 0.02062f) + (_4037 * 0.10958f)) + (_4038 * 0.8698f))) * ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? _4280 : (((_4278 * 0.02062f) + (_4279 * 0.10958f)) + (_4280 * 0.8698f)))) + _3547);
        // RenoDX: <<< [Patch: DirectLightMatrixFix]
      } else {
        _4307 = _3545;
        _4308 = _3546;
        _4309 = _3547;
      }
      _4310 = (_renderParams2.z * _2413) * _4307;
      _4311 = (_renderParams2.z * _2414) * _4308;
      _4312 = (_renderParams2.z * _2415) * _4309;
      _4316 = _4310 + _2324;
      _4317 = _4311 + _2325;
      _4318 = _4312 + _2326;
      _4329 = _2334;
      _4330 = (((max(_2324, _4310) - _4316) * _2336) + _4316);
      _4331 = (((max(_2325, _4311) - _4317) * _2336) + _4317);
      _4332 = (((max(_2326, _4312) - _4318) * _2336) + _4318);
    } else {
      _4329 = 1000.0f;
      _4330 = _2324;
      _4331 = _2325;
      _4332 = _2326;
    }
    if (!_1011) {
      __3__38__0__1__g_raytracingHitResultUAV[int2(_80, _82)] = float4(_201, _202, _203, select((_4329 <= 0.0f), 1000.0f, _4329));
    }
    if ((_4329 > 128.0f) && (dot(float3(_4330, _4331, _4332), float3(0.212671f, 0.71516f, 0.072169f)) == 0.0f)) {
      _4343 = 1;
      while(true) {
        _4345 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4343) + (int)(20)))];
        _4373 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4343) + (int)(36)))];
        // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
        // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
        float3 _rndx_surfel_jitter_4276 = RenoDXSurfelVoxelJitter(float3(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x + _2340) * _4345.w) + _4373.x, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y + _2341) * _4345.w) + _4373.y, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z + _2342) * _4345.w) + _4373.z), float2(_83, _84), _181, _frameNumber.x);
        _4383 = (int)(floor(_rndx_surfel_jitter_4276.x));
        _4384 = (int)(floor(_rndx_surfel_jitter_4276.y));
        _4385 = (int)(floor(_rndx_surfel_jitter_4276.z));
        // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
        if (!(((((int)_4383 >= (int)((int)(_4345.x + -63.0f))) && ((int)_4383 < (int)((int)(_4345.x + 63.0f)))) && (((int)_4384 >= (int)((int)(_4345.y + -31.0f))) && ((int)_4384 < (int)((int)(_4345.y + 31.0f))))) && (((int)_4385 >= (int)((int)(_4345.z + -63.0f))) && ((int)_4385 < (int)((int)(_4345.z + 63.0f)))))) {
          _4398 = (int)(_4343) + (int)(1);
          if ((uint)_4398 < (uint)8) {
            _4343 = _4398;
            continue;
          } else {
            _4401 = -10000;
          }
        } else {
          _4401 = _4343;
        }
        if (!((uint)_4401 > (uint)3)) {
          _4421 = 1.0f / ((float)((uint)((uint)(1) << (_4401 & 31))));
          _4425 = frac(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.z * _2342) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z) * _4421);
          // [sem: expr_sat]
          _4442 = saturate(1.0f - ((__3__36__0__1__g_skyVisibilityVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3((((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.x * _2340) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x) * _4421), (((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.y * _2341) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y) * _4421), (((((float)((uint)((uint)((uint)(_4401)) * (uint)(66)))) + 1.0f) + ((select((_4425 < 0.0f), 1.0f, 0.0f) + _4425) * 64.0f)) * 0.003787879f)), 0.0f)).x));
        } else {
          _4442 = 1.0f;  // [sem: expr_sat]
        }
        _4445 = _renderParams.w * _4442;
        _4446 = (_1003 == 0.0f);
        // [sem: _3__36__0__0__g_environmentColor_sampleLod]
        _4454 = __3__36__0__0__g_environmentColor.SampleLevel(__3__40__0__0__g_samplerTrilinear, float3(select(_4446, (-0.0f - _207), _1204), select(_4446, _208, _1205), select(_4446, (-0.0f - _209), _1206)), 4.0f);
        _4468 = ((_4445 * select(_4446, 0.03125f, _1000)) * _4454.x);
        _4469 = ((_4445 * select(_4446, 0.03125f, _1001)) * _4454.y);
        _4470 = ((_4445 * select(_4446, 0.03125f, _1002)) * _4454.z);
        break;
      }
    } else {
      _4468 = _4330;
      _4469 = _4331;
      _4470 = _4332;
    }
    _4477 = saturate(1.0f - saturate(_2327));  // [sem: expr_sat]
    _4481 = (_4477 - (_renderParams2.w * _4477)) + _renderParams2.w;
    // [sem: _3__36__0__0__g_environmentColor_sampleLod]
    _4485 = __3__36__0__0__g_environmentColor.SampleLevel(__3__40__0__0__g_samplerTrilinear, float3(_207, _208, _209), 4.0f);
    _4491 = _renderParams.w * _4481;
    _4492 = _4491 * _4485.x;
    _4493 = _4491 * _4485.y;
    _4494 = _4491 * _4485.z;
    _4499 = dot(float3(_4492, _4493, _4494), float3(0.212671f, 0.71516f, 0.072169f));
    _4500 = min((max(0.01f, _exposure3.w) * 2048.0f), _4499);
    _4504 = max(1e-09f, _4499);
    _4514 = ((__3__36__0__0__g_raytracingDiffuseRayInversePDF.Load(int3(_80, _82, 0))).x) * 2.0f;
    _4515 = _4514 * (((_4500 * _4492) / _4504) + (_renderParams2.y * _4468));
    _4516 = _4514 * (((_4500 * _4493) / _4504) + (_renderParams2.y * _4469));
    _4517 = _4514 * (((_4500 * _4494) / _4504) + (_renderParams2.y * _4470));
    if (!(_renderParams.y == 0.0f)) {
      _4522 = saturate(dot(float3(_126, _127, _128), float3(_207, _208, _209)));  // [sem: expr_sat]
      _4527 = (_4522 * _4515);
      _4528 = (_4522 * _4516);
      _4529 = (_4522 * _4517);
    } else {
      _4527 = _4515;
      _4528 = _4516;
      _4529 = _4517;
    }
    if ((((_99 & 126) == 96) || (_103 == 98)) && (_171 < 1000.0f)) {
      _4539 = (float)((uint)((uint)(_frameNumber.x)));
      _4550 = (frac(((_4539 * 92.0f) + _83) * 0.0078125f) * 128.0f) + -64.34062f;
      _4551 = (frac(((_4539 * 71.0f) + _84) * 0.0078125f) * 128.0f) + -72.46562f;
      _4556 = frac(dot(float3((_4550 * _4550), (_4551 * _4551), (_4551 * _4550)), float3(20.390625f, 60.703125f, 2.4281209f)));
      _4563 = (float)((uint)((uint)(((int)((uint)((uint)(_frameNumber.x)) * (uint)(91))) & 15)));
      _4574 = (int)min((uint)(15), (uint)(((int)((uint)(frac(frac(dot(float2(((_4563 * 32.665f) + _83), ((_4563 * 11.815f) + _84)), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 16.0f)))));
      _4587 = 0.27749997f / ((((float)((uint)((uint)(reversebits(_4574) ^ ((int)((uint)(_4556 * 2.8747837e+08f))))))) * 3.958121e-10f) + 0.14999998f);
      _4588 = frac((((float)((uint)((uint)(_4574)))) * 0.0625f) + (((float)((uint)((uint)(((int)((uint)(_4556 * 5.1540816e+07f))) & 65535)))) * 1.5258789e-05f)) * 6.2831855f;
      _4591 = saturate((_4587 * _4587) * -0.58823526f);  // [sem: expr_sat]
      _4594 = sqrt(1.0f - (_4591 * _4591));
      _4597 = cos(_4588) * _4594;
      _4598 = sin(_4588) * _4594;
      _4600 = -0.0f - _127;
      _4603 = select((_128 <= -0.0f), 1.0f, -1.0f);
      _4605 = 1.0f / (_4603 - _128);
      _4606 = -0.0f - _4605;
      _4608 = (_126 * _4606) * _127;
      _4609 = _4603 * _126;
      _4618 = mad(_4591, (-0.0f - _126), mad(_4598, _4608, ((((_4609 * _126) * _4606) + 1.0f) * _4597)));
      _4622 = mad(_4591, _4600, mad(_4598, (((_127 * _4600) * _4605) + _4603), ((_4597 * _4603) * _4608)));
      _4625 = mad(_4591, (-0.0f - _128), mad(_4598, _127, (_4609 * _4597)));
      _4630 = ((frac(frac(dot(float2(_83, _84), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 0.1f) + 0.01f) * __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x;
      _4632 = 0;
      while(true) {
        _4634 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4632) + (int)(20)))];
        _4662 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4632) + (int)(36)))];
        // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
        // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
        float3 _rndx_surfel_jitter_4565 = RenoDXSurfelVoxelJitter(float3(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x + _166) * _4634.w) + _4662.x, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y + _167) * _4634.w) + _4662.y, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z + _168) * _4634.w) + _4662.z), float2(_83, _84), _181, _frameNumber.x);
        _4672 = (int)(floor(_rndx_surfel_jitter_4565.x));
        _4673 = (int)(floor(_rndx_surfel_jitter_4565.y));
        _4674 = (int)(floor(_rndx_surfel_jitter_4565.z));
        // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
        if (!(((((int)_4672 >= (int)((int)(_4634.x + -63.0f))) && ((int)_4672 < (int)((int)(_4634.x + 63.0f)))) && (((int)_4673 >= (int)((int)(_4634.y + -31.0f))) && ((int)_4673 < (int)((int)(_4634.y + 31.0f))))) && (((int)_4674 >= (int)((int)(_4634.z + -63.0f))) && ((int)_4674 < (int)((int)(_4634.z + 63.0f)))))) {
          _4687 = (int)(_4632) + (int)(1);
          if ((uint)_4687 < (uint)8) {
            _4632 = _4687;
            continue;
          } else {
            _4690 = -10000;
          }
        } else {
          _4690 = _4632;
        }
        if (!((_4690 == -10000) || ((int)_4690 > (int)4))) {
          _4703 = 0;
          _4704 = 1.0f;
          _4705 = 0.0f;
          _4706 = 0.0f;
          _4707 = 0.0f;
          _4708 = 0.05f;
          _4709 = ((_4630 * _4625) + _168);
          _4710 = ((_4630 * _4622) + _167);
          _4711 = ((_4630 * _4618) + _166);
          while(true) {
            _4713 = 0;
            while(true) {
              _4715 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4713) + (int)(20)))];
              _4734 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4713) + (int)(36)))];
              _4738 = ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x + _4711) * _4715.w) + _4734.x;
              _4739 = ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y + _4710) * _4715.w) + _4734.y;
              _4740 = ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z + _4709) * _4715.w) + _4734.z;
              if (!((_4740 >= (_4715.z + -63.0f)) && ((_4738 >= (_4715.x + -63.0f)) && (_4739 >= (_4715.y + -31.0f)))) || (((_4740 >= (_4715.z + -63.0f)) && ((_4738 >= (_4715.x + -63.0f)) && (_4739 >= (_4715.y + -31.0f)))) && (!((_4740 < (_4715.z + 63.0f)) && ((_4738 < (_4715.x + 63.0f)) && (_4739 < (_4715.y + 31.0f))))))) {
                _4756 = (int)(_4713) + (int)(1);
                if ((int)_4756 < (int)8) {
                  _4713 = _4756;
                  continue;
                } else {
                  _5326 = _4707;
                  _5327 = _4706;
                  _5328 = _4705;
                  _5329 = 0.0f;
                }
              } else {
                if ((uint)_4713 > (uint)3) {
                  _5321 = _4707;
                  _5322 = _4706;
                  _5323 = _4705;
                  _5324 = 0.0f;
                  _5326 = _5321;
                  _5327 = _5322;
                  _5328 = _5323;
                  _5329 = _5324;
                } else {
                  _4761 = max(0.05f, (__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x * 0.05f));
                  _4763 = 0;
                  while(true) {
                    _4765 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4763) + (int)(20)))];
                    _4793 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4763) + (int)(36)))];
                    // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
                    // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
                    float3 _rndx_surfel_jitter_4696 = RenoDXSurfelVoxelJitter(float3(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x + _4711) * _4765.w) + _4793.x, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y + _4710) * _4765.w) + _4793.y, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z + _4709) * _4765.w) + _4793.z), float2(_83, _84), _181, _frameNumber.x);
                    _4803 = (int)(floor(_rndx_surfel_jitter_4696.x));
                    _4804 = (int)(floor(_rndx_surfel_jitter_4696.y));
                    _4805 = (int)(floor(_rndx_surfel_jitter_4696.z));
                    // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
                    if (((((int)_4803 >= (int)((int)(_4765.x + -63.0f))) && ((int)_4803 < (int)((int)(_4765.x + 63.0f)))) && (((int)_4804 >= (int)((int)(_4765.y + -31.0f))) && ((int)_4804 < (int)((int)(_4765.y + 31.0f))))) && (((int)_4805 >= (int)((int)(_4765.z + -63.0f))) && ((int)_4805 < (int)((int)(_4765.z + 63.0f))))) {
                      _4826 = (_4803 & 127);
                      _4827 = (_4804 & 63);
                      _4828 = (_4805 & 127);
                      _4829 = _4763;
                    } else {
                      _4818 = (int)(_4763) + (int)(1);
                      if ((uint)_4818 < (uint)8) {
                        _4763 = _4818;
                        continue;
                      } else {
                        _4826 = -10000;
                        _4827 = -10000;
                        _4828 = -10000;
                        _4829 = -10000;
                      }
                    }
                    if (!((uint)_4829 > (uint)5)) {
                      _4843 = (((uint)(__3__36__0__0__g_surfelIndicesVoxelsTextures.Load(int4(_4826, _4827, ((int)((uint)((uint)((int)((int)((uint)((uint)(_4829)) * (uint)(130))) | (int)(1))) + (uint)((uint)(_4828)))), 0)))).x) & 4194303;
                      _4847 = (_4843 != 0) && ((uint)((int)(_4843) + (int)(4)) < (uint)3145729);
                      _4848 = select(_4847, _4826, -10000);
                      _4849 = select(_4847, _4827, -10000);
                      _4850 = select(_4847, _4828, -10000);
                      _4851 = select(_4847, _4829, -10000);
                      _4853 = (((float)((int)((int)((uint)(1) << (_4829 & 31))))) * 0.5f) * __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x;
                      _4858 = 0;
                      while(true) {
                        _4860 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4858) + (int)(20)))];
                        _4888 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4858) + (int)(36)))];
                        // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
                        // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
                        float3 _rndx_surfel_jitter_4791 = RenoDXSurfelVoxelJitter(float3((((_4711 - _4853) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x) * _4860.w) + _4888.x, (((_4710 - _4853) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y) * _4860.w) + _4888.y, (((_4709 - _4853) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z) * _4860.w) + _4888.z), float2(_83, _84), _181, _frameNumber.x);
                        _4898 = (int)(floor(_rndx_surfel_jitter_4791.x));
                        _4899 = (int)(floor(_rndx_surfel_jitter_4791.y));
                        _4900 = (int)(floor(_rndx_surfel_jitter_4791.z));
                        // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
                        if (((((int)_4898 >= (int)((int)(_4860.x + -63.0f))) && ((int)_4898 < (int)((int)(_4860.x + 63.0f)))) && (((int)_4899 >= (int)((int)(_4860.y + -31.0f))) && ((int)_4899 < (int)((int)(_4860.y + 31.0f))))) && (((int)_4900 >= (int)((int)(_4860.z + -63.0f))) && ((int)_4900 < (int)((int)(_4860.z + 63.0f))))) {
                          _4921 = (_4898 & 127);
                          _4922 = (_4899 & 63);
                          _4923 = (_4900 & 127);
                          _4924 = _4858;
                        } else {
                          _4913 = (int)(_4858) + (int)(1);
                          if ((uint)_4913 < (uint)8) {
                            _4858 = _4913;
                            continue;
                          } else {
                            _4921 = -10000;
                            _4922 = -10000;
                            _4923 = -10000;
                            _4924 = -10000;
                          }
                        }
                        if (!((uint)_4924 > (uint)5)) {
                          if (_4843 == 0) {
                            _4930 = 0;
                            _4931 = _4851;
                            _4932 = _4850;
                            _4933 = _4849;
                            _4934 = _4848;
                            while(true) {
                              _4943 = 0;
                              _4944 = _4931;
                              _4945 = _4932;
                              _4946 = _4933;
                              _4947 = _4934;
                              while(true) {
                                _4954 = 0;
                                while(true) {
                                  _4955 = (int)(_4954) + (int)(_4921);
                                  _4956 = (int)(_4943) + (int)(_4922);
                                  _4957 = (int)(_4930) + (int)(_4923);
                                  bool __branch_chain_4953;
                                  if (((uint)_4956 > (uint)63) || ((uint)((int)(_4955) | (int)(_4957)) > (uint)127)) {
                                    _4975 = 0;
                                    __branch_chain_4953 = true;
                                  } else {
                                    _4969 = (((uint)(__3__36__0__0__g_surfelIndicesVoxelsTextures.Load(int4(_4955, _4956, ((int)((uint)((uint)(_4957)) + (uint)((uint)((int)((int)((uint)((uint)(_4924)) * (uint)(130))) | (int)(1))))), 0)))).x) & 4194303;
                                    if (!((_4969 != 0) && ((uint)((int)(_4969) + (int)(4)) < (uint)3145729))) {
                                      _4975 = _4969;
                                      __branch_chain_4953 = true;
                                    } else {
                                      _4981 = _4955;
                                      _4982 = _4956;
                                      _4983 = _4957;
                                      _4984 = _4924;
                                      _4985 = _4969;
                                      __branch_chain_4953 = false;
                                    }
                                  }
                                  if (__branch_chain_4953) {
                                    _4976 = (int)(_4954) + (int)(1);
                                    if (((int)_4976 < (int)2) && (_4975 == 0)) {
                                      _4954 = _4976;
                                      continue;
                                    } else {
                                      _4981 = _4947;
                                      _4982 = _4946;
                                      _4983 = _4945;
                                      _4984 = _4944;
                                      _4985 = _4975;
                                    }
                                  }
                                  _4986 = (int)(_4943) + (int)(1);
                                  if (((int)_4986 < (int)2) && (_4985 == 0)) {
                                    _4943 = _4986;
                                    _4944 = _4984;
                                    _4945 = _4983;
                                    _4946 = _4982;
                                    _4947 = _4981;
                                    __loop_jump_target = 4942;
                                    break;
                                  }
                                  while(true) {
                                    _4949 = (int)(_4930) + (int)(1);
                                    if (((int)_4949 < (int)2) && (_4985 == 0)) {
                                      _4930 = _4949;
                                      _4931 = _4984;
                                      _4932 = _4983;
                                      _4933 = _4982;
                                      _4934 = _4981;
                                      __loop_jump_target = 4929;
                                      break;
                                    }
                                    while(true) {
                                      _4937 = _4984;
                                      _4938 = _4983;
                                      _4939 = _4982;
                                      _4940 = _4981;
                                      break;
                                    }
                                    break;
                                  }
                                  if (__loop_jump_target != -1) {
                                    break;
                                  }
                                  break;
                                }
                                if (__loop_jump_target == 4942) {
                                  __loop_jump_target = -1;
                                  continue;
                                }
                                if (__loop_jump_target != -1) {
                                  break;
                                }
                                break;
                              }
                              if (__loop_jump_target == 4929) {
                                __loop_jump_target = -1;
                                continue;
                              }
                              if (__loop_jump_target != -1) {
                                break;
                              }
                              break;
                            }
                          } else {
                            _4937 = _4851;
                            _4938 = _4850;
                            _4939 = _4849;
                            _4940 = _4848;
                          }
                          if ((uint)_4937 < (uint)6) {
                            _4991 = (uint)((uint)(_4937)) * (uint)(130);
                            _4997 = (((uint)(__3__36__0__0__g_surfelIndicesVoxelsTextures.Load(int4(_4940, _4939, ((int)((uint)((uint)((int)(_4991) | (int)(1))) + (uint)((uint)(_4938)))), 0)))).x) & 4194303;
                            if ((_4997 != 0) && ((uint)((int)(_4997) + (int)(4)) < (uint)3145729)) {
                              _5004 = (uint)(1) << (_4937 & 31);
                              _5006 = ((float)((int)(_5004))) * __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x;
                              _5008 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_4937)) + (uint)(20)))];
                              _5044 = 0.0f;
                              _5045 = 0.0f;
                              _5046 = 0.0f;
                              _5047 = 0.0f;
                              _5048 = 0;
                              while(true) {
                                _5050 = (int)((int)(_4997) + (int)(-1)) + (int)(_5048);
                                _5053 = __3__37__0__0__g_surfelDataBuffer[_5050]._baseColor;
                                _5055 = __3__37__0__0__g_surfelDataBuffer[_5050]._normal;
                                _5058 = __3__37__0__0__g_surfelDataBuffer[_5050]._radius;
                                if (!(_5053 == 0)) {
                                  _5061 = __3__37__0__0__g_surfelDataBuffer[_5050]._radiance.z;
                                  _5062 = __3__37__0__0__g_surfelDataBuffer[_5050]._radiance.y;
                                  _5063 = __3__37__0__0__g_surfelDataBuffer[_5050]._radiance.x;
                                  _5069 = (float)((uint)((uint)(_5053 & 255)));
                                  _5070 = (float)((uint)((uint)(((uint)((uint)(_5053)) >> 8) & 255)));
                                  _5071 = (float)((uint)((uint)(((uint)((uint)(_5053)) >> 16) & 255)));
                                  _5096 = select(((_5069 * 0.003921569f) < 0.04045f), (_5069 * 0.000303527f), exp2(log2((_5069 * 0.003717127f) + 0.052132703f) * 2.4f));
                                  _5097 = select(((_5070 * 0.003921569f) < 0.04045f), (_5070 * 0.000303527f), exp2(log2((_5070 * 0.003717127f) + 0.052132703f) * 2.4f));
                                  _5098 = select(((_5071 * 0.003921569f) < 0.04045f), (_5071 * 0.000303527f), exp2(log2((_5071 * 0.003717127f) + 0.052132703f) * 2.4f));
                                  _5110 = (((float)((uint)((uint)(_5055 & 255)))) * 0.007874016f) + -1.0f;
                                  _5111 = (((float)((uint)((uint)(((uint)((uint)(_5055)) >> 8) & 255)))) * 0.007874016f) + -1.0f;
                                  _5112 = (((float)((uint)((uint)(((uint)((uint)(_5055)) >> 16) & 255)))) * 0.007874016f) + -1.0f;
                                  _5114 = rsqrt(dot(float3(_5110, _5111, _5112), float3(_5110, _5111, _5112)));  // [sem: invLength]
                                  _5116 = ((_5055 & 16777215) == 0);
                                  _5120 = (_5006 * 0.0019607844f) * ((float)((uint16_t)((int16_t)(_5058 & 255))));
                                  _5136 = (((((float)((uint)((uint)((uint)((uint)(_5053)) >> 24)))) * 0.003937008f) + -0.5f) * _5006) + ((((_5008.x + -63.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_4940)) + (uint)(64)) - (uint)((uint)((int)(_5008.x))))) & 127)))) * _5006) - _viewPos.x);
                                  _5137 = (((((float)((uint)((uint)((uint)((uint)(_5055)) >> 24)))) * 0.003937008f) + -0.5f) * _5006) + ((((_5008.y + -31.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_4939)) + (uint)(32)) - (uint)((uint)((int)(_5008.y))))) & 63)))) * _5006) - _viewPos.y);
                                  _5138 = (((((float)((uint16_t)((int16_t)((uint16_t)(_5058) >> 8)))) * 0.003937008f) + -0.5f) * _5006) + ((((_5008.z + -63.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_4938)) + (uint)(64)) - (uint)((uint)((int)(_5008.z))))) & 127)))) * _5006) - _viewPos.z);
                                  if (!((((_5063 < 0.0h) || ((_5096 > 1.1f) || (_5096 < 0.0f))) || ((_5062 < 0.0h) || ((_5097 > 1.1f) || (_5097 < 0.0f)))) || ((_5061 < 0.0h) || ((_5098 > 1.1f) || (_5098 < 0.0f))))) {
                                    _5160 = -0.0f - _4625;
                                    _5163 = -0.0f - _4622;
                                    _5166 = -0.0f - _4618;
                                    _5175 = -0.0f - min(0.0f, (-0.0f - float(_5063)));
                                    _5176 = -0.0f - min(0.0f, (-0.0f - float(_5062)));
                                    _5177 = -0.0f - min(0.0f, (-0.0f - float(_5061)));
                                    _5195 = _5136 - _4711;
                                    _5196 = _5137 - _4710;
                                    _5197 = _5138 - _4709;
                                    _5198 = dot(float3(_5195, _5196, _5197), float3(_5166, _5163, _5160));
                                    _5202 = _5195 - (_5198 * _5166);
                                    _5203 = _5196 - (_5198 * _5163);
                                    _5204 = _5197 - (_5198 * _5160);
                                    _5230 = 1.0f / ((float)((uint)((uint)(_5004))));
                                    _5234 = frac(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.z * _5138) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z) * _5230);
                                    _5259 = select(((int)_4937 > (int)5), 1.0f, ((saturate((saturate(dot(float3(_5166, _5163, _5160), float3(select(_5116, _5166, (_5114 * _5110)), select(_5116, _5163, (_5114 * _5111)), select(_5116, _5160, (_5114 * _5112))))) + -0.03125f) * 1.032258f) * ((float)((bool)(dot(float3(_5202, _5203, _5204), float3(_5202, _5203, _5204)) < ((_5120 * _5120) * 64.0f))))) * ((float)((bool)(((__3__36__0__1__g_signedDistanceVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3((((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.x * _5136) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x) * _5230), (((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.y * _5137) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y) * _5230), (((((float)((uint)((uint)(_4991)))) + 1.0f) + ((select((_5234 < 0.0f), 1.0f, 0.0f) + _5234) * 128.0f)) * 0.00096153846f)), 0.0f)).x) > ((_5006 * 0.25f) * (saturate((dot(float3(_5175, _5176, _5177), float3(0.212671f, 0.71516f, 0.072169f)) * 0.0001f) / _exposure3.w) + 1.0f)))))));
                                    _5266 = (((((_5097 * 0.33951f) + (_5096 * 0.61312f)) + (_5098 * 0.04737f)) * _5175) * _5259) + _5044;
                                    _5267 = (((((_5097 * 0.91636f) + (_5096 * 0.0702f)) + (_5098 * 0.01345f)) * _5176) * _5259) + _5045;
                                    _5268 = (((((_5097 * 0.10958f) + (_5096 * 0.02062f)) + (_5098 * 0.8698f)) * _5177) * _5259) + _5046;
                                    _5269 = _5259 + _5047;
                                    _5270 = (int)(_5048) + (int)(1);
                                    if ((uint)_5270 < (uint)4) {
                                      _5044 = _5266;
                                      _5045 = _5267;
                                      _5046 = _5268;
                                      _5047 = _5269;
                                      _5048 = _5270;
                                      continue;
                                    } else {
                                      _5273 = _5266;
                                      _5274 = _5267;
                                      _5275 = _5268;
                                      _5276 = _5269;
                                    }
                                  } else {
                                    _5273 = _5044;
                                    _5274 = _5045;
                                    _5275 = _5046;
                                    _5276 = _5047;
                                  }
                                } else {
                                  _5273 = _5044;
                                  _5274 = _5045;
                                  _5275 = _5046;
                                  _5276 = _5047;
                                }
                                if (_5276 > 0.0f) {
                                  _5279 = 1.0f / _5276;
                                  _5293 = (-0.0f - min(0.0f, (-0.0f - (_5273 * _5279))));
                                  _5294 = (-0.0f - min(0.0f, (-0.0f - (_5274 * _5279))));
                                  _5295 = (-0.0f - min(0.0f, (-0.0f - (_5275 * _5279))));
                                } else {
                                  _5293 = _5273;
                                  _5294 = _5274;
                                  _5295 = _5275;
                                }
                                break;
                              }
                            } else {
                              _5293 = 0.0f;
                              _5294 = 0.0f;
                              _5295 = 0.0f;
                            }
                          } else {
                            _5293 = 0.0f;
                            _5294 = 0.0f;
                            _5295 = 0.0f;
                          }
                        } else {
                          _5293 = 0.0f;
                          _5294 = 0.0f;
                          _5295 = 0.0f;
                        }
                        break;
                      }
                    } else {
                      _5293 = 0.0f;
                      _5294 = 0.0f;
                      _5295 = 0.0f;
                    }
                    _5296 = _4704 * 0.31830987f;
                    _5300 = (_5293 * _5296) + _4707;
                    _5301 = (_5294 * _5296) + _4706;
                    _5302 = (_5295 * _5296) + _4705;
                    _5305 = exp2(_4761 * -28.8539f) * _4704;
                    if (_5305 < 0.050000012f) {
                      _5321 = _5300;
                      _5322 = _5301;
                      _5323 = _5302;
                      _5324 = _4708;
                      _5326 = _5321;
                      _5327 = _5322;
                      _5328 = _5323;
                      _5329 = _5324;
                    } else {
                      _5308 = _4761 + _4708;
                      _5312 = (_4761 * _4618) + _4711;
                      _5313 = (_4761 * _4622) + _4710;
                      _5314 = (_4761 * _4625) + _4709;
                      _5315 = (int)(_4703) + (int)(1);
                      if (((uint)_5315 < (uint)32) && (_5308 < 32.0f)) {
                        _4703 = _5315;
                        _4704 = _5305;
                        _4705 = _5302;
                        _4706 = _5301;
                        _4707 = _5300;
                        _4708 = _5308;
                        _4709 = _5314;
                        _4710 = _5313;
                        _4711 = _5312;
                        __loop_jump_target = 4702;
                        break;
                      } else {
                        _5321 = _5300;
                        _5322 = _5301;
                        _5323 = _5302;
                        _5324 = 0.0f;
                        _5326 = _5321;
                        _5327 = _5322;
                        _5328 = _5323;
                        _5329 = _5324;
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
            if (__loop_jump_target == 4702) {
              __loop_jump_target = -1;
              continue;
            }
            if (__loop_jump_target != -1) {
              break;
            }
            break;
          }
        } else {
          _5326 = 0.0f;
          _5327 = 0.0f;
          _5328 = 0.0f;
          _5329 = 0.0f;
        }
        if (_5329 > 0.0f) {
          _5341 = (_5329 * _4618) + _166;
          _5342 = (_5329 * _4622) + _167;
          _5343 = (_5329 * _4625) + _168;
          _5346 = (_sunDirection.y > 0.0f);
          if ((_5346) || ((!(_5346)) && (_sunDirection.y > _moonDirection.y))) {
            _5358 = _sunDirection.x;
            _5359 = _sunDirection.y;
            _5360 = _sunDirection.z;
          } else {
            _5358 = _moonDirection.x;
            _5359 = _moonDirection.y;
            _5360 = _moonDirection.z;
          }
          if ((_5346) || ((!(_5346)) && (_sunDirection.y > _moonDirection.y))) {
            if (!(_underwaterLightExtinction == 0.0f)) {
              // [sem: expr_sat]
              _5384 = saturate(((_atmosphereSeaBaseline - _underwaterExtinctionStartDepth) - _viewPos.y) / (_underwaterExtinctionEndDepth - _underwaterExtinctionStartDepth));
            } else {
              _5384 = 0.0f;  // [sem: expr_sat]
            }
            _5442 = (exp2(((-0.0f - ((_underwaterLightExtinction * _5384) * _underwatertExtinctionScale.x)) / min(_inverseExposureBoostMax, max(1.0f, _exposure0.x))) * 1.442695f) * _precomputedAmbient7.y);
          } else {
            if (!(_underwaterLightExtinction == 0.0f)) {
              // [sem: expr_sat]
              _5418 = saturate(((_atmosphereSeaBaseline - _underwaterExtinctionStartDepth) - _viewPos.y) / (_underwaterExtinctionEndDepth - _underwaterExtinctionStartDepth));
            } else {
              _5418 = 0.0f;  // [sem: expr_sat]
            }
            _5442 = ((exp2(((-0.0f - ((_underwaterLightExtinction * _5418) * _underwatertExtinctionScale.x)) / min(_inverseExposureBoostMax, max(1.0f, _exposure0.x))) * 1.442695f) * _precomputedAmbient7.w) * (0.5f - (dot(float3(_sunDirection.x, _sunDirection.y, _sunDirection.z), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z)) * 0.5f)));
          }
          _5449 = _viewPos.x + _5341;
          _5451 = (_earthRadius + _5342) + _viewPos.y;
          _5452 = _viewPos.z + _5343;
          _5458 = sqrt(((_5449 * _5449) + (_5451 * _5451)) + (_5452 * _5452));
          _5463 = dot(float3((_5449 / _5458), (_5451 / _5458), (_5452 / _5458)), float3(_5358, _5359, _5360));
          _5469 = min(max(((_5458 - _earthRadius) / _atmosphereThickness), 16.0f), (_atmosphereThickness + -16.0f));
          _5477 = max(_5469, 0.0f);
          _5484 = (-0.0f - sqrt((_5477 + (_earthRadius * 2.0f)) * _5477)) / (_5477 + _earthRadius);
          if (_5463 > _5484) {
            _5507 = ((exp2(log2(saturate((_5463 - _5484) / (1.0f - _5484))) * 0.2f) * 0.4921875f) + 0.50390625f);
          } else {
            _5507 = ((exp2(log2(saturate((_5484 - _5463) / (_5484 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
          }
          // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
          _5512 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_5469 + -16.0f) / (_atmosphereThickness + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _5507), 0.0f);
          _5534 = ((_5512.y * 2e-05f) * _mieAerosolDensity) * (_mieAerosolAbsorption + 1.0f);  // [sem: _3__36__0__0__g_texNetDensity_sampleLod_derived]
          _5552 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 16) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * 2.0556001e-06f)) * _5512.x) + _5534) * -1.442695f);
          _5553 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 8) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * 4.9788005e-06f)) * _5512.x) + _5534) * -1.442695f);
          _5554 = exp2(((((_ozoneRatio * 2.1360002e-07f) + (((float)((uint)((uint)(_rayleighScatteringColor & 255)))) * 1.9607843e-07f)) * _5512.x) + _5534) * -1.442695f);
          _5573 = sqrt((_5341 * _5341) + (_5343 * _5343));
          _5581 = (_cloudAltitude - (max(((_5573 * _5573) + -400000.0f), 0.0f) * 1e-06f)) - _viewPos.y;
          _5593 = (_cloudThickness * (0.5f - (((float)((int)((int)((int)(uint)((int)(_5359 > 0.0f))) - (int)((int)(uint)((int)(_5359 < 0.0f)))))) * 0.5f))) + _5581;
          if (_5342 < _5581) {
            _5596 = dot(float3(0.0f, 1.0f, 0.0f), float3(_5358, _5359, _5360));
            _5602 = select((abs(_5596) < 1e-08f), 1e+08f, ((_5593 - dot(float3(0.0f, 1.0f, 0.0f), float3(_5341, _5342, _5343))) / _5596));
            _5608 = ((_5602 * _5358) + _5341);
            _5609 = _5593;
            _5610 = ((_5602 * _5360) + _5343);
          } else {
            _5608 = _5341;
            _5609 = _5342;
            _5610 = _5343;
          }
          _5630 = saturate(abs(_5359) * 4.0f);  // [sem: expr_sat]
          _5632 = (_5630 * _5630) * exp2(((_distanceScale * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_5608 * 5e-05f) + 0.5f), ((_5609 - _5581) / _cloudThickness), ((_5610 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_cloudScatteringCoefficient / _distanceScale));
          _5639 = ((1.0f - _5632) * saturate(((_5342 - _cloudThickness) - _5581) * 0.1f)) + _5632;
          _5640 = _5639 * (((_5553 * 0.33951f) + (_5552 * 0.61312f)) + (_5554 * 0.04737f));
          _5641 = _5639 * (((_5553 * 0.91636f) + (_5552 * 0.0702f)) + (_5554 * 0.01345f));
          _5642 = _5639 * (((_5553 * 0.10958f) + (_5552 * 0.02062f)) + (_5554 * 0.8698f));
          _5665 = (_viewPos.x - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].x)) + _5341;
          _5666 = (_viewPos.y - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].y)) + _5342;
          _5667 = (_viewPos.z - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].z)) + _5343;
          _5687 = mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].z), _5667, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].y), _5666, (_5665 * (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].w);
          _5691 = mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].z), _5667, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].y), _5666, (_5665 * (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].w);
          _5698 = 2.0f / __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.y;
          _5699 = 1.0f - _5698;
          _5706 = (((!(_5687 <= _5699)) || (!(_5687 >= _5698))) || (!(_5691 <= _5699))) || (!(_5691 >= _5698));
          _5718 = (_viewPos.x - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].x)) + _5341;
          _5719 = (_viewPos.y - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].y)) + _5342;
          _5720 = (_viewPos.z - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].z)) + _5343;
          _5740 = mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].z), _5720, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].y), _5719, (_5718 * (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].w);
          _5744 = mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].z), _5720, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].y), _5719, (_5718 * (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].w);
          _5755 = (((!(_5740 <= _5699)) || (!(_5740 >= _5698))) || (!(_5744 <= _5699))) || (!(_5744 >= _5698));
          _5756 = select(_5755, select(_5706, -1, 1), 0);
          _5757 = select(_5755, select(_5706, 0.0f, _5687), _5740);
          _5758 = select(_5755, select(_5706, 0.0f, _5691), _5744);
          _5759 = select(_5755, select(_5706, 0.0f, (mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].z), _5667, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].y), _5666, (_5665 * (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].w))), (mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].z), _5720, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].y), _5719, (_5718 * (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].w)));
          _5761 = select((_5755 && _5706), 0.0f, 0.001f);
          [branch]
          if (!(_5756 == -1)) {
            _5767 = (_5757 * __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.x) + -0.5f;
            _5768 = (_5758 * __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.y) + -0.5f;
            _5771 = (int)(floor(_5767));
            _5772 = (int)(floor(_5768));
            _5775 = (uint)((uint)(_5771)) + (uint)(1);
            _5776 = (uint)((uint)(_5772)) + (uint)(1);
            if (!(((uint)_5771 > (uint)((int)((uint)(__3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.x)))) || ((uint)_5772 > (uint)((int)((uint)(__3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.y)))))) {
              _5791 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_5771, _5772, _5756, 0)))).x);
              _5792 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_5775, _5772, _5756, 0)))).x);
              _5793 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_5771, _5776, _5756, 0)))).x);
              _5794 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_5775, _5776, _5756, 0)))).x);
            } else {
              _5791 = 0.0f;
              _5792 = 0.0f;
              _5793 = 0.0f;
              _5794 = 0.0f;
            }
            _5795 = (int)(_5756) << 2;
            _5797 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_5795) + (int)(111)))];
            _5803 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_5795) + (int)(112)))];
            _5809 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_5795) + (int)(113)))];
            _5815 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_5795) + (int)(114)))];
            _5820 = _5797.x * _5757;
            _5824 = _5797.y * _5757;
            _5828 = _5797.z * _5757;
            _5832 = _5797.w * _5757;
            _5835 = mad(_5809.w, _5791, mad(_5803.w, _5758, _5832)) + _5815.w;
            _5836 = (mad(_5809.x, _5791, mad(_5803.x, _5758, _5820)) + _5815.x) / _5835;
            _5837 = (mad(_5809.y, _5791, mad(_5803.y, _5758, _5824)) + _5815.y) / _5835;
            _5838 = (mad(_5809.z, _5791, mad(_5803.z, _5758, _5828)) + _5815.z) / _5835;
            _5841 = _5757 + (__3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.z * 4.0f);
            _5857 = mad(_5809.w, _5792, mad(_5803.w, _5758, (_5797.w * _5841))) + _5815.w;
            _5863 = _5758 - (__3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.w * 2.0f);
            _5875 = mad(_5809.w, _5793, mad(_5803.w, _5863, _5832)) + _5815.w;
            _5879 = ((mad(_5809.x, _5793, mad(_5803.x, _5863, _5820)) + _5815.x) / _5875) - _5836;
            _5880 = ((mad(_5809.y, _5793, mad(_5803.y, _5863, _5824)) + _5815.y) / _5875) - _5837;
            _5881 = ((mad(_5809.z, _5793, mad(_5803.z, _5863, _5828)) + _5815.z) / _5875) - _5838;
            _5882 = ((mad(_5809.x, _5792, mad(_5803.x, _5758, (_5797.x * _5841))) + _5815.x) / _5857) - _5836;
            _5883 = ((mad(_5809.y, _5792, mad(_5803.y, _5758, (_5797.y * _5841))) + _5815.y) / _5857) - _5837;
            _5884 = ((mad(_5809.z, _5792, mad(_5803.z, _5758, (_5797.z * _5841))) + _5815.z) / _5857) - _5838;
            _5887 = (_5881 * _5883) - (_5880 * _5884);
            _5890 = (_5879 * _5884) - (_5881 * _5882);
            _5893 = (_5880 * _5882) - (_5879 * _5883);
            _5895 = rsqrt(dot(float3(_5887, _5890, _5893), float3(_5887, _5890, _5893)));  // [sem: invLength]
            _5899 = frac(_5767);
            _5904 = (saturate(dot(float3(_4618, _4622, _4625), float3((_5887 * _5895), (_5890 * _5895), (_5893 * _5895)))) * 0.002f) + _5759;
            _5917 = saturate(exp2((_5791 - _5904) * 1.442695e+06f));  // [sem: expr_sat]
            _5919 = saturate(exp2((_5793 - _5904) * 1.442695e+06f));  // [sem: expr_sat]
            _5925 = ((saturate(exp2((_5792 - _5904) * 1.442695e+06f)) - _5917) * _5899) + _5917;
            _5932 = _5791;
            _5933 = _5792;
            _5934 = _5793;
            _5935 = _5794;
            // [sem: expr_sat]
            _5936 = saturate((((_5919 - _5925) + ((saturate(exp2((_5794 - _5904) * 1.442695e+06f)) - _5919) * _5899)) * frac(_5768)) + _5925);
          } else {
            _5932 = 0.0f;
            _5933 = 0.0f;
            _5934 = 0.0f;
            _5935 = 0.0f;
            _5936 = 1.0f;  // [sem: expr_sat]
          }
          _5956 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].z), _5343, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].y), _5342, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].x) * _5341))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].w);
          _5960 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].z), _5343, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].y), _5342, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].x) * _5341))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].w);
          _5964 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].z), _5343, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].y), _5342, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].x) * _5341))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].w);
          _5967 = 4.0f / __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.y;
          _5968 = 1.0f - _5967;
          if (!(((!(_5956 <= _5968)) || (!(_5956 >= _5967))) || (!(_5960 <= _5968)))) {
            _5979 = (_5964 >= -1.0f) && ((_5964 <= 1.0f) && (_5960 >= _5967));
            _5987 = ((int)(uint)(_5979));
            _5988 = select(_5979, 1, _5756);
            _5989 = select(_5979, _5956, _5757);
            _5990 = select(_5979, _5960, _5758);
            _5991 = select(_5979, _5964, _5759);
            _5992 = select(_5979, 1e-05f, _5761);
          } else {
            _5987 = 0;
            _5988 = _5756;
            _5989 = _5757;
            _5990 = _5758;
            _5991 = _5759;
            _5992 = _5761;
          }
          _6012 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].z), _5343, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].y), _5342, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].x) * _5341))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].w);
          _6016 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].z), _5343, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].y), _5342, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].x) * _5341))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].w);
          _6020 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].z), _5343, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].y), _5342, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].x) * _5341))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].w);
          if (!(((!(_6012 <= _5968)) || (!(_6012 >= _5967))) || (!(_6016 <= _5968)))) {
            _6031 = (_6020 >= -1.0f) && ((_6016 >= _5967) && (_6020 <= 1.0f));
            _6039 = select(_6031, 1, _5987);
            _6040 = select(_6031, 0, _5988);
            _6041 = select(_6031, _6012, _5989);
            _6042 = select(_6031, _6016, _5990);
            _6043 = select(_6031, _6020, _5991);
            _6044 = select(_6031, 1e-05f, _5992);
          } else {
            _6039 = _5987;
            _6040 = _5988;
            _6041 = _5989;
            _6042 = _5990;
            _6043 = _5991;
            _6044 = _5992;
          }
          [branch]
          if (!(_6039 == 0)) {
            _6054 = (int)(floor((_6041 * __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.x) + -0.5f));
            _6055 = (int)(floor((_6042 * __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.y) + -0.5f));
            _6058 = (uint)((uint)(_6054)) + (uint)(1);
            _6059 = (uint)((uint)(_6055)) + (uint)(1);
            if (!(((uint)_6054 > (uint)((int)((uint)(__3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.x)))) || ((uint)_6055 > (uint)((int)((uint)(__3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.y)))))) {
              _6074 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_6054, _6055, _6040, 0)))).x);
              _6075 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_6058, _6055, _6040, 0)))).x);
              _6076 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_6054, _6059, _6040, 0)))).x);
              _6077 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_6058, _6059, _6040, 0)))).x);
            } else {
              _6074 = _5932;
              _6075 = _5933;
              _6076 = _5934;
              _6077 = _5935;
            }
            if ((_5346) || ((!(_5346)) && (_sunDirection.y > _moonDirection.y))) {
              _6089 = _sunDirection.x;
              _6090 = _sunDirection.y;
              _6091 = _sunDirection.z;
            } else {
              _6089 = _moonDirection.x;
              _6090 = _moonDirection.y;
              _6091 = _moonDirection.z;
            }
            _6097 = (_6044 - (saturate(-0.0f - dot(float3(_6089, _6090, _6091), float3(_4618, _4622, _4625))) * 0.0001f)) + _6043;
            _6110 = min(((float)((bool)(_6074 > _6097))), min(min(((float)((bool)(_6075 > _6097))), ((float)((bool)(_6076 > _6097)))), ((float)((bool)(_6077 > _6097)))));
          } else {
            _6110 = _5936;
          }
          _6118 = (_viewPos.x - __3__35__0__0__ShadowConstantBuffer_view._shadowRelativePosition.x) + _5341;
          _6119 = (_viewPos.y - __3__35__0__0__ShadowConstantBuffer_view._shadowRelativePosition.y) + _5342;
          _6120 = (_viewPos.z - __3__35__0__0__ShadowConstantBuffer_view._shadowRelativePosition.z) + _5343;
          _6140 = mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].z), _6120, mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].y), _6119, (_6118 * (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].w);
          _6144 = mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].z), _6120, mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].y), _6119, (_6118 * (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].w);
          _6148 = mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].z), _6120, mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].y), _6119, (_6118 * (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].w);
          if (saturate(_6140) == _6140) {
            if ((_6148 >= 0.0001f) && ((_6148 <= 1.0f) && (saturate(_6144) == _6144))) {
              _6163 = frac((_6140 * 1024.0f) + -0.5f);
              // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
              _6167 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_6140, _6144));
              _6172 = _6148 + -0.005f;
              _6177 = select((_6167.w > _6172), 1.0f, 0.0f);
              _6179 = select((_6167.x > _6172), 1.0f, 0.0f);
              _6186 = ((select((_6167.z > _6172), 1.0f, 0.0f) - _6177) * _6163) + _6177;
              // [sem: expr_sat]
              _6192 = saturate((((((select((_6167.y > _6172), 1.0f, 0.0f) - _6179) * _6163) + _6179) - _6186) * frac((_6144 * 1024.0f) + -0.5f)) + _6186);
            } else {
              _6192 = 1.0f;  // [sem: expr_sat]
            }
          } else {
            _6192 = 1.0f;  // [sem: expr_sat]
          }
          _6195 = _5329 * 20.0f;
          _6196 = _6195 * _6195;
          _6205 = (((exp2(_6196 * -0.48089835f) * 3.0f) + exp2(_6196 * -1.442695f)) * 0.25f) * (saturate(min(_6110, _6192)) * _5442);
          // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
          // Description: The game converts this direct beam's transmittance to working space a second time here, on a value the lines above already converted; because the matrix rows sum to one that second pass only desaturates. On uses the single conversion, so low-sun light keeps the colour of the sky it arrives through, while every other factor of the term is unchanged. Off is the exact vanilla double conversion.
          _6210 = ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_6205 * _5640) : (_6205 * (((_5640 * 0.61312f) + (_5641 * 0.33951f)) + (_5642 * 0.04737f))));
          _6211 = ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_6205 * _5641) : (_6205 * (((_5640 * 0.0702f) + (_5641 * 0.91636f)) + (_5642 * 0.01345f))));
          _6212 = ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_6205 * _5642) : (_6205 * (((_5640 * 0.02062f) + (_5641 * 0.10958f)) + (_5642 * 0.8698f))));
          // RenoDX: <<< [Patch: DirectLightMatrixFix]
        } else {
          _6210 = -0.0f;
          _6211 = -0.0f;
          _6212 = -0.0f;
        }
        _6218 = saturate(1.0f - (_171 * 0.001f));  // [sem: expr_sat]
        _6226 = ((_6218 * (_6210 - min(0.0f, (-0.0f - _5326)))) + _4527);
        _6227 = ((_6218 * (_6211 - min(0.0f, (-0.0f - _5327)))) + _4528);
        _6228 = (((_6212 - min(0.0f, (-0.0f - _5328))) * _6218) + _4529);
        break;
      }
    } else {
      _6226 = _4527;
      _6227 = _4528;
      _6228 = _4529;
    }
    __3__38__0__1__g_diffuseResultUAV[int2(_80, _82)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - min(15000.0f, (_exposure4.x * _6226)))))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - min(15000.0f, (_exposure4.x * _6227)))))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - min(15000.0f, (_exposure4.x * _6228)))))))), (half)(half(1.0f - _4481)));
    break;
  }
}
