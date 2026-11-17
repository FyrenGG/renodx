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


Texture3D<float> __3__36__0__1__g_skyVisibilityVoxelsTexturesLikeUav : register(t243, space36);

Texture3D<float> __3__36__0__1__g_signedDistanceVoxelsTexturesLikeUav : register(t244, space36);

Texture3D<uint> __3__36__0__0__g_surfelIndicesVoxelsTextures : register(t235, space36);

Texture3D<uint4> __3__36__0__0__g_axisAlignedDistanceTextures : register(t236, space36);

Texture2D<float2> __3__36__0__0__g_texNetDensity : register(t43, space36);

Texture3D<float> __3__36__0__0__g_texCloudVolumeShadow : register(t212, space36);

Texture2D<float4> __3__36__0__0__g_terrainShadowDepth : register(t50, space36);

Texture2DArray<float4> __3__36__0__0__g_dynamicShadowDepthArray : register(t249, space36);

Texture2DArray<float4> __3__36__0__0__g_shadowDepthArray : register(t252, space36);

Texture2DArray<half4> __3__36__0__0__g_shadowColorArray : register(t254, space36);

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t0, space36);

TextureCube<float4> __3__36__0__0__g_environmentColor : register(t245, space36);

Texture2D<float> __3__36__0__0__g_raytracingDiffuseRayInversePDF : register(t197, space36);

Texture2D<float4> __3__36__0__0__g_raytracingBaseColor : register(t179, space36);

Texture2D<float4> __3__36__0__0__g_raytracingNormal : register(t180, space36);

StructuredBuffer<SurfelData> __3__37__0__0__g_surfelDataBuffer : register(t0, space37);

Texture2D<uint4> __3__36__0__0__g_baseColor : register(t27, space36);

Texture2D<uint2> __3__36__0__0__g_normalDepth : register(t82, space36);

Texture2D<uint2> __3__36__0__0__g_normalDepthPrev : register(t83, space36);

Texture2D<half4> __3__36__0__0__g_sceneShadowColor : register(t74, space36);

RWTexture2D<float4> __3__38__0__1__g_raytracingHitResultUAV : register(u43, space38);

RWTexture2D<half4> __3__38__0__1__g_diffuseResultUAV : register(u13, space38);

