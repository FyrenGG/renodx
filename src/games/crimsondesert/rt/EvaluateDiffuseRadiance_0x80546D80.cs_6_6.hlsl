// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Imports "../shared.h" for the effective RenoDX option gates and injected constants, and "purkinje_common.hlsli" for the moonlight shift, used below.
#include "../shared.h"
#include "../lighting/purkinje_common.hlsli"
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

// RenoDX: >>> [Patch: SurfelVoxelJitterInPlane] [Version: 2.05.00]
// Description: A lighting lookup displaced toward a candle can select a bright surface sample in front
// of the wall and leave a square white patch behind the flame. Keep the random offset perpendicular
// to the lookup direction so samples vary across the surface at the intended depth.
float3 RenoDXSurfelVoxelJitterInPlane(float3 voxelCoord, float2 pixelCoord, float frameIndex, uint frameNumber, float3 lookupDirection) {
  float3 jittered = RenoDXSurfelVoxelJitter(voxelCoord, pixelCoord, frameIndex, frameNumber);
  float3 offset = jittered - voxelCoord;
  float lengthSq = dot(lookupDirection, lookupDirection);
  if (lengthSq > 1e-8f) {
    float3 axis = lookupDirection * rsqrt(lengthSq);
    offset -= dot(offset, axis) * axis;
  }
  return voxelCoord + offset;
}
// RenoDX: <<< [Patch: SurfelVoxelJitterInPlane]


Texture3D<float> __3__36__0__1__g_skyVisibilityVoxelsTexturesLikeUav : register(t240, space36);

Texture3D<float> __3__36__0__1__g_signedDistanceVoxelsTexturesLikeUav : register(t241, space36);

Texture3D<uint> __3__36__0__0__g_surfelIndicesVoxelsTextures : register(t232, space36);

Texture3D<uint4> __3__36__0__0__g_axisAlignedDistanceTextures : register(t233, space36);

Texture2D<float2> __3__36__0__0__g_texNetDensity : register(t37, space36);

Texture3D<float> __3__36__0__0__g_texCloudVolumeShadow : register(t209, space36);

Texture2D<float4> __3__36__0__0__g_terrainShadowDepth : register(t43, space36);

Texture2DArray<float4> __3__36__0__0__g_dynamicShadowDepthArray : register(t246, space36);

Texture2DArray<float4> __3__36__0__0__g_shadowDepthArray : register(t249, space36);

Texture2DArray<half4> __3__36__0__0__g_shadowColorArray : register(t251, space36);

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t148, space36);

TextureCube<float4> __3__36__0__0__g_environmentColor : register(t242, space36);

Texture2D<float> __3__36__0__0__g_raytracingDiffuseRayInversePDF : register(t160, space36);

Texture2D<float4> __3__36__0__0__g_raytracingBaseColor : register(t161, space36);

Texture2D<float4> __3__36__0__0__g_raytracingNormal : register(t152, space36);

StructuredBuffer<SurfelData> __3__37__0__0__g_surfelDataBuffer : register(t4, space37);

Texture2D<uint4> __3__36__0__0__g_baseColor : register(t20, space36);

Texture2D<uint> __3__36__0__0__g_sceneNormal : register(t23, space36);

Texture2D<uint> __3__36__0__0__g_depthOpaque : register(t74, space36);

Texture2D<uint> __3__36__0__0__g_depthOpaquePrev : register(t75, space36);

Texture2D<half4> __3__36__0__0__g_sceneShadowColor : register(t61, space36);

RWTexture2D<float4> __3__38__0__1__g_raytracingHitResultUAV : register(u43, space38);

RWTexture2D<half4> __3__38__0__1__g_diffuseResultUAV : register(u12, space38);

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

cbuffer __3__35__0__0__ShadowConstantBuffer : register(b36, space35) {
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

cbuffer __3__35__0__0__VoxelGlobalIlluminationConstantBuffer : register(b2, space35) {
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

cbuffer __3__35__0__0__ExposureConstantBuffer : register(b46, space35) {
  float4 _exposure0 : packoffset(c000.x);
  float4 _exposure1 : packoffset(c001.x);
  float4 _exposure2 : packoffset(c002.x);
  float4 _exposure3 : packoffset(c003.x);
  float4 _exposure4 : packoffset(c004.x);
};

cbuffer __3__35__0__0__AtmosphereConstantBuffer : register(b26, space35) {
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

cbuffer __3__35__0__0__PrecomputedAmbientConstantBuffer : register(b45, space35) {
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

cbuffer __3__35__0__0__TileConstantBuffer : register(b38, space35) {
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
  uint _enableSpecularBlur : packoffset(c005.y);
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

// The game pins this shader to 32-wide waves since 2.05.00. Without the pin AMD may compile it
// 64-wide, and that hangs the GPU with Ray Regeneration on.
[numthreads(16, 16, 1)]
[WaveSize(32)]
void main(
  uint3 SV_DispatchThreadID : SV_DispatchThreadID,
  uint3 SV_GroupID : SV_GroupID,
  uint3 SV_GroupThreadID : SV_GroupThreadID,
  uint SV_GroupIndex : SV_GroupIndex
) {
  int _51;
  int _52;
  int4 _60;
  int _61;
  int _62;
  int _63;
  int _64;
  int _70;
  int _74;
  uint _80;
  uint _82;
  float _83;
  float _84;
  float _88;
  float _89;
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
  float _131;
  float _132;
  float _133;
  float _134;
  float _136;
  float _137;
  float _138;
  float _139;
  float _141;
  float _142;
  float _143;
  float _144;
  float _146;
  float _147;
  float _148;
  float _149;
  float _165;
  float _166;
  float _167;
  float _168;
  float _170;
  float _171;
  int _177;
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
  float _964;
  float _965;
  float _966;
  float _988;
  float _989;
  float _990;
  float _997;
  float _998;
  float _999;
  float _1000;
  float _1001;
  float _1002;
  float _1003;
  float _1004;
  int _1005;
  float _1006;
  float _1007;
  float _1008;
  float _1009;
  float _1010;
  bool _1025;
  float _1185;
  float _1186;
  float _1187;
  float _1188;
  float _1196;
  float _1197;
  float _1198;
  float _1199;
  float _1200;
  float _1201;
  float _1202;
  float _1203;
  float _1204;
  int _1205;
  int _1207;
  int _1268;
  int _1269;
  float _1276;
  float _1336;
  float _1337;
  float _1338;
  float _1339;
  int _1345;
  int _1403;
  int _1438;
  float _1439;
  float _1440;
  float _1441;
  float _1442;
  float _1443;
  int _1445;
  float _1664;
  float _1665;
  float _1684;
  float _1685;
  float _1686;
  float _1687;
  float _1688;
  float _1690;
  float _1691;
  float _1692;
  float _1693;
  float _1694;
  float _1695;
  int _1712;
  int _1775;
  int _1776;
  int _1777;
  int _1778;
  int _1804;
  int _1867;
  int _1868;
  int _1869;
  int _1870;
  int _1876;
  int _1877;
  int _1878;
  int _1879;
  int _1880;
  int _1883;
  int _1884;
  int _1885;
  int _1886;
  int _1889;
  int _1890;
  int _1891;
  int _1892;
  int _1893;
  int _1900;
  int _1921;
  int _1927;
  int _1928;
  int _1929;
  int _1930;
  int _1931;
  float _1990;
  float _1991;
  float _1992;
  float _1993;
  int _1994;
  float _2225;
  float _2226;
  float _2227;
  float _2228;
  float _2245;
  float _2246;
  float _2247;
  float _2248;
  float _2276;
  float _2277;
  float _2278;
  float _2279;
  float _2280;
  bool _2294;
  float _2317;
  float _2318;
  float _2319;
  float _2320;
  float _2406;
  float _2407;
  float _2408;
  float _2552;
  float _2553;
  float _2554;
  float _2555;
  half _2556;
  half _2557;
  half _2558;
  half _2559;
  float _2697;
  float _2698;
  float _2699;
  float _2700;
  float _2701;
  float _2702;
  float _2703;
  float _2704;
  half _2705;
  half _2706;
  half _2707;
  half _2708;
  float _2759;
  float _2760;
  float _2761;
  float _2762;
  int _2763;
  int _2764;
  float _2811;
  float _2812;
  float _2813;
  float _2814;
  int _2815;
  int _2816;
  float _2846;
  float _2847;
  float _2848;
  float _2849;
  float _2968;
  float _2969;
  float _2970;
  float _2989;
  float _2990;
  float _2991;
  float _2992;
  float _3074;
  float _3109;
  float _3110;
  float _3111;
  float _3133;
  float _3165;
  float _3189;
  float _3247;
  float _3348;
  float _3349;
  float _3350;
  half _3411;
  half _3412;
  half _3413;
  float _3414;
  float _3464;
  float _3465;
  float _3466;
  float _3570;
  float _3571;
  float _3572;
  float _3573;
  float _3711;
  float _3712;
  float _3713;
  float _3714;
  float _3715;
  float _3746;
  float _3747;
  float _3748;
  float _3749;
  int _3750;
  int _3751;
  float _3782;
  float _3783;
  float _3784;
  float _3785;
  int _3786;
  int _3787;
  float _3817;
  float _3818;
  float _3819;
  float _3820;
  float _3832;
  float _3833;
  float _3834;
  float _3853;
  float _3912;
  float _3970;
  float _4001;
  float _4025;
  float _4079;
  float _4148;
  float _4149;
  float _4150;
  float _4203;
  float _4204;
  float _4205;
  float _4225;
  float _4226;
  float _4227;
  float _4228;
  int _4239;
  int _4297;
  float _4338;
  float _4364;
  float _4365;
  float _4366;
  float _4423;
  float _4424;
  float _4425;
  int _4528;
  int _4586;
  int _4600;
  float _4601;
  float _4602;
  float _4603;
  float _4604;
  float _4605;
  float _4606;
  float _4607;
  float _4608;
  int _4610;
  int _4659;
  int _4722;
  int _4723;
  int _4724;
  int _4725;
  float _4780;
  float _4781;
  float _4782;
  float _4791;
  float _4792;
  float _4793;
  float _4794;
  int _4795;
  float _4976;
  float _4977;
  float _4978;
  float _4979;
  float _4996;
  float _4997;
  float _4998;
  float _5024;
  float _5025;
  float _5026;
  float _5027;
  float _5029;
  float _5030;
  float _5031;
  float _5032;
  float _5061;
  float _5062;
  float _5063;
  float _5087;
  float _5121;
  float _5145;
  float _5210;
  float _5311;
  float _5312;
  float _5313;
  float _5494;
  float _5495;
  float _5496;
  float _5497;
  float _5635;
  float _5636;
  float _5637;
  float _5638;
  float _5639;
  int _5690;
  int _5691;
  float _5692;
  float _5693;
  float _5694;
  float _5695;
  int _5742;
  int _5743;
  float _5744;
  float _5745;
  float _5746;
  float _5747;
  float _5777;
  float _5778;
  float _5779;
  float _5780;
  float _5792;
  float _5793;
  float _5794;
  float _5813;
  float _5895;
  float _5913;
  float _5914;
  float _5915;
  float _5929;
  float _5930;
  float _5931;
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
  float _254;
  float _255;
  float _256;
  float _257;
  float _271;
  float _272;
  float _273;
  float4 _281;
  float _282;
  float _283;
  float _284;
  int _291;
  int _292;
  int _293;
  int _306;
  float _311;
  float _315;
  float _316;
  float _317;
  float _318;
  float _322;
  float _326;
  float _327;
  float _328;
  float4 _332;
  float _333;
  float _334;
  float _335;
  float _336;
  float _350;
  float _351;
  float _352;
  float4 _360;
  float _361;
  float _362;
  float _363;
  int _370;
  int _371;
  int _372;
  int _385;
  float4 _398;
  float _399;
  float _400;
  float _401;
  float _402;
  float _416;
  float _417;
  float _418;
  float4 _426;
  float _427;
  float _428;
  float _429;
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
  float _492;
  float _493;
  float _494;
  float _495;
  float _509;
  float _510;
  float _511;
  float4 _519;
  float _520;
  float _521;
  float _522;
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
  float _640;
  float _641;
  float _642;
  float _668;
  float _669;
  float _670;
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
  float _857;
  float _858;
  float _859;
  float _864;
  float _865;
  float _866;
  float _871;
  float _875;
  float _890;
  float _900;
  bool _904;
  float _914;
  float _915;
  float _916;
  float _917;
  int _918;
  float _927;
  float _946;
  float _947;
  float _948;
  float _949;
  float _951;
  float _954;
  float _955;
  float _959;
  float _980;
  float _992;
  bool _1012;
  float _1014;
  float _1021;
  float _1033;
  float _1034;
  float _1035;
  float _1036;
  float _1037;
  float _1038;
  float _1040;
  float _1041;
  float _1042;
  float _1043;
  float _1045;
  float _1046;
  float _1047;
  float _1048;
  float _1050;
  float _1051;
  float _1052;
  float _1053;
  float _1055;
  float _1056;
  float _1057;
  float _1058;
  float _1074;
  float _1077;
  float _1080;
  float _1081;
  float _1095;
  float _1096;
  int _1099;
  int _1100;
  float _1108;
  float _1120;
  float _1121;
  float _1122;
  float4 _1135;
  uint _1146;
  float _1162;
  float _1163;
  float _1164;
  float _1166;
  float _1167;
  float _1168;
  float _1169;
  float _1175;
  float _1177;
  float _1182;
  float _1189;
  float _1190;
  float4 _1209;
  float _1210;
  float _1211;
  float _1212;
  float _1213;
  float _1227;
  float _1228;
  float _1229;
  float4 _1237;
  float _1238;
  float _1239;
  float _1240;
  int _1247;
  int _1248;
  int _1249;
  int _1262;
  float _1278;
  float _1282;
  float _1284;
  float _1285;
  float _1298;
  float _1299;
  float _1300;
  float _1304;
  float _1305;
  float _1306;
  float _1310;
  float _1311;
  float _1312;
  float _1322;
  float _1343;
  float4 _1347;
  float _1348;
  float _1349;
  float _1350;
  float _1351;
  float _1365;
  float _1366;
  float _1367;
  float4 _1375;
  float _1376;
  float _1377;
  float _1378;
  int _1385;
  int _1386;
  int _1387;
  int _1400;
  float _1408;
  float _1413;
  float _1414;
  float _1415;
  bool _1419;
  bool _1420;
  bool _1421;
  float _1422;
  float _1423;
  float _1424;
  bool _1425;
  bool _1426;
  bool _1427;
  float _1432;
  float _1433;
  float _1434;
  float4 _1447;
  float _1448;
  float _1449;
  float _1450;
  float _1451;
  float _1456;
  float _1457;
  float _1458;
  float4 _1466;
  float _1467;
  float _1468;
  float _1469;
  float _1470;
  float _1471;
  float _1472;
  int _1488;
  float _1495;
  float _1496;
  float _1497;
  float _1498;
  float _1507;
  float _1508;
  float _1509;
  float _1510;
  float _1511;
  float _1512;
  int _1516;
  int _1517;
  int _1518;
  uint4 _1525;
  float _1542;
  float _1565;
  float _1566;
  float _1567;
  float _1598;
  float _1600;
  float _1607;
  float _1619;
  float _1624;
  float _1625;
  float _1641;
  float _1644;
  float _1647;
  float _1670;
  float _1671;
  float _1675;
  float _1676;
  float _1677;
  int _1678;
  int _1696;
  float _1699;
  float _1703;
  float _1704;
  float _1705;
  float4 _1714;
  float _1715;
  float _1716;
  float _1717;
  float _1718;
  float _1732;
  float _1733;
  float _1734;
  float4 _1742;
  float _1743;
  float _1744;
  float _1745;
  int _1752;
  int _1753;
  int _1754;
  int _1767;
  int _1790;
  bool _1794;
  int _1795;
  int _1796;
  int _1797;
  int _1798;
  float _1799;
  float4 _1806;
  float _1807;
  float _1808;
  float _1809;
  float _1810;
  float _1824;
  float _1825;
  float _1826;
  float4 _1834;
  float _1835;
  float _1836;
  float _1837;
  int _1844;
  int _1845;
  int _1846;
  int _1859;
  int _1895;
  int _1901;
  int _1902;
  int _1903;
  int _1915;
  int _1922;
  int _1932;
  uint _1937;
  int _1943;
  uint _1950;
  float _1952;
  float4 _1954;
  float _1955;
  float _1956;
  float _1957;
  float _1983;
  float _1984;
  float _1985;
  int _1996;
  int _1999;
  int _2001;
  int16_t _2004;
  half _2007;
  half _2008;
  half _2009;
  float _2015;
  float _2016;
  float _2017;
  float _2042;
  float _2043;
  float _2044;
  float _2056;
  float _2057;
  float _2058;
  float _2060;
  bool _2062;
  float _2066;
  float _2082;
  float _2083;
  float _2084;
  float _2106;
  float _2109;
  float _2112;
  float _2121;
  float _2122;
  float _2123;
  float _2143;
  float _2146;
  float _2149;
  float _2150;
  float _2154;
  float _2155;
  float _2156;
  float _2168;
  float _2169;
  float _2170;
  float _2175;
  float _2176;
  float _2177;
  float _2182;
  float _2186;
  float _2201;
  float _2211;
  float _2218;
  float _2219;
  float _2220;
  float _2221;
  int _2222;
  float _2231;
  float _2256;
  float _2266;
  float _2267;
  float _2268;
  float _2270;
  float _2271;
  float _2283;
  bool _2284;
  float _2298;
  float _2299;
  float _2302;
  float _2323;
  float _2327;
  float _2329;
  float _2333;
  float _2334;
  float _2335;
  float _2339;
  float _2340;
  float _2341;
  float _2343;
  float _2344;
  float _2345;
  float _2347;
  float _2348;
  float _2349;
  float _2351;
  float _2352;
  float _2353;
  float _2365;
  float _2370;
  float _2371;
  float _2380;
  float _2381;
  float _2382;
  float _2383;
  float _2393;
  half4 _2398;
  float _2412;
  float _2413;
  float _2414;
  float _2415;
  float _2416;
  float _2417;
  float _2418;
  float _2420;
  float _2421;
  float _2422;
  float _2423;
  float _2424;
  float _2425;
  float _2427;
  float _2428;
  float _2429;
  float _2431;
  float _2432;
  float _2433;
  float _2435;
  float _2436;
  float _2437;
  float _2439;
  float _2440;
  float _2441;
  float _2445;
  float _2449;
  float _2455;
  float _2456;
  float _2457;
  bool _2464;
  float _2470;
  float _2471;
  float _2472;
  float _2473;
  float _2474;
  float _2475;
  float _2477;
  float _2478;
  float _2479;
  float _2481;
  float _2482;
  float _2483;
  float _2485;
  float _2486;
  float _2487;
  float _2489;
  float _2490;
  float _2491;
  float _2495;
  float _2499;
  bool _2510;
  float _2511;
  float _2512;
  float _2513;
  int _2514;
  float _2517;
  float _2520;
  float _2521;
  int _2524;
  int _2525;
  uint _2528;
  uint _2529;
  half4 _2546;
  int _2560;
  float4 _2562;
  float _2563;
  float _2564;
  float _2565;
  float _2566;
  float4 _2568;
  float _2569;
  float _2570;
  float _2571;
  float _2572;
  float4 _2574;
  float _2575;
  float _2576;
  float _2577;
  float _2578;
  float4 _2580;
  float _2581;
  float _2582;
  float _2583;
  float _2584;
  float _2585;
  float _2589;
  float _2593;
  float _2597;
  float _2600;
  float _2601;
  float _2602;
  float _2603;
  float _2604;
  float _2606;
  float _2622;
  float _2626;
  float _2628;
  float _2640;
  float _2644;
  float _2645;
  float _2646;
  float _2647;
  float _2648;
  float _2649;
  float _2652;
  float _2655;
  float _2658;
  float _2660;
  float _2661;
  float _2662;
  float _2663;
  float _2664;
  float _2669;
  float _2682;
  float _2684;
  float _2690;
  float _2710;
  float _2711;
  float _2712;
  float _2714;
  float _2715;
  float _2716;
  float _2718;
  float _2719;
  float _2720;
  float _2722;
  float _2723;
  float _2724;
  float _2728;
  float _2732;
  float _2736;
  float _2738;
  float _2739;
  float _2740;
  bool _2751;
  float _2766;
  float _2767;
  float _2768;
  float _2770;
  float _2771;
  float _2772;
  float _2774;
  float _2775;
  float _2776;
  float _2778;
  float _2779;
  float _2780;
  float _2784;
  float _2788;
  float _2792;
  bool _2803;
  float _2819;
  int _2826;
  int _2827;
  uint _2830;
  uint _2831;
  uint _2850;
  float4 _2852;
  float _2853;
  float _2854;
  float _2855;
  float _2856;
  float4 _2858;
  float _2859;
  float _2860;
  float _2861;
  float _2862;
  float4 _2864;
  float _2865;
  float _2866;
  float _2867;
  float _2868;
  float4 _2870;
  float _2871;
  float _2872;
  float _2873;
  float _2874;
  float _2875;
  float _2879;
  float _2883;
  float _2887;
  float _2890;
  float _2891;
  float _2892;
  float _2893;
  float _2894;
  float _2896;
  float _2912;
  float _2916;
  float _2918;
  float _2930;
  float _2934;
  float _2935;
  float _2936;
  float _2937;
  float _2938;
  float _2939;
  float _2942;
  float _2945;
  float _2948;
  float _2950;
  float _2955;
  float _2959;
  float _2962;
  float _2963;
  float _2965;
  float _2966;
  float _2976;
  float _2994;
  float _2995;
  float _2996;
  float _2997;
  float _2998;
  float _2999;
  float _3000;
  float _3001;
  float _3002;
  float _3004;
  float _3005;
  float _3006;
  float _3008;
  float _3009;
  float _3010;
  float _3012;
  float _3013;
  float _3014;
  float _3016;
  float _3017;
  float _3018;
  float _3022;
  float _3026;
  float _3030;
  float _3045;
  float4 _3049;
  float _3054;
  float _3059;
  float _3061;
  float _3068;
  half _3076;
  half _3077;
  half _3078;
  half _3092;
  half _3093;
  half _3094;
  float _3096;
  bool _3097;
  float _3100;
  float _3103;
  float _3104;
  float _3106;
  float _3107;
  float _3114;
  float _3118;
  float _3120;
  float _3124;
  float _3125;
  float _3128;
  float _3135;
  float _3140;
  float _3142;
  float _3150;
  float _3152;
  float _3156;
  float _3157;
  float _3160;
  float _3167;
  float _3172;
  float _3174;
  float _3180;
  float _3181;
  float _3182;
  float _3183;
  float _3191;
  float _3192;
  float _3198;
  float _3203;
  float _3205;
  float _3207;
  float _3209;
  float _3211;
  float _3217;
  float _3218;
  float _3224;
  float2 _3252;
  int _3256;
  float _3269;
  float _3270;
  float _3271;
  float _3272;
  float _3274;
  float _3276;
  float _3280;
  float _3283;
  float _3286;
  float _3292;
  float _3293;
  float _3294;
  float _3313;
  float _3315;
  float _3321;
  float _3329;
  float _3333;
  float _3336;
  float _3342;
  float _3361;
  float _3362;
  float _3363;
  float _3364;
  float _3370;
  float _3372;
  float _3379;
  float _3380;
  float _3381;
  float _3382;
  float _3398;
  bool _3400;
  float _3424;
  float _3426;
  float _3428;
  float _3430;
  float _3432;
  float _3435;
  float _3436;
  float _3440;
  float _3441;
  float _3442;
  float _3443;
  float _3445;
  float _3455;
  float _3458;
  float _3459;
  float _3461;
  float _3462;
  float _3471;
  float _3472;
  float _3473;
  float _3474;
  float _3478;
  float _3479;
  float _3480;
  float _3484;
  float _3485;
  float _3486;
  float _3490;
  float _3494;
  bool _3505;
  float _3513;
  float _3514;
  float _3515;
  float _3519;
  float _3523;
  bool _3534;
  float _3536;
  float _3537;
  float _3538;
  float _3539;
  int _3540;
  float _3543;
  float _3546;
  float _3547;
  int _3550;
  int _3551;
  uint _3554;
  uint _3555;
  int _3574;
  float4 _3576;
  float _3577;
  float _3578;
  float _3579;
  float _3580;
  float4 _3582;
  float _3583;
  float _3584;
  float _3585;
  float _3586;
  float4 _3588;
  float _3589;
  float _3590;
  float _3591;
  float _3592;
  float4 _3594;
  float _3595;
  float _3596;
  float _3597;
  float _3598;
  float _3599;
  float _3603;
  float _3607;
  float _3611;
  float _3614;
  float _3615;
  float _3616;
  float _3617;
  float _3618;
  float _3620;
  float _3636;
  float _3640;
  float _3642;
  float _3654;
  float _3658;
  float _3659;
  float _3660;
  float _3661;
  float _3662;
  float _3663;
  float _3666;
  float _3669;
  float _3672;
  float _3674;
  float _3678;
  float _3683;
  float _3696;
  float _3698;
  float _3704;
  float _3719;
  float _3723;
  float _3727;
  bool _3738;
  float _3755;
  float _3759;
  float _3763;
  bool _3774;
  float _3790;
  int _3797;
  int _3798;
  uint _3801;
  uint _3802;
  float _3823;
  float _3826;
  float _3827;
  float _3829;
  float _3830;
  float _3840;
  float _3854;
  float _3855;
  float _3856;
  float _3860;
  float _3864;
  float _3868;
  float _3883;
  float4 _3887;
  float _3892;
  float _3897;
  float _3899;
  float _3906;
  uint4 _3918;
  float _3924;
  float _3927;
  float _3931;
  float _3932;
  float _3933;
  float _3934;
  float _3952;
  float _3956;
  float _3958;
  float _3961;
  float _3963;
  float _3965;
  float _3972;
  float _3977;
  float _3979;
  float _3987;
  float _3989;
  float _3992;
  float _3994;
  float _3996;
  float _4003;
  float _4008;
  float _4010;
  float _4016;
  float _4017;
  float _4018;
  float _4019;
  float _4026;
  float _4028;
  float _4029;
  float _4035;
  float _4040;
  float _4043;
  float _4050;
  float _4056;
  float2 _4082;
  float _4086;
  float _4096;
  float _4097;
  float _4098;
  float _4117;
  float _4123;
  float _4133;
  float _4136;
  float _4142;
  float _4164;
  float _4166;
  float _4173;
  float _4174;
  float _4175;
  float _4176;
  float _4192;
  float _4206;
  float _4207;
  float _4208;
  float _4212;
  float _4213;
  float _4214;
  float4 _4241;
  float _4242;
  float _4243;
  float _4244;
  float _4245;
  float _4259;
  float _4260;
  float _4261;
  float4 _4269;
  float _4270;
  float _4271;
  float _4272;
  int _4279;
  int _4280;
  int _4281;
  int _4294;
  float _4301;
  float _4302;
  float _4303;
  float _4308;
  float _4309;
  float _4310;
  float _4317;
  float _4321;
  float _4340;
  float _4341;
  bool _4342;
  float4 _4350;
  float _4368;
  float _4373;
  float _4374;
  float _4377;
  float4 _4381;
  float _4386;
  float _4387;
  float _4388;
  float _4389;
  float _4390;
  float _4392;
  float _4395;
  float _4396;
  float _4400;
  float _4410;
  float _4411;
  float _4412;
  float _4413;
  float _4414;
  float _4418;
  int _4434;
  float _4435;
  float _4446;
  float _4447;
  float _4452;
  float _4459;
  int _4470;
  float _4483;
  float _4484;
  float _4487;
  float _4490;
  float _4493;
  float _4494;
  float _4496;
  float _4499;
  float _4501;
  float _4502;
  float _4504;
  float _4505;
  float _4514;
  float _4518;
  float _4521;
  float _4523;
  float _4526;
  float4 _4530;
  float _4531;
  float _4532;
  float _4533;
  float _4534;
  float _4548;
  float _4549;
  float _4550;
  float4 _4558;
  float _4559;
  float _4560;
  float _4561;
  int _4568;
  int _4569;
  int _4570;
  int _4583;
  float _4598;
  float4 _4612;
  float _4613;
  float _4614;
  float _4615;
  float _4616;
  float _4621;
  float _4622;
  float _4623;
  float4 _4631;
  float _4632;
  float _4633;
  float _4634;
  float _4635;
  float _4636;
  float _4637;
  int _4653;
  float4 _4661;
  float _4662;
  float _4663;
  float _4664;
  float _4665;
  float _4679;
  float _4680;
  float _4681;
  float4 _4689;
  float _4690;
  float _4691;
  float _4692;
  int _4699;
  int _4700;
  int _4701;
  int _4714;
  int _4736;
  float _4745;
  float _4748;
  float _4749;
  float4 _4751;
  float _4752;
  float _4753;
  float _4754;
  float _4784;
  float _4785;
  float _4786;
  float _4788;
  float _4789;
  int _4797;
  int _4800;
  int _4802;
  int16_t _4805;
  half _4808;
  half _4809;
  half _4810;
  float _4816;
  float _4817;
  float _4818;
  float _4843;
  float _4844;
  float _4845;
  float _4857;
  float _4858;
  float _4859;
  float _4861;
  bool _4863;
  float _4867;
  float _4904;
  float _4907;
  float _4910;
  float _4938;
  float _4941;
  float _4944;
  float _4945;
  float _4949;
  float _4950;
  float _4951;
  float _4962;
  float _4969;
  float _4970;
  float _4971;
  float _4972;
  int _4973;
  float _4982;
  float _4999;
  float _5003;
  float _5004;
  float _5005;
  float _5008;
  float _5011;
  float _5015;
  float _5016;
  float _5017;
  int _5018;
  float _5044;
  float _5045;
  float _5046;
  float _5048;
  bool _5049;
  float _5052;
  float _5055;
  float _5056;
  float _5058;
  float _5059;
  float _5066;
  float _5070;
  float _5072;
  float _5076;
  float _5078;
  float _5079;
  float _5082;
  float _5089;
  float _5094;
  float _5096;
  float _5104;
  float _5106;
  float _5110;
  float _5112;
  float _5113;
  float _5116;
  float _5123;
  float _5128;
  float _5130;
  float _5136;
  float _5137;
  float _5138;
  float _5139;
  float _5147;
  float _5149;
  float _5150;
  float _5151;
  float _5152;
  float _5154;
  float _5155;
  float _5161;
  float _5166;
  float _5168;
  float _5172;
  float _5180;
  float _5187;
  float2 _5215;
  int _5219;
  float _5232;
  float _5233;
  float _5237;
  float _5239;
  float _5255;
  float _5256;
  float _5257;
  float _5276;
  float _5278;
  float _5284;
  float _5292;
  float _5296;
  float _5299;
  float _5305;
  float _5324;
  float _5325;
  float _5333;
  float _5335;
  float _5342;
  float _5343;
  float _5344;
  float _5345;
  float _5362;
  float _5363;
  float _5364;
  float _5368;
  float _5369;
  float _5370;
  float _5372;
  float _5373;
  float _5374;
  float _5376;
  float _5377;
  float _5378;
  float _5380;
  float _5381;
  float _5382;
  float _5384;
  float _5385;
  float _5386;
  float _5390;
  float _5394;
  float _5400;
  float _5401;
  float _5402;
  bool _5409;
  float _5415;
  float _5416;
  float _5417;
  float _5421;
  float _5422;
  float _5423;
  float _5425;
  float _5426;
  float _5427;
  float _5429;
  float _5430;
  float _5431;
  float _5433;
  float _5434;
  float _5435;
  float _5437;
  float _5438;
  float _5439;
  float _5443;
  float _5447;
  bool _5458;
  int _5459;
  float _5460;
  float _5461;
  float _5462;
  float _5464;
  float _5467;
  float _5470;
  float _5471;
  int _5474;
  int _5475;
  uint _5478;
  uint _5479;
  int _5498;
  float4 _5500;
  float _5501;
  float _5502;
  float _5503;
  float _5504;
  float4 _5506;
  float _5507;
  float _5508;
  float _5509;
  float _5510;
  float4 _5512;
  float _5513;
  float _5514;
  float _5515;
  float _5516;
  float4 _5518;
  float _5519;
  float _5520;
  float _5521;
  float _5522;
  float _5523;
  float _5527;
  float _5531;
  float _5535;
  float _5538;
  float _5539;
  float _5540;
  float _5541;
  float _5542;
  float _5544;
  float _5560;
  float _5564;
  float _5566;
  float _5578;
  float _5582;
  float _5583;
  float _5584;
  float _5585;
  float _5586;
  float _5587;
  float _5590;
  float _5593;
  float _5596;
  float _5598;
  float _5602;
  float _5607;
  float _5620;
  float _5622;
  float _5628;
  float _5641;
  float _5642;
  float _5643;
  float _5645;
  float _5646;
  float _5647;
  float _5649;
  float _5650;
  float _5651;
  float _5653;
  float _5654;
  float _5655;
  float _5659;
  float _5663;
  float _5667;
  float _5669;
  float _5670;
  float _5671;
  bool _5682;
  float _5697;
  float _5698;
  float _5699;
  float _5701;
  float _5702;
  float _5703;
  float _5705;
  float _5706;
  float _5707;
  float _5709;
  float _5710;
  float _5711;
  float _5715;
  float _5719;
  float _5723;
  bool _5734;
  float _5750;
  int _5757;
  int _5758;
  uint _5761;
  uint _5762;
  float _5783;
  float _5786;
  float _5787;
  float _5789;
  float _5790;
  float _5800;
  float _5815;
  float _5816;
  float _5817;
  float _5821;
  float _5822;
  float _5823;
  float _5825;
  float _5826;
  float _5827;
  float _5829;
  float _5830;
  float _5831;
  float _5833;
  float _5834;
  float _5835;
  float _5837;
  float _5838;
  float _5839;
  float _5843;
  float _5847;
  float _5851;
  float _5866;
  float4 _5870;
  float _5875;
  float _5880;
  float _5882;
  float _5889;
  float _5898;
  float _5899;
  float _5908;
  float _5921;
  float _5933;
  int __loop_jump_target = -1;
  int _39[4];
  _51 = (int)(SV_GroupID.x) & 3;
  _52 = (uint)((uint)(_51)) >> 1;
  _60 = asint(__3__35__0__0__TileConstantBuffer_raw_uint[((int)((uint)(SV_GroupID.x) >> 5))]);
  _61 = _60.x;
  _62 = _60.y;
  _63 = _60.z;
  _64 = _60.w;
  _39[0] = _61;
  _39[1] = _62;
  _39[2] = _63;
  _39[3] = _64;
  _70 = _39[(((uint)(SV_GroupID.x) >> 3) & 3)];
  _74 = select((((int)(SV_GroupID.x) & 4) == 0), _70, ((uint)((uint)(_70)) >> 16));
  _80 = (uint)((uint)((uint)((int)((int)(_51) - (int)((int)(_52) << 1)) << 4)) + (uint)(SV_GroupThreadID.x)) + (uint)((uint)(((int)((uint)((uint)(_74)) << 5)) & 8160));
  _82 = (uint)((uint)((uint)((int)(_52) << 4)) + (uint)(SV_GroupThreadID.y)) + (uint)((uint)(((uint)((uint)(_74)) >> 3) & 8160));
  _83 = (float)((uint)((uint)(_80)));
  _84 = (float)((uint)((uint)(_82)));
  _88 = _bufferSizeAndInvSize.z;
  _89 = _bufferSizeAndInvSize.w;
  _92 = ((_88 * 2.0f) * (_83 + 0.5f)) + -1.0f;
  _95 = 1.0f - ((_89 * 2.0f) * (_84 + 0.5f));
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
  _131 = _invViewProjRelative[0].x;
  _132 = _invViewProjRelative[1].x;
  _133 = _invViewProjRelative[2].x;
  _134 = _invViewProjRelative[3].x;
  _136 = _invViewProjRelative[0].y;
  _137 = _invViewProjRelative[1].y;
  _138 = _invViewProjRelative[2].y;
  _139 = _invViewProjRelative[3].y;
  _141 = _invViewProjRelative[0].z;
  _142 = _invViewProjRelative[1].z;
  _143 = _invViewProjRelative[2].z;
  _144 = _invViewProjRelative[3].z;
  _146 = _invViewProjRelative[0].w;
  _147 = _invViewProjRelative[1].w;
  _148 = _invViewProjRelative[2].w;
  _149 = _invViewProjRelative[3].w;
  _165 = mad(_144, _129, mad(_139, _95, (_134 * _92))) + _149;
  _166 = (mad(_141, _129, mad(_136, _95, (_131 * _92))) + _146) / _165;
  _167 = (mad(_142, _129, mad(_137, _95, (_132 * _92))) + _147) / _165;
  _168 = (mad(_143, _129, mad(_138, _95, (_133 * _92))) + _148) / _165;
  _170 = _nearFarProj.x;
  _171 = _170 / _129;
  _177 = _frameNumber.x;
  _181 = (float)((uint)((uint)(((int)((uint)((uint)((uint)((uint)(_177)) >> 2)) * (uint)(71))) & 31)));
  if (!((uint)_103 > (uint)11) || !(or(((uint)_103 < (uint)21), (_103 == 107)))) {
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
  if (and((_211 > 0.0f), (_211 < 10000.0f))) {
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
      _254 = _253.x;
      _255 = _253.y;
      _256 = _253.z;
      _257 = _253.w;
      _271 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
      _272 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
      _273 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
      _281 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_251) + (int)(36)))];
      _282 = _281.x;
      _283 = _281.y;
      _284 = _281.z;
      // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
      // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
      float3 _rndx_surfel_jitter_302 = RenoDXSurfelVoxelJitter(float3(((_271 + _247) * _257) + _282, ((_272 + _248) * _257) + _283, ((_273 + _249) * _257) + _284), float2(_83, _84), _181, _frameNumber.x);
      _291 = (int)(floor(_rndx_surfel_jitter_302.x));
      _292 = (int)(floor(_rndx_surfel_jitter_302.y));
      _293 = (int)(floor(_rndx_surfel_jitter_302.z));
      // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
      if (!and(and(and(((int)_291 >= (int)((int)(_254 + -63.0f))), ((int)_291 < (int)((int)(_254 + 63.0f)))), and(((int)_292 >= (int)((int)(_255 + -31.0f))), ((int)_292 < (int)((int)(_255 + 31.0f))))), and(((int)_293 >= (int)((int)(_256 + -63.0f))), ((int)_293 < (int)((int)(_256 + 63.0f)))))) {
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
      break;
      break;
    }
    _311 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x;
    _315 = ((float)((int)((int)((uint)(1) << (_309 & 31))))) * _311;
    _316 = -0.0f - _207;
    _317 = -0.0f - _208;
    _318 = -0.0f - _209;
    _322 = min(_211, _315);
    _326 = (_322 * select(_210, _316, _236)) + _247;
    _327 = (_322 * select(_210, _317, _237)) + _248;
    _328 = (_322 * select(_210, _318, _238)) + _249;
    _330 = 0;
    while(true) {
      _332 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_330) + (int)(20)))];
      _333 = _332.x;
      _334 = _332.y;
      _335 = _332.z;
      _336 = _332.w;
      _350 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
      _351 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
      _352 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
      _360 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_330) + (int)(36)))];
      _361 = _360.x;
      _362 = _360.y;
      _363 = _360.z;
      // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
      // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
      float3 _rndx_surfel_jitter_381 = RenoDXSurfelVoxelJitter(float3(((_350 + _326) * _336) + _361, ((_351 + _327) * _336) + _362, ((_352 + _328) * _336) + _363), float2(_83, _84), _181, _frameNumber.x);
      _370 = (int)(floor(_rndx_surfel_jitter_381.x));
      _371 = (int)(floor(_rndx_surfel_jitter_381.y));
      _372 = (int)(floor(_rndx_surfel_jitter_381.z));
      // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
      if (!and(and(and(((int)_370 >= (int)((int)(_333 + -63.0f))), ((int)_370 < (int)((int)(_333 + 63.0f)))), and(((int)_371 >= (int)((int)(_334 + -31.0f))), ((int)_371 < (int)((int)(_334 + 31.0f))))), and(((int)_372 >= (int)((int)(_335 + -63.0f))), ((int)_372 < (int)((int)(_335 + 63.0f)))))) {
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
      break;
      break;
    }
    if (and((_388 != -10000), ((int)_388 < (int)4))) {
      if ((int)_388 < (int)6) {
        _396 = 0;
        int __loop_exit_395 = -1;
        while(true) {
          _398 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_396) + (int)(20)))];
          _399 = _398.x;
          _400 = _398.y;
          _401 = _398.z;
          _402 = _398.w;
          _416 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
          _417 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
          _418 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
          _426 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_396) + (int)(36)))];
          _427 = _426.x;
          _428 = _426.y;
          _429 = _426.z;
          // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 2.05.00]
          // Description: With Snow / Fog Lighting Fixes enabled, offset the lighting sample perpendicular to the surface normal
          // before rounding to a grid cell. This preserves its depth along the lookup direction.
          float3 _rndx_surfel_jitter_447 = RenoDXSurfelVoxelJitterInPlane(float3(((_416 + _326) * _402) + _427, ((_417 + _327) * _402) + _428, ((_418 + _328) * _402) + _429), float2(_83, _84), _181, _frameNumber.x, float3(select(_210, _316, _236), select(_210, _317, _237), select(_210, _318, _238)));
          _436 = (int)(floor(_rndx_surfel_jitter_447.x));
          _437 = (int)(floor(_rndx_surfel_jitter_447.y));
          _438 = (int)(floor(_rndx_surfel_jitter_447.z));
          // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
          if (and(and(and(((int)_436 >= (int)((int)(_399 + -63.0f))), ((int)_436 < (int)((int)(_399 + 63.0f)))), and(((int)_437 >= (int)((int)(_400 + -31.0f))), ((int)_437 < (int)((int)(_400 + 31.0f))))), and(((int)_438 >= (int)((int)(_401 + -63.0f))), ((int)_438 < (int)((int)(_401 + 63.0f)))))) {
            __loop_exit_395 = 0;
            break;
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
          __loop_exit_395 = 1;
          break;
          break;
        }
        if (__loop_exit_395 == 0) {
          _459 = (_436 & 127);
          _460 = (_437 & 63);
          _461 = (_438 & 127);
          _462 = _396;
        }
        if (!((uint)_462 > (uint)5)) {
          _474 = (((uint)(__3__36__0__0__g_surfelIndicesVoxelsTextures.Load(int4(_459, _460, ((int)((uint)((uint)((int)((int)((uint)((uint)(_462)) * (uint)(130))) | (int)(1))) + (uint)((uint)(_461)))), 0)))).x) & 4194303;
          _478 = and((_474 != 0), ((uint)((int)(_474) + (int)(4)) < (uint)3145729));
          _479 = select(_478, _459, -10000);
          _480 = select(_478, _460, -10000);
          _481 = select(_478, _461, -10000);
          _482 = select(_478, _462, -10000);
          _484 = (_311 * 0.5f) * ((float)((int)((int)((uint)(1) << (_462 & 31)))));
          _489 = 0;
          int __loop_exit_488 = -1;
          while(true) {
            _491 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_489) + (int)(20)))];
            _492 = _491.x;
            _493 = _491.y;
            _494 = _491.z;
            _495 = _491.w;
            _509 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
            _510 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
            _511 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
            _519 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_489) + (int)(36)))];
            _520 = _519.x;
            _521 = _519.y;
            _522 = _519.z;
            // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 2.05.00]
            // Description: With Snow / Fog Lighting Fixes enabled, offset the lighting sample perpendicular to the surface normal
            // before rounding to a grid cell. This preserves its depth along the lookup direction.
            float3 _rndx_surfel_jitter_540 = RenoDXSurfelVoxelJitterInPlane(float3((((_326 - _484) + _509) * _495) + _520, (((_327 - _484) + _510) * _495) + _521, (((_328 - _484) + _511) * _495) + _522), float2(_83, _84), _181, _frameNumber.x, float3(select(_210, _316, _236), select(_210, _317, _237), select(_210, _318, _238)));
            _529 = (int)(floor(_rndx_surfel_jitter_540.x));
            _530 = (int)(floor(_rndx_surfel_jitter_540.y));
            _531 = (int)(floor(_rndx_surfel_jitter_540.z));
            // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
            if (and(and(and(((int)_529 >= (int)((int)(_492 + -63.0f))), ((int)_529 < (int)((int)(_492 + 63.0f)))), and(((int)_530 >= (int)((int)(_493 + -31.0f))), ((int)_530 < (int)((int)(_493 + 31.0f))))), and(((int)_531 >= (int)((int)(_494 + -63.0f))), ((int)_531 < (int)((int)(_494 + 63.0f)))))) {
              __loop_exit_488 = 0;
              break;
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
            __loop_exit_488 = 1;
            break;
            break;
          }
          if (__loop_exit_488 == 0) {
            _552 = (_529 & 127);
            _553 = (_530 & 63);
            _554 = (_531 & 127);
            _555 = _489;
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
                    if (or(((uint)_587 > (uint)63), ((uint)((int)(_586) | (int)(_588)) > (uint)127))) {
                      _606 = 0;
                      __branch_chain_584 = true;
                    } else {
                      _600 = (((uint)(__3__36__0__0__g_surfelIndicesVoxelsTextures.Load(int4(_586, _587, ((int)((uint)((uint)(_588)) + (uint)((uint)((int)((int)((uint)((uint)(_555)) * (uint)(130))) | (int)(1))))), 0)))).x) & 4194303;
                      if (!and((_600 != 0), ((uint)((int)(_600) + (int)(4)) < (uint)3145729))) {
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
                      if (and(((int)_607 < (int)2), (_606 == 0))) {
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
                    break;
                    break;
                  }
                  _617 = (int)(_574) + (int)(1);
                  if (and(((int)_617 < (int)2), (_616 == 0))) {
                    _574 = _617;
                    _575 = _615;
                    _576 = _614;
                    _577 = _613;
                    _578 = _612;
                    continue;
                  }
                  break;
                  break;
                }
                _580 = (int)(_561) + (int)(1);
                if (and(((int)_580 < (int)2), (_616 == 0))) {
                  _561 = _580;
                  _562 = _615;
                  _563 = _614;
                  _564 = _613;
                  _565 = _612;
                  continue;
                }
                _568 = _615;
                _569 = _614;
                _570 = _613;
                _571 = _612;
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
              if (and((_628 != 0), ((uint)((int)(_628) + (int)(4)) < (uint)3145729))) {
                _635 = (uint)(1) << (_568 & 31);
                _637 = ((float)((int)(_635))) * _311;
                _639 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_568)) + (uint)(20)))];
                _640 = _639.x;
                _641 = _639.y;
                _642 = _639.z;
                _668 = _viewPos.x;
                _669 = _viewPos.y;
                _670 = _viewPos.z;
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
                    _770 = (((((float)((uint)((uint)((uint)((uint)(_687)) >> 24)))) * 0.003937008f) + -0.5f) * _637) + ((((_640 + -63.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_571)) + (uint)(64)) - (uint)((uint)((int)(_640))))) & 127)))) * _637) - _668);
                    _771 = (((((float)((uint)((uint)((uint)((uint)(_689)) >> 24)))) * 0.003937008f) + -0.5f) * _637) + ((((_641 + -31.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_570)) + (uint)(32)) - (uint)((uint)((int)(_641))))) & 63)))) * _637) - _669);
                    _772 = (((((float)((uint16_t)((int16_t)((uint16_t)(_692) >> 8)))) * 0.003937008f) + -0.5f) * _637) + ((((_642 + -63.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_569)) + (uint)(64)) - (uint)((uint)((int)(_642))))) & 127)))) * _637) - _670);
                    if (!or(or(or((_697 < 0.0h), or((_730 > 1.1f), (_730 < 0.0f))), or((_696 < 0.0h), or((_731 > 1.1f), (_731 < 0.0f)))), or((_695 < 0.0h), or((_732 > 1.1f), (_732 < 0.0f))))) {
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
                      _857 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.x;
                      _858 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.y;
                      _859 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.z;
                      _864 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x;
                      _865 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y;
                      _866 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z;
                      _871 = 1.0f / ((float)((uint)((uint)(_635))));
                      _875 = frac(((_859 * _772) + _866) * _871);
                      _890 = _exposure3.w;
                      _900 = select(((int)_568 > (int)5), 1.0f, ((saturate((saturate(dot(float3(_316, _317, _318), float3(select(_750, _316, (_748 * _744)), select(_750, _317, (_748 * _745)), select(_750, _318, (_748 * _746))))) + -0.03125f) * 1.032258f) * ((float)((bool)(dot(float3(_843, _844, _845), float3(_843, _844, _845)) < ((_754 * _754) * 64.0f))))) * ((float)((bool)(((__3__36__0__1__g_signedDistanceVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3((((_857 * _770) + _864) * _871), (((_858 * _771) + _865) * _871), (((((float)((uint)((uint)(_622)))) + 1.0f) + ((select((_875 < 0.0f), 1.0f, 0.0f) + _875) * 128.0f)) * 0.00096153846f)), 0.0f)).x) > ((_637 * 0.25f) * (saturate((dot(float3(_806, _807, _808), float3(0.212671f, 0.71516f, 0.072169f)) * 0.0001f) / _890) + 1.0f)))))));
                      _904 = or((!(_217.w > 0.0f)), ((_687 & 16777215) == 16777215));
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
                  break;
                  break;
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
        } else {
          _941 = 0.0f;
          _942 = 0.0f;
          _943 = 0.0f;
        }
        _946 = saturate((_211 * 2.0f) / _315);  // [sem: expr_sat]
        _947 = _946 * _941;
        _948 = _946 * _942;
        _949 = _946 * _943;
        _951 = _exposure3.w;
        _954 = dot(float3(_947, _948, _949), float3(0.212671f, 0.71516f, 0.072169f));
        _955 = min((max(0.0005f, _951) * 512.0f), _954);
        _959 = max(1e-09f, _954);
        _964 = ((_955 * _947) / _959);
        _965 = ((_955 * _948) / _959);
        _966 = ((_955 * _949) / _959);
      } else {
        _964 = 0.0f;
        _965 = 0.0f;
        _966 = 0.0f;
      }
      if (saturate(_223.w) == 0.0f) {
        _980 = (exp2((saturate(saturate(_217.w)) * 20.0f) + -8.0f) + -0.00390625f) * (1.0f / (((_211 * _211) * 0.1f) + 1.0f));
        _988 = ((_980 * _217.x) + _964);
        _989 = ((_980 * _217.y) + _965);
        _990 = ((_980 * _217.z) + _966);
      } else {
        _988 = _964;
        _989 = _965;
        _990 = _966;
      }
      _992 = _renderParams2.y;
      _997 = _239;
      _998 = _240;
      _999 = _241;
      _1000 = _223.w;
      _1001 = _217.x;
      _1002 = _217.y;
      _1003 = _217.z;
      _1004 = _217.w;
      _1005 = _243;
      _1006 = (_992 * _988);
      _1007 = (_992 * _989);
      _1008 = (_992 * _990);
      _1009 = 1.0f;
      _1010 = _211;
    } else {
      _997 = _239;
      _998 = _240;
      _999 = _241;
      _1000 = _223.w;
      _1001 = _217.x;
      _1002 = _217.y;
      _1003 = _217.z;
      _1004 = _217.w;
      _1005 = _243;
      _1006 = 0.0f;
      _1007 = 0.0f;
      _1008 = 0.0f;
      _1009 = 1.0f;
      _1010 = _211;
    }
  } else {
    _997 = 0.0f;
    _998 = 0.0f;
    _999 = 0.0f;
    _1000 = 0.0f;
    _1001 = 0.0f;
    _1002 = 0.0f;
    _1003 = 0.0f;
    _1004 = 0.0f;
    _1005 = 0;
    _1006 = 0.0f;
    _1007 = 0.0f;
    _1008 = 0.0f;
    _1009 = 0.0f;
    _1010 = 0.0f;
  }
  _1012 = (_1010 > 0.0f);
  _1014 = _lightingParams.z;
  if (and((_171 > (_1014 * 0.875f)), (!_1012))) {
    _1021 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x;
    _1025 = (_171 < (_1021 * 11585.126f));
  } else {
    _1025 = false;
  }
  _1033 = _diffViewPosAccurate.x;
  _1034 = _diffViewPosAccurate.y;
  _1035 = _diffViewPosAccurate.z;
  _1036 = ((_1010 * _207) + _166) + _1033;
  _1037 = ((_1010 * _208) + _167) + _1034;
  _1038 = ((_1010 * _209) + _168) + _1035;
  _1040 = _viewProjRelativePrev[0].x;
  _1041 = _viewProjRelativePrev[1].x;
  _1042 = _viewProjRelativePrev[2].x;
  _1043 = _viewProjRelativePrev[3].x;
  _1045 = _viewProjRelativePrev[0].y;
  _1046 = _viewProjRelativePrev[1].y;
  _1047 = _viewProjRelativePrev[2].y;
  _1048 = _viewProjRelativePrev[3].y;
  _1050 = _viewProjRelativePrev[0].z;
  _1051 = _viewProjRelativePrev[1].z;
  _1052 = _viewProjRelativePrev[2].z;
  _1053 = _viewProjRelativePrev[3].z;
  _1055 = _viewProjRelativePrev[0].w;
  _1056 = _viewProjRelativePrev[1].w;
  _1057 = _viewProjRelativePrev[2].w;
  _1058 = _viewProjRelativePrev[3].w;
  _1074 = mad(_1053, _1038, mad(_1048, _1037, (_1043 * _1036))) + _1058;
  _1077 = (mad(_1052, _1038, mad(_1047, _1037, (_1042 * _1036))) + _1057) / _1074;
  _1080 = (((mad(_1050, _1038, mad(_1045, _1037, (_1040 * _1036))) + _1055) / _1074) * 0.5f) + 0.5f;
  _1081 = 0.5f - (((mad(_1051, _1038, mad(_1046, _1037, (_1041 * _1036))) + _1056) / _1074) * 0.5f);
  bool __defer_1024_1094 = false;
  if (_210) {
    if (_1012) {
      __defer_1024_1094 = true;
    } else {
      _1196 = _1010;
      _1197 = _997;
      _1198 = _998;
      _1199 = _999;
      _1200 = _1000;
      _1201 = 0.0f;
      _1202 = 0.0f;
      _1203 = 0.0f;
      _1204 = 0.0f;
      _1205 = 0;
    }
  } else {
    if (and(_1012, and((_1077 > 0.0f), and(and((_1080 >= 0.0f), (_1080 <= 1.0f)), and((_1081 >= 0.0f), (_1081 <= 1.0f)))))) {
      __defer_1024_1094 = true;
    } else {
      _1196 = _1010;
      _1197 = _997;
      _1198 = _998;
      _1199 = _999;
      _1200 = _1000;
      _1201 = 0.0f;
      _1202 = 0.0f;
      _1203 = 0.0f;
      _1204 = 0.0f;
      _1205 = 0;
    }
  }
  if (__defer_1024_1094) {
    _1095 = _bufferSizeAndInvSize.x;
    _1096 = _bufferSizeAndInvSize.y;
    _1099 = (int)(_1080 * _1095);
    _1100 = (int)(_1081 * _1096);
    _1108 = _170 / max(1e-07f, (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaquePrev.Load(int3(_1099, _1100, 0)))).x) & 16777215)))) * 5.960465e-08f));
    if (and((_1077 > 0.0f), and(and((_1080 >= 0.0f), (_1080 <= 1.0f)), and((_1081 >= 0.0f), (_1081 <= 1.0f))))) {
      _1120 = _viewDir.x;
      _1121 = _viewDir.y;
      _1122 = _viewDir.z;
      if (and(((_1108 - dot(float3(_1120, _1121, _1122), float3(_1033, _1034, _1035))) > 0.0f), (abs(_1108 - _1074) < max(0.5f, (_1074 * 0.05f))))) {
        _1135 = __3__36__0__0__g_sceneColor.SampleLevel(__3__40__0__0__g_samplerClamp, float2(_1080, _1081), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
        if (!(!(_1135.w >= 0.0f))) {
          _1146 = __3__36__0__0__g_sceneNormal.Load(int3(_1099, _1100, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
          _1162 = min(1.0f, ((((float)((uint)((uint)(_1146.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
          // [sem: _3__36__0__0__g_sceneNormal_load_derived]
          _1163 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1146.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));
          // [sem: _3__36__0__0__g_sceneNormal_load_derived]
          _1164 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1146.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));
          _1166 = rsqrt(dot(float3(_1162, _1163, _1164), float3(_1162, _1163, _1164)));  // [sem: invLength]
          _1167 = _1166 * _1162;
          _1168 = _1166 * _1163;
          _1169 = _1166 * _1164;
          _1175 = select((dot(float3((-0.0f - _207), (-0.0f - _208), (-0.0f - _209)), float3(_1167, _1168, _1169)) > 0.2f), 1.0f, 0.0f);
          _1177 = saturate(_171 * 0.01f);  // [sem: expr_sat]
          _1182 = _renderParams2.x;
          if (_210) {
            _1185 = _1167;
            _1186 = _1168;
            _1187 = _1169;
            _1188 = 0.8f;
          } else {
            _1185 = _997;
            _1186 = _998;
            _1187 = _999;
            _1188 = _1000;
          }
          _1189 = _1182 * _1182;
          _1190 = ((_1175 - (_1175 * _1177)) + _1177) * _1189;
          _1196 = ((_1010 * 0.9999f) * _1182);
          _1197 = _1185;
          _1198 = _1186;
          _1199 = _1187;
          _1200 = _1188;
          _1201 = (_1190 * min(10000.0f, _1135.x));
          _1202 = (_1190 * min(10000.0f, _1135.y));
          _1203 = (_1190 * min(10000.0f, _1135.z));
          _1204 = _1189;
          _1205 = 1;
        } else {
          _1196 = _1010;
          _1197 = _997;
          _1198 = _998;
          _1199 = _999;
          _1200 = _1000;
          _1201 = 0.0f;
          _1202 = 0.0f;
          _1203 = 0.0f;
          _1204 = 0.0f;
          _1205 = 0;
        }
      } else {
        _1196 = _1010;
        _1197 = _997;
        _1198 = _998;
        _1199 = _999;
        _1200 = _1000;
        _1201 = 0.0f;
        _1202 = 0.0f;
        _1203 = 0.0f;
        _1204 = 0.0f;
        _1205 = 0;
      }
    } else {
      _1196 = _1010;
      _1197 = _997;
      _1198 = _998;
      _1199 = _999;
      _1200 = _1000;
      _1201 = 0.0f;
      _1202 = 0.0f;
      _1203 = 0.0f;
      _1204 = 0.0f;
      _1205 = 0;
    }
  }
  _1207 = 0;
  int __loop_exit_1206 = -1;
  while(true) {
    _1209 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1207) + (int)(20)))];
    _1210 = _1209.x;
    _1211 = _1209.y;
    _1212 = _1209.z;
    _1213 = _1209.w;
    _1227 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
    _1228 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
    _1229 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
    _1237 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1207) + (int)(36)))];
    _1238 = _1237.x;
    _1239 = _1237.y;
    _1240 = _1237.z;
    // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
    // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
    float3 _rndx_surfel_jitter_1262 = RenoDXSurfelVoxelJitter(float3(((_1227 + _166) * _1213) + _1238, ((_1228 + _167) * _1213) + _1239, ((_1229 + _168) * _1213) + _1240), float2(_83, _84), _181, _frameNumber.x);
    _1247 = (int)(floor(_rndx_surfel_jitter_1262.x));
    _1248 = (int)(floor(_rndx_surfel_jitter_1262.y));
    _1249 = (int)(floor(_rndx_surfel_jitter_1262.z));
    // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
    if (and(and(and(((int)_1247 >= (int)((int)(_1210 + -63.0f))), ((int)_1247 < (int)((int)(_1210 + 63.0f)))), and(((int)_1248 >= (int)((int)(_1211 + -31.0f))), ((int)_1248 < (int)((int)(_1211 + 31.0f))))), and(((int)_1249 >= (int)((int)(_1212 + -63.0f))), ((int)_1249 < (int)((int)(_1212 + 63.0f)))))) {
      __loop_exit_1206 = 0;
      break;
    } else {
      _1262 = (int)(_1207) + (int)(1);
      if ((uint)_1262 < (uint)8) {
        _1207 = _1262;
        continue;
      } else {
        _1268 = -10000;
        _1269 = -10000;
      }
    }
    __loop_exit_1206 = 1;
    break;
    break;
  }
  if (__loop_exit_1206 == 0) {
    _1268 = (_1247 & 127);
    _1269 = _1207;
  }
  if (!(_1268 == -10000)) {
    _1276 = ((float)((int)((int)((uint)(1) << (_1269 & 31)))));
  } else {
    _1276 = 1.0f;
  }
  _1278 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x;
  _1282 = select(_198, (((frac(frac(dot(float2(((_181 * 32.665f) + _83), ((_181 * 11.815f) + _84)), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 2.0f) * _1276) * _1278), 0.0f);
  if (_1025) {
    _1284 = _1014 * 1.3434899f;
    _1285 = -0.0f - _1284;
    if (and(and((_168 > _1285), (_168 < _1284)), and(and((_166 > _1285), (_166 < _1284)), and((_167 > _1285), (_167 < _1284))))) {
      _1298 = 1.0f / _207;
      _1299 = 1.0f / _208;
      _1300 = 1.0f / _209;
      _1304 = _1298 * (_1285 - _166);
      _1305 = _1299 * (_1285 - _167);
      _1306 = _1300 * (_1285 - _168);
      _1310 = _1298 * (_1284 - _166);
      _1311 = _1299 * (_1284 - _167);
      _1312 = _1300 * (_1284 - _168);
      _1322 = min(min(max(_1304, _1310), max(_1305, _1311)), max(_1306, _1312));
      if (and((_1322 > 0.0f), and((_1322 >= 0.0f), (max(max(min(_1304, _1310), min(_1305, _1311)), min(_1306, _1312)) <= _1322)))) {
        _1336 = _1322;
        _1337 = ((_1322 * _207) + _166);
        _1338 = ((_1322 * _208) + _167);
        _1339 = ((_1322 * _209) + _168);
      } else {
        _1336 = 0.0f;
        _1337 = _166;
        _1338 = _167;
        _1339 = _168;
      }
    } else {
      _1336 = 0.0f;
      _1337 = _166;
      _1338 = _167;
      _1339 = _168;
    }
    _1343 = select(and((_1196 > 0.0f), (_1204 >= 1.0f)), _1196, 256.0f);
    _1345 = 0;
    while(true) {
      _1347 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1345) + (int)(20)))];
      _1348 = _1347.x;
      _1349 = _1347.y;
      _1350 = _1347.z;
      _1351 = _1347.w;
      _1365 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
      _1366 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
      _1367 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
      _1375 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1345) + (int)(36)))];
      _1376 = _1375.x;
      _1377 = _1375.y;
      _1378 = _1375.z;
      // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
      // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
      float3 _rndx_surfel_jitter_1400 = RenoDXSurfelVoxelJitter(float3(((_1365 + _1337) * _1351) + _1376, ((_1366 + _1338) * _1351) + _1377, ((_1367 + _1339) * _1351) + _1378), float2(_83, _84), _181, _frameNumber.x);
      _1385 = (int)(floor(_rndx_surfel_jitter_1400.x));
      _1386 = (int)(floor(_rndx_surfel_jitter_1400.y));
      _1387 = (int)(floor(_rndx_surfel_jitter_1400.z));
      // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
      if (!and(and(and(((int)_1385 >= (int)((int)(_1348 + -63.0f))), ((int)_1385 < (int)((int)(_1348 + 63.0f)))), and(((int)_1386 >= (int)((int)(_1349 + -31.0f))), ((int)_1386 < (int)((int)(_1349 + 31.0f))))), and(((int)_1387 >= (int)((int)(_1350 + -63.0f))), ((int)_1387 < (int)((int)(_1350 + 63.0f)))))) {
        _1400 = (int)(_1345) + (int)(1);
        if ((uint)_1400 < (uint)8) {
          _1345 = _1400;
          continue;
        } else {
          _1403 = -10000;
        }
      } else {
        _1403 = _1345;
      }
      break;
      break;
    }
    if (!or((_1403 == -10000), ((int)_1403 > (int)4))) {
      _1408 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.y;
      _1413 = _1337 + (_1282 * _207);
      _1414 = _1338 + (_1282 * _208);
      _1415 = _1339 + (_1282 * _209);
      _1419 = (_207 == 0.0f);
      _1420 = (_208 == 0.0f);
      _1421 = (_209 == 0.0f);
      _1422 = select(_1419, 0.0f, (1.0f / _207));
      _1423 = select(_1420, 0.0f, (1.0f / _208));
      _1424 = select(_1421, 0.0f, (1.0f / _209));
      _1425 = (_207 > 0.0f);
      _1426 = (_208 > 0.0f);
      _1427 = (_209 > 0.0f);
      _1432 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x;
      _1433 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y;
      _1434 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z;
      if (_1343 > 0.0f) {
        _1438 = 0;
        _1439 = 0.0f;
        _1440 = 0.0f;
        _1441 = _1415;
        _1442 = _1414;
        _1443 = _1413;
        int __loop_exit_1437 = -1;
        [loop]
        do {
          _1445 = 0;
          int __loop_exit_1444 = -1;
          while(true) {
            _1447 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1445) + (int)(20)))];
            _1448 = _1447.x;
            _1449 = _1447.y;
            _1450 = _1447.z;
            _1451 = _1447.w;
            _1456 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
            _1457 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
            _1458 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
            _1466 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1445) + (int)(36)))];
            _1467 = _1466.x;
            _1468 = _1466.y;
            _1469 = _1466.z;
            _1470 = ((_1456 + _1443) * _1451) + _1467;
            _1471 = ((_1457 + _1442) * _1451) + _1468;
            _1472 = ((_1458 + _1441) * _1451) + _1469;
            bool __defer_1444_1487 = false;
            if (!(and((_1472 >= (_1450 + -63.0f)), and((_1470 >= (_1448 + -63.0f)), (_1471 >= (_1449 + -31.0f))))) || ((and((_1472 >= (_1450 + -63.0f)), and((_1470 >= (_1448 + -63.0f)), (_1471 >= (_1449 + -31.0f))))) && (!(and((_1472 < (_1450 + 63.0f)), and((_1470 < (_1448 + 63.0f)), (_1471 < (_1449 + 31.0f)))))))) {
              __defer_1444_1487 = true;
            } else {
              __loop_exit_1444 = 0;
              break;
            }
            if (__defer_1444_1487) {
              _1488 = (int)(_1445) + (int)(1);
              if ((int)_1488 < (int)8) {
                _1445 = _1488;
                continue;
              } else {
                _1690 = _1440;
                _1691 = _1441;
                _1692 = _1442;
                _1693 = _1443;
                _1694 = _1439;
                _1695 = -10000.0f;
              }
            }
            break;
          }
          if (__loop_exit_1444 == 0) {
            if (_1445 == -10000) {
              _1684 = _1440;
              _1685 = _1441;
              _1686 = _1442;
              _1687 = _1443;
              _1688 = _1439;
              _1690 = _1684;
              _1691 = _1685;
              _1692 = _1686;
              _1693 = _1687;
              _1694 = _1688;
              _1695 = -10000.0f;
            } else {
              _1495 = (float)((int)((int)((uint)(1) << (_1445 & 31))));
              _1496 = _1495 * _1278;
              _1497 = 1.0f / _1495;
              _1498 = _1408 * 0.0078125f;
              _1507 = _1497 * ((_1443 * _1498) + _1432);
              _1508 = _1497 * (((_1408 * 0.015625f) * _1442) + _1433);
              _1509 = _1497 * ((_1441 * _1498) + _1434);
              _1510 = _1507 * 64.0f;
              _1511 = _1508 * 32.0f;
              _1512 = _1509 * 64.0f;
              _1516 = (int)(floor(_1510));
              _1517 = (int)(floor(_1511));
              _1518 = (int)(floor(_1512));
              // [sem: _3__36__0__0__g_axisAlignedDistance_load]
              _1525 = __3__36__0__0__g_axisAlignedDistanceTextures.Load(int4((_1516 & 63), (_1517 & 31), ((int)(_1518 & 63) | (int)((int)(_1445) << 6)), 0));
              _1542 = saturate(((float)((uint)((uint)((uint)((uint)(_1525.w)) >> 2)))) * 0.015873017f);  // [sem: expr_sat]
              _1565 = _1510 - ((float)((int)(_1516)));
              _1566 = _1511 - ((float)((int)(_1517)));
              _1567 = _1512 - ((float)((int)(_1518)));
              _1598 = max(((_1496 * 0.5f) * min(min(select(_1419, 999999.0f, ((select(_1425, 1.0f, 0.0f) - frac(_1507 * 256.0f)) * _1422)), select(_1420, 999999.0f, ((select(_1426, 1.0f, 0.0f) - frac(_1508 * 128.0f)) * _1423))), select(_1421, 999999.0f, ((select(_1427, 1.0f, 0.0f) - frac(_1509 * 256.0f)) * _1424)))), ((_1496 * 2.0f) * min(min(select(_1419, 999999.0f, (select(_1425, ((0.01f - _1565) + ((float)((uint)((uint)(((uint)((uint)(_1525.x)) >> 4) & 15))))), ((0.99f - _1565) - ((float)((uint)((uint)(_1525.x & 15)))))) * _1422)), select(_1420, 999999.0f, (select(_1426, ((0.01f - _1566) + ((float)((uint)((uint)(((uint)((uint)(_1525.y)) >> 4) & 15))))), ((0.99f - _1566) - ((float)((uint)((uint)(_1525.y & 15)))))) * _1423))), select(_1421, 999999.0f, (select(_1427, ((0.01f - _1567) + ((float)((uint)((uint)(((uint)((uint)(_1525.z)) >> 4) & 15))))), ((0.99f - _1567) - ((float)((uint)((uint)(_1525.z & 15)))))) * _1424)))));
              _1600 = (float)((bool)(_1542 > 0.0f));
              if (or(((uint)_1438 < (uint)16), (_1440 < min(32.0f, (_1496 * 32.0f))))) {
                _1607 = frac(_1509);
                // [sem: _3__36__0__1__g_signedDistanceVoxels_sampleLod]
                _1619 = __3__36__0__1__g_signedDistanceVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1507, _1508, (((((float)((uint)((uint)((uint)(_1445)) * (uint)(130)))) + 1.0f) + ((select((_1607 < 0.0f), 1.0f, 0.0f) + _1607) * 128.0f)) * 0.00096153846f)), 0.0f);
                _1624 = _1440 * 0.01f;
                _1625 = 1.0f / _1496;
                _1641 = _1619.x / (((max(((_1496 * 0.53033f) * saturate((_1440 * 0.5f) + 0.5f)), _1624) - _1624) * saturate(((max(1.0f, (_1625 * 0.5f)) * _1625) * min(_1440, max(0.0f, (_1343 - _1440)))) + -1.0f)) + _1624);
                _1644 = saturate(1.0f - (_1641 * _1641));  // [sem: expr_sat]
                _1647 = saturate((_1644 * _1600) + _1439);  // [sem: expr_sat]
                if (!or(((int)_1445 > (int)2), (_1619.x > _1496))) {
                  _1664 = _1647;  // [sem: expr_sat]
                  _1665 = min(_1598, (select((_1644 > 0.0f), 0.125f, 1.0f) * _1619.x));
                } else {
                  _1664 = _1647;  // [sem: expr_sat]
                  _1665 = _1598;
                }
              } else {
                if (!((_1525.w & 1) == 0)) {
                  _1664 = saturate((_1600 * 0.5f) + _1439);  // [sem: expr_sat]
                  _1665 = _1598;
                } else {
                  _1664 = _1439;  // [sem: expr_sat]
                  _1665 = _1598;
                }
              }
              if (!(_1664 >= 0.5f)) {
                _1670 = max(_1665, (_1278 * 0.05f));
                _1671 = _1670 + _1440;
                _1675 = (_1670 * _207) + _1443;
                _1676 = (_1670 * _208) + _1442;
                _1677 = (_1670 * _209) + _1441;
                _1678 = (int)(_1438) + (int)(1);
                if (and(((uint)_1678 < (uint)192), (_1671 < _1343))) {
                  _1438 = _1678;
                  _1439 = _1664;
                  _1440 = _1671;
                  _1441 = _1677;
                  _1442 = _1676;
                  _1443 = _1675;
                  continue;
                } else {
                  _1684 = _1671;
                  _1685 = _1677;
                  _1686 = _1676;
                  _1687 = _1675;
                  _1688 = _1664;
                  _1690 = _1684;
                  _1691 = _1685;
                  _1692 = _1686;
                  _1693 = _1687;
                  _1694 = _1688;
                  _1695 = -10000.0f;
                }
              } else {
                __loop_exit_1437 = 0;
                break;
              }
            }
          }
          break;
        } while (true);
        if (__loop_exit_1437 == 0) {
          _1690 = _1440;
          _1691 = _1441;
          _1692 = _1442;
          _1693 = _1443;
          _1694 = _1542;
          _1695 = ((float)((int)(_1445)));
        }
      } else {
        _1690 = 0.0f;
        _1691 = _1415;
        _1692 = _1414;
        _1693 = _1413;
        _1694 = 0.0f;
        _1695 = -10000.0f;
      }
      _1696 = (int)(_1695);
      if ((uint)_1696 < (uint)8) {
        _1699 = _1278 * 0.5f;
        _1703 = _1693 - (_1699 * _207);
        _1704 = _1692 - (_1699 * _208);
        _1705 = _1691 - (_1699 * _209);
        if ((int)_1696 < (int)6) {
          _1712 = 0;
          int __loop_exit_1711 = -1;
          while(true) {
            _1714 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1712) + (int)(20)))];
            _1715 = _1714.x;
            _1716 = _1714.y;
            _1717 = _1714.z;
            _1718 = _1714.w;
            _1732 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
            _1733 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
            _1734 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
            _1742 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1712) + (int)(36)))];
            _1743 = _1742.x;
            _1744 = _1742.y;
            _1745 = _1742.z;
            // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 2.05.00]
            // Description: With Snow / Fog Lighting Fixes enabled, offset the lighting sample perpendicular to the ray direction
            // before rounding to a grid cell. This preserves its depth along the lookup direction.
            float3 _rndx_surfel_jitter_1767 = RenoDXSurfelVoxelJitterInPlane(float3(((_1732 + _1703) * _1718) + _1743, ((_1733 + _1704) * _1718) + _1744, ((_1734 + _1705) * _1718) + _1745), float2(_83, _84), _181, _frameNumber.x, float3(_207, _208, _209));
            _1752 = (int)(floor(_rndx_surfel_jitter_1767.x));
            _1753 = (int)(floor(_rndx_surfel_jitter_1767.y));
            _1754 = (int)(floor(_rndx_surfel_jitter_1767.z));
            // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
            if (and(and(and(((int)_1752 >= (int)((int)(_1715 + -63.0f))), ((int)_1752 < (int)((int)(_1715 + 63.0f)))), and(((int)_1753 >= (int)((int)(_1716 + -31.0f))), ((int)_1753 < (int)((int)(_1716 + 31.0f))))), and(((int)_1754 >= (int)((int)(_1717 + -63.0f))), ((int)_1754 < (int)((int)(_1717 + 63.0f)))))) {
              __loop_exit_1711 = 0;
              break;
            } else {
              _1767 = (int)(_1712) + (int)(1);
              if ((uint)_1767 < (uint)8) {
                _1712 = _1767;
                continue;
              } else {
                _1775 = -10000;
                _1776 = -10000;
                _1777 = -10000;
                _1778 = -10000;
              }
            }
            __loop_exit_1711 = 1;
            break;
            break;
          }
          if (__loop_exit_1711 == 0) {
            _1775 = (_1752 & 127);
            _1776 = (_1753 & 63);
            _1777 = (_1754 & 127);
            _1778 = _1712;
          }
          if (!((uint)_1778 > (uint)5)) {
            _1790 = (((uint)(__3__36__0__0__g_surfelIndicesVoxelsTextures.Load(int4(_1775, _1776, ((int)((uint)((uint)((int)((int)((uint)((uint)(_1778)) * (uint)(130))) | (int)(1))) + (uint)((uint)(_1777)))), 0)))).x) & 4194303;
            _1794 = and((_1790 != 0), ((uint)((int)(_1790) + (int)(4)) < (uint)3145729));
            _1795 = select(_1794, _1775, -10000);
            _1796 = select(_1794, _1776, -10000);
            _1797 = select(_1794, _1777, -10000);
            _1798 = select(_1794, _1778, -10000);
            _1799 = _1699 * ((float)((int)((int)((uint)(1) << (_1778 & 31)))));
            _1804 = 0;
            int __loop_exit_1803 = -1;
            while(true) {
              _1806 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1804) + (int)(20)))];
              _1807 = _1806.x;
              _1808 = _1806.y;
              _1809 = _1806.z;
              _1810 = _1806.w;
              _1824 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
              _1825 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
              _1826 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
              _1834 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1804) + (int)(36)))];
              _1835 = _1834.x;
              _1836 = _1834.y;
              _1837 = _1834.z;
              // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 2.05.00]
              // Description: With Snow / Fog Lighting Fixes enabled, offset the lighting sample perpendicular to the ray direction
              // before rounding to a grid cell. This preserves its depth along the lookup direction.
              float3 _rndx_surfel_jitter_1859 = RenoDXSurfelVoxelJitterInPlane(float3((((_1703 - _1799) + _1824) * _1810) + _1835, (((_1704 - _1799) + _1825) * _1810) + _1836, (((_1705 - _1799) + _1826) * _1810) + _1837), float2(_83, _84), _181, _frameNumber.x, float3(_207, _208, _209));
              _1844 = (int)(floor(_rndx_surfel_jitter_1859.x));
              _1845 = (int)(floor(_rndx_surfel_jitter_1859.y));
              _1846 = (int)(floor(_rndx_surfel_jitter_1859.z));
              // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
              if (and(and(and(((int)_1844 >= (int)((int)(_1807 + -63.0f))), ((int)_1844 < (int)((int)(_1807 + 63.0f)))), and(((int)_1845 >= (int)((int)(_1808 + -31.0f))), ((int)_1845 < (int)((int)(_1808 + 31.0f))))), and(((int)_1846 >= (int)((int)(_1809 + -63.0f))), ((int)_1846 < (int)((int)(_1809 + 63.0f)))))) {
                __loop_exit_1803 = 0;
                break;
              } else {
                _1859 = (int)(_1804) + (int)(1);
                if ((uint)_1859 < (uint)8) {
                  _1804 = _1859;
                  continue;
                } else {
                  _1867 = -10000;
                  _1868 = -10000;
                  _1869 = -10000;
                  _1870 = -10000;
                }
              }
              __loop_exit_1803 = 1;
              break;
              break;
            }
            if (__loop_exit_1803 == 0) {
              _1867 = (_1844 & 127);
              _1868 = (_1845 & 63);
              _1869 = (_1846 & 127);
              _1870 = _1804;
            }
            if (!((uint)_1870 > (uint)5)) {
              if (_1790 == 0) {
                _1876 = 0;
                _1877 = _1798;
                _1878 = _1797;
                _1879 = _1796;
                _1880 = _1795;
                while(true) {
                  _1889 = 0;
                  _1890 = _1877;
                  _1891 = _1878;
                  _1892 = _1879;
                  _1893 = _1880;
                  while(true) {
                    _1900 = 0;
                    while(true) {
                      _1901 = (int)(_1900) + (int)(_1867);
                      _1902 = (int)(_1889) + (int)(_1868);
                      _1903 = (int)(_1876) + (int)(_1869);
                      bool __branch_chain_1899;
                      if (or(((uint)_1902 > (uint)63), ((uint)((int)(_1901) | (int)(_1903)) > (uint)127))) {
                        _1921 = 0;
                        __branch_chain_1899 = true;
                      } else {
                        _1915 = (((uint)(__3__36__0__0__g_surfelIndicesVoxelsTextures.Load(int4(_1901, _1902, ((int)((uint)((uint)(_1903)) + (uint)((uint)((int)((int)((uint)((uint)(_1870)) * (uint)(130))) | (int)(1))))), 0)))).x) & 4194303;
                        if (!and((_1915 != 0), ((uint)((int)(_1915) + (int)(4)) < (uint)3145729))) {
                          _1921 = _1915;
                          __branch_chain_1899 = true;
                        } else {
                          _1927 = _1901;
                          _1928 = _1902;
                          _1929 = _1903;
                          _1930 = _1870;
                          _1931 = _1915;
                          __branch_chain_1899 = false;
                        }
                      }
                      if (__branch_chain_1899) {
                        _1922 = (int)(_1900) + (int)(1);
                        if (and(((int)_1922 < (int)2), (_1921 == 0))) {
                          _1900 = _1922;
                          continue;
                        } else {
                          _1927 = _1893;
                          _1928 = _1892;
                          _1929 = _1891;
                          _1930 = _1890;
                          _1931 = _1921;
                        }
                      }
                      break;
                      break;
                    }
                    _1932 = (int)(_1889) + (int)(1);
                    if (and(((int)_1932 < (int)2), (_1931 == 0))) {
                      _1889 = _1932;
                      _1890 = _1930;
                      _1891 = _1929;
                      _1892 = _1928;
                      _1893 = _1927;
                      continue;
                    }
                    break;
                    break;
                  }
                  _1895 = (int)(_1876) + (int)(1);
                  if (and(((int)_1895 < (int)2), (_1931 == 0))) {
                    _1876 = _1895;
                    _1877 = _1930;
                    _1878 = _1929;
                    _1879 = _1928;
                    _1880 = _1927;
                    continue;
                  }
                  _1883 = _1930;
                  _1884 = _1929;
                  _1885 = _1928;
                  _1886 = _1927;
                  break;
                }
              } else {
                _1883 = _1798;
                _1884 = _1797;
                _1885 = _1796;
                _1886 = _1795;
              }
              if ((uint)_1883 < (uint)6) {
                _1937 = (uint)((uint)(_1883)) * (uint)(130);
                _1943 = (((uint)(__3__36__0__0__g_surfelIndicesVoxelsTextures.Load(int4(_1886, _1885, ((int)((uint)((uint)((int)(_1937) | (int)(1))) + (uint)((uint)(_1884)))), 0)))).x) & 4194303;
                if (and((_1943 != 0), ((uint)((int)(_1943) + (int)(4)) < (uint)3145729))) {
                  _1950 = (uint)(1) << (_1883 & 31);
                  _1952 = ((float)((int)(_1950))) * _1278;
                  _1954 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_1883)) + (uint)(20)))];
                  _1955 = _1954.x;
                  _1956 = _1954.y;
                  _1957 = _1954.z;
                  _1983 = _viewPos.x;
                  _1984 = _viewPos.y;
                  _1985 = _viewPos.z;
                  _1990 = 0.0f;
                  _1991 = 0.0f;
                  _1992 = 0.0f;
                  _1993 = 0.0f;
                  _1994 = 0;
                  while(true) {
                    _1996 = (int)((int)(_1943) + (int)(-1)) + (int)(_1994);
                    _1999 = __3__37__0__0__g_surfelDataBuffer[_1996]._baseColor;
                    _2001 = __3__37__0__0__g_surfelDataBuffer[_1996]._normal;
                    _2004 = __3__37__0__0__g_surfelDataBuffer[_1996]._radius;
                    if (!(_1999 == 0)) {
                      _2007 = __3__37__0__0__g_surfelDataBuffer[_1996]._radiance.z;
                      _2008 = __3__37__0__0__g_surfelDataBuffer[_1996]._radiance.y;
                      _2009 = __3__37__0__0__g_surfelDataBuffer[_1996]._radiance.x;
                      _2015 = (float)((uint)((uint)(_1999 & 255)));
                      _2016 = (float)((uint)((uint)(((uint)((uint)(_1999)) >> 8) & 255)));
                      _2017 = (float)((uint)((uint)(((uint)((uint)(_1999)) >> 16) & 255)));
                      _2042 = select(((_2015 * 0.003921569f) < 0.04045f), (_2015 * 0.000303527f), exp2(log2((_2015 * 0.003717127f) + 0.052132703f) * 2.4f));
                      _2043 = select(((_2016 * 0.003921569f) < 0.04045f), (_2016 * 0.000303527f), exp2(log2((_2016 * 0.003717127f) + 0.052132703f) * 2.4f));
                      _2044 = select(((_2017 * 0.003921569f) < 0.04045f), (_2017 * 0.000303527f), exp2(log2((_2017 * 0.003717127f) + 0.052132703f) * 2.4f));
                      _2056 = (((float)((uint)((uint)(_2001 & 255)))) * 0.007874016f) + -1.0f;
                      _2057 = (((float)((uint)((uint)(((uint)((uint)(_2001)) >> 8) & 255)))) * 0.007874016f) + -1.0f;
                      _2058 = (((float)((uint)((uint)(((uint)((uint)(_2001)) >> 16) & 255)))) * 0.007874016f) + -1.0f;
                      _2060 = rsqrt(dot(float3(_2056, _2057, _2058), float3(_2056, _2057, _2058)));  // [sem: invLength]
                      _2062 = ((_2001 & 16777215) == 0);
                      _2066 = (_1952 * 0.0019607844f) * ((float)((uint16_t)((int16_t)(_2004 & 255))));
                      _2082 = (((((float)((uint)((uint)((uint)((uint)(_1999)) >> 24)))) * 0.003937008f) + -0.5f) * _1952) + ((((_1955 + -63.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_1886)) + (uint)(64)) - (uint)((uint)((int)(_1955))))) & 127)))) * _1952) - _1983);
                      _2083 = (((((float)((uint)((uint)((uint)((uint)(_2001)) >> 24)))) * 0.003937008f) + -0.5f) * _1952) + ((((_1956 + -31.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_1885)) + (uint)(32)) - (uint)((uint)((int)(_1956))))) & 63)))) * _1952) - _1984);
                      _2084 = (((((float)((uint16_t)((int16_t)((uint16_t)(_2004) >> 8)))) * 0.003937008f) + -0.5f) * _1952) + ((((_1957 + -63.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_1884)) + (uint)(64)) - (uint)((uint)((int)(_1957))))) & 127)))) * _1952) - _1985);
                      if (!or(or(or((_2009 < 0.0h), or((_2042 > 1.1f), (_2042 < 0.0f))), or((_2008 < 0.0h), or((_2043 > 1.1f), (_2043 < 0.0f)))), or((_2007 < 0.0h), or((_2044 > 1.1f), (_2044 < 0.0f))))) {
                        _2106 = -0.0f - _209;
                        _2109 = -0.0f - _208;
                        _2112 = -0.0f - _207;
                        _2121 = -0.0f - min(0.0f, (-0.0f - float(_2009)));
                        _2122 = -0.0f - min(0.0f, (-0.0f - float(_2008)));
                        _2123 = -0.0f - min(0.0f, (-0.0f - float(_2007)));
                        _2143 = ((-0.0f - _1337) - (_1690 * _207)) + _2082;
                        _2146 = ((-0.0f - _1338) - (_1690 * _208)) + _2083;
                        _2149 = ((-0.0f - _1339) - (_1690 * _209)) + _2084;
                        _2150 = dot(float3(_2143, _2146, _2149), float3(_2112, _2109, _2106));
                        _2154 = _2143 - (_2150 * _2112);
                        _2155 = _2146 - (_2150 * _2109);
                        _2156 = _2149 - (_2150 * _2106);
                        _2168 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.x;
                        _2169 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.y;
                        _2170 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.z;
                        _2175 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x;
                        _2176 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y;
                        _2177 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z;
                        _2182 = 1.0f / ((float)((uint)((uint)(_1950))));
                        _2186 = frac(((_2170 * _2084) + _2177) * _2182);
                        _2201 = _exposure3.w;
                        _2211 = select(((int)_1883 > (int)5), 1.0f, ((saturate((saturate(dot(float3(_2112, _2109, _2106), float3(select(_2062, _2112, (_2060 * _2056)), select(_2062, _2109, (_2060 * _2057)), select(_2062, _2106, (_2060 * _2058))))) + -0.03125f) * 1.032258f) * ((float)((bool)(dot(float3(_2154, _2155, _2156), float3(_2154, _2155, _2156)) < ((_2066 * _2066) * 64.0f))))) * ((float)((bool)(((__3__36__0__1__g_signedDistanceVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3((((_2168 * _2082) + _2175) * _2182), (((_2169 * _2083) + _2176) * _2182), (((((float)((uint)((uint)(_1937)))) + 1.0f) + ((select((_2186 < 0.0f), 1.0f, 0.0f) + _2186) * 128.0f)) * 0.00096153846f)), 0.0f)).x) > ((_1952 * 0.25f) * (saturate((dot(float3(_2121, _2122, _2123), float3(0.212671f, 0.71516f, 0.072169f)) * 0.0001f) / _2201) + 1.0f)))))));
                        _2218 = (((((_2043 * 0.33951f) + (_2042 * 0.61312f)) + (_2044 * 0.04737f)) * _2121) * _2211) + _1990;
                        _2219 = (((((_2043 * 0.91636f) + (_2042 * 0.0702f)) + (_2044 * 0.01345f)) * _2122) * _2211) + _1991;
                        _2220 = (((((_2043 * 0.10958f) + (_2042 * 0.02062f)) + (_2044 * 0.8698f)) * _2123) * _2211) + _1992;
                        _2221 = _2211 + _1993;
                        _2222 = (int)(_1994) + (int)(1);
                        if ((uint)_2222 < (uint)4) {
                          _1990 = _2218;
                          _1991 = _2219;
                          _1992 = _2220;
                          _1993 = _2221;
                          _1994 = _2222;
                          continue;
                        } else {
                          _2225 = _2218;
                          _2226 = _2219;
                          _2227 = _2220;
                          _2228 = _2221;
                        }
                      } else {
                        _2225 = _1990;
                        _2226 = _1991;
                        _2227 = _1992;
                        _2228 = _1993;
                      }
                    } else {
                      _2225 = _1990;
                      _2226 = _1991;
                      _2227 = _1992;
                      _2228 = _1993;
                    }
                    break;
                    break;
                  }
                  if (_2228 > 0.0f) {
                    _2231 = 1.0f / _2228;
                    _2245 = 1.0f;
                    _2246 = (-0.0f - min(0.0f, (-0.0f - (_2225 * _2231))));
                    _2247 = (-0.0f - min(0.0f, (-0.0f - (_2226 * _2231))));
                    _2248 = (-0.0f - min(0.0f, (-0.0f - (_2227 * _2231))));
                  } else {
                    _2245 = 0.0f;
                    _2246 = _2225;
                    _2247 = _2226;
                    _2248 = _2227;
                  }
                } else {
                  _2245 = 0.0f;
                  _2246 = 0.0f;
                  _2247 = 0.0f;
                  _2248 = 0.0f;
                }
              } else {
                _2245 = 0.0f;
                _2246 = 0.0f;
                _2247 = 0.0f;
                _2248 = 0.0f;
              }
            } else {
              _2245 = 1.0f;
              _2246 = 0.0f;
              _2247 = 0.0f;
              _2248 = 0.0f;
            }
          } else {
            _2245 = 1.0f;
            _2246 = 0.0f;
            _2247 = 0.0f;
            _2248 = 0.0f;
          }
        } else {
          _2245 = 1.0f;
          _2246 = 0.0f;
          _2247 = 0.0f;
          _2248 = 0.0f;
        }
        _2256 = saturate((_1690 * 0.25f) / (((float)((int)((int)((uint)(1) << (_1403 & 31))))) * _1278)) * _2245;
        _2266 = -0.0f - min(0.0f, (-0.0f - (_2246 * _2256)));
        _2267 = -0.0f - min(0.0f, (-0.0f - (_2247 * _2256)));
        _2268 = -0.0f - min(0.0f, (-0.0f - (_2248 * _2256)));
        _2270 = select(((int)_1696 > (int)-1), 1.0f, 0.0f);
        _2271 = max(1e-06f, _1690);
        if (_2271 > 0.0f) {
          _2276 = (_2271 + _1336);
          _2277 = _2266;
          _2278 = _2267;
          _2279 = _2268;
          _2280 = _2270;
        } else {
          _2276 = _2271;
          _2277 = _2266;
          _2278 = _2267;
          _2279 = _2268;
          _2280 = _2270;
        }
      } else {
        _2276 = 0.0f;
        _2277 = 0.0f;
        _2278 = 0.0f;
        _2279 = 0.0f;
        _2280 = _1694;
      }
    } else {
      _2276 = 0.0f;
      _2277 = 0.0f;
      _2278 = 0.0f;
      _2279 = 0.0f;
      _2280 = 0.0f;
    }
  } else {
    _2276 = _1010;
    _2277 = _1006;
    _2278 = _1007;
    _2279 = _1008;
    _2280 = _1009;
  }
  _2283 = saturate(5.0000005f - (_171 * 0.019531252f));  // [sem: expr_sat]
  _2284 = (_1205 != 0);
  if (and((_1204 > 0.0f), and((_1196 > 0.0f), _2284))) {
    if (!(_1196 < _2276)) {
      _2294 = (_2276 <= 0.0f);
    } else {
      _2294 = true;
    }
  } else {
    _2294 = false;
  }
  _2298 = saturate(max(select(_2294, 1.0f, 0.0f), (1.0f - _2283)));  // [sem: expr_sat]
  _2299 = _2298 * _1204;
  _2302 = min(_2283, saturate(1.0f - _2299));
  if (!(_2280 == 0.0f)) {
    _2317 = ((_2302 * _2277) + (_2298 * _1201));
    _2318 = ((_2302 * _2278) + (_2298 * _1202));
    _2319 = ((_2302 * _2279) + (_2298 * _1203));
    _2320 = ((_2302 * _2280) + _2299);
  } else {
    _2317 = _1201;
    _2318 = _1202;
    _2319 = _1203;
    _2320 = _1204;
  }
  _2323 = 1.0f / max(1e-06f, (_2302 + _2298));
  _2327 = _2323 * ((_2302 * _2276) + (_2298 * _1196));
  _2329 = _2323 * _2298;
  _2333 = (_2327 * _207) + _166;
  _2334 = (_2327 * _208) + _167;
  _2335 = (_2327 * _209) + _168;
  [branch]
  if (!(_2327 <= 0.0f)) {
    _2339 = _viewProjRelative[0].x;
    _2340 = _viewProjRelative[1].x;
    _2341 = _viewProjRelative[3].x;
    _2343 = _viewProjRelative[0].y;
    _2344 = _viewProjRelative[1].y;
    _2345 = _viewProjRelative[3].y;
    _2347 = _viewProjRelative[0].z;
    _2348 = _viewProjRelative[1].z;
    _2349 = _viewProjRelative[3].z;
    _2351 = _viewProjRelative[0].w;
    _2352 = _viewProjRelative[1].w;
    _2353 = _viewProjRelative[3].w;
    _2365 = mad(_2349, _2335, mad(_2345, _2334, (_2341 * _2333))) + _2353;
    _2370 = (((mad(_2347, _2335, mad(_2343, _2334, (_2339 * _2333))) + _2351) / _2365) * 0.5f) + 0.5f;
    _2371 = 0.5f - (((mad(_2348, _2335, mad(_2344, _2334, (_2340 * _2333))) + _2352) / _2365) * 0.5f);
    if (and(and((_2370 >= 0.0f), (_2370 <= 1.0f)), and((_2371 >= 0.0f), (_2371 <= 1.0f)))) {
      _2380 = _viewProjRelative[2].w;
      _2381 = _viewProjRelative[2].z;
      _2382 = _viewProjRelative[2].y;
      _2383 = _viewProjRelative[2].x;
      if (and(_2284, (((mad(_2381, _2335, mad(_2382, _2334, (_2383 * _2333))) + _2380) / _2365) > 0.0f))) {
        _2393 = _renderParams.x;
        if (_2393 == 0.0f) {
          _2398 = __3__36__0__0__g_sceneShadowColor.SampleLevel(__3__40__0__0__g_sampler, float2(_2370, _2371), 0.0f);  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod]
          _2406 = float(_2398.x);  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
          _2407 = float(_2398.y);  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
          _2408 = float(_2398.z);  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
        } else {
          _2406 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
          _2407 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
          _2408 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
        }
      } else {
        _2406 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
        _2407 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
        _2408 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
      }
    } else {
      _2406 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
      _2407 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
      _2408 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
    }
    _2412 = _viewPos.x;
    _2413 = _viewPos.y;
    _2414 = -0.0f - _2413;
    _2415 = _viewPos.z;
    _2416 = _2412 + _2333;
    _2417 = _2413 + _2334;
    _2418 = _2415 + _2335;
    _2420 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].x;
    _2421 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].y;
    _2422 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].z;
    _2423 = _2416 - _2420;
    _2424 = _2417 - _2421;
    _2425 = _2418 - _2422;
    _2427 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].x;
    _2428 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].x;
    _2429 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].x;
    _2431 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].y;
    _2432 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].y;
    _2433 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].y;
    _2435 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].z;
    _2436 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].z;
    _2437 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].z;
    _2439 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].w;
    _2440 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].w;
    _2441 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].w;
    _2445 = mad(_2435, _2425, mad(_2431, _2424, (_2427 * _2423))) + _2439;
    _2449 = mad(_2436, _2425, mad(_2432, _2424, (_2428 * _2423))) + _2440;
    _2455 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.y;
    _2456 = 2.0f / _2455;
    _2457 = 1.0f - _2456;
    _2464 = or(or(or((!(_2445 <= _2457)), (!(_2445 >= _2456))), (!(_2449 <= _2457))), (!(_2449 >= _2456)));
    _2470 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].x;
    _2471 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].y;
    _2472 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].z;
    _2473 = _2416 - _2470;
    _2474 = _2417 - _2471;
    _2475 = _2418 - _2472;
    _2477 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].x;
    _2478 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].x;
    _2479 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].x;
    _2481 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].y;
    _2482 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].y;
    _2483 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].y;
    _2485 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].z;
    _2486 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].z;
    _2487 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].z;
    _2489 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].w;
    _2490 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].w;
    _2491 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].w;
    _2495 = mad(_2485, _2475, mad(_2481, _2474, (_2477 * _2473))) + _2489;
    _2499 = mad(_2486, _2475, mad(_2482, _2474, (_2478 * _2473))) + _2490;
    _2510 = or(or(or((!(_2495 <= _2457)), (!(_2495 >= _2456))), (!(_2499 <= _2457))), (!(_2499 >= _2456)));
    _2511 = select(_2510, select(_2464, 0.0f, _2445), _2495);
    _2512 = select(_2510, select(_2464, 0.0f, _2449), _2499);
    _2513 = select(_2510, select(_2464, 0.0f, (mad(_2437, _2425, mad(_2433, _2424, (_2429 * _2423))) + _2441)), (mad(_2487, _2475, mad(_2483, _2474, (_2479 * _2473))) + _2491));
    _2514 = select(_2510, select(_2464, -1, 1), 0);
    [branch]
    if (!(_2514 == -1)) {
      _2517 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.x;
      _2520 = (_2511 * _2517) + -0.5f;
      _2521 = (_2512 * _2455) + -0.5f;
      _2524 = (int)(floor(_2520));
      _2525 = (int)(floor(_2521));
      _2528 = (uint)((uint)(_2524)) + (uint)(1);
      _2529 = (uint)((uint)(_2525)) + (uint)(1);
      if (!or(((uint)_2524 > (uint)((int)((uint)(_2517)))), ((uint)_2525 > (uint)((int)((uint)(_2455)))))) {
        // [sem: _3__36__0__0__g_shadowColorArray_sampleLod]
        _2546 = __3__36__0__0__g_shadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_2511, _2512, ((float)((uint)((uint)(_2514))))), 0.0f);
        _2552 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_2524, _2525, _2514, 0)))).x);
        _2553 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_2528, _2525, _2514, 0)))).x);
        _2554 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_2524, _2529, _2514, 0)))).x);
        _2555 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_2528, _2529, _2514, 0)))).x);
        _2556 = (half)(_2546.x);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
        _2557 = (half)(_2546.y);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
        _2558 = (half)(_2546.z);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
        _2559 = (half)(_2546.w);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
      } else {
        _2552 = 0.0f;
        _2553 = 0.0f;
        _2554 = 0.0f;
        _2555 = 0.0f;
        _2556 = 1.0h;  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
        _2557 = 1.0h;  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
        _2558 = 1.0h;  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
        _2559 = 1.0h;  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
      }
      _2560 = (int)(_2514) << 2;
      _2562 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2560) + (int)(111)))];
      _2563 = _2562.x;
      _2564 = _2562.y;
      _2565 = _2562.z;
      _2566 = _2562.w;
      _2568 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2560) + (int)(112)))];
      _2569 = _2568.x;
      _2570 = _2568.y;
      _2571 = _2568.z;
      _2572 = _2568.w;
      _2574 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2560) + (int)(113)))];
      _2575 = _2574.x;
      _2576 = _2574.y;
      _2577 = _2574.z;
      _2578 = _2574.w;
      _2580 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2560) + (int)(114)))];
      _2581 = _2580.x;
      _2582 = _2580.y;
      _2583 = _2580.z;
      _2584 = _2580.w;
      _2585 = _2563 * _2511;
      _2589 = _2564 * _2511;
      _2593 = _2565 * _2511;
      _2597 = _2566 * _2511;
      _2600 = mad(_2578, _2552, mad(_2572, _2512, _2597)) + _2584;
      _2601 = (mad(_2575, _2552, mad(_2569, _2512, _2585)) + _2581) / _2600;
      _2602 = (mad(_2576, _2552, mad(_2570, _2512, _2589)) + _2582) / _2600;
      _2603 = (mad(_2577, _2552, mad(_2571, _2512, _2593)) + _2583) / _2600;
      _2604 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.z;
      _2606 = _2511 + (_2604 * 4.0f);
      _2622 = mad(_2578, _2553, mad(_2572, _2512, (_2566 * _2606))) + _2584;
      _2626 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.w;
      _2628 = _2512 - (_2626 * 2.0f);
      _2640 = mad(_2578, _2554, mad(_2572, _2628, _2597)) + _2584;
      _2644 = ((mad(_2575, _2554, mad(_2569, _2628, _2585)) + _2581) / _2640) - _2601;
      _2645 = ((mad(_2576, _2554, mad(_2570, _2628, _2589)) + _2582) / _2640) - _2602;
      _2646 = ((mad(_2577, _2554, mad(_2571, _2628, _2593)) + _2583) / _2640) - _2603;
      _2647 = ((mad(_2575, _2553, mad(_2569, _2512, (_2563 * _2606))) + _2581) / _2622) - _2601;
      _2648 = ((mad(_2576, _2553, mad(_2570, _2512, (_2564 * _2606))) + _2582) / _2622) - _2602;
      _2649 = ((mad(_2577, _2553, mad(_2571, _2512, (_2565 * _2606))) + _2583) / _2622) - _2603;
      _2652 = (_2646 * _2648) - (_2645 * _2649);
      _2655 = (_2644 * _2649) - (_2646 * _2647);
      _2658 = (_2645 * _2647) - (_2644 * _2648);
      _2660 = rsqrt(dot(float3(_2652, _2655, _2658), float3(_2652, _2655, _2658)));  // [sem: invLength]
      _2661 = _2652 * _2660;
      _2662 = _2655 * _2660;
      _2663 = _2658 * _2660;
      _2664 = frac(_2520);
      _2669 = (saturate(dot(float3(_207, _208, _209), float3(_2661, _2662, _2663))) * 0.002f) + _2513;
      _2682 = saturate(exp2((_2552 - _2669) * 1.442695e+06f));  // [sem: expr_sat]
      _2684 = saturate(exp2((_2554 - _2669) * 1.442695e+06f));  // [sem: expr_sat]
      _2690 = ((saturate(exp2((_2553 - _2669) * 1.442695e+06f)) - _2682) * _2664) + _2682;
      _2697 = _2661;
      _2698 = _2662;
      _2699 = _2663;
      // [sem: expr_sat]
      _2700 = saturate((((_2684 - _2690) + ((saturate(exp2((_2555 - _2669) * 1.442695e+06f)) - _2684) * _2664)) * frac(_2521)) + _2690);
      _2701 = _2552;
      _2702 = _2553;
      _2703 = _2554;
      _2704 = _2555;
      _2705 = _2556;
      _2706 = _2557;
      _2707 = _2558;
      _2708 = _2559;
    } else {
      _2697 = 0.0f;
      _2698 = 0.0f;
      _2699 = 0.0f;
      _2700 = 0.0f;  // [sem: expr_sat]
      _2701 = 0.0f;
      _2702 = 0.0f;
      _2703 = 0.0f;
      _2704 = 0.0f;
      _2705 = 0.0h;
      _2706 = 0.0h;
      _2707 = 0.0h;
      _2708 = 0.0h;
    }
    _2710 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].x;
    _2711 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].x;
    _2712 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].x;
    _2714 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].y;
    _2715 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].y;
    _2716 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].y;
    _2718 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].z;
    _2719 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].z;
    _2720 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].z;
    _2722 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].w;
    _2723 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].w;
    _2724 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].w;
    _2728 = mad(_2718, _2335, mad(_2714, _2334, (_2710 * _2333))) + _2722;
    _2732 = mad(_2719, _2335, mad(_2715, _2334, (_2711 * _2333))) + _2723;
    _2736 = mad(_2720, _2335, mad(_2716, _2334, (_2712 * _2333))) + _2724;
    _2738 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.y;
    _2739 = 4.0f / _2738;
    _2740 = 1.0f - _2739;
    if (!or(or((!(_2728 <= _2740)), (!(_2728 >= _2739))), (!(_2732 <= _2740)))) {
      _2751 = and((_2736 >= -1.0f), and((_2736 <= 1.0f), (_2732 >= _2739)));
      _2759 = select(_2751, 1e-05f, -0.0001f);
      _2760 = select(_2751, _2728, _2511);
      _2761 = select(_2751, _2732, _2512);
      _2762 = select(_2751, _2736, _2513);
      _2763 = select(_2751, 1, _2514);
      _2764 = ((int)(uint)(_2751));
    } else {
      _2759 = -0.0001f;
      _2760 = _2511;
      _2761 = _2512;
      _2762 = _2513;
      _2763 = _2514;
      _2764 = 0;
    }
    _2766 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].x;
    _2767 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].x;
    _2768 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].x;
    _2770 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].y;
    _2771 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].y;
    _2772 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].y;
    _2774 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].z;
    _2775 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].z;
    _2776 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].z;
    _2778 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].w;
    _2779 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].w;
    _2780 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].w;
    _2784 = mad(_2774, _2335, mad(_2770, _2334, (_2766 * _2333))) + _2778;
    _2788 = mad(_2775, _2335, mad(_2771, _2334, (_2767 * _2333))) + _2779;
    _2792 = mad(_2776, _2335, mad(_2772, _2334, (_2768 * _2333))) + _2780;
    if (!or(or((!(_2784 <= _2740)), (!(_2784 >= _2739))), (!(_2788 <= _2740)))) {
      _2803 = and((_2792 >= -1.0f), and((_2788 >= _2739), (_2792 <= 1.0f)));
      _2811 = select(_2803, 1e-05f, _2759);
      _2812 = select(_2803, _2784, _2760);
      _2813 = select(_2803, _2788, _2761);
      _2814 = select(_2803, _2792, _2762);
      _2815 = select(_2803, 0, _2763);
      _2816 = select(_2803, 1, _2764);
    } else {
      _2811 = _2759;
      _2812 = _2760;
      _2813 = _2761;
      _2814 = _2762;
      _2815 = _2763;
      _2816 = _2764;
    }
    [branch]
    if (!(_2816 == 0)) {
      _2819 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.x;
      _2826 = (int)(floor((_2812 * _2819) + -0.5f));
      _2827 = (int)(floor((_2813 * _2738) + -0.5f));
      _2830 = (uint)((uint)(_2826)) + (uint)(1);
      _2831 = (uint)((uint)(_2827)) + (uint)(1);
      if (!or(((uint)_2826 > (uint)((int)((uint)(_2819)))), ((uint)_2827 > (uint)((int)((uint)(_2738)))))) {
        _2846 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2826, _2827, _2815, 0)))).x);
        _2847 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2830, _2827, _2815, 0)))).x);
        _2848 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2826, _2831, _2815, 0)))).x);
        _2849 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2830, _2831, _2815, 0)))).x);
      } else {
        _2846 = _2701;
        _2847 = _2702;
        _2848 = _2703;
        _2849 = _2704;
      }
      _2850 = (uint)((uint)(_2815)) << 2;
      _2852 = __3__35__0__0__ShadowConstantBuffer_raw[((uint)((uint)((uint)(_2850)) + (uint)(58)))];
      _2853 = _2852.x;
      _2854 = _2852.y;
      _2855 = _2852.z;
      _2856 = _2852.w;
      _2858 = __3__35__0__0__ShadowConstantBuffer_raw[((uint)((uint)((uint)(_2850)) + (uint)(59)))];
      _2859 = _2858.x;
      _2860 = _2858.y;
      _2861 = _2858.z;
      _2862 = _2858.w;
      _2864 = __3__35__0__0__ShadowConstantBuffer_raw[((uint)((uint)((uint)(_2850)) + (uint)(60)))];
      _2865 = _2864.x;
      _2866 = _2864.y;
      _2867 = _2864.z;
      _2868 = _2864.w;
      _2870 = __3__35__0__0__ShadowConstantBuffer_raw[((uint)((uint)((uint)(_2850)) + (uint)(61)))];
      _2871 = _2870.x;
      _2872 = _2870.y;
      _2873 = _2870.z;
      _2874 = _2870.w;
      _2875 = _2853 * _2812;
      _2879 = _2854 * _2812;
      _2883 = _2855 * _2812;
      _2887 = _2856 * _2812;
      _2890 = mad(_2868, _2846, mad(_2862, _2813, _2887)) + _2874;
      _2891 = (mad(_2865, _2846, mad(_2859, _2813, _2875)) + _2871) / _2890;
      _2892 = (mad(_2866, _2846, mad(_2860, _2813, _2879)) + _2872) / _2890;
      _2893 = (mad(_2867, _2846, mad(_2861, _2813, _2883)) + _2873) / _2890;
      _2894 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.z;
      _2896 = _2812 + (_2894 * 8.0f);
      _2912 = mad(_2868, _2847, mad(_2862, _2813, (_2856 * _2896))) + _2874;
      _2916 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.w;
      _2918 = _2813 - (_2916 * 4.0f);
      _2930 = mad(_2868, _2848, mad(_2862, _2918, _2887)) + _2874;
      _2934 = ((mad(_2865, _2848, mad(_2859, _2918, _2875)) + _2871) / _2930) - _2891;
      _2935 = ((mad(_2866, _2848, mad(_2860, _2918, _2879)) + _2872) / _2930) - _2892;
      _2936 = ((mad(_2867, _2848, mad(_2861, _2918, _2883)) + _2873) / _2930) - _2893;
      _2937 = ((mad(_2865, _2847, mad(_2859, _2813, (_2853 * _2896))) + _2871) / _2912) - _2891;
      _2938 = ((mad(_2866, _2847, mad(_2860, _2813, (_2854 * _2896))) + _2872) / _2912) - _2892;
      _2939 = ((mad(_2867, _2847, mad(_2861, _2813, (_2855 * _2896))) + _2873) / _2912) - _2893;
      _2942 = (_2936 * _2938) - (_2935 * _2939);
      _2945 = (_2934 * _2939) - (_2936 * _2937);
      _2948 = (_2935 * _2937) - (_2934 * _2938);
      _2950 = rsqrt(dot(float3(_2942, _2945, _2948), float3(_2942, _2945, _2948)));  // [sem: invLength]
      _2955 = _sunDirection.y;
      bool __branch_chain_2845;
      if (_2955 > 0.0f) {
        __branch_chain_2845 = true;
      } else {
        _2959 = _moonDirection.y;
        if (_2955 > _2959) {
          __branch_chain_2845 = true;
        } else {
          __branch_chain_2845 = false;
        }
      }
      if (__branch_chain_2845) {
        _2962 = _sunDirection.x;
        _2963 = _sunDirection.z;
        _2968 = _2962;
        _2969 = _2955;
        _2970 = _2963;
      } else {
        _2965 = _moonDirection.x;
        _2966 = _moonDirection.z;
        _2968 = _2965;
        _2969 = _2959;
        _2970 = _2966;
      }
      _2976 = (_2811 - (saturate(-0.0f - dot(float3(_2968, _2969, _2970), float3(_207, _208, _209))) * 0.0001f)) + _2814;
      _2989 = (_2942 * _2950);
      _2990 = (_2945 * _2950);
      _2991 = (_2948 * _2950);
      _2992 = min(((float)((bool)(_2846 > _2976))), min(min(((float)((bool)(_2847 > _2976))), ((float)((bool)(_2848 > _2976)))), ((float)((bool)(_2849 > _2976)))));
    } else {
      _2989 = _2697;
      _2990 = _2698;
      _2991 = _2699;
      _2992 = _2700;
    }
    _2994 = __3__35__0__0__ShadowConstantBuffer_view._shadowRelativePosition.x;
    _2995 = __3__35__0__0__ShadowConstantBuffer_view._shadowRelativePosition.y;
    _2996 = __3__35__0__0__ShadowConstantBuffer_view._shadowRelativePosition.z;
    _2997 = _2412 - _2994;
    _2998 = _2413 - _2995;
    _2999 = _2415 - _2996;
    _3000 = _2997 + _2333;
    _3001 = _2998 + _2334;
    _3002 = _2999 + _2335;
    _3004 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].x;
    _3005 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].x;
    _3006 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].x;
    _3008 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].y;
    _3009 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].y;
    _3010 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].y;
    _3012 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].z;
    _3013 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].z;
    _3014 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].z;
    _3016 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].w;
    _3017 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].w;
    _3018 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].w;
    _3022 = mad(_3012, _3002, mad(_3008, _3001, (_3000 * _3004))) + _3016;
    _3026 = mad(_3013, _3002, mad(_3009, _3001, (_3000 * _3005))) + _3017;
    _3030 = mad(_3014, _3002, mad(_3010, _3001, (_3000 * _3006))) + _3018;
    if (saturate(_3022) == _3022) {
      if (and((_3030 >= 0.0001f), and((_3030 <= 1.0f), (saturate(_3026) == _3026)))) {
        _3045 = frac((_3022 * 1024.0f) + -0.5f);
        _3049 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_3022, _3026));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
        _3054 = _3030 + -0.005f;
        _3059 = select((_3049.w > _3054), 1.0f, 0.0f);
        _3061 = select((_3049.x > _3054), 1.0f, 0.0f);
        _3068 = ((select((_3049.z > _3054), 1.0f, 0.0f) - _3059) * _3045) + _3059;
        // [sem: expr_sat]
        _3074 = saturate((((((select((_3049.y > _3054), 1.0f, 0.0f) - _3061) * _3045) + _3061) - _3068) * frac((_3026 * 1024.0f) + -0.5f)) + _3068);
      } else {
        _3074 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _3074 = 1.0f;  // [sem: expr_sat]
    }
    _3076 = saturate(_2705);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived_derived_sat]
    _3077 = saturate(_2706);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived_derived_sat]
    _3078 = saturate(_2707);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived_derived_sat]
    _3092 = ((half)(((half)(_3077 * 0.3395996h)) + ((half)(_3076 * 0.61328125h)))) + ((half)(_3078 * 0.04736328h));
    _3093 = ((half)(((half)(_3077 * 0.9165039h)) + ((half)(_3076 * 0.07019043h)))) + ((half)(_3078 * 0.013450623h));
    _3094 = ((half)(((half)(_3077 * 0.109558105h)) + ((half)(_3076 * 0.020614624h)))) + ((half)(_3078 * 0.8696289h));
    _3096 = _sunDirection.y;
    _3097 = (_3096 > 0.0f);
    bool __branch_chain_3073;
    if (_3097) {
      __branch_chain_3073 = true;
    } else {
      _3100 = _moonDirection.y;
      if (_3096 > _3100) {
        __branch_chain_3073 = true;
      } else {
        __branch_chain_3073 = false;
      }
    }
    if (__branch_chain_3073) {
      _3103 = _sunDirection.x;
      _3104 = _sunDirection.z;
      _3109 = _3103;
      _3110 = _3096;
      _3111 = _3104;
    } else {
      _3106 = _moonDirection.x;
      _3107 = _moonDirection.z;
      _3109 = _3106;
      _3110 = _3100;
      _3111 = _3107;
    }
    bool __defer_3108_3116 = false;
    if (_3097) {
      __defer_3108_3116 = true;
    } else {
      _3114 = _moonDirection.y;
      if (_3096 > _3114) {
        __defer_3108_3116 = true;
      } else {
        _3150 = _precomputedAmbient7.w;
        _3152 = _underwaterLightExtinction;
        if (!(_3152 == 0.0f)) {
          _3156 = _atmosphereSeaBaseline;
          _3157 = _underwaterExtinctionStartDepth;
          _3160 = _underwaterExtinctionEndDepth;
          _3165 = saturate(((_2414 - _3157) + _3156) / (_3160 - _3157));  // [sem: expr_sat]
        } else {
          _3165 = 0.0f;  // [sem: expr_sat]
        }
        _3167 = _underwatertExtinctionScale.x;
        _3172 = _exposure0.x;
        _3174 = _inverseExposureBoostMax;
        _3180 = _moonDirection.x;
        _3181 = _moonDirection.z;
        _3182 = _sunDirection.x;
        _3183 = _sunDirection.z;
        _3189 = ((exp2(((-0.0f - ((_3152 * _3165) * _3167)) / min(_3174, max(1.0f, _3172))) * 1.442695f) * _3150) * (0.5f - (dot(float3(_3182, _3096, _3183), float3(_3180, _3114, _3181)) * 0.5f)));
      }
    }
    if (__defer_3108_3116) {
      _3118 = _precomputedAmbient7.y;
      _3120 = _underwaterLightExtinction;
      if (!(_3120 == 0.0f)) {
        _3124 = _atmosphereSeaBaseline;
        _3125 = _underwaterExtinctionStartDepth;
        _3128 = _underwaterExtinctionEndDepth;
        _3133 = saturate(((_2414 - _3125) + _3124) / (_3128 - _3125));  // [sem: expr_sat]
      } else {
        _3133 = 0.0f;  // [sem: expr_sat]
      }
      _3135 = _underwatertExtinctionScale.x;
      _3140 = _exposure0.x;
      _3142 = _inverseExposureBoostMax;
      _3189 = (exp2(((-0.0f - ((_3120 * _3133) * _3135)) / min(_3142, max(1.0f, _3140))) * 1.442695f) * _3118);
    }
    _3191 = _earthRadius;
    _3192 = _2417 + _3191;
    _3198 = sqrt(((_2418 * _2418) + (_2416 * _2416)) + (_3192 * _3192));
    _3203 = dot(float3((_2416 / _3198), (_3192 / _3198), (_2418 / _3198)), float3(_3109, _3110, _3111));
    _3205 = _atmosphereThickness;
    _3207 = _3205 + -16.0f;
    _3209 = min(max(((_3198 - _3191) / _3205), 16.0f), _3207);
    _3211 = _3205 + -32.0f;
    _3217 = max(_3209, 0.0f);
    _3218 = _3191 * 2.0f;
    _3224 = (-0.0f - sqrt((_3217 + _3218) * _3217)) / (_3217 + _3191);
    if (_3203 > _3224) {
      _3247 = ((exp2(log2(saturate((_3203 - _3224) / (1.0f - _3224))) * 0.2f) * 0.4921875f) + 0.50390625f);
    } else {
      _3247 = ((exp2(log2(saturate((_3224 - _3203) / (_3224 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
    }
    // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
    _3252 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_3209 + -16.0f) / _3211)) * 0.5f) * 0.96875f) + 0.015625f), _3247), 0.0f);
    _3256 = _rayleighScatteringColor;
    _3269 = _mieAerosolDensity;
    _3270 = _mieAerosolAbsorption;
    _3271 = _3270 + 1.0f;
    _3272 = _3269 * 2e-05f;
    _3274 = (_3272 * _3252.y) * _3271;
    _3276 = _ozoneRatio;
    _3280 = (((float)((uint)((uint)(((uint)((uint)(_3256)) >> 16) & 255)))) * 1.9607843e-07f) + (_3276 * 2.0556001e-06f);
    _3283 = (((float)((uint)((uint)(((uint)((uint)(_3256)) >> 8) & 255)))) * 1.9607843e-07f) + (_3276 * 4.9788005e-06f);
    _3286 = (_3276 * 2.1360002e-07f) + (((float)((uint)((uint)(_3256 & 255)))) * 1.9607843e-07f);
    _3292 = exp2(((_3280 * _3252.x) + _3274) * -1.442695f);
    _3293 = exp2(((_3283 * _3252.x) + _3274) * -1.442695f);
    _3294 = exp2(((_3286 * _3252.x) + _3274) * -1.442695f);
    _3313 = sqrt((_2333 * _2333) + (_2335 * _2335));
    _3315 = _cloudAltitude;
    _3321 = (_3315 - (max(((_3313 * _3313) + -400000.0f), 0.0f) * 1e-06f)) - _2413;
    _3329 = _cloudThickness;
    _3333 = (_3329 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_3110 > 0.0f))) - (int)((int)(uint)((int)(_3110 < 0.0f)))))) * 0.5f))) + _3321;
    if (_2334 < _3321) {
      _3336 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3109, _3110, _3111));
      _3342 = select((abs(_3336) < 1e-08f), 1e+08f, ((_3333 - dot(float3(0.0f, 1.0f, 0.0f), float3(_2333, _2334, _2335))) / _3336));
      _3348 = ((_3342 * _3109) + _2333);
      _3349 = _3333;
      _3350 = ((_3342 * _3111) + _2335);
    } else {
      _3348 = _2333;
      _3349 = _2334;
      _3350 = _2335;
    }
    _3361 = _cloudScatteringCoefficient;
    _3362 = _distanceScale;
    _3363 = _3361 / _3362;
    _3364 = _3362 * -1.442695f;
    _3370 = saturate(abs(_3110) * 4.0f);  // [sem: expr_sat]
    _3372 = (_3370 * _3370) * exp2((_3364 * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_3348 * 5e-05f) + 0.5f), ((_3349 - _3321) / _3329), ((_3350 * 5e-05f) + 0.5f)), 0.0f)).x)) * _3363);
    _3379 = ((1.0f - _3372) * saturate(((_2334 - _3329) - _3321) * 0.1f)) + _3372;
    _3380 = _3379 * (((_3293 * 0.33951f) + (_3292 * 0.61312f)) + (_3294 * 0.04737f));
    _3381 = _3379 * (((_3293 * 0.91636f) + (_3292 * 0.0702f)) + (_3294 * 0.01345f));
    _3382 = _3379 * (((_3293 * 0.10958f) + (_3292 * 0.02062f)) + (_3294 * 0.8698f));
    _3398 = float(saturate(_2708));
    if (and((_1005 != 0), (!_1025))) {
      _3400 = (_1200 > 0.0f);
      if (_1004 > 0.0f) {
        _3411 = (half)(half(_1001));
        _3412 = (half)(half(_1002));
        _3413 = (half)(half(_1003));
        _3414 = dot(float3(select(_3400, _1197, _2989), select(_3400, _1198, _2990), select(_3400, _1199, _2991)), float3(_3109, _3110, _3111));
      } else {
        _3411 = _3092;
        _3412 = _3093;
        _3413 = _3094;
        _3414 = _3398;
      }
    } else {
      _3411 = _3092;
      _3412 = _3093;
      _3413 = _3094;
      _3414 = _3398;
    }
    _3424 = float(half(saturate(_3414) * 0.31830987f)) * ((min(_2992, _3074) * 0.5f) * _3189);
    // RenoDX: >>> [Patch: PurkinjeDirectLight] [Version: 2.06.00]
    // Description: Gives moonlight that reaches a ray traced bounce hit the same scotopic blue shift that direct moonlight gets on screen. The shift acts on the light colour before the surface colour multiplies it, and it lands on the light as it arrives: after the second working-space conversion below when that runs, directly when Direct Light Color Fix skips it. The moon predicate is this shader's own sun-versus-moon rule. Off, daytime and sunlight leave the value untouched.
    if (PURKINJE_EFFECT == 1.f) {
      float3 _rndx_purkinje_light = ApplyPurkinjeShiftBeforeConversion(
          float3(_3380, _3381, _3382), _sunDirection.y,
          (_sunDirection.y <= 0.0f) && (_sunDirection.y <= _moonDirection.y),
          DIRECT_LIGHT_MATRIX_FIX != 0.f);
      _3380 = _rndx_purkinje_light.x;
      _3381 = _rndx_purkinje_light.y;
      _3382 = _rndx_purkinje_light.z;
    }
    // RenoDX: <<< [Patch: PurkinjeDirectLight]
    // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
    // Description: The game converts the direct beam's transmittance to working space a second time here, on a value the lines above already converted; because the matrix rows sum to one that second pass only desaturates. On uses the single conversion, so low-sun light keeps the colour of the sky it arrives through, while every other factor of the term is unchanged. Off is the exact vanilla double conversion.
    _3426 = (_3424 * ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? _3380 : (((_3380 * 0.61312f) + (_3381 * 0.33951f)) + (_3382 * 0.04737f)))) * float(_3411);
    _3428 = (_3424 * ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? _3381 : (((_3380 * 0.0702f) + (_3381 * 0.91636f)) + (_3382 * 0.01345f)))) * float(_3412);
    _3430 = (_3424 * ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? _3382 : (((_3380 * 0.02062f) + (_3381 * 0.10958f)) + (_3382 * 0.8698f)))) * float(_3413);
    // RenoDX: <<< [Patch: DirectLightMatrixFix]
    _3432 = _exposure3.w;
    _3435 = dot(float3(_3426, _3428, _3430), float3(0.212671f, 0.71516f, 0.072169f));
    _3436 = min((max(0.0005f, _3432) * 4096.0f), _3435);
    _3440 = max(1e-09f, _3435);
    _3441 = (_3436 * _3426) / _3440;
    _3442 = (_3436 * _3428) / _3440;
    _3443 = (_3436 * _3430) / _3440;
    _3445 = _renderParams2.z;
    if (or((_103 == 33), (_103 == 53))) {
      bool __branch_chain_3452;
      if (_3097) {
        __branch_chain_3452 = true;
      } else {
        _3455 = _moonDirection.y;
        if (_3096 > _3455) {
          __branch_chain_3452 = true;
        } else {
          __branch_chain_3452 = false;
        }
      }
      if (__branch_chain_3452) {
        _3458 = _sunDirection.x;
        _3459 = _sunDirection.z;
        _3464 = _3458;
        _3465 = _3096;
        _3466 = _3459;
      } else {
        _3461 = _moonDirection.x;
        _3462 = _moonDirection.z;
        _3464 = _3461;
        _3465 = _3455;
        _3466 = _3462;
      }
      _3471 = rsqrt(dot(float3(_166, _167, _168), float3(_166, _167, _168)));  // [sem: invLength]
      _3472 = _3471 * _166;
      _3473 = _3471 * _167;
      _3474 = _3471 * _168;
      _3478 = _166 - (_126 * 0.04f);
      _3479 = _167 - (_127 * 0.04f);
      _3480 = _168 - (_128 * 0.04f);
      _3484 = (_2412 - _2420) + _3478;
      _3485 = (_2413 - _2421) + _3479;
      _3486 = (_2415 - _2422) + _3480;
      _3490 = mad(_2435, _3486, mad(_2431, _3485, (_3484 * _2427))) + _2439;
      _3494 = mad(_2436, _3486, mad(_2432, _3485, (_3484 * _2428))) + _2440;
      _3505 = or(or(or((!(_3490 <= _2457)), (!(_3490 >= _2456))), (!(_3494 <= _2457))), (!(_3494 >= _2456)));
      _3513 = (_2412 - _2470) + _3478;
      _3514 = (_2413 - _2471) + _3479;
      _3515 = (_2415 - _2472) + _3480;
      _3519 = mad(_2485, _3515, mad(_2481, _3514, (_3513 * _2477))) + _2489;
      _3523 = mad(_2486, _3515, mad(_2482, _3514, (_3513 * _2478))) + _2490;
      _3534 = or(or(or((!(_3519 <= _2457)), (!(_3519 >= _2456))), (!(_3523 <= _2457))), (!(_3523 >= _2456)));
      _3536 = select(and(_3534, _3505), 0.0f, 0.001f);
      _3537 = select(_3534, select(_3505, 0.0f, _3490), _3519);
      _3538 = select(_3534, select(_3505, 0.0f, _3494), _3523);
      _3539 = select(_3534, select(_3505, 0.0f, (mad(_2437, _3486, mad(_2433, _3485, (_3484 * _2429))) + _2441)), (mad(_2487, _3515, mad(_2483, _3514, (_3513 * _2479))) + _2491));
      _3540 = select(_3534, select(_3505, -1, 1), 0);
      [branch]
      if (!(_3540 == -1)) {
        _3543 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.x;
        _3546 = (_3537 * _3543) + -0.5f;
        _3547 = (_3538 * _2455) + -0.5f;
        _3550 = (int)(floor(_3546));
        _3551 = (int)(floor(_3547));
        _3554 = (uint)((uint)(_3550)) + (uint)(1);
        _3555 = (uint)((uint)(_3551)) + (uint)(1);
        if (!or(((uint)_3550 > (uint)((int)((uint)(_3543)))), ((uint)_3551 > (uint)((int)((uint)(_2455)))))) {
          _3570 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_3550, _3551, _3540, 0)))).x);
          _3571 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_3554, _3551, _3540, 0)))).x);
          _3572 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_3550, _3555, _3540, 0)))).x);
          _3573 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_3554, _3555, _3540, 0)))).x);
        } else {
          _3570 = 0.0f;
          _3571 = 0.0f;
          _3572 = 0.0f;
          _3573 = 0.0f;
        }
        _3574 = (int)(_3540) << 2;
        _3576 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3574) + (int)(111)))];
        _3577 = _3576.x;
        _3578 = _3576.y;
        _3579 = _3576.z;
        _3580 = _3576.w;
        _3582 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3574) + (int)(112)))];
        _3583 = _3582.x;
        _3584 = _3582.y;
        _3585 = _3582.z;
        _3586 = _3582.w;
        _3588 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3574) + (int)(113)))];
        _3589 = _3588.x;
        _3590 = _3588.y;
        _3591 = _3588.z;
        _3592 = _3588.w;
        _3594 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3574) + (int)(114)))];
        _3595 = _3594.x;
        _3596 = _3594.y;
        _3597 = _3594.z;
        _3598 = _3594.w;
        _3599 = _3577 * _3537;
        _3603 = _3578 * _3537;
        _3607 = _3579 * _3537;
        _3611 = _3580 * _3537;
        _3614 = mad(_3592, _3570, mad(_3586, _3538, _3611)) + _3598;
        _3615 = (mad(_3589, _3570, mad(_3583, _3538, _3599)) + _3595) / _3614;
        _3616 = (mad(_3590, _3570, mad(_3584, _3538, _3603)) + _3596) / _3614;
        _3617 = (mad(_3591, _3570, mad(_3585, _3538, _3607)) + _3597) / _3614;
        _3618 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.z;
        _3620 = _3537 + (_3618 * 4.0f);
        _3636 = mad(_3592, _3571, mad(_3586, _3538, (_3580 * _3620))) + _3598;
        _3640 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.w;
        _3642 = _3538 - (_3640 * 2.0f);
        _3654 = mad(_3592, _3572, mad(_3586, _3642, _3611)) + _3598;
        _3658 = ((mad(_3589, _3572, mad(_3583, _3642, _3599)) + _3595) / _3654) - _3615;
        _3659 = ((mad(_3590, _3572, mad(_3584, _3642, _3603)) + _3596) / _3654) - _3616;
        _3660 = ((mad(_3591, _3572, mad(_3585, _3642, _3607)) + _3597) / _3654) - _3617;
        _3661 = ((mad(_3589, _3571, mad(_3583, _3538, (_3577 * _3620))) + _3595) / _3636) - _3615;
        _3662 = ((mad(_3590, _3571, mad(_3584, _3538, (_3578 * _3620))) + _3596) / _3636) - _3616;
        _3663 = ((mad(_3591, _3571, mad(_3585, _3538, (_3579 * _3620))) + _3597) / _3636) - _3617;
        _3666 = (_3660 * _3662) - (_3659 * _3663);
        _3669 = (_3658 * _3663) - (_3660 * _3661);
        _3672 = (_3659 * _3661) - (_3658 * _3662);
        _3674 = rsqrt(dot(float3(_3666, _3669, _3672), float3(_3666, _3669, _3672)));  // [sem: invLength]
        _3678 = frac(_3546);
        _3683 = (saturate(dot(float3(_3472, _3473, _3474), float3((_3666 * _3674), (_3669 * _3674), (_3672 * _3674)))) * 0.002f) + _3539;
        _3696 = saturate(exp2((_3570 - _3683) * 1.442695e+06f));  // [sem: expr_sat]
        _3698 = saturate(exp2((_3572 - _3683) * 1.442695e+06f));  // [sem: expr_sat]
        _3704 = ((saturate(exp2((_3571 - _3683) * 1.442695e+06f)) - _3696) * _3678) + _3696;
        // [sem: expr_sat]
        _3711 = saturate((((_3698 - _3704) + ((saturate(exp2((_3573 - _3683) * 1.442695e+06f)) - _3698) * _3678)) * frac(_3547)) + _3704);
        _3712 = _3570;
        _3713 = _3571;
        _3714 = _3572;
        _3715 = _3573;
      } else {
        _3711 = 1.0f;  // [sem: expr_sat]
        _3712 = 0.0f;
        _3713 = 0.0f;
        _3714 = 0.0f;
        _3715 = 0.0f;
      }
      _3719 = mad(_2718, _3480, mad(_2714, _3479, (_2710 * _3478))) + _2722;
      _3723 = mad(_2719, _3480, mad(_2715, _3479, (_2711 * _3478))) + _2723;
      _3727 = mad(_2720, _3480, mad(_2716, _3479, (_2712 * _3478))) + _2724;
      if (!or(or((!(_3719 <= _2740)), (!(_3719 >= _2739))), (!(_3723 <= _2740)))) {
        _3738 = and((_3727 >= -1.0f), and((_3723 >= _2739), (_3727 <= 1.0f)));
        _3746 = select(_3738, 1e-05f, _3536);
        _3747 = select(_3738, _3719, _3537);
        _3748 = select(_3738, _3723, _3538);
        _3749 = select(_3738, _3727, _3539);
        _3750 = select(_3738, 1, _3540);
        _3751 = ((int)(uint)(_3738));
      } else {
        _3746 = _3536;
        _3747 = _3537;
        _3748 = _3538;
        _3749 = _3539;
        _3750 = _3540;
        _3751 = 0;
      }
      _3755 = mad(_2774, _3480, mad(_2770, _3479, (_2766 * _3478))) + _2778;
      _3759 = mad(_2775, _3480, mad(_2771, _3479, (_2767 * _3478))) + _2779;
      _3763 = mad(_2776, _3480, mad(_2772, _3479, (_2768 * _3478))) + _2780;
      if (!or(or((!(_3755 <= _2740)), (!(_3755 >= _2739))), (!(_3759 <= _2740)))) {
        _3774 = and((_3763 >= -1.0f), and((_3759 >= _2739), (_3763 <= 1.0f)));
        _3782 = select(_3774, 1e-05f, _3746);
        _3783 = select(_3774, _3755, _3747);
        _3784 = select(_3774, _3759, _3748);
        _3785 = select(_3774, _3763, _3749);
        _3786 = select(_3774, 0, _3750);
        _3787 = select(_3774, 1, _3751);
      } else {
        _3782 = _3746;
        _3783 = _3747;
        _3784 = _3748;
        _3785 = _3749;
        _3786 = _3750;
        _3787 = _3751;
      }
      [branch]
      if (!(_3787 == 0)) {
        _3790 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.x;
        _3797 = (int)(floor((_3783 * _3790) + -0.5f));
        _3798 = (int)(floor((_3784 * _2738) + -0.5f));
        _3801 = (uint)((uint)(_3797)) + (uint)(1);
        _3802 = (uint)((uint)(_3798)) + (uint)(1);
        if (!or(((uint)_3797 > (uint)((int)((uint)(_3790)))), ((uint)_3798 > (uint)((int)((uint)(_2738)))))) {
          _3817 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3797, _3798, _3786, 0)))).x);
          _3818 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3801, _3798, _3786, 0)))).x);
          _3819 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3797, _3802, _3786, 0)))).x);
          _3820 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3801, _3802, _3786, 0)))).x);
        } else {
          _3817 = _3712;
          _3818 = _3713;
          _3819 = _3714;
          _3820 = _3715;
        }
        bool __branch_chain_3816;
        if (_3097) {
          __branch_chain_3816 = true;
        } else {
          _3823 = _moonDirection.y;
          if (_3096 > _3823) {
            __branch_chain_3816 = true;
          } else {
            __branch_chain_3816 = false;
          }
        }
        if (__branch_chain_3816) {
          _3826 = _sunDirection.x;
          _3827 = _sunDirection.z;
          _3832 = _3826;
          _3833 = _3096;
          _3834 = _3827;
        } else {
          _3829 = _moonDirection.x;
          _3830 = _moonDirection.z;
          _3832 = _3829;
          _3833 = _3823;
          _3834 = _3830;
        }
        _3840 = (_3782 - (saturate(-0.0f - dot(float3(_3832, _3833, _3834), float3(_3472, _3473, _3474))) * 0.0001f)) + _3785;
        _3853 = min(((float)((bool)(_3817 > _3840))), min(min(((float)((bool)(_3818 > _3840))), ((float)((bool)(_3819 > _3840)))), ((float)((bool)(_3820 > _3840)))));
      } else {
        _3853 = _3711;
      }
      _3854 = _2997 + _3478;
      _3855 = _2998 + _3479;
      _3856 = _2999 + _3480;
      _3860 = mad(_3012, _3856, mad(_3008, _3855, (_3854 * _3004))) + _3016;
      _3864 = mad(_3013, _3856, mad(_3009, _3855, (_3854 * _3005))) + _3017;
      _3868 = mad(_3014, _3856, mad(_3010, _3855, (_3854 * _3006))) + _3018;
      if (saturate(_3860) == _3860) {
        if (and((_3868 >= 0.0001f), and((_3868 <= 1.0f), (saturate(_3864) == _3864)))) {
          _3883 = frac((_3860 * 1024.0f) + -0.5f);
          _3887 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_3860, _3864));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
          _3892 = _3868 + -0.005f;
          _3897 = select((_3887.w > _3892), 1.0f, 0.0f);
          _3899 = select((_3887.x > _3892), 1.0f, 0.0f);
          _3906 = ((select((_3887.z > _3892), 1.0f, 0.0f) - _3897) * _3883) + _3897;
          // [sem: expr_sat]
          _3912 = saturate((((((select((_3887.y > _3892), 1.0f, 0.0f) - _3899) * _3883) + _3899) - _3906) * frac((_3864 * 1024.0f) + -0.5f)) + _3906);
        } else {
          _3912 = 1.0f;  // [sem: expr_sat]
        }
      } else {
        _3912 = 1.0f;  // [sem: expr_sat]
      }
      _3918 = __3__36__0__0__g_baseColor.Load(int3(_80, _82, 0));  // [sem: _3__36__0__0__g_baseColor_load]
      _3924 = ((float)((uint)((uint)(((uint)((uint)(_3918.x)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _3927 = ((float)((uint)((uint)(_3918.x & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _3931 = ((float)((uint)((uint)(((uint)((uint)(_3918.y)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
      _3932 = _3924 * _3924;
      _3933 = _3927 * _3927;
      _3934 = _3931 * _3931;
      bool __defer_3911_3954 = false;
      if (_3097) {
        __defer_3911_3954 = true;
      } else {
        _3952 = _moonDirection.y;
        if (_3096 > _3952) {
          __defer_3911_3954 = true;
        } else {
          _3987 = _precomputedAmbient7.w;
          _3989 = _underwaterLightExtinction;
          if (!(_3989 == 0.0f)) {
            _3992 = _atmosphereSeaBaseline;
            _3994 = _underwaterExtinctionStartDepth;
            _3996 = _underwaterExtinctionEndDepth;
            _4001 = saturate(((_3992 - _2413) - _3994) / (_3996 - _3994));  // [sem: expr_sat]
          } else {
            _4001 = 0.0f;  // [sem: expr_sat]
          }
          _4003 = _underwatertExtinctionScale.x;
          _4008 = _exposure0.x;
          _4010 = _inverseExposureBoostMax;
          _4016 = _moonDirection.x;
          _4017 = _moonDirection.z;
          _4018 = _sunDirection.x;
          _4019 = _sunDirection.z;
          _4025 = ((exp2(((-0.0f - ((_3989 * _4001) * _4003)) / min(_4010, max(1.0f, _4008))) * 1.442695f) * _3987) * (0.5f - (dot(float3(_4018, _3096, _4019), float3(_4016, _3952, _4017)) * 0.5f)));
        }
      }
      if (__defer_3911_3954) {
        _3956 = _precomputedAmbient7.y;
        _3958 = _underwaterLightExtinction;
        if (!(_3958 == 0.0f)) {
          _3961 = _atmosphereSeaBaseline;
          _3963 = _underwaterExtinctionStartDepth;
          _3965 = _underwaterExtinctionEndDepth;
          _3970 = saturate(((_3961 - _2413) - _3963) / (_3965 - _3963));  // [sem: expr_sat]
        } else {
          _3970 = 0.0f;  // [sem: expr_sat]
        }
        _3972 = _underwatertExtinctionScale.x;
        _3977 = _exposure0.x;
        _3979 = _inverseExposureBoostMax;
        _4025 = (exp2(((-0.0f - ((_3958 * _3970) * _3972)) / min(_3979, max(1.0f, _3977))) * 1.442695f) * _3956);
      }
      _4026 = _2412 + _166;
      _4028 = (_3191 + _2413) + _167;
      _4029 = _2415 + _168;
      _4035 = sqrt(((_4029 * _4029) + (_4026 * _4026)) + (_4028 * _4028));
      _4040 = dot(float3((_4026 / _4035), (_4028 / _4035), (_4029 / _4035)), float3(_3464, _3465, _3466));
      _4043 = min(max(((_4035 - _3191) / _3205), 16.0f), _3207);
      _4050 = max(_4043, 0.0f);
      _4056 = (-0.0f - sqrt((_4050 + _3218) * _4050)) / (_4050 + _3191);
      if (_4040 > _4056) {
        _4079 = ((exp2(log2(saturate((_4040 - _4056) / (1.0f - _4056))) * 0.2f) * 0.4921875f) + 0.50390625f);
      } else {
        _4079 = ((exp2(log2(saturate((_4056 - _4040) / (_4056 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
      }
      // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
      _4082 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_4043 + -16.0f) / _3211)) * 0.5f) * 0.96875f) + 0.015625f), _4079), 0.0f);
      _4086 = (_3272 * _3271) * _4082.y;
      _4096 = exp2((_4086 + (_4082.x * _3280)) * -1.442695f);
      _4097 = exp2((_4086 + (_4082.x * _3283)) * -1.442695f);
      _4098 = exp2((_4086 + (_4082.x * _3286)) * -1.442695f);
      _4117 = sqrt((_168 * _168) + (_166 * _166));
      _4123 = (_3315 - (max(((_4117 * _4117) + -400000.0f), 0.0f) * 1e-06f)) - _2413;
      _4133 = _4123 + ((0.5f - (((float)((int)((int)((int)(uint)((int)(_3465 > 0.0f))) - (int)((int)(uint)((int)(_3465 < 0.0f)))))) * 0.5f)) * _3329);
      if (_167 < _4123) {
        _4136 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3464, _3465, _3466));
        _4142 = select((abs(_4136) < 1e-08f), 1e+08f, ((_4133 - dot(float3(0.0f, 1.0f, 0.0f), float3(_166, _167, _168))) / _4136));
        _4148 = ((_4142 * _3464) + _166);
        _4149 = _4133;
        _4150 = ((_4142 * _3466) + _168);
      } else {
        _4148 = _166;
        _4149 = _167;
        _4150 = _168;
      }
      _4164 = saturate(abs(_3465) * 4.0f);  // [sem: expr_sat]
      _4166 = (_4164 * _4164) * exp2((_3364 * _3363) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_4148 * 5e-05f) + 0.5f), ((_4149 - _4123) / _3329), ((_4150 * 5e-05f) + 0.5f)), 0.0f)).x));
      _4173 = ((1.0f - _4166) * saturate(((_167 - _3329) - _4123) * 0.1f)) + _4166;
      _4174 = _4173 * (((_4097 * 0.33951f) + (_4096 * 0.61312f)) + (_4098 * 0.04737f));
      _4175 = _4173 * (((_4097 * 0.91636f) + (_4096 * 0.0702f)) + (_4098 * 0.01345f));
      _4176 = _4173 * (((_4097 * 0.10958f) + (_4096 * 0.02062f)) + (_4098 * 0.8698f));
      _4192 = ((max(0.0f, (0.3f - dot(float3(_126, _127, _128), float3(_3464, _3465, _3466)))) * 0.15734209f) * saturate(min(_3853, _3912))) * _4025;
      // RenoDX: >>> [Patch: PurkinjeDirectLight] [Version: 2.06.00]
      // Description: Gives moonlight that reaches a ray traced bounce hit the same scotopic blue shift that direct moonlight gets on screen. The shift acts on the light colour before the surface colour multiplies it, and it lands on the light as it arrives: after the second working-space conversion below when that runs, directly when Direct Light Color Fix skips it. The moon predicate is this shader's own sun-versus-moon rule. Off, daytime and sunlight leave the value untouched.
      if (PURKINJE_EFFECT == 1.f) {
        float3 _rndx_purkinje_light = ApplyPurkinjeShiftBeforeConversion(
            float3(_4174, _4175, _4176), _sunDirection.y,
            (_sunDirection.y <= 0.0f) && (_sunDirection.y <= _moonDirection.y),
            DIRECT_LIGHT_MATRIX_FIX != 0.f);
        _4174 = _rndx_purkinje_light.x;
        _4175 = _rndx_purkinje_light.y;
        _4176 = _rndx_purkinje_light.z;
      }
      // RenoDX: <<< [Patch: PurkinjeDirectLight]
      // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
      // Description: The game converts this direct beam's transmittance to working space a second time here, on a value the lines above already converted; because the matrix rows sum to one that second pass only desaturates. On uses the single conversion, so low-sun light keeps the colour of the sky it arrives through, while every other factor of the term is unchanged. Off is the exact vanilla double conversion. The neighbouring conversion in the same product is applied to a separately derived vector and stays vanilla in both states.
      _4203 = (((_4192 * (((_3932 * 0.61312f) + (_3933 * 0.33951f)) + (_3934 * 0.04737f))) * ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? _4174 : (((_4174 * 0.61312f) + (_4175 * 0.33951f)) + (_4176 * 0.04737f)))) + _3441);
      _4204 = (((_4192 * (((_3932 * 0.0702f) + (_3933 * 0.91636f)) + (_3934 * 0.01345f))) * ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? _4175 : (((_4174 * 0.0702f) + (_4175 * 0.91636f)) + (_4176 * 0.01345f)))) + _3442);
      _4205 = (((_4192 * (((_3932 * 0.02062f) + (_3933 * 0.10958f)) + (_3934 * 0.8698f))) * ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? _4176 : (((_4174 * 0.02062f) + (_4175 * 0.10958f)) + (_4176 * 0.8698f)))) + _3443);
      // RenoDX: <<< [Patch: DirectLightMatrixFix]
    } else {
      _4203 = _3441;
      _4204 = _3442;
      _4205 = _3443;
    }
    _4206 = (_3445 * _2406) * _4203;
    _4207 = (_3445 * _2407) * _4204;
    _4208 = (_3445 * _2408) * _4205;
    _4212 = _4206 + _2317;
    _4213 = _4207 + _2318;
    _4214 = _4208 + _2319;
    _4225 = _2327;
    _4226 = (((max(_2317, _4206) - _4212) * _2329) + _4212);
    _4227 = (((max(_2318, _4207) - _4213) * _2329) + _4213);
    _4228 = (((max(_2319, _4208) - _4214) * _2329) + _4214);
  } else {
    _4225 = 1000.0f;
    _4226 = _2317;
    _4227 = _2318;
    _4228 = _2319;
  }
  if (!_1012) {
    __3__38__0__1__g_raytracingHitResultUAV[int2(_80, _82)] = float4(_201, _202, _203, select((_4225 <= 0.0f), 1000.0f, _4225));
  }
  if (and((_4225 > 128.0f), (dot(float3(_4226, _4227, _4228), float3(0.212671f, 0.71516f, 0.072169f)) == 0.0f))) {
    _4239 = 1;
    while(true) {
      _4241 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4239) + (int)(20)))];
      _4242 = _4241.x;
      _4243 = _4241.y;
      _4244 = _4241.z;
      _4245 = _4241.w;
      _4259 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
      _4260 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
      _4261 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
      _4269 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4239) + (int)(36)))];
      _4270 = _4269.x;
      _4271 = _4269.y;
      _4272 = _4269.z;
      // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
      // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
      float3 _rndx_surfel_jitter_4276 = RenoDXSurfelVoxelJitter(float3(((_4259 + _2333) * _4245) + _4270, ((_4260 + _2334) * _4245) + _4271, ((_4261 + _2335) * _4245) + _4272), float2(_83, _84), _181, _frameNumber.x);
      _4279 = (int)(floor(_rndx_surfel_jitter_4276.x));
      _4280 = (int)(floor(_rndx_surfel_jitter_4276.y));
      _4281 = (int)(floor(_rndx_surfel_jitter_4276.z));
      // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
      if (!and(and(and(((int)_4279 >= (int)((int)(_4242 + -63.0f))), ((int)_4279 < (int)((int)(_4242 + 63.0f)))), and(((int)_4280 >= (int)((int)(_4243 + -31.0f))), ((int)_4280 < (int)((int)(_4243 + 31.0f))))), and(((int)_4281 >= (int)((int)(_4244 + -63.0f))), ((int)_4281 < (int)((int)(_4244 + 63.0f)))))) {
        _4294 = (int)(_4239) + (int)(1);
        if ((uint)_4294 < (uint)8) {
          _4239 = _4294;
          continue;
        } else {
          _4297 = -10000;
        }
      } else {
        _4297 = _4239;
      }
      break;
      break;
    }
    if (!((uint)_4297 > (uint)3)) {
      _4301 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.x;
      _4302 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.y;
      _4303 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.z;
      _4308 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x;
      _4309 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y;
      _4310 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z;
      _4317 = 1.0f / ((float)((uint)((uint)(1) << (_4297 & 31))));
      _4321 = frac(((_4303 * _2335) + _4310) * _4317);
      // [sem: expr_sat]
      _4338 = saturate(1.0f - ((__3__36__0__1__g_skyVisibilityVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3((((_4301 * _2333) + _4308) * _4317), (((_4302 * _2334) + _4309) * _4317), (((((float)((uint)((uint)((uint)(_4297)) * (uint)(66)))) + 1.0f) + ((select((_4321 < 0.0f), 1.0f, 0.0f) + _4321) * 64.0f)) * 0.003787879f)), 0.0f)).x));
    } else {
      _4338 = 1.0f;  // [sem: expr_sat]
    }
    _4340 = _renderParams.w;
    _4341 = _4340 * _4338;
    _4342 = (_1004 == 0.0f);
    // [sem: _3__36__0__0__g_environmentColor_sampleLod]
    _4350 = __3__36__0__0__g_environmentColor.SampleLevel(__3__40__0__0__g_samplerTrilinear, float3(select(_4342, (-0.0f - _207), _1197), select(_4342, _208, _1198), select(_4342, (-0.0f - _209), _1199)), 4.0f);
    _4364 = ((_4341 * select(_4342, 0.03125f, _1001)) * _4350.x);
    _4365 = ((_4341 * select(_4342, 0.03125f, _1002)) * _4350.y);
    _4366 = ((_4341 * select(_4342, 0.03125f, _1003)) * _4350.z);
  } else {
    _4364 = _4226;
    _4365 = _4227;
    _4366 = _4228;
  }
  _4368 = _renderParams2.y;
  _4373 = saturate(1.0f - saturate(_2320));  // [sem: expr_sat]
  _4374 = _renderParams2.w;
  _4377 = (_4373 - (_4374 * _4373)) + _4374;
  // [sem: _3__36__0__0__g_environmentColor_sampleLod]
  _4381 = __3__36__0__0__g_environmentColor.SampleLevel(__3__40__0__0__g_samplerTrilinear, float3(_207, _208, _209), 4.0f);
  _4386 = _renderParams.w;
  _4387 = _4386 * _4377;
  _4388 = _4387 * _4381.x;
  _4389 = _4387 * _4381.y;
  _4390 = _4387 * _4381.z;
  _4392 = _exposure3.w;
  _4395 = dot(float3(_4388, _4389, _4390), float3(0.212671f, 0.71516f, 0.072169f));
  _4396 = min((max(0.01f, _4392) * 2048.0f), _4395);
  _4400 = max(1e-09f, _4395);
  // RenoDX: >>> [Patch: BounceLightFlashClamp] [Version: 2.05.00]
  // Description: Bounce Light Flash Clamp row: a single very bright bounce hit is limited in luminance to the cap
  // the sky term already has (max(0.01, exposure) x 2048) before the inverse-PDF weight, so one lucky ray does not
  // light a dark room for a frame. Off (Vanilla) performs no work.
  if (BOUNCE_FLASH_CLAMP == 1.f) {
    const float rndx_cap = max(0.01f, _4392) * 2048.0f;
    const float rndx_l = dot(float3(_4364, _4365, _4366), float3(0.212671f, 0.71516f, 0.072169f));
    const float rndx_k = min(1.0f, rndx_cap / max(1e-9f, rndx_l));
    _4364 *= rndx_k;
    _4365 *= rndx_k;
    _4366 *= rndx_k;
  }
  // RenoDX: <<< [Patch: BounceLightFlashClamp]
  _4410 = ((__3__36__0__0__g_raytracingDiffuseRayInversePDF.Load(int3(_80, _82, 0))).x) * 2.0f;
  _4411 = _4410 * (((_4396 * _4388) / _4400) + (_4368 * _4364));
  _4412 = _4410 * (((_4396 * _4389) / _4400) + (_4368 * _4365));
  _4413 = _4410 * (((_4396 * _4390) / _4400) + (_4368 * _4366));
  _4414 = _renderParams.y;
  if (!(_4414 == 0.0f)) {
    _4418 = saturate(dot(float3(_126, _127, _128), float3(_207, _208, _209)));  // [sem: expr_sat]
    _4423 = (_4418 * _4411);
    _4424 = (_4418 * _4412);
    _4425 = (_4418 * _4413);
  } else {
    _4423 = _4411;
    _4424 = _4412;
    _4425 = _4413;
  }
  if (and(or(((_99 & 126) == 96), (_103 == 98)), (_171 < 1000.0f))) {
    _4434 = _frameNumber.x;
    _4435 = (float)((uint)((uint)(_4434)));
    _4446 = (frac(((_4435 * 92.0f) + _83) * 0.0078125f) * 128.0f) + -64.34062f;
    _4447 = (frac(((_4435 * 71.0f) + _84) * 0.0078125f) * 128.0f) + -72.46562f;
    _4452 = frac(dot(float3((_4446 * _4446), (_4447 * _4447), (_4447 * _4446)), float3(20.390625f, 60.703125f, 2.4281209f)));
    _4459 = (float)((uint)((uint)(((int)((uint)((uint)(_4434)) * (uint)(91))) & 15)));
    _4470 = (int)min((uint)(15), (uint)(((int)((uint)(frac(frac(dot(float2(((_4459 * 32.665f) + _83), ((_4459 * 11.815f) + _84)), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 16.0f)))));
    _4483 = 0.27749997f / ((((float)((uint)((uint)(reversebits(_4470) ^ ((int)((uint)(_4452 * 2.8747837e+08f))))))) * 3.958121e-10f) + 0.14999998f);
    _4484 = frac((((float)((uint)((uint)(_4470)))) * 0.0625f) + (((float)((uint)((uint)(((int)((uint)(_4452 * 5.1540816e+07f))) & 65535)))) * 1.5258789e-05f)) * 6.2831855f;
    _4487 = saturate((_4483 * _4483) * -0.58823526f);  // [sem: expr_sat]
    _4490 = sqrt(1.0f - (_4487 * _4487));
    _4493 = cos(_4484) * _4490;
    _4494 = sin(_4484) * _4490;
    _4496 = -0.0f - _127;
    _4499 = select((_128 <= -0.0f), 1.0f, -1.0f);
    _4501 = 1.0f / (_4499 - _128);
    _4502 = -0.0f - _4501;
    _4504 = (_126 * _4502) * _127;
    _4505 = _4499 * _126;
    _4514 = mad(_4487, (-0.0f - _126), mad(_4494, _4504, ((((_4505 * _126) * _4502) + 1.0f) * _4493)));
    _4518 = mad(_4487, _4496, mad(_4494, (((_127 * _4496) * _4501) + _4499), ((_4493 * _4499) * _4504)));
    _4521 = mad(_4487, (-0.0f - _128), mad(_4494, _127, (_4505 * _4493)));
    _4523 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x;
    _4526 = ((frac(frac(dot(float2(_83, _84), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 0.1f) + 0.01f) * _4523;
    _4528 = 0;
    while(true) {
      _4530 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4528) + (int)(20)))];
      _4531 = _4530.x;
      _4532 = _4530.y;
      _4533 = _4530.z;
      _4534 = _4530.w;
      _4548 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
      _4549 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
      _4550 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
      _4558 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4528) + (int)(36)))];
      _4559 = _4558.x;
      _4560 = _4558.y;
      _4561 = _4558.z;
      // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
      // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
      float3 _rndx_surfel_jitter_4565 = RenoDXSurfelVoxelJitter(float3(((_4548 + _166) * _4534) + _4559, ((_4549 + _167) * _4534) + _4560, ((_4550 + _168) * _4534) + _4561), float2(_83, _84), _181, _frameNumber.x);
      _4568 = (int)(floor(_rndx_surfel_jitter_4565.x));
      _4569 = (int)(floor(_rndx_surfel_jitter_4565.y));
      _4570 = (int)(floor(_rndx_surfel_jitter_4565.z));
      // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
      if (!and(and(and(((int)_4568 >= (int)((int)(_4531 + -63.0f))), ((int)_4568 < (int)((int)(_4531 + 63.0f)))), and(((int)_4569 >= (int)((int)(_4532 + -31.0f))), ((int)_4569 < (int)((int)(_4532 + 31.0f))))), and(((int)_4570 >= (int)((int)(_4533 + -63.0f))), ((int)_4570 < (int)((int)(_4533 + 63.0f)))))) {
        _4583 = (int)(_4528) + (int)(1);
        if ((uint)_4583 < (uint)8) {
          _4528 = _4583;
          continue;
        } else {
          _4586 = -10000;
        }
      } else {
        _4586 = _4528;
      }
      break;
      break;
    }
    if (!or((_4586 == -10000), ((int)_4586 > (int)4))) {
      _4598 = max(0.05f, (_4523 * 0.05f));
      _4600 = 0;
      _4601 = 1.0f;
      _4602 = 0.0f;
      _4603 = 0.0f;
      _4604 = 0.0f;
      _4605 = 0.05f;
      _4606 = ((_4526 * _4521) + _168);
      _4607 = ((_4526 * _4518) + _167);
      _4608 = ((_4526 * _4514) + _166);
      [loop]
      do {
        _4610 = 0;
        int __loop_exit_4609 = -1;
        while(true) {
          _4612 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4610) + (int)(20)))];
          _4613 = _4612.x;
          _4614 = _4612.y;
          _4615 = _4612.z;
          _4616 = _4612.w;
          _4621 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
          _4622 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
          _4623 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
          _4631 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4610) + (int)(36)))];
          _4632 = _4631.x;
          _4633 = _4631.y;
          _4634 = _4631.z;
          _4635 = ((_4621 + _4608) * _4616) + _4632;
          _4636 = ((_4622 + _4607) * _4616) + _4633;
          _4637 = ((_4623 + _4606) * _4616) + _4634;
          bool __defer_4609_4652 = false;
          if (!(and((_4637 >= (_4615 + -63.0f)), and((_4635 >= (_4613 + -63.0f)), (_4636 >= (_4614 + -31.0f))))) || ((and((_4637 >= (_4615 + -63.0f)), and((_4635 >= (_4613 + -63.0f)), (_4636 >= (_4614 + -31.0f))))) && (!(and((_4637 < (_4615 + 63.0f)), and((_4635 < (_4613 + 63.0f)), (_4636 < (_4614 + 31.0f)))))))) {
            __defer_4609_4652 = true;
          } else {
            __loop_exit_4609 = 0;
            break;
          }
          if (__defer_4609_4652) {
            _4653 = (int)(_4610) + (int)(1);
            if ((int)_4653 < (int)8) {
              _4610 = _4653;
              continue;
            } else {
              _5029 = _4604;
              _5030 = _4603;
              _5031 = _4602;
              _5032 = 0.0f;
            }
          }
          break;
        }
        if (__loop_exit_4609 == 0) {
          if ((uint)_4610 > (uint)3) {
            _5024 = _4604;
            _5025 = _4603;
            _5026 = _4602;
            _5027 = 0.0f;
            _5029 = _5024;
            _5030 = _5025;
            _5031 = _5026;
            _5032 = _5027;
          } else {
            _4659 = 0;
            int __loop_exit_4658 = -1;
            while(true) {
              _4661 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4659) + (int)(20)))];
              _4662 = _4661.x;
              _4663 = _4661.y;
              _4664 = _4661.z;
              _4665 = _4661.w;
              _4679 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
              _4680 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
              _4681 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
              _4689 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4659) + (int)(36)))];
              _4690 = _4689.x;
              _4691 = _4689.y;
              _4692 = _4689.z;
              // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 2.05.00]
              // Description: With Snow / Fog Lighting Fixes enabled, offset the lighting sample perpendicular to the ray direction
              // before rounding to a grid cell. This preserves its depth along the lookup direction.
              float3 _rndx_surfel_jitter_4696 = RenoDXSurfelVoxelJitterInPlane(float3(((_4679 + _4608) * _4665) + _4690, ((_4680 + _4607) * _4665) + _4691, ((_4681 + _4606) * _4665) + _4692), float2(_83, _84), _181, _frameNumber.x, float3(_4514, _4518, _4521));
              _4699 = (int)(floor(_rndx_surfel_jitter_4696.x));
              _4700 = (int)(floor(_rndx_surfel_jitter_4696.y));
              _4701 = (int)(floor(_rndx_surfel_jitter_4696.z));
              // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
              if (and(and(and(((int)_4699 >= (int)((int)(_4662 + -63.0f))), ((int)_4699 < (int)((int)(_4662 + 63.0f)))), and(((int)_4700 >= (int)((int)(_4663 + -31.0f))), ((int)_4700 < (int)((int)(_4663 + 31.0f))))), and(((int)_4701 >= (int)((int)(_4664 + -63.0f))), ((int)_4701 < (int)((int)(_4664 + 63.0f)))))) {
                __loop_exit_4658 = 0;
                break;
              } else {
                _4714 = (int)(_4659) + (int)(1);
                if ((uint)_4714 < (uint)8) {
                  _4659 = _4714;
                  continue;
                } else {
                  _4722 = -10000;
                  _4723 = -10000;
                  _4724 = -10000;
                  _4725 = -10000;
                }
              }
              __loop_exit_4658 = 1;
              break;
              break;
            }
            if (__loop_exit_4658 == 0) {
              _4722 = (_4699 & 127);
              _4723 = (_4700 & 63);
              _4724 = (_4701 & 127);
              _4725 = _4659;
            }
            if (and(((uint)_4725 < (uint)6), ((int)_4725 < (int)6))) {
              _4736 = (((uint)(__3__36__0__0__g_surfelIndicesVoxelsTextures.Load(int4(_4722, _4723, ((int)((uint)((uint)((int)((int)((uint)((uint)(_4725)) * (uint)(130))) | (int)(1))) + (uint)((uint)(_4724)))), 0)))).x) & 4194303;
              if (and((_4736 != 0), ((uint)((int)(_4736) + (int)(4)) < (uint)3145729))) {
                _4745 = (float)((int)((int)((uint)(1) << (_4725 & 31))));
                if (!((uint)_4725 > (uint)7)) {
                  _4748 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x;
                  _4749 = _4748 * _4745;
                  _4751 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_4725)) + (uint)(20)))];
                  _4752 = _4751.x;
                  _4753 = _4751.y;
                  _4754 = _4751.z;
                  _4780 = (((_4752 + -63.5f) + ((float)((int)(((int)((uint)((uint)((int)(_4722) + (int)(64))) - (uint)((uint)((int)(_4752))))) & 127)))) * _4749);
                  _4781 = (((_4753 + -31.5f) + ((float)((int)(((int)((uint)((uint)((int)(_4723) + (int)(32))) - (uint)((uint)((int)(_4753))))) & 63)))) * _4749);
                  _4782 = (((_4754 + -63.5f) + ((float)((int)(((int)((uint)((uint)((int)(_4724) + (int)(64))) - (uint)((uint)((int)(_4754))))) & 127)))) * _4749);
                } else {
                  _4780 = 0.0f;
                  _4781 = 0.0f;
                  _4782 = 0.0f;
                }
                _4784 = _viewPos.x;
                _4785 = _viewPos.y;
                _4786 = _viewPos.z;
                _4788 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x;
                _4789 = _4788 * _4745;
                _4791 = 0.0f;
                _4792 = 0.0f;
                _4793 = 0.0f;
                _4794 = 0.0f;
                _4795 = 0;
                while(true) {
                  _4797 = (int)((int)(_4736) + (int)(-1)) + (int)(_4795);
                  _4800 = __3__37__0__0__g_surfelDataBuffer[_4797]._baseColor;
                  _4802 = __3__37__0__0__g_surfelDataBuffer[_4797]._normal;
                  _4805 = __3__37__0__0__g_surfelDataBuffer[_4797]._radius;
                  if (!(_4800 == 0)) {
                    _4808 = __3__37__0__0__g_surfelDataBuffer[_4797]._radiance.z;
                    _4809 = __3__37__0__0__g_surfelDataBuffer[_4797]._radiance.y;
                    _4810 = __3__37__0__0__g_surfelDataBuffer[_4797]._radiance.x;
                    _4816 = (float)((uint)((uint)(_4800 & 255)));
                    _4817 = (float)((uint)((uint)(((uint)((uint)(_4800)) >> 8) & 255)));
                    _4818 = (float)((uint)((uint)(((uint)((uint)(_4800)) >> 16) & 255)));
                    _4843 = select(((_4816 * 0.003921569f) < 0.04045f), (_4816 * 0.000303527f), exp2(log2((_4816 * 0.003717127f) + 0.052132703f) * 2.4f));
                    _4844 = select(((_4817 * 0.003921569f) < 0.04045f), (_4817 * 0.000303527f), exp2(log2((_4817 * 0.003717127f) + 0.052132703f) * 2.4f));
                    _4845 = select(((_4818 * 0.003921569f) < 0.04045f), (_4818 * 0.000303527f), exp2(log2((_4818 * 0.003717127f) + 0.052132703f) * 2.4f));
                    _4857 = (((float)((uint)((uint)(_4802 & 255)))) * 0.007874016f) + -1.0f;
                    _4858 = (((float)((uint)((uint)(((uint)((uint)(_4802)) >> 8) & 255)))) * 0.007874016f) + -1.0f;
                    _4859 = (((float)((uint)((uint)(((uint)((uint)(_4802)) >> 16) & 255)))) * 0.007874016f) + -1.0f;
                    _4861 = rsqrt(dot(float3(_4857, _4858, _4859), float3(_4857, _4858, _4859)));  // [sem: invLength]
                    _4863 = ((_4802 & 16777215) == 0);
                    _4867 = (_4789 * 0.0019607844f) * ((float)((uint16_t)((int16_t)(_4805 & 255))));
                    if (!or(or(or((_4810 < 0.0h), or((_4843 > 1.1f), (_4843 < 0.0f))), or((_4809 < 0.0h), or((_4844 > 1.1f), (_4844 < 0.0f)))), or((_4808 < 0.0h), or((_4845 > 1.1f), (_4845 < 0.0f))))) {
                      _4904 = -0.0f - _4521;
                      _4907 = -0.0f - _4518;
                      _4910 = -0.0f - _4514;
                      _4938 = ((_4780 - _4608) - _4784) + (((((float)((uint)((uint)((uint)((uint)(_4800)) >> 24)))) * 0.003937008f) + -0.5f) * _4789);
                      _4941 = ((_4781 - _4607) - _4785) + (((((float)((uint)((uint)((uint)((uint)(_4802)) >> 24)))) * 0.003937008f) + -0.5f) * _4789);
                      _4944 = ((_4782 - _4606) - _4786) + (((((float)((uint16_t)((int16_t)((uint16_t)(_4805) >> 8)))) * 0.003937008f) + -0.5f) * _4789);
                      _4945 = dot(float3(_4938, _4941, _4944), float3(_4910, _4907, _4904));
                      _4949 = _4938 - (_4945 * _4910);
                      _4950 = _4941 - (_4945 * _4907);
                      _4951 = _4944 - (_4945 * _4904);
                      _4962 = select(((int)_4725 > (int)5), 1.0f, (((float)((bool)(dot(float3(_4949, _4950, _4951), float3(_4949, _4950, _4951)) < ((_4867 * _4867) * 64.0f)))) * saturate((saturate(dot(float3(_4910, _4907, _4904), float3(select(_4863, _4910, (_4861 * _4857)), select(_4863, _4907, (_4861 * _4858)), select(_4863, _4904, (_4861 * _4859))))) + -0.03125f) * 1.032258f)));
                      _4969 = _4791 - ((min(0.0f, (-0.0f - float(_4810))) * (((_4844 * 0.33951f) + (_4843 * 0.61312f)) + (_4845 * 0.04737f))) * _4962);
                      _4970 = _4792 - ((min(0.0f, (-0.0f - float(_4809))) * (((_4844 * 0.91636f) + (_4843 * 0.0702f)) + (_4845 * 0.01345f))) * _4962);
                      _4971 = _4793 - ((min(0.0f, (-0.0f - float(_4808))) * (((_4844 * 0.10958f) + (_4843 * 0.02062f)) + (_4845 * 0.8698f))) * _4962);
                      _4972 = _4962 + _4794;
                      _4973 = (int)(_4795) + (int)(1);
                      if ((uint)_4973 < (uint)4) {
                        _4791 = _4969;
                        _4792 = _4970;
                        _4793 = _4971;
                        _4794 = _4972;
                        _4795 = _4973;
                        continue;
                      } else {
                        _4976 = _4969;
                        _4977 = _4970;
                        _4978 = _4971;
                        _4979 = _4972;
                      }
                    } else {
                      _4976 = _4791;
                      _4977 = _4792;
                      _4978 = _4793;
                      _4979 = _4794;
                    }
                  } else {
                    _4976 = _4791;
                    _4977 = _4792;
                    _4978 = _4793;
                    _4979 = _4794;
                  }
                  break;
                  break;
                }
                if (_4979 > 0.0f) {
                  _4982 = 1.0f / _4979;
                  _4996 = (-0.0f - min(0.0f, (-0.0f - (_4976 * _4982))));
                  _4997 = (-0.0f - min(0.0f, (-0.0f - (_4977 * _4982))));
                  _4998 = (-0.0f - min(0.0f, (-0.0f - (_4978 * _4982))));
                } else {
                  _4996 = _4976;
                  _4997 = _4977;
                  _4998 = _4978;
                }
              } else {
                _4996 = 0.0f;
                _4997 = 0.0f;
                _4998 = 0.0f;
              }
            } else {
              _4996 = 0.0f;
              _4997 = 0.0f;
              _4998 = 0.0f;
            }
            _4999 = _4601 * 0.31830987f;
            _5003 = (_4996 * _4999) + _4604;
            _5004 = (_4997 * _4999) + _4603;
            _5005 = (_4998 * _4999) + _4602;
            _5008 = exp2(_4598 * -28.8539f) * _4601;
            if (_5008 < 0.050000012f) {
              _5024 = _5003;
              _5025 = _5004;
              _5026 = _5005;
              _5027 = _4605;
              _5029 = _5024;
              _5030 = _5025;
              _5031 = _5026;
              _5032 = _5027;
            } else {
              _5011 = _4605 + _4598;
              _5015 = _4608 + (_4598 * _4514);
              _5016 = _4607 + (_4598 * _4518);
              _5017 = _4606 + (_4598 * _4521);
              _5018 = (int)(_4600) + (int)(1);
              if (and(((uint)_5018 < (uint)32), (_5011 < 32.0f))) {
                _4600 = _5018;
                _4601 = _5008;
                _4602 = _5005;
                _4603 = _5004;
                _4604 = _5003;
                _4605 = _5011;
                _4606 = _5017;
                _4607 = _5016;
                _4608 = _5015;
                continue;
              } else {
                _5024 = _5003;
                _5025 = _5004;
                _5026 = _5005;
                _5027 = 0.0f;
                _5029 = _5024;
                _5030 = _5025;
                _5031 = _5026;
                _5032 = _5027;
              }
            }
          }
        }
        break;
      } while (true);
    } else {
      _5029 = 0.0f;
      _5030 = 0.0f;
      _5031 = 0.0f;
      _5032 = 0.0f;
    }
    if (_5032 > 0.0f) {
      _5044 = (_5032 * _4514) + _166;
      _5045 = (_5032 * _4518) + _167;
      _5046 = (_5032 * _4521) + _168;
      _5048 = _sunDirection.y;
      _5049 = (_5048 > 0.0f);
      bool __branch_chain_5040;
      if (_5049) {
        __branch_chain_5040 = true;
      } else {
        _5052 = _moonDirection.y;
        if (_5048 > _5052) {
          __branch_chain_5040 = true;
        } else {
          __branch_chain_5040 = false;
        }
      }
      if (__branch_chain_5040) {
        _5055 = _sunDirection.x;
        _5056 = _sunDirection.z;
        _5061 = _5055;
        _5062 = _5048;
        _5063 = _5056;
      } else {
        _5058 = _moonDirection.x;
        _5059 = _moonDirection.z;
        _5061 = _5058;
        _5062 = _5052;
        _5063 = _5059;
      }
      bool __defer_5060_5068 = false;
      if (_5049) {
        __defer_5060_5068 = true;
      } else {
        _5066 = _moonDirection.y;
        if (_5048 > _5066) {
          __defer_5060_5068 = true;
        } else {
          _5104 = _precomputedAmbient7.w;
          _5106 = _underwaterLightExtinction;
          if (!(_5106 == 0.0f)) {
            _5110 = _atmosphereSeaBaseline;
            _5112 = _viewPos.y;
            _5113 = _underwaterExtinctionStartDepth;
            _5116 = _underwaterExtinctionEndDepth;
            _5121 = saturate(((_5110 - _5113) - _5112) / (_5116 - _5113));  // [sem: expr_sat]
          } else {
            _5121 = 0.0f;  // [sem: expr_sat]
          }
          _5123 = _underwatertExtinctionScale.x;
          _5128 = _exposure0.x;
          _5130 = _inverseExposureBoostMax;
          _5136 = _moonDirection.x;
          _5137 = _moonDirection.z;
          _5138 = _sunDirection.x;
          _5139 = _sunDirection.z;
          _5145 = ((exp2(((-0.0f - ((_5106 * _5121) * _5123)) / min(_5130, max(1.0f, _5128))) * 1.442695f) * _5104) * (0.5f - (dot(float3(_5138, _5048, _5139), float3(_5136, _5066, _5137)) * 0.5f)));
        }
      }
      if (__defer_5060_5068) {
        _5070 = _precomputedAmbient7.y;
        _5072 = _underwaterLightExtinction;
        if (!(_5072 == 0.0f)) {
          _5076 = _atmosphereSeaBaseline;
          _5078 = _viewPos.y;
          _5079 = _underwaterExtinctionStartDepth;
          _5082 = _underwaterExtinctionEndDepth;
          _5087 = saturate(((_5076 - _5079) - _5078) / (_5082 - _5079));  // [sem: expr_sat]
        } else {
          _5087 = 0.0f;  // [sem: expr_sat]
        }
        _5089 = _underwatertExtinctionScale.x;
        _5094 = _exposure0.x;
        _5096 = _inverseExposureBoostMax;
        _5145 = (exp2(((-0.0f - ((_5072 * _5087) * _5089)) / min(_5096, max(1.0f, _5094))) * 1.442695f) * _5070);
      }
      _5147 = _earthRadius;
      _5149 = _viewPos.x;
      _5150 = _viewPos.y;
      _5151 = _viewPos.z;
      _5152 = _5149 + _5044;
      _5154 = (_5147 + _5045) + _5150;
      _5155 = _5151 + _5046;
      _5161 = sqrt(((_5152 * _5152) + (_5154 * _5154)) + (_5155 * _5155));
      _5166 = dot(float3((_5152 / _5161), (_5154 / _5161), (_5155 / _5161)), float3(_5061, _5062, _5063));
      _5168 = _atmosphereThickness;
      _5172 = min(max(((_5161 - _5147) / _5168), 16.0f), (_5168 + -16.0f));
      _5180 = max(_5172, 0.0f);
      _5187 = (-0.0f - sqrt((_5180 + (_5147 * 2.0f)) * _5180)) / (_5180 + _5147);
      if (_5166 > _5187) {
        _5210 = ((exp2(log2(saturate((_5166 - _5187) / (1.0f - _5187))) * 0.2f) * 0.4921875f) + 0.50390625f);
      } else {
        _5210 = ((exp2(log2(saturate((_5187 - _5166) / (_5187 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
      }
      // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
      _5215 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_5172 + -16.0f) / (_5168 + -32.0f))) * 0.5f) * 0.96875f) + 0.015625f), _5210), 0.0f);
      _5219 = _rayleighScatteringColor;
      _5232 = _mieAerosolDensity;
      _5233 = _mieAerosolAbsorption;
      _5237 = ((_5215.y * 2e-05f) * _5232) * (_5233 + 1.0f);
      _5239 = _ozoneRatio;
      _5255 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_5219)) >> 16) & 255)))) * 1.9607843e-07f) + (_5239 * 2.0556001e-06f)) * _5215.x) + _5237) * -1.442695f);
      _5256 = exp2(((((((float)((uint)((uint)(((uint)((uint)(_5219)) >> 8) & 255)))) * 1.9607843e-07f) + (_5239 * 4.9788005e-06f)) * _5215.x) + _5237) * -1.442695f);
      _5257 = exp2(((((_5239 * 2.1360002e-07f) + (((float)((uint)((uint)(_5219 & 255)))) * 1.9607843e-07f)) * _5215.x) + _5237) * -1.442695f);
      _5276 = sqrt((_5044 * _5044) + (_5046 * _5046));
      _5278 = _cloudAltitude;
      _5284 = (_5278 - (max(((_5276 * _5276) + -400000.0f), 0.0f) * 1e-06f)) - _5150;
      _5292 = _cloudThickness;
      _5296 = (_5292 * (0.5f - (((float)((int)((int)((int)(uint)((int)(_5062 > 0.0f))) - (int)((int)(uint)((int)(_5062 < 0.0f)))))) * 0.5f))) + _5284;
      if (_5045 < _5284) {
        _5299 = dot(float3(0.0f, 1.0f, 0.0f), float3(_5061, _5062, _5063));
        _5305 = select((abs(_5299) < 1e-08f), 1e+08f, ((_5296 - dot(float3(0.0f, 1.0f, 0.0f), float3(_5044, _5045, _5046))) / _5299));
        _5311 = ((_5305 * _5061) + _5044);
        _5312 = _5296;
        _5313 = ((_5305 * _5063) + _5046);
      } else {
        _5311 = _5044;
        _5312 = _5045;
        _5313 = _5046;
      }
      _5324 = _cloudScatteringCoefficient;
      _5325 = _distanceScale;
      _5333 = saturate(abs(_5062) * 4.0f);  // [sem: expr_sat]
      _5335 = (_5333 * _5333) * exp2(((_5325 * -1.442695f) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_5311 * 5e-05f) + 0.5f), ((_5312 - _5284) / _5292), ((_5313 * 5e-05f) + 0.5f)), 0.0f)).x)) * (_5324 / _5325));
      _5342 = ((1.0f - _5335) * saturate(((_5045 - _5292) - _5284) * 0.1f)) + _5335;
      _5343 = _5342 * (((_5256 * 0.33951f) + (_5255 * 0.61312f)) + (_5257 * 0.04737f));
      _5344 = _5342 * (((_5256 * 0.91636f) + (_5255 * 0.0702f)) + (_5257 * 0.01345f));
      _5345 = _5342 * (((_5256 * 0.10958f) + (_5255 * 0.02062f)) + (_5257 * 0.8698f));
      _5362 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].x;
      _5363 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].y;
      _5364 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].z;
      _5368 = (_5149 - _5362) + _5044;
      _5369 = (_5150 - _5363) + _5045;
      _5370 = (_5151 - _5364) + _5046;
      _5372 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].x;
      _5373 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].x;
      _5374 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].x;
      _5376 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].y;
      _5377 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].y;
      _5378 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].y;
      _5380 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].z;
      _5381 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].z;
      _5382 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].z;
      _5384 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].w;
      _5385 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].w;
      _5386 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].w;
      _5390 = mad(_5380, _5370, mad(_5376, _5369, (_5368 * _5372))) + _5384;
      _5394 = mad(_5381, _5370, mad(_5377, _5369, (_5368 * _5373))) + _5385;
      _5400 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.y;
      _5401 = 2.0f / _5400;
      _5402 = 1.0f - _5401;
      _5409 = or(or(or((!(_5390 <= _5402)), (!(_5390 >= _5401))), (!(_5394 <= _5402))), (!(_5394 >= _5401)));
      _5415 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].x;
      _5416 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].y;
      _5417 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].z;
      _5421 = (_5149 - _5415) + _5044;
      _5422 = (_5150 - _5416) + _5045;
      _5423 = (_5151 - _5417) + _5046;
      _5425 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].x;
      _5426 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].x;
      _5427 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].x;
      _5429 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].y;
      _5430 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].y;
      _5431 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].y;
      _5433 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].z;
      _5434 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].z;
      _5435 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].z;
      _5437 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].w;
      _5438 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].w;
      _5439 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].w;
      _5443 = mad(_5433, _5423, mad(_5429, _5422, (_5421 * _5425))) + _5437;
      _5447 = mad(_5434, _5423, mad(_5430, _5422, (_5421 * _5426))) + _5438;
      _5458 = or(or(or((!(_5443 <= _5402)), (!(_5443 >= _5401))), (!(_5447 <= _5402))), (!(_5447 >= _5401)));
      _5459 = select(_5458, select(_5409, -1, 1), 0);
      _5460 = select(_5458, select(_5409, 0.0f, _5390), _5443);
      _5461 = select(_5458, select(_5409, 0.0f, _5394), _5447);
      _5462 = select(_5458, select(_5409, 0.0f, (mad(_5382, _5370, mad(_5378, _5369, (_5368 * _5374))) + _5386)), (mad(_5435, _5423, mad(_5431, _5422, (_5421 * _5427))) + _5439));
      _5464 = select(and(_5458, _5409), 0.0f, 0.001f);
      [branch]
      if (!(_5459 == -1)) {
        _5467 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.x;
        _5470 = (_5460 * _5467) + -0.5f;
        _5471 = (_5461 * _5400) + -0.5f;
        _5474 = (int)(floor(_5470));
        _5475 = (int)(floor(_5471));
        _5478 = (uint)((uint)(_5474)) + (uint)(1);
        _5479 = (uint)((uint)(_5475)) + (uint)(1);
        if (!or(((uint)_5474 > (uint)((int)((uint)(_5467)))), ((uint)_5475 > (uint)((int)((uint)(_5400)))))) {
          _5494 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_5474, _5475, _5459, 0)))).x);
          _5495 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_5478, _5475, _5459, 0)))).x);
          _5496 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_5474, _5479, _5459, 0)))).x);
          _5497 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_5478, _5479, _5459, 0)))).x);
        } else {
          _5494 = 0.0f;
          _5495 = 0.0f;
          _5496 = 0.0f;
          _5497 = 0.0f;
        }
        _5498 = (int)(_5459) << 2;
        _5500 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_5498) + (int)(111)))];
        _5501 = _5500.x;
        _5502 = _5500.y;
        _5503 = _5500.z;
        _5504 = _5500.w;
        _5506 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_5498) + (int)(112)))];
        _5507 = _5506.x;
        _5508 = _5506.y;
        _5509 = _5506.z;
        _5510 = _5506.w;
        _5512 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_5498) + (int)(113)))];
        _5513 = _5512.x;
        _5514 = _5512.y;
        _5515 = _5512.z;
        _5516 = _5512.w;
        _5518 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_5498) + (int)(114)))];
        _5519 = _5518.x;
        _5520 = _5518.y;
        _5521 = _5518.z;
        _5522 = _5518.w;
        _5523 = _5501 * _5460;
        _5527 = _5502 * _5460;
        _5531 = _5503 * _5460;
        _5535 = _5504 * _5460;
        _5538 = mad(_5516, _5494, mad(_5510, _5461, _5535)) + _5522;
        _5539 = (mad(_5513, _5494, mad(_5507, _5461, _5523)) + _5519) / _5538;
        _5540 = (mad(_5514, _5494, mad(_5508, _5461, _5527)) + _5520) / _5538;
        _5541 = (mad(_5515, _5494, mad(_5509, _5461, _5531)) + _5521) / _5538;
        _5542 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.z;
        _5544 = _5460 + (_5542 * 4.0f);
        _5560 = mad(_5516, _5495, mad(_5510, _5461, (_5504 * _5544))) + _5522;
        _5564 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.w;
        _5566 = _5461 - (_5564 * 2.0f);
        _5578 = mad(_5516, _5496, mad(_5510, _5566, _5535)) + _5522;
        _5582 = ((mad(_5513, _5496, mad(_5507, _5566, _5523)) + _5519) / _5578) - _5539;
        _5583 = ((mad(_5514, _5496, mad(_5508, _5566, _5527)) + _5520) / _5578) - _5540;
        _5584 = ((mad(_5515, _5496, mad(_5509, _5566, _5531)) + _5521) / _5578) - _5541;
        _5585 = ((mad(_5513, _5495, mad(_5507, _5461, (_5501 * _5544))) + _5519) / _5560) - _5539;
        _5586 = ((mad(_5514, _5495, mad(_5508, _5461, (_5502 * _5544))) + _5520) / _5560) - _5540;
        _5587 = ((mad(_5515, _5495, mad(_5509, _5461, (_5503 * _5544))) + _5521) / _5560) - _5541;
        _5590 = (_5584 * _5586) - (_5583 * _5587);
        _5593 = (_5582 * _5587) - (_5584 * _5585);
        _5596 = (_5583 * _5585) - (_5582 * _5586);
        _5598 = rsqrt(dot(float3(_5590, _5593, _5596), float3(_5590, _5593, _5596)));  // [sem: invLength]
        _5602 = frac(_5470);
        _5607 = (saturate(dot(float3(_4514, _4518, _4521), float3((_5590 * _5598), (_5593 * _5598), (_5596 * _5598)))) * 0.002f) + _5462;
        _5620 = saturate(exp2((_5494 - _5607) * 1.442695e+06f));  // [sem: expr_sat]
        _5622 = saturate(exp2((_5496 - _5607) * 1.442695e+06f));  // [sem: expr_sat]
        _5628 = ((saturate(exp2((_5495 - _5607) * 1.442695e+06f)) - _5620) * _5602) + _5620;
        _5635 = _5494;
        _5636 = _5495;
        _5637 = _5496;
        _5638 = _5497;
        // [sem: expr_sat]
        _5639 = saturate((((_5622 - _5628) + ((saturate(exp2((_5497 - _5607) * 1.442695e+06f)) - _5622) * _5602)) * frac(_5471)) + _5628);
      } else {
        _5635 = 0.0f;
        _5636 = 0.0f;
        _5637 = 0.0f;
        _5638 = 0.0f;
        _5639 = 1.0f;  // [sem: expr_sat]
      }
      _5641 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].x;
      _5642 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].x;
      _5643 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].x;
      _5645 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].y;
      _5646 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].y;
      _5647 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].y;
      _5649 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].z;
      _5650 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].z;
      _5651 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].z;
      _5653 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].w;
      _5654 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].w;
      _5655 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].w;
      _5659 = mad(_5649, _5046, mad(_5645, _5045, (_5641 * _5044))) + _5653;
      _5663 = mad(_5650, _5046, mad(_5646, _5045, (_5642 * _5044))) + _5654;
      _5667 = mad(_5651, _5046, mad(_5647, _5045, (_5643 * _5044))) + _5655;
      _5669 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.y;
      _5670 = 4.0f / _5669;
      _5671 = 1.0f - _5670;
      if (!or(or((!(_5659 <= _5671)), (!(_5659 >= _5670))), (!(_5663 <= _5671)))) {
        _5682 = and((_5667 >= -1.0f), and((_5667 <= 1.0f), (_5663 >= _5670)));
        _5690 = ((int)(uint)(_5682));
        _5691 = select(_5682, 1, _5459);
        _5692 = select(_5682, _5659, _5460);
        _5693 = select(_5682, _5663, _5461);
        _5694 = select(_5682, _5667, _5462);
        _5695 = select(_5682, 1e-05f, _5464);
      } else {
        _5690 = 0;
        _5691 = _5459;
        _5692 = _5460;
        _5693 = _5461;
        _5694 = _5462;
        _5695 = _5464;
      }
      _5697 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].x;
      _5698 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].x;
      _5699 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].x;
      _5701 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].y;
      _5702 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].y;
      _5703 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].y;
      _5705 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].z;
      _5706 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].z;
      _5707 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].z;
      _5709 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].w;
      _5710 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].w;
      _5711 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].w;
      _5715 = mad(_5705, _5046, mad(_5701, _5045, (_5697 * _5044))) + _5709;
      _5719 = mad(_5706, _5046, mad(_5702, _5045, (_5698 * _5044))) + _5710;
      _5723 = mad(_5707, _5046, mad(_5703, _5045, (_5699 * _5044))) + _5711;
      if (!or(or((!(_5715 <= _5671)), (!(_5715 >= _5670))), (!(_5719 <= _5671)))) {
        _5734 = and((_5723 >= -1.0f), and((_5719 >= _5670), (_5723 <= 1.0f)));
        _5742 = select(_5734, 1, _5690);
        _5743 = select(_5734, 0, _5691);
        _5744 = select(_5734, _5715, _5692);
        _5745 = select(_5734, _5719, _5693);
        _5746 = select(_5734, _5723, _5694);
        _5747 = select(_5734, 1e-05f, _5695);
      } else {
        _5742 = _5690;
        _5743 = _5691;
        _5744 = _5692;
        _5745 = _5693;
        _5746 = _5694;
        _5747 = _5695;
      }
      [branch]
      if (!(_5742 == 0)) {
        _5750 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.x;
        _5757 = (int)(floor((_5744 * _5750) + -0.5f));
        _5758 = (int)(floor((_5745 * _5669) + -0.5f));
        _5761 = (uint)((uint)(_5757)) + (uint)(1);
        _5762 = (uint)((uint)(_5758)) + (uint)(1);
        if (!or(((uint)_5757 > (uint)((int)((uint)(_5750)))), ((uint)_5758 > (uint)((int)((uint)(_5669)))))) {
          _5777 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_5757, _5758, _5743, 0)))).x);
          _5778 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_5761, _5758, _5743, 0)))).x);
          _5779 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_5757, _5762, _5743, 0)))).x);
          _5780 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_5761, _5762, _5743, 0)))).x);
        } else {
          _5777 = _5635;
          _5778 = _5636;
          _5779 = _5637;
          _5780 = _5638;
        }
        bool __branch_chain_5776;
        if (_5049) {
          __branch_chain_5776 = true;
        } else {
          _5783 = _moonDirection.y;
          if (_5048 > _5783) {
            __branch_chain_5776 = true;
          } else {
            __branch_chain_5776 = false;
          }
        }
        if (__branch_chain_5776) {
          _5786 = _sunDirection.x;
          _5787 = _sunDirection.z;
          _5792 = _5786;
          _5793 = _5048;
          _5794 = _5787;
        } else {
          _5789 = _moonDirection.x;
          _5790 = _moonDirection.z;
          _5792 = _5789;
          _5793 = _5783;
          _5794 = _5790;
        }
        _5800 = (_5747 - (saturate(-0.0f - dot(float3(_5792, _5793, _5794), float3(_4514, _4518, _4521))) * 0.0001f)) + _5746;
        _5813 = min(((float)((bool)(_5777 > _5800))), min(min(((float)((bool)(_5778 > _5800))), ((float)((bool)(_5779 > _5800)))), ((float)((bool)(_5780 > _5800)))));
      } else {
        _5813 = _5639;
      }
      _5815 = __3__35__0__0__ShadowConstantBuffer_view._shadowRelativePosition.x;
      _5816 = __3__35__0__0__ShadowConstantBuffer_view._shadowRelativePosition.y;
      _5817 = __3__35__0__0__ShadowConstantBuffer_view._shadowRelativePosition.z;
      _5821 = (_5149 - _5815) + _5044;
      _5822 = (_5150 - _5816) + _5045;
      _5823 = (_5151 - _5817) + _5046;
      _5825 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].x;
      _5826 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].x;
      _5827 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].x;
      _5829 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].y;
      _5830 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].y;
      _5831 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].y;
      _5833 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].z;
      _5834 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].z;
      _5835 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].z;
      _5837 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].w;
      _5838 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].w;
      _5839 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].w;
      _5843 = mad(_5833, _5823, mad(_5829, _5822, (_5821 * _5825))) + _5837;
      _5847 = mad(_5834, _5823, mad(_5830, _5822, (_5821 * _5826))) + _5838;
      _5851 = mad(_5835, _5823, mad(_5831, _5822, (_5821 * _5827))) + _5839;
      if (saturate(_5843) == _5843) {
        if (and((_5851 >= 0.0001f), and((_5851 <= 1.0f), (saturate(_5847) == _5847)))) {
          _5866 = frac((_5843 * 1024.0f) + -0.5f);
          _5870 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_5843, _5847));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
          _5875 = _5851 + -0.005f;
          _5880 = select((_5870.w > _5875), 1.0f, 0.0f);
          _5882 = select((_5870.x > _5875), 1.0f, 0.0f);
          _5889 = ((select((_5870.z > _5875), 1.0f, 0.0f) - _5880) * _5866) + _5880;
          // [sem: expr_sat]
          _5895 = saturate((((((select((_5870.y > _5875), 1.0f, 0.0f) - _5882) * _5866) + _5882) - _5889) * frac((_5847 * 1024.0f) + -0.5f)) + _5889);
        } else {
          _5895 = 1.0f;  // [sem: expr_sat]
        }
      } else {
        _5895 = 1.0f;  // [sem: expr_sat]
      }
      _5898 = _5032 * 20.0f;
      _5899 = _5898 * _5898;
      _5908 = (((exp2(_5899 * -0.48089835f) * 3.0f) + exp2(_5899 * -1.442695f)) * 0.25f) * (saturate(min(_5813, _5895)) * _5145);
      // RenoDX: >>> [Patch: PurkinjeDirectLight] [Version: 2.06.00]
      // Description: Gives moonlight that reaches a ray traced bounce hit the same scotopic blue shift that direct moonlight gets on screen. The shift acts on the light colour before the surface colour multiplies it, and it lands on the light as it arrives: after the second working-space conversion below when that runs, directly when Direct Light Color Fix skips it. The moon predicate is this shader's own sun-versus-moon rule. Off, daytime and sunlight leave the value untouched.
      if (PURKINJE_EFFECT == 1.f) {
        float3 _rndx_purkinje_light = ApplyPurkinjeShiftBeforeConversion(
            float3(_5343, _5344, _5345), _sunDirection.y,
            (_sunDirection.y <= 0.0f) && (_sunDirection.y <= _moonDirection.y),
            DIRECT_LIGHT_MATRIX_FIX != 0.f);
        _5343 = _rndx_purkinje_light.x;
        _5344 = _rndx_purkinje_light.y;
        _5345 = _rndx_purkinje_light.z;
      }
      // RenoDX: <<< [Patch: PurkinjeDirectLight]
      // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
      // Description: The game converts this direct beam's transmittance to working space a second time here, on a value the lines above already converted; because the matrix rows sum to one that second pass only desaturates. On uses the single conversion, so low-sun light keeps the colour of the sky it arrives through, while every other factor of the term is unchanged. Off is the exact vanilla double conversion.
      _5913 = ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_5908 * _5343) : (_5908 * (((_5343 * 0.61312f) + (_5344 * 0.33951f)) + (_5345 * 0.04737f))));
      _5914 = ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_5908 * _5344) : (_5908 * (((_5343 * 0.0702f) + (_5344 * 0.91636f)) + (_5345 * 0.01345f))));
      _5915 = ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_5908 * _5345) : (_5908 * (((_5343 * 0.02062f) + (_5344 * 0.10958f)) + (_5345 * 0.8698f))));
      // RenoDX: <<< [Patch: DirectLightMatrixFix]
    } else {
      _5913 = -0.0f;
      _5914 = -0.0f;
      _5915 = -0.0f;
    }
    _5921 = saturate(1.0f - (_171 * 0.001f));  // [sem: expr_sat]
    _5929 = ((_5921 * (_5913 - min(0.0f, (-0.0f - _5029)))) + _4423);
    _5930 = ((_5921 * (_5914 - min(0.0f, (-0.0f - _5030)))) + _4424);
    _5931 = (((_5915 - min(0.0f, (-0.0f - _5031))) * _5921) + _4425);
  } else {
    _5929 = _4423;
    _5930 = _4424;
    _5931 = _4425;
  }
  _5933 = _exposure4.x;
  __3__38__0__1__g_diffuseResultUAV[int2(_80, _82)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - min(15000.0f, (_5933 * _5929)))))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - min(15000.0f, (_5933 * _5930)))))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - min(15000.0f, (_5933 * _5931)))))))), (half)(half(1.0f - _4377)));
}