cbuffer __3__35__0__0__SceneConstantBuffer : register(b22, space35) {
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

cbuffer __3__35__0__0__ShadowConstantBuffer : register(b23, space35) {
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

cbuffer __3__35__0__0__VoxelGlobalIlluminationConstantBuffer : register(b3, space35) {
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

cbuffer __3__35__0__0__ExposureConstantBuffer : register(b36, space35) {
  float4 _exposure0 : packoffset(c000.x);
  float4 _exposure1 : packoffset(c001.x);
  float4 _exposure2 : packoffset(c002.x);
  float4 _exposure3 : packoffset(c003.x);
  float4 _exposure4 : packoffset(c004.x);
};

cbuffer __3__35__0__0__AtmosphereConstantBuffer : register(b32, space35) {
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

cbuffer __3__35__0__0__PrecomputedAmbientConstantBuffer : register(b33, space35) {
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

cbuffer __3__35__0__0__TileConstantBuffer : register(b35, space35) {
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
[WaveSize(32)]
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
  float _173;
  bool _190;
  int _243;
  int _301;
  int _322;
  int _380;
  int _388;
  int _451;
  int _452;
  int _453;
  int _454;
  int _481;
  int _544;
  int _545;
  int _546;
  int _547;
  int _553;
  int _554;
  int _555;
  int _556;
  int _557;
  int _560;
  int _561;
  int _562;
  int _563;
  int _566;
  int _567;
  int _568;
  int _569;
  int _570;
  int _577;
  int _598;
  int _604;
  int _605;
  int _606;
  int _607;
  int _608;
  float _667;
  float _668;
  float _669;
  float _670;
  float _671;
  float _672;
  float _673;
  int _674;
  float _913;
  float _914;
  float _915;
  float _916;
  float _933;
  float _934;
  float _935;
  float _955;
  float _956;
  float _957;
  float _979;
  float _980;
  float _981;
  float _988;
  float _989;
  float _990;
  float _991;
  float _992;
  float _993;
  float _994;
  float _995;
  int _996;
  float _997;
  float _998;
  float _999;
  float _1000;
  float _1001;
  bool _1016;
  float _1184;
  float _1185;
  float _1186;
  float _1187;
  float _1198;
  float _1199;
  float _1200;
  float _1201;
  float _1202;
  float _1203;
  float _1204;
  float _1205;
  float _1206;
  int _1207;
  int _1209;
  int _1270;
  int _1271;
  float _1278;
  float _1338;
  float _1339;
  float _1340;
  float _1341;
  int _1347;
  int _1405;
  int _1442;
  float _1443;
  float _1444;
  float _1445;
  float _1446;
  float _1447;
  int _1449;
  float _1666;
  float _1667;
  float _1686;
  float _1687;
  float _1688;
  float _1689;
  float _1690;
  float _1692;
  float _1693;
  float _1694;
  float _1695;
  float _1696;
  float _1697;
  int _1714;
  int _1777;
  int _1778;
  int _1779;
  int _1780;
  int _1806;
  int _1869;
  int _1870;
  int _1871;
  int _1872;
  int _1878;
  int _1879;
  int _1880;
  int _1881;
  int _1882;
  int _1885;
  int _1886;
  int _1887;
  int _1888;
  int _1891;
  int _1892;
  int _1893;
  int _1894;
  int _1895;
  int _1902;
  int _1923;
  int _1929;
  int _1930;
  int _1931;
  int _1932;
  int _1933;
  float _1992;
  float _1993;
  float _1994;
  float _1995;
  int _1996;
  float _2227;
  float _2228;
  float _2229;
  float _2230;
  float _2247;
  float _2248;
  float _2249;
  float _2250;
  float _2278;
  float _2279;
  float _2280;
  float _2281;
  float _2282;
  bool _2296;
  float _2319;
  float _2320;
  float _2321;
  float _2322;
  float _2408;
  float _2409;
  float _2410;
  float _2554;
  float _2555;
  float _2556;
  float _2557;
  half _2558;
  half _2559;
  half _2560;
  half _2561;
  float _2699;
  float _2700;
  float _2701;
  float _2702;
  float _2703;
  float _2704;
  float _2705;
  float _2706;
  half _2707;
  half _2708;
  half _2709;
  half _2710;
  float _2761;
  float _2762;
  float _2763;
  float _2764;
  int _2765;
  int _2766;
  float _2813;
  float _2814;
  float _2815;
  float _2816;
  int _2817;
  int _2818;
  float _2848;
  float _2849;
  float _2850;
  float _2851;
  float _2970;
  float _2971;
  float _2972;
  float _2991;
  float _2992;
  float _2993;
  float _2994;
  float _3076;
  float _3111;
  float _3112;
  float _3113;
  float _3135;
  float _3167;
  float _3191;
  float _3249;
  float _3350;
  float _3351;
  float _3352;
  float _3420;
  float _3421;
  float _3422;
  float _3423;
  half _3424;
  half _3425;
  half _3426;
  float _3427;
  float _3428;
  float _3429;
  float _3430;
  float _3431;
  float _3563;
  float _3564;
  float _3565;
  float _3669;
  float _3670;
  float _3671;
  float _3672;
  float _3810;
  float _3811;
  float _3812;
  float _3813;
  float _3814;
  float _3845;
  float _3846;
  float _3847;
  float _3848;
  int _3849;
  int _3850;
  float _3881;
  float _3882;
  float _3883;
  float _3884;
  int _3885;
  int _3886;
  float _3916;
  float _3917;
  float _3918;
  float _3919;
  float _3931;
  float _3932;
  float _3933;
  float _3952;
  float _4011;
  float _4070;
  float _4101;
  float _4124;
  float _4178;
  float _4247;
  float _4248;
  float _4249;
  float _4302;
  float _4303;
  float _4304;
  float _4324;
  float _4325;
  float _4326;
  float _4327;
  int _4338;
  int _4396;
  float _4437;
  float _4463;
  float _4464;
  float _4465;
  float _4522;
  float _4523;
  float _4524;
  float _193;
  float _194;
  float _195;
  float _196;
  float _198;
  float _199;
  float _200;
  float _201;
  bool _202;
  float _203;
  float4 _209;
  float4 _215;
  float _223;
  float _224;
  float _225;
  float _227;
  float _228;
  float _229;
  float _230;
  float _231;
  float _232;
  float _233;
  int _235;
  float _236;
  float _237;
  float _238;
  float _239;
  float _240;
  float _241;
  float4 _245;
  float4 _273;
  int _283;
  int _284;
  int _285;
  int _298;
  float _308;
  float _309;
  float _310;
  float _314;
  float _318;
  float _319;
  float _320;
  float4 _324;
  float4 _352;
  int _362;
  int _363;
  int _364;
  int _377;
  float4 _390;
  float4 _418;
  int _428;
  int _429;
  int _430;
  int _443;
  int _466;
  bool _470;
  int _471;
  int _472;
  int _473;
  int _474;
  float _476;
  float4 _483;
  float4 _511;
  int _521;
  int _522;
  int _523;
  int _536;
  int _572;
  int _578;
  int _579;
  int _580;
  int _592;
  int _599;
  int _609;
  uint _614;
  int _620;
  uint _627;
  float _629;
  float4 _631;
  int _676;
  int _679;
  int _681;
  int16_t _684;
  half _687;
  half _688;
  half _689;
  float _695;
  float _696;
  float _697;
  float _722;
  float _723;
  float _724;
  float _736;
  float _737;
  float _738;
  float _740;
  bool _742;
  float _746;
  float _762;
  float _763;
  float _764;
  float _798;
  float _799;
  float _800;
  bool _818;
  float _819;
  float _820;
  float _821;
  float _824;
  float _827;
  float _830;
  float _831;
  float _835;
  float _836;
  float _837;
  float _863;
  float _867;
  float _892;
  bool _896;
  float _906;
  float _907;
  float _908;
  float _909;
  int _910;
  float _919;
  float _939;
  float _940;
  float _941;
  float _942;
  float _945;
  float _946;
  float _950;
  float _971;
  bool _1003;
  float _1027;
  float _1028;
  float _1029;
  float _1065;
  float _1066;
  float _1067;
  float _1068;
  float _1071;
  float _1072;
  uint2 _1097;
  float _1104;
  float4 _1131;
  float _1156;
  float _1157;
  float _1158;
  float _1160;
  float _1161;
  float _1162;
  float _1163;
  float _1169;
  float _1171;
  float _1179;
  float _1188;
  float _1189;
  float4 _1211;
  float4 _1239;
  int _1249;
  int _1250;
  int _1251;
  int _1264;
  float _1284;
  float _1286;
  float _1287;
  float _1300;
  float _1301;
  float _1302;
  float _1306;
  float _1307;
  float _1308;
  float _1312;
  float _1313;
  float _1314;
  float _1324;
  float _1345;
  float4 _1349;
  float4 _1377;
  int _1387;
  int _1388;
  int _1389;
  int _1402;
  float _1415;
  float _1416;
  float _1417;
  bool _1421;
  bool _1422;
  bool _1423;
  float _1424;
  float _1425;
  float _1426;
  bool _1427;
  bool _1428;
  bool _1429;
  float4 _1451;
  float4 _1470;
  float _1474;
  float _1475;
  float _1476;
  int _1492;
  float _1499;
  float _1500;
  float _1501;
  float _1502;
  float _1511;
  float _1512;
  float _1513;
  float _1514;
  float _1515;
  float _1516;
  int _1520;
  int _1521;
  int _1522;
  uint4 _1529;
  float _1546;
  float _1569;
  float _1570;
  float _1571;
  float _1602;
  float _1604;
  float _1611;
  float _1623;
  float _1629;
  float _1630;
  float _1646;
  float _1652;
  float _1672;
  float _1673;
  float _1677;
  float _1678;
  float _1679;
  int _1680;
  int _1698;
  float _1701;
  float _1705;
  float _1706;
  float _1707;
  float4 _1716;
  float4 _1744;
  int _1754;
  int _1755;
  int _1756;
  int _1769;
  int _1792;
  bool _1796;
  int _1797;
  int _1798;
  int _1799;
  int _1800;
  float _1801;
  float4 _1808;
  float4 _1836;
  int _1846;
  int _1847;
  int _1848;
  int _1861;
  int _1897;
  int _1903;
  int _1904;
  int _1905;
  int _1917;
  int _1924;
  int _1934;
  uint _1939;
  int _1945;
  uint _1952;
  float _1954;
  float4 _1956;
  int _1998;
  int _2001;
  int _2003;
  int16_t _2006;
  half _2009;
  half _2010;
  half _2011;
  float _2017;
  float _2018;
  float _2019;
  float _2044;
  float _2045;
  float _2046;
  float _2058;
  float _2059;
  float _2060;
  float _2062;
  bool _2064;
  float _2068;
  float _2084;
  float _2085;
  float _2086;
  float _2108;
  float _2111;
  float _2114;
  float _2123;
  float _2124;
  float _2125;
  float _2145;
  float _2148;
  float _2151;
  float _2152;
  float _2156;
  float _2157;
  float _2158;
  float _2184;
  float _2188;
  float _2213;
  float _2220;
  float _2221;
  float _2222;
  float _2223;
  int _2224;
  float _2233;
  float _2258;
  float _2268;
  float _2269;
  float _2270;
  float _2272;
  float _2273;
  float _2285;
  bool _2286;
  float _2300;
  float _2301;
  float _2304;
  float _2325;
  float _2329;
  float _2331;
  float _2335;
  float _2336;
  float _2337;
  float _2367;
  float _2372;
  float _2373;
  half4 _2400;
  float _2416;
  float _2418;
  float _2419;
  float _2420;
  float _2425;
  float _2426;
  float _2427;
  float _2447;
  float _2451;
  float _2458;
  float _2459;
  bool _2466;
  float _2475;
  float _2476;
  float _2477;
  float _2497;
  float _2501;
  bool _2512;
  float _2513;
  float _2514;
  float _2515;
  int _2516;
  float _2522;
  float _2523;
  int _2526;
  int _2527;
  uint _2530;
  uint _2531;
  half4 _2548;
  int _2562;
  float4 _2564;
  float4 _2570;
  float4 _2576;
  float4 _2582;
  float _2587;
  float _2591;
  float _2595;
  float _2599;
  float _2602;
  float _2603;
  float _2604;
  float _2605;
  float _2608;
  float _2624;
  float _2630;
  float _2642;
  float _2646;
  float _2647;
  float _2648;
  float _2649;
  float _2650;
  float _2651;
  float _2654;
  float _2657;
  float _2660;
  float _2662;
  float _2663;
  float _2664;
  float _2665;
  float _2666;
  float _2671;
  float _2684;
  float _2686;
  float _2692;
  float _2730;
  float _2734;
  float _2738;
  float _2741;
  float _2742;
  bool _2753;
  float _2786;
  float _2790;
  float _2794;
  bool _2805;
  int _2828;
  int _2829;
  uint _2832;
  uint _2833;
  uint _2852;
  float4 _2854;
  float4 _2860;
  float4 _2866;
  float4 _2872;
  float _2877;
  float _2881;
  float _2885;
  float _2889;
  float _2892;
  float _2893;
  float _2894;
  float _2895;
  float _2898;
  float _2914;
  float _2920;
  float _2932;
  float _2936;
  float _2937;
  float _2938;
  float _2939;
  float _2940;
  float _2941;
  float _2944;
  float _2947;
  float _2950;
  float _2952;
  float _2978;
  float _2999;
  float _3000;
  float _3001;
  float _3002;
  float _3003;
  float _3004;
  float _3024;
  float _3028;
  float _3032;
  float _3047;
  float4 _3051;
  float _3056;
  float _3061;
  float _3063;
  float _3070;
  float _3077;
  half _3078;
  half _3079;
  half _3080;
  half _3094;
  half _3095;
  half _3096;
  bool _3099;
  float _3194;
  float _3200;
  float _3205;
  float _3209;
  float _3211;
  float _3213;
  float _3219;
  float _3220;
  float _3226;
  float2 _3254;
  float _3273;
  float _3274;
  float _3276;
  float _3282;
  float _3285;
  float _3288;
  float _3294;
  float _3295;
  float _3296;
  float _3315;
  float _3323;
  float _3335;
  float _3338;
  float _3344;
  float _3365;
  float _3366;
  float _3372;
  float _3374;
  float _3381;
  float _3382;
  float _3383;
  float _3384;
  float _3403;
  bool _3405;
  float _3406;
  float _3407;
  float _3408;
  float _3409;
  half _3412;
  half _3413;
  half _3414;
  float _3439;
  float _3447;
  float _3458;
  float _3460;
  float _3461;
  float _3462;
  float _3464;
  float _3465;
  float _3466;
  float _3467;
  float _3468;
  float _3469;
  float _3470;
  float _3475;
  float _3477;
  float _3480;
  float _3481;
  float _3483;
  float _3486;
  float _3487;
  float _3495;
  float _3496;
  float _3497;
  float _3498;
  float _3510;
  float _3514;
  float _3525;
  float _3527;
  float _3529;
  float _3534;
  float _3535;
  float _3539;
  float _3540;
  float _3541;
  float _3542;
  float _3570;
  float _3571;
  float _3572;
  float _3573;
  float _3577;
  float _3578;
  float _3579;
  float _3583;
  float _3584;
  float _3585;
  float _3589;
  float _3593;
  bool _3604;
  float _3612;
  float _3613;
  float _3614;
  float _3618;
  float _3622;
  bool _3633;
  float _3635;
  float _3636;
  float _3637;
  float _3638;
  int _3639;
  float _3645;
  float _3646;
  int _3649;
  int _3650;
  uint _3653;
  uint _3654;
  int _3673;
  float4 _3675;
  float4 _3681;
  float4 _3687;
  float4 _3693;
  float _3698;
  float _3702;
  float _3706;
  float _3710;
  float _3713;
  float _3714;
  float _3715;
  float _3716;
  float _3719;
  float _3735;
  float _3741;
  float _3753;
  float _3757;
  float _3758;
  float _3759;
  float _3760;
  float _3761;
  float _3762;
  float _3765;
  float _3768;
  float _3771;
  float _3773;
  float _3777;
  float _3782;
  float _3795;
  float _3797;
  float _3803;
  float _3818;
  float _3822;
  float _3826;
  bool _3837;
  float _3854;
  float _3858;
  float _3862;
  bool _3873;
  int _3896;
  int _3897;
  uint _3900;
  uint _3901;
  float _3939;
  float _3953;
  float _3954;
  float _3955;
  float _3959;
  float _3963;
  float _3967;
  float _3982;
  float4 _3986;
  float _3991;
  float _3996;
  float _3998;
  float _4005;
  uint4 _4017;
  float _4023;
  float _4026;
  float _4030;
  float _4031;
  float _4032;
  float _4033;
  float _4125;
  float _4127;
  float _4128;
  float _4134;
  float _4139;
  float _4142;
  float _4149;
  float _4155;
  float2 _4181;
  float _4185;
  float _4195;
  float _4196;
  float _4197;
  float _4216;
  float _4222;
  float _4232;
  float _4235;
  float _4241;
  float _4263;
  float _4265;
  float _4272;
  float _4273;
  float _4274;
  float _4275;
  float _4291;
  float _4305;
  float _4306;
  float _4307;
  float _4311;
  float _4312;
  float _4313;
  float4 _4340;
  float4 _4368;
  int _4378;
  int _4379;
  int _4380;
  int _4393;
  float _4416;
  float _4420;
  float _4440;
  bool _4441;
  float4 _4449;
  float _4472;
  float _4476;
  float4 _4480;
  float _4486;
  float _4487;
  float _4488;
  float _4489;
  float _4494;
  float _4495;
  float _4499;
  float _4509;
  float _4510;
  float _4511;
  float _4512;
  float _4517;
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
  _104 = ((uint)((uint)(_97.y)) >> 24) & 127;  // [sem: _3__36__0__0__g_normalDepth_load_derived]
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
  _173 = (float)((uint)((uint)(((int)((uint)((uint)((uint)((uint)(_frameNumber.x)) >> 2)) * (uint)(71))) & 31)));
  if (!((uint)_104 > (uint)11) || !(((uint)_104 < (uint)21) || (_104 == 107))) {
    _190 = (_104 == 40);
  } else {
    _190 = true;
  }
  _193 = __3__38__0__1__g_raytracingHitResultUAV[int2(_72, _73)].x;
  _194 = __3__38__0__1__g_raytracingHitResultUAV[int2(_72, _73)].y;
  _195 = __3__38__0__1__g_raytracingHitResultUAV[int2(_72, _73)].z;
  _196 = __3__38__0__1__g_raytracingHitResultUAV[int2(_72, _73)].w;
  _198 = rsqrt(dot(float3(_193, _194, _195), float3(_193, _194, _195)));  // [sem: invLength]
  _199 = _198 * _193;
  _200 = _198 * _194;
  _201 = _198 * _195;
  _202 = (_196 < 0.0f);
  _203 = abs(_196);
  if ((_203 > 0.0f) && (_203 < 10000.0f)) {
    _209 = __3__36__0__0__g_raytracingBaseColor.Load(int3(_72, _73, 0));  // [sem: _3__36__0__0__g_raytracingBaseColor_load]
    _215 = __3__36__0__0__g_raytracingNormal.Load(int3(_72, _73, 0));  // [sem: _3__36__0__0__g_raytracingNormal_load]
    _223 = (_215.x * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_raytracingNormal_load_derived]
    _224 = (_215.y * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_raytracingNormal_load_derived]
    _225 = (_215.z * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_raytracingNormal_load_derived]
    _227 = rsqrt(dot(float3(_223, _224, _225), float3(_223, _224, _225)));  // [sem: invLength]
    _228 = _223 * _227;
    _229 = _224 * _227;
    _230 = _225 * _227;
    _231 = select(_202, 0.0f, _228);
    _232 = select(_202, 0.0f, _229);
    _233 = select(_202, 0.0f, _230);
    _235 = (int)(uint)((int)(_209.w > 0.0f));  // [sem: _3__36__0__0__g_raytracingBaseColor_load_derived]
    _236 = _199 * _203;
    _237 = _200 * _203;
    _238 = _201 * _203;
    _239 = _236 + _164;
    _240 = _237 + _165;
    _241 = _238 + _166;
    _243 = 0;
    while(true) {
      _245 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_243) + (int)(20)))];
      _273 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_243) + (int)(36)))];
      // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
      // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
      float3 _rndx_surfel_jitter_287 = RenoDXSurfelVoxelJitter(float3(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x + _239) * _245.w) + _273.x, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y + _240) * _245.w) + _273.y, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z + _241) * _245.w) + _273.z), float2(_74, _75), _173, _frameNumber.x);
      _283 = (int)(floor(_rndx_surfel_jitter_287.x));
      _284 = (int)(floor(_rndx_surfel_jitter_287.y));
      _285 = (int)(floor(_rndx_surfel_jitter_287.z));
      // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
      if (!(((((int)_283 >= (int)((int)(_245.x + -63.0f))) && ((int)_283 < (int)((int)(_245.x + 63.0f)))) && (((int)_284 >= (int)((int)(_245.y + -31.0f))) && ((int)_284 < (int)((int)(_245.y + 31.0f))))) && (((int)_285 >= (int)((int)(_245.z + -63.0f))) && ((int)_285 < (int)((int)(_245.z + 63.0f)))))) {
        _298 = (int)(_243) + (int)(1);
        if ((uint)_298 < (uint)8) {
          _243 = _298;
          continue;
        } else {
          _301 = -10000;
        }
      } else {
        _301 = _243;
      }
      _308 = -0.0f - _199;
      _309 = -0.0f - _200;
      _310 = -0.0f - _201;
      _314 = min(_203, (((float)((int)((int)((uint)(1) << (_301 & 31))))) * __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x));
      _318 = (_314 * select(_202, _308, _228)) + _239;
      _319 = (_314 * select(_202, _309, _229)) + _240;
      _320 = (_314 * select(_202, _310, _230)) + _241;
      _322 = 0;
      while(true) {
        _324 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_322) + (int)(20)))];
        _352 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_322) + (int)(36)))];
        // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
        // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
        float3 _rndx_surfel_jitter_366 = RenoDXSurfelVoxelJitter(float3(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x + _318) * _324.w) + _352.x, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y + _319) * _324.w) + _352.y, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z + _320) * _324.w) + _352.z), float2(_74, _75), _173, _frameNumber.x);
        _362 = (int)(floor(_rndx_surfel_jitter_366.x));
        _363 = (int)(floor(_rndx_surfel_jitter_366.y));
        _364 = (int)(floor(_rndx_surfel_jitter_366.z));
        // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
        if (!(((((int)_362 >= (int)((int)(_324.x + -63.0f))) && ((int)_362 < (int)((int)(_324.x + 63.0f)))) && (((int)_363 >= (int)((int)(_324.y + -31.0f))) && ((int)_363 < (int)((int)(_324.y + 31.0f))))) && (((int)_364 >= (int)((int)(_324.z + -63.0f))) && ((int)_364 < (int)((int)(_324.z + 63.0f)))))) {
          _377 = (int)(_322) + (int)(1);
          if ((uint)_377 < (uint)8) {
            _322 = _377;
            continue;
          } else {
            _380 = -10000;
          }
        } else {
          _380 = _322;
        }
        if ((_380 != -10000) && ((int)_380 < (int)4)) {
          if ((int)_380 < (int)6) {
            _388 = 0;
            while(true) {
              _390 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_388) + (int)(20)))];
              _418 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_388) + (int)(36)))];
              // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 2.05.00]
              // Description: With Snow / Fog Lighting Fixes enabled, offset the lighting sample perpendicular to the surface normal
              // before rounding to a grid cell. This preserves its depth along the lookup direction.
              float3 _rndx_surfel_jitter_432 = RenoDXSurfelVoxelJitterInPlane(float3(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x + _318) * _390.w) + _418.x, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y + _319) * _390.w) + _418.y, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z + _320) * _390.w) + _418.z), float2(_74, _75), _173, _frameNumber.x, float3(select(_202, _308, _228), select(_202, _309, _229), select(_202, _310, _230)));
              _428 = (int)(floor(_rndx_surfel_jitter_432.x));
              _429 = (int)(floor(_rndx_surfel_jitter_432.y));
              _430 = (int)(floor(_rndx_surfel_jitter_432.z));
              // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
              if (((((int)_428 >= (int)((int)(_390.x + -63.0f))) && ((int)_428 < (int)((int)(_390.x + 63.0f)))) && (((int)_429 >= (int)((int)(_390.y + -31.0f))) && ((int)_429 < (int)((int)(_390.y + 31.0f))))) && (((int)_430 >= (int)((int)(_390.z + -63.0f))) && ((int)_430 < (int)((int)(_390.z + 63.0f))))) {
                _451 = (_428 & 127);
                _452 = (_429 & 63);
                _453 = (_430 & 127);
                _454 = _388;
              } else {
                _443 = (int)(_388) + (int)(1);
                if ((uint)_443 < (uint)8) {
                  _388 = _443;
                  continue;
                } else {
                  _451 = -10000;
                  _452 = -10000;
                  _453 = -10000;
                  _454 = -10000;
                }
              }
              if (!((uint)_454 > (uint)5)) {
                _466 = (((uint)(__3__36__0__0__g_surfelIndicesVoxelsTextures.Load(int4(_451, _452, ((int)((uint)((uint)((int)((int)((uint)((uint)(_454)) * (uint)(130))) | (int)(1))) + (uint)((uint)(_453)))), 0)))).x) & 4194303;
                _470 = (_466 != 0) && ((uint)((int)(_466) + (int)(4)) < (uint)3145729);
                _471 = select(_470, _451, -10000);
                _472 = select(_470, _452, -10000);
                _473 = select(_470, _453, -10000);
                _474 = select(_470, _454, -10000);
                _476 = (__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x * 0.5f) * ((float)((int)((int)((uint)(1) << (_454 & 31)))));
                _481 = 0;
                while(true) {
                  _483 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_481) + (int)(20)))];
                  _511 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_481) + (int)(36)))];
                  // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 2.05.00]
                  // Description: With Snow / Fog Lighting Fixes enabled, offset the lighting sample perpendicular to the surface normal
                  // before rounding to a grid cell. This preserves its depth along the lookup direction.
                  float3 _rndx_surfel_jitter_525 = RenoDXSurfelVoxelJitterInPlane(float3((((_318 - _476) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x) * _483.w) + _511.x, (((_319 - _476) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y) * _483.w) + _511.y, (((_320 - _476) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z) * _483.w) + _511.z), float2(_74, _75), _173, _frameNumber.x, float3(select(_202, _308, _228), select(_202, _309, _229), select(_202, _310, _230)));
                  _521 = (int)(floor(_rndx_surfel_jitter_525.x));
                  _522 = (int)(floor(_rndx_surfel_jitter_525.y));
                  _523 = (int)(floor(_rndx_surfel_jitter_525.z));
                  // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
                  if (((((int)_521 >= (int)((int)(_483.x + -63.0f))) && ((int)_521 < (int)((int)(_483.x + 63.0f)))) && (((int)_522 >= (int)((int)(_483.y + -31.0f))) && ((int)_522 < (int)((int)(_483.y + 31.0f))))) && (((int)_523 >= (int)((int)(_483.z + -63.0f))) && ((int)_523 < (int)((int)(_483.z + 63.0f))))) {
                    _544 = (_521 & 127);
                    _545 = (_522 & 63);
                    _546 = (_523 & 127);
                    _547 = _481;
                  } else {
                    _536 = (int)(_481) + (int)(1);
                    if ((uint)_536 < (uint)8) {
                      _481 = _536;
                      continue;
                    } else {
                      _544 = -10000;
                      _545 = -10000;
                      _546 = -10000;
                      _547 = -10000;
                    }
                  }
                  if (!((uint)_547 > (uint)5)) {
                    if (_466 == 0) {
                      _553 = 0;
                      _554 = _474;
                      _555 = _473;
                      _556 = _472;
                      _557 = _471;
                      while(true) {
                        _566 = 0;
                        _567 = _554;
                        _568 = _555;
                        _569 = _556;
                        _570 = _557;
                        while(true) {
                          _577 = 0;
                          while(true) {
                            _578 = (int)(_577) + (int)(_544);
                            _579 = (int)(_566) + (int)(_545);
                            _580 = (int)(_553) + (int)(_546);
                            bool __branch_chain_576;
                            if (((uint)_579 > (uint)63) || ((uint)((int)(_578) | (int)(_580)) > (uint)127)) {
                              _598 = 0;
                              __branch_chain_576 = true;
                            } else {
                              _592 = (((uint)(__3__36__0__0__g_surfelIndicesVoxelsTextures.Load(int4(_578, _579, ((int)((uint)((uint)(_580)) + (uint)((uint)((int)((int)((uint)((uint)(_547)) * (uint)(130))) | (int)(1))))), 0)))).x) & 4194303;
                              if (!((_592 != 0) && ((uint)((int)(_592) + (int)(4)) < (uint)3145729))) {
                                _598 = _592;
                                __branch_chain_576 = true;
                              } else {
                                _604 = _578;
                                _605 = _579;
                                _606 = _580;
                                _607 = _547;
                                _608 = _592;
                                __branch_chain_576 = false;
                              }
                            }
                            if (__branch_chain_576) {
                              _599 = (int)(_577) + (int)(1);
                              if (((int)_599 < (int)2) && (_598 == 0)) {
                                _577 = _599;
                                continue;
                              } else {
                                _604 = _570;
                                _605 = _569;
                                _606 = _568;
                                _607 = _567;
                                _608 = _598;
                              }
                            }
                            _609 = (int)(_566) + (int)(1);
                            if (((int)_609 < (int)2) && (_608 == 0)) {
                              _566 = _609;
                              _567 = _607;
                              _568 = _606;
                              _569 = _605;
                              _570 = _604;
                              __loop_jump_target = 565;
                              break;
                            }
                            while(true) {
                              _572 = (int)(_553) + (int)(1);
                              if (((int)_572 < (int)2) && (_608 == 0)) {
                                _553 = _572;
                                _554 = _607;
                                _555 = _606;
                                _556 = _605;
                                _557 = _604;
                                __loop_jump_target = 552;
                                break;
                              }
                              while(true) {
                                _560 = _607;
                                _561 = _606;
                                _562 = _605;
                                _563 = _604;
                                break;
                              }
                              break;
                            }
                            if (__loop_jump_target != -1) {
                              break;
                            }
                            break;
                          }
                          if (__loop_jump_target == 565) {
                            __loop_jump_target = -1;
                            continue;
                          }
                          if (__loop_jump_target != -1) {
                            break;
                          }
                          break;
                        }
                        if (__loop_jump_target == 552) {
                          __loop_jump_target = -1;
                          continue;
                        }
                        if (__loop_jump_target != -1) {
                          break;
                        }
                        break;
                      }
                    } else {
                      _560 = _474;
                      _561 = _473;
                      _562 = _472;
                      _563 = _471;
                    }
                    if ((uint)_560 < (uint)6) {
                      _614 = (uint)((uint)(_560)) * (uint)(130);
                      _620 = (((uint)(__3__36__0__0__g_surfelIndicesVoxelsTextures.Load(int4(_563, _562, ((int)((uint)((uint)((int)(_614) | (int)(1))) + (uint)((uint)(_561)))), 0)))).x) & 4194303;
                      if ((_620 != 0) && ((uint)((int)(_620) + (int)(4)) < (uint)3145729)) {
                        _627 = (uint)(1) << (_560 & 31);
                        _629 = ((float)((int)(_627))) * __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x;
                        _631 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_560)) + (uint)(20)))];
                        _667 = 0.0f;
                        _668 = 0.0f;
                        _669 = 0.0f;
                        _670 = _231;
                        _671 = _232;
                        _672 = _233;
                        _673 = 0.0f;
                        _674 = 0;
                        while(true) {
                          _676 = (int)((int)(_620) + (int)(-1)) + (int)(_674);
                          _679 = __3__37__0__0__g_surfelDataBuffer[_676]._baseColor;
                          _681 = __3__37__0__0__g_surfelDataBuffer[_676]._normal;
                          _684 = __3__37__0__0__g_surfelDataBuffer[_676]._radius;
                          if (!(_679 == 0)) {
                            _687 = __3__37__0__0__g_surfelDataBuffer[_676]._radiance.z;
                            _688 = __3__37__0__0__g_surfelDataBuffer[_676]._radiance.y;
                            _689 = __3__37__0__0__g_surfelDataBuffer[_676]._radiance.x;
                            _695 = (float)((uint)((uint)(_679 & 255)));
                            _696 = (float)((uint)((uint)(((uint)((uint)(_679)) >> 8) & 255)));
                            _697 = (float)((uint)((uint)(((uint)((uint)(_679)) >> 16) & 255)));
                            _722 = select(((_695 * 0.003921569f) < 0.04045f), (_695 * 0.000303527f), exp2(log2((_695 * 0.003717127f) + 0.052132703f) * 2.4f));
                            _723 = select(((_696 * 0.003921569f) < 0.04045f), (_696 * 0.000303527f), exp2(log2((_696 * 0.003717127f) + 0.052132703f) * 2.4f));
                            _724 = select(((_697 * 0.003921569f) < 0.04045f), (_697 * 0.000303527f), exp2(log2((_697 * 0.003717127f) + 0.052132703f) * 2.4f));
                            _736 = (((float)((uint)((uint)(_681 & 255)))) * 0.007874016f) + -1.0f;
                            _737 = (((float)((uint)((uint)(((uint)((uint)(_681)) >> 8) & 255)))) * 0.007874016f) + -1.0f;
                            _738 = (((float)((uint)((uint)(((uint)((uint)(_681)) >> 16) & 255)))) * 0.007874016f) + -1.0f;
                            _740 = rsqrt(dot(float3(_736, _737, _738), float3(_736, _737, _738)));  // [sem: invLength]
                            _742 = ((_681 & 16777215) == 0);
                            _746 = (_629 * 0.0019607844f) * ((float)((uint16_t)((int16_t)(_684 & 255))));
                            _762 = (((((float)((uint)((uint)((uint)((uint)(_679)) >> 24)))) * 0.003937008f) + -0.5f) * _629) + ((((_631.x + -63.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_563)) + (uint)(64)) - (uint)((uint)((int)(_631.x))))) & 127)))) * _629) - _viewPos.x);
                            _763 = (((((float)((uint)((uint)((uint)((uint)(_681)) >> 24)))) * 0.003937008f) + -0.5f) * _629) + ((((_631.y + -31.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_562)) + (uint)(32)) - (uint)((uint)((int)(_631.y))))) & 63)))) * _629) - _viewPos.y);
                            _764 = (((((float)((uint16_t)((int16_t)((uint16_t)(_684) >> 8)))) * 0.003937008f) + -0.5f) * _629) + ((((_631.z + -63.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_561)) + (uint)(64)) - (uint)((uint)((int)(_631.z))))) & 127)))) * _629) - _viewPos.z);
                            if (!((((_689 < 0.0h) || ((_722 > 1.1f) || (_722 < 0.0f))) || ((_688 < 0.0h) || ((_723 > 1.1f) || (_723 < 0.0f)))) || ((_687 < 0.0h) || ((_724 > 1.1f) || (_724 < 0.0f))))) {
                              _798 = -0.0f - min(0.0f, (-0.0f - float(_689)));
                              _799 = -0.0f - min(0.0f, (-0.0f - float(_688)));
                              _800 = -0.0f - min(0.0f, (-0.0f - float(_687)));
                              _818 = (_215.w == 0.0f);  // [sem: _3__36__0__0__g_raytracingNormal_load_derived]
                              _819 = select(_818, _308, _670);
                              _820 = select(_818, _309, _671);
                              _821 = select(_818, _310, _672);
                              _824 = ((-0.0f - _164) - _236) + _762;
                              _827 = ((-0.0f - _165) - _237) + _763;
                              _830 = ((-0.0f - _166) - _238) + _764;
                              _831 = dot(float3(_824, _827, _830), float3(_819, _820, _821));
                              _835 = _824 - (_831 * _819);
                              _836 = _827 - (_831 * _820);
                              _837 = _830 - (_831 * _821);
                              _863 = 1.0f / ((float)((uint)((uint)(_627))));
                              _867 = frac(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.z * _764) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z) * _863);
                              _892 = select(((int)_560 > (int)5), 1.0f, ((saturate((saturate(dot(float3(_308, _309, _310), float3(select(_742, _308, (_740 * _736)), select(_742, _309, (_740 * _737)), select(_742, _310, (_740 * _738))))) + -0.03125f) * 1.032258f) * ((float)((bool)(dot(float3(_835, _836, _837), float3(_835, _836, _837)) < ((_746 * _746) * 64.0f))))) * ((float)((bool)(((__3__36__0__1__g_signedDistanceVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3((((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.x * _762) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x) * _863), (((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.y * _763) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y) * _863), (((((float)((uint)((uint)(_614)))) + 1.0f) + ((select((_867 < 0.0f), 1.0f, 0.0f) + _867) * 128.0f)) * 0.00096153846f)), 0.0f)).x) > ((_629 * 0.25f) * (saturate((dot(float3(_798, _799, _800), float3(0.212671f, 0.71516f, 0.072169f)) * 0.0001f) / _exposure3.w) + 1.0f)))))));
                              _896 = (!(_209.w > 0.0f)) || ((_679 & 16777215) == 16777215);
                              _906 = ((select(_896, (((_723 * 0.33951f) + (_722 * 0.61312f)) + (_724 * 0.04737f)), _209.x) * _798) * _892) + _667;
                              _907 = ((select(_896, (((_723 * 0.91636f) + (_722 * 0.0702f)) + (_724 * 0.01345f)), _209.y) * _799) * _892) + _668;
                              _908 = ((select(_896, (((_723 * 0.10958f) + (_722 * 0.02062f)) + (_724 * 0.8698f)), _209.z) * _800) * _892) + _669;
                              _909 = _892 + _673;
                              _910 = (int)(_674) + (int)(1);
                              if ((uint)_910 < (uint)4) {
                                _667 = _906;
                                _668 = _907;
                                _669 = _908;
                                _670 = _819;
                                _671 = _820;
                                _672 = _821;
                                _673 = _909;
                                _674 = _910;
                                continue;
                              } else {
                                _913 = _906;
                                _914 = _907;
                                _915 = _908;
                                _916 = _909;
                              }
                            } else {
                              _913 = _667;
                              _914 = _668;
                              _915 = _669;
                              _916 = _673;
                            }
                          } else {
                            _913 = _667;
                            _914 = _668;
                            _915 = _669;
                            _916 = _673;
                          }
                          if (_916 > 0.0f) {
                            _919 = 1.0f / _916;
                            _933 = (-0.0f - min(0.0f, (-0.0f - (_913 * _919))));
                            _934 = (-0.0f - min(0.0f, (-0.0f - (_914 * _919))));
                            _935 = (-0.0f - min(0.0f, (-0.0f - (_915 * _919))));
                          } else {
                            _933 = _913;
                            _934 = _914;
                            _935 = _915;
                          }
                          break;
                        }
                      } else {
                        _933 = 0.0f;
                        _934 = 0.0f;
                        _935 = 0.0f;
                      }
                    } else {
                      _933 = 0.0f;
                      _934 = 0.0f;
                      _935 = 0.0f;
                    }
                  } else {
                    _933 = 0.0f;
                    _934 = 0.0f;
                    _935 = 0.0f;
                  }
                  break;
                }
              } else {
                _933 = 0.0f;
                _934 = 0.0f;
                _935 = 0.0f;
              }
              _939 = max(1e-06f, (_exposure3.w * 0.001f));
              _940 = max(_939, _933);
              _941 = max(_939, _934);
              _942 = max(_939, _935);
              _945 = dot(float3(_940, _941, _942), float3(0.212671f, 0.71516f, 0.072169f));
              _946 = min((max(0.0005f, _exposure3.w) * 512.0f), _945);
              _950 = max(1e-09f, _945);
              _955 = ((_946 * _940) / _950);
              _956 = ((_946 * _941) / _950);
              _957 = ((_946 * _942) / _950);
              break;
            }
          } else {
            _955 = 0.0f;
            _956 = 0.0f;
            _957 = 0.0f;
          }
          if (saturate(_215.w) == 0.0f) {
            _971 = (exp2((saturate(saturate(_209.w)) * 20.0f) + -8.0f) + -0.00390625f) * (1.0f / (((_203 * _203) * 0.1f) + 1.0f));
            _979 = ((_971 * _209.x) + _955);
            _980 = ((_971 * _209.y) + _956);
            _981 = ((_971 * _209.z) + _957);
          } else {
            _979 = _955;
            _980 = _956;
            _981 = _957;
          }
          _988 = _231;
          _989 = _232;
          _990 = _233;
          _991 = _215.w;
          _992 = _209.x;
          _993 = _209.y;
          _994 = _209.z;
          _995 = _209.w;
          _996 = _235;
          _997 = (_renderParams2.y * _979);
          _998 = (_renderParams2.y * _980);
          _999 = (_renderParams2.y * _981);
          _1000 = 1.0f;
          _1001 = _203;
        } else {
          _988 = _231;
          _989 = _232;
          _990 = _233;
          _991 = _215.w;
          _992 = _209.x;
          _993 = _209.y;
          _994 = _209.z;
          _995 = _209.w;
          _996 = _235;
          _997 = 0.0f;
          _998 = 0.0f;
          _999 = 0.0f;
          _1000 = 1.0f;
          _1001 = _203;
        }
        break;
      }
      break;
    }
  } else {
    _988 = 0.0f;
    _989 = 0.0f;
    _990 = 0.0f;
    _991 = 0.0f;
    _992 = 0.0f;
    _993 = 0.0f;
    _994 = 0.0f;
    _995 = 0.0f;
    _996 = 0;
    _997 = 0.0f;
    _998 = 0.0f;
    _999 = 0.0f;
    _1000 = 0.0f;
    _1001 = 0.0f;
  }
  _1003 = (_1001 > 0.0f);
  if ((_169 > (_lightingParams.z * 0.875f)) && (!_1003)) {
    _1016 = (_169 < (__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x * 11585.126f));
  } else {
    _1016 = false;
  }
  _1027 = ((_1001 * _199) + _164) + _diffViewPosAccurate.x;
  _1028 = ((_1001 * _200) + _165) + _diffViewPosAccurate.y;
  _1029 = ((_1001 * _201) + _166) + _diffViewPosAccurate.z;
  _1065 = mad((_viewProjRelativePrev[3].z), _1029, mad((_viewProjRelativePrev[3].y), _1028, ((_viewProjRelativePrev[3].x) * _1027))) + (_viewProjRelativePrev[3].w);
  _1066 = (mad((_viewProjRelativePrev[0].z), _1029, mad((_viewProjRelativePrev[0].y), _1028, ((_viewProjRelativePrev[0].x) * _1027))) + (_viewProjRelativePrev[0].w)) / _1065;
  _1067 = (mad((_viewProjRelativePrev[1].z), _1029, mad((_viewProjRelativePrev[1].y), _1028, ((_viewProjRelativePrev[1].x) * _1027))) + (_viewProjRelativePrev[1].w)) / _1065;
  _1068 = (mad((_viewProjRelativePrev[2].z), _1029, mad((_viewProjRelativePrev[2].y), _1028, ((_viewProjRelativePrev[2].x) * _1027))) + (_viewProjRelativePrev[2].w)) / _1065;
  _1071 = (_1066 * 0.5f) + 0.5f;
  _1072 = 0.5f - (_1067 * 0.5f);
  if (_202) {
    if (_1003) {
      // [sem: _3__36__0__0__g_normalDepthPrev_load]
      _1097 = __3__36__0__0__g_normalDepthPrev.Load(int3(((int)(((_1066 * 0.25f) + 0.25f) * _bufferSizeAndInvSize.x)), ((int)((0.25f - (_1067 * 0.25f)) * _bufferSizeAndInvSize.y)), 0));
      _1104 = _nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_1097.y & 16777215)))) * 5.960465e-08f));
      if ((_1068 > 0.0f) && (((_1071 >= 0.0f) && (_1071 <= 1.0f)) && ((_1072 >= 0.0f) && (_1072 <= 1.0f)))) {
        if (((_1104 - dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z))) > 0.0f) && (abs(_1104 - _1065) < max(0.5f, (_1065 * 0.05f)))) {
          _1131 = __3__36__0__0__g_sceneColor.SampleLevel(__3__40__0__0__g_samplerClamp, float2(_1071, _1072), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
          if (!(!(_1131.w >= 0.0f))) {
            _1156 = min(1.0f, ((((float)((uint)((uint)(_1097.x & 1023)))) * 0.0019569471f) + -1.0f));
            _1157 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1097.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));
            _1158 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1097.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));
            _1160 = rsqrt(dot(float3(_1156, _1157, _1158), float3(_1156, _1157, _1158)));  // [sem: invLength]
            _1161 = _1160 * _1156;
            _1162 = _1160 * _1157;
            _1163 = _1160 * _1158;
            _1169 = select((dot(float3((-0.0f - _199), (-0.0f - _200), (-0.0f - _201)), float3(_1161, _1162, _1163)) > 0.2f), 1.0f, 0.0f);
            _1171 = saturate(_169 * 0.01f);  // [sem: expr_sat]
            _1179 = (float)((bool)(abs(_nearFarProj.x - _1104) < (_1104 * 0.5f)));
            _1184 = _1161;
            _1185 = _1162;
            _1186 = _1163;
            _1187 = 0.8f;
            _1188 = _renderParams2.x * _renderParams2.x;
            _1189 = ((_1169 - (_1169 * _1171)) + _1171) * _1188;
            _1198 = ((_1001 * 0.9999f) * _renderParams2.x);
            _1199 = _1184;
            _1200 = _1185;
            _1201 = _1186;
            _1202 = _1187;
            _1203 = ((_1189 * min(10000.0f, _1131.x)) * _1179);
            _1204 = ((_1189 * min(10000.0f, _1131.y)) * _1179);
            _1205 = ((_1189 * min(10000.0f, _1131.z)) * _1179);
            _1206 = _1188;
            _1207 = 1;
          } else {
            _1198 = _1001;
            _1199 = _988;
            _1200 = _989;
            _1201 = _990;
            _1202 = _991;
            _1203 = 0.0f;
            _1204 = 0.0f;
            _1205 = 0.0f;
            _1206 = 0.0f;
            _1207 = 0;
          }
        } else {
          _1198 = _1001;
          _1199 = _988;
          _1200 = _989;
          _1201 = _990;
          _1202 = _991;
          _1203 = 0.0f;
          _1204 = 0.0f;
          _1205 = 0.0f;
          _1206 = 0.0f;
          _1207 = 0;
        }
      } else {
        _1198 = _1001;
        _1199 = _988;
        _1200 = _989;
        _1201 = _990;
        _1202 = _991;
        _1203 = 0.0f;
        _1204 = 0.0f;
        _1205 = 0.0f;
        _1206 = 0.0f;
        _1207 = 0;
      }
    } else {
      _1198 = _1001;
      _1199 = _988;
      _1200 = _989;
      _1201 = _990;
      _1202 = _991;
      _1203 = 0.0f;
      _1204 = 0.0f;
      _1205 = 0.0f;
      _1206 = 0.0f;
      _1207 = 0;
    }
  } else {
    if (_1003 && ((_1068 > 0.0f) && (((_1071 >= 0.0f) && (_1071 <= 1.0f)) && ((_1072 >= 0.0f) && (_1072 <= 1.0f))))) {
      // [sem: _3__36__0__0__g_normalDepthPrev_load]
      _1097 = __3__36__0__0__g_normalDepthPrev.Load(int3(((int)(((_1066 * 0.25f) + 0.25f) * _bufferSizeAndInvSize.x)), ((int)((0.25f - (_1067 * 0.25f)) * _bufferSizeAndInvSize.y)), 0));
      _1104 = _nearFarProj.x / max(1e-07f, (((float)((uint)((uint)(_1097.y & 16777215)))) * 5.960465e-08f));
      if ((_1068 > 0.0f) && (((_1071 >= 0.0f) && (_1071 <= 1.0f)) && ((_1072 >= 0.0f) && (_1072 <= 1.0f)))) {
        if (((_1104 - dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_diffViewPosAccurate.x, _diffViewPosAccurate.y, _diffViewPosAccurate.z))) > 0.0f) && (abs(_1104 - _1065) < max(0.5f, (_1065 * 0.05f)))) {
          _1131 = __3__36__0__0__g_sceneColor.SampleLevel(__3__40__0__0__g_samplerClamp, float2(_1071, _1072), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
          if (!(!(_1131.w >= 0.0f))) {
            _1156 = min(1.0f, ((((float)((uint)((uint)(_1097.x & 1023)))) * 0.0019569471f) + -1.0f));
            _1157 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1097.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));
            _1158 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_1097.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));
            _1160 = rsqrt(dot(float3(_1156, _1157, _1158), float3(_1156, _1157, _1158)));  // [sem: invLength]
            _1161 = _1160 * _1156;
            _1162 = _1160 * _1157;
            _1163 = _1160 * _1158;
            _1169 = select((dot(float3((-0.0f - _199), (-0.0f - _200), (-0.0f - _201)), float3(_1161, _1162, _1163)) > 0.2f), 1.0f, 0.0f);
            _1171 = saturate(_169 * 0.01f);  // [sem: expr_sat]
            _1179 = (float)((bool)(abs(_nearFarProj.x - _1104) < (_1104 * 0.5f)));
            _1184 = _988;
            _1185 = _989;
            _1186 = _990;
            _1187 = _991;
            _1188 = _renderParams2.x * _renderParams2.x;
            _1189 = ((_1169 - (_1169 * _1171)) + _1171) * _1188;
            _1198 = ((_1001 * 0.9999f) * _renderParams2.x);
            _1199 = _1184;
            _1200 = _1185;
            _1201 = _1186;
            _1202 = _1187;
            _1203 = ((_1189 * min(10000.0f, _1131.x)) * _1179);
            _1204 = ((_1189 * min(10000.0f, _1131.y)) * _1179);
            _1205 = ((_1189 * min(10000.0f, _1131.z)) * _1179);
            _1206 = _1188;
            _1207 = 1;
          } else {
            _1198 = _1001;
            _1199 = _988;
            _1200 = _989;
            _1201 = _990;
            _1202 = _991;
            _1203 = 0.0f;
            _1204 = 0.0f;
            _1205 = 0.0f;
            _1206 = 0.0f;
            _1207 = 0;
          }
        } else {
          _1198 = _1001;
          _1199 = _988;
          _1200 = _989;
          _1201 = _990;
          _1202 = _991;
          _1203 = 0.0f;
          _1204 = 0.0f;
          _1205 = 0.0f;
          _1206 = 0.0f;
          _1207 = 0;
        }
      } else {
        _1198 = _1001;
        _1199 = _988;
        _1200 = _989;
        _1201 = _990;
        _1202 = _991;
        _1203 = 0.0f;
        _1204 = 0.0f;
        _1205 = 0.0f;
        _1206 = 0.0f;
        _1207 = 0;
      }
    } else {
      _1198 = _1001;
      _1199 = _988;
      _1200 = _989;
      _1201 = _990;
      _1202 = _991;
      _1203 = 0.0f;
      _1204 = 0.0f;
      _1205 = 0.0f;
      _1206 = 0.0f;
      _1207 = 0;
    }
  }
  _1209 = 0;
  while(true) {
    _1211 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1209) + (int)(20)))];
    _1239 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1209) + (int)(36)))];
    // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
    // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
    float3 _rndx_surfel_jitter_1250 = RenoDXSurfelVoxelJitter(float3(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x + _164) * _1211.w) + _1239.x, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y + _165) * _1211.w) + _1239.y, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z + _166) * _1211.w) + _1239.z), float2(_74, _75), _173, _frameNumber.x);
    _1249 = (int)(floor(_rndx_surfel_jitter_1250.x));
    _1250 = (int)(floor(_rndx_surfel_jitter_1250.y));
    _1251 = (int)(floor(_rndx_surfel_jitter_1250.z));
    // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
    if (((((int)_1249 >= (int)((int)(_1211.x + -63.0f))) && ((int)_1249 < (int)((int)(_1211.x + 63.0f)))) && (((int)_1250 >= (int)((int)(_1211.y + -31.0f))) && ((int)_1250 < (int)((int)(_1211.y + 31.0f))))) && (((int)_1251 >= (int)((int)(_1211.z + -63.0f))) && ((int)_1251 < (int)((int)(_1211.z + 63.0f))))) {
      _1270 = (_1249 & 127);
      _1271 = _1209;
    } else {
      _1264 = (int)(_1209) + (int)(1);
      if ((uint)_1264 < (uint)8) {
        _1209 = _1264;
        continue;
      } else {
        _1270 = -10000;
        _1271 = -10000;
      }
    }
    if (!(_1270 == -10000)) {
      _1278 = ((float)((int)((int)((uint)(1) << (_1271 & 31)))));
    } else {
      _1278 = 1.0f;
    }
    _1284 = select(_190, (((frac(frac(dot(float2(((_173 * 32.665f) + _74), ((_173 * 11.815f) + _75)), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 2.0f) * _1278) * __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x), 0.0f);
    if (_1016) {
      _1286 = _lightingParams.z * 1.3434899f;
      _1287 = -0.0f - _1286;
      if (((_166 > _1287) && (_166 < _1286)) && (((_164 > _1287) && (_164 < _1286)) && ((_165 > _1287) && (_165 < _1286)))) {
        _1300 = 1.0f / _199;
        _1301 = 1.0f / _200;
        _1302 = 1.0f / _201;
        _1306 = _1300 * (_1287 - _164);
        _1307 = _1301 * (_1287 - _165);
        _1308 = _1302 * (_1287 - _166);
        _1312 = _1300 * (_1286 - _164);
        _1313 = _1301 * (_1286 - _165);
        _1314 = _1302 * (_1286 - _166);
        _1324 = min(min(max(_1306, _1312), max(_1307, _1313)), max(_1308, _1314));
        if ((_1324 > 0.0f) && ((_1324 >= 0.0f) && (max(max(min(_1306, _1312), min(_1307, _1313)), min(_1308, _1314)) <= _1324))) {
          _1338 = _1324;
          _1339 = ((_1324 * _199) + _164);
          _1340 = ((_1324 * _200) + _165);
          _1341 = ((_1324 * _201) + _166);
        } else {
          _1338 = 0.0f;
          _1339 = _164;
          _1340 = _165;
          _1341 = _166;
        }
      } else {
        _1338 = 0.0f;
        _1339 = _164;
        _1340 = _165;
        _1341 = _166;
      }
      _1345 = select(((_1198 > 0.0f) && (_1206 >= 1.0f)), _1198, 256.0f);
      _1347 = 0;
      while(true) {
        _1349 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1347) + (int)(20)))];
        _1377 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1347) + (int)(36)))];
        // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
        // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
        float3 _rndx_surfel_jitter_1388 = RenoDXSurfelVoxelJitter(float3(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x + _1339) * _1349.w) + _1377.x, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y + _1340) * _1349.w) + _1377.y, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z + _1341) * _1349.w) + _1377.z), float2(_74, _75), _173, _frameNumber.x);
        _1387 = (int)(floor(_rndx_surfel_jitter_1388.x));
        _1388 = (int)(floor(_rndx_surfel_jitter_1388.y));
        _1389 = (int)(floor(_rndx_surfel_jitter_1388.z));
        // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
        if (!(((((int)_1387 >= (int)((int)(_1349.x + -63.0f))) && ((int)_1387 < (int)((int)(_1349.x + 63.0f)))) && (((int)_1388 >= (int)((int)(_1349.y + -31.0f))) && ((int)_1388 < (int)((int)(_1349.y + 31.0f))))) && (((int)_1389 >= (int)((int)(_1349.z + -63.0f))) && ((int)_1389 < (int)((int)(_1349.z + 63.0f)))))) {
          _1402 = (int)(_1347) + (int)(1);
          if ((uint)_1402 < (uint)8) {
            _1347 = _1402;
            continue;
          } else {
            _1405 = -10000;
          }
        } else {
          _1405 = _1347;
        }
        if (!((_1405 == -10000) || ((int)_1405 > (int)4))) {
          _1415 = _1339 + (_1284 * _199);
          _1416 = _1340 + (_1284 * _200);
          _1417 = _1341 + (_1284 * _201);
          _1421 = (_199 == 0.0f);
          _1422 = (_200 == 0.0f);
          _1423 = (_201 == 0.0f);
          _1424 = select(_1421, 0.0f, (1.0f / _199));
          _1425 = select(_1422, 0.0f, (1.0f / _200));
          _1426 = select(_1423, 0.0f, (1.0f / _201));
          _1427 = (_199 > 0.0f);
          _1428 = (_200 > 0.0f);
          _1429 = (_201 > 0.0f);
          if (_1345 > 0.0f) {
            _1442 = 0;
            _1443 = 0.0f;
            _1444 = 0.0f;
            _1445 = _1417;
            _1446 = _1416;
            _1447 = _1415;
            while(true) {
              _1449 = 0;
              while(true) {
                _1451 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1449) + (int)(20)))];
                _1470 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1449) + (int)(36)))];
                _1474 = ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x + _1447) * _1451.w) + _1470.x;
                _1475 = ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y + _1446) * _1451.w) + _1470.y;
                _1476 = ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z + _1445) * _1451.w) + _1470.z;
                if (!((_1476 >= (_1451.z + -63.0f)) && ((_1474 >= (_1451.x + -63.0f)) && (_1475 >= (_1451.y + -31.0f)))) || (((_1476 >= (_1451.z + -63.0f)) && ((_1474 >= (_1451.x + -63.0f)) && (_1475 >= (_1451.y + -31.0f)))) && (!((_1476 < (_1451.z + 63.0f)) && ((_1474 < (_1451.x + 63.0f)) && (_1475 < (_1451.y + 31.0f))))))) {
                  _1492 = (int)(_1449) + (int)(1);
                  if ((int)_1492 < (int)8) {
                    _1449 = _1492;
                    continue;
                  } else {
                    _1692 = _1444;
                    _1693 = _1445;
                    _1694 = _1446;
                    _1695 = _1447;
                    _1696 = _1443;
                    _1697 = -10000.0f;
                  }
                } else {
                  if (_1449 == -10000) {
                    _1686 = _1444;
                    _1687 = _1445;
                    _1688 = _1446;
                    _1689 = _1447;
                    _1690 = _1443;
                    _1692 = _1686;
                    _1693 = _1687;
                    _1694 = _1688;
                    _1695 = _1689;
                    _1696 = _1690;
                    _1697 = -10000.0f;
                  } else {
                    _1499 = (float)((int)((int)((uint)(1) << (_1449 & 31))));
                    _1500 = _1499 * __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x;
                    _1501 = 1.0f / _1499;
                    _1502 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.y * 0.0078125f;
                    _1511 = _1501 * ((_1447 * _1502) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x);
                    _1512 = _1501 * (((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.y * 0.015625f) * _1446) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y);
                    _1513 = _1501 * ((_1445 * _1502) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z);
                    _1514 = _1511 * 64.0f;
                    _1515 = _1512 * 32.0f;
                    _1516 = _1513 * 64.0f;
                    _1520 = (int)(floor(_1514));
                    _1521 = (int)(floor(_1515));
                    _1522 = (int)(floor(_1516));
                    // [sem: _3__36__0__0__g_axisAlignedDistance_load]
                    _1529 = __3__36__0__0__g_axisAlignedDistanceTextures.Load(int4((_1520 & 63), (_1521 & 31), ((int)(_1522 & 63) | (int)((int)(_1449) << 6)), 0));
                    _1546 = saturate(((float)((uint)((uint)((uint)((uint)(_1529.w)) >> 2)))) * 0.015873017f);  // [sem: expr_sat]
                    _1569 = _1514 - ((float)((int)(_1520)));
                    _1570 = _1515 - ((float)((int)(_1521)));
                    _1571 = _1516 - ((float)((int)(_1522)));
                    _1602 = max(((_1500 * 0.5f) * min(min(select(_1421, 999999.0f, ((select(_1427, 1.0f, 0.0f) - frac(_1511 * 256.0f)) * _1424)), select(_1422, 999999.0f, ((select(_1428, 1.0f, 0.0f) - frac(_1512 * 128.0f)) * _1425))), select(_1423, 999999.0f, ((select(_1429, 1.0f, 0.0f) - frac(_1513 * 256.0f)) * _1426)))), ((_1500 * 2.0f) * min(min(select(_1421, 999999.0f, (select(_1427, ((0.01f - _1569) + ((float)((uint)((uint)(((uint)((uint)(_1529.x)) >> 4) & 15))))), ((0.99f - _1569) - ((float)((uint)((uint)(_1529.x & 15)))))) * _1424)), select(_1422, 999999.0f, (select(_1428, ((0.01f - _1570) + ((float)((uint)((uint)(((uint)((uint)(_1529.y)) >> 4) & 15))))), ((0.99f - _1570) - ((float)((uint)((uint)(_1529.y & 15)))))) * _1425))), select(_1423, 999999.0f, (select(_1429, ((0.01f - _1571) + ((float)((uint)((uint)(((uint)((uint)(_1529.z)) >> 4) & 15))))), ((0.99f - _1571) - ((float)((uint)((uint)(_1529.z & 15)))))) * _1426)))));
                    _1604 = (float)((bool)(_1546 > 0.0f));
                    if (((uint)_1442 < (uint)16) || (_1444 < min(32.0f, (_1500 * 32.0f)))) {
                      _1611 = frac(_1513);
                      // [sem: _3__36__0__1__g_signedDistanceVoxels_sampleLod]
                      _1623 = __3__36__0__1__g_signedDistanceVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3(_1511, _1512, (((((float)((uint)((uint)((uint)(_1449)) * (uint)(130)))) + 1.0f) + ((select((_1611 < 0.0f), 1.0f, 0.0f) + _1611) * 128.0f)) * 0.00096153846f)), 0.0f);
                      _1629 = _1444 * 0.01f;
                      _1630 = 1.0f / _1500;
                      _1646 = (_1623.x + ((_169 * _169) * 0.0002f)) / (((max(((_1500 * 1.06066f) * saturate((_1444 * 0.5f) + 0.5f)), _1629) - _1629) * saturate(((max(1.0f, (_1630 * 0.5f)) * _1630) * min(_1444, max(0.0f, (_1345 - _1444)))) + -1.0f)) + _1629);
                      _1652 = saturate((saturate(1.0f - (_1646 * _1646)) * _1604) + _1443);  // [sem: expr_sat]
                      if (!(((int)_1449 > (int)2) || (_1623.x > _1500))) {
                        _1666 = _1652;  // [sem: expr_sat]
                        _1667 = min(_1602, _1623.x);
                      } else {
                        _1666 = _1652;  // [sem: expr_sat]
                        _1667 = _1602;
                      }
                    } else {
                      if (!((_1529.w & 1) == 0)) {
                        _1666 = saturate((_1604 * 0.5f) + _1443);  // [sem: expr_sat]
                        _1667 = _1602;
                      } else {
                        _1666 = _1443;  // [sem: expr_sat]
                        _1667 = _1602;
                      }
                    }
                    if (!(_1666 >= 0.5f)) {
                      _1672 = max(_1667, (__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x * 0.05f));
                      _1673 = _1672 + _1444;
                      _1677 = (_1672 * _199) + _1447;
                      _1678 = (_1672 * _200) + _1446;
                      _1679 = (_1672 * _201) + _1445;
                      _1680 = (int)(_1442) + (int)(1);
                      if (((uint)_1680 < (uint)192) && (_1673 < _1345)) {
                        _1442 = _1680;
                        _1443 = _1666;
                        _1444 = _1673;
                        _1445 = _1679;
                        _1446 = _1678;
                        _1447 = _1677;
                        __loop_jump_target = 1441;
                        break;
                      } else {
                        _1686 = _1673;
                        _1687 = _1679;
                        _1688 = _1678;
                        _1689 = _1677;
                        _1690 = _1666;
                        _1692 = _1686;
                        _1693 = _1687;
                        _1694 = _1688;
                        _1695 = _1689;
                        _1696 = _1690;
                        _1697 = -10000.0f;
                      }
                    } else {
                      _1692 = _1444;
                      _1693 = _1445;
                      _1694 = _1446;
                      _1695 = _1447;
                      _1696 = _1546;
                      _1697 = ((float)((int)(_1449)));
                    }
                  }
                }
                break;
              }
              if (__loop_jump_target == 1441) {
                __loop_jump_target = -1;
                continue;
              }
              if (__loop_jump_target != -1) {
                break;
              }
              break;
            }
          } else {
            _1692 = 0.0f;
            _1693 = _1417;
            _1694 = _1416;
            _1695 = _1415;
            _1696 = 0.0f;
            _1697 = -10000.0f;
          }
          _1698 = (int)(_1697);
          if ((uint)_1698 < (uint)8) {
            _1701 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x * 0.5f;
            _1705 = _1695 - (_1701 * _199);
            _1706 = _1694 - (_1701 * _200);
            _1707 = _1693 - (_1701 * _201);
            if ((int)_1698 < (int)6) {
              _1714 = 0;
              while(true) {
                _1716 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1714) + (int)(20)))];
                _1744 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1714) + (int)(36)))];
                // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 2.05.00]
                // Description: With Snow / Fog Lighting Fixes enabled, offset the lighting sample perpendicular to the ray direction
                // before rounding to a grid cell. This preserves its depth along the lookup direction.
                float3 _rndx_surfel_jitter_1755 = RenoDXSurfelVoxelJitterInPlane(float3(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x + _1705) * _1716.w) + _1744.x, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y + _1706) * _1716.w) + _1744.y, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z + _1707) * _1716.w) + _1744.z), float2(_74, _75), _173, _frameNumber.x, float3(_199, _200, _201));
                _1754 = (int)(floor(_rndx_surfel_jitter_1755.x));
                _1755 = (int)(floor(_rndx_surfel_jitter_1755.y));
                _1756 = (int)(floor(_rndx_surfel_jitter_1755.z));
                // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
                if (((((int)_1754 >= (int)((int)(_1716.x + -63.0f))) && ((int)_1754 < (int)((int)(_1716.x + 63.0f)))) && (((int)_1755 >= (int)((int)(_1716.y + -31.0f))) && ((int)_1755 < (int)((int)(_1716.y + 31.0f))))) && (((int)_1756 >= (int)((int)(_1716.z + -63.0f))) && ((int)_1756 < (int)((int)(_1716.z + 63.0f))))) {
                  _1777 = (_1754 & 127);
                  _1778 = (_1755 & 63);
                  _1779 = (_1756 & 127);
                  _1780 = _1714;
                } else {
                  _1769 = (int)(_1714) + (int)(1);
                  if ((uint)_1769 < (uint)8) {
                    _1714 = _1769;
                    continue;
                  } else {
                    _1777 = -10000;
                    _1778 = -10000;
                    _1779 = -10000;
                    _1780 = -10000;
                  }
                }
                if (!((uint)_1780 > (uint)5)) {
                  _1792 = (((uint)(__3__36__0__0__g_surfelIndicesVoxelsTextures.Load(int4(_1777, _1778, ((int)((uint)((uint)((int)((int)((uint)((uint)(_1780)) * (uint)(130))) | (int)(1))) + (uint)((uint)(_1779)))), 0)))).x) & 4194303;
                  _1796 = (_1792 != 0) && ((uint)((int)(_1792) + (int)(4)) < (uint)3145729);
                  _1797 = select(_1796, _1777, -10000);
                  _1798 = select(_1796, _1778, -10000);
                  _1799 = select(_1796, _1779, -10000);
                  _1800 = select(_1796, _1780, -10000);
                  _1801 = _1701 * ((float)((int)((int)((uint)(1) << (_1780 & 31)))));
                  _1806 = 0;
                  while(true) {
                    _1808 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1806) + (int)(20)))];
                    _1836 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_1806) + (int)(36)))];
                    // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 2.05.00]
                    // Description: With Snow / Fog Lighting Fixes enabled, offset the lighting sample perpendicular to the ray direction
                    // before rounding to a grid cell. This preserves its depth along the lookup direction.
                    float3 _rndx_surfel_jitter_1847 = RenoDXSurfelVoxelJitterInPlane(float3((((_1705 - _1801) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x) * _1808.w) + _1836.x, (((_1706 - _1801) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y) * _1808.w) + _1836.y, (((_1707 - _1801) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z) * _1808.w) + _1836.z), float2(_74, _75), _173, _frameNumber.x, float3(_199, _200, _201));
                    _1846 = (int)(floor(_rndx_surfel_jitter_1847.x));
                    _1847 = (int)(floor(_rndx_surfel_jitter_1847.y));
                    _1848 = (int)(floor(_rndx_surfel_jitter_1847.z));
                    // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
                    if (((((int)_1846 >= (int)((int)(_1808.x + -63.0f))) && ((int)_1846 < (int)((int)(_1808.x + 63.0f)))) && (((int)_1847 >= (int)((int)(_1808.y + -31.0f))) && ((int)_1847 < (int)((int)(_1808.y + 31.0f))))) && (((int)_1848 >= (int)((int)(_1808.z + -63.0f))) && ((int)_1848 < (int)((int)(_1808.z + 63.0f))))) {
                      _1869 = (_1846 & 127);
                      _1870 = (_1847 & 63);
                      _1871 = (_1848 & 127);
                      _1872 = _1806;
                    } else {
                      _1861 = (int)(_1806) + (int)(1);
                      if ((uint)_1861 < (uint)8) {
                        _1806 = _1861;
                        continue;
                      } else {
                        _1869 = -10000;
                        _1870 = -10000;
                        _1871 = -10000;
                        _1872 = -10000;
                      }
                    }
                    if (!((uint)_1872 > (uint)5)) {
                      if (_1792 == 0) {
                        _1878 = 0;
                        _1879 = _1800;
                        _1880 = _1799;
                        _1881 = _1798;
                        _1882 = _1797;
                        while(true) {
                          _1891 = 0;
                          _1892 = _1879;
                          _1893 = _1880;
                          _1894 = _1881;
                          _1895 = _1882;
                          while(true) {
                            _1902 = 0;
                            while(true) {
                              _1903 = (int)(_1902) + (int)(_1869);
                              _1904 = (int)(_1891) + (int)(_1870);
                              _1905 = (int)(_1878) + (int)(_1871);
                              bool __branch_chain_1901;
                              if (((uint)_1904 > (uint)63) || ((uint)((int)(_1903) | (int)(_1905)) > (uint)127)) {
                                _1923 = 0;
                                __branch_chain_1901 = true;
                              } else {
                                _1917 = (((uint)(__3__36__0__0__g_surfelIndicesVoxelsTextures.Load(int4(_1903, _1904, ((int)((uint)((uint)(_1905)) + (uint)((uint)((int)((int)((uint)((uint)(_1872)) * (uint)(130))) | (int)(1))))), 0)))).x) & 4194303;
                                if (!((_1917 != 0) && ((uint)((int)(_1917) + (int)(4)) < (uint)3145729))) {
                                  _1923 = _1917;
                                  __branch_chain_1901 = true;
                                } else {
                                  _1929 = _1903;
                                  _1930 = _1904;
                                  _1931 = _1905;
                                  _1932 = _1872;
                                  _1933 = _1917;
                                  __branch_chain_1901 = false;
                                }
                              }
                              if (__branch_chain_1901) {
                                _1924 = (int)(_1902) + (int)(1);
                                if (((int)_1924 < (int)2) && (_1923 == 0)) {
                                  _1902 = _1924;
                                  continue;
                                } else {
                                  _1929 = _1895;
                                  _1930 = _1894;
                                  _1931 = _1893;
                                  _1932 = _1892;
                                  _1933 = _1923;
                                }
                              }
                              _1934 = (int)(_1891) + (int)(1);
                              if (((int)_1934 < (int)2) && (_1933 == 0)) {
                                _1891 = _1934;
                                _1892 = _1932;
                                _1893 = _1931;
                                _1894 = _1930;
                                _1895 = _1929;
                                __loop_jump_target = 1890;
                                break;
                              }
                              while(true) {
                                _1897 = (int)(_1878) + (int)(1);
                                if (((int)_1897 < (int)2) && (_1933 == 0)) {
                                  _1878 = _1897;
                                  _1879 = _1932;
                                  _1880 = _1931;
                                  _1881 = _1930;
                                  _1882 = _1929;
                                  __loop_jump_target = 1877;
                                  break;
                                }
                                while(true) {
                                  _1885 = _1932;
                                  _1886 = _1931;
                                  _1887 = _1930;
                                  _1888 = _1929;
                                  break;
                                }
                                break;
                              }
                              if (__loop_jump_target != -1) {
                                break;
                              }
                              break;
                            }
                            if (__loop_jump_target == 1890) {
                              __loop_jump_target = -1;
                              continue;
                            }
                            if (__loop_jump_target != -1) {
                              break;
                            }
                            break;
                          }
                          if (__loop_jump_target == 1877) {
                            __loop_jump_target = -1;
                            continue;
                          }
                          if (__loop_jump_target != -1) {
                            break;
                          }
                          break;
                        }
                      } else {
                        _1885 = _1800;
                        _1886 = _1799;
                        _1887 = _1798;
                        _1888 = _1797;
                      }
                      if ((uint)_1885 < (uint)6) {
                        _1939 = (uint)((uint)(_1885)) * (uint)(130);
                        _1945 = (((uint)(__3__36__0__0__g_surfelIndicesVoxelsTextures.Load(int4(_1888, _1887, ((int)((uint)((uint)((int)(_1939) | (int)(1))) + (uint)((uint)(_1886)))), 0)))).x) & 4194303;
                        if ((_1945 != 0) && ((uint)((int)(_1945) + (int)(4)) < (uint)3145729)) {
                          _1952 = (uint)(1) << (_1885 & 31);
                          _1954 = ((float)((int)(_1952))) * __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x;
                          _1956 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_1885)) + (uint)(20)))];
                          _1992 = 0.0f;
                          _1993 = 0.0f;
                          _1994 = 0.0f;
                          _1995 = 0.0f;
                          _1996 = 0;
                          while(true) {
                            _1998 = (int)((int)(_1945) + (int)(-1)) + (int)(_1996);
                            _2001 = __3__37__0__0__g_surfelDataBuffer[_1998]._baseColor;
                            _2003 = __3__37__0__0__g_surfelDataBuffer[_1998]._normal;
                            _2006 = __3__37__0__0__g_surfelDataBuffer[_1998]._radius;
                            if (!(_2001 == 0)) {
                              _2009 = __3__37__0__0__g_surfelDataBuffer[_1998]._radiance.z;
                              _2010 = __3__37__0__0__g_surfelDataBuffer[_1998]._radiance.y;
                              _2011 = __3__37__0__0__g_surfelDataBuffer[_1998]._radiance.x;
                              _2017 = (float)((uint)((uint)(_2001 & 255)));
                              _2018 = (float)((uint)((uint)(((uint)((uint)(_2001)) >> 8) & 255)));
                              _2019 = (float)((uint)((uint)(((uint)((uint)(_2001)) >> 16) & 255)));
                              _2044 = select(((_2017 * 0.003921569f) < 0.04045f), (_2017 * 0.000303527f), exp2(log2((_2017 * 0.003717127f) + 0.052132703f) * 2.4f));
                              _2045 = select(((_2018 * 0.003921569f) < 0.04045f), (_2018 * 0.000303527f), exp2(log2((_2018 * 0.003717127f) + 0.052132703f) * 2.4f));
                              _2046 = select(((_2019 * 0.003921569f) < 0.04045f), (_2019 * 0.000303527f), exp2(log2((_2019 * 0.003717127f) + 0.052132703f) * 2.4f));
                              _2058 = (((float)((uint)((uint)(_2003 & 255)))) * 0.007874016f) + -1.0f;
                              _2059 = (((float)((uint)((uint)(((uint)((uint)(_2003)) >> 8) & 255)))) * 0.007874016f) + -1.0f;
                              _2060 = (((float)((uint)((uint)(((uint)((uint)(_2003)) >> 16) & 255)))) * 0.007874016f) + -1.0f;
                              _2062 = rsqrt(dot(float3(_2058, _2059, _2060), float3(_2058, _2059, _2060)));  // [sem: invLength]
                              _2064 = ((_2003 & 16777215) == 0);
                              _2068 = (_1954 * 0.0019607844f) * ((float)((uint16_t)((int16_t)(_2006 & 255))));
                              _2084 = (((((float)((uint)((uint)((uint)((uint)(_2001)) >> 24)))) * 0.003937008f) + -0.5f) * _1954) + ((((_1956.x + -63.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_1888)) + (uint)(64)) - (uint)((uint)((int)(_1956.x))))) & 127)))) * _1954) - _viewPos.x);
                              _2085 = (((((float)((uint)((uint)((uint)((uint)(_2003)) >> 24)))) * 0.003937008f) + -0.5f) * _1954) + ((((_1956.y + -31.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_1887)) + (uint)(32)) - (uint)((uint)((int)(_1956.y))))) & 63)))) * _1954) - _viewPos.y);
                              _2086 = (((((float)((uint16_t)((int16_t)((uint16_t)(_2006) >> 8)))) * 0.003937008f) + -0.5f) * _1954) + ((((_1956.z + -63.5f) + ((float)((int)(((int)((uint)((uint)((uint)(_1886)) + (uint)(64)) - (uint)((uint)((int)(_1956.z))))) & 127)))) * _1954) - _viewPos.z);
                              if (!((((_2011 < 0.0h) || ((_2044 > 1.1f) || (_2044 < 0.0f))) || ((_2010 < 0.0h) || ((_2045 > 1.1f) || (_2045 < 0.0f)))) || ((_2009 < 0.0h) || ((_2046 > 1.1f) || (_2046 < 0.0f))))) {
                                _2108 = -0.0f - _201;
                                _2111 = -0.0f - _200;
                                _2114 = -0.0f - _199;
                                _2123 = -0.0f - min(0.0f, (-0.0f - float(_2011)));
                                _2124 = -0.0f - min(0.0f, (-0.0f - float(_2010)));
                                _2125 = -0.0f - min(0.0f, (-0.0f - float(_2009)));
                                _2145 = ((-0.0f - _1339) - (_1692 * _199)) + _2084;
                                _2148 = ((-0.0f - _1340) - (_1692 * _200)) + _2085;
                                _2151 = ((-0.0f - _1341) - (_1692 * _201)) + _2086;
                                _2152 = dot(float3(_2145, _2148, _2151), float3(_2114, _2111, _2108));
                                _2156 = _2145 - (_2152 * _2114);
                                _2157 = _2148 - (_2152 * _2111);
                                _2158 = _2151 - (_2152 * _2108);
                                _2184 = 1.0f / ((float)((uint)((uint)(_1952))));
                                _2188 = frac(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.z * _2086) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z) * _2184);
                                _2213 = select(((int)_1885 > (int)5), 1.0f, ((saturate((saturate(dot(float3(_2114, _2111, _2108), float3(select(_2064, _2114, (_2062 * _2058)), select(_2064, _2111, (_2062 * _2059)), select(_2064, _2108, (_2062 * _2060))))) + -0.03125f) * 1.032258f) * ((float)((bool)(dot(float3(_2156, _2157, _2158), float3(_2156, _2157, _2158)) < ((_2068 * _2068) * 64.0f))))) * ((float)((bool)(((__3__36__0__1__g_signedDistanceVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3((((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.x * _2084) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x) * _2184), (((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.y * _2085) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y) * _2184), (((((float)((uint)((uint)(_1939)))) + 1.0f) + ((select((_2188 < 0.0f), 1.0f, 0.0f) + _2188) * 128.0f)) * 0.00096153846f)), 0.0f)).x) > ((_1954 * 0.25f) * (saturate((dot(float3(_2123, _2124, _2125), float3(0.212671f, 0.71516f, 0.072169f)) * 0.0001f) / _exposure3.w) + 1.0f)))))));
                                _2220 = (((((_2045 * 0.33951f) + (_2044 * 0.61312f)) + (_2046 * 0.04737f)) * _2123) * _2213) + _1992;
                                _2221 = (((((_2045 * 0.91636f) + (_2044 * 0.0702f)) + (_2046 * 0.01345f)) * _2124) * _2213) + _1993;
                                _2222 = (((((_2045 * 0.10958f) + (_2044 * 0.02062f)) + (_2046 * 0.8698f)) * _2125) * _2213) + _1994;
                                _2223 = _2213 + _1995;
                                _2224 = (int)(_1996) + (int)(1);
                                if ((uint)_2224 < (uint)4) {
                                  _1992 = _2220;
                                  _1993 = _2221;
                                  _1994 = _2222;
                                  _1995 = _2223;
                                  _1996 = _2224;
                                  continue;
                                } else {
                                  _2227 = _2220;
                                  _2228 = _2221;
                                  _2229 = _2222;
                                  _2230 = _2223;
                                }
                              } else {
                                _2227 = _1992;
                                _2228 = _1993;
                                _2229 = _1994;
                                _2230 = _1995;
                              }
                            } else {
                              _2227 = _1992;
                              _2228 = _1993;
                              _2229 = _1994;
                              _2230 = _1995;
                            }
                            if (_2230 > 0.0f) {
                              _2233 = 1.0f / _2230;
                              _2247 = 1.0f;
                              _2248 = (-0.0f - min(0.0f, (-0.0f - (_2227 * _2233))));
                              _2249 = (-0.0f - min(0.0f, (-0.0f - (_2228 * _2233))));
                              _2250 = (-0.0f - min(0.0f, (-0.0f - (_2229 * _2233))));
                            } else {
                              _2247 = 0.0f;
                              _2248 = _2227;
                              _2249 = _2228;
                              _2250 = _2229;
                            }
                            break;
                          }
                        } else {
                          _2247 = 0.0f;
                          _2248 = 0.0f;
                          _2249 = 0.0f;
                          _2250 = 0.0f;
                        }
                      } else {
                        _2247 = 0.0f;
                        _2248 = 0.0f;
                        _2249 = 0.0f;
                        _2250 = 0.0f;
                      }
                    } else {
                      _2247 = 1.0f;
                      _2248 = 0.0f;
                      _2249 = 0.0f;
                      _2250 = 0.0f;
                    }
                    break;
                  }
                } else {
                  _2247 = 1.0f;
                  _2248 = 0.0f;
                  _2249 = 0.0f;
                  _2250 = 0.0f;
                }
                break;
              }
            } else {
              _2247 = 1.0f;
              _2248 = 0.0f;
              _2249 = 0.0f;
              _2250 = 0.0f;
            }
            _2258 = saturate((_1692 * 0.25f) / (((float)((int)((int)((uint)(1) << (_1405 & 31))))) * __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x)) * _2247;
            _2268 = -0.0f - min(0.0f, (-0.0f - (_2248 * _2258)));
            _2269 = -0.0f - min(0.0f, (-0.0f - (_2249 * _2258)));
            _2270 = -0.0f - min(0.0f, (-0.0f - (_2250 * _2258)));
            _2272 = select(((int)_1698 > (int)-1), 1.0f, 0.0f);
            _2273 = max(1e-06f, _1692);
            if (_2273 > 0.0f) {
              _2278 = (_2273 + _1338);
              _2279 = _2268;
              _2280 = _2269;
              _2281 = _2270;
              _2282 = _2272;
            } else {
              _2278 = _2273;
              _2279 = _2268;
              _2280 = _2269;
              _2281 = _2270;
              _2282 = _2272;
            }
          } else {
            _2278 = 0.0f;
            _2279 = 0.0f;
            _2280 = 0.0f;
            _2281 = 0.0f;
            _2282 = _1696;
          }
        } else {
          _2278 = 0.0f;
          _2279 = 0.0f;
          _2280 = 0.0f;
          _2281 = 0.0f;
          _2282 = 0.0f;
        }
        break;
      }
    } else {
      _2278 = _1001;
      _2279 = _997;
      _2280 = _998;
      _2281 = _999;
      _2282 = _1000;
    }
    _2285 = saturate(5.0000005f - (_169 * 0.019531252f));  // [sem: expr_sat]
    _2286 = (_1207 != 0);
    if ((_1206 > 0.0f) && ((_1198 > 0.0f) && _2286)) {
      if (!(_1198 < _2278)) {
        _2296 = (_2278 <= 0.0f);
      } else {
        _2296 = true;
      }
    } else {
      _2296 = false;
    }
    _2300 = saturate(max(select(_2296, 1.0f, 0.0f), (1.0f - _2285)));  // [sem: expr_sat]
    _2301 = _2300 * _1206;
    _2304 = min(_2285, saturate(1.0f - _2301));
    if (!(_2282 == 0.0f)) {
      _2319 = ((_2304 * _2279) + (_2300 * _1203));
      _2320 = ((_2304 * _2280) + (_2300 * _1204));
      _2321 = ((_2304 * _2281) + (_2300 * _1205));
      _2322 = ((_2304 * _2282) + _2301);
    } else {
      _2319 = _1203;
      _2320 = _1204;
      _2321 = _1205;
      _2322 = _1206;
    }
    _2325 = 1.0f / max(1e-06f, (_2304 + _2300));
    _2329 = _2325 * ((_2304 * _2278) + (_2300 * _1198));
    _2331 = _2325 * _2300;
    _2335 = (_2329 * _199) + _164;
    _2336 = (_2329 * _200) + _165;
    _2337 = (_2329 * _201) + _166;
    [branch]
    if (!(_2329 <= 0.0f)) {
      _2367 = mad((_viewProjRelative[3].z), _2337, mad((_viewProjRelative[3].y), _2336, ((_viewProjRelative[3].x) * _2335))) + (_viewProjRelative[3].w);
      _2372 = (((mad((_viewProjRelative[0].z), _2337, mad((_viewProjRelative[0].y), _2336, ((_viewProjRelative[0].x) * _2335))) + (_viewProjRelative[0].w)) / _2367) * 0.5f) + 0.5f;
      _2373 = 0.5f - (((mad((_viewProjRelative[1].z), _2337, mad((_viewProjRelative[1].y), _2336, ((_viewProjRelative[1].x) * _2335))) + (_viewProjRelative[1].w)) / _2367) * 0.5f);
      if (((_2372 >= 0.0f) && (_2372 <= 1.0f)) && ((_2373 >= 0.0f) && (_2373 <= 1.0f))) {
        if (_2286 && (((mad((_viewProjRelative[2].z), _2337, mad((_viewProjRelative[2].y), _2336, ((_viewProjRelative[2].x) * _2335))) + (_viewProjRelative[2].w)) / _2367) > 0.0f)) {
          if (_renderParams.x == 0.0f) {
            // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod]
            half4 _2400 = __3__36__0__0__g_sceneShadowColor.SampleLevel(__3__40__0__0__g_sampler, float2(_2372, _2373), 0.0f);
            _2408 = float(_2400.x);  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
            _2409 = float(_2400.y);  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
            _2410 = float(_2400.z);  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
          } else {
            _2408 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
            _2409 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
            _2410 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
          }
        } else {
          _2408 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
          _2409 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
          _2410 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
        }
      } else {
        _2408 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
        _2409 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
        _2410 = 1.0f;  // [sem: _3__36__0__0__g_sceneShadowColor_sampleLod_derived]
      }
      _2416 = -0.0f - _viewPos.y;
      _2418 = _viewPos.x + _2335;
      _2419 = _viewPos.y + _2336;
      _2420 = _viewPos.z + _2337;
      _2425 = _2418 - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].x);
      _2426 = _2419 - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].y);
      _2427 = _2420 - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].z);
      _2447 = mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].z), _2427, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].y), _2426, ((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].x) * _2425))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].w);
      _2451 = mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].z), _2427, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].y), _2426, ((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].x) * _2425))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].w);
      _2458 = 2.0f / __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.y;
      _2459 = 1.0f - _2458;
      _2466 = (((!(_2447 <= _2459)) || (!(_2447 >= _2458))) || (!(_2451 <= _2459))) || (!(_2451 >= _2458));
      _2475 = _2418 - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].x);
      _2476 = _2419 - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].y);
      _2477 = _2420 - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].z);
      _2497 = mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].z), _2477, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].y), _2476, ((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].x) * _2475))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].w);
      _2501 = mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].z), _2477, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].y), _2476, ((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].x) * _2475))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].w);
      _2512 = (((!(_2497 <= _2459)) || (!(_2497 >= _2458))) || (!(_2501 <= _2459))) || (!(_2501 >= _2458));
      _2513 = select(_2512, select(_2466, 0.0f, _2447), _2497);
      _2514 = select(_2512, select(_2466, 0.0f, _2451), _2501);
      _2515 = select(_2512, select(_2466, 0.0f, (mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].z), _2427, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].y), _2426, ((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].x) * _2425))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].w))), (mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].z), _2477, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].y), _2476, ((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].x) * _2475))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].w)));
      _2516 = select(_2512, select(_2466, -1, 1), 0);
      [branch]
      if (!(_2516 == -1)) {
        _2522 = (_2513 * __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.x) + -0.5f;
        _2523 = (_2514 * __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.y) + -0.5f;
        _2526 = (int)(floor(_2522));
        _2527 = (int)(floor(_2523));
        _2530 = (uint)((uint)(_2526)) + (uint)(1);
        _2531 = (uint)((uint)(_2527)) + (uint)(1);
        if (!(((uint)_2526 > (uint)((int)((uint)(__3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.x)))) || ((uint)_2527 > (uint)((int)((uint)(__3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.y)))))) {
          // [sem: _3__36__0__0__g_shadowColorArray_sampleLod]
          half4 _2548 = __3__36__0__0__g_shadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_2513, _2514, ((float)((uint)((uint)(_2516))))), 0.0f);
          _2554 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_2526, _2527, _2516, 0)))).x);
          _2555 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_2530, _2527, _2516, 0)))).x);
          _2556 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_2526, _2531, _2516, 0)))).x);
          _2557 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_2530, _2531, _2516, 0)))).x);
          _2558 = (half)(_2548.x);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
          _2559 = (half)(_2548.y);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
          _2560 = (half)(_2548.z);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
          _2561 = (half)(_2548.w);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
        } else {
          _2554 = 0.0f;
          _2555 = 0.0f;
          _2556 = 0.0f;
          _2557 = 0.0f;
          _2558 = 1.0h;  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
          _2559 = 1.0h;  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
          _2560 = 1.0h;  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
          _2561 = 1.0h;  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived]
        }
        _2562 = (int)(_2516) << 2;
        _2564 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2562) + (int)(111)))];
        _2570 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2562) + (int)(112)))];
        _2576 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2562) + (int)(113)))];
        _2582 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2562) + (int)(114)))];
        _2587 = _2564.x * _2513;
        _2591 = _2564.y * _2513;
        _2595 = _2564.z * _2513;
        _2599 = _2564.w * _2513;
        _2602 = mad(_2576.w, _2554, mad(_2570.w, _2514, _2599)) + _2582.w;
        _2603 = (mad(_2576.x, _2554, mad(_2570.x, _2514, _2587)) + _2582.x) / _2602;
        _2604 = (mad(_2576.y, _2554, mad(_2570.y, _2514, _2591)) + _2582.y) / _2602;
        _2605 = (mad(_2576.z, _2554, mad(_2570.z, _2514, _2595)) + _2582.z) / _2602;
        _2608 = _2513 + (__3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.z * 4.0f);
        _2624 = mad(_2576.w, _2555, mad(_2570.w, _2514, (_2564.w * _2608))) + _2582.w;
        _2630 = _2514 - (__3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.w * 2.0f);
        _2642 = mad(_2576.w, _2556, mad(_2570.w, _2630, _2599)) + _2582.w;
        _2646 = ((mad(_2576.x, _2556, mad(_2570.x, _2630, _2587)) + _2582.x) / _2642) - _2603;
        _2647 = ((mad(_2576.y, _2556, mad(_2570.y, _2630, _2591)) + _2582.y) / _2642) - _2604;
        _2648 = ((mad(_2576.z, _2556, mad(_2570.z, _2630, _2595)) + _2582.z) / _2642) - _2605;
        _2649 = ((mad(_2576.x, _2555, mad(_2570.x, _2514, (_2564.x * _2608))) + _2582.x) / _2624) - _2603;
        _2650 = ((mad(_2576.y, _2555, mad(_2570.y, _2514, (_2564.y * _2608))) + _2582.y) / _2624) - _2604;
        _2651 = ((mad(_2576.z, _2555, mad(_2570.z, _2514, (_2564.z * _2608))) + _2582.z) / _2624) - _2605;
        _2654 = (_2648 * _2650) - (_2647 * _2651);
        _2657 = (_2646 * _2651) - (_2648 * _2649);
        _2660 = (_2647 * _2649) - (_2646 * _2650);
        _2662 = rsqrt(dot(float3(_2654, _2657, _2660), float3(_2654, _2657, _2660)));  // [sem: invLength]
        _2663 = _2654 * _2662;
        _2664 = _2657 * _2662;
        _2665 = _2660 * _2662;
        _2666 = frac(_2522);
        _2671 = (saturate(dot(float3(_199, _200, _201), float3(_2663, _2664, _2665))) * 0.002f) + _2515;
        _2684 = saturate(exp2((_2554 - _2671) * 1.442695e+06f));  // [sem: expr_sat]
        _2686 = saturate(exp2((_2556 - _2671) * 1.442695e+06f));  // [sem: expr_sat]
        _2692 = ((saturate(exp2((_2555 - _2671) * 1.442695e+06f)) - _2684) * _2666) + _2684;
        _2699 = _2663;
        _2700 = _2664;
        _2701 = _2665;
        // [sem: expr_sat]
        _2702 = saturate((((_2686 - _2692) + ((saturate(exp2((_2557 - _2671) * 1.442695e+06f)) - _2686) * _2666)) * frac(_2523)) + _2692);
        _2703 = _2554;
        _2704 = _2555;
        _2705 = _2556;
        _2706 = _2557;
        _2707 = _2558;
        _2708 = _2559;
        _2709 = _2560;
        _2710 = _2561;
      } else {
        _2699 = 0.0f;
        _2700 = 0.0f;
        _2701 = 0.0f;
        _2702 = 0.0f;  // [sem: expr_sat]
        _2703 = 0.0f;
        _2704 = 0.0f;
        _2705 = 0.0f;
        _2706 = 0.0f;
        _2707 = 0.0h;
        _2708 = 0.0h;
        _2709 = 0.0h;
        _2710 = 0.0h;
      }
      _2730 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].z), _2337, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].y), _2336, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].x) * _2335))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].w);
      _2734 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].z), _2337, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].y), _2336, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].x) * _2335))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].w);
      _2738 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].z), _2337, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].y), _2336, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].x) * _2335))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].w);
      _2741 = 4.0f / __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.y;
      _2742 = 1.0f - _2741;
      if (!(((!(_2730 <= _2742)) || (!(_2730 >= _2741))) || (!(_2734 <= _2742)))) {
        _2753 = (_2738 >= -1.0f) && ((_2738 <= 1.0f) && (_2734 >= _2741));
        _2761 = select(_2753, 1e-05f, -0.0001f);
        _2762 = select(_2753, _2730, _2513);
        _2763 = select(_2753, _2734, _2514);
        _2764 = select(_2753, _2738, _2515);
        _2765 = select(_2753, 1, _2516);
        _2766 = ((int)(uint)(_2753));
      } else {
        _2761 = -0.0001f;
        _2762 = _2513;
        _2763 = _2514;
        _2764 = _2515;
        _2765 = _2516;
        _2766 = 0;
      }
      _2786 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].z), _2337, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].y), _2336, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].x) * _2335))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].w);
      _2790 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].z), _2337, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].y), _2336, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].x) * _2335))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].w);
      _2794 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].z), _2337, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].y), _2336, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].x) * _2335))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].w);
      if (!(((!(_2786 <= _2742)) || (!(_2786 >= _2741))) || (!(_2790 <= _2742)))) {
        _2805 = (_2794 >= -1.0f) && ((_2790 >= _2741) && (_2794 <= 1.0f));
        _2813 = select(_2805, 1e-05f, _2761);
        _2814 = select(_2805, _2786, _2762);
        _2815 = select(_2805, _2790, _2763);
        _2816 = select(_2805, _2794, _2764);
        _2817 = select(_2805, 0, _2765);
        _2818 = select(_2805, 1, _2766);
      } else {
        _2813 = _2761;
        _2814 = _2762;
        _2815 = _2763;
        _2816 = _2764;
        _2817 = _2765;
        _2818 = _2766;
      }
      [branch]
      if (!(_2818 == 0)) {
        _2828 = (int)(floor((_2814 * __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.x) + -0.5f));
        _2829 = (int)(floor((_2815 * __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.y) + -0.5f));
        _2832 = (uint)((uint)(_2828)) + (uint)(1);
        _2833 = (uint)((uint)(_2829)) + (uint)(1);
        if (!(((uint)_2828 > (uint)((int)((uint)(__3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.x)))) || ((uint)_2829 > (uint)((int)((uint)(__3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.y)))))) {
          _2848 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2828, _2829, _2817, 0)))).x);
          _2849 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2832, _2829, _2817, 0)))).x);
          _2850 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2828, _2833, _2817, 0)))).x);
          _2851 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2832, _2833, _2817, 0)))).x);
        } else {
          _2848 = _2703;
          _2849 = _2704;
          _2850 = _2705;
          _2851 = _2706;
        }
        _2852 = (uint)((uint)(_2817)) << 2;
        _2854 = __3__35__0__0__ShadowConstantBuffer_raw[((uint)((uint)((uint)(_2852)) + (uint)(58)))];
        _2860 = __3__35__0__0__ShadowConstantBuffer_raw[((uint)((uint)((uint)(_2852)) + (uint)(59)))];
        _2866 = __3__35__0__0__ShadowConstantBuffer_raw[((uint)((uint)((uint)(_2852)) + (uint)(60)))];
        _2872 = __3__35__0__0__ShadowConstantBuffer_raw[((uint)((uint)((uint)(_2852)) + (uint)(61)))];
        _2877 = _2854.x * _2814;
        _2881 = _2854.y * _2814;
        _2885 = _2854.z * _2814;
        _2889 = _2854.w * _2814;
        _2892 = mad(_2866.w, _2848, mad(_2860.w, _2815, _2889)) + _2872.w;
        _2893 = (mad(_2866.x, _2848, mad(_2860.x, _2815, _2877)) + _2872.x) / _2892;
        _2894 = (mad(_2866.y, _2848, mad(_2860.y, _2815, _2881)) + _2872.y) / _2892;
        _2895 = (mad(_2866.z, _2848, mad(_2860.z, _2815, _2885)) + _2872.z) / _2892;
        _2898 = _2814 + (__3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.z * 8.0f);
        _2914 = mad(_2866.w, _2849, mad(_2860.w, _2815, (_2854.w * _2898))) + _2872.w;
        _2920 = _2815 - (__3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.w * 4.0f);
        _2932 = mad(_2866.w, _2850, mad(_2860.w, _2920, _2889)) + _2872.w;
        _2936 = ((mad(_2866.x, _2850, mad(_2860.x, _2920, _2877)) + _2872.x) / _2932) - _2893;
        _2937 = ((mad(_2866.y, _2850, mad(_2860.y, _2920, _2881)) + _2872.y) / _2932) - _2894;
        _2938 = ((mad(_2866.z, _2850, mad(_2860.z, _2920, _2885)) + _2872.z) / _2932) - _2895;
        _2939 = ((mad(_2866.x, _2849, mad(_2860.x, _2815, (_2854.x * _2898))) + _2872.x) / _2914) - _2893;
        _2940 = ((mad(_2866.y, _2849, mad(_2860.y, _2815, (_2854.y * _2898))) + _2872.y) / _2914) - _2894;
        _2941 = ((mad(_2866.z, _2849, mad(_2860.z, _2815, (_2854.z * _2898))) + _2872.z) / _2914) - _2895;
        _2944 = (_2938 * _2940) - (_2937 * _2941);
        _2947 = (_2936 * _2941) - (_2938 * _2939);
        _2950 = (_2937 * _2939) - (_2936 * _2940);
        _2952 = rsqrt(dot(float3(_2944, _2947, _2950), float3(_2944, _2947, _2950)));  // [sem: invLength]
        if ((_sunDirection.y > 0.0f) || ((!(_sunDirection.y > 0.0f)) && (_sunDirection.y > _moonDirection.y))) {
          _2970 = _sunDirection.x;
          _2971 = _sunDirection.y;
          _2972 = _sunDirection.z;
        } else {
          _2970 = _moonDirection.x;
          _2971 = _moonDirection.y;
          _2972 = _moonDirection.z;
        }
        _2978 = (_2813 - (saturate(-0.0f - dot(float3(_2970, _2971, _2972), float3(_199, _200, _201))) * 0.0001f)) + _2816;
        _2991 = (_2944 * _2952);
        _2992 = (_2947 * _2952);
        _2993 = (_2950 * _2952);
        _2994 = min(((float)((bool)(_2848 > _2978))), min(min(((float)((bool)(_2849 > _2978))), ((float)((bool)(_2850 > _2978)))), ((float)((bool)(_2851 > _2978)))));
      } else {
        _2991 = _2699;
        _2992 = _2700;
        _2993 = _2701;
        _2994 = _2702;
      }
      _2999 = _viewPos.x - __3__35__0__0__ShadowConstantBuffer_view._shadowRelativePosition.x;
      _3000 = _viewPos.y - __3__35__0__0__ShadowConstantBuffer_view._shadowRelativePosition.y;
      _3001 = _viewPos.z - __3__35__0__0__ShadowConstantBuffer_view._shadowRelativePosition.z;
      _3002 = _2999 + _2335;
      _3003 = _3000 + _2336;
      _3004 = _3001 + _2337;
      _3024 = mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].z), _3004, mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].y), _3003, (_3002 * (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].w);
      _3028 = mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].z), _3004, mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].y), _3003, (_3002 * (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].w);
      _3032 = mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].z), _3004, mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].y), _3003, (_3002 * (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].w);
      if (saturate(_3024) == _3024) {
        if ((_3032 >= 0.0001f) && ((_3032 <= 1.0f) && (saturate(_3028) == _3028))) {
          _3047 = frac((_3024 * 1024.0f) + -0.5f);
          _3051 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_3024, _3028));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
          _3056 = _3032 + -0.005f;
          _3061 = select((_3051.w > _3056), 1.0f, 0.0f);
          _3063 = select((_3051.x > _3056), 1.0f, 0.0f);
          _3070 = ((select((_3051.z > _3056), 1.0f, 0.0f) - _3061) * _3047) + _3061;
          // [sem: expr_sat]
          _3076 = saturate((((((select((_3051.y > _3056), 1.0f, 0.0f) - _3063) * _3047) + _3063) - _3070) * frac((_3028 * 1024.0f) + -0.5f)) + _3070);
        } else {
          _3076 = 1.0f;  // [sem: expr_sat]
        }
      } else {
        _3076 = 1.0f;  // [sem: expr_sat]
      }
      _3077 = min(_2994, _3076);
      _3078 = saturate(_2707);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived_derived_sat]
      _3079 = saturate(_2708);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived_derived_sat]
      _3080 = saturate(_2709);  // [sem: _3__36__0__0__g_shadowColorArray_sampleLod_derived_derived_sat]
      _3094 = ((half)(((half)(_3079 * 0.3395996h)) + ((half)(_3078 * 0.61328125h)))) + ((half)(_3080 * 0.04736328h));
      _3095 = ((half)(((half)(_3079 * 0.9165039h)) + ((half)(_3078 * 0.07019043h)))) + ((half)(_3080 * 0.013450623h));
      _3096 = ((half)(((half)(_3079 * 0.109558105h)) + ((half)(_3078 * 0.020614624h)))) + ((half)(_3080 * 0.8696289h));
      _3099 = (_sunDirection.y > 0.0f);
      if ((_3099) || ((!(_3099)) && (_sunDirection.y > _moonDirection.y))) {
        _3111 = _sunDirection.x;
        _3112 = _sunDirection.y;
        _3113 = _sunDirection.z;
      } else {
        _3111 = _moonDirection.x;
        _3112 = _moonDirection.y;
        _3113 = _moonDirection.z;
      }
      if ((_3099) || ((!(_3099)) && (_sunDirection.y > _moonDirection.y))) {
        if (!(_underwaterLightExtinction == 0.0f)) {
          // [sem: expr_sat]
          _3135 = saturate(((_2416 - _underwaterExtinctionStartDepth) + _atmosphereSeaBaseline) / (_underwaterExtinctionEndDepth - _underwaterExtinctionStartDepth));
        } else {
          _3135 = 0.0f;  // [sem: expr_sat]
        }
        _3191 = (exp2(((-0.0f - ((_underwaterLightExtinction * _3135) * _underwatertExtinctionScale.x)) / min(_inverseExposureBoostMax, max(1.0f, _exposure0.x))) * 1.442695f) * _precomputedAmbient7.y);
      } else {
        if (!(_underwaterLightExtinction == 0.0f)) {
          // [sem: expr_sat]
          _3167 = saturate(((_2416 - _underwaterExtinctionStartDepth) + _atmosphereSeaBaseline) / (_underwaterExtinctionEndDepth - _underwaterExtinctionStartDepth));
        } else {
          _3167 = 0.0f;  // [sem: expr_sat]
        }
        _3191 = ((exp2(((-0.0f - ((_underwaterLightExtinction * _3167) * _underwatertExtinctionScale.x)) / min(_inverseExposureBoostMax, max(1.0f, _exposure0.x))) * 1.442695f) * _precomputedAmbient7.w) * (0.5f - (dot(float3(_sunDirection.x, _sunDirection.y, _sunDirection.z), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z)) * 0.5f)));
      }
      _3194 = _2419 + _earthRadius;
      _3200 = sqrt(((_2420 * _2420) + (_2418 * _2418)) + (_3194 * _3194));
      _3205 = dot(float3((_2418 / _3200), (_3194 / _3200), (_2420 / _3200)), float3(_3111, _3112, _3113));
      _3209 = _atmosphereThickness + -16.0f;
      _3211 = min(max(((_3200 - _earthRadius) / _atmosphereThickness), 16.0f), _3209);
      _3213 = _atmosphereThickness + -32.0f;
      _3219 = max(_3211, 0.0f);
      _3220 = _earthRadius * 2.0f;
      _3226 = (-0.0f - sqrt((_3219 + _3220) * _3219)) / (_3219 + _earthRadius);
      if (_3205 > _3226) {
        _3249 = ((exp2(log2(saturate((_3205 - _3226) / (1.0f - _3226))) * 0.2f) * 0.4921875f) + 0.50390625f);
      } else {
        _3249 = ((exp2(log2(saturate((_3226 - _3205) / (_3226 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
      }
      // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
      _3254 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_3211 + -16.0f) / _3213)) * 0.5f) * 0.96875f) + 0.015625f), _3249), 0.0f);
      _3273 = _mieAerosolAbsorption + 1.0f;
      _3274 = _mieAerosolDensity * 2e-05f;
      _3276 = (_3274 * _3254.y) * _3273;
      _3282 = (((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 16) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * 2.0556001e-06f);
      _3285 = (((float)((uint)((uint)(((uint)((uint)(_rayleighScatteringColor)) >> 8) & 255)))) * 1.9607843e-07f) + (_ozoneRatio * 4.9788005e-06f);
      _3288 = (_ozoneRatio * 2.1360002e-07f) + (((float)((uint)((uint)(_rayleighScatteringColor & 255)))) * 1.9607843e-07f);
      _3294 = exp2(((_3282 * _3254.x) + _3276) * -1.442695f);
      _3295 = exp2(((_3285 * _3254.x) + _3276) * -1.442695f);
      _3296 = exp2(((_3288 * _3254.x) + _3276) * -1.442695f);
      _3315 = sqrt((_2335 * _2335) + (_2337 * _2337));
      _3323 = (_cloudAltitude - (max(((_3315 * _3315) + -400000.0f), 0.0f) * 1e-06f)) - _viewPos.y;
      _3335 = (_cloudThickness * (0.5f - (((float)((int)((int)((int)(uint)((int)(_3112 > 0.0f))) - (int)((int)(uint)((int)(_3112 < 0.0f)))))) * 0.5f))) + _3323;
      if (_2336 < _3323) {
        _3338 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3111, _3112, _3113));
        _3344 = select((abs(_3338) < 1e-08f), 1e+08f, ((_3335 - dot(float3(0.0f, 1.0f, 0.0f), float3(_2335, _2336, _2337))) / _3338));
        _3350 = ((_3344 * _3111) + _2335);
        _3351 = _3335;
        _3352 = ((_3344 * _3113) + _2337);
      } else {
        _3350 = _2335;
        _3351 = _2336;
        _3352 = _2337;
      }
      _3365 = _cloudScatteringCoefficient / _distanceScale;
      _3366 = _distanceScale * -1.442695f;
      _3372 = saturate(abs(_3112) * 4.0f);  // [sem: expr_sat]
      _3374 = (_3372 * _3372) * exp2((_3366 * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_3350 * 5e-05f) + 0.5f), ((_3351 - _3323) / _cloudThickness), ((_3352 * 5e-05f) + 0.5f)), 0.0f)).x)) * _3365);
      _3381 = ((1.0f - _3374) * saturate(((_2336 - _cloudThickness) - _3323) * 0.1f)) + _3374;
      _3382 = _3381 * (((_3295 * 0.33951f) + (_3294 * 0.61312f)) + (_3296 * 0.04737f));
      _3383 = _3381 * (((_3295 * 0.91636f) + (_3294 * 0.0702f)) + (_3296 * 0.01345f));
      _3384 = _3381 * (((_3295 * 0.10958f) + (_3294 * 0.02062f)) + (_3296 * 0.8698f));
      _3403 = float(saturate(_2710));
      if ((_996 != 0) && (!_1016)) {
        _3405 = (_1202 > 0.0f);
        _3406 = select(_3405, _1199, _2991);
        _3407 = select(_3405, _1200, _2992);
        _3408 = select(_3405, _1201, _2993);
        _3409 = select(_3405, _1202, 0.8f);
        if (_995 > 0.0f) {
          _3412 = half(_992);
          _3413 = half(_993);
          _3414 = half(_994);
          _3420 = _3409;
          _3421 = _3406;
          _3422 = _3407;
          _3423 = _3408;
          _3424 = _3412;
          _3425 = _3413;
          _3426 = _3414;
          _3427 = _995;
          _3428 = float(_3412);
          _3429 = float(_3413);
          _3430 = float(_3414);
          _3431 = dot(float3(_3406, _3407, _3408), float3(_3111, _3112, _3113));
        } else {
          _3420 = _3409;
          _3421 = _3406;
          _3422 = _3407;
          _3423 = _3408;
          _3424 = _3094;
          _3425 = _3095;
          _3426 = _3096;
          _3427 = 0.1f;
          _3428 = 1.0f;
          _3429 = 1.0f;
          _3430 = 1.0f;
          _3431 = _3403;
        }
      } else {
        _3420 = 0.8f;
        _3421 = _2991;
        _3422 = _2992;
        _3423 = _2993;
        _3424 = _3094;
        _3425 = _3095;
        _3426 = _3096;
        _3427 = 0.1f;
        _3428 = 1.0f;
        _3429 = 1.0f;
        _3430 = 1.0f;
        _3431 = _3403;
      }
      _3439 = float(half(saturate(_3431) * 0.31830987f)) * _3077;
      _3447 = 0.7f / min(max(max(max(_3428, _3429), _3430), 0.01f), 0.7f);
      _3458 = (((_3447 * _3429) + -0.04f) * _3427) + 0.04f;
      _3460 = _3111 - _199;
      _3461 = _3112 - _200;
      _3462 = _3113 - _201;
      _3464 = rsqrt(dot(float3(_3460, _3461, _3462), float3(_3460, _3461, _3462)));  // [sem: invLength]
      _3465 = _3464 * _3460;
      _3466 = _3464 * _3461;
      _3467 = _3464 * _3462;
      _3468 = -0.0f - _199;
      _3469 = -0.0f - _200;
      _3470 = -0.0f - _201;
      _3475 = saturate(max(1e-05f, dot(float3(_3468, _3469, _3470), float3(_3421, _3422, _3423))));  // [sem: expr_sat]
      _3477 = saturate(dot(float3(_3421, _3422, _3423), float3(_3465, _3466, _3467)));  // [sem: expr_sat]
      _3480 = saturate(1.0f - saturate(saturate(dot(float3(_3468, _3469, _3470), float3(_3465, _3466, _3467)))));  // [sem: expr_sat]
      _3481 = _3480 * _3480;
      _3483 = (_3481 * _3481) * _3480;
      _3486 = _3483 * saturate(_3458 * 50.0f);
      _3487 = 1.0f - _3483;
      _3495 = saturate(_3431 * _3077);  // [sem: expr_sat]
      _3496 = _3420 * _3420;
      _3497 = _3496 * _3496;
      _3498 = 1.0f - _3496;
      _3510 = (((_3477 * _3497) - _3477) * _3477) + 1.0f;
      _3514 = (_3497 / ((_3510 * _3510) * 3.1415927f)) * (0.5f / ((((_3475 * _3498) + _3496) * _3431) + (_3475 * ((_3431 * _3498) + _3496))));
      // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
      // Description: The game converts the direct beam's transmittance to working space a second time here, on a value the lines above already converted; because the matrix rows sum to one that second pass only desaturates. On uses the single conversion, so low-sun light keeps the colour of the sky it arrives through, while every other factor of the term is unchanged. Off is the exact vanilla double conversion.
      _3525 = ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_3382 * _3191) : ((((_3382 * 0.61312f) + (_3383 * 0.33951f)) + (_3384 * 0.04737f)) * _3191)) * ((max((((_3487 * ((((_3447 * _3428) + -0.04f) * _3427) + 0.04f)) + _3486) * _3514), 0.0f) * _3495) + (_3439 * float(_3424)));
      _3527 = ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_3383 * _3191) : ((((_3382 * 0.0702f) + (_3383 * 0.91636f)) + (_3384 * 0.01345f)) * _3191)) * ((max((((_3487 * _3458) + _3486) * _3514), 0.0f) * _3495) + (_3439 * float(_3425)));
      _3529 = ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? (_3384 * _3191) : ((((_3382 * 0.02062f) + (_3383 * 0.10958f)) + (_3384 * 0.8698f)) * _3191)) * ((max((((_3487 * ((((_3447 * _3430) + -0.04f) * _3427) + 0.04f)) + _3486) * _3514), 0.0f) * _3495) + (_3439 * float(_3426)));
      // RenoDX: <<< [Patch: DirectLightMatrixFix]
      _3534 = dot(float3(_3525, _3527, _3529), float3(0.212671f, 0.71516f, 0.072169f));
      _3535 = min((max(0.0005f, _exposure3.w) * 4096.0f), _3534);
      _3539 = max(1e-09f, _3534);
      _3540 = (_3535 * _3525) / _3539;
      _3541 = (_3535 * _3527) / _3539;
      _3542 = (_3535 * _3529) / _3539;
      if ((_104 == 33) || (_104 == 54)) {
        if ((_3099) || ((!(_3099)) && (_sunDirection.y > _moonDirection.y))) {
          _3563 = _sunDirection.x;
          _3564 = _sunDirection.y;
          _3565 = _sunDirection.z;
        } else {
          _3563 = _moonDirection.x;
          _3564 = _moonDirection.y;
          _3565 = _moonDirection.z;
        }
        _3570 = rsqrt(dot(float3(_164, _165, _166), float3(_164, _165, _166)));  // [sem: invLength]
        _3571 = _3570 * _164;
        _3572 = _3570 * _165;
        _3573 = _3570 * _166;
        _3577 = _164 - (_124 * 0.04f);
        _3578 = _165 - (_125 * 0.04f);
        _3579 = _166 - (_126 * 0.04f);
        _3583 = (_viewPos.x - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].x)) + _3577;
        _3584 = (_viewPos.y - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].y)) + _3578;
        _3585 = (_viewPos.z - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].z)) + _3579;
        _3589 = mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].z), _3585, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].y), _3584, (_3583 * (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].w);
        _3593 = mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].z), _3585, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].y), _3584, (_3583 * (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].w);
        _3604 = (((!(_3589 <= _2459)) || (!(_3589 >= _2458))) || (!(_3593 <= _2459))) || (!(_3593 >= _2458));
        _3612 = (_viewPos.x - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].x)) + _3577;
        _3613 = (_viewPos.y - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].y)) + _3578;
        _3614 = (_viewPos.z - (__3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].z)) + _3579;
        _3618 = mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].z), _3614, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].y), _3613, (_3612 * (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].w);
        _3622 = mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].z), _3614, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].y), _3613, (_3612 * (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].w);
        _3633 = (((!(_3618 <= _2459)) || (!(_3618 >= _2458))) || (!(_3622 <= _2459))) || (!(_3622 >= _2458));
        _3635 = select((_3633 && _3604), 0.0f, 0.001f);
        _3636 = select(_3633, select(_3604, 0.0f, _3589), _3618);
        _3637 = select(_3633, select(_3604, 0.0f, _3593), _3622);
        _3638 = select(_3633, select(_3604, 0.0f, (mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].z), _3585, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].y), _3584, (_3583 * (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].w))), (mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].z), _3614, mad((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].y), _3613, (_3612 * (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].w)));
        _3639 = select(_3633, select(_3604, -1, 1), 0);
        [branch]
        if (!(_3639 == -1)) {
          _3645 = (_3636 * __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.x) + -0.5f;
          _3646 = (_3637 * __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.y) + -0.5f;
          _3649 = (int)(floor(_3645));
          _3650 = (int)(floor(_3646));
          _3653 = (uint)((uint)(_3649)) + (uint)(1);
          _3654 = (uint)((uint)(_3650)) + (uint)(1);
          if (!(((uint)_3649 > (uint)((int)((uint)(__3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.x)))) || ((uint)_3650 > (uint)((int)((uint)(__3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.y)))))) {
            _3669 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_3649, _3650, _3639, 0)))).x);
            _3670 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_3653, _3650, _3639, 0)))).x);
            _3671 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_3649, _3654, _3639, 0)))).x);
            _3672 = (((float4)(__3__36__0__0__g_shadowDepthArray.Load(int4(_3653, _3654, _3639, 0)))).x);
          } else {
            _3669 = 0.0f;
            _3670 = 0.0f;
            _3671 = 0.0f;
            _3672 = 0.0f;
          }
          _3673 = (int)(_3639) << 2;
          _3675 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3673) + (int)(111)))];
          _3681 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3673) + (int)(112)))];
          _3687 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3673) + (int)(113)))];
          _3693 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3673) + (int)(114)))];
          _3698 = _3675.x * _3636;
          _3702 = _3675.y * _3636;
          _3706 = _3675.z * _3636;
          _3710 = _3675.w * _3636;
          _3713 = mad(_3687.w, _3669, mad(_3681.w, _3637, _3710)) + _3693.w;
          _3714 = (mad(_3687.x, _3669, mad(_3681.x, _3637, _3698)) + _3693.x) / _3713;
          _3715 = (mad(_3687.y, _3669, mad(_3681.y, _3637, _3702)) + _3693.y) / _3713;
          _3716 = (mad(_3687.z, _3669, mad(_3681.z, _3637, _3706)) + _3693.z) / _3713;
          _3719 = _3636 + (__3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.z * 4.0f);
          _3735 = mad(_3687.w, _3670, mad(_3681.w, _3637, (_3675.w * _3719))) + _3693.w;
          _3741 = _3637 - (__3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.w * 2.0f);
          _3753 = mad(_3687.w, _3671, mad(_3681.w, _3741, _3710)) + _3693.w;
          _3757 = ((mad(_3687.x, _3671, mad(_3681.x, _3741, _3698)) + _3693.x) / _3753) - _3714;
          _3758 = ((mad(_3687.y, _3671, mad(_3681.y, _3741, _3702)) + _3693.y) / _3753) - _3715;
          _3759 = ((mad(_3687.z, _3671, mad(_3681.z, _3741, _3706)) + _3693.z) / _3753) - _3716;
          _3760 = ((mad(_3687.x, _3670, mad(_3681.x, _3637, (_3675.x * _3719))) + _3693.x) / _3735) - _3714;
          _3761 = ((mad(_3687.y, _3670, mad(_3681.y, _3637, (_3675.y * _3719))) + _3693.y) / _3735) - _3715;
          _3762 = ((mad(_3687.z, _3670, mad(_3681.z, _3637, (_3675.z * _3719))) + _3693.z) / _3735) - _3716;
          _3765 = (_3759 * _3761) - (_3758 * _3762);
          _3768 = (_3757 * _3762) - (_3759 * _3760);
          _3771 = (_3758 * _3760) - (_3757 * _3761);
          _3773 = rsqrt(dot(float3(_3765, _3768, _3771), float3(_3765, _3768, _3771)));  // [sem: invLength]
          _3777 = frac(_3645);
          _3782 = (saturate(dot(float3(_3571, _3572, _3573), float3((_3765 * _3773), (_3768 * _3773), (_3771 * _3773)))) * 0.002f) + _3638;
          _3795 = saturate(exp2((_3669 - _3782) * 1.442695e+06f));  // [sem: expr_sat]
          _3797 = saturate(exp2((_3671 - _3782) * 1.442695e+06f));  // [sem: expr_sat]
          _3803 = ((saturate(exp2((_3670 - _3782) * 1.442695e+06f)) - _3795) * _3777) + _3795;
          // [sem: expr_sat]
          _3810 = saturate((((_3797 - _3803) + ((saturate(exp2((_3672 - _3782) * 1.442695e+06f)) - _3797) * _3777)) * frac(_3646)) + _3803);
          _3811 = _3669;
          _3812 = _3670;
          _3813 = _3671;
          _3814 = _3672;
        } else {
          _3810 = 1.0f;  // [sem: expr_sat]
          _3811 = 0.0f;
          _3812 = 0.0f;
          _3813 = 0.0f;
          _3814 = 0.0f;
        }
        _3818 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].z), _3579, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].y), _3578, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].x) * _3577))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].w);
        _3822 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].z), _3579, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].y), _3578, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].x) * _3577))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].w);
        _3826 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].z), _3579, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].y), _3578, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].x) * _3577))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].w);
        if (!(((!(_3818 <= _2742)) || (!(_3818 >= _2741))) || (!(_3822 <= _2742)))) {
          _3837 = (_3826 >= -1.0f) && ((_3822 >= _2741) && (_3826 <= 1.0f));
          _3845 = select(_3837, 1e-05f, _3635);
          _3846 = select(_3837, _3818, _3636);
          _3847 = select(_3837, _3822, _3637);
          _3848 = select(_3837, _3826, _3638);
          _3849 = select(_3837, 1, _3639);
          _3850 = ((int)(uint)(_3837));
        } else {
          _3845 = _3635;
          _3846 = _3636;
          _3847 = _3637;
          _3848 = _3638;
          _3849 = _3639;
          _3850 = 0;
        }
        _3854 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].z), _3579, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].y), _3578, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].x) * _3577))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].w);
        _3858 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].z), _3579, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].y), _3578, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].x) * _3577))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].w);
        _3862 = mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].z), _3579, mad((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].y), _3578, ((__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].x) * _3577))) + (__3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].w);
        if (!(((!(_3854 <= _2742)) || (!(_3854 >= _2741))) || (!(_3858 <= _2742)))) {
          _3873 = (_3862 >= -1.0f) && ((_3858 >= _2741) && (_3862 <= 1.0f));
          _3881 = select(_3873, 1e-05f, _3845);
          _3882 = select(_3873, _3854, _3846);
          _3883 = select(_3873, _3858, _3847);
          _3884 = select(_3873, _3862, _3848);
          _3885 = select(_3873, 0, _3849);
          _3886 = select(_3873, 1, _3850);
        } else {
          _3881 = _3845;
          _3882 = _3846;
          _3883 = _3847;
          _3884 = _3848;
          _3885 = _3849;
          _3886 = _3850;
        }
        [branch]
        if (!(_3886 == 0)) {
          _3896 = (int)(floor((_3882 * __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.x) + -0.5f));
          _3897 = (int)(floor((_3883 * __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.y) + -0.5f));
          _3900 = (uint)((uint)(_3896)) + (uint)(1);
          _3901 = (uint)((uint)(_3897)) + (uint)(1);
          if (!(((uint)_3896 > (uint)((int)((uint)(__3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.x)))) || ((uint)_3897 > (uint)((int)((uint)(__3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.y)))))) {
            _3916 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3896, _3897, _3885, 0)))).x);
            _3917 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3900, _3897, _3885, 0)))).x);
            _3918 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3896, _3901, _3885, 0)))).x);
            _3919 = (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3900, _3901, _3885, 0)))).x);
          } else {
            _3916 = _3811;
            _3917 = _3812;
            _3918 = _3813;
            _3919 = _3814;
          }
          if ((_3099) || ((!(_3099)) && (_sunDirection.y > _moonDirection.y))) {
            _3931 = _sunDirection.x;
            _3932 = _sunDirection.y;
            _3933 = _sunDirection.z;
          } else {
            _3931 = _moonDirection.x;
            _3932 = _moonDirection.y;
            _3933 = _moonDirection.z;
          }
          _3939 = (_3881 - (saturate(-0.0f - dot(float3(_3931, _3932, _3933), float3(_3571, _3572, _3573))) * 0.0001f)) + _3884;
          _3952 = min(((float)((bool)(_3916 > _3939))), min(min(((float)((bool)(_3917 > _3939))), ((float)((bool)(_3918 > _3939)))), ((float)((bool)(_3919 > _3939)))));
        } else {
          _3952 = _3810;
        }
        _3953 = _2999 + _3577;
        _3954 = _3000 + _3578;
        _3955 = _3001 + _3579;
        _3959 = mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].z), _3955, mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].y), _3954, (_3953 * (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].w);
        _3963 = mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].z), _3955, mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].y), _3954, (_3953 * (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].w);
        _3967 = mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].z), _3955, mad((__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].y), _3954, (_3953 * (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].x)))) + (__3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].w);
        if (saturate(_3959) == _3959) {
          if ((_3967 >= 0.0001f) && ((_3967 <= 1.0f) && (saturate(_3963) == _3963))) {
            _3982 = frac((_3959 * 1024.0f) + -0.5f);
            // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
            _3986 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_3959, _3963));
            _3991 = _3967 + -0.005f;
            _3996 = select((_3986.w > _3991), 1.0f, 0.0f);
            _3998 = select((_3986.x > _3991), 1.0f, 0.0f);
            _4005 = ((select((_3986.z > _3991), 1.0f, 0.0f) - _3996) * _3982) + _3996;
            // [sem: expr_sat]
            _4011 = saturate((((((select((_3986.y > _3991), 1.0f, 0.0f) - _3998) * _3982) + _3998) - _4005) * frac((_3963 * 1024.0f) + -0.5f)) + _4005);
          } else {
            _4011 = 1.0f;  // [sem: expr_sat]
          }
        } else {
          _4011 = 1.0f;  // [sem: expr_sat]
        }
        // [sem: _3__36__0__0__g_baseColor_load]
        _4017 = __3__36__0__0__g_baseColor.Load(int3(((int)((int)((uint)((uint)(_72)) << 1)) | (int)(_frameNumber.x & 1)), ((int)((int)((uint)((uint)(_73)) << 1)) | (int)(((uint)((uint)(_frameNumber.x)) >> 1) & 1)), 0));
        _4023 = ((float)((uint)((uint)(((uint)((uint)(_4017.x)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
        _4026 = ((float)((uint)((uint)(_4017.x & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
        _4030 = ((float)((uint)((uint)(((uint)((uint)(_4017.y)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
        _4031 = _4023 * _4023;
        _4032 = _4026 * _4026;
        _4033 = _4030 * _4030;
        if ((_3099) || ((!(_3099)) && (_sunDirection.y > _moonDirection.y))) {
          if (!(_underwaterLightExtinction == 0.0f)) {
            _4070 = (-0.0f - saturate(((_atmosphereSeaBaseline - _viewPos.y) - _underwaterExtinctionStartDepth) / (_underwaterExtinctionEndDepth - _underwaterExtinctionStartDepth)));
          } else {
            _4070 = -0.0f;
          }
          _4124 = (exp2((((_4070 * _underwaterLightExtinction) * _underwatertExtinctionScale.x) / min(_inverseExposureBoostMax, max(1.0f, _exposure0.x))) * 1.442695f) * _precomputedAmbient7.y);
        } else {
          if (!(_underwaterLightExtinction == 0.0f)) {
            _4101 = (-0.0f - saturate(((_atmosphereSeaBaseline - _viewPos.y) - _underwaterExtinctionStartDepth) / (_underwaterExtinctionEndDepth - _underwaterExtinctionStartDepth)));
          } else {
            _4101 = -0.0f;
          }
          _4124 = ((exp2((((_4101 * _underwaterLightExtinction) * _underwatertExtinctionScale.x) / min(_inverseExposureBoostMax, max(1.0f, _exposure0.x))) * 1.442695f) * _precomputedAmbient7.w) * (0.5f - (dot(float3(_sunDirection.x, _sunDirection.y, _sunDirection.z), float3(_moonDirection.x, _moonDirection.y, _moonDirection.z)) * 0.5f)));
        }
        _4125 = _viewPos.x + _164;
        _4127 = (_earthRadius + _viewPos.y) + _165;
        _4128 = _viewPos.z + _166;
        _4134 = sqrt(((_4128 * _4128) + (_4125 * _4125)) + (_4127 * _4127));
        _4139 = dot(float3((_4125 / _4134), (_4127 / _4134), (_4128 / _4134)), float3(_3563, _3564, _3565));
        _4142 = min(max(((_4134 - _earthRadius) / _atmosphereThickness), 16.0f), _3209);
        _4149 = max(_4142, 0.0f);
        _4155 = (-0.0f - sqrt((_4149 + _3220) * _4149)) / (_4149 + _earthRadius);
        if (_4139 > _4155) {
          _4178 = ((exp2(log2(saturate((_4139 - _4155) / (1.0f - _4155))) * 0.2f) * 0.4921875f) + 0.50390625f);
        } else {
          _4178 = ((exp2(log2(saturate((_4155 - _4139) / (_4155 + 1.0f))) * 0.2f) * 0.4921875f) + 0.00390625f);
        }
        // [sem: _3__36__0__0__g_texNetDensity_sampleLod]
        _4181 = __3__36__0__0__g_texNetDensity.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((exp2(log2(saturate((_4142 + -16.0f) / _3213)) * 0.5f) * 0.96875f) + 0.015625f), _4178), 0.0f);
        _4185 = (_3274 * _3273) * _4181.y;
        _4195 = exp2((_4185 + (_4181.x * _3282)) * -1.442695f);
        _4196 = exp2((_4185 + (_4181.x * _3285)) * -1.442695f);
        _4197 = exp2((_4185 + (_4181.x * _3288)) * -1.442695f);
        _4216 = sqrt((_166 * _166) + (_164 * _164));
        _4222 = (_cloudAltitude - (max(((_4216 * _4216) + -400000.0f), 0.0f) * 1e-06f)) - _viewPos.y;
        _4232 = _4222 + ((0.5f - (((float)((int)((int)((int)(uint)((int)(_3564 > 0.0f))) - (int)((int)(uint)((int)(_3564 < 0.0f)))))) * 0.5f)) * _cloudThickness);
        if (_165 < _4222) {
          _4235 = dot(float3(0.0f, 1.0f, 0.0f), float3(_3563, _3564, _3565));
          _4241 = select((abs(_4235) < 1e-08f), 1e+08f, ((_4232 - dot(float3(0.0f, 1.0f, 0.0f), float3(_164, _165, _166))) / _4235));
          _4247 = ((_4241 * _3563) + _164);
          _4248 = _4232;
          _4249 = ((_4241 * _3565) + _166);
        } else {
          _4247 = _164;
          _4248 = _165;
          _4249 = _166;
        }
        _4263 = saturate(abs(_3564) * 4.0f);  // [sem: expr_sat]
        _4265 = (_4263 * _4263) * exp2((_3366 * _3365) * ((__3__36__0__0__g_texCloudVolumeShadow.SampleLevel(__0__4__0__0__g_staticBilinearWrapUWClampV, float3(((_4247 * 5e-05f) + 0.5f), ((_4248 - _4222) / _cloudThickness), ((_4249 * 5e-05f) + 0.5f)), 0.0f)).x));
        _4272 = ((1.0f - _4265) * saturate(((_165 - _cloudThickness) - _4222) * 0.1f)) + _4265;
        _4273 = _4272 * (((_4196 * 0.33951f) + (_4195 * 0.61312f)) + (_4197 * 0.04737f));
        _4274 = _4272 * (((_4196 * 0.91636f) + (_4195 * 0.0702f)) + (_4197 * 0.01345f));
        _4275 = _4272 * (((_4196 * 0.10958f) + (_4195 * 0.02062f)) + (_4197 * 0.8698f));
        _4291 = ((max(0.0f, (0.3f - dot(float3(_124, _125, _126), float3(_3563, _3564, _3565)))) * 0.15734209f) * saturate(min(_3952, _4011))) * _4124;
        // RenoDX: >>> [Patch: DirectLightMatrixFix] [Version: 1.16.00]
        // Description: The game converts this direct beam's transmittance to working space a second time here, on a value the lines above already converted; because the matrix rows sum to one that second pass only desaturates. On uses the single conversion, so low-sun light keeps the colour of the sky it arrives through, while every other factor of the term is unchanged. Off is the exact vanilla double conversion. The neighbouring conversion in the same product is applied to a separately derived vector and stays vanilla in both states.
        _4302 = (((_4291 * (((_4031 * 0.61312f) + (_4032 * 0.33951f)) + (_4033 * 0.04737f))) * ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? _4273 : (((_4273 * 0.61312f) + (_4274 * 0.33951f)) + (_4275 * 0.04737f)))) + _3540);
        _4303 = (((_4291 * (((_4031 * 0.0702f) + (_4032 * 0.91636f)) + (_4033 * 0.01345f))) * ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? _4274 : (((_4273 * 0.0702f) + (_4274 * 0.91636f)) + (_4275 * 0.01345f)))) + _3541);
        _4304 = (((_4291 * (((_4031 * 0.02062f) + (_4032 * 0.10958f)) + (_4033 * 0.8698f))) * ((DIRECT_LIGHT_MATRIX_FIX != 0.f) ? _4275 : (((_4273 * 0.02062f) + (_4274 * 0.10958f)) + (_4275 * 0.8698f)))) + _3542);
        // RenoDX: <<< [Patch: DirectLightMatrixFix]
      } else {
        _4302 = _3540;
        _4303 = _3541;
        _4304 = _3542;
      }
      _4305 = (_renderParams2.z * _2408) * _4302;
      _4306 = (_renderParams2.z * _2409) * _4303;
      _4307 = (_renderParams2.z * _2410) * _4304;
      _4311 = _4305 + _2319;
      _4312 = _4306 + _2320;
      _4313 = _4307 + _2321;
      _4324 = _2329;
      _4325 = (((max(_2319, _4305) - _4311) * _2331) + _4311);
      _4326 = (((max(_2320, _4306) - _4312) * _2331) + _4312);
      _4327 = (((max(_2321, _4307) - _4313) * _2331) + _4313);
    } else {
      _4324 = 1000.0f;
      _4325 = _2319;
      _4326 = _2320;
      _4327 = _2321;
    }
    if (!_1003) {
      __3__38__0__1__g_raytracingHitResultUAV[int2(_72, _73)] = float4(_193, _194, _195, select((_4324 <= 0.0f), 1000.0f, _4324));
    }
    if ((_4324 > 128.0f) && (dot(float3(_4325, _4326, _4327), float3(0.212671f, 0.71516f, 0.072169f)) == 0.0f)) {
      _4338 = 1;
      while(true) {
        _4340 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4338) + (int)(20)))];
        _4368 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_4338) + (int)(36)))];
        // RenoDX: >>> [Patch: SurfelVoxelClipmapJitter] [Version: 1.16.00]
        // Description: Jitters this native voxel coordinate before integer quantization when Snow / Fog Lighting Fixes is active; when disabled, the helper returns the coordinate unchanged.
        float3 _rndx_surfel_jitter_4264 = RenoDXSurfelVoxelJitter(float3(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x + _2335) * _4340.w) + _4368.x, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y + _2336) * _4340.w) + _4368.y, ((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z + _2337) * _4340.w) + _4368.z), float2(_74, _75), _173, _frameNumber.x);
        _4378 = (int)(floor(_rndx_surfel_jitter_4264.x));
        _4379 = (int)(floor(_rndx_surfel_jitter_4264.y));
        _4380 = (int)(floor(_rndx_surfel_jitter_4264.z));
        // RenoDX: <<< [Patch: SurfelVoxelClipmapJitter]
        if (!(((((int)_4378 >= (int)((int)(_4340.x + -63.0f))) && ((int)_4378 < (int)((int)(_4340.x + 63.0f)))) && (((int)_4379 >= (int)((int)(_4340.y + -31.0f))) && ((int)_4379 < (int)((int)(_4340.y + 31.0f))))) && (((int)_4380 >= (int)((int)(_4340.z + -63.0f))) && ((int)_4380 < (int)((int)(_4340.z + 63.0f)))))) {
          _4393 = (int)(_4338) + (int)(1);
          if ((uint)_4393 < (uint)8) {
            _4338 = _4393;
            continue;
          } else {
            _4396 = -10000;
          }
        } else {
          _4396 = _4338;
        }
        if (!((uint)_4396 > (uint)3)) {
          _4416 = 1.0f / ((float)((uint)((uint)(1) << (_4396 & 31))));
          _4420 = frac(((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.z * _2337) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.z) * _4416);
          // [sem: expr_sat]
          _4437 = saturate(1.0f - ((__3__36__0__1__g_skyVisibilityVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticVoxelSampler, float3((((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.x * _2335) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.x) * _4416), (((__3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._invClipmapExtent.y * _2336) + __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._clipmapUVRelativeOffset.y) * _4416), (((((float)((uint)((uint)((uint)(_4396)) * (uint)(66)))) + 1.0f) + ((select((_4420 < 0.0f), 1.0f, 0.0f) + _4420) * 64.0f)) * 0.003787879f)), 0.0f)).x));
        } else {
          _4437 = 1.0f;  // [sem: expr_sat]
        }
        _4440 = _renderParams.w * _4437;
        _4441 = (_995 == 0.0f);
        // [sem: _3__36__0__0__g_environmentColor_sampleLod]
        _4449 = __3__36__0__0__g_environmentColor.SampleLevel(__3__40__0__0__g_samplerTrilinear, float3(select(_4441, (-0.0f - _199), _1199), select(_4441, _200, _1200), select(_4441, (-0.0f - _201), _1201)), 4.0f);
        _4463 = ((_4440 * select(_4441, 0.03125f, _992)) * _4449.x);
        _4464 = ((_4440 * select(_4441, 0.03125f, _993)) * _4449.y);
        _4465 = ((_4440 * select(_4441, 0.03125f, _994)) * _4449.z);
        break;
      }
    } else {
      _4463 = _4325;
      _4464 = _4326;
      _4465 = _4327;
    }
    _4472 = saturate(1.0f - saturate(_2322));  // [sem: expr_sat]
    _4476 = (_4472 - (_renderParams2.w * _4472)) + _renderParams2.w;
    // [sem: _3__36__0__0__g_environmentColor_sampleLod]
    _4480 = __3__36__0__0__g_environmentColor.SampleLevel(__3__40__0__0__g_samplerTrilinear, float3(_199, _200, _201), 4.0f);
    _4486 = _renderParams.w * _4476;
    _4487 = _4486 * _4480.x;
    _4488 = _4486 * _4480.y;
    _4489 = _4486 * _4480.z;
    _4494 = dot(float3(_4487, _4488, _4489), float3(0.212671f, 0.71516f, 0.072169f));
    _4495 = min((max(0.01f, _exposure3.w) * 2048.0f), _4494);
    _4499 = max(1e-09f, _4494);
    _4509 = ((__3__36__0__0__g_raytracingDiffuseRayInversePDF.Load(int3(_72, _73, 0))).x) * 2.0f;
    _4510 = _4509 * (((_4495 * _4487) / _4499) + (_renderParams2.y * _4463));
    _4511 = _4509 * (((_4495 * _4488) / _4499) + (_renderParams2.y * _4464));
    _4512 = _4509 * (((_4495 * _4489) / _4499) + (_renderParams2.y * _4465));
    if (!(_renderParams.y == 0.0f)) {
      _4517 = saturate(dot(float3(_124, _125, _126), float3(_199, _200, _201)));  // [sem: expr_sat]
      _4522 = (_4517 * _4510);
      _4523 = (_4517 * _4511);
      _4524 = (_4517 * _4512);
    } else {
      _4522 = _4510;
      _4523 = _4511;
      _4524 = _4512;
    }
    __3__38__0__1__g_diffuseResultUAV[int2(_72, _73)] = float4(((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - min(15000.0f, (_exposure4.x * _4522)))))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - min(15000.0f, (_exposure4.x * _4523)))))))), ((half)(-0.0h - (half)(half(min(0.0f, (-0.0f - min(15000.0f, (_exposure4.x * _4524)))))))), (half)(half(1.0f - _4476)));
    break;
  }
}
